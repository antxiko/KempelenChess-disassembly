#!/usr/bin/env python3
"""Las musicas, los efectos y la voz, a MP3. Las diez canciones y los efectos los toca el cartucho ejecutado (sus rutinas
b07:6BA7 y las de b00:6F77 en adelante) y se apunta lo que escribe en el PSG en cada cuadro; la voz sale de sus 4.096
muestras de b01:8EAD, al ritmo medido del bucle de b01:8E73.

Uso: sonidos.py <carpeta>
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import partida as J  # noqa: E402

HZ = 3579545 / (228 * 262)
# El nombre que les da la prueba de sonido (5FBD), y donde suenan
CANCIONES = {0: "queens_talk", 1: "jupiter", 2: "ws", 4: "one_night_mt_hage", 5: "silence_over", 6: "coming_soon", 7: "wiliam_tell", 8: "bug_off", 9: "ru_n_ta_tta"}
EFECTOS = {"comer_normal": 0x6F77, "salto_battle": 0x6FC8, "coger": 0x7019, "sin_uso_1": 0x7069, "comer_battle": 0x70B7, "sin_uso_2": 0x70E0, "sin_uso_3": 0x7132, "sin_uso_4": 0x7157,
           "rpg_peon_negro": 0x71BA, "rpg_peon_blanco_y_alfiles": 0x720A, "rpg_torre_dama_rey_blancos": 0x725C, "rpg_caballos": 0x72B6, "rpg_dama_negra": 0x7305, "rpg_torre_negra": 0x7356, "rpg_rey_negro": 0x73A7,
           "comer_rpg": 0x73F8, "aviso": 0x7449}


def quieta(m):
    """Deja el programa dando vueltas en un `ei / jr $`, con sus interrupciones en marcha."""
    m.pon(0xFE80, 0xFB, 0x18, 0xFE)
    m.z.pc = 0xFE80


def cuadros(m, n, para=None):
    out = []
    m.sonidos()
    for _ in range(n):
        m.corre(1)
        out.append([(r, v) for _, r, v in m.sonidos() if r < 14])
        if para and para():
            break
    return out


def canciones():
    """{n: (cuadros, donde vuelve a empezar o None)}"""
    j = J.Juego(a_la_partida=False)
    m = j.m
    m.hasta(0x6085, tope=6000)
    base = m.guarda()
    out = {}
    for n in CANCIONES:
        m.carga(base)
        m.pon(0xC154, 0xFF)
        m.llama(0x6BA7, a=n)
        quieta(m)
        visto, c, vuelve = {}, [], None
        m.sonidos()
        for k in range(60 * 400):
            e = m.trozo(0xC0EC, 0xC157 - 0xC0EC)
            if e in visto and k > 60:
                vuelve = visto[e]
                break
            visto[e] = k
            m.corre(1)
            c.append([(r, v) for _, r, v in m.sonidos() if r < 14])
            if m.b(0xC113) == 0xFF:
                break
        out[n] = (c, vuelve)
    return out


def efectos():
    j = J.Juego(tablero=0)
    m = j.m
    base = m.guarda()
    out = {}
    for t, a in EFECTOS.items():
        m.carga(base)
        m.llama(0x7507)
        m.sonidos()
        m.llama(a)
        quieta(m)
        c = [[(r, v) for _, r, v in m.sonidos() if r < 14]] + cuadros(m, 300)
        regs = {}
        for q in c[:3]:
            regs.update(q)
        forma, per = regs.get(13, 0) & 15, regs.get(11, 0) | regs.get(12, 0) << 8
        usa_env = any(regs.get(8 + i, 0) & 16 for i in range(3))
        seg = 256 * per / 1789772.5
        n = 150 if t.startswith("rpg_") else int(min(seg * HZ + 8, 300)) if usa_env and forma < 8 else 150 if usa_env else 90
        out[t] = (c[:n], forma, seg)
    return out


def voz():
    """(muestras a 44.100 Hz, ciclos por muestra)."""
    import numpy as np
    from psg_sintesis import VOLUMEN
    j = J.Juego(tablero=0)
    m = j.m
    m.sonidos()
    m.llama(0x8E52, tope=3000)
    e = [(t, v) for t, r, v in m.sonidos() if r == 8][1:]
    b = F.lee(1, 0x8EAD, 0x800)
    n = [x for v in b for x in (~v & 15, ~v >> 4 & 15)]
    assert [v for _, v in e[:4096]] == n
    ciclos = (e[4095][0] - e[0][0]) / 4095
    t = np.arange(int(4096 * ciclos / 3579545 * 44100))
    v = np.array(VOLUMEN)[np.array(n)[np.minimum((t / 44100 * 3579545 / ciclos).astype(int), 4095)]]
    v = v - np.convolve(v, np.ones(2205) / 2205, mode="same")
    return (v / np.abs(v).max() * 0.9 * 32767).astype(np.int16), ciclos


def main(d):
    import psg_sintesis as P
    os.makedirs(d, exist_ok=True)
    info = {}
    for n, (c, v) in canciones().items():
        x, k = P.desarrolla(c, v, HZ)
        P.a_mp3(P.sintetiza(x if k else x + [[(8, 0), (9, 0), (10, 0)]] * 6, HZ), os.path.join(d, "musica_%d_%s.mp3" % (n, CANCIONES[n])), k, HZ)
        info["musica_%d" % n] = [round(len(c) / HZ, 1), None if v is None else round(v / HZ, 1)]
        print("musica", n, CANCIONES[n], "%.1f s" % (len(c) / HZ), "acaba" if v is None else "vuelve al segundo %.1f" % (v / HZ), flush=True)
    for t, (c, forma, seg) in efectos().items():
        P.a_mp3(P.sintetiza(c, HZ), os.path.join(d, "efecto_%s.mp3" % t), 20 if t.startswith("rpg_") or forma >= 8 else 0, HZ)
        info["efecto_" + t] = [round(len(c) / HZ, 2), forma]
        print("efecto", t, "%.2f s, envolvente %d, %.2f s" % (len(c) / HZ, forma, seg))
    x, ciclos = voz()
    P.a_mp3(x, os.path.join(d, "voz_mate.mp3"))
    info["voz"] = [round(len(x) / 44100, 2), round(3579545 / ciclos)]
    print("voz: %.2f s, %.0f muestras por segundo" % (len(x) / 44100, 3579545 / ciclos))
    with open(os.path.join(F.RAIZ, "work", "sonidos.json"), "w", encoding="utf-8") as f:
        json.dump(info, f)


if __name__ == "__main__":
    main(sys.argv[1])
