# Por dentro

## Rehacer la ROM

El listado son 8 m&oacute;dulos, uno por banco de 16 KB (`src/golvellius_b0.asm` ... `b7`), y `make verify` los
reensambla con pasmo: los 8 dan sus 16384 bytes y, juntos, la ROM entera (sha256 `73bb01ca...`). `make test` y
`make sanity` comprueban adem&aacute;s que no queda ni un byte sin explicar (`tools/presupuesto.py`), el 40 % de
comentarios en cada banco y ninguna rutina floja. La ROM no se distribuye: hay que poner la propia como
`golvellius.rom`.

## El mapper y el trampol&iacute;n

Mapper ASCII de 16 KB: escribir en `0x6000` pone un banco en `0x4000` y en `0x7000` lo pone en `0x8000`. El
arranque (banco 0) pone el 7 en `0x4000` (la **&uacute;nica** escritura a `0x6000` del cartucho) y ah&iacute; se
queda; los bancos 0-6 se turnan en `0x8000`. Cada uno empieza con una tabla de funciones, y se les llama por el
**trampol&iacute;n** del banco 7 con A = `bbbiiiii`: banco A >> 5, funci&oacute;n A & 0x1F (`b7:472A`). As&iacute;
cada llamada entre bancos se resuelve leyendo la tabla del banco destino (`tools/bancos.py`).

## La interrupci&oacute;n sin `ei`

El gancho de la interrupci&oacute;n (`H.KEYI` &rarr; `b7:5258`) quita la vuelta a la BIOS y sale por su cuenta, sin
`ei`. El programa principal no tiene ning&uacute;n `ei`: las interrupciones las vuelven a abrir las rutinas de la
BIOS que acaban con `ei` (WRTVDP, SETWRT...) y el motor de sonido (`b1:8030`).

## Los objetos

28 fichas de 0x30 bytes en `0xD000`; el tipo (+0) elige su rutina en la tabla `b7:7F03` (109 tipos). Kelesis es el
objeto 0, la espada el 1. Los enemigos salen de una nube (tipo 3) y al morir dejan dinero y, a veces, vida.

## Los formatos

- **El mundo**: 144 pantallas RLE (`b2:9FA9`), casillas de 2 x 2 patrones (`b7:52DD`) - `tools/mapa.py`.
- **Las cuevas**: filas de una palabra (`b5:881F`) - `tools/cuevas.py`.
- **Los textos**: kana con su fuente (`b6:BCC2`) - `tools/textos.py`.
- **La m&uacute;sica**: partituras del banco 1 con 29 &oacute;rdenes - `tools/musica.py`.
- **Las pantallas**: 6 bytes cada una en `b4:8C68` (clase de entrada, casilla, condici&oacute;n, texto, dos clases
  de enemigo).

## Las herramientas

`tools/golv_run.py` ejecuta el cartucho (Z80, el mapper, el VDP, la BIOS en Python con sus `ei`) y es la base de
los GIF (`tools/gif_juego.py`), de la m&uacute;sica y de los cotejos de los mapas (`tools/coteja_mapas.py`); la
m&uacute;sica se coteja con openMSX (`tools/lanza_psg.ps1`, `tools/coteja_psg.py`). El listado se anota con
`tools/anota.py` (lo que ya est&aacute; identificado) y `src/bN.notes` (lo escrito a mano).
