#!/usr/bin/env python3
"""Coteja lo que dibuja tools/pantalla.py desde la ROM con la VRAM del cartucho ejecutado. Escribe work/cotejo.json."""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantalla as D  # noqa: E402
import partida as P  # noqa: E402


def distintos(m, p):
    n = len(p.v)
    v = bytes(m.vram[:n])
    return sum(a != b for a, b in zip(v, p.v)), n


def paleta_de(m):
    return [(m.pal[i] >> 3 & 7, m.pal[i] >> 6 & 7, m.pal[i] & 7) for i in range(16)]


def tableros():
    """Los tres tableros: recien puestos, tras unas jugadas y del reves."""
    out = {}
    for t, n in enumerate(("NORMAL", "BATTLE", "RPG")):
        j = P.Juego(tablero=t, nivel=1, a_la_partida=False)
        j.al_menu()
        m = j.m
        sem = {}
        m.cada = None
        j.elige.__self__
        # la semilla con la que salen las piedras del RPG: al entrar en 5F13
        ent = m.hasta
        def hasta(*d, tope=6000):                    # noqa: E306
            if d == (P.BUCLE,):
                while True:
                    ent(0x5F13, tope=tope)
                    if m.banco[0] == 0:
                        break
                sem["s"] = m.w(0xC004)
            return ent(*d, tope=tope)
        m.hasta = hasta
        j.elige(t, 1)
        m.hasta = ent
        p = D.Pantalla()
        p.marco(t, sem["s"])
        p.tablero(t, D.INICIAL)
        out["tablero %s al empezar" % n] = distintos(m, p)
        out["paleta %s" % n] = (sum(a != b for a, b in zip(paleta_de(m), F.PALETAS[t])), 16)
        for a in (("e2", "e4"), ("g1", "f3"), ("f3", "e5"), ("f1", "c4")):
            if m.b(0xDBE0):
                break
            j.jugada(*a)
        p.tablero(t, j.tablero())
        out["tablero %s tras %d jugadas" % (n, len(j.registro()))] = distintos(m, p)
        # opcion TURN: el tablero del reves
        j.opcion(4)
        p.tablero(t, j.tablero(), reves=t == 0)            # BATTLE y RPG no giran
        out["tablero %s del reves" % n] = distintos(m, p)
    return out


def fuera():
    """Creditos, portada, personajes, menu, escenas del mate, historia y registro."""
    out = {}
    j = P.Juego(a_la_partida=False)
    m = j.m

    def mira(nombre, q, pag=0):
        p, pal = q
        v = bytes(m.vram[pag * 0x8000:pag * 0x8000 + len(p.v)])
        out[nombre] = (sum(a != b for a, b in zip(v, p.v)), len(v))
        if pal:
            out[nombre + ", paleta"] = (sum(a != b for a, b in zip(paleta_de(m), pal)), 16)

    m.hasta(0x5E73)
    mira("creditos", D.creditos(), 1)
    m.hasta(0x6085)
    mira("portada sin rotulo", D.portada(False))
    m.hasta(0x5F46, tope=3000)
    mira("portada", D.portada())
    for t in range(3):
        m.hasta(0x6426, tope=3000)
        mira("personajes %d" % t, D.personajes(t))
    j = P.Juego(a_la_partida=False)
    m = j.m
    j.al_menu()
    mira("menu", D.menu())
    j.pulsa("arriba", cuadros=8, suelta=8)
    j.pulsa("A", cuadros=8, suelta=8)
    mira("menu, nivel 2", D.menu(4, 0, 2))
    j.pulsa("arriba", cuadros=8, suelta=8)
    j.pulsa("A", cuadros=8, suelta=8)
    mira("menu, contra otro jugador", D.menu(3, 1))
    # el mate del loco: 1.f3 e5 2.g4 Qh4, en las dos direcciones y los tres tableros, contra otro jugador
    for t in range(3):
        for negras in (0, 1):
            j = P.Juego(tablero=t, contra=1)
            m = j.m
            loco = [("f2", "f3"), ("e7", "e5"), ("g2", "g4"), ("d8", "h4")]
            if negras:
                loco = [("e2", "e3"), ("f7", "f6"), ("d2", "d4"), ("g7", "g5"), ("d1", "h5")]
            for a in loco:
                assert j.jugada(*a), a
            assert m.banco[0] == 7
            fondo = D.Pantalla()
            fondo.v[:] = m.vram[:len(fondo.v)]
            j.pulsa("A")
            m.hasta(0x6085, tope=3000)
            mira("escena %d" % (4 + 2 * t + negras), D.escena(t, negras, fondo))
    m.hasta(0x6085, tope=3000)                       # nadie pulsa: la historia
    mira("historia 1", D.historia(1))
    m.hasta(0x6085, tope=6000)
    mira("historia 2", D.historia(2))
    for t in range(3):
        j = P.Juego(tablero=t, contra=1)
        m = j.m
        for a in [("e2", "e4"), ("e7", "e5"), ("d1", "h5"), ("b8", "c6"), ("f1", "c4"), ("g8", "f6"), ("h5", "e5"), ("c6", "e5")]:
            j.jugada(*a)
        n = len(j.registro())
        j.opcion(2)
        rel = [m.trozo(0xDC12, 7).decode(), m.trozo(0xDC24, 7).decode()]
        mira("registro %d, %d jugadas" % (t, n), (D.registro(j.registro(), j.turno, int(m.trozo(0xDBF6, 3)), D.TINTA[t], rel), None), 1)
    return out


if __name__ == "__main__":
    r = tableros()
    r.update(fuera())
    for k, (a, b) in r.items():
        print("%-34s %6d distintos de %d" % (k, a, b))
    with open(os.path.join(F.RAIZ, "work", "cotejo.json"), "w", encoding="utf-8") as f:
        json.dump(r, f)
