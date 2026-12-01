# The music

The tunes are **played by the cartridge's own sound engine** (bank 1), run on a Z80 (`tools/musica.py`): the tune is requested (`b1:8548`), its frame routine (`b1:801B`) is called 60 times a second, its writes to the PSG are logged and synthesised. Six channels over the three PSG voices, with envelopes, vibrato, portamento and 29 commands (`b1:8142`).

**Checked against openMSX**: the game, with the title tune swapped for each one (`tools/lanza_psg.ps1`), writes exactly the same to the PSG, frame by frame, as the engine run here (`tools/coteja_psg.py`): identical writes on every frame of all 35, over a full loop of each.

| N | Where it plays | MP3 | Length | Check |
|---|---|---|---|---|
| 0x01 | side cave with no boss (b5:8103) | [mp3](audio/golvellius_01.mp3) | 25.6 s + loop | 1942 frames equal |
| 0x02 | the world, with no sword (b7:41A9) | [mp3](audio/golvellius_02.mp3) | 33.6 s + loop | 2343 frames equal |
| 0x03 | DESVA's room (b5:B886) | [mp3](audio/golvellius_03.mp3) | 16.0 s + loop | 1490 frames equal |
| 0x04 | the title (b7:449B) | [mp3](audio/golvellius_04.mp3) | 33.6 s + loop | 2694 frames equal |
| 0x05 | GAME OVER (b7:522F) | [mp3](audio/golvellius_05.mp3) | 32.0 s + loop | 2293 frames equal |
| 0x06 | <b>never asked for</b>: only in the sound test | [mp3](audio/golvellius_06.mp3) | 12.2 s + loop | 1290 frames equal |
| 0x07 | cave 10 (b5:80FB) | [mp3](audio/golvellius_07.mp3) | 32.0 s + loop | 2293 frames equal |
| 0x08 | <b>never asked for</b>: only in the sound test | [mp3](audio/golvellius_08.mp3) | 11.6 s + loop | 1240 frames equal |
| 0x09 | the room of a boss already beaten (b5:BED5) | [mp3](audio/golvellius_09.mp3) | 35.2 s + loop | 2443 frames equal |
| 0x0A | cave 9 (b5:8083) | [mp3](audio/golvellius_0A.mp3) | 37.5 s + loop | 2544 frames equal |
| 0x0B | ENNY's house (b4:8197) | [mp3](audio/golvellius_0B.mp3) | 24.9 s + loop | 1892 frames equal |
| 0x0C | <b>never asked for</b>: only in the sound test | [mp3](audio/golvellius_0C.mp3) | 12.8 s + loop | 1290 frames equal |
| 0x0D | GOLVELLIUS's room (b5:BEB9) | [mp3](audio/golvellius_0D.mp3) | 25.6 s + loop | 1942 frames equal |
| 0x0E | RANDAR's house (b4:8197) | [mp3](audio/golvellius_0E.mp3) | 20.0 s + loop | 1641 frames equal |
| 0x0F | DINA's house (b4:8197) | [mp3](audio/golvellius_0F.mp3) | 29.1 s + loop | 2142 frames equal |
| 0x10 | the password (b1:B0BD) | [mp3](audio/golvellius_10.mp3) | 22.8 s + loop | 1791 frames equal |
| 0x11 | the side caves with a boss (b5:80FF) | [mp3](audio/golvellius_11.mp3) | 39.0 s + loop | 2644 frames equal |
| 0x12 | TALBUR's room (b5:BA3E) | [mp3](audio/golvellius_12.mp3) | 20.0 s + loop | 1691 frames equal |
| 0x13 | CYPA's room (b5:B937) | [mp3](audio/golvellius_13.mp3) | 28.0 s + loop | 2092 frames equal |
| 0x14 | the ending (b6:801B) | [mp3](audio/golvellius_14.mp3) | 36.9 s + loop | 2494 frames equal |
| 0x15 | FOTHBUS's room (b5:BAB8) | [mp3](audio/golvellius_15.mp3) | 72.0 s + loop | 4249 frames equal |
| 0x16 | WALSO's room (b5:BBA3) | [mp3](audio/golvellius_16.mp3) | 21.7 s + loop | 1741 frames equal |
| 0x17 | WINKLE's house (b4:8197) | [mp3](audio/golvellius_17.mp3) | 12.8 s + loop | 1290 frames equal |
| 0x18 | HAIDEE's room (b5:BD64) | [mp3](audio/golvellius_18.mp3) | 29.4 s + loop | 2142 frames equal |
| 0x19 | JESPA's room (b5:BC4D) | [mp3](audio/golvellius_19.mp3) | 24.0 s + loop | 1892 frames equal |
| 0x1A | the vertical caves (b5:8087) | [mp3](audio/golvellius_1A.mp3) | 37.9 s + loop | 2544 frames equal |
| 0x1B | the houses with a hint (b4:8197) | [mp3](audio/golvellius_1B.mp3) | 14.7 s + loop | 1390 frames equal |
| 0x1C | GOLVELLIUS's cave (b5:8107) | [mp3](audio/golvellius_1C.mp3) | 14.4 s + loop | 1390 frames equal |
| 0x1D | COMPILE PRESENTS (b7:467E) | [mp3](audio/golvellius_1D.mp3) | 1.6 s | 739 frames equal |
| 0x1E | the boss appears (b4:A5D9) | [mp3](audio/golvellius_1E.mp3) | 5.3 s | 939 frames equal |
| 0x1F | the world, with the second sword (b7:41B1) | [mp3](audio/golvellius_1F.mp3) | 35.4 s + loop | 2443 frames equal |
| 0x20 | the world, with the third sword (b7:41B5) | [mp3](audio/golvellius_20.mp3) | 39.9 s + loop | 2644 frames equal |
| 0x2D | Kelesis dies (b7:51B2) | [mp3](audio/golvellius_2D.mp3) | 0.0 s | 1691 frames equal |
| 0x31 | a 4.3 s effect | [mp3](audio/golvellius_31.mp3) | 0.0 s | 1691 frames equal |
| 0x38 | a boss blows up (b7:5D0A) | [mp3](audio/golvellius_38.mp3) | 0.0 s | 1691 frames equal |

0x21-0x41 are effects under 7 seconds (hits, the sword, the letters, buying...). **0x06, 0x08 and 0x0C are never asked for by the game**: they are only heard in the sound test (see [Secrets](SECRETS.html)).
