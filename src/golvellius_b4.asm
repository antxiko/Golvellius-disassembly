; ==========================================================================
; GOLVELLIUS - Compile (1987) - MSX1 - MegaROM de 128 KB (ASCII 16 KB) - banco 4
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS sin identificar  0x8000..0x803a  (58 bytes)
DATA_8000:
	defb 0efh,091h,014h,083h,088h,090h,078h,09fh,001h,0a0h,069h,09dh,04ah,0a0h,091h,0a2h	; 8000  ......x...i.J...
	defb 073h,0a5h,0aah,0a5h,083h,0a7h,086h,0a7h,01bh,0ach,02eh,0a5h,05dh,080h,022h,0adh	; 8010  s...........].".
	defb 04ah,0adh,08fh,0adh,09fh,0adh,0a7h,0b0h,0c7h,0b5h,0e7h,0b2h,0e7h,0b4h,0d8h,080h	; 8020  J...............
	defb 0f1h,09ch,05bh,09ah,0d2h,0b7h,0a7h,0b7h,0edh,0a4h	; 8030  ..[.......

; ======================================================================
; CODIGO 0x803a..0x8142  (264 bytes)
; ======================================================================


L_803A:
	ld hl,03800h		;803a
	ld de,00040h		;803d
L_8040:
	cp 00ch		;8040
	jr c,L_8049		;8042
	sub 00ch		;8044
	add hl,de			;8046
	jr L_8040		;8047
L_8049:
	add a,a			;8049
	ld e,a			;804a
	ld d,000h		;804b
	add hl,de			;804d
	ret			;804e
L_804F:
	call 04028h		;804f
	call L_80E3		;8052
	call L_9BBB		;8055
	call L_818E		;8058
	jr L_804F		;805b
L_805D:
	ld a,(0e043h)		;805d
	ld l,a			;8060
	ld h,000h		;8061
	add hl,hl			;8063
	ld e,l			;8064
	ld d,h			;8065
	add hl,hl			;8066
	add hl,de			;8067
	ld de,08c68h		;8068
	add hl,de			;806b
	ld de,0e094h		;806c
	ld bc,00007h		;806f
	ldir		;8072
	ld hl,0e098h		;8074
	ld de,0e044h		;8077
	ld a,(hl)			;807a
	exx			;807b
	ld e,a			;807c
	ld d,000h		;807d
	ld hl,08142h		;807f
	add hl,de			;8082
	ld a,(hl)			;8083
	exx			;8084
	ld (de),a			;8085
	exx			;8086
	ld bc,00026h		;8087
	add hl,bc			;808a
	ld a,(hl)			;808b
	exx			;808c
	ld (hl),a			;808d
	inc hl			;808e
	inc de			;808f
	ld a,(hl)			;8090
	exx			;8091
	ld e,a			;8092
	ld hl,08142h		;8093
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
L_80A0:
	push bc			;80a0
	push hl			;80a1
	push de			;80a2
	push hl			;80a3
	push de			;80a4
	ld bc,00010h		;80a5
	add hl,bc			;80a8
	exx			;80a9
	ld b,010h		;80aa
	call L_80C8		;80ac
	pop hl			;80af
	ld bc,00010h		;80b0
	add hl,bc			;80b3
	pop de			;80b4
	ex de,hl			;80b5
	exx			;80b6
	ld b,010h		;80b7
	call L_80C8		;80b9
	ld bc,00020h		;80bc
	pop hl			;80bf
	add hl,bc			;80c0
	ex de,hl			;80c1
	pop hl			;80c2
	add hl,bc			;80c3
	pop bc			;80c4
	djnz L_80A0		;80c5
	ret			;80c7
L_80C8:
	exx			;80c8
	ld a,(de)			;80c9
	ld b,008h		;80ca
L_80CC:
	rla			;80cc
	rr c		;80cd
	djnz L_80CC		;80cf
	ld (hl),c			;80d1
	inc hl			;80d2
	inc de			;80d3
	exx			;80d4
	djnz L_80C8		;80d5
	ret			;80d7
L_80D8:
	ld hl,0d600h		;80d8
	ld de,0ada7h		;80db
	ld b,00ch		;80de
	jp L_80A0		;80e0
L_80E3:
	ld a,(0e074h)		;80e3
	or a			;80e6
	ret nz			;80e7
	ld hl,0e071h		;80e8
	dec (hl)			;80eb
	ret nz			;80ec
	ld (hl),008h		;80ed
	ld a,02eh		;80ef
	call 0404ch		;80f1   ; sonido 0x2E
	ld hl,(0e06fh)		;80f4
	ld a,(hl)			;80f7
	inc hl			;80f8
	or a			;80f9
	jr z,L_8127		;80fa
	cp 0ffh		;80fc
	jr z,L_8116		;80fe
	ld (0e06fh),hl		;8100
	ld hl,(0e072h)		;8103
	inc hl			;8106
	ld (0e072h),hl		;8107
	dec hl			;810a
	ex af,af'			;810b
	call 04010h		;810c
	ex af,af'			;810f
	call 0004dh		;8110   ; BIOS WRTVRM - Writes data in VRAM
	jp 04019h		;8113
L_8116:
	ld (0e06fh),hl		;8116
	ld hl,(0e09bh)		;8119
	ld de,00020h		;811c
	add hl,de			;811f
	ld (0e09bh),hl		;8120
	ld (0e072h),hl		;8123
	ret			;8126
L_8127:
	inc a			;8127
	ld (0e074h),a		;8128
	ret			;812b
L_812C:
	ld (0e06fh),hl		;812c
	xor a			;812f
	ld (0e074h),a		;8130
	ld a,020h		;8133
	ld (0e071h),a		;8135
	ld hl,03906h		;8138
	ld (0e09bh),hl		;813b
	ld (0e072h),hl		;813e
	ret			;8141

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8142..0x818e  (76 bytes)
DATA_8142:
	defb 000h,004h,04bh,04ch,04dh,008h,04eh,010h,04fh,007h,050h,051h,00bh,052h,013h,053h	; 8142  ..KLM.N.O.PQ.R.S
	defb 009h,054h,055h,00fh,056h,057h,00dh,058h,00ah,059h,05ah,00eh,05bh,05ch,011h,006h	; 8152  .TU.VW.X.YZ.[\..
	defb 00ch,05dh,05eh,012h,05fh,060h,000h,000h,000h,000h,000h,003h,003h,00bh,00bh,002h	; 8162  .]^._`..........
	defb 002h,002h,006h,006h,00eh,00eh,004h,004h,004h,00ah,00ah,00ah,008h,008h,005h,005h	; 8172  ................
	defb 005h,009h,009h,009h,00ch,001h,007h,007h,007h,00dh,00dh,00dh	; 8182  ............

; ======================================================================
; CODIGO 0x818e..0x8197  (9 bytes)
; ======================================================================


L_818E:
	ld a,(0e094h)		;818e
	ld hl,0819dh		;8191
	jp 0401fh		;8194

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8197..0x81a9  (18 bytes)
DATA_8197:
	defb 00eh,00bh,00fh,017h,01bh,000h,0fah,081h,078h,082h,040h,082h,0b2h,082h,0a9h,081h	; 8197  ........x.@.....
	defb 0b3h,082h	; 81a7

; ======================================================================
; CODIGO 0x81a9..0x83a5  (508 bytes)
; ======================================================================


L_81A9:
	ret			;81a9
L_81AA:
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
	cp c			;81bb
	ccf			;81bc
	ret nc			;81bd
	ld b,(ix+002h)		;81be   ; +0x02 X
	ld a,060h		;81c1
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
L_81D2:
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
	cp c			;81e3
	ccf			;81e4
	ret nc			;81e5
	ld b,(ix+002h)		;81e6   ; +0x02 X
	ld a,058h		;81e9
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
L_81FA:
	ld a,(0e022h)		;81fa   ; 0xE022 vida maxima (b7:4F5B)
	ld b,a			;81fd
	ld a,(0e03dh)		;81fe   ; 0xE03D vida (b7:4F65)
	cp b			;8201
	ret nc			;8202
	call L_81AA		;8203
	ret nc			;8206
	ld a,(0e054h)		;8207
	or a			;820a
	ret nz			;820b
	inc a			;820c
	ld (0e054h),a		;820d
	ld de,(0e050h)		;8210   ; 0xE050 dinero (b7:503E)
	ld hl,0fff1h		;8214
	add hl,de			;8217
	ret nc			;8218
	ld (0e050h),hl		;8219   ; 0xE050 dinero (b7:503E)
	call 04034h		;821c
	ld hl,0e03dh		;821f   ; 0xE03D vida (b7:4F65)
L_8222:
	ld a,(0e022h)		;8222   ; 0xE022 vida maxima (b7:4F5B)
	cp (hl)			;8225
	ret z			;8226
	inc (hl)			;8227
	push hl			;8228
	call 0402eh		;8229
	ld a,025h		;822c
	call 0404ch		;822e   ; sonido 0x25
	ld b,004h		;8231
L_8233:
	push bc			;8233
	call 04028h		;8234
	call L_80E3		;8237
	pop bc			;823a
	djnz L_8233		;823b
	pop hl			;823d
	jr L_8222		;823e
L_8240:
	call L_81AA		;8240
	ret nc			;8243
	ld hl,0e0a3h		;8244
	dec (hl)			;8247
	ret nz			;8248
	ld (hl),028h		;8249
	ld a,(0e03dh)		;824b   ; 0xE03D vida (b7:4F65)
	cp 008h		;824e
	ret c			;8250
	sub 008h		;8251
	ld (0e03dh),a		;8253   ; 0xE03D vida (b7:4F65)
	ld a,023h		;8256
	call 0404ch		;8258   ; sonido 0x23
	ld hl,(0e050h)		;825b   ; 0xE050 dinero (b7:503E)
	inc hl			;825e
	inc hl			;825f
	inc hl			;8260
	ex de,hl			;8261
	ld hl,(0e04eh)		;8262   ; 0xE04E tope de dinero (b7:5034)
	or a			;8265
	sbc hl,de		;8266
	jr nc,L_826E		;8268
	ld de,(0e04eh)		;826a   ; 0xE04E tope de dinero (b7:5034)
L_826E:
	ld (0e050h),de		;826e   ; 0xE050 dinero (b7:503E)
	call 0402eh		;8272
	jp 04034h		;8275
L_8278:
	ld a,(0e022h)		;8278   ; 0xE022 vida maxima (b7:4F5B)
	ld b,a			;827b
	ld a,(0e03dh)		;827c   ; 0xE03D vida (b7:4F65)
	cp b			;827f
	ret z			;8280
	call L_81AA		;8281
	ret nc			;8284
	ld hl,0e0a3h		;8285
	dec (hl)			;8288
	ret nz			;8289
	ld (hl),028h		;828a
	ld de,(0e050h)		;828c   ; 0xE050 dinero (b7:503E)
	ld hl,0fffch		;8290
	add hl,de			;8293
	ret nc			;8294
	ld (0e050h),hl		;8295   ; 0xE050 dinero (b7:503E)
	ld a,022h		;8298
	call 0404ch		;829a   ; sonido 0x22
	ld a,(0e03dh)		;829d   ; 0xE03D vida (b7:4F65)
	ld hl,0e022h		;82a0   ; 0xE022 vida maxima (b7:4F5B)
	add a,008h		;82a3
	cp (hl)			;82a5
	jr c,L_82A9		;82a6
	ld a,(hl)			;82a8
L_82A9:
	ld (0e03dh),a		;82a9   ; 0xE03D vida (b7:4F65)
	call 0402eh		;82ac
	jp 04034h		;82af
L_82B2:
	ret			;82b2
L_82B3:
	ld a,(0e054h)		;82b3
	or a			;82b6
	ret nz			;82b7
	ld de,(0e065h)		;82b8
	ld hl,(0e050h)		;82bc   ; 0xE050 dinero (b7:503E)
	sbc hl,de		;82bf
	ret c			;82c1
	call L_81D2		;82c2
	ret nc			;82c5
	ld a,001h		;82c6
	ld (0e054h),a		;82c8
	ld a,(0e097h)		;82cb
	ld hl,0967ch		;82ce
	call 0401fh		;82d1
	ret c			;82d4
	ld a,02bh		;82d5
	call 0404ch		;82d7   ; sonido 0x2B
	call 04037h		;82da
	call 0406dh		;82dd
	call 04031h		;82e0
	call 040a9h		;82e3
	call 04010h		;82e6
	ld hl,039abh		;82e9
	ld a,020h		;82ec
	call 0004dh		;82ee   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;82f1
	call 0004dh		;82f2   ; BIOS WRTVRM - Writes data in VRAM
	ld de,0001fh		;82f5
	add hl,de			;82f8
	call 0004dh		;82f9   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;82fc
	call 0004dh		;82fd   ; BIOS WRTVRM - Writes data in VRAM
	call 04019h		;8300
	ld hl,(0e050h)		;8303   ; 0xE050 dinero (b7:503E)
	ld de,(0e065h)		;8306
	or a			;830a
	sbc hl,de		;830b
	ld (0e050h),hl		;830d   ; 0xE050 dinero (b7:503E)
	call 04034h		;8310
	ret			;8313
L_8314:
	ld a,0c3h		;8314
	call 04046h		;8316   ; b6 funcion 0x03
	ld a,(0e094h)		;8319
	add a,a			;831c
	ld e,a			;831d
	ld d,000h		;831e
	ld hl,083a5h		;8320
	add hl,de			;8323
	ld a,(hl)			;8324
	inc hl			;8325
	ld h,(hl)			;8326
	ld l,a			;8327
	call 04022h		;8328
	ld a,(0e094h)		;832b
	ld hl,083afh		;832e
	call 0401fh		;8331
	ld a,(0e094h)		;8334
	cp 004h		;8337
	jr z,L_8348		;8339
	cp 003h		;833b
	jp nz,L_804F		;833d
	ld a,026h		;8340
	call 04046h		;8342   ; b1 funcion 0x06
	jp L_804F		;8345
L_8348:
	ld a,(0e097h)		;8348
	cp 01bh		;834b
	jr z,L_836E		;834d
	cp 038h		;834f
	jr z,L_838E		;8351
	cp 03fh		;8353
	jp nz,L_804F		;8355
L_8358:
	ld a,r		;8358
	and 03fh		;835a
	cp 03fh		;835c
	jr z,L_8358		;835e
	ld (0e097h),a		;8360
	call L_8567		;8363
	ld a,03fh		;8366
	ld (0e097h),a		;8368
	jp L_804F		;836b
L_836E:
	ld hl,(0e050h)		;836e   ; 0xE050 dinero (b7:503E)
	ld b,h			;8371
	ld c,l			;8372
	ld de,00064h		;8373
	or a			;8376
	sbc hl,de		;8377
	jr nc,L_8386		;8379
	ex de,hl			;837b
	add hl,bc			;837c
	ld (0e050h),hl		;837d   ; 0xE050 dinero (b7:503E)
	call 04034h		;8380
	jp L_804F		;8383
L_8386:
	ld a,0ffh		;8386
	ld (0e074h),a		;8388
	jp L_804F		;838b
L_838E:
	ld hl,(0e050h)		;838e   ; 0xE050 dinero (b7:503E)
	ld de,(0e04eh)		;8391   ; 0xE04E tope de dinero (b7:5034)
	or a			;8395
	sbc hl,de		;8396
	jp z,L_8386		;8398
	ld (0e050h),de		;839b   ; 0xE050 dinero (b7:503E)
	call 04034h		;839f
	jp L_804F		;83a2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x83a5..0x83e7  (66 bytes)
DATA_83A5:
	defb 0b9h,083h,082h,084h,024h,084h,009h,085h,0eah,084h,0e7h,083h,0a8h,084h,046h,084h	; 83a5  ....$.........F.
	defb 02ch,085h,067h,085h,04ah,038h,064h,065h,066h,067h,068h,0ffh,06ah,038h,069h,06ah	; 83b5  ,.g.J8defgh.j8ij
	defb 06bh,06ch,06dh,0ffh,08ah,038h,06eh,06fh,070h,071h,072h,0ffh,0aah,038h,073h,074h	; 83c5  klm..8nopqr..8st
	defb 075h,076h,077h,0ffh,0cah,038h,078h,079h,07ah,07bh,07ch,0ffh,00ch,03ah,07dh,0ffh	; 83d5  uvw..8xyz{|..:}.
	defb 0ffh,0ffh	; 83e5

; ======================================================================
; CODIGO 0x83e7..0x83ed  (6 bytes)
; ======================================================================


L_83E7:
	ld hl,083edh		;83e7
	jp L_812C		;83ea

; ----------------------------------------------------------------------
; DATOS sin identificar  0x83ed..0x8446  (89 bytes)
DATA_83ED:
	defb 09eh,0e0h,088h,09ah,020h,052h,041h,04eh,044h,041h,052h,0e3h,0ffh,031h,035h,030h	; 83ed  .... RANDAR..150
	defb 020h,046h,049h,04eh,044h,020h,088h,0aah,090h,0a7h,0ffh,087h,0a0h,099h,020h,0c9h	; 83fd   FIND ........ .
	defb 0e1h,0dbh,0e2h,020h,0adh,0ffh,082h,0afh,09ah,0e1h,082h,096h,020h,08ch,093h,0ffh	; 840d  ... ........ ...
	defb 081h,089h,0e0h,0a9h,0a6h,0e3h,000h,06ah,038h,064h,065h,066h,067h,0ffh,08ah,038h	; 841d  .......j8defg..8
	defb 068h,069h,06ah,06bh,0ffh,0aah,038h,06ch,06dh,06eh,06fh,0ffh,0cah,038h,070h,071h	; 842d  hijk..8lmno..8pq
	defb 072h,073h,0ffh,00ch,03ah,074h,0ffh,0ffh,0ffh	; 843d  rs..:t...

; ======================================================================
; CODIGO 0x8446..0x844c  (6 bytes)
; ======================================================================


L_8446:
	ld hl,0844ch		;8446
	jp L_812C		;8449

; ----------------------------------------------------------------------
; DATOS sin identificar  0x844c..0x84a8  (92 bytes)
DATA_844C:
	defb 0ach,090h,08ch,09ah,020h,044h,049h,04eh,041h,0e3h,0ffh,0a3h,08ch,020h,081h,095h	; 844c  .... DINA.... ..
	defb 090h,086h,0e0h,0ffh,050h,04fh,057h,045h,052h,020h,0adh,020h,088h,0aah,0a9h,0aeh	; 845c  ....POWER . ....
	defb 095h,0a7h,0ffh,046h,049h,04eh,044h,0adh,020h,09ch,0a4h,08ch,093h,0ffh,081h,089h	; 846c  ...FIND. .......
	defb 0e0h,0a9h,0ach,0a6h,0e3h,000h,04bh,038h,064h,065h,0ffh,06bh,038h,066h,067h,068h	; 847c  ......K8de.k8fgh
	defb 0ffh,08ah,038h,069h,06ah,06bh,06ch,0ffh,0aah,038h,06dh,06eh,06fh,070h,0ffh,0cah	; 848c  ..8ijkl..8mnop..
	defb 038h,071h,072h,073h,074h,0ffh,00ch,03ah,075h,0ffh,0ffh,0ffh	; 849c  8qrst..:u...

; ======================================================================
; CODIGO 0x84a8..0x84ae  (6 bytes)
; ======================================================================


L_84A8:
	ld hl,084aeh		;84a8
	jp L_812C		;84ab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x84ae..0x852c  (126 bytes)
DATA_84AE:
	defb 0ach,090h,08ch,09ah,020h,045h,04eh,04eh,059h,0a6h,0e3h,0ffh,081h,095h,090h,099h	; 84ae  .... ENNY.......
	defb 020h,050h,04fh,057h,045h,052h,0adh,0ffh,09ch,0a4h,08ch,093h,020h,081h,089h,0e0h	; 84be   POWER...... ...
	defb 09fh,08dh,0e3h,0ffh,093h,0e0h,0a3h,020h,08dh,08ah,08ch,090h,0e0h,089h,0ffh,046h	; 84ce  ....... .......F
	defb 049h,04eh,044h,0adh,020h,0a3h,0a7h,083h,0ach,0a6h,0e3h,000h,04bh,038h,064h,065h	; 84de  IND. .......K8de
	defb 066h,0ffh,06bh,038h,067h,068h,069h,0ffh,08bh,038h,06ah,06bh,06ch,0ffh,0abh,038h	; 84ee  f.k8ghi..8jkl..8
	defb 06dh,06eh,06fh,0ffh,0cbh,038h,070h,071h,0ffh,0ffh,0ffh,04ah,038h,064h,065h,066h	; 84fe  mno..8pq...J8def
	defb 0ffh,06ah,038h,067h,068h,069h,0ffh,08ah,038h,06ah,06bh,06ch,06dh,0ffh,0aah,038h	; 850e  .j8ghi..8jklm..8
	defb 06eh,06fh,070h,071h,0ffh,0cah,038h,072h,073h,074h,075h,0ffh,0ffh,0ffh	; 851e  nopq..8rstu...

; ======================================================================
; CODIGO 0x852c..0x8532  (6 bytes)
; ======================================================================


L_852C:
	ld hl,08532h		;852c
	jp L_812C		;852f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8532..0x8567  (53 bytes)
DATA_8532:
	defb 0ach,090h,08ch,09ah,020h,057h,049h,04eh,04bh,04ch,045h,0e3h,0ffh,08ah,0aah,086h	; 8532  .... WINKLE.....
	defb 0e0h,020h,081h,095h,090h,099h,0ffh,0c9h,0e1h,0bch,0dbh,0e2h,0c3h,0e0h,020h,093h	; 8542  . ............ .
	defb 0e0h,08dh,0e3h,0ffh,08ch,0afh,086h,0a8h,020h,0d1h,0d2h,08ch,093h,0ffh,085h,087h	; 8552  ........ .......
	defb 095h,08bh,082h,0e3h,000h	; 8562

; ======================================================================
; CODIGO 0x8567..0x8579  (18 bytes)
; ======================================================================


L_8567:
	ld a,(0e097h)		;8567
	add a,a			;856a
	ld e,a			;856b
	ld d,000h		;856c
	ld hl,08579h		;856e
	add hl,de			;8571
	ld a,(hl)			;8572
	inc hl			;8573
	ld h,(hl)			;8574
	ld l,a			;8575
	jp L_812C		;8576

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8579..0x9064  (2795 bytes)
DATA_8579:
	defb 0f7h,085h,00dh,086h,01dh,086h,039h,086h,058h,086h,070h,086h,091h,086h,0b2h,086h	; 8579  ......9.X.p.....
	defb 0cbh,086h,0e0h,086h,0f7h,086h,022h,087h,03eh,087h,054h,087h,06bh,087h,08ch,087h	; 8589  ......".>.T.k...
	defb 0a8h,087h,0beh,087h,0dah,087h,0ebh,087h,0ffh,087h,012h,088h,02fh,088h,04ah,088h	; 8599  ............/.J.
	defb 070h,088h,098h,088h,0b6h,088h,0cfh,088h,0e9h,088h,006h,089h,015h,089h,028h,089h	; 85a9  p.............(.
	defb 03fh,089h,052h,089h,066h,089h,089h,089h,09dh,089h,0b3h,089h,0cah,089h,0f2h,089h	; 85b9  ?.R.f...........
	defb 010h,08ah,023h,08ah,03bh,08ah,050h,08ah,06eh,08ah,08dh,08ah,0adh,08ah,0c5h,08ah	; 85c9  ..#...P.n.......
	defb 0e7h,08ah,003h,08bh,01dh,08bh,048h,08bh,061h,08bh,06eh,08bh,08ch,08bh,0aah,08bh	; 85d9  ......H.a.n.....
	defb 0beh,08bh,0cbh,08bh,0ech,08bh,0ffh,08bh,016h,08ch,031h,08ch,047h,08ch,0b0h,0b1h	; 85e9  ..........1.G...
	defb 0c2h,0d0h,0adh,020h,094h,0a9h,096h,09ah,0ffh,046h,049h,04eh,044h,086h,0e0h,020h	; 85f9  ... .....FIND..
	defb 082h,0a9h,0e3h,000h,09ah,086h,09ah,0e0h,093h,0e0h,020h,093h,087h,0adh,020h,08ah	; 8609  .......... ... .
	defb 0abh,08eh,0e3h,000h,094h,0e0h,083h,088h,092h,096h,020h,09ah,082h,0a9h,09fh,084h	; 8619  .......... .....
	defb 096h,0ffh,088h,092h,0adh,09ah,082h,093h,020h,0a5h,087h,095h,08bh,082h,0e3h,000h	; 8629  ........ .......
	defb 050h,04fh,057h,045h,052h,086h,0e0h,095h,088h,095h,0a9h,094h,0ffh,052h,041h,04eh	; 8639  POWER........RAN
	defb 044h,041h,052h,096h,020h,081h,084h,09ah,0e0h,0ffh,082h,082h,0a6h,0e3h,000h,086h	; 8649  DAR. ...........
	defb 0ach,0adh,020h,0ach,090h,0a8h,090h,088h,09ah,0e0h,0ffh,044h,045h,053h,056h,041h	; 8659  .. ........DESVA
	defb 0adh,020h,090h,085h,08eh,0e3h,000h,057h,049h,04eh,04bh,04ch,045h,096h,020h,081h	; 8669  . .....WINKLE. .
	defb 084h,09ah,0e0h,0ffh,0c9h,0e1h,0bch,0dbh,0e2h,0c3h,0e0h,0adh,020h,085h,08ch,084h	; 8679  ............ ...
	defb 093h,0ffh,088h,0aah,0a9h,0a6h,0e3h,000h,0aah,0aeh,086h,0e0h,096h,020h,082h,0ach	; 8689  ............. ..
	defb 099h,081h,0a9h,0ffh,094h,08ah,0abh,093h,0e0h,020h,089h,0aeh,0adh,0ffh,095h,0aeh	; 8699  ......... ......
	defb 094h,0e0h,0a3h,020h,090h,0e0h,08eh,0e3h,000h,09eh,08fh,082h,020h,082h,087h,094h	; 86a9  ... ........ ...
	defb 0e0h,09fh,0a8h,099h,0ffh,086h,09dh,0e0h,0adh,089h,0aeh,093h,0e0h,020h,092h,089h	; 86b9  ............. ..
	defb 0e3h,000h,092h,0a6h,088h,095h,0a9h,09fh,093h,0e0h,020h,08ah,099h,09ah,08ch,09ah	; 86c9  .......... .....
	defb 0ffh,0ach,090h,0a9h,095h,0e3h,000h,050h,04fh,057h,045h,052h,086h,0e0h,020h,09dh	; 86d9  .......POWER.. .
	defb 0afh,090h,0a7h,0ffh,045h,04eh,04eh,059h,096h,020h,081h,084h,0e3h,000h,082h,0ach	; 86e9  ....ENNY. ......
	defb 0adh,08ah,0ach,08bh,08dh,0e0h,096h,020h,093h,087h,0adh,0ffh,08ah,0abh,08bh,095h	; 86f9  ....... ........
	defb 082h,094h,0ffh,04ah,045h,053h,050h,041h,099h,020h,094h,0e0h,083h,088h,092h,09ah	; 8709  ...JESPA. ......
	defb 0ffh,09bh,0a7h,086h,0aah,095h,082h,0e3h,000h,043h,059h,050h,041h,0adh,020h,090h	; 8719  .........CYPA. .
	defb 085h,08ch,090h,0a7h,0ffh,0a0h,091h,0adh,020h,092h,088h,0afh,093h,020h,081h,089h	; 8729  ........ .... ..
	defb 0e0h,0a6h,083h,0e3h,000h,09ah,086h,082h,08ch,0adh,020h,092h,089h,09ah,0e0h,0ffh	; 8739  .......... .....
	defb 082h,0abh,082h,0abh,020h,093h,0e0h,0a9h,0a6h,0e3h,000h,095h,096h,086h,020h,081h	; 8749  .... ......... .
	defb 0a9h,094h,020h,085h,0a3h,0afh,090h,05fh,0ffh,095h,096h,0a3h,020h,095h,082h,0a6h	; 8759  .. ...._.... ...
	defb 0e3h,000h,08ah,099h,087h,090h,086h,0e0h,020h,04ah,045h,053h,050h,041h,099h,0ffh	; 8769  ........ JESPA..
	defb 094h,0e0h,083h,088h,092h,090h,0e0h,0e3h,0ffh,08bh,081h,020h,082h,087h,095h,08bh	; 8779  ........... ....
	defb 082h,0e3h,000h,048h,041h,049h,044h,045h,045h,099h,020h,094h,0e0h,083h,088h,092h	; 8789  ...HAIDEE. .....
	defb 09ah,0ffh,09ah,0a9h,086h,020h,095h,0aeh,094h,083h,096h,081h,0a9h,0e3h,000h,046h	; 8799  ..... .........F
	defb 04fh,054h,048h,042h,055h,053h,09ah,020h,085h,085h,087h,095h,0ffh,0a3h,0a8h,096h	; 87a9  OTHBUS. ........
	defb 020h,082h,0a9h,0e3h,000h,08ah,08ah,0a6h,0a8h,020h,096h,08ch,09ah,020h,09bh,0abh	; 87b9   ........ ... ..
	defb 088h,0ffh,089h,0ach,08ch,082h,0e3h,09fh,0a6h,0ach,095h,082h,0a6h,083h,096h,0e3h	; 87c9  ................
	defb 000h,0beh,0e2h,0c3h,0e0h,09ah,020h,0a3h,083h,0ffh,0a0h,092h,089h,090h,086h,082h	; 87d9  ...... .........
	defb 05fh,000h,0c9h,0e1h,0dbh,0e2h,099h,020h,04dh,041h,058h,09ah,0ffh,0a3h,083h,020h	; 87e9  _...... MAX....
	defb 09ch,084h,095h,082h,0e3h,000h,08ah,0aeh,095h,094h,08ah,093h,0e0h,020h,0a4h,08dh	; 87f9  ............. ..
	defb 0aeh,093h,0e0h,0ffh,095h,082h,099h,05dh,000h,054h,041h,04ch,042h,055h,052h,0adh	; 8809  .......].TALBUR.
	defb 020h,090h,085h,08ch,090h,0a7h,0ffh,082h,0ach,0adh,020h,094h,0e0h,089h,093h,020h	; 8819   ......... ....
	defb 081h,089h,0e0h,0a9h,0e3h,000h,046h,049h,04eh,044h,086h,0e0h,020h,09eh,08ch,086h	; 8829  ......FIND.. ...
	defb 0afh,090h,0a7h,0ffh,044h,049h,04eh,041h,096h,020h,081h,083h,08ah,094h,098h,0e3h	; 8839  ....DINA. ......
	defb 000h,047h,04fh,04ch,056h,045h,04ch,04ch,049h,055h,053h,099h,0ffh,094h,0e0h,083h	; 8849  .GOLVELLIUS.....
	defb 088h,092h,09ah,020h,086h,0ach,0adh,0ffh,094h,085h,0a7h,095h,089h,0aah,09ah,0e0h	; 8859  ... ............
	defb 020h,082h,089h,095h,082h,0e3h,000h,046h,049h,04eh,044h,099h,04dh,041h,058h,086h	; 8869   ......FIND.MAX.
	defb 0e0h,0ffh,035h,030h,030h,030h,0a6h,0a8h,085h,085h,088h,095h,0afh,090h,0a7h,0ffh	; 8879  ..5000..........
	defb 081h,0a9h,087h,09fh,0ach,0afh,093h,0a0h,093h,08ah,0e0h,0a7h,0aeh,0e3h,000h,0a3h	; 8889  ................
	defb 0a8h,099h,020h,0a2h,082h,0abh,096h,020h,082h,0afh,09eh,0e1h,0aeh,0ffh,090h,0e0h	; 8899  .. .... ........
	defb 089h,020h,09ah,084h,0a9h,020h,087h,0adh,020h,092h,089h,0e3h,000h,083h,0a0h,096h	; 88a9  . ... .. .......
	defb 020h,086h,086h,0a9h,020h,09ah,08ch,099h,0ffh,08bh,087h,093h,0e0h,020h,089h,0aeh	; 88b9   ... ........ ..
	defb 0adh,090h,0e0h,08eh,0e3h,000h,046h,049h,04eh,044h,086h,0e0h,020h,08dh,088h,095h	; 88c9  ......FIND.. ...
	defb 082h,099h,098h,0e3h,0ffh,09ch,0a4h,08ch,093h,020h,081h,089h,0e0h,0a9h,0e3h,000h	; 88d9  ......... ......
	defb 09ah,08ch,09ah,020h,08ah,099h,086h,0ach,0adh,0ffh,09bh,090h,0e0h,0a8h,096h,020h	; 88e9  ... ...........
	defb 082h,0afh,090h,020h,094h,08ah,0abh,096h,0ffh,081h,0a9h,0e3h,000h,08ah,099h,09fh	; 88f9  ... ............
	defb 09fh,020h,087h,090h,09dh,020h,099h,09eh,0e0h,0aah,0e3h,000h,082h,089h,099h,020h	; 8909  . ... .........
	defb 09eh,094h,0a8h,096h,020h,081h,0a9h,0ffh,087h,0adh,020h,092h,089h,0e3h,000h,08ah	; 8919  .... ..... .....
	defb 0aeh,095h,094h,08ah,093h,0e0h,020h,046h,049h,04eh,044h,0ffh,086h,08eh,082h,093h	; 8929  ...... FIND.....
	defb 0e0h,095h,082h,099h,05dh,000h,08bh,09ah,0e0h,088h,096h,020h,09ah,084h,0a9h,020h	; 8939  ....]...... ...
	defb 087h,09ah,0ffh,081h,0a4h,08ch,082h,0e3h,000h,046h,049h,04eh,044h,099h,020h,04dh	; 8949  .........FIND. M
	defb 041h,058h,09ah,0ffh,0a3h,083h,020h,09ch,084h,095h,082h,0e3h,000h,048h,041h,049h	; 8959  AX.... ......HAI
	defb 044h,045h,045h,099h,020h,094h,0e0h,083h,088h,092h,09ah,0ffh,086h,0aah,087h,086h	; 8969  DEE. ...........
	defb 0e0h,020h,037h,09eh,0aeh,020h,081h,0a9h,0ffh,094h,08ah,0abh,090h,0e0h,0e3h,000h	; 8979  . 7.. ..........
	defb 087h,090h,099h,020h,086h,0ach,099h,0ffh,093h,0e0h,0afh,09ah,0e1h,0a8h,096h,020h	; 8989  ... ...........
	defb 082h,089h,0e3h,000h,0a5h,09bh,0e0h,0ach,086h,0e0h,020h,081h,0aah,09ah,0e0h,0ffh	; 8999  .......... .....
	defb 082h,0ach,0adh,020h,08ah,0ach,08eh,0a9h,0e3h,000h,082h,0abh,0aeh,095h,094h,08ah	; 89a9  ... ............
	defb 0abh,099h,020h,082h,0ach,0adh,0ffh,08ah,0ach,08ch,093h,020h,0a0h,090h,086h,082h	; 89b9  .. ........ ....
	defb 000h,086h,0ach,086h,0e0h,020h,083h,0a0h,096h,020h,095h,086h,0e0h,0aah,0ffh,093h	; 89c9  ..... ... ......
	defb 0e0h,093h,082h,0a9h,094h,08ah,0abh,093h,0e0h,0ffh,095h,0aeh,094h,0e0h,0a3h,020h	; 89d9  ...............
	defb 089h,0aeh,0adh,020h,090h,0e0h,08eh,0e3h,000h,0b0h,0b1h,0c2h,0d0h,09ah,020h,08eh	; 89e9  ... .......... .
	defb 0e0h,0aeh,09ch,0e0h,0ffh,08fh,0abh,0afh,093h,082h,0a9h,0e3h,0ffh,08bh,087h,0adh	; 89f9  ................
	defb 020h,082h,08fh,089h,0e0h,0e3h,000h,083h,0a0h,0adh,020h,0ach,090h,0a9h,096h,09ah	; 8a09   ......... .....
	defb 0ffh,088h,092h,086h,0e0h,020h,082h,0a9h,0e3h,000h,08ah,099h,09bh,086h,0e0h,08ch	; 8a19  ..... ..........
	defb 093h,0e0h,0ffh,031h,030h,09bh,0e1h,087h,020h,093h,087h,0adh,020h,08ah,0abh,08eh	; 8a29  ...10... ... ...
	defb 0e3h,000h,08ah,099h,096h,08ch,093h,0e0h,0ffh,031h,030h,09bh,087h,020h,093h,087h	; 8a39  .........10.. ..
	defb 0adh,020h,08ah,0abh,08eh,0e3h,000h,037h,09eh,0aeh,020h,087h,099h,020h,081h,0a9h	; 8a49  . .....7.. .. ..
	defb 0ffh,094h,08ah,0abh,093h,0e0h,020h,08fh,0aah,0adh,0ffh,08eh,0e0h,0aeh,09ch,0e0h	; 8a59  ...... .........
	defb 020h,092h,089h,0e3h,000h,04ah,045h,053h,050h,041h,099h,020h,094h,0e0h,083h,088h	; 8a69   ....JESPA. ....
	defb 092h,09ah,0ffh,083h,0a0h,099h,020h,0a1h,08ah,083h,099h,0ffh,08ch,09fh,096h,020h	; 8a79  ...... ........
	defb 081h,0a9h,0e3h,000h,087h,090h,096h,081h,0a9h,020h,0d9h,0ddh,0b5h,0e0h,086h,0e0h	; 8a89  ......... ......
	defb 0ffh,085h,085h,087h,095h,020h,0a3h,0a8h,099h,0ffh,082h,0a8h,088h,0e0h,091h,020h	; 8a99  ..... .........
	defb 090h,0e0h,0e3h,000h,0b6h,0e2h,093h,0e0h,020h,0cbh,0e1h,0d9h,0b1h,08dh,0a9h,094h	; 8aa9  ........ .......
	defb 09ah,0ffh,086h,0aeh,08ch,0aeh,020h,086h,0aeh,08ch,0aeh,000h,0d9h,0ddh,0b5h,0e0h	; 8ab9  ...... .........
	defb 099h,083h,084h,093h,0e0h,020h,089h,0aeh,0adh,0ffh,090h,0e0h,08bh,08dh,0e0h,020h	; 8ac9  ..... .........
	defb 081h,0a9h,087h,09fh,0ach,0afh,093h,0ffh,08ah,0e0h,0a7h,0aeh,0e3h,000h,057h,041h	; 8ad9  ..............WA
	defb 04ch,053h,04fh,099h,020h,094h,0e0h,083h,088h,092h,09ah,0ffh,095h,0aeh,08eh,082h	; 8ae9  LSO. ...........
	defb 099h,020h,09eh,083h,096h,0ffh,081h,0a9h,0e3h,000h,043h,052h,059h,053h,054h,041h	; 8af9  . ........CRYSTA
	defb 04ch,020h,037h,09ah,0ffh,08ah,099h,020h,09ah,0a9h,086h,020h,096h,08ch,096h,0ffh	; 8b09  L 7.... ... ....
	defb 081h,0a9h,0e3h,000h,043h,052h,059h,053h,054h,041h,04ch,086h,0e0h,020h,037h,092h	; 8b19  ....CRYSTAL.. 7.
	defb 0ffh,08fh,0abh,0afh,090h,0a7h,0ffh,047h,04fh,04ch,056h,045h,04ch,04ch,049h,055h	; 8b29  .......GOLVELLIU
	defb 053h,099h,0ffh,094h,0e0h,083h,088h,092h,096h,020h,0a1h,086h,084h,0e3h,000h,04eh	; 8b39  S........ .....N
	defb 045h,058h,054h,020h,047h,041h,04dh,045h,0ffh,05ch,042h,04ch,041h,053h,054h,045h	; 8b49  EXT GAME.\BLASTE
	defb 052h,020h,042h,055h,052h,04eh,05ch,000h,04bh,055h,04dh,049h,04bh,04fh,020h,04ch	; 8b59  R BURN\.KUMIKO L
	defb 04fh,056h,045h,05dh,000h,046h,049h,04eh,041h,04ch,020h,04ah,055h,053h,054h,049h	; 8b69  OVE].FINAL JUSTI
	defb 043h,045h,0ffh,047h,055h,04ch,04bh,041h,056h,045h,0ffh,047h,055h,041h,052h,044h	; 8b79  CE.GULKAVE.GUARD
	defb 049h,043h,000h,044h,045h,053h,056h,041h,099h,020h,094h,0e0h,083h,088h,092h,09ah	; 8b89  IC.DESVA. ......
	defb 0ffh,081h,085h,082h,020h,08ah,083h,0a3h,0a8h,086h,0e0h,0ffh,09fh,0a3h,0a9h,0e3h	; 8b99  .... ...........
	defb 000h,0a4h,088h,08fh,083h,020h,0d1h,0b0h,09ah,0ffh,033h,092h,09fh,093h,0e0h,020h	; 8ba9  ..... ....3....
	defb 0a3h,093h,0a9h,0e3h,000h,087h,0a0h,09ah,020h,083h,0aeh,086h,0e0h,020h,082h,082h	; 8bb9  ........ .... ..
	defb 05dh,000h,0a4h,088h,08fh,083h,020h,0d1h,0b0h,09ah,0ffh,050h,04fh,057h,045h,052h	; 8bc9  ]..... ....POWER
	defb 0adh,020h,034h,09ch,0e0h,0aeh,099h,031h,0ffh,09ch,0afh,086h,092h,020h,08bh,08eh	; 8bd9  . 4....1..... ..
	defb 0a9h,0e3h,000h,046h,04fh,054h,048h,042h,055h,053h,099h,020h,0a3h,0a8h,096h,0ffh	; 8be9  ...FOTHBUS. ....
	defb 0a6h,083h,08ah,08fh,05dh,000h,08ah,08ah,0adh,020h,09ah,08ch,099h,086h,0ach,0a8h	; 8bf9  ....].... ......
	defb 096h,0ffh,094h,085h,0afh,093h,0a5h,087h,095h,08bh,082h,0e3h,000h,088h,092h,0adh	; 8c09  ................
	defb 020h,094h,0a8h,090h,089h,0aah,09ah,0e0h,0ffh,057h,041h,04ch,053h,04fh,0adh,020h	; 8c19   ........WALSO.
	defb 090h,085h,08ch,095h,08bh,082h,0e3h,000h,08ah,0aeh,095h,020h,094h,08ah,0abh,093h	; 8c29  ........... ....
	defb 0e0h,0ffh,050h,041h,055h,053h,045h,020h,08ch,095h,082h,099h,05dh,000h,046h,04fh	; 8c39  ..PAUSE ....].FO
	defb 054h,048h,042h,055h,053h,0adh,020h,090h,085h,08ch,093h,0ffh,08ah,08ah,086h,0a7h	; 8c49  THBUS. .........
	defb 0ffh,09bh,086h,0e0h,08ch,096h,020h,032h,0ffh,087h,090h,096h,020h,031h,000h,006h	; 8c59  ...... 2.... 1..
	defb 01bh,010h,007h,021h,000h,005h,067h,011h,033h,01ch,000h,000h,04eh,007h,000h,011h	; 8c69  ...!..g.3...N...
	defb 007h,005h,034h,001h,013h,008h,000h,003h,071h,013h,000h,008h,001h,004h,021h,045h	; 8c79  ..4.....q.....!E
	defb 038h,010h,011h,004h,075h,001h,00ch,001h,002h,005h,012h,015h,021h,003h,000h,005h	; 8c89  8...u.......!...
	defb 02ch,016h,015h,002h,000h,004h,021h,017h,00dh,002h,000h,005h,04eh,001h,016h,005h	; 8c99  ,.....!.....N...
	defb 001h,005h,015h,018h,022h,001h,001h,004h,04ch,001h,00eh,017h,000h,004h,025h,019h	; 8ca9  ...."...L.....%.
	defb 00fh,000h,000h,005h,067h,014h,023h,011h,000h,006h,045h,003h,00ah,011h,000h,002h	; 8cb9  ....g.#...E.....
	defb 057h,001h,000h,01fh,000h,003h,04dh,004h,000h,001h,001h,005h,058h,003h,030h,019h	; 8cc9  W.....M.....X.0.
	defb 000h,004h,03eh,01ah,010h,01bh,000h,004h,039h,001h,011h,024h,000h,005h,059h,001h	; 8cd9  ..>.....9..$..Y.
	defb 02dh,011h,000h,004h,02dh,002h,012h,014h,000h,006h,040h,01bh,001h,000h,000h,005h	; 8ce9  -...-.....@.....
	defb 00dh,01ch,00eh,015h,000h,004h,027h,047h,03dh,000h,010h,004h,042h,01dh,013h,012h	; 8cf9  ......'G=...B...
	defb 000h,005h,066h,044h,012h,002h,004h,000h,050h,002h,000h,016h,017h,004h,06eh,01eh	; 8d09  ..fD....P.....n.
	defb 014h,000h,000h,005h,04dh,002h,024h,011h,000h,005h,013h,014h,02eh,009h,009h,004h	; 8d19  ....M.$.........
	defb 074h,01fh,015h,010h,010h,005h,033h,020h,00bh,005h,006h,002h,07ch,005h,000h,011h	; 8d29  t.....3 ....|...
	defb 010h,005h,07bh,001h,014h,016h,002h,005h,050h,002h,017h,00ah,000h,004h,07dh,021h	; 8d39  ..{.....P.....}!
	defb 017h,011h,001h,000h,036h,02bh,000h,011h,017h,005h,042h,001h,031h,001h,000h,005h	; 8d49  ....6+....B.1...
	defb 06eh,007h,018h,00fh,00eh,001h,07dh,002h,000h,004h,001h,005h,06eh,007h,025h,002h	; 8d59  n.....}.....n.%.
	defb 007h,004h,033h,001h,018h,001h,000h,005h,05eh,022h,019h,000h,000h,004h,04dh,007h	; 8d69  ..3.....^"....M.
	defb 019h,011h,009h,004h,05ch,00fh,006h,000h,009h,006h,03ah,00dh,005h,003h,002h,005h	; 8d79  ....\.....:.....
	defb 049h,002h,026h,012h,000h,004h,05ah,002h,01ah,000h,016h,005h,056h,001h,01ah,000h	; 8d89  I.&...Z.....V...
	defb 000h,004h,067h,03bh,00ah,016h,016h,004h,07bh,048h,03fh,024h,023h,004h,045h,023h	; 8d99  ..g.....{H?$#.E#
	defb 033h,01bh,01ch,004h,05ah,001h,016h,023h,001h,004h,07eh,024h,01bh,002h,001h,004h	; 8da9  3...Z..#..~$....
	defb 04fh,001h,01ch,003h,001h,001h,02bh,001h,000h,016h,000h,005h,039h,00ch,00ah,00ch	; 8db9  O.....+.....9...
	defb 003h,001h,021h,002h,000h,007h,000h,004h,04ah,025h,01dh,000h,000h,000h,021h,001h	; 8dc9  ..!.....J%....!.
	defb 000h,000h,001h,003h,041h,001h,000h,000h,000h,004h,050h,030h,03ch,00eh,000h,005h	; 8dd9  ....A.....P0<...
	defb 07dh,03ah,006h,013h,001h,005h,03eh,001h,027h,019h,000h,004h,04ch,003h,01eh,01bh	; 8de9  }:....>.'...L...
	defb 000h,005h,02bh,001h,028h,00eh,000h,004h,074h,026h,01fh,00ch,00ch,004h,073h,027h	; 8df9  ..+.(...t&....s'
	defb 020h,007h,000h,004h,051h,001h,009h,011h,000h,005h,041h,00bh,020h,023h,000h,005h	; 8e09   ...Q.....A. #..
	defb 051h,028h,002h,00eh,000h,005h,040h,029h,01bh,006h,001h,004h,00eh,02ah,021h,004h	; 8e19  Q(....@).....*!.
	defb 002h,005h,038h,02bh,029h,008h,003h,004h,010h,019h,022h,00ah,004h,004h,051h,02ch	; 8e29  ..8+)....."...Q,
	defb 030h,014h,001h,005h,07ah,02dh,000h,004h,000h,005h,028h,003h,02fh,018h,000h,004h	; 8e39  0...z-....(./...
	defb 065h,012h,00bh,016h,001h,005h,057h,009h,01fh,009h,000h,004h,034h,001h,039h,00eh	; 8e49  e.....W.....4.9.
	defb 000h,004h,037h,00ah,007h,011h,002h,004h,042h,00bh,03bh,00eh,010h,005h,02ah,003h	; 8e59  ..7.....B.....*.
	defb 032h,012h,000h,006h,01bh,003h,009h,00fh,000h,004h,069h,002h,023h,00dh,000h,004h	; 8e69  2.........i.#...
	defb 05dh,001h,024h,016h,017h,002h,06dh,001h,000h,011h,000h,005h,02bh,02eh,001h,011h	; 8e79  ].$...m.....+...
	defb 000h,003h,050h,001h,000h,003h,000h,005h,050h,001h,004h,023h,000h,004h,06fh,001h	; 8e89  ..P.....P..#..o.
	defb 037h,018h,000h,000h,04ch,01ch,000h,013h,000h,004h,039h,00fh,008h,021h,000h,005h	; 8e99  7...L.....9..!..
	defb 050h,021h,00fh,012h,000h,004h,02ah,030h,025h,015h,000h,000h,082h,001h,000h,01fh	; 8ea9  P!....*0%.......
	defb 000h,004h,07ah,031h,034h,000h,00bh,003h,069h,001h,000h,000h,000h,001h,020h,001h	; 8eb9  ..z14...i..... .
	defb 000h,011h,000h,000h,06eh,001h,000h,011h,000h,000h,07ah,001h,000h,002h,003h,004h	; 8ec9  ....n.....z.....
	defb 041h,008h,004h,001h,009h,004h,01bh,021h,031h,004h,00ah,006h,07ch,02fh,003h,00bh	; 8ed9  A......!1...|/..
	defb 000h,004h,029h,021h,032h,01bh,001h,004h,055h,001h,026h,00ah,001h,004h,074h,033h	; 8ee9  ..)!2...U.&...t3
	defb 035h,017h,000h,004h,055h,035h,027h,01ch,000h,004h,04eh,001h,03ah,021h,000h,006h	; 8ef9  5...U5'...N.:!..
	defb 058h,036h,006h,021h,000h,005h,081h,037h,00ch,017h,000h,004h,043h,038h,028h,00fh	; 8f09  X6.!...7....C8(.
	defb 002h,006h,042h,039h,008h,000h,000h,005h,01eh,006h,009h,010h,001h,004h,072h,043h	; 8f19  ..B9..........rC
	defb 036h,005h,005h,005h,02ah,004h,011h,002h,000h,005h,021h,001h,01eh,001h,001h,005h	; 8f29  6...*.....!.....
	defb 03dh,03ah,00dh,013h,001h,004h,082h,014h,029h,004h,000h,004h,06dh,014h,02ah,01ah	; 8f39  =:......)...m.*.
	defb 000h,004h,015h,019h,02bh,022h,000h,005h,016h,001h,033h,025h,000h,005h,020h,046h	; 8f49  ....+"....3%.. F
	defb 008h,01ah,000h,004h,012h,03bh,02ch,022h,000h,005h,00eh,001h,003h,009h,016h,005h	; 8f59  ......,"........
	defb 04fh,001h,010h,00ch,000h,004h,06fh,001h,000h,010h,000h,004h,00dh,001h,001h,001h	; 8f69  O.....o.........
	defb 005h,004h,02dh,001h,002h,001h,002h,006h,04dh,03ch,002h,01eh,000h,005h,015h,03dh	; 8f79  ..-.....M<.....=
	defb 005h,004h,004h,005h,02ah,03eh,02ah,003h,004h,004h,029h,03fh,03eh,025h,001h,004h	; 8f89  ....*>*...)?>%..
	defb 07fh,040h,02eh,01dh,000h,005h,04fh,001h,02bh,00dh,00dh,004h,02ah,041h,02fh,01fh	; 8f99  .@....O.+...*A/.
	defb 000h,005h,06dh,042h,01ch,003h,003h,005h,06dh,003h,007h,000h,001h,000h,057h,001h	; 8fa9  ..mB....m.....W.
	defb 000h,000h,000h,007h,04eh,034h,000h,000h,000h,006h,06ah,003h,000h,009h,000h,003h	; 8fb9  ....N4....j.....
	defb 058h,002h,004h,0b8h,00bh,005h,058h,002h,006h,0d0h,007h,000h,0f4h,001h,001h,0d0h	; 8fc9  X.....X.........
	defb 007h,008h,0d0h,007h,009h,01eh,000h,007h,0e8h,003h,00ah,064h,000h,00ah,0c8h,000h	; 8fd9  ...........d....
	defb 00ah,02ch,001h,00ah,090h,001h,00ah,0f4h,001h,00ah,058h,002h,00ah,0bch,002h,00bh	; 8fe9  .,........X.....
	defb 032h,000h,00bh,078h,000h,00bh,096h,000h,00bh,0e8h,003h,00bh,0fah,000h,00bh,032h	; 8ff9  2..x...........2
	defb 000h,00bh,0f4h,001h,00bh,064h,000h,00bh,0f4h,001h,00bh,064h,000h,00bh,0fah,000h	; 9009  .....d.....d....
	defb 00bh,0c8h,000h,00bh,0c8h,000h,00bh,00ah,000h,00dh,032h,000h,00dh,0c8h,000h,00dh	; 9019  ..........2.....
	defb 096h,000h,00dh,032h,000h,00dh,0c8h,000h,00dh,0e8h,003h,00dh,090h,001h,00dh,02ch	; 9029  ...2...........,
	defb 001h,00dh,064h,000h,00dh,0c8h,000h,00dh,02ch,001h,00dh,02ch,001h,00dh,096h,000h	; 9039  ..d.....,..,....
	defb 00dh,0c8h,000h,00dh,00ah,000h,003h,02ch,001h,000h,032h,000h,00ch,032h,000h,00ch	; 9049  .......,..2..2..
	defb 064h,000h,00ch,02ch,001h,00ch,0f4h,001h,00ch,0e8h,003h	; 9059  d..,.......

; ======================================================================
; CODIGO 0x9064..0x913d  (217 bytes)
; ======================================================================


L_9064:
	ld a,022h		;9064
	call 04046h		;9066   ; b1 funcion 0x02
	ld a,(0e094h)		;9069
	ld e,a			;906c
	ld d,000h		;906d
	ld hl,08197h		;906f
	add hl,de			;9072
	ld a,(hl)			;9073
	call 0404ch		;9074
	ld a,081h		;9077
	push af			;9079
	jp 0401ch		;907a
L_907D:
	ld a,022h		;907d
	call 04046h		;907f   ; b1 funcion 0x02
	ld a,082h		;9082
	push af			;9084
	jp 0401ch		;9085
L_9088:
	ld a,(0e097h)		;9088
	ld hl,09889h		;908b
	call 0401fh		;908e
	jr nc,L_909E		;9091
	ld a,001h		;9093
	ld (0e054h),a		;9095
	call 04019h		;9098
	jp L_804F		;909b
L_909E:
	ld a,(0e097h)		;909e
	ld b,a			;90a1
	add a,a			;90a2
	add a,b			;90a3
	ld e,a			;90a4
	ld d,000h		;90a5
	ld hl,08fc8h		;90a7
	add hl,de			;90aa
	ld a,(hl)			;90ab
	push hl			;90ac
	ld hl,039abh		;90ad
	ex af,af'			;90b0
	call 04064h		;90b1
	pop hl			;90b4
	inc hl			;90b5
	ld e,(hl)			;90b6
	inc hl			;90b7
	ld d,(hl)			;90b8
	ld (0e065h),de		;90b9
	ld hl,039d0h		;90bd
	call 04067h		;90c0
	jp L_804F		;90c3
L_90C6:
	ld a,(0e097h)		;90c6
	ld (0e05ah),a		;90c9   ; 0xE05A grupo de graficos (b7:499F)
	ld e,a			;90cc
	ld d,000h		;90cd
	ld hl,0913dh		;90cf
	add hl,de			;90d2
	ld a,(hl)			;90d3
	ld (0e06bh),a		;90d4   ; 0xE06B jefe de la sala (b7:4834)
	pop bc			;90d7
	ld hl,0e06eh		;90d8
	bit 0,(hl)		;90db
	jp nz,0405eh		;90dd
	call 04010h		;90e0
	call 04052h		;90e3
	call 04043h		;90e6
	call 04010h		;90e9
	ld hl,09158h		;90ec
	ld de,03946h		;90ef
	ld bc,0000ah		;90f2
	call 04013h		;90f5
	ld a,(0e06bh)		;90f8   ; 0xE06B jefe de la sala (b7:4834)
	add a,031h		;90fb
	ld hl,03951h		;90fd
	call 0004dh		;9100   ; BIOS WRTVRM - Writes data in VRAM
	ld a,(0e06bh)		;9103   ; 0xE06B jefe de la sala (b7:4834)
	ld hl,09162h		;9106
	add a,a			;9109
	ld e,a			;910a
	ld d,000h		;910b
	add hl,de			;910d
	ld a,(hl)			;910e
	inc hl			;910f
	ld h,(hl)			;9110
	ld l,a			;9111
	call 04022h		;9112
	ld a,022h		;9115
	call 04046h		;9117   ; b1 funcion 0x02
	ld a,024h		;911a
	call 0404ch		;911c   ; sonido 0x24
	ld b,080h		;911f
L_9121:
	push bc			;9121
	call 04028h		;9122
	pop bc			;9125
	djnz L_9121		;9126
	ld a,(0e05ah)		;9128   ; 0xE05A grupo de graficos (b7:499F)
	cp 004h		;912b
	jr c,L_9138		;912d
	cp 009h		;912f
	jr z,L_9138		;9131
	ld a,0aah		;9133
	jp 04049h		;9135   ; b5 funcion 0x0A
L_9138:
	ld a,0a0h		;9138
	jp 04049h		;913a   ; b5 funcion 0x00

; ----------------------------------------------------------------------
; DATOS sin identificar  0x913d..0x91ef  (178 bytes)
DATA_913D:
	defb 000h,002h,004h,006h,008h,001h,003h,005h,007h,009h,009h,064h,090h,064h,090h,064h	; 913d  ...........d.d.d
	defb 090h,064h,090h,064h,090h,07dh,090h,0c6h,090h,011h,09bh,043h,041h,056h,045h,020h	; 914d  .d.d.}.....CAVE
	defb 04ch,045h,056h,045h,04ch,076h,091h,082h,091h,08dh,091h,09ah,091h,0b4h,091h,0a8h	; 915d  LEVELv..........
	defb 091h,0c0h,091h,0cdh,091h,000h,000h,0deh,091h,088h,039h,05ch,044h,045h,053h,056h	; 916d  ..........9\DESV
	defb 041h,05ch,0ffh,0ffh,0ffh,089h,039h,05ch,043h,059h,050h,041h,05ch,0ffh,0ffh,0ffh	; 917d  A\....9\CYPA\...
	defb 088h,039h,05ch,054h,041h,04ch,042h,055h,052h,05ch,0ffh,0ffh,0ffh,087h,039h,05ch	; 918d  .9\TALBUR\....9\
	defb 046h,04fh,054h,048h,042h,055h,053h,05ch,0ffh,0ffh,0ffh,088h,039h,05ch,04ah,045h	; 919d  FOTHBUS\....9\JE
	defb 053h,050h,041h,05ch,0ffh,0ffh,0ffh,088h,039h,05ch,057h,041h,04ch,053h,04fh,05ch	; 91ad  SPA\....9\WALSO\
	defb 0ffh,0ffh,0ffh,088h,039h,05ch,048h,041h,049h,044h,045h,045h,05ch,0ffh,0ffh,0ffh	; 91bd  ....9\HAIDEE\...
	defb 086h,039h,05ch,047h,04fh,04ch,056h,045h,04ch,04ch,049h,055h,053h,05ch,0ffh,0ffh	; 91cd  .9\GOLVELLIUS\..
	defb 0ffh,046h,039h,041h,04eh,04fh,054h,048h,045h,052h,020h,043h,041h,056h,045h,0ffh	; 91dd  .F9ANOTHER CAVE.
	defb 0ffh,0ffh	; 91ed

; ======================================================================
; CODIGO 0x91ef..0x9293  (164 bytes)
; ======================================================================


L_91EF:
	ld a,(0e048h)		;91ef
	or a			;91f2
	jr nz,L_91FE		;91f3
	ld a,(0e096h)		;91f5
	ld hl,09293h		;91f8
	jp 0401fh		;91fb
L_91FE:
	ld hl,0e04ah		;91fe
	ld a,(0d002h)		;9201   ; 0xD002 X de Kelesis
	cp (hl)			;9204
	jr nz,L_922F		;9205
	inc hl			;9207
	ld a,(0d001h)		;9208   ; 0xD001 Y de Kelesis
	cp (hl)			;920b
	jr nz,L_922F		;920c
	ld a,(0e04ch)		;920e
	or a			;9211
	ret nz			;9212
	inc a			;9213
	ld (0e04ch),a		;9214
	call 0405bh		;9217
	call 04091h		;921a
	call L_ACAD		;921d
	pop bc			;9220
	ld a,001h		;9221
	ld (0e074h),a		;9223
	ld a,(0e094h)		;9226
	ld hl,09148h		;9229
	jp 0401fh		;922c
L_922F:
	xor a			;922f
	ld (0e04ch),a		;9230
	ret			;9233
L_9234:
	ld a,001h		;9234
	ld (0e048h),a		;9236
	ld a,(0e095h)		;9239
	ld e,a			;923c
	ld d,000h		;923d
	ld hl,0ee00h		;923f
	add hl,de			;9242
	ld (hl),000h		;9243
	ld a,e			;9245
	ld (0e04ah),a		;9246
	call L_803A		;9249
	call 04010h		;924c
	call 00053h		;924f   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;9252
	ld c,a			;9255
	ld a,020h		;9256
	out (c),a		;9258
	ex (sp),hl			;925a
	ex (sp),hl			;925b
	out (c),a		;925c
	ld de,00020h		;925e
	add hl,de			;9261
	call 00053h		;9262   ; BIOS SETWRT - Enables VDP to write
	ld a,020h		;9265
	out (c),a		;9267
	ex (sp),hl			;9269
	ex (sp),hl			;926a
	out (c),a		;926b
	call 04019h		;926d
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
	add a,a			;9284
	add a,a			;9285
	add a,a			;9286
	add a,a			;9287
	ld (hl),a			;9288
	ld a,b			;9289
	inc hl			;928a
	add a,a			;928b
	add a,a			;928c
	add a,a			;928d
	add a,a			;928e
	add a,008h		;928f
	ld (hl),a			;9291
	ret			;9292

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9293..0x9325  (146 bytes)
DATA_9293:
	defb 025h,093h,034h,092h,026h,093h,030h,093h,034h,093h,069h,093h,073h,093h,054h,093h	; 9293  %.4.&.0.4.i.s.T.
	defb 07ch,093h,01eh,095h,0f1h,093h,058h,093h,085h,093h,0e7h,094h,0fah,093h,007h,094h	; 92a3  |.....X.........
	defb 043h,095h,03bh,095h,08eh,093h,05ch,093h,038h,093h,0f1h,094h,0f6h,094h,0fbh,094h	; 92b3  C.....\.8.......
	defb 06ch,095h,0dch,093h,04ch,093h,07dh,095h,0d3h,093h,010h,094h,0b4h,095h,0a0h,093h	; 92c3  l...L.}.........
	defb 097h,093h,0e8h,093h,000h,095h,019h,094h,024h,094h,005h,095h,040h,093h,031h,094h	; 92d3  ........$...@.1.
	defb 0a6h,095h,00ah,095h,03eh,094h,0dch,095h,0b2h,093h,0adh,095h,036h,095h,085h,094h	; 92e3  ....>.......6...
	defb 04bh,094h,054h,094h,0ebh,095h,00ch,096h,046h,096h,05fh,094h,00fh,095h,0a9h,093h	; 92f3  K.T.....F._.....
	defb 014h,095h,05ah,095h,0beh,093h,0c7h,093h,027h,095h,051h,095h,02ch,095h,019h,095h	; 9303  ..Z.....'.Q.,...
	defb 07ah,094h,031h,095h,0d3h,095h,0ech,095h,03ch,093h,0fbh,095h,044h,093h,004h,096h	; 9313  z.1.....<...D...
	defb 060h,093h	; 9323

; ======================================================================
; CODIGO 0x9325..0x94be  (409 bytes)
; ======================================================================


L_9325:
	ret			;9325
L_9326:
	ld b,003h		;9326
L_9328:
	ld a,(0e049h)		;9328   ; 0xE049 enemigos vencidos (b7:5C25)
	cp b			;932b
	ret c			;932c
	jp L_9234		;932d
L_9330:
	ld b,006h		;9330
	jr L_9328		;9332
L_9334:
	ld b,001h		;9334
	jr L_9328		;9336
L_9338:
	ld b,00ah		;9338
	jr L_9328		;933a
L_933C:
	ld b,00fh		;933c
	jr L_9328		;933e
L_9340:
	ld b,022h		;9340
	jr L_9328		;9342
L_9344:
	ld a,(0e01eh)		;9344   ; 0xE01E jefes vencidos (b7:593D)
	bit 3,a		;9347
	ret z			;9349
	jr L_9326		;934a
L_934C:
	ld a,(0e01eh)		;934c   ; 0xE01E jefes vencidos (b7:593D)
	bit 3,a		;934f
	ret nz			;9351
	jr L_9330		;9352
L_9354:
	ld b,00ah		;9354
	jr L_936B		;9356
L_9358:
	ld b,00fh		;9358
	jr L_936B		;935a
L_935C:
	ld b,014h		;935c
	jr L_936B		;935e
L_9360:
	ld a,(0e04dh)		;9360
	cp 01eh		;9363
	ret nz			;9365
	jp L_95D3		;9366
L_9369:
	ld b,003h		;9369
L_936B:
	ld a,(0e04dh)		;936b
	cp b			;936e
	ret c			;936f
	jp L_9234		;9370
L_9373:
	ld a,(0e01eh)		;9373   ; 0xE01E jefes vencidos (b7:593D)
	bit 0,a		;9376
	ret z			;9378
	jp L_9234		;9379
L_937C:
	ld a,(0e01eh)		;937c   ; 0xE01E jefes vencidos (b7:593D)
	bit 0,a		;937f
	ret nz			;9381
	jp L_9234		;9382
L_9385:
	ld a,(0e01eh)		;9385   ; 0xE01E jefes vencidos (b7:593D)
	bit 1,a		;9388
	ret z			;938a
	jp L_9234		;938b
L_938E:
	ld a,(0e01eh)		;938e   ; 0xE01E jefes vencidos (b7:593D)
	bit 1,a		;9391
	ret nz			;9393
	jp L_9234		;9394
L_9397:
	ld a,(0e01eh)		;9397   ; 0xE01E jefes vencidos (b7:593D)
	bit 2,a		;939a
	ret z			;939c
	jp L_9234		;939d
L_93A0:
	ld a,(0e01eh)		;93a0   ; 0xE01E jefes vencidos (b7:593D)
	bit 2,a		;93a3
	ret nz			;93a5
	jp L_9234		;93a6
L_93A9:
	ld a,(0e01eh)		;93a9   ; 0xE01E jefes vencidos (b7:593D)
	bit 3,a		;93ac
	ret z			;93ae
	jp L_9234		;93af
L_93B2:
	ld a,(0e01eh)		;93b2   ; 0xE01E jefes vencidos (b7:593D)
	bit 3,a		;93b5
	ret z			;93b7
	bit 4,a		;93b8
	ret nz			;93ba
	jp L_9234		;93bb
L_93BE:
	ld a,(0e01eh)		;93be   ; 0xE01E jefes vencidos (b7:593D)
	bit 4,a		;93c1
	ret z			;93c3
	jp L_9234		;93c4
L_93C7:
	ld a,(0e01eh)		;93c7   ; 0xE01E jefes vencidos (b7:593D)
	bit 4,a		;93ca
	ret z			;93cc
	bit 5,a		;93cd
	ret nz			;93cf
	jp L_9234		;93d0
L_93D3:
	ld a,(0e01eh)		;93d3   ; 0xE01E jefes vencidos (b7:593D)
	bit 5,a		;93d6
	ret z			;93d8
	jp L_9234		;93d9
L_93DC:
	ld a,(0e01eh)		;93dc   ; 0xE01E jefes vencidos (b7:593D)
	bit 5,a		;93df
	ret z			;93e1
	bit 6,a		;93e2
	ret nz			;93e4
	jp L_9234		;93e5
L_93E8:
	ld a,(0e01eh)		;93e8   ; 0xE01E jefes vencidos (b7:593D)
	bit 6,a		;93eb
	ret z			;93ed
	jp L_9234		;93ee
L_93F1:
	ld a,(0e022h)		;93f1   ; 0xE022 vida maxima (b7:4F5B)
	cp 050h		;93f4
	ret c			;93f6
	jp L_9234		;93f7
L_93FA:
	ld hl,(0e050h)		;93fa   ; 0xE050 dinero (b7:503E)
	ld de,00065h		;93fd
	or a			;9400
	sbc hl,de		;9401
	ret c			;9403
	jp L_9234		;9404
L_9407:
	ld a,(0e022h)		;9407   ; 0xE022 vida maxima (b7:4F5B)
	cp 080h		;940a
	ret nc			;940c
	jp L_9234		;940d
L_9410:
	ld a,(0e022h)		;9410   ; 0xE022 vida maxima (b7:4F5B)
	cp 0f0h		;9413
	ret nz			;9415
	jp L_9234		;9416
L_9419:
	ld a,008h		;9419
	call 00141h		;941b   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cp 09fh		;941e
	ret nz			;9420
	jp L_9234		;9421
L_9424:
	ld hl,(0e050h)		;9424   ; 0xE050 dinero (b7:503E)
	ld de,00032h		;9427
	or a			;942a
	sbc hl,de		;942b
	ret nc			;942d
	jp L_9234		;942e
L_9431:
	ld hl,(0e04eh)		;9431   ; 0xE04E tope de dinero (b7:5034)
	ld de,001f4h		;9434
	or a			;9437
	sbc hl,de		;9438
	ret c			;943a
	jp L_9234		;943b
L_943E:
	ld hl,(0e04eh)		;943e   ; 0xE04E tope de dinero (b7:5034)
	ld de,02710h		;9441
	or a			;9444
	sbc hl,de		;9445
	ret nz			;9447
	jp L_9234		;9448
L_944B:
	ld a,(0e01dh)		;944b   ; 0xE01D objetos (bits; b7:4E90)
	bit 0,a		;944e
	ret z			;9450
	jp L_9234		;9451
L_9454:
	ld a,007h		;9454
	call 00141h		;9456   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cp 07fh		;9459
	ret nz			;945b
	jp L_9234		;945c
L_945F:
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
	jp L_9234		;9477
L_947A:
	ld a,008h		;947a
	call 00141h		;947c   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cp 0feh		;947f
	ret nz			;9481
	jp L_9234		;9482
L_9485:
	ld a,(0d01eh)		;9485
	bit 0,a		;9488
	ret z			;948a
	ld hl,094beh		;948b
	ld a,(0e09eh)		;948e
	ld c,a			;9491
	ld b,007h		;9492
L_9494:
	ld d,(hl)			;9494
	inc hl			;9495
	ld e,(hl)			;9496
	inc hl			;9497
	ex de,hl			;9498
	rrc c		;9499
	jr c,L_94AF		;949b
	call L_94D5		;949d
	jr nz,L_94AF		;94a0
	push hl			;94a2
	push de			;94a3
	push bc			;94a4
	ld a,029h		;94a5
	call 0404ch		;94a7   ; sonido 0x29
	pop bc			;94aa
	pop de			;94ab
	pop hl			;94ac
	set 7,c		;94ad
L_94AF:
	ex de,hl			;94af
	djnz L_9494		;94b0
	rrc c		;94b2
	ld a,c			;94b4
	ld (0e09eh),a		;94b5
	cp 07fh		;94b8
	ret nz			;94ba
	jp L_9234		;94bb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x94be..0x94cc  (14 bytes)
DATA_94BE:
	defb 070h,010h,030h,020h,010h,040h,050h,050h,020h,070h,070h,080h,040h,090h	; 94be  p.0 .@PP pp.@.

; ======================================================================
; CODIGO 0x94cc..0x963c  (368 bytes)
; ======================================================================


L_94CC:
	or a			;94cc
	ld a,(0d01eh)		;94cd
	xor 001h		;94d0
	bit 0,a		;94d2
	ret nz			;94d4
L_94D5:
	ld a,(0d031h)		;94d5
	add a,0f8h		;94d8
	and 0f0h		;94da
	cp h			;94dc
	ret nz			;94dd
	ld a,(0d032h)		;94de
	add a,008h		;94e1
	and 0f0h		;94e3
	cp l			;94e5
	ret			;94e6
L_94E7:
	ld hl,040a0h		;94e7
L_94EA:
	call L_94CC		;94ea
	ret nz			;94ed
	jp L_9234		;94ee
L_94F1:
	ld hl,01060h		;94f1
	jr L_94EA		;94f4
L_94F6:
	ld hl,03080h		;94f6
	jr L_94EA		;94f9
L_94FB:
	ld hl,02090h		;94fb
	jr L_94EA		;94fe
L_9500:
	ld hl,070a0h		;9500
	jr L_94EA		;9503
L_9505:
	ld hl,06020h		;9505
	jr L_94EA		;9508
L_950A:
	ld hl,05040h		;950a
	jr L_94EA		;950d
L_950F:
	ld hl,07040h		;950f
	jr L_94EA		;9512
L_9514:
	ld hl,05070h		;9514
	jr L_94EA		;9517
L_9519:
	ld hl,03050h		;9519
	jr L_94EA		;951c
L_951E:
	ld a,(0ee57h)		;951e
L_9521:
	cp 001h		;9521
	ret nz			;9523
	jp L_9234		;9524
L_9527:
	ld a,(0ee4dh)		;9527
	jr L_9521		;952a
L_952C:
	ld a,(0ee2ah)		;952c
	jr L_9521		;952f
L_9531:
	ld a,(0ee4dh)		;9531
	jr L_9521		;9534
L_9536:
	ld a,(0ee2bh)		;9536
	jr L_9521		;9539
L_953B:
	ld a,(0e09dh)		;953b
	or a			;953e
	ret z			;953f
	jp L_9234		;9540
L_9543:
	ld a,(0e09dh)		;9543
	or a			;9546
	ret nz			;9547
	ld a,(0e049h)		;9548   ; 0xE049 enemigos vencidos (b7:5C25)
	cp 006h		;954b
	ret c			;954d
	jp L_9234		;954e
L_9551:
	ld a,(0e09dh)		;9551
	cp 005h		;9554
	ret c			;9556
	jp L_9234		;9557
L_955A:
	ld a,(0e05fh)		;955a   ; 0xE05F cristales (b7:5075)
	cp 07fh		;955d
	ret nz			;955f
	ld a,(0e09dh)		;9560
	cp 01fh		;9563
	ret c			;9565
	ld hl,05060h		;9566
	jp L_94EA		;9569
L_956C:
	ld hl,(0e09eh)		;956c
	inc hl			;956f
	ld (0e09eh),hl		;9570
	ld de,003e8h		;9573
	or a			;9576
	sbc hl,de		;9577
	ret c			;9579
	jp L_9234		;957a
L_957D:
	ld b,00ah		;957d
	ld hl,05040h		;957f
L_9582:
	call L_94CC		;9582
	jr z,L_958C		;9585
	xor a			;9587
	ld (0e09fh),a		;9588
	ret			;958b
L_958C:
	ld a,(0e09fh)		;958c
	or a			;958f
	ret nz			;9590
	inc a			;9591
	ld (0e09fh),a		;9592
	push bc			;9595
	ld a,029h		;9596
	call 0404ch		;9598   ; sonido 0x29
	pop bc			;959b
	ld hl,0e09eh		;959c
	inc (hl)			;959f
	ld a,(hl)			;95a0
	cp b			;95a1
	ret c			;95a2
	jp L_9234		;95a3
L_95A6:
	ld hl,06030h		;95a6
	ld b,003h		;95a9
	jr L_9582		;95ab
L_95AD:
	ld hl,0a020h		;95ad
	ld b,003h		;95b0
	jr L_9582		;95b2
L_95B4:
	ld a,(0e001h)		;95b4   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	cp 004h		;95b7
	jr z,L_95C2		;95b9
L_95BB:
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
	jp L_9234		;95d0
L_95D3:
	ld a,(0d01eh)		;95d3
	bit 0,a		;95d6
	jr nz,L_95BB		;95d8
	jr L_95C2		;95da
L_95DC:
	ld a,(0d001h)		;95dc   ; 0xD001 Y de Kelesis
	cp 048h		;95df
	ret nz			;95e1
	ld a,(0d002h)		;95e2   ; 0xD002 X de Kelesis
	cp 080h		;95e5
	ret nz			;95e7
	jp L_9234		;95e8
L_95EB:
	ret			;95eb
L_95EC:
	ld a,(0e01eh)		;95ec   ; 0xE01E jefes vencidos (b7:593D)
	bit 0,a		;95ef
	ret nz			;95f1
	ld a,(0e01dh)		;95f2   ; 0xE01D objetos (bits; b7:4E90)
	bit 1,a		;95f5
	ret z			;95f7
	jp L_9234		;95f8
L_95FB:
	ld hl,(0e0a5h)		;95fb
	ld a,h			;95fe
	or l			;95ff
	ret nz			;9600
	jp L_9234		;9601
L_9604:
	ld a,(0e0a7h)		;9604
	or a			;9607
	ret z			;9608
	jp L_9234		;9609
L_960C:
	ld a,(0e001h)		;960c   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	cp 004h		;960f
	jr nz,L_9617		;9611
	ld (0e09fh),a		;9613
	ret			;9616
L_9617:
	ld hl,0e09fh		;9617
	cp (hl)			;961a
	ret z			;961b
	ld hl,0e09eh		;961c
	ld e,(hl)			;961f
	ld d,000h		;9620
	ld hl,0963ch		;9622
	add hl,de			;9625
	cp (hl)			;9626
	jr z,L_962E		;9627
	xor a			;9629
	ld (0e09eh),a		;962a
	ret			;962d
L_962E:
	ld (0e09fh),a		;962e
	ld hl,0e09eh		;9631
	inc (hl)			;9634
	ld a,(hl)			;9635
	cp 00ah		;9636
	ret nz			;9638
	jp L_9234		;9639

; ----------------------------------------------------------------------
; DATOS sin identificar  0x963c..0x9646  (10 bytes)
DATA_963C:
	defb 007h,007h,001h,001h,005h,003h,001h,003h,003h,003h	; 963c  ..........

; ======================================================================
; CODIGO 0x9646..0x9676  (48 bytes)
; ======================================================================


L_9646:
	ld a,(0e001h)		;9646   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	cp 004h		;9649
	jr nz,L_9651		;964b
	ld (0e09fh),a		;964d
	ret			;9650
L_9651:
	ld hl,0e09fh		;9651
	cp (hl)			;9654
	ret z			;9655
	ld hl,0e09eh		;9656
	ld e,(hl)			;9659
	ld d,000h		;965a
	ld hl,09676h		;965c
	add hl,de			;965f
	cp (hl)			;9660
	jr z,L_9668		;9661
	xor a			;9663
	ld (0e09eh),a		;9664
	ret			;9667
L_9668:
	ld (0e09fh),a		;9668
	ld hl,0e09eh		;966b
	inc (hl)			;966e
	ld a,(hl)			;966f
	cp 006h		;9670
	ret nz			;9672
	jp L_9234		;9673

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9676..0x96e4  (110 bytes)
DATA_9676:
	defb 001h,007h,001h,007h,001h,007h,0e6h,096h,0ech,096h,0f8h,096h,0feh,096h,00ah,097h	; 9676  ................
	defb 010h,097h,01ch,097h,025h,097h,02eh,097h,037h,097h,040h,097h,049h,097h,052h,097h	; 9686  ....%...7.@.I.R.
	defb 05bh,097h,064h,097h,06dh,097h,076h,097h,07fh,097h,088h,097h,091h,097h,09ah,097h	; 9696  [.d.m.v.........
	defb 0a3h,097h,0ach,097h,0b5h,097h,0beh,097h,0c7h,097h,0d0h,097h,0d9h,097h,0e2h,097h	; 96a6  ................
	defb 0ebh,097h,0f4h,097h,0fdh,097h,006h,098h,00fh,098h,018h,098h,021h,098h,02ah,098h	; 96b6  ............!.*.
	defb 033h,098h,03ch,098h,045h,098h,04eh,098h,057h,098h,060h,098h,069h,098h,072h,098h	; 96c6  3.<.E.N.W.`.i.r.
	defb 0e6h,096h,00ah,097h,07bh,098h,07bh,098h,07bh,098h,07bh,098h,07bh,098h	; 96d6  ....{.{.{.{.{.

; ======================================================================
; CODIGO 0x96e4..0x9889  (421 bytes)
; ======================================================================


L_96E4:
	scf			;96e4
	ret			;96e5
L_96E6:
	ld a,002h		;96e6
	ld (0e020h),a		;96e8   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	ret			;96eb
L_96EC:
	ld a,(0e020h)		;96ec   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	or a			;96ef
	jr z,L_96E4		;96f0
	ld a,006h		;96f2
	ld (0e020h),a		;96f4   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	ret			;96f7
L_96F8:
	ld a,001h		;96f8
	ld (0e021h),a		;96fa   ; 0xE021 objeto 0xE021 (b7:4E85)
	ret			;96fd
L_96FE:
	ld a,(0e021h)		;96fe   ; 0xE021 objeto 0xE021 (b7:4E85)
	or a			;9701
	jr z,L_96E4		;9702
	ld a,002h		;9704
	ld (0e021h),a		;9706   ; 0xE021 objeto 0xE021 (b7:4E85)
	ret			;9709
L_970A:
	ld a,001h		;970a
	ld (0e01fh),a		;970c   ; 0xE01F escudo (b7:5868)
	ret			;970f
L_9710:
	ld a,(0e01fh)		;9710   ; 0xE01F escudo (b7:5868)
	or a			;9713
	jr z,L_96E4		;9714
	ld a,003h		;9716
	ld (0e01fh),a		;9718   ; 0xE01F escudo (b7:5868)
	ret			;971b
L_971C:
	ld a,(0e01dh)		;971c   ; 0xE01D objetos (bits; b7:4E90)
	set 2,a		;971f
	ld (0e01dh),a		;9721   ; 0xE01D objetos (bits; b7:4E90)
	ret			;9724
L_9725:
	ld a,(0e01dh)		;9725   ; 0xE01D objetos (bits; b7:4E90)
	set 1,a		;9728
	ld (0e01dh),a		;972a   ; 0xE01D objetos (bits; b7:4E90)
	ret			;972d
L_972E:
	ld a,(0e01dh)		;972e   ; 0xE01D objetos (bits; b7:4E90)
	set 0,a		;9731
	ld (0e01dh),a		;9733   ; 0xE01D objetos (bits; b7:4E90)
	ret			;9736
L_9737:
	ld a,(0e05fh)		;9737   ; 0xE05F cristales (b7:5075)
	set 0,a		;973a
	ld (0e05fh),a		;973c   ; 0xE05F cristales (b7:5075)
	ret			;973f
L_9740:
	ld a,(0e05fh)		;9740   ; 0xE05F cristales (b7:5075)
	set 1,a		;9743
	ld (0e05fh),a		;9745   ; 0xE05F cristales (b7:5075)
	ret			;9748
L_9749:
	ld a,(0e05fh)		;9749   ; 0xE05F cristales (b7:5075)
	set 2,a		;974c
	ld (0e05fh),a		;974e   ; 0xE05F cristales (b7:5075)
	ret			;9751
L_9752:
	ld a,(0e05fh)		;9752   ; 0xE05F cristales (b7:5075)
	set 3,a		;9755
	ld (0e05fh),a		;9757   ; 0xE05F cristales (b7:5075)
	ret			;975a
L_975B:
	ld a,(0e05fh)		;975b   ; 0xE05F cristales (b7:5075)
	set 4,a		;975e
	ld (0e05fh),a		;9760   ; 0xE05F cristales (b7:5075)
	ret			;9763
L_9764:
	ld a,(0e05fh)		;9764   ; 0xE05F cristales (b7:5075)
	set 5,a		;9767
	ld (0e05fh),a		;9769   ; 0xE05F cristales (b7:5075)
	ret			;976c
L_976D:
	ld a,(0e05fh)		;976d   ; 0xE05F cristales (b7:5075)
	set 6,a		;9770
	ld (0e05fh),a		;9772   ; 0xE05F cristales (b7:5075)
	ret			;9775
L_9776:
	ld a,(0e061h)		;9776   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 0,a		;9779
	ld (0e061h),a		;977b   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;977e
L_977F:
	ld a,(0e061h)		;977f   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 1,a		;9782
	ld (0e061h),a		;9784   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;9787
L_9788:
	ld a,(0e061h)		;9788   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 2,a		;978b
	ld (0e061h),a		;978d   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;9790
L_9791:
	ld a,(0e061h)		;9791   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 3,a		;9794
	ld (0e061h),a		;9796   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;9799
L_979A:
	ld a,(0e061h)		;979a   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 4,a		;979d
	ld (0e061h),a		;979f   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;97a2
L_97A3:
	ld a,(0e061h)		;97a3   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 5,a		;97a6
	ld (0e061h),a		;97a8   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;97ab
L_97AC:
	ld a,(0e061h)		;97ac   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 6,a		;97af
	ld (0e061h),a		;97b1   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;97b4
L_97B5:
	ld a,(0e061h)		;97b5   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	set 7,a		;97b8
	ld (0e061h),a		;97ba   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ret			;97bd
L_97BE:
	ld a,(0e062h)		;97be
	set 0,a		;97c1
	ld (0e062h),a		;97c3
	ret			;97c6
L_97C7:
	ld a,(0e062h)		;97c7
	set 1,a		;97ca
	ld (0e062h),a		;97cc
	ret			;97cf
L_97D0:
	ld a,(0e062h)		;97d0
	set 2,a		;97d3
	ld (0e062h),a		;97d5
	ret			;97d8
L_97D9:
	ld a,(0e062h)		;97d9
	set 3,a		;97dc
	ld (0e062h),a		;97de
	ret			;97e1
L_97E2:
	ld a,(0e062h)		;97e2
	set 4,a		;97e5
	ld (0e062h),a		;97e7
	ret			;97ea
L_97EB:
	ld a,(0e062h)		;97eb
	set 5,a		;97ee
	ld (0e062h),a		;97f0
	ret			;97f3
L_97F4:
	ld a,(0e063h)		;97f4   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 0,a		;97f7
	ld (0e063h),a		;97f9   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;97fc
L_97FD:
	ld a,(0e063h)		;97fd   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 1,a		;9800
	ld (0e063h),a		;9802   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;9805
L_9806:
	ld a,(0e063h)		;9806   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 2,a		;9809
	ld (0e063h),a		;980b   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;980e
L_980F:
	ld a,(0e063h)		;980f   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 3,a		;9812
	ld (0e063h),a		;9814   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;9817
L_9818:
	ld a,(0e063h)		;9818   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 4,a		;981b
	ld (0e063h),a		;981d   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;9820
L_9821:
	ld a,(0e063h)		;9821   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 5,a		;9824
	ld (0e063h),a		;9826   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;9829
L_982A:
	ld a,(0e063h)		;982a   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 6,a		;982d
	ld (0e063h),a		;982f   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;9832
L_9833:
	ld a,(0e063h)		;9833   ; 0xE063 bolsas de dinero: bits (b7:501B)
	set 7,a		;9836
	ld (0e063h),a		;9838   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ret			;983b
L_983C:
	ld a,(0e064h)		;983c
	set 0,a		;983f
	ld (0e064h),a		;9841
	ret			;9844
L_9845:
	ld a,(0e064h)		;9845
	set 1,a		;9848
	ld (0e064h),a		;984a
	ret			;984d
L_984E:
	ld a,(0e064h)		;984e
	set 2,a		;9851
	ld (0e064h),a		;9853
	ret			;9856
L_9857:
	ld a,(0e064h)		;9857
	set 3,a		;985a
	ld (0e064h),a		;985c
	ret			;985f
L_9860:
	ld a,(0e064h)		;9860
	set 4,a		;9863
	ld (0e064h),a		;9865
	ret			;9868
L_9869:
	ld a,(0e064h)		;9869
	set 5,a		;986c
	ld (0e064h),a		;986e
	ret			;9871
L_9872:
	ld a,(0e064h)		;9872
	set 6,a		;9875
	ld (0e064h),a		;9877
	ret			;987a
L_987B:
	ld a,(0e0a4h)		;987b   ; 0xE0A4 objetos 0x0C que se tienen (b7:4EB4)
	cp 003h		;987e
	jp z,L_96E4		;9880
	or a			;9883
	inc a			;9884
	ld (0e0a4h),a		;9885   ; 0xE0A4 objetos 0x0C que se tienen (b7:4EB4)
	ret			;9888

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9889..0x98f1  (104 bytes)
DATA_9889:
	defb 0f3h,098h,0fah,098h,003h,099h,00ah,099h,013h,099h,01ah,099h,023h,099h,02bh,099h	; 9889  ............#.+.
	defb 033h,099h,03bh,099h,043h,099h,04bh,099h,053h,099h,05bh,099h,063h,099h,06bh,099h	; 9899  3...C.K.S.[.c.k.
	defb 073h,099h,07bh,099h,083h,099h,08bh,099h,093h,099h,09bh,099h,0a3h,099h,0abh,099h	; 98a9  s.{.............
	defb 0b3h,099h,0bbh,099h,0c3h,099h,0cbh,099h,0d3h,099h,0dbh,099h,0e3h,099h,0ebh,099h	; 98b9  ................
	defb 0f3h,099h,0fbh,099h,003h,09ah,00bh,09ah,013h,09ah,01bh,09ah,023h,09ah,02bh,09ah	; 98c9  ............#.+.
	defb 033h,09ah,03bh,09ah,043h,09ah,04bh,09ah,053h,09ah,0f3h,098h,013h,099h,0f1h,098h	; 98d9  3...C.K.S.......
	defb 0f1h,098h,0f1h,098h,0f1h,098h,0f1h,098h	; 98e9  ........

; ======================================================================
; CODIGO 0x98f1..0x9ac1  (464 bytes)
; ======================================================================


L_98F1:
	or a			;98f1
	ret			;98f2
L_98F3:
	ld a,(0e020h)		;98f3   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	or a			;98f6
	jr nz,L_9931		;98f7
	ret			;98f9
L_98FA:
	ld a,(0e020h)		;98fa   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	cp 006h		;98fd
	jr z,L_9931		;98ff
	or a			;9901
	ret			;9902
L_9903:
	ld a,(0e021h)		;9903   ; 0xE021 objeto 0xE021 (b7:4E85)
	or a			;9906
	jr nz,L_9931		;9907
	ret			;9909
L_990A:
	ld a,(0e021h)		;990a   ; 0xE021 objeto 0xE021 (b7:4E85)
	cp 002h		;990d
	jr z,L_9931		;990f
	or a			;9911
	ret			;9912
L_9913:
	ld a,(0e01fh)		;9913   ; 0xE01F escudo (b7:5868)
	or a			;9916
	jr nz,L_9931		;9917
	ret			;9919
L_991A:
	ld a,(0e01fh)		;991a   ; 0xE01F escudo (b7:5868)
	cp 002h		;991d
	jr z,L_9931		;991f
	or a			;9921
	ret			;9922
L_9923:
	ld a,(0e01dh)		;9923   ; 0xE01D objetos (bits; b7:4E90)
	bit 2,a		;9926
	jr nz,L_9931		;9928
	ret			;992a
L_992B:
	ld a,(0e01dh)		;992b   ; 0xE01D objetos (bits; b7:4E90)
	bit 1,a		;992e
	ret z			;9930
L_9931:
	scf			;9931
	ret			;9932
L_9933:
	ld a,(0e01dh)		;9933   ; 0xE01D objetos (bits; b7:4E90)
	bit 0,a		;9936
	jr nz,L_9931		;9938
	ret			;993a
L_993B:
	ld a,(0e05fh)		;993b   ; 0xE05F cristales (b7:5075)
	bit 0,a		;993e
	jr nz,L_9931		;9940
	ret			;9942
L_9943:
	ld a,(0e05fh)		;9943   ; 0xE05F cristales (b7:5075)
	bit 1,a		;9946
	jr nz,L_9931		;9948
	ret			;994a
L_994B:
	ld a,(0e05fh)		;994b   ; 0xE05F cristales (b7:5075)
	bit 2,a		;994e
	jr nz,L_9931		;9950
	ret			;9952
L_9953:
	ld a,(0e05fh)		;9953   ; 0xE05F cristales (b7:5075)
	bit 3,a		;9956
	jr nz,L_9931		;9958
	ret			;995a
L_995B:
	ld a,(0e05fh)		;995b   ; 0xE05F cristales (b7:5075)
	bit 4,a		;995e
	jr nz,L_9931		;9960
	ret			;9962
L_9963:
	ld a,(0e05fh)		;9963   ; 0xE05F cristales (b7:5075)
	bit 5,a		;9966
	jr nz,L_9931		;9968
	ret			;996a
L_996B:
	ld a,(0e05fh)		;996b   ; 0xE05F cristales (b7:5075)
	bit 6,a		;996e
	jr nz,L_9931		;9970
	ret			;9972
L_9973:
	ld a,(0e061h)		;9973   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 0,a		;9976
	jr nz,L_99B1		;9978
	ret			;997a
L_997B:
	ld a,(0e061h)		;997b   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 1,a		;997e
	jr nz,L_99B1		;9980
	ret			;9982
L_9983:
	ld a,(0e061h)		;9983   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 2,a		;9986
	jr nz,L_99B1		;9988
	ret			;998a
L_998B:
	ld a,(0e061h)		;998b   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 3,a		;998e
	jr nz,L_99B1		;9990
	ret			;9992
L_9993:
	ld a,(0e061h)		;9993   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 4,a		;9996
	jr nz,L_99B1		;9998
	ret			;999a
L_999B:
	ld a,(0e061h)		;999b   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 5,a		;999e
	jr nz,L_99B1		;99a0
	ret			;99a2
L_99A3:
	ld a,(0e061h)		;99a3   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 6,a		;99a6
	jr nz,L_99B1		;99a8
	ret			;99aa
L_99AB:
	ld a,(0e061h)		;99ab   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	bit 7,a		;99ae
	ret z			;99b0
L_99B1:
	scf			;99b1
	ret			;99b2
L_99B3:
	ld a,(0e062h)		;99b3
	bit 0,a		;99b6
	jr nz,L_99B1		;99b8
	ret			;99ba
L_99BB:
	ld a,(0e062h)		;99bb
	bit 1,a		;99be
	jr nz,L_99B1		;99c0
	ret			;99c2
L_99C3:
	ld a,(0e062h)		;99c3
	bit 2,a		;99c6
	jr nz,L_99B1		;99c8
	ret			;99ca
L_99CB:
	ld a,(0e062h)		;99cb
	bit 3,a		;99ce
	jr nz,L_99B1		;99d0
	ret			;99d2
L_99D3:
	ld a,(0e062h)		;99d3
	bit 4,a		;99d6
	jr nz,L_99B1		;99d8
	ret			;99da
L_99DB:
	ld a,(0e062h)		;99db
	bit 5,a		;99de
	jr nz,L_99B1		;99e0
	ret			;99e2
L_99E3:
	ld a,(0e063h)		;99e3   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 0,a		;99e6
	jr nz,L_99B1		;99e8
	ret			;99ea
L_99EB:
	ld a,(0e063h)		;99eb   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 1,a		;99ee
	jr nz,L_99B1		;99f0
	ret			;99f2
L_99F3:
	ld a,(0e063h)		;99f3   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 2,a		;99f6
	jr nz,L_9A31		;99f8
	ret			;99fa
L_99FB:
	ld a,(0e063h)		;99fb   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 3,a		;99fe
	jr nz,L_9A31		;9a00
	ret			;9a02
L_9A03:
	ld a,(0e063h)		;9a03   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 4,a		;9a06
	jr nz,L_9A31		;9a08
	ret			;9a0a
L_9A0B:
	ld a,(0e063h)		;9a0b   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 5,a		;9a0e
	jr nz,L_9A31		;9a10
	ret			;9a12
L_9A13:
	ld a,(0e063h)		;9a13   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 6,a		;9a16
	jr nz,L_9A31		;9a18
	ret			;9a1a
L_9A1B:
	ld a,(0e063h)		;9a1b   ; 0xE063 bolsas de dinero: bits (b7:501B)
	bit 7,a		;9a1e
	jr nz,L_9A31		;9a20
	ret			;9a22
L_9A23:
	ld a,(0e064h)		;9a23
	bit 0,a		;9a26
	jr nz,L_9A31		;9a28
	ret			;9a2a
L_9A2B:
	ld a,(0e064h)		;9a2b
	bit 1,a		;9a2e
	ret z			;9a30
L_9A31:
	scf			;9a31
	ret			;9a32
L_9A33:
	ld a,(0e064h)		;9a33
	bit 2,a		;9a36
	jr nz,L_9A31		;9a38
	ret			;9a3a
L_9A3B:
	ld a,(0e064h)		;9a3b
	bit 3,a		;9a3e
	jr nz,L_9A31		;9a40
	ret			;9a42
L_9A43:
	ld a,(0e064h)		;9a43
	bit 4,a		;9a46
	jr nz,L_9A31		;9a48
	ret			;9a4a
L_9A4B:
	ld a,(0e064h)		;9a4b
	bit 5,a		;9a4e
	jr nz,L_9A31		;9a50
	ret			;9a52
L_9A53:
	ld a,(0e064h)		;9a53
	bit 6,a		;9a56
	jr nz,L_9A31		;9a58
	ret			;9a5a
L_9A5B:
	ld a,02ah		;9a5b
	call 04046h		;9a5d   ; b1 funcion 0x0A
	ret c			;9a60
	cp 02eh		;9a61
	jr z,L_9A7B		;9a63
	ex af,af'			;9a65
	ld a,(0e07dh)		;9a66
	cp 008h		;9a69
	ret z			;9a6b
	ld e,a			;9a6c
	ld d,000h		;9a6d
	ld hl,0e080h		;9a6f
	add hl,de			;9a72
	ex af,af'			;9a73
	ld (hl),a			;9a74
	ex af,af'			;9a75
	inc a			;9a76
	ld (0e07dh),a		;9a77
	ret			;9a7a
L_9A7B:
	ld hl,09ac1h		;9a7b
	ld b,00ah		;9a7e
L_9A80:
	ld c,b			;9a80
	push hl			;9a81
	ld de,0e080h		;9a82
	ld b,008h		;9a85
L_9A87:
	ld a,(de)			;9a87
	cp (hl)			;9a88
	jr nz,L_9A91		;9a89
	inc de			;9a8b
	inc hl			;9a8c
	djnz L_9A87		;9a8d
	jr L_9AAB		;9a8f
L_9A91:
	pop hl			;9a91
	ld de,00008h		;9a92
	add hl,de			;9a95
	ld b,c			;9a96
	djnz L_9A80		;9a97
L_9A99:
	ld hl,0e080h		;9a99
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
	pop hl			;9aab
	ld a,00ah		;9aac
	sub c			;9aae
	add a,a			;9aaf
	add a,a			;9ab0
	push af			;9ab1
	call 04010h		;9ab2
	ld hl,03b02h		;9ab5
	pop af			;9ab8
	call 0004dh		;9ab9   ; BIOS WRTVRM - Writes data in VRAM
	call 04019h		;9abc
	jr L_9A99		;9abf

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9ac1..0x9b11  (80 bytes)
DATA_9AC1:
	defb 04bh,045h,04ch,045h,053h,049h,053h,020h,04ah,045h,04dh,049h,04eh,049h,020h,020h	; 9ac1  KELESIS JEMINI
	defb 04dh,04fh,04fh,020h,020h,020h,020h,020h,057h,041h,04fh,020h,020h,020h,020h,020h	; 9ad1  MOO     WAO
	defb 04ch,055h,04eh,041h,052h,049h,041h,04eh,048h,04fh,04dh,04dh,045h,020h,020h,020h	; 9ae1  LUNARIANHOMME
	defb 04dh,049h,059h,041h,04dh,04fh,054h,04fh,04ah,041h,04eh,055h,053h,020h,020h,020h	; 9af1  MIYAMOTOJANUS
	defb 059h,04fh,052h,049h,04bh,049h,020h,020h,050h,041h,043h,020h,020h,020h,020h,020h	; 9b01  YORIKI  PAC

; ======================================================================
; CODIGO 0x9b11..0x9b92  (129 bytes)
; ======================================================================


L_9B11:
	call 04010h		;9b11
	call 04052h		;9b14
	call 04040h		;9b17
	call 04043h		;9b1a
	ld a,001h		;9b1d
	ld (0e0a8h),a		;9b1f
	ld (0e075h),a		;9b22   ; 0xE075 el disparo se ha soltado (b7:451A)
	ld hl,09b92h		;9b25
	call 04022h		;9b28
L_9B2B:
	call 04028h		;9b2b
	ld a,007h		;9b2e
	call 00141h		;9b30   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 2,a		;9b33
	jp z,L_9B8D		;9b35
	ld a,028h		;9b38
	call 04046h		;9b3a   ; b1 funcion 0x08
	cp 001h		;9b3d
	jr z,L_9B51		;9b3f
	cp 007h		;9b41
	jr nz,L_9B70		;9b43
	ld a,(0e0a8h)		;9b45
	inc a			;9b48
	cp 042h		;9b49
	jr c,L_9B5A		;9b4b
	ld a,001h		;9b4d
	jr L_9B5A		;9b4f
L_9B51:
	ld a,(0e0a8h)		;9b51
	dec a			;9b54
	or a			;9b55
	jr nz,L_9B5A		;9b56
	ld a,041h		;9b58
L_9B5A:
	ld (0e0a8h),a		;9b5a
	ld hl,039ceh		;9b5d
	ex af,af'			;9b60
	call 04010h		;9b61
	ex af,af'			;9b64
	call 040ach		;9b65
	call 04019h		;9b68
	ld a,022h		;9b6b
	call 04046h		;9b6d   ; b1 funcion 0x02
L_9B70:
	ld a,(0e000h)		;9b70   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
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
	ld a,(0e0a8h)		;9b85
	call 0404ch		;9b88
	jr L_9B2B		;9b8b
L_9B8D:
	ld a,098h		;9b8d
	jp 04049h		;9b8f   ; b4 funcion 0x18

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9b92..0x9bbb  (41 bytes)
DATA_9B92:
	defb 0c7h,038h,053h,04fh,055h,04eh,044h,020h,054h,045h,053h,054h,0ffh,006h,039h,045h	; 9b92  .8SOUND TEST..9E
	defb 053h,043h,020h,046h,04fh,052h,020h,045h,058h,049h,054h,0ffh,0c8h,039h,053h,04fh	; 9ba2  SC FOR EXIT..9SO
	defb 055h,04eh,044h,020h,020h,031h,0ffh,0ffh,0ffh	; 9bb2  UND  1...

; ======================================================================
; CODIGO 0x9bbb..0x9bef  (52 bytes)
; ======================================================================


L_9BBB:
	ld ix,0d000h		;9bbb   ; 0xD000 Kelesis (objeto 0)
	bit 7,(ix+007h)		;9bbf   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_9CCB		;9bc3
	ld a,(0e01dh)		;9bc6   ; 0xE01D objetos (bits; b7:4E90)
	bit 1,a		;9bc9
	jr nz,L_9BD1		;9bcb
	ld (ix+009h),002h		;9bcd   ; +0x09 pasos de aceleracion por cuadro
L_9BD1:
	call 04025h		;9bd1
	ld a,(0e001h)		;9bd4   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	bit 0,a		;9bd7
	jp z,L_9C67		;9bd9
	and 0feh		;9bdc
	ld e,a			;9bde
	srl a		;9bdf
	ld (ix+01bh),a		;9be1
	ld d,000h		;9be4
	ld hl,09befh		;9be6
	add hl,de			;9be9
	ld a,(hl)			;9bea
	inc hl			;9beb
	ld h,(hl)			;9bec
	ld l,a			;9bed
	jp (hl)			;9bee

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9bef..0x9bf7  (8 bytes)
DATA_9BEF:
	defb 0f7h,09bh,02eh,09ch,023h,09ch,002h,09ch	; 9bef  ....#...

; ======================================================================
; CODIGO 0x9bf7..0x9d29  (306 bytes)
; ======================================================================


L_9BF7:
	ld a,(ix+002h)		;9bf7   ; +0x02 X
	cp 011h		;9bfa
	jr c,L_9C4E		;9bfc
	ld e,008h		;9bfe
	jr L_9C0B		;9c00
L_9C02:
	ld a,(ix+002h)		;9c02   ; +0x02 X
	cp 0a0h		;9c05
	jr nc,L_9C4E		;9c07
	ld e,000h		;9c09
L_9C0B:
	call 0402bh		;9c0b
	ld l,(ix+006h)		;9c0e   ; +0x06 fraccion de la X
	ld h,(ix+002h)		;9c11   ; +0x02 X
	ld e,(ix+00dh)		;9c14   ; +0x0D velocidad X (baja)
	ld d,(ix+00ch)		;9c17   ; +0x0C velocidad X (alta)
	add hl,de			;9c1a
	ld (ix+006h),l		;9c1b   ; +0x06 fraccion de la X
	ld (ix+002h),h		;9c1e   ; +0x02 X
	jr L_9C4E		;9c21
L_9C23:
	ld a,(ix+001h)		;9c23   ; +0x01 Y
	cp 060h		;9c26
	jr c,L_9C4E		;9c28
	ld e,00ch		;9c2a
	jr L_9C38		;9c2c
L_9C2E:
	ld a,(ix+001h)		;9c2e   ; +0x01 Y
	cp 0a0h		;9c31
	jp nc,L_9CF0		;9c33
	ld e,004h		;9c36
L_9C38:
	call 0402bh		;9c38
	ld l,(ix+005h)		;9c3b   ; +0x05 fraccion de la Y
	ld h,(ix+001h)		;9c3e   ; +0x01 Y
	ld e,(ix+00bh)		;9c41   ; +0x0B velocidad Y (baja)
	ld d,(ix+00ah)		;9c44   ; +0x0A velocidad Y (alta)
	add hl,de			;9c47
	ld (ix+005h),l		;9c48   ; +0x05 fraccion de la Y
	ld (ix+001h),h		;9c4b   ; +0x01 Y
L_9C4E:
	dec (ix+00eh)		;9c4e   ; +0x0E cuenta de la animacion
	jr nz,L_9C67		;9c51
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
L_9C67:
	ld a,(ix+01bh)		;9c67
	add a,a			;9c6a
	add a,a			;9c6b
	add a,a			;9c6c
	add a,a			;9c6d
	ld b,(ix+010h)		;9c6e   ; +0x10 paso de la animacion
	add a,b			;9c71
	add a,b			;9c72
	ld e,a			;9c73
	ld d,000h		;9c74
	ld hl,09d29h		;9c76
	add hl,de			;9c79
	ex de,hl			;9c7a
	ld hl,(0e009h)		;9c7b   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld c,(ix+001h)		;9c7e   ; +0x01 Y
	ld b,(ix+002h)		;9c81   ; +0x02 X
	ld (hl),c			;9c84
	inc hl			;9c85
	ld (hl),b			;9c86
	inc hl			;9c87
	ld a,(de)			;9c88
	ld (hl),a			;9c89
	inc hl			;9c8a
	ld (hl),003h		;9c8b
	inc hl			;9c8d
	ld a,c			;9c8e
	add a,008h		;9c8f
	ld (hl),a			;9c91
	inc hl			;9c92
	ld (hl),b			;9c93
	inc hl			;9c94
	inc de			;9c95
	ld a,(de)			;9c96
	ld (hl),a			;9c97
	inc hl			;9c98
	ld (hl),009h		;9c99
	inc hl			;9c9b
	ld a,c			;9c9c
	add a,00ch		;9c9d
	ld (hl),a			;9c9f
	inc hl			;9ca0
	ld (hl),b			;9ca1
	inc hl			;9ca2
	inc de			;9ca3
	ld a,(de)			;9ca4
	ld (hl),a			;9ca5
	inc hl			;9ca6
	ld (hl),005h		;9ca7
	inc hl			;9ca9
	ld a,c			;9caa
	add a,012h		;9cab
	ld (hl),a			;9cad
	inc hl			;9cae
	ld (hl),b			;9caf
	inc hl			;9cb0
	inc de			;9cb1
	ld a,(de)			;9cb2
	ld (hl),a			;9cb3
	inc hl			;9cb4
	ld (hl),007h		;9cb5
	inc hl			;9cb7
	call 04010h		;9cb8
	ld a,(0e00ch)		;9cbb   ; 0xE00C pagina de la lista de sprites a volcar (b7:527E)
	ld e,000h		;9cbe
	ld d,a			;9cc0
	ld (0e009h),de		;9cc1   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld (0e00bh),hl		;9cc5   ; 0xE00B bytes de sprites a volcar (b7:527E)
	jp 04019h		;9cc8
L_9CCB:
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
L_9CF0:
	pop de			;9cf0
L_9CF1:
	ld a,022h		;9cf1
	call 04046h		;9cf3   ; b1 funcion 0x02
	call 04043h		;9cf6
	call 04040h		;9cf9
	call 04052h		;9cfc
	call 04010h		;9cff
	ld a,060h		;9d02
	call 04046h		;9d04   ; b3 funcion 0x00
	call 04019h		;9d07
	ld hl,0e04ah		;9d0a
	ld ix,0d000h		;9d0d   ; 0xD000 Kelesis (objeto 0)
	ld a,(hl)			;9d11
	ld (ix+002h),a		;9d12   ; +0x02 X
	inc hl			;9d15
	ld a,(hl)			;9d16
	ld (ix+001h),a		;9d17   ; +0x01 Y
	ld (ix+000h),001h		;9d1a   ; +0x00 tipo
	call 0403dh		;9d1e
	ld a,040h		;9d21
	call 04046h		;9d23   ; b2 funcion 0x00
	jp 0403ah		;9d26

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9d29..0x9d69  (64 bytes)
DATA_9D29:
	defb 024h,028h,030h,038h,024h,028h,030h,03ch,024h,02ch,034h,040h,024h,02ch,034h,044h	; 9d29  $(08$(0<$,4@$,4D
	defb 068h,06ch,074h,078h,068h,06ch,074h,07ch,068h,070h,074h,080h,068h,070h,074h,084h	; 9d39  hltxhlt|hpt.hpt.
	defb 048h,04ch,054h,058h,048h,04ch,054h,05ch,048h,050h,054h,060h,048h,050h,054h,064h	; 9d49  HLTXHLT\HPT`HPTd
	defb 000h,004h,00ch,014h,000h,004h,00ch,018h,000h,008h,010h,01ch,000h,008h,010h,020h	; 9d59  ...............

; ======================================================================
; CODIGO 0x9d69..0x9fd7  (622 bytes)
; ======================================================================


L_9D69:
	bit 7,(ix+007h)		;9d69   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_9FB4		;9d6d
	call L_A1EC		;9d70
	bit 1,(ix+01bh)		;9d73
	jr z,L_9D80		;9d77
	res 1,(ix+01bh)		;9d79
	call L_9FF1		;9d7d
L_9D80:
	bit 0,(ix+01eh)		;9d80
	jp nz,L_9F5D		;9d84
	ld a,(0e001h)		;9d87   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	add a,a			;9d8a
	ld l,a			;9d8b
	ld h,000h		;9d8c
	ld de,09fd7h		;9d8e
	add hl,de			;9d91
	ld a,(hl)			;9d92
	inc hl			;9d93
	ld h,(hl)			;9d94
	ld l,a			;9d95
	jp (hl)			;9d96
L_9D97:
	ld a,003h		;9d97
L_9D99:
	ld (0e014h),a		;9d99
L_9D9C:
	ld a,001h		;9d9c
	jr L_9DB7		;9d9e
L_9DA0:
	ld a,005h		;9da0
	jr L_9D99		;9da2
L_9DA4:
	ld a,003h		;9da4
	jr L_9DB7		;9da6
L_9DA8:
	ld a,005h		;9da8
	jr L_9DB7		;9daa
L_9DAC:
	ld a,005h		;9dac
	jr L_9DB2		;9dae
L_9DB0:
	ld a,003h		;9db0
L_9DB2:
	ld (0e014h),a		;9db2
L_9DB5:
	ld a,007h		;9db5
L_9DB7:
	ld (0e015h),a		;9db7
	dec a			;9dba
	ld e,a			;9dbb
	ld d,000h		;9dbc
	ld hl,09fe9h		;9dbe
	add hl,de			;9dc1
	ld a,(hl)			;9dc2
	inc hl			;9dc3
	ld h,(hl)			;9dc4
	ld l,a			;9dc5
	jp (hl)			;9dc6
L_9DC7:
	ld a,(ix+001h)		;9dc7   ; +0x01 Y
	and 007h		;9dca
	jp nz,L_9EE2		;9dcc
	ld b,(ix+002h)		;9dcf   ; +0x02 X
	ld a,b			;9dd2
	and 00fh		;9dd3
	jp nz,L_9DE4		;9dd5
	ld a,b			;9dd8
	or a			;9dd9
	jr z,L_9DF3		;9dda
	ld de,000ffh		;9ddc
	call L_A002		;9ddf
	jr c,L_9DEC		;9de2
L_9DE4:
	ld a,(ix+002h)		;9de4   ; +0x02 X
	add a,0ffh		;9de7
	ld (ix+002h),a		;9de9   ; +0x02 X
L_9DEC:
	ld (ix+01bh),008h		;9dec
	jp L_9EF1		;9df0
L_9DF3:
	ld (ix+00ch),008h		;9df3   ; +0x0C velocidad X (alta)
	ld (ix+01bh),008h		;9df7
	ld a,004h		;9dfb
	ld (0e012h),a		;9dfd   ; 0xE012 direccion del cambio de pantalla (b7:4B85)
	ld hl,0e017h		;9e00   ; 0xE017 columna de la pantalla en el mundo (b7:4CBC)
	dec (hl)			;9e03
	jp L_9EC7		;9e04
L_9E07:
	ld a,(ix+001h)		;9e07   ; +0x01 Y
	and 007h		;9e0a
	jp nz,L_9EE2		;9e0c
	ld b,(ix+002h)		;9e0f   ; +0x02 X
	ld a,b			;9e12
	and 00fh		;9e13
	jp nz,L_9E25		;9e15
	ld a,b			;9e18
	cp 0b0h		;9e19
	jr z,L_9E34		;9e1b
	ld de,00001h		;9e1d
	call L_A002		;9e20
	jr c,L_9E2D		;9e23
L_9E25:
	ld a,(ix+002h)		;9e25   ; +0x02 X
	add a,001h		;9e28
	ld (ix+002h),a		;9e2a   ; +0x02 X
L_9E2D:
	ld (ix+01bh),00ch		;9e2d
	jp L_9EF1		;9e31
L_9E34:
	ld (ix+00ch),0f8h		;9e34   ; +0x0C velocidad X (alta)
	ld (ix+01bh),00ch		;9e38
	ld a,003h		;9e3c
	ld (0e012h),a		;9e3e   ; 0xE012 direccion del cambio de pantalla (b7:4B85)
	ld hl,0e017h		;9e41   ; 0xE017 columna de la pantalla en el mundo (b7:4CBC)
	inc (hl)			;9e44
	jp L_9EC7		;9e45
L_9E48:
	ld a,(ix+002h)		;9e48   ; +0x02 X
	and 007h		;9e4b
	jp nz,L_9EE2		;9e4d
	ld a,(ix+001h)		;9e50   ; +0x01 Y
	add a,0f8h		;9e53
	ld b,a			;9e55
	and 00fh		;9e56
	jr nz,L_9E68		;9e58
	ld a,b			;9e5a
	cp 0b0h		;9e5b
	jr z,L_9E77		;9e5d
	ld de,00100h		;9e5f
	call L_A002		;9e62
	jp c,L_9E70		;9e65
L_9E68:
	ld a,(ix+001h)		;9e68   ; +0x01 Y
	add a,001h		;9e6b
	ld (ix+001h),a		;9e6d   ; +0x01 Y
L_9E70:
	ld (ix+01bh),000h		;9e70
	jp L_9EF1		;9e74
L_9E77:
	ld (ix+00ah),0f8h		;9e77   ; +0x0A velocidad Y (alta)
	ld (ix+01bh),000h		;9e7b
	ld a,002h		;9e7f
	ld (0e012h),a		;9e81   ; 0xE012 direccion del cambio de pantalla (b7:4B85)
	ld hl,0e018h		;9e84   ; 0xE018 fila de la pantalla en el mundo (b7:4CBC)
	inc (hl)			;9e87
	jr L_9EC7		;9e88
L_9E8A:
	ld a,(ix+002h)		;9e8a   ; +0x02 X
	and 007h		;9e8d
	jr nz,L_9EE2		;9e8f
	ld a,(ix+001h)		;9e91   ; +0x01 Y
	add a,0f8h		;9e94
	ld b,a			;9e96
	and 00fh		;9e97
	jr nz,L_9EA8		;9e99
	ld a,b			;9e9b
	or a			;9e9c
	jr z,L_9EB6		;9e9d
	ld de,0ff00h		;9e9f
	call L_A002		;9ea2
	jp c,L_9EB0		;9ea5
L_9EA8:
	ld a,(ix+001h)		;9ea8   ; +0x01 Y
	add a,0ffh		;9eab
	ld (ix+001h),a		;9ead   ; +0x01 Y
L_9EB0:
	ld (ix+01bh),004h		;9eb0
	jr L_9EF1		;9eb4
L_9EB6:
	ld (ix+00ah),008h		;9eb6   ; +0x0A velocidad Y (alta)
	ld (ix+01bh),004h		;9eba
	ld a,001h		;9ebe
	ld (0e012h),a		;9ec0   ; 0xE012 direccion del cambio de pantalla (b7:4B85)
	ld hl,0e018h		;9ec3   ; 0xE018 fila de la pantalla en el mundo (b7:4CBC)
	dec (hl)			;9ec6
L_9EC7:
	ld (ix+008h),003h		;9ec7   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	call L_9FF1		;9ecb
	ld a,018h		;9ece
	ld (0e013h),a		;9ed0   ; 0xE013 pasos del cambio de pantalla (b7:4B89)
	call 04088h		;9ed3
	xor a			;9ed6
	ld (ix+00ah),a		;9ed7   ; +0x0A velocidad Y (alta)
	ld (ix+00ch),a		;9eda   ; +0x0C velocidad X (alta)
	ld (ix+008h),a		;9edd   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	jr L_9EF1		;9ee0
L_9EE2:
	ld a,(0e014h)		;9ee2
	ld hl,0e015h		;9ee5
	cp (hl)			;9ee8
	jp z,L_9F78		;9ee9
	jp L_9DB7		;9eec
L_9EEF:
	jr L_9F17		;9eef
L_9EF1:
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
	call z,L_9FF1		;9f0e
	ld a,(ix+01bh)		;9f11
	call L_A19F		;9f14
L_9F17:
	ld a,(0e000h)		;9f17   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	bit 4,a		;9f1a
	jr nz,L_9F39		;9f1c
	ld hl,0e01ch		;9f1e
	inc (hl)			;9f21
	ld a,(hl)			;9f22
	cp 020h		;9f23
	jp c,L_9F78		;9f25
	set 0,(ix+01eh)		;9f28
	ld (hl),000h		;9f2c
	ld a,(0e04dh)		;9f2e
	inc a			;9f31
	jr z,L_9F4F		;9f32
	ld (0e04dh),a		;9f34
	jr L_9F4F		;9f37
L_9F39:
	ld a,01fh		;9f39
	ld (0e01ch),a		;9f3b
	jr L_9F78		;9f3e
L_9F40:
	ld a,01fh		;9f40
	ld (0e01ch),a		;9f42
L_9F45:
	res 0,(ix+01eh)		;9f45
	set 1,(ix+01bh)		;9f49
	jr L_9F78		;9f4d
L_9F4F:
	ld a,(ix+001h)		;9f4f   ; +0x01 Y
	ld (ix+031h),a		;9f52
	ld a,(ix+002h)		;9f55   ; +0x02 X
	ld (ix+032h),a		;9f58
	jr L_9F6D		;9f5b
L_9F5D:
	ld hl,0e01ch		;9f5d
	inc (hl)			;9f60
	ld a,(hl)			;9f61
	cp 010h		;9f62
	jr nc,L_9F45		;9f64
	ld a,(0e000h)		;9f66   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	bit 4,a		;9f69
	jr nz,L_9F40		;9f6b
L_9F6D:
	ld a,(ix+01bh)		;9f6d
	srl a		;9f70
	ld e,a			;9f72
	ld d,000h		;9f73
	call 04082h		;9f75
L_9F78:
	call 0407ch		;9f78
	call 04079h		;9f7b
	ld a,(ix+01ah)		;9f7e   ; +0x1A cuadros sin poder ser herido / tipo que sale
	or a			;9f81
	jr z,L_9F89		;9f82
	ld bc,0a28dh		;9f84
	jr L_9F8C		;9f87
L_9F89:
	ld bc,0a28fh		;9f89
L_9F8C:
	ld hl,(0e009h)		;9f8c   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld a,(ix+001h)		;9f8f   ; +0x01 Y
	ld d,a			;9f92
	add a,0f5h		;9f93
	ld (hl),a			;9f95
	inc hl			;9f96
	ld e,(ix+002h)		;9f97   ; +0x02 X
	ld (hl),e			;9f9a
	inc hl			;9f9b
	ld (hl),004h		;9f9c
	inc hl			;9f9e
	ld a,(bc)			;9f9f
	inc bc			;9fa0
	ld (hl),a			;9fa1
	inc hl			;9fa2
	ld a,d			;9fa3
	add a,0f8h		;9fa4
	ld (hl),a			;9fa6
	inc hl			;9fa7
	ld (hl),e			;9fa8
	inc hl			;9fa9
	ld (hl),008h		;9faa
	inc hl			;9fac
	ld a,(bc)			;9fad
	ld (hl),a			;9fae
	inc hl			;9faf
	ld (0e009h),hl		;9fb0   ; 0xE009 lista de sprites que se llena (b7:5384)
	ret			;9fb3
L_9FB4:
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
	call L_9FF1		;9fd3
	ret			;9fd6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9fd7..0x9ff1  (26 bytes)
DATA_9FD7:
	defb 097h,09dh,09ch,09dh,0a0h,09dh,0a4h,09dh,0efh,09eh,0a8h,09dh,0b0h,09dh,0b5h,09dh	; 9fd7  ................
	defb 0ach,09dh,0c7h,09dh,048h,09eh,08ah,09eh,007h,09eh	; 9fe7  ....H.....

; ======================================================================
; CODIGO 0x9ff1..0xa124  (307 bytes)
; ======================================================================


L_9FF1:
	ld a,(ix+01ch)		;9ff1
	rrca			;9ff4
	rrca			;9ff5
	and 002h		;9ff6
	add a,(ix+01bh)		;9ff8
	ld e,a			;9ffb
	ld d,000h		;9ffc
	call 04085h		;9ffe
L_A001:
	ret			;a001
L_A002:
	ld a,(ix+001h)		;a002   ; +0x01 Y
	add a,0f8h		;a005
	rlca			;a007
	rlca			;a008
	rlca			;a009
	rlca			;a00a
	ld h,a			;a00b
	and 00fh		;a00c
	add a,d			;a00e
	ld b,a			;a00f
	ld a,(ix+002h)		;a010   ; +0x02 X
	rlca			;a013
	rlca			;a014
	rlca			;a015
	rlca			;a016
	ld l,a			;a017
	and 00fh		;a018
	add a,e			;a01a
	ld c,a			;a01b
	ld a,e			;a01c
	ex af,af'			;a01d
	push hl			;a01e
	push bc			;a01f
	call 0407fh		;a020
	pop bc			;a023
	pop de			;a024
	ld a,(0e01dh)		;a025   ; 0xE01D objetos (bits; b7:4E90)
	bit 2,a		;a028
	jr nz,L_A030		;a02a
	ld a,010h		;a02c
	jr L_A032		;a02e
L_A030:
	ld a,015h		;a030
L_A032:
	cp (hl)			;a032
	ret c			;a033
	ex af,af'			;a034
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
	call 0407fh		;a044
	ex af,af'			;a047
	cp (hl)			;a048
	ret			;a049
L_A04A:
	bit 0,(ix-012h)		;a04a
	jr nz,L_A059		;a04e
	res 0,(ix+01bh)		;a050
	res 7,(ix+007h)		;a054   ; +0x07 estado (bit 7: ya preparado)
	ret			;a058
L_A059:
	bit 0,(ix+01bh)		;a059
	call z,L_A0A5		;a05d
	ld a,(ix+000h)		;a060   ; +0x00 tipo
	cp 002h		;a063
	jr nz,L_A09F		;a065
	ld a,(ix+01ch)		;a067
	or a			;a06a
	jr nz,L_A09F		;a06b
	ld a,(0e01dh)		;a06d   ; 0xE01D objetos (bits; b7:4E90)
	bit 0,a		;a070
	jr z,L_A09F		;a072
	ld a,(ix+002h)		;a074   ; +0x02 X
	cp 0b8h		;a077
	jr nc,L_A09F		;a079
	add a,008h		;a07b
	rrca			;a07d
	rrca			;a07e
	rrca			;a07f
	rrca			;a080
	and 00fh		;a081
	ld c,a			;a083
	ld a,(ix+001h)		;a084   ; +0x01 Y
	add a,008h		;a087
	rrca			;a089
	rrca			;a08a
	rrca			;a08b
	rrca			;a08c
	dec a			;a08d
	and 00fh		;a08e
	ld b,a			;a090
	push bc			;a091
	call 0407fh		;a092
	pop bc			;a095
	ld d,(hl)			;a096
	ld a,d			;a097
	and 01fh		;a098
	cp 016h		;a09a
	call z,L_A12C		;a09c
L_A09F:
	call 0407ch		;a09f
	jp 04079h		;a0a2
L_A0A5:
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
	ld l,a			;a0c4
	ld h,000h		;a0c5
	ld de,0a124h		;a0c7
	add hl,de			;a0ca
	ld a,(hl)			;a0cb
	inc hl			;a0cc
	ld h,(hl)			;a0cd
	ld l,a			;a0ce
	jp (hl)			;a0cf
L_A0D0:
	ld a,(ix+002h)		;a0d0   ; +0x02 X
	add a,0f0h		;a0d3
	ld (ix+002h),a		;a0d5   ; +0x02 X
	ld a,(ix+001h)		;a0d8   ; +0x01 Y
	add a,00dh		;a0db
	ld (ix+001h),a		;a0dd   ; +0x01 Y
	ld (ix+003h),00ch		;a0e0   ; +0x03 patron del sprite
	ld a,010h		;a0e4
	jp L_A19F		;a0e6
L_A0E9:
	ld a,(ix+002h)		;a0e9   ; +0x02 X
	add a,010h		;a0ec
	ld (ix+002h),a		;a0ee   ; +0x02 X
	ld a,(ix+001h)		;a0f1   ; +0x01 Y
	add a,00dh		;a0f4
	ld (ix+001h),a		;a0f6   ; +0x01 Y
	ld (ix+003h),00ch		;a0f9   ; +0x03 patron del sprite
	ld a,010h		;a0fd
	jp L_A19F		;a0ff
L_A102:
	ld a,(ix+001h)		;a102   ; +0x01 Y
	add a,015h		;a105
	ld (ix+001h),a		;a107   ; +0x01 Y
	ld (ix+003h),010h		;a10a   ; +0x03 patron del sprite
	ld a,014h		;a10e
	jp L_A19F		;a110
L_A113:
	ld a,(ix+001h)		;a113   ; +0x01 Y
	add a,0f2h		;a116
	ld (ix+001h),a		;a118   ; +0x01 Y
	ld (ix+003h),010h		;a11b   ; +0x03 patron del sprite
	ld a,014h		;a11f
	jp L_A19F		;a121

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa124..0xa12c  (8 bytes)
DATA_A124:
	defb 0d0h,0a0h,002h,0a1h,013h,0a1h,0e9h,0a0h	; a124  ........

; ======================================================================
; CODIGO 0xa12c..0xa1c0  (148 bytes)
; ======================================================================


L_A12C:
	ld a,02ah		;a12c
	exx			;a12e
	call 0404ch		;a12f
	exx			;a132
	ld (ix+01ch),001h		;a133
	ld a,d			;a137
	rlca			;a138
	rlca			;a139
	ld e,a			;a13a
	and 003h		;a13b
	inc a			;a13d
	cp 003h		;a13e
	jr z,L_A173		;a140
	push af			;a142
	ld d,a			;a143
	ld a,e			;a144
	and 0fch		;a145
	or d			;a147
	rrca			;a148
	rrca			;a149
	ld (hl),a			;a14a
	call 04076h		;a14b
	call 04010h		;a14e
	pop af			;a151
	dec a			;a152
	add a,a			;a153
	add a,a			;a154
	add a,0b2h		;a155
	ld b,a			;a157
	call 0004dh		;a158   ; BIOS WRTVRM - Writes data in VRAM
	inc b			;a15b
	ld a,b			;a15c
	inc hl			;a15d
	call 0004dh		;a15e   ; BIOS WRTVRM - Writes data in VRAM
	ld de,0001fh		;a161
	add hl,de			;a164
	inc b			;a165
	ld a,b			;a166
	call 0004dh		;a167   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;a16a
	inc b			;a16b
	ld a,b			;a16c
	call 0004dh		;a16d   ; BIOS WRTVRM - Writes data in VRAM
	jp 04019h		;a170
L_A173:
	ld (hl),001h		;a173
	ld a,(0e09dh)		;a175
	inc a			;a178
	jr z,L_A17E		;a179
	ld (0e09dh),a		;a17b
L_A17E:
	call 04076h		;a17e
	call 04010h		;a181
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
	jp 04019h		;a19c
L_A19F:
	ld e,a			;a19f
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
; DATOS sin identificar  0xa1c0..0xa1ec  (44 bytes)
DATA_A1C0:
	defb 004h,00dh,004h,007h,005h,00dh,004h,009h,004h,00fh,003h,007h,004h,00fh,006h,005h	; a1c0  ................
	defb 0fdh,006h,000h,00fh,000h,00fh,005h,005h,002h,01bh,002h,00bh,007h,01eh,003h,009h	; a1d0  ................
	defb 010h,00eh,002h,00bh,000h,00ch,000h,00fh,00dh,006h,000h,00fh	; a1e0  ............

; ======================================================================
; CODIGO 0xa1ec..0xa28d  (161 bytes)
; ======================================================================


L_A1EC:
	ld a,(ix+018h)		;a1ec   ; +0x18 dano recibido
	or a			;a1ef
	jr z,L_A24C		;a1f0
	ld b,a			;a1f2
	ld a,(0e06dh)		;a1f3
	or a			;a1f6
	jr nz,L_A21B		;a1f7
	ld a,(0e0abh)		;a1f9
	or a			;a1fc
	jr nz,L_A202		;a1fd
	inc b			;a1ff
	srl b		;a200
L_A202:
	ld a,(0e021h)		;a202   ; 0xE021 objeto 0xE021 (b7:4E85)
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
	ld a,(0e03dh)		;a212   ; 0xE03D vida (b7:4F65)
	sub b			;a215
	jr c,L_A224		;a216
	ld (0e03dh),a		;a218   ; 0xE03D vida (b7:4F65)
L_A21B:
	xor a			;a21b
	ld (ix+018h),a		;a21c   ; +0x18 dano recibido
	call 0402eh		;a21f
	jr L_A288		;a222
L_A224:
	ld a,(0e0a4h)		;a224   ; 0xE0A4 objetos 0x0C que se tienen (b7:4EB4)
	or a			;a227
	jr nz,L_A231		;a228
	ld a,001h		;a22a
	ld (0e06ch),a		;a22c   ; 0xE06C Kelesis ha muerto (b7:41D2)
	jr L_A288		;a22f
L_A231:
	dec a			;a231
	ld (0e0a4h),a		;a232   ; 0xE0A4 objetos 0x0C que se tienen (b7:4EB4)
	ld a,(0e022h)		;a235   ; 0xE022 vida maxima (b7:4F5B)
	srl a		;a238
	srl a		;a23a
	ld (0e03dh),a		;a23c   ; 0xE03D vida (b7:4F65)
	ld a,022h		;a23f
	call 0404ch		;a241   ; sonido 0x22
	call 0402eh		;a244
	call 04037h		;a247
	jr L_A288		;a24a
L_A24C:
	ld a,(ix+01ah)		;a24c   ; +0x1A cuadros sin poder ser herido / tipo que sale
	or a			;a24f
	jr z,L_A284		;a250
	dec (ix+01ah)		;a252   ; +0x1A cuadros sin poder ser herido / tipo que sale
	ld a,(0d000h)		;a255   ; 0xD000 Kelesis (objeto 0)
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
	call 04025h		;a26e
	ld hl,0e000h		;a271   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	set 4,(hl)		;a274
	or a			;a276
	ret			;a277
L_A278:
	ld a,0ffh		;a278
	ld (0e000h),a		;a27a   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	ld a,004h		;a27d
	ld (0e001h),a		;a27f   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	scf			;a282
	ret			;a283
L_A284:
	ld (ix+004h),003h		;a284   ; +0x04 color del sprite
L_A288:
	call 04025h		;a288
	or a			;a28b
	ret			;a28c

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa28d..0xa291  (4 bytes)
DATA_A28D:
	defb 006h,004h,009h,005h	; a28d

; ======================================================================
; CODIGO 0xa291..0xa4a3  (530 bytes)
; ======================================================================


L_A291:
	bit 7,(ix+007h)		;a291   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_A477		;a295
	ld a,(ix+001h)		;a298   ; +0x01 Y
	cp 0c0h		;a29b
	jp nc,L_A4DE		;a29d
	call L_A1EC		;a2a0
	bit 7,(ix+01eh)		;a2a3
	jp nz,L_A437		;a2a7
	ld a,(0e000h)		;a2aa   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	bit 4,a		;a2ad
	jr nz,L_A2CA		;a2af
	bit 0,(ix+01dh)		;a2b1
	jp nz,L_A428		;a2b5
	ld hl,0e01ch		;a2b8
	inc (hl)			;a2bb
	ld a,(hl)			;a2bc
	cp 020h		;a2bd
	jr c,L_A2CF		;a2bf
	set 7,(ix+01eh)		;a2c1
	ld (hl),000h		;a2c5
	jp L_A428		;a2c7
L_A2CA:
	ld a,01fh		;a2ca
	ld (0e01ch),a		;a2cc
L_A2CF:
	ld a,(0e001h)		;a2cf   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	cp 004h		;a2d2
	jp z,L_A39E		;a2d4
	ld e,a			;a2d7
	ld d,000h		;a2d8
	ld hl,0a4a3h		;a2da
	add hl,de			;a2dd
	ld e,(hl)			;a2de
	call 0402bh		;a2df
	ld e,(ix+00bh)		;a2e2   ; +0x0B velocidad Y (baja)
	ld d,(ix+00ah)		;a2e5   ; +0x0A velocidad Y (alta)
	ld a,d			;a2e8
	or e			;a2e9
	jr z,L_A33F		;a2ea
	ld l,(ix+005h)		;a2ec   ; +0x05 fraccion de la Y
	ld h,(ix+001h)		;a2ef   ; +0x01 Y
	add hl,de			;a2f2
	ld a,h			;a2f3
	cp 0c0h		;a2f4
	jp nc,L_A4DE		;a2f6
	cp 040h		;a2f9
	jr c,L_A33F		;a2fb
	exx			;a2fd
	ld h,a			;a2fe
	ld l,(ix+002h)		;a2ff   ; +0x02 X
	call 04010h		;a302
	exx			;a305
	bit 7,d		;a306
	exx			;a308
	jr nz,L_A30F		;a309
	ld a,h			;a30b
	add a,00fh		;a30c
	ld h,a			;a30e
L_A30F:
	call L_A4C4		;a30f
	ld a,(00006h)		;a312
	ld c,a			;a315
	call 00050h		;a316   ; BIOS SETRD - Enables VDP to read
	in a,(c)		;a319
	add a,080h		;a31b
	cp 004h		;a31d
	jr c,L_A33F		;a31f
	in a,(c)		;a321
	add a,080h		;a323
	cp 004h		;a325
	jr c,L_A33F		;a327
	ld a,(ix+002h)		;a329   ; +0x02 X
	and 007h		;a32c
	jr z,L_A338		;a32e
	in a,(c)		;a330
	add a,080h		;a332
	cp 004h		;a334
	jr c,L_A33F		;a336
L_A338:
	exx			;a338
	ld (ix+001h),h		;a339   ; +0x01 Y
	ld (ix+005h),l		;a33c   ; +0x05 fraccion de la Y
L_A33F:
	ld e,(ix+00dh)		;a33f   ; +0x0D velocidad X (baja)
	ld d,(ix+00ch)		;a342   ; +0x0C velocidad X (alta)
	ld a,d			;a345
	or e			;a346
	jr z,L_A39E		;a347
	ld l,(ix+006h)		;a349   ; +0x06 fraccion de la X
	ld h,(ix+002h)		;a34c   ; +0x02 X
	add hl,de			;a34f
	ld a,h			;a350
	exx			;a351
	ld l,a			;a352
	ld h,(ix+001h)		;a353   ; +0x01 Y
	call 04010h		;a356
	exx			;a359
	bit 7,d		;a35a
	exx			;a35c
	jr nz,L_A363		;a35d
	ld a,l			;a35f
	add a,00fh		;a360
	ld l,a			;a362
L_A363:
	call L_A4C4		;a363
	ld a,(00006h)		;a366
	ld c,a			;a369
	call 00050h		;a36a   ; BIOS SETRD - Enables VDP to read
	in a,(c)		;a36d
	add a,080h		;a36f
	cp 004h		;a371
	jr c,L_A39E		;a373
	ld de,00020h		;a375
	add hl,de			;a378
	call 00050h		;a379   ; BIOS SETRD - Enables VDP to read
	in a,(c)		;a37c
	add a,080h		;a37e
	cp 004h		;a380
	jr c,L_A39E		;a382
	ld a,(ix+001h)		;a384   ; +0x01 Y
	and 007h		;a387
	jr z,L_A397		;a389
	add hl,de			;a38b
	call 00050h		;a38c   ; BIOS SETRD - Enables VDP to read
	in a,(c)		;a38f
	add a,080h		;a391
	cp 004h		;a393
	jr c,L_A39E		;a395
L_A397:
	exx			;a397
	ld (ix+002h),h		;a398   ; +0x02 X
	ld (ix+006h),l		;a39b   ; +0x06 fraccion de la X
L_A39E:
	call 04019h		;a39e
	dec (ix+00eh)		;a3a1   ; +0x0E cuenta de la animacion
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
	ld a,(ix+01eh)		;a3ba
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
	ld e,a			;a3d3
	ld d,000h		;a3d4
	ld hl,0a4ach		;a3d6
	add hl,de			;a3d9
	ex de,hl			;a3da
L_A3DB:
	ld hl,(0e009h)		;a3db   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld b,(ix+001h)		;a3de   ; +0x01 Y
	ld c,(ix+002h)		;a3e1   ; +0x02 X
	ld a,b			;a3e4
	add a,0f0h		;a3e5
	ld (hl),a			;a3e7
	inc hl			;a3e8
	ld (hl),c			;a3e9
	inc hl			;a3ea
	ld a,(de)			;a3eb
	inc de			;a3ec
	ld (hl),a			;a3ed
	inc hl			;a3ee
	ex af,af'			;a3ef
	ld a,(ix+004h)		;a3f0   ; +0x04 color del sprite
	ld (hl),a			;a3f3
	ex af,af'			;a3f4
	inc hl			;a3f5
	ld a,b			;a3f6
	add a,0f8h		;a3f7
	ld (hl),a			;a3f9
	inc hl			;a3fa
	ld (hl),c			;a3fb
	inc hl			;a3fc
	ld a,(de)			;a3fd
	inc de			;a3fe
	ld (hl),a			;a3ff
	inc hl			;a400
	ld (hl),009h		;a401
	inc hl			;a403
	ld a,b			;a404
	add a,0fch		;a405
	ld (hl),a			;a407
	inc hl			;a408
	ld (hl),c			;a409
	inc hl			;a40a
	ld a,(de)			;a40b
	inc de			;a40c
	ld (hl),a			;a40d
	inc hl			;a40e
	ld (hl),005h		;a40f
	inc hl			;a411
	ld a,b			;a412
	add a,002h		;a413
	ld (hl),a			;a415
	inc hl			;a416
	ld (hl),c			;a417
	inc hl			;a418
	ld a,(de)			;a419
	ld (hl),a			;a41a
	inc hl			;a41b
	ld (hl),007h		;a41c
	inc hl			;a41e
	ld (0e009h),hl		;a41f   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld a,018h		;a422
	call L_A19F		;a424
	ret			;a427
L_A428:
	ld a,027h		;a428
	call 0404ch		;a42a   ; sonido 0x27
	ld (ix+01dh),000h		;a42d
	ld (ix+01eh),0c3h		;a431
	jr L_A455		;a435
L_A437:
	bit 6,(ix+01eh)		;a437
	jr nz,L_A455		;a43b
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
L_A455:
	ld a,(ix+01eh)		;a455
	dec a			;a458
	ld b,a			;a459
	and 00fh		;a45a
	jr z,L_A464		;a45c
	ld (ix+01eh),b		;a45e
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
L_A477:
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
; DATOS sin identificar  0xa4a3..0xa4c4  (33 bytes)
DATA_A4A3:
	defb 006h,008h,00ah,004h,000h,00ch,002h,000h,00eh,000h,004h,00ch,010h,000h,004h,00ch	; a4a3  ................
	defb 014h,000h,008h,00ch,018h,000h,008h,00ch,01ch,000h,020h,024h,028h,000h,02ch,030h	; a4b3  .......... $(.,0
	defb 034h	; a4c3

; ======================================================================
; CODIGO 0xa4c4..0xa725  (609 bytes)
; ======================================================================


L_A4C4:
	srl h		;a4c4
	srl h		;a4c6
	srl h		;a4c8
	srl l		;a4ca
	srl l		;a4cc
	srl l		;a4ce
	ld c,l			;a4d0
	ld b,h			;a4d1
	ld hl,037e0h		;a4d2
	ld de,00020h		;a4d5
	inc b			;a4d8
L_A4D9:
	add hl,de			;a4d9
	djnz L_A4D9		;a4da
	add hl,bc			;a4dc
	ret			;a4dd
L_A4DE:
	pop bc			;a4de
	pop bc			;a4df
	ld a,(0e01eh)		;a4e0   ; 0xE01E jefes vencidos (b7:593D)
	cp 0ffh		;a4e3
	jp nz,L_A4ED		;a4e5
	ld a,0c0h		;a4e8
	jp 04049h		;a4ea   ; b6 funcion 0x00
L_A4ED:
	call 04055h		;a4ed
	call 04052h		;a4f0
	ld hl,03b00h		;a4f3
	ld a,0d0h		;a4f6
	call 0004dh		;a4f8   ; BIOS WRTVRM - Writes data in VRAM
	call 04040h		;a4fb
	xor a			;a4fe
	ld (0e00bh),a		;a4ff   ; 0xE00B bytes de sprites a volcar (b7:527E)
	ld (0e06ah),a		;a502
	ld a,022h		;a505
	call 04046h		;a507   ; b1 funcion 0x02
	ld a,060h		;a50a
	call 04046h		;a50c   ; b3 funcion 0x00
	ld hl,0e04ah		;a50f
	ld ix,0d000h		;a512   ; 0xD000 Kelesis (objeto 0)
	ld a,(hl)			;a516
	ld (ix+002h),a		;a517   ; +0x02 X
	inc hl			;a51a
	ld a,(hl)			;a51b
	ld (ix+001h),a		;a51c   ; +0x01 Y
	ld (ix+000h),001h		;a51f   ; +0x00 tipo
	call 0403dh		;a523
	ld a,040h		;a526
	call 04046h		;a528   ; b2 funcion 0x00
	jp 0403ah		;a52b
L_A52E:
	ld ix,0d000h		;a52e   ; 0xD000 Kelesis (objeto 0)
	ld l,(ix+002h)		;a532   ; +0x02 X
	ld h,(ix+001h)		;a535   ; +0x01 Y
	call L_A4C4		;a538
	call 04010h		;a53b
	ld a,(00006h)		;a53e
	ld c,a			;a541
	call 00050h		;a542   ; BIOS SETRD - Enables VDP to read
	in a,(c)		;a545
	add a,080h		;a547
	cp 004h		;a549
	jr c,L_A566		;a54b
	in a,(c)		;a54d
	add a,080h		;a54f
	cp 004h		;a551
	jr c,L_A566		;a553
	ld a,(ix+002h)		;a555   ; +0x02 X
	and 007h		;a558
	jp z,04019h		;a55a
	in a,(c)		;a55d
	add a,080h		;a55f
	cp 004h		;a561
	jp nc,04019h		;a563
L_A566:
	ld a,(ix+001h)		;a566   ; +0x01 Y
	and 0f8h		;a569
	add a,008h		;a56b
	ld (ix+001h),a		;a56d   ; +0x01 Y
	jp 04019h		;a570
L_A573:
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
	ld (hl),a			;a597
	inc hl			;a598
	ld (hl),b			;a599
	inc hl			;a59a
	ld (hl),038h		;a59b
	inc hl			;a59d
	ld (hl),00fh		;a59e
	inc hl			;a5a0
	ld (0e009h),hl		;a5a1   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld a,01ch		;a5a4
	call L_A19F		;a5a6
	ret			;a5a9
L_A5AA:
	bit 7,(ix+007h)		;a5aa   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_A6EF		;a5ae
	bit 1,(ix+01bh)		;a5b1
	jr z,L_A5C0		;a5b5
	res 1,(ix+01bh)		;a5b7
	call L_9FF1		;a5bb
	jr L_A5C0		;a5be
L_A5C0:
	ld a,(0e0a0h)		;a5c0
	cp 002h		;a5c3
	jr c,L_A604		;a5c5
	jr nz,L_A5E5		;a5c7
	ld a,0ffh		;a5c9
	ld (0e000h),a		;a5cb   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	ld hl,0e0aah		;a5ce
	dec (hl)			;a5d1
	jr nz,L_A5FD		;a5d2
	ld a,003h		;a5d4
	ld (0e0a0h),a		;a5d6
	ld a,01eh		;a5d9
	call 0404ch		;a5db   ; sonido 0x1E
	ld a,0e0h		;a5de
	ld (0e0aah),a		;a5e0
	jr L_A5FD		;a5e3
L_A5E5:
	cp 004h		;a5e5
	jr z,L_A5F6		;a5e7
	ld hl,0e0aah		;a5e9
	dec (hl)			;a5ec
	jr nz,L_A5FD		;a5ed
	ld a,004h		;a5ef
	ld (0e0a0h),a		;a5f1
	jr L_A5FD		;a5f4
L_A5F6:
	ld a,005h		;a5f6
	ld (0e001h),a		;a5f8   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	jr L_A607		;a5fb
L_A5FD:
	ld a,004h		;a5fd
	ld (0e001h),a		;a5ff   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	jr L_A607		;a602
L_A604:
	call L_A1EC		;a604
L_A607:
	bit 0,(ix+01eh)		;a607
	jp nz,L_9F5D		;a60b
	ld a,(0e001h)		;a60e   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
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
	ld e,a			;a62b
	ld d,000h		;a62c
	ld hl,0a776h		;a62e
	jr L_A640		;a631
L_A633:
	ex af,af'			;a633
	add a,a			;a634
	add a,a			;a635
	add a,a			;a636
	add a,(ix+01dh)		;a637
	ld d,000h		;a63a
	ld e,a			;a63c
	ld hl,0a72eh		;a63d
L_A640:
	add hl,de			;a640
	ld a,(hl)			;a641
	cp 001h		;a642
	jr z,L_A657		;a644
	cp 002h		;a646
	jr z,L_A64F		;a648
	ld (ix+01bh),a		;a64a
	jr L_A657		;a64d
L_A64F:
	ld a,(ix+01bh)		;a64f
	xor 004h		;a652
	ld (ix+01bh),a		;a654
L_A657:
	ld a,(0e001h)		;a657   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	ld e,a			;a65a
	ld d,000h		;a65b
	ld hl,0a725h		;a65d
	add hl,de			;a660
	ld e,(hl)			;a661
	call 0402bh		;a662
	ld l,(ix+005h)		;a665   ; +0x05 fraccion de la Y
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
	jp z,L_A4DE		;a67d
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
	ld l,(ix+006h)		;a693   ; +0x06 fraccion de la X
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
	ld a,(ix+01bh)		;a6b9
	srl a		;a6bc
	srl a		;a6be
	ld e,a			;a6c0
	ld d,000h		;a6c1
	ld hl,0a77fh		;a6c3
	add hl,de			;a6c6
	ld a,(hl)			;a6c7
	ld (0e015h),a		;a6c8
	ld a,(0e001h)		;a6cb   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	cp 004h		;a6ce
	jr z,L_A6E3		;a6d0
	inc (ix+01ch)		;a6d2
	ld a,(ix+01ch)		;a6d5
	and 007h		;a6d8
	call z,L_9FF1		;a6da
	ld a,(ix+01bh)		;a6dd
	call L_A19F		;a6e0
L_A6E3:
	ld a,(0e001h)		;a6e3   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	ld (ix+01dh),a		;a6e6
	call 04079h		;a6e9
	jp L_9F17		;a6ec
L_A6EF:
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
	call L_9FF1		;a71a
	set 7,(ix+007h)		;a71d   ; +0x07 estado (bit 7: ya preparado)
	call L_A19F		;a721
	ret			;a724

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa725..0xa783  (94 bytes)
DATA_A725:
	defb 006h,008h,00ah,004h,000h,00ch,002h,000h,00eh,001h,008h,008h,000h,000h,008h,000h	; a725  ................
	defb 000h,008h,001h,008h,008h,008h,008h,008h,008h,008h,008h,001h,008h,004h,004h,002h	; a735  ................
	defb 004h,000h,000h,000h,001h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h	; a745  ................
	defb 001h,004h,004h,004h,004h,004h,001h,004h,004h,000h,000h,002h,000h,000h,00ch,001h	; a755  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,001h,002h,004h,004h,00ch,004h,004h,00ch	; a765  ................
	defb 00ch,002h,008h,004h,000h,001h,004h,00ch,00ch,001h,003h,005h,001h,007h	; a775  ..............

; ======================================================================
; CODIGO 0xa783..0xa7fc  (121 bytes)
; ======================================================================


L_A783:
	jp L_A04A		;a783
L_A786:
	bit 7,(ix+007h)		;a786   ; +0x07 estado (bit 7: ya preparado)
	jp z,L_AB7B		;a78a
	xor a			;a78d
	ld (0e052h),a		;a78e
	call L_A1EC		;a791
	jr nc,L_A7C3		;a794
	call 04025h		;a796
	ld a,0ffh		;a799
	ld (0e000h),a		;a79b   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	ld a,(0e001h)		;a79e   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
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
	bit 7,(ix+01eh)		;a7c3
	jp nz,L_AAF3		;a7c7
	ld a,(0e000h)		;a7ca   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	bit 4,a		;a7cd
	jr nz,L_A7EA		;a7cf
	bit 0,(ix+01dh)		;a7d1
	jp nz,L_AAE4		;a7d5
	ld hl,0e01ch		;a7d8
	inc (hl)			;a7db
	ld a,(hl)			;a7dc
	cp 020h		;a7dd
	jr c,L_A7EF		;a7df
	set 7,(ix+01eh)		;a7e1
	ld (hl),000h		;a7e5
	jp L_AAE4		;a7e7
L_A7EA:
	ld a,01fh		;a7ea
	ld (0e01ch),a		;a7ec
L_A7EF:
	ld (ix+024h),000h		;a7ef
	ld a,(0e001h)		;a7f3   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	ld hl,0a7fch		;a7f6
	jp 0401fh		;a7f9

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa7fc..0xa80e  (18 bytes)
DATA_A7FC:
	defb 05ah,0a8h,00eh,0a8h,00eh,0a8h,05ah,0a8h,05eh,0a8h,05eh,0a8h,05ah,0a8h,039h,0a8h	; a7fc  Z.....Z.^.^.Z.9.
	defb 039h,0a8h	; a80c

; ======================================================================
; CODIGO 0xa80e..0xa942  (308 bytes)
; ======================================================================


L_A80E:
	ld a,(ix+00dh)		;a80e   ; +0x0D velocidad X (baja)
	or a			;a811
	ld l,a			;a812
	jr nz,L_A81C		;a813
	ld a,(ix+00ch)		;a815   ; +0x0C velocidad X (alta)
	cp 0feh		;a818
	jr z,L_A881		;a81a
L_A81C:
	ld h,(ix+00ch)		;a81c   ; +0x0C velocidad X (alta)
	ld e,(ix+017h)		;a81f   ; +0x17 aceleracion X
	ld d,000h		;a822
	or a			;a824
	sbc hl,de		;a825
	ld a,h			;a827
	cp 0fdh		;a828
	jr nz,L_A830		;a82a
	ld l,000h		;a82c
	ld h,0feh		;a82e
L_A830:
	ld (ix+00dh),l		;a830   ; +0x0D velocidad X (baja)
	ld (ix+00ch),h		;a833   ; +0x0C velocidad X (alta)
	ex de,hl			;a836
	jr L_A887		;a837
L_A839:
	ld a,(ix+00ch)		;a839   ; +0x0C velocidad X (alta)
	cp 002h		;a83c
	jr z,L_A881		;a83e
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
	jr L_A887		;a858
L_A85A:
	ld (ix+024h),001h		;a85a
L_A85E:
	ld l,(ix+00dh)		;a85e   ; +0x0D velocidad X (baja)
	ld h,(ix+00ch)		;a861   ; +0x0C velocidad X (alta)
	ld a,h			;a864
	or l			;a865
	jp z,L_A8EE		;a866
	ld e,(ix+017h)		;a869   ; +0x17 aceleracion X
	ld d,000h		;a86c
	bit 7,h		;a86e
	jr nz,L_A877		;a870
	or a			;a872
	sbc hl,de		;a873
	jr L_A878		;a875
L_A877:
	add hl,de			;a877
L_A878:
	ld (ix+00dh),l		;a878   ; +0x0D velocidad X (baja)
	ld (ix+00ch),h		;a87b   ; +0x0C velocidad X (alta)
	ex de,hl			;a87e
	jr L_A887		;a87f
L_A881:
	ld e,(ix+00dh)		;a881   ; +0x0D velocidad X (baja)
	ld d,(ix+00ch)		;a884   ; +0x0C velocidad X (alta)
L_A887:
	ld l,(ix+006h)		;a887   ; +0x06 fraccion de la X
	ld h,(ix+002h)		;a88a   ; +0x02 X
	add hl,de			;a88d
	push hl			;a88e
	ld l,h			;a88f
	ld a,(ix+001h)		;a890   ; +0x01 Y
	bit 7,(ix+00ch)		;a893   ; +0x0C velocidad X (alta)
	jr nz,L_A8BF		;a897
	add a,0f0h		;a899
	ld h,a			;a89b
	ld a,l			;a89c
	add a,00fh		;a89d
	ld l,a			;a89f
	call L_AC72		;a8a0
	jr nc,L_A8AE		;a8a3
	pop hl			;a8a5
	ld l,000h		;a8a6
	ld a,h			;a8a8
	and 0f8h		;a8a9
	ld h,a			;a8ab
	jr L_A8D9		;a8ac
L_A8AE:
	pop hl			;a8ae
	ld a,h			;a8af
	cp 061h		;a8b0
	jr c,L_A8D9		;a8b2
	ld h,060h		;a8b4
	ld l,000h		;a8b6
	ld a,001h		;a8b8
	ld (0e052h),a		;a8ba
	jr L_A8D9		;a8bd
L_A8BF:
	add a,0f0h		;a8bf
	ld h,a			;a8c1
	call L_AC72		;a8c2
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
	ld a,h			;a8d9
	cp 0c0h		;a8da
	jr nc,L_A8E6		;a8dc
	ld (ix+006h),l		;a8de   ; +0x06 fraccion de la X
	ld (ix+002h),h		;a8e1   ; +0x02 X
	jr L_A8EE		;a8e4
L_A8E6:
	ld a,(0e05ah)		;a8e6   ; 0xE05A grupo de graficos (b7:499F)
	cp 004h		;a8e9
	jp nz,L_A4DE		;a8eb
L_A8EE:
	ld a,(ix+01fh)		;a8ee
	or a			;a8f1
	jp nz,L_A9AD		;a8f2
	ld a,(ix+002h)		;a8f5   ; +0x02 X
	ld l,a			;a8f8
	and 006h		;a8f9
	jp nz,L_A936		;a8fb
	ld a,(ix+001h)		;a8fe   ; +0x01 Y
	add a,010h		;a901
	ld h,a			;a903
	call L_A4C4		;a904
	call 04010h		;a907
	call 00050h		;a90a   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;a90d
	ld c,a			;a910
	ex (sp),hl			;a911
	ex (sp),hl			;a912
	in a,(c)		;a913
	add a,080h		;a915
	cp 004h		;a917
	jr c,L_A936		;a919
	ex (sp),hl			;a91b
	ex (sp),hl			;a91c
	in a,(c)		;a91d
	add a,080h		;a91f
	cp 004h		;a921
	jr c,L_A936		;a923
	call 04019h		;a925
	ld (ix+01fh),001h		;a928
	xor a			;a92c
	ld (ix+00ah),a		;a92d   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;a930   ; +0x0B velocidad Y (baja)
	jp L_AA83		;a933
L_A936:
	call 04019h		;a936
	ld a,(0e001h)		;a939   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	ld hl,0a942h		;a93c
	jp 0401fh		;a93f

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa942..0xa954  (18 bytes)
DATA_A942:
	defb 083h,0aah,083h,0aah,054h,0a9h,083h,0aah,083h,0aah,054h,0a9h,083h,0aah,083h,0aah	; a942  ....T.....T.....
	defb 054h,0a9h	; a952

; ======================================================================
; CODIGO 0xa954..0xabc0  (620 bytes)
; ======================================================================


L_A954:
	ld l,(ix+002h)		;a954   ; +0x02 X
	ld a,(ix+001h)		;a957   ; +0x01 Y
	add a,0e8h		;a95a
	ld h,a			;a95c
	call L_A4C4		;a95d
	call 04010h		;a960
	call 00050h		;a963   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;a966
	ld c,a			;a969
	ex (sp),hl			;a96a
	ex (sp),hl			;a96b
	in a,(c)		;a96c
	add a,080h		;a96e
	cp 004h		;a970
	jr c,L_A98F		;a972
	ex (sp),hl			;a974
	ex (sp),hl			;a975
	in a,(c)		;a976
	add a,080h		;a978
	cp 004h		;a97a
	jr c,L_A98F		;a97c
	ld a,(ix+002h)		;a97e   ; +0x02 X
	and 006h		;a981
	jr z,L_A995		;a983
	ex (sp),hl			;a985
	ex (sp),hl			;a986
	in a,(c)		;a987
	add a,080h		;a989
	cp 004h		;a98b
	jr nc,L_A995		;a98d
L_A98F:
	call 04019h		;a98f
	jp L_AA83		;a992
L_A995:
	call 04019h		;a995
	ld a,026h		;a998
	call 0404ch		;a99a   ; sonido 0x26
	ld hl,0fc70h		;a99d
	ld (ix+00bh),l		;a9a0   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),h		;a9a3   ; +0x0A velocidad Y (alta)
	ld (ix+01fh),001h		;a9a6
	jp L_AA83		;a9aa
L_A9AD:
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
	jr L_A9D4		;a9cc
L_A9CE:
	ld e,(ix+00bh)		;a9ce   ; +0x0B velocidad Y (baja)
	ld d,(ix+00ah)		;a9d1   ; +0x0A velocidad Y (alta)
L_A9D4:
	ld l,(ix+005h)		;a9d4   ; +0x05 fraccion de la Y
	ld h,(ix+001h)		;a9d7   ; +0x01 Y
	add hl,de			;a9da
	push hl			;a9db
	ld l,(ix+002h)		;a9dc   ; +0x02 X
	bit 7,d		;a9df
	jr nz,L_AA2D		;a9e1
	ld a,h			;a9e3
	add a,00fh		;a9e4
	ld h,a			;a9e6
	call L_A4C4		;a9e7
	call 04010h		;a9ea
	call 00050h		;a9ed   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;a9f0
	ld c,a			;a9f3
	ex (sp),hl			;a9f4
	ex (sp),hl			;a9f5
	in a,(c)		;a9f6
	add a,080h		;a9f8
	cp 004h		;a9fa
	jr c,L_AA19		;a9fc
	ex (sp),hl			;a9fe
	ex (sp),hl			;a9ff
	in a,(c)		;aa00
	add a,080h		;aa02
	cp 004h		;aa04
	jr c,L_AA19		;aa06
	ld a,(ix+002h)		;aa08   ; +0x02 X
	and 006h		;aa0b
	jr z,L_AA79		;aa0d
	ex (sp),hl			;aa0f
	ex (sp),hl			;aa10
	in a,(c)		;aa11
	add a,080h		;aa13
	cp 004h		;aa15
	jr nc,L_AA79		;aa17
L_AA19:
	call 04019h		;aa19
	ld (ix+01fh),000h		;aa1c
	pop hl			;aa20
	ld a,h			;aa21
	and 0f0h		;aa22
	ld (ix+001h),a		;aa24   ; +0x01 Y
	ld (ix+005h),000h		;aa27   ; +0x05 fraccion de la Y
	jr L_AA83		;aa2b
L_AA2D:
	ld a,h			;aa2d
	ld a,h			;aa2e
	add a,0f0h		;aa2f
	ld h,a			;aa31
	call L_A4C4		;aa32
	call 04010h		;aa35
	call 00050h		;aa38   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;aa3b
	ld c,a			;aa3e
	ex (sp),hl			;aa3f
	ex (sp),hl			;aa40
	in a,(c)		;aa41
	add a,080h		;aa43
	cp 004h		;aa45
	jr c,L_AA64		;aa47
	ex (sp),hl			;aa49
	ex (sp),hl			;aa4a
	in a,(c)		;aa4b
	add a,080h		;aa4d
	cp 004h		;aa4f
	jr c,L_AA64		;aa51
	ld a,(ix+002h)		;aa53   ; +0x02 X
	and 006h		;aa56
	jr z,L_AA79		;aa58
	ex (sp),hl			;aa5a
	ex (sp),hl			;aa5b
	in a,(c)		;aa5c
	add a,080h		;aa5e
	cp 004h		;aa60
	jr nc,L_AA79		;aa62
L_AA64:
	call 04019h		;aa64
	pop hl			;aa67
	ld a,h			;aa68
	and 0f0h		;aa69
	add a,010h		;aa6b
	ld (ix+001h),a		;aa6d   ; +0x01 Y
	xor a			;aa70
	ld (ix+00ah),a		;aa71   ; +0x0A velocidad Y (alta)
	ld (ix+00bh),a		;aa74   ; +0x0B velocidad Y (baja)
	jr L_AA83		;aa77
L_AA79:
	call 04019h		;aa79
	pop hl			;aa7c
	ld (ix+001h),h		;aa7d   ; +0x01 Y
	ld (ix+005h),l		;aa80   ; +0x05 fraccion de la Y
L_AA83:
	ld a,(ix+024h)		;aa83
	or a			;aa86
	jr nz,L_AAC9		;aa87
	bit 7,(ix+01eh)		;aa89
	jr z,L_AAA1		;aa8d
	bit 6,(ix+01eh)		;aa8f
	jr z,L_AA9B		;aa93
	ld de,0abd0h		;aa95
	jp L_A3DB		;aa98
L_AA9B:
	ld de,0abd4h		;aa9b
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
	ld e,a			;aabe
	ld d,000h		;aabf
	ld hl,0abc0h		;aac1
	add hl,de			;aac4
	ex de,hl			;aac5
	jp L_A3DB		;aac6
L_AAC9:
	bit 7,(ix+01eh)		;aac9
	jr z,L_AADF		;aacd
	bit 6,(ix+01eh)		;aacf
	jr z,L_AADA		;aad3
	ld de,0abdch		;aad5
	jr L_AB33		;aad8
L_AADA:
	ld de,0abe0h		;aada
	jr L_AB33		;aadd
L_AADF:
	ld de,0abd8h		;aadf
	jr L_AB33		;aae2
L_AAE4:
	ld a,027h		;aae4
	call 0404ch		;aae6   ; sonido 0x27
	ld (ix+01dh),000h		;aae9
	ld (ix+01eh),0c7h		;aaed
	jr L_AB11		;aaf1
L_AAF3:
	bit 6,(ix+01eh)		;aaf3
	jr nz,L_AB11		;aaf7
	ld hl,0e01ch		;aaf9
	ld a,(0e000h)		;aafc   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	bit 4,a		;aaff
	jr nz,L_AB0A		;ab01
	inc (hl)			;ab03
	ld a,(hl)			;ab04
	cp 010h		;ab05
	jp c,L_A85E		;ab07
L_AB0A:
	ld (hl),000h		;ab0a
	ld a,0e7h		;ab0c
	ld (ix+01eh),a		;ab0e
L_AB11:
	ld a,(ix+01eh)		;ab11
	dec a			;ab14
	ld b,a			;ab15
	and 00fh		;ab16
	jr z,L_AB20		;ab18
	ld (ix+01eh),b		;ab1a
	jp L_A85E		;ab1d
L_AB20:
	bit 5,b		;ab20
	jr nz,L_AB2C		;ab22
	ld a,080h		;ab24
	ld (ix+01eh),a		;ab26
	jp L_A85E		;ab29
L_AB2C:
	xor a			;ab2c
	ld (ix+01eh),a		;ab2d
	jp L_A85E		;ab30
L_AB33:
	ld hl,(0e009h)		;ab33   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld b,(ix+001h)		;ab36   ; +0x01 Y
	ld c,(ix+002h)		;ab39   ; +0x02 X
	ld a,b			;ab3c
	add a,0f6h		;ab3d
	ld (hl),a			;ab3f
	inc hl			;ab40
	ld (hl),c			;ab41
	inc hl			;ab42
	ld a,(de)			;ab43
	inc de			;ab44
	ld (hl),a			;ab45
	inc hl			;ab46
	ld (hl),003h		;ab47
	inc hl			;ab49
	ld a,b			;ab4a
	add a,0feh		;ab4b
	ld (hl),a			;ab4d
	inc hl			;ab4e
	ld (hl),c			;ab4f
	inc hl			;ab50
	ld a,(de)			;ab51
	inc de			;ab52
	ld (hl),a			;ab53
	inc hl			;ab54
	ld (hl),009h		;ab55
	inc hl			;ab57
	ld a,b			;ab58
	add a,005h		;ab59
	ld (hl),a			;ab5b
	inc hl			;ab5c
	ld (hl),c			;ab5d
	inc hl			;ab5e
	ld a,(de)			;ab5f
	inc de			;ab60
	ld (hl),a			;ab61
	inc hl			;ab62
	ld (hl),005h		;ab63
	inc hl			;ab65
	ld a,b			;ab66
	add a,009h		;ab67
	ld (hl),a			;ab69
	inc hl			;ab6a
	ld (hl),c			;ab6b
	inc hl			;ab6c
	ld a,(de)			;ab6d
	ld (hl),a			;ab6e
	inc hl			;ab6f
	ld (hl),007h		;ab70
	inc hl			;ab72
	ld (0e009h),hl		;ab73   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld a,020h		;ab76
	jp L_A19F		;ab78
L_AB7B:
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
; DATOS sin identificar  0xabc0..0xac1b  (91 bytes)
DATA_ABC0:
	defb 000h,004h,00ch,014h,000h,004h,00ch,018h,000h,008h,010h,01ch,000h,008h,010h,020h	; abc0  ...............
	defb 000h,024h,028h,02ch,000h,030h,034h,038h,000h,004h,040h,044h,000h,024h,048h,04ch	; abd0  .$(,.048..@D.$HL
	defb 000h,050h,054h,058h,0c1h,0c1h,0cdh,055h,040h,0cdh,052h,040h,021h,000h,03bh,03eh	; abe0  .PTX...U@.R@!..>
	defb 0d0h,0cdh,04dh,000h,0cdh,040h,040h,03eh,022h,0cdh,046h,040h,03eh,060h,0cdh,046h	; abf0  ..M..@@>".F@>`.F
	defb 040h,021h,04ah,0e0h,0ddh,021h,000h,0d0h,07eh,0ddh,077h,002h,023h,07eh,0ddh,077h	; ac00  @!J..!..~.w.#~.w
	defb 001h,0ddh,036h,000h,001h,0cdh,03dh,040h,0c3h,03ah,040h	; ac10  ..6...=@.:@

; ======================================================================
; CODIGO 0xac1b..0xad8f  (372 bytes)
; ======================================================================


L_AC1B:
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
	call L_AC5A		;ac41
	ld a,024h		;ac44
	jp L_A19F		;ac46
L_AC49:
	ld a,h			;ac49
	add a,00eh		;ac4a
	ld b,a			;ac4c
	ld a,l			;ac4d
	add a,0f8h		;ac4e
	ld c,05ch		;ac50
	call L_AC5A		;ac52
	ld a,028h		;ac55
	jp L_A19F		;ac57
L_AC5A:
	ld hl,(0e009h)		;ac5a   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld (hl),a			;ac5d
	inc hl			;ac5e
	ld (hl),b			;ac5f
	inc hl			;ac60
	ld (hl),c			;ac61
	inc hl			;ac62
	ld (hl),00fh		;ac63
	inc hl			;ac65
	ld (0e009h),hl		;ac66   ; 0xE009 lista de sprites que se llena (b7:5384)
	ld (ix+002h),b		;ac69   ; +0x02 X
	add a,010h		;ac6c
	ld (ix+001h),a		;ac6e   ; +0x01 Y
	ret			;ac71
L_AC72:
	call L_A4C4		;ac72
	call 04010h		;ac75
	ld de,00020h		;ac78
	ld b,004h		;ac7b
	ld a,(00006h)		;ac7d
	ld c,a			;ac80
L_AC81:
	call 00050h		;ac81   ; BIOS SETRD - Enables VDP to read
	ex (sp),hl			;ac84
	ex (sp),hl			;ac85
	in a,(c)		;ac86
	add a,080h		;ac88
	cp 004h		;ac8a
	jr c,L_ACA8		;ac8c
	add hl,de			;ac8e
	djnz L_AC81		;ac8f
	ld a,(ix+001h)		;ac91   ; +0x01 Y
	and 006h		;ac94
	jr z,L_ACA3		;ac96
	call 00050h		;ac98   ; BIOS SETRD - Enables VDP to read
	in a,(c)		;ac9b
	add a,080h		;ac9d
	cp 004h		;ac9f
	jr c,L_ACA8		;aca1
L_ACA3:
	call 04019h		;aca3
	or a			;aca6
	ret			;aca7
L_ACA8:
	call 04019h		;aca8
	scf			;acab
	ret			;acac
L_ACAD:
	ld ix,0d000h		;acad   ; 0xD000 Kelesis (objeto 0)
	ld (ix+008h),001h		;acb1   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+00bh),080h		;acb5   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),000h		;acb9   ; +0x0A velocidad Y (alta)
	ld a,(ix+001h)		;acbd   ; +0x01 Y
	add a,007h		;acc0
	ld (0e055h),a		;acc2
	ld a,022h		;acc5
	call 04046h		;acc7   ; b1 funcion 0x02
	ld a,030h		;acca
	call 0404ch		;accc   ; sonido 0x30
L_ACCF:
	call 04028h		;accf
	ld ix,0d000h		;acd2   ; 0xD000 Kelesis (objeto 0)
	inc (ix+01ch)		;acd6
	ld a,(ix+01ch)		;acd9
	and 007h		;acdc
	call z,L_9FF1		;acde
	xor a			;ace1
	ld (0e00dh),a		;ace2   ; 0xE00D cuadro par/impar del parpadeo (b7:5288)
	ld a,(0e055h)		;ace5
	ld c,a			;ace8
	add a,010h		;ace9
	ld b,004h		;aceb
	ld de,00003h		;aced
	ld hl,(0e009h)		;acf0   ; 0xE009 lista de sprites que se llena (b7:5384)
L_ACF3:
	ld (hl),c			;acf3
	add hl,de			;acf4
	ld (hl),000h		;acf5
	inc hl			;acf7
	djnz L_ACF3		;acf8
	ld b,004h		;acfa
L_ACFC:
	ld (hl),a			;acfc
	add hl,de			;acfd
	ld (hl),000h		;acfe
	inc hl			;ad00
	djnz L_ACFC		;ad01
	ld (0e009h),hl		;ad03   ; 0xE009 lista de sprites que se llena (b7:5384)
	call 0407ch		;ad06
	call 04079h		;ad09
	call L_9F89		;ad0c
	call 0408eh		;ad0f
	ld a,(0e055h)		;ad12
	ld b,a			;ad15
	ld a,(0d001h)		;ad16   ; 0xD001 Y de Kelesis
	add a,008h		;ad19
	sub b			;ad1b
	cp 018h		;ad1c
	jp c,L_ACCF		;ad1e
	ret			;ad21
L_AD22:
	ld ix,0d000h		;ad22   ; 0xD000 Kelesis (objeto 0)
	ld (ix+00bh),000h		;ad26   ; +0x0B velocidad Y (baja)
	ld (ix+00ah),0ffh		;ad2a   ; +0x0A velocidad Y (alta)
	ld (ix+008h),025h		;ad2e   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
L_AD32:
	call 04028h		;ad32
	call 0407ch		;ad35
	ld a,003h		;ad38
	ld (0d004h),a		;ad3a
	call L_A3CF		;ad3d
	call 0408eh		;ad40
	ld a,(0d001h)		;ad43   ; 0xD001 Y de Kelesis
	or a			;ad46
	jr nz,L_AD32		;ad47
	ret			;ad49
L_AD4A:
	ld ix,0d000h		;ad4a   ; 0xD000 Kelesis (objeto 0)
	ld (ix+00dh),000h		;ad4e   ; +0x0D velocidad X (baja)
	ld (ix+00ch),001h		;ad52   ; +0x0C velocidad X (alta)
	ld (ix+008h),026h		;ad56   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+010h),000h		;ad5a   ; +0x10 paso de la animacion
	ld (ix+011h),008h		;ad5e   ; +0x11 fin de la animacion
	ld (ix+00eh),001h		;ad62   ; +0x0E cuenta de la animacion
	ld (ix+00fh),008h		;ad66   ; +0x0F cuadros por paso de animacion
L_AD6A:
	call 04028h		;ad6a
	call 0407ch		;ad6d
	ld a,003h		;ad70
	ld (0d004h),a		;ad72
	ld a,(ix+010h)		;ad75   ; +0x10 paso de la animacion
	add a,a			;ad78
	ld e,a			;ad79
	ld d,000h		;ad7a
	ld hl,0abc0h		;ad7c
	add hl,de			;ad7f
	ex de,hl			;ad80
	call L_A3DB		;ad81
	call 0408eh		;ad84
	ld a,(0d002h)		;ad87   ; 0xD002 X de Kelesis
	cp 0b0h		;ad8a
	jr nz,L_AD6A		;ad8c
	ret			;ad8e

; ----------------------------------------------------------------------
; DATOS sin identificar  0xad8f..0xb7a7  (2584 bytes)
DATA_AD8F:
	defb 067h,0aeh,0c0h,0d6h,0c7h,0aeh,020h,0d7h,0a7h,0adh,007h,0aeh,000h,0d6h,060h,0d6h	; ad8f  g..... .......`.
	defb 0e7h,0afh,047h,0b0h,027h,0afh,087h,0afh,000h,007h,02fh,03fh,03fh,07fh,07fh,06fh	; ad9f  ..G.'...../??..o
	defb 027h,002h,002h,001h,000h,000h,000h,01fh,000h,080h,000h,0f0h,0fch,0ffh,0fch,0feh	; adaf  '...............
	defb 0fch,0f8h,0f0h,080h,000h,000h,000h,000h,000h,000h,010h,010h,035h,03dh,01eh,000h	; adbf  ............5=..
	defb 031h,020h,000h,000h,01dh,01dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h	; adcf  1 ..............
	defb 0f0h,070h,0f0h,0e0h,0c0h,080h,000h,000h,008h,008h,000h,000h,00fh,00eh,01fh,000h	; addf  .p..............
	defb 01fh,000h,000h,038h,038h,078h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h	; adef  ...88x..........
	defb 000h,000h,070h,0f0h,060h,000h,000h,000h,000h,007h,02fh,03fh,03fh,07fh,07fh,06fh	; adff  ..p.`...../??..o
	defb 027h,002h,002h,001h,000h,000h,000h,01ch,000h,080h,000h,0f0h,0fch,0ffh,0fch,0feh	; ae0f  '...............
	defb 0fch,0f8h,0f0h,080h,000h,000h,000h,000h,000h,000h,010h,010h,035h,03dh,01eh,000h	; ae1f  ............5=..
	defb 001h,000h,003h,003h,007h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h	; ae2f  ................
	defb 0c0h,0c0h,0c0h,080h,000h,000h,000h,000h,008h,008h,000h,000h,00fh,00eh,01fh,000h	; ae3f  ................
	defb 01ch,000h,000h,007h,007h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae4f  ................
	defb 040h,000h,000h,000h,000h,000h,000h,000h,001h,003h,00bh,00fh,00fh,00fh,01fh,01fh	; ae5f  @...............
	defb 01fh,01fh,01bh,009h,009h,000h,004h,003h,080h,0c0h,0d0h,0f0h,0f0h,0f0h,0f8h,0f8h	; ae6f  ................
	defb 0f8h,0f8h,0d8h,010h,010h,000h,020h,0c0h,000h,000h,000h,000h,000h,004h,004h,016h	; ae7f  ...... .........
	defb 033h,030h,038h,018h,00eh,000h,000h,000h,000h,000h,000h,000h,000h,020h,0a8h,0ech	; ae8f  308.......... ..
	defb 0dch,00ch,000h,000h,0e0h,000h,000h,000h,000h,000h,000h,002h,000h,00ch,00bh,004h	; ae9f  ................
	defb 007h,000h,00eh,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,020h,0d0h,030h	; aeaf  ...........@. .0
	defb 0e0h,000h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,007h,00fh,01fh,01fh,01fh	; aebf  ................
	defb 01fh,01fh,00fh,00fh,00fh,00bh,007h,003h,000h,000h,000h,0e0h,0f0h,0f8h,0f8h,0f8h	; aecf  ................
	defb 0f8h,0f8h,0f0h,0f0h,0f0h,0d0h,0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,010h	; aedf  ................
	defb 030h,030h,038h,018h,007h,000h,000h,000h,000h,000h,000h,000h,000h,008h,00ch,00ch	; aeef  008.............
	defb 00ch,000h,000h,010h,070h,010h,000h,000h,000h,000h,000h,000h,000h,004h,008h,004h	; aeff  ....p...........
	defb 007h,000h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,010h,030h	; af0f  ............. .0
	defb 0e0h,000h,060h,0e0h,0e0h,0e0h,000h,000h,000h,00fh,05eh,07fh,07fh,0ffh,0ffh,0dfh	; af1f  ..`.......^.....
	defb 04fh,005h,005h,003h,000h,000h,000h,00fh,000h,000h,000h,0e0h,0f8h,0feh,0f8h,0fch	; af2f  O...............
	defb 0f8h,0f0h,0e0h,000h,000h,000h,080h,000h,000h,000h,020h,020h,06ah,07ah,03ch,000h	; af3f  ..........  jz<.
	defb 0f0h,0f0h,0c0h,000h,01eh,01ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h	; af4f  ...............@
	defb 0e0h,060h,0e0h,0e0h,0e0h,0e0h,000h,000h,010h,010h,000h,000h,00fh,00fh,00fh,000h	; af5f  .`..............
	defb 00fh,000h,000h,038h,038h,078h,000h,000h,000h,000h,000h,000h,080h,000h,000h,010h	; af6f  ...88x..........
	defb 000h,000h,000h,070h,070h,0f0h,000h,000h,000h,000h,000h,007h,01fh,07fh,01fh,03fh	; af7f  ...pp..........?
	defb 01fh,00fh,007h,000h,000h,000h,003h,000h,000h,0f0h,07ah,0feh,0feh,0ffh,0ffh,0fbh	; af8f  ..........z.....
	defb 0f2h,0a0h,0a0h,0c0h,000h,000h,000h,0f0h,000h,000h,000h,000h,000h,000h,000h,002h	; af9f  ................
	defb 004h,004h,000h,004h,007h,007h,000h,000h,000h,000h,004h,004h,056h,05eh,03ch,000h	; afaf  ............V^<.
	defb 03fh,07fh,003h,000h,078h,038h,000h,000h,000h,000h,000h,000h,001h,003h,000h,00fh	; afbf  ?...x8..........
	defb 003h,000h,000h,00eh,00eh,00fh,000h,000h,008h,008h,000h,000h,0f0h,0c0h,080h,000h	; afcf  ................
	defb 0f0h,000h,000h,01ch,01ch,01eh,000h,000h,001h,003h,00bh,00fh,00fh,00fh,01fh,01fh	; afdf  ................
	defb 01fh,01fh,01bh,009h,009h,000h,004h,003h,080h,0c0h,0d0h,0f0h,0f0h,0f0h,0f8h,0f8h	; afef  ................
	defb 0f8h,0f8h,0d8h,010h,010h,000h,020h,0c0h,000h,000h,000h,000h,000h,004h,004h,006h	; afff  ...... .........
	defb 003h,008h,018h,01ch,00ch,00eh,007h,003h,000h,000h,000h,000h,000h,020h,0ach,0ech	; b00f  ............. ..
	defb 0dch,008h,000h,000h,000h,000h,080h,080h,000h,000h,000h,002h,000h,00ch,013h,004h	; b01f  ................
	defb 003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,020h,0d0h,030h	; b02f  ...........@. .0
	defb 0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,01fh,01fh,01fh,01fh	; b03f  ................
	defb 01fh,00fh,00fh,00fh,00bh,003h,005h,003h,000h,000h,0e0h,0f0h,0f8h,0f8h,0f8h,0f8h	; b04f  ................
	defb 0f8h,0f0h,0f0h,0f0h,0d0h,0c0h,0a0h,0c0h,000h,000h,000h,000h,000h,000h,010h,030h	; b05f  ...............0
	defb 030h,030h,030h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,00ch,00ch	; b06f  000.............
	defb 008h,000h,000h,010h,070h,070h,010h,000h,000h,000h,000h,000h,004h,00ch,00ah,00ch	; b07f  ....pp..........
	defb 007h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,030h,050h,030h	; b08f  ............ 0P0
	defb 0e0h,000h,000h,060h,0f0h,0e0h,0e0h,000h,000h,000h,000h,007h,01fh,003h,01fh,03fh	; b09f  ...`...........?
	defb 05fh,03fh,07fh,0ffh,00fh,01fh,03fh,00eh,000h,000h,050h,07ch,0f8h,0feh,0ffh,0ffh	; b0af  _?....?...P|....
	defb 0f6h,0e6h,0ech,048h,040h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0bf  ...H@...........
	defb 003h,007h,007h,00fh,00fh,00fh,007h,003h,008h,018h,010h,0b6h,0beh,03ch,07ch,030h	; b0cf  .............<|0
	defb 080h,0c0h,0c0h,080h,060h,0f0h,0f0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; b0df  ....`...........
	defb 003h,007h,007h,007h,007h,003h,001h,000h,008h,018h,010h,0b6h,0beh,03ch,07ch,030h	; b0ef  .............<|0
	defb 000h,080h,0b0h,0f8h,0f8h,0f8h,0e0h,000h,000h,000h,000h,001h,000h,000h,000h,000h	; b0ff  ................
	defb 000h,000h,018h,03ch,01fh,00fh,000h,000h,000h,000h,000h,0c0h,070h,030h,038h,078h	; b10f  ...<........p08x
	defb 098h,000h,000h,010h,0f0h,0c0h,000h,000h,000h,000h,000h,001h,004h,000h,008h,008h	; b11f  ................
	defb 008h,000h,01eh,03fh,01fh,00fh,000h,000h,000h,000h,000h,0c0h,0f0h,070h,048h,000h	; b12f  ...?.........pH.
	defb 000h,000h,000h,0f0h,0f0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b13f  ................
	defb 03dh,07dh,07eh,07eh,07ch,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h	; b14f  =}~~| .........0
	defb 0f8h,0fch,0ffh,0ffh,07eh,03ch,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b15f  ....~<..........
	defb 01fh,01fh,00fh,00fh,01fh,01fh,00fh,000h,000h,000h,000h,000h,000h,000h,000h,020h	; b16f  ...............
	defb 0d0h,0d0h,0a0h,040h,080h,080h,000h,000h,000h,000h,000h,00ch,000h,000h,000h,000h	; b17f  ...@............
	defb 03fh,07fh,07fh,07eh,07ch,020h,000h,000h,000h,000h,000h,000h,010h,000h,000h,030h	; b18f  ?..~| .........0
	defb 0b8h,0bch,0bfh,07fh,07eh,03ch,018h,000h,000h,000h,000h,00ch,000h,000h,000h,000h	; b19f  ....~<..........
	defb 01dh,01bh,00fh,00fh,017h,01bh,00ch,000h,000h,000h,000h,000h,010h,000h,000h,020h	; b1af  ...............
	defb 0f0h,0f0h,0e0h,0c0h,080h,080h,000h,000h,000h,000h,00ah,03eh,01fh,07fh,0ffh,0ffh	; b1bf  ...........>....
	defb 06fh,067h,017h,012h,002h,003h,001h,000h,000h,000h,000h,0e0h,0f8h,0c0h,0f8h,0fch	; b1cf  og..............
	defb 0fah,0fch,0feh,0ffh,0f8h,0fch,0feh,070h,010h,018h,028h,06dh,07dh,03ch,03eh,00ch	; b1df  .......p..(m}<>.
	defb 001h,003h,003h,001h,006h,00fh,00fh,007h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ef  ................
	defb 0c0h,0e0h,0e0h,0f0h,0f0h,0f0h,0e0h,0c0h,010h,018h,028h,06dh,07dh,03ch,03eh,00ch	; b1ff  ..........(m}<>.
	defb 000h,001h,00dh,01fh,01fh,01fh,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b20f  ................
	defb 0c0h,0e0h,0e0h,0e0h,0e0h,0c0h,080h,000h,000h,000h,000h,003h,00eh,00ch,01ch,01eh	; b21f  ................
	defb 019h,000h,000h,008h,00fh,003h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h	; b22f  ................
	defb 000h,000h,018h,03ch,018h,080h,000h,000h,000h,000h,000h,003h,00fh,00eh,012h,000h	; b23f  ...<............
	defb 000h,000h,000h,00eh,00fh,003h,000h,000h,000h,000h,000h,080h,020h,000h,010h,010h	; b24f  ............ ...
	defb 010h,000h,078h,03ch,018h,080h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,01fh	; b25f  ..x<............
	defb 03fh,0ffh,0ffh,07eh,03ch,018h,000h,000h,000h,000h,000h,000h,000h,0e0h,070h,0bch	; b26f  ?..~<.........p.
	defb 0beh,07eh,07eh,03eh,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,00bh	; b27f  .~~>............
	defb 00bh,005h,002h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,0e0h,070h,0f8h	; b28f  ..............p.
	defb 0f8h,0f0h,0f0h,0f8h,0f8h,0f0h,000h,000h,000h,000h,000h,008h,001h,000h,00ch,01dh	; b29f  ................
	defb 03dh,0fdh,0feh,07eh,03ch,018h,000h,000h,000h,000h,030h,000h,0c0h,0e0h,070h,0fch	; b2af  =..~<.....0...p.
	defb 0feh,0feh,0feh,03eh,004h,000h,000h,000h,000h,000h,000h,008h,001h,000h,004h,00fh	; b2bf  ...>............
	defb 00fh,007h,003h,001h,001h,000h,000h,000h,000h,000h,030h,000h,0c0h,0e0h,070h,0b8h	; b2cf  ..........0...p.
	defb 0d8h,0f0h,0f0h,0e8h,0d8h,030h,000h,000h,003h,007h,01fh,03fh,03fh,07fh,07fh,07fh	; b2df  .....0.....??...
	defb 07fh,03fh,03fh,01fh,01fh,016h,004h,004h,040h,0f0h,0f8h,0fch,0fch,0feh,0feh,0feh	; b2ef  .??.....@.......
	defb 0feh,0fch,0fch,0f8h,0f0h,0b0h,0a0h,020h,000h,000h,000h,000h,000h,000h,000h,060h	; b2ff  ....... .......`
	defb 0e0h,0f0h,0f0h,0f0h,060h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,007h	; b30f  ....`...........
	defb 007h,00fh,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,0e0h	; b31f  ..............@.
	defb 0e0h,0f0h,070h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h	; b32f  ..p.............
	defb 007h,00fh,00fh,00fh,006h,000h,000h,000h,000h,029h,03bh,01bh,01fh,00fh,00fh,007h	; b33f  .........)......
	defb 008h,01fh,01fh,007h,000h,000h,000h,000h,008h,04ch,05ch,0d8h,0f8h,0f0h,0f0h,0e0h	; b34f  .........L\.....
	defb 018h,0fch,0f8h,0e0h,000h,000h,000h,000h,000h,008h,017h,060h,0c0h,088h,01eh,01eh	; b35f  ...........`....
	defb 00eh,000h,000h,000h,000h,000h,000h,000h,000h,010h,0e0h,000h,000h,010h,0f0h,0f0h	; b36f  ................
	defb 078h,0f8h,0f8h,0f8h,070h,000h,000h,000h,000h,008h,017h,060h,0c0h,088h,00eh,00eh	; b37f  x...p......`....
	defb 00dh,00dh,005h,000h,000h,000h,000h,000h,000h,010h,0e0h,000h,000h,010h,0f0h,0f0h	; b38f  ................
	defb 0f0h,0f0h,0f0h,0e0h,000h,000h,000h,000h,000h,018h,037h,060h,0c0h,088h,00fh,00fh	; b39f  ..........7`....
	defb 01eh,01fh,01fh,01fh,00eh,000h,000h,000h,000h,010h,0e0h,000h,000h,010h,078h,078h	; b3af  ..............xx
	defb 070h,000h,000h,000h,000h,000h,000h,000h,000h,018h,037h,060h,0c0h,088h,00fh,00fh	; b3bf  p.........7`....
	defb 00fh,00fh,00fh,007h,000h,000h,000h,000h,000h,010h,0e0h,000h,000h,010h,070h,070h	; b3cf  ..............pp
	defb 0b0h,0b0h,0a0h,000h,000h,000h,000h,000h,000h,004h,016h,01fh,01fh,03fh,03fh,07fh	; b3df  .............??.
	defb 07fh,07fh,07fh,03eh,016h,016h,006h,003h,080h,0a0h,0b0h,0f0h,0f8h,0fch,0fch,0feh	; b3ef  ...>............
	defb 0feh,0feh,06eh,03ch,048h,048h,000h,000h,000h,000h,000h,001h,009h,009h,009h,004h	; b3ff  ..n<HH..........
	defb 063h,0f0h,0f0h,0f0h,0f0h,060h,000h,000h,000h,000h,090h,0c0h,0b0h,0b0h,0f0h,0e2h	; b40f  c....`..........
	defb 0c7h,00fh,00fh,006h,000h,000h,000h,000h,000h,000h,000h,001h,009h,009h,009h,044h	; b41f  ...............D
	defb 0e3h,0f0h,0f0h,060h,000h,000h,000h,000h,000h,000h,090h,0c0h,0b0h,0b0h,0f0h,0e0h	; b42f  ...`............
	defb 0c6h,00fh,00fh,00fh,00fh,006h,000h,000h,000h,000h,030h,038h,01ch,00fh,00fh,00fh	; b43f  ..........08....
	defb 007h,018h,03fh,01fh,007h,000h,000h,000h,000h,000h,00ch,01ch,038h,0f0h,0f0h,0f0h	; b44f  ..?.........8...
	defb 0e0h,010h,0f8h,0f8h,0e0h,000h,000h,000h,000h,000h,008h,007h,000h,000h,008h,01eh	; b45f  ................
	defb 01eh,00eh,000h,000h,000h,000h,000h,000h,000h,000h,010h,0e8h,006h,003h,011h,0f0h	; b46f  ................
	defb 0f0h,078h,0f8h,0f8h,0f8h,070h,000h,000h,000h,000h,008h,007h,000h,000h,008h,00eh	; b47f  .x...p..........
	defb 00eh,00dh,00dh,005h,000h,000h,000h,000h,000h,000h,010h,0e0h,000h,000h,010h,0f0h	; b48f  ................
	defb 0f0h,0f0h,0f0h,0f0h,0e0h,000h,000h,000h,000h,000h,008h,007h,000h,000h,008h,00fh	; b49f  ................
	defb 00fh,01eh,01fh,01fh,01fh,00eh,000h,000h,000h,000h,018h,0ech,006h,003h,011h,078h	; b4af  ...............x
	defb 078h,070h,000h,000h,000h,000h,000h,000h,000h,000h,008h,007h,000h,000h,008h,00fh	; b4bf  xp..............
	defb 00fh,00fh,00fh,00fh,007h,000h,000h,000h,000h,000h,018h,0ech,006h,003h,011h,070h	; b4cf  ...............p
	defb 070h,0b0h,0b0h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,060h	; b4df  p..............`
	defb 0e0h,0f0h,0f0h,0f0h,060h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ef  ....`...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,029h,03bh,01bh,01fh,00fh,00fh,00fh	; b4ff  .........)......
	defb 007h,018h,01fh,00fh,007h,000h,000h,000h,008h,04ch,05ch,0d8h,0f8h,0f0h,0f0h,0e0h	; b50f  .........L\.....
	defb 018h,0fch,0f8h,0e0h,000h,000h,000h,000h,000h,000h,018h,067h,0c0h,080h,008h,00eh	; b51f  ...........g....
	defb 00eh,001h,001h,001h,000h,000h,000h,000h,000h,010h,0e0h,000h,000h,010h,0f0h,0f0h	; b52f  ................
	defb 0f0h,0f0h,0f0h,0f0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,060h	; b53f  ...............`
	defb 0e0h,0f0h,0f0h,0f0h,0f0h,060h,000h,000h,000h,000h,000h,006h,006h,002h,002h,004h	; b54f  .....`..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,029h,03bh,01bh,01fh,00fh,00fh,00fh	; b55f  .........)......
	defb 007h,018h,01fh,01fh,00fh,000h,000h,000h,008h,04ch,05ch,0d8h,0f8h,0f0h,0f0h,0c0h	; b56f  .........L\.....
	defb 038h,0fch,0f8h,0e0h,000h,000h,000h,000h,000h,000h,008h,007h,0c0h,080h,010h,01eh	; b57f  8...............
	defb 00eh,000h,001h,001h,001h,000h,000h,000h,000h,030h,0c0h,000h,000h,010h,0f0h,0f0h	; b58f  .........0......
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,000h,000h,000h,000h,000h,000h,00ch,00eh,00eh,00eh	; b59f  ................
	defb 007h,007h,003h,003h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5af  ................
	defb 000h,000h,000h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; b5bf  ................
	defb 000h,001h,001h,001h,000h,000h,000h,000h,008h,018h,010h,0b6h,0beh,03ch,07ch,030h	; b5cf  .............<|0
	defb 0e0h,0f0h,0f0h,0f8h,0f8h,07ch,038h,000h,000h,000h,000h,001h,003h,006h,00eh,00eh	; b5df  .....|8.........
	defb 00eh,001h,01eh,03fh,01fh,00fh,000h,000h,000h,000h,000h,0c0h,010h,000h,008h,000h	; b5ef  ...?............
	defb 000h,080h,000h,0f0h,0f0h,0c0h,000h,000h,000h,000h,000h,00eh,001h,000h,000h,000h	; b5ff  ................
	defb 003h,003h,007h,007h,00fh,00fh,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,020h	; b60f  ...............
	defb 0d0h,0d0h,0b0h,0a0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b61f  ................
	defb 001h,00bh,00bh,013h,010h,000h,000h,000h,008h,018h,010h,0b6h,0beh,03ch,07ch,030h	; b62f  .............<|0
	defb 0cch,0feh,0feh,0fch,0f0h,000h,000h,000h,000h,000h,000h,001h,002h,004h,004h,00ch	; b63f  ................
	defb 00fh,001h,01eh,03fh,01fh,00fh,000h,000h,000h,000h,000h,0c0h,030h,000h,000h,000h	; b64f  ...?........0...
	defb 000h,0f0h,000h,0f0h,0f0h,0c0h,000h,000h,000h,000h,000h,00eh,001h,000h,000h,000h	; b65f  ................
	defb 03eh,0ffh,0feh,0f8h,070h,000h,000h,000h,000h,000h,000h,000h,0f0h,000h,000h,030h	; b66f  >...p..........0
	defb 0f0h,078h,078h,0fch,0fch,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b67f  .xx..x..........
	defb 001h,003h,007h,00eh,01ch,030h,0e0h,040h,000h,000h,000h,000h,000h,000h,070h,0f0h	; b68f  .....0.@......p.
	defb 0f0h,0c0h,080h,000h,000h,000h,000h,000h,001h,000h,000h,008h,010h,030h,010h,008h	; b69f  .............0..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c0h,070h,030h,030h,070h,080h,000h,000h	; b6af  .........p00p...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,01dh,00dh,000h	; b6bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,018h,008h,008h,010h,0f8h,0f8h,000h	; b6cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,006h,00eh,006h,038h,01fh,00fh	; b6df  .............8..
	defb 003h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,0c0h	; b6ef  ................
	defb 080h,000h,000h,000h,000h,000h,000h,000h,018h,007h,000h,000h,01ch,01dh,00dh,000h	; b6ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,070h,0f8h,0f8h,000h	; b70f  ............p...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b71f  ................
	defb 001h,003h,003h,003h,000h,000h,000h,000h,008h,018h,010h,0b6h,0beh,03ch,07ch,030h	; b72f  .............<|0
	defb 0cch,0feh,0feh,0fch,0f0h,000h,000h,000h,001h,002h,004h,00ch,004h,038h,01fh,00fh	; b73f  .............8..
	defb 003h,000h,000h,000h,000h,000h,000h,000h,0c0h,030h,000h,000h,000h,000h,0c0h,0c0h	; b74f  .........0......
	defb 080h,000h,000h,000h,000h,000h,000h,000h,018h,007h,000h,030h,03ch,03dh,019h,000h	; b75f  ...........0<=..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,038h,038h,070h,0f8h,0f8h,000h	; b76f  ..........88p...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b77f  ................
	defb 000h,000h,000h,000h,000h,000h,001h,07fh,000h,000h,000h,000h,000h,000h,000h,000h	; b78f  ................
	defb 000h,000h,000h,000h,000h,00ch,0ffh,0feh	; b79f  ........

; ======================================================================
; CODIGO 0xb7a7..0xb7cd  (38 bytes)
; ======================================================================


L_B7A7:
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
; DATOS sin identificar  0xb7cd..0xb7d2  (5 bytes)
DATA_B7CD:
	defb 050h,041h,043h,047h,04ch	; b7cd

; ======================================================================
; CODIGO 0xb7d2..0xb867  (149 bytes)
; ======================================================================


L_B7D2:
	call 040b2h		;b7d2
	ld hl,00b0ah		;b7d5
	ld (0e017h),hl		;b7d8   ; 0xE017 columna de la pantalla en el mundo (b7:4CBC)
	call 040b5h		;b7db
	ld hl,(0e010h)		;b7de   ; 0xE010 pantalla nueva en RAM (b7:4BA9)
	ld de,(0e00eh)		;b7e1   ; 0xE00E pantalla de ahora en RAM (b7:4C8B)
	ld (0e010h),de		;b7e5   ; 0xE010 pantalla nueva en RAM (b7:4BA9)
	ld (0e00eh),hl		;b7e9   ; 0xE00E pantalla de ahora en RAM (b7:4C8B)
	xor a			;b7ec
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
	inc a			;b814
	ld (0e078h),a		;b815   ; 0xE078 opcion del menu 1 (b7:451F)
	ld hl,0e094h		;b818
	ld de,0e095h		;b81b
	ld bc,00005h		;b81e
	xor a			;b821
	ld (hl),a			;b822
	ldir		;b823
	ld l,a			;b825
	ld h,a			;b826
	ld (0e044h),hl		;b827
	ld a,(0e03ch)		;b82a
	or a			;b82d
	jr nz,L_B860		;b82e
	xor a			;b830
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
	ld hl,00000h		;b84f
	ld (0e050h),hl		;b852   ; 0xE050 dinero (b7:503E)
	ld (0e063h),hl		;b855   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ld (0e061h),hl		;b858   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ld a,020h		;b85b
	ld (0e022h),a		;b85d   ; 0xE022 vida maxima (b7:4F5B)
L_B860:
	ld a,(0e022h)		;b860   ; 0xE022 vida maxima (b7:4F5B)
	ld (0e03dh),a		;b863   ; 0xE03D vida (b7:4F65)
	ret			;b866

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb867..0xc000  (1945 bytes)
DATA_B867:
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
