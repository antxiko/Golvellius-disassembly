#!/usr/bin/env python3
"""El mapa de los datos: cada zona que el trazado deja como datos, con quien apunta a ella.

Quien apunta, medido en los bytes del codigo trazado:
  - los operandos de 16 bits (ld rr,nn / ld ix,nn / ld a,(nn) ...) que caen en una zona de datos del mismo banco
    (o del banco 7, que esta siempre en 0x4000);
  - los punteros que se sacan por el trampolin 0x472A (`ld a,n / call 0x472A`): la palabra n & 0x1F de la tabla de
    0x8000 del banco n >> 5, con la instruccion de detras (casi siempre `ld de,<VRAM>` y la copia a la VRAM).

Uso:  datos.py [banco]      zonas de datos y referencias (todas o las de un banco)
"""
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import bancos as B  # noqa: E402
import cartucho as C  # noqa: E402

# opcodes con operando de 16 bits que es una direccion o un valor (sin prefijo / con DD-FD / con ED)
OPS16 = {0x01, 0x11, 0x21, 0x31, 0x22, 0x2A, 0x32, 0x3A}
OPS16_ED = {0x43, 0x53, 0x63, 0x73, 0x4B, 0x5B, 0x6B, 0x7B}


def zonas(b):
    with open(os.path.join(RAIZ, "work", "b%d.trace.json" % b)) as f:
        t = json.load(f)
    return [(a, z) for k, a, z in t["blocks"] if k == "d"], t


def referencias(d, ts):
    """{(banco, direccion): [(banco, pc, que)]} de todo el codigo trazado."""
    refs = {}
    for b in range(C.N):
        t = ts[b]
        for pc in sorted(t.starts):
            op = t.byte(pc)
            v = None
            if op in OPS16:
                v = t.word(pc + 1)
            elif op in (0xDD, 0xFD) and t.inside(pc + 3) and t.byte(pc + 1) in (0x21, 0x22, 0x2A):
                v = t.word(pc + 2)
            elif op == 0xED and t.inside(pc + 3) and t.byte(pc + 1) in OPS16_ED:
                v = t.word(pc + 2)
            if v is None:
                continue
            if 0x4000 <= v < 0x8000:
                refs.setdefault((7, v), []).append((b, pc, "valor"))
            elif 0x8000 <= v < 0xC000 and b != 7:
                refs.setdefault((b, v), []).append((b, pc, "valor"))
        prev = None
        for pc in sorted(t.starts):
            if t.byte(pc) == 0xCD and t.word(pc + 1) in C.BUSCA and prev is not None and t.byte(prev) == 0x3E:
                n = t.byte(prev + 1)
                bd, a = B.destino(d, n)
                refs.setdefault((bd, a), []).append((b, pc, "busca A=%02X" % n))
            prev = pc
    return refs


def main(argv):
    d, ts, extra, datos = B.todo()
    refs = referencias(d, ts)
    solo = int(argv[1]) if len(argv) > 1 else None
    for b in range(C.N):
        if solo is not None and b != solo:
            continue
        zs, t = zonas(b)
        tot = sum(z - a for a, z in zs)
        print("== b%d: %d zonas de datos, %d bytes" % (b, len(zs), tot))
        for a, z in zs:
            dentro = sorted((x, r) for (bb, x), r in refs.items() if bb == b and a <= x < z)
            print("  %04X-%04X %5d  %s" % (a, z - 1, z - a, " ".join(
                "%04X<%s" % (x, ",".join("b%d:%04X%s" % (rb, rp, "" if q == "valor" else "(%s)" % q)
                                         for rb, rp, q in r[:3])) for x, r in dentro[:6])))


if __name__ == "__main__":
    main(sys.argv)
