# Los mapas

El mundo de Golvellius son **12 x 12 pantallas** de 12 x 12 casillas de 16 x 16 p&iacute;xeles; cada pantalla va comprimida en RLE en el banco 2 (`b2:9FA9`) y cada casilla son 2 x 2 patrones de la tabla `b7:52DD`. Este mapa est&aacute; **pintado desde la ROM** (`tools/mapa.py`) y es **igual, casilla a casilla, al que monta el propio juego**: el cotejo ejecuta las rutinas del cartucho (`b7:4706` y `b7:4CB4`) para las 144 pantallas, sin ning&uacute;n jefe vencido y con los ocho, y compara el mapa de casillas, los patrones y la VRAM (`tools/coteja_mapas.py`: 288 de 288 iguales). As&iacute; queda al empezar: con los pasos que abren DESVA, CYPA y TALBUR todav&iacute;a cerrados.

[![mundo](../imagenes/mundo_mitad.png)](../imagenes/mundo.png)

La partida empieza en la pantalla 0x8E (fila 11, columna 10: la pir&aacute;mide de ladrillo de abajo a la derecha), despu&eacute;s de la cueva de entrada.

## Las 11 cuevas

Cada fila del mapa de una cueva es una palabra (`b5:881F`): 12 casillas en los 12 bits altos (pared o suelo), el dibujo del suelo en el bit 15 y el enemigo que sale en esa fila en los 4 bits bajos. Las cuevas 0-3 y 9 se recorren hacia arriba; las 4-8 y 10 son de lado, con saltos. Pintadas con el mismo algoritmo que `b5:8614` y `b5:8797` (los bordes de cada pared en sus vecinas) y cotejadas con esas rutinas ejecutadas: 3544 filas y 7656 columnas de patrones iguales.

- [Cueva 0](../imagenes/cueva_00.png): DESVA
- [Cueva 1](../imagenes/cueva_01.png): TALBUR
- [Cueva 2](../imagenes/cueva_02.png): WALSO
- [Cueva 3](../imagenes/cueva_03.png): HAIDEE
- [Cueva 4](../imagenes/cueva_04.png): la cueva de entrada, sin jefe
- [Cueva 5](../imagenes/cueva_05.png): CYPA
- [Cueva 6](../imagenes/cueva_06.png): FOTHBUS
- [Cueva 7](../imagenes/cueva_07.png): JESPA
- [Cueva 8](../imagenes/cueva_08.png): GOLVELLIUS
- [Cueva 9](../imagenes/cueva_09.png): sin sala de jefe
- [Cueva 10](../imagenes/cueva_10.png): sin sala de jefe
