#!/usr/bin/env python3
"""Coteja tools/mapa.py y tools/cuevas.py con las rutinas del propio juego, ejecutadas en tools/golv_run.py:
  - el mundo: b7:4706 (la tabla de pantallas) y b7:4CB4 (abre una pantalla) para las 144, sin jefes y con los 8;
    el mapa de casillas de 0xEE00 y los patrones del bufer de (0xE010) tienen que ser los de mapa.py; la VRAM tras
    b3 funcion 0 (b3:8010), la de mapa.vram_mapa;
  - las cuevas verticales: b5:85CC + b5:8606 fila a fila; cada fila de patrones, cuando ya no la toca nadie (3 filas
    de mapa despues), igual que la de cuevas.rejilla;
  - las de lado: b5:8748 + b5:878D columna a columna, igual que cuevas.rejilla_lado (sin las 2 columnas del borde
    del bufer circular de 32, donde el `inc hl` del juego pasa a la fila siguiente).

Uso:  coteja_mapas.py [todo]      sin argumento: una muestra (12 pantallas, las cuevas 0 y 4)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import bancos as B  # noqa: E402
import cuevas as C  # noqa: E402
import golv_run as G  # noqa: E402
import mapa as M  # noqa: E402


def maquina():
    g = G.Golv()
    g.arranca()
    g.cuadros(200)
    return g


def mundo(g, d, pantallas=range(0x90)):
    g.corre(0x4706)
    mal = []
    for n in pantallas:
        f, c = divmod(n, 12)
        for jefes in (0, 0xFF):
            g.mem[0xE017], g.mem[0xE018], g.mem[0xE01E] = c, f, jefes
            g.corre(0x4CB4)
            cs = list(g.mem[0xEE00:0xEE90])
            mio = [0x1E if x == 0 else (0x11 if 8 <= x < 10 and not jefes & 1 else x) for x in M.casillas(d, n, jefes)]
            buf = g.mem[0xE010] | g.mem[0xE011] << 8
            ns = [[g.mem[buf + 24 * y + x] for x in range(24)] for y in range(24)]
            if cs != mio or ns != M.nombres(d, n, jefes):
                mal.append((n, jefes))
    g._escribir(0x7000, 3)
    g.corre(0x8010)
    v = M.vram_mapa(d)
    vram_mal = sum(1 for i in range(0x3800) if 0x1800 <= i < 0x2000 or g.vdp.vram[i] == v[i]) != 0x3800
    return mal, vram_mal


def _pon(g, m5, c):
    base, n = C.w(m5, 0x881F + 2 * c), C.w(m5, 0x8835 + 2 * c)
    g.mem[0xE05B] = g.mem[0xE05C] = 0
    g.mem[0xE05D], g.mem[0xE05E] = base & 0xFF, base >> 8
    g.mem[0xE068], g.mem[0xE069] = n & 0xFF, n >> 8
    return n


def cueva_vertical(g, d, c):
    m5 = B.banco(d, 5)
    for a in range(0xD900, 0xD900 + 0x2A0):
        g.mem[a] = 0x20
    n = _pon(g, m5, c)
    g.mem[0xE058], g.mem[0xE059] = 0x00, 0xD9
    mia = C.rejilla(d, c)

    def fila(off):
        a = (off - 0xD900) % 0x2A0
        return [g.mem[0xD900 + (a + i) % 0x2A0] for i in range(24)]
    bien = mal = 0
    for k in range(n):
        g._escribir(0x7000, 5)
        g.corre(0x85CC)
        g._escribir(0x7000, 5)
        g.corre(0x8606)
        if k >= 4:
            p = g.mem[0xE058] | g.mem[0xE059] << 8
            j = k - 3                                  # la fila de mapa que ya no cambia (1 = la primera)
            for r, off in ((0, 24 * 8), (1, 24 * 9)):
                mio = mia[len(mia) - 1 - 2 - (2 * (j - 1)) - (1 - r) - 2]
                if fila(p + off) == mio:
                    bien += 1
                else:
                    mal += 1
    return bien, mal


def cueva_lado(g, d, c):
    m5 = B.banco(d, 5)
    for a in range(0xD900, 0xD900 + 0x300):
        g.mem[a] = 0x20
    n = _pon(g, m5, c)
    g.mem[0xE058] = 0
    mia = C.rejilla_lado(d, c)
    bien = mal = 0
    for j in range(n):
        g._escribir(0x7000, 5)
        g.corre(0x8748)
        g._escribir(0x7000, 5)
        g.corre(0x878D)
        if j >= 3:
            jc = j - 3
            x = (2 * jc) % 32
            if x <= 29:
                for dx in (0, 1):
                    gc = [g.mem[0xD900 + 32 * r + x + dx] for r in range(24)]
                    mc = [mia[r][2 * jc + 2 + dx] for r in range(24)]
                    if gc == mc:
                        bien += 1
                    else:
                        mal += 1
    return bien, mal


def main(argv):
    d = B.rom()
    g = maquina()
    todo = len(argv) > 1 and argv[1] == "todo"
    mal, vram_mal = mundo(g, d, range(0x90) if todo else range(0, 0x90, 12))
    print("mundo: pantallas distintas %s; VRAM %s" % (mal or "ninguna", "DISTINTA" if vram_mal else "igual"))
    for c in (range(11) if todo else (0, 4)):
        bien, malas = (cueva_lado if c in C.DE_LADO else cueva_vertical)(g, d, c)
        print("cueva %d: %d filas o columnas de patrones iguales, %d distintas" % (c, bien, malas))


if __name__ == "__main__":
    main(sys.argv)
