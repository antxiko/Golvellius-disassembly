; ==========================================================================
; GOLVELLIUS - Compile (1987) - MSX1 - MegaROM de 128 KB (ASCII 16 KB) - banco 5
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS sin identificar  0x8000..0x802c  (44 bytes)
DATA_8000:
	defb 02ch,080h,0cch,085h,0cdh,086h,006h,086h,01bh,081h,04dh,082h,0a5h,081h,0ffh,086h	; 8000  ,.........M.....
	defb 048h,087h,08dh,087h,09bh,080h,00dh,082h,0d7h,0b7h,098h,0b8h,046h,0b9h,059h,0bah	; 8010  H...........F.Y.
	defb 0cah,0bah,0b5h,0bbh,05fh,0bch,076h,0bdh,02fh,0b6h,0e1h,0beh	; 8020  ...._.v./...

; ======================================================================
; CODIGO 0x802c..0x8266  (570 bytes)
; ======================================================================


L_802C:
	xor a			;802c
	ld h,a			;802d
	ld l,a			;802e
	ld (0e05bh),hl		;802f
	ld (0e042h),a		;8032
	ld a,(0e05ah)		;8035   ; 0xE05A grupo de graficos (b7:499F)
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
	ld hl,08835h		;8047
	add hl,de			;804a
	ld a,(hl)			;804b   ; HL = la palabra de (HL)
	inc hl			;804c
	ld h,(hl)			;804d
	ld l,a			;804e
	ld (0e068h),hl		;804f
	ld hl,0d900h		;8052
	ld (0e058h),hl		;8055
	call 04055h		;8058   ; pantalla_off: R1 = 0x80
	call 04040h		;805b   ; borra_objetos: los 32 objetos de 0xD000 a cero
	xor a			;805e
	ld (0e00bh),a		;805f   ; 0xE00B bytes de sprites a volcar (b7:527E)
	ld a,0d0h		;8062
	ld hl,03b00h		;8064
	call 0004dh		;8067   ; BIOS WRTVRM - Writes data in VRAM
	call 04052h		;806a   ; limpia_24x24: pone a 0x20 las 24 primeras columnas de las 24 filas de la tabla de no
	call 0404fh		;806d   ; graficos_a: los patrones de sprite y del fondo del grupo 0xE05A y los sprites de b
	ld b,00dh		;8070
L_8072:
	push bc			;8072
	call L_85CC		;8073
	call L_8606		;8076
	pop bc			;8079
	djnz L_8072		;807a
	ld a,(0e05ah)		;807c   ; 0xE05A grupo de graficos (b7:499F)
	cp 009h		;807f
	jr nz,L_8087		;8081
	ld a,00ah		;8083
	jr L_8089		;8085
L_8087:
	ld a,01ah		;8087
L_8089:
	call 0404ch		;8089   ; sonido 0x1A
	ld a,01ch		;808c
	ld (0d000h),a		;808e   ; 0xD000 Kelesis (objeto 0)
	inc a			;8091
	ld (0d030h),a		;8092   ; 0xD030 la espada (objeto 1)
	call L_86CD		;8095
	jp 04058h		;8098   ; bucle_cueva: como el de la zona, contando en 0xE042 y con 0xE05B
L_809B:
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
	xor a			;80c1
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
	ld b,00dh		;80dd
L_80DF:
	push bc			;80df
	call L_8748		;80e0
	call L_878D		;80e3
	pop bc			;80e6
	djnz L_80DF		;80e7
	ld a,(0e06bh)		;80e9   ; 0xE06B jefe de la sala (b7:4834)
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
	call L_86FF		;8115
	jp 04073h		;8118   ; bucle_jefe: el bucle con 0xE05B y la cuenta de 0xE042 por la velocidad de 0xD00C-0
L_811B:
	ld a,(ix+001h)		;811b   ; +0x01 Y
	rrca			;811e
	rrca			;811f
	rrca			;8120
	and 01fh		;8121
	cp (ix+01dh)		;8123
	jr z,L_8160		;8126
	ld b,(ix+01dh)		;8128
	ld c,(ix+01eh)		;812b
	jr nc,L_8136		;812e
	ld a,b			;8130
	add a,(ix+01bh)		;8131
	dec a			;8134
	ld b,a			;8135
L_8136:
	call 04061h		;8136   ; dir_nombre: HL = 0x3800 + B*0x20 + C
	call 04010h		;8139   ; vdp_sin_irq: R1 = 0xC2
	call 00053h		;813c   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;813f   ; el puerto de escritura del VDP (0x98)
	ld c,a			;8142   ; en C
	ld b,(ix+01ch)		;8143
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
	ld a,(ix+002h)		;8160   ; +0x02 X
	rrca			;8163
	rrca			;8164
	rrca			;8165
	and 01fh		;8166
	cp (ix+01eh)		;8168
	jr z,L_81A5		;816b
	ld b,(ix+01dh)		;816d
	ld c,(ix+01eh)		;8170
	jr nc,L_817B		;8173
	ld a,c			;8175
	add a,(ix+01ch)		;8176
	dec a			;8179
	ld c,a			;817a
L_817B:
	call 04061h		;817b   ; dir_nombre: HL = 0x3800 + B*0x20 + C
	call 04010h		;817e   ; vdp_sin_irq: R1 = 0xC2
	ld b,(ix+01bh)		;8181
	ld a,l			;8184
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
	ld c,a			;8196
	call 0004dh		;8197   ; BIOS WRTVRM - Writes data in VRAM
	add hl,de			;819a
	ld a,004h		;819b
	add a,c			;819d
	and 02fh		;819e
	djnz L_8196		;81a0
	call 04019h		;81a2   ; vdp_con_irq: R1 = 0xE2
L_81A5:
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
	ld a,(ix+003h)		;81c1   ; +0x03 patron del sprite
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
	ld d,(hl)			;81d4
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
	ld a,(hl)			;81e9
	cp 020h		;81ea
	call z,L_81FF		;81ec
	out (c),a		;81ef
	inc hl			;81f1
	inc e			;81f2
	djnz L_81E9		;81f3
	exx			;81f5
	ld de,00020h		;81f6
	add hl,de			;81f9
	djnz L_81DF		;81fa
	jp 04019h		;81fc   ; vdp_con_irq: R1 = 0xE2
L_81FF:
	ld a,e			;81ff
	and 003h		;8200
	ld d,a			;8202
	ld a,e			;8203
	rrca			;8204
	rrca			;8205
	rrca			;8206
	and 00ch		;8207
	or d			;8209
	add a,020h		;820a
	ret			;820c
L_820D:
	call 04010h		;820d   ; vdp_sin_irq: R1 = 0xC2
	ld b,(ix+01dh)		;8210
	ld c,(ix+01eh)		;8213
	call 04061h		;8216   ; dir_nombre: HL = 0x3800 + B*0x20 + C
	ld b,(ix+01bh)		;8219
	ld e,(ix+01ch)		;821c
	ld a,(00007h)		;821f   ; el puerto de escritura del VDP (0x98)
	ld c,a			;8222   ; en C
	ld a,l			;8223
	rrca			;8224
	rrca			;8225
	rrca			;8226
	and 00ch		;8227
	add a,020h		;8229
	ld d,a			;822b
L_822C:
	call 00053h		;822c   ; BIOS SETWRT - Enables VDP to write
	push bc			;822f
	ld b,e			;8230
	ld a,l			;8231
	xor 002h		;8232
L_8234:
	and 003h		;8234
	or d			;8236
	out (c),a		;8237
	inc a			;8239
	djnz L_8234		;823a
	ld bc,00020h		;823c
	add hl,bc			;823f
	ld a,004h		;8240
	add a,d			;8242
	and 02fh		;8243
	ld d,a			;8245
	pop bc			;8246
	djnz L_822C		;8247
	call 04019h		;8249   ; vdp_con_irq: R1 = 0xE2
	ret			;824c
L_824D:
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
; DATOS sin identificar  0x8266..0x85cc  (870 bytes)
DATA_8266:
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


L_85CC:
	ld hl,(0e05bh)		;85cc
	inc hl			;85cf
	ex de,hl			;85d0
	ld hl,(0e068h)		;85d1
	or a			;85d4   ; sin acarreo
	sbc hl,de		;85d5   ; HL - DE
	jr nc,L_85E0		;85d7
	ld hl,00000h		;85d9
	ld (0e05bh),hl		;85dc
	ret			;85df
L_85E0:
	ld (0e05bh),de		;85e0
	ex de,hl			;85e4
	add hl,hl			;85e5
	ld de,(0e05dh)		;85e6
	add hl,de			;85ea
	ld a,(hl)			;85eb
	ld e,a			;85ec
	ld (0e053h),a		;85ed
	inc hl			;85f0
	ld d,(hl)			;85f1
	ld hl,(0e058h)		;85f2
	ld a,d			;85f5
	and 080h		;85f6
	ld (0e067h),a		;85f8
	set 7,d		;85fb
	ld b,00ch		;85fd
L_85FF:
	call L_8614		;85ff
	inc hl			;8602
	inc hl			;8603
	djnz L_85FF		;8604
L_8606:
	ld hl,(0e058h)		;8606
	ld de,0ffe8h		;8609
	add hl,de			;860c
	call L_86B1		;860d
	ld (0e058h),hl		;8610
	ret			;8613
L_8614:
	push hl			;8614
	rl e		;8615
	rl d		;8617
	push de			;8619
	jr nc,L_868B		;861a
	ld (hl),080h		;861c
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
	call L_86B1		;862e
	jr c,L_8688		;8631
	ld a,(hl)			;8633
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
	ld de,00030h		;8647
	add hl,de			;864a
	call L_86B1		;864b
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
	inc hl			;8669
	call L_86B1		;866a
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
L_868B:
	ld a,(0e067h)		;868b
	or a			;868e
	jr z,L_86A2		;868f
	ld (hl),084h		;8691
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
	ld a,020h		;86a2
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
L_86B1:
	ex de,hl			;86b1
	ld hl,02700h		;86b2
	add hl,de			;86b5
	jr nc,L_86C1		;86b6
	ld hl,02460h		;86b8
	add hl,de			;86bb
	jr c,L_86C7		;86bc
	ex de,hl			;86be
	or a			;86bf
	ret			;86c0
L_86C1:
	ld hl,002a0h		;86c1
	add hl,de			;86c4
	scf			;86c5   ; acarreo: si
	ret			;86c6
L_86C7:
	ld hl,0fd60h		;86c7
	add hl,de			;86ca
	scf			;86cb   ; acarreo: si
	ret			;86cc
L_86CD:
	call 04010h		;86cd   ; vdp_sin_irq: R1 = 0xC2
	ld hl,(0e058h)		;86d0
	ld de,00060h		;86d3
	add hl,de			;86d6
	call L_86B1		;86d7
	ld a,(00007h)		;86da   ; el puerto de escritura del VDP (0x98)
	ld c,a			;86dd   ; en C
	exx			;86de
	ld b,018h		;86df
	ld hl,03800h		;86e1
	ld de,00020h		;86e4
L_86E7:
	call 00053h		;86e7   ; BIOS SETWRT - Enables VDP to write
	exx			;86ea
	ld b,018h		;86eb
L_86ED:
	ld a,(hl)			;86ed
	ex (sp),hl			;86ee   ; espera para el VDP
	ex (sp),hl			;86ef
	out (c),a		;86f0
	inc hl			;86f2
	djnz L_86ED		;86f3
	call L_86B1		;86f5
	exx			;86f8
	add hl,de			;86f9
	djnz L_86E7		;86fa
	jp 04019h		;86fc   ; vdp_con_irq: R1 = 0xE2
L_86FF:
	call 04010h		;86ff   ; vdp_sin_irq: R1 = 0xC2
	ld a,(0e058h)		;8702
	add a,0e6h		;8705
	and 01fh		;8707
	ld e,a			;8709
	ld a,020h		;870a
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
	ld a,(hl)			;8729
	ex (sp),hl			;872a   ; espera para el VDP
	ex (sp),hl			;872b
	out (c),a		;872c
	inc hl			;872e
	dec d			;872f
	jr nz,L_8738		;8730
	push de			;8732
	ld de,0ffe0h		;8733
	add hl,de			;8736
	pop de			;8737
L_8738:
	djnz L_8729		;8738
	pop hl			;873a
	push de			;873b
	ld de,00020h		;873c
	add hl,de			;873f
	pop de			;8740
	exx			;8741
	add hl,de			;8742
	djnz L_8721		;8743
	jp 04019h		;8745   ; vdp_con_irq: R1 = 0xE2
L_8748:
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
	ld (0e05bh),de		;875c
	ex de,hl			;8760
	add hl,hl			;8761
	ld de,(0e05dh)		;8762
	add hl,de			;8766
	ld a,(hl)			;8767
	ld e,a			;8768
	ld (0e053h),a		;8769
	inc hl			;876c
	ld d,(hl)			;876d
	ld a,d			;876e
	and 080h		;876f
	ld (0e067h),a		;8771
	set 7,d		;8774
	ld a,(0e058h)		;8776
	ld c,a			;8779
	ld b,000h		;877a
	ld hl,0dbc0h		;877c
	add hl,bc			;877f
	ld b,00ch		;8780
L_8782:
	call L_8797		;8782
	push bc			;8785
	ld bc,0ffc0h		;8786
	add hl,bc			;8789
	pop bc			;878a
	djnz L_8782		;878b
L_878D:
	ld a,(0e058h)		;878d
	inc a			;8790
	and 01fh		;8791
	ld (0e058h),a		;8793
	ret			;8796
L_8797:
	push hl			;8797
	rl e		;8798
	rl d		;879a
	push de			;879c
	jp nc,L_87FD		;879d
	ld (hl),080h		;87a0
	inc hl			;87a2
	ld (hl),081h		;87a3
	set 5,l		;87a5
	ld (hl),083h		;87a7
	dec hl			;87a9
	ld (hl),082h		;87aa
	dec hl			;87ac
	res 5,l		;87ad
	ld a,(hl)			;87af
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
	ld de,00040h		;87c8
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
	inc hl			;87e7
	res 5,l		;87e8
	ld a,(hl)			;87ea
	cp 080h		;87eb
	jp z,L_8688		;87ed
	cp 020h		;87f0
	jp z,L_8688		;87f2
	ld (hl),020h		;87f5
	inc hl			;87f7
	ld (hl),08ah		;87f8
	jp L_8688		;87fa
L_87FD:
	ld a,(0e067h)		;87fd
	or a			;8800
	jr z,L_8812		;8801
	ld (hl),084h		;8803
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
	ld a,020h		;8812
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
; DATOS sin identificar  0x881f..0xb7d7  (12216 bytes)
DATA_881F:
	defb 04bh,088h,04bh,089h,04bh,08ah,04bh,08ch,04bh,090h,04bh,092h,04bh,094h,04bh,098h	; 881f  K.K.K.K.K.K.K.K.
	defb 02bh,09eh,02bh,0a8h,02bh,0aeh,080h,000h,080h,000h,000h,001h,000h,002h,000h,001h	; 882f  +.+.+...........
	defb 000h,001h,000h,002h,000h,003h,000h,005h,000h,003h,000h,004h,010h,080h,030h,0c0h	; 883f  ..............0.
	defb 030h,0e0h,030h,0e0h,030h,0f0h,030h,0f8h,070h,0f0h,070h,0f0h,030h,0c0h,010h,0f8h	; 884f  0.0.0.0.p.p.0...
	defb 070h,0f0h,070h,0e0h,030h,0f0h,030h,0e0h,010h,0f0h,030h,0f8h,030h,0e0h,010h,0f0h	; 885f  p.p.0.0...0.0...
	defb 030h,0f8h,030h,0f0h,030h,0e0h,070h,0e0h,070h,0e0h,070h,0c0h,070h,0c0h,070h,0c0h	; 886f  0.0.0.p.p.p.p.p.
	defb 070h,0c0h,030h,080h,030h,080h,030h,080h,010h,080h,010h,080h,011h,0c0h,030h,0c0h	; 887f  p.0.0.0.......0.
	defb 030h,080h,030h,0c0h,031h,080h,030h,080h,0f0h,080h,0f0h,081h,0f1h,083h,0f0h,08fh	; 888f  0.0.1.0.........
	defb 0f0h,08fh,0f0h,087h,0f1h,083h,0f0h,081h,0f0h,080h,070h,080h,071h,0c0h,070h,0c0h	; 889f  ..........p.q.p.
	defb 070h,0c0h,030h,0e0h,031h,0e0h,010h,0c0h,010h,0c0h,010h,0c0h,011h,0e0h,010h,0e0h	; 88af  p.0.1...........
	defb 010h,0c0h,010h,0f0h,011h,0e0h,010h,0e0h,010h,0c0h,010h,080h,011h,080h,011h,0e0h	; 88bf  ................
	defb 010h,0feh,010h,0ffh,010h,0feh,010h,0feh,010h,0fch,010h,0f8h,010h,0f8h,010h,0f0h	; 88cf  ................
	defb 010h,0e0h,011h,0e0h,031h,0c0h,030h,0c0h,030h,0e0h,030h,0f0h,032h,0e0h,070h,0c0h	; 88df  ....1.0.0.0.2.p.
	defb 070h,0e0h,070h,0f0h,072h,0e0h,070h,0c0h,070h,0c0h,030h,080h,032h,080h,030h,080h	; 88ef  p.p.r.p.p.0.2.0.
	defb 030h,0c0h,070h,0e0h,0f0h,0c0h,0f1h,081h,0f0h,083h,0f0h,087h,0f1h,087h,0f2h,087h	; 88ff  0.p.............
	defb 0f0h,08fh,0f0h,08fh,0f0h,087h,0f0h,087h,0f1h,0c3h,0f0h,0c3h,0f0h,0c1h,0f1h,0c1h	; 890f  ................
	defb 0f0h,0c1h,0f0h,080h,0f0h,080h,0f0h,080h,0f0h,080h,070h,080h,070h,080h,070h,080h	; 891f  ..........p.p.p.
	defb 070h,080h,071h,080h,031h,080h,031h,0c0h,031h,0f0h,032h,0e0h,032h,0c0h,010h,080h	; 892f  p.q.1.1.1.2.2...
	defb 010h,0c0h,010h,0c0h,010h,0e0h,012h,0e0h,012h,0e0h,012h,0f0h,010h,080h,010h,080h	; 893f  ................
	defb 030h,080h,030h,080h,010h,0e0h,010h,0f8h,030h,0fch,030h,0f8h,010h,0f0h,030h,0f0h	; 894f  0.0.....0.0...0.
	defb 030h,0e0h,0f0h,0c0h,0f0h,081h,0f0h,081h,0f0h,0c0h,0f0h,0e0h,071h,0f0h,071h,0f8h	; 895f  0...........q.q.
	defb 031h,0f8h,011h,0f8h,031h,0f0h,011h,0e0h,031h,0e0h,071h,0c0h,0f1h,0c0h,0f1h,081h	; 896f  1...1...1.q.....
	defb 0f1h,083h,0f1h,087h,0f2h,0c3h,0f2h,0c1h,0f2h,0e0h,0f2h,0f0h,0f1h,0f8h,0f1h,0f8h	; 897f  ................
	defb 0f1h,0f8h,0f0h,0f8h,072h,0f0h,072h,0e0h,032h,080h,030h,080h,030h,080h,030h,0c0h	; 898f  ....r.r.2.0.0.0.
	defb 012h,0e0h,012h,0c0h,012h,080h,010h,0c0h,010h,0feh,010h,0ffh,010h,0fch,012h,0f0h	; 899f  ................
	defb 032h,080h,031h,080h,032h,080h,032h,080h,011h,080h,011h,080h,012h,080h,012h,080h	; 89af  2.1.2.2.........
	defb 091h,099h,092h,09fh,012h,08fh,012h,080h,012h,080h,012h,0a0h,012h,080h,012h,080h	; 89bf  ................
	defb 012h,088h,012h,000h,012h,000h,012h,001h,011h,080h,011h,000h,052h,080h,011h,040h	; 89cf  ............R..@
	defb 011h,080h,012h,081h,012h,080h,010h,080h,011h,084h,010h,080h,010h,090h,010h,080h	; 89df  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,015h,080h,010h,080h,010h,080h	; 89ef  ................
	defb 010h,080h,030h,080h,0f0h,080h,0f0h,09fh,0f0h,080h,010h,080h,010h,0c0h,010h,0feh	; 89ff  ..0.............
	defb 010h,0ffh,010h,0feh,010h,0fch,010h,0fch,010h,0fch,030h,0fch,030h,0fch,030h,0fch	; 8a0f  ..........0.0.0.
	defb 030h,0fch,070h,0f8h,070h,0e0h,070h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; 8a1f  0.p.p.p.........
	defb 030h,0c0h,030h,0c0h,070h,0e0h,070h,0e0h,0f0h,0f0h,0f0h,0f9h,0f0h,0f0h,070h,0e0h	; 8a2f  0.0.p.p.......p.
	defb 030h,0c0h,010h,080h,010h,080h,010h,080h,030h,0c0h,030h,0e0h,010h,080h,010h,080h	; 8a3f  0.......0.0.....
	defb 030h,080h,030h,080h,070h,080h,070h,080h,0f0h,080h,0f0h,080h,0f0h,081h,0f0h,083h	; 8a4f  0.0.p.p.........
	defb 0f0h,087h,0f0h,08fh,0d0h,09fh,090h,0bfh,010h,0bfh,010h,0beh,011h,0bch,011h,0b8h	; 8a5f  ................
	defb 011h,0b0h,011h,080h,011h,080h,011h,080h,011h,080h,011h,080h,011h,080h,011h,091h	; 8a6f  ................
	defb 011h,091h,011h,091h,011h,091h,011h,091h,011h,091h,011h,091h,010h,080h,010h,080h	; 8a7f  ................
	defb 010h,085h,010h,085h,090h,0cdh,0f0h,0f8h,010h,080h,010h,080h,010h,080h,010h,080h	; 8a8f  ................
	defb 010h,080h,010h,089h,010h,089h,090h,089h,090h,099h,0d0h,0b9h,0f0h,0f0h,010h,080h	; 8a9f  ................
	defb 010h,080h,090h,088h,090h,088h,090h,088h,090h,090h,0d0h,090h,010h,08fh,010h,080h	; 8aaf  ................
	defb 010h,080h,013h,080h,010h,080h,013h,0c0h,010h,0c0h,013h,080h,010h,080h,013h,080h	; 8abf  ................
	defb 030h,080h,033h,080h,010h,080h,013h,080h,010h,088h,013h,080h,010h,094h,013h,080h	; 8acf  0.3.............
	defb 010h,080h,010h,080h,0f0h,083h,010h,080h,011h,080h,010h,09ch,010h,0beh,010h,0beh	; 8adf  ................
	defb 010h,0beh,010h,09ch,050h,0c0h,090h,0c0h,010h,0c1h,010h,0e2h,010h,0e4h,010h,0e4h	; 8aef  ....P...........
	defb 010h,0e2h,010h,0e1h,0d0h,0e0h,070h,0c0h,0f0h,083h,0f0h,09fh,0f0h,0bfh,0f0h,09fh	; 8aff  ......p.........
	defb 0f0h,0c3h,0f0h,0f8h,070h,0feh,030h,0ffh,0b0h,0ffh,0b0h,0ffh,0b0h,0ffh,0b0h,0ffh	; 8b0f  ....p.0.........
	defb 090h,0efh,090h,0d5h,090h,0ebh,090h,0d5h,090h,0efh,090h,0ffh,010h,0ffh,013h,0f0h	; 8b1f  ................
	defb 013h,0c0h,013h,080h,033h,080h,033h,080h,033h,080h,033h,080h,033h,080h,070h,080h	; 8b2f  ....3.3.3.3.3.p.
	defb 0f0h,081h,0f0h,087h,0f0h,087h,0f0h,08fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,08fh	; 8b3f  ................
	defb 0f0h,0c1h,0f0h,0e0h,0f0h,0f8h,0f0h,0f8h,070h,0e0h,030h,0c0h,030h,080h,010h,080h	; 8b4f  ........p.0.0...
	defb 010h,000h,012h,000h,010h,000h,010h,080h,012h,086h,010h,08fh,012h,08fh,010h,086h	; 8b5f  ................
	defb 010h,080h,010h,080h,032h,0c0h,070h,0c0h,0f0h,0e0h,0f0h,0c1h,0f0h,087h,0f0h,08fh	; 8b6f  ....2.p.........
	defb 0f0h,09fh,070h,09ch,030h,088h,010h,088h,010h,080h,010h,080h,010h,080h,010h,0c1h	; 8b7f  ..p.0...........
	defb 010h,0ffh,010h,0ffh,010h,0feh,010h,0fch,010h,0f8h,010h,0f0h,030h,0e0h,030h,0c0h	; 8b8f  ............0.0.
	defb 030h,080h,0f0h,081h,0f0h,083h,0f1h,080h,031h,080h,011h,080h,011h,040h,071h,040h	; 8b9f  0.......1....@q@
	defb 0f2h,040h,0f2h,000h,072h,000h,032h,000h,032h,000h,0f0h,000h,0f0h,007h,0f0h,00fh	; 8baf  .@..r.2.2.......
	defb 030h,00eh,010h,00ch,010h,00ch,010h,00ch,010h,006h,010h,006h,016h,006h,010h,006h	; 8bbf  0...............
	defb 010h,006h,010h,006h,010h,006h,010h,00eh,010h,006h,010h,006h,010h,006h,010h,006h	; 8bcf  ................
	defb 010h,006h,010h,006h,010h,006h,010h,003h,010h,006h,010h,003h,010h,000h,010h,000h	; 8bdf  ................
	defb 010h,000h,010h,000h,010h,000h,010h,000h,010h,00ch,010h,006h,010h,006h,010h,006h	; 8bef  ................
	defb 010h,003h,010h,006h,010h,006h,010h,003h,010h,006h,010h,006h,030h,00ch,030h,00ch	; 8bff  ............0.0.
	defb 030h,00ch,070h,00ch,0f0h,00ch,0f0h,00ch,070h,006h,030h,006h,070h,00ch,0f0h,00ch	; 8c0f  0.p.....p.0.p...
	defb 0f0h,00dh,0f0h,00dh,0f0h,00ch,0f0h,00ch,070h,00ch,030h,006h,010h,006h,010h,003h	; 8c1f  ........p.0.....
	defb 010h,006h,010h,006h,010h,006h,010h,003h,090h,001h,010h,003h,010h,003h,010h,000h	; 8c2f  ................
	defb 010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,010h,080h,010h,080h	; 8c3f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; 8c4f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,011h,080h,012h,0c0h	; 8c5f  ................
	defb 011h,080h,012h,0e0h,011h,080h,012h,0f0h,010h,080h,010h,0f8h,010h,080h,010h,0fch	; 8c6f  ................
	defb 011h,080h,012h,0fch,011h,080h,012h,0f8h,011h,080h,012h,0f1h,010h,080h,010h,080h	; 8c7f  ................
	defb 050h,090h,010h,080h,011h,080h,012h,080h,033h,0c0h,012h,080h,013h,080h,012h,080h	; 8c8f  P.......3.......
	defb 010h,080h,010h,080h,010h,080h,0f3h,0c0h,0f2h,0c1h,0f0h,0c7h,0f0h,087h,0f2h,083h	; 8c9f  ................
	defb 0f0h,083h,0f3h,087h,0f1h,087h,0f0h,081h,0f3h,080h,0f2h,081h,0f3h,087h,0f0h,087h	; 8caf  ................
	defb 0f0h,087h,0f1h,087h,0f0h,081h,0f3h,081h,0f0h,083h,0f2h,087h,0f3h,0c7h,0f2h,0e3h	; 8cbf  ................
	defb 0f0h,0e7h,0f1h,0c3h,0f1h,083h,0f0h,087h,0f1h,087h,0f0h,083h,0f2h,081h,0f3h,080h	; 8ccf  ................
	defb 072h,080h,030h,080h,032h,0c0h,030h,0e0h,012h,0f0h,010h,0f8h,012h,0fch,012h,0f8h	; 8cdf  r.0.2.0.........
	defb 013h,0fch,011h,0f8h,011h,0fch,013h,0f8h,014h,0fch,014h,0feh,010h,0feh,014h,0feh	; 8cef  ................
	defb 013h,0fch,014h,0feh,010h,0fch,010h,0feh,010h,0fch,014h,0feh,090h,0fch,014h,0f8h	; 8cff  ................
	defb 014h,0f8h,014h,0fch,010h,0fch,010h,0f8h,074h,0f8h,0f4h,0f8h,0f0h,0fch,0f4h,0f9h	; 8d0f  ........t.......
	defb 0f3h,0f1h,0f2h,0f3h,0f1h,0e3h,0f0h,0f0h,070h,0f8h,070h,0fch,070h,0feh,0f0h,0feh	; 8d1f  ........p.p.p...
	defb 070h,0ech,070h,0c8h,074h,0c0h,071h,0c0h,034h,0c0h,031h,0c0h,034h,080h,031h,080h	; 8d2f  p.p.t.q.4.1.4.1.
	defb 034h,080h,031h,080h,010h,080h,010h,080h,010h,080h,010h,080h,014h,080h,012h,080h	; 8d3f  4.1.............
	defb 014h,080h,012h,080h,014h,0c0h,012h,0c0h,014h,0c0h,032h,0c0h,070h,0e0h,0f0h,0e0h	; 8d4f  ..........2.p...
	defb 0f0h,0e0h,0f0h,0e1h,0f0h,0f0h,0f0h,0f1h,0f4h,0f1h,0f2h,0f3h,0f4h,0e3h,0f2h,0e3h	; 8d5f  ................
	defb 0f4h,0e1h,0f2h,0c7h,0f4h,0cfh,0f0h,087h,0f0h,083h,0f0h,081h,0f0h,081h,0f4h,0e0h	; 8d6f  ................
	defb 0f0h,0e0h,070h,0e0h,030h,0c0h,034h,0c0h,030h,0c0h,030h,0c0h,034h,0c0h,073h,0c0h	; 8d7f  ..p.0.4.0.0.4.s.
	defb 0f4h,0c0h,0f3h,0c1h,0f4h,083h,0f3h,087h,0f0h,08fh,0f0h,09fh,0f3h,081h,073h,080h	; 8d8f  ..............s.
	defb 033h,080h,033h,086h,013h,08ch,010h,098h,090h,099h,0d0h,0b0h,0d0h,0b0h,010h,0b0h	; 8d9f  3.3.............
	defb 010h,098h,010h,08ch,030h,083h,090h,081h,0d0h,080h,090h,0a1h,010h,083h,030h,086h	; 8daf  ....0.........0.
	defb 072h,08ch,0f1h,08ch,0f2h,08ch,0f1h,09ch,070h,088h,070h,080h,030h,080h,031h,080h	; 8dbf  r.......p.p.0.1.
	defb 031h,081h,010h,081h,010h,0c3h,010h,0ffh,010h,083h,010h,080h,010h,080h,010h,080h	; 8dcf  1...............
	defb 010h,08ch,010h,08ch,030h,086h,0f0h,087h,0f0h,087h,030h,080h,010h,080h,013h,080h	; 8ddf  ....0.....0.....
	defb 010h,080h,050h,092h,050h,092h,053h,092h,050h,092h,053h,092h,010h,092h,013h,0d2h	; 8def  ..P.P.S.P.S.....
	defb 010h,0d2h,033h,0dah,073h,092h,073h,092h,073h,092h,0f3h,09ch,0f0h,0c5h,0f3h,0e5h	; 8dff  ..3.s.s.s.......
	defb 0f0h,0c1h,0f3h,0c3h,0f0h,087h,0f3h,087h,0f0h,08fh,0f3h,0bfh,0f0h,080h,073h,080h	; 8e0f  ..............s.
	defb 070h,0c0h,033h,0e0h,030h,0f0h,033h,0fch,030h,0fch,033h,0f8h,034h,0f0h,073h,0e0h	; 8e1f  p.3.0.3.0.3.4.s.
	defb 0f4h,0e0h,0f3h,0c0h,0f0h,0c1h,0f0h,0c3h,0f4h,0c1h,0f3h,080h,0f2h,080h,071h,080h	; 8e2f  ..............q.
	defb 072h,080h,073h,0c0h,074h,0e0h,070h,0f0h,070h,0f8h,070h,0fch,070h,0fch,070h,0fch	; 8e3f  r.s.t.p.p.p.p.p.
	defb 074h,0fch,073h,0f8h,072h,0f8h,011h,0f0h,070h,0f0h,070h,0e0h,070h,0e0h,070h,0e0h	; 8e4f  t.s.r...p.p.p.p.
	defb 030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,080h,010h,080h,010h,080h	; 8e5f  0.0.0.0.0.0.....
	defb 010h,080h,011h,080h,031h,080h,031h,08ch,031h,09eh,071h,0bfh,071h,0bch,0d0h,0b8h	; 8e6f  ....1.1.1.q.q...
	defb 0d0h,090h,090h,081h,090h,081h,010h,083h,010h,086h,011h,08ch,011h,08ch,011h,098h	; 8e7f  ................
	defb 011h,098h,011h,080h,011h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; 8e8f  ................
	defb 010h,080h,010h,080h,010h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; 8e9f  ................
	defb 013h,0c0h,010h,0f0h,010h,0fch,010h,0feh,010h,0c6h,010h,082h,010h,092h,010h,092h	; 8eaf  ................
	defb 010h,092h,013h,0feh,013h,0c6h,013h,082h,013h,092h,013h,082h,013h,0c6h,010h,0feh	; 8ebf  ................
	defb 010h,0c2h,010h,082h,010h,09eh,010h,086h,010h,0c2h,010h,0f2h,010h,0c2h,010h,086h	; 8ecf  ................
	defb 010h,09eh,012h,082h,012h,0c2h,012h,0feh,012h,082h,012h,082h,012h,08eh,010h,08eh	; 8edf  ................
	defb 010h,0deh,010h,0feh,010h,082h,010h,082h,010h,0feh,010h,082h,010h,082h,010h,0f2h	; 8eef  ................
	defb 010h,0f2h,010h,0f2h,010h,0feh,010h,082h,010h,082h,010h,0aah,012h,0aah,012h,0aah	; 8eff  ................
	defb 012h,0feh,012h,0fch,012h,0fch,012h,0f8h,010h,0f8h,010h,0f0h,010h,0f0h,010h,0e0h	; 8f0f  ................
	defb 010h,0e0h,010h,0c0h,010h,0c0h,010h,0c0h,010h,0c0h,010h,0c0h,011h,0c0h,010h,0c0h	; 8f1f  ................
	defb 011h,080h,010h,080h,010h,080h,012h,080h,010h,080h,010h,080h,011h,080h,090h,09fh	; 8f2f  ................
	defb 012h,084h,010h,084h,0f0h,087h,0f3h,087h,0f0h,0c3h,0f1h,0f1h,070h,0c0h,034h,080h	; 8f3f  ............p.4.
	defb 030h,080h,010h,088h,014h,089h,010h,099h,0b0h,0f9h,0f4h,0f9h,0f0h,0f9h,0f0h,0f0h	; 8f4f  0...............
	defb 0f4h,0f0h,0f0h,0e0h,070h,0e0h,070h,0c0h,074h,0c2h,010h,08eh,010h,09fh,014h,08fh	; 8f5f  ....p.p.t.......
	defb 010h,08fh,010h,086h,010h,08fh,014h,08fh,010h,08fh,010h,086h,014h,08eh,010h,087h	; 8f6f  ................
	defb 014h,086h,030h,086h,033h,000h,070h,040h,0f0h,071h,072h,040h,010h,004h,010h,00eh	; 8f7f  ..0.3.p@.qr@....
	defb 010h,00eh,030h,044h,070h,060h,0f0h,071h,0f0h,071h,0f0h,071h,0f0h,060h,0f0h,060h	; 8f8f  ..0Dp`.q.q.q.`.`
	defb 070h,060h,070h,040h,030h,040h,030h,044h,030h,000h,010h,000h,097h,000h,010h,010h	; 8f9f  p`p@0@0D0.......
	defb 010h,001h,010h,010h,010h,000h,050h,020h,010h,002h,050h,000h,010h,000h,090h,010h	; 8faf  ......P ..P.....
	defb 010h,000h,010h,002h,050h,008h,010h,000h,010h,022h,050h,000h,010h,000h,010h,008h	; 8fbf  ....P...."P.....
	defb 010h,000h,010h,002h,010h,000h,010h,000h,090h,004h,010h,000h,010h,000h,010h,008h	; 8fcf  ................
	defb 090h,000h,010h,000h,010h,020h,010h,000h,010h,000h,010h,000h,010h,000h,010h,010h	; 8fdf  ..... ..........
	defb 010h,000h,010h,000h,090h,000h,010h,000h,010h,000h,010h,001h,010h,000h,010h,004h	; 8fef  ................
	defb 010h,000h,010h,000h,010h,000h,010h,000h,010h,010h,010h,000h,010h,000h,010h,002h	; 8fff  ................
	defb 010h,000h,010h,000h,010h,000h,010h,000h,010h,000h,050h,000h,010h,000h,010h,000h	; 900f  ..........P.....
	defb 010h,000h,010h,000h,010h,000h,010h,000h,010h,008h,010h,000h,010h,000h,010h,000h	; 901f  ................
	defb 010h,000h,010h,008h,010h,01ch,010h,008h,010h,000h,010h,000h,010h,000h,010h,000h	; 902f  ................
	defb 090h,000h,010h,000h,010h,000h,050h,000h,010h,000h,010h,000h,010h,080h,010h,080h	; 903f  ......P.........
	defb 010h,080h,010h,080h,010h,0c0h,030h,0c0h,030h,0c0h,010h,080h,010h,080h,010h,080h	; 904f  ......0.0.......
	defb 010h,080h,030h,080h,070h,0c0h,030h,0c0h,010h,0e0h,010h,0c0h,010h,0c0h,070h,0c0h	; 905f  ..0.p.0.......p.
	defb 0f0h,0c1h,070h,0c0h,010h,0c0h,010h,0c0h,010h,0c0h,0f0h,080h,030h,080h,010h,080h	; 906f  ..p.........0...
	defb 0f0h,087h,030h,080h,0f0h,0c0h,030h,0c0h,011h,0c0h,0f0h,0e3h,0f0h,0e0h,010h,0c0h	; 907f  ..0...0.........
	defb 010h,0f0h,011h,0f0h,0f0h,0e0h,0f0h,0e3h,030h,0e0h,010h,0f0h,010h,0f0h,010h,0e0h	; 908f  ........0.......
	defb 010h,0c0h,031h,0f0h,010h,0f0h,030h,0f8h,010h,0f8h,010h,0fch,011h,0feh,010h,0fch	; 909f  ..1...0.........
	defb 010h,0fch,010h,0fch,010h,0ffh,010h,0ffh,090h,0ffh,011h,0feh,010h,0feh,030h,0f8h	; 90af  ..............0.
	defb 010h,0feh,010h,0feh,010h,0feh,010h,0f8h,010h,0e0h,010h,0c0h,010h,0c0h,012h,0c0h	; 90bf  ................
	defb 010h,0c0h,010h,0c0h,010h,0e0h,010h,0f0h,011h,0fch,010h,0f8h,030h,0f8h,010h,0f8h	; 90cf  ............0...
	defb 070h,0f0h,030h,0f0h,0f0h,0f0h,0f0h,0e1h,0f0h,083h,0f1h,083h,0f0h,081h,070h,080h	; 90df  p.0...........p.
	defb 0f0h,080h,0f0h,087h,0f0h,08fh,0f0h,083h,0f0h,080h,072h,080h,070h,080h,030h,080h	; 90ef  ..........r.p.0.
	defb 031h,080h,030h,080h,070h,080h,0f0h,080h,0f0h,087h,0f0h,08fh,0f0h,087h,0f0h,081h	; 90ff  1.0.p...........
	defb 0f4h,081h,0f0h,0e1h,0f0h,0c0h,0f0h,081h,0f0h,083h,0f0h,087h,0f0h,09fh,0f0h,08fh	; 910f  ................
	defb 0f0h,083h,0f4h,081h,070h,080h,070h,0c0h,030h,0a0h,030h,090h,010h,088h,014h,084h	; 911f  ....p.p.0.0.....
	defb 010h,092h,010h,09ah,010h,0ceh,010h,0ffh,010h,0ffh,010h,0ffh,010h,0feh,010h,0feh	; 912f  ................
	defb 010h,0ffh,010h,0ffh,010h,0feh,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; 913f  ................
	defb 010h,080h,010h,090h,010h,080h,010h,082h,014h,080h,010h,088h,010h,080h,010h,082h	; 914f  ................
	defb 010h,080h,010h,088h,010h,080h,010h,080h,010h,082h,010h,080h,010h,080h,014h,080h	; 915f  ................
	defb 010h,084h,010h,084h,010h,084h,010h,084h,010h,084h,010h,080h,010h,088h,014h,080h	; 916f  ................
	defb 010h,080h,010h,088h,010h,080h,010h,080h,010h,088h,01ch,082h,010h,080h,070h,0f0h	; 917f  ..............p.
	defb 010h,080h,0f0h,0e0h,010h,080h,030h,0f0h,010h,080h,0f0h,0f0h,010h,080h,030h,0e0h	; 918f  ......0.......0.
	defb 010h,080h,073h,0f0h,010h,0c0h,030h,0f8h,010h,080h,070h,0f0h,010h,080h,010h,080h	; 919f  ..s...0...p.....
	defb 030h,0f0h,030h,0f0h,010h,080h,010h,080h,070h,0e0h,070h,0e0h,010h,0c0h,010h,0c0h	; 91af  0.0.....p.p.....
	defb 0f0h,0f8h,0f0h,0f8h,010h,080h,011h,080h,030h,0f0h,030h,0f8h,010h,0e0h,010h,0fch	; 91bf  ........0.0.....
	defb 010h,080h,031h,0e0h,010h,080h,010h,0c0h,030h,0f8h,010h,0e0h,010h,0e0h,030h,0c0h	; 91cf  ..1.....0.....0.
	defb 070h,0c0h,030h,0c0h,010h,0e0h,010h,0f8h,010h,0fch,010h,0f8h,010h,0f8h,010h,0f8h	; 91df  p.0.............
	defb 010h,0f8h,011h,0fch,010h,0feh,010h,0feh,011h,0feh,010h,0fch,010h,0ffh,011h,0ffh	; 91ef  ................
	defb 010h,0f8h,010h,0e0h,010h,0f0h,010h,0f8h,010h,0fch,011h,0fch,010h,0feh,010h,0f8h	; 91ff  ................
	defb 012h,0f8h,010h,0fch,010h,0fch,010h,0fch,010h,0feh,010h,0fch,010h,0f0h,011h,0f8h	; 920f  ................
	defb 010h,0e0h,010h,0e0h,010h,0e0h,010h,0f0h,010h,0f0h,010h,0f0h,010h,0f8h,010h,0f8h	; 921f  ................
	defb 010h,0fch,014h,0fch,010h,0feh,010h,0feh,010h,0ffh,030h,0ffh,030h,0ffh,030h,0ffh	; 922f  ..........0.0.0.
	defb 030h,0ffh,030h,0ffh,030h,0ffh,030h,0ffh,030h,0ffh,030h,0ffh,010h,080h,010h,080h	; 923f  0.0.0.0.0.0.....
	defb 010h,080h,010h,080h,010h,080h,010h,080h,014h,080h,010h,0c0h,010h,0c0h,010h,0c0h	; 924f  ................
	defb 014h,0c0h,010h,0c0h,010h,0c0h,010h,0c0h,014h,0e0h,010h,0e0h,010h,0f0h,010h,0f8h	; 925f  ................
	defb 010h,0f8h,014h,0f8h,010h,0f8h,010h,0fch,010h,0feh,010h,0feh,014h,0feh,010h,0feh	; 926f  ................
	defb 010h,0feh,010h,0feh,010h,0ffh,010h,0ffh,010h,0ffh,014h,0ffh,010h,0ffh,010h,0ffh	; 927f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,0c0h,010h,0c0h,010h,0c0h,010h,0c0h	; 928f  ................
	defb 010h,0c0h,010h,0e0h,010h,0f0h,010h,0f0h,010h,0f0h,010h,0f0h,014h,0f0h,010h,0f8h	; 929f  ................
	defb 014h,0fch,010h,0fch,014h,0fch,010h,0feh,014h,0ffh,010h,0ffh,014h,0ffh,010h,0ffh	; 92af  ................
	defb 014h,0ffh,010h,0ffh,014h,0ffh,012h,080h,010h,080h,010h,0a0h,011h,0a0h,010h,0a0h	; 92bf  ................
	defb 011h,080h,010h,0a0h,011h,0a0h,010h,0a0h,011h,090h,010h,080h,010h,090h,010h,090h	; 92cf  ................
	defb 011h,090h,010h,080h,010h,088h,010h,088h,011h,088h,010h,080h,010h,088h,011h,088h	; 92df  ................
	defb 010h,084h,010h,080h,010h,084h,010h,084h,011h,084h,010h,080h,010h,082h,010h,082h	; 92ef  ................
	defb 010h,082h,010h,080h,010h,082h,010h,082h,010h,081h,010h,080h,010h,081h,010h,081h	; 92ff  ................
	defb 010h,081h,010h,080h,01bh,0f8h,010h,0feh,010h,0ffh,010h,083h,011h,081h,011h,081h	; 930f  ................
	defb 010h,083h,010h,0ffh,010h,0ffh,010h,0ffh,010h,080h,010h,080h,010h,080h,010h,080h	; 931f  ................
	defb 030h,080h,030h,080h,070h,080h,070h,0c0h,0f0h,0e0h,0f0h,0f0h,070h,0f8h,070h,0bch	; 932f  0.0.p.p.....p.p.
	defb 070h,09ch,030h,08ch,030h,086h,030h,086h,010h,086h,010h,083h,010h,081h,010h,081h	; 933f  p.0.0.0.........
	defb 030h,081h,030h,081h,030h,082h,030h,082h,070h,084h,070h,084h,0f0h,084h,0f0h,084h	; 934f  0.0.0.0.p.p.....
	defb 0f0h,084h,0f0h,088h,0f0h,089h,0f0h,089h,0f0h,089h,0f0h,088h,0f0h,090h,0f0h,088h	; 935f  ................
	defb 0f0h,088h,070h,090h,030h,0a0h,030h,0a4h,030h,0a4h,010h,0a4h,010h,0a6h,010h,0c4h	; 936f  ..p.0.0.0.......
	defb 010h,0c4h,010h,0c4h,010h,0c0h,010h,0c0h,010h,0c4h,010h,084h,010h,084h,010h,084h	; 937f  ................
	defb 010h,084h,010h,086h,010h,086h,010h,086h,010h,08eh,010h,08eh,010h,08eh,010h,08eh	; 938f  ................
	defb 010h,08fh,011h,08fh,010h,08fh,010h,08fh,010h,08eh,010h,087h,010h,087h,010h,087h	; 939f  ................
	defb 010h,0c2h,010h,0e0h,010h,0f8h,010h,0feh,010h,08fh,010h,09fh,010h,09eh,070h,098h	; 93af  ..............p.
	defb 0f0h,0e1h,0f0h,087h,0f0h,09fh,010h,080h,015h,080h,010h,080h,010h,080h,010h,0a0h	; 93bf  ................
	defb 010h,0a0h,010h,0a8h,010h,0a8h,010h,0aah,010h,0eah,010h,0bbh,010h,0afh,010h,0bfh	; 93cf  ................
	defb 010h,087h,010h,09eh,010h,087h,010h,083h,010h,086h,010h,09eh,010h,088h,010h,0beh	; 93df  ................
	defb 010h,09eh,014h,08fh,010h,09eh,014h,08eh,010h,0bfh,010h,082h,010h,087h,010h,09fh	; 93ef  ................
	defb 034h,09eh,034h,0bch,0f4h,0b0h,0f4h,0c3h,0f0h,08fh,010h,09eh,010h,09ch,011h,098h	; 93ff  4.4.............
	defb 010h,090h,010h,09fh,091h,09fh,010h,08eh,010h,08eh,011h,08fh,010h,08ch,010h,08fh	; 940f  ................
	defb 011h,08eh,010h,08eh,010h,09ch,010h,09ch,010h,09ch,010h,08eh,010h,08eh,090h,09ch	; 941f  ................
	defb 010h,09eh,010h,09dh,010h,098h,010h,09fh,010h,09bh,010h,099h,010h,093h,050h,094h	; 942f  ..............P.
	defb 010h,09ah,010h,099h,090h,09eh,010h,093h,090h,090h,010h,090h,010h,080h,010h,080h	; 943f  ................
	defb 012h,0c0h,010h,080h,010h,080h,010h,080h,012h,0c0h,010h,080h,010h,080h,010h,080h	; 944f  ................
	defb 012h,0e0h,010h,080h,010h,080h,010h,080h,012h,0e0h,010h,080h,010h,080h,010h,080h	; 945f  ................
	defb 010h,0f0h,010h,080h,011h,080h,010h,080h,010h,0f0h,010h,080h,011h,080h,010h,080h	; 946f  ................
	defb 010h,0f8h,010h,080h,013h,0c0h,010h,080h,010h,0f8h,010h,080h,010h,0a0h,010h,080h	; 947f  ................
	defb 010h,0fch,010h,080h,013h,0a0h,010h,080h,010h,0fch,010h,080h,010h,090h,010h,080h	; 948f  ................
	defb 010h,0feh,010h,080h,010h,090h,010h,080h,010h,0feh,010h,080h,010h,0c0h,010h,088h	; 949f  ................
	defb 010h,080h,010h,082h,010h,080h,010h,081h,010h,083h,010h,08fh,010h,0ffh,010h,08fh	; 94af  ................
	defb 010h,083h,010h,081h,010h,081h,010h,081h,010h,080h,010h,082h,010h,082h,010h,082h	; 94bf  ................
	defb 010h,080h,010h,084h,011h,084h,010h,084h,011h,084h,010h,084h,010h,080h,010h,082h	; 94cf  ................
	defb 010h,082h,010h,082h,010h,080h,010h,081h,010h,081h,010h,0ffh,010h,087h,010h,0ffh	; 94df  ................
	defb 014h,080h,010h,08fh,010h,08fh,010h,08fh,014h,080h,010h,08fh,010h,086h,010h,084h	; 94ef  ................
	defb 010h,084h,010h,088h,010h,090h,010h,090h,010h,088h,010h,084h,010h,08ch,014h,08ch	; 94ff  ................
	defb 014h,086h,014h,086h,014h,086h,014h,086h,014h,083h,014h,08ch,014h,08ch,014h,086h	; 950f  ................
	defb 014h,084h,014h,084h,014h,084h,014h,084h,014h,088h,014h,088h,014h,08ch,014h,08ch	; 951f  ................
	defb 014h,08ch,014h,08ch,014h,086h,014h,086h,014h,086h,014h,086h,014h,084h,014h,084h	; 952f  ................
	defb 014h,0c2h,010h,0c2h,010h,0c2h,010h,082h,010h,084h,010h,084h,010h,088h,010h,088h	; 953f  ................
	defb 010h,084h,010h,08ch,010h,098h,010h,09ch,010h,098h,010h,08ch,010h,08ch,010h,086h	; 954f  ................
	defb 010h,083h,010h,083h,010h,083h,090h,087h,090h,087h,090h,087h,091h,08fh,091h,08fh	; 955f  ................
	defb 091h,08fh,0f9h,0ffh,010h,080h,0f0h,087h,0f0h,083h,0f0h,083h,0f0h,0c1h,0f0h,0c1h	; 956f  ................
	defb 0f0h,0c0h,070h,0e0h,030h,0f0h,030h,0f8h,030h,0feh,010h,0feh,010h,0ffh,010h,0ffh	; 957f  ..p.0.0.0.......
	defb 010h,0ffh,030h,0ffh,030h,0f7h,030h,080h,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh	; 958f  ..0.0.0.........
	defb 0f0h,09fh,0f0h,08fh,0f0h,087h,0f4h,0c7h,0f0h,0c7h,0f0h,0c7h,0f0h,0c3h,0f0h,0e3h	; 959f  ................
	defb 0f0h,0e3h,0f4h,0e3h,0f0h,0e1h,0f0h,0f1h,0f4h,0f1h,0f0h,0f0h,0f0h,0f8h,0f4h,0f8h	; 95af  ................
	defb 070h,0f8h,070h,0fch,030h,0fch,014h,0feh,010h,0ffh,030h,0ffh,030h,080h,0f0h,09fh	; 95bf  p.p.0.....0.0...
	defb 013h,090h,010h,084h,013h,0c4h,010h,0c2h,010h,0a2h,010h,0a1h,013h,091h,090h,090h	; 95cf  ................
	defb 093h,088h,050h,088h,050h,084h,033h,084h,030h,082h,010h,082h,013h,081h,033h,0ffh	; 95df  ..P.P.3.0.....3.
	defb 033h,080h,030h,080h,030h,080h,030h,080h,073h,080h,0f3h,080h,0f3h,083h,0f0h,087h	; 95ef  3.0.0.0.s.......
	defb 0f0h,08fh,0f0h,08fh,0f3h,087h,0f3h,083h,0f3h,080h,070h,080h,030h,080h,033h,080h	; 95ff  ..........p.0.3.
	defb 013h,080h,013h,0c0h,010h,0c0h,010h,0e0h,013h,0e0h,013h,0f0h,013h,0f8h,010h,0fch	; 960f  ................
	defb 010h,0feh,010h,0ffh,011h,0ffh,010h,0e7h,011h,0c3h,010h,087h,010h,08fh,010h,0bfh	; 961f  ................
	defb 010h,08fh,010h,087h,010h,083h,010h,083h,010h,081h,011h,081h,010h,081h,010h,087h	; 962f  ................
	defb 010h,081h,011h,081h,011h,080h,010h,081h,010h,083h,010h,081h,010h,087h,011h,08eh	; 963f  ................
	defb 011h,0f8h,011h,0c1h,010h,083h,010h,087h,010h,089h,011h,092h,010h,091h,010h,089h	; 964f  ................
	defb 010h,091h,014h,092h,010h,08ah,010h,092h,010h,08ah,010h,091h,010h,08ah,010h,09ah	; 965f  ................
	defb 010h,092h,010h,08ah,010h,089h,010h,085h,010h,086h,010h,086h,010h,09ah,010h,08ch	; 966f  ................
	defb 010h,08ch,010h,086h,010h,086h,010h,082h,010h,082h,010h,084h,010h,088h,011h,090h	; 967f  ................
	defb 011h,08ch,010h,083h,010h,081h,010h,082h,010h,086h,010h,08ch,010h,08ch,014h,084h	; 968f  ................
	defb 010h,082h,010h,081h,010h,081h,010h,082h,011h,084h,010h,082h,010h,084h,010h,084h	; 969f  ................
	defb 010h,084h,010h,084h,014h,082h,010h,084h,010h,084h,010h,084h,012h,0c0h,010h,0c0h	; 96af  ................
	defb 010h,0c0h,012h,0e0h,010h,0e0h,012h,0f0h,010h,0f8h,012h,0fch,010h,0feh,012h,0feh	; 96bf  ................
	defb 010h,0beh,010h,09eh,010h,08eh,010h,09eh,010h,0beh,010h,0fch,010h,0fch,010h,0f8h	; 96cf  ................
	defb 010h,0f8h,010h,0f0h,010h,0f0h,010h,0e0h,030h,0e0h,070h,0c0h,073h,080h,0f3h,080h	; 96df  ........0.p.s...
	defb 0f3h,081h,0f3h,083h,0f3h,087h,0f0h,08fh,0f0h,09fh,0f0h,08fh,0f0h,087h,0f0h,083h	; 96ef  ................
	defb 0f0h,081h,0f0h,080h,070h,080h,0f0h,080h,0f0h,081h,0f0h,083h,0f0h,007h,0f0h,08fh	; 96ff  ....p...........
	defb 0f0h,007h,0f0h,083h,0f0h,007h,0f0h,00fh,0f0h,01fh,0f0h,00fh,0f0h,007h,0f0h,003h	; 970f  ................
	defb 0f7h,001h,0f0h,000h,0f0h,001h,0f0h,003h,0f0h,007h,0f0h,00fh,0f0h,00fh,0f0h,08fh	; 971f  ................
	defb 0f0h,00fh,0d0h,09fh,010h,01eh,010h,09ch,010h,018h,010h,090h,013h,098h,010h,09ch	; 972f  ................
	defb 010h,098h,013h,09ch,010h,09fh,010h,098h,013h,09ch,010h,09eh,013h,098h,010h,090h	; 973f  ................
	defb 010h,098h,013h,09ch,010h,09eh,010h,09fh,013h,09eh,010h,09ch,010h,098h,010h,09ch	; 974f  ................
	defb 013h,09eh,010h,09ch,010h,098h,010h,090h,013h,098h,010h,09eh,013h,090h,010h,098h	; 975f  ................
	defb 010h,098h,013h,09ch,010h,096h,010h,093h,013h,091h,010h,093h,010h,091h,013h,091h	; 976f  ................
	defb 030h,093h,010h,096h,013h,09ch,010h,098h,010h,090h,013h,090h,010h,090h,013h,090h	; 977f  0...............
	defb 090h,09fh,0f3h,08fh,030h,080h,090h,080h,013h,088h,010h,080h,010h,095h,051h,088h	; 978f  ....0.........Q.
	defb 090h,088h,010h,080h,010h,091h,013h,080h,010h,082h,010h,0c0h,010h,088h,010h,082h	; 979f  ................
	defb 031h,090h,010h,088h,050h,082h,013h,080h,010h,089h,010h,080h,090h,0a0h,011h,084h	; 97af  1...P...........
	defb 090h,080h,014h,090h,030h,081h,010h,088h,010h,0c1h,034h,088h,010h,080h,011h,0c1h	; 97bf  ....0.....4.....
	defb 050h,080h,050h,088h,013h,080h,010h,080h,010h,081h,010h,082h,011h,0a0h,050h,080h	; 97cf  P.P...........P.
	defb 010h,091h,010h,080h,034h,081h,010h,088h,010h,080h,010h,0c1h,010h,090h,091h,084h	; 97df  ....4...........
	defb 010h,084h,013h,08dh,010h,088h,010h,085h,014h,080h,050h,0c0h,010h,080h,012h,084h	; 97ef  ..........P.....
	defb 010h,084h,090h,080h,013h,080h,010h,090h,090h,080h,011h,080h,010h,082h,010h,0a0h	; 97ff  ................
	defb 053h,080h,010h,088h,050h,080h,013h,089h,010h,080h,010h,092h,052h,080h,010h,084h	; 980f  S...P.......R...
	defb 031h,082h,010h,090h,090h,088h,013h,080h,010h,082h,051h,090h,010h,084h,091h,080h	; 981f  1.........Q.....
	defb 030h,0a2h,090h,080h,0d1h,08ah,010h,084h,030h,09bh,010h,090h,093h,094h,010h,09ah	; 982f  0.......0.......
	defb 031h,091h,010h,090h,050h,094h,012h,091h,010h,098h,090h,090h,0f0h,09fh,0f0h,09fh	; 983f  1...P...........
	defb 0f0h,09fh,0f0h,09bh,000h,080h,000h,080h,0f3h,09fh,0f0h,09eh,0f0h,09fh,0f0h,09fh	; 984f  ................
	defb 0b0h,09fh,0f0h,09fh,0f3h,09fh,0f0h,09dh,0f0h,09fh,0f0h,09fh,0f0h,08fh,0f0h,08bh	; 985f  ................
	defb 0f3h,08fh,0b0h,08fh,0f0h,08fh,070h,08fh,0f0h,08fh,0f0h,08bh,0f0h,08fh,0f3h,08fh	; 986f  ......p.........
	defb 0f0h,08fh,0d0h,08fh,0f0h,08fh,0f0h,08fh,070h,08fh,0f0h,08fh,0f3h,085h,0f0h,0c7h	; 987f  ........p.......
	defb 0f0h,0c7h,0b0h,0c7h,0f0h,0c7h,070h,0c7h,0f0h,0c7h,0f3h,0c7h,070h,0c3h,0f0h,0e3h	; 988f  ......p.....p...
	defb 0d0h,0e3h,070h,0e3h,0f0h,0e3h,0f0h,0e3h,0f0h,063h,0b0h,0e3h,0f0h,0e1h,0f0h,0f1h	; 989f  ..p......c......
	defb 0b0h,0f1h,0f0h,071h,0f0h,0d1h,0f0h,0f1h,0d0h,071h,0f0h,0f1h,0f0h,0f0h,0b0h,0f8h	; 98af  ...q.....q......
	defb 0f0h,0f8h,0f0h,078h,0f0h,068h,0d0h,0f8h,0f0h,078h,0f0h,0f8h,070h,0f8h,050h,0ech	; 98bf  ...x.h...x..p.P.
	defb 070h,0fch,070h,0bch,030h,0f4h,030h,0feh,030h,0feh,030h,05eh,010h,0feh,010h,077h	; 98cf  p.p.0.0.0.0^...w
	defb 010h,07fh,010h,0fdh,010h,0ffh,010h,0efh,010h,0ffh,010h,0bfh,010h,0efh,010h,0ffh	; 98df  ................
	defb 014h,0fdh,014h,0ffh,014h,0ffh,014h,0fbh,010h,0dfh,010h,0ffh,030h,0f7h,030h,0ffh	; 98ef  ............0.0.
	defb 030h,0fbh,030h,0deh,070h,0feh,070h,0f6h,070h,0beh,070h,0fch,0b0h,0f4h,0f0h,0fch	; 98ff  0.0.p.p.p.p.....
	defb 0f0h,0ech,0f0h,07ch,0f0h,0fch,0f0h,03ch,0f0h,0fch,0f0h,0e8h,0f0h,079h,0b0h,0f9h	; 990f  ...|...<.....y..
	defb 0f0h,0d9h,0d0h,079h,0f0h,0f9h,0f0h,0d9h,070h,0f9h,0f0h,0f1h,0f0h,0d3h,0f0h,0f2h	; 991f  ...y....p.......
	defb 0f0h,0f3h,0b0h,0f3h,0f0h,0f3h,0f0h,0d3h,0d0h,0f3h,0f0h,0e3h,0f0h,067h,070h,0e7h	; 992f  .............gp.
	defb 0f0h,0e7h,0f3h,0e6h,0f0h,0e7h,0d0h,0e7h,0f0h,0e7h,0f3h,0c6h,0d0h,0cfh,0f3h,0cbh	; 993f  ................
	defb 0b0h,0cfh,0f0h,0cfh,0f0h,0cdh,0f3h,0cfh,0b0h,0cfh,0f0h,0cfh,0b0h,0cfh,0f0h,0ceh	; 994f  ................
	defb 0f0h,0cbh,0f3h,0cfh,0f0h,0cfh,0f0h,0cdh,0b0h,0cfh,0f0h,08eh,0f0h,097h,0f0h,09fh	; 995f  ................
	defb 0b0h,09fh,0f3h,09bh,070h,09fh,0f0h,09fh,0f0h,09dh,0f0h,09fh,070h,09fh,0f0h,09fh	; 996f  ....p.......p...
	defb 0f0h,097h,0b0h,01fh,0f0h,01fh,0f0h,01fh,0f0h,01eh,0f0h,01fh,0f0h,09fh,070h,010h	; 997f  ..............p.
	defb 070h,01dh,0f0h,01eh,0f0h,09fh,030h,09ch,0d0h,09eh,030h,09ch,0f0h,09fh,0f0h,098h	; 998f  p.....0...0.....
	defb 070h,097h,070h,097h,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,070h,090h	; 999f  p.p...........p.
	defb 070h,09dh,070h,09dh,0f1h,09fh,010h,09eh,0f0h,09dh,010h,09eh,0f0h,09fh,070h,097h	; 99af  p.p...........p.
	defb 070h,098h,070h,09fh,0f0h,09fh,010h,09ch,0f0h,09fh,0f0h,096h,070h,095h,070h,09bh	; 99bf  p.p.........p.p.
	defb 0f0h,09fh,010h,09ch,070h,09fh,010h,09ch,0f0h,09fh,070h,090h,0f0h,09fh,010h,09ch	; 99cf  ....p.....p.....
	defb 0b0h,09fh,070h,09fh,0b0h,09fh,010h,09ch,0f0h,09fh,0f0h,090h,070h,09bh,0f0h,090h	; 99df  ..p.........p...
	defb 0f0h,09fh,0f0h,09fh,0f2h,09fh,0f0h,09fh,0f0h,09fh,0f2h,09fh,0f0h,09fh,0f0h,09fh	; 99ef  ................
	defb 0f2h,09fh,0f0h,09fh,0f0h,09fh,0f2h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh	; 99ff  ................
	defb 0f0h,09fh,0f3h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f4h,01fh	; 9a0f  ................
	defb 0f4h,01fh,0f4h,01fh,0f4h,01fh,0f4h,01fh,0f4h,01fh,0f0h,01fh,0f4h,01fh,0f4h,01fh	; 9a1f  ................
	defb 0f4h,01fh,0f4h,01fh,0f4h,01fh,0f4h,01fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh	; 9a2f  ................
	defb 0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,08fh,0f0h,08fh	; 9a3f  ................
	defb 0f0h,08fh,0f0h,08fh,0f0h,087h,0f0h,087h,0f0h,087h,0f0h,083h,0f0h,083h,0f0h,081h	; 9a4f  ................
	defb 0f0h,080h,0f0h,080h,070h,080h,070h,080h,071h,080h,071h,080h,030h,080h,030h,080h	; 9a5f  ....p.p.q.q.0.0.
	defb 030h,080h,030h,080h,030h,080h,030h,080h,030h,080h,030h,086h,014h,08fh,010h,08fh	; 9a6f  0.0.0.0.0.0.....
	defb 010h,086h,010h,080h,014h,0a0h,010h,080h,014h,098h,010h,098h,010h,080h,01ah,081h	; 9a7f  ................
	defb 010h,081h,010h,081h,010h,081h,010h,081h,010h,081h,010h,0c3h,010h,0ffh,010h,0ffh	; 9a8f  ................
	defb 010h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh,010h,0feh,010h,0feh	; 9a9f  ................
	defb 010h,0fch,011h,0fch,010h,0f8h,014h,0f0h,010h,0e0h,011h,0c0h,010h,080h,010h,080h	; 9aaf  ................
	defb 012h,084h,010h,080h,010h,080h,012h,081h,010h,080h,010h,080h,010h,080h,010h,080h	; 9abf  ................
	defb 011h,0e0h,011h,0f0h,011h,0e0h,010h,080h,010h,0f8h,010h,080h,010h,088h,010h,080h	; 9acf  ................
	defb 010h,084h,010h,080h,010h,082h,010h,080h,010h,081h,010h,080h,010h,081h,010h,081h	; 9adf  ................
	defb 010h,081h,010h,080h,010h,081h,010h,081h,010h,080h,010h,081h,010h,081h,010h,081h	; 9aef  ................
	defb 010h,080h,010h,082h,010h,082h,010h,082h,010h,080h,010h,082h,010h,080h,010h,084h	; 9aff  ................
	defb 010h,084h,010h,080h,010h,082h,010h,082h,010h,082h,010h,080h,010h,082h,010h,082h	; 9b0f  ................
	defb 010h,082h,010h,080h,010h,084h,010h,084h,010h,084h,010h,080h,010h,080h,010h,084h	; 9b1f  ................
	defb 010h,080h,010h,080h,010h,084h,010h,080h,010h,080h,010h,084h,010h,080h,010h,080h	; 9b2f  ................
	defb 010h,084h,010h,080h,010h,080h,010h,084h,010h,080h,010h,082h,010h,082h,010h,081h	; 9b3f  ................
	defb 011h,082h,010h,081h,011h,080h,010h,081h,011h,082h,010h,081h,011h,080h,010h,081h	; 9b4f  ................
	defb 011h,082h,010h,081h,010h,080h,010h,081h,010h,080h,010h,081h,011h,0f8h,010h,0ffh	; 9b5f  ................
	defb 010h,0bfh,010h,08fh,010h,08fh,010h,09fh,010h,083h,010h,08fh,010h,087h,010h,09fh	; 9b6f  ................
	defb 010h,087h,012h,08eh,012h,086h,012h,08eh,010h,084h,010h,08ch,010h,098h,010h,088h	; 9b7f  ................
	defb 030h,0b8h,030h,098h,030h,0f8h,030h,0f8h,030h,0f0h,030h,0f0h,070h,0f0h,070h,0f0h	; 9b8f  0.0.0.0.0.0.p.p.
	defb 070h,0f0h,070h,0f0h,070h,0f0h,070h,0e0h,072h,0e0h,070h,0e0h,0f0h,0e0h,0f2h,0e0h	; 9b9f  p.p.p.p.r.p.....
	defb 0f0h,0e0h,0f0h,0c0h,0f0h,0c0h,0f0h,0c1h,0f2h,0c1h,0f0h,0c1h,0f0h,0c1h,0f0h,0c1h	; 9baf  ................
	defb 0f0h,0c1h,0f0h,081h,0f0h,081h,0f0h,081h,0f0h,080h,0f2h,080h,0f0h,080h,0f0h,080h	; 9bbf  ................
	defb 0f0h,09fh,011h,098h,0f0h,090h,011h,098h,070h,09ch,031h,098h,070h,090h,0f1h,099h	; 9bcf  ........p.1.p...
	defb 030h,090h,071h,09ch,010h,098h,0f1h,090h,030h,098h,071h,09ch,0f1h,091h,030h,098h	; 9bdf  0.q.....0.q...0.
	defb 070h,090h,0f1h,09fh,070h,080h,0f1h,080h,030h,080h,070h,080h,030h,080h,0f0h,081h	; 9bef  p...p...0.p.0...
	defb 030h,080h,031h,080h,0f0h,080h,070h,0e0h,0f0h,0e1h,034h,080h,010h,080h,010h,0e0h	; 9bff  0.1...p...4.....
	defb 010h,0e0h,0f4h,080h,0f0h,080h,0f0h,0e0h,0f0h,0e0h,0f0h,080h,0f4h,080h,0ffh,0e0h	; 9c0f  ................
	defb 0f0h,0e0h,0f0h,080h,0f4h,080h,0f0h,0e0h,0f0h,0e0h,0f4h,080h,0f0h,080h,0f0h,0e0h	; 9c1f  ................
	defb 0f0h,0e0h,0f0h,080h,0f4h,080h,0f0h,081h,0f0h,080h,0f0h,080h,0f0h,081h,0f0h,081h	; 9c2f  ................
	defb 0f0h,081h,0f0h,080h,0f0h,080h,0f0h,080h,0f0h,080h,0f0h,080h,0f0h,087h,0f0h,087h	; 9c3f  ................
	defb 0f0h,087h,0f0h,087h,0f0h,0c3h,0f0h,0c3h,0f0h,0c3h,0f4h,0c3h,0f0h,0e1h,0f0h,0e1h	; 9c4f  ................
	defb 0f0h,0e1h,0f0h,0e1h,0f4h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,074h,0f8h,070h,0f8h	; 9c5f  ............t.p.
	defb 070h,0f8h,070h,0f8h,030h,0fch,030h,0fch,034h,0fch,030h,0fch,010h,0f8h,010h,0f8h	; 9c6f  p.p.0.0.4.0.....
	defb 010h,0f0h,010h,0f0h,010h,0e0h,010h,0e0h,010h,0c0h,010h,0c0h,090h,080h,010h,080h	; 9c7f  ................
	defb 011h,0c4h,010h,0e0h,011h,0c1h,010h,084h,070h,0c0h,030h,080h,010h,0e0h,010h,082h	; 9c8f  ........p.0.....
	defb 010h,0c0h,090h,080h,010h,0c4h,010h,080h,030h,0c0h,070h,0c2h,070h,084h,030h,0c0h	; 9c9f  ........0.p.p.0.
	defb 010h,0e0h,010h,0e2h,030h,0c0h,070h,080h,030h,084h,010h,0c0h,030h,080h,010h,082h	; 9caf  ....0.p.0...0...
	defb 030h,0c0h,010h,084h,070h,0c0h,010h,0e0h,010h,0c2h,010h,080h,073h,088h,033h,080h	; 9cbf  0...p.......s.3.
	defb 013h,0c0h,033h,0e2h,073h,080h,030h,088h,010h,0c1h,010h,080h,033h,0c0h,073h,0e2h	; 9ccf  ..3.s.0.....3.s.
	defb 033h,0c0h,013h,080h,073h,0c2h,030h,080h,010h,082h,090h,0c0h,010h,084h,070h,0c0h	; 9cdf  3...s.0.......p.
	defb 033h,0e0h,013h,0c2h,033h,080h,013h,0c2h,013h,080h,030h,080h,010h,0e4h,010h,080h	; 9cef  3...3.....0.....
	defb 010h,0c1h,013h,080h,033h,0c0h,033h,081h,073h,0c0h,0f3h,0e0h,0f0h,0f1h,0f0h,0f0h	; 9cff  ....3.3.s.......
	defb 030h,0e0h,0f3h,0c0h,070h,0e0h,010h,0f0h,0f3h,0c0h,0f0h,0e1h,0f0h,0c0h,073h,0e0h	; 9d0f  0...p.........s.
	defb 070h,0c0h,0f0h,0e0h,073h,0c0h,0f0h,081h,070h,0e0h,0f3h,0f8h,0f3h,0e1h,070h,0c0h	; 9d1f  p...s...p.....p.
	defb 030h,0f0h,073h,0c0h,030h,0e0h,0f0h,0c1h,0f3h,0e0h,030h,0f0h,070h,0e0h,033h,0e0h	; 9d2f  0.s.0.....0.p.3.
	defb 0f0h,0c1h,070h,0c0h,033h,0e0h,0f0h,080h,030h,0e0h,0f3h,080h,0f0h,0c3h,0f0h,0e1h	; 9d3f  ..p.3...0.......
	defb 073h,0f0h,010h,0e0h,0f0h,0f0h,073h,080h,010h,0c0h,0f0h,0e0h,033h,0c0h,070h,0f0h	; 9d4f  s.....s.....3.p.
	defb 0f0h,081h,0f3h,0c7h,0f0h,08fh,0f0h,081h,0f3h,0c1h,0f0h,0e3h,0f0h,0c7h,0f0h,0c7h	; 9d5f  ................
	defb 0f3h,0c3h,0f0h,081h,0f0h,081h,0f3h,080h,0f0h,080h,070h,080h,070h,080h,070h,080h	; 9d6f  ..........p.p.p.
	defb 030h,080h,030h,080h,030h,080h,030h,080h,070h,080h,070h,080h,0f0h,080h,0f0h,081h	; 9d7f  0.0.0.0.p.p.....
	defb 0f0h,081h,0f0h,083h,0f0h,0c7h,0f0h,0c7h,0f0h,0c3h,0fdh,0e1h,0f0h,0c1h,0f0h,0c0h	; 9d8f  ................
	defb 070h,0c0h,070h,080h,030h,080h,030h,080h,030h,080h,030h,080h,070h,080h,070h,080h	; 9d9f  p.p.0.0.0.0.p.p.
	defb 0f0h,080h,0f0h,081h,0f0h,081h,0f0h,083h,0f0h,087h,0f0h,007h,0f0h,003h,0f0h,001h	; 9daf  ................
	defb 0f0h,001h,0f0h,000h,070h,000h,070h,000h,030h,000h,038h,000h,030h,000h,030h,000h	; 9dbf  ....p.p.0.8.0.0.
	defb 070h,000h,070h,000h,0f0h,000h,0f0h,001h,0f0h,001h,0f0h,003h,0f0h,047h,0f0h,0c7h	; 9dcf  p.p..........G..
	defb 0f0h,0c3h,0f0h,0e1h,0f0h,0c1h,0f0h,0c0h,070h,0c0h,070h,080h,030h,080h,030h,080h	; 9ddf  ........p.p.0.0.
	defb 0f0h,0c3h,0f0h,0c7h,0f0h,0c0h,010h,080h,0f0h,0c3h,030h,080h,010h,080h,010h,080h	; 9def  ..........0.....
	defb 011h,080h,011h,0c0h,011h,080h,010h,080h,010h,080h,030h,080h,010h,080h,010h,080h	; 9dff  ..........0.....
	defb 010h,080h,010h,0c0h,030h,0a0h,073h,0b0h,0d3h,090h,0b3h,088h,013h,089h,013h,089h	; 9e0f  ....0.s.........
	defb 013h,089h,013h,089h,013h,089h,013h,089h,0f3h,0f9h,0f3h,0f9h,010h,080h,010h,080h	; 9e1f  ................
	defb 010h,080h,030h,080h,030h,080h,030h,080h,070h,080h,070h,080h,0f0h,080h,0f0h,081h	; 9e2f  ..0.0.0.p.p.....
	defb 0f0h,083h,0f0h,08fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh	; 9e3f  ................
	defb 0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh	; 9e4f  ................
	defb 0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,0f0h,09fh,010h,000h	; 9e5f  ................
	defb 010h,002h,010h,010h,014h,0ffh,014h,0ffh,014h,0ffh,010h,0ffh,010h,000h,0f0h,09fh	; 9e6f  ................
	defb 010h,000h,010h,002h,010h,010h,014h,0ffh,014h,0ffh,014h,0ffh,010h,0fbh,010h,0f1h	; 9e7f  ................
	defb 010h,0f1h,010h,0f1h,010h,0f1h,010h,0e3h,010h,0e3h,010h,0c7h,010h,0c7h,010h,087h	; 9e8f  ................
	defb 010h,09fh,012h,080h,012h,080h,012h,080h,070h,0f8h,0f0h,0e0h,0f0h,0e3h,0f0h,0e3h	; 9e9f  ........p.......
	defb 0f0h,0e3h,0f0h,0e3h,0f0h,0e3h,0f0h,0e3h,0f0h,0e1h,0f0h,0a1h,0f0h,090h,0f0h,090h	; 9eaf  ................
	defb 070h,088h,070h,084h,030h,084h,030h,082h,010h,081h,014h,081h,010h,081h,010h,081h	; 9ebf  p.p.0.0.........
	defb 011h,082h,010h,081h,011h,082h,010h,081h,010h,081h,010h,081h,010h,0c1h,010h,081h	; 9ecf  ................
	defb 010h,081h,011h,082h,010h,081h,011h,082h,010h,0c1h,010h,081h,011h,082h,010h,081h	; 9edf  ................
	defb 014h,082h,010h,082h,010h,081h,011h,082h,010h,081h,010h,081h,010h,082h,014h,082h	; 9eef  ................
	defb 010h,081h,010h,082h,010h,082h,011h,084h,010h,082h,010h,084h,010h,088h,010h,088h	; 9eff  ................
	defb 010h,084h,010h,082h,010h,082h,010h,081h,010h,081h,010h,081h,010h,081h,010h,081h	; 9f0f  ................
	defb 014h,081h,010h,081h,010h,081h,010h,081h,010h,080h,010h,0f1h,014h,0f1h,010h,0f1h	; 9f1f  ................
	defb 010h,0f1h,010h,0f1h,010h,0e1h,010h,0e1h,010h,0c1h,010h,0c1h,010h,081h,010h,081h	; 9f2f  ................
	defb 010h,081h,0b1h,081h,0f0h,0c3h,0feh,0f7h,0f0h,083h,0f0h,083h,0f0h,083h,011h,080h	; 9f3f  ................
	defb 011h,080h,0f0h,083h,0f0h,083h,011h,080h,011h,080h,0f0h,083h,0f0h,083h,011h,080h	; 9f4f  ................
	defb 011h,080h,0f0h,083h,0f0h,083h,011h,080h,011h,080h,0f0h,083h,0f0h,083h,011h,080h	; 9f5f  ................
	defb 011h,080h,0f0h,083h,0f0h,083h,011h,080h,011h,080h,0f0h,083h,0f0h,083h,011h,080h	; 9f6f  ................
	defb 011h,080h,0f0h,083h,0f0h,083h,011h,080h,011h,080h,0f0h,087h,0f0h,087h,010h,080h	; 9f7f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,0f0h,087h,0f0h,087h,0f0h,087h,010h,080h	; 9f8f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,0f0h,087h,0f0h,087h,0f0h,087h,0f0h,087h	; 9f9f  ................
	defb 0f0h,087h,0f0h,087h,0f0h,087h,0f0h,087h,0f0h,087h,0f0h,087h,0f0h,087h,010h,080h	; 9faf  ................
	defb 015h,080h,010h,080h,010h,080h,010h,080h,010h,090h,010h,090h,013h,088h,013h,088h	; 9fbf  ................
	defb 010h,084h,013h,084h,010h,082h,013h,082h,010h,081h,013h,081h,010h,081h,010h,081h	; 9fcf  ................
	defb 013h,081h,010h,081h,013h,081h,010h,081h,013h,081h,010h,081h,013h,082h,010h,082h	; 9fdf  ................
	defb 010h,082h,010h,082h,010h,082h,010h,082h,011h,081h,011h,081h,010h,082h,010h,082h	; 9fef  ................
	defb 010h,081h,010h,081h,010h,081h,010h,081h,010h,081h,010h,082h,010h,084h,010h,084h	; 9fff  ................
	defb 010h,082h,014h,082h,010h,082h,010h,081h,010h,081h,010h,081h,010h,081h,010h,081h	; a00f  ................
	defb 012h,082h,010h,081h,010h,082h,010h,082h,012h,081h,010h,081h,010h,082h,010h,081h	; a01f  ................
	defb 010h,081h,010h,081h,010h,081h,010h,082h,010h,082h,010h,084h,010h,084h,030h,088h	; a02f  ..............0.
	defb 072h,088h,030h,088h,010h,090h,010h,08ch,032h,083h,0f0h,080h,070h,080h,030h,080h	; a03f  r.0.....2...p.0.
	defb 010h,080h,010h,080h,031h,082h,071h,087h,0d1h,08dh,091h,088h,010h,080h,010h,080h	; a04f  ....1.q.........
	defb 031h,082h,071h,087h,0d1h,08dh,091h,088h,010h,080h,010h,080h,031h,082h,071h,087h	; a05f  1.q.........1.q.
	defb 0d1h,08dh,091h,088h,010h,080h,010h,080h,031h,082h,071h,087h,0d1h,08dh,091h,088h	; a06f  ........1.q.....
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,011h,084h,010h,080h,010h,091h	; a07f  ................
	defb 010h,081h,010h,081h,010h,0f9h,010h,0fdh,010h,0fdh,010h,09dh,010h,09dh,010h,09dh	; a08f  ................
	defb 010h,08fh,010h,08fh,010h,08fh,010h,08eh,010h,09eh,010h,08fh,010h,087h,011h,08eh	; a09f  ................
	defb 010h,087h,010h,08eh,014h,086h,010h,083h,010h,086h,010h,083h,010h,081h,014h,082h	; a0af  ................
	defb 010h,082h,010h,082h,010h,084h,014h,082h,010h,084h,010h,082h,010h,086h,014h,083h	; a0bf  ................
	defb 010h,086h,010h,087h,010h,08eh,010h,087h,014h,08eh,010h,086h,010h,083h,010h,083h	; a0cf  ................
	defb 014h,083h,010h,083h,010h,080h,014h,080h,010h,088h,010h,080h,010h,0feh,010h,0feh	; a0df  ................
	defb 010h,0feh,010h,0feh,010h,0feh,012h,084h,012h,084h,010h,0feh,010h,0feh,010h,0feh	; a0ef  ................
	defb 010h,0feh,012h,084h,012h,084h,010h,0feh,010h,0feh,012h,084h,010h,0ffh,010h,0ffh	; a0ff  ................
	defb 010h,0ffh,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a10f  ................
	defb 010h,0c0h,010h,0c0h,010h,0a0h,010h,0a0h,010h,090h,010h,090h,010h,088h,010h,088h	; a11f  ................
	defb 010h,084h,014h,084h,010h,082h,010h,082h,010h,081h,010h,081h,010h,081h,010h,081h	; a12f  ................
	defb 010h,0c1h,010h,0c1h,010h,0a0h,010h,0a0h,010h,090h,010h,090h,010h,088h,010h,088h	; a13f  ................
	defb 010h,084h,010h,084h,010h,082h,010h,082h,010h,081h,010h,081h,010h,081h,010h,081h	; a14f  ................
	defb 010h,0c1h,014h,0c1h,010h,0a0h,010h,0a0h,010h,090h,010h,090h,010h,088h,010h,088h	; a15f  ................
	defb 010h,084h,010h,084h,010h,082h,010h,082h,010h,082h,010h,081h,010h,081h,010h,081h	; a16f  ................
	defb 010h,081h,010h,081h,014h,081h,010h,082h,010h,082h,010h,082h,010h,084h,010h,084h	; a17f  ................
	defb 010h,088h,010h,088h,010h,090h,010h,090h,010h,0a0h,010h,0a0h,010h,0c0h,010h,0c0h	; a18f  ................
	defb 012h,0c0h,010h,0c0h,010h,0c0h,010h,080h,070h,080h,010h,080h,010h,080h,010h,080h	; a19f  ........p.......
	defb 010h,080h,012h,088h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,012h,081h	; a1af  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,030h,080h,010h,080h	; a1bf  ............0...
	defb 010h,080h,010h,080h,010h,080h,010h,080h,092h,080h,010h,080h,010h,080h,010h,080h	; a1cf  ................
	defb 010h,080h,010h,080h,010h,080h,052h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a1df  ......R.........
	defb 030h,080h,010h,080h,010h,080h,010h,080h,010h,080h,052h,080h,010h,080h,010h,080h	; a1ef  0.........R.....
	defb 010h,080h,010h,080h,010h,080h,010h,080h,092h,080h,010h,080h,010h,080h,010h,080h	; a1ff  ................
	defb 010h,080h,010h,080h,010h,080h,030h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a20f  ......0.........
	defb 010h,080h,010h,080h,012h,081h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a21f  ................
	defb 010h,080h,012h,084h,010h,080h,010h,080h,010h,080h,010h,080h,092h,080h,010h,080h	; a22f  ................
	defb 010h,080h,010h,080h,010h,080h,012h,081h,010h,080h,010h,080h,010h,080h,010h,080h	; a23f  ................
	defb 010h,080h,010h,080h,010h,080h,012h,090h,010h,080h,012h,088h,010h,080h,010h,080h	; a24f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a25f  ................
	defb 010h,080h,092h,080h,010h,080h,010h,080h,010h,080h,092h,080h,010h,080h,010h,080h	; a26f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,0e0h,010h,0e0h	; a27f  ................
	defb 013h,0e0h,010h,0e0h,013h,0e0h,010h,0e0h,010h,0e0h,013h,0e0h,010h,0e0h,013h,0e0h	; a28f  ................
	defb 010h,0e0h,013h,0e0h,010h,0e0h,010h,0e0h,010h,0e0h,010h,0e0h,010h,080h,010h,0a0h	; a29f  ................
	defb 010h,080h,01bh,0f8h,010h,0f8h,010h,0f8h,010h,0f8h,010h,0f8h,010h,0f8h,010h,080h	; a2af  ................
	defb 010h,080h,010h,080h,010h,080h,0f0h,083h,0f0h,083h,0f0h,083h,010h,080h,010h,0c0h	; a2bf  ................
	defb 011h,080h,010h,0c0h,011h,080h,010h,0c0h,011h,080h,010h,0c0h,011h,080h,010h,0c0h	; a2cf  ................
	defb 011h,080h,010h,0c0h,011h,080h,010h,0c0h,011h,080h,010h,0c0h,0f1h,080h,0f0h,0c0h	; a2df  ................
	defb 0f0h,0c0h,0f0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0f0h,0c0h,0f0h,0c0h,0f0h,0e0h	; a2ef  ................
	defb 0f0h,0e0h,0f0h,0f0h,0f0h,0f8h,0f0h,0f8h,0f0h,0f0h,0f0h,0e0h,070h,0c0h,070h,0c0h	; a2ff  ............p.p.
	defb 030h,0c0h,030h,0e0h,030h,0e0h,030h,0e0h,030h,0f0h,010h,0f0h,010h,0f8h,010h,0f8h	; a30f  0.0.0.0.0.......
	defb 010h,0f0h,010h,0f0h,010h,0e0h,010h,0e0h,010h,060h,010h,040h,010h,040h,010h,040h	; a31f  .........`.@.@.@
	defb 010h,000h,010h,000h,015h,000h,010h,000h,010h,000h,010h,000h,030h,040h,030h,040h	; a32f  ............0@0@
	defb 030h,040h,030h,040h,030h,0c0h,030h,0c0h,070h,0e0h,070h,0e0h,070h,0e0h,070h,0e0h	; a33f  0@0@0.0.p.p.p.p.
	defb 070h,0e0h,070h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h,0f8h,0f0h,0f1h,0f0h,0f1h	; a34f  p.p.............
	defb 0f0h,0f1h,0f0h,0e3h,0f0h,0e3h,0f0h,0e3h,0f0h,0e3h,0f0h,0c7h,0f0h,0cfh,0f0h,0cfh	; a35f  ................
	defb 0f0h,0cfh,0f0h,08fh,0f0h,09fh,0f0h,09fh,0f0h,08fh,0f0h,087h,0f1h,0c7h,0f0h,0c7h	; a36f  ................
	defb 0f0h,0c3h,0f1h,0e3h,0f0h,0e1h,0f1h,0f1h,0f0h,0f0h,0f1h,0f8h,0f0h,0f8h,0f0h,0f8h	; a37f  ................
	defb 070h,0f8h,071h,0fch,070h,0fch,030h,0fch,031h,0feh,030h,0feh,030h,0feh,010h,0feh	; a38f  p.q.p.0.1.0.0...
	defb 011h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh,010h,0ffh,030h,0ffh,030h,0ffh	; a39f  ............0.0.
	defb 030h,0ffh,030h,0ffh,030h,0feh,030h,0feh,030h,0feh,070h,0feh,070h,0fch,070h,0fch	; a3af  0.0.0.0.0.p.p.p.
	defb 070h,0fch,070h,0fch,070h,0f8h,070h,0f8h,0f3h,0f8h,0f0h,0f8h,070h,0f0h,073h,0f0h	; a3bf  p.p.p.p.....p.s.
	defb 070h,0f0h,073h,0f0h,030h,0e0h,033h,0e0h,030h,0e0h,033h,0e0h,030h,0c0h,013h,0c0h	; a3cf  p.s.0.3.0.3.0...
	defb 013h,0c0h,013h,0c0h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; a3df  ................
	defb 013h,080h,013h,091h,093h,090h,0b3h,0c8h,073h,0f8h,073h,0fch,073h,0fch,073h,0fch	; a3ef  ........s.s.s.s.
	defb 073h,0fch,073h,0fch,073h,0fch,073h,0fch,070h,0fch,070h,0fch,0f0h,0f8h,0f0h,0f8h	; a3ff  s.s.s.s.p.p.....
	defb 0f3h,0f8h,0f3h,0f1h,0f3h,0f1h,0f3h,0f1h,0f3h,0e0h,0f3h,0e0h,073h,0c0h,070h,0c0h	; a40f  ............s.p.
	defb 030h,080h,030h,080h,013h,089h,013h,089h,013h,089h,013h,089h,010h,080h,010h,080h	; a41f  0.0.............
	defb 010h,089h,013h,089h,013h,089h,013h,089h,010h,080h,010h,080h,010h,080h,010h,080h	; a42f  ................
	defb 090h,088h,090h,088h,094h,088h,090h,088h,010h,080h,010h,080h,010h,080h,014h,080h	; a43f  ................
	defb 013h,080h,010h,091h,014h,091h,010h,091h,013h,091h,010h,080h,014h,080h,010h,080h	; a44f  ................
	defb 013h,080h,010h,080h,014h,080h,013h,091h,010h,091h,010h,091h,010h,091h,014h,080h	; a45f  ................
	defb 010h,080h,013h,080h,010h,080h,014h,080h,090h,088h,093h,088h,090h,088h,094h,088h	; a46f  ................
	defb 090h,088h,013h,080h,010h,080h,014h,080h,010h,080h,090h,090h,090h,090h,091h,090h	; a47f  ................
	defb 092h,090h,093h,090h,014h,080h,013h,080h,012h,080h,011h,080h,011h,080h,012h,080h	; a48f  ................
	defb 093h,088h,094h,088h,094h,088h,093h,088h,092h,088h,011h,080h,010h,0c0h,010h,0c0h	; a49f  ................
	defb 030h,0e0h,030h,0f0h,030h,0f8h,031h,0f8h,070h,0fch,070h,0fch,071h,0fch,030h,0f8h	; a4af  0.0.0.1.p.p.q.0.
	defb 030h,0f8h,030h,0f0h,030h,0e0h,010h,0c0h,010h,080h,013h,080h,0f0h,080h,0f2h,081h	; a4bf  0.0.0...........
	defb 0f0h,081h,0f0h,081h,0f0h,080h,012h,080h,010h,080h,010h,080h,090h,083h,0d0h,087h	; a4cf  ................
	defb 0d1h,087h,0d0h,087h,090h,083h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a4df  ................
	defb 010h,080h,010h,08eh,010h,09fh,012h,09fh,010h,09fh,010h,08eh,010h,080h,010h,080h	; a4ef  ................
	defb 010h,080h,010h,080h,010h,080h,010h,0c0h,010h,0e0h,012h,0e0h,010h,0e0h,010h,0c0h	; a4ff  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,011h,084h	; a50f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a51f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,088h,010h,08ch,014h,08eh,090h,09ch	; a52f  ................
	defb 0d4h,08fh,070h,087h,0b0h,08fh,0f0h,08fh,0f0h,08eh,070h,09fh,050h,09eh,010h,094h	; a53f  ..p.......p.P...
	defb 013h,090h,013h,090h,013h,090h,033h,098h,0d3h,097h,013h,090h,013h,090h,013h,090h	; a54f  ......3.........
	defb 033h,098h,0d3h,097h,013h,090h,013h,090h,013h,090h,033h,098h,0d3h,097h,013h,090h	; a55f  3.........3.....
	defb 013h,090h,013h,090h,033h,098h,0d3h,097h,013h,090h,013h,090h,013h,090h,033h,098h	; a56f  ....3.........3.
	defb 0d3h,097h,013h,090h,013h,090h,013h,090h,033h,098h,0d3h,097h,013h,090h,013h,090h	; a57f  ........3.......
	defb 013h,090h,033h,098h,0d3h,097h,013h,090h,013h,090h,013h,090h,033h,098h,0d3h,097h	; a58f  ..3.........3...
	defb 013h,090h,013h,090h,013h,090h,033h,098h,0d3h,097h,013h,090h,013h,090h,013h,090h	; a59f  ......3.........
	defb 033h,08ch,0d3h,08bh,013h,084h,013h,084h,013h,082h,013h,083h,0f3h,081h,093h,080h	; a5af  3...............
	defb 073h,080h,053h,080h,033h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; a5bf  s.S.3...........
	defb 053h,080h,013h,080h,013h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a5cf  S...............
	defb 030h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a5df  0...............
	defb 010h,000h,030h,000h,010h,000h,010h,000h,016h,000h,010h,000h,010h,000h,030h,000h	; a5ef  ..0...........0.
	defb 010h,000h,010h,000h,010h,000h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a5ff  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,050h,080h,010h,080h	; a60f  ............P...
	defb 011h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,011h,080h	; a61f  ................
	defb 010h,080h,010h,080h,031h,080h,010h,080h,010h,080h,010h,080h,011h,080h,010h,080h	; a62f  ....1...........
	defb 010h,080h,010h,080h,011h,080h,010h,080h,010h,080h,011h,080h,010h,080h,010h,080h	; a63f  ................
	defb 011h,080h,010h,080h,010h,080h,010h,080h,011h,080h,010h,080h,010h,080h,010h,080h	; a64f  ................
	defb 011h,080h,010h,080h,010h,080h,010h,080h,050h,080h,010h,080h,010h,080h,010h,080h	; a65f  ........P.......
	defb 03dh,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h	; a66f  =.0.0.0.0.0.0.0.
	defb 030h,0c0h,070h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h	; a67f  0.p.0.0.0.0.0.0.
	defb 030h,0c0h,030h,0c0h,0b0h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h	; a68f  0.0...0.0.0.0.0.
	defb 030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,030h,0c0h,0b0h,0c0h,010h,080h,010h,081h	; a69f  0.0.0.0.0.......
	defb 010h,080h,010h,080h,030h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a6af  ....0...........
	defb 010h,081h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,013h,080h,053h,080h	; a6bf  ..............S.
	defb 013h,080h,010h,080h,013h,080h,010h,080h,013h,080h,010h,080h,013h,080h,010h,080h	; a6cf  ................
	defb 093h,080h,010h,080h,013h,080h,010h,080h,013h,080h,010h,080h,013h,080h,010h,0c0h	; a6df  ................
	defb 013h,0d8h,010h,0b5h,013h,083h,010h,081h,013h,087h,010h,086h,013h,084h,010h,084h	; a6ef  ................
	defb 010h,088h,010h,088h,010h,090h,010h,090h,010h,098h,010h,090h,010h,088h,010h,088h	; a6ff  ................
	defb 013h,08ch,010h,082h,014h,081h,014h,081h,014h,081h,014h,081h,014h,081h,014h,081h	; a70f  ................
	defb 010h,082h,010h,082h,010h,084h,010h,084h,010h,082h,010h,081h,090h,083h,014h,087h	; a71f  ................
	defb 010h,080h,010h,080h,014h,086h,014h,082h,010h,0deh,010h,0c4h,010h,0fch,010h,088h	; a72f  ................
	defb 010h,090h,010h,098h,010h,088h,014h,088h,010h,084h,010h,084h,010h,088h,010h,088h	; a73f  ................
	defb 014h,088h,010h,090h,010h,090h,030h,0a0h,030h,0a0h,054h,0a0h,050h,0a0h,090h,0c0h	; a74f  ......0.0.T.P...
	defb 090h,0c0h,090h,080h,094h,080h,090h,080h,050h,080h,050h,080h,030h,080h,030h,080h	; a75f  ........P.P.0.0.
	defb 030h,080h,010h,080h,010h,080h,054h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a76f  0.....T.........
	defb 010h,080h,010h,080h,010h,080h,032h,080h,010h,080h,010h,080h,010h,080h,032h,080h	; a77f  ......2.......2.
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a78f  ................
	defb 010h,080h,010h,080h,054h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; a79f  ....T...........
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,014h,080h,014h,080h,014h,080h	; a7af  ................
	defb 014h,082h,014h,080h,014h,080h,014h,080h,054h,080h,010h,080h,010h,080h,010h,080h	; a7bf  ........T.......
	defb 010h,080h,013h,080h,033h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; a7cf  ....3...........
	defb 013h,080h,013h,080h,053h,080h,014h,080h,013h,080h,014h,080h,010h,080h,010h,080h	; a7df  ....S...........
	defb 012h,080h,010h,080h,012h,080h,010h,080h,012h,080h,010h,080h,012h,080h,010h,081h	; a7ef  ................
	defb 012h,080h,010h,080h,012h,080h,010h,080h,012h,080h,010h,080h,012h,080h,030h,080h	; a7ff  ..............0.
	defb 012h,080h,010h,080h,012h,080h,010h,080h,012h,0a0h,010h,088h,012h,082h,090h,080h	; a80f  ................
	defb 092h,080h,090h,080h,092h,080h,090h,080h,092h,080h,090h,080h,010h,080h,010h,080h	; a81f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,084h,010h,088h,010h,090h,010h,090h	; a82f  ................
	defb 011h,088h,010h,084h,011h,082h,010h,081h,011h,081h,010h,081h,011h,082h,010h,086h	; a83f  ................
	defb 011h,08eh,090h,09fh,091h,0bfh,090h,0bfh,091h,0bfh,090h,0bfh,011h,09fh,010h,09fh	; a84f  ................
	defb 010h,08eh,010h,080h,010h,080h,010h,080h,010h,080h,0b0h,0aah,010h,080h,050h,0d5h	; a85f  ..............P.
	defb 010h,080h,0b0h,0aah,010h,080h,050h,0d5h,010h,080h,010h,080h,010h,080h,010h,080h	; a86f  ......P.........
	defb 0b0h,0aah,0b1h,0aah,0b1h,0aah,0b1h,0aah,0b1h,0aah,0b1h,0aah,0b1h,0aah,0b1h,0aah	; a87f  ................
	defb 0b1h,0aah,0b1h,0aah,0b1h,0aah,0b0h,0aah,0b0h,0aah,0b0h,0aah,0b0h,0aah,0b0h,0aah	; a88f  ................
	defb 0b0h,0aah,0b0h,0aah,0b0h,0aah,0b0h,0aah,0b0h,0aah,0b0h,0aah,010h,080h,010h,080h	; a89f  ................
	defb 010h,080h,011h,080h,012h,080h,013h,080h,014h,080h,011h,080h,012h,080h,013h,080h	; a8af  ................
	defb 014h,080h,011h,080h,012h,080h,013h,080h,014h,080h,010h,080h,010h,080h,010h,0feh	; a8bf  ................
	defb 010h,081h,090h,080h,010h,081h,010h,0feh,010h,080h,0f0h,083h,010h,084h,010h,088h	; a8cf  ................
	defb 010h,084h,0f0h,083h,010h,080h,010h,080h,010h,086h,010h,086h,030h,080h,070h,0c0h	; a8df  ............0.p.
	defb 0f0h,0e0h,070h,0c0h,030h,0e0h,030h,0f0h,070h,0e0h,070h,0c0h,0f0h,0e0h,0f0h,0f0h	; a8ef  ..p.0.0.p.p.....
	defb 0f0h,0e1h,0f0h,0c1h,0f0h,0e3h,0f0h,0f3h,0f0h,0f9h,0f0h,0fdh,0f0h,084h,0f0h,082h	; a8ff  ................
	defb 070h,080h,070h,082h,030h,080h,030h,084h,010h,080h,010h,088h,010h,080h,010h,080h	; a90f  p.p.0.0.........
	defb 010h,0a8h,090h,0bah,090h,083h,010h,080h,050h,081h,0d0h,081h,010h,080h,010h,0a0h	; a91f  ........P.......
	defb 010h,0e0h,010h,08ah,010h,08eh,0b0h,080h,0f0h,0a8h,010h,0b8h,010h,080h,010h,08ah	; a92f  ................
	defb 010h,08eh,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,086h	; a93f  ................
	defb 010h,086h,010h,086h,010h,086h,010h,086h,010h,086h,010h,086h,010h,086h,010h,086h	; a94f  ................
	defb 010h,086h,010h,086h,050h,0a6h,090h,096h,010h,08fh,010h,086h,010h,080h,010h,080h	; a95f  ....P...........
	defb 010h,080h,010h,080h,014h,080h,014h,080h,014h,080h,014h,082h,014h,080h,094h,08ah	; a96f  ................
	defb 014h,080h,014h,082h,014h,080h,014h,080h,014h,080h,014h,080h,010h,080h,010h,080h	; a97f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,0f0h,0f9h,010h,080h,010h,080h,010h,080h	; a98f  ................
	defb 090h,0ffh,010h,080h,010h,080h,010h,080h,010h,080h,0f0h,0f9h,010h,080h,010h,080h	; a99f  ................
	defb 010h,080h,090h,0ffh,010h,080h,010h,080h,010h,080h,030h,0ffh,010h,080h,010h,080h	; a9af  ..........0.....
	defb 010h,080h,0f0h,0f3h,010h,080h,010h,080h,010h,080h,0f0h,0f9h,010h,080h,010h,080h	; a9bf  ................
	defb 030h,080h,050h,080h,090h,080h,010h,081h,010h,082h,010h,084h,010h,088h,010h,090h	; a9cf  0.P.............
	defb 010h,090h,010h,088h,010h,088h,010h,084h,010h,084h,010h,082h,010h,082h,010h,081h	; a9df  ................
	defb 010h,081h,090h,0a0h,090h,0a0h,050h,090h,050h,090h,010h,088h,010h,088h,010h,084h	; a9ef  ......P.P.......
	defb 010h,084h,010h,082h,010h,082h,010h,081h,010h,081h,090h,080h,090h,080h,050h,080h	; a9ff  ..............P.
	defb 050h,080h,090h,080h,090h,080h,010h,081h,010h,081h,010h,082h,010h,082h,010h,084h	; aa0f  P...............
	defb 010h,084h,010h,088h,010h,088h,010h,090h,010h,090h,010h,0a0h,010h,0a0h,010h,080h	; aa1f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,090h,0a0h,0d0h,0bfh,010h,0a0h,010h,080h	; aa2f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,090h,0a1h,050h,0b0h	; aa3f  ..............P.
	defb 050h,0a8h,050h,0a4h,090h,0a3h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; aa4f  P.P.............
	defb 010h,080h,090h,090h,050h,0a0h,050h,0a0h,050h,0a6h,090h,099h,010h,080h,010h,080h	; aa5f  ....P.P.P.......
	defb 010h,080h,010h,080h,010h,080h,010h,090h,010h,090h,010h,090h,010h,090h,010h,090h	; aa6f  ................
	defb 0d0h,093h,050h,092h,050h,09eh,050h,080h,050h,080h,0d0h,083h,010h,082h,0d0h,083h	; aa7f  ..P.P.P.P.......
	defb 050h,080h,050h,080h,050h,080h,0d0h,08fh,010h,080h,010h,080h,010h,0ffh,010h,081h	; aa8f  P.P.P...........
	defb 010h,081h,010h,081h,010h,08fh,010h,088h,010h,088h,010h,08fh,010h,081h,010h,081h	; aa9f  ................
	defb 010h,081h,010h,081h,010h,080h,0f0h,0b3h,010h,080h,010h,080h,010h,080h,010h,080h	; aaaf  ................
	defb 010h,081h,010h,080h,010h,0a1h,010h,080h,010h,084h,010h,080h,010h,080h,010h,080h	; aabf  ................
	defb 010h,080h,014h,080h,014h,080h,014h,080h,014h,080h,014h,091h,014h,091h,014h,091h	; aacf  ................
	defb 014h,091h,014h,091h,014h,091h,014h,091h,014h,091h,014h,091h,014h,091h,014h,091h	; aadf  ................
	defb 014h,091h,014h,091h,014h,091h,014h,091h,014h,091h,014h,091h,034h,092h,034h,092h	; aaef  ............4.4.
	defb 034h,092h,034h,092h,034h,092h,034h,092h,054h,092h,054h,092h,094h,0a4h,094h,0a4h	; aaff  4.4.4.4.T.T.....
	defb 094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,014h,080h,094h,0a4h,094h,0a4h	; ab0f  ................
	defb 094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h	; ab1f  ................
	defb 094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,094h,0a4h,090h,0a4h	; ab2f  ................
	defb 050h,0a4h,010h,0a2h,010h,091h,0d0h,090h,010h,088h,010h,086h,0d0h,081h,010h,080h	; ab3f  P...............
	defb 010h,080h,010h,080h,010h,086h,010h,08fh,090h,099h,0d0h,0bfh,0d0h,0bfh,010h,080h	; ab4f  ................
	defb 010h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; ab5f  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,084h,013h,080h,013h,084h,013h,080h	; ab6f  ................
	defb 013h,084h,013h,080h,013h,084h,013h,080h,013h,080h,013h,080h,013h,080h,014h,080h	; ab7f  ................
	defb 013h,080h,054h,080h,093h,080h,014h,081h,093h,080h,054h,080h,093h,080h,014h,081h	; ab8f  ..T.......T.....
	defb 093h,080h,054h,080h,093h,080h,014h,081h,093h,080h,054h,080h,010h,080h,010h,080h	; ab9f  ..T.......T.....
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,0e1h,010h,09ah,010h,08eh,010h,091h	; abaf  ................
	defb 090h,0a0h,090h,0a0h,010h,091h,010h,08eh,010h,080h,010h,080h,010h,080h,010h,080h	; abbf  ................
	defb 010h,080h,010h,080h,010h,090h,010h,080h,010h,090h,010h,080h,012h,088h,012h,080h	; abcf  ................
	defb 092h,084h,012h,080h,012h,080h,052h,080h,012h,082h,012h,080h,010h,082h,010h,084h	; abdf  ......R.........
	defb 010h,084h,010h,082h,010h,082h,010h,082h,010h,084h,010h,088h,010h,088h,010h,088h	; abef  ................
	defb 010h,084h,010h,082h,010h,081h,010h,081h,010h,081h,010h,082h,010h,084h,010h,088h	; abff  ................
	defb 010h,090h,010h,090h,010h,090h,010h,090h,010h,088h,010h,084h,010h,082h,010h,081h	; ac0f  ................
	defb 090h,080h,050h,080h,050h,080h,050h,080h,050h,080h,010h,080h,010h,080h,012h,080h	; ac1f  ..P.P.P.P.......
	defb 014h,080h,012h,080h,014h,080h,012h,084h,014h,080h,012h,080h,014h,080h,012h,080h	; ac2f  ................
	defb 014h,080h,012h,080h,014h,080h,012h,080h,014h,080h,012h,080h,010h,080h,010h,080h	; ac3f  ................
	defb 010h,091h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,088h	; ac4f  ................
	defb 010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,08ah	; ac5f  ................
	defb 010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,08ah,010h,089h	; ac6f  ................
	defb 010h,089h,010h,086h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; ac7f  ................
	defb 014h,084h,013h,082h,014h,080h,013h,080h,014h,080h,013h,080h,013h,080h,054h,080h	; ac8f  ..............T.
	defb 054h,080h,093h,080h,014h,080h,013h,080h,014h,084h,013h,080h,011h,080h,012h,080h	; ac9f  T...............
	defb 011h,080h,012h,0a0h,011h,080h,012h,080h,011h,080h,012h,089h,011h,080h,052h,080h	; acaf  ..............R.
	defb 011h,080h,012h,081h,011h,081h,012h,081h,011h,080h,012h,080h,014h,090h,013h,090h	; acbf  ................
	defb 014h,088h,013h,084h,014h,082h,013h,081h,014h,080h,013h,080h,014h,082h,013h,080h	; accf  ................
	defb 014h,082h,013h,081h,014h,080h,013h,080h,014h,080h,013h,080h,011h,084h,012h,084h	; acdf  ................
	defb 011h,080h,012h,084h,011h,088h,012h,080h,011h,080h,092h,080h,091h,080h,092h,080h	; acef  ................
	defb 011h,080h,092h,080h,091h,080h,092h,080h,011h,080h,012h,080h,012h,080h,014h,080h	; acff  ................
	defb 012h,090h,014h,088h,012h,084h,094h,080h,012h,081h,094h,080h,092h,080h,014h,080h	; ad0f  ................
	defb 012h,081h,014h,081h,012h,080h,014h,080h,012h,080h,014h,080h,011h,090h,013h,090h	; ad1f  ................
	defb 011h,090h,013h,090h,011h,084h,013h,081h,051h,080h,013h,080h,011h,080h,013h,082h	; ad2f  ........Q.......
	defb 011h,082h,013h,082h,011h,082h,013h,080h,011h,082h,013h,082h,011h,080h,014h,090h	; ad3f  ................
	defb 011h,090h,014h,080h,011h,084h,0d4h,080h,031h,080h,034h,080h,011h,080h,014h,080h	; ad4f  ........1.4.....
	defb 031h,080h,014h,080h,091h,080h,014h,080h,011h,081h,014h,080h,010h,080h,090h,09fh	; ad5f  1...............
	defb 050h,0a0h,050h,0a2h,050h,0a2h,090h,09eh,010h,080h,090h,09fh,050h,0a0h,050h,0a0h	; ad6f  P.P.P.......P.P.
	defb 050h,0a0h,090h,09fh,010h,080h,0d0h,0bfh,010h,0a0h,010h,0a0h,010h,0a0h,010h,0a0h	; ad7f  P...............
	defb 010h,080h,0d0h,08fh,010h,090h,010h,0a0h,010h,090h,0d0h,08fh,010h,080h,0d0h,0bfh	; ad8f  ................
	defb 050h,0a4h,050h,0a4h,050h,0a4h,050h,0a0h,010h,080h,0d0h,0bfh,010h,0a0h,010h,0a0h	; ad9f  P.P.P.P.........
	defb 010h,0a0h,010h,0a0h,010h,080h,0d0h,0bfh,010h,0a0h,010h,0a0h,010h,0a0h,010h,0a0h	; adaf  ................
	defb 010h,080h,050h,0a0h,050h,0a0h,0d0h,0bfh,050h,0a0h,050h,0a0h,010h,080h,0d0h,09fh	; adbf  ..P.P...P.P.....
	defb 010h,0a0h,010h,0a0h,010h,0a0h,0d0h,09fh,010h,080h,090h,091h,050h,0a2h,050h,0a4h	; adcf  ............P.P.
	defb 050h,0a4h,090h,099h,010h,080h,010h,080h,010h,080h,010h,080h,012h,080h,013h,080h	; addf  P...............
	defb 012h,080h,013h,080h,012h,080h,013h,080h,012h,080h,013h,084h,012h,080h,013h,084h	; adef  ................
	defb 012h,084h,093h,084h,012h,080h,093h,080h,092h,080h,093h,080h,013h,080h,014h,080h	; adff  ................
	defb 093h,090h,014h,080h,013h,080h,014h,080h,013h,080h,014h,080h,013h,080h,014h,080h	; ae0f  ................
	defb 013h,080h,014h,080h,013h,080h,014h,080h,013h,080h,014h,080h,010h,080h,010h,080h	; ae1f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,030h,080h,030h,080h,050h,080h,050h,080h	; ae2f  ........0.0.P.P.
	defb 090h,080h,090h,080h,010h,081h,010h,081h,010h,082h,010h,082h,010h,084h,010h,084h	; ae3f  ................
	defb 010h,088h,090h,088h,090h,090h,010h,091h,010h,081h,010h,082h,010h,082h,010h,084h	; ae4f  ................
	defb 010h,084h,010h,088h,010h,088h,010h,090h,010h,090h,010h,0a0h,010h,0a0h,010h,0c0h	; ae5f  ................
	defb 010h,0c0h,010h,080h,010h,080h,010h,0e0h,010h,0e0h,010h,080h,010h,0f8h,011h,0a0h	; ae6f  ................
	defb 010h,0beh,011h,088h,090h,08fh,011h,080h,090h,08fh,011h,080h,090h,08fh,011h,080h	; ae7f  ................
	defb 090h,08fh,011h,080h,090h,08fh,011h,088h,010h,09fh,011h,090h,010h,09eh,011h,0a0h	; ae8f  ................
	defb 010h,0bch,011h,0c0h,010h,0f8h,011h,080h,010h,0f0h,011h,080h,010h,0e0h,010h,0c0h	; ae9f  ................
	defb 010h,080h,010h,080h,094h,080h,094h,080h,094h,080h,094h,080h,094h,080h,094h,080h	; aeaf  ................
	defb 094h,080h,094h,080h,094h,080h,094h,080h,094h,080h,094h,080h,094h,080h,094h,080h	; aebf  ................
	defb 094h,080h,014h,081h,014h,086h,014h,088h,014h,0c0h,014h,0f8h,014h,086h,014h,081h	; aecf  ................
	defb 094h,098h,094h,094h,010h,094h,090h,093h,090h,090h,090h,090h,090h,090h,070h,090h	; aedf  ..............p.
	defb 010h,092h,010h,082h,010h,082h,010h,09eh,010h,090h,010h,091h,010h,091h,010h,091h	; aeef  ................
	defb 010h,0a1h,010h,0c1h,010h,087h,010h,084h,010h,087h,010h,081h,010h,087h,010h,080h	; aeff  ................
	defb 010h,080h,010h,0fch,010h,0feh,010h,0ffh,010h,081h,010h,081h,010h,081h,010h,081h	; af0f  ................
	defb 010h,081h,010h,081h,010h,081h,010h,080h,010h,081h,010h,081h,010h,080h,010h,081h	; af1f  ................
	defb 010h,081h,010h,081h,010h,081h,010h,080h,010h,080h,010h,081h,010h,081h,010h,081h	; af2f  ................
	defb 010h,081h,010h,081h,010h,081h,010h,082h,010h,084h,010h,088h,010h,090h,010h,0a0h	; af3f  ................
	defb 010h,080h,010h,080h,010h,0f8h,010h,088h,010h,088h,010h,088h,010h,089h,010h,081h	; af4f  ................
	defb 010h,08fh,010h,089h,010h,089h,010h,088h,010h,088h,010h,0f8h,010h,080h,0f0h,09fh	; af5f  ................
	defb 010h,080h,010h,090h,010h,082h,010h,080h,010h,080h,010h,091h,010h,091h,010h,091h	; af6f  ................
	defb 010h,091h,010h,091h,010h,091h,090h,090h,090h,090h,090h,090h,090h,090h,090h,0a0h	; af7f  ................
	defb 070h,0c0h,010h,080h,010h,080h,011h,084h,010h,080h,010h,080h,010h,0a0h,010h,080h	; af8f  p...............
	defb 011h,080h,010h,0a0h,010h,080h,011h,080h,010h,0a0h,010h,080h,011h,080h,010h,080h	; af9f  ................
	defb 010h,0e0h,010h,084h,010h,084h,010h,084h,010h,084h,010h,084h,010h,084h,010h,084h	; afaf  ................
	defb 010h,084h,010h,084h,090h,087h,010h,080h,014h,0f8h,014h,084h,010h,080h,010h,080h	; afbf  ................
	defb 010h,080h,010h,080h,010h,0b0h,010h,0c0h,010h,0f0h,013h,0c0h,013h,0b0h,013h,080h	; afcf  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,090h,09fh,050h,082h	; afdf  ..............P.
	defb 050h,082h,050h,082h,090h,081h,010h,080h,090h,08fh,050h,090h,050h,090h,050h,090h	; afef  P.P.......P.P.P.
	defb 090h,088h,010h,080h,090h,089h,050h,092h,050h,092h,050h,092h,090h,08ch,010h,080h	; afff  ......P.P.P.....
	defb 090h,098h,050h,094h,050h,092h,050h,092h,090h,091h,010h,080h,090h,098h,050h,094h	; b00f  ..P.P.P.......P.
	defb 050h,092h,050h,092h,090h,091h,010h,080h,090h,089h,050h,092h,050h,092h,050h,092h	; b01f  P.P.......P.P.P.
	defb 090h,08fh,010h,080h,0d0h,08bh,050h,092h,050h,092h,050h,092h,050h,08ch,010h,080h	; b02f  ......P.P.P.P...
	defb 090h,090h,0d0h,09fh,010h,090h,010h,080h,010h,080h,010h,080h,010h,080h,010h,090h	; b03f  ................
	defb 010h,080h,010h,080h,010h,0f8h,011h,080h,010h,088h,011h,080h,010h,088h,011h,080h	; b04f  ................
	defb 010h,088h,011h,080h,010h,088h,011h,080h,010h,084h,011h,080h,010h,084h,011h,080h	; b05f  ................
	defb 010h,084h,011h,080h,010h,084h,011h,080h,010h,082h,011h,080h,010h,082h,011h,080h	; b06f  ................
	defb 010h,082h,011h,080h,010h,082h,011h,080h,010h,081h,011h,080h,010h,081h,011h,080h	; b07f  ................
	defb 010h,081h,011h,080h,010h,0bfh,011h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b08f  ................
	defb 010h,080h,010h,080h,011h,090h,010h,080h,010h,080h,010h,080h,010h,080h,011h,090h	; b09f  ................
	defb 010h,080h,010h,080h,010h,080h,011h,090h,010h,080h,010h,080h,010h,080h,010h,080h	; b0af  ................
	defb 011h,090h,010h,080h,010h,080h,010h,080h,011h,090h,010h,080h,010h,080h,010h,080h	; b0bf  ................
	defb 010h,0e0h,010h,090h,010h,090h,010h,090h,010h,08ch,010h,082h,010h,082h,010h,082h	; b0cf  ................
	defb 010h,08ch,010h,090h,010h,090h,010h,090h,010h,08ch,010h,082h,010h,082h,010h,082h	; b0df  ................
	defb 010h,084h,010h,088h,010h,088h,010h,088h,010h,084h,010h,082h,010h,081h,090h,080h	; b0ef  ................
	defb 010h,084h,010h,082h,010h,081h,090h,080h,010h,080h,010h,084h,010h,082h,010h,081h	; b0ff  ................
	defb 090h,080h,010h,080h,010h,084h,010h,082h,010h,081h,090h,080h,010h,080h,010h,088h	; b10f  ................
	defb 010h,084h,010h,082h,010h,081h,010h,090h,010h,088h,010h,084h,010h,082h,010h,0a0h	; b11f  ................
	defb 010h,090h,010h,088h,010h,084h,010h,082h,09eh,081h,012h,080h,010h,081h,010h,081h	; b12f  ................
	defb 010h,082h,010h,082h,010h,084h,010h,084h,010h,088h,010h,090h,010h,080h,010h,0a0h	; b13f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,0c0h,010h,0c0h,010h,0a0h	; b14f  ................
	defb 010h,0a0h,010h,090h,010h,090h,010h,088h,010h,088h,010h,084h,010h,084h,010h,082h	; b15f  ................
	defb 010h,080h,010h,081h,010h,081h,010h,081h,010h,081h,010h,081h,010h,081h,090h,080h	; b16f  ................
	defb 050h,080h,030h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b17f  P.0.............
	defb 010h,080h,010h,090h,010h,088h,010h,084h,010h,082h,010h,081h,010h,081h,010h,0ffh	; b18f  ................
	defb 012h,080h,012h,080h,012h,080h,012h,080h,012h,080h,012h,080h,010h,080h,010h,080h	; b19f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,012h,0a0h,010h,080h,010h,080h	; b1af  ................
	defb 010h,080h,012h,082h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,090h	; b1bf  ................
	defb 010h,0a0h,010h,0feh,010h,0a0h,010h,090h,010h,080h,010h,080h,010h,080h,010h,090h	; b1cf  ................
	defb 010h,0a0h,010h,0feh,010h,0a0h,010h,090h,010h,080h,010h,080h,010h,080h,010h,080h	; b1df  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,090h,010h,080h,014h,082h	; b1ef  ................
	defb 014h,082h,014h,082h,014h,082h,014h,082h,014h,082h,014h,082h,010h,082h,010h,082h	; b1ff  ................
	defb 010h,082h,010h,082h,010h,080h,010h,080h,010h,080h,010h,090h,010h,080h,010h,084h	; b20f  ................
	defb 010h,084h,010h,084h,010h,084h,010h,084h,010h,084h,010h,084h,010h,084h,010h,084h	; b21f  ................
	defb 010h,084h,014h,084h,014h,084h,014h,084h,014h,084h,094h,0a4h,014h,095h,014h,08eh	; b22f  ................
	defb 014h,084h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b23f  ................
	defb 010h,080h,010h,080h,012h,0cch,010h,080h,010h,080h,012h,0e4h,010h,080h,010h,080h	; b24f  ................
	defb 012h,0cch,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b25f  ................
	defb 014h,0c0h,014h,0e0h,014h,0f0h,014h,0f0h,014h,0f8h,014h,0f8h,014h,0f8h,014h,0f8h	; b26f  ................
	defb 014h,0f0h,014h,0f0h,014h,0e0h,014h,0c0h,010h,080h,010h,080h,010h,080h,010h,080h	; b27f  ................
	defb 010h,080h,010h,0a0h,010h,080h,012h,090h,012h,090h,012h,090h,0f0h,09fh,012h,090h	; b28f  ................
	defb 012h,090h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b29f  ................
	defb 010h,080h,010h,080h,010h,080h,090h,083h,010h,0c0h,090h,083h,010h,090h,010h,08ch	; b2af  ................
	defb 090h,083h,010h,080h,010h,081h,010h,0c1h,010h,0b1h,090h,083h,010h,0e1h,010h,087h	; b2bf  ................
	defb 010h,080h,090h,0ffh,010h,0c0h,010h,0c0h,010h,0a0h,010h,098h,010h,086h,010h,080h	; b2cf  ................
	defb 010h,08ch,010h,083h,090h,082h,090h,084h,090h,0e4h,090h,098h,090h,087h,010h,080h	; b2df  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,0f0h,081h,010h,080h	; b2ef  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b2ff  ................
	defb 010h,080h,010h,0e0h,010h,0f8h,010h,0feh,012h,090h,012h,090h,012h,090h,012h,090h	; b30f  ................
	defb 012h,090h,010h,0feh,010h,0f8h,010h,0e0h,010h,080h,010h,080h,010h,080h,010h,090h	; b31f  ................
	defb 010h,090h,010h,0a0h,014h,0a0h,014h,090h,010h,090h,010h,088h,010h,088h,010h,090h	; b32f  ................
	defb 014h,090h,014h,088h,010h,088h,010h,084h,010h,084h,010h,088h,014h,088h,014h,084h	; b33f  ................
	defb 010h,084h,010h,082h,010h,082h,010h,084h,014h,084h,014h,082h,010h,082h,010h,081h	; b34f  ................
	defb 010h,081h,010h,082h,014h,082h,014h,081h,010h,081h,090h,080h,090h,080h,010h,081h	; b35f  ................
	defb 014h,081h,094h,080h,090h,080h,010h,081h,014h,081h,094h,080h,090h,080h,010h,081h	; b36f  ................
	defb 010h,081h,010h,082h,014h,082h,014h,081h,010h,081h,010h,082h,014h,082h,014h,084h	; b37f  ................
	defb 010h,084h,014h,082h,014h,082h,010h,084h,010h,084h,010h,088h,014h,088h,014h,084h	; b38f  ................
	defb 010h,084h,010h,088h,010h,088h,010h,090h,014h,090h,014h,088h,010h,088h,010h,090h	; b39f  ................
	defb 010h,090h,010h,0a0h,014h,0a0h,014h,090h,010h,090h,010h,0a0h,010h,0a0h,010h,0c0h	; b3af  ................
	defb 014h,0c0h,014h,0a0h,010h,0a0h,010h,0c0h,010h,0c0h,010h,080h,010h,080h,010h,080h	; b3bf  ................
	defb 010h,080h,010h,0f0h,012h,0c0h,012h,0c0h,010h,0feh,012h,0c0h,012h,0c0h,010h,0f0h	; b3cf  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,013h,080h,013h,080h	; b3df  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b3ef  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b3ff  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,093h,080h	; b40f  ................
	defb 093h,080h,093h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b41f  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,0c0h	; b42f  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b43f  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b44f  ................
	defb 013h,080h,013h,080h,013h,082h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b45f  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b46f  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,090h	; b47f  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b48f  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b49f  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,081h,013h,080h	; b4af  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,010h,080h,010h,080h	; b4bf  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,014h,080h	; b4cf  ................
	defb 010h,080h,014h,080h,010h,080h,014h,080h,010h,080h,014h,080h,010h,080h,014h,080h	; b4df  ................
	defb 010h,080h,014h,080h,010h,080h,014h,080h,010h,080h,014h,0e0h,010h,080h,014h,080h	; b4ef  ................
	defb 010h,080h,014h,0e0h,010h,080h,014h,080h,010h,0e0h,014h,080h,010h,080h,013h,080h	; b4ff  ................
	defb 013h,0e0h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,0e0h	; b50f  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,0e0h,014h,080h,010h,080h	; b51f  ................
	defb 010h,080h,010h,080h,014h,080h,010h,080h,010h,080h,010h,080h,014h,080h,010h,080h	; b52f  ................
	defb 010h,080h,010h,080h,014h,080h,010h,080h,010h,080h,010h,080h,013h,080h,010h,080h	; b53f  ................
	defb 010h,080h,013h,090h,010h,080h,013h,080h,014h,080h,013h,080h,014h,080h,010h,080h	; b54f  ................
	defb 010h,080h,010h,080h,013h,080h,013h,080h,013h,080h,010h,080h,010h,080h,010h,080h	; b55f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,050h,080h	; b56f  ..............P.
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,011h,080h,010h,080h	; b57f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h,010h,080h	; b58f  ................
	defb 010h,080h,010h,080h,010h,080h,010h,081h,010h,080h,010h,080h,014h,080h,014h,080h	; b59f  ................
	defb 014h,080h,014h,080h,014h,080h,014h,080h,014h,080h,014h,080h,014h,080h,014h,080h	; b5af  ................
	defb 014h,080h,014h,080h,014h,080h,014h,080h,014h,080h,014h,080h,013h,080h,013h,080h	; b5bf  ................
	defb 013h,080h,013h,082h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h	; b5cf  ................
	defb 013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,013h,080h,010h,080h,010h,080h	; b5df  ................
	defb 010h,080h,010h,084h,010h,080h,010h,080h,0f0h,081h,010h,086h,010h,084h,010h,084h	; b5ef  ................
	defb 010h,082h,010h,082h,010h,082h,010h,084h,010h,088h,010h,090h,010h,090h,010h,090h	; b5ff  ................
	defb 010h,090h,010h,090h,010h,090h,010h,090h,010h,090h,010h,090h,010h,090h,010h,090h	; b60f  ................
	defb 010h,090h,010h,090h,010h,090h,010h,090h,010h,090h,010h,090h,010h,080h,010h,080h	; b61f  ................
	defb 037h,0b6h,007h,0b7h,09fh,0b6h,06fh,0b7h,074h,0a8h,0c1h,010h,080h,020h,080h,000h	; b62f  7.....o.t.... ..
	defb 0a4h,002h,001h,000h,001h,001h,000h,002h,000h,080h,080h,0c0h,0e0h,0c0h,020h,004h	; b63f  .............. .
	defb 000h,000h,005h,021h,001h,096h,007h,0ach,01fh,007h,0c0h,0d8h,0f0h,001h,0feh,0f8h	; b64f  ...!............
	defb 0fch,0fch,0f9h,039h,009h,003h,033h,0f3h,0e3h,00fh,01fh,09fh,08fh,0c6h,0e0h,0f0h	; b65f  ...9..3.........
	defb 0e7h,0cfh,0c2h,0c0h,09dh,01fh,03fh,03fh,0fch,0fch,0f8h,03fh,03fh,07fh,07fh,0ffh	; b66f  ......??...??...
	defb 000h,080h,0c0h,03fh,03fh,01fh,03fh,0feh,000h,0fch,0f9h,0f9h,0f9h,0f3h,003h,00fh	; b67f  ...??.?.........
	defb 080h,080h,0e0h,03fh,03fh,07fh,07fh,0ffh,000h,000h,000h,000h,000h,000h,0bfh,0feh	; b68f  ...??...........
	defb 0ffh,0d8h,04bh,047h,0adh,0adh,06ah,06ah,0feh,0dch,04ch,052h,0b2h,0bah,0bah,0bah	; b69f  ..KG..jj..LR....
	defb 057h,0d7h,097h,0aah,0aah,0aah,0adh,0ddh,076h,056h,052h,08ah,0ech,0ech,0dch,0dch	; b6af  W.......vVR.....
	defb 0dch,0d8h,04bh,047h,0adh,0adh,06ah,06ah,0edh,0ddh,04dh,052h,0b2h,0bbh,0bbh,0bbh	; b6bf  ..KG..jj..MR....
	defb 057h,0d7h,097h,0aah,0aah,0aah,0adh,0ddh,077h,057h,053h,08bh,0edh,0edh,0ddh,0ddh	; b6cf  W.......wWS.....
	defb 0edh,0dch,04ch,050h,0b0h,0a0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,080h	; b6df  ..LP............
	defb 001h,001h,005h,002h,012h,03bh,03bh,0bbh,000h,000h,000h,000h,000h,000h,000h,080h	; b6ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,030h,020h,020h,0c0h,0c0h,0c0h,0c0h,000h	; b6ff  ........0  .....
	defb 0f0h,030h,030h,000h,050h,030h,000h,050h,000h,0c0h,040h,040h,040h,040h,040h,040h	; b70f  .00.P0.P..@@@@@@
	defb 000h,000h,040h,040h,040h,040h,040h,040h,09bh,00ah,00bh,00bh,090h,008h,08ah,09bh	; b71f  ..@@@@@@........
	defb 09ah,08ah,08ah,00ah,00bh,00bh,08ah,08ah,09ah,08bh,08ah,00ah,00bh,08bh,00bh,08ah	; b72f  ................
	defb 09ah,08ah,09bh,09bh,00ah,00ah,09ah,090h,09ah,080h,080h,00ah,00bh,00bh,00ah,00ah	; b73f  ................
	defb 010h,080h,080h,00ah,00bh,00bh,00bh,080h,010h,00ah,00ah,00ah,00bh,00bh,080h,080h	; b74f  ................
	defb 090h,080h,080h,00ah,00bh,00bh,00ah,00ah,010h,010h,010h,010h,010h,010h,00bh,080h	; b75f  ................
	defb 0f0h,0f0h,0f0h,0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h	; b76f  ................
	defb 0f0h,0e0h,0e0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0f0h	; b77f  ................
	defb 0f0h,0f0h,0f0h,0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h	; b78f  ................
	defb 0f0h,0e0h,0e0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0f0h	; b79f  ................
	defb 0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,010h,010h,010h,010h,010h,010h,010h,0e0h	; b7af  ................
	defb 0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,010h,010h,010h,010h,010h,010h,010h,0e0h	; b7bf  ................
	defb 010h,010h,010h,010h,010h,010h,010h,0e0h	; b7cf  ........

; ======================================================================
; CODIGO 0xb7d7..0xb895  (190 bytes)
; ======================================================================


L_B7D7:
	bit 7,(ix+007h)		;b7d7   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_B836		;b7db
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
	ld a,041h		;b812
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
	ld a,0a4h		;b82e
	call 04046h		;b830   ; b5 funcion 0x04
	jp 04097h		;b833   ; golpe_jefe
L_B836:
	ld a,(0e01eh)		;b836   ; 0xE01E jefes vencidos (b7:593D)
	bit 0,a		;b839
	jp nz,L_BED5		;b83b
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
	call 04046h		;b88d   ; b5 funcion 0x05
	ld a,0a6h		;b890
	jp 04049h		;b892   ; b5 funcion 0x06

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb895..0xb898  (3 bytes)
DATA_B895:
	defb 000h,000h,001h	; b895

; ======================================================================
; CODIGO 0xb898..0xba52  (442 bytes)
; ======================================================================


L_B898:
	bit 7,(ix+007h)		;b898   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_B90B		;b89c
	ld a,(ix+01fh)		;b89e
	or a			;b8a1
	jr z,L_B8E7		;b8a2
	dec (ix+01fh)		;b8a4
	jr nz,L_B8B3		;b8a7
	ld a,0abh		;b8a9
	call 04046h		;b8ab   ; b5 funcion 0x0B
	ld (ix+024h),040h		;b8ae
	ret			;b8b2
L_B8B3:
	ld a,(ix+01fh)		;b8b3
	cp 040h		;b8b6
	jp nz,04097h		;b8b8   ; golpe_jefe
	ld (ix+003h),005h		;b8bb   ; +0x03 patron del sprite
	ld a,0a6h		;b8bf
	call 04046h		;b8c1   ; b5 funcion 0x06
	ld a,032h		;b8c4
	call 0404ch		;b8c6   ; sonido 0x32
	call 0409ah		;b8c9   ; hacia_jugador: E = la direccion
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
	call 040a0h		;b8ef   ; azar: un numero al azar en 0xE006-0xE007, revuelto con R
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
	jp 04049h		;b908   ; b5 funcion 0x06
L_B90B:
	ld a,(0e01eh)		;b90b   ; 0xE01E jefes vencidos (b7:593D)
	bit 1,a		;b90e
	jp nz,L_BED5		;b910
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
	call 04046h		;b93e   ; b5 funcion 0x05
	ld a,0a6h		;b941
	jp 04049h		;b943   ; b5 funcion 0x06
L_B946:
	bit 7,(ix+007h)		;b946   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_B9E9		;b94a
	ld a,(ix+024h)		;b94d
	or a			;b950
	jp nz,L_B9B8		;b951
	dec (ix+01fh)		;b954
	jr nz,L_B96D		;b957
	ld (ix+024h),001h		;b959
	ld (ix+01fh),040h		;b95d
	ld (ix+003h),006h		;b961   ; +0x03 patron del sprite
	ld a,0a6h		;b965
	call 04046h		;b967   ; b5 funcion 0x06
	jp 04097h		;b96a   ; golpe_jefe
L_B96D:
	ld a,(0d001h)		;b96d   ; 0xD001 Y de Kelesis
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
	ld a,(ix+001h)		;b992   ; +0x01 Y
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
	call 04046h		;b9b2   ; b5 funcion 0x04
	jp 04097h		;b9b5   ; golpe_jefe
L_B9B8:
	dec (ix+01fh)		;b9b8
	jr z,L_B9DD		;b9bb
	ld a,(ix+01fh)		;b9bd
	cp 020h		;b9c0
	jp nz,04097h		;b9c2   ; golpe_jefe
	ld c,001h		;b9c5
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
L_B9E9:
	ld a,(0e01eh)		;b9e9   ; 0xE01E jefes vencidos (b7:593D)
	bit 2,a		;b9ec
	jp nz,L_BED5		;b9ee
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
	call 04046h		;ba4a   ; b5 funcion 0x05
	ld a,0a6h		;ba4d
	jp 04049h		;ba4f   ; b5 funcion 0x06

; ----------------------------------------------------------------------
; DATOS sin identificar  0xba52..0xba59  (7 bytes)
DATA_BA52:
	defb 006h,000h,007h,000h,008h,000h,009h	; ba52

; ======================================================================
; CODIGO 0xba59..0xbac7  (110 bytes)
; ======================================================================


L_BA59:
	bit 7,(ix+007h)		;ba59   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_BA78		;ba5d
	dec (ix+01fh)		;ba5f
	jr nz,L_BA6D		;ba62
	ld (ix+01fh),020h		;ba64
	ld a,043h		;ba68
	call 04094h		;ba6a   ; hijo: A = tipo
L_BA6D:
	call 0407ch		;ba6d   ; mueve: segun los bits de +8
	ld a,0a4h		;ba70
	call 04046h		;ba72   ; b5 funcion 0x04
	jp 04097h		;ba75   ; golpe_jefe
L_BA78:
	ld a,(0e01eh)		;ba78   ; 0xE01E jefes vencidos (b7:593D)
	bit 3,a		;ba7b
	jp nz,L_BED5		;ba7d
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
	call 04046h		;babf   ; b5 funcion 0x05
	ld a,0a6h		;bac2
	jp 04049h		;bac4   ; b5 funcion 0x06

; ----------------------------------------------------------------------
; DATOS sin identificar  0xbac7..0xbaca  (3 bytes)
DATA_BAC7:
	defb 00ah,000h,00bh	; bac7

; ======================================================================
; CODIGO 0xbaca..0xbbb2  (232 bytes)
; ======================================================================


L_BACA:
	bit 7,(ix+007h)		;baca   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_BB53		;bace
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
	ld a,(0d001h)		;baf5   ; 0xD001 Y de Kelesis
	cp 080h		;baf8
	jr nc,L_BB48		;bafa
	ld a,(0d002h)		;bafc   ; 0xD002 X de Kelesis
	sub (ix+002h)		;baff   ; +0x02 X
	cp 018h		;bb02
	jr nc,L_BB48		;bb04
	ld a,(ix+00ch)		;bb06   ; +0x0C velocidad X (alta)
	ld (ix+01fh),a		;bb09
	ld (ix+00ch),000h		;bb0c   ; +0x0C velocidad X (alta)
	ld (ix+00ah),003h		;bb10   ; +0x0A velocidad Y (alta)
	ld (ix+00fh),004h		;bb14   ; +0x0F cuadros por paso de animacion
	jr L_BB48		;bb18
L_BB1A:
	bit 7,a		;bb1a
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
	call 04046h		;bb4d   ; b5 funcion 0x04
	jp 04097h		;bb50   ; golpe_jefe
L_BB53:
	ld a,(0e01eh)		;bb53   ; 0xE01E jefes vencidos (b7:593D)
	bit 4,a		;bb56
	jp nz,L_BED5		;bb58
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
	call 04046h		;bbaa   ; b5 funcion 0x05
	ld a,0a6h		;bbad
	jp 04049h		;bbaf   ; b5 funcion 0x06

; ----------------------------------------------------------------------
; DATOS sin identificar  0xbbb2..0xbbb5  (3 bytes)
DATA_BBB2:
	defb 00ch,000h,00dh	; bbb2

; ======================================================================
; CODIGO 0xbbb5..0xbc5c  (167 bytes)
; ======================================================================


L_BBB5:
	bit 7,(ix+007h)		;bbb5   ; +0x07 estado (bit 7: ya preparado)
	jr z,L_BC09		;bbb9
	dec (ix+01fh)		;bbbb
	jr nz,L_BBCC		;bbbe
	ld a,r		;bbc0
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
	ld a,(ix+01fh)		;bbf2
	and 01fh		;bbf5
	jr nz,L_BBFE		;bbf7
	ld a,044h		;bbf9
	call 04094h		;bbfb   ; hijo: A = tipo
L_BBFE:
	call 0407ch		;bbfe   ; mueve: segun los bits de +8
	ld a,0a4h		;bc01
	call 04046h		;bc03   ; b5 funcion 0x04
	jp 04097h		;bc06   ; golpe_jefe
L_BC09:
	ld a,(0e01eh)		;bc09   ; 0xE01E jefes vencidos (b7:593D)
	bit 5,a		;bc0c
	jp nz,L_BED5		;bc0e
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
	call 04046h		;bc54   ; b5 funcion 0x05
	ld a,0a6h		;bc57
	jp 04049h		;bc59   ; b5 funcion 0x06

; ----------------------------------------------------------------------
; DATOS sin identificar  0xbc5c..0xbc5f  (3 bytes)
DATA_BC5C:
	defb 00eh,000h,00fh	; bc5c

; ======================================================================
; CODIGO 0xbc5f..0xbd73  (276 bytes)
; ======================================================================


L_BC5F:
	bit 7,(ix+007h)		;bc5f   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_BD18		;bc63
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
	ld a,045h		;bd08
	call 04094h		;bd0a   ; hijo: A = tipo
L_BD0D:
	call 0407ch		;bd0d   ; mueve: segun los bits de +8
	ld a,0a4h		;bd10
	call 04046h		;bd12   ; b5 funcion 0x04
	jp 04097h		;bd15   ; golpe_jefe
L_BD18:
	ld a,(0e01eh)		;bd18   ; 0xE01E jefes vencidos (b7:593D)
	bit 6,a		;bd1b
	jp nz,L_BED5		;bd1d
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
	call 04046h		;bd6b   ; b5 funcion 0x05
	ld a,0a6h		;bd6e
	jp 04049h		;bd70   ; b5 funcion 0x06

; ----------------------------------------------------------------------
; DATOS sin identificar  0xbd73..0xbd76  (3 bytes)
DATA_BD73:
	defb 010h,000h,011h	; bd73

; ======================================================================
; CODIGO 0xbd76..0xbecb  (341 bytes)
; ======================================================================


L_BD76:
	bit 7,(ix+007h)		;bd76   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_BE79		;bd7a
	ld a,(ix+024h)		;bd7d
	or a			;bd80
	jp nz,L_BE3C		;bd81
	ld a,(ix+025h)		;bd84
	or a			;bd87
	jp nz,L_BE62		;bd88
	dec (ix+01fh)		;bd8b
	jr nz,L_BE00		;bd8e
	ld a,(0d002h)		;bd90   ; 0xD002 X de Kelesis
	sub (ix+002h)		;bd93   ; +0x02 X
	cp 028h		;bd96
	jr nc,L_BDE0		;bd98
	ld a,(0d001h)		;bd9a   ; 0xD001 Y de Kelesis
	cp 080h		;bd9d
	jr nc,L_BDCC		;bd9f
	ld (ix+024h),001h		;bda1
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
	ld (ix+025h),030h		;bdcc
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
	call 04046h		;be73   ; b5 funcion 0x04
	jp 04097h		;be76   ; golpe_jefe
L_BE79:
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
	call 04046h		;bec3   ; b5 funcion 0x05
	ld a,0a6h		;bec6
	jp 04049h		;bec8   ; b5 funcion 0x06

; ----------------------------------------------------------------------
; DATOS sin identificar  0xbecb..0xbed5  (10 bytes)
DATA_BECB:
	defb 015h,000h,016h,017h,000h,015h,000h,018h,000h,016h	; becb  ..........

; ======================================================================
; CODIGO 0xbed5..0xbf87  (178 bytes)
; ======================================================================


L_BED5:
	ld a,009h		;bed5
	call 0404ch		;bed7   ; sonido 0x09
	xor a			;beda
	ld (0e0a0h),a		;bedb
	jp 040a6h		;bede   ; quita: quita el objeto salvo que +8 bit 5 lo proteja
L_BEE1:
	ld a,007h		;bee1
	ld hl,0e07fh		;bee3
	call 00141h		;bee6   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 4,a		;bee9
	jr z,L_BEF0		;beeb
	res 7,(hl)		;beed
	ret			;beef
L_BEF0:
	bit 7,(hl)		;bef0
	ret nz			;bef2
	push af			;bef3
	ld a,001h		;bef4
	ld (0e0a7h),a		;bef6
	pop af			;bef9
	bit 6,a		;befa
	ex af,af'			;befc
	xor a			;befd
	ld (hl),a			;befe
	ex af,af'			;beff
	jr z,L_BF7C		;bf00
	ld a,025h		;bf02
	call 04046h		;bf04   ; b1 funcion 0x05
	ld hl,0396ah		;bf07
	ld de,0e037h		;bf0a
	ld bc,00005h		;bf0d
	call 040afh		;bf10   ; de_vram: copia BC bytes de la VRAM HL a DE
L_BF13:
	ld a,(0e07fh)		;bf13
	ld b,a			;bf16
	and 00fh		;bf17
	jr nz,L_BF39		;bf19
	bit 4,b		;bf1b
	jr nz,L_BF2D		;bf1d
	ld de,0396ah		;bf1f
	ld hl,0bf87h		;bf22
	ld bc,00005h		;bf25
	call 04013h		;bf28   ; a_vram: copia BC bytes de HL a la VRAM DE
	jr L_BF39		;bf2b
L_BF2D:
	ld de,0396ah		;bf2d
	ld hl,0e037h		;bf30
	ld bc,00005h		;bf33
	call 04013h		;bf36   ; a_vram: copia BC bytes de HL a la VRAM DE
L_BF39:
	call L_BF4A		;bf39
	jr nc,L_BF13		;bf3c
	ld de,0396ah		;bf3e
	ld hl,0e037h		;bf41
	ld bc,00005h		;bf44
	jp 04013h		;bf47   ; a_vram: copia BC bytes de HL a la VRAM DE
L_BF4A:
	ld hl,0e07fh		;bf4a
	ld a,(hl)			;bf4d
	ld b,a			;bf4e
	inc a			;bf4f
	and 01fh		;bf50
	ld c,a			;bf52
	ld a,b			;bf53
	and 080h		;bf54
	or c			;bf56
	ld (hl),a			;bf57
	ld a,007h		;bf58
	call 00141h		;bf5a   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 4,a		;bf5d
	ex af,af'			;bf5f
	bit 7,(hl)		;bf60
	jr z,L_BF6E		;bf62
	ex af,af'			;bf64
	jr nz,L_BF73		;bf65
	ld a,024h		;bf67
	call 04046h		;bf69   ; b1 funcion 0x04
	scf			;bf6c   ; acarreo: si
	ret			;bf6d
L_BF6E:
	ex af,af'			;bf6e
	jr z,L_BF73		;bf6f
	set 7,(hl)		;bf71
L_BF73:
	call 04019h		;bf73   ; vdp_con_irq: R1 = 0xE2
	halt			;bf76
	call 04010h		;bf77   ; vdp_sin_irq: R1 = 0xC2
	or a			;bf7a
	ret			;bf7b
L_BF7C:
	ld a,025h		;bf7c
	call 04046h		;bf7e   ; b1 funcion 0x05
L_BF81:
	call L_BF4A		;bf81
	jr nc,L_BF81		;bf84
	ret			;bf86

; ----------------------------------------------------------------------
; DATOS sin identificar  0xbf87..0xc000  (121 bytes)
DATA_BF87:
	defb 050h,041h,055h,053h,045h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf87  PAUSE...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff7  .........
