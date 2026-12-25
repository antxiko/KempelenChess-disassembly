"""Pruebas rapidas: el listado, las notas, los textos y las tablas. Sin numpy ni PIL."""
import glob
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402
import formatos as F  # noqa: E402
import mano as M  # noqa: E402
import texto as T  # noqa: E402
import ver  # noqa: E402

RE_COD = re.compile(r"^\t[a-z][^;]*;([0-9a-f]{4})(.*)$")


def codigo(m):
    with open(ver.ruta(m), encoding="utf-8") as f:
        return [(int(g.group(1), 16), ";" in g.group(2)) for g in map(RE_COD.match, f) if g and not g.group(0).startswith("\tdef")]


class Listado(unittest.TestCase):
    def test_nombre_en_la_cabecera(self):
        for m in C.ORDEN:
            with open(ver.ruta(m), encoding="utf-8") as f:
                self.assertIn("Kempelen Chess", f.read(400))

    def test_la_mitad_comentado(self):
        for m in ("b00", "b01", "b07"):
            x = codigo(m)
            self.assertGreater(len(x), 1500)
            self.assertGreater(sum(k for _, k in x) / len(x), 0.5, m)

    def test_notas_en_su_sitio(self):
        self.assertEqual(M.main(), 0)

    def test_rutinas_con_nombre(self):
        """Todo destino de un `call` lleva nombre."""
        for m in C.ORDEN:
            with open(ver.ruta(m), encoding="utf-8") as f:
                t = f.read()
            self.assertEqual(re.findall(r"^\tcall (?:\w+,)?(L_[0-9A-F]{4})", t, re.M), [], m)

    def test_datos_con_descripcion(self):
        for m in C.ORDEN:
            with open(ver.ruta(m), encoding="utf-8") as f:
                self.assertNotIn("sin identificar", f.read(), m)

    def test_sin_restos_de_otros_juegos(self):
        pal = "drag" "on buster|as" "ada|mah" "jong|super ru" "nner|buta" "maru|jac" "kie|clar" "isse"
        for r in glob.glob(os.path.join(RAIZ, "tools", "*.*")) + glob.glob(os.path.join(RAIZ, "src", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            with open(r, encoding="utf-8") as f:
                t = f.read().replace("pasada", "").replace("casada", "")
                self.assertIsNone(re.search(pal, t, re.I), r)


class Datos(unittest.TestCase):
    def test_textos_como_en_la_rom(self):
        self.assertEqual(T.comprueba(), [])
        self.assertEqual(len(T.tabla()), 58)
        for t in T.tabla():
            self.assertTrue(t["es"] and t["en"], t)

    def test_niveles(self):
        """Los diez tiempos de 4A6C a 4ACB, y el menu, que da la vuelta en el septimo."""
        r = F.palabras(0, 0x4A58, 10)
        a = [r[0] + 7] + [x + 2 for x in r[1:]]
        self.assertEqual([(F.palabra(0, x + 1), F.palabra(0, x + 4)) for x in a],
                         [(1, 4), (16, 22), (24, 36), (52, 74), (110, 140), (150, 194), (800, 1300), (2500, 3700), (6800, 8600), (65500, 65530)])
        self.assertEqual(F.lee(7, 0x6179, 2), bytes([0xFE, 7]))

    def test_valores_y_aperturas(self):
        r = F.ram_inicial()
        self.assertEqual(list(r[0xC4A7:0xC4AD]), [2, 6, 7, 10, 18, 20])
        self.assertEqual([F.nombre(r[0xC440 + 3 * i]) + F.nombre(r[0xC441 + 3 * i]) for i in range(4)], ["e2e4", "d2d4", "e7e5", "d7d5"])

    def test_las_catorce_casillas_perdidas(self):
        """La tabla de las negras es la de las blancas del reves, salvo a1-h1 y a2-d2, que estan en D672 y no en D6F2."""
        r = F.ram_inicial()
        negras = {c: r[0xD6DD + c] for c in range(21, 99) if c % 10 in range(1, 9)}
        blancas = {c: r[0xD755 + c] for c in negras}
        espejo = {c: blancas[(11 - c // 10) * 10 + c % 10] for c in negras}
        mal = [c for c in negras if negras[c] != espejo[c]]
        self.assertEqual(mal, [21, 22, 23, 24, 25, 26, 27, 28, 31, 32, 33, 34])
        self.assertEqual({negras[c] for c in mal}, {0})
        self.assertEqual([r[0xD672 + c - 21] for c in mal], [espejo[c] for c in mal])
        self.assertEqual(F.palabra(0, 0x6E21), 0xD672)

    def test_explosiones_cambiadas(self):
        self.assertEqual(F.lee(0, 0x66F3, 5), bytes([0x3D, 0x87, 0x21, 0x20, 0x5B]))
        self.assertTrue(all(F.explosion(t, b)[:2] != F.explosion_en_la_tabla(t, b)[:2] for t in range(1, 6) for b in (0, 1)))
        self.assertEqual(F.explosion_en_la_tabla(6, True)[1], 0x0C80)

    def test_imagenes(self):
        self.assertEqual([F.imagen(i)[:2] for i in range(11)], [(64, 212), (80, 80), (112, 112), (112, 112)] + [(64, 128)] * 6 + [(64, 212)])

    def test_canciones(self):
        t = F.palabras(7, 0x7A38, 10)
        self.assertEqual(t[2], t[3])
        self.assertEqual(len(set(t)), 9)

    def test_codigo_repetido(self):
        """El generador de jugadas esta dos veces: b00:5323 y b01:8A88, salvo las direcciones."""
        self.assertEqual(F.lee(0, 0x5424, 20), F.lee(1, 0x8BCA, 20))
        self.assertEqual(F.lee(0, 0x54D0, 12), F.lee(1, 0x8CEB, 12))

    def test_partidas_guardadas(self):
        for n in range(1, 8):
            with open(os.path.join(RAIZ, "tools", "partidas", "nivel_%d.json" % n), encoding="utf-8") as f:
                g = json.load(f)
            self.assertEqual((g["nivel"], g["fin"], g["san"][-1][-1]), (n, "1-0", "#"))
            self.assertEqual(len(g["san"]), len(g["jugadas"]))

    def test_material_de_la_web(self):
        with open(os.path.join(RAIZ, "work", "INFORME-WEB.md"), encoding="utf-8") as f:
            s = f.read()
        fs = glob.glob(os.path.join(RAIZ, "work", "web", "*"))
        self.assertGreater(len(fs), 80)
        for r in fs:
            n = re.sub(r"(_en)?(_peq)?\.(png|gif)$", r".\3", os.path.basename(r))
            self.assertIn(n, s)


if __name__ == "__main__":
    unittest.main()
