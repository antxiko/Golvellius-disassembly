# Curiosidades

## Una invencibilidad que nadie enciende

La herida (`b4:A1EC`) mira dos bytes que **nadie escribe** por su nombre: con `0xE06D` distinto de 0 no se resta
nada (invencible) y con `0xE0AB` distinto de 0 el da&ntilde;o no se divide entre dos. El arranque los pone a 0
(`b4:B7A7`, toda la RAM) y en una partida vigilada solo escribe ah&iacute; ese borrado. As&iacute; que el
da&ntilde;o siempre va a la mitad y la invencibilidad no se activa nunca. **Suposici&oacute;n**: son restos de
pruebas.

## C&oacute;digo sin uso

Rutinas a las que no apunta nadie en los 128 KB (barrido de `call`, `jp` y `ld` con su direcci&oacute;n),
sembradas y comentadas en el listado: un rellenado de la VRAM y un n&uacute;mero al azar (`b7:4401`, `b7:4411`), dos
versiones antiguas de la rutina que pinta textos (`b7:4452`, `b7:4475`), una copia de 16 bytes a la ficha de un
objeto (`b7:5433`), dos rutinas de la lista de sprites (`b7:5612`, `b7:5784`), un trozo de rutina de enemigo
(`b7:7204`) y un **descompresor RLE a la VRAM** entero en el banco 3 (`b3:805C`).

## PACGL

Entre dos rutinas del banco 4 (`b4:B7CD`) hay cinco letras, **PACGL**, que nadie lee. **Suposici&oacute;n**: una
firma; PAC FUJISHIMA firma el t&iacute;tulo y los cr&eacute;ditos.

## La m&uacute;sica del mundo depende de la espada

No hay una m&uacute;sica por zona: la del mundo la elige **la espada** (`b7:41A3`): sin espada la 0x02, con la
segunda la 0x1F y con la tercera la 0x20.

## La contrase&ntilde;a

20 letras de un alfabeto de 32 (`PBZFNA3C4TGRDOWM2SJI8KLV7Q5UYH6E`, `b1:B063`), 5 bits cada una: las bolsas, los
aumentos de vida, la espada, el escudo, el colgante, los objetos, los cristales, el dinero, los jefes vencidos (los
7 primeros: GOLVELLIUS no se guarda) y las hierbas, m&aacute;s **4 bits al azar**, as&iacute; que la misma partida
da contrase&ntilde;as distintas. Lleva dos sumas y va cifrada con un XOR encadenado (`b1:AF14` la hace,
`b1:B336` la comprueba). No hay contrase&ntilde;as especiales.

## Los cr&eacute;ditos

ORIGINAL STORY, GAME DESIGN, PROGRAM y GRAPHIC DESIGN: PAC FUJISHIMA. MUSIC PROGRAM y SOUND EFFECT: JEMINI HIRONO.
MUSIC COMPOSE: MIYAMO y TAKE SHANT. SPECIAL THANKS TO: KUMIKO SHARP, BAK OGMA, PFU SHUUI, GONGY EDGE, JADDIER, HOMME
OKAZAKI, YORIKI AND YOU. PRODUCE: MOO NIITANI. PRESENTED BY COMPILE (`b6:820D`).
