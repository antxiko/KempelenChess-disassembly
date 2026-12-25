#!/usr/bin/env python3
"""Jugar con las teclas en el cartucho ejecutado: del encendido al menu, del menu a la partida y jugada a jugada.

    j = Juego(tablero=0, nivel=7); j.jugada("e2", "e4"); print(j.registro())

Todo va por las teclas del MSX: espacio y cursores. Lo que se lee de la RAM (el registro de jugadas, de quien es el
turno) es solo para saber cuando ha contestado el ordenador.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import maquina as M  # noqa: E402

BUCLE = 0x61E0                                       # el bucle de la partida, una vez por cuadro
ESCENA = 0x653E                                      # tras el mate, con el tablero a la vista, espera a que se pulse
AHOGADO = 0x518D


class Juego:
    def __init__(self, tablero=0, nivel=1, contra=0, espera=0, m=None, ciega=True, a_la_partida=True):
        self.m = m or M.Maquina(ciega=ciega)
        self.espera = espera
        if a_la_partida:
            self.al_menu()
            self.elige(tablero, nivel, contra)

    # ------------------------------------------------------------ las teclas
    def pulsa(self, *t, cuadros=3, suelta=3):
        self.m.tecla(*t)
        self.m.corre(cuadros)
        self.m.tecla()
        self.m.corre(suelta)

    def al_menu(self):
        """Portada, espacio y el menu listo."""
        m = self.m
        m.hasta(0x5F46 if self.espera < 0 else 0x6085, tope=6000)
        m.corre(30 + max(self.espera, 0))
        self.pulsa("A", cuadros=5)                   # soltarla antes: si no, el menu la da por pulsada
        m.hasta(0x614A, tope=6000)
        m.corre(4)

    def elige(self, tablero, nivel, contra=0):
        """En el menu: contra quien (3), nivel (4) y tablero (0 a 2), que es el que arranca."""
        m = self.m
        p = lambda t: self.pulsa(t, cuadros=8, suelta=8)          # noqa: E731  (cada paso repinta la flecha)
        if contra:
            while m.b(0xC03B) != 3:
                p("abajo")
            p("A")
            assert m.b(0xC3FC) == 0xFF
        if nivel > 1:
            while m.b(0xC03B) != 4:
                p("abajo")
            for _ in range(nivel - 1):
                p("A")
            assert m.b(0xC3FD) == nivel - 1, m.b(0xC3FD)
        while m.b(0xC03B) != tablero:
            p("arriba" if m.b(0xC03B) > tablero else "abajo")
        self.pulsa("A")
        m.hasta(0x6413, tope=6000)                   # los personajes, hasta que se pulse
        m.corre(20)
        m.tecla("A")
        m.hasta(BUCLE, tope=6000)
        m.tecla()
        m.corre(6)

    # ------------------------------------------------------------ el tablero
    turno = property(lambda s: s.m.b(0xC5DC) >> 7)
    acabada = property(lambda s: s.m.b(0xDBE0))

    def registro(self):
        """Las jugadas apuntadas en DC6A: (origen, destino, da jaque, acaba)."""
        m = self.m
        a, fin, out = 0xDC6A, m.w(0xDBCA), []
        while a < fin:
            a += 2
            o, d = m.b(a), m.b(a + 1)
            out.append((F.nombre(o & 127), F.nombre(d & 127), o >> 7, d >> 7))
        return out

    def tablero(self):
        """El tablero de 10 x 12 en letras: {casilla: pieza}, mayusculas las blancas."""
        out = {}
        for c in range(21, 99):
            v = self.m.b(0xC4B5 + c)
            if v != 0xFF and v & 7:
                p = ".PNBRQK"[v & 7]
                out[F.nombre(c)] = p.lower() if v & 0x80 else p
        return out

    def lleva(self, casilla, destino):
        """Pone el cursor en esa casilla."""
        m = self.m
        if m.b(0xC3FF) == 0:                         # NORMAL: la mano, de dos en dos puntos
            col, fil = ord(casilla[0]) - 97, 8 - int(casilla[1])
            if m.b(0xDBC8):
                col, fil = 7 - col, 7 - fil
            x = 0x29 + 20 * col + 10
            y = (0x0E if destino else 0x16) + 20 * fil + 10
            for _ in range(400):
                dx, dy = x - m.b(0xC06E), y - m.b(0xC06F)
                t = (["derecha"] if dx > 1 else ["izquierda"] if dx < -1 else []) + (["abajo"] if dy > 1 else ["arriba"] if dy < -1 else [])
                if not t:
                    break
                m.tecla(*t)
                m.corre(1)
            m.tecla()
            m.corre(3)
            return
        a = 0xDC00 if destino else 0xDBFD
        for _ in range(40):
            c, f = m.b(a) & 15, m.b(a + 1) & 15
            if f != int(casilla[1]):
                self.pulsa("arriba" if f < int(casilla[1]) else "abajo")
            elif c != ord(casilla[0]) - 96:
                self.pulsa("derecha" if c < ord(casilla[0]) - 96 else "izquierda")
            else:
                return
        raise RuntimeError("el cursor no llega a " + casilla)

    def opcion(self, n):
        """SELECT y la opcion n del menu de la partida: 0 otra, 1 repetir, 2 registro, 3 mueve el ordenador, 4 cambiar de lado, 5 rendirse."""
        m = self.m
        m.hasta(BUCLE)
        self.pulsa("SELECT", cuadros=6, suelta=12)
        for _ in range(8):
            if m.b(0xC064) == n:
                break
            self.pulsa("abajo", cuadros=4, suelta=4)
        assert m.b(0xC064) == n
        m.tecla("A")
        m.hasta(0x5987, tope=60)
        m.tecla()
        if n == 2:
            m.hasta(BUCLE, tope=600)                 # pintar el registro lleva su tiempo
        if n in (3, 4):
            self.sigue(90000)
        m.corre(8)

    def sigue(self, tope):
        """Hasta que el juego vuelva a esperar al jugador, o acabe la partida."""
        while True:
            p = self.m.hasta(BUCLE, ESCENA, AHOGADO, tope=tope)
            if (p == ESCENA) == (self.m.banco[0] == 7):   # en el banco 0 esa direccion es otra cosa
                return p

    def jugada(self, o, d, contesta=True, tope=90000):
        """La hace con las teclas y espera la respuesta. Devuelve False si el juego no la da por buena."""
        m = self.m
        n = len(self.registro())
        for _ in range(60):                          # el cursor sale solo cuando toca mover
            if m.b(0xDBDC) == 1:
                break
            m.corre(1)
        self.lleva(o, False)
        self.pulsa("A")
        if m.b(0xDBDC) != 2:
            return False
        self.lleva(d, True)
        m.tecla("A")
        m.hasta(0x5033, tope=60)                     # la jugada, entregada
        m.tecla()
        if not contesta:
            self.sigue(3000)
            return len(self.registro()) != n
        self.penso = None
        if not m.b(0xC3FC):                          # cuanto piensa: de b00:505D a b00:50B4
            while m.hasta(0x505D, ESCENA, AHOGADO, BUCLE, tope=3000) != 0x505D and m.banco[0] == 0 and m.z.pc != AHOGADO:
                if m.z.pc == BUCLE and len(self.registro()) == n:
                    return False                     # ilegal: vuelve a esperar
            if m.z.pc == 0x505D and m.banco[0] == 0:
                t = m.reloj
                while m.hasta(0x50B4, ESCENA, tope=tope) == ESCENA and m.banco[0] == 0:
                    pass
                if m.banco[0] == 7:                  # era mate: no habia nada que pensar
                    return True
                self.penso = (m.reloj - t) / 3579545
            else:
                m.corre(1)
                return True
        p = self.sigue(tope)
        m.corre(1)
        return len(self.registro()) != n or p != BUCLE
