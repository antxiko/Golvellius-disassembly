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
; DATOS mapa_cueva_0: el mapa de la cueva 0 (vertical: cada palabra es una
;   fila): 128 palabras (filas 1-128; la 0 no se lee y la 128 es la primera de
;   la siguiente); 12 casillas en los bits altos (1 pared), el suelo con
;   dibujo en el bit 15 y el enemigo en los 4 bajos
;   0x884b..0x894b  (256 bytes)
DATA_mapa_cueva_0:
	defw 08010h,0c030h,0e030h,0e030h,0f030h,0f830h,0f070h,0f070h	; 884b
	defw 0c030h,0f810h,0f070h,0e070h,0f030h,0e030h,0f010h,0f830h	; 885b
	defw 0e030h,0f010h,0f830h,0f030h,0e030h,0e070h,0e070h,0c070h	; 886b
	defw 0c070h,0c070h,0c070h,08030h,08030h,08030h,08010h,08010h	; 887b
	defw 0c011h,0c030h,08030h,0c030h,08031h,08030h,080f0h,081f0h	; 888b
	defw 083f1h,08ff0h,08ff0h,087f0h,083f1h,081f0h,080f0h,08070h	; 889b
	defw 0c071h,0c070h,0c070h,0e030h,0e031h,0c010h,0c010h,0c010h	; 88ab
	defw 0e011h,0e010h,0c010h,0f010h,0e011h,0e010h,0c010h,08010h	; 88bb
	defw 08011h,0e011h,0fe10h,0ff10h,0fe10h,0fe10h,0fc10h,0f810h	; 88cb
	defw 0f810h,0f010h,0e010h,0e011h,0c031h,0c030h,0e030h,0f030h	; 88db
	defw 0e032h,0c070h,0e070h,0f070h,0e072h,0c070h,0c070h,08030h	; 88eb
	defw 08032h,08030h,0c030h,0e070h,0c0f0h,081f1h,083f0h,087f0h	; 88fb
	defw 087f1h,087f2h,08ff0h,08ff0h,087f0h,087f0h,0c3f1h,0c3f0h	; 890b
	defw 0c1f0h,0c1f1h,0c1f0h,080f0h,080f0h,080f0h,080f0h,08070h	; 891b
	defw 08070h,08070h,08070h,08071h,08031h,0c031h,0f031h,0e032h	; 892b
	defw 0c032h,08010h,0c010h,0c010h,0e010h,0e012h,0e012h,0f012h	; 893b

; ----------------------------------------------------------------------
; DATOS mapa_cueva_1: el mapa de la cueva 1 (vertical: cada palabra es una
;   fila): 128 palabras (filas 1-128; la 0 no se lee y la 128 es la primera de
;   la siguiente); 12 casillas en los bits altos (1 pared), el suelo con
;   dibujo en el bit 15 y el enemigo en los 4 bajos
;   0x894b..0x8a4b  (256 bytes)
DATA_mapa_cueva_1:
	defw 08010h,08010h,08030h,08030h,0e010h,0f810h,0fc30h,0f830h	; 894b
	defw 0f010h,0f030h,0e030h,0c0f0h,081f0h,081f0h,0c0f0h,0e0f0h	; 895b
	defw 0f071h,0f871h,0f831h,0f811h,0f031h,0e011h,0e031h,0c071h	; 896b
	defw 0c0f1h,081f1h,083f1h,087f1h,0c3f2h,0c1f2h,0e0f2h,0f0f2h	; 897b
	defw 0f8f1h,0f8f1h,0f8f1h,0f8f0h,0f072h,0e072h,08032h,08030h	; 898b
	defw 08030h,0c030h,0e012h,0c012h,08012h,0c010h,0fe10h,0ff10h	; 899b
	defw 0fc10h,0f012h,08032h,08031h,08032h,08032h,08011h,08011h	; 89ab
	defw 08012h,08012h,09991h,09f92h,08f12h,08012h,08012h,0a012h	; 89bb
	defw 08012h,08012h,08812h,00012h,00012h,00112h,08011h,00011h	; 89cb
	defw 08052h,04011h,08011h,08112h,08012h,08010h,08411h,08010h	; 89db
	defw 09010h,08010h,08010h,08010h,08010h,08010h,08010h,08015h	; 89eb
	defw 08010h,08010h,08010h,08030h,080f0h,09ff0h,080f0h,08010h	; 89fb
	defw 0c010h,0fe10h,0ff10h,0fe10h,0fc10h,0fc10h,0fc10h,0fc30h	; 8a0b
	defw 0fc30h,0fc30h,0fc30h,0f870h,0e070h,08070h,08010h,08010h	; 8a1b
	defw 08010h,08010h,0c030h,0c030h,0e070h,0e070h,0f0f0h,0f9f0h	; 8a2b
	defw 0f0f0h,0e070h,0c030h,08010h,08010h,08010h,0c030h,0e030h	; 8a3b

; ----------------------------------------------------------------------
; DATOS mapa_cueva_2: el mapa de la cueva 2 (vertical: cada palabra es una
;   fila): 256 palabras (filas 1-256; la 0 no se lee y la 256 es la primera de
;   la siguiente); 12 casillas en los bits altos (1 pared), el suelo con
;   dibujo en el bit 15 y el enemigo en los 4 bajos
;   0x8a4b..0x8c4b  (512 bytes)
DATA_mapa_cueva_2:
	defw 08010h,08010h,08030h,08030h,08070h,08070h,080f0h,080f0h	; 8a4b
	defw 081f0h,083f0h,087f0h,08ff0h,09fd0h,0bf90h,0bf10h,0be10h	; 8a5b
	defw 0bc11h,0b811h,0b011h,08011h,08011h,08011h,08011h,08011h	; 8a6b
	defw 08011h,09111h,09111h,09111h,09111h,09111h,09111h,09111h	; 8a7b
	defw 08010h,08010h,08510h,08510h,0cd90h,0f8f0h,08010h,08010h	; 8a8b
	defw 08010h,08010h,08010h,08910h,08910h,08990h,09990h,0b9d0h	; 8a9b
	defw 0f0f0h,08010h,08010h,08890h,08890h,08890h,09090h,090d0h	; 8aab
	defw 08f10h,08010h,08010h,08013h,08010h,0c013h,0c010h,08013h	; 8abb
	defw 08010h,08013h,08030h,08033h,08010h,08013h,08810h,08013h	; 8acb
	defw 09410h,08013h,08010h,08010h,083f0h,08010h,08011h,09c10h	; 8adb
	defw 0be10h,0be10h,0be10h,09c10h,0c050h,0c090h,0c110h,0e210h	; 8aeb
	defw 0e410h,0e410h,0e210h,0e110h,0e0d0h,0c070h,083f0h,09ff0h	; 8afb
	defw 0bff0h,09ff0h,0c3f0h,0f8f0h,0fe70h,0ff30h,0ffb0h,0ffb0h	; 8b0b
	defw 0ffb0h,0ffb0h,0ef90h,0d590h,0eb90h,0d590h,0ef90h,0ff90h	; 8b1b
	defw 0ff10h,0f013h,0c013h,08013h,08033h,08033h,08033h,08033h	; 8b2b
	defw 08033h,08070h,081f0h,087f0h,087f0h,08ff0h,09ff0h,09ff0h	; 8b3b
	defw 09ff0h,08ff0h,0c1f0h,0e0f0h,0f8f0h,0f8f0h,0e070h,0c030h	; 8b4b
	defw 08030h,08010h,00010h,00012h,00010h,08010h,08612h,08f10h	; 8b5b
	defw 08f12h,08610h,08010h,08010h,0c032h,0c070h,0e0f0h,0c1f0h	; 8b6b
	defw 087f0h,08ff0h,09ff0h,09c70h,08830h,08810h,08010h,08010h	; 8b7b
	defw 08010h,0c110h,0ff10h,0ff10h,0fe10h,0fc10h,0f810h,0f010h	; 8b8b
	defw 0e030h,0c030h,08030h,081f0h,083f0h,080f1h,08031h,08011h	; 8b9b
	defw 04011h,04071h,040f2h,000f2h,00072h,00032h,00032h,000f0h	; 8bab
	defw 007f0h,00ff0h,00e30h,00c10h,00c10h,00c10h,00610h,00610h	; 8bbb
	defw 00616h,00610h,00610h,00610h,00610h,00e10h,00610h,00610h	; 8bcb
	defw 00610h,00610h,00610h,00610h,00610h,00310h,00610h,00310h	; 8bdb
	defw 00010h,00010h,00010h,00010h,00010h,00010h,00c10h,00610h	; 8beb
	defw 00610h,00610h,00310h,00610h,00610h,00310h,00610h,00610h	; 8bfb
	defw 00c30h,00c30h,00c30h,00c70h,00cf0h,00cf0h,00670h,00630h	; 8c0b
	defw 00c70h,00cf0h,00df0h,00df0h,00cf0h,00cf0h,00c70h,00630h	; 8c1b
	defw 00610h,00310h,00610h,00610h,00610h,00310h,00190h,00310h	; 8c2b
	defw 00310h,00010h,00010h,00010h,00010h,00010h,00010h,00010h	; 8c3b

; ----------------------------------------------------------------------
; DATOS mapa_cueva_3: el mapa de la cueva 3 (vertical: cada palabra es una
;   fila): 512 palabras (filas 1-512; la 0 no se lee y la 512 es la primera de
;   la siguiente); 12 casillas en los bits altos (1 pared), el suelo con
;   dibujo en el bit 15 y el enemigo en los 4 bajos
;   0x8c4b..0x904b  (1024 bytes)
DATA_mapa_cueva_3:
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08010h,08010h	; 8c4b
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08010h,08010h	; 8c5b
	defw 08011h,0c012h,08011h,0e012h,08011h,0f012h,08010h,0f810h	; 8c6b
	defw 08010h,0fc10h,08011h,0fc12h,08011h,0f812h,08011h,0f112h	; 8c7b
	defw 08010h,08010h,09050h,08010h,08011h,08012h,0c033h,08012h	; 8c8b
	defw 08013h,08012h,08010h,08010h,08010h,0c0f3h,0c1f2h,0c7f0h	; 8c9b
	defw 087f0h,083f2h,083f0h,087f3h,087f1h,081f0h,080f3h,081f2h	; 8cab
	defw 087f3h,087f0h,087f0h,087f1h,081f0h,081f3h,083f0h,087f2h	; 8cbb
	defw 0c7f3h,0e3f2h,0e7f0h,0c3f1h,083f1h,087f0h,087f1h,083f0h	; 8ccb
	defw 081f2h,080f3h,08072h,08030h,0c032h,0e030h,0f012h,0f810h	; 8cdb
	defw 0fc12h,0f812h,0fc13h,0f811h,0fc11h,0f813h,0fc14h,0fe14h	; 8ceb
	defw 0fe10h,0fe14h,0fc13h,0fe14h,0fc10h,0fe10h,0fc10h,0fe14h	; 8cfb
	defw 0fc90h,0f814h,0f814h,0fc14h,0fc10h,0f810h,0f874h,0f8f4h	; 8d0b
	defw 0fcf0h,0f9f4h,0f1f3h,0f3f2h,0e3f1h,0f0f0h,0f870h,0fc70h	; 8d1b
	defw 0fe70h,0fef0h,0ec70h,0c870h,0c074h,0c071h,0c034h,0c031h	; 8d2b
	defw 08034h,08031h,08034h,08031h,08010h,08010h,08010h,08010h	; 8d3b
	defw 08014h,08012h,08014h,08012h,0c014h,0c012h,0c014h,0c032h	; 8d4b
	defw 0e070h,0e0f0h,0e0f0h,0e1f0h,0f0f0h,0f1f0h,0f1f4h,0f3f2h	; 8d5b
	defw 0e3f4h,0e3f2h,0e1f4h,0c7f2h,0cff4h,087f0h,083f0h,081f0h	; 8d6b
	defw 081f0h,0e0f4h,0e0f0h,0e070h,0c030h,0c034h,0c030h,0c030h	; 8d7b
	defw 0c034h,0c073h,0c0f4h,0c1f3h,083f4h,087f3h,08ff0h,09ff0h	; 8d8b
	defw 081f3h,08073h,08033h,08633h,08c13h,09810h,09990h,0b0d0h	; 8d9b
	defw 0b0d0h,0b010h,09810h,08c10h,08330h,08190h,080d0h,0a190h	; 8dab
	defw 08310h,08630h,08c72h,08cf1h,08cf2h,09cf1h,08870h,08070h	; 8dbb
	defw 08030h,08031h,08131h,08110h,0c310h,0ff10h,08310h,08010h	; 8dcb
	defw 08010h,08010h,08c10h,08c10h,08630h,087f0h,087f0h,08030h	; 8ddb
	defw 08010h,08013h,08010h,09250h,09250h,09253h,09250h,09253h	; 8deb
	defw 09210h,0d213h,0d210h,0da33h,09273h,09273h,09273h,09cf3h	; 8dfb
	defw 0c5f0h,0e5f3h,0c1f0h,0c3f3h,087f0h,087f3h,08ff0h,0bff3h	; 8e0b
	defw 080f0h,08073h,0c070h,0e033h,0f030h,0fc33h,0fc30h,0f833h	; 8e1b
	defw 0f034h,0e073h,0e0f4h,0c0f3h,0c1f0h,0c3f0h,0c1f4h,080f3h	; 8e2b
	defw 080f2h,08071h,08072h,0c073h,0e074h,0f070h,0f870h,0fc70h	; 8e3b
	defw 0fc70h,0fc70h,0fc74h,0f873h,0f872h,0f011h,0f070h,0e070h	; 8e4b
	defw 0e070h,0e070h,0c030h,0c030h,0c030h,0c030h,0c030h,08030h	; 8e5b
	defw 08010h,08010h,08010h,08011h,08031h,08c31h,09e31h,0bf71h	; 8e6b
	defw 0bc71h,0b8d0h,090d0h,08190h,08190h,08310h,08610h,08c11h	; 8e7b
	defw 08c11h,09811h,09811h,08011h,08011h,08010h,08010h,08010h	; 8e8b
	defw 08010h,08010h,08010h,08010h,08010h,08013h,08013h,08013h	; 8e9b
	defw 08013h,08013h,0c013h,0f010h,0fc10h,0fe10h,0c610h,08210h	; 8eab
	defw 09210h,09210h,09210h,0fe13h,0c613h,08213h,09213h,08213h	; 8ebb
	defw 0c613h,0fe10h,0c210h,08210h,09e10h,08610h,0c210h,0f210h	; 8ecb
	defw 0c210h,08610h,09e10h,08212h,0c212h,0fe12h,08212h,08212h	; 8edb
	defw 08e12h,08e10h,0de10h,0fe10h,08210h,08210h,0fe10h,08210h	; 8eeb
	defw 08210h,0f210h,0f210h,0f210h,0fe10h,08210h,08210h,0aa10h	; 8efb
	defw 0aa12h,0aa12h,0fe12h,0fc12h,0fc12h,0f812h,0f810h,0f010h	; 8f0b
	defw 0f010h,0e010h,0e010h,0c010h,0c010h,0c010h,0c010h,0c010h	; 8f1b
	defw 0c011h,0c010h,08011h,08010h,08010h,08012h,08010h,08010h	; 8f2b
	defw 08011h,09f90h,08412h,08410h,087f0h,087f3h,0c3f0h,0f1f1h	; 8f3b
	defw 0c070h,08034h,08030h,08810h,08914h,09910h,0f9b0h,0f9f4h	; 8f4b
	defw 0f9f0h,0f0f0h,0f0f4h,0e0f0h,0e070h,0c070h,0c274h,08e10h	; 8f5b
	defw 09f10h,08f14h,08f10h,08610h,08f10h,08f14h,08f10h,08610h	; 8f6b
	defw 08e14h,08710h,08614h,08630h,00033h,04070h,071f0h,04072h	; 8f7b
	defw 00410h,00e10h,00e10h,04430h,06070h,071f0h,071f0h,071f0h	; 8f8b
	defw 060f0h,060f0h,06070h,04070h,04030h,04430h,00030h,00010h	; 8f9b
	defw 00097h,01010h,00110h,01010h,00010h,02050h,00210h,00050h	; 8fab
	defw 00010h,01090h,00010h,00210h,00850h,00010h,02210h,00050h	; 8fbb
	defw 00010h,00810h,00010h,00210h,00010h,00010h,00490h,00010h	; 8fcb
	defw 00010h,00810h,00090h,00010h,02010h,00010h,00010h,00010h	; 8fdb
	defw 00010h,01010h,00010h,00010h,00090h,00010h,00010h,00110h	; 8feb
	defw 00010h,00410h,00010h,00010h,00010h,00010h,01010h,00010h	; 8ffb
	defw 00010h,00210h,00010h,00010h,00010h,00010h,00010h,00050h	; 900b
	defw 00010h,00010h,00010h,00010h,00010h,00010h,00810h,00010h	; 901b
	defw 00010h,00010h,00010h,00810h,01c10h,00810h,00010h,00010h	; 902b
	defw 00010h,00010h,00090h,00010h,00010h,00050h,00010h,00010h	; 903b

; ----------------------------------------------------------------------
; DATOS mapa_cueva_4: el mapa de la cueva 4 (de lado: cada palabra es una
;   columna): 256 palabras (filas 1-256; la 0 no se lee y la 256 es la primera
;   de la siguiente); 12 casillas en los bits altos (1 pared), el suelo con
;   dibujo en el bit 15 y el enemigo en los 4 bajos
;   0x904b..0x924b  (512 bytes)
DATA_mapa_cueva_4:
	defw 08010h,08010h,08010h,08010h,0c010h,0c030h,0c030h,08010h	; 904b
	defw 08010h,08010h,08010h,08030h,0c070h,0c030h,0e010h,0c010h	; 905b
	defw 0c010h,0c070h,0c1f0h,0c070h,0c010h,0c010h,0c010h,080f0h	; 906b
	defw 08030h,08010h,087f0h,08030h,0c0f0h,0c030h,0c011h,0e3f0h	; 907b
	defw 0e0f0h,0c010h,0f010h,0f011h,0e0f0h,0e3f0h,0e030h,0f010h	; 908b
	defw 0f010h,0e010h,0c010h,0f031h,0f010h,0f830h,0f810h,0fc10h	; 909b
	defw 0fe11h,0fc10h,0fc10h,0fc10h,0ff10h,0ff10h,0ff90h,0fe11h	; 90ab
	defw 0fe10h,0f830h,0fe10h,0fe10h,0fe10h,0f810h,0e010h,0c010h	; 90bb
	defw 0c010h,0c012h,0c010h,0c010h,0e010h,0f010h,0fc11h,0f810h	; 90cb
	defw 0f830h,0f810h,0f070h,0f030h,0f0f0h,0e1f0h,083f0h,083f1h	; 90db
	defw 081f0h,08070h,080f0h,087f0h,08ff0h,083f0h,080f0h,08072h	; 90eb
	defw 08070h,08030h,08031h,08030h,08070h,080f0h,087f0h,08ff0h	; 90fb
	defw 087f0h,081f0h,081f4h,0e1f0h,0c0f0h,081f0h,083f0h,087f0h	; 910b
	defw 09ff0h,08ff0h,083f0h,081f4h,08070h,0c070h,0a030h,09030h	; 911b
	defw 08810h,08414h,09210h,09a10h,0ce10h,0ff10h,0ff10h,0ff10h	; 912b
	defw 0fe10h,0fe10h,0ff10h,0ff10h,0fe10h,08010h,08010h,08010h	; 913b
	defw 08010h,08010h,08010h,09010h,08010h,08210h,08014h,08810h	; 914b
	defw 08010h,08210h,08010h,08810h,08010h,08010h,08210h,08010h	; 915b
	defw 08010h,08014h,08410h,08410h,08410h,08410h,08410h,08010h	; 916b
	defw 08810h,08014h,08010h,08810h,08010h,08010h,08810h,0821ch	; 917b
	defw 08010h,0f070h,08010h,0e0f0h,08010h,0f030h,08010h,0f0f0h	; 918b
	defw 08010h,0e030h,08010h,0f073h,0c010h,0f830h,08010h,0f070h	; 919b
	defw 08010h,08010h,0f030h,0f030h,08010h,08010h,0e070h,0e070h	; 91ab
	defw 0c010h,0c010h,0f8f0h,0f8f0h,08010h,08011h,0f030h,0f830h	; 91bb
	defw 0e010h,0fc10h,08010h,0e031h,08010h,0c010h,0f830h,0e010h	; 91cb
	defw 0e010h,0c030h,0c070h,0c030h,0e010h,0f810h,0fc10h,0f810h	; 91db
	defw 0f810h,0f810h,0f810h,0fc11h,0fe10h,0fe10h,0fe11h,0fc10h	; 91eb
	defw 0ff10h,0ff11h,0f810h,0e010h,0f010h,0f810h,0fc10h,0fc11h	; 91fb
	defw 0fe10h,0f810h,0f812h,0fc10h,0fc10h,0fc10h,0fe10h,0fc10h	; 920b
	defw 0f010h,0f811h,0e010h,0e010h,0e010h,0f010h,0f010h,0f010h	; 921b
	defw 0f810h,0f810h,0fc10h,0fc14h,0fe10h,0fe10h,0ff10h,0ff30h	; 922b
	defw 0ff30h,0ff30h,0ff30h,0ff30h,0ff30h,0ff30h,0ff30h,0ff30h	; 923b

; ----------------------------------------------------------------------
; DATOS mapa_cueva_5: el mapa de la cueva 5 (de lado: cada palabra es una
;   columna): 256 palabras (filas 1-256; la 0 no se lee y la 256 es la primera
;   de la siguiente); 12 casillas en los bits altos (1 pared), el suelo con
;   dibujo en el bit 15 y el enemigo en los 4 bajos
;   0x924b..0x944b  (512 bytes)
DATA_mapa_cueva_5:
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08014h,0c010h	; 924b
	defw 0c010h,0c010h,0c014h,0c010h,0c010h,0c010h,0e014h,0e010h	; 925b
	defw 0f010h,0f810h,0f810h,0f814h,0f810h,0fc10h,0fe10h,0fe10h	; 926b
	defw 0fe14h,0fe10h,0fe10h,0fe10h,0ff10h,0ff10h,0ff10h,0ff14h	; 927b
	defw 0ff10h,0ff10h,08010h,08010h,08010h,08010h,0c010h,0c010h	; 928b
	defw 0c010h,0c010h,0c010h,0e010h,0f010h,0f010h,0f010h,0f010h	; 929b
	defw 0f014h,0f810h,0fc14h,0fc10h,0fc14h,0fe10h,0ff14h,0ff10h	; 92ab
	defw 0ff14h,0ff10h,0ff14h,0ff10h,0ff14h,08012h,08010h,0a010h	; 92bb
	defw 0a011h,0a010h,08011h,0a010h,0a011h,0a010h,09011h,08010h	; 92cb
	defw 09010h,09010h,09011h,08010h,08810h,08810h,08811h,08010h	; 92db
	defw 08810h,08811h,08410h,08010h,08410h,08410h,08411h,08010h	; 92eb
	defw 08210h,08210h,08210h,08010h,08210h,08210h,08110h,08010h	; 92fb
	defw 08110h,08110h,08110h,08010h,0f81bh,0fe10h,0ff10h,08310h	; 930b
	defw 08111h,08111h,08310h,0ff10h,0ff10h,0ff10h,08010h,08010h	; 931b
	defw 08010h,08010h,08030h,08030h,08070h,0c070h,0e0f0h,0f0f0h	; 932b
	defw 0f870h,0bc70h,09c70h,08c30h,08630h,08630h,08610h,08310h	; 933b
	defw 08110h,08110h,08130h,08130h,08230h,08230h,08470h,08470h	; 934b
	defw 084f0h,084f0h,084f0h,088f0h,089f0h,089f0h,089f0h,088f0h	; 935b
	defw 090f0h,088f0h,088f0h,09070h,0a030h,0a430h,0a430h,0a410h	; 936b
	defw 0a610h,0c410h,0c410h,0c410h,0c010h,0c010h,0c410h,08410h	; 937b
	defw 08410h,08410h,08410h,08610h,08610h,08610h,08e10h,08e10h	; 938b
	defw 08e10h,08e10h,08f10h,08f11h,08f10h,08f10h,08e10h,08710h	; 939b
	defw 08710h,08710h,0c210h,0e010h,0f810h,0fe10h,08f10h,09f10h	; 93ab
	defw 09e10h,09870h,0e1f0h,087f0h,09ff0h,08010h,08015h,08010h	; 93bb
	defw 08010h,0a010h,0a010h,0a810h,0a810h,0aa10h,0ea10h,0bb10h	; 93cb
	defw 0af10h,0bf10h,08710h,09e10h,08710h,08310h,08610h,09e10h	; 93db
	defw 08810h,0be10h,09e10h,08f14h,09e10h,08e14h,0bf10h,08210h	; 93eb
	defw 08710h,09f10h,09e34h,0bc34h,0b0f4h,0c3f4h,08ff0h,09e10h	; 93fb
	defw 09c10h,09811h,09010h,09f10h,09f91h,08e10h,08e10h,08f11h	; 940b
	defw 08c10h,08f10h,08e11h,08e10h,09c10h,09c10h,09c10h,08e10h	; 941b
	defw 08e10h,09c90h,09e10h,09d10h,09810h,09f10h,09b10h,09910h	; 942b
	defw 09310h,09450h,09a10h,09910h,09e90h,09310h,09090h,09010h	; 943b

; ----------------------------------------------------------------------
; DATOS mapa_cueva_6: el mapa de la cueva 6 (de lado: cada palabra es una
;   columna): 512 palabras (filas 1-512; la 0 no se lee y la 512 es la primera
;   de la siguiente); 12 casillas en los bits altos (1 pared), el suelo con
;   dibujo en el bit 15 y el enemigo en los 4 bajos
;   0x944b..0x984b  (1024 bytes)
DATA_mapa_cueva_6:
	defw 08010h,08010h,0c012h,08010h,08010h,08010h,0c012h,08010h	; 944b
	defw 08010h,08010h,0e012h,08010h,08010h,08010h,0e012h,08010h	; 945b
	defw 08010h,08010h,0f010h,08010h,08011h,08010h,0f010h,08010h	; 946b
	defw 08011h,08010h,0f810h,08010h,0c013h,08010h,0f810h,08010h	; 947b
	defw 0a010h,08010h,0fc10h,08010h,0a013h,08010h,0fc10h,08010h	; 948b
	defw 09010h,08010h,0fe10h,08010h,09010h,08010h,0fe10h,08010h	; 949b
	defw 0c010h,08810h,08010h,08210h,08010h,08110h,08310h,08f10h	; 94ab
	defw 0ff10h,08f10h,08310h,08110h,08110h,08110h,08010h,08210h	; 94bb
	defw 08210h,08210h,08010h,08410h,08411h,08410h,08411h,08410h	; 94cb
	defw 08010h,08210h,08210h,08210h,08010h,08110h,08110h,0ff10h	; 94db
	defw 08710h,0ff10h,08014h,08f10h,08f10h,08f10h,08014h,08f10h	; 94eb
	defw 08610h,08410h,08410h,08810h,09010h,09010h,08810h,08410h	; 94fb
	defw 08c10h,08c14h,08614h,08614h,08614h,08614h,08314h,08c14h	; 950b
	defw 08c14h,08614h,08414h,08414h,08414h,08414h,08814h,08814h	; 951b
	defw 08c14h,08c14h,08c14h,08c14h,08614h,08614h,08614h,08614h	; 952b
	defw 08414h,08414h,0c214h,0c210h,0c210h,08210h,08410h,08410h	; 953b
	defw 08810h,08810h,08410h,08c10h,09810h,09c10h,09810h,08c10h	; 954b
	defw 08c10h,08610h,08310h,08310h,08310h,08790h,08790h,08790h	; 955b
	defw 08f91h,08f91h,08f91h,0fff9h,08010h,087f0h,083f0h,083f0h	; 956b
	defw 0c1f0h,0c1f0h,0c0f0h,0e070h,0f030h,0f830h,0fe30h,0fe10h	; 957b
	defw 0ff10h,0ff10h,0ff10h,0ff30h,0f730h,08030h,09ff0h,09ff0h	; 958b
	defw 09ff0h,09ff0h,09ff0h,08ff0h,087f0h,0c7f4h,0c7f0h,0c7f0h	; 959b
	defw 0c3f0h,0e3f0h,0e3f0h,0e3f4h,0e1f0h,0f1f0h,0f1f4h,0f0f0h	; 95ab
	defw 0f8f0h,0f8f4h,0f870h,0fc70h,0fc30h,0fe14h,0ff10h,0ff30h	; 95bb
	defw 08030h,09ff0h,09013h,08410h,0c413h,0c210h,0a210h,0a110h	; 95cb
	defw 09113h,09090h,08893h,08850h,08450h,08433h,08230h,08210h	; 95db
	defw 08113h,0ff33h,08033h,08030h,08030h,08030h,08073h,080f3h	; 95eb
	defw 083f3h,087f0h,08ff0h,08ff0h,087f3h,083f3h,080f3h,08070h	; 95fb
	defw 08030h,08033h,08013h,0c013h,0c010h,0e010h,0e013h,0f013h	; 960b
	defw 0f813h,0fc10h,0fe10h,0ff10h,0ff11h,0e710h,0c311h,08710h	; 961b
	defw 08f10h,0bf10h,08f10h,08710h,08310h,08310h,08110h,08111h	; 962b
	defw 08110h,08710h,08110h,08111h,08011h,08110h,08310h,08110h	; 963b
	defw 08710h,08e11h,0f811h,0c111h,08310h,08710h,08910h,09211h	; 964b
	defw 09110h,08910h,09110h,09214h,08a10h,09210h,08a10h,09110h	; 965b
	defw 08a10h,09a10h,09210h,08a10h,08910h,08510h,08610h,08610h	; 966b
	defw 09a10h,08c10h,08c10h,08610h,08610h,08210h,08210h,08410h	; 967b
	defw 08810h,09011h,08c11h,08310h,08110h,08210h,08610h,08c10h	; 968b
	defw 08c10h,08414h,08210h,08110h,08110h,08210h,08411h,08210h	; 969b
	defw 08410h,08410h,08410h,08410h,08214h,08410h,08410h,08410h	; 96ab
	defw 0c012h,0c010h,0c010h,0e012h,0e010h,0f012h,0f810h,0fc12h	; 96bb
	defw 0fe10h,0fe12h,0be10h,09e10h,08e10h,09e10h,0be10h,0fc10h	; 96cb
	defw 0fc10h,0f810h,0f810h,0f010h,0f010h,0e010h,0e030h,0c070h	; 96db
	defw 08073h,080f3h,081f3h,083f3h,087f3h,08ff0h,09ff0h,08ff0h	; 96eb
	defw 087f0h,083f0h,081f0h,080f0h,08070h,080f0h,081f0h,083f0h	; 96fb
	defw 007f0h,08ff0h,007f0h,083f0h,007f0h,00ff0h,01ff0h,00ff0h	; 970b
	defw 007f0h,003f0h,001f7h,000f0h,001f0h,003f0h,007f0h,00ff0h	; 971b
	defw 00ff0h,08ff0h,00ff0h,09fd0h,01e10h,09c10h,01810h,09010h	; 972b
	defw 09813h,09c10h,09810h,09c13h,09f10h,09810h,09c13h,09e10h	; 973b
	defw 09813h,09010h,09810h,09c13h,09e10h,09f10h,09e13h,09c10h	; 974b
	defw 09810h,09c10h,09e13h,09c10h,09810h,09010h,09813h,09e10h	; 975b
	defw 09013h,09810h,09810h,09c13h,09610h,09310h,09113h,09310h	; 976b
	defw 09110h,09113h,09330h,09610h,09c13h,09810h,09010h,09013h	; 977b
	defw 09010h,09013h,09f90h,08ff3h,08030h,08090h,08813h,08010h	; 978b
	defw 09510h,08851h,08890h,08010h,09110h,08013h,08210h,0c010h	; 979b
	defw 08810h,08210h,09031h,08810h,08250h,08013h,08910h,08010h	; 97ab
	defw 0a090h,08411h,08090h,09014h,08130h,08810h,0c110h,08834h	; 97bb
	defw 08010h,0c111h,08050h,08850h,08013h,08010h,08110h,08210h	; 97cb
	defw 0a011h,08050h,09110h,08010h,08134h,08810h,08010h,0c110h	; 97db
	defw 09010h,08491h,08410h,08d13h,08810h,08510h,08014h,0c050h	; 97eb
	defw 08010h,08412h,08410h,08090h,08013h,09010h,08090h,08011h	; 97fb
	defw 08210h,0a010h,08053h,08810h,08050h,08913h,08010h,09210h	; 980b
	defw 08052h,08410h,08231h,09010h,08890h,08013h,08210h,09051h	; 981b
	defw 08410h,08091h,0a230h,08090h,08ad1h,08410h,09b30h,09010h	; 982b
	defw 09493h,09a10h,09131h,09010h,09450h,09112h,09810h,09090h	; 983b

; ----------------------------------------------------------------------
; DATOS mapa_cueva_7: el mapa de la cueva 7 (de lado: cada palabra es una
;   columna): 752 palabras (filas 1-768; la 0 no se lee y la 768 es la primera
;   de la siguiente); 12 casillas en los bits altos (1 pared), el suelo con
;   dibujo en el bit 15 y el enemigo en los 4 bajos
;   0x984b..0x9e2b  (1504 bytes)
DATA_mapa_cueva_7:
	defw 09ff0h,09ff0h,09ff0h,09bf0h,08000h,08000h,09ff3h,09ef0h	; 984b
	defw 09ff0h,09ff0h,09fb0h,09ff0h,09ff3h,09df0h,09ff0h,09ff0h	; 985b
	defw 08ff0h,08bf0h,08ff3h,08fb0h,08ff0h,08f70h,08ff0h,08bf0h	; 986b
	defw 08ff0h,08ff3h,08ff0h,08fd0h,08ff0h,08ff0h,08f70h,08ff0h	; 987b
	defw 085f3h,0c7f0h,0c7f0h,0c7b0h,0c7f0h,0c770h,0c7f0h,0c7f3h	; 988b
	defw 0c370h,0e3f0h,0e3d0h,0e370h,0e3f0h,0e3f0h,063f0h,0e3b0h	; 989b
	defw 0e1f0h,0f1f0h,0f1b0h,071f0h,0d1f0h,0f1f0h,071d0h,0f1f0h	; 98ab
	defw 0f0f0h,0f8b0h,0f8f0h,078f0h,068f0h,0f8d0h,078f0h,0f8f0h	; 98bb
	defw 0f870h,0ec50h,0fc70h,0bc70h,0f430h,0fe30h,0fe30h,05e30h	; 98cb
	defw 0fe10h,07710h,07f10h,0fd10h,0ff10h,0ef10h,0ff10h,0bf10h	; 98db
	defw 0ef10h,0ff10h,0fd14h,0ff14h,0ff14h,0fb14h,0df10h,0ff10h	; 98eb
	defw 0f730h,0ff30h,0fb30h,0de30h,0fe70h,0f670h,0be70h,0fc70h	; 98fb
	defw 0f4b0h,0fcf0h,0ecf0h,07cf0h,0fcf0h,03cf0h,0fcf0h,0e8f0h	; 990b
	defw 079f0h,0f9b0h,0d9f0h,079d0h,0f9f0h,0d9f0h,0f970h,0f1f0h	; 991b
	defw 0d3f0h,0f2f0h,0f3f0h,0f3b0h,0f3f0h,0d3f0h,0f3d0h,0e3f0h	; 992b
	defw 067f0h,0e770h,0e7f0h,0e6f3h,0e7f0h,0e7d0h,0e7f0h,0c6f3h	; 993b
	defw 0cfd0h,0cbf3h,0cfb0h,0cff0h,0cdf0h,0cff3h,0cfb0h,0cff0h	; 994b
	defw 0cfb0h,0cef0h,0cbf0h,0cff3h,0cff0h,0cdf0h,0cfb0h,08ef0h	; 995b
	defw 097f0h,09ff0h,09fb0h,09bf3h,09f70h,09ff0h,09df0h,09ff0h	; 996b
	defw 09f70h,09ff0h,097f0h,01fb0h,01ff0h,01ff0h,01ef0h,01ff0h	; 997b
	defw 09ff0h,01070h,01d70h,01ef0h,09ff0h,09c30h,09ed0h,09c30h	; 998b
	defw 09ff0h,098f0h,09770h,09770h,09ff0h,09ff0h,09ff0h,09ff0h	; 999b
	defw 09ff0h,09070h,09d70h,09d70h,09ff1h,09e10h,09df0h,09e10h	; 99ab
	defw 09ff0h,09770h,09870h,09f70h,09ff0h,09c10h,09ff0h,096f0h	; 99bb
	defw 09570h,09b70h,09ff0h,09c10h,09f70h,09c10h,09ff0h,09070h	; 99cb
	defw 09ff0h,09c10h,09fb0h,09f70h,09fb0h,09c10h,09ff0h,090f0h	; 99db
	defw 09b70h,090f0h,09ff0h,09ff0h,09ff2h,09ff0h,09ff0h,09ff2h	; 99eb
	defw 09ff0h,09ff0h,09ff2h,09ff0h,09ff0h,09ff2h,09ff0h,09ff0h	; 99fb
	defw 09ff0h,09ff0h,09ff0h,09ff3h,09ff0h,09ff0h,09ff0h,09ff0h	; 9a0b
	defw 09ff0h,01ff4h,01ff4h,01ff4h,01ff4h,01ff4h,01ff4h,01ff0h	; 9a1b
	defw 01ff4h,01ff4h,01ff4h,01ff4h,01ff4h,01ff4h,09ff0h,09ff0h	; 9a2b
	defw 09ff0h,09ff0h,09ff0h,09ff0h,09ff0h,09ff0h,09ff0h,09ff0h	; 9a3b
	defw 08ff0h,08ff0h,08ff0h,08ff0h,087f0h,087f0h,087f0h,083f0h	; 9a4b
	defw 083f0h,081f0h,080f0h,080f0h,08070h,08070h,08071h,08071h	; 9a5b
	defw 08030h,08030h,08030h,08030h,08030h,08030h,08030h,08630h	; 9a6b
	defw 08f14h,08f10h,08610h,08010h,0a014h,08010h,09814h,09810h	; 9a7b
	defw 08010h,0811ah,08110h,08110h,08110h,08110h,08110h,0c310h	; 9a8b
	defw 0ff10h,0ff10h,0ff10h,0ff10h,0ff10h,0ff10h,0ff10h,0ff10h	; 9a9b
	defw 0fe10h,0fe10h,0fc10h,0fc11h,0f810h,0f014h,0e010h,0c011h	; 9aab
	defw 08010h,08010h,08412h,08010h,08010h,08112h,08010h,08010h	; 9abb
	defw 08010h,08010h,0e011h,0f011h,0e011h,08010h,0f810h,08010h	; 9acb
	defw 08810h,08010h,08410h,08010h,08210h,08010h,08110h,08010h	; 9adb
	defw 08110h,08110h,08110h,08010h,08110h,08110h,08010h,08110h	; 9aeb
	defw 08110h,08110h,08010h,08210h,08210h,08210h,08010h,08210h	; 9afb
	defw 08010h,08410h,08410h,08010h,08210h,08210h,08210h,08010h	; 9b0b
	defw 08210h,08210h,08210h,08010h,08410h,08410h,08410h,08010h	; 9b1b
	defw 08010h,08410h,08010h,08010h,08410h,08010h,08010h,08410h	; 9b2b
	defw 08010h,08010h,08410h,08010h,08010h,08410h,08010h,08210h	; 9b3b
	defw 08210h,08110h,08211h,08110h,08011h,08110h,08211h,08110h	; 9b4b
	defw 08011h,08110h,08211h,08110h,08010h,08110h,08010h,08110h	; 9b5b
	defw 0f811h,0ff10h,0bf10h,08f10h,08f10h,09f10h,08310h,08f10h	; 9b6b
	defw 08710h,09f10h,08710h,08e12h,08612h,08e12h,08410h,08c10h	; 9b7b
	defw 09810h,08810h,0b830h,09830h,0f830h,0f830h,0f030h,0f030h	; 9b8b
	defw 0f070h,0f070h,0f070h,0f070h,0f070h,0e070h,0e072h,0e070h	; 9b9b
	defw 0e0f0h,0e0f2h,0e0f0h,0c0f0h,0c0f0h,0c1f0h,0c1f2h,0c1f0h	; 9bab
	defw 0c1f0h,0c1f0h,0c1f0h,081f0h,081f0h,081f0h,080f0h,080f2h	; 9bbb
	defw 080f0h,080f0h,09ff0h,09811h,090f0h,09811h,09c70h,09831h	; 9bcb
	defw 09070h,099f1h,09030h,09c71h,09810h,090f1h,09830h,09c71h	; 9bdb
	defw 091f1h,09830h,09070h,09ff1h,08070h,080f1h,08030h,08070h	; 9beb
	defw 08030h,081f0h,08030h,08031h,080f0h,0e070h,0e1f0h,08034h	; 9bfb
	defw 08010h,0e010h,0e010h,080f4h,080f0h,0e0f0h,0e0f0h,080f0h	; 9c0b
	defw 080f4h,0e0ffh,0e0f0h,080f0h,080f4h,0e0f0h,0e0f0h,080f4h	; 9c1b
	defw 080f0h,0e0f0h,0e0f0h,080f0h,080f4h,081f0h,080f0h,080f0h	; 9c2b
	defw 081f0h,081f0h,081f0h,080f0h,080f0h,080f0h,080f0h,080f0h	; 9c3b
	defw 087f0h,087f0h,087f0h,087f0h,0c3f0h,0c3f0h,0c3f0h,0c3f4h	; 9c4b
	defw 0e1f0h,0e1f0h,0e1f0h,0e1f0h,0f0f4h,0f0f0h,0f0f0h,0f0f0h	; 9c5b
	defw 0f874h,0f870h,0f870h,0f870h,0fc30h,0fc30h,0fc34h,0fc30h	; 9c6b
	defw 0f810h,0f810h,0f010h,0f010h,0e010h,0e010h,0c010h,0c010h	; 9c7b
	defw 08090h,08010h,0c411h,0e010h,0c111h,08410h,0c070h,08030h	; 9c8b
	defw 0e010h,08210h,0c010h,08090h,0c410h,08010h,0c030h,0c270h	; 9c9b
	defw 08470h,0c030h,0e010h,0e210h,0c030h,08070h,08430h,0c010h	; 9cab
	defw 08030h,08210h,0c030h,08410h,0c070h,0e010h,0c210h,08010h	; 9cbb
	defw 08873h,08033h,0c013h,0e233h,08073h,08830h,0c110h,08010h	; 9ccb
	defw 0c033h,0e273h,0c033h,08013h,0c273h,08030h,08210h,0c090h	; 9cdb
	defw 08410h,0c070h,0e033h,0c213h,08033h,0c213h,08013h,08030h	; 9ceb
	defw 0e410h,08010h,0c110h,08013h,0c033h,08133h,0c073h,0e0f3h	; 9cfb
	defw 0f1f0h,0f0f0h,0e030h,0c0f3h,0e070h,0f010h,0c0f3h,0e1f0h	; 9d0b
	defw 0c0f0h,0e073h,0c070h,0e0f0h,0c073h,081f0h,0e070h,0f8f3h	; 9d1b
	defw 0e1f3h,0c070h,0f030h,0c073h,0e030h,0c1f0h,0e0f3h,0f030h	; 9d2b
	defw 0e070h,0e033h,0c1f0h,0c070h,0e033h,080f0h,0e030h,080f3h	; 9d3b
	defw 0c3f0h,0e1f0h,0f073h,0e010h,0f0f0h,08073h,0c010h,0e0f0h	; 9d4b
	defw 0c033h,0f070h,081f0h,0c7f3h,08ff0h,081f0h,0c1f3h,0e3f0h	; 9d5b
	defw 0c7f0h,0c7f0h,0c3f3h,081f0h,081f0h,080f3h,080f0h,08070h	; 9d6b
	defw 08070h,08070h,08030h,08030h,08030h,08030h,08070h,08070h	; 9d7b
	defw 080f0h,081f0h,081f0h,083f0h,0c7f0h,0c7f0h,0c3f0h,0e1fdh	; 9d8b
	defw 0c1f0h,0c0f0h,0c070h,08070h,08030h,08030h,08030h,08030h	; 9d9b
	defw 08070h,08070h,080f0h,081f0h,081f0h,083f0h,087f0h,007f0h	; 9dab
	defw 003f0h,001f0h,001f0h,000f0h,00070h,00070h,00030h,00038h	; 9dbb
	defw 00030h,00030h,00070h,00070h,000f0h,001f0h,001f0h,003f0h	; 9dcb
	defw 047f0h,0c7f0h,0c3f0h,0e1f0h,0c1f0h,0c0f0h,0c070h,08070h	; 9ddb
	defw 08030h,08030h,0c3f0h,0c7f0h,0c0f0h,08010h,0c3f0h,08030h	; 9deb
	defw 08010h,08010h,08011h,0c011h,08011h,08010h,08010h,08030h	; 9dfb
	defw 08010h,08010h,08010h,0c010h,0a030h,0b073h,090d3h,088b3h	; 9e0b
	defw 08913h,08913h,08913h,08913h,08913h,08913h,0f9f3h,0f9f3h	; 9e1b

; ----------------------------------------------------------------------
; DATOS mapa_cueva_8: el mapa de la cueva 8 (de lado: cada palabra es una
;   columna): 1280 palabras (filas 1-1280; la 0 no se lee y la 1280 es la
;   primera de la siguiente); 12 casillas en los bits altos (1 pared), el
;   suelo con dibujo en el bit 15 y el enemigo en los 4 bajos
;   0x9e2b..0xa82b  (2560 bytes)
DATA_mapa_cueva_8:
	defw 08010h,08010h,08010h,08030h,08030h,08030h,08070h,08070h	; 9e2b
	defw 080f0h,081f0h,083f0h,08ff0h,09ff0h,09ff0h,09ff0h,09ff0h	; 9e3b
	defw 09ff0h,09ff0h,09ff0h,09ff0h,09ff0h,09ff0h,09ff0h,09ff0h	; 9e4b
	defw 09ff0h,09ff0h,09ff0h,09ff0h,09ff0h,09ff0h,09ff0h,09ff0h	; 9e5b
	defw 09ff0h,00010h,00210h,01010h,0ff14h,0ff14h,0ff14h,0ff10h	; 9e6b
	defw 00010h,09ff0h,00010h,00210h,01010h,0ff14h,0ff14h,0ff14h	; 9e7b
	defw 0fb10h,0f110h,0f110h,0f110h,0f110h,0e310h,0e310h,0c710h	; 9e8b
	defw 0c710h,08710h,09f10h,08012h,08012h,08012h,0f870h,0e0f0h	; 9e9b
	defw 0e3f0h,0e3f0h,0e3f0h,0e3f0h,0e3f0h,0e3f0h,0e1f0h,0a1f0h	; 9eab
	defw 090f0h,090f0h,08870h,08470h,08430h,08230h,08110h,08114h	; 9ebb
	defw 08110h,08110h,08211h,08110h,08211h,08110h,08110h,08110h	; 9ecb
	defw 0c110h,08110h,08110h,08211h,08110h,08211h,0c110h,08110h	; 9edb
	defw 08211h,08110h,08214h,08210h,08110h,08211h,08110h,08110h	; 9eeb
	defw 08210h,08214h,08110h,08210h,08210h,08411h,08210h,08410h	; 9efb
	defw 08810h,08810h,08410h,08210h,08210h,08110h,08110h,08110h	; 9f0b
	defw 08110h,08110h,08114h,08110h,08110h,08110h,08010h,0f110h	; 9f1b
	defw 0f114h,0f110h,0f110h,0f110h,0e110h,0e110h,0c110h,0c110h	; 9f2b
	defw 08110h,08110h,08110h,081b1h,0c3f0h,0f7feh,083f0h,083f0h	; 9f3b
	defw 083f0h,08011h,08011h,083f0h,083f0h,08011h,08011h,083f0h	; 9f4b
	defw 083f0h,08011h,08011h,083f0h,083f0h,08011h,08011h,083f0h	; 9f5b
	defw 083f0h,08011h,08011h,083f0h,083f0h,08011h,08011h,083f0h	; 9f6b
	defw 083f0h,08011h,08011h,083f0h,083f0h,08011h,08011h,087f0h	; 9f7b
	defw 087f0h,08010h,08010h,08010h,08010h,08010h,087f0h,087f0h	; 9f8b
	defw 087f0h,08010h,08010h,08010h,08010h,08010h,087f0h,087f0h	; 9f9b
	defw 087f0h,087f0h,087f0h,087f0h,087f0h,087f0h,087f0h,087f0h	; 9fab
	defw 087f0h,08010h,08015h,08010h,08010h,08010h,09010h,09010h	; 9fbb
	defw 08813h,08813h,08410h,08413h,08210h,08213h,08110h,08113h	; 9fcb
	defw 08110h,08110h,08113h,08110h,08113h,08110h,08113h,08110h	; 9fdb
	defw 08213h,08210h,08210h,08210h,08210h,08210h,08111h,08111h	; 9feb
	defw 08210h,08210h,08110h,08110h,08110h,08110h,08110h,08210h	; 9ffb
	defw 08410h,08410h,08210h,08214h,08210h,08110h,08110h,08110h	; a00b
	defw 08110h,08110h,08212h,08110h,08210h,08210h,08112h,08110h	; a01b
	defw 08210h,08110h,08110h,08110h,08110h,08210h,08210h,08410h	; a02b
	defw 08410h,08830h,08872h,08830h,09010h,08c10h,08332h,080f0h	; a03b
	defw 08070h,08030h,08010h,08010h,08231h,08771h,08dd1h,08891h	; a04b
	defw 08010h,08010h,08231h,08771h,08dd1h,08891h,08010h,08010h	; a05b
	defw 08231h,08771h,08dd1h,08891h,08010h,08010h,08231h,08771h	; a06b
	defw 08dd1h,08891h,08010h,08010h,08010h,08010h,08010h,08411h	; a07b
	defw 08010h,09110h,08110h,08110h,0f910h,0fd10h,0fd10h,09d10h	; a08b
	defw 09d10h,09d10h,08f10h,08f10h,08f10h,08e10h,09e10h,08f10h	; a09b
	defw 08710h,08e11h,08710h,08e10h,08614h,08310h,08610h,08310h	; a0ab
	defw 08110h,08214h,08210h,08210h,08410h,08214h,08410h,08210h	; a0bb
	defw 08610h,08314h,08610h,08710h,08e10h,08710h,08e14h,08610h	; a0cb
	defw 08310h,08310h,08314h,08310h,08010h,08014h,08810h,08010h	; a0db
	defw 0fe10h,0fe10h,0fe10h,0fe10h,0fe10h,08412h,08412h,0fe10h	; a0eb
	defw 0fe10h,0fe10h,0fe10h,08412h,08412h,0fe10h,0fe10h,08412h	; a0fb
	defw 0ff10h,0ff10h,0ff10h,08010h,08010h,08010h,08010h,08010h	; a10b
	defw 08010h,08010h,0c010h,0c010h,0a010h,0a010h,09010h,09010h	; a11b
	defw 08810h,08810h,08410h,08414h,08210h,08210h,08110h,08110h	; a12b
	defw 08110h,08110h,0c110h,0c110h,0a010h,0a010h,09010h,09010h	; a13b
	defw 08810h,08810h,08410h,08410h,08210h,08210h,08110h,08110h	; a14b
	defw 08110h,08110h,0c110h,0c114h,0a010h,0a010h,09010h,09010h	; a15b
	defw 08810h,08810h,08410h,08410h,08210h,08210h,08210h,08110h	; a16b
	defw 08110h,08110h,08110h,08110h,08114h,08210h,08210h,08210h	; a17b
	defw 08410h,08410h,08810h,08810h,09010h,09010h,0a010h,0a010h	; a18b
	defw 0c010h,0c010h,0c012h,0c010h,0c010h,08010h,08070h,08010h	; a19b
	defw 08010h,08010h,08010h,08812h,08010h,08010h,08010h,08010h	; a1ab
	defw 08010h,08112h,08010h,08010h,08010h,08010h,08010h,08010h	; a1bb
	defw 08030h,08010h,08010h,08010h,08010h,08010h,08092h,08010h	; a1cb
	defw 08010h,08010h,08010h,08010h,08010h,08052h,08010h,08010h	; a1db
	defw 08010h,08010h,08030h,08010h,08010h,08010h,08010h,08052h	; a1eb
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08092h,08010h	; a1fb
	defw 08010h,08010h,08010h,08010h,08010h,08030h,08010h,08010h	; a20b
	defw 08010h,08010h,08010h,08010h,08112h,08010h,08010h,08010h	; a21b
	defw 08010h,08010h,08010h,08412h,08010h,08010h,08010h,08010h	; a22b
	defw 08092h,08010h,08010h,08010h,08010h,08112h,08010h,08010h	; a23b
	defw 08010h,08010h,08010h,08010h,08010h,09012h,08010h,08812h	; a24b
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08010h,08010h	; a25b
	defw 08010h,08010h,08010h,08092h,08010h,08010h,08010h,08092h	; a26b
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08010h,08010h	; a27b
	defw 0e010h,0e010h,0e013h,0e010h,0e013h,0e010h,0e010h,0e013h	; a28b
	defw 0e010h,0e013h,0e010h,0e013h,0e010h,0e010h,0e010h,0e010h	; a29b
	defw 08010h,0a010h,08010h,0f81bh,0f810h,0f810h,0f810h,0f810h	; a2ab
	defw 0f810h,08010h,08010h,08010h,08010h,083f0h,083f0h,083f0h	; a2bb
	defw 08010h,0c010h,08011h,0c010h,08011h,0c010h,08011h,0c010h	; a2cb
	defw 08011h,0c010h,08011h,0c010h,08011h,0c010h,08011h,0c010h	; a2db
	defw 080f1h,0c0f0h,0c0f0h,0e0f0h,0f0f0h,0f0f0h,0e0f0h,0c0f0h	; a2eb
	defw 0c0f0h,0e0f0h,0e0f0h,0f0f0h,0f8f0h,0f8f0h,0f0f0h,0e0f0h	; a2fb
	defw 0c070h,0c070h,0c030h,0e030h,0e030h,0e030h,0f030h,0f010h	; a30b
	defw 0f810h,0f810h,0f010h,0f010h,0e010h,0e010h,06010h,04010h	; a31b
	defw 04010h,04010h,00010h,00010h,00015h,00010h,00010h,00010h	; a32b
	defw 04030h,04030h,04030h,04030h,0c030h,0c030h,0e070h,0e070h	; a33b
	defw 0e070h,0e070h,0e070h,0e070h,0f0f0h,0f0f0h,0f0f0h,0f8f1h	; a34b
	defw 0f1f0h,0f1f0h,0f1f0h,0e3f0h,0e3f0h,0e3f0h,0e3f0h,0c7f0h	; a35b
	defw 0cff0h,0cff0h,0cff0h,08ff0h,09ff0h,09ff0h,08ff0h,087f0h	; a36b
	defw 0c7f1h,0c7f0h,0c3f0h,0e3f1h,0e1f0h,0f1f1h,0f0f0h,0f8f1h	; a37b
	defw 0f8f0h,0f8f0h,0f870h,0fc71h,0fc70h,0fc30h,0fe31h,0fe30h	; a38b
	defw 0fe30h,0fe10h,0ff11h,0ff10h,0ff10h,0ff10h,0ff10h,0ff10h	; a39b
	defw 0ff30h,0ff30h,0ff30h,0ff30h,0fe30h,0fe30h,0fe30h,0fe70h	; a3ab
	defw 0fc70h,0fc70h,0fc70h,0fc70h,0f870h,0f870h,0f8f3h,0f8f0h	; a3bb
	defw 0f070h,0f073h,0f070h,0f073h,0e030h,0e033h,0e030h,0e033h	; a3cb
	defw 0c030h,0c013h,0c013h,0c013h,08013h,08013h,08013h,08013h	; a3db
	defw 08013h,08013h,08013h,09113h,09093h,0c8b3h,0f873h,0fc73h	; a3eb
	defw 0fc73h,0fc73h,0fc73h,0fc73h,0fc73h,0fc73h,0fc70h,0fc70h	; a3fb
	defw 0f8f0h,0f8f0h,0f8f3h,0f1f3h,0f1f3h,0f1f3h,0e0f3h,0e0f3h	; a40b
	defw 0c073h,0c070h,08030h,08030h,08913h,08913h,08913h,08913h	; a41b
	defw 08010h,08010h,08910h,08913h,08913h,08913h,08010h,08010h	; a42b
	defw 08010h,08010h,08890h,08890h,08894h,08890h,08010h,08010h	; a43b
	defw 08010h,08014h,08013h,09110h,09114h,09110h,09113h,08010h	; a44b
	defw 08014h,08010h,08013h,08010h,08014h,09113h,09110h,09110h	; a45b
	defw 09110h,08014h,08010h,08013h,08010h,08014h,08890h,08893h	; a46b
	defw 08890h,08894h,08890h,08013h,08010h,08014h,08010h,09090h	; a47b
	defw 09090h,09091h,09092h,09093h,08014h,08013h,08012h,08011h	; a48b
	defw 08011h,08012h,08893h,08894h,08894h,08893h,08892h,08011h	; a49b
	defw 0c010h,0c010h,0e030h,0f030h,0f830h,0f831h,0fc70h,0fc70h	; a4ab
	defw 0fc71h,0f830h,0f830h,0f030h,0e030h,0c010h,08010h,08013h	; a4bb
	defw 080f0h,081f2h,081f0h,081f0h,080f0h,08012h,08010h,08010h	; a4cb
	defw 08390h,087d0h,087d1h,087d0h,08390h,08010h,08010h,08010h	; a4db
	defw 08010h,08010h,08010h,08e10h,09f10h,09f12h,09f10h,08e10h	; a4eb
	defw 08010h,08010h,08010h,08010h,08010h,0c010h,0e010h,0e012h	; a4fb
	defw 0e010h,0c010h,08010h,08010h,08010h,08010h,08010h,08010h	; a50b
	defw 08010h,08411h,08010h,08010h,08010h,08010h,08010h,08010h	; a51b
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08810h,08c10h	; a52b
	defw 08e14h,09c90h,08fd4h,08770h,08fb0h,08ff0h,08ef0h,09f70h	; a53b
	defw 09e50h,09410h,09013h,09013h,09013h,09833h,097d3h,09013h	; a54b
	defw 09013h,09013h,09833h,097d3h,09013h,09013h,09013h,09833h	; a55b
	defw 097d3h,09013h,09013h,09013h,09833h,097d3h,09013h,09013h	; a56b
	defw 09013h,09833h,097d3h,09013h,09013h,09013h,09833h,097d3h	; a57b
	defw 09013h,09013h,09013h,09833h,097d3h,09013h,09013h,09013h	; a58b
	defw 09833h,097d3h,09013h,09013h,09013h,09833h,097d3h,09013h	; a59b
	defw 09013h,09013h,08c33h,08bd3h,08413h,08413h,08213h,08313h	; a5ab
	defw 081f3h,08093h,08073h,08053h,08033h,08013h,08013h,08013h	; a5bb
	defw 08013h,08013h,08053h,08013h,08013h,08010h,08010h,08010h	; a5cb
	defw 08010h,08010h,08030h,08010h,08010h,08010h,08010h,08010h	; a5db
	defw 08010h,08010h,00010h,00030h,00010h,00010h,00016h,00010h	; a5eb
	defw 00010h,00030h,00010h,00010h,00010h,08010h,08010h,08010h	; a5fb
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08010h,08010h	; a60b
	defw 08050h,08010h,08011h,08010h,08010h,08010h,08010h,08010h	; a61b
	defw 08010h,08011h,08010h,08010h,08031h,08010h,08010h,08010h	; a62b
	defw 08011h,08010h,08010h,08010h,08011h,08010h,08010h,08011h	; a63b
	defw 08010h,08010h,08011h,08010h,08010h,08010h,08011h,08010h	; a64b
	defw 08010h,08010h,08011h,08010h,08010h,08010h,08050h,08010h	; a65b
	defw 08010h,08010h,0c03dh,0c030h,0c030h,0c030h,0c030h,0c030h	; a66b
	defw 0c030h,0c030h,0c030h,0c070h,0c030h,0c030h,0c030h,0c030h	; a67b
	defw 0c030h,0c030h,0c030h,0c030h,0c0b0h,0c030h,0c030h,0c030h	; a68b
	defw 0c030h,0c030h,0c030h,0c030h,0c030h,0c030h,0c030h,0c0b0h	; a69b
	defw 08010h,08110h,08010h,08010h,08030h,08010h,08010h,08010h	; a6ab
	defw 08010h,08010h,08110h,08010h,08010h,08010h,08010h,08010h	; a6bb
	defw 08013h,08053h,08013h,08010h,08013h,08010h,08013h,08010h	; a6cb
	defw 08013h,08010h,08093h,08010h,08013h,08010h,08013h,08010h	; a6db
	defw 08013h,0c010h,0d813h,0b510h,08313h,08110h,08713h,08610h	; a6eb
	defw 08413h,08410h,08810h,08810h,09010h,09010h,09810h,09010h	; a6fb
	defw 08810h,08810h,08c13h,08210h,08114h,08114h,08114h,08114h	; a70b
	defw 08114h,08114h,08210h,08210h,08410h,08410h,08210h,08110h	; a71b
	defw 08390h,08714h,08010h,08010h,08614h,08214h,0de10h,0c410h	; a72b
	defw 0fc10h,08810h,09010h,09810h,08810h,08814h,08410h,08410h	; a73b
	defw 08810h,08810h,08814h,09010h,09010h,0a030h,0a030h,0a054h	; a74b
	defw 0a050h,0c090h,0c090h,08090h,08094h,08090h,08050h,08050h	; a75b
	defw 08030h,08030h,08030h,08010h,08010h,08054h,08010h,08010h	; a76b
	defw 08010h,08010h,08010h,08010h,08010h,08032h,08010h,08010h	; a77b
	defw 08010h,08032h,08010h,08010h,08010h,08010h,08010h,08010h	; a78b
	defw 08010h,08010h,08010h,08010h,08054h,08010h,08010h,08010h	; a79b
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08010h,08014h	; a7ab
	defw 08014h,08014h,08214h,08014h,08014h,08014h,08054h,08010h	; a7bb
	defw 08010h,08010h,08010h,08013h,08033h,08013h,08013h,08013h	; a7cb
	defw 08013h,08013h,08013h,08013h,08053h,08014h,08013h,08014h	; a7db
	defw 08010h,08010h,08012h,08010h,08012h,08010h,08012h,08010h	; a7eb
	defw 08012h,08110h,08012h,08010h,08012h,08010h,08012h,08010h	; a7fb
	defw 08012h,08030h,08012h,08010h,08012h,08010h,0a012h,08810h	; a80b
	defw 08212h,08090h,08092h,08090h,08092h,08090h,08092h,08090h	; a81b

; ----------------------------------------------------------------------
; DATOS mapa_cueva_9: el mapa de la cueva 9 (vertical: cada palabra es una
;   fila): 768 palabras (filas 1-768; la 0 no se lee y la 768 es la primera de
;   la siguiente); 12 casillas en los bits altos (1 pared), el suelo con
;   dibujo en el bit 15 y el enemigo en los 4 bajos
;   0xa82b..0xae2b  (1536 bytes)
DATA_mapa_cueva_9:
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08410h,08810h	; a82b
	defw 09010h,09010h,08811h,08410h,08211h,08110h,08111h,08110h	; a83b
	defw 08211h,08610h,08e11h,09f90h,0bf91h,0bf90h,0bf91h,0bf90h	; a84b
	defw 09f11h,09f10h,08e10h,08010h,08010h,08010h,08010h,0aab0h	; a85b
	defw 08010h,0d550h,08010h,0aab0h,08010h,0d550h,08010h,08010h	; a86b
	defw 08010h,08010h,0aab0h,0aab1h,0aab1h,0aab1h,0aab1h,0aab1h	; a87b
	defw 0aab1h,0aab1h,0aab1h,0aab1h,0aab1h,0aab0h,0aab0h,0aab0h	; a88b
	defw 0aab0h,0aab0h,0aab0h,0aab0h,0aab0h,0aab0h,0aab0h,0aab0h	; a89b
	defw 08010h,08010h,08010h,08011h,08012h,08013h,08014h,08011h	; a8ab
	defw 08012h,08013h,08014h,08011h,08012h,08013h,08014h,08010h	; a8bb
	defw 08010h,0fe10h,08110h,08090h,08110h,0fe10h,08010h,083f0h	; a8cb
	defw 08410h,08810h,08410h,083f0h,08010h,08010h,08610h,08610h	; a8db
	defw 08030h,0c070h,0e0f0h,0c070h,0e030h,0f030h,0e070h,0c070h	; a8eb
	defw 0e0f0h,0f0f0h,0e1f0h,0c1f0h,0e3f0h,0f3f0h,0f9f0h,0fdf0h	; a8fb
	defw 084f0h,082f0h,08070h,08270h,08030h,08430h,08010h,08810h	; a90b
	defw 08010h,08010h,0a810h,0ba90h,08390h,08010h,08150h,081d0h	; a91b
	defw 08010h,0a010h,0e010h,08a10h,08e10h,080b0h,0a8f0h,0b810h	; a92b
	defw 08010h,08a10h,08e10h,08010h,08010h,08010h,08010h,08010h	; a93b
	defw 08010h,08610h,08610h,08610h,08610h,08610h,08610h,08610h	; a94b
	defw 08610h,08610h,08610h,08610h,0a650h,09690h,08f10h,08610h	; a95b
	defw 08010h,08010h,08010h,08010h,08014h,08014h,08014h,08214h	; a96b
	defw 08014h,08a94h,08014h,08214h,08014h,08014h,08014h,08014h	; a97b
	defw 08010h,08010h,08010h,08010h,08010h,08010h,0f9f0h,08010h	; a98b
	defw 08010h,08010h,0ff90h,08010h,08010h,08010h,08010h,0f9f0h	; a99b
	defw 08010h,08010h,08010h,0ff90h,08010h,08010h,08010h,0ff30h	; a9ab
	defw 08010h,08010h,08010h,0f3f0h,08010h,08010h,08010h,0f9f0h	; a9bb
	defw 08010h,08010h,08030h,08050h,08090h,08110h,08210h,08410h	; a9cb
	defw 08810h,09010h,09010h,08810h,08810h,08410h,08410h,08210h	; a9db
	defw 08210h,08110h,08110h,0a090h,0a090h,09050h,09050h,08810h	; a9eb
	defw 08810h,08410h,08410h,08210h,08210h,08110h,08110h,08090h	; a9fb
	defw 08090h,08050h,08050h,08090h,08090h,08110h,08110h,08210h	; aa0b
	defw 08210h,08410h,08410h,08810h,08810h,09010h,09010h,0a010h	; aa1b
	defw 0a010h,08010h,08010h,08010h,08010h,08010h,0a090h,0bfd0h	; aa2b
	defw 0a010h,08010h,08010h,08010h,08010h,08010h,08010h,08010h	; aa3b
	defw 0a190h,0b050h,0a850h,0a450h,0a390h,08010h,08010h,08010h	; aa4b
	defw 08010h,08010h,08010h,09090h,0a050h,0a050h,0a650h,09990h	; aa5b
	defw 08010h,08010h,08010h,08010h,08010h,09010h,09010h,09010h	; aa6b
	defw 09010h,09010h,093d0h,09250h,09e50h,08050h,08050h,083d0h	; aa7b
	defw 08210h,083d0h,08050h,08050h,08050h,08fd0h,08010h,08010h	; aa8b
	defw 0ff10h,08110h,08110h,08110h,08f10h,08810h,08810h,08f10h	; aa9b
	defw 08110h,08110h,08110h,08110h,08010h,0b3f0h,08010h,08010h	; aaab
	defw 08010h,08010h,08110h,08010h,0a110h,08010h,08410h,08010h	; aabb
	defw 08010h,08010h,08010h,08014h,08014h,08014h,08014h,09114h	; aacb
	defw 09114h,09114h,09114h,09114h,09114h,09114h,09114h,09114h	; aadb
	defw 09114h,09114h,09114h,09114h,09114h,09114h,09114h,09114h	; aaeb
	defw 09234h,09234h,09234h,09234h,09234h,09234h,09254h,09254h	; aafb
	defw 0a494h,0a494h,0a494h,0a494h,0a494h,0a494h,0a494h,08014h	; ab0b
	defw 0a494h,0a494h,0a494h,0a494h,0a494h,0a494h,0a494h,0a494h	; ab1b
	defw 0a494h,0a494h,0a494h,0a494h,0a494h,0a494h,0a494h,0a494h	; ab2b
	defw 0a494h,0a490h,0a450h,0a210h,09110h,090d0h,08810h,08610h	; ab3b
	defw 081d0h,08010h,08010h,08010h,08610h,08f10h,09990h,0bfd0h	; ab4b
	defw 0bfd0h,08010h,08010h,08013h,08013h,08013h,08013h,08013h	; ab5b
	defw 08013h,08013h,08013h,08013h,08013h,08013h,08413h,08013h	; ab6b
	defw 08413h,08013h,08413h,08013h,08413h,08013h,08013h,08013h	; ab7b
	defw 08013h,08014h,08013h,08054h,08093h,08114h,08093h,08054h	; ab8b
	defw 08093h,08114h,08093h,08054h,08093h,08114h,08093h,08054h	; ab9b
	defw 08010h,08010h,08010h,08010h,08010h,08010h,0e110h,09a10h	; abab
	defw 08e10h,09110h,0a090h,0a090h,09110h,08e10h,08010h,08010h	; abbb
	defw 08010h,08010h,08010h,08010h,09010h,08010h,09010h,08010h	; abcb
	defw 08812h,08012h,08492h,08012h,08012h,08052h,08212h,08012h	; abdb
	defw 08210h,08410h,08410h,08210h,08210h,08210h,08410h,08810h	; abeb
	defw 08810h,08810h,08410h,08210h,08110h,08110h,08110h,08210h	; abfb
	defw 08410h,08810h,09010h,09010h,09010h,09010h,08810h,08410h	; ac0b
	defw 08210h,08110h,08090h,08050h,08050h,08050h,08050h,08010h	; ac1b
	defw 08010h,08012h,08014h,08012h,08014h,08412h,08014h,08012h	; ac2b
	defw 08014h,08012h,08014h,08012h,08014h,08012h,08014h,08012h	; ac3b
	defw 08010h,08010h,09110h,08010h,08010h,08010h,08010h,08010h	; ac4b
	defw 08010h,08810h,08a10h,08a10h,08a10h,08a10h,08a10h,08a10h	; ac5b
	defw 08a10h,08a10h,08a10h,08a10h,08a10h,08a10h,08a10h,08a10h	; ac6b
	defw 08a10h,08910h,08910h,08610h,08010h,08010h,08010h,08010h	; ac7b
	defw 08010h,08010h,08414h,08213h,08014h,08013h,08014h,08013h	; ac8b
	defw 08013h,08054h,08054h,08093h,08014h,08013h,08414h,08013h	; ac9b
	defw 08011h,08012h,08011h,0a012h,08011h,08012h,08011h,08912h	; acab
	defw 08011h,08052h,08011h,08112h,08111h,08112h,08011h,08012h	; acbb
	defw 09014h,09013h,08814h,08413h,08214h,08113h,08014h,08013h	; accb
	defw 08214h,08013h,08214h,08113h,08014h,08013h,08014h,08013h	; acdb
	defw 08411h,08412h,08011h,08412h,08811h,08012h,08011h,08092h	; aceb
	defw 08091h,08092h,08011h,08092h,08091h,08092h,08011h,08012h	; acfb
	defw 08012h,08014h,09012h,08814h,08412h,08094h,08112h,08094h	; ad0b
	defw 08092h,08014h,08112h,08114h,08012h,08014h,08012h,08014h	; ad1b
	defw 09011h,09013h,09011h,09013h,08411h,08113h,08051h,08013h	; ad2b
	defw 08011h,08213h,08211h,08213h,08211h,08013h,08211h,08213h	; ad3b
	defw 08011h,09014h,09011h,08014h,08411h,080d4h,08031h,08034h	; ad4b
	defw 08011h,08014h,08031h,08014h,08091h,08014h,08111h,08014h	; ad5b
	defw 08010h,09f90h,0a050h,0a250h,0a250h,09e90h,08010h,09f90h	; ad6b
	defw 0a050h,0a050h,0a050h,09f90h,08010h,0bfd0h,0a010h,0a010h	; ad7b
	defw 0a010h,0a010h,08010h,08fd0h,09010h,0a010h,09010h,08fd0h	; ad8b
	defw 08010h,0bfd0h,0a450h,0a450h,0a450h,0a050h,08010h,0bfd0h	; ad9b
	defw 0a010h,0a010h,0a010h,0a010h,08010h,0bfd0h,0a010h,0a010h	; adab
	defw 0a010h,0a010h,08010h,0a050h,0a050h,0bfd0h,0a050h,0a050h	; adbb
	defw 08010h,09fd0h,0a010h,0a010h,0a010h,09fd0h,08010h,09190h	; adcb
	defw 0a250h,0a450h,0a450h,09990h,08010h,08010h,08010h,08010h	; addb
	defw 08012h,08013h,08012h,08013h,08012h,08013h,08012h,08413h	; adeb
	defw 08012h,08413h,08412h,08493h,08012h,08093h,08092h,08093h	; adfb
	defw 08013h,08014h,09093h,08014h,08013h,08014h,08013h,08014h	; ae0b
	defw 08013h,08014h,08013h,08014h,08013h,08014h,08013h,08014h	; ae1b

; ----------------------------------------------------------------------
; DATOS mapa_cueva_10: el mapa de la cueva 10 (de lado: cada palabra es una
;   columna): 1024 palabras (filas 1-1024; la 0 no se lee y la 1024 es la
;   primera de la siguiente); 12 casillas en los bits altos (1 pared), el
;   suelo con dibujo en el bit 15 y el enemigo en los 4 bajos
;   0xae2b..0xb62b  (2048 bytes)
DATA_mapa_cueva_10:
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08030h,08030h	; ae2b
	defw 08050h,08050h,08090h,08090h,08110h,08110h,08210h,08210h	; ae3b
	defw 08410h,08410h,08810h,08890h,09090h,09110h,08110h,08210h	; ae4b
	defw 08210h,08410h,08410h,08810h,08810h,09010h,09010h,0a010h	; ae5b
	defw 0a010h,0c010h,0c010h,08010h,08010h,0e010h,0e010h,08010h	; ae6b
	defw 0f810h,0a011h,0be10h,08811h,08f90h,08011h,08f90h,08011h	; ae7b
	defw 08f90h,08011h,08f90h,08011h,08f90h,08811h,09f10h,09011h	; ae8b
	defw 09e10h,0a011h,0bc10h,0c011h,0f810h,08011h,0f010h,08011h	; ae9b
	defw 0e010h,0c010h,08010h,08010h,08094h,08094h,08094h,08094h	; aeab
	defw 08094h,08094h,08094h,08094h,08094h,08094h,08094h,08094h	; aebb
	defw 08094h,08094h,08094h,08114h,08614h,08814h,0c014h,0f814h	; aecb
	defw 08614h,08114h,09894h,09494h,09410h,09390h,09090h,09090h	; aedb
	defw 09090h,09070h,09210h,08210h,08210h,09e10h,09010h,09110h	; aeeb
	defw 09110h,09110h,0a110h,0c110h,08710h,08410h,08710h,08110h	; aefb
	defw 08710h,08010h,08010h,0fc10h,0fe10h,0ff10h,08110h,08110h	; af0b
	defw 08110h,08110h,08110h,08110h,08110h,08010h,08110h,08110h	; af1b
	defw 08010h,08110h,08110h,08110h,08110h,08010h,08010h,08110h	; af2b
	defw 08110h,08110h,08110h,08110h,08110h,08210h,08410h,08810h	; af3b
	defw 09010h,0a010h,08010h,08010h,0f810h,08810h,08810h,08810h	; af4b
	defw 08910h,08110h,08f10h,08910h,08910h,08810h,08810h,0f810h	; af5b
	defw 08010h,09ff0h,08010h,09010h,08210h,08010h,08010h,09110h	; af6b
	defw 09110h,09110h,09110h,09110h,09110h,09090h,09090h,09090h	; af7b
	defw 09090h,0a090h,0c070h,08010h,08010h,08411h,08010h,08010h	; af8b
	defw 0a010h,08010h,08011h,0a010h,08010h,08011h,0a010h,08010h	; af9b
	defw 08011h,08010h,0e010h,08410h,08410h,08410h,08410h,08410h	; afab
	defw 08410h,08410h,08410h,08410h,08790h,08010h,0f814h,08414h	; afbb
	defw 08010h,08010h,08010h,08010h,0b010h,0c010h,0f010h,0c013h	; afcb
	defw 0b013h,08013h,08013h,08013h,08013h,08013h,08013h,08013h	; afdb
	defw 09f90h,08250h,08250h,08250h,08190h,08010h,08f90h,09050h	; afeb
	defw 09050h,09050h,08890h,08010h,08990h,09250h,09250h,09250h	; affb
	defw 08c90h,08010h,09890h,09450h,09250h,09250h,09190h,08010h	; b00b
	defw 09890h,09450h,09250h,09250h,09190h,08010h,08990h,09250h	; b01b
	defw 09250h,09250h,08f90h,08010h,08bd0h,09250h,09250h,09250h	; b02b
	defw 08c50h,08010h,09090h,09fd0h,09010h,08010h,08010h,08010h	; b03b
	defw 08010h,09010h,08010h,08010h,0f810h,08011h,08810h,08011h	; b04b
	defw 08810h,08011h,08810h,08011h,08810h,08011h,08410h,08011h	; b05b
	defw 08410h,08011h,08410h,08011h,08410h,08011h,08210h,08011h	; b06b
	defw 08210h,08011h,08210h,08011h,08210h,08011h,08110h,08011h	; b07b
	defw 08110h,08011h,08110h,08011h,0bf10h,08011h,08010h,08010h	; b08b
	defw 08010h,08010h,08010h,08010h,09011h,08010h,08010h,08010h	; b09b
	defw 08010h,09011h,08010h,08010h,08010h,09011h,08010h,08010h	; b0ab
	defw 08010h,08010h,09011h,08010h,08010h,08010h,09011h,08010h	; b0bb
	defw 08010h,08010h,0e010h,09010h,09010h,09010h,08c10h,08210h	; b0cb
	defw 08210h,08210h,08c10h,09010h,09010h,09010h,08c10h,08210h	; b0db
	defw 08210h,08210h,08410h,08810h,08810h,08810h,08410h,08210h	; b0eb
	defw 08110h,08090h,08410h,08210h,08110h,08090h,08010h,08410h	; b0fb
	defw 08210h,08110h,08090h,08010h,08410h,08210h,08110h,08090h	; b10b
	defw 08010h,08810h,08410h,08210h,08110h,09010h,08810h,08410h	; b11b
	defw 08210h,0a010h,09010h,08810h,08410h,08210h,0819eh,08012h	; b12b
	defw 08110h,08110h,08210h,08210h,08410h,08410h,08810h,09010h	; b13b
	defw 08010h,0a010h,08010h,08010h,08010h,08010h,08010h,0c010h	; b14b
	defw 0c010h,0a010h,0a010h,09010h,09010h,08810h,08810h,08410h	; b15b
	defw 08410h,08210h,08010h,08110h,08110h,08110h,08110h,08110h	; b16b
	defw 08110h,08090h,08050h,08030h,08010h,08010h,08010h,08010h	; b17b
	defw 08010h,08010h,08010h,09010h,08810h,08410h,08210h,08110h	; b18b
	defw 08110h,0ff10h,08012h,08012h,08012h,08012h,08012h,08012h	; b19b
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08010h,0a012h	; b1ab
	defw 08010h,08010h,08010h,08212h,08010h,08010h,08010h,08010h	; b1bb
	defw 08010h,09010h,0a010h,0fe10h,0a010h,09010h,08010h,08010h	; b1cb
	defw 08010h,09010h,0a010h,0fe10h,0a010h,09010h,08010h,08010h	; b1db
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08010h,09010h	; b1eb
	defw 08010h,08214h,08214h,08214h,08214h,08214h,08214h,08214h	; b1fb
	defw 08210h,08210h,08210h,08210h,08010h,08010h,08010h,09010h	; b20b
	defw 08010h,08410h,08410h,08410h,08410h,08410h,08410h,08410h	; b21b
	defw 08410h,08410h,08410h,08414h,08414h,08414h,08414h,0a494h	; b22b
	defw 09514h,08e14h,08414h,08010h,08010h,08010h,08010h,08010h	; b23b
	defw 08010h,08010h,08010h,08010h,0cc12h,08010h,08010h,0e412h	; b24b
	defw 08010h,08010h,0cc12h,08010h,08010h,08010h,08010h,08010h	; b25b
	defw 08010h,08010h,0c014h,0e014h,0f014h,0f014h,0f814h,0f814h	; b26b
	defw 0f814h,0f814h,0f014h,0f014h,0e014h,0c014h,08010h,08010h	; b27b
	defw 08010h,08010h,08010h,0a010h,08010h,09012h,09012h,09012h	; b28b
	defw 09ff0h,09012h,09012h,08010h,08010h,08010h,08010h,08010h	; b29b
	defw 08010h,08010h,08010h,08010h,08010h,08390h,0c010h,08390h	; b2ab
	defw 09010h,08c10h,08390h,08010h,08110h,0c110h,0b110h,08390h	; b2bb
	defw 0e110h,08710h,08010h,0ff90h,0c010h,0c010h,0a010h,09810h	; b2cb
	defw 08610h,08010h,08c10h,08310h,08290h,08490h,0e490h,09890h	; b2db
	defw 08790h,08010h,08010h,08010h,08010h,08010h,08010h,08010h	; b2eb
	defw 081f0h,08010h,08010h,08010h,08010h,08010h,08010h,08010h	; b2fb
	defw 08010h,08010h,08010h,0e010h,0f810h,0fe10h,09012h,09012h	; b30b
	defw 09012h,09012h,09012h,0fe10h,0f810h,0e010h,08010h,08010h	; b31b
	defw 08010h,09010h,09010h,0a010h,0a014h,09014h,09010h,08810h	; b32b
	defw 08810h,09010h,09014h,08814h,08810h,08410h,08410h,08810h	; b33b
	defw 08814h,08414h,08410h,08210h,08210h,08410h,08414h,08214h	; b34b
	defw 08210h,08110h,08110h,08210h,08214h,08114h,08110h,08090h	; b35b
	defw 08090h,08110h,08114h,08094h,08090h,08110h,08114h,08094h	; b36b
	defw 08090h,08110h,08110h,08210h,08214h,08114h,08110h,08210h	; b37b
	defw 08214h,08414h,08410h,08214h,08214h,08410h,08410h,08810h	; b38b
	defw 08814h,08414h,08410h,08810h,08810h,09010h,09014h,08814h	; b39b
	defw 08810h,09010h,09010h,0a010h,0a014h,09014h,09010h,0a010h	; b3ab
	defw 0a010h,0c010h,0c014h,0a014h,0a010h,0c010h,0c010h,08010h	; b3bb
	defw 08010h,08010h,08010h,0f010h,0c012h,0c012h,0fe10h,0c012h	; b3cb
	defw 0c012h,0f010h,08010h,08010h,08010h,08010h,08010h,08010h	; b3db
	defw 08013h,08013h,08013h,08013h,08013h,08013h,08013h,08013h	; b3eb
	defw 08013h,08013h,08013h,08013h,08013h,08013h,08013h,08013h	; b3fb
	defw 08013h,08013h,08013h,08013h,08013h,08013h,08013h,08013h	; b40b
	defw 08013h,08093h,08093h,08093h,08013h,08013h,08013h,08013h	; b41b
	defw 08013h,08013h,08013h,08013h,08013h,08013h,08013h,08013h	; b42b
	defw 08013h,0c013h,08013h,08013h,08013h,08013h,08013h,08013h	; b43b
	defw 08013h,08013h,08013h,08013h,08013h,08013h,08013h,08013h	; b44b
	defw 08013h,08013h,08013h,08013h,08213h,08013h,08013h,08013h	; b45b
	defw 08013h,08013h,08013h,08013h,08013h,08013h,08013h,08013h	; b46b
	defw 08013h,08013h,08013h,08013h,08013h,08013h,08013h,08013h	; b47b
	defw 08013h,09013h,08013h,08013h,08013h,08013h,08013h,08013h	; b48b
	defw 08013h,08013h,08013h,08013h,08013h,08013h,08013h,08013h	; b49b
	defw 08013h,08013h,08013h,08013h,08013h,08013h,08013h,08013h	; b4ab
	defw 08113h,08013h,08013h,08013h,08013h,08013h,08013h,08013h	; b4bb
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08010h,08010h	; b4cb
	defw 08010h,08014h,08010h,08014h,08010h,08014h,08010h,08014h	; b4db
	defw 08010h,08014h,08010h,08014h,08010h,08014h,08010h,0e014h	; b4eb
	defw 08010h,08014h,08010h,0e014h,08010h,08014h,0e010h,08014h	; b4fb
	defw 08010h,08013h,0e013h,08013h,08013h,08013h,08013h,08013h	; b50b
	defw 08013h,0e013h,08013h,08013h,08013h,08013h,08013h,0e013h	; b51b
	defw 08014h,08010h,08010h,08010h,08014h,08010h,08010h,08010h	; b52b
	defw 08014h,08010h,08010h,08010h,08014h,08010h,08010h,08010h	; b53b
	defw 08013h,08010h,08010h,09013h,08010h,08013h,08014h,08013h	; b54b
	defw 08014h,08010h,08010h,08010h,08013h,08013h,08013h,08010h	; b55b
	defw 08010h,08010h,08010h,08010h,08010h,08010h,08010h,08010h	; b56b
	defw 08010h,08050h,08010h,08010h,08010h,08010h,08010h,08010h	; b57b
	defw 08011h,08010h,08010h,08010h,08010h,08010h,08010h,08010h	; b58b
	defw 08010h,08010h,08010h,08010h,08010h,08110h,08010h,08010h	; b59b
	defw 08014h,08014h,08014h,08014h,08014h,08014h,08014h,08014h	; b5ab
	defw 08014h,08014h,08014h,08014h,08014h,08014h,08014h,08014h	; b5bb
	defw 08013h,08013h,08013h,08213h,08013h,08013h,08013h,08013h	; b5cb
	defw 08013h,08013h,08013h,08013h,08013h,08013h,08013h,08013h	; b5db
	defw 08010h,08010h,08010h,08410h,08010h,08010h,081f0h,08610h	; b5eb
	defw 08410h,08410h,08210h,08210h,08210h,08410h,08810h,09010h	; b5fb
	defw 09010h,09010h,09010h,09010h,09010h,09010h,09010h,09010h	; b60b
	defw 09010h,09010h,09010h,09010h,09010h,09010h,09010h,09010h	; b61b

; ----------------------------------------------------------------------
; DATOS mapa_cueva_10_fin: la fila 1024 de la cueva 10 (la ultima que se lee)
;   0xb62b..0xb62d  (2 bytes)
DATA_mapa_cueva_10_fin:
	defb 010h,080h	; b62b

; ----------------------------------------------------------------------
; DATOS sin_leer: una palabra mas que nadie lee
;   0xb62d..0xb62f  (2 bytes)
DATA_sin_leer:
	defb 010h,080h	; b62d

; ----------------------------------------------------------------------
; DATOS patrones_cueva_9_10: (funcion 0x14) los patrones y colores de las
;   cuevas 9 y 10 (b7:49A6): 4 bytes por cueva
;   0xb62f..0xb637  (8 bytes)
DATA_patrones_cueva_9_10:
	defw 0b637h,0b707h,0b69fh,0b76fh	; b62f  -> DATA_datos_cueva_9_10 0xb707 0xb69f 0xb76f

; ----------------------------------------------------------------------
; DATOS datos_cueva_9_10: los patrones 0x80-0x8C (0x68 bytes) y sus colores de
;   las cuevas 9 y 10
;   0xb637..0xb7d7  (416 bytes)
DATA_datos_cueva_9_10:
	defb 074h,0a8h,0c1h,010h,080h,020h,080h,000h,0a4h,002h,001h,000h,001h,001h,000h,002h	; b637  t.... ..........
	defb 000h,080h,080h,0c0h,0e0h,0c0h,020h,004h,000h,000h,005h,021h,001h,096h,007h,0ach	; b647  ...... ....!....
	defb 01fh,007h,0c0h,0d8h,0f0h,001h,0feh,0f8h,0fch,0fch,0f9h,039h,009h,003h,033h,0f3h	; b657  ...........9..3.
	defb 0e3h,00fh,01fh,09fh,08fh,0c6h,0e0h,0f0h,0e7h,0cfh,0c2h,0c0h,09dh,01fh,03fh,03fh	; b667  ..............??
	defb 0fch,0fch,0f8h,03fh,03fh,07fh,07fh,0ffh,000h,080h,0c0h,03fh,03fh,01fh,03fh,0feh	; b677  ...??......??.?.
	defb 000h,0fch,0f9h,0f9h,0f9h,0f3h,003h,00fh,080h,080h,0e0h,03fh,03fh,07fh,07fh,0ffh	; b687  ...........??...
	defb 000h,000h,000h,000h,000h,000h,0bfh,0feh,0ffh,0d8h,04bh,047h,0adh,0adh,06ah,06ah	; b697  ..........KG..jj
	defb 0feh,0dch,04ch,052h,0b2h,0bah,0bah,0bah,057h,0d7h,097h,0aah,0aah,0aah,0adh,0ddh	; b6a7  ..LR....W.......
	defb 076h,056h,052h,08ah,0ech,0ech,0dch,0dch,0dch,0d8h,04bh,047h,0adh,0adh,06ah,06ah	; b6b7  vVR.......KG..jj
	defb 0edh,0ddh,04dh,052h,0b2h,0bbh,0bbh,0bbh,057h,0d7h,097h,0aah,0aah,0aah,0adh,0ddh	; b6c7  ..MR....W.......
	defb 077h,057h,053h,08bh,0edh,0edh,0ddh,0ddh,0edh,0dch,04ch,050h,0b0h,0a0h,080h,080h	; b6d7  wWS.......LP....
	defb 000h,000h,000h,000h,000h,000h,000h,080h,001h,001h,005h,002h,012h,03bh,03bh,0bbh	; b6e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,080h	; b6f7  ................
	defb 030h,020h,020h,0c0h,0c0h,0c0h,0c0h,000h,0f0h,030h,030h,000h,050h,030h,000h,050h	; b707  0  ......00.P0.P
	defb 000h,0c0h,040h,040h,040h,040h,040h,040h,000h,000h,040h,040h,040h,040h,040h,040h	; b717  ..@@@@@@..@@@@@@
	defb 09bh,00ah,00bh,00bh,090h,008h,08ah,09bh,09ah,08ah,08ah,00ah,00bh,00bh,08ah,08ah	; b727  ................
	defb 09ah,08bh,08ah,00ah,00bh,08bh,00bh,08ah,09ah,08ah,09bh,09bh,00ah,00ah,09ah,090h	; b737  ................
	defb 09ah,080h,080h,00ah,00bh,00bh,00ah,00ah,010h,080h,080h,00ah,00bh,00bh,00bh,080h	; b747  ................
	defb 010h,00ah,00ah,00ah,00bh,00bh,080h,080h,090h,080h,080h,00ah,00bh,00bh,00ah,00ah	; b757  ................
	defb 010h,010h,010h,010h,010h,010h,00bh,080h,0f0h,0f0h,0f0h,0e0h,0e0h,0f0h,0f0h,0f0h	; b767  ................
	defb 0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,0f0h,0e0h,0e0h,0f0h,0f0h,0e0h,0e0h,0e0h	; b777  ................
	defb 0e0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0f0h,0f0h,0f0h	; b787  ................
	defb 0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,0f0h,0e0h,0e0h,0f0h,0f0h,0e0h,0e0h,0e0h	; b797  ................
	defb 0e0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h	; b7a7  ................
	defb 010h,010h,010h,010h,010h,010h,010h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h	; b7b7  ................
	defb 010h,010h,010h,010h,010h,010h,010h,0e0h,010h,010h,010h,010h,010h,010h,010h,0e0h	; b7c7  ................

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
; DATOS anim_desva: la animacion de DESVA: parejas (forma del bloque b5:8266,
;   color; 0 = el mismo) que recorre b7:5403
;   0xb895..0xb898  (3 bytes)
DATA_anim_desva:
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
; DATOS anim_talbur: la animacion de TALBUR: parejas (forma del bloque
;   b5:8266, color; 0 = el mismo) que recorre b7:5403
;   0xba52..0xba59  (7 bytes)
DATA_anim_talbur:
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
; DATOS anim_fothbus: la animacion de FOTHBUS: parejas (forma del bloque
;   b5:8266, color; 0 = el mismo) que recorre b7:5403
;   0xbac7..0xbaca  (3 bytes)
DATA_anim_fothbus:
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
; DATOS anim_walso: la animacion de WALSO: parejas (forma del bloque b5:8266,
;   color; 0 = el mismo) que recorre b7:5403
;   0xbbb2..0xbbb5  (3 bytes)
DATA_anim_walso:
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
; DATOS anim_jespa: la animacion de JESPA: parejas (forma del bloque b5:8266,
;   color; 0 = el mismo) que recorre b7:5403
;   0xbc5c..0xbc5f  (3 bytes)
DATA_anim_jespa:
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
; DATOS anim_haidee: la animacion de HAIDEE: parejas (forma del bloque
;   b5:8266, color; 0 = el mismo) que recorre b7:5403
;   0xbd73..0xbd76  (3 bytes)
DATA_anim_haidee:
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
; DATOS anim_golvellius: la animacion de GOLVELLIUS: parejas (forma del bloque
;   b5:8266, color; 0 = el mismo) que recorre b7:5403
;   0xbecb..0xbed5  (10 bytes)
DATA_anim_golvellius:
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
