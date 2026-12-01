# Los enemigos

Cada GIF es el juego **corriendo** (`tools/gif_juego.py`) en una pantalla donde sale ese enemigo, llegando a ella como el juego cambia de pantalla (`b7:4B30`): los enemigos salen de sus nubes (`b7:4AB8`) y Kelesis se queda quieto dando alg&uacute;n espadazo. Las cifras salen del c&oacute;digo de cada uno (`ld bc / ld de / call b7:595C`, `tools/enemigos.py`): la **vida** son los golpes (cada golpe quita la fuerza de la espada + 1), el **da&ntilde;o** lo que te quita (a la mitad, y menos con los colgantes: `b4:A1EC`) y el **dinero** lo que deja, en decenas como el marcador.

| GIF | Tipo | Pantalla | Vida | Da&ntilde;o | Dinero |
|---|---|---|---|---|---|
| ![0x04](../imagenes/enemigo_04.gif) | 0x04 | 0x04 | 1 | 3 | 10 |
| ![0x06](../imagenes/enemigo_06.gif) | 0x06 | 0x10 | 50 | 99 | 500 |
| ![0x07](../imagenes/enemigo_07.gif) | 0x07 | 0x1F | 1 | 2 | 30 |
| ![0x08](../imagenes/enemigo_08.gif) | 0x08 | 0x0A | 2 | 4 | 20 |
| ![0x09](../imagenes/enemigo_09.gif) | 0x09 | 0x05 | 1 | 4 | 20 |
| ![0x0A](../imagenes/enemigo_0A.gif) | 0x0A | 0x4F | 4 | 7 | 50 |
| ![0x0B](../imagenes/enemigo_0B.gif) | 0x0B | 0x3A | 7 | 5 | 50 |
| ![0x0D](../imagenes/enemigo_0D.gif) | 0x0D | 0x1C | 2 | 10 | 40 |
| ![0x0E](../imagenes/enemigo_0E.gif) | 0x0E | 0x13 | 3 | 10 | 60 |
| ![0x0F](../imagenes/enemigo_0F.gif) | 0x0F | 0x40 | 3 | 15 | 70 |
| ![0x10](../imagenes/enemigo_10.gif) | 0x10 | 0x02 | 1 | 5 | 50 |
| ![0x11](../imagenes/enemigo_11.gif) | 0x11 | 0x84 | 20 | 40 | 400 |
| ![0x12](../imagenes/enemigo_12.gif) | 0x12 | 0x34 | 1 | 8 | 30 |
| ![0x13](../imagenes/enemigo_13.gif) | 0x13 | 0x28 | 2 | 9 | 50 |

El tipo 0x0C no es la clase de ninguna pantalla: sale de las variantes 0x4B-0x60.

## Los ocho jefes

Cada jefe es un bloque grande de casillas del fondo que se mueve (`b5` funciones 4-6), con su vida y su da&ntilde;o puestos a mano en su rutina (`b5:B7D7`...). Los GIF son su sala como la prepara el juego al acabar su cueva (`b7:4827`). Al vencerlo, su bit de `0xE01E` abre pasos del mundo y condiciones de entradas, la vida y el dinero se llenan (`b7:5CC7`), y GOLVELLIUS, el &uacute;ltimo, no mira si ya estaba vencido.

| GIF | Jefe | Cueva | Vida | Da&ntilde;o | M&uacute;sica |
|---|---|---|---|---|---|
| ![DESVA](../imagenes/jefe_0.gif) | DESVA | 0 | 16 | 14 | 0x03 |
| ![CYPA](../imagenes/jefe_1.gif) | CYPA | 5 | 21 | 12 | 0x13 |
| ![TALBUR](../imagenes/jefe_2.gif) | TALBUR | 1 | 25 | 20 | 0x12 |
| ![FOTHBUS](../imagenes/jefe_3.gif) | FOTHBUS | 6 | 33 | 35 | 0x15 |
| ![WALSO](../imagenes/jefe_4.gif) | WALSO | 2 | 50 | 50 | 0x16 |
| ![JESPA](../imagenes/jefe_5.gif) | JESPA | 7 | 68 | 23 | 0x19 |
| ![HAIDEE](../imagenes/jefe_6.gif) | HAIDEE | 3 | 90 | 63 | 0x18 |
| ![GOLVELLIUS](../imagenes/jefe_7.gif) | GOLVELLIUS | 8 | 138 | 113 | 0x0D |
