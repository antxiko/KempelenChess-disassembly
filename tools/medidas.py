#!/usr/bin/env python3
"""Lo que se mide ejecutando el cartucho.

Uso: medidas.py ritmos      cuadros por paso de cada animacion -> work/ritmos.json
     medidas.py pensar      repite las partidas guardadas y mide cuanto piensa en cada jugada
     medidas.py niveles     tiempos y profundidad por nivel, de las partidas de tools/partidas
     medidas.py azar        la misma posicion con distintos valores de R
     medidas.py tabla       cuantas jugadas cambian si se arregla el bit de 6E21
     medidas.py perdidas    el fallo de 89F1, con y sin el
     medidas.py finales     dama y torre contra rey solo, y ahogados
     medidas.py maximo      un nivel que el menu no deja elegir: LEVEL MAXIMUM, puesto en la memoria
     medidas.py sin_leer    que datos de la ROM no lee nadie en un repaso de todas las escenas
"""
import glob
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402

HZ = 3579545 / (228 * 262)


def _entre(m, dir_, fin, banco=0):
    """Los cuadros en que el programa pasa por dir_ hasta llegar a fin."""
    out = []
    while True:
        if m.hasta(dir_, fin, tope=3000) == fin:
            return out
        if m.banco[0] == banco:
            out.append(m.reloj)


def ritmos():
    r = {}
    for t, nombre, d in ((2, "rpg_paso", 0x657C), (2, "rpg_cae", 0x6441), (1, "battle_salto", 0x6751), (1, "battle_explota", 0x67B9), (0, "normal_desvanece", 0x680C)):
        j = P.Juego(tablero=t, contra=1)
        for a in (("e2", "e4"), ("d7", "d5")):
            j.jugada(*a)
        m = j.m
        for _ in range(60):
            if m.b(0xDBDC) == 1:
                break
            m.corre(1)
        q = ("d1", "h5") if nombre == "battle_salto" else ("e4", "d5")
        j.lleva(q[0], False)
        j.pulsa("A")
        j.lleva(q[1], True)
        m.tecla("A")
        m.hasta(0x5033, tope=60)
        m.tecla()
        if nombre == "battle_explota":
            v = []
            for _ in range(4):
                m.hasta(0x67D4)
                v.append(m.reloj)
            r[nombre] = round((v[3] - v[0]) / 3 / 59736, 2)
            continue
        v = _entre(m, d, 0x510F)
        r[nombre] = round((v[-1] - v[0]) / (len(v) - 1) / 59736, 2)
    print(r)
    with open(os.path.join(F.RAIZ, "work", "ritmos.json"), "w", encoding="utf-8") as f:
        json.dump(r, f)
    return r


def pensar(*quien):
    """Repite las partidas guardadas y apunta cuanto piensa el cartucho en cada jugada (y comprueba que contesta lo mismo)."""
    for f in sorted(glob.glob(os.path.join(F.RAIZ, "tools", "partidas", "nivel_*.json"))):
        with open(f, encoding="utf-8") as g:
            p = json.load(g)
        if quien and str(p["nivel"]) not in quien:
            continue
        j = P.Juego(tablero=p["tablero"], nivel=p["nivel"], espera=p["espera"])
        penso, prof = [], []
        for i in range(0, len(p["jugadas"]), 2):
            j.jugada(*p["jugadas"][i])
            if j.penso is not None:
                penso.append(round(j.penso, 2))
                prof.append(j.m.b(0xD636))
        r = [list(x[:2]) for x in j.registro()]
        assert r == p["jugadas"], (f, [k for k in range(len(r)) if r[k] != p["jugadas"][k]][:1])
        p["penso"], p["prof"] = penso, prof
        with open(f, "w", encoding="utf-8") as g:
            json.dump(p, g)
        print("nivel", p["nivel"], "igual;", len(penso), "respuestas", flush=True)


def niveles():
    out = {}
    for f in sorted(glob.glob(os.path.join(F.RAIZ, "tools", "partidas", "nivel_*.json"))):
        with open(f, encoding="utf-8") as g:
            p = json.load(g)
        x = p["penso"][1:]
        y = [i["prof"] for i in p["respuestas"][1:]]
        s = sorted(x)
        out[p["nivel"]] = dict(jugadas=len(p["san"]), fin=p["fin"], media=sum(x) / len(x), mediana=s[len(s) // 2], maximo=max(x), prof={k: y.count(k) for k in sorted(set(y))}, total=p["cuadros"] / HZ)
        print("nivel %d  %-6s %3d medias jugadas  media %6.1f s  mediana %6.1f  maximo %6.1f  profundidad %s  partida %.0f min" % (p["nivel"], p["fin"], len(p["san"]), sum(x) / len(x), s[len(s) // 2], max(x), out[p["nivel"]]["prof"], p["cuadros"] / HZ / 60))
    return out


class Cabeza:
    """La busqueda del cartucho (b01:848C) suelta: se le pone una posicion en la memoria y dice que jugada elige.
    No es jugar: sirve para medir."""
    def __init__(self, nivel=1, rom=None):
        import maquina as M
        self.j = P.Juego(tablero=0, nivel=nivel, m=M.Maquina(rom=rom))
        self.base = self.j.m.guarda()

    def piensa(self, piezas, turno, r=1, movidas=True, ultima=("a1", "a1"), numero=20):
        m = self.j.m
        m.carga(self.base)
        for c in range(21, 99):
            if c % 10 in range(1, 9):
                v = piezas.get(F.nombre(c), " ")
                n = " PNBRQK".index(v.upper())
                if n:
                    n |= 0x80 if v.islower() else 0
                    n |= 0 if not movidas or (n & 7 == 1 and c // 10 == (8 if v == "p" else 3)) else 8
                m.pon(0xC4B5 + c, n)
                if v in "Kk":
                    m.pon(0xC550 if v == "k" else 0xC54F, c)
        t = 0x80 if turno else 0
        m.pon(0xC5DC, t)
        m.pon(0xC5DD, t)
        m.pon(0xC5E4, numero)
        for a in (0xDBDB, 0xDBE9, 0xDBD1, 0xDBD2, 0xC61E, 0xC61F, 0xDBD7, 0xDBD8):
            m.pon(a, 0)
        m.z.r = r
        t0 = m.reloj
        m.llama(0x848C, tope=200000)
        self.segundos = (m.reloj - t0) / 3579545
        return F.nombre(m.b(0xC61E)), F.nombre(m.b(0xC61F))


def azar(n=60, nivel=2):
    """La misma posicion con ocho valores del registro R: en cuantas cambia la jugada."""
    c = Cabeza(int(nivel))
    pos = _posiciones(int(n))
    d = sum(len({c.piensa(q, 1, r=r, numero=k) for r in range(8)}) > 1 for q, k in pos)
    print("%d posiciones, nivel %s, ocho valores de R: la jugada cambia en %d" % (len(pos), nivel, d))
    return len(pos), d


def _posiciones(n):
    """Posiciones de las partidas guardadas con las negras por mover."""
    from motor import Ajedrez
    out = []
    for f in sorted(glob.glob(os.path.join(F.RAIZ, "tools", "partidas", "nivel_*.json"))):
        with open(f, encoding="utf-8") as g:
            p = json.load(g)
        a = Ajedrez()
        for i, (x, y) in enumerate(p["jugadas"]):
            a.mueve(x, y)
            if i % 2 == 0 and 2 < i < 40 and a.legales():
                out.append((a.tablero(), i // 2 + 1))
    return out[::max(1, len(out) // n)][:n]


def tabla(n=100, nivel=2):
    bien = bytearray(F.ROM)
    assert bien[0x2E21] == 0x72
    bien[0x2E21] = 0xF2
    pos = _posiciones(int(n))
    res = []
    for rom in (None, bytes(bien)):
        c = Cabeza(int(nivel), rom)
        res.append([c.piensa(q, 1, numero=k) for q, k in pos])
        del c
    d = sum(a != b for a, b in zip(*res))
    print("%d posiciones, nivel %s: cambia la jugada en %d" % (len(pos), nivel, d))
    return len(pos), d


def rom_arreglada():
    """La ROM con 89F1 corregida: si la jugada ya es la primera de la lista, no la toca. Solo para medir."""
    d = bytearray(F.ROM)
    o = 0x4000 + 0x8A25 - 0x8000
    assert d[o:o + 3] == bytes([0x2A, 0x18, 0xC6]), d[o:o + 3].hex()
    d[o:o + 3] = bytes([0xC3, 0x00, 0x97])
    d[0x5700:0x5700 + 17] = bytes([0x2A, 0xD9, 0xD6, 0xED, 0x4B, 0x18, 0xC6, 0xB7, 0xED, 0x42, 0xC8, 0x2A, 0x18, 0xC6, 0xC3, 0x28, 0x8A])
    return bytes(d)


def perdidas(n=100, nivel=3):
    """El fallo de 89F1: en cuantas pasadas se pierde la mejor jugada, cuantas veces cambia lo que elige el cartucho y
    cuanto pierde (en centesimas de peon, segun tools/motor.c) con el fallo y sin el."""
    from motor import Ajedrez
    pos = _posiciones(int(n))
    res, cuenta = [], [0, 0]
    for rom in (None, rom_arreglada()):
        c = Cabeza(int(nivel), rom)
        if rom is None:
            m = c.j.m
            normal = m.llama

            def llama(r, tope=600):
                z = m.z
                z.sp = (z.sp - 2) & 0xFFFF
                m.pon(z.sp, 0xFE, 0xFE)
                z.pc = r
                while m.hasta(0x8A25, 0xFEFE, tope=tope) == 0x8A25:
                    if m.b(0xC5E5) == 1:
                        cuenta[0] += 1
                        cuenta[1] += m.w(0xD6D9) == m.w(0xC618)
            m.llama = llama
        res.append([c.piensa(q, 1, numero=k) for q, k in pos])
    a = Ajedrez()

    def nota(q, x):
        a.pon(q, 1)
        s = a.mueve(*x)
        if s[-1] == "#":
            return 3000
        return max(-3000, min(3000, -a.piensa(250, 9)[2])) if a.legales() else 0
    med, graves = [0, 0], [0, 0]
    for (q, _), x, y in zip(pos, *res):
        v = [nota(q, x), nota(q, y)]
        a.pon(q, 1)
        mejor = max([max(-3000, min(3000, a.piensa(400, 10)[2]))] + v)
        for i in (0, 1):
            med[i] += (mejor - v[i]) / len(pos)
            graves[i] += mejor - v[i] >= 200
    d = sum(x != y for x, y in zip(*res))
    print("nivel %s, %d posiciones: en %d de %d pasadas la mejor estaba ya la primera y se pierde; sin el fallo elige otra en %d; pierde de media %.0f centesimas con el fallo y %.0f sin el; errores de dos peones o mas: %d y %d"
          % (nivel, len(pos), cuenta[1], cuenta[0], d, med[0], med[1], graves[0], graves[1]), flush=True)
    return cuenta, d, med, graves


def primera(n=60, nivel=1):
    """En cuantas posiciones el nivel 1 juega la primera de su lista recien ordenada, sin mirar ninguna mas."""
    c = Cabeza(int(nivel))
    m = c.j.m
    prim = []

    def llama(r, tope=600):
        z = m.z
        z.sp = (z.sp - 2) & 0xFFFF
        m.pon(z.sp, 0xFE, 0xFE)
        z.pc = r
        if m.hasta(0x89F1, 0xFEFE, tope=tope) == 0x89F1:
            p = m.w(m.w(0xC618))
            while not m.b(p + 5):                    # las ilegales, con nota 0, van delante y se saltan
                p = m.w(p)
            prim.append((F.nombre(m.b(p + 2)), F.nombre(m.b(p + 3))))
            m.hasta(0xFEFE, tope=tope)
        else:
            prim.append(None)
    m.llama = llama
    pos = _posiciones(int(n))
    r = [c.piensa(q, 1, numero=k) for q, k in pos]
    ig = sum(x == y for x, y in zip(r, prim))
    print("nivel %s: juega la primera de la lista en %d de %d" % (nivel, ig, len(pos)))
    return len(pos), ig


def finales(nivel=2, tope=60):
    """Las negras (el cartucho) con dama o torre contra el rey blanco solo, que defiende tools/motor.c."""
    from motor import Ajedrez
    c = Cabeza(int(nivel))
    for nom, pz in (("dama", {"e8": "k", "d8": "q", "e4": "K"}), ("torre", {"e8": "k", "a8": "r", "e4": "K"}), ("dos torres", {"e8": "k", "a8": "r", "h8": "r", "e4": "K"})):
        a = Ajedrez()
        a.pon(pz, 1)
        san, fin = [], "no acaba en %d jugadas" % tope
        for k in range(tope):
            o, d = c.piensa(a.tablero(), 1, r=3 * k + 1, numero=min(20 + k, 200))
            san.append(a.mueve(o, d))
            if not a.legales():
                fin = "mate" if san[-1][-1] == "#" else "ahogado"
                break
            o, d, _, _ = a.piensa(150, 14)
            san.append(a.mueve(o, d))
            if not any(v in "qr" for v in a.tablero().values()):
                fin = "pierde la pieza"
                break
        print("nivel", nivel, nom, fin, "en", (len(san) + 1) // 2, " ".join(san), flush=True)


def ahogados(n=300, nivel=2):
    """Dama y rey negros contra rey blanco: posiciones al azar en las que se puede ahogar; cuantas veces ahoga."""
    import random
    from motor import Ajedrez
    random.seed(1)
    c = Cabeza(int(nivel))
    a = Ajedrez()
    cas = [F.nombre(k) for k in range(21, 99) if k % 10 in range(1, 9)]
    hechas = ahoga = mate = habia_mate = 0
    ej = []
    while hechas < int(n):
        K, k, q = random.sample(cas, 3)
        if K[0] not in "abgh" or K[1] not in "1278":
            continue
        z = {K: "K", k: "k", q: "q"}
        a.pon(z, 0)
        if a.estado()[1][3]:                         # blancas en jaque: el turno no puede ser de negras
            continue
        a.pon(z, 1)
        if a.estado()[1][3]:
            continue
        lista = a.legales()
        tipos = []
        for o, d, _ in lista:
            a.pon(z, 1)
            s = a.mueve(o, d)
            tipos.append("m" if s[-1] == "#" else "a" if not a.legales() else "")
        if "a" not in tipos:
            continue
        hechas += 1
        habia_mate += "m" in tipos
        o, d = c.piensa(z, 1, r=hechas)
        t = tipos[[x[:2] for x in lista].index((o, d))]
        ahoga += t == "a"
        mate += t == "m"
        if t == "a" and len(ej) < 5:
            ej.append((z, o + d, "habia mate" if "m" in tipos else ""))
    print("%d posiciones con ahogado posible, nivel %s: ahoga en %d; mate en %d de las %d en que lo habia" % (hechas, nivel, ahoga, mate, habia_mate), ej)
    return hechas, ahoga, mate, habia_mate


def maximo(nivel=9, cuadros=4000000):
    """LEVEL MAXIMUM (C3FD = 9): cuanto tarda y a que profundidad llega en 1.e4 e5 2.Cf3."""
    from motor import Ajedrez
    c = Cabeza(1)
    m = c.j.m
    m.pon(0xC3FD, int(nivel))
    m.llama(0x4A42)
    m.pon(0xC03E, 50)
    c.base = m.guarda()
    a = Ajedrez()
    for x in ("e2e4", "e7e5", "g1f3"):
        a.mueve(x[:2], x[2:])
    prof = []

    def mira(mm):
        p = mm.b(0xD636)
        if not prof or prof[-1][0] != p:
            prof.append((p, mm.cuadro))
            print("profundidad", p, "a los", round((mm.cuadro - prof[0][1]) / HZ), "s", mm.b(0xC61E) and F.nombre(mm.b(0xC61E)) + F.nombre(mm.b(0xC61F)), flush=True)
    m.cada = mira
    P_ = c.piensa
    m.llama_ = m.llama
    m.llama = lambda r, tope=600: m.llama_(r, tope=int(cuadros))
    print(P_(a.tablero(), 1, movidas=False, numero=2), c.segundos)


def lecturas():
    """Que bytes de la ROM se leen o se ejecutan en: la presentacion y la demostracion, las siete partidas guardadas
    repetidas entre dos jugadores en los tres tableros, los seis mates, la historia, la prueba de sonido, el menu de la
    partida, la impresora y una partida contra el ordenador. Devuelve (leido, ejecutado)."""
    lee, hace = bytearray(0x20000), bytearray(0x20000)

    def suma(m):
        for d, o in ((lee, bytes(m.leido)), (hace, bytes(m.hecho))):
            for i, v in enumerate(o):
                if v:
                    d[i] = 1
    j = P.Juego(a_la_partida=False)
    j.m.hasta(0x4A3F, tope=30000)
    j.m.corre(200)
    suma(j.m)
    j = P.Juego(a_la_partida=False)
    j.m.hasta(0x5E73)
    j.m.tecla("arriba")
    j.m.hasta(0x5F6F, tope=3000)
    j.m.tecla()
    j.m.corre(12000)
    suma(j.m)
    for t in range(3):
        for f in sorted(glob.glob(os.path.join(F.RAIZ, "tools", "partidas", "nivel_*.json"))):
            with open(f, encoding="utf-8") as g:
                p = json.load(g)
            j = P.Juego(tablero=t, contra=1)
            for x in p["jugadas"]:
                assert j.jugada(*x)
            j.pulsa("A")
            j.m.corre(60 * 90)
            suma(j.m)
        for l in (["f2f3", "e7e5", "g2g4", "d8h4"], ["e2e4", "d7d5", "e4d5", "c7c6", "d5c6", "g8f6", "c6b7", "b8d7", "b7a8"], ["e2e4", "a7a6", "e4e5", "d7d5", "e5d6", "g8f6", "g1f3", "g7g6", "f1c4", "f8g7", "e1g1", "e8g8"]):
            j = P.Juego(tablero=t, contra=1)
            for x in l:
                assert j.jugada(x[:2], x[2:])
            suma(j.m)
        j = P.Juego(tablero=t, nivel=1)
        for x in ("e2e4", "g1f3"):
            j.jugada(x[:2], x[2:])
        j.pulsa("HOME")
        j.m.corre(30)
        j.pulsa("DEL")
        j.m.hasta(P.BUCLE)
        j.opcion(4)
        j.opcion(3)
        j.opcion(2)
        j.pulsa("F5")
        j.m.hasta(P.BUCLE, tope=60000)
        j.pulsa("SELECT")
        j.m.corre(60)
        j.opcion(1)
        j.m.corre(2000)
        j.opcion(0)
        j.m.corre(200)
        suma(j.m)
    return lee, hace


def sin_leer():
    """Los rangos con nombre de los bancos 2 y 3, y las rutinas, que nada ha tocado en lecturas()."""
    import mano as N
    lee, hace = lecturas()
    out = []
    for b in range(8):
        for ln in N.lee("b%02X" % b):
            p = ln.split(None, 4)
            if p[0] == "D":
                a, z = int(p[1], 16), int(p[2], 16)
                o = b * 0x4000 + a - (0x4000 if b in (0, 7) else 0x8000)
                n = sum(lee[o:o + z - a])
                if n < z - a:
                    out.append((b, a, z, p[3], n))
    for q in out:
        print("b%02X %04X-%04X %-28s leidos %d de %d" % (q[0], q[1], q[2] - 1, q[3], q[4], q[2] - q[1]))
    with open(os.path.join(F.RAIZ, "work", "lecturas.json"), "w", encoding="utf-8") as f:
        json.dump(dict(lee=[i for i in range(0x20000) if lee[i]], hace=[i for i in range(0x20000) if hace[i]]), f)
    return out


if __name__ == "__main__":
    globals()[sys.argv[1]](*sys.argv[2:])
