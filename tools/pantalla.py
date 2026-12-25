#!/usr/bin/env python3
"""Las rutinas de dibujo del cartucho, transcritas: una VRAM y los mismos marcos, tableros, letras y sprites, con los
datos leidos de la ROM. Sin numpy ni PIL (salvo para guardar la imagen).

    p = Pantalla(); p.marco(1); p.tablero(1, INICIAL); p.imagen(F.PALETAS[1]).save("x.png")

Los nombres son los de las rutinas del listado (src/b00.mano y src/b07.mano).
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

INICIAL = {}
for _i, _l in enumerate("RNBQKBNR"):
    _c = "abcdefgh"[_i]
    INICIAL.update({_c + "1": _l, _c + "2": "P", _c + "7": "p", _c + "8": _l.lower()})
GRIS = (7, 7, 7)
NEGRO = (0, 0, 0)


def azar(s):
    """b00:4103: la semilla siguiente; el numero es su byte bajo."""
    return (s * 0x3D09 - 1) & 0xFFFF


class Pantalla:
    def __init__(self, sc8=False):
        self.sc8 = sc8
        self.paso = 256 if sc8 else 128
        self.v = bytearray(212 * self.paso)
        self.sprites = [None] * 32                   # (Y, X, dibujo, color)

    # ------------------------------------------------------------ b00:611A y b07:5DDF
    def pinta(self, dest, filas):
        for f in filas:
            self.v[dest:dest + len(f)] = f
            dest += self.paso

    def dibujo(self, dest, p, lineas=16, ancho=8):
        self.pinta(dest, F.dibujo(p, lineas, ancho))

    # ------------------------------------------------------------ b00:4265
    def escribe(self, dest, texto, color):
        """color: el nibble bajo, la tinta; bit 6, doble alto; bit 7, en negativo."""
        t, doble, neg = color & 15, color & 0x40, color & 0x80
        for c in texto:
            for i, b in enumerate(F.letra(c)):
                for r in range(2 if doble else 1):
                    d = dest + (i * (2 if doble else 1) + r) * self.paso
                    if self.sc8:
                        self.v[d:d + 8] = bytes(0xFF if (b >> k & 1) != bool(neg) else 0 for k in range(8))
                    else:
                        q = [t if (b >> k & 1) != bool(neg) else 0 for k in range(8)]
                        self.v[d:d + 4] = bytes(q[k] << 4 | q[k + 1] for k in (0, 2, 4, 6))
            dest += 8 if self.sc8 else 4

    def texto(self, banco, a, color):
        d = F.lee(banco, a, 64)
        self.escribe(d[0] | d[1] << 8, d[2:d.index(0, 2)].decode("ascii"), color)

    # ------------------------------------------------------------ b00:5F13, los marcos
    def marco(self, tablero, semilla=1):
        if tablero == 2:
            return self._marco_rpg(semilla)
        if tablero == 1:
            self._marco_battle()
        return semilla

    def _marco_rpg(self, s):
        for y in range(7):
            for x in range(10):
                self.dibujo(0x0C1F + y * 10 + x * 0x800, 0xBF80)
        self.dibujo(0x0813, 0xDE80, 8)
        for i in range(9):
            self.dibujo(0x081B + 8 * i, 0xDEC0, 8)
        self.dibujo(0x0861, 0xDF00, 8)
        izq, der = 0x0C0F, 0x081B + 72 + 0x402
        for i in range(20):
            s = azar(s)
            self.dibujo(izq + i * 0x400, 0xE000 if s & 1 else 0xDFC0, 8)
            s = azar(s)
            self.dibujo(der + i * 0x400, 0xDF40 if s & 1 else 0xDF80, 8)
        self.dibujo(0x5B8F, 0xE040, 8)
        for i in range(10):
            self.dibujo(0x5B97 + 8 * i, 0xDE40, 8)
        self.dibujo(0x5BE3, 0xDE00, 8)
        return s

    def _marco_battle(self):
        self.dibujo(0x0792, 0xAC80)
        d = 0x0797
        for i in range(10):
            self.dibujo(d, 0xAD80 if i == 3 else 0xAD00)
            d += 8
        self.dibujo(0x07E1, 0xAE00)
        for i in range(10):
            self.dibujo(0x0C12 + i * 0x800, 0xAE80)
            self.dibujo(0x0C61 + i * 0x800, 0xAF00)
        self.dibujo(0x5792, 0xAF80)
        d = 0x579A
        for i in range(9):
            self.dibujo(d, 0xB000 if i == 5 else 0xB080)
            d += 8
        self.dibujo(0x57E1, 0xB100)
        for c in range(9):
            for y in range(160):
                a = 0x0B15 + 10 * c + 128 * y
                self.v[a] = self.v[a] & 0xF0 | 0x0D
        for f in range(9):
            a = 0x0B16 + 0xA00 * f
            self.v[a:a + 80] = b"\xDD" * 80

    # ------------------------------------------------------------ b00:6929, los tableros
    @staticmethod
    def sitio(fila, col):
        """b00:6BD0."""
        return 0x0C17 + fila * 0xA00 + col * 10

    def tablero(self, cual, piezas, reves=False):
        def que(f, c):                               # (tipo, negra, oscura)
            if reves:
                f, c = 7 - f, 7 - c
            s = "abcdefgh"[c] + str(8 - f)
            v = piezas.get(s, " ")
            return " PNBRQK".index(v.upper()), v.islower(), (c + 7 - f) % 2 == 0
        if cual == 0:
            for c in range(7, -1, -1):
                for f in range(8, -1, -1):
                    self._casilla_normal(f, c, que(min(f, 7), c))
            return
        for c in range(7, -1, -1):
            for f in range(7, -1, -1):
                t, negra, oscura = que(f, c)
                d = self.sitio(f, c)
                if cual == 1:
                    self.dibujo(d, F.battle(t, not negra) if t else F.palabra(0, 0x5B1E))
                else:
                    self._casilla_rpg(d, t, negra, oscura)

    def _casilla_rpg(self, d, t, negra, oscura):
        """b00:6952."""
        if t:
            self.dibujo(d, F.rpg_anda(t, not negra)[0])
        elif oscura:
            self.dibujo(d, 0xBF80, 8)
            self.dibujo(d + 0x400, 0xBF80, 8)
        else:
            self.dibujo(d, F.palabra(0, 0x5CC2))
        self.dibujo(d + 0x800, 0xE080 if t >= 4 and not negra else 0xBF80, 4)

    def _casilla_normal(self, f, c, q):
        """b00:6A70: 16x16 y un marco; la fila 8 es el canto."""
        t, negra, oscura = q
        d = self.sitio(f, c)
        if f == 8:
            p = F.palabra(0, 0x5AA2 + (2 if oscura else 0))
        elif t:
            p = F.normal(t, negra, oscura, f == 0)
        else:
            p = F.palabra(0, 0x5A9A + (2 if oscura else 0) + (4 if f else 0))
        self.dibujo(d, p)
        c1, c2 = (0xDD, 0x99) if oscura else (0x99, 0xDD)    # C06D, C06C
        n = 13
        if f == 0:
            c1 = 0
        elif f == 8:
            n, c1, c2 = 3, c2, 0xBB if c2 == 0xDD else 0x88
        d -= 1
        for i in range(3 + n):
            self.v[d] = self.v[d + 9] = c1 if i < 3 else c2
            d += 128
        if f < 8:
            for _ in range(4):
                self.v[d:d + 10] = bytes([c2]) * 10
                d += 128

    # ------------------------------------------------------------ lo que se ve
    def puntos(self):
        out = []
        for b in self.v:
            out += [b] if self.sc8 else [b >> 4, b & 15]
        return out

    def con_sprites(self):
        px = self.puntos()
        for n in range(31, -1, -1):
            s = self.sprites[n]
            if not s:
                continue
            y, x, p, col = s
            for i, f in enumerate(F.sprite(p >> 2)):
                for k in range(16):
                    if f >> (15 - k) & 1 and 0 <= y + 1 + i < 212 and x + k < 256:
                        px[(y + 1 + i) * 256 + x + k] = col
        return px

    def imagen(self, pal=None):
        from PIL import Image
        im = Image.new("RGB", (256, 212))
        r = [tuple(v * 255 // 7 for v in (pal[i] if not self.sc8 else F.gris8(i))) for i in range(256 if self.sc8 else 16)]
        im.putdata([r[c] for c in self.con_sprites()])
        return im


# ---------------------------------------------------------------- las pantallas de fuera de la partida (banco 7)
def _imagen(p, n, dest):
    a, h, d, _ = F.imagen(n)
    p.pinta(dest, [d[i * a:(i + 1) * a] for i in range(h)])


def creditos():
    """b07:5E11."""
    p = Pantalla()
    for a in (0x5E7A, 0x5E8A, 0x5EAC, 0x5EBE):
        p.texto(7, a, 1)
    return p, [NEGRO, GRIS] + [NEGRO] * 14


def portada(rotulo=True):
    """b07:5ED9."""
    p = Pantalla()
    _imagen(p, 0, 0)
    _imagen(p, 10, 0x40)
    if rotulo:
        _imagen(p, 1, 0x3018)
    return p, F.paleta(7, 0x5F4F)


TINTA = (7, 0x0C, 4)                                 # 49C5 y 63D3


def personajes(t):
    """b07:6343: las seis piezas de cada bando y sus nombres."""
    p = Pantalla()
    tab = F.palabras(7, F.palabra(7, 0x6474 + 2 * t), 12)
    for lado in range(2):
        for i in range(6):
            d = 0x0F1E + 0x36 * lado + i * 0xD00
            p.dibujo(d, tab[lado * 6 + i])
            if t == 0:
                p.dibujo(d + 0x800, F.palabra(7, 0x5D8B))
            elif t == 2 and lado == 1 and i >= 3:
                p.dibujo(d + 0x800, 0xE080, 8)
    for i in range(6):
        p.texto(7, 0x64DA + 9 * i, TINTA[t])
    return p, F.paleta(7, 0x647A + 32 * t)


def menu(opcion=0, contra=0, nivel=1):
    """b07:60B3, en SCREEN 8."""
    p = Pantalla(sc8=True)
    p.texto(7, 0x62F1 if contra else 0x62D1, 0x40)
    if not contra:
        p.escribe(0xBA58, str(nivel), 0x40)
    p.texto(7, 0x6331 if contra else 0x631F, 0x40)
    for a in (0x6234, 0x6247, 0x625A):
        p.texto(7, a, 0x40)
    for i in range(3):
        for k in range(2):
            p.dibujo(0x13B4 + 0x2800 * i + 8 * k, F.palabra(7, 0x626D + 2 * i) + 192 * k, 24)
    for k in range(2):
        p.dibujo(0x1814 + 0x2800 * opcion + 8 * k, 0xE700 + 128 * k)
    return p, None


def historia(pagina=1):
    """b07:6693, en SCREEN 8."""
    p = Pantalla(sc8=True)
    _imagen(p, 2, 0x0A10)
    _imagen(p, 3, 0x0A80)
    a, n = (0x677D, 7) if pagina == 1 else (0x6854, 9)
    for _ in range(n):
        p.texto(7, a, 7)
        a += F.lee(7, a + 2, 64).index(0) + 3
    return p, None


def escena(t, pierden_negras, fondo=None):
    """b07:6510: la escena del mate, encima de lo que hubiera."""
    p = fondo or Pantalla()
    for y in range(128):
        p.v[0x151F + 128 * y:0x151F + 128 * y + 64] = bytes(64)
    _imagen(p, 4 + 2 * t + pierden_negras, 0x141E)
    p.sprites = [None] * 32
    return p, F.paleta(7, 0x65D3 + 32 * (2 * t + pierden_negras))


def registro(jugadas, toca, numero, tinta, relojes=("0-00-00", "0-00-00"), falso=False):
    """b00:4DAB: las ultimas jugadas, de abajo arriba. jugadas: (origen, destino, da jaque, acaba); toca: 1, negras."""
    p = Pantalla()
    for y in (32, 33, 62, 63):
        p.v[y * 128:y * 128 + 128] = b"\x11" * 128
    for a in (0x4E89, 0x4EA2, 0x4EC4 if falso else 0x4EBC):
        p.texto(0, a, tinta)
    a = 0x5E20
    if not toca:
        numero, a = numero - 1, 0x5E58
    for o, d, jaque, acaba in reversed(jugadas):
        p.escribe(a + 4, o.upper() + ("z" if acaba else "-") + d.upper() + ("z" if jaque else " "), tinta)
        toca ^= 1
        if toca:
            a -= 0x38
        else:
            p.escribe(a - 0x14, "%03d" % numero, tinta)
            numero -= 1
            a -= 0x3C8
        if a < 0x2000:
            break
    p.escribe(0x041C, "white   " + relojes[0], tinta)
    p.escribe(0x081C, "black   " + relojes[1], tinta)
    return p
