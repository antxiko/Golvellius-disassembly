# Under the hood

## Rebuilding the ROM

The listing is 8 modules, one per 16 KB bank (`src/golvellius_b0.asm` ... `b7`), and `make verify` reassembles them
with pasmo: each of the 8 gives its 16384 bytes and, together, the whole ROM (sha256 `73bb01ca...`). `make test`
and `make sanity` also check that not one byte is left unexplained (`tools/presupuesto.py`), 40% of comments in
every bank and no thin routine. The ROM is not distributed: put your own as `golvellius.rom`.

## The mapper and the trampoline

16 KB ASCII mapper: writing to `0x6000` puts a bank at `0x4000` and `0x7000` puts it at `0x8000`. The start (bank 0)
puts bank 7 at `0x4000` (the **only** write to `0x6000` in the cartridge) and there it stays; banks 0-6 take turns
at `0x8000`. Each one starts with a function table, and they are called through bank 7's **trampoline** with A =
`bbbiiiii`: bank A >> 5, function A & 0x1F (`b7:472A`). So every call between banks is resolved by reading the
target bank's table (`tools/bancos.py`).

## The interrupt without `ei`

The interrupt hook (`H.KEYI` &rarr; `b7:5258`) drops the return to the BIOS and leaves on its own, without `ei`.
The main program has no `ei` at all: interrupts are opened again by the BIOS routines that end with `ei` (WRTVDP,
SETWRT...) and by the sound engine (`b1:8030`).

## The objects

28 records of 0x30 bytes at `0xD000`; the type (+0) chooses its routine in the table `b7:7F03` (109 types). Kelesis
is object 0, the sword object 1. Enemies come out of a cloud (type 3) and when they die drop money and, sometimes,
life.

## The formats

- **The world**: 144 RLE screens (`b2:9FA9`), tiles of 2 x 2 patterns (`b7:52DD`) - `tools/mapa.py`.
- **The caves**: rows of one word (`b5:881F`) - `tools/cuevas.py`.
- **The texts**: kana with its own font (`b6:BCC2`) - `tools/textos.py`.
- **The music**: bank 1 scores with 29 commands - `tools/musica.py`.
- **The screens**: 6 bytes each at `b4:8C68` (entrance class, tile, condition, text, two enemy classes).

## The tools

`tools/golv_run.py` runs the cartridge (Z80, the mapper, the VDP, the BIOS in Python with its `ei`) and is the base
of the GIFs (`tools/gif_juego.py`), of the music and of the map checks (`tools/coteja_mapas.py`); the music is
checked against openMSX (`tools/lanza_psg.ps1`, `tools/coteja_psg.py`). The listing is annotated with
`tools/anota.py` (what is already identified) and `src/bN.notes` (what is written by hand).
