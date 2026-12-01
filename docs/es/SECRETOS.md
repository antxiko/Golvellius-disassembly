# Secretos

Todo lo de esta p&aacute;gina sale de **leer el c&oacute;digo**, y lo jugable est&aacute; **comprobado
jug&aacute;ndolo** en el emulador (`tools/gif_juego.py`).

## Las diez palabras del t&iacute;tulo

En el t&iacute;tulo el juego lee el teclado (`b4:9A5B`): lo que se escribe va a `0xE080`, y al pulsar el **punto**
lo busca entre diez palabras (`b4:9AC1`). Si es una de ellas, **le cambia la cara a Kelesis**: es un sprite sobre
el dibujo, y cada palabra pone otro de los diez que lleva el banco 0. Varias son nombres de los cr&eacute;ditos del
final (JEMINI Hirono, MOO Niitani, HOMME Okazaki, YORIKI, PAC Fujishima).

**KELESIS, JEMINI, MOO, WAO, LUNARIAN, HOMME, MIYAMOTO, JANUS, YORIKI, PAC**

![las diez caras](../imagenes/titulo.gif)

**Dos fallos** en esta rutina, comprobados en el emulador:

- **Al encender, la primera palabra solo vale si tiene 8 letras.** El juego pone toda su RAM a cero al arrancar
  (`b4:B7A7`), as&iacute; que las 8 letras de `0xE080` empiezan a 0, pero las palabras de la tabla van rellenas de
  **espacios**. Escribir `PAC.` nada m&aacute;s encender no hace nada; a la segunda s&iacute;, porque el punto, acierte o
  no, deja las 8 letras a espacios (`b4:9A99`). LUNARIAN y MIYAMOTO, que llenan las 8, funcionan a la primera.
- **El contador de letras es el puntero de la contrase&ntilde;a.** El byte `0xE07D` cuenta las letras del
  t&iacute;tulo, y la pantalla de la contrase&ntilde;a guarda en `0xE07D-0xE07E` un puntero de dos bytes que sube de
  `0xE080` a `0xE094` (`b1:B0DE`). Al volver al t&iacute;tulo tras jugar con una contrase&ntilde;a, el contador vale
  0x94 y el tope (`cp 8`) no lo para: las letras se escriben en `0xE114` y siguientes, y otra vez la primera palabra
  falla. (Comprobado poniendo en la RAM lo que deja la contrase&ntilde;a; el camino entero contrase&ntilde;a,
  partida, fin y t&iacute;tulo sale del c&oacute;digo: nadie m&aacute;s escribe `0xE07D`.)

## La prueba de sonido, en la primera pantalla

La pantalla 0x8E, la de la pir&aacute;mide donde sale Kelesis, es de la clase 7: su entrada lleva a una **prueba
de sonido** (`b4:9B11`: ESC sale, las flechas eligen del 1 al 0x41, el disparo lo toca). Se abre haciendo
**izquierda, derecha, izquierda, derecha, izquierda, derecha**, soltando entre medias (`b4:9646`). Pero al
empezar los datos de la pantalla de salida est&aacute;n a cero (`b4:B818`) y solo se cargan al cambiar de
pantalla: **hay que salir y volver**. Las m&uacute;sicas 0x06, 0x08 y 0x0C solo suenan aqu&iacute;: el juego no
las pide nunca.

![la prueba de sonido](../imagenes/sonido.gif)

## Las 73 entradas escondidas

Cada pantalla tiene una entrada (a una casa, una tienda, una cueva o la prueba de sonido) que aparece al cumplir
su condici&oacute;n (`b4:91EF`, 73 rutinas en `b4:9293`). Algunas son bromas: con **la barra espaciadora** (la
pantalla 0x88) la casa dice *"Vaya, jugar con el teclado, muy bien"*; con **arriba y abajo a la vez** (0x35)
anuncia *NEXT GAME "BLASTER BURN"*; con **RETURN** (0x63) dice *KUMIKO LOVE!*; con **diez direcciones** (0x6D)
nombra *FINAL JUSTICE, GULKAVE, GUARDIC*; con **STOP** (0x19) te ri&ntilde;e por pausar; y la de la pantalla 0x05
solo se abre si el n&uacute;mero al azar de la pantalla sale 0 (**1 de cada 65536 visitas**) y dice *"&iexcl;Qu&eacute;
suerte tienes!"* antes de llenarte el dinero.

## La pausa sin letrero

La tecla STOP pausa (`b5:BEE1`) con "PAUSE" parpadeando; con **SELECT** pulsada a la vez pausa sin el letrero.

## Todas las entradas

| Pantalla | Lleva a | Se abre |
|---|---|---|
| 0x00 | una cueva | vencer 6 sin romper ninguna roca |
| 0x01 | una tienda | romper una roca |
| 0x02 | RANDAR (te cura) | 10 espadazos cargados |
| 0x03 | una tienda | siempre (abierta) |
| 0x04 | WINKLE (la contrase&ntilde;a) | 20 espadazos |
| 0x05 | una pista | <b>suerte: 1 de cada 65536 entradas</b> |
| 0x06 | una pista | siempre (abierta) |
| 0x07 | una tienda | dar con la espada en un sitio |
| 0x08 | una tienda | dar con la espada en un sitio |
| 0x09 | una pista | dar con la espada en un sitio |
| 0x0A | una tienda | siempre (abierta) |
| 0x0B | una tienda | <b>esperar 1000 cuadros</b> |
| 0x0C | una pista | siempre (abierta) |
| 0x0D | una pista | con JESPA y sin HAIDEE |
| 0x0E | una tienda | vencer 10 |
| 0x0F | una cueva | vencer 6 |
| 0x10 | DINA (dinero por vida) | siempre (abierta) |
| 0x11 | WINKLE (la contrase&ntilde;a) | vencer 1 |
| 0x12 | una tienda | vencer 6 |
| 0x13 | una pista | sin FOTHBUS vencido, vencer 6 |
| 0x14 | una pista | siempre (abierta) |
| 0x15 | una tienda | siempre (abierta) |
| 0x16 | una pista | vencer 3 enemigos aqu&iacute; |
| 0x17 | una cueva | 10 golpes en el mismo sitio |
| 0x18 | una tienda | con JESPA vencido |
| 0x19 | una pista | <b>pulsar STOP (la pausa)</b> |
| 0x1A | una pista | vida m&aacute;xima al tope |
| 0x1B | una tienda | vencer 15 |
| 0x1C | RANDAR (te cura) | vencer 3 enemigos aqu&iacute; |
| 0x1D | una pista | <b>500 cuadros sin tocar el mando</b> |
| 0x1E | una tienda | vencer 3 enemigos aqu&iacute; |
| 0x1F | una tienda | vencer 10 |
| 0x20 | una pista | sin TALBUR |
| 0x21 | una tienda | con TALBUR vencido |
| 0x22 | DINA (dinero por vida) | 3 espadazos |
| 0x23 | una tienda | siempre (abierta) |
| 0x24 | una tienda | vencer 3 enemigos aqu&iacute; |
| 0x25 | una pista | con HAIDEE vencido |
| 0x26 | RANDAR (te cura) | ponerse en un punto exacto |
| 0x27 | una tienda | siempre (abierta) |
| 0x28 | una tienda | 10 espadazos cargados |
| 0x29 | ENNY (vida por dinero) | vencer 3 enemigos aqu&iacute; |
| 0x2A | una tienda | 10 espadazos cargados |
| 0x2B | una pista | siempre (abierta) |
| 0x2C | una tienda | dar con la espada en un sitio |
| 0x2D | una pista | 10 espadazos cargados |
| 0x2E | una pista | vida m&aacute;xima menor de 0x80 |
| 0x2F | una cueva | dar con la espada en un sitio |
| 0x30 | una tienda | vencer 3 enemigos aqu&iacute; |
| 0x31 | una pista | vencer 3 enemigos aqu&iacute; |
| 0x32 | una tienda | siempre (abierta) |
| 0x33 | una pista | con WALSO y sin JESPA |
| 0x34 | una pista | exactamente 30 espadazos y 500 cuadros quieto sin espada |
| 0x35 | una pista | <b>las teclas ARRIBA y ABAJO a la vez</b> |
| 0x36 | una pista | siempre (abierta) |
| 0x37 | una pista | menos de 50 de dinero |
| 0x38 | una pista | siempre (abierta) |
| 0x39 | ENNY (vida por dinero) | siempre (abierta) |
| 0x3A | una tienda | con CYPA vencido |
| 0x3B | ENNY (vida por dinero) | vencer 3 enemigos aqu&iacute; |
| 0x3C | una pista | dar con la espada en un sitio |
| 0x3D | RANDAR (te cura) | siempre (abierta) |
| 0x3E | WINKLE (la contrase&ntilde;a) | siempre (abierta) |
| 0x3F | una pista | con el anillo |
| 0x40 | una tienda | con WALSO vencido |
| 0x41 | una tienda | siempre (abierta) |
| 0x42 | una pista | vencer 6 |
| 0x43 | una tienda | siempre (abierta) |
| 0x44 | una pista | vencer 34 |
| 0x45 | una pista | tope de dinero de 500 o m&aacute;s |
| 0x46 | una pista | siempre (abierta) |
| 0x47 | una tienda | 15 espadazos |
| 0x48 | una tienda | 3 golpes en un sitio |
| 0x49 | una tienda | dar con la espada en un sitio |
| 0x4A | una pista | tope de dinero al m&aacute;ximo |
| 0x4B | una tienda | ponerse en un punto exacto |
| 0x4C | una pista | con JESPA y sin HAIDEE |
| 0x4D | una pista | con FOTHBUS y sin WALSO |
| 0x4E | una tienda | 3 golpes en un sitio |
| 0x4F | una tienda | vencer 6 |
| 0x50 | una pista | sin CYPA |
| 0x51 | una tienda | romper una roca concreta |
| 0x52 | una pista | siempre (abierta) |
| 0x53 | una pista | vida m&aacute;xima de 0x50 o m&aacute;s |
| 0x54 | una pista | 15 espadazos |
| 0x55 | una tienda | vencer 6 |
| 0x56 | una cueva | vencer 6 |
| 0x57 | una pista | vencer 3 enemigos aqu&iacute; |
| 0x58 | una pista | siempre (abierta) |
| 0x59 | DINA (dinero por vida) | siempre (abierta) |
| 0x5A | una tienda | romper una roca concreta |
| 0x5B | WINKLE (la contrase&ntilde;a) | siempre (abierta) |
| 0x5C | una tienda | siempre (abierta) |
| 0x5D | una pista | siempre (abierta) |
| 0x5E | RANDAR (te cura) | con JESPA vencido |
| 0x5F | una pista | vida m&aacute;xima menor de 0x80 |
| 0x60 | una tienda | con HAIDEE vencido |
| 0x61 | una pista | con el anillo |
| 0x62 | RANDAR (te cura) | siempre (abierta) |
| 0x63 | una pista | <b>la tecla RETURN</b> |
| 0x64 | WINKLE (la contrase&ntilde;a) | siempre (abierta) |
| 0x65 | ENNY (vida por dinero) | siempre (abierta) |
| 0x66 | RANDAR (te cura) | siempre (abierta) |
| 0x67 | RANDAR (te cura) | siempre (abierta) |
| 0x68 | una pista | sin DESVA vencido |
| 0x69 | una pista | con HAIDEE vencido |
| 0x6A | una cueva | dar con la espada en 7 sitios |
| 0x6B | una pista | con HAIDEE vencido |
| 0x6C | una pista | siempre (abierta) |
| 0x6D | una pista | <b>10 direcciones: der, der, izq, izq, arriba, abajo, izq, abajo, abajo, abajo</b> |
| 0x6E | una pista | con todo: anillo y las dos botas, el escudo 2, el colgante 2 y la espada 3 |
| 0x6F | una pista | siempre (abierta) |
| 0x70 | una cueva | dar con la espada en un sitio |
| 0x71 | una tienda | con FOTHBUS vencido |
| 0x72 | una pista | dar con la espada en un sitio |
| 0x73 | una cueva | los 7 cristales, 31 rocas rotas y la espada en un sitio |
| 0x74 | una tienda | con DESVA vencido |
| 0x75 | una pista | sin DESVA vencido y con las botas rojas |
| 0x76 | una tienda | vencer 1 |
| 0x77 | una tienda | siempre (abierta) |
| 0x78 | una tienda | con WALSO vencido |
| 0x79 | una pista | vencer 10 |
| 0x7A | una pista | vencer 10 |
| 0x7B | una pista | con JESPA y sin HAIDEE |
| 0x7C | una tienda | siempre (abierta) |
| 0x7D | una tienda | con FOTHBUS vencido, vencer 3 |
| 0x7E | una pista | con WALSO y sin JESPA |
| 0x7F | una tienda | siempre (abierta) |
| 0x80 | una tienda | siempre (abierta) |
| 0x81 | una pista | siempre (abierta) |
| 0x82 | una pista | siempre (abierta) |
| 0x83 | una pista | siempre (abierta) |
| 0x84 | una cueva | romper una roca concreta |
| 0x85 | una tienda | romper 5 rocas |
| 0x86 | una tienda | romper una roca concreta |
| 0x87 | una pista | dar con la espada en un sitio |
| 0x88 | una pista | <b>la barra espaciadora</b> |
| 0x89 | una tienda | siempre (abierta) |
| 0x8A | una pista | romper una roca concreta |
| 0x8B | una tienda | 500 cuadros quieto sin espada |
| 0x8C | una tienda | vencer 6 |
| 0x8D | RANDAR (te cura) | siempre (abierta) |
| 0x8E | <b>la prueba de sonido</b> | <b>izquierda, derecha, izquierda, derecha, izquierda, derecha</b> |
| 0x8F | una cueva | vencer 6 |
