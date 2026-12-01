# Secrets

Everything on this page comes from **reading the code**, and what can be played is **checked by playing it** in
the emulator (`tools/gif_juego.py`).

## The ten title words

On the title the game reads the keyboard (`b4:9A5B`): what you type goes to `0xE080`, and pressing the **full
stop** looks it up among ten words (`b4:9AC1`). If it is one of them, **Kelesis's face changes**: it is a sprite on
top of the picture, and each word puts up another of the ten that bank 0 carries. Several are names from the
ending credits (JEMINI Hirono, MOO Niitani, HOMME Okazaki, YORIKI, PAC Fujishima).

**KELESIS, JEMINI, MOO, WAO, LUNARIAN, HOMME, MIYAMOTO, JANUS, YORIKI, PAC**

![the ten faces](imagenes/titulo.gif)

**Two bugs** in this routine, checked in the emulator:

- **At power-on, the first word only works if it has 8 letters.** The game clears all its RAM to zero at boot
  (`b4:B7A7`), so the 8 letters at `0xE080` start at 0, but the words in the table are padded with **spaces**.
  Typing `PAC.` straight after power-on does nothing; the second time it works, because the full stop, hit or miss,
  sets the 8 letters to spaces (`b4:9A99`). LUNARIAN and MIYAMOTO, which fill all 8, work the first time.
- **The letter counter is the password pointer.** The byte `0xE07D` counts the title letters, and the password
  screen keeps at `0xE07D-0xE07E` a two-byte pointer that goes up from `0xE080` to `0xE094` (`b1:B0DE`). Back on the
  title after playing with a password, the counter is 0x94 and the limit (`cp 8`) does not stop it: the letters are
  written at `0xE114` onwards, and again the first word fails. (Checked by putting in RAM what the password leaves;
  the whole path password, game, game over and title comes from the code: nobody else writes `0xE07D`.)

## The sound test, on the first screen

Screen 0x8E, the pyramid where Kelesis appears, is class 7: its entrance leads to a **sound test** (`b4:9B11`: ESC
leaves, the arrows choose 1 to 0x41, fire plays it). It opens by doing **left, right, left, right, left, right**,
letting go in between (`b4:9646`). But at the start the data of the starting screen are zero (`b4:B818`) and they
are only loaded on changing screens: **you have to leave and come back**. Tunes 0x06, 0x08 and 0x0C are only heard
here: the game never asks for them.

![the sound test](imagenes/sonido.gif)

## The 73 hidden entrances

Every screen has an entrance (to a house, a shop, a cave or the sound test) that appears when its condition is met
(`b4:91EF`, 73 routines at `b4:9293`). Some are jokes: with **the space bar** (screen 0x88) the house says *"Playing
with the keyboard, how admirable"*; with **up and down at once** (0x35) it announces *NEXT GAME "BLASTER BURN"*;
with **RETURN** (0x63) it says *KUMIKO LOVE!*; with **ten directions** (0x6D) it names *FINAL JUSTICE, GULKAVE,
GUARDIC*; with **STOP** (0x19) it tells you off for pausing; and the one on screen 0x05 only opens if the screen's
random number comes out 0 (**1 in 65536 visits**) and says *"You're lucky!"* before filling up your money.

## The pause without the caption

The STOP key pauses (`b5:BEE1`) with "PAUSE" blinking; with **SELECT** held as well it pauses without the caption.

## All the entrances

| Screen | Leads to | Opens |
|---|---|---|
| 0x00 | a cave | defeat 6 without breaking any rock |
| 0x01 | a shop | break a rock |
| 0x02 | RANDAR (heals you) | 10 charged sword strikes |
| 0x03 | a shop | always (open) |
| 0x04 | WINKLE (the password) | 20 strikes |
| 0x05 | a hint | <b>luck: 1 in 65536 visits</b> |
| 0x06 | a hint | always (open) |
| 0x07 | a shop | hit one spot with the sword |
| 0x08 | a shop | hit one spot with the sword |
| 0x09 | a hint | hit one spot with the sword |
| 0x0A | a shop | always (open) |
| 0x0B | a shop | <b>wait 1000 frames</b> |
| 0x0C | a hint | always (open) |
| 0x0D | a hint | JESPA, not HAIDEE |
| 0x0E | a shop | defeat 10 |
| 0x0F | a cave | defeat 6 |
| 0x10 | DINA (money for life) | always (open) |
| 0x11 | WINKLE (the password) | defeat 1 |
| 0x12 | a shop | defeat 6 |
| 0x13 | a hint | with FOTHBUS not beaten, defeat 6 |
| 0x14 | a hint | always (open) |
| 0x15 | a shop | always (open) |
| 0x16 | a hint | defeat 3 enemies here |
| 0x17 | a cave | 10 strikes on the same spot |
| 0x18 | a shop | with JESPA beaten |
| 0x19 | a hint | <b>press STOP (the pause)</b> |
| 0x1A | a hint | maximum life at its top |
| 0x1B | a shop | defeat 15 |
| 0x1C | RANDAR (heals you) | defeat 3 enemies here |
| 0x1D | a hint | <b>500 frames without touching the controls</b> |
| 0x1E | a shop | defeat 3 enemies here |
| 0x1F | a shop | defeat 10 |
| 0x20 | a hint | without TALBUR |
| 0x21 | a shop | with TALBUR beaten |
| 0x22 | DINA (money for life) | 3 strikes |
| 0x23 | a shop | always (open) |
| 0x24 | a shop | defeat 3 enemies here |
| 0x25 | a hint | with HAIDEE beaten |
| 0x26 | RANDAR (heals you) | stand on one exact spot |
| 0x27 | a shop | always (open) |
| 0x28 | a shop | 10 charged sword strikes |
| 0x29 | ENNY (life for money) | defeat 3 enemies here |
| 0x2A | a shop | 10 charged sword strikes |
| 0x2B | a hint | always (open) |
| 0x2C | a shop | hit one spot with the sword |
| 0x2D | a hint | 10 charged sword strikes |
| 0x2E | a hint | maximum life under 0x80 |
| 0x2F | a cave | hit one spot with the sword |
| 0x30 | a shop | defeat 3 enemies here |
| 0x31 | a hint | defeat 3 enemies here |
| 0x32 | a shop | always (open) |
| 0x33 | a hint | WALSO, not JESPA |
| 0x34 | a hint | exactly 30 strikes and 500 frames still with no sword |
| 0x35 | a hint | <b>the UP and DOWN keys at once</b> |
| 0x36 | a hint | always (open) |
| 0x37 | a hint | less than 50 money |
| 0x38 | a hint | always (open) |
| 0x39 | ENNY (life for money) | always (open) |
| 0x3A | a shop | with CYPA beaten |
| 0x3B | ENNY (life for money) | defeat 3 enemies here |
| 0x3C | a hint | hit one spot with the sword |
| 0x3D | RANDAR (heals you) | always (open) |
| 0x3E | WINKLE (the password) | always (open) |
| 0x3F | a hint | with the ring |
| 0x40 | a shop | with WALSO beaten |
| 0x41 | a shop | always (open) |
| 0x42 | a hint | defeat 6 |
| 0x43 | a shop | always (open) |
| 0x44 | a hint | defeat 34 |
| 0x45 | a hint | money cap 500 or more |
| 0x46 | a hint | always (open) |
| 0x47 | a shop | 15 strikes |
| 0x48 | a shop | 3 strikes on one spot |
| 0x49 | a shop | hit one spot with the sword |
| 0x4A | a hint | money cap at its maximum |
| 0x4B | a shop | stand on one exact spot |
| 0x4C | a hint | JESPA, not HAIDEE |
| 0x4D | a hint | FOTHBUS, not WALSO |
| 0x4E | a shop | 3 strikes on one spot |
| 0x4F | a shop | defeat 6 |
| 0x50 | a hint | without CYPA |
| 0x51 | a shop | break one particular rock |
| 0x52 | a hint | always (open) |
| 0x53 | a hint | maximum life 0x50 or more |
| 0x54 | a hint | 15 strikes |
| 0x55 | a shop | defeat 6 |
| 0x56 | a cave | defeat 6 |
| 0x57 | a hint | defeat 3 enemies here |
| 0x58 | a hint | always (open) |
| 0x59 | DINA (money for life) | always (open) |
| 0x5A | a shop | break one particular rock |
| 0x5B | WINKLE (the password) | always (open) |
| 0x5C | a shop | always (open) |
| 0x5D | a hint | always (open) |
| 0x5E | RANDAR (heals you) | with JESPA beaten |
| 0x5F | a hint | maximum life under 0x80 |
| 0x60 | a shop | with HAIDEE beaten |
| 0x61 | a hint | with the ring |
| 0x62 | RANDAR (heals you) | always (open) |
| 0x63 | a hint | <b>the RETURN key</b> |
| 0x64 | WINKLE (the password) | always (open) |
| 0x65 | ENNY (life for money) | always (open) |
| 0x66 | RANDAR (heals you) | always (open) |
| 0x67 | RANDAR (heals you) | always (open) |
| 0x68 | a hint | with DESVA not beaten |
| 0x69 | a hint | with HAIDEE beaten |
| 0x6A | a cave | hit 7 spots with the sword |
| 0x6B | a hint | with HAIDEE beaten |
| 0x6C | a hint | always (open) |
| 0x6D | a hint | <b>10 directions: right, right, left, left, up, down, left, down, down, down</b> |
| 0x6E | a hint | with everything: ring and both boots, shield 2, pendant 2 and sword 3 |
| 0x6F | a hint | always (open) |
| 0x70 | a cave | hit one spot with the sword |
| 0x71 | a shop | with FOTHBUS beaten |
| 0x72 | a hint | hit one spot with the sword |
| 0x73 | a cave | the 7 crystals, 31 rocks broken and the sword on a spot |
| 0x74 | a shop | with DESVA beaten |
| 0x75 | a hint | with DESVA not beaten and the red boots |
| 0x76 | a shop | defeat 1 |
| 0x77 | a shop | always (open) |
| 0x78 | a shop | with WALSO beaten |
| 0x79 | a hint | defeat 10 |
| 0x7A | a hint | defeat 10 |
| 0x7B | a hint | JESPA, not HAIDEE |
| 0x7C | a shop | always (open) |
| 0x7D | a shop | with FOTHBUS beaten, defeat 3 |
| 0x7E | a hint | WALSO, not JESPA |
| 0x7F | a shop | always (open) |
| 0x80 | a shop | always (open) |
| 0x81 | a hint | always (open) |
| 0x82 | a hint | always (open) |
| 0x83 | a hint | always (open) |
| 0x84 | a cave | break one particular rock |
| 0x85 | a shop | break 5 rocks |
| 0x86 | a shop | break one particular rock |
| 0x87 | a hint | hit one spot with the sword |
| 0x88 | a hint | <b>the space bar</b> |
| 0x89 | a shop | always (open) |
| 0x8A | a hint | break one particular rock |
| 0x8B | a shop | 500 frames still with no sword |
| 0x8C | a shop | defeat 6 |
| 0x8D | RANDAR (heals you) | always (open) |
| 0x8E | <b>the sound test</b> | <b>left, right, left, right, left, right</b> |
| 0x8F | a cave | defeat 6 |
