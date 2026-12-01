# The game

*Golvellius* (Compile, 1987) is an action adventure: Kelesis walks a 144-screen world with his sword, goes into
houses and hidden caves, buys items and beats the eight bosses, one per cave, up to GOLVELLIUS. Caves come in two
kinds: some scroll upwards and others go sideways, with jumps.

## The start

After COMPILE PRESENTS and the title, the menu lets you start (NEW GAME) or carry on (CONTINUE: the last game or a
password). A new game starts in the **entrance cave**, number 4, a side one (`b7:4157`), and comes out into the
world to the right, on screen 0x8E.

![the entrance cave](imagenes/cueva.gif) ![the world](imagenes/mundo.gif)

## The panel

**POWER** is your life (in steps of 16: every life upgrade raises the maximum, `b7:4F42`), **FIND MAX** the money
cap (raised by every bag, `b7:501B`) and **FIND** the money, kept in tens: on screen it always ends in 0
(`b7:4FD0`). **CRYSTAL** shows the seven crystals and **ITEM** what you carry (`b7:4E5A`).

## The people in the houses

The entrances in the world lead to houses, shops or caves (the class of each screen, `b4:8C68`). Four people live
in the houses:

- **RANDAR** fills up your life for 150 (`b4:81FA`).
- **ENNY** raises your life 8 at a time for 40 each time (`b4:8278`).
- **DINA** gives you 30 for every 8 of life (`b4:8240`).
- **WINKLE** gives you the password (`b1:AF14`).

In the others someone tells you one of the 63 hints (see [The texts](THE-TEXTS.html)), and two give money
(`b4:8348`): in one, whoever has less than 1000 gets 1000; in another one your money is filled up to the cap.

## The items

| | Item | What it does in the code |
|---|---|---|
| ![](imagenes/icono_03.png) | sword 2 (strength 2) | `b4:96E6` |
| ![](imagenes/icono_04.png) | sword 3 (strength 6; needs sword 2) | `b4:96EC` |
| ![](imagenes/icono_05.png) | pendant 1 (damage halved) | `b4:96F8` |
| ![](imagenes/icono_06.png) | pendant 2 (a quarter; needs pendant 1) | `b4:96FE` |
| ![](imagenes/icono_00.png) | shield 1 (stops some shots) | `b4:970A` |
| ![](imagenes/icono_01.png) | shield 2 (stops more; needs shield 1) | `b4:9710` |
| ![](imagenes/icono_08.png) | the blue boots: let you through tiles 0x10-0x14 (b4:A025; according to the hints, the sea) | `b4:971C` |
| ![](imagenes/icono_09.png) | the red boots: change Kelesis's step in the houses (b4:9BC6) and how soon he can move after a hit (b4:A25C) | `b4:9725` |
| ![](imagenes/icono_07.png) | the ring (breaks rocks) | `b4:972E` |
| ![](imagenes/icono_0C.png) | the MEA herb (up to 3: on dying you come back with 1/4 of your life, `b4:A231`) | `b4:987B` |

And the seven crystals, fourteen life upgrades and fifteen money bags. Everything is bought in the world's **52 shops**, each one selling one thing (the table `b4:8FC8`); what you already have is not put on the counter (`b4:9889`):

| Screen | Icon | Price |
|---|---|---|
| 0x01 | ![](imagenes/icono_0C.png) | 10000 |
| 0x03 | ![](imagenes/icono_0B.png) | 10000 |
| 0x07 | ![](imagenes/icono_0D.png) | 500 |
| 0x08 | ![](imagenes/icono_0B.png) | 500 |
| 0x0A | ![](imagenes/icono_0B.png) | 5000 |
| 0x0B | ![](imagenes/icono_0D.png) | 2000 |
| 0x0E | ![](imagenes/icono_0D.png) | 10000 |
| 0x12 | ![](imagenes/icono_0C.png) | 1000 |
| 0x15 | ![](imagenes/icono_03.png) | 3000 |
| 0x18 | ![](imagenes/icono_0A.png) | 6000 |
| 0x1B | ![](imagenes/icono_0B.png) | 1500 |
| 0x1E | ![](imagenes/icono_0D.png) | 4000 |
| 0x1F | ![](imagenes/icono_00.png) | 500 |
| 0x21 | ![](imagenes/icono_0A.png) | 3000 |
| 0x23 | ![](imagenes/icono_0B.png) | 2500 |
| 0x24 | ![](imagenes/icono_0B.png) | 1000 |
| 0x27 | ![](imagenes/icono_0C.png) | 3000 |
| 0x28 | ![](imagenes/icono_0B.png) | 5000 |
| 0x2A | ![](imagenes/icono_0D.png) | 3000 |
| 0x2C | ![](imagenes/icono_0B.png) | 1000 |
| 0x30 | ![](imagenes/icono_0D.png) | 1000 |
| 0x32 | ![](imagenes/icono_0B.png) | 2500 |
| 0x3A | ![](imagenes/icono_0A.png) | 2000 |
| 0x40 | ![](imagenes/icono_08.png) | 20000 |
| 0x41 | ![](imagenes/icono_0D.png) | 2000 |
| 0x43 | ![](imagenes/icono_0D.png) | 3000 |
| 0x47 | ![](imagenes/icono_0D.png) | 1500 |
| 0x48 | ![](imagenes/icono_05.png) | 6000 |
| 0x49 | ![](imagenes/icono_0B.png) | 2000 |
| 0x4B | ![](imagenes/icono_0D.png) | 3000 |
| 0x4E | ![](imagenes/icono_03.png) | 6000 |
| 0x4F | ![](imagenes/icono_0C.png) | 500 |
| 0x51 | ![](imagenes/icono_0D.png) | 2000 |
| 0x55 | ![](imagenes/icono_0C.png) | 5000 |
| 0x5A | ![](imagenes/icono_04.png) | 30000 |
| 0x5C | ![](imagenes/icono_00.png) | 5000 |
| 0x60 | ![](imagenes/icono_0A.png) | 7000 |
| 0x71 | ![](imagenes/icono_0A.png) | 4000 |
| 0x74 | ![](imagenes/icono_0A.png) | 1000 |
| 0x76 | ![](imagenes/icono_0B.png) | 1200 |
| 0x77 | ![](imagenes/icono_0D.png) | 500 |
| 0x78 | ![](imagenes/icono_0A.png) | 5000 |
| 0x7C | ![](imagenes/icono_0C.png) | 10000 |
| 0x7D | ![](imagenes/icono_07.png) | 10000 |
| 0x7F | ![](imagenes/icono_06.png) | 20000 |
| 0x80 | ![](imagenes/icono_0B.png) | 500 |
| 0x85 | ![](imagenes/icono_01.png) | 20000 |
| 0x86 | ![](imagenes/icono_0D.png) | 1500 |
| 0x89 | ![](imagenes/icono_0D.png) | 2000 |
| 0x8B | ![](imagenes/icono_0B.png) | 2000 |
| 0x8C | ![](imagenes/icono_09.png) | 300 |

The red boots cost 300 and sword 3, 30000. Icon 0x0A is a crystal, 0x0B a life upgrade and 0x0D a bag.
