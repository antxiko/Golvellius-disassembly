#!/usr/bin/env python3
"""Las cifras de cada tipo de objeto, sacadas de su propio codigo.

Cada enemigo se prepara la primera vez con `ld bc,VVDD / ld de,MMCC / call 0x595C` (b7:595C `pon_vida`):
+0x20 = VV la vida (los golpes, cada uno resta la fuerza de la espada 0xE020 + 1), +0x21 = DD el dano que hace,
+0x23 = MM el dinero que deja (en decenas, como el marcador) y +4 = CC el color del sprite. Los jefes (banco 5)
no pasan por aqui (ver la pagina de los jefes).

La rutina de cada tipo sale de la tabla b7:7F03 (tools/bancos.py); el tipo 0x20-0x27 (los jefes) va al banco 5,
funcion 12 + n.

Uso:  enemigos.py           tabla tipo, rutina, vida, dano, dinero, color
"""
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import bancos as B  # noqa: E402

PON_VIDA = 0x595C


def rutinas(d):
    """{tipo: (banco, rutina)}."""
    ws = B.tabla(d, 7, 0x7F03)
    out = {}
    for t, w in enumerate(ws):
        if t == 0:
            continue
        if w == 0x5E96:
            out[t] = B.destino(d, (t + 0x8C) & 0xFF)
        else:
            out[t] = (7, w)
    return out


def cifras(d, b, a, hasta=0x180):
    """Las `ld bc / ld de / call 0x595C` del tramo a..a+hasta de la rutina (la primera que aparece)."""
    m = B.banco(d, b)
    org = 0x4000 if b == 7 else 0x8000
    i = a - org
    fin = min(len(m) - 8, i + hasta)
    while i < fin:
        if m[i] == 0x01 and m[i + 3] == 0x11 and m[i + 6] == 0xCD and (m[i + 7] | m[i + 8] << 8) == PON_VIDA:
            return dict(vida=m[i + 2], dano=m[i + 1], dinero=m[i + 5], color=m[i + 4], en=(b, org + i))
        i += 1
    return None


def tabla(d=None):
    d = d or B.rom()
    out = {}
    rs = rutinas(d)
    for t, (b, a) in sorted(rs.items()):
        # hasta la rutina siguiente del mismo banco (las rutinas de los tipos van seguidas)
        despues = [x for bb, x in rs.values() if bb == b and x > a]
        hasta = (min(despues) - a) if despues else 0x180
        out[t] = (b, a, cifras(d, b, a, min(hasta, 0x180)))
    return out


def main():
    for t, (b, a, c) in tabla().items():
        if c:
            print("tipo %02X  b%d:%04X  vida %3d  dano %3d  dinero %3d  color %2d   (b%d:%04X)" % (
                t, b, a, c["vida"], c["dano"], c["dinero"], c["color"], c["en"][0], c["en"][1]))


if __name__ == "__main__":
    main()
