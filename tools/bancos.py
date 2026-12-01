#!/usr/bin/env python3
"""Traza el cartucho entero, banco a banco, resolviendo las llamadas que cruzan el mapper.

Golvellius (Compile, 1987) es un MegaROM de 128 KB con mapper ASCII de 16 KB: escribir en 0x6000 pone un banco en
0x4000-0x7FFF y en 0x7000 lo pone en 0x8000-0xBFFF. Lo que dice la ROM (medido en los bytes, ver cartucho.py):
el banco 7 se queda fijo en 0x4000 desde el arranque y los bancos 0-6 se turnan en 0x8000. Cada banco 0-6 empieza
con una tabla de funciones (palabras) en 0x8000, y se le llama por el trampolin del banco 7 con
A = bbbiiiii: banco A >> 5, funcion A & 0x1F.

Por eso cada llamada `ld a,n / call trampolin` se resuelve sin ejecutar nada: es la palabra n & 0x1F de la tabla
del banco n >> 5. Este programa:
  1. traza cada modulo con sus entradas de src/bN.entries (las puestas a mano, cada una con su porque) mas las que
     salen de las llamadas resueltas en la vuelta anterior (work/bN.auto.entries);
  2. busca en el codigo trazado cada llamada al trampolin con su `ld a,n` delante;
  3. repite hasta que no aparece ninguna entrada nueva.

Uso:  bancos.py            traza y escribe work/bN.{blocks,trace.json} y work/bN.auto.entries
      bancos.py llamadas   lista cada llamada resuelta (banco:pc -> banco:destino)
"""
import json
import os
import subprocess
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402
import z80trace as Z  # noqa: E402


def rom():
    return open(os.path.join(RAIZ, "golvellius.rom"), "rb").read()


def banco(d, b):
    return d[b * C.TAM:(b + 1) * C.TAM]


def lee_entradas(ruta):
    ents, saltos, ajenos = [], {}, set()
    if not os.path.exists(ruta):
        return ents, saltos, ajenos
    for ln in open(ruta):
        ln = ln.split("#")[0].strip()
        if not ln:
            continue
        p = ln.split()
        if p[0].lower() == "!skip":
            saltos[int(p[1], 0)] = int(p[2], 0)
        elif p[0].lower() == "!ajeno":
            ajenos.add(int(p[1], 0))
        else:
            ents.append(int(p[0], 0))
    return ents, saltos, ajenos


def lee_nocode(ruta):
    out = []
    if os.path.exists(ruta):
        for ln in open(ruta):
            ln = ln.split("#")[0].strip()
            if ln:
                a, b = ln.split()[:2]
                out.append((int(a, 0), int(b, 0)))
    return out


def destino(d, n):
    """(banco, direccion) de la funcion n del trampolin (A = bbbiiiii)."""
    b, i = n >> 5, n & 0x1F
    t = banco(d, b)
    a = 0x8000 + 2 * i
    return b, t[a - 0x8000] | t[a - 0x8000 + 1] << 8


def tabla(d, b, a, n=None):
    """Las palabras de una tabla de saltos de b en a. Sin n: hasta el primer destino (las tablas van delante de su
    codigo) o hasta una palabra fuera del banco."""
    t, org = banco(d, b), C.ORG[b]
    out, i = [], a
    while n is None or len(out) < n:
        if not org <= i < org + C.TAM - 1:
            break
        w = t[i - org] | t[i - org + 1] << 8
        if n is None and (not org <= w < org + C.TAM or (out and a < min(out) <= i)):
            break
        out.append(w)
        i += 2
    return out


def tablas(d, b, t):
    """Las tablas que se usan desde el codigo trazado de b: [(pc, banco de la tabla, tabla, destinos)].
    Las del despachador (`ld hl,tabla` + call/jp DESPACHA) y las de C.TABLAS (a mano, con su cuenta)."""
    out = []
    for pc in sorted(t.starts):
        if t.byte(pc) in (0xCD, 0xC3) and t.word(pc + 1) in C.DESPACHA and t.inside(pc - 3)                 and t.byte(pc - 3) == 0x21:
            a = t.word(pc - 2)
            bt = 7 if a < 0x8000 else b
            out.append((pc, bt, a, tabla(d, bt, a)))
    for bb, pc, a, n in C.TABLAS:
        if bb == b:
            bt = 7 if a < 0x8000 else b
            out.append((pc, bt, a, tabla(d, bt, a, n)))
    return out


def traza(d, b, extra, datos=()):
    org = C.ORG[b]
    ents, saltos, ajenos = lee_entradas(os.path.join(RAIZ, "src", "b%d.entries" % b))
    nocode = lee_nocode(os.path.join(RAIZ, "src", "b%d.nocode" % b)) + list(datos)
    t = Z.Tracer(banco(d, b), org, nocode=nocode, saltos=saltos, ajenos=ajenos)
    t.trace(ents + sorted(extra))
    return t


def llamadas(d, b, t):
    """Las llamadas al trampolin del codigo trazado de b: [(pc, n, (banco, destino))]."""
    out = []
    prev = None
    for pc in sorted(t.starts):
        op = t.byte(pc)
        if op in (0xCD, 0xC3) and prev is not None and t.byte(prev) == 0x3E and prev + 2 == pc:
            dst = t.word(pc + 1)
            if dst in C.TRAMPOLIN:
                n = t.byte(prev + 1)
                out.append((pc, n, destino(d, n)))
        if op in (0xCD, 0xC3) and t.word(pc + 1) in C.TRAMPOLIN_PILA and t.inside(pc - 3)                 and t.byte(pc - 3) == 0x3E and t.byte(pc - 1) == 0xF5:
            n = t.byte(pc - 2)
            out.append((pc, n, destino(d, n)))
        if op in (0xCD, 0xC3) and t.word(pc + 1) in C.TRAMPOLIN_FIJO:
            n = C.TRAMPOLIN_FIJO[t.word(pc + 1)]
            out.append((pc, n, destino(d, n)))
        prev = pc
    return out


def todo():
    d = rom()
    extra = {b: set() for b in range(C.N)}
    datos = {b: set() for b in range(C.N)}
    while True:
        ts = {b: traza(d, b, extra[b], datos[b]) for b in range(C.N)}
        nuevas = 0
        for b in range(C.N):
            for pc, bt, a, ds in tablas(d, b, ts[b]):
                z = (a, a + 2 * len(ds))
                if z not in datos[bt]:
                    datos[bt].add(z)
                    nuevas += 1
                for w in ds:
                    if w not in extra[bt]:
                        extra[bt].add(w)
                        nuevas += 1
            for pc, n, (bd, a) in llamadas(d, b, ts[b]):
                if C.ORG[bd] <= a < C.ORG[bd] + C.TAM and a not in extra[bd]:
                    extra[bd].add(a)
                    nuevas += 1
        if not nuevas:
            return d, ts, extra, datos


def main(argv):
    d, ts, extra, datos = todo()
    if len(argv) > 1 and argv[1] == "llamadas":
        for b in range(C.N):
            for pc, n, (bd, a) in llamadas(d, b, ts[b]):
                print("b%d:%04X  A=%02X -> b%d:%04X" % (b, pc, n, bd, a))
        return
    if len(argv) > 1 and argv[1] == "variables":
        # llamadas al trampolin SIN `ld a,n` delante: la funcion sale de una variable o de un calculo
        for b in range(C.N):
            t, prev = ts[b], None
            for pc in sorted(t.starts):
                if t.byte(pc) in (0xCD, 0xC3) and t.word(pc + 1) in C.TRAMPOLIN | C.BUSCA and not (
                        prev is not None and t.byte(prev) == 0x3E and prev + 2 == pc):
                    print("b%d:%04X  %s %04X" % (b, pc, "call" if t.byte(pc) == 0xCD else "jp", t.word(pc + 1)))
                prev = pc
        return
    if len(argv) > 1 and argv[1] == "tablas":
        for b in range(C.N):
            for pc, bt, a, ds in tablas(d, b, ts[b]):
                print("b%d:%04X  tabla b%d:%04X  %d: %s" % (b, pc, bt, a, len(ds), " ".join("%04X" % w for w in ds)))
        return
    for b in range(C.N):
        t = ts[b]
        pre = os.path.join(RAIZ, "work", "b%d" % b)
        with open(pre + ".auto.entries", "w") as f:
            for a in sorted(extra[b]):
                f.write("%#06x  # llamada por el trampolin o destino de tabla\n" % a)
        with open(pre + ".auto.nocode", "w") as f:
            for a, z in sorted(datos[b]):
                f.write("%#06x %#06x  # tabla de saltos\n" % (a, z))
        bl = t.blocks()
        Z.write_z80dasm_blocks(bl, pre + ".blocks")
        r = t.report()
        with open(pre + ".trace.json", "w") as f:
            json.dump(dict(report=r, entries=sorted(t.entries), blind=[[hex(a), k] for a, k in t.blind],
                           params=[[a, b2] for a, b2 in t.params], externos=[[a, b2] for a, b2 in t.externos],
                           blocks=[[k, a, b2] for k, a, b2 in bl]), f, indent=1)
        print("b%d org %#06x  codigo %5d (%5.1f %%)  ciegos %d  llamadas resueltas %d" % (
            b, C.ORG[b], r["code_bytes"], r["coverage"] * 100, r["blind_jumps"], len(extra[b])))


if __name__ == "__main__":
    main(sys.argv)
