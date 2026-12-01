# Golvellius - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Golvellius** (Compile, 1987) para MSX: un MegaROM de 128 KB con mapper ASCII de 16 KB.

- **100 %** del binario explicado: 29.501 bytes de código y 101.571 de datos con nombre, ni un byte sin asignar.
- **45,4 %** del listado comentado (cada uno de los 8 bancos por encima del 40 %), 1.848 rutinas y etiquetas,
  ninguna por debajo del 10 % de comentarios.
- El listado se reensambla en la ROM original **byte a byte**.
- El mundo de 144 pantallas y las 11 cuevas, pintados desde la ROM e idénticos a lo que montan las rutinas del
  propio juego; los enemigos y los ocho jefes jugados en GIF; las 35 músicas tocadas por su motor y cotejadas con
  openMSX (las escrituras al PSG idénticas en todos los cuadros); todos los textos traducidos.
- Los secretos sacados del código: diez palabras en el título que cambian la cara de Kelesis, una prueba de sonido
  escondida en la primera pantalla y las condiciones de las 73 entradas escondidas.

La web: <https://antxiko.github.io/Golvellius-disassembly/es/>
(en inglés: <https://antxiko.github.io/Golvellius-disassembly/>).

## Reproducirlo

La imagen de la ROM no se distribuye. Pon la tuya en la raíz como `golvellius.rom` (el volcado `[!]` de GoodMSX,
sha1 `7a412693...`) y ejecuta `make`. El detalle, en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de Compile y de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el
análisis y la documentación de aquí. Mira [AVISO-LEGAL.md](AVISO-LEGAL.md).
