#!/usr/bin/env python3
"""Anota lo que ya esta identificado, en todas las instrucciones donde aparece:

- RUTINAS: cada `call`/`jp` a una rutina con nombre (directiva L de las notas) lleva su nombre y la primera
  frase de lo que hace.
- TRAMPOLIN: `ld a,n` + call/jp al trampolin -> "bB funcion F (nombre)"; `ld a,n` + `call 0x4758` -> "sonido n".
- FICHA: cada `(ix+n)` / `(iy+n)` con el nombre del campo de la ficha de objeto (FICHA, abajo).
- RAM: cada direccion de VARIABLES que aparece como operando.

Lo escribe en una seccion delimitada al final de src/bN.notes, que reescribe entera cada vez; donde ya hay un
comentario escrito a mano (una C fuera de la seccion) no pone nada. Las entradas de las tablas salen de leer el
codigo que las usa (la direccion que lo dice va al lado).

Uso:  anota.py           cuenta los que pondria en cada banco
      anota.py --escribe  y los escribe
"""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import bancos as B  # noqa: E402
import cartucho as C  # noqa: E402
import ver  # noqa: E402

INI = "# --- AUTO (tools/anota.py): no tocar a mano, se reescribe ---"

# La ficha de un objeto (0x30 bytes en 0xD000 + n*0x30). Leido en b7:430A (la limpieza), b7:539A-5432 (el
# movimiento y la animacion), b7:5445-5498 (la aceleracion), b7:595C (pon_vida), b7:5A11-5AA6 (los choques),
# b7:58D1/5919 (los golpes) y b7:573B (quitar).
FICHA = {
    0x00: "tipo", 0x01: "Y", 0x02: "X", 0x03: "patron del sprite", 0x04: "color del sprite",
    0x05: "fraccion de la Y", 0x06: "fraccion de la X", 0x07: "estado (bit 7: ya preparado)",
    0x08: "movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)",
    0x09: "pasos de aceleracion por cuadro", 0x0A: "velocidad Y (alta)", 0x0B: "velocidad Y (baja)",
    0x0C: "velocidad X (alta)", 0x0D: "velocidad X (baja)", 0x0E: "cuenta de la animacion",
    0x0F: "cuadros por paso de animacion", 0x10: "paso de la animacion", 0x11: "fin de la animacion",
    0x12: "tabla de animacion (baja)", 0x13: "tabla de animacion (alta)", 0x14: "destino Y", 0x15: "destino X",
    0x16: "aceleracion Y", 0x17: "aceleracion X", 0x18: "dano recibido", 0x19: "sprites que gasta",
    0x1A: "cuadros sin poder ser herido / tipo que sale", 0x20: "vida", 0x21: "dano que hace",
    0x22: "cuadros aturdido", 0x23: "dinero que deja", 0x29: "forma de choque",
    0x2A: "caja: Y desde", 0x2B: "caja: Y hasta", 0x2C: "caja: X desde", 0x2D: "caja: X hasta",
}

# RAM: cada una con la rutina donde se ve que es.
VARIABLES = {
    0xE000: "mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)",
    0xE001: "direccion 1-9 (4 quieto; b7:43B8)",
    0xE002: "cuadros de la interrupcion (b7:525D)",
    0xE006: "semilla del azar (b7:4419)", 0xE007: "semilla del azar (b7:4419)",
    0xE009: "lista de sprites que se llena (b7:5384)", 0xE00B: "bytes de sprites a volcar (b7:527E)",
    0xE00C: "pagina de la lista de sprites a volcar (b7:527E)", 0xE00D: "cuadro par/impar del parpadeo (b7:5288)",
    0xE00E: "pantalla de ahora en RAM (b7:4C8B)", 0xE010: "pantalla nueva en RAM (b7:4BA9)",
    0xE012: "direccion del cambio de pantalla (b7:4B85)", 0xE013: "pasos del cambio de pantalla (b7:4B89)",
    0xE017: "columna de la pantalla en el mundo (b7:4CBC)", 0xE018: "fila de la pantalla en el mundo (b7:4CBC)",
    0xE019: "repeticiones pendientes del RLE (b7:4D74)", 0xE01A: "casilla que se repite (b7:4D8E)",
    0xE01B: "sprites en uso (b7:575B)", 0xE01D: "objetos (bits; b7:4E90)", 0xE01E: "jefes vencidos (b7:593D)",
    0xE01F: "escudo (b7:5868)", 0xE020: "espada: fuerza - 1 (b7:58D5)", 0xE021: "objeto 0xE021 (b7:4E85)",
    0xE022: "vida maxima (b7:4F5B)", 0xE03D: "vida (b7:4F65)", 0xE03F: "hueco de ITEM (b7:4EEB)",
    0xE041: "banco en 0x8000 (b7:4730)", 0xE047: "enemigos en pantalla (b7:4A46)",
    0xE049: "enemigos vencidos (b7:5C25)", 0xE04E: "tope de dinero (b7:5034)", 0xE050: "dinero (b7:503E)",
    0xE05A: "grupo de graficos (b7:499F)", 0xE05F: "cristales (b7:5075)",
    0xE061: "vida: los bits de los aumentos (b7:4F42)", 0xE063: "bolsas de dinero: bits (b7:501B)",
    0xE06B: "jefe de la sala (b7:4834)", 0xE06C: "Kelesis ha muerto (b7:41D2)",
    0xE075: "el disparo se ha soltado (b7:451A)", 0xE078: "opcion del menu 1 (b7:451F)",
    0xE079: "opcion del menu 2 (b7:45A0)", 0xE0A4: "objetos 0x0C que se tienen (b7:4EB4)",
    0xD000: "Kelesis (objeto 0)", 0xD001: "Y de Kelesis", 0xD002: "X de Kelesis", 0xD030: "la espada (objeto 1)",
}

# Secuencias que se repiten igual por todo el cartucho y siempre hacen lo mismo: [(regex, comentario o None)].
# Se comentan donde aparecen seguidas (sin etiquetas en medio) si la linea no tiene comentario.
MODISMOS = [
    [(r"ex \(sp\),hl", "espera para el VDP"), (r"ex \(sp\),hl", None)],
    [(r"in a,\(c\)", "el patron de la VRAM"), (r"add a,080h", "0x80-0x83 son pared..."), (r"cp 004h", "...pared?")],
    [(r"ld a,\(00006h\)", "el puerto de lectura del VDP (0x98)"), (r"ld c,a", "en C")],
    [(r"ld a,\(00007h\)", "el puerto de escritura del VDP (0x98)"), (r"ld c,a", "en C")],
    [(r"ld a,\(hl\)", "HL = la palabra de (HL)"), (r"inc hl", None), (r"ld h,\(hl\)", None), (r"ld l,a", None)],
    [(r"ld e,\(hl\)", "DE = la palabra de (HL)"), (r"inc hl", None), (r"ld d,\(hl\)", None)],
    [(r"ld e,a", "DE = A"), (r"ld d,000h", None)],
    [(r"ld l,a", "HL = A"), (r"ld h,000h", None)],
    [(r"rrca", "los 4 bits altos abajo (/ 16)"), (r"rrca", None), (r"rrca", None), (r"rrca", None)],
    [(r"rlca", "los 4 bits bajos arriba (* 16)"), (r"rlca", None), (r"rlca", None), (r"rlca", None)],
    [(r"add a,a", "* 16"), (r"add a,a", None), (r"add a,a", None), (r"add a,a", None)],
    [(r"add a,a", "* 4"), (r"add a,a", None)],
    [(r"srl ([a-l])", "/ 8"), (r"srl ", None), (r"srl ", None)],
    [(r"add hl,hl", "* 4"), (r"add hl,hl", None)],
    [(r"push ix", "HL = IX"), (r"pop hl", None)],
    [(r"push ix", "DE = IX"), (r"pop de", None)],
    [(r"push hl", "IY = HL"), (r"pop iy", None)],
    [(r"ld \(hl\),a", "al sprite"), (r"inc hl", None)],
    [(r"ld \(hl\),c", "al sprite: la Y"), (r"inc hl", None)],
    [(r"ld \(hl\),b", "al sprite: la X"), (r"inc hl", None)],
    [(r"ld \(hl\),00([0-9a-f])h", "al sprite: el color"), (r"inc hl", None)],
    [(r"ld a,\(de\)", "el patron"), (r"inc de", None)],
    [(r"or a", "sin acarreo"), (r"sbc hl,de", "HL - DE")],
    [(r"ld a,h", "HL = 0?"), (r"or l", None)],
    [(r"ld a,d", "DE = 0?"), (r"or e", None)],
    [(r"ld a,b", "BC = 0?"), (r"or c", None)],
    [(r"scf", "acarreo: si"), (r"ret", None)],
]

# El canal de sonido del banco 1 (0x26 bytes en 0xE350 + n * 0x26; el 6, 0xE40E, es el de los efectos de pausa).
# Leido en b1:8057-80D5 (el cuadro), b1:8122-82BD (las ordenes), b1:82C3-836B (la nota), b1:8388-848B (envolvente,
# vibrato y portamento) y b1:84B7-8511 (lo que se escribe en los registros del PSG).
CANAL = {
    0x00: "banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)", 0x01: "volumen",
    0x02: "envolvente (tabla b1:873B)", 0x03: "vibrato (tabla b1:86EE)", 0x04: "transporte (semitonos)",
    0x05: "divisor del tempo", 0x06: "voz del PSG (0-2)", 0x07: "puntero de lectura (bajo)",
    0x08: "puntero de lectura (alto)", 0x09: "banderas de efectos", 0x0A: "cuenta de la nota",
    0x0B: "duracion de la nota", 0x0C: "la nota de antes", 0x0D: "cuenta del tempo", 0x0E: "duracion por defecto",
    0x0F: "volumen que sale", 0x10: "indice de la tabla de 0x820B", 0x12: "tempo fraccionario (paso)",
    0x13: "tempo fraccionario (acumulado)", 0x14: "periodo destino (bajo)", 0x15: "periodo destino (alto)",
    0x16: "periodo (bajo)", 0x17: "periodo (alto)", 0x18: "barrido (paso)", 0x19: "barrido (acumulado)",
    0x1A: "barrido (tope)", 0x1B: "desplazamiento del barrido", 0x1C: "numero de sonido",
    0x1D: "barrido del ruido", 0x1E: "periodo del ruido", 0x1F: "velocidad del portamento",
    0x20: "paso de la envolvente", 0x21: "paso del vibrato", 0x22: "tabla de percusion (bajo)",
    0x23: "tabla de percusion (alto)",
}

# los bancos donde IX no es una ficha de objeto: el 1 es el motor de sonido (IX = un canal de 0x26 bytes)
SIN_FICHA = {1}

RE_IX = re.compile(r"\((i[xy])\+0?([0-9a-f]+)h\)")
RE_LDA = re.compile(r"^ld a,0?([0-9a-f]{1,2})h$")
RE_DIR = re.compile(r"\b0?([0-9a-f]{4})h\b")


def notas(b):
    ruta = os.path.join(RAIZ, "src", "b%d.notes" % b)
    lineas = open(ruta, encoding="utf-8").read().splitlines() if os.path.exists(ruta) else []
    if INI in lineas:
        lineas = lineas[:lineas.index(INI)]
    return ruta, lineas


def nombres():
    """{(banco, dir): (nombre, primera frase)} de todas las L a mano."""
    out = {}
    for b in range(C.N):
        for ln in notas(b)[1]:
            p = ln.split(None, 3)
            if len(p) >= 3 and p[0] == "L":
                desc = p[3] if len(p) > 3 else ""
                out[(b, int(p[1], 0))] = (p[2], re.split(r"[:;(]", desc)[0].strip()[:70])
    return out


def vectores(d):
    """{vector: destino} de los jp de b7:4010-40B7."""
    m = B.banco(d, 7)
    return {0x4010 + 3 * i: m[0x11 + 3 * i] | m[0x12 + 3 * i] << 8 for i in range(56)}


def modismos(b, hechos, out):
    lin = [x for x in ver.lineas(b)]
    i = 0
    while i < len(lin):
        for pat in MODISMOS:
            if i + len(pat) > len(lin):
                continue
            ok = True
            grupos = {}
            for k, (rx, _) in enumerate(pat):
                ad, ins, _c = lin[i + k]
                if ad is None:
                    ok = False
                    break
                rx2 = rx
                for g, v in grupos.items():
                    rx2 = rx2.replace("\\" + str(g), re.escape(v))
                m = re.fullmatch(rx2, ins)
                if not m:
                    ok = False
                    break
                if m.groups():
                    grupos[1] = m.group(1)
            if ok:
                for k, (_, com) in enumerate(pat):
                    ad = lin[i + k][0]
                    if com and ad not in hechos and ad not in out:
                        out[ad] = com
                i += len(pat) - 1
                break
        i += 1


def propuestas(b, nom, d):
    por_nombre = {(bb, n): a for (bb, a), (n, _) in nom.items()}
    vec = vectores(d)
    ruta, lineas = notas(b)
    hechos = set()
    for ln in lineas:
        p = ln.split(None, 2)
        if len(p) >= 2 and p[0] == "C":
            hechos.add(int(p[1], 0))
    out = {}
    prev = None
    for ad, ins, c in ver.lineas(b):
        if ad is None:
            continue
        if ad in hechos:
            prev = (ad, ins)
            continue
        txt = None
        mm = re.match(r"(call|jp)\s+(?:(?:n?z|n?c|p[oe]?|m),)?(\w+)$", ins)
        dst = None
        if mm:
            t = mm.group(2)
            if re.match(r"^L_[0-9A-F]{4}$", t):
                dst = int(t[2:], 16)
            elif re.match(r"^0?[0-9a-f]{4}h$", t):
                dst = int(t.rstrip("h"), 16)
            else:
                dst = por_nombre.get((b, t), por_nombre.get((7, t)))
        if dst is not None:
            lda = RE_LDA.match(prev[1]) if prev else None
            if dst in C.TRAMPOLIN | C.BUSCA and lda:
                n = int(lda.group(1), 16)
                bd, a = B.destino(d, n)
                nm = nom.get((bd, a))
                txt = "b%d funcion 0x%02X%s" % (bd, n & 0x1F, (": " + nm[0]) if nm else "")
                if dst in C.BUSCA:
                    txt += " (HL = su puntero)"
            elif dst in (0x4758, 0x404C) and lda:
                txt = "sonido 0x%02X" % int(lda.group(1), 16)
            else:
                if dst in vec:
                    dst = vec[dst]
                bd = 7 if dst < 0x8000 else b
                nm = nom.get((bd, dst))
                if nm:
                    txt = nm[0] + (": " + nm[1] if nm[1] else "")
        if txt is None and b in SIN_FICHA:
            m = RE_IX.search(ins)
            if m and m.group(1) == "ix" and int(m.group(2), 16) in CANAL:
                txt = "canal +0x%02X %s" % (int(m.group(2), 16), CANAL[int(m.group(2), 16)])
        if txt is None and b not in SIN_FICHA:
            m = RE_IX.search(ins)
            if m and m.group(1) == "ix" and int(m.group(2), 16) in FICHA:
                txt = "+0x%02X %s" % (int(m.group(2), 16), FICHA[int(m.group(2), 16)])
            elif m and m.group(1) == "iy" and int(m.group(2), 16) in FICHA:
                txt = "IY +0x%02X %s" % (int(m.group(2), 16), FICHA[int(m.group(2), 16)])
        if txt is None:
            for m in RE_DIR.finditer(ins):
                v = int(m.group(1), 16)
                if v in VARIABLES:
                    txt = "0x%04X %s" % (v, VARIABLES[v])
                    break
        if txt:
            out[ad] = txt
        prev = (ad, ins)
    modismos(b, hechos, out)
    return ruta, lineas, out


def main(argv):
    d = B.rom()
    nom = nombres()
    for b in range(C.N):
        ruta, lineas, out = propuestas(b, nom, d)
        print("b%d: %d comentarios automaticos" % (b, len(out)))
        if "--escribe" in argv:
            with open(ruta, "w", encoding="utf-8", newline="\n") as f:
                f.write("\n".join(lineas + [INI] + ["C %#06x %s" % (a, t) for a, t in sorted(out.items())]) + "\n")


if __name__ == "__main__":
    main(sys.argv)
