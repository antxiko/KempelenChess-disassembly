#!/usr/bin/env python3
"""Las imagenes fijas de la web, dibujadas desde la ROM con tools/pantalla.py. Las que llevan rotulos nuestros salen dos
veces: nombre.png en espanol y nombre_en.png en ingles; las grandes, ademas, reducidas (_peq).

Uso: imagenes.py <carpeta>
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from PIL import Image, ImageDraw, ImageFont  # noqa: E402

import formatos as F  # noqa: E402
import pantalla as D  # noqa: E402

LETRA = "C:/Windows/Fonts/segoeui.ttf"
FONDO, TINTA, GRIS = (24, 28, 32), (240, 240, 240), (160, 170, 180)
PIEZAS = {"es": ("peón", "caballo", "alfil", "torre", "dama", "rey"), "en": ("pawn", "knight", "bishop", "rook", "queen", "king")}
BANDO = {"es": ("blancas", "negras"), "en": ("white", "black")}


def letra(n):
    return ImageFont.truetype(LETRA, n)


def guarda(im, d, nombre, en=False, peq=None):
    r = os.path.join(d, nombre + ("_en" if en else "") + ".png")
    im.save(r)
    if peq:
        im.resize((im.width // peq, im.height // peq), Image.BOX).save(r[:-4] + "_peq.png")
    print(os.path.basename(r), im.size, flush=True)


def ampliada(im, k=2):
    return im.resize((im.width * k, im.height * k), Image.NEAREST)


def rgb(pal):
    return [tuple(v * 255 // 7 for v in c) for c in pal]


def trozo(filas, pal):
    """Un dibujo de SCREEN 5 (lista de lineas) a imagen."""
    c = rgb(pal)
    im = Image.new("RGB", (len(filas[0]) * 2, len(filas)))
    im.putdata([c[q] for f in filas for b in f for q in (b >> 4, b & 15)])
    return im


def casilla(t, letra_pieza, sitio="d4", grande=False):
    """La casilla entera del tablero t con esa pieza, recortada de un tablero dibujado."""
    p = D.Pantalla()
    p.tablero(t, {sitio: letra_pieza} if letra_pieza else {})
    c, f = ord(sitio[0]) - 97, 8 - int(sitio[1])
    x, y = 46 + 20 * c, 24 + 20 * f
    return p.imagen(F.PALETAS[t]).crop((x - 2, y, x + 18, y + 20))


def hoja_piezas(t, L):
    k, w, h = 5, 128, 150
    im = Image.new("RGB", (70 + 6 * w, 2 * h + 10), FONDO)
    d = ImageDraw.Draw(im)
    for b in range(2):
        d.text((6, 50 + b * h), BANDO[L][b], fill=GRIS, font=letra(15))
        for i, q in enumerate("PNBRQK"):
            c = ampliada(casilla(t, q.lower() if b else q), k)
            im.paste(c, (76 + i * w, 8 + b * h))
            d.text((76 + i * w + 50, 8 + b * h + 116), PIEZAS[L][i], fill=TINTA, font=letra(16), anchor="mm")
    return im


def hoja_dibujos(L, que):
    """Los dibujos de cada animacion, en fila: explosiones del BATTLE, andar y caer del RPG."""
    t = 1 if que.startswith("explosion") else 2
    k0 = 6 if t == 2 else 5                          # el rey no explota nunca, y su segundo dibujo no lo es
    fs = {"explosion": F.explosion, "explosion_tabla": F.explosion_en_la_tabla, "anda": F.rpg_anda, "cae": F.rpg_cae}[que]
    n = max(len(fs(i, b)) for i in range(1, k0 + 1) for b in (0, 1))
    k, w = 4, 70
    im = Image.new("RGB", (2 * (110 + n * w) + 20, k0 * 74 + 34), FONDO)
    d = ImageDraw.Draw(im)
    for b in range(2):
        x0 = b * (120 + n * w)
        d.text((x0 + 8, 6), BANDO[L][b], fill=GRIS, font=letra(16))
        for i in range(k0):
            d.text((x0 + 8, 34 + i * 74 + 22), PIEZAS[L][i], fill=TINTA, font=letra(16))
            for j, p in enumerate(fs(i + 1, not b)):
                im.paste(ampliada(trozo(F.dibujo(p), F.PALETAS[t]), k), (x0 + 84 + j * w, 34 + i * 74))
    return im


SPR = {"es": ["la mano (sin uso)"] + ["silueta: " + x for x in PIEZAS["es"]] + ["marco redondo: casilla vacía (BATTLE)", "marco", "LOCK ON: hay algo que comer (BATTLE)", "repetir la partida", "registro de jugadas", "NEW: otra partida",
              "cambiar de lado", "que mueva el ordenador", "el dedo del menú", "rendirse"],
       "en": ["the hand (unused)"] + ["outline: " + x for x in PIEZAS["en"]] + ["round frame: empty square (BATTLE)", "frame", "LOCK ON: something to capture (BATTLE)", "replay the game", "list of moves", "NEW: another game",
              "swap sides", "let the computer move", "the menu finger", "resign"]}


def hoja_sprites(L):
    k, w, h = 4, 300, 76
    im = Image.new("RGB", (3 * w, 6 * h), FONDO)
    d = ImageDraw.Draw(im)
    for n in range(17):
        x, y = n % 3 * w + 8, n // 3 * h + 6
        d.rectangle((x, y, x + 63, y + 63), fill=(40, 48, 90))
        for j, f in enumerate(F.sprite(n)):
            for i in range(16):
                if f >> (15 - i) & 1:
                    d.rectangle((x + i * k, y + j * k, x + i * k + 3, y + j * k + 3), fill=(255, 255, 255))
        t = SPR[L][n].split(": ", 1) if len(SPR[L][n]) > 26 else [SPR[L][n]]
        for i, r in enumerate(t):
            d.text((x + 72, y + 18 + 20 * i - 8 * (len(t) - 1)), r, fill=TINTA, font=letra(14))
    return im


def letras():
    im = Image.new("RGB", (32 * 10 + 2, 3 * 10 + 2), (30, 40, 90))
    for n in range(96):
        for y, b in enumerate(F.lee(0, 0x444D + 8 * n, 8)):
            for x in range(8):
                if b >> x & 1:
                    im.putpixel((2 + n % 32 * 10 + x, 2 + n // 32 * 10 + y), (255, 255, 255))
    return ampliada(im, 3)


def hoja_casillas(L):
    """Lo que vale atacar cada casilla: la tabla de las blancas, la de las negras y la de las negras como tendria que ser."""
    r = F.ram_inicial()
    bl = [r[0xD755 + c] for c in range(120)]
    ne = [r[0xD6DD + c] for c in range(120)]
    bien = ne[:]
    for i, v in enumerate(r[0xD672:0xD680]):
        bien[21 + i] = v
    tt = {"es": ("Blancas: lo que les vale\natacar cada casilla", "Negras: la tabla,\ntal como está en el cartucho", "Negras: con las 14 casillas\nen su sitio"),
          "en": ("White: what attacking\neach square is worth", "Black: the table,\nas it is in the cartridge", "Black: with the 14 squares\nin their place")}[L]
    k = 34
    im = Image.new("RGB", (3 * (8 * k + 40) + 10, 8 * k + 90), FONDO)
    d = ImageDraw.Draw(im)
    for n, t in enumerate((bl, ne, bien)):
        x0 = 30 + n * (8 * k + 40)
        d.multiline_text((x0, 6), tt[n], fill=TINTA, font=letra(15), spacing=2)
        for f in range(8):
            d.text((x0 - 12, 56 + (7 - f) * k + k // 2), str(f + 1), fill=GRIS, font=letra(13), anchor="mm")
            for c in range(8):
                s = 21 + 10 * f + c
                v = t[s]
                x, y = x0 + c * k, 56 + (7 - f) * k
                d.rectangle((x, y, x + k - 2, y + k - 2), fill=(30 + 18 * v, 44 + 30 * v, 60 + 12 * v))
                falta = 21 <= s < 35 and n
                if falta:
                    d.rectangle((x, y, x + k - 2, y + k - 2), outline=(255, 110, 90) if n == 1 else (120, 230, 140), width=2)
                d.text((x + k // 2 - 1, y + k // 2 - 1), str(v), fill=TINTA, font=letra(15), anchor="mm")
        for c in range(8):
            d.text((x0 + c * k + k // 2, 56 + 8 * k + 8), "abcdefgh"[c], fill=GRIS, font=letra(13), anchor="mm")
    return im


SIN_USO = ([0xA480, 0xA780, 0xAA80, 0xAB00, 0xAB80, 0xAC00], [0xB680] + list(range(0xBA00, 0xBC80, 0x80)) + [0xC800, 0xC880, 0xCF00, 0xDD00, 0xDD80])


def hoja_sin_uso():
    """Los dibujos de 16x16 a los que no apunta nada, con su direccion en la ROM."""
    w = 78
    im = Image.new("RGB", (9 * w + 8, 2 * 94 + 94), FONDO)
    d = ImageDraw.Draw(im)
    n = 0
    for t, l in enumerate(SIN_USO):
        for p in l:
            x, y = 8 + n % 9 * w, 6 + n // 9 * 94
            im.paste(ampliada(trozo(F.dibujo(p), F.PALETAS[t + 1]), 4), (x, y))
            d.text((x + 32, y + 76), "%04X" % p, fill=GRIS, font=letra(14), anchor="mm")
            n += 1
    return im.crop((0, 0, im.width, (n + 8) // 9 * 94 + 4))


def impresora():
    """Lo que sale por el puerto con F5: tiras de 512 columnas de ocho agujas (ESC S0512), con avance de 12/144 de pulgada."""
    import partida as P
    with open(os.path.join(F.RAIZ, "tools", "partidas", "nivel_1.json"), encoding="utf-8") as f:
        g = json.load(f)
    j = P.Juego(tablero=0, nivel=1, espera=g["espera"])
    m = j.m
    for i in range(0, 20, 2):
        j.jugada(*g["jugadas"][i])
    j.opcion(2)
    m.n_papel.value = 0
    j.pulsa("F5", cuadros=6, suelta=6)
    m.hasta(P.BUCLE, tope=60000)
    b = bytes(m.papel[:m.n_papel.value])
    tiras, i = [], 0
    while True:
        i = b.find(b"\x1bS0512", i)
        if i < 0:
            break
        tiras.append(b[i + 6:i + 518])
        i += 518
    im = Image.new("RGB", (512, 8 * len(tiras)), (250, 250, 245))
    for n, t in enumerate(tiras):
        for x, v in enumerate(t):
            for k in range(8):
                if v >> k & 1:
                    im.putpixel((x, n * 8 + k), (30, 30, 30))
    return im


def posicion(t, piezas, **k):
    p = D.Pantalla()
    p.marco(t, 1)
    p.tablero(t, piezas, **k)
    return ampliada(p.imagen(F.PALETAS[t]))


def main(d):
    os.makedirs(d, exist_ok=True)
    N = ("normal", "battle", "rpg")
    for L in ("es", "en"):
        for t in range(3):
            guarda(hoja_piezas(t, L), d, "piezas_" + N[t], L == "en")
        guarda(hoja_dibujos(L, "explosion"), d, "dibujos_battle_explosion", L == "en")
        guarda(hoja_dibujos(L, "explosion_tabla"), d, "dibujos_battle_explosion_tabla", L == "en")
        guarda(hoja_dibujos(L, "anda"), d, "dibujos_rpg_andar", L == "en")
        guarda(hoja_dibujos(L, "cae"), d, "dibujos_rpg_caer", L == "en")
        guarda(hoja_sprites(L), d, "sprites", L == "en")
        guarda(hoja_casillas(L), d, "tabla_casillas", L == "en", peq=2)
    guarda(letras(), d, "letras")
    guarda(hoja_sin_uso(), d, "dibujos_sin_uso")
    guarda(impresora(), d, "papel_impresora")
    for t in range(3):
        guarda(posicion(t, D.INICIAL), d, "tablero_" + N[t])
        p, pal = D.personajes(t)
        guarda(ampliada(p.imagen(pal)), d, "pantalla_personajes_" + N[t])
        for n in (0, 1):
            fin = {"f3": "P", "g4": "P", "f2": " ", "g2": " ", "h4": "q", "d8": " ", "e5": "p", "e7": " "} if not n else {"e3": "P", "e2": " ", "f6": "p", "f7": " ", "d4": "P", "d2": " ", "g5": "p", "g7": " ", "h5": "Q", "d1": " "}
            q = {k: v for k, v in {**D.INICIAL, **fin}.items() if v != " "}
            p = D.Pantalla()
            p.marco(t, 1)
            p.tablero(t, q)
            p, pal = D.escena(t, n, p)
            guarda(ampliada(p.imagen(pal)), d, "mate_%s_%s" % (N[t], ("blancas", "negras")[n]))
    guarda(posicion(0, D.INICIAL, reves=True), d, "tablero_normal_del_reves")
    for n, q in (("creditos", D.creditos()), ("portada", D.portada()), ("portada_sin_rotulo", D.portada(False)), ("menu", D.menu()), ("menu_dos_jugadores", D.menu(3, 1)), ("historia_1", D.historia(1)), ("historia_2", D.historia(2))):
        guarda(ampliada(q[0].imagen(q[1])), d, "pantalla_" + n)
    p = D.Pantalla()
    p.texto(7, 0x5FBD, 7)
    guarda(ampliada(p.imagen(F.paleta(7, 0x5F4F))), d, "pantalla_prueba_sonido")
    with open(os.path.join(F.RAIZ, "tools", "partidas", "nivel_1.json"), encoding="utf-8") as f:
        g = json.load(f)
    j = [(o, q, int(s[-1] == "+"), int(s[-1] == "#")) for (o, q), s in zip(g["jugadas"], g["san"])]
    n = len(j)
    p = D.registro(j, n % 2, n // 2 + 1, 7)
    guarda(ampliada(p.imagen([D.NEGRO, D.GRIS] + F.PALETAS[0][2:])), d, "pantalla_registro")
    p = D.Pantalla()
    p.tablero(0, {"h8": "k", "f7": "Q", "g6": "K"})
    p.texto(0, 0x519A, 7)
    guarda(ampliada(p.imagen(F.PALETAS[0])), d, "pantalla_ahogado")


if __name__ == "__main__":
    main(sys.argv[1])
