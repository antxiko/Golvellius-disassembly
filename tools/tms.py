#!/usr/bin/env python3
"""La pantalla del VDP del MSX1 (TMS9918) a partir de su VRAM y sus 8 registros: SCREEN 1 (G1) y SCREEN 2 (G2),
con los sprites (tamano y ampliacion de R1, 4 por linea, el corte en Y = 208).

    pinta(vram, regs) -> PIL.Image de 256x192
"""
PALETA = [(0, 0, 0), (0, 0, 0), (33, 200, 66), (94, 220, 120), (84, 85, 237), (125, 118, 252), (212, 82, 77),
          (66, 235, 245), (252, 85, 84), (255, 121, 120), (212, 193, 84), (230, 206, 128), (33, 176, 59),
          (201, 91, 186), (204, 204, 204), (255, 255, 255)]


def modo(regs):
    m1, m2, m3 = (regs[1] >> 4) & 1, (regs[1] >> 3) & 1, (regs[0] >> 1) & 1
    return {(0, 0, 0): "G1", (0, 0, 1): "G2", (1, 0, 0): "T1", (0, 1, 0): "MC"}.get((m1, m2, m3), "?")


def pinta(vram, regs, sprites=True):
    from PIL import Image
    im = Image.new("RGB", (256, 192), PALETA[regs[7] & 15])
    px = im.load()
    fondo = regs[7] & 15
    nombres = (regs[2] & 0x0F) << 10
    m = modo(regs)
    if not regs[1] & 0x40:                                  # pantalla apagada (BL = 0)
        return im
    if m == "G2":
        pat = (regs[4] & 0x04) << 11
        col = (regs[3] & 0x80) << 6
        mpat = ((regs[4] & 3) << 8) | 0xFF
        mcol = ((regs[3] & 0x7F) << 3) | 7
        for ty in range(24):
            for tx in range(32):
                n = vram[nombres + ty * 32 + tx] + (ty // 8) * 256
                for fy in range(8):
                    p = vram[pat + (n & mpat) * 8 + fy]
                    c = vram[col + (n & mcol) * 8 + fy]
                    fg, bg = c >> 4, c & 15
                    for fx in range(8):
                        k = fg if p & (0x80 >> fx) else bg
                        px[tx * 8 + fx, ty * 8 + fy] = PALETA[k or fondo]
    elif m == "G1":
        pat = (regs[4] & 7) << 11
        col = regs[3] << 6
        for ty in range(24):
            for tx in range(32):
                n = vram[nombres + ty * 32 + tx]
                c = vram[col + n // 8]
                fg, bg = c >> 4, c & 15
                for fy in range(8):
                    p = vram[pat + n * 8 + fy]
                    for fx in range(8):
                        k = fg if p & (0x80 >> fx) else bg
                        px[tx * 8 + fx, ty * 8 + fy] = PALETA[k or fondo]
    if sprites and m in ("G1", "G2", "MC"):
        pinta_sprites(vram, regs, px)
    return im


def pinta_sprites(vram, regs, px):
    sat = (regs[5] & 0x7F) << 7
    spg = (regs[6] & 7) << 11
    tam = 16 if regs[1] & 2 else 8
    amp = 2 if regs[1] & 1 else 1
    lado = tam * amp
    lista = []
    for i in range(32):
        y, x, n, c = vram[sat + 4 * i:sat + 4 * i + 4]
        if y == 208:
            break
        lista.append((i, y, x, n, c))
    cuenta = [0] * 256
    puesto = {}
    for i, y, x, n, c in lista:
        y = (y + 1) & 0xFF
        if y > 0xE0:
            y -= 256
        if c & 0x80:
            x -= 32
        if tam == 16:
            n &= 0xFC
        for fy in range(lado):
            yy = y + fy
            if not 0 <= yy < 192:
                continue
            if cuenta[yy] >= 4:
                continue
            cuenta[yy] += 1
            if not c & 15:
                continue
            ry = fy // amp
            for fx in range(lado):
                xx = x + fx
                if not 0 <= xx < 256 or (xx, yy) in puesto:
                    continue
                rx = fx // amp
                b = vram[spg + n * 8 + (rx // 8) * 16 + ry]
                if b & (0x80 >> (rx % 8)):
                    px[xx, yy] = PALETA[c & 15]
                    puesto[(xx, yy)] = i
