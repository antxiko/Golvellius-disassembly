; ==========================================================================
; GOLVELLIUS - Compile (1987) - MSX1 - MegaROM de 128 KB (ASCII 16 KB) - banco 1
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l8129h:	equ 0x08129

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8000..0x8016  (22 bytes)
DATA_8000:
	defb 018h,085h,01bh,080h,01ch,085h,038h,085h,0a3h,086h,09dh,086h,014h,0afh,09ch,0b0h	; 8000  ......8.........
	defb 0c2h,0b4h,016h,080h,049h,0b5h	; 8010

; ======================================================================
; CODIGO 0x8016..0x8142  (300 bytes)
; ======================================================================


L_8016:
	ld a,040h		;8016
	jp L_86A7		;8018
L_801B:
	ld hl,0e342h		;801b
	bit 0,(hl)		;801e
	res 0,(hl)		;8020
	jr z,L_8032		;8022
	set 2,(hl)		;8024
	push hl			;8026
	ld c,000h		;8027
	ld hl,08844h		;8029
	di			;802c
	call L_8555		;802d
	ei			;8030
	pop hl			;8031
L_8032:
	bit 2,(hl)		;8032
	jr z,L_803E		;8034
	ld a,(0e40eh)		;8036
	and a			;8039
	jr nz,L_8041		;803a
	res 2,(hl)		;803c
L_803E:
	bit 1,(hl)		;803e
	ret nz			;8040
L_8041:
	call L_84A7		;8041
	ld ix,0e40eh		;8044
	ld b,001h		;8048
	ld a,(0e342h)		;804a
	bit 2,(hl)		;804d
	jr nz,L_8057		;804f
	ld b,005h		;8051
	ld ix,0e350h		;8053
L_8057:
	ld a,(ix+000h)		;8057   ; +0x00 tipo
	ld d,a			;805a
	ld e,(ix+009h)		;805b   ; +0x09 pasos de aceleracion por cuadro
	and a			;805e
	jp z,L_80D5		;805f
	bit 0,e		;8062
	exx			;8064
	jr z,L_8072		;8065
	ld a,(ix+012h)		;8067   ; +0x12 tabla de animacion (baja)
	add a,(ix+013h)		;806a   ; +0x13 tabla de animacion (alta)
	ld (ix+013h),a		;806d   ; +0x13 tabla de animacion (alta)
	jr nc,L_8089		;8070
L_8072:
	dec (ix+00dh)		;8072   ; +0x0D velocidad X (baja)
	jr nz,L_8089		;8075
	ld a,(ix+005h)		;8077   ; +0x05 fraccion de la Y
	ld (ix+00dh),a		;807a   ; +0x0D velocidad X (baja)
	inc (ix+00ah)		;807d   ; +0x0A velocidad Y (alta)
	ld a,(ix+00ah)		;8080   ; +0x0A velocidad Y (alta)
	cp (ix+00bh)		;8083   ; +0x0B velocidad Y (baja)
	call z,L_8122		;8086
L_8089:
	call L_8388		;8089
	exx			;808c
	bit 2,d		;808d
	exx			;808f
	call nz,L_842C		;8090
	call L_83DB		;8093
	exx			;8096
	bit 1,d		;8097
	exx			;8099
	call nz,L_848C		;809a
	exx			;809d
	bit 7,e		;809e
	exx			;80a0
	call nz,L_80F1		;80a1
	call L_84B7		;80a4
L_80A7:
	exx			;80a7
	bit 5,e		;80a8
	jp z,L_80D5		;80aa
	ld a,(ix+018h)		;80ad   ; +0x18 dano recibido
	add a,(ix+019h)		;80b0   ; +0x19 sprites que gasta
	ld (ix+019h),a		;80b3   ; +0x19 sprites que gasta
	jr nc,L_80D5		;80b6
	ld a,(ix+001h)		;80b8   ; +0x01 Y
	cp (ix+01ah)		;80bb   ; +0x1A cuadros sin poder ser herido / tipo que sale
	jp nz,L_80C6		;80be
	set 1,e		;80c1
	jp L_80D5		;80c3
L_80C6:
	res 1,e		;80c6
	ld a,(ix+001h)		;80c8   ; +0x01 Y
	dec a			;80cb
	bit 4,e		;80cc
	jr nz,L_80D2		;80ce
	add a,002h		;80d0
L_80D2:
	ld (ix+001h),a		;80d2   ; +0x01 Y
L_80D5:
	ld (ix+009h),e		;80d5   ; +0x09 pasos de aceleracion por cuadro
	ld de,00026h		;80d8
	add ix,de		;80db
	dec b			;80dd
	jp nz,L_8057		;80de
	ld hl,0e343h		;80e1
	sub a			;80e4
L_80E5:
	ld e,(hl)			;80e5
	call 00093h		;80e6   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;80e9
	inc a			;80ea
	cp 00bh		;80eb
	jp nz,L_80E5		;80ed
	ret			;80f0
L_80F1:
	ld a,(ix+01bh)		;80f1
	ld c,(ix+016h)		;80f4   ; +0x16 aceleracion Y
	ld b,(ix+017h)		;80f7   ; +0x17 aceleracion X
	ld h,b			;80fa
	ld l,c			;80fb
L_80FC:
	srl b		;80fc
	rr c		;80fe
	dec a			;8100
	jp nz,L_80FC		;8101
	exx			;8104
	bit 6,e		;8105
	exx			;8107
	jr nz,L_8113		;8108
	add hl,bc			;810a
	ld a,h			;810b
	cp 010h		;810c
	jr c,L_811B		;810e
	jp L_8118		;8110
L_8113:
	and a			;8113
	sbc hl,bc		;8114
	jr nc,L_811B		;8116
L_8118:
	ld hl,00000h		;8118
L_811B:
	ld (ix+016h),l		;811b   ; +0x16 aceleracion Y
	ld (ix+017h),h		;811e   ; +0x17 aceleracion X
	ret			;8121
L_8122:
	ld e,(ix+007h)		;8122   ; +0x07 estado (bit 7: ya preparado)
	ld d,(ix+008h)		;8125   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	dec de			;8128
L_8129:
	inc de			;8129
	ld a,(de)			;812a
	bit 7,a		;812b
	jp z,L_82C3		;812d
	cp 0b0h		;8130
	jp nc,L_82BE		;8132
	inc de			;8135
	ld hl,l8129h		;8136
	push hl			;8139
	ld bc,08142h		;813a
	call L_85A3		;813d
	ld a,(de)			;8140
	jp (hl)			;8141

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8142..0x817c  (58 bytes)
DATA_8142:
	defb 07ch,081h,083h,081h,093h,081h,09ch,081h,0a4h,081h,097h,081h,08dh,081h,001h,082h	; 8142  |...............
	defb 0a0h,081h,0bch,081h,0edh,081h,038h,085h,081h,081h,0c7h,081h,0d6h,081h,0ddh,081h	; 8152  ......8.........
	defb 0e9h,081h,005h,082h,00bh,082h,01eh,082h,044h,082h,060h,082h,069h,082h,07bh,082h	; 8162  ........D.`.i.{.
	defb 091h,082h,091h,082h,09bh,082h,09bh,082h,09bh,082h	; 8172  ..........

; ======================================================================
; CODIGO 0x817c..0x8512  (918 bytes)
; ======================================================================


L_817C:
	ld l,a			;817c
	inc de			;817d
	ld a,(de)			;817e
	ld h,a			;817f
	ex de,hl			;8180
L_8181:
	dec de			;8181
	ret			;8182
L_8183:
	call L_81CE		;8183
	inc de			;8186
	dec (hl)			;8187
	ld a,(de)			;8188
	jr nz,L_817C		;8189
	inc de			;818b
	ret			;818c
L_818D:
	ld a,(ix+01ch)		;818d
	ld (0e340h),a		;8190
L_8193:
	ld (ix+000h),000h		;8193   ; +0x00 tipo
L_8197:
	pop hl			;8197
	pop hl			;8198
	jp L_80A7		;8199
L_819C:
	ld (ix+003h),a		;819c   ; +0x03 patron del sprite
	ret			;819f
L_81A0:
	ld (ix+002h),a		;81a0   ; +0x02 X
	ret			;81a3
L_81A4:
	and a			;81a4
	jr z,L_81B7		;81a5
	ld (ix+01fh),a		;81a7
	set 2,(ix+000h)		;81aa   ; +0x00 tipo
	ld a,0ffh		;81ae
	ld (ix+017h),a		;81b0   ; +0x17 aceleracion X
	ld (ix+016h),a		;81b3   ; +0x16 aceleracion Y
	ret			;81b6
L_81B7:
	res 2,(ix+000h)		;81b7   ; +0x00 tipo
	ret			;81bb
L_81BC:
	and a			;81bc
	jp z,L_81C3		;81bd
	add a,(ix+004h)		;81c0   ; +0x04 color del sprite
L_81C3:
	ld (ix+004h),a		;81c3   ; +0x04 color del sprite
	ret			;81c6
L_81C7:
	call L_81CE		;81c7
	inc de			;81ca
	ld a,(de)			;81cb
	ld (hl),a			;81cc
	ret			;81cd
L_81CE:
	ld c,a			;81ce
	ld b,000h		;81cf
	push ix		;81d1   ; HL = IX
	pop hl			;81d3
	add hl,bc			;81d4
	ret			;81d5
L_81D6:
	ld (ix+01dh),a		;81d6
	and a			;81d9
	jr z,L_81E5		;81da
	ret			;81dc
L_81DD:
	and a			;81dd
	jr z,L_81E5		;81de
	add a,(ix+01eh)		;81e0
	and 01fh		;81e3
L_81E5:
	ld (ix+01eh),a		;81e5
	ret			;81e8
L_81E9:
	ld (ix+000h),a		;81e9   ; +0x00 tipo
	ret			;81ec
L_81ED:
	ld b,(ix+001h)		;81ed   ; +0x01 Y
	bit 7,a		;81f0
	jr z,L_81FA		;81f2
	add a,b			;81f4
	jr c,L_8201		;81f5
	sub a			;81f7
	jr L_8201		;81f8
L_81FA:
	add a,b			;81fa
	cp 010h		;81fb
	jr c,L_8201		;81fd
	ld a,00fh		;81ff
L_8201:
	ld (ix+001h),a		;8201   ; +0x01 Y
	ret			;8204
L_8205:
	ld hl,0e340h		;8205
	or (hl)			;8208
	ld (hl),a			;8209
	ret			;820a
L_820B:
	ld c,a			;820b
	inc de			;820c
	ld a,(de)			;820d
	ld b,a			;820e
	ld l,(ix+010h)		;820f   ; +0x10 paso de la animacion
	dec l			;8212
	ld h,000h		;8213
	add hl,bc			;8215
	ld a,(hl)			;8216
	add a,(ix+004h)		;8217   ; +0x04 color del sprite
	ld (ix+004h),a		;821a   ; +0x04 color del sprite
	ret			;821d
L_821E:
	ld b,(ix+009h)		;821e   ; +0x09 pasos de aceleracion por cuadro
	res 1,b		;8221
	res 4,b		;8223
	bit 7,a		;8225
	jr z,L_822B		;8227
	set 4,b		;8229
L_822B:
	and 00fh		;822b
	ld (ix+01ah),a		;822d   ; +0x1A cuadros sin poder ser herido / tipo que sale
	inc de			;8230
	ld a,(de)			;8231
	ld (ix+018h),a		;8232   ; +0x18 dano recibido
	ld (ix+019h),000h		;8235   ; +0x19 sprites que gasta
	set 5,b		;8239
	and a			;823b
	jr nz,L_8240		;823c
	res 5,b		;823e
L_8240:
	ld (ix+009h),b		;8240   ; +0x09 pasos de aceleracion por cuadro
	ret			;8243
L_8244:
	ld b,(ix+009h)		;8244   ; +0x09 pasos de aceleracion por cuadro
	res 6,b		;8247
	bit 7,a		;8249
	jr z,L_824F		;824b
	set 6,b		;824d
L_824F:
	set 7,b		;824f
	and 07fh		;8251
	jr z,L_825A		;8253
	ld (ix+01bh),a		;8255
	jr L_825C		;8258
L_825A:
	res 7,b		;825a
L_825C:
	ld (ix+009h),b		;825c   ; +0x09 pasos de aceleracion por cuadro
	ret			;825f
L_8260:
	bit 1,(ix+009h)		;8260   ; +0x09 pasos de aceleracion por cuadro
	jp z,L_817C		;8264
	inc de			;8267
	ret			;8268
L_8269:
	res 0,(ix+009h)		;8269   ; +0x09 pasos de aceleracion por cuadro
	and a			;826d
	ret z			;826e
	set 0,(ix+009h)		;826f   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+012h),a		;8273   ; +0x12 tabla de animacion (baja)
	ld (ix+013h),080h		;8276   ; +0x13 tabla de animacion (alta)
	ret			;827a
L_827B:
	ld (ix+022h),a		;827b   ; +0x22 cuadros aturdido
	ld l,a			;827e
	inc de			;827f
	ld a,(de)			;8280
	ld (ix+023h),a		;8281   ; +0x23 dinero que deja
	or l			;8284
	jr z,L_828C		;8285
	set 3,(ix+009h)		;8287   ; +0x09 pasos de aceleracion por cuadro
	ret			;828b
L_828C:
	res 3,(ix+009h)		;828c   ; +0x09 pasos de aceleracion por cuadro
	ret			;8290
L_8291:
	ld a,(ix+000h)		;8291   ; +0x00 tipo
	xor 010h		;8294
	ld (ix+000h),a		;8296   ; +0x00 tipo
	dec de			;8299
	ret			;829a
L_829B:
	ld a,(0e359h)		;829b
	and 030h		;829e
	ld c,a			;82a0
	ld a,(0e37fh)		;82a1
	and 0cfh		;82a4
	or c			;82a6
	ld (0e37fh),a		;82a7
	ld a,(0e36ah)		;82aa
	ld (0e390h),a		;82ad
	ld a,(0e368h)		;82b0
	ld (0e38eh),a		;82b3
	ld a,(0e369h)		;82b6
	ld (0e38fh),a		;82b9
	dec de			;82bc
	ret			;82bd
L_82BE:
	ld a,(ix+00ch)		;82be   ; +0x0C velocidad X (alta)
	jr L_82C7		;82c1
L_82C3:
	ld (ix+00ch),a		;82c3   ; +0x0C velocidad X (alta)
	inc de			;82c6
L_82C7:
	call L_8375		;82c7
	jr z,L_82EF		;82ca
	bit 2,(ix+000h)		;82cc   ; +0x00 tipo
	jr z,L_82EF		;82d0
	ld a,(ix+017h)		;82d2   ; +0x17 aceleracion X
	ld l,(ix+016h)		;82d5   ; +0x16 aceleracion Y
	cp l			;82d8
	jr nz,L_82E1		;82d9
	cp 0ffh		;82db
	jr nz,L_82E1		;82dd
	ld a,b			;82df
	ld l,c			;82e0
L_82E1:
	ld (ix+015h),b		;82e1   ; +0x15 destino X
	ld (ix+014h),c		;82e4   ; +0x14 destino Y
	ld (ix+017h),a		;82e7   ; +0x17 aceleracion X
	ld (ix+016h),l		;82ea   ; +0x16 aceleracion Y
	jr L_82F5		;82ed
L_82EF:
	ld (ix+017h),b		;82ef   ; +0x17 aceleracion X
	ld (ix+016h),c		;82f2   ; +0x16 aceleracion Y
L_82F5:
	ld a,(de)			;82f5
	cp 0e0h		;82f6
	jp nc,L_8301		;82f8
	ld a,(ix+00eh)		;82fb   ; +0x0E cuenta de la animacion
	jp L_8314		;82fe
L_8301:
	sub 0e0h		;8301
	jr nz,L_830A		;8303
	inc de			;8305
	ld a,(de)			;8306
	jp L_8313		;8307
L_830A:
	dec a			;830a
	ld hl,086d2h		;830b
	ld c,a			;830e
	ld b,000h		;830f
	add hl,bc			;8311
	ld a,(hl)			;8312
L_8313:
	inc de			;8313
L_8314:
	ld (ix+00bh),a		;8314   ; +0x0B velocidad Y (baja)
	ld (ix+00eh),a		;8317   ; +0x0E cuenta de la animacion
	ld (ix+008h),d		;831a   ; +0x08 movimiento (bits 0 Y, 1 X, 2 anima, 3-4 acelera, 5 no se quita, 6 espejo, 7 fuera)
	ld (ix+007h),e		;831d   ; +0x07 estado (bit 7: ya preparado)
	ld a,(ix+005h)		;8320   ; +0x05 fraccion de la Y
	ld (ix+00dh),a		;8323   ; +0x0D velocidad X (baja)
	sub a			;8326
	ld (ix+00ah),a		;8327   ; +0x0A velocidad Y (alta)
	ld (ix+021h),a		;832a   ; +0x21 dano que hace
	bit 4,(ix+000h)		;832d   ; +0x00 tipo
	jr z,L_8339		;8331
	ld a,(ix+00fh)		;8333   ; +0x0F cuadros por paso de animacion
	and a			;8336
	jr nz,L_833C		;8337
L_8339:
	ld (ix+020h),a		;8339   ; +0x20 vida
L_833C:
	bit 3,(ix+009h)		;833c   ; +0x09 pasos de aceleracion por cuadro
	jr z,L_836C		;8340
	ld h,(ix+023h)		;8342   ; +0x23 dinero que deja
	ld l,(ix+022h)		;8345   ; +0x22 cuadros aturdido
L_8348:
	ld a,(hl)			;8348
	and a			;8349
	jr nz,L_8353		;834a
	inc hl			;834c
	ld a,(hl)			;834d   ; HL = la palabra de (HL)
	inc hl			;834e
	ld h,(hl)			;834f
	ld l,a			;8350
	jr L_8348		;8351
L_8353:
	inc hl			;8353
	ld (ix+023h),h		;8354   ; +0x23 dinero que deja
	ld (ix+022h),l		;8357   ; +0x22 cuadros aturdido
	ld (ix+01eh),a		;835a
	rlca			;835d
	rlca			;835e
	rlca			;835f
	and 003h		;8360
	ld b,a			;8362
	ld a,(ix+000h)		;8363   ; +0x00 tipo
	and 0fch		;8366
	or b			;8368
	ld (ix+000h),a		;8369   ; +0x00 tipo
L_836C:
	exx			;836c
	ld d,(ix+000h)		;836d   ; +0x00 tipo
	ld e,(ix+009h)		;8370   ; +0x09 pasos de aceleracion por cuadro
	exx			;8373
	ret			;8374
L_8375:
	ld bc,00000h		;8375
	and a			;8378
	ret z			;8379
	add a,(ix+004h)		;837a   ; +0x04 color del sprite
	dec a			;837d
	add a,a			;837e
	ld c,a			;837f
	ld hl,085adh		;8380
	add hl,bc			;8383
	ld c,(hl)			;8384
	inc hl			;8385
	ld b,(hl)			;8386
	ret			;8387
L_8388:
	ld a,(ix+002h)		;8388   ; +0x02 X
	add a,a			;838b
	jp z,L_83AF		;838c
	ld hl,0873bh		;838f
	ld c,a			;8392
	ld b,000h		;8393
	add hl,bc			;8395
	ld c,(hl)			;8396
	inc hl			;8397
	ld b,(hl)			;8398
	ld d,(ix+020h)		;8399   ; +0x20 vida
	call L_83B4		;839c
	inc d			;839f
	ld (ix+020h),d		;83a0   ; +0x20 vida
	add a,(ix+001h)		;83a3   ; +0x01 Y
	sub 00fh		;83a6
	jr nc,L_83AB		;83a8
	sub a			;83aa
L_83AB:
	ld (ix+00fh),a		;83ab   ; +0x0F cuadros por paso de animacion
	ret			;83ae
L_83AF:
	ld a,(ix+001h)		;83af   ; +0x01 Y
	jr L_83AB		;83b2
L_83B4:
	ld l,d			;83b4
	ld h,000h		;83b5
	add hl,bc			;83b7
	ld a,(hl)			;83b8
	bit 7,a		;83b9
	ret z			;83bb
	cp 080h		;83bc
	jp nz,L_83C5		;83be
	dec d			;83c1
	dec hl			;83c2
	ld a,(hl)			;83c3
	ret			;83c4
L_83C5:
	cp 081h		;83c5
	jp nz,L_83D4		;83c7
	inc hl			;83ca
	ld a,d			;83cb
	sub (hl)			;83cc
	ld d,a			;83cd
	ld l,d			;83ce
	ld h,000h		;83cf
	add hl,bc			;83d1
	ld a,(hl)			;83d2
	ret			;83d3
L_83D4:
	cp 082h		;83d4
	ret nz			;83d6
	ld d,000h		;83d7
	ld a,(bc)			;83d9
	ret			;83da
L_83DB:
	ld a,(ix+003h)		;83db   ; +0x03 patron del sprite
	ld e,a			;83de
	and 03fh		;83df
	add a,a			;83e1
	ret z			;83e2
	ld hl,086eeh		;83e3
	ld c,a			;83e6
	ld b,000h		;83e7
	add hl,bc			;83e9
	ld c,(hl)			;83ea
	inc hl			;83eb
	ld b,(hl)			;83ec
	ld d,(ix+021h)		;83ed   ; +0x21 dano que hace
	call L_83B4		;83f0
	inc d			;83f3
	ld (ix+021h),d		;83f4   ; +0x21 dano que hace
	bit 7,e		;83f7
	jp z,L_83FE		;83f9
	cpl			;83fc
	inc a			;83fd
L_83FE:
	cp 080h		;83fe
	ld b,000h		;8400
	ld c,a			;8402
	jr c,L_8406		;8403
	dec b			;8405
L_8406:
	ld l,(ix+016h)		;8406   ; +0x16 aceleracion Y
	ld h,(ix+017h)		;8409   ; +0x17 aceleracion X
	ld a,h			;840c   ; HL = 0?
	or l			;840d
	ret z			;840e
	ld a,h			;840f
	sbc hl,bc		;8410
	bit 6,e		;8412
	jr z,L_8425		;8414
	cp h			;8416
	jr z,L_8425		;8417
	bit 7,b		;8419
	jr z,L_8422		;841b
	dec h			;841d
	ld l,0ffh		;841e
	jr L_8425		;8420
L_8422:
	inc h			;8422
	ld l,000h		;8423
L_8425:
	ld (ix+016h),l		;8425   ; +0x16 aceleracion Y
	ld (ix+017h),h		;8428   ; +0x17 aceleracion X
	ret			;842b
L_842C:
	ld b,(ix+015h)		;842c   ; +0x15 destino X
	ld c,(ix+014h)		;842f   ; +0x14 destino Y
	ld h,(ix+017h)		;8432   ; +0x17 aceleracion X
	ld l,(ix+016h)		;8435   ; +0x16 aceleracion Y
	ld a,l			;8438
	or h			;8439
	ret z			;843a
	push hl			;843b
	sbc hl,bc		;843c
	pop hl			;843e
	ret z			;843f
	ld a,(ix+01fh)		;8440
	bit 7,a		;8443
	jr nz,L_8475		;8445
	jr c,L_8452		;8447
	cpl			;8449
	inc a			;844a
	add a,l			;844b
	ld l,a			;844c
	jr c,L_8467		;844d
	dec h			;844f
	jr L_8467		;8450
L_8452:
	add a,l			;8452
	ld l,a			;8453
	jr nc,L_8457		;8454
	inc h			;8456
L_8457:
	push hl			;8457
	and a			;8458
	sbc hl,bc		;8459
	pop hl			;845b
	jr z,L_846E		;845c
	jr c,L_846E		;845e
L_8460:
	ld (ix+017h),b		;8460   ; +0x17 aceleracion X
	ld (ix+016h),c		;8463   ; +0x16 aceleracion Y
	ret			;8466
L_8467:
	push hl			;8467
	and a			;8468
	sbc hl,bc		;8469
	pop hl			;846b
	jr c,L_8460		;846c
L_846E:
	ld (ix+017h),h		;846e   ; +0x17 aceleracion X
	ld (ix+016h),l		;8471   ; +0x16 aceleracion Y
	ret			;8474
L_8475:
	push af			;8475
	and 07fh		;8476
	ld d,b			;8478
	ld e,c			;8479
L_847A:
	srl d		;847a
	rr e		;847c
	dec a			;847e
	jp nz,L_847A		;847f
	pop af			;8482
	jr nc,L_8488		;8483
	add hl,de			;8485
	jr L_8457		;8486
L_8488:
	sbc hl,de		;8488
	jr L_8467		;848a
L_848C:
	ld a,(ix+01dh)		;848c
	and a			;848f
	ret z			;8490
	bit 7,a		;8491
	jr nz,L_849C		;8493
	add a,(ix+01eh)		;8495
	ld (ix+01eh),a		;8498
	ret			;849b
L_849C:
	ld a,(ix+016h)		;849c   ; +0x16 aceleracion Y
	rrca			;849f
	rrca			;84a0
	and 01fh		;84a1
	ld (ix+01eh),a		;84a3
	ret			;84a6
L_84A7:
	ld a,0b8h		;84a7
	ld (0e34ah),a		;84a9
	sub a			;84ac
	ld (0e34bh),a		;84ad
	ld (0e34ch),a		;84b0
	ld (0e34dh),a		;84b3
	ret			;84b6
L_84B7:
	ld b,(ix+000h)		;84b7   ; +0x00 tipo
	bit 5,b		;84ba
	call nz,L_84A7		;84bc
	ld a,b			;84bf
	and 003h		;84c0
	ret z			;84c2
	ld e,(ix+016h)		;84c3   ; +0x16 aceleracion Y
	ld d,(ix+017h)		;84c6   ; +0x17 aceleracion X
	ld a,e			;84c9
	or d			;84ca
	jr nz,L_84D0		;84cb
	ld (ix+00fh),a		;84cd   ; +0x0F cuadros por paso de animacion
L_84D0:
	bit 0,b		;84d0
	jr nz,L_84D7		;84d2
	ld de,00000h		;84d4
L_84D7:
	ld a,(ix+006h)		;84d7   ; +0x06 fraccion de la X
	ld c,a			;84da
	bit 1,b		;84db
	ld b,000h		;84dd
	jr nz,L_84EF		;84df
	ld hl,08515h		;84e1
	add hl,bc			;84e4
	ld a,(0e34ah)		;84e5
	or (hl)			;84e8
	ld (0e34ah),a		;84e9
	jp L_8500		;84ec
L_84EF:
	ld a,(ix+01eh)		;84ef
	ld (0e349h),a		;84f2
	ld hl,08512h		;84f5
	add hl,bc			;84f8
	ld a,(0e34ah)		;84f9
	and (hl)			;84fc
	ld (0e34ah),a		;84fd
L_8500:
	ld hl,0e34bh		;8500
	add hl,bc			;8503
	ld a,(ix+00fh)		;8504   ; +0x0F cuadros por paso de animacion
	ld (hl),a			;8507
	sla c		;8508
	ld hl,0e343h		;850a
	add hl,bc			;850d
	ld (hl),e			;850e
	inc hl			;850f
	ld (hl),d			;8510
	ret			;8511

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8512..0x8518  (6 bytes)
DATA_8512:
	defb 0f7h,0efh,0dfh,008h,010h,020h	; 8512

; ======================================================================
; CODIGO 0x8518..0x85ad  (149 bytes)
; ======================================================================


L_8518:
	sub a			;8518
	ld (0e342h),a		;8519
L_851C:
	push ix		;851c
	ld ix,0e350h		;851e
	ld de,00026h		;8522
	ld b,006h		;8525
	sub a			;8527
L_8528:
	ld (ix+000h),a		;8528   ; +0x00 tipo
	add ix,de		;852b
	djnz L_8528		;852d
	pop ix		;852f
	ld a,007h		;8531
	ld e,0bfh		;8533
	jp 00093h		;8535   ; BIOS WRTPSG - Writes data to PSG-register
L_8538:
	push bc			;8538
	push de			;8539
	push hl			;853a
	push ix		;853b
	di			;853d
	call L_8548		;853e
	ei			;8541
	pop ix		;8542
	pop hl			;8544
	pop de			;8545
	pop bc			;8546
	ret			;8547
L_8548:
	ld c,a			;8548
	add a,a			;8549
	ld e,a			;854a   ; DE = A
	ld d,000h		;854b
	ld hl,08854h		;854d
	add hl,de			;8550
	ld e,(hl)			;8551   ; DE = la palabra de (HL)
	inc hl			;8552
	ld d,(hl)			;8553
	ex de,hl			;8554
L_8555:
	ld a,(hl)			;8555
	inc hl			;8556
	and a			;8557
	jr nz,L_855B		;8558
	jp (hl)			;855a
L_855B:
	ld b,a			;855b
L_855C:
	ld a,(hl)			;855c
	inc hl			;855d
	push hl			;855e
	ld d,a			;855f
	add a,a			;8560   ; * 4
	add a,a			;8561
	add a,a			;8562
	add a,d			;8563
	add a,a			;8564
	add a,d			;8565
	add a,a			;8566
	ld e,a			;8567   ; DE = A
	ld d,000h		;8568
	ld hl,0e350h		;856a
	add hl,de			;856d
	push hl			;856e
	pop ix		;856f
	ex de,hl			;8571
	pop hl			;8572
	ld a,(hl)			;8573
	and a			;8574
	jr z,L_859E		;8575
	ld a,(de)			;8577
	bit 6,a		;8578
	ret nz			;857a
	ld (ix+01ch),c		;857b
	ld a,b			;857e
	ld bc,00009h		;857f
	ldir		;8582
	ld b,a			;8584
	ld c,(ix+01ch)		;8585
	sub a			;8588
	ld (ix+009h),a		;8589   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+00ah),a		;858c   ; +0x0A velocidad Y (alta)
	ld (ix+01dh),a		;858f
	ld (ix+01eh),a		;8592
	inc a			;8595
	ld (ix+00dh),a		;8596   ; +0x0D velocidad X (baja)
	ld (ix+00bh),a		;8599   ; +0x0B velocidad Y (baja)
	jr L_85A0		;859c
L_859E:
	ld (de),a			;859e
	inc hl			;859f
L_85A0:
	djnz L_855C		;85a0
	ret			;85a2
L_85A3:
	add a,a			;85a3
	ld h,000h		;85a4
	ld l,a			;85a6
	add hl,bc			;85a7
	ld a,(hl)			;85a8   ; HL = la palabra de (HL)
	inc hl			;85a9
	ld h,(hl)			;85aa
	ld l,a			;85ab
	ret			;85ac

; ----------------------------------------------------------------------
; DATOS sin identificar  0x85ad..0x869d  (240 bytes)
DATA_85AD:
	defb 0fch,00fh,01ch,00fh,040h,00eh,074h,00dh,0b4h,00ch,0fch,00bh,050h,00bh,0ach,00ah	; 85ad  ....@.t.....P...
	defb 014h,00ah,084h,009h,0fch,008h,078h,008h,0feh,007h,08eh,007h,020h,007h,0bah,006h	; 85bd  ......x..... ...
	defb 05ah,006h,0feh,005h,0a8h,005h,056h,005h,00ah,005h,0c2h,004h,07eh,004h,03ch,004h	; 85cd  Z.....V.....~.<.
	defb 0ffh,003h,0c7h,003h,090h,003h,05dh,003h,02dh,003h,0ffh,002h,0d4h,002h,0abh,002h	; 85dd  ......].-.......
	defb 085h,002h,061h,002h,03fh,002h,01eh,002h,0ffh,001h,0e3h,001h,0c8h,001h,0aeh,001h	; 85ed  ..a.?...........
	defb 096h,001h,07fh,001h,06ah,001h,055h,001h,042h,001h,030h,001h,01fh,001h,00fh,001h	; 85fd  ....j.U.B.0.....
	defb 0ffh,000h,0f1h,000h,0e4h,000h,0d7h,000h,0cbh,000h,0bfh,000h,0b5h,000h,0aah,000h	; 860d  ................
	defb 0a1h,000h,098h,000h,08fh,000h,087h,000h,07fh,000h,078h,000h,072h,000h,06bh,000h	; 861d  ..........x.r.k.
	defb 065h,000h,05fh,000h,05ah,000h,055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h	; 862d  e._.Z.U.P.L.G.C.
	defb 03fh,000h,03ch,000h,039h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h	; 863d  ?.<.9.5.2./.-.*.
	defb 028h,000h,026h,000h,023h,000h,021h,000h,01fh,000h,01eh,000h,01ch,000h,01ah,000h	; 864d  (.&.#.!.........
	defb 019h,000h,017h,000h,016h,000h,015h,000h,014h,000h,013h,000h,011h,000h,010h,000h	; 865d  ................
	defb 00fh,000h,00fh,000h,00eh,000h,00dh,000h,00ch,000h,00bh,000h,00bh,000h,00ah,000h	; 866d  ................
	defb 00ah,000h,009h,000h,008h,000h,008h,000h,007h,000h,007h,000h,007h,000h,006h,000h	; 867d  ................
	defb 006h,000h,005h,000h,005h,000h,005h,000h,005h,000h,004h,000h,004h,000h,004h,000h	; 868d  ................

; ======================================================================
; CODIGO 0x869d..0x86d2  (53 bytes)
; ======================================================================


L_869D:
	ld a,003h		;869d
L_869F:
	ld (0e342h),a		;869f
	ret			;86a2
L_86A3:
	ld a,001h		;86a3
	jr L_869F		;86a5
L_86A7:
	di			;86a7
	push bc			;86a8
	push de			;86a9
	push ix		;86aa
	ld de,00026h		;86ac
	ld b,003h		;86af
	ld ix,0e350h		;86b1
L_86B5:
	set 5,(ix+009h)		;86b5   ; +0x09 pasos de aceleracion por cuadro
	set 4,(ix+009h)		;86b9   ; +0x09 pasos de aceleracion por cuadro
	ld (ix+019h),000h		;86bd   ; +0x19 sprites que gasta
	ld (ix+01ah),000h		;86c1   ; +0x1A cuadros sin poder ser herido / tipo que sale
	ld (ix+018h),a		;86c5   ; +0x18 dano recibido
	add ix,de		;86c8
	djnz L_86B5		;86ca
	pop ix		;86cc
	pop de			;86ce
	pop bc			;86cf
	ei			;86d0
	ret			;86d1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x86d2..0xaf14  (10306 bytes)
DATA_86D2:
	defb 001h,002h,003h,004h,006h,008h,00ch,010h,018h,020h,030h,040h,060h,080h,0c0h,000h	; 86d2  ......... 0@`...
	defb 009h,012h,01eh,024h,02ah,048h,054h,090h,00fh,036h,021h,03ch,04eh,05ah,0f8h,086h	; 86e2  ...$*HT..6!<NZ..
	defb 001h,087h,023h,087h,030h,087h,002h,001h,000h,0ffh,0feh,0ffh,000h,001h,082h,000h	; 86f2  ..#.0...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8702  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,0feh,000h,000h,001h,081h	; 8712  ................
	defb 008h,000h,000h,000h,001h,000h,000h,000h,000h,000h,0ffh,000h,000h,082h,008h,00ch	; 8722  ................
	defb 010h,00ch,008h,000h,0f8h,0f4h,0f0h,0f4h,0f8h,000h,082h,053h,087h,081h,087h,08ch	; 8732  ...........S....
	defb 087h,095h,087h,0bdh,087h,0cch,087h,0cfh,087h,0edh,087h,0fah,087h,037h,088h,0d8h	; 8742  .............7..
	defb 088h,000h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 8752  ................
	defb 00fh,00fh,00fh,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah	; 8762  ................
	defb 00ah,00ah,009h,009h,009h,009h,008h,008h,008h,007h,007h,005h,005h,000h,080h,00fh	; 8772  ................
	defb 00eh,00dh,00ch,00bh,00ah,008h,006h,004h,000h,080h,00fh,00dh,00bh,00ah,00ah,00ah	; 8782  ................
	defb 008h,000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh	; 8792  ................
	defb 00bh,00bh,00bh,00bh,00ah,00ah,00ah,009h,009h,009h,008h,008h,008h,007h,007h,007h	; 87a2  ................
	defb 006h,006h,006h,005h,005h,004h,004h,003h,003h,000h,080h,00dh,00eh,00fh,00fh,00eh	; 87b2  ................
	defb 00eh,00dh,00dh,00ch,00ch,00bh,00ah,009h,008h,080h,000h,00fh,080h,008h,00ch,00fh	; 87c2  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00eh,00eh	; 87d2  ................
	defb 00eh,00dh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00ah,080h,008h,00bh,00dh,00eh,00fh	; 87e2  ................
	defb 00fh,00fh,00eh,00dh,00ch,00bh,00ah,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch	; 87f2  ................
	defb 00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ah	; 8802  ................
	defb 00ah,00ah,00ah,009h,009h,009h,009h,008h,008h,008h,008h,007h,007h,007h,007h,006h	; 8812  ................
	defb 006h,006h,006h,005h,005h,005h,005h,004h,004h,004h,004h,003h,003h,003h,003h,002h	; 8822  ................
	defb 002h,002h,002h,001h,080h,00ah,00ch,00eh,00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh	; 8832  ................
	defb 00ch,080h,001h,005h,001h,00fh,002h,000h,010h,002h,000h,04fh,088h,025h,0e2h,027h	; 8842  ...........O.%.'
	defb 029h,02ch,031h,082h,0f3h,088h,0f3h,089h,06dh,08bh,009h,08ch,054h,08dh,03eh,08eh	; 8852  ),1.....m...T.>.
	defb 0b0h,0a4h,0f9h,0a5h,0edh,0a6h,0bbh,0a7h,065h,0a8h,09dh,0a9h,0dfh,0aah,009h,093h	; 8862  ........e.......
	defb 0c6h,093h,0bah,094h,067h,095h,09eh,096h,059h,097h,0dbh,0a1h,070h,098h,0a2h,08fh	; 8872  ....g...Y...p...
	defb 021h,090h,09ah,090h,07bh,091h,012h,092h,00eh,0ach,048h,0adh,031h,09ah,05eh,09ah	; 8882  !...{.....H.1.^.
	defb 0c4h,09ah,0e7h,09bh,05dh,09eh,074h,09eh,08dh,09eh,0a6h,09eh,0bfh,09eh,0e5h,09eh	; 8892  ....].t.........
	defb 0f7h,09eh,011h,09fh,029h,09fh,040h,09fh,057h,09fh,078h,09fh,092h,09fh,0bbh,09fh	; 88a2  ....).@.W.x.....
	defb 0ceh,09fh,0e2h,09fh,0fah,09fh,010h,0a0h,025h,0a0h,045h,0a0h,05ah,0a0h,07bh,0a0h	; 88b2  ........%.E.Z.{.
	defb 090h,0a0h,0bdh,0a0h,001h,0a1h,01ah,0a1h,034h,0a1h,04ch,0a1h,065h,0a1h,07eh,0a1h	; 88c2  ........4.L.e.~.
	defb 095h,0a1h,0aeh,0a1h,0c5h,0a1h,00ch,00ch,00ch,00dh,00dh,00dh,00eh,00eh,00eh,00fh	; 88d2  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00ah,00ah	; 88e2  ................
	defb 080h,003h,000h,001h,00eh,009h,000h,004h,002h,000h,012h,089h,001h,001h,00ah,004h	; 88f2  ................
	defb 000h,0f8h,002h,001h,07ch,089h,002h,001h,00eh,004h,000h,0ech,002h,002h,0b2h,089h	; 8902  ....|...........
	defb 035h,0e5h,031h,0e7h,031h,031h,0e5h,033h,035h,036h,0e7h,035h,033h,031h,035h,0e5h	; 8912  5.1.11.356.5315.
	defb 031h,0e7h,031h,031h,0e5h,033h,035h,033h,0ebh,03ah,0e5h,036h,0e7h,036h,036h,0e5h	; 8922  1.11.353.:.6.66.
	defb 038h,03ah,03dh,0e7h,03ch,03ah,038h,03dh,0e5h,03bh,03dh,03fh,040h,03fh,03dh,03bh	; 8932  8:=.<:8=..=?@?=.
	defb 03ch,0e9h,03fh,040h,0e5h,03fh,0e7h,03dh,03fh,0e5h,040h,0e7h,03fh,0e9h,03bh,044h	; 8942  <.?@.?.=?.@.?..D
	defb 0e5h,042h,0e7h,040h,040h,0e5h,042h,044h,042h,0e9h,03fh,03dh,0e5h,038h,0e7h,035h	; 8952  .B.@@.BDB.?=.8.5
	defb 035h,0e5h,036h,038h,03bh,036h,0e7h,033h,033h,0e5h,035h,036h,038h,035h,0e7h,031h	; 8962  5.68.6.33.5685.1
	defb 031h,0e5h,033h,035h,033h,0e9h,02fh,080h,012h,089h,08dh,010h,020h,031h,0e3h,03dh	; 8972  1.353./..... 1.=
	defb 038h,031h,02ch,038h,031h,03dh,092h,092h,089h,081h,010h,07fh,089h,080h,07ch,089h	; 8982  81,81=........|.
	defb 002h,000h,0feh,000h,002h,000h,0feh,000h,0feh,000h,0ffh,000h,005h,000h,0feh,000h	; 8992  ................
	defb 0f9h,000h,0fdh,002h,001h,000h,002h,000h,007h,000h,0feh,000h,002h,000h,0feh,000h	; 89a2  ................
	defb 08dh,010h,006h,025h,0e5h,031h,02ch,025h,038h,02ch,031h,025h,092h,0e4h,089h,081h	; 89b2  ...%.1,%8,1%....
	defb 010h,0b5h,089h,025h,031h,02ch,025h,027h,033h,02eh,027h,089h,0ffh,08dh,010h,009h	; 89c2  ...%1,%'3.'.....
	defb 025h,031h,02ch,025h,038h,02ch,031h,025h,092h,0eah,089h,081h,010h,0d2h,089h,080h	; 89d2  %1,%8,1%........
	defb 0b2h,089h,001h,002h,007h,0feh,002h,0feh,002h,0feh,002h,0feh,0feh,0ffh,005h,0feh	; 89e2  ................
	defb 0f9h,003h,000h,001h,00fh,00ah,000h,0fbh,002h,000h,012h,08ah,001h,001h,00eh,009h	; 89f2  ................
	defb 000h,0fbh,002h,001h,0bbh,08ah,002h,001h,00eh,009h,000h,0fbh,002h,002h,020h,08bh	; 8a02  .............. .
	defb 000h,0ebh,000h,000h,000h,000h,000h,000h,000h,08dh,010h,002h,031h,0e9h,038h,033h	; 8a12  ............1.83
	defb 0e5h,000h,0e3h,044h,044h,0f4h,031h,0e9h,038h,03dh,0f2h,038h,0e3h,036h,038h,0e9h	; 8a22  ...DD.1.8=.8.68.
	defb 034h,03bh,039h,0e7h,03bh,03dh,039h,039h,0e9h,040h,040h,0f2h,03bh,0e3h,039h,03bh	; 8a32  4.9..=99.@@...9.
	defb 0e9h,081h,010h,099h,08ah,08dh,010h,002h,02ch,0e7h,031h,036h,0e5h,035h,033h,031h	; 8a42  ........,.16.531
	defb 033h,0ebh,02ch,0e7h,031h,036h,0e5h,035h,033h,031h,038h,0ebh,031h,0e7h,038h,03dh	; 8a52  3.,.16.5318.1.8=
	defb 0e5h,03bh,03ah,036h,038h,0e9h,033h,036h,0e5h,035h,033h,031h,035h,033h,031h,030h	; 8a62  ..:68.36.5315310
	defb 02fh,0ebh,089h,00ch,081h,010h,04ah,08ah,089h,0e8h,000h,0ebh,087h,00dh,000h,0e7h	; 8a72  /.....J.........
	defb 041h,03dh,038h,000h,0ebh,000h,0e7h,042h,03fh,03bh,000h,0ebh,000h,047h,0e9h,045h	; 8a82  A=8....B?....G.E
	defb 044h,042h,087h,00fh,080h,01bh,08ah,03dh,044h,042h,0e7h,041h,03fh,03bh,03dh,0e9h	; 8a92  DB.....=DB.A?.=.
	defb 044h,042h,0e5h,000h,0e3h,047h,047h,0f4h,040h,0e9h,047h,045h,0e7h,047h,049h,045h	; 8aa2  DB...GG.@.GE.GIE
	defb 047h,0e9h,040h,044h,0e9h,042h,080h,01eh,08ah,08dh,010h,004h,02ch,0e7h,031h,036h	; 8ab2  G.@D.B......,.16
	defb 0e5h,035h,033h,031h,033h,0e7h,035h,036h,033h,02ch,031h,036h,0e5h,035h,033h,031h	; 8ac2  .5313.563,16.531
	defb 038h,0e9h,033h,02fh,0e7h,034h,039h,0e5h,038h,036h,034h,036h,0e7h,038h,039h,036h	; 8ad2  8.3/.49.8646.896
	defb 034h,0e7h,039h,03eh,0e5h,03dh,03bh,039h,03bh,0e7h,03dh,03eh,03bh,092h,069h,08bh	; 8ae2  4.9>.=.9..=>..i.
	defb 081h,010h,0beh,08ah,08dh,010h,008h,025h,0f1h,025h,0e3h,025h,0f1h,025h,0e3h,025h	; 8af2  .......%.%.%.%.%
	defb 0f1h,025h,0e3h,025h,0f1h,025h,0e3h,023h,0f1h,023h,0e3h,023h,0f1h,023h,0e3h,023h	; 8b02  .%.%.%.#.#.#.#.#
	defb 0f1h,023h,0e3h,023h,0f1h,023h,0e3h,081h,010h,0f9h,08ah,080h,0bbh,08ah,08dh,010h	; 8b12  .#.#.#..........
	defb 030h,025h,0e4h,025h,025h,025h,0e7h,025h,0e4h,025h,025h,025h,0e7h,092h,039h,08bh	; 8b22  0%.%%%.%.%%%..9.
	defb 081h,010h,023h,08bh,080h,020h,08bh,0f6h,0feh,002h,0feh,002h,0feh,002h,0feh,002h	; 8b32  ..#.. ..........
	defb 0feh,002h,0feh,002h,0feh,002h,0feh,002h,002h,003h,002h,005h,0feh,002h,0feh,0f6h	; 8b42  ................
	defb 002h,003h,002h,005h,0feh,002h,0feh,0f6h,002h,003h,002h,005h,0feh,002h,0feh,0f6h	; 8b52  ................
	defb 002h,003h,002h,005h,0feh,002h,0feh,0f4h,00ch,0f4h,00ch,003h,000h,001h,00dh,009h	; 8b62  ................
	defb 000h,000h,005h,000h,08ch,08bh,001h,001h,00dh,004h,000h,000h,005h,001h,0c0h,08bh	; 8b72  ................
	defb 002h,001h,00fh,00bh,000h,000h,005h,002h,0f4h,08bh,038h,0e4h,044h,043h,038h,044h	; 8b82  ..........8.DC8D
	defb 043h,038h,044h,043h,038h,044h,043h,039h,045h,044h,039h,045h,044h,039h,045h,044h	; 8b92  C8DC8DC9ED9ED9ED
	defb 039h,045h,044h,03bh,047h,046h,03bh,047h,046h,03bh,047h,046h,03bh,047h,046h,03ch	; 8ba2  9ED.GF.GF.GF.GF<
	defb 048h,047h,03ch,048h,047h,03ch,048h,047h,048h,047h,046h,080h,08ch,08bh,03dh,0e4h	; 8bb2  HG<HG<HGHGF...=.
	defb 038h,03ch,03dh,038h,03ch,03dh,038h,03ch,03dh,038h,03ch,03eh,038h,03dh,03eh,038h	; 8bc2  8<=8<=8<=8<>8=>8
	defb 03dh,03eh,038h,03dh,03eh,038h,03dh,040h,039h,03fh,040h,039h,03fh,040h,039h,03fh	; 8bd2  =>8=>8=@9?@9?@9?
	defb 040h,039h,03fh,042h,03bh,041h,042h,03bh,041h,042h,03bh,041h,042h,03bh,041h,080h	; 8be2  @9?B.AB.AB.AB.A.
	defb 0c0h,08bh,025h,0e7h,028h,02bh,02ch,026h,025h,024h,0e9h,028h,0e7h,02bh,02eh,02fh	; 8bf2  ..%.(+,&%$.(.+./
	defb 030h,02fh,02eh,0e9h,080h,0f4h,08bh,003h,000h,001h,00fh,009h,000h,0f7h,002h,000h	; 8c02  0/..............
	defb 028h,08ch,001h,001h,00eh,002h,000h,0f7h,002h,001h,0c5h,08ch,002h,001h,00fh,004h	; 8c12  (...............
	defb 000h,0f7h,002h,002h,029h,08dh,03fh,0e5h,041h,03dh,041h,03ch,041h,03ah,041h,038h	; 8c22  ....).?.A=A<A:A8
	defb 041h,036h,041h,038h,041h,03ah,041h,03ch,0ebh,03fh,0e5h,041h,03dh,041h,03ch,041h	; 8c32  A6A8A:A<.?.A=A<A
	defb 03ah,041h,038h,041h,036h,041h,035h,041h,033h,041h,035h,0ebh,036h,0e5h,035h,033h	; 8c42  :A8A6A5A3A5.6.53
	defb 035h,036h,035h,036h,038h,03ah,038h,03ah,03ch,03dh,03ch,03dh,03fh,03ch,0e9h,035h	; 8c52  56568:8:<=<=?<.5
	defb 036h,0e5h,035h,033h,035h,036h,035h,036h,038h,03ah,038h,03ah,03ch,03dh,03ch,03dh	; 8c62  6.5356568:8:<=<=
	defb 03fh,041h,0e9h,048h,088h,00ah,08ah,0ffh,042h,0e5h,041h,03fh,042h,041h,03fh,042h	; 8c72  ?A.H....B.A?BA?B
	defb 041h,042h,041h,03fh,042h,041h,03fh,042h,041h,041h,03fh,03dh,041h,03fh,03dh,041h	; 8c82  ABA?BA?BAA?=A?=A
	defb 03fh,041h,03fh,03dh,041h,03fh,03dh,041h,03fh,042h,041h,03fh,042h,041h,03fh,042h	; 8c92  ?A?=A?=A?BA?BA?B
	defb 041h,042h,041h,03fh,042h,041h,03fh,042h,041h,044h,042h,041h,044h,042h,041h,044h	; 8ca2  ABA?BA?BADBADBAD
	defb 042h,042h,041h,03fh,042h,041h,03fh,042h,03fh,08ah,001h,088h,009h,041h,0e9h,048h	; 8cb2  BBA?BA?B?....A.H
	defb 080h,028h,08ch,08dh,010h,002h,033h,0e3h,035h,031h,035h,030h,035h,02eh,035h,02ch	; 8cc2  .(....3.51505.5,
	defb 035h,02ah,035h,029h,035h,027h,035h,02ah,029h,02ch,029h,02eh,029h,030h,029h,031h	; 8cd2  5*5)5'5*),).)0)1
	defb 029h,033h,029h,035h,029h,036h,029h,035h,029h,038h,02ch,03ch,030h,041h,035h,044h	; 8ce2  )3)5)6)5)8,<0A5D
	defb 038h,041h,035h,03ch,030h,038h,02ch,081h,010h,0c8h,08ch,08dh,010h,00fh,033h,027h	; 8cf2  8A5<08,.......3'
	defb 03ah,02eh,033h,027h,03fh,033h,033h,027h,03ah,02eh,033h,027h,033h,03fh,092h,01ah	; 8d02  :.3'?33':.3'3?..
	defb 08dh,081h,010h,000h,08dh,080h,0c5h,08ch,0feh,0ffh,0feh,002h,000h,001h,000h,0ffh	; 8d12  ................
	defb 000h,001h,002h,000h,0feh,002h,000h,08dh,010h,015h,01dh,0e5h,029h,01dh,029h,01dh	; 8d22  ............).).
	defb 029h,01dh,029h,092h,03fh,08dh,081h,010h,02ch,08dh,080h,029h,08dh,000h,0ffh,0feh	; 8d32  ).).?...,..)....
	defb 002h,000h,001h,000h,0ffh,000h,001h,002h,000h,0feh,002h,000h,0feh,000h,000h,000h	; 8d42  ................
	defb 000h,000h,003h,000h,001h,00eh,00ah,043h,00ch,002h,000h,073h,08dh,001h,001h,00dh	; 8d52  .......C...s....
	defb 00ah,000h,000h,002h,001h,0c3h,08dh,002h,001h,00eh,009h,000h,000h,002h,002h,0efh	; 8d62  ................
	defb 08dh,035h,0e9h,033h,035h,031h,033h,031h,033h,0ebh,036h,0e9h,035h,036h,033h,035h	; 8d72  .5.351313.6.5635
	defb 0f4h,035h,0e7h,033h,0f4h,033h,0e7h,031h,0f4h,030h,0e7h,02eh,0e9h,036h,035h,0ebh	; 8d82  .5.3.3.1.0...65.
	defb 03ah,0e9h,035h,0e7h,03ah,038h,0ebh,03ch,0e9h,038h,03bh,0f4h,03ah,0e7h,038h,036h	; 8d92  :.5.:8.<.8..:.86
	defb 035h,033h,035h,0ebh,033h,0f4h,033h,0e7h,036h,0ebh,089h,00ch,000h,0f1h,042h,0e3h	; 8da2  535.3.3.6.....B.
	defb 041h,03fh,03dh,03ch,03ah,038h,036h,035h,033h,031h,030h,02eh,089h,0f4h,080h,073h	; 8db2  A?=<:865310....s
	defb 08dh,02ah,0e7h,02eh,031h,035h,031h,02eh,02ah,02eh,029h,02ch,030h,033h,030h,02ch	; 8dc2  .*..151.*.),030,
	defb 029h,02ch,02fh,033h,036h,03bh,036h,033h,02fh,033h,02ch,031h,035h,038h,02ch,02fh	; 8dd2  ),/36.63/3,158,/
	defb 033h,036h,02ah,02eh,031h,036h,031h,036h,03ah,031h,080h,0c3h,08dh,08dh,010h,002h	; 8de2  36*.1616:1......
	defb 01eh,0e9h,025h,0e7h,01eh,01eh,0e9h,025h,0e7h,01eh,01dh,0e9h,024h,01dh,0ebh,023h	; 8df2  ..%....%....$..#
	defb 0e9h,027h,0e7h,023h,023h,0e9h,027h,0e7h,023h,025h,0e9h,029h,0e7h,025h,027h,025h	; 8e02  .'.##.'.#%.).%'%
	defb 023h,027h,01eh,0ebh,081h,010h,032h,08eh,089h,018h,042h,0e3h,041h,03fh,03dh,03ch	; 8e12  #'....2...B.A?=<
	defb 03ah,038h,036h,035h,033h,031h,030h,02eh,02ch,02ah,029h,089h,000h,080h,0efh,08dh	; 8e22  :865310.,*).....
	defb 089h,00ch,042h,0e7h,03dh,042h,046h,089h,000h,080h,0f2h,08dh,003h,002h,001h,00fh	; 8e32  ..B.=BF.........
	defb 004h,000h,00ch,002h,000h,05dh,08eh,003h,001h,00ch,004h,000h,000h,002h,001h,0c7h	; 8e42  .....]..........
	defb 08eh,004h,001h,00eh,004h,000h,000h,002h,002h,061h,08fh,02ch,0e3h,000h,035h,0e5h	; 8e52  .........a.,..5.
	defb 000h,0e3h,033h,031h,0e5h,033h,035h,036h,02ch,0e3h,000h,033h,0e5h,000h,0e3h,031h	; 8e62  ..31.356,..3...1
	defb 030h,0e5h,031h,033h,035h,02ch,0e3h,000h,035h,0e5h,000h,0e3h,033h,031h,0e5h,033h	; 8e72  0.135,..5...31.3
	defb 035h,036h,02ch,0e3h,000h,033h,0e5h,000h,0e3h,031h,030h,0e5h,031h,0e7h,031h,033h	; 8e82  56,..3...10.1.13
	defb 0f1h,036h,0e5h,035h,0e3h,033h,0e5h,035h,0e7h,031h,0e3h,000h,02ch,000h,033h,0f1h	; 8e92  .6.5.3.5.1..,.3.
	defb 036h,0e5h,035h,0e3h,033h,0e5h,035h,0e7h,038h,033h,0f1h,036h,0e5h,035h,0e3h,033h	; 8ea2  6.5.3.5.83.6.5.3
	defb 0e5h,035h,0e7h,031h,0e3h,000h,02ch,000h,034h,034h,000h,034h,034h,0e5h,033h,031h	; 8eb2  .5.1..,.44.44.31
	defb 0e7h,031h,080h,05dh,08eh,031h,0e5h,031h,0e3h,031h,031h,0e5h,031h,0e3h,031h,033h	; 8ec2  .1.].1.1.11.1.13
	defb 0e5h,033h,0e3h,033h,033h,0e5h,02ch,0e5h,02ch,0e3h,02ch,02ch,0e5h,02ch,0e3h,02ch	; 8ed2  .3.33.,.,.,,.,.,
	defb 031h,0e5h,031h,0e3h,031h,03dh,031h,031h,0e5h,031h,0e3h,031h,031h,0e5h,031h,0e3h	; 8ee2  1.1.1=11.1.11.1.
	defb 031h,033h,0e5h,033h,0e3h,033h,033h,0e5h,02ch,0e5h,02ch,0e3h,02ch,02ch,0e5h,02ch	; 8ef2  13.3.33.,.,.,,.,
	defb 0e3h,02ch,031h,0e5h,031h,0e3h,031h,031h,0e5h,03dh,0e3h,031h,02fh,0e5h,02fh,0e3h	; 8f02  .,1.1.11.=.1/./.
	defb 02fh,02fh,0e5h,02fh,0e3h,02fh,031h,0e5h,031h,0e3h,031h,031h,0e5h,031h,0e3h,031h	; 8f12  //././1.1.11.1.1
	defb 02fh,0e5h,02fh,0e3h,02fh,02fh,0e5h,02fh,0e3h,02fh,031h,0e5h,031h,0e3h,031h,031h	; 8f22  /././/././1.1.11
	defb 0e5h,03dh,0e3h,031h,02fh,0e5h,02fh,0e3h,02fh,02fh,0e5h,02fh,0e3h,02fh,031h,0e5h	; 8f32  .=.1/././/././1.
	defb 031h,0e3h,031h,031h,0e5h,031h,0e3h,031h,02fh,0e5h,02fh,0e3h,02fh,02fh,0e5h,02fh	; 8f42  1.11.1.1/././/./
	defb 0e3h,02fh,031h,0e5h,031h,0e3h,031h,031h,0e5h,03dh,0e3h,031h,080h,0c7h,08eh,019h	; 8f52  ./1.1.11.=.1....
	defb 0e5h,025h,019h,025h,01bh,027h,033h,020h,02ch,020h,02ch,025h,019h,031h,019h,025h	; 8f62  .%.%.'3 , ,%.1.%
	defb 019h,025h,01bh,027h,033h,020h,02ch,020h,02ch,019h,025h,025h,019h,017h,023h,017h	; 8f72  .%.'3 , ,.%%..#.
	defb 023h,019h,025h,019h,025h,017h,023h,017h,023h,019h,025h,031h,025h,017h,023h,017h	; 8f82  #.%.%.#.#.%1%.#.
	defb 023h,019h,025h,019h,025h,015h,021h,015h,014h,019h,025h,031h,025h,080h,061h,08fh	; 8f92  #.%.%.!...%1%.a.
	defb 003h,000h,001h,00fh,002h,000h,0fbh,002h,000h,0c1h,08fh,001h,001h,00ch,006h,044h	; 8fa2  ...............D
	defb 0efh,002h,001h,0e7h,08fh,002h,003h,00fh,002h,000h,0fbh,002h,002h,0f7h,08fh,096h	; 8fb2  ................
	defb 0efh,022h,0e5h,023h,022h,023h,022h,023h,022h,023h,01fh,020h,01fh,020h,01fh,020h	; 8fc2  .".#"#"#"#. . .
	defb 01fh,020h,025h,026h,025h,026h,025h,026h,025h,026h,027h,028h,027h,028h,027h,028h	; 8fd2  . %&%&%&%&'('('(
	defb 027h,028h,080h,0c3h,08fh,096h,0efh,084h,010h,031h,0ebh,038h,034h,03bh,03ah,036h	; 8fe2  '(.......1.84.:6
	defb 039h,033h,080h,0ebh,08fh,096h,0efh,097h,012h,090h,08dh,010h,004h,016h,0e5h,016h	; 8ff2  93..............
	defb 016h,016h,016h,016h,016h,016h,092h,01dh,090h,081h,010h,0ffh,08fh,080h,0fch,08fh	; 9002  ................
	defb 066h,066h,020h,020h,066h,020h,066h,066h,000h,012h,090h,0fbh,002h,006h,0fdh,003h	; 9012  ff  f ff........
	defb 000h,001h,00eh,004h,000h,018h,002h,000h,040h,090h,001h,001h,00dh,004h,000h,00ch	; 9022  ........@.......
	defb 002h,001h,064h,090h,002h,001h,00eh,004h,000h,000h,002h,002h,086h,090h,031h,0e5h	; 9032  ..d...........1.
	defb 02ch,033h,02ch,030h,031h,02ch,035h,02ch,036h,02ch,033h,035h,02ch,033h,02ch,031h	; 9042  ,3,01,5,6,35,3,1
	defb 02ch,033h,02ch,030h,031h,02ch,035h,02ch,036h,02ch,033h,035h,02ch,033h,02ch,080h	; 9052  ,3,01,5,6,35,3,.
	defb 040h,090h,025h,0e7h,02ch,029h,035h,033h,031h,030h,033h,031h,030h,02eh,031h,030h	; 9062  @.%.,)5310310.10
	defb 02eh,02ch,000h,025h,02ch,029h,035h,033h,031h,030h,033h,036h,035h,036h,038h,035h	; 9072  .,.%,)5310365685
	defb 0ebh,080h,064h,090h,020h,0e9h,02ch,029h,02ah,027h,02ah,029h,025h,020h,02ch,029h	; 9082  ..d. .,)*'*)% ,)
	defb 02ah,027h,030h,02ch,000h,080h,086h,090h,003h,000h,001h,00eh,006h,041h,018h,001h	; 9092  *'0,.........A..
	defb 000h,0b9h,090h,001h,001h,00ch,006h,041h,018h,001h,001h,0e8h,090h,002h,001h,00eh	; 90a2  .......A........
	defb 008h,000h,018h,001h,002h,04dh,091h,096h,09ah,025h,0e7h,027h,029h,029h,02ah,029h	; 90b2  .....M...%.'))*)
	defb 029h,027h,025h,024h,025h,022h,025h,027h,029h,029h,02ah,029h,02ch,02ah,029h,029h	; 90c2  )'%$%"%'))*),*))
	defb 0f6h,027h,0e7h,029h,02ah,02ah,02ch,02eh,02eh,02ch,02ah,02ah,029h,027h,029h,0f6h	; 90d2  .'.)**,..,**)').
	defb 025h,027h,0f8h,080h,0bbh,090h,096h,09ah,000h,0f2h,025h,0e7h,027h,029h,029h,02ah	; 90e2  %'........%.'))*
	defb 029h,029h,027h,025h,024h,025h,022h,025h,027h,029h,029h,02ah,029h,02ch,02ah,029h	; 90f2  ))'%$%"%'))*),*)
	defb 029h,0e5h,029h,02eh,029h,029h,029h,030h,029h,000h,0e7h,000h,027h,029h,02ah,02ah	; 9102  ).).)))0)...')**
	defb 02ch,02eh,02eh,02ch,02ah,02ah,029h,027h,029h,0e5h,02ch,031h,029h,02ch,031h,029h	; 9112  ,..,**)').,1),1)
	defb 02ch,031h,029h,02ch,031h,025h,029h,02ch,025h,029h,02ch,025h,029h,02ch,025h,029h	; 9122  ,1),1%),%),%),%)
	defb 02ch,027h,02bh,02eh,027h,02bh,02eh,027h,02bh,02eh,027h,02bh,02eh,033h,037h,03ah	; 9132  ,'+.'+.'+.'+.37:
	defb 033h,037h,03ah,033h,037h,03ah,000h,0f2h,080h,0ech,090h,096h,09ah,08dh,010h,009h	; 9142  37:37:..........
	defb 016h,0e7h,019h,01dh,081h,010h,052h,091h,08dh,010h,004h,017h,01bh,01eh,081h,010h	; 9152  ......R.........
	defb 05dh,091h,08dh,010h,004h,019h,01dh,020h,081h,010h,067h,091h,08dh,010h,004h,01bh	; 9162  ]...... ..g.....
	defb 01fh,022h,081h,010h,071h,091h,080h,04fh,091h,002h,000h,001h,00eh,00ah,041h,000h	; 9172  ."..q..O......A.
	defb 002h,000h,090h,091h,001h,001h,00fh,002h,000h,0f4h,002h,001h,0e6h,091h,096h,0cdh	; 9182  ................
	defb 030h,0e5h,031h,0e3h,030h,02eh,0e5h,030h,0e3h,02eh,02dh,0e5h,029h,02dh,02eh,030h	; 9192  0.1.0..0..-.)-.0
	defb 031h,0e3h,030h,02eh,0e5h,030h,0e3h,02eh,02dh,0e5h,035h,035h,035h,030h,031h,0e3h	; 91a2  1.0..0..-.55501.
	defb 030h,02eh,0e5h,030h,0e3h,02eh,02dh,0e5h,029h,02dh,02eh,030h,031h,0e3h,030h,02eh	; 91b2  0..0..-.)-.01.0.
	defb 0e5h,030h,0e3h,02eh,02dh,0e9h,000h,0e5h,02ah,02ch,02eh,030h,031h,033h,031h,030h	; 91c2  .0..-...*,.01310
	defb 0e9h,02dh,000h,0e5h,02ah,02ch,02eh,030h,031h,033h,035h,036h,0f2h,038h,0e5h,035h	; 91d2  .-..*,.01356.8.5
	defb 0e9h,080h,092h,091h,096h,0cdh,08dh,010h,004h,01dh,0e5h,029h,01dh,029h,01dh,029h	; 91e2  ...........).).)
	defb 01dh,029h,081h,010h,0ebh,091h,08dh,010h,002h,01eh,02ah,01eh,02ah,01eh,02ah,01eh	; 91f2  .)........*.*.*.
	defb 02ah,01dh,029h,01dh,029h,01dh,029h,01dh,029h,081h,010h,0fbh,091h,080h,0e8h,091h	; 9202  *.).).).).......
	defb 003h,000h,001h,00fh,009h,000h,000h,001h,000h,031h,092h,001h,001h,00eh,009h,000h	; 9212  .........1......
	defb 0f4h,001h,001h,0c2h,092h,002h,003h,00fh,002h,000h,000h,001h,002h,0e9h,092h,096h	; 9222  ................
	defb 089h,025h,0e5h,02ch,0e7h,031h,02fh,0e5h,02ch,0e7h,02bh,0e9h,02ch,025h,0e5h,02ch	; 9232  .%.,.1/.,.+.,%.,
	defb 0e7h,031h,02fh,0e5h,02ch,0e7h,02bh,0e9h,027h,028h,0e5h,025h,0e7h,028h,02ah,0e5h	; 9242  .1/.,.+.'(.%.(*.
	defb 02bh,0e7h,02ch,02bh,02ah,028h,02fh,0e5h,02ch,0e7h,02bh,0e7h,02ah,0e5h,02bh,02ch	; 9252  +.,+*(/.,.+.*.+,
	defb 02fh,0e7h,02ch,0e5h,02fh,0e7h,02ch,0e5h,02fh,031h,000h,0e5h,034h,034h,034h,034h	; 9262  /.,./.,./1..4444
	defb 034h,034h,034h,034h,031h,0e9h,000h,0f2h,000h,0e5h,034h,034h,034h,034h,034h,034h	; 9272  44441.....444444
	defb 034h,034h,036h,0e7h,037h,037h,0e5h,037h,037h,0e3h,000h,038h,0e5h,037h,0e7h,036h	; 9282  446.77.77..8.7.6
	defb 034h,0e5h,031h,0e7h,03bh,0e9h,038h,038h,0e5h,037h,0e7h,036h,034h,0e5h,031h,0e7h	; 9292  4.1...88.7.64.1.
	defb 03bh,0e9h,03ch,03dh,0e5h,03bh,0e7h,038h,037h,0e5h,036h,0e7h,034h,031h,034h,036h	; 92a2  ..<=...87.6.4146
	defb 037h,0e5h,036h,0e7h,034h,031h,0e5h,02fh,0e7h,02ch,02bh,02ah,028h,080h,033h,092h	; 92b2  7.6.41./.,+*(.3.
	defb 096h,089h,025h,0e5h,025h,000h,020h,0e3h,000h,0f1h,023h,0e5h,025h,0e3h,000h,0f1h	; 92c2  ..%.%. ...#.%...
	defb 028h,0e9h,027h,025h,0e5h,025h,000h,020h,0e3h,000h,0f1h,023h,0e5h,025h,0e3h,000h	; 92d2  (.'%.%. ...#.%..
	defb 0f1h,028h,0e9h,02ah,080h,0c4h,092h,096h,089h,097h,002h,093h,025h,0e5h,025h,088h	; 92e2  .(.*........%.%.
	defb 004h,025h,088h,002h,025h,000h,025h,088h,004h,025h,088h,002h,025h,080h,0eeh,092h	; 92f2  .%..%.%..%..%...
	defb 041h,041h,047h,041h,000h,002h,093h,003h,000h,001h,00fh,004h,000h,000h,002h,000h	; 9302  AAGA............
	defb 028h,093h,001h,001h,00eh,00ah,041h,000h,002h,001h,070h,093h,002h,001h,00fh,004h	; 9312  (.....A...p.....
	defb 000h,000h,002h,002h,080h,093h,096h,0abh,025h,0e3h,000h,020h,025h,0e5h,029h,031h	; 9322  ........%.. %.)1
	defb 0e3h,030h,02ch,02eh,02ch,02eh,030h,031h,02ch,027h,000h,023h,027h,0e5h,02ah,033h	; 9332  .0,.,.01,'.#'.*3
	defb 0e3h,031h,02fh,031h,033h,036h,035h,033h,02fh,031h,000h,02ch,031h,0e5h,035h,038h	; 9342  .1/13653/1.,1.58
	defb 036h,035h,031h,000h,0e3h,02fh,0e3h,000h,02ah,02fh,0e5h,033h,036h,035h,033h,02fh	; 9352  651../..*/.3653/
	defb 000h,0e3h,031h,0e5h,02ch,029h,02ch,02fh,02ah,027h,02ah,080h,02ah,093h,096h,0abh	; 9362  ..1.,),/*'*.*...
	defb 020h,0e9h,025h,023h,027h,025h,029h,027h,023h,025h,023h,080h,072h,093h,096h,0abh	; 9372   .%#'%)'#%#.r...
	defb 019h,0e3h,000h,019h,01dh,000h,01dh,020h,0e5h,020h,000h,0f2h,017h,0e3h,000h,017h	; 9382  ....... . ......
	defb 01bh,000h,01bh,01eh,0e5h,01eh,000h,0f2h,019h,0e3h,000h,019h,01dh,000h,01dh,020h	; 9392  ...............
	defb 0e5h,020h,000h,0f2h,017h,0e3h,000h,017h,01bh,000h,01bh,01eh,0e5h,01eh,000h,0f2h	; 93a2  . ..............
	defb 019h,0e3h,000h,019h,01dh,000h,01dh,020h,000h,017h,000h,017h,01bh,000h,01bh,01eh	; 93b2  ....... ........
	defb 000h,080h,082h,093h,002h,000h,001h,00fh,004h,041h,007h,002h,000h,0dbh,093h,001h	; 93c2  .........A......
	defb 001h,00fh,002h,000h,007h,002h,001h,04fh,094h,096h,0d6h,02ch,0e7h,038h,0e5h,033h	; 93d2  .......O...,.8.3
	defb 033h,0e3h,035h,036h,0e5h,035h,031h,02ch,0e7h,038h,0e5h,033h,03dh,0e3h,03ch,0e5h	; 93e2  3.56.51,.8.3=.<.
	defb 03bh,0e3h,038h,0e5h,036h,02ch,0e7h,038h,0e5h,033h,033h,0e3h,035h,036h,0e5h,035h	; 93f2  ..8.6,.8.33.56.5
	defb 031h,034h,0e7h,03bh,0e5h,034h,033h,0e9h,032h,0e7h,039h,0e5h,032h,031h,0e9h,030h	; 9402  14...43.2.9.21.0
	defb 0e5h,032h,034h,036h,0e7h,034h,0e5h,032h,030h,033h,035h,037h,039h,0e7h,037h,0e5h	; 9412  .246.4.203579.7.
	defb 035h,033h,030h,032h,034h,036h,0e7h,034h,0e5h,032h,030h,033h,035h,037h,039h,0e7h	; 9422  530246.4.203579.
	defb 037h,0e5h,035h,033h,036h,034h,033h,036h,0e7h,034h,0e3h,033h,036h,0e5h,034h,036h	; 9432  7.536436.4.36.46
	defb 034h,033h,036h,0e7h,034h,0e3h,033h,036h,0e5h,034h,080h,0ddh,093h,096h,0d6h,08dh	; 9442  436.4.36.4......
	defb 010h,003h,014h,0e5h,020h,0e3h,014h,0e3h,014h,0e5h,02ch,0e3h,020h,019h,0e5h,025h	; 9452  .... .....,. ..%
	defb 0e3h,019h,019h,0e5h,031h,0e3h,025h,081h,010h,054h,094h,08dh,010h,004h,015h,0e3h	; 9462  ....1.%..T......
	defb 021h,015h,021h,015h,0e5h,021h,092h,0adh,094h,081h,010h,070h,094h,08dh,010h,009h	; 9472  !.!..!.....p....
	defb 014h,0e5h,020h,0e3h,014h,014h,0e5h,020h,092h,0b1h,094h,081h,010h,082h,094h,017h	; 9482  .. .... ........
	defb 0e5h,023h,0e3h,017h,017h,023h,017h,023h,017h,0e5h,023h,0e3h,017h,017h,0e5h,023h	; 9492  .#...#.#..#....#
	defb 017h,023h,0e3h,017h,017h,023h,017h,023h,080h,051h,094h,003h,0ffh,0ffh,0ffh,0fdh	; 94a2  .#...#.#.Q......
	defb 002h,000h,001h,000h,0ffh,000h,001h,000h,003h,000h,001h,00eh,004h,000h,000h,002h	; 94b2  ................
	defb 000h,0d9h,094h,001h,001h,00dh,004h,000h,024h,002h,001h,0f8h,094h,002h,001h,00fh	; 94c2  ........$.......
	defb 002h,000h,000h,002h,002h,0fbh,094h,096h,0deh,032h,0e9h,030h,033h,032h,02eh,0f6h	; 94d2  .........2.032..
	defb 000h,0e9h,030h,0e7h,032h,0e5h,030h,0f3h,000h,0f4h,029h,0e7h,035h,037h,0e5h,035h	; 94e2  ..0.2.0...).57.5
	defb 0f3h,000h,0ebh,080h,0dbh,094h,080h,0d9h,094h,096h,0deh,097h,04eh,095h,016h,0e5h	; 94f2  ............N...
	defb 01dh,022h,026h,0e7h,022h,0e5h,01dh,022h,015h,01dh,022h,026h,0e7h,022h,0e5h,01dh	; 9502  ."&."..".."&."..
	defb 022h,013h,01dh,022h,026h,0e7h,022h,0e5h,01dh,022h,011h,01dh,022h,026h,0e7h,022h	; 9512  ".."&."..".."&."
	defb 0e5h,01dh,022h,097h,058h,095h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 9522  ..".X...........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,011h,011h,011h,011h,011h,011h,011h,011h,097h,05fh	; 9532  ..............._
	defb 095h,011h,011h,013h,013h,015h,015h,016h,016h,080h,0fdh,094h,020h,020h,062h,020h	; 9542  ............  b
	defb 062h,062h,020h,000h,04eh,095h,020h,020h,062h,020h,000h,058h,095h,020h,020h,062h	; 9552  bb .N.  b .X.  b
	defb 020h,020h,062h,062h,062h,003h,000h,001h,00fh,004h,041h,000h,003h,000h,086h,095h	; 9562    bbb.....A.....
	defb 001h,001h,00dh,002h,000h,018h,003h,001h,00bh,096h,002h,001h,00eh,002h,000h,000h	; 9572  ................
	defb 003h,002h,056h,096h,096h,0dah,028h,0e5h,027h,025h,023h,025h,023h,0e3h,025h,0e5h	; 9582  ..V...(.'%#%#.%.
	defb 022h,0e3h,023h,025h,028h,0e5h,027h,025h,023h,025h,023h,0e3h,025h,0e5h,023h,0e3h	; 9592  ".#%(.'%#%#.%.#.
	defb 025h,023h,025h,0e9h,000h,0e3h,02ch,02ch,02ch,02ch,02ch,02ch,02ch,028h,0e5h,027h	; 95a2  %#%...,,,,,,,(.'
	defb 025h,023h,025h,023h,0e3h,025h,0e5h,022h,0e3h,023h,025h,028h,0e5h,027h,025h,023h	; 95b2  %#%#.%.".#%(.'%#
	defb 025h,023h,0e3h,025h,0e5h,025h,0e3h,02ch,025h,025h,0ebh,025h,0f2h,027h,0e5h,028h	; 95c2  %#.%.%.,%%.%.'.(
	defb 0f9h,028h,0e3h,02ah,02ch,02ah,0f2h,027h,0e5h,023h,0f9h,023h,0e3h,025h,027h,029h	; 95d2  .(.*,*.'.#.#.%')
	defb 0e9h,000h,0e3h,02ch,02ch,02ch,02ch,02ch,02ch,02ch,031h,0e5h,02fh,02ch,02ah,031h	; 95e2  ...,,,,,,,1./,*1
	defb 0e3h,02fh,0e5h,02ch,02ah,0e3h,028h,025h,031h,0e5h,02fh,02ch,02ah,031h,0e3h,02fh	; 95f2  ./.,*.(%1./,*1./
	defb 0e5h,02ch,02ah,0e3h,028h,025h,080h,088h,095h,096h,0dah,08dh,010h,005h,012h,0e3h	; 9602  .,*.(%..........
	defb 012h,0e5h,012h,012h,0e3h,012h,012h,092h,071h,096h,081h,010h,010h,096h,000h,019h	; 9612  ........q.......
	defb 019h,019h,019h,019h,019h,019h,08dh,010h,00bh,012h,0e3h,012h,0e5h,012h,012h,0e3h	; 9622  ................
	defb 012h,012h,092h,076h,096h,081h,010h,02bh,096h,000h,020h,020h,020h,020h,020h,020h	; 9632  ...v...+..
	defb 020h,08dh,010h,004h,019h,0e3h,019h,0e5h,019h,019h,0e3h,019h,019h,081h,010h,046h	; 9642   ..............F
	defb 096h,080h,00dh,096h,096h,0dah,097h,097h,096h,08dh,010h,016h,012h,0e3h,01eh,012h	; 9652  ................
	defb 01eh,012h,01eh,012h,01eh,092h,081h,096h,081h,010h,05eh,096h,080h,05bh,096h,0f9h	; 9662  ..........^..[..
	defb 007h,000h,000h,000h,0f9h,002h,000h,002h,000h,0fch,000h,007h,000h,000h,000h,0f9h	; 9672  ................
	defb 000h,000h,000h,000h,000h,002h,000h,002h,000h,0fch,000h,007h,000h,000h,000h,0f9h	; 9682  ................
	defb 000h,007h,000h,000h,000h,020h,020h,064h,020h,000h,097h,096h,003h,000h,001h,00dh	; 9692  .....  d .......
	defb 004h,042h,000h,002h,000h,0bdh,096h,001h,001h,00dh,004h,000h,000h,002h,001h,00dh	; 96a2  .B..............
	defb 097h,002h,001h,00dh,004h,000h,000h,002h,002h,025h,097h,096h,0cdh,08dh,010h,004h	; 96b2  .........%......
	defb 088h,004h,02ah,0e5h,036h,02bh,037h,02ch,038h,02dh,039h,02ah,036h,02bh,037h,02ch	; 96c2  ..*.6+7,8-9*6+7,
	defb 038h,02dh,039h,088h,00ah,031h,038h,036h,037h,0f3h,031h,0e5h,038h,036h,037h,0f3h	; 96d2  8-9..1867.1.867.
	defb 000h,0e5h,037h,0e3h,036h,034h,000h,033h,000h,032h,000h,031h,000h,030h,000h,02fh	; 96e2  ..7.64.3.2.1.0./
	defb 000h,02eh,02fh,02eh,02fh,02eh,02fh,02eh,02fh,02eh,02fh,030h,031h,032h,033h,034h	; 96f2  ../././././01234
	defb 035h,092h,03dh,097h,081h,010h,0c2h,096h,080h,0bfh,096h,096h,0cdh,08dh,010h,018h	; 9702  5.=.............
	defb 01fh,0e5h,01eh,01ch,01bh,01fh,01eh,01ch,01bh,092h,041h,097h,081h,010h,012h,097h	; 9712  ..........A.....
	defb 080h,00fh,097h,096h,0cdh,08dh,010h,018h,00dh,0e5h,00dh,00dh,00dh,00dh,00dh,00dh	; 9722  ................
	defb 00dh,092h,041h,097h,081h,010h,02ah,097h,080h,027h,097h,0fdh,000h,003h,000h,0fdh	; 9732  ..A...*..'......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,000h,000h	; 9742  ................
	defb 000h,000h,000h,000h,000h,000h,000h,003h,000h,001h,00eh,004h,041h,00ch,002h,000h	; 9752  ............A...
	defb 078h,097h,001h,001h,00fh,002h,000h,000h,002h,001h,0a7h,097h,002h,002h,00fh,002h	; 9762  x...............
	defb 000h,000h,002h,002h,0d0h,097h,096h,0cdh,022h,0f2h,025h,024h,0e7h,022h,0f2h,027h	; 9772  ........".%$.".'
	defb 025h,0e7h,022h,0f2h,025h,024h,0e7h,022h,0f2h,020h,01dh,0e7h,029h,0f6h,000h,0e9h	; 9782  %.".%$.". ..)...
	defb 029h,0e5h,027h,02ch,029h,02eh,02ch,031h,02eh,0f3h,02ch,0e5h,031h,038h,030h,0fah	; 9792  ).',).,1..,.180.
	defb 038h,0ebh,080h,07ah,097h,096h,0cdh,016h,0e5h,016h,000h,011h,011h,014h,015h,012h	; 97a2  8..z............
	defb 000h,0e5h,011h,012h,0f1h,000h,014h,0e7h,000h,0e5h,016h,016h,000h,011h,011h,014h	; 97b2  ................
	defb 015h,012h,000h,011h,012h,0f1h,000h,014h,0e7h,000h,0e5h,080h,0a9h,097h,096h,0cdh	; 97c2  ................
	defb 08fh,004h,08dh,010h,003h,087h,00fh,025h,0e3h,087h,00bh,025h,025h,087h,00fh,025h	; 97d2  .......%...%%..%
	defb 025h,087h,00bh,025h,025h,025h,025h,087h,00fh,025h,087h,00bh,025h,025h,087h,00fh	; 97e2  %..%%%%..%..%%..
	defb 025h,087h,00bh,025h,025h,025h,081h,010h,0d7h,097h,087h,00fh,025h,087h,00bh,025h	; 97f2  %..%%%......%..%
	defb 025h,087h,00fh,025h,025h,087h,00bh,025h,025h,025h,025h,087h,00fh,025h,087h,00bh	; 9802  %..%%..%%%%..%..
	defb 025h,025h,087h,00fh,025h,087h,00bh,025h,087h,00fh,025h,025h,08dh,010h,005h,087h	; 9812  %%..%..%..%%....
	defb 00fh,025h,087h,00bh,025h,025h,087h,00fh,025h,025h,087h,00bh,025h,025h,025h,025h	; 9822  .%..%%..%%..%%%%
	defb 087h,00fh,025h,087h,00bh,025h,025h,087h,00fh,025h,087h,00bh,025h,025h,025h,081h	; 9832  ..%..%%..%..%%%.
	defb 010h,021h,098h,087h,00fh,025h,087h,00bh,025h,087h,00fh,025h,087h,00bh,025h,025h	; 9842  .!...%..%..%..%%
	defb 087h,00fh,025h,087h,00bh,025h,025h,087h,00fh,025h,087h,00bh,025h,025h,087h,00fh	; 9852  ..%..%%..%..%%..
	defb 025h,087h,00bh,025h,025h,087h,00fh,025h,087h,00bh,025h,080h,0d4h,097h,003h,000h	; 9862  %..%%..%..%.....
	defb 001h,00fh,004h,000h,00ch,002h,000h,08fh,098h,001h,001h,00dh,004h,000h,00ch,002h	; 9872  ................
	defb 001h,01eh,099h,002h,001h,00eh,002h,000h,000h,002h,002h,0e5h,099h,096h,0cdh,019h	; 9882  ................
	defb 0e5h,020h,0e7h,01ch,0e5h,023h,0e7h,020h,0e5h,027h,0e7h,023h,0e5h,02ah,0e9h,000h	; 9892  . ...#. .'.#.*..
	defb 0e7h,019h,0e5h,020h,0e7h,01ch,0e5h,023h,0e7h,020h,0e5h,027h,0e7h,023h,0e5h,02ah	; 98a2  ... ...#. .'.#.*
	defb 0e9h,000h,0e7h,019h,0e5h,028h,0e7h,027h,023h,01eh,0e3h,027h,028h,0e5h,027h,023h	; 98b2  .....(.'#..'(.'#
	defb 02ah,028h,027h,025h,027h,025h,0e7h,000h,0e5h,020h,000h,01bh,0f2h,019h,0f2h,01bh	; 98c2  *('%'%... ......
	defb 0e5h,000h,01eh,0f2h,019h,0e5h,020h,0e7h,01ch,0e5h,023h,0e7h,020h,0e5h,027h,0e7h	; 98d2  ...... ...#. .'.
	defb 023h,0e5h,02ah,0e9h,000h,0e7h,019h,0e5h,020h,0e7h,01ch,0e5h,023h,0e7h,020h,0e5h	; 98e2  #.*..... ...#. .
	defb 027h,0e7h,023h,0e5h,02ah,0e9h,000h,0e7h,019h,0e5h,028h,0e7h,027h,023h,01eh,0e3h	; 98f2  '.#.*.....(.'#..
	defb 027h,028h,0e5h,027h,023h,02ah,028h,027h,025h,027h,025h,0e7h,000h,0e5h,020h,000h	; 9902  '(.'#*('%'%... .
	defb 01bh,0f2h,019h,0f2h,01bh,0e5h,000h,01eh,0f2h,080h,091h,098h,096h,0cdh,000h,0efh	; 9912  ................
	defb 0edh,0ebh,000h,0f3h,031h,0f2h,000h,0e5h,025h,0f5h,000h,0ebh,000h,0e5h,02ch,0f2h	; 9922  ....1...%.....,.
	defb 031h,0e9h,000h,0f3h,031h,0f2h,000h,0e5h,02fh,0f4h,000h,0e5h,03bh,0e7h,036h,033h	; 9932  1...1.../.....63
	defb 02fh,000h,0e5h,031h,0f5h,031h,0e7h,033h,034h,036h,000h,0e3h,019h,0e5h,020h,0e7h	; 9942  /..1.1.346.... .
	defb 01ch,0e5h,023h,0e7h,020h,0e5h,027h,0f1h,000h,0e3h,023h,0e5h,02ah,0e9h,000h,0f1h	; 9952  ..#. .'...#.*...
	defb 000h,0e3h,019h,0e5h,020h,0e7h,01ch,0e5h,023h,0e7h,020h,0e5h,027h,0f1h,000h,0e3h	; 9962  .... ...#. .'...
	defb 023h,0e5h,02ah,0e9h,000h,0f1h,000h,0e3h,019h,0e5h,028h,0e7h,027h,023h,01eh,0e3h	; 9972  #.*.......(.'#..
	defb 027h,0e3h,028h,0e5h,027h,023h,02ah,028h,027h,025h,027h,0e3h,000h,0e3h,025h,0e7h	; 9982  '.(.'#*('%'...%.
	defb 000h,0e5h,020h,000h,01bh,0f9h,000h,0e3h,019h,0f2h,01bh,0e5h,000h,0e3h,031h,0f2h	; 9992  .. ...........1.
	defb 000h,0e5h,025h,0f5h,038h,0e3h,034h,031h,02ch,033h,031h,02ch,028h,025h,028h,02ch	; 99a2  ..%.8.41,31,(%(,
	defb 031h,028h,02ch,031h,034h,000h,0e5h,02ch,0f2h,031h,0e9h,03bh,0e3h,036h,033h,02fh	; 99b2  1(,14..,.1...63/
	defb 036h,033h,02fh,02ah,027h,02ah,02fh,033h,02ah,02fh,033h,036h,000h,0e5h,02fh,0f4h	; 99c2  63/*'*/3*/36../.
	defb 000h,0e5h,03bh,0e7h,036h,033h,02fh,000h,0e5h,031h,0f5h,031h,0e7h,033h,034h,036h	; 99d2  ....63/..1.1.346
	defb 080h,04ch,099h,096h,0cdh,097h,022h,09ah,08dh,010h,007h,019h,0e3h,019h,019h,019h	; 99e2  .L....".........
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,092h,01bh,09ah,081h	; 99f2  ................
	defb 010h,0edh,099h,014h,014h,014h,014h,014h,014h,014h,014h,097h,029h,09ah,014h,014h	; 9a02  ............)...
	defb 014h,014h,014h,014h,014h,014h,080h,0e7h,099h,005h,0ffh,000h,0feh,000h,0feh,000h	; 9a12  ................
	defb 064h,020h,020h,020h,000h,022h,09ah,064h,064h,064h,064h,064h,020h,064h,020h,002h	; 9a22  d   .".ddddd d .
	defb 003h,061h,00fh,009h,003h,0f4h,002h,000h,046h,09ah,004h,041h,00fh,009h,000h,0f4h	; 9a32  .a......F..A....
	defb 002h,001h,052h,09ah,038h,0e6h,038h,0e4h,03ch,03ah,038h,03ch,041h,03fh,0e8h,082h	; 9a42  ..R.8.8.<:8<A?..
	defb 035h,0e6h,035h,0e4h,035h,036h,036h,038h,038h,03ch,0e8h,082h,003h,000h,001h,00fh	; 9a52  5.5.56688<......
	defb 009h,000h,000h,001h,000h,07dh,09ah,001h,001h,00dh,004h,000h,000h,001h,001h,091h	; 9a62  .....}..........
	defb 09ah,002h,001h,00eh,004h,000h,0f4h,001h,002h,0aeh,09ah,096h,09ah,02ch,0e7h,030h	; 9a72  .............,.0
	defb 0e4h,02eh,02ch,033h,0e9h,036h,0e7h,035h,033h,0e5h,031h,0f2h,033h,0edh,082h,096h	; 9a82  ..,3.6.53.1.3...
	defb 09ah,027h,0e7h,02bh,0e4h,029h,027h,02eh,0e5h,033h,027h,02ah,089h,00ch,02ah,02eh	; 9a92  .'.+.)'..3'*..*.
	defb 031h,02eh,02ch,030h,033h,030h,03ah,0e3h,038h,03ah,0feh,082h,096h,09ah,020h,0e5h	; 9aa2  1.,030:.8:.... .
	defb 020h,027h,024h,01bh,01bh,022h,01fh,01eh,01eh,025h,022h,020h,020h,027h,024h,022h	; 9ab2   '$.."...%"  '$"
	defb 0edh,082h,003h,000h,001h,00fh,009h,000h,00ch,002h,000h,0e3h,09ah,001h,001h,00fh	; 9ac2  ................
	defb 009h,001h,00ch,002h,001h,039h,09bh,002h,001h,00fh,002h,000h,000h,002h,002h,096h	; 9ad2  .....9..........
	defb 09bh,096h,0efh,025h,0e5h,027h,029h,02ah,02ch,0e9h,02ch,0f2h,02eh,0e5h,02ah,0e9h	; 9ae2  ...%.')*,.,...*.
	defb 02ah,0f2h,029h,0e3h,027h,029h,0e7h,029h,029h,0f2h,02ah,0e5h,027h,0e9h,025h,0e5h	; 9af2  *.).').)).*.'.%.
	defb 027h,029h,02ah,02ch,0e9h,02ch,0f2h,02eh,0e5h,02ah,0e9h,031h,0f2h,02fh,0e3h,02eh	; 9b02  ')*,.,...*.1./..
	defb 02ch,0e7h,02ah,02ah,0e9h,02ch,031h,02ch,0e7h,031h,033h,0e9h,02fh,036h,0e7h,035h	; 9b12  ,.**.,1,.13./6.5
	defb 033h,031h,035h,0e9h,033h,031h,0e9h,02ch,0e7h,031h,033h,0e9h,02fh,036h,0e7h,035h	; 9b22  315.31.,.13./6.5
	defb 033h,031h,033h,0ebh,080h,0e5h,09ah,096h,0efh,000h,0e9h,019h,0e5h,01bh,01dh,01eh	; 9b32  313.............
	defb 020h,0f2h,022h,0e5h,01eh,0e9h,025h,0e9h,023h,0e7h,022h,020h,01eh,020h,022h,000h	; 9b42   ."...%.#." . ".
	defb 0e9h,019h,0e5h,01bh,01dh,01eh,020h,0f2h,022h,0e5h,01eh,0e9h,025h,0e9h,023h,0e7h	; 9b52  ...... ."...%.#.
	defb 022h,020h,0ebh,025h,0e9h,000h,0e5h,025h,023h,022h,020h,0e7h,01eh,020h,022h,023h	; 9b62  " .%...%#" .. "#
	defb 0e9h,000h,0e5h,023h,022h,020h,01eh,0e7h,01dh,01eh,020h,025h,0e9h,000h,0e5h,025h	; 9b72  ...#" .... %...%
	defb 023h,022h,020h,0e7h,01eh,020h,022h,023h,0e9h,000h,0e5h,023h,022h,020h,01eh,0e9h	; 9b82  #" .. "#...#" ..
	defb 020h,080h,03bh,09bh,096h,0efh,097h,0cch,09bh,08dh,010h,00ch,019h,0e3h,019h,025h	; 9b92   ..............%
	defb 019h,092h,0c0h,09bh,081h,010h,09eh,09bh,097h,0d7h,09bh,014h,014h,020h,014h,014h	; 9ba2  ............. ..
	defb 014h,020h,014h,014h,014h,020h,014h,014h,014h,020h,014h,080h,098h,09bh,003h,000h	; 9bb2  . ... ... ......
	defb 000h,000h,0ffh,000h,000h,000h,0feh,000h,000h,000h,020h,020h,020h,020h,064h,020h	; 9bc2  ..........    d
	defb 020h,020h,000h,0cch,09bh,020h,020h,020h,020h,064h,020h,064h,020h,020h,020h,020h	; 9bd2    ...    d d
	defb 020h,064h,064h,064h,064h,003h,000h,001h,00fh,004h,000h,00ch,001h,000h,006h,09ch	; 9be2   dddd...........
	defb 001h,001h,00dh,004h,000h,000h,001h,001h,098h,09ch,002h,001h,00fh,002h,000h,000h	; 9bf2  ................
	defb 001h,002h,060h,09dh,096h,09ah,027h,0e9h,02ah,0e7h,000h,000h,0e5h,027h,02ah,027h	; 9c02  ..`...'.*....'*'
	defb 02fh,02eh,02ch,027h,02ah,0e9h,02ch,027h,000h,0e5h,020h,022h,023h,025h,0e9h,02ah	; 9c12  /.,'*.,'.. "#%.*
	defb 027h,027h,0e5h,025h,023h,000h,023h,0e7h,023h,0e5h,023h,0e7h,023h,0e5h,023h,0e7h	; 9c22  ''.%#.#.#.#.#.#.
	defb 025h,0e7h,025h,0e5h,025h,0e7h,025h,0e5h,025h,0e7h,027h,0e9h,02ah,0e7h,000h,000h	; 9c32  %.%.%.%.%.'.*...
	defb 0e5h,027h,02ah,027h,02fh,02eh,02ch,027h,02ah,0e9h,02ch,033h,02ch,031h,0e7h,02fh	; 9c42  .'*'/.,'*.,3,1./
	defb 02eh,02ah,02fh,02eh,0e5h,02ch,0e7h,02ah,0e5h,025h,0e7h,027h,0e7h,027h,0e5h,027h	; 9c52  .*/..,.*.%.'.'.'
	defb 0e7h,027h,0e5h,027h,0e7h,02ah,0e7h,02ah,0e5h,02ah,0e7h,02ah,0e5h,02ah,0e7h,02bh	; 9c62  .'.'.*.*.*.*.*.+
	defb 0e9h,02eh,033h,0e9h,000h,0e5h,033h,031h,02eh,031h,0f4h,030h,0e5h,02eh,030h,0f4h	; 9c72  ..3...31.1.0..0.
	defb 02ch,0e5h,02eh,02fh,0e9h,033h,036h,0e9h,000h,0e5h,036h,035h,033h,031h,0f4h,02fh	; 9c82  ,../.36...6531./
	defb 0e7h,02eh,0ebh,080h,008h,09ch,096h,09ah,089h,00ch,083h,001h,000h,0e5h,027h,0e9h	; 9c92  ..............'.
	defb 02ah,0e7h,000h,000h,0e5h,027h,02ah,027h,02fh,02eh,02ch,027h,02ah,0e9h,02ch,027h	; 9ca2  *....'*'/.,'*.,'
	defb 000h,0e5h,020h,022h,023h,025h,0e9h,02ah,027h,0e9h,027h,0e5h,025h,023h,000h,023h	; 9cb2  .. "#%.*'.'.%#.#
	defb 0e7h,023h,0e5h,023h,0e7h,023h,0e5h,023h,0e7h,025h,0e7h,025h,0e5h,025h,0e7h,025h	; 9cc2  .#.#.#.#.%.%.%.%
	defb 0e5h,025h,089h,0f4h,027h,0e9h,02ah,0e7h,000h,0f2h,027h,0e5h,02ah,027h,02fh,0e5h	; 9cd2  .%..'.*...'.*'/.
	defb 02eh,02ch,027h,02ah,027h,02ah,02ch,02fh,02eh,02ch,027h,02ah,02ch,02ch,02ch,0e9h	; 9ce2  .,'*'*,/.,'*,,,.
	defb 000h,0e5h,02eh,031h,02ch,02fh,02ah,02eh,025h,02ah,02fh,02eh,02fh,031h,033h,031h	; 9cf2  ...1,/*.%*/./131
	defb 033h,036h,027h,0e7h,027h,0e5h,027h,0e7h,027h,0e5h,027h,0e7h,02ah,0e7h,02ah,0e5h	; 9d02  36'.'.'.'.'.*.*.
	defb 02ah,0e7h,02ah,0e5h,02ah,0e7h,089h,00ch,01bh,0e5h,01fh,022h,027h,02bh,027h,022h	; 9d12  *.*.*......"'+'"
	defb 01fh,01bh,01fh,022h,01fh,027h,022h,02bh,027h,020h,024h,027h,02ch,030h,02ch,027h	; 9d22  ...".'"+' $',0,'
	defb 024h,020h,024h,027h,02ah,02ch,02ah,02ch,030h,023h,02ah,02fh,02ah,023h,02ah,02fh	; 9d32  $ $'*,*,0#*/*#*/
	defb 02ah,023h,02fh,02fh,023h,02fh,023h,023h,02fh,01eh,025h,02ah,025h,01eh,025h,02ah	; 9d42  *#//#/##/.%*%.%*
	defb 025h,01eh,02ah,02ah,01eh,02ah,01eh,01eh,02ah,089h,0f4h,080h,09ah,09ch,096h,09ah	; 9d52  %.**.*..*.......
	defb 097h,025h,09eh,08dh,010h,006h,017h,0e5h,017h,023h,017h,092h,010h,09eh,081h,010h	; 9d62  .%.......#......
	defb 068h,09dh,097h,02ch,09eh,014h,014h,020h,014h,020h,014h,014h,020h,097h,025h,09eh	; 9d72  h..,... . .. .%.
	defb 08dh,010h,004h,012h,012h,01eh,012h,081h,010h,085h,09dh,097h,034h,09eh,023h,0e7h	; 9d82  ............4.#.
	defb 023h,0e5h,023h,0e7h,023h,0e5h,023h,001h,01eh,0e7h,01eh,0e5h,01eh,0e7h,01eh,0e5h	; 9d92  #.#.#.#.........
	defb 01eh,001h,0e3h,001h,097h,025h,09eh,08dh,010h,006h,017h,0e5h,017h,023h,017h,092h	; 9da2  .....%.......#..
	defb 010h,09eh,081h,010h,0ach,09dh,097h,02ch,09eh,014h,014h,020h,014h,014h,014h,020h	; 9db2  .......,... ...
	defb 014h,097h,025h,09eh,08dh,010h,004h,012h,012h,01eh,012h,081h,010h,0c9h,09dh,097h	; 9dc2  ..%.............
	defb 04ch,09eh,017h,023h,017h,023h,017h,023h,017h,023h,014h,020h,014h,020h,014h,020h	; 9dd2  L..#.#.#.#. . .
	defb 014h,020h,0e3h,001h,097h,041h,09eh,08dh,010h,008h,00fh,0e5h,00fh,01bh,01bh,092h	; 9de2  . ...A..........
	defb 016h,09eh,081h,010h,0ech,09dh,08dh,010h,007h,017h,017h,023h,017h,092h,01eh,09eh	; 9df2  ...........#....
	defb 081h,010h,0fbh,09dh,097h,048h,09eh,01eh,012h,02ah,01eh,080h,062h,09dh,003h,000h	; 9e02  .....H...*..b...
	defb 0fdh,000h,000h,000h,0fbh,000h,000h,000h,005h,000h,000h,000h,005h,000h,000h,0fbh	; 9e12  ................
	defb 000h,000h,000h,020h,020h,064h,020h,000h,025h,09eh,020h,020h,064h,020h,020h,020h	; 9e22  ...  d .%.  d
	defb 064h,064h,064h,064h,064h,064h,064h,044h,064h,064h,064h,064h,064h,044h,044h,020h	; 9e32  dddddddDdddddDD
	defb 020h,064h,064h,000h,041h,09eh,064h,064h,020h,064h,064h,020h,064h,064h,020h,064h	; 9e42   dd.A.dd dd dd d
	defb 064h,064h,064h,020h,064h,064h,020h,064h,064h,064h,044h,001h,004h,001h,00fh,000h	; 9e52  ddd dd dddD.....
	defb 000h,000h,001h,002h,068h,09eh,093h,084h,080h,04dh,0e1h,04bh,089h,001h,095h,06bh	; 9e62  ....h....M.K...k
	defb 09eh,082h,001h,003h,001h,00fh,000h,000h,000h,001h,002h,07fh,09eh,094h,081h,08dh	; 9e72  ................
	defb 010h,00ch,00fh,0e4h,089h,003h,081h,010h,084h,09eh,082h,001h,003h,001h,00fh,000h	; 9e82  ................
	defb 000h,000h,001h,002h,098h,09eh,094h,003h,08dh,010h,00ch,027h,0e4h,089h,0fdh,081h	; 9e92  ...........'....
	defb 010h,09dh,09eh,082h,001h,003h,001h,00fh,000h,000h,000h,001h,002h,0b1h,09eh,093h	; 9ea2  ................
	defb 080h,040h,048h,0e1h,054h,048h,0e4h,050h,0e1h,05ch,050h,0ebh,082h,001h,003h,002h	; 9eb2  .@H.TH.P.\P.....
	defb 008h,000h,001h,000h,001h,002h,0cah,09eh,08fh,01fh,08eh,01eh,08dh,010h,008h,019h	; 9ec2  ................
	defb 0e2h,08ah,001h,081h,010h,0d1h,09eh,090h,003h,08eh,000h,08fh,004h,093h,080h,050h	; 9ed2  ...............P
	defb 052h,0ebh,082h,001h,003h,001h,00fh,002h,000h,000h,001h,002h,0f0h,09eh,03fh,0e1h	; 9ee2  R.............?.
	defb 094h,083h,036h,0e5h,082h,001h,003h,003h,00fh,002h,000h,000h,001h,002h,002h,09fh	; 9ef2  ..6.............
	defb 08eh,007h,094h,004h,05eh,0e3h,08fh,007h,08eh,01dh,094h,084h,05eh,0e7h,082h,001h	; 9f02  ....^.......^...
	defb 004h,003h,00fh,000h,001h,000h,001h,002h,01ch,09fh,08fh,018h,04eh,0e5h,093h,050h	; 9f12  ............N..P
	defb 0ffh,094h,002h,08fh,002h,0e7h,082h,001h,004h,001h,00fh,000h,000h,000h,001h,002h	; 9f22  ................
	defb 034h,09fh,093h,084h,080h,094h,002h,033h,0e5h,03fh,095h,039h,09fh,082h,001h,004h	; 9f32  4......3.?.9....
	defb 003h,00fh,000h,000h,000h,001h,002h,04bh,09fh,08fh,01fh,008h,0e4h,093h,080h,090h	; 9f42  .......K........
	defb 08fh,010h,00ah,0e8h,082h,001h,004h,001h,00fh,002h,000h,000h,001h,002h,062h,09fh	; 9f52  ..............b.
	defb 093h,084h,030h,08dh,010h,006h,03ah,0e1h,052h,0e3h,089h,004h,081h,010h,068h,09fh	; 9f62  ..0...:.R.....h.
	defb 089h,0ech,095h,065h,09fh,082h,001h,004h,001h,00fh,000h,000h,000h,001h,002h,083h	; 9f72  ...e............
	defb 09fh,094h,001h,093h,084h,040h,025h,0e2h,031h,03dh,089h,0ffh,095h,088h,09fh,082h	; 9f82  .....@%.1=......
	defb 001h,004h,001h,00fh,005h,000h,000h,001h,002h,09dh,09fh,08dh,010h,00ch,094h,082h	; 9f92  ................
	defb 03ah,0e3h,094h,002h,046h,089h,0fdh,081h,010h,0a0h,09fh,093h,080h,010h,094h,082h	; 9fa2  :...F...........
	defb 046h,0e5h,094h,002h,052h,095h,0b0h,09fh,082h,001h,003h,041h,00fh,000h,000h,000h	; 9fb2  F...R......A....
	defb 001h,002h,0c6h,09fh,094h,081h,031h,0e3h,090h,001h,03dh,082h,001h,004h,001h,00fh	; 9fc2  ......1...=.....
	defb 005h,000h,000h,001h,002h,0d9h,09fh,094h,004h,019h,0e6h,094h,083h,019h,0e8h,082h	; 9fd2  ................
	defb 001h,003h,003h,00fh,003h,000h,000h,001h,002h,0edh,09fh,093h,08ah,010h,08fh,010h	; 9fe2  ................
	defb 012h,0e4h,000h,0e6h,095h,0f2h,09fh,082h,001h,003h,001h,00fh,002h,000h,000h,001h	; 9ff2  ................
	defb 002h,005h,0a0h,094h,004h,093h,080h,010h,038h,0e5h,095h,00ah,0a0h,082h,001h,003h	; a002  ........8.......
	defb 002h,00fh,007h,000h,000h,001h,002h,01bh,0a0h,093h,084h,060h,08fh,008h,08eh,001h	; a012  ...........`....
	defb 012h,0e8h,082h,001h,003h,003h,008h,000h,000h,000h,001h,002h,030h,0a0h,08fh,01fh	; a022  ............0...
	defb 08dh,010h,00fh,00fh,0e4h,08ah,001h,08fh,01eh,081h,010h,035h,0a0h,093h,084h,0c0h	; a032  ...........5....
	defb 00fh,0e9h,082h,001h,003h,003h,00fh,000h,000h,000h,001h,002h,050h,0a0h,093h,084h	; a042  ............P...
	defb 0ffh,08eh,002h,018h,0e3h,016h,0e7h,082h,001h,003h,001h,00fh,000h,000h,000h,001h	; a052  ................
	defb 002h,065h,0a0h,094h,083h,093h,084h,010h,08dh,010h,008h,03fh,0e4h,089h,002h,081h	; a062  .e.........?....
	defb 010h,06dh,0a0h,089h,0f0h,095h,06ah,0a0h,082h,001h,003h,001h,00fh,000h,003h,000h	; a072  .m....j.........
	defb 001h,002h,086h,0a0h,093h,084h,0c0h,05eh,0e1h,052h,05ch,050h,0e7h,082h,002h,003h	; a082  .......^.R\P....
	defb 003h,00fh,004h,000h,000h,001h,001h,0a5h,0a0h,004h,001h,00fh,004h,000h,000h,001h	; a092  ................
	defb 002h,0b2h,0a0h,093h,084h,030h,08eh,00ah,094h,081h,012h,0e7h,095h,0ach,0a0h,082h	; a0a2  .....0..........
	defb 093h,084h,030h,094h,082h,01bh,0e6h,095h,0b7h,0a0h,082h,003h,000h,003h,00fh,000h	; a0b2  ..0.............
	defb 000h,000h,001h,000h,0dch,0a0h,001h,001h,00eh,000h,000h,000h,001h,001h,0e9h,0a0h	; a0c2  ................
	defb 002h,001h,00eh,000h,000h,000h,001h,002h,0f5h,0a0h,08fh,008h,093h,084h,008h,00fh	; a0d2  ................
	defb 0e8h,08fh,001h,095h,0e1h,0a0h,082h,093h,084h,008h,094h,082h,019h,0e3h,0e3h,095h	; a0e2  ................
	defb 0eeh,0a0h,082h,093h,084h,008h,094h,082h,029h,0e3h,02ch,095h,0fah,0a0h,082h,001h	; a0f2  ........).,.....
	defb 004h,001h,00fh,000h,000h,000h,001h,002h,00ch,0a1h,093h,084h,030h,094h,001h,03fh	; a102  ............0..?
	defb 0e4h,04bh,089h,0ffh,095h,011h,0a1h,082h,001h,004h,001h,00fh,000h,000h,000h,001h	; a112  .K..............
	defb 002h,025h,0a1h,093h,084h,060h,094h,001h,08fh,002h,01eh,0e3h,02ah,0e4h,095h,02ch	; a122  .%...`......*..,
	defb 0a1h,082h,001h,003h,002h,00fh,000h,000h,000h,001h,002h,03fh,0a1h,093h,084h,030h	; a132  ...........?...0
	defb 08fh,004h,00dh,0e3h,08fh,001h,095h,044h,0a1h,082h,001h,003h,001h,00dh,000h,000h	; a142  .......D........
	defb 000h,001h,002h,057h,0a1h,093h,084h,020h,094h,005h,03fh,0e3h,04bh,089h,0ffh,095h	; a152  ...W... ..?.K...
	defb 05ch,0a1h,082h,001h,003h,001h,00dh,000h,000h,000h,001h,002h,070h,0a1h,093h,084h	; a162  \...........p...
	defb 020h,094h,083h,020h,0e4h,094h,003h,02ch,095h,073h,0a1h,082h,001h,003h,001h,00dh	; a172   .. ...,.s......
	defb 000h,000h,000h,001h,002h,089h,0a1h,093h,084h,020h,020h,0e1h,02ch,089h,001h,095h	; a182  .........  .,...
	defb 08ch,0a1h,082h,001h,003h,001h,008h,000h,000h,000h,001h,002h,0a0h,0a1h,094h,082h	; a192  ................
	defb 08dh,010h,008h,011h,0e3h,08ah,001h,081h,010h,0a5h,0a1h,082h,001h,003h,001h,00fh	; a1a2  ................
	defb 000h,000h,000h,001h,002h,0b9h,0a1h,093h,084h,030h,094h,081h,04eh,0e3h,0e2h,095h	; a1b2  .........0..N...
	defb 0beh,0a1h,082h,001h,003h,001h,00dh,000h,000h,000h,001h,002h,0d0h,0a1h,093h,084h	; a1c2  ................
	defb 020h,094h,082h,01bh,0e5h,095h,0d5h,0a1h,082h,003h,000h,001h,00eh,001h,000h,000h	; a1d2   ...............
	defb 002h,000h,0fah,0a1h,001h,001h,00bh,001h,041h,000h,002h,001h,004h,0a3h,002h,001h	; a1e2  ........A.......
	defb 00eh,004h,000h,000h,002h,002h,010h,0a3h,096h,0e3h,087h,008h,093h,00eh,003h,08dh	; a1f2  ................
	defb 010h,002h,029h,0e9h,000h,0e5h,029h,02bh,02ch,033h,0e7h,031h,0f2h,030h,0e5h,02ch	; a202  ..)...)+,3.1.0.,
	defb 0e7h,02eh,0e9h,000h,0e5h,02eh,030h,02eh,02eh,0e9h,02dh,035h,000h,0e5h,035h,033h	; a212  ......0...-5..53
	defb 031h,033h,0e7h,02fh,036h,0e5h,033h,0f2h,035h,0e9h,000h,0e5h,035h,035h,035h,03ah	; a222  13./6.3.5...555:
	defb 0f4h,000h,0e7h,03ah,0e9h,000h,0e5h,03ah,038h,036h,035h,0e7h,033h,031h,0e5h,033h	; a232  ...:...:865.31.3
	defb 0f2h,035h,0ebh,030h,0f4h,02eh,0e5h,030h,031h,0e9h,02eh,033h,030h,02eh,0f7h,000h	; a242  .5.0...01..30...
	defb 0e7h,081h,010h,004h,0a2h,093h,001h,000h,088h,006h,08ah,0ffh,02ah,0e9h,033h,000h	; a252  ............*.3.
	defb 0e7h,031h,0e5h,02fh,02eh,0e7h,02ch,0e5h,02ah,02ah,0ebh,029h,0f4h,025h,0e5h,027h	; a262  .1./..,.**.).%.'
	defb 029h,0e9h,031h,000h,0e7h,02fh,0e5h,02eh,02ch,0e7h,02ah,0e5h,029h,027h,0ebh,02ah	; a272  ).1../..,.*.)'.*
	defb 0e9h,02fh,02eh,0f7h,000h,0e7h,02eh,0f4h,030h,0e5h,02eh,02eh,0e9h,02dh,033h,0e9h	; a282  ./......0....-3.
	defb 032h,0e7h,030h,032h,0ebh,030h,0f4h,032h,0e5h,030h,030h,0e7h,02fh,02dh,02fh,026h	; a292  2.02.0.2.00./-/&
	defb 0ebh,025h,089h,0feh,088h,001h,08ah,001h,029h,0e9h,000h,0e5h,029h,02bh,02ch,033h	; a2a2  .%......)...)+,3
	defb 0e7h,031h,0f2h,030h,0e5h,02ch,0e7h,02eh,0e9h,000h,0e5h,02eh,030h,02eh,02eh,0e9h	; a2b2  .1.0.,......0...
	defb 02dh,035h,000h,0e5h,035h,033h,031h,033h,0e7h,02fh,036h,0e5h,033h,0f2h,035h,0e9h	; a2c2  -5..5313./6.3.5.
	defb 000h,0e5h,035h,035h,035h,03ah,0f4h,000h,0e7h,03ah,0e9h,000h,0e5h,03ah,038h,036h	; a2d2  ..555:...:...:86
	defb 035h,0e7h,033h,031h,0e5h,033h,0f2h,035h,0ebh,096h,0d9h,030h,0f4h,02eh,0e5h,030h	; a2e2  5.31.3.5...0...0
	defb 031h,0e9h,02eh,096h,0cdh,033h,030h,088h,006h,087h,00dh,093h,080h,014h,09ch,02eh	; a2f2  1....30.........
	defb 0edh,082h,096h,0e3h,000h,0f1h,087h,006h,093h,00bh,003h,080h,001h,0a2h,096h,0e3h	; a302  ................
	defb 087h,009h,093h,00eh,003h,08dh,010h,002h,019h,0e4h,019h,019h,019h,0e7h,019h,019h	; a312  ................
	defb 0e5h,019h,014h,0e4h,014h,014h,014h,0e7h,014h,014h,012h,0e4h,012h,012h,012h,0e7h	; a322  ................
	defb 012h,012h,0e5h,012h,011h,0e7h,011h,0e5h,011h,0e7h,011h,0e5h,01dh,011h,019h,0e7h	; a332  ................
	defb 025h,0e5h,019h,019h,025h,019h,0e7h,017h,0e7h,023h,0e5h,017h,0e7h,017h,0e5h,023h	; a342  %...%....#.....#
	defb 017h,016h,0e5h,022h,016h,022h,016h,022h,016h,022h,016h,022h,016h,022h,016h,022h	; a352  ..."."."."."."."
	defb 029h,022h,012h,0e4h,012h,012h,012h,0e7h,01eh,0e4h,01eh,01eh,01eh,0e7h,014h,0e4h	; a362  )"..............
	defb 014h,014h,014h,0e7h,020h,0e4h,020h,020h,020h,0e7h,011h,0e4h,011h,011h,011h,0e7h	; a372  .... .   .......
	defb 01dh,0e4h,01dh,01dh,01dh,0e7h,011h,0e4h,011h,011h,011h,0e7h,029h,0e4h,029h,029h	; a382  ............).))
	defb 029h,0e7h,012h,0e4h,012h,012h,012h,0e7h,01eh,0e4h,01eh,01eh,01eh,0e7h,014h,0e4h	; a392  )...............
	defb 014h,014h,014h,0e7h,020h,0e4h,020h,020h,020h,0e7h,016h,0e4h,016h,016h,016h,0e7h	; a3a2  .... .   .......
	defb 022h,0e4h,022h,022h,022h,0e7h,016h,0e4h,016h,016h,016h,016h,016h,022h,022h,022h	; a3b2  "."""........"""
	defb 022h,022h,022h,081h,010h,01ah,0a3h,093h,001h,000h,08dh,010h,014h,017h,017h,017h	; a3c2  """.............
	defb 023h,023h,023h,092h,094h,0a4h,081h,010h,0cfh,0a3h,08dh,010h,008h,011h,0e4h,011h	; a3d2  ###.............
	defb 011h,011h,0e7h,01dh,0e4h,01dh,01dh,01dh,0e7h,092h,0a8h,0a4h,081h,010h,0dfh,0a3h	; a3e2  ................
	defb 089h,0feh,019h,0e4h,019h,019h,019h,0e7h,019h,019h,0e5h,019h,014h,0e4h,014h,014h	; a3f2  ................
	defb 014h,0e7h,014h,014h,012h,0e4h,012h,012h,012h,0e7h,012h,012h,0e5h,012h,011h,0e7h	; a402  ................
	defb 011h,0e5h,011h,0e7h,011h,0e5h,01dh,011h,019h,0e7h,025h,0e5h,019h,019h,025h,019h	; a412  ..........%...%.
	defb 0e7h,017h,0e7h,023h,0e5h,017h,0e7h,017h,0e5h,023h,017h,016h,0e5h,022h,016h,022h	; a422  ...#.....#..."."
	defb 016h,022h,016h,022h,016h,022h,016h,022h,016h,022h,029h,022h,012h,0e4h,012h,012h	; a432  .".".".".")"....
	defb 012h,0e7h,01eh,0e4h,01eh,01eh,01eh,0e7h,014h,0e4h,014h,014h,014h,0e7h,020h,0e4h	; a442  .............. .
	defb 020h,020h,020h,0e7h,011h,0e4h,011h,011h,011h,0e7h,01dh,0e4h,01dh,01dh,01dh,0e7h	; a452     .............
	defb 096h,0d9h,011h,0e4h,011h,011h,011h,0e7h,029h,0e4h,029h,029h,029h,0e7h,012h,0e4h	; a462  ........).)))...
	defb 012h,012h,012h,0e7h,01eh,0e4h,01eh,01eh,01eh,0e7h,096h,0cdh,014h,0e4h,014h,014h	; a472  ................
	defb 014h,0e7h,020h,0e4h,020h,020h,020h,0e7h,088h,006h,087h,00ch,093h,080h,014h,016h	; a482  .. .   .........
	defb 0edh,082h,005h,000h,000h,000h,0fbh,000h,000h,000h,0feh,000h,000h,000h,003h,000h	; a492  ................
	defb 000h,000h,0ffh,000h,000h,000h,0fch,000h,002h,000h,0fdh,000h,005h,000h,003h,000h	; a4a2  ................
	defb 001h,00fh,004h,000h,00ch,001h,000h,0cfh,0a4h,001h,001h,00bh,004h,041h,00ch,001h	; a4b2  .............A..
	defb 001h,024h,0a5h,002h,001h,00fh,002h,000h,0f4h,001h,002h,02bh,0a5h,096h,0efh,023h	; a4c2  .$.........+...#
	defb 0e3h,024h,025h,0fah,024h,0e7h,023h,01eh,021h,0ebh,020h,0e9h,01ch,019h,0edh,021h	; a4d2  .$%.$.#.!. ....!
	defb 0e7h,028h,0e9h,021h,0e5h,000h,023h,0e7h,02ah,0e9h,023h,0e5h,000h,023h,0e3h,024h	; a4e2  .(.!..#.*.#..#.$
	defb 025h,0fah,028h,0e7h,02ah,02ch,02dh,0ebh,034h,033h,0edh,028h,0e7h,028h,000h,000h	; a4f2  %.(.*,-.43.(.(..
	defb 02ah,000h,02ah,000h,088h,009h,02bh,0ebh,032h,031h,02ah,029h,030h,02fh,028h,027h	; a502  *.*...+.21*)0/('
	defb 000h,0e7h,088h,004h,028h,027h,028h,027h,028h,027h,025h,023h,022h,020h,01fh,080h	; a512  ....('('('%#" ..
	defb 0d1h,0a4h,096h,0efh,000h,0e7h,080h,0d1h,0a4h,096h,0efh,097h,0cch,0a5h,08dh,010h	; a522  ................
	defb 002h,025h,0e7h,025h,031h,031h,025h,025h,031h,025h,092h,0bdh,0a5h,081h,010h,033h	; a532  .%.%11%%1%.....3
	defb 0a5h,025h,025h,025h,025h,025h,025h,025h,025h,089h,00ch,097h,0d3h,0a5h,021h,0e5h	; a542  .%%%%%%%%.....!.
	defb 001h,021h,0e9h,021h,0e7h,023h,0e5h,001h,023h,0e9h,023h,0e5h,001h,097h,0cch,0a5h	; a552  .!.!.#..#.#.....
	defb 08dh,010h,002h,025h,0e7h,025h,031h,031h,025h,025h,031h,025h,092h,0bfh,0a5h,081h	; a562  ...%.%11%%1%....
	defb 010h,065h,0a5h,097h,0dch,0a5h,025h,0e7h,025h,031h,031h,025h,025h,031h,025h,089h	; a572  .e....%.%11%%1%.
	defb 0feh,097h,0e4h,0a5h,025h,025h,025h,0e9h,089h,002h,025h,0e5h,001h,025h,0e7h,025h	; a582  ....%%%...%..%.%
	defb 0e9h,089h,001h,097h,0ebh,0a5h,08dh,010h,00bh,025h,0e7h,025h,0e5h,001h,025h,0e7h	; a592  .........%.%..%.
	defb 025h,0e5h,001h,092h,0c1h,0a5h,081h,010h,09bh,0a5h,097h,0f1h,0a5h,025h,0e5h,001h	; a5a2  %............%..
	defb 025h,001h,025h,001h,025h,001h,089h,007h,080h,02dh,0a5h,0f8h,0fch,002h,0fch,000h	; a5b2  %.%.%....-......
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,000h,020h,020h,064h,020h,000h,0cch	; a5c2  ..........  d ..
	defb 0a5h,064h,044h,064h,020h,064h,044h,064h,064h,044h,020h,020h,064h,020h,020h,020h	; a5d2  .dDd dDddD  d
	defb 064h,064h,064h,064h,020h,064h,044h,064h,020h,062h,069h,049h,000h,0ebh,0a5h,064h	; a5e2  dddd dDd biI...d
	defb 044h,064h,044h,064h,044h,064h,044h,003h,000h,001h,00fh,004h,000h,0f4h,002h,000h	; a5f2  DdDdDdD.........
	defb 018h,0a6h,001h,001h,00fh,003h,000h,0f4h,002h,001h,088h,0a6h,002h,001h,00eh,002h	; a602  ................
	defb 000h,000h,002h,002h,09ch,0a6h,096h,0e6h,08dh,010h,004h,02dh,0e5h,02dh,02dh,034h	; a612  ...........-.--4
	defb 02dh,0e3h,02dh,0e5h,02dh,0e3h,02dh,0e5h,035h,02dh,02dh,02dh,037h,02dh,0e3h,02dh	; a622  -.-.-.-.5---7-.-
	defb 0e5h,02dh,0e3h,02dh,0e5h,039h,092h,0b0h,0a6h,081h,010h,01dh,0a6h,02dh,0e5h,02dh	; a632  .-.-.9.......-.-
	defb 039h,02dh,0e3h,02dh,0e5h,02dh,0e3h,02dh,0e5h,034h,037h,089h,00ch,026h,026h,032h	; a642  9-.-.-.-.47..&&2
	defb 026h,0e3h,026h,0e5h,026h,0e3h,026h,0e5h,02eh,02dh,023h,023h,02fh,023h,0e3h,023h	; a652  &.&.&.&..-##/#.#
	defb 0e5h,023h,0e3h,023h,0e5h,02ah,02bh,028h,028h,034h,028h,0e3h,028h,0e5h,028h,0e3h	; a662  .#.#.*+((4(.(.(.
	defb 028h,0e5h,02fh,032h,028h,028h,034h,028h,0e3h,028h,0e5h,028h,0e3h,028h,0e5h,02fh	; a672  (./2((4(.(.(.(./
	defb 032h,089h,0f4h,080h,01ah,0a6h,096h,0e6h,08dh,010h,034h,015h,0e3h,01ch,021h,01ch	; a682  2.........4...!.
	defb 092h,0b4h,0a6h,081h,010h,08dh,0a6h,080h,08ah,0a6h,096h,0e6h,097h,0e8h,0a6h,001h	; a692  ................
	defb 0e7h,001h,001h,001h,001h,001h,001h,001h,0e3h,001h,0f1h,080h,09eh,0a6h,005h,000h	; a6a2  ................
	defb 0fbh,000h,0f9h,000h,000h,000h,000h,000h,000h,000h,005h,000h,000h,000h,0fdh,000h	; a6b2  ................
	defb 000h,000h,005h,000h,000h,000h,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a6c2  ................
	defb 000h,000h,000h,000h,000h,000h,0fbh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a6d2  ................
	defb 000h,000h,000h,000h,000h,000h,042h,048h,000h,0e8h,0a6h,003h,000h,001h,00fh,00ah	; a6e2  ......BH........
	defb 041h,00ch,002h,000h,00ch,0a7h,001h,001h,00eh,004h,000h,000h,002h,001h,046h,0a7h	; a6f2  A.............F.
	defb 002h,001h,00dh,00ah,041h,000h,002h,002h,0aah,0a7h,096h,0bch,087h,00fh,02ch,0f2h	; a702  ....A.........,.
	defb 02ch,0e5h,029h,02ch,031h,0f2h,031h,0e5h,033h,035h,033h,0e5h,02ch,0e3h,000h,02ch	; a712  ,.),1.1.353.,..,
	defb 000h,02ch,0fah,02eh,0f2h,02eh,0e5h,02bh,02eh,033h,0f2h,033h,0e5h,035h,037h,038h	; a722  .,.....+.3.3.578
	defb 0edh,087h,00eh,038h,0f4h,036h,0f3h,034h,0e5h,033h,0f4h,036h,0f3h,02fh,0e5h,02ch	; a732  ...8.6.4.3.6./.,
	defb 0f8h,080h,00eh,0a7h,096h,0bch,08dh,010h,002h,020h,0e5h,025h,027h,02ch,02ah,029h	; a742  ......... .%',*)
	defb 081h,010h,04bh,0a7h,08dh,010h,002h,020h,024h,025h,02ah,029h,027h,081h,010h,059h	; a752  ..K.... $%*)'..Y
	defb 0a7h,08dh,010h,002h,022h,027h,029h,02eh,02ch,02bh,081h,010h,066h,0a7h,025h,020h	; a762  ...."').,+..f.%
	defb 025h,020h,025h,020h,025h,027h,024h,020h,024h,020h,024h,020h,024h,020h,08dh,010h	; a772  % % %'$ $ $ $ ..
	defb 002h,021h,025h,028h,02ch,02ah,028h,081h,010h,083h,0a7h,08dh,010h,002h,017h,027h	; a782  .!%(,*(........'
	defb 02ah,02dh,02ch,02ah,081h,010h,090h,0a7h,08dh,010h,004h,02ch,02ah,025h,031h,02ch	; a792  *-,*.......,*%1,
	defb 02ah,081h,010h,09dh,0a7h,080h,048h,0a7h,096h,0bch,019h,0f6h,014h,00fh,014h,0ebh	; a7a2  *.....H.........
	defb 014h,015h,0f6h,017h,019h,019h,080h,0ach,0a7h,003h,000h,001h,00fh,00ah,041h,000h	; a7b2  ..............A.
	defb 002h,000h,0dah,0a7h,001h,001h,00dh,004h,000h,000h,002h,001h,002h,0a8h,002h,001h	; a7c2  ................
	defb 00fh,002h,000h,000h,002h,002h,03fh,0a8h,096h,0deh,025h,0e9h,02ch,02bh,027h,02ah	; a7d2  ......?...%.,+'*
	defb 0ebh,02fh,02eh,0e9h,028h,02ah,02bh,02eh,0ebh,033h,031h,0e9h,02ch,028h,025h,030h	; a7e2  ./..(*+..31.,(%0
	defb 0f4h,02fh,0e7h,02eh,0ebh,02fh,0e9h,02ah,027h,02fh,029h,0ebh,02eh,080h,0dch,0a7h	; a7f2  ./.../.*'/).....
	defb 096h,0deh,02bh,0e5h,02ch,02fh,02ch,02fh,031h,032h,033h,02bh,02ch,02fh,02ch,034h	; a802  ..+.,/,/123+,/,4
	defb 033h,032h,031h,030h,0e9h,037h,036h,0e5h,037h,038h,037h,036h,037h,033h,036h,035h	; a812  3210.76.78767365
	defb 0e9h,02fh,035h,0e5h,036h,037h,036h,035h,036h,032h,035h,034h,0e9h,02eh,000h,0e5h	; a822  ./5.67656254....
	defb 03ah,0e3h,039h,038h,0e5h,037h,036h,035h,034h,033h,080h,004h,0a8h,096h,0deh,08dh	; a832  :.98.76543......
	defb 010h,010h,019h,0e5h,025h,019h,025h,019h,025h,092h,055h,0a8h,081h,010h,044h,0a8h	; a842  ....%.%.%.U...D.
	defb 080h,041h,0a8h,003h,000h,000h,000h,0ffh,000h,000h,000h,0ffh,000h,000h,000h,0ffh	; a852  .A..............
	defb 000h,000h,000h,003h,000h,001h,00fh,004h,000h,000h,001h,000h,084h,0a8h,001h,001h	; a862  ................
	defb 00ch,004h,041h,000h,001h,001h,0e3h,0a8h,002h,001h,00fh,003h,000h,000h,001h,002h	; a872  ..A.............
	defb 0eah,0a8h,096h,0aah,035h,0e5h,031h,0e7h,02ch,0e7h,02ch,0e5h,02eh,030h,031h,0e9h	; a882  ....5.1.,.,..01.
	defb 036h,035h,0e5h,033h,0e7h,033h,033h,0e5h,035h,033h,033h,0e9h,031h,034h,0e5h,034h	; a892  65.3.33.533.14.4
	defb 0e7h,03bh,0e7h,039h,0e5h,038h,036h,038h,0e9h,031h,034h,0e5h,034h,0e7h,034h,034h	; a8a2  ...9.868.14.4.44
	defb 0e5h,036h,038h,036h,0e9h,03bh,089h,00ch,031h,0e5h,031h,0e7h,034h,031h,0e5h,02fh	; a8b2  .686....1.1.41./
	defb 02ch,02fh,0e5h,02fh,0e7h,031h,0e9h,000h,0e5h,02ch,0e5h,02ch,0e7h,02fh,02ch,0e5h	; a8c2  ,/./.1...,.,./,.
	defb 02ah,028h,025h,0e5h,025h,0e7h,02ah,0e9h,000h,0e5h,027h,0edh,089h,0f4h,080h,086h	; a8d2  *(%.%.*...'.....
	defb 0a8h,096h,0aah,000h,0f1h,080h,086h,0a8h,096h,0aah,097h,068h,0a9h,019h,0e5h,019h	; a8e2  ...........h....
	defb 0e7h,025h,019h,0e5h,01dh,020h,012h,0e7h,01eh,012h,01eh,014h,0e5h,014h,0e7h,020h	; a8f2  .%... .........
	defb 014h,0e5h,01bh,020h,019h,0e7h,025h,019h,025h,017h,0e5h,017h,0e7h,023h,017h,0e5h	; a902  ... ..%.%....#..
	defb 01eh,022h,019h,0e7h,025h,019h,025h,097h,075h,0a9h,012h,0e5h,012h,0e7h,01eh,012h	; a912  ."..%.%.u.......
	defb 0e5h,019h,01eh,014h,0e7h,001h,020h,001h,097h,07fh,0a9h,019h,0e5h,019h,0e7h,025h	; a922  ...... ........%
	defb 019h,0e5h,020h,025h,015h,015h,001h,021h,0e7h,01eh,0e5h,01ch,019h,014h,014h,0e7h	; a932  .. %...!........
	defb 020h,014h,0e5h,01bh,020h,012h,012h,001h,01eh,0e7h,012h,0e5h,019h,01eh,097h,08fh	; a942   ... ...........
	defb 0a9h,014h,014h,001h,014h,0e7h,014h,0e5h,014h,014h,020h,020h,001h,020h,0e7h,020h	; a952  ..........  . .
	defb 0e5h,020h,020h,080h,0ech,0a8h,020h,064h,020h,020h,064h,040h,020h,064h,020h,064h	; a962  .  ... d  d@ d d
	defb 000h,068h,0a9h,020h,064h,020h,020h,064h,064h,020h,044h,020h,044h,020h,064h,020h	; a972  .h. d  dd D D d
	defb 020h,064h,064h,020h,020h,044h,020h,020h,064h,020h,000h,07fh,0a9h,020h,020h,044h	; a982   dd  D  d ...  D
	defb 020h,020h,064h,064h,020h,020h,044h,020h,020h,064h,020h,003h,000h,001h,00fh,004h	; a992    dd  D  d .....
	defb 041h,000h,003h,000h,0bch,0a9h,001h,001h,00eh,004h,000h,000h,003h,001h,02fh,0aah	; a9a2  A............./.
	defb 002h,001h,00fh,002h,041h,000h,003h,002h,069h,0aah,08dh,010h,002h,08dh,011h,004h	; a9b2  ....A...i.......
	defb 02fh,0e5h,036h,0e3h,081h,011h,0c2h,0a9h,02fh,0e5h,036h,0e5h,02fh,0e5h,036h,0e3h	; a9c2  /.6...../.6./.6.
	defb 034h,033h,031h,02fh,02eh,02dh,02ah,0e5h,000h,089h,00ch,087h,00dh,036h,0e3h,036h	; a9d2  431/.-*......6.6
	defb 036h,087h,00fh,089h,0f4h,081h,010h,0bfh,0a9h,027h,0e3h,000h,02ah,02eh,000h,031h	; a9e2  6........'..*..1
	defb 033h,000h,036h,03ah,000h,031h,031h,000h,03ah,03ah,03bh,03bh,000h,03ah,03ah,000h	; a9f2  3.6:.11.::...::.
	defb 03ah,000h,039h,039h,000h,039h,038h,038h,000h,037h,08dh,010h,004h,02fh,0e5h,036h	; aa02  :.99.988.7.../.6
	defb 0e3h,081h,010h,00fh,0aah,02fh,0e5h,036h,0e5h,036h,0e3h,036h,000h,034h,034h,000h	; aa12  ...../.6.6.6.44.
	defb 033h,033h,031h,031h,02fh,02fh,02dh,02dh,000h,02ah,080h,0bch,0a9h,08dh,010h,002h	; aa22  3311//--.*......
	defb 000h,0e3h,012h,0e7h,013h,014h,019h,0f1h,000h,0e3h,016h,0e7h,015h,014h,013h,0f1h	; aa32  ................
	defb 081h,010h,032h,0aah,000h,0e3h,016h,0e7h,019h,017h,016h,0f1h,000h,0e3h,017h,0e7h	; aa42  ..2.............
	defb 016h,015h,014h,0f1h,000h,0e3h,012h,0e7h,013h,014h,019h,0f1h,000h,0e3h,016h,0e7h	; aa52  ................
	defb 015h,014h,013h,0f1h,080h,02fh,0aah,097h,0b8h,0aah,08dh,010h,002h,012h,0e5h,001h	; aa62  ...../..........
	defb 013h,001h,014h,001h,019h,001h,016h,001h,015h,001h,014h,001h,013h,0e3h,001h,001h	; aa72  ................
	defb 001h,081h,010h,06fh,0aah,097h,0cdh,0aah,016h,0e5h,001h,019h,001h,017h,001h,016h	; aa82  ...o............
	defb 001h,017h,001h,016h,001h,015h,001h,014h,0e3h,014h,000h,013h,097h,0b8h,0aah,012h	; aa92  ................
	defb 0e5h,001h,013h,001h,014h,001h,019h,001h,016h,001h,015h,001h,014h,001h,013h,0e3h	; aaa2  ................
	defb 001h,001h,001h,080h,069h,0aah,020h,044h,020h,044h,020h,044h,020h,044h,020h,044h	; aab2  ....i. D D D D D
	defb 020h,044h,020h,044h,020h,044h,044h,044h,000h,0b8h,0aah,020h,044h,020h,044h,020h	; aac2   D D DDD... D D
	defb 044h,020h,044h,020h,044h,020h,044h,020h,044h,064h,064h,020h,064h,003h,000h,001h	; aad2  D D D D Ddd d...
	defb 00eh,004h,041h,000h,002h,000h,0feh,0aah,001h,001h,00fh,004h,041h,000h,002h,001h	; aae2  ..A.........A...
	defb 050h,0abh,002h,001h,00dh,009h,000h,000h,002h,002h,0b2h,0abh,08dh,010h,002h,08dh	; aaf2  P...............
	defb 011h,002h,016h,0e5h,022h,01dh,025h,000h,022h,0e7h,000h,0e5h,081h,011h,004h,0abh	; ab02  ....".%.".......
	defb 08dh,011h,002h,014h,020h,01bh,024h,000h,020h,0e7h,000h,0e5h,081h,011h,015h,0abh	; ab12  .... .$. .......
	defb 081h,010h,001h,0abh,08dh,010h,002h,012h,01eh,019h,022h,000h,01eh,019h,012h,014h	; ab22  ..........".....
	defb 020h,01bh,024h,000h,020h,01bh,014h,016h,022h,01dh,027h,0e7h,025h,000h,0e5h,016h	; ab32   .$. ...".'.%...
	defb 022h,01dh,029h,0e7h,025h,000h,0e5h,081h,010h,029h,0abh,080h,0feh,0aah,02eh,0e5h	; ab42  ".).%....)......
	defb 031h,035h,038h,0e7h,037h,000h,0e5h,035h,037h,033h,0e9h,000h,0e7h,02ch,0ebh,030h	; ab52  158.7..573...,.0
	defb 0e5h,02eh,02ch,0f3h,000h,0e5h,02eh,0e5h,031h,035h,038h,0e7h,037h,000h,0e5h,035h	; ab62  ..,.....158.7..5
	defb 037h,033h,0e9h,000h,0e7h,02ch,0f4h,000h,0e5h,030h,0e7h,02ch,0e5h,031h,02ch,033h	; ab72  73...,...0.,.1,3
	defb 02ch,031h,030h,0e7h,02ch,033h,0e5h,031h,030h,000h,031h,0e7h,030h,033h,0e5h,031h	; ab82  ,10.,3.10.1.03.1
	defb 030h,02eh,02ch,02eh,0fch,000h,0f3h,030h,0e7h,02ch,033h,0e5h,031h,030h,000h,031h	; ab92  0.,....0.,3.10.1
	defb 0e7h,030h,033h,0e5h,031h,030h,02eh,02ch,000h,02eh,0f5h,000h,0ebh,080h,050h,0abh	; aba2  .03.10.,......P.
	defb 000h,0edh,000h,0e5h,02ch,0f5h,000h,0e3h,030h,0e5h,02eh,02ch,0f3h,000h,0e3h,000h	; abb2  ....,...0..,....
	defb 02eh,0e5h,031h,035h,038h,0e7h,037h,000h,0e3h,000h,035h,0e5h,037h,033h,0e9h,000h	; abc2  ..158.7...5.73..
	defb 0f1h,000h,0e5h,02ch,0f4h,033h,0f2h,035h,0e7h,036h,035h,0e5h,033h,0e7h,030h,036h	; abd2  ...,.3.5.65.3.06
	defb 0e5h,035h,033h,000h,035h,0e7h,033h,036h,0e5h,035h,033h,031h,030h,025h,0fch,000h	; abe2  .53.5.36.5310%..
	defb 0fbh,030h,0e7h,02ch,033h,0e5h,031h,030h,000h,031h,0e7h,030h,033h,0e5h,031h,030h	; abf2  .0.,3.10.1.03.10
	defb 02eh,02ch,0f1h,000h,0e5h,02eh,0fch,000h,0e9h,080h,0b2h,0abh,003h,000h,001h,00fh	; ac02  .,..............
	defb 004h,000h,00ch,002h,000h,02dh,0ach,001h,001h,00dh,002h,000h,0f4h,002h,001h,071h	; ac12  .....-.........q
	defb 0ach,002h,003h,00eh,002h,000h,0f4h,002h,002h,0a7h,0ach,096h,0f7h,08dh,010h,002h	; ac22  ................
	defb 02eh,0f2h,02bh,0e5h,02ch,02bh,000h,027h,0f3h,000h,0e5h,022h,024h,027h,02eh,000h	; ac32  ..+.,+.'..."$'..
	defb 02eh,000h,032h,02eh,000h,030h,0fah,081h,010h,032h,0ach,02eh,0e5h,037h,0e7h,035h	; ac42  ..2..0...2...7.5
	defb 0e5h,038h,037h,035h,033h,02bh,02eh,033h,035h,038h,037h,035h,033h,030h,02ch,031h	; ac52  .8753+.3587530,1
	defb 02ch,033h,02ch,031h,02ch,030h,02ch,027h,031h,030h,0e7h,02ch,080h,02fh,0ach,096h	; ac62  ,3,1,0,'10.,./..
	defb 0f7h,08dh,010h,002h,08dh,011h,00ch,02bh,0e5h,027h,081h,011h,079h,0ach,020h,02ch	; ac72  .......+.'..y. ,
	defb 022h,02ch,024h,02ch,027h,030h,081h,010h,076h,0ach,08dh,010h,008h,02bh,027h,081h	; ac82  ",$,'0..v....+'.
	defb 010h,08fh,0ach,020h,000h,029h,000h,024h,000h,029h,000h,020h,0f2h,027h,0e5h,020h	; ac92  ... .).$.). .'.
	defb 0e7h,024h,080h,073h,0ach,096h,0f7h,097h,013h,0adh,08dh,010h,006h,02eh,0e5h,000h	; aca2  .$.s............
	defb 02eh,000h,081h,010h,0afh,0ach,097h,01ah,0adh,027h,000h,027h,001h,027h,001h,02ch	; acb2  .........'.'.'.,
	defb 001h,097h,013h,0adh,08dh,010h,006h,02eh,0e5h,000h,02eh,000h,081h,010h,0c9h,0ach	; acc2  ................
	defb 097h,022h,0adh,027h,000h,027h,001h,027h,001h,0e3h,001h,02ch,001h,001h,001h,097h	; acd2  .".'.'.'...,....
	defb 013h,0adh,02eh,0e5h,000h,02eh,001h,02eh,000h,02eh,001h,097h,02dh,0adh,02eh,000h	; ace2  ............-...
	defb 02eh,001h,02eh,000h,02eh,000h,097h,035h,0adh,024h,001h,022h,001h,024h,001h,022h	; acf2  .......5.$.".$."
	defb 001h,038h,030h,0e3h,001h,02ch,001h,030h,001h,02ch,0e5h,02eh,030h,033h,080h,0a9h	; ad02  .80..,.0.,..03..
	defb 0ach,020h,020h,064h,044h,000h,013h,0adh,020h,020h,064h,044h,020h,044h,064h,044h	; ad12  .  dD...  dD DdD
	defb 020h,020h,064h,044h,020h,044h,044h,064h,044h,044h,044h,020h,020h,064h,044h,020h	; ad22    dD DDdDDD  dD
	defb 020h,064h,020h,020h,044h,020h,044h,020h,044h,020h,044h,064h,064h,044h,064h,044h	; ad32   d  D D D DddDdD
	defb 064h,044h,064h,064h,064h,064h,003h,000h,001h,00fh,002h,000h,000h,002h,000h,067h	; ad42  dDdddd.........g
	defb 0adh,001h,001h,00dh,002h,000h,00ch,002h,001h,0cch,0adh,002h,003h,00eh,002h,000h	; ad52  ................
	defb 000h,002h,002h,031h,0aeh,08dh,010h,002h,029h,0e5h,024h,027h,028h,029h,02ch,02bh	; ad62  ...1....).$'(),+
	defb 027h,022h,02eh,02ch,029h,02ch,02bh,029h,027h,029h,024h,027h,028h,029h,02ch,02bh	; ad72  '".,),+)')$'(),+
	defb 027h,022h,022h,023h,023h,024h,024h,027h,027h,081h,010h,06ah,0adh,029h,0e3h,024h	; ad82  '""##$$''..j.).$
	defb 027h,028h,029h,02ch,000h,0fdh,08dh,010h,002h,02ch,0e5h,01bh,02ah,02bh,02ch,02fh	; ad92  '(),.....,..*+,/
	defb 02eh,02ah,019h,025h,02fh,02ch,02fh,02eh,02ch,02ah,02ch,01bh,02ah,02bh,02ch,02fh	; ada2  .*.%/,/.,*,.*+,/
	defb 02eh,02ah,019h,019h,01ah,01ah,01bh,01bh,02ah,02ah,081h,010h,09bh,0adh,029h,0e3h	; adb2  .*......**....).
	defb 024h,027h,028h,029h,02ch,000h,0fdh,080h,067h,0adh,08dh,010h,002h,035h,0e5h,030h	; adc2  $'(),...g....5.0
	defb 033h,034h,035h,038h,037h,033h,02eh,03ah,038h,035h,038h,037h,035h,033h,035h,030h	; add2  345873.:85875350
	defb 033h,034h,035h,038h,037h,033h,02eh,02eh,02fh,02fh,030h,030h,033h,033h,081h,010h	; ade2  345873..//0033..
	defb 0cfh,0adh,035h,0e3h,030h,033h,034h,035h,038h,000h,0fdh,08dh,010h,002h,038h,0e5h	; adf2  ..5.03458.....8.
	defb 027h,036h,037h,038h,03bh,03ah,036h,025h,031h,03bh,038h,03bh,03ah,038h,036h,038h	; ae02  '678.:6%1.8.:868
	defb 027h,036h,037h,038h,03bh,03ah,036h,025h,025h,026h,026h,027h,027h,036h,036h,081h	; ae12  '678.:6%%&&''66.
	defb 010h,000h,0aeh,035h,0e3h,030h,033h,034h,035h,038h,000h,0fdh,080h,0cch,0adh,08dh	; ae22  ...5.03458......
	defb 010h,001h,097h,0f0h,0aeh,08dh,011h,003h,011h,0e3h,011h,01dh,01dh,011h,011h,01dh	; ae32  ................
	defb 01dh,011h,011h,01dh,01dh,011h,01dh,011h,01dh,081h,011h,03ah,0aeh,016h,016h,022h	; ae42  ...........:..."
	defb 022h,015h,015h,021h,021h,097h,0f7h,0aeh,014h,014h,020h,020h,013h,013h,01fh,01fh	; ae52  "..!!.....  ....
	defb 097h,0f0h,0aeh,08dh,011h,003h,011h,0e3h,011h,01dh,01dh,011h,011h,01dh,01dh,011h	; ae62  ................
	defb 011h,01dh,01dh,011h,01dh,011h,01dh,081h,011h,068h,0aeh,097h,0fch,0aeh,016h,016h	; ae72  .........h......
	defb 022h,022h,015h,015h,021h,021h,014h,014h,020h,020h,013h,013h,01fh,01fh,081h,010h	; ae82  ""..!!..  ......
	defb 0c2h,0aeh,097h,00ch,0afh,011h,011h,011h,011h,011h,011h,097h,010h,0afh,01dh,01dh	; ae92  ................
	defb 01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,097h,00ch,0afh,016h,016h,016h,016h,015h	; aea2  ................
	defb 015h,015h,015h,014h,014h,014h,014h,013h,013h,013h,013h,089h,003h,080h,034h,0aeh	; aeb2  ..............4.
	defb 089h,0fdh,097h,00ch,0afh,011h,011h,011h,011h,011h,011h,097h,010h,0afh,01dh,01dh	; aec2  ................
	defb 01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,097h,00ch,0afh,016h,016h,016h,016h,015h	; aed2  ................
	defb 015h,015h,015h,014h,014h,014h,014h,013h,013h,013h,013h,080h,031h,0aeh,064h,020h	; aee2  ............1.d
	defb 020h,020h,000h,0f0h,0aeh,064h,020h,000h,0f7h,0aeh,064h,064h,064h,064h,064h,064h	; aef2    ...d ...dddddd
	defb 064h,064h,064h,020h,020h,064h,020h,020h,064h,020h,064h,000h,00ch,0afh,020h,000h	; af02  ddd  d  d d... .
	defb 010h,0afh	; af12

; ======================================================================
; CODIGO 0xaf14..0xb04b  (311 bytes)
; ======================================================================


L_AF14:
	ld hl,0e023h		;af14
	ld de,0e024h		;af17
	ld bc,00013h		;af1a
	ld (hl),000h		;af1d
	ldir		;af1f
	ld hl,0e025h		;af21
	ld c,000h		;af24
	ld a,(0e063h)		;af26   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ld b,008h		;af29
	call L_B4E8		;af2b
	ld a,(0e064h)		;af2e
	ld b,006h		;af31
	call L_B4E8		;af33
	ld a,(0e061h)		;af36   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ld b,008h		;af39
	call L_B4E8		;af3b
	ld a,(0e062h)		;af3e
	ld b,005h		;af41
	call L_B4E8		;af43
	ld a,(0e020h)		;af46   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	cp 002h		;af49
	jr nz,L_AF51		;af4b
	ld a,001h		;af4d
	jr z,L_AF5A		;af4f
L_AF51:
	cp 006h		;af51
	jr nz,L_AF59		;af53
	ld a,002h		;af55
	jr z,L_AF5A		;af57
L_AF59:
	xor a			;af59
L_AF5A:
	ld b,002h		;af5a
	call L_B4E8		;af5c
	ld a,(0e01fh)		;af5f   ; 0xE01F escudo (b7:5868)
	ld b,002h		;af62
	call L_B4E8		;af64
	ld a,(0e021h)		;af67   ; 0xE021 objeto 0xE021 (b7:4E85)
	ld b,002h		;af6a
	call L_B4E8		;af6c
	ld a,(0e01dh)		;af6f   ; 0xE01D objetos (bits; b7:4E90)
	ld b,003h		;af72
	call L_B4E8		;af74
	ld a,(0e05fh)		;af77   ; 0xE05F cristales (b7:5075)
	ld b,007h		;af7a
	call L_B4E8		;af7c
	ld a,(0e051h)		;af7f
	ld b,006h		;af82
	call L_B4E8		;af84
	ld a,(0e050h)		;af87   ; 0xE050 dinero (b7:503E)
	ld b,008h		;af8a
	call L_B4E8		;af8c
	ld a,(0e01eh)		;af8f   ; 0xE01E jefes vencidos (b7:593D)
	ld b,007h		;af92
	call L_B4E8		;af94
	ld a,(0e0a4h)		;af97   ; 0xE0A4 objetos 0x0C que se tienen (b7:4EB4)
	ld b,002h		;af9a
	call L_B4E8		;af9c
	ld a,r		;af9f
	ld b,004h		;afa1
	call L_B4E8		;afa3
	xor a			;afa6
	ld h,a			;afa7
	ld l,a			;afa8
	ld d,a			;afa9
	ld c,a			;afaa
	exx			;afab
	ld hl,0e025h		;afac
	ld b,00eh		;afaf
L_AFB1:
	ld a,(hl)			;afb1
	exx			;afb2
	ld e,a			;afb3
	add hl,de			;afb4
	exx			;afb5
	inc hl			;afb6
	djnz L_AFB1		;afb7
	exx			;afb9
	ld e,l			;afba
	ld d,h			;afbb
	ld a,h			;afbc
	ld hl,0e033h		;afbd
	ld b,002h		;afc0
	call L_B4E8		;afc2
	ld a,e			;afc5
	ld b,008h		;afc6
	call L_B4E8		;afc8
	ld hl,0e023h		;afcb
	ld a,d			;afce
	ld b,002h		;afcf
	call L_B4E8		;afd1
	ld a,e			;afd4
	ld b,008h		;afd5
	call L_B4E8		;afd7
	ld hl,0e023h		;afda
	ld a,(hl)			;afdd
	inc hl			;afde
	add a,(hl)			;afdf
	inc hl			;afe0
	and 01fh		;afe1
	ld b,010h		;afe3
L_AFE5:
	xor (hl)			;afe5
	ld (hl),a			;afe6   ; al sprite
	inc hl			;afe7
	djnz L_AFE5		;afe8
	xor a			;afea
	ld l,a			;afeb
	ld h,a			;afec
	ld d,a			;afed
	ld c,a			;afee
	exx			;afef
	ld hl,0e023h		;aff0
	ld b,012h		;aff3
L_AFF5:
	ld a,(hl)			;aff5
	exx			;aff6
	ld e,a			;aff7
	add hl,de			;aff8
	exx			;aff9
	inc hl			;affa
	djnz L_AFF5		;affb
	exx			;affd
	ld e,l			;affe
	ld a,h			;afff
	ld hl,0e035h		;b000
	ld b,002h		;b003
	call L_B4E8		;b005
	ld a,e			;b008
	ld b,008h		;b009
	call L_B4E8		;b00b
	ld b,014h		;b00e
	ld hl,0e023h		;b010
L_B013:
	ld a,(hl)			;b013
	add a,b			;b014
	and 01fh		;b015
	ld (hl),a			;b017   ; al sprite
	inc hl			;b018
	djnz L_B013		;b019
	call 04010h		;b01b   ; vdp_sin_irq: R1 = 0xC2
	ld a,(00007h)		;b01e   ; el puerto de escritura del VDP (0x98)
	ld c,a			;b021   ; en C
	ld hl,0e023h		;b022
	exx			;b025
	ld hl,039c7h		;b026
	ld de,00020h		;b029
	ld b,002h		;b02c
L_B02E:
	call 00053h		;b02e   ; BIOS SETWRT - Enables VDP to write
	exx			;b031
	ld b,00ah		;b032
L_B034:
	ld e,(hl)			;b034
	ld d,000h		;b035
	push hl			;b037
	ld hl,0b063h		;b038
	add hl,de			;b03b
	ld a,(hl)			;b03c
	out (c),a		;b03d
	pop hl			;b03f
	inc hl			;b040
	djnz L_B034		;b041
	exx			;b043
	add hl,de			;b044
	djnz L_B02E		;b045
	call 04019h		;b047   ; vdp_con_irq: R1 = 0xE2
	ret			;b04a

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb04b..0xb083  (56 bytes)
DATA_B04B:
	defb 045h,039h,059h,04fh,055h,052h,020h,050h,041h,053h,053h,020h,057h,04fh,052h,044h	; b04b  E9YOUR PASS WORD
	defb 0ffh,08bh,039h,049h,053h,0ffh,0ffh,0ffh,050h,042h,05ah,046h,04eh,041h,033h,043h	; b05b  ..9IS...PBZFNA3C
	defb 034h,054h,047h,052h,044h,04fh,057h,04dh,032h,053h,04ah,049h,038h,04bh,04ch,056h	; b06b  4TGRDOWM2SJI8KLV
	defb 037h,051h,035h,055h,059h,048h,036h,045h	; b07b  7Q5UYH6E

; ======================================================================
; CODIGO 0xb083..0xb1f6  (371 bytes)
; ======================================================================


L_B083:
	push bc			;b083
	ex de,hl			;b084
	ld hl,0b063h		;b085
	ld b,020h		;b088
L_B08A:
	ld a,(de)			;b08a
	cp (hl)			;b08b
	jr z,L_B096		;b08c
	inc hl			;b08e
	djnz L_B08A		;b08f
	ex de,hl			;b091
	ld a,0ffh		;b092
	pop bc			;b094
	ret			;b095
L_B096:
	ex de,hl			;b096
	ld a,020h		;b097
	sub b			;b099
	pop bc			;b09a
	ret			;b09b
L_B09C:
	ld a,022h		;b09c
	call 04046h		;b09e   ; b1 funcion 0x02
	call 04055h		;b0a1   ; pantalla_off: R1 = 0x80
	ld a,060h		;b0a4
	call 04046h		;b0a6   ; b3 funcion 0x00
	call 0408bh		;b0a9   ; pinta_marco: el marco del marcador
	call 04010h		;b0ac   ; vdp_sin_irq: R1 = 0xC2
	ld a,0c2h		;b0af
	call 04046h		;b0b1   ; b6 funcion 0x02
	call 04019h		;b0b4   ; vdp_con_irq: R1 = 0xE2
	ld hl,0b23dh		;b0b7
	call 04022h		;b0ba   ; pinta_texto: [VRAM][caracteres..0xFF] hasta 0xFFFF, desde HL
	ld a,010h		;b0bd
	call 0404ch		;b0bf   ; sonido 0x10
	ld hl,00000h		;b0c2
	ld (0e017h),hl		;b0c5   ; 0xE017 columna de la pantalla en el mundo (b7:4CBC)
	ld hl,0e080h		;b0c8
	ld de,0e081h		;b0cb
	ld (hl),000h		;b0ce
	ld bc,00013h		;b0d0
	ldir		;b0d3
L_B0D5:
	ld hl,03a48h		;b0d5
	ld (0e07bh),hl		;b0d8
	ld hl,0e080h		;b0db
	ld (0e07dh),hl		;b0de
	ld a,030h		;b0e1
	ld (0e07ah),a		;b0e3
	ld b,014h		;b0e6
L_B0E8:
	push bc			;b0e8
L_B0E9:
	call 04028h		;b0e9   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call 04010h		;b0ec   ; vdp_sin_irq: R1 = 0xC2
	ld hl,(0e07bh)		;b0ef
	ld de,00020h		;b0f2
	add hl,de			;b0f5
	ld a,01ah		;b0f6
	call 0004dh		;b0f8   ; BIOS WRTVRM - Writes data in VRAM
	call L_B2F5		;b0fb
	ld l,a			;b0fe   ; HL = A
	ld h,000h		;b0ff
	add hl,hl			;b101   ; * 4
	add hl,hl			;b102
	add hl,hl			;b103
	ld de,02800h		;b104
	add hl,de			;b107
	ld bc,00008h		;b108
	ld a,(0e07ah)		;b10b
	add a,020h		;b10e
	ld (0e07ah),a		;b110
	call 00056h		;b113   ; BIOS FILVRM - Fills VRAM with value
	call 04019h		;b116   ; vdp_con_irq: R1 = 0xE2
	call L_B4C2		;b119
	or a			;b11c
	jp nz,L_B1E6		;b11d
	ld a,(0e000h)		;b120   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	bit 4,a		;b123
	jr z,L_B15C		;b125
	xor a			;b127
	ld (0e075h),a		;b128   ; 0xE075 el disparo se ha soltado (b7:451A)
	call L_B549		;b12b
	jp c,L_B0E9		;b12e
	push af			;b131
	ld a,021h		;b132
	call 0404ch		;b134   ; sonido 0x21
	ld hl,(0e07bh)		;b137
	ld de,00020h		;b13a
	add hl,de			;b13d
	call 04010h		;b13e   ; vdp_sin_irq: R1 = 0xC2
	ld a,02fh		;b141
	call 0004dh		;b143   ; BIOS WRTVRM - Writes data in VRAM
	call 04019h		;b146   ; vdp_con_irq: R1 = 0xE2
	pop af			;b149
	cp 02ch		;b14a
	jp z,L_B1C5		;b14c
	cp 02dh		;b14f
	jp z,L_B1A6		;b151
	cp 02eh		;b154
	jp z,L_B336		;b156
	jp L_B18C		;b159
L_B15C:
	ld hl,0e075h		;b15c   ; 0xE075 el disparo se ha soltado (b7:451A)
	ld a,(hl)			;b15f
	or a			;b160
	jr nz,L_B0E9		;b161
	ld (hl),001h		;b163
	ld a,021h		;b165
	call 0404ch		;b167   ; sonido 0x21
	ld hl,(0e07bh)		;b16a
	ld de,00020h		;b16d
	add hl,de			;b170
	call 04010h		;b171   ; vdp_sin_irq: R1 = 0xC2
	ld a,02fh		;b174
	call 0004dh		;b176   ; BIOS WRTVRM - Writes data in VRAM
	call 04019h		;b179   ; vdp_con_irq: R1 = 0xE2
	call L_B2F5		;b17c
	cp 02ch		;b17f
	jr z,L_B1C5		;b181
	cp 02dh		;b183
	jr z,L_B1A6		;b185
	cp 02eh		;b187
	jp z,L_B336		;b189
L_B18C:
	push af			;b18c
	call 04010h		;b18d   ; vdp_sin_irq: R1 = 0xC2
	pop af			;b190
	push af			;b191
	ld hl,(0e07bh)		;b192
	call 0004dh		;b195   ; BIOS WRTVRM - Writes data in VRAM
	call 04019h		;b198   ; vdp_con_irq: R1 = 0xE2
	pop af			;b19b
	ld hl,(0e07dh)		;b19c
	ld (hl),a			;b19f   ; al sprite
	inc hl			;b1a0
	ld (0e07dh),hl		;b1a1
	jr L_B1AD		;b1a4
L_B1A6:
	ld hl,(0e07dh)		;b1a6
	inc hl			;b1a9
	ld (0e07dh),hl		;b1aa
L_B1AD:
	ld hl,(0e07bh)		;b1ad
	inc hl			;b1b0
	ld a,l			;b1b1
	cp 052h		;b1b2
	jr nz,L_B1B9		;b1b4
	ld hl,03a88h		;b1b6
L_B1B9:
	ld (0e07bh),hl		;b1b9
	pop bc			;b1bc
	dec b			;b1bd
	jp nz,L_B0E8		;b1be
	push bc			;b1c1
	jp L_B336		;b1c2
L_B1C5:
	pop bc			;b1c5
	ld a,b			;b1c6
	cp 014h		;b1c7
	jp z,L_B0E8		;b1c9
	inc b			;b1cc
	push bc			;b1cd
	ld hl,(0e07bh)		;b1ce
	ld a,l			;b1d1
	cp 088h		;b1d2
	jr nz,L_B1D9		;b1d4
	ld hl,03a52h		;b1d6
L_B1D9:
	dec hl			;b1d9
	ld (0e07bh),hl		;b1da
	ld hl,(0e07dh)		;b1dd
	dec hl			;b1e0
	ld (0e07dh),hl		;b1e1
	jr $+86		;b1e4
L_B1E6:
	ld de,(0e017h)		;b1e6   ; 0xE017 columna de la pantalla en el mundo (b7:4CBC)
	ld c,a			;b1ea
	ld b,000h		;b1eb
	ld hl,0b1f6h		;b1ed
	add hl,bc			;b1f0
	ld a,(hl)			;b1f1
	dec hl			;b1f2
	ld l,(hl)			;b1f3
	ld h,a			;b1f4
	jp (hl)			;b1f5

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb1f6..0xb1fe  (8 bytes)
DATA_B1F6:
	defb 0feh,0b1h,029h,0b2h,01bh,0b2h,00ch,0b2h	; b1f6  ..).....

; ======================================================================
; CODIGO 0xb1fe..0xb23d  (63 bytes)
; ======================================================================


L_B1FE:
	call L_B309		;b1fe
	ld a,e			;b201
	or a			;b202
	jr z,L_B208		;b203
	dec e			;b205
	jr L_B236		;b206
L_B208:
	ld e,008h		;b208
	jr L_B236		;b20a
L_B20C:
	call L_B309		;b20c
	ld a,e			;b20f
	cp 008h		;b210
	jr z,L_B217		;b212
	inc e			;b214
	jr L_B236		;b215
L_B217:
	ld e,000h		;b217
	jr L_B236		;b219
L_B21B:
	call L_B309		;b21b
	ld a,d			;b21e
	or a			;b21f
	jr z,L_B225		;b220
	dec d			;b222
	jr L_B236		;b223
L_B225:
	ld d,003h		;b225
	jr L_B236		;b227
L_B229:
	call L_B309		;b229
	ld a,d			;b22c
	cp 003h		;b22d
	jr z,L_B234		;b22f
	inc d			;b231
	jr L_B236		;b232
L_B234:
	ld d,000h		;b234
L_B236:
	ld (0e017h),de		;b236   ; 0xE017 columna de la pantalla en el mundo (b7:4CBC)
L_B23A:
	jp L_B0E9		;b23a

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb23d..0xb2f5  (184 bytes)
DATA_B23D:
	defb 0a5h,038h,049h,04eh,050h,055h,054h,020h,050h,041h,053h,053h,057h,04fh,052h,044h	; b23d  .8INPUT PASSWORD
	defb 0ffh,004h,039h,041h,020h,042h,020h,043h,020h,044h,020h,045h,020h,046h,020h,047h	; b24d  ..9A B C D E F G
	defb 020h,048h,020h,049h,0ffh,044h,039h,04ah,020h,04bh,020h,04ch,020h,04dh,020h,04eh	; b25d   H I.D9J K L M N
	defb 020h,04fh,020h,050h,020h,051h,020h,052h,0ffh,084h,039h,053h,020h,054h,020h,055h	; b26d   O P Q R..9S T U
	defb 020h,056h,020h,057h,020h,058h,020h,059h,020h,05ah,020h,032h,0ffh,0c4h,039h,033h	; b27d   V W X Y Z 2..93
	defb 020h,034h,020h,035h,020h,036h,020h,037h,020h,038h,020h,02ch,020h,02dh,020h,02eh	; b28d   4 5 6 7 8 , - .
	defb 0ffh,068h,03ah,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,0ffh,0a8h,03ah	; b29d  .h://////////..:
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,0ffh,0ffh,0ffh,041h,042h,043h	; b2ad  //////////...ABC
	defb 044h,045h,046h,047h,048h,049h,04ah,04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h	; b2bd  DEFGHIJKLMNOPQRS
	defb 054h,055h,056h,057h,058h,059h,05ah,032h,033h,034h,035h,036h,037h,038h,02ch,02dh	; b2cd  TUVWXYZ2345678,-
	defb 02eh,003h,03ah,0c9h,0e1h,0bch,0dbh,0e2h,0c3h,0e0h,020h,086h,0e0h,020h,091h,086h	; b2dd  ..:....... .. ..
	defb 0e0h,082h,09fh,08dh,0e3h,0ffh,0ffh,0ffh	; b2ed  ........

; ======================================================================
; CODIGO 0xb2f5..0xb49c  (423 bytes)
; ======================================================================


L_B2F5:
	ld bc,(0e017h)		;b2f5   ; 0xE017 columna de la pantalla en el mundo (b7:4CBC)
	ld a,b			;b2f9
	add a,a			;b2fa
	add a,b			;b2fb
	ld b,a			;b2fc
	add a,a			;b2fd
	add a,b			;b2fe
	add a,c			;b2ff
	ld c,a			;b300
	ld b,000h		;b301
	ld hl,0b2bah		;b303
	add hl,bc			;b306
	ld a,(hl)			;b307
	ret			;b308
L_B309:
	push de			;b309
	call L_B2F5		;b30a
	ld l,a			;b30d   ; HL = A
	ld h,000h		;b30e
	add hl,hl			;b310   ; * 4
	add hl,hl			;b311
	add hl,hl			;b312
	ld de,02800h		;b313
	add hl,de			;b316
	cp 030h		;b317
	jr c,L_B324		;b319
	cp 03ah		;b31b
	jr nc,L_B324		;b31d
	ld a,0f0h		;b31f
	ex af,af'			;b321
	jr L_B327		;b322
L_B324:
	ld a,0a0h		;b324
	ex af,af'			;b326
L_B327:
	call 04010h		;b327   ; vdp_sin_irq: R1 = 0xC2
	ld bc,00008h		;b32a
	ex af,af'			;b32d
	call 00056h		;b32e   ; BIOS FILVRM - Fills VRAM with value
	call 04019h		;b331   ; vdp_con_irq: R1 = 0xE2
	pop de			;b334
	ret			;b335
L_B336:
	pop bc			;b336
	ld hl,0e080h		;b337
	ld de,0e023h		;b33a
	ld bc,00014h		;b33d
	ldir		;b340
	call L_B309		;b342
	ld hl,0e023h		;b345
	ld b,014h		;b348
L_B34A:
	ld a,(hl)			;b34a
	call L_B083		;b34b
	cp 0ffh		;b34e
	jp z,L_B49F		;b350
	ld (hl),a			;b353   ; al sprite
	inc hl			;b354
	djnz L_B34A		;b355
	ld b,014h		;b357
	ld hl,0e023h		;b359
L_B35C:
	ld a,(hl)			;b35c
	sub b			;b35d
	and 01fh		;b35e
	ld (hl),a			;b360   ; al sprite
	inc hl			;b361
	djnz L_B35C		;b362
	xor a			;b364
	ld h,a			;b365
	ld l,a			;b366
	ld d,a			;b367
	exx			;b368
	ld hl,0e023h		;b369
	ld b,012h		;b36c
L_B36E:
	ld a,(hl)			;b36e
	inc hl			;b36f
	exx			;b370
	ld e,a			;b371
	add hl,de			;b372
	exx			;b373
	djnz L_B36E		;b374
	exx			;b376
	ld e,l			;b377
	rl e		;b378
	rl h		;b37a
	rl e		;b37c
	rl h		;b37e
	rl e		;b380
	rl h		;b382
	ld a,h			;b384
	and 01fh		;b385
	ld d,a			;b387
	ld a,l			;b388
	and 01fh		;b389
	ld e,a			;b38b
	ld hl,0e035h		;b38c
	ld a,d			;b38f
	cp (hl)			;b390
	jp nz,L_B49F		;b391
	inc hl			;b394
	ld a,e			;b395
	cp (hl)			;b396
	jp nz,L_B49F		;b397
	ld b,00fh		;b39a
	ld hl,0e033h		;b39c
L_B39F:
	ld a,(hl)			;b39f
	inc hl			;b3a0
	xor (hl)			;b3a1
	ld (hl),a			;b3a2
	dec hl			;b3a3
	dec hl			;b3a4
	djnz L_B39F		;b3a5
	dec hl			;b3a7
	ld a,(hl)			;b3a8
	inc hl			;b3a9
	add a,(hl)			;b3aa
	inc hl			;b3ab
	and 01fh		;b3ac
	xor (hl)			;b3ae
	ld (hl),a			;b3af
	dec hl			;b3b0
	ld de,0e034h		;b3b1
	ld a,(de)			;b3b4
	cp (hl)			;b3b5
	jp nz,L_B49F		;b3b6
	dec de			;b3b9
	dec hl			;b3ba
	ld a,(de)			;b3bb
	cp (hl)			;b3bc
	jp nz,L_B49F		;b3bd
	xor a			;b3c0
	ld h,a			;b3c1
	ld l,a			;b3c2
	ld d,a			;b3c3
	exx			;b3c4
	ld hl,0e025h		;b3c5
	ld b,00eh		;b3c8
L_B3CA:
	ld a,(hl)			;b3ca
	inc hl			;b3cb
	exx			;b3cc
	ld e,a			;b3cd
	add hl,de			;b3ce
	exx			;b3cf
	djnz L_B3CA		;b3d0
	exx			;b3d2
	ld e,l			;b3d3
	rl e		;b3d4
	rl h		;b3d6
	rl e		;b3d8
	rl h		;b3da
	rl e		;b3dc
	rl h		;b3de
	ld a,h			;b3e0
	and 01fh		;b3e1
	ld d,a			;b3e3
	ld a,l			;b3e4
	and 01fh		;b3e5
	ld e,a			;b3e7
	ld hl,0e023h		;b3e8
	ld a,d			;b3eb
	cp (hl)			;b3ec
	jp nz,L_B49F		;b3ed
	inc hl			;b3f0
	ld a,e			;b3f1
	cp (hl)			;b3f2
	jp nz,L_B49F		;b3f3
	ld hl,0e025h		;b3f6
	ld c,000h		;b3f9
	ld b,008h		;b3fb
	call L_B51E		;b3fd
	ld (0e063h),a		;b400   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ld b,006h		;b403
	call L_B51E		;b405
	ld (0e064h),a		;b408
	ld b,008h		;b40b
	call L_B51E		;b40d
	ld (0e061h),a		;b410   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ld b,005h		;b413
	call L_B51E		;b415
	ld (0e062h),a		;b418
	ld b,002h		;b41b
	call L_B51E		;b41d
	ld e,a			;b420   ; DE = A
	ld d,000h		;b421
	push hl			;b423
	ld hl,0b49ch		;b424
	add hl,de			;b427
	ld a,(hl)			;b428
	pop hl			;b429
	ld (0e020h),a		;b42a   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	ld b,002h		;b42d
	call L_B51E		;b42f
	ld (0e01fh),a		;b432   ; 0xE01F escudo (b7:5868)
	ld b,002h		;b435
	call L_B51E		;b437
	ld (0e021h),a		;b43a   ; 0xE021 objeto 0xE021 (b7:4E85)
	ld b,003h		;b43d
	call L_B51E		;b43f
	ld (0e01dh),a		;b442   ; 0xE01D objetos (bits; b7:4E90)
	ld b,007h		;b445
	call L_B51E		;b447
	ld (0e05fh),a		;b44a   ; 0xE05F cristales (b7:5075)
	ld b,006h		;b44d
	call L_B51E		;b44f
	ld (0e051h),a		;b452
	ld b,008h		;b455
	call L_B51E		;b457
	ld (0e050h),a		;b45a   ; 0xE050 dinero (b7:503E)
	ld b,007h		;b45d
	call L_B51E		;b45f
	ld (0e01eh),a		;b462   ; 0xE01E jefes vencidos (b7:593D)
	ld b,002h		;b465
	call L_B51E		;b467
	ld (0e0a4h),a		;b46a   ; 0xE0A4 objetos 0x0C que se tienen (b7:4EB4)
	ld a,001h		;b46d
	ld (0e075h),a		;b46f   ; 0xE075 el disparo se ha soltado (b7:451A)
L_B472:
	call 04028h		;b472   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call 04025h		;b475   ; lee_mando: 0xE000 = mandos 1 y 2 + cursores y espacio
	ld a,(0e000h)		;b478   ; 0xE000 mando (bits a 0: 0 arriba, 1 abajo, 2 izq, 3 der, 4 disparo; b7:4353)
	bit 4,a		;b47b
	jr z,L_B485		;b47d
	xor a			;b47f
	ld (0e075h),a		;b480   ; 0xE075 el disparo se ha soltado (b7:451A)
	jr L_B472		;b483
L_B485:
	ld a,(0e075h)		;b485   ; 0xE075 el disparo se ha soltado (b7:451A)
	or a			;b488
	jr nz,L_B472		;b489
	call 04010h		;b48b   ; vdp_sin_irq: R1 = 0xC2
	call 04052h		;b48e   ; limpia_24x24: pone a 0x20 las 24 primeras columnas de las 24 filas de la tabla de no
	call 04019h		;b491   ; vdp_con_irq: R1 = 0xE2
	ld a,001h		;b494
	ld (0e03ch),a		;b496
	jp 0406ah		;b499   ; pon_vdp: pantalla apagada, sonido 0 y los 8 registros del VDP de b7

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb49c..0xb49f  (3 bytes)
DATA_B49C:
	defb 000h,002h,006h	; b49c

; ======================================================================
; CODIGO 0xb49f..0xb581  (226 bytes)
; ======================================================================


L_B49F:
	ld hl,0b2deh		;b49f
	call 04022h		;b4a2   ; pinta_texto: [VRAM][caracteres..0xFF] hasta 0xFFFF, desde HL
	ld b,080h		;b4a5
L_B4A7:
	push bc			;b4a7
	call 04028h		;b4a8   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	pop bc			;b4ab
	djnz L_B4A7		;b4ac
	call 04010h		;b4ae   ; vdp_sin_irq: R1 = 0xC2
	ld hl,03a03h		;b4b1
	ld bc,00012h		;b4b4
	ld a,020h		;b4b7
	call 00056h		;b4b9   ; BIOS FILVRM - Fills VRAM with value
	call 04019h		;b4bc   ; vdp_con_irq: R1 = 0xE2
	jp L_B0D5		;b4bf
L_B4C2:
	call 04025h		;b4c2   ; lee_mando: 0xE000 = mandos 1 y 2 + cursores y espacio
	ld a,(0e001h)		;b4c5   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	ld hl,0e076h		;b4c8
	cp (hl)			;b4cb
	ld b,a			;b4cc
	jr z,L_B4DB		;b4cd
	ld (hl),a			;b4cf
	ld a,018h		;b4d0
	ld (0e077h),a		;b4d2
L_B4D5:
	ld a,b			;b4d5
	bit 0,a		;b4d6
	ret nz			;b4d8
L_B4D9:
	xor a			;b4d9
	ret			;b4da
L_B4DB:
	ld hl,0e077h		;b4db
	dec (hl)			;b4de
	ld a,(hl)			;b4df
	and 07fh		;b4e0
	jr nz,L_B4D9		;b4e2
	ld (hl),084h		;b4e4
	jr L_B4D5		;b4e6
L_B4E8:
	ex af,af'			;b4e8
	ld a,008h		;b4e9
	sub b			;b4eb
	jr z,L_B4F6		;b4ec
	exx			;b4ee
	ld b,a			;b4ef
	ex af,af'			;b4f0
L_B4F1:
	rlca			;b4f1
	djnz L_B4F1		;b4f2
	ex af,af'			;b4f4
	exx			;b4f5
L_B4F6:
	ld a,005h		;b4f6
	sub c			;b4f8
	cp 005h		;b4f9
	jr z,L_B502		;b4fb
L_B4FD:
	rrc (hl)		;b4fd
	dec a			;b4ff
	jr nz,L_B4FD		;b500
L_B502:
	ex af,af'			;b502
	rla			;b503
	rl (hl)		;b504
	inc c			;b506
	ex af,af'			;b507
	ld a,c			;b508
	cp 005h		;b509
	jr nz,L_B510		;b50b
	ld c,000h		;b50d
	inc hl			;b50f
L_B510:
	djnz L_B502		;b510
	ld a,005h		;b512
	sub c			;b514
	cp 005h		;b515
	ret z			;b517
	ld b,a			;b518
L_B519:
	rl (hl)		;b519
	djnz L_B519		;b51b
	ret			;b51d
L_B51E:
	xor a			;b51e
	ex af,af'			;b51f
	ld a,c			;b520
	add a,003h		;b521
L_B523:
	rlc (hl)		;b523
	dec a			;b525
	jr nz,L_B523		;b526
L_B528:
	ex af,af'			;b528
	rl (hl)		;b529
	rl a		;b52b
	inc c			;b52d
	ex af,af'			;b52e
	ld a,c			;b52f
	cp 005h		;b530
	jr nz,L_B53D		;b532
	ld c,000h		;b534
	inc hl			;b536
	rlc (hl)		;b537
	rlc (hl)		;b539
	rlc (hl)		;b53b
L_B53D:
	djnz L_B528		;b53d
	ld a,c			;b53f
	add a,003h		;b540
	ld b,a			;b542
L_B543:
	rr (hl)		;b543
	djnz L_B543		;b545
	ex af,af'			;b547
	ret			;b548
L_B549:
	ld b,009h		;b549
L_B54B:
	ld a,009h		;b54b
	sub b			;b54d
	call 00141h		;b54e   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	push bc			;b551
	ld b,008h		;b552
L_B554:
	rrca			;b554
	jr nc,L_B563		;b555
	djnz L_B554		;b557
	pop bc			;b559
	djnz L_B54B		;b55a
L_B55C:
	ld hl,0e0a9h		;b55c
	ld (hl),000h		;b55f
L_B561:
	scf			;b561   ; acarreo: si
	ret			;b562
L_B563:
	dec b			;b563
	ld d,b			;b564
	pop bc			;b565
	ld a,b			;b566
	dec a			;b567
	add a,a			;b568   ; * 4
	add a,a			;b569
	add a,a			;b56a
	add a,d			;b56b
	ld e,a			;b56c   ; DE = A
	ld d,000h		;b56d
	ld hl,0b581h		;b56f
	add hl,de			;b572
	ld a,(hl)			;b573
	cp 020h		;b574
	jr z,L_B55C		;b576
	ld hl,0e0a9h		;b578
	cp (hl)			;b57b
	jr z,L_B561		;b57c
	ld (hl),a			;b57e
	or a			;b57f
	ret			;b580

; ----------------------------------------------------------------------
; DATOS sin identificar  0xb581..0xc000  (2687 bytes)
DATA_B581:
	defb 020h,020h,020h,020h,02ch,02dh,020h,020h,02eh,020h,02ch,020h,020h,020h,020h,020h	; b581      ,-  . ,
	defb 020h,020h,020h,020h,020h,020h,020h,020h,05ah,059h,058h,057h,056h,055h,054h,053h	; b591          ZYXWVUTS
	defb 052h,051h,050h,04fh,04eh,04dh,04ch,04bh,04ah,049h,048h,047h,046h,045h,044h,043h	; b5a1  RQPONMLKJIHGFEDC
	defb 042h,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,039h,038h	; b5b1  BA            98
	defb 037h,036h,035h,034h,033h,032h,031h,030h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5c1  76543210........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b601  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b611  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b621  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b631  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b641  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b651  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b661  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b671  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b681  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b691  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b701  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b711  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b721  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b731  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b741  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b751  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b761  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b771  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b781  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b791  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b801  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b811  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b821  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b831  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b841  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b851  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b861  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b871  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b881  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b891  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b901  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b911  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b921  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b931  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b941  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b951  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b961  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b971  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b981  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b991  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9a1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9b1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9c1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9d1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9e1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9f1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bac1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bad1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bae1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baf1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bba1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bca1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bce1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcf1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bda1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bde1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdf1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bec1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bed1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bee1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bef1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff1  ...............
