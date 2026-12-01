# El juego

*Golvellius* (Compile, 1987) es una aventura de acci&oacute;n: Kelesis recorre un mundo de 144 pantallas con la
espada, entra en las casas y en las cuevas escondidas, compra objetos y vence a los ocho jefes, uno por cueva,
hasta GOLVELLIUS. Las cuevas son de dos clases: unas se recorren hacia arriba y otras de lado, con saltos.

## El principio

Despu&eacute;s de COMPILE PRESENTS y el t&iacute;tulo, el men&uacute; deja empezar (NEW GAME) o seguir
(CONTINUE: la &uacute;ltima partida o una contrase&ntilde;a). Una partida nueva empieza en la **cueva de entrada**,
la 4, de lado (`b7:4157`), y sale al mundo por la derecha, a la pantalla 0x8E.

![la cueva de entrada](../imagenes/cueva.gif) ![el mundo](../imagenes/mundo.gif)

## El marcador

**POWER** es la vida (de 16 en 16: cada aumento de vida sube la m&aacute;xima, `b7:4F42`), **FIND MAX** el
m&aacute;ximo de dinero (sube con cada bolsa, `b7:501B`) y **FIND** el dinero, que se guarda en decenas: en pantalla
siempre acaba en 0 (`b7:4FD0`). **CRYSTAL** muestra los siete cristales y **ITEM** lo que se lleva (`b7:4E5A`).

## La gente de las casas

Las entradas del mundo llevan a casas, a tiendas o a cuevas (la clase de cada pantalla, `b4:8C68`). En las casas
hay cuatro personas:

- **RANDAR** te llena la vida por 150 (`b4:81FA`).
- **ENNY** te sube la vida de 8 en 8 a cambio de 40 cada vez (`b4:8278`).
- **DINA** te da 30 por cada 8 de vida (`b4:8240`).
- **WINKLE** te da la contrase&ntilde;a (`b1:AF14`).

En las dem&aacute;s, alguien te dice una de las 63 pistas (ver [Los textos](LOS-TEXTOS.html)), y dos regalan
dinero (`b4:8348`): en una, a quien tiene menos de 1000 le dan 1000; en otra te llenan el dinero hasta el tope.

## Los objetos

| | Objeto | Qu&eacute; hace en el c&oacute;digo |
|---|---|---|
| ![](../imagenes/icono_03.png) | la espada 2 (fuerza 2) | `b4:96E6` |
| ![](../imagenes/icono_04.png) | la espada 3 (fuerza 6; hace falta la 2) | `b4:96EC` |
| ![](../imagenes/icono_05.png) | el colgante 1 (el da&ntilde;o a la mitad) | `b4:96F8` |
| ![](../imagenes/icono_06.png) | el colgante 2 (a la cuarta parte; hace falta el 1) | `b4:96FE` |
| ![](../imagenes/icono_00.png) | el escudo 1 (para unas balas) | `b4:970A` |
| ![](../imagenes/icono_01.png) | el escudo 2 (para m&aacute;s; hace falta el 1) | `b4:9710` |
| ![](../imagenes/icono_08.png) | las botas azules: dejan pasar las casillas 0x10-0x14 (b4:A025; seg&uacute;n las pistas, el mar) | `b4:971C` |
| ![](../imagenes/icono_09.png) | las botas rojas: cambian el paso de Kelesis en las casas (b4:9BC6) y lo que tarda en moverse tras un golpe (b4:A25C) | `b4:9725` |
| ![](../imagenes/icono_07.png) | el anillo (rompe rocas) | `b4:972E` |
| ![](../imagenes/icono_0C.png) | la hierba MEA (hasta 3: al morir revive con 1/4 de la vida, `b4:A231`) | `b4:987B` |

Y los siete cristales, catorce aumentos de vida y quince bolsas de dinero. Todo se compra en las **52 tiendas** del mundo, cada una con una sola cosa (la tabla `b4:8FC8`); lo que ya se tiene no se pone en el mostrador (`b4:9889`):

| Pantalla | Icono | Precio |
|---|---|---|
| 0x01 | ![](../imagenes/icono_0C.png) | 10000 |
| 0x03 | ![](../imagenes/icono_0B.png) | 10000 |
| 0x07 | ![](../imagenes/icono_0D.png) | 500 |
| 0x08 | ![](../imagenes/icono_0B.png) | 500 |
| 0x0A | ![](../imagenes/icono_0B.png) | 5000 |
| 0x0B | ![](../imagenes/icono_0D.png) | 2000 |
| 0x0E | ![](../imagenes/icono_0D.png) | 10000 |
| 0x12 | ![](../imagenes/icono_0C.png) | 1000 |
| 0x15 | ![](../imagenes/icono_03.png) | 3000 |
| 0x18 | ![](../imagenes/icono_0A.png) | 6000 |
| 0x1B | ![](../imagenes/icono_0B.png) | 1500 |
| 0x1E | ![](../imagenes/icono_0D.png) | 4000 |
| 0x1F | ![](../imagenes/icono_00.png) | 500 |
| 0x21 | ![](../imagenes/icono_0A.png) | 3000 |
| 0x23 | ![](../imagenes/icono_0B.png) | 2500 |
| 0x24 | ![](../imagenes/icono_0B.png) | 1000 |
| 0x27 | ![](../imagenes/icono_0C.png) | 3000 |
| 0x28 | ![](../imagenes/icono_0B.png) | 5000 |
| 0x2A | ![](../imagenes/icono_0D.png) | 3000 |
| 0x2C | ![](../imagenes/icono_0B.png) | 1000 |
| 0x30 | ![](../imagenes/icono_0D.png) | 1000 |
| 0x32 | ![](../imagenes/icono_0B.png) | 2500 |
| 0x3A | ![](../imagenes/icono_0A.png) | 2000 |
| 0x40 | ![](../imagenes/icono_08.png) | 20000 |
| 0x41 | ![](../imagenes/icono_0D.png) | 2000 |
| 0x43 | ![](../imagenes/icono_0D.png) | 3000 |
| 0x47 | ![](../imagenes/icono_0D.png) | 1500 |
| 0x48 | ![](../imagenes/icono_05.png) | 6000 |
| 0x49 | ![](../imagenes/icono_0B.png) | 2000 |
| 0x4B | ![](../imagenes/icono_0D.png) | 3000 |
| 0x4E | ![](../imagenes/icono_03.png) | 6000 |
| 0x4F | ![](../imagenes/icono_0C.png) | 500 |
| 0x51 | ![](../imagenes/icono_0D.png) | 2000 |
| 0x55 | ![](../imagenes/icono_0C.png) | 5000 |
| 0x5A | ![](../imagenes/icono_04.png) | 30000 |
| 0x5C | ![](../imagenes/icono_00.png) | 5000 |
| 0x60 | ![](../imagenes/icono_0A.png) | 7000 |
| 0x71 | ![](../imagenes/icono_0A.png) | 4000 |
| 0x74 | ![](../imagenes/icono_0A.png) | 1000 |
| 0x76 | ![](../imagenes/icono_0B.png) | 1200 |
| 0x77 | ![](../imagenes/icono_0D.png) | 500 |
| 0x78 | ![](../imagenes/icono_0A.png) | 5000 |
| 0x7C | ![](../imagenes/icono_0C.png) | 10000 |
| 0x7D | ![](../imagenes/icono_07.png) | 10000 |
| 0x7F | ![](../imagenes/icono_06.png) | 20000 |
| 0x80 | ![](../imagenes/icono_0B.png) | 500 |
| 0x85 | ![](../imagenes/icono_01.png) | 20000 |
| 0x86 | ![](../imagenes/icono_0D.png) | 1500 |
| 0x89 | ![](../imagenes/icono_0D.png) | 2000 |
| 0x8B | ![](../imagenes/icono_0B.png) | 2000 |
| 0x8C | ![](../imagenes/icono_09.png) | 300 |

Las botas rojas valen 300 y la espada 3, 30000. El icono 0x0A es un cristal, el 0x0B un aumento de vida y el 0x0D una bolsa.
