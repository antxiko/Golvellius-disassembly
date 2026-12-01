#!/usr/bin/env python3
"""Los textos de Golvellius: el juego de caracteres y el decodificador.

LA FUENTE: b6:BCC2, 0x320 bytes = 100 dibujos de 8x8 que b6 funcion 3 (b6:81ED) copia a los patrones 0x80-0xE3
de los tercios 0 y 1 de la VRAM. Leidos mirando su imagen (tools/textos.py fuente): 0x80 el espacio, 0x81-0xAF los
hiragana, 0xB0-0xDE los katakana, 0xDF el punto medio, 0xE0 el dakuten y 0xE1 el handakuten (van DETRAS de la letra),
0xE2 la raya larga y 0xE3 el punto final. Lo de 0x20-0x5F es el ASCII de la fuente del marcador (b3 funcion 6):
letras, cifras y `]` = `!` (b7:42AE "WELCOME]").

EL FORMATO de las pistas y las casas (b4:80E3): letras hasta 0xFF (salto de linea) y 0x00 (fin).

Uso:  textos.py fuente <png>          la fuente dibujada, para comprobar la tabla
      textos.py lee <banco> <dir>     un texto
"""
import os
import sys
import unicodedata

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))

HIRA = "あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをんっ"
KATA = "アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲンッ"
TABLA = {0x80: " "}
for i, c in enumerate(HIRA):
    TABLA[0x81 + i] = c
for i, c in enumerate(KATA):
    TABLA[0xB0 + i] = c
TABLA.update({0xDF: "・", 0xE0: "゙", 0xE1: "゚", 0xE2: "ー", 0xE3: "。"})
for c in range(0x20, 0x60):
    TABLA.setdefault(c, chr(c))
TABLA[0x5D] = "!"
FUENTE = (6, 0xBCC2, 100)


def letra(c):
    return TABLA.get(c, "<%02X>" % c)


def decodifica(bs):
    """bytes -> texto unicode (el dakuten se junta con su letra); 0xFF = salto de linea."""
    s = "".join("\n" if c == 0xFF else letra(c) for c in bs)
    return unicodedata.normalize("NFC", s)


def lee(m, org, a, fin=0x00, nl=0xFF):
    """El texto de la direccion a del banco m (bytes) hasta `fin`; devuelve (texto, bytes leidos)."""
    i = a - org
    out = []
    while m[i] != fin:
        out.append(m[i])
        i += 1
    return decodifica(out), len(out) + 1


def main(argv):
    import bancos as B
    d = B.rom()
    if argv[1] == "fuente":
        from PIL import Image
        b, a, n = FUENTE
        g = B.banco(d, b)[a - 0x8000:a - 0x8000 + n * 8]
        im = Image.new("L", (10 * 10, 10 * 10), 0)
        px = im.load()
        for c in range(n):
            for y in range(8):
                for x in range(8):
                    if g[c * 8 + y] & (0x80 >> x):
                        px[(c % 10) * 10 + x, (c // 10) * 10 + y] = 255
        im.resize((400, 400)).save(argv[2])
    elif argv[1] == "lee":
        b, a = int(argv[2]), int(argv[3], 16)
        print(lee(B.banco(d, b), 0x4000 if b == 7 else 0x8000, a)[0])


if __name__ == "__main__":
    main(sys.argv)
