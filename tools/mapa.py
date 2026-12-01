#!/usr/bin/env python3
"""El mundo de Golvellius y sus 11 cuevas, desde la ROM.

EL MUNDO (b7:4CB4 / b7:4D74): 12 x 12 pantallas; la pantalla n (0-0x8F) son 12 x 12 casillas en RLE (b2 funcion 0x10,
b2:9FA9: un byte de largo y los datos; cada byte: la casilla en los 5 bits bajos y las repeticiones de mas en los 3
altos, 7 = la cuenta en el byte siguiente). Cada casilla son 2 x 2 patrones de la tabla b7:52DD. La casilla 0 se pinta
como la 0x1E; las 8 y 9 son 0x11 hasta vencer al jefe 0; la casilla 6 de la pantalla 0x50 y la 0x41 de la 0x20 estan
cerradas hasta vencer a los jefes 1 y 2 (b7:4CEC-4D36). Los patrones y colores: b3:81B2 / b3:89B2 (b3 funcion 0).

LAS CUEVAS (b5:85CC / b5:8614): filas de una palabra (b5:881F, b5:8835); 12 casillas en los 12 bits altos (1 = pared,
la primera siempre pared), el bit 15 dice si el suelo tiene dibujo (0x84-0x87) o esta vacio (0x20), los 4 bits bajos
el enemigo de la fila. Pared = 0x80 0x81 / 0x82 0x83 con sus bordes (0x88-0x8C) en las casillas de alrededor.

Uso:  mapa.py mundo <png> [jefes]     el mundo entero (jefes = los bits de 0xE01E; por omision 0, como al empezar)
      mapa.py pantalla <n> <png>      una pantalla
"""
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import bancos as B  # noqa: E402
import tms  # noqa: E402

CASILLAS = 0x52DD
PANTALLAS = 0x9FA9


def rom():
    return B.rom()


def punteros(d):
    """El principio de los datos de cada una de las 144 pantallas (b7:4706)."""
    m = B.banco(d, 2)
    i = PANTALLAS - 0x8000
    out = []
    for _ in range(0x90):
        out.append(i + 1)
        i += 1 + m[i]
    return out


def casillas(d, n, jefes=0):
    """Las 144 casillas de la pantalla n, como las deja b7:4CB4."""
    m = B.banco(d, 2)
    i = punteros(d)[n]
    out = []
    pend, rep = 0, 0
    while len(out) < 144:
        if pend:
            pend -= 1
            out.append(rep)
            continue
        b = m[i]
        i += 1
        c = b & 0x1F
        if c == b:
            out.append(c)
            continue
        rep = c
        k = b >> 5
        if k == 7:
            k = m[i] - 1
            i += 1
        pend = k
        out.append(c)
    if not jefes & 2 and n == 0x50:
        out[6] = 0x1E
    if not jefes & 4 and n == 0x20:
        out[0x41] = 0x16
    return out


def nombres(d, n, jefes=0):
    """La tabla de nombres de la zona de juego (24 x 24) de la pantalla n (b7:4D0D-4D69)."""
    b7 = B.banco(d, 7)
    cs = casillas(d, n, jefes)
    out = [[0] * 24 for _ in range(24)]
    for k, c in enumerate(cs):
        if c == 0:
            c = 0x1E
        if 8 <= c < 0x0A and not jefes & 1:
            c = 0x11
        f, col = divmod(k, 12)
        t = b7[CASILLAS - 0x4000 + c * 4:CASILLAS - 0x4000 + c * 4 + 4]
        out[2 * f][2 * col], out[2 * f][2 * col + 1] = t[0], t[1]
        out[2 * f + 1][2 * col], out[2 * f + 1][2 * col + 1] = t[2], t[3]
    return out


def vram_mapa(d):
    """La VRAM como la deja b3 funcion 0: patrones y colores del mapa en los tres tercios."""
    b3 = B.banco(d, 3)
    v = bytearray(0x4000)
    pat = b3[0x81B2 - 0x8000:0x89B2 - 0x8000]
    col = b3[0x89B2 - 0x8000:0x91B2 - 0x8000]
    for t in range(3):
        v[t * 0x800:(t + 1) * 0x800] = pat
        v[0x2000 + t * 0x800:0x2000 + (t + 1) * 0x800] = col
    return v


def pinta_nombres(v, ns, x0=0, y0=0, im=None):
    """Pinta una rejilla de nombres con los patrones de v (como en SCREEN 2, el tercio por la fila de pantalla)."""
    from PIL import Image
    alto, ancho = len(ns), len(ns[0])
    if im is None:
        im = Image.new("RGB", (ancho * 8, alto * 8))
    px = im.load()
    for fy in range(alto):
        tercio = (fy % 24) // 8
        for fx in range(ancho):
            n = ns[fy][fx] + tercio * 256
            for y in range(8):
                p = v[n * 8 + y]
                c = v[0x2000 + n * 8 + y]
                for x in range(8):
                    k = (c >> 4) if p & (0x80 >> x) else (c & 15)
                    px[x0 + fx * 8 + x, y0 + fy * 8 + y] = tms.PALETA[k or 1]
    return im


def pantalla_png(n, ruta, jefes=0):
    d = rom()
    pinta_nombres(vram_mapa(d), nombres(d, n, jefes)).save(ruta)


def mundo_png(ruta, jefes=0, escala=1):
    from PIL import Image
    d = rom()
    v = vram_mapa(d)
    im = Image.new("RGB", (12 * 192, 12 * 192))
    for n in range(0x90):
        f, c = divmod(n, 12)
        pinta_nombres(v, nombres(d, n, jefes), c * 192, f * 192, im)
    if escala != 1:
        im = im.resize((im.width * escala // 1, im.height * escala // 1))
    im.save(ruta)
    return im


if __name__ == "__main__":
    if sys.argv[1] == "mundo":
        mundo_png(sys.argv[2], int(sys.argv[3], 0) if len(sys.argv) > 3 else 0)
    elif sys.argv[1] == "pantalla":
        pantalla_png(int(sys.argv[2], 0), sys.argv[3])
