#!/usr/bin/env python3
"""Comprueba las notas escritas a mano, src/<modulo>.mano: que cada C y cada L caigan en una instruccion del listado (o
en datos, las L), que no haya direcciones repetidas ni dos rutinas con el mismo nombre. Admite la abreviatura
`4014 texto` por `C 0x4014 texto`; tools/anota.py la entiende igual.

Uso:  mano.py      sale con 1 si hay algo mal
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cartucho as C  # noqa: E402
import ver  # noqa: E402


def lee(m):
    """Las directivas de un .mano, con la abreviatura ya deshecha."""
    ruta = os.path.join(ver.RAIZ, "src", m + ".mano")
    if not os.path.exists(ruta):
        return []
    out = []
    with open(ruta, encoding="utf-8") as f:
        for ln in f.read().splitlines():
            if re.match(r"^[0-9A-Fa-f]{4} ", ln):
                ln = "C 0x" + ln[:4].upper() + ln[4:]
            if ln.strip():
                out.append(ln)
    return out


def main():
    mal, visto = 0, {}
    for m in C.ORDEN:
        ins = {a for a, _, _ in ver.lineas(m) if a is not None}
        hechos = set()
        for ln in lee(m):
            p = ln.split(None, 3)
            if len(p) < 2 or p[0] not in ("L", "C"):
                continue
            a = int(p[1], 16)
            if a not in ins:
                print("%s: no es instruccion: %s" % (m, ln[:90]))
                mal += 1
            if (p[0], a) in hechos:
                print("%s: repetido: %s" % (m, ln[:90]))
                mal += 1
            hechos.add((p[0], a))
            if p[0] == "L":
                if p[2] in visto:
                    print("%s: nombre repetido (%s): %s" % (m, visto[p[2]], p[2]))
                    mal += 1
                visto[p[2]] = m
    print("%d fallos en las notas" % mal)
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit(main())
