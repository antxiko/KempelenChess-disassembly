"""Lo que la maquinaria (tools/bancos.py) necesita saber de ESTE cartucho, medido en los bytes de la ROM.

MegaROM ASCII de 16 KB, 128 KB, 8 bancos. El registro 0x7000 cambia la ventana 0x8000-0xBFFF; el 0x6000, la de
0x4000-0x7FFF, solo se toca dos veces: b00 cede el sitio al banco 7 (la presentacion y los menus) y el banco 7 se lo
devuelve. Cada banco es un modulo con el org de la ventana donde corre o se lee.
"""
TAM = 0x4000
BANCOS = list(range(8))
ORG = {0: 0x4000, 1: 0x8000, 2: 0x8000, 3: 0x8000, 4: 0x8000, 5: 0x8000, 6: 0x8000, 7: 0x4000}


def nombre(b):
    return "b%02X" % b


# Modulos: nombre -> (desplazamiento en la ROM, bytes, org)
MODULOS = {nombre(b): (b * TAM, TAM, ORG[b]) for b in BANCOS}
ORDEN = [nombre(b) for b in BANCOS]

# El banco que hay en 0x8000 cuando se llama alli, si no se dice otra cosa.
CASA = {"b00": 1, "b07": 1}
# (modulo, pc de la llamada) -> banco, donde no es el de casa; None, a la RAM.
BANCO_A_MANO = {
    ("b00", 0x5890): None,   # salta a la copia en RAM de 5893, no al banco 1
    ("b07", 0x5D59): None,   # lo mismo con 5D80
}

# Tablas de saltos: (modulo, tabla, entradas)
TABLAS = [
    ("b00", 0x4A58, 10),   # b00:4A57, segun el nivel (C3FD)
    ("b00", 0x6484, 12),   # b00:64CE, la animacion de cada pieza: blancas y negras
]


if __name__ == "__main__":
    import os
    import sys
    if sys.argv[1] == "org":
        print("%#06x" % MODULOS[sys.argv[2]][2])
    elif sys.argv[1] == "titulo":
        print("banco %d" % int(sys.argv[2][1:]))
    elif sys.argv[1] == "parte":
        with open(sys.argv[2], "rb") as f:
            d = f.read()
        for m, (a, n, _) in MODULOS.items():
            with open(os.path.join(sys.argv[3], m + ".bin"), "wb") as f:
                f.write(d[a:a + n])
