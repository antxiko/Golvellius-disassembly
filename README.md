# Golvellius - commented disassembly

*(También [en castellano](README.es.md).)*

The commented disassembly of **Golvellius** (Compile, 1987) for the MSX: a 128 KB MegaROM with a 16 KB ASCII mapper.

- **100%** of the binary explained: 29,501 bytes of code and 101,571 of named data, not one byte unassigned.
- **45.4%** of the listing commented (each of the 8 banks over 40%), 1,848 routines and labels, none under 10%
  comments.
- The listing reassembles into the original ROM **byte for byte**.
- The 144-screen world and the 11 caves, painted from the ROM and identical to what the game's own routines build;
  the enemies and the eight bosses played in GIF; the 35 tunes played by its engine and checked against openMSX (the
  PSG writes identical on every frame); every text translated.
- The secrets taken from the code: ten words on the title that change Kelesis's face, a sound test hidden on the
  first screen and the conditions of the 73 hidden entrances.

The web page: <https://antxiko.github.io/Golvellius-disassembly/>
(in Spanish: <https://antxiko.github.io/Golvellius-disassembly/es/>).

## Reproducing it

The ROM image is not distributed. Put your own in the root as `golvellius.rom` (the GoodMSX `[!]` dump, sha1
`7a412693...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to Compile and its rights holders. The `LICENSE` covers only the tools, comments, analysis and
documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
