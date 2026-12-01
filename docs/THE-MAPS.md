# The maps

The world of Golvellius is **12 x 12 screens** of 12 x 12 tiles of 16 x 16 pixels; every screen is RLE-compressed in bank 2 (`b2:9FA9`) and every tile is 2 x 2 patterns from the table `b7:52DD`. This map is **painted from the ROM** (`tools/mapa.py`) and is **identical, tile by tile, to what the game itself builds**: the check runs the cartridge's own routines (`b7:4706` and `b7:4CB4`) for the 144 screens, with no boss beaten and with all eight, and compares the tile map, the patterns and the VRAM (`tools/coteja_mapas.py`: 288 of 288 equal). This is how it looks at the start: with the passages that DESVA, CYPA and TALBUR open still closed.

[![world](imagenes/mundo_mitad.png)](imagenes/mundo.png)

The game starts on screen 0x8E (row 11, column 10: the brick pyramid at the bottom right), after the entrance cave.

## The 11 caves

Every row of a cave map is one word (`b5:881F`): 12 tiles in the top 12 bits (wall or floor), the floor pattern in bit 15 and the enemy that comes out on that row in the low 4 bits. Caves 0-3 and 9 scroll upwards; 4-8 and 10 go sideways, with jumps. Painted with the same algorithm as `b5:8614` and `b5:8797` (the edges of each wall on its neighbours) and checked against those routines running: 3544 rows and 7656 columns of patterns equal.

- [Cave 0](imagenes/cueva_00.png): DESVA
- [Cave 1](imagenes/cueva_01.png): TALBUR
- [Cave 2](imagenes/cueva_02.png): WALSO
- [Cave 3](imagenes/cueva_03.png): HAIDEE
- [Cave 4](imagenes/cueva_04.png): the entrance cave, no boss
- [Cave 5](imagenes/cueva_05.png): CYPA
- [Cave 6](imagenes/cueva_06.png): FOTHBUS
- [Cave 7](imagenes/cueva_07.png): JESPA
- [Cave 8](imagenes/cueva_08.png): GOLVELLIUS
- [Cave 9](imagenes/cueva_09.png): no boss room
- [Cave 10](imagenes/cueva_10.png): no boss room
