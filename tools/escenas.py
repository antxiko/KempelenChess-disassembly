#!/usr/bin/env python3
"""Los GIF: partidas jugadas con las teclas en el cartucho ejecutado, a su ritmo (59,92 cuadros por segundo; se guarda uno
de cada dos y solo los que cambian), y las animaciones de las piezas, dibujadas desde la ROM con el ritmo medido.
Las esperas sin nada que ver se dejan en `tope` segundos.

Uso: escenas.py <carpeta> [nombre...]
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from PIL import Image, ImageDraw  # noqa: E402

import formatos as F  # noqa: E402
import imagenes as I  # noqa: E402
import partida as P  # noqa: E402

HZ = 3579545 / (228 * 262)


class Camara:
    def __init__(self, m, cada=2, tope=2.5, zona=None):
        self.m, self.n, self.tope, self.zona = m, cada, tope, zona
        self.fotos, self.t = [], []
        m.pinta()
        m.corre(1)
        self.k, self.c0 = 0, m.cuadro
        m.cada = self.mira

    def mira(self, m):
        self.k += 1
        if self.k % self.n:
            return
        crudo = bytes(m.px) + bytes([m.vr[18]])
        if self.fotos and crudo == self.ultimo:
            return
        self.ultimo = crudo
        im = m.foto()
        self.fotos.append(im.crop(self.zona) if self.zona else im)
        self.t.append(m.cuadro)

    def guarda(self, d, nombre, final=2.0):
        m = self.m
        m.cada = None
        t = self.t + [m.cuadro]
        dur = [min((b - a) / HZ, self.tope) for a, b in zip(t, t[1:])]
        dur[-1] = max(dur[-1], final)
        anima(self.fotos, dur, os.path.join(d, nombre + ".gif"))


def anima(fotos, dur, ruta):
    """Paleta comun si caben todos los colores; la duracion se redondea sobre el tiempo acumulado."""
    col = {}
    for im in fotos:
        for _, c in im.getcolors(65536):
            col[c] = 1
    cs, ac, hecho = [], 0.0, 0
    for s in dur:
        ac += s * 100
        k = max(2, round(ac - hecho))
        hecho += k
        cs.append(k * 10)
    if len(col) <= 256:
        orden = sorted(col)
        q = Image.new("P", (1, 1))
        q.putpalette([v for c in orden for v in c] + [0] * (768 - 3 * len(orden)))
        ps = [im.quantize(palette=q, dither=Image.Dither.NONE) for im in fotos]
    else:
        ps = [im.quantize(256, dither=Image.Dither.NONE) for im in fotos]
    ps[0].save(ruta, save_all=True, append_images=ps[1:], duration=cs, loop=0, optimize=False)
    print(os.path.basename(ruta), len(ps), "imagenes, %.1f s, %d KB, %d colores" % (sum(cs) / 1000, os.path.getsize(ruta) // 1024, len(col)), flush=True)


# ---------------------------------------------------------------- las escenas
def portada(d):
    j = P.Juego(a_la_partida=False)
    j.m.hasta(0x5E73)
    c = Camara(j.m, cada=2)
    j.m.hasta(0x5F46, tope=3000)
    j.m.corre(100)
    c.guarda(d, "gif_portada", 0.5)


def menu(d):
    j = P.Juego(a_la_partida=False)
    j.al_menu()
    c = Camara(j.m)
    m = j.m
    m.corre(40)
    for t in ("abajo", "abajo", "abajo", "A", "A", "abajo", "A", "A", "A", "arriba", "arriba"):
        j.pulsa(t, cuadros=8, suelta=22)
    j.pulsa("A")
    m.hasta(0x6413, tope=6000)
    m.corre(80)
    j.pulsa("A")
    m.hasta(P.BUCLE, tope=6000)
    m.corre(60)
    c.guarda(d, "gif_menu", 1.5)


def jugadas(d, nombre, t, lista, contra=0, nivel=1, antes=(), final=2.0, tras=None, tope=2.5, cada=3):
    j = P.Juego(tablero=t, nivel=nivel, contra=contra)
    for a in antes:
        assert j.jugada(*a), a
    c = Camara(j.m, cada=cada, tope=tope)
    for a in lista:
        assert j.jugada(*a), a
        j.m.corre(20)
    if tras:
        tras(j)
    c.guarda(d, nombre, final)
    return j


ESCANDINAVA = [("e2", "e4"), ("d7", "d5"), ("e4", "d5"), ("d8", "d5"), ("b1", "c3"), ("d5", "e5"), ("f1", "e2"), ("c8", "g4"), ("d2", "d4"), ("g4", "e2"), ("g1", "e2"), ("e5", "a5")]


def comer(d):
    for t, n in enumerate(("normal", "battle", "rpg")):
        k = 5 if t == 0 else 12                      # en el NORMAL el marco va punto a punto: con dos comidas basta
        jugadas(d, "gif_%s_se_mueven_y_comen" % n, t, ESCANDINAVA[2 if t == 0 else 1:k], contra=1, antes=ESCANDINAVA[:2 if t == 0 else 1], cada=4 if t == 0 else 2)


def especiales(d):
    ita = [("e2", "e4"), ("e7", "e5"), ("g1", "f3"), ("b8", "c6"), ("f1", "c4")]
    jugadas(d, "gif_enroque", 0, [("e1", "g1")], contra=1, antes=ita + [("f8", "c5")])
    jugadas(d, "gif_al_paso", 0, [("d7", "d5"), ("e5", "d6")], contra=1, antes=[("e2", "e4"), ("a7", "a6"), ("e4", "e5")])
    jugadas(d, "gif_corona", 0, [("b7", "a8")], contra=1, antes=[("e2", "e4"), ("d7", "d5"), ("e4", "d5"), ("c7", "c6"), ("d5", "c6"), ("g8", "f6"), ("c6", "b7"), ("b8", "d7")])
    jugadas(d, "gif_jaque", 0, [("d1", "h5")], contra=1, antes=[("e2", "e4"), ("f7", "f6")])
    loyd = "e2e3 a7a5 d1h5 a8a6 h5a5 h7h5 a5c7 a6h6 h2h4 f7f6 c7d7 e8f7 d7b7 d8d3 b7b8 d3h7 b8c8 f7g6 c8e6".split()
    loyd = [(x[:2], x[2:]) for x in loyd]
    jugadas(d, "gif_ahogado", 0, loyd[-3:], contra=1, antes=loyd[:-3], tras=lambda j: j.m.corre(60))


def aviso(d):
    j = P.Juego(tablero=0, contra=1)
    c = Camara(j.m)
    j.jugada("e2", "e5")
    j.m.corre(40)
    c.guarda(d, "gif_jugada_ilegal")


def en_partida(d):
    """SELECT y sus seis opciones, HOME y DEL."""
    j = P.Juego(tablero=0, nivel=2)
    for a in (("e2", "e4"), ("g1", "f3")):
        j.jugada(*a)
    m = j.m
    c = Camara(m)
    m.corre(40)
    j.pulsa("HOME", cuadros=6, suelta=90)
    c.guarda(d, "gif_consejo")
    c = Camara(m)
    j.pulsa("SELECT", cuadros=6, suelta=40)
    for _ in range(5):
        j.pulsa("abajo", cuadros=4, suelta=22)
    j.pulsa("SELECT", cuadros=6, suelta=30)
    c.guarda(d, "gif_menu_de_la_partida")
    c = Camara(m)
    m.corre(30)
    j.pulsa("DEL", cuadros=4, suelta=4)
    m.hasta(P.BUCLE)
    m.corre(60)
    c.guarda(d, "gif_deshacer")
    c = Camara(m)
    j.opcion(4)
    m.corre(60)
    c.guarda(d, "gif_cambiar_de_lado")
    c = Camara(m)
    j.opcion(3)
    m.corre(60)
    c.guarda(d, "gif_mueve_el_ordenador")
    c = Camara(m)
    j.opcion(2)
    m.corre(120)
    j.pulsa("SELECT", cuadros=6, suelta=60)
    c.guarda(d, "gif_registro")
    c = Camara(m, tope=1.0)
    m.hasta(P.BUCLE)
    j.pulsa("SELECT", cuadros=6, suelta=12)
    while m.b(0xC064) != 1:
        j.pulsa("abajo", cuadros=4, suelta=4)
    j.pulsa("A", cuadros=4, suelta=30)
    m.hasta(P.BUCLE, tope=20000)
    c.guarda(d, "gif_repetir")


def pensando(d):
    j = P.Juego(tablero=1, nivel=3)
    for a in (("e2", "e4"), ("g1", "f3"), ("f1", "c4")):
        j.jugada(*a)
    c = Camara(j.m, tope=1.5)
    assert j.jugada("d2", "d3")
    j.m.corre(30)
    c.guarda(d, "gif_pensando")


def demo(d):
    j = P.Juego(a_la_partida=False)
    j.m.hasta(0x4A1D, tope=9000)
    c = Camara(j.m, tope=1.5)
    j.m.hasta(0x4A3F, tope=30000)
    c.guarda(d, "gif_demostracion")


def historia(d):
    j = P.Juego(tablero=0, nivel=1)
    j.m.hasta(P.BUCLE)
    j.opcion(5)
    m = j.m
    m.hasta(0x653E, tope=600)
    j.pulsa("A")
    m.hasta(0x6693, tope=6000)
    m.corre(60)
    c = Camara(m, cada=6, tope=2.0)
    m.hasta(0x6085, tope=9000)
    m.corre(120)
    m.hasta(0x6085, tope=9000)
    m.corre(200)
    c.guarda(d, "gif_historia")


def sonido(d):
    j = P.Juego(a_la_partida=False)
    m = j.m
    m.hasta(0x5E73)
    m.tecla("arriba")
    m.hasta(0x5F6F, tope=3000)
    m.tecla()
    c = Camara(m)
    for _ in range(10):
        m.hasta(0x6085, tope=3000)
        m.corre(70)
        j.pulsa("A", cuadros=4, suelta=4)
    c.guarda(d, "gif_prueba_de_sonido")


def _repite(j, g, camara):
    for i in range(0, len(g["jugadas"]), 2):
        j.jugada(*g["jugadas"][i])
        if camara:
            camara()


def mates(d):
    """Los seis finales: el mate del loco en cada tablero, por cada bando."""
    for t, n in enumerate(("normal", "battle", "rpg")):
        for negras, l in ((0, [("f2", "f3"), ("e7", "e5"), ("g2", "g4"), ("d8", "h4")]), (1, [("e2", "e3"), ("f7", "f6"), ("d2", "d4"), ("g7", "g5"), ("d1", "h5")])):
            def tras(j):
                j.pulsa("A")
                j.m.hasta(0x6085, tope=3000)
                j.m.corre(90)
            jugadas(d, "gif_mate_%s_%s" % (n, ("blancas", "negras")[negras]), t, l[-1:], contra=1, antes=l[:-1], tras=tras, final=2.5)


def partida_entera(d, nivel=7, ms=900):
    """Una partida entera, una imagen por jugada, y el mate. La respuesta del cartucho se vuelve a pensar de verdad."""
    with open(os.path.join(F.RAIZ, "tools", "partidas", "nivel_%d.json" % nivel), encoding="utf-8") as f:
        g = json.load(f)
    j = P.Juego(tablero=g["tablero"], nivel=nivel, espera=g["espera"])
    m = j.m
    fotos, dur = [], []

    def foto(s):
        b = m.guarda()                               # la respuesta depende del cuadro: la foto no puede gastar tiempo
        m.pinta()
        m.corre(2)
        fotos.append(m.foto())
        dur.append(s)
        m.pinta(False)
        m.carga(b)
    foto(1.0)
    n = len(g["jugadas"])
    for i in range(0, n, 2):
        j.jugada(*g["jugadas"][i], tope=100000)
        r = [list(x[:2]) for x in j.registro()]
        assert r == g["jugadas"][:len(r)], (i, r[-2:], g["jugadas"][i:i + 2])
        foto(0.9)
    j.pulsa("A")
    m.hasta(0x6085, tope=3000)
    foto(4.0)
    anima(fotos, dur, os.path.join(d, "gif_partida_nivel_%d.gif" % nivel))


# ---------------------------------------------------------------- dibujadas desde la ROM
def piezas(d):
    """Las doce a la vez: andan y caen en el RPG, explotan en el BATTLE. Los ritmos, medidos (tools/medidas.py ritmos)."""
    with open(os.path.join(F.RAIZ, "work", "ritmos.json"), encoding="utf-8") as f:
        ritmo = json.load(f)
    for nombre, t, fs, paso in (("gif_rpg_andan", 2, F.rpg_anda, ritmo["rpg_paso"]), ("gif_rpg_caen", 2, F.rpg_cae, ritmo["rpg_cae"]), ("gif_battle_explotan", 1, F.explosion, ritmo["battle_explota"])):
        lis = [(b, i, fs(i, not b)) for b in (0, 1) for i in range(1, 7 if t == 2 else 6)]
        anda = nombre == "gif_rpg_andan"
        n = 60 if anda else 7
        for L in ("es", "en"):
            fotos = []
            for k in range(12 if anda else n):
                im = Image.new("RGB", ((6 if t == 2 else 5) * 84 + 80, 2 * 96), I.FONDO)
                q = ImageDraw.Draw(im)
                for b, i, dib in lis:
                    x, y = 80 + (i - 1) * 84, b * 96
                    vacia = 0xBF80 if t == 2 else F.palabra(0, 0x5B1E)
                    entera = (F.rpg_anda(i, not b)[0] if t == 2 else F.battle(i, not b))
                    if anda:
                        p = dib[k % len(dib)]
                    else:
                        p = entera if k == 0 else dib[k - 1] if k <= len(dib) else vacia
                    im.paste(I.ampliada(I.trozo(F.dibujo(p), F.PALETAS[t]), 4), (x + 8, y + 6))
                    q.text((x + 40, y + 83), I.PIEZAS[L][i - 1], fill=I.TINTA, font=I.letra(14), anchor="mm")
                for b in (0, 1):
                    q.text((6, b * 96 + 28), I.BANDO[L][b], fill=I.GRIS, font=I.letra(15))
                fotos.append(im)
            s = paso / HZ
            dur = [s] * len(fotos)
            if not anda:
                dur[0], dur[-1] = 0.8, 0.8
            anima(fotos, dur, os.path.join(d, nombre + ("_en" if L == "en" else "") + ".gif"))


TODAS = dict(portada=portada, menu=menu, comer=comer, especiales=especiales, aviso=aviso, en_partida=en_partida, pensando=pensando, demo=demo, historia=historia, sonido=sonido, mates=mates, piezas=piezas, partida=partida_entera)

if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    for n in sys.argv[2:] or TODAS:
        TODAS[n](sys.argv[1])
