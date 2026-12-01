; ==========================================================================
; GOLVELLIUS - Compile (1987) - MSX1 - MegaROM de 128 KB (ASCII 16 KB) - banco 5
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS funciones: las 22 funciones del banco 5 (A = 0xA0 + n)
;   0x8000..0x802c  (44 bytes)

; ----------------------------------------------------------------------
; ===== el banco 5: las cuevas (mapas de b5:881F) y los 8 jefes (funciones 12-19) =====
; ----------------------------------------------------------------------
DATA_funciones:
	defw 0802ch,085cch,086cdh,08606h,0811bh,0824dh,081a5h,086ffh	; 8000
	defw 08748h,0878dh,0809bh,0820dh,0b7d7h,0b898h,0b946h,0ba59h	; 8010
	defw 0bacah,0bbb5h,0bc5fh,0bd76h,0b62fh,0bee1h	; 8020

; ======================================================================
; CODIGO 0x802c..0x8266  (570 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== las cuevas: el mapa son filas de una palabra (12 casillas en los 12 bits altos, el enemigo en los 4 bajos) =====
; ----------------------------------------------------------------------
cueva_vertical:		; (funcion 0) la cueva vista desde arriba que avanza hacia arriba: el mapa de la cueva 0xE05A (b5:881F) y su largo (b5:8835), 13 filas pintadas, la musica (0x1A; 0x0A en la 9), Kelesis tipo 0x1C y la espada 0x1D; al bucle de la cueva (b7:41DB)
	xor a			;802c   ; fila 0 (0xE05B) y la cuenta de 0xE042
	ld h,a			;802d
	ld l,a			;802e
	ld (0e05bh),hl		;802f
	ld (0e042h),a		;8032
	ld a,(0e05ah)		;8035   ; el mapa de la cueva (b5:881F) a 0xE05D
	add a,a			;8038
	ld e,a			;8039   ; DE = A
	ld d,000h		;803a
	ld hl,0881fh		;803c
	add hl,de			;803f
	ld a,(hl)			;8040   ; HL = la palabra de (HL)
	inc hl			;8041
	ld h,(hl)			;8042
	ld l,a			;8043
	ld (0e05dh),hl		;8044
	ld hl,08835h		;8047   ; cuantas filas tiene (b5:8835) a 0xE068
	add hl,de			;804a
	ld a,(hl)			;804b   ; HL = la palabra de (HL)
	inc hl			;804c
	ld h,(hl)			;804d
	ld l,a			;804e
	ld (0e068h),hl		;804f
	ld hl,0d900h		;8052   ; las casillas en 0xD900 (24 columnas)
	ld (0e058h),hl		;8055
	call 04055h		;8058   ; pantalla apagada, sin objetos ni sprites, la zona a espacios y los graficos de la cueva
	call 04040h		;805b   ; borra_objetos: los 32 objetos de 0xD000 a cero
	xor a			;805e
	ld (0e00bh),a		;805f   ; 0xE00B bytes de sprites a volcar (b7:527E)
	ld a,0d0h		;8062
	ld hl,03b00h		;8064
	call 0004dh		;8067   ; BIOS WRTVRM - Writes data in VRAM
	call 04052h		;806a   ; limpia_24x24: pone a 0x20 las 24 primeras columnas de las 24 filas de la tabla de no
	call 0404fh		;806d   ; graficos_a: los patrones de sprite y del fondo del grupo 0xE05A y los sprites de b
	ld b,00dh		;8070   ; 13 filas: la de arriba de cada vez
L_8072:
	push bc			;8072
	call fila_cueva		;8073   ; fila_cueva
	call sube_fila		;8076   ; sube_fila
	pop bc			;8079
	djnz L_8072		;807a
	ld a,(0e05ah)		;807c   ; la musica de la cueva: 0x0A en la 9, 0x1A en las demas
	cp 009h		;807f
	jr nz,L_8087		;8081
	ld a,00ah		;8083
	jr L_8089		;8085
L_8087:
	ld a,01ah		;8087
L_8089:
	call 0404ch		;8089   ; sonido 0x1A
	ld a,01ch		;808c   ; Kelesis y la espada de las cuevas (tipos 0x1C, 0x1D)
	ld (0d000h),a		;808e   ; 0xD000 Kelesis (objeto 0)
	inc a			;8091
	ld (0d030h),a		;8092   ; 0xD030 la espada (objeto 1)
	call pinta_cueva_v		;8095   ; las 24 filas a la pantalla
	jp 04058h		;8098   ; bucle_cueva: como el de la zona, contando en 0xE042 y con 0xE05B
cueva_lado:		; (funcion 0x0A) la cueva de lado que avanza a la derecha: lo mismo con columnas (b5:8748); musica 0x11 (0x07 en la 10, 0x01 sin jefe, 0x1C con el jefe 7), Kelesis tipo 0x28 y espada 0x29; al bucle del jefe (b7:422C)
	xor a			;809b
	ld h,a			;809c
	ld l,a			;809d
	ld (0e05bh),hl		;809e
	ld (0e042h),a		;80a1
	ld a,(0e05ah)		;80a4   ; 0xE05A grupo de graficos (b7:499F)
	add a,a			;80a7
	ld e,a			;80a8   ; DE = A
	ld d,000h		;80a9
	ld hl,0881fh		;80ab
	add hl,de			;80ae
	ld a,(hl)			;80af   ; HL = la palabra de (HL)
	inc hl			;80b0
	ld h,(hl)			;80b1
	ld l,a			;80b2
	ld (0e05dh),hl		;80b3
	ld hl,08835h		;80b6
	add hl,de			;80b9
	ld a,(hl)			;80ba   ; HL = la palabra de (HL)
	inc hl			;80bb
	ld h,(hl)			;80bc
	ld l,a			;80bd
	ld (0e068h),hl		;80be
	xor a			;80c1   ; la columna 0 del desplazamiento (0xE058)
	ld (0e058h),a		;80c2
	call 04055h		;80c5   ; pantalla_off: R1 = 0x80
	call 04040h		;80c8   ; borra_objetos: los 32 objetos de 0xD000 a cero
	xor a			;80cb
	ld (0e00bh),a		;80cc   ; 0xE00B bytes de sprites a volcar (b7:527E)
	ld a,0d0h		;80cf
	ld hl,03b00h		;80d1
	call 0004dh		;80d4   ; BIOS WRTVRM - Writes data in VRAM
	call 04052h		;80d7   ; limpia_24x24: pone a 0x20 las 24 primeras columnas de las 24 filas de la tabla de no
	call 04070h		;80da   ; graficos_b: como graficos_a con otro juego
	ld b,00dh		;80dd   ; 13 columnas
L_80DF:
	push bc			;80df
	call columna_cueva		;80e0   ; columna_cueva
	call avanza_columna		;80e3   ; avanza_columna
	pop bc			;80e6
	djnz L_80DF		;80e7
	ld a,(0e06bh)		;80e9   ; la musica: sin jefe (8) 0x01, con el jefe 7 (GOLVELLIUS) 0x1C, la cueva 10 0x07, las demas 0x11
	cp 008h		;80ec
	jr z,L_8103		;80ee
	cp 007h		;80f0
	jr z,L_8107		;80f2
	ld a,(0e05ah)		;80f4   ; 0xE05A grupo de graficos (b7:499F)
	cp 00ah		;80f7
	jr nz,L_80FF		;80f9
	ld a,007h		;80fb
	jr L_8109		;80fd
L_80FF:
	ld a,011h		;80ff
	jr L_8109		;8101
L_8103:
	ld a,001h		;8103
	jr L_8109		;8105
L_8107:
	ld a,01ch		;8107
L_8109:
	call 0404ch		;8109   ; sonido 0x1C
	ld a,028h		;810c
	ld (0d000h),a		;810e   ; 0xD000 Kelesis (objeto 0)
	inc a			;8111
	ld (0d030h),a		;8112   ; 0xD030 la espada (objeto 1)
	call pinta_cueva_l		;8115   ; pinta_cueva_l
	jp 04073h		;8118   ; bucle_jefe: el bucle con 0xE05B y la cuenta de 0xE042 por la velocidad de 0xD00C-0
bloque_mueve:		; (funcion 4) un bloque grande de casillas (el objeto IX, forma +3 en b5:8266) que se mueve: borra la fila o columna que deja (con el suelo de mosaico) y repinta el bloque
	ld a,(ix+001h)		;811b   ; la fila nueva (Y / 8) es la de antes (+0x1D)?
	rrca			;811e
	rrca			;811f
	rrca			;8120
	and 01fh		;8121
	cp (ix+01dh)		;8123   ; la misma fila: nada
	jr z,L_8160		;8126
	ld b,(ix+01dh)		;8128   ; la fila de arriba o la de abajo (+ alto - 1) segun hacia donde va
	ld c,(ix+01eh)		;812b
	jr nc,L_8136		;812e
	ld a,b			;8130
	add a,(ix+01bh)		;8131
	dec a			;8134
	ld b,a			;8135
L_8136:
	call 04061h		;8136   ; la fila que queda al descubierto...
	call 04010h		;8139   ; vdp_sin_irq: R1 = 0xC2
	call 00053h		;813c   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;813f   ; el puerto de escritura del VDP (0x98)
	ld c,a			;8142   ; en C
	ld b,(ix+01ch)		;8143   ; ...con el suelo: 0x20 + (fila & 3) * 4 + (columna & 3) ^ 2
	ld a,l			;8146
	rrca			;8147
	rrca			;8148
	rrca			;8149
	and 00ch		;814a
	add a,020h		;814c
	ld e,a			;814e
	ld a,l			;814f
	and 003h		;8150
	xor 002h		;8152
	or e			;8154
L_8155:
	out (c),a		;8155
	inc a			;8157
	and 003h		;8158
	or e			;815a
	djnz L_8155		;815b
	call 04019h		;815d   ; vdp_con_irq: R1 = 0xE2
L_8160:
	ld a,(ix+002h)		;8160   ; la columna nueva (X / 8) es la de antes (+0x1E)?
	rrca			;8163
	rrca			;8164
	rrca			;8165
	and 01fh		;8166
	cp (ix+01eh)		;8168   ; la misma columna: nada
	jr z,bloque_pinta		;816b
	ld b,(ix+01dh)		;816d   ; la columna de la izquierda o la de la derecha
	ld c,(ix+01eh)		;8170
	jr nc,L_817B		;8173
	ld a,c			;8175
	add a,(ix+01ch)		;8176
	dec a			;8179
	ld c,a			;817a
L_817B:
	call 04061h		;817b   ; la columna que queda al descubierto, con el suelo
	call 04010h		;817e   ; vdp_sin_irq: R1 = 0xC2
	ld b,(ix+01bh)		;8181   ; B = el alto
	ld a,l			;8184   ; el suelo de mosaico de esa casilla
	and 003h		;8185
	xor 002h		;8187
	ld e,a			;8189
	ld a,l			;818a
	rrca			;818b
	rrca			;818c
	rrca			;818d
	and 00ch		;818e
	or e			;8190
	add a,020h		;8191
	ld de,00020h		;8193
L_8196:
	ld c,a			;8196   ; una casilla de la columna...
	call 0004dh		;8197   ; BIOS WRTVRM - Writes data in VRAM
	add hl,de			;819a   ; ...y la de debajo
	ld a,004h		;819b
	add a,c			;819d
	and 02fh		;819e
	djnz L_8196		;81a0
	call 04019h		;81a2   ; vdp_con_irq: R1 = 0xE2
bloque_pinta:		; (funcion 6) el bloque en su sitio: fila +0x1D = Y / 8, columna +0x1E = X / 8, sus casillas (b5:8266: alto, ancho y los patrones; 0x20 = el suelo de mosaico)
	ld b,(ix+001h)		;81a5   ; +0x01 Y
	ld c,(ix+002h)		;81a8   ; +0x02 X
	srl b		;81ab
	srl b		;81ad
	srl b		;81af
	ld (ix+01dh),b		;81b1
	srl c		;81b4
	srl c		;81b6
	srl c		;81b8
	ld (ix+01eh),c		;81ba
	call 04061h		;81bd   ; dir_nombre: HL = 0x3800 + B*0x20 + C
	push hl			;81c0
	ld a,(ix+003h)		;81c1   ; la forma (+3) en la tabla b5:8266
	add a,a			;81c4
	ld e,a			;81c5   ; DE = A
	ld d,000h		;81c6
	ld hl,08266h		;81c8
	add hl,de			;81cb
	ld a,(hl)			;81cc   ; HL = la palabra de (HL)
	inc hl			;81cd
	ld h,(hl)			;81ce
	ld l,a			;81cf
	ld a,(00007h)		;81d0   ; el puerto de escritura del VDP (0x98)
	ld c,a			;81d3   ; en C
	ld d,(hl)			;81d4   ; D = alto, E = ancho
	inc hl			;81d5
	ld e,(hl)			;81d6
	inc hl			;81d7
	push de			;81d8
	exx			;81d9
	call 04010h		;81da   ; vdp_sin_irq: R1 = 0xC2
	pop bc			;81dd
	pop hl			;81de
L_81DF:
	call 00053h		;81df   ; BIOS SETWRT - Enables VDP to write
	ld a,c			;81e2
	push hl			;81e3
	exx			;81e4
	pop de			;81e5
	inc e			;81e6
	inc e			;81e7
	ld b,a			;81e8
L_81E9:
	ld a,(hl)			;81e9   ; los patrones de la fila; 0x20 se cambia por el suelo
	cp 020h		;81ea
	call z,suelo_mosaico		;81ec   ; suelo_mosaico: A = el patron del suelo de la casilla E
	out (c),a		;81ef
	inc hl			;81f1
	inc e			;81f2
	djnz L_81E9		;81f3
	exx			;81f5
	ld de,00020h		;81f6
	add hl,de			;81f9
	djnz L_81DF		;81fa
	jp 04019h		;81fc   ; vdp_con_irq: R1 = 0xE2
suelo_mosaico:		; A = el patron del suelo de la casilla E: 0x20 + (fila & 3) * 4 + (columna & 3)
	ld a,e			;81ff   ; la columna & 3
	and 003h		;8200
	ld d,a			;8202
	ld a,e			;8203   ; la fila & 3, * 4
	rrca			;8204
	rrca			;8205
	rrca			;8206
	and 00ch		;8207
	or d			;8209
	add a,020h		;820a   ; + 0x20
	ret			;820c
bloque_borra:		; (funcion 0x0B) el sitio del bloque (alto +0x1B, ancho +0x1C) al suelo de mosaico
	call 04010h		;820d   ; vdp_sin_irq: R1 = 0xC2
	ld b,(ix+01dh)		;8210
	ld c,(ix+01eh)		;8213
	call 04061h		;8216   ; dir_nombre: HL = 0x3800 + B*0x20 + C
	ld b,(ix+01bh)		;8219
	ld e,(ix+01ch)		;821c
	ld a,(00007h)		;821f   ; el puerto de escritura del VDP (0x98)
	ld c,a			;8222   ; en C
	ld a,l			;8223   ; el suelo: 0x20 + (fila & 3) * 4
	rrca			;8224
	rrca			;8225
	rrca			;8226
	and 00ch		;8227
	add a,020h		;8229
	ld d,a			;822b
L_822C:
	call 00053h		;822c   ; BIOS SETWRT - Enables VDP to write
	push bc			;822f
	ld b,e			;8230   ; E casillas de la fila
	ld a,l			;8231
	xor 002h		;8232
L_8234:
	and 003h		;8234
	or d			;8236
	out (c),a		;8237   ; el patron del mosaico
	inc a			;8239
	djnz L_8234		;823a
	ld bc,00020h		;823c   ; la fila siguiente
	add hl,bc			;823f
	ld a,004h		;8240   ; su suelo
	add a,d			;8242
	and 02fh		;8243
	ld d,a			;8245
	pop bc			;8246
	djnz L_822C		;8247
	call 04019h		;8249   ; vdp_con_irq: R1 = 0xE2
	ret			;824c
bloque_tam:		; (funcion 5) +0x1B y +0x1C = el alto y el ancho de la forma +3
	ld a,(ix+003h)		;824d   ; +0x03 patron del sprite
	add a,a			;8250
	ld l,a			;8251   ; HL = A
	ld h,000h		;8252
	ld de,08266h		;8254
	add hl,de			;8257
	ld a,(hl)			;8258   ; HL = la palabra de (HL)
	inc hl			;8259
	ld h,(hl)			;825a
	ld l,a			;825b
	ld a,(hl)			;825c
	ld (ix+01bh),a		;825d
	inc hl			;8260
	ld a,(hl)			;8261
	ld (ix+01ch),a		;8262
	ret			;8265

; ----------------------------------------------------------------------
; DATOS bloques: las formas de los bloques grandes: punteros y, en cada una,
;   alto, ancho y sus patrones
;   0x8266..0x85cc  (870 bytes)
DATA_bloques:
	defb 09ah,082h,0a8h,082h,0b6h,082h,0c4h,082h,0d2h,082h,0e3h,082h,0f4h,082h,005h,083h	; 8266  ................
	defb 016h,083h,027h,083h,038h,083h,04eh,083h,064h,083h,07fh,083h,09ah,083h,0b4h,083h	; 8276  ..'.8.N.d.......
	defb 0ceh,083h,0fah,083h,026h,084h,052h,084h,07eh,084h,0aah,084h,0e4h,084h,01eh,085h	; 8286  ....&.R.~.......
	defb 058h,085h,092h,085h,004h,003h,060h,061h,062h,063h,064h,065h,067h,068h,069h,073h	; 8296  X.....`abcdeghis
	defb 074h,075h,004h,003h,060h,061h,062h,063h,064h,065h,06ah,06bh,06ch,076h,077h,078h	; 82a6  tu..`abcdejklvwx
	defb 004h,003h,060h,061h,062h,063h,064h,065h,06dh,06eh,06fh,079h,07ah,07bh,004h,003h	; 82b6  ..`abcdemnoyz{..
	defb 060h,061h,062h,063h,066h,065h,070h,071h,072h,07ch,07dh,07eh,005h,003h,060h,061h	; 82c6  `abcfepqr|}~..`a
	defb 062h,066h,067h,068h,06ch,06dh,06eh,06fh,070h,071h,075h,076h,077h,005h,003h,020h	; 82d6  bfghlmnopquvw..
	defb 020h,020h,063h,064h,065h,069h,06ah,06bh,072h,073h,074h,075h,076h,077h,005h,003h	; 82e6    cdeijkrstuvw..
	defb 060h,061h,062h,06ah,06bh,06ch,074h,075h,076h,080h,081h,082h,089h,08ah,08bh,005h	; 82f6  `abjkltuv.......
	defb 003h,063h,064h,065h,06dh,06eh,06fh,077h,078h,079h,083h,084h,085h,08ch,08dh,020h	; 8306  .cdemnowxy.....
	defb 005h,003h,060h,066h,062h,06ah,070h,06ch,07ah,07bh,07ch,080h,081h,082h,089h,08ah	; 8316  ..`fbjplz{|.....
	defb 08bh,005h,003h,067h,068h,069h,071h,072h,073h,07dh,07eh,07fh,086h,087h,088h,020h	; 8326  ...ghiqrs}~....
	defb 08eh,08fh,005h,004h,020h,060h,061h,020h,064h,065h,066h,067h,06ah,06bh,06ch,06dh	; 8336  .... `a defgjklm
	defb 072h,073h,074h,075h,07ah,07bh,07ch,07dh,005h,004h,020h,062h,063h,020h,064h,068h	; 8346  rstuz{|}.. bc dh
	defb 069h,067h,06eh,06fh,070h,071h,076h,077h,078h,079h,07eh,07fh,080h,081h,005h,005h	; 8356  ignopqvwxy~.....
	defb 020h,060h,061h,062h,020h,063h,064h,065h,066h,067h,068h,069h,06ah,06bh,06ch,070h	; 8366   `ab cdefghijklp
	defb 071h,072h,073h,074h,079h,07ah,07bh,07ch,07dh,005h,005h,020h,060h,061h,062h,020h	; 8376  qrstyz{|}.. `ab
	defb 063h,064h,065h,066h,067h,068h,06dh,06eh,06fh,06ch,075h,076h,072h,077h,078h,07eh	; 8386  cdefghmnoluvrwx~
	defb 07fh,080h,081h,082h,006h,004h,060h,061h,062h,063h,064h,065h,066h,067h,06ah,06bh	; 8396  ......`abcdefgjk
	defb 06ch,06dh,072h,073h,074h,075h,079h,07ah,07bh,020h,07fh,080h,081h,082h,006h,004h	; 83a6  lmrstuyz{ ......
	defb 060h,061h,062h,063h,064h,068h,069h,067h,06eh,06fh,070h,071h,076h,077h,074h,078h	; 83b6  `abcdhignopqvwtx
	defb 020h,07ch,07dh,07eh,083h,084h,085h,086h,007h,006h,020h,060h,061h,062h,063h,020h	; 83c6   |}~...... `abc
	defb 020h,064h,065h,066h,067h,020h,06ah,06bh,06ch,06dh,06eh,06fh,074h,075h,076h,077h	; 83d6   defg jklmnotuvw
	defb 078h,079h,07bh,07ch,07dh,07eh,07fh,080h,020h,082h,083h,084h,085h,086h,08dh,08eh	; 83e6  xy{|}~.. .......
	defb 08fh,090h,091h,092h,007h,006h,020h,060h,061h,062h,063h,020h,020h,068h,065h,066h	; 83f6  ...... `abc  hef
	defb 069h,020h,070h,071h,06ch,06dh,072h,073h,074h,075h,076h,077h,078h,07ah,07bh,07ch	; 8406  i pqlmrstuvwxz{|
	defb 07dh,07eh,07fh,081h,087h,088h,089h,08ah,08bh,08ch,08dh,08eh,093h,094h,091h,092h	; 8416  }~..............
	defb 007h,006h,020h,020h,020h,020h,020h,020h,020h,095h,096h,097h,098h,099h,09ah,09bh	; 8426  ..       .......
	defb 09ch,09dh,09eh,09fh,0a0h,0a1h,0a2h,0a3h,0a4h,0a5h,0a6h,0a7h,0a8h,0a9h,0aah,0abh	; 8436  ................
	defb 0ach,0adh,0aeh,0afh,0b0h,0b1h,020h,0b2h,0b3h,0b4h,0b5h,020h,007h,006h,020h,020h	; 8446  ...... .... ..
	defb 020h,020h,020h,020h,020h,020h,0b6h,0b7h,020h,020h,020h,0b8h,0b9h,0bah,0bbh,020h	; 8456        ..   ....
	defb 020h,0bch,0bdh,0beh,0bfh,020h,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0c6h,0c7h,0c8h,0c9h	; 8466   .... ..........
	defb 0cah,0cbh,020h,0cch,0cdh,0ceh,0cfh,020h,007h,006h,020h,020h,020h,020h,020h,020h	; 8476  .. .... ..
	defb 020h,020h,020h,0d0h,0d1h,020h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h,0d8h,0d9h,0dah,0dbh	; 8486     .. ..........
	defb 0dch,0ddh,0deh,0dfh,0e0h,0e1h,0e2h,0e3h,0e4h,0e5h,0e6h,0e7h,0e8h,020h,020h,0e9h	; 8496  .............  .
	defb 0eah,0ebh,0ech,020h,008h,007h,020h,020h,060h,061h,062h,020h,020h,020h,063h,064h	; 84a6  ... ..  `ab   cd
	defb 065h,066h,067h,020h,020h,068h,069h,06ah,06bh,06ch,020h,020h,06dh,06eh,06fh,070h	; 84b6  efg  hijkl  mnop
	defb 071h,020h,072h,073h,074h,075h,076h,077h,078h,079h,07ah,07bh,07ch,07dh,07eh,07fh	; 84c6  q rstuvwxyz{|}~.
	defb 083h,084h,085h,086h,087h,088h,089h,08dh,08eh,020h,08fh,090h,091h,092h,008h,007h	; 84d6  ......... ......
	defb 020h,020h,060h,061h,062h,020h,020h,020h,063h,064h,065h,066h,067h,020h,020h,068h	; 84e6    `ab   cdefg  h
	defb 069h,06ah,06bh,06ch,020h,020h,06dh,06eh,06fh,070h,071h,020h,072h,073h,074h,075h	; 84f6  ijkl  mnopq rstu
	defb 076h,077h,078h,079h,07ah,080h,081h,082h,07eh,07fh,083h,084h,08ah,08bh,08ch,088h	; 8506  vwxyz...~.......
	defb 089h,08dh,08eh,093h,094h,020h,091h,092h,008h,007h,020h,020h,060h,061h,062h,020h	; 8516  ..... ....  `ab
	defb 020h,020h,063h,064h,065h,066h,067h,020h,020h,095h,096h,06ah,06bh,06ch,020h,020h	; 8526    cdefg  ..jkl
	defb 097h,098h,099h,070h,020h,020h,020h,020h,09ah,09bh,09ch,09dh,020h,020h,020h,07bh	; 8536  ...p    ....   {
	defb 09eh,09fh,07eh,020h,020h,020h,085h,086h,0a0h,0a1h,020h,020h,020h,020h,08fh,090h	; 8546  ..~   ....    ..
	defb 020h,020h,008h,007h,020h,020h,060h,061h,062h,020h,020h,020h,063h,064h,065h,066h	; 8556    ..  `ab   cdef
	defb 067h,020h,020h,068h,069h,06ah,0a2h,0a3h,020h,020h,020h,06eh,0a4h,0a5h,0a6h,020h	; 8566  g  hij..   n...
	defb 020h,0a7h,0a8h,0a9h,0aah,020h,020h,020h,07ah,0abh,0ach,082h,020h,020h,020h,0adh	; 8576   ....   z...   .
	defb 0aeh,08bh,08ch,020h,020h,020h,020h,093h,094h,020h,020h,020h,008h,007h,020h,020h	; 8586  ...    ..   ..
	defb 020h,020h,020h,020h,020h,020h,020h,0afh,061h,0b0h,020h,020h,020h,0b1h,0b2h,065h	; 8596         .a.   ..e
	defb 0b3h,0b4h,020h,020h,06dh,0b5h,0b6h,0b7h,071h,020h,072h,073h,074h,0b8h,076h,077h	; 85a6  ..  m...q rst.vw
	defb 078h,079h,07ah,080h,081h,082h,07eh,07fh,083h,084h,08ah,08bh,08ch,088h,089h,08dh	; 85b6  xyz...~.........
	defb 08eh,093h,094h,020h,091h,092h	; 85c6

; ======================================================================
; CODIGO 0x85cc..0x881f  (595 bytes)
; ======================================================================


fila_cueva:		; (funcion 1) la fila siguiente del mapa (0xE05B < 0xE068): el enemigo de la fila (byte bajo) a 0xE053 y las 12 casillas a 0xD900 de (0xE058)
	ld hl,(0e05bh)		;85cc   ; la fila siguiente...
	inc hl			;85cf
	ex de,hl			;85d0
	ld hl,(0e068h)		;85d1   ; ...si quedan (0xE068)
	or a			;85d4   ; sin acarreo
	sbc hl,de		;85d5   ; HL - DE
	jr nc,L_85E0		;85d7
	ld hl,00000h		;85d9   ; se acabo el mapa: 0xE05B = 0
	ld (0e05bh),hl		;85dc
	ret			;85df
L_85E0:
	ld (0e05bh),de		;85e0   ; la fila nueva
	ex de,hl			;85e4   ; la palabra de la fila: E = bajo, D = alto
	add hl,hl			;85e5
	ld de,(0e05dh)		;85e6   ; + el mapa (0xE05D)
	add hl,de			;85ea
	ld a,(hl)			;85eb
	ld e,a			;85ec
	ld (0e053h),a		;85ed   ; el byte bajo a 0xE053: el enemigo de la fila (b7:4A66)
	inc hl			;85f0
	ld d,(hl)			;85f1
	ld hl,(0e058h)		;85f2   ; en el bufer (0xE058)
	ld a,d			;85f5   ; el bit 15: el suelo con dibujo (0xE067)
	and 080h		;85f6
	ld (0e067h),a		;85f8
	set 7,d		;85fb   ; la primera casilla siempre pared
	ld b,00ch		;85fd   ; 12 casillas de 2 patrones
L_85FF:
	call casilla		;85ff   ; casilla: la casilla siguiente de DE
	inc hl			;8602   ; la casilla siguiente (2 patrones)
	inc hl			;8603
	djnz L_85FF		;8604
sube_fila:		; (funcion 3) 0xE058 sube una fila de casillas (24 bytes) en el bufer circular de 0xD900
	ld hl,(0e058h)		;8606
	ld de,0ffe8h		;8609   ; una fila de 24 hacia arriba
	add hl,de			;860c
	call vuelta_bufer		;860d   ; vuelta_bufer: HL dentro del bufer circular de 0xD900
	ld (0e058h),hl		;8610   ; 0xE058 nuevo
	ret			;8613
casilla:		; la casilla siguiente de DE (el bit que sale): pared = los patrones 0x80-0x83, con los bordes de las de alrededor (0x88-0x8C); si no, el suelo (0x84-0x87 con 0xE067, si no 0x20)
	push hl			;8614
	rl e		;8615
	rl d		;8617
	push de			;8619
	jr nc,casilla_suelo		;861a
	ld (hl),080h		;861c   ; pared: 0x80 0x81 / 0x82 0x83
	inc hl			;861e
	ld (hl),081h		;861f
	ld de,00018h		;8621
	add hl,de			;8624
	ld (hl),083h		;8625
	dec hl			;8627
	ld (hl),082h		;8628
	or a			;862a   ; sin acarreo
	sbc hl,de		;862b   ; HL - DE
	dec hl			;862d
	call vuelta_bufer		;862e   ; vuelta_bufer: HL dentro del bufer circular de 0xD900
	jr c,L_8688		;8631
	ld a,(hl)			;8633   ; la casilla de la izquierda: si no es pared, su borde derecho (0x88)
	cp 081h		;8634
	jr z,L_8647		;8636
	cp 020h		;8638
	jr z,L_8647		;863a
	ld (hl),088h		;863c
	ld de,00018h		;863e
	add hl,de			;8641
	ld (hl),020h		;8642
	or a			;8644   ; sin acarreo
	sbc hl,de		;8645   ; HL - DE
L_8647:
	ld de,00030h		;8647   ; la de abajo: su borde de arriba (0x8B, 0x8C o 0x89)
	add hl,de			;864a
	call vuelta_bufer		;864b   ; vuelta_bufer: HL dentro del bufer circular de 0xD900
	ld a,(hl)			;864e
	cp 088h		;864f
	jr nz,L_8657		;8651
	ld (hl),08bh		;8653
	jr L_8669		;8655
L_8657:
	cp 08ah		;8657
	jr nz,L_865F		;8659
	ld (hl),08ch		;865b
	jr L_8669		;865d
L_865F:
	cp 020h		;865f
	jr z,L_8669		;8661
	cp 081h		;8663
	jr z,L_8669		;8665
	ld (hl),089h		;8667
L_8669:
	inc hl			;8669   ; la de la derecha: su borde (0x8A)
	call vuelta_bufer		;866a   ; vuelta_bufer: HL dentro del bufer circular de 0xD900
	ld a,(hl)			;866d
	cp 080h		;866e
	jr z,L_8688		;8670
	cp 020h		;8672
	jr z,L_8688		;8674
	ld (hl),020h		;8676
	inc hl			;8678
	ld a,(hl)			;8679
	cp 088h		;867a
	jr nz,L_8682		;867c
	ld (hl),020h		;867e
	jr L_8688		;8680
L_8682:
	cp 081h		;8682
	jr z,L_8688		;8684
	ld (hl),08ah		;8686
L_8688:
	pop de			;8688
	pop hl			;8689
	ret			;868a
casilla_suelo:		; el suelo: con 0xE067 los patrones 0x84-0x87; sin el, espacios
	ld a,(0e067h)		;868b   ; 0xE067: suelo con dibujo?
	or a			;868e
	jr z,L_86A2		;868f
	ld (hl),084h		;8691   ; los patrones 0x84 0x85 / 0x86 0x87
	inc hl			;8693
	ld (hl),085h		;8694
	ld de,00017h		;8696
	add hl,de			;8699
	ld (hl),086h		;869a
	inc hl			;869c
	ld (hl),087h		;869d
	pop de			;869f
	pop hl			;86a0
	ret			;86a1
L_86A2:
	ld a,020h		;86a2   ; vacio: 0x20
	ld (hl),a			;86a4   ; al sprite
	inc hl			;86a5
	ld (hl),a			;86a6
	ld de,00017h		;86a7
	add hl,de			;86aa
	ld (hl),a			;86ab   ; al sprite
	inc hl			;86ac
	ld (hl),a			;86ad
	pop de			;86ae
	pop hl			;86af
	ret			;86b0
vuelta_bufer:		; HL dentro del bufer circular de 0xD900 (0x2A0 bytes): acarreo si ha dado la vuelta
	ex de,hl			;86b1   ; por debajo de 0xD900 + 0x2A0...
	ld hl,02700h		;86b2
	add hl,de			;86b5
	jr nc,L_86C1		;86b6
	ld hl,02460h		;86b8   ; ...y por encima de 0xD900
	add hl,de			;86bb
	jr c,L_86C7		;86bc
	ex de,hl			;86be
	or a			;86bf
	ret			;86c0
L_86C1:
	ld hl,002a0h		;86c1   ; pasado el final: vuelve al principio
	add hl,de			;86c4
	scf			;86c5   ; acarreo: si
	ret			;86c6
L_86C7:
	ld hl,0fd60h		;86c7   ; antes del principio: al final
	add hl,de			;86ca
	scf			;86cb   ; acarreo: si
	ret			;86cc
pinta_cueva_v:		; (funcion 2) las 24 filas del bufer a la pantalla
	call 04010h		;86cd   ; vdp_sin_irq: R1 = 0xC2
	ld hl,(0e058h)		;86d0   ; desde 3 filas por debajo (0x60)
	ld de,00060h		;86d3
	add hl,de			;86d6
	call vuelta_bufer		;86d7   ; vuelta_bufer: HL dentro del bufer circular de 0xD900
	ld a,(00007h)		;86da   ; el puerto de escritura del VDP (0x98)
	ld c,a			;86dd   ; en C
	exx			;86de
	ld b,018h		;86df
	ld hl,03800h		;86e1   ; 24 filas de la zona de juego
	ld de,00020h		;86e4
L_86E7:
	call 00053h		;86e7   ; BIOS SETWRT - Enables VDP to write
	exx			;86ea
	ld b,018h		;86eb   ; 24 columnas
L_86ED:
	ld a,(hl)			;86ed
	ex (sp),hl			;86ee   ; espera para el VDP
	ex (sp),hl			;86ef
	out (c),a		;86f0
	inc hl			;86f2
	djnz L_86ED		;86f3
	call vuelta_bufer		;86f5   ; la vuelta del bufer
	exx			;86f8
	add hl,de			;86f9
	djnz L_86E7		;86fa
	jp 04019h		;86fc   ; vdp_con_irq: R1 = 0xE2
pinta_cueva_l:		; (funcion 7) la pantalla de la cueva de lado: 24 filas de 24 columnas del bufer de 32 (desde la columna 0xE058 - 26)
	call 04010h		;86ff   ; vdp_sin_irq: R1 = 0xC2
	ld a,(0e058h)		;8702   ; la columna de la izquierda: 0xE058 - 26 (vuelta en 32)
	add a,0e6h		;8705
	and 01fh		;8707
	ld e,a			;8709
	ld a,020h		;870a   ; E = las que quedan hasta la columna 32
	sub e			;870c
	ld d,000h		;870d
	ld hl,0d900h		;870f
	add hl,de			;8712
	ld e,a			;8713
	ld a,(00007h)		;8714   ; el puerto de escritura del VDP (0x98)
	ld c,a			;8717   ; en C
	exx			;8718
	ld b,018h		;8719
	ld hl,03800h		;871b
	ld de,00020h		;871e
L_8721:
	call 00053h		;8721   ; BIOS SETWRT - Enables VDP to write
	exx			;8724
	push hl			;8725
	ld d,e			;8726
	ld b,018h		;8727
L_8729:
	ld a,(hl)			;8729   ; una casilla del bufer
	ex (sp),hl			;872a   ; espera para el VDP
	ex (sp),hl			;872b
	out (c),a		;872c
	inc hl			;872e
	dec d			;872f   ; al llegar a la columna 32, vuelve a la 0
	jr nz,L_8738		;8730
	push de			;8732
	ld de,0ffe0h		;8733
	add hl,de			;8736
	pop de			;8737
L_8738:
	djnz L_8729		;8738
	pop hl			;873a
	push de			;873b
	ld de,00020h		;873c   ; la fila siguiente del bufer
	add hl,de			;873f
	pop de			;8740
	exx			;8741
	add hl,de			;8742
	djnz L_8721		;8743
	jp 04019h		;8745   ; vdp_con_irq: R1 = 0xE2
columna_cueva:		; (funcion 8) la columna siguiente del mapa de lado: como la fila, pero de abajo arriba en la columna 0xE058 de 0xDBC0
	ld hl,(0e05bh)		;8748
	inc hl			;874b
	ex de,hl			;874c
	ld hl,(0e068h)		;874d
	or a			;8750   ; sin acarreo
	sbc hl,de		;8751   ; HL - DE
	jr nc,L_875C		;8753
	ld hl,00000h		;8755
	ld (0e05bh),hl		;8758
	ret			;875b
L_875C:
	ld (0e05bh),de		;875c   ; la columna siguiente
	ex de,hl			;8760
	add hl,hl			;8761
	ld de,(0e05dh)		;8762
	add hl,de			;8766
	ld a,(hl)			;8767   ; la palabra
	ld e,a			;8768
	ld (0e053h),a		;8769   ; el enemigo de la columna (0xE053)
	inc hl			;876c
	ld d,(hl)			;876d
	ld a,d			;876e   ; el suelo con dibujo (0xE067)
	and 080h		;876f
	ld (0e067h),a		;8771
	set 7,d		;8774   ; la primera casilla siempre pared
	ld a,(0e058h)		;8776   ; desde abajo (0xDBC0) en la columna 0xE058
	ld c,a			;8779
	ld b,000h		;877a
	ld hl,0dbc0h		;877c
	add hl,bc			;877f
	ld b,00ch		;8780   ; 12 casillas, subiendo de 2 en 2 filas (0x40)
L_8782:
	call casilla_lado		;8782   ; casilla_lado: la casilla de la columna
	push bc			;8785
	ld bc,0ffc0h		;8786
	add hl,bc			;8789
	pop bc			;878a
	djnz L_8782		;878b
avanza_columna:		; (funcion 9) 0xE058 + 1 (vuelta en 32)
	ld a,(0e058h)		;878d
	inc a			;8790
	and 01fh		;8791
	ld (0e058h),a		;8793
	ret			;8796
casilla_lado:		; la casilla de la columna: pared (0x80-0x83) con sus bordes, o el suelo
	push hl			;8797   ; la casilla siguiente (el bit que sale)
	rl e		;8798
	rl d		;879a
	push de			;879c
	jp nc,L_87FD		;879d
	ld (hl),080h		;87a0   ; pared: 0x80 0x81 / 0x82 0x83
	inc hl			;87a2
	ld (hl),081h		;87a3
	set 5,l		;87a5
	ld (hl),083h		;87a7
	dec hl			;87a9
	ld (hl),082h		;87aa
	dec hl			;87ac
	res 5,l		;87ad
	ld a,(hl)			;87af   ; la casilla de al lado: su borde
	cp 081h		;87b0
	jr z,L_87C8		;87b2
	cp 020h		;87b4
	jr z,L_87C8		;87b6
	cp 08ah		;87b8
	jr nz,L_87C0		;87ba
	ld (hl),020h		;87bc
	jr L_87C2		;87be
L_87C0:
	ld (hl),088h		;87c0
L_87C2:
	set 5,l		;87c2
	ld (hl),020h		;87c4
	res 5,l		;87c6
L_87C8:
	ld de,00040h		;87c8   ; la de abajo: su borde de arriba
	add hl,de			;87cb
	ld a,(hl)			;87cc
	cp 088h		;87cd
	jr nz,L_87D5		;87cf
	ld (hl),08bh		;87d1
	jr L_87E7		;87d3
L_87D5:
	cp 08ah		;87d5
	jr nz,L_87DD		;87d7
	ld (hl),08ch		;87d9
	jr L_87E7		;87db
L_87DD:
	cp 020h		;87dd
	jr z,L_87E7		;87df
	cp 081h		;87e1
	jr z,L_87E7		;87e3
	ld (hl),089h		;87e5
L_87E7:
	inc hl			;87e7   ; la de la derecha: su borde
	res 5,l		;87e8   ; en la misma fila
	ld a,(hl)			;87ea
	cp 080h		;87eb   ; pared o vacio: nada
	jp z,L_8688		;87ed
	cp 020h		;87f0
	jp z,L_8688		;87f2
	ld (hl),020h		;87f5   ; si no, a vacio
	inc hl			;87f7
	ld (hl),08ah		;87f8   ; y la de su derecha, borde 0x8A
	jp L_8688		;87fa
L_87FD:
	ld a,(0e067h)		;87fd   ; 0xE067: suelo con dibujo?
	or a			;8800
	jr z,L_8812		;8801
	ld (hl),084h		;8803   ; los patrones 0x84-0x87
	inc hl			;8805
	ld (hl),085h		;8806
	set 5,l		;8808
	ld (hl),087h		;880a
	dec hl			;880c
	ld (hl),086h		;880d
	pop de			;880f
	pop hl			;8810
	ret			;8811
L_8812:
	ld a,020h		;8812   ; vacio: 0x20
	ld (hl),a			;8814   ; al sprite
	inc hl			;8815
	ld (hl),a			;8816
	set 5,l		;8817
	ld (hl),a			;8819
	dec hl			;881a
	ld (hl),a			;881b
	pop de			;881c
	pop hl			;881d
	ret			;881e

; ----------------------------------------------------------------------
; DATOS mapas_cueva: los mapas de las 11 cuevas (0xE05A)
;   0x881f..0x8835  (22 bytes)
DATA_mapas_cueva:
	defw 0884bh,0894bh,08a4bh,08c4bh,0904bh,0924bh,0944bh,0984bh,09e2bh,0a82bh,0ae2bh	; 881f

; ----------------------------------------------------------------------
; DATOS largo_cueva: las filas (o columnas) de cada mapa
;   0x8835..0x884b  (22 bytes)
DATA_largo_cueva:
	defw 00080h,00080h,00100h,00200h,00100h,00100h,00200h,00300h,00500h,00300h,00400h	; 8835

; ----------------------------------------------------------------------
; DATOS sin identificar  0x884b..0xb7d7  (12172 bytes)
DATA_884B:
	defb 010h,080h,030h,0c0h,030h,0e0h,030h,0e0h,030h,0f0h,030h,0f8h,070h,0f0h,070h,0f0h	; 884b  ..0.0.0.0.0.p.p.
	defb 030h,0c0h,010h,0f8h,070h,0f0h,070h,0e0h,030h,0f0h,030h,0e0h,010h,0f0h,030h,0f8h	; 885b  0...p.p.0.0...0.
	defb 030h,0e0h,010h,0f0h,030h,0f8h,030h,0f0h,030h,0e0h,070h,0e0h,070h,0e0h,070h,0c0h	; 886b  0...0.0.0.p.p.p.
	defb 070h,0c0h,070h,0c0h,070h,0c0h,030h,080h,030h,080h,030h,080h,010h,080h,010h,080h	; 887b  p.p.p.0.0.0.....
	defb 011h,0c0h,030h,0c0h,030h,080h,030h,0c0h,031h,080h,030h,080h,0f0h,080h,0f0h,081h	; 888b  ..0.0.0.1.0.....
	defb 0f1h,083h,0f0h,08fh,0f0h,08fh,0f0h,087h,0f1h,083h,0f0h,081h,0f0h,080h,070h,080h	; 889b  ..............p.
	defb 071h,0c0h,070h,0c0h,070h,0c0h,030h,0e0h,031h,0e0h,010h,0c0h,010h,0c0h,010h,0c0h	; 88ab  q.p.p.0.1.......
	defb 011h,0e0h,010h,0e0h,010h,0c0h,010h,0f0h,011h,0e0h,010h,0e0h,010h,0c0h,010h,080h	; 88bb  ................
	defb 011h,080h,011h,0e0h,010h,0feh,010h,0ffh,010h,0feh,010h,0feh,010h,0fch,010h,0f8h	; 88cb  ................
	defb 010h,0f8h,010h,0f0h,010h,0e0h,011h,0e0h,031h,0c0h,030h,0c0h,030h,0e0h,030h,0f0h	; 88db  ........1.0.0.0.
	defb 032h,0e0h,070h,0c0h,070h,0e0h,070h,0f0h,072h,0e0h,070h,0c0h,070h,0c0h,030h,080h	; 88eb  2.p.p.p.r.p.p.0.
	defb 032h,080h,030h,080h,030h,0c0h,070h,0e0h,0f0h,0c0h,0f1h,081h,0f0h,083h,0f0h,087h	; 88fb  2.0.0.p.........
	defb 0f1h,087h,0f2h,087h,0f0h,08fh,0f0h,08fh,0f0h,087h,0f0h,087h,0f1h,0c3h,0f0h,0c3h	; 890b  ................
	defb 0f0h,0c1h,0f1h,0c1h,0f0h,0c1h,0f0h,080h,0f0h,080h,0f0h,080h,0f0h,080h,070h,080h	; 891b  ..............p.
	defb 070h,080h,070h,080h,070h,080h,071h,080h,031h,080h,031h,0c0h,031h,0f0h,032h,0e0h	; 892b  p.p.p.q.1.1.1.2.
	defb 032h,0c0h,010h,080h,010h,0c0h,010h,0c0h,010h,0e0h,012h,0e0h,012h,0e0h,012h,0f0h	; 893b  2...............
	defb 010h,080h,010h,080h,030h,080h,030h,080h,010h,0e0h,010h,0f8h,030h,0fch,030h,0f8h	; 894b  ....0.0.....0.0.
	defb 010h,0f0h,030h,0f0h,030h,0e0h,0f0h,0c0h,0f0h,081h,0f0h,081h,0f0h,0c0h,0f0h,0e0h	; 895b  ..0.0...........
	defb 071h,0f0h,071h,0f8h,031h,0f8h,011h,0f8h,031h,0f0h,011h,0e0h,031h,0e0h,071h,0c0h	; 896b  q.q.1...1...1.q.
	defb 0f1h,0c0h,0f1h,081h,0f1h,083h,0f1h,087h,0f2h,0c3h,0f2h,0c1h,0f2h,0e0h,0f2h,0f0h	; 897b  ................
	defb 0f1h,0f8h,0f1h,0f8h,0f1h,0f8h,0f0h,0f8h,072h,0f0h,072h,0e0h,032h,080h,030h,080h	; 898b  ........r.r.2.0.
	defb 030h,080h,030h,0c0h,012h,0e0h,012h,0c0h,012h,080h,010h,0c0h,010h,0feh,010h,0ffh	; 899b  0.0.............
	defb 010h,0fch,012h,0f0h,032h,080h,031h,080h,032h,080h,032h,080h,011h,080h,011h,080h	; 89ab  ....2.1.2.2.....
	defb 012h,080h,012h,080h,091h,099h,092h,09fh,012h,08fh,012h,080h,012h,080h,012h,0a0h	; 89bb  ................
	defb 012h,080h,012h,080h,012h,088h,012h,000h,012h,000h,012h,001h,011h,080h,011h,000h	; 89cb  ................
	defb 052h,080h,011h,040h,011h,080h,012h,081h,012h,080h,010h,080h,011h,084h,010h,080h	; 89db  R..@............
	defb 010h,090h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,015h,080h	; 89eb  ................
	defb 010h,080h,010h,080h,010h,080h,030h,080h,0f0h,080h,0f0h,09fh,0f0h,080h,010h,080h	; 89fb  ......0.........
	defb 010h,0c0h,010h,0feh,010h,0ffh,010h,0feh,010h,0fch,010h,0fch,010h,0fch,030h,0fch	; 8a0b  ..............0.
	defb 030h,0fch,030h,0fch,030h,0fch,070h,0f8h,070h,0e0h,070h,080h,010h,080h,010h,080h	; 8a1b  0.0.0.p.p.p.....
	defb 010h,080h,010h,080h,030h,0c0h,030h,0c0h,070h,0e0h,070h,0e0h,0f0h,0f0h,0f0h,0f9h	; 8a2b  ....0.0.p.p.....
	defb 0f0h,0f0h,070h,0e0h,030h,0c0h,010h,080h,010h,080h,010h,080h,030h,0c0h,030h,0e0h	; 8a3b  ..p.0.......0.0.
	defb 010h,080h,010h,080h,030h,080h,030h,080h,070h,080h,070h,080h,0f0h,080h,0f0h,080h	; 8a4b  ....0.0.p.p.....
	defb 0f0h,081h,0f0h,083h,0f0h,087h,0f0h,08fh,0d0h,09fh,090h,0bfh,010h,0bfh,010h,0beh	; 8a5b  ................
	defb 011h,0bch,011h,0b8h,011h,0b0h,011h,080h,011h,080h,011h,080h,011h,080h,011h,080h	; 8a6b  ................
	defb 011h,080h,011h,091h,011h,091h,011h,091h,011h,091h,011h,091h,011h,091h,011h,091h	; 8a7b  ................
	defb 010h,080h,010h,080h,010h,085h,010h,085h,090h,0cdh,0f0h,0f8h,010h,080h,010h,080h	; 8a8b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,089h,010h,089h,090h,089h,090h,099h,0d0h,0b9h	; 8a9b  ................
	defb 0f0h,0f0h,010h,080h,010h,080h,090h,088h,090h,088h,090h,088h,090h,090h,0d0h,090h	; 8aab  ................
	defb 010h,08fh,010h,080h,010h,080h,013h,080h,010h,080h,013h,0c0h,010h,0c0h,013h,080h	; 8abb  ................
	defb 010h,080h,013h,080h,030h,080h,033h,080h,010h,080h,013h,080h,010h,088h,013h,080h	; 8acb  ....0.3.........
	defb 010h,094h,013h,080h,010h,080h,010h,080h,0f0h,083h,010h,080h,011h,080h,010h,09ch	; 8adb  ................
	defb 010h,0beh,010h,0beh,010h,0beh,010h,09ch,050h,0c0h,090h,0c0h,010h,0c1h,010h,0e2h	; 8aeb  ........P.......
	defb 010h,0e4h,010h,0e4h,010h,0e2h,010h,0e1h,0d0h,0e0h,070h,0c0h,0f0h,083h,0f0h,09fh	; 8afb  ..........p.....
	defb 0f0h,0bfh,0f0h,09fh,0f0h,0c3h,0f0h,0f8h,070h,0feh,030h,0ffh,0b0h,0ffh,0b0h,0ffh	; 8b0b  ........p.0.....
	defb 0b0h,0ffh,0b0h,0ffh,090h,0efh,090h,0d5h,090h,0ebh,090h,0d5h,090h,0efh,090h,0ffh	; 8b1b  ................
	defb 010h,0ffh,013h,0f0h,013h,0c0h,013h,080h,033h,080h,033h,080h,033h,080h,033h,080h	; 8b2b  ........3.3.3.3.
	defb 033h,080h,070h,080h,0f0h,081h,0f0h,087h,0f0h,087h,0f0h,08fh,0f0h,09fh,0f0h,09fh	; 8b3b  3.p.............
	defb 0f0h,09fh,0f0h,08fh,0f0h,0c1h,0f0h,0e0h,0f0h,0f8h,0f0h,0f8h,070h,0e0h,030h,0c0h	; 8b4b  ............p.0.
	defb 030h,080h,010h,080h,010h,000h,012h,000h,010h,000h,010h,080h,012h,086h,010h,08fh	; 8b5b  0...............
	defb 012h,08fh,010h,086h,010h,080h,010h,080h,032h,0c0h,070h,0c0h,0f0h,0e0h,0f0h,0c1h	; 8b6b  ........2.p.....
	defb 0f0h,087h,0f0h,08fh,0f0h,09fh,070h,09ch,030h,088h,010h,088h,010h,080h,010h,080h	; 8b7b  ......p.0.......
	defb 010h,080h,010h,0c1h,010h,0ffh,010h,0ffh,010h,0feh,010h,0fch,010h,0f8h,010h,0f0h	; 8b8b  ................
	defb 030h,0e0h,030h,0c0h,030h,080h,0f0h,081h,0f0h,083h,0f1h,080h,031h,080h,011h,080h	; 8b9b  0.0.0.......1...
	defb 011h,040h,071h,040h,0f2h,040h,0f2h,000h,072h,000h,032h,000h,032h,000h,0f0h,000h	; 8bab  .@q@.@..r.2.2...
	defb 0f0h,007h,0f0h,00fh,030h,00eh,010h,00ch,010h,00ch,010h,00ch,010h,006h,010h,006h	; 8bbb  ....0...........
	defb 016h,006h,010h,006h,010h,006h,010h,006h,010h,006h,010h,00eh,010h,006h,010h,006h	; 8bcb  ................
	defb 010h,006h,010h,006h,010h,006h,010h,006h,010h,006h,010h,003h,010h,006h,010h,003h	; 8bdb  ................
	defb 010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,00ch,010h,006h	; 8beb  ................
	defb 010h,006h,010h,006h,010h,003h,010h,006h,010h,006h,010h,003h,010h,006h,010h,006h	; 8bfb  ................
	defb 030h,00ch,030h,00ch,030h,00ch,070h,00ch,0f0h,00ch,0f0h,00ch,070h,006h,030h,006h	; 8c0b  0.0.0.p.....p.0.
	defb 070h,00ch,0f0h,00ch,0f0h,00dh,0f0h,00dh,0f0h,00ch,0f0h,00ch,070h,00ch,030h,006h	; 8c1b  p...........p.0.
	defb 010h,006h,010h,003h,010h,006h,010h,006h,010h,006h,010h,003h,090h,001h,010h,003h	; 8c2b  ................
	defb 010h,003h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h	; 8c3b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; 8c4b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; 8c5b  ................
	defb 011h,080h,012h,0c0h,011h,080h,012h,0e0h,011h,080h,012h,0f0h,010h,080h,010h,0f8h	; 8c6b  ................
	defb 010h,080h,010h,0fch,011h,080h,012h,0fch,011h,080h,012h,0f8h,011h,080h,012h,0f1h	; 8c7b  ................
	defb 010h,080h,010h,080h,050h,090h,010h,080h,011h,080h,012h,080h,033h,0c0h,012h,080h	; 8c8b  ....P.......3...
	defb 013h,080h,012h,080h,010h,080h,010h,080h,010h,080h,0f3h,0c0h,0f2h,0c1h,0f0h,0c7h	; 8c9b  ................
	defb 0f0h,087h,0f2h,083h,0f0h,083h,0f3h,087h,0f1h,087h,0f0h,081h,0f3h,080h,0f2h,081h	; 8cab  ................
	defb 0f3h,087h,0f0h,087h,0f0h,087h,0f1h,087h,0f0h,081h,0f3h,081h,0f0h,083h,0f2h,087h	; 8cbb  ................
	defb 0f3h,0c7h,0f2h,0e3h,0f0h,0e7h,0f1h,0c3h,0f1h,083h,0f0h,087h,0f1h,087h,0f0h,083h	; 8ccb  ................
	defb 0f2h,081h,0f3h,080h,072h,080h,030h,080h,032h,0c0h,030h,0e0h,012h,0f0h,010h,0f8h	; 8cdb  ....r.0.2.0.....
	defb 012h,0fch,012h,0f8h,013h,0fch,011h,0f8h,011h,0fch,013h,0f8h,014h,0fch,014h,0feh	; 8ceb  ................
	defb 010h,0feh,014h,0feh,013h,0fch,014h,0feh,010h,0fch,010h,0feh,010h,0fch,014h,0feh	; 8cfb  ................
	defb 090h,0fch,014h,0f8h,014h,0f8h,014h,0fch,010h,0fch,010h,0f8h,074h,0f8h,0f4h,0f8h	; 8d0b  ............t...
	defb 0f0h,0fch,0f4h,0f9h,0f3h,0f1h,0f2h,0f3h,0f1h,0e3h,0f0h,0f0h,070h,0f8h,070h,0fch	; 8d1b  ............p.p.
	defb 070h,0feh,0f0h,0feh,070h,0ech,070h,0c8h,074h,0c0h,071h,0c0h,034h,0c0h,031h,0c0h	; 8d2b  p...p.p.t.q.4.1.
	defb 034h,080h,031h,080h,034h,080h,031h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; 8d3b  4.1.4.1.........
	defb 014h,080h,012h,080h,014h,080h,012h,080h,014h,0c0h,012h,0c0h,014h,0c0h,032h,0c0h	; 8d4b  ..............2.
	defb 070h,0e0h,0f0h,0e0h,0f0h,0e0h,0f0h,0e1h,0f0h,0f0h,0f0h,0f1h,0f4h,0f1h,0f2h,0f3h	; 8d5b  p...............
	defb 0f4h,0e3h,0f2h,0e3h,0f4h,0e1h,0f2h,0c7h,0f4h,0cfh,0f0h,087h,0f0h,083h,0f0h,081h	; 8d6b  ................
	defb 0f0h,081h,0f4h,0e0h,0f0h,0e0h,070h,0e0h,030h,0c0h,034h,0c0h,030h,0c0h,030h,0c0h	; 8d7b  ......p.0.4.0.0.
	defb 034h,0c0h,073h,0c0h,0f4h,0c0h,0f3h,0c1h,0f4h,083h,0f3h,087h,0f0h,08fh,0f0h,09fh	; 8d8b  4.s.............
	defb 0f3h,081h,073h,080h,033h,080h,033h,086h,013h,08ch,010h,098h,090h,099h,0d0h,0b0h	; 8d9b  ..s.3.3.........
	defb 0d0h,0b0h,010h,0b0h,010h,098h,010h,08ch,030h,083h,090h,081h,0d0h,080h,090h,0a1h	; 8dab  ........0.......
	defb 010h,083h,030h,086h,072h,08ch,0f1h,08ch,0f2h,08ch,0f1h,09ch,070h,088h,070h,080h	; 8dbb  ..0.r.......p.p.
	defb 030h,080h,031h,080h,031h,081h,010h,081h,010h,0c3h,010h,0ffh,010h,083h,010h,080h	; 8dcb  0.1.1...........
	defb 010h,080h,010h,080h,010h,08ch,010h,08ch,030h,086h,0f0h,087h,0f0h,087h,030h,080h	; 8ddb  ........0.....0.
	defb 010h,080h,013h,080h,010h,080h,050h,092h,050h,092h,053h,092h,050h,092h,053h,092h	; 8deb  ......P.P.S.P.S.
	defb 010h,092h,013h,0d2h,010h,0d2h,033h,0dah,073h,092h,073h,092h,073h,092h,0f3h,09ch	; 8dfb  ......3.s.s.s...
	defb 0f0h,0c5h,0f3h,0e5h,0f0h,0c1h,0f3h,0c3h,0f0h,087h,0f3h,087h,0f0h,08fh,0f3h,0bfh	; 8e0b  ................
	defb 0f0h,080h,073h,080h,070h,0c0h,033h,0e0h,030h,0f0h,033h,0fch,030h,0fch,033h,0f8h	; 8e1b  ..s.p.3.0.3.0.3.
	defb 034h,0f0h,073h,0e0h,0f4h,0e0h,0f3h,0c0h,0f0h,0c1h,0f0h,0c3h,0f4h,0c1h,0f3h,080h	; 8e2b  4.s.............
	defb 0f2h,080h,071h,080h,072h,080h,073h,0c0h,074h,0e0h,070h,0f0h,070h,0f8h,070h,0fch	; 8e3b  ..q.r.s.t.p.p.p.
	defb 070h,0fch,070h,0fch,074h,0fch,073h,0f8h,072h,0f8h,011h,0f0h,070h,0f0h,070h,0e0h	; 8e4b  p.p.t.s.r...p.p.
	defb 070h,0e0h,070h,0e0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,080h	; 8e5b  p.p.0.0.0.0.0.0.
	defb 010h,080h,010h,080h,010h,080h,011h,080h,031h,080h,031h,08ch,031h,09eh,071h,0bfh	; 8e6b  ........1.1.1.q.
	defb 071h,0bch,0d0h,0b8h,0d0h,090h,090h,081h,090h,081h,010h,083h,010h,086h,011h,08ch	; 8e7b  q...............
	defb 011h,08ch,011h,098h,011h,098h,011h,080h,011h,080h,010h,080h,010h,080h,010h,080h	; 8e8b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,013h,080h,013h,080h,013h,080h	; 8e9b  ................
	defb 013h,080h,013h,080h,013h,0c0h,010h,0f0h,010h,0fch,010h,0feh,010h,0c6h,010h,082h	; 8eab  ................
	defb 010h,092h,010h,092h,010h,092h,013h,0feh,013h,0c6h,013h,082h,013h,092h,013h,082h	; 8ebb  ................
	defb 013h,0c6h,010h,0feh,010h,0c2h,010h,082h,010h,09eh,010h,086h,010h,0c2h,010h,0f2h	; 8ecb  ................
	defb 010h,0c2h,010h,086h,010h,09eh,012h,082h,012h,0c2h,012h,0feh,012h,082h,012h,082h	; 8edb  ................
	defb 012h,08eh,010h,08eh,010h,0deh,010h,0feh,010h,082h,010h,082h,010h,0feh,010h,082h	; 8eeb  ................
	defb 010h,082h,010h,0f2h,010h,0f2h,010h,0f2h,010h,0feh,010h,082h,010h,082h,010h,0aah	; 8efb  ................
	defb 012h,0aah,012h,0aah,012h,0feh,012h,0fch,012h,0fch,012h,0f8h,010h,0f8h,010h,0f0h	; 8f0b  ................
	defb 010h,0f0h,010h,0e0h,010h,0e0h,010h,0c0h,010h,0c0h,010h,0c0h,010h,0c0h,010h,0c0h	; 8f1b  ................
	defb 011h,0c0h,010h,0c0h,011h,080h,010h,080h,010h,080h,012h,080h,010h,080h,010h,080h	; 8f2b  ................
	defb 011h,080h,090h,09fh,012h,084h,010h,084h,0f0h,087h,0f3h,087h,0f0h,0c3h,0f1h,0f1h	; 8f3b  ................
	defb 070h,0c0h,034h,080h,030h,080h,010h,088h,014h,089h,010h,099h,0b0h,0f9h,0f4h,0f9h	; 8f4b  p.4.0...........
	defb 0f0h,0f9h,0f0h,0f0h,0f4h,0f0h,0f0h,0e0h,070h,0e0h,070h,0c0h,074h,0c2h,010h,08eh	; 8f5b  ........p.p.t...
	defb 010h,09fh,014h,08fh,010h,08fh,010h,086h,010h,08fh,014h,08fh,010h,08fh,010h,086h	; 8f6b  ................
	defb 014h,08eh,010h,087h,014h,086h,030h,086h,033h,000h,070h,040h,0f0h,071h,072h,040h	; 8f7b  ......0.3.p@.qr@
	defb 010h,004h,010h,00eh,010h,00eh,030h,044h,070h,060h,0f0h,071h,0f0h,071h,0f0h,071h	; 8f8b  ......0Dp`.q.q.q
	defb 0f0h,060h,0f0h,060h,070h,060h,070h,040h,030h,040h,030h,044h,030h,000h,010h,000h	; 8f9b  .`.`p`p@0@0D0...
	defb 097h,000h,010h,010h,010h,001h,010h,010h,010h,000h,050h,020h,010h,002h,050h,000h	; 8fab  ..........P ..P.
	defb 010h,000h,090h,010h,010h,000h,010h,002h,050h,008h,010h,000h,010h,022h,050h,000h	; 8fbb  ........P...."P.
	defb 010h,000h,010h,008h,010h,000h,010h,002h,010h,000h,010h,000h,090h,004h,010h,000h	; 8fcb  ................
	defb 010h,000h,010h,008h,090h,000h,010h,000h,010h,020h,010h,000h,010h,000h,010h,000h	; 8fdb  ......... ......
	defb 010h,000h,010h,010h,010h,000h,010h,000h,090h,000h,010h,000h,010h,000h,010h,001h	; 8feb  ................
	defb 010h,000h,010h,004h,010h,000h,010h,000h,010h,000h,010h,000h,010h,010h,010h,000h	; 8ffb  ................
	defb 010h,000h,010h,002h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,050h,000h	; 900b  ..............P.
	defb 010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,008h,010h,000h	; 901b  ................
	defb 010h,000h,010h,000h,010h,000h,010h,008h,010h,01ch,010h,008h,010h,000h,010h,000h	; 902b  ................
	defb 010h,000h,010h,000h,090h,000h,010h,000h,010h,000h,050h,000h,010h,000h,010h,000h	; 903b  ..........P.....
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,0c0h,030h,0c0h,030h,0c0h,010h,080h	; 904b  ..........0.0...
	defb 010h,080h,010h,080h,010h,080h,030h,080h,070h,0c0h,030h,0c0h,010h,0e0h,010h,0c0h	; 905b  ......0.p.0.....
	defb 010h,0c0h,070h,0c0h,0f0h,0c1h,070h,0c0h,010h,0c0h,010h,0c0h,010h,0c0h,0f0h,080h	; 906b  ..p...p.........
	defb 030h,080h,010h,080h,0f0h,087h,030h,080h,0f0h,0c0h,030h,0c0h,011h,0c0h,0f0h,0e3h	; 907b  0.....0...0.....
	defb 0f0h,0e0h,010h,0c0h,010h,0f0h,011h,0f0h,0f0h,0e0h,0f0h,0e3h,030h,0e0h,010h,0f0h	; 908b  ............0...
	defb 010h,0f0h,010h,0e0h,010h,0c0h,031h,0f0h,010h,0f0h,030h,0f8h,010h,0f8h,010h,0fch	; 909b  ......1...0.....
	defb 011h,0feh,010h,0fch,010h,0fch,010h,0fch,010h,0ffh,010h,0ffh,090h,0ffh,011h,0feh	; 90ab  ................
	defb 010h,0feh,030h,0f8h,010h,0feh,010h,0feh,010h,0feh,010h,0f8h,010h,0e0h,010h,0c0h	; 90bb  ..0.............
	defb 010h,0c0h,012h,0c0h,010h,0c0h,010h,0c0h,010h,0e0h,010h,0f0h,011h,0fch,010h,0f8h	; 90cb  ................
	defb 030h,0f8h,010h,0f8h,070h,0f0h,030h,0f0h,0f0h,0f0h,0f0h,0e1h,0f0h,083h,0f1h,083h	; 90db  0...p.0.........
	defb 0f0h,081h,070h,080h,0f0h,080h,0f0h,087h,0f0h,08fh,0f0h,083h,0f0h,080h,072h,080h	; 90eb  ..p...........r.
	defb 070h,080h,030h,080h,031h,080h,030h,080h,070h,080h,0f0h,080h,0f0h,087h,0f0h,08fh	; 90fb  p.0.1.0.p.......
	defb 0f0h,087h,0f0h,081h,0f4h,081h,0f0h,0e1h,0f0h,0c0h,0f0h,081h,0f0h,083h,0f0h,087h	; 910b  ................
	defb 0f0h,09fh,0f0h,08fh,0f0h,083h,0f4h,081h,070h,080h,070h,0c0h,030h,0a0h,030h,090h	; 911b  ........p.p.0.0.
	defb 010h,088h,014h,084h,010h,092h,010h,09ah,010h,0ceh,010h,0ffh,010h,0ffh,010h,0ffh	; 912b  ................
	defb 010h,0feh,010h,0feh,010h,0ffh,010h,0ffh,010h,0feh,010h,080h,010h,080h,010h,080h	; 913b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,090h,010h,080h,010h,082h,014h,080h,010h,088h	; 914b  ................
	defb 010h,080h,010h,082h,010h,080h,010h,088h,010h,080h,010h,080h,010h,082h,010h,080h	; 915b  ................
	defb 010h,080h,014h,080h,010h,084h,010h,084h,010h,084h,010h,084h,010h,084h,010h,080h	; 916b  ................
	defb 010h,088h,014h,080h,010h,080h,010h,088h,010h,080h,010h,080h,010h,088h,01ch,082h	; 917b  ................
	defb 010h,080h,070h,0f0h,010h,080h,0f0h,0e0h,010h,080h,030h,0f0h,010h,080h,0f0h,0f0h	; 918b  ..p.......0.....
	defb 010h,080h,030h,0e0h,010h,080h,073h,0f0h,010h,0c0h,030h,0f8h,010h,080h,070h,0f0h	; 919b  ..0...s...0...p.
	defb 010h,080h,010h,080h,030h,0f0h,030h,0f0h,010h,080h,010h,080h,070h,0e0h,070h,0e0h	; 91ab  ....0.0.....p.p.
	defb 010h,0c0h,010h,0c0h,0f0h,0f8h,0f0h,0f8h,010h,080h,011h,080h,030h,0f0h,030h,0f8h	; 91bb  ............0.0.
	defb 010h,0e0h,010h,0fch,010h,080h,031h,0e0h,010h,080h,010h,0c0h,030h,0f8h,010h,0e0h	; 91cb  ......1.....0...
	defb 010h,0e0h,030h,0c0h,070h,0c0h,030h,0c0h,010h,0e0h,010h,0f8h,010h,0fch,010h,0f8h	; 91db  ..0.p.0.........
	defb 010h,0f8h,010h,0f8h,010h,0f8h,011h,0fch,010h,0feh,010h,0feh,011h,0feh,010h,0fch	; 91eb  ................
	defb 010h,0ffh,011h,0ffh,010h,0f8h,010h,0e0h,010h,0f0h,010h,0f8h,010h,0fch,011h,0fch	; 91fb  ................
	defb 010h,0feh,010h,0f8h,012h,0f8h,010h,0fch,010h,0fch,010h,0fch,010h,0feh,010h,0fch	; 920b  ................
	defb 010h,0f0h,011h,0f8h,010h,0e0h,010h,0e0h,010h,0e0h,010h,0f0h,010h,0f0h,010h,0f0h	; 921b  ................
	defb 010h,0f8h,010h,0f8h,010h,0fch,014h,0fch,010h,0feh,010h,0feh,010h,0ffh,030h,0ffh	; 922b  ..............0.
	defb 030h,0ffh,030h,0ffh,030h,0ffh,030h,0ffh,030h,0ffh,030h,0ffh,030h,0ffh,030h,0ffh	; 923b  0.0.0.0.0.0.0.0.
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,014h,080h,010h,0c0h	; 924b  ................
	defb 010h,0c0h,010h,0c0h,014h,0c0h,010h,0c0h,010h,0c0h,010h,0c0h,014h,0e0h,010h,0e0h	; 925b  ................
	defb 010h,0f0h,010h,0f8h,010h,0f8h,014h,0f8h,010h,0f8h,010h,0fch,010h,0feh,010h,0feh	; 926b  ................
	defb 014h,0feh,010h,0feh,010h,0feh,010h,0feh,010h,0ffh,010h,0ffh,010h,0ffh,014h,0ffh	; 927b  ................
	defb 010h,0ffh,010h,0ffh,010h,080h,010h,080h,010h,080h,010h,080h,010h,0c0h,010h,0c0h	; 928b  ................
	defb 010h,0c0h,010h,0c0h,010h,0c0h,010h,0e0h,010h,0f0h,010h,0f0h,010h,0f0h,010h,0f0h	; 929b  ................
	defb 014h,0f0h,010h,0f8h,014h,0fch,010h,0fch,014h,0fch,010h,0feh,014h,0ffh,010h,0ffh	; 92ab  ................
	defb 014h,0ffh,010h,0ffh,014h,0ffh,010h,0ffh,014h,0ffh,012h,080h,010h,080h,010h,0a0h	; 92bb  ................
	defb 011h,0a0h,010h,0a0h,011h,080h,010h,0a0h,011h,0a0h,010h,0a0h,011h,090h,010h,080h	; 92cb  ................
	defb 010h,090h,010h,090h,011h,090h,010h,080h,010h,088h,010h,088h,011h,088h,010h,080h	; 92db  ................
	defb 010h,088h,011h,088h,010h,084h,010h,080h,010h,084h,010h,084h,011h,084h,010h,080h	; 92eb  ................
	defb 010h,082h,010h,082h,010h,082h,010h,080h,010h,082h,010h,082h,010h,081h,010h,080h	; 92fb  ................
	defb 010h,081h,010h,081h,010h,081h,010h,080h,01bh,0f8h,010h,0feh,010h,0ffh,010h,083h	; 930b  ................
	defb 011h,081h,011h,081h,010h,083h,010h,0ffh,010h,0ffh,010h,0ffh,010h,080h,010h,080h	; 931b  ................
	defb 010h,080h,010h,080h,030h,080h,030h,080h,070h,080h,070h,0c0h,0f0h,0e0h,0f0h,0f0h	; 932b  ....0.0.p.p.....
	defb 070h,0f8h,070h,0bch,070h,09ch,030h,08ch,030h,086h,030h,086h,010h,086h,010h,083h	; 933b  p.p.p.0.0.0.....
	defb 010h,081h,010h,081h,030h,081h,030h,081h,030h,082h,030h,082h,070h,084h,070h,084h	; 934b  ....0.0.0.0.p.p.
	defb 0f0h,084h,0f0h,084h,0f0h,084h,0f0h,088h,0f0h,089h,0f0h,089h,0f0h,089h,0f0h,088h	; 935b  ................
	defb 0f0h,090h,0f0h,088h,0f0h,088h,070h,090h,030h,0a0h,030h,0a4h,030h,0a4h,010h,0a4h	; 936b  ......p.0.0.0...
	defb 010h,0a6h,010h,0c4h,010h,0c4h,010h,0c4h,010h,0c0h,010h,0c0h,010h,0c4h,010h,084h	; 937b  ................
	defb 010h,084h,010h,084h,010h,084h,010h,086h,010h,086h,010h,086h,010h,08eh,010h,08eh	; 938b  ................
	defb 010h,08eh,010h,08eh,010h,08fh,011h,08fh,010h,08fh,010h,08fh,010h,08eh,010h,087h	; 939b  ................
	defb 010h,087h,010h,087h,010h,0c2h,010h,0e0h,010h,0f8h,010h,0feh,010h,08fh,010h,09fh	; 93ab  ................
	defb 010h,09eh,070h,098h,0f0h,0e1h,0f0h,087h,0f0h,09fh,010h,080h,015h,080h,010h,080h	; 93bb  ..p.............
	defb 010h,080h,010h,0a0h,010h,0a0h,010h,0a8h,010h,0a8h,010h,0aah,010h,0eah,010h,0bbh	; 93cb  ................
	defb 010h,0afh,010h,0bfh,010h,087h,010h,09eh,010h,087h,010h,083h,010h,086h,010h,09eh	; 93db  ................
	defb 010h,088h,010h,0beh,010h,09eh,014h,08fh,010h,09eh,014h,08eh,010h,0bfh,010h,082h	; 93eb  ................
	defb 010h,087h,010h,09fh,034h,09eh,034h,0bch,0f4h,0b0h,0f4h,0c3h,0f0h,08fh,010h,09eh	; 93fb  ....4.4.........
	defb 010h,09ch,011h,098h,010h,090h,010h,09fh,091h,09fh,010h,08eh,010h,08eh,011h,08fh	; 940b  ................
	defb 010h,08ch,010h,08fh,011h,08eh,010h,08eh,010h,09ch,010h,09ch,010h,09ch,010h,08eh	; 941b  ................
	defb 010h,08eh,090h,09ch,010h,09eh,010h,09dh,010h,098h,010h,09fh,010h,09bh,010h,099h	; 942b  ................
	defb 010h,093h,050h,094h,010h,09ah,010h,099h,090h,09eh,010h,093h,090h,090h,010h,090h	; 943b  ..P.............
	defb 010h,080h,010h,080h,012h,0c0h,010h,080h,010h,080h,010h,080h,012h,0c0h,010h,080h	; 944b  ................
	defb 010h,080h,010h,080h,012h,0e0h,010h,080h,010h,080h,010h,080h,012h,0e0h,010h,080h	; 945b  ................
	defb 010h,080h,010h,080h,010h,0f0h,010h,080h,011h,080h,010h,080h,010h,0f0h,010h,080h	; 946b  ................
	defb 011h,080h,010h,080h,010h,0f8h,010h,080h,013h,0c0h,010h,080h,010h,0f8h,010h,080h	; 947b  ................
	defb 010h,0a0h,010h,080h,010h,0fch,010h,080h,013h,0a0h,010h,080h,010h,0fch,010h,080h	; 948b  ................
	defb 010h,090h,010h,080h,010h,0feh,010h,080h,010h,090h,010h,080h,010h,0feh,010h,080h	; 949b  ................
	defb 010h,0c0h,010h,088h,010h,080h,010h,082h,010h,080h,010h,081h,010h,083h,010h,08fh	; 94ab  ................
	defb 010h,0ffh,010h,08fh,010h,083h,010h,081h,010h,081h,010h,081h,010h,080h,010h,082h	; 94bb  ................
	defb 010h,082h,010h,082h,010h,080h,010h,084h,011h,084h,010h,084h,011h,084h,010h,084h	; 94cb  ................
	defb 010h,080h,010h,082h,010h,082h,010h,082h,010h,080h,010h,081h,010h,081h,010h,0ffh	; 94db  ................
	defb 010h,087h,010h,0ffh,014h,080h,010h,08fh,010h,08fh,010h,08fh,014h,080h,010h,08fh	; 94eb  ................
	defb 010h,086h,010h,084h,010h,084h,010h,088h,010h,090h,010h,090h,010h,088h,010h,084h	; 94fb  ................
	defb 010h,08ch,014h,08ch,014h,086h,014h,086h,014h,086h,014h,086h,014h,083h,014h,08ch	; 950b  ................
	defb 014h,08ch,014h,086h,014h,084h,014h,084h,014h,084h,014h,084h,014h,088h,014h,088h	; 951b  ................
	defb 014h,08ch,014h,08ch,014h,08ch,014h,08ch,014h,086h,014h,086h,014h,086h,014h,086h	; 952b  ................
	defb 014h,084h,014h,084h,014h,0c2h,010h,0c2h,010h,0c2h,010h,082h,010h,084h,010h,084h	; 953b  ................
	defb 010h,088h,010h,088h,010h,084h,010h,08ch,010h,098h,010h,09ch,010h,098h,010h,08ch	; 954b  ................
	defb 010h,08ch,010h,086h,010h,083h,010h,083h,010h,083h,090h,087h,090h,087h,090h,087h	; 955b  ................
	defb 091h,08fh,091h,08fh,091h,08fh,0f9h,0ffh,010h,080h,0f0h,087h,0f0h,083h,0f0h,083h	; 956b  ................
	defb 0f0h,0c1h,0f0h,0c1h,0f0h,0c0h,070h,0e0h,030h,0f0h,030h,0f8h,030h,0feh,010h,0feh	; 957b  ......p.0.0.0...
	defb 010h,0ffh,010h,0ffh,010h,0ffh,030h,0ffh,030h,0f7h,030h,080h,0f0h,09fh,0f0h,09fh	; 958b  ......0.0.0.....
	defb 0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,08fh,0f0h,087h,0f4h,0c7h,0f0h,0c7h,0f0h,0c7h	; 959b  ................
	defb 0f0h,0c3h,0f0h,0e3h,0f0h,0e3h,0f4h,0e3h,0f0h,0e1h,0f0h,0f1h,0f4h,0f1h,0f0h,0f0h	; 95ab  ................
	defb 0f0h,0f8h,0f4h,0f8h,070h,0f8h,070h,0fch,030h,0fch,014h,0feh,010h,0ffh,030h,0ffh	; 95bb  ....p.p.0.....0.
	defb 030h,080h,0f0h,09fh,013h,090h,010h,084h,013h,0c4h,010h,0c2h,010h,0a2h,010h,0a1h	; 95cb  0...............
	defb 013h,091h,090h,090h,093h,088h,050h,088h,050h,084h,033h,084h,030h,082h,010h,082h	; 95db  ......P.P.3.0...
	defb 013h,081h,033h,0ffh,033h,080h,030h,080h,030h,080h,030h,080h,073h,080h,0f3h,080h	; 95eb  ..3.3.0.0.0.s...
	defb 0f3h,083h,0f0h,087h,0f0h,08fh,0f0h,08fh,0f3h,087h,0f3h,083h,0f3h,080h,070h,080h	; 95fb  ..............p.
	defb 030h,080h,033h,080h,013h,080h,013h,0c0h,010h,0c0h,010h,0e0h,013h,0e0h,013h,0f0h	; 960b  0.3.............
	defb 013h,0f8h,010h,0fch,010h,0feh,010h,0ffh,011h,0ffh,010h,0e7h,011h,0c3h,010h,087h	; 961b  ................
	defb 010h,08fh,010h,0bfh,010h,08fh,010h,087h,010h,083h,010h,083h,010h,081h,011h,081h	; 962b  ................
	defb 010h,081h,010h,087h,010h,081h,011h,081h,011h,080h,010h,081h,010h,083h,010h,081h	; 963b  ................
	defb 010h,087h,011h,08eh,011h,0f8h,011h,0c1h,010h,083h,010h,087h,010h,089h,011h,092h	; 964b  ................
	defb 010h,091h,010h,089h,010h,091h,014h,092h,010h,08ah,010h,092h,010h,08ah,010h,091h	; 965b  ................
	defb 010h,08ah,010h,09ah,010h,092h,010h,08ah,010h,089h,010h,085h,010h,086h,010h,086h	; 966b  ................
	defb 010h,09ah,010h,08ch,010h,08ch,010h,086h,010h,086h,010h,082h,010h,082h,010h,084h	; 967b  ................
	defb 010h,088h,011h,090h,011h,08ch,010h,083h,010h,081h,010h,082h,010h,086h,010h,08ch	; 968b  ................
	defb 010h,08ch,014h,084h,010h,082h,010h,081h,010h,081h,010h,082h,011h,084h,010h,082h	; 969b  ................
	defb 010h,084h,010h,084h,010h,084h,010h,084h,014h,082h,010h,084h,010h,084h,010h,084h	; 96ab  ................
	defb 012h,0c0h,010h,0c0h,010h,0c0h,012h,0e0h,010h,0e0h,012h,0f0h,010h,0f8h,012h,0fch	; 96bb  ................
	defb 010h,0feh,012h,0feh,010h,0beh,010h,09eh,010h,08eh,010h,09eh,010h,0beh,010h,0fch	; 96cb  ................
	defb 010h,0fch,010h,0f8h,010h,0f8h,010h,0f0h,010h,0f0h,010h,0e0h,030h,0e0h,070h,0c0h	; 96db  ............0.p.
	defb 073h,080h,0f3h,080h,0f3h,081h,0f3h,083h,0f3h,087h,0f0h,08fh,0f0h,09fh,0f0h,08fh	; 96eb  s...............
	defb 0f0h,087h,0f0h,083h,0f0h,081h,0f0h,080h,070h,080h,0f0h,080h,0f0h,081h,0f0h,083h	; 96fb  ........p.......
	defb 0f0h,007h,0f0h,08fh,0f0h,007h,0f0h,083h,0f0h,007h,0f0h,00fh,0f0h,01fh,0f0h,00fh	; 970b  ................
	defb 0f0h,007h,0f0h,003h,0f7h,001h,0f0h,000h,0f0h,001h,0f0h,003h,0f0h,007h,0f0h,00fh	; 971b  ................
	defb 0f0h,00fh,0f0h,08fh,0f0h,00fh,0d0h,09fh,010h,01eh,010h,09ch,010h,018h,010h,090h	; 972b  ................
	defb 013h,098h,010h,09ch,010h,098h,013h,09ch,010h,09fh,010h,098h,013h,09ch,010h,09eh	; 973b  ................
	defb 013h,098h,010h,090h,010h,098h,013h,09ch,010h,09eh,010h,09fh,013h,09eh,010h,09ch	; 974b  ................
	defb 010h,098h,010h,09ch,013h,09eh,010h,09ch,010h,098h,010h,090h,013h,098h,010h,09eh	; 975b  ................
	defb 013h,090h,010h,098h,010h,098h,013h,09ch,010h,096h,010h,093h,013h,091h,010h,093h	; 976b  ................
	defb 010h,091h,013h,091h,030h,093h,010h,096h,013h,09ch,010h,098h,010h,090h,013h,090h	; 977b  ....0...........
	defb 010h,090h,013h,090h,090h,09fh,0f3h,08fh,030h,080h,090h,080h,013h,088h,010h,080h	; 978b  ........0.......
	defb 010h,095h,051h,088h,090h,088h,010h,080h,010h,091h,013h,080h,010h,082h,010h,0c0h	; 979b  ..Q.............
	defb 010h,088h,010h,082h,031h,090h,010h,088h,050h,082h,013h,080h,010h,089h,010h,080h	; 97ab  ....1...P.......
	defb 090h,0a0h,011h,084h,090h,080h,014h,090h,030h,081h,010h,088h,010h,0c1h,034h,088h	; 97bb  ........0.....4.
	defb 010h,080h,011h,0c1h,050h,080h,050h,088h,013h,080h,010h,080h,010h,081h,010h,082h	; 97cb  ....P.P.........
	defb 011h,0a0h,050h,080h,010h,091h,010h,080h,034h,081h,010h,088h,010h,080h,010h,0c1h	; 97db  ..P.....4.......
	defb 010h,090h,091h,084h,010h,084h,013h,08dh,010h,088h,010h,085h,014h,080h,050h,0c0h	; 97eb  ..............P.
	defb 010h,080h,012h,084h,010h,084h,090h,080h,013h,080h,010h,090h,090h,080h,011h,080h	; 97fb  ................
	defb 010h,082h,010h,0a0h,053h,080h,010h,088h,050h,080h,013h,089h,010h,080h,010h,092h	; 980b  ....S...P.......
	defb 052h,080h,010h,084h,031h,082h,010h,090h,090h,088h,013h,080h,010h,082h,051h,090h	; 981b  R...1.........Q.
	defb 010h,084h,091h,080h,030h,0a2h,090h,080h,0d1h,08ah,010h,084h,030h,09bh,010h,090h	; 982b  ....0.......0...
	defb 093h,094h,010h,09ah,031h,091h,010h,090h,050h,094h,012h,091h,010h,098h,090h,090h	; 983b  ....1...P.......
	defb 0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09bh,000h,080h,000h,080h,0f3h,09fh,0f0h,09eh	; 984b  ................
	defb 0f0h,09fh,0f0h,09fh,0b0h,09fh,0f0h,09fh,0f3h,09fh,0f0h,09dh,0f0h,09fh,0f0h,09fh	; 985b  ................
	defb 0f0h,08fh,0f0h,08bh,0f3h,08fh,0b0h,08fh,0f0h,08fh,070h,08fh,0f0h,08fh,0f0h,08bh	; 986b  ..........p.....
	defb 0f0h,08fh,0f3h,08fh,0f0h,08fh,0d0h,08fh,0f0h,08fh,0f0h,08fh,070h,08fh,0f0h,08fh	; 987b  ............p...
	defb 0f3h,085h,0f0h,0c7h,0f0h,0c7h,0b0h,0c7h,0f0h,0c7h,070h,0c7h,0f0h,0c7h,0f3h,0c7h	; 988b  ..........p.....
	defb 070h,0c3h,0f0h,0e3h,0d0h,0e3h,070h,0e3h,0f0h,0e3h,0f0h,0e3h,0f0h,063h,0b0h,0e3h	; 989b  p.....p......c..
	defb 0f0h,0e1h,0f0h,0f1h,0b0h,0f1h,0f0h,071h,0f0h,0d1h,0f0h,0f1h,0d0h,071h,0f0h,0f1h	; 98ab  .......q.....q..
	defb 0f0h,0f0h,0b0h,0f8h,0f0h,0f8h,0f0h,078h,0f0h,068h,0d0h,0f8h,0f0h,078h,0f0h,0f8h	; 98bb  .......x.h...x..
	defb 070h,0f8h,050h,0ech,070h,0fch,070h,0bch,030h,0f4h,030h,0feh,030h,0feh,030h,05eh	; 98cb  p.P.p.p.0.0.0.0^
	defb 010h,0feh,010h,077h,010h,07fh,010h,0fdh,010h,0ffh,010h,0efh,010h,0ffh,010h,0bfh	; 98db  ...w............
	defb 010h,0efh,010h,0ffh,014h,0fdh,014h,0ffh,014h,0ffh,014h,0fbh,010h,0dfh,010h,0ffh	; 98eb  ................
	defb 030h,0f7h,030h,0ffh,030h,0fbh,030h,0deh,070h,0feh,070h,0f6h,070h,0beh,070h,0fch	; 98fb  0.0.0.0.p.p.p.p.
	defb 0b0h,0f4h,0f0h,0fch,0f0h,0ech,0f0h,07ch,0f0h,0fch,0f0h,03ch,0f0h,0fch,0f0h,0e8h	; 990b  .......|...<....
	defb 0f0h,079h,0b0h,0f9h,0f0h,0d9h,0d0h,079h,0f0h,0f9h,0f0h,0d9h,070h,0f9h,0f0h,0f1h	; 991b  .y.....y....p...
	defb 0f0h,0d3h,0f0h,0f2h,0f0h,0f3h,0b0h,0f3h,0f0h,0f3h,0f0h,0d3h,0d0h,0f3h,0f0h,0e3h	; 992b  ................
	defb 0f0h,067h,070h,0e7h,0f0h,0e7h,0f3h,0e6h,0f0h,0e7h,0d0h,0e7h,0f0h,0e7h,0f3h,0c6h	; 993b  .gp.............
	defb 0d0h,0cfh,0f3h,0cbh,0b0h,0cfh,0f0h,0cfh,0f0h,0cdh,0f3h,0cfh,0b0h,0cfh,0f0h,0cfh	; 994b  ................
	defb 0b0h,0cfh,0f0h,0ceh,0f0h,0cbh,0f3h,0cfh,0f0h,0cfh,0f0h,0cdh,0b0h,0cfh,0f0h,08eh	; 995b  ................
	defb 0f0h,097h,0f0h,09fh,0b0h,09fh,0f3h,09bh,070h,09fh,0f0h,09fh,0f0h,09dh,0f0h,09fh	; 996b  ........p.......
	defb 070h,09fh,0f0h,09fh,0f0h,097h,0b0h,01fh,0f0h,01fh,0f0h,01fh,0f0h,01eh,0f0h,01fh	; 997b  p...............
	defb 0f0h,09fh,070h,010h,070h,01dh,0f0h,01eh,0f0h,09fh,030h,09ch,0d0h,09eh,030h,09ch	; 998b  ..p.p.....0...0.
	defb 0f0h,09fh,0f0h,098h,070h,097h,070h,097h,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh	; 999b  ....p.p.........
	defb 0f0h,09fh,070h,090h,070h,09dh,070h,09dh,0f1h,09fh,010h,09eh,0f0h,09dh,010h,09eh	; 99ab  ..p.p.p.........
	defb 0f0h,09fh,070h,097h,070h,098h,070h,09fh,0f0h,09fh,010h,09ch,0f0h,09fh,0f0h,096h	; 99bb  ..p.p.p.........
	defb 070h,095h,070h,09bh,0f0h,09fh,010h,09ch,070h,09fh,010h,09ch,0f0h,09fh,070h,090h	; 99cb  p.p.....p.....p.
	defb 0f0h,09fh,010h,09ch,0b0h,09fh,070h,09fh,0b0h,09fh,010h,09ch,0f0h,09fh,0f0h,090h	; 99db  ......p.........
	defb 070h,09bh,0f0h,090h,0f0h,09fh,0f0h,09fh,0f2h,09fh,0f0h,09fh,0f0h,09fh,0f2h,09fh	; 99eb  p...............
	defb 0f0h,09fh,0f0h,09fh,0f2h,09fh,0f0h,09fh,0f0h,09fh,0f2h,09fh,0f0h,09fh,0f0h,09fh	; 99fb  ................
	defb 0f0h,09fh,0f0h,09fh,0f0h,09fh,0f3h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh	; 9a0b  ................
	defb 0f0h,09fh,0f4h,01fh,0f4h,01fh,0f4h,01fh,0f4h,01fh,0f4h,01fh,0f4h,01fh,0f0h,01fh	; 9a1b  ................
	defb 0f4h,01fh,0f4h,01fh,0f4h,01fh,0f4h,01fh,0f4h,01fh,0f4h,01fh,0f0h,09fh,0f0h,09fh	; 9a2b  ................
	defb 0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh	; 9a3b  ................
	defb 0f0h,08fh,0f0h,08fh,0f0h,08fh,0f0h,08fh,0f0h,087h,0f0h,087h,0f0h,087h,0f0h,083h	; 9a4b  ................
	defb 0f0h,083h,0f0h,081h,0f0h,080h,0f0h,080h,070h,080h,070h,080h,071h,080h,071h,080h	; 9a5b  ........p.p.q.q.
	defb 030h,080h,030h,080h,030h,080h,030h,080h,030h,080h,030h,080h,030h,080h,030h,086h	; 9a6b  0.0.0.0.0.0.0.0.
	defb 014h,08fh,010h,08fh,010h,086h,010h,080h,014h,0a0h,010h,080h,014h,098h,010h,098h	; 9a7b  ................
	defb 010h,080h,01ah,081h,010h,081h,010h,081h,010h,081h,010h,081h,010h,081h,010h,0c3h	; 9a8b  ................
	defb 010h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh	; 9a9b  ................
	defb 010h,0feh,010h,0feh,010h,0fch,011h,0fch,010h,0f8h,014h,0f0h,010h,0e0h,011h,0c0h	; 9aab  ................
	defb 010h,080h,010h,080h,012h,084h,010h,080h,010h,080h,012h,081h,010h,080h,010h,080h	; 9abb  ................
	defb 010h,080h,010h,080h,011h,0e0h,011h,0f0h,011h,0e0h,010h,080h,010h,0f8h,010h,080h	; 9acb  ................
	defb 010h,088h,010h,080h,010h,084h,010h,080h,010h,082h,010h,080h,010h,081h,010h,080h	; 9adb  ................
	defb 010h,081h,010h,081h,010h,081h,010h,080h,010h,081h,010h,081h,010h,080h,010h,081h	; 9aeb  ................
	defb 010h,081h,010h,081h,010h,080h,010h,082h,010h,082h,010h,082h,010h,080h,010h,082h	; 9afb  ................
	defb 010h,080h,010h,084h,010h,084h,010h,080h,010h,082h,010h,082h,010h,082h,010h,080h	; 9b0b  ................
	defb 010h,082h,010h,082h,010h,082h,010h,080h,010h,084h,010h,084h,010h,084h,010h,080h	; 9b1b  ................
	defb 010h,080h,010h,084h,010h,080h,010h,080h,010h,084h,010h,080h,010h,080h,010h,084h	; 9b2b  ................
	defb 010h,080h,010h,080h,010h,084h,010h,080h,010h,080h,010h,084h,010h,080h,010h,082h	; 9b3b  ................
	defb 010h,082h,010h,081h,011h,082h,010h,081h,011h,080h,010h,081h,011h,082h,010h,081h	; 9b4b  ................
	defb 011h,080h,010h,081h,011h,082h,010h,081h,010h,080h,010h,081h,010h,080h,010h,081h	; 9b5b  ................
	defb 011h,0f8h,010h,0ffh,010h,0bfh,010h,08fh,010h,08fh,010h,09fh,010h,083h,010h,08fh	; 9b6b  ................
	defb 010h,087h,010h,09fh,010h,087h,012h,08eh,012h,086h,012h,08eh,010h,084h,010h,08ch	; 9b7b  ................
	defb 010h,098h,010h,088h,030h,0b8h,030h,098h,030h,0f8h,030h,0f8h,030h,0f0h,030h,0f0h	; 9b8b  ....0.0.0.0.0.0.
	defb 070h,0f0h,070h,0f0h,070h,0f0h,070h,0f0h,070h,0f0h,070h,0e0h,072h,0e0h,070h,0e0h	; 9b9b  p.p.p.p.p.p.r.p.
	defb 0f0h,0e0h,0f2h,0e0h,0f0h,0e0h,0f0h,0c0h,0f0h,0c0h,0f0h,0c1h,0f2h,0c1h,0f0h,0c1h	; 9bab  ................
	defb 0f0h,0c1h,0f0h,0c1h,0f0h,0c1h,0f0h,081h,0f0h,081h,0f0h,081h,0f0h,080h,0f2h,080h	; 9bbb  ................
	defb 0f0h,080h,0f0h,080h,0f0h,09fh,011h,098h,0f0h,090h,011h,098h,070h,09ch,031h,098h	; 9bcb  ............p.1.
	defb 070h,090h,0f1h,099h,030h,090h,071h,09ch,010h,098h,0f1h,090h,030h,098h,071h,09ch	; 9bdb  p...0.q.....0.q.
	defb 0f1h,091h,030h,098h,070h,090h,0f1h,09fh,070h,080h,0f1h,080h,030h,080h,070h,080h	; 9beb  ..0.p...p...0.p.
	defb 030h,080h,0f0h,081h,030h,080h,031h,080h,0f0h,080h,070h,0e0h,0f0h,0e1h,034h,080h	; 9bfb  0...0.1...p...4.
	defb 010h,080h,010h,0e0h,010h,0e0h,0f4h,080h,0f0h,080h,0f0h,0e0h,0f0h,0e0h,0f0h,080h	; 9c0b  ................
	defb 0f4h,080h,0ffh,0e0h,0f0h,0e0h,0f0h,080h,0f4h,080h,0f0h,0e0h,0f0h,0e0h,0f4h,080h	; 9c1b  ................
	defb 0f0h,080h,0f0h,0e0h,0f0h,0e0h,0f0h,080h,0f4h,080h,0f0h,081h,0f0h,080h,0f0h,080h	; 9c2b  ................
	defb 0f0h,081h,0f0h,081h,0f0h,081h,0f0h,080h,0f0h,080h,0f0h,080h,0f0h,080h,0f0h,080h	; 9c3b  ................
	defb 0f0h,087h,0f0h,087h,0f0h,087h,0f0h,087h,0f0h,0c3h,0f0h,0c3h,0f0h,0c3h,0f4h,0c3h	; 9c4b  ................
	defb 0f0h,0e1h,0f0h,0e1h,0f0h,0e1h,0f0h,0e1h,0f4h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 9c5b  ................
	defb 074h,0f8h,070h,0f8h,070h,0f8h,070h,0f8h,030h,0fch,030h,0fch,034h,0fch,030h,0fch	; 9c6b  t.p.p.p.0.0.4.0.
	defb 010h,0f8h,010h,0f8h,010h,0f0h,010h,0f0h,010h,0e0h,010h,0e0h,010h,0c0h,010h,0c0h	; 9c7b  ................
	defb 090h,080h,010h,080h,011h,0c4h,010h,0e0h,011h,0c1h,010h,084h,070h,0c0h,030h,080h	; 9c8b  ............p.0.
	defb 010h,0e0h,010h,082h,010h,0c0h,090h,080h,010h,0c4h,010h,080h,030h,0c0h,070h,0c2h	; 9c9b  ............0.p.
	defb 070h,084h,030h,0c0h,010h,0e0h,010h,0e2h,030h,0c0h,070h,080h,030h,084h,010h,0c0h	; 9cab  p.0.....0.p.0...
	defb 030h,080h,010h,082h,030h,0c0h,010h,084h,070h,0c0h,010h,0e0h,010h,0c2h,010h,080h	; 9cbb  0...0...p.......
	defb 073h,088h,033h,080h,013h,0c0h,033h,0e2h,073h,080h,030h,088h,010h,0c1h,010h,080h	; 9ccb  s.3...3.s.0.....
	defb 033h,0c0h,073h,0e2h,033h,0c0h,013h,080h,073h,0c2h,030h,080h,010h,082h,090h,0c0h	; 9cdb  3.s.3...s.0.....
	defb 010h,084h,070h,0c0h,033h,0e0h,013h,0c2h,033h,080h,013h,0c2h,013h,080h,030h,080h	; 9ceb  ..p.3...3.....0.
	defb 010h,0e4h,010h,080h,010h,0c1h,013h,080h,033h,0c0h,033h,081h,073h,0c0h,0f3h,0e0h	; 9cfb  ........3.3.s...
	defb 0f0h,0f1h,0f0h,0f0h,030h,0e0h,0f3h,0c0h,070h,0e0h,010h,0f0h,0f3h,0c0h,0f0h,0e1h	; 9d0b  ....0...p.......
	defb 0f0h,0c0h,073h,0e0h,070h,0c0h,0f0h,0e0h,073h,0c0h,0f0h,081h,070h,0e0h,0f3h,0f8h	; 9d1b  ..s.p...s...p...
	defb 0f3h,0e1h,070h,0c0h,030h,0f0h,073h,0c0h,030h,0e0h,0f0h,0c1h,0f3h,0e0h,030h,0f0h	; 9d2b  ..p.0.s.0.....0.
	defb 070h,0e0h,033h,0e0h,0f0h,0c1h,070h,0c0h,033h,0e0h,0f0h,080h,030h,0e0h,0f3h,080h	; 9d3b  p.3...p.3...0...
	defb 0f0h,0c3h,0f0h,0e1h,073h,0f0h,010h,0e0h,0f0h,0f0h,073h,080h,010h,0c0h,0f0h,0e0h	; 9d4b  ....s.....s.....
	defb 033h,0c0h,070h,0f0h,0f0h,081h,0f3h,0c7h,0f0h,08fh,0f0h,081h,0f3h,0c1h,0f0h,0e3h	; 9d5b  3.p.............
	defb 0f0h,0c7h,0f0h,0c7h,0f3h,0c3h,0f0h,081h,0f0h,081h,0f3h,080h,0f0h,080h,070h,080h	; 9d6b  ..............p.
	defb 070h,080h,070h,080h,030h,080h,030h,080h,030h,080h,030h,080h,070h,080h,070h,080h	; 9d7b  p.p.0.0.0.0.p.p.
	defb 0f0h,080h,0f0h,081h,0f0h,081h,0f0h,083h,0f0h,0c7h,0f0h,0c7h,0f0h,0c3h,0fdh,0e1h	; 9d8b  ................
	defb 0f0h,0c1h,0f0h,0c0h,070h,0c0h,070h,080h,030h,080h,030h,080h,030h,080h,030h,080h	; 9d9b  ....p.p.0.0.0.0.
	defb 070h,080h,070h,080h,0f0h,080h,0f0h,081h,0f0h,081h,0f0h,083h,0f0h,087h,0f0h,007h	; 9dab  p.p.............
	defb 0f0h,003h,0f0h,001h,0f0h,001h,0f0h,000h,070h,000h,070h,000h,030h,000h,038h,000h	; 9dbb  ........p.p.0.8.
	defb 030h,000h,030h,000h,070h,000h,070h,000h,0f0h,000h,0f0h,001h,0f0h,001h,0f0h,003h	; 9dcb  0.0.p.p.........
	defb 0f0h,047h,0f0h,0c7h,0f0h,0c3h,0f0h,0e1h,0f0h,0c1h,0f0h,0c0h,070h,0c0h,070h,080h	; 9ddb  .G..........p.p.
	defb 030h,080h,030h,080h,0f0h,0c3h,0f0h,0c7h,0f0h,0c0h,010h,080h,0f0h,0c3h,030h,080h	; 9deb  0.0...........0.
	defb 010h,080h,010h,080h,011h,080h,011h,0c0h,011h,080h,010h,080h,010h,080h,030h,080h	; 9dfb  ..............0.
	defb 010h,080h,010h,080h,010h,080h,010h,0c0h,030h,0a0h,073h,0b0h,0d3h,090h,0b3h,088h	; 9e0b  ........0.s.....
	defb 013h,089h,013h,089h,013h,089h,013h,089h,013h,089h,013h,089h,0f3h,0f9h,0f3h,0f9h	; 9e1b  ................
	defb 010h,080h,010h,080h,010h,080h,030h,080h,030h,080h,030h,080h,070h,080h,070h,080h	; 9e2b  ......0.0.0.p.p.
	defb 0f0h,080h,0f0h,081h,0f0h,083h,0f0h,08fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh	; 9e3b  ................
	defb 0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh	; 9e4b  ................
	defb 0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh	; 9e5b  ................
	defb 0f0h,09fh,010h,000h,010h,002h,010h,010h,014h,0ffh,014h,0ffh,014h,0ffh,010h,0ffh	; 9e6b  ................
	defb 010h,000h,0f0h,09fh,010h,000h,010h,002h,010h,010h,014h,0ffh,014h,0ffh,014h,0ffh	; 9e7b  ................
	defb 010h,0fbh,010h,0f1h,010h,0f1h,010h,0f1h,010h,0f1h,010h,0e3h,010h,0e3h,010h,0c7h	; 9e8b  ................
	defb 010h,0c7h,010h,087h,010h,09fh,012h,080h,012h,080h,012h,080h,070h,0f8h,0f0h,0e0h	; 9e9b  ............p...
	defb 0f0h,0e3h,0f0h,0e3h,0f0h,0e3h,0f0h,0e3h,0f0h,0e3h,0f0h,0e3h,0f0h,0e1h,0f0h,0a1h	; 9eab  ................
	defb 0f0h,090h,0f0h,090h,070h,088h,070h,084h,030h,084h,030h,082h,010h,081h,014h,081h	; 9ebb  ....p.p.0.0.....
	defb 010h,081h,010h,081h,011h,082h,010h,081h,011h,082h,010h,081h,010h,081h,010h,081h	; 9ecb  ................
	defb 010h,0c1h,010h,081h,010h,081h,011h,082h,010h,081h,011h,082h,010h,0c1h,010h,081h	; 9edb  ................
	defb 011h,082h,010h,081h,014h,082h,010h,082h,010h,081h,011h,082h,010h,081h,010h,081h	; 9eeb  ................
	defb 010h,082h,014h,082h,010h,081h,010h,082h,010h,082h,011h,084h,010h,082h,010h,084h	; 9efb  ................
	defb 010h,088h,010h,088h,010h,084h,010h,082h,010h,082h,010h,081h,010h,081h,010h,081h	; 9f0b  ................
	defb 010h,081h,010h,081h,014h,081h,010h,081h,010h,081h,010h,081h,010h,080h,010h,0f1h	; 9f1b  ................
	defb 014h,0f1h,010h,0f1h,010h,0f1h,010h,0f1h,010h,0e1h,010h,0e1h,010h,0c1h,010h,0c1h	; 9f2b  ................
	defb 010h,081h,010h,081h,010h,081h,0b1h,081h,0f0h,0c3h,0feh,0f7h,0f0h,083h,0f0h,083h	; 9f3b  ................
	defb 0f0h,083h,011h,080h,011h,080h,0f0h,083h,0f0h,083h,011h,080h,011h,080h,0f0h,083h	; 9f4b  ................
	defb 0f0h,083h,011h,080h,011h,080h,0f0h,083h,0f0h,083h,011h,080h,011h,080h,0f0h,083h	; 9f5b  ................
	defb 0f0h,083h,011h,080h,011h,080h,0f0h,083h,0f0h,083h,011h,080h,011h,080h,0f0h,083h	; 9f6b  ................
	defb 0f0h,083h,011h,080h,011h,080h,0f0h,083h,0f0h,083h,011h,080h,011h,080h,0f0h,087h	; 9f7b  ................
	defb 0f0h,087h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,0f0h,087h,0f0h,087h	; 9f8b  ................
	defb 0f0h,087h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,0f0h,087h,0f0h,087h	; 9f9b  ................
	defb 0f0h,087h,0f0h,087h,0f0h,087h,0f0h,087h,0f0h,087h,0f0h,087h,0f0h,087h,0f0h,087h	; 9fab  ................
	defb 0f0h,087h,010h,080h,015h,080h,010h,080h,010h,080h,010h,080h,010h,090h,010h,090h	; 9fbb  ................
	defb 013h,088h,013h,088h,010h,084h,013h,084h,010h,082h,013h,082h,010h,081h,013h,081h	; 9fcb  ................
	defb 010h,081h,010h,081h,013h,081h,010h,081h,013h,081h,010h,081h,013h,081h,010h,081h	; 9fdb  ................
	defb 013h,082h,010h,082h,010h,082h,010h,082h,010h,082h,010h,082h,011h,081h,011h,081h	; 9feb  ................
	defb 010h,082h,010h,082h,010h,081h,010h,081h,010h,081h,010h,081h,010h,081h,010h,082h	; 9ffb  ................
	defb 010h,084h,010h,084h,010h,082h,014h,082h,010h,082h,010h,081h,010h,081h,010h,081h	; a00b  ................
	defb 010h,081h,010h,081h,012h,082h,010h,081h,010h,082h,010h,082h,012h,081h,010h,081h	; a01b  ................
	defb 010h,082h,010h,081h,010h,081h,010h,081h,010h,081h,010h,082h,010h,082h,010h,084h	; a02b  ................
	defb 010h,084h,030h,088h,072h,088h,030h,088h,010h,090h,010h,08ch,032h,083h,0f0h,080h	; a03b  ..0.r.0.....2...
	defb 070h,080h,030h,080h,010h,080h,010h,080h,031h,082h,071h,087h,0d1h,08dh,091h,088h	; a04b  p.0.....1.q.....
	defb 010h,080h,010h,080h,031h,082h,071h,087h,0d1h,08dh,091h,088h,010h,080h,010h,080h	; a05b  ....1.q.........
	defb 031h,082h,071h,087h,0d1h,08dh,091h,088h,010h,080h,010h,080h,031h,082h,071h,087h	; a06b  1.q.........1.q.
	defb 0d1h,08dh,091h,088h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,011h,084h	; a07b  ................
	defb 010h,080h,010h,091h,010h,081h,010h,081h,010h,0f9h,010h,0fdh,010h,0fdh,010h,09dh	; a08b  ................
	defb 010h,09dh,010h,09dh,010h,08fh,010h,08fh,010h,08fh,010h,08eh,010h,09eh,010h,08fh	; a09b  ................
	defb 010h,087h,011h,08eh,010h,087h,010h,08eh,014h,086h,010h,083h,010h,086h,010h,083h	; a0ab  ................
	defb 010h,081h,014h,082h,010h,082h,010h,082h,010h,084h,014h,082h,010h,084h,010h,082h	; a0bb  ................
	defb 010h,086h,014h,083h,010h,086h,010h,087h,010h,08eh,010h,087h,014h,08eh,010h,086h	; a0cb  ................
	defb 010h,083h,010h,083h,014h,083h,010h,083h,010h,080h,014h,080h,010h,088h,010h,080h	; a0db  ................
	defb 010h,0feh,010h,0feh,010h,0feh,010h,0feh,010h,0feh,012h,084h,012h,084h,010h,0feh	; a0eb  ................
	defb 010h,0feh,010h,0feh,010h,0feh,012h,084h,012h,084h,010h,0feh,010h,0feh,012h,084h	; a0fb  ................
	defb 010h,0ffh,010h,0ffh,010h,0ffh,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a10b  ................
	defb 010h,080h,010h,080h,010h,0c0h,010h,0c0h,010h,0a0h,010h,0a0h,010h,090h,010h,090h	; a11b  ................
	defb 010h,088h,010h,088h,010h,084h,014h,084h,010h,082h,010h,082h,010h,081h,010h,081h	; a12b  ................
	defb 010h,081h,010h,081h,010h,0c1h,010h,0c1h,010h,0a0h,010h,0a0h,010h,090h,010h,090h	; a13b  ................
	defb 010h,088h,010h,088h,010h,084h,010h,084h,010h,082h,010h,082h,010h,081h,010h,081h	; a14b  ................
	defb 010h,081h,010h,081h,010h,0c1h,014h,0c1h,010h,0a0h,010h,0a0h,010h,090h,010h,090h	; a15b  ................
	defb 010h,088h,010h,088h,010h,084h,010h,084h,010h,082h,010h,082h,010h,082h,010h,081h	; a16b  ................
	defb 010h,081h,010h,081h,010h,081h,010h,081h,014h,081h,010h,082h,010h,082h,010h,082h	; a17b  ................
	defb 010h,084h,010h,084h,010h,088h,010h,088h,010h,090h,010h,090h,010h,0a0h,010h,0a0h	; a18b  ................
	defb 010h,0c0h,010h,0c0h,012h,0c0h,010h,0c0h,010h,0c0h,010h,080h,070h,080h,010h,080h	; a19b  ............p...
	defb 010h,080h,010h,080h,010h,080h,012h,088h,010h,080h,010h,080h,010h,080h,010h,080h	; a1ab  ................
	defb 010h,080h,012h,081h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a1bb  ................
	defb 030h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,092h,080h,010h,080h	; a1cb  0...............
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,052h,080h,010h,080h,010h,080h	; a1db  ..........R.....
	defb 010h,080h,010h,080h,030h,080h,010h,080h,010h,080h,010h,080h,010h,080h,052h,080h	; a1eb  ....0.........R.
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,092h,080h,010h,080h	; a1fb  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,030h,080h,010h,080h,010h,080h	; a20b  ..........0.....
	defb 010h,080h,010h,080h,010h,080h,010h,080h,012h,081h,010h,080h,010h,080h,010h,080h	; a21b  ................
	defb 010h,080h,010h,080h,010h,080h,012h,084h,010h,080h,010h,080h,010h,080h,010h,080h	; a22b  ................
	defb 092h,080h,010h,080h,010h,080h,010h,080h,010h,080h,012h,081h,010h,080h,010h,080h	; a23b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,012h,090h,010h,080h,012h,088h	; a24b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a25b  ................
	defb 010h,080h,010h,080h,010h,080h,092h,080h,010h,080h,010h,080h,010h,080h,092h,080h	; a26b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a27b  ................
	defb 010h,0e0h,010h,0e0h,013h,0e0h,010h,0e0h,013h,0e0h,010h,0e0h,010h,0e0h,013h,0e0h	; a28b  ................
	defb 010h,0e0h,013h,0e0h,010h,0e0h,013h,0e0h,010h,0e0h,010h,0e0h,010h,0e0h,010h,0e0h	; a29b  ................
	defb 010h,080h,010h,0a0h,010h,080h,01bh,0f8h,010h,0f8h,010h,0f8h,010h,0f8h,010h,0f8h	; a2ab  ................
	defb 010h,0f8h,010h,080h,010h,080h,010h,080h,010h,080h,0f0h,083h,0f0h,083h,0f0h,083h	; a2bb  ................
	defb 010h,080h,010h,0c0h,011h,080h,010h,0c0h,011h,080h,010h,0c0h,011h,080h,010h,0c0h	; a2cb  ................
	defb 011h,080h,010h,0c0h,011h,080h,010h,0c0h,011h,080h,010h,0c0h,011h,080h,010h,0c0h	; a2db  ................
	defb 0f1h,080h,0f0h,0c0h,0f0h,0c0h,0f0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0f0h,0c0h	; a2eb  ................
	defb 0f0h,0c0h,0f0h,0e0h,0f0h,0e0h,0f0h,0f0h,0f0h,0f8h,0f0h,0f8h,0f0h,0f0h,0f0h,0e0h	; a2fb  ................
	defb 070h,0c0h,070h,0c0h,030h,0c0h,030h,0e0h,030h,0e0h,030h,0e0h,030h,0f0h,010h,0f0h	; a30b  p.p.0.0.0.0.0...
	defb 010h,0f8h,010h,0f8h,010h,0f0h,010h,0f0h,010h,0e0h,010h,0e0h,010h,060h,010h,040h	; a31b  .............`.@
	defb 010h,040h,010h,040h,010h,000h,010h,000h,015h,000h,010h,000h,010h,000h,010h,000h	; a32b  .@.@............
	defb 030h,040h,030h,040h,030h,040h,030h,040h,030h,0c0h,030h,0c0h,070h,0e0h,070h,0e0h	; a33b  0@0@0@0@0.0.p.p.
	defb 070h,0e0h,070h,0e0h,070h,0e0h,070h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,0f8h	; a34b  p.p.p.p.........
	defb 0f0h,0f1h,0f0h,0f1h,0f0h,0f1h,0f0h,0e3h,0f0h,0e3h,0f0h,0e3h,0f0h,0e3h,0f0h,0c7h	; a35b  ................
	defb 0f0h,0cfh,0f0h,0cfh,0f0h,0cfh,0f0h,08fh,0f0h,09fh,0f0h,09fh,0f0h,08fh,0f0h,087h	; a36b  ................
	defb 0f1h,0c7h,0f0h,0c7h,0f0h,0c3h,0f1h,0e3h,0f0h,0e1h,0f1h,0f1h,0f0h,0f0h,0f1h,0f8h	; a37b  ................
	defb 0f0h,0f8h,0f0h,0f8h,070h,0f8h,071h,0fch,070h,0fch,030h,0fch,031h,0feh,030h,0feh	; a38b  ....p.q.p.0.1.0.
	defb 030h,0feh,010h,0feh,011h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh	; a39b  0...............
	defb 030h,0ffh,030h,0ffh,030h,0ffh,030h,0ffh,030h,0feh,030h,0feh,030h,0feh,070h,0feh	; a3ab  0.0.0.0.0.0.0.p.
	defb 070h,0fch,070h,0fch,070h,0fch,070h,0fch,070h,0f8h,070h,0f8h,0f3h,0f8h,0f0h,0f8h	; a3bb  p.p.p.p.p.p.....
	defb 070h,0f0h,073h,0f0h,070h,0f0h,073h,0f0h,030h,0e0h,033h,0e0h,030h,0e0h,033h,0e0h	; a3cb  p.s.p.s.0.3.0.3.
	defb 030h,0c0h,013h,0c0h,013h,0c0h,013h,0c0h,013h,080h,013h,080h,013h,080h,013h,080h	; a3db  0...............
	defb 013h,080h,013h,080h,013h,080h,013h,091h,093h,090h,0b3h,0c8h,073h,0f8h,073h,0fch	; a3eb  ............s.s.
	defb 073h,0fch,073h,0fch,073h,0fch,073h,0fch,073h,0fch,073h,0fch,070h,0fch,070h,0fch	; a3fb  s.s.s.s.s.s.p.p.
	defb 0f0h,0f8h,0f0h,0f8h,0f3h,0f8h,0f3h,0f1h,0f3h,0f1h,0f3h,0f1h,0f3h,0e0h,0f3h,0e0h	; a40b  ................
	defb 073h,0c0h,070h,0c0h,030h,080h,030h,080h,013h,089h,013h,089h,013h,089h,013h,089h	; a41b  s.p.0.0.........
	defb 010h,080h,010h,080h,010h,089h,013h,089h,013h,089h,013h,089h,010h,080h,010h,080h	; a42b  ................
	defb 010h,080h,010h,080h,090h,088h,090h,088h,094h,088h,090h,088h,010h,080h,010h,080h	; a43b  ................
	defb 010h,080h,014h,080h,013h,080h,010h,091h,014h,091h,010h,091h,013h,091h,010h,080h	; a44b  ................
	defb 014h,080h,010h,080h,013h,080h,010h,080h,014h,080h,013h,091h,010h,091h,010h,091h	; a45b  ................
	defb 010h,091h,014h,080h,010h,080h,013h,080h,010h,080h,014h,080h,090h,088h,093h,088h	; a46b  ................
	defb 090h,088h,094h,088h,090h,088h,013h,080h,010h,080h,014h,080h,010h,080h,090h,090h	; a47b  ................
	defb 090h,090h,091h,090h,092h,090h,093h,090h,014h,080h,013h,080h,012h,080h,011h,080h	; a48b  ................
	defb 011h,080h,012h,080h,093h,088h,094h,088h,094h,088h,093h,088h,092h,088h,011h,080h	; a49b  ................
	defb 010h,0c0h,010h,0c0h,030h,0e0h,030h,0f0h,030h,0f8h,031h,0f8h,070h,0fch,070h,0fch	; a4ab  ....0.0.0.1.p.p.
	defb 071h,0fch,030h,0f8h,030h,0f8h,030h,0f0h,030h,0e0h,010h,0c0h,010h,080h,013h,080h	; a4bb  q.0.0.0.0.......
	defb 0f0h,080h,0f2h,081h,0f0h,081h,0f0h,081h,0f0h,080h,012h,080h,010h,080h,010h,080h	; a4cb  ................
	defb 090h,083h,0d0h,087h,0d1h,087h,0d0h,087h,090h,083h,010h,080h,010h,080h,010h,080h	; a4db  ................
	defb 010h,080h,010h,080h,010h,080h,010h,08eh,010h,09fh,012h,09fh,010h,09fh,010h,08eh	; a4eb  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,0c0h,010h,0e0h,012h,0e0h	; a4fb  ................
	defb 010h,0e0h,010h,0c0h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a50b  ................
	defb 010h,080h,011h,084h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a51b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,088h,010h,08ch	; a52b  ................
	defb 014h,08eh,090h,09ch,0d4h,08fh,070h,087h,0b0h,08fh,0f0h,08fh,0f0h,08eh,070h,09fh	; a53b  ......p.......p.
	defb 050h,09eh,010h,094h,013h,090h,013h,090h,013h,090h,033h,098h,0d3h,097h,013h,090h	; a54b  P.........3.....
	defb 013h,090h,013h,090h,033h,098h,0d3h,097h,013h,090h,013h,090h,013h,090h,033h,098h	; a55b  ....3.........3.
	defb 0d3h,097h,013h,090h,013h,090h,013h,090h,033h,098h,0d3h,097h,013h,090h,013h,090h	; a56b  ........3.......
	defb 013h,090h,033h,098h,0d3h,097h,013h,090h,013h,090h,013h,090h,033h,098h,0d3h,097h	; a57b  ..3.........3...
	defb 013h,090h,013h,090h,013h,090h,033h,098h,0d3h,097h,013h,090h,013h,090h,013h,090h	; a58b  ......3.........
	defb 033h,098h,0d3h,097h,013h,090h,013h,090h,013h,090h,033h,098h,0d3h,097h,013h,090h	; a59b  3.........3.....
	defb 013h,090h,013h,090h,033h,08ch,0d3h,08bh,013h,084h,013h,084h,013h,082h,013h,083h	; a5ab  ....3...........
	defb 0f3h,081h,093h,080h,073h,080h,053h,080h,033h,080h,013h,080h,013h,080h,013h,080h	; a5bb  ....s.S.3.......
	defb 013h,080h,013h,080h,053h,080h,013h,080h,013h,080h,010h,080h,010h,080h,010h,080h	; a5cb  ....S...........
	defb 010h,080h,010h,080h,030h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a5db  ....0...........
	defb 010h,080h,010h,080h,010h,000h,030h,000h,010h,000h,010h,000h,016h,000h,010h,000h	; a5eb  ......0.........
	defb 010h,000h,030h,000h,010h,000h,010h,000h,010h,000h,010h,080h,010h,080h,010h,080h	; a5fb  ..0.............
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a60b  ................
	defb 050h,080h,010h,080h,011h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a61b  P...............
	defb 010h,080h,011h,080h,010h,080h,010h,080h,031h,080h,010h,080h,010h,080h,010h,080h	; a62b  ........1.......
	defb 011h,080h,010h,080h,010h,080h,010h,080h,011h,080h,010h,080h,010h,080h,011h,080h	; a63b  ................
	defb 010h,080h,010h,080h,011h,080h,010h,080h,010h,080h,010h,080h,011h,080h,010h,080h	; a64b  ................
	defb 010h,080h,010h,080h,011h,080h,010h,080h,010h,080h,010h,080h,050h,080h,010h,080h	; a65b  ............P...
	defb 010h,080h,010h,080h,03dh,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h	; a66b  ....=.0.0.0.0.0.
	defb 030h,0c0h,030h,0c0h,030h,0c0h,070h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h	; a67b  0.0.0.p.0.0.0.0.
	defb 030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,0b0h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h	; a68b  0.0.0.0...0.0.0.
	defb 030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,0b0h,0c0h	; a69b  0.0.0.0.0.0.0...
	defb 010h,080h,010h,081h,010h,080h,010h,080h,030h,080h,010h,080h,010h,080h,010h,080h	; a6ab  ........0.......
	defb 010h,080h,010h,080h,010h,081h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a6bb  ................
	defb 013h,080h,053h,080h,013h,080h,010h,080h,013h,080h,010h,080h,013h,080h,010h,080h	; a6cb  ..S.............
	defb 013h,080h,010h,080h,093h,080h,010h,080h,013h,080h,010h,080h,013h,080h,010h,080h	; a6db  ................
	defb 013h,080h,010h,0c0h,013h,0d8h,010h,0b5h,013h,083h,010h,081h,013h,087h,010h,086h	; a6eb  ................
	defb 013h,084h,010h,084h,010h,088h,010h,088h,010h,090h,010h,090h,010h,098h,010h,090h	; a6fb  ................
	defb 010h,088h,010h,088h,013h,08ch,010h,082h,014h,081h,014h,081h,014h,081h,014h,081h	; a70b  ................
	defb 014h,081h,014h,081h,010h,082h,010h,082h,010h,084h,010h,084h,010h,082h,010h,081h	; a71b  ................
	defb 090h,083h,014h,087h,010h,080h,010h,080h,014h,086h,014h,082h,010h,0deh,010h,0c4h	; a72b  ................
	defb 010h,0fch,010h,088h,010h,090h,010h,098h,010h,088h,014h,088h,010h,084h,010h,084h	; a73b  ................
	defb 010h,088h,010h,088h,014h,088h,010h,090h,010h,090h,030h,0a0h,030h,0a0h,054h,0a0h	; a74b  ..........0.0.T.
	defb 050h,0a0h,090h,0c0h,090h,0c0h,090h,080h,094h,080h,090h,080h,050h,080h,050h,080h	; a75b  P...........P.P.
	defb 030h,080h,030h,080h,030h,080h,010h,080h,010h,080h,054h,080h,010h,080h,010h,080h	; a76b  0.0.0.....T.....
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,032h,080h,010h,080h,010h,080h	; a77b  ..........2.....
	defb 010h,080h,032h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a78b  ..2.............
	defb 010h,080h,010h,080h,010h,080h,010h,080h,054h,080h,010h,080h,010h,080h,010h,080h	; a79b  ........T.......
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,014h,080h	; a7ab  ................
	defb 014h,080h,014h,080h,014h,082h,014h,080h,014h,080h,014h,080h,054h,080h,010h,080h	; a7bb  ............T...
	defb 010h,080h,010h,080h,010h,080h,013h,080h,033h,080h,013h,080h,013h,080h,013h,080h	; a7cb  ........3.......
	defb 013h,080h,013h,080h,013h,080h,013h,080h,053h,080h,014h,080h,013h,080h,014h,080h	; a7db  ........S.......
	defb 010h,080h,010h,080h,012h,080h,010h,080h,012h,080h,010h,080h,012h,080h,010h,080h	; a7eb  ................
	defb 012h,080h,010h,081h,012h,080h,010h,080h,012h,080h,010h,080h,012h,080h,010h,080h	; a7fb  ................
	defb 012h,080h,030h,080h,012h,080h,010h,080h,012h,080h,010h,080h,012h,0a0h,010h,088h	; a80b  ..0.............
	defb 012h,082h,090h,080h,092h,080h,090h,080h,092h,080h,090h,080h,092h,080h,090h,080h	; a81b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,084h,010h,088h	; a82b  ................
	defb 010h,090h,010h,090h,011h,088h,010h,084h,011h,082h,010h,081h,011h,081h,010h,081h	; a83b  ................
	defb 011h,082h,010h,086h,011h,08eh,090h,09fh,091h,0bfh,090h,0bfh,091h,0bfh,090h,0bfh	; a84b  ................
	defb 011h,09fh,010h,09fh,010h,08eh,010h,080h,010h,080h,010h,080h,010h,080h,0b0h,0aah	; a85b  ................
	defb 010h,080h,050h,0d5h,010h,080h,0b0h,0aah,010h,080h,050h,0d5h,010h,080h,010h,080h	; a86b  ..P.......P.....
	defb 010h,080h,010h,080h,0b0h,0aah,0b1h,0aah,0b1h,0aah,0b1h,0aah,0b1h,0aah,0b1h,0aah	; a87b  ................
	defb 0b1h,0aah,0b1h,0aah,0b1h,0aah,0b1h,0aah,0b1h,0aah,0b0h,0aah,0b0h,0aah,0b0h,0aah	; a88b  ................
	defb 0b0h,0aah,0b0h,0aah,0b0h,0aah,0b0h,0aah,0b0h,0aah,0b0h,0aah,0b0h,0aah,0b0h,0aah	; a89b  ................
	defb 010h,080h,010h,080h,010h,080h,011h,080h,012h,080h,013h,080h,014h,080h,011h,080h	; a8ab  ................
	defb 012h,080h,013h,080h,014h,080h,011h,080h,012h,080h,013h,080h,014h,080h,010h,080h	; a8bb  ................
	defb 010h,080h,010h,0feh,010h,081h,090h,080h,010h,081h,010h,0feh,010h,080h,0f0h,083h	; a8cb  ................
	defb 010h,084h,010h,088h,010h,084h,0f0h,083h,010h,080h,010h,080h,010h,086h,010h,086h	; a8db  ................
	defb 030h,080h,070h,0c0h,0f0h,0e0h,070h,0c0h,030h,0e0h,030h,0f0h,070h,0e0h,070h,0c0h	; a8eb  0.p...p.0.0.p.p.
	defb 0f0h,0e0h,0f0h,0f0h,0f0h,0e1h,0f0h,0c1h,0f0h,0e3h,0f0h,0f3h,0f0h,0f9h,0f0h,0fdh	; a8fb  ................
	defb 0f0h,084h,0f0h,082h,070h,080h,070h,082h,030h,080h,030h,084h,010h,080h,010h,088h	; a90b  ....p.p.0.0.....
	defb 010h,080h,010h,080h,010h,0a8h,090h,0bah,090h,083h,010h,080h,050h,081h,0d0h,081h	; a91b  ............P...
	defb 010h,080h,010h,0a0h,010h,0e0h,010h,08ah,010h,08eh,0b0h,080h,0f0h,0a8h,010h,0b8h	; a92b  ................
	defb 010h,080h,010h,08ah,010h,08eh,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a93b  ................
	defb 010h,080h,010h,086h,010h,086h,010h,086h,010h,086h,010h,086h,010h,086h,010h,086h	; a94b  ................
	defb 010h,086h,010h,086h,010h,086h,010h,086h,050h,0a6h,090h,096h,010h,08fh,010h,086h	; a95b  ........P.......
	defb 010h,080h,010h,080h,010h,080h,010h,080h,014h,080h,014h,080h,014h,080h,014h,082h	; a96b  ................
	defb 014h,080h,094h,08ah,014h,080h,014h,082h,014h,080h,014h,080h,014h,080h,014h,080h	; a97b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,0f0h,0f9h,010h,080h	; a98b  ................
	defb 010h,080h,010h,080h,090h,0ffh,010h,080h,010h,080h,010h,080h,010h,080h,0f0h,0f9h	; a99b  ................
	defb 010h,080h,010h,080h,010h,080h,090h,0ffh,010h,080h,010h,080h,010h,080h,030h,0ffh	; a9ab  ..............0.
	defb 010h,080h,010h,080h,010h,080h,0f0h,0f3h,010h,080h,010h,080h,010h,080h,0f0h,0f9h	; a9bb  ................
	defb 010h,080h,010h,080h,030h,080h,050h,080h,090h,080h,010h,081h,010h,082h,010h,084h	; a9cb  ....0.P.........
	defb 010h,088h,010h,090h,010h,090h,010h,088h,010h,088h,010h,084h,010h,084h,010h,082h	; a9db  ................
	defb 010h,082h,010h,081h,010h,081h,090h,0a0h,090h,0a0h,050h,090h,050h,090h,010h,088h	; a9eb  ..........P.P...
	defb 010h,088h,010h,084h,010h,084h,010h,082h,010h,082h,010h,081h,010h,081h,090h,080h	; a9fb  ................
	defb 090h,080h,050h,080h,050h,080h,090h,080h,090h,080h,010h,081h,010h,081h,010h,082h	; aa0b  ..P.P...........
	defb 010h,082h,010h,084h,010h,084h,010h,088h,010h,088h,010h,090h,010h,090h,010h,0a0h	; aa1b  ................
	defb 010h,0a0h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,090h,0a0h,0d0h,0bfh	; aa2b  ................
	defb 010h,0a0h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; aa3b  ................
	defb 090h,0a1h,050h,0b0h,050h,0a8h,050h,0a4h,090h,0a3h,010h,080h,010h,080h,010h,080h	; aa4b  ..P.P.P.........
	defb 010h,080h,010h,080h,010h,080h,090h,090h,050h,0a0h,050h,0a0h,050h,0a6h,090h,099h	; aa5b  ........P.P.P...
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,090h,010h,090h,010h,090h	; aa6b  ................
	defb 010h,090h,010h,090h,0d0h,093h,050h,092h,050h,09eh,050h,080h,050h,080h,0d0h,083h	; aa7b  ......P.P.P.P...
	defb 010h,082h,0d0h,083h,050h,080h,050h,080h,050h,080h,0d0h,08fh,010h,080h,010h,080h	; aa8b  ....P.P.P.......
	defb 010h,0ffh,010h,081h,010h,081h,010h,081h,010h,08fh,010h,088h,010h,088h,010h,08fh	; aa9b  ................
	defb 010h,081h,010h,081h,010h,081h,010h,081h,010h,080h,0f0h,0b3h,010h,080h,010h,080h	; aaab  ................
	defb 010h,080h,010h,080h,010h,081h,010h,080h,010h,0a1h,010h,080h,010h,084h,010h,080h	; aabb  ................
	defb 010h,080h,010h,080h,010h,080h,014h,080h,014h,080h,014h,080h,014h,080h,014h,091h	; aacb  ................
	defb 014h,091h,014h,091h,014h,091h,014h,091h,014h,091h,014h,091h,014h,091h,014h,091h	; aadb  ................
	defb 014h,091h,014h,091h,014h,091h,014h,091h,014h,091h,014h,091h,014h,091h,014h,091h	; aaeb  ................
	defb 034h,092h,034h,092h,034h,092h,034h,092h,034h,092h,034h,092h,054h,092h,054h,092h	; aafb  4.4.4.4.4.4.T.T.
	defb 094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,014h,080h	; ab0b  ................
	defb 094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h	; ab1b  ................
	defb 094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h	; ab2b  ................
	defb 094h,0a4h,090h,0a4h,050h,0a4h,010h,0a2h,010h,091h,0d0h,090h,010h,088h,010h,086h	; ab3b  ....P...........
	defb 0d0h,081h,010h,080h,010h,080h,010h,080h,010h,086h,010h,08fh,090h,099h,0d0h,0bfh	; ab4b  ................
	defb 0d0h,0bfh,010h,080h,010h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; ab5b  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,084h,013h,080h	; ab6b  ................
	defb 013h,084h,013h,080h,013h,084h,013h,080h,013h,084h,013h,080h,013h,080h,013h,080h	; ab7b  ................
	defb 013h,080h,014h,080h,013h,080h,054h,080h,093h,080h,014h,081h,093h,080h,054h,080h	; ab8b  ......T.......T.
	defb 093h,080h,014h,081h,093h,080h,054h,080h,093h,080h,014h,081h,093h,080h,054h,080h	; ab9b  ......T.......T.
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,0e1h,010h,09ah	; abab  ................
	defb 010h,08eh,010h,091h,090h,0a0h,090h,0a0h,010h,091h,010h,08eh,010h,080h,010h,080h	; abbb  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,090h,010h,080h,010h,090h,010h,080h	; abcb  ................
	defb 012h,088h,012h,080h,092h,084h,012h,080h,012h,080h,052h,080h,012h,082h,012h,080h	; abdb  ..........R.....
	defb 010h,082h,010h,084h,010h,084h,010h,082h,010h,082h,010h,082h,010h,084h,010h,088h	; abeb  ................
	defb 010h,088h,010h,088h,010h,084h,010h,082h,010h,081h,010h,081h,010h,081h,010h,082h	; abfb  ................
	defb 010h,084h,010h,088h,010h,090h,010h,090h,010h,090h,010h,090h,010h,088h,010h,084h	; ac0b  ................
	defb 010h,082h,010h,081h,090h,080h,050h,080h,050h,080h,050h,080h,050h,080h,010h,080h	; ac1b  ......P.P.P.P...
	defb 010h,080h,012h,080h,014h,080h,012h,080h,014h,080h,012h,084h,014h,080h,012h,080h	; ac2b  ................
	defb 014h,080h,012h,080h,014h,080h,012h,080h,014h,080h,012h,080h,014h,080h,012h,080h	; ac3b  ................
	defb 010h,080h,010h,080h,010h,091h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; ac4b  ................
	defb 010h,080h,010h,088h,010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,08ah	; ac5b  ................
	defb 010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,08ah	; ac6b  ................
	defb 010h,08ah,010h,089h,010h,089h,010h,086h,010h,080h,010h,080h,010h,080h,010h,080h	; ac7b  ................
	defb 010h,080h,010h,080h,014h,084h,013h,082h,014h,080h,013h,080h,014h,080h,013h,080h	; ac8b  ................
	defb 013h,080h,054h,080h,054h,080h,093h,080h,014h,080h,013h,080h,014h,084h,013h,080h	; ac9b  ..T.T...........
	defb 011h,080h,012h,080h,011h,080h,012h,0a0h,011h,080h,012h,080h,011h,080h,012h,089h	; acab  ................
	defb 011h,080h,052h,080h,011h,080h,012h,081h,011h,081h,012h,081h,011h,080h,012h,080h	; acbb  ..R.............
	defb 014h,090h,013h,090h,014h,088h,013h,084h,014h,082h,013h,081h,014h,080h,013h,080h	; accb  ................
	defb 014h,082h,013h,080h,014h,082h,013h,081h,014h,080h,013h,080h,014h,080h,013h,080h	; acdb  ................
	defb 011h,084h,012h,084h,011h,080h,012h,084h,011h,088h,012h,080h,011h,080h,092h,080h	; aceb  ................
	defb 091h,080h,092h,080h,011h,080h,092h,080h,091h,080h,092h,080h,011h,080h,012h,080h	; acfb  ................
	defb 012h,080h,014h,080h,012h,090h,014h,088h,012h,084h,094h,080h,012h,081h,094h,080h	; ad0b  ................
	defb 092h,080h,014h,080h,012h,081h,014h,081h,012h,080h,014h,080h,012h,080h,014h,080h	; ad1b  ................
	defb 011h,090h,013h,090h,011h,090h,013h,090h,011h,084h,013h,081h,051h,080h,013h,080h	; ad2b  ............Q...
	defb 011h,080h,013h,082h,011h,082h,013h,082h,011h,082h,013h,080h,011h,082h,013h,082h	; ad3b  ................
	defb 011h,080h,014h,090h,011h,090h,014h,080h,011h,084h,0d4h,080h,031h,080h,034h,080h	; ad4b  ............1.4.
	defb 011h,080h,014h,080h,031h,080h,014h,080h,091h,080h,014h,080h,011h,081h,014h,080h	; ad5b  ....1...........
	defb 010h,080h,090h,09fh,050h,0a0h,050h,0a2h,050h,0a2h,090h,09eh,010h,080h,090h,09fh	; ad6b  ....P.P.P.......
	defb 050h,0a0h,050h,0a0h,050h,0a0h,090h,09fh,010h,080h,0d0h,0bfh,010h,0a0h,010h,0a0h	; ad7b  P.P.P...........
	defb 010h,0a0h,010h,0a0h,010h,080h,0d0h,08fh,010h,090h,010h,0a0h,010h,090h,0d0h,08fh	; ad8b  ................
	defb 010h,080h,0d0h,0bfh,050h,0a4h,050h,0a4h,050h,0a4h,050h,0a0h,010h,080h,0d0h,0bfh	; ad9b  ....P.P.P.P.....
	defb 010h,0a0h,010h,0a0h,010h,0a0h,010h,0a0h,010h,080h,0d0h,0bfh,010h,0a0h,010h,0a0h	; adab  ................
	defb 010h,0a0h,010h,0a0h,010h,080h,050h,0a0h,050h,0a0h,0d0h,0bfh,050h,0a0h,050h,0a0h	; adbb  ......P.P...P.P.
	defb 010h,080h,0d0h,09fh,010h,0a0h,010h,0a0h,010h,0a0h,0d0h,09fh,010h,080h,090h,091h	; adcb  ................
	defb 050h,0a2h,050h,0a4h,050h,0a4h,090h,099h,010h,080h,010h,080h,010h,080h,010h,080h	; addb  P.P.P...........
	defb 012h,080h,013h,080h,012h,080h,013h,080h,012h,080h,013h,080h,012h,080h,013h,084h	; adeb  ................
	defb 012h,080h,013h,084h,012h,084h,093h,084h,012h,080h,093h,080h,092h,080h,093h,080h	; adfb  ................
	defb 013h,080h,014h,080h,093h,090h,014h,080h,013h,080h,014h,080h,013h,080h,014h,080h	; ae0b  ................
	defb 013h,080h,014h,080h,013h,080h,014h,080h,013h,080h,014h,080h,013h,080h,014h,080h	; ae1b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,030h,080h,030h,080h	; ae2b  ............0.0.
	defb 050h,080h,050h,080h,090h,080h,090h,080h,010h,081h,010h,081h,010h,082h,010h,082h	; ae3b  P.P.............
	defb 010h,084h,010h,084h,010h,088h,090h,088h,090h,090h,010h,091h,010h,081h,010h,082h	; ae4b  ................
	defb 010h,082h,010h,084h,010h,084h,010h,088h,010h,088h,010h,090h,010h,090h,010h,0a0h	; ae5b  ................
	defb 010h,0a0h,010h,0c0h,010h,0c0h,010h,080h,010h,080h,010h,0e0h,010h,0e0h,010h,080h	; ae6b  ................
	defb 010h,0f8h,011h,0a0h,010h,0beh,011h,088h,090h,08fh,011h,080h,090h,08fh,011h,080h	; ae7b  ................
	defb 090h,08fh,011h,080h,090h,08fh,011h,080h,090h,08fh,011h,088h,010h,09fh,011h,090h	; ae8b  ................
	defb 010h,09eh,011h,0a0h,010h,0bch,011h,0c0h,010h,0f8h,011h,080h,010h,0f0h,011h,080h	; ae9b  ................
	defb 010h,0e0h,010h,0c0h,010h,080h,010h,080h,094h,080h,094h,080h,094h,080h,094h,080h	; aeab  ................
	defb 094h,080h,094h,080h,094h,080h,094h,080h,094h,080h,094h,080h,094h,080h,094h,080h	; aebb  ................
	defb 094h,080h,094h,080h,094h,080h,014h,081h,014h,086h,014h,088h,014h,0c0h,014h,0f8h	; aecb  ................
	defb 014h,086h,014h,081h,094h,098h,094h,094h,010h,094h,090h,093h,090h,090h,090h,090h	; aedb  ................
	defb 090h,090h,070h,090h,010h,092h,010h,082h,010h,082h,010h,09eh,010h,090h,010h,091h	; aeeb  ..p.............
	defb 010h,091h,010h,091h,010h,0a1h,010h,0c1h,010h,087h,010h,084h,010h,087h,010h,081h	; aefb  ................
	defb 010h,087h,010h,080h,010h,080h,010h,0fch,010h,0feh,010h,0ffh,010h,081h,010h,081h	; af0b  ................
	defb 010h,081h,010h,081h,010h,081h,010h,081h,010h,081h,010h,080h,010h,081h,010h,081h	; af1b  ................
	defb 010h,080h,010h,081h,010h,081h,010h,081h,010h,081h,010h,080h,010h,080h,010h,081h	; af2b  ................
	defb 010h,081h,010h,081h,010h,081h,010h,081h,010h,081h,010h,082h,010h,084h,010h,088h	; af3b  ................
	defb 010h,090h,010h,0a0h,010h,080h,010h,080h,010h,0f8h,010h,088h,010h,088h,010h,088h	; af4b  ................
	defb 010h,089h,010h,081h,010h,08fh,010h,089h,010h,089h,010h,088h,010h,088h,010h,0f8h	; af5b  ................
	defb 010h,080h,0f0h,09fh,010h,080h,010h,090h,010h,082h,010h,080h,010h,080h,010h,091h	; af6b  ................
	defb 010h,091h,010h,091h,010h,091h,010h,091h,010h,091h,090h,090h,090h,090h,090h,090h	; af7b  ................
	defb 090h,090h,090h,0a0h,070h,0c0h,010h,080h,010h,080h,011h,084h,010h,080h,010h,080h	; af8b  ....p...........
	defb 010h,0a0h,010h,080h,011h,080h,010h,0a0h,010h,080h,011h,080h,010h,0a0h,010h,080h	; af9b  ................
	defb 011h,080h,010h,080h,010h,0e0h,010h,084h,010h,084h,010h,084h,010h,084h,010h,084h	; afab  ................
	defb 010h,084h,010h,084h,010h,084h,010h,084h,090h,087h,010h,080h,014h,0f8h,014h,084h	; afbb  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,0b0h,010h,0c0h,010h,0f0h,013h,0c0h	; afcb  ................
	defb 013h,0b0h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; afdb  ................
	defb 090h,09fh,050h,082h,050h,082h,050h,082h,090h,081h,010h,080h,090h,08fh,050h,090h	; afeb  ..P.P.P.......P.
	defb 050h,090h,050h,090h,090h,088h,010h,080h,090h,089h,050h,092h,050h,092h,050h,092h	; affb  P.P.......P.P.P.
	defb 090h,08ch,010h,080h,090h,098h,050h,094h,050h,092h,050h,092h,090h,091h,010h,080h	; b00b  ......P.P.P.....
	defb 090h,098h,050h,094h,050h,092h,050h,092h,090h,091h,010h,080h,090h,089h,050h,092h	; b01b  ..P.P.P.......P.
	defb 050h,092h,050h,092h,090h,08fh,010h,080h,0d0h,08bh,050h,092h,050h,092h,050h,092h	; b02b  P.P.......P.P.P.
	defb 050h,08ch,010h,080h,090h,090h,0d0h,09fh,010h,090h,010h,080h,010h,080h,010h,080h	; b03b  P...............
	defb 010h,080h,010h,090h,010h,080h,010h,080h,010h,0f8h,011h,080h,010h,088h,011h,080h	; b04b  ................
	defb 010h,088h,011h,080h,010h,088h,011h,080h,010h,088h,011h,080h,010h,084h,011h,080h	; b05b  ................
	defb 010h,084h,011h,080h,010h,084h,011h,080h,010h,084h,011h,080h,010h,082h,011h,080h	; b06b  ................
	defb 010h,082h,011h,080h,010h,082h,011h,080h,010h,082h,011h,080h,010h,081h,011h,080h	; b07b  ................
	defb 010h,081h,011h,080h,010h,081h,011h,080h,010h,0bfh,011h,080h,010h,080h,010h,080h	; b08b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,011h,090h,010h,080h,010h,080h,010h,080h	; b09b  ................
	defb 010h,080h,011h,090h,010h,080h,010h,080h,010h,080h,011h,090h,010h,080h,010h,080h	; b0ab  ................
	defb 010h,080h,010h,080h,011h,090h,010h,080h,010h,080h,010h,080h,011h,090h,010h,080h	; b0bb  ................
	defb 010h,080h,010h,080h,010h,0e0h,010h,090h,010h,090h,010h,090h,010h,08ch,010h,082h	; b0cb  ................
	defb 010h,082h,010h,082h,010h,08ch,010h,090h,010h,090h,010h,090h,010h,08ch,010h,082h	; b0db  ................
	defb 010h,082h,010h,082h,010h,084h,010h,088h,010h,088h,010h,088h,010h,084h,010h,082h	; b0eb  ................
	defb 010h,081h,090h,080h,010h,084h,010h,082h,010h,081h,090h,080h,010h,080h,010h,084h	; b0fb  ................
	defb 010h,082h,010h,081h,090h,080h,010h,080h,010h,084h,010h,082h,010h,081h,090h,080h	; b10b  ................
	defb 010h,080h,010h,088h,010h,084h,010h,082h,010h,081h,010h,090h,010h,088h,010h,084h	; b11b  ................
	defb 010h,082h,010h,0a0h,010h,090h,010h,088h,010h,084h,010h,082h,09eh,081h,012h,080h	; b12b  ................
	defb 010h,081h,010h,081h,010h,082h,010h,082h,010h,084h,010h,084h,010h,088h,010h,090h	; b13b  ................
	defb 010h,080h,010h,0a0h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,0c0h	; b14b  ................
	defb 010h,0c0h,010h,0a0h,010h,0a0h,010h,090h,010h,090h,010h,088h,010h,088h,010h,084h	; b15b  ................
	defb 010h,084h,010h,082h,010h,080h,010h,081h,010h,081h,010h,081h,010h,081h,010h,081h	; b16b  ................
	defb 010h,081h,090h,080h,050h,080h,030h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b17b  ....P.0.........
	defb 010h,080h,010h,080h,010h,080h,010h,090h,010h,088h,010h,084h,010h,082h,010h,081h	; b18b  ................
	defb 010h,081h,010h,0ffh,012h,080h,012h,080h,012h,080h,012h,080h,012h,080h,012h,080h	; b19b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,012h,0a0h	; b1ab  ................
	defb 010h,080h,010h,080h,010h,080h,012h,082h,010h,080h,010h,080h,010h,080h,010h,080h	; b1bb  ................
	defb 010h,080h,010h,090h,010h,0a0h,010h,0feh,010h,0a0h,010h,090h,010h,080h,010h,080h	; b1cb  ................
	defb 010h,080h,010h,090h,010h,0a0h,010h,0feh,010h,0a0h,010h,090h,010h,080h,010h,080h	; b1db  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,090h	; b1eb  ................
	defb 010h,080h,014h,082h,014h,082h,014h,082h,014h,082h,014h,082h,014h,082h,014h,082h	; b1fb  ................
	defb 010h,082h,010h,082h,010h,082h,010h,082h,010h,080h,010h,080h,010h,080h,010h,090h	; b20b  ................
	defb 010h,080h,010h,084h,010h,084h,010h,084h,010h,084h,010h,084h,010h,084h,010h,084h	; b21b  ................
	defb 010h,084h,010h,084h,010h,084h,014h,084h,014h,084h,014h,084h,014h,084h,094h,0a4h	; b22b  ................
	defb 014h,095h,014h,08eh,014h,084h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b23b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,012h,0cch,010h,080h,010h,080h,012h,0e4h	; b24b  ................
	defb 010h,080h,010h,080h,012h,0cch,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b25b  ................
	defb 010h,080h,010h,080h,014h,0c0h,014h,0e0h,014h,0f0h,014h,0f0h,014h,0f8h,014h,0f8h	; b26b  ................
	defb 014h,0f8h,014h,0f8h,014h,0f0h,014h,0f0h,014h,0e0h,014h,0c0h,010h,080h,010h,080h	; b27b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,0a0h,010h,080h,012h,090h,012h,090h,012h,090h	; b28b  ................
	defb 0f0h,09fh,012h,090h,012h,090h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b29b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,090h,083h,010h,0c0h,090h,083h	; b2ab  ................
	defb 010h,090h,010h,08ch,090h,083h,010h,080h,010h,081h,010h,0c1h,010h,0b1h,090h,083h	; b2bb  ................
	defb 010h,0e1h,010h,087h,010h,080h,090h,0ffh,010h,0c0h,010h,0c0h,010h,0a0h,010h,098h	; b2cb  ................
	defb 010h,086h,010h,080h,010h,08ch,010h,083h,090h,082h,090h,084h,090h,0e4h,090h,098h	; b2db  ................
	defb 090h,087h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b2eb  ................
	defb 0f0h,081h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b2fb  ................
	defb 010h,080h,010h,080h,010h,080h,010h,0e0h,010h,0f8h,010h,0feh,012h,090h,012h,090h	; b30b  ................
	defb 012h,090h,012h,090h,012h,090h,010h,0feh,010h,0f8h,010h,0e0h,010h,080h,010h,080h	; b31b  ................
	defb 010h,080h,010h,090h,010h,090h,010h,0a0h,014h,0a0h,014h,090h,010h,090h,010h,088h	; b32b  ................
	defb 010h,088h,010h,090h,014h,090h,014h,088h,010h,088h,010h,084h,010h,084h,010h,088h	; b33b  ................
	defb 014h,088h,014h,084h,010h,084h,010h,082h,010h,082h,010h,084h,014h,084h,014h,082h	; b34b  ................
	defb 010h,082h,010h,081h,010h,081h,010h,082h,014h,082h,014h,081h,010h,081h,090h,080h	; b35b  ................
	defb 090h,080h,010h,081h,014h,081h,094h,080h,090h,080h,010h,081h,014h,081h,094h,080h	; b36b  ................
	defb 090h,080h,010h,081h,010h,081h,010h,082h,014h,082h,014h,081h,010h,081h,010h,082h	; b37b  ................
	defb 014h,082h,014h,084h,010h,084h,014h,082h,014h,082h,010h,084h,010h,084h,010h,088h	; b38b  ................
	defb 014h,088h,014h,084h,010h,084h,010h,088h,010h,088h,010h,090h,014h,090h,014h,088h	; b39b  ................
	defb 010h,088h,010h,090h,010h,090h,010h,0a0h,014h,0a0h,014h,090h,010h,090h,010h,0a0h	; b3ab  ................
	defb 010h,0a0h,010h,0c0h,014h,0c0h,014h,0a0h,010h,0a0h,010h,0c0h,010h,0c0h,010h,080h	; b3bb  ................
	defb 010h,080h,010h,080h,010h,080h,010h,0f0h,012h,0c0h,012h,0c0h,010h,0feh,012h,0c0h	; b3cb  ................
	defb 012h,0c0h,010h,0f0h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b3db  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b3eb  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b3fb  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b40b  ................
	defb 013h,080h,093h,080h,093h,080h,093h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b41b  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b42b  ................
	defb 013h,080h,013h,0c0h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b43b  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b44b  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,082h,013h,080h,013h,080h,013h,080h	; b45b  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b46b  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b47b  ................
	defb 013h,080h,013h,090h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b48b  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b49b  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b4ab  ................
	defb 013h,081h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b4bb  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b4cb  ................
	defb 010h,080h,014h,080h,010h,080h,014h,080h,010h,080h,014h,080h,010h,080h,014h,080h	; b4db  ................
	defb 010h,080h,014h,080h,010h,080h,014h,080h,010h,080h,014h,080h,010h,080h,014h,0e0h	; b4eb  ................
	defb 010h,080h,014h,080h,010h,080h,014h,0e0h,010h,080h,014h,080h,010h,0e0h,014h,080h	; b4fb  ................
	defb 010h,080h,013h,080h,013h,0e0h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b50b  ................
	defb 013h,080h,013h,0e0h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,0e0h	; b51b  ................
	defb 014h,080h,010h,080h,010h,080h,010h,080h,014h,080h,010h,080h,010h,080h,010h,080h	; b52b  ................
	defb 014h,080h,010h,080h,010h,080h,010h,080h,014h,080h,010h,080h,010h,080h,010h,080h	; b53b  ................
	defb 013h,080h,010h,080h,010h,080h,013h,090h,010h,080h,013h,080h,014h,080h,013h,080h	; b54b  ................
	defb 014h,080h,010h,080h,010h,080h,010h,080h,013h,080h,013h,080h,013h,080h,010h,080h	; b55b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b56b  ................
	defb 010h,080h,050h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b57b  ..P.............
	defb 011h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b58b  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,081h,010h,080h,010h,080h	; b59b  ................
	defb 014h,080h,014h,080h,014h,080h,014h,080h,014h,080h,014h,080h,014h,080h,014h,080h	; b5ab  ................
	defb 014h,080h,014h,080h,014h,080h,014h,080h,014h,080h,014h,080h,014h,080h,014h,080h	; b5bb  ................
	defb 013h,080h,013h,080h,013h,080h,013h,082h,013h,080h,013h,080h,013h,080h,013h,080h	; b5cb  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b5db  ................
	defb 010h,080h,010h,080h,010h,080h,010h,084h,010h,080h,010h,080h,0f0h,081h,010h,086h	; b5eb  ................
	defb 010h,084h,010h,084h,010h,082h,010h,082h,010h,082h,010h,084h,010h,088h,010h,090h	; b5fb  ................
	defb 010h,090h,010h,090h,010h,090h,010h,090h,010h,090h,010h,090h,010h,090h,010h,090h	; b60b  ................
	defb 010h,090h,010h,090h,010h,090h,010h,090h,010h,090h,010h,090h,010h,090h,010h,090h	; b61b  ................
	defb 010h,080h,010h,080h,037h,0b6h,007h,0b7h,09fh,0b6h,06fh,0b7h,074h,0a8h,0c1h,010h	; b62b  ....7.....o.t...
	defb 080h,020h,080h,000h,0a4h,002h,001h,000h,001h,001h,000h,002h,000h,080h,080h,0c0h	; b63b  . ..............
	defb 0e0h,0c0h,020h,004h,000h,000h,005h,021h,001h,096h,007h,0ach,01fh,007h,0c0h,0d8h	; b64b  .. ....!........
	defb 0f0h,001h,0feh,0f8h,0fch,0fch,0f9h,039h,009h,003h,033h,0f3h,0e3h,00fh,01fh,09fh	; b65b  .......9..3.....
	defb 08fh,0c6h,0e0h,0f0h,0e7h,0cfh,0c2h,0c0h,09dh,01fh,03fh,03fh,0fch,0fch,0f8h,03fh	; b66b  ..........??...?
	defb 03fh,07fh,07fh,0ffh,000h,080h,0c0h,03fh,03fh,01fh,03fh,0feh,000h,0fch,0f9h,0f9h	; b67b  ?......??.?.....
	defb 0f9h,0f3h,003h,00fh,080h,080h,0e0h,03fh,03fh,07fh,07fh,0ffh,000h,000h,000h,000h	; b68b  .......??.......
	defb 000h,000h,0bfh,0feh,0ffh,0d8h,04bh,047h,0adh,0adh,06ah,06ah,0feh,0dch,04ch,052h	; b69b  ......KG..jj..LR
	defb 0b2h,0bah,0bah,0bah,057h,0d7h,097h,0aah,0aah,0aah,0adh,0ddh,076h,056h,052h,08ah	; b6ab  ....W.......vVR.
	defb 0ech,0ech,0dch,0dch,0dch,0d8h,04bh,047h,0adh,0adh,06ah,06ah,0edh,0ddh,04dh,052h	; b6bb  ......KG..jj..MR
	defb 0b2h,0bbh,0bbh,0bbh,057h,0d7h,097h,0aah,0aah,0aah,0adh,0ddh,077h,057h,053h,08bh	; b6cb  ....W.......wWS.
	defb 0edh,0edh,0ddh,0ddh,0edh,0dch,04ch,050h,0b0h,0a0h,080h,080h,000h,000h,000h,000h	; b6db  ......LP........
	defb 000h,000h,000h,080h,001h,001h,005h,002h,012h,03bh,03bh,0bbh,000h,000h,000h,000h	; b6eb  ................
	defb 000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,080h,030h,020h,020h,0c0h	; b6fb  ............0  .
	defb 0c0h,0c0h,0c0h,000h,0f0h,030h,030h,000h,050h,030h,000h,050h,000h,0c0h,040h,040h	; b70b  .....00.P0.P..@@
	defb 040h,040h,040h,040h,000h,000h,040h,040h,040h,040h,040h,040h,09bh,00ah,00bh,00bh	; b71b  @@@@..@@@@@@....
	defb 090h,008h,08ah,09bh,09ah,08ah,08ah,00ah,00bh,00bh,08ah,08ah,09ah,08bh,08ah,00ah	; b72b  ................
	defb 00bh,08bh,00bh,08ah,09ah,08ah,09bh,09bh,00ah,00ah,09ah,090h,09ah,080h,080h,00ah	; b73b  ................
	defb 00bh,00bh,00ah,00ah,010h,080h,080h,00ah,00bh,00bh,00bh,080h,010h,00ah,00ah,00ah	; b74b  ................
	defb 00bh,00bh,080h,080h,090h,080h,080h,00ah,00bh,00bh,00ah,00ah,010h,010h,010h,010h	; b75b  ................
	defb 010h,010h,00bh,080h,0f0h,0f0h,0f0h,0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; b76b  ................
	defb 0e0h,0e0h,0e0h,0e0h,0f0h,0e0h,0e0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,0f0h,0f0h,0f0h	; b77b  ................
	defb 0e0h,0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; b78b  ................
	defb 0e0h,0e0h,0e0h,0e0h,0f0h,0e0h,0e0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,0f0h,0f0h,0f0h	; b79b  ................
	defb 0e0h,0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,010h,010h,010h,010h	; b7ab  ................
	defb 010h,010h,010h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,010h,010h,010h,010h	; b7bb  ................
	defb 010h,010h,010h,0e0h,010h,010h,010h,010h,010h,010h,010h,0e0h	; b7cb  ............

; ======================================================================
; CODIGO 0xb7d7..0xb895  (190 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== los 8 jefes (tipos 0x20-0x27, b7:5E96): un bloque grande de casillas del fondo (b5 funciones 4-6); cada golpe de espada les quita 0xE020 + 1 de vida (b7:5919) =====
; ----------------------------------------------------------------------
jefe_desva:		; DESVA (jefe 0): va de lado a lado; cada 0x80 cuadros se para y suelta un tipo 0x41
	bit 7,(ix+007h)		;b7d7   ; ya preparado?
	jr z,jefe_desva_pon		;b7db
	ld a,(ix+024h)		;b7dd
	or a			;b7e0
	jr nz,L_B819		;b7e1
	bit 7,(ix+00ch)		;b7e3   ; +0x0C velocidad X (alta)
	jr z,L_B7F6		;b7e7
	ld a,(ix+002h)		;b7e9   ; +0x02 X
	cp 013h		;b7ec
	jr nc,L_B801		;b7ee
	ld (ix+00ch),001h		;b7f0   ; +0x0C velocidad X (alta)
	jr L_B801		;b7f4
L_B7F6:
	ld a,(ix+002h)		;b7f6   ; +0x02 X
	cp 09dh		;b7f9
	jr c,L_B801		;b7fb
	ld (ix+00ch),0ffh		;b7fd   ; +0x0C velocidad X (alta)
L_B801:
	dec (ix+01fh)		;b801
	jr nz,L_B82B		;b804
	ld (ix+01fh),080h		;b806
	ld (ix+024h),040h		;b80a
	ld (ix+003h),002h		;b80e   ; +0x03 patron del sprite
	ld a,041h		;b812   ; un tipo 0x41
	call 04094h		;b814   ; hijo: A = tipo
	jr L_B82E		;b817
L_B819:
	dec (ix+024h)		;b819
	jr z,L_B82B		;b81c
	ld a,(ix+024h)		;b81e
	cp 020h		;b821
	jr nz,L_B82E		;b823
	ld (ix+003h),003h		;b825   ; +0x03 patron del sprite
	jr L_B82E		;b829
L_B82B:
	call 0407ch		;b82b   ; mueve: segun los bits de +8
L_B82E:
	ld a,0a4h		;b82e   ; el bloque se mueve (b5 funcion 4)
	call 04046h		;b830   ; b5 funcion 0x04: bloque_mueve
	jp 04097h		;b833   ; el golpe de la espada (b7:5919)
jefe_desva_pon:		; DESVA (jefe 0) la primera vez: vida 16, dano 14, su musica (sonido 0x03), su forma (b5 funciones 5 y 6); si ya esta vencido (0xE01E), la sala queda vacia (b5:BED5)
	ld a,(0e01eh)		;b836   ; 0xE01E jefes vencidos (b7:593D)
	bit 0,a		;b839
	jp nz,jefe_ya_vencido		;b83b   ; jefe_ya_vencido: el jefe de esta sala ya estaba vencido
	ld (ix+001h),010h		;b83e   ; +0x01 Y
	ld (ix+002h),058h		;b842   ; +0x02 X
	ld (ix+003h),000h		;b846   ; +0x03 patron del sprite
	ld (ix+008h),006h		;b84a   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+00ch),001h		;b84e   ; +0x0C velocidad X (alta)
	ld (ix+00dh),000h		;b852   ; +0x0D velocidad X (baja)
	ld (ix+01fh),080h		;b856
	ld (ix+024h),000h		;b85a
	ld (ix+011h),004h		;b85e   ; +0x11 fin de la animacion
	ld (ix+010h),000h		;b862   ; +0x10 paso de la animacion
	ld (ix+00eh),001h		;b866   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;b86a   ; +0x0F cuadros por paso de animacion
	ld (ix+009h),001h		;b86e   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+020h),010h		;b872   ; +0x20 vida
	ld (ix+021h),00eh		;b876   ; +0x21 dano que hace
	ld (ix+012h),095h		;b87a   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),0b8h		;b87e   ; +0x13 tabla de animacion (alta)
	set 7,(ix+007h)		;b882   ; +0x07 estado (bit 7: ya preparado)
	ld a,003h		;b886
	call 0404ch		;b888   ; sonido 0x03
	ld a,0a5h		;b88b
	call 04046h		;b88d   ; b5 funcion 0x05: bloque_tam
	ld a,0a6h		;b890
	jp 04049h		;b892   ; b5 funcion 0x06: bloque_pinta

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb895..0xb898  (3 bytes)
DATA_B895:
	defb 000h,000h,001h	; b895

; ======================================================================
; CODIGO 0xb898..0xba52  (442 bytes)
; ======================================================================


jefe_cypa:		; CYPA (jefe 1): aparece en un sitio al azar, dispara 3 tipo 0x42 en abanico hacia Kelesis (sonido 0x32) y desaparece
	bit 7,(ix+007h)		;b898   ; ya preparado?
	jr z,jefe_cypa_pon		;b89c
	ld a,(ix+01fh)		;b89e
	or a			;b8a1
	jr z,L_B8E7		;b8a2
	dec (ix+01fh)		;b8a4
	jr nz,L_B8B3		;b8a7
	ld a,0abh		;b8a9
	call 04046h		;b8ab   ; b5 funcion 0x0B: bloque_borra
	ld (ix+024h),040h		;b8ae
	ret			;b8b2
L_B8B3:
	ld a,(ix+01fh)		;b8b3
	cp 040h		;b8b6
	jp nz,04097h		;b8b8   ; golpe_jefe
	ld (ix+003h),005h		;b8bb   ; +0x03 patron del sprite
	ld a,0a6h		;b8bf
	call 04046h		;b8c1   ; b5 funcion 0x06: bloque_pinta
	ld a,032h		;b8c4
	call 0404ch		;b8c6   ; sonido 0x32
	call 0409ah		;b8c9   ; hacia Kelesis: tres disparos (direccion - 1, la misma, + 1)
	push de			;b8cc
	dec e			;b8cd
	ld a,042h		;b8ce
	ld c,e			;b8d0
	call 0409dh		;b8d1   ; hijo_c: como hijo, con +0x1A = C
	pop de			;b8d4
	push de			;b8d5
	ld a,042h		;b8d6
	ld c,e			;b8d8
	call 0409dh		;b8d9   ; hijo_c: como hijo, con +0x1A = C
	pop de			;b8dc
	ld a,042h		;b8dd
	inc e			;b8df
	ld c,e			;b8e0
	call 0409dh		;b8e1   ; hijo_c: como hijo, con +0x1A = C
	jp 04097h		;b8e4   ; golpe_jefe
L_B8E7:
	dec (ix+024h)		;b8e7
	ret nz			;b8ea
	ld (ix+01fh),060h		;b8eb
	call 040a0h		;b8ef   ; un sitio al azar: X 0x10-0x8F, Y 0x20-0x3F
	ld a,h			;b8f2
	and 07fh		;b8f3
	add a,010h		;b8f5
	ld (ix+002h),a		;b8f7   ; +0x02 X
	ld a,l			;b8fa
	and 01fh		;b8fb
	add a,020h		;b8fd
	ld (ix+001h),a		;b8ff   ; +0x01 Y
	ld (ix+003h),004h		;b902   ; +0x03 patron del sprite
	ld a,0a6h		;b906
	jp 04049h		;b908   ; b5 funcion 0x06: bloque_pinta
jefe_cypa_pon:		; CYPA (jefe 1) la primera vez: vida 21, dano 12, su musica (sonido 0x13), su forma (b5 funciones 5 y 6); si ya esta vencido (0xE01E), la sala queda vacia (b5:BED5)
	ld a,(0e01eh)		;b90b   ; 0xE01E jefes vencidos (b7:593D)
	bit 1,a		;b90e
	jp nz,jefe_ya_vencido		;b910   ; jefe_ya_vencido: el jefe de esta sala ya estaba vencido
	ld (ix+001h),010h		;b913   ; +0x01 Y
	ld (ix+002h),058h		;b917   ; +0x02 X
	ld (ix+003h),004h		;b91b   ; +0x03 patron del sprite
	ld (ix+008h),000h		;b91f   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+01fh),001h		;b923
	ld (ix+024h),000h		;b927
	ld (ix+020h),015h		;b92b   ; +0x20 vida
	ld (ix+021h),00ch		;b92f   ; +0x21 dano que hace
	set 7,(ix+007h)		;b933   ; +0x07 estado (bit 7: ya preparado)
	ld a,013h		;b937
	call 0404ch		;b939   ; sonido 0x13
	ld a,0a5h		;b93c
	call 04046h		;b93e   ; b5 funcion 0x05: bloque_tam
	ld a,0a6h		;b941
	jp 04049h		;b943   ; b5 funcion 0x06: bloque_pinta
jefe_talbur:		; TALBUR (jefe 2): persigue a Kelesis por la mitad de arriba; de vez en cuando se para y suelta 3 tipo 0x64 (sonido 0x35)
	bit 7,(ix+007h)		;b946   ; ya preparado?
	jp z,jefe_talbur_pon		;b94a   ; jefe_talbur_pon: TALBUR
	ld a,(ix+024h)		;b94d
	or a			;b950
	jp nz,L_B9B8		;b951
	dec (ix+01fh)		;b954
	jr nz,L_B96D		;b957
	ld (ix+024h),001h		;b959
	ld (ix+01fh),040h		;b95d
	ld (ix+003h),006h		;b961   ; +0x03 patron del sprite
	ld a,0a6h		;b965
	call 04046h		;b967   ; b5 funcion 0x06: bloque_pinta
	jp 04097h		;b96a   ; golpe_jefe
L_B96D:
	ld a,(0d001h)		;b96d   ; el destino: Kelesis (sin bajar de 0x10)
	cp 080h		;b970
	jr nc,L_B97A		;b972
	add a,008h		;b974
	and 0feh		;b976
	jr L_B97C		;b978
L_B97A:
	ld a,010h		;b97a
L_B97C:
	ld (0e003h),a		;b97c
	ld a,(0d002h)		;b97f   ; 0xD002 X de Kelesis
	sub 004h		;b982
	and 0feh		;b984
	ld (0e004h),a		;b986
	call 040a3h		;b989   ; hacia: E = la direccion
	call 0402bh		;b98c   ; velocidad: E = direccion
	call 0407ch		;b98f   ; mueve: segun los bits de +8
	ld a,(ix+001h)		;b992   ; sin pasar de Y 0x56 ni salirse por los lados
	cp 056h		;b995
	jr c,L_B99D		;b997
	ld (ix+001h),056h		;b999   ; +0x01 Y
L_B99D:
	ld a,(ix+002h)		;b99d   ; +0x02 X
	cp 010h		;b9a0
	jr nc,L_B9A8		;b9a2
	ld (ix+002h),008h		;b9a4   ; +0x02 X
L_B9A8:
	cp 096h		;b9a8
	jr c,L_B9B0		;b9aa
	ld (ix+002h),09eh		;b9ac   ; +0x02 X
L_B9B0:
	ld a,0a4h		;b9b0
	call 04046h		;b9b2   ; b5 funcion 0x04: bloque_mueve
	jp 04097h		;b9b5   ; golpe_jefe
L_B9B8:
	dec (ix+01fh)		;b9b8
	jr z,L_B9DD		;b9bb
	ld a,(ix+01fh)		;b9bd
	cp 020h		;b9c0
	jp nz,04097h		;b9c2   ; golpe_jefe
	ld c,001h		;b9c5   ; tres tipo 0x64 (C = 1, 2, 3)
	ld a,064h		;b9c7
	call 0409dh		;b9c9   ; hijo_c: como hijo, con +0x1A = C
	ld c,002h		;b9cc
	ld a,064h		;b9ce
	call 0409dh		;b9d0   ; hijo_c: como hijo, con +0x1A = C
	ld c,003h		;b9d3
	ld a,064h		;b9d5
	call 0409dh		;b9d7   ; hijo_c: como hijo, con +0x1A = C
	jp 04097h		;b9da   ; golpe_jefe
L_B9DD:
	ld (ix+024h),000h		;b9dd
	ld a,035h		;b9e1
	call 0404ch		;b9e3   ; sonido 0x35
	jp 04097h		;b9e6   ; golpe_jefe
jefe_talbur_pon:		; TALBUR (jefe 2) la primera vez: vida 25, dano 20, su musica (sonido 0x12), su forma (b5 funciones 5 y 6); si ya esta vencido (0xE01E), la sala queda vacia (b5:BED5)
	ld a,(0e01eh)		;b9e9   ; 0xE01E jefes vencidos (b7:593D)
	bit 2,a		;b9ec
	jp nz,jefe_ya_vencido		;b9ee   ; jefe_ya_vencido: el jefe de esta sala ya estaba vencido
	ld (ix+001h),010h		;b9f1   ; +0x01 Y
	ld (ix+002h),058h		;b9f5   ; +0x02 X
	ld (ix+003h),006h		;b9f9   ; +0x03 patron del sprite
	ld (ix+008h),007h		;b9fd   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	xor a			;ba01
	ld (ix+00ch),a		;ba02   ; +0x0C velocidad X (alta)
	ld (ix+00dh),a		;ba05   ; +0x0D velocidad X (baja)
	ld (ix+00ah),a		;ba08   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;ba0b   ; +0x0B velocidad Y (baja)
	ld (ix+011h),008h		;ba0e   ; +0x11 fin de la animacion
	ld (ix+010h),000h		;ba12   ; +0x10 paso de la animacion
	ld (ix+00eh),001h		;ba16   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;ba1a   ; +0x0F cuadros por paso de animacion
	ld (ix+009h),001h		;ba1e   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+020h),019h		;ba22   ; +0x20 vida
	ld (ix+021h),014h		;ba26   ; +0x21 dano que hace
	ld (ix+01fh),000h		;ba2a
	ld (ix+024h),000h		;ba2e
	ld (ix+012h),052h		;ba32   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),0bah		;ba36   ; +0x13 tabla de animacion (alta)
	set 7,(ix+007h)		;ba3a   ; +0x07 estado (bit 7: ya preparado)
	ld a,012h		;ba3e
	call 0404ch		;ba40   ; sonido 0x12
	ld a,035h		;ba43
	call 0404ch		;ba45   ; sonido 0x35
	ld a,0a5h		;ba48
	call 04046h		;ba4a   ; b5 funcion 0x05: bloque_tam
	ld a,0a6h		;ba4d
	jp 04049h		;ba4f   ; b5 funcion 0x06: bloque_pinta

; ----------------------------------------------------------------------
; DATOS sin identificar  0xba52..0xba59  (7 bytes)
DATA_BA52:
	defb 006h,000h,007h,000h,008h,000h,009h	; ba52

; ======================================================================
; CODIGO 0xba59..0xbac7  (110 bytes)
; ======================================================================


jefe_fothbus:		; FOTHBUS (jefe 3): se mueve y cada 0x20 cuadros suelta un tipo 0x43
	bit 7,(ix+007h)		;ba59   ; ya preparado?
	jr z,jefe_fothbus_pon		;ba5d
	dec (ix+01fh)		;ba5f
	jr nz,L_BA6D		;ba62
	ld (ix+01fh),020h		;ba64
	ld a,043h		;ba68
	call 04094h		;ba6a   ; hijo: A = tipo
L_BA6D:
	call 0407ch		;ba6d   ; mueve: segun los bits de +8
	ld a,0a4h		;ba70
	call 04046h		;ba72   ; b5 funcion 0x04: bloque_mueve
	jp 04097h		;ba75   ; golpe_jefe
jefe_fothbus_pon:		; FOTHBUS (jefe 3) la primera vez: vida 33, dano 35, su musica (sonido 0x15), su forma (b5 funciones 5 y 6); si ya esta vencido (0xE01E), la sala queda vacia (b5:BED5)
	ld a,(0e01eh)		;ba78   ; 0xE01E jefes vencidos (b7:593D)
	bit 3,a		;ba7b
	jp nz,jefe_ya_vencido		;ba7d   ; jefe_ya_vencido: el jefe de esta sala ya estaba vencido
	ld (ix+001h),020h		;ba80   ; +0x01 Y
	ld (ix+002h),050h		;ba84   ; +0x02 X
	ld (ix+008h),004h		;ba88   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+01fh),001h		;ba8c
	ld (ix+003h),00ah		;ba90   ; +0x03 patron del sprite
	ld (ix+011h),004h		;ba94   ; +0x11 fin de la animacion
	ld (ix+010h),000h		;ba98   ; +0x10 paso de la animacion
	ld (ix+00eh),001h		;ba9c   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;baa0   ; +0x0F cuadros por paso de animacion
	ld (ix+012h),0c7h		;baa4   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),0bah		;baa8   ; +0x13 tabla de animacion (alta)
	ld (ix+020h),021h		;baac   ; +0x20 vida
	ld (ix+021h),023h		;bab0   ; +0x21 dano que hace
	set 7,(ix+007h)		;bab4   ; +0x07 estado (bit 7: ya preparado)
	ld a,015h		;bab8
	call 0404ch		;baba   ; sonido 0x15
	ld a,0a5h		;babd
	call 04046h		;babf   ; b5 funcion 0x05: bloque_tam
	ld a,0a6h		;bac2
	jp 04049h		;bac4   ; b5 funcion 0x06: bloque_pinta

; ----------------------------------------------------------------------
; DATOS sin identificar  0xbac7..0xbaca  (3 bytes)
DATA_BAC7:
	defb 00ah,000h,00bh	; bac7

; ======================================================================
; CODIGO 0xbaca..0xbbb2  (232 bytes)
; ======================================================================


jefe_walso:		; WALSO (jefe 4): va de lado a lado y cuando Kelesis pasa por debajo se deja caer y vuelve a subir
	bit 7,(ix+007h)		;baca   ; ya preparado?
	jp z,jefe_walso_pon		;bace   ; jefe_walso_pon: WALSO
	ld a,(ix+00ah)		;bad1   ; +0x0A velocidad Y (alta)
	or a			;bad4
	jr nz,L_BB1A		;bad5
	ld a,(ix+002h)		;bad7   ; +0x02 X
	cp 013h		;bada
	jr nc,L_BAE2		;badc
	ld (ix+00ch),001h		;bade   ; +0x0C velocidad X (alta)
L_BAE2:
	cp 08dh		;bae2
	jr c,L_BAEA		;bae4
	ld (ix+00ch),0ffh		;bae6   ; +0x0C velocidad X (alta)
L_BAEA:
	ld a,(ix+024h)		;baea
	or a			;baed
	jr z,L_BAF5		;baee
	dec (ix+024h)		;baf0
	jr L_BB48		;baf3
L_BAF5:
	ld a,(0d001h)		;baf5   ; Kelesis debajo (X a menos de 0x18)?
	cp 080h		;baf8
	jr nc,L_BB48		;bafa
	ld a,(0d002h)		;bafc   ; 0xD002 X de Kelesis
	sub (ix+002h)		;baff   ; +0x02 X
	cp 018h		;bb02
	jr nc,L_BB48		;bb04
	ld a,(ix+00ch)		;bb06   ; +0x0C velocidad X (alta)
	ld (ix+01fh),a		;bb09
	ld (ix+00ch),000h		;bb0c   ; +0x0C velocidad X (alta)
	ld (ix+00ah),003h		;bb10   ; se deja caer (velocidad Y 3)
	ld (ix+00fh),004h		;bb14   ; +0x0F cuadros por paso de animacion
	jr L_BB48		;bb18
L_BB1A:
	bit 7,a		;bb1a   ; cayendo: hasta Y 0x52, luego sube
	jr nz,L_BB2F		;bb1c
	ld a,(ix+001h)		;bb1e   ; +0x01 Y
	cp 052h		;bb21
	jr c,L_BB48		;bb23
	ld (ix+00fh),006h		;bb25   ; +0x0F cuadros por paso de animacion
	ld (ix+00ah),0feh		;bb29   ; +0x0A velocidad Y (alta)
	jr L_BB48		;bb2d
L_BB2F:
	ld a,(ix+001h)		;bb2f   ; +0x01 Y
	cp 016h		;bb32
	jr nc,L_BB48		;bb34
	ld (ix+00ah),000h		;bb36   ; +0x0A velocidad Y (alta)
	ld a,(ix+01fh)		;bb3a
	ld (ix+00ch),a		;bb3d   ; +0x0C velocidad X (alta)
	ld (ix+00fh),00ah		;bb40   ; +0x0F cuadros por paso de animacion
	ld (ix+024h),020h		;bb44
L_BB48:
	call 0407ch		;bb48   ; mueve: segun los bits de +8
	ld a,0a4h		;bb4b
	call 04046h		;bb4d   ; b5 funcion 0x04: bloque_mueve
	jp 04097h		;bb50   ; golpe_jefe
jefe_walso_pon:		; WALSO (jefe 4) la primera vez: vida 50, dano 50, su musica (sonido 0x16), su forma (b5 funciones 5 y 6); si ya esta vencido (0xE01E), la sala queda vacia (b5:BED5)
	ld a,(0e01eh)		;bb53   ; 0xE01E jefes vencidos (b7:593D)
	bit 4,a		;bb56
	jp nz,jefe_ya_vencido		;bb58   ; jefe_ya_vencido: el jefe de esta sala ya estaba vencido
	ld (ix+001h),010h		;bb5b   ; +0x01 Y
	ld (ix+002h),050h		;bb5f   ; +0x02 X
	ld (ix+003h),00ch		;bb63   ; +0x03 patron del sprite
	ld (ix+008h),007h		;bb67   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+00ch),001h		;bb6b   ; +0x0C velocidad X (alta)
	ld (ix+00dh),000h		;bb6f   ; +0x0D velocidad X (baja)
	ld (ix+00ah),000h		;bb73   ; +0x0A velocidad Y (alta)
	ld (ix+009h),001h		;bb77   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+011h),004h		;bb7b   ; +0x11 fin de la animacion
	ld (ix+010h),000h		;bb7f   ; +0x10 paso de la animacion
	ld (ix+00eh),001h		;bb83   ; +0x0E cuenta de la animacion
	ld (ix+00fh),00ah		;bb87   ; +0x0F cuadros por paso de animacion
	ld (ix+012h),0b2h		;bb8b   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),0bbh		;bb8f   ; +0x13 tabla de animacion (alta)
	ld (ix+024h),0ffh		;bb93
	ld (ix+020h),032h		;bb97   ; +0x20 vida
	ld (ix+021h),032h		;bb9b   ; +0x21 dano que hace
	set 7,(ix+007h)		;bb9f   ; +0x07 estado (bit 7: ya preparado)
	ld a,016h		;bba3
	call 0404ch		;bba5   ; sonido 0x16
	ld a,0a5h		;bba8
	call 04046h		;bbaa   ; b5 funcion 0x05: bloque_tam
	ld a,0a6h		;bbad
	jp 04049h		;bbaf   ; b5 funcion 0x06: bloque_pinta

; ----------------------------------------------------------------------
; DATOS sin identificar  0xbbb2..0xbbb5  (3 bytes)
DATA_BBB2:
	defb 00ch,000h,00dh	; bbb2

; ======================================================================
; CODIGO 0xbbb5..0xbc5c  (167 bytes)
; ======================================================================


jefe_jespa:		; JESPA (jefe 5): rebota por la sala cambiando de direccion al azar y suelta tipo 0x44
	bit 7,(ix+007h)		;bbb5   ; ya preparado?
	jr z,jefe_jespa_pon		;bbb9
	dec (ix+01fh)		;bbbb
	jr nz,L_BBCC		;bbbe
	ld a,r		;bbc0   ; una direccion al azar cada 0x40 cuadros
	and 00ch		;bbc2
	ld e,a			;bbc4
	call 0402bh		;bbc5   ; velocidad: E = direccion
	ld (ix+01fh),040h		;bbc8
L_BBCC:
	ld a,(ix+001h)		;bbcc   ; +0x01 Y
	cp 00ah		;bbcf
	jr nc,L_BBD7		;bbd1
	ld (ix+00ah),002h		;bbd3   ; +0x0A velocidad Y (alta)
L_BBD7:
	cp 04ah		;bbd7
	jr c,L_BBDF		;bbd9
	ld (ix+00ah),0feh		;bbdb   ; +0x0A velocidad Y (alta)
L_BBDF:
	ld a,(ix+002h)		;bbdf   ; +0x02 X
	cp 013h		;bbe2
	jr nc,L_BBEA		;bbe4
	ld (ix+00ch),002h		;bbe6   ; +0x0C velocidad X (alta)
L_BBEA:
	cp 092h		;bbea
	jr c,L_BBF2		;bbec
	ld (ix+00ch),0feh		;bbee   ; +0x0C velocidad X (alta)
L_BBF2:
	ld a,(ix+01fh)		;bbf2   ; cada 0x20 cuadros un tipo 0x44
	and 01fh		;bbf5
	jr nz,L_BBFE		;bbf7
	ld a,044h		;bbf9
	call 04094h		;bbfb   ; hijo: A = tipo
L_BBFE:
	call 0407ch		;bbfe   ; mueve: segun los bits de +8
	ld a,0a4h		;bc01
	call 04046h		;bc03   ; b5 funcion 0x04: bloque_mueve
	jp 04097h		;bc06   ; golpe_jefe
jefe_jespa_pon:		; JESPA (jefe 5) la primera vez: vida 68, dano 23, su musica (sonido 0x19), su forma (b5 funciones 5 y 6); si ya esta vencido (0xE01E), la sala queda vacia (b5:BED5)
	ld a,(0e01eh)		;bc09   ; 0xE01E jefes vencidos (b7:593D)
	bit 5,a		;bc0c
	jp nz,jefe_ya_vencido		;bc0e   ; jefe_ya_vencido: el jefe de esta sala ya estaba vencido
	ld (ix+001h),010h		;bc11   ; +0x01 Y
	ld (ix+002h),060h		;bc15   ; +0x02 X
	ld (ix+003h),00eh		;bc19   ; +0x03 patron del sprite
	ld (ix+008h),007h		;bc1d   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+01fh),001h		;bc21
	ld (ix+009h),004h		;bc25   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+011h),004h		;bc29   ; +0x11 fin de la animacion
	ld (ix+010h),000h		;bc2d   ; +0x10 paso de la animacion
	ld (ix+00eh),001h		;bc31   ; +0x0E cuenta de la animacion
	ld (ix+00fh),00ah		;bc35   ; +0x0F cuadros por paso de animacion
	ld (ix+012h),05ch		;bc39   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),0bch		;bc3d   ; +0x13 tabla de animacion (alta)
	ld (ix+020h),044h		;bc41   ; +0x20 vida
	ld (ix+021h),017h		;bc45   ; +0x21 dano que hace
	set 7,(ix+007h)		;bc49   ; +0x07 estado (bit 7: ya preparado)
	ld a,019h		;bc4d
	call 0404ch		;bc4f   ; sonido 0x19
	ld a,0a5h		;bc52
	call 04046h		;bc54   ; b5 funcion 0x05: bloque_tam
	ld a,0a6h		;bc57
	jp 04049h		;bc59   ; b5 funcion 0x06: bloque_pinta

; ----------------------------------------------------------------------
; DATOS sin identificar  0xbc5c..0xbc5f  (3 bytes)
DATA_BC5C:
	defb 00eh,000h,00fh	; bc5c

; ======================================================================
; CODIGO 0xbc5f..0xbd73  (276 bytes)
; ======================================================================


jefe_haidee:		; HAIDEE (jefe 6): rebota, se para y suelta tipo 0x45
	bit 7,(ix+007h)		;bc5f   ; ya preparado?
	jp z,jefe_haidee_pon		;bc63   ; jefe_haidee_pon: HAIDEE
	ld a,(ix+01fh)		;bc66
	or a			;bc69
	jr z,L_BCE0		;bc6a
	dec (ix+01fh)		;bc6c
	jr nz,L_BC7C		;bc6f
	ld (ix+024h),060h		;bc71
	ld (ix+008h),004h		;bc75   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jp L_BD0D		;bc79
L_BC7C:
	ld a,(ix+001h)		;bc7c   ; +0x01 Y
	cp 00ah		;bc7f
	jr c,L_BC87		;bc81
	cp 04ah		;bc83
	jr c,L_BC99		;bc85
L_BC87:
	xor a			;bc87
	ld l,a			;bc88   ; HL = A
	ld h,000h		;bc89
	ld e,(ix+00bh)		;bc8b   ; +0x0B velocidad Y (baja)
	ld d,(ix+00ah)		;bc8e   ; +0x0A velocidad Y (alta)
	sbc hl,de		;bc91
	ld (ix+00bh),l		;bc93   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),h		;bc96   ; +0x0A velocidad Y (alta)
L_BC99:
	ld a,(ix+002h)		;bc99   ; +0x02 X
	cp 013h		;bc9c
	jr c,L_BCA4		;bc9e
	cp 082h		;bca0
	jr c,L_BCB6		;bca2
L_BCA4:
	xor a			;bca4
	ld l,a			;bca5   ; HL = A
	ld h,000h		;bca6
	ld e,(ix+00dh)		;bca8   ; +0x0D velocidad X (baja)
	ld d,(ix+00ch)		;bcab   ; +0x0C velocidad X (alta)
	sbc hl,de		;bcae
	ld (ix+00dh),l		;bcb0   ; +0x0D velocidad X (baja)
	ld (ix+00ch),h		;bcb3   ; +0x0C velocidad X (alta)
L_BCB6:
	ld a,(ix+00ah)		;bcb6   ; +0x0A velocidad Y (alta)
	or a			;bcb9
	jr z,L_BCDA		;bcba
	ld b,(ix+01fh)		;bcbc
	inc b			;bcbf
	srl b		;bcc0
	srl b		;bcc2
	srl b		;bcc4
	bit 7,a		;bcc6
	jr nz,L_BCD2		;bcc8
	ld a,014h		;bcca
	sub b			;bccc
	ld (ix+003h),a		;bccd   ; +0x03 patron del sprite
	jr L_BD0D		;bcd0
L_BCD2:
	ld a,b			;bcd2
	add a,012h		;bcd3
	ld (ix+003h),a		;bcd5   ; +0x03 patron del sprite
	jr L_BD0D		;bcd8
L_BCDA:
	ld (ix+008h),006h		;bcda   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jr L_BD0D		;bcde
L_BCE0:
	dec (ix+024h)		;bce0
	jr nz,L_BD01		;bce3
	ld (ix+008h),003h		;bce5   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	call 040a0h		;bce9   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
	ld a,h			;bcec
	and 00ch		;bced
	ld e,a			;bcef
	call 0402bh		;bcf0   ; velocidad: E = direccion
	ld a,l			;bcf3
	and 002h		;bcf4
	inc a			;bcf6
	inc a			;bcf7
	ld (ix+009h),a		;bcf8   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+01fh),017h		;bcfb
	jr L_BD0D		;bcff
L_BD01:
	ld a,(ix+024h)		;bd01
	and 00fh		;bd04
	jr nz,L_BD0D		;bd06
	ld a,045h		;bd08   ; cada 16 cuadros parado, un tipo 0x45
	call 04094h		;bd0a   ; hijo: A = tipo
L_BD0D:
	call 0407ch		;bd0d   ; mueve: segun los bits de +8
	ld a,0a4h		;bd10
	call 04046h		;bd12   ; b5 funcion 0x04: bloque_mueve
	jp 04097h		;bd15   ; golpe_jefe
jefe_haidee_pon:		; HAIDEE (jefe 6) la primera vez: vida 90, dano 63, su musica (sonido 0x18), su forma (b5 funciones 5 y 6); si ya esta vencido (0xE01E), la sala queda vacia (b5:BED5)
	ld a,(0e01eh)		;bd18   ; 0xE01E jefes vencidos (b7:593D)
	bit 6,a		;bd1b
	jp nz,jefe_ya_vencido		;bd1d   ; jefe_ya_vencido: el jefe de esta sala ya estaba vencido
	ld (ix+001h),010h		;bd20   ; +0x01 Y
	ld (ix+002h),050h		;bd24   ; +0x02 X
	ld (ix+003h),010h		;bd28   ; +0x03 patron del sprite
	ld (ix+008h),003h		;bd2c   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+00ch),000h		;bd30   ; +0x0C velocidad X (alta)
	ld (ix+00ah),000h		;bd34   ; +0x0A velocidad Y (alta)
	ld (ix+009h),004h		;bd38   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+010h),000h		;bd3c   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;bd40   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;bd44   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;bd48   ; +0x0F cuadros por paso de animacion
	ld (ix+012h),073h		;bd4c   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),0bdh		;bd50   ; +0x13 tabla de animacion (alta)
	ld (ix+020h),05ah		;bd54   ; +0x20 vida
	ld (ix+021h),03fh		;bd58   ; +0x21 dano que hace
	ld (ix+01fh),001h		;bd5c
	set 7,(ix+007h)		;bd60   ; +0x07 estado (bit 7: ya preparado)
	ld a,018h		;bd64
	call 0404ch		;bd66   ; sonido 0x18
	ld a,0a5h		;bd69
	call 04046h		;bd6b   ; b5 funcion 0x05: bloque_tam
	ld a,0a6h		;bd6e
	jp 04049h		;bd70   ; b5 funcion 0x06: bloque_pinta

; ----------------------------------------------------------------------
; DATOS sin identificar  0xbd73..0xbd76  (3 bytes)
DATA_BD73:
	defb 010h,000h,011h	; bd73

; ======================================================================
; CODIGO 0xbd76..0xbecb  (341 bytes)
; ======================================================================


jefe_golvellius:		; GOLVELLIUS (jefe 7): se mueve; con Kelesis delante embiste hacia abajo, o se para y suelta tipo 0x46
	bit 7,(ix+007h)		;bd76   ; ya preparado?
	jp z,jefe_golvellius_pon		;bd7a   ; jefe_golvellius_pon: GOLVELLIUS
	ld a,(ix+024h)		;bd7d
	or a			;bd80
	jp nz,L_BE3C		;bd81
	ld a,(ix+025h)		;bd84
	or a			;bd87
	jp nz,L_BE62		;bd88
	dec (ix+01fh)		;bd8b
	jr nz,L_BE00		;bd8e
	ld a,(0d002h)		;bd90   ; Kelesis delante (X a menos de 0x28)?
	sub (ix+002h)		;bd93   ; +0x02 X
	cp 028h		;bd96
	jr nc,L_BDE0		;bd98
	ld a,(0d001h)		;bd9a   ; 0xD001 Y de Kelesis
	cp 080h		;bd9d
	jr nc,L_BDCC		;bd9f
	ld (ix+024h),001h		;bda1   ; en la mitad de arriba: embiste hacia abajo
	ld (ix+012h),0ceh		;bda5   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),0beh		;bda9   ; +0x13 tabla de animacion (alta)
	ld (ix+00fh),008h		;bdad   ; +0x0F cuadros por paso de animacion
	ld (ix+00eh),001h		;bdb1   ; +0x0E cuenta de la animacion
	ld (ix+010h),000h		;bdb5   ; +0x10 paso de la animacion
	ld (ix+011h),008h		;bdb9   ; +0x11 fin de la animacion
	ld (ix+00bh),000h		;bdbd   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),002h		;bdc1   ; +0x0A velocidad Y (alta)
	ld (ix+008h),005h		;bdc5   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jp L_BE6E		;bdc9
L_BDCC:
	ld (ix+025h),030h		;bdcc   ; abajo: se para y suelta un tipo 0x46
	ld (ix+008h),000h		;bdd0   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+003h),019h		;bdd4   ; +0x03 patron del sprite
	ld a,046h		;bdd8
	call 04094h		;bdda   ; hijo: A = tipo
	jp L_BE71		;bddd
L_BDE0:
	ld a,(ix+001h)		;bde0   ; +0x01 Y
	and 0f8h		;bde3
	add a,004h		;bde5
	ld (ix+001h),a		;bde7   ; +0x01 Y
	ld a,(ix+002h)		;bdea   ; +0x02 X
	and 0f8h		;bded
	add a,004h		;bdef
	ld (ix+002h),a		;bdf1   ; +0x02 X
	ld a,r		;bdf4
	and 00ch		;bdf6
	ld e,a			;bdf8
	call 0402bh		;bdf9   ; velocidad: E = direccion
	ld (ix+01fh),040h		;bdfc
L_BE00:
	ld a,(ix+001h)		;be00   ; +0x01 Y
	cp 00ah		;be03
	jr c,L_BE0B		;be05
	cp 045h		;be07
	jr c,L_BE1D		;be09
L_BE0B:
	xor a			;be0b
	ld l,a			;be0c   ; HL = A
	ld h,000h		;be0d
	ld e,(ix+00bh)		;be0f   ; +0x0B velocidad Y (baja)
	ld d,(ix+00ah)		;be12   ; +0x0A velocidad Y (alta)
	sbc hl,de		;be15
	ld (ix+00bh),l		;be17   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),h		;be1a   ; +0x0A velocidad Y (alta)
L_BE1D:
	ld a,(ix+002h)		;be1d   ; +0x02 X
	cp 013h		;be20
	jr c,L_BE28		;be22
	cp 07dh		;be24
	jr c,L_BE6E		;be26
L_BE28:
	xor a			;be28
	ld l,a			;be29   ; HL = A
	ld h,000h		;be2a
	ld e,(ix+00dh)		;be2c   ; +0x0D velocidad X (baja)
	ld d,(ix+00ch)		;be2f   ; +0x0C velocidad X (alta)
	sbc hl,de		;be32
	ld (ix+00dh),l		;be34   ; +0x0D velocidad X (baja)
	ld (ix+00ch),h		;be37   ; +0x0C velocidad X (alta)
	jr L_BE6E		;be3a
L_BE3C:
	ld a,(ix+001h)		;be3c   ; +0x01 Y
	cp 042h		;be3f
	jr c,L_BE6E		;be41
	ld (ix+012h),0cbh		;be43   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),0beh		;be47   ; +0x13 tabla de animacion (alta)
	ld (ix+010h),000h		;be4b   ; +0x10 paso de la animacion
	ld (ix+011h),004h		;be4f   ; +0x11 fin de la animacion
	ld (ix+00fh),010h		;be53   ; +0x0F cuadros por paso de animacion
	ld (ix+024h),000h		;be57
	ld (ix+008h),007h		;be5b   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jp L_BDE0		;be5f
L_BE62:
	dec (ix+025h)		;be62
	jr nz,L_BE71		;be65
	ld (ix+008h),007h		;be67   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jp L_BDE0		;be6b
L_BE6E:
	call 0407ch		;be6e   ; mueve: segun los bits de +8
L_BE71:
	ld a,0a4h		;be71
	call 04046h		;be73   ; b5 funcion 0x04: bloque_mueve
	jp 04097h		;be76   ; golpe_jefe
jefe_golvellius_pon:		; GOLVELLIUS (jefe 7) la primera vez: vida 138, dano 113, su musica (sonido 0x0D), su forma (b5 funciones 5 y 6)
	ld (ix+001h),010h		;be79   ; +0x01 Y
	ld (ix+002h),050h		;be7d   ; +0x02 X
	ld (ix+003h),015h		;be81   ; +0x03 patron del sprite
	ld (ix+008h),007h		;be85   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+009h),001h		;be89   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+011h),004h		;be8d   ; +0x11 fin de la animacion
	ld (ix+010h),000h		;be91   ; +0x10 paso de la animacion
	ld (ix+00eh),001h		;be95   ; +0x0E cuenta de la animacion
	ld (ix+00fh),010h		;be99   ; +0x0F cuadros por paso de animacion
	ld (ix+01fh),001h		;be9d
	ld (ix+024h),000h		;bea1
	ld (ix+012h),0cbh		;bea5   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),0beh		;bea9   ; +0x13 tabla de animacion (alta)
	ld (ix+020h),08ah		;bead   ; +0x20 vida
	ld (ix+021h),071h		;beb1   ; +0x21 dano que hace
	set 7,(ix+007h)		;beb5   ; +0x07 estado (bit 7: ya preparado)
	ld a,00dh		;beb9
	call 0404ch		;bebb   ; sonido 0x0D
	call 0407ch		;bebe   ; mueve: segun los bits de +8
	ld a,0a5h		;bec1
	call 04046h		;bec3   ; b5 funcion 0x05: bloque_tam
	ld a,0a6h		;bec6
	jp 04049h		;bec8   ; b5 funcion 0x06: bloque_pinta

; ----------------------------------------------------------------------
; DATOS sin identificar  0xbecb..0xbed5  (10 bytes)
DATA_BECB:
	defb 015h,000h,016h,017h,000h,015h,000h,018h,000h,016h	; becb  ..........

; ======================================================================
; CODIGO 0xbed5..0xbf87  (178 bytes)
; ======================================================================


jefe_ya_vencido:		; el jefe de esta sala ya estaba vencido: sonido 0x09, 0xE0A0 = 0 y se quita
	ld a,009h		;bed5
	call 0404ch		;bed7   ; sonido 0x09
	xor a			;beda
	ld (0e0a0h),a		;bedb
	jp 040a6h		;bede   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
pausa:		; (funcion 0x15, cada cuadro) la tecla STOP (fila 7 bit 4) pausa el juego: con SELECT pulsada a la vez (bit 6) sin el letrero; si no, "PAUSE" parpadea cada 16 cuadros en el marcador; otro STOP sigue
	ld a,007h		;bee1
	ld hl,0e07fh		;bee3   ; 0xE07F: bit 7 = STOP ya contada (se espera a soltarla), bits 0-4 la cuenta del parpadeo
	call 00141h		;bee6   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 4,a		;bee9   ; STOP sin pulsar: se puede volver a contar
	jr z,L_BEF0		;beeb
	res 7,(hl)		;beed
	ret			;beef
L_BEF0:
	bit 7,(hl)		;bef0   ; sigue pulsada desde antes: nada
	ret nz			;bef2
	push af			;bef3   ; 0xE0A7 = 1: se ha pausado alguna vez en esta pantalla (b4:9604)
	ld a,001h		;bef4
	ld (0e0a7h),a		;bef6
	pop af			;bef9
	bit 6,a		;befa   ; SELECT tambien?
	ex af,af'			;befc
	xor a			;befd
	ld (hl),a			;befe
	ex af,af'			;beff
	jr z,pausa_limpia		;bf00
	ld a,025h		;bf02   ; b1 funcion 5: el sonido en pausa
	call 04046h		;bf04   ; b1 funcion 0x05: pausa_sonido
	ld hl,0396ah		;bf07   ; guarda lo que hay en el marcador donde va "PAUSE" (0x396A, 5 letras)
	ld de,0e037h		;bf0a
	ld bc,00005h		;bf0d
	call 040afh		;bf10   ; de_vram: copia BC bytes de la VRAM HL a DE
L_BF13:
	ld a,(0e07fh)		;bf13   ; cada 16 cuadros...
	ld b,a			;bf16
	and 00fh		;bf17
	jr nz,L_BF39		;bf19
	bit 4,b		;bf1b   ; ..."PAUSE" (b5:BF87)...
	jr nz,L_BF2D		;bf1d
	ld de,0396ah		;bf1f
	ld hl,0bf87h		;bf22
	ld bc,00005h		;bf25
	call 04013h		;bf28   ; a_vram: copia BC bytes de HL a la VRAM DE
	jr L_BF39		;bf2b
L_BF2D:
	ld de,0396ah		;bf2d   ; ...o lo de antes
	ld hl,0e037h		;bf30
	ld bc,00005h		;bf33
	call 04013h		;bf36   ; a_vram: copia BC bytes de HL a la VRAM DE
L_BF39:
	call espera_stop		;bf39   ; espera_stop: un cuadro de pausa
	jr nc,L_BF13		;bf3c
	ld de,0396ah		;bf3e   ; al seguir, lo de antes en su sitio
	ld hl,0e037h		;bf41
	ld bc,00005h		;bf44
	jp 04013h		;bf47   ; a_vram: copia BC bytes de HL a la VRAM DE
espera_stop:		; un cuadro de pausa: cuenta el parpadeo; con STOP pulsada de nuevo (despues de soltarla) b1 funcion 4 y acarreo
	ld hl,0e07fh		;bf4a
	ld a,(hl)			;bf4d
	ld b,a			;bf4e
	inc a			;bf4f   ; la cuenta del parpadeo (bits 0-4)
	and 01fh		;bf50
	ld c,a			;bf52
	ld a,b			;bf53
	and 080h		;bf54
	or c			;bf56
	ld (hl),a			;bf57
	ld a,007h		;bf58   ; la fila 7
	call 00141h		;bf5a   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 4,a		;bf5d
	ex af,af'			;bf5f
	bit 7,(hl)		;bf60
	jr z,L_BF6E		;bf62
	ex af,af'			;bf64
	jr nz,L_BF73		;bf65
	ld a,024h		;bf67   ; otra vez STOP: b1 funcion 4 (el sonido sigue)
	call 04046h		;bf69   ; b1 funcion 0x04: sigue_sonido
	scf			;bf6c   ; acarreo: si
	ret			;bf6d
L_BF6E:
	ex af,af'			;bf6e
	jr z,L_BF73		;bf6f
	set 7,(hl)		;bf71   ; soltada: ya se puede volver a pulsar
L_BF73:
	call 04019h		;bf73   ; vdp_con_irq: R1 = 0xE2
	halt			;bf76   ; un cuadro (halt con la interrupcion)
	call 04010h		;bf77   ; vdp_sin_irq: R1 = 0xC2
	or a			;bf7a
	ret			;bf7b
pausa_limpia:		; la pausa con SELECT: sin el letrero
	ld a,025h		;bf7c
	call 04046h		;bf7e   ; b1 funcion 0x05: pausa_sonido
L_BF81:
	call espera_stop		;bf81   ; espera_stop: un cuadro de pausa
	jr nc,L_BF81		;bf84
	ret			;bf86

; ----------------------------------------------------------------------
; DATOS txt_pause: "PAUSE" y relleno 0xFF hasta el final del banco
;   0xbf87..0xc000  (121 bytes)
DATA_txt_pause:
	defb 050h,041h,055h,053h,045h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf87  PAUSE...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff7  .........
