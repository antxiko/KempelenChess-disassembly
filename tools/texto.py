"""Los textos del juego: cada uno son dos bytes de posicion en la pantalla y las letras hasta un cero. La tabla
tools/traducciones.tsv los lleva con su traduccion; comprueba() los coteja con la ROM."""
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402


def tabla():
    out = []
    with open(os.path.join(RAIZ, "tools", "traducciones.tsv"), encoding="utf-8") as f:
        for ln in f:
            if ln.startswith("#") or not ln.strip():
                continue
            m, a, t, es, en = ln.rstrip("\n").split("\t")
            a = int(a, 16)
            out.append(dict(modulo=m, dir=a, fin=a + 3 + len(t), orig=t, es=es, en=en))
    return out


def comprueba():
    """Los que no dicen en la ROM lo que dice la tabla."""
    with open(os.path.join(RAIZ, "kempelen.rom"), "rb") as f:
        d = f.read()
    mal = []
    for t in tabla():
        o, _, org = C.MODULOS[t["modulo"]]
        a = o + t["dir"] - org
        if d[a + 2:a + 2 + len(t["orig"])] != t["orig"].encode("ascii") or (d[a + 2 + len(t["orig"])] != 0 and t["dir"] not in (0x5739, 0x5741)):
            mal.append(t)
    return mal


if __name__ == "__main__":
    for t in tabla():
        print("%s:%04X %-34r %s" % (t["modulo"], t["dir"], t["orig"], t["es"]))
    print("%d textos, %d mal" % (len(tabla()), len(comprueba())))
