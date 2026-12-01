; ==========================================================================
; GOLVELLIUS - Compile (1987) - MSX1 - MegaROM de 128 KB (ASCII 16 KB) - banco 4
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS funciones: las 29 funciones del banco 4 (el trampolin las llama con A
;   = 0x80 + n)
;   0x8000..0x803a  (58 bytes)

; ----------------------------------------------------------------------
; ===== el banco 4: la tabla de funciones (29), Kelesis, la sala de cada pantalla, los textos y los sucesos =====
; ----------------------------------------------------------------------
DATA_funciones:
	defw 091efh,08314h,09088h,09f78h,0a001h,09d69h,0a04ah,0a291h	; 8000
	defw 0a573h,0a5aah,0a783h,0a786h,0ac1bh,0a52eh,0805dh,0ad22h	; 8010
	defw 0ad4ah,0ad8fh,0ad9fh,0b0a7h,0b5c7h,0b2e7h,0b4e7h,080d8h	; 8020
	defw 09cf1h,09a5bh,0b7d2h,0b7a7h,0a4edh	; 8030

; ======================================================================
; CODIGO 0x803a..0x8142  (264 bytes)
; ======================================================================


dir_casilla:		; HL = 0x3800 + (A / 12) * 0x40 + (A % 12) * 2: la VRAM de la casilla A de la pantalla (12x12 de 2x2)
	ld hl,03800h		;803a
	ld de,00040h		;803d
L_8040:
	cp 00ch		;8040   ; A / 12 filas de casillas...
	jr c,L_8049		;8042
	sub 00ch		;8044
	add hl,de			;8046   ; ...0x40 bytes cada una
	jr L_8040		;8047
L_8049:
	add a,a			;8049   ; la columna * 2
	ld e,a			;804a   ; DE = A
	ld d,000h		;804b
	add hl,de			;804d
	ret			;804e
bucle_texto:		; (sin uso aparente: vuelve a si mismo) vector 0x4028, b4:80E3, b4:9BBB y la sala (b4:818E)
	call 04028h		;804f   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call letra		;8052   ; letra: el texto que se escribe solo
	call kelesis_casa		;8055   ; kelesis_casa: Kelesis dentro de una casa
	call sala		;8058   ; sala: la rutina de la clase de sala 0xE094
	jr bucle_texto		;805b
datos_pantalla:		; (funcion 0x0E) los 7 bytes de la pantalla 0xE043 (tabla b4:8C68, 6 por pantalla) a 0xE094-0xE09A; los dos enemigos de 0xE098/0xE099 a 0xE044/0xE045 (tipo) y su cuenta (b4:8142)
	ld a,(0e043h)		;805d   ; la pantalla...
	ld l,a			;8060   ; HL = A
	ld h,000h		;8061
	add hl,hl			;8063   ; ...por 6
	ld e,l			;8064   ; DE = pantalla * 2
	ld d,h			;8065
	add hl,hl			;8066   ; HL = pantalla * 4
	add hl,de			;8067   ; + pantalla * 2 = pantalla * 6
	ld de,08c68h		;8068   ; la tabla de las pantallas
	add hl,de			;806b
	ld de,0e094h		;806c   ; a 0xE094: sala, ?, suceso, texto, enemigo 1, enemigo 2, ?
	ld bc,00007h		;806f   ; 7 bytes
	ldir		;8072
	ld hl,0e098h		;8074   ; el enemigo 1 (0xE098)...
	ld de,0e044h		;8077   ; los tipos van a 0xE044 y 0xE045
	ld a,(hl)			;807a
	exx			;807b
	ld e,a			;807c   ; DE = A
	ld d,000h		;807d
	ld hl,08142h		;807f   ; ...su tipo en b4:8142...
	add hl,de			;8082
	ld a,(hl)			;8083
	exx			;8084
	ld (de),a			;8085   ; ...a 0xE044
	exx			;8086
	ld bc,00026h		;8087   ; ...y lo de b4:8168 a 0xE098
	add hl,bc			;808a
	ld a,(hl)			;808b
	exx			;808c
	ld (hl),a			;808d   ; al sprite
	inc hl			;808e
	inc de			;808f
	ld a,(hl)			;8090   ; el enemigo 2 (0xE099): tipo a 0xE045 y lo de b4:8168 a 0xE099
	exx			;8091
	ld e,a			;8092
	ld hl,08142h		;8093   ; la tabla de tipos
	add hl,de			;8096
	ld a,(hl)			;8097
	exx			;8098
	ld (de),a			;8099
	exx			;809a
	add hl,bc			;809b
	ld a,(hl)			;809c
	exx			;809d
	ld (hl),a			;809e
	ret			;809f
espejo_sprites:		; B sprites de 16x16 de DE a HL dados la vuelta de izquierda a derecha (las mitades cambiadas y cada byte al reves)
	push bc			;80a0
	push hl			;80a1
	push de			;80a2
	push hl			;80a3
	push de			;80a4
	ld bc,00010h		;80a5   ; la mitad derecha del original...
	add hl,bc			;80a8
	exx			;80a9
	ld b,010h		;80aa
	call bytes_al_reves		;80ac   ; ...a la izquierda del espejo, cada byte al reves
	pop hl			;80af
	ld bc,00010h		;80b0   ; la izquierda del original a la derecha
	add hl,bc			;80b3
	pop de			;80b4
	ex de,hl			;80b5
	exx			;80b6
	ld b,010h		;80b7
	call bytes_al_reves		;80b9   ; bytes_al_reves: B bytes de DE' a HL' con los bits al reves
	ld bc,00020h		;80bc   ; el sprite siguiente (32 bytes)
	pop hl			;80bf
	add hl,bc			;80c0
	ex de,hl			;80c1
	pop hl			;80c2
	add hl,bc			;80c3
	pop bc			;80c4
	djnz espejo_sprites		;80c5
	ret			;80c7
bytes_al_reves:		; B bytes de DE' a HL' con los bits al reves
	exx			;80c8
	ld a,(de)			;80c9
	ld b,008h		;80ca
L_80CC:
	rla			;80cc   ; los 8 bits, uno a uno, de A a C al reves
	rr c		;80cd
	djnz L_80CC		;80cf
	ld (hl),c			;80d1   ; al sprite: la Y
	inc hl			;80d2
	inc de			;80d3
	exx			;80d4
	djnz bytes_al_reves		;80d5
	ret			;80d7
espejos:		; (funcion 0x17) los 12 sprites de b4:ADA7 dados la vuelta en 0xD600
	ld hl,0d600h		;80d8
	ld de,0ada7h		;80db
	ld b,00ch		;80de
	jp espejo_sprites		;80e0   ; espejo_sprites: B sprites de 16x16 de DE a HL dados la vuelta de izquierda a derecha
letra:		; el texto que se escribe solo: cada 8 cuadros (0xE071) una letra de (0xE06F) en la VRAM (0xE072) con el sonido 0x2E; 0xFF salta de linea, 0 acaba (0xE074 = 1)
	ld a,(0e074h)		;80e3   ; 0xE074 distinto de 0: no hay texto
	or a			;80e6
	ret nz			;80e7
	ld hl,0e071h		;80e8   ; cada 8 cuadros
	dec (hl)			;80eb
	ret nz			;80ec
	ld (hl),008h		;80ed
	ld a,02eh		;80ef   ; el sonido de la letra
	call 0404ch		;80f1   ; sonido 0x2E
	ld hl,(0e06fh)		;80f4   ; la letra siguiente
	ld a,(hl)			;80f7
	inc hl			;80f8
	or a			;80f9   ; 0: se acabo
	jr z,L_8127		;80fa
	cp 0ffh		;80fc   ; 0xFF: linea nueva
	jr z,L_8116		;80fe
	ld (0e06fh),hl		;8100
	ld hl,(0e072h)		;8103   ; la posicion en la VRAM, y la siguiente
	inc hl			;8106
	ld (0e072h),hl		;8107
	dec hl			;810a
	ex af,af'			;810b
	call 04010h		;810c   ; sin interrupcion (0x4010), la letra, y con interrupcion (0x4019)
	ex af,af'			;810f
	call 0004dh		;8110   ; BIOS WRTVRM - Writes data in VRAM
	jp 04019h		;8113   ; vdp_con_irq: R1 = 0xE2
L_8116:
	ld (0e06fh),hl		;8116   ; linea nueva: 0x20 mas desde el principio de la de antes (0xE09B)
	ld hl,(0e09bh)		;8119
	ld de,00020h		;811c
	add hl,de			;811f
	ld (0e09bh),hl		;8120
	ld (0e072h),hl		;8123
	ret			;8126
L_8127:
	inc a			;8127   ; 0xE074 = 1: acabado
	ld (0e074h),a		;8128
	ret			;812b
empieza_texto:		; HL = el texto: 0xE074 = 0, la primera letra a los 0x20 cuadros, en la VRAM 0x3906
	ld (0e06fh),hl		;812c
	xor a			;812f   ; 0xE074 = 0: hay texto
	ld (0e074h),a		;8130
	ld a,020h		;8133   ; la primera letra a los 0x20 cuadros
	ld (0e071h),a		;8135
	ld hl,03906h		;8138   ; en la VRAM 0x3906 (fila 8, columna 6)...
	ld (0e09bh),hl		;813b   ; ...el principio de la linea, para saltar
	ld (0e072h),hl		;813e
	ret			;8141

; ----------------------------------------------------------------------
; DATOS tipo_enemigo: el tipo de objeto de cada clase de enemigo de las
;   pantallas (0xE098/0xE099 -> 0xE044/0xE045)
;   0x8142..0x8168  (38 bytes)
DATA_tipo_enemigo:
	defb 000h,004h,04bh,04ch,04dh,008h,04eh,010h,04fh,007h,050h,051h,00bh,052h,013h,053h	; 8142  ..KLM.N.O.PQ.R.S
	defb 009h,054h,055h,00fh,056h,057h,00dh,058h,00ah,059h,05ah,00eh,05bh,05ch,011h,006h	; 8152  .TU.VW.X.YZ.[\..
	defb 00ch,05dh,05eh,012h,05fh,060h	; 8162

; ----------------------------------------------------------------------
; DATOS cuenta_enemigo: el segundo valor de cada clase (a 0xE098/0xE099)
;   0x8168..0x818e  (38 bytes)
DATA_cuenta_enemigo:
	defb 000h,000h,000h,000h,000h,003h,003h,00bh,00bh,002h,002h,002h,006h,006h,00eh,00eh	; 8168  ................
	defb 004h,004h,004h,00ah,00ah,00ah,008h,008h,005h,005h,005h,009h,009h,009h,00ch,001h	; 8178  ................
	defb 007h,007h,007h,00dh,00dh,00dh	; 8188

; ======================================================================
; CODIGO 0x818e..0x8197  (9 bytes)
; ======================================================================


sala:		; la rutina de la clase de sala 0xE094 (tabla b4:819D)
	ld a,(0e094h)		;818e
	ld hl,0819dh		;8191
	jp 0401fh		;8194   ; despacha: salta a la palabra A de la tabla HL

; ----------------------------------------------------------------------
; DATOS enemigo_ixx: (b4:906F) seis valores por 0xE094
;   0x8197..0x819d  (6 bytes)
DATA_enemigo_ixx:
	defb 00eh,00bh,00fh,017h,01bh,000h	; 8197

; ----------------------------------------------------------------------
; DATOS salas: las 6 clases de sala: b4:81FA, 8278, 8240, 82B2, 81A9 (nada),
;   82B3
;   0x819d..0x81a9  (12 bytes)
DATA_salas:
	defw 081fah,08278h,08240h,082b2h,081a9h,082b3h	; 819d

; ======================================================================
; CODIGO 0x81a9..0x83a5  (508 bytes)
; ======================================================================


L_81A9:
	ret			;81a9
en_la_puerta:		; acarreo si IX esta en la caja de la puerta de arriba (Y alrededor de 0x70, X de 0x60)
	ld b,(ix+001h)		;81aa   ; +0x01 Y
	ld a,070h		;81ad
	cp b			;81af
	jr c,L_81B8		;81b0
	ld c,a			;81b2
	ld a,b			;81b3
	add a,00fh		;81b4
	jr L_81BB		;81b6
L_81B8:
	add a,007h		;81b8
	ld c,b			;81ba
L_81BB:
	cp c			;81bb   ; dentro en Y?
	ccf			;81bc
	ret nc			;81bd
	ld b,(ix+002h)		;81be   ; +0x02 X
	ld a,060h		;81c1   ; la X: entre 0x60 y X + 15
	cp b			;81c3
	jr c,L_81CC		;81c4
	ld c,a			;81c6
	ld a,b			;81c7
	add a,00fh		;81c8
	jr L_81CF		;81ca
L_81CC:
	add a,007h		;81cc
	ld c,b			;81ce
L_81CF:
	cp c			;81cf
	ccf			;81d0
	ret			;81d1
en_el_centro:		; acarreo si IX esta en la caja de (0x60, 0x58)
	ld b,(ix+001h)		;81d2   ; +0x01 Y
	ld a,060h		;81d5
	cp b			;81d7
	jr c,L_81E0		;81d8
	ld c,a			;81da
	ld a,b			;81db
	add a,00fh		;81dc
	jr L_81E3		;81de
L_81E0:
	add a,00fh		;81e0
	ld c,b			;81e2
L_81E3:
	cp c			;81e3   ; dentro en Y?
	ccf			;81e4
	ret nc			;81e5
	ld b,(ix+002h)		;81e6   ; +0x02 X
	ld a,058h		;81e9   ; la X: entre 0x58 y X + 15
	cp b			;81eb
	jr c,L_81F4		;81ec
	ld c,a			;81ee
	ld a,b			;81ef
	add a,00fh		;81f0
	jr L_81F7		;81f2
L_81F4:
	add a,00fh		;81f4
	ld c,b			;81f6
L_81F7:
	cp c			;81f7
	ccf			;81f8
	ret			;81f9
sala_randar:		; RANDAR: con vida por debajo del maximo y en la puerta, una vez: cobra 15 (150 en pantalla) y llena la vida de 1 en 1 (sonido 0x25 cada 4 cuadros)
	ld a,(0e022h)		;81fa   ; 0xE022 vida maxima (b7:4F5B)
	ld b,a			;81fd
	ld a,(0e03dh)		;81fe   ; 0xE03D vida (b7:4F65)
	cp b			;8201   ; la vida ya llena: nada
	ret nc			;8202
	call en_la_puerta		;8203   ; en la puerta?
	ret nc			;8206
	ld a,(0e054h)		;8207   ; una sola vez por visita (0xE054)
	or a			;820a
	ret nz			;820b
	inc a			;820c
	ld (0e054h),a		;820d
	ld de,(0e050h)		;8210   ; dinero - 15: si no llega, nada
	ld hl,0fff1h		;8214
	add hl,de			;8217
	ret nc			;8218
	ld (0e050h),hl		;8219   ; 0xE050 dinero (b7:503E)
	call 04034h		;821c   ; el dinero en pantalla (0x4034)
	ld hl,0e03dh		;821f   ; 0xE03D vida (b7:4F65)
L_8222:
	ld a,(0e022h)		;8222   ; hasta el maximo...
	cp (hl)			;8225
	ret z			;8226
	inc (hl)			;8227   ; ...uno mas
	push hl			;8228
	call 0402eh		;8229   ; la barra POWER (0x402E)
	ld a,025h		;822c
	call 0404ch		;822e   ; sonido 0x25
	ld b,004h		;8231   ; 4 cuadros con el texto andando
L_8233:
	push bc			;8233
	call 04028h		;8234   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call letra		;8237   ; letra: el texto que se escribe solo
	pop bc			;823a
	djnz L_8233		;823b
	pop hl			;823d
	jr L_8222		;823e
sala_dina:		; DINA: en la puerta, cada 0x28 cuadros, 8 de vida por 3 de dinero (sonido 0x23), si quedan 8 o mas
	call en_la_puerta		;8240   ; en_la_puerta: acarreo si IX esta en la caja de la puerta de arriba
	ret nc			;8243
	ld hl,0e0a3h		;8244   ; cada 0x28 cuadros (0xE0A3)
	dec (hl)			;8247
	ret nz			;8248
	ld (hl),028h		;8249
	ld a,(0e03dh)		;824b   ; con menos de 8 de vida, nada
	cp 008h		;824e
	ret c			;8250
	sub 008h		;8251   ; 8 menos
	ld (0e03dh),a		;8253   ; 0xE03D vida (b7:4F65)
	ld a,023h		;8256
	call 0404ch		;8258   ; sonido 0x23
	ld hl,(0e050h)		;825b   ; dinero + 3, hasta el tope
	inc hl			;825e
	inc hl			;825f
	inc hl			;8260
	ex de,hl			;8261
	ld hl,(0e04eh)		;8262   ; 0xE04E tope de dinero (b7:5034)
	or a			;8265   ; sin acarreo
	sbc hl,de		;8266   ; HL - DE
	jr nc,L_826E		;8268
	ld de,(0e04eh)		;826a   ; 0xE04E tope de dinero (b7:5034)
L_826E:
	ld (0e050h),de		;826e   ; 0xE050 dinero (b7:503E)
	call 0402eh		;8272   ; pinta_power: la barra POWER
	jp 04034h		;8275   ; pinta_find: el dinero
sala_enny:		; ENNY: en la puerta, cada 0x28 cuadros, 8 de vida por 4 de dinero (sonido 0x22), hasta el maximo
	ld a,(0e022h)		;8278   ; 0xE022 vida maxima (b7:4F5B)
	ld b,a			;827b
	ld a,(0e03dh)		;827c   ; 0xE03D vida (b7:4F65)
	cp b			;827f   ; con la vida llena, nada
	ret z			;8280
	call en_la_puerta		;8281   ; en_la_puerta: acarreo si IX esta en la caja de la puerta de arriba
	ret nc			;8284
	ld hl,0e0a3h		;8285
	dec (hl)			;8288
	ret nz			;8289
	ld (hl),028h		;828a
	ld de,(0e050h)		;828c   ; dinero - 4: si no llega, nada
	ld hl,0fffch		;8290
	add hl,de			;8293
	ret nc			;8294
	ld (0e050h),hl		;8295   ; 0xE050 dinero (b7:503E)
	ld a,022h		;8298
	call 0404ch		;829a   ; sonido 0x22
	ld a,(0e03dh)		;829d   ; vida + 8, como mucho el maximo
	ld hl,0e022h		;82a0   ; 0xE022 vida maxima (b7:4F5B)
	add a,008h		;82a3
	cp (hl)			;82a5
	jr c,L_82A9		;82a6
	ld a,(hl)			;82a8
L_82A9:
	ld (0e03dh),a		;82a9   ; 0xE03D vida (b7:4F65)
	call 0402eh		;82ac   ; pinta_power: la barra POWER
	jp 04034h		;82af   ; pinta_find: el dinero
sala_nada:		; nada
	ret			;82b2
tienda_compra:		; la tienda: si hay dinero para el precio (0xE065) y Kelesis esta en el mostrador, una vez: el objeto 0xE097 (tabla b4:967C), sonido 0x2B, borra el objeto del mostrador y cobra
	ld a,(0e054h)		;82b3
	or a			;82b6
	ret nz			;82b7
	ld de,(0e065h)		;82b8   ; el precio
	ld hl,(0e050h)		;82bc   ; 0xE050 dinero (b7:503E)
	sbc hl,de		;82bf   ; no llega: nada
	ret c			;82c1
	call en_el_centro		;82c2   ; en el mostrador (0x60, 0x58)?
	ret nc			;82c5
	ld a,001h		;82c6
	ld (0e054h),a		;82c8
	ld a,(0e097h)		;82cb   ; lo que se compra (tabla b4:967C); acarreo: no se puede
	ld hl,0967ch		;82ce
	call 0401fh		;82d1   ; despacha: salta a la palabra A de la tabla HL
	ret c			;82d4
	ld a,02bh		;82d5   ; sonido 0x2B
	call 0404ch		;82d7   ; sonido 0x2B
	call 04037h		;82da   ; el marcador entero: objetos, vida, dinero...
	call 0406dh		;82dd   ; vida_maxima: 0xE022 =
	call 04031h		;82e0   ; find_max: 0xE04E = el maximo de dinero por los bits de 0xE063-0xE064
	call 040a9h		;82e3   ; pinta_cristales: "CRYSTAL" y un patron 0xF8 por cada bit de 0xE05F
	call 04010h		;82e6   ; vdp_sin_irq: R1 = 0xC2
	ld hl,039abh		;82e9   ; el objeto del mostrador (0x39AB) a espacios, 2x2
	ld a,020h		;82ec
	call 0004dh		;82ee   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;82f1
	call 0004dh		;82f2   ; BIOS WRTVRM - Writes data in VRAM
	ld de,0001fh		;82f5
	add hl,de			;82f8
	call 0004dh		;82f9   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;82fc
	call 0004dh		;82fd   ; BIOS WRTVRM - Writes data in VRAM
	call 04019h		;8300   ; vdp_con_irq: R1 = 0xE2
	ld hl,(0e050h)		;8303   ; cobra
	ld de,(0e065h)		;8306
	or a			;830a   ; sin acarreo
	sbc hl,de		;830b   ; HL - DE
	ld (0e050h),hl		;830d   ; 0xE050 dinero (b7:503E)
	call 04034h		;8310   ; pinta_find: el dinero
	ret			;8313
en_la_casa:		; (funcion 1) el dibujo de la casa de la clase 0xE094 (b4:83A5), la persona y su texto (b4:83AF); 3: b1 funcion 6; 4: el texto 0xE097 y sus regalos
	ld a,0c3h		;8314   ; b6 funcion 3: la fuente de kana
	call 04046h		;8316   ; b6 funcion 0x03: fuente_2
	ld a,(0e094h)		;8319   ; el dibujo de la clase de sala (b4:83A5)
	add a,a			;831c
	ld e,a			;831d   ; DE = A
	ld d,000h		;831e
	ld hl,083a5h		;8320
	add hl,de			;8323
	ld a,(hl)			;8324   ; HL = la palabra de (HL)
	inc hl			;8325
	ld h,(hl)			;8326
	ld l,a			;8327
	call 04022h		;8328   ; pinta_texto
	ld a,(0e094h)		;832b   ; el texto de la persona
	ld hl,083afh		;832e
	call 0401fh		;8331   ; despacha: salta a la palabra A de la tabla HL
	ld a,(0e094h)		;8334   ; 4: la casa con texto
	cp 004h		;8337
	jr z,L_8348		;8339
	cp 003h		;833b   ; 3: b1 funcion 6
	jp nz,bucle_texto		;833d   ; bucle_texto
	ld a,026h		;8340
	call 04046h		;8342   ; b1 funcion 0x06: hace_contrasena
	jp bucle_texto		;8345   ; bucle_texto
L_8348:
	ld a,(0e097h)		;8348   ; 4 con el texto 0x1B: 100 de dinero a quien tenga menos
	cp 01bh		;834b
	jr z,L_836E		;834d
	cp 038h		;834f   ; texto 0x38: el dinero al tope
	jr z,L_838E		;8351
	cp 03fh		;8353   ; texto 0x3F: una pista al azar
	jp nz,bucle_texto		;8355   ; bucle_texto
L_8358:
	ld a,r		;8358   ; al azar (R & 0x3F, que no sea 0x3F)
	and 03fh		;835a
	cp 03fh		;835c
	jr z,L_8358		;835e
	ld (0e097h),a		;8360
	call texto_n		;8363   ; el texto (b4:8567)
	ld a,03fh		;8366
	ld (0e097h),a		;8368
	jp bucle_texto		;836b   ; bucle_texto
L_836E:
	ld hl,(0e050h)		;836e   ; si hay 100 o mas, el texto se corta (0xE074 = 0xFF)...
	ld b,h			;8371
	ld c,l			;8372
	ld de,00064h		;8373
	or a			;8376   ; sin acarreo
	sbc hl,de		;8377   ; HL - DE
	jr nc,L_8386		;8379
	ex de,hl			;837b   ; ...si no, dinero + 100
	add hl,bc			;837c
	ld (0e050h),hl		;837d   ; 0xE050 dinero (b7:503E)
	call 04034h		;8380   ; pinta_find: el dinero
	jp bucle_texto		;8383   ; bucle_texto
L_8386:
	ld a,0ffh		;8386
	ld (0e074h),a		;8388
	jp bucle_texto		;838b   ; bucle_texto
L_838E:
	ld hl,(0e050h)		;838e   ; ya lleno: se corta; si no, al tope
	ld de,(0e04eh)		;8391   ; 0xE04E tope de dinero (b7:5034)
	or a			;8395   ; sin acarreo
	sbc hl,de		;8396   ; HL - DE
	jp z,L_8386		;8398
	ld (0e050h),de		;839b   ; 0xE050 dinero (b7:503E)
	call 04034h		;839f   ; pinta_find: el dinero
	jp bucle_texto		;83a2   ; bucle_texto

; ----------------------------------------------------------------------
; DATOS dibujo_casa: los dibujos de las 5 casas (para pinta_texto)
;   0x83a5..0x83af  (10 bytes)
DATA_dibujo_casa:
	defw 083b9h,08482h,08424h,08509h,084eah	; 83a5

; ----------------------------------------------------------------------
; DATOS persona: la persona de cada clase: RANDAR (b4:83E7), ENNY (84A8), DINA
;   (8446), WINKLE (852C), el texto 0xE097 (8567)
;   0x83af..0x83b9  (10 bytes)
DATA_persona:
	defw 083e7h,084a8h,08446h,0852ch,08567h	; 83af

; ----------------------------------------------------------------------
; DATOS dibujo_casa_83B9: el dibujo de la casa de RANDAR (para pinta_texto:
;   [VRAM][patrones..0xFF]..., 0xFFFF)
;   0x83b9..0x83e7  (46 bytes)
DATA_dibujo_casa_83B9:
	defb 04ah,038h,064h,065h,066h,067h,068h,0ffh,06ah,038h,069h,06ah,06bh,06ch,06dh,0ffh	; 83b9  J8defgh.j8ijklm.
	defb 08ah,038h,06eh,06fh,070h,071h,072h,0ffh,0aah,038h,073h,074h,075h,076h,077h,0ffh	; 83c9  .8nopqr..8stuvw.
	defb 0cah,038h,078h,079h,07ah,07bh,07ch,0ffh,00ch,03ah,07dh,0ffh,0ffh,0ffh	; 83d9  .8xyz{|..:}...

; ======================================================================
; CODIGO 0x83e7..0x83ed  (6 bytes)
; ======================================================================


texto_randar:		; "Soy RANDAR. Si me das 150 FIND te lleno el POWER."
	ld hl,083edh		;83e7
	jp empieza_texto		;83ea   ; empieza_texto: HL = el texto

; ----------------------------------------------------------------------
; DATOS texto_83ED: el texto de RANDAR: ぼくは RANDAR。 / 150 FIND くれたら / きみの パワー
;   を / いっぱいに して / あげるよ。
;   0x83ed..0x8424  (55 bytes)
DATA_texto_83ED:
	defb 09eh,0e0h,088h,09ah,020h,052h,041h,04eh,044h,041h,052h,0e3h,0ffh,031h,035h,030h	; 83ed  .... RANDAR..150
	defb 020h,046h,049h,04eh,044h,020h,088h,0aah,090h,0a7h,0ffh,087h,0a0h,099h,020h,0c9h	; 83fd   FIND ........ .
	defb 0e1h,0dbh,0e2h,020h,0adh,0ffh,082h,0afh,09ah,0e1h,082h,096h,020h,08ch,093h,0ffh	; 840d  ... ........ ...
	defb 081h,089h,0e0h,0a9h,0a6h,0e3h,000h	; 841d

; ----------------------------------------------------------------------
; DATOS dibujo_casa_8424: el dibujo de la casa de DINA (para pinta_texto:
;   [VRAM][patrones..0xFF]..., 0xFFFF)
;   0x8424..0x8446  (34 bytes)
DATA_dibujo_casa_8424:
	defb 06ah,038h,064h,065h,066h,067h,0ffh,08ah,038h,068h,069h,06ah,06bh,0ffh,0aah,038h	; 8424  j8defg..8hijk..8
	defb 06ch,06dh,06eh,06fh,0ffh,0cah,038h,070h,071h,072h,073h,0ffh,00ch,03ah,074h,0ffh	; 8434  lmno..8pqrs..:t.
	defb 0ffh,0ffh	; 8444

; ======================================================================
; CODIGO 0x8446..0x844c  (6 bytes)
; ======================================================================


texto_dina:		; "Soy DINA. Si me das POWER te subo el FIND."
	ld hl,0844ch		;8446
	jp empieza_texto		;8449   ; empieza_texto: HL = el texto

; ----------------------------------------------------------------------
; DATOS texto_844C: el texto de DINA: わたしは DINA。 / もし あなたが / POWER を くれるんなら /
;   FINDを ふやして / あげるわよ。
;   0x844c..0x8482  (54 bytes)
DATA_texto_844C:
	defb 0ach,090h,08ch,09ah,020h,044h,049h,04eh,041h,0e3h,0ffh,0a3h,08ch,020h,081h,095h	; 844c  .... DINA.... ..
	defb 090h,086h,0e0h,0ffh,050h,04fh,057h,045h,052h,020h,0adh,020h,088h,0aah,0a9h,0aeh	; 845c  ....POWER . ....
	defb 095h,0a7h,0ffh,046h,049h,04eh,044h,0adh,020h,09ch,0a4h,08ch,093h,0ffh,081h,089h	; 846c  ...FIND. .......
	defb 0e0h,0a9h,0ach,0a6h,0e3h,000h	; 847c

; ----------------------------------------------------------------------
; DATOS dibujo_casa_8482: el dibujo de la casa de ENNY (para pinta_texto:
;   [VRAM][patrones..0xFF]..., 0xFFFF)
;   0x8482..0x84a8  (38 bytes)
DATA_dibujo_casa_8482:
	defb 04bh,038h,064h,065h,0ffh,06bh,038h,066h,067h,068h,0ffh,08ah,038h,069h,06ah,06bh	; 8482  K8de.k8fgh..8ijk
	defb 06ch,0ffh,0aah,038h,06dh,06eh,06fh,070h,0ffh,0cah,038h,071h,072h,073h,074h,0ffh	; 8492  l..8mnop..8qrst.
	defb 00ch,03ah,075h,0ffh,0ffh,0ffh	; 84a2

; ======================================================================
; CODIGO 0x84a8..0x84ae  (6 bytes)
; ======================================================================


texto_enny:		; "Soy ENNY. Te subo el POWER, pero me quedo un poco de FIND."
	ld hl,084aeh		;84a8
	jp empieza_texto		;84ab   ; empieza_texto: HL = el texto

; ----------------------------------------------------------------------
; DATOS texto_84AE: el texto de ENNY: わたしは ENNYよ。 / あなたの POWERを / ふやして あげます。 /
;   でも すこしだけ / FINDを もらうわよ。
;   0x84ae..0x84ea  (60 bytes)
DATA_texto_84AE:
	defb 0ach,090h,08ch,09ah,020h,045h,04eh,04eh,059h,0a6h,0e3h,0ffh,081h,095h,090h,099h	; 84ae  .... ENNY.......
	defb 020h,050h,04fh,057h,045h,052h,0adh,0ffh,09ch,0a4h,08ch,093h,020h,081h,089h,0e0h	; 84be   POWER...... ...
	defb 09fh,08dh,0e3h,0ffh,093h,0e0h,0a3h,020h,08dh,08ah,08ch,090h,0e0h,089h,0ffh,046h	; 84ce  ....... .......F
	defb 049h,04eh,044h,0adh,020h,0a3h,0a7h,083h,0ach,0a6h,0e3h,000h	; 84de  IND. .......

; ----------------------------------------------------------------------
; DATOS dibujo_casa_84EA: el dibujo de la casa de la casa del texto (para
;   pinta_texto: [VRAM][patrones..0xFF]..., 0xFFFF)
;   0x84ea..0x8509  (31 bytes)
DATA_dibujo_casa_84EA:
	defb 04bh,038h,064h,065h,066h,0ffh,06bh,038h,067h,068h,069h,0ffh,08bh,038h,06ah,06bh	; 84ea  K8def.k8ghi..8jk
	defb 06ch,0ffh,0abh,038h,06dh,06eh,06fh,0ffh,0cbh,038h,070h,071h,0ffh,0ffh,0ffh	; 84fa  l..8mno..8pq...

; ----------------------------------------------------------------------
; DATOS dibujo_casa_8509: el dibujo de la casa de WINKLE (para pinta_texto:
;   [VRAM][patrones..0xFF]..., 0xFFFF)
;   0x8509..0x852c  (35 bytes)
DATA_dibujo_casa_8509:
	defb 04ah,038h,064h,065h,066h,0ffh,06ah,038h,067h,068h,069h,0ffh,08ah,038h,06ah,06bh	; 8509  J8def.j8ghi..8jk
	defb 06ch,06dh,0ffh,0aah,038h,06eh,06fh,070h,071h,0ffh,0cah,038h,072h,073h,074h,075h	; 8519  lm..8nopq..8rstu
	defb 0ffh,0ffh,0ffh	; 8529

; ======================================================================
; CODIGO 0x852c..0x8532  (6 bytes)
; ======================================================================


texto_winkle:		; "Soy WINKLE. Esta es tu contrasena. Apuntala bien."
	ld hl,08532h		;852c
	jp empieza_texto		;852f   ; empieza_texto: HL = el texto

; ----------------------------------------------------------------------
; DATOS texto_8532: el texto de WINKLE: わたしは WINKLE。 / これが あなたの / パスワード です。 /
;   しっかり メモして / おきなさい。
;   0x8532..0x8567  (53 bytes)
DATA_texto_8532:
	defb 0ach,090h,08ch,09ah,020h,057h,049h,04eh,04bh,04ch,045h,0e3h,0ffh,08ah,0aah,086h	; 8532  .... WINKLE.....
	defb 0e0h,020h,081h,095h,090h,099h,0ffh,0c9h,0e1h,0bch,0dbh,0e2h,0c3h,0e0h,020h,093h	; 8542  . ............ .
	defb 0e0h,08dh,0e3h,0ffh,08ch,0afh,086h,0a8h,020h,0d1h,0d2h,08ch,093h,0ffh,085h,087h	; 8552  ........ .......
	defb 095h,08bh,082h,0e3h,000h	; 8562

; ======================================================================
; CODIGO 0x8567..0x8579  (18 bytes)
; ======================================================================


texto_n:		; el texto 0xE097 de la tabla b4:8579 (las pistas)
	ld a,(0e097h)		;8567
	add a,a			;856a
	ld e,a			;856b   ; DE = A
	ld d,000h		;856c
	ld hl,08579h		;856e
	add hl,de			;8571
	ld a,(hl)			;8572   ; HL = la palabra de (HL)
	inc hl			;8573
	ld h,(hl)			;8574
	ld l,a			;8575
	jp empieza_texto		;8576   ; empieza_texto: HL = el texto

; ----------------------------------------------------------------------
; DATOS pistas: los punteros a los 63 textos de las casas (0xE097); ninguna
;   pantalla pide la 3, la 5 ni la 0x2D: solo las saca la casa al azar (0x3F,
;   pantalla 0x34)
;   0x8579..0x85f7  (126 bytes)
DATA_pistas:
	defw 085f7h,0860dh,0861dh,08639h,08658h,08670h,08691h,086b2h	; 8579
	defw 086cbh,086e0h,086f7h,08722h,0873eh,08754h,0876bh,0878ch	; 8589
	defw 087a8h,087beh,087dah,087ebh,087ffh,08812h,0882fh,0884ah	; 8599
	defw 08870h,08898h,088b6h,088cfh,088e9h,08906h,08915h,08928h	; 85a9
	defw 0893fh,08952h,08966h,08989h,0899dh,089b3h,089cah,089f2h	; 85b9
	defw 08a10h,08a23h,08a3bh,08a50h,08a6eh,08a8dh,08aadh,08ac5h	; 85c9
	defw 08ae7h,08b03h,08b1dh,08b48h,08b61h,08b6eh,08b8ch,08baah	; 85d9
	defw 08bbeh,08bcbh,08bech,08bffh,08c16h,08c31h,08c47h	; 85e9

; ----------------------------------------------------------------------
; DATOS pista_00: el texto 0x00 de las casas: アイテムを とるには / FINDが いる。
;   0x85f7..0x860d  (22 bytes)
DATA_pista_00:
	defb 0b0h,0b1h,0c2h,0d0h,0adh,020h,094h,0a9h,096h,09ah,0ffh,046h,049h,04eh,044h,086h	; 85f7  ..... .....FIND.
	defb 0e0h,020h,082h,0a9h,0e3h,000h	; 8607

; ----------------------------------------------------------------------
; DATOS pista_01: el texto 0x01 de las casas: はかばで てきを ころせ。
;   0x860d..0x861d  (16 bytes)
DATA_pista_01:
	defb 09ah,086h,09ah,0e0h,093h,0e0h,020h,093h,087h,0adh,020h,08ah,0abh,08eh,0e3h,000h	; 860d  ...... ... .....

; ----------------------------------------------------------------------
; DATOS pista_02: el texto 0x02 de las casas: どうくつに はいるまえに / くつをはいて ゆきなさい。
;   0x861d..0x8639  (28 bytes)
DATA_pista_02:
	defb 094h,0e0h,083h,088h,092h,096h,020h,09ah,082h,0a9h,09fh,084h,096h,0ffh,088h,092h	; 861d  ...... .........
	defb 0adh,09ah,082h,093h,020h,0a5h,087h,095h,08bh,082h,0e3h,000h	; 862d  .... .......

; ----------------------------------------------------------------------
; DATOS pista_03: el texto 0x03 de las casas: POWERがなくなると / RANDARに あえば / いいよ。
;   0x8639..0x8658  (31 bytes)
DATA_pista_03:
	defb 050h,04fh,057h,045h,052h,086h,0e0h,095h,088h,095h,0a9h,094h,0ffh,052h,041h,04eh	; 8639  POWER........RAN
	defb 044h,041h,052h,096h,020h,081h,084h,09ah,0e0h,0ffh,082h,082h,0a6h,0e3h,000h	; 8649  DAR. ..........

; ----------------------------------------------------------------------
; DATOS pista_04: el texto 0x04 de las casas: かわを わたりたくば / DESVAを たおせ。
;   0x8658..0x8670  (24 bytes)
DATA_pista_04:
	defb 086h,0ach,0adh,020h,0ach,090h,0a8h,090h,088h,09ah,0e0h,0ffh,044h,045h,053h,056h	; 8658  ... ........DESV
	defb 041h,0adh,020h,090h,085h,08eh,0e3h,000h	; 8668  A. .....

; ----------------------------------------------------------------------
; DATOS pista_05: el texto 0x05 de las casas: WINKLEに あえば / パスワードを おしえて /
;   くれるよ。
;   0x8670..0x8691  (33 bytes)
DATA_pista_05:
	defb 057h,049h,04eh,04bh,04ch,045h,096h,020h,081h,084h,09ah,0e0h,0ffh,0c9h,0e1h,0bch	; 8670  WINKLE. ........
	defb 0dbh,0e2h,0c3h,0e0h,0adh,020h,085h,08ch,084h,093h,0ffh,088h,0aah,0a9h,0a6h,0e3h	; 8680  ..... ..........
	defb 000h	; 8690

; ----------------------------------------------------------------------
; DATOS pista_06: el texto 0x06 de las casas: れんがに いわのある / ところで けんを / なんども だせ。
;   0x8691..0x86b2  (33 bytes)
DATA_pista_06:
	defb 0aah,0aeh,086h,0e0h,096h,020h,082h,0ach,099h,081h,0a9h,0ffh,094h,08ah,0abh,093h	; 8691  ..... ..........
	defb 0e0h,020h,089h,0aeh,0adh,0ffh,095h,0aeh,094h,0e0h,0a3h,020h,090h,0e0h,08eh,0e3h	; 86a1  . ......... ....
	defb 000h	; 86b1

; ----------------------------------------------------------------------
; DATOS pista_07: el texto 0x07 de las casas: ほそい いきどまりの / かべをけんで つけ。
;   0x86b2..0x86cb  (25 bytes)
DATA_pista_07:
	defb 09eh,08fh,082h,020h,082h,087h,094h,0e0h,09fh,0a8h,099h,0ffh,086h,09dh,0e0h,0adh	; 86b2  ... ............
	defb 089h,0aeh,093h,0e0h,020h,092h,089h,0e3h,000h	; 86c2  .... ....

; ----------------------------------------------------------------------
; DATOS pista_08: el texto 0x08 de las casas: つよくなるまで このはしは / わたるな。
;   0x86cb..0x86e0  (21 bytes)
DATA_pista_08:
	defb 092h,0a6h,088h,095h,0a9h,09fh,093h,0e0h,020h,08ah,099h,09ah,08ch,09ah,0ffh,0ach	; 86cb  ........ .......
	defb 090h,0a9h,095h,0e3h,000h	; 86db

; ----------------------------------------------------------------------
; DATOS pista_09: el texto 0x09 de las casas: POWERが へったら / ENNYに あえ。
;   0x86e0..0x86f7  (23 bytes)
DATA_pista_09:
	defb 050h,04fh,057h,045h,052h,086h,0e0h,020h,09dh,0afh,090h,0a7h,0ffh,045h,04eh,04eh	; 86e0  POWER.. .....ENN
	defb 059h,096h,020h,081h,084h,0e3h,000h	; 86f0

; ----------------------------------------------------------------------
; DATOS pista_0A: el texto 0x0A de las casas: いわをこわさずに てきを / ころさないと / JESPAの
;   どうくつは / ひらかれない。
;   0x86f7..0x8722  (43 bytes)
DATA_pista_0A:
	defb 082h,0ach,0adh,08ah,0ach,08bh,08dh,0e0h,096h,020h,093h,087h,0adh,0ffh,08ah,0abh	; 86f7  ......... ......
	defb 08bh,095h,082h,094h,0ffh,04ah,045h,053h,050h,041h,099h,020h,094h,0e0h,083h,088h	; 8707  .....JESPA. ....
	defb 092h,09ah,0ffh,09bh,0a7h,086h,0aah,095h,082h,0e3h,000h	; 8717  ...........

; ----------------------------------------------------------------------
; DATOS pista_0B: el texto 0x0B de las casas: CYPAを たおしたら / みちを つくって あげよう。
;   0x8722..0x873e  (28 bytes)
DATA_pista_0B:
	defb 043h,059h,050h,041h,0adh,020h,090h,085h,08ch,090h,0a7h,0ffh,0a0h,091h,0adh,020h	; 8722  CYPA. .........
	defb 092h,088h,0afh,093h,020h,081h,089h,0e0h,0a6h,083h,0e3h,000h	; 8732  .... .......

; ----------------------------------------------------------------------
; DATOS pista_0C: el texto 0x0C de las casas: はかいしを つけば / いろいろ でるよ。
;   0x873e..0x8754  (22 bytes)
DATA_pista_0C:
	defb 09ah,086h,082h,08ch,0adh,020h,092h,089h,09ah,0e0h,0ffh,082h,0abh,082h,0abh,020h	; 873e  ..... .........
	defb 093h,0e0h,0a9h,0a6h,0e3h,000h	; 874e

; ----------------------------------------------------------------------
; DATOS pista_0D: el texto 0x0D de las casas: なにか あると おもった_ / なにも ないよ。
;   0x8754..0x876b  (23 bytes)
DATA_pista_0D:
	defb 095h,096h,086h,020h,081h,0a9h,094h,020h,085h,0a3h,0afh,090h,05fh,0ffh,095h,096h	; 8754  ... ... ...._...
	defb 0a3h,020h,095h,082h,0a6h,0e3h,000h	; 8764

; ----------------------------------------------------------------------
; DATOS pista_0E: el texto 0x0E de las casas: このきたが JESPAの / どうくつだ。 / さあ
;   いきなさい。
;   0x876b..0x878c  (33 bytes)
DATA_pista_0E:
	defb 08ah,099h,087h,090h,086h,0e0h,020h,04ah,045h,053h,050h,041h,099h,0ffh,094h,0e0h	; 876b  ...... JESPA....
	defb 083h,088h,092h,090h,0e0h,0e3h,0ffh,08bh,081h,020h,082h,087h,095h,08bh,082h,0e3h	; 877b  ......... ......
	defb 000h	; 878b

; ----------------------------------------------------------------------
; DATOS pista_0F: el texto 0x0F de las casas: HAIDEEの どうくつは / はるか なんとうにある。
;   0x878c..0x87a8  (28 bytes)
DATA_pista_0F:
	defb 048h,041h,049h,044h,045h,045h,099h,020h,094h,0e0h,083h,088h,092h,09ah,0ffh,09ah	; 878c  HAIDEE. ........
	defb 0a9h,086h,020h,095h,0aeh,094h,083h,096h,081h,0a9h,0e3h,000h	; 879c  .. .........

; ----------------------------------------------------------------------
; DATOS pista_10: el texto 0x10 de las casas: FOTHBUSは おおきな / もりに いる。
;   0x87a8..0x87be  (22 bytes)
DATA_pista_10:
	defb 046h,04fh,054h,048h,042h,055h,053h,09ah,020h,085h,085h,087h,095h,0ffh,0a3h,0a8h	; 87a8  FOTHBUS. .......
	defb 096h,020h,082h,0a9h,0e3h,000h	; 87b8

; ----------------------------------------------------------------------
; DATOS pista_11: el texto 0x11 de las casas: ここより にしは ひろく / けわしい。まよわないように。
;   0x87be..0x87da  (28 bytes)
DATA_pista_11:
	defb 08ah,08ah,0a6h,0a8h,020h,096h,08ch,09ah,020h,09bh,0abh,088h,0ffh,089h,0ach,08ch	; 87be  .... ... .......
	defb 082h,0e3h,09fh,0a6h,0ach,095h,082h,0a6h,083h,096h,0e3h,000h	; 87ce  ............

; ----------------------------------------------------------------------
; DATOS pista_12: el texto 0x12 de las casas: ソードは もう / みつけたかい_
;   0x87da..0x87eb  (17 bytes)
DATA_pista_12:
	defb 0beh,0e2h,0c3h,0e0h,09ah,020h,0a3h,083h,0ffh,0a0h,092h,089h,090h,086h,082h,05fh	; 87da  ..... ........._
	defb 000h	; 87ea

; ----------------------------------------------------------------------
; DATOS pista_13: el texto 0x13 de las casas: パワーの MAXは / もう ふえない。
;   0x87eb..0x87ff  (20 bytes)
DATA_pista_13:
	defb 0c9h,0e1h,0dbh,0e2h,099h,020h,04dh,041h,058h,09ah,0ffh,0a3h,083h,020h,09ch,084h	; 87eb  ..... MAX.... ..
	defb 095h,082h,0e3h,000h	; 87fb

; ----------------------------------------------------------------------
; DATOS pista_14: el texto 0x14 de las casas: こんなとこで やすんで / ないの!
;   0x87ff..0x8812  (19 bytes)
DATA_pista_14:
	defb 08ah,0aeh,095h,094h,08ah,093h,0e0h,020h,0a4h,08dh,0aeh,093h,0e0h,0ffh,095h,082h	; 87ff  ....... ........
	defb 099h,05dh,000h	; 880f

; ----------------------------------------------------------------------
; DATOS pista_15: el texto 0x15 de las casas: TALBURを たおしたら / いわを どけて あげる。
;   0x8812..0x882f  (29 bytes)
DATA_pista_15:
	defb 054h,041h,04ch,042h,055h,052h,0adh,020h,090h,085h,08ch,090h,0a7h,0ffh,082h,0ach	; 8812  TALBUR. ........
	defb 0adh,020h,094h,0e0h,089h,093h,020h,081h,089h,0e0h,0a9h,0e3h,000h	; 8822  . .... ......

; ----------------------------------------------------------------------
; DATOS pista_16: el texto 0x16 de las casas: FINDが ほしかったら / DINAに あうことね。
;   0x882f..0x884a  (27 bytes)
DATA_pista_16:
	defb 046h,049h,04eh,044h,086h,0e0h,020h,09eh,08ch,086h,0afh,090h,0a7h,0ffh,044h,049h	; 882f  FIND.. .......DI
	defb 04eh,041h,096h,020h,081h,083h,08ah,094h,098h,0e3h,000h	; 883f  NA. .......

; ----------------------------------------------------------------------
; DATOS pista_17: el texto 0x17 de las casas: GOLVELLIUSの / どうくつは かわを /
;   とおらなければ いけない。
;   0x884a..0x8870  (38 bytes)
DATA_pista_17:
	defb 047h,04fh,04ch,056h,045h,04ch,04ch,049h,055h,053h,099h,0ffh,094h,0e0h,083h,088h	; 884a  GOLVELLIUS......
	defb 092h,09ah,020h,086h,0ach,0adh,0ffh,094h,085h,0a7h,095h,089h,0aah,09ah,0e0h,020h	; 885a  .. ............
	defb 082h,089h,095h,082h,0e3h,000h	; 886a

; ----------------------------------------------------------------------
; DATOS pista_18: el texto 0x18 de las casas: FINDのMAXが / 5000よりおおくなったら /
;   あるきまわってみてごらん。
;   0x8870..0x8898  (40 bytes)
DATA_pista_18:
	defb 046h,049h,04eh,044h,099h,04dh,041h,058h,086h,0e0h,0ffh,035h,030h,030h,030h,0a6h	; 8870  FIND.MAX...5000.
	defb 0a8h,085h,085h,088h,095h,0afh,090h,0a7h,0ffh,081h,0a9h,087h,09fh,0ach,0afh,093h	; 8880  ................
	defb 0a0h,093h,08ah,0e0h,0a7h,0aeh,0e3h,000h	; 8890  ........

; ----------------------------------------------------------------------
; DATOS pista_19: el texto 0x19 de las casas: もりの めいろに いっぽん / だけ はえる きを つけ。
;   0x8898..0x88b6  (30 bytes)
DATA_pista_19:
	defb 0a3h,0a8h,099h,020h,0a2h,082h,0abh,096h,020h,082h,0afh,09eh,0e1h,0aeh,0ffh,090h	; 8898  ... .... .......
	defb 0e0h,089h,020h,09ah,084h,0a9h,020h,087h,0adh,020h,092h,089h,0e3h,000h	; 88a8  .. ... .. ....

; ----------------------------------------------------------------------
; DATOS pista_1A: el texto 0x1A de las casas: うみに かかる はしの / さきで けんをだせ。
;   0x88b6..0x88cf  (25 bytes)
DATA_pista_1A:
	defb 083h,0a0h,096h,020h,086h,086h,0a9h,020h,09ah,08ch,099h,0ffh,08bh,087h,093h,0e0h	; 88b6  ... ... ........
	defb 020h,089h,0aeh,0adh,090h,0e0h,08eh,0e3h,000h	; 88c6   ........

; ----------------------------------------------------------------------
; DATOS pista_1B: el texto 0x1B de las casas: FINDが すくないのね。 / ふやして あげる。
;   0x88cf..0x88e9  (26 bytes)
DATA_pista_1B:
	defb 046h,049h,04eh,044h,086h,0e0h,020h,08dh,088h,095h,082h,099h,098h,0e3h,0ffh,09ch	; 88cf  FIND.. .........
	defb 0a4h,08ch,093h,020h,081h,089h,0e0h,0a9h,0e3h,000h	; 88df  ... ......

; ----------------------------------------------------------------------
; DATOS pista_1C: el texto 0x1C de las casas: はしは このかわを / ひだりに いった ところに / ある。
;   0x88e9..0x8906  (29 bytes)
DATA_pista_1C:
	defb 09ah,08ch,09ah,020h,08ah,099h,086h,0ach,0adh,0ffh,09bh,090h,0e0h,0a8h,096h,020h	; 88e9  ... ...........
	defb 082h,0afh,090h,020h,094h,08ah,0abh,096h,0ffh,081h,0a9h,0e3h,000h	; 88f9  ... .........

; ----------------------------------------------------------------------
; DATOS pista_1D: el texto 0x1D de las casas: このまま きたへ のぼれ。
;   0x8906..0x8915  (15 bytes)
DATA_pista_1D:
	defb 08ah,099h,09fh,09fh,020h,087h,090h,09dh,020h,099h,09eh,0e0h,0aah,0e3h,000h	; 8906  .... ... ......

; ----------------------------------------------------------------------
; DATOS pista_1E: el texto 0x1E de las casas: いけの ほとりに ある / きを つけ。
;   0x8915..0x8928  (19 bytes)
DATA_pista_1E:
	defb 082h,089h,099h,020h,09eh,094h,0a8h,096h,020h,081h,0a9h,0ffh,087h,0adh,020h,092h	; 8915  ... .... ..... .
	defb 089h,0e3h,000h	; 8925

; ----------------------------------------------------------------------
; DATOS pista_1F: el texto 0x1F de las casas: こんなとこで FIND / かせいでないの!
;   0x8928..0x893f  (23 bytes)
DATA_pista_1F:
	defb 08ah,0aeh,095h,094h,08ah,093h,0e0h,020h,046h,049h,04eh,044h,0ffh,086h,08eh,082h	; 8928  ....... FIND....
	defb 093h,0e0h,095h,082h,099h,05dh,000h	; 8938

; ----------------------------------------------------------------------
; DATOS pista_20: el texto 0x20 de las casas: さばくに はえる きは / あやしい。
;   0x893f..0x8952  (19 bytes)
DATA_pista_20:
	defb 08bh,09ah,0e0h,088h,096h,020h,09ah,084h,0a9h,020h,087h,09ah,0ffh,081h,0a4h,08ch	; 893f  ..... ... ......
	defb 082h,0e3h,000h	; 894f

; ----------------------------------------------------------------------
; DATOS pista_21: el texto 0x21 de las casas: FINDの MAXは / もう ふえない。
;   0x8952..0x8966  (20 bytes)
DATA_pista_21:
	defb 046h,049h,04eh,044h,099h,020h,04dh,041h,058h,09ah,0ffh,0a3h,083h,020h,09ch,084h	; 8952  FIND. MAX.... ..
	defb 095h,082h,0e3h,000h	; 8962

; ----------------------------------------------------------------------
; DATOS pista_22: el texto 0x22 de las casas: HAIDEEの どうくつは / かれきが 7ほん ある /
;   ところだ。
;   0x8966..0x8989  (35 bytes)
DATA_pista_22:
	defb 048h,041h,049h,044h,045h,045h,099h,020h,094h,0e0h,083h,088h,092h,09ah,0ffh,086h	; 8966  HAIDEE. ........
	defb 0aah,087h,086h,0e0h,020h,037h,09eh,0aeh,020h,081h,0a9h,0ffh,094h,08ah,0abh,090h	; 8976  .... 7.. .......
	defb 0e0h,0e3h,000h	; 8986

; ----------------------------------------------------------------------
; DATOS pista_23: el texto 0x23 de las casas: きたの かわの / でっぱりに いけ。
;   0x8989..0x899d  (20 bytes)
DATA_pista_23:
	defb 087h,090h,099h,020h,086h,0ach,099h,0ffh,093h,0e0h,0afh,09ah,0e1h,0a8h,096h,020h	; 8989  ... ...........
	defb 082h,089h,0e3h,000h	; 8999

; ----------------------------------------------------------------------
; DATOS pista_24: el texto 0x24 de las casas: ゆびわが あれば / いわを こわせる。
;   0x899d..0x89b3  (22 bytes)
DATA_pista_24:
	defb 0a5h,09bh,0e0h,0ach,086h,0e0h,020h,081h,0aah,09ah,0e0h,0ffh,082h,0ach,0adh,020h	; 899d  ...... ........
	defb 08ah,0ach,08eh,0a9h,0e3h,000h	; 89ad

; ----------------------------------------------------------------------
; DATOS pista_25: el texto 0x25 de las casas: いろんなところの いわを / こわして みたかい
;   0x89b3..0x89ca  (23 bytes)
DATA_pista_25:
	defb 082h,0abh,0aeh,095h,094h,08ah,0abh,099h,020h,082h,0ach,0adh,0ffh,08ah,0ach,08ch	; 89b3  ........ .......
	defb 093h,020h,0a0h,090h,086h,082h,000h	; 89c3

; ----------------------------------------------------------------------
; DATOS pista_26: el texto 0x26 de las casas: かわが うみに ながれ / でているところで / なんども
;   けんを だせ。
;   0x89ca..0x89f2  (40 bytes)
DATA_pista_26:
	defb 086h,0ach,086h,0e0h,020h,083h,0a0h,096h,020h,095h,086h,0e0h,0aah,0ffh,093h,0e0h	; 89ca  .... ... .......
	defb 093h,082h,0a9h,094h,08ah,0abh,093h,0e0h,0ffh,095h,0aeh,094h,0e0h,0a3h,020h,089h	; 89da  .............. .
	defb 0aeh,0adh,020h,090h,0e0h,08eh,0e3h,000h	; 89ea  .. .....

; ----------------------------------------------------------------------
; DATOS pista_27: el texto 0x27 de las casas: アイテムは ぜんぶ / そろっている。 / さきを いそげ。
;   0x89f2..0x8a10  (30 bytes)
DATA_pista_27:
	defb 0b0h,0b1h,0c2h,0d0h,09ah,020h,08eh,0e0h,0aeh,09ch,0e0h,0ffh,08fh,0abh,0afh,093h	; 89f2  ..... ..........
	defb 082h,0a9h,0e3h,0ffh,08bh,087h,0adh,020h,082h,08fh,089h,0e0h,0e3h,000h	; 8a02  ....... ......

; ----------------------------------------------------------------------
; DATOS pista_28: el texto 0x28 de las casas: うみを わたるには / くつが いる。
;   0x8a10..0x8a23  (19 bytes)
DATA_pista_28:
	defb 083h,0a0h,0adh,020h,0ach,090h,0a9h,096h,09ah,0ffh,088h,092h,086h,0e0h,020h,082h	; 8a10  ... .......... .
	defb 0a9h,0e3h,000h	; 8a20

; ----------------------------------------------------------------------
; DATOS pista_29: el texto 0x29 de las casas: このひがしで / 10ぴき てきを ころせ。
;   0x8a23..0x8a3b  (24 bytes)
DATA_pista_29:
	defb 08ah,099h,09bh,086h,0e0h,08ch,093h,0e0h,0ffh,031h,030h,09bh,0e1h,087h,020h,093h	; 8a23  .........10... .
	defb 087h,0adh,020h,08ah,0abh,08eh,0e3h,000h	; 8a33  .. .....

; ----------------------------------------------------------------------
; DATOS pista_2A: el texto 0x2A de las casas: このにしで / 10ひき てきを ころせ。
;   0x8a3b..0x8a50  (21 bytes)
DATA_pista_2A:
	defb 08ah,099h,096h,08ch,093h,0e0h,0ffh,031h,030h,09bh,087h,020h,093h,087h,0adh,020h	; 8a3b  .......10.. ...
	defb 08ah,0abh,08eh,0e3h,000h	; 8a4b

; ----------------------------------------------------------------------
; DATOS pista_2B: el texto 0x2B de las casas: 7ほん きの ある / ところで それを / ぜんぶ つけ。
;   0x8a50..0x8a6e  (30 bytes)
DATA_pista_2B:
	defb 037h,09eh,0aeh,020h,087h,099h,020h,081h,0a9h,0ffh,094h,08ah,0abh,093h,0e0h,020h	; 8a50  7.. .. ........
	defb 08fh,0aah,0adh,0ffh,08eh,0e0h,0aeh,09ch,0e0h,020h,092h,089h,0e3h,000h	; 8a60  ......... ....

; ----------------------------------------------------------------------
; DATOS pista_2C: el texto 0x2C de las casas: JESPAの どうくつは / うみの むこうの / しまに
;   ある。
;   0x8a6e..0x8a8d  (31 bytes)
DATA_pista_2C:
	defb 04ah,045h,053h,050h,041h,099h,020h,094h,0e0h,083h,088h,092h,09ah,0ffh,083h,0a0h	; 8a6e  JESPA. .........
	defb 099h,020h,0a1h,08ah,083h,099h,0ffh,08ch,09fh,096h,020h,081h,0a9h,0e3h,000h	; 8a7e  . ........ ....

; ----------------------------------------------------------------------
; DATOS pista_2D: el texto 0x2D de las casas: きたにある レンガが / おおきな もりの / いりぐち だ。
;   0x8a8d..0x8aad  (32 bytes)
DATA_pista_2D:
	defb 087h,090h,096h,081h,0a9h,020h,0d9h,0ddh,0b5h,0e0h,086h,0e0h,0ffh,085h,085h,087h	; 8a8d  ..... ..........
	defb 095h,020h,0a3h,0a8h,099h,0ffh,082h,0a8h,088h,0e0h,091h,020h,090h,0e0h,0e3h,000h	; 8a9d  . ......... ....

; ----------------------------------------------------------------------
; DATOS pista_2E: el texto 0x2E de las casas: キーで プレイするとは / かんしん かんしん
;   0x8aad..0x8ac5  (24 bytes)
DATA_pista_2E:
	defb 0b6h,0e2h,093h,0e0h,020h,0cbh,0e1h,0d9h,0b1h,08dh,0a9h,094h,09ah,0ffh,086h,0aeh	; 8aad  .... ...........
	defb 08ch,0aeh,020h,086h,0aeh,08ch,0aeh,000h	; 8abd  .. .....

; ----------------------------------------------------------------------
; DATOS pista_2F: el texto 0x2F de las casas: レンガのうえで けんを / ださず あるきまわって / ごらん。
;   0x8ac5..0x8ae7  (34 bytes)
DATA_pista_2F:
	defb 0d9h,0ddh,0b5h,0e0h,099h,083h,084h,093h,0e0h,020h,089h,0aeh,0adh,0ffh,090h,0e0h	; 8ac5  ......... ......
	defb 08bh,08dh,0e0h,020h,081h,0a9h,087h,09fh,0ach,0afh,093h,0ffh,08ah,0e0h,0a7h,0aeh	; 8ad5  ... ............
	defb 0e3h,000h	; 8ae5

; ----------------------------------------------------------------------
; DATOS pista_30: el texto 0x30 de las casas: WALSOの どうくつは / なんせいの ほうに / ある。
;   0x8ae7..0x8b03  (28 bytes)
DATA_pista_30:
	defb 057h,041h,04ch,053h,04fh,099h,020h,094h,0e0h,083h,088h,092h,09ah,0ffh,095h,0aeh	; 8ae7  WALSO. .........
	defb 08eh,082h,099h,020h,09eh,083h,096h,0ffh,081h,0a9h,0e3h,000h	; 8af7  ... ........

; ----------------------------------------------------------------------
; DATOS pista_31: el texto 0x31 de las casas: CRYSTAL 7は / この はるか にしに / ある。
;   0x8b03..0x8b1d  (26 bytes)
DATA_pista_31:
	defb 043h,052h,059h,053h,054h,041h,04ch,020h,037h,09ah,0ffh,08ah,099h,020h,09ah,0a9h	; 8b03  CRYSTAL 7.... ..
	defb 086h,020h,096h,08ch,096h,0ffh,081h,0a9h,0e3h,000h	; 8b13  . ........

; ----------------------------------------------------------------------
; DATOS pista_32: el texto 0x32 de las casas: CRYSTALが 7つ / そろったら /
;   GOLVELLIUSの / どうくつに むかえ。
;   0x8b1d..0x8b48  (43 bytes)
DATA_pista_32:
	defb 043h,052h,059h,053h,054h,041h,04ch,086h,0e0h,020h,037h,092h,0ffh,08fh,0abh,0afh	; 8b1d  CRYSTAL.. 7.....
	defb 090h,0a7h,0ffh,047h,04fh,04ch,056h,045h,04ch,04ch,049h,055h,053h,099h,0ffh,094h	; 8b2d  ...GOLVELLIUS...
	defb 0e0h,083h,088h,092h,096h,020h,0a1h,086h,084h,0e3h,000h	; 8b3d  ..... .....

; ----------------------------------------------------------------------
; DATOS pista_33: el texto 0x33 de las casas: NEXT GAME / \BLASTER BURN\
;   0x8b48..0x8b61  (25 bytes)
DATA_pista_33:
	defb 04eh,045h,058h,054h,020h,047h,041h,04dh,045h,0ffh,05ch,042h,04ch,041h,053h,054h	; 8b48  NEXT GAME.\BLAST
	defb 045h,052h,020h,042h,055h,052h,04eh,05ch,000h	; 8b58  ER BURN\.

; ----------------------------------------------------------------------
; DATOS pista_34: el texto 0x34 de las casas: KUMIKO LOVE!
;   0x8b61..0x8b6e  (13 bytes)
DATA_pista_34:
	defb 04bh,055h,04dh,049h,04bh,04fh,020h,04ch,04fh,056h,045h,05dh,000h	; 8b61  KUMIKO LOVE].

; ----------------------------------------------------------------------
; DATOS pista_35: el texto 0x35 de las casas: FINAL JUSTICE / GULKAVE /
;   GUARDIC
;   0x8b6e..0x8b8c  (30 bytes)
DATA_pista_35:
	defb 046h,049h,04eh,041h,04ch,020h,04ah,055h,053h,054h,049h,043h,045h,0ffh,047h,055h	; 8b6e  FINAL JUSTICE.GU
	defb 04ch,04bh,041h,056h,045h,0ffh,047h,055h,041h,052h,044h,049h,043h,000h	; 8b7e  LKAVE.GUARDIC.

; ----------------------------------------------------------------------
; DATOS pista_36: el texto 0x36 de las casas: DESVAの どうくつは / あおい こうもりが / まもる。
;   0x8b8c..0x8baa  (30 bytes)
DATA_pista_36:
	defb 044h,045h,053h,056h,041h,099h,020h,094h,0e0h,083h,088h,092h,09ah,0ffh,081h,085h	; 8b8c  DESVA. .........
	defb 082h,020h,08ah,083h,0a3h,0a8h,086h,0e0h,0ffh,09fh,0a3h,0a9h,0e3h,000h	; 8b9c  . ............

; ----------------------------------------------------------------------
; DATOS pista_37: el texto 0x37 de las casas: やくそう メアは / 3つまで もてる。
;   0x8baa..0x8bbe  (20 bytes)
DATA_pista_37:
	defb 0a4h,088h,08fh,083h,020h,0d1h,0b0h,09ah,0ffh,033h,092h,09fh,093h,0e0h,020h,0a3h	; 8baa  .... ....3.... .
	defb 093h,0a9h,0e3h,000h	; 8bba

; ----------------------------------------------------------------------
; DATOS pista_38: el texto 0x38 de las casas: きみは うんが いい!
;   0x8bbe..0x8bcb  (13 bytes)
DATA_pista_38:
	defb 087h,0a0h,09ah,020h,083h,0aeh,086h,0e0h,020h,082h,082h,05dh,000h	; 8bbe  ... .... ..].

; ----------------------------------------------------------------------
; DATOS pista_39: el texto 0x39 de las casas: やくそう メアは / POWERを 4ぶんの1 / ふっかつ
;   させる。
;   0x8bcb..0x8bec  (33 bytes)
DATA_pista_39:
	defb 0a4h,088h,08fh,083h,020h,0d1h,0b0h,09ah,0ffh,050h,04fh,057h,045h,052h,0adh,020h	; 8bcb  .... ....POWER.
	defb 034h,09ch,0e0h,0aeh,099h,031h,0ffh,09ch,0afh,086h,092h,020h,08bh,08eh,0a9h,0e3h	; 8bdb  4....1..... ....
	defb 000h	; 8beb

; ----------------------------------------------------------------------
; DATOS pista_3A: el texto 0x3A de las casas: FOTHBUSの もりに / ようこそ!
;   0x8bec..0x8bff  (19 bytes)
DATA_pista_3A:
	defb 046h,04fh,054h,048h,042h,055h,053h,099h,020h,0a3h,0a8h,096h,0ffh,0a6h,083h,08ah	; 8bec  FOTHBUS. .......
	defb 08fh,05dh,000h	; 8bfc

; ----------------------------------------------------------------------
; DATOS pista_3B: el texto 0x3B de las casas: ここを はしのかわりに / とおってゆきなさい。
;   0x8bff..0x8c16  (23 bytes)
DATA_pista_3B:
	defb 08ah,08ah,0adh,020h,09ah,08ch,099h,086h,0ach,0a8h,096h,0ffh,094h,085h,0afh,093h	; 8bff  ... ............
	defb 0a5h,087h,095h,08bh,082h,0e3h,000h	; 8c0f

; ----------------------------------------------------------------------
; DATOS pista_3C: el texto 0x3C de las casas: くつを とりたければ / WALSOを たおしなさい。
;   0x8c16..0x8c31  (27 bytes)
DATA_pista_3C:
	defb 088h,092h,0adh,020h,094h,0a8h,090h,089h,0aah,09ah,0e0h,0ffh,057h,041h,04ch,053h	; 8c16  ... ........WALS
	defb 04fh,0adh,020h,090h,085h,08ch,095h,08bh,082h,0e3h,000h	; 8c26  O. ........

; ----------------------------------------------------------------------
; DATOS pista_3D: el texto 0x3D de las casas: こんな ところで / PAUSE しないの!
;   0x8c31..0x8c47  (22 bytes)
DATA_pista_3D:
	defb 08ah,0aeh,095h,020h,094h,08ah,0abh,093h,0e0h,0ffh,050h,041h,055h,053h,045h,020h	; 8c31  ... ......PAUSE
	defb 08ch,095h,082h,099h,05dh,000h	; 8c41

; ----------------------------------------------------------------------
; DATOS pista_3E: el texto 0x3E de las casas: FOTHBUSを たおして / ここから / ひがしに 2 /
;   きたに 1
;   0x8c47..0x8c68  (33 bytes)
DATA_pista_3E:
	defb 046h,04fh,054h,048h,042h,055h,053h,0adh,020h,090h,085h,08ch,093h,0ffh,08ah,08ah	; 8c47  FOTHBUS. .......
	defb 086h,0a7h,0ffh,09bh,086h,0e0h,08ch,096h,020h,032h,0ffh,087h,090h,096h,020h,031h	; 8c57  ........ 2.... 1
	defb 000h	; 8c67

; ----------------------------------------------------------------------
; DATOS pantallas: las 144 pantallas del mundo, 6 bytes cada una (b4:805D):
;   clase de sala, casilla de la entrada, condicion (b4:9293), texto o lo que
;   se vende, y las dos clases de enemigo
;   0x8c68..0x8fc8  (864 bytes)
DATA_pantallas:
	defb 006h,01bh,010h,007h,021h,000h,005h,067h,011h,033h,01ch,000h,000h,04eh,007h,000h	; 8c68  ....!..g.3...N..
	defb 011h,007h,005h,034h,001h,013h,008h,000h,003h,071h,013h,000h,008h,001h,004h,021h	; 8c78  ...4.....q.....!
	defb 045h,038h,010h,011h,004h,075h,001h,00ch,001h,002h,005h,012h,015h,021h,003h,000h	; 8c88  E8...u.......!..
	defb 005h,02ch,016h,015h,002h,000h,004h,021h,017h,00dh,002h,000h,005h,04eh,001h,016h	; 8c98  .,.....!.....N..
	defb 005h,001h,005h,015h,018h,022h,001h,001h,004h,04ch,001h,00eh,017h,000h,004h,025h	; 8ca8  ....."...L.....%
	defb 019h,00fh,000h,000h,005h,067h,014h,023h,011h,000h,006h,045h,003h,00ah,011h,000h	; 8cb8  .....g.#...E....
	defb 002h,057h,001h,000h,01fh,000h,003h,04dh,004h,000h,001h,001h,005h,058h,003h,030h	; 8cc8  .W.....M.....X.0
	defb 019h,000h,004h,03eh,01ah,010h,01bh,000h,004h,039h,001h,011h,024h,000h,005h,059h	; 8cd8  ...>.....9..$..Y
	defb 001h,02dh,011h,000h,004h,02dh,002h,012h,014h,000h,006h,040h,01bh,001h,000h,000h	; 8ce8  .-...-.....@....
	defb 005h,00dh,01ch,00eh,015h,000h,004h,027h,047h,03dh,000h,010h,004h,042h,01dh,013h	; 8cf8  .......'G=...B..
	defb 012h,000h,005h,066h,044h,012h,002h,004h,000h,050h,002h,000h,016h,017h,004h,06eh	; 8d08  ...fD....P.....n
	defb 01eh,014h,000h,000h,005h,04dh,002h,024h,011h,000h,005h,013h,014h,02eh,009h,009h	; 8d18  .....M.$........
	defb 004h,074h,01fh,015h,010h,010h,005h,033h,020h,00bh,005h,006h,002h,07ch,005h,000h	; 8d28  .t.....3 ....|..
	defb 011h,010h,005h,07bh,001h,014h,016h,002h,005h,050h,002h,017h,00ah,000h,004h,07dh	; 8d38  ...{.....P.....}
	defb 021h,017h,011h,001h,000h,036h,02bh,000h,011h,017h,005h,042h,001h,031h,001h,000h	; 8d48  !....6+....B.1..
	defb 005h,06eh,007h,018h,00fh,00eh,001h,07dh,002h,000h,004h,001h,005h,06eh,007h,025h	; 8d58  .n.....}.....n.%
	defb 002h,007h,004h,033h,001h,018h,001h,000h,005h,05eh,022h,019h,000h,000h,004h,04dh	; 8d68  ...3.....^"....M
	defb 007h,019h,011h,009h,004h,05ch,00fh,006h,000h,009h,006h,03ah,00dh,005h,003h,002h	; 8d78  .....\.....:....
	defb 005h,049h,002h,026h,012h,000h,004h,05ah,002h,01ah,000h,016h,005h,056h,001h,01ah	; 8d88  .I.&...Z.....V..
	defb 000h,000h,004h,067h,03bh,00ah,016h,016h,004h,07bh,048h,03fh,024h,023h,004h,045h	; 8d98  ...g.....{H?$#.E
	defb 023h,033h,01bh,01ch,004h,05ah,001h,016h,023h,001h,004h,07eh,024h,01bh,002h,001h	; 8da8  #3...Z..#..~$...
	defb 004h,04fh,001h,01ch,003h,001h,001h,02bh,001h,000h,016h,000h,005h,039h,00ch,00ah	; 8db8  .O.....+.....9..
	defb 00ch,003h,001h,021h,002h,000h,007h,000h,004h,04ah,025h,01dh,000h,000h,000h,021h	; 8dc8  ...!.....J%....!
	defb 001h,000h,000h,001h,003h,041h,001h,000h,000h,000h,004h,050h,030h,03ch,00eh,000h	; 8dd8  .....A.....P0<..
	defb 005h,07dh,03ah,006h,013h,001h,005h,03eh,001h,027h,019h,000h,004h,04ch,003h,01eh	; 8de8  .}:....>.'...L..
	defb 01bh,000h,005h,02bh,001h,028h,00eh,000h,004h,074h,026h,01fh,00ch,00ch,004h,073h	; 8df8  ...+.(...t&....s
	defb 027h,020h,007h,000h,004h,051h,001h,009h,011h,000h,005h,041h,00bh,020h,023h,000h	; 8e08  ' ...Q.....A. #.
	defb 005h,051h,028h,002h,00eh,000h,005h,040h,029h,01bh,006h,001h,004h,00eh,02ah,021h	; 8e18  .Q(....@).....*!
	defb 004h,002h,005h,038h,02bh,029h,008h,003h,004h,010h,019h,022h,00ah,004h,004h,051h	; 8e28  ...8+)....."...Q
	defb 02ch,030h,014h,001h,005h,07ah,02dh,000h,004h,000h,005h,028h,003h,02fh,018h,000h	; 8e38  ,0...z-....(./..
	defb 004h,065h,012h,00bh,016h,001h,005h,057h,009h,01fh,009h,000h,004h,034h,001h,039h	; 8e48  .e.....W.....4.9
	defb 00eh,000h,004h,037h,00ah,007h,011h,002h,004h,042h,00bh,03bh,00eh,010h,005h,02ah	; 8e58  ...7.....B.....*
	defb 003h,032h,012h,000h,006h,01bh,003h,009h,00fh,000h,004h,069h,002h,023h,00dh,000h	; 8e68  .2.........i.#..
	defb 004h,05dh,001h,024h,016h,017h,002h,06dh,001h,000h,011h,000h,005h,02bh,02eh,001h	; 8e78  .].$...m.....+..
	defb 011h,000h,003h,050h,001h,000h,003h,000h,005h,050h,001h,004h,023h,000h,004h,06fh	; 8e88  ...P.....P..#..o
	defb 001h,037h,018h,000h,000h,04ch,01ch,000h,013h,000h,004h,039h,00fh,008h,021h,000h	; 8e98  .7...L.....9..!.
	defb 005h,050h,021h,00fh,012h,000h,004h,02ah,030h,025h,015h,000h,000h,082h,001h,000h	; 8ea8  .P!....*0%......
	defb 01fh,000h,004h,07ah,031h,034h,000h,00bh,003h,069h,001h,000h,000h,000h,001h,020h	; 8eb8  ...z14...i.....
	defb 001h,000h,011h,000h,000h,06eh,001h,000h,011h,000h,000h,07ah,001h,000h,002h,003h	; 8ec8  .....n.....z....
	defb 004h,041h,008h,004h,001h,009h,004h,01bh,021h,031h,004h,00ah,006h,07ch,02fh,003h	; 8ed8  .A......!1...|/.
	defb 00bh,000h,004h,029h,021h,032h,01bh,001h,004h,055h,001h,026h,00ah,001h,004h,074h	; 8ee8  ...)!2...U.&...t
	defb 033h,035h,017h,000h,004h,055h,035h,027h,01ch,000h,004h,04eh,001h,03ah,021h,000h	; 8ef8  35...U5'...N.:!.
	defb 006h,058h,036h,006h,021h,000h,005h,081h,037h,00ch,017h,000h,004h,043h,038h,028h	; 8f08  .X6.!...7....C8(
	defb 00fh,002h,006h,042h,039h,008h,000h,000h,005h,01eh,006h,009h,010h,001h,004h,072h	; 8f18  ...B9..........r
	defb 043h,036h,005h,005h,005h,02ah,004h,011h,002h,000h,005h,021h,001h,01eh,001h,001h	; 8f28  C6...*.....!....
	defb 005h,03dh,03ah,00dh,013h,001h,004h,082h,014h,029h,004h,000h,004h,06dh,014h,02ah	; 8f38  .=:......)...m.*
	defb 01ah,000h,004h,015h,019h,02bh,022h,000h,005h,016h,001h,033h,025h,000h,005h,020h	; 8f48  .....+"....3%..
	defb 046h,008h,01ah,000h,004h,012h,03bh,02ch,022h,000h,005h,00eh,001h,003h,009h,016h	; 8f58  F......,".......
	defb 005h,04fh,001h,010h,00ch,000h,004h,06fh,001h,000h,010h,000h,004h,00dh,001h,001h	; 8f68  .O.....o........
	defb 001h,005h,004h,02dh,001h,002h,001h,002h,006h,04dh,03ch,002h,01eh,000h,005h,015h	; 8f78  ...-.....M<.....
	defb 03dh,005h,004h,004h,005h,02ah,03eh,02ah,003h,004h,004h,029h,03fh,03eh,025h,001h	; 8f88  =....*>*...)?>%.
	defb 004h,07fh,040h,02eh,01dh,000h,005h,04fh,001h,02bh,00dh,00dh,004h,02ah,041h,02fh	; 8f98  ..@....O.+...*A/
	defb 01fh,000h,005h,06dh,042h,01ch,003h,003h,005h,06dh,003h,007h,000h,001h,000h,057h	; 8fa8  ...mB....m.....W
	defb 001h,000h,000h,000h,007h,04eh,034h,000h,000h,000h,006h,06ah,003h,000h,009h,000h	; 8fb8  .....N4....j....

; ----------------------------------------------------------------------
; DATOS precios: lo que se vende (0xE097): el icono y el precio (palabra, en
;   decenas) de las 52 cosas
;   0x8fc8..0x9064  (156 bytes)
DATA_precios:
	defb 003h,058h,002h,004h,0b8h,00bh,005h,058h,002h,006h,0d0h,007h,000h,0f4h,001h,001h	; 8fc8  .X.....X........
	defb 0d0h,007h,008h,0d0h,007h,009h,01eh,000h,007h,0e8h,003h,00ah,064h,000h,00ah,0c8h	; 8fd8  ............d...
	defb 000h,00ah,02ch,001h,00ah,090h,001h,00ah,0f4h,001h,00ah,058h,002h,00ah,0bch,002h	; 8fe8  ..,........X....
	defb 00bh,032h,000h,00bh,078h,000h,00bh,096h,000h,00bh,0e8h,003h,00bh,0fah,000h,00bh	; 8ff8  .2..x...........
	defb 032h,000h,00bh,0f4h,001h,00bh,064h,000h,00bh,0f4h,001h,00bh,064h,000h,00bh,0fah	; 9008  2.....d.....d...
	defb 000h,00bh,0c8h,000h,00bh,0c8h,000h,00bh,00ah,000h,00dh,032h,000h,00dh,0c8h,000h	; 9018  ...........2....
	defb 00dh,096h,000h,00dh,032h,000h,00dh,0c8h,000h,00dh,0e8h,003h,00dh,090h,001h,00dh	; 9028  ....2...........
	defb 02ch,001h,00dh,064h,000h,00dh,0c8h,000h,00dh,02ch,001h,00dh,02ch,001h,00dh,096h	; 9038  ,..d.....,..,...
	defb 000h,00dh,0c8h,000h,00dh,00ah,000h,003h,02ch,001h,000h,032h,000h,00ch,032h,000h	; 9048  ........,..2..2.
	defb 00ch,064h,000h,00ch,02ch,001h,00ch,0f4h,001h,00ch,0e8h,003h	; 9058  .d..,.......

; ======================================================================
; CODIGO 0x9064..0x913d  (217 bytes)
; ======================================================================


entra_casa:		; silencio, la musica de la clase de sala (b4:8197) y a la casa (b4 funcion 1 por 0x401C)
	ld a,022h		;9064
	call 04046h		;9066   ; b1 funcion 0x02: calla
	ld a,(0e094h)		;9069
	ld e,a			;906c   ; DE = A
	ld d,000h		;906d
	ld hl,08197h		;906f
	add hl,de			;9072
	ld a,(hl)			;9073
	call 0404ch		;9074   ; sonido: pide el sonido A
	ld a,081h		;9077
	push af			;9079
	jp 0401ch		;907a   ; a_cueva
entra_tienda:		; silencio y a la tienda (b4 funcion 2 por 0x401C)
	ld a,022h		;907d
	call 04046h		;907f   ; b1 funcion 0x02: calla
	ld a,082h		;9082
	push af			;9084
	jp 0401ch		;9085   ; a_cueva
tienda:		; (funcion 2) lo que se vende (0xE097, tabla b4:9889); si no hay, la casa sin nada; si hay, su icono y su precio (b4:8FC8)
	ld a,(0e097h)		;9088
	ld hl,09889h		;908b
	call 0401fh		;908e   ; despacha: salta a la palabra A de la tabla HL
	jr nc,L_909E		;9091   ; no hay nada que vender
	ld a,001h		;9093
	ld (0e054h),a		;9095
	call 04019h		;9098   ; vdp_con_irq: R1 = 0xE2
	jp bucle_texto		;909b   ; bucle_texto
L_909E:
	ld a,(0e097h)		;909e   ; la entrada de b4:8FC8: icono y precio (3 bytes)
	ld b,a			;90a1
	add a,a			;90a2
	add a,b			;90a3
	ld e,a			;90a4   ; DE = A
	ld d,000h		;90a5
	ld hl,08fc8h		;90a7
	add hl,de			;90aa
	ld a,(hl)			;90ab
	push hl			;90ac
	ld hl,039abh		;90ad   ; el icono en el mostrador (0x39AB, por 0x4064)
	ex af,af'			;90b0
	call 04064h		;90b1
	pop hl			;90b4
	inc hl			;90b5   ; el precio, a 0xE065...
	ld e,(hl)			;90b6   ; DE = la palabra de (HL)
	inc hl			;90b7
	ld d,(hl)			;90b8
	ld (0e065h),de		;90b9
	ld hl,039d0h		;90bd   ; ...y en pantalla (0x39D0, por 0x4067)
	call 04067h		;90c0   ; pinta_cifras: HL en decimal en la VRAM DE, 5 cifras y un 0 detras
	jp bucle_texto		;90c3   ; bucle_texto
entra_cueva:		; la cueva 0xE097: 0xE05A = la cueva y 0xE06B = su jefe (b4:913D); si 0xE06E bit 0, por 0x405E; si no, "CAVE LEVEL n" (b4:9158) con el nombre del jefe (b4:9162), sonido 0x24 y 0x80 cuadros; cuevas 4-8 de lado (b5 funcion 0x0A), las demas por arriba (b5 funcion 0)
	ld a,(0e097h)		;90c6
	ld (0e05ah),a		;90c9   ; 0xE05A grupo de graficos (b7:499F)
	ld e,a			;90cc   ; DE = A
	ld d,000h		;90cd
	ld hl,0913dh		;90cf
	add hl,de			;90d2
	ld a,(hl)			;90d3
	ld (0e06bh),a		;90d4   ; 0xE06B jefe de la sala (b7:4834)
	pop bc			;90d7   ; no vuelve a b4 funcion 0
	ld hl,0e06eh		;90d8
	bit 0,(hl)		;90db
	jp nz,0405eh		;90dd   ; a_la_sala_del_jefe: si 0xE05A < 9
	call 04010h		;90e0   ; vdp_sin_irq: R1 = 0xC2
	call 04052h		;90e3   ; limpia_24x24: pone a 0x20 las 24 primeras columnas de las 24 filas de la tabla de no
	call 04043h		;90e6   ; oculta_sprites: 0xE00B = 0 y Y = 0xD0 en el primer atributo
	call 04010h		;90e9   ; vdp_sin_irq: R1 = 0xC2
	ld hl,09158h		;90ec   ; "CAVE LEVEL" en 0x3946
	ld de,03946h		;90ef
	ld bc,0000ah		;90f2
	call 04013h		;90f5   ; a_vram: copia BC bytes de HL a la VRAM DE
	ld a,(0e06bh)		;90f8   ; el numero (1 + jefe)
	add a,031h		;90fb
	ld hl,03951h		;90fd
	call 0004dh		;9100   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(0e06bh)		;9103   ; el nombre del jefe (b4:9162)
	ld hl,09162h		;9106
	add a,a			;9109
	ld e,a			;910a   ; DE = A
	ld d,000h		;910b
	add hl,de			;910d
	ld a,(hl)			;910e   ; HL = la palabra de (HL)
	inc hl			;910f
	ld h,(hl)			;9110
	ld l,a			;9111
	call 04022h		;9112   ; pinta_texto: [VRAM][caracteres..0xFF] hasta 0xFFFF, desde HL
	ld a,022h		;9115
	call 04046h		;9117   ; b1 funcion 0x02: calla
	ld a,024h		;911a
	call 0404ch		;911c   ; sonido 0x24
	ld b,080h		;911f
L_9121:
	push bc			;9121
	call 04028h		;9122   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	pop bc			;9125
	djnz L_9121		;9126
	ld a,(0e05ah)		;9128   ; grupos 4-8: la cueva de lado (b5 funcion 0x0A)
	cp 004h		;912b
	jr c,L_9138		;912d
	cp 009h		;912f
	jr z,L_9138		;9131
	ld a,0aah		;9133
	jp 04049h		;9135   ; b5 funcion 0x0A: cueva_lado
L_9138:
	ld a,0a0h		;9138   ; las demas: b5 funcion 0
	jp 04049h		;913a   ; b5 funcion 0x00: cueva_vertical

; ----------------------------------------------------------------------
; DATOS jefe_de_cueva: el jefe de cada una de las 11 cuevas (0xE05A ->
;   0xE06B): 0, 2, 4, 6, 8 (ninguno), 1, 3, 5, 7, 9, 9 (las 9-10 no tienen
;   sala de jefe: b7:4812)
;   0x913d..0x9148  (11 bytes)
DATA_jefe_de_cueva:
	defb 000h,002h,004h,006h,008h,001h,003h,005h,007h,009h,009h	; 913d  ...........

; ----------------------------------------------------------------------
; DATOS entrar: por la clase de sala: 0-4 casa (b4:9064), 5 tienda (b4:907D),
;   6 cueva (b4:90C6), 7 prueba de sonido (b4:9B11)
;   0x9148..0x9158  (16 bytes)
DATA_entrar:
	defw 09064h,09064h,09064h,09064h,09064h,0907dh,090c6h,09b11h	; 9148

; ----------------------------------------------------------------------
; DATOS txt_stage: "CAVE LEVEL" para la VRAM
;   0x9158..0x9162  (10 bytes)
DATA_txt_stage:
	defb 043h,041h,056h,045h,020h,04ch,045h,056h,045h,04ch	; 9158  CAVE LEVEL

; ----------------------------------------------------------------------
; DATOS nombres_jefe: los nombres de los 8 jefes para pinta_texto: DESVA,
;   CYPA, TALBUR, FOTHBUS, WALSO, JESPA, HAIDEE, GOLVELLIUS; el 8 (cueva 4) es
;   0x0000 y el 9 (cuevas 9 y 10) "ANOTHER CAVE", que se pinta encima de CAVE
;   LEVEL
;   0x9162..0x91ef  (141 bytes)
DATA_nombres_jefe:
	defb 076h,091h,082h,091h,08dh,091h,09ah,091h,0b4h,091h,0a8h,091h,0c0h,091h,0cdh,091h	; 9162  v...............
	defb 000h,000h,0deh,091h,088h,039h,05ch,044h,045h,053h,056h,041h,05ch,0ffh,0ffh,0ffh	; 9172  .....9\DESVA\...
	defb 089h,039h,05ch,043h,059h,050h,041h,05ch,0ffh,0ffh,0ffh,088h,039h,05ch,054h,041h	; 9182  .9\CYPA\....9\TA
	defb 04ch,042h,055h,052h,05ch,0ffh,0ffh,0ffh,087h,039h,05ch,046h,04fh,054h,048h,042h	; 9192  LBUR\....9\FOTHB
	defb 055h,053h,05ch,0ffh,0ffh,0ffh,088h,039h,05ch,04ah,045h,053h,050h,041h,05ch,0ffh	; 91a2  US\....9\JESPA\.
	defb 0ffh,0ffh,088h,039h,05ch,057h,041h,04ch,053h,04fh,05ch,0ffh,0ffh,0ffh,088h,039h	; 91b2  ...9\WALSO\....9
	defb 05ch,048h,041h,049h,044h,045h,045h,05ch,0ffh,0ffh,0ffh,086h,039h,05ch,047h,04fh	; 91c2  \HAIDEE\....9\GO
	defb 04ch,056h,045h,04ch,04ch,049h,055h,053h,05ch,0ffh,0ffh,0ffh,046h,039h,041h,04eh	; 91d2  LVELLIUS\...F9AN
	defb 04fh,054h,048h,045h,052h,020h,043h,041h,056h,045h,0ffh,0ffh,0ffh	; 91e2  OTHER CAVE...

; ======================================================================
; CODIGO 0x91ef..0x9293  (164 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== las ENTRADAS ESCONDIDAS: cada pantalla (b4:8C68) tiene una condicion (0xE096, tabla b4:9293); al cumplirse aparece la entrada en su casilla (0xE095) =====
; ----------------------------------------------------------------------
entradas:		; (funcion 0, cada cuadro de la zona) sin entrada aun (0xE048 = 0): la condicion de la pantalla; con entrada: si Kelesis esta encima (0xE04A, 0xE04B) entra segun la clase de sala (b4:9148)
	ld a,(0e048h)		;91ef
	or a			;91f2
	jr nz,L_91FE		;91f3
	ld a,(0e096h)		;91f5   ; la condicion de esta pantalla (tabla b4:9293)
	ld hl,09293h		;91f8
	jp 0401fh		;91fb   ; despacha: salta a la palabra A de la tabla HL
L_91FE:
	ld hl,0e04ah		;91fe   ; la entrada ya esta: Kelesis encima?
	ld a,(0d002h)		;9201   ; 0xD002 X de Kelesis
	cp (hl)			;9204
	jr nz,no_encima		;9205
	inc hl			;9207
	ld a,(0d001h)		;9208   ; 0xD001 Y de Kelesis
	cp (hl)			;920b
	jr nz,no_encima		;920c
	ld a,(0e04ch)		;920e   ; una sola vez (0xE04C)
	or a			;9211
	ret nz			;9212
	inc a			;9213
	ld (0e04ch),a		;9214
	call 0405bh		;9217   ; 0x405B, 0x4091 y b4:ACAD
	call 04091h		;921a   ; borra_objetos_2: los objetos 2-27
	call baja_escalera		;921d   ; baja_escalera: Kelesis entra por la entrada escondida
	pop bc			;9220   ; no vuelve a b4 funcion 0: se entra
	ld a,001h		;9221
	ld (0e074h),a		;9223
	ld a,(0e094h)		;9226   ; por la clase de sala (0xE094): 0-4 casa (b4:9064), 5 tienda (b4:907D), 6 cueva (b4:90C6), 7 PRUEBA DE SONIDO (b4:9B11)
	ld hl,09148h		;9229
	jp 0401fh		;922c   ; despacha: salta a la palabra A de la tabla HL
no_encima:		; 0xE04C = 0
	xor a			;922f
	ld (0e04ch),a		;9230
	ret			;9233
aparece:		; la condicion se ha cumplido: 0xE048 = 1 y la entrada en la casilla 0xE095 del mapa de 0xEE00
	ld a,001h		;9234
	ld (0e048h),a		;9236
	ld a,(0e095h)		;9239
	ld e,a			;923c   ; DE = A
	ld d,000h		;923d
	ld hl,0ee00h		;923f
	add hl,de			;9242
	ld (hl),000h		;9243
	ld a,e			;9245
	ld (0e04ah),a		;9246
	call dir_casilla		;9249   ; dir_casilla: HL = 0x3800 +
	call 04010h		;924c   ; vdp_sin_irq: R1 = 0xC2
	call 00053h		;924f   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;9252   ; el puerto de escritura del VDP (0x98)
	ld c,a			;9255   ; en C
	ld a,020h		;9256
	out (c),a		;9258
	ex (sp),hl			;925a   ; espera para el VDP
	ex (sp),hl			;925b
	out (c),a		;925c
	ld de,00020h		;925e
	add hl,de			;9261
	call 00053h		;9262   ; BIOS SETWRT - Enables VDP to write
	ld a,020h		;9265
	out (c),a		;9267
	ex (sp),hl			;9269   ; espera para el VDP
	ex (sp),hl			;926a
	out (c),a		;926b
	call 04019h		;926d   ; vdp_con_irq: R1 = 0xE2
	ld a,02fh		;9270
	call 0404ch		;9272   ; sonido 0x2F
	ld hl,0e04ah		;9275
	ld a,(hl)			;9278
	ld b,000h		;9279
L_927B:
	cp 00ch		;927b
	jr c,L_9284		;927d
	sub 00ch		;927f
	inc b			;9281
	jr L_927B		;9282
L_9284:
	add a,a			;9284   ; * 16
	add a,a			;9285
	add a,a			;9286
	add a,a			;9287
	ld (hl),a			;9288
	ld a,b			;9289
	inc hl			;928a
	add a,a			;928b   ; * 16
	add a,a			;928c
	add a,a			;928d
	add a,a			;928e
	add a,008h		;928f
	ld (hl),a			;9291
	ret			;9292

; ----------------------------------------------------------------------
; DATOS condiciones: las 73 condiciones de las entradas escondidas (0xE096 de
;   cada pantalla)
;   0x9293..0x9325  (146 bytes)
DATA_condiciones:
	defw 09325h,09234h,09326h,09330h,09334h,09369h,09373h,09354h	; 9293
	defw 0937ch,0951eh,093f1h,09358h,09385h,094e7h,093fah,09407h	; 92a3
	defw 09543h,0953bh,0938eh,0935ch,09338h,094f1h,094f6h,094fbh	; 92b3
	defw 0956ch,093dch,0934ch,0957dh,093d3h,09410h,095b4h,093a0h	; 92c3
	defw 09397h,093e8h,09500h,09419h,09424h,09505h,09340h,09431h	; 92d3
	defw 095a6h,0950ah,0943eh,095dch,093b2h,095adh,09536h,09485h	; 92e3
	defw 0944bh,09454h,095ebh,0960ch,09646h,0945fh,0950fh,093a9h	; 92f3
	defw 09514h,0955ah,093beh,093c7h,09527h,09551h,0952ch,09519h	; 9303
	defw 0947ah,09531h,095d3h,095ech,0933ch,095fbh,09344h,09604h	; 9313
	defw 09360h	; 9323  -> espada_30_quieto

; ======================================================================
; CODIGO 0x9325..0x94be  (409 bytes)
; ======================================================================


L_9325:
	ret			;9325
mata_3:		; aparece al vencer 3 enemigos en esta pantalla (0xE049)
	ld b,003h		;9326
L_9328:
	ld a,(0e049h)		;9328   ; 0xE049 = los vencidos en esta pantalla (b7:4B43 lo pone a 0 al cambiar)
	cp b			;932b
	ret c			;932c
	jp aparece		;932d   ; aparece: la condicion se ha cumplido
mata_6:		; al vencer 6
	ld b,006h		;9330
	jr L_9328		;9332
mata_1:		; al vencer 1
	ld b,001h		;9334
	jr L_9328		;9336
mata_10:		; al vencer 10
	ld b,00ah		;9338
	jr L_9328		;933a
mata_15:		; al vencer 15
	ld b,00fh		;933c
	jr L_9328		;933e
mata_34:		; al vencer 34
	ld b,022h		;9340
	jr L_9328		;9342
jefe3_y_3:		; con el jefe 3 vencido (0xE01E bit 3), al vencer 3
	ld a,(0e01eh)		;9344   ; 0xE01E jefes vencidos (b7:593D)
	bit 3,a		;9347
	ret z			;9349
	jr mata_3		;934a
sin_jefe3_6:		; sin el jefe 3 vencido, al vencer 6
	ld a,(0e01eh)		;934c   ; 0xE01E jefes vencidos (b7:593D)
	bit 3,a		;934f
	ret nz			;9351
	jr mata_6		;9352
espada_10:		; al dar 10 espadazos cargados (0xE04D, b4:9F2E)
	ld b,00ah		;9354
	jr L_936B		;9356
espada_15:		; al dar 15
	ld b,00fh		;9358
	jr L_936B		;935a
espada_20:		; al dar 20
	ld b,014h		;935c
	jr L_936B		;935e
espada_30_quieto:		; con exactamente 30 espadazos, 500 cuadros quieto sin espada (b4:95D3)
	ld a,(0e04dh)		;9360
	cp 01eh		;9363
	ret nz			;9365
	jp quieto_sin_espada		;9366   ; quieto_sin_espada: 500 cuadros quieto y sin la espada fuera
espada_3:		; al dar 3
	ld b,003h		;9369
L_936B:
	ld a,(0e04dh)		;936b
	cp b			;936e
	ret c			;936f
	jp aparece		;9370   ; aparece: la condicion se ha cumplido
jefe0:		; con el jefe 0 vencido
	ld a,(0e01eh)		;9373   ; 0xE01E jefes vencidos (b7:593D)
	bit 0,a		;9376
	ret z			;9378
	jp aparece		;9379   ; aparece: la condicion se ha cumplido
sin_jefe0:		; sin el jefe 0 vencido
	ld a,(0e01eh)		;937c   ; 0xE01E jefes vencidos (b7:593D)
	bit 0,a		;937f
	ret nz			;9381
	jp aparece		;9382   ; aparece: la condicion se ha cumplido
jefe1:		; con el jefe 1
	ld a,(0e01eh)		;9385   ; 0xE01E jefes vencidos (b7:593D)
	bit 1,a		;9388
	ret z			;938a
	jp aparece		;938b   ; aparece: la condicion se ha cumplido
sin_jefe1:		; sin el jefe 1
	ld a,(0e01eh)		;938e   ; 0xE01E jefes vencidos (b7:593D)
	bit 1,a		;9391
	ret nz			;9393
	jp aparece		;9394   ; aparece: la condicion se ha cumplido
jefe2:		; con el jefe 2
	ld a,(0e01eh)		;9397   ; 0xE01E jefes vencidos (b7:593D)
	bit 2,a		;939a
	ret z			;939c
	jp aparece		;939d   ; aparece: la condicion se ha cumplido
sin_jefe2:		; sin el jefe 2
	ld a,(0e01eh)		;93a0   ; 0xE01E jefes vencidos (b7:593D)
	bit 2,a		;93a3
	ret nz			;93a5
	jp aparece		;93a6   ; aparece: la condicion se ha cumplido
jefe3:		; con el jefe 3
	ld a,(0e01eh)		;93a9   ; 0xE01E jefes vencidos (b7:593D)
	bit 3,a		;93ac
	ret z			;93ae
	jp aparece		;93af   ; aparece: la condicion se ha cumplido
jefe3_sin_4:		; con el 3 y sin el 4
	ld a,(0e01eh)		;93b2   ; 0xE01E jefes vencidos (b7:593D)
	bit 3,a		;93b5
	ret z			;93b7
	bit 4,a		;93b8
	ret nz			;93ba
	jp aparece		;93bb   ; aparece: la condicion se ha cumplido
jefe4:		; con el jefe 4
	ld a,(0e01eh)		;93be   ; 0xE01E jefes vencidos (b7:593D)
	bit 4,a		;93c1
	ret z			;93c3
	jp aparece		;93c4   ; aparece: la condicion se ha cumplido
jefe4_sin_5:		; con el 4 y sin el 5
	ld a,(0e01eh)		;93c7   ; 0xE01E jefes vencidos (b7:593D)
	bit 4,a		;93ca
	ret z			;93cc
	bit 5,a		;93cd
	ret nz			;93cf
	jp aparece		;93d0   ; aparece: la condicion se ha cumplido
jefe5:		; con el jefe 5
	ld a,(0e01eh)		;93d3   ; 0xE01E jefes vencidos (b7:593D)
	bit 5,a		;93d6
	ret z			;93d8
	jp aparece		;93d9   ; aparece: la condicion se ha cumplido
jefe5_sin_6:		; con el 5 y sin el 6
	ld a,(0e01eh)		;93dc   ; 0xE01E jefes vencidos (b7:593D)
	bit 5,a		;93df
	ret z			;93e1
	bit 6,a		;93e2
	ret nz			;93e4
	jp aparece		;93e5   ; aparece: la condicion se ha cumplido
jefe6:		; con el jefe 6
	ld a,(0e01eh)		;93e8   ; 0xE01E jefes vencidos (b7:593D)
	bit 6,a		;93eb
	ret z			;93ed
	jp aparece		;93ee   ; aparece: la condicion se ha cumplido
vida_50:		; con la vida maxima de 0x50 o mas
	ld a,(0e022h)		;93f1   ; 0xE022 vida maxima (b7:4F5B)
	cp 050h		;93f4
	ret c			;93f6
	jp aparece		;93f7   ; aparece: la condicion se ha cumplido
dinero_101:		; (sin uso en la tabla de pantallas) con 101 de dinero o mas (1010 en pantalla)
	ld hl,(0e050h)		;93fa   ; 0xE050 dinero (b7:503E)
	ld de,00065h		;93fd
	or a			;9400   ; sin acarreo
	sbc hl,de		;9401   ; HL - DE
	ret c			;9403
	jp aparece		;9404   ; aparece: la condicion se ha cumplido
vida_menos_80:		; con la vida maxima por debajo de 0x80
	ld a,(0e022h)		;9407   ; 0xE022 vida maxima (b7:4F5B)
	cp 080h		;940a
	ret nc			;940c
	jp aparece		;940d   ; aparece: la condicion se ha cumplido
vida_f0:		; con la vida maxima al tope (0xF0)
	ld a,(0e022h)		;9410   ; 0xE022 vida maxima (b7:4F5B)
	cp 0f0h		;9413
	ret nz			;9415
	jp aparece		;9416   ; aparece: la condicion se ha cumplido
arriba_y_abajo:		; SECRETO: con las teclas ARRIBA y ABAJO pulsadas a la vez (fila 8 = 0x9F)
	ld a,008h		;9419   ; la fila 8 del teclado
	call 00141h		;941b   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cp 09fh		;941e   ; bits 5 (arriba) y 6 (abajo) a 0, los demas a 1
	ret nz			;9420
	jp aparece		;9421   ; aparece: la condicion se ha cumplido
pobre:		; con menos de 50 de dinero
	ld hl,(0e050h)		;9424   ; 0xE050 dinero (b7:503E)
	ld de,00032h		;9427
	or a			;942a   ; sin acarreo
	sbc hl,de		;942b   ; HL - DE
	ret nc			;942d
	jp aparece		;942e   ; aparece: la condicion se ha cumplido
tope_500:		; con el tope de dinero de 500 o mas
	ld hl,(0e04eh)		;9431   ; 0xE04E tope de dinero (b7:5034)
	ld de,001f4h		;9434
	or a			;9437   ; sin acarreo
	sbc hl,de		;9438   ; HL - DE
	ret c			;943a
	jp aparece		;943b   ; aparece: la condicion se ha cumplido
tope_10000:		; con el tope de dinero al maximo (10000)
	ld hl,(0e04eh)		;943e   ; 0xE04E tope de dinero (b7:5034)
	ld de,02710h		;9441
	or a			;9444   ; sin acarreo
	sbc hl,de		;9445   ; HL - DE
	ret nz			;9447
	jp aparece		;9448   ; aparece: la condicion se ha cumplido
objeto_0:		; con el objeto del bit 0 de 0xE01D
	ld a,(0e01dh)		;944b   ; 0xE01D objetos (bits; b7:4E90)
	bit 0,a		;944e
	ret z			;9450
	jp aparece		;9451   ; aparece: la condicion se ha cumplido
return:		; SECRETO: con la tecla RETURN (fila 7 = 0x7F)
	ld a,007h		;9454
	call 00141h		;9456   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cp 07fh		;9459   ; solo el bit 7 de la fila 7: RETURN
	ret nz			;945b
	jp aparece		;945c   ; aparece: la condicion se ha cumplido
todo:		; con todo: 0xE01D = 7, escudo 3, 0xE021 = 2 y espada 6
	ld a,(0e01dh)		;945f   ; 0xE01D objetos (bits; b7:4E90)
	cp 007h		;9462
	ret nz			;9464
	ld a,(0e01fh)		;9465   ; 0xE01F escudo (b7:5868)
	cp 003h		;9468
	ret nz			;946a
	ld a,(0e021h)		;946b   ; 0xE021 objeto 0xE021 (b7:4E85)
	cp 002h		;946e
	ret nz			;9470
	ld a,(0e020h)		;9471   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	cp 006h		;9474
	ret nz			;9476
	jp aparece		;9477   ; aparece: la condicion se ha cumplido
espacio:		; SECRETO: con la barra espaciadora (fila 8 = 0xFE)
	ld a,008h		;947a
	call 00141h		;947c   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cp 0feh		;947f
	ret nz			;9481
	jp aparece		;9482   ; aparece: la condicion se ha cumplido
siete_golpes:		; dar con la espada en los 7 sitios de b4:94BE (cada uno suena, 0x29); con los 7, aparece
	ld a,(0d01eh)		;9485   ; 0xD01E bit 0: la espada fuera
	bit 0,a		;9488
	ret z			;948a
	ld hl,094beh		;948b
	ld a,(0e09eh)		;948e   ; 0xE09E: los sitios ya dados (bits)
	ld c,a			;9491
	ld b,007h		;9492
L_9494:
	ld d,(hl)			;9494   ; Y, X del sitio
	inc hl			;9495
	ld e,(hl)			;9496
	inc hl			;9497
	ex de,hl			;9498
	rrc c		;9499   ; este ya estaba
	jr c,L_94AF		;949b
	call L_94D5		;949d   ; la espada en el sitio?
	jr nz,L_94AF		;94a0
	push hl			;94a2
	push de			;94a3
	push bc			;94a4
	ld a,029h		;94a5   ; sonido 0x29
	call 0404ch		;94a7   ; sonido 0x29
	pop bc			;94aa
	pop de			;94ab
	pop hl			;94ac
	set 7,c		;94ad   ; dado
L_94AF:
	ex de,hl			;94af
	djnz L_9494		;94b0
	rrc c		;94b2
	ld a,c			;94b4
	ld (0e09eh),a		;94b5
	cp 07fh		;94b8   ; los 7 bits: aparece
	ret nz			;94ba
	jp aparece		;94bb   ; aparece: la condicion se ha cumplido

; ----------------------------------------------------------------------
; DATOS sitios_94BE: los 7 sitios (Y, X) de b4:9485
;   0x94be..0x94cc  (14 bytes)
DATA_sitios_94BE:
	defw 01070h,02030h,04010h,05050h,07020h,08070h,09040h	; 94be

; ======================================================================
; CODIGO 0x94cc..0x963c  (368 bytes)
; ======================================================================


espada_en:		; Z si la espada (0xD01E bit 0, 0xD031, 0xD032) esta en la casilla de 16x16 H (Y), L (X)
	or a			;94cc
	ld a,(0d01eh)		;94cd
	xor 001h		;94d0
	bit 0,a		;94d2
	ret nz			;94d4
L_94D5:
	ld a,(0d031h)		;94d5   ; la Y de la espada (0xD031) - 8, en la rejilla de 16...
	add a,0f8h		;94d8
	and 0f0h		;94da
	cp h			;94dc   ; ...es la del sitio?
	ret nz			;94dd
	ld a,(0d032h)		;94de   ; la X de la espada + 8, en la rejilla de 16...
	add a,008h		;94e1
	and 0f0h		;94e3
	cp l			;94e5   ; ...es la del sitio?
	ret			;94e6
golpe_40a0:		; dar con la espada en (0x40, 0xA0)
	ld hl,040a0h		;94e7
golpe_hl:		; dar con la espada en H, L
	call espada_en		;94ea   ; espada_en: Z si la espada
	ret nz			;94ed
	jp aparece		;94ee   ; aparece: la condicion se ha cumplido
golpe_1060:		; en (0x10, 0x60)
	ld hl,01060h		;94f1
	jr golpe_hl		;94f4
golpe_3080:		; en (0x30, 0x80)
	ld hl,03080h		;94f6
	jr golpe_hl		;94f9
golpe_2090:		; en (0x20, 0x90)
	ld hl,02090h		;94fb
	jr golpe_hl		;94fe
golpe_70a0:		; en (0x70, 0xA0)
	ld hl,070a0h		;9500
	jr golpe_hl		;9503
golpe_6020:		; en (0x60, 0x20)
	ld hl,06020h		;9505
	jr golpe_hl		;9508
golpe_5040:		; en (0x50, 0x40)
	ld hl,05040h		;950a
	jr golpe_hl		;950d
golpe_7040:		; en (0x70, 0x40)
	ld hl,07040h		;950f
	jr golpe_hl		;9512
golpe_5070:		; en (0x50, 0x70)
	ld hl,05070h		;9514
	jr golpe_hl		;9517
golpe_3050:		; en (0x30, 0x50)
	ld hl,03050h		;9519
	jr golpe_hl		;951c
rota_57:		; con la casilla 0x57 rota (vale 1 en 0xEE00)
	ld a,(0ee57h)		;951e
rota:		; A = 1: aparece
	cp 001h		;9521
	ret nz			;9523
	jp aparece		;9524   ; aparece: la condicion se ha cumplido
rota_4d:		; con la casilla 0x4D rota
	ld a,(0ee4dh)		;9527
	jr rota		;952a
rota_2a:		; con la casilla 0x2A rota
	ld a,(0ee2ah)		;952c
	jr rota		;952f
rota_4d_b:		; con la casilla 0x4D rota
	ld a,(0ee4dh)		;9531
	jr rota		;9534
rota_2b:		; con la casilla 0x2B rota
	ld a,(0ee2bh)		;9536
	jr rota		;9539
rompe_1:		; al romper una casilla (0xE09D)
	ld a,(0e09dh)		;953b
	or a			;953e
	ret z			;953f
	jp aparece		;9540   ; aparece: la condicion se ha cumplido
sin_romper_6:		; sin romper nada y venciendo 6
	ld a,(0e09dh)		;9543
	or a			;9546
	ret nz			;9547
	ld a,(0e049h)		;9548   ; 0xE049 enemigos vencidos (b7:5C25)
	cp 006h		;954b
	ret c			;954d
	jp aparece		;954e   ; aparece: la condicion se ha cumplido
rompe_5:		; al romper 5 casillas
	ld a,(0e09dh)		;9551
	cp 005h		;9554
	ret c			;9556
	jp aparece		;9557   ; aparece: la condicion se ha cumplido
final:		; LA ULTIMA: los 7 cristales (0xE05F = 0x7F), 31 casillas rotas y la espada en (0x50, 0x60)
	ld a,(0e05fh)		;955a   ; 0xE05F cristales (b7:5075)
	cp 07fh		;955d
	ret nz			;955f
	ld a,(0e09dh)		;9560
	cp 01fh		;9563
	ret c			;9565
	ld hl,05060h		;9566
	jp golpe_hl		;9569   ; golpe_hl: dar con la espada en H, L
espera_1000:		; SECRETO: esperar 1000 cuadros en la pantalla (0xE09E cuenta)
	ld hl,(0e09eh)		;956c
	inc hl			;956f
	ld (0e09eh),hl		;9570
	ld de,003e8h		;9573
	or a			;9576   ; sin acarreo
	sbc hl,de		;9577   ; HL - DE
	ret c			;9579
	jp aparece		;957a   ; aparece: la condicion se ha cumplido
golpes_10:		; dar 10 veces con la espada en (0x50, 0x40) (sonido 0x29 cada una)
	ld b,00ah		;957d
	ld hl,05040h		;957f
L_9582:
	call espada_en		;9582   ; la espada ahi?
	jr z,L_958C		;9585
	xor a			;9587   ; no: se puede volver a dar
	ld (0e09fh),a		;9588
	ret			;958b
L_958C:
	ld a,(0e09fh)		;958c   ; una por espadazo (0xE09F)
	or a			;958f
	ret nz			;9590
	inc a			;9591
	ld (0e09fh),a		;9592
	push bc			;9595
	ld a,029h		;9596
	call 0404ch		;9598   ; sonido 0x29
	pop bc			;959b
	ld hl,0e09eh		;959c   ; 0xE09E: cuantas
	inc (hl)			;959f
	ld a,(hl)			;95a0
	cp b			;95a1
	ret c			;95a2
	jp aparece		;95a3   ; aparece: la condicion se ha cumplido
golpes_3_6030:		; 3 veces en (0x60, 0x30)
	ld hl,06030h		;95a6
	ld b,003h		;95a9
	jr L_9582		;95ab
golpes_3_a020:		; 3 veces en (0xA0, 0x20)
	ld hl,0a020h		;95ad
	ld b,003h		;95b0
	jr L_9582		;95b2
quieto_500:		; SECRETO: 500 cuadros sin tocar el mando (0xE001 = 4); moverse lo vuelve a 0
	ld a,(0e001h)		;95b4   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	cp 004h		;95b7
	jr z,L_95C2		;95b9
a_cero:		; 0xE09E = 0
	xor a			;95bb
	ld l,a			;95bc
	ld h,a			;95bd
	ld (0e09eh),hl		;95be
	ret			;95c1
L_95C2:
	ld hl,(0e09eh)		;95c2
	inc hl			;95c5
	ld (0e09eh),hl		;95c6
	or a			;95c9
	ld de,001f4h		;95ca
	sbc hl,de		;95cd
	ret c			;95cf
	jp aparece		;95d0   ; aparece: la condicion se ha cumplido
quieto_sin_espada:		; 500 cuadros quieto y sin la espada fuera
	ld a,(0d01eh)		;95d3
	bit 0,a		;95d6
	jr nz,a_cero		;95d8
	jr L_95C2		;95da
en_4880:		; ponerse en Y 0x48, X 0x80 exactos
	ld a,(0d001h)		;95dc   ; 0xD001 Y de Kelesis
	cp 048h		;95df
	ret nz			;95e1
	ld a,(0d002h)		;95e2   ; 0xD002 X de Kelesis
	cp 080h		;95e5
	ret nz			;95e7
	jp aparece		;95e8   ; aparece: la condicion se ha cumplido
nunca:		; nada (no aparece)
	ret			;95eb
sin_jefe0_objeto1:		; sin el jefe 0 vencido y con el objeto del bit 1 de 0xE01D
	ld a,(0e01eh)		;95ec   ; 0xE01E jefes vencidos (b7:593D)
	bit 0,a		;95ef
	ret nz			;95f1
	ld a,(0e01dh)		;95f2   ; 0xE01D objetos (bits; b7:4E90)
	bit 1,a		;95f5
	ret z			;95f7
	jp aparece		;95f8   ; aparece: la condicion se ha cumplido
suerte:		; SECRETO: solo si el numero al azar de la pantalla (0xE0A5, b7:4B39) es 0: 1 de cada 65536 entradas
	ld hl,(0e0a5h)		;95fb
	ld a,h			;95fe   ; HL = 0?
	or l			;95ff
	ret nz			;9600
	jp aparece		;9601   ; aparece: la condicion se ha cumplido
stop:		; SECRETO: pulsando STOP en la pantalla (0xE0A7, b5:BEF6)
	ld a,(0e0a7h)		;9604
	or a			;9607
	ret z			;9608
	jp aparece		;9609   ; aparece: la condicion se ha cumplido
secuencia_10:		; SECRETO: las 10 direcciones de b4:963C, soltando entre una y otra
	ld a,(0e001h)		;960c   ; suelto: 0xE09F = 4
	cp 004h		;960f
	jr nz,L_9617		;9611
	ld (0e09fh),a		;9613
	ret			;9616
L_9617:
	ld hl,0e09fh		;9617   ; la misma de antes: nada
	cp (hl)			;961a
	ret z			;961b
	ld hl,0e09eh		;961c   ; la que toca en la secuencia?
	ld e,(hl)			;961f
	ld d,000h		;9620
	ld hl,0963ch		;9622
	add hl,de			;9625
	cp (hl)			;9626
	jr z,L_962E		;9627
	xor a			;9629   ; no: vuelta a empezar
	ld (0e09eh),a		;962a
	ret			;962d
L_962E:
	ld (0e09fh),a		;962e   ; bien: una mas
	ld hl,0e09eh		;9631
	inc (hl)			;9634
	ld a,(hl)			;9635
	cp 00ah		;9636   ; las 10
	ret nz			;9638
	jp aparece		;9639   ; aparece: la condicion se ha cumplido

; ----------------------------------------------------------------------
; DATOS secuencia_963C: derecha, derecha, izquierda, izquierda, arriba, abajo,
;   izquierda, abajo, abajo, abajo (0xE001: 7 der, 1 izq, 5 arriba, 3 abajo)
;   0x963c..0x9646  (10 bytes)
DATA_secuencia_963C:
	defb 007h,007h,001h,001h,005h,003h,001h,003h,003h,003h	; 963c  ..........

; ======================================================================
; CODIGO 0x9646..0x9676  (48 bytes)
; ======================================================================


secuencia_sonido:		; SECRETO: izquierda, derecha, izquierda, derecha, izquierda, derecha (b4:9676) en la pantalla 0x8E: la entrada de la PRUEBA DE SONIDO
	ld a,(0e001h)		;9646   ; suelto: 0xE09F = 4
	cp 004h		;9649
	jr nz,L_9651		;964b
	ld (0e09fh),a		;964d
	ret			;9650
L_9651:
	ld hl,0e09fh		;9651   ; la misma de antes: nada
	cp (hl)			;9654
	ret z			;9655
	ld hl,0e09eh		;9656   ; la que toca en la secuencia?
	ld e,(hl)			;9659
	ld d,000h		;965a
	ld hl,09676h		;965c
	add hl,de			;965f
	cp (hl)			;9660
	jr z,L_9668		;9661
	xor a			;9663   ; no: vuelta a empezar
	ld (0e09eh),a		;9664
	ret			;9667
L_9668:
	ld (0e09fh),a		;9668   ; bien: una mas
	ld hl,0e09eh		;966b
	inc (hl)			;966e
	ld a,(hl)			;966f
	cp 006h		;9670   ; las 6
	ret nz			;9672
	jp aparece		;9673   ; aparece: la condicion se ha cumplido

; ----------------------------------------------------------------------
; DATOS secuencia_9676: izquierda, derecha, izquierda, derecha, izquierda,
;   derecha
;   0x9676..0x967c  (6 bytes)
DATA_secuencia_9676:
	defb 001h,007h,001h,007h,001h,007h	; 9676

; ----------------------------------------------------------------------
; DATOS compras: la rutina de cada cosa que se compra o se recibe (0xE097):
;   espadas, armaduras, escudos, los 3 objetos, los 7 cristales, 14 aumentos
;   de vida, 15 bolsas y el objeto 0x0C
;   0x967c..0x96e4  (104 bytes)
DATA_compras:
	defw 096e6h,096ech,096f8h,096feh,0970ah,09710h,0971ch,09725h	; 967c
	defw 0972eh,09737h,09740h,09749h,09752h,0975bh,09764h,0976dh	; 968c
	defw 09776h,0977fh,09788h,09791h,0979ah,097a3h,097ach,097b5h	; 969c
	defw 097beh,097c7h,097d0h,097d9h,097e2h,097ebh,097f4h,097fdh	; 96ac
	defw 09806h,0980fh,09818h,09821h,0982ah,09833h,0983ch,09845h	; 96bc
	defw 0984eh,09857h,09860h,09869h,09872h,096e6h,0970ah,0987bh	; 96cc
	defw 0987bh,0987bh,0987bh,0987bh	; 96dc  -> da_objeto_0c da_objeto_0c da_objeto_0c da_objeto_0c

; ======================================================================
; CODIGO 0x96e4..0x9889  (421 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== lo que se compra o se recibe (tabla b4:967C por 0xE097): acarreo = no se puede (falta el anterior o ya esta) =====
; ===== lo que se compra o se recibe (tabla b4:967C por 0xE097): acarreo = no se puede (falta el anterior o ya esta) =====
; ----------------------------------------------------------------------
no_puede:		; acarreo: no se puede
	scf			;96e4   ; acarreo: si
	ret			;96e5
da_espada_1:		; la espada 1: 0xE020 = 2
	ld a,002h		;96e6
	ld (0e020h),a		;96e8   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	ret			;96eb
da_espada_2:		; la espada 2 (hace falta la 1): 0xE020 = 6
	ld a,(0e020h)		;96ec   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	or a			;96ef
	jr z,no_puede		;96f0
	ld a,006h		;96f2
	ld (0e020h),a		;96f4   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	ret			;96f7
da_armadura_1:		; la armadura 1: 0xE021 = 1
	ld a,001h		;96f8
	ld (0e021h),a		;96fa   ; 0xE021 objeto 0xE021 (b7:4E85)
	ret			;96fd
da_armadura_2:		; la armadura 2 (hace falta la 1): 0xE021 = 2
	ld a,(0e021h)		;96fe   ; 0xE021 objeto 0xE021 (b7:4E85)
	or a			;9701
	jr z,no_puede		;9702
	ld a,002h		;9704
	ld (0e021h),a		;9706   ; 0xE021 objeto 0xE021 (b7:4E85)
	ret			;9709
da_escudo_1:		; el escudo 1: 0xE01F = 1
	ld a,001h		;970a
	ld (0e01fh),a		;970c   ; 0xE01F escudo (b7:5868)
	ret			;970f
da_escudo_2:		; el escudo 2 (hace falta el 1): 0xE01F = 3
	ld a,(0e01fh)		;9710   ; 0xE01F escudo (b7:5868)
	or a			;9713
	jr z,no_puede		;9714
	ld a,003h		;9716
	ld (0e01fh),a		;9718   ; 0xE01F escudo (b7:5868)
	ret			;971b
da_objeto_2:		; el objeto del bit 2 de 0xE01D
	ld a,(0e01dh)		;971c   ; 0xE01D objetos (bits; b7:4E90)
	set 2,a		;971f
	ld (0e01dh),a		;9721   ; 0xE01D objetos (bits; b7:4E90)
	ret			;9724
da_objeto_1:		; el objeto del bit 1 de 0xE01D
	ld a,(0e01dh)		;9725   ; 0xE01D objetos (bits; b7:4E90)
	set 1,a		;9728
	ld (0e01dh),a		;972a   ; 0xE01D objetos (bits; b7:4E90)
	ret			;972d
da_objeto_0:		; el objeto del bit 0 de 0xE01D
	ld a,(0e01dh)		;972e   ; 0xE01D objetos (bits; b7:4E90)
	set 0,a		;9731
	ld (0e01dh),a		;9733   ; 0xE01D objetos (bits; b7:4E90)
	ret			;9736
da_cristal_0:		; el cristal 0 (0xE05F bit 0)
	ld a,(0e05fh)		;9737   ; 0xE05F cristales (b7:5075)
	set 0,a		;973a
	ld (0e05fh),a		;973c   ; 0xE05F cristales (b7:5075)
	ret			;973f
da_cristal_1:		; el cristal 1 (0xE05F bit 1)
	ld a,(0e05fh)		;9740   ; 0xE05F cristales (b7:5075)
	set 1,a		;9743
	ld (0e05fh),a		;9745   ; 0xE05F cristales (b7:5075)
	ret			;9748
da_cristal_2:		; el cristal 2 (0xE05F bit 2)
	ld a,(0e05fh)		;9749   ; 0xE05F cristales (b7:5075)
	set 2,a		;974c
	ld (0e05fh),a		;974e   ; 0xE05F cristales (b7:5075)
	ret			;9751
da_cristal_3:		; el cristal 3 (0xE05F bit 3)
	ld a,(0e05fh)		;9752   ; 0xE05F cristales (b7:5075)
	set 3,a		;9755
	ld (0e05fh),a		;9757   ; 0xE05F cristales (b7:5075)
	ret			;975a
da_cristal_4:		; el cristal 4 (0xE05F bit 4)
	ld a,(0e05fh)		;975b   ; 0xE05F cristales (b7:5075)
	set 4,a		;975e
	ld (0e05fh),a		;9760   ; 0xE05F cristales (b7:5075)
	ret			;9763
da_cristal_5:		; el cristal 5 (0xE05F bit 5)
	ld a,(0e05fh)		;9764   ; 0xE05F cristales (b7:5075)
	set 5,a		;9767
	ld (0e05fh),a		;9769   ; 0xE05F cristales (b7:5075)
	ret			;976c
da_cristal_6:		; el cristal 6 (0xE05F bit 6)
	ld a,(0e05fh)		;976d   ; 0xE05F cristales (b7:5075)
	set 6,a		;9770
	ld (0e05fh),a		;9772   ; 0xE05F cristales (b7:5075)
	ret			;9775
da_vida_0:		; un aumento de vida (0xE061 bit 0)
	ld a,(0e061h)		;9776   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 0,a		;9779
	ld (0e061h),a		;977b   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;977e
da_vida_1:		; un aumento de vida (0xE061 bit 1)
	ld a,(0e061h)		;977f   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 1,a		;9782
	ld (0e061h),a		;9784   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;9787
da_vida_2:		; un aumento de vida (0xE061 bit 2)
	ld a,(0e061h)		;9788   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 2,a		;978b
	ld (0e061h),a		;978d   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;9790
da_vida_3:		; un aumento de vida (0xE061 bit 3)
	ld a,(0e061h)		;9791   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 3,a		;9794
	ld (0e061h),a		;9796   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;9799
da_vida_4:		; un aumento de vida (0xE061 bit 4)
	ld a,(0e061h)		;979a   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 4,a		;979d
	ld (0e061h),a		;979f   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;97a2
da_vida_5:		; un aumento de vida (0xE061 bit 5)
	ld a,(0e061h)		;97a3   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 5,a		;97a6
	ld (0e061h),a		;97a8   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;97ab
da_vida_6:		; un aumento de vida (0xE061 bit 6)
	ld a,(0e061h)		;97ac   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 6,a		;97af
	ld (0e061h),a		;97b1   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;97b4
da_vida_7:		; un aumento de vida (0xE061 bit 7)
	ld a,(0e061h)		;97b5   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 7,a		;97b8
	ld (0e061h),a		;97ba   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;97bd
da_vida_8:		; un aumento de vida (0xE062 bit 0)
	ld a,(0e062h)		;97be
	set 0,a		;97c1
	ld (0e062h),a		;97c3
	ret			;97c6
da_vida_9:		; un aumento de vida (0xE062 bit 1)
	ld a,(0e062h)		;97c7
	set 1,a		;97ca
	ld (0e062h),a		;97cc
	ret			;97cf
da_vida_10:		; un aumento de vida (0xE062 bit 2)
	ld a,(0e062h)		;97d0
	set 2,a		;97d3
	ld (0e062h),a		;97d5
	ret			;97d8
da_vida_11:		; un aumento de vida (0xE062 bit 3)
	ld a,(0e062h)		;97d9
	set 3,a		;97dc
	ld (0e062h),a		;97de
	ret			;97e1
da_vida_12:		; un aumento de vida (0xE062 bit 4)
	ld a,(0e062h)		;97e2
	set 4,a		;97e5
	ld (0e062h),a		;97e7
	ret			;97ea
da_vida_13:		; un aumento de vida (0xE062 bit 5)
	ld a,(0e062h)		;97eb
	set 5,a		;97ee
	ld (0e062h),a		;97f0
	ret			;97f3
da_bolsa_0:		; una bolsa de dinero (0xE063 bit 0)
	ld a,(0e063h)		;97f4   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 0,a		;97f7
	ld (0e063h),a		;97f9   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;97fc
da_bolsa_1:		; una bolsa de dinero (0xE063 bit 1)
	ld a,(0e063h)		;97fd   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 1,a		;9800
	ld (0e063h),a		;9802   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;9805
da_bolsa_2:		; una bolsa de dinero (0xE063 bit 2)
	ld a,(0e063h)		;9806   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 2,a		;9809
	ld (0e063h),a		;980b   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;980e
da_bolsa_3:		; una bolsa de dinero (0xE063 bit 3)
	ld a,(0e063h)		;980f   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 3,a		;9812
	ld (0e063h),a		;9814   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;9817
da_bolsa_4:		; una bolsa de dinero (0xE063 bit 4)
	ld a,(0e063h)		;9818   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 4,a		;981b
	ld (0e063h),a		;981d   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;9820
da_bolsa_5:		; una bolsa de dinero (0xE063 bit 5)
	ld a,(0e063h)		;9821   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 5,a		;9824
	ld (0e063h),a		;9826   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;9829
da_bolsa_6:		; una bolsa de dinero (0xE063 bit 6)
	ld a,(0e063h)		;982a   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 6,a		;982d
	ld (0e063h),a		;982f   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;9832
da_bolsa_7:		; una bolsa de dinero (0xE063 bit 7)
	ld a,(0e063h)		;9833   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 7,a		;9836
	ld (0e063h),a		;9838   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;983b
da_bolsa_8:		; una bolsa de dinero (0xE064 bit 0)
	ld a,(0e064h)		;983c
	set 0,a		;983f
	ld (0e064h),a		;9841
	ret			;9844
da_bolsa_9:		; una bolsa de dinero (0xE064 bit 1)
	ld a,(0e064h)		;9845
	set 1,a		;9848
	ld (0e064h),a		;984a
	ret			;984d
da_bolsa_10:		; una bolsa de dinero (0xE064 bit 2)
	ld a,(0e064h)		;984e
	set 2,a		;9851
	ld (0e064h),a		;9853
	ret			;9856
da_bolsa_11:		; una bolsa de dinero (0xE064 bit 3)
	ld a,(0e064h)		;9857
	set 3,a		;985a
	ld (0e064h),a		;985c
	ret			;985f
da_bolsa_12:		; una bolsa de dinero (0xE064 bit 4)
	ld a,(0e064h)		;9860
	set 4,a		;9863
	ld (0e064h),a		;9865
	ret			;9868
da_bolsa_13:		; una bolsa de dinero (0xE064 bit 5)
	ld a,(0e064h)		;9869
	set 5,a		;986c
	ld (0e064h),a		;986e
	ret			;9871
da_bolsa_14:		; una bolsa de dinero (0xE064 bit 6)
	ld a,(0e064h)		;9872
	set 6,a		;9875
	ld (0e064h),a		;9877
	ret			;987a
da_objeto_0c:		; un objeto 0x0C mas (0xE0A4, como mucho 3)
	ld a,(0e0a4h)		;987b   ; 0xE0A4 objetos 0x0C que se tienen (b7:4EB4)
	cp 003h		;987e
	jp z,no_puede		;9880   ; no_puede: acarreo
	or a			;9883
	inc a			;9884
	ld (0e0a4h),a		;9885   ; 0xE0A4 objetos 0x0C que se tienen (b7:4EB4)
	ret			;9888

; ----------------------------------------------------------------------
; DATOS se_vende: la comprobacion de cada cosa antes de ponerla en el
;   mostrador (0xE097): acarreo si ya se tiene
;   0x9889..0x98f1  (104 bytes)
DATA_se_vende:
	defw 098f3h,098fah,09903h,0990ah,09913h,0991ah,09923h,0992bh	; 9889
	defw 09933h,0993bh,09943h,0994bh,09953h,0995bh,09963h,0996bh	; 9899
	defw 09973h,0997bh,09983h,0998bh,09993h,0999bh,099a3h,099abh	; 98a9
	defw 099b3h,099bbh,099c3h,099cbh,099d3h,099dbh,099e3h,099ebh	; 98b9
	defw 099f3h,099fbh,09a03h,09a0bh,09a13h,09a1bh,09a23h,09a2bh	; 98c9
	defw 09a33h,09a3bh,09a43h,09a4bh,09a53h,098f3h,09913h,098f1h	; 98d9
	defw 098f1h,098f1h,098f1h,098f1h	; 98e9  -> se_puede se_puede se_puede se_puede

; ======================================================================
; CODIGO 0x98f1..0x9ac1  (464 bytes)
; ======================================================================


se_puede:		; sin acarreo: se puede poner
	or a			;98f1
	ret			;98f2
ya_espada:		; acarreo si ya se tiene (0xE020 distinto de 0)
	ld a,(0e020h)		;98f3   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	or a			;98f6
	jr nz,ya_esta		;98f7
	ret			;98f9
ya_espada_6:		; acarreo si 0xE020 ya es 6
	ld a,(0e020h)		;98fa   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	cp 006h		;98fd
	jr z,ya_esta		;98ff
	or a			;9901
	ret			;9902
ya_armadura:		; acarreo si ya se tiene (0xE021 distinto de 0)
	ld a,(0e021h)		;9903   ; 0xE021 objeto 0xE021 (b7:4E85)
	or a			;9906
	jr nz,ya_esta		;9907
	ret			;9909
ya_armadura_2:		; acarreo si 0xE021 ya es 2
	ld a,(0e021h)		;990a   ; 0xE021 objeto 0xE021 (b7:4E85)
	cp 002h		;990d
	jr z,ya_esta		;990f
	or a			;9911
	ret			;9912
ya_escudo:		; acarreo si ya se tiene (0xE01F distinto de 0)
	ld a,(0e01fh)		;9913   ; 0xE01F escudo (b7:5868)
	or a			;9916
	jr nz,ya_esta		;9917
	ret			;9919
ya_escudo_2:		; acarreo si 0xE01F ya es 2
	ld a,(0e01fh)		;991a   ; 0xE01F escudo (b7:5868)
	cp 002h		;991d
	jr z,ya_esta		;991f
	or a			;9921
	ret			;9922
ya_objeto_b2:		; acarreo si ya se tiene (0xE01D bit 2): no se pone en el mostrador
	ld a,(0e01dh)		;9923   ; 0xE01D objetos (bits; b7:4E90)
	bit 2,a		;9926
	jr nz,ya_esta		;9928
	ret			;992a
ya_objeto_b1:		; acarreo si ya se tiene (0xE01D bit 1): no se pone en el mostrador
	ld a,(0e01dh)		;992b   ; 0xE01D objetos (bits; b7:4E90)
	bit 1,a		;992e
	ret z			;9930
ya_esta:		; acarreo: ya se tiene
	scf			;9931   ; acarreo: si
	ret			;9932
ya_objeto_b0:		; acarreo si ya se tiene (0xE01D bit 0): no se pone en el mostrador
	ld a,(0e01dh)		;9933   ; 0xE01D objetos (bits; b7:4E90)
	bit 0,a		;9936
	jr nz,ya_esta		;9938
	ret			;993a
ya_cristal_b0:		; acarreo si ya se tiene (0xE05F bit 0): no se pone en el mostrador
	ld a,(0e05fh)		;993b   ; 0xE05F cristales (b7:5075)
	bit 0,a		;993e
	jr nz,ya_esta		;9940
	ret			;9942
ya_cristal_b1:		; acarreo si ya se tiene (0xE05F bit 1): no se pone en el mostrador
	ld a,(0e05fh)		;9943   ; 0xE05F cristales (b7:5075)
	bit 1,a		;9946
	jr nz,ya_esta		;9948
	ret			;994a
ya_cristal_b2:		; acarreo si ya se tiene (0xE05F bit 2): no se pone en el mostrador
	ld a,(0e05fh)		;994b   ; 0xE05F cristales (b7:5075)
	bit 2,a		;994e
	jr nz,ya_esta		;9950
	ret			;9952
ya_cristal_b3:		; acarreo si ya se tiene (0xE05F bit 3): no se pone en el mostrador
	ld a,(0e05fh)		;9953   ; 0xE05F cristales (b7:5075)
	bit 3,a		;9956
	jr nz,ya_esta		;9958
	ret			;995a
ya_cristal_b4:		; acarreo si ya se tiene (0xE05F bit 4): no se pone en el mostrador
	ld a,(0e05fh)		;995b   ; 0xE05F cristales (b7:5075)
	bit 4,a		;995e
	jr nz,ya_esta		;9960
	ret			;9962
ya_cristal_b5:		; acarreo si ya se tiene (0xE05F bit 5): no se pone en el mostrador
	ld a,(0e05fh)		;9963   ; 0xE05F cristales (b7:5075)
	bit 5,a		;9966
	jr nz,ya_esta		;9968
	ret			;996a
ya_cristal_b6:		; acarreo si ya se tiene (0xE05F bit 6): no se pone en el mostrador
	ld a,(0e05fh)		;996b   ; 0xE05F cristales (b7:5075)
	bit 6,a		;996e
	jr nz,ya_esta		;9970
	ret			;9972
ya_vida_b0:		; acarreo si ya se tiene (0xE061 bit 0): no se pone en el mostrador
	ld a,(0e061h)		;9973   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 0,a		;9976
	jr nz,ya_esta_b		;9978
	ret			;997a
ya_vida_b1:		; acarreo si ya se tiene (0xE061 bit 1): no se pone en el mostrador
	ld a,(0e061h)		;997b   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 1,a		;997e
	jr nz,ya_esta_b		;9980
	ret			;9982
ya_vida_b2:		; acarreo si ya se tiene (0xE061 bit 2): no se pone en el mostrador
	ld a,(0e061h)		;9983   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 2,a		;9986
	jr nz,ya_esta_b		;9988
	ret			;998a
ya_vida_b3:		; acarreo si ya se tiene (0xE061 bit 3): no se pone en el mostrador
	ld a,(0e061h)		;998b   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 3,a		;998e
	jr nz,ya_esta_b		;9990
	ret			;9992
ya_vida_b4:		; acarreo si ya se tiene (0xE061 bit 4): no se pone en el mostrador
	ld a,(0e061h)		;9993   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 4,a		;9996
	jr nz,ya_esta_b		;9998
	ret			;999a
ya_vida_b5:		; acarreo si ya se tiene (0xE061 bit 5): no se pone en el mostrador
	ld a,(0e061h)		;999b   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 5,a		;999e
	jr nz,ya_esta_b		;99a0
	ret			;99a2
ya_vida_b6:		; acarreo si ya se tiene (0xE061 bit 6): no se pone en el mostrador
	ld a,(0e061h)		;99a3   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 6,a		;99a6
	jr nz,ya_esta_b		;99a8
	ret			;99aa
ya_vida_b7:		; acarreo si ya se tiene (0xE061 bit 7): no se pone en el mostrador
	ld a,(0e061h)		;99ab   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 7,a		;99ae
	ret z			;99b0
ya_esta_b:		; acarreo: ya se tiene
	scf			;99b1   ; acarreo: si
	ret			;99b2
ya_vida8_b0:		; acarreo si ya se tiene (0xE062 bit 0): no se pone en el mostrador
	ld a,(0e062h)		;99b3
	bit 0,a		;99b6
	jr nz,ya_esta_b		;99b8
	ret			;99ba
ya_vida8_b1:		; acarreo si ya se tiene (0xE062 bit 1): no se pone en el mostrador
	ld a,(0e062h)		;99bb
	bit 1,a		;99be
	jr nz,ya_esta_b		;99c0
	ret			;99c2
ya_vida8_b2:		; acarreo si ya se tiene (0xE062 bit 2): no se pone en el mostrador
	ld a,(0e062h)		;99c3
	bit 2,a		;99c6
	jr nz,ya_esta_b		;99c8
	ret			;99ca
ya_vida8_b3:		; acarreo si ya se tiene (0xE062 bit 3): no se pone en el mostrador
	ld a,(0e062h)		;99cb
	bit 3,a		;99ce
	jr nz,ya_esta_b		;99d0
	ret			;99d2
ya_vida8_b4:		; acarreo si ya se tiene (0xE062 bit 4): no se pone en el mostrador
	ld a,(0e062h)		;99d3
	bit 4,a		;99d6
	jr nz,ya_esta_b		;99d8
	ret			;99da
ya_vida8_b5:		; acarreo si ya se tiene (0xE062 bit 5): no se pone en el mostrador
	ld a,(0e062h)		;99db
	bit 5,a		;99de
	jr nz,ya_esta_b		;99e0
	ret			;99e2
ya_bolsa_b0:		; acarreo si ya se tiene (0xE063 bit 0): no se pone en el mostrador
	ld a,(0e063h)		;99e3   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 0,a		;99e6
	jr nz,ya_esta_b		;99e8
	ret			;99ea
ya_bolsa_b1:		; acarreo si ya se tiene (0xE063 bit 1): no se pone en el mostrador
	ld a,(0e063h)		;99eb   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 1,a		;99ee
	jr nz,ya_esta_b		;99f0
	ret			;99f2
ya_bolsa_b2:		; acarreo si ya se tiene (0xE063 bit 2): no se pone en el mostrador
	ld a,(0e063h)		;99f3   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 2,a		;99f6
	jr nz,L_9A31		;99f8
	ret			;99fa
ya_bolsa_b3:		; acarreo si ya se tiene (0xE063 bit 3): no se pone en el mostrador
	ld a,(0e063h)		;99fb   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 3,a		;99fe
	jr nz,L_9A31		;9a00
	ret			;9a02
ya_bolsa_b4:		; acarreo si ya se tiene (0xE063 bit 4): no se pone en el mostrador
	ld a,(0e063h)		;9a03   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 4,a		;9a06
	jr nz,L_9A31		;9a08
	ret			;9a0a
ya_bolsa_b5:		; acarreo si ya se tiene (0xE063 bit 5): no se pone en el mostrador
	ld a,(0e063h)		;9a0b   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 5,a		;9a0e
	jr nz,L_9A31		;9a10
	ret			;9a12
ya_bolsa_b6:		; acarreo si ya se tiene (0xE063 bit 6): no se pone en el mostrador
	ld a,(0e063h)		;9a13   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 6,a		;9a16
	jr nz,L_9A31		;9a18
	ret			;9a1a
ya_bolsa_b7:		; acarreo si ya se tiene (0xE063 bit 7): no se pone en el mostrador
	ld a,(0e063h)		;9a1b   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 7,a		;9a1e
	jr nz,L_9A31		;9a20
	ret			;9a22
ya_bolsa8_b0:		; acarreo si ya se tiene (0xE064 bit 0): no se pone en el mostrador
	ld a,(0e064h)		;9a23
	bit 0,a		;9a26
	jr nz,L_9A31		;9a28
	ret			;9a2a
ya_bolsa8_b1:		; acarreo si ya se tiene (0xE064 bit 1): no se pone en el mostrador
	ld a,(0e064h)		;9a2b
	bit 1,a		;9a2e
	ret z			;9a30
L_9A31:
	scf			;9a31   ; acarreo: si
	ret			;9a32
ya_bolsa8_b2:		; acarreo si ya se tiene (0xE064 bit 2): no se pone en el mostrador
	ld a,(0e064h)		;9a33
	bit 2,a		;9a36
	jr nz,L_9A31		;9a38
	ret			;9a3a
ya_bolsa8_b3:		; acarreo si ya se tiene (0xE064 bit 3): no se pone en el mostrador
	ld a,(0e064h)		;9a3b
	bit 3,a		;9a3e
	jr nz,L_9A31		;9a40
	ret			;9a42
ya_bolsa8_b4:		; acarreo si ya se tiene (0xE064 bit 4): no se pone en el mostrador
	ld a,(0e064h)		;9a43
	bit 4,a		;9a46
	jr nz,L_9A31		;9a48
	ret			;9a4a
ya_bolsa8_b5:		; acarreo si ya se tiene (0xE064 bit 5): no se pone en el mostrador
	ld a,(0e064h)		;9a4b
	bit 5,a		;9a4e
	jr nz,L_9A31		;9a50
	ret			;9a52
ya_bolsa8_b6:		; acarreo si ya se tiene (0xE064 bit 6): no se pone en el mostrador
	ld a,(0e064h)		;9a53
	bit 6,a		;9a56
	jr nz,L_9A31		;9a58
	ret			;9a5a
titulo_teclas:		; SECRETO DEL TITULO: lo que se escribe con el teclado va a 0xE080 (8 letras); con "." se busca entre las 10 palabras de b4:9AC1 y la k-esima pone el patron k*4 al sprite 0 (la cara de Kelesis cambia). FALLOS: al encender 0xE080 esta a 0 (borra_ram) y las palabras van con espacios: la primera solo vale si tiene 8 letras; y 0xE07D es tambien el puntero de la contrasena (b1:B0DE): tras una contrasena vale 0x94 y las letras van a 0xE114..
	ld a,02ah		;9a5b   ; b1 funcion 0x0A: la tecla pulsada (acarreo: ninguna nueva)
	call 04046h		;9a5d   ; b1 funcion 0x0A: tecla
	ret c			;9a60
	cp 02eh		;9a61   ; "." acaba la palabra
	jr z,L_9A7B		;9a63
	ex af,af'			;9a65
	ld a,(0e07dh)		;9a66   ; ya hay 8: no caben mas
	cp 008h		;9a69
	ret z			;9a6b
	ld e,a			;9a6c   ; DE = A
	ld d,000h		;9a6d
	ld hl,0e080h		;9a6f   ; la letra a 0xE080 + n
	add hl,de			;9a72
	ex af,af'			;9a73
	ld (hl),a			;9a74
	ex af,af'			;9a75
	inc a			;9a76
	ld (0e07dh),a		;9a77
	ret			;9a7a
L_9A7B:
	ld hl,09ac1h		;9a7b   ; las 10 palabras
	ld b,00ah		;9a7e
L_9A80:
	ld c,b			;9a80
	push hl			;9a81
	ld de,0e080h		;9a82
	ld b,008h		;9a85
L_9A87:
	ld a,(de)			;9a87   ; letra a letra
	cp (hl)			;9a88
	jr nz,L_9A91		;9a89
	inc de			;9a8b
	inc hl			;9a8c
	djnz L_9A87		;9a8d
	jr L_9AAB		;9a8f
L_9A91:
	pop hl			;9a91   ; la siguiente palabra
	ld de,00008h		;9a92
	add hl,de			;9a95
	ld b,c			;9a96
	djnz L_9A80		;9a97
L_9A99:
	ld hl,0e080h		;9a99   ; 0xE080 a espacios y vuelta a empezar
	ld e,l			;9a9c
	ld d,h			;9a9d
	inc de			;9a9e
	ld (hl),020h		;9a9f
	ld bc,00007h		;9aa1
	ldir		;9aa4
	xor a			;9aa6
	ld (0e07dh),a		;9aa7
	ret			;9aaa
L_9AAB:
	pop hl			;9aab   ; la palabra k: el patron (k * 4)...
	ld a,00ah		;9aac
	sub c			;9aae
	add a,a			;9aaf   ; * 4
	add a,a			;9ab0
	push af			;9ab1
	call 04010h		;9ab2   ; vdp_sin_irq: R1 = 0xC2
	ld hl,03b02h		;9ab5   ; ...en el sprite 0 (VRAM 0x3B02): la cara
	pop af			;9ab8
	call 0004dh		;9ab9   ; BIOS WRTVRM - Writes data in VRAM
	call 04019h		;9abc   ; vdp_con_irq: R1 = 0xE2
	jr L_9A99		;9abf

; ----------------------------------------------------------------------
; DATOS palabras: KELESIS, JEMINI, MOO, WAO, LUNARIAN, HOMME, MIYAMOTO, JANUS,
;   YORIKI, PAC (8 letras con espacios)
;   0x9ac1..0x9b11  (80 bytes)
DATA_palabras:
	defb 04bh,045h,04ch,045h,053h,049h,053h,020h	; 9ac1  KELESIS
	defb 04ah,045h,04dh,049h,04eh,049h,020h,020h	; 9ac9  JEMINI
	defb 04dh,04fh,04fh,020h,020h,020h,020h,020h	; 9ad1  MOO
	defb 057h,041h,04fh,020h,020h,020h,020h,020h	; 9ad9  WAO
	defb 04ch,055h,04eh,041h,052h,049h,041h,04eh	; 9ae1  LUNARIAN
	defb 048h,04fh,04dh,04dh,045h,020h,020h,020h	; 9ae9  HOMME
	defb 04dh,049h,059h,041h,04dh,04fh,054h,04fh	; 9af1  MIYAMOTO
	defb 04ah,041h,04eh,055h,053h,020h,020h,020h	; 9af9  JANUS
	defb 059h,04fh,052h,049h,04bh,049h,020h,020h	; 9b01  YORIKI
	defb 050h,041h,043h,020h,020h,020h,020h,020h	; 9b09  PAC

; ======================================================================
; CODIGO 0x9b11..0x9b92  (129 bytes)
; ======================================================================


prueba_sonido:		; SOUND TEST: ESC sale; con las flechas (b1 funcion 8) el numero 0x01-0x41 (0xE0A8) y el disparo lo toca
	call 04010h		;9b11   ; vdp_sin_irq: R1 = 0xC2
	call 04052h		;9b14   ; limpia_24x24: pone a 0x20 las 24 primeras columnas de las 24 filas de la tabla de no
	call 04040h		;9b17   ; borra_objetos: los 32 objetos de 0xD000 a cero
	call 04043h		;9b1a   ; oculta_sprites: 0xE00B = 0 y Y = 0xD0 en el primer atributo
	ld a,001h		;9b1d
	ld (0e0a8h),a		;9b1f
	ld (0e075h),a		;9b22   ; 0xE075 el disparo se ha soltado (b7:451A)
	ld hl,09b92h		;9b25   ; "SOUND TEST", "ESC FOR EXIT", "SOUND  1" (b4:9B92)
	call 04022h		;9b28   ; pinta_texto: [VRAM][caracteres..0xFF] hasta 0xFFFF, desde HL
L_9B2B:
	call 04028h		;9b2b   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	ld a,007h		;9b2e   ; fila 7 bit 2: ESC, sale
	call 00141h		;9b30   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 2,a		;9b33
	jp z,L_9B8D		;9b35
	ld a,028h		;9b38   ; b1 funcion 8: la tecla de direccion (1 izquierda, 7 derecha)
	call 04046h		;9b3a   ; b1 funcion 0x08: direccion_cursor
	cp 001h		;9b3d
	jr z,L_9B51		;9b3f
	cp 007h		;9b41
	jr nz,L_9B70		;9b43
	ld a,(0e0a8h)		;9b45   ; derecha: el siguiente (despues del 0x41, el 1)
	inc a			;9b48
	cp 042h		;9b49
	jr c,L_9B5A		;9b4b
	ld a,001h		;9b4d
	jr L_9B5A		;9b4f
L_9B51:
	ld a,(0e0a8h)		;9b51   ; izquierda: el anterior (antes del 1, el 0x41)
	dec a			;9b54
	or a			;9b55
	jr nz,L_9B5A		;9b56
	ld a,041h		;9b58
L_9B5A:
	ld (0e0a8h),a		;9b5a
	ld hl,039ceh		;9b5d   ; el numero en pantalla (0x40AC)
	ex af,af'			;9b60
	call 04010h		;9b61   ; vdp_sin_irq: R1 = 0xC2
	ex af,af'			;9b64
	call 040ach		;9b65   ; pon_2_cifras: A
	call 04019h		;9b68   ; vdp_con_irq: R1 = 0xE2
	ld a,022h		;9b6b   ; silencio
	call 04046h		;9b6d   ; b1 funcion 0x02: calla
L_9B70:
	ld a,(0e000h)		;9b70   ; disparo?
	bit 4,a		;9b73
	jr z,L_9B7D		;9b75
	xor a			;9b77
	ld (0e075h),a		;9b78   ; 0xE075 el disparo se ha soltado (b7:451A)
	jr L_9B2B		;9b7b
L_9B7D:
	ld hl,0e075h		;9b7d   ; 0xE075 el disparo se ha soltado (b7:451A)
	ld a,(hl)			;9b80
	or a			;9b81
	jr nz,L_9B2B		;9b82
	inc (hl)			;9b84
	ld a,(0e0a8h)		;9b85   ; el sonido elegido
	call 0404ch		;9b88   ; sonido: pide el sonido A
	jr L_9B2B		;9b8b
L_9B8D:
	ld a,098h		;9b8d   ; al salir: b4 funcion 0x18
	jp 04049h		;9b8f   ; b4 funcion 0x18: sale_casa

; ----------------------------------------------------------------------
; DATOS txt_sound_test: "SOUND TEST", "ESC FOR EXIT", "SOUND  1" para
;   pinta_texto
;   0x9b92..0x9bbb  (41 bytes)
DATA_txt_sound_test:
	defb 0c7h,038h,053h,04fh,055h,04eh,044h,020h,054h,045h,053h,054h,0ffh,006h,039h,045h	; 9b92  .8SOUND TEST..9E
	defb 053h,043h,020h,046h,04fh,052h,020h,045h,058h,049h,054h,0ffh,0c8h,039h,053h,04fh	; 9ba2  SC FOR EXIT..9SO
	defb 055h,04eh,044h,020h,020h,031h,0ffh,0ffh,0ffh	; 9bb2  UND  1...

; ======================================================================
; CODIGO 0x9bbb..0x9bef  (52 bytes)
; ======================================================================


kelesis_casa:		; Kelesis dentro de una casa: anda por la habitacion (por la tabla b4:9BEF segun la direccion), 4 sprites por cuadro; al bajar del todo (Y >= 0xA0) sale (b4:9CF1)
	ld ix,0d000h		;9bbb   ; 0xD000 Kelesis (objeto 0)
	bit 7,(ix+007h)		;9bbf   ; +0x07 estado (bit 7: ya preparado)
	jp z,kelesis_casa_pon		;9bc3   ; kelesis_casa_pon: en la puerta
	ld a,(0e01dh)		;9bc6   ; sin las botas (0xE01D bit 1) va despacio (2 pasos)
	bit 1,a		;9bc9
	jr nz,L_9BD1		;9bcb
	ld (ix+009h),002h		;9bcd   ; +0x09 pasos de aceleracion por cuadro
L_9BD1:
	call 04025h		;9bd1   ; 0x4025
	ld a,(0e001h)		;9bd4   ; las direcciones impares (arriba, abajo, izquierda, derecha) mueven
	bit 0,a		;9bd7
	jp z,kelesis_sprites		;9bd9   ; kelesis_sprites: los 4 sprites de Kelesis
	and 0feh		;9bdc   ; el lado (0-3) a +0x1B
	ld e,a			;9bde
	srl a		;9bdf
	ld (ix+01bh),a		;9be1
	ld d,000h		;9be4
	ld hl,09befh		;9be6   ; la rutina del lado (b4:9BEF)
	add hl,de			;9be9
	ld a,(hl)			;9bea   ; HL = la palabra de (HL)
	inc hl			;9beb
	ld h,(hl)			;9bec
	ld l,a			;9bed
	jp (hl)			;9bee

; ----------------------------------------------------------------------
; DATOS lado_casa: izquierda (b4:9BF7), abajo (9C2E), arriba (9C23), derecha
;   (9C02)
;   0x9bef..0x9bf7  (8 bytes)
DATA_lado_casa:
	defw 09bf7h,09c2eh,09c23h,09c02h	; 9bef  -> casa_izq casa_abajo casa_arriba casa_der

; ======================================================================
; CODIGO 0x9bf7..0x9d29  (306 bytes)
; ======================================================================


casa_izq:		; a la izquierda hasta X 0x11
	ld a,(ix+002h)		;9bf7   ; +0x02 X
	cp 011h		;9bfa
	jr c,L_9C4E		;9bfc
	ld e,008h		;9bfe   ; la velocidad de la direccion 8
	jr L_9C0B		;9c00
casa_der:		; a la derecha hasta X 0xA0
	ld a,(ix+002h)		;9c02   ; +0x02 X
	cp 0a0h		;9c05
	jr nc,L_9C4E		;9c07
	ld e,000h		;9c09
L_9C0B:
	call 0402bh		;9c0b   ; la velocidad (0x402B)
	ld l,(ix+006h)		;9c0e   ; X += la velocidad
	ld h,(ix+002h)		;9c11   ; +0x02 X
	ld e,(ix+00dh)		;9c14   ; +0x0D velocidad X (baja)
	ld d,(ix+00ch)		;9c17   ; +0x0C velocidad X (alta)
	add hl,de			;9c1a
	ld (ix+006h),l		;9c1b   ; +0x06 fraccion de la X
	ld (ix+002h),h		;9c1e   ; +0x02 X
	jr L_9C4E		;9c21
casa_arriba:		; arriba hasta Y 0x60
	ld a,(ix+001h)		;9c23   ; +0x01 Y
	cp 060h		;9c26
	jr c,L_9C4E		;9c28
	ld e,00ch		;9c2a
	jr L_9C38		;9c2c
casa_abajo:		; abajo; en Y 0xA0 sale de la casa
	ld a,(ix+001h)		;9c2e   ; +0x01 Y
	cp 0a0h		;9c31
	jp nc,sale_casa_pila		;9c33   ; sale_casa_pila: quita la vuelta de la pila
	ld e,004h		;9c36
L_9C38:
	call 0402bh		;9c38   ; la velocidad
	ld l,(ix+005h)		;9c3b   ; Y += la velocidad
	ld h,(ix+001h)		;9c3e   ; +0x01 Y
	ld e,(ix+00bh)		;9c41   ; +0x0B velocidad Y (baja)
	ld d,(ix+00ah)		;9c44   ; +0x0A velocidad Y (alta)
	add hl,de			;9c47
	ld (ix+005h),l		;9c48   ; +0x05 fraccion de la Y
	ld (ix+001h),h		;9c4b   ; +0x01 Y
L_9C4E:
	dec (ix+00eh)		;9c4e   ; la animacion: un paso cada +0x0F cuadros
	jr nz,kelesis_sprites		;9c51
	ld a,(ix+00fh)		;9c53   ; +0x0F cuadros por paso de animacion
	ld (ix+00eh),a		;9c56   ; +0x0E cuenta de la animacion
	ld a,(ix+010h)		;9c59   ; +0x10 paso de la animacion
	inc a			;9c5c
	inc a			;9c5d
	cp (ix+011h)		;9c5e   ; +0x11 fin de la animacion
	jr c,L_9C64		;9c61
	xor a			;9c63
L_9C64:
	ld (ix+010h),a		;9c64   ; +0x10 paso de la animacion
kelesis_sprites:		; los 4 sprites de Kelesis (lado +0x1B, paso +0x10; tabla b4:9D29): Y, Y+8, Y+12, Y+18 con colores 3, 9, 5, 7
	ld a,(ix+01bh)		;9c67   ; lado * 16 + paso * 2
	add a,a			;9c6a   ; * 16
	add a,a			;9c6b
	add a,a			;9c6c
	add a,a			;9c6d
	ld b,(ix+010h)		;9c6e   ; + el paso * 2
	add a,b			;9c71
	add a,b			;9c72
	ld e,a			;9c73   ; DE = A
	ld d,000h		;9c74
	ld hl,09d29h		;9c76   ; los 4 patrones de b4:9D29
	add hl,de			;9c79   ; DE = los 4 patrones
	ex de,hl			;9c7a
	ld hl,(0e009h)		;9c7b   ; al final de la lista de sprites
	ld c,(ix+001h)		;9c7e   ; +0x01 Y
	ld b,(ix+002h)		;9c81   ; +0x02 X
	ld (hl),c			;9c84   ; el primero: Y, X, patron, color 3
	inc hl			;9c85   ; la X
	ld (hl),b			;9c86   ; al sprite: la X
	inc hl			;9c87
	ld a,(de)			;9c88   ; el patron
	ld (hl),a			;9c89   ; al sprite
	inc hl			;9c8a
	ld (hl),003h		;9c8b   ; color 3
	inc hl			;9c8d
	ld a,c			;9c8e   ; el segundo: Y + 8, color 9
	add a,008h		;9c8f   ; Y + 8
	ld (hl),a			;9c91   ; al sprite
	inc hl			;9c92
	ld (hl),b			;9c93   ; al sprite: la X
	inc hl			;9c94
	inc de			;9c95
	ld a,(de)			;9c96   ; el segundo patron
	ld (hl),a			;9c97   ; al sprite
	inc hl			;9c98
	ld (hl),009h		;9c99   ; color 9
	inc hl			;9c9b
	ld a,c			;9c9c   ; el tercero: Y + 12, color 5
	add a,00ch		;9c9d   ; Y + 12
	ld (hl),a			;9c9f   ; al sprite
	inc hl			;9ca0
	ld (hl),b			;9ca1   ; al sprite: la X
	inc hl			;9ca2
	inc de			;9ca3
	ld a,(de)			;9ca4   ; el tercer patron
	ld (hl),a			;9ca5   ; al sprite
	inc hl			;9ca6
	ld (hl),005h		;9ca7   ; color 5
	inc hl			;9ca9
	ld a,c			;9caa   ; el cuarto: Y + 18, color 7
	add a,012h		;9cab   ; Y + 18
	ld (hl),a			;9cad   ; al sprite
	inc hl			;9cae
	ld (hl),b			;9caf   ; al sprite: la X
	inc hl			;9cb0
	inc de			;9cb1
	ld a,(de)			;9cb2   ; el cuarto patron
	ld (hl),a			;9cb3   ; al sprite
	inc hl			;9cb4
	ld (hl),007h		;9cb5   ; color 7
	inc hl			;9cb7
	call 04010h		;9cb8   ; la lista se vuelca ya (0xE00B = sus bytes)
	ld a,(0e00ch)		;9cbb   ; 0xE00C pagina de la lista de sprites a volcar (b7:527E)
	ld e,000h		;9cbe   ; el principio de la lista de sprites
	ld d,a			;9cc0
	ld (0e009h),de		;9cc1   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld (0e00bh),hl		;9cc5   ; hasta aqui, los bytes a volcar
	jp 04019h		;9cc8   ; vdp_con_irq: R1 = 0xE2
kelesis_casa_pon:		; en la puerta (Y 0x90, X 0x5C), mirando arriba, animacion de 4 pasos cada 6 cuadros
	ld (ix+001h),090h		;9ccb   ; +0x01 Y
	ld (ix+002h),05ch		;9ccf   ; +0x02 X
	ld (ix+01bh),002h		;9cd3
	ld (ix+00eh),001h		;9cd7   ; +0x0E cuenta de la animacion
	ld (ix+00fh),006h		;9cdb   ; +0x0F cuadros por paso de animacion
	ld (ix+010h),000h		;9cdf   ; +0x10 paso de la animacion
	ld (ix+011h),008h		;9ce3   ; +0x11 fin de la animacion
	ld (ix+009h),002h		;9ce7   ; +0x09 pasos de aceleracion por cuadro
	set 7,(ix+007h)		;9ceb   ; +0x07 estado (bit 7: ya preparado)
	ret			;9cef
sale_casa_pila:		; quita la vuelta de la pila
	pop de			;9cf0
sale_casa:		; silencio, sin sprites ni objetos, el fondo del mapa (b3 funcion 0), Kelesis donde estaba la entrada (0xE04A, 0xE04B), tipo 1, y la pantalla del mapa (0x403D, b2 funcion 0, 0x403A)
	ld a,022h		;9cf1
	call 04046h		;9cf3   ; b1 funcion 0x02: calla
	call 04043h		;9cf6   ; oculta_sprites: 0xE00B = 0 y Y = 0xD0 en el primer atributo
	call 04040h		;9cf9   ; borra_objetos: los 32 objetos de 0xD000 a cero
	call 04052h		;9cfc   ; limpia_24x24: pone a 0x20 las 24 primeras columnas de las 24 filas de la tabla de no
	call 04010h		;9cff   ; vdp_sin_irq: R1 = 0xC2
	ld a,060h		;9d02
	call 04046h		;9d04   ; b3 funcion 0x00: fondo_mapa
	call 04019h		;9d07   ; vdp_con_irq: R1 = 0xE2
	ld hl,0e04ah		;9d0a
	ld ix,0d000h		;9d0d   ; 0xD000 Kelesis (objeto 0)
	ld a,(hl)			;9d11
	ld (ix+002h),a		;9d12   ; +0x02 X
	inc hl			;9d15
	ld a,(hl)			;9d16
	ld (ix+001h),a		;9d17   ; +0x01 Y
	ld (ix+000h),001h		;9d1a   ; +0x00 tipo
	call 0403dh		;9d1e   ; pinta_pantalla: las 24x24 casillas de la RAM de
	ld a,040h		;9d21
	call 04046h		;9d23   ; b2 funcion 0x00: sprites_pantalla
	jp 0403ah		;9d26   ; en_la_zona: la zona

; ----------------------------------------------------------------------
; DATOS sprites_kelesis: los patrones de los 4 sprites de Kelesis por lado y
;   paso
;   0x9d29..0x9d69  (64 bytes)
DATA_sprites_kelesis:
	defb 024h,028h,030h,038h	; 9d29
	defb 024h,028h,030h,03ch	; 9d2d
	defb 024h,02ch,034h,040h	; 9d31
	defb 024h,02ch,034h,044h	; 9d35
	defb 068h,06ch,074h,078h	; 9d39
	defb 068h,06ch,074h,07ch	; 9d3d
	defb 068h,070h,074h,080h	; 9d41
	defb 068h,070h,074h,084h	; 9d45
	defb 048h,04ch,054h,058h	; 9d49
	defb 048h,04ch,054h,05ch	; 9d4d
	defb 048h,050h,054h,060h	; 9d51
	defb 048h,050h,054h,064h	; 9d55
	defb 000h,004h,00ch,014h	; 9d59
	defb 000h,004h,00ch,018h	; 9d5d
	defb 000h,008h,010h,01ch	; 9d61
	defb 000h,008h,010h,020h	; 9d65

; ======================================================================
; CODIGO 0x9d69..0x9fd7  (622 bytes)
; ======================================================================


kelesis:		; (funcion 5, tipo 1) Kelesis en el mapa: la espada, el mando (tabla b4:9FD7 por la direccion 0-9) y los bordes de la pantalla
	bit 7,(ix+007h)		;9d69   ; +0x07 estado (bit 7: ya preparado)
	jp z,kelesis_pon		;9d6d   ; kelesis_pon: quieto, patron 0, color 3, sin espada, +0x30 = 2
	call herida		;9d70   ; la espada (b4:A1EC)
	bit 1,(ix+01bh)		;9d73   ; +0x1B bit 1: el paso de animacion
	jr z,L_9D80		;9d77
	res 1,(ix+01bh)		;9d79
	call animacion_kelesis		;9d7d   ; animacion_kelesis: la animacion del lado
L_9D80:
	bit 0,(ix+01eh)		;9d80   ; con la espada cargada, a b4:9F5D
	jp nz,L_9F5D		;9d84
	ld a,(0e001h)		;9d87   ; la rutina de la direccion (b4:9FD7)
	add a,a			;9d8a
	ld l,a			;9d8b   ; HL = A
	ld h,000h		;9d8c
	ld de,09fd7h		;9d8e
	add hl,de			;9d91
	ld a,(hl)			;9d92   ; HL = la palabra de (HL)
	inc hl			;9d93
	ld h,(hl)			;9d94
	ld l,a			;9d95
	jp (hl)			;9d96
dir_0:		; diagonal: 0xE014 = 3 y el lado 1
	ld a,003h		;9d97
dir_pon_14:		; 0xE014 = A
	ld (0e014h),a		;9d99
lado_1:		; 0xE015 = 1
	ld a,001h		;9d9c
	jr mueve_lado		;9d9e
dir_2:		; 0xE014 = 5 y el lado 1
	ld a,005h		;9da0
	jr dir_pon_14		;9da2
lado_3:		; 0xE015 = 3
	ld a,003h		;9da4
	jr mueve_lado		;9da6
lado_5:		; 0xE015 = 5
	ld a,005h		;9da8
	jr mueve_lado		;9daa
dir_6:		; 0xE014 = 5 y el lado 7
	ld a,005h		;9dac
	jr dir_pon_14b		;9dae
dir_8:		; 0xE014 = 3 y el lado 7
	ld a,003h		;9db0
dir_pon_14b:		; 0xE014 = A
	ld (0e014h),a		;9db2
lado_7:		; 0xE015 = 7
	ld a,007h		;9db5
mueve_lado:		; 0xE015 = A; la rutina del lado (b4:9FE9): 1 izquierda, 3 abajo, 5 arriba, 7 derecha
	ld (0e015h),a		;9db7
	dec a			;9dba
	ld e,a			;9dbb   ; DE = A
	ld d,000h		;9dbc
	ld hl,09fe9h		;9dbe
	add hl,de			;9dc1
	ld a,(hl)			;9dc2   ; HL = la palabra de (HL)
	inc hl			;9dc3
	ld h,(hl)			;9dc4
	ld l,a			;9dc5
	jp (hl)			;9dc6
izquierda:		; en la rejilla de 8: si en la casilla de al lado hay pared (b4:A002) no se mueve; en X 0 cambia a la pantalla de la izquierda (0xE017 - 1, direccion 4)
	ld a,(ix+001h)		;9dc7   ; Y en la rejilla de 8?
	and 007h		;9dca
	jp nz,fuera_rejilla		;9dcc   ; fuera_rejilla: fuera de la rejilla
	ld b,(ix+002h)		;9dcf   ; +0x02 X
	ld a,b			;9dd2
	and 00fh		;9dd3
	jp nz,L_9DE4		;9dd5
	ld a,b			;9dd8   ; en el borde (X 0): otra pantalla
	or a			;9dd9
	jr z,a_la_izquierda		;9dda
	ld de,000ffh		;9ddc   ; la casilla de la izquierda (DE = -1)
	call hay_pared		;9ddf   ; hay_pared: la casilla de Kelesis +
	jr c,L_9DEC		;9de2
L_9DE4:
	ld a,(ix+002h)		;9de4   ; un pixel
	add a,0ffh		;9de7
	ld (ix+002h),a		;9de9   ; +0x02 X
L_9DEC:
	ld (ix+01bh),008h		;9dec
	jp anima_kelesis		;9df0   ; anima_kelesis: cambia de lado
a_la_izquierda:		; la pantalla de la izquierda
	ld (ix+00ch),008h		;9df3   ; +0x0C velocidad X (alta)
	ld (ix+01bh),008h		;9df7
	ld a,004h		;9dfb
	ld (0e012h),a		;9dfd   ; 0xE012 direccion del cambio de pantalla (b7:4B85)
	ld hl,0e017h		;9e00   ; 0xE017 columna de la pantalla en el mundo (b7:4CBC)
	dec (hl)			;9e03
	jp cambia		;9e04   ; cambia: Kelesis se mueve solo
derecha:		; igual a la derecha; en X 0xB0 la pantalla de la derecha (0xE017 + 1, direccion 3)
	ld a,(ix+001h)		;9e07   ; +0x01 Y
	and 007h		;9e0a
	jp nz,fuera_rejilla		;9e0c   ; fuera_rejilla: fuera de la rejilla
	ld b,(ix+002h)		;9e0f   ; +0x02 X
	ld a,b			;9e12
	and 00fh		;9e13
	jp nz,L_9E25		;9e15
	ld a,b			;9e18
	cp 0b0h		;9e19
	jr z,a_la_derecha		;9e1b
	ld de,00001h		;9e1d
	call hay_pared		;9e20   ; hay_pared: la casilla de Kelesis +
	jr c,L_9E2D		;9e23
L_9E25:
	ld a,(ix+002h)		;9e25   ; +0x02 X
	add a,001h		;9e28
	ld (ix+002h),a		;9e2a   ; +0x02 X
L_9E2D:
	ld (ix+01bh),00ch		;9e2d
	jp anima_kelesis		;9e31   ; anima_kelesis: cambia de lado
a_la_derecha:		; la pantalla de la derecha
	ld (ix+00ch),0f8h		;9e34   ; +0x0C velocidad X (alta)
	ld (ix+01bh),00ch		;9e38
	ld a,003h		;9e3c
	ld (0e012h),a		;9e3e   ; 0xE012 direccion del cambio de pantalla (b7:4B85)
	ld hl,0e017h		;9e41   ; 0xE017 columna de la pantalla en el mundo (b7:4CBC)
	inc (hl)			;9e44
	jp cambia		;9e45   ; cambia: Kelesis se mueve solo
abajo:		; igual abajo; en Y 0xB8 la de abajo (0xE018 + 1, direccion 2)
	ld a,(ix+002h)		;9e48   ; +0x02 X
	and 007h		;9e4b
	jp nz,fuera_rejilla		;9e4d   ; fuera_rejilla: fuera de la rejilla
	ld a,(ix+001h)		;9e50   ; +0x01 Y
	add a,0f8h		;9e53
	ld b,a			;9e55
	and 00fh		;9e56
	jr nz,L_9E68		;9e58
	ld a,b			;9e5a
	cp 0b0h		;9e5b
	jr z,a_abajo		;9e5d
	ld de,00100h		;9e5f
	call hay_pared		;9e62   ; hay_pared: la casilla de Kelesis +
	jp c,L_9E70		;9e65
L_9E68:
	ld a,(ix+001h)		;9e68   ; +0x01 Y
	add a,001h		;9e6b
	ld (ix+001h),a		;9e6d   ; +0x01 Y
L_9E70:
	ld (ix+01bh),000h		;9e70
	jp anima_kelesis		;9e74   ; anima_kelesis: cambia de lado
a_abajo:		; la pantalla de abajo
	ld (ix+00ah),0f8h		;9e77   ; +0x0A velocidad Y (alta)
	ld (ix+01bh),000h		;9e7b
	ld a,002h		;9e7f
	ld (0e012h),a		;9e81   ; 0xE012 direccion del cambio de pantalla (b7:4B85)
	ld hl,0e018h		;9e84   ; 0xE018 fila de la pantalla en el mundo (b7:4CBC)
	inc (hl)			;9e87
	jr cambia		;9e88
arriba:		; igual arriba; en Y 8 la de arriba (0xE018 - 1, direccion 1)
	ld a,(ix+002h)		;9e8a   ; +0x02 X
	and 007h		;9e8d
	jr nz,fuera_rejilla		;9e8f
	ld a,(ix+001h)		;9e91   ; +0x01 Y
	add a,0f8h		;9e94
	ld b,a			;9e96
	and 00fh		;9e97
	jr nz,L_9EA8		;9e99
	ld a,b			;9e9b
	or a			;9e9c
	jr z,a_arriba		;9e9d
	ld de,0ff00h		;9e9f
	call hay_pared		;9ea2   ; hay_pared: la casilla de Kelesis +
	jp c,L_9EB0		;9ea5
L_9EA8:
	ld a,(ix+001h)		;9ea8   ; +0x01 Y
	add a,0ffh		;9eab
	ld (ix+001h),a		;9ead   ; +0x01 Y
L_9EB0:
	ld (ix+01bh),004h		;9eb0
	jr anima_kelesis		;9eb4
a_arriba:		; la pantalla de arriba
	ld (ix+00ah),008h		;9eb6   ; +0x0A velocidad Y (alta)
	ld (ix+01bh),004h		;9eba
	ld a,001h		;9ebe
	ld (0e012h),a		;9ec0   ; 0xE012 direccion del cambio de pantalla (b7:4B85)
	ld hl,0e018h		;9ec3   ; 0xE018 fila de la pantalla en el mundo (b7:4CBC)
	dec (hl)			;9ec6
cambia:		; Kelesis se mueve solo (+8 = 3), 0x18 pasos y el cambio de pantalla (0x4088); luego parado
	ld (ix+008h),003h		;9ec7   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	call animacion_kelesis		;9ecb   ; animacion_kelesis: la animacion del lado
	ld a,018h		;9ece
	ld (0e013h),a		;9ed0   ; 0xE013 pasos del cambio de pantalla (b7:4B89)
	call 04088h		;9ed3   ; cambia_pantalla: el paso de una pantalla a la de al lado
	xor a			;9ed6
	ld (ix+00ah),a		;9ed7   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;9eda   ; +0x0C velocidad X (alta)
	ld (ix+008h),a		;9edd   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jr anima_kelesis		;9ee0
fuera_rejilla:		; fuera de la rejilla: sigue en el lado de antes (0xE014) hasta encajar
	ld a,(0e014h)		;9ee2
	ld hl,0e015h		;9ee5
	cp (hl)			;9ee8
	jp z,L_9F78		;9ee9
	jp mueve_lado		;9eec   ; mueve_lado: 0xE015 = A
L_9EEF:
	jr L_9F17		;9eef
anima_kelesis:		; cambia de lado: +0x1D, y la animacion cada 8 cuadros (b4:9FF1)
	ld a,(ix+01bh)		;9ef1
	cp (ix+01dh)		;9ef4
	jr z,L_9F00		;9ef7
	ld (ix+01dh),a		;9ef9
	ld (ix+01ch),00fh		;9efc
L_9F00:
	ld a,(0e015h)		;9f00
	ld (0e014h),a		;9f03
	inc (ix+01ch)		;9f06
	ld a,(ix+01ch)		;9f09
	and 007h		;9f0c
	call z,animacion_kelesis		;9f0e   ; animacion_kelesis: la animacion del lado
	ld a,(ix+01bh)		;9f11
	call caja_espada		;9f14   ; caja_espada: la caja de la espada
L_9F17:
	ld a,(0e000h)		;9f17   ; el disparo: cuenta los cuadros que se mantiene (0xE01C)
	bit 4,a		;9f1a
	jr nz,L_9F39		;9f1c
	ld hl,0e01ch		;9f1e
	inc (hl)			;9f21
	ld a,(hl)			;9f22
	cp 020h		;9f23   ; 0x20 cuadros: la espada cargada (+0x1E bit 0)...
	jp c,L_9F78		;9f25
	set 0,(ix+01eh)		;9f28
	ld (hl),000h		;9f2c
	ld a,(0e04dh)		;9f2e   ; ...y un espadazo mas en la pantalla (0xE04D, hasta 0xFF)
	inc a			;9f31
	jr z,L_9F4F		;9f32
	ld (0e04dh),a		;9f34
	jr L_9F4F		;9f37
L_9F39:
	ld a,01fh		;9f39   ; suelto: 0xE01C = 0x1F (el siguiente sale enseguida)
	ld (0e01ch),a		;9f3b
	jr L_9F78		;9f3e
L_9F40:
	ld a,01fh		;9f40
	ld (0e01ch),a		;9f42
L_9F45:
	res 0,(ix+01eh)		;9f45   ; la espada se acaba
	set 1,(ix+01bh)		;9f49
	jr L_9F78		;9f4d
L_9F4F:
	ld a,(ix+001h)		;9f4f   ; la espada sale donde esta Kelesis (objeto 1: +0x31, +0x32)
	ld (ix+031h),a		;9f52
	ld a,(ix+002h)		;9f55   ; +0x02 X
	ld (ix+032h),a		;9f58
	jr L_9F6D		;9f5b
L_9F5D:
	ld hl,0e01ch		;9f5d   ; espada cargada: dura 0x10 cuadros mientras se mantiene el disparo
	inc (hl)			;9f60
	ld a,(hl)			;9f61
	cp 010h		;9f62
	jr nc,L_9F45		;9f64
	ld a,(0e000h)		;9f66   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	bit 4,a		;9f69
	jr nz,L_9F40		;9f6b
L_9F6D:
	ld a,(ix+01bh)		;9f6d   ; el lado / 2: la velocidad (0x4082)
	srl a		;9f70
	ld e,a			;9f72   ; DE = A
	ld d,000h		;9f73
	call 04082h		;9f75   ; sprites_b4_12: b4 funcion 0x12
L_9F78:
	call 0407ch		;9f78   ; mueve (0x407C) y sus choques (0x4079)
	call 04079h		;9f7b   ; sprite: un sprite del objeto
	ld a,(ix+01ah)		;9f7e   ; con +0x1A (recien herido) los patrones de b4:A28D (parpadea); si no, b4:A28F
	or a			;9f81
	jr z,L_9F89		;9f82
	ld bc,0a28dh		;9f84
	jr sprites_2		;9f87
L_9F89:
	ld bc,0a28fh		;9f89
sprites_2:		; dos sprites: Y - 11 color 4 y Y - 8 color 8, con los patrones de (BC)
	ld hl,(0e009h)		;9f8c   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld a,(ix+001h)		;9f8f   ; +0x01 Y
	ld d,a			;9f92
	add a,0f5h		;9f93
	ld (hl),a			;9f95   ; al sprite
	inc hl			;9f96
	ld e,(ix+002h)		;9f97   ; +0x02 X
	ld (hl),e			;9f9a
	inc hl			;9f9b
	ld (hl),004h		;9f9c   ; al sprite: el color
	inc hl			;9f9e
	ld a,(bc)			;9f9f
	inc bc			;9fa0
	ld (hl),a			;9fa1   ; al sprite
	inc hl			;9fa2
	ld a,d			;9fa3
	add a,0f8h		;9fa4
	ld (hl),a			;9fa6   ; al sprite
	inc hl			;9fa7
	ld (hl),e			;9fa8
	inc hl			;9fa9
	ld (hl),008h		;9faa   ; al sprite: el color
	inc hl			;9fac
	ld a,(bc)			;9fad
	ld (hl),a			;9fae   ; al sprite
	inc hl			;9faf
	ld (0e009h),hl		;9fb0   ; 0xE009 lista de sprites que se llena (b7:5384)
	ret			;9fb3
kelesis_pon:		; quieto, patron 0, color 3, sin espada, +0x30 = 2 (la espada es el tipo 2)
	xor a			;9fb4
	ld (ix+008h),a		;9fb5   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),a		;9fb8   ; +0x03 patron del sprite
	ld (ix+004h),003h		;9fbb   ; +0x04 color del sprite
	ld (ix+01bh),a		;9fbf
	ld (ix+01ch),a		;9fc2
	ld (ix+01dh),a		;9fc5
	ld (ix+01eh),a		;9fc8
	ld (ix+030h),002h		;9fcb
	set 7,(ix+007h)		;9fcf   ; +0x07 estado (bit 7: ya preparado)
	call animacion_kelesis		;9fd3   ; animacion_kelesis: la animacion del lado
	ret			;9fd6

; ----------------------------------------------------------------------
; DATOS direcciones_kelesis (tramo): la rutina de cada direccion 0-9 (0xE001)
;   0x9fd7..0x9fe9  (18 bytes)  de 0x9fd7..0x9ff1 (26 bytes)
DATA_direcciones_kelesis:
	defw 09d97h,09d9ch,09da0h,09da4h,09eefh	; 9fd7
	defw 09da8h,09db0h,09db5h,09dach	; 9fe1  -> lado_5 dir_8 lado_7 dir_6

; ----------------------------------------------------------------------
; DATOS lados_kelesis: la rutina de cada lado: izquierda (b4:9DC7), abajo
;   (9E48), arriba (9E8A), derecha (9E07)
;   0x9fe9..0x9ff1  (8 bytes)
DATA_lados_kelesis:
	defb 0c7h,09dh,048h,09eh,08ah,09eh,007h,09eh	; 9fe9  ..H.....

; ======================================================================
; CODIGO 0x9ff1..0xa124  (307 bytes)
; ======================================================================


animacion_kelesis:		; la animacion del lado (+0x1B) y el paso (+0x1C) por 0x4085
	ld a,(ix+01ch)		;9ff1
	rrca			;9ff4
	rrca			;9ff5
	and 002h		;9ff6
	add a,(ix+01bh)		;9ff8
	ld e,a			;9ffb   ; DE = A
	ld d,000h		;9ffc
	call 04085h		;9ffe   ; sprites_b4_11: igual con b4 funcion 0x11 y b4 funcion 4
nada:		; ret
	ret			;a001
hay_pared:		; la casilla de Kelesis + (D filas, E columnas) en el mapa de 0xEE00: acarreo si se puede pasar (menos de 0x10, o de 0x15 con el objeto del bit 2 de 0xE01D) en las dos casillas que pisa
	ld a,(ix+001h)		;a002   ; fila = (Y - 8) / 16 + D
	add a,0f8h		;a005   ; Y - 8
	rlca			;a007   ; los 4 bits bajos arriba (* 16)
	rlca			;a008   ; / 16 (con los bits bajos arriba en H)
	rlca			;a009
	rlca			;a00a
	ld h,a			;a00b
	and 00fh		;a00c
	add a,d			;a00e   ; + las filas que se piden
	ld b,a			;a00f
	ld a,(ix+002h)		;a010   ; columna = X / 16 + E
	rlca			;a013   ; los 4 bits bajos arriba (* 16)
	rlca			;a014   ; X / 16
	rlca			;a015
	rlca			;a016
	ld l,a			;a017
	and 00fh		;a018
	add a,e			;a01a   ; + las columnas que se piden
	ld c,a			;a01b
	ld a,e			;a01c   ; A' = E (cero: se mueve en Y)
	ex af,af'			;a01d
	push hl			;a01e
	push bc			;a01f
	call 0407fh		;a020   ; la casilla (0x407F)
	pop bc			;a023
	pop de			;a024
	ld a,(0e01dh)		;a025   ; el limite: 0x10, o 0x15 con el objeto 2 de 0xE01D
	bit 2,a		;a028   ; el objeto del bit 2 deja pasar mas casillas
	jr nz,L_A030		;a02a
	ld a,010h		;a02c
	jr L_A032		;a02e
L_A030:
	ld a,015h		;a030
L_A032:
	cp (hl)			;a032
	ret c			;a033
	ex af,af'			;a034   ; la otra casilla que pisa (si no esta en la rejilla de 16)
	or a			;a035
	jr z,L_A03F		;a036
	xor a			;a038
	rlc d		;a039
	adc a,b			;a03b
	ld b,a			;a03c
	jr L_A044		;a03d
L_A03F:
	xor a			;a03f
	rlc e		;a040
	adc a,c			;a042
	ld c,a			;a043
L_A044:
	call 0407fh		;a044   ; dir_ee00: HL = 0xEE00 + B*12 + C
	ex af,af'			;a047
	cp (hl)			;a048
	ret			;a049
espada:		; (funcion 6, tipo 2) la espada: solo mientras Kelesis la tiene fuera (0xD01E bit 0); al salir, b4:A0A5; con el objeto 0 de 0xE01D rompe las casillas 0x16 (b4:A12C)
	bit 0,(ix-012h)		;a04a   ; Kelesis sin la espada fuera: se guarda
	jr nz,L_A059		;a04e
	res 0,(ix+01bh)		;a050
	res 7,(ix+007h)		;a054   ; +0x07 estado (bit 7: ya preparado)
	ret			;a058
L_A059:
	bit 0,(ix+01bh)		;a059   ; la primera vez que sale...
	call z,espada_sale		;a05d   ; espada_sale: sonido 0x27, color 15, y la posicion y la caja segun el lado
	ld a,(ix+000h)		;a060   ; la espada normal, la primera vez en esta pasada...
	cp 002h		;a063   ; la espada del mapa (tipo 2)...
	jr nz,L_A09F		;a065
	ld a,(ix+01ch)		;a067   ; ...que aun no ha dado...
	or a			;a06a
	jr nz,L_A09F		;a06b
	ld a,(0e01dh)		;a06d   ; ...y con el objeto 0 (0xE01D bit 0)...
	bit 0,a		;a070   ; ...y con el objeto 0
	jr z,L_A09F		;a072
	ld a,(ix+002h)		;a074   ; ...la casilla que toca la punta...
	cp 0b8h		;a077   ; no por fuera de la derecha
	jr nc,L_A09F		;a079
	add a,008h		;a07b   ; la columna de la punta (X + 8) / 16
	rrca			;a07d   ; los 4 bits altos abajo (/ 16)
	rrca			;a07e
	rrca			;a07f
	rrca			;a080
	and 00fh		;a081
	ld c,a			;a083
	ld a,(ix+001h)		;a084   ; +0x01 Y
	add a,008h		;a087   ; la fila (Y + 8) / 16 - 1
	rrca			;a089   ; los 4 bits altos abajo (/ 16)
	rrca			;a08a
	rrca			;a08b
	rrca			;a08c
	dec a			;a08d
	and 00fh		;a08e
	ld b,a			;a090
	push bc			;a091
	call 0407fh		;a092   ; dir_ee00: HL = 0xEE00 + B*12 + C
	pop bc			;a095
	ld d,(hl)			;a096   ; ...si es 0x16 (roca) se golpea
	ld a,d			;a097   ; la casilla sin sus golpes
	and 01fh		;a098
	cp 016h		;a09a   ; 0x16: roca
	call z,golpe_roca		;a09c   ; golpe_roca: sonido 0x2A
L_A09F:
	call 0407ch		;a09f   ; mueve: segun los bits de +8
	jp 04079h		;a0a2   ; sprite: un sprite del objeto
espada_sale:		; sonido 0x27, color 15, y la posicion y la caja segun el lado (0xE015, tabla b4:A124)
	set 7,(ix+007h)		;a0a5   ; +0x07 estado (bit 7: ya preparado)
	ld a,027h		;a0a9
	call 0404ch		;a0ab   ; sonido 0x27
	set 0,(ix+01bh)		;a0ae
	xor a			;a0b2
	ld (ix+008h),a		;a0b3   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+01ch),a		;a0b6
	ld (ix+01dh),a		;a0b9
	ld (ix+004h),00fh		;a0bc   ; +0x04 color del sprite
	ld a,(0e015h)		;a0c0
	dec a			;a0c3
	ld l,a			;a0c4   ; HL = A
	ld h,000h		;a0c5
	ld de,0a124h		;a0c7
	add hl,de			;a0ca
	ld a,(hl)			;a0cb   ; HL = la palabra de (HL)
	inc hl			;a0cc
	ld h,(hl)			;a0cd
	ld l,a			;a0ce
	jp (hl)			;a0cf
espada_izq:		; X - 16, Y + 13, patron 0x0C, caja 0x10
	ld a,(ix+002h)		;a0d0   ; +0x02 X
	add a,0f0h		;a0d3
	ld (ix+002h),a		;a0d5   ; +0x02 X
	ld a,(ix+001h)		;a0d8   ; +0x01 Y
	add a,00dh		;a0db
	ld (ix+001h),a		;a0dd   ; +0x01 Y
	ld (ix+003h),00ch		;a0e0   ; +0x03 patron del sprite
	ld a,010h		;a0e4
	jp caja_espada		;a0e6   ; caja_espada: la caja de la espada
espada_der:		; X + 16, Y + 13, patron 0x0C, caja 0x10
	ld a,(ix+002h)		;a0e9   ; +0x02 X
	add a,010h		;a0ec
	ld (ix+002h),a		;a0ee   ; +0x02 X
	ld a,(ix+001h)		;a0f1   ; +0x01 Y
	add a,00dh		;a0f4
	ld (ix+001h),a		;a0f6   ; +0x01 Y
	ld (ix+003h),00ch		;a0f9   ; +0x03 patron del sprite
	ld a,010h		;a0fd
	jp caja_espada		;a0ff   ; caja_espada: la caja de la espada
espada_abajo:		; Y + 21, patron 0x10, caja 0x14
	ld a,(ix+001h)		;a102   ; +0x01 Y
	add a,015h		;a105
	ld (ix+001h),a		;a107   ; +0x01 Y
	ld (ix+003h),010h		;a10a   ; +0x03 patron del sprite
	ld a,014h		;a10e
	jp caja_espada		;a110   ; caja_espada: la caja de la espada
espada_arriba:		; Y - 14, patron 0x10, caja 0x14
	ld a,(ix+001h)		;a113   ; +0x01 Y
	add a,0f2h		;a116
	ld (ix+001h),a		;a118   ; +0x01 Y
	ld (ix+003h),010h		;a11b   ; +0x03 patron del sprite
	ld a,014h		;a11f
	jp caja_espada		;a121   ; caja_espada: la caja de la espada

; ----------------------------------------------------------------------
; DATOS lado_espada: izquierda (b4:A0D0), abajo (A102), arriba (A113), derecha
;   (A0E9)
;   0xa124..0xa12c  (8 bytes)
DATA_lado_espada:
	defw 0a0d0h,0a102h,0a113h,0a0e9h	; a124  -> espada_izq espada_abajo espada_arriba espada_der

; ======================================================================
; CODIGO 0xa12c..0xa1c0  (148 bytes)
; ======================================================================


golpe_roca:		; sonido 0x2A; la roca (casilla 0x16) tiene 3 golpes en los bits 6-7: cambia su dibujo (patrones 0xB2 + golpe * 4) y al tercero queda rota (casilla 1, patrones 0x80) y cuenta en 0xE09D
	ld a,02ah		;a12c   ; sonido 0x2A (el golpe)
	exx			;a12e
	call 0404ch		;a12f   ; sonido: pide el sonido A
	exx			;a132
	ld (ix+01ch),001h		;a133   ; un golpe por espadazo (+0x1C)
	ld a,d			;a137   ; los golpes que lleva (bits 6-7)
	rlca			;a138   ; los bits 6-7 (golpes) abajo
	rlca			;a139
	ld e,a			;a13a
	and 003h		;a13b   ; los golpes + 1
	inc a			;a13d
	cp 003h		;a13e   ; el tercero: rota
	jr z,roca_rota		;a140
	push af			;a142   ; un golpe mas en la casilla
	ld d,a			;a143   ; D = los golpes nuevos
	ld a,e			;a144
	and 0fch		;a145   ; la casilla con los golpes nuevos...
	or d			;a147
	rrca			;a148   ; ...en su sitio (bits 6-7)
	rrca			;a149
	ld (hl),a			;a14a   ; a la tabla de casillas
	call 04076h		;a14b   ; su sitio en la VRAM (0x4076)
	call 04010h		;a14e   ; vdp_sin_irq: R1 = 0xC2
	pop af			;a151   ; los 4 patrones de la roca golpeada
	dec a			;a152   ; los 4 patrones de esa roca: 0xB2 + (golpes - 1) * 4
	add a,a			;a153   ; * 4
	add a,a			;a154
	add a,0b2h		;a155
	ld b,a			;a157
	call 0004dh		;a158   ; BIOS WRTVRM - Writes data in VRAM
	inc b			;a15b
	ld a,b			;a15c
	inc hl			;a15d
	call 0004dh		;a15e   ; BIOS WRTVRM - Writes data in VRAM
	ld de,0001fh		;a161   ; la fila de abajo
	add hl,de			;a164
	inc b			;a165
	ld a,b			;a166
	call 0004dh		;a167   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;a16a
	inc b			;a16b
	ld a,b			;a16c
	call 0004dh		;a16d   ; BIOS WRTVRM - Writes data in VRAM
	jp 04019h		;a170   ; vdp_con_irq: R1 = 0xE2
roca_rota:		; la casilla pasa a 1 (libre), una mas en 0xE09D, y la VRAM a 0x80 (vacio)
	ld (hl),001h		;a173
	ld a,(0e09dh)		;a175
	inc a			;a178
	jr z,L_A17E		;a179
	ld (0e09dh),a		;a17b
L_A17E:
	call 04076h		;a17e   ; dir_nombre_2: HL = 0x3800 + B*0x40 + C*2
	call 04010h		;a181   ; vdp_sin_irq: R1 = 0xC2
	ld b,080h		;a184
	ld a,b			;a186
	call 0004dh		;a187   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;a18a
	ld a,b			;a18b
	call 0004dh		;a18c   ; BIOS WRTVRM - Writes data in VRAM
	ld de,0001fh		;a18f
	add hl,de			;a192
	ld a,b			;a193
	call 0004dh		;a194   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;a197
	ld a,b			;a198
	call 0004dh		;a199   ; BIOS WRTVRM - Writes data in VRAM
	jp 04019h		;a19c   ; vdp_con_irq: R1 = 0xE2
caja_espada:		; la caja de la espada: la forma A (tabla b4:A1C0) mas Y, X
	ld e,a			;a19f   ; DE = A
	ld d,000h		;a1a0
	ld hl,0a1c0h		;a1a2
	add hl,de			;a1a5
	ld a,(hl)			;a1a6
	add a,(ix+001h)		;a1a7   ; +0x01 Y
	ld (ix+02ah),a		;a1aa   ; +0x2A caja: Y desde
	inc hl			;a1ad
	add a,(hl)			;a1ae
	ld (ix+02bh),a		;a1af   ; +0x2B caja: Y hasta
	inc hl			;a1b2
	ld a,(hl)			;a1b3
	add a,(ix+002h)		;a1b4   ; +0x02 X
	ld (ix+02ch),a		;a1b7   ; +0x2C caja: X desde
	inc hl			;a1ba
	add a,(hl)			;a1bb
	ld (ix+02dh),a		;a1bc   ; +0x2D caja: X hasta
	ret			;a1bf

; ----------------------------------------------------------------------
; DATOS cajas_espada: las formas de choque de la espada (Y desde, alto, X
;   desde, ancho)
;   0xa1c0..0xa1ec  (44 bytes)
DATA_cajas_espada:
	defb 004h,00dh,004h,007h	; a1c0
	defb 005h,00dh,004h,009h	; a1c4
	defb 004h,00fh,003h,007h	; a1c8
	defb 004h,00fh,006h,005h	; a1cc
	defb 0fdh,006h,000h,00fh	; a1d0
	defb 000h,00fh,005h,005h	; a1d4
	defb 002h,01bh,002h,00bh	; a1d8
	defb 007h,01eh,003h,009h	; a1dc
	defb 010h,00eh,002h,00bh	; a1e0
	defb 000h,00ch,000h,00fh	; a1e4
	defb 00dh,006h,000h,00fh	; a1e8

; ======================================================================
; CODIGO 0xa1ec..0xa28d  (161 bytes)
; ======================================================================


herida:		; el dano recibido (+0x18): sin 0xE06D; con 0xE0AB a 0 se reduce a la mitad (+1), y otra mitad por cada nivel de armadura (0xE021); si la vida no llega: un objeto 0x0C (0xE0A4) revive con 1/4 de la maxima (sonido 0x22), y sin el, Kelesis muere (0xE06C = 1)
	ld a,(ix+018h)		;a1ec   ; +0x18 dano recibido
	or a			;a1ef
	jr z,L_A24C		;a1f0
	ld b,a			;a1f2
	ld a,(0e06dh)		;a1f3   ; 0xE06D distinto de 0: no se resta nada (nadie lo escribe por su nombre)
	or a			;a1f6
	jr nz,L_A21B		;a1f7
	ld a,(0e0abh)		;a1f9   ; 0xE0AB a 0: el dano a la mitad
	or a			;a1fc
	jr nz,L_A202		;a1fd
	inc b			;a1ff
	srl b		;a200
L_A202:
	ld a,(0e021h)		;a202   ; la armadura (0xE021): 1 la mitad, 2 la cuarta parte
	or a			;a205
	jr z,L_A212		;a206
	cp 001h		;a208
	jr z,L_A20F		;a20a
	inc b			;a20c
	srl b		;a20d
L_A20F:
	inc b			;a20f
	srl b		;a210
L_A212:
	ld a,(0e03dh)		;a212   ; la vida - el dano
	sub b			;a215
	jr c,L_A224		;a216
	ld (0e03dh),a		;a218   ; 0xE03D vida (b7:4F65)
L_A21B:
	xor a			;a21b   ; el dano ya contado; la barra POWER
	ld (ix+018h),a		;a21c   ; +0x18 dano recibido
	call 0402eh		;a21f   ; pinta_power: la barra POWER
	jr L_A288		;a222
L_A224:
	ld a,(0e0a4h)		;a224   ; no llega: el objeto 0x0C?
	or a			;a227
	jr nz,L_A231		;a228
	ld a,001h		;a22a   ; no hay: muere
	ld (0e06ch),a		;a22c   ; 0xE06C Kelesis ha muerto (b7:41D2)
	jr L_A288		;a22f
L_A231:
	dec a			;a231   ; uno menos, y la vida a 1/4 de la maxima
	ld (0e0a4h),a		;a232   ; 0xE0A4 objetos 0x0C que se tienen (b7:4EB4)
	ld a,(0e022h)		;a235   ; 0xE022 vida maxima (b7:4F5B)
	srl a		;a238
	srl a		;a23a
	ld (0e03dh),a		;a23c   ; 0xE03D vida (b7:4F65)
	ld a,022h		;a23f
	call 0404ch		;a241   ; sonido 0x22
	call 0402eh		;a244   ; pinta_power: la barra POWER
	call 04037h		;a247   ; pinta_objetos: el recuadro ITEM
	jr L_A288		;a24a
L_A24C:
	ld a,(ix+01ah)		;a24c   ; sin dano: los cuadros sin poder ser herido
	or a			;a24f
	jr z,L_A284		;a250
	dec (ix+01ah)		;a252   ; +0x1A cuadros sin poder ser herido / tipo que sale
	ld a,(0d000h)		;a255   ; en la sala del jefe (0x28) o con el objeto 1, a partir de 0x18 cuadros puede moverse (color 12)
	cp 028h		;a258
	jr z,L_A263		;a25a
	ld a,(0e01dh)		;a25c   ; 0xE01D objetos (bits; b7:4E90)
	bit 1,a		;a25f
	jr z,L_A278		;a261
L_A263:
	ld a,(ix+01ah)		;a263   ; +0x1A cuadros sin poder ser herido / tipo que sale
	cp 018h		;a266
	jr nc,L_A278		;a268
	ld (ix+004h),00ch		;a26a   ; +0x04 color del sprite
	call 04025h		;a26e   ; lee_mando: 0xE000 = mandos 1 y 2 + cursores y espacio
	ld hl,0e000h		;a271   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	set 4,(hl)		;a274
	or a			;a276
	ret			;a277
L_A278:
	ld a,0ffh		;a278   ; si no, parado: el mando a nada
	ld (0e000h),a		;a27a   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	ld a,004h		;a27d
	ld (0e001h),a		;a27f   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	scf			;a282   ; acarreo: si
	ret			;a283
L_A284:
	ld (ix+004h),003h		;a284   ; +0x04 color del sprite
L_A288:
	call 04025h		;a288   ; lee_mando: 0xE000 = mandos 1 y 2 + cursores y espacio
	or a			;a28b
	ret			;a28c

; ----------------------------------------------------------------------
; DATOS patrones_parpadeo: los patrones de los dos sprites de abajo de
;   Kelesis: herido (b4:A28D) y normal (b4:A28F)
;   0xa28d..0xa291  (4 bytes)
DATA_patrones_parpadeo:
	defb 006h,004h,009h,005h	; a28d

; ======================================================================
; CODIGO 0xa291..0xa4a3  (530 bytes)
; ======================================================================


kelesis_sala:		; (funcion 7, tipo 0x1C) Kelesis en la sala cerrada: se choca con los patrones del fondo (VRAM < 0x84), carga la espada; al bajar del todo sale (b4:A4DE)
	bit 7,(ix+007h)		;a291   ; +0x07 estado (bit 7: ya preparado)
	jp z,kelesis_sala_pon		;a295   ; kelesis_sala_pon: Kelesis en Y 0xA0, X 0x58, color 3
	ld a,(ix+001h)		;a298   ; abajo del todo: sale
	cp 0c0h		;a29b
	jp nc,sale_sala		;a29d   ; sale_sala: quita las vueltas
	call herida		;a2a0   ; herida: el dano recibido
	bit 7,(ix+01eh)		;a2a3   ; +0x1E bit 7: la espada cargada
	jp nz,suelta_espada		;a2a7   ; suelta_espada: mientras se mantiene el disparo
	ld a,(0e000h)		;a2aa   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	bit 4,a		;a2ad
	jr nz,L_A2CA		;a2af
	bit 0,(ix+01dh)		;a2b1
	jp nz,espada_cargada		;a2b5   ; espada_cargada: sonido 0x27 y +0x1E = 0xC3
	ld hl,0e01ch		;a2b8   ; 0x20 cuadros con el disparo: la espada cargada
	inc (hl)			;a2bb
	ld a,(hl)			;a2bc
	cp 020h		;a2bd
	jr c,L_A2CF		;a2bf
	set 7,(ix+01eh)		;a2c1
	ld (hl),000h		;a2c5
	jp espada_cargada		;a2c7   ; espada_cargada: sonido 0x27 y +0x1E = 0xC3
L_A2CA:
	ld a,01fh		;a2ca
	ld (0e01ch),a		;a2cc
L_A2CF:
	ld a,(0e001h)		;a2cf   ; quieto: solo anima
	cp 004h		;a2d2
	jp z,L_A39E		;a2d4
	ld e,a			;a2d7   ; la velocidad de la direccion (b4:A4A3)
	ld d,000h		;a2d8
	ld hl,0a4a3h		;a2da
	add hl,de			;a2dd
	ld e,(hl)			;a2de
	call 0402bh		;a2df   ; velocidad: E = direccion
	ld e,(ix+00bh)		;a2e2   ; en Y: la nueva Y, si no se sale (0x40-0xBF)...
	ld d,(ix+00ah)		;a2e5   ; +0x0A velocidad Y (alta)
	ld a,d			;a2e8   ; DE = 0?
	or e			;a2e9
	jr z,L_A33F		;a2ea
	ld l,(ix+005h)		;a2ec   ; +0x05 fraccion de la Y
	ld h,(ix+001h)		;a2ef   ; +0x01 Y
	add hl,de			;a2f2
	ld a,h			;a2f3
	cp 0c0h		;a2f4
	jp nc,sale_sala		;a2f6   ; sale_sala: quita las vueltas
	cp 040h		;a2f9
	jr c,L_A33F		;a2fb
	exx			;a2fd
	ld h,a			;a2fe
	ld l,(ix+002h)		;a2ff   ; +0x02 X
	call 04010h		;a302   ; vdp_sin_irq: R1 = 0xC2
	exx			;a305
	bit 7,d		;a306
	exx			;a308
	jr nz,L_A30F		;a309
	ld a,h			;a30b
	add a,00fh		;a30c
	ld h,a			;a30e
L_A30F:
	call dir_vram		;a30f   ; ...y si los patrones de la VRAM de debajo son de suelo (0x80-0x83)
	ld a,(00006h)		;a312   ; el puerto de lectura del VDP (0x98)
	ld c,a			;a315   ; en C
	call 00050h		;a316   ; BIOS SETRD - Enables VDP to read
	in a,(c)		;a319   ; el patron de la VRAM
	add a,080h		;a31b   ; 0x80-0x83 son pared...
	cp 004h		;a31d   ; ...pared?
	jr c,L_A33F		;a31f
	in a,(c)		;a321   ; el patron de la VRAM
	add a,080h		;a323   ; 0x80-0x83 son pared...
	cp 004h		;a325   ; ...pared?
	jr c,L_A33F		;a327
	ld a,(ix+002h)		;a329   ; +0x02 X
	and 007h		;a32c
	jr z,L_A338		;a32e
	in a,(c)		;a330   ; el patron de la VRAM
	add a,080h		;a332   ; 0x80-0x83 son pared...
	cp 004h		;a334   ; ...pared?
	jr c,L_A33F		;a336
L_A338:
	exx			;a338
	ld (ix+001h),h		;a339   ; +0x01 Y
	ld (ix+005h),l		;a33c   ; +0x05 fraccion de la Y
L_A33F:
	ld e,(ix+00dh)		;a33f   ; en X: igual
	ld d,(ix+00ch)		;a342   ; +0x0C velocidad X (alta)
	ld a,d			;a345   ; DE = 0?
	or e			;a346
	jr z,L_A39E		;a347
	ld l,(ix+006h)		;a349   ; +0x06 fraccion de la X
	ld h,(ix+002h)		;a34c   ; +0x02 X
	add hl,de			;a34f
	ld a,h			;a350
	exx			;a351
	ld l,a			;a352
	ld h,(ix+001h)		;a353   ; +0x01 Y
	call 04010h		;a356   ; vdp_sin_irq: R1 = 0xC2
	exx			;a359
	bit 7,d		;a35a
	exx			;a35c
	jr nz,L_A363		;a35d
	ld a,l			;a35f
	add a,00fh		;a360
	ld l,a			;a362
L_A363:
	call dir_vram		;a363   ; dir_vram: HL = la VRAM de la tabla de nombres de la posicion H
	ld a,(00006h)		;a366   ; el puerto de lectura del VDP (0x98)
	ld c,a			;a369   ; en C
	call 00050h		;a36a   ; BIOS SETRD - Enables VDP to read
	in a,(c)		;a36d   ; el patron de la VRAM
	add a,080h		;a36f   ; 0x80-0x83 son pared...
	cp 004h		;a371   ; ...pared?
	jr c,L_A39E		;a373
	ld de,00020h		;a375
	add hl,de			;a378
	call 00050h		;a379   ; BIOS SETRD - Enables VDP to read
	in a,(c)		;a37c   ; el patron de la VRAM
	add a,080h		;a37e   ; 0x80-0x83 son pared...
	cp 004h		;a380   ; ...pared?
	jr c,L_A39E		;a382
	ld a,(ix+001h)		;a384   ; +0x01 Y
	and 007h		;a387
	jr z,L_A397		;a389
	add hl,de			;a38b
	call 00050h		;a38c   ; BIOS SETRD - Enables VDP to read
	in a,(c)		;a38f   ; el patron de la VRAM
	add a,080h		;a391   ; 0x80-0x83 son pared...
	cp 004h		;a393   ; ...pared?
	jr c,L_A39E		;a395
L_A397:
	exx			;a397
	ld (ix+002h),h		;a398   ; +0x02 X
	ld (ix+006h),l		;a39b   ; +0x06 fraccion de la X
L_A39E:
	call 04019h		;a39e   ; vdp_con_irq: R1 = 0xE2
	dec (ix+00eh)		;a3a1   ; la animacion
	jr nz,L_A3BA		;a3a4
	ld a,(ix+00fh)		;a3a6   ; +0x0F cuadros por paso de animacion
	ld (ix+00eh),a		;a3a9   ; +0x0E cuenta de la animacion
	ld a,(ix+010h)		;a3ac   ; +0x10 paso de la animacion
	inc a			;a3af
	inc a			;a3b0
	cp (ix+011h)		;a3b1   ; +0x11 fin de la animacion
	jr c,L_A3B7		;a3b4
	xor a			;a3b6
L_A3B7:
	ld (ix+010h),a		;a3b7   ; +0x10 paso de la animacion
L_A3BA:
	ld a,(ix+01eh)		;a3ba   ; los 4 sprites: con la espada cargada b4:A4BC o b4:A4C0; si no, el paso (b4:A4AC)
	bit 7,a		;a3bd
	jr z,L_A3CF		;a3bf
	bit 6,a		;a3c1
	jr z,L_A3CA		;a3c3
	ld de,0a4bch		;a3c5
	jr L_A3DB		;a3c8
L_A3CA:
	ld de,0a4c0h		;a3ca
	jr L_A3DB		;a3cd
L_A3CF:
	ld a,(ix+010h)		;a3cf   ; +0x10 paso de la animacion
	add a,a			;a3d2
	ld e,a			;a3d3   ; DE = A
	ld d,000h		;a3d4
	ld hl,0a4ach		;a3d6
	add hl,de			;a3d9
	ex de,hl			;a3da
L_A3DB:
	ld hl,(0e009h)		;a3db   ; Y - 16, Y - 8, Y - 4, Y + 2; colores +4, 9, 5, 7
	ld b,(ix+001h)		;a3de   ; +0x01 Y
	ld c,(ix+002h)		;a3e1   ; +0x02 X
	ld a,b			;a3e4
	add a,0f0h		;a3e5   ; Y - 16
	ld (hl),a			;a3e7   ; al sprite
	inc hl			;a3e8
	ld (hl),c			;a3e9   ; al sprite: la Y
	inc hl			;a3ea
	ld a,(de)			;a3eb   ; el primer patron
	inc de			;a3ec
	ld (hl),a			;a3ed   ; al sprite
	inc hl			;a3ee
	ex af,af'			;a3ef
	ld a,(ix+004h)		;a3f0   ; el color de la ficha
	ld (hl),a			;a3f3
	ex af,af'			;a3f4
	inc hl			;a3f5
	ld a,b			;a3f6
	add a,0f8h		;a3f7   ; Y - 8
	ld (hl),a			;a3f9   ; al sprite
	inc hl			;a3fa
	ld (hl),c			;a3fb   ; al sprite: la Y
	inc hl			;a3fc
	ld a,(de)			;a3fd   ; el segundo patron
	inc de			;a3fe
	ld (hl),a			;a3ff   ; al sprite
	inc hl			;a400
	ld (hl),009h		;a401   ; color 9
	inc hl			;a403
	ld a,b			;a404
	add a,0fch		;a405   ; Y - 4
	ld (hl),a			;a407   ; al sprite
	inc hl			;a408
	ld (hl),c			;a409   ; al sprite: la Y
	inc hl			;a40a
	ld a,(de)			;a40b   ; el tercer patron
	inc de			;a40c
	ld (hl),a			;a40d   ; al sprite
	inc hl			;a40e
	ld (hl),005h		;a40f   ; color 5
	inc hl			;a411
	ld a,b			;a412
	add a,002h		;a413   ; Y + 2
	ld (hl),a			;a415   ; al sprite
	inc hl			;a416
	ld (hl),c			;a417   ; al sprite: la Y
	inc hl			;a418
	ld a,(de)			;a419   ; el cuarto patron
	ld (hl),a			;a41a   ; al sprite
	inc hl			;a41b
	ld (hl),007h		;a41c   ; color 7
	inc hl			;a41e
	ld (0e009h),hl		;a41f   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld a,018h		;a422   ; su caja (forma 0x18)
	call caja_espada		;a424   ; caja_espada: la caja de la espada
	ret			;a427
espada_cargada:		; sonido 0x27 y +0x1E = 0xC3
	ld a,027h		;a428
	call 0404ch		;a42a   ; sonido 0x27
	ld (ix+01dh),000h		;a42d
	ld (ix+01eh),0c3h		;a431
	jr cuenta_espada		;a435
suelta_espada:		; mientras se mantiene el disparo (hasta 0x10 cuadros) sigue; luego +0x1E = 0xE3
	bit 6,(ix+01eh)		;a437
	jr nz,cuenta_espada		;a43b
	ld hl,0e01ch		;a43d
	ld a,(0e000h)		;a440   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	bit 4,a		;a443
	jr nz,L_A44E		;a445
	inc (hl)			;a447
	ld a,(hl)			;a448
	cp 010h		;a449
	jp c,L_A3BA		;a44b
L_A44E:
	ld (hl),000h		;a44e
	ld a,0e3h		;a450
	ld (ix+01eh),a		;a452
cuenta_espada:		; +0x1E baja; al llegar a 0 en los bits bajos, 0x80 o 0
	ld a,(ix+01eh)		;a455   ; la cuenta de la espada (bits bajos de +0x1E)
	dec a			;a458
	ld b,a			;a459
	and 00fh		;a45a   ; acabada?
	jr z,L_A464		;a45c
	ld (ix+01eh),b		;a45e   ; aun no
	jp L_A3BA		;a461
L_A464:
	bit 5,b		;a464
	jr nz,L_A470		;a466
	ld a,080h		;a468
	ld (ix+01eh),a		;a46a
	jp L_A3BA		;a46d
L_A470:
	xor a			;a470
	ld (ix+01eh),a		;a471
	jp L_A3BA		;a474
kelesis_sala_pon:		; Kelesis en Y 0xA0, X 0x58, color 3
	xor a			;a477
	ld (ix+003h),a		;a478   ; +0x03 patron del sprite
	ld (ix+008h),a		;a47b   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+001h),0a0h		;a47e   ; +0x01 Y
	ld (ix+002h),058h		;a482   ; +0x02 X
	ld (ix+004h),003h		;a486   ; +0x04 color del sprite
	ld (ix+011h),008h		;a48a   ; +0x11 fin de la animacion
	ld (ix+010h),000h		;a48e   ; +0x10 paso de la animacion
	ld (ix+00eh),001h		;a492   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;a496   ; +0x0F cuadros por paso de animacion
	ld (ix+009h),002h		;a49a   ; +0x09 pasos de aceleracion por cuadro
	set 7,(ix+007h)		;a49e   ; +0x07 estado (bit 7: ya preparado)
	ret			;a4a2

; ----------------------------------------------------------------------
; DATOS velocidad_sala: la direccion de la velocidad por 0xE001 (0-8)
;   0xa4a3..0xa4ac  (9 bytes)
DATA_velocidad_sala:
	defb 006h,008h,00ah,004h,000h,00ch,002h,000h,00eh	; a4a3  .........

; ----------------------------------------------------------------------
; DATOS sprites_sala: los patrones de Kelesis en la sala por paso, y los de la
;   espada cargada
;   0xa4ac..0xa4c4  (24 bytes)
DATA_sprites_sala:
	defb 000h,004h,00ch,010h,000h,004h,00ch,014h,000h,008h,00ch,018h,000h,008h,00ch,01ch	; a4ac  ................
	defb 000h,020h,024h,028h,000h,02ch,030h,034h	; a4bc  . $(.,04

; ======================================================================
; CODIGO 0xa4c4..0xa725  (609 bytes)
; ======================================================================


dir_vram:		; HL = la VRAM de la tabla de nombres de la posicion H (Y), L (X)
	srl h		;a4c4   ; H = Y / 8
	srl h		;a4c6
	srl h		;a4c8
	srl l		;a4ca   ; L = X / 8
	srl l		;a4cc
	srl l		;a4ce
	ld c,l			;a4d0
	ld b,h			;a4d1
	ld hl,037e0h		;a4d2   ; 0x37E0 + (fila + 1) * 0x20...
	ld de,00020h		;a4d5
	inc b			;a4d8
L_A4D9:
	add hl,de			;a4d9
	djnz L_A4D9		;a4da
	add hl,bc			;a4dc   ; ...+ columna
	ret			;a4dd
sale_sala:		; quita las vueltas; con los 8 jefes vencidos (0xE01E = 0xFF) EL FINAL (b6 funcion 0); si no, b4:A4ED
	pop bc			;a4de
	pop bc			;a4df
	ld a,(0e01eh)		;a4e0   ; 0xE01E jefes vencidos (b7:593D)
	cp 0ffh		;a4e3
	jp nz,vuelve_al_mapa		;a4e5   ; vuelve_al_mapa
	ld a,0c0h		;a4e8
	jp 04049h		;a4ea   ; b6 funcion 0x00: el_final
vuelve_al_mapa:		; (funcion 0x1C) de una sala cerrada al mapa: sin sprites ni objetos, silencio, el fondo (b3 funcion 0), Kelesis en la entrada (0xE04A, 0xE04B) como tipo 1 y la pantalla del mapa
	call 04055h		;a4ed   ; pantalla apagada, sin objetos, sin sprites
	call 04052h		;a4f0   ; limpia_24x24: pone a 0x20 las 24 primeras columnas de las 24 filas de la tabla de no
	ld hl,03b00h		;a4f3
	ld a,0d0h		;a4f6
	call 0004dh		;a4f8   ; BIOS WRTVRM - Writes data in VRAM
	call 04040h		;a4fb   ; borra_objetos: los 32 objetos de 0xD000 a cero
	xor a			;a4fe
	ld (0e00bh),a		;a4ff   ; 0xE00B bytes de sprites a volcar (b7:527E)
	ld (0e06ah),a		;a502
	ld a,022h		;a505   ; silencio y el fondo del mapa
	call 04046h		;a507   ; b1 funcion 0x02: calla
	ld a,060h		;a50a
	call 04046h		;a50c   ; b3 funcion 0x00: fondo_mapa
	ld hl,0e04ah		;a50f   ; Kelesis donde estaba la entrada
	ld ix,0d000h		;a512   ; 0xD000 Kelesis (objeto 0)
	ld a,(hl)			;a516
	ld (ix+002h),a		;a517   ; +0x02 X
	inc hl			;a51a
	ld a,(hl)			;a51b
	ld (ix+001h),a		;a51c   ; +0x01 Y
	ld (ix+000h),001h		;a51f   ; +0x00 tipo
	call 0403dh		;a523   ; la pantalla (0x403D), b2 funcion 0 y a la zona (0x403A)
	ld a,040h		;a526
	call 04046h		;a528   ; b2 funcion 0x00: sprites_pantalla
	jp 0403ah		;a52b   ; en_la_zona: la zona
al_suelo:		; (funcion 0x0D) si debajo de Kelesis no hay suelo (patrones 0x80-0x83 de la VRAM), baja a la fila de 8 siguiente
	ld ix,0d000h		;a52e   ; 0xD000 Kelesis (objeto 0)
	ld l,(ix+002h)		;a532   ; +0x02 X
	ld h,(ix+001h)		;a535   ; +0x01 Y
	call dir_vram		;a538   ; la VRAM de su posicion
	call 04010h		;a53b   ; vdp_sin_irq: R1 = 0xC2
	ld a,(00006h)		;a53e   ; el puerto de lectura del VDP (0x98)
	ld c,a			;a541   ; en C
	call 00050h		;a542   ; BIOS SETRD - Enables VDP to read
	in a,(c)		;a545   ; los patrones de debajo: suelo (0x80-0x83)?
	add a,080h		;a547   ; 0x80-0x83 son pared...
	cp 004h		;a549   ; ...pared?
	jr c,L_A566		;a54b
	in a,(c)		;a54d   ; el patron de la VRAM
	add a,080h		;a54f   ; 0x80-0x83 son pared...
	cp 004h		;a551   ; ...pared?
	jr c,L_A566		;a553
	ld a,(ix+002h)		;a555   ; +0x02 X
	and 007h		;a558
	jp z,04019h		;a55a   ; vdp_con_irq: R1 = 0xE2
	in a,(c)		;a55d   ; el patron de la VRAM
	add a,080h		;a55f   ; 0x80-0x83 son pared...
	cp 004h		;a561   ; ...pared?
	jp nc,04019h		;a563   ; vdp_con_irq: R1 = 0xE2
L_A566:
	ld a,(ix+001h)		;a566   ; no: a la fila siguiente
	and 0f8h		;a569
	add a,008h		;a56b
	ld (ix+001h),a		;a56d   ; +0x01 Y
	jp 04019h		;a570   ; vdp_con_irq: R1 = 0xE2
rayo_espada:		; (funcion 8) el rayo de la espada cargada (0xD01E bit 7 sin el 6): un sprite (patron 0x38, color 15) 0x20 por encima de Kelesis, con su caja
	ld a,(0d01eh)		;a573
	bit 7,a		;a576
	jr z,L_A57E		;a578
	bit 6,a		;a57a
	jr z,L_A583		;a57c
L_A57E:
	res 7,(ix+007h)		;a57e   ; +0x07 estado (bit 7: ya preparado)
	ret			;a582
L_A583:
	set 7,(ix+007h)		;a583   ; +0x07 estado (bit 7: ya preparado)
	ld hl,(0d001h)		;a587   ; 0xD001 Y de Kelesis
	ld (ix+002h),h		;a58a   ; +0x02 X
	ld a,l			;a58d
	sub 020h		;a58e
	ld (ix+001h),a		;a590   ; +0x01 Y
	ld b,h			;a593
	ld hl,(0e009h)		;a594   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld (hl),a			;a597   ; al sprite
	inc hl			;a598
	ld (hl),b			;a599   ; al sprite: la X
	inc hl			;a59a
	ld (hl),038h		;a59b
	inc hl			;a59d
	ld (hl),00fh		;a59e   ; al sprite: el color
	inc hl			;a5a0
	ld (0e009h),hl		;a5a1   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld a,01ch		;a5a4
	call caja_espada		;a5a6   ; caja_espada: la caja de la espada
	ret			;a5a9
kelesis_jefe:		; (funcion 9, tipo 0x1E) Kelesis en la sala del jefe: la entrada del jefe (0xE0A0 2: quieto 0xE0AA cuadros; 3: sonido 0x1E; 4: sube solo), la herida, la espada, se mueve por la sala (0x10-0xA0, 0-0xC0); por abajo sale (sin jefe)
	bit 7,(ix+007h)		;a5aa   ; +0x07 estado (bit 7: ya preparado)
	jp z,kelesis_jefe_pon		;a5ae   ; kelesis_jefe_pon: Kelesis abajo en el centro
	bit 1,(ix+01bh)		;a5b1
	jr z,L_A5C0		;a5b5
	res 1,(ix+01bh)		;a5b7
	call animacion_kelesis		;a5bb   ; animacion_kelesis: la animacion del lado
	jr L_A5C0		;a5be
L_A5C0:
	ld a,(0e0a0h)		;a5c0   ; 0xE0A0 < 2: se juega
	cp 002h		;a5c3
	jr c,L_A604		;a5c5
	jr nz,L_A5E5		;a5c7
	ld a,0ffh		;a5c9   ; 2: quieto mientras 0xE0AA cuenta...
	ld (0e000h),a		;a5cb   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	ld hl,0e0aah		;a5ce
	dec (hl)			;a5d1
	jr nz,L_A5FD		;a5d2
	ld a,003h		;a5d4   ; ...y luego 3, con el sonido 0x1E (0xE0AA = 0xE0)
	ld (0e0a0h),a		;a5d6
	ld a,01eh		;a5d9
	call 0404ch		;a5db   ; sonido 0x1E
	ld a,0e0h		;a5de
	ld (0e0aah),a		;a5e0
	jr L_A5FD		;a5e3
L_A5E5:
	cp 004h		;a5e5   ; 3: espera otra vez...
	jr z,L_A5F6		;a5e7
	ld hl,0e0aah		;a5e9
	dec (hl)			;a5ec
	jr nz,L_A5FD		;a5ed
	ld a,004h		;a5ef   ; ...y luego 4
	ld (0e0a0h),a		;a5f1
	jr L_A5FD		;a5f4
L_A5F6:
	ld a,005h		;a5f6   ; 4: sube solo (direccion 5)
	ld (0e001h),a		;a5f8   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	jr L_A607		;a5fb
L_A5FD:
	ld a,004h		;a5fd
	ld (0e001h),a		;a5ff   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	jr L_A607		;a602
L_A604:
	call herida		;a604   ; jugando: la herida
L_A607:
	bit 0,(ix+01eh)		;a607   ; espada cargada?
	jp nz,L_9F5D		;a60b
	ld a,(0e001h)		;a60e   ; el lado al que mira: por la direccion y el de antes (b4:A72E / b4:A776)
	cp 004h		;a611
	jp z,L_A6E3		;a613
	cp (ix+01fh)		;a616
	jr z,L_A622		;a619
	ld (ix+01fh),a		;a61b
	ld (ix+01ch),00fh		;a61e
L_A622:
	ex af,af'			;a622
	ld a,(ix+01dh)		;a623
	cp 008h		;a626
	jr nz,L_A633		;a628
	ex af,af'			;a62a
	ld e,a			;a62b   ; DE = A
	ld d,000h		;a62c
	ld hl,0a776h		;a62e
	jr L_A640		;a631
L_A633:
	ex af,af'			;a633
	add a,a			;a634   ; * 4
	add a,a			;a635
	add a,a			;a636
	add a,(ix+01dh)		;a637
	ld d,000h		;a63a
	ld e,a			;a63c
	ld hl,0a72eh		;a63d
L_A640:
	add hl,de			;a640   ; la entrada de la tabla
	ld a,(hl)			;a641
	cp 001h		;a642   ; 1: el mismo lado
	jr z,L_A657		;a644
	cp 002h		;a646   ; 2: el lado contrario
	jr z,L_A64F		;a648
	ld (ix+01bh),a		;a64a   ; si no, ese lado
	jr L_A657		;a64d
L_A64F:
	ld a,(ix+01bh)		;a64f
	xor 004h		;a652
	ld (ix+01bh),a		;a654
L_A657:
	ld a,(0e001h)		;a657   ; la velocidad de la direccion (b4:A725)
	ld e,a			;a65a   ; DE = A
	ld d,000h		;a65b
	ld hl,0a725h		;a65d
	add hl,de			;a660
	ld e,(hl)			;a661
	call 0402bh		;a662   ; velocidad: E = direccion
	ld l,(ix+005h)		;a665   ; Y nueva: por abajo del todo, sale si 0xE0A0 lo deja
	ld h,(ix+001h)		;a668   ; +0x01 Y
	ld e,(ix+00bh)		;a66b   ; +0x0B velocidad Y (baja)
	ld d,(ix+00ah)		;a66e   ; +0x0A velocidad Y (alta)
	add hl,de			;a671
	ld a,h			;a672
	cp 0d0h		;a673
	jr c,L_A685		;a675
	ld a,(0e0a0h)		;a677
	res 2,a		;a67a
	or a			;a67c
	jp z,sale_sala		;a67d   ; sale_sala: quita las vueltas
	ld l,000h		;a680
	ld h,l			;a682
	jr L_A68D		;a683
L_A685:
	cp 0c1h		;a685
	jr c,L_A68D		;a687
	ld l,000h		;a689
	ld h,0c0h		;a68b
L_A68D:
	ld (ix+005h),l		;a68d   ; +0x05 fraccion de la Y
	ld (ix+001h),h		;a690   ; +0x01 Y
	ld l,(ix+006h)		;a693   ; X nueva entre 0x10 y 0xA0
	ld h,(ix+002h)		;a696   ; +0x02 X
	ld e,(ix+00dh)		;a699   ; +0x0D velocidad X (baja)
	ld d,(ix+00ch)		;a69c   ; +0x0C velocidad X (alta)
	add hl,de			;a69f
	ld a,h			;a6a0
	cp 010h		;a6a1
	jr nc,L_A6AB		;a6a3
	ld l,000h		;a6a5
	ld h,010h		;a6a7
	jr L_A6B3		;a6a9
L_A6AB:
	cp 0a0h		;a6ab
	jr c,L_A6B3		;a6ad
	ld l,000h		;a6af
	ld h,0a0h		;a6b1
L_A6B3:
	ld (ix+006h),l		;a6b3   ; +0x06 fraccion de la X
	ld (ix+002h),h		;a6b6   ; +0x02 X
	ld a,(ix+01bh)		;a6b9   ; el lado para la espada (b4:A77F)
	srl a		;a6bc
	srl a		;a6be
	ld e,a			;a6c0   ; DE = A
	ld d,000h		;a6c1
	ld hl,0a77fh		;a6c3
	add hl,de			;a6c6
	ld a,(hl)			;a6c7
	ld (0e015h),a		;a6c8
	ld a,(0e001h)		;a6cb   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	cp 004h		;a6ce
	jr z,L_A6E3		;a6d0
	inc (ix+01ch)		;a6d2   ; la animacion cada 8 cuadros
	ld a,(ix+01ch)		;a6d5
	and 007h		;a6d8
	call z,animacion_kelesis		;a6da   ; animacion_kelesis: la animacion del lado
	ld a,(ix+01bh)		;a6dd
	call caja_espada		;a6e0   ; caja_espada: la caja de la espada
L_A6E3:
	ld a,(0e001h)		;a6e3   ; la direccion de antes, choques y la espada (b4:9F17)
	ld (ix+01dh),a		;a6e6
	call 04079h		;a6e9   ; sprite: un sprite del objeto
	jp L_9F17		;a6ec
kelesis_jefe_pon:		; Kelesis abajo en el centro (Y 0xB0, X 0x58), la espada como tipo 0x1F
	ld (ix+001h),0b0h		;a6ef   ; +0x01 Y
	ld (ix+002h),058h		;a6f3   ; +0x02 X
	ld (ix+003h),000h		;a6f7   ; +0x03 patron del sprite
	ld (ix+004h),003h		;a6fb   ; +0x04 color del sprite
	ld (ix+009h),002h		;a6ff   ; +0x09 pasos de aceleracion por cuadro
	xor a			;a703
	ld (ix+008h),a		;a704   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+01bh),a		;a707
	ld (ix+01ch),a		;a70a
	ld (ix+01dh),006h		;a70d
	ld (ix+01fh),004h		;a711
	ld a,01fh		;a715
	ld (0d030h),a		;a717   ; 0xD030 la espada (objeto 1)
	call animacion_kelesis		;a71a   ; animacion_kelesis: la animacion del lado
	set 7,(ix+007h)		;a71d   ; +0x07 estado (bit 7: ya preparado)
	call caja_espada		;a721   ; caja_espada: la caja de la espada
	ret			;a724

; ----------------------------------------------------------------------
; DATOS tablas_jefe: la velocidad por direccion (b4:A725), el lado por
;   direccion y lado anterior (b4:A72E, A776) y la direccion de la espada por
;   lado (b4:A77F)
;   0xa725..0xa783  (94 bytes)
DATA_tablas_jefe:
	defb 006h,008h,00ah,004h,000h,00ch,002h,000h,00eh,001h,008h,008h,000h,000h,008h,000h	; a725  ................
	defb 000h,008h,001h,008h,008h,008h,008h,008h,008h,008h,008h,001h,008h,004h,004h,002h	; a735  ................
	defb 004h,000h,000h,000h,001h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h	; a745  ................
	defb 001h,004h,004h,004h,004h,004h,001h,004h,004h,000h,000h,002h,000h,000h,00ch,001h	; a755  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,001h,002h,004h,004h,00ch,004h,004h,00ch	; a765  ................
	defb 00ch,002h,008h,004h,000h,001h,004h,00ch,00ch,001h,003h,005h,001h,007h	; a775  ..............

; ======================================================================
; CODIGO 0xa783..0xa7fc  (121 bytes)
; ======================================================================


espada_b:		; (funcion 0x0A) la espada (b4:A04A)
	jp espada		;a783   ; espada
kelesis_lado:		; (funcion 0x0B) Kelesis en la cueva de lado: la pantalla le empuja (velocidad X -1 o -2), la herida, la espada y el mando por la tabla b4:A7FC
	bit 7,(ix+007h)		;a786   ; +0x07 estado (bit 7: ya preparado)
	jp z,kelesis_lado_pon		;a78a   ; kelesis_lado_pon: Kelesis arriba a la izquierda
	xor a			;a78d   ; 0xE052 = 0
	ld (0e052h),a		;a78e
	call herida		;a791   ; herido: se queda parado...
	jr nc,L_A7C3		;a794
	call 04025h		;a796   ; lee_mando: 0xE000 = mandos 1 y 2 + cursores y espacio
	ld a,0ffh		;a799
	ld (0e000h),a		;a79b   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	ld a,(0e001h)		;a79e   ; ...y se lo lleva el desplazamiento (X -1 o -2)
	or a			;a7a1
	jr z,L_A7BB		;a7a2
	cp 003h		;a7a4
	jr z,L_A7BB		;a7a6
	cp 006h		;a7a8
	jr z,L_A7BB		;a7aa
	ld a,004h		;a7ac
	ld (0e001h),a		;a7ae   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	ld (ix+00dh),000h		;a7b1   ; +0x0D velocidad X (baja)
	ld (ix+00ch),0feh		;a7b5   ; +0x0C velocidad X (alta)
	jr L_A7C3		;a7b9
L_A7BB:
	ld (ix+00dh),000h		;a7bb   ; +0x0D velocidad X (baja)
	ld (ix+00ch),0ffh		;a7bf   ; +0x0C velocidad X (alta)
L_A7C3:
	bit 7,(ix+01eh)		;a7c3   ; espada cargada?
	jp nz,suelta_espada_lado		;a7c7   ; suelta_espada_lado: mientras se mantiene el disparo hasta 0x10 cuadros
	ld a,(0e000h)		;a7ca   ; el disparo: la espada cargada a los 0x20 cuadros
	bit 4,a		;a7cd
	jr nz,L_A7EA		;a7cf
	bit 0,(ix+01dh)		;a7d1
	jp nz,espada_cargada_lado		;a7d5   ; espada_cargada_lado: sonido 0x27 y +0x1E = 0xC7
	ld hl,0e01ch		;a7d8
	inc (hl)			;a7db
	ld a,(hl)			;a7dc
	cp 020h		;a7dd
	jr c,L_A7EF		;a7df
	set 7,(ix+01eh)		;a7e1
	ld (hl),000h		;a7e5
	jp espada_cargada_lado		;a7e7   ; espada_cargada_lado: sonido 0x27 y +0x1E = 0xC7
L_A7EA:
	ld a,01fh		;a7ea
	ld (0e01ch),a		;a7ec
L_A7EF:
	ld (ix+024h),000h		;a7ef
	ld a,(0e001h)		;a7f3   ; la rutina de la direccion (b4:A7FC)
	ld hl,0a7fch		;a7f6
	jp 0401fh		;a7f9   ; despacha: salta a la palabra A de la tabla HL

; ----------------------------------------------------------------------
; DATOS dir_lado_tabla: la rutina de cada direccion en la cueva de lado
;   (b4:A7F6): b4:A85A, A80E, A80E, A85A, A85E, A85E, A85A, A839, A839
;   0xa7fc..0xa80e  (18 bytes)
DATA_dir_lado_tabla:
	defb 05ah,0a8h,00eh,0a8h,00eh,0a8h,05ah,0a8h,05eh,0a8h,05eh,0a8h,05ah,0a8h,039h,0a8h	; a7fc  Z.....Z.^.^.Z.9.
	defb 039h,0a8h	; a80c

; ======================================================================
; CODIGO 0xa80e..0xa942  (308 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== la cueva de lado: plataformas (las paredes son los patrones 0x80-0x83 de la VRAM), salto y gravedad =====
; ----------------------------------------------------------------------
lado_frena_izq:		; hacia la izquierda: la velocidad X baja en +0x17 hasta -2
	ld a,(ix+00dh)		;a80e   ; +0x0D velocidad X (baja)
	or a			;a811
	ld l,a			;a812
	jr nz,L_A81C		;a813
	ld a,(ix+00ch)		;a815   ; +0x0C velocidad X (alta)
	cp 0feh		;a818
	jr z,lado_igual		;a81a
L_A81C:
	ld h,(ix+00ch)		;a81c   ; +0x0C velocidad X (alta)
	ld e,(ix+017h)		;a81f   ; +0x17 aceleracion X
	ld d,000h		;a822
	or a			;a824   ; sin acarreo
	sbc hl,de		;a825   ; HL - DE
	ld a,h			;a827
	cp 0fdh		;a828
	jr nz,L_A830		;a82a
	ld l,000h		;a82c
	ld h,0feh		;a82e
L_A830:
	ld (ix+00dh),l		;a830   ; +0x0D velocidad X (baja)
	ld (ix+00ch),h		;a833   ; +0x0C velocidad X (alta)
	ex de,hl			;a836
	jr lado_mueve_x		;a837
lado_der:		; hacia la derecha: sube en +0x17 hasta 2
	ld a,(ix+00ch)		;a839   ; +0x0C velocidad X (alta)
	cp 002h		;a83c
	jr z,lado_igual		;a83e
	ld h,a			;a840
	ld l,(ix+00dh)		;a841   ; +0x0D velocidad X (baja)
	ld e,(ix+017h)		;a844   ; +0x17 aceleracion X
	ld d,000h		;a847
	add hl,de			;a849
	ld a,h			;a84a
	cp 002h		;a84b
	jr nz,L_A851		;a84d
	ld l,000h		;a84f
L_A851:
	ld (ix+00dh),l		;a851   ; +0x0D velocidad X (baja)
	ld (ix+00ch),h		;a854   ; +0x0C velocidad X (alta)
	ex de,hl			;a857
	jr lado_mueve_x		;a858
lado_quieto_b:		; +0x24 = 1
	ld (ix+024h),001h		;a85a
lado_frena:		; sin direccion: la velocidad X vuelve a 0 de +0x17 en +0x17
	ld l,(ix+00dh)		;a85e   ; +0x0D velocidad X (baja)
	ld h,(ix+00ch)		;a861   ; +0x0C velocidad X (alta)
	ld a,h			;a864   ; HL = 0?
	or l			;a865
	jp z,lado_suelo		;a866   ; lado_suelo: en el suelo
	ld e,(ix+017h)		;a869   ; +0x17 aceleracion X
	ld d,000h		;a86c
	bit 7,h		;a86e
	jr nz,L_A877		;a870
	or a			;a872   ; sin acarreo
	sbc hl,de		;a873   ; HL - DE
	jr L_A878		;a875
L_A877:
	add hl,de			;a877
L_A878:
	ld (ix+00dh),l		;a878   ; +0x0D velocidad X (baja)
	ld (ix+00ch),h		;a87b   ; +0x0C velocidad X (alta)
	ex de,hl			;a87e
	jr lado_mueve_x		;a87f
lado_igual:		; la misma velocidad
	ld e,(ix+00dh)		;a881   ; +0x0D velocidad X (baja)
	ld d,(ix+00ch)		;a884   ; +0x0C velocidad X (alta)
lado_mueve_x:		; X nueva: si choca con pared (b4:AC72) se ajusta a la rejilla de 8; pasar de X 0x60 hace que la pantalla avance (0xE052 = 1); por la derecha del todo sale (solo en la cueva 4)
	ld l,(ix+006h)		;a887   ; +0x06 fraccion de la X
	ld h,(ix+002h)		;a88a   ; +0x02 X
	add hl,de			;a88d
	push hl			;a88e
	ld l,h			;a88f
	ld a,(ix+001h)		;a890   ; +0x01 Y
	bit 7,(ix+00ch)		;a893   ; hacia la derecha: la pared de delante (Y - 16, X + 15)
	jr nz,L_A8BF		;a897
	add a,0f0h		;a899
	ld h,a			;a89b
	ld a,l			;a89c
	add a,00fh		;a89d
	ld l,a			;a89f
	call pared		;a8a0   ; pared: acarreo si en la VRAM de la posicion HL hay pared
	jr nc,L_A8AE		;a8a3
	pop hl			;a8a5
	ld l,000h		;a8a6
	ld a,h			;a8a8
	and 0f8h		;a8a9
	ld h,a			;a8ab
	jr L_A8D9		;a8ac
L_A8AE:
	pop hl			;a8ae
	ld a,h			;a8af   ; a partir de X 0x60 Kelesis se queda y avanza la pantalla
	cp 061h		;a8b0
	jr c,L_A8D9		;a8b2
	ld h,060h		;a8b4
	ld l,000h		;a8b6
	ld a,001h		;a8b8
	ld (0e052h),a		;a8ba
	jr L_A8D9		;a8bd
L_A8BF:
	add a,0f0h		;a8bf   ; hacia la izquierda: la pared de detras
	ld h,a			;a8c1
	call pared		;a8c2   ; pared: acarreo si en la VRAM de la posicion HL hay pared
	jr nc,L_A8D8		;a8c5
	pop hl			;a8c7
	xor a			;a8c8
	ld (ix+00ch),a		;a8c9   ; +0x0C velocidad X (alta)
	ld (ix+00dh),a		;a8cc   ; +0x0D velocidad X (baja)
	ld l,a			;a8cf
	ld a,h			;a8d0
	and 0f8h		;a8d1
	add a,008h		;a8d3
	ld h,a			;a8d5
	jr L_A8D9		;a8d6
L_A8D8:
	pop hl			;a8d8
L_A8D9:
	ld a,h			;a8d9   ; X 0xC0 o mas: fuera
	cp 0c0h		;a8da
	jr nc,L_A8E6		;a8dc
	ld (ix+006h),l		;a8de   ; +0x06 fraccion de la X
	ld (ix+002h),h		;a8e1   ; +0x02 X
	jr lado_suelo		;a8e4
L_A8E6:
	ld a,(0e05ah)		;a8e6   ; 0xE05A grupo de graficos (b7:499F)
	cp 004h		;a8e9
	jp nz,sale_sala		;a8eb   ; sale_sala: quita las vueltas
lado_suelo:		; en el suelo (+0x1F = 0): si debajo no hay pared empieza a caer; si no, la direccion (b4:A942)
	ld a,(ix+01fh)		;a8ee
	or a			;a8f1
	jp nz,en_el_aire		;a8f2   ; en_el_aire: la gravedad
	ld a,(ix+002h)		;a8f5   ; +0x02 X
	ld l,a			;a8f8
	and 006h		;a8f9
	jp nz,L_A936		;a8fb
	ld a,(ix+001h)		;a8fe   ; los patrones de debajo de los pies
	add a,010h		;a901
	ld h,a			;a903
	call dir_vram		;a904   ; dir_vram: HL = la VRAM de la tabla de nombres de la posicion H
	call 04010h		;a907   ; vdp_sin_irq: R1 = 0xC2
	call 00050h		;a90a   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;a90d   ; el puerto de lectura del VDP (0x98)
	ld c,a			;a910   ; en C
	ex (sp),hl			;a911   ; espera para el VDP
	ex (sp),hl			;a912
	in a,(c)		;a913   ; el patron de la VRAM
	add a,080h		;a915   ; 0x80-0x83 son pared...
	cp 004h		;a917   ; ...pared?
	jr c,L_A936		;a919
	ex (sp),hl			;a91b   ; espera para el VDP
	ex (sp),hl			;a91c
	in a,(c)		;a91d   ; el patron de la VRAM
	add a,080h		;a91f   ; 0x80-0x83 son pared...
	cp 004h		;a921   ; ...pared?
	jr c,L_A936		;a923
	call 04019h		;a925   ; vdp_con_irq: R1 = 0xE2
	ld (ix+01fh),001h		;a928   ; nada debajo: cae (+0x1F = 1)
	xor a			;a92c
	ld (ix+00ah),a		;a92d   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;a930   ; +0x0B velocidad Y (baja)
	jp sprites_lado		;a933   ; sprites_lado: los 4 sprites de Kelesis en la cueva de lado
L_A936:
	call 04019h		;a936   ; vdp_con_irq: R1 = 0xE2
	ld a,(0e001h)		;a939   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	ld hl,0a942h		;a93c
	jp 0401fh		;a93f   ; despacha: salta a la palabra A de la tabla HL

; ----------------------------------------------------------------------
; DATOS dir_lado: la rutina de cada direccion en la cueva de lado: salto
;   (b4:A954) con arriba
;   0xa942..0xa954  (18 bytes)
DATA_dir_lado:
	defw 0aa83h,0aa83h,0a954h,0aa83h,0aa83h,0a954h,0aa83h,0aa83h,0a954h	; a942

; ======================================================================
; CODIGO 0xa954..0xabc0  (620 bytes)
; ======================================================================


salto:		; si encima no hay pared: sonido 0x26, velocidad Y -0x390 y en el aire (+0x1F = 1)
	ld l,(ix+002h)		;a954   ; +0x02 X
	ld a,(ix+001h)		;a957   ; los patrones de encima de la cabeza (Y - 24)
	add a,0e8h		;a95a
	ld h,a			;a95c
	call dir_vram		;a95d   ; dir_vram: HL = la VRAM de la tabla de nombres de la posicion H
	call 04010h		;a960   ; vdp_sin_irq: R1 = 0xC2
	call 00050h		;a963   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;a966   ; el puerto de lectura del VDP (0x98)
	ld c,a			;a969   ; en C
	ex (sp),hl			;a96a   ; espera para el VDP
	ex (sp),hl			;a96b
	in a,(c)		;a96c   ; el patron de la VRAM
	add a,080h		;a96e   ; 0x80-0x83 son pared...
	cp 004h		;a970   ; ...pared?
	jr c,L_A98F		;a972
	ex (sp),hl			;a974   ; espera para el VDP
	ex (sp),hl			;a975
	in a,(c)		;a976   ; el patron de la VRAM
	add a,080h		;a978   ; 0x80-0x83 son pared...
	cp 004h		;a97a   ; ...pared?
	jr c,L_A98F		;a97c
	ld a,(ix+002h)		;a97e   ; +0x02 X
	and 006h		;a981
	jr z,L_A995		;a983
	ex (sp),hl			;a985   ; espera para el VDP
	ex (sp),hl			;a986
	in a,(c)		;a987   ; el patron de la VRAM
	add a,080h		;a989   ; 0x80-0x83 son pared...
	cp 004h		;a98b   ; ...pared?
	jr nc,L_A995		;a98d
L_A98F:
	call 04019h		;a98f   ; vdp_con_irq: R1 = 0xE2
	jp sprites_lado		;a992   ; sprites_lado: los 4 sprites de Kelesis en la cueva de lado
L_A995:
	call 04019h		;a995   ; el salto
	ld a,026h		;a998
	call 0404ch		;a99a   ; sonido 0x26
	ld hl,0fc70h		;a99d
	ld (ix+00bh),l		;a9a0   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),h		;a9a3   ; +0x0A velocidad Y (alta)
	ld (ix+01fh),001h		;a9a6
	jp sprites_lado		;a9aa   ; sprites_lado: los 4 sprites de Kelesis en la cueva de lado
en_el_aire:		; la gravedad: la velocidad Y sube en +0x16 hasta 4
	ld a,(ix+00ah)		;a9ad   ; +0x0A velocidad Y (alta)
	cp 004h		;a9b0
	jr z,L_A9CE		;a9b2
	ld h,a			;a9b4
	ld l,(ix+00bh)		;a9b5   ; +0x0B velocidad Y (baja)
	ld e,(ix+016h)		;a9b8   ; +0x16 aceleracion Y
	ld d,000h		;a9bb
	add hl,de			;a9bd
	ld a,h			;a9be
	cp 004h		;a9bf
	jr nz,L_A9C5		;a9c1
	ld l,000h		;a9c3
L_A9C5:
	ld (ix+00ah),h		;a9c5   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),l		;a9c8   ; +0x0B velocidad Y (baja)
	ex de,hl			;a9cb
	jr cae		;a9cc
L_A9CE:
	ld e,(ix+00bh)		;a9ce   ; +0x0B velocidad Y (baja)
	ld d,(ix+00ah)		;a9d1   ; +0x0A velocidad Y (alta)
cae:		; Y nueva: bajando, si toca suelo se queda encima; subiendo, si toca techo empieza a caer
	ld l,(ix+005h)		;a9d4   ; +0x05 fraccion de la Y
	ld h,(ix+001h)		;a9d7   ; +0x01 Y
	add hl,de			;a9da
	push hl			;a9db
	ld l,(ix+002h)		;a9dc   ; +0x02 X
	bit 7,d		;a9df
	jr nz,L_AA2D		;a9e1
	ld a,h			;a9e3   ; bajando: los pies
	add a,00fh		;a9e4
	ld h,a			;a9e6
	call dir_vram		;a9e7   ; dir_vram: HL = la VRAM de la tabla de nombres de la posicion H
	call 04010h		;a9ea   ; vdp_sin_irq: R1 = 0xC2
	call 00050h		;a9ed   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;a9f0   ; el puerto de lectura del VDP (0x98)
	ld c,a			;a9f3   ; en C
	ex (sp),hl			;a9f4   ; espera para el VDP
	ex (sp),hl			;a9f5
	in a,(c)		;a9f6   ; el patron de la VRAM
	add a,080h		;a9f8   ; 0x80-0x83 son pared...
	cp 004h		;a9fa   ; ...pared?
	jr c,L_AA19		;a9fc
	ex (sp),hl			;a9fe   ; espera para el VDP
	ex (sp),hl			;a9ff
	in a,(c)		;aa00   ; el patron de la VRAM
	add a,080h		;aa02   ; 0x80-0x83 son pared...
	cp 004h		;aa04   ; ...pared?
	jr c,L_AA19		;aa06
	ld a,(ix+002h)		;aa08   ; +0x02 X
	and 006h		;aa0b
	jr z,L_AA79		;aa0d
	ex (sp),hl			;aa0f   ; espera para el VDP
	ex (sp),hl			;aa10
	in a,(c)		;aa11   ; el patron de la VRAM
	add a,080h		;aa13   ; 0x80-0x83 son pared...
	cp 004h		;aa15   ; ...pared?
	jr nc,L_AA79		;aa17
L_AA19:
	call 04019h		;aa19   ; toca suelo: en la rejilla de 16 y en tierra
	ld (ix+01fh),000h		;aa1c
	pop hl			;aa20
	ld a,h			;aa21
	and 0f0h		;aa22
	ld (ix+001h),a		;aa24   ; +0x01 Y
	ld (ix+005h),000h		;aa27   ; +0x05 fraccion de la Y
	jr sprites_lado		;aa2b
L_AA2D:
	ld a,h			;aa2d   ; subiendo: la cabeza
	ld a,h			;aa2e
	add a,0f0h		;aa2f
	ld h,a			;aa31
	call dir_vram		;aa32   ; dir_vram: HL = la VRAM de la tabla de nombres de la posicion H
	call 04010h		;aa35   ; vdp_sin_irq: R1 = 0xC2
	call 00050h		;aa38   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;aa3b   ; el puerto de lectura del VDP (0x98)
	ld c,a			;aa3e   ; en C
	ex (sp),hl			;aa3f   ; espera para el VDP
	ex (sp),hl			;aa40
	in a,(c)		;aa41   ; el patron de la VRAM
	add a,080h		;aa43   ; 0x80-0x83 son pared...
	cp 004h		;aa45   ; ...pared?
	jr c,L_AA64		;aa47
	ex (sp),hl			;aa49   ; espera para el VDP
	ex (sp),hl			;aa4a
	in a,(c)		;aa4b   ; el patron de la VRAM
	add a,080h		;aa4d   ; 0x80-0x83 son pared...
	cp 004h		;aa4f   ; ...pared?
	jr c,L_AA64		;aa51
	ld a,(ix+002h)		;aa53   ; +0x02 X
	and 006h		;aa56
	jr z,L_AA79		;aa58
	ex (sp),hl			;aa5a   ; espera para el VDP
	ex (sp),hl			;aa5b
	in a,(c)		;aa5c   ; el patron de la VRAM
	add a,080h		;aa5e   ; 0x80-0x83 son pared...
	cp 004h		;aa60   ; ...pared?
	jr nc,L_AA79		;aa62
L_AA64:
	call 04019h		;aa64   ; toca techo: velocidad Y 0
	pop hl			;aa67
	ld a,h			;aa68
	and 0f0h		;aa69
	add a,010h		;aa6b
	ld (ix+001h),a		;aa6d   ; +0x01 Y
	xor a			;aa70
	ld (ix+00ah),a		;aa71   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;aa74   ; +0x0B velocidad Y (baja)
	jr sprites_lado		;aa77
L_AA79:
	call 04019h		;aa79   ; libre: la Y nueva
	pop hl			;aa7c
	ld (ix+001h),h		;aa7d   ; +0x01 Y
	ld (ix+005h),l		;aa80   ; +0x05 fraccion de la Y
sprites_lado:		; los 4 sprites de Kelesis en la cueva de lado (espada cargada: b4:ABD0/ABD4; si no, el paso por la velocidad: b4:ABC0)
	ld a,(ix+024h)		;aa83   ; +0x24 distinto de 0: los otros sprites
	or a			;aa86
	jr nz,sprites_lado_b		;aa87
	bit 7,(ix+01eh)		;aa89   ; la espada cargada?
	jr z,L_AAA1		;aa8d
	bit 6,(ix+01eh)		;aa8f   ; bit 6: el primer dibujo (b4:ABD0)...
	jr z,L_AA9B		;aa93
	ld de,0abd0h		;aa95
	jp L_A3DB		;aa98
L_AA9B:
	ld de,0abd4h		;aa9b   ; ...si no, el segundo (b4:ABD4)
	jp L_A3DB		;aa9e
L_AAA1:
	ld h,(ix+010h)		;aaa1   ; +0x10 paso de la animacion
	ld a,(ix+01fh)		;aaa4
	or a			;aaa7
	jr nz,L_AABA		;aaa8
	ld l,(ix+011h)		;aaaa   ; +0x11 fin de la animacion
	ld e,(ix+00dh)		;aaad   ; +0x0D velocidad X (baja)
	ld d,(ix+00ch)		;aab0   ; +0x0C velocidad X (alta)
	add hl,de			;aab3
	ld (ix+011h),l		;aab4   ; +0x11 fin de la animacion
	ld (ix+010h),h		;aab7   ; +0x10 paso de la animacion
L_AABA:
	ld a,h			;aaba
	rrca			;aabb
	and 00ch		;aabc
	ld e,a			;aabe   ; DE = A
	ld d,000h		;aabf
	ld hl,0abc0h		;aac1
	add hl,de			;aac4
	ex de,hl			;aac5
	jp L_A3DB		;aac6
sprites_lado_b:		; con +0x24: b4:ABDC, ABE0 o ABD8
	bit 7,(ix+01eh)		;aac9   ; la espada cargada?
	jr z,L_AADF		;aacd
	bit 6,(ix+01eh)		;aacf
	jr z,L_AADA		;aad3
	ld de,0abdch		;aad5   ; b4:ABDC
	jr sprites_4		;aad8
L_AADA:
	ld de,0abe0h		;aada   ; b4:ABE0
	jr sprites_4		;aadd
L_AADF:
	ld de,0abd8h		;aadf   ; sin espada: b4:ABD8
	jr sprites_4		;aae2
espada_cargada_lado:		; sonido 0x27 y +0x1E = 0xC7
	ld a,027h		;aae4
	call 0404ch		;aae6   ; sonido 0x27
	ld (ix+01dh),000h		;aae9
	ld (ix+01eh),0c7h		;aaed
	jr cuenta_espada_lado		;aaf1
suelta_espada_lado:		; mientras se mantiene el disparo hasta 0x10 cuadros; luego +0x1E = 0xE7
	bit 6,(ix+01eh)		;aaf3
	jr nz,cuenta_espada_lado		;aaf7
	ld hl,0e01ch		;aaf9
	ld a,(0e000h)		;aafc   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	bit 4,a		;aaff
	jr nz,L_AB0A		;ab01
	inc (hl)			;ab03
	ld a,(hl)			;ab04
	cp 010h		;ab05
	jp c,lado_frena		;ab07   ; lado_frena: sin direccion
L_AB0A:
	ld (hl),000h		;ab0a
	ld a,0e7h		;ab0c
	ld (ix+01eh),a		;ab0e
cuenta_espada_lado:		; +0x1E baja; al acabar, 0x80 o 0
	ld a,(ix+01eh)		;ab11
	dec a			;ab14
	ld b,a			;ab15
	and 00fh		;ab16
	jr z,L_AB20		;ab18
	ld (ix+01eh),b		;ab1a
	jp lado_frena		;ab1d   ; lado_frena: sin direccion
L_AB20:
	bit 5,b		;ab20
	jr nz,L_AB2C		;ab22
	ld a,080h		;ab24
	ld (ix+01eh),a		;ab26
	jp lado_frena		;ab29   ; lado_frena: sin direccion
L_AB2C:
	xor a			;ab2c
	ld (ix+01eh),a		;ab2d
	jp lado_frena		;ab30   ; lado_frena: sin direccion
sprites_4:		; 4 sprites (Y - 10, Y - 2, Y + 5, Y + 9; colores 3, 9, 5, 7) con los patrones de DE y la caja 0x20
	ld hl,(0e009h)		;ab33   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld b,(ix+001h)		;ab36   ; +0x01 Y
	ld c,(ix+002h)		;ab39   ; +0x02 X
	ld a,b			;ab3c
	add a,0f6h		;ab3d   ; Y - 10
	ld (hl),a			;ab3f   ; al sprite
	inc hl			;ab40
	ld (hl),c			;ab41   ; al sprite: la Y
	inc hl			;ab42
	ld a,(de)			;ab43   ; el primer patron
	inc de			;ab44
	ld (hl),a			;ab45   ; al sprite
	inc hl			;ab46
	ld (hl),003h		;ab47   ; color 3
	inc hl			;ab49
	ld a,b			;ab4a
	add a,0feh		;ab4b   ; Y - 2
	ld (hl),a			;ab4d   ; al sprite
	inc hl			;ab4e
	ld (hl),c			;ab4f   ; al sprite: la Y
	inc hl			;ab50
	ld a,(de)			;ab51   ; el segundo patron
	inc de			;ab52
	ld (hl),a			;ab53   ; al sprite
	inc hl			;ab54
	ld (hl),009h		;ab55   ; color 9
	inc hl			;ab57
	ld a,b			;ab58
	add a,005h		;ab59   ; Y + 5
	ld (hl),a			;ab5b   ; al sprite
	inc hl			;ab5c
	ld (hl),c			;ab5d   ; al sprite: la Y
	inc hl			;ab5e
	ld a,(de)			;ab5f   ; el tercer patron
	inc de			;ab60
	ld (hl),a			;ab61   ; al sprite
	inc hl			;ab62
	ld (hl),005h		;ab63   ; color 5
	inc hl			;ab65
	ld a,b			;ab66
	add a,009h		;ab67   ; Y + 9
	ld (hl),a			;ab69   ; al sprite
	inc hl			;ab6a
	ld (hl),c			;ab6b   ; al sprite: la Y
	inc hl			;ab6c
	ld a,(de)			;ab6d   ; el cuarto patron
	ld (hl),a			;ab6e   ; al sprite
	inc hl			;ab6f
	ld (hl),007h		;ab70   ; color 7
	inc hl			;ab72
	ld (0e009h),hl		;ab73   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld a,020h		;ab76
	jp caja_espada		;ab78   ; caja_espada: la caja de la espada
kelesis_lado_pon:		; Kelesis arriba a la izquierda (Y 0x20, X 0x38), en el aire, aceleracion 0x20
	xor a			;ab7b
	ld (ix+003h),a		;ab7c   ; +0x03 patron del sprite
	ld (ix+008h),a		;ab7f   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+001h),020h		;ab82   ; +0x01 Y
	ld (ix+002h),038h		;ab86   ; +0x02 X
	ld (ix+004h),003h		;ab8a   ; +0x04 color del sprite
	ld (ix+012h),0c0h		;ab8e   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),0abh		;ab92   ; +0x13 tabla de animacion (alta)
	ld (ix+017h),020h		;ab96   ; +0x17 aceleracion X
	ld (ix+016h),020h		;ab9a   ; +0x16 aceleracion Y
	ld (ix+011h),000h		;ab9e   ; +0x11 fin de la animacion
	ld (ix+010h),000h		;aba2   ; +0x10 paso de la animacion
	ld (ix+009h),002h		;aba6   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+01fh),001h		;abaa
	xor a			;abae
	ld (ix+00ah),a		;abaf   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;abb2   ; +0x0B velocidad Y (baja)
	ld (ix+00ch),a		;abb5   ; +0x0C velocidad X (alta)
	ld (ix+00dh),a		;abb8   ; +0x0D velocidad X (baja)
	set 7,(ix+007h)		;abbb   ; +0x07 estado (bit 7: ya preparado)
	ret			;abbf

; ----------------------------------------------------------------------
; DATOS sprites_kelesis_lado: los patrones de Kelesis en la cueva de lado
;   0xabc0..0xac1b  (91 bytes)
DATA_sprites_kelesis_lado:
	defb 000h,004h,00ch,014h	; abc0
	defb 000h,004h,00ch,018h	; abc4
	defb 000h,008h,010h,01ch	; abc8
	defb 000h,008h,010h,020h	; abcc
	defb 000h,024h,028h,02ch	; abd0
	defb 000h,030h,034h,038h	; abd4
	defb 000h,004h,040h,044h	; abd8
	defb 000h,024h,048h,04ch	; abdc
	defb 000h,050h,054h,058h	; abe0
	defb 0c1h,0c1h,0cdh,055h	; abe4
	defb 040h,0cdh,052h,040h	; abe8
	defb 021h,000h,03bh,03eh	; abec
	defb 0d0h,0cdh,04dh,000h	; abf0
	defb 0cdh,040h,040h,03eh	; abf4
	defb 022h,0cdh,046h,040h	; abf8
	defb 03eh,060h,0cdh,046h	; abfc
	defb 040h,021h,04ah,0e0h	; ac00
	defb 0ddh,021h,000h,0d0h	; ac04
	defb 07eh,0ddh,077h,002h	; ac08
	defb 023h,07eh,0ddh,077h	; ac0c
	defb 001h,0ddh,036h,000h	; ac10
	defb 001h,0cdh,03dh,040h	; ac14
	defb 0c3h,03ah,040h	; ac18

; ======================================================================
; CODIGO 0xac1b..0xad8f  (372 bytes)
; ======================================================================


espada_lado:		; (funcion 0x0C) la espada en la cueva de lado: un sprite (patron 0x3C o 0x5C, color 15) a la altura de Kelesis, con su caja
	ld a,(0d01eh)		;ac1b
	bit 7,a		;ac1e
	jr z,L_AC26		;ac20
	bit 6,a		;ac22
	jr z,L_AC2B		;ac24
L_AC26:
	res 7,(ix+007h)		;ac26   ; +0x07 estado (bit 7: ya preparado)
	ret			;ac2a
L_AC2B:
	set 7,(ix+007h)		;ac2b   ; +0x07 estado (bit 7: ya preparado)
	ld hl,(0d001h)		;ac2f   ; 0xD001 Y de Kelesis
	ld a,(0d024h)		;ac32
	or a			;ac35
	jr nz,L_AC49		;ac36
	ld a,h			;ac38
	add a,00fh		;ac39
	ld b,a			;ac3b
	ld a,l			;ac3c
	add a,0f2h		;ac3d
	ld c,03ch		;ac3f
	call sprite_espada_lado		;ac41   ; sprite_espada_lado: el sprite de la espada en A
	ld a,024h		;ac44
	jp caja_espada		;ac46   ; caja_espada: la caja de la espada
L_AC49:
	ld a,h			;ac49
	add a,00eh		;ac4a
	ld b,a			;ac4c
	ld a,l			;ac4d
	add a,0f8h		;ac4e
	ld c,05ch		;ac50
	call sprite_espada_lado		;ac52   ; sprite_espada_lado: el sprite de la espada en A
	ld a,028h		;ac55
	jp caja_espada		;ac57   ; caja_espada: la caja de la espada
sprite_espada_lado:		; el sprite de la espada en A (Y), B (X), C (patron)
	ld hl,(0e009h)		;ac5a   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld (hl),a			;ac5d   ; al sprite
	inc hl			;ac5e
	ld (hl),b			;ac5f   ; al sprite: la X
	inc hl			;ac60
	ld (hl),c			;ac61   ; al sprite: la Y
	inc hl			;ac62
	ld (hl),00fh		;ac63   ; al sprite: el color
	inc hl			;ac65
	ld (0e009h),hl		;ac66   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld (ix+002h),b		;ac69   ; +0x02 X
	add a,010h		;ac6c
	ld (ix+001h),a		;ac6e   ; +0x01 Y
	ret			;ac71
pared:		; acarreo si en la VRAM de la posicion HL hay pared (patrones 0x80-0x83) en 4 filas
	call dir_vram		;ac72   ; dir_vram: HL = la VRAM de la tabla de nombres de la posicion H
	call 04010h		;ac75   ; vdp_sin_irq: R1 = 0xC2
	ld de,00020h		;ac78
	ld b,004h		;ac7b
	ld a,(00006h)		;ac7d   ; el puerto de lectura del VDP (0x98)
	ld c,a			;ac80   ; en C
L_AC81:
	call 00050h		;ac81   ; BIOS SETRD - Enables VDP to read
	ex (sp),hl			;ac84   ; espera para el VDP
	ex (sp),hl			;ac85
	in a,(c)		;ac86   ; el patron de la VRAM
	add a,080h		;ac88   ; 0x80-0x83 son pared...
	cp 004h		;ac8a   ; ...pared?
	jr c,con_pared		;ac8c
	add hl,de			;ac8e
	djnz L_AC81		;ac8f
	ld a,(ix+001h)		;ac91   ; en la rejilla: una fila menos que mirar
	and 006h		;ac94
	jr z,sin_pared		;ac96
	call 00050h		;ac98   ; BIOS SETRD - Enables VDP to read
	in a,(c)		;ac9b   ; el patron de la VRAM
	add a,080h		;ac9d   ; 0x80-0x83 son pared...
	cp 004h		;ac9f   ; ...pared?
	jr c,con_pared		;aca1
sin_pared:		; sin pared: sin acarreo
	call 04019h		;aca3   ; vdp_con_irq: R1 = 0xE2
	or a			;aca6
	ret			;aca7
con_pared:		; pared: acarreo
	call 04019h		;aca8   ; vdp_con_irq: R1 = 0xE2
	scf			;acab   ; acarreo: si
	ret			;acac
baja_escalera:		; Kelesis entra por la entrada escondida: baja 0x18 pixeles con el sonido 0x30, tapado por 8 sprites transparentes (la entrada se lo traga)
	ld ix,0d000h		;acad   ; 0xD000 Kelesis (objeto 0)
	ld (ix+008h),001h		;acb1   ; baja medio pixel por cuadro
	ld (ix+00bh),080h		;acb5   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),000h		;acb9   ; +0x0A velocidad Y (alta)
	ld a,(ix+001h)		;acbd   ; 0xE055 = la altura de la entrada
	add a,007h		;acc0
	ld (0e055h),a		;acc2
	ld a,022h		;acc5   ; silencio y sonido 0x30
	call 04046h		;acc7   ; b1 funcion 0x02: calla
	ld a,030h		;acca
	call 0404ch		;accc   ; sonido 0x30
L_ACCF:
	call 04028h		;accf   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	ld ix,0d000h		;acd2   ; 0xD000 Kelesis (objeto 0)
	inc (ix+01ch)		;acd6
	ld a,(ix+01ch)		;acd9
	and 007h		;acdc
	call z,animacion_kelesis		;acde   ; animacion_kelesis: la animacion del lado
	xor a			;ace1   ; sin parpadeo
	ld (0e00dh),a		;ace2   ; 0xE00D cuadro par/impar del parpadeo (b7:5288)
	ld a,(0e055h)		;ace5   ; 8 sprites de color 0 en la entrada: tapan lo que ya ha bajado
	ld c,a			;ace8
	add a,010h		;ace9
	ld b,004h		;aceb
	ld de,00003h		;aced
	ld hl,(0e009h)		;acf0   ; 0xE009 lista de sprites que se llena (b7:5384)
L_ACF3:
	ld (hl),c			;acf3
	add hl,de			;acf4
	ld (hl),000h		;acf5   ; al sprite: el color
	inc hl			;acf7
	djnz L_ACF3		;acf8
	ld b,004h		;acfa
L_ACFC:
	ld (hl),a			;acfc
	add hl,de			;acfd
	ld (hl),000h		;acfe   ; al sprite: el color
	inc hl			;ad00
	djnz L_ACFC		;ad01
	ld (0e009h),hl		;ad03   ; 0xE009 lista de sprites que se llena (b7:5384)
	call 0407ch		;ad06   ; mueve: segun los bits de +8
	call 04079h		;ad09   ; sprite: un sprite del objeto
	call L_9F89		;ad0c
	call 0408eh		;ad0f   ; cambia_sprites: 0xE009-0xE00A <-> 0xE00B-0xE00C
	ld a,(0e055h)		;ad12   ; hasta bajar 0x18
	ld b,a			;ad15
	ld a,(0d001h)		;ad16   ; 0xD001 Y de Kelesis
	add a,008h		;ad19
	sub b			;ad1b
	cp 018h		;ad1c
	jp c,L_ACCF		;ad1e
	ret			;ad21
sube_fuera:		; (funcion 0x0F) Kelesis sube solo hasta salir por arriba (Y 0)
	ld ix,0d000h		;ad22   ; 0xD000 Kelesis (objeto 0)
	ld (ix+00bh),000h		;ad26   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),0ffh		;ad2a   ; +0x0A velocidad Y (alta)
	ld (ix+008h),025h		;ad2e   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
L_AD32:
	call 04028h		;ad32   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call 0407ch		;ad35   ; mueve: segun los bits de +8
	ld a,003h		;ad38
	ld (0d004h),a		;ad3a
	call L_A3CF		;ad3d
	call 0408eh		;ad40   ; cambia_sprites: 0xE009-0xE00A <-> 0xE00B-0xE00C
	ld a,(0d001h)		;ad43   ; 0xD001 Y de Kelesis
	or a			;ad46
	jr nz,L_AD32		;ad47
	ret			;ad49
anda_derecha:		; (funcion 0x10) Kelesis anda solo hacia la derecha hasta X 0xB0
	ld ix,0d000h		;ad4a   ; 0xD000 Kelesis (objeto 0)
	ld (ix+00dh),000h		;ad4e   ; +0x0D velocidad X (baja)
	ld (ix+00ch),001h		;ad52   ; +0x0C velocidad X (alta)
	ld (ix+008h),026h		;ad56   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+010h),000h		;ad5a   ; +0x10 paso de la animacion
	ld (ix+011h),008h		;ad5e   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;ad62   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;ad66   ; +0x0F cuadros por paso de animacion
L_AD6A:
	call 04028h		;ad6a   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call 0407ch		;ad6d   ; mueve: segun los bits de +8
	ld a,003h		;ad70
	ld (0d004h),a		;ad72
	ld a,(ix+010h)		;ad75   ; +0x10 paso de la animacion
	add a,a			;ad78
	ld e,a			;ad79   ; DE = A
	ld d,000h		;ad7a
	ld hl,0abc0h		;ad7c
	add hl,de			;ad7f
	ex de,hl			;ad80
	call L_A3DB		;ad81
	call 0408eh		;ad84   ; cambia_sprites: 0xE009-0xE00A <-> 0xE00B-0xE00C
	ld a,(0d002h)		;ad87   ; 0xD002 X de Kelesis
	cp 0b0h		;ad8a
	jr nz,L_AD6A		;ad8c
	ret			;ad8e

; ----------------------------------------------------------------------
; DATOS tablas_sprites_b4: los punteros a juegos de sprites de b4 funciones
;   0x11 y 0x12 (los usa b7:4A09/4A27)
;   0xad8f..0xad9f  (16 bytes)
DATA_tablas_sprites_b4:
	defb 067h,0aeh,0c0h,0d6h,0c7h,0aeh,020h,0d7h,0a7h,0adh,007h,0aeh,000h,0d6h,060h,0d6h	; ad8f  g..... .......`.

; ----------------------------------------------------------------------
; DATOS sprites_AD9F: la tabla de b4 funcion 0x12
;   0xad9f..0xada7  (8 bytes)
DATA_sprites_AD9F:
	defb 0e7h,0afh,047h,0b0h,027h,0afh,087h,0afh	; ad9f  ..G.'...

; ----------------------------------------------------------------------
; DATOS sprites_ADA7: los 12 sprites de b4 funcion 0x17 (en espejo a 0xD600) y
;   los de b4 funcion 0x12
;   0xada7..0xb0a7  (768 bytes)
DATA_sprites_ADA7:
	defb 000h,007h,02fh,03fh,03fh,07fh,07fh,06fh,027h,002h,002h,001h,000h,000h,000h,01fh	; ada7  ../??..o'.......
	defb 000h,080h,000h,0f0h,0fch,0ffh,0fch,0feh,0fch,0f8h,0f0h,080h,000h,000h,000h,000h	; adb7  ................
	defb 000h,000h,010h,010h,035h,03dh,01eh,000h,031h,020h,000h,000h,01dh,01dh,000h,000h	; adc7  ....5=..1 ......
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,0f0h,070h,0f0h,0e0h,0c0h,080h,000h,000h	; add7  .........p......
	defb 008h,008h,000h,000h,00fh,00eh,01fh,000h,01fh,000h,000h,038h,038h,078h,000h,000h	; ade7  ...........88x..
	defb 000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,070h,0f0h,060h,000h,000h,000h	; adf7  ..........p.`...
	defb 000h,007h,02fh,03fh,03fh,07fh,07fh,06fh,027h,002h,002h,001h,000h,000h,000h,01ch	; ae07  ../??..o'.......
	defb 000h,080h,000h,0f0h,0fch,0ffh,0fch,0feh,0fch,0f8h,0f0h,080h,000h,000h,000h,000h	; ae17  ................
	defb 000h,000h,010h,010h,035h,03dh,01eh,000h,001h,000h,003h,003h,007h,007h,000h,000h	; ae27  ....5=..........
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,080h,000h,000h,000h,000h	; ae37  ................
	defb 008h,008h,000h,000h,00fh,00eh,01fh,000h,01ch,000h,000h,007h,007h,00fh,000h,000h	; ae47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,000h,000h,000h	; ae57  ........@.......
	defb 001h,003h,00bh,00fh,00fh,00fh,01fh,01fh,01fh,01fh,01bh,009h,009h,000h,004h,003h	; ae67  ................
	defb 080h,0c0h,0d0h,0f0h,0f0h,0f0h,0f8h,0f8h,0f8h,0f8h,0d8h,010h,010h,000h,020h,0c0h	; ae77  .............. .
	defb 000h,000h,000h,000h,000h,004h,004h,016h,033h,030h,038h,018h,00eh,000h,000h,000h	; ae87  ........308.....
	defb 000h,000h,000h,000h,000h,020h,0a8h,0ech,0dch,00ch,000h,000h,0e0h,000h,000h,000h	; ae97  ..... ..........
	defb 000h,000h,000h,002h,000h,00ch,00bh,004h,007h,000h,00eh,000h,000h,000h,000h,000h	; aea7  ................
	defb 000h,000h,000h,040h,000h,020h,0d0h,030h,0e0h,000h,0e0h,0e0h,0e0h,000h,000h,000h	; aeb7  ...@. .0........
	defb 000h,000h,000h,007h,00fh,01fh,01fh,01fh,01fh,01fh,00fh,00fh,00fh,00bh,007h,003h	; aec7  ................
	defb 000h,000h,000h,0e0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0f0h,0f0h,0d0h,0e0h,0c0h	; aed7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,010h,030h,030h,038h,018h,007h,000h,000h,000h	; aee7  ........008.....
	defb 000h,000h,000h,000h,000h,008h,00ch,00ch,00ch,000h,000h,010h,070h,010h,000h,000h	; aef7  ............p...
	defb 000h,000h,000h,000h,000h,004h,008h,004h,007h,000h,007h,000h,000h,000h,000h,000h	; af07  ................
	defb 000h,000h,000h,000h,000h,020h,010h,030h,0e0h,000h,060h,0e0h,0e0h,0e0h,000h,000h	; af17  ..... .0..`.....
	defb 000h,00fh,05eh,07fh,07fh,0ffh,0ffh,0dfh,04fh,005h,005h,003h,000h,000h,000h,00fh	; af27  ..^.....O.......
	defb 000h,000h,000h,0e0h,0f8h,0feh,0f8h,0fch,0f8h,0f0h,0e0h,000h,000h,000h,080h,000h	; af37  ................
	defb 000h,000h,020h,020h,06ah,07ah,03ch,000h,0f0h,0f0h,0c0h,000h,01eh,01ch,000h,000h	; af47  ..  jz<.........
	defb 000h,000h,000h,000h,000h,000h,000h,040h,0e0h,060h,0e0h,0e0h,0e0h,0e0h,000h,000h	; af57  .......@.`......
	defb 010h,010h,000h,000h,00fh,00fh,00fh,000h,00fh,000h,000h,038h,038h,078h,000h,000h	; af67  ...........88x..
	defb 000h,000h,000h,000h,080h,000h,000h,010h,000h,000h,000h,070h,070h,0f0h,000h,000h	; af77  ...........pp...
	defb 000h,000h,000h,007h,01fh,07fh,01fh,03fh,01fh,00fh,007h,000h,000h,000h,003h,000h	; af87  .......?........
	defb 000h,0f0h,07ah,0feh,0feh,0ffh,0ffh,0fbh,0f2h,0a0h,0a0h,0c0h,000h,000h,000h,0f0h	; af97  ..z.............
	defb 000h,000h,000h,000h,000h,000h,000h,002h,004h,004h,000h,004h,007h,007h,000h,000h	; afa7  ................
	defb 000h,000h,004h,004h,056h,05eh,03ch,000h,03fh,07fh,003h,000h,078h,038h,000h,000h	; afb7  ....V^<.?...x8..
	defb 000h,000h,000h,000h,001h,003h,000h,00fh,003h,000h,000h,00eh,00eh,00fh,000h,000h	; afc7  ................
	defb 008h,008h,000h,000h,0f0h,0c0h,080h,000h,0f0h,000h,000h,01ch,01ch,01eh,000h,000h	; afd7  ................
	defb 001h,003h,00bh,00fh,00fh,00fh,01fh,01fh,01fh,01fh,01bh,009h,009h,000h,004h,003h	; afe7  ................
	defb 080h,0c0h,0d0h,0f0h,0f0h,0f0h,0f8h,0f8h,0f8h,0f8h,0d8h,010h,010h,000h,020h,0c0h	; aff7  .............. .
	defb 000h,000h,000h,000h,000h,004h,004h,006h,003h,008h,018h,01ch,00ch,00eh,007h,003h	; b007  ................
	defb 000h,000h,000h,000h,000h,020h,0ach,0ech,0dch,008h,000h,000h,000h,000h,080h,080h	; b017  ..... ..........
	defb 000h,000h,000h,002h,000h,00ch,013h,004h,003h,000h,000h,000h,000h,000h,000h,000h	; b027  ................
	defb 000h,000h,000h,040h,000h,020h,0d0h,030h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h	; b037  ...@. .0........
	defb 000h,000h,007h,00fh,01fh,01fh,01fh,01fh,01fh,00fh,00fh,00fh,00bh,003h,005h,003h	; b047  ................
	defb 000h,000h,0e0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0f0h,0f0h,0d0h,0c0h,0a0h,0c0h	; b057  ................
	defb 000h,000h,000h,000h,000h,000h,010h,030h,030h,030h,030h,018h,000h,000h,000h,000h	; b067  .......0000.....
	defb 000h,000h,000h,000h,000h,008h,00ch,00ch,008h,000h,000h,010h,070h,070h,010h,000h	; b077  ............pp..
	defb 000h,000h,000h,000h,004h,00ch,00ah,00ch,007h,007h,000h,000h,000h,000h,000h,000h	; b087  ................
	defb 000h,000h,000h,000h,020h,030h,050h,030h,0e0h,000h,000h,060h,0f0h,0e0h,0e0h,000h	; b097  .... 0P0...`....

; ----------------------------------------------------------------------
; DATOS sprites_B0A7: los sprites de b4 funcion 0x13 (0x440 a 0x1800, b7:518B)
;   0xb0a7..0xb2e7  (576 bytes)
DATA_sprites_B0A7:
	defb 000h,000h,000h,007h,01fh,003h,01fh,03fh,05fh,03fh,07fh,0ffh,00fh,01fh,03fh,00eh	; b0a7  .......?_?....?.
	defb 000h,000h,050h,07ch,0f8h,0feh,0ffh,0ffh,0f6h,0e6h,0ech,048h,040h,0c0h,080h,000h	; b0b7  ..P|.......H@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,00fh,00fh,00fh,007h,003h	; b0c7  ................
	defb 008h,018h,010h,0b6h,0beh,03ch,07ch,030h,080h,0c0h,0c0h,080h,060h,0f0h,0f0h,0e0h	; b0d7  .....<|0....`...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,007h,007h,007h,003h,001h,000h	; b0e7  ................
	defb 008h,018h,010h,0b6h,0beh,03ch,07ch,030h,000h,080h,0b0h,0f8h,0f8h,0f8h,0e0h,000h	; b0f7  .....<|0........
	defb 000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,018h,03ch,01fh,00fh,000h,000h	; b107  ...........<....
	defb 000h,000h,000h,0c0h,070h,030h,038h,078h,098h,000h,000h,010h,0f0h,0c0h,000h,000h	; b117  ....p08x........
	defb 000h,000h,000h,001h,004h,000h,008h,008h,008h,000h,01eh,03fh,01fh,00fh,000h,000h	; b127  ...........?....
	defb 000h,000h,000h,0c0h,0f0h,070h,048h,000h,000h,000h,000h,0f0h,0f0h,0c0h,000h,000h	; b137  .....pH.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,03dh,07dh,07eh,07eh,07ch,020h,000h,000h	; b147  ........=}~~| ..
	defb 000h,000h,000h,000h,000h,000h,000h,030h,0f8h,0fch,0ffh,0ffh,07eh,03ch,018h,000h	; b157  .......0....~<..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,01fh,00fh,00fh,01fh,01fh,00fh,000h	; b167  ................
	defb 000h,000h,000h,000h,000h,000h,000h,020h,0d0h,0d0h,0a0h,040h,080h,080h,000h,000h	; b177  ....... ...@....
	defb 000h,000h,000h,00ch,000h,000h,000h,000h,03fh,07fh,07fh,07eh,07ch,020h,000h,000h	; b187  ........?..~| ..
	defb 000h,000h,000h,000h,010h,000h,000h,030h,0b8h,0bch,0bfh,07fh,07eh,03ch,018h,000h	; b197  .......0....~<..
	defb 000h,000h,000h,00ch,000h,000h,000h,000h,01dh,01bh,00fh,00fh,017h,01bh,00ch,000h	; b1a7  ................
	defb 000h,000h,000h,000h,010h,000h,000h,020h,0f0h,0f0h,0e0h,0c0h,080h,080h,000h,000h	; b1b7  ....... ........
	defb 000h,000h,00ah,03eh,01fh,07fh,0ffh,0ffh,06fh,067h,017h,012h,002h,003h,001h,000h	; b1c7  ...>....og......
	defb 000h,000h,000h,0e0h,0f8h,0c0h,0f8h,0fch,0fah,0fch,0feh,0ffh,0f8h,0fch,0feh,070h	; b1d7  ...............p
	defb 010h,018h,028h,06dh,07dh,03ch,03eh,00ch,001h,003h,003h,001h,006h,00fh,00fh,007h	; b1e7  ..(m}<>.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0e0h,0e0h,0f0h,0f0h,0f0h,0e0h,0c0h	; b1f7  ................
	defb 010h,018h,028h,06dh,07dh,03ch,03eh,00ch,000h,001h,00dh,01fh,01fh,01fh,007h,000h	; b207  ..(m}<>.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0e0h,0e0h,0e0h,0e0h,0c0h,080h,000h	; b217  ................
	defb 000h,000h,000h,003h,00eh,00ch,01ch,01eh,019h,000h,000h,008h,00fh,003h,000h,000h	; b227  ................
	defb 000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,018h,03ch,018h,080h,000h,000h	; b237  ...........<....
	defb 000h,000h,000h,003h,00fh,00eh,012h,000h,000h,000h,000h,00eh,00fh,003h,000h,000h	; b247  ................
	defb 000h,000h,000h,080h,020h,000h,010h,010h,010h,000h,078h,03ch,018h,080h,000h,000h	; b257  .... .....x<....
	defb 000h,000h,000h,000h,000h,000h,00ch,01fh,03fh,0ffh,0ffh,07eh,03ch,018h,000h,000h	; b267  ........?..~<...
	defb 000h,000h,000h,000h,000h,0e0h,070h,0bch,0beh,07eh,07eh,03eh,004h,000h,000h,000h	; b277  ......p..~~>....
	defb 000h,000h,000h,000h,000h,000h,004h,00bh,00bh,005h,002h,001h,001h,000h,000h,000h	; b287  ................
	defb 000h,000h,000h,000h,000h,0e0h,070h,0f8h,0f8h,0f0h,0f0h,0f8h,0f8h,0f0h,000h,000h	; b297  ......p.........
	defb 000h,000h,000h,008h,001h,000h,00ch,01dh,03dh,0fdh,0feh,07eh,03ch,018h,000h,000h	; b2a7  ........=..~<...
	defb 000h,000h,030h,000h,0c0h,0e0h,070h,0fch,0feh,0feh,0feh,03eh,004h,000h,000h,000h	; b2b7  ..0...p....>....
	defb 000h,000h,000h,008h,001h,000h,004h,00fh,00fh,007h,003h,001h,001h,000h,000h,000h	; b2c7  ................
	defb 000h,000h,030h,000h,0c0h,0e0h,070h,0b8h,0d8h,0f0h,0f0h,0e8h,0d8h,030h,000h,000h	; b2d7  ..0...p......0..

; ----------------------------------------------------------------------
; DATOS sprites_B2E7: los sprites de b4 funcion 0x15 (b7:478C)
;   0xb2e7..0xb4e7  (512 bytes)
DATA_sprites_B2E7:
	defb 003h,007h,01fh,03fh,03fh,07fh,07fh,07fh,07fh,03fh,03fh,01fh,01fh,016h,004h,004h	; b2e7  ...??....??.....
	defb 040h,0f0h,0f8h,0fch,0fch,0feh,0feh,0feh,0feh,0fch,0fch,0f8h,0f0h,0b0h,0a0h,020h	; b2f7  @..............
	defb 000h,000h,000h,000h,000h,000h,000h,060h,0e0h,0f0h,0f0h,0f0h,060h,000h,000h,000h	; b307  .......`....`...
	defb 000h,000h,000h,000h,000h,000h,002h,007h,007h,00fh,00eh,000h,000h,000h,000h,000h	; b317  ................
	defb 000h,000h,000h,000h,000h,000h,040h,0e0h,0e0h,0f0h,070h,000h,000h,000h,000h,000h	; b327  ......@...p.....
	defb 000h,000h,000h,000h,000h,000h,000h,006h,007h,00fh,00fh,00fh,006h,000h,000h,000h	; b337  ................
	defb 000h,029h,03bh,01bh,01fh,00fh,00fh,007h,008h,01fh,01fh,007h,000h,000h,000h,000h	; b347  .)..............
	defb 008h,04ch,05ch,0d8h,0f8h,0f0h,0f0h,0e0h,018h,0fch,0f8h,0e0h,000h,000h,000h,000h	; b357  .L\.............
	defb 000h,008h,017h,060h,0c0h,088h,01eh,01eh,00eh,000h,000h,000h,000h,000h,000h,000h	; b367  ...`............
	defb 000h,010h,0e0h,000h,000h,010h,0f0h,0f0h,078h,0f8h,0f8h,0f8h,070h,000h,000h,000h	; b377  ........x...p...
	defb 000h,008h,017h,060h,0c0h,088h,00eh,00eh,00dh,00dh,005h,000h,000h,000h,000h,000h	; b387  ...`............
	defb 000h,010h,0e0h,000h,000h,010h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,000h,000h,000h,000h	; b397  ................
	defb 000h,018h,037h,060h,0c0h,088h,00fh,00fh,01eh,01fh,01fh,01fh,00eh,000h,000h,000h	; b3a7  ..7`............
	defb 000h,010h,0e0h,000h,000h,010h,078h,078h,070h,000h,000h,000h,000h,000h,000h,000h	; b3b7  ......xxp.......
	defb 000h,018h,037h,060h,0c0h,088h,00fh,00fh,00fh,00fh,00fh,007h,000h,000h,000h,000h	; b3c7  ..7`............
	defb 000h,010h,0e0h,000h,000h,010h,070h,070h,0b0h,0b0h,0a0h,000h,000h,000h,000h,000h	; b3d7  ......pp........
	defb 000h,004h,016h,01fh,01fh,03fh,03fh,07fh,07fh,07fh,07fh,03eh,016h,016h,006h,003h	; b3e7  .....??....>....
	defb 080h,0a0h,0b0h,0f0h,0f8h,0fch,0fch,0feh,0feh,0feh,06eh,03ch,048h,048h,000h,000h	; b3f7  ..........n<HH..
	defb 000h,000h,000h,001h,009h,009h,009h,004h,063h,0f0h,0f0h,0f0h,0f0h,060h,000h,000h	; b407  ........c....`..
	defb 000h,000h,090h,0c0h,0b0h,0b0h,0f0h,0e2h,0c7h,00fh,00fh,006h,000h,000h,000h,000h	; b417  ................
	defb 000h,000h,000h,001h,009h,009h,009h,044h,0e3h,0f0h,0f0h,060h,000h,000h,000h,000h	; b427  .......D...`....
	defb 000h,000h,090h,0c0h,0b0h,0b0h,0f0h,0e0h,0c6h,00fh,00fh,00fh,00fh,006h,000h,000h	; b437  ................
	defb 000h,000h,030h,038h,01ch,00fh,00fh,00fh,007h,018h,03fh,01fh,007h,000h,000h,000h	; b447  ..08......?.....
	defb 000h,000h,00ch,01ch,038h,0f0h,0f0h,0f0h,0e0h,010h,0f8h,0f8h,0e0h,000h,000h,000h	; b457  ....8...........
	defb 000h,000h,008h,007h,000h,000h,008h,01eh,01eh,00eh,000h,000h,000h,000h,000h,000h	; b467  ................
	defb 000h,000h,010h,0e8h,006h,003h,011h,0f0h,0f0h,078h,0f8h,0f8h,0f8h,070h,000h,000h	; b477  .........x...p..
	defb 000h,000h,008h,007h,000h,000h,008h,00eh,00eh,00dh,00dh,005h,000h,000h,000h,000h	; b487  ................
	defb 000h,000h,010h,0e0h,000h,000h,010h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,000h,000h,000h	; b497  ................
	defb 000h,000h,008h,007h,000h,000h,008h,00fh,00fh,01eh,01fh,01fh,01fh,00eh,000h,000h	; b4a7  ................
	defb 000h,000h,018h,0ech,006h,003h,011h,078h,078h,070h,000h,000h,000h,000h,000h,000h	; b4b7  .......xxp......
	defb 000h,000h,008h,007h,000h,000h,008h,00fh,00fh,00fh,00fh,00fh,007h,000h,000h,000h	; b4c7  ................
	defb 000h,000h,018h,0ech,006h,003h,011h,070h,070h,0b0h,0b0h,0a0h,000h,000h,000h,000h	; b4d7  .......pp.......

; ----------------------------------------------------------------------
; DATOS sprites_B4E7: los sprites de b4 funcion 0x16 (b7:479A)
;   0xb4e7..0xb5c7  (224 bytes)
DATA_sprites_B4E7:
	defb 000h,000h,000h,000h,000h,000h,000h,060h,0e0h,0f0h,0f0h,0f0h,060h,000h,000h,000h	; b4e7  .......`....`...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f7  ................
	defb 000h,029h,03bh,01bh,01fh,00fh,00fh,00fh,007h,018h,01fh,00fh,007h,000h,000h,000h	; b507  .)..............
	defb 008h,04ch,05ch,0d8h,0f8h,0f0h,0f0h,0e0h,018h,0fch,0f8h,0e0h,000h,000h,000h,000h	; b517  .L\.............
	defb 000h,000h,018h,067h,0c0h,080h,008h,00eh,00eh,001h,001h,001h,000h,000h,000h,000h	; b527  ...g............
	defb 000h,010h,0e0h,000h,000h,010h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,000h,000h,000h	; b537  ................
	defb 000h,000h,000h,000h,000h,000h,000h,060h,0e0h,0f0h,0f0h,0f0h,0f0h,060h,000h,000h	; b547  .......`.....`..
	defb 000h,000h,000h,006h,006h,002h,002h,004h,000h,000h,000h,000h,000h,000h,000h,000h	; b557  ................
	defb 000h,029h,03bh,01bh,01fh,00fh,00fh,00fh,007h,018h,01fh,01fh,00fh,000h,000h,000h	; b567  .)..............
	defb 008h,04ch,05ch,0d8h,0f8h,0f0h,0f0h,0c0h,038h,0fch,0f8h,0e0h,000h,000h,000h,000h	; b577  .L\.....8.......
	defb 000h,000h,008h,007h,0c0h,080h,010h,01eh,00eh,000h,001h,001h,001h,000h,000h,000h	; b587  ................
	defb 000h,030h,0c0h,000h,000h,010h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,000h,000h	; b597  .0..............
	defb 000h,000h,000h,000h,00ch,00eh,00eh,00eh,007h,007h,003h,003h,001h,001h,000h,000h	; b5a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,080h,080h,080h	; b5b7  ................

; ----------------------------------------------------------------------
; DATOS sprites_B5C7: los sprites de b4 funcion 0x14 (b7:495E)
;   0xb5c7..0xb7a7  (480 bytes)
DATA_sprites_B5C7:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,000h,000h,000h,000h	; b5c7  ................
	defb 008h,018h,010h,0b6h,0beh,03ch,07ch,030h,0e0h,0f0h,0f0h,0f8h,0f8h,07ch,038h,000h	; b5d7  .....<|0.....|8.
	defb 000h,000h,000h,001h,003h,006h,00eh,00eh,00eh,001h,01eh,03fh,01fh,00fh,000h,000h	; b5e7  ...........?....
	defb 000h,000h,000h,0c0h,010h,000h,008h,000h,000h,080h,000h,0f0h,0f0h,0c0h,000h,000h	; b5f7  ................
	defb 000h,000h,000h,00eh,001h,000h,000h,000h,003h,003h,007h,007h,00fh,00fh,000h,000h	; b607  ................
	defb 000h,000h,000h,000h,0c0h,000h,000h,020h,0d0h,0d0h,0b0h,0a0h,0c0h,0c0h,000h,000h	; b617  ....... ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,00bh,00bh,013h,010h,000h,000h,000h	; b627  ................
	defb 008h,018h,010h,0b6h,0beh,03ch,07ch,030h,0cch,0feh,0feh,0fch,0f0h,000h,000h,000h	; b637  .....<|0........
	defb 000h,000h,000h,001h,002h,004h,004h,00ch,00fh,001h,01eh,03fh,01fh,00fh,000h,000h	; b647  ...........?....
	defb 000h,000h,000h,0c0h,030h,000h,000h,000h,000h,0f0h,000h,0f0h,0f0h,0c0h,000h,000h	; b657  ....0...........
	defb 000h,000h,000h,00eh,001h,000h,000h,000h,03eh,0ffh,0feh,0f8h,070h,000h,000h,000h	; b667  ........>...p...
	defb 000h,000h,000h,000h,0f0h,000h,000h,030h,0f0h,078h,078h,0fch,0fch,078h,000h,000h	; b677  .......0.xx..x..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00eh,01ch,030h,0e0h,040h	; b687  .............0.@
	defb 000h,000h,000h,000h,000h,000h,070h,0f0h,0f0h,0c0h,080h,000h,000h,000h,000h,000h	; b697  ......p.........
	defb 001h,000h,000h,008h,010h,030h,010h,008h,000h,000h,000h,000h,000h,000h,000h,000h	; b6a7  .....0..........
	defb 0c0h,070h,030h,030h,070h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6b7  .p00p...........
	defb 000h,000h,000h,000h,01ch,01dh,00dh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6c7  ................
	defb 008h,018h,008h,008h,010h,0f8h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6d7  ................
	defb 001h,003h,006h,00eh,006h,038h,01fh,00fh,003h,000h,000h,000h,000h,000h,000h,000h	; b6e7  .....8..........
	defb 0c0h,000h,000h,000h,000h,000h,000h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h	; b6f7  ................
	defb 018h,007h,000h,000h,01ch,01dh,00dh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b707  ................
	defb 000h,000h,080h,000h,070h,0f8h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b717  ....p...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,003h,000h,000h,000h,000h	; b727  ................
	defb 008h,018h,010h,0b6h,0beh,03ch,07ch,030h,0cch,0feh,0feh,0fch,0f0h,000h,000h,000h	; b737  .....<|0........
	defb 001h,002h,004h,00ch,004h,038h,01fh,00fh,003h,000h,000h,000h,000h,000h,000h,000h	; b747  .....8..........
	defb 0c0h,030h,000h,000h,000h,000h,0c0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h	; b757  .0..............
	defb 018h,007h,000h,030h,03ch,03dh,019h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b767  ...0<=..........
	defb 000h,008h,038h,038h,070h,0f8h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b777  ..88p...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,07fh	; b787  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,0ffh,0feh	; b797  ................

; ======================================================================
; CODIGO 0xb7a7..0xb7cd  (38 bytes)
; ======================================================================


borra_ram:		; (funcion 0x1B) TODA la RAM del juego (0xD000-0xEFFF) a cero; las listas de sprites en 0xE500/0xE600 y las pantallas en 0xE700/0xEA00
	ld hl,0d000h		;b7a7   ; 0xD000 Kelesis (objeto 0)
	ld de,0d001h		;b7aa   ; 0xD001 Y de Kelesis
	ld bc,01fffh		;b7ad
	ld (hl),000h		;b7b0
	ldir		;b7b2
	ld hl,0e500h		;b7b4
	ld (0e009h),hl		;b7b7   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld hl,0e600h		;b7ba
	ld (0e00bh),hl		;b7bd   ; 0xE00B bytes de sprites a volcar (b7:527E)
	ld hl,0e700h		;b7c0
	ld (0e00eh),hl		;b7c3   ; 0xE00E pantalla de ahora en RAM (b7:4C8B)
	ld hl,0ea00h		;b7c6
	ld (0e010h),hl		;b7c9   ; 0xE010 pantalla nueva en RAM (b7:4BA9)
	ret			;b7cc

; ----------------------------------------------------------------------
; DATOS pacgl: las letras "PACGL": nadie las lee (barrido de la ROM).
;   SUPOSICION: una firma; PAC FUJISHIMA firma el titulo
;   0xb7cd..0xb7d2  (5 bytes)
DATA_pacgl:
	defb 050h,041h,043h,047h,04ch	; b7cd

; ======================================================================
; CODIGO 0xb7d2..0xb867  (149 bytes)
; ======================================================================


empieza:		; (funcion 0x1A) la partida: la pantalla de salida es la 0x8E (fila 11, columna 10: la de la PRUEBA DE SONIDO); a cero lo de la pantalla; si es nueva (0xE03C = 0) sin objetos, sin dinero, con 0x20 de vida maxima
	call 040b2h		;b7d2   ; 0x40B2: la tabla de las 144 pantallas
	ld hl,00b0ah		;b7d5   ; la pantalla de salida: columna 10, fila 11 (0x8E)
	ld (0e017h),hl		;b7d8   ; 0xE017 columna de la pantalla en el mundo (b7:4CBC)
	call 040b5h		;b7db   ; 0x40B5: abre la pantalla
	ld hl,(0e010h)		;b7de   ; las dos pantallas de RAM cambiadas
	ld de,(0e00eh)		;b7e1   ; 0xE00E pantalla de ahora en RAM (b7:4C8B)
	ld (0e010h),de		;b7e5   ; 0xE010 pantalla nueva en RAM (b7:4BA9)
	ld (0e00eh),hl		;b7e9   ; 0xE00E pantalla de ahora en RAM (b7:4C8B)
	xor a			;b7ec   ; a cero: muerto, entrada, vencidos, espadazos, rotas, cuentas...
	ld (0e06ch),a		;b7ed   ; 0xE06C Kelesis ha muerto (b7:41D2)
	ld (0e048h),a		;b7f0
	ld (0e049h),a		;b7f3   ; 0xE049 enemigos vencidos (b7:5C25)
	ld (0e04dh),a		;b7f6
	ld (0e09dh),a		;b7f9
	ld (0e09eh),a		;b7fc
	ld (0e09fh),a		;b7ff
	ld (0e04ch),a		;b802
	ld (0e054h),a		;b805
	ld (0e044h),a		;b808
	ld (0e045h),a		;b80b
	ld (0e079h),a		;b80e   ; 0xE079 opcion del menu 2 (b7:45A0)
	ld (0e0a2h),a		;b811
	inc a			;b814   ; 0xE078 = 1 (el menu en CONTINUE)
	ld (0e078h),a		;b815   ; 0xE078 opcion del menu 1 (b7:451F)
	ld hl,0e094h		;b818   ; 0xE094-0xE099 a cero
	ld de,0e095h		;b81b
	ld bc,00005h		;b81e
	xor a			;b821
	ld (hl),a			;b822
	ldir		;b823
	ld l,a			;b825
	ld h,a			;b826
	ld (0e044h),hl		;b827
	ld a,(0e03ch)		;b82a   ; 0xE03C: continua (no se borra nada mas)
	or a			;b82d
	jr nz,vida_llena		;b82e
	xor a			;b830   ; nueva: sin objetos, ni jefes, ni cristales...
	ld (0e01dh),a		;b831   ; 0xE01D objetos (bits; b7:4E90)
	ld (0e01fh),a		;b834   ; 0xE01F escudo (b7:5868)
	ld (0e020h),a		;b837   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	ld (0e021h),a		;b83a   ; 0xE021 objeto 0xE021 (b7:4E85)
	ld (0e01eh),a		;b83d   ; 0xE01E jefes vencidos (b7:593D)
	ld (0e05fh),a		;b840   ; 0xE05F cristales (b7:5075)
	ld (0e047h),a		;b843   ; 0xE047 enemigos en pantalla (b7:4A46)
	ld (0e046h),a		;b846
	ld (0e015h),a		;b849
	ld (0e0a4h),a		;b84c   ; 0xE0A4 objetos 0x0C que se tienen (b7:4EB4)
	ld hl,00000h		;b84f   ; ...ni dinero, ni bolsas, ni aumentos de vida
	ld (0e050h),hl		;b852   ; 0xE050 dinero (b7:503E)
	ld (0e063h),hl		;b855   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ld (0e061h),hl		;b858   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ld a,020h		;b85b   ; 0x20 de vida maxima
	ld (0e022h),a		;b85d   ; 0xE022 vida maxima (b7:4F5B)
vida_llena:		; la vida = la maxima
	ld a,(0e022h)		;b860   ; 0xE022 vida maxima (b7:4F5B)
	ld (0e03dh),a		;b863   ; 0xE03D vida (b7:4F65)
	ret			;b866

; ----------------------------------------------------------------------
; DATOS relleno: 0xFF hasta el final del banco (1945 bytes)
;   0xb867..0xc000  (1945 bytes)
DATA_relleno:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b867  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b877  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b887  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b897  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8a7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8b7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8c7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8d7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8e7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8f7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b907  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b917  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b927  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b937  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b947  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b957  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b967  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b977  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b987  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b997  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9a7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9b7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9c7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9d7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9e7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9f7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba07  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba17  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba27  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba67  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bac7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bad7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bae7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baf7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb07  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb17  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb27  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb67  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bba7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbc7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbd7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc07  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc17  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc27  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc67  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bca7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcb7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcc7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcd7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bce7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcf7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd07  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd17  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd27  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd67  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bda7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdc7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdd7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bde7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdf7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be07  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be17  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be27  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be67  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beb7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bec7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bed7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bee7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bef7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf07  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf17  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf27  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf67  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff7  .........
