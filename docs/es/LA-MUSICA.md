# La m&uacute;sica

Las piezas est&aacute;n **tocadas por el propio motor de sonido del cartucho** (banco 1), ejecutado en un Z80 (`tools/musica.py`): se pide la pieza (`b1:8548`), se llama a su cuadro (`b1:801B`) 60 veces por segundo, se apuntan sus escrituras al PSG y se sintetizan. Seis canales sobre las tres voces del PSG, con envolventes, vibrato, portamento y 29 &oacute;rdenes (`b1:8142`).

**Cotejadas con openMSX**: el juego, con la pieza cambiada por la del t&iacute;tulo (`tools/lanza_psg.ps1`), escribe en el PSG exactamente lo mismo, cuadro a cuadro, que el motor ejecutado aqu&iacute; (`tools/coteja_psg.py`): las escrituras id&eacute;nticas en todos los cuadros de las 35, m&aacute;s de una vuelta de cada una.

| N | D&oacute;nde suena | MP3 | Dura | Cotejo |
|---|---|---|---|---|
| 0x01 | cueva de lado sin jefe (b5:8103) | [mp3](../audio/golvellius_01.mp3) | 25.6 s + vuelta | 1942 cuadros iguales |
| 0x02 | el mundo, sin espada (b7:41A9) | [mp3](../audio/golvellius_02.mp3) | 33.6 s + vuelta | 2343 cuadros iguales |
| 0x03 | la sala de DESVA (b5:B886) | [mp3](../audio/golvellius_03.mp3) | 16.0 s + vuelta | 1490 cuadros iguales |
| 0x04 | el t&iacute;tulo (b7:449B) | [mp3](../audio/golvellius_04.mp3) | 33.6 s + vuelta | 2694 cuadros iguales |
| 0x05 | GAME OVER (b7:522F) | [mp3](../audio/golvellius_05.mp3) | 32.0 s + vuelta | 2293 cuadros iguales |
| 0x06 | <b>nadie la pide</b>: solo en la prueba de sonido | [mp3](../audio/golvellius_06.mp3) | 12.2 s + vuelta | 1290 cuadros iguales |
| 0x07 | la cueva 10 (b5:80FB) | [mp3](../audio/golvellius_07.mp3) | 32.0 s + vuelta | 2293 cuadros iguales |
| 0x08 | <b>nadie la pide</b>: solo en la prueba de sonido | [mp3](../audio/golvellius_08.mp3) | 11.6 s + vuelta | 1240 cuadros iguales |
| 0x09 | la sala de un jefe ya vencido (b5:BED5) | [mp3](../audio/golvellius_09.mp3) | 35.2 s + vuelta | 2443 cuadros iguales |
| 0x0A | la cueva 9 (b5:8083) | [mp3](../audio/golvellius_0A.mp3) | 37.5 s + vuelta | 2544 cuadros iguales |
| 0x0B | la casa de ENNY (b4:8197) | [mp3](../audio/golvellius_0B.mp3) | 24.9 s + vuelta | 1892 cuadros iguales |
| 0x0C | <b>nadie la pide</b>: solo en la prueba de sonido | [mp3](../audio/golvellius_0C.mp3) | 12.8 s + vuelta | 1290 cuadros iguales |
| 0x0D | la sala de GOLVELLIUS (b5:BEB9) | [mp3](../audio/golvellius_0D.mp3) | 25.6 s + vuelta | 1942 cuadros iguales |
| 0x0E | la casa de RANDAR (b4:8197) | [mp3](../audio/golvellius_0E.mp3) | 20.0 s + vuelta | 1641 cuadros iguales |
| 0x0F | la casa de DINA (b4:8197) | [mp3](../audio/golvellius_0F.mp3) | 29.1 s + vuelta | 2142 cuadros iguales |
| 0x10 | la contrase&ntilde;a (b1:B0BD) | [mp3](../audio/golvellius_10.mp3) | 22.8 s + vuelta | 1791 cuadros iguales |
| 0x11 | las cuevas de lado con jefe (b5:80FF) | [mp3](../audio/golvellius_11.mp3) | 39.0 s + vuelta | 2644 cuadros iguales |
| 0x12 | la sala de TALBUR (b5:BA3E) | [mp3](../audio/golvellius_12.mp3) | 20.0 s + vuelta | 1691 cuadros iguales |
| 0x13 | la sala de CYPA (b5:B937) | [mp3](../audio/golvellius_13.mp3) | 28.0 s + vuelta | 2092 cuadros iguales |
| 0x14 | el final (b6:801B) | [mp3](../audio/golvellius_14.mp3) | 36.9 s + vuelta | 2494 cuadros iguales |
| 0x15 | la sala de FOTHBUS (b5:BAB8) | [mp3](../audio/golvellius_15.mp3) | 72.0 s + vuelta | 4249 cuadros iguales |
| 0x16 | la sala de WALSO (b5:BBA3) | [mp3](../audio/golvellius_16.mp3) | 21.7 s + vuelta | 1741 cuadros iguales |
| 0x17 | la casa de WINKLE (b4:8197) | [mp3](../audio/golvellius_17.mp3) | 12.8 s + vuelta | 1290 cuadros iguales |
| 0x18 | la sala de HAIDEE (b5:BD64) | [mp3](../audio/golvellius_18.mp3) | 29.4 s + vuelta | 2142 cuadros iguales |
| 0x19 | la sala de JESPA (b5:BC4D) | [mp3](../audio/golvellius_19.mp3) | 24.0 s + vuelta | 1892 cuadros iguales |
| 0x1A | las cuevas verticales (b5:8087) | [mp3](../audio/golvellius_1A.mp3) | 37.9 s + vuelta | 2544 cuadros iguales |
| 0x1B | las casas con pista (b4:8197) | [mp3](../audio/golvellius_1B.mp3) | 14.7 s + vuelta | 1390 cuadros iguales |
| 0x1C | la cueva de GOLVELLIUS (b5:8107) | [mp3](../audio/golvellius_1C.mp3) | 14.4 s + vuelta | 1390 cuadros iguales |
| 0x1D | COMPILE PRESENTS (b7:467E) | [mp3](../audio/golvellius_1D.mp3) | 1.6 s | 739 cuadros iguales |
| 0x1E | el jefe aparece (b4:A5D9) | [mp3](../audio/golvellius_1E.mp3) | 5.3 s | 939 cuadros iguales |
| 0x1F | el mundo, con la segunda espada (b7:41B1) | [mp3](../audio/golvellius_1F.mp3) | 35.4 s + vuelta | 2443 cuadros iguales |
| 0x20 | el mundo, con la tercera espada (b7:41B5) | [mp3](../audio/golvellius_20.mp3) | 39.9 s + vuelta | 2644 cuadros iguales |
| 0x2D | Kelesis muere (b7:51B2) | [mp3](../audio/golvellius_2D.mp3) | 0.0 s | 1691 cuadros iguales |
| 0x31 | efecto de 4,3 s | [mp3](../audio/golvellius_31.mp3) | 0.0 s | 1691 cuadros iguales |
| 0x38 | un jefe estalla (b7:5D0A) | [mp3](../audio/golvellius_38.mp3) | 0.0 s | 1691 cuadros iguales |

Las 0x21-0x41 son efectos de menos de 7 segundos (golpes, la espada, las letras, comprar...). Las **0x06, 0x08 y 0x0C no las pide nunca el juego**: solo se oyen en la prueba de sonido (ver [Secretos](SECRETOS.html)).
