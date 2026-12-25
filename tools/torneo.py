#!/usr/bin/env python3
"""Partidas enteras contra el cartucho, solo con las teclas. Las jugadas del jugador las piensa tools/motor.c; las del
cartucho salen del cartucho. Cada una queda en tools/partidas/nivel_N[_t].json: jugadas, cuadros pensados y profundidad.

Uso:  torneo.py <nivel> [tablero] [ms por jugada] [sufijo]
"""
import json
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
from motor import Ajedrez  # noqa: E402

CARPETA = os.path.join(F.RAIZ, "tools", "partidas")


def juega(nivel, tablero=0, ms=1000, semilla=0, tope=150, avisa=False):
    j, a = P.Juego(tablero=tablero, nivel=nivel, espera=semilla), Ajedrez()
    m, san, info, fin = j.m, [], [], ""
    while len(san) < 2 * tope:
        de, al, nota, _ = a.piensa(ms)
        san.append(a.mueve(de, al))
        c = m.cuadro
        assert j.jugada(de, al), "el cartucho no admite %s%s" % (de, al)
        r = j.registro()
        assert r[len(san) - 1][:2] == (de, al), r[-2:]
        if len(r) == len(san):                       # no ha contestado: mate o ahogado
            fin = "1-0" if san[-1][-1] == "#" else "tablas (ahogado)"
            break
        o, d, jaque, acaba = r[-1]
        s = a.mueve(o, d)
        assert s, "jugada ilegal del cartucho: %s%s" % (o, d)
        san.append(s)
        info.append(dict(cuadros=m.cuadro - c, prof=m.b(0xD636), unidades=m.w(0xDBD1), nota=nota))
        assert a.tablero() == j.tablero(), "tableros distintos"
        if avisa:
            print("%3d. %-8s %-8s %6d cuadros, prof %d, nota %d" % (len(san) // 2, san[-2], s, info[-1]["cuadros"], info[-1]["prof"], nota), flush=True)
        if acaba:
            fin = "0-1" if s[-1] == "#" else "tablas (ahogado)"
            break
    return dict(nivel=nivel, tablero=tablero, espera=semilla, fin=fin, san=san, jugadas=[list(x[:2]) for x in j.registro()], respuestas=info, cuadros=m.cuadro), j


if __name__ == "__main__":
    os.makedirs(CARPETA, exist_ok=True)
    n = int(sys.argv[1])
    t = int(sys.argv[2]) if len(sys.argv) > 2 else 0
    ms = int(sys.argv[3]) if len(sys.argv) > 3 else 1000
    suf = sys.argv[4] if len(sys.argv) > 4 else ""
    t0 = time.time()
    g, _ = juega(n, t, ms, semilla=7 * int(suf or 0), avisa=True)
    with open(os.path.join(CARPETA, "nivel_%d%s.json" % (n, "_" + suf if suf else "")), "w", encoding="utf-8") as f:
        json.dump(g, f)
    print(g["fin"], len(g["san"]), "medias jugadas", g["cuadros"], "cuadros;", round(time.time() - t0), "s")
