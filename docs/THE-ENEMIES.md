# The enemies

Each GIF is the game **running** (`tools/gif_juego.py`) on a screen where that enemy appears, reached the way the game changes screens (`b7:4B30`): the enemies come out of their clouds (`b7:4AB8`) and Kelesis stands still swinging the sword now and then. The figures come from each one's code (`ld bc / ld de / call b7:595C`, `tools/enemigos.py`): **life** is hits (each hit takes the sword's strength + 1), **damage** what it takes from you (halved, and less with the pendants: `b4:A1EC`) and **money** what it drops, in tens like the panel.

| GIF | Type | Screen | Life | Damage | Money |
|---|---|---|---|---|---|
| ![0x04](imagenes/enemigo_04.gif) | 0x04 | 0x04 | 1 | 3 | 10 |
| ![0x06](imagenes/enemigo_06.gif) | 0x06 | 0x10 | 50 | 99 | 500 |
| ![0x07](imagenes/enemigo_07.gif) | 0x07 | 0x1F | 1 | 2 | 30 |
| ![0x08](imagenes/enemigo_08.gif) | 0x08 | 0x0A | 2 | 4 | 20 |
| ![0x09](imagenes/enemigo_09.gif) | 0x09 | 0x05 | 1 | 4 | 20 |
| ![0x0A](imagenes/enemigo_0A.gif) | 0x0A | 0x4F | 4 | 7 | 50 |
| ![0x0B](imagenes/enemigo_0B.gif) | 0x0B | 0x3A | 7 | 5 | 50 |
| ![0x0D](imagenes/enemigo_0D.gif) | 0x0D | 0x1C | 2 | 10 | 40 |
| ![0x0E](imagenes/enemigo_0E.gif) | 0x0E | 0x13 | 3 | 10 | 60 |
| ![0x0F](imagenes/enemigo_0F.gif) | 0x0F | 0x40 | 3 | 15 | 70 |
| ![0x10](imagenes/enemigo_10.gif) | 0x10 | 0x02 | 1 | 5 | 50 |
| ![0x11](imagenes/enemigo_11.gif) | 0x11 | 0x84 | 20 | 40 | 400 |
| ![0x12](imagenes/enemigo_12.gif) | 0x12 | 0x34 | 1 | 8 | 30 |
| ![0x13](imagenes/enemigo_13.gif) | 0x13 | 0x28 | 2 | 9 | 50 |

Type 0x0C is not the class of any screen: it comes out of the variants 0x4B-0x60.

## The eight bosses

Each boss is a big block of background tiles that moves (`b5` functions 4-6), with its life and damage set by hand in its routine (`b5:B7D7`...). The GIFs are its room as the game prepares it at the end of its cave (`b7:4827`). Beating it sets its bit of `0xE01E`, which opens passages in the world and entrance conditions; life and money are filled up (`b7:5CC7`), and GOLVELLIUS, the last one, does not check whether it was already beaten.

| GIF | Boss | Cave | Life | Damage | Music |
|---|---|---|---|---|---|
| ![DESVA](imagenes/jefe_0.gif) | DESVA | 0 | 16 | 14 | 0x03 |
| ![CYPA](imagenes/jefe_1.gif) | CYPA | 5 | 21 | 12 | 0x13 |
| ![TALBUR](imagenes/jefe_2.gif) | TALBUR | 1 | 25 | 20 | 0x12 |
| ![FOTHBUS](imagenes/jefe_3.gif) | FOTHBUS | 6 | 33 | 35 | 0x15 |
| ![WALSO](imagenes/jefe_4.gif) | WALSO | 2 | 50 | 50 | 0x16 |
| ![JESPA](imagenes/jefe_5.gif) | JESPA | 7 | 68 | 23 | 0x19 |
| ![HAIDEE](imagenes/jefe_6.gif) | HAIDEE | 3 | 90 | 63 | 0x18 |
| ![GOLVELLIUS](imagenes/jefe_7.gif) | GOLVELLIUS | 8 | 138 | 113 | 0x0D |
