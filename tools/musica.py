#!/usr/bin/env python3
"""Los sonidos de Golvellius tocados por su propio motor (banco 1), ejecutado en tools/golv_run.py.

El motor (leido en el listado):
  b1:8548  (funcion 3, por b7:4758) pide el sonido A: su cabecera en la tabla b1:8854 (66 sonidos, 0x00-0x41):
           cuantos canales y, por cada uno, su numero y 9 bytes para la ficha del canal (0xE350 + n * 0x26)
  b1:801B  (funcion 1, en la interrupcion) un cuadro: avanza los canales y escribe los registros 0-10 del PSG
           desde su copia de 0xE343 (b1:80E1)
  b1:851C  (funcion 2) calla todo
Asi que aqui: el juego arranca hasta el titulo (la BIOS y la RAM como las deja), se calla, se pide el sonido y se
llama a b1:801B una vez por cuadro guardando las escrituras al PSG.

DONDE SE REPITE: el estado de los 6 canales (0xE350-0xE433) y de los registros se resume cada cuadro; el primer
estado que vuelve a salir marca la vuelta (la musica se repite desde ahi igual, byte a byte). Si todos los canales
se paran (+0 = 0), el sonido ha acabado: es un efecto o una pieza que no se repite.

Uso:  musica.py mide [desde hasta]          duracion y vuelta de cada sonido (work/sonidos.json)
      musica.py mp3 <n> <fichero>           el MP3 del sonido n (una vuelta mas con fundido si se repite)
"""
import hashlib
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)

CANALES = (0xE350, 6 * 0x26)
MAXIMO = 60 * 240               # 4 minutos como mucho


def maquina():
    import golv_run as G
    g = G.Golv()
    g.arranca()
    g.cuadros(150)               # al titulo: la RAM y el PSG como los deja el juego
    return g


SALTO = 0x817C                  # la orden 0x80 del motor: salta atras (la vuelta de un canal)


def corre_vigilado(g, pc, saltos):
    """g.corre(pc) apuntando en `saltos` el IX (el canal) de cada vez que se ejecuta la orden de salto."""
    g.sp = (g.sp - 2) & 0xFFFF
    g._escribir16(g.sp, 0xFFFE)
    g.pc = pc
    while g.pc != 0xFFFE:
        if g.pc < 0x4000:
            g.bios(g.pc)
            g.pc = g._pop()
            continue
        if g.pc == SALTO:
            saltos.add(g.ix)
        g._una()


def toca(g, n, maximo=MAXIMO, extra=60 * 8, corta=True, limpia=False):
    """[(reg, valor) por cuadro], cuadro donde empieza la vuelta (o None), y si se ha parado.
    La vuelta: el estado que se repite; o, si no llega, el cuadro en que TODOS los canales del sonido han saltado
    atras al menos una vez (se devuelven `extra` cuadros mas, para el fundido)."""
    saltos = set()

    def llama(pc, a=0):
        g._escribir(0x7000, 1)
        g.a = a
        corre_vigilado(g, pc, saltos)
    llama(0x851C)                # calla todo
    if limpia:                   # la copia de los registros a cero, como al arrancar (el cotejo con openMSX)
        for a in range(0xE343, 0xE34E):
            g.mem[a] = 0
    g.psg_escrito = []
    llama(0x8548, n)             # pide el sonido n
    activos = {CANALES[0] + c * 0x26 for c in range(6) if g.mem[CANALES[0] + c * 0x26]}
    cuadros, vistos = [], {}
    vuelta = None
    todos = None
    for k in range(maximo):
        g.psg_escrito = []
        llama(0x801B)
        cuadros.append(list(g.psg_escrito))
        a, l = CANALES
        estado = bytes(g.mem[a:a + l]) + bytes(g.mem[0xE342:0xE34E])
        if not any(g.mem[a + c * 0x26] for c in range(6)) and corta:
            return cuadros, None, True
        if not corta:
            continue
        h = hashlib.md5(estado).digest()
        if h in vistos:
            vuelta = vistos[h]
            return cuadros[:k], vuelta, False
        vistos[h] = k
        if todos is None and activos <= saltos:
            todos = k
        if todos is not None and k >= todos + extra:
            return cuadros, -todos, False
    return cuadros, None, False


def mide(desde=0, hasta=0x41):
    g = maquina()
    out = {}
    for n in range(desde, hasta + 1):
        cuadros, vuelta, parado = toca(g, n)
        mudo = not any(v & 0x1F for escr in cuadros for r, v in escr if 8 <= r <= 10)
        out["%02X" % n] = dict(cuadros=len(cuadros), vuelta=vuelta, parado=parado, mudo=mudo)
        print("%02X  %5d cuadros (%6.1f s)  %s%s" % (n, len(cuadros), len(cuadros) / 60.0,
              ("vuelta en %d" % vuelta if vuelta >= 0 else "todos los canales saltan en %d" % -vuelta)
              if vuelta is not None else ("acaba" if parado else "sin vuelta"),
              "  MUDO" if mudo else ""))
    json.dump(out, open(os.path.join(RAIZ, "work", "sonidos.json"), "w"), indent=1)
    return out


def mp3(n, ruta):
    import motor_musica as M
    g = maquina()
    cuadros, vuelta, parado = toca(g, n)
    if vuelta is not None and vuelta < 0:
        total, fundido = cuadros, 60 * 8          # ya trae 8 s de mas: se funden
    else:
        total, fundido = M.desarrolla(cuadros, vuelta)
    muestras = M.sintetiza(total, psg0={7: 0xBF})
    M.a_mp3(muestras, ruta, fundido)
    print(ruta, len(total), "cuadros")


if __name__ == "__main__":
    if sys.argv[1] == "mide":
        mide(*(int(x, 16) for x in sys.argv[2:4]))
    elif sys.argv[1] == "mp3":
        mp3(int(sys.argv[2], 16), sys.argv[3])
