; ==========================================================================
; GOLVELLIUS - Compile (1987) - MSX1 - MegaROM de 128 KB (ASCII 16 KB) - banco 7
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
linea_antigua:	equ 0x04475

; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l4b6dh:	equ 0x04b6d

; ----------------------------------------------------------------------
; DATOS cabecera: "AB", INIT 0x40B8 y la marca "IA862" en blanco
;   0x4000..0x4010  (16 bytes)

; ----------------------------------------------------------------------
; ===== la cabecera del banco 7: "AB", INIT 0x40B8, "IA862" =====
; ----------------------------------------------------------------------
DATA_cabecera:
	defb 041h,042h,0b8h,040h,049h,041h,038h,036h,032h,020h,020h,020h,020h,020h,020h,020h	; 4000  AB.@IA862

; ======================================================================
; CODIGO 0x4010..0x42ae  (670 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== los 56 vectores del banco 7 (jp): los bancos 0-6 llaman por aqui, que no se mueve =====
; ----------------------------------------------------------------------
L_4010:
	jp vdp_sin_irq		;4010   ; vdp_sin_irq: R1 = 0xC2
L_4013:
	jp a_vram		;4013   ; a_vram: copia BC bytes de HL a la VRAM DE
L_4016:
	jp borra_nombres		;4016   ; borra_nombres: la tabla de nombres
L_4019:
	jp vdp_con_irq		;4019   ; vdp_con_irq: R1 = 0xE2
L_401C:
	jp a_cueva		;401c   ; a_cueva
L_401F:
	jp despacha		;401f   ; despacha: salta a la palabra A de la tabla HL
L_4022:
	jp pinta_texto		;4022   ; pinta_texto: [VRAM][caracteres..0xFF] hasta 0xFFFF, desde HL
L_4025:
	jp lee_mando		;4025   ; lee_mando: 0xE000 = mandos 1 y 2 + cursores y espacio
L_4028:
	jp espera_cuadro		;4028   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
L_402B:
	jp velocidad		;402b   ; velocidad: E = direccion
L_402E:
	jp pinta_power		;402e   ; pinta_power: la barra POWER
L_4031:
	jp find_max		;4031   ; find_max: 0xE04E = el maximo de dinero por los bits de 0xE063-0xE064
L_4034:
	jp pinta_find		;4034   ; pinta_find: el dinero
L_4037:
	jp pinta_objetos		;4037   ; pinta_objetos: el recuadro ITEM
L_403A:
	jp en_la_zona		;403a   ; en_la_zona: la zona
L_403D:
	jp pinta_pantalla		;403d   ; pinta_pantalla: las 24x24 casillas de la RAM de
L_4040:
	jp borra_objetos		;4040   ; borra_objetos: los 32 objetos de 0xD000 a cero
L_4043:
	jp oculta_sprites		;4043   ; oculta_sprites: 0xE00B = 0 y Y = 0xD0 en el primer atributo
L_4046:
	jp llama		;4046   ; llama: como salta, pero vuelve con el banco que habia
L_4049:
	jp salta		;4049   ; salta: busca y salta a la funcion
L_404C:
	jp sonido		;404c   ; sonido: pide el sonido A
L_404F:
	jp graficos_a		;404f   ; graficos_a: los patrones de sprite y del fondo del grupo 0xE05A y los sprites de b
L_4052:
	jp limpia_24x24		;4052   ; limpia_24x24: pone a 0x20 las 24 primeras columnas de las 24 filas de la tabla de no
L_4055:
	jp pantalla_off		;4055   ; pantalla_off: R1 = 0x80
L_4058:
	jp bucle_cueva		;4058   ; bucle_cueva: como el de la zona, contando en 0xE042 y con 0xE05B
L_405B:
	jp lee_pantalla		;405b   ; lee_pantalla: copia de la VRAM las 24x24 casillas de la zona de juego
L_405E:
	jp a_la_sala_del_jefe		;405e   ; a_la_sala_del_jefe: si 0xE05A < 9
L_4061:
	jp dir_nombre		;4061   ; dir_nombre: HL = 0x3800 + B*0x20 + C
L_4064:
	jp L_4EF5		;4064
L_4067:
	jp pinta_cifras		;4067   ; pinta_cifras: HL en decimal en la VRAM DE, 5 cifras y un 0 detras
L_406A:
	jp pon_vdp		;406a   ; pon_vdp: pantalla apagada, sonido 0 y los 8 registros del VDP de b7
L_406D:
	jp vida_maxima		;406d   ; vida_maxima: 0xE022 =
L_4070:
	jp graficos_b		;4070   ; graficos_b: como graficos_a con otro juego
L_4073:
	jp bucle_jefe		;4073   ; bucle_jefe: el bucle con 0xE05B y la cuenta de 0xE042 por la velocidad de 0xD00C-0
L_4076:
	jp dir_nombre_2		;4076   ; dir_nombre_2: HL = 0x3800 + B*0x40 + C*2
L_4079:
	jp sprite		;4079   ; sprite: un sprite del objeto
L_407C:
	jp mueve		;407c   ; mueve: segun los bits de +8
L_407F:
	jp dir_ee00		;407f   ; dir_ee00: HL = 0xEE00 + B*12 + C
L_4082:
	jp sprites_b4_12		;4082   ; sprites_b4_12: b4 funcion 0x12
L_4085:
	jp sprites_b4_11		;4085   ; sprites_b4_11: igual con b4 funcion 0x11 y b4 funcion 4
L_4088:
	jp cambia_pantalla		;4088   ; cambia_pantalla: el paso de una pantalla a la de al lado
L_408B:
	jp pinta_marco		;408b   ; pinta_marco: el marco del marcador
L_408E:
	jp cambia_sprites		;408e   ; cambia_sprites: 0xE009-0xE00A <-> 0xE00B-0xE00C
L_4091:
	jp borra_objetos_2		;4091   ; borra_objetos_2: los objetos 2-27
L_4094:
	jp hijo		;4094   ; hijo: A = tipo
L_4097:
	jp golpe_jefe		;4097   ; golpe_jefe
L_409A:
	jp hacia_jugador		;409a   ; hacia_jugador: E = la direccion
L_409D:
	jp hijo_c		;409d   ; hijo_c: como hijo, con +0x1A = C
L_40A0:
	jp azar		;40a0   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
L_40A3:
	jp hacia		;40a3   ; hacia: E = la direccion
L_40A6:
	jp quita		;40a6   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
L_40A9:
	jp pinta_cristales		;40a9   ; pinta_cristales: "CRYSTAL" y un patron 0xF8 por cada bit de 0xE05F
L_40AC:
	jp pon_2_cifras		;40ac   ; pon_2_cifras: A
L_40AF:
	jp de_vram		;40af   ; de_vram: copia BC bytes de la VRAM HL a DE
L_40B2:
	jp tabla_e200		;40b2   ; tabla_e200: 0x90 punteros en 0xE200
L_40B5:
	jp abre_pantalla		;40b5   ; abre_pantalla: descomprime la pantalla 0xE017 del mundo
inicio:		; la INIT del banco 7: ganchos, ranuras, VDP, sonido, y al bucle del juego
	di			;40b8   ; sin interrupciones hasta que una rutina de la BIOS ponga `ei`
	ld sp,0f380h		;40b9   ; la pila de la BIOS
	im 1		;40bc   ; modo 1 de interrupciones (0x0038)
	ld a,0c3h		;40be   ; H.KEYI (0xFD9A) = jp 0x5258: la interrupcion del juego
	ld (0fd9ah),a		;40c0
	ld hl,05258h		;40c3
	ld (0fd9bh),hl		;40c6
	call 00138h		;40c9   ; BIOS RSLREG - Reads the primary slot register | RSLREG: la ranura del cartucho (pagina 1)...
	and 0cfh		;40cc   ; ...tambien en la pagina 2 (bits 4-5)
	ld c,a			;40ce
	add a,a			;40cf   ; * 4
	add a,a			;40d0
	and 030h		;40d1
	or c			;40d3
	call 0013bh		;40d4   ; BIOS WSLREG - Writes value to the primary slot register | WSLREG
	call pantalla_off		;40d7   ; pantalla apagada
	call borra_nombres		;40da   ; la tabla de nombres a espacios
	call borra_objetos		;40dd   ; los 32 objetos de 0xD000 a cero
	ld a,022h		;40e0   ; b1 funcion 2: prepara el sonido
	call salta		;40e2   ; b1 funcion 0x02: calla
	ld a,09bh		;40e5   ; b4 funcion 0x1B
	call salta		;40e7   ; b4 funcion 0x1B: borra_ram
	call 0013eh		;40ea   ; BIOS RDVDP - Reads VDP status register | RDVDP: borra la peticion de interrupcion pendiente
	call pon_vdp		;40ed   ; los 8 registros del VDP de b7:4339 (SCREEN 2)
	call presenta		;40f0   ; presenta: "COMPILE PRESENTS"
partida_nueva:		; el titulo y el menu (b7:4490), y empieza o continua una partida
	call titulo		;40f3   ; el titulo y el menu; vuelve con NEW GAME o CONTINUE elegido
	call vdp_sin_irq		;40f6   ; vdp_sin_irq: R1 = 0xC2
	call borra_nombres		;40f9   ; borra_nombres: la tabla de nombres
	ld a,097h		;40fc   ; b4 funcion 0x17
	call salta		;40fe   ; b4 funcion 0x17: espejos
	ld a,09ah		;4101   ; b4 funcion 0x1A
	call salta		;4103   ; b4 funcion 0x1A: empieza
	call pinta_marco		;4106   ; pinta_marco: el marco del marcador
	call vida_maxima		;4109   ; vida_maxima: 0xE022 =
	ld a,(0e022h)		;410c   ; 0xE03D = 0xE022
	ld (0e03dh),a		;410f   ; 0xE03D vida (b7:4F65)
	call pinta_power		;4112   ; pinta_power: la barra POWER
	call find_max		;4115   ; find_max: 0xE04E = el maximo de dinero por los bits de 0xE063-0xE064
	call pinta_find		;4118   ; pinta_find: el dinero
	call pinta_objetos		;411b   ; pinta_objetos: el recuadro ITEM
	call pinta_cristales		;411e   ; pinta_cristales: "CRYSTAL" y un patron 0xF8 por cada bit de 0xE05F
	ld a,(0e03ch)		;4121   ; 0xE03C distinto de 0: sigue sin la presentacion
	or a			;4124
	jr nz,L_418A		;4125
	call pantalla_off		;4127   ; pantalla_off: R1 = 0x80
	call limpia_24x24		;412a   ; limpia_24x24: pone a 0x20 las 24 primeras columnas de las 24 filas de la tabla de no
	ld hl,042aeh		;412d   ; "WELCOME]" (b7:42AE) a la VRAM 0x3988
	ld de,03988h		;4130
	ld bc,00008h		;4133
	call a_vram		;4136   ; a_vram: copia BC bytes de HL a la VRAM DE
	call vdp_con_irq		;4139   ; vdp_con_irq: R1 = 0xE2
	call pon_marcador		;413c   ; pon_marcador: los patrones del marcador
	ld a,024h		;413f   ; sonido 4 (la musica de la presentacion)
	call sonido		;4141   ; sonido 0x24
	ld b,080h		;4144   ; 0x80 cuadros de espera
L_4146:
	push bc			;4146
	call espera_cuadro		;4147   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	pop bc			;414a
	djnz L_4146		;414b
	ld a,004h		;414d   ; 0xE05A = 4
	ld (0e05ah),a		;414f   ; 0xE05A grupo de graficos (b7:499F)
	ld a,008h		;4152   ; 0xE06B = 8
	ld (0e06bh),a		;4154   ; 0xE06B jefe de la sala (b7:4834)
	ld a,0aah		;4157   ; b5 funcion 0x0A
	call salta		;4159   ; b5 funcion 0x0A: cueva_lado
	ld a,(0e049h)		;415c   ; 0xE049: 0 la primera vez
	or a			;415f
	jr nz,L_4174		;4160
	ld a,(0e022h)		;4162   ; 0xE022 vida maxima (b7:4F5B)
	ld (0e03dh),a		;4165   ; 0xE03D vida (b7:4F65)
	ld hl,(0e04eh)		;4168   ; 0xE04E tope de dinero (b7:5034)
	ld (0e050h),hl		;416b   ; 0xE050 dinero (b7:503E)
	call pinta_power		;416e   ; pinta_power: la barra POWER
	call pinta_find		;4171   ; pinta_find: el dinero
L_4174:
	call pantalla_off		;4174   ; pantalla apagada
	call limpia_24x24		;4177   ; limpia_24x24: pone a 0x20 las 24 primeras columnas de las 24 filas de la tabla de no
	ld a,060h		;417a   ; b3 funcion 0
	call salta		;417c   ; b3 funcion 0x00: fondo_mapa
	call borra_objetos		;417f   ; los objetos a cero
	call pon_marcador		;4182   ; pon_marcador: los patrones del marcador
	ld a,001h		;4185   ; 0xE0A1 = 1
	ld (0e0a1h),a		;4187
L_418A:
	call pinta_pantalla		;418a   ; coloca al jugador
	ld ix,0d000h		;418d   ; el objeto 0 (0xD000) es Kelesis: tipo 1 en Y 0xA0, X 0x60
	ld (ix+001h),0a0h		;4191   ; +0x01 Y
	ld (ix+002h),060h		;4195   ; +0x02 X
	ld (ix+000h),001h		;4199   ; +0x00 tipo
en_la_zona:		; el mundo con su musica (segun la espada) y el bucle de cada cuadro
	ld sp,0f380h		;419d   ; la pila limpia: aqui se vuelve de todo lo que acaba una zona
	call pon_marcador		;41a0   ; pon_marcador: los patrones del marcador
	ld a,(0e020h)		;41a3   ; la musica del mundo segun la ESPADA (0xE020): sin espada la 0x02, con la segunda (fuerza 2) la 0x1F, con la tercera la 0x20
	or a			;41a6
	jr nz,L_41AD		;41a7
	ld a,002h		;41a9
	jr L_41B7		;41ab
L_41AD:
	cp 002h		;41ad
	jr nz,L_41B5		;41af
	ld a,01fh		;41b1
	jr L_41B7		;41b3
L_41B5:
	ld a,020h		;41b5
L_41B7:
	call sonido		;41b7   ; la musica de la zona
	ld a,003h		;41ba   ; 0xE015 = 3
	ld (0e015h),a		;41bc
bucle_zona:		; cada cuadro: espera la interrupcion, b5 funcion 0x15, los objetos, ... hasta que 0xE06C lo corta
	call espera_cuadro		;41bf   ; espera a la interrupcion (un cuadro)
	ld a,0b5h		;41c2   ; b5 funcion 0x15
	call salta		;41c4   ; b5 funcion 0x15: pausa
	call mueve_objetos		;41c7   ; mueve los 28 objetos (tabla de tipos b7:7F03)
	call parpadeo		;41ca   ; parpadeo: cada 0x20 cuadros
	ld a,080h		;41cd   ; b4 funcion 0
	call salta		;41cf   ; b4 funcion 0x00: entradas
	ld a,(0e06ch)		;41d2   ; 0xE06C distinto de 0: Kelesis ha muerto, GAME OVER (b7:519D)
	or a			;41d5
	jp nz,game_over		;41d6   ; game_over: silencio, la vida a 0, 0x20 cuadros, sonido 0x2D, 16 trozos que salen
	jr bucle_zona		;41d9
bucle_cueva:		; como el de la zona, contando en 0xE042 y con 0xE05B (si llega a 0, al final de b7:421F)
	call espera_cuadro		;41db   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	ld a,0b5h		;41de
	call salta		;41e0   ; b5 funcion 0x15: pausa
	ld hl,(0e05bh)		;41e3   ; 0xE05B a cero: se acabo
	ld a,h			;41e6   ; HL = 0?
	or l			;41e7
	jp z,L_421F		;41e8
	call mueve_objetos		;41eb   ; mueve_objetos: la rutina de cada objeto por su tipo
	ld a,(0e06ch)		;41ee   ; 0xE06C Kelesis ha muerto (b7:41D2)
	or a			;41f1
	jp nz,game_over		;41f2   ; game_over: silencio, la vida a 0, 0x20 cuadros, sonido 0x2D, 16 trozos que salen
	ld hl,0e042h		;41f5   ; cada 16 cuadros (0xE042) b5 funcion 3 ...
	dec (hl)			;41f8
	jr z,L_4202		;41f9
	ld a,(hl)			;41fb
	cp 008h		;41fc
	jr z,L_420B		;41fe
	jr bucle_cueva		;4200
L_4202:
	ld (hl),010h		;4202
	ld a,0a3h		;4204
	call salta		;4206   ; b5 funcion 0x03: sube_fila
	jr L_4213		;4209
L_420B:
	ld a,0a1h		;420b   ; ... y a los 8, b5 funcion 1 y b7:4A66
	call salta		;420d   ; b5 funcion 0x01: fila_cueva
	call sale_enemigo		;4210   ; sale_enemigo: si 0xE053 & 0x0F no es 0, el tipo de la tabla b7
L_4213:
	ld a,0a2h		;4213   ; b5 funcion 2 y b4 funcion 0x0D
	call salta		;4215   ; b5 funcion 0x02: pinta_cueva_v
	ld a,08dh		;4218
	call salta		;421a   ; b4 funcion 0x0D: al_suelo
	jr bucle_cueva		;421d
L_421F:
	ld a,029h		;421f   ; se acabo: b1 funcion 9 (sonido) y b4 funcion 0x0F
	call salta		;4221   ; b1 funcion 0x09: sonido_40
	ld a,08fh		;4224
	call salta		;4226   ; b4 funcion 0x0F: sube_fuera
	jp a_la_sala_del_jefe		;4229   ; a_la_sala_del_jefe: si 0xE05A < 9
bucle_jefe:		; el bucle con 0xE05B y la cuenta de 0xE042 por la velocidad de 0xD00C-0xD00D
	call espera_cuadro		;422c   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	ld a,0b5h		;422f
	call salta		;4231   ; b5 funcion 0x15: pausa
	ld hl,(0e05bh)		;4234
	ld a,h			;4237   ; HL = 0?
	or l			;4238
	jp z,L_4288		;4239
	call mueve_objetos		;423c   ; mueve_objetos: la rutina de cada objeto por su tipo
	ld a,(0e06ch)		;423f   ; 0xE06C Kelesis ha muerto (b7:41D2)
	or a			;4242
	jp nz,game_over		;4243   ; game_over: silencio, la vida a 0, 0x20 cuadros, sonido 0x2D, 16 trozos que salen
	ld a,(0e052h)		;4246   ; 0xE052 = 0: nada que hacer este cuadro
	or a			;4249
	jr z,bucle_jefe		;424a
	ld hl,0e042h		;424c
	ld a,(0d00dh)		;424f   ; A = 0xD00C-0xD00D / 16 (velocidad del objeto 0)
	rrca			;4252   ; los 4 bits altos abajo (/ 16)
	rrca			;4253
	rrca			;4254
	rrca			;4255
	and 00fh		;4256
	ld b,a			;4258
	ld a,(0d00ch)		;4259
	add a,a			;425c   ; * 16
	add a,a			;425d
	add a,a			;425e
	add a,a			;425f
	or b			;4260
	ld b,(hl)			;4261   ; 0xE042 += A: con acarreo...
	add a,b			;4262
	ld (hl),a			;4263
	xor b			;4264
	rla			;4265
	jr nc,bucle_jefe		;4266   ; ...sin acarreo, otro cuadro
	rl b		;4268
	jr nc,L_4276		;426a
	ld a,0a9h		;426c
	call salta		;426e   ; b5 funcion 0x09: avanza_columna
	call baja_objetos		;4271   ; baja_objetos: resta 8 a la Y de los objetos 1-27
	jr L_4281		;4274
L_4276:
	ld a,0a8h		;4276
	call salta		;4278   ; b5 funcion 0x08: columna_cueva
	call baja_objetos		;427b   ; baja_objetos: resta 8 a la Y de los objetos 1-27
	call sale_enemigo_2		;427e   ; sale_enemigo_2: con el 0xE053 de antes
L_4281:
	ld a,0a7h		;4281
	call salta		;4283   ; b5 funcion 0x07: pinta_cueva_l
	jr bucle_jefe		;4286
L_4288:
	ld a,029h		;4288
	call salta		;428a   ; b1 funcion 0x09: sonido_40
	ld a,090h		;428d
	call salta		;428f   ; b4 funcion 0x10: anda_derecha
	jp a_la_sala_del_jefe		;4292   ; a_la_sala_del_jefe: si 0xE05A < 9
bucle_espera:		; solo los objetos hasta que 0xE06C lo corta; 0xE0A2 = 1
	call espera_cuadro		;4295   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	ld a,0b5h		;4298
	call salta		;429a   ; b5 funcion 0x15: pausa
	call mueve_objetos		;429d   ; mueve_objetos: la rutina de cada objeto por su tipo
	ld a,(0e06ch)		;42a0   ; 0xE06C Kelesis ha muerto (b7:41D2)
	or a			;42a3
	jr z,bucle_espera		;42a4
	ld a,001h		;42a6
	ld (0e0a2h),a		;42a8
	jp game_over		;42ab   ; game_over: silencio, la vida a 0, 0x20 cuadros, sonido 0x2D, 16 trozos que salen

; ----------------------------------------------------------------------
; DATOS txt_welcome: "WELCOME]" en el juego de caracteres del juego
;   0x42ae..0x42b6  (8 bytes)
DATA_txt_welcome:
	defb 057h,045h,04ch,043h,04fh,04dh,045h,05dh	; 42ae  WELCOME]

; ======================================================================
; CODIGO 0x42b6..0x4339  (131 bytes)
; ======================================================================


espera_cuadro:		; espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	ld a,(0e002h)		;42b6   ; 0xE002: cuadros contados por la interrupcion
	cp 001h		;42b9
	jr c,espera_cuadro		;42bb
	xor a			;42bd   ; a cero
	ld (0e002h),a		;42be   ; 0xE002 cuadros de la interrupcion (b7:525D)
	ret			;42c1
pon_vdp:		; pantalla apagada, sonido 0 y los 8 registros del VDP de b7:4339
	call vdp_sin_irq		;42c2   ; vdp_sin_irq: R1 = 0xC2
	ld a,020h		;42c5   ; b1 funcion 0
	call salta		;42c7   ; b1 funcion 0x00: calla_todo
	call 0013eh		;42ca   ; BIOS RDVDP - Reads VDP status register | borra la peticion de interrupcion
	ld hl,04339h		;42cd   ; la lista
	ld c,000h		;42d0   ; desde el registro 0
	ld b,008h		;42d2   ; los 8
L_42D4:
	push bc			;42d4
	ld b,(hl)			;42d5
	call 00047h		;42d6   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop bc			;42d9
	inc c			;42da
	inc hl			;42db
	djnz L_42D4		;42dc
	ld a,060h		;42de   ; b3 funcion 0 y vuelve
	jp salta		;42e0   ; b3 funcion 0x00: fondo_mapa
pon_marcador:		; los patrones del marcador (b2 0x80C9) a la VRAM 0x1860
	call vdp_sin_irq		;42e3   ; vdp_sin_irq: R1 = 0xC2
	ld a,041h		;42e6   ; b2 funcion 1 (0x41) por 0x472A: HL = los graficos
	call busca		;42e8   ; b2 funcion 0x01 (HL = su puntero)
	ld de,01860h		;42eb   ; 0x380 bytes a la VRAM 0x1860
	ld bc,00380h		;42ee
	call a_vram		;42f1   ; a_vram: copia BC bytes de HL a la VRAM DE
	jp vdp_con_irq		;42f4   ; vdp_con_irq: R1 = 0xE2
borra_nombres:		; la tabla de nombres (0x3800) a 0x20
	ld hl,03800h		;42f7
	ld bc,00300h		;42fa
	ld a,020h		;42fd
	call 00056h		;42ff   ; BIOS FILVRM - Fills VRAM with value
	ret			;4302
borra_objetos_2:		; los objetos 2-27 (0xD060, 0x1A) a cero
	ld hl,0d060h		;4303
	ld b,01ah		;4306
	jr L_430F		;4308
borra_objetos:		; los 32 objetos de 0xD000 a cero: tipo 0, Y 0xF0, lo demas 0
	ld hl,0d000h		;430a   ; 0xD000 Kelesis (objeto 0)
	ld b,020h		;430d
L_430F:
	ld (hl),000h		;430f   ; +0: tipo 0 (libre)
	inc hl			;4311
	ld a,02eh		;4312   ; 0x2E bytes mas
	ld (hl),0f0h		;4314   ; +1: Y = 0xF0, fuera de la pantalla
L_4316:
	inc hl			;4316
	ld (hl),000h		;4317   ; +2..+0x2F a 0
	dec a			;4319
	jr nz,L_4316		;431a
	inc hl			;431c
	djnz L_430F		;431d   ; el siguiente objeto (0x30 bytes)
	xor a			;431f   ; 0xE01B y 0xE047 a 0
	ld (0e01bh),a		;4320   ; 0xE01B sprites en uso (b7:575B)
	ld (0e047h),a		;4323   ; 0xE047 enemigos en pantalla (b7:4A46)
	ret			;4326
oculta_sprites:		; 0xE00B = 0 y Y = 0xD0 en el primer atributo: ningun sprite
	xor a			;4327
	ld (0e00bh),a		;4328   ; 0xE00B bytes de sprites a volcar (b7:527E)
	call vdp_sin_irq		;432b   ; vdp_sin_irq: R1 = 0xC2
	ld a,0d0h		;432e
	ld hl,03b00h		;4330
	call 0004dh		;4333   ; BIOS WRTVRM - Writes data in VRAM
	jp vdp_con_irq		;4336   ; vdp_con_irq: R1 = 0xE2

; ----------------------------------------------------------------------
; DATOS regs_vdp: los 8 registros: SCREEN 2, sprites de 16x16 ampliados,
;   nombres 0x3800, colores 0x2000, patrones 0x0000, atributos 0x3B00, sprites
;   0x1800, borde 1
;   0x4339..0x4341  (8 bytes)
DATA_regs_vdp:
	defb 002h,082h,00eh,0ffh,003h,076h,003h,001h	; 4339  .....v..

; ======================================================================
; CODIGO 0x4341..0x4410  (207 bytes)
; ======================================================================


vdp_sin_irq:		; R1 = 0xC2: pantalla encendida, sin interrupcion
	ld bc,0c201h		;4341
	jp 00047h		;4344   ; BIOS WRTVDP - Writes data in the VDP-register
vdp_con_irq:		; R1 = 0xE2: pantalla encendida, con interrupcion
	ld bc,0e201h		;4347
	jp 00047h		;434a   ; BIOS WRTVDP - Writes data in the VDP-register
pantalla_off:		; R1 = 0x80: pantalla apagada
	ld bc,08001h		;434d
	jp 00047h		;4350   ; BIOS WRTVDP - Writes data in the VDP-register
lee_mando:		; 0xE000 = mandos 1 y 2 + cursores y espacio (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo); 0xE001 = la direccion
	call vdp_sin_irq		;4353   ; sin interrupcion mientras se lee el PSG
	ld a,00fh		;4356   ; PSG 15 = 0x8F: el mando 1
	ld e,08fh		;4358
	call 00093h		;435a   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;435d   ; PSG 14: sus botones y direcciones
	call 00096h		;435f   ; BIOS RDPSG - Reads value from PSG-register
	ld hl,0e000h		;4362   ; a 0xE000
	ld (hl),a			;4365
	ld a,00fh		;4366   ; PSG 15 = 0xCF: el mando 2
	ld e,0cfh		;4368
	call 00093h		;436a   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;436d
	call 00096h		;436f   ; BIOS RDPSG - Reads value from PSG-register
	and (hl)			;4372   ; los dos juntos (un bit a 0 en cualquiera vale)
	ld (hl),a			;4373
	bit 5,a		;4374   ; el boton B tambien dispara
	jr nz,L_437A		;4376
	res 4,(hl)		;4378
L_437A:
	ld a,008h		;437a   ; la fila 8 del teclado
	call 00141h		;437c   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;437f   ; espacio = disparo
	jr nz,L_4385		;4381
	res 4,(hl)		;4383
L_4385:
	bit 5,a		;4385   ; arriba
	jr nz,L_438B		;4387
	res 0,(hl)		;4389
L_438B:
	bit 6,a		;438b   ; abajo
	jr nz,L_4391		;438d
	res 1,(hl)		;438f
L_4391:
	bit 4,a		;4391   ; izquierda
	jr nz,L_4397		;4393
	res 2,(hl)		;4395
L_4397:
	bit 7,a		;4397   ; derecha
	jr nz,L_439D		;4399
	res 3,(hl)		;439b
L_439D:
	ld c,(hl)			;439d   ; C = 0xE000
	ld a,004h		;439e   ; A = 4, quieto
	bit 0,c		;43a0
	jr nz,L_43A6		;43a2
	add a,001h		;43a4   ; arriba: +1
L_43A6:
	bit 1,c		;43a6
	jr nz,L_43AC		;43a8
	sub 001h		;43aa   ; abajo: -1
L_43AC:
	bit 2,c		;43ac
	jr nz,L_43B2		;43ae
	sub 003h		;43b0   ; izquierda: -3
L_43B2:
	bit 3,c		;43b2
	jr nz,L_43B8		;43b4
	add a,003h		;43b6   ; derecha: +3
L_43B8:
	ld (0e001h),a		;43b8   ; 0xE001: 1-9 como un teclado numerico de lado (4 quieto)
	jp vdp_con_irq		;43bb   ; vdp_con_irq: R1 = 0xE2
despacha:		; salta a la palabra A de la tabla HL (vector 0x401F)
	add a,a			;43be   ; el indice por 2
	ld e,a			;43bf   ; DE = A
	ld d,000h		;43c0
	add hl,de			;43c2   ; HL = la entrada
	ld e,(hl)			;43c3   ; la palabra...
	inc hl			;43c4
	ld d,(hl)			;43c5
	ex de,hl			;43c6   ; ...en HL
	or a			;43c7
	jp (hl)			;43c8   ; al destino, con A = 0 (or a: sin acarreo)
pon_2_cifras:		; A (0-99) en decimal en la VRAM HL; la decena 0 en blanco (0xF0); A = 0xFF pinta los patrones 0x3A-0x3C
	cp 0ffh		;43c9
	jr z,L_43EB		;43cb
	ld c,0ffh		;43cd   ; C = decenas
	ld b,00ah		;43cf
L_43D1:
	sub b			;43d1   ; resta 10 hasta pasarse
	inc c			;43d2
	jr nc,L_43D1		;43d3
	add a,b			;43d5   ; B = unidades
	ld b,a			;43d6
	ld a,c			;43d7
	or a			;43d8
	call z,cifra_blanca		;43d9   ; decena 0: en blanco
	add a,030h		;43dc   ; la cifra (0x30 = '0')
	call 0004dh		;43de   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;43e1
	ld a,030h		;43e2
	add a,b			;43e4
	jp 0004dh		;43e5   ; BIOS WRTVRM - Writes data in VRAM | las unidades
cifra_blanca:		; A = 0xF0 (0xF0 + 0x30 = 0x20, espacio)
	ld a,0f0h		;43e8
	ret			;43ea
L_43EB:
	call 00053h		;43eb   ; BIOS SETWRT - Enables VDP to write | A = 0xFF: los tres patrones 0x3A, 0x3B, 0x3C
	ld a,(00007h)		;43ee   ; C = el puerto del VDP
	ld c,a			;43f1   ; en C
	ld a,03ah		;43f2   ; los patrones 0x3A, 0x3B y 0x3C seguidos
	out (c),a		;43f4
	inc a			;43f6
	ex (sp),hl			;43f7   ; espera para el VDP
	ex (sp),hl			;43f8
	out (c),a		;43f9
	inc a			;43fb
	ex (sp),hl			;43fc   ; espera para el VDP
	ex (sp),hl			;43fd
	out (c),a		;43fe
	ret			;4400
L_4401:
	call 00053h		;4401   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;4404   ; el puerto de escritura del VDP (0x98)
	ld c,a			;4407   ; en C
L_4408:
	ld a,020h		;4408
	nop			;440a
	out (c),a		;440b
	djnz L_4408		;440d
	ret			;440f

; ----------------------------------------------------------------------
; DATOS ret_de_mas: un ret de mas detras de b7:440F (la rutina sin uso de
;   0x4401): nadie llega
;   0x4410..0x4411  (1 bytes)
DATA_ret_de_mas:
	defb 0c9h	; 4410

; ======================================================================
; CODIGO 0x4411..0x457d  (364 bytes)
; ======================================================================


L_4411:
	call azar		;4411   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	and 07fh		;4414
	add a,024h		;4416
	ret			;4418
azar:		; un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,r		;4419
	ld hl,(0e006h)		;441b   ; 0xE006 semilla del azar (b7:4419)
	add a,h			;441e
	ld h,a			;441f
	add a,l			;4420
	ld l,h			;4421
	ld h,a			;4422
	rlc h		;4423
	rrc l		;4425
	ld (0e006h),hl		;4427   ; 0xE006 semilla del azar (b7:4419)
	ret			;442a
a_vram:		; copia BC bytes de HL a la VRAM DE (vector 0x4013)
	ex de,hl			;442b
	call 00053h		;442c   ; BIOS SETWRT - Enables VDP to write | SETWRT con DE
	ex de,hl			;442f
	ld e,c			;4430   ; DE = la cuenta
	ld d,b			;4431
	ld a,(00007h)		;4432   ; C = el puerto de datos del VDP
	ld c,a			;4435   ; en C
L_4436:
	outi		;4436   ; un byte
	dec de			;4438
	ld a,d			;4439   ; DE = 0?
	or e			;443a
	jp nz,L_4436		;443b   ; hasta BC
	ret			;443e
de_vram:		; copia BC bytes de la VRAM HL a DE
	call 00050h		;443f   ; BIOS SETRD - Enables VDP to read | SETRD
	ex de,hl			;4442
	ld e,c			;4443
	ld d,b			;4444
	ld a,(00006h)		;4445   ; C = el puerto de datos del VDP (lectura)
	ld c,a			;4448   ; en C
L_4449:
	ini		;4449   ; un byte de la VRAM
	dec de			;444b   ; hasta BC
	ld a,d			;444c   ; DE = 0?
	or e			;444d
	jp nz,L_4449		;444e
	ret			;4451
texto_antiguo:		; SIN USO: como pinta_texto ([VRAM][texto 0xFF]... hasta 0xFFFF); nadie la llama
	call vdp_sin_irq		;4452   ; vdp_sin_irq: R1 = 0xC2
L_4455:
	ld e,(hl)			;4455   ; la VRAM
	inc hl			;4456
	ld d,(hl)			;4457
	inc hl			;4458
	ld a,d			;4459   ; 0xFFFF: se acabo
	and e			;445a
	cp 0ffh		;445b
	jp z,vdp_con_irq		;445d   ; vdp_con_irq: R1 = 0xE2
	ex de,hl			;4460   ; SETWRT
	call 00053h		;4461   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;4464   ; el puerto de escritura del VDP (0x98)
	ld c,a			;4467   ; en C
L_4468:
	ld a,(de)			;4468   ; la letra; 0xFF acaba la linea
	cp 0ffh		;4469
	jr z,L_4472		;446b
	out (c),a		;446d
	inc de			;446f
	jr L_4468		;4470
L_4472:
	ex de,hl			;4472   ; la linea siguiente
	inc hl			;4473
	jr L_4455		;4474
	call vdp_sin_irq		;4476   ; vdp_sin_irq: R1 = 0xC2
	ld e,(hl)			;4479   ; DE = la palabra de (HL)
	inc hl			;447a
	ld d,(hl)			;447b
	inc hl			;447c
	ex de,hl			;447d   ; SETWRT
	call 00053h		;447e   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;4481   ; el puerto de escritura del VDP (0x98)
	ld c,a			;4484   ; en C
L_4485:
	ld a,(de)			;4485   ; la letra; 0xFF acaba
	cp 0ffh		;4486
	jp z,vdp_con_irq		;4488   ; vdp_con_irq: R1 = 0xE2
	out (c),a		;448b   ; a la VRAM
	inc de			;448d
	jr L_4485		;448e
titulo:		; el titulo, la espera del disparo y el menu NEW GAME / CONTINUE
	ld a,022h		;4490   ; b1 funcion 2: silencio
	call salta		;4492   ; b1 funcion 0x02: calla
	call oculta_sprites		;4495   ; sin sprites
	call borra_objetos		;4498   ; sin objetos
	ld a,004h		;449b   ; sonido 4: la musica del titulo (por b7:4758, A' = 4)
	call sonido		;449d   ; sonido 0x04
	call L_4055		;44a0   ; pantalla apagada
	ld hl,03b00h		;44a3   ; los 5 primeros atributos fuera (Y = 0xD0)
	ld bc,00005h		;44a6
	ld a,0d0h		;44a9
	call 00056h		;44ab   ; BIOS FILVRM - Fills VRAM with value
	ld a,002h		;44ae   ; b0 funcion 2: el dibujo del titulo
	call salta		;44b0   ; b0 funcion 0x02: pinta_titulo
titulo_espera:		; cada cuadro b4 funcion 0x19 y el mando, hasta el disparo
	call espera_cuadro		;44b3   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	ld a,099h		;44b6   ; b4 funcion 0x19, cada cuadro del titulo
	call salta		;44b8   ; b4 funcion 0x19: titulo_teclas
	call lee_mando		;44bb   ; lee_mando: 0xE000 = mandos 1 y 2 + cursores y espacio
	ld a,(0e000h)		;44be   ; disparo (bit 4 a 0)?
	bit 4,a		;44c1
	jr nz,titulo_espera		;44c3
	call espera_cuadro		;44c5   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call vdp_sin_irq		;44c8   ; sin interrupcion
	ld hl,01100h		;44cb   ; VRAM 0x1100: 8 bytes a 0
	ld bc,00008h		;44ce
	xor a			;44d1
	call 00056h		;44d2   ; BIOS FILVRM - Fills VRAM with value
	ld hl,03a00h		;44d5   ; VRAM 0x3A00: los nombres de las filas 16-23 a espacios
	ld bc,00100h		;44d8
	ld a,020h		;44db
	call 00056h		;44dd   ; BIOS FILVRM - Fills VRAM with value
	call vdp_con_irq		;44e0   ; vdp_con_irq: R1 = 0xE2
	call espera_cuadro		;44e3   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call vdp_sin_irq		;44e6   ; vdp_sin_irq: R1 = 0xC2
	ld a,066h		;44e9   ; b3 funcion 6 (0x66) por 0x472A: unos patrones
	call busca		;44eb   ; b3 funcion 0x06 (HL = su puntero)
	ld de,01000h		;44ee   ; 0x800 bytes a la VRAM 0x1000
	ld bc,00800h		;44f1
	call a_vram		;44f4   ; a_vram: copia BC bytes de HL a la VRAM DE
	call vdp_con_irq		;44f7   ; vdp_con_irq: R1 = 0xE2
	call espera_cuadro		;44fa   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call vdp_sin_irq		;44fd   ; vdp_sin_irq: R1 = 0xC2
	ld a,067h		;4500   ; b3 funcion 7 (0x67) por 0x472A: mas patrones
	call busca		;4502   ; b3 funcion 0x07 (HL = su puntero)
	ld de,03000h		;4505   ; 0x800 bytes a la VRAM 0x3000
	ld bc,00800h		;4508
	call a_vram		;450b   ; a_vram: copia BC bytes de HL a la VRAM DE
	call vdp_con_irq		;450e   ; vdp_con_irq: R1 = 0xE2
	call espera_cuadro		;4511   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	ld hl,0457dh		;4514   ; el menu: NEW GAME / CONTINUE (b7:457D)
	call pinta_texto		;4517   ; pinta_texto: [VRAM][caracteres..0xFF] hasta 0xFFFF, desde HL
	ld a,001h		;451a   ; 0xE075 = 1: el disparo tiene que soltarse antes
	ld (0e075h),a		;451c   ; 0xE075 el disparo se ha soltado (b7:451A)
menu_1:		; NEW GAME o CONTINUE: arriba/abajo mueve la flecha (0xE078), el disparo elige
	call espera_cuadro		;451f   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call lee_mando		;4522   ; lee_mando: 0xE000 = mandos 1 y 2 + cursores y espacio
	ld a,(0e001h)		;4525   ; abajo (0xE001 = 3): CONTINUE
	cp 003h		;4528
	jr nz,L_4533		;452a
	ld a,001h		;452c
	ld (0e078h),a		;452e   ; 0xE078 opcion del menu 1 (b7:451F)
	jr L_4548		;4531
L_4533:
	ld a,(0e001h)		;4533   ; arriba (5): NEW GAME
	cp 005h		;4536
	jr nz,L_4540		;4538
	xor a			;453a
	ld (0e078h),a		;453b   ; 0xE078 opcion del menu 1 (b7:451F)
	jr L_4548		;453e
L_4540:
	ld a,(0e000h)		;4540   ; disparo?
	bit 4,a		;4543
	jp z,L_4558		;4545
L_4548:
	xor a			;4548   ; suelto: 0xE075 = 0
	ld (0e075h),a		;4549   ; 0xE075 el disparo se ha soltado (b7:451A)
L_454C:
	call vdp_sin_irq		;454c   ; vdp_sin_irq: R1 = 0xC2
	ld a,(0e078h)		;454f   ; la flecha en la opcion 0xE078
	call pon_flecha		;4552   ; pon_flecha: A = 0
	jp menu_1		;4555   ; menu_1: NEW GAME o CONTINUE
L_4558:
	ld a,(0e075h)		;4558   ; el disparo cuenta solo si se habia soltado
	or a			;455b
	jr nz,L_454C		;455c
	inc a			;455e
	ld (0e075h),a		;455f   ; 0xE075 el disparo se ha soltado (b7:451A)
	xor a			;4562   ; 0xE03C = 0
	ld (0e03ch),a		;4563
	ld a,(0e078h)		;4566   ; CONTINUE: al segundo menu
	or a			;4569
	jp nz,menu_2		;456a   ; menu_2: LAST GAME CONTINUE o PASSWORD CONTINUE
	call vdp_sin_irq		;456d   ; NEW GAME: pantalla en blanco...
	call borra_nombres		;4570   ; borra_nombres: la tabla de nombres
	call vdp_con_irq		;4573   ; vdp_con_irq: R1 = 0xE2
	xor a			;4576   ; ...0xE0A1 = 0 y los registros del VDP; vuelve a b7:40F6
	ld (0e0a1h),a		;4577
	jp pon_vdp		;457a   ; pon_vdp: pantalla apagada, sonido 0 y los 8 registros del VDP de b7

; ----------------------------------------------------------------------
; DATOS txt_menu_1: [VRAM 0x3A2C]"NEW GAME" [0x3A6C]"CONTINUE" [0x3ACC] los
;   patrones 0x21-0x28 (COMPILE); 0xFFFF acaba
;   0x457d..0x45a0  (35 bytes)
DATA_txt_menu_1:
	defb 02ch,03ah,04eh,045h,057h,020h,047h,041h,04dh,045h,0ffh,06ch,03ah,043h,04fh,04eh	; 457d  ,:NEW GAME.l:CON
	defb 054h,049h,04eh,055h,045h,0ffh,0cch,03ah,021h,022h,023h,024h,025h,026h,027h,028h	; 458d  TINUE..:!"#$%&'(
	defb 0ffh,0ffh,0ffh	; 459d

; ======================================================================
; CODIGO 0x45a0..0x4609  (105 bytes)
; ======================================================================


menu_2:		; LAST GAME CONTINUE o PASSWORD CONTINUE (0xE079)
	ld hl,04609h		;45a0   ; el texto de b7:4609
	call pinta_texto		;45a3   ; pinta_texto: [VRAM][caracteres..0xFF] hasta 0xFFFF, desde HL
L_45A6:
	call espera_cuadro		;45a6   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call lee_mando		;45a9   ; lee_mando: 0xE000 = mandos 1 y 2 + cursores y espacio
	ld a,(0e001h)		;45ac   ; abajo: PASSWORD CONTINUE
	cp 003h		;45af
	jr nz,L_45BA		;45b1
	ld a,001h		;45b3
	ld (0e079h),a		;45b5   ; 0xE079 opcion del menu 2 (b7:45A0)
	jr L_45FD		;45b8
L_45BA:
	cp 005h		;45ba   ; arriba: LAST GAME CONTINUE
	jr nz,L_45C4		;45bc
	xor a			;45be
	ld (0e079h),a		;45bf   ; 0xE079 opcion del menu 2 (b7:45A0)
	jr L_45FD		;45c2
L_45C4:
	ld a,(0e000h)		;45c4   ; disparo? si no, 0xE075 = 0 (soltado)
	bit 4,a		;45c7
	jr z,L_45D1		;45c9
	xor a			;45cb
	ld (0e075h),a		;45cc   ; 0xE075 el disparo se ha soltado (b7:451A)
	jr L_45FD		;45cf
L_45D1:
	ld a,(0e075h)		;45d1   ; solo si se habia soltado
	or a			;45d4
	jr nz,L_45FD		;45d5
	call vdp_sin_irq		;45d7   ; vdp_sin_irq: R1 = 0xC2
	call borra_nombres		;45da   ; borra_nombres: la tabla de nombres
	call vdp_con_irq		;45dd   ; vdp_con_irq: R1 = 0xE2
	xor a			;45e0   ; 0xE06C = 0
	ld (0e06ch),a		;45e1   ; 0xE06C Kelesis ha muerto (b7:41D2)
	ld a,(0e079h)		;45e4   ; PASSWORD CONTINUE: 0xE0A1 = 1 y b1 funcion 7 (0x27): la pantalla de la contrasena
	or a			;45e7
	jr z,L_45F4		;45e8
	ld a,001h		;45ea
	ld (0e0a1h),a		;45ec
	ld a,027h		;45ef
	jp salta		;45f1   ; b1 funcion 0x07: pide_contrasena
L_45F4:
	ld a,(0e0a1h)		;45f4   ; LAST GAME CONTINUE: 0xE03C = 0xE0A1 y los registros del VDP
	ld (0e03ch),a		;45f7
	jp pon_vdp		;45fa   ; pon_vdp: pantalla apagada, sonido 0 y los 8 registros del VDP de b7
L_45FD:
	call vdp_sin_irq		;45fd   ; vdp_sin_irq: R1 = 0xC2
	ld a,(0e079h)		;4600   ; la flecha
	call pon_flecha		;4603   ; pon_flecha: A = 0
	jp L_45A6		;4606

; ----------------------------------------------------------------------
; DATOS txt_menu_2: [VRAM 0x3A2C]"LAST GAME CONTINUE" [0x3A6C]"PASSWORD
;   CONTINUE"; 0xFFFF acaba
;   0x4609..0x4634  (43 bytes)
DATA_txt_menu_2:
	defb 02ch,03ah,04ch,041h,053h,054h,020h,047h,041h,04dh,045h,020h,043h,04fh,04eh,054h	; 4609  ,:LAST GAME CONT
	defb 049h,04eh,055h,045h,0ffh,06ch,03ah,050h,041h,053h,053h,057h,04fh,052h,044h,020h	; 4619  INUE.l:PASSWORD
	defb 043h,04fh,04eh,054h,049h,04eh,055h,045h,0ffh,0ffh,0ffh	; 4629  CONTINUE...

; ======================================================================
; CODIGO 0x4634..0x4699  (101 bytes)
; ======================================================================


pon_flecha:		; A = 0: la flecha (patron 0x1A) en la fila de 0x3A2A y espacio en 0x3A6A; si no, al reves
	or a			;4634
	jr nz,L_464A		;4635
	ld hl,03a2ah		;4637
	ld a,01ah		;463a
	call 0004dh		;463c   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,03a6ah		;463f
	ld a,020h		;4642
	call 0004dh		;4644   ; BIOS WRTVRM - Writes data in VRAM
	jp vdp_con_irq		;4647   ; vdp_con_irq: R1 = 0xE2
L_464A:
	ld hl,03a2ah		;464a
	ld a,020h		;464d
	call 0004dh		;464f   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,03a6ah		;4652
	ld a,01ah		;4655
	call 0004dh		;4657   ; BIOS WRTVRM - Writes data in VRAM
	jp vdp_con_irq		;465a   ; vdp_con_irq: R1 = 0xE2
presenta:		; "COMPILE PRESENTS" (b7:4699) con el sonido 0x1D, 0x80 cuadros o hasta el disparo
	call vdp_sin_irq		;465d   ; vdp_sin_irq: R1 = 0xC2
	call limpia_24x24		;4660   ; la pantalla a espacios
	ld de,0396ch		;4663   ; los patrones 0x21-0x28 (el logo) en 0x396C
	ld hl,04699h		;4666
	ld bc,00008h		;4669
	call a_vram		;466c   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld de,039a8h		;466f   ; "COMPILE PRESENTS" en 0x39A8
	ld hl,046a1h		;4672
	ld bc,00010h		;4675
	call a_vram		;4678   ; a_vram: copia BC bytes de HL a la VRAM DE
	call vdp_con_irq		;467b   ; vdp_con_irq: R1 = 0xE2
	ld a,01dh		;467e   ; sonido 0x1D
	call sonido		;4680   ; sonido 0x1D
	ld b,080h		;4683   ; 0x80 cuadros...
L_4685:
	push bc			;4685
	call espera_cuadro		;4686   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call lee_mando		;4689   ; lee_mando: 0xE000 = mandos 1 y 2 + cursores y espacio
	ld a,(0e000h)		;468c   ; ...o hasta el disparo
	bit 4,a		;468f
	jr z,L_4697		;4691
	pop bc			;4693
	djnz L_4685		;4694
	ret			;4696
L_4697:
	pop bc			;4697
	ret			;4698

; ----------------------------------------------------------------------
; DATOS txt_presenta: los patrones 0x21-0x28 (el logo de Compile) y "COMPILE
;   PRESENTS"
;   0x4699..0x46b1  (24 bytes)
DATA_txt_presenta:
	defb 021h,022h,023h,024h,025h,026h,027h,028h,043h,04fh,04dh,050h,049h,04ch,045h,020h	; 4699  !"#$%&'(COMPILE
	defb 050h,052h,045h,053h,045h,04eh,054h,053h	; 46a9  PRESENTS

; ======================================================================
; CODIGO 0x46b1..0x4a78  (967 bytes)
; ======================================================================


dir_nombre:		; HL = 0x3800 + B*0x20 + C: la VRAM de la columna C, fila B de la tabla de nombres
	inc b			;46b1
	ld hl,037e0h		;46b2
	ld de,00020h		;46b5
L_46B8:
	add hl,de			;46b8
	djnz L_46B8		;46b9
	add hl,bc			;46bb
	ret			;46bc
dir_ee00:		; HL = 0xEE00 + B*12 + C
	ld a,b			;46bd
	add a,a			;46be   ; B * 4...
	add a,a			;46bf
	ld b,a			;46c0
	add a,a			;46c1   ; ...* 3 = B * 12
	add a,b			;46c2
	add a,c			;46c3   ; + C
	ld l,a			;46c4   ; HL = A
	ld h,000h		;46c5
	ld bc,0ee00h		;46c7   ; + 0xEE00
	add hl,bc			;46ca
	ret			;46cb
dir_nombre_2:		; HL = 0x3800 + B*0x40 + C*2 (casillas de 2x2)
	ld a,c			;46cc
	add a,a			;46cd   ; C * 2
	ld c,a			;46ce
	inc b			;46cf
	ld de,00040h		;46d0   ; de 0x40 en 0x40 (dos filas)
	ld hl,037c0h		;46d3
L_46D6:
	add hl,de			;46d6
	djnz L_46D6		;46d7
	add hl,bc			;46d9
	ret			;46da
objeto_libre:		; HL = el primer objeto libre (tipo 0) de los 23 de 0xD060; acarreo si no hay
	ld b,017h		;46db
	ld de,00030h		;46dd
	ld hl,0d060h		;46e0
L_46E3:
	ld a,(hl)			;46e3   ; tipo 0: libre
	or a			;46e4
	ret z			;46e5
	add hl,de			;46e6   ; la siguiente ficha
	djnz L_46E3		;46e7
	scf			;46e9   ; ninguna libre: acarreo
	ret			;46ea
parpadeo:		; cada 0x20 cuadros (0xE040) alterna 0xE046 y pinta 0xE044/0xE045 por b7:4AB8
	ld hl,0e040h		;46eb
	dec (hl)			;46ee   ; cuenta 0x20 cuadros
	ret nz			;46ef
	ld (hl),020h		;46f0
	ld a,(0e046h)		;46f2   ; alterna 0 / 1
	xor 001h		;46f5
	ld (0e046h),a		;46f7
	ld e,a			;46fa   ; DE = A
	ld d,000h		;46fb
	ld hl,0e044h		;46fd   ; el tipo de 0xE044 o 0xE045
	add hl,de			;4700
	or a			;4701
	ld a,(hl)			;4702
	jp sale_tipo_3		;4703   ; sale_tipo_3: un objeto de tipo 3 con +0x1A = A en una casilla libre al azar del map
tabla_e200:		; 0x90 punteros en 0xE200: el principio de cada registro de b2 funcion 0x10 (el primer byte de cada uno es su largo); deja el banco 4
	ld a,050h		;4706
	call busca		;4708   ; b2 funcion 0x10 (0x50) por 0x472A
	ex de,hl			;470b
	ld hl,0e200h		;470c
	ld b,090h		;470f   ; 0x90 registros
L_4711:
	push bc			;4711
	ld a,(de)			;4712   ; A = su largo
	inc de			;4713
	ld (hl),e			;4714   ; su direccion (la de despues del largo) a la tabla
	inc hl			;4715
	ld (hl),d			;4716
	inc hl			;4717
	ex de,hl			;4718   ; DE += el largo: el siguiente
	ld b,000h		;4719
	ld c,a			;471b
	add hl,bc			;471c
	ex de,hl			;471d
	pop bc			;471e
	djnz L_4711		;471f
	ld a,004h		;4721   ; el banco 4 en 0x8000
	ld (0e041h),a		;4723   ; 0xE041 banco en 0x8000 (b7:4730)
	ld (07000h),a		;4726
	ret			;4729
busca:		; A = bbbiiiii: pone el banco A >> 5 en 0x8000 (y en 0xE041) y deja en HL la palabra i de su tabla de 0x8000
	rlca			;472a   ; L = A rotado: la funcion * 2 en los bits 1-5
	ld l,a			;472b
	rlca			;472c   ; los 3 bits altos de A, abajo: el banco
	rlca			;472d
	and 007h		;472e
	ld (0e041h),a		;4730   ; la copia del banco en RAM
	ld (07000h),a		;4733   ; el registro del mapper (ventana 0x8000)
	ld a,l			;4736   ; HL = 0x8000 + i*2
	and 03eh		;4737
	ld l,a			;4739
	ld h,080h		;473a
	ld a,(hl)			;473c   ; HL = la palabra
	inc hl			;473d
	ld h,(hl)			;473e
	ld l,a			;473f
	ret			;4740
salta:		; busca y salta a la funcion (vector 0x4049)
	call busca		;4741   ; busca: A = bbbiiiii
	jp (hl)			;4744
llama:		; como salta, pero vuelve con el banco que habia (vector 0x4046)
	ex af,af'			;4745
	ld a,(0e041h)		;4746   ; guarda el banco de ahora
	push af			;4749
	ex af,af'			;474a
	call salta		;474b   ; a la funcion
vuelve_banco:		; repone el banco guardado en la pila; A queda como la dejo la funcion
	ex af,af'			;474e
	pop af			;474f
	ld (0e041h),a		;4750   ; 0xE041 banco en 0x8000 (b7:4730)
	ld (07000h),a		;4753
	ex af,af'			;4756
	ret			;4757
sonido:		; pide el sonido A (lo pasa en A') a b1 funcion 3 (0x23); vuelve con el banco que habia (vector 0x404C)
	ex af,af'			;4758
	ld a,(0e041h)		;4759   ; 0xE041 banco en 0x8000 (b7:4730)
	push af			;475c
	ld hl,vuelve_banco		;475d   ; vuelve por b7:474E
	push hl			;4760
	ld a,023h		;4761
	call busca		;4763   ; b1 funcion 0x03: pide_sonido (HL = su puntero)
	ex af,af'			;4766
	jp (hl)			;4767
limpia_24x24:		; pone a 0x20 las 24 primeras columnas de las 24 filas de la tabla de nombres (la zona de juego; el marcador queda)
	ld b,018h		;4768   ; 24 filas
	exx			;476a
	ld a,(00007h)		;476b   ; el puerto de escritura del VDP (0x98)
	ld c,a			;476e   ; en C
	ld hl,03800h		;476f   ; desde la fila 0
	ld de,00020h		;4772
	exx			;4775
L_4776:
	exx			;4776
	call 00053h		;4777   ; BIOS SETWRT - Enables VDP to write
	ld a,020h		;477a   ; 24 espacios por fila
	ld b,018h		;477c
L_477E:
	ex (sp),hl			;477e   ; espera para el VDP
	ex (sp),hl			;477f
	out (c),a		;4780
	djnz L_477E		;4782
	add hl,de			;4784   ; la fila siguiente
	exx			;4785
	djnz L_4776		;4786
	ret			;4788
graficos_a:		; los patrones de sprite y del fondo del grupo 0xE05A y los sprites de b4/b2 (0x95, 0x96, 0x46, 0x43, 0x45, 0x4D); deja el banco 5
	call patrones_grupo		;4789   ; los patrones del fondo de 0xE05A
	ld a,095h		;478c   ; b4 funcion 0x15 (0x95): 0x100 bytes a los sprites 0x1800
	call busca		;478e   ; b4 funcion 0x15 (HL = su puntero)
	ld de,01800h		;4791
	ld bc,00100h		;4794
	call a_vram		;4797   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,096h		;479a   ; b4 funcion 0x16: 0xE0 bytes a 0x1900
	call busca		;479c   ; b4 funcion 0x16 (HL = su puntero)
	ld de,01900h		;479f
	ld bc,000e0h		;47a2
	call a_vram		;47a5   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,046h		;47a8   ; b2 funcion 6: 0x80 bytes a 0x1C00
	call busca		;47aa   ; b2 funcion 0x06 (HL = su puntero)
	ld de,01c00h		;47ad
	ld bc,00080h		;47b0
	call a_vram		;47b3   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,043h		;47b6   ; b2 funcion 3: 0x380 bytes a 0x1C80
	call busca		;47b8   ; b2 funcion 0x03 (HL = su puntero)
	ld de,01c80h		;47bb
	ld bc,00380h		;47be
	call a_vram		;47c1   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,045h		;47c4   ; b2 funcion 5: 0xE0 bytes a 0x1A20
	call busca		;47c6   ; b2 funcion 0x05 (HL = su puntero)
	ld de,01a20h		;47c9
	ld bc,000e0h		;47cc
	call a_vram		;47cf   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,04dh		;47d2   ; b2 funcion 0x0D: 0x40 bytes a 0x1BC0
	call busca		;47d4   ; b2 funcion 0x0D (HL = su puntero)
	ld de,01bc0h		;47d7
	ld bc,00040h		;47da
	call a_vram		;47dd   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,005h		;47e0   ; el banco 5 en 0x8000
	ld (0e041h),a		;47e2   ; 0xE041 banco en 0x8000 (b7:4730)
	ld (07000h),a		;47e5
	ret			;47e8
lee_pantalla:		; copia de la VRAM las 24x24 casillas de la zona de juego (0x3800) a la RAM de (0xE00E)
	call vdp_sin_irq		;47e9   ; vdp_sin_irq: R1 = 0xC2
	ld a,(00006h)		;47ec   ; C = el puerto de lectura del VDP
	ld c,a			;47ef   ; en C
	ld b,018h		;47f0   ; 24 filas
	ld de,03800h		;47f2
	ld hl,(0e00eh)		;47f5   ; 0xE00E pantalla de ahora en RAM (b7:4C8B)
L_47F8:
	ex de,hl			;47f8
	call 00050h		;47f9   ; BIOS SETRD - Enables VDP to read | SETRD en la fila
	ex de,hl			;47fc
	push bc			;47fd
	ld b,018h		;47fe   ; 24 columnas
L_4800:
	ex (sp),hl			;4800   ; espera para el VDP
	ex (sp),hl			;4801
	ini		;4802
	jr nz,L_4800		;4804
	ex de,hl			;4806
	ld bc,00020h		;4807   ; la fila siguiente de la VRAM (0x20)
	add hl,bc			;480a
	ex de,hl			;480b
	pop bc			;480c
	djnz L_47F8		;480d
	jp vdp_con_irq		;480f   ; vdp_con_irq: R1 = 0xE2
a_la_sala_del_jefe:		; si 0xE05A < 9: la sala del jefe 0xE06B (0-7) con sus graficos en el fondo; si no, b4 funcion 0x1C
	ld a,(0e05ah)		;4812   ; 0xE05A >= 9: no hay jefe aqui
	cp 009h		;4815
	jr c,L_4827		;4817
	ld hl,(0e04eh)		;4819   ; 0xE050 = 0xE04E
	ld (0e050h),hl		;481c   ; 0xE050 dinero (b7:503E)
	call pinta_find		;481f   ; pinta_find: el dinero
	ld a,09ch		;4822   ; b4 funcion 0x1C
	jp salta		;4824   ; b4 funcion 0x1C: vuelve_al_mapa
L_4827:
	ld a,022h		;4827   ; b1 funcion 2 (silencio) y pantalla apagada
	call salta		;4829   ; b1 funcion 0x02: calla
	call pantalla_off		;482c   ; pantalla_off: R1 = 0x80
	ld a,064h		;482f   ; b3 funcion 4 (0x64) por 0x472A: la tabla de los jefes (b3:9932, 4 bytes por jefe)
	call busca		;4831   ; b3 funcion 0x04 (HL = su puntero)
	ld a,(0e06bh)		;4834   ; 0xE06B = el jefe; 8 o mas: nada
	cp 008h		;4837
	ret nc			;4839
	add a,a			;483a   ; HL = la entrada: puntero a los colores y a los patrones
	add a,a			;483b
	ld e,a			;483c   ; DE = A
	ld d,000h		;483d
	add hl,de			;483f
	ld e,(hl)			;4840   ; DE = la palabra de (HL)
	inc hl			;4841
	ld d,(hl)			;4842
	inc hl			;4843
	push de			;4844   ; los colores
	ld a,(hl)			;4845   ; HL = la palabra de (HL)
	inc hl			;4846
	ld h,(hl)			;4847
	ld l,a			;4848
	ld de,02300h		;4849   ; 0x468 bytes de colores al tercio 1 (0x2300)...
	push hl			;484c
	ld bc,00468h		;484d
	call a_vram		;4850   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop hl			;4853
	ld de,02b00h		;4854   ; ...y al tercio 2 (0x2B00)
	ld bc,00468h		;4857
	call a_vram		;485a   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop hl			;485d   ; los patrones: al tercio 1 (0x0300)...
	push hl			;485e
	ld de,00300h		;485f
	ld bc,00468h		;4862
	call a_vram		;4865   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop hl			;4868
	ld de,00b00h		;4869   ; ...y al tercio 2 (0x0B00)
	ld bc,00468h		;486c
	call a_vram		;486f   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,041h		;4872   ; b2 funcion 1: 0x40 bytes de sprite a 0x1860
	call busca		;4874   ; b2 funcion 0x01 (HL = su puntero)
	ld de,01860h		;4877
	ld bc,00040h		;487a
	call a_vram		;487d   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,04fh		;4880   ; b2 funcion 0x0F: 0x40 bytes a 0x1C00
	call busca		;4882   ; b2 funcion 0x0F (HL = su puntero)
	ld de,01c00h		;4885
	ld bc,00040h		;4888
	call a_vram		;488b   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,04eh		;488e   ; b2 funcion 0x0E: 0x120 bytes a 0x1C40
	call busca		;4890   ; b2 funcion 0x0E (HL = su puntero)
	ld de,01c40h		;4893
	ld bc,00120h		;4896
	call a_vram		;4899   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,04dh		;489c   ; b2 funcion 0x0D: 0x20 bytes a 0x1D60
	call busca		;489e   ; b2 funcion 0x0D (HL = su puntero)
	ld de,01d60h		;48a1
	ld bc,00020h		;48a4
	call a_vram		;48a7   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,065h		;48aa   ; b3 funcion 5 (0x65)
	call salta		;48ac   ; b3 funcion 0x05: graficos_jefe
	ld hl,03802h		;48af   ; el fondo del jefe: 24 filas de 20 casillas desde la columna 2 (0x3802)
	ld a,(00007h)		;48b2   ; el puerto de escritura del VDP (0x98)
	ld c,a			;48b5   ; en C
	exx			;48b6
	ld b,018h		;48b7   ; 24 filas
L_48B9:
	exx			;48b9
	call 00053h		;48ba   ; BIOS SETWRT - Enables VDP to write
	ld b,014h		;48bd   ; 20 columnas
	ld a,l			;48bf   ; D = 0x20 + (fila & 3) * 4: el patron de la casilla sale de su posicion (un mosaico de 4x4)
	rrca			;48c0
	rrca			;48c1
	rrca			;48c2
	and 00ch		;48c3
	add a,020h		;48c5
	ld d,a			;48c7
L_48C8:
	ld a,l			;48c8   ; + (columna & 3) ^ 2
	and 003h		;48c9
	xor 002h		;48cb
	add a,d			;48cd
	out (c),a		;48ce
	inc l			;48d0
	djnz L_48C8		;48d1
	ld de,0000ch		;48d3   ; la fila siguiente (20 + 12)
	add hl,de			;48d6
	exx			;48d7
	djnz L_48B9		;48d8
	exx			;48da
	ld b,00ch		;48db   ; los bordes: 12 parejas de filas con los patrones 0x3A-0x3F
	ld hl,03816h		;48dd
L_48E0:
	call 00053h		;48e0   ; BIOS SETWRT - Enables VDP to write
	ex (sp),hl			;48e3   ; espera para el VDP
	ex (sp),hl			;48e4
	ld a,03ah		;48e5
	out (c),a		;48e7
	ex (sp),hl			;48e9   ; espera para el VDP
	ex (sp),hl			;48ea
	inc a			;48eb
	out (c),a		;48ec
	ld de,0ffeah		;48ee
	add hl,de			;48f1
	call 00053h		;48f2   ; BIOS SETWRT - Enables VDP to write
	ld a,03bh		;48f5
	ex (sp),hl			;48f7   ; espera para el VDP
	ex (sp),hl			;48f8
	out (c),a		;48f9
	inc a			;48fb
	ex (sp),hl			;48fc   ; espera para el VDP
	ex (sp),hl			;48fd
	out (c),a		;48fe
	ld de,00036h		;4900
	add hl,de			;4903
	call 00053h		;4904   ; BIOS SETWRT - Enables VDP to write
	ex (sp),hl			;4907   ; espera para el VDP
	ex (sp),hl			;4908
	ld a,03dh		;4909
	out (c),a		;490b
	ex (sp),hl			;490d   ; espera para el VDP
	ex (sp),hl			;490e
	inc a			;490f
	out (c),a		;4910
	ld de,0ffeah		;4912
	add hl,de			;4915
	call 00053h		;4916   ; BIOS SETWRT - Enables VDP to write
	ld a,03eh		;4919
	ex (sp),hl			;491b   ; espera para el VDP
	ex (sp),hl			;491c
	out (c),a		;491d
	inc a			;491f
	ex (sp),hl			;4920   ; espera para el VDP
	ex (sp),hl			;4921
	out (c),a		;4922
	ld de,00036h		;4924
	add hl,de			;4927
	djnz L_48E0		;4928
	ld a,0d0h		;492a   ; sin sprites
	ld hl,03b00h		;492c
	call 0004dh		;492f   ; BIOS WRTVRM - Writes data in VRAM
	call borra_objetos		;4932   ; sin objetos
	ld a,01eh		;4935   ; el objeto 0 es Kelesis de la sala del jefe (tipo 0x1E)
	ld (0d000h),a		;4937   ; 0xD000 Kelesis (objeto 0)
	ld a,(0e06bh)		;493a   ; el objeto 2 (0xD060) es el jefe: tipo 0x20 + 0xE06B (b5, funciones 12-19)
	add a,020h		;493d
	ld (0d060h),a		;493f
	ld a,001h		;4942   ; 0xE0A0 = 1
	ld (0e0a0h),a		;4944
	call vdp_con_irq		;4947   ; al bucle de espera (b7:4295)
	jp bucle_espera		;494a   ; bucle_espera: solo los objetos hasta que 0xE06C lo corta
graficos_b:		; como graficos_a con otro juego (b4 0x93/0x94, b2 0x47/0x48/0x4D); deja el banco 5
	call patrones_grupo		;494d   ; patrones_grupo: los patrones del grupo 0xE05A
	ld a,093h		;4950   ; b4 funcion 0x13: 0x120 bytes a 0x1800
	call busca		;4952   ; b4 funcion 0x13 (HL = su puntero)
	ld de,01800h		;4955
	ld bc,00120h		;4958
	call a_vram		;495b   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,094h		;495e   ; b4 funcion 0x14: 0x1E0 bytes a 0x1920
	call busca		;4960   ; b4 funcion 0x14 (HL = su puntero)
	ld de,01920h		;4963
	ld bc,001e0h		;4966
	call a_vram		;4969   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,047h		;496c   ; b2 funcion 7: 0x80 bytes a 0x1C00
	call busca		;496e   ; b2 funcion 0x07 (HL = su puntero)
	ld de,01c00h		;4971
	ld bc,00080h		;4974
	call a_vram		;4977   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,048h		;497a   ; b2 funcion 8: 0x380 bytes a 0x1C80
	call busca		;497c   ; b2 funcion 0x08 (HL = su puntero)
	ld de,01c80h		;497f
	ld bc,00380h		;4982
	call a_vram		;4985   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,04dh		;4988   ; b2 funcion 0x0D: 0x40 bytes a 0x1BC0
	call busca		;498a   ; b2 funcion 0x0D (HL = su puntero)
	ld de,01bc0h		;498d
	ld bc,00040h		;4990
	call a_vram		;4993   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,005h		;4996
	ld (0e041h),a		;4998   ; 0xE041 banco en 0x8000 (b7:4730)
	ld (07000h),a		;499b
	ret			;499e
patrones_grupo:		; los patrones del grupo 0xE05A: de b6 (0xC1) los 0-8 y de b5 (0xB4) desde el 9; 0x68 bytes a cada tercio
	ld a,(0e05ah)		;499f   ; 0xE05A >= 9: tabla de b5 funcion 0x14, indice 0xE05A - 9
	cp 009h		;49a2
	jr c,L_49B2		;49a4
	ld a,0b4h		;49a6
	call busca		;49a8   ; b5 funcion 0x14 (HL = su puntero)
	ld a,(0e05ah)		;49ab   ; 0xE05A grupo de graficos (b7:499F)
	sub 009h		;49ae
	jr L_49BA		;49b0
L_49B2:
	ld a,0c1h		;49b2   ; si no, tabla de b6 funcion 1
	call busca		;49b4   ; b6 funcion 0x01 (HL = su puntero)
	ld a,(0e05ah)		;49b7   ; 0xE05A grupo de graficos (b7:499F)
L_49BA:
	add a,a			;49ba   ; 4 bytes por grupo: patrones y colores
	add a,a			;49bb
	ld e,a			;49bc   ; DE = A
	ld d,000h		;49bd
	add hl,de			;49bf
	ld e,(hl)			;49c0   ; DE = la palabra de (HL)
	inc hl			;49c1
	ld d,(hl)			;49c2
	inc hl			;49c3
	push hl			;49c4
	ex de,hl			;49c5
	push hl			;49c6
	ld de,00400h		;49c7   ; los patrones 0x80-0x8C de los tres tercios (0x0400, 0x0C00, 0x1400)
	ld bc,00068h		;49ca
	call a_vram		;49cd   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop hl			;49d0
	push hl			;49d1
	ld de,00c00h		;49d2
	ld bc,00068h		;49d5
	call a_vram		;49d8   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop hl			;49db
	ld de,01400h		;49dc
	ld bc,00068h		;49df
	call a_vram		;49e2   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop hl			;49e5
	ld e,(hl)			;49e6   ; los colores a 0x2400, 0x2C00 y 0x3400
	inc hl			;49e7
	ld d,(hl)			;49e8
	ex de,hl			;49e9
	push hl			;49ea
	ld de,02400h		;49eb
	ld bc,00068h		;49ee
	call a_vram		;49f1   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop hl			;49f4
	push hl			;49f5
	ld de,02c00h		;49f6
	ld bc,00068h		;49f9
	call a_vram		;49fc   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop hl			;49ff
	ld de,03400h		;4a00
	ld bc,00068h		;4a03
	jp a_vram		;4a06   ; a_vram: copia BC bytes de HL a la VRAM DE
sprites_b4_12:		; b4 funcion 0x12 (0x92): la palabra DE de su tabla, 0x60 bytes a los sprites 0x1800; y b4 funcion 3
	ld a,092h		;4a09
	call busca		;4a0b   ; b4 funcion 0x12 (HL = su puntero)
	add hl,de			;4a0e
	ld a,(hl)			;4a0f   ; HL = la palabra de (HL)
	inc hl			;4a10
	ld h,(hl)			;4a11
	ld l,a			;4a12
	call vdp_sin_irq		;4a13   ; vdp_sin_irq: R1 = 0xC2
	ld de,01800h		;4a16
	ld bc,00060h		;4a19
	call a_vram		;4a1c   ; a_vram: copia BC bytes de HL a la VRAM DE
	call vdp_con_irq		;4a1f   ; vdp_con_irq: R1 = 0xE2
	ld a,083h		;4a22
	jp salta		;4a24   ; b4 funcion 0x03
sprites_b4_11:		; igual con b4 funcion 0x11 y b4 funcion 4
	ld a,091h		;4a27
	call busca		;4a29   ; b4 funcion 0x11 (HL = su puntero)
	add hl,de			;4a2c
	ld a,(hl)			;4a2d   ; HL = la palabra de (HL)
	inc hl			;4a2e
	ld h,(hl)			;4a2f
	ld l,a			;4a30
	call vdp_sin_irq		;4a31   ; vdp_sin_irq: R1 = 0xC2
	ld de,01800h		;4a34
	ld bc,00060h		;4a37
	call a_vram		;4a3a   ; a_vram: copia BC bytes de HL a la VRAM DE
	call vdp_con_irq		;4a3d   ; vdp_con_irq: R1 = 0xE2
	ld a,084h		;4a40
	jp salta		;4a42   ; b4 funcion 0x04: nada
nuevo_objeto:		; A = tipo: lo pone en el primer objeto libre si hay menos de 6 (0xE047) y 0xE01B < 0x1B (sube 2)
	ex af,af'			;4a45
	ld a,(0e047h)		;4a46   ; 0xE047 = cuantos hay: 6 como mucho
	cp 006h		;4a49
	ret nc			;4a4b
	ld a,(0e01bh)		;4a4c   ; 0xE01B < 0x1B
	cp 01bh		;4a4f
	ret nc			;4a51
	inc a			;4a52   ; 0xE01B += 2
	inc a			;4a53
	ld (0e01bh),a		;4a54   ; 0xE01B sprites en uso (b7:575B)
	ld hl,0e047h		;4a57   ; uno mas
	inc (hl)			;4a5a
	call objeto_libre		;4a5b   ; HL = el libre
	ex af,af'			;4a5e
	push hl			;4a5f   ; IY = HL
	pop iy		;4a60
	ld (iy+000h),a		;4a62   ; su tipo
	ret			;4a65
sale_enemigo:		; si 0xE053 & 0x0F no es 0, el tipo de la tabla b7:4A78 en esa posicion - 1
	ld a,(0e053h)		;4a66
	and 00fh		;4a69
	ret z			;4a6b
	dec a			;4a6c
	ld e,a			;4a6d   ; DE = A
	ld d,000h		;4a6e
	ld hl,04a78h		;4a70
	add hl,de			;4a73
	ld a,(hl)			;4a74
	jp nuevo_objeto		;4a75   ; nuevo_objeto: A = tipo

; ----------------------------------------------------------------------
; DATOS tipos_4A78: 7 tipos de objeto por 0xE053 & 0x0F (1-7)
;   0x4a78..0x4a7f  (7 bytes)
DATA_tipos_4A78:
	defb 02bh,02ah,02ch,02dh,02eh,02fh,031h	; 4a78

; ======================================================================
; CODIGO 0x4a7f..0x4aa9  (42 bytes)
; ======================================================================


baja_objetos:		; resta 8 a la Y de los objetos 1-27 (0xD032, ...)
	ld hl,0d062h		;4a7f
	ld de,00030h		;4a82
	ld b,01bh		;4a85
L_4A87:
	ld a,(hl)			;4a87   ; la Y de la ficha
	sub 008h		;4a88   ; 8 menos
	ld (hl),a			;4a8a
	add hl,de			;4a8b   ; la ficha siguiente
	djnz L_4A87		;4a8c
	ret			;4a8e
sale_enemigo_2:		; con el 0xE053 de antes (0xE06A): el tipo de b7:4AA9 en esa posicion - 1
	ld a,(0e06ah)		;4a8f
	ld b,a			;4a92   ; B = el anterior
	ld a,(0e053h)		;4a93
	ld (0e06ah),a		;4a96   ; y se apunta el de ahora
	ld a,b			;4a99
	and 00fh		;4a9a   ; sin tipo (0): nada
	ret z			;4a9c
	dec a			;4a9d
	ld e,a			;4a9e   ; DE = A
	ld d,000h		;4a9f
	ld hl,04aa9h		;4aa1   ; la tabla b7:4AA9
	add hl,de			;4aa4
	ld a,(hl)			;4aa5
	jp nuevo_objeto		;4aa6   ; nuevo_objeto: A = tipo

; ----------------------------------------------------------------------
; DATOS tipos_4AA9: 15 tipos de objeto por 0xE06A & 0x0F
;   0x4aa9..0x4ab8  (15 bytes)
DATA_tipos_4AA9:
	defb 035h,036h,037h,038h,039h,03ah,03bh,03dh,065h,066h,068h,069h,06ah,06bh,06ch	; 4aa9  56789:.=efhijkl

; ======================================================================
; CODIGO 0x4ab8..0x4b9d  (229 bytes)
; ======================================================================


sale_tipo_3:		; un objeto de tipo 3 con +0x1A = A en una casilla libre al azar del mapa de casillas de 0xEE00 (12x12); Z: +8 = 4, NZ: +8 = 0x44
	ex af,af'			;4ab8
	ld a,(0e047h)		;4ab9   ; hasta 6 objetos (0xE047) y 0xE01B < 0x1B
	cp 006h		;4abc
	ret nc			;4abe
	ld a,(0e01bh)		;4abf   ; 0xE01B sprites en uso (b7:575B)
	cp 01bh		;4ac2
	ret nc			;4ac4
	inc a			;4ac5
	inc a			;4ac6
	ld (0e01bh),a		;4ac7   ; 0xE01B sprites en uso (b7:575B)
	ld hl,0e047h		;4aca   ; 0xE047 enemigos en pantalla (b7:4A46)
	inc (hl)			;4acd
	call objeto_libre		;4ace   ; HL = un objeto libre, en IY
	ex af,af'			;4ad1
	push hl			;4ad2   ; IY = HL
	pop iy		;4ad3
	jr z,L_4ADD		;4ad5
	ld (iy+008h),044h		;4ad7   ; IY +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jr L_4AE1		;4adb
L_4ADD:
	ld (iy+008h),004h		;4add   ; IY +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
L_4AE1:
	ld (iy+01ah),a		;4ae1   ; IY +0x1A cuadros sin poder ser herido / tipo que sale
	ld (iy+000h),003h		;4ae4   ; tipo 3
	call azar		;4ae8   ; una casilla al azar de las 0x80 desde 0xEE08...
	ld a,h			;4aeb
	and 07fh		;4aec
	add a,008h		;4aee
	ld e,a			;4af0   ; DE = A
	ld d,000h		;4af1
	ld hl,0ee00h		;4af3
	add hl,de			;4af6
L_4AF7:
	ld a,(hl)			;4af7   ; ...la primera desde ahi con un valor < 0x11 (libre); al final de la tabla vuelve a 0xEE00
	cp 011h		;4af8   ; < 0x11: libre
	jr c,L_4B0C		;4afa
	inc hl			;4afc   ; la siguiente...
	ld de,01170h		;4afd   ; ...mientras no pase de 0xEE90
	ld b,h			;4b00
	ld c,l			;4b01
	add hl,de			;4b02
	ld l,c			;4b03
	ld h,b			;4b04
	jr nc,L_4AF7		;4b05
	ld hl,0ee00h		;4b07   ; y vuelta al principio
	jr L_4AF7		;4b0a
L_4B0C:
	ld de,01200h		;4b0c   ; L = la casilla (0xEE00 + n); n / 12 = la fila, n % 12 la columna
	add hl,de			;4b0f
	ld a,l			;4b10
	ld bc,00c0ch		;4b11
L_4B14:
	cp c			;4b14
	jr c,L_4B1A		;4b15
	sub c			;4b17
	djnz L_4B14		;4b18
L_4B1A:
	ld c,a			;4b1a
	ld a,00ch		;4b1b   ; Y = (12 - fila) * 16 + 16
	sub b			;4b1d
	add a,a			;4b1e   ; * 16
	add a,a			;4b1f
	add a,a			;4b20
	add a,a			;4b21
	add a,010h		;4b22
	ld (iy+001h),a		;4b24   ; IY +0x01 Y
	ld a,c			;4b27   ; X = columna * 16
	add a,a			;4b28   ; * 16
	add a,a			;4b29
	add a,a			;4b2a
	add a,a			;4b2b
	ld (iy+002h),a		;4b2c   ; IY +0x02 X
	ret			;4b2f
cambia_pantalla:		; el paso de una pantalla a la de al lado: lee la de ahora, prepara la nueva y la desplaza 0x18 pasos (0xE013) en la direccion 0xE012
	call abre_pantalla		;4b30   ; b7:4CB4
	call borra_objetos_2		;4b33   ; los objetos 2-27 fuera
	call lee_pantalla		;4b36   ; la pantalla de ahora a la RAM de (0xE00E)
	call azar		;4b39   ; 0xE0A5 = un numero al azar
	ld (0e0a5h),hl		;4b3c
	xor a			;4b3f   ; a cero: 0xE048, 0xE049, 0xE04D, 0xE09D-0xE09F, 0xE0A7, 0xE04C, 0xE054
	ld (0e048h),a		;4b40
	ld (0e049h),a		;4b43   ; 0xE049 enemigos vencidos (b7:5C25)
	ld (0e04dh),a		;4b46
	ld (0e09dh),a		;4b49
	ld (0e09eh),a		;4b4c
	ld (0e09fh),a		;4b4f
	ld (0e0a7h),a		;4b52
	ld (0e04ch),a		;4b55
	ld (0e054h),a		;4b58
	ld a,00ch		;4b5b   ; 0xE00B = 0x0C
	ld (0e00bh),a		;4b5d   ; 0xE00B bytes de sprites a volcar (b7:527E)
	call espera_cuadro		;4b60   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	ld a,08eh		;4b63   ; b4 funcion 0x0E y b2 funcion 0
	call salta		;4b65   ; b4 funcion 0x0E: datos_pantalla
	ld a,040h		;4b68
	call salta		;4b6a   ; b2 funcion 0x00: sprites_pantalla
L_4B6D:
	call vdp_con_irq		;4b6d   ; cada paso: un cuadro
	call espera_cuadro		;4b70   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	ld a,(0e013h)		;4b73   ; 0xE013 < 0x17: b4 funcion 3 y b7:5384
	cp 017h		;4b76
	jr nc,L_4B82		;4b78
	ld a,083h		;4b7a
	call salta		;4b7c   ; b4 funcion 0x03
	call cambia_sprites		;4b7f   ; cambia_sprites: 0xE009-0xE00A <-> 0xE00B-0xE00C
L_4B82:
	call vdp_sin_irq		;4b82   ; vdp_sin_irq: R1 = 0xC2
	ld a,(0e012h)		;4b85   ; A' = 0xE012 (la direccion)
	ex af,af'			;4b88
	ld a,(0e013h)		;4b89   ; un paso menos; con 0 se acaba
	dec a			;4b8c
	ld (0e013h),a		;4b8d   ; 0xE013 pasos del cambio de pantalla (b7:4B89)
	jr z,$+25		;4b90
	ex af,af'			;4b92   ; vuelve a b7:4B6D despues de mover segun 0xE012 (tabla b7:4B9D)
	ld hl,l4b6dh		;4b93
	push hl			;4b96
	ld hl,04b9dh		;4b97
	jp despacha		;4b9a   ; despacha: salta a la palabra A de la tabla HL

; ----------------------------------------------------------------------
; DATOS dir_scroll: 0 nada (b7:4BA7), 1 b7:4BBE, 2 b7:4BE2, 3 b7:4C2B, 4
;   b7:4C36
;   0x4b9d..0x4ba7  (10 bytes)
DATA_dir_scroll:
	defb 0a7h,04bh,0beh,04bh,0e2h,04bh,02bh,04ch,036h,04ch	; 4b9d  .K.K.K+L6L

; ======================================================================
; CODIGO 0x4ba7..0x4dd4  (557 bytes)
; ======================================================================


fin_scroll:		; quita la vuelta de la pila
	pop bc			;4ba7
	ret			;4ba8
scroll_hecho:		; 0xE012 = 0 y cambia las pantallas de 0xE00E y 0xE010; pinta (b7:4C8B)
	xor a			;4ba9
	ld (0e012h),a		;4baa   ; 0xE012 direccion del cambio de pantalla (b7:4B85)
	ld de,(0e010h)		;4bad   ; 0xE010 pantalla nueva en RAM (b7:4BA9)
	ld hl,(0e00eh)		;4bb1   ; 0xE00E pantalla de ahora en RAM (b7:4C8B)
	ld (0e010h),hl		;4bb4   ; 0xE010 pantalla nueva en RAM (b7:4BA9)
	ld (0e00eh),de		;4bb7   ; 0xE00E pantalla de ahora en RAM (b7:4C8B)
	jp pinta_pantalla		;4bbb   ; pinta_pantalla: las 24x24 casillas de la RAM de
scroll_1:		; pinta 24 - paso filas de la nueva (0xE010) y paso filas de la vieja: la pantalla entra por arriba
	ex af,af'			;4bbe
	ld h,a			;4bbf
	ex af,af'			;4bc0
	ld a,h			;4bc1
	call por_24		;4bc2   ; por_24: DE = A * 24
	ld hl,(0e010h)		;4bc5   ; 0xE010 pantalla nueva en RAM (b7:4BA9)
	add hl,de			;4bc8
	ex de,hl			;4bc9
	ld hl,03800h		;4bca
	ld a,(00007h)		;4bcd   ; el puerto de escritura del VDP (0x98)
	ld c,a			;4bd0   ; en C
	ex af,af'			;4bd1
	ld b,a			;4bd2
	ex af,af'			;4bd3
	ld a,018h		;4bd4
	sub b			;4bd6
	call pinta_filas		;4bd7   ; pinta_filas: A filas de 24 casillas de la RAM DE a la VRAM HL
	ld de,(0e00eh)		;4bda   ; 0xE00E pantalla de ahora en RAM (b7:4C8B)
	ex af,af'			;4bde
	jp pinta_filas		;4bdf   ; pinta_filas: A filas de 24 casillas de la RAM DE a la VRAM HL
scroll_2:		; igual, la nueva por abajo
	ex af,af'			;4be2
	ld h,a			;4be3
	ld a,018h		;4be4
	sub h			;4be6
	ld h,a			;4be7
	ex af,af'			;4be8
	ld a,h			;4be9
	call por_24		;4bea   ; por_24: DE = A * 24
	ld hl,(0e00eh)		;4bed   ; 0xE00E pantalla de ahora en RAM (b7:4C8B)
	add hl,de			;4bf0
	ex de,hl			;4bf1
	ld hl,03800h		;4bf2
	ld a,(00007h)		;4bf5   ; el puerto de escritura del VDP (0x98)
	ld c,a			;4bf8   ; en C
	ex af,af'			;4bf9
	ld b,a			;4bfa
	ex af,af'			;4bfb
	ld a,018h		;4bfc
	sub b			;4bfe
	call pinta_filas		;4bff   ; pinta_filas: A filas de 24 casillas de la RAM DE a la VRAM HL
	ld de,(0e010h)		;4c02   ; 0xE010 pantalla nueva en RAM (b7:4BA9)
	ex af,af'			;4c06
	jp pinta_filas		;4c07   ; pinta_filas: A filas de 24 casillas de la RAM DE a la VRAM HL
pinta_filas:		; A filas de 24 casillas de la RAM DE a la VRAM HL (una fila = 0x20)
	ld b,a			;4c0a
L_4C0B:
	push bc			;4c0b
	call 00053h		;4c0c   ; BIOS SETWRT - Enables VDP to write
	ld b,018h		;4c0f
	ex de,hl			;4c11
L_4C12:
	outi		;4c12   ; un byte
	ex (sp),hl			;4c14   ; espera para el VDP
	ex (sp),hl			;4c15
	jr nz,L_4C12		;4c16
	ex de,hl			;4c18   ; la fila siguiente de la VRAM
	ld bc,00020h		;4c19
	add hl,bc			;4c1c
	pop bc			;4c1d
	djnz L_4C0B		;4c1e
	ret			;4c20
por_24:		; DE = A * 24
	add a,a			;4c21   ; A * 2 + H...
	add a,h			;4c22
	add a,a			;4c23
	ld l,a			;4c24   ; ...* 2 * 4 = A * 24 (H = A)
	ld h,000h		;4c25
	add hl,hl			;4c27   ; * 4
	add hl,hl			;4c28
	ex de,hl			;4c29
	ret			;4c2a
scroll_3:		; de lado: la vieja (0xE00E) y la nueva (0xE010)
	ex af,af'			;4c2b
	ld hl,(0e00eh)		;4c2c   ; 0xE00E pantalla de ahora en RAM (b7:4C8B)
	exx			;4c2f
	ld hl,(0e010h)		;4c30   ; 0xE010 pantalla nueva en RAM (b7:4BA9)
	jp scroll_lado		;4c33   ; scroll_lado: cada fila
scroll_4:		; de lado, al reves
	ex af,af'			;4c36
	ld h,a			;4c37
	ld a,018h		;4c38
	sub h			;4c3a
	ld hl,(0e010h)		;4c3b   ; 0xE010 pantalla nueva en RAM (b7:4BA9)
	exx			;4c3e
	ld hl,(0e00eh)		;4c3f   ; 0xE00E pantalla de ahora en RAM (b7:4C8B)
scroll_lado:		; cada fila: B casillas de una pantalla y 24 - B de la otra
	ld b,a			;4c42
	exx			;4c43
	ld b,a			;4c44
	exx			;4c45
	ld a,018h		;4c46   ; B = 24 - paso
	sub b			;4c48
	ld b,a			;4c49
	ld a,(00007h)		;4c4a   ; el puerto de escritura del VDP (0x98)
	ld c,a			;4c4d   ; en C
	ld de,03800h		;4c4e   ; desde 0x3800
	exx			;4c51
	ld c,a			;4c52
	ld d,018h		;4c53   ; 24 filas
L_4C55:
	exx			;4c55
	ex de,hl			;4c56
	call 00053h		;4c57   ; BIOS SETWRT - Enables VDP to write | SETWRT en la fila
	ex de,hl			;4c5a
	ld a,b			;4c5b
	exx			;4c5c
	push de			;4c5d
	push hl			;4c5e
	ld e,a			;4c5f   ; de la una, desde la columna B...
	ld d,000h		;4c60
	add hl,de			;4c62
	push bc			;4c63
L_4C64:
	outi		;4c64   ; ...hasta el final de su fila
	ex (sp),hl			;4c66   ; espera para el VDP
	ex (sp),hl			;4c67
	jr nz,L_4C64		;4c68
	pop bc			;4c6a
	pop hl			;4c6b
	ld de,00018h		;4c6c   ; la fila siguiente de la una
	add hl,de			;4c6f
	pop de			;4c70
	exx			;4c71
	push bc			;4c72
	push hl			;4c73
L_4C74:
	outi		;4c74   ; de la otra, el principio
	ex (sp),hl			;4c76   ; espera para el VDP
	ex (sp),hl			;4c77
	jr nz,L_4C74		;4c78
	pop hl			;4c7a
	ld bc,00018h		;4c7b   ; la fila siguiente de la otra
	add hl,bc			;4c7e
	ex de,hl			;4c7f
	ld bc,00020h		;4c80   ; la fila siguiente de la VRAM
	add hl,bc			;4c83
	ex de,hl			;4c84
	pop bc			;4c85
	exx			;4c86
	dec d			;4c87   ; hasta las 24
	jr nz,L_4C55		;4c88
	ret			;4c8a
pinta_pantalla:		; las 24x24 casillas de la RAM de (0xE00E) a la zona de juego (0x3800)
	call vdp_sin_irq		;4c8b   ; vdp_sin_irq: R1 = 0xC2
	ld a,(00007h)		;4c8e   ; el puerto de escritura del VDP (0x98)
	ld c,a			;4c91   ; en C
	ld b,018h		;4c92   ; 24 filas
	ld de,03800h		;4c94
	ld hl,(0e00eh)		;4c97   ; 0xE00E pantalla de ahora en RAM (b7:4C8B)
L_4C9A:
	ex de,hl			;4c9a
	call 00053h		;4c9b   ; BIOS SETWRT - Enables VDP to write
	ex de,hl			;4c9e
	push bc			;4c9f
	ld b,018h		;4ca0   ; 24 columnas
L_4CA2:
	ex (sp),hl			;4ca2   ; espera para el VDP
	ex (sp),hl			;4ca3
	outi		;4ca4
	jr nz,L_4CA2		;4ca6
	ex de,hl			;4ca8
	ld bc,00020h		;4ca9   ; la fila siguiente de la VRAM
	add hl,bc			;4cac
	ex de,hl			;4cad
	pop bc			;4cae
	djnz L_4C9A		;4caf
	jp vdp_con_irq		;4cb1   ; vdp_con_irq: R1 = 0xE2

; ----------------------------------------------------------------------
; ===== la pantalla del mapa: 12x12 casillas de 16x16 en RLE (b7:4D74), cada una 2x2 patrones (b7:52DD) =====
; ----------------------------------------------------------------------
abre_pantalla:		; descomprime la pantalla 0xE017 del mundo (12x12 pantallas) al mapa de casillas 0xEE00 y a los patrones de (0xE010)
	ld a,002h		;4cb4   ; el banco 2 (los mapas, b2 funcion 0x10)
	ld (07000h),a		;4cb6
	ld (0e041h),a		;4cb9   ; 0xE041 banco en 0x8000 (b7:4730)
	ld hl,(0e017h)		;4cbc   ; H = fila y L = columna de la pantalla en el mundo
	ld a,h			;4cbf
	add a,a			;4cc0   ; A = fila * 12 + columna
	add a,a			;4cc1
	ld e,a			;4cc2
	add a,a			;4cc3
	add a,e			;4cc4
	add a,l			;4cc5
	ld (0e043h),a		;4cc6   ; 0xE043 = el numero de pantalla (0-0x8F)
	ld l,a			;4cc9
	ex af,af'			;4cca
	ld h,000h		;4ccb   ; HL = su puntero en la tabla de 0xE200 (b7:4706)
	add hl,hl			;4ccd
	ld de,0e200h		;4cce
	add hl,de			;4cd1
	ld a,(hl)			;4cd2   ; HL = la palabra de (HL)
	inc hl			;4cd3
	ld h,(hl)			;4cd4
	ld l,a			;4cd5
	xor a			;4cd6   ; sin repeticion pendiente
	ld (0e019h),a		;4cd7   ; 0xE019 repeticiones pendientes del RLE (b7:4D74)
	exx			;4cda
	ld hl,0ee00h		;4cdb   ; las casillas, a 0xEE00
	exx			;4cde
	ld b,090h		;4cdf   ; 0x90 = 12x12 casillas
L_4CE1:
	push bc			;4ce1
	call rle		;4ce2   ; una casilla (descompresor RLE)
	exx			;4ce5
	ld (hl),a			;4ce6   ; al sprite
	inc hl			;4ce7
	exx			;4ce8
	pop bc			;4ce9
	djnz L_4CE1		;4cea
	ld a,(0e01eh)		;4cec   ; 0xE01E: los jefes vencidos (bit n = jefe n, b7:593D)
	ld b,a			;4cef
	ex af,af'			;4cf0
	bit 1,b		;4cf1   ; jefe 1 sin vencer y pantalla 0x50: la casilla 6 cerrada (0x1E)
	jr nz,L_4D00		;4cf3
	cp 050h		;4cf5
	jr nz,L_4D00		;4cf7
	ld hl,0ee06h		;4cf9
	ld (hl),01eh		;4cfc
	jr L_4D0D		;4cfe
L_4D00:
	bit 2,b		;4d00   ; jefe 2 sin vencer y pantalla 0x20: la casilla 0x41 cerrada (0x16)
	jr nz,L_4D0D		;4d02
	cp 020h		;4d04
	jr nz,L_4D0D		;4d06
	ld hl,0ee41h		;4d08
	ld (hl),016h		;4d0b
L_4D0D:
	ld hl,0ee00h		;4d0d   ; de casillas a patrones: 12 filas de 12
	exx			;4d10
	ld de,(0e010h)		;4d11   ; 0xE010 pantalla nueva en RAM (b7:4BA9)
	ld b,00ch		;4d15
L_4D17:
	push bc			;4d17
	ld b,00ch		;4d18
L_4D1A:
	push bc			;4d1a
	exx			;4d1b
	ld a,(hl)			;4d1c   ; la casilla 0 se pinta como la 0x1E
	or a			;4d1d
	jr nz,L_4D23		;4d1e
	ld a,01eh		;4d20
	ld (hl),a			;4d22
L_4D23:
	cp 008h		;4d23   ; las casillas 8 y 9 son 0x11 (cerradas) hasta vencer al jefe 0
	jr c,L_4D3A		;4d25
	cp 00ah		;4d27
	jr nc,L_4D3A		;4d29
	ex af,af'			;4d2b
	ld a,(0e01eh)		;4d2c   ; 0xE01E jefes vencidos (b7:593D)
	bit 0,a		;4d2f
	jr nz,L_4D39		;4d31
	ex af,af'			;4d33
	ld a,011h		;4d34
	ld (hl),a			;4d36
	jr L_4D3A		;4d37
L_4D39:
	ex af,af'			;4d39
L_4D3A:
	inc hl			;4d3a
	exx			;4d3b
	push hl			;4d3c
	add a,a			;4d3d   ; HL = 0x52DD + casilla * 4
	add a,a			;4d3e
	ld l,a			;4d3f   ; HL = A
	ld h,000h		;4d40
	ld bc,052ddh		;4d42
	add hl,bc			;4d45
	ld a,(hl)			;4d46   ; los dos patrones de arriba...
	ld (de),a			;4d47
	inc hl			;4d48
	inc de			;4d49
	ld a,(hl)			;4d4a
	ld (de),a			;4d4b
	ld bc,00017h		;4d4c   ; ...y los dos de abajo (+24)
	ex de,hl			;4d4f
	add hl,bc			;4d50
	ex de,hl			;4d51
	inc hl			;4d52
	ld a,(hl)			;4d53
	ld (de),a			;4d54
	inc hl			;4d55
	inc de			;4d56
	ld a,(hl)			;4d57
	ld (de),a			;4d58
	ex de,hl			;4d59
	or a			;4d5a
	sbc hl,bc		;4d5b
	ex de,hl			;4d5d
	pop hl			;4d5e
	pop bc			;4d5f
	djnz L_4D1A		;4d60
	ex de,hl			;4d62   ; la fila de casillas siguiente (2 filas de 24)
	ld bc,00018h		;4d63
	add hl,bc			;4d66
	ex de,hl			;4d67
	pop bc			;4d68
	djnz L_4D17		;4d69
	ld a,004h		;4d6b   ; deja el banco 4
	ld (0e041h),a		;4d6d   ; 0xE041 banco en 0x8000 (b7:4730)
	ld (07000h),a		;4d70
	ret			;4d73
rle:		; la casilla siguiente: (0xE019) repeticiones pendientes de (0xE01A); si no, el byte: casilla en los 5 bits bajos y repeticiones de mas en los 3 altos (7: la cuenta en el byte siguiente)
	exx			;4d74
	push hl			;4d75
	ld hl,0e019h		;4d76   ; quedan repeticiones?
	ld a,(hl)			;4d79
	or a			;4d7a
	jr z,L_4D84		;4d7b
	dec (hl)			;4d7d   ; una menos: la misma casilla
	ld a,(0e01ah)		;4d7e   ; 0xE01A casilla que se repite (b7:4D8E)
	pop hl			;4d81
	exx			;4d82
	ret			;4d83
L_4D84:
	pop hl			;4d84
	exx			;4d85
	ld a,(hl)			;4d86   ; el byte
	inc hl			;4d87
	ld b,a			;4d88
	and 01fh		;4d89   ; la casilla
	cp b			;4d8b   ; sin repeticiones: tal cual
	ret z			;4d8c
	ld c,a			;4d8d
	ld (0e01ah),a		;4d8e   ; apuntada para repetir
	ld a,b			;4d91   ; los 3 bits altos: cuantas mas
	rlca			;4d92
	rlca			;4d93
	rlca			;4d94
	and 007h		;4d95
	cp 007h		;4d97   ; 7: la cuenta va en el byte siguiente (total = ese byte)
	jr nz,L_4D9E		;4d99
	ld a,(hl)			;4d9b
	inc hl			;4d9c
	dec a			;4d9d
L_4D9E:
	ld (0e019h),a		;4d9e   ; 0xE019 = las que quedan
	ld a,c			;4da1
	ret			;4da2
pinta_marco:		; el marco del marcador (columnas 0x18-0x1F, patrones 4 y 5 de los lados) y sus textos (b7:4DD4)
	call vdp_sin_irq		;4da3   ; vdp_sin_irq: R1 = 0xC2
	ld hl,03838h		;4da6   ; desde la columna 0x18 de la fila 1
	ld b,016h		;4da9   ; 22 filas
	ld a,(00007h)		;4dab   ; el puerto de escritura del VDP (0x98)
	ld c,a			;4dae   ; en C
L_4DAF:
	call 00053h		;4daf   ; BIOS SETWRT - Enables VDP to write
	ld d,006h		;4db2
	ex (sp),hl			;4db4   ; espera para el VDP
	ex (sp),hl			;4db5
	ld a,004h		;4db6   ; el borde izquierdo (4), 6 en blanco (0) y el derecho (5)
	out (c),a		;4db8
	xor a			;4dba
L_4DBB:
	ex (sp),hl			;4dbb   ; espera para el VDP
	ex (sp),hl			;4dbc
	out (c),a		;4dbd
	dec d			;4dbf   ; 6 en blanco
	jr nz,L_4DBB		;4dc0
	ex (sp),hl			;4dc2   ; espera para el VDP
	ex (sp),hl			;4dc3
	ld a,005h		;4dc4   ; el borde derecho
	out (c),a		;4dc6
	ld de,00020h		;4dc8   ; la fila siguiente
	add hl,de			;4dcb
	djnz L_4DAF		;4dcc
	ld hl,04dd4h		;4dce   ; los textos del marcador
	jp pinta_texto		;4dd1   ; pinta_texto: [VRAM][caracteres..0xFF] hasta 0xFFFF, desde HL

; ----------------------------------------------------------------------
; DATOS txt_marcador: los textos del marcador: [VRAM][patrones..0xFF]...,
;   0xFFFF acaba
;   0x4dd4..0x4e37  (99 bytes)
DATA_txt_marcador:
	defb 018h,038h,001h,002h,002h,002h,002h,002h,002h,003h,0ffh,0f8h,03ah,006h,007h,007h	; 4dd4  .8..........:...
	defb 007h,007h,007h,007h,008h,0ffh,039h,038h,009h,00ah,00bh,00ch,00dh,0ffh,019h,039h	; 4de4  ......98.......9
	defb 01bh,00eh,01ch,01dh,01eh,01fh,0ffh,059h,039h,01bh,00eh,01ch,01dh,0ffh,019h,03ah	; 4df4  .......Y9......:
	defb 00eh,00fh,00ch,010h,0ffh,098h,039h,006h,007h,007h,007h,007h,007h,007h,008h,0ffh	; 4e04  ......9.........
	defb 0b8h,039h,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0ffh,0d8h,039h,0feh,0feh,0feh	; 4e14  .9..........9...
	defb 0feh,0feh,0feh,0feh,0feh,0ffh,0f8h,039h,001h,002h,002h,002h,002h,002h,002h,003h	; 4e24  .......9........
	defb 0ffh,0ffh,0ffh	; 4e34

; ======================================================================
; CODIGO 0x4e37..0x4f30  (249 bytes)
; ======================================================================


pinta_texto:		; [VRAM][caracteres..0xFF] hasta 0xFFFF, desde HL (vector 0x4022)
	call vdp_sin_irq		;4e37   ; vdp_sin_irq: R1 = 0xC2
	ld a,(00007h)		;4e3a   ; el puerto de escritura del VDP (0x98)
	ld c,a			;4e3d   ; en C
L_4E3E:
	ld e,(hl)			;4e3e   ; la direccion en la VRAM
	inc hl			;4e3f
	ld d,(hl)			;4e40
	inc hl			;4e41
	ld a,d			;4e42   ; 0xFFFF: se acabo
	and e			;4e43
	cp 0ffh		;4e44
	jp z,vdp_con_irq		;4e46   ; vdp_con_irq: R1 = 0xE2
	ex de,hl			;4e49
	call 00053h		;4e4a   ; BIOS SETWRT - Enables VDP to write
	ex de,hl			;4e4d
L_4E4E:
	ld a,(hl)			;4e4e   ; los caracteres hasta 0xFF
	inc hl			;4e4f
	cp 0ffh		;4e50
	jr z,L_4E3E		;4e52
	out (c),a		;4e54
	ex (sp),hl			;4e56   ; espera para el VDP
	ex (sp),hl			;4e57
	jr L_4E4E		;4e58
pinta_objetos:		; el recuadro ITEM: un icono de 2x2 por cada cosa que se tiene (0xE020, 0xE01F, 0xE021, bits de 0xE01D, 0xE0A4 veces el 0x0C); los huecos que quedan, en blanco
	ld a,0ffh		;4e5a   ; 0xE03F = -1: ningun hueco usado
	ld (0e03fh),a		;4e5c   ; 0xE03F hueco de ITEM (b7:4EEB)
	ld a,(0e020h)		;4e5f   ; 0xE020: 0 -> icono 2, 2 -> 3, otro -> 4
	or a			;4e62
	jr nz,L_4E69		;4e63
	ld a,002h		;4e65
	jr L_4E73		;4e67
L_4E69:
	cp 002h		;4e69
	jr nz,L_4E71		;4e6b
	ld a,003h		;4e6d
	jr L_4E73		;4e6f
L_4E71:
	ld a,004h		;4e71
L_4E73:
	call pon_icono		;4e73   ; pon_icono: A = icono
	ld a,(0e01fh)		;4e76   ; 0xE01F (1-3): icono 0, 1 o 1
	or a			;4e79
	jr z,L_4E85		;4e7a
	cp 003h		;4e7c
	jr nz,L_4E81		;4e7e
	dec a			;4e80
L_4E81:
	dec a			;4e81
	call pon_icono		;4e82   ; pon_icono: A = icono
L_4E85:
	ld a,(0e021h)		;4e85   ; 0xE021: icono 0xE021 + 4
	or a			;4e88
	jr z,L_4E90		;4e89
	add a,004h		;4e8b
	call pon_icono		;4e8d   ; pon_icono: A = icono
L_4E90:
	ld a,(0e01dh)		;4e90   ; 0xE01D bit 0: icono 7
	bit 0,a		;4e93
	jr z,L_4E9C		;4e95
	ld a,007h		;4e97
	call pon_icono		;4e99   ; pon_icono: A = icono
L_4E9C:
	ld a,(0e01dh)		;4e9c   ; bit 1: icono 9
	bit 1,a		;4e9f
	jr z,L_4EA8		;4ea1
	ld a,009h		;4ea3
	call pon_icono		;4ea5   ; pon_icono: A = icono
L_4EA8:
	ld a,(0e01dh)		;4ea8   ; bit 2: icono 8
	bit 2,a		;4eab
	jr z,L_4EB4		;4ead
	ld a,008h		;4eaf
	call pon_icono		;4eb1   ; pon_icono: A = icono
L_4EB4:
	ld a,(0e0a4h)		;4eb4   ; 0xE0A4 veces el icono 0x0C
	or a			;4eb7
	jr z,L_4EC4		;4eb8
	ld b,a			;4eba
L_4EBB:
	push bc			;4ebb
	ld a,00ch		;4ebc
	call pon_icono		;4ebe   ; pon_icono: A = icono
	pop bc			;4ec1
	djnz L_4EBB		;4ec2
L_4EC4:
	ld a,(0e03fh)		;4ec4   ; el hueco siguiente (si no son los 9) en blanco
	cp 008h		;4ec7
	ret z			;4ec9
	inc a			;4eca
	call dir_hueco		;4ecb   ; dir_hueco: HL = la VRAM del hueco A
	call vdp_sin_irq		;4ece   ; vdp_sin_irq: R1 = 0xC2
	xor a			;4ed1
	call 0004dh		;4ed2   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;4ed5
	xor a			;4ed6
	call 0004dh		;4ed7   ; BIOS WRTVRM - Writes data in VRAM
	ld de,0001fh		;4eda
	add hl,de			;4edd
	xor a			;4ede
	call 0004dh		;4edf   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;4ee2
	xor a			;4ee3
	call 0004dh		;4ee4   ; BIOS WRTVRM - Writes data in VRAM
	jp vdp_con_irq		;4ee7   ; vdp_con_irq: R1 = 0xE2
pon_icono:		; A = icono: en el hueco siguiente (0xE03F) los patrones 0xC0 + icono*4 .. +3, en 2x2
	ex af,af'			;4eea
	ld a,(0e03fh)		;4eeb   ; el hueco siguiente
	inc a			;4eee
	ld (0e03fh),a		;4eef   ; 0xE03F hueco de ITEM (b7:4EEB)
	call dir_hueco		;4ef2   ; dir_hueco: HL = la VRAM del hueco A
L_4EF5:
	push bc			;4ef5
	call vdp_sin_irq		;4ef6   ; vdp_sin_irq: R1 = 0xC2
	call 00053h		;4ef9   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;4efc   ; el puerto de escritura del VDP (0x98)
	ld c,a			;4eff   ; en C
	ex af,af'			;4f00
	add a,a			;4f01   ; el primer patron: 0xC0 + icono * 4
	add a,a			;4f02
	add a,0c0h		;4f03
	ex (sp),hl			;4f05   ; espera para el VDP
	ex (sp),hl			;4f06
	out (c),a		;4f07
	inc a			;4f09
	ex (sp),hl			;4f0a   ; espera para el VDP
	ex (sp),hl			;4f0b
	out (c),a		;4f0c
	ex af,af'			;4f0e
	ld de,00020h		;4f0f   ; la fila de abajo
	add hl,de			;4f12
	call 00053h		;4f13   ; BIOS SETWRT - Enables VDP to write
	ex af,af'			;4f16
	ex (sp),hl			;4f17   ; espera para el VDP
	ex (sp),hl			;4f18
	inc a			;4f19
	out (c),a		;4f1a
	ex (sp),hl			;4f1c   ; espera para el VDP
	ex (sp),hl			;4f1d
	inc a			;4f1e
	out (c),a		;4f1f
	pop bc			;4f21
	ret			;4f22
dir_hueco:		; HL = la VRAM del hueco A (tabla b7:4F30)
	add a,a			;4f23
	ld e,a			;4f24   ; hueco * 2
	ld d,000h		;4f25
	ld hl,04f30h		;4f27   ; la tabla b7:4F30
	add hl,de			;4f2a
	ld a,(hl)			;4f2b   ; HL = la palabra
	inc hl			;4f2c
	ld h,(hl)			;4f2d
	ld l,a			;4f2e
	ret			;4f2f

; ----------------------------------------------------------------------
; DATOS huecos_item: la VRAM de los 9 huecos del recuadro ITEM (3x3, 2x2
;   patrones cada uno)
;   0x4f30..0x4f42  (18 bytes)
DATA_huecos_item:
	defw 03a39h,03a3bh,03a3dh	; 4f30
	defw 03a79h,03a7bh,03a7dh	; 4f36
	defw 03ab9h,03abbh,03abdh	; 4f3c

; ======================================================================
; CODIGO 0x4f42..0x4fb2  (112 bytes)
; ======================================================================


vida_maxima:		; 0xE022 = (bits puestos de 0xE061-0xE062 + 2) * 16 (como mucho 15*16): la vida maxima, y la barra POWER
	ld hl,(0e061h)		;4f42   ; los bits de 0xE061 y 0xE062...
	ld a,h			;4f45
	call cuenta_bits		;4f46   ; cuenta_bits: A = cuantos bits puestos tiene A
	ld h,a			;4f49
	ld a,l			;4f4a
	call cuenta_bits		;4f4b   ; cuenta_bits: A = cuantos bits puestos tiene A
	add a,h			;4f4e
	cp 00dh		;4f4f   ; ...como mucho 13
	jr c,L_4F55		;4f51
	ld a,00dh		;4f53
L_4F55:
	inc a			;4f55   ; + 2, por 16
	inc a			;4f56
	add a,a			;4f57   ; * 16
	add a,a			;4f58
	add a,a			;4f59
	add a,a			;4f5a
	ld (0e022h),a		;4f5b   ; 0xE022 vida maxima (b7:4F5B)
pinta_power:		; la barra POWER: 0xE03D (la vida) de 0xE022 (la maxima), de 16 en 16, dos patrones por trozo (tabla b7:4FB2)
	call vdp_sin_irq		;4f5e   ; vdp_sin_irq: R1 = 0xC2
	ld a,(0e022h)		;4f61   ; D = la maxima
	ld d,a			;4f64
	ld a,(0e03dh)		;4f65   ; E = la que queda
	ld e,a			;4f68
	ld c,000h		;4f69
L_4F6B:
	ld a,c			;4f6b   ; HL = la VRAM del trozo C
	exx			;4f6c
	add a,a			;4f6d
	ld l,a			;4f6e   ; HL = A
	ld h,000h		;4f6f
	ld de,04fb2h		;4f71
	add hl,de			;4f74
	ld a,(hl)			;4f75   ; HL = la palabra de (HL)
	inc hl			;4f76
	ld h,(hl)			;4f77
	ld l,a			;4f78
	exx			;4f79
	ld a,e			;4f7a
	exx			;4f7b
	cp 008h		;4f7c   ; el patron de la izquierda: lleno hasta 8
	jr c,L_4F82		;4f7e
	ld a,008h		;4f80
L_4F82:
	cpl			;4f82   ; 0x1A - lo que hay (0-8)
	add a,01ah		;4f83
	call 0004dh		;4f85   ; BIOS WRTVRM - Writes data in VRAM
	exx			;4f88
	ld a,e			;4f89
	exx			;4f8a
	cp 010h		;4f8b   ; el de la derecha: 8-16
	jr nc,L_4F97		;4f8d
	cp 008h		;4f8f
	jr nc,L_4F99		;4f91
	ld a,008h		;4f93
	jr L_4F99		;4f95
L_4F97:
	ld a,010h		;4f97
L_4F99:
	cpl			;4f99
	add a,022h		;4f9a
	inc hl			;4f9c
	call 0004dh		;4f9d   ; BIOS WRTVRM - Writes data in VRAM
	exx			;4fa0   ; 16 menos de vida
	ld a,e			;4fa1
	sub 010h		;4fa2
	jr nc,L_4FA7		;4fa4
	xor a			;4fa6
L_4FA7:
	ld e,a			;4fa7
	ld a,d			;4fa8   ; 16 menos de maxima: con 0 se acaba
	sub 010h		;4fa9
	jp z,vdp_con_irq		;4fab   ; vdp_con_irq: R1 = 0xE2
	ld d,a			;4fae
	inc c			;4faf
	jr L_4F6B		;4fb0

; ----------------------------------------------------------------------
; DATOS trozos_power: la VRAM de los 15 trozos de la barra POWER
;   0x4fb2..0x4fd0  (30 bytes)
DATA_trozos_power:
	defw 03859h,0385bh,0385dh	; 4fb2
	defw 03879h,0387bh,0387dh	; 4fb8
	defw 03899h,0389bh,0389dh	; 4fbe
	defw 038b9h,038bbh,038bdh	; 4fc4
	defw 038d9h,038dbh,038ddh	; 4fca

; ======================================================================
; CODIGO 0x4fd0..0x5008  (56 bytes)
; ======================================================================


pinta_cifras:		; HL en decimal en la VRAM DE, 5 cifras y un 0 detras (el dinero se guarda dividido por 10)
	call vdp_sin_irq		;4fd0   ; vdp_sin_irq: R1 = 0xC2
	call 00053h		;4fd3   ; BIOS SETWRT - Enables VDP to write
	exx			;4fd6
	ld hl,05008h		;4fd7   ; las potencias de 10 (b7:5008)
	exx			;4fda
	ex de,hl			;4fdb
	ld a,(00007h)		;4fdc   ; el puerto de escritura del VDP (0x98)
	ld c,a			;4fdf   ; en C
	ld b,004h		;4fe0   ; 4 cifras restando
L_4FE2:
	exx			;4fe2
	ld e,(hl)			;4fe3   ; DE = la potencia de 10
	inc hl			;4fe4
	ld d,(hl)			;4fe5
	inc hl			;4fe6
	push de			;4fe7
	exx			;4fe8
	pop de			;4fe9
	xor a			;4fea   ; A cuenta cuantas veces se resta
L_4FEB:
	inc a			;4feb   ; cuantas veces cabe
	or a			;4fec   ; sin acarreo
	sbc hl,de		;4fed   ; HL - DE
	jr nc,L_4FEB		;4fef
	add hl,de			;4ff1
	add a,02fh		;4ff2   ; la cifra (0x30 = '0', +1 de la cuenta)
	out (c),a		;4ff4
	djnz L_4FE2		;4ff6
	ex (sp),hl			;4ff8   ; espera para el VDP
	ex (sp),hl			;4ff9
	ld a,l			;4ffa   ; las unidades
	add a,030h		;4ffb
	out (c),a		;4ffd
	ex (sp),hl			;4fff   ; espera para el VDP
	ex (sp),hl			;5000
	ld a,030h		;5001   ; y el 0 de detras
	out (c),a		;5003
	jp vdp_con_irq		;5005   ; vdp_con_irq: R1 = 0xE2

; ----------------------------------------------------------------------
; DATOS potencias: 10000, 1000, 100, 10
;   0x5008..0x5010  (8 bytes)
DATA_potencias:
	defw 02710h,003e8h,00064h,0000ah	; 5008

; ======================================================================
; CODIGO 0x5010..0x5048  (56 bytes)
; ======================================================================


cuenta_bits:		; A = cuantos bits puestos tiene A
	ld bc,00800h		;5010
L_5013:
	rlca			;5013
	jr nc,L_5017		;5014
	inc c			;5016
L_5017:
	djnz L_5013		;5017
	ld a,c			;5019
	ret			;501a
find_max:		; 0xE04E = el maximo de dinero por los bits de 0xE063-0xE064 (tabla b7:5048), pintado en FIND MAX
	ld hl,(0e063h)		;501b   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ld a,h			;501e
	call cuenta_bits		;501f   ; cuenta_bits: A = cuantos bits puestos tiene A
	ld h,a			;5022
	ld a,l			;5023
	call cuenta_bits		;5024   ; cuenta_bits: A = cuantos bits puestos tiene A
	add a,h			;5027
	add a,a			;5028   ; la entrada (bits * 2)
	ld l,a			;5029   ; HL = A
	ld h,000h		;502a
	ld de,05048h		;502c
	add hl,de			;502f
	ld a,(hl)			;5030   ; HL = la palabra de (HL)
	inc hl			;5031
	ld h,(hl)			;5032
	ld l,a			;5033
	ld (0e04eh),hl		;5034   ; 0xE04E tope de dinero (b7:5034)
	ex de,hl			;5037
	ld hl,03939h		;5038   ; en la VRAM 0x3939
	jp pinta_cifras		;503b   ; pinta_cifras: HL en decimal en la VRAM DE, 5 cifras y un 0 detras
pinta_find:		; el dinero (0xE050) en la VRAM 0x3979
	ld de,(0e050h)		;503e   ; 0xE050 dinero (b7:503E)
	ld hl,03979h		;5042
	jp pinta_cifras		;5045   ; pinta_cifras: HL en decimal en la VRAM DE, 5 cifras y un 0 detras

; ----------------------------------------------------------------------
; DATOS tope_find: el maximo de dinero por bolsas: 100, 200, 300, 400, 500,
;   600, 800, 1000, 1500, 2000, 3000, 4000, 5000, 7500, 10000 (x10 en
;   pantalla)
;   0x5048..0x5066  (30 bytes)
DATA_tope_find:
	defw 00064h,000c8h,0012ch,00190h,001f4h	; 5048
	defw 00258h,00320h,003e8h,005dch,007d0h	; 5052
	defw 00bb8h,00fa0h,01388h,01d4ch,02710h	; 505c

; ======================================================================
; CODIGO 0x5066..0x5091  (43 bytes)
; ======================================================================


pinta_cristales:		; "CRYSTAL" y un patron 0xF8 por cada bit de 0xE05F (7 cristales)
	call vdp_sin_irq		;5066   ; vdp_sin_irq: R1 = 0xC2
	ld hl,05091h		;5069   ; "CRYSTAL" en 0x39B8
	ld de,039b8h		;506c
	ld bc,00007h		;506f
	call a_vram		;5072   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,(0e05fh)		;5075   ; C = los cristales
	ld c,a			;5078
	ld b,007h		;5079
	ld hl,039d9h		;507b
L_507E:
	rr c		;507e   ; un bit cada uno
	jr nc,L_508B		;5080
	push hl			;5082
	push bc			;5083
	ld a,0f8h		;5084   ; el patron del cristal
	call 0004dh		;5086   ; BIOS WRTVRM - Writes data in VRAM
	pop bc			;5089
	pop hl			;508a
L_508B:
	inc hl			;508b
	djnz L_507E		;508c
	jp vdp_con_irq		;508e   ; vdp_con_irq: R1 = 0xE2

; ----------------------------------------------------------------------
; DATOS txt_crystal: "CRYSTAL"
;   0x5091..0x5098  (7 bytes)
DATA_txt_crystal:
	defb 043h,052h,059h,053h,054h,041h,04ch	; 5091

; ======================================================================
; CODIGO 0x5098..0x524e  (438 bytes)
; ======================================================================


a_cueva:		; (vector 0x401C) entra en una sala cerrada: pantalla apagada, los graficos del grupo 0xE094 (b3 funcion 1), sala vacia con marco, y a la funcion que se empujo en A
	call pantalla_off		;5098   ; pantalla_off: R1 = 0x80
	xor a			;509b   ; 0xE054 = 0, 0xE0A3 = 1
	ld (0e054h),a		;509c
	inc a			;509f
	ld (0e0a3h),a		;50a0
	ld a,061h		;50a3   ; b3 funcion 1 (0x61) por 0x472A: tabla de 4 bytes por 0xE094
	call busca		;50a5   ; b3 funcion 0x01 (HL = su puntero)
	ld a,(0e094h)		;50a8
	add a,a			;50ab   ; * 4
	add a,a			;50ac
	ld e,a			;50ad   ; DE = A
	ld d,000h		;50ae
	add hl,de			;50b0
	ld e,(hl)			;50b1   ; los patrones (0x100 bytes) a los tres tercios: 0x0300, 0x0B00, 0x1300
	inc hl			;50b2
	ld d,(hl)			;50b3
	inc hl			;50b4
	push hl			;50b5
	ex de,hl			;50b6
	ld de,00300h		;50b7
	ld bc,00100h		;50ba
	push hl			;50bd
	call a_vram		;50be   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop hl			;50c1
	push hl			;50c2
	ld de,00b00h		;50c3
	ld bc,00100h		;50c6
	call a_vram		;50c9   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop hl			;50cc
	ld de,01300h		;50cd
	ld bc,00100h		;50d0
	call a_vram		;50d3   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop hl			;50d6
	ld a,(hl)			;50d7   ; los colores a 0x2300, 0x2B00, 0x3300
	inc hl			;50d8
	ld h,(hl)			;50d9
	ld l,a			;50da
	push hl			;50db
	ld de,02300h		;50dc
	ld bc,00100h		;50df
	call a_vram		;50e2   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop hl			;50e5
	push hl			;50e6
	ld de,02b00h		;50e7
	ld bc,00100h		;50ea
	call a_vram		;50ed   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop hl			;50f0
	ld de,03300h		;50f1
	ld bc,00100h		;50f4
	call a_vram		;50f7   ; a_vram: copia BC bytes de HL a la VRAM DE
	call borra_objetos		;50fa   ; sin objetos ni sprites
	xor a			;50fd
	ld (0e00bh),a		;50fe   ; 0xE00B bytes de sprites a volcar (b7:527E)
	ld a,0d0h		;5101
	ld hl,03b00h		;5103
	call 0004dh		;5106   ; BIOS WRTVRM - Writes data in VRAM
	call limpia_24x24		;5109   ; la zona de juego a espacios
	ld hl,03800h		;510c   ; la fila 0: los patrones 0x60, 0x61 doce veces (24 columnas)
	call 00053h		;510f   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;5112   ; el puerto de escritura del VDP (0x98)
	ld c,a			;5115   ; en C
	ld b,00ch		;5116
	ld a,060h		;5118
L_511A:
	ex (sp),hl			;511a   ; espera para el VDP
	ex (sp),hl			;511b
	out (c),a		;511c
	ex (sp),hl			;511e   ; espera para el VDP
	ex (sp),hl			;511f
	inc a			;5120
	out (c),a		;5121
	dec a			;5123
	djnz L_511A		;5124
	ld hl,03820h		;5126   ; la fila 1: 0x62, 0x63
	call 00053h		;5129   ; BIOS SETWRT - Enables VDP to write
	ld b,00ch		;512c
	ld a,062h		;512e
L_5130:
	ex (sp),hl			;5130   ; espera para el VDP
	ex (sp),hl			;5131
	out (c),a		;5132   ; 0x62 y 0x63 alternos
	inc a			;5134
	ex (sp),hl			;5135   ; espera para el VDP
	ex (sp),hl			;5136
	out (c),a		;5137
	dec a			;5139   ; la pareja otra vez
	djnz L_5130		;513a
	ld b,00bh		;513c   ; 11 parejas de filas: los lados con 0x60-0x63 en las columnas 0-1 y 22-23
	ld hl,03840h		;513e   ; desde la fila 2
L_5141:
	call 00053h		;5141   ; BIOS SETWRT - Enables VDP to write
	ld a,060h		;5144
	ex (sp),hl			;5146   ; espera para el VDP
	ex (sp),hl			;5147
	out (c),a		;5148
	inc a			;514a
	ex (sp),hl			;514b   ; espera para el VDP
	ex (sp),hl			;514c
	out (c),a		;514d
	ld de,00016h		;514f
	add hl,de			;5152
	call 00053h		;5153   ; BIOS SETWRT - Enables VDP to write
	ld a,060h		;5156
	ex (sp),hl			;5158   ; espera para el VDP
	ex (sp),hl			;5159
	out (c),a		;515a
	inc a			;515c
	ex (sp),hl			;515d   ; espera para el VDP
	ex (sp),hl			;515e
	out (c),a		;515f
	ld de,0000ah		;5161
	add hl,de			;5164
	call 00053h		;5165   ; BIOS SETWRT - Enables VDP to write
	ld a,062h		;5168
	ex (sp),hl			;516a   ; espera para el VDP
	ex (sp),hl			;516b
	out (c),a		;516c
	ex (sp),hl			;516e   ; espera para el VDP
	ex (sp),hl			;516f
	inc a			;5170
	out (c),a		;5171
	ld de,00016h		;5173
	add hl,de			;5176
	call 00053h		;5177   ; BIOS SETWRT - Enables VDP to write
	ld a,062h		;517a
	ex (sp),hl			;517c   ; espera para el VDP
	ex (sp),hl			;517d
	out (c),a		;517e
	inc a			;5180
	ex (sp),hl			;5181   ; espera para el VDP
	ex (sp),hl			;5182
	out (c),a		;5183
	ld de,0000ah		;5185
	add hl,de			;5188
	djnz L_5141		;5189
	ld a,093h		;518b   ; b4 funcion 0x13 (0x93): 0x440 bytes de sprites a 0x1800
	call busca		;518d   ; b4 funcion 0x13 (HL = su puntero)
	ld de,01800h		;5190
	ld bc,00440h		;5193
	call a_vram		;5196   ; a_vram: copia BC bytes de HL a la VRAM DE
	pop af			;5199   ; A = la funcion empujada por quien llamo (ld a,n / push af / jp 0x401C)
	jp salta		;519a   ; salta: busca y salta a la funcion
game_over:		; silencio, la vida a 0, 0x20 cuadros, sonido 0x2D, 16 trozos que salen del jugador 0x100 cuadros, la mitad del dinero, b1 funcion 6 y espera el disparo para volver al titulo
	ld a,022h		;519d
	call salta		;519f   ; b1 funcion 0x02: calla
	xor a			;51a2   ; POWER a 0
	ld (0e03dh),a		;51a3   ; 0xE03D vida (b7:4F65)
	call pinta_power		;51a6   ; pinta_power: la barra POWER
	ld b,020h		;51a9
L_51AB:
	push bc			;51ab
	call espera_cuadro		;51ac   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	pop bc			;51af
	djnz L_51AB		;51b0
	ld a,02dh		;51b2   ; sonido 0x2D
	call sonido		;51b4   ; sonido 0x2D
	ld hl,(0d001h)		;51b7   ; la posicion del jugador
	push hl			;51ba
	call borra_objetos		;51bb   ; borra_objetos: los 32 objetos de 0xD000 a cero
	call oculta_sprites		;51be   ; oculta_sprites: 0xE00B = 0 y Y = 0xD0 en el primer atributo
	pop hl			;51c1
	ld ix,0d000h		;51c2   ; 16 objetos de tipo 0x40 en ella, cada uno con su numero en +0x1B
	ld b,010h		;51c6
	ld de,00030h		;51c8
L_51CB:
	ld (ix+001h),l		;51cb   ; +0x01 Y
	ld (ix+002h),h		;51ce   ; +0x02 X
	ld (ix+000h),040h		;51d1   ; +0x00 tipo
	ld (ix+01bh),b		;51d5
	add ix,de		;51d8
	djnz L_51CB		;51da
	ld bc,00100h		;51dc   ; 0x100 cuadros moviendo los objetos
L_51DF:
	push bc			;51df
	call espera_cuadro		;51e0   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call mueve_objetos		;51e3   ; mueve_objetos: la rutina de cada objeto por su tipo
	pop bc			;51e6
	dec bc			;51e7
	ld a,b			;51e8   ; BC = 0?
	or c			;51e9
	jr nz,L_51DF		;51ea
	call vdp_sin_irq		;51ec   ; vdp_sin_irq: R1 = 0xC2
	ld a,(0e0a2h)		;51ef   ; 0xE0A2 = 0: borra el centro del marcador (6 filas de 12)
	or a			;51f2
	jr nz,L_520C		;51f3
	ld hl,03966h		;51f5
	ld b,006h		;51f8
L_51FA:
	push bc			;51fa
	push hl			;51fb
	ld bc,0000ch		;51fc
	ld a,020h		;51ff
	call 00056h		;5201   ; BIOS FILVRM - Fills VRAM with value
	pop hl			;5204
	ld de,00020h		;5205
	add hl,de			;5208
	pop bc			;5209
	djnz L_51FA		;520a
L_520C:
	ld hl,0524eh		;520c   ; "GAME OVER" (b7:524E) en 0x3987
	ld de,03987h		;520f
	ld bc,0000ah		;5212
	call a_vram		;5215   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld hl,(0e050h)		;5218   ; el dinero a la mitad
	srl h		;521b
	rr l		;521d
	ld (0e050h),hl		;521f   ; 0xE050 dinero (b7:503E)
	call pinta_find		;5222   ; pinta_find: el dinero
	ld a,026h		;5225   ; b1 funcion 6
	call salta		;5227   ; b1 funcion 0x06: hace_contrasena
	ld a,005h		;522a   ; 0xE075 = 5 y sonido 5
	ld (0e075h),a		;522c   ; 0xE075 el disparo se ha soltado (b7:451A)
	call sonido		;522f   ; sonido: pide el sonido A
L_5232:
	call espera_cuadro		;5232   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call lee_mando		;5235   ; lee_mando: 0xE000 = mandos 1 y 2 + cursores y espacio
	ld a,(0e000h)		;5238   ; espera el disparo (soltado antes)
	bit 4,a		;523b
	jr z,L_5245		;523d
	xor a			;523f
	ld (0e075h),a		;5240   ; 0xE075 el disparo se ha soltado (b7:451A)
	jr L_5232		;5243
L_5245:
	ld a,(0e075h)		;5245   ; 0xE075 el disparo se ha soltado (b7:451A)
	or a			;5248
	jr nz,L_5232		;5249
	jp partida_nueva		;524b   ; al titulo

; ----------------------------------------------------------------------
; DATOS txt_game_over: "GAME  OVER" en los patrones del juego
;   0x524e..0x5258  (10 bytes)
DATA_txt_game_over:
	defb 047h,041h,04dh,045h,020h,020h,04fh,056h,045h,052h	; 524e  GAME  OVER

; ======================================================================
; CODIGO 0x5258..0x52dd  (133 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== la interrupcion (H.KEYI -> aqui): cuenta el cuadro, los sprites, el sonido; sale sin pasar por la BIOS =====
; ----------------------------------------------------------------------
interrupcion:		; quita la vuelta a la BIOS, lee S#0, sube 0xE002, vuelca los sprites (b7:527E), el sonido (b1 funcion 1) y sale con los pops de la BIOS, SIN `ei` (lo pone b1:8030)
	pop af			;5258   ; la vuelta a la BIOS fuera: se sale por aqui
	call 0013eh		;5259   ; BIOS RDVDP - Reads VDP status register | RDVDP: borra la peticion
	ex af,af'			;525c
	ld hl,0e002h		;525d   ; un cuadro mas (b7:42B6 lo espera)
	inc (hl)			;5260
	call vdp_sin_irq		;5261   ; vdp_sin_irq: R1 = 0xC2
	call vuelca_sprites		;5264   ; los atributos de sprite a la VRAM
	ld a,021h		;5267   ; b1 funcion 1: el sonido de este cuadro (vuelve con el banco que habia)
	call llama		;5269   ; b1 funcion 0x01: cuadro_sonido
	call vdp_con_irq		;526c   ; vdp_con_irq: R1 = 0xE2
	pop ix		;526f   ; los registros como los guardo la BIOS en 0x0038...
	pop iy		;5271
	pop af			;5273
	pop bc			;5274
	pop de			;5275
	pop hl			;5276
	ex af,af'			;5277
	exx			;5278
	pop af			;5279
	pop bc			;527a
	pop de			;527b
	pop hl			;527c
	ret			;527d   ; ...y vuelve al programa
vuelca_sprites:		; 0xE00B bytes de atributos de la RAM 0xE00C00 a la VRAM 0x3B00 y un 0xD0 detras; con 16 o mas sprites, un cuadro si y otro no al reves (parpadeo en vez de desaparecer)
	ld a,(0e00bh)		;527e   ; 0xE00B = los bytes de atributos (4 por sprite); 0: nada
	or a			;5281
	ret z			;5282
	ex af,af'			;5283
	bit 6,a		;5284   ; bit 6 (16 sprites o mas)...
	jr z,L_5290		;5286
	ld hl,0e00dh		;5288   ; ...0xE00D cuenta los cuadros: los impares al reves
	inc (hl)			;528b
	bit 0,(hl)		;528c
	jr z,L_52AB		;528e
L_5290:
	ld hl,03b00h		;5290
	call 00053h		;5293   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;5296   ; el puerto de escritura del VDP (0x98)
	ld c,a			;5299   ; en C
	ld a,(0e00bh)		;529a   ; B = los bytes
	ld b,a			;529d
	ld hl,(0e00bh)		;529e   ; HL = 0xE00C * 256: la lista en RAM
	ld l,000h		;52a1
L_52A3:
	outi		;52a3   ; en orden
	ex (sp),hl			;52a5   ; espera para el VDP
	ex (sp),hl			;52a6
	jr nz,L_52A3		;52a7
	jr L_52D8		;52a9
L_52AB:
	ld hl,03b00h		;52ab   ; al reves: del ultimo sprite al primero, de 4 en 4
	call 00053h		;52ae   ; BIOS SETWRT - Enables VDP to write
	ld hl,(0e00bh)		;52b1   ; 0xE00B bytes de sprites a volcar (b7:527E)
	ld a,l			;52b4
	exx			;52b5
	ld b,a			;52b6   ; B = los sprites
	srl b		;52b7
	srl b		;52b9
	exx			;52bb
	ld de,0fffch		;52bc   ; HL = el ultimo
	add hl,de			;52bf
	ld a,(00007h)		;52c0   ; el puerto de escritura del VDP (0x98)
	ld c,a			;52c3   ; en C
	exx			;52c4
L_52C5:
	exx			;52c5
	ld b,004h		;52c6   ; sus 4 bytes
L_52C8:
	ld a,(hl)			;52c8   ; un byte del atributo
	out (c),a		;52c9
	inc hl			;52cb   ; espera para el VDP
	ex (sp),hl			;52cc   ; espera para el VDP
	ex (sp),hl			;52cd
	djnz L_52C8		;52ce   ; los 4
	ld de,0fff8h		;52d0   ; el anterior
	add hl,de			;52d3
	exx			;52d4
	djnz L_52C5		;52d5   ; hasta el primero
	exx			;52d7
L_52D8:
	ld a,0d0h		;52d8   ; 0xD0: no hay mas sprites
	out (c),a		;52da
	ret			;52dc

; ----------------------------------------------------------------------
; DATOS casillas: los 32 tipos de casilla del mapa: 4 patrones cada uno
;   (arriba izquierda, arriba derecha, abajo izquierda, abajo derecha)
;   0x52dd..0x535d  (128 bytes)
DATA_casillas:
	defb 020h,020h,020h,020h	; 52dd
	defb 080h,080h,080h,080h	; 52e1
	defb 080h,080h,080h,088h	; 52e5
	defb 080h,080h,089h,080h	; 52e9
	defb 080h,08ah,080h,080h	; 52ed
	defb 08bh,080h,080h,080h	; 52f1
	defb 082h,082h,082h,082h	; 52f5
	defb 081h,081h,081h,081h	; 52f9
	defb 08fh,08fh,08eh,08eh	; 52fd
	defb 08ch,08dh,08ch,08dh	; 5301
	defb 0a5h,0a5h,0a5h,0a5h	; 5305
	defb 09dh,09dh,09dh,09dh	; 5309
	defb 09eh,09dh,09dh,09dh	; 530d
	defb 09dh,09fh,09dh,09dh	; 5311
	defb 09dh,09dh,0a0h,09dh	; 5315
	defb 09dh,09dh,09dh,0a1h	; 5319
	defb 09ch,09ch,09ch,09ch	; 531d
	defb 083h,083h,083h,083h	; 5321
	defb 084h,083h,083h,083h	; 5325
	defb 083h,085h,083h,083h	; 5329
	defb 083h,083h,086h,083h	; 532d
	defb 083h,083h,083h,087h	; 5331
	defb 090h,091h,092h,093h	; 5335
	defb 0a2h,0a2h,0a3h,0a3h	; 5339
	defb 0a4h,0a4h,0a3h,0a3h	; 533d
	defb 0a4h,0a4h,0a4h,0a4h	; 5341
	defb 0a2h,0a2h,0a4h,0a4h	; 5345
	defb 0aah,0abh,0ach,0adh	; 5349
	defb 0aeh,0afh,0b0h,0b1h	; 534d
	defb 0a6h,0a7h,0a8h,0a9h	; 5351
	defb 094h,095h,096h,097h	; 5355
	defb 098h,099h,09ah,09bh	; 5359

; ======================================================================
; CODIGO 0x535d..0x5582  (549 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== los objetos: 28 fichas de 0x30 bytes en 0xD000; +0 el tipo (0 libre) elige la rutina en b7:7F03 =====
; ----------------------------------------------------------------------
mueve_objetos:		; la rutina de cada objeto por su tipo (b7:7F03), con IX en la ficha; y cambia las listas de sprites
	ld b,01ch		;535d   ; 28 objetos
	ld ix,0d000h		;535f   ; 0xD000 Kelesis (objeto 0)
L_5363:
	push bc			;5363
	ld a,(ix+000h)		;5364   ; el tipo: 0 libre
	or a			;5367
	jp z,L_537C		;5368
	ld l,a			;536b   ; HL = la rutina del tipo
	ld h,000h		;536c
	add hl,hl			;536e
	ld de,07f03h		;536f
	add hl,de			;5372
	ld a,(hl)			;5373   ; HL = la palabra de (HL)
	inc hl			;5374
	ld h,(hl)			;5375
	ld l,a			;5376
	ld bc,L_537C		;5377   ; vuelve a b7:537C
	push bc			;537a
	jp (hl)			;537b
L_537C:
	ld bc,00030h		;537c   ; la ficha siguiente
	add ix,bc		;537f
	pop bc			;5381
	djnz L_5363		;5382
cambia_sprites:		; 0xE009-0xE00A <-> 0xE00B-0xE00C: la lista que se acaba de llenar pasa a la que vuelca la interrupcion
	call vdp_sin_irq		;5384   ; vdp_sin_irq: R1 = 0xC2
	ld hl,(0e009h)		;5387   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld de,(0e00bh)		;538a   ; 0xE00B bytes de sprites a volcar (b7:527E)
	ld e,000h		;538e
	ld (0e009h),de		;5390   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld (0e00bh),hl		;5394   ; 0xE00B bytes de sprites a volcar (b7:527E)
	jp vdp_con_irq		;5397   ; vdp_con_irq: R1 = 0xE2
mueve:		; segun los bits de +8: 3 (b7:5445), 4 (b7:546E), 7 lo quita, 0 mueve en Y, 1 en X, 2 (b7:5403)
	bit 3,(ix+008h)		;539a   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	call nz,acelera_y		;539e   ; acelera_y
	bit 4,(ix+008h)		;53a1   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	call nz,acelera_x		;53a5   ; acelera_x: igual en X
	ld c,(ix+008h)		;53a8   ; bit 7: fuera
	bit 7,c		;53ab
	jp nz,quita		;53ad   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
	bit 0,c		;53b0   ; bit 0: Y += velocidad
	call nz,mueve_y		;53b2   ; mueve_y: Y.fraccion
	bit 1,c		;53b5   ; bit 1: X += velocidad
	call nz,mueve_x		;53b7   ; mueve_x: X.fraccion
	bit 2,c		;53ba   ; bit 2
	ret z			;53bc
	jp anima		;53bd   ; anima: cada
mueve_y:		; Y.fraccion (+1, +5) += (+0x0A, +0x0B); fuera de 0-0xCF lo quita salvo que +7 bit 3
	ld h,(ix+001h)		;53c0   ; +0x01 Y
	ld l,(ix+005h)		;53c3   ; +0x05 fraccion de la Y
	ld e,(ix+00bh)		;53c6   ; +0x0B velocidad Y (baja)
	ld d,(ix+00ah)		;53c9   ; +0x0A velocidad Y (alta)
	add hl,de			;53cc
	ld (ix+001h),h		;53cd   ; +0x01 Y
	ld (ix+005h),l		;53d0   ; +0x05 fraccion de la Y
	ld a,h			;53d3
	or a			;53d4
	jr z,L_53DA		;53d5
	cp 0d0h		;53d7
	ret c			;53d9
L_53DA:
	bit 3,(ix+007h)		;53da   ; +0x07 estado (bit 7: ya preparado)
	ret nz			;53de
	xor a			;53df
	jp quita		;53e0   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
mueve_x:		; X.fraccion (+2, +6) += (+0x0C, +0x0D); de 0xB9 en adelante lo quita salvo que +7 bit 3
	ld h,(ix+002h)		;53e3   ; +0x02 X
	ld l,(ix+006h)		;53e6   ; +0x06 fraccion de la X
	ld e,(ix+00dh)		;53e9   ; +0x0D velocidad X (baja)
	ld d,(ix+00ch)		;53ec   ; +0x0C velocidad X (alta)
	add hl,de			;53ef
	ld (ix+002h),h		;53f0   ; +0x02 X
	ld (ix+006h),l		;53f3   ; +0x06 fraccion de la X
	ld a,h			;53f6
	cp 0b9h		;53f7
	ret c			;53f9
	bit 3,(ix+007h)		;53fa   ; +0x07 estado (bit 7: ya preparado)
	ret nz			;53fe
	xor a			;53ff
	call quita		;5400   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
anima:		; cada (+0x0F) cuadros (cuenta en +0x0E) el paso siguiente de la animacion: patron (+3) y color (+4, si no es 0) de la tabla (+0x12) en el indice +0x10 (de 2 en 2 hasta +0x11)
	dec (ix+00eh)		;5403   ; +0x0E cuenta de la animacion
	ret nz			;5406
	ld a,(ix+00fh)		;5407   ; recarga la cuenta
	ld (ix+00eh),a		;540a   ; +0x0E cuenta de la animacion
	ld e,(ix+010h)		;540d   ; HL = tabla + indice
	ld d,000h		;5410
	ld l,(ix+012h)		;5412   ; +0x12 tabla de animacion (baja)
	ld h,(ix+013h)		;5415   ; +0x13 tabla de animacion (alta)
	add hl,de			;5418
	ld a,(hl)			;5419   ; el patron
	ld (ix+003h),a		;541a   ; +0x03 patron del sprite
	inc hl			;541d
	ld a,(hl)			;541e   ; el color, si no es 0
	or a			;541f
	jr z,L_5425		;5420
	ld (ix+004h),a		;5422   ; +0x04 color del sprite
L_5425:
	ld a,e			;5425   ; el paso siguiente; al llegar a +0x11, al principio
	inc a			;5426
	inc a			;5427
	cp (ix+011h)		;5428   ; +0x11 fin de la animacion
	jp c,L_542F		;542b
	xor a			;542e
L_542F:
	ld (ix+010h),a		;542f   ; +0x10 paso de la animacion
	ret			;5432
copia_ficha:		; (SIN USO) 16 bytes de HL a +8..+0x17 de la ficha IX y +7 bit 7
	push ix		;5433   ; DE = IX + 8
	pop hl			;5435
	ld bc,00008h		;5436
	add hl,bc			;5439
	ex de,hl			;543a
	ld bc,00010h		;543b   ; 16 bytes
	ldir		;543e
	set 7,(ix+007h)		;5440   ; preparado
	ret			;5444
acelera_y:		; (+9) veces: la velocidad en Y (+0x0A, +0x0B) sube o baja en +0x16 hacia el destino Y (+0x14)
	ld b,(ix+009h)		;5445   ; +0x09 pasos de aceleracion por cuadro
L_5448:
	ld a,(ix+014h)		;5448   ; +0x14 destino Y
	ld e,(ix+00bh)		;544b   ; +0x0B velocidad Y (baja)
	ld d,(ix+00ah)		;544e   ; +0x0A velocidad Y (alta)
	ex de,hl			;5451
	ld d,000h		;5452
	ld e,(ix+016h)		;5454   ; +0x16 aceleracion Y
	cp (ix+001h)		;5457   ; +0x01 Y
	jr z,L_5466		;545a
	jr c,L_5469		;545c
	add hl,de			;545e
L_545F:
	ex de,hl			;545f
	ld (ix+00bh),e		;5460   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),d		;5463   ; +0x0A velocidad Y (alta)
L_5466:
	djnz L_5448		;5466
	ret			;5468
L_5469:
	or a			;5469   ; sin acarreo
	sbc hl,de		;546a   ; HL - DE
	jr L_545F		;546c
acelera_x:		; igual en X: velocidad (+0x0C, +0x0D), destino +0x15, paso +0x17
	ld b,(ix+009h)		;546e   ; +0x09 pasos de aceleracion por cuadro
L_5471:
	ld a,(ix+015h)		;5471   ; +0x15 destino X
	ld d,(ix+00ch)		;5474   ; +0x0C velocidad X (alta)
	ld e,(ix+00dh)		;5477   ; +0x0D velocidad X (baja)
	ex de,hl			;547a
	ld d,000h		;547b
	ld e,(ix+017h)		;547d   ; +0x17 aceleracion X
	cp (ix+002h)		;5480   ; +0x02 X
	jr z,L_5496		;5483
	jr c,L_5491		;5485
	add hl,de			;5487
L_5488:
	ex de,hl			;5488
	ld (ix+00ch),d		;5489   ; +0x0C velocidad X (alta)
	ld (ix+00dh),e		;548c   ; +0x0D velocidad X (baja)
	jr L_5496		;548f
L_5491:
	or a			;5491   ; sin acarreo
	sbc hl,de		;5492   ; HL - DE
	jr L_5488		;5494
L_5496:
	djnz L_5471		;5496
	ret			;5498
hacia_jugador:		; E = la direccion (0-15) del objeto IX hacia Kelesis (0xD001, 0xD002)
	ld a,(0d001h)		;5499   ; 0xD001 Y de Kelesis
	ld (0e003h),a		;549c
	ld a,(0d002h)		;549f   ; 0xD002 X de Kelesis
	ld (0e004h),a		;54a2
hacia:		; E = la direccion (0-15) del objeto IX hacia (0xE003, 0xE004)
	ld iy,0e005h		;54a5   ; 0xE005: los signos y cual es mayor
	ld (iy+000h),000h		;54a9   ; IY +0x00 tipo
	ld a,(0e003h)		;54ad   ; dY; negativo: bit 2
	sub (ix+001h)		;54b0   ; +0x01 Y
	jp nc,L_54BC		;54b3
	neg		;54b6
	set 2,(iy+000h)		;54b8   ; IY +0x00 tipo
L_54BC:
	jp nz,L_54C0		;54bc
	inc a			;54bf
L_54C0:
	ld c,a			;54c0
	ld a,(0e004h)		;54c1   ; dX; negativo: bit 3
	sub (ix+002h)		;54c4   ; +0x02 X
	jp nc,L_54D0		;54c7
	neg		;54ca
	set 3,(iy+000h)		;54cc   ; IY +0x00 tipo
L_54D0:
	jp nz,L_54D4		;54d0
	inc a			;54d3
L_54D4:
	cp c			;54d4   ; el menor en C; si dX >= dY, bit 4
	jp c,L_54DF		;54d5
	ld b,a			;54d8
	ld a,c			;54d9
	ld c,b			;54da
	set 4,(iy+000h)		;54db   ; IY +0x00 tipo
L_54DF:
	ld h,a			;54df   ; L = menor * 256 / mayor (division de 8 pasos)
	ld l,000h		;54e0   ; L = el cociente; A:L = mayor << 8
	ld e,c			;54e2   ; E = el menor
	ld a,h			;54e3
	sla l		;54e4   ; un bit del cociente: desplaza...
	rl a		;54e6
	inc l			;54e8   ; ...prueba con 1...
	sub e			;54e9   ; ...resta el divisor...
	jr nc,L_54EE		;54ea
	add a,e			;54ec   ; ...no cabe: deshace y deja el 0
	dec l			;54ed
L_54EE:
	sla l		;54ee   ; bit 2 del cociente
	rl a		;54f0
	inc l			;54f2
	sub e			;54f3
	jr nc,L_54F8		;54f4
	add a,e			;54f6
	dec l			;54f7
L_54F8:
	sla l		;54f8   ; bit 3
	rl a		;54fa
	inc l			;54fc
	sub e			;54fd
	jr nc,L_5502		;54fe
	add a,e			;5500
	dec l			;5501
L_5502:
	sla l		;5502   ; bit 4
	rl a		;5504
	inc l			;5506
	sub e			;5507
	jr nc,L_550C		;5508
	add a,e			;550a
	dec l			;550b
L_550C:
	sla l		;550c   ; bit 5
	rl a		;550e
	inc l			;5510
	sub e			;5511
	jr nc,L_5516		;5512
	add a,e			;5514
	dec l			;5515
L_5516:
	sla l		;5516   ; bit 6
	rl a		;5518
	inc l			;551a
	sub e			;551b
	jr nc,L_5520		;551c
	add a,e			;551e
	dec l			;551f
L_5520:
	sla l		;5520   ; bit 7
	rl a		;5522
	inc l			;5524
	sub e			;5525
	jr nc,L_552A		;5526
	add a,e			;5528
	dec l			;5529
L_552A:
	sla l		;552a   ; bit 8
	rl a		;552c
	inc l			;552e
	sub e			;552f
	jr nc,L_5534		;5530
	add a,e			;5532
	dec l			;5533
L_5534:
	ld a,l			;5534   ; el sector (0-3) por la tabla b7:5582
	ld hl,05582h		;5535
	ld b,003h		;5538
L_553A:
	cp (hl)			;553a
	jr c,L_5540		;553b
	inc hl			;553d
	djnz L_553A		;553e
L_5540:
	ld a,b			;5540   ; + los signos: la direccion de b7:5585
	or (iy+000h)		;5541   ; IY +0x00 tipo
	ld e,a			;5544   ; DE = A
	ld d,000h		;5545
	ld hl,05585h		;5547
	add hl,de			;554a
	ld e,(hl)			;554b
	ret			;554c
velocidad_al_jugador:		; la velocidad hacia Kelesis
	call hacia_jugador		;554d   ; hacia_jugador: E = la direccion
velocidad:		; E = direccion: la velocidad de b7:55A5 por (+9) en +0x0A-0x0D
	ld d,000h		;5550
	ex de,hl			;5552
	add hl,hl			;5553   ; * 4
	add hl,hl			;5554
	ld de,055a5h		;5555
	add hl,de			;5558
	ld e,(hl)			;5559   ; DE = el paso en X, BC = el paso en Y
	inc hl			;555a
	ld d,(hl)			;555b
	inc hl			;555c
	ld c,(hl)			;555d
	inc hl			;555e
	ld b,(hl)			;555f
	push bc			;5560
	ld hl,00000h		;5561
	push hl			;5564
	exx			;5565
	pop hl			;5566
	pop de			;5567
	ld b,(ix+009h)		;5568   ; (+9) veces
L_556B:
	add hl,de			;556b
	exx			;556c
	add hl,de			;556d
	exx			;556e
	djnz L_556B		;556f
	ex de,hl			;5571
	ld (ix+00dh),e		;5572   ; la velocidad en X
	ld (ix+00ch),d		;5575   ; +0x0C velocidad X (alta)
	exx			;5578
	ex de,hl			;5579
	ld (ix+00bh),e		;557a   ; y en Y
	ld (ix+00ah),d		;557d   ; +0x0A velocidad Y (alta)
	exx			;5580
	ret			;5581

; ----------------------------------------------------------------------
; DATOS sectores: los limites de la pendiente (0x32, 0x6A, 0xAB: 11,25,
;   22,5... grados)
;   0x5582..0x5585  (3 bytes)
DATA_sectores:
	defb 032h,06ah,0abh	; 5582

; ----------------------------------------------------------------------
; DATOS direcciones: la direccion 0-15 por sector y signos
;   0x5585..0x55a5  (32 bytes)
DATA_direcciones:
	defb 002h,003h,003h,004h,00eh,00dh,00dh,00ch,006h,005h,005h,004h,00ah,00bh,00bh,00ch	; 5585  ................
	defb 002h,001h,001h,000h,00eh,00fh,00fh,000h,006h,007h,007h,008h,00ah,009h,009h,008h	; 5595  ................

; ----------------------------------------------------------------------
; DATOS vectores: las 16 direcciones: paso en X y en Y (con signo, 128 = 1
;   pixel por cuadro)
;   0x55a5..0x55e5  (64 bytes)
DATA_vectores:
	defw 00000h,00080h	; 55a5
	defw 00030h,00076h	; 55a9
	defw 0005ah,0005ah	; 55ad
	defw 00076h,00030h	; 55b1
	defw 00080h,00000h	; 55b5
	defw 00076h,0ffd0h	; 55b9
	defw 0005ah,0ffa6h	; 55bd
	defw 00030h,0ff8ah	; 55c1
	defw 00000h,0ff80h	; 55c5
	defw 0ffd0h,0ff8ah	; 55c9
	defw 0ffa6h,0ffa6h	; 55cd
	defw 0ff8ah,0ffd0h	; 55d1
	defw 0ff80h,00000h	; 55d5
	defw 0ff8ah,00030h	; 55d9
	defw 0ffa6h,0005ah	; 55dd
	defw 0ffd0h,00076h	; 55e1

; ======================================================================
; CODIGO 0x55e5..0x566c  (135 bytes)
; ======================================================================


sprite_espejo:		; un sprite del objeto con el patron de (DE) + (+8 & 0x40) y su color
	call sprite_yx		;55e5   ; sprite_yx: Y - 16 y X de la ficha IX a la lista de sprites
	ld a,(ix+008h)		;55e8   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	and 040h		;55eb
	ex de,hl			;55ed
	add a,(hl)			;55ee
	ex de,hl			;55ef
	jr L_55F6		;55f0
sprite:		; un sprite del objeto: Y - 16, X, el patron y el color de (DE), en la lista de (0xE009)
	call sprite_yx		;55f2   ; sprite_yx: Y - 16 y X de la ficha IX a la lista de sprites
	ld a,(de)			;55f5
L_55F6:
	ld (hl),a			;55f6   ; al sprite
	inc hl			;55f7
	inc de			;55f8
	ld a,(de)			;55f9
	ld (hl),a			;55fa   ; al sprite
	inc hl			;55fb
	ld (0e009h),hl		;55fc   ; 0xE009 lista de sprites que se llena (b7:5384)
	ret			;55ff
sprite_yx:		; Y - 16 y X de la ficha IX a la lista de sprites (0xE009)
	push ix		;5600   ; DE = IX
	pop de			;5602   ; DE = IX + 1: la Y
	inc de			;5603
	ld hl,(0e009h)		;5604   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld a,(de)			;5607   ; Y - 16
	add a,0f0h		;5608
	ld (hl),a			;560a   ; al sprite
	inc hl			;560b
	inc de			;560c
	ld a,(de)			;560d   ; la X
	ld (hl),a			;560e   ; al sprite
	inc hl			;560f
	inc de			;5610
	ret			;5611
pon_lista:		; (SIN USO) (0xE009) = DE
	ld (0e009h),de		;5612   ; 0xE009 lista de sprites que se llena (b7:5384)
	ret			;5616
velocidad_angulo:		; A = angulo (0-0x7F; bit 7 el signo): velocidad en Y y X (+0x0A-0x0D) por la tabla del seno b7:566C
	ld b,a			;5617
	exx			;5618
	and 07fh		;5619   ; 0-0x3F o 0x40-0x7F: el cuadrante
	bit 6,a		;561b
	jr nz,L_5624		;561d
	cpl			;561f
	add a,041h		;5620
	jr L_5626		;5622
L_5624:
	and 03fh		;5624
L_5626:
	ld de,0566ch		;5626   ; el seno (palabra) del angulo...
	add a,a			;5629
	ld l,a			;562a   ; el angulo * 2
	ld h,000h		;562b
	add hl,de			;562d
	ld a,(hl)			;562e   ; E', D' = el seno
	exx			;562f
	ld e,a			;5630
	exx			;5631
	inc hl			;5632
	ld a,(hl)			;5633
	exx			;5634
	ld d,a			;5635
	exx			;5636
	ex de,hl			;5637
	ld hl,056ach		;5638   ; ...y el coseno, desde el final de la tabla
	add hl,hl			;563b   ; el coseno: la entrada simetrica
	inc hl			;563c
	or a			;563d   ; sin acarreo
	sbc hl,de		;563e   ; HL - DE
	ld a,(hl)			;5640   ; L', H' = el coseno
	exx			;5641
	ld l,a			;5642
	exx			;5643
	inc hl			;5644
	ld a,(hl)			;5645
	exx			;5646
	ld h,a			;5647
	bit 7,b		;5648   ; bit 7: Y negativa
	jr z,L_5652		;564a
	xor a			;564c   ; HL negativo
	sub l			;564d
	ld l,a			;564e
	sbc a,h			;564f
	sub l			;5650
	ld h,a			;5651
L_5652:
	ld a,b			;5652   ; A + 0x40: la mitad de la X
	add a,040h		;5653
	bit 7,a		;5655
	jr z,L_565F		;5657
	xor a			;5659   ; DE negativo
	sub e			;565a
	ld e,a			;565b
	sbc a,d			;565c
	sub e			;565d
	ld d,a			;565e
L_565F:
	ld (ix+00bh),l		;565f   ; la velocidad en Y...
	ld (ix+00ah),h		;5662   ; +0x0A velocidad Y (alta)
	ld (ix+00dh),e		;5665   ; ...y en X
	ld (ix+00ch),d		;5668   ; +0x0C velocidad X (alta)
	ret			;566b

; ----------------------------------------------------------------------
; DATOS seno: el seno de 0 a 90 grados en 65 palabras (0x100 = 1)
;   0x566c..0x56ee  (130 bytes)
DATA_seno:
	defw 00000h,0ffb4h,0ff69h,0ff1dh,0fed2h,0fe86h,0fe3bh,0fdf1h	; 566c
	defw 0fda6h,0fd5ch,0fd13h,0fccah,0fc81h,0fc39h,0fbf1h,0fbaah	; 567c
	defw 0fb64h,0fb1fh,0fadah,0fa96h,0fa53h,0fa10h,0f9cfh,0f98fh	; 568c
	defw 0f94fh,0f911h,0f8d4h,0f898h,0f85dh,0f823h,0f7eah,0f7b3h	; 569c
	defw 0f77dh,0f748h,0f715h,0f6e3h,0f6b3h,0f683h,0f656h,0f62ah	; 56ac
	defw 0f5ffh,0f5d6h,0f5afh,0f589h,0f565h,0f542h,0f521h,0f502h	; 56bc
	defw 0f4e4h,0f4c9h,0f4afh,0f496h,0f480h,0f46bh,0f458h,0f447h	; 56cc
	defw 0f438h,0f42ah,0f41fh,0f415h,0f40dh,0f407h,0f403h,0f401h	; 56dc
	defw 0f400h	; 56ec

; ======================================================================
; CODIGO 0x56ee..0x5aa7  (953 bytes)
; ======================================================================


sprite_sombra:		; el sprite del objeto y otro detras con el patron + 4 y color 1 (negro)
	push ix		;56ee   ; DE = IX
	pop de			;56f0
	inc de			;56f1
	ld hl,(0e009h)		;56f2   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld a,(de)			;56f5
	add a,0f0h		;56f6
	ld (hl),a			;56f8   ; al sprite
	inc hl			;56f9
	inc de			;56fa
	ld a,(de)			;56fb
	ld (hl),a			;56fc   ; al sprite
	inc hl			;56fd
	inc de			;56fe
	ex de,hl			;56ff
	ld a,(ix+008h)		;5700   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	and 040h		;5703
	add a,(hl)			;5705
	add a,004h		;5706
	ld (de),a			;5708
	inc de			;5709
	ex de,hl			;570a
	ld (hl),001h		;570b   ; al sprite: el color
	inc hl			;570d
	ld (0e009h),hl		;570e   ; 0xE009 lista de sprites que se llena (b7:5384)
	ret			;5711
sprite_sombra_a:		; igual con color 0x0A
	push ix		;5712   ; DE = IX
	pop de			;5714
	inc de			;5715
	ld hl,(0e009h)		;5716   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld a,(de)			;5719
	add a,0f0h		;571a
	ld (hl),a			;571c   ; al sprite
	inc hl			;571d
	inc de			;571e
	ld a,(de)			;571f
	ld (hl),a			;5720   ; al sprite
	inc hl			;5721
	inc de			;5722
	ex de,hl			;5723
	ld a,(ix+008h)		;5724   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	and 040h		;5727
	add a,(hl)			;5729
	add a,004h		;572a
	ld (de),a			;572c
	inc de			;572d
	ex de,hl			;572e
	ld (hl),00ah		;572f   ; al sprite: el color
	inc hl			;5731
	ld (0e009h),hl		;5732   ; 0xE009 lista de sprites que se llena (b7:5384)
	ret			;5735
quita:		; quita el objeto salvo que +8 bit 5 lo proteja
	bit 5,(ix+008h)		;5736   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ret nz			;573a
quita_ya:		; libera la ficha: tipo 0, Y 0xF0, sin velocidad, y devuelve sus sprites (+0x19) a 0xE01B
	xor a			;573b
	ld (ix+007h),a		;573c   ; +0x07 estado (bit 7: ya preparado)
	ld (ix+000h),a		;573f   ; +0x00 tipo
	ld (ix+00bh),a		;5742   ; +0x0B velocidad Y (baja)
	ld (ix+00dh),a		;5745   ; +0x0D velocidad X (baja)
	ld (ix+001h),0f0h		;5748   ; +0x01 Y
	ld a,(0e01bh)		;574c   ; 0xE01B sprites en uso (b7:575B)
	sub (ix+019h)		;574f   ; +0x19 sprites que gasta
	ld (0e01bh),a		;5752   ; 0xE01B sprites en uso (b7:575B)
	xor a			;5755
	ld (ix+019h),a		;5756   ; +0x19 sprites que gasta
	ret			;5759
hijo:		; A = tipo: un objeto nuevo en la posicion de IX si 0xE01B < 0x1C; acarreo si no cabe
	ex af,af'			;575a
	ld hl,0e01bh		;575b   ; 0xE01B sprites en uso (b7:575B)
	ld a,(hl)			;575e
	exx			;575f
	cp 01ch		;5760
	ccf			;5762
	ret c			;5763
	call objeto_libre		;5764   ; objeto_libre: HL = el primer objeto libre
	ret c			;5767
	ex af,af'			;5768
	ld (hl),a			;5769   ; el tipo
	inc hl			;576a
	ld a,(ix+001h)		;576b   ; la Y y la X de IX
	ld (hl),a			;576e   ; al sprite
	inc hl			;576f
	ld a,(ix+002h)		;5770   ; +0x02 X
	ld (hl),a			;5773
	exx			;5774
	inc (hl)			;5775   ; uno mas en 0xE01B
	or a			;5776
	ret			;5777
hijo_c:		; como hijo, con +0x1A = C
	call hijo		;5778   ; hijo: A = tipo
	ret c			;577b
	ld a,c			;577c
	exx			;577d
	ld de,0001ah		;577e
	add hl,de			;5781
	ld (hl),a			;5782
	ret			;5783
cuenta_objeto:		; (SIN USO) si 0xE01B < 0x1C sube; si no, quita IX
	ld hl,0e01bh		;5784   ; 0xE01B sprites en uso (b7:575B)
	ld a,(hl)			;5787   ; 0xE01B
	cp 01ch		;5788   ; < 0x1C?
	jr c,L_5795		;578a
	pop bc			;578c   ; lleno: quita la ficha...
	ld (ix+000h),000h		;578d   ; +0x00 tipo
	dec (hl)			;5791   ; ...y cuenta
	ex de,hl			;5792
	inc (hl)			;5793   ; uno mas
	ret			;5794
L_5795:
	inc (hl)			;5795
	ret			;5796
salidas:		; si IX esta en una casilla entera (Y, X multiplos de 16): C = los lados libres (bits 0 der, 1 abajo, 2 izq, 3 arriba; casilla < 0x11) en 0xEE00; acarreo si no
	ld a,(ix+001h)		;5797   ; Y y X multiplos de 16?
	ld b,a			;579a
	and 00fh		;579b
	jr nz,L_57A7		;579d
	ld a,(ix+002h)		;579f   ; +0x02 X
	ld c,a			;57a2
	and 00fh		;57a3
	jr z,L_57A9		;57a5
L_57A7:
	scf			;57a7   ; acarreo: si
	ret			;57a8
L_57A9:
	ld a,b			;57a9   ; fila = (Y - 16) / 16
	add a,0f0h		;57aa
	rra			;57ac
	rra			;57ad
	rra			;57ae
	rra			;57af
	and 00fh		;57b0
	ld b,a			;57b2
	ld a,c			;57b3   ; columna = X / 16
	rra			;57b4
	rra			;57b5
	rra			;57b6
	rra			;57b7
	ld c,a			;57b8
	ld hl,0edf4h		;57b9   ; HL = 0xEE00 + fila * 12 + columna
	ld de,0000ch		;57bc
	inc b			;57bf
L_57C0:
	add hl,de			;57c0
	djnz L_57C0		;57c1
	add hl,bc			;57c3
	ld c,000h		;57c4
	dec hl			;57c6   ; la de la izquierda
	ld a,(hl)			;57c7
	cp 011h		;57c8
	jr nc,L_57CE		;57ca
	set 2,c		;57cc
L_57CE:
	inc hl			;57ce   ; la de la derecha
	inc hl			;57cf
	ld a,(hl)			;57d0
	cp 011h		;57d1
	jr nc,L_57D7		;57d3
	set 0,c		;57d5
L_57D7:
	ld de,0fff3h		;57d7   ; la de arriba (-12)
	add hl,de			;57da
	ld a,(hl)			;57db
	cp 011h		;57dc
	jr nc,L_57E2		;57de
	set 3,c		;57e0
L_57E2:
	ld de,00018h		;57e2   ; la de abajo (+12)
	add hl,de			;57e5
	ld a,(hl)			;57e6
	cp 011h		;57e7
	ret nc			;57e9
	set 1,c		;57ea
	or a			;57ec
	ret			;57ed
bit_c:		; A = C rotado B + 1 veces
	push bc			;57ee
	inc b			;57ef
	ld a,c			;57f0
L_57F1:
	rrca			;57f1
	djnz L_57F1		;57f2
	pop bc			;57f4
	ret			;57f5
rodea:		; elige el lado libre (b7:5797) mas cercano a la direccion de Kelesis, girando (+0x1C = +1 o -1); sin salida, parado
	ld a,(0d001h)		;57f6   ; Kelesis por encima o por debajo: arriba (1) o abajo (3), y el sentido de giro
	add a,008h		;57f9
	cp (ix+001h)		;57fb   ; +0x01 Y
	jr c,L_5808		;57fe
	ld b,001h		;5800
	ld (ix+01ch),001h		;5802
	jr L_580E		;5806
L_5808:
	ld b,003h		;5808
	ld (ix+01ch),0ffh		;580a
L_580E:
	xor a			;580e
	sub (ix+01ch)		;580f
	ld (ix+01ch),a		;5812
	ld a,(0d001h)		;5815   ; a la misma altura: izquierda o derecha
	sub (ix+001h)		;5818   ; +0x01 Y
	cp 0f0h		;581b
	jr c,L_582D		;581d
	ld a,(0d002h)		;581f   ; 0xD002 X de Kelesis
	cp (ix+002h)		;5822   ; +0x02 X
	jr c,L_582B		;5825
	ld b,000h		;5827
	jr L_582D		;5829
L_582B:
	ld b,002h		;582b
L_582D:
	ld a,(0d002h)		;582d   ; 0xD002 X de Kelesis
	cp (ix+002h)		;5830   ; +0x02 X
	jr nc,L_583C		;5833
	xor a			;5835
	sub (ix+01ch)		;5836
	ld (ix+01ch),a		;5839
L_583C:
	ld d,004h		;583c   ; prueba los 4 lados girando
L_583E:
	call bit_c		;583e   ; bit_c: A = C rotado B + 1 veces
	jr c,L_5855		;5841
	ld a,b			;5843
	add a,(ix+01ch)		;5844
	and 003h		;5847
	ld b,a			;5849
	dec d			;584a
	jr nz,L_583E		;584b
	xor a			;584d   ; ninguno libre: parado
	ld (ix+00ah),a		;584e   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;5851   ; +0x0C velocidad X (alta)
	ret			;5854
L_5855:
	ld a,b			;5855   ; +0x1B = el lado; la velocidad de esa direccion (lado * 4)
	ld (ix+01bh),a		;5856
	add a,a			;5859   ; * 4
	add a,a			;585a
	ld e,a			;585b
	jp velocidad		;585c   ; velocidad: E = direccion
mueve_y_pinta:		; mueve, el sprite y el choque con Kelesis y la espada (b7:59F3)
	call mueve		;585f   ; mueve: segun los bits de +8
	call sprite		;5862   ; sprite: un sprite del objeto
	jp L_59F3		;5865
bala_escudo_1:		; una bala: si toca y hay escudo (0xE01F), +0x18 = 0 (rebota); sin escudo, hiere
	call mueve_y_pinta		;5868   ; mueve_y_pinta: mueve, el sprite y el choque con Kelesis y la espada
	ret nc			;586b
	ld a,(0e01fh)		;586c   ; 0xE01F escudo (b7:5868)
	or a			;586f
	jr z,rebota		;5870
	ld (ix+018h),000h		;5872   ; +0x18 dano recibido
	jr rebota		;5876
bala_escudo_2:		; igual, solo la para el escudo 2 o 3
	call mueve_y_pinta		;5878   ; mueve_y_pinta: mueve, el sprite y el choque con Kelesis y la espada
	ret nc			;587b
	ld a,(0e01fh)		;587c   ; 0xE01F escudo (b7:5868)
	cp 002h		;587f
	jr c,rebota		;5881
	ld (ix+018h),000h		;5883   ; +0x18 dano recibido
rebota:		; +0x18 = 0: la bala sale hacia el lado contrario a Kelesis como tipo 0x15 y sonido 0x36; si no, hiere (b7:5A32) y se quita
	ld a,(ix+018h)		;5887   ; +0x18 dano recibido
	or a			;588a
	jr nz,L_58A7		;588b
	call hacia_jugador		;588d   ; hacia_jugador: E = la direccion
	ld a,e			;5890
	add a,008h		;5891
	and 00fh		;5893
	ld e,a			;5895
	call velocidad		;5896   ; velocidad: E = direccion
	ld a,036h		;5899
	call sonido		;589b   ; sonido 0x36
	ld (ix+000h),015h		;589e   ; +0x00 tipo
	ld (ix+01bh),010h		;58a2
	ret			;58a6
L_58A7:
	call hiere		;58a7   ; hiere: IY recibe el dano de IX
	jp quita		;58aa   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
enemigo_herido:		; si +0x22 cuenta (aturdido tras un golpe), solo se pinta
	ld a,(ix+022h)		;58ad   ; +0x22 cuadros aturdido
	or a			;58b0
	jr z,enemigo		;58b1
	dec (ix+022h)		;58b3   ; +0x22 cuadros aturdido
	call sprite_espejo		;58b6   ; sprite_espejo: un sprite del objeto con el patron de
	call sprite_sombra		;58b9   ; sprite_sombra: el sprite del objeto y otro detras con el patron + 4 y color 1
	ret			;58bc
uno_menos:		; 0xE047 - 1
	ld hl,0e047h		;58bd   ; 0xE047 enemigos en pantalla (b7:4A46)
	dec (hl)			;58c0
	ret			;58c1
enemigo:		; se mueve; si lo quitan, uno menos; se pinta con sombra y mira el golpe
	call mueve		;58c2   ; mueve: segun los bits de +8
	ld a,(ix+000h)		;58c5   ; +0x00 tipo
	or a			;58c8
	jr z,uno_menos		;58c9
	call sprite_espejo		;58cb   ; sprite_espejo: un sprite del objeto con el patron de
	call sprite_sombra		;58ce   ; sprite_sombra: el sprite del objeto y otro detras con el patron + 4 y color 1
golpe:		; si le da la espada: +0x20 (vida) -= 0xE020 + 1; queda aturdido 10 cuadros (sonido 0x29) o pasa a tipo 5 (muere)
	call choca_espada		;58d1   ; choca_espada: choque con Kelesis
	ret nc			;58d4
	ld a,(0e020h)		;58d5   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	cpl			;58d8
	add a,(ix+020h)		;58d9   ; +0x20 vida
	ld (ix+020h),a		;58dc   ; +0x20 vida
	jr nc,L_58EC		;58df
	jr z,L_58EC		;58e1
	ld (ix+022h),00ah		;58e3   ; +0x22 cuadros aturdido
	ld a,029h		;58e7
	jp sonido		;58e9   ; sonido 0x29
L_58EC:
	ld (ix+000h),005h		;58ec   ; +0x00 tipo
	ret			;58f0
b4_05:		; b4 funcion 5 (la rutina de un tipo de objeto en el banco 4)
	ld a,085h		;58f1
	jp salta		;58f3   ; b4 funcion 0x05: kelesis
b4_06:		; b4 funcion 6
	ld a,086h		;58f6
	jp salta		;58f8   ; b4 funcion 0x06: espada
b4_07:		; b4 funcion 7
	ld a,087h		;58fb
	jp salta		;58fd   ; b4 funcion 0x07: kelesis_sala
b4_08:		; b4 funcion 8
	ld a,088h		;5900
	jp salta		;5902   ; b4 funcion 0x08: rayo_espada
b4_09:		; b4 funcion 9
	ld a,089h		;5905
	jp salta		;5907   ; b4 funcion 0x09: kelesis_jefe
b4_0a:		; b4 funcion 0x0A
	ld a,08ah		;590a
	jp salta		;590c   ; b4 funcion 0x0A: espada_b
b4_0b:		; b4 funcion 0x0B
	ld a,08bh		;590f
	jp salta		;5911   ; b4 funcion 0x0B: kelesis_lado
b4_0c:		; b4 funcion 0x0C
	ld a,08ch		;5914
	jp salta		;5916   ; b4 funcion 0x0C: espada_lado
golpe_jefe:		; (vector 0x4097) si +0x22 cuenta, espera; si la espada le da: sonido 0x29, aturdido 10, vida (+0x20) -= 0xE020 + 1; sin vida: el bit (tipo - 0x20) en 0xE01E (jefe vencido) y tipo 0x48
	ld a,(ix+022h)		;5919   ; +0x22 cuadros aturdido
	or a			;591c
	jr z,L_5923		;591d
	dec (ix+022h)		;591f   ; +0x22 cuadros aturdido
	ret			;5922
L_5923:
	call caja_casilla		;5923   ; caja_casilla: la caja de la casilla de IX
	ret nc			;5926
	ld a,029h		;5927
	call sonido		;5929   ; sonido 0x29
	ld (ix+022h),00ah		;592c   ; +0x22 cuadros aturdido
	ld a,(0e020h)		;5930   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	cpl			;5933
	add a,(ix+020h)		;5934   ; +0x20 vida
	ld (ix+020h),a		;5937   ; +0x20 vida
	jr z,L_593D		;593a
	ret c			;593c
L_593D:
	ld a,(ix+000h)		;593d   ; C = tipo - 0x1F (1-8)
	add a,0e1h		;5940
	ld c,a			;5942
	ld b,a			;5943
	ld a,(0e01eh)		;5944   ; sube el bit del jefe...
L_5947:
	rrca			;5947
	djnz L_5947		;5948
	set 7,a		;594a   ; ...lo pone...
	ld b,c			;594c
L_594D:
	rlca			;594d   ; ...y lo devuelve a su sitio: bit (tipo - 0x20)
	djnz L_594D		;594e
	ld (0e01eh),a		;5950   ; 0xE01E jefes vencidos (b7:593D)
	ld (ix+000h),048h		;5953   ; tipo 0x48: el jefe vencido
	res 7,(ix+007h)		;5957   ; +0x07 estado (bit 7: ya preparado)
	ret			;595b
pon_vida:		; +0x20 = B (vida), +0x21 = C, +0x23 = D, +4 = E (color)
	ld (ix+020h),b		;595c   ; +0x20 vida
	ld (ix+021h),c		;595f   ; +0x21 dano que hace
	ld (ix+023h),d		;5962   ; +0x23 dinero que deja
	ld (ix+004h),e		;5965   ; +0x04 color del sprite
	ret			;5968
altura_fondo:		; (b7:70D9) busca hacia abajo el patron 0x80 en el mapa de 0xD980 y llama a b7:70FB con la fila
	call L_70D9		;5969
	ld a,00ah		;596c   ; 10 - B filas...
	sub b			;596e
	add a,a			;596f   ; * 16
	add a,a			;5970
	add a,a			;5971
	add a,a			;5972
	ld l,a			;5973   ; HL = A
	ld h,000h		;5974
	add hl,hl			;5976   ; ...por 0x40 bytes
	add hl,hl			;5977
	ld de,0d980h		;5978   ; desde 0xD980
	add hl,de			;597b
	ld a,(0e058h)		;597c   ; la columna del desplazamiento - 3 (vuelta en 32)
	sub 003h		;597f
	and 01fh		;5981
	ld e,a			;5983   ; DE = A
	ld d,000h		;5984
	add hl,de			;5986
	ld de,00040h		;5987   ; de fila en fila (0x40)
L_598A:
	ld a,(hl)			;598a   ; la casilla 0x80 (vacia) mas abajo
	cp 080h		;598b
	jr z,L_5997		;598d
	add hl,de			;598f
	djnz L_598A		;5990
	ld a,001h		;5992   ; no la hay: fila 1
	jp L_70FB		;5994
L_5997:
	ld a,00dh		;5997   ; la fila (13 - B)
	sub b			;5999
	jp L_70FB		;599a
golpeado:		; si la espada le da, resta vida (0xE020 + 1); si queda, aturdido 10 y sonido 0x29, y no vuelve a quien llamo
	call choca_espada		;599d   ; choca_espada: choque con Kelesis
	jr c,L_59A4		;59a0
	pop bc			;59a2
	ret			;59a3
L_59A4:
	ld a,(0e020h)		;59a4   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	cpl			;59a7
	add a,(ix+020h)		;59a8   ; +0x20 vida
	ld (ix+020h),a		;59ab   ; +0x20 vida
	ret nc			;59ae
	ret z			;59af
	ld (ix+022h),00ah		;59b0   ; +0x22 cuadros aturdido
	pop bc			;59b4
	ld a,029h		;59b5
	jp sonido		;59b7   ; sonido 0x29
choca_espada:		; choque con Kelesis (0xD000, si +0x1A = 0) y con la espada (0xD030); acarreo si toca
	call caja		;59ba   ; caja: la caja de choque de IX por su forma
	ld iy,0d000h		;59bd   ; 0xD000 Kelesis (objeto 0)
	ld a,(iy+01ah)		;59c1   ; IY +0x1A cuadros sin poder ser herido / tipo que sale
	or a			;59c4
	jr nz,L_59CC		;59c5
	call toca		;59c7   ; toca: acarreo si la caja B-C / B'-C' se cruza con la de IY
	jr c,hiere		;59ca
L_59CC:
	ld iy,0d030h		;59cc   ; 0xD030 la espada (objeto 1)
	call toca		;59d0   ; toca: acarreo si la caja B-C / B'-C' se cruza con la de IY
	ret			;59d3
choca_ambos:		; choque con Kelesis o con la espada
	call caja		;59d4   ; caja: la caja de choque de IX por su forma
	ld iy,0d000h		;59d7   ; 0xD000 Kelesis (objeto 0)
	call toca		;59db   ; toca: acarreo si la caja B-C / B'-C' se cruza con la de IY
	ret c			;59de
	jr L_59CC		;59df
choca_jugador:		; choque con Kelesis (si +0x1A = 0): le hiere (b7:5A32)
	ld iy,0d000h		;59e1   ; 0xD000 Kelesis (objeto 0)
	ld a,(iy+01ah)		;59e5   ; IY +0x1A cuadros sin poder ser herido / tipo que sale
	or a			;59e8
	ret nz			;59e9
	call caja		;59ea   ; caja: la caja de choque de IX por su forma
	call toca		;59ed   ; toca: acarreo si la caja B-C / B'-C' se cruza con la de IY
	ret nc			;59f0
	jr hiere		;59f1
L_59F3:
	call caja		;59f3   ; caja: la caja de choque de IX por su forma
	ld iy,0d000h		;59f6   ; 0xD000 Kelesis (objeto 0)
	ld a,(iy+01ah)		;59fa   ; IY +0x1A cuadros sin poder ser herido / tipo que sale
	or a			;59fd
	jr nz,L_5A0A		;59fe
	call toca		;5a00   ; toca: acarreo si la caja B-C / B'-C' se cruza con la de IY
	jr nc,L_5A0A		;5a03
	ld (ix+018h),001h		;5a05   ; +0x18 dano recibido
	ret			;5a09
L_5A0A:
	ld iy,0d030h		;5a0a   ; 0xD030 la espada (objeto 1)
	jp toca		;5a0e   ; toca: acarreo si la caja B-C / B'-C' se cruza con la de IY
caja:		; la caja de choque de IX por su forma (+0x29, tabla b7:5AA7): B-C las Y, B'-C' las X
	ld a,(ix+029h)		;5a11   ; +0x29 forma de choque
	add a,a			;5a14   ; * 4
	add a,a			;5a15
	ld e,a			;5a16   ; DE = A
	ld d,000h		;5a17
	ld hl,05aa7h		;5a19
	add hl,de			;5a1c
	ld a,(ix+001h)		;5a1d   ; Y + desde, + alto
	add a,(hl)			;5a20
	ld b,a			;5a21
	inc hl			;5a22
	add a,(hl)			;5a23
	inc hl			;5a24
	ld c,a			;5a25
	push bc			;5a26
	ld a,(ix+002h)		;5a27   ; X + desde, + ancho
	add a,(hl)			;5a2a
	ld b,a			;5a2b
	inc hl			;5a2c
	add a,(hl)			;5a2d
	ld c,a			;5a2e
	exx			;5a2f
	pop bc			;5a30
	ret			;5a31
hiere:		; IY recibe el dano de IX (+0x21 a +0x18 de IY), 0x20 cuadros sin poder ser herido (+0x1A) y sonido 0x3A
	ld a,(ix+021h)		;5a32   ; +0x21 dano que hace
	ld (iy+018h),a		;5a35   ; IY +0x18 dano recibido
	ld (iy+01ah),020h		;5a38   ; IY +0x1A cuadros sin poder ser herido / tipo que sale
	ld a,03ah		;5a3c
	call sonido		;5a3e   ; sonido 0x3A
	or a			;5a41
	ret			;5a42
caja_casilla:		; la caja de la casilla de IX (+0x1B, +0x1C en celdas de 8) y si toca a Kelesis le hiere; si no, mira la espada
	ld a,(ix+001h)		;5a43   ; +0x01 Y
	and 0f8h		;5a46
	add a,014h		;5a48
	ld b,a			;5a4a
	ld a,(ix+01bh)		;5a4b
	add a,a			;5a4e   ; * 4
	add a,a			;5a4f
	add a,a			;5a50
	add a,b			;5a51
	add a,0f8h		;5a52
	ld c,a			;5a54
	push bc			;5a55
	ld a,(ix+002h)		;5a56   ; +0x02 X
	and 0f8h		;5a59
	add a,004h		;5a5b
	ld b,a			;5a5d
	ld a,(ix+01ch)		;5a5e
	add a,a			;5a61   ; * 4
	add a,a			;5a62
	add a,a			;5a63
	add a,b			;5a64
	add a,0f8h		;5a65
	ld c,a			;5a67
	exx			;5a68
	pop bc			;5a69
	ld iy,0d000h		;5a6a   ; 0xD000 Kelesis (objeto 0)
	ld a,(iy+01ah)		;5a6e   ; IY +0x1A cuadros sin poder ser herido / tipo que sale
	or a			;5a71
	jp nz,L_59CC		;5a72
	call toca		;5a75   ; toca: acarreo si la caja B-C / B'-C' se cruza con la de IY
	jp nc,L_59CC		;5a78
	jp hiere		;5a7b   ; hiere: IY recibe el dano de IX
toca:		; acarreo si la caja B-C / B'-C' se cruza con la de IY (+0x2A-0x2D), solo si IY tiene +7 bit 7
	or a			;5a7e
	bit 7,(iy+007h)		;5a7f   ; IY +0x07 estado (bit 7: ya preparado)
	ret z			;5a83
	ld a,(iy+02ah)		;5a84   ; IY +0x2A caja: Y desde
	cp b			;5a87
	jp nc,L_5A93		;5a88
	ld a,(iy+02bh)		;5a8b   ; IY +0x2B caja: Y hasta
	cp b			;5a8e
	ccf			;5a8f
	ret nc			;5a90
	jr L_5A95		;5a91
L_5A93:
	cp c			;5a93
	ret nc			;5a94
L_5A95:
	ld a,(iy+02ch)		;5a95   ; IY +0x2C caja: X desde
	exx			;5a98
	cp b			;5a99
	jp nc,L_5AA4		;5a9a
	ld a,(iy+02dh)		;5a9d   ; IY +0x2D caja: X hasta
	cp b			;5aa0
	exx			;5aa1
	ccf			;5aa2
	ret			;5aa3
L_5AA4:
	cp c			;5aa4
	exx			;5aa5
	ret			;5aa6

; ----------------------------------------------------------------------
; DATOS cajas: las formas de choque: Y desde, alto, X desde, ancho
;   0x5aa7..0x5ad7  (48 bytes)
DATA_cajas:
	defb 000h,00fh,000h,00fh	; 5aa7
	defb 001h,00dh,001h,00dh	; 5aab
	defb 002h,00bh,002h,00bh	; 5aaf
	defb 003h,009h,003h,009h	; 5ab3
	defb 003h,019h,003h,019h	; 5ab7
	defb 003h,039h,003h,039h	; 5abb
	defb 005h,005h,005h,005h	; 5abf
	defb 006h,003h,006h,003h	; 5ac3
	defb 004h,007h,004h,007h	; 5ac7
	defb 004h,00bh,002h,00bh	; 5acb
	defb 000h,00fh,002h,00bh	; 5acf
	defb 003h,009h,001h,00dh	; 5ad3

; ======================================================================
; CODIGO 0x5ad7..0x5b3f  (104 bytes)
; ======================================================================


aparece:		; el tipo 3: la nube de la que sale un enemigo (animacion de b7:5B3F, 0x14 pasos, sonido 0x3F) y al acabar pasa al tipo de +0x1A
	bit 7,(ix+007h)		;5ad7   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_5B0B		;5adb
	ld a,(ix+010h)		;5add   ; acabada la animacion: el tipo de +0x1A, moviendose en Y y X
	cp 010h		;5ae0
	jr c,L_5AF9		;5ae2
	ld a,(ix+01ah)		;5ae4   ; +0x1A cuadros sin poder ser herido / tipo que sale
	ld (ix+000h),a		;5ae7   ; +0x00 tipo
	ld a,(ix+008h)		;5aea   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	or 003h		;5aed
	ld (ix+008h),a		;5aef   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	res 7,(ix+007h)		;5af2   ; +0x07 estado (bit 7: ya preparado)
	jp sprite		;5af6   ; sprite: un sprite del objeto
L_5AF9:
	call mueve		;5af9   ; mientras sale: si la tocan, se va
	call choca_ambos		;5afc   ; choca_ambos: choque con Kelesis o con la espada
	jr c,L_5B04		;5aff
	jp sprite		;5b01   ; sprite: un sprite del objeto
L_5B04:
	ld hl,0e047h		;5b04   ; 0xE047 enemigos en pantalla (b7:4A46)
	dec (hl)			;5b07
	jp quita		;5b08   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
L_5B0B:
	ld (ix+019h),002h		;5b0b   ; la primera vez: 2 sprites; sin tipo en +0x1A se va
	ld a,(ix+01ah)		;5b0f   ; +0x1A cuadros sin poder ser herido / tipo que sale
	or a			;5b12
	jr z,L_5B04		;5b13
	ld (ix+003h),014h		;5b15   ; +0x03 patron del sprite
	ld (ix+004h),00fh		;5b19   ; +0x04 color del sprite
	ld (ix+012h),03fh		;5b1d   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),05bh		;5b21   ; +0x13 tabla de animacion (alta)
	ld (ix+00eh),008h		;5b25   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;5b29   ; +0x0F cuadros por paso de animacion
	ld (ix+010h),000h		;5b2d   ; +0x10 paso de la animacion
	ld (ix+011h),014h		;5b31   ; +0x11 fin de la animacion
	ld a,03fh		;5b35
	call sonido		;5b37   ; sonido 0x3F
	set 7,(ix+007h)		;5b3a   ; +0x07 estado (bit 7: ya preparado)
	ret			;5b3e

; ----------------------------------------------------------------------
; DATOS anim_nube: la animacion de la nube: parejas patron, color
;   0x5b3f..0x5b4f  (16 bytes)
DATA_anim_nube:
	defb 014h,00fh	; 5b3f
	defb 018h,00eh	; 5b41
	defb 014h,00eh	; 5b43
	defb 018h,00fh	; 5b45
	defb 01ch,00eh	; 5b47
	defb 018h,00fh	; 5b49
	defb 01ch,00fh	; 5b4b
	defb 01ch,00fh	; 5b4d

; ======================================================================
; CODIGO 0x5b4f..0x5c49  (250 bytes)
; ======================================================================


muere:		; el tipo 5: la primera vez da su dinero (+0x23, hasta el tope 0xE04E), sube 0xE049 (enemigos vencidos) y sale disparado al azar con sonido 0x39; 1 de 16 veces deja un objeto 0x61
	bit 7,(ix+007h)		;5b4f   ; +0x07 estado (bit 7: ya preparado)
	jr nz,L_5BCA		;5b53
	ld a,(ix+010h)		;5b55   ; acabada la animacion (12 pasos): fuera
	cp 00ch		;5b58
	jp nc,quita_ya		;5b5a   ; quita_ya: libera la ficha
	call mueve		;5b5d   ; mueve: segun los bits de +8
	ld a,(ix+002h)		;5b60   ; al salir por el lado (X >= 0xC9) rebota en el centro (+0x1B, +0x1C)
	cp 0c9h		;5b63
	jr c,L_5B96		;5b65
	ld b,a			;5b67
	ld a,(ix+01ch)		;5b68
	add a,a			;5b6b
	sub b			;5b6c
	ld (ix+002h),a		;5b6d   ; +0x02 X
	ld a,(ix+01bh)		;5b70
	add a,a			;5b73
	sub (ix+001h)		;5b74   ; +0x01 Y
	ld (ix+001h),a		;5b77   ; +0x01 Y
	xor a			;5b7a
	sub (ix+00bh)		;5b7b   ; +0x0B velocidad Y (baja)
	ld (ix+00bh),a		;5b7e   ; +0x0B velocidad Y (baja)
	sbc a,a			;5b81
	sub (ix+00ah)		;5b82   ; +0x0A velocidad Y (alta)
	ld (ix+00ah),a		;5b85   ; +0x0A velocidad Y (alta)
	xor a			;5b88
	sub (ix+00dh)		;5b89   ; +0x0D velocidad X (baja)
	ld (ix+00dh),a		;5b8c   ; +0x0D velocidad X (baja)
	sbc a,a			;5b8f
	sub (ix+00ch)		;5b90   ; +0x0C velocidad X (alta)
	ld (ix+00ch),a		;5b93   ; +0x0C velocidad X (alta)
L_5B96:
	call sprite		;5b96   ; el sprite y su reflejo respecto al centro
	ld a,(ix+01ch)		;5b99
	add a,a			;5b9c
	sub (ix+002h)		;5b9d   ; +0x02 X
	cp 0c9h		;5ba0
	ret nc			;5ba2
	push ix		;5ba3   ; HL = IX
	pop hl			;5ba5
	inc hl			;5ba6
	ld de,(0e009h)		;5ba7   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld a,(ix+01bh)		;5bab
	add a,a			;5bae
	sub (hl)			;5baf
	add a,0f0h		;5bb0
	ld (de),a			;5bb2
	inc hl			;5bb3
	inc de			;5bb4
	ld a,(hl)			;5bb5
	ld a,(ix+01ch)		;5bb6
	add a,a			;5bb9
	sub (hl)			;5bba
	ld (de),a			;5bbb
	inc hl			;5bbc
	inc de			;5bbd
	ld a,(hl)			;5bbe
	ld (de),a			;5bbf
	inc de			;5bc0
	inc hl			;5bc1
	ld a,(hl)			;5bc2
	ld (de),a			;5bc3
	inc de			;5bc4
	ld (0e009h),de		;5bc5   ; 0xE009 lista de sprites que se llena (b7:5384)
	ret			;5bc9
L_5BCA:
	ld e,(ix+023h)		;5bca   ; la primera vez: el dinero
	ld d,000h		;5bcd
	ld hl,(0e050h)		;5bcf   ; 0xE050 dinero (b7:503E)
	add hl,de			;5bd2
	ex de,hl			;5bd3
	ld hl,(0e04eh)		;5bd4   ; como mucho el tope
	or a			;5bd7   ; sin acarreo
	sbc hl,de		;5bd8   ; HL - DE
	jr nc,L_5BE0		;5bda
	ld de,(0e04eh)		;5bdc   ; 0xE04E tope de dinero (b7:5034)
L_5BE0:
	ld (0e050h),de		;5be0   ; 0xE050 dinero (b7:503E)
	call pinta_find		;5be4   ; pinta_find: el dinero
	ld hl,0e047h		;5be7   ; 0xE047 enemigos en pantalla (b7:4A46)
	dec (hl)			;5bea
	ld a,(ix+001h)		;5beb   ; el centro del estallido
	ld (ix+01bh),a		;5bee
	ld a,(ix+002h)		;5bf1   ; +0x02 X
	ld (ix+01ch),a		;5bf4
	call azar		;5bf7   ; una direccion al azar
	ld a,h			;5bfa
	and 00fh		;5bfb
	ld e,a			;5bfd
	ld (ix+009h),002h		;5bfe   ; +0x09 pasos de aceleracion por cuadro
	call velocidad		;5c02   ; velocidad: E = direccion
	ld (ix+008h),027h		;5c05   ; mueve en X e Y y anima (b7:5C49)
	ld (ix+00eh),001h		;5c09   ; +0x0E cuenta de la animacion
	ld (ix+00fh),006h		;5c0d   ; +0x0F cuadros por paso de animacion
	ld (ix+010h),000h		;5c11   ; +0x10 paso de la animacion
	ld (ix+011h),010h		;5c15   ; +0x11 fin de la animacion
	ld (ix+012h),049h		;5c19   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),05ch		;5c1d   ; +0x13 tabla de animacion (alta)
	res 7,(ix+007h)		;5c21   ; +0x07 estado (bit 7: ya preparado)
	ld a,(0e049h)		;5c25   ; 0xE049 + 1 (hasta 0xFF)
	inc a			;5c28
	jr z,L_5C2E		;5c29
	ld (0e049h),a		;5c2b   ; 0xE049 enemigos vencidos (b7:5C25)
L_5C2E:
	ld a,039h		;5c2e
	call sonido		;5c30   ; sonido 0x39
	ld a,r		;5c33   ; 1 de 16 (R): un objeto 0x61 donde murio
	and 00fh		;5c35
	ret nz			;5c37
	call objeto_libre		;5c38   ; objeto_libre: HL = el primer objeto libre
	ret c			;5c3b
	ld (hl),061h		;5c3c
	inc hl			;5c3e
	ld a,(ix+01bh)		;5c3f
	ld (hl),a			;5c42
	ld a,(ix+01ch)		;5c43
	inc hl			;5c46
	ld (hl),a			;5c47
	ret			;5c48

; ----------------------------------------------------------------------
; DATOS anim_muere: la animacion del estallido
;   0x5c49..0x5c59  (16 bytes)
DATA_anim_muere:
	defb 060h,00fh	; 5c49
	defb 064h,006h	; 5c4b
	defb 068h,001h	; 5c4d
	defb 06ch,00bh	; 5c4f
	defb 070h,008h	; 5c51
	defb 074h,009h	; 5c53
	defb 074h,006h	; 5c55
	defb 074h,001h	; 5c57

; ======================================================================
; CODIGO 0x5c59..0x5cb3  (90 bytes)
; ======================================================================


tipo_15:		; la bala rebotada: +0x1B cuadros moviendose y se va
	dec (ix+01bh)		;5c59
	jp z,quita		;5c5c   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
	call mueve		;5c5f   ; mueve: segun los bits de +8
	jp sprite		;5c62   ; sprite: un sprite del objeto
tipo_40:		; los 16 trozos de GAME OVER: salen del jugador en su direccion (+0x1B - 1) con la animacion de b7:5CB3; al acabar, sin sprites
	bit 7,(ix+007h)		;5c65   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_5C87		;5c69
	call mueve		;5c6b   ; mueve: segun los bits de +8
	ld a,(ix+010h)		;5c6e   ; +0x10 paso de la animacion
	cp 00ah		;5c71
	jp c,sprite		;5c73   ; sprite: un sprite del objeto
	call quita		;5c76   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
	call vdp_sin_irq		;5c79   ; vdp_sin_irq: R1 = 0xC2
	ld a,0d0h		;5c7c
	ld hl,03b00h		;5c7e
	call 0004dh		;5c81   ; BIOS WRTVRM - Writes data in VRAM
	jp vdp_con_irq		;5c84   ; vdp_con_irq: R1 = 0xE2
L_5C87:
	ld (ix+012h),0b3h		;5c87   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),05ch		;5c8b   ; +0x13 tabla de animacion (alta)
	ld (ix+010h),000h		;5c8f   ; +0x10 paso de la animacion
	ld (ix+011h),00ch		;5c93   ; +0x11 fin de la animacion
	ld (ix+00fh),00ah		;5c97   ; +0x0F cuadros por paso de animacion
	ld (ix+00eh),001h		;5c9b   ; +0x0E cuenta de la animacion
	ld (ix+008h),007h		;5c9f   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+009h),002h		;5ca3   ; +0x09 pasos de aceleracion por cuadro
	ld e,(ix+01bh)		;5ca7
	dec e			;5caa
	call velocidad		;5cab   ; velocidad: E = direccion
	set 7,(ix+007h)		;5cae   ; +0x07 estado (bit 7: ya preparado)
	ret			;5cb2

; ----------------------------------------------------------------------
; DATOS anim_trozos: la animacion de los trozos
;   0x5cb3..0x5cc7  (20 bytes)
DATA_anim_trozos:
	defb 060h,008h	; 5cb3
	defb 064h,00bh	; 5cb5
	defb 068h,008h	; 5cb7
	defb 06ch,009h	; 5cb9
	defb 070h,008h	; 5cbb
	defb 074h,006h	; 5cbd
	defb 070h,00bh	; 5cbf
	defb 074h,009h	; 5cc1
	defb 074h,00bh	; 5cc3
	defb 074h,006h	; 5cc5

; ======================================================================
; CODIGO 0x5cc7..0x5ee6  (543 bytes)
; ======================================================================


jefe_estalla:		; 16 trozos (tipo 0x4A) desde el centro, sonido 0x38; la vida y el dinero AL MAXIMO; 0xE0AA = 0, 0xE0A0 = 2
	ld a,(ix+01bh)		;5cc7   ; el centro: +0x1B, +0x1C en celdas de 8
	dec a			;5cca
	dec a			;5ccb
	add a,a			;5ccc   ; * 4
	add a,a			;5ccd
	ld b,a			;5cce
	ld a,(ix+001h)		;5ccf   ; +0x01 Y
	and 0f8h		;5cd2
	add a,b			;5cd4
	ld (ix+01bh),a		;5cd5
	ld a,(ix+01ch)		;5cd8
	dec a			;5cdb
	dec a			;5cdc
	add a,a			;5cdd   ; * 4
	add a,a			;5cde
	ld b,a			;5cdf
	ld a,(ix+002h)		;5ce0   ; +0x02 X
	and 0f8h		;5ce3
	add a,b			;5ce5
	ld (ix+01ch),a		;5ce6
	ld b,010h		;5ce9   ; 16 objetos de tipo 0x4A, cada uno con su direccion en +0x1B
L_5CEB:
	push bc			;5ceb
	call objeto_libre		;5cec   ; objeto_libre: HL = el primer objeto libre
	pop bc			;5cef
	push hl			;5cf0   ; IY = HL
	pop iy		;5cf1
	ld (iy+000h),04ah		;5cf3   ; IY +0x00 tipo
	dec b			;5cf7
	ld (iy+01bh),b		;5cf8
	inc b			;5cfb
	ld a,(ix+01bh)		;5cfc
	ld (iy+001h),a		;5cff   ; IY +0x01 Y
	ld a,(ix+01ch)		;5d02
	ld (iy+002h),a		;5d05   ; IY +0x02 X
	djnz L_5CEB		;5d08
	ld a,038h		;5d0a
	call sonido		;5d0c   ; sonido 0x38
	ld a,(0e022h)		;5d0f   ; la vida al maximo
	ld (0e03dh),a		;5d12   ; 0xE03D vida (b7:4F65)
	ld hl,(0e04eh)		;5d15   ; el dinero al tope
	ld (0e050h),hl		;5d18   ; 0xE050 dinero (b7:503E)
	xor a			;5d1b
	ld (0e0aah),a		;5d1c
	ld a,002h		;5d1f
	ld (0e0a0h),a		;5d21
	call pinta_power		;5d24   ; pinta_power: la barra POWER
	call pinta_find		;5d27   ; pinta_find: el dinero
	jp quita		;5d2a   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
tipo_48:		; el jefe vencido: cuenta +0x1F; cada 8 cuadros (de 0x11 en adelante) un estallido (tipo 0x49) en un sitio del jefe; parpadea con b5 funciones 0x0B / 4; al acabar, b7:5CC7
	bit 7,(ix+007h)		;5d2d   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_5D7A		;5d31
	dec (ix+01fh)		;5d33
	jr z,jefe_estalla		;5d36
	ld a,(ix+01fh)		;5d38
	cp 011h		;5d3b
	jr c,L_5D6A		;5d3d
	and 007h		;5d3f
	jr nz,L_5D6A		;5d41
	call objeto_libre		;5d43   ; objeto_libre: HL = el primer objeto libre
	jr c,L_5D6A		;5d46
	ld (hl),049h		;5d48
	inc hl			;5d4a
	ld a,(ix+01bh)		;5d4b
	dec a			;5d4e
	dec a			;5d4f
	add a,a			;5d50   ; * 4
	add a,a			;5d51
	ld b,a			;5d52
	ld a,(ix+001h)		;5d53   ; +0x01 Y
	and 0f8h		;5d56
	add a,b			;5d58
	ld (hl),a			;5d59   ; al sprite
	inc hl			;5d5a
	ld a,(ix+01ch)		;5d5b
	dec a			;5d5e
	dec a			;5d5f
	add a,a			;5d60   ; * 4
	add a,a			;5d61
	ld b,a			;5d62
	ld a,(ix+002h)		;5d63   ; +0x02 X
	and 0f8h		;5d66
	add a,b			;5d68
	ld (hl),a			;5d69
L_5D6A:
	bit 0,(ix+01fh)		;5d6a
	jr z,L_5D75		;5d6e
	ld a,0abh		;5d70
	jp salta		;5d72   ; b5 funcion 0x0B: bloque_borra
L_5D75:
	ld a,0a4h		;5d75
	jp salta		;5d77   ; b5 funcion 0x04: bloque_mueve
L_5D7A:
	ld (ix+01fh),000h		;5d7a
	set 7,(ix+007h)		;5d7e   ; +0x07 estado (bit 7: ya preparado)
	ret			;5d82
tipo_49:		; un estallido: cerca del sitio (+-0x20 al azar), sonido 0x39, 12 pasos de animacion con colores al azar
	bit 7,(ix+007h)		;5d83   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_5D9E		;5d87
	call mueve		;5d89   ; mueve: segun los bits de +8
	ld a,r		;5d8c
	and 00ch		;5d8e
	ld (ix+004h),a		;5d90   ; +0x04 color del sprite
	ld a,(ix+010h)		;5d93   ; +0x10 paso de la animacion
	cp 00ch		;5d96
	jp c,sprite		;5d98   ; sprite: un sprite del objeto
	jp quita		;5d9b   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
L_5D9E:
	ld a,039h		;5d9e
	call sonido		;5da0   ; sonido 0x39
	call azar		;5da3   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,h			;5da6
	and 03fh		;5da7
	add a,0e0h		;5da9
	add a,(ix+001h)		;5dab   ; +0x01 Y
	ld (ix+001h),a		;5dae   ; +0x01 Y
	ld a,l			;5db1
	and 03fh		;5db2
	add a,0e0h		;5db4
	add a,(ix+002h)		;5db6   ; +0x02 X
	cp 0c0h		;5db9
	jp nc,quita		;5dbb   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
	ld (ix+002h),a		;5dbe   ; +0x02 X
	ld (ix+008h),004h		;5dc1   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+011h),00eh		;5dc5   ; +0x11 fin de la animacion
	ld (ix+010h),000h		;5dc9   ; +0x10 paso de la animacion
	ld (ix+00fh),008h		;5dcd   ; +0x0F cuadros por paso de animacion
	ld (ix+00eh),001h		;5dd1   ; +0x0E cuenta de la animacion
	ld (ix+012h),049h		;5dd5   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),05ch		;5dd9   ; +0x13 tabla de animacion (alta)
	set 7,(ix+007h)		;5ddd   ; +0x07 estado (bit 7: ya preparado)
	ret			;5de1
tipo_4a:		; un trozo del estallido final: como los de GAME OVER (b7:5C87)
	bit 7,(ix+007h)		;5de2   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_5DF7		;5de6
	call mueve		;5de9   ; mueve: segun los bits de +8
	ld a,(ix+010h)		;5dec   ; +0x10 paso de la animacion
	cp 00ah		;5def
	jp c,sprite		;5df1   ; sprite: un sprite del objeto
	jp quita		;5df4   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
L_5DF7:
	inc (ix+01bh)		;5df7
	jp L_5C87		;5dfa
tipo_61:		; lo que deja un enemigo: parpadea +0x1B cuadros; si Kelesis lo coge, sonido 0x2E y +0x1D de vida (hasta el maximo)
	bit 7,(ix+007h)		;5dfd   ; +0x07 estado (bit 7: ya preparado)
	jr z,tipo_61_sale		;5e01
	dec (ix+01bh)		;5e03
	jp z,quita		;5e06   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
	dec (ix+01ch)		;5e09   ; cada 4 cuadros cambia de color
	jr nz,L_5E1A		;5e0c
	ld (ix+01ch),004h		;5e0e
	ld a,(ix+004h)		;5e12   ; +0x04 color del sprite
	xor 008h		;5e15
	ld (ix+004h),a		;5e17   ; +0x04 color del sprite
L_5E1A:
	call mueve		;5e1a   ; mueve: segun los bits de +8
	call sprite		;5e1d   ; sprite: un sprite del objeto
	call caja		;5e20   ; caja: la caja de choque de IX por su forma
	ld iy,0d000h		;5e23   ; 0xD000 Kelesis (objeto 0)
	call toca		;5e27   ; toca: acarreo si la caja B-C / B'-C' se cruza con la de IY
	ret nc			;5e2a
	ld a,02eh		;5e2b
	call sonido		;5e2d   ; sonido 0x2E
	ld a,(0e022h)		;5e30   ; la vida + 0x1D, como mucho 0xE022
	ld b,a			;5e33
	ld a,(0e03dh)		;5e34   ; 0xE03D vida (b7:4F65)
	add a,(ix+01dh)		;5e37
	jr c,L_5E3F		;5e3a
	cp b			;5e3c
	jr c,L_5E40		;5e3d
L_5E3F:
	ld a,b			;5e3f
L_5E40:
	ld (0e03dh),a		;5e40   ; 0xE03D vida (b7:4F65)
	call pinta_power		;5e43   ; pinta_power: la barra POWER
	jp quita		;5e46   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
tipo_61_sale:		; +0x1D = 8 de vida, color 7
	ld (ix+01dh),008h		;5e49
	ld (ix+004h),007h		;5e4d   ; +0x04 color del sprite
cae:		; el objeto que cae: patron 0x78, forma 7; en el mapa (0xD000 tipo 0x1C) baja en Y a 0x80, si no se queda
	ld (ix+003h),078h		;5e51   ; +0x03 patron del sprite
	xor a			;5e55
	ld (ix+019h),a		;5e56   ; +0x19 sprites que gasta
	ld (ix+01bh),a		;5e59
	ld (ix+01ch),004h		;5e5c
	ld (ix+029h),007h		;5e60   ; +0x29 forma de choque
	set 7,(ix+007h)		;5e64   ; +0x07 estado (bit 7: ya preparado)
	ld a,(0d000h)		;5e68   ; 0xD000 Kelesis (objeto 0)
	cp 01ch		;5e6b
	jr z,L_5E7B		;5e6d
	ld (ix+008h),002h		;5e6f   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	xor a			;5e73
	ld (ix+00ch),a		;5e74   ; +0x0C velocidad X (alta)
	ld (ix+00dh),a		;5e77   ; +0x0D velocidad X (baja)
	ret			;5e7a
L_5E7B:
	xor a			;5e7b
	ld (ix+00ah),a		;5e7c   ; +0x0A velocidad Y (alta)
	inc a			;5e7f
	ld (ix+008h),a		;5e80   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+00bh),080h		;5e83   ; +0x0B velocidad Y (baja)
	ret			;5e87
tipo_67:		; como el 0x61 con 0x20 de vida y color 0x0A
	ld (ix+004h),00ah		;5e88   ; +0x04 color del sprite
	ld (ix+01dh),020h		;5e8c
	ld (ix+000h),061h		;5e90   ; +0x00 tipo
	jr cae		;5e94
jefe:		; los tipos 0x20-0x27, los 8 jefes: b5 funciones 12-19 (A = tipo + 0x8C)
	ld a,(ix+000h)		;5e96   ; +0x00 tipo
	add a,08ch		;5e99
	jp salta		;5e9b   ; salta: busca y salta a la funcion
tipo_65:		; la roca que se rompe en las cuevas de lado: 5 golpes (+0x20); al romperse, sube 16, borra sus casillas del mapa de 0xD900 (4 filas de b7:5EE6) y b5 funcion 7 repinta
	bit 7,(ix+007h)		;5e9e   ; +0x07 estado (bit 7: ya preparado)
	jr z,$+80		;5ea2
	ld a,(ix+002h)		;5ea4   ; fuera por la derecha: se va
	cp 0e0h		;5ea7
	jp nc,se_va		;5ea9   ; se_va: uno menos y fuera
	ld a,(ix+022h)		;5eac   ; +0x22 cuadros aturdido
	or a			;5eaf
	jr z,L_5EB6		;5eb0
	dec (ix+022h)		;5eb2   ; +0x22 cuadros aturdido
	ret			;5eb5
L_5EB6:
	call choca_espada		;5eb6   ; la espada?
	ret nc			;5eb9
	dec (ix+020h)		;5eba   ; un golpe menos; quedan: aturdida 10 cuadros, sonido 0x29
	jr z,L_5EC8		;5ebd
	ld (ix+022h),00ah		;5ebf   ; +0x22 cuadros aturdido
	ld a,029h		;5ec3
	jp sonido		;5ec5   ; sonido 0x29
L_5EC8:
	ld a,(ix+001h)		;5ec8   ; rota
	sub 010h		;5ecb
	ld (ix+001h),a		;5ecd   ; +0x01 Y
	call dir_d900		;5ed0   ; dir_d900: sonido 0x3D
	ld hl,05ee6h		;5ed3   ; las casillas de sustitucion
	exx			;5ed6
	ld b,004h		;5ed7
L_5ED9:
	call copia_3		;5ed9   ; copia_3: 3 casillas de HL' a la fila DE' del mapa de lado
	djnz L_5ED9		;5edc
	ld a,0a7h		;5ede   ; b5 funcion 7: repinta
	call salta		;5ee0   ; b5 funcion 0x07: pinta_cueva_l
	jp se_va		;5ee3   ; se_va: uno menos y fuera

; ----------------------------------------------------------------------
; DATOS roca_rota: 4 filas de 3 casillas que quedan al romper la roca
;   0x5ee6..0x5ef2  (12 bytes)
DATA_roca_rota:
	defb 08ch,020h,08ch	; 5ee6
	defb 087h,086h,087h	; 5ee9
	defb 085h,084h,085h	; 5eec
	defb 087h,086h,087h	; 5eef

; ======================================================================
; CODIGO 0x5ef2..0x5fd9  (231 bytes)
; ======================================================================


roca_pon:		; la roca: color 0, forma 0, 5 golpes, X 0xB8, Y 0x30
	ld (ix+004h),000h		;5ef2   ; +0x04 color del sprite
	ld (ix+029h),000h		;5ef6   ; +0x29 forma de choque
	ld (ix+020h),005h		;5efa   ; +0x20 vida
	ld (ix+002h),0b8h		;5efe   ; +0x02 X
	ld (ix+008h),000h		;5f02   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+001h),030h		;5f06   ; +0x01 Y
	ld (ix+019h),001h		;5f0a   ; +0x19 sprites que gasta
	set 7,(ix+007h)		;5f0e   ; +0x07 estado (bit 7: ya preparado)
	ret			;5f12
dir_d900:		; sonido 0x3D; DE = la casilla de la posicion de IX en el mapa de lado de 0xD900 (0xE058 = la columna del desplazamiento)
	ld a,03dh		;5f13
	call sonido		;5f15   ; sonido 0x3D
	call vdp_sin_irq		;5f18   ; vdp_sin_irq: R1 = 0xC2
	ld a,(0e058h)		;5f1b
	ld e,a			;5f1e
	ld d,0d9h		;5f1f
	ld a,(ix+001h)		;5f21   ; +0x01 Y
	and 0f8h		;5f24
	sub 010h		;5f26
	ld l,a			;5f28   ; HL = A
	ld h,000h		;5f29
	add hl,hl			;5f2b   ; * 4
	add hl,hl			;5f2c
	add hl,de			;5f2d
	ld a,l			;5f2e
	and 0e0h		;5f2f
	ld b,a			;5f31
	ld a,(ix+002h)		;5f32   ; +0x02 X
	rra			;5f35
	rra			;5f36
	rra			;5f37
	sub 01bh		;5f38
	add a,l			;5f3a
	and 01fh		;5f3b
	or b			;5f3d
	ld l,a			;5f3e
	ex de,hl			;5f3f
	ret			;5f40
copia_3:		; 3 casillas de HL' a la fila DE' del mapa de lado (la columna da la vuelta en 32) y baja una fila
	exx			;5f41
	push de			;5f42
	ld a,e			;5f43
	and 0e0h		;5f44
	ldi		;5f46
	call columna_32		;5f48   ; columna_32: E = la columna de E con los bits de fila de A
	ldi		;5f4b
	ldi		;5f4d
	call columna_32		;5f4f   ; columna_32: E = la columna de E con los bits de fila de A
	ex de,hl			;5f52
	pop hl			;5f53
	ld bc,00020h		;5f54
	add hl,bc			;5f57
	ex de,hl			;5f58
	exx			;5f59
	ret			;5f5a
columna_32:		; E = la columna de E con los bits de fila de A (vuelta en 32)
	ex af,af'			;5f5b
	ld a,e			;5f5c   ; la columna de E (vuelta en 32)...
	and 01fh		;5f5d
	ld e,a			;5f5f
	ex af,af'			;5f60
	or e			;5f61   ; ...con los bits altos de A
	ld e,a			;5f62
	ret			;5f63
tipo_66:		; la roca con algo dentro: al golpearla pone sus 3 filas de casillas (+0x1B, +0x1C) y queda como tipo 0x67 (lo que deja, 0x20 de vida)
	bit 7,(ix+007h)		;5f64   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_5F97		;5f68
	ld a,(ix+002h)		;5f6a   ; +0x02 X
	cp 0e0h		;5f6d
	jp nc,se_va		;5f6f   ; se_va: uno menos y fuera
	call choca_espada		;5f72   ; choca_espada: choque con Kelesis
	ret nc			;5f75
	call dir_d900		;5f76   ; dir_d900: sonido 0x3D
	ld h,(ix+01bh)		;5f79
	ld l,(ix+01ch)		;5f7c
	exx			;5f7f
	ld b,003h		;5f80
L_5F82:
	call copia_3		;5f82   ; copia_3: 3 casillas de HL' a la fila DE' del mapa de lado
	djnz L_5F82		;5f85
	ld a,0a7h		;5f87
	call salta		;5f89   ; b5 funcion 0x07: pinta_cueva_l
	ld (ix+007h),000h		;5f8c   ; +0x07 estado (bit 7: ya preparado)
	ld (ix+000h),067h		;5f90   ; +0x00 tipo
	jp uno_menos		;5f94   ; uno_menos: 0xE047 - 1
L_5F97:
	ld hl,05fd9h		;5f97   ; la primera vez: las casillas de b7:5FD9
roca_con:		; HL = sus casillas; tipo 0x66, colocada en el suelo (b7:5969), 5 golpes
	ld (ix+01bh),h		;5f9a
	ld (ix+01ch),l		;5f9d
	ld (ix+000h),066h		;5fa0   ; +0x00 tipo
	call altura_fondo		;5fa4   ; altura_fondo
	ld (ix+004h),000h		;5fa7   ; +0x04 color del sprite
	ld (ix+029h),000h		;5fab   ; +0x29 forma de choque
	ld (ix+020h),005h		;5faf   ; +0x20 vida
	ld (ix+008h),000h		;5fb3   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+019h),001h		;5fb7   ; +0x19 sprites que gasta
	set 7,(ix+007h)		;5fbb   ; +0x07 estado (bit 7: ya preparado)
	ret			;5fbf
tipo_68:		; roca con las casillas de b7:5FE2
	ld hl,05fe2h		;5fc0
	jr roca_con		;5fc3
tipo_69:		; roca con las casillas de b7:5FEB
	ld hl,05febh		;5fc5
	jr roca_con		;5fc8
tipo_6a:		; roca con las casillas de b7:5FF4
	ld hl,05ff4h		;5fca
	jr roca_con		;5fcd
tipo_6b:		; roca con las casillas de b7:5FFD
	ld hl,05ffdh		;5fcf
	jr roca_con		;5fd2
tipo_6c:		; roca con las casillas de b7:6006
	ld hl,06006h		;5fd4
	jr roca_con		;5fd7

; ----------------------------------------------------------------------
; DATOS rocas: 6 juegos de 3x3 casillas que deja cada roca al romperse (tipos
;   0x66, 0x68-0x6C)
;   0x5fd9..0x600f  (54 bytes)
DATA_rocas:
	defb 085h,084h,088h	; 5fd9
	defb 087h,086h,020h	; 5fdc
	defb 085h,084h,089h	; 5fdf
	defb 085h,084h,08bh	; 5fe2
	defb 087h,086h,020h	; 5fe5
	defb 088h,080h,081h	; 5fe8
	defb 085h,084h,085h	; 5feb
	defb 087h,086h,087h	; 5fee
	defb 085h,084h,085h	; 5ff1
	defb 085h,084h,085h	; 5ff4
	defb 087h,086h,087h	; 5ff7
	defb 081h,080h,081h	; 5ffa
	defb 085h,084h,085h	; 5ffd
	defb 087h,086h,087h	; 6000
	defb 088h,080h,081h	; 6003
	defb 085h,084h,088h	; 6006
	defb 087h,086h,020h	; 6009
	defb 088h,080h,081h	; 600c

; ======================================================================
; CODIGO 0x600f..0x6097  (136 bytes)
; ======================================================================


se_va:		; uno menos y fuera
	call uno_menos		;600f   ; uno_menos: 0xE047 - 1
	jp quita		;6012   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
tipo_04:		; un enemigo que va por las casillas libres: 3 de 4 veces hacia Kelesis, 1 al azar; anima segun el lado
	bit 7,(ix+007h)		;6015   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_6057		;6019
	call salidas		;601b   ; salidas: si IX esta en una casilla entera
	jr c,L_6035		;601e
	ld a,r		;6020
	and 003h		;6022
	jr z,L_602B		;6024
	call rodea		;6026   ; rodea: elige el lado libre
	jr L_6035		;6029
L_602B:
	call azar		;602b   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,h			;602e
	and 003h		;602f
	ld b,a			;6031
	call L_583C		;6032
L_6035:
	ld a,(ix+01bh)		;6035
	bit 0,a		;6038
	jp nz,enemigo_herido		;603a   ; enemigo_herido: si +0x22 cuenta
	bit 1,a		;603d
	jr nz,L_604C		;603f
	ld (ix+012h),09bh		;6041   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),060h		;6045   ; +0x13 tabla de animacion (alta)
	jp enemigo_herido		;6049   ; enemigo_herido: si +0x22 cuenta
L_604C:
	ld (ix+012h),097h		;604c   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),060h		;6050   ; +0x13 tabla de animacion (alta)
	jp enemigo_herido		;6054   ; enemigo_herido: si +0x22 cuenta
L_6057:
	ld bc,00103h		;6057   ; la primera vez: vida 1, dano 3, dinero 1, color 8
	ld de,00108h		;605a
L_605D:
	call pon_vida		;605d   ; sus datos (b7:595C)
	ld (ix+000h),004h		;6060   ; +0x00 tipo
	ld (ix+003h),080h		;6064   ; +0x03 patron del sprite
	ld (ix+012h),097h		;6068   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),060h		;606c   ; +0x13 tabla de animacion (alta)
	xor a			;6070
	ld (ix+010h),a		;6071   ; +0x10 paso de la animacion
	ld (ix+00ah),a		;6074   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;6077   ; +0x0C velocidad X (alta)
	ld (ix+011h),004h		;607a   ; +0x11 fin de la animacion
	ld (ix+009h),001h		;607e   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+00eh),001h		;6082   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;6086   ; +0x0F cuadros por paso de animacion
	ld (ix+01ch),001h		;608a
	ld (ix+029h),002h		;608e   ; +0x29 forma de choque
	set 7,(ix+007h)		;6092   ; +0x07 estado (bit 7: ya preparado)
	ret			;6096

; ----------------------------------------------------------------------
; DATOS anim_04: las animaciones del tipo 4 (patron, color)
;   0x6097..0x609f  (8 bytes)
DATA_anim_04:
	defb 080h,000h	; 6097
	defb 088h,000h	; 6099
	defb 0a0h,000h	; 609b
	defb 0a8h,000h	; 609d

; ======================================================================
; CODIGO 0x609f..0x610e  (111 bytes)
; ======================================================================


tipo_06:		; un enemigo que cada 0x80 cuadros suelta un tipo 0x16; se mueve como el 4
	bit 7,(ix+007h)		;609f   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_60CE		;60a3
	dec (ix+01dh)		;60a5
	jr nz,L_60B3		;60a8
	ld (ix+01dh),080h		;60aa
	ld a,016h		;60ae
	call hijo		;60b0   ; hijo: A = tipo
L_60B3:
	ld c,00fh		;60b3
	ld a,r		;60b5
	and 003h		;60b7
	jr nz,L_60C8		;60b9
	call azar		;60bb   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,l			;60be
	and 003h		;60bf
	ld b,a			;60c1
	call L_583C		;60c2
	jp enemigo_herido		;60c5   ; enemigo_herido: si +0x22 cuenta
L_60C8:
	call rodea		;60c8   ; rodea: elige el lado libre
	jp enemigo_herido		;60cb   ; enemigo_herido: si +0x22 cuenta
L_60CE:
	ld bc,03263h		;60ce   ; la primera vez: vida 0x32, dano 0x63, dinero 0x32, color 8
	ld de,03208h		;60d1
	call pon_vida		;60d4   ; pon_vida: +0x20 = B
	ld (ix+003h),080h		;60d7   ; +0x03 patron del sprite
	ld (ix+012h),00eh		;60db   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),061h		;60df   ; +0x13 tabla de animacion (alta)
	xor a			;60e3
	ld (ix+010h),a		;60e4   ; +0x10 paso de la animacion
	ld (ix+00ah),a		;60e7   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;60ea   ; +0x0C velocidad X (alta)
	ld (ix+011h),004h		;60ed   ; +0x11 fin de la animacion
	ld (ix+009h),001h		;60f1   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+00eh),001h		;60f5   ; +0x0E cuenta de la animacion
	ld (ix+00fh),010h		;60f9   ; +0x0F cuadros por paso de animacion
	ld (ix+01ch),001h		;60fd
	ld (ix+01dh),080h		;6101
	ld (ix+029h),000h		;6105   ; +0x29 forma de choque
	set 7,(ix+007h)		;6109   ; +0x07 estado (bit 7: ya preparado)
	ret			;610d

; ----------------------------------------------------------------------
; DATOS anim_610E: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:60DB
;   0x610e..0x6112  (4 bytes)
DATA_anim_610E:
	defb 080h,000h	; 610e
	defb 088h,000h	; 6110

; ======================================================================
; CODIGO 0x6112..0x6177  (101 bytes)
; ======================================================================


L_6112:
	bit 7,(ix+007h)		;6112   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_6127		;6116
	ld a,(0d001h)		;6118   ; 0xD001 Y de Kelesis
	ld (ix+014h),a		;611b   ; +0x14 destino Y
	ld a,(0d002h)		;611e   ; 0xD002 X de Kelesis
	ld (ix+015h),a		;6121   ; +0x15 destino X
	jp enemigo_herido		;6124   ; enemigo_herido: si +0x22 cuenta
L_6127:
	ld bc,00102h		;6127
	ld de,00304h		;612a
L_612D:
	call pon_vida		;612d   ; pon_vida: +0x20 = B
	ld (ix+000h),007h		;6130   ; +0x00 tipo
	ld (ix+003h),080h		;6134   ; +0x03 patron del sprite
	ld (ix+012h),077h		;6138   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),061h		;613c   ; +0x13 tabla de animacion (alta)
	xor a			;6140
	ld (ix+010h),a		;6141   ; +0x10 paso de la animacion
	ld (ix+00ah),a		;6144   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;6147   ; +0x0C velocidad X (alta)
	ld (ix+011h),004h		;614a   ; +0x11 fin de la animacion
	ld (ix+009h),001h		;614e   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+00eh),001h		;6152   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;6156   ; +0x0F cuadros por paso de animacion
	ld a,008h		;615a
	ld (ix+016h),a		;615c   ; +0x16 aceleracion Y
	ld (ix+017h),a		;615f   ; +0x17 aceleracion X
	ld (ix+01ch),001h		;6162
	ld (ix+029h),003h		;6166   ; +0x29 forma de choque
	set 7,(ix+007h)		;616a   ; +0x07 estado (bit 7: ya preparado)
	set 3,(ix+008h)		;616e   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	set 4,(ix+008h)		;6172   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ret			;6176

; ----------------------------------------------------------------------
; DATOS anim_6177: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:6138
;   0x6177..0x617b  (4 bytes)
DATA_anim_6177:
	defb 080h,000h	; 6177
	defb 088h,000h	; 6179

; ======================================================================
; CODIGO 0x617b..0x6282  (263 bytes)
; ======================================================================


L_617B:
	bit 7,(ix+007h)		;617b   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_61E7		;617f
	dec (ix+01bh)		;6181
	jr nz,L_61A5		;6184
	ld (ix+01eh),004h		;6186
	ld e,00ch		;618a
	ld (ix+01dh),e		;618c
	call velocidad		;618f   ; velocidad: E = direccion
	set 0,(ix+008h)		;6192   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	set 1,(ix+008h)		;6196   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld a,(ix+01ch)		;619a
	add a,008h		;619d
	ld (ix+003h),a		;619f   ; +0x03 patron del sprite
	jp enemigo_herido		;61a2   ; enemigo_herido: si +0x22 cuenta
L_61A5:
	bit 7,(ix+01bh)		;61a5
	jp z,enemigo_herido		;61a9   ; enemigo_herido: si +0x22 cuenta
	dec (ix+01eh)		;61ac
	jp nz,enemigo_herido		;61af   ; enemigo_herido: si +0x22 cuenta
	ld a,(ix+01dh)		;61b2
	cp 004h		;61b5
	jr nz,L_61C8		;61b7
	ld (ix+01bh),010h		;61b9
	res 0,(ix+008h)		;61bd   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	res 1,(ix+008h)		;61c1   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jp enemigo_herido		;61c5   ; enemigo_herido: si +0x22 cuenta
L_61C8:
	ld b,a			;61c8
	and 007h		;61c9
	jr nz,L_61D3		;61cb
	ld a,(ix+01ch)		;61cd
	ld (ix+003h),a		;61d0   ; +0x03 patron del sprite
L_61D3:
	ld (ix+01eh),004h		;61d3
	ld a,b			;61d7
	add a,(ix+01fh)		;61d8
	and 00fh		;61db
	ld (ix+01dh),a		;61dd
	ld e,a			;61e0
	call velocidad		;61e1   ; velocidad: E = direccion
	jp enemigo_herido		;61e4   ; enemigo_herido: si +0x22 cuenta
L_61E7:
	ld bc,00204h		;61e7
	ld de,00203h		;61ea
L_61ED:
	call pon_vida		;61ed   ; pon_vida: +0x20 = B
	ld (ix+000h),008h		;61f0   ; +0x00 tipo
	ld a,(ix+008h)		;61f4   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	and 0f8h		;61f7
	ld (ix+008h),a		;61f9   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	xor a			;61fc
	ld (ix+00ah),a		;61fd   ; +0x0A velocidad Y (alta)
	ld (ix+01bh),010h		;6200
	ld a,r		;6204
	and 002h		;6206
	dec a			;6208
	ld (ix+01fh),a		;6209
	inc a			;620c
	add a,a			;620d   ; * 16
	add a,a			;620e
	add a,a			;620f
	add a,a			;6210
	add a,080h		;6211
	ld (ix+01ch),a		;6213
	ld (ix+003h),a		;6216   ; +0x03 patron del sprite
	ld (ix+009h),002h		;6219   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+029h),002h		;621d   ; +0x29 forma de choque
	set 7,(ix+007h)		;6221   ; +0x07 estado (bit 7: ya preparado)
	ret			;6225
L_6226:
	bit 7,(ix+007h)		;6226   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_622F		;622a
	jp enemigo_herido		;622c   ; enemigo_herido: si +0x22 cuenta
L_622F:
	ld bc,00104h		;622f
	ld de,0020bh		;6232
L_6235:
	call pon_vida		;6235   ; pon_vida: +0x20 = B
	ld (ix+000h),009h		;6238   ; +0x00 tipo
	xor a			;623c
	ld (ix+010h),a		;623d   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;6240   ; +0x11 fin de la animacion
	ld (ix+009h),002h		;6244   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+00eh),001h		;6248   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;624c   ; +0x0F cuadros por paso de animacion
	ld (ix+029h),003h		;6250   ; +0x29 forma de choque
	set 7,(ix+007h)		;6254   ; +0x07 estado (bit 7: ya preparado)
	call hacia_jugador		;6258   ; hacia_jugador: E = la direccion
	ld a,e			;625b
	add a,004h		;625c
	and 00fh		;625e
	cp 008h		;6260
	jr c,L_6273		;6262
	ld (ix+003h),080h		;6264   ; +0x03 patron del sprite
	ld (ix+012h),082h		;6268   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),062h		;626c   ; +0x13 tabla de animacion (alta)
	jp velocidad		;6270   ; velocidad: E = direccion
L_6273:
	ld (ix+003h),0a0h		;6273   ; +0x03 patron del sprite
	ld (ix+012h),086h		;6277   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),062h		;627b   ; +0x13 tabla de animacion (alta)
	jp velocidad		;627f   ; velocidad: E = direccion

; ----------------------------------------------------------------------
; DATOS anim_6282: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:6268, b7:6277
;   0x6282..0x628a  (8 bytes)
DATA_anim_6282:
	defb 080h,000h	; 6282
	defb 088h,000h	; 6284
	defb 0a0h,000h	; 6286
	defb 0a8h,000h	; 6288

; ======================================================================
; CODIGO 0x628a..0x6311  (135 bytes)
; ======================================================================


L_628A:
	bit 7,(ix+007h)		;628a   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_62CB		;628e
	dec (ix+01dh)		;6290
	jr nz,L_629A		;6293
	ld a,017h		;6295
	call hijo		;6297   ; hijo: A = tipo
L_629A:
	call salidas		;629a   ; salidas: si IX esta en una casilla entera
	jr c,L_62C8		;629d
	ld a,c			;629f
	add a,a			;62a0   ; los lados libres repetidos en los 4 bits altos
	add a,a			;62a1
	add a,a			;62a2
	add a,a			;62a3
	or c			;62a4
	jp z,L_62C8		;62a5   ; ninguno: sigue igual
	ld c,a			;62a8
	ld a,r		;62a9   ; desde un lado al azar (0-3)
	and 003h		;62ab
	ld b,a			;62ad
	ld a,c			;62ae
	ld c,b			;62af
	inc b			;62b0
	rlca			;62b1
L_62B2:
	rrca			;62b2   ; gira hasta el lado elegido
	djnz L_62B2		;62b3
	ld b,003h		;62b5
L_62B7:
	rrca			;62b7   ; el primer lado libre desde ahi
	jr z,L_62BD		;62b8
	inc c			;62ba
	djnz L_62B7		;62bb
L_62BD:
	ld a,c			;62bd   ; la direccion de ese lado (lado * 4)
	and 003h		;62be
	add a,a			;62c0   ; * 4
	add a,a			;62c1
	ld e,a			;62c2
	call velocidad		;62c3   ; velocidad: E = direccion
	jr L_62C8		;62c6
L_62C8:
	jp enemigo_herido		;62c8   ; enemigo_herido: si +0x22 cuenta
L_62CB:
	ld bc,00407h		;62cb
	ld de,00507h		;62ce
L_62D1:
	call pon_vida		;62d1   ; pon_vida: +0x20 = B
	ld (ix+000h),00ah		;62d4   ; +0x00 tipo
	ld (ix+003h),080h		;62d8   ; +0x03 patron del sprite
	ld (ix+012h),011h		;62dc   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),063h		;62e0   ; +0x13 tabla de animacion (alta)
	xor a			;62e4
	ld (ix+010h),a		;62e5   ; +0x10 paso de la animacion
	ld (ix+00ah),a		;62e8   ; +0x0A velocidad Y (alta)
	ld (ix+00dh),a		;62eb   ; +0x0D velocidad X (baja)
	ld (ix+00ch),a		;62ee   ; +0x0C velocidad X (alta)
	ld (ix+00bh),a		;62f1   ; +0x0B velocidad Y (baja)
	ld (ix+011h),004h		;62f4   ; +0x11 fin de la animacion
	ld (ix+009h),001h		;62f8   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+00eh),001h		;62fc   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;6300   ; +0x0F cuadros por paso de animacion
	ld (ix+01dh),000h		;6304
	ld (ix+029h),008h		;6308   ; +0x29 forma de choque
	set 7,(ix+007h)		;630c   ; +0x07 estado (bit 7: ya preparado)
	ret			;6310

; ----------------------------------------------------------------------
; DATOS anim_6311: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:62DC
;   0x6311..0x6315  (4 bytes)
DATA_anim_6311:
	defb 080h,000h	; 6311
	defb 088h,000h	; 6313

; ======================================================================
; CODIGO 0x6315..0x6385  (112 bytes)
; ======================================================================


L_6315:
	bit 7,(ix+007h)		;6315   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_6345		;6319
	call salidas		;631b   ; salidas: si IX esta en una casilla entera
	jr c,L_6323		;631e
	call rodea		;6320   ; rodea: elige el lado libre
L_6323:
	ld a,(ix+01bh)		;6323
	bit 0,a		;6326
	jp nz,enemigo_herido		;6328   ; enemigo_herido: si +0x22 cuenta
	bit 1,a		;632b
	jr nz,L_633A		;632d
	ld (ix+012h),089h		;632f   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),063h		;6333   ; +0x13 tabla de animacion (alta)
	jp enemigo_herido		;6337   ; enemigo_herido: si +0x22 cuenta
L_633A:
	ld (ix+012h),085h		;633a   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),063h		;633e   ; +0x13 tabla de animacion (alta)
	jp enemigo_herido		;6342   ; enemigo_herido: si +0x22 cuenta
L_6345:
	ld bc,00705h		;6345
	ld de,00503h		;6348
L_634B:
	call pon_vida		;634b   ; pon_vida: +0x20 = B
	ld (ix+000h),00bh		;634e   ; +0x00 tipo
	ld (ix+003h),080h		;6352   ; +0x03 patron del sprite
	ld (ix+012h),085h		;6356   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),063h		;635a   ; +0x13 tabla de animacion (alta)
	xor a			;635e
	ld (ix+010h),a		;635f   ; +0x10 paso de la animacion
	ld (ix+00ah),a		;6362   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;6365   ; +0x0C velocidad X (alta)
	ld (ix+011h),004h		;6368   ; +0x11 fin de la animacion
	ld (ix+009h),001h		;636c   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+00eh),001h		;6370   ; +0x0E cuenta de la animacion
	ld (ix+00fh),00ch		;6374   ; +0x0F cuadros por paso de animacion
	ld (ix+01ch),001h		;6378
	ld (ix+029h),009h		;637c   ; +0x29 forma de choque
	set 7,(ix+007h)		;6380   ; +0x07 estado (bit 7: ya preparado)
	ret			;6384

; ----------------------------------------------------------------------
; DATOS anim_6385: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:632F, b7:633A, b7:6356
;   0x6385..0x638d  (8 bytes)
DATA_anim_6385:
	defb 080h,000h	; 6385
	defb 088h,000h	; 6387
	defb 0a0h,000h	; 6389
	defb 0a8h,000h	; 638b

; ======================================================================
; CODIGO 0x638d..0x642c  (159 bytes)
; ======================================================================


L_638D:
	bit 7,(ix+007h)		;638d   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_63E8		;6391
	call salidas		;6393   ; salidas: si IX esta en una casilla entera
	jr c,L_639B		;6396
	call rodea		;6398   ; rodea: elige el lado libre
L_639B:
	ld a,(ix+01bh)		;639b
	bit 0,a		;639e
	jr nz,L_63B8		;63a0
	bit 1,a		;63a2
	jr nz,L_63B0		;63a4
	ld (ix+012h),030h		;63a6   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),064h		;63aa   ; +0x13 tabla de animacion (alta)
	jr L_63B8		;63ae
L_63B0:
	ld (ix+012h),02ch		;63b0   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),064h		;63b4   ; +0x13 tabla de animacion (alta)
L_63B8:
	dec (ix+01dh)		;63b8
	jr z,L_63C6		;63bb
	bit 7,(ix+01dh)		;63bd
	jr nz,L_63D1		;63c1
	jp enemigo_herido		;63c3   ; enemigo_herido: si +0x22 cuenta
L_63C6:
	ld a,(ix+008h)		;63c6   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	and 0f8h		;63c9
	ld (ix+008h),a		;63cb   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jp enemigo_herido		;63ce   ; enemigo_herido: si +0x22 cuenta
L_63D1:
	ld a,(ix+01dh)		;63d1
	cp 0e0h		;63d4
	jp nc,enemigo_herido		;63d6   ; enemigo_herido: si +0x22 cuenta
	ld (ix+01dh),040h		;63d9
	ld a,(ix+008h)		;63dd   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	or 007h		;63e0
	ld (ix+008h),a		;63e2   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jp enemigo_herido		;63e5   ; enemigo_herido: si +0x22 cuenta
L_63E8:
	ld bc,0070ah		;63e8
	ld de,00505h		;63eb
L_63EE:
	call pon_vida		;63ee   ; pon_vida: +0x20 = B
	ld (ix+000h),00ch		;63f1   ; +0x00 tipo
	ld (ix+003h),080h		;63f5   ; +0x03 patron del sprite
	ld (ix+012h),02ch		;63f9   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),064h		;63fd   ; +0x13 tabla de animacion (alta)
	xor a			;6401
	ld (ix+010h),a		;6402   ; +0x10 paso de la animacion
	ld (ix+00ah),a		;6405   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;6408   ; +0x0C velocidad X (alta)
	ld (ix+011h),004h		;640b   ; +0x11 fin de la animacion
	ld (ix+009h),001h		;640f   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+00eh),001h		;6413   ; +0x0E cuenta de la animacion
	ld (ix+00fh),006h		;6417   ; +0x0F cuadros por paso de animacion
	ld (ix+01ch),001h		;641b
	ld (ix+01dh),040h		;641f
	ld (ix+029h),003h		;6423   ; +0x29 forma de choque
	set 7,(ix+007h)		;6427   ; +0x07 estado (bit 7: ya preparado)
	ret			;642b

; ----------------------------------------------------------------------
; DATOS anim_642C: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:63A6, b7:63B0, b7:63F9
;   0x642c..0x6434  (8 bytes)
DATA_anim_642C:
	defb 080h,000h	; 642c
	defb 088h,000h	; 642e
	defb 0a0h,000h	; 6430
	defb 0a8h,000h	; 6432

; ======================================================================
; CODIGO 0x6434..0x64ce  (154 bytes)
; ======================================================================


L_6434:
	bit 7,(ix+007h)		;6434   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_648E		;6438
	call salidas		;643a   ; salidas: si IX esta en una casilla entera
	jr c,L_646C		;643d
	ld a,(ix+01bh)		;643f
	add a,002h		;6442
	and 003h		;6444
	ld b,a			;6446
	inc b			;6447
	ld d,b			;6448
	ld a,c			;6449
L_644A:
	rrca			;644a
	djnz L_644A		;644b
	res 7,a		;644d
	ld b,d			;644f
L_6450:
	rlca			;6450
	djnz L_6450		;6451
	or a			;6453
	jr z,L_6457		;6454
	ld c,a			;6456
L_6457:
	ld a,r		;6457
	and 003h		;6459
	jr z,L_6462		;645b
	call rodea		;645d   ; rodea: elige el lado libre
	jr L_646C		;6460
L_6462:
	call azar		;6462   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,h			;6465
	and 003h		;6466
	ld b,a			;6468
	call L_583C		;6469
L_646C:
	ld a,(ix+01bh)		;646c
	bit 0,a		;646f
	jp nz,enemigo_herido		;6471   ; enemigo_herido: si +0x22 cuenta
	bit 1,a		;6474
	jr nz,L_6483		;6476
	ld (ix+012h),0d2h		;6478   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),064h		;647c   ; +0x13 tabla de animacion (alta)
	jp enemigo_herido		;6480   ; enemigo_herido: si +0x22 cuenta
L_6483:
	ld (ix+012h),0ceh		;6483   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),064h		;6487   ; +0x13 tabla de animacion (alta)
	jp enemigo_herido		;648b   ; enemigo_herido: si +0x22 cuenta
L_648E:
	ld bc,0020ah		;648e
	ld de,0040eh		;6491
L_6494:
	call pon_vida		;6494   ; pon_vida: +0x20 = B
	ld (ix+000h),00dh		;6497   ; +0x00 tipo
	ld (ix+003h),080h		;649b   ; +0x03 patron del sprite
	ld (ix+012h),0ceh		;649f   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),064h		;64a3   ; +0x13 tabla de animacion (alta)
	xor a			;64a7
	ld (ix+010h),a		;64a8   ; +0x10 paso de la animacion
	ld (ix+00ah),a		;64ab   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;64ae   ; +0x0C velocidad X (alta)
	ld (ix+011h),004h		;64b1   ; +0x11 fin de la animacion
	ld (ix+009h),002h		;64b5   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+00eh),001h		;64b9   ; +0x0E cuenta de la animacion
	ld (ix+00fh),007h		;64bd   ; +0x0F cuadros por paso de animacion
	ld (ix+01ch),001h		;64c1
	ld (ix+029h),00ah		;64c5   ; +0x29 forma de choque
	set 7,(ix+007h)		;64c9   ; +0x07 estado (bit 7: ya preparado)
	ret			;64cd

; ----------------------------------------------------------------------
; DATOS anim_64CE: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:6478, b7:6483, b7:649F
;   0x64ce..0x64d6  (8 bytes)
DATA_anim_64CE:
	defb 080h,000h	; 64ce
	defb 088h,000h	; 64d0
	defb 0a0h,000h	; 64d2
	defb 0a8h,000h	; 64d4

; ======================================================================
; CODIGO 0x64d6..0x6560  (138 bytes)
; ======================================================================


L_64D6:
	bit 7,(ix+007h)		;64d6   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_6568		;64da
	call salidas		;64dd   ; salidas: si IX esta en una casilla entera
	jr c,L_64F7		;64e0
	ld a,r		;64e2
	and 003h		;64e4
	jr nz,L_64ED		;64e6
	call rodea		;64e8   ; rodea: elige el lado libre
	jr L_64F7		;64eb
L_64ED:
	call azar		;64ed   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,h			;64f0
	and 003h		;64f1
	ld b,a			;64f3
	call L_583C		;64f4
L_64F7:
	ld a,(ix+01bh)		;64f7
	call L_6551		;64fa
	ld (ix+012h),l		;64fd   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),h		;6500   ; +0x13 tabla de animacion (alta)
	dec (ix+01dh)		;6503
	jr z,L_6511		;6506
	bit 7,(ix+01dh)		;6508
	jr nz,L_652F		;650c
	jp enemigo_herido		;650e   ; enemigo_herido: si +0x22 cuenta
L_6511:
	ld a,(ix+008h)		;6511   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	and 0f8h		;6514
	ld (ix+008h),a		;6516   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	call hacia_jugador		;6519   ; hacia_jugador: E = la direccion
	ld a,e			;651c
	add a,002h		;651d
	rrca			;651f
	and 006h		;6520
	ld (ix+01eh),a		;6522
	call L_6552		;6525
	ld a,(hl)			;6528
	ld (ix+003h),a		;6529   ; +0x03 patron del sprite
	jp enemigo_herido		;652c   ; enemigo_herido: si +0x22 cuenta
L_652F:
	ld a,(ix+01dh)		;652f
	cp 080h		;6532
	jr nz,L_6541		;6534
	ld a,(ix+008h)		;6536   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	or 007h		;6539
	ld (ix+008h),a		;653b   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jp enemigo_herido		;653e   ; enemigo_herido: si +0x22 cuenta
L_6541:
	cp 0c0h		;6541
	jp nz,enemigo_herido		;6543   ; enemigo_herido: si +0x22 cuenta
	ld a,(ix+01eh)		;6546
	srl a		;6549
	ld c,a			;654b
	ld a,018h		;654c
	jp hijo_c		;654e   ; hijo_c: como hijo, con +0x1A = C
L_6551:
	add a,a			;6551
L_6552:
	and 006h		;6552   ; A & 6: la entrada (palabras)
	ld hl,06560h		;6554   ; la tabla b7:6560
	ld e,a			;6557   ; DE = A
	ld d,000h		;6558
	add hl,de			;655a
	ld a,(hl)			;655b   ; HL = la palabra
	inc hl			;655c
	ld h,(hl)			;655d
	ld l,a			;655e
	ret			;655f

; ----------------------------------------------------------------------
; DATOS anims_6560: 4 punteros a animaciones por lado (b7:6552)
;   0x6560..0x6568  (8 bytes)
DATA_anims_6560:
	defw 065b0h,065b4h,065ach,065b8h	; 6560  -> 0x65b0 0x65b4 DATA_anim_65AC 0x65b8

; ======================================================================
; CODIGO 0x6568..0x65ac  (68 bytes)
; ======================================================================


L_6568:
	ld bc,0030ah		;6568
	ld de,00605h		;656b
L_656E:
	call pon_vida		;656e   ; pon_vida: +0x20 = B
	ld (ix+000h),00eh		;6571   ; +0x00 tipo
	ld (ix+003h),080h		;6575   ; +0x03 patron del sprite
	ld (ix+012h),0b4h		;6579   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),065h		;657d   ; +0x13 tabla de animacion (alta)
	xor a			;6581
	ld (ix+010h),a		;6582   ; +0x10 paso de la animacion
	ld (ix+00ah),a		;6585   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;6588   ; +0x0C velocidad X (alta)
	ld (ix+011h),004h		;658b   ; +0x11 fin de la animacion
	ld (ix+009h),002h		;658f   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+00eh),001h		;6593   ; +0x0E cuenta de la animacion
	ld (ix+00fh),006h		;6597   ; +0x0F cuadros por paso de animacion
	ld (ix+01ch),001h		;659b
	ld (ix+01dh),070h		;659f
	ld (ix+029h),00ah		;65a3   ; +0x29 forma de choque
	set 7,(ix+007h)		;65a7   ; +0x07 estado (bit 7: ya preparado)
	ret			;65ab

; ----------------------------------------------------------------------
; DATOS anim_65AC: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:6579
;   0x65ac..0x65bc  (16 bytes)
DATA_anim_65AC:
	defb 080h,000h	; 65ac
	defb 088h,000h	; 65ae
	defb 0a0h,000h	; 65b0
	defb 0a8h,000h	; 65b2
	defb 090h,000h	; 65b4
	defb 0b0h,000h	; 65b6
	defb 098h,000h	; 65b8
	defb 0b8h,000h	; 65ba

; ======================================================================
; CODIGO 0x65bc..0x6661  (165 bytes)
; ======================================================================


L_65BC:
	bit 7,(ix+007h)		;65bc   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_661B		;65c0
	dec (ix+01dh)		;65c2
	jr nz,L_65CC		;65c5
	ld a,019h		;65c7
	call hijo		;65c9   ; hijo: A = tipo
L_65CC:
	call salidas		;65cc   ; salidas: si IX esta en una casilla entera
	jr c,L_65F9		;65cf
	ld a,r		;65d1
	and 001h		;65d3
	jr z,L_65E2		;65d5
	call rodea		;65d7   ; rodea: elige el lado libre
	ld (ix+009h),002h		;65da   ; +0x09 pasos de aceleracion por cuadro
	ld a,004h		;65de
	jr L_65F2		;65e0
L_65E2:
	call azar		;65e2   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,h			;65e5
	and 003h		;65e6
	ld b,a			;65e8
	ld (ix+009h),001h		;65e9   ; +0x09 pasos de aceleracion por cuadro
	call L_583C		;65ed
	ld a,008h		;65f0
L_65F2:
	ld (ix+00eh),001h		;65f2   ; +0x0E cuenta de la animacion
	ld (ix+00fh),a		;65f6   ; +0x0F cuadros por paso de animacion
L_65F9:
	ld a,(ix+01bh)		;65f9
	bit 0,a		;65fc
	jp nz,enemigo_herido		;65fe   ; enemigo_herido: si +0x22 cuenta
	bit 1,a		;6601
	jr nz,L_6610		;6603
	ld (ix+012h),065h		;6605   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),066h		;6609   ; +0x13 tabla de animacion (alta)
	jp enemigo_herido		;660d   ; enemigo_herido: si +0x22 cuenta
L_6610:
	ld (ix+012h),061h		;6610   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),066h		;6614   ; +0x13 tabla de animacion (alta)
	jp enemigo_herido		;6618   ; enemigo_herido: si +0x22 cuenta
L_661B:
	ld bc,0030fh		;661b
	ld de,0070dh		;661e
L_6621:
	call pon_vida		;6621   ; pon_vida: +0x20 = B
	ld (ix+000h),00fh		;6624   ; +0x00 tipo
	ld (ix+003h),080h		;6628   ; +0x03 patron del sprite
	ld (ix+012h),061h		;662c   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),066h		;6630   ; +0x13 tabla de animacion (alta)
	xor a			;6634
	ld (ix+010h),a		;6635   ; +0x10 paso de la animacion
	ld (ix+00ah),a		;6638   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;663b   ; +0x0C velocidad X (alta)
	ld (ix+011h),004h		;663e   ; +0x11 fin de la animacion
	ld (ix+009h),001h		;6642   ; +0x09 pasos de aceleracion por cuadro
	ld a,008h		;6646
	ld (ix+00eh),008h		;6648   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;664c   ; +0x0F cuadros por paso de animacion
	ld (ix+01ch),001h		;6650
	ld (ix+01dh),000h		;6654
	ld (ix+029h),00ah		;6658   ; +0x29 forma de choque
	set 7,(ix+007h)		;665c   ; +0x07 estado (bit 7: ya preparado)
	ret			;6660

; ----------------------------------------------------------------------
; DATOS anim_6661: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:6605, b7:6610, b7:662C
;   0x6661..0x6669  (8 bytes)
DATA_anim_6661:
	defb 080h,000h	; 6661
	defb 088h,000h	; 6663
	defb 0a0h,000h	; 6665
	defb 0a8h,000h	; 6667

; ======================================================================
; CODIGO 0x6669..0x671c  (179 bytes)
; ======================================================================


L_6669:
	bit 7,(ix+007h)		;6669   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_66C8		;666d
	dec (ix+01eh)		;666f
	jr nz,L_6679		;6672
	ld a,014h		;6674
	call hijo		;6676   ; hijo: A = tipo
L_6679:
	dec (ix+01ch)		;6679   ; cada (+0x1C) cuadros gira
	jr nz,L_66C5		;667c
	call hacia_jugador		;667e   ; hacia_jugador: E = la direccion
	ld a,e			;6681   ; la direccion contraria a Kelesis
	add a,008h		;6682
	and 00fh		;6684
	ld b,a			;6686
	ld a,(ix+01dh)		;6687   ; +0x1D += +0x1B (el giro), en 16 direcciones
	add a,(ix+01bh)		;668a
	and 00fh		;668d
	ld (ix+01dh),a		;668f
	sub b			;6692   ; cuanto le falta para mirar a Kelesis
	jr nc,L_6697		;6693
	neg		;6695   ; en valor absoluto
L_6697:
	cp 009h		;6697
	jr c,L_669F		;6699
	ld b,a			;669b
	ld a,010h		;669c
	sub b			;669e
L_669F:
	inc a			;669f
	add a,a			;66a0
	ld (ix+01ch),a		;66a1
	ld a,(ix+01dh)		;66a4
	ld e,a			;66a7
	add a,004h		;66a8
	and 00fh		;66aa
	cp 008h		;66ac
	jr c,L_66BA		;66ae
	ld (ix+012h),01ch		;66b0   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),067h		;66b4   ; +0x13 tabla de animacion (alta)
	jr L_66C2		;66b8
L_66BA:
	ld (ix+012h),020h		;66ba   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),067h		;66be   ; +0x13 tabla de animacion (alta)
L_66C2:
	call velocidad		;66c2   ; velocidad: E = direccion
L_66C5:
	jp enemigo_herido		;66c5   ; enemigo_herido: si +0x22 cuenta
L_66C8:
	ld bc,00105h		;66c8
	ld de,0050ah		;66cb
L_66CE:
	call pon_vida		;66ce   ; pon_vida: +0x20 = B
	ld (ix+000h),010h		;66d1   ; +0x00 tipo
	ld (ix+003h),080h		;66d5   ; +0x03 patron del sprite
	ld (ix+012h),01ch		;66d9   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),067h		;66dd   ; +0x13 tabla de animacion (alta)
	xor a			;66e1
	ld (ix+010h),a		;66e2   ; +0x10 paso de la animacion
	ld (ix+00ah),a		;66e5   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;66e8   ; +0x0C velocidad X (alta)
	ld (ix+011h),004h		;66eb   ; +0x11 fin de la animacion
	ld (ix+009h),002h		;66ef   ; +0x09 pasos de aceleracion por cuadro
	ld a,008h		;66f3
	ld (ix+00eh),001h		;66f5   ; +0x0E cuenta de la animacion
	ld (ix+00fh),001h		;66f9   ; +0x0F cuadros por paso de animacion
	ld a,r		;66fd
	and 002h		;66ff
	dec a			;6701
	ld (ix+01bh),a		;6702
	ld (ix+01ch),001h		;6705
	call hacia_jugador		;6709   ; hacia_jugador: E = la direccion
	ld (ix+01dh),e		;670c
	ld (ix+01eh),000h		;670f
	ld (ix+029h),006h		;6713   ; +0x29 forma de choque
	set 7,(ix+007h)		;6717   ; +0x07 estado (bit 7: ya preparado)
	ret			;671b

; ----------------------------------------------------------------------
; DATOS anim_671C: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:66B0, b7:66D9, b7:66BA
;   0x671c..0x6724  (8 bytes)
DATA_anim_671C:
	defb 080h,000h	; 671c
	defb 088h,000h	; 671e
	defb 0a0h,000h	; 6720
	defb 0a8h,000h	; 6722

; ======================================================================
; CODIGO 0x6724..0x6775  (81 bytes)
; ======================================================================


L_6724:
	bit 7,(ix+007h)		;6724   ; +0x07 estado (bit 7: ya preparado)
	jr z,$+85		;6728
	dec (ix+01dh)		;672a
	jr nz,L_6737		;672d
	ld c,(ix+01bh)		;672f
	ld a,01bh		;6732
	call hijo_c		;6734   ; hijo_c: como hijo, con +0x1A = C
L_6737:
	call salidas		;6737   ; salidas: si IX esta en una casilla entera
	jr c,L_675E		;673a
	ld a,(ix+01bh)		;673c
	add a,002h		;673f
	and 003h		;6741
	ld b,a			;6743
	inc b			;6744
	ld d,b			;6745
	ld a,c			;6746
L_6747:
	rrca			;6747
	djnz L_6747		;6748
	res 7,a		;674a
	ld b,d			;674c
L_674D:
	rlca			;674d
	djnz L_674D		;674e
	or a			;6750
	jr z,L_6754		;6751
	ld c,a			;6753
L_6754:
	call azar		;6754   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,h			;6757
	and 003h		;6758
	ld b,a			;675a
	call L_583C		;675b
L_675E:
	ld a,(ix+01bh)		;675e
	add a,a			;6761
	ld e,a			;6762   ; DE = A
	ld d,000h		;6763
	ld hl,06775h		;6765
	add hl,de			;6768
	ld a,(hl)			;6769
	ld (ix+012h),a		;676a   ; +0x12 tabla de animacion (baja)
	inc hl			;676d
	ld a,(hl)			;676e
	ld (ix+013h),a		;676f   ; +0x13 tabla de animacion (alta)
	jp enemigo_herido		;6772   ; enemigo_herido: si +0x22 cuenta

; ----------------------------------------------------------------------
; DATOS anims_6775: 4 punteros a animaciones por lado (b7:6765)
;   0x6775..0x677d  (8 bytes)
DATA_anims_6775:
	defw 067bdh,067c1h,067b9h,067c5h	; 6775  -> 0x67bd 0x67c1 DATA_anim_67B9 0x67c5

; ======================================================================
; CODIGO 0x677d..0x67b9  (60 bytes)
; ======================================================================


L_677D:
	ld bc,01428h		;677d
	ld de,02805h		;6780
	call pon_vida		;6783   ; pon_vida: +0x20 = B
	ld (ix+003h),080h		;6786   ; +0x03 patron del sprite
	ld (ix+012h),0b9h		;678a   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),067h		;678e   ; +0x13 tabla de animacion (alta)
	xor a			;6792
	ld (ix+010h),a		;6793   ; +0x10 paso de la animacion
	ld (ix+00ah),a		;6796   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;6799   ; +0x0C velocidad X (alta)
	ld (ix+011h),004h		;679c   ; +0x11 fin de la animacion
	ld (ix+009h),002h		;67a0   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+00eh),001h		;67a4   ; +0x0E cuenta de la animacion
	ld (ix+00fh),007h		;67a8   ; +0x0F cuadros por paso de animacion
	ld (ix+01ch),001h		;67ac
	ld (ix+029h),002h		;67b0   ; +0x29 forma de choque
	set 7,(ix+007h)		;67b4   ; +0x07 estado (bit 7: ya preparado)
	ret			;67b8

; ----------------------------------------------------------------------
; DATOS anim_67B9: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:678A
;   0x67b9..0x67c9  (16 bytes)
DATA_anim_67B9:
	defb 080h,000h	; 67b9
	defb 088h,000h	; 67bb
	defb 0a0h,000h	; 67bd
	defb 0a8h,000h	; 67bf
	defb 090h,000h	; 67c1
	defb 0b0h,000h	; 67c3
	defb 098h,000h	; 67c5
	defb 0b8h,000h	; 67c7

; ======================================================================
; CODIGO 0x67c9..0x685c  (147 bytes)
; ======================================================================


L_67C9:
	bit 7,(ix+007h)		;67c9   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_681A		;67cd
	call salidas		;67cf   ; salidas: si IX esta en una casilla entera
	jr c,L_67F8		;67d2
	ld a,(0d001h)		;67d4   ; 0xD001 Y de Kelesis
	sub (ix+001h)		;67d7   ; +0x01 Y
	add a,008h		;67da
	cp 010h		;67dc
	jr c,L_67E8		;67de
	ld (ix+009h),001h		;67e0   ; +0x09 pasos de aceleracion por cuadro
	ld a,008h		;67e4
	jr L_67EE		;67e6
L_67E8:
	ld (ix+009h),002h		;67e8   ; +0x09 pasos de aceleracion por cuadro
	ld a,004h		;67ec
L_67EE:
	ld (ix+00eh),001h		;67ee   ; +0x0E cuenta de la animacion
	ld (ix+00fh),a		;67f2   ; +0x0F cuadros por paso de animacion
	call rodea		;67f5   ; rodea: elige el lado libre
L_67F8:
	ld a,(ix+01bh)		;67f8
	bit 0,a		;67fb
	jp nz,enemigo_herido		;67fd   ; enemigo_herido: si +0x22 cuenta
	bit 1,a		;6800
	jr nz,L_680F		;6802
	ld (ix+012h),060h		;6804   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),068h		;6808   ; +0x13 tabla de animacion (alta)
	jp enemigo_herido		;680c   ; enemigo_herido: si +0x22 cuenta
L_680F:
	ld (ix+012h),05ch		;680f   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),068h		;6813   ; +0x13 tabla de animacion (alta)
	jp enemigo_herido		;6817   ; enemigo_herido: si +0x22 cuenta
L_681A:
	ld bc,00108h		;681a
	ld de,00306h		;681d
L_6820:
	call pon_vida		;6820   ; pon_vida: +0x20 = B
	ld (ix+000h),012h		;6823   ; +0x00 tipo
	ld (ix+003h),080h		;6827   ; +0x03 patron del sprite
	ld (ix+012h),05ch		;682b   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),068h		;682f   ; +0x13 tabla de animacion (alta)
	xor a			;6833
	ld (ix+010h),a		;6834   ; +0x10 paso de la animacion
	ld (ix+00ah),a		;6837   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;683a   ; +0x0C velocidad X (alta)
	ld (ix+011h),004h		;683d   ; +0x11 fin de la animacion
	ld (ix+009h),001h		;6841   ; +0x09 pasos de aceleracion por cuadro
	ld a,008h		;6845
	ld (ix+00eh),008h		;6847   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;684b   ; +0x0F cuadros por paso de animacion
	ld (ix+01ch),001h		;684f
	ld (ix+029h),00bh		;6853   ; +0x29 forma de choque
	set 7,(ix+007h)		;6857   ; +0x07 estado (bit 7: ya preparado)
	ret			;685b

; ----------------------------------------------------------------------
; DATOS anim_685C: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:6804, b7:680F, b7:682B
;   0x685c..0x6864  (8 bytes)
DATA_anim_685C:
	defb 080h,000h	; 685c
	defb 088h,000h	; 685e
	defb 0a0h,000h	; 6860
	defb 0a8h,000h	; 6862

; ======================================================================
; CODIGO 0x6864..0x692f  (203 bytes)
; ======================================================================


L_6864:
	bit 7,(ix+007h)		;6864   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_68DF		;6868
	ld a,(ix+01eh)		;686a
	or a			;686d
	jr z,L_688D		;686e
	dec (ix+01eh)		;6870
	jr z,L_6887		;6873
	ld a,(ix+01eh)		;6875
	cp 050h		;6878
	jp nz,enemigo_herido		;687a   ; enemigo_herido: si +0x22 cuenta
	ld c,(ix+01bh)		;687d
	ld a,01ah		;6880
	call hijo_c		;6882   ; hijo_c: como hijo, con +0x1A = C
	jr L_688D		;6885
L_6887:
	ld (ix+008h),01fh		;6887   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jr L_689D		;688b
L_688D:
	dec (ix+01dh)		;688d
	jr nz,L_689D		;6890
	ld (ix+01eh),060h		;6892
	ld (ix+008h),000h		;6896   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jp enemigo_herido		;689a   ; enemigo_herido: si +0x22 cuenta
L_689D:
	dec (ix+01ch)		;689d
	jr nz,L_68B9		;68a0
	ld (ix+01ch),080h		;68a2
	call azar		;68a6   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,h			;68a9
	and 03fh		;68aa
	add a,050h		;68ac
	ld (ix+014h),a		;68ae   ; +0x14 destino Y
	ld a,l			;68b1
	and 03fh		;68b2
	add a,040h		;68b4
	ld (ix+015h),a		;68b6   ; +0x15 destino X
L_68B9:
	ld a,(0d001h)		;68b9   ; 0xD001 Y de Kelesis
	cp (ix+001h)		;68bc   ; +0x01 Y
	jr c,L_68D0		;68bf
	ld (ix+012h),02fh		;68c1   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),069h		;68c5   ; +0x13 tabla de animacion (alta)
	ld (ix+01bh),001h		;68c9
	jp enemigo_herido		;68cd   ; enemigo_herido: si +0x22 cuenta
L_68D0:
	ld (ix+012h),033h		;68d0   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),069h		;68d4   ; +0x13 tabla de animacion (alta)
	ld (ix+01bh),003h		;68d8
	jp enemigo_herido		;68dc   ; enemigo_herido: si +0x22 cuenta
L_68DF:
	ld bc,00209h		;68df
	ld de,00507h		;68e2
L_68E5:
	call pon_vida		;68e5   ; pon_vida: +0x20 = B
	ld (ix+000h),013h		;68e8   ; +0x00 tipo
	ld (ix+003h),080h		;68ec   ; +0x03 patron del sprite
	ld (ix+012h),02fh		;68f0   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),069h		;68f4   ; +0x13 tabla de animacion (alta)
	xor a			;68f8
	ld (ix+010h),a		;68f9   ; +0x10 paso de la animacion
	ld (ix+00ah),a		;68fc   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;68ff   ; +0x0C velocidad X (alta)
	ld (ix+011h),004h		;6902   ; +0x11 fin de la animacion
	ld (ix+009h),001h		;6906   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+00eh),001h		;690a   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;690e   ; +0x0F cuadros por paso de animacion
	ld a,008h		;6912
	ld (ix+016h),a		;6914   ; +0x16 aceleracion Y
	ld (ix+017h),a		;6917   ; +0x17 aceleracion X
	ld (ix+01ch),001h		;691a
	ld (ix+01dh),0c0h		;691e
	ld (ix+029h),00bh		;6922   ; +0x29 forma de choque
	set 7,(ix+007h)		;6926   ; +0x07 estado (bit 7: ya preparado)
	ld (ix+008h),01fh		;692a   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ret			;692e

; ----------------------------------------------------------------------
; DATOS anim_692F: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:68C1, b7:68F0, b7:68D0
;   0x692f..0x6937  (8 bytes)
DATA_anim_692F:
	defb 080h,000h	; 692f
	defb 088h,000h	; 6931
	defb 090h,000h	; 6933
	defb 098h,000h	; 6935

; ======================================================================
; CODIGO 0x6937..0x6a75  (318 bytes)
; ======================================================================


L_6937:
	ld bc,00205h		;6937
	ld de,00404h		;693a
	jp L_605D		;693d
L_6940:
	ld bc,0030ah		;6940
	ld de,0080ch		;6943
	jp L_605D		;6946
L_6949:
	ld bc,00714h		;6949
	ld de,00c0eh		;694c
	jp L_605D		;694f
L_6952:
	ld bc,0060ch		;6952
	ld de,00906h		;6955
	jp L_61ED		;6958
L_695B:
	ld bc,0030ah		;695b
	ld de,00a08h		;695e
	jp L_66CE		;6961
L_6964:
	ld bc,00206h		;6964
	ld de,00808h		;6967
	jp L_612D		;696a
L_696D:
	ld bc,0070fh		;696d
	ld de,0100fh		;6970
	jp L_612D		;6973
L_6976:
	ld bc,00f14h		;6976
	ld de,0120fh		;6979
	jp L_634B		;697c
L_697F:
	ld bc,0061eh		;697f
	ld de,0140dh		;6982
	jp L_68E5		;6985
L_6988:
	ld bc,0030ah		;6988
	ld de,00704h		;698b
	jp L_6235		;698e
L_6991:
	ld bc,00714h		;6991
	ld de,00b01h		;6994
	jp L_6235		;6997
L_699A:
	ld bc,00614h		;699a
	ld de,00d07h		;699d
	jp L_6621		;69a0
L_69A3:
	ld bc,00919h		;69a3
	ld de,0110bh		;69a6
	jp L_6621		;69a9
L_69AC:
	ld bc,00919h		;69ac
	ld de,01606h		;69af
	jp L_6494		;69b2
L_69B5:
	ld bc,0080dh		;69b5
	ld de,00e0ah		;69b8
	jp L_62D1		;69bb
L_69BE:
	ld bc,00c14h		;69be
	ld de,01806h		;69c1
	jp L_62D1		;69c4
L_69C7:
	ld bc,0070ah		;69c7
	ld de,00e08h		;69ca
	jp L_656E		;69cd
L_69D0:
	ld bc,00f0ah		;69d0
	ld de,0180bh		;69d3
	jp L_656E		;69d6
L_69D9:
	ld bc,02222h		;69d9
	ld de,01e08h		;69dc
	jp L_63EE		;69df
L_69E2:
	ld bc,04b3ch		;69e2
	ld de,0280fh		;69e5
	jp L_63EE		;69e8
L_69EB:
	ld bc,00614h		;69eb
	ld de,00f04h		;69ee
	jp L_6820		;69f1
L_69F4:
	ld bc,00d26h		;69f4
	ld de,0140eh		;69f7
	jp L_6820		;69fa
L_69FD:
	bit 7,(ix+007h)		;69fd   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_6A22		;6a01
	ld a,(0d002h)		;6a03   ; 0xD002 X de Kelesis
	ld (ix+015h),a		;6a06   ; +0x15 destino X
	ld a,(0d001h)		;6a09   ; 0xD001 Y de Kelesis
	ld (ix+014h),a		;6a0c   ; +0x14 destino Y
	cp (ix+001h)		;6a0f   ; +0x01 Y
	jr c,L_6A1B		;6a12
	ld (ix+016h),008h		;6a14   ; +0x16 aceleracion Y
	jp enemigo_herido		;6a18   ; enemigo_herido: si +0x22 cuenta
L_6A1B:
	ld (ix+016h),018h		;6a1b   ; +0x16 aceleracion Y
	jp enemigo_herido		;6a1f   ; enemigo_herido: si +0x22 cuenta
L_6A22:
	call azar		;6a22   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,h			;6a25
	and 07fh		;6a26
	add a,020h		;6a28
	ld (ix+002h),a		;6a2a   ; +0x02 X
	ld a,001h		;6a2d
	ld (ix+001h),a		;6a2f   ; +0x01 Y
	ld (ix+00ah),a		;6a32   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;6a35   ; +0x0C velocidad X (alta)
	ld (ix+017h),010h		;6a38   ; +0x17 aceleracion X
	ld (ix+012h),075h		;6a3c   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),06ah		;6a40   ; +0x13 tabla de animacion (alta)
	ld (ix+010h),000h		;6a44   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;6a48   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;6a4c   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;6a50   ; +0x0F cuadros por paso de animacion
	ld (ix+008h),01fh		;6a54   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+009h),001h		;6a58   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+019h),002h		;6a5c   ; +0x19 sprites que gasta
	ld (ix+029h),002h		;6a60   ; +0x29 forma de choque
	ld (ix+020h),002h		;6a64   ; +0x20 vida
	ld (ix+021h),008h		;6a68   ; +0x21 dano que hace
	ld (ix+023h),002h		;6a6c   ; +0x23 dinero que deja
	set 7,(ix+007h)		;6a70   ; +0x07 estado (bit 7: ya preparado)
	ret			;6a74

; ----------------------------------------------------------------------
; DATOS anim_6A75: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:6A3C
;   0x6a75..0x6a79  (4 bytes)
DATA_anim_6A75:
	defb 080h,005h	; 6a75
	defb 088h,005h	; 6a77

; ======================================================================
; CODIGO 0x6a79..0x6add  (100 bytes)
; ======================================================================


L_6A79:
	bit 7,(ix+007h)		;6a79   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_6A82		;6a7d
	jp enemigo_herido		;6a7f   ; enemigo_herido: si +0x22 cuenta
L_6A82:
	call azar		;6a82   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,h			;6a85
	and 07fh		;6a86
	add a,020h		;6a88
	ld (ix+002h),a		;6a8a   ; +0x02 X
	ld a,l			;6a8d
	and 040h		;6a8e
	add a,040h		;6a90
	ld (ix+015h),a		;6a92   ; +0x15 destino X
	xor a			;6a95
	ld (ix+00ch),a		;6a96   ; +0x0C velocidad X (alta)
	ld (ix+001h),a		;6a99   ; +0x01 Y
	inc a			;6a9c
	ld (ix+00ah),a		;6a9d   ; +0x0A velocidad Y (alta)
	ld (ix+017h),01ch		;6aa0   ; +0x17 aceleracion X
	ld (ix+012h),0ddh		;6aa4   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),06ah		;6aa8   ; +0x13 tabla de animacion (alta)
	ld (ix+010h),000h		;6aac   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;6ab0   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;6ab4   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;6ab8   ; +0x0F cuadros por paso de animacion
	ld (ix+008h),017h		;6abc   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+009h),001h		;6ac0   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+019h),002h		;6ac4   ; +0x19 sprites que gasta
	ld (ix+029h),002h		;6ac8   ; +0x29 forma de choque
	ld (ix+020h),001h		;6acc   ; +0x20 vida
	ld (ix+021h),006h		;6ad0   ; +0x21 dano que hace
	ld (ix+023h),002h		;6ad4   ; +0x23 dinero que deja
	set 7,(ix+007h)		;6ad8   ; +0x07 estado (bit 7: ya preparado)
	ret			;6adc

; ----------------------------------------------------------------------
; DATOS anim_6ADD: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:6AA4
;   0x6add..0x6ae1  (4 bytes)
DATA_anim_6ADD:
	defb 090h,007h	; 6add
	defb 098h,007h	; 6adf

; ======================================================================
; CODIGO 0x6ae1..0x6b77  (150 bytes)
; ======================================================================


L_6AE1:
	bit 7,(ix+007h)		;6ae1   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_6B11		;6ae5
	dec (ix+01eh)		;6ae7
	jr nz,L_6B07		;6aea
	ld (ix+01eh),004h		;6aec
	ld a,(ix+01fh)		;6af0
	cp 004h		;6af3
	jr nz,L_6AFB		;6af5
	ld a,00ch		;6af7
	jr L_6B00		;6af9
L_6AFB:
	add a,(ix+01dh)		;6afb
	and 00fh		;6afe
L_6B00:
	ld (ix+01fh),a		;6b00
	ld e,a			;6b03
	call velocidad		;6b04   ; velocidad: E = direccion
L_6B07:
	ld a,(ix+001h)		;6b07   ; +0x01 Y
	inc a			;6b0a
	ld (ix+001h),a		;6b0b   ; +0x01 Y
	jp enemigo_herido		;6b0e   ; enemigo_herido: si +0x22 cuenta
L_6B11:
	call azar		;6b11   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,h			;6b14
	and 040h		;6b15
	ld (ix+002h),a		;6b17   ; +0x02 X
	ld a,l			;6b1a
	and 002h		;6b1b
	dec a			;6b1d
	ld (ix+01dh),a		;6b1e
	ld (ix+01eh),002h		;6b21
	inc a			;6b25
	jr z,L_6B2E		;6b26
	ld (ix+01fh),000h		;6b28
	jr L_6B3A		;6b2c
L_6B2E:
	ld (ix+01fh),008h		;6b2e
	ld a,(ix+002h)		;6b32   ; +0x02 X
	add a,080h		;6b35
	ld (ix+002h),a		;6b37   ; +0x02 X
L_6B3A:
	xor a			;6b3a
	ld (ix+001h),a		;6b3b   ; +0x01 Y
	ld (ix+012h),077h		;6b3e   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),06bh		;6b42   ; +0x13 tabla de animacion (alta)
	ld (ix+010h),000h		;6b46   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;6b4a   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;6b4e   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;6b52   ; +0x0F cuadros por paso de animacion
	ld (ix+008h),007h		;6b56   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+009h),002h		;6b5a   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+019h),002h		;6b5e   ; +0x19 sprites que gasta
	ld (ix+029h),001h		;6b62   ; +0x29 forma de choque
	ld (ix+020h),00ch		;6b66   ; +0x20 vida
	ld (ix+021h),008h		;6b6a   ; +0x21 dano que hace
	ld (ix+023h),002h		;6b6e   ; +0x23 dinero que deja
	set 7,(ix+007h)		;6b72   ; +0x07 estado (bit 7: ya preparado)
	ret			;6b76

; ----------------------------------------------------------------------
; DATOS anim_6B77: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:6B3E
;   0x6b77..0x6b7b  (4 bytes)
DATA_anim_6B77:
	defb 0a0h,006h	; 6b77
	defb 0a8h,006h	; 6b79

; ======================================================================
; CODIGO 0x6b7b..0x6bed  (114 bytes)
; ======================================================================


L_6B7B:
	bit 7,(ix+007h)		;6b7b   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_6B9E		;6b7f
	ld a,(0d002h)		;6b81   ; 0xD002 X de Kelesis
	cp (ix+002h)		;6b84   ; +0x02 X
	jr c,L_6B93		;6b87
	ld (ix+00ch),000h		;6b89   ; +0x0C velocidad X (alta)
	ld (ix+00dh),040h		;6b8d   ; +0x0D velocidad X (baja)
	jr L_6B9B		;6b91
L_6B93:
	ld (ix+00ch),0ffh		;6b93   ; +0x0C velocidad X (alta)
	ld (ix+00dh),0c0h		;6b97   ; +0x0D velocidad X (baja)
L_6B9B:
	jp enemigo_herido		;6b9b   ; enemigo_herido: si +0x22 cuenta
L_6B9E:
	call azar		;6b9e   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,h			;6ba1
	and 07fh		;6ba2
	add a,020h		;6ba4
	ld (ix+002h),a		;6ba6   ; +0x02 X
	xor a			;6ba9
	ld (ix+001h),a		;6baa   ; +0x01 Y
	ld (ix+012h),0edh		;6bad   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),06bh		;6bb1   ; +0x13 tabla de animacion (alta)
	ld (ix+00bh),a		;6bb5   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),001h		;6bb8   ; +0x0A velocidad Y (alta)
	ld (ix+010h),000h		;6bbc   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;6bc0   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;6bc4   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;6bc8   ; +0x0F cuadros por paso de animacion
	ld (ix+008h),007h		;6bcc   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+009h),001h		;6bd0   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+019h),002h		;6bd4   ; +0x19 sprites que gasta
	ld (ix+029h),000h		;6bd8   ; +0x29 forma de choque
	ld (ix+020h),003h		;6bdc   ; +0x20 vida
	ld (ix+021h),009h		;6be0   ; +0x21 dano que hace
	ld (ix+023h),002h		;6be4   ; +0x23 dinero que deja
	set 7,(ix+007h)		;6be8   ; +0x07 estado (bit 7: ya preparado)
	ret			;6bec

; ----------------------------------------------------------------------
; DATOS anim_6BED: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:6BAD
;   0x6bed..0x6bf1  (4 bytes)
DATA_anim_6BED:
	defb 0b0h,009h	; 6bed
	defb 0b8h,009h	; 6bef

; ======================================================================
; CODIGO 0x6bf1..0x6d40  (335 bytes)
; ======================================================================


L_6BF1:
	bit 7,(ix+007h)		;6bf1   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_6CA9		;6bf5
	ld a,(ix+01bh)		;6bf8
	or a			;6bfb
	jr nz,L_6C0C		;6bfc
	bit 7,(ix+00ah)		;6bfe   ; +0x0A velocidad Y (alta)
	jr z,L_6C0C		;6c02
	ld (ix+014h),030h		;6c04   ; +0x14 destino Y
	ld (ix+01bh),001h		;6c08
L_6C0C:
	dec (ix+01fh)		;6c0c
	jr nz,L_6C1A		;6c0f
	ld (ix+01fh),040h		;6c11
	ld a,032h		;6c15
	call hijo		;6c17   ; hijo: A = tipo
L_6C1A:
	ld a,(ix+022h)		;6c1a   ; +0x22 cuadros aturdido
	or a			;6c1d
	jr z,L_6C25		;6c1e
	dec (ix+022h)		;6c20   ; +0x22 cuadros aturdido
	jr L_6C31		;6c23
L_6C25:
	call mueve		;6c25   ; mueve: segun los bits de +8
	call L_6C31		;6c28
	call golpeado		;6c2b   ; golpeado: si la espada le da, resta vida
	jp L_6C54		;6c2e
L_6C31:
	ld hl,(0e009h)		;6c31   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld e,(ix+002h)		;6c34   ; +0x02 X
	ld b,(ix+003h)		;6c37   ; +0x03 patron del sprite
	ld d,(ix+001h)		;6c3a   ; +0x01 Y
	ld c,005h		;6c3d
	ld a,d			;6c3f
	cp 0e0h		;6c40
	call c,L_6D0E		;6c42
	ld a,b			;6c45
	add a,010h		;6c46
	ld b,a			;6c48
	ld a,d			;6c49
	add a,010h		;6c4a
	ld d,a			;6c4c
	call L_6D0E		;6c4d
	ld (0e009h),hl		;6c50   ; 0xE009 lista de sprites que se llena (b7:5384)
	ret			;6c53
L_6C54:
	call uno_menos		;6c54   ; uno_menos: 0xE047 - 1
	ld (ix+007h),000h		;6c57   ; +0x07 estado (bit 7: ya preparado)
	ld (ix+000h),000h		;6c5b   ; +0x00 tipo
	call L_6C85		;6c5f
	ld a,(ix+001h)		;6c62   ; +0x01 Y
	add a,010h		;6c65
	ld (ix+001h),a		;6c67   ; +0x01 Y
	call L_6C85		;6c6a
	ld a,(ix+002h)		;6c6d   ; +0x02 X
	add a,010h		;6c70
	ld (ix+002h),a		;6c72   ; +0x02 X
	call L_6C85		;6c75
	ld a,(ix+001h)		;6c78   ; +0x01 Y
	add a,0f0h		;6c7b
	ld (ix+001h),a		;6c7d   ; +0x01 Y
	ld a,037h		;6c80
	call sonido		;6c82   ; sonido 0x37
L_6C85:
	ld b,002h		;6c85
L_6C87:
	push bc			;6c87
	call objeto_libre		;6c88   ; objeto_libre: HL = el primer objeto libre
	push hl			;6c8b   ; IY = HL
	pop iy		;6c8c
	ld (iy+000h),04ah		;6c8e   ; IY +0x00 tipo
	ld a,r		;6c92
	and 00fh		;6c94
	ld (iy+01bh),a		;6c96
	ld a,(ix+001h)		;6c99   ; +0x01 Y
	ld (iy+001h),a		;6c9c   ; IY +0x01 Y
	ld a,(ix+002h)		;6c9f   ; +0x02 X
	ld (iy+002h),a		;6ca2   ; IY +0x02 X
	pop bc			;6ca5
	djnz L_6C87		;6ca6
	ret			;6ca8
L_6CA9:
	ld (ix+001h),0f0h		;6ca9   ; +0x01 Y
	call azar		;6cad   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,l			;6cb0
	and 080h		;6cb1
	add a,010h		;6cb3
	ld (ix+002h),a		;6cb5   ; +0x02 X
	ld (ix+01bh),000h		;6cb8
	ld (ix+01fh),000h		;6cbc
	ld (ix+008h),03fh		;6cc0   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+010h),000h		;6cc4   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;6cc8   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;6ccc   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;6cd0   ; +0x0F cuadros por paso de animacion
	ld (ix+012h),040h		;6cd4   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),06dh		;6cd8   ; +0x13 tabla de animacion (alta)
	ld (ix+00ch),000h		;6cdc   ; +0x0C velocidad X (alta)
	ld (ix+00ah),002h		;6ce0   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),001h		;6ce4   ; +0x0C velocidad X (alta)
	ld (ix+016h),008h		;6ce8   ; +0x16 aceleracion Y
	ld (ix+017h),018h		;6cec   ; +0x17 aceleracion X
	ld (ix+014h),010h		;6cf0   ; +0x14 destino Y
	ld (ix+015h),050h		;6cf4   ; +0x15 destino X
	ld (ix+009h),001h		;6cf8   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+029h),004h		;6cfc   ; +0x29 forma de choque
	ld bc,00a0ch		;6d00
	ld de,01e00h		;6d03
	call pon_vida		;6d06   ; pon_vida: +0x20 = B
	set 7,(ix+007h)		;6d09   ; +0x07 estado (bit 7: ya preparado)
	ret			;6d0d
L_6D0E:
	ld (hl),d			;6d0e   ; 4 sprites en cuadro de 2x2: Y, X, patron, color (1)...
	inc hl			;6d0f
	ld (hl),e			;6d10
	inc hl			;6d11
	ld (hl),b			;6d12   ; al sprite: la X
	inc hl			;6d13
	ld (hl),c			;6d14   ; al sprite: la Y
	inc hl			;6d15
	ld (hl),d			;6d16   ; ...el de la derecha: patron + 4
	inc hl			;6d17
	ld (hl),e			;6d18
	inc hl			;6d19
	ld a,b			;6d1a
	add a,004h		;6d1b
	ld (hl),a			;6d1d   ; al sprite
	inc hl			;6d1e
	ld (hl),001h		;6d1f   ; al sprite: el color
	inc hl			;6d21
	ld (hl),d			;6d22   ; ...el de abajo (Y + 16): patron + 8
	inc hl			;6d23
	ld a,e			;6d24
	add a,010h		;6d25
	ld (hl),a			;6d27   ; al sprite
	inc hl			;6d28
	ld a,b			;6d29
	add a,008h		;6d2a
	ld (hl),a			;6d2c   ; al sprite
	inc hl			;6d2d
	ld (hl),c			;6d2e   ; al sprite: la Y
	inc hl			;6d2f
	ld (hl),d			;6d30   ; ...el de abajo a la derecha: patron + 12
	inc hl			;6d31
	ld a,e			;6d32
	add a,010h		;6d33
	ld (hl),a			;6d35   ; al sprite
	inc hl			;6d36
	ld a,b			;6d37
	add a,00ch		;6d38
	ld (hl),a			;6d3a   ; al sprite
	inc hl			;6d3b
	ld (hl),001h		;6d3c   ; al sprite: el color
	inc hl			;6d3e
	ret			;6d3f   ; HL apunta detras

; ----------------------------------------------------------------------
; DATOS anim_6D40: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:6CD4
;   0x6d40..0x6d44  (4 bytes)
DATA_anim_6D40:
	defb 0c0h,005h	; 6d40
	defb 0e0h,005h	; 6d42

; ======================================================================
; CODIGO 0x6d44..0x6d81  (61 bytes)
; ======================================================================


L_6D44:
	bit 7,(ix+007h)		;6d44   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_6E59		;6d48
	ld a,(ix+01bh)		;6d4b
	or a			;6d4e
	jr nz,L_6D5F		;6d4f
	bit 7,(ix+00ah)		;6d51   ; +0x0A velocidad Y (alta)
	jr z,L_6D5F		;6d55
	ld (ix+01bh),001h		;6d57
	ld (ix+014h),040h		;6d5b   ; +0x14 destino Y
L_6D5F:
	ld a,(ix+01ch)		;6d5f   ; +0x1C cuenta atras...
	or a			;6d62
	jr z,$+44		;6d63
	dec a			;6d65
	ld (ix+01ch),a		;6d66
	and 007h		;6d69   ; ...cada 8 cuadros...
	jr nz,$+36		;6d6b
	ld a,(ix+01dh)		;6d6d   ; ...hasta 7 pasos (+0x1D)...
	cp 007h		;6d70
	jr nc,$+29		;6d72
	inc (ix+01dh)		;6d74
	ld hl,06d8fh		;6d77   ; ...el paso (+0x1D) por la tabla b7:6D81, y vuelve a b7:6D8F
	push hl			;6d7a
	ld hl,06d81h		;6d7b
	jp despacha		;6d7e   ; despacha: salta a la palabra A de la tabla HL

; ----------------------------------------------------------------------
; DATOS pasos_6D81: la tabla de saltos de b7:6D7E: 7 pasos (b7:6E1B, 6E26 x5,
;   6E36)
;   0x6d81..0x6d8f  (14 bytes)
DATA_pasos_6D81:
	defw 06e1bh,06e26h,06e26h,06e26h	; 6d81  -> L_6E1B L_6E26 L_6E26 L_6E26
	defw 06e26h,06e26h,06e36h	; 6d89  -> L_6E26 L_6E26 L_6E36

; ======================================================================
; CODIGO 0x6d8f..0x6efa  (363 bytes)
; ======================================================================


L_6D8F:
	dec (ix+01fh)		;6d8f
	jr nz,L_6D9D		;6d92
	ld (ix+01fh),040h		;6d94
	ld a,033h		;6d98
	call hijo		;6d9a   ; hijo: A = tipo
L_6D9D:
	ld a,(ix+01fh)		;6d9d
	and 01fh		;6da0
	jr nz,L_6DA9		;6da2
	ld a,063h		;6da4
	call hijo		;6da6   ; hijo: A = tipo
L_6DA9:
	ld a,(ix+01fh)		;6da9
	cp 038h		;6dac
	jr nz,L_6DB6		;6dae
	ld (ix+003h),044h		;6db0   ; +0x03 patron del sprite
	jr L_6DBE		;6db4
L_6DB6:
	cp 018h		;6db6
	jr nz,L_6DBE		;6db8
	ld (ix+003h),048h		;6dba   ; +0x03 patron del sprite
L_6DBE:
	ld a,(ix+022h)		;6dbe   ; +0x22 cuadros aturdido
	or a			;6dc1
	jr z,L_6DC8		;6dc2
	dec (ix+022h)		;6dc4   ; +0x22 cuadros aturdido
	ret			;6dc7
L_6DC8:
	call mueve		;6dc8   ; mueve: segun los bits de +8
	call L_6DD4		;6dcb
	call golpeado		;6dce   ; golpeado: si la espada le da, resta vida
	jp L_6E41		;6dd1
L_6DD4:
	ld hl,0edfdh		;6dd4
	ld de,0edffh		;6dd7
	ld bc,000feh		;6dda
	lddr		;6ddd
	ex de,hl			;6ddf
	ld a,(ix+002h)		;6de0   ; +0x02 X
	ld (hl),a			;6de3
	dec hl			;6de4
	ld a,(ix+001h)		;6de5   ; +0x01 Y
	ld (hl),a			;6de8
	call sprite		;6de9   ; sprite: un sprite del objeto
	ret			;6dec
L_6DED:
	ld (iy+008h),004h		;6ded   ; IY +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (iy+012h),l		;6df1   ; IY +0x12 tabla de animacion (baja)
	ld (iy+013h),h		;6df4   ; IY +0x13 tabla de animacion (alta)
	ld (iy+010h),000h		;6df7   ; IY +0x10 paso de la animacion
	ld (iy+011h),004h		;6dfb   ; IY +0x11 fin de la animacion
	ld (iy+00eh),001h		;6dff   ; IY +0x0E cuenta de la animacion
	ld (iy+00fh),b		;6e03   ; IY +0x0F cuadros por paso de animacion
	ret			;6e06
L_6E07:
	call objeto_libre		;6e07   ; objeto_libre: HL = el primer objeto libre
	push hl			;6e0a   ; IY = HL
	pop iy		;6e0b
	ld (iy+000h),030h		;6e0d   ; IY +0x00 tipo
	ld a,(ix+01dh)		;6e11
	add a,a			;6e14   ; * 4
	add a,a			;6e15
	add a,a			;6e16
	ld (iy+01bh),a		;6e17
	ret			;6e1a
L_6E1B:
	call L_6E07		;6e1b
	ld hl,06efah		;6e1e
	ld b,006h		;6e21
	jp L_6DED		;6e23
L_6E26:
	call L_6E07		;6e26
	ld (iy+003h),054h		;6e29   ; IY +0x03 patron del sprite
	ld (iy+004h),006h		;6e2d   ; IY +0x04 color del sprite
	ld (iy+008h),000h		;6e31   ; IY +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ret			;6e35
L_6E36:
	call L_6E07		;6e36
	ld hl,06efeh		;6e39
	ld b,00bh		;6e3c
	jp L_6DED		;6e3e
L_6E41:
	xor a			;6e41
	ld (ix+007h),a		;6e42   ; +0x07 estado (bit 7: ya preparado)
	ld (ix+000h),04ah		;6e45   ; +0x00 tipo
	dec a			;6e49
	ld (0ed00h),a		;6e4a
	ld a,r		;6e4d
	and 00fh		;6e4f
	ld (ix+01bh),a		;6e51
	ld a,037h		;6e54
	jp sonido		;6e56   ; sonido 0x37
L_6E59:
	ld (ix+001h),000h		;6e59   ; +0x01 Y
	call azar		;6e5d   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,l			;6e60
	and 080h		;6e61
	add a,010h		;6e63
	ld (ix+002h),a		;6e65   ; +0x02 X
	ld (ix+00ah),002h		;6e68   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),000h		;6e6c   ; +0x0C velocidad X (alta)
	ld (ix+014h),020h		;6e70   ; +0x14 destino Y
	ld (ix+015h),060h		;6e74   ; +0x15 destino X
	ld (ix+016h),024h		;6e78   ; +0x16 aceleracion Y
	ld (ix+017h),018h		;6e7c   ; +0x17 aceleracion X
	ld (ix+019h),001h		;6e80   ; +0x19 sprites que gasta
	ld (ix+01bh),000h		;6e84
	ld (ix+01ch),040h		;6e88
	ld (ix+01dh),000h		;6e8c
	ld (ix+01fh),000h		;6e90
	ld (ix+008h),01bh		;6e94   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),044h		;6e98   ; +0x03 patron del sprite
	ld (ix+009h),001h		;6e9c   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+029h),002h		;6ea0   ; +0x29 forma de choque
	ld bc,01414h		;6ea4
	ld de,01406h		;6ea7
	call pon_vida		;6eaa   ; pon_vida: +0x20 = B
	set 7,(ix+007h)		;6ead   ; +0x07 estado (bit 7: ya preparado)
	ret			;6eb1
L_6EB2:
	bit 7,(ix+007h)		;6eb2   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_6EE9		;6eb6
	ld e,(ix+01bh)		;6eb8
	ld d,000h		;6ebb
	ld hl,0ed00h		;6ebd
	ld a,(hl)			;6ec0
	cp 0ffh		;6ec1
	jr z,L_6ED9		;6ec3
	add hl,de			;6ec5
	ld a,(hl)			;6ec6
	ld (ix+001h),a		;6ec7   ; +0x01 Y
	inc hl			;6eca
	ld a,(hl)			;6ecb
	ld (ix+002h),a		;6ecc   ; +0x02 X
	call mueve		;6ecf   ; mueve: segun los bits de +8
	call sprite		;6ed2   ; sprite: un sprite del objeto
	call choca_jugador		;6ed5   ; choca_jugador: choque con Kelesis
	ret			;6ed8
L_6ED9:
	xor a			;6ed9
	ld (ix+007h),a		;6eda   ; +0x07 estado (bit 7: ya preparado)
	ld (ix+000h),04ah		;6edd   ; +0x00 tipo
	ld a,r		;6ee1
	and 00fh		;6ee3
	ld (ix+01bh),a		;6ee5
	ret			;6ee8
L_6EE9:
	ld (ix+029h),003h		;6ee9   ; +0x29 forma de choque
	ld (ix+021h),014h		;6eed   ; +0x21 dano que hace
	ld (ix+019h),000h		;6ef1   ; +0x19 sprites que gasta
	set 7,(ix+007h)		;6ef5   ; +0x07 estado (bit 7: ya preparado)
	ret			;6ef9

; ----------------------------------------------------------------------
; DATOS datos_6EFA: dos parejas que leen b7:6E1E y b7:6E39
;   0x6efa..0x6f02  (8 bytes)
DATA_datos_6EFA:
	defb 04ch,008h,050h,008h,058h,006h,058h,006h	; 6efa  L.P.X.X.

; ======================================================================
; CODIGO 0x6f02..0x7041  (319 bytes)
; ======================================================================


L_6F02:
	bit 7,(ix+007h)		;6f02   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_6FAA		;6f06
	ld a,(ix+01bh)		;6f09
	or a			;6f0c
	jr nz,L_6F1D		;6f0d
	bit 7,(ix+00ah)		;6f0f   ; +0x0A velocidad Y (alta)
	jr z,L_6F1D		;6f13
	ld (ix+014h),030h		;6f15   ; +0x14 destino Y
	ld (ix+01bh),001h		;6f19
L_6F1D:
	dec (ix+01fh)		;6f1d
	jr nz,L_6F2B		;6f20
	ld (ix+01fh),020h		;6f22
	ld a,034h		;6f26
	call hijo		;6f28   ; hijo: A = tipo
L_6F2B:
	ld a,(ix+022h)		;6f2b   ; +0x22 cuadros aturdido
	or a			;6f2e
	jr z,L_6F36		;6f2f
	dec (ix+022h)		;6f31   ; +0x22 cuadros aturdido
	jr L_6F42		;6f34
L_6F36:
	call mueve		;6f36   ; mueve: segun los bits de +8
	call L_6F42		;6f39
	call golpeado		;6f3c   ; golpeado: si la espada le da, resta vida
	jp L_6F69		;6f3f
L_6F42:
	ld a,005h		;6f42
	ex af,af'			;6f44
	ld hl,(0e009h)		;6f45   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld e,(ix+002h)		;6f48   ; +0x02 X
	ld d,(ix+003h)		;6f4b   ; +0x03 patron del sprite
	ld c,(ix+001h)		;6f4e   ; +0x01 Y
	ld b,004h		;6f51
L_6F53:
	ld a,c			;6f53   ; en pantalla (X < 0xC0)?
	cp 0c0h		;6f54
	push de			;6f56
	call c,L_7026		;6f57   ; un sprite (b7:7026)
	pop de			;6f5a
	ld a,d			;6f5b   ; Y + 16
	add a,010h		;6f5c
	ld d,a			;6f5e
	ld a,c			;6f5f   ; X + 16
	add a,010h		;6f60
	ld c,a			;6f62
	djnz L_6F53		;6f63   ; los B
	ld (0e009h),hl		;6f65   ; 0xE009 lista de sprites que se llena (b7:5384)
	ret			;6f68
L_6F69:
	ld (ix+007h),000h		;6f69   ; +0x07 estado (bit 7: ya preparado)
	ld (ix+000h),000h		;6f6d   ; +0x00 tipo
	ld b,004h		;6f71
	ld c,(ix+002h)		;6f73   ; +0x02 X
	ld e,(ix+001h)		;6f76   ; +0x01 Y
L_6F79:
	push bc			;6f79
	ld b,004h		;6f7a
L_6F7C:
	push bc			;6f7c
	push de			;6f7d
	call objeto_libre		;6f7e   ; objeto_libre: HL = el primer objeto libre
	push hl			;6f81   ; IY = HL
	pop iy		;6f82
	ld (iy+000h),04ah		;6f84   ; IY +0x00 tipo
	ld a,r		;6f88
	add a,d			;6f8a
	and 00fh		;6f8b
	ld (iy+01bh),a		;6f8d
	pop de			;6f90
	pop bc			;6f91
	ld (iy+001h),e		;6f92   ; IY +0x01 Y
	ld (iy+002h),c		;6f95   ; IY +0x02 X
	ld a,c			;6f98
	add a,010h		;6f99
	ld c,a			;6f9b
	djnz L_6F7C		;6f9c
	pop bc			;6f9e
	ld a,e			;6f9f
	add a,010h		;6fa0
	ld e,a			;6fa2
	djnz L_6F79		;6fa3
	ld a,037h		;6fa5
	jp sonido		;6fa7   ; sonido 0x37
L_6FAA:
	ld (ix+001h),0f0h		;6faa   ; +0x01 Y
	call azar		;6fae   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,l			;6fb1
	and 040h		;6fb2
	add a,020h		;6fb4
	ld (ix+002h),a		;6fb6   ; +0x02 X
	ld (ix+01bh),000h		;6fb9
	ld (ix+01fh),000h		;6fbd
	ld (ix+008h),03fh		;6fc1   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+010h),000h		;6fc5   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;6fc9   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;6fcd   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;6fd1   ; +0x0F cuadros por paso de animacion
	ld (ix+012h),041h		;6fd5   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),070h		;6fd9   ; +0x13 tabla de animacion (alta)
	ld (ix+00ch),000h		;6fdd   ; +0x0C velocidad X (alta)
	ld (ix+00ah),002h		;6fe1   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),001h		;6fe5   ; +0x0C velocidad X (alta)
	ld (ix+016h),008h		;6fe9   ; +0x16 aceleracion Y
	ld (ix+017h),018h		;6fed   ; +0x17 aceleracion X
	ld (ix+014h),010h		;6ff1   ; +0x14 destino Y
	ld (ix+015h),050h		;6ff5   ; +0x15 destino X
	ld (ix+019h),001h		;6ff9   ; +0x19 sprites que gasta
	ld (ix+029h),005h		;6ffd   ; +0x29 forma de choque
	ld bc,01e1eh		;7001
	ld de,06400h		;7004
	call pon_vida		;7007   ; pon_vida: +0x20 = B
	ld (ix+009h),001h		;700a   ; +0x09 pasos de aceleracion por cuadro
	set 7,(ix+007h)		;700e   ; +0x07 estado (bit 7: ya preparado)
	call vdp_sin_irq		;7012   ; vdp_sin_irq: R1 = 0xC2
	ld a,044h		;7015
	call busca		;7017   ; b2 funcion 0x04 (HL = su puntero)
	ld de,01c00h		;701a
	ld bc,00400h		;701d
	call a_vram		;7020   ; a_vram: copia BC bytes de HL a la VRAM DE
	jp vdp_con_irq		;7023   ; vdp_con_irq: R1 = 0xE2
L_7026:
	exx			;7026
	ld b,004h		;7027
L_7029:
	exx			;7029   ; los B sprites de una tira: Y (C), X (E), patron (D), color (A')
	ld (hl),c			;702a   ; al sprite: la Y
	inc hl			;702b
	ld (hl),e			;702c
	inc hl			;702d
	ld (hl),d			;702e
	inc hl			;702f
	ex af,af'			;7030
	ld (hl),a			;7031
	ex af,af'			;7032
	inc hl			;7033
	ld a,e			;7034   ; el siguiente 16 mas a la derecha...
	add a,010h		;7035
	ld e,a			;7037
	ld a,d			;7038   ; ...con el patron + 4
	add a,004h		;7039
	ld d,a			;703b
	exx			;703c
	djnz L_7029		;703d
	exx			;703f
	ret			;7040

; ----------------------------------------------------------------------
; DATOS anim_7041: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:6FD5
;   0x7041..0x7045  (4 bytes)
DATA_anim_7041:
	defb 080h,005h	; 7041
	defb 0c0h,005h	; 7043

; ======================================================================
; CODIGO 0x7045..0x70d5  (144 bytes)
; ======================================================================


L_7045:
	bit 7,(ix+007h)		;7045   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7084		;7049
	ld a,(ix+002h)		;704b   ; +0x02 X
	cp 0b1h		;704e
	jr nc,L_706E		;7050
	call L_7107		;7052
	jr nc,L_706E		;7055
	ld (ix+008h),00fh		;7057   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld a,(ix+00ah)		;705b   ; +0x0A velocidad Y (alta)
	cp 004h		;705e
	jp c,enemigo_herido		;7060   ; enemigo_herido: si +0x22 cuenta
	ld (ix+00ah),004h		;7063   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),000h		;7067   ; +0x0B velocidad Y (baja)
	jp enemigo_herido		;706b   ; enemigo_herido: si +0x22 cuenta
L_706E:
	ld (ix+008h),006h		;706e   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	xor a			;7072
	ld (ix+00ah),a		;7073   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;7076   ; +0x0B velocidad Y (baja)
	ld a,(ix+001h)		;7079   ; +0x01 Y
	and 0f0h		;707c
	ld (ix+001h),a		;707e   ; +0x01 Y
	jp enemigo_herido		;7081   ; enemigo_herido: si +0x22 cuenta
L_7084:
	call L_70D9		;7084
	ld (ix+012h),0d5h		;7087   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),070h		;708b   ; +0x13 tabla de animacion (alta)
	ld (ix+010h),000h		;708f   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;7093   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;7097   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;709b   ; +0x0F cuadros por paso de animacion
	ld (ix+019h),002h		;709f   ; +0x19 sprites que gasta
	ld (ix+008h),00ch		;70a3   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+029h),002h		;70a7   ; +0x29 forma de choque
	ld (ix+020h),001h		;70ab   ; +0x20 vida
	ld (ix+021h),003h		;70af   ; +0x21 dano que hace
	ld (ix+023h),001h		;70b3   ; +0x23 dinero que deja
	xor a			;70b7
	ld (ix+00ah),a		;70b8   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;70bb   ; +0x0B velocidad Y (baja)
	ld (ix+00ch),a		;70be   ; +0x0C velocidad X (alta)
	ld (ix+00dh),a		;70c1   ; +0x0D velocidad X (baja)
	ld (ix+014h),0ffh		;70c4   ; +0x14 destino Y
	ld (ix+009h),001h		;70c8   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+016h),020h		;70cc   ; +0x16 aceleracion Y
	set 7,(ix+007h)		;70d0   ; +0x07 estado (bit 7: ya preparado)
	ret			;70d4

; ----------------------------------------------------------------------
; DATOS anim_70D5: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:7087
;   0x70d5..0x70d9  (4 bytes)
DATA_anim_70D5:
	defb 080h,006h	; 70d5
	defb 088h,006h	; 70d7

; ======================================================================
; CODIGO 0x70d9..0x72c4  (491 bytes)
; ======================================================================


L_70D9:
	ld a,(0e058h)		;70d9   ; la columna del desplazamiento de lado - 3 (vuelta en 32)
	sub 003h		;70dc
	and 01fh		;70de
	ld e,a			;70e0   ; DE = A
	ld d,000h		;70e1
	ld hl,0d940h		;70e3   ; desde la fila 1 del mapa de lado (0xD940)
	add hl,de			;70e6
	ld de,00040h		;70e7   ; fila a fila (0x40)
	ld b,00ah		;70ea   ; 10 filas
L_70EC:
	ld a,(hl)			;70ec   ; la casilla 0x80 (vacia)?
	cp 080h		;70ed
	jr nz,L_70F8		;70ef
	add hl,de			;70f1   ; la de abajo
	djnz L_70EC		;70f2
	ld a,001h		;70f4   ; ninguna: 1
	jr L_70FB		;70f6
L_70F8:
	ld a,00ch		;70f8
	sub b			;70fa
L_70FB:
	add a,a			;70fb   ; * 16
	add a,a			;70fc
	add a,a			;70fd
	add a,a			;70fe
	ld (ix+001h),a		;70ff   ; +0x01 Y
	ld (ix+002h),0b8h		;7102   ; +0x02 X
	ret			;7106
L_7107:
	ld b,(ix+001h)		;7107   ; +0x01 Y
	srl b		;710a
	srl b		;710c
	srl b		;710e
	ld c,(ix+002h)		;7110   ; +0x02 X
	srl c		;7113
	srl c		;7115
	srl c		;7117
	call dir_nombre		;7119   ; dir_nombre: HL = 0x3800 + B*0x20 + C
	call vdp_sin_irq		;711c   ; vdp_sin_irq: R1 = 0xC2
	call 00050h		;711f   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;7122   ; el puerto de lectura del VDP (0x98)
	ld c,a			;7125   ; en C
	in a,(c)		;7126   ; el patron de la VRAM
	add a,080h		;7128   ; 0x80-0x83 son pared...
	cp 004h		;712a   ; ...pared?
	jr c,L_714A		;712c
	in a,(c)		;712e   ; el patron de la VRAM
	add a,080h		;7130   ; 0x80-0x83 son pared...
	cp 004h		;7132   ; ...pared?
	jr c,L_714A		;7134
	ld a,(ix+002h)		;7136   ; +0x02 X
	and 006h		;7139
	jr z,L_7145		;713b
	in a,(c)		;713d   ; el patron de la VRAM
	add a,080h		;713f   ; 0x80-0x83 son pared...
	cp 004h		;7141   ; ...pared?
	jr c,L_714A		;7143
L_7145:
	call vdp_con_irq		;7145   ; vdp_con_irq: R1 = 0xE2
	scf			;7148   ; acarreo: si
	ret			;7149
L_714A:
	call vdp_con_irq		;714a   ; vdp_con_irq: R1 = 0xE2
	or a			;714d
	ret			;714e
L_714F:
	bit 7,(ix+007h)		;714f   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_721A		;7153
	ld a,(ix+002h)		;7156   ; +0x02 X
	cp 0b1h		;7159
	jp nc,enemigo_herido		;715b   ; enemigo_herido: si +0x22 cuenta
	ld a,(ix+01bh)		;715e
	or a			;7161
	jr nz,L_719F		;7162
	call L_7107		;7164
	jr nc,L_7180		;7167
	ld (ix+008h),00bh		;7169   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld a,(ix+00ah)		;716d   ; +0x0A velocidad Y (alta)
	cp 004h		;7170
	jp c,enemigo_herido		;7172   ; enemigo_herido: si +0x22 cuenta
	ld (ix+00ah),004h		;7175   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),000h		;7179   ; +0x0B velocidad Y (baja)
	jp enemigo_herido		;717d   ; enemigo_herido: si +0x22 cuenta
L_7180:
	ld (ix+01bh),001h		;7180
	ld (ix+008h),002h		;7184   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+00bh),000h		;7188   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),0fch		;718c   ; +0x0A velocidad Y (alta)
	ld (ix+003h),090h		;7190   ; +0x03 patron del sprite
	ld a,(ix+001h)		;7194   ; +0x01 Y
	and 0f0h		;7197
	ld (ix+001h),a		;7199   ; +0x01 Y
	jp enemigo_herido		;719c   ; enemigo_herido: si +0x22 cuenta
L_719F:
	ld a,(ix+001h)		;719f   ; +0x01 Y
	add a,0f0h		;71a2
	ld b,a			;71a4
	srl b		;71a5
	srl b		;71a7
	srl b		;71a9
	ld c,(ix+002h)		;71ab   ; +0x02 X
	srl c		;71ae
	srl c		;71b0
	srl c		;71b2
	call dir_nombre		;71b4   ; dir_nombre: HL = 0x3800 + B*0x20 + C
	call vdp_sin_irq		;71b7   ; vdp_sin_irq: R1 = 0xC2
	call 00050h		;71ba   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;71bd   ; el puerto de lectura del VDP (0x98)
	ld c,a			;71c0   ; en C
	in a,(c)		;71c1   ; el patron de la VRAM
	add a,080h		;71c3   ; 0x80-0x83 son pared...
	cp 004h		;71c5   ; ...pared?
	jr c,L_71E7		;71c7
	in a,(c)		;71c9   ; el patron de la VRAM
	add a,080h		;71cb   ; 0x80-0x83 son pared...
	cp 004h		;71cd   ; ...pared?
	jr c,L_71E7		;71cf
	ld a,(ix+002h)		;71d1   ; +0x02 X
	and 006h		;71d4
	jr z,L_71E0		;71d6
	in a,(c)		;71d8   ; el patron de la VRAM
	add a,080h		;71da   ; 0x80-0x83 son pared...
	cp 004h		;71dc   ; ...pared?
	jr c,L_71E7		;71de
L_71E0:
	ld (ix+008h),003h		;71e0   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jp enemigo_herido		;71e4   ; enemigo_herido: si +0x22 cuenta
L_71E7:
	xor a			;71e7
	ld (ix+01bh),a		;71e8
	ld (ix+00ah),a		;71eb   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;71ee   ; +0x0B velocidad Y (baja)
	ld (ix+008h),002h		;71f1   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),098h		;71f5   ; +0x03 patron del sprite
	ld a,(ix+001h)		;71f9   ; +0x01 Y
	and 0f0h		;71fc
	add a,010h		;71fe
	ld (ix+001h),a		;7200   ; +0x01 Y
	ret			;7203
trozo_sin_uso:		; SIN USO: +8 = 2 (mueve en X), sin velocidad Y, la Y en la rejilla de 16 y a b7:58AD; nadie llega
	ld (ix+008h),002h		;7204   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	xor a			;7208   ; sin velocidad en Y
	ld (ix+00ah),a		;7209   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;720c   ; +0x0B velocidad Y (baja)
	ld a,(ix+001h)		;720f   ; la Y en la rejilla de 16
	and 0f0h		;7212
	ld (ix+001h),a		;7214   ; +0x01 Y
	jp enemigo_herido		;7217   ; enemigo_herido: si +0x22 cuenta
L_721A:
	call L_70D9		;721a
	ld (ix+003h),098h		;721d   ; +0x03 patron del sprite
	ld (ix+004h),00bh		;7221   ; +0x04 color del sprite
	ld (ix+019h),002h		;7225   ; +0x19 sprites que gasta
	ld (ix+008h),000h		;7229   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+029h),001h		;722d   ; +0x29 forma de choque
	ld (ix+020h),006h		;7231   ; +0x20 vida
	ld (ix+021h),003h		;7235   ; +0x21 dano que hace
	ld (ix+023h),001h		;7239   ; +0x23 dinero que deja
	xor a			;723d
	ld (ix+01bh),a		;723e
	ld (ix+00ah),a		;7241   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;7244   ; +0x0B velocidad Y (baja)
	ld (ix+00ch),a		;7247   ; +0x0C velocidad X (alta)
	ld (ix+00dh),a		;724a   ; +0x0D velocidad X (baja)
	ld (ix+014h),0ffh		;724d   ; +0x14 destino Y
	ld (ix+009h),001h		;7251   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+016h),020h		;7255   ; +0x16 aceleracion Y
	set 7,(ix+007h)		;7259   ; +0x07 estado (bit 7: ya preparado)
	ret			;725d
L_725E:
	bit 7,(ix+007h)		;725e   ; +0x07 estado (bit 7: ya preparado)
	jp nz,enemigo_herido		;7262   ; enemigo_herido: si +0x22 cuenta
	call azar		;7265   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,h			;7268
	and 07fh		;7269
	add a,020h		;726b
	ld (ix+001h),a		;726d   ; +0x01 Y
	add a,010h		;7270
	ld (ix+014h),a		;7272   ; +0x14 destino Y
	ld (ix+002h),0b8h		;7275   ; +0x02 X
	ld (ix+012h),0c4h		;7279   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),072h		;727d   ; +0x13 tabla de animacion (alta)
	ld (ix+010h),000h		;7281   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;7285   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;7289   ; +0x0E cuenta de la animacion
	ld (ix+00fh),00ch		;728d   ; +0x0F cuadros por paso de animacion
	ld (ix+019h),002h		;7291   ; +0x19 sprites que gasta
	ld (ix+008h),00fh		;7295   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+029h),001h		;7299   ; +0x29 forma de choque
	ld (ix+020h),002h		;729d   ; +0x20 vida
	ld (ix+021h),006h		;72a1   ; +0x21 dano que hace
	ld (ix+023h),001h		;72a5   ; +0x23 dinero que deja
	xor a			;72a9
	ld (ix+00ah),a		;72aa   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;72ad   ; +0x0B velocidad Y (baja)
	ld (ix+00ch),0ffh		;72b0   ; +0x0C velocidad X (alta)
	ld (ix+00dh),a		;72b4   ; +0x0D velocidad X (baja)
	ld (ix+009h),001h		;72b7   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+016h),020h		;72bb   ; +0x16 aceleracion Y
	set 7,(ix+007h)		;72bf   ; +0x07 estado (bit 7: ya preparado)
	ret			;72c3

; ----------------------------------------------------------------------
; DATOS anim_72C4: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:7279
;   0x72c4..0x72c8  (4 bytes)
DATA_anim_72C4:
	defb 0a0h,008h	; 72c4
	defb 0a8h,008h	; 72c6

; ======================================================================
; CODIGO 0x72c8..0x7391  (201 bytes)
; ======================================================================


L_72C8:
	bit 7,(ix+007h)		;72c8   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_733E		;72cc
	set 1,(ix+008h)		;72cf   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld a,(ix+002h)		;72d3   ; +0x02 X
	cp 0b1h		;72d6
	jp nc,enemigo_herido		;72d8   ; enemigo_herido: si +0x22 cuenta
	call L_7107		;72db
	jr nc,L_72F5		;72de
	ld (ix+008h),00fh		;72e0   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld a,(ix+00ah)		;72e4   ; +0x0A velocidad Y (alta)
	cp 004h		;72e7
	jr c,L_7308		;72e9
	ld (ix+00ah),004h		;72eb   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),000h		;72ef   ; +0x0B velocidad Y (baja)
	jr L_7308		;72f3
L_72F5:
	ld (ix+008h),006h		;72f5   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	xor a			;72f9
	ld (ix+00ah),a		;72fa   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;72fd   ; +0x0B velocidad Y (baja)
	ld a,(ix+001h)		;7300   ; +0x01 Y
	and 0f0h		;7303
	ld (ix+001h),a		;7305   ; +0x01 Y
L_7308:
	ld a,(ix+002h)		;7308   ; +0x02 X
	ld b,a			;730b
	and 007h		;730c
	jp nz,enemigo_herido		;730e   ; enemigo_herido: si +0x22 cuenta
	bit 7,(ix+00ch)		;7311   ; +0x0C velocidad X (alta)
	jr z,L_732A		;7315
	ld a,b			;7317
	dec a			;7318
	call L_7395		;7319
	jp c,enemigo_herido		;731c   ; enemigo_herido: si +0x22 cuenta
	ld (ix+00ch),000h		;731f   ; +0x0C velocidad X (alta)
	res 1,(ix+008h)		;7323   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jp enemigo_herido		;7327   ; enemigo_herido: si +0x22 cuenta
L_732A:
	ld a,b			;732a
	add a,016h		;732b
	call L_7395		;732d
	jp c,enemigo_herido		;7330   ; enemigo_herido: si +0x22 cuenta
	ld (ix+00ch),0ffh		;7333   ; +0x0C velocidad X (alta)
	res 1,(ix+008h)		;7337   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jp enemigo_herido		;733b   ; enemigo_herido: si +0x22 cuenta
L_733E:
	call L_70D9		;733e
	ld (ix+012h),091h		;7341   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),073h		;7345   ; +0x13 tabla de animacion (alta)
	ld (ix+010h),000h		;7349   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;734d   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;7351   ; +0x0E cuenta de la animacion
	ld (ix+00fh),00ch		;7355   ; +0x0F cuadros por paso de animacion
	ld (ix+019h),002h		;7359   ; +0x19 sprites que gasta
	ld (ix+008h),00eh		;735d   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+029h),002h		;7361   ; +0x29 forma de choque
	ld (ix+020h),002h		;7365   ; +0x20 vida
	ld (ix+021h),001h		;7369   ; +0x21 dano que hace
	ld (ix+023h),001h		;736d   ; +0x23 dinero que deja
	xor a			;7371
	ld (ix+00ah),a		;7372   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;7375   ; +0x0B velocidad Y (baja)
	ld (ix+00ch),0ffh		;7378   ; +0x0C velocidad X (alta)
	ld (ix+00dh),080h		;737c   ; +0x0D velocidad X (baja)
	ld (ix+014h),0ffh		;7380   ; +0x14 destino Y
	ld (ix+009h),001h		;7384   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+016h),020h		;7388   ; +0x16 aceleracion Y
	set 7,(ix+007h)		;738c   ; +0x07 estado (bit 7: ya preparado)
	ret			;7390

; ----------------------------------------------------------------------
; DATOS anim_7391: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:7341
;   0x7391..0x7395  (4 bytes)
DATA_anim_7391:
	defb 0b0h,00dh	; 7391
	defb 0b8h,00dh	; 7393

; ======================================================================
; CODIGO 0x7395..0x74b6  (289 bytes)
; ======================================================================


L_7395:
	ld c,a			;7395
	ld a,(ix+001h)		;7396   ; +0x01 Y
	sub 008h		;7399
	ld b,a			;739b
	srl b		;739c
	srl b		;739e
	srl b		;73a0
	srl c		;73a2
	srl c		;73a4
	srl c		;73a6
	call dir_nombre		;73a8   ; dir_nombre: HL = 0x3800 + B*0x20 + C
	call vdp_sin_irq		;73ab   ; vdp_sin_irq: R1 = 0xC2
	call 00050h		;73ae   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;73b1   ; el puerto de lectura del VDP (0x98)
	ld c,a			;73b4   ; en C
	in a,(c)		;73b5   ; el patron de la VRAM
	add a,080h		;73b7   ; 0x80-0x83 son pared...
	cp 004h		;73b9   ; ...pared?
	jr c,L_73C2		;73bb
	call vdp_con_irq		;73bd   ; vdp_con_irq: R1 = 0xE2
	scf			;73c0   ; acarreo: si
	ret			;73c1
L_73C2:
	call vdp_con_irq		;73c2   ; vdp_con_irq: R1 = 0xE2
	or a			;73c5
	ret			;73c6
L_73C7:
	bit 7,(ix+007h)		;73c7   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_745C		;73cb
	bit 0,(ix+01bh)		;73ce
	jp z,L_744D		;73d2
	dec (ix+01dh)		;73d5
	jr nz,L_73E3		;73d8
	ld (ix+01dh),040h		;73da
	ld a,032h		;73de
	call hijo		;73e0   ; hijo: A = tipo
L_73E3:
	ld a,(ix+022h)		;73e3   ; +0x22 cuadros aturdido
	or a			;73e6
	jr z,L_73EF		;73e7
	dec (ix+022h)		;73e9   ; +0x22 cuadros aturdido
	jp L_742D		;73ec
L_73EF:
	call mueve		;73ef   ; mueve: segun los bits de +8
	ld a,(ix+000h)		;73f2   ; +0x00 tipo
	cp 039h		;73f5
	jp nz,uno_menos		;73f7   ; uno_menos: 0xE047 - 1
	ld a,(ix+001h)		;73fa   ; +0x01 Y
	cp 090h		;73fd
	jr c,L_7411		;73ff
	ld (ix+001h),090h		;7401   ; +0x01 Y
	ld (ix+005h),000h		;7405   ; +0x05 fraccion de la Y
	ld (ix+00ah),0fah		;7409   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),000h		;740d   ; +0x0B velocidad Y (baja)
L_7411:
	ld a,(ix+00ah)		;7411   ; +0x0A velocidad Y (alta)
	bit 7,a		;7414
	jr nz,L_7424		;7416
	cp 005h		;7418
	jr c,L_7424		;741a
	ld (ix+00ah),005h		;741c   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),000h		;7420   ; +0x0B velocidad Y (baja)
L_7424:
	call L_742D		;7424
	call golpeado		;7427   ; golpeado: si la espada le da, resta vida
	jp L_6C54		;742a
L_742D:
	ld hl,(0e009h)		;742d   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld e,(ix+002h)		;7430   ; +0x02 X
	ld b,(ix+003h)		;7433   ; +0x03 patron del sprite
	ld d,(ix+001h)		;7436   ; +0x01 Y
	ld c,006h		;7439
	call L_6D0E		;743b
	ld a,b			;743e
	add a,010h		;743f
	ld b,a			;7441
	ld a,d			;7442
	add a,010h		;7443
	ld d,a			;7445
	call L_6D0E		;7446
	ld (0e009h),hl		;7449   ; 0xE009 lista de sprites que se llena (b7:5384)
	ret			;744c
L_744D:
	ld a,(ix+002h)		;744d   ; +0x02 X
	cp 0a0h		;7450
	ret nc			;7452
	set 0,(ix+01bh)		;7453
	ld (ix+008h),00fh		;7457   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ret			;745b
L_745C:
	ld (ix+001h),010h		;745c   ; +0x01 Y
	ld (ix+002h),0c0h		;7460   ; +0x02 X
	ld (ix+012h),0b6h		;7464   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),074h		;7468   ; +0x13 tabla de animacion (alta)
	ld (ix+010h),000h		;746c   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;7470   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;7474   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;7478   ; +0x0F cuadros por paso de animacion
	ld (ix+019h),002h		;747c   ; +0x19 sprites que gasta
	ld (ix+008h),000h		;7480   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+029h),004h		;7484   ; +0x29 forma de choque
	xor a			;7488
	ld (ix+00ah),a		;7489   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;748c   ; +0x0B velocidad Y (baja)
	ld (ix+00ch),a		;748f   ; +0x0C velocidad X (alta)
	ld (ix+00dh),a		;7492   ; +0x0D velocidad X (baja)
	ld (ix+014h),0ffh		;7495   ; +0x14 destino Y
	ld (ix+009h),001h		;7499   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+016h),030h		;749d   ; +0x16 aceleracion Y
	ld (ix+01bh),a		;74a1
	ld (ix+01dh),040h		;74a4
	ld bc,00717h		;74a8
	ld de,00c00h		;74ab
	call pon_vida		;74ae   ; pon_vida: +0x20 = B
	set 7,(ix+007h)		;74b1   ; +0x07 estado (bit 7: ya preparado)
	ret			;74b5

; ----------------------------------------------------------------------
; DATOS anim_74B6: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:7464
;   0x74b6..0x74ba  (4 bytes)
DATA_anim_74B6:
	defb 0c0h,006h	; 74b6
	defb 0e0h,006h	; 74b8

; ======================================================================
; CODIGO 0x74ba..0x75eb  (305 bytes)
; ======================================================================


L_74BA:
	bit 7,(ix+007h)		;74ba   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_7583		;74be
	bit 0,(ix+01bh)		;74c1
	jp z,L_7543		;74c5
	ld a,(ix+002h)		;74c8   ; +0x02 X
	cp 0f0h		;74cb
	jp nc,L_757D		;74cd
	ld a,(ix+022h)		;74d0   ; +0x22 cuadros aturdido
	or a			;74d3
	jr z,L_74DB		;74d4
	dec (ix+022h)		;74d6   ; +0x22 cuadros aturdido
	jr L_751F		;74d9
L_74DB:
	call mueve		;74db   ; mueve: segun los bits de +8
	ld a,(ix+001h)		;74de   ; +0x01 Y
	cp 070h		;74e1
	jr c,L_74F5		;74e3
	ld (ix+001h),070h		;74e5   ; +0x01 Y
	ld (ix+005h),000h		;74e9   ; +0x05 fraccion de la Y
	ld (ix+00ah),0fah		;74ed   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),000h		;74f1   ; +0x0B velocidad Y (baja)
L_74F5:
	ld a,(ix+00ah)		;74f5   ; +0x0A velocidad Y (alta)
	bit 7,a		;74f8
	jr nz,L_7508		;74fa
	cp 005h		;74fc
	jr c,L_7508		;74fe
	ld (ix+00ah),005h		;7500   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),000h		;7504   ; +0x0B velocidad Y (baja)
L_7508:
	dec (ix+01dh)		;7508
	jr nz,L_7516		;750b
	ld (ix+01dh),020h		;750d
	ld a,034h		;7511
	call hijo		;7513   ; hijo: A = tipo
L_7516:
	call L_751F		;7516
	call golpeado		;7519   ; golpeado: si la espada le da, resta vida
	jp L_7552		;751c
L_751F:
	ld hl,(0e009h)		;751f   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld e,(ix+002h)		;7522   ; +0x02 X
	ld d,(ix+003h)		;7525   ; +0x03 patron del sprite
	ld c,(ix+001h)		;7528   ; +0x01 Y
	ld a,006h		;752b
	ex af,af'			;752d
	ld b,004h		;752e
L_7530:
	push de			;7530   ; un sprite (b7:7026)
	call L_7026		;7531
	pop de			;7534
	ld a,d			;7535   ; Y + 16
	add a,010h		;7536
	ld d,a			;7538
	ld a,c			;7539   ; X + 16
	add a,010h		;753a
	ld c,a			;753c
	djnz L_7530		;753d   ; los B
	ld (0e009h),hl		;753f   ; 0xE009 lista de sprites que se llena (b7:5384)
	ret			;7542
L_7543:
	ld a,(ix+002h)		;7543   ; +0x02 X
	cp 0a0h		;7546
	ret nc			;7548
	set 0,(ix+01bh)		;7549
	ld (ix+008h),00dh		;754d   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ret			;7551
L_7552:
	call L_7558		;7552
	jp L_6F69		;7555
L_7558:
	call uno_menos		;7558   ; uno_menos: 0xE047 - 1
	call vdp_sin_irq		;755b   ; vdp_sin_irq: R1 = 0xC2
	ld a,047h		;755e
	call busca		;7560   ; b2 funcion 0x07 (HL = su puntero)
	ld de,01c00h		;7563
	ld bc,00080h		;7566
	call a_vram		;7569   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,048h		;756c
	call busca		;756e   ; b2 funcion 0x08 (HL = su puntero)
	ld de,01c80h		;7571
	ld bc,00380h		;7574
	call a_vram		;7577   ; a_vram: copia BC bytes de HL a la VRAM DE
	jp vdp_con_irq		;757a   ; vdp_con_irq: R1 = 0xE2
L_757D:
	call L_7558		;757d
	jp quita		;7580   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
L_7583:
	call vdp_sin_irq		;7583   ; vdp_sin_irq: R1 = 0xC2
	ld a,04ah		;7586
	call busca		;7588   ; b2 funcion 0x0A (HL = su puntero)
	ld de,01c00h		;758b
	ld bc,00400h		;758e
	call a_vram		;7591   ; a_vram: copia BC bytes de HL a la VRAM DE
	call vdp_con_irq		;7594   ; vdp_con_irq: R1 = 0xE2
	ld (ix+001h),010h		;7597   ; +0x01 Y
	ld (ix+002h),0c0h		;759b   ; +0x02 X
	ld (ix+012h),0ebh		;759f   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),075h		;75a3   ; +0x13 tabla de animacion (alta)
	ld (ix+010h),000h		;75a7   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;75ab   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;75af   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;75b3   ; +0x0F cuadros por paso de animacion
	ld (ix+019h),002h		;75b7   ; +0x19 sprites que gasta
	ld (ix+008h),000h		;75bb   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+029h),005h		;75bf   ; +0x29 forma de choque
	xor a			;75c3
	ld (ix+00ah),a		;75c4   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;75c7   ; +0x0B velocidad Y (baja)
	ld (ix+014h),0ffh		;75ca   ; +0x14 destino Y
	ld (ix+009h),001h		;75ce   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+016h),030h		;75d2   ; +0x16 aceleracion Y
	ld (ix+01bh),a		;75d6
	ld (ix+01dh),020h		;75d9
	ld bc,02e2bh		;75dd
	ld de,03200h		;75e0
	call pon_vida		;75e3   ; pon_vida: +0x20 = B
	set 7,(ix+007h)		;75e6   ; +0x07 estado (bit 7: ya preparado)
	ret			;75ea

; ----------------------------------------------------------------------
; DATOS anim_75EB: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:759F
;   0x75eb..0x75ef  (4 bytes)
DATA_anim_75EB:
	defb 080h,006h	; 75eb
	defb 0c0h,006h	; 75ed

; ======================================================================
; CODIGO 0x75ef..0x7859  (618 bytes)
; ======================================================================


L_75EF:
	bit 7,(ix+007h)		;75ef   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_764E		;75f3
	ld a,(ix+002h)		;75f5   ; +0x02 X
	cp 0a0h		;75f8
	jr nc,L_7602		;75fa
	ld a,(ix+01bh)		;75fc
	or a			;75ff
	jr nz,L_7623		;7600
L_7602:
	ld a,(0d001h)		;7602   ; 0xD001 Y de Kelesis
	ld (ix+001h),a		;7605   ; +0x01 Y
	ld a,(ix+022h)		;7608   ; +0x22 cuadros aturdido
	or a			;760b
	jr z,L_7614		;760c
	dec (ix+022h)		;760e   ; +0x22 cuadros aturdido
	jp sprite		;7611   ; sprite: un sprite del objeto
L_7614:
	call mueve		;7614   ; mueve: segun los bits de +8
	call sprite		;7617   ; sprite: un sprite del objeto
	call golpeado		;761a   ; golpeado: si la espada le da, resta vida
	call uno_menos		;761d   ; uno_menos: 0xE047 - 1
	jp L_6ED9		;7620
L_7623:
	dec (ix+01ch)		;7623
	jr z,L_7636		;7626
	ld a,(ix+01ch)		;7628
	and 03fh		;762b
	jr nz,L_7602		;762d
	ld a,063h		;762f
	call hijo		;7631   ; hijo: A = tipo
	jr L_7602		;7634
L_7636:
	ld (ix+01ch),055h		;7636
	call objeto_libre		;763a   ; objeto_libre: HL = el primer objeto libre
	jr c,L_7602		;763d
	ld (hl),03ch		;763f
	ld a,(ix+01bh)		;7641
	ld de,0001bh		;7644
	add hl,de			;7647
	ld (hl),a			;7648
	dec (ix+01bh)		;7649
	jr L_7602		;764c
L_764E:
	call vdp_sin_irq		;764e   ; vdp_sin_irq: R1 = 0xC2
	ld a,04bh		;7651
	call busca		;7653   ; b2 funcion 0x0B (HL = su puntero)
	ld de,01e00h		;7656
	ld bc,00040h		;7659
	call a_vram		;765c   ; a_vram: copia BC bytes de HL a la VRAM DE
	call vdp_con_irq		;765f   ; vdp_con_irq: R1 = 0xE2
	ld (ix+001h),0a0h		;7662   ; +0x01 Y
	ld (ix+002h),0c0h		;7666   ; +0x02 X
	ld (ix+003h),0c0h		;766a   ; +0x03 patron del sprite
	ld (ix+019h),001h		;766e   ; +0x19 sprites que gasta
	xor a			;7672
	ld (ix+008h),a		;7673   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+00ah),a		;7676   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;7679   ; +0x0B velocidad Y (baja)
	ld (ix+00ch),a		;767c   ; +0x0C velocidad X (alta)
	ld (ix+00dh),a		;767f   ; +0x0D velocidad X (baja)
	ld (ix+01bh),006h		;7682
	ld (ix+01ch),055h		;7686
	ld (ix+01dh),060h		;768a
	ld (ix+009h),001h		;768e   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+029h),008h		;7692   ; +0x29 forma de choque
	ld bc,01a14h		;7696
	ld de,01e08h		;7699
	call pon_vida		;769c   ; pon_vida: +0x20 = B
	set 7,(ix+007h)		;769f   ; +0x07 estado (bit 7: ya preparado)
	ret			;76a3
L_76A4:
	bit 7,(ix+007h)		;76a4   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_76FB		;76a8
	ld iy,0d060h		;76aa
	ld a,(iy+000h)		;76ae   ; IY +0x00 tipo
	cp 03bh		;76b1
	jp nz,L_6ED9		;76b3
	dec (ix+01ch)		;76b6
	dec (ix+01ch)		;76b9
	ld a,(ix+01ch)		;76bc
	call velocidad_angulo		;76bf   ; velocidad_angulo: A = angulo
	ld h,(ix+00ch)		;76c2   ; +0x0C velocidad X (alta)
	ld l,(ix+00dh)		;76c5   ; +0x0D velocidad X (baja)
	exx			;76c8
	ld h,(ix+00ah)		;76c9   ; +0x0A velocidad Y (alta)
	ld l,(ix+00bh)		;76cc   ; +0x0B velocidad Y (baja)
	ld a,(ix+01bh)		;76cf
	cp 004h		;76d2
	jr nc,L_76DA		;76d4
	exx			;76d6
	add hl,hl			;76d7
	exx			;76d8
	add hl,hl			;76d9
L_76DA:
	ld e,(iy+005h)		;76da   ; IY +0x05 fraccion de la Y
	ld d,(iy+001h)		;76dd   ; IY +0x01 Y
	add hl,de			;76e0
	ld (ix+005h),l		;76e1   ; +0x05 fraccion de la Y
	ld (ix+001h),h		;76e4   ; +0x01 Y
	exx			;76e7
	ld e,(iy+006h)		;76e8   ; IY +0x06 fraccion de la X
	ld d,(iy+002h)		;76eb   ; IY +0x02 X
	add hl,de			;76ee
	ld (ix+002h),h		;76ef   ; +0x02 X
	ld (ix+006h),l		;76f2   ; +0x06 fraccion de la X
	call sprite		;76f5   ; sprite: un sprite del objeto
	jp choca_jugador		;76f8   ; choca_jugador: choque con Kelesis
L_76FB:
	ld (ix+003h),0c4h		;76fb   ; +0x03 patron del sprite
	ld (ix+004h),006h		;76ff   ; +0x04 color del sprite
	ld (ix+008h),000h		;7703   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+019h),000h		;7707   ; +0x19 sprites que gasta
	set 7,(ix+007h)		;770b   ; +0x07 estado (bit 7: ya preparado)
	ld (ix+029h),007h		;770f   ; +0x29 forma de choque
	ld (ix+021h),00bh		;7713   ; +0x21 dano que hace
	ld a,(ix+01bh)		;7717
	cp 004h		;771a
	jr c,L_7723		;771c
	ld (ix+01ch),040h		;771e
	ret			;7722
L_7723:
	ld (ix+01ch),05ah		;7723
	ret			;7727
L_7728:
	bit 7,(ix+007h)		;7728   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_77CB		;772c
	ld a,(ix+002h)		;772f   ; +0x02 X
	cp 0a1h		;7732
	jr nc,L_7790		;7734
	ld a,(ix+01bh)		;7736
	or a			;7739
	jr nz,L_7757		;773a
	ld (ix+002h),0a0h		;773c   ; +0x02 X
	ld l,(ix+00bh)		;7740   ; +0x0B velocidad Y (baja)
	ld h,(ix+00ah)		;7743   ; +0x0A velocidad Y (alta)
	ld de,0ffe0h		;7746
	add hl,de			;7749
	ld a,h			;774a
	neg		;774b
	cp 00ch		;774d
	jr c,L_7787		;774f
	ld (ix+01bh),001h		;7751
	jr L_7790		;7755
L_7757:
	dec (ix+01dh)		;7757   ; cada 4 cuadros (+0x1D)
	jr nz,L_778D		;775a
	ld (ix+01dh),004h		;775c
	cp 001h		;7760   ; en el paso 1...
	jr nz,L_7774		;7762
	dec (ix+01ch)		;7764   ; ...+0x1C - 1; por debajo de 0x14...
	ld a,(ix+01ch)		;7767
	cp 014h		;776a
	jr nc,L_7782		;776c
	ld (ix+01bh),002h		;776e   ; ...+0x1B = 2
	jr L_7782		;7772
L_7774:
	inc (ix+01ch)		;7774
	ld a,(ix+01ch)		;7777
	cp 046h		;777a
	jr c,L_7782		;777c
	ld (ix+01bh),001h		;777e
L_7782:
	call velocidad_angulo		;7782   ; velocidad_angulo: A = angulo
	jr L_778D		;7785
L_7787:
	ld (ix+00bh),l		;7787   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),h		;778a   ; +0x0A velocidad Y (alta)
L_778D:
	call L_7797		;778d
L_7790:
	call sprite		;7790   ; sprite: un sprite del objeto
	call choca_jugador		;7793   ; choca_jugador: choque con Kelesis
	ret			;7796
L_7797:
	ld a,(ix+002h)		;7797   ; +0x02 X
	add a,0f8h		;779a
	ld h,a			;779c
	ld l,(ix+006h)		;779d   ; +0x06 fraccion de la X
	ld e,(ix+00dh)		;77a0   ; +0x0D velocidad X (baja)
	ld d,(ix+00ch)		;77a3   ; +0x0C velocidad X (alta)
	ld bc,00030h		;77a6
	exx			;77a9
	ld h,(ix+001h)		;77aa   ; +0x01 Y
	ld l,(ix+005h)		;77ad   ; +0x05 fraccion de la Y
	ld e,(ix+00bh)		;77b0   ; +0x0B velocidad Y (baja)
	ld d,(ix+00ah)		;77b3   ; +0x0A velocidad Y (alta)
	ld iy,0d090h		;77b6
	ld b,007h		;77ba
L_77BC:
	add hl,de			;77bc
	ld (iy+001h),h		;77bd   ; IY +0x01 Y
	exx			;77c0
	add hl,de			;77c1
	ld (iy+002h),h		;77c2   ; IY +0x02 X
	add iy,bc		;77c5
	exx			;77c7
	djnz L_77BC		;77c8
	ret			;77ca
L_77CB:
	call vdp_sin_irq		;77cb   ; vdp_sin_irq: R1 = 0xC2
	ld a,04ch		;77ce
	call busca		;77d0   ; b2 funcion 0x0C (HL = su puntero)
	ld de,01e00h		;77d3
	ld bc,000c0h		;77d6
	call a_vram		;77d9   ; a_vram: copia BC bytes de HL a la VRAM DE
	call vdp_con_irq		;77dc   ; vdp_con_irq: R1 = 0xE2
	ld (ix+001h),0b0h		;77df   ; +0x01 Y
	ld (ix+002h),0c0h		;77e3   ; +0x02 X
	ld (ix+003h),0d0h		;77e7   ; +0x03 patron del sprite
	ld (ix+004h),00eh		;77eb   ; +0x04 color del sprite
	ld (ix+008h),000h		;77ef   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+012h),059h		;77f3   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),078h		;77f7   ; +0x13 tabla de animacion (alta)
	ld (ix+010h),000h		;77fb   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;77ff   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;7803   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;7807   ; +0x0F cuadros por paso de animacion
	xor a			;780b
	ld (ix+01bh),a		;780c
	ld (ix+01ch),040h		;780f
	ld (ix+01dh),004h		;7813
	ld (ix+00bh),a		;7817   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),a		;781a   ; +0x0A velocidad Y (alta)
	ld (ix+00dh),a		;781d   ; +0x0D velocidad X (baja)
	ld (ix+00ch),a		;7820   ; +0x0C velocidad X (alta)
	ld (ix+021h),028h		;7823   ; +0x21 dano que hace
	ld (ix+029h),002h		;7827   ; +0x29 forma de choque
	ld (ix+019h),001h		;782b   ; +0x19 sprites que gasta
	ld iy,0d090h		;782f
	ld de,00030h		;7833
	ld b,005h		;7836
L_7838:
	ld (iy+000h),03eh		;7838   ; IY +0x00 tipo
	ld (iy+01bh),000h		;783c
	add iy,de		;7840
	djnz L_7838		;7842
	ld (iy+000h),03eh		;7844   ; IY +0x00 tipo
	ld (iy+01bh),001h		;7848
	ld (iy+030h),03fh		;784c
	ld (iy+01bh),002h		;7850
	set 7,(ix+007h)		;7854   ; +0x07 estado (bit 7: ya preparado)
	ret			;7858

; ----------------------------------------------------------------------
; DATOS anim_7859: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:77F3
;   0x7859..0x785d  (4 bytes)
DATA_anim_7859:
	defb 0d0h,00eh	; 7859
	defb 0d4h,00eh	; 785b

; ======================================================================
; CODIGO 0x785d..0x7a24  (455 bytes)
; ======================================================================


L_785D:
	bit 7,(ix+007h)		;785d   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7869		;7861
	call sprite		;7863   ; sprite: un sprite del objeto
	jp choca_jugador		;7866   ; choca_jugador: choque con Kelesis
L_7869:
	set 7,(ix+007h)		;7869   ; +0x07 estado (bit 7: ya preparado)
	ld (ix+029h),001h		;786d   ; +0x29 forma de choque
	ld (ix+020h),019h		;7871   ; +0x20 vida
	ld (ix+019h),000h		;7875   ; +0x19 sprites que gasta
	ld a,(ix+01bh)		;7879
	or a			;787c
	jr nz,L_7888		;787d
	ld (ix+003h),0cch		;787f   ; +0x03 patron del sprite
	ld (ix+004h),00fh		;7883   ; +0x04 color del sprite
	ret			;7887
L_7888:
	ld (ix+003h),0c8h		;7888   ; +0x03 patron del sprite
	ld (ix+004h),00eh		;788c   ; +0x04 color del sprite
	ret			;7890
L_7891:
	bit 7,(ix+007h)		;7891   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_78E2		;7895
	ld a,(ix+002h)		;7898   ; +0x02 X
	add a,0fch		;789b
	ld (ix+002h),a		;789d   ; +0x02 X
	call sprite		;78a0   ; sprite: un sprite del objeto
	dec (ix+01dh)		;78a3
	jr nz,L_78B1		;78a6
	ld (ix+01dh),020h		;78a8
	ld a,063h		;78ac
	call hijo		;78ae   ; hijo: A = tipo
L_78B1:
	ld a,(ix+022h)		;78b1   ; +0x22 cuadros aturdido
	or a			;78b4
	jr z,L_78BB		;78b5
	dec (ix+022h)		;78b7   ; +0x22 cuadros aturdido
	ret			;78ba
L_78BB:
	call golpeado		;78bb   ; golpeado: si la espada le da, resta vida
	call uno_menos		;78be   ; uno_menos: 0xE047 - 1
	ld iy,0d060h		;78c1
	ld de,00030h		;78c5
	ld b,008h		;78c8
L_78CA:
	ld (iy+007h),000h		;78ca   ; IY +0x07 estado (bit 7: ya preparado)
	ld a,r		;78ce
	and 00fh		;78d0
	ld (iy+01bh),a		;78d2
	ld (iy+000h),04ah		;78d5   ; IY +0x00 tipo
	add iy,de		;78d9
	djnz L_78CA		;78db
	ld a,037h		;78dd
	jp sonido		;78df   ; sonido 0x37
L_78E2:
	ld (ix+003h),0c0h		;78e2   ; +0x03 patron del sprite
	ld (ix+029h),003h		;78e6   ; +0x29 forma de choque
	ld (ix+019h),000h		;78ea   ; +0x19 sprites que gasta
	ld (ix+01dh),020h		;78ee
	ld bc,00927h		;78f2
	ld de,0280eh		;78f5
	call pon_vida		;78f8   ; pon_vida: +0x20 = B
	set 7,(ix+007h)		;78fb   ; +0x07 estado (bit 7: ya preparado)
	ret			;78ff
L_7900:
	bit 7,(ix+007h)		;7900   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7911		;7904
	ld a,(ix+004h)		;7906   ; +0x04 color del sprite
	xor 002h		;7909
	ld (ix+004h),a		;790b   ; +0x04 color del sprite
	jp bala_escudo_1		;790e   ; bala_escudo_1: una bala
L_7911:
	ld (ix+021h),002h		;7911   ; +0x21 dano que hace
	ld (ix+009h),003h		;7915   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+008h),003h		;7919   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),020h		;791d   ; +0x03 patron del sprite
	ld (ix+004h),008h		;7921   ; +0x04 color del sprite
	ld (ix+018h),000h		;7925   ; +0x18 dano recibido
	ld (ix+019h),001h		;7929   ; +0x19 sprites que gasta
	ld (ix+029h),007h		;792d   ; +0x29 forma de choque
	call velocidad_al_jugador		;7931   ; velocidad_al_jugador: la velocidad hacia Kelesis
	set 7,(ix+007h)		;7934   ; +0x07 estado (bit 7: ya preparado)
	ret			;7938
L_7939:
	bit 7,(ix+007h)		;7939   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_794A		;793d
	ld a,(ix+004h)		;793f   ; +0x04 color del sprite
	xor 005h		;7942
	ld (ix+004h),a		;7944   ; +0x04 color del sprite
	jp bala_escudo_2		;7947   ; bala_escudo_2: igual, solo la para el escudo 2 o 3
L_794A:
	ld (ix+021h),004h		;794a   ; +0x21 dano que hace
	ld (ix+009h),002h		;794e   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+008h),003h		;7952   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),024h		;7956   ; +0x03 patron del sprite
	ld (ix+004h),004h		;795a   ; +0x04 color del sprite
	ld (ix+018h),000h		;795e   ; +0x18 dano recibido
	ld (ix+019h),001h		;7962   ; +0x19 sprites que gasta
	ld (ix+029h),008h		;7966   ; +0x29 forma de choque
	call velocidad_al_jugador		;796a   ; velocidad_al_jugador: la velocidad hacia Kelesis
	set 7,(ix+007h)		;796d   ; +0x07 estado (bit 7: ya preparado)
	ret			;7971
L_7972:
	bit 7,(ix+007h)		;7972   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_797B		;7976
	jp bala_escudo_1		;7978   ; bala_escudo_1: una bala
L_797B:
	ld (ix+021h),008h		;797b   ; +0x21 dano que hace
	ld (ix+009h),002h		;797f   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+008h),003h		;7983   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),028h		;7987   ; +0x03 patron del sprite
	ld (ix+004h),001h		;798b   ; +0x04 color del sprite
	ld (ix+018h),000h		;798f   ; +0x18 dano recibido
	ld (ix+019h),001h		;7993   ; +0x19 sprites que gasta
	ld (ix+029h),006h		;7997   ; +0x29 forma de choque
	call velocidad_al_jugador		;799b   ; velocidad_al_jugador: la velocidad hacia Kelesis
	set 7,(ix+007h)		;799e   ; +0x07 estado (bit 7: ya preparado)
	ret			;79a2
L_79A3:
	bit 7,(ix+007h)		;79a3   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_79AC		;79a7
	jp bala_escudo_2		;79a9   ; bala_escudo_2: igual, solo la para el escudo 2 o 3
L_79AC:
	ld (ix+021h),008h		;79ac   ; +0x21 dano que hace
	ld (ix+009h),004h		;79b0   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+008h),003h		;79b4   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+004h),001h		;79b8   ; +0x04 color del sprite
	ld (ix+019h),001h		;79bc   ; +0x19 sprites que gasta
	ld (ix+018h),000h		;79c0   ; +0x18 dano recibido
	ld a,(ix+01ch)		;79c4
	add a,a			;79c7   ; * 4
	add a,a			;79c8
	ld e,a			;79c9
	add a,040h		;79ca
	ld (ix+003h),a		;79cc   ; +0x03 patron del sprite
	ld (ix+029h),003h		;79cf   ; +0x29 forma de choque
	call velocidad		;79d3   ; velocidad: E = direccion
	set 7,(ix+007h)		;79d6   ; +0x07 estado (bit 7: ya preparado)
	ret			;79da
L_79DB:
	bit 7,(ix+007h)		;79db   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_79E4		;79df
	jp bala_escudo_2		;79e1   ; bala_escudo_2: igual, solo la para el escudo 2 o 3
L_79E4:
	ld (ix+021h),008h		;79e4   ; +0x21 dano que hace
	ld (ix+009h),003h		;79e8   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+008h),007h		;79ec   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),034h		;79f0   ; +0x03 patron del sprite
	ld (ix+004h),001h		;79f4   ; +0x04 color del sprite
	ld (ix+018h),000h		;79f8   ; +0x18 dano recibido
	ld (ix+012h),024h		;79fc   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),07ah		;7a00   ; +0x13 tabla de animacion (alta)
	ld (ix+011h),008h		;7a04   ; +0x11 fin de la animacion
	ld (ix+010h),000h		;7a08   ; +0x10 paso de la animacion
	ld (ix+00eh),001h		;7a0c   ; +0x0E cuenta de la animacion
	ld (ix+00fh),004h		;7a10   ; +0x0F cuadros por paso de animacion
	ld (ix+019h),001h		;7a14   ; +0x19 sprites que gasta
	ld (ix+029h),006h		;7a18   ; +0x29 forma de choque
	call velocidad_al_jugador		;7a1c   ; velocidad_al_jugador: la velocidad hacia Kelesis
	set 7,(ix+007h)		;7a1f   ; +0x07 estado (bit 7: ya preparado)
	ret			;7a23

; ----------------------------------------------------------------------
; DATOS anim_7A24: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:79FC
;   0x7a24..0x7a2c  (8 bytes)
DATA_anim_7A24:
	defb 030h,001h	; 7a24
	defb 034h,001h	; 7a26
	defb 038h,001h	; 7a28
	defb 03ch,001h	; 7a2a

; ======================================================================
; CODIGO 0x7a2c..0x7a99  (109 bytes)
; ======================================================================


L_7A2C:
	bit 7,(ix+007h)		;7a2c   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7A43		;7a30
	dec (ix+01bh)		;7a32
	jp z,quita		;7a35   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
	call bala_escudo_2		;7a38   ; bala_escudo_2: igual, solo la para el escudo 2 o 3
	ld a,(ix+018h)		;7a3b   ; +0x18 dano recibido
	or a			;7a3e
	ret z			;7a3f
	jp quita		;7a40   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
L_7A43:
	ld (ix+021h),010h		;7a43   ; +0x21 dano que hace
	ld (ix+008h),004h		;7a47   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+018h),000h		;7a4b   ; +0x18 dano recibido
	ld (ix+019h),001h		;7a4f   ; +0x19 sprites que gasta
	ld (ix+00eh),001h		;7a53   ; +0x0E cuenta de la animacion
	ld (ix+00fh),004h		;7a57   ; +0x0F cuadros por paso de animacion
	ld (ix+010h),000h		;7a5b   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;7a5f   ; +0x11 fin de la animacion
	ld a,(ix+01ch)		;7a63
	cp 001h		;7a66
	jr nz,L_7A7C		;7a68
	ld (ix+012h),099h		;7a6a   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),07ah		;7a6e   ; +0x13 tabla de animacion (alta)
	ld a,(ix+001h)		;7a72   ; +0x01 Y
	add a,010h		;7a75
	ld (ix+001h),a		;7a77   ; +0x01 Y
	jr L_7A8C		;7a7a
L_7A7C:
	ld (ix+012h),09dh		;7a7c   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),07ah		;7a80   ; +0x13 tabla de animacion (alta)
	ld a,(ix+001h)		;7a84   ; +0x01 Y
	add a,0f0h		;7a87
	ld (ix+001h),a		;7a89   ; +0x01 Y
L_7A8C:
	ld (ix+01bh),020h		;7a8c
	set 7,(ix+007h)		;7a90   ; +0x07 estado (bit 7: ya preparado)
	ld (ix+029h),002h		;7a94   ; +0x29 forma de choque
	ret			;7a98

; ----------------------------------------------------------------------
; DATOS anim_7A99: animaciones (parejas patron, color) que ponen en
;   +0x12/+0x13 b7:7A6A, b7:7A7C
;   0x7a99..0x7aa1  (8 bytes)
DATA_anim_7A99:
	defb 050h,00ah	; 7a99
	defb 054h,008h	; 7a9b
	defb 058h,00ah	; 7a9d
	defb 05ch,008h	; 7a9f

; ======================================================================
; CODIGO 0x7aa1..0x7f03  (1122 bytes)
; ======================================================================


L_7AA1:
	bit 7,(ix+007h)		;7aa1   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7AAA		;7aa5
	jp bala_escudo_2		;7aa7   ; bala_escudo_2: igual, solo la para el escudo 2 o 3
L_7AAA:
	ld (ix+021h),010h		;7aaa   ; +0x21 dano que hace
	ld (ix+009h),005h		;7aae   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+008h),003h		;7ab2   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),02ch		;7ab6   ; +0x03 patron del sprite
	ld (ix+004h),00fh		;7aba   ; +0x04 color del sprite
	ld (ix+019h),001h		;7abe   ; +0x19 sprites que gasta
	ld (ix+018h),000h		;7ac2   ; +0x18 dano recibido
	ld a,(ix+01ch)		;7ac6
	add a,a			;7ac9   ; * 4
	add a,a			;7aca
	ld e,a			;7acb
	call velocidad		;7acc   ; velocidad: E = direccion
	ld (ix+029h),006h		;7acf   ; +0x29 forma de choque
	set 7,(ix+007h)		;7ad3   ; +0x07 estado (bit 7: ya preparado)
	ret			;7ad7
L_7AD8:
	bit 7,(ix+007h)		;7ad8   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7AE8		;7adc
	ld a,r		;7ade
	and 00eh		;7ae0
	ld (ix+004h),a		;7ae2   ; +0x04 color del sprite
	jp bala_escudo_2		;7ae5   ; bala_escudo_2: igual, solo la para el escudo 2 o 3
L_7AE8:
	ld a,(ix+001h)		;7ae8   ; +0x01 Y
	add a,008h		;7aeb
	ld (ix+001h),a		;7aed   ; +0x01 Y
	ld a,(ix+002h)		;7af0   ; +0x02 X
	add a,018h		;7af3
	ld (ix+002h),a		;7af5   ; +0x02 X
L_7AF8:
	ld (ix+021h),002h		;7af8   ; +0x21 dano que hace
	ld (ix+009h),003h		;7afc   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+008h),003h		;7b00   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),078h		;7b04   ; +0x03 patron del sprite
	ld (ix+004h),00fh		;7b08   ; +0x04 color del sprite
	ld (ix+018h),000h		;7b0c   ; +0x18 dano recibido
	ld (ix+019h),001h		;7b10   ; +0x19 sprites que gasta
	ld (ix+029h),006h		;7b14   ; +0x29 forma de choque
	call velocidad_al_jugador		;7b18   ; velocidad_al_jugador: la velocidad hacia Kelesis
	set 7,(ix+007h)		;7b1b   ; +0x07 estado (bit 7: ya preparado)
	ret			;7b1f
L_7B20:
	bit 7,(ix+007h)		;7b20   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7B42		;7b24
	call mueve		;7b26   ; mueve: segun los bits de +8
	bit 7,(ix+00ah)		;7b29   ; +0x0A velocidad Y (alta)
	jp nz,quita		;7b2d   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
	ld a,(ix+004h)		;7b30   ; +0x04 color del sprite
	xor 002h		;7b33
	ld (ix+004h),a		;7b35   ; +0x04 color del sprite
	call sprite		;7b38   ; sprite: un sprite del objeto
	call L_59F3		;7b3b
	ret nc			;7b3e
	jp rebota		;7b3f   ; rebota: +0x18 = 0
L_7B42:
	ld (ix+021h),003h		;7b42   ; +0x21 dano que hace
	ld (ix+008h),009h		;7b46   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),07ch		;7b4a   ; +0x03 patron del sprite
	ld (ix+004h),008h		;7b4e   ; +0x04 color del sprite
	ld (ix+018h),000h		;7b52   ; +0x18 dano recibido
	ld (ix+019h),001h		;7b56   ; +0x19 sprites que gasta
	ld (ix+014h),000h		;7b5a   ; +0x14 destino Y
	ld (ix+00ah),004h		;7b5e   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),000h		;7b62   ; +0x0B velocidad Y (baja)
	ld (ix+016h),010h		;7b66   ; +0x16 aceleracion Y
	ld (ix+009h),001h		;7b6a   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+029h),003h		;7b6e   ; +0x29 forma de choque
	set 7,(ix+007h)		;7b72   ; +0x07 estado (bit 7: ya preparado)
	ret			;7b76
L_7B77:
	ld (ix+000h),032h		;7b77   ; +0x00 tipo
	ld a,(ix+001h)		;7b7b   ; +0x01 Y
	add a,018h		;7b7e
	ld (ix+001h),a		;7b80   ; +0x01 Y
	ld a,(ix+002h)		;7b83   ; +0x02 X
	add a,038h		;7b86
	ld (ix+002h),a		;7b88   ; +0x02 X
	jp L_7AF8		;7b8b
L_7B8E:
	ld (ix+000h),032h		;7b8e   ; +0x00 tipo
	jp L_7AF8		;7b92
L_7B95:
	bit 7,(ix+007h)		;7b95   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7BB7		;7b99
	ld a,(ix+01bh)		;7b9b
	or a			;7b9e
	jr z,L_7BAB		;7b9f
	dec (ix+01bh)		;7ba1
	jr nz,L_7BAE		;7ba4
	ld a,034h		;7ba6
	call L_404C		;7ba8   ; sonido 0x34
L_7BAB:
	call mueve		;7bab   ; mueve: segun los bits de +8
L_7BAE:
	call sprite		;7bae   ; sprite: un sprite del objeto
	call sprite_sombra_a		;7bb1   ; sprite_sombra_a: igual con color 0x0A
	jp choca_jugador		;7bb4   ; choca_jugador: choque con Kelesis
L_7BB7:
	ld a,(ix+001h)		;7bb7   ; +0x01 Y
	add a,020h		;7bba
	ld (ix+001h),a		;7bbc   ; +0x01 Y
	ld a,(ix+002h)		;7bbf   ; +0x02 X
	and 0f8h		;7bc2
	add a,004h		;7bc4
	ld (ix+002h),a		;7bc6   ; +0x02 X
	ld (ix+01bh),020h		;7bc9
	ld (ix+003h),080h		;7bcd   ; +0x03 patron del sprite
	ld (ix+004h),006h		;7bd1   ; +0x04 color del sprite
	ld (ix+009h),002h		;7bd5   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+008h),003h		;7bd9   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+019h),001h		;7bdd   ; +0x19 sprites que gasta
	call velocidad_al_jugador		;7be1   ; velocidad_al_jugador: la velocidad hacia Kelesis
	ld (ix+029h),002h		;7be4   ; +0x29 forma de choque
	set 7,(ix+007h)		;7be8   ; +0x07 estado (bit 7: ya preparado)
	ret			;7bec
L_7BED:
	bit 7,(ix+007h)		;7bed   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7BFF		;7bf1
	call mueve		;7bf3   ; mueve: segun los bits de +8
	call sprite		;7bf6   ; sprite: un sprite del objeto
	call sprite_sombra_a		;7bf9   ; sprite_sombra_a: igual con color 0x0A
	jp choca_jugador		;7bfc   ; choca_jugador: choque con Kelesis
L_7BFF:
	ld a,(ix+001h)		;7bff   ; +0x01 Y
	and 0f8h		;7c02
	add a,020h		;7c04
	ld (ix+001h),a		;7c06   ; +0x01 Y
	ld a,(ix+002h)		;7c09   ; +0x02 X
	and 0f8h		;7c0c
	add a,004h		;7c0e
	ld (ix+002h),a		;7c10   ; +0x02 X
	ld (ix+021h),008h		;7c13   ; +0x21 dano que hace
	ld (ix+009h),002h		;7c17   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+008h),003h		;7c1b   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),088h		;7c1f   ; +0x03 patron del sprite
	ld (ix+004h),008h		;7c23   ; +0x04 color del sprite
	ld (ix+019h),001h		;7c27   ; +0x19 sprites que gasta
	ld (ix+018h),000h		;7c2b   ; +0x18 dano recibido
	ld (ix+029h),006h		;7c2f   ; +0x29 forma de choque
	ld a,(ix+01ch)		;7c33
	and 00fh		;7c36
	ld e,a			;7c38
	call velocidad		;7c39   ; velocidad: E = direccion
	set 7,(ix+007h)		;7c3c   ; +0x07 estado (bit 7: ya preparado)
	ret			;7c40
L_7C41:
	bit 7,(ix+007h)		;7c41   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7C7B		;7c45
	ld a,(ix+01bh)		;7c47
	or a			;7c4a
	jr z,L_7C66		;7c4b
	dec (ix+01bh)		;7c4d
	jr nz,L_7C5A		;7c50
	ld (ix+014h),068h		;7c52   ; +0x14 destino Y
	ld (ix+015h),000h		;7c56   ; +0x15 destino X
L_7C5A:
	ld a,(0d001h)		;7c5a   ; 0xD001 Y de Kelesis
	ld (ix+014h),a		;7c5d   ; +0x14 destino Y
	ld a,(0d002h)		;7c60   ; 0xD002 X de Kelesis
	ld (ix+015h),a		;7c63   ; +0x15 destino X
L_7C66:
	call mueve		;7c66   ; mueve: segun los bits de +8
	call sprite		;7c69   ; sprite: un sprite del objeto
	call sprite_sombra_a		;7c6c   ; sprite_sombra_a: igual con color 0x0A
	call choca_espada		;7c6f   ; choca_espada: choque con Kelesis
	ret nc			;7c72
	ld a,028h		;7c73
	call L_404C		;7c75   ; sonido 0x28
	jp quita		;7c78   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
L_7C7B:
	ld a,(ix+001h)		;7c7b   ; +0x01 Y
	and 0f8h		;7c7e
	add a,020h		;7c80
	ld (ix+001h),a		;7c82   ; +0x01 Y
	ld a,(ix+002h)		;7c85   ; +0x02 X
	and 0f8h		;7c88
	add a,008h		;7c8a
	ld (ix+002h),a		;7c8c   ; +0x02 X
	ld (ix+021h),008h		;7c8f   ; +0x21 dano que hace
	ld (ix+009h),002h		;7c93   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+008h),01bh		;7c97   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),090h		;7c9b   ; +0x03 patron del sprite
	ld (ix+004h),00fh		;7c9f   ; +0x04 color del sprite
	ld (ix+019h),001h		;7ca3   ; +0x19 sprites que gasta
	ld (ix+018h),000h		;7ca7   ; +0x18 dano recibido
	ld (ix+01bh),0ffh		;7cab
	ld (ix+016h),008h		;7caf   ; +0x16 aceleracion Y
	ld (ix+017h),008h		;7cb3   ; +0x17 aceleracion X
	ld a,r		;7cb7
	and 00fh		;7cb9
	ld e,a			;7cbb
	call velocidad		;7cbc   ; velocidad: E = direccion
	ld (ix+029h),001h		;7cbf   ; +0x29 forma de choque
	set 7,(ix+007h)		;7cc3   ; +0x07 estado (bit 7: ya preparado)
	ret			;7cc7
L_7CC8:
	bit 7,(ix+007h)		;7cc8   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7CDE		;7ccc
	ld a,r		;7cce
	and 00eh		;7cd0
	ld (ix+004h),a		;7cd2   ; +0x04 color del sprite
	call mueve		;7cd5   ; mueve: segun los bits de +8
	call sprite		;7cd8   ; sprite: un sprite del objeto
	jp choca_jugador		;7cdb   ; choca_jugador: choque con Kelesis
L_7CDE:
	ld a,(ix+001h)		;7cde   ; +0x01 Y
	and 0f8h		;7ce1
	add a,020h		;7ce3
	ld (ix+001h),a		;7ce5   ; +0x01 Y
	ld a,(ix+002h)		;7ce8   ; +0x02 X
	and 0f8h		;7ceb
	add a,008h		;7ced
	ld (ix+002h),a		;7cef   ; +0x02 X
	ld (ix+008h),001h		;7cf2   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),098h		;7cf6   ; +0x03 patron del sprite
	ld (ix+00ah),003h		;7cfa   ; +0x0A velocidad Y (alta)
	ld (ix+019h),001h		;7cfe   ; +0x19 sprites que gasta
	ld (ix+029h),002h		;7d02   ; +0x29 forma de choque
	set 7,(ix+007h)		;7d06   ; +0x07 estado (bit 7: ya preparado)
	ld a,040h		;7d0a
	jp sonido		;7d0c   ; sonido 0x40
L_7D0F:
	bit 7,(ix+007h)		;7d0f   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7D57		;7d13
	dec (ix+01dh)		;7d15
	jp z,quita		;7d18   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
	ld a,r		;7d1b
	and 00eh		;7d1d
	ld (ix+004h),a		;7d1f   ; +0x04 color del sprite
	dec (ix+01bh)		;7d22
	jr nz,L_7D45		;7d25
	ld (ix+01bh),00ch		;7d27
	call hacia_jugador		;7d2b   ; hacia_jugador: E = la direccion
	ld a,(ix+01ch)		;7d2e
	and 00fh		;7d31
	cp e			;7d33
	jr z,L_7D45		;7d34
	sub e			;7d36
	and 00fh		;7d37
	cp 008h		;7d39
	jr c,L_7D42		;7d3b
	inc (ix+01ch)		;7d3d
	jr L_7D45		;7d40
L_7D42:
	dec (ix+01ch)		;7d42
L_7D45:
	ld a,(ix+01ch)		;7d45
	and 00fh		;7d48
	ld e,a			;7d4a
	call velocidad		;7d4b   ; velocidad: E = direccion
	call mueve		;7d4e   ; mueve: segun los bits de +8
	call sprite		;7d51   ; sprite: un sprite del objeto
	jp choca_jugador		;7d54   ; choca_jugador: choque con Kelesis
L_7D57:
	ld a,(ix+001h)		;7d57   ; +0x01 Y
	and 0f8h		;7d5a
	add a,020h		;7d5c
	ld (ix+001h),a		;7d5e   ; +0x01 Y
	ld a,(ix+002h)		;7d61   ; +0x02 X
	and 0f8h		;7d64
	add a,010h		;7d66
	ld (ix+002h),a		;7d68   ; +0x02 X
	ld (ix+003h),0ach		;7d6b   ; +0x03 patron del sprite
	ld (ix+009h),001h		;7d6f   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+01bh),00ch		;7d73
	ld a,r		;7d77
	and 00fh		;7d79
	ld (ix+01ch),a		;7d7b
	ld (ix+01dh),000h		;7d7e
	ld (ix+008h),003h		;7d82   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+019h),001h		;7d86   ; +0x19 sprites que gasta
	ld (ix+029h),006h		;7d8a   ; +0x29 forma de choque
	ld (ix+021h),001h		;7d8e   ; +0x21 dano que hace
	set 7,(ix+007h)		;7d92   ; +0x07 estado (bit 7: ya preparado)
	ret			;7d96
L_7D97:
	bit 7,(ix+007h)		;7d97   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7DBA		;7d9b
	dec (ix+01bh)		;7d9d
	jr nz,L_7DAE		;7da0
	ld (ix+008h),001h		;7da2   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+00bh),000h		;7da6   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),002h		;7daa   ; +0x0A velocidad Y (alta)
L_7DAE:
	call mueve		;7dae   ; mueve: segun los bits de +8
	call sprite		;7db1   ; sprite: un sprite del objeto
	call sprite_sombra_a		;7db4   ; sprite_sombra_a: igual con color 0x0A
	jp choca_jugador		;7db7   ; choca_jugador: choque con Kelesis
L_7DBA:
	ld a,033h		;7dba
	call sonido		;7dbc   ; sonido 0x33
	ld a,(ix+001h)		;7dbf   ; +0x01 Y
	and 0f8h		;7dc2
	add a,028h		;7dc4
	ld (ix+001h),a		;7dc6   ; +0x01 Y
	ld a,(ix+002h)		;7dc9   ; +0x02 X
	and 0f8h		;7dcc
	add a,014h		;7dce
	ld (ix+002h),a		;7dd0   ; +0x02 X
	ld (ix+01bh),040h		;7dd3
	ld (ix+003h),09ch		;7dd7   ; +0x03 patron del sprite
	ld (ix+004h),008h		;7ddb   ; +0x04 color del sprite
	ld (ix+008h),000h		;7ddf   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+019h),001h		;7de3   ; +0x19 sprites que gasta
	ld (ix+029h),003h		;7de7   ; +0x29 forma de choque
	ld a,047h		;7deb
	call hijo		;7ded   ; hijo: A = tipo
	set 7,(ix+007h)		;7df0   ; +0x07 estado (bit 7: ya preparado)
	ret			;7df4
L_7DF5:
	bit 7,(ix+007h)		;7df5   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7E3D		;7df9
	bit 0,(ix+01ch)		;7dfb
	jr z,L_7E23		;7dff
	call mueve		;7e01   ; mueve: segun los bits de +8
	dec (ix+01bh)		;7e04
	jr nz,L_7E34		;7e07
	ld (ix+008h),000h		;7e09   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+01ch),000h		;7e0d
	ld (ix+01bh),040h		;7e11
	ld a,(ix+001h)		;7e15   ; +0x01 Y
	cp 0c0h		;7e18
	jr nc,L_7E34		;7e1a
	ld a,047h		;7e1c
	call hijo		;7e1e   ; hijo: A = tipo
	jr L_7E34		;7e21
L_7E23:
	dec (ix+01bh)		;7e23
	jp z,quita		;7e26   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
	ld a,(ix+01bh)		;7e29
	cp 016h		;7e2c
	jr nz,L_7E34		;7e2e
	ld (ix+008h),001h		;7e30   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
L_7E34:
	call sprite		;7e34   ; sprite: un sprite del objeto
	call sprite_sombra_a		;7e37   ; sprite_sombra_a: igual con color 0x0A
	jp choca_jugador		;7e3a   ; choca_jugador: choque con Kelesis
L_7E3D:
	ld (ix+008h),001h		;7e3d   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+00ah),002h		;7e41   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),000h		;7e45   ; +0x0B velocidad Y (baja)
	ld (ix+019h),001h		;7e49   ; +0x19 sprites que gasta
	ld (ix+003h),0a4h		;7e4d   ; +0x03 patron del sprite
	ld (ix+004h),008h		;7e51   ; +0x04 color del sprite
	ld (ix+01bh),008h		;7e55
	ld (ix+01ch),001h		;7e59
	ld (ix+029h),000h		;7e5d   ; +0x29 forma de choque
	set 7,(ix+007h)		;7e61   ; +0x07 estado (bit 7: ya preparado)
	ret			;7e65
L_7E66:
	bit 7,(ix+007h)		;7e66   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7E7D		;7e6a
	ld a,(ix+004h)		;7e6c   ; +0x04 color del sprite
	xor 002h		;7e6f
	ld (ix+004h),a		;7e71   ; +0x04 color del sprite
	call mueve		;7e74   ; mueve: segun los bits de +8
	call sprite		;7e77   ; sprite: un sprite del objeto
	jp golpe		;7e7a   ; golpe: si le da la espada
L_7E7D:
	ld (ix+003h),0c4h		;7e7d   ; +0x03 patron del sprite
	ld (ix+009h),003h		;7e81   ; +0x09 pasos de aceleracion por cuadro
	ld a,r		;7e85
	and 01fh		;7e87
	add a,0f1h		;7e89
	add a,(ix+001h)		;7e8b   ; +0x01 Y
	ld (ix+001h),a		;7e8e   ; +0x01 Y
	ld (ix+008h),003h		;7e91   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+019h),001h		;7e95   ; +0x19 sprites que gasta
	ld (ix+029h),002h		;7e99   ; +0x29 forma de choque
	ld (ix+021h),006h		;7e9d   ; +0x21 dano que hace
	set 7,(ix+007h)		;7ea1   ; +0x07 estado (bit 7: ya preparado)
	ld bc,0060dh		;7ea5
	ld de,0010ah		;7ea8
	jp velocidad_al_jugador		;7eab   ; velocidad_al_jugador: la velocidad hacia Kelesis
L_7EAE:
	bit 7,(ix+007h)		;7eae   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_7EC5		;7eb2
	ld a,(ix+004h)		;7eb4   ; +0x04 color del sprite
	xor 00bh		;7eb7
	ld (ix+004h),a		;7eb9   ; +0x04 color del sprite
	call mueve		;7ebc   ; mueve: segun los bits de +8
	call sprite		;7ebf   ; sprite: un sprite del objeto
	jp choca_jugador		;7ec2   ; choca_jugador: choque con Kelesis
L_7EC5:
	ld a,(ix+001h)		;7ec5   ; +0x01 Y
	and 0f8h		;7ec8
	add a,018h		;7eca
	ld (ix+001h),a		;7ecc   ; +0x01 Y
	ld a,(ix+002h)		;7ecf   ; +0x02 X
	and 0f8h		;7ed2
	add a,004h		;7ed4
	ld (ix+002h),a		;7ed6   ; +0x02 X
	ld (ix+021h),008h		;7ed9   ; +0x21 dano que hace
	ld (ix+008h),003h		;7edd   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),08ch		;7ee1   ; +0x03 patron del sprite
	ld (ix+004h),008h		;7ee5   ; +0x04 color del sprite
	ld (ix+019h),001h		;7ee9   ; +0x19 sprites que gasta
	ld (ix+018h),000h		;7eed   ; +0x18 dano recibido
	ld (ix+029h),006h		;7ef1   ; +0x29 forma de choque
	ld a,(ix+01ch)		;7ef5
	ld (ix+009h),a		;7ef8   ; +0x09 pasos de aceleracion por cuadro
	call velocidad_al_jugador		;7efb   ; velocidad_al_jugador: la velocidad hacia Kelesis
	set 7,(ix+007h)		;7efe   ; +0x07 estado (bit 7: ya preparado)
	ret			;7f02

; ----------------------------------------------------------------------
; DATOS tipos: LA TABLA DE TIPOS DE OBJETO: la rutina de cada uno de los 109
;   tipos (b7:535D); despues, relleno 0xFF
;   0x7f03..0x8000  (253 bytes)
DATA_tipos:
	defw 0535dh,058f1h,058f6h,05ad7h	; 7f03  -> mueve_objetos b4_05 b4_06 aparece
	defw 06015h,05b4fh,0609fh,06112h	; 7f0b  -> tipo_04 muere tipo_06 L_6112
	defw 0617bh,06226h,0628ah,06315h	; 7f13  -> L_617B L_6226 L_628A L_6315
	defw 0638dh,06434h,064d6h,065bch	; 7f1b  -> L_638D L_6434 L_64D6 L_65BC
	defw 06669h,06724h,067c9h,06864h	; 7f23  -> L_6669 L_6724 L_67C9 L_6864
	defw 07900h,05c59h,07939h,07972h	; 7f2b  -> L_7900 tipo_15 L_7939 L_7972
	defw 079a3h,079dbh,07a2ch,07aa1h	; 7f33  -> L_79A3 L_79DB L_7A2C L_7AA1
	defw 058fbh,05900h,05905h,0590ah	; 7f3b  -> b4_07 b4_08 b4_09 b4_0a
	defw 05e96h,05e96h,05e96h,05e96h	; 7f43  -> jefe jefe jefe jefe
	defw 05e96h,05e96h,05e96h,05e96h	; 7f4b  -> jefe jefe jefe jefe
	defw 0590fh,05914h,069fdh,06a79h	; 7f53  -> b4_0b b4_0c L_69FD L_6A79
	defw 06ae1h,06b7bh,06bf1h,06d44h	; 7f5b  -> L_6AE1 L_6B7B L_6BF1 L_6D44
	defw 06eb2h,06f02h,07ad8h,07b20h	; 7f63  -> L_6EB2 L_6F02 L_7AD8 L_7B20
	defw 07b77h,07045h,0714fh,0725eh	; 7f6b  -> L_7B77 L_7045 L_714F L_725E
	defw 072c8h,073c7h,074bah,075efh	; 7f73  -> L_72C8 L_73C7 L_74BA L_75EF
	defw 076a4h,07728h,0785dh,07891h	; 7f7b  -> L_76A4 L_7728 L_785D L_7891
	defw 05c65h,07b95h,07bedh,07c41h	; 7f83  -> tipo_40 L_7B95 L_7BED L_7C41
	defw 07cc8h,07d0fh,07d97h,07df5h	; 7f8b  -> L_7CC8 L_7D0F L_7D97 L_7DF5
	defw 05d2dh,05d83h,05de2h,06937h	; 7f93  -> tipo_48 tipo_49 tipo_4a L_6937
	defw 06940h,06949h,06952h,0695bh	; 7f9b  -> L_6940 L_6949 L_6952 L_695B
	defw 06964h,0696dh,06976h,0697fh	; 7fa3  -> L_6964 L_696D L_6976 L_697F
	defw 06988h,06991h,0699ah,069a3h	; 7fab  -> L_6988 L_6991 L_699A L_69A3
	defw 069ach,069b5h,069beh,069c7h	; 7fb3  -> L_69AC L_69B5 L_69BE L_69C7
	defw 069d0h,069d9h,069e2h,069ebh	; 7fbb  -> L_69D0 L_69D9 L_69E2 L_69EB
	defw 069f4h,05dfdh,07e66h,07b8eh	; 7fc3  -> L_69F4 tipo_61 L_7E66 L_7B8E
	defw 07eaeh,05e9eh,05f64h,05e88h	; 7fcb  -> L_7EAE tipo_65 tipo_66 tipo_67
	defw 05fc0h,05fc5h,05fcah,05fcfh	; 7fd3  -> tipo_68 tipo_69 tipo_6a tipo_6b
	defw 05fd4h,0ffffh,0ffffh,0ffffh	; 7fdb  -> tipo_6c 0xffff 0xffff 0xffff
	defw 0ffffh,0ffffh,0ffffh,0ffffh	; 7fe3
	defw 0ffffh,0ffffh,0ffffh,0ffffh	; 7feb
	defw 0ffffh,0ffffh,0ffffh,0ffffh	; 7ff3
	defw 0ffffh,0ffffh	; 7ffb
	defb 0ffh	; 7fff
