"""Lo que la maquinaria (tools/bancos.py) necesita saber de ESTE cartucho. Todo medido en los bytes de la ROM.

Golvellius (Compile, 1987), MSX1, MegaROM de 128 KB, mapper ASCII de 16 KB: 0x6000 -> ventana 0x4000-0x7FFF,
0x7000 -> ventana 0x8000-0xBFFF.
  - Arranque (b0, INIT 0x400B, corriendo en 0x4000): pone el 0 en 0x8000 (b0:4024), salta a su copia en 0x802A,
    pone el 7 en 0x4000 (b0:402C, la UNICA escritura a 0x6000 del cartucho) y entra por la INIT del banco 7 (0x40B8).
  - Desde ahi el banco 7 esta fijo en 0x4000 y la ventana de 0x8000 lleva el banco 0-6 apuntado en 0xE041.
  - Trampolin (b7): 0x472A pone el banco A >> 5 y deja en HL la palabra A & 0x1F de la tabla de 0x8000;
    0x4741 = 0x472A + jp (hl); 0x4745 guarda el banco, llama y lo devuelve; 0x4758 es 0x4745 con A = 0x23 fijo
    (el argumento va en A'). Vectores del banco 7: 0x4046 -> 0x4745, 0x4049 -> 0x4741, 0x404C -> 0x4758.
"""
TAM = 0x4000
N = 8
ORG = {b: 0x8000 for b in range(7)}
ORG[7] = 0x4000

# destinos de call/jp que toman la funcion de A (con `ld a,n` justo delante)
TRAMPOLIN = {0x4741, 0x4745, 0x4046, 0x4049}
# 0x472A solo pone el banco y deja la palabra en HL: puede ser un puntero a DATOS; no siembra codigo
BUSCA = {0x472A}
# los que llevan la funcion fija
TRAMPOLIN_FIJO = {0x4758: 0x23, 0x404C: 0x23}

# El despachador (b7:43BE, vector 0x401F): HL = tabla de palabras, A = indice; `jp (hl)` al destino.
DESPACHA = {0x43BE, 0x401F}

# Tablas de saltos que no van por el despachador: (banco del codigo, pc del salto, tabla, entradas).
TABLAS = [
    # b7:5363-537B: los 28 objetos de 0xD000 (0x30 bytes cada uno); el tipo (ix+0, 0 = libre) elige la rutina en
    # la tabla de b7:7F03 (palabra 0 sin uso: el tipo 0 se salta). Acaba en el relleno 0xFF de 0x7FCD.
    (7, 0x537B, 0x7F03, None),
    # b1:B1E8-B1F5: HL = 0xB1F6 + A, la palabra en HL-1: tabla en 0xB1F6 con A = 2k+1 (A sale de una orden impar)
    (1, 0xB1F5, 0xB1F6, None),
    # b1:8136-8141: orden 0x80-0xAF del guion (DE): b1:85A3 lee la palabra (A*2 & 0xFF) de la tabla de BC = 0x8142
    (1, 0x8141, 0x8142, None),
    # b4:A0BF-A0CF: tabla de 0xA124 por (0xE015) - 1
    (4, 0xA0CF, 0xA124, None),
    # b4:9D87-9D96: tabla de 0x9FD7 por (0xE001)
    (4, 0x9D96, 0x9FD7, None),
    # b4:9BE1-9BEE: tabla de 0x9BEF por A & 0xFE (el bit 0 va a (ix+1B))
    (4, 0x9BEE, 0x9BEF, None),
    # b6:815F-8171: tabla de 0x8144 por (0xE074) - 1; vuelve a 0x8172 (empujado)
    (6, 0x8171, 0x8144, None),
    # b4:9DB5-9DC6: A = 7 fijo -> (0xE015) = 7 y la palabra 6 de la tabla de 0x9FE9
    (4, 0x9DC6, 0x9FE9 + 6, 1),
]

# Saltos indirectos que no llevan a ningun sitio nuevo, con su porque.
CIEGOS_SIN_DESTINO = {
    (0, 0x8032): "el arranque salta a la INIT del banco 7, (0x4002) = 0x40B8, ya sembrada en b7",
    (1, 0x855A): "b1:854C: registro de la tabla de 0x8854 con primer byte 0 -> codigo en +1; los 66 registros "
                 "empiezan por un byte distinto de 0: no salta nunca",
    (7, 0x4744): "trampolin (0x4741): sus destinos son las llamadas resueltas",
    (7, 0x4767): "trampolin de funcion fija 0x23 (0x4758)",
    (7, 0x43C8): "el despachador (0x43BE): sus tablas las lee bancos.tablas() de cada `ld hl,tabla / call 0x401F`",
}

# `ld a,n / push af / jp 0x401C`: b7:5098 (vector 0x401C) prepara la pantalla y acaba con `pop af / jp 0x4741`,
# asi que la funcion es la n empujada (b7:5197-519A).
TRAMPOLIN_PILA = {0x401C, 0x5098}
