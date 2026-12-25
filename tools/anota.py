#!/usr/bin/env python3
"""Junta lo escrito a mano (src/<modulo>.mano) con lo que se puede anotar solo, y lo deja en src/<modulo>.notes:

- LLAMADAS: cada `call` (y cada salto que se va de la rutina) lleva la primera frase de lo que hace la rutina.
- SALTOS: un salto condicional a un sitio con nombre lleva la frase de ese sitio.
- PARAMETROS: el `ld` del registro que se le pasa a una rutina conocida, en las seis instrucciones de antes.
- FICHAS: cada (ix+n) e (iy+n), con el nombre del campo o del bit. - RAM: cada direccion con nombre.
- TEXTOS: cada `ld` que apunta a un texto lleva lo que dice.
- MODISMOS: secuencias que se repiten igual y hacen siempre lo mismo.

Donde ya hay un comentario a mano no pone nada.

Uso:  anota.py            cuantos pondria en cada modulo
      anota.py --escribe  y los escribe
"""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import bancos as B  # noqa: E402
import cartucho as C  # noqa: E402
import mano as M  # noqa: E402
import texto as T  # noqa: E402
import variables as V  # noqa: E402
import ver  # noqa: E402

INI = "# --- AUTO (tools/anota.py): no tocar a mano, se reescribe ---"
RE_IX = re.compile(r"\((i[xy])([+-])0?([0-9a-f]+)h\)")
RE_BIT = re.compile(r"^(bit|set|res) ([0-7]),\((ix)\+00?([0-9a-f])h\)$")
RE_DIR = re.compile(r"\b0?([0-9a-f]{4})h\b")
RE_LDP = re.compile(r"^ld (a|b|c|d|e|h|l|hl|de|bc|ix),0?([0-9a-f]{1,4})h$")
RE_SALTO = re.compile(r"^(call|jp|jr|djnz)\s+(?:(n?z|n?c|p[oe]?|m),)?(\S+)$")
RE_COPIA = re.compile(r"^ld (a|b|c|d|e|h|l),(a|b|c|d|e|h|l)$")


def frase(t):
    return re.split(r"[:;(]", t)[0].strip().rstrip(".")[:90]


def nombres():
    """{(modulo, dir): (nombre, frase)} de todas las L."""
    out = {}
    for m in C.ORDEN:
        for ln in M.lee(m):
            p = ln.split(None, 3)
            if len(p) >= 3 and p[0] == "L":
                out[(m, int(p[1], 0))] = (p[2], frase(p[3] if len(p) > 3 else ""))
    return out


def destino(m, a, t, por_nombre):
    """(modulo, direccion) de un operando de salto."""
    if t in por_nombre:
        return por_nombre[t]
    g = re.match(r"^(?:L_)?0?([0-9a-fA-F]{4})h?$", t) or re.match(r"^\$([+-]\d+)$", t)
    if not g:
        return None
    dst = a + int(g.group(1)) if t.startswith("$") else int(g.group(1), 16)
    if dst < 0x4000 or dst >= 0xC000:
        return None, dst
    return B.dueno(m, a, dst), dst


def propuestas(m, nom, textos):
    por_nombre = {}
    for (mm, a), (n, _) in nom.items():
        por_nombre[n] = (mm, a)
    dirs = V.VARIABLES
    hechos = {int(ln.split()[1], 0) for ln in M.lee(m) if ln.startswith("C ")}
    lin = [x for x in ver.lineas(m) if x[0] is not None]
    out = {}

    def pon(a, t):
        if t and a not in hechos and a not in out:
            out[a] = t

    fix, fiy = V.FICHA_IX, V.FICHA_IY
    for i, (a, ins, _c) in enumerate(lin):
        ix, iy, bits = fix, fiy, V.BITS_IX
        for mm, x, z, ix2, iy2 in V.RANGOS:
            if mm == m and x <= a < z:
                ix, iy, bits = ix2, iy2, {}
        g = RE_BIT.match(ins)
        if g and int(g.group(4), 16) in bits:
            t = bits[int(g.group(4), 16)][int(g.group(2))]
            pon(a, t and {"bit": "%s?", "set": "apunta: %s", "res": "ya no: %s"}[g.group(1)] % t)
        g = RE_IX.search(ins)
        if g:
            n = int(g.group(3), 16) * (1 if g.group(2) == "+" else -1)
            pon(a, ((ix if g.group(1) == "ix" else iy) or {}).get(n))
        g = RE_SALTO.match(ins)
        if g:
            op, cond, t = g.groups()
            q = destino(m, a, t, por_nombre)
            if q:
                dm, dst = q
                fr = V.BIOS.get(dst) if dm is None else nom.get((dm, dst), ("", ""))[1]
                propio = dm == m
                if fr and (op == "call" or cond or not propio or op == "jp"):
                    pon(a, fr)
                n = nom.get((dm, dst), ("", ""))[0]
                pares = V.PARAMS_BIOS.get(dst, ()) if dm is None else V.PARAMS.get(n, ())
                if op in ("call", "jp"):
                    parametros(lin, i, pares, pon)
            continue
        g = re.match(r"^ld (?:hl|de|bc|ix|iy),0?([0-9a-f]{4})h$", ins)
        if g:
            v = int(g.group(1), 16)
            if (m, v) in textos:
                pon(a, "«%s»" % textos[(m, v)])
            if ins.startswith("ld ix,") and v in V.SUBROM:
                pon(a, V.SUBROM[v] + " de la SUB-ROM")
        for g in RE_DIR.finditer(ins):
            v = int(g.group(1), 16)
            if v in dirs and (v >= 0xC000 or v in (6, 7, 0x6000, 0x7000)) and not (ins.startswith("ld bc") and "(" not in ins):
                pon(a, dirs[v])
                break
    # modismos
    i = 0
    while i < len(lin):
        for pat in V.MODISMOS:
            if i + len(pat) <= len(lin) and all(re.fullmatch(rx, lin[i + k][1]) for k, (rx, _) in enumerate(pat)):
                for k, (_, com) in enumerate(pat):
                    pon(lin[i + k][0], com)
                i += len(pat) - 1
                break
        i += 1
    return out


def parametros(lin, i, pares, pon):
    for reg, fmt in pares:
        for k in range(i - 1, max(-1, i - 9), -1):
            a2, ins2, _ = lin[k]
            if re.match(r"^(jp|jr|ret|djnz)\b(?! n?[zc],)", ins2):
                break
            g = RE_LDP.match(ins2)
            if g and g.group(1) == reg:
                v = int(g.group(2), 16)
                n = fmt.count("%")
                pon(a2, fmt % (v >> 8, v & 0xFF) if n == 2 else (fmt % v if n else fmt))
                break
            if re.match(r"^(ld|pop|inc|dec) \(?%s\b(?!\))" % reg, ins2):
                break


def main(argv):
    nom = nombres()
    textos = {(t["modulo"], t["dir"]): re.sub(r"\s+", " ", t["orig"]).strip()[:70] for t in T.tabla()}
    total = 0
    for m in C.ORDEN:
        out = propuestas(m, nom, textos) if os.path.exists(ver.ruta(m)) else {}
        total += len(out)
        print("%s: %d comentarios automaticos" % (m, len(out)))
        if "--escribe" in argv:
            with open(os.path.join(RAIZ, "src", m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
                f.write("\n".join(M.lee(m) + [INI] + ["C %#06x %s" % (a, t) for a, t in sorted(out.items())]) + "\n")
    print("total %d" % total)


if __name__ == "__main__":
    main(sys.argv)
