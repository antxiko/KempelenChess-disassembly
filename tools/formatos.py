#!/usr/bin/env python3
"""Los formatos del cartucho, leidos de los bytes de la ROM y con las mismas cuentas que el juego. Sin numpy ni PIL.

Dibujos: a cuatro bits por punto (SCREEN 5), tal cual van a la VRAM; los del menu y la historia, a un byte por punto
(SCREEN 8). Un puntero de dibujo es la direccion dentro de los primeros 64 KB de la ROM (b00:40B1). Las once imagenes
grandes van comprimidas por columnas (b07:6AED).
"""
import hashlib
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SHA1 = "a0c486d0"
with open(os.path.join(RAIZ, "kempelen.rom"), "rb") as _f:
    ROM = _f.read()
if not hashlib.sha1(ROM).hexdigest().startswith(SHA1):
    raise SystemExit("kempelen.rom no es el volcado de este desensamblado (sha1 %s...)" % SHA1)


def lee(b, a, n=1):
    """n bytes del banco b desde la direccion a, tal como la ve el juego."""
    o = b * 0x4000 + a - (0x4000 if b in (0, 7) else 0x8000)
    return ROM[o:o + n]


def palabra(b, a):
    r = lee(b, a, 2)
    return r[0] | r[1] << 8


def palabras(b, a, n):
    return [palabra(b, a + 2 * i) for i in range(n)]


def paleta(b, a):
    """32 bytes: por color, 0RRR0BBB y 00000GGG. Devuelve 16 (R, G, B) de 0 a 7."""
    c = lee(b, a, 32)
    return [(c[2 * i] >> 4 & 7, c[2 * i + 1] & 7, c[2 * i] & 7) for i in range(16)]


PALETAS = [paleta(0, 0x581A + 32 * i) for i in range(3)]             # los tres tableros
PIEZAS = ("peon", "caballo", "alfil", "torre", "dama", "rey")        # los tipos 1 a 6


def lista(a):
    """Una lista de dibujos acabada en cero (5B8A, 5C20)."""
    out = []
    while palabra(0, a):
        out.append(palabra(0, a))
        a += 2
    return out


def dibujo(p, lineas=16, ancho=8):
    """Las lineas de un dibujo de los primeros 64 KB."""
    return [ROM[p + i * ancho:p + (i + 1) * ancho] for i in range(lineas)]


def normal(tipo, negra, oscura, arriba):
    """b00:6A96: el dibujo de una pieza en el tablero NORMAL."""
    return palabra(0, 0x5AA6 + 2 * (tipo - 1) + (24 if negra else 0) + (12 if oscura else 0) + (48 if arriba else 0))


def battle(tipo, blanca):
    return palabra(0, 0x5B06 + 2 * (tipo - 1) + (12 if blanca else 0))


def explosion(tipo, blanca):
    """b00:66C7: los cuatro dibujos que ensena el cartucho cuando comen esa pieza en el BATTLE. La tabla lleva dos por
    pieza y las negras delante; 66F4 dobla el tipo una vez y no dos, y 6702 mira el color al reves: sale siempre
    la explosion de otra."""
    return palabras(0, 0x5B20 + 2 * (tipo - 1) + (0 if blanca else 24), 2) + palabras(0, 0x5B52, 2)


def explosion_en_la_tabla(tipo, blanca):
    """Los que le tocarian a esa pieza."""
    return palabras(0, 0x5B20 + 4 * (tipo - 1) + (24 if blanca else 0), 2) + palabras(0, 0x5B52, 2)


def rpg_anda(tipo, blanca):
    return lista(palabra(0, 0x5B72 + 2 * (tipo - 1) + (12 if blanca else 0)))


def rpg_cae(tipo, blanca):
    return lista(palabra(0, 0x5C08 + 2 * (tipo - 1) + (12 if blanca else 0)))


def imagen(n):
    """b07:6AC0: (ancho en bytes, alto, los bytes por filas)."""
    ancho, alto, lo, hi, ban = lee(7, 0x6B70 + 5 * n, 5)
    p = lo | hi << 8 | ban << 16
    col = bytearray()
    while ROM[p]:
        k = ROM[p]
        if k & 0x80:
            col += ROM[p + 1:p + 1 + (k & 0x7F)]
            p += 1 + (k & 0x7F)
        else:
            col += bytes([ROM[p + 1]]) * k
            p += 2
    assert len(col) == ancho * alto
    return ancho, alto, bytes(col[x * alto + y] for y in range(alto) for x in range(ancho)), p + 1


def letra(c):
    """Los 8 bytes de una letra (444D)."""
    return lee(0, 0x444D + 8 * (ord(c) - 32), 8)


def sprite(n):
    """Un sprite de 16x16 (5CF3): 16 numeros de 16 bits."""
    b = lee(0, 0x5CF3 + 32 * n, 32)
    return [b[i] << 8 | b[i + 16] for i in range(16)]


def ram_inicial():
    """b00:6D8A: lo que reparte por la RAM."""
    r, a = bytearray(0x10000), 0x6DAC
    while palabra(0, a):
        d, n = palabra(0, a), lee(0, a + 2)[0]
        r[d:d + n] = lee(0, a + 3, n)
        a += 3 + n
    return r


def gris8(v):
    """Un punto de SCREEN 8, GGGRRRBB, en (R, G, B) de 0 a 7."""
    return v >> 2 & 7, v >> 5, (0, 2, 4, 7)[v & 3]


# ---------------------------------------------------------------- el ajedrez
def casilla(s):
    """'e2' -> 35."""
    return int(s[1]) * 10 + 10 + ord(s[0]) - 96


def nombre(c):
    return "abcdefgh"[c % 10 - 1] + str(c // 10 - 1)
