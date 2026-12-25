#!/usr/bin/env python3
"""El tablero y el jugador propios (tools/motor.c): reglas, notacion y una jugada pensada. Sirve para ganarle al
cartucho y para comprobar que el cartucho solo hace jugadas legales. No es codigo del juego."""
import ctypes as ct
import hashlib
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

FUENTE = os.path.join(AQUI, "motor.c")
with open(FUENTE, "rb") as _f:
    DLL = os.path.join(F.RAIZ, "work", "motor_%s.dll" % hashlib.md5(_f.read()).hexdigest()[:8])
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
LETRA = " PNBRQK"


class Ajedrez:
    def __init__(self):
        if not os.path.exists(DLL):
            subprocess.check_call([GCC, "-O3", "-shared", "-static", "-w", "-o", DLL, FUENTE], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
        self.d = ct.CDLL(DLL)
        self.d.inicial()

    def pon(self, piezas, turno=0, enroques=0, ep=0):
        """piezas: {'e1': 'K', 'e8': 'k'}."""
        t = (ct.c_byte * 120)(*([7] * 120))
        for c in range(21, 99):
            if c % 10 in range(1, 9):
                t[c] = 0
        for k, v in piezas.items():
            n = LETRA.index(v.upper())
            t[F.casilla(k)] = n if v.isupper() else -n
        self.d.pon(t, turno, enroques, ep)

    def estado(self):
        t, d = (ct.c_byte * 120)(), (ct.c_int * 4)()
        self.d.saca(t, d)
        return list(t), list(d)

    def tablero(self):
        t = self.estado()[0]
        return {F.nombre(c): LETRA[abs(t[c])] if t[c] > 0 else LETRA[abs(t[c])].lower() for c in range(21, 99) if t[c] not in (0, 7)}

    def legales(self):
        o = (ct.c_ubyte * 800)()
        n = self.d.legales(o)
        return [(F.nombre(o[3 * i]), F.nombre(o[3 * i + 1]), o[3 * i + 2]) for i in range(n)]

    def mueve(self, de, a):
        """La hace y devuelve su notacion, en letras inglesas; None si es ilegal."""
        t, d = self.estado()
        leg = self.legales()
        esp = [e for x, y, e in leg if (x, y) == (de, a)]
        if not esp:
            return None
        p = LETRA[abs(t[F.casilla(de)])]
        come = t[F.casilla(a)] != 0 or esp[0] == 2
        if esp[0] == 3:
            s = "O-O" if a[0] == "g" else "O-O-O"
        elif p == "P":
            s = (de[0] + "x" if come else "") + a + ("=Q" if esp[0] == 1 else "")
        else:
            otras = [x for x, y, _ in leg if y == a and x != de and abs(t[F.casilla(x)]) == abs(t[F.casilla(de)])]
            q = "" if not otras else de[0] if all(x[0] != de[0] for x in otras) else de[1] if all(x[1] != de[1] for x in otras) else de
            s = p + q + ("x" if come else "") + a
        assert self.d.mueve(F.casilla(de), F.casilla(a))
        jaque = self.estado()[1][3]
        return s + ("" if not jaque else "#" if not self.legales() else "+")

    def piensa(self, ms=1000, tope=40):
        o = (ct.c_int * 3)()
        v = self.d.piensa(ms, tope, o)
        return F.nombre(o[0]), F.nombre(o[1]), v, o[2]

    def repetida(self):
        return self.d.repetida()


if __name__ == "__main__":
    a = Ajedrez()
    print([a.d.perft(i) for i in range(1, 6)], "(20, 400, 8902, 197281, 4865609)")
