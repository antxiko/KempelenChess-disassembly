"""Pruebas lentas: el cartucho ejecutado (tools/maquina.py; pide gcc, PIL, numpy y la BIOS de un MSX2)."""
import json
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja as K  # noqa: E402
import formatos as F  # noqa: E402
import medidas as D  # noqa: E402
import partida as J  # noqa: E402
import sonidos as S  # noqa: E402
from motor import Ajedrez  # noqa: E402


def guardada(n):
    with open(os.path.join(RAIZ, "tools", "partidas", "nivel_%d.json" % n), encoding="utf-8") as f:
        return json.load(f)


def seguidas(t, texto, **k):
    j = J.Juego(tablero=t, contra=1, **k)
    for x in texto.split():
        assert j.jugada(x[:2], x[2:]), x
    return j


class Pantallas(unittest.TestCase):
    def test_como_la_vram(self):
        """Tableros, creditos, portada, personajes, menu, mates, historia y registro, dibujados desde la ROM."""
        r = K.tableros()
        r.update(K.fuera())
        self.assertEqual(len(r), 44)
        self.assertEqual({n: x for n, x in r.items() if x[0]}, {})


class Partidas(unittest.TestCase):
    def test_se_repite_y_acaba_en_mate(self):
        """Las partidas guardadas de los niveles 1 y 4, otra vez con las teclas: mismas respuestas y mate."""
        for n in (1, 4):
            g = guardada(n)
            j = J.Juego(tablero=g["tablero"], nivel=n, espera=g["espera"])
            a = Ajedrez()
            for i in range(0, len(g["jugadas"]), 2):
                self.assertTrue(j.jugada(*g["jugadas"][i]))
            self.assertEqual([list(x[:2]) for x in j.registro()], g["jugadas"])
            self.assertEqual([a.mueve(*x) for x in g["jugadas"]], g["san"])
            self.assertEqual((j.acabada, j.m.banco[0]), (1, 7))

    def test_el_menu_acaba_en_el_nivel_7(self):
        j = J.Juego(a_la_partida=False)
        j.al_menu()
        j.pulsa("arriba", cuadros=8, suelta=8)
        v = []
        for _ in range(8):
            v.append(j.m.b(0xC3FD) + 1)
            j.pulsa("A", cuadros=8, suelta=8)
        self.assertEqual(v, [1, 2, 3, 4, 5, 6, 7, 1])


class Reglas(unittest.TestCase):
    def test_generador_como_el_nuestro(self):
        """En cada posicion de tres partidas, las jugadas de b00:5323 que no dejan al rey en jaque son las legales."""
        n = 0
        for k in (1, 2, 6):
            j, a = J.Juego(tablero=1, contra=1), Ajedrez()
            m = j.m
            for x in guardada(k)["jugadas"]:
                b = m.guarda()
                m.pon(0xC5DE, m.b(0xC5DC))
                m.pon(0xC618, 0x78, 0xC5)
                m.pon(0xC622, 0x36, 0xCA)
                m.llama(0x5323)
                p, lista = m.w(0xC57C), set()
                while p >> 8:
                    m.pon(0xC61A, p & 255, p >> 8)
                    c = m.guarda()
                    m.llama(0x5365)
                    m.llama(0x5216)
                    if not m.z.a:
                        lista.add((F.nombre(m.b(p + 2)), F.nombre(m.b(p + 3))))
                    m.carga(c)
                    p = m.w(p)
                self.assertEqual(lista, {q[:2] for q in a.legales()}, a.tablero())
                n += len(lista)
                m.carga(b)
                j.jugada(*x)
                a.mueve(*x)
        self.assertGreater(n, 4000)

    def test_ahogado(self):
        j = seguidas(0, "e2e3 a7a5 d1h5 a8a6 h5a5 h7h5 a5c7 a6h6 h2h4 f7f6 c7d7 e8f7 d7b7 d8d3 b7b8 d3h7 b8c8 f7g6 c8e6")
        self.assertEqual(j.m.hasta(0x518D, tope=5), 0x518D)     # en la espera de «DRAW»
        self.assertEqual((j.acabada, j.m.b(0xDBE1)), (1, 0))

    def test_especiales(self):
        j = seguidas(1, "e2e4 a7a6 e4e5 d7d5 e5d6")
        self.assertEqual((j.tablero().get("d6"), j.tablero().get("d5")), ("P", None))
        j = seguidas(1, "e2e4 d7d5 e4d5 c7c6 d5c6 g8f6 c6b7 b8d7 b7a8")
        self.assertEqual(j.tablero()["a8"], "Q")
        j = seguidas(1, "e2e4 e7e5 g1f3 b8c6 f1c4 f8c5 e1g1")
        self.assertEqual((j.tablero()["g1"], j.tablero()["f1"]), ("K", "R"))

    def test_ni_repeticion_ni_cincuenta_y_el_registro_lleno(self):
        """402 medias jugadas sin tablas; el registro vuelve a empezar en la 401 y DEL deja la posicion inicial."""
        j = seguidas(1, "e2e4 e7e5 " + "g1f3 g8f6 f3g1 f6g8 " * 100)
        self.assertEqual((j.acabada, len(j.registro())), (0, 2))
        self.assertEqual((j.tablero()["e4"], j.tablero()["e5"]), ("P", "p"))
        j.pulsa("DEL", cuadros=4, suelta=4)
        j.m.hasta(J.BUCLE, tope=3000)
        j.m.corre(5)
        self.assertEqual((j.tablero().get("e4"), j.tablero()["e2"], j.tablero()["e7"]), (None, "P", "p"))

    def test_rey_contra_rey_sigue(self):
        j = J.Juego(tablero=1, contra=1)
        for c in range(21, 99):
            if c % 10 in range(1, 9):
                j.m.pon(0xC4B5 + c, 0)
        j.m.pon(0xC4B5 + 25, 0x0E)
        j.m.pon(0xC4B5 + 95, 0x8E)
        self.assertTrue(j.jugada("e1", "e2") and j.jugada("e8", "e7"))
        self.assertEqual(j.acabada, 0)


class Maquina(unittest.TestCase):
    def test_aperturas(self):
        for x, r in (("e2e4", "e7e5"), ("d2d4", "d7d5"), ("g1f3", "d7d5"), ("b1c3", "d7d5"), ("f2f4", "d7d5"), ("c2c4", "e7e5"), ("a2a3", "e7e5")):
            j = J.Juego(tablero=1, nivel=7)
            j.jugada(x[:2], x[2:])
            self.assertEqual("".join(j.registro()[1][:2]), r, x)
            self.assertLess(j.penso, 0.1)

    def test_la_mejor_se_pierde(self):
        """89F1: con la mejor ya la primera de la lista, tras la rutina no esta en ella. Rey y dama contra rey, nivel 4."""
        c = D.Cabeza(4)
        self.assertEqual(c.piensa({"e8": "k", "d8": "q", "e4": "K"}, 1), ("d8", "d3"))
        c = D.Cabeza(4, D.rom_arreglada())
        self.assertNotEqual(c.piensa({"e8": "k", "d8": "q", "e4": "K"}, 1), ("d8", "d3"))

    def test_nivel_1_juega_la_primera(self):
        """Cuando corta, el nivel 1 solo ha mirado una jugada: la primera de la lista ya ordenada."""
        n, igual = D.primera()
        self.assertEqual((n, igual), (60, 60))

    def test_color_1_tras_el_registro(self):
        j = J.Juego(tablero=0, nivel=1)
        j.jugada("e2", "e4")
        self.assertEqual(j.m.pal[1], 0o111)
        j.opcion(2)
        j.pulsa("SELECT", cuadros=6, suelta=60)
        j.m.hasta(J.BUCLE)
        self.assertEqual(j.m.pal[1], 0o100)


class Sonido(unittest.TestCase):
    def test_voz(self):
        x, ciclos = S.voz()                          # dentro compara las 4.096 muestras con lo que sale por el PSG
        self.assertAlmostEqual(3579545 / ciclos, 3224, delta=5)

    def test_canciones(self):
        c = S.canciones()
        self.assertEqual({n for n, (_, v) in c.items() if v is None}, {4, 5, 7})
        self.assertTrue(all(len(x) > 400 for x, _ in c.values()))

    def test_prueba_de_sonido(self):
        """Arriba apretado al salir la portada."""
        m = J.Juego(a_la_partida=False).m
        m.hasta(0x5E73)
        m.tecla("arriba")
        self.assertEqual(m.hasta(0x5F6F, tope=3000), 0x5F6F)


if __name__ == "__main__":
    unittest.main()
