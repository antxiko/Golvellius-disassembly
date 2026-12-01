#!/usr/bin/env python3
"""Las 11 cuevas pintadas desde la ROM, con el mismo algoritmo que b5:85CC / b5:8614 (cuevas verticales) y
b5:8748 / b5:8797 (cuevas de lado), sobre un bufer largo en vez del circular de 0xD900.

Cada fila del mapa (b5:881F, una palabra) son 12 casillas de 2 x 2 patrones; la fila nueva se escribe dos filas de
patrones (48 bytes) por ENCIMA de la anterior: b5:85CC acaba entrando en b5:8606 (una fila) y quien la llama la sube
otra (b5:802C hace las dos; en el juego, b5 funciones 1 y 3). Una pared son los patrones 0x80 0x81 / 0x82 0x83; sus vecinas reciben los bordes 0x88-0x8C; el
suelo es 0x84-0x87 (bit 15 de la palabra) o 0x20. Las cuevas de lado (4-8 y 10) usan la misma palabra como columna
(de abajo arriba) y avanzan a la derecha.

Los patrones 0x80-0x8C de cada cueva: b7:499F (las 0-8 de b6 funcion 1, las 9-10 de b5 funcion 0x14); los demas,
los del mapa (b3 funcion 0).

Uso:  cuevas.py png <cueva> <fichero>       la cueva entera
      cuevas.py todas <dir>
"""
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import bancos as B  # noqa: E402
import mapa as M  # noqa: E402

DE_LADO = {4, 5, 6, 7, 8, 10}          # b4:9128: las 4-8 por b5 funcion 0x0A; la 9 vertical; la 10 de lado (b5:80F7)


def w(m, a):
    return m[a - 0x8000] | m[a - 0x7FFF] << 8


def mapa_cueva(d, c):
    """(filas que se leen: palabras 1..n), como b5:85CC."""
    m = B.banco(d, 5)
    base, n = w(m, 0x881F + 2 * c), w(m, 0x8835 + 2 * c)
    return [w(m, base + 2 * k) for k in range(1, n + 1)]


def casilla(buf, hl, de, suelo):
    """b5:8614: la casilla del bit alto de DE en buf[hl]; devuelve DE desplazado."""
    pared = (de >> 15) & 1
    de = (de << 1) & 0xFFFF
    if pared:
        buf[hl], buf[hl + 1] = 0x80, 0x81
        buf[hl + 0x18], buf[hl + 0x19] = 0x82, 0x83
        p = hl - 1                                   # la de la izquierda (su mitad derecha)
        if buf[p] not in (0x81, 0x20):
            buf[p] = 0x88
            buf[p + 0x18] = 0x20
        p += 0x30                                    # dos filas mas abajo
        if buf[p] == 0x88:
            buf[p] = 0x8B
        elif buf[p] == 0x8A:
            buf[p] = 0x8C
        elif buf[p] not in (0x20, 0x81):
            buf[p] = 0x89
        p += 1
        if buf[p] not in (0x80, 0x20):
            buf[p] = 0x20
            p += 1
            if buf[p] == 0x88:
                buf[p] = 0x20
            elif buf[p] != 0x81:
                buf[p] = 0x8A
    else:
        if suelo:
            buf[hl], buf[hl + 1], buf[hl + 0x18], buf[hl + 0x19] = 0x84, 0x85, 0x86, 0x87
        else:
            buf[hl] = buf[hl + 1] = buf[hl + 0x18] = buf[hl + 0x19] = 0x20
    return de


def rejilla(d, c):
    """Los nombres de toda la cueva: lista de filas de 24 patrones, de arriba abajo."""
    filas = mapa_cueva(d, c)
    n = len(filas)
    alto = 2 * n + 4
    buf = bytearray([0x20]) * (24 * (alto + 4))
    ptr = 24 * alto                                  # la primera fila, abajo del todo
    for de in filas:
        suelo = de & 0x8000
        de |= 0x8000
        hl = ptr
        for _ in range(12):
            de = casilla(buf, hl, de, suelo)
            hl += 2
        ptr -= 48                                    # b5:85CC acaba en b5:8606 y b5:802C la llama otra vez: 2 filas
    out = [list(buf[24 * k:24 * k + 24]) for k in range(alto + 4)]
    # fuera las filas de arriba que no se escribieron
    while out and all(x == 0x20 for x in out[0]):
        out.pop(0)
    return out


def rejilla_lado(d, c):
    """La cueva de lado: 24 filas de patrones por (2 * columnas) columnas, como b5:8748 / b5:8797 (cada palabra es
    una columna de 12 casillas de abajo arriba; la cueva avanza dos columnas de patrones por palabra)."""
    filas = mapa_cueva(d, c)
    W = 2 * len(filas) + 8
    g = [[0x20] * W for _ in range(24)]

    def put(r, x, v):
        if 0 <= r < 24 and 0 <= x < W:
            g[r][x] = v

    def get(r, x):
        return g[r][x] if 0 <= r < 24 and 0 <= x < W else 0x20
    for j, de in enumerate(filas):
        cx = 2 * j + 2
        suelo = de & 0x8000
        de |= 0x8000
        for k in range(12):
            r = 22 - 2 * k                              # de abajo (filas 22-23) arriba
            pared = (de >> 15) & 1
            de = (de << 1) & 0xFFFF
            if pared:                                   # b5:87A0
                put(r, cx, 0x80); put(r, cx + 1, 0x81); put(r + 1, cx + 1, 0x83); put(r + 1, cx, 0x82)
                a = get(r, cx - 1)
                if a not in (0x81, 0x20):
                    put(r, cx - 1, 0x20 if a == 0x8A else 0x88)
                    put(r + 1, cx - 1, 0x20)
                a = get(r + 2, cx - 1)                  # b5:87C8: la de debajo, en la columna de antes
                if a == 0x88:
                    put(r + 2, cx - 1, 0x8B)
                elif a == 0x8A:
                    put(r + 2, cx - 1, 0x8C)
                elif a not in (0x20, 0x81):
                    put(r + 2, cx - 1, 0x89)
                a = get(r + 2, cx)                      # b5:87E7
                if a not in (0x80, 0x20):
                    put(r + 2, cx, 0x20)
                    put(r + 2, cx + 1, 0x8A)
            elif suelo:                                 # b5:8803
                put(r, cx, 0x84); put(r, cx + 1, 0x85); put(r + 1, cx + 1, 0x87); put(r + 1, cx, 0x86)
            else:
                put(r, cx, 0x20); put(r, cx + 1, 0x20); put(r + 1, cx + 1, 0x20); put(r + 1, cx, 0x20)
    return g


def vram_cueva(d, c):
    v = M.vram_mapa(d)
    if c < 9:
        b, a = B.destino(d, 0xC1)
        i = c
    else:
        b, a = B.destino(d, 0xB4)
        i = c - 9
    m = B.banco(d, b)
    pat, col = w(m, a + 4 * i), w(m, a + 4 * i + 2)
    for t in range(3):
        v[t * 0x800 + 0x400:t * 0x800 + 0x468] = m[pat - 0x8000:pat - 0x8000 + 0x68]
        v[0x2000 + t * 0x800 + 0x400:0x2000 + t * 0x800 + 0x468] = m[col - 0x8000:col - 0x8000 + 0x68]
    return v


def png(c, ruta):
    d = B.rom()
    ns = rejilla_lado(d, c) if c in DE_LADO else rejilla(d, c)
    v = vram_cueva(d, c)
    im = M.pinta_nombres(v, [[x for x in f] for f in ns])
    im.save(ruta)
    return im


if __name__ == "__main__":
    if sys.argv[1] == "png":
        png(int(sys.argv[2]), sys.argv[3])
    elif sys.argv[1] == "todas":
        for c in range(11):
            print(c, png(c, os.path.join(sys.argv[2], "cueva_%02d.png" % c)).size)
