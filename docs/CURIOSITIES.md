# Curiosities

## An invincibility nobody switches on

Taking damage (`b4:A1EC`) looks at two bytes **nobody writes** by name: with `0xE06D` not 0 nothing is taken off
(invincible) and with `0xE0AB` not 0 the damage is not halved. The start sets them to 0 (`b4:B7A7`, all the RAM)
and in a watched game the only write there is that clearing. So the damage is always halved and the invincibility
never comes on. **Assumption**: leftovers from testing.

## Unused code

Routines nothing points at in the 128 KB (a sweep of `call`, `jp` and `ld` with their address), seeded and
commented in the listing: a VRAM fill and a random number (`b7:4401`, `b7:4411`), two old versions of the text
routine (`b7:4452`, `b7:4475`), a 16-byte copy into an object's record (`b7:5433`), two sprite list routines
(`b7:5612`, `b7:5784`), a piece of an enemy routine (`b7:7204`) and a whole **RLE decompressor to VRAM** in bank 3
(`b3:805C`).

## PACGL

Between two routines in bank 4 (`b4:B7CD`) there are five letters, **PACGL**, that nothing reads. **Assumption**: a
signature; PAC FUJISHIMA signs the title and the credits.

## The world music depends on the sword

There is no music per area: the world tune is chosen by **the sword** (`b7:41A3`): no sword 0x02, the second one
0x1F and the third one 0x20.

## The password

20 letters from a 32-letter alphabet (`PBZFNA3C4TGRDOWM2SJI8KLV7Q5UYH6E`, `b1:B063`), 5 bits each: the bags, the
life upgrades, the sword, the shield, the pendant, the items, the crystals, the money, the bosses beaten (the first
7: GOLVELLIUS is not stored) and the herbs, plus **4 random bits**, so the same game gives different passwords. It
carries two checksums and is encrypted with a chained XOR (`b1:AF14` makes it, `b1:B336` checks it). There are no
special passwords.

## The credits

ORIGINAL STORY, GAME DESIGN, PROGRAM and GRAPHIC DESIGN: PAC FUJISHIMA. MUSIC PROGRAM and SOUND EFFECT: JEMINI
HIRONO. MUSIC COMPOSE: MIYAMO and TAKE SHANT. SPECIAL THANKS TO: KUMIKO SHARP, BAK OGMA, PFU SHUUI, GONGY EDGE,
JADDIER, HOMME OKAZAKI, YORIKI AND YOU. PRODUCE: MOO NIITANI. PRESENTED BY COMPILE (`b6:820D`).
