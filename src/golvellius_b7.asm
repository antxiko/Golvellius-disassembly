; ==========================================================================
; GOLVELLIUS - Compile (1987) - MSX1 - MegaROM de 128 KB (ASCII 16 KB) - banco 7
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l474eh:	equ 0x0474e
l4b6dh:	equ 0x04b6d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4000..0x4010  (16 bytes)
DATA_4000:
	defb 041h,042h,0b8h,040h,049h,041h,038h,036h,032h,020h,020h,020h,020h,020h,020h,020h	; 4000  AB.@IA862

; ======================================================================
; CODIGO 0x4010..0x42ae  (670 bytes)
; ======================================================================


L_4010:
	jp L_4341		;4010
L_4013:
	jp L_442B		;4013
L_4016:
	jp L_42F7		;4016
L_4019:
	jp L_4347		;4019
L_401C:
	jp L_5098		;401c
L_401F:
	jp L_43BE		;401f
L_4022:
	jp L_4E37		;4022
L_4025:
	jp L_4353		;4025
L_4028:
	jp L_42B6		;4028
L_402B:
	jp L_5550		;402b
L_402E:
	jp L_4F5E		;402e
L_4031:
	jp L_501B		;4031
L_4034:
	jp L_503E		;4034
L_4037:
	jp L_4E5A		;4037
L_403A:
	jp L_419D		;403a
L_403D:
	jp L_4C8B		;403d
L_4040:
	jp L_430A		;4040
L_4043:
	jp L_4327		;4043
L_4046:
	jp L_4745		;4046
L_4049:
	jp L_4741		;4049
L_404C:
	jp L_4758		;404c
L_404F:
	jp L_4789		;404f
L_4052:
	jp L_4768		;4052
L_4055:
	jp L_434D		;4055
L_4058:
	jp L_41DB		;4058
L_405B:
	jp L_47E9		;405b
L_405E:
	jp L_4812		;405e
L_4061:
	jp L_46B1		;4061
L_4064:
	jp L_4EF5		;4064
L_4067:
	jp L_4FD0		;4067
L_406A:
	jp L_42C2		;406a
L_406D:
	jp L_4F42		;406d
L_4070:
	jp L_494D		;4070
L_4073:
	jp L_422C		;4073
L_4076:
	jp L_46CC		;4076
L_4079:
	jp L_55F2		;4079
L_407C:
	jp L_539A		;407c
L_407F:
	jp L_46BD		;407f
L_4082:
	jp L_4A09		;4082
L_4085:
	jp L_4A27		;4085
L_4088:
	jp L_4B30		;4088
L_408B:
	jp L_4DA3		;408b
L_408E:
	jp L_5384		;408e
L_4091:
	jp L_4303		;4091
L_4094:
	jp L_575A		;4094
L_4097:
	jp L_5919		;4097
L_409A:
	jp L_5499		;409a
L_409D:
	jp L_5778		;409d
L_40A0:
	jp L_4419		;40a0
L_40A3:
	jp L_54A5		;40a3
L_40A6:
	jp L_5736		;40a6
L_40A9:
	jp L_5066		;40a9
L_40AC:
	jp L_43C9		;40ac
L_40AF:
	jp L_443F		;40af
L_40B2:
	jp L_4706		;40b2
L_40B5:
	jp L_4CB4		;40b5
L_40B8:
	di			;40b8
	ld sp,0f380h		;40b9
	im 1		;40bc
	ld a,0c3h		;40be
	ld (0fd9ah),a		;40c0
	ld hl,05258h		;40c3
	ld (0fd9bh),hl		;40c6
	call 00138h		;40c9   ; BIOS RSLREG - Reads the primary slot register
	and 0cfh		;40cc
	ld c,a			;40ce
	add a,a			;40cf
	add a,a			;40d0
	and 030h		;40d1
	or c			;40d3
	call 0013bh		;40d4   ; BIOS WSLREG - Writes value to the primary slot register
	call L_434D		;40d7
	call L_42F7		;40da
	call L_430A		;40dd
	ld a,022h		;40e0
	call L_4741		;40e2
	ld a,09bh		;40e5
	call L_4741		;40e7
	call 0013eh		;40ea   ; BIOS RDVDP - Reads VDP status register
	call L_42C2		;40ed
	call L_465D		;40f0
L_40F3:
	call L_4490		;40f3
	call L_4341		;40f6
	call L_42F7		;40f9
	ld a,097h		;40fc
	call L_4741		;40fe
	ld a,09ah		;4101
	call L_4741		;4103
	call L_4DA3		;4106
	call L_4F42		;4109
	ld a,(0e022h)		;410c
	ld (0e03dh),a		;410f
	call L_4F5E		;4112
	call L_501B		;4115
	call L_503E		;4118
	call L_4E5A		;411b
	call L_5066		;411e
	ld a,(0e03ch)		;4121
	or a			;4124
	jr nz,L_418A		;4125
	call L_434D		;4127
	call L_4768		;412a
	ld hl,042aeh		;412d
	ld de,03988h		;4130
	ld bc,00008h		;4133
	call L_442B		;4136
	call L_4347		;4139
	call L_42E3		;413c
	ld a,024h		;413f
	call L_4758		;4141
	ld b,080h		;4144
L_4146:
	push bc			;4146
	call L_42B6		;4147
	pop bc			;414a
	djnz L_4146		;414b
	ld a,004h		;414d
	ld (0e05ah),a		;414f
	ld a,008h		;4152
	ld (0e06bh),a		;4154
	ld a,0aah		;4157
	call L_4741		;4159
	ld a,(0e049h)		;415c
	or a			;415f
	jr nz,L_4174		;4160
	ld a,(0e022h)		;4162
	ld (0e03dh),a		;4165
	ld hl,(0e04eh)		;4168
	ld (0e050h),hl		;416b
	call L_4F5E		;416e
	call L_503E		;4171
L_4174:
	call L_434D		;4174
	call L_4768		;4177
	ld a,060h		;417a
	call L_4741		;417c
	call L_430A		;417f
	call L_42E3		;4182
	ld a,001h		;4185
	ld (0e0a1h),a		;4187
L_418A:
	call L_4C8B		;418a
	ld ix,0d000h		;418d
	ld (ix+001h),0a0h		;4191
	ld (ix+002h),060h		;4195
	ld (ix+000h),001h		;4199
L_419D:
	ld sp,0f380h		;419d
	call L_42E3		;41a0
	ld a,(0e020h)		;41a3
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
	call L_4758		;41b7
	ld a,003h		;41ba
	ld (0e015h),a		;41bc
L_41BF:
	call L_42B6		;41bf
	ld a,0b5h		;41c2
	call L_4741		;41c4
	call L_535D		;41c7
	call L_46EB		;41ca
	ld a,080h		;41cd
	call L_4741		;41cf
	ld a,(0e06ch)		;41d2
	or a			;41d5
	jp nz,L_519D		;41d6
	jr L_41BF		;41d9
L_41DB:
	call L_42B6		;41db
	ld a,0b5h		;41de
	call L_4741		;41e0
	ld hl,(0e05bh)		;41e3
	ld a,h			;41e6
	or l			;41e7
	jp z,L_421F		;41e8
	call L_535D		;41eb
	ld a,(0e06ch)		;41ee
	or a			;41f1
	jp nz,L_519D		;41f2
	ld hl,0e042h		;41f5
	dec (hl)			;41f8
	jr z,L_4202		;41f9
	ld a,(hl)			;41fb
	cp 008h		;41fc
	jr z,L_420B		;41fe
	jr L_41DB		;4200
L_4202:
	ld (hl),010h		;4202
	ld a,0a3h		;4204
	call L_4741		;4206
	jr L_4213		;4209
L_420B:
	ld a,0a1h		;420b
	call L_4741		;420d
	call L_4A66		;4210
L_4213:
	ld a,0a2h		;4213
	call L_4741		;4215
	ld a,08dh		;4218
	call L_4741		;421a
	jr L_41DB		;421d
L_421F:
	ld a,029h		;421f
	call L_4741		;4221
	ld a,08fh		;4224
	call L_4741		;4226
	jp L_4812		;4229
L_422C:
	call L_42B6		;422c
	ld a,0b5h		;422f
	call L_4741		;4231
	ld hl,(0e05bh)		;4234
	ld a,h			;4237
	or l			;4238
	jp z,L_4288		;4239
	call L_535D		;423c
	ld a,(0e06ch)		;423f
	or a			;4242
	jp nz,L_519D		;4243
	ld a,(0e052h)		;4246
	or a			;4249
	jr z,L_422C		;424a
	ld hl,0e042h		;424c
	ld a,(0d00dh)		;424f
	rrca			;4252
	rrca			;4253
	rrca			;4254
	rrca			;4255
	and 00fh		;4256
	ld b,a			;4258
	ld a,(0d00ch)		;4259
	add a,a			;425c
	add a,a			;425d
	add a,a			;425e
	add a,a			;425f
	or b			;4260
	ld b,(hl)			;4261
	add a,b			;4262
	ld (hl),a			;4263
	xor b			;4264
	rla			;4265
	jr nc,L_422C		;4266
	rl b		;4268
	jr nc,L_4276		;426a
	ld a,0a9h		;426c
	call L_4741		;426e
	call L_4A7F		;4271
	jr L_4281		;4274
L_4276:
	ld a,0a8h		;4276
	call L_4741		;4278
	call L_4A7F		;427b
	call L_4A8F		;427e
L_4281:
	ld a,0a7h		;4281
	call L_4741		;4283
	jr L_422C		;4286
L_4288:
	ld a,029h		;4288
	call L_4741		;428a
	ld a,090h		;428d
	call L_4741		;428f
	jp L_4812		;4292
L_4295:
	call L_42B6		;4295
	ld a,0b5h		;4298
	call L_4741		;429a
	call L_535D		;429d
	ld a,(0e06ch)		;42a0
	or a			;42a3
	jr z,L_4295		;42a4
	ld a,001h		;42a6
	ld (0e0a2h),a		;42a8
	jp L_519D		;42ab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x42ae..0x42b6  (8 bytes)
DATA_42AE:
	defb 057h,045h,04ch,043h,04fh,04dh,045h,05dh	; 42ae  WELCOME]

; ======================================================================
; CODIGO 0x42b6..0x4339  (131 bytes)
; ======================================================================


L_42B6:
	ld a,(0e002h)		;42b6
	cp 001h		;42b9
	jr c,L_42B6		;42bb
	xor a			;42bd
	ld (0e002h),a		;42be
	ret			;42c1
L_42C2:
	call L_4341		;42c2
	ld a,020h		;42c5
	call L_4741		;42c7
	call 0013eh		;42ca   ; BIOS RDVDP - Reads VDP status register
	ld hl,04339h		;42cd
	ld c,000h		;42d0
	ld b,008h		;42d2
L_42D4:
	push bc			;42d4
	ld b,(hl)			;42d5
	call 00047h		;42d6   ; BIOS WRTVDP - Writes data in the VDP-register
	pop bc			;42d9
	inc c			;42da
	inc hl			;42db
	djnz L_42D4		;42dc
	ld a,060h		;42de
	jp L_4741		;42e0
L_42E3:
	call L_4341		;42e3
	ld a,041h		;42e6
	call L_472A		;42e8
	ld de,01860h		;42eb
	ld bc,00380h		;42ee
	call L_442B		;42f1
	jp L_4347		;42f4
L_42F7:
	ld hl,03800h		;42f7
	ld bc,00300h		;42fa
	ld a,020h		;42fd
	call 00056h		;42ff   ; BIOS FILVRM - Fills VRAM with value
	ret			;4302
L_4303:
	ld hl,0d060h		;4303
	ld b,01ah		;4306
	jr L_430F		;4308
L_430A:
	ld hl,0d000h		;430a
	ld b,020h		;430d
L_430F:
	ld (hl),000h		;430f
	inc hl			;4311
	ld a,02eh		;4312
	ld (hl),0f0h		;4314
L_4316:
	inc hl			;4316
	ld (hl),000h		;4317
	dec a			;4319
	jr nz,L_4316		;431a
	inc hl			;431c
	djnz L_430F		;431d
	xor a			;431f
	ld (0e01bh),a		;4320
	ld (0e047h),a		;4323
	ret			;4326
L_4327:
	xor a			;4327
	ld (0e00bh),a		;4328
	call L_4341		;432b
	ld a,0d0h		;432e
	ld hl,03b00h		;4330
	call 0004dh		;4333   ; BIOS WRTVRM - Writes data in VRAM
	jp L_4347		;4336

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4339..0x4341  (8 bytes)
DATA_4339:
	defb 002h,082h,00eh,0ffh,003h,076h,003h,001h	; 4339  .....v..

; ======================================================================
; CODIGO 0x4341..0x4401  (192 bytes)
; ======================================================================


L_4341:
	ld bc,0c201h		;4341
	jp 00047h		;4344   ; BIOS WRTVDP - Writes data in the VDP-register
L_4347:
	ld bc,0e201h		;4347
	jp 00047h		;434a   ; BIOS WRTVDP - Writes data in the VDP-register
L_434D:
	ld bc,08001h		;434d
	jp 00047h		;4350   ; BIOS WRTVDP - Writes data in the VDP-register
L_4353:
	call L_4341		;4353
	ld a,00fh		;4356
	ld e,08fh		;4358
	call 00093h		;435a   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;435d
	call 00096h		;435f   ; BIOS RDPSG - Reads value from PSG-register
	ld hl,0e000h		;4362
	ld (hl),a			;4365
	ld a,00fh		;4366
	ld e,0cfh		;4368
	call 00093h		;436a   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;436d
	call 00096h		;436f   ; BIOS RDPSG - Reads value from PSG-register
	and (hl)			;4372
	ld (hl),a			;4373
	bit 5,a		;4374
	jr nz,L_437A		;4376
	res 4,(hl)		;4378
L_437A:
	ld a,008h		;437a
	call 00141h		;437c   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;437f
	jr nz,L_4385		;4381
	res 4,(hl)		;4383
L_4385:
	bit 5,a		;4385
	jr nz,L_438B		;4387
	res 0,(hl)		;4389
L_438B:
	bit 6,a		;438b
	jr nz,L_4391		;438d
	res 1,(hl)		;438f
L_4391:
	bit 4,a		;4391
	jr nz,L_4397		;4393
	res 2,(hl)		;4395
L_4397:
	bit 7,a		;4397
	jr nz,L_439D		;4399
	res 3,(hl)		;439b
L_439D:
	ld c,(hl)			;439d
	ld a,004h		;439e
	bit 0,c		;43a0
	jr nz,L_43A6		;43a2
	add a,001h		;43a4
L_43A6:
	bit 1,c		;43a6
	jr nz,L_43AC		;43a8
	sub 001h		;43aa
L_43AC:
	bit 2,c		;43ac
	jr nz,L_43B2		;43ae
	sub 003h		;43b0
L_43B2:
	bit 3,c		;43b2
	jr nz,L_43B8		;43b4
	add a,003h		;43b6
L_43B8:
	ld (0e001h),a		;43b8
	jp L_4347		;43bb
L_43BE:
	add a,a			;43be
	ld e,a			;43bf
	ld d,000h		;43c0
	add hl,de			;43c2
	ld e,(hl)			;43c3
	inc hl			;43c4
	ld d,(hl)			;43c5
	ex de,hl			;43c6
	or a			;43c7
	jp (hl)			;43c8
L_43C9:
	cp 0ffh		;43c9
	jr z,L_43EB		;43cb
	ld c,0ffh		;43cd
	ld b,00ah		;43cf
L_43D1:
	sub b			;43d1
	inc c			;43d2
	jr nc,L_43D1		;43d3
	add a,b			;43d5
	ld b,a			;43d6
	ld a,c			;43d7
	or a			;43d8
	call z,L_43E8		;43d9
	add a,030h		;43dc
	call 0004dh		;43de   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;43e1
	ld a,030h		;43e2
	add a,b			;43e4
	jp 0004dh		;43e5   ; BIOS WRTVRM - Writes data in VRAM
L_43E8:
	ld a,0f0h		;43e8
	ret			;43ea
L_43EB:
	call 00053h		;43eb   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;43ee
	ld c,a			;43f1
	ld a,03ah		;43f2
	out (c),a		;43f4
	inc a			;43f6
	ex (sp),hl			;43f7
	ex (sp),hl			;43f8
	out (c),a		;43f9
	inc a			;43fb
	ex (sp),hl			;43fc
	ex (sp),hl			;43fd
	out (c),a		;43fe
	ret			;4400

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4401..0x4419  (24 bytes)
DATA_4401:
	defb 0cdh,053h,000h,03ah,007h,000h,04fh,03eh,020h,000h,0edh,079h,010h,0f9h,0c9h,0c9h	; 4401  .S.:..O> ..y....
	defb 0cdh,019h,044h,0e6h,07fh,0c6h,024h,0c9h	; 4411  ..D...$.

; ======================================================================
; CODIGO 0x4419..0x4452  (57 bytes)
; ======================================================================


L_4419:
	ld a,r		;4419
	ld hl,(0e006h)		;441b
	add a,h			;441e
	ld h,a			;441f
	add a,l			;4420
	ld l,h			;4421
	ld h,a			;4422
	rlc h		;4423
	rrc l		;4425
	ld (0e006h),hl		;4427
	ret			;442a
L_442B:
	ex de,hl			;442b
	call 00053h		;442c   ; BIOS SETWRT - Enables VDP to write
	ex de,hl			;442f
	ld e,c			;4430
	ld d,b			;4431
	ld a,(00007h)		;4432
	ld c,a			;4435
L_4436:
	outi		;4436
	dec de			;4438
	ld a,d			;4439
	or e			;443a
	jp nz,L_4436		;443b
	ret			;443e
L_443F:
	call 00050h		;443f   ; BIOS SETRD - Enables VDP to read
	ex de,hl			;4442
	ld e,c			;4443
	ld d,b			;4444
	ld a,(00006h)		;4445
	ld c,a			;4448
L_4449:
	ini		;4449
	dec de			;444b
	ld a,d			;444c
	or e			;444d
	jp nz,L_4449		;444e
	ret			;4451

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4452..0x4490  (62 bytes)
DATA_4452:
	defb 0cdh,041h,043h,05eh,023h,056h,023h,07ah,0a3h,0feh,0ffh,0cah,047h,043h,0ebh,0cdh	; 4452  .AC^#V#z....GC..
	defb 053h,000h,03ah,007h,000h,04fh,01ah,0feh,0ffh,028h,005h,0edh,079h,013h,018h,0f6h	; 4462  S.:..O...(..y...
	defb 0ebh,023h,018h,0dfh,0cdh,041h,043h,05eh,023h,056h,023h,0ebh,0cdh,053h,000h,03ah	; 4472  .#...AC^#V#..S.:
	defb 007h,000h,04fh,01ah,0feh,0ffh,0cah,047h,043h,0edh,079h,013h,018h,0f5h	; 4482  ..O....GC.y...

; ======================================================================
; CODIGO 0x4490..0x457d  (237 bytes)
; ======================================================================


L_4490:
	ld a,022h		;4490
	call L_4741		;4492
	call L_4327		;4495
	call L_430A		;4498
	ld a,004h		;449b
	call L_4758		;449d
	call L_4055		;44a0
	ld hl,03b00h		;44a3
	ld bc,00005h		;44a6
	ld a,0d0h		;44a9
	call 00056h		;44ab   ; BIOS FILVRM - Fills VRAM with value
	ld a,002h		;44ae
	call L_4741		;44b0
L_44B3:
	call L_42B6		;44b3
	ld a,099h		;44b6
	call L_4741		;44b8
	call L_4353		;44bb
	ld a,(0e000h)		;44be
	bit 4,a		;44c1
	jr nz,L_44B3		;44c3
	call L_42B6		;44c5
	call L_4341		;44c8
	ld hl,01100h		;44cb
	ld bc,00008h		;44ce
	xor a			;44d1
	call 00056h		;44d2   ; BIOS FILVRM - Fills VRAM with value
	ld hl,03a00h		;44d5
	ld bc,00100h		;44d8
	ld a,020h		;44db
	call 00056h		;44dd   ; BIOS FILVRM - Fills VRAM with value
	call L_4347		;44e0
	call L_42B6		;44e3
	call L_4341		;44e6
	ld a,066h		;44e9
	call L_472A		;44eb
	ld de,01000h		;44ee
	ld bc,00800h		;44f1
	call L_442B		;44f4
	call L_4347		;44f7
	call L_42B6		;44fa
	call L_4341		;44fd
	ld a,067h		;4500
	call L_472A		;4502
	ld de,03000h		;4505
	ld bc,00800h		;4508
	call L_442B		;450b
	call L_4347		;450e
	call L_42B6		;4511
	ld hl,0457dh		;4514
	call L_4E37		;4517
	ld a,001h		;451a
	ld (0e075h),a		;451c
L_451F:
	call L_42B6		;451f
	call L_4353		;4522
	ld a,(0e001h)		;4525
	cp 003h		;4528
	jr nz,L_4533		;452a
	ld a,001h		;452c
	ld (0e078h),a		;452e
	jr L_4548		;4531
L_4533:
	ld a,(0e001h)		;4533
	cp 005h		;4536
	jr nz,L_4540		;4538
	xor a			;453a
	ld (0e078h),a		;453b
	jr L_4548		;453e
L_4540:
	ld a,(0e000h)		;4540
	bit 4,a		;4543
	jp z,L_4558		;4545
L_4548:
	xor a			;4548
	ld (0e075h),a		;4549
L_454C:
	call L_4341		;454c
	ld a,(0e078h)		;454f
	call L_4634		;4552
	jp L_451F		;4555
L_4558:
	ld a,(0e075h)		;4558
	or a			;455b
	jr nz,L_454C		;455c
	inc a			;455e
	ld (0e075h),a		;455f
	xor a			;4562
	ld (0e03ch),a		;4563
	ld a,(0e078h)		;4566
	or a			;4569
	jp nz,L_45A0		;456a
	call L_4341		;456d
	call L_42F7		;4570
	call L_4347		;4573
	xor a			;4576
	ld (0e0a1h),a		;4577
	jp L_42C2		;457a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x457d..0x45a0  (35 bytes)
DATA_457D:
	defb 02ch,03ah,04eh,045h,057h,020h,047h,041h,04dh,045h,0ffh,06ch,03ah,043h,04fh,04eh	; 457d  ,:NEW GAME.l:CON
	defb 054h,049h,04eh,055h,045h,0ffh,0cch,03ah,021h,022h,023h,024h,025h,026h,027h,028h	; 458d  TINUE..:!"#$%&'(
	defb 0ffh,0ffh,0ffh	; 459d

; ======================================================================
; CODIGO 0x45a0..0x4609  (105 bytes)
; ======================================================================


L_45A0:
	ld hl,04609h		;45a0
	call L_4E37		;45a3
L_45A6:
	call L_42B6		;45a6
	call L_4353		;45a9
	ld a,(0e001h)		;45ac
	cp 003h		;45af
	jr nz,L_45BA		;45b1
	ld a,001h		;45b3
	ld (0e079h),a		;45b5
	jr L_45FD		;45b8
L_45BA:
	cp 005h		;45ba
	jr nz,L_45C4		;45bc
	xor a			;45be
	ld (0e079h),a		;45bf
	jr L_45FD		;45c2
L_45C4:
	ld a,(0e000h)		;45c4
	bit 4,a		;45c7
	jr z,L_45D1		;45c9
	xor a			;45cb
	ld (0e075h),a		;45cc
	jr L_45FD		;45cf
L_45D1:
	ld a,(0e075h)		;45d1
	or a			;45d4
	jr nz,L_45FD		;45d5
	call L_4341		;45d7
	call L_42F7		;45da
	call L_4347		;45dd
	xor a			;45e0
	ld (0e06ch),a		;45e1
	ld a,(0e079h)		;45e4
	or a			;45e7
	jr z,L_45F4		;45e8
	ld a,001h		;45ea
	ld (0e0a1h),a		;45ec
	ld a,027h		;45ef
	jp L_4741		;45f1
L_45F4:
	ld a,(0e0a1h)		;45f4
	ld (0e03ch),a		;45f7
	jp L_42C2		;45fa
L_45FD:
	call L_4341		;45fd
	ld a,(0e079h)		;4600
	call L_4634		;4603
	jp L_45A6		;4606

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4609..0x4634  (43 bytes)
DATA_4609:
	defb 02ch,03ah,04ch,041h,053h,054h,020h,047h,041h,04dh,045h,020h,043h,04fh,04eh,054h	; 4609  ,:LAST GAME CONT
	defb 049h,04eh,055h,045h,0ffh,06ch,03ah,050h,041h,053h,053h,057h,04fh,052h,044h,020h	; 4619  INUE.l:PASSWORD
	defb 043h,04fh,04eh,054h,049h,04eh,055h,045h,0ffh,0ffh,0ffh	; 4629  CONTINUE...

; ======================================================================
; CODIGO 0x4634..0x4699  (101 bytes)
; ======================================================================


L_4634:
	or a			;4634
	jr nz,L_464A		;4635
	ld hl,03a2ah		;4637
	ld a,01ah		;463a
	call 0004dh		;463c   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,03a6ah		;463f
	ld a,020h		;4642
	call 0004dh		;4644   ; BIOS WRTVRM - Writes data in VRAM
	jp L_4347		;4647
L_464A:
	ld hl,03a2ah		;464a
	ld a,020h		;464d
	call 0004dh		;464f   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,03a6ah		;4652
	ld a,01ah		;4655
	call 0004dh		;4657   ; BIOS WRTVRM - Writes data in VRAM
	jp L_4347		;465a
L_465D:
	call L_4341		;465d
	call L_4768		;4660
	ld de,0396ch		;4663
	ld hl,04699h		;4666
	ld bc,00008h		;4669
	call L_442B		;466c
	ld de,039a8h		;466f
	ld hl,046a1h		;4672
	ld bc,00010h		;4675
	call L_442B		;4678
	call L_4347		;467b
	ld a,01dh		;467e
	call L_4758		;4680
	ld b,080h		;4683
L_4685:
	push bc			;4685
	call L_42B6		;4686
	call L_4353		;4689
	ld a,(0e000h)		;468c
	bit 4,a		;468f
	jr z,L_4697		;4691
	pop bc			;4693
	djnz L_4685		;4694
	ret			;4696
L_4697:
	pop bc			;4697
	ret			;4698

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4699..0x46b1  (24 bytes)
DATA_4699:
	defb 021h,022h,023h,024h,025h,026h,027h,028h,043h,04fh,04dh,050h,049h,04ch,045h,020h	; 4699  !"#$%&'(COMPILE
	defb 050h,052h,045h,053h,045h,04eh,054h,053h	; 46a9  PRESENTS

; ======================================================================
; CODIGO 0x46b1..0x4a78  (967 bytes)
; ======================================================================


L_46B1:
	inc b			;46b1
	ld hl,037e0h		;46b2
	ld de,00020h		;46b5
L_46B8:
	add hl,de			;46b8
	djnz L_46B8		;46b9
	add hl,bc			;46bb
	ret			;46bc
L_46BD:
	ld a,b			;46bd
	add a,a			;46be
	add a,a			;46bf
	ld b,a			;46c0
	add a,a			;46c1
	add a,b			;46c2
	add a,c			;46c3
	ld l,a			;46c4
	ld h,000h		;46c5
	ld bc,0ee00h		;46c7
	add hl,bc			;46ca
	ret			;46cb
L_46CC:
	ld a,c			;46cc
	add a,a			;46cd
	ld c,a			;46ce
	inc b			;46cf
	ld de,00040h		;46d0
	ld hl,037c0h		;46d3
L_46D6:
	add hl,de			;46d6
	djnz L_46D6		;46d7
	add hl,bc			;46d9
	ret			;46da
L_46DB:
	ld b,017h		;46db
	ld de,00030h		;46dd
	ld hl,0d060h		;46e0
L_46E3:
	ld a,(hl)			;46e3
	or a			;46e4
	ret z			;46e5
	add hl,de			;46e6
	djnz L_46E3		;46e7
	scf			;46e9
	ret			;46ea
L_46EB:
	ld hl,0e040h		;46eb
	dec (hl)			;46ee
	ret nz			;46ef
	ld (hl),020h		;46f0
	ld a,(0e046h)		;46f2
	xor 001h		;46f5
	ld (0e046h),a		;46f7
	ld e,a			;46fa
	ld d,000h		;46fb
	ld hl,0e044h		;46fd
	add hl,de			;4700
	or a			;4701
	ld a,(hl)			;4702
	jp L_4AB8		;4703
L_4706:
	ld a,050h		;4706
	call L_472A		;4708
	ex de,hl			;470b
	ld hl,0e200h		;470c
	ld b,090h		;470f
L_4711:
	push bc			;4711
	ld a,(de)			;4712
	inc de			;4713
	ld (hl),e			;4714
	inc hl			;4715
	ld (hl),d			;4716
	inc hl			;4717
	ex de,hl			;4718
	ld b,000h		;4719
	ld c,a			;471b
	add hl,bc			;471c
	ex de,hl			;471d
	pop bc			;471e
	djnz L_4711		;471f
	ld a,004h		;4721
	ld (0e041h),a		;4723
	ld (07000h),a		;4726
	ret			;4729
L_472A:
	rlca			;472a
	ld l,a			;472b
	rlca			;472c
	rlca			;472d
	and 007h		;472e
	ld (0e041h),a		;4730
	ld (07000h),a		;4733
	ld a,l			;4736
	and 03eh		;4737
	ld l,a			;4739
	ld h,080h		;473a
	ld a,(hl)			;473c
	inc hl			;473d
	ld h,(hl)			;473e
	ld l,a			;473f
	ret			;4740
L_4741:
	call L_472A		;4741
	jp (hl)			;4744
L_4745:
	ex af,af'			;4745
	ld a,(0e041h)		;4746
	push af			;4749
	ex af,af'			;474a
	call L_4741		;474b
L_474E:
	ex af,af'			;474e
	pop af			;474f
	ld (0e041h),a		;4750
	ld (07000h),a		;4753
	ex af,af'			;4756
	ret			;4757
L_4758:
	ex af,af'			;4758
	ld a,(0e041h)		;4759
	push af			;475c
	ld hl,l474eh		;475d
	push hl			;4760
	ld a,023h		;4761
	call L_472A		;4763
	ex af,af'			;4766
	jp (hl)			;4767
L_4768:
	ld b,018h		;4768
	exx			;476a
	ld a,(00007h)		;476b
	ld c,a			;476e
	ld hl,03800h		;476f
	ld de,00020h		;4772
	exx			;4775
L_4776:
	exx			;4776
	call 00053h		;4777   ; BIOS SETWRT - Enables VDP to write
	ld a,020h		;477a
	ld b,018h		;477c
L_477E:
	ex (sp),hl			;477e
	ex (sp),hl			;477f
	out (c),a		;4780
	djnz L_477E		;4782
	add hl,de			;4784
	exx			;4785
	djnz L_4776		;4786
	ret			;4788
L_4789:
	call L_499F		;4789
	ld a,095h		;478c
	call L_472A		;478e
	ld de,01800h		;4791
	ld bc,00100h		;4794
	call L_442B		;4797
	ld a,096h		;479a
	call L_472A		;479c
	ld de,01900h		;479f
	ld bc,000e0h		;47a2
	call L_442B		;47a5
	ld a,046h		;47a8
	call L_472A		;47aa
	ld de,01c00h		;47ad
	ld bc,00080h		;47b0
	call L_442B		;47b3
	ld a,043h		;47b6
	call L_472A		;47b8
	ld de,01c80h		;47bb
	ld bc,00380h		;47be
	call L_442B		;47c1
	ld a,045h		;47c4
	call L_472A		;47c6
	ld de,01a20h		;47c9
	ld bc,000e0h		;47cc
	call L_442B		;47cf
	ld a,04dh		;47d2
	call L_472A		;47d4
	ld de,01bc0h		;47d7
	ld bc,00040h		;47da
	call L_442B		;47dd
	ld a,005h		;47e0
	ld (0e041h),a		;47e2
	ld (07000h),a		;47e5
	ret			;47e8
L_47E9:
	call L_4341		;47e9
	ld a,(00006h)		;47ec
	ld c,a			;47ef
	ld b,018h		;47f0
	ld de,03800h		;47f2
	ld hl,(0e00eh)		;47f5
L_47F8:
	ex de,hl			;47f8
	call 00050h		;47f9   ; BIOS SETRD - Enables VDP to read
	ex de,hl			;47fc
	push bc			;47fd
	ld b,018h		;47fe
L_4800:
	ex (sp),hl			;4800
	ex (sp),hl			;4801
	ini		;4802
	jr nz,L_4800		;4804
	ex de,hl			;4806
	ld bc,00020h		;4807
	add hl,bc			;480a
	ex de,hl			;480b
	pop bc			;480c
	djnz L_47F8		;480d
	jp L_4347		;480f
L_4812:
	ld a,(0e05ah)		;4812
	cp 009h		;4815
	jr c,L_4827		;4817
	ld hl,(0e04eh)		;4819
	ld (0e050h),hl		;481c
	call L_503E		;481f
	ld a,09ch		;4822
	jp L_4741		;4824
L_4827:
	ld a,022h		;4827
	call L_4741		;4829
	call L_434D		;482c
	ld a,064h		;482f
	call L_472A		;4831
	ld a,(0e06bh)		;4834
	cp 008h		;4837
	ret nc			;4839
	add a,a			;483a
	add a,a			;483b
	ld e,a			;483c
	ld d,000h		;483d
	add hl,de			;483f
	ld e,(hl)			;4840
	inc hl			;4841
	ld d,(hl)			;4842
	inc hl			;4843
	push de			;4844
	ld a,(hl)			;4845
	inc hl			;4846
	ld h,(hl)			;4847
	ld l,a			;4848
	ld de,02300h		;4849
	push hl			;484c
	ld bc,00468h		;484d
	call L_442B		;4850
	pop hl			;4853
	ld de,02b00h		;4854
	ld bc,00468h		;4857
	call L_442B		;485a
	pop hl			;485d
	push hl			;485e
	ld de,00300h		;485f
	ld bc,00468h		;4862
	call L_442B		;4865
	pop hl			;4868
	ld de,00b00h		;4869
	ld bc,00468h		;486c
	call L_442B		;486f
	ld a,041h		;4872
	call L_472A		;4874
	ld de,01860h		;4877
	ld bc,00040h		;487a
	call L_442B		;487d
	ld a,04fh		;4880
	call L_472A		;4882
	ld de,01c00h		;4885
	ld bc,00040h		;4888
	call L_442B		;488b
	ld a,04eh		;488e
	call L_472A		;4890
	ld de,01c40h		;4893
	ld bc,00120h		;4896
	call L_442B		;4899
	ld a,04dh		;489c
	call L_472A		;489e
	ld de,01d60h		;48a1
	ld bc,00020h		;48a4
	call L_442B		;48a7
	ld a,065h		;48aa
	call L_4741		;48ac
	ld hl,03802h		;48af
	ld a,(00007h)		;48b2
	ld c,a			;48b5
	exx			;48b6
	ld b,018h		;48b7
L_48B9:
	exx			;48b9
	call 00053h		;48ba   ; BIOS SETWRT - Enables VDP to write
	ld b,014h		;48bd
	ld a,l			;48bf
	rrca			;48c0
	rrca			;48c1
	rrca			;48c2
	and 00ch		;48c3
	add a,020h		;48c5
	ld d,a			;48c7
L_48C8:
	ld a,l			;48c8
	and 003h		;48c9
	xor 002h		;48cb
	add a,d			;48cd
	out (c),a		;48ce
	inc l			;48d0
	djnz L_48C8		;48d1
	ld de,0000ch		;48d3
	add hl,de			;48d6
	exx			;48d7
	djnz L_48B9		;48d8
	exx			;48da
	ld b,00ch		;48db
	ld hl,03816h		;48dd
L_48E0:
	call 00053h		;48e0   ; BIOS SETWRT - Enables VDP to write
	ex (sp),hl			;48e3
	ex (sp),hl			;48e4
	ld a,03ah		;48e5
	out (c),a		;48e7
	ex (sp),hl			;48e9
	ex (sp),hl			;48ea
	inc a			;48eb
	out (c),a		;48ec
	ld de,0ffeah		;48ee
	add hl,de			;48f1
	call 00053h		;48f2   ; BIOS SETWRT - Enables VDP to write
	ld a,03bh		;48f5
	ex (sp),hl			;48f7
	ex (sp),hl			;48f8
	out (c),a		;48f9
	inc a			;48fb
	ex (sp),hl			;48fc
	ex (sp),hl			;48fd
	out (c),a		;48fe
	ld de,00036h		;4900
	add hl,de			;4903
	call 00053h		;4904   ; BIOS SETWRT - Enables VDP to write
	ex (sp),hl			;4907
	ex (sp),hl			;4908
	ld a,03dh		;4909
	out (c),a		;490b
	ex (sp),hl			;490d
	ex (sp),hl			;490e
	inc a			;490f
	out (c),a		;4910
	ld de,0ffeah		;4912
	add hl,de			;4915
	call 00053h		;4916   ; BIOS SETWRT - Enables VDP to write
	ld a,03eh		;4919
	ex (sp),hl			;491b
	ex (sp),hl			;491c
	out (c),a		;491d
	inc a			;491f
	ex (sp),hl			;4920
	ex (sp),hl			;4921
	out (c),a		;4922
	ld de,00036h		;4924
	add hl,de			;4927
	djnz L_48E0		;4928
	ld a,0d0h		;492a
	ld hl,03b00h		;492c
	call 0004dh		;492f   ; BIOS WRTVRM - Writes data in VRAM
	call L_430A		;4932
	ld a,01eh		;4935
	ld (0d000h),a		;4937
	ld a,(0e06bh)		;493a
	add a,020h		;493d
	ld (0d060h),a		;493f
	ld a,001h		;4942
	ld (0e0a0h),a		;4944
	call L_4347		;4947
	jp L_4295		;494a
L_494D:
	call L_499F		;494d
	ld a,093h		;4950
	call L_472A		;4952
	ld de,01800h		;4955
	ld bc,00120h		;4958
	call L_442B		;495b
	ld a,094h		;495e
	call L_472A		;4960
	ld de,01920h		;4963
	ld bc,001e0h		;4966
	call L_442B		;4969
	ld a,047h		;496c
	call L_472A		;496e
	ld de,01c00h		;4971
	ld bc,00080h		;4974
	call L_442B		;4977
	ld a,048h		;497a
	call L_472A		;497c
	ld de,01c80h		;497f
	ld bc,00380h		;4982
	call L_442B		;4985
	ld a,04dh		;4988
	call L_472A		;498a
	ld de,01bc0h		;498d
	ld bc,00040h		;4990
	call L_442B		;4993
	ld a,005h		;4996
	ld (0e041h),a		;4998
	ld (07000h),a		;499b
	ret			;499e
L_499F:
	ld a,(0e05ah)		;499f
	cp 009h		;49a2
	jr c,L_49B2		;49a4
	ld a,0b4h		;49a6
	call L_472A		;49a8
	ld a,(0e05ah)		;49ab
	sub 009h		;49ae
	jr L_49BA		;49b0
L_49B2:
	ld a,0c1h		;49b2
	call L_472A		;49b4
	ld a,(0e05ah)		;49b7
L_49BA:
	add a,a			;49ba
	add a,a			;49bb
	ld e,a			;49bc
	ld d,000h		;49bd
	add hl,de			;49bf
	ld e,(hl)			;49c0
	inc hl			;49c1
	ld d,(hl)			;49c2
	inc hl			;49c3
	push hl			;49c4
	ex de,hl			;49c5
	push hl			;49c6
	ld de,00400h		;49c7
	ld bc,00068h		;49ca
	call L_442B		;49cd
	pop hl			;49d0
	push hl			;49d1
	ld de,00c00h		;49d2
	ld bc,00068h		;49d5
	call L_442B		;49d8
	pop hl			;49db
	ld de,01400h		;49dc
	ld bc,00068h		;49df
	call L_442B		;49e2
	pop hl			;49e5
	ld e,(hl)			;49e6
	inc hl			;49e7
	ld d,(hl)			;49e8
	ex de,hl			;49e9
	push hl			;49ea
	ld de,02400h		;49eb
	ld bc,00068h		;49ee
	call L_442B		;49f1
	pop hl			;49f4
	push hl			;49f5
	ld de,02c00h		;49f6
	ld bc,00068h		;49f9
	call L_442B		;49fc
	pop hl			;49ff
	ld de,03400h		;4a00
	ld bc,00068h		;4a03
	jp L_442B		;4a06
L_4A09:
	ld a,092h		;4a09
	call L_472A		;4a0b
	add hl,de			;4a0e
	ld a,(hl)			;4a0f
	inc hl			;4a10
	ld h,(hl)			;4a11
	ld l,a			;4a12
	call L_4341		;4a13
	ld de,01800h		;4a16
	ld bc,00060h		;4a19
	call L_442B		;4a1c
	call L_4347		;4a1f
	ld a,083h		;4a22
	jp L_4741		;4a24
L_4A27:
	ld a,091h		;4a27
	call L_472A		;4a29
	add hl,de			;4a2c
	ld a,(hl)			;4a2d
	inc hl			;4a2e
	ld h,(hl)			;4a2f
	ld l,a			;4a30
	call L_4341		;4a31
	ld de,01800h		;4a34
	ld bc,00060h		;4a37
	call L_442B		;4a3a
	call L_4347		;4a3d
	ld a,084h		;4a40
	jp L_4741		;4a42
L_4A45:
	ex af,af'			;4a45
	ld a,(0e047h)		;4a46
	cp 006h		;4a49
	ret nc			;4a4b
	ld a,(0e01bh)		;4a4c
	cp 01bh		;4a4f
	ret nc			;4a51
	inc a			;4a52
	inc a			;4a53
	ld (0e01bh),a		;4a54
	ld hl,0e047h		;4a57
	inc (hl)			;4a5a
	call L_46DB		;4a5b
	ex af,af'			;4a5e
	push hl			;4a5f
	pop iy		;4a60
	ld (iy+000h),a		;4a62
	ret			;4a65
L_4A66:
	ld a,(0e053h)		;4a66
	and 00fh		;4a69
	ret z			;4a6b
	dec a			;4a6c
	ld e,a			;4a6d
	ld d,000h		;4a6e
	ld hl,04a78h		;4a70
	add hl,de			;4a73
	ld a,(hl)			;4a74
	jp L_4A45		;4a75

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4a78..0x4a7f  (7 bytes)
DATA_4A78:
	defb 02bh,02ah,02ch,02dh,02eh,02fh,031h	; 4a78

; ======================================================================
; CODIGO 0x4a7f..0x4aa9  (42 bytes)
; ======================================================================


L_4A7F:
	ld hl,0d062h		;4a7f
	ld de,00030h		;4a82
	ld b,01bh		;4a85
L_4A87:
	ld a,(hl)			;4a87
	sub 008h		;4a88
	ld (hl),a			;4a8a
	add hl,de			;4a8b
	djnz L_4A87		;4a8c
	ret			;4a8e
L_4A8F:
	ld a,(0e06ah)		;4a8f
	ld b,a			;4a92
	ld a,(0e053h)		;4a93
	ld (0e06ah),a		;4a96
	ld a,b			;4a99
	and 00fh		;4a9a
	ret z			;4a9c
	dec a			;4a9d
	ld e,a			;4a9e
	ld d,000h		;4a9f
	ld hl,04aa9h		;4aa1
	add hl,de			;4aa4
	ld a,(hl)			;4aa5
	jp L_4A45		;4aa6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4aa9..0x4ab8  (15 bytes)
DATA_4AA9:
	defb 035h,036h,037h,038h,039h,03ah,03bh,03dh,065h,066h,068h,069h,06ah,06bh,06ch	; 4aa9  56789:.=efhijkl

; ======================================================================
; CODIGO 0x4ab8..0x4b9d  (229 bytes)
; ======================================================================


L_4AB8:
	ex af,af'			;4ab8
	ld a,(0e047h)		;4ab9
	cp 006h		;4abc
	ret nc			;4abe
	ld a,(0e01bh)		;4abf
	cp 01bh		;4ac2
	ret nc			;4ac4
	inc a			;4ac5
	inc a			;4ac6
	ld (0e01bh),a		;4ac7
	ld hl,0e047h		;4aca
	inc (hl)			;4acd
	call L_46DB		;4ace
	ex af,af'			;4ad1
	push hl			;4ad2
	pop iy		;4ad3
	jr z,L_4ADD		;4ad5
	ld (iy+008h),044h		;4ad7
	jr L_4AE1		;4adb
L_4ADD:
	ld (iy+008h),004h		;4add
L_4AE1:
	ld (iy+01ah),a		;4ae1
	ld (iy+000h),003h		;4ae4
	call L_4419		;4ae8
	ld a,h			;4aeb
	and 07fh		;4aec
	add a,008h		;4aee
	ld e,a			;4af0
	ld d,000h		;4af1
	ld hl,0ee00h		;4af3
	add hl,de			;4af6
L_4AF7:
	ld a,(hl)			;4af7
	cp 011h		;4af8
	jr c,L_4B0C		;4afa
	inc hl			;4afc
	ld de,01170h		;4afd
	ld b,h			;4b00
	ld c,l			;4b01
	add hl,de			;4b02
	ld l,c			;4b03
	ld h,b			;4b04
	jr nc,L_4AF7		;4b05
	ld hl,0ee00h		;4b07
	jr L_4AF7		;4b0a
L_4B0C:
	ld de,01200h		;4b0c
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
	ld a,00ch		;4b1b
	sub b			;4b1d
	add a,a			;4b1e
	add a,a			;4b1f
	add a,a			;4b20
	add a,a			;4b21
	add a,010h		;4b22
	ld (iy+001h),a		;4b24
	ld a,c			;4b27
	add a,a			;4b28
	add a,a			;4b29
	add a,a			;4b2a
	add a,a			;4b2b
	ld (iy+002h),a		;4b2c
	ret			;4b2f
L_4B30:
	call L_4CB4		;4b30
	call L_4303		;4b33
	call L_47E9		;4b36
	call L_4419		;4b39
	ld (0e0a5h),hl		;4b3c
	xor a			;4b3f
	ld (0e048h),a		;4b40
	ld (0e049h),a		;4b43
	ld (0e04dh),a		;4b46
	ld (0e09dh),a		;4b49
	ld (0e09eh),a		;4b4c
	ld (0e09fh),a		;4b4f
	ld (0e0a7h),a		;4b52
	ld (0e04ch),a		;4b55
	ld (0e054h),a		;4b58
	ld a,00ch		;4b5b
	ld (0e00bh),a		;4b5d
	call L_42B6		;4b60
	ld a,08eh		;4b63
	call L_4741		;4b65
	ld a,040h		;4b68
	call L_4741		;4b6a
L_4B6D:
	call L_4347		;4b6d
	call L_42B6		;4b70
	ld a,(0e013h)		;4b73
	cp 017h		;4b76
	jr nc,L_4B82		;4b78
	ld a,083h		;4b7a
	call L_4741		;4b7c
	call L_5384		;4b7f
L_4B82:
	call L_4341		;4b82
	ld a,(0e012h)		;4b85
	ex af,af'			;4b88
	ld a,(0e013h)		;4b89
	dec a			;4b8c
	ld (0e013h),a		;4b8d
	jr z,$+25		;4b90
	ex af,af'			;4b92
	ld hl,l4b6dh		;4b93
	push hl			;4b96
	ld hl,04b9dh		;4b97
	jp L_43BE		;4b9a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4b9d..0x4ba7  (10 bytes)
DATA_4B9D:
	defb 0a7h,04bh,0beh,04bh,0e2h,04bh,02bh,04ch,036h,04ch	; 4b9d  .K.K.K+L6L

; ======================================================================
; CODIGO 0x4ba7..0x4dd4  (557 bytes)
; ======================================================================


L_4BA7:
	pop bc			;4ba7
	ret			;4ba8
L_4BA9:
	xor a			;4ba9
	ld (0e012h),a		;4baa
	ld de,(0e010h)		;4bad
	ld hl,(0e00eh)		;4bb1
	ld (0e010h),hl		;4bb4
	ld (0e00eh),de		;4bb7
	jp L_4C8B		;4bbb
L_4BBE:
	ex af,af'			;4bbe
	ld h,a			;4bbf
	ex af,af'			;4bc0
	ld a,h			;4bc1
	call L_4C21		;4bc2
	ld hl,(0e010h)		;4bc5
	add hl,de			;4bc8
	ex de,hl			;4bc9
	ld hl,03800h		;4bca
	ld a,(00007h)		;4bcd
	ld c,a			;4bd0
	ex af,af'			;4bd1
	ld b,a			;4bd2
	ex af,af'			;4bd3
	ld a,018h		;4bd4
	sub b			;4bd6
	call L_4C0A		;4bd7
	ld de,(0e00eh)		;4bda
	ex af,af'			;4bde
	jp L_4C0A		;4bdf
L_4BE2:
	ex af,af'			;4be2
	ld h,a			;4be3
	ld a,018h		;4be4
	sub h			;4be6
	ld h,a			;4be7
	ex af,af'			;4be8
	ld a,h			;4be9
	call L_4C21		;4bea
	ld hl,(0e00eh)		;4bed
	add hl,de			;4bf0
	ex de,hl			;4bf1
	ld hl,03800h		;4bf2
	ld a,(00007h)		;4bf5
	ld c,a			;4bf8
	ex af,af'			;4bf9
	ld b,a			;4bfa
	ex af,af'			;4bfb
	ld a,018h		;4bfc
	sub b			;4bfe
	call L_4C0A		;4bff
	ld de,(0e010h)		;4c02
	ex af,af'			;4c06
	jp L_4C0A		;4c07
L_4C0A:
	ld b,a			;4c0a
L_4C0B:
	push bc			;4c0b
	call 00053h		;4c0c   ; BIOS SETWRT - Enables VDP to write
	ld b,018h		;4c0f
	ex de,hl			;4c11
L_4C12:
	outi		;4c12
	ex (sp),hl			;4c14
	ex (sp),hl			;4c15
	jr nz,L_4C12		;4c16
	ex de,hl			;4c18
	ld bc,00020h		;4c19
	add hl,bc			;4c1c
	pop bc			;4c1d
	djnz L_4C0B		;4c1e
	ret			;4c20
L_4C21:
	add a,a			;4c21
	add a,h			;4c22
	add a,a			;4c23
	ld l,a			;4c24
	ld h,000h		;4c25
	add hl,hl			;4c27
	add hl,hl			;4c28
	ex de,hl			;4c29
	ret			;4c2a
L_4C2B:
	ex af,af'			;4c2b
	ld hl,(0e00eh)		;4c2c
	exx			;4c2f
	ld hl,(0e010h)		;4c30
	jp L_4C42		;4c33
L_4C36:
	ex af,af'			;4c36
	ld h,a			;4c37
	ld a,018h		;4c38
	sub h			;4c3a
	ld hl,(0e010h)		;4c3b
	exx			;4c3e
	ld hl,(0e00eh)		;4c3f
L_4C42:
	ld b,a			;4c42
	exx			;4c43
	ld b,a			;4c44
	exx			;4c45
	ld a,018h		;4c46
	sub b			;4c48
	ld b,a			;4c49
	ld a,(00007h)		;4c4a
	ld c,a			;4c4d
	ld de,03800h		;4c4e
	exx			;4c51
	ld c,a			;4c52
	ld d,018h		;4c53
L_4C55:
	exx			;4c55
	ex de,hl			;4c56
	call 00053h		;4c57   ; BIOS SETWRT - Enables VDP to write
	ex de,hl			;4c5a
	ld a,b			;4c5b
	exx			;4c5c
	push de			;4c5d
	push hl			;4c5e
	ld e,a			;4c5f
	ld d,000h		;4c60
	add hl,de			;4c62
	push bc			;4c63
L_4C64:
	outi		;4c64
	ex (sp),hl			;4c66
	ex (sp),hl			;4c67
	jr nz,L_4C64		;4c68
	pop bc			;4c6a
	pop hl			;4c6b
	ld de,00018h		;4c6c
	add hl,de			;4c6f
	pop de			;4c70
	exx			;4c71
	push bc			;4c72
	push hl			;4c73
L_4C74:
	outi		;4c74
	ex (sp),hl			;4c76
	ex (sp),hl			;4c77
	jr nz,L_4C74		;4c78
	pop hl			;4c7a
	ld bc,00018h		;4c7b
	add hl,bc			;4c7e
	ex de,hl			;4c7f
	ld bc,00020h		;4c80
	add hl,bc			;4c83
	ex de,hl			;4c84
	pop bc			;4c85
	exx			;4c86
	dec d			;4c87
	jr nz,L_4C55		;4c88
	ret			;4c8a
L_4C8B:
	call L_4341		;4c8b
	ld a,(00007h)		;4c8e
	ld c,a			;4c91
	ld b,018h		;4c92
	ld de,03800h		;4c94
	ld hl,(0e00eh)		;4c97
L_4C9A:
	ex de,hl			;4c9a
	call 00053h		;4c9b   ; BIOS SETWRT - Enables VDP to write
	ex de,hl			;4c9e
	push bc			;4c9f
	ld b,018h		;4ca0
L_4CA2:
	ex (sp),hl			;4ca2
	ex (sp),hl			;4ca3
	outi		;4ca4
	jr nz,L_4CA2		;4ca6
	ex de,hl			;4ca8
	ld bc,00020h		;4ca9
	add hl,bc			;4cac
	ex de,hl			;4cad
	pop bc			;4cae
	djnz L_4C9A		;4caf
	jp L_4347		;4cb1
L_4CB4:
	ld a,002h		;4cb4
	ld (07000h),a		;4cb6
	ld (0e041h),a		;4cb9
	ld hl,(0e017h)		;4cbc
	ld a,h			;4cbf
	add a,a			;4cc0
	add a,a			;4cc1
	ld e,a			;4cc2
	add a,a			;4cc3
	add a,e			;4cc4
	add a,l			;4cc5
	ld (0e043h),a		;4cc6
	ld l,a			;4cc9
	ex af,af'			;4cca
	ld h,000h		;4ccb
	add hl,hl			;4ccd
	ld de,0e200h		;4cce
	add hl,de			;4cd1
	ld a,(hl)			;4cd2
	inc hl			;4cd3
	ld h,(hl)			;4cd4
	ld l,a			;4cd5
	xor a			;4cd6
	ld (0e019h),a		;4cd7
	exx			;4cda
	ld hl,0ee00h		;4cdb
	exx			;4cde
	ld b,090h		;4cdf
L_4CE1:
	push bc			;4ce1
	call L_4D74		;4ce2
	exx			;4ce5
	ld (hl),a			;4ce6
	inc hl			;4ce7
	exx			;4ce8
	pop bc			;4ce9
	djnz L_4CE1		;4cea
	ld a,(0e01eh)		;4cec
	ld b,a			;4cef
	ex af,af'			;4cf0
	bit 1,b		;4cf1
	jr nz,L_4D00		;4cf3
	cp 050h		;4cf5
	jr nz,L_4D00		;4cf7
	ld hl,0ee06h		;4cf9
	ld (hl),01eh		;4cfc
	jr L_4D0D		;4cfe
L_4D00:
	bit 2,b		;4d00
	jr nz,L_4D0D		;4d02
	cp 020h		;4d04
	jr nz,L_4D0D		;4d06
	ld hl,0ee41h		;4d08
	ld (hl),016h		;4d0b
L_4D0D:
	ld hl,0ee00h		;4d0d
	exx			;4d10
	ld de,(0e010h)		;4d11
	ld b,00ch		;4d15
L_4D17:
	push bc			;4d17
	ld b,00ch		;4d18
L_4D1A:
	push bc			;4d1a
	exx			;4d1b
	ld a,(hl)			;4d1c
	or a			;4d1d
	jr nz,L_4D23		;4d1e
	ld a,01eh		;4d20
	ld (hl),a			;4d22
L_4D23:
	cp 008h		;4d23
	jr c,L_4D3A		;4d25
	cp 00ah		;4d27
	jr nc,L_4D3A		;4d29
	ex af,af'			;4d2b
	ld a,(0e01eh)		;4d2c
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
	add a,a			;4d3d
	add a,a			;4d3e
	ld l,a			;4d3f
	ld h,000h		;4d40
	ld bc,052ddh		;4d42
	add hl,bc			;4d45
	ld a,(hl)			;4d46
	ld (de),a			;4d47
	inc hl			;4d48
	inc de			;4d49
	ld a,(hl)			;4d4a
	ld (de),a			;4d4b
	ld bc,00017h		;4d4c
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
	ex de,hl			;4d62
	ld bc,00018h		;4d63
	add hl,bc			;4d66
	ex de,hl			;4d67
	pop bc			;4d68
	djnz L_4D17		;4d69
	ld a,004h		;4d6b
	ld (0e041h),a		;4d6d
	ld (07000h),a		;4d70
	ret			;4d73
L_4D74:
	exx			;4d74
	push hl			;4d75
	ld hl,0e019h		;4d76
	ld a,(hl)			;4d79
	or a			;4d7a
	jr z,L_4D84		;4d7b
	dec (hl)			;4d7d
	ld a,(0e01ah)		;4d7e
	pop hl			;4d81
	exx			;4d82
	ret			;4d83
L_4D84:
	pop hl			;4d84
	exx			;4d85
	ld a,(hl)			;4d86
	inc hl			;4d87
	ld b,a			;4d88
	and 01fh		;4d89
	cp b			;4d8b
	ret z			;4d8c
	ld c,a			;4d8d
	ld (0e01ah),a		;4d8e
	ld a,b			;4d91
	rlca			;4d92
	rlca			;4d93
	rlca			;4d94
	and 007h		;4d95
	cp 007h		;4d97
	jr nz,L_4D9E		;4d99
	ld a,(hl)			;4d9b
	inc hl			;4d9c
	dec a			;4d9d
L_4D9E:
	ld (0e019h),a		;4d9e
	ld a,c			;4da1
	ret			;4da2
L_4DA3:
	call L_4341		;4da3
	ld hl,03838h		;4da6
	ld b,016h		;4da9
	ld a,(00007h)		;4dab
	ld c,a			;4dae
L_4DAF:
	call 00053h		;4daf   ; BIOS SETWRT - Enables VDP to write
	ld d,006h		;4db2
	ex (sp),hl			;4db4
	ex (sp),hl			;4db5
	ld a,004h		;4db6
	out (c),a		;4db8
	xor a			;4dba
L_4DBB:
	ex (sp),hl			;4dbb
	ex (sp),hl			;4dbc
	out (c),a		;4dbd
	dec d			;4dbf
	jr nz,L_4DBB		;4dc0
	ex (sp),hl			;4dc2
	ex (sp),hl			;4dc3
	ld a,005h		;4dc4
	out (c),a		;4dc6
	ld de,00020h		;4dc8
	add hl,de			;4dcb
	djnz L_4DAF		;4dcc
	ld hl,04dd4h		;4dce
	jp L_4E37		;4dd1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4dd4..0x4e37  (99 bytes)
DATA_4DD4:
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


L_4E37:
	call L_4341		;4e37
	ld a,(00007h)		;4e3a
	ld c,a			;4e3d
L_4E3E:
	ld e,(hl)			;4e3e
	inc hl			;4e3f
	ld d,(hl)			;4e40
	inc hl			;4e41
	ld a,d			;4e42
	and e			;4e43
	cp 0ffh		;4e44
	jp z,L_4347		;4e46
	ex de,hl			;4e49
	call 00053h		;4e4a   ; BIOS SETWRT - Enables VDP to write
	ex de,hl			;4e4d
L_4E4E:
	ld a,(hl)			;4e4e
	inc hl			;4e4f
	cp 0ffh		;4e50
	jr z,L_4E3E		;4e52
	out (c),a		;4e54
	ex (sp),hl			;4e56
	ex (sp),hl			;4e57
	jr L_4E4E		;4e58
L_4E5A:
	ld a,0ffh		;4e5a
	ld (0e03fh),a		;4e5c
	ld a,(0e020h)		;4e5f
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
	call L_4EEA		;4e73
	ld a,(0e01fh)		;4e76
	or a			;4e79
	jr z,L_4E85		;4e7a
	cp 003h		;4e7c
	jr nz,L_4E81		;4e7e
	dec a			;4e80
L_4E81:
	dec a			;4e81
	call L_4EEA		;4e82
L_4E85:
	ld a,(0e021h)		;4e85
	or a			;4e88
	jr z,L_4E90		;4e89
	add a,004h		;4e8b
	call L_4EEA		;4e8d
L_4E90:
	ld a,(0e01dh)		;4e90
	bit 0,a		;4e93
	jr z,L_4E9C		;4e95
	ld a,007h		;4e97
	call L_4EEA		;4e99
L_4E9C:
	ld a,(0e01dh)		;4e9c
	bit 1,a		;4e9f
	jr z,L_4EA8		;4ea1
	ld a,009h		;4ea3
	call L_4EEA		;4ea5
L_4EA8:
	ld a,(0e01dh)		;4ea8
	bit 2,a		;4eab
	jr z,L_4EB4		;4ead
	ld a,008h		;4eaf
	call L_4EEA		;4eb1
L_4EB4:
	ld a,(0e0a4h)		;4eb4
	or a			;4eb7
	jr z,L_4EC4		;4eb8
	ld b,a			;4eba
L_4EBB:
	push bc			;4ebb
	ld a,00ch		;4ebc
	call L_4EEA		;4ebe
	pop bc			;4ec1
	djnz L_4EBB		;4ec2
L_4EC4:
	ld a,(0e03fh)		;4ec4
	cp 008h		;4ec7
	ret z			;4ec9
	inc a			;4eca
	call L_4F23		;4ecb
	call L_4341		;4ece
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
	jp L_4347		;4ee7
L_4EEA:
	ex af,af'			;4eea
	ld a,(0e03fh)		;4eeb
	inc a			;4eee
	ld (0e03fh),a		;4eef
	call L_4F23		;4ef2
L_4EF5:
	push bc			;4ef5
	call L_4341		;4ef6
	call 00053h		;4ef9   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;4efc
	ld c,a			;4eff
	ex af,af'			;4f00
	add a,a			;4f01
	add a,a			;4f02
	add a,0c0h		;4f03
	ex (sp),hl			;4f05
	ex (sp),hl			;4f06
	out (c),a		;4f07
	inc a			;4f09
	ex (sp),hl			;4f0a
	ex (sp),hl			;4f0b
	out (c),a		;4f0c
	ex af,af'			;4f0e
	ld de,00020h		;4f0f
	add hl,de			;4f12
	call 00053h		;4f13   ; BIOS SETWRT - Enables VDP to write
	ex af,af'			;4f16
	ex (sp),hl			;4f17
	ex (sp),hl			;4f18
	inc a			;4f19
	out (c),a		;4f1a
	ex (sp),hl			;4f1c
	ex (sp),hl			;4f1d
	inc a			;4f1e
	out (c),a		;4f1f
	pop bc			;4f21
	ret			;4f22
L_4F23:
	add a,a			;4f23
	ld e,a			;4f24
	ld d,000h		;4f25
	ld hl,04f30h		;4f27
	add hl,de			;4f2a
	ld a,(hl)			;4f2b
	inc hl			;4f2c
	ld h,(hl)			;4f2d
	ld l,a			;4f2e
	ret			;4f2f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4f30..0x4f42  (18 bytes)
DATA_4F30:
	defb 039h,03ah,03bh,03ah,03dh,03ah,079h,03ah,07bh,03ah,07dh,03ah,0b9h,03ah,0bbh,03ah	; 4f30  9:.:=:y:{:}:.:.:
	defb 0bdh,03ah	; 4f40

; ======================================================================
; CODIGO 0x4f42..0x4fb2  (112 bytes)
; ======================================================================


L_4F42:
	ld hl,(0e061h)		;4f42
	ld a,h			;4f45
	call L_5010		;4f46
	ld h,a			;4f49
	ld a,l			;4f4a
	call L_5010		;4f4b
	add a,h			;4f4e
	cp 00dh		;4f4f
	jr c,L_4F55		;4f51
	ld a,00dh		;4f53
L_4F55:
	inc a			;4f55
	inc a			;4f56
	add a,a			;4f57
	add a,a			;4f58
	add a,a			;4f59
	add a,a			;4f5a
	ld (0e022h),a		;4f5b
L_4F5E:
	call L_4341		;4f5e
	ld a,(0e022h)		;4f61
	ld d,a			;4f64
	ld a,(0e03dh)		;4f65
	ld e,a			;4f68
	ld c,000h		;4f69
L_4F6B:
	ld a,c			;4f6b
	exx			;4f6c
	add a,a			;4f6d
	ld l,a			;4f6e
	ld h,000h		;4f6f
	ld de,04fb2h		;4f71
	add hl,de			;4f74
	ld a,(hl)			;4f75
	inc hl			;4f76
	ld h,(hl)			;4f77
	ld l,a			;4f78
	exx			;4f79
	ld a,e			;4f7a
	exx			;4f7b
	cp 008h		;4f7c
	jr c,L_4F82		;4f7e
	ld a,008h		;4f80
L_4F82:
	cpl			;4f82
	add a,01ah		;4f83
	call 0004dh		;4f85   ; BIOS WRTVRM - Writes data in VRAM
	exx			;4f88
	ld a,e			;4f89
	exx			;4f8a
	cp 010h		;4f8b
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
	exx			;4fa0
	ld a,e			;4fa1
	sub 010h		;4fa2
	jr nc,L_4FA7		;4fa4
	xor a			;4fa6
L_4FA7:
	ld e,a			;4fa7
	ld a,d			;4fa8
	sub 010h		;4fa9
	jp z,L_4347		;4fab
	ld d,a			;4fae
	inc c			;4faf
	jr L_4F6B		;4fb0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4fb2..0x4fd0  (30 bytes)
DATA_4FB2:
	defb 059h,038h,05bh,038h,05dh,038h,079h,038h,07bh,038h,07dh,038h,099h,038h,09bh,038h	; 4fb2  Y8[8]8y8{8}8.8.8
	defb 09dh,038h,0b9h,038h,0bbh,038h,0bdh,038h,0d9h,038h,0dbh,038h,0ddh,038h	; 4fc2  .8.8.8.8.8.8.8

; ======================================================================
; CODIGO 0x4fd0..0x5008  (56 bytes)
; ======================================================================


L_4FD0:
	call L_4341		;4fd0
	call 00053h		;4fd3   ; BIOS SETWRT - Enables VDP to write
	exx			;4fd6
	ld hl,05008h		;4fd7
	exx			;4fda
	ex de,hl			;4fdb
	ld a,(00007h)		;4fdc
	ld c,a			;4fdf
	ld b,004h		;4fe0
L_4FE2:
	exx			;4fe2
	ld e,(hl)			;4fe3
	inc hl			;4fe4
	ld d,(hl)			;4fe5
	inc hl			;4fe6
	push de			;4fe7
	exx			;4fe8
	pop de			;4fe9
	xor a			;4fea
L_4FEB:
	inc a			;4feb
	or a			;4fec
	sbc hl,de		;4fed
	jr nc,L_4FEB		;4fef
	add hl,de			;4ff1
	add a,02fh		;4ff2
	out (c),a		;4ff4
	djnz L_4FE2		;4ff6
	ex (sp),hl			;4ff8
	ex (sp),hl			;4ff9
	ld a,l			;4ffa
	add a,030h		;4ffb
	out (c),a		;4ffd
	ex (sp),hl			;4fff
	ex (sp),hl			;5000
	ld a,030h		;5001
	out (c),a		;5003
	jp L_4347		;5005

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5008..0x5010  (8 bytes)
DATA_5008:
	defb 010h,027h,0e8h,003h,064h,000h,00ah,000h	; 5008  .'..d...

; ======================================================================
; CODIGO 0x5010..0x5048  (56 bytes)
; ======================================================================


L_5010:
	ld bc,00800h		;5010
L_5013:
	rlca			;5013
	jr nc,L_5017		;5014
	inc c			;5016
L_5017:
	djnz L_5013		;5017
	ld a,c			;5019
	ret			;501a
L_501B:
	ld hl,(0e063h)		;501b
	ld a,h			;501e
	call L_5010		;501f
	ld h,a			;5022
	ld a,l			;5023
	call L_5010		;5024
	add a,h			;5027
	add a,a			;5028
	ld l,a			;5029
	ld h,000h		;502a
	ld de,05048h		;502c
	add hl,de			;502f
	ld a,(hl)			;5030
	inc hl			;5031
	ld h,(hl)			;5032
	ld l,a			;5033
	ld (0e04eh),hl		;5034
	ex de,hl			;5037
	ld hl,03939h		;5038
	jp L_4FD0		;503b
L_503E:
	ld de,(0e050h)		;503e
	ld hl,03979h		;5042
	jp L_4FD0		;5045

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5048..0x5066  (30 bytes)
DATA_5048:
	defb 064h,000h,0c8h,000h,02ch,001h,090h,001h,0f4h,001h,058h,002h,020h,003h,0e8h,003h	; 5048  d...,.....X. ...
	defb 0dch,005h,0d0h,007h,0b8h,00bh,0a0h,00fh,088h,013h,04ch,01dh,010h,027h	; 5058  ..........L..'

; ======================================================================
; CODIGO 0x5066..0x5091  (43 bytes)
; ======================================================================


L_5066:
	call L_4341		;5066
	ld hl,05091h		;5069
	ld de,039b8h		;506c
	ld bc,00007h		;506f
	call L_442B		;5072
	ld a,(0e05fh)		;5075
	ld c,a			;5078
	ld b,007h		;5079
	ld hl,039d9h		;507b
L_507E:
	rr c		;507e
	jr nc,L_508B		;5080
	push hl			;5082
	push bc			;5083
	ld a,0f8h		;5084
	call 0004dh		;5086   ; BIOS WRTVRM - Writes data in VRAM
	pop bc			;5089
	pop hl			;508a
L_508B:
	inc hl			;508b
	djnz L_507E		;508c
	jp L_4347		;508e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5091..0x5098  (7 bytes)
DATA_5091:
	defb 043h,052h,059h,053h,054h,041h,04ch	; 5091

; ======================================================================
; CODIGO 0x5098..0x524e  (438 bytes)
; ======================================================================


L_5098:
	call L_434D		;5098
	xor a			;509b
	ld (0e054h),a		;509c
	inc a			;509f
	ld (0e0a3h),a		;50a0
	ld a,061h		;50a3
	call L_472A		;50a5
	ld a,(0e094h)		;50a8
	add a,a			;50ab
	add a,a			;50ac
	ld e,a			;50ad
	ld d,000h		;50ae
	add hl,de			;50b0
	ld e,(hl)			;50b1
	inc hl			;50b2
	ld d,(hl)			;50b3
	inc hl			;50b4
	push hl			;50b5
	ex de,hl			;50b6
	ld de,00300h		;50b7
	ld bc,00100h		;50ba
	push hl			;50bd
	call L_442B		;50be
	pop hl			;50c1
	push hl			;50c2
	ld de,00b00h		;50c3
	ld bc,00100h		;50c6
	call L_442B		;50c9
	pop hl			;50cc
	ld de,01300h		;50cd
	ld bc,00100h		;50d0
	call L_442B		;50d3
	pop hl			;50d6
	ld a,(hl)			;50d7
	inc hl			;50d8
	ld h,(hl)			;50d9
	ld l,a			;50da
	push hl			;50db
	ld de,02300h		;50dc
	ld bc,00100h		;50df
	call L_442B		;50e2
	pop hl			;50e5
	push hl			;50e6
	ld de,02b00h		;50e7
	ld bc,00100h		;50ea
	call L_442B		;50ed
	pop hl			;50f0
	ld de,03300h		;50f1
	ld bc,00100h		;50f4
	call L_442B		;50f7
	call L_430A		;50fa
	xor a			;50fd
	ld (0e00bh),a		;50fe
	ld a,0d0h		;5101
	ld hl,03b00h		;5103
	call 0004dh		;5106   ; BIOS WRTVRM - Writes data in VRAM
	call L_4768		;5109
	ld hl,03800h		;510c
	call 00053h		;510f   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;5112
	ld c,a			;5115
	ld b,00ch		;5116
	ld a,060h		;5118
L_511A:
	ex (sp),hl			;511a
	ex (sp),hl			;511b
	out (c),a		;511c
	ex (sp),hl			;511e
	ex (sp),hl			;511f
	inc a			;5120
	out (c),a		;5121
	dec a			;5123
	djnz L_511A		;5124
	ld hl,03820h		;5126
	call 00053h		;5129   ; BIOS SETWRT - Enables VDP to write
	ld b,00ch		;512c
	ld a,062h		;512e
L_5130:
	ex (sp),hl			;5130
	ex (sp),hl			;5131
	out (c),a		;5132
	inc a			;5134
	ex (sp),hl			;5135
	ex (sp),hl			;5136
	out (c),a		;5137
	dec a			;5139
	djnz L_5130		;513a
	ld b,00bh		;513c
	ld hl,03840h		;513e
L_5141:
	call 00053h		;5141   ; BIOS SETWRT - Enables VDP to write
	ld a,060h		;5144
	ex (sp),hl			;5146
	ex (sp),hl			;5147
	out (c),a		;5148
	inc a			;514a
	ex (sp),hl			;514b
	ex (sp),hl			;514c
	out (c),a		;514d
	ld de,00016h		;514f
	add hl,de			;5152
	call 00053h		;5153   ; BIOS SETWRT - Enables VDP to write
	ld a,060h		;5156
	ex (sp),hl			;5158
	ex (sp),hl			;5159
	out (c),a		;515a
	inc a			;515c
	ex (sp),hl			;515d
	ex (sp),hl			;515e
	out (c),a		;515f
	ld de,0000ah		;5161
	add hl,de			;5164
	call 00053h		;5165   ; BIOS SETWRT - Enables VDP to write
	ld a,062h		;5168
	ex (sp),hl			;516a
	ex (sp),hl			;516b
	out (c),a		;516c
	ex (sp),hl			;516e
	ex (sp),hl			;516f
	inc a			;5170
	out (c),a		;5171
	ld de,00016h		;5173
	add hl,de			;5176
	call 00053h		;5177   ; BIOS SETWRT - Enables VDP to write
	ld a,062h		;517a
	ex (sp),hl			;517c
	ex (sp),hl			;517d
	out (c),a		;517e
	inc a			;5180
	ex (sp),hl			;5181
	ex (sp),hl			;5182
	out (c),a		;5183
	ld de,0000ah		;5185
	add hl,de			;5188
	djnz L_5141		;5189
	ld a,093h		;518b
	call L_472A		;518d
	ld de,01800h		;5190
	ld bc,00440h		;5193
	call L_442B		;5196
	pop af			;5199
	jp L_4741		;519a
L_519D:
	ld a,022h		;519d
	call L_4741		;519f
	xor a			;51a2
	ld (0e03dh),a		;51a3
	call L_4F5E		;51a6
	ld b,020h		;51a9
L_51AB:
	push bc			;51ab
	call L_42B6		;51ac
	pop bc			;51af
	djnz L_51AB		;51b0
	ld a,02dh		;51b2
	call L_4758		;51b4
	ld hl,(0d001h)		;51b7
	push hl			;51ba
	call L_430A		;51bb
	call L_4327		;51be
	pop hl			;51c1
	ld ix,0d000h		;51c2
	ld b,010h		;51c6
	ld de,00030h		;51c8
L_51CB:
	ld (ix+001h),l		;51cb
	ld (ix+002h),h		;51ce
	ld (ix+000h),040h		;51d1
	ld (ix+01bh),b		;51d5
	add ix,de		;51d8
	djnz L_51CB		;51da
	ld bc,00100h		;51dc
L_51DF:
	push bc			;51df
	call L_42B6		;51e0
	call L_535D		;51e3
	pop bc			;51e6
	dec bc			;51e7
	ld a,b			;51e8
	or c			;51e9
	jr nz,L_51DF		;51ea
	call L_4341		;51ec
	ld a,(0e0a2h)		;51ef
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
	ld hl,0524eh		;520c
	ld de,03987h		;520f
	ld bc,0000ah		;5212
	call L_442B		;5215
	ld hl,(0e050h)		;5218
	srl h		;521b
	rr l		;521d
	ld (0e050h),hl		;521f
	call L_503E		;5222
	ld a,026h		;5225
	call L_4741		;5227
	ld a,005h		;522a
	ld (0e075h),a		;522c
	call L_4758		;522f
L_5232:
	call L_42B6		;5232
	call L_4353		;5235
	ld a,(0e000h)		;5238
	bit 4,a		;523b
	jr z,L_5245		;523d
	xor a			;523f
	ld (0e075h),a		;5240
	jr L_5232		;5243
L_5245:
	ld a,(0e075h)		;5245
	or a			;5248
	jr nz,L_5232		;5249
	jp L_40F3		;524b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x524e..0x5258  (10 bytes)
DATA_524E:
	defb 047h,041h,04dh,045h,020h,020h,04fh,056h,045h,052h	; 524e  GAME  OVER

; ======================================================================
; CODIGO 0x5258..0x52dd  (133 bytes)
; ======================================================================


L_5258:
	pop af			;5258
	call 0013eh		;5259   ; BIOS RDVDP - Reads VDP status register
	ex af,af'			;525c
	ld hl,0e002h		;525d
	inc (hl)			;5260
	call L_4341		;5261
	call L_527E		;5264
	ld a,021h		;5267
	call L_4745		;5269
	call L_4347		;526c
	pop ix		;526f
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
	ret			;527d
L_527E:
	ld a,(0e00bh)		;527e
	or a			;5281
	ret z			;5282
	ex af,af'			;5283
	bit 6,a		;5284
	jr z,L_5290		;5286
	ld hl,0e00dh		;5288
	inc (hl)			;528b
	bit 0,(hl)		;528c
	jr z,L_52AB		;528e
L_5290:
	ld hl,03b00h		;5290
	call 00053h		;5293   ; BIOS SETWRT - Enables VDP to write
	ld a,(00007h)		;5296
	ld c,a			;5299
	ld a,(0e00bh)		;529a
	ld b,a			;529d
	ld hl,(0e00bh)		;529e
	ld l,000h		;52a1
L_52A3:
	outi		;52a3
	ex (sp),hl			;52a5
	ex (sp),hl			;52a6
	jr nz,L_52A3		;52a7
	jr L_52D8		;52a9
L_52AB:
	ld hl,03b00h		;52ab
	call 00053h		;52ae   ; BIOS SETWRT - Enables VDP to write
	ld hl,(0e00bh)		;52b1
	ld a,l			;52b4
	exx			;52b5
	ld b,a			;52b6
	srl b		;52b7
	srl b		;52b9
	exx			;52bb
	ld de,0fffch		;52bc
	add hl,de			;52bf
	ld a,(00007h)		;52c0
	ld c,a			;52c3
	exx			;52c4
L_52C5:
	exx			;52c5
	ld b,004h		;52c6
L_52C8:
	ld a,(hl)			;52c8
	out (c),a		;52c9
	inc hl			;52cb
	ex (sp),hl			;52cc
	ex (sp),hl			;52cd
	djnz L_52C8		;52ce
	ld de,0fff8h		;52d0
	add hl,de			;52d3
	exx			;52d4
	djnz L_52C5		;52d5
	exx			;52d7
L_52D8:
	ld a,0d0h		;52d8
	out (c),a		;52da
	ret			;52dc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x52dd..0x535d  (128 bytes)
DATA_52DD:
	defb 020h,020h,020h,020h,080h,080h,080h,080h,080h,080h,080h,088h,080h,080h,089h,080h	; 52dd      ............
	defb 080h,08ah,080h,080h,08bh,080h,080h,080h,082h,082h,082h,082h,081h,081h,081h,081h	; 52ed  ................
	defb 08fh,08fh,08eh,08eh,08ch,08dh,08ch,08dh,0a5h,0a5h,0a5h,0a5h,09dh,09dh,09dh,09dh	; 52fd  ................
	defb 09eh,09dh,09dh,09dh,09dh,09fh,09dh,09dh,09dh,09dh,0a0h,09dh,09dh,09dh,09dh,0a1h	; 530d  ................
	defb 09ch,09ch,09ch,09ch,083h,083h,083h,083h,084h,083h,083h,083h,083h,085h,083h,083h	; 531d  ................
	defb 083h,083h,086h,083h,083h,083h,083h,087h,090h,091h,092h,093h,0a2h,0a2h,0a3h,0a3h	; 532d  ................
	defb 0a4h,0a4h,0a3h,0a3h,0a4h,0a4h,0a4h,0a4h,0a2h,0a2h,0a4h,0a4h,0aah,0abh,0ach,0adh	; 533d  ................
	defb 0aeh,0afh,0b0h,0b1h,0a6h,0a7h,0a8h,0a9h,094h,095h,096h,097h,098h,099h,09ah,09bh	; 534d  ................

; ======================================================================
; CODIGO 0x535d..0x5433  (214 bytes)
; ======================================================================


L_535D:
	ld b,01ch		;535d
	ld ix,0d000h		;535f
L_5363:
	push bc			;5363
	ld a,(ix+000h)		;5364
	or a			;5367
	jp z,L_537C		;5368
	ld l,a			;536b
	ld h,000h		;536c
	add hl,hl			;536e
	ld de,07f03h		;536f
	add hl,de			;5372
	ld a,(hl)			;5373
	inc hl			;5374
	ld h,(hl)			;5375
	ld l,a			;5376
	ld bc,L_537C		;5377
	push bc			;537a
	jp (hl)			;537b
L_537C:
	ld bc,00030h		;537c
	add ix,bc		;537f
	pop bc			;5381
	djnz L_5363		;5382
L_5384:
	call L_4341		;5384
	ld hl,(0e009h)		;5387
	ld de,(0e00bh)		;538a
	ld e,000h		;538e
	ld (0e009h),de		;5390
	ld (0e00bh),hl		;5394
	jp L_4347		;5397
L_539A:
	bit 3,(ix+008h)		;539a
	call nz,L_5445		;539e
	bit 4,(ix+008h)		;53a1
	call nz,L_546E		;53a5
	ld c,(ix+008h)		;53a8
	bit 7,c		;53ab
	jp nz,L_5736		;53ad
	bit 0,c		;53b0
	call nz,L_53C0		;53b2
	bit 1,c		;53b5
	call nz,L_53E3		;53b7
	bit 2,c		;53ba
	ret z			;53bc
	jp L_5403		;53bd
L_53C0:
	ld h,(ix+001h)		;53c0
	ld l,(ix+005h)		;53c3
	ld e,(ix+00bh)		;53c6
	ld d,(ix+00ah)		;53c9
	add hl,de			;53cc
	ld (ix+001h),h		;53cd
	ld (ix+005h),l		;53d0
	ld a,h			;53d3
	or a			;53d4
	jr z,L_53DA		;53d5
	cp 0d0h		;53d7
	ret c			;53d9
L_53DA:
	bit 3,(ix+007h)		;53da
	ret nz			;53de
	xor a			;53df
	jp L_5736		;53e0
L_53E3:
	ld h,(ix+002h)		;53e3
	ld l,(ix+006h)		;53e6
	ld e,(ix+00dh)		;53e9
	ld d,(ix+00ch)		;53ec
	add hl,de			;53ef
	ld (ix+002h),h		;53f0
	ld (ix+006h),l		;53f3
	ld a,h			;53f6
	cp 0b9h		;53f7
	ret c			;53f9
	bit 3,(ix+007h)		;53fa
	ret nz			;53fe
	xor a			;53ff
	call L_5736		;5400
L_5403:
	dec (ix+00eh)		;5403
	ret nz			;5406
	ld a,(ix+00fh)		;5407
	ld (ix+00eh),a		;540a
	ld e,(ix+010h)		;540d
	ld d,000h		;5410
	ld l,(ix+012h)		;5412
	ld h,(ix+013h)		;5415
	add hl,de			;5418
	ld a,(hl)			;5419
	ld (ix+003h),a		;541a
	inc hl			;541d
	ld a,(hl)			;541e
	or a			;541f
	jr z,L_5425		;5420
	ld (ix+004h),a		;5422
L_5425:
	ld a,e			;5425
	inc a			;5426
	inc a			;5427
	cp (ix+011h)		;5428
	jp c,L_542F		;542b
	xor a			;542e
L_542F:
	ld (ix+010h),a		;542f
	ret			;5432

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5433..0x5445  (18 bytes)
DATA_5433:
	defb 0ddh,0e5h,0e1h,001h,008h,000h,009h,0ebh,001h,010h,000h,0edh,0b0h,0ddh,0cbh,007h	; 5433  ................
	defb 0feh,0c9h	; 5443

; ======================================================================
; CODIGO 0x5445..0x5582  (317 bytes)
; ======================================================================


L_5445:
	ld b,(ix+009h)		;5445
L_5448:
	ld a,(ix+014h)		;5448
	ld e,(ix+00bh)		;544b
	ld d,(ix+00ah)		;544e
	ex de,hl			;5451
	ld d,000h		;5452
	ld e,(ix+016h)		;5454
	cp (ix+001h)		;5457
	jr z,L_5466		;545a
	jr c,L_5469		;545c
	add hl,de			;545e
L_545F:
	ex de,hl			;545f
	ld (ix+00bh),e		;5460
	ld (ix+00ah),d		;5463
L_5466:
	djnz L_5448		;5466
	ret			;5468
L_5469:
	or a			;5469
	sbc hl,de		;546a
	jr L_545F		;546c
L_546E:
	ld b,(ix+009h)		;546e
L_5471:
	ld a,(ix+015h)		;5471
	ld d,(ix+00ch)		;5474
	ld e,(ix+00dh)		;5477
	ex de,hl			;547a
	ld d,000h		;547b
	ld e,(ix+017h)		;547d
	cp (ix+002h)		;5480
	jr z,L_5496		;5483
	jr c,L_5491		;5485
	add hl,de			;5487
L_5488:
	ex de,hl			;5488
	ld (ix+00ch),d		;5489
	ld (ix+00dh),e		;548c
	jr L_5496		;548f
L_5491:
	or a			;5491
	sbc hl,de		;5492
	jr L_5488		;5494
L_5496:
	djnz L_5471		;5496
	ret			;5498
L_5499:
	ld a,(0d001h)		;5499
	ld (0e003h),a		;549c
	ld a,(0d002h)		;549f
	ld (0e004h),a		;54a2
L_54A5:
	ld iy,0e005h		;54a5
	ld (iy+000h),000h		;54a9
	ld a,(0e003h)		;54ad
	sub (ix+001h)		;54b0
	jp nc,L_54BC		;54b3
	neg		;54b6
	set 2,(iy+000h)		;54b8
L_54BC:
	jp nz,L_54C0		;54bc
	inc a			;54bf
L_54C0:
	ld c,a			;54c0
	ld a,(0e004h)		;54c1
	sub (ix+002h)		;54c4
	jp nc,L_54D0		;54c7
	neg		;54ca
	set 3,(iy+000h)		;54cc
L_54D0:
	jp nz,L_54D4		;54d0
	inc a			;54d3
L_54D4:
	cp c			;54d4
	jp c,L_54DF		;54d5
	ld b,a			;54d8
	ld a,c			;54d9
	ld c,b			;54da
	set 4,(iy+000h)		;54db
L_54DF:
	ld h,a			;54df
	ld l,000h		;54e0
	ld e,c			;54e2
	ld a,h			;54e3
	sla l		;54e4
	rl a		;54e6
	inc l			;54e8
	sub e			;54e9
	jr nc,L_54EE		;54ea
	add a,e			;54ec
	dec l			;54ed
L_54EE:
	sla l		;54ee
	rl a		;54f0
	inc l			;54f2
	sub e			;54f3
	jr nc,L_54F8		;54f4
	add a,e			;54f6
	dec l			;54f7
L_54F8:
	sla l		;54f8
	rl a		;54fa
	inc l			;54fc
	sub e			;54fd
	jr nc,L_5502		;54fe
	add a,e			;5500
	dec l			;5501
L_5502:
	sla l		;5502
	rl a		;5504
	inc l			;5506
	sub e			;5507
	jr nc,L_550C		;5508
	add a,e			;550a
	dec l			;550b
L_550C:
	sla l		;550c
	rl a		;550e
	inc l			;5510
	sub e			;5511
	jr nc,L_5516		;5512
	add a,e			;5514
	dec l			;5515
L_5516:
	sla l		;5516
	rl a		;5518
	inc l			;551a
	sub e			;551b
	jr nc,L_5520		;551c
	add a,e			;551e
	dec l			;551f
L_5520:
	sla l		;5520
	rl a		;5522
	inc l			;5524
	sub e			;5525
	jr nc,L_552A		;5526
	add a,e			;5528
	dec l			;5529
L_552A:
	sla l		;552a
	rl a		;552c
	inc l			;552e
	sub e			;552f
	jr nc,L_5534		;5530
	add a,e			;5532
	dec l			;5533
L_5534:
	ld a,l			;5534
	ld hl,05582h		;5535
	ld b,003h		;5538
L_553A:
	cp (hl)			;553a
	jr c,L_5540		;553b
	inc hl			;553d
	djnz L_553A		;553e
L_5540:
	ld a,b			;5540
	or (iy+000h)		;5541
	ld e,a			;5544
	ld d,000h		;5545
	ld hl,05585h		;5547
	add hl,de			;554a
	ld e,(hl)			;554b
	ret			;554c
L_554D:
	call L_5499		;554d
L_5550:
	ld d,000h		;5550
	ex de,hl			;5552
	add hl,hl			;5553
	add hl,hl			;5554
	ld de,055a5h		;5555
	add hl,de			;5558
	ld e,(hl)			;5559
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
	ld b,(ix+009h)		;5568
L_556B:
	add hl,de			;556b
	exx			;556c
	add hl,de			;556d
	exx			;556e
	djnz L_556B		;556f
	ex de,hl			;5571
	ld (ix+00dh),e		;5572
	ld (ix+00ch),d		;5575
	exx			;5578
	ex de,hl			;5579
	ld (ix+00bh),e		;557a
	ld (ix+00ah),d		;557d
	exx			;5580
	ret			;5581

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5582..0x55e5  (99 bytes)
DATA_5582:
	defb 032h,06ah,0abh,002h,003h,003h,004h,00eh,00dh,00dh,00ch,006h,005h,005h,004h,00ah	; 5582  2j..............
	defb 00bh,00bh,00ch,002h,001h,001h,000h,00eh,00fh,00fh,000h,006h,007h,007h,008h,00ah	; 5592  ................
	defb 009h,009h,008h,000h,000h,080h,000h,030h,000h,076h,000h,05ah,000h,05ah,000h,076h	; 55a2  .......0.v.Z.Z.v
	defb 000h,030h,000h,080h,000h,000h,000h,076h,000h,0d0h,0ffh,05ah,000h,0a6h,0ffh,030h	; 55b2  .0.....v...Z...0
	defb 000h,08ah,0ffh,000h,000h,080h,0ffh,0d0h,0ffh,08ah,0ffh,0a6h,0ffh,0a6h,0ffh,08ah	; 55c2  ................
	defb 0ffh,0d0h,0ffh,080h,0ffh,000h,000h,08ah,0ffh,030h,000h,0a6h,0ffh,05ah,000h,0d0h	; 55d2  .........0...Z..
	defb 0ffh,076h,000h	; 55e2

; ======================================================================
; CODIGO 0x55e5..0x5612  (45 bytes)
; ======================================================================


L_55E5:
	call L_5600		;55e5
	ld a,(ix+008h)		;55e8
	and 040h		;55eb
	ex de,hl			;55ed
	add a,(hl)			;55ee
	ex de,hl			;55ef
	jr L_55F6		;55f0
L_55F2:
	call L_5600		;55f2
	ld a,(de)			;55f5
L_55F6:
	ld (hl),a			;55f6
	inc hl			;55f7
	inc de			;55f8
	ld a,(de)			;55f9
	ld (hl),a			;55fa
	inc hl			;55fb
	ld (0e009h),hl		;55fc
	ret			;55ff
L_5600:
	push ix		;5600
	pop de			;5602
	inc de			;5603
	ld hl,(0e009h)		;5604
	ld a,(de)			;5607
	add a,0f0h		;5608
	ld (hl),a			;560a
	inc hl			;560b
	inc de			;560c
	ld a,(de)			;560d
	ld (hl),a			;560e
	inc hl			;560f
	inc de			;5610
	ret			;5611

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5612..0x5617  (5 bytes)
DATA_5612:
	defb 0edh,053h,009h,0e0h,0c9h	; 5612

; ======================================================================
; CODIGO 0x5617..0x566c  (85 bytes)
; ======================================================================


L_5617:
	ld b,a			;5617
	exx			;5618
	and 07fh		;5619
	bit 6,a		;561b
	jr nz,L_5624		;561d
	cpl			;561f
	add a,041h		;5620
	jr L_5626		;5622
L_5624:
	and 03fh		;5624
L_5626:
	ld de,0566ch		;5626
	add a,a			;5629
	ld l,a			;562a
	ld h,000h		;562b
	add hl,de			;562d
	ld a,(hl)			;562e
	exx			;562f
	ld e,a			;5630
	exx			;5631
	inc hl			;5632
	ld a,(hl)			;5633
	exx			;5634
	ld d,a			;5635
	exx			;5636
	ex de,hl			;5637
	ld hl,056ach		;5638
	add hl,hl			;563b
	inc hl			;563c
	or a			;563d
	sbc hl,de		;563e
	ld a,(hl)			;5640
	exx			;5641
	ld l,a			;5642
	exx			;5643
	inc hl			;5644
	ld a,(hl)			;5645
	exx			;5646
	ld h,a			;5647
	bit 7,b		;5648
	jr z,L_5652		;564a
	xor a			;564c
	sub l			;564d
	ld l,a			;564e
	sbc a,h			;564f
	sub l			;5650
	ld h,a			;5651
L_5652:
	ld a,b			;5652
	add a,040h		;5653
	bit 7,a		;5655
	jr z,L_565F		;5657
	xor a			;5659
	sub e			;565a
	ld e,a			;565b
	sbc a,d			;565c
	sub e			;565d
	ld d,a			;565e
L_565F:
	ld (ix+00bh),l		;565f
	ld (ix+00ah),h		;5662
	ld (ix+00dh),e		;5665
	ld (ix+00ch),d		;5668
	ret			;566b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x566c..0x56ee  (130 bytes)
DATA_566C:
	defb 000h,000h,0b4h,0ffh,069h,0ffh,01dh,0ffh,0d2h,0feh,086h,0feh,03bh,0feh,0f1h,0fdh	; 566c  ....i...........
	defb 0a6h,0fdh,05ch,0fdh,013h,0fdh,0cah,0fch,081h,0fch,039h,0fch,0f1h,0fbh,0aah,0fbh	; 567c  ..\.......9.....
	defb 064h,0fbh,01fh,0fbh,0dah,0fah,096h,0fah,053h,0fah,010h,0fah,0cfh,0f9h,08fh,0f9h	; 568c  d.......S.......
	defb 04fh,0f9h,011h,0f9h,0d4h,0f8h,098h,0f8h,05dh,0f8h,023h,0f8h,0eah,0f7h,0b3h,0f7h	; 569c  O.......].#.....
	defb 07dh,0f7h,048h,0f7h,015h,0f7h,0e3h,0f6h,0b3h,0f6h,083h,0f6h,056h,0f6h,02ah,0f6h	; 56ac  }.H.........V.*.
	defb 0ffh,0f5h,0d6h,0f5h,0afh,0f5h,089h,0f5h,065h,0f5h,042h,0f5h,021h,0f5h,002h,0f5h	; 56bc  ........e.B.!...
	defb 0e4h,0f4h,0c9h,0f4h,0afh,0f4h,096h,0f4h,080h,0f4h,06bh,0f4h,058h,0f4h,047h,0f4h	; 56cc  ..........k.X.G.
	defb 038h,0f4h,02ah,0f4h,01fh,0f4h,015h,0f4h,00dh,0f4h,007h,0f4h,003h,0f4h,001h,0f4h	; 56dc  8.*.............
	defb 000h,0f4h	; 56ec

; ======================================================================
; CODIGO 0x56ee..0x5784  (150 bytes)
; ======================================================================


L_56EE:
	push ix		;56ee
	pop de			;56f0
	inc de			;56f1
	ld hl,(0e009h)		;56f2
	ld a,(de)			;56f5
	add a,0f0h		;56f6
	ld (hl),a			;56f8
	inc hl			;56f9
	inc de			;56fa
	ld a,(de)			;56fb
	ld (hl),a			;56fc
	inc hl			;56fd
	inc de			;56fe
	ex de,hl			;56ff
	ld a,(ix+008h)		;5700
	and 040h		;5703
	add a,(hl)			;5705
	add a,004h		;5706
	ld (de),a			;5708
	inc de			;5709
	ex de,hl			;570a
	ld (hl),001h		;570b
	inc hl			;570d
	ld (0e009h),hl		;570e
	ret			;5711
L_5712:
	push ix		;5712
	pop de			;5714
	inc de			;5715
	ld hl,(0e009h)		;5716
	ld a,(de)			;5719
	add a,0f0h		;571a
	ld (hl),a			;571c
	inc hl			;571d
	inc de			;571e
	ld a,(de)			;571f
	ld (hl),a			;5720
	inc hl			;5721
	inc de			;5722
	ex de,hl			;5723
	ld a,(ix+008h)		;5724
	and 040h		;5727
	add a,(hl)			;5729
	add a,004h		;572a
	ld (de),a			;572c
	inc de			;572d
	ex de,hl			;572e
	ld (hl),00ah		;572f
	inc hl			;5731
	ld (0e009h),hl		;5732
	ret			;5735
L_5736:
	bit 5,(ix+008h)		;5736
	ret nz			;573a
L_573B:
	xor a			;573b
	ld (ix+007h),a		;573c
	ld (ix+000h),a		;573f
	ld (ix+00bh),a		;5742
	ld (ix+00dh),a		;5745
	ld (ix+001h),0f0h		;5748
	ld a,(0e01bh)		;574c
	sub (ix+019h)		;574f
	ld (0e01bh),a		;5752
	xor a			;5755
	ld (ix+019h),a		;5756
	ret			;5759
L_575A:
	ex af,af'			;575a
	ld hl,0e01bh		;575b
	ld a,(hl)			;575e
	exx			;575f
	cp 01ch		;5760
	ccf			;5762
	ret c			;5763
	call L_46DB		;5764
	ret c			;5767
	ex af,af'			;5768
	ld (hl),a			;5769
	inc hl			;576a
	ld a,(ix+001h)		;576b
	ld (hl),a			;576e
	inc hl			;576f
	ld a,(ix+002h)		;5770
	ld (hl),a			;5773
	exx			;5774
	inc (hl)			;5775
	or a			;5776
	ret			;5777
L_5778:
	call L_575A		;5778
	ret c			;577b
	ld a,c			;577c
	exx			;577d
	ld de,0001ah		;577e
	add hl,de			;5781
	ld (hl),a			;5782
	ret			;5783

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5784..0x5797  (19 bytes)
DATA_5784:
	defb 021h,01bh,0e0h,07eh,0feh,01ch,038h,009h,0c1h,0ddh,036h,000h,000h,035h,0ebh,034h	; 5784  !..~..8...6..5.4
	defb 0c9h,034h,0c9h	; 5794

; ======================================================================
; CODIGO 0x5797..0x5aa7  (784 bytes)
; ======================================================================


L_5797:
	ld a,(ix+001h)		;5797
	ld b,a			;579a
	and 00fh		;579b
	jr nz,L_57A7		;579d
	ld a,(ix+002h)		;579f
	ld c,a			;57a2
	and 00fh		;57a3
	jr z,L_57A9		;57a5
L_57A7:
	scf			;57a7
	ret			;57a8
L_57A9:
	ld a,b			;57a9
	add a,0f0h		;57aa
	rra			;57ac
	rra			;57ad
	rra			;57ae
	rra			;57af
	and 00fh		;57b0
	ld b,a			;57b2
	ld a,c			;57b3
	rra			;57b4
	rra			;57b5
	rra			;57b6
	rra			;57b7
	ld c,a			;57b8
	ld hl,0edf4h		;57b9
	ld de,0000ch		;57bc
	inc b			;57bf
L_57C0:
	add hl,de			;57c0
	djnz L_57C0		;57c1
	add hl,bc			;57c3
	ld c,000h		;57c4
	dec hl			;57c6
	ld a,(hl)			;57c7
	cp 011h		;57c8
	jr nc,L_57CE		;57ca
	set 2,c		;57cc
L_57CE:
	inc hl			;57ce
	inc hl			;57cf
	ld a,(hl)			;57d0
	cp 011h		;57d1
	jr nc,L_57D7		;57d3
	set 0,c		;57d5
L_57D7:
	ld de,0fff3h		;57d7
	add hl,de			;57da
	ld a,(hl)			;57db
	cp 011h		;57dc
	jr nc,L_57E2		;57de
	set 3,c		;57e0
L_57E2:
	ld de,00018h		;57e2
	add hl,de			;57e5
	ld a,(hl)			;57e6
	cp 011h		;57e7
	ret nc			;57e9
	set 1,c		;57ea
	or a			;57ec
	ret			;57ed
L_57EE:
	push bc			;57ee
	inc b			;57ef
	ld a,c			;57f0
L_57F1:
	rrca			;57f1
	djnz L_57F1		;57f2
	pop bc			;57f4
	ret			;57f5
L_57F6:
	ld a,(0d001h)		;57f6
	add a,008h		;57f9
	cp (ix+001h)		;57fb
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
	ld a,(0d001h)		;5815
	sub (ix+001h)		;5818
	cp 0f0h		;581b
	jr c,L_582D		;581d
	ld a,(0d002h)		;581f
	cp (ix+002h)		;5822
	jr c,L_582B		;5825
	ld b,000h		;5827
	jr L_582D		;5829
L_582B:
	ld b,002h		;582b
L_582D:
	ld a,(0d002h)		;582d
	cp (ix+002h)		;5830
	jr nc,L_583C		;5833
	xor a			;5835
	sub (ix+01ch)		;5836
	ld (ix+01ch),a		;5839
L_583C:
	ld d,004h		;583c
L_583E:
	call L_57EE		;583e
	jr c,L_5855		;5841
	ld a,b			;5843
	add a,(ix+01ch)		;5844
	and 003h		;5847
	ld b,a			;5849
	dec d			;584a
	jr nz,L_583E		;584b
	xor a			;584d
	ld (ix+00ah),a		;584e
	ld (ix+00ch),a		;5851
	ret			;5854
L_5855:
	ld a,b			;5855
	ld (ix+01bh),a		;5856
	add a,a			;5859
	add a,a			;585a
	ld e,a			;585b
	jp L_5550		;585c
L_585F:
	call L_539A		;585f
	call L_55F2		;5862
	jp L_59F3		;5865
L_5868:
	call L_585F		;5868
	ret nc			;586b
	ld a,(0e01fh)		;586c
	or a			;586f
	jr z,L_5887		;5870
	ld (ix+018h),000h		;5872
	jr L_5887		;5876
L_5878:
	call L_585F		;5878
	ret nc			;587b
	ld a,(0e01fh)		;587c
	cp 002h		;587f
	jr c,L_5887		;5881
	ld (ix+018h),000h		;5883
L_5887:
	ld a,(ix+018h)		;5887
	or a			;588a
	jr nz,L_58A7		;588b
	call L_5499		;588d
	ld a,e			;5890
	add a,008h		;5891
	and 00fh		;5893
	ld e,a			;5895
	call L_5550		;5896
	ld a,036h		;5899
	call L_4758		;589b
	ld (ix+000h),015h		;589e
	ld (ix+01bh),010h		;58a2
	ret			;58a6
L_58A7:
	call L_5A32		;58a7
	jp L_5736		;58aa
L_58AD:
	ld a,(ix+022h)		;58ad
	or a			;58b0
	jr z,L_58C2		;58b1
	dec (ix+022h)		;58b3
	call L_55E5		;58b6
	call L_56EE		;58b9
	ret			;58bc
L_58BD:
	ld hl,0e047h		;58bd
	dec (hl)			;58c0
	ret			;58c1
L_58C2:
	call L_539A		;58c2
	ld a,(ix+000h)		;58c5
	or a			;58c8
	jr z,L_58BD		;58c9
	call L_55E5		;58cb
	call L_56EE		;58ce
L_58D1:
	call L_59BA		;58d1
	ret nc			;58d4
	ld a,(0e020h)		;58d5
	cpl			;58d8
	add a,(ix+020h)		;58d9
	ld (ix+020h),a		;58dc
	jr nc,L_58EC		;58df
	jr z,L_58EC		;58e1
	ld (ix+022h),00ah		;58e3
	ld a,029h		;58e7
	jp L_4758		;58e9
L_58EC:
	ld (ix+000h),005h		;58ec
	ret			;58f0
L_58F1:
	ld a,085h		;58f1
	jp L_4741		;58f3
L_58F6:
	ld a,086h		;58f6
	jp L_4741		;58f8
L_58FB:
	ld a,087h		;58fb
	jp L_4741		;58fd
L_5900:
	ld a,088h		;5900
	jp L_4741		;5902
L_5905:
	ld a,089h		;5905
	jp L_4741		;5907
L_590A:
	ld a,08ah		;590a
	jp L_4741		;590c
L_590F:
	ld a,08bh		;590f
	jp L_4741		;5911
L_5914:
	ld a,08ch		;5914
	jp L_4741		;5916
L_5919:
	ld a,(ix+022h)		;5919
	or a			;591c
	jr z,L_5923		;591d
	dec (ix+022h)		;591f
	ret			;5922
L_5923:
	call L_5A43		;5923
	ret nc			;5926
	ld a,029h		;5927
	call L_4758		;5929
	ld (ix+022h),00ah		;592c
	ld a,(0e020h)		;5930
	cpl			;5933
	add a,(ix+020h)		;5934
	ld (ix+020h),a		;5937
	jr z,L_593D		;593a
	ret c			;593c
L_593D:
	ld a,(ix+000h)		;593d
	add a,0e1h		;5940
	ld c,a			;5942
	ld b,a			;5943
	ld a,(0e01eh)		;5944
L_5947:
	rrca			;5947
	djnz L_5947		;5948
	set 7,a		;594a
	ld b,c			;594c
L_594D:
	rlca			;594d
	djnz L_594D		;594e
	ld (0e01eh),a		;5950
	ld (ix+000h),048h		;5953
	res 7,(ix+007h)		;5957
	ret			;595b
L_595C:
	ld (ix+020h),b		;595c
	ld (ix+021h),c		;595f
	ld (ix+023h),d		;5962
	ld (ix+004h),e		;5965
	ret			;5968
L_5969:
	call L_70D9		;5969
	ld a,00ah		;596c
	sub b			;596e
	add a,a			;596f
	add a,a			;5970
	add a,a			;5971
	add a,a			;5972
	ld l,a			;5973
	ld h,000h		;5974
	add hl,hl			;5976
	add hl,hl			;5977
	ld de,0d980h		;5978
	add hl,de			;597b
	ld a,(0e058h)		;597c
	sub 003h		;597f
	and 01fh		;5981
	ld e,a			;5983
	ld d,000h		;5984
	add hl,de			;5986
	ld de,00040h		;5987
L_598A:
	ld a,(hl)			;598a
	cp 080h		;598b
	jr z,L_5997		;598d
	add hl,de			;598f
	djnz L_598A		;5990
	ld a,001h		;5992
	jp L_70FB		;5994
L_5997:
	ld a,00dh		;5997
	sub b			;5999
	jp L_70FB		;599a
L_599D:
	call L_59BA		;599d
	jr c,L_59A4		;59a0
	pop bc			;59a2
	ret			;59a3
L_59A4:
	ld a,(0e020h)		;59a4
	cpl			;59a7
	add a,(ix+020h)		;59a8
	ld (ix+020h),a		;59ab
	ret nc			;59ae
	ret z			;59af
	ld (ix+022h),00ah		;59b0
	pop bc			;59b4
	ld a,029h		;59b5
	jp L_4758		;59b7
L_59BA:
	call L_5A11		;59ba
	ld iy,0d000h		;59bd
	ld a,(iy+01ah)		;59c1
	or a			;59c4
	jr nz,L_59CC		;59c5
	call L_5A7E		;59c7
	jr c,L_5A32		;59ca
L_59CC:
	ld iy,0d030h		;59cc
	call L_5A7E		;59d0
	ret			;59d3
L_59D4:
	call L_5A11		;59d4
	ld iy,0d000h		;59d7
	call L_5A7E		;59db
	ret c			;59de
	jr L_59CC		;59df
L_59E1:
	ld iy,0d000h		;59e1
	ld a,(iy+01ah)		;59e5
	or a			;59e8
	ret nz			;59e9
	call L_5A11		;59ea
	call L_5A7E		;59ed
	ret nc			;59f0
	jr L_5A32		;59f1
L_59F3:
	call L_5A11		;59f3
	ld iy,0d000h		;59f6
	ld a,(iy+01ah)		;59fa
	or a			;59fd
	jr nz,L_5A0A		;59fe
	call L_5A7E		;5a00
	jr nc,L_5A0A		;5a03
	ld (ix+018h),001h		;5a05
	ret			;5a09
L_5A0A:
	ld iy,0d030h		;5a0a
	jp L_5A7E		;5a0e
L_5A11:
	ld a,(ix+029h)		;5a11
	add a,a			;5a14
	add a,a			;5a15
	ld e,a			;5a16
	ld d,000h		;5a17
	ld hl,05aa7h		;5a19
	add hl,de			;5a1c
	ld a,(ix+001h)		;5a1d
	add a,(hl)			;5a20
	ld b,a			;5a21
	inc hl			;5a22
	add a,(hl)			;5a23
	inc hl			;5a24
	ld c,a			;5a25
	push bc			;5a26
	ld a,(ix+002h)		;5a27
	add a,(hl)			;5a2a
	ld b,a			;5a2b
	inc hl			;5a2c
	add a,(hl)			;5a2d
	ld c,a			;5a2e
	exx			;5a2f
	pop bc			;5a30
	ret			;5a31
L_5A32:
	ld a,(ix+021h)		;5a32
	ld (iy+018h),a		;5a35
	ld (iy+01ah),020h		;5a38
	ld a,03ah		;5a3c
	call L_4758		;5a3e
	or a			;5a41
	ret			;5a42
L_5A43:
	ld a,(ix+001h)		;5a43
	and 0f8h		;5a46
	add a,014h		;5a48
	ld b,a			;5a4a
	ld a,(ix+01bh)		;5a4b
	add a,a			;5a4e
	add a,a			;5a4f
	add a,a			;5a50
	add a,b			;5a51
	add a,0f8h		;5a52
	ld c,a			;5a54
	push bc			;5a55
	ld a,(ix+002h)		;5a56
	and 0f8h		;5a59
	add a,004h		;5a5b
	ld b,a			;5a5d
	ld a,(ix+01ch)		;5a5e
	add a,a			;5a61
	add a,a			;5a62
	add a,a			;5a63
	add a,b			;5a64
	add a,0f8h		;5a65
	ld c,a			;5a67
	exx			;5a68
	pop bc			;5a69
	ld iy,0d000h		;5a6a
	ld a,(iy+01ah)		;5a6e
	or a			;5a71
	jp nz,L_59CC		;5a72
	call L_5A7E		;5a75
	jp nc,L_59CC		;5a78
	jp L_5A32		;5a7b
L_5A7E:
	or a			;5a7e
	bit 7,(iy+007h)		;5a7f
	ret z			;5a83
	ld a,(iy+02ah)		;5a84
	cp b			;5a87
	jp nc,L_5A93		;5a88
	ld a,(iy+02bh)		;5a8b
	cp b			;5a8e
	ccf			;5a8f
	ret nc			;5a90
	jr L_5A95		;5a91
L_5A93:
	cp c			;5a93
	ret nc			;5a94
L_5A95:
	ld a,(iy+02ch)		;5a95
	exx			;5a98
	cp b			;5a99
	jp nc,L_5AA4		;5a9a
	ld a,(iy+02dh)		;5a9d
	cp b			;5aa0
	exx			;5aa1
	ccf			;5aa2
	ret			;5aa3
L_5AA4:
	cp c			;5aa4
	exx			;5aa5
	ret			;5aa6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5aa7..0x5ad7  (48 bytes)
DATA_5AA7:
	defb 000h,00fh,000h,00fh,001h,00dh,001h,00dh,002h,00bh,002h,00bh,003h,009h,003h,009h	; 5aa7  ................
	defb 003h,019h,003h,019h,003h,039h,003h,039h,005h,005h,005h,005h,006h,003h,006h,003h	; 5ab7  .....9.9........
	defb 004h,007h,004h,007h,004h,00bh,002h,00bh,000h,00fh,002h,00bh,003h,009h,001h,00dh	; 5ac7  ................

; ======================================================================
; CODIGO 0x5ad7..0x5b3f  (104 bytes)
; ======================================================================


L_5AD7:
	bit 7,(ix+007h)		;5ad7
	jr z,L_5B0B		;5adb
	ld a,(ix+010h)		;5add
	cp 010h		;5ae0
	jr c,L_5AF9		;5ae2
	ld a,(ix+01ah)		;5ae4
	ld (ix+000h),a		;5ae7
	ld a,(ix+008h)		;5aea
	or 003h		;5aed
	ld (ix+008h),a		;5aef
	res 7,(ix+007h)		;5af2
	jp L_55F2		;5af6
L_5AF9:
	call L_539A		;5af9
	call L_59D4		;5afc
	jr c,L_5B04		;5aff
	jp L_55F2		;5b01
L_5B04:
	ld hl,0e047h		;5b04
	dec (hl)			;5b07
	jp L_5736		;5b08
L_5B0B:
	ld (ix+019h),002h		;5b0b
	ld a,(ix+01ah)		;5b0f
	or a			;5b12
	jr z,L_5B04		;5b13
	ld (ix+003h),014h		;5b15
	ld (ix+004h),00fh		;5b19
	ld (ix+012h),03fh		;5b1d
	ld (ix+013h),05bh		;5b21
	ld (ix+00eh),008h		;5b25
	ld (ix+00fh),008h		;5b29
	ld (ix+010h),000h		;5b2d
	ld (ix+011h),014h		;5b31
	ld a,03fh		;5b35
	call L_4758		;5b37
	set 7,(ix+007h)		;5b3a
	ret			;5b3e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5b3f..0x5b4f  (16 bytes)
DATA_5B3F:
	defb 014h,00fh,018h,00eh,014h,00eh,018h,00fh,01ch,00eh,018h,00fh,01ch,00fh,01ch,00fh	; 5b3f  ................

; ======================================================================
; CODIGO 0x5b4f..0x5c49  (250 bytes)
; ======================================================================


L_5B4F:
	bit 7,(ix+007h)		;5b4f
	jr nz,L_5BCA		;5b53
	ld a,(ix+010h)		;5b55
	cp 00ch		;5b58
	jp nc,L_573B		;5b5a
	call L_539A		;5b5d
	ld a,(ix+002h)		;5b60
	cp 0c9h		;5b63
	jr c,L_5B96		;5b65
	ld b,a			;5b67
	ld a,(ix+01ch)		;5b68
	add a,a			;5b6b
	sub b			;5b6c
	ld (ix+002h),a		;5b6d
	ld a,(ix+01bh)		;5b70
	add a,a			;5b73
	sub (ix+001h)		;5b74
	ld (ix+001h),a		;5b77
	xor a			;5b7a
	sub (ix+00bh)		;5b7b
	ld (ix+00bh),a		;5b7e
	sbc a,a			;5b81
	sub (ix+00ah)		;5b82
	ld (ix+00ah),a		;5b85
	xor a			;5b88
	sub (ix+00dh)		;5b89
	ld (ix+00dh),a		;5b8c
	sbc a,a			;5b8f
	sub (ix+00ch)		;5b90
	ld (ix+00ch),a		;5b93
L_5B96:
	call L_55F2		;5b96
	ld a,(ix+01ch)		;5b99
	add a,a			;5b9c
	sub (ix+002h)		;5b9d
	cp 0c9h		;5ba0
	ret nc			;5ba2
	push ix		;5ba3
	pop hl			;5ba5
	inc hl			;5ba6
	ld de,(0e009h)		;5ba7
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
	ld (0e009h),de		;5bc5
	ret			;5bc9
L_5BCA:
	ld e,(ix+023h)		;5bca
	ld d,000h		;5bcd
	ld hl,(0e050h)		;5bcf
	add hl,de			;5bd2
	ex de,hl			;5bd3
	ld hl,(0e04eh)		;5bd4
	or a			;5bd7
	sbc hl,de		;5bd8
	jr nc,L_5BE0		;5bda
	ld de,(0e04eh)		;5bdc
L_5BE0:
	ld (0e050h),de		;5be0
	call L_503E		;5be4
	ld hl,0e047h		;5be7
	dec (hl)			;5bea
	ld a,(ix+001h)		;5beb
	ld (ix+01bh),a		;5bee
	ld a,(ix+002h)		;5bf1
	ld (ix+01ch),a		;5bf4
	call L_4419		;5bf7
	ld a,h			;5bfa
	and 00fh		;5bfb
	ld e,a			;5bfd
	ld (ix+009h),002h		;5bfe
	call L_5550		;5c02
	ld (ix+008h),027h		;5c05
	ld (ix+00eh),001h		;5c09
	ld (ix+00fh),006h		;5c0d
	ld (ix+010h),000h		;5c11
	ld (ix+011h),010h		;5c15
	ld (ix+012h),049h		;5c19
	ld (ix+013h),05ch		;5c1d
	res 7,(ix+007h)		;5c21
	ld a,(0e049h)		;5c25
	inc a			;5c28
	jr z,L_5C2E		;5c29
	ld (0e049h),a		;5c2b
L_5C2E:
	ld a,039h		;5c2e
	call L_4758		;5c30
	ld a,r		;5c33
	and 00fh		;5c35
	ret nz			;5c37
	call L_46DB		;5c38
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
; DATOS sin identificar  0x5c49..0x5c59  (16 bytes)
DATA_5C49:
	defb 060h,00fh,064h,006h,068h,001h,06ch,00bh,070h,008h,074h,009h,074h,006h,074h,001h	; 5c49  `.d.h.l.p.t.t.t.

; ======================================================================
; CODIGO 0x5c59..0x5cb3  (90 bytes)
; ======================================================================


L_5C59:
	dec (ix+01bh)		;5c59
	jp z,L_5736		;5c5c
	call L_539A		;5c5f
	jp L_55F2		;5c62
L_5C65:
	bit 7,(ix+007h)		;5c65
	jr z,L_5C87		;5c69
	call L_539A		;5c6b
	ld a,(ix+010h)		;5c6e
	cp 00ah		;5c71
	jp c,L_55F2		;5c73
	call L_5736		;5c76
	call L_4341		;5c79
	ld a,0d0h		;5c7c
	ld hl,03b00h		;5c7e
	call 0004dh		;5c81   ; BIOS WRTVRM - Writes data in VRAM
	jp L_4347		;5c84
L_5C87:
	ld (ix+012h),0b3h		;5c87
	ld (ix+013h),05ch		;5c8b
	ld (ix+010h),000h		;5c8f
	ld (ix+011h),00ch		;5c93
	ld (ix+00fh),00ah		;5c97
	ld (ix+00eh),001h		;5c9b
	ld (ix+008h),007h		;5c9f
	ld (ix+009h),002h		;5ca3
	ld e,(ix+01bh)		;5ca7
	dec e			;5caa
	call L_5550		;5cab
	set 7,(ix+007h)		;5cae
	ret			;5cb2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5cb3..0x5cc7  (20 bytes)
DATA_5CB3:
	defb 060h,008h,064h,00bh,068h,008h,06ch,009h,070h,008h,074h,006h,070h,00bh,074h,009h	; 5cb3  `.d.h.l.p.t.p.t.
	defb 074h,00bh,074h,006h	; 5cc3

; ======================================================================
; CODIGO 0x5cc7..0x5ee6  (543 bytes)
; ======================================================================


L_5CC7:
	ld a,(ix+01bh)		;5cc7
	dec a			;5cca
	dec a			;5ccb
	add a,a			;5ccc
	add a,a			;5ccd
	ld b,a			;5cce
	ld a,(ix+001h)		;5ccf
	and 0f8h		;5cd2
	add a,b			;5cd4
	ld (ix+01bh),a		;5cd5
	ld a,(ix+01ch)		;5cd8
	dec a			;5cdb
	dec a			;5cdc
	add a,a			;5cdd
	add a,a			;5cde
	ld b,a			;5cdf
	ld a,(ix+002h)		;5ce0
	and 0f8h		;5ce3
	add a,b			;5ce5
	ld (ix+01ch),a		;5ce6
	ld b,010h		;5ce9
L_5CEB:
	push bc			;5ceb
	call L_46DB		;5cec
	pop bc			;5cef
	push hl			;5cf0
	pop iy		;5cf1
	ld (iy+000h),04ah		;5cf3
	dec b			;5cf7
	ld (iy+01bh),b		;5cf8
	inc b			;5cfb
	ld a,(ix+01bh)		;5cfc
	ld (iy+001h),a		;5cff
	ld a,(ix+01ch)		;5d02
	ld (iy+002h),a		;5d05
	djnz L_5CEB		;5d08
	ld a,038h		;5d0a
	call L_4758		;5d0c
	ld a,(0e022h)		;5d0f
	ld (0e03dh),a		;5d12
	ld hl,(0e04eh)		;5d15
	ld (0e050h),hl		;5d18
	xor a			;5d1b
	ld (0e0aah),a		;5d1c
	ld a,002h		;5d1f
	ld (0e0a0h),a		;5d21
	call L_4F5E		;5d24
	call L_503E		;5d27
	jp L_5736		;5d2a
L_5D2D:
	bit 7,(ix+007h)		;5d2d
	jr z,L_5D7A		;5d31
	dec (ix+01fh)		;5d33
	jr z,L_5CC7		;5d36
	ld a,(ix+01fh)		;5d38
	cp 011h		;5d3b
	jr c,L_5D6A		;5d3d
	and 007h		;5d3f
	jr nz,L_5D6A		;5d41
	call L_46DB		;5d43
	jr c,L_5D6A		;5d46
	ld (hl),049h		;5d48
	inc hl			;5d4a
	ld a,(ix+01bh)		;5d4b
	dec a			;5d4e
	dec a			;5d4f
	add a,a			;5d50
	add a,a			;5d51
	ld b,a			;5d52
	ld a,(ix+001h)		;5d53
	and 0f8h		;5d56
	add a,b			;5d58
	ld (hl),a			;5d59
	inc hl			;5d5a
	ld a,(ix+01ch)		;5d5b
	dec a			;5d5e
	dec a			;5d5f
	add a,a			;5d60
	add a,a			;5d61
	ld b,a			;5d62
	ld a,(ix+002h)		;5d63
	and 0f8h		;5d66
	add a,b			;5d68
	ld (hl),a			;5d69
L_5D6A:
	bit 0,(ix+01fh)		;5d6a
	jr z,L_5D75		;5d6e
	ld a,0abh		;5d70
	jp L_4741		;5d72
L_5D75:
	ld a,0a4h		;5d75
	jp L_4741		;5d77
L_5D7A:
	ld (ix+01fh),000h		;5d7a
	set 7,(ix+007h)		;5d7e
	ret			;5d82
L_5D83:
	bit 7,(ix+007h)		;5d83
	jr z,L_5D9E		;5d87
	call L_539A		;5d89
	ld a,r		;5d8c
	and 00ch		;5d8e
	ld (ix+004h),a		;5d90
	ld a,(ix+010h)		;5d93
	cp 00ch		;5d96
	jp c,L_55F2		;5d98
	jp L_5736		;5d9b
L_5D9E:
	ld a,039h		;5d9e
	call L_4758		;5da0
	call L_4419		;5da3
	ld a,h			;5da6
	and 03fh		;5da7
	add a,0e0h		;5da9
	add a,(ix+001h)		;5dab
	ld (ix+001h),a		;5dae
	ld a,l			;5db1
	and 03fh		;5db2
	add a,0e0h		;5db4
	add a,(ix+002h)		;5db6
	cp 0c0h		;5db9
	jp nc,L_5736		;5dbb
	ld (ix+002h),a		;5dbe
	ld (ix+008h),004h		;5dc1
	ld (ix+011h),00eh		;5dc5
	ld (ix+010h),000h		;5dc9
	ld (ix+00fh),008h		;5dcd
	ld (ix+00eh),001h		;5dd1
	ld (ix+012h),049h		;5dd5
	ld (ix+013h),05ch		;5dd9
	set 7,(ix+007h)		;5ddd
	ret			;5de1
L_5DE2:
	bit 7,(ix+007h)		;5de2
	jp z,L_5DF7		;5de6
	call L_539A		;5de9
	ld a,(ix+010h)		;5dec
	cp 00ah		;5def
	jp c,L_55F2		;5df1
	jp L_5736		;5df4
L_5DF7:
	inc (ix+01bh)		;5df7
	jp L_5C87		;5dfa
L_5DFD:
	bit 7,(ix+007h)		;5dfd
	jr z,L_5E49		;5e01
	dec (ix+01bh)		;5e03
	jp z,L_5736		;5e06
	dec (ix+01ch)		;5e09
	jr nz,L_5E1A		;5e0c
	ld (ix+01ch),004h		;5e0e
	ld a,(ix+004h)		;5e12
	xor 008h		;5e15
	ld (ix+004h),a		;5e17
L_5E1A:
	call L_539A		;5e1a
	call L_55F2		;5e1d
	call L_5A11		;5e20
	ld iy,0d000h		;5e23
	call L_5A7E		;5e27
	ret nc			;5e2a
	ld a,02eh		;5e2b
	call L_4758		;5e2d
	ld a,(0e022h)		;5e30
	ld b,a			;5e33
	ld a,(0e03dh)		;5e34
	add a,(ix+01dh)		;5e37
	jr c,L_5E3F		;5e3a
	cp b			;5e3c
	jr c,L_5E40		;5e3d
L_5E3F:
	ld a,b			;5e3f
L_5E40:
	ld (0e03dh),a		;5e40
	call L_4F5E		;5e43
	jp L_5736		;5e46
L_5E49:
	ld (ix+01dh),008h		;5e49
	ld (ix+004h),007h		;5e4d
L_5E51:
	ld (ix+003h),078h		;5e51
	xor a			;5e55
	ld (ix+019h),a		;5e56
	ld (ix+01bh),a		;5e59
	ld (ix+01ch),004h		;5e5c
	ld (ix+029h),007h		;5e60
	set 7,(ix+007h)		;5e64
	ld a,(0d000h)		;5e68
	cp 01ch		;5e6b
	jr z,L_5E7B		;5e6d
	ld (ix+008h),002h		;5e6f
	xor a			;5e73
	ld (ix+00ch),a		;5e74
	ld (ix+00dh),a		;5e77
	ret			;5e7a
L_5E7B:
	xor a			;5e7b
	ld (ix+00ah),a		;5e7c
	inc a			;5e7f
	ld (ix+008h),a		;5e80
	ld (ix+00bh),080h		;5e83
	ret			;5e87
L_5E88:
	ld (ix+004h),00ah		;5e88
	ld (ix+01dh),020h		;5e8c
	ld (ix+000h),061h		;5e90
	jr L_5E51		;5e94
L_5E96:
	ld a,(ix+000h)		;5e96
	add a,08ch		;5e99
	jp L_4741		;5e9b
L_5E9E:
	bit 7,(ix+007h)		;5e9e
	jr z,$+80		;5ea2
	ld a,(ix+002h)		;5ea4
	cp 0e0h		;5ea7
	jp nc,L_600F		;5ea9
	ld a,(ix+022h)		;5eac
	or a			;5eaf
	jr z,L_5EB6		;5eb0
	dec (ix+022h)		;5eb2
	ret			;5eb5
L_5EB6:
	call L_59BA		;5eb6
	ret nc			;5eb9
	dec (ix+020h)		;5eba
	jr z,L_5EC8		;5ebd
	ld (ix+022h),00ah		;5ebf
	ld a,029h		;5ec3
	jp L_4758		;5ec5
L_5EC8:
	ld a,(ix+001h)		;5ec8
	sub 010h		;5ecb
	ld (ix+001h),a		;5ecd
	call L_5F13		;5ed0
	ld hl,05ee6h		;5ed3
	exx			;5ed6
	ld b,004h		;5ed7
L_5ED9:
	call L_5F41		;5ed9
	djnz L_5ED9		;5edc
	ld a,0a7h		;5ede
	call L_4741		;5ee0
	jp L_600F		;5ee3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5ee6..0x5ef2  (12 bytes)
DATA_5EE6:
	defb 08ch,020h,08ch,087h,086h,087h,085h,084h,085h,087h,086h,087h	; 5ee6  . ..........

; ======================================================================
; CODIGO 0x5ef2..0x5fd9  (231 bytes)
; ======================================================================


L_5EF2:
	ld (ix+004h),000h		;5ef2
	ld (ix+029h),000h		;5ef6
	ld (ix+020h),005h		;5efa
	ld (ix+002h),0b8h		;5efe
	ld (ix+008h),000h		;5f02
	ld (ix+001h),030h		;5f06
	ld (ix+019h),001h		;5f0a
	set 7,(ix+007h)		;5f0e
	ret			;5f12
L_5F13:
	ld a,03dh		;5f13
	call L_4758		;5f15
	call L_4341		;5f18
	ld a,(0e058h)		;5f1b
	ld e,a			;5f1e
	ld d,0d9h		;5f1f
	ld a,(ix+001h)		;5f21
	and 0f8h		;5f24
	sub 010h		;5f26
	ld l,a			;5f28
	ld h,000h		;5f29
	add hl,hl			;5f2b
	add hl,hl			;5f2c
	add hl,de			;5f2d
	ld a,l			;5f2e
	and 0e0h		;5f2f
	ld b,a			;5f31
	ld a,(ix+002h)		;5f32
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
L_5F41:
	exx			;5f41
	push de			;5f42
	ld a,e			;5f43
	and 0e0h		;5f44
	ldi		;5f46
	call L_5F5B		;5f48
	ldi		;5f4b
	ldi		;5f4d
	call L_5F5B		;5f4f
	ex de,hl			;5f52
	pop hl			;5f53
	ld bc,00020h		;5f54
	add hl,bc			;5f57
	ex de,hl			;5f58
	exx			;5f59
	ret			;5f5a
L_5F5B:
	ex af,af'			;5f5b
	ld a,e			;5f5c
	and 01fh		;5f5d
	ld e,a			;5f5f
	ex af,af'			;5f60
	or e			;5f61
	ld e,a			;5f62
	ret			;5f63
L_5F64:
	bit 7,(ix+007h)		;5f64
	jr z,L_5F97		;5f68
	ld a,(ix+002h)		;5f6a
	cp 0e0h		;5f6d
	jp nc,L_600F		;5f6f
	call L_59BA		;5f72
	ret nc			;5f75
	call L_5F13		;5f76
	ld h,(ix+01bh)		;5f79
	ld l,(ix+01ch)		;5f7c
	exx			;5f7f
	ld b,003h		;5f80
L_5F82:
	call L_5F41		;5f82
	djnz L_5F82		;5f85
	ld a,0a7h		;5f87
	call L_4741		;5f89
	ld (ix+007h),000h		;5f8c
	ld (ix+000h),067h		;5f90
	jp L_58BD		;5f94
L_5F97:
	ld hl,05fd9h		;5f97
L_5F9A:
	ld (ix+01bh),h		;5f9a
	ld (ix+01ch),l		;5f9d
	ld (ix+000h),066h		;5fa0
	call L_5969		;5fa4
	ld (ix+004h),000h		;5fa7
	ld (ix+029h),000h		;5fab
	ld (ix+020h),005h		;5faf
	ld (ix+008h),000h		;5fb3
	ld (ix+019h),001h		;5fb7
	set 7,(ix+007h)		;5fbb
	ret			;5fbf
L_5FC0:
	ld hl,05fe2h		;5fc0
	jr L_5F9A		;5fc3
L_5FC5:
	ld hl,05febh		;5fc5
	jr L_5F9A		;5fc8
L_5FCA:
	ld hl,05ff4h		;5fca
	jr L_5F9A		;5fcd
L_5FCF:
	ld hl,05ffdh		;5fcf
	jr L_5F9A		;5fd2
L_5FD4:
	ld hl,06006h		;5fd4
	jr L_5F9A		;5fd7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5fd9..0x600f  (54 bytes)
DATA_5FD9:
	defb 085h,084h,088h,087h,086h,020h,085h,084h,089h,085h,084h,08bh,087h,086h,020h,088h	; 5fd9  ..... ........ .
	defb 080h,081h,085h,084h,085h,087h,086h,087h,085h,084h,085h,085h,084h,085h,087h,086h	; 5fe9  ................
	defb 087h,081h,080h,081h,085h,084h,085h,087h,086h,087h,088h,080h,081h,085h,084h,088h	; 5ff9  ................
	defb 087h,086h,020h,088h,080h,081h	; 6009

; ======================================================================
; CODIGO 0x600f..0x6097  (136 bytes)
; ======================================================================


L_600F:
	call L_58BD		;600f
	jp L_5736		;6012
L_6015:
	bit 7,(ix+007h)		;6015
	jr z,L_6057		;6019
	call L_5797		;601b
	jr c,L_6035		;601e
	ld a,r		;6020
	and 003h		;6022
	jr z,L_602B		;6024
	call L_57F6		;6026
	jr L_6035		;6029
L_602B:
	call L_4419		;602b
	ld a,h			;602e
	and 003h		;602f
	ld b,a			;6031
	call L_583C		;6032
L_6035:
	ld a,(ix+01bh)		;6035
	bit 0,a		;6038
	jp nz,L_58AD		;603a
	bit 1,a		;603d
	jr nz,L_604C		;603f
	ld (ix+012h),09bh		;6041
	ld (ix+013h),060h		;6045
	jp L_58AD		;6049
L_604C:
	ld (ix+012h),097h		;604c
	ld (ix+013h),060h		;6050
	jp L_58AD		;6054
L_6057:
	ld bc,00103h		;6057
	ld de,00108h		;605a
L_605D:
	call L_595C		;605d
	ld (ix+000h),004h		;6060
	ld (ix+003h),080h		;6064
	ld (ix+012h),097h		;6068
	ld (ix+013h),060h		;606c
	xor a			;6070
	ld (ix+010h),a		;6071
	ld (ix+00ah),a		;6074
	ld (ix+00ch),a		;6077
	ld (ix+011h),004h		;607a
	ld (ix+009h),001h		;607e
	ld (ix+00eh),001h		;6082
	ld (ix+00fh),008h		;6086
	ld (ix+01ch),001h		;608a
	ld (ix+029h),002h		;608e
	set 7,(ix+007h)		;6092
	ret			;6096

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6097..0x609f  (8 bytes)
DATA_6097:
	defb 080h,000h,088h,000h,0a0h,000h,0a8h,000h	; 6097  ........

; ======================================================================
; CODIGO 0x609f..0x610e  (111 bytes)
; ======================================================================


L_609F:
	bit 7,(ix+007h)		;609f
	jr z,L_60CE		;60a3
	dec (ix+01dh)		;60a5
	jr nz,L_60B3		;60a8
	ld (ix+01dh),080h		;60aa
	ld a,016h		;60ae
	call L_575A		;60b0
L_60B3:
	ld c,00fh		;60b3
	ld a,r		;60b5
	and 003h		;60b7
	jr nz,L_60C8		;60b9
	call L_4419		;60bb
	ld a,l			;60be
	and 003h		;60bf
	ld b,a			;60c1
	call L_583C		;60c2
	jp L_58AD		;60c5
L_60C8:
	call L_57F6		;60c8
	jp L_58AD		;60cb
L_60CE:
	ld bc,03263h		;60ce
	ld de,03208h		;60d1
	call L_595C		;60d4
	ld (ix+003h),080h		;60d7
	ld (ix+012h),00eh		;60db
	ld (ix+013h),061h		;60df
	xor a			;60e3
	ld (ix+010h),a		;60e4
	ld (ix+00ah),a		;60e7
	ld (ix+00ch),a		;60ea
	ld (ix+011h),004h		;60ed
	ld (ix+009h),001h		;60f1
	ld (ix+00eh),001h		;60f5
	ld (ix+00fh),010h		;60f9
	ld (ix+01ch),001h		;60fd
	ld (ix+01dh),080h		;6101
	ld (ix+029h),000h		;6105
	set 7,(ix+007h)		;6109
	ret			;610d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x610e..0x6112  (4 bytes)
DATA_610E:
	defb 080h,000h,088h,000h	; 610e

; ======================================================================
; CODIGO 0x6112..0x6177  (101 bytes)
; ======================================================================


L_6112:
	bit 7,(ix+007h)		;6112
	jr z,L_6127		;6116
	ld a,(0d001h)		;6118
	ld (ix+014h),a		;611b
	ld a,(0d002h)		;611e
	ld (ix+015h),a		;6121
	jp L_58AD		;6124
L_6127:
	ld bc,00102h		;6127
	ld de,00304h		;612a
L_612D:
	call L_595C		;612d
	ld (ix+000h),007h		;6130
	ld (ix+003h),080h		;6134
	ld (ix+012h),077h		;6138
	ld (ix+013h),061h		;613c
	xor a			;6140
	ld (ix+010h),a		;6141
	ld (ix+00ah),a		;6144
	ld (ix+00ch),a		;6147
	ld (ix+011h),004h		;614a
	ld (ix+009h),001h		;614e
	ld (ix+00eh),001h		;6152
	ld (ix+00fh),008h		;6156
	ld a,008h		;615a
	ld (ix+016h),a		;615c
	ld (ix+017h),a		;615f
	ld (ix+01ch),001h		;6162
	ld (ix+029h),003h		;6166
	set 7,(ix+007h)		;616a
	set 3,(ix+008h)		;616e
	set 4,(ix+008h)		;6172
	ret			;6176

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6177..0x617b  (4 bytes)
DATA_6177:
	defb 080h,000h,088h,000h	; 6177

; ======================================================================
; CODIGO 0x617b..0x6282  (263 bytes)
; ======================================================================


L_617B:
	bit 7,(ix+007h)		;617b
	jr z,L_61E7		;617f
	dec (ix+01bh)		;6181
	jr nz,L_61A5		;6184
	ld (ix+01eh),004h		;6186
	ld e,00ch		;618a
	ld (ix+01dh),e		;618c
	call L_5550		;618f
	set 0,(ix+008h)		;6192
	set 1,(ix+008h)		;6196
	ld a,(ix+01ch)		;619a
	add a,008h		;619d
	ld (ix+003h),a		;619f
	jp L_58AD		;61a2
L_61A5:
	bit 7,(ix+01bh)		;61a5
	jp z,L_58AD		;61a9
	dec (ix+01eh)		;61ac
	jp nz,L_58AD		;61af
	ld a,(ix+01dh)		;61b2
	cp 004h		;61b5
	jr nz,L_61C8		;61b7
	ld (ix+01bh),010h		;61b9
	res 0,(ix+008h)		;61bd
	res 1,(ix+008h)		;61c1
	jp L_58AD		;61c5
L_61C8:
	ld b,a			;61c8
	and 007h		;61c9
	jr nz,L_61D3		;61cb
	ld a,(ix+01ch)		;61cd
	ld (ix+003h),a		;61d0
L_61D3:
	ld (ix+01eh),004h		;61d3
	ld a,b			;61d7
	add a,(ix+01fh)		;61d8
	and 00fh		;61db
	ld (ix+01dh),a		;61dd
	ld e,a			;61e0
	call L_5550		;61e1
	jp L_58AD		;61e4
L_61E7:
	ld bc,00204h		;61e7
	ld de,00203h		;61ea
L_61ED:
	call L_595C		;61ed
	ld (ix+000h),008h		;61f0
	ld a,(ix+008h)		;61f4
	and 0f8h		;61f7
	ld (ix+008h),a		;61f9
	xor a			;61fc
	ld (ix+00ah),a		;61fd
	ld (ix+01bh),010h		;6200
	ld a,r		;6204
	and 002h		;6206
	dec a			;6208
	ld (ix+01fh),a		;6209
	inc a			;620c
	add a,a			;620d
	add a,a			;620e
	add a,a			;620f
	add a,a			;6210
	add a,080h		;6211
	ld (ix+01ch),a		;6213
	ld (ix+003h),a		;6216
	ld (ix+009h),002h		;6219
	ld (ix+029h),002h		;621d
	set 7,(ix+007h)		;6221
	ret			;6225
L_6226:
	bit 7,(ix+007h)		;6226
	jr z,L_622F		;622a
	jp L_58AD		;622c
L_622F:
	ld bc,00104h		;622f
	ld de,0020bh		;6232
L_6235:
	call L_595C		;6235
	ld (ix+000h),009h		;6238
	xor a			;623c
	ld (ix+010h),a		;623d
	ld (ix+011h),004h		;6240
	ld (ix+009h),002h		;6244
	ld (ix+00eh),001h		;6248
	ld (ix+00fh),008h		;624c
	ld (ix+029h),003h		;6250
	set 7,(ix+007h)		;6254
	call L_5499		;6258
	ld a,e			;625b
	add a,004h		;625c
	and 00fh		;625e
	cp 008h		;6260
	jr c,L_6273		;6262
	ld (ix+003h),080h		;6264
	ld (ix+012h),082h		;6268
	ld (ix+013h),062h		;626c
	jp L_5550		;6270
L_6273:
	ld (ix+003h),0a0h		;6273
	ld (ix+012h),086h		;6277
	ld (ix+013h),062h		;627b
	jp L_5550		;627f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6282..0x628a  (8 bytes)
DATA_6282:
	defb 080h,000h,088h,000h,0a0h,000h,0a8h,000h	; 6282  ........

; ======================================================================
; CODIGO 0x628a..0x6311  (135 bytes)
; ======================================================================


L_628A:
	bit 7,(ix+007h)		;628a
	jr z,L_62CB		;628e
	dec (ix+01dh)		;6290
	jr nz,L_629A		;6293
	ld a,017h		;6295
	call L_575A		;6297
L_629A:
	call L_5797		;629a
	jr c,L_62C8		;629d
	ld a,c			;629f
	add a,a			;62a0
	add a,a			;62a1
	add a,a			;62a2
	add a,a			;62a3
	or c			;62a4
	jp z,L_62C8		;62a5
	ld c,a			;62a8
	ld a,r		;62a9
	and 003h		;62ab
	ld b,a			;62ad
	ld a,c			;62ae
	ld c,b			;62af
	inc b			;62b0
	rlca			;62b1
L_62B2:
	rrca			;62b2
	djnz L_62B2		;62b3
	ld b,003h		;62b5
L_62B7:
	rrca			;62b7
	jr z,L_62BD		;62b8
	inc c			;62ba
	djnz L_62B7		;62bb
L_62BD:
	ld a,c			;62bd
	and 003h		;62be
	add a,a			;62c0
	add a,a			;62c1
	ld e,a			;62c2
	call L_5550		;62c3
	jr L_62C8		;62c6
L_62C8:
	jp L_58AD		;62c8
L_62CB:
	ld bc,00407h		;62cb
	ld de,00507h		;62ce
L_62D1:
	call L_595C		;62d1
	ld (ix+000h),00ah		;62d4
	ld (ix+003h),080h		;62d8
	ld (ix+012h),011h		;62dc
	ld (ix+013h),063h		;62e0
	xor a			;62e4
	ld (ix+010h),a		;62e5
	ld (ix+00ah),a		;62e8
	ld (ix+00dh),a		;62eb
	ld (ix+00ch),a		;62ee
	ld (ix+00bh),a		;62f1
	ld (ix+011h),004h		;62f4
	ld (ix+009h),001h		;62f8
	ld (ix+00eh),001h		;62fc
	ld (ix+00fh),008h		;6300
	ld (ix+01dh),000h		;6304
	ld (ix+029h),008h		;6308
	set 7,(ix+007h)		;630c
	ret			;6310

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6311..0x6315  (4 bytes)
DATA_6311:
	defb 080h,000h,088h,000h	; 6311

; ======================================================================
; CODIGO 0x6315..0x6385  (112 bytes)
; ======================================================================


L_6315:
	bit 7,(ix+007h)		;6315
	jr z,L_6345		;6319
	call L_5797		;631b
	jr c,L_6323		;631e
	call L_57F6		;6320
L_6323:
	ld a,(ix+01bh)		;6323
	bit 0,a		;6326
	jp nz,L_58AD		;6328
	bit 1,a		;632b
	jr nz,L_633A		;632d
	ld (ix+012h),089h		;632f
	ld (ix+013h),063h		;6333
	jp L_58AD		;6337
L_633A:
	ld (ix+012h),085h		;633a
	ld (ix+013h),063h		;633e
	jp L_58AD		;6342
L_6345:
	ld bc,00705h		;6345
	ld de,00503h		;6348
L_634B:
	call L_595C		;634b
	ld (ix+000h),00bh		;634e
	ld (ix+003h),080h		;6352
	ld (ix+012h),085h		;6356
	ld (ix+013h),063h		;635a
	xor a			;635e
	ld (ix+010h),a		;635f
	ld (ix+00ah),a		;6362
	ld (ix+00ch),a		;6365
	ld (ix+011h),004h		;6368
	ld (ix+009h),001h		;636c
	ld (ix+00eh),001h		;6370
	ld (ix+00fh),00ch		;6374
	ld (ix+01ch),001h		;6378
	ld (ix+029h),009h		;637c
	set 7,(ix+007h)		;6380
	ret			;6384

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6385..0x638d  (8 bytes)
DATA_6385:
	defb 080h,000h,088h,000h,0a0h,000h,0a8h,000h	; 6385  ........

; ======================================================================
; CODIGO 0x638d..0x642c  (159 bytes)
; ======================================================================


L_638D:
	bit 7,(ix+007h)		;638d
	jr z,L_63E8		;6391
	call L_5797		;6393
	jr c,L_639B		;6396
	call L_57F6		;6398
L_639B:
	ld a,(ix+01bh)		;639b
	bit 0,a		;639e
	jr nz,L_63B8		;63a0
	bit 1,a		;63a2
	jr nz,L_63B0		;63a4
	ld (ix+012h),030h		;63a6
	ld (ix+013h),064h		;63aa
	jr L_63B8		;63ae
L_63B0:
	ld (ix+012h),02ch		;63b0
	ld (ix+013h),064h		;63b4
L_63B8:
	dec (ix+01dh)		;63b8
	jr z,L_63C6		;63bb
	bit 7,(ix+01dh)		;63bd
	jr nz,L_63D1		;63c1
	jp L_58AD		;63c3
L_63C6:
	ld a,(ix+008h)		;63c6
	and 0f8h		;63c9
	ld (ix+008h),a		;63cb
	jp L_58AD		;63ce
L_63D1:
	ld a,(ix+01dh)		;63d1
	cp 0e0h		;63d4
	jp nc,L_58AD		;63d6
	ld (ix+01dh),040h		;63d9
	ld a,(ix+008h)		;63dd
	or 007h		;63e0
	ld (ix+008h),a		;63e2
	jp L_58AD		;63e5
L_63E8:
	ld bc,0070ah		;63e8
	ld de,00505h		;63eb
L_63EE:
	call L_595C		;63ee
	ld (ix+000h),00ch		;63f1
	ld (ix+003h),080h		;63f5
	ld (ix+012h),02ch		;63f9
	ld (ix+013h),064h		;63fd
	xor a			;6401
	ld (ix+010h),a		;6402
	ld (ix+00ah),a		;6405
	ld (ix+00ch),a		;6408
	ld (ix+011h),004h		;640b
	ld (ix+009h),001h		;640f
	ld (ix+00eh),001h		;6413
	ld (ix+00fh),006h		;6417
	ld (ix+01ch),001h		;641b
	ld (ix+01dh),040h		;641f
	ld (ix+029h),003h		;6423
	set 7,(ix+007h)		;6427
	ret			;642b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x642c..0x6434  (8 bytes)
DATA_642C:
	defb 080h,000h,088h,000h,0a0h,000h,0a8h,000h	; 642c  ........

; ======================================================================
; CODIGO 0x6434..0x64ce  (154 bytes)
; ======================================================================


L_6434:
	bit 7,(ix+007h)		;6434
	jr z,L_648E		;6438
	call L_5797		;643a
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
	call L_57F6		;645d
	jr L_646C		;6460
L_6462:
	call L_4419		;6462
	ld a,h			;6465
	and 003h		;6466
	ld b,a			;6468
	call L_583C		;6469
L_646C:
	ld a,(ix+01bh)		;646c
	bit 0,a		;646f
	jp nz,L_58AD		;6471
	bit 1,a		;6474
	jr nz,L_6483		;6476
	ld (ix+012h),0d2h		;6478
	ld (ix+013h),064h		;647c
	jp L_58AD		;6480
L_6483:
	ld (ix+012h),0ceh		;6483
	ld (ix+013h),064h		;6487
	jp L_58AD		;648b
L_648E:
	ld bc,0020ah		;648e
	ld de,0040eh		;6491
L_6494:
	call L_595C		;6494
	ld (ix+000h),00dh		;6497
	ld (ix+003h),080h		;649b
	ld (ix+012h),0ceh		;649f
	ld (ix+013h),064h		;64a3
	xor a			;64a7
	ld (ix+010h),a		;64a8
	ld (ix+00ah),a		;64ab
	ld (ix+00ch),a		;64ae
	ld (ix+011h),004h		;64b1
	ld (ix+009h),002h		;64b5
	ld (ix+00eh),001h		;64b9
	ld (ix+00fh),007h		;64bd
	ld (ix+01ch),001h		;64c1
	ld (ix+029h),00ah		;64c5
	set 7,(ix+007h)		;64c9
	ret			;64cd

; ----------------------------------------------------------------------
; DATOS sin identificar  0x64ce..0x64d6  (8 bytes)
DATA_64CE:
	defb 080h,000h,088h,000h,0a0h,000h,0a8h,000h	; 64ce  ........

; ======================================================================
; CODIGO 0x64d6..0x6560  (138 bytes)
; ======================================================================


L_64D6:
	bit 7,(ix+007h)		;64d6
	jp z,L_6568		;64da
	call L_5797		;64dd
	jr c,L_64F7		;64e0
	ld a,r		;64e2
	and 003h		;64e4
	jr nz,L_64ED		;64e6
	call L_57F6		;64e8
	jr L_64F7		;64eb
L_64ED:
	call L_4419		;64ed
	ld a,h			;64f0
	and 003h		;64f1
	ld b,a			;64f3
	call L_583C		;64f4
L_64F7:
	ld a,(ix+01bh)		;64f7
	call L_6551		;64fa
	ld (ix+012h),l		;64fd
	ld (ix+013h),h		;6500
	dec (ix+01dh)		;6503
	jr z,L_6511		;6506
	bit 7,(ix+01dh)		;6508
	jr nz,L_652F		;650c
	jp L_58AD		;650e
L_6511:
	ld a,(ix+008h)		;6511
	and 0f8h		;6514
	ld (ix+008h),a		;6516
	call L_5499		;6519
	ld a,e			;651c
	add a,002h		;651d
	rrca			;651f
	and 006h		;6520
	ld (ix+01eh),a		;6522
	call L_6552		;6525
	ld a,(hl)			;6528
	ld (ix+003h),a		;6529
	jp L_58AD		;652c
L_652F:
	ld a,(ix+01dh)		;652f
	cp 080h		;6532
	jr nz,L_6541		;6534
	ld a,(ix+008h)		;6536
	or 007h		;6539
	ld (ix+008h),a		;653b
	jp L_58AD		;653e
L_6541:
	cp 0c0h		;6541
	jp nz,L_58AD		;6543
	ld a,(ix+01eh)		;6546
	srl a		;6549
	ld c,a			;654b
	ld a,018h		;654c
	jp L_5778		;654e
L_6551:
	add a,a			;6551
L_6552:
	and 006h		;6552
	ld hl,06560h		;6554
	ld e,a			;6557
	ld d,000h		;6558
	add hl,de			;655a
	ld a,(hl)			;655b
	inc hl			;655c
	ld h,(hl)			;655d
	ld l,a			;655e
	ret			;655f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6560..0x6568  (8 bytes)
DATA_6560:
	defb 0b0h,065h,0b4h,065h,0ach,065h,0b8h,065h	; 6560  .e.e.e.e

; ======================================================================
; CODIGO 0x6568..0x65ac  (68 bytes)
; ======================================================================


L_6568:
	ld bc,0030ah		;6568
	ld de,00605h		;656b
L_656E:
	call L_595C		;656e
	ld (ix+000h),00eh		;6571
	ld (ix+003h),080h		;6575
	ld (ix+012h),0b4h		;6579
	ld (ix+013h),065h		;657d
	xor a			;6581
	ld (ix+010h),a		;6582
	ld (ix+00ah),a		;6585
	ld (ix+00ch),a		;6588
	ld (ix+011h),004h		;658b
	ld (ix+009h),002h		;658f
	ld (ix+00eh),001h		;6593
	ld (ix+00fh),006h		;6597
	ld (ix+01ch),001h		;659b
	ld (ix+01dh),070h		;659f
	ld (ix+029h),00ah		;65a3
	set 7,(ix+007h)		;65a7
	ret			;65ab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x65ac..0x65bc  (16 bytes)
DATA_65AC:
	defb 080h,000h,088h,000h,0a0h,000h,0a8h,000h,090h,000h,0b0h,000h,098h,000h,0b8h,000h	; 65ac  ................

; ======================================================================
; CODIGO 0x65bc..0x6661  (165 bytes)
; ======================================================================


L_65BC:
	bit 7,(ix+007h)		;65bc
	jr z,L_661B		;65c0
	dec (ix+01dh)		;65c2
	jr nz,L_65CC		;65c5
	ld a,019h		;65c7
	call L_575A		;65c9
L_65CC:
	call L_5797		;65cc
	jr c,L_65F9		;65cf
	ld a,r		;65d1
	and 001h		;65d3
	jr z,L_65E2		;65d5
	call L_57F6		;65d7
	ld (ix+009h),002h		;65da
	ld a,004h		;65de
	jr L_65F2		;65e0
L_65E2:
	call L_4419		;65e2
	ld a,h			;65e5
	and 003h		;65e6
	ld b,a			;65e8
	ld (ix+009h),001h		;65e9
	call L_583C		;65ed
	ld a,008h		;65f0
L_65F2:
	ld (ix+00eh),001h		;65f2
	ld (ix+00fh),a		;65f6
L_65F9:
	ld a,(ix+01bh)		;65f9
	bit 0,a		;65fc
	jp nz,L_58AD		;65fe
	bit 1,a		;6601
	jr nz,L_6610		;6603
	ld (ix+012h),065h		;6605
	ld (ix+013h),066h		;6609
	jp L_58AD		;660d
L_6610:
	ld (ix+012h),061h		;6610
	ld (ix+013h),066h		;6614
	jp L_58AD		;6618
L_661B:
	ld bc,0030fh		;661b
	ld de,0070dh		;661e
L_6621:
	call L_595C		;6621
	ld (ix+000h),00fh		;6624
	ld (ix+003h),080h		;6628
	ld (ix+012h),061h		;662c
	ld (ix+013h),066h		;6630
	xor a			;6634
	ld (ix+010h),a		;6635
	ld (ix+00ah),a		;6638
	ld (ix+00ch),a		;663b
	ld (ix+011h),004h		;663e
	ld (ix+009h),001h		;6642
	ld a,008h		;6646
	ld (ix+00eh),008h		;6648
	ld (ix+00fh),008h		;664c
	ld (ix+01ch),001h		;6650
	ld (ix+01dh),000h		;6654
	ld (ix+029h),00ah		;6658
	set 7,(ix+007h)		;665c
	ret			;6660

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6661..0x6669  (8 bytes)
DATA_6661:
	defb 080h,000h,088h,000h,0a0h,000h,0a8h,000h	; 6661  ........

; ======================================================================
; CODIGO 0x6669..0x671c  (179 bytes)
; ======================================================================


L_6669:
	bit 7,(ix+007h)		;6669
	jr z,L_66C8		;666d
	dec (ix+01eh)		;666f
	jr nz,L_6679		;6672
	ld a,014h		;6674
	call L_575A		;6676
L_6679:
	dec (ix+01ch)		;6679
	jr nz,L_66C5		;667c
	call L_5499		;667e
	ld a,e			;6681
	add a,008h		;6682
	and 00fh		;6684
	ld b,a			;6686
	ld a,(ix+01dh)		;6687
	add a,(ix+01bh)		;668a
	and 00fh		;668d
	ld (ix+01dh),a		;668f
	sub b			;6692
	jr nc,L_6697		;6693
	neg		;6695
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
	ld (ix+012h),01ch		;66b0
	ld (ix+013h),067h		;66b4
	jr L_66C2		;66b8
L_66BA:
	ld (ix+012h),020h		;66ba
	ld (ix+013h),067h		;66be
L_66C2:
	call L_5550		;66c2
L_66C5:
	jp L_58AD		;66c5
L_66C8:
	ld bc,00105h		;66c8
	ld de,0050ah		;66cb
L_66CE:
	call L_595C		;66ce
	ld (ix+000h),010h		;66d1
	ld (ix+003h),080h		;66d5
	ld (ix+012h),01ch		;66d9
	ld (ix+013h),067h		;66dd
	xor a			;66e1
	ld (ix+010h),a		;66e2
	ld (ix+00ah),a		;66e5
	ld (ix+00ch),a		;66e8
	ld (ix+011h),004h		;66eb
	ld (ix+009h),002h		;66ef
	ld a,008h		;66f3
	ld (ix+00eh),001h		;66f5
	ld (ix+00fh),001h		;66f9
	ld a,r		;66fd
	and 002h		;66ff
	dec a			;6701
	ld (ix+01bh),a		;6702
	ld (ix+01ch),001h		;6705
	call L_5499		;6709
	ld (ix+01dh),e		;670c
	ld (ix+01eh),000h		;670f
	ld (ix+029h),006h		;6713
	set 7,(ix+007h)		;6717
	ret			;671b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x671c..0x6724  (8 bytes)
DATA_671C:
	defb 080h,000h,088h,000h,0a0h,000h,0a8h,000h	; 671c  ........

; ======================================================================
; CODIGO 0x6724..0x6775  (81 bytes)
; ======================================================================


L_6724:
	bit 7,(ix+007h)		;6724
	jr z,$+85		;6728
	dec (ix+01dh)		;672a
	jr nz,L_6737		;672d
	ld c,(ix+01bh)		;672f
	ld a,01bh		;6732
	call L_5778		;6734
L_6737:
	call L_5797		;6737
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
	call L_4419		;6754
	ld a,h			;6757
	and 003h		;6758
	ld b,a			;675a
	call L_583C		;675b
L_675E:
	ld a,(ix+01bh)		;675e
	add a,a			;6761
	ld e,a			;6762
	ld d,000h		;6763
	ld hl,06775h		;6765
	add hl,de			;6768
	ld a,(hl)			;6769
	ld (ix+012h),a		;676a
	inc hl			;676d
	ld a,(hl)			;676e
	ld (ix+013h),a		;676f
	jp L_58AD		;6772

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6775..0x677d  (8 bytes)
DATA_6775:
	defb 0bdh,067h,0c1h,067h,0b9h,067h,0c5h,067h	; 6775  .g.g.g.g

; ======================================================================
; CODIGO 0x677d..0x67b9  (60 bytes)
; ======================================================================


L_677D:
	ld bc,01428h		;677d
	ld de,02805h		;6780
	call L_595C		;6783
	ld (ix+003h),080h		;6786
	ld (ix+012h),0b9h		;678a
	ld (ix+013h),067h		;678e
	xor a			;6792
	ld (ix+010h),a		;6793
	ld (ix+00ah),a		;6796
	ld (ix+00ch),a		;6799
	ld (ix+011h),004h		;679c
	ld (ix+009h),002h		;67a0
	ld (ix+00eh),001h		;67a4
	ld (ix+00fh),007h		;67a8
	ld (ix+01ch),001h		;67ac
	ld (ix+029h),002h		;67b0
	set 7,(ix+007h)		;67b4
	ret			;67b8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x67b9..0x67c9  (16 bytes)
DATA_67B9:
	defb 080h,000h,088h,000h,0a0h,000h,0a8h,000h,090h,000h,0b0h,000h,098h,000h,0b8h,000h	; 67b9  ................

; ======================================================================
; CODIGO 0x67c9..0x685c  (147 bytes)
; ======================================================================


L_67C9:
	bit 7,(ix+007h)		;67c9
	jr z,L_681A		;67cd
	call L_5797		;67cf
	jr c,L_67F8		;67d2
	ld a,(0d001h)		;67d4
	sub (ix+001h)		;67d7
	add a,008h		;67da
	cp 010h		;67dc
	jr c,L_67E8		;67de
	ld (ix+009h),001h		;67e0
	ld a,008h		;67e4
	jr L_67EE		;67e6
L_67E8:
	ld (ix+009h),002h		;67e8
	ld a,004h		;67ec
L_67EE:
	ld (ix+00eh),001h		;67ee
	ld (ix+00fh),a		;67f2
	call L_57F6		;67f5
L_67F8:
	ld a,(ix+01bh)		;67f8
	bit 0,a		;67fb
	jp nz,L_58AD		;67fd
	bit 1,a		;6800
	jr nz,L_680F		;6802
	ld (ix+012h),060h		;6804
	ld (ix+013h),068h		;6808
	jp L_58AD		;680c
L_680F:
	ld (ix+012h),05ch		;680f
	ld (ix+013h),068h		;6813
	jp L_58AD		;6817
L_681A:
	ld bc,00108h		;681a
	ld de,00306h		;681d
L_6820:
	call L_595C		;6820
	ld (ix+000h),012h		;6823
	ld (ix+003h),080h		;6827
	ld (ix+012h),05ch		;682b
	ld (ix+013h),068h		;682f
	xor a			;6833
	ld (ix+010h),a		;6834
	ld (ix+00ah),a		;6837
	ld (ix+00ch),a		;683a
	ld (ix+011h),004h		;683d
	ld (ix+009h),001h		;6841
	ld a,008h		;6845
	ld (ix+00eh),008h		;6847
	ld (ix+00fh),008h		;684b
	ld (ix+01ch),001h		;684f
	ld (ix+029h),00bh		;6853
	set 7,(ix+007h)		;6857
	ret			;685b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x685c..0x6864  (8 bytes)
DATA_685C:
	defb 080h,000h,088h,000h,0a0h,000h,0a8h,000h	; 685c  ........

; ======================================================================
; CODIGO 0x6864..0x692f  (203 bytes)
; ======================================================================


L_6864:
	bit 7,(ix+007h)		;6864
	jr z,L_68DF		;6868
	ld a,(ix+01eh)		;686a
	or a			;686d
	jr z,L_688D		;686e
	dec (ix+01eh)		;6870
	jr z,L_6887		;6873
	ld a,(ix+01eh)		;6875
	cp 050h		;6878
	jp nz,L_58AD		;687a
	ld c,(ix+01bh)		;687d
	ld a,01ah		;6880
	call L_5778		;6882
	jr L_688D		;6885
L_6887:
	ld (ix+008h),01fh		;6887
	jr L_689D		;688b
L_688D:
	dec (ix+01dh)		;688d
	jr nz,L_689D		;6890
	ld (ix+01eh),060h		;6892
	ld (ix+008h),000h		;6896
	jp L_58AD		;689a
L_689D:
	dec (ix+01ch)		;689d
	jr nz,L_68B9		;68a0
	ld (ix+01ch),080h		;68a2
	call L_4419		;68a6
	ld a,h			;68a9
	and 03fh		;68aa
	add a,050h		;68ac
	ld (ix+014h),a		;68ae
	ld a,l			;68b1
	and 03fh		;68b2
	add a,040h		;68b4
	ld (ix+015h),a		;68b6
L_68B9:
	ld a,(0d001h)		;68b9
	cp (ix+001h)		;68bc
	jr c,L_68D0		;68bf
	ld (ix+012h),02fh		;68c1
	ld (ix+013h),069h		;68c5
	ld (ix+01bh),001h		;68c9
	jp L_58AD		;68cd
L_68D0:
	ld (ix+012h),033h		;68d0
	ld (ix+013h),069h		;68d4
	ld (ix+01bh),003h		;68d8
	jp L_58AD		;68dc
L_68DF:
	ld bc,00209h		;68df
	ld de,00507h		;68e2
L_68E5:
	call L_595C		;68e5
	ld (ix+000h),013h		;68e8
	ld (ix+003h),080h		;68ec
	ld (ix+012h),02fh		;68f0
	ld (ix+013h),069h		;68f4
	xor a			;68f8
	ld (ix+010h),a		;68f9
	ld (ix+00ah),a		;68fc
	ld (ix+00ch),a		;68ff
	ld (ix+011h),004h		;6902
	ld (ix+009h),001h		;6906
	ld (ix+00eh),001h		;690a
	ld (ix+00fh),008h		;690e
	ld a,008h		;6912
	ld (ix+016h),a		;6914
	ld (ix+017h),a		;6917
	ld (ix+01ch),001h		;691a
	ld (ix+01dh),0c0h		;691e
	ld (ix+029h),00bh		;6922
	set 7,(ix+007h)		;6926
	ld (ix+008h),01fh		;692a
	ret			;692e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x692f..0x6937  (8 bytes)
DATA_692F:
	defb 080h,000h,088h,000h,090h,000h,098h,000h	; 692f  ........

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
	bit 7,(ix+007h)		;69fd
	jr z,L_6A22		;6a01
	ld a,(0d002h)		;6a03
	ld (ix+015h),a		;6a06
	ld a,(0d001h)		;6a09
	ld (ix+014h),a		;6a0c
	cp (ix+001h)		;6a0f
	jr c,L_6A1B		;6a12
	ld (ix+016h),008h		;6a14
	jp L_58AD		;6a18
L_6A1B:
	ld (ix+016h),018h		;6a1b
	jp L_58AD		;6a1f
L_6A22:
	call L_4419		;6a22
	ld a,h			;6a25
	and 07fh		;6a26
	add a,020h		;6a28
	ld (ix+002h),a		;6a2a
	ld a,001h		;6a2d
	ld (ix+001h),a		;6a2f
	ld (ix+00ah),a		;6a32
	ld (ix+00ch),a		;6a35
	ld (ix+017h),010h		;6a38
	ld (ix+012h),075h		;6a3c
	ld (ix+013h),06ah		;6a40
	ld (ix+010h),000h		;6a44
	ld (ix+011h),004h		;6a48
	ld (ix+00eh),001h		;6a4c
	ld (ix+00fh),008h		;6a50
	ld (ix+008h),01fh		;6a54
	ld (ix+009h),001h		;6a58
	ld (ix+019h),002h		;6a5c
	ld (ix+029h),002h		;6a60
	ld (ix+020h),002h		;6a64
	ld (ix+021h),008h		;6a68
	ld (ix+023h),002h		;6a6c
	set 7,(ix+007h)		;6a70
	ret			;6a74

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6a75..0x6a79  (4 bytes)
DATA_6A75:
	defb 080h,005h,088h,005h	; 6a75

; ======================================================================
; CODIGO 0x6a79..0x6add  (100 bytes)
; ======================================================================


L_6A79:
	bit 7,(ix+007h)		;6a79
	jr z,L_6A82		;6a7d
	jp L_58AD		;6a7f
L_6A82:
	call L_4419		;6a82
	ld a,h			;6a85
	and 07fh		;6a86
	add a,020h		;6a88
	ld (ix+002h),a		;6a8a
	ld a,l			;6a8d
	and 040h		;6a8e
	add a,040h		;6a90
	ld (ix+015h),a		;6a92
	xor a			;6a95
	ld (ix+00ch),a		;6a96
	ld (ix+001h),a		;6a99
	inc a			;6a9c
	ld (ix+00ah),a		;6a9d
	ld (ix+017h),01ch		;6aa0
	ld (ix+012h),0ddh		;6aa4
	ld (ix+013h),06ah		;6aa8
	ld (ix+010h),000h		;6aac
	ld (ix+011h),004h		;6ab0
	ld (ix+00eh),001h		;6ab4
	ld (ix+00fh),008h		;6ab8
	ld (ix+008h),017h		;6abc
	ld (ix+009h),001h		;6ac0
	ld (ix+019h),002h		;6ac4
	ld (ix+029h),002h		;6ac8
	ld (ix+020h),001h		;6acc
	ld (ix+021h),006h		;6ad0
	ld (ix+023h),002h		;6ad4
	set 7,(ix+007h)		;6ad8
	ret			;6adc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6add..0x6ae1  (4 bytes)
DATA_6ADD:
	defb 090h,007h,098h,007h	; 6add

; ======================================================================
; CODIGO 0x6ae1..0x6b77  (150 bytes)
; ======================================================================


L_6AE1:
	bit 7,(ix+007h)		;6ae1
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
	call L_5550		;6b04
L_6B07:
	ld a,(ix+001h)		;6b07
	inc a			;6b0a
	ld (ix+001h),a		;6b0b
	jp L_58AD		;6b0e
L_6B11:
	call L_4419		;6b11
	ld a,h			;6b14
	and 040h		;6b15
	ld (ix+002h),a		;6b17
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
	ld a,(ix+002h)		;6b32
	add a,080h		;6b35
	ld (ix+002h),a		;6b37
L_6B3A:
	xor a			;6b3a
	ld (ix+001h),a		;6b3b
	ld (ix+012h),077h		;6b3e
	ld (ix+013h),06bh		;6b42
	ld (ix+010h),000h		;6b46
	ld (ix+011h),004h		;6b4a
	ld (ix+00eh),001h		;6b4e
	ld (ix+00fh),008h		;6b52
	ld (ix+008h),007h		;6b56
	ld (ix+009h),002h		;6b5a
	ld (ix+019h),002h		;6b5e
	ld (ix+029h),001h		;6b62
	ld (ix+020h),00ch		;6b66
	ld (ix+021h),008h		;6b6a
	ld (ix+023h),002h		;6b6e
	set 7,(ix+007h)		;6b72
	ret			;6b76

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6b77..0x6b7b  (4 bytes)
DATA_6B77:
	defb 0a0h,006h,0a8h,006h	; 6b77

; ======================================================================
; CODIGO 0x6b7b..0x6bed  (114 bytes)
; ======================================================================


L_6B7B:
	bit 7,(ix+007h)		;6b7b
	jr z,L_6B9E		;6b7f
	ld a,(0d002h)		;6b81
	cp (ix+002h)		;6b84
	jr c,L_6B93		;6b87
	ld (ix+00ch),000h		;6b89
	ld (ix+00dh),040h		;6b8d
	jr L_6B9B		;6b91
L_6B93:
	ld (ix+00ch),0ffh		;6b93
	ld (ix+00dh),0c0h		;6b97
L_6B9B:
	jp L_58AD		;6b9b
L_6B9E:
	call L_4419		;6b9e
	ld a,h			;6ba1
	and 07fh		;6ba2
	add a,020h		;6ba4
	ld (ix+002h),a		;6ba6
	xor a			;6ba9
	ld (ix+001h),a		;6baa
	ld (ix+012h),0edh		;6bad
	ld (ix+013h),06bh		;6bb1
	ld (ix+00bh),a		;6bb5
	ld (ix+00ah),001h		;6bb8
	ld (ix+010h),000h		;6bbc
	ld (ix+011h),004h		;6bc0
	ld (ix+00eh),001h		;6bc4
	ld (ix+00fh),008h		;6bc8
	ld (ix+008h),007h		;6bcc
	ld (ix+009h),001h		;6bd0
	ld (ix+019h),002h		;6bd4
	ld (ix+029h),000h		;6bd8
	ld (ix+020h),003h		;6bdc
	ld (ix+021h),009h		;6be0
	ld (ix+023h),002h		;6be4
	set 7,(ix+007h)		;6be8
	ret			;6bec

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6bed..0x6bf1  (4 bytes)
DATA_6BED:
	defb 0b0h,009h,0b8h,009h	; 6bed

; ======================================================================
; CODIGO 0x6bf1..0x6d40  (335 bytes)
; ======================================================================


L_6BF1:
	bit 7,(ix+007h)		;6bf1
	jp z,L_6CA9		;6bf5
	ld a,(ix+01bh)		;6bf8
	or a			;6bfb
	jr nz,L_6C0C		;6bfc
	bit 7,(ix+00ah)		;6bfe
	jr z,L_6C0C		;6c02
	ld (ix+014h),030h		;6c04
	ld (ix+01bh),001h		;6c08
L_6C0C:
	dec (ix+01fh)		;6c0c
	jr nz,L_6C1A		;6c0f
	ld (ix+01fh),040h		;6c11
	ld a,032h		;6c15
	call L_575A		;6c17
L_6C1A:
	ld a,(ix+022h)		;6c1a
	or a			;6c1d
	jr z,L_6C25		;6c1e
	dec (ix+022h)		;6c20
	jr L_6C31		;6c23
L_6C25:
	call L_539A		;6c25
	call L_6C31		;6c28
	call L_599D		;6c2b
	jp L_6C54		;6c2e
L_6C31:
	ld hl,(0e009h)		;6c31
	ld e,(ix+002h)		;6c34
	ld b,(ix+003h)		;6c37
	ld d,(ix+001h)		;6c3a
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
	ld (0e009h),hl		;6c50
	ret			;6c53
L_6C54:
	call L_58BD		;6c54
	ld (ix+007h),000h		;6c57
	ld (ix+000h),000h		;6c5b
	call L_6C85		;6c5f
	ld a,(ix+001h)		;6c62
	add a,010h		;6c65
	ld (ix+001h),a		;6c67
	call L_6C85		;6c6a
	ld a,(ix+002h)		;6c6d
	add a,010h		;6c70
	ld (ix+002h),a		;6c72
	call L_6C85		;6c75
	ld a,(ix+001h)		;6c78
	add a,0f0h		;6c7b
	ld (ix+001h),a		;6c7d
	ld a,037h		;6c80
	call L_4758		;6c82
L_6C85:
	ld b,002h		;6c85
L_6C87:
	push bc			;6c87
	call L_46DB		;6c88
	push hl			;6c8b
	pop iy		;6c8c
	ld (iy+000h),04ah		;6c8e
	ld a,r		;6c92
	and 00fh		;6c94
	ld (iy+01bh),a		;6c96
	ld a,(ix+001h)		;6c99
	ld (iy+001h),a		;6c9c
	ld a,(ix+002h)		;6c9f
	ld (iy+002h),a		;6ca2
	pop bc			;6ca5
	djnz L_6C87		;6ca6
	ret			;6ca8
L_6CA9:
	ld (ix+001h),0f0h		;6ca9
	call L_4419		;6cad
	ld a,l			;6cb0
	and 080h		;6cb1
	add a,010h		;6cb3
	ld (ix+002h),a		;6cb5
	ld (ix+01bh),000h		;6cb8
	ld (ix+01fh),000h		;6cbc
	ld (ix+008h),03fh		;6cc0
	ld (ix+010h),000h		;6cc4
	ld (ix+011h),004h		;6cc8
	ld (ix+00eh),001h		;6ccc
	ld (ix+00fh),008h		;6cd0
	ld (ix+012h),040h		;6cd4
	ld (ix+013h),06dh		;6cd8
	ld (ix+00ch),000h		;6cdc
	ld (ix+00ah),002h		;6ce0
	ld (ix+00ch),001h		;6ce4
	ld (ix+016h),008h		;6ce8
	ld (ix+017h),018h		;6cec
	ld (ix+014h),010h		;6cf0
	ld (ix+015h),050h		;6cf4
	ld (ix+009h),001h		;6cf8
	ld (ix+029h),004h		;6cfc
	ld bc,00a0ch		;6d00
	ld de,01e00h		;6d03
	call L_595C		;6d06
	set 7,(ix+007h)		;6d09
	ret			;6d0d
L_6D0E:
	ld (hl),d			;6d0e
	inc hl			;6d0f
	ld (hl),e			;6d10
	inc hl			;6d11
	ld (hl),b			;6d12
	inc hl			;6d13
	ld (hl),c			;6d14
	inc hl			;6d15
	ld (hl),d			;6d16
	inc hl			;6d17
	ld (hl),e			;6d18
	inc hl			;6d19
	ld a,b			;6d1a
	add a,004h		;6d1b
	ld (hl),a			;6d1d
	inc hl			;6d1e
	ld (hl),001h		;6d1f
	inc hl			;6d21
	ld (hl),d			;6d22
	inc hl			;6d23
	ld a,e			;6d24
	add a,010h		;6d25
	ld (hl),a			;6d27
	inc hl			;6d28
	ld a,b			;6d29
	add a,008h		;6d2a
	ld (hl),a			;6d2c
	inc hl			;6d2d
	ld (hl),c			;6d2e
	inc hl			;6d2f
	ld (hl),d			;6d30
	inc hl			;6d31
	ld a,e			;6d32
	add a,010h		;6d33
	ld (hl),a			;6d35
	inc hl			;6d36
	ld a,b			;6d37
	add a,00ch		;6d38
	ld (hl),a			;6d3a
	inc hl			;6d3b
	ld (hl),001h		;6d3c
	inc hl			;6d3e
	ret			;6d3f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6d40..0x6d44  (4 bytes)
DATA_6D40:
	defb 0c0h,005h,0e0h,005h	; 6d40

; ======================================================================
; CODIGO 0x6d44..0x6d81  (61 bytes)
; ======================================================================


L_6D44:
	bit 7,(ix+007h)		;6d44
	jp z,L_6E59		;6d48
	ld a,(ix+01bh)		;6d4b
	or a			;6d4e
	jr nz,L_6D5F		;6d4f
	bit 7,(ix+00ah)		;6d51
	jr z,L_6D5F		;6d55
	ld (ix+01bh),001h		;6d57
	ld (ix+014h),040h		;6d5b
L_6D5F:
	ld a,(ix+01ch)		;6d5f
	or a			;6d62
	jr z,$+44		;6d63
	dec a			;6d65
	ld (ix+01ch),a		;6d66
	and 007h		;6d69
	jr nz,$+36		;6d6b
	ld a,(ix+01dh)		;6d6d
	cp 007h		;6d70
	jr nc,$+29		;6d72
	inc (ix+01dh)		;6d74
	ld hl,06d8fh		;6d77
	push hl			;6d7a
	ld hl,06d81h		;6d7b
	jp L_43BE		;6d7e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6d81..0x6d8f  (14 bytes)
DATA_6D81:
	defb 01bh,06eh,026h,06eh,026h,06eh,026h,06eh,026h,06eh,026h,06eh,036h,06eh	; 6d81  .n&n&n&n&n&n6n

; ======================================================================
; CODIGO 0x6d8f..0x6efa  (363 bytes)
; ======================================================================


L_6D8F:
	dec (ix+01fh)		;6d8f
	jr nz,L_6D9D		;6d92
	ld (ix+01fh),040h		;6d94
	ld a,033h		;6d98
	call L_575A		;6d9a
L_6D9D:
	ld a,(ix+01fh)		;6d9d
	and 01fh		;6da0
	jr nz,L_6DA9		;6da2
	ld a,063h		;6da4
	call L_575A		;6da6
L_6DA9:
	ld a,(ix+01fh)		;6da9
	cp 038h		;6dac
	jr nz,L_6DB6		;6dae
	ld (ix+003h),044h		;6db0
	jr L_6DBE		;6db4
L_6DB6:
	cp 018h		;6db6
	jr nz,L_6DBE		;6db8
	ld (ix+003h),048h		;6dba
L_6DBE:
	ld a,(ix+022h)		;6dbe
	or a			;6dc1
	jr z,L_6DC8		;6dc2
	dec (ix+022h)		;6dc4
	ret			;6dc7
L_6DC8:
	call L_539A		;6dc8
	call L_6DD4		;6dcb
	call L_599D		;6dce
	jp L_6E41		;6dd1
L_6DD4:
	ld hl,0edfdh		;6dd4
	ld de,0edffh		;6dd7
	ld bc,000feh		;6dda
	lddr		;6ddd
	ex de,hl			;6ddf
	ld a,(ix+002h)		;6de0
	ld (hl),a			;6de3
	dec hl			;6de4
	ld a,(ix+001h)		;6de5
	ld (hl),a			;6de8
	call L_55F2		;6de9
	ret			;6dec
L_6DED:
	ld (iy+008h),004h		;6ded
	ld (iy+012h),l		;6df1
	ld (iy+013h),h		;6df4
	ld (iy+010h),000h		;6df7
	ld (iy+011h),004h		;6dfb
	ld (iy+00eh),001h		;6dff
	ld (iy+00fh),b		;6e03
	ret			;6e06
L_6E07:
	call L_46DB		;6e07
	push hl			;6e0a
	pop iy		;6e0b
	ld (iy+000h),030h		;6e0d
	ld a,(ix+01dh)		;6e11
	add a,a			;6e14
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
	ld (iy+003h),054h		;6e29
	ld (iy+004h),006h		;6e2d
	ld (iy+008h),000h		;6e31
	ret			;6e35
L_6E36:
	call L_6E07		;6e36
	ld hl,06efeh		;6e39
	ld b,00bh		;6e3c
	jp L_6DED		;6e3e
L_6E41:
	xor a			;6e41
	ld (ix+007h),a		;6e42
	ld (ix+000h),04ah		;6e45
	dec a			;6e49
	ld (0ed00h),a		;6e4a
	ld a,r		;6e4d
	and 00fh		;6e4f
	ld (ix+01bh),a		;6e51
	ld a,037h		;6e54
	jp L_4758		;6e56
L_6E59:
	ld (ix+001h),000h		;6e59
	call L_4419		;6e5d
	ld a,l			;6e60
	and 080h		;6e61
	add a,010h		;6e63
	ld (ix+002h),a		;6e65
	ld (ix+00ah),002h		;6e68
	ld (ix+00ch),000h		;6e6c
	ld (ix+014h),020h		;6e70
	ld (ix+015h),060h		;6e74
	ld (ix+016h),024h		;6e78
	ld (ix+017h),018h		;6e7c
	ld (ix+019h),001h		;6e80
	ld (ix+01bh),000h		;6e84
	ld (ix+01ch),040h		;6e88
	ld (ix+01dh),000h		;6e8c
	ld (ix+01fh),000h		;6e90
	ld (ix+008h),01bh		;6e94
	ld (ix+003h),044h		;6e98
	ld (ix+009h),001h		;6e9c
	ld (ix+029h),002h		;6ea0
	ld bc,01414h		;6ea4
	ld de,01406h		;6ea7
	call L_595C		;6eaa
	set 7,(ix+007h)		;6ead
	ret			;6eb1
L_6EB2:
	bit 7,(ix+007h)		;6eb2
	jr z,L_6EE9		;6eb6
	ld e,(ix+01bh)		;6eb8
	ld d,000h		;6ebb
	ld hl,0ed00h		;6ebd
	ld a,(hl)			;6ec0
	cp 0ffh		;6ec1
	jr z,L_6ED9		;6ec3
	add hl,de			;6ec5
	ld a,(hl)			;6ec6
	ld (ix+001h),a		;6ec7
	inc hl			;6eca
	ld a,(hl)			;6ecb
	ld (ix+002h),a		;6ecc
	call L_539A		;6ecf
	call L_55F2		;6ed2
	call L_59E1		;6ed5
	ret			;6ed8
L_6ED9:
	xor a			;6ed9
	ld (ix+007h),a		;6eda
	ld (ix+000h),04ah		;6edd
	ld a,r		;6ee1
	and 00fh		;6ee3
	ld (ix+01bh),a		;6ee5
	ret			;6ee8
L_6EE9:
	ld (ix+029h),003h		;6ee9
	ld (ix+021h),014h		;6eed
	ld (ix+019h),000h		;6ef1
	set 7,(ix+007h)		;6ef5
	ret			;6ef9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6efa..0x6f02  (8 bytes)
DATA_6EFA:
	defb 04ch,008h,050h,008h,058h,006h,058h,006h	; 6efa  L.P.X.X.

; ======================================================================
; CODIGO 0x6f02..0x7041  (319 bytes)
; ======================================================================


L_6F02:
	bit 7,(ix+007h)		;6f02
	jp z,L_6FAA		;6f06
	ld a,(ix+01bh)		;6f09
	or a			;6f0c
	jr nz,L_6F1D		;6f0d
	bit 7,(ix+00ah)		;6f0f
	jr z,L_6F1D		;6f13
	ld (ix+014h),030h		;6f15
	ld (ix+01bh),001h		;6f19
L_6F1D:
	dec (ix+01fh)		;6f1d
	jr nz,L_6F2B		;6f20
	ld (ix+01fh),020h		;6f22
	ld a,034h		;6f26
	call L_575A		;6f28
L_6F2B:
	ld a,(ix+022h)		;6f2b
	or a			;6f2e
	jr z,L_6F36		;6f2f
	dec (ix+022h)		;6f31
	jr L_6F42		;6f34
L_6F36:
	call L_539A		;6f36
	call L_6F42		;6f39
	call L_599D		;6f3c
	jp L_6F69		;6f3f
L_6F42:
	ld a,005h		;6f42
	ex af,af'			;6f44
	ld hl,(0e009h)		;6f45
	ld e,(ix+002h)		;6f48
	ld d,(ix+003h)		;6f4b
	ld c,(ix+001h)		;6f4e
	ld b,004h		;6f51
L_6F53:
	ld a,c			;6f53
	cp 0c0h		;6f54
	push de			;6f56
	call c,L_7026		;6f57
	pop de			;6f5a
	ld a,d			;6f5b
	add a,010h		;6f5c
	ld d,a			;6f5e
	ld a,c			;6f5f
	add a,010h		;6f60
	ld c,a			;6f62
	djnz L_6F53		;6f63
	ld (0e009h),hl		;6f65
	ret			;6f68
L_6F69:
	ld (ix+007h),000h		;6f69
	ld (ix+000h),000h		;6f6d
	ld b,004h		;6f71
	ld c,(ix+002h)		;6f73
	ld e,(ix+001h)		;6f76
L_6F79:
	push bc			;6f79
	ld b,004h		;6f7a
L_6F7C:
	push bc			;6f7c
	push de			;6f7d
	call L_46DB		;6f7e
	push hl			;6f81
	pop iy		;6f82
	ld (iy+000h),04ah		;6f84
	ld a,r		;6f88
	add a,d			;6f8a
	and 00fh		;6f8b
	ld (iy+01bh),a		;6f8d
	pop de			;6f90
	pop bc			;6f91
	ld (iy+001h),e		;6f92
	ld (iy+002h),c		;6f95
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
	jp L_4758		;6fa7
L_6FAA:
	ld (ix+001h),0f0h		;6faa
	call L_4419		;6fae
	ld a,l			;6fb1
	and 040h		;6fb2
	add a,020h		;6fb4
	ld (ix+002h),a		;6fb6
	ld (ix+01bh),000h		;6fb9
	ld (ix+01fh),000h		;6fbd
	ld (ix+008h),03fh		;6fc1
	ld (ix+010h),000h		;6fc5
	ld (ix+011h),004h		;6fc9
	ld (ix+00eh),001h		;6fcd
	ld (ix+00fh),008h		;6fd1
	ld (ix+012h),041h		;6fd5
	ld (ix+013h),070h		;6fd9
	ld (ix+00ch),000h		;6fdd
	ld (ix+00ah),002h		;6fe1
	ld (ix+00ch),001h		;6fe5
	ld (ix+016h),008h		;6fe9
	ld (ix+017h),018h		;6fed
	ld (ix+014h),010h		;6ff1
	ld (ix+015h),050h		;6ff5
	ld (ix+019h),001h		;6ff9
	ld (ix+029h),005h		;6ffd
	ld bc,01e1eh		;7001
	ld de,06400h		;7004
	call L_595C		;7007
	ld (ix+009h),001h		;700a
	set 7,(ix+007h)		;700e
	call L_4341		;7012
	ld a,044h		;7015
	call L_472A		;7017
	ld de,01c00h		;701a
	ld bc,00400h		;701d
	call L_442B		;7020
	jp L_4347		;7023
L_7026:
	exx			;7026
	ld b,004h		;7027
L_7029:
	exx			;7029
	ld (hl),c			;702a
	inc hl			;702b
	ld (hl),e			;702c
	inc hl			;702d
	ld (hl),d			;702e
	inc hl			;702f
	ex af,af'			;7030
	ld (hl),a			;7031
	ex af,af'			;7032
	inc hl			;7033
	ld a,e			;7034
	add a,010h		;7035
	ld e,a			;7037
	ld a,d			;7038
	add a,004h		;7039
	ld d,a			;703b
	exx			;703c
	djnz L_7029		;703d
	exx			;703f
	ret			;7040

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7041..0x7045  (4 bytes)
DATA_7041:
	defb 080h,005h,0c0h,005h	; 7041

; ======================================================================
; CODIGO 0x7045..0x70d5  (144 bytes)
; ======================================================================


L_7045:
	bit 7,(ix+007h)		;7045
	jr z,L_7084		;7049
	ld a,(ix+002h)		;704b
	cp 0b1h		;704e
	jr nc,L_706E		;7050
	call L_7107		;7052
	jr nc,L_706E		;7055
	ld (ix+008h),00fh		;7057
	ld a,(ix+00ah)		;705b
	cp 004h		;705e
	jp c,L_58AD		;7060
	ld (ix+00ah),004h		;7063
	ld (ix+00bh),000h		;7067
	jp L_58AD		;706b
L_706E:
	ld (ix+008h),006h		;706e
	xor a			;7072
	ld (ix+00ah),a		;7073
	ld (ix+00bh),a		;7076
	ld a,(ix+001h)		;7079
	and 0f0h		;707c
	ld (ix+001h),a		;707e
	jp L_58AD		;7081
L_7084:
	call L_70D9		;7084
	ld (ix+012h),0d5h		;7087
	ld (ix+013h),070h		;708b
	ld (ix+010h),000h		;708f
	ld (ix+011h),004h		;7093
	ld (ix+00eh),001h		;7097
	ld (ix+00fh),008h		;709b
	ld (ix+019h),002h		;709f
	ld (ix+008h),00ch		;70a3
	ld (ix+029h),002h		;70a7
	ld (ix+020h),001h		;70ab
	ld (ix+021h),003h		;70af
	ld (ix+023h),001h		;70b3
	xor a			;70b7
	ld (ix+00ah),a		;70b8
	ld (ix+00bh),a		;70bb
	ld (ix+00ch),a		;70be
	ld (ix+00dh),a		;70c1
	ld (ix+014h),0ffh		;70c4
	ld (ix+009h),001h		;70c8
	ld (ix+016h),020h		;70cc
	set 7,(ix+007h)		;70d0
	ret			;70d4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x70d5..0x70d9  (4 bytes)
DATA_70D5:
	defb 080h,006h,088h,006h	; 70d5

; ======================================================================
; CODIGO 0x70d9..0x7204  (299 bytes)
; ======================================================================


L_70D9:
	ld a,(0e058h)		;70d9
	sub 003h		;70dc
	and 01fh		;70de
	ld e,a			;70e0
	ld d,000h		;70e1
	ld hl,0d940h		;70e3
	add hl,de			;70e6
	ld de,00040h		;70e7
	ld b,00ah		;70ea
L_70EC:
	ld a,(hl)			;70ec
	cp 080h		;70ed
	jr nz,L_70F8		;70ef
	add hl,de			;70f1
	djnz L_70EC		;70f2
	ld a,001h		;70f4
	jr L_70FB		;70f6
L_70F8:
	ld a,00ch		;70f8
	sub b			;70fa
L_70FB:
	add a,a			;70fb
	add a,a			;70fc
	add a,a			;70fd
	add a,a			;70fe
	ld (ix+001h),a		;70ff
	ld (ix+002h),0b8h		;7102
	ret			;7106
L_7107:
	ld b,(ix+001h)		;7107
	srl b		;710a
	srl b		;710c
	srl b		;710e
	ld c,(ix+002h)		;7110
	srl c		;7113
	srl c		;7115
	srl c		;7117
	call L_46B1		;7119
	call L_4341		;711c
	call 00050h		;711f   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;7122
	ld c,a			;7125
	in a,(c)		;7126
	add a,080h		;7128
	cp 004h		;712a
	jr c,L_714A		;712c
	in a,(c)		;712e
	add a,080h		;7130
	cp 004h		;7132
	jr c,L_714A		;7134
	ld a,(ix+002h)		;7136
	and 006h		;7139
	jr z,L_7145		;713b
	in a,(c)		;713d
	add a,080h		;713f
	cp 004h		;7141
	jr c,L_714A		;7143
L_7145:
	call L_4347		;7145
	scf			;7148
	ret			;7149
L_714A:
	call L_4347		;714a
	or a			;714d
	ret			;714e
L_714F:
	bit 7,(ix+007h)		;714f
	jp z,L_721A		;7153
	ld a,(ix+002h)		;7156
	cp 0b1h		;7159
	jp nc,L_58AD		;715b
	ld a,(ix+01bh)		;715e
	or a			;7161
	jr nz,L_719F		;7162
	call L_7107		;7164
	jr nc,L_7180		;7167
	ld (ix+008h),00bh		;7169
	ld a,(ix+00ah)		;716d
	cp 004h		;7170
	jp c,L_58AD		;7172
	ld (ix+00ah),004h		;7175
	ld (ix+00bh),000h		;7179
	jp L_58AD		;717d
L_7180:
	ld (ix+01bh),001h		;7180
	ld (ix+008h),002h		;7184
	ld (ix+00bh),000h		;7188
	ld (ix+00ah),0fch		;718c
	ld (ix+003h),090h		;7190
	ld a,(ix+001h)		;7194
	and 0f0h		;7197
	ld (ix+001h),a		;7199
	jp L_58AD		;719c
L_719F:
	ld a,(ix+001h)		;719f
	add a,0f0h		;71a2
	ld b,a			;71a4
	srl b		;71a5
	srl b		;71a7
	srl b		;71a9
	ld c,(ix+002h)		;71ab
	srl c		;71ae
	srl c		;71b0
	srl c		;71b2
	call L_46B1		;71b4
	call L_4341		;71b7
	call 00050h		;71ba   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;71bd
	ld c,a			;71c0
	in a,(c)		;71c1
	add a,080h		;71c3
	cp 004h		;71c5
	jr c,L_71E7		;71c7
	in a,(c)		;71c9
	add a,080h		;71cb
	cp 004h		;71cd
	jr c,L_71E7		;71cf
	ld a,(ix+002h)		;71d1
	and 006h		;71d4
	jr z,L_71E0		;71d6
	in a,(c)		;71d8
	add a,080h		;71da
	cp 004h		;71dc
	jr c,L_71E7		;71de
L_71E0:
	ld (ix+008h),003h		;71e0
	jp L_58AD		;71e4
L_71E7:
	xor a			;71e7
	ld (ix+01bh),a		;71e8
	ld (ix+00ah),a		;71eb
	ld (ix+00bh),a		;71ee
	ld (ix+008h),002h		;71f1
	ld (ix+003h),098h		;71f5
	ld a,(ix+001h)		;71f9
	and 0f0h		;71fc
	add a,010h		;71fe
	ld (ix+001h),a		;7200
	ret			;7203

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7204..0x721a  (22 bytes)
DATA_7204:
	defb 0ddh,036h,008h,002h,0afh,0ddh,077h,00ah,0ddh,077h,00bh,0ddh,07eh,001h,0e6h,0f0h	; 7204  .6....w..w..~...
	defb 0ddh,077h,001h,0c3h,0adh,058h	; 7214

; ======================================================================
; CODIGO 0x721a..0x72c4  (170 bytes)
; ======================================================================


L_721A:
	call L_70D9		;721a
	ld (ix+003h),098h		;721d
	ld (ix+004h),00bh		;7221
	ld (ix+019h),002h		;7225
	ld (ix+008h),000h		;7229
	ld (ix+029h),001h		;722d
	ld (ix+020h),006h		;7231
	ld (ix+021h),003h		;7235
	ld (ix+023h),001h		;7239
	xor a			;723d
	ld (ix+01bh),a		;723e
	ld (ix+00ah),a		;7241
	ld (ix+00bh),a		;7244
	ld (ix+00ch),a		;7247
	ld (ix+00dh),a		;724a
	ld (ix+014h),0ffh		;724d
	ld (ix+009h),001h		;7251
	ld (ix+016h),020h		;7255
	set 7,(ix+007h)		;7259
	ret			;725d
L_725E:
	bit 7,(ix+007h)		;725e
	jp nz,L_58AD		;7262
	call L_4419		;7265
	ld a,h			;7268
	and 07fh		;7269
	add a,020h		;726b
	ld (ix+001h),a		;726d
	add a,010h		;7270
	ld (ix+014h),a		;7272
	ld (ix+002h),0b8h		;7275
	ld (ix+012h),0c4h		;7279
	ld (ix+013h),072h		;727d
	ld (ix+010h),000h		;7281
	ld (ix+011h),004h		;7285
	ld (ix+00eh),001h		;7289
	ld (ix+00fh),00ch		;728d
	ld (ix+019h),002h		;7291
	ld (ix+008h),00fh		;7295
	ld (ix+029h),001h		;7299
	ld (ix+020h),002h		;729d
	ld (ix+021h),006h		;72a1
	ld (ix+023h),001h		;72a5
	xor a			;72a9
	ld (ix+00ah),a		;72aa
	ld (ix+00bh),a		;72ad
	ld (ix+00ch),0ffh		;72b0
	ld (ix+00dh),a		;72b4
	ld (ix+009h),001h		;72b7
	ld (ix+016h),020h		;72bb
	set 7,(ix+007h)		;72bf
	ret			;72c3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x72c4..0x72c8  (4 bytes)
DATA_72C4:
	defb 0a0h,008h,0a8h,008h	; 72c4

; ======================================================================
; CODIGO 0x72c8..0x7391  (201 bytes)
; ======================================================================


L_72C8:
	bit 7,(ix+007h)		;72c8
	jp z,L_733E		;72cc
	set 1,(ix+008h)		;72cf
	ld a,(ix+002h)		;72d3
	cp 0b1h		;72d6
	jp nc,L_58AD		;72d8
	call L_7107		;72db
	jr nc,L_72F5		;72de
	ld (ix+008h),00fh		;72e0
	ld a,(ix+00ah)		;72e4
	cp 004h		;72e7
	jr c,L_7308		;72e9
	ld (ix+00ah),004h		;72eb
	ld (ix+00bh),000h		;72ef
	jr L_7308		;72f3
L_72F5:
	ld (ix+008h),006h		;72f5
	xor a			;72f9
	ld (ix+00ah),a		;72fa
	ld (ix+00bh),a		;72fd
	ld a,(ix+001h)		;7300
	and 0f0h		;7303
	ld (ix+001h),a		;7305
L_7308:
	ld a,(ix+002h)		;7308
	ld b,a			;730b
	and 007h		;730c
	jp nz,L_58AD		;730e
	bit 7,(ix+00ch)		;7311
	jr z,L_732A		;7315
	ld a,b			;7317
	dec a			;7318
	call L_7395		;7319
	jp c,L_58AD		;731c
	ld (ix+00ch),000h		;731f
	res 1,(ix+008h)		;7323
	jp L_58AD		;7327
L_732A:
	ld a,b			;732a
	add a,016h		;732b
	call L_7395		;732d
	jp c,L_58AD		;7330
	ld (ix+00ch),0ffh		;7333
	res 1,(ix+008h)		;7337
	jp L_58AD		;733b
L_733E:
	call L_70D9		;733e
	ld (ix+012h),091h		;7341
	ld (ix+013h),073h		;7345
	ld (ix+010h),000h		;7349
	ld (ix+011h),004h		;734d
	ld (ix+00eh),001h		;7351
	ld (ix+00fh),00ch		;7355
	ld (ix+019h),002h		;7359
	ld (ix+008h),00eh		;735d
	ld (ix+029h),002h		;7361
	ld (ix+020h),002h		;7365
	ld (ix+021h),001h		;7369
	ld (ix+023h),001h		;736d
	xor a			;7371
	ld (ix+00ah),a		;7372
	ld (ix+00bh),a		;7375
	ld (ix+00ch),0ffh		;7378
	ld (ix+00dh),080h		;737c
	ld (ix+014h),0ffh		;7380
	ld (ix+009h),001h		;7384
	ld (ix+016h),020h		;7388
	set 7,(ix+007h)		;738c
	ret			;7390

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7391..0x7395  (4 bytes)
DATA_7391:
	defb 0b0h,00dh,0b8h,00dh	; 7391

; ======================================================================
; CODIGO 0x7395..0x74b6  (289 bytes)
; ======================================================================


L_7395:
	ld c,a			;7395
	ld a,(ix+001h)		;7396
	sub 008h		;7399
	ld b,a			;739b
	srl b		;739c
	srl b		;739e
	srl b		;73a0
	srl c		;73a2
	srl c		;73a4
	srl c		;73a6
	call L_46B1		;73a8
	call L_4341		;73ab
	call 00050h		;73ae   ; BIOS SETRD - Enables VDP to read
	ld a,(00006h)		;73b1
	ld c,a			;73b4
	in a,(c)		;73b5
	add a,080h		;73b7
	cp 004h		;73b9
	jr c,L_73C2		;73bb
	call L_4347		;73bd
	scf			;73c0
	ret			;73c1
L_73C2:
	call L_4347		;73c2
	or a			;73c5
	ret			;73c6
L_73C7:
	bit 7,(ix+007h)		;73c7
	jp z,L_745C		;73cb
	bit 0,(ix+01bh)		;73ce
	jp z,L_744D		;73d2
	dec (ix+01dh)		;73d5
	jr nz,L_73E3		;73d8
	ld (ix+01dh),040h		;73da
	ld a,032h		;73de
	call L_575A		;73e0
L_73E3:
	ld a,(ix+022h)		;73e3
	or a			;73e6
	jr z,L_73EF		;73e7
	dec (ix+022h)		;73e9
	jp L_742D		;73ec
L_73EF:
	call L_539A		;73ef
	ld a,(ix+000h)		;73f2
	cp 039h		;73f5
	jp nz,L_58BD		;73f7
	ld a,(ix+001h)		;73fa
	cp 090h		;73fd
	jr c,L_7411		;73ff
	ld (ix+001h),090h		;7401
	ld (ix+005h),000h		;7405
	ld (ix+00ah),0fah		;7409
	ld (ix+00bh),000h		;740d
L_7411:
	ld a,(ix+00ah)		;7411
	bit 7,a		;7414
	jr nz,L_7424		;7416
	cp 005h		;7418
	jr c,L_7424		;741a
	ld (ix+00ah),005h		;741c
	ld (ix+00bh),000h		;7420
L_7424:
	call L_742D		;7424
	call L_599D		;7427
	jp L_6C54		;742a
L_742D:
	ld hl,(0e009h)		;742d
	ld e,(ix+002h)		;7430
	ld b,(ix+003h)		;7433
	ld d,(ix+001h)		;7436
	ld c,006h		;7439
	call L_6D0E		;743b
	ld a,b			;743e
	add a,010h		;743f
	ld b,a			;7441
	ld a,d			;7442
	add a,010h		;7443
	ld d,a			;7445
	call L_6D0E		;7446
	ld (0e009h),hl		;7449
	ret			;744c
L_744D:
	ld a,(ix+002h)		;744d
	cp 0a0h		;7450
	ret nc			;7452
	set 0,(ix+01bh)		;7453
	ld (ix+008h),00fh		;7457
	ret			;745b
L_745C:
	ld (ix+001h),010h		;745c
	ld (ix+002h),0c0h		;7460
	ld (ix+012h),0b6h		;7464
	ld (ix+013h),074h		;7468
	ld (ix+010h),000h		;746c
	ld (ix+011h),004h		;7470
	ld (ix+00eh),001h		;7474
	ld (ix+00fh),008h		;7478
	ld (ix+019h),002h		;747c
	ld (ix+008h),000h		;7480
	ld (ix+029h),004h		;7484
	xor a			;7488
	ld (ix+00ah),a		;7489
	ld (ix+00bh),a		;748c
	ld (ix+00ch),a		;748f
	ld (ix+00dh),a		;7492
	ld (ix+014h),0ffh		;7495
	ld (ix+009h),001h		;7499
	ld (ix+016h),030h		;749d
	ld (ix+01bh),a		;74a1
	ld (ix+01dh),040h		;74a4
	ld bc,00717h		;74a8
	ld de,00c00h		;74ab
	call L_595C		;74ae
	set 7,(ix+007h)		;74b1
	ret			;74b5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x74b6..0x74ba  (4 bytes)
DATA_74B6:
	defb 0c0h,006h,0e0h,006h	; 74b6

; ======================================================================
; CODIGO 0x74ba..0x75eb  (305 bytes)
; ======================================================================


L_74BA:
	bit 7,(ix+007h)		;74ba
	jp z,L_7583		;74be
	bit 0,(ix+01bh)		;74c1
	jp z,L_7543		;74c5
	ld a,(ix+002h)		;74c8
	cp 0f0h		;74cb
	jp nc,L_757D		;74cd
	ld a,(ix+022h)		;74d0
	or a			;74d3
	jr z,L_74DB		;74d4
	dec (ix+022h)		;74d6
	jr L_751F		;74d9
L_74DB:
	call L_539A		;74db
	ld a,(ix+001h)		;74de
	cp 070h		;74e1
	jr c,L_74F5		;74e3
	ld (ix+001h),070h		;74e5
	ld (ix+005h),000h		;74e9
	ld (ix+00ah),0fah		;74ed
	ld (ix+00bh),000h		;74f1
L_74F5:
	ld a,(ix+00ah)		;74f5
	bit 7,a		;74f8
	jr nz,L_7508		;74fa
	cp 005h		;74fc
	jr c,L_7508		;74fe
	ld (ix+00ah),005h		;7500
	ld (ix+00bh),000h		;7504
L_7508:
	dec (ix+01dh)		;7508
	jr nz,L_7516		;750b
	ld (ix+01dh),020h		;750d
	ld a,034h		;7511
	call L_575A		;7513
L_7516:
	call L_751F		;7516
	call L_599D		;7519
	jp L_7552		;751c
L_751F:
	ld hl,(0e009h)		;751f
	ld e,(ix+002h)		;7522
	ld d,(ix+003h)		;7525
	ld c,(ix+001h)		;7528
	ld a,006h		;752b
	ex af,af'			;752d
	ld b,004h		;752e
L_7530:
	push de			;7530
	call L_7026		;7531
	pop de			;7534
	ld a,d			;7535
	add a,010h		;7536
	ld d,a			;7538
	ld a,c			;7539
	add a,010h		;753a
	ld c,a			;753c
	djnz L_7530		;753d
	ld (0e009h),hl		;753f
	ret			;7542
L_7543:
	ld a,(ix+002h)		;7543
	cp 0a0h		;7546
	ret nc			;7548
	set 0,(ix+01bh)		;7549
	ld (ix+008h),00dh		;754d
	ret			;7551
L_7552:
	call L_7558		;7552
	jp L_6F69		;7555
L_7558:
	call L_58BD		;7558
	call L_4341		;755b
	ld a,047h		;755e
	call L_472A		;7560
	ld de,01c00h		;7563
	ld bc,00080h		;7566
	call L_442B		;7569
	ld a,048h		;756c
	call L_472A		;756e
	ld de,01c80h		;7571
	ld bc,00380h		;7574
	call L_442B		;7577
	jp L_4347		;757a
L_757D:
	call L_7558		;757d
	jp L_5736		;7580
L_7583:
	call L_4341		;7583
	ld a,04ah		;7586
	call L_472A		;7588
	ld de,01c00h		;758b
	ld bc,00400h		;758e
	call L_442B		;7591
	call L_4347		;7594
	ld (ix+001h),010h		;7597
	ld (ix+002h),0c0h		;759b
	ld (ix+012h),0ebh		;759f
	ld (ix+013h),075h		;75a3
	ld (ix+010h),000h		;75a7
	ld (ix+011h),004h		;75ab
	ld (ix+00eh),001h		;75af
	ld (ix+00fh),008h		;75b3
	ld (ix+019h),002h		;75b7
	ld (ix+008h),000h		;75bb
	ld (ix+029h),005h		;75bf
	xor a			;75c3
	ld (ix+00ah),a		;75c4
	ld (ix+00bh),a		;75c7
	ld (ix+014h),0ffh		;75ca
	ld (ix+009h),001h		;75ce
	ld (ix+016h),030h		;75d2
	ld (ix+01bh),a		;75d6
	ld (ix+01dh),020h		;75d9
	ld bc,02e2bh		;75dd
	ld de,03200h		;75e0
	call L_595C		;75e3
	set 7,(ix+007h)		;75e6
	ret			;75ea

; ----------------------------------------------------------------------
; DATOS sin identificar  0x75eb..0x75ef  (4 bytes)
DATA_75EB:
	defb 080h,006h,0c0h,006h	; 75eb

; ======================================================================
; CODIGO 0x75ef..0x7859  (618 bytes)
; ======================================================================


L_75EF:
	bit 7,(ix+007h)		;75ef
	jr z,L_764E		;75f3
	ld a,(ix+002h)		;75f5
	cp 0a0h		;75f8
	jr nc,L_7602		;75fa
	ld a,(ix+01bh)		;75fc
	or a			;75ff
	jr nz,L_7623		;7600
L_7602:
	ld a,(0d001h)		;7602
	ld (ix+001h),a		;7605
	ld a,(ix+022h)		;7608
	or a			;760b
	jr z,L_7614		;760c
	dec (ix+022h)		;760e
	jp L_55F2		;7611
L_7614:
	call L_539A		;7614
	call L_55F2		;7617
	call L_599D		;761a
	call L_58BD		;761d
	jp L_6ED9		;7620
L_7623:
	dec (ix+01ch)		;7623
	jr z,L_7636		;7626
	ld a,(ix+01ch)		;7628
	and 03fh		;762b
	jr nz,L_7602		;762d
	ld a,063h		;762f
	call L_575A		;7631
	jr L_7602		;7634
L_7636:
	ld (ix+01ch),055h		;7636
	call L_46DB		;763a
	jr c,L_7602		;763d
	ld (hl),03ch		;763f
	ld a,(ix+01bh)		;7641
	ld de,0001bh		;7644
	add hl,de			;7647
	ld (hl),a			;7648
	dec (ix+01bh)		;7649
	jr L_7602		;764c
L_764E:
	call L_4341		;764e
	ld a,04bh		;7651
	call L_472A		;7653
	ld de,01e00h		;7656
	ld bc,00040h		;7659
	call L_442B		;765c
	call L_4347		;765f
	ld (ix+001h),0a0h		;7662
	ld (ix+002h),0c0h		;7666
	ld (ix+003h),0c0h		;766a
	ld (ix+019h),001h		;766e
	xor a			;7672
	ld (ix+008h),a		;7673
	ld (ix+00ah),a		;7676
	ld (ix+00bh),a		;7679
	ld (ix+00ch),a		;767c
	ld (ix+00dh),a		;767f
	ld (ix+01bh),006h		;7682
	ld (ix+01ch),055h		;7686
	ld (ix+01dh),060h		;768a
	ld (ix+009h),001h		;768e
	ld (ix+029h),008h		;7692
	ld bc,01a14h		;7696
	ld de,01e08h		;7699
	call L_595C		;769c
	set 7,(ix+007h)		;769f
	ret			;76a3
L_76A4:
	bit 7,(ix+007h)		;76a4
	jr z,L_76FB		;76a8
	ld iy,0d060h		;76aa
	ld a,(iy+000h)		;76ae
	cp 03bh		;76b1
	jp nz,L_6ED9		;76b3
	dec (ix+01ch)		;76b6
	dec (ix+01ch)		;76b9
	ld a,(ix+01ch)		;76bc
	call L_5617		;76bf
	ld h,(ix+00ch)		;76c2
	ld l,(ix+00dh)		;76c5
	exx			;76c8
	ld h,(ix+00ah)		;76c9
	ld l,(ix+00bh)		;76cc
	ld a,(ix+01bh)		;76cf
	cp 004h		;76d2
	jr nc,L_76DA		;76d4
	exx			;76d6
	add hl,hl			;76d7
	exx			;76d8
	add hl,hl			;76d9
L_76DA:
	ld e,(iy+005h)		;76da
	ld d,(iy+001h)		;76dd
	add hl,de			;76e0
	ld (ix+005h),l		;76e1
	ld (ix+001h),h		;76e4
	exx			;76e7
	ld e,(iy+006h)		;76e8
	ld d,(iy+002h)		;76eb
	add hl,de			;76ee
	ld (ix+002h),h		;76ef
	ld (ix+006h),l		;76f2
	call L_55F2		;76f5
	jp L_59E1		;76f8
L_76FB:
	ld (ix+003h),0c4h		;76fb
	ld (ix+004h),006h		;76ff
	ld (ix+008h),000h		;7703
	ld (ix+019h),000h		;7707
	set 7,(ix+007h)		;770b
	ld (ix+029h),007h		;770f
	ld (ix+021h),00bh		;7713
	ld a,(ix+01bh)		;7717
	cp 004h		;771a
	jr c,L_7723		;771c
	ld (ix+01ch),040h		;771e
	ret			;7722
L_7723:
	ld (ix+01ch),05ah		;7723
	ret			;7727
L_7728:
	bit 7,(ix+007h)		;7728
	jp z,L_77CB		;772c
	ld a,(ix+002h)		;772f
	cp 0a1h		;7732
	jr nc,L_7790		;7734
	ld a,(ix+01bh)		;7736
	or a			;7739
	jr nz,L_7757		;773a
	ld (ix+002h),0a0h		;773c
	ld l,(ix+00bh)		;7740
	ld h,(ix+00ah)		;7743
	ld de,0ffe0h		;7746
	add hl,de			;7749
	ld a,h			;774a
	neg		;774b
	cp 00ch		;774d
	jr c,L_7787		;774f
	ld (ix+01bh),001h		;7751
	jr L_7790		;7755
L_7757:
	dec (ix+01dh)		;7757
	jr nz,L_778D		;775a
	ld (ix+01dh),004h		;775c
	cp 001h		;7760
	jr nz,L_7774		;7762
	dec (ix+01ch)		;7764
	ld a,(ix+01ch)		;7767
	cp 014h		;776a
	jr nc,L_7782		;776c
	ld (ix+01bh),002h		;776e
	jr L_7782		;7772
L_7774:
	inc (ix+01ch)		;7774
	ld a,(ix+01ch)		;7777
	cp 046h		;777a
	jr c,L_7782		;777c
	ld (ix+01bh),001h		;777e
L_7782:
	call L_5617		;7782
	jr L_778D		;7785
L_7787:
	ld (ix+00bh),l		;7787
	ld (ix+00ah),h		;778a
L_778D:
	call L_7797		;778d
L_7790:
	call L_55F2		;7790
	call L_59E1		;7793
	ret			;7796
L_7797:
	ld a,(ix+002h)		;7797
	add a,0f8h		;779a
	ld h,a			;779c
	ld l,(ix+006h)		;779d
	ld e,(ix+00dh)		;77a0
	ld d,(ix+00ch)		;77a3
	ld bc,00030h		;77a6
	exx			;77a9
	ld h,(ix+001h)		;77aa
	ld l,(ix+005h)		;77ad
	ld e,(ix+00bh)		;77b0
	ld d,(ix+00ah)		;77b3
	ld iy,0d090h		;77b6
	ld b,007h		;77ba
L_77BC:
	add hl,de			;77bc
	ld (iy+001h),h		;77bd
	exx			;77c0
	add hl,de			;77c1
	ld (iy+002h),h		;77c2
	add iy,bc		;77c5
	exx			;77c7
	djnz L_77BC		;77c8
	ret			;77ca
L_77CB:
	call L_4341		;77cb
	ld a,04ch		;77ce
	call L_472A		;77d0
	ld de,01e00h		;77d3
	ld bc,000c0h		;77d6
	call L_442B		;77d9
	call L_4347		;77dc
	ld (ix+001h),0b0h		;77df
	ld (ix+002h),0c0h		;77e3
	ld (ix+003h),0d0h		;77e7
	ld (ix+004h),00eh		;77eb
	ld (ix+008h),000h		;77ef
	ld (ix+012h),059h		;77f3
	ld (ix+013h),078h		;77f7
	ld (ix+010h),000h		;77fb
	ld (ix+011h),004h		;77ff
	ld (ix+00eh),001h		;7803
	ld (ix+00fh),008h		;7807
	xor a			;780b
	ld (ix+01bh),a		;780c
	ld (ix+01ch),040h		;780f
	ld (ix+01dh),004h		;7813
	ld (ix+00bh),a		;7817
	ld (ix+00ah),a		;781a
	ld (ix+00dh),a		;781d
	ld (ix+00ch),a		;7820
	ld (ix+021h),028h		;7823
	ld (ix+029h),002h		;7827
	ld (ix+019h),001h		;782b
	ld iy,0d090h		;782f
	ld de,00030h		;7833
	ld b,005h		;7836
L_7838:
	ld (iy+000h),03eh		;7838
	ld (iy+01bh),000h		;783c
	add iy,de		;7840
	djnz L_7838		;7842
	ld (iy+000h),03eh		;7844
	ld (iy+01bh),001h		;7848
	ld (iy+030h),03fh		;784c
	ld (iy+01bh),002h		;7850
	set 7,(ix+007h)		;7854
	ret			;7858

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7859..0x785d  (4 bytes)
DATA_7859:
	defb 0d0h,00eh,0d4h,00eh	; 7859

; ======================================================================
; CODIGO 0x785d..0x7a24  (455 bytes)
; ======================================================================


L_785D:
	bit 7,(ix+007h)		;785d
	jr z,L_7869		;7861
	call L_55F2		;7863
	jp L_59E1		;7866
L_7869:
	set 7,(ix+007h)		;7869
	ld (ix+029h),001h		;786d
	ld (ix+020h),019h		;7871
	ld (ix+019h),000h		;7875
	ld a,(ix+01bh)		;7879
	or a			;787c
	jr nz,L_7888		;787d
	ld (ix+003h),0cch		;787f
	ld (ix+004h),00fh		;7883
	ret			;7887
L_7888:
	ld (ix+003h),0c8h		;7888
	ld (ix+004h),00eh		;788c
	ret			;7890
L_7891:
	bit 7,(ix+007h)		;7891
	jp z,L_78E2		;7895
	ld a,(ix+002h)		;7898
	add a,0fch		;789b
	ld (ix+002h),a		;789d
	call L_55F2		;78a0
	dec (ix+01dh)		;78a3
	jr nz,L_78B1		;78a6
	ld (ix+01dh),020h		;78a8
	ld a,063h		;78ac
	call L_575A		;78ae
L_78B1:
	ld a,(ix+022h)		;78b1
	or a			;78b4
	jr z,L_78BB		;78b5
	dec (ix+022h)		;78b7
	ret			;78ba
L_78BB:
	call L_599D		;78bb
	call L_58BD		;78be
	ld iy,0d060h		;78c1
	ld de,00030h		;78c5
	ld b,008h		;78c8
L_78CA:
	ld (iy+007h),000h		;78ca
	ld a,r		;78ce
	and 00fh		;78d0
	ld (iy+01bh),a		;78d2
	ld (iy+000h),04ah		;78d5
	add iy,de		;78d9
	djnz L_78CA		;78db
	ld a,037h		;78dd
	jp L_4758		;78df
L_78E2:
	ld (ix+003h),0c0h		;78e2
	ld (ix+029h),003h		;78e6
	ld (ix+019h),000h		;78ea
	ld (ix+01dh),020h		;78ee
	ld bc,00927h		;78f2
	ld de,0280eh		;78f5
	call L_595C		;78f8
	set 7,(ix+007h)		;78fb
	ret			;78ff
L_7900:
	bit 7,(ix+007h)		;7900
	jr z,L_7911		;7904
	ld a,(ix+004h)		;7906
	xor 002h		;7909
	ld (ix+004h),a		;790b
	jp L_5868		;790e
L_7911:
	ld (ix+021h),002h		;7911
	ld (ix+009h),003h		;7915
	ld (ix+008h),003h		;7919
	ld (ix+003h),020h		;791d
	ld (ix+004h),008h		;7921
	ld (ix+018h),000h		;7925
	ld (ix+019h),001h		;7929
	ld (ix+029h),007h		;792d
	call L_554D		;7931
	set 7,(ix+007h)		;7934
	ret			;7938
L_7939:
	bit 7,(ix+007h)		;7939
	jr z,L_794A		;793d
	ld a,(ix+004h)		;793f
	xor 005h		;7942
	ld (ix+004h),a		;7944
	jp L_5878		;7947
L_794A:
	ld (ix+021h),004h		;794a
	ld (ix+009h),002h		;794e
	ld (ix+008h),003h		;7952
	ld (ix+003h),024h		;7956
	ld (ix+004h),004h		;795a
	ld (ix+018h),000h		;795e
	ld (ix+019h),001h		;7962
	ld (ix+029h),008h		;7966
	call L_554D		;796a
	set 7,(ix+007h)		;796d
	ret			;7971
L_7972:
	bit 7,(ix+007h)		;7972
	jr z,L_797B		;7976
	jp L_5868		;7978
L_797B:
	ld (ix+021h),008h		;797b
	ld (ix+009h),002h		;797f
	ld (ix+008h),003h		;7983
	ld (ix+003h),028h		;7987
	ld (ix+004h),001h		;798b
	ld (ix+018h),000h		;798f
	ld (ix+019h),001h		;7993
	ld (ix+029h),006h		;7997
	call L_554D		;799b
	set 7,(ix+007h)		;799e
	ret			;79a2
L_79A3:
	bit 7,(ix+007h)		;79a3
	jr z,L_79AC		;79a7
	jp L_5878		;79a9
L_79AC:
	ld (ix+021h),008h		;79ac
	ld (ix+009h),004h		;79b0
	ld (ix+008h),003h		;79b4
	ld (ix+004h),001h		;79b8
	ld (ix+019h),001h		;79bc
	ld (ix+018h),000h		;79c0
	ld a,(ix+01ch)		;79c4
	add a,a			;79c7
	add a,a			;79c8
	ld e,a			;79c9
	add a,040h		;79ca
	ld (ix+003h),a		;79cc
	ld (ix+029h),003h		;79cf
	call L_5550		;79d3
	set 7,(ix+007h)		;79d6
	ret			;79da
L_79DB:
	bit 7,(ix+007h)		;79db
	jr z,L_79E4		;79df
	jp L_5878		;79e1
L_79E4:
	ld (ix+021h),008h		;79e4
	ld (ix+009h),003h		;79e8
	ld (ix+008h),007h		;79ec
	ld (ix+003h),034h		;79f0
	ld (ix+004h),001h		;79f4
	ld (ix+018h),000h		;79f8
	ld (ix+012h),024h		;79fc
	ld (ix+013h),07ah		;7a00
	ld (ix+011h),008h		;7a04
	ld (ix+010h),000h		;7a08
	ld (ix+00eh),001h		;7a0c
	ld (ix+00fh),004h		;7a10
	ld (ix+019h),001h		;7a14
	ld (ix+029h),006h		;7a18
	call L_554D		;7a1c
	set 7,(ix+007h)		;7a1f
	ret			;7a23

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7a24..0x7a2c  (8 bytes)
DATA_7A24:
	defb 030h,001h,034h,001h,038h,001h,03ch,001h	; 7a24  0.4.8.<.

; ======================================================================
; CODIGO 0x7a2c..0x7a99  (109 bytes)
; ======================================================================


L_7A2C:
	bit 7,(ix+007h)		;7a2c
	jr z,L_7A43		;7a30
	dec (ix+01bh)		;7a32
	jp z,L_5736		;7a35
	call L_5878		;7a38
	ld a,(ix+018h)		;7a3b
	or a			;7a3e
	ret z			;7a3f
	jp L_5736		;7a40
L_7A43:
	ld (ix+021h),010h		;7a43
	ld (ix+008h),004h		;7a47
	ld (ix+018h),000h		;7a4b
	ld (ix+019h),001h		;7a4f
	ld (ix+00eh),001h		;7a53
	ld (ix+00fh),004h		;7a57
	ld (ix+010h),000h		;7a5b
	ld (ix+011h),004h		;7a5f
	ld a,(ix+01ch)		;7a63
	cp 001h		;7a66
	jr nz,L_7A7C		;7a68
	ld (ix+012h),099h		;7a6a
	ld (ix+013h),07ah		;7a6e
	ld a,(ix+001h)		;7a72
	add a,010h		;7a75
	ld (ix+001h),a		;7a77
	jr L_7A8C		;7a7a
L_7A7C:
	ld (ix+012h),09dh		;7a7c
	ld (ix+013h),07ah		;7a80
	ld a,(ix+001h)		;7a84
	add a,0f0h		;7a87
	ld (ix+001h),a		;7a89
L_7A8C:
	ld (ix+01bh),020h		;7a8c
	set 7,(ix+007h)		;7a90
	ld (ix+029h),002h		;7a94
	ret			;7a98

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7a99..0x7aa1  (8 bytes)
DATA_7A99:
	defb 050h,00ah,054h,008h,058h,00ah,05ch,008h	; 7a99  P.T.X.\.

; ======================================================================
; CODIGO 0x7aa1..0x7f03  (1122 bytes)
; ======================================================================


L_7AA1:
	bit 7,(ix+007h)		;7aa1
	jr z,L_7AAA		;7aa5
	jp L_5878		;7aa7
L_7AAA:
	ld (ix+021h),010h		;7aaa
	ld (ix+009h),005h		;7aae
	ld (ix+008h),003h		;7ab2
	ld (ix+003h),02ch		;7ab6
	ld (ix+004h),00fh		;7aba
	ld (ix+019h),001h		;7abe
	ld (ix+018h),000h		;7ac2
	ld a,(ix+01ch)		;7ac6
	add a,a			;7ac9
	add a,a			;7aca
	ld e,a			;7acb
	call L_5550		;7acc
	ld (ix+029h),006h		;7acf
	set 7,(ix+007h)		;7ad3
	ret			;7ad7
L_7AD8:
	bit 7,(ix+007h)		;7ad8
	jr z,L_7AE8		;7adc
	ld a,r		;7ade
	and 00eh		;7ae0
	ld (ix+004h),a		;7ae2
	jp L_5878		;7ae5
L_7AE8:
	ld a,(ix+001h)		;7ae8
	add a,008h		;7aeb
	ld (ix+001h),a		;7aed
	ld a,(ix+002h)		;7af0
	add a,018h		;7af3
	ld (ix+002h),a		;7af5
L_7AF8:
	ld (ix+021h),002h		;7af8
	ld (ix+009h),003h		;7afc
	ld (ix+008h),003h		;7b00
	ld (ix+003h),078h		;7b04
	ld (ix+004h),00fh		;7b08
	ld (ix+018h),000h		;7b0c
	ld (ix+019h),001h		;7b10
	ld (ix+029h),006h		;7b14
	call L_554D		;7b18
	set 7,(ix+007h)		;7b1b
	ret			;7b1f
L_7B20:
	bit 7,(ix+007h)		;7b20
	jr z,L_7B42		;7b24
	call L_539A		;7b26
	bit 7,(ix+00ah)		;7b29
	jp nz,L_5736		;7b2d
	ld a,(ix+004h)		;7b30
	xor 002h		;7b33
	ld (ix+004h),a		;7b35
	call L_55F2		;7b38
	call L_59F3		;7b3b
	ret nc			;7b3e
	jp L_5887		;7b3f
L_7B42:
	ld (ix+021h),003h		;7b42
	ld (ix+008h),009h		;7b46
	ld (ix+003h),07ch		;7b4a
	ld (ix+004h),008h		;7b4e
	ld (ix+018h),000h		;7b52
	ld (ix+019h),001h		;7b56
	ld (ix+014h),000h		;7b5a
	ld (ix+00ah),004h		;7b5e
	ld (ix+00bh),000h		;7b62
	ld (ix+016h),010h		;7b66
	ld (ix+009h),001h		;7b6a
	ld (ix+029h),003h		;7b6e
	set 7,(ix+007h)		;7b72
	ret			;7b76
L_7B77:
	ld (ix+000h),032h		;7b77
	ld a,(ix+001h)		;7b7b
	add a,018h		;7b7e
	ld (ix+001h),a		;7b80
	ld a,(ix+002h)		;7b83
	add a,038h		;7b86
	ld (ix+002h),a		;7b88
	jp L_7AF8		;7b8b
L_7B8E:
	ld (ix+000h),032h		;7b8e
	jp L_7AF8		;7b92
L_7B95:
	bit 7,(ix+007h)		;7b95
	jr z,L_7BB7		;7b99
	ld a,(ix+01bh)		;7b9b
	or a			;7b9e
	jr z,L_7BAB		;7b9f
	dec (ix+01bh)		;7ba1
	jr nz,L_7BAE		;7ba4
	ld a,034h		;7ba6
	call L_404C		;7ba8
L_7BAB:
	call L_539A		;7bab
L_7BAE:
	call L_55F2		;7bae
	call L_5712		;7bb1
	jp L_59E1		;7bb4
L_7BB7:
	ld a,(ix+001h)		;7bb7
	add a,020h		;7bba
	ld (ix+001h),a		;7bbc
	ld a,(ix+002h)		;7bbf
	and 0f8h		;7bc2
	add a,004h		;7bc4
	ld (ix+002h),a		;7bc6
	ld (ix+01bh),020h		;7bc9
	ld (ix+003h),080h		;7bcd
	ld (ix+004h),006h		;7bd1
	ld (ix+009h),002h		;7bd5
	ld (ix+008h),003h		;7bd9
	ld (ix+019h),001h		;7bdd
	call L_554D		;7be1
	ld (ix+029h),002h		;7be4
	set 7,(ix+007h)		;7be8
	ret			;7bec
L_7BED:
	bit 7,(ix+007h)		;7bed
	jr z,L_7BFF		;7bf1
	call L_539A		;7bf3
	call L_55F2		;7bf6
	call L_5712		;7bf9
	jp L_59E1		;7bfc
L_7BFF:
	ld a,(ix+001h)		;7bff
	and 0f8h		;7c02
	add a,020h		;7c04
	ld (ix+001h),a		;7c06
	ld a,(ix+002h)		;7c09
	and 0f8h		;7c0c
	add a,004h		;7c0e
	ld (ix+002h),a		;7c10
	ld (ix+021h),008h		;7c13
	ld (ix+009h),002h		;7c17
	ld (ix+008h),003h		;7c1b
	ld (ix+003h),088h		;7c1f
	ld (ix+004h),008h		;7c23
	ld (ix+019h),001h		;7c27
	ld (ix+018h),000h		;7c2b
	ld (ix+029h),006h		;7c2f
	ld a,(ix+01ch)		;7c33
	and 00fh		;7c36
	ld e,a			;7c38
	call L_5550		;7c39
	set 7,(ix+007h)		;7c3c
	ret			;7c40
L_7C41:
	bit 7,(ix+007h)		;7c41
	jr z,L_7C7B		;7c45
	ld a,(ix+01bh)		;7c47
	or a			;7c4a
	jr z,L_7C66		;7c4b
	dec (ix+01bh)		;7c4d
	jr nz,L_7C5A		;7c50
	ld (ix+014h),068h		;7c52
	ld (ix+015h),000h		;7c56
L_7C5A:
	ld a,(0d001h)		;7c5a
	ld (ix+014h),a		;7c5d
	ld a,(0d002h)		;7c60
	ld (ix+015h),a		;7c63
L_7C66:
	call L_539A		;7c66
	call L_55F2		;7c69
	call L_5712		;7c6c
	call L_59BA		;7c6f
	ret nc			;7c72
	ld a,028h		;7c73
	call L_404C		;7c75
	jp L_5736		;7c78
L_7C7B:
	ld a,(ix+001h)		;7c7b
	and 0f8h		;7c7e
	add a,020h		;7c80
	ld (ix+001h),a		;7c82
	ld a,(ix+002h)		;7c85
	and 0f8h		;7c88
	add a,008h		;7c8a
	ld (ix+002h),a		;7c8c
	ld (ix+021h),008h		;7c8f
	ld (ix+009h),002h		;7c93
	ld (ix+008h),01bh		;7c97
	ld (ix+003h),090h		;7c9b
	ld (ix+004h),00fh		;7c9f
	ld (ix+019h),001h		;7ca3
	ld (ix+018h),000h		;7ca7
	ld (ix+01bh),0ffh		;7cab
	ld (ix+016h),008h		;7caf
	ld (ix+017h),008h		;7cb3
	ld a,r		;7cb7
	and 00fh		;7cb9
	ld e,a			;7cbb
	call L_5550		;7cbc
	ld (ix+029h),001h		;7cbf
	set 7,(ix+007h)		;7cc3
	ret			;7cc7
L_7CC8:
	bit 7,(ix+007h)		;7cc8
	jr z,L_7CDE		;7ccc
	ld a,r		;7cce
	and 00eh		;7cd0
	ld (ix+004h),a		;7cd2
	call L_539A		;7cd5
	call L_55F2		;7cd8
	jp L_59E1		;7cdb
L_7CDE:
	ld a,(ix+001h)		;7cde
	and 0f8h		;7ce1
	add a,020h		;7ce3
	ld (ix+001h),a		;7ce5
	ld a,(ix+002h)		;7ce8
	and 0f8h		;7ceb
	add a,008h		;7ced
	ld (ix+002h),a		;7cef
	ld (ix+008h),001h		;7cf2
	ld (ix+003h),098h		;7cf6
	ld (ix+00ah),003h		;7cfa
	ld (ix+019h),001h		;7cfe
	ld (ix+029h),002h		;7d02
	set 7,(ix+007h)		;7d06
	ld a,040h		;7d0a
	jp L_4758		;7d0c
L_7D0F:
	bit 7,(ix+007h)		;7d0f
	jr z,L_7D57		;7d13
	dec (ix+01dh)		;7d15
	jp z,L_5736		;7d18
	ld a,r		;7d1b
	and 00eh		;7d1d
	ld (ix+004h),a		;7d1f
	dec (ix+01bh)		;7d22
	jr nz,L_7D45		;7d25
	ld (ix+01bh),00ch		;7d27
	call L_5499		;7d2b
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
	call L_5550		;7d4b
	call L_539A		;7d4e
	call L_55F2		;7d51
	jp L_59E1		;7d54
L_7D57:
	ld a,(ix+001h)		;7d57
	and 0f8h		;7d5a
	add a,020h		;7d5c
	ld (ix+001h),a		;7d5e
	ld a,(ix+002h)		;7d61
	and 0f8h		;7d64
	add a,010h		;7d66
	ld (ix+002h),a		;7d68
	ld (ix+003h),0ach		;7d6b
	ld (ix+009h),001h		;7d6f
	ld (ix+01bh),00ch		;7d73
	ld a,r		;7d77
	and 00fh		;7d79
	ld (ix+01ch),a		;7d7b
	ld (ix+01dh),000h		;7d7e
	ld (ix+008h),003h		;7d82
	ld (ix+019h),001h		;7d86
	ld (ix+029h),006h		;7d8a
	ld (ix+021h),001h		;7d8e
	set 7,(ix+007h)		;7d92
	ret			;7d96
L_7D97:
	bit 7,(ix+007h)		;7d97
	jr z,L_7DBA		;7d9b
	dec (ix+01bh)		;7d9d
	jr nz,L_7DAE		;7da0
	ld (ix+008h),001h		;7da2
	ld (ix+00bh),000h		;7da6
	ld (ix+00ah),002h		;7daa
L_7DAE:
	call L_539A		;7dae
	call L_55F2		;7db1
	call L_5712		;7db4
	jp L_59E1		;7db7
L_7DBA:
	ld a,033h		;7dba
	call L_4758		;7dbc
	ld a,(ix+001h)		;7dbf
	and 0f8h		;7dc2
	add a,028h		;7dc4
	ld (ix+001h),a		;7dc6
	ld a,(ix+002h)		;7dc9
	and 0f8h		;7dcc
	add a,014h		;7dce
	ld (ix+002h),a		;7dd0
	ld (ix+01bh),040h		;7dd3
	ld (ix+003h),09ch		;7dd7
	ld (ix+004h),008h		;7ddb
	ld (ix+008h),000h		;7ddf
	ld (ix+019h),001h		;7de3
	ld (ix+029h),003h		;7de7
	ld a,047h		;7deb
	call L_575A		;7ded
	set 7,(ix+007h)		;7df0
	ret			;7df4
L_7DF5:
	bit 7,(ix+007h)		;7df5
	jr z,L_7E3D		;7df9
	bit 0,(ix+01ch)		;7dfb
	jr z,L_7E23		;7dff
	call L_539A		;7e01
	dec (ix+01bh)		;7e04
	jr nz,L_7E34		;7e07
	ld (ix+008h),000h		;7e09
	ld (ix+01ch),000h		;7e0d
	ld (ix+01bh),040h		;7e11
	ld a,(ix+001h)		;7e15
	cp 0c0h		;7e18
	jr nc,L_7E34		;7e1a
	ld a,047h		;7e1c
	call L_575A		;7e1e
	jr L_7E34		;7e21
L_7E23:
	dec (ix+01bh)		;7e23
	jp z,L_5736		;7e26
	ld a,(ix+01bh)		;7e29
	cp 016h		;7e2c
	jr nz,L_7E34		;7e2e
	ld (ix+008h),001h		;7e30
L_7E34:
	call L_55F2		;7e34
	call L_5712		;7e37
	jp L_59E1		;7e3a
L_7E3D:
	ld (ix+008h),001h		;7e3d
	ld (ix+00ah),002h		;7e41
	ld (ix+00bh),000h		;7e45
	ld (ix+019h),001h		;7e49
	ld (ix+003h),0a4h		;7e4d
	ld (ix+004h),008h		;7e51
	ld (ix+01bh),008h		;7e55
	ld (ix+01ch),001h		;7e59
	ld (ix+029h),000h		;7e5d
	set 7,(ix+007h)		;7e61
	ret			;7e65
L_7E66:
	bit 7,(ix+007h)		;7e66
	jr z,L_7E7D		;7e6a
	ld a,(ix+004h)		;7e6c
	xor 002h		;7e6f
	ld (ix+004h),a		;7e71
	call L_539A		;7e74
	call L_55F2		;7e77
	jp L_58D1		;7e7a
L_7E7D:
	ld (ix+003h),0c4h		;7e7d
	ld (ix+009h),003h		;7e81
	ld a,r		;7e85
	and 01fh		;7e87
	add a,0f1h		;7e89
	add a,(ix+001h)		;7e8b
	ld (ix+001h),a		;7e8e
	ld (ix+008h),003h		;7e91
	ld (ix+019h),001h		;7e95
	ld (ix+029h),002h		;7e99
	ld (ix+021h),006h		;7e9d
	set 7,(ix+007h)		;7ea1
	ld bc,0060dh		;7ea5
	ld de,0010ah		;7ea8
	jp L_554D		;7eab
L_7EAE:
	bit 7,(ix+007h)		;7eae
	jr z,L_7EC5		;7eb2
	ld a,(ix+004h)		;7eb4
	xor 00bh		;7eb7
	ld (ix+004h),a		;7eb9
	call L_539A		;7ebc
	call L_55F2		;7ebf
	jp L_59E1		;7ec2
L_7EC5:
	ld a,(ix+001h)		;7ec5
	and 0f8h		;7ec8
	add a,018h		;7eca
	ld (ix+001h),a		;7ecc
	ld a,(ix+002h)		;7ecf
	and 0f8h		;7ed2
	add a,004h		;7ed4
	ld (ix+002h),a		;7ed6
	ld (ix+021h),008h		;7ed9
	ld (ix+008h),003h		;7edd
	ld (ix+003h),08ch		;7ee1
	ld (ix+004h),008h		;7ee5
	ld (ix+019h),001h		;7ee9
	ld (ix+018h),000h		;7eed
	ld (ix+029h),006h		;7ef1
	ld a,(ix+01ch)		;7ef5
	ld (ix+009h),a		;7ef8
	call L_554D		;7efb
	set 7,(ix+007h)		;7efe
	ret			;7f02

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7f03..0x8000  (253 bytes)
DATA_7F03:
	defb 05dh,053h,0f1h,058h,0f6h,058h,0d7h,05ah,015h,060h,04fh,05bh,09fh,060h,012h,061h	; 7f03  ]S.X.X.Z.`O[.`.a
	defb 07bh,061h,026h,062h,08ah,062h,015h,063h,08dh,063h,034h,064h,0d6h,064h,0bch,065h	; 7f13  {a&b.b.c.c4d.d.e
	defb 069h,066h,024h,067h,0c9h,067h,064h,068h,000h,079h,059h,05ch,039h,079h,072h,079h	; 7f23  if$g.gdh.yY\9yry
	defb 0a3h,079h,0dbh,079h,02ch,07ah,0a1h,07ah,0fbh,058h,000h,059h,005h,059h,00ah,059h	; 7f33  .y.y,z.z.X.Y.Y.Y
	defb 096h,05eh,096h,05eh,096h,05eh,096h,05eh,096h,05eh,096h,05eh,096h,05eh,096h,05eh	; 7f43  .^.^.^.^.^.^.^.^
	defb 00fh,059h,014h,059h,0fdh,069h,079h,06ah,0e1h,06ah,07bh,06bh,0f1h,06bh,044h,06dh	; 7f53  .Y.Y.iyj.j{k.kDm
	defb 0b2h,06eh,002h,06fh,0d8h,07ah,020h,07bh,077h,07bh,045h,070h,04fh,071h,05eh,072h	; 7f63  .n.o.z {w{EpOq^r
	defb 0c8h,072h,0c7h,073h,0bah,074h,0efh,075h,0a4h,076h,028h,077h,05dh,078h,091h,078h	; 7f73  .r.s.t.u.v(w]x.x
	defb 065h,05ch,095h,07bh,0edh,07bh,041h,07ch,0c8h,07ch,00fh,07dh,097h,07dh,0f5h,07dh	; 7f83  e\.{.{A|.|.}.}.}
	defb 02dh,05dh,083h,05dh,0e2h,05dh,037h,069h,040h,069h,049h,069h,052h,069h,05bh,069h	; 7f93  -].].]7i@iIiRi[i
	defb 064h,069h,06dh,069h,076h,069h,07fh,069h,088h,069h,091h,069h,09ah,069h,0a3h,069h	; 7fa3  dimivi.i.i.i.i.i
	defb 0ach,069h,0b5h,069h,0beh,069h,0c7h,069h,0d0h,069h,0d9h,069h,0e2h,069h,0ebh,069h	; 7fb3  .i.i.i.i.i.i.i.i
	defb 0f4h,069h,0fdh,05dh,066h,07eh,08eh,07bh,0aeh,07eh,09eh,05eh,064h,05fh,088h,05eh	; 7fc3  .i.]f~.{.~.^d_.^
	defb 0c0h,05fh,0c5h,05fh,0cah,05fh,0cfh,05fh,0d4h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fd3  ._._._._._......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fe3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ff3  .............
