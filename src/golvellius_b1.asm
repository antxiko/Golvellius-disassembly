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
; DATOS funciones: las 11 funciones del banco 1 (A = 0x20 + n)
;   0x8000..0x8016  (22 bytes)

; ----------------------------------------------------------------------
; ===== el banco 1: el motor de sonido (66 sonidos, 6 canales sobre las 3 voces del PSG) y la contrasena =====
; ----------------------------------------------------------------------
DATA_funciones:
	defw 08518h,0801bh,0851ch,08538h,086a3h,0869dh,0af14h,0b09ch,0b4c2h,08016h,0b549h	; 8000

; ======================================================================
; CODIGO 0x8016..0x8142  (300 bytes)
; ======================================================================


sonido_40:		; (funcion 9) pide el sonido 0x40
	ld a,040h		;8016
	jp sonido_40_b		;8018   ; sonido_40_b: pide el sonido 0x40 con las interrupciones cerradas
cuadro_sonido:		; (funcion 1, cada cuadro desde la interrupcion) los canales que suenan: si 0xE342 bit 0, el sonido de pausa (b1:8844) en el canal 6; avanza cada canal (ordenes, notas, envolvente, vibrato, portamento, barrido) y escribe los registros 0-10 del PSG de su copia en 0xE343
	ld hl,0e342h		;801b   ; 0xE342: bit 0 pedir la pausa, 1 en pausa, 2 la pausa suena
	bit 0,(hl)		;801e   ; bit 0: pedir el sonido de pausa
	res 0,(hl)		;8020
	jr z,L_8032		;8022
	set 2,(hl)		;8024   ; bit 2: la pausa suena
	push hl			;8026
	ld c,000h		;8027   ; C = el sonido 0
	ld hl,08844h		;8029   ; el sonido de la pausa (b1:8844), con las interrupciones cerradas...
	di			;802c
	call pide_hl		;802d   ; pide_hl: la cabecera de HL
	ei			;8030   ; ...y abiertas otra vez: este `ei` es el que deja entrar la interrupcion siguiente (b7:5258 sale sin el)
	pop hl			;8031
L_8032:
	bit 2,(hl)		;8032
	jr z,L_803E		;8034
	ld a,(0e40eh)		;8036   ; la pausa ya ha acabado (canal 6 parado)?
	and a			;8039
	jr nz,L_8041		;803a
	res 2,(hl)		;803c
L_803E:
	bit 1,(hl)		;803e   ; en pausa: nada mas
	ret nz			;8040
L_8041:
	call limpia_copia		;8041   ; el mezclador y los volumenes a cero en la copia
	ld ix,0e40eh		;8044   ; en pausa: solo el canal 6 (0xE40E)
	ld b,001h		;8048
	ld a,(0e342h)		;804a
	bit 2,(hl)		;804d
	jr nz,L_8057		;804f
	ld b,005h		;8051   ; si no, los 5 canales de 0xE350
	ld ix,0e350h		;8053
L_8057:
	ld a,(ix+000h)		;8057   ; canal parado (+0 = 0): el siguiente
	ld d,a			;805a
	ld e,(ix+009h)		;805b   ; canal +0x09 banderas de efectos
	and a			;805e
	jp z,L_80D5		;805f
	bit 0,e		;8062   ; con tempo fraccionario (+9 bit 0): +0x13 += +0x12 y solo con acarreo avanza
	exx			;8064
	jr z,L_8072		;8065
	ld a,(ix+012h)		;8067   ; canal +0x12 tempo fraccionario (paso)
	add a,(ix+013h)		;806a   ; canal +0x13 tempo fraccionario (acumulado)
	ld (ix+013h),a		;806d   ; canal +0x13 tempo fraccionario (acumulado)
	jr nc,L_8089		;8070
L_8072:
	dec (ix+00dh)		;8072   ; el tempo: cada +5 cuadros
	jr nz,L_8089		;8075
	ld a,(ix+005h)		;8077   ; canal +0x05 divisor del tempo
	ld (ix+00dh),a		;807a   ; canal +0x0D cuenta del tempo
	inc (ix+00ah)		;807d   ; un paso mas de la nota; acabada, la orden siguiente (b1:8122)
	ld a,(ix+00ah)		;8080   ; canal +0x0A cuenta de la nota
	cp (ix+00bh)		;8083   ; canal +0x0B duracion de la nota
	call z,ordenes		;8086   ; ordenes: lee del canal
L_8089:
	call envolvente		;8089   ; la envolvente (b1:8388)
	exx			;808c
	bit 2,d		;808d   ; portamento (+0 bit 2)
	exx			;808f
	call nz,portamento		;8090   ; portamento: el periodo va hacia el destino
	call vibrato		;8093   ; el vibrato (b1:83DB)
	exx			;8096
	bit 1,d		;8097   ; el ruido (+0 bit 1)
	exx			;8099
	call nz,ruido		;809a   ; ruido: el periodo del ruido
	exx			;809d
	bit 7,e		;809e   ; el barrido (+9 bit 7)
	exx			;80a0
	call nz,barrido		;80a1   ; barrido: el periodo
	call a_registros		;80a4   ; a la copia de los registros (b1:84B7)
L_80A7:
	exx			;80a7   ; +9 bit 5: el barrido de volumen
	bit 5,e		;80a8
	jp z,L_80D5		;80aa
	ld a,(ix+018h)		;80ad   ; canal +0x18 barrido (paso)
	add a,(ix+019h)		;80b0   ; canal +0x19 barrido (acumulado)
	ld (ix+019h),a		;80b3   ; canal +0x19 barrido (acumulado)
	jr nc,L_80D5		;80b6
	ld a,(ix+001h)		;80b8   ; canal +0x01 volumen
	cp (ix+01ah)		;80bb   ; canal +0x1A barrido (tope)
	jp nz,L_80C6		;80be
	set 1,e		;80c1
	jp L_80D5		;80c3
L_80C6:
	res 1,e		;80c6
	ld a,(ix+001h)		;80c8   ; canal +0x01 volumen
	dec a			;80cb
	bit 4,e		;80cc
	jr nz,L_80D2		;80ce
	add a,002h		;80d0
L_80D2:
	ld (ix+001h),a		;80d2   ; canal +0x01 volumen
L_80D5:
	ld (ix+009h),e		;80d5   ; canal +0x09 banderas de efectos
	ld de,00026h		;80d8   ; el canal siguiente (0x26 bytes)
	add ix,de		;80db
	dec b			;80dd
	jp nz,L_8057		;80de
	ld hl,0e343h		;80e1   ; los 11 registros del PSG desde la copia de 0xE343
	sub a			;80e4
L_80E5:
	ld e,(hl)			;80e5
	call 00093h		;80e6   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;80e9
	inc a			;80ea
	cp 00bh		;80eb
	jp nz,L_80E5		;80ed
	ret			;80f0
barrido:		; el periodo (+0x16) sube o baja en periodo >> (+0x1B); hasta 0x1000 o hasta 0
	ld a,(ix+01bh)		;80f1   ; canal +0x1B desplazamiento del barrido
	ld c,(ix+016h)		;80f4   ; canal +0x16 periodo (bajo)
	ld b,(ix+017h)		;80f7   ; canal +0x17 periodo (alto)
	ld h,b			;80fa
	ld l,c			;80fb
L_80FC:
	srl b		;80fc   ; periodo >> (+0x1B) veces
	rr c		;80fe   ; >> 1
	dec a			;8100
	jp nz,L_80FC		;8101
	exx			;8104   ; baja o sube?
	bit 6,e		;8105   ; +9 bit 6: baja; si no, sube
	exx			;8107
	jr nz,L_8113		;8108
	add hl,bc			;810a   ; sube: hasta 0x1000
	ld a,h			;810b   ; ya en 0x1000: se queda en 0
	cp 010h		;810c
	jr c,L_811B		;810e
	jp L_8118		;8110
L_8113:
	and a			;8113   ; baja: hasta 0
	sbc hl,bc		;8114
	jr nc,L_811B		;8116
L_8118:
	ld hl,00000h		;8118
L_811B:
	ld (ix+016h),l		;811b   ; canal +0x16 periodo (bajo)
	ld (ix+017h),h		;811e   ; canal +0x17 periodo (alto)
	ret			;8121
ordenes:		; lee del canal: menos de 0x80 una nota (b1:82C3), 0xB0 o mas un silencio (b1:82BE), 0x80-0xAF una orden de la tabla b1:8142
	ld e,(ix+007h)		;8122   ; canal +0x07 puntero de lectura (bajo)
	ld d,(ix+008h)		;8125   ; canal +0x08 puntero de lectura (alto)
	dec de			;8128
L_8129:
	inc de			;8129
	ld a,(de)			;812a   ; el byte
	bit 7,a		;812b   ; menor de 0x80: una nota
	jp z,nota		;812d   ; nota: la nota
	cp 0b0h		;8130   ; 0xB0-0xFF: silencio
	jp nc,silencio		;8132   ; silencio: la nota de antes
	inc de			;8135   ; 0x80-0xAF: la orden (b1:85A3 lee la tabla b1:8142); vuelve a b1:8129
	ld hl,l8129h		;8136   ; la vuelta, a la orden siguiente
	push hl			;8139
	ld bc,08142h		;813a   ; la tabla de ordenes
	call tabla_hl		;813d   ; tabla_hl: HL = la palabra A*2 de la tabla BC
	ld a,(de)			;8140   ; A = el byte que sigue a la orden
	jp (hl)			;8141

; ----------------------------------------------------------------------
; DATOS ordenes_sonido: las ordenes 0x80-0x9C: 0x80 salta (b1:817C, la
;   vuelta), 0x81 repite (8183), 0x82 acaba (8193), 0x83 vibrato (819C), 0x84
;   portamento (81A4), 0x85 espera al cuadro siguiente (8197), 0x86 avisa y
;   acaba (818D), 0x87 volumen (8201), 0x88 envolvente (81A0), 0x89 transporte
;   (81BC), 0x8A volumen + (81ED), 0x8B pide otro sonido (8538), 0x8C nada
;   (8181), 0x8D escribe en la ficha (81C7), 0x8E-0x8F ruido (81D6, 81DD),
;   0x90 banderas (81E9), 0x91 aviso (8205), 0x92 tabla (820B), 0x93 barrido
;   de volumen (821E), 0x94 barrido (8244), 0x95 salta si (8260), 0x96 tempo
;   fraccionario (8269), 0x97 percusion (827B), 0x98-0x99 bit 4 (8291),
;   0x9A-0x9C copia (829B)
;   0x8142..0x817c  (58 bytes)
DATA_ordenes_sonido:
	defw 0817ch,08183h,08193h,0819ch,081a4h,08197h,0818dh,08201h	; 8142
	defw 081a0h,081bch,081edh,08538h,08181h,081c7h,081d6h,081ddh	; 8152
	defw 081e9h,08205h,0820bh,0821eh,08244h,08260h,08269h,0827bh	; 8162
	defw 08291h,08291h,0829bh,0829bh,0829bh	; 8172

; ======================================================================
; CODIGO 0x817c..0x8512  (918 bytes)
; ======================================================================


orden_salta:		; orden 0x80: salta a la palabra que sigue (la vuelta de la musica)
	ld l,a			;817c
	inc de			;817d
	ld a,(de)			;817e
	ld h,a			;817f
	ex de,hl			;8180
orden_nada:		; deja DE en la orden
	dec de			;8181
	ret			;8182
orden_repite:		; orden 0x81: un contador de la ficha (byte que sigue); mientras no llegue a 0, salta
	call dir_ficha		;8183   ; dir_ficha: HL = IX + A
	inc de			;8186
	dec (hl)			;8187
	ld a,(de)			;8188
	jr nz,orden_salta		;8189
	inc de			;818b
	ret			;818c
orden_acaba_aviso:		; apunta el numero del sonido (+0x1C) en 0xE340 y acaba
	ld a,(ix+01ch)		;818d   ; canal +0x1C numero de sonido
	ld (0e340h),a		;8190
orden_acaba:		; orden 0x82: el canal se para (+0 = 0)
	ld (ix+000h),000h		;8193   ; canal +0x00 banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)
orden_espera:		; orden 0x85: deja el canal hasta el cuadro siguiente
	pop hl			;8197
	pop hl			;8198
	jp L_80A7		;8199
orden_vibrato:		; orden 0x83: +3 (el vibrato) = A
	ld (ix+003h),a		;819c   ; canal +0x03 vibrato (tabla b1:86EE)
	ret			;819f
orden_envolvente:		; orden 0x88: +2 (la envolvente) = A
	ld (ix+002h),a		;81a0   ; canal +0x02 envolvente (tabla b1:873B)
	ret			;81a3
orden_portamento:		; orden 0x84: la velocidad (+0x1F) y +0 bit 2; 0 lo quita
	and a			;81a4
	jr z,L_81B7		;81a5
	ld (ix+01fh),a		;81a7   ; canal +0x1F velocidad del portamento
	set 2,(ix+000h)		;81aa   ; canal +0x00 banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)
	ld a,0ffh		;81ae
	ld (ix+017h),a		;81b0   ; canal +0x17 periodo (alto)
	ld (ix+016h),a		;81b3   ; canal +0x16 periodo (bajo)
	ret			;81b6
L_81B7:
	res 2,(ix+000h)		;81b7   ; canal +0x00 banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)
	ret			;81bb
orden_transporte:		; orden 0x89: +4 (transporte) += A; 0 lo pone a 0
	and a			;81bc
	jp z,L_81C3		;81bd
	add a,(ix+004h)		;81c0   ; canal +0x04 transporte (semitonos)
L_81C3:
	ld (ix+004h),a		;81c3   ; canal +0x04 transporte (semitonos)
	ret			;81c6
orden_ficha:		; escribe en la ficha el byte que sigue
	call dir_ficha		;81c7   ; dir_ficha: HL = IX + A
	inc de			;81ca
	ld a,(de)			;81cb
	ld (hl),a			;81cc
	ret			;81cd
dir_ficha:		; HL = IX + A
	ld c,a			;81ce
	ld b,000h		;81cf
	push ix		;81d1   ; HL = IX
	pop hl			;81d3
	add hl,bc			;81d4
	ret			;81d5
orden_ruido:		; +0x1D = A
	ld (ix+01dh),a		;81d6   ; canal +0x1D barrido del ruido
	and a			;81d9
	jr z,L_81E5		;81da
	ret			;81dc
orden_ruido_suma:		; +0x1E += A (en 32)
	and a			;81dd
	jr z,L_81E5		;81de
	add a,(ix+01eh)		;81e0   ; canal +0x1E periodo del ruido
	and 01fh		;81e3
L_81E5:
	ld (ix+01eh),a		;81e5   ; canal +0x1E periodo del ruido
	ret			;81e8
orden_banderas:		; +0 = A
	ld (ix+000h),a		;81e9   ; canal +0x00 banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)
	ret			;81ec
orden_volumen_suma:		; orden 0x8A: +1 (volumen) += A, entre 0 y 15
	ld b,(ix+001h)		;81ed   ; canal +0x01 volumen
	bit 7,a		;81f0
	jr z,L_81FA		;81f2
	add a,b			;81f4
	jr c,orden_volumen		;81f5
	sub a			;81f7
	jr orden_volumen		;81f8
L_81FA:
	add a,b			;81fa
	cp 010h		;81fb
	jr c,orden_volumen		;81fd
	ld a,00fh		;81ff
orden_volumen:		; orden 0x87: +1 (volumen) = A
	ld (ix+001h),a		;8201   ; canal +0x01 volumen
	ret			;8204
orden_aviso:		; 0xE340 |= A
	ld hl,0e340h		;8205
	or (hl)			;8208
	ld (hl),a			;8209
	ret			;820a
orden_tabla:		; +4 += la entrada (+0x10) - 1 de la tabla que sigue
	ld c,a			;820b   ; C = A, B = el byte que sigue: BC = la tabla
	inc de			;820c
	ld a,(de)			;820d
	ld b,a			;820e
	ld l,(ix+010h)		;820f   ; canal +0x10 indice de la tabla de 0x820B
	dec l			;8212   ; la entrada +0x10 - 1
	ld h,000h		;8213
	add hl,bc			;8215
	ld a,(hl)			;8216   ; se suma al transporte
	add a,(ix+004h)		;8217   ; canal +0x04 transporte (semitonos)
	ld (ix+004h),a		;821a   ; canal +0x04 transporte (semitonos)
	ret			;821d
orden_barrido_vol:		; +0x1A, +0x18 y los bits 4-5 de +9
	ld b,(ix+009h)		;821e   ; canal +0x09 banderas de efectos
	res 1,b		;8221
	res 4,b		;8223
	bit 7,a		;8225
	jr z,L_822B		;8227
	set 4,b		;8229
L_822B:
	and 00fh		;822b
	ld (ix+01ah),a		;822d   ; canal +0x1A barrido (tope)
	inc de			;8230
	ld a,(de)			;8231
	ld (ix+018h),a		;8232   ; canal +0x18 barrido (paso)
	ld (ix+019h),000h		;8235   ; canal +0x19 barrido (acumulado)
	set 5,b		;8239
	and a			;823b
	jr nz,L_8240		;823c
	res 5,b		;823e
L_8240:
	ld (ix+009h),b		;8240   ; canal +0x09 banderas de efectos
	ret			;8243
orden_barrido:		; +0x1B y los bits 6-7 de +9
	ld b,(ix+009h)		;8244   ; canal +0x09 banderas de efectos
	res 6,b		;8247
	bit 7,a		;8249
	jr z,L_824F		;824b
	set 6,b		;824d
L_824F:
	set 7,b		;824f
	and 07fh		;8251
	jr z,L_825A		;8253
	ld (ix+01bh),a		;8255   ; canal +0x1B desplazamiento del barrido
	jr L_825C		;8258
L_825A:
	res 7,b		;825a
L_825C:
	ld (ix+009h),b		;825c   ; canal +0x09 banderas de efectos
	ret			;825f
orden_salta_si:		; salta si +9 bit 1
	bit 1,(ix+009h)		;8260   ; canal +0x09 banderas de efectos
	jp z,orden_salta		;8264   ; orden_salta: orden 0x80
	inc de			;8267
	ret			;8268
orden_tempo:		; el tempo fraccionario (+0x12) y +9 bit 0
	res 0,(ix+009h)		;8269   ; canal +0x09 banderas de efectos
	and a			;826d
	ret z			;826e
	set 0,(ix+009h)		;826f   ; canal +0x09 banderas de efectos
	ld (ix+012h),a		;8273   ; canal +0x12 tempo fraccionario (paso)
	ld (ix+013h),080h		;8276   ; canal +0x13 tempo fraccionario (acumulado)
	ret			;827a
orden_percusion:		; la tabla de percusion (+0x22, +0x23) y +9 bit 3
	ld (ix+022h),a		;827b   ; canal +0x22 tabla de percusion (bajo)
	ld l,a			;827e
	inc de			;827f
	ld a,(de)			;8280
	ld (ix+023h),a		;8281   ; canal +0x23 tabla de percusion (alto)
	or l			;8284
	jr z,L_828C		;8285
	set 3,(ix+009h)		;8287   ; canal +0x09 banderas de efectos
	ret			;828b
L_828C:
	res 3,(ix+009h)		;828c   ; canal +0x09 banderas de efectos
	ret			;8290
orden_cambia_bit4:		; +0 bit 4 al reves
	ld a,(ix+000h)		;8291   ; canal +0x00 banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)
	xor 010h		;8294
	ld (ix+000h),a		;8296   ; canal +0x00 banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)
	dec de			;8299
	ret			;829a
orden_copia:		; copia unos valores del canal 0 al 1
	ld a,(0e359h)		;829b   ; el canal 1 copia del 0 los bits 4-5 de +9...
	and 030h		;829e   ; los bits 4-5 de +9 del canal 0 al 1
	ld c,a			;82a0
	ld a,(0e37fh)		;82a1   ; en el canal 1
	and 0cfh		;82a4
	or c			;82a6
	ld (0e37fh),a		;82a7
	ld a,(0e36ah)		;82aa   ; ...la voz del PSG...
	ld (0e390h),a		;82ad   ; la voz
	ld a,(0e368h)		;82b0   ; ...y el periodo del ruido
	ld (0e38eh),a		;82b3   ; el periodo del ruido
	ld a,(0e369h)		;82b6   ; el periodo del ruido
	ld (0e38fh),a		;82b9
	dec de			;82bc
	ret			;82bd
silencio:		; la nota de antes (+0x0C) sin periodo
	ld a,(ix+00ch)		;82be   ; canal +0x0C la nota de antes
	jr L_82C7		;82c1
nota:		; la nota (+0x0C): su periodo (b1:8375); con portamento, el destino; la duracion: E0 + byte, E1-FF de la tabla b1:86D2, o la de siempre (+0x0E)
	ld (ix+00ch),a		;82c3   ; canal +0x0C la nota de antes
	inc de			;82c6
L_82C7:
	call periodo		;82c7   ; periodo: BC = el periodo de la nota A + transporte
	jr z,L_82EF		;82ca   ; silencio: sin portamento
	bit 2,(ix+000h)		;82cc   ; canal +0x00 banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)
	jr z,L_82EF		;82d0
	ld a,(ix+017h)		;82d2   ; canal +0x17 periodo (alto)
	ld l,(ix+016h)		;82d5   ; canal +0x16 periodo (bajo)
	cp l			;82d8   ; el periodo de antes...
	jr nz,L_82E1		;82d9
	cp 0ffh		;82db
	jr nz,L_82E1		;82dd
	ld a,b			;82df
	ld l,c			;82e0
L_82E1:
	ld (ix+015h),b		;82e1   ; ...el destino es el nuevo y se parte del de antes
	ld (ix+014h),c		;82e4   ; canal +0x14 periodo destino (bajo)
	ld (ix+017h),a		;82e7   ; canal +0x17 periodo (alto)
	ld (ix+016h),l		;82ea   ; canal +0x16 periodo (bajo)
	jr L_82F5		;82ed
L_82EF:
	ld (ix+017h),b		;82ef   ; sin portamento: directo
	ld (ix+016h),c		;82f2   ; canal +0x16 periodo (bajo)
L_82F5:
	ld a,(de)			;82f5   ; la duracion: 0xE0 + byte, 0xE1-0xFF tabla, menor la de siempre
	cp 0e0h		;82f6
	jp nc,L_8301		;82f8
	ld a,(ix+00eh)		;82fb   ; canal +0x0E duracion por defecto
	jp L_8314		;82fe
L_8301:
	sub 0e0h		;8301
	jr nz,L_830A		;8303
	inc de			;8305
	ld a,(de)			;8306
	jp L_8313		;8307
L_830A:
	dec a			;830a   ; 0xE1-0xFF: la duracion de la tabla b1:86D2
	ld hl,086d2h		;830b
	ld c,a			;830e
	ld b,000h		;830f
	add hl,bc			;8311
	ld a,(hl)			;8312
L_8313:
	inc de			;8313
L_8314:
	ld (ix+00bh),a		;8314   ; la duracion y el puntero
	ld (ix+00eh),a		;8317   ; canal +0x0E duracion por defecto
	ld (ix+008h),d		;831a   ; canal +0x08 puntero de lectura (alto)
	ld (ix+007h),e		;831d   ; canal +0x07 puntero de lectura (bajo)
	ld a,(ix+005h)		;8320   ; canal +0x05 divisor del tempo
	ld (ix+00dh),a		;8323   ; canal +0x0D cuenta del tempo
	sub a			;8326
	ld (ix+00ah),a		;8327   ; canal +0x0A cuenta de la nota
	ld (ix+021h),a		;832a   ; canal +0x21 paso del vibrato
	bit 4,(ix+000h)		;832d   ; canal +0x00 banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)
	jr z,L_8339		;8331
	ld a,(ix+00fh)		;8333   ; canal +0x0F volumen que sale
	and a			;8336
	jr nz,L_833C		;8337
L_8339:
	ld (ix+020h),a		;8339   ; canal +0x20 paso de la envolvente
L_833C:
	bit 3,(ix+009h)		;833c   ; con percusion (+9 bit 3): el siguiente de la tabla (0 = salta)
	jr z,L_836C		;8340
	ld h,(ix+023h)		;8342   ; canal +0x23 tabla de percusion (alto)
	ld l,(ix+022h)		;8345   ; canal +0x22 tabla de percusion (bajo)
L_8348:
	ld a,(hl)			;8348   ; la percusion siguiente
	and a			;8349
	jr nz,L_8353		;834a
	inc hl			;834c   ; 0: la palabra siguiente es la tabla otra vez (vuelta)
	ld a,(hl)			;834d   ; HL = la palabra de (HL)
	inc hl			;834e
	ld h,(hl)			;834f
	ld l,a			;8350
	jr L_8348		;8351
L_8353:
	inc hl			;8353   ; la percusion (+0x1E) y sus bits 6-7 a +0 bits 0-1 (tono, ruido)
	ld (ix+023h),h		;8354   ; canal +0x23 tabla de percusion (alto)
	ld (ix+022h),l		;8357   ; canal +0x22 tabla de percusion (bajo)
	ld (ix+01eh),a		;835a   ; canal +0x1E periodo del ruido
	rlca			;835d
	rlca			;835e
	rlca			;835f
	and 003h		;8360
	ld b,a			;8362
	ld a,(ix+000h)		;8363   ; canal +0x00 banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)
	and 0fch		;8366
	or b			;8368
	ld (ix+000h),a		;8369   ; canal +0x00 banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)
L_836C:
	exx			;836c
	ld d,(ix+000h)		;836d   ; canal +0x00 banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)
	ld e,(ix+009h)		;8370   ; canal +0x09 banderas de efectos
	exx			;8373
	ret			;8374
periodo:		; BC = el periodo de la nota A + transporte (+4) en la tabla b1:85AD; 0 = silencio
	ld bc,00000h		;8375   ; 0: silencio (periodo 0)
	and a			;8378   ; la nota 0: silencio
	ret z			;8379
	add a,(ix+004h)		;837a   ; la nota + el transporte
	dec a			;837d   ; -1
	add a,a			;837e   ; por 2: palabras
	ld c,a			;837f
	ld hl,085adh		;8380   ; la tabla de periodos
	add hl,bc			;8383   ; su entrada
	ld c,(hl)			;8384   ; BC = el periodo
	inc hl			;8385
	ld b,(hl)			;8386   ; el periodo alto
	ret			;8387
envolvente:		; el volumen del paso (+0x20) de la envolvente +2 (tabla b1:873B) + el volumen del canal - 15
	ld a,(ix+002h)		;8388   ; canal +0x02 envolvente (tabla b1:873B)
	add a,a			;838b   ; la envolvente (+2) * 2; 0: el volumen del canal tal cual
	jp z,L_83AF		;838c   ; 0: sin envolvente
	ld hl,0873bh		;838f   ; la tabla de la envolvente (b1:873B)
	ld c,a			;8392   ; su entrada
	ld b,000h		;8393
	add hl,bc			;8395
	ld c,(hl)			;8396   ; BC = la tabla de la envolvente
	inc hl			;8397
	ld b,(hl)			;8398
	ld d,(ix+020h)		;8399   ; canal +0x20 paso de la envolvente
	call paso_tabla		;839c   ; paso_tabla: A = el paso D de la tabla BC
	inc d			;839f   ; el paso siguiente
	ld (ix+020h),d		;83a0   ; canal +0x20 paso de la envolvente
	add a,(ix+001h)		;83a3   ; canal +0x01 volumen
	sub 00fh		;83a6   ; volumen + paso - 15, sin bajar de 0
	jr nc,L_83AB		;83a8
	sub a			;83aa   ; menor que 0: 0
L_83AB:
	ld (ix+00fh),a		;83ab   ; canal +0x0F volumen que sale
	ret			;83ae
L_83AF:
	ld a,(ix+001h)		;83af   ; canal +0x01 volumen
	jr L_83AB		;83b2
paso_tabla:		; A = el paso D de la tabla BC: 0x80 se queda, 0x81 n vuelve n pasos, 0x82 al principio
	ld l,d			;83b4   ; HL = la tabla + el paso
	ld h,000h		;83b5   ; HL = la tabla + el paso
	add hl,bc			;83b7   ; HL = tabla + paso
	ld a,(hl)			;83b8
	bit 7,a		;83b9   ; menos de 0x80: el valor
	ret z			;83bb
	cp 080h		;83bc   ; 0x80: se queda en el paso de antes
	jp nz,L_83C5		;83be
	dec d			;83c1   ; se queda en el de antes
	dec hl			;83c2
	ld a,(hl)			;83c3
	ret			;83c4
L_83C5:
	cp 081h		;83c5   ; 0x81 n: vuelve n pasos atras
	jp nz,L_83D4		;83c7   ; 0x82?
	inc hl			;83ca
	ld a,d			;83cb   ; vuelve n pasos
	sub (hl)			;83cc   ; vuelve n pasos
	ld d,a			;83cd
	ld l,d			;83ce
	ld h,000h		;83cf
	add hl,bc			;83d1
	ld a,(hl)			;83d2
	ret			;83d3
L_83D4:
	cp 082h		;83d4   ; 0x82: vuelve al principio
	ret nz			;83d6
	ld d,000h		;83d7
	ld a,(bc)			;83d9
	ret			;83da
vibrato:		; el paso (+0x21) del vibrato +3 (tabla b1:86EE) suma o resta al periodo
	ld a,(ix+003h)		;83db   ; canal +0x03 vibrato (tabla b1:86EE)
	ld e,a			;83de   ; E = el vibrato (bit 7: hacia abajo; bit 6: sin pasar de octava)
	and 03fh		;83df   ; el numero (6 bits)
	add a,a			;83e1
	ret z			;83e2
	ld hl,086eeh		;83e3   ; la tabla del vibrato (b1:86EE)
	ld c,a			;83e6   ; su entrada
	ld b,000h		;83e7
	add hl,bc			;83e9
	ld c,(hl)			;83ea   ; BC = la tabla del vibrato
	inc hl			;83eb
	ld b,(hl)			;83ec
	ld d,(ix+021h)		;83ed   ; canal +0x21 paso del vibrato
	call paso_tabla		;83f0   ; paso_tabla: A = el paso D de la tabla BC
	inc d			;83f3   ; el paso siguiente
	ld (ix+021h),d		;83f4   ; canal +0x21 paso del vibrato
	bit 7,e		;83f7   ; bit 7: negativo
	jp z,L_83FE		;83f9
	cpl			;83fc   ; negativo
	inc a			;83fd
L_83FE:
	cp 080h		;83fe
	ld b,000h		;8400
	ld c,a			;8402
	jr c,L_8406		;8403
	dec b			;8405
L_8406:
	ld l,(ix+016h)		;8406   ; canal +0x16 periodo (bajo)
	ld h,(ix+017h)		;8409   ; canal +0x17 periodo (alto)
	ld a,h			;840c   ; HL = 0?
	or l			;840d   ; periodo 0: nada
	ret z			;840e
	ld a,h			;840f   ; la octava de antes
	sbc hl,bc		;8410   ; periodo - el vibrato
	bit 6,e		;8412   ; +bit 6: sin cambiar de octava (el byte alto se queda)
	jr z,L_8425		;8414
	cp h			;8416   ; cambia de octava: la deja en la de antes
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
	ld (ix+016h),l		;8425   ; canal +0x16 periodo (bajo)
	ld (ix+017h),h		;8428   ; canal +0x17 periodo (alto)
	ret			;842b
portamento:		; el periodo va hacia el destino (+0x14, +0x15) en +0x1F
	ld b,(ix+015h)		;842c   ; canal +0x15 periodo destino (alto)
	ld c,(ix+014h)		;842f   ; canal +0x14 periodo destino (bajo)
	ld h,(ix+017h)		;8432   ; canal +0x17 periodo (alto)
	ld l,(ix+016h)		;8435   ; canal +0x16 periodo (bajo)
	ld a,l			;8438   ; periodo 0: nada
	or h			;8439
	ret z			;843a
	push hl			;843b   ; ya en el destino: nada
	sbc hl,bc		;843c
	pop hl			;843e
	ret z			;843f
	ld a,(ix+01fh)		;8440   ; canal +0x1F velocidad del portamento
	bit 7,a		;8443   ; bit 7: proporcional a la diferencia
	jr nz,L_8475		;8445
	jr c,L_8452		;8447   ; baja hacia el destino
	cpl			;8449   ; hacia abajo: el periodo - velocidad
	inc a			;844a
	add a,l			;844b
	ld l,a			;844c
	jr c,L_8467		;844d   ; sin pasar de 0
	dec h			;844f
	jr L_8467		;8450
L_8452:
	add a,l			;8452   ; sube hacia el destino
	ld l,a			;8453
	jr nc,L_8457		;8454
	inc h			;8456
L_8457:
	push hl			;8457   ; ya ha llegado (o pasado) al destino?
	and a			;8458
	sbc hl,bc		;8459
	pop hl			;845b
	jr z,L_846E		;845c
	jr c,L_846E		;845e
L_8460:
	ld (ix+017h),b		;8460   ; canal +0x17 periodo (alto)
	ld (ix+016h),c		;8463   ; canal +0x16 periodo (bajo)
	ret			;8466
L_8467:
	push hl			;8467
	and a			;8468
	sbc hl,bc		;8469
	pop hl			;846b
	jr c,L_8460		;846c
L_846E:
	ld (ix+017h),h		;846e   ; canal +0x17 periodo (alto)
	ld (ix+016h),l		;8471   ; canal +0x16 periodo (bajo)
	ret			;8474
L_8475:
	push af			;8475
	and 07fh		;8476
	ld d,b			;8478
	ld e,c			;8479
L_847A:
	srl d		;847a   ; el paso: la diferencia >> (velocidad & 0x7F)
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
ruido:		; el periodo del ruido: suma +0x1D o sigue al del tono
	ld a,(ix+01dh)		;848c   ; canal +0x1D barrido del ruido
	and a			;848f
	ret z			;8490
	bit 7,a		;8491
	jr nz,L_849C		;8493
	add a,(ix+01eh)		;8495   ; canal +0x1E periodo del ruido
	ld (ix+01eh),a		;8498   ; canal +0x1E periodo del ruido
	ret			;849b
L_849C:
	ld a,(ix+016h)		;849c   ; canal +0x16 periodo (bajo)
	rrca			;849f
	rrca			;84a0
	and 01fh		;84a1
	ld (ix+01eh),a		;84a3   ; canal +0x1E periodo del ruido
	ret			;84a6
limpia_copia:		; el mezclador (0xB8) y los volumenes a cero
	ld a,0b8h		;84a7   ; el mezclador: sin tono ni ruido en las 3 voces
	ld (0e34ah),a		;84a9
	sub a			;84ac   ; los tres volumenes a 0
	ld (0e34bh),a		;84ad
	ld (0e34ch),a		;84b0
	ld (0e34dh),a		;84b3
	ret			;84b6
a_registros:		; el canal a su voz del PSG (+6): mezclador (b1:8515 / 8512), volumen y periodo en la copia
	ld b,(ix+000h)		;84b7   ; canal +0x00 banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)
	bit 5,b		;84ba
	call nz,limpia_copia		;84bc   ; limpia_copia: el mezclador
	ld a,b			;84bf
	and 003h		;84c0
	ret z			;84c2
	ld e,(ix+016h)		;84c3   ; canal +0x16 periodo (bajo)
	ld d,(ix+017h)		;84c6   ; canal +0x17 periodo (alto)
	ld a,e			;84c9
	or d			;84ca
	jr nz,L_84D0		;84cb
	ld (ix+00fh),a		;84cd   ; canal +0x0F volumen que sale
L_84D0:
	bit 0,b		;84d0
	jr nz,L_84D7		;84d2
	ld de,00000h		;84d4
L_84D7:
	ld a,(ix+006h)		;84d7   ; canal +0x06 voz del PSG (0-2)
	ld c,a			;84da   ; C = la voz
	bit 1,b		;84db   ; +0 bit 1: con ruido
	ld b,000h		;84dd
	jr nz,L_84EF		;84df
	ld hl,08515h		;84e1   ; sin ruido: el bit de ruido de la voz a 1 en el mezclador
	add hl,bc			;84e4
	ld a,(0e34ah)		;84e5
	or (hl)			;84e8
	ld (0e34ah),a		;84e9
	jp L_8500		;84ec
L_84EF:
	ld a,(ix+01eh)		;84ef   ; con ruido: el periodo del ruido (registro 6) y su bit a 0
	ld (0e349h),a		;84f2
	ld hl,08512h		;84f5
	add hl,bc			;84f8
	ld a,(0e34ah)		;84f9
	and (hl)			;84fc
	ld (0e34ah),a		;84fd
L_8500:
	ld hl,0e34bh		;8500   ; el volumen de la voz (registros 8-10)
	add hl,bc			;8503   ; el volumen
	ld a,(ix+00fh)		;8504   ; canal +0x0F volumen que sale
	ld (hl),a			;8507
	sla c		;8508   ; el periodo de la voz (registros 0-5)
	ld hl,0e343h		;850a   ; el periodo
	add hl,bc			;850d
	ld (hl),e			;850e
	inc hl			;850f
	ld (hl),d			;8510
	ret			;8511

; ----------------------------------------------------------------------
; DATOS mezclador: las mascaras del mezclador por voz
;   0x8512..0x8518  (6 bytes)
DATA_mezclador:
	defb 0f7h,0efh,0dfh,008h,010h,020h	; 8512

; ======================================================================
; CODIGO 0x8518..0x85ad  (149 bytes)
; ======================================================================


calla_todo:		; (funcion 0) 0xE342 = 0 y calla
	sub a			;8518
	ld (0e342h),a		;8519
calla:		; (funcion 2) los 6 canales parados y el mezclador a 0xBF
	push ix		;851c
	ld ix,0e350h		;851e
	ld de,00026h		;8522
	ld b,006h		;8525
	sub a			;8527
L_8528:
	ld (ix+000h),a		;8528   ; canal +0x00 banderas del canal (bits 0-1 tono/ruido, 2 portamento, 4, 5 mezclador)
	add ix,de		;852b
	djnz L_8528		;852d
	pop ix		;852f
	ld a,007h		;8531
	ld e,0bfh		;8533
	jp 00093h		;8535   ; BIOS WRTPSG - Writes data to PSG-register
pide_sonido:		; (funcion 3) el sonido A con las interrupciones cerradas
	push bc			;8538   ; guarda los registros
	push de			;8539
	push hl			;853a
	push ix		;853b   ; y IX
	di			;853d   ; sin interrupciones mientras se cambian los canales
	call pide		;853e   ; pide: la cabecera del sonido A
	ei			;8541   ; abiertas otra vez
	pop ix		;8542
	pop hl			;8544
	pop de			;8545
	pop bc			;8546
	ret			;8547
pide:		; la cabecera del sonido A (tabla b1:8854): cuantos canales y, por cada uno, su numero y 9 bytes; si el canal tiene un sonido con +0 bit 6 (prioridad), no se pisa
	ld c,a			;8548   ; C = el sonido
	add a,a			;8549
	ld e,a			;854a   ; DE = A
	ld d,000h		;854b
	ld hl,08854h		;854d   ; la tabla de sonidos (b1:8854)
	add hl,de			;8550
	ld e,(hl)			;8551   ; DE = la palabra de (HL)
	inc hl			;8552
	ld d,(hl)			;8553
	ex de,hl			;8554
pide_hl:		; la cabecera de HL (0: es codigo, salta a HL)
	ld a,(hl)			;8555
	inc hl			;8556
	and a			;8557
	jr nz,L_855B		;8558
	jp (hl)			;855a
L_855B:
	ld b,a			;855b
L_855C:
	ld a,(hl)			;855c   ; el numero de canal...
	inc hl			;855d
	push hl			;855e
	ld d,a			;855f   ; ...por 0x26
	add a,a			;8560   ; * 4
	add a,a			;8561   ; A * 0x26: (8A + A) * 2 + A, * 2
	add a,a			;8562
	add a,d			;8563
	add a,a			;8564
	add a,d			;8565
	add a,a			;8566
	ld e,a			;8567   ; DE = A
	ld d,000h		;8568
	ld hl,0e350h		;856a   ; IX = el canal (0xE350 + n * 0x26)
	add hl,de			;856d
	push hl			;856e   ; IX = el canal
	pop ix		;856f
	ex de,hl			;8571
	pop hl			;8572
	ld a,(hl)			;8573   ; el primer byte de los 9: 0 = el canal se para
	and a			;8574   ; 0: se para
	jr z,L_859E		;8575
	ld a,(de)			;8577   ; el canal ocupado por un sonido con prioridad (+0 bit 6): no se pisa
	bit 6,a		;8578
	ret nz			;857a
	ld (ix+01ch),c		;857b   ; el numero del sonido en +0x1C
	ld a,b			;857e
	ld bc,00009h		;857f   ; los 9 bytes de la cabecera a la ficha
	ldir		;8582
	ld b,a			;8584   ; B = los canales que quedan
	ld c,(ix+01ch)		;8585   ; canal +0x1C numero de sonido
	sub a			;8588   ; contadores a 0 y el tempo a 1
	ld (ix+009h),a		;8589   ; canal +0x09 banderas de efectos
	ld (ix+00ah),a		;858c   ; canal +0x0A cuenta de la nota
	ld (ix+01dh),a		;858f   ; canal +0x1D barrido del ruido
	ld (ix+01eh),a		;8592   ; canal +0x1E periodo del ruido
	inc a			;8595
	ld (ix+00dh),a		;8596   ; canal +0x0D cuenta del tempo
	ld (ix+00bh),a		;8599   ; canal +0x0B duracion de la nota
	jr L_85A0		;859c
L_859E:
	ld (de),a			;859e   ; el canal se para
	inc hl			;859f
L_85A0:
	djnz L_855C		;85a0   ; el canal siguiente
	ret			;85a2
tabla_hl:		; HL = la palabra A*2 de la tabla BC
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
; DATOS periodos (tramo): los periodos del PSG de cada nota (palabras)
;   0x85ad..0x869d  (240 bytes)  de 0x85ad..0x86d2 (293 bytes)
DATA_periodos:
	defw 00ffch,00f1ch,00e40h,00d74h,00cb4h,00bfch,00b50h,00aach,00a14h,00984h,008fch,00878h	; 85ad
	defw 007feh,0078eh,00720h,006bah,0065ah,005feh,005a8h,00556h,0050ah,004c2h,0047eh,0043ch	; 85c5
	defw 003ffh,003c7h,00390h,0035dh,0032dh,002ffh,002d4h,002abh,00285h,00261h,0023fh,0021eh	; 85dd
	defw 001ffh,001e3h,001c8h,001aeh,00196h,0017fh,0016ah,00155h,00142h,00130h,0011fh,0010fh	; 85f5
	defw 000ffh,000f1h,000e4h,000d7h,000cbh,000bfh,000b5h,000aah,000a1h,00098h,0008fh,00087h	; 860d
	defw 0007fh,00078h,00072h,0006bh,00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h,00043h	; 8625
	defw 0003fh,0003ch,00039h,00035h,00032h,0002fh,0002dh,0002ah,00028h,00026h,00023h,00021h	; 863d
	defw 0001fh,0001eh,0001ch,0001ah,00019h,00017h,00016h,00015h,00014h,00013h,00011h,00010h	; 8655
	defw 0000fh,0000fh,0000eh,0000dh,0000ch,0000bh,0000bh,0000ah,0000ah,00009h,00008h,00008h	; 866d
	defw 00007h,00007h,00007h,00006h,00006h,00005h,00005h,00005h,00005h,00004h,00004h,00004h	; 8685

; ======================================================================
; CODIGO 0x869d..0x86d2  (53 bytes)
; ======================================================================


pausa_sonido:		; (funcion 5) 0xE342 bit 0 (sonido de pausa) y bit 1
	ld a,003h		;869d
L_869F:
	ld (0e342h),a		;869f
	ret			;86a2
sigue_sonido:		; (funcion 4) 0xE342 bit 1 a 0
	ld a,001h		;86a3
	jr L_869F		;86a5
sonido_40_b:		; pide el sonido 0x40 con las interrupciones cerradas: para los canales 0-2 y lo pide
	di			;86a7   ; sin interrupciones
	push bc			;86a8
	push de			;86a9
	push ix		;86aa
	ld de,00026h		;86ac   ; los canales 0-2...
	ld b,003h		;86af
	ld ix,0e350h		;86b1   ; ...desde 0xE350
L_86B5:
	set 5,(ix+009h)		;86b5   ; canal +0x09 banderas de efectos
	set 4,(ix+009h)		;86b9   ; canal +0x09 banderas de efectos
	ld (ix+019h),000h		;86bd   ; canal +0x19 barrido (acumulado)
	ld (ix+01ah),000h		;86c1   ; canal +0x1A barrido (tope)
	ld (ix+018h),a		;86c5   ; canal +0x18 barrido (paso)
	add ix,de		;86c8
	djnz L_86B5		;86ca
	pop ix		;86cc
	pop de			;86ce
	pop bc			;86cf
	ei			;86d0
	ret			;86d1

; ----------------------------------------------------------------------
; DATOS duraciones: las duraciones de 0xE1-0xFF
;   0x86d2..0x86ee  (28 bytes)
DATA_duraciones:
	defb 001h,002h,003h,004h,006h,008h,00ch,010h,018h,020h,030h,040h,060h,080h,0c0h,000h	; 86d2  ......... 0@`...
	defb 009h,012h,01eh,024h,02ah,048h,054h,090h,00fh,036h,021h,03ch	; 86e2  ...$*HT..6!<

; ----------------------------------------------------------------------
; DATOS vibratos: las tablas de vibrato (palabras) y sus pasos
;   0x86ee..0x873b  (77 bytes)
DATA_vibratos:
	defb 04eh,05ah,0f8h,086h,001h,087h,023h,087h,030h,087h,002h,001h,000h,0ffh,0feh,0ffh	; 86ee  NZ....#.0.......
	defb 000h,001h,082h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,0feh	; 870e  ................
	defb 000h,000h,001h,081h,008h,000h,000h,000h,001h,000h,000h,000h,000h,000h,0ffh,000h	; 871e  ................
	defb 000h,082h,008h,00ch,010h,00ch,008h,000h,0f8h,0f4h,0f0h,0f4h,0f8h	; 872e  .............

; ----------------------------------------------------------------------
; DATOS envolventes: las tablas de envolvente
;   0x873b..0x8844  (265 bytes)
DATA_envolventes:
	defb 000h,082h,053h,087h,081h,087h,08ch,087h,095h,087h,0bdh,087h,0cch,087h,0cfh,087h	; 873b  ..S.............
	defb 0edh,087h,0fah,087h,037h,088h,0d8h,088h,000h,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 874b  ....7...........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00eh,00eh,00dh,00dh	; 875b  ................
	defb 00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah,009h,009h,009h,009h,008h,008h,008h	; 876b  ................
	defb 007h,007h,005h,005h,000h,080h,00fh,00eh,00dh,00ch,00bh,00ah,008h,006h,004h,000h	; 877b  ................
	defb 080h,00fh,00dh,00bh,00ah,00ah,00ah,008h,000h,080h,00fh,00fh,00eh,00eh,00dh,00dh	; 878b  ................
	defb 00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ah,00ah,00ah,009h,009h	; 879b  ................
	defb 009h,008h,008h,008h,007h,007h,007h,006h,006h,006h,005h,005h,004h,004h,003h,003h	; 87ab  ................
	defb 000h,080h,00dh,00eh,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00ah,009h,008h	; 87bb  ................
	defb 080h,000h,00fh,080h,008h,00ch,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 87cb  ................
	defb 00fh,00fh,00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00dh,00ch,00ch,00ch,00bh,00bh	; 87db  ................
	defb 00ah,080h,008h,00bh,00dh,00eh,00fh,00fh,00fh,00eh,00dh,00ch,00bh,00ah,080h,00fh	; 87eb  ................
	defb 00fh,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh	; 87fb  ................
	defb 00bh,00bh,00bh,00bh,00bh,00bh,00ah,00ah,00ah,00ah,009h,009h,009h,009h,008h,008h	; 880b  ................
	defb 008h,008h,007h,007h,007h,007h,006h,006h,006h,006h,005h,005h,005h,005h,004h,004h	; 881b  ................
	defb 004h,004h,003h,003h,003h,003h,002h,002h,002h,002h,001h,080h,00ah,00ch,00eh,00fh	; 882b  ................
	defb 00fh,00fh,00eh,00eh,00eh,00dh,00dh,00ch,080h	; 883b  .........

; ----------------------------------------------------------------------
; DATOS cabecera_pausa: el sonido de la pausa
;   0x8844..0x8854  (16 bytes)
DATA_cabecera_pausa:
	defb 001h,005h,001h,00fh,002h,000h,010h,002h,000h,04fh,088h,025h,0e2h,027h,029h,02ch	; 8844  .........O.%.'),

; ----------------------------------------------------------------------
; DATOS sonidos: las cabeceras de los 66 sonidos (0x00-0x41)
;   0x8854..0x88d8  (132 bytes)
DATA_sonidos:
	defw 08231h,088f3h,089f3h,08b6dh,08c09h,08d54h,08e3eh,0a4b0h	; 8854
	defw 0a5f9h,0a6edh,0a7bbh,0a865h,0a99dh,0aadfh,09309h,093c6h	; 8864
	defw 094bah,09567h,0969eh,09759h,0a1dbh,09870h,08fa2h,09021h	; 8874
	defw 0909ah,0917bh,09212h,0ac0eh,0ad48h,09a31h,09a5eh,09ac4h	; 8884
	defw 09be7h,09e5dh,09e74h,09e8dh,09ea6h,09ebfh,09ee5h,09ef7h	; 8894
	defw 09f11h,09f29h,09f40h,09f57h,09f78h,09f92h,09fbbh,09fceh	; 88a4
	defw 09fe2h,09ffah,0a010h,0a025h,0a045h,0a05ah,0a07bh,0a090h	; 88b4
	defw 0a0bdh,0a101h,0a11ah,0a134h,0a14ch,0a165h,0a17eh,0a195h	; 88c4
	defw 0a1aeh,0a1c5h	; 88d4

; ----------------------------------------------------------------------
; DATOS partituras: las partituras de los canales de los 66 sonidos (ordenes
;   0x80-0x9C, notas, duraciones)
;   0x88d8..0xaf14  (9788 bytes)
DATA_partituras:
	defb 00ch,00ch,00ch,00dh,00dh,00dh,00eh,00eh,00eh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 88d8  ................
	defb 00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00ah,00ah,080h,003h,000h,001h,00eh,009h	; 88e8  ................
	defb 000h,004h,002h,000h,012h,089h,001h,001h,00ah,004h,000h,0f8h,002h,001h,07ch,089h	; 88f8  ..............|.
	defb 002h,001h,00eh,004h,000h,0ech,002h,002h,0b2h,089h,035h,0e5h,031h,0e7h,031h,031h	; 8908  ..........5.1.11
	defb 0e5h,033h,035h,036h,0e7h,035h,033h,031h,035h,0e5h,031h,0e7h,031h,031h,0e5h,033h	; 8918  .356.5315.1.11.3
	defb 035h,033h,0ebh,03ah,0e5h,036h,0e7h,036h,036h,0e5h,038h,03ah,03dh,0e7h,03ch,03ah	; 8928  53.:.6.66.8:=.<:
	defb 038h,03dh,0e5h,03bh,03dh,03fh,040h,03fh,03dh,03bh,03ch,0e9h,03fh,040h,0e5h,03fh	; 8938  8=..=?@?=.<.?@.?
	defb 0e7h,03dh,03fh,0e5h,040h,0e7h,03fh,0e9h,03bh,044h,0e5h,042h,0e7h,040h,040h,0e5h	; 8948  .=?.@.?..D.B.@@.
	defb 042h,044h,042h,0e9h,03fh,03dh,0e5h,038h,0e7h,035h,035h,0e5h,036h,038h,03bh,036h	; 8958  BDB.?=.8.55.68.6
	defb 0e7h,033h,033h,0e5h,035h,036h,038h,035h,0e7h,031h,031h,0e5h,033h,035h,033h,0e9h	; 8968  .33.5685.11.353.
	defb 02fh,080h,012h,089h,08dh,010h,020h,031h,0e3h,03dh,038h,031h,02ch,038h,031h,03dh	; 8978  /..... 1.=81,81=
	defb 092h,092h,089h,081h,010h,07fh,089h,080h,07ch,089h,002h,000h,0feh,000h,002h,000h	; 8988  ........|.......
	defb 0feh,000h,0feh,000h,0ffh,000h,005h,000h,0feh,000h,0f9h,000h,0fdh,002h,001h,000h	; 8998  ................
	defb 002h,000h,007h,000h,0feh,000h,002h,000h,0feh,000h,08dh,010h,006h,025h,0e5h,031h	; 89a8  .............%.1
	defb 02ch,025h,038h,02ch,031h,025h,092h,0e4h,089h,081h,010h,0b5h,089h,025h,031h,02ch	; 89b8  ,%8,1%.......%1,
	defb 025h,027h,033h,02eh,027h,089h,0ffh,08dh,010h,009h,025h,031h,02ch,025h,038h,02ch	; 89c8  %'3.'.....%1,%8,
	defb 031h,025h,092h,0eah,089h,081h,010h,0d2h,089h,080h,0b2h,089h,001h,002h,007h,0feh	; 89d8  1%..............
	defb 002h,0feh,002h,0feh,002h,0feh,0feh,0ffh,005h,0feh,0f9h,003h,000h,001h,00fh,00ah	; 89e8  ................
	defb 000h,0fbh,002h,000h,012h,08ah,001h,001h,00eh,009h,000h,0fbh,002h,001h,0bbh,08ah	; 89f8  ................
	defb 002h,001h,00eh,009h,000h,0fbh,002h,002h,020h,08bh,000h,0ebh,000h,000h,000h,000h	; 8a08  ........ .......
	defb 000h,000h,000h,08dh,010h,002h,031h,0e9h,038h,033h,0e5h,000h,0e3h,044h,044h,0f4h	; 8a18  ......1.83...DD.
	defb 031h,0e9h,038h,03dh,0f2h,038h,0e3h,036h,038h,0e9h,034h,03bh,039h,0e7h,03bh,03dh	; 8a28  1.8=.8.68.4.9..=
	defb 039h,039h,0e9h,040h,040h,0f2h,03bh,0e3h,039h,03bh,0e9h,081h,010h,099h,08ah,08dh	; 8a38  99.@@...9.......
	defb 010h,002h,02ch,0e7h,031h,036h,0e5h,035h,033h,031h,033h,0ebh,02ch,0e7h,031h,036h	; 8a48  ..,.16.5313.,.16
	defb 0e5h,035h,033h,031h,038h,0ebh,031h,0e7h,038h,03dh,0e5h,03bh,03ah,036h,038h,0e9h	; 8a58  .5318.1.8=..:68.
	defb 033h,036h,0e5h,035h,033h,031h,035h,033h,031h,030h,02fh,0ebh,089h,00ch,081h,010h	; 8a68  36.5315310/.....
	defb 04ah,08ah,089h,0e8h,000h,0ebh,087h,00dh,000h,0e7h,041h,03dh,038h,000h,0ebh,000h	; 8a78  J.........A=8...
	defb 0e7h,042h,03fh,03bh,000h,0ebh,000h,047h,0e9h,045h,044h,042h,087h,00fh,080h,01bh	; 8a88  .B?....G.EDB....
	defb 08ah,03dh,044h,042h,0e7h,041h,03fh,03bh,03dh,0e9h,044h,042h,0e5h,000h,0e3h,047h	; 8a98  .=DB.A?.=.DB...G
	defb 047h,0f4h,040h,0e9h,047h,045h,0e7h,047h,049h,045h,047h,0e9h,040h,044h,0e9h,042h	; 8aa8  G.@.GE.GIEG.@D.B
	defb 080h,01eh,08ah,08dh,010h,004h,02ch,0e7h,031h,036h,0e5h,035h,033h,031h,033h,0e7h	; 8ab8  ......,.16.5313.
	defb 035h,036h,033h,02ch,031h,036h,0e5h,035h,033h,031h,038h,0e9h,033h,02fh,0e7h,034h	; 8ac8  563,16.5318.3/.4
	defb 039h,0e5h,038h,036h,034h,036h,0e7h,038h,039h,036h,034h,0e7h,039h,03eh,0e5h,03dh	; 8ad8  9.8646.8964.9>.=
	defb 03bh,039h,03bh,0e7h,03dh,03eh,03bh,092h,069h,08bh,081h,010h,0beh,08ah,08dh,010h	; 8ae8  .9..=>..i.......
	defb 008h,025h,0f1h,025h,0e3h,025h,0f1h,025h,0e3h,025h,0f1h,025h,0e3h,025h,0f1h,025h	; 8af8  .%.%.%.%.%.%.%.%
	defb 0e3h,023h,0f1h,023h,0e3h,023h,0f1h,023h,0e3h,023h,0f1h,023h,0e3h,023h,0f1h,023h	; 8b08  .#.#.#.#.#.#.#.#
	defb 0e3h,081h,010h,0f9h,08ah,080h,0bbh,08ah,08dh,010h,030h,025h,0e4h,025h,025h,025h	; 8b18  ..........0%.%%%
	defb 0e7h,025h,0e4h,025h,025h,025h,0e7h,092h,039h,08bh,081h,010h,023h,08bh,080h,020h	; 8b28  .%.%%%..9...#..
	defb 08bh,0f6h,0feh,002h,0feh,002h,0feh,002h,0feh,002h,0feh,002h,0feh,002h,0feh,002h	; 8b38  ................
	defb 0feh,002h,002h,003h,002h,005h,0feh,002h,0feh,0f6h,002h,003h,002h,005h,0feh,002h	; 8b48  ................
	defb 0feh,0f6h,002h,003h,002h,005h,0feh,002h,0feh,0f6h,002h,003h,002h,005h,0feh,002h	; 8b58  ................
	defb 0feh,0f4h,00ch,0f4h,00ch,003h,000h,001h,00dh,009h,000h,000h,005h,000h,08ch,08bh	; 8b68  ................
	defb 001h,001h,00dh,004h,000h,000h,005h,001h,0c0h,08bh,002h,001h,00fh,00bh,000h,000h	; 8b78  ................
	defb 005h,002h,0f4h,08bh,038h,0e4h,044h,043h,038h,044h,043h,038h,044h,043h,038h,044h	; 8b88  ....8.DC8DC8DC8D
	defb 043h,039h,045h,044h,039h,045h,044h,039h,045h,044h,039h,045h,044h,03bh,047h,046h	; 8b98  C9ED9ED9ED9ED.GF
	defb 03bh,047h,046h,03bh,047h,046h,03bh,047h,046h,03ch,048h,047h,03ch,048h,047h,03ch	; 8ba8  .GF.GF.GF<HG<HG<
	defb 048h,047h,048h,047h,046h,080h,08ch,08bh,03dh,0e4h,038h,03ch,03dh,038h,03ch,03dh	; 8bb8  HGHGF...=.8<=8<=
	defb 038h,03ch,03dh,038h,03ch,03eh,038h,03dh,03eh,038h,03dh,03eh,038h,03dh,03eh,038h	; 8bc8  8<=8<>8=>8=>8=>8
	defb 03dh,040h,039h,03fh,040h,039h,03fh,040h,039h,03fh,040h,039h,03fh,042h,03bh,041h	; 8bd8  =@9?@9?@9?@9?B.A
	defb 042h,03bh,041h,042h,03bh,041h,042h,03bh,041h,080h,0c0h,08bh,025h,0e7h,028h,02bh	; 8be8  B.AB.AB.A...%.(+
	defb 02ch,026h,025h,024h,0e9h,028h,0e7h,02bh,02eh,02fh,030h,02fh,02eh,0e9h,080h,0f4h	; 8bf8  ,&%$.(.+./0/....
	defb 08bh,003h,000h,001h,00fh,009h,000h,0f7h,002h,000h,028h,08ch,001h,001h,00eh,002h	; 8c08  ..........(.....
	defb 000h,0f7h,002h,001h,0c5h,08ch,002h,001h,00fh,004h,000h,0f7h,002h,002h,029h,08dh	; 8c18  ..............).
	defb 03fh,0e5h,041h,03dh,041h,03ch,041h,03ah,041h,038h,041h,036h,041h,038h,041h,03ah	; 8c28  ?.A=A<A:A8A6A8A:
	defb 041h,03ch,0ebh,03fh,0e5h,041h,03dh,041h,03ch,041h,03ah,041h,038h,041h,036h,041h	; 8c38  A<.?.A=A<A:A8A6A
	defb 035h,041h,033h,041h,035h,0ebh,036h,0e5h,035h,033h,035h,036h,035h,036h,038h,03ah	; 8c48  5A3A5.6.5356568:
	defb 038h,03ah,03ch,03dh,03ch,03dh,03fh,03ch,0e9h,035h,036h,0e5h,035h,033h,035h,036h	; 8c58  8:<=<=?<.56.5356
	defb 035h,036h,038h,03ah,038h,03ah,03ch,03dh,03ch,03dh,03fh,041h,0e9h,048h,088h,00ah	; 8c68  568:8:<=<=?A.H..
	defb 08ah,0ffh,042h,0e5h,041h,03fh,042h,041h,03fh,042h,041h,042h,041h,03fh,042h,041h	; 8c78  ..B.A?BA?BABA?BA
	defb 03fh,042h,041h,041h,03fh,03dh,041h,03fh,03dh,041h,03fh,041h,03fh,03dh,041h,03fh	; 8c88  ?BAA?=A?=A?A?=A?
	defb 03dh,041h,03fh,042h,041h,03fh,042h,041h,03fh,042h,041h,042h,041h,03fh,042h,041h	; 8c98  =A?BA?BA?BABA?BA
	defb 03fh,042h,041h,044h,042h,041h,044h,042h,041h,044h,042h,042h,041h,03fh,042h,041h	; 8ca8  ?BADBADBADBBA?BA
	defb 03fh,042h,03fh,08ah,001h,088h,009h,041h,0e9h,048h,080h,028h,08ch,08dh,010h,002h	; 8cb8  ?B?....A.H.(....
	defb 033h,0e3h,035h,031h,035h,030h,035h,02eh,035h,02ch,035h,02ah,035h,029h,035h,027h	; 8cc8  3.51505.5,5*5)5'
	defb 035h,02ah,029h,02ch,029h,02eh,029h,030h,029h,031h,029h,033h,029h,035h,029h,036h	; 8cd8  5*),).)0)1)3)5)6
	defb 029h,035h,029h,038h,02ch,03ch,030h,041h,035h,044h,038h,041h,035h,03ch,030h,038h	; 8ce8  )5)8,<0A5D8A5<08
	defb 02ch,081h,010h,0c8h,08ch,08dh,010h,00fh,033h,027h,03ah,02eh,033h,027h,03fh,033h	; 8cf8  ,.......3':.3'?3
	defb 033h,027h,03ah,02eh,033h,027h,033h,03fh,092h,01ah,08dh,081h,010h,000h,08dh,080h	; 8d08  3':.3'3?........
	defb 0c5h,08ch,0feh,0ffh,0feh,002h,000h,001h,000h,0ffh,000h,001h,002h,000h,0feh,002h	; 8d18  ................
	defb 000h,08dh,010h,015h,01dh,0e5h,029h,01dh,029h,01dh,029h,01dh,029h,092h,03fh,08dh	; 8d28  ......).).).).?.
	defb 081h,010h,02ch,08dh,080h,029h,08dh,000h,0ffh,0feh,002h,000h,001h,000h,0ffh,000h	; 8d38  ..,..)..........
	defb 001h,002h,000h,0feh,002h,000h,0feh,000h,000h,000h,000h,000h,003h,000h,001h,00eh	; 8d48  ................
	defb 00ah,043h,00ch,002h,000h,073h,08dh,001h,001h,00dh,00ah,000h,000h,002h,001h,0c3h	; 8d58  .C...s..........
	defb 08dh,002h,001h,00eh,009h,000h,000h,002h,002h,0efh,08dh,035h,0e9h,033h,035h,031h	; 8d68  ...........5.351
	defb 033h,031h,033h,0ebh,036h,0e9h,035h,036h,033h,035h,0f4h,035h,0e7h,033h,0f4h,033h	; 8d78  313.6.5635.5.3.3
	defb 0e7h,031h,0f4h,030h,0e7h,02eh,0e9h,036h,035h,0ebh,03ah,0e9h,035h,0e7h,03ah,038h	; 8d88  .1.0...65.:.5.:8
	defb 0ebh,03ch,0e9h,038h,03bh,0f4h,03ah,0e7h,038h,036h,035h,033h,035h,0ebh,033h,0f4h	; 8d98  .<.8..:.86535.3.
	defb 033h,0e7h,036h,0ebh,089h,00ch,000h,0f1h,042h,0e3h,041h,03fh,03dh,03ch,03ah,038h	; 8da8  3.6.....B.A?=<:8
	defb 036h,035h,033h,031h,030h,02eh,089h,0f4h,080h,073h,08dh,02ah,0e7h,02eh,031h,035h	; 8db8  65310....s.*..15
	defb 031h,02eh,02ah,02eh,029h,02ch,030h,033h,030h,02ch,029h,02ch,02fh,033h,036h,03bh	; 8dc8  1.*.),030,),/36.
	defb 036h,033h,02fh,033h,02ch,031h,035h,038h,02ch,02fh,033h,036h,02ah,02eh,031h,036h	; 8dd8  63/3,158,/36*.16
	defb 031h,036h,03ah,031h,080h,0c3h,08dh,08dh,010h,002h,01eh,0e9h,025h,0e7h,01eh,01eh	; 8de8  16:1........%...
	defb 0e9h,025h,0e7h,01eh,01dh,0e9h,024h,01dh,0ebh,023h,0e9h,027h,0e7h,023h,023h,0e9h	; 8df8  .%....$..#.'.##.
	defb 027h,0e7h,023h,025h,0e9h,029h,0e7h,025h,027h,025h,023h,027h,01eh,0ebh,081h,010h	; 8e08  '.#%.).%'%#'....
	defb 032h,08eh,089h,018h,042h,0e3h,041h,03fh,03dh,03ch,03ah,038h,036h,035h,033h,031h	; 8e18  2...B.A?=<:86531
	defb 030h,02eh,02ch,02ah,029h,089h,000h,080h,0efh,08dh,089h,00ch,042h,0e7h,03dh,042h	; 8e28  0.,*).......B.=B
	defb 046h,089h,000h,080h,0f2h,08dh,003h,002h,001h,00fh,004h,000h,00ch,002h,000h,05dh	; 8e38  F..............]
	defb 08eh,003h,001h,00ch,004h,000h,000h,002h,001h,0c7h,08eh,004h,001h,00eh,004h,000h	; 8e48  ................
	defb 000h,002h,002h,061h,08fh,02ch,0e3h,000h,035h,0e5h,000h,0e3h,033h,031h,0e5h,033h	; 8e58  ...a.,..5...31.3
	defb 035h,036h,02ch,0e3h,000h,033h,0e5h,000h,0e3h,031h,030h,0e5h,031h,033h,035h,02ch	; 8e68  56,..3...10.135,
	defb 0e3h,000h,035h,0e5h,000h,0e3h,033h,031h,0e5h,033h,035h,036h,02ch,0e3h,000h,033h	; 8e78  ..5...31.356,..3
	defb 0e5h,000h,0e3h,031h,030h,0e5h,031h,0e7h,031h,033h,0f1h,036h,0e5h,035h,0e3h,033h	; 8e88  ...10.1.13.6.5.3
	defb 0e5h,035h,0e7h,031h,0e3h,000h,02ch,000h,033h,0f1h,036h,0e5h,035h,0e3h,033h,0e5h	; 8e98  .5.1..,.3.6.5.3.
	defb 035h,0e7h,038h,033h,0f1h,036h,0e5h,035h,0e3h,033h,0e5h,035h,0e7h,031h,0e3h,000h	; 8ea8  5.83.6.5.3.5.1..
	defb 02ch,000h,034h,034h,000h,034h,034h,0e5h,033h,031h,0e7h,031h,080h,05dh,08eh,031h	; 8eb8  ,.44.44.31.1.].1
	defb 0e5h,031h,0e3h,031h,031h,0e5h,031h,0e3h,031h,033h,0e5h,033h,0e3h,033h,033h,0e5h	; 8ec8  .1.11.1.13.3.33.
	defb 02ch,0e5h,02ch,0e3h,02ch,02ch,0e5h,02ch,0e3h,02ch,031h,0e5h,031h,0e3h,031h,03dh	; 8ed8  ,.,.,,.,.,1.1.1=
	defb 031h,031h,0e5h,031h,0e3h,031h,031h,0e5h,031h,0e3h,031h,033h,0e5h,033h,0e3h,033h	; 8ee8  11.1.11.1.13.3.3
	defb 033h,0e5h,02ch,0e5h,02ch,0e3h,02ch,02ch,0e5h,02ch,0e3h,02ch,031h,0e5h,031h,0e3h	; 8ef8  3.,.,.,,.,.,1.1.
	defb 031h,031h,0e5h,03dh,0e3h,031h,02fh,0e5h,02fh,0e3h,02fh,02fh,0e5h,02fh,0e3h,02fh	; 8f08  11.=.1/././/././
	defb 031h,0e5h,031h,0e3h,031h,031h,0e5h,031h,0e3h,031h,02fh,0e5h,02fh,0e3h,02fh,02fh	; 8f18  1.1.11.1.1/././/
	defb 0e5h,02fh,0e3h,02fh,031h,0e5h,031h,0e3h,031h,031h,0e5h,03dh,0e3h,031h,02fh,0e5h	; 8f28  ././1.1.11.=.1/.
	defb 02fh,0e3h,02fh,02fh,0e5h,02fh,0e3h,02fh,031h,0e5h,031h,0e3h,031h,031h,0e5h,031h	; 8f38  /.//././1.1.11.1
	defb 0e3h,031h,02fh,0e5h,02fh,0e3h,02fh,02fh,0e5h,02fh,0e3h,02fh,031h,0e5h,031h,0e3h	; 8f48  .1/././/././1.1.
	defb 031h,031h,0e5h,03dh,0e3h,031h,080h,0c7h,08eh,019h,0e5h,025h,019h,025h,01bh,027h	; 8f58  11.=.1.....%.%.'
	defb 033h,020h,02ch,020h,02ch,025h,019h,031h,019h,025h,019h,025h,01bh,027h,033h,020h	; 8f68  3 , ,%.1.%.%.'3
	defb 02ch,020h,02ch,019h,025h,025h,019h,017h,023h,017h,023h,019h,025h,019h,025h,017h	; 8f78  , ,.%%..#.#.%.%.
	defb 023h,017h,023h,019h,025h,031h,025h,017h,023h,017h,023h,019h,025h,019h,025h,015h	; 8f88  #.#.%1%.#.#.%.%.
	defb 021h,015h,014h,019h,025h,031h,025h,080h,061h,08fh,003h,000h,001h,00fh,002h,000h	; 8f98  !...%1%.a.......
	defb 0fbh,002h,000h,0c1h,08fh,001h,001h,00ch,006h,044h,0efh,002h,001h,0e7h,08fh,002h	; 8fa8  .........D......
	defb 003h,00fh,002h,000h,0fbh,002h,002h,0f7h,08fh,096h,0efh,022h,0e5h,023h,022h,023h	; 8fb8  ...........".#"#
	defb 022h,023h,022h,023h,01fh,020h,01fh,020h,01fh,020h,01fh,020h,025h,026h,025h,026h	; 8fc8  "#"#. . . . %&%&
	defb 025h,026h,025h,026h,027h,028h,027h,028h,027h,028h,027h,028h,080h,0c3h,08fh,096h	; 8fd8  %&%&'('('('(....
	defb 0efh,084h,010h,031h,0ebh,038h,034h,03bh,03ah,036h,039h,033h,080h,0ebh,08fh,096h	; 8fe8  ...1.84.:693....
	defb 0efh,097h,012h,090h,08dh,010h,004h,016h,0e5h,016h,016h,016h,016h,016h,016h,016h	; 8ff8  ................
	defb 092h,01dh,090h,081h,010h,0ffh,08fh,080h,0fch,08fh,066h,066h,020h,020h,066h,020h	; 9008  ..........ff  f
	defb 066h,066h,000h,012h,090h,0fbh,002h,006h,0fdh,003h,000h,001h,00eh,004h,000h,018h	; 9018  ff..............
	defb 002h,000h,040h,090h,001h,001h,00dh,004h,000h,00ch,002h,001h,064h,090h,002h,001h	; 9028  ..@.........d...
	defb 00eh,004h,000h,000h,002h,002h,086h,090h,031h,0e5h,02ch,033h,02ch,030h,031h,02ch	; 9038  ........1.,3,01,
	defb 035h,02ch,036h,02ch,033h,035h,02ch,033h,02ch,031h,02ch,033h,02ch,030h,031h,02ch	; 9048  5,6,35,3,1,3,01,
	defb 035h,02ch,036h,02ch,033h,035h,02ch,033h,02ch,080h,040h,090h,025h,0e7h,02ch,029h	; 9058  5,6,35,3,.@.%.,)
	defb 035h,033h,031h,030h,033h,031h,030h,02eh,031h,030h,02eh,02ch,000h,025h,02ch,029h	; 9068  5310310.10.,.%,)
	defb 035h,033h,031h,030h,033h,036h,035h,036h,038h,035h,0ebh,080h,064h,090h,020h,0e9h	; 9078  5310365685..d. .
	defb 02ch,029h,02ah,027h,02ah,029h,025h,020h,02ch,029h,02ah,027h,030h,02ch,000h,080h	; 9088  ,)*'*)% ,)*'0,..
	defb 086h,090h,003h,000h,001h,00eh,006h,041h,018h,001h,000h,0b9h,090h,001h,001h,00ch	; 9098  .......A........
	defb 006h,041h,018h,001h,001h,0e8h,090h,002h,001h,00eh,008h,000h,018h,001h,002h,04dh	; 90a8  .A.............M
	defb 091h,096h,09ah,025h,0e7h,027h,029h,029h,02ah,029h,029h,027h,025h,024h,025h,022h	; 90b8  ...%.'))*))'%$%"
	defb 025h,027h,029h,029h,02ah,029h,02ch,02ah,029h,029h,0f6h,027h,0e7h,029h,02ah,02ah	; 90c8  %'))*),*)).'.)**
	defb 02ch,02eh,02eh,02ch,02ah,02ah,029h,027h,029h,0f6h,025h,027h,0f8h,080h,0bbh,090h	; 90d8  ,..,**)').%'....
	defb 096h,09ah,000h,0f2h,025h,0e7h,027h,029h,029h,02ah,029h,029h,027h,025h,024h,025h	; 90e8  ....%.'))*))'%$%
	defb 022h,025h,027h,029h,029h,02ah,029h,02ch,02ah,029h,029h,0e5h,029h,02eh,029h,029h	; 90f8  "%'))*),*)).).))
	defb 029h,030h,029h,000h,0e7h,000h,027h,029h,02ah,02ah,02ch,02eh,02eh,02ch,02ah,02ah	; 9108  )0)...')**,..,**
	defb 029h,027h,029h,0e5h,02ch,031h,029h,02ch,031h,029h,02ch,031h,029h,02ch,031h,025h	; 9118  )').,1),1),1),1%
	defb 029h,02ch,025h,029h,02ch,025h,029h,02ch,025h,029h,02ch,027h,02bh,02eh,027h,02bh	; 9128  ),%),%),%),'+.'+
	defb 02eh,027h,02bh,02eh,027h,02bh,02eh,033h,037h,03ah,033h,037h,03ah,033h,037h,03ah	; 9138  .'+.'+.37:37:37:
	defb 000h,0f2h,080h,0ech,090h,096h,09ah,08dh,010h,009h,016h,0e7h,019h,01dh,081h,010h	; 9148  ................
	defb 052h,091h,08dh,010h,004h,017h,01bh,01eh,081h,010h,05dh,091h,08dh,010h,004h,019h	; 9158  R.........].....
	defb 01dh,020h,081h,010h,067h,091h,08dh,010h,004h,01bh,01fh,022h,081h,010h,071h,091h	; 9168  . ..g......"..q.
	defb 080h,04fh,091h,002h,000h,001h,00eh,00ah,041h,000h,002h,000h,090h,091h,001h,001h	; 9178  .O......A.......
	defb 00fh,002h,000h,0f4h,002h,001h,0e6h,091h,096h,0cdh,030h,0e5h,031h,0e3h,030h,02eh	; 9188  ..........0.1.0.
	defb 0e5h,030h,0e3h,02eh,02dh,0e5h,029h,02dh,02eh,030h,031h,0e3h,030h,02eh,0e5h,030h	; 9198  .0..-.)-.01.0..0
	defb 0e3h,02eh,02dh,0e5h,035h,035h,035h,030h,031h,0e3h,030h,02eh,0e5h,030h,0e3h,02eh	; 91a8  ..-.55501.0..0..
	defb 02dh,0e5h,029h,02dh,02eh,030h,031h,0e3h,030h,02eh,0e5h,030h,0e3h,02eh,02dh,0e9h	; 91b8  -.)-.01.0..0..-.
	defb 000h,0e5h,02ah,02ch,02eh,030h,031h,033h,031h,030h,0e9h,02dh,000h,0e5h,02ah,02ch	; 91c8  ..*,.01310.-..*,
	defb 02eh,030h,031h,033h,035h,036h,0f2h,038h,0e5h,035h,0e9h,080h,092h,091h,096h,0cdh	; 91d8  .01356.8.5......
	defb 08dh,010h,004h,01dh,0e5h,029h,01dh,029h,01dh,029h,01dh,029h,081h,010h,0ebh,091h	; 91e8  .....).).).)....
	defb 08dh,010h,002h,01eh,02ah,01eh,02ah,01eh,02ah,01eh,02ah,01dh,029h,01dh,029h,01dh	; 91f8  ....*.*.*.*.).).
	defb 029h,01dh,029h,081h,010h,0fbh,091h,080h,0e8h,091h,003h,000h,001h,00fh,009h,000h	; 9208  ).).............
	defb 000h,001h,000h,031h,092h,001h,001h,00eh,009h,000h,0f4h,001h,001h,0c2h,092h,002h	; 9218  ...1............
	defb 003h,00fh,002h,000h,000h,001h,002h,0e9h,092h,096h,089h,025h,0e5h,02ch,0e7h,031h	; 9228  ...........%.,.1
	defb 02fh,0e5h,02ch,0e7h,02bh,0e9h,02ch,025h,0e5h,02ch,0e7h,031h,02fh,0e5h,02ch,0e7h	; 9238  /.,.+.,%.,.1/.,.
	defb 02bh,0e9h,027h,028h,0e5h,025h,0e7h,028h,02ah,0e5h,02bh,0e7h,02ch,02bh,02ah,028h	; 9248  +.'(.%.(*.+.,+*(
	defb 02fh,0e5h,02ch,0e7h,02bh,0e7h,02ah,0e5h,02bh,02ch,02fh,0e7h,02ch,0e5h,02fh,0e7h	; 9258  /.,.+.*.+,/.,./.
	defb 02ch,0e5h,02fh,031h,000h,0e5h,034h,034h,034h,034h,034h,034h,034h,034h,031h,0e9h	; 9268  ,./1..444444441.
	defb 000h,0f2h,000h,0e5h,034h,034h,034h,034h,034h,034h,034h,034h,036h,0e7h,037h,037h	; 9278  ....444444446.77
	defb 0e5h,037h,037h,0e3h,000h,038h,0e5h,037h,0e7h,036h,034h,0e5h,031h,0e7h,03bh,0e9h	; 9288  .77..8.7.64.1...
	defb 038h,038h,0e5h,037h,0e7h,036h,034h,0e5h,031h,0e7h,03bh,0e9h,03ch,03dh,0e5h,03bh	; 9298  88.7.64.1...<=..
	defb 0e7h,038h,037h,0e5h,036h,0e7h,034h,031h,034h,036h,037h,0e5h,036h,0e7h,034h,031h	; 92a8  .87.6.41467.6.41
	defb 0e5h,02fh,0e7h,02ch,02bh,02ah,028h,080h,033h,092h,096h,089h,025h,0e5h,025h,000h	; 92b8  ./.,+*(.3...%.%.
	defb 020h,0e3h,000h,0f1h,023h,0e5h,025h,0e3h,000h,0f1h,028h,0e9h,027h,025h,0e5h,025h	; 92c8   ...#.%...(.'%.%
	defb 000h,020h,0e3h,000h,0f1h,023h,0e5h,025h,0e3h,000h,0f1h,028h,0e9h,02ah,080h,0c4h	; 92d8  . ...#.%...(.*..
	defb 092h,096h,089h,097h,002h,093h,025h,0e5h,025h,088h,004h,025h,088h,002h,025h,000h	; 92e8  ......%.%..%..%.
	defb 025h,088h,004h,025h,088h,002h,025h,080h,0eeh,092h,041h,041h,047h,041h,000h,002h	; 92f8  %..%..%...AAGA..
	defb 093h,003h,000h,001h,00fh,004h,000h,000h,002h,000h,028h,093h,001h,001h,00eh,00ah	; 9308  ..........(.....
	defb 041h,000h,002h,001h,070h,093h,002h,001h,00fh,004h,000h,000h,002h,002h,080h,093h	; 9318  A...p...........
	defb 096h,0abh,025h,0e3h,000h,020h,025h,0e5h,029h,031h,0e3h,030h,02ch,02eh,02ch,02eh	; 9328  ..%.. %.)1.0,.,.
	defb 030h,031h,02ch,027h,000h,023h,027h,0e5h,02ah,033h,0e3h,031h,02fh,031h,033h,036h	; 9338  01,'.#'.*3.1/136
	defb 035h,033h,02fh,031h,000h,02ch,031h,0e5h,035h,038h,036h,035h,031h,000h,0e3h,02fh	; 9348  53/1.,1.58651../
	defb 0e3h,000h,02ah,02fh,0e5h,033h,036h,035h,033h,02fh,000h,0e3h,031h,0e5h,02ch,029h	; 9358  ..*/.3653/..1.,)
	defb 02ch,02fh,02ah,027h,02ah,080h,02ah,093h,096h,0abh,020h,0e9h,025h,023h,027h,025h	; 9368  ,/*'*.*... .%#'%
	defb 029h,027h,023h,025h,023h,080h,072h,093h,096h,0abh,019h,0e3h,000h,019h,01dh,000h	; 9378  )'#%#.r.........
	defb 01dh,020h,0e5h,020h,000h,0f2h,017h,0e3h,000h,017h,01bh,000h,01bh,01eh,0e5h,01eh	; 9388  . . ............
	defb 000h,0f2h,019h,0e3h,000h,019h,01dh,000h,01dh,020h,0e5h,020h,000h,0f2h,017h,0e3h	; 9398  ......... . ....
	defb 000h,017h,01bh,000h,01bh,01eh,0e5h,01eh,000h,0f2h,019h,0e3h,000h,019h,01dh,000h	; 93a8  ................
	defb 01dh,020h,000h,017h,000h,017h,01bh,000h,01bh,01eh,000h,080h,082h,093h,002h,000h	; 93b8  . ..............
	defb 001h,00fh,004h,041h,007h,002h,000h,0dbh,093h,001h,001h,00fh,002h,000h,007h,002h	; 93c8  ...A............
	defb 001h,04fh,094h,096h,0d6h,02ch,0e7h,038h,0e5h,033h,033h,0e3h,035h,036h,0e5h,035h	; 93d8  .O...,.8.33.56.5
	defb 031h,02ch,0e7h,038h,0e5h,033h,03dh,0e3h,03ch,0e5h,03bh,0e3h,038h,0e5h,036h,02ch	; 93e8  1,.8.3=.<...8.6,
	defb 0e7h,038h,0e5h,033h,033h,0e3h,035h,036h,0e5h,035h,031h,034h,0e7h,03bh,0e5h,034h	; 93f8  .8.33.56.514...4
	defb 033h,0e9h,032h,0e7h,039h,0e5h,032h,031h,0e9h,030h,0e5h,032h,034h,036h,0e7h,034h	; 9408  3.2.9.21.0.246.4
	defb 0e5h,032h,030h,033h,035h,037h,039h,0e7h,037h,0e5h,035h,033h,030h,032h,034h,036h	; 9418  .203579.7.530246
	defb 0e7h,034h,0e5h,032h,030h,033h,035h,037h,039h,0e7h,037h,0e5h,035h,033h,036h,034h	; 9428  .4.203579.7.5364
	defb 033h,036h,0e7h,034h,0e3h,033h,036h,0e5h,034h,036h,034h,033h,036h,0e7h,034h,0e3h	; 9438  36.4.36.46436.4.
	defb 033h,036h,0e5h,034h,080h,0ddh,093h,096h,0d6h,08dh,010h,003h,014h,0e5h,020h,0e3h	; 9448  36.4.......... .
	defb 014h,0e3h,014h,0e5h,02ch,0e3h,020h,019h,0e5h,025h,0e3h,019h,019h,0e5h,031h,0e3h	; 9458  ....,. ..%....1.
	defb 025h,081h,010h,054h,094h,08dh,010h,004h,015h,0e3h,021h,015h,021h,015h,0e5h,021h	; 9468  %..T......!.!..!
	defb 092h,0adh,094h,081h,010h,070h,094h,08dh,010h,009h,014h,0e5h,020h,0e3h,014h,014h	; 9478  .....p...... ...
	defb 0e5h,020h,092h,0b1h,094h,081h,010h,082h,094h,017h,0e5h,023h,0e3h,017h,017h,023h	; 9488  . .........#...#
	defb 017h,023h,017h,0e5h,023h,0e3h,017h,017h,0e5h,023h,017h,023h,0e3h,017h,017h,023h	; 9498  .#..#....#.#...#
	defb 017h,023h,080h,051h,094h,003h,0ffh,0ffh,0ffh,0fdh,002h,000h,001h,000h,0ffh,000h	; 94a8  .#.Q............
	defb 001h,000h,003h,000h,001h,00eh,004h,000h,000h,002h,000h,0d9h,094h,001h,001h,00dh	; 94b8  ................
	defb 004h,000h,024h,002h,001h,0f8h,094h,002h,001h,00fh,002h,000h,000h,002h,002h,0fbh	; 94c8  ..$.............
	defb 094h,096h,0deh,032h,0e9h,030h,033h,032h,02eh,0f6h,000h,0e9h,030h,0e7h,032h,0e5h	; 94d8  ...2.032....0.2.
	defb 030h,0f3h,000h,0f4h,029h,0e7h,035h,037h,0e5h,035h,0f3h,000h,0ebh,080h,0dbh,094h	; 94e8  0...).57.5......
	defb 080h,0d9h,094h,096h,0deh,097h,04eh,095h,016h,0e5h,01dh,022h,026h,0e7h,022h,0e5h	; 94f8  ......N...."&.".
	defb 01dh,022h,015h,01dh,022h,026h,0e7h,022h,0e5h,01dh,022h,013h,01dh,022h,026h,0e7h	; 9508  .".."&."..".."&.
	defb 022h,0e5h,01dh,022h,011h,01dh,022h,026h,0e7h,022h,0e5h,01dh,022h,097h,058h,095h	; 9518  "..".."&."..".X.
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 9528  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,097h,05fh,095h,011h,011h,013h,013h,015h	; 9538  ........._......
	defb 015h,016h,016h,080h,0fdh,094h,020h,020h,062h,020h,062h,062h,020h,000h,04eh,095h	; 9548  ......  b bb .N.
	defb 020h,020h,062h,020h,000h,058h,095h,020h,020h,062h,020h,020h,062h,062h,062h,003h	; 9558    b .X.  b  bbb.
	defb 000h,001h,00fh,004h,041h,000h,003h,000h,086h,095h,001h,001h,00dh,002h,000h,018h	; 9568  ....A...........
	defb 003h,001h,00bh,096h,002h,001h,00eh,002h,000h,000h,003h,002h,056h,096h,096h,0dah	; 9578  ............V...
	defb 028h,0e5h,027h,025h,023h,025h,023h,0e3h,025h,0e5h,022h,0e3h,023h,025h,028h,0e5h	; 9588  (.'%#%#.%.".#%(.
	defb 027h,025h,023h,025h,023h,0e3h,025h,0e5h,023h,0e3h,025h,023h,025h,0e9h,000h,0e3h	; 9598  '%#%#.%.#.%#%...
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,028h,0e5h,027h,025h,023h,025h,023h,0e3h,025h	; 95a8  ,,,,,,,(.'%#%#.%
	defb 0e5h,022h,0e3h,023h,025h,028h,0e5h,027h,025h,023h,025h,023h,0e3h,025h,0e5h,025h	; 95b8  .".#%(.'%#%#.%.%
	defb 0e3h,02ch,025h,025h,0ebh,025h,0f2h,027h,0e5h,028h,0f9h,028h,0e3h,02ah,02ch,02ah	; 95c8  .,%%.%.'.(.(.*,*
	defb 0f2h,027h,0e5h,023h,0f9h,023h,0e3h,025h,027h,029h,0e9h,000h,0e3h,02ch,02ch,02ch	; 95d8  .'.#.#.%')...,,,
	defb 02ch,02ch,02ch,02ch,031h,0e5h,02fh,02ch,02ah,031h,0e3h,02fh,0e5h,02ch,02ah,0e3h	; 95e8  ,,,,1./,*1./.,*.
	defb 028h,025h,031h,0e5h,02fh,02ch,02ah,031h,0e3h,02fh,0e5h,02ch,02ah,0e3h,028h,025h	; 95f8  (%1./,*1./.,*.(%
	defb 080h,088h,095h,096h,0dah,08dh,010h,005h,012h,0e3h,012h,0e5h,012h,012h,0e3h,012h	; 9608  ................
	defb 012h,092h,071h,096h,081h,010h,010h,096h,000h,019h,019h,019h,019h,019h,019h,019h	; 9618  ..q.............
	defb 08dh,010h,00bh,012h,0e3h,012h,0e5h,012h,012h,0e3h,012h,012h,092h,076h,096h,081h	; 9628  .............v..
	defb 010h,02bh,096h,000h,020h,020h,020h,020h,020h,020h,020h,08dh,010h,004h,019h,0e3h	; 9638  .+..       .....
	defb 019h,0e5h,019h,019h,0e3h,019h,019h,081h,010h,046h,096h,080h,00dh,096h,096h,0dah	; 9648  .........F......
	defb 097h,097h,096h,08dh,010h,016h,012h,0e3h,01eh,012h,01eh,012h,01eh,012h,01eh,092h	; 9658  ................
	defb 081h,096h,081h,010h,05eh,096h,080h,05bh,096h,0f9h,007h,000h,000h,000h,0f9h,002h	; 9668  ....^..[........
	defb 000h,002h,000h,0fch,000h,007h,000h,000h,000h,0f9h,000h,000h,000h,000h,000h,002h	; 9678  ................
	defb 000h,002h,000h,0fch,000h,007h,000h,000h,000h,0f9h,000h,007h,000h,000h,000h,020h	; 9688  ...............
	defb 020h,064h,020h,000h,097h,096h,003h,000h,001h,00dh,004h,042h,000h,002h,000h,0bdh	; 9698   d ........B....
	defb 096h,001h,001h,00dh,004h,000h,000h,002h,001h,00dh,097h,002h,001h,00dh,004h,000h	; 96a8  ................
	defb 000h,002h,002h,025h,097h,096h,0cdh,08dh,010h,004h,088h,004h,02ah,0e5h,036h,02bh	; 96b8  ...%........*.6+
	defb 037h,02ch,038h,02dh,039h,02ah,036h,02bh,037h,02ch,038h,02dh,039h,088h,00ah,031h	; 96c8  7,8-9*6+7,8-9..1
	defb 038h,036h,037h,0f3h,031h,0e5h,038h,036h,037h,0f3h,000h,0e5h,037h,0e3h,036h,034h	; 96d8  867.1.867...7.64
	defb 000h,033h,000h,032h,000h,031h,000h,030h,000h,02fh,000h,02eh,02fh,02eh,02fh,02eh	; 96e8  .3.2.1.0./.././.
	defb 02fh,02eh,02fh,02eh,02fh,030h,031h,032h,033h,034h,035h,092h,03dh,097h,081h,010h	; 96f8  /././012345.=...
	defb 0c2h,096h,080h,0bfh,096h,096h,0cdh,08dh,010h,018h,01fh,0e5h,01eh,01ch,01bh,01fh	; 9708  ................
	defb 01eh,01ch,01bh,092h,041h,097h,081h,010h,012h,097h,080h,00fh,097h,096h,0cdh,08dh	; 9718  ....A...........
	defb 010h,018h,00dh,0e5h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,092h,041h,097h,081h,010h	; 9728  ............A...
	defb 02ah,097h,080h,027h,097h,0fdh,000h,003h,000h,0fdh,000h,000h,000h,000h,000h,000h	; 9738  *..'............
	defb 000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9748  ................
	defb 000h,003h,000h,001h,00eh,004h,041h,00ch,002h,000h,078h,097h,001h,001h,00fh,002h	; 9758  ......A...x.....
	defb 000h,000h,002h,001h,0a7h,097h,002h,002h,00fh,002h,000h,000h,002h,002h,0d0h,097h	; 9768  ................
	defb 096h,0cdh,022h,0f2h,025h,024h,0e7h,022h,0f2h,027h,025h,0e7h,022h,0f2h,025h,024h	; 9778  ..".%$.".'%.".%$
	defb 0e7h,022h,0f2h,020h,01dh,0e7h,029h,0f6h,000h,0e9h,029h,0e5h,027h,02ch,029h,02eh	; 9788  .". ..)...).',).
	defb 02ch,031h,02eh,0f3h,02ch,0e5h,031h,038h,030h,0fah,038h,0ebh,080h,07ah,097h,096h	; 9798  ,1..,.180.8..z..
	defb 0cdh,016h,0e5h,016h,000h,011h,011h,014h,015h,012h,000h,0e5h,011h,012h,0f1h,000h	; 97a8  ................
	defb 014h,0e7h,000h,0e5h,016h,016h,000h,011h,011h,014h,015h,012h,000h,011h,012h,0f1h	; 97b8  ................
	defb 000h,014h,0e7h,000h,0e5h,080h,0a9h,097h,096h,0cdh,08fh,004h,08dh,010h,003h,087h	; 97c8  ................
	defb 00fh,025h,0e3h,087h,00bh,025h,025h,087h,00fh,025h,025h,087h,00bh,025h,025h,025h	; 97d8  .%...%%..%%..%%%
	defb 025h,087h,00fh,025h,087h,00bh,025h,025h,087h,00fh,025h,087h,00bh,025h,025h,025h	; 97e8  %..%..%%..%..%%%
	defb 081h,010h,0d7h,097h,087h,00fh,025h,087h,00bh,025h,025h,087h,00fh,025h,025h,087h	; 97f8  ......%..%%..%%.
	defb 00bh,025h,025h,025h,025h,087h,00fh,025h,087h,00bh,025h,025h,087h,00fh,025h,087h	; 9808  .%%%%..%..%%..%.
	defb 00bh,025h,087h,00fh,025h,025h,08dh,010h,005h,087h,00fh,025h,087h,00bh,025h,025h	; 9818  .%..%%.....%..%%
	defb 087h,00fh,025h,025h,087h,00bh,025h,025h,025h,025h,087h,00fh,025h,087h,00bh,025h	; 9828  ..%%..%%%%..%..%
	defb 025h,087h,00fh,025h,087h,00bh,025h,025h,025h,081h,010h,021h,098h,087h,00fh,025h	; 9838  %..%..%%%..!...%
	defb 087h,00bh,025h,087h,00fh,025h,087h,00bh,025h,025h,087h,00fh,025h,087h,00bh,025h	; 9848  ..%..%..%%..%..%
	defb 025h,087h,00fh,025h,087h,00bh,025h,025h,087h,00fh,025h,087h,00bh,025h,025h,087h	; 9858  %..%..%%..%..%%.
	defb 00fh,025h,087h,00bh,025h,080h,0d4h,097h,003h,000h,001h,00fh,004h,000h,00ch,002h	; 9868  .%..%...........
	defb 000h,08fh,098h,001h,001h,00dh,004h,000h,00ch,002h,001h,01eh,099h,002h,001h,00eh	; 9878  ................
	defb 002h,000h,000h,002h,002h,0e5h,099h,096h,0cdh,019h,0e5h,020h,0e7h,01ch,0e5h,023h	; 9888  ........... ...#
	defb 0e7h,020h,0e5h,027h,0e7h,023h,0e5h,02ah,0e9h,000h,0e7h,019h,0e5h,020h,0e7h,01ch	; 9898  . .'.#.*..... ..
	defb 0e5h,023h,0e7h,020h,0e5h,027h,0e7h,023h,0e5h,02ah,0e9h,000h,0e7h,019h,0e5h,028h	; 98a8  .#. .'.#.*.....(
	defb 0e7h,027h,023h,01eh,0e3h,027h,028h,0e5h,027h,023h,02ah,028h,027h,025h,027h,025h	; 98b8  .'#..'(.'#*('%'%
	defb 0e7h,000h,0e5h,020h,000h,01bh,0f2h,019h,0f2h,01bh,0e5h,000h,01eh,0f2h,019h,0e5h	; 98c8  ... ............
	defb 020h,0e7h,01ch,0e5h,023h,0e7h,020h,0e5h,027h,0e7h,023h,0e5h,02ah,0e9h,000h,0e7h	; 98d8   ...#. .'.#.*...
	defb 019h,0e5h,020h,0e7h,01ch,0e5h,023h,0e7h,020h,0e5h,027h,0e7h,023h,0e5h,02ah,0e9h	; 98e8  .. ...#. .'.#.*.
	defb 000h,0e7h,019h,0e5h,028h,0e7h,027h,023h,01eh,0e3h,027h,028h,0e5h,027h,023h,02ah	; 98f8  ....(.'#..'(.'#*
	defb 028h,027h,025h,027h,025h,0e7h,000h,0e5h,020h,000h,01bh,0f2h,019h,0f2h,01bh,0e5h	; 9908  ('%'%... .......
	defb 000h,01eh,0f2h,080h,091h,098h,096h,0cdh,000h,0efh,0edh,0ebh,000h,0f3h,031h,0f2h	; 9918  ..............1.
	defb 000h,0e5h,025h,0f5h,000h,0ebh,000h,0e5h,02ch,0f2h,031h,0e9h,000h,0f3h,031h,0f2h	; 9928  ..%.....,.1...1.
	defb 000h,0e5h,02fh,0f4h,000h,0e5h,03bh,0e7h,036h,033h,02fh,000h,0e5h,031h,0f5h,031h	; 9938  ../.....63/..1.1
	defb 0e7h,033h,034h,036h,000h,0e3h,019h,0e5h,020h,0e7h,01ch,0e5h,023h,0e7h,020h,0e5h	; 9948  .346.... ...#. .
	defb 027h,0f1h,000h,0e3h,023h,0e5h,02ah,0e9h,000h,0f1h,000h,0e3h,019h,0e5h,020h,0e7h	; 9958  '...#.*....... .
	defb 01ch,0e5h,023h,0e7h,020h,0e5h,027h,0f1h,000h,0e3h,023h,0e5h,02ah,0e9h,000h,0f1h	; 9968  ..#. .'...#.*...
	defb 000h,0e3h,019h,0e5h,028h,0e7h,027h,023h,01eh,0e3h,027h,0e3h,028h,0e5h,027h,023h	; 9978  ....(.'#..'.(.'#
	defb 02ah,028h,027h,025h,027h,0e3h,000h,0e3h,025h,0e7h,000h,0e5h,020h,000h,01bh,0f9h	; 9988  *('%'...%... ...
	defb 000h,0e3h,019h,0f2h,01bh,0e5h,000h,0e3h,031h,0f2h,000h,0e5h,025h,0f5h,038h,0e3h	; 9998  ........1...%.8.
	defb 034h,031h,02ch,033h,031h,02ch,028h,025h,028h,02ch,031h,028h,02ch,031h,034h,000h	; 99a8  41,31,(%(,1(,14.
	defb 0e5h,02ch,0f2h,031h,0e9h,03bh,0e3h,036h,033h,02fh,036h,033h,02fh,02ah,027h,02ah	; 99b8  .,.1...63/63/*'*
	defb 02fh,033h,02ah,02fh,033h,036h,000h,0e5h,02fh,0f4h,000h,0e5h,03bh,0e7h,036h,033h	; 99c8  /3*/36../.....63
	defb 02fh,000h,0e5h,031h,0f5h,031h,0e7h,033h,034h,036h,080h,04ch,099h,096h,0cdh,097h	; 99d8  /..1.1.346.L....
	defb 022h,09ah,08dh,010h,007h,019h,0e3h,019h,019h,019h,019h,019h,019h,019h,019h,019h	; 99e8  "...............
	defb 019h,019h,019h,019h,019h,019h,092h,01bh,09ah,081h,010h,0edh,099h,014h,014h,014h	; 99f8  ................
	defb 014h,014h,014h,014h,014h,097h,029h,09ah,014h,014h,014h,014h,014h,014h,014h,014h	; 9a08  ......).........
	defb 080h,0e7h,099h,005h,0ffh,000h,0feh,000h,0feh,000h,064h,020h,020h,020h,000h,022h	; 9a18  ..........d   ."
	defb 09ah,064h,064h,064h,064h,064h,020h,064h,020h,002h,003h,061h,00fh,009h,003h,0f4h	; 9a28  .ddddd d ..a....
	defb 002h,000h,046h,09ah,004h,041h,00fh,009h,000h,0f4h,002h,001h,052h,09ah,038h,0e6h	; 9a38  ..F..A......R.8.
	defb 038h,0e4h,03ch,03ah,038h,03ch,041h,03fh,0e8h,082h,035h,0e6h,035h,0e4h,035h,036h	; 9a48  8.<:8<A?..5.5.56
	defb 036h,038h,038h,03ch,0e8h,082h,003h,000h,001h,00fh,009h,000h,000h,001h,000h,07dh	; 9a58  688<...........}
	defb 09ah,001h,001h,00dh,004h,000h,000h,001h,001h,091h,09ah,002h,001h,00eh,004h,000h	; 9a68  ................
	defb 0f4h,001h,002h,0aeh,09ah,096h,09ah,02ch,0e7h,030h,0e4h,02eh,02ch,033h,0e9h,036h	; 9a78  .......,.0..,3.6
	defb 0e7h,035h,033h,0e5h,031h,0f2h,033h,0edh,082h,096h,09ah,027h,0e7h,02bh,0e4h,029h	; 9a88  .53.1.3....'.+.)
	defb 027h,02eh,0e5h,033h,027h,02ah,089h,00ch,02ah,02eh,031h,02eh,02ch,030h,033h,030h	; 9a98  '..3'*..*.1.,030
	defb 03ah,0e3h,038h,03ah,0feh,082h,096h,09ah,020h,0e5h,020h,027h,024h,01bh,01bh,022h	; 9aa8  :.8:.... . '$.."
	defb 01fh,01eh,01eh,025h,022h,020h,020h,027h,024h,022h,0edh,082h,003h,000h,001h,00fh	; 9ab8  ...%"  '$"......
	defb 009h,000h,00ch,002h,000h,0e3h,09ah,001h,001h,00fh,009h,001h,00ch,002h,001h,039h	; 9ac8  ...............9
	defb 09bh,002h,001h,00fh,002h,000h,000h,002h,002h,096h,09bh,096h,0efh,025h,0e5h,027h	; 9ad8  .............%.'
	defb 029h,02ah,02ch,0e9h,02ch,0f2h,02eh,0e5h,02ah,0e9h,02ah,0f2h,029h,0e3h,027h,029h	; 9ae8  )*,.,...*.*.).')
	defb 0e7h,029h,029h,0f2h,02ah,0e5h,027h,0e9h,025h,0e5h,027h,029h,02ah,02ch,0e9h,02ch	; 9af8  .)).*.'.%.')*,.,
	defb 0f2h,02eh,0e5h,02ah,0e9h,031h,0f2h,02fh,0e3h,02eh,02ch,0e7h,02ah,02ah,0e9h,02ch	; 9b08  ...*.1./..,.**.,
	defb 031h,02ch,0e7h,031h,033h,0e9h,02fh,036h,0e7h,035h,033h,031h,035h,0e9h,033h,031h	; 9b18  1,.13./6.5315.31
	defb 0e9h,02ch,0e7h,031h,033h,0e9h,02fh,036h,0e7h,035h,033h,031h,033h,0ebh,080h,0e5h	; 9b28  .,.13./6.5313...
	defb 09ah,096h,0efh,000h,0e9h,019h,0e5h,01bh,01dh,01eh,020h,0f2h,022h,0e5h,01eh,0e9h	; 9b38  .......... ."...
	defb 025h,0e9h,023h,0e7h,022h,020h,01eh,020h,022h,000h,0e9h,019h,0e5h,01bh,01dh,01eh	; 9b48  %.#." . ".......
	defb 020h,0f2h,022h,0e5h,01eh,0e9h,025h,0e9h,023h,0e7h,022h,020h,0ebh,025h,0e9h,000h	; 9b58   ."...%.#." .%..
	defb 0e5h,025h,023h,022h,020h,0e7h,01eh,020h,022h,023h,0e9h,000h,0e5h,023h,022h,020h	; 9b68  .%#" .. "#...#"
	defb 01eh,0e7h,01dh,01eh,020h,025h,0e9h,000h,0e5h,025h,023h,022h,020h,0e7h,01eh,020h	; 9b78  .... %...%#" ..
	defb 022h,023h,0e9h,000h,0e5h,023h,022h,020h,01eh,0e9h,020h,080h,03bh,09bh,096h,0efh	; 9b88  "#...#" .. .....
	defb 097h,0cch,09bh,08dh,010h,00ch,019h,0e3h,019h,025h,019h,092h,0c0h,09bh,081h,010h	; 9b98  .........%......
	defb 09eh,09bh,097h,0d7h,09bh,014h,014h,020h,014h,014h,014h,020h,014h,014h,014h,020h	; 9ba8  ....... ... ...
	defb 014h,014h,014h,020h,014h,080h,098h,09bh,003h,000h,000h,000h,0ffh,000h,000h,000h	; 9bb8  ... ............
	defb 0feh,000h,000h,000h,020h,020h,020h,020h,064h,020h,020h,020h,000h,0cch,09bh,020h	; 9bc8  ....    d   ...
	defb 020h,020h,020h,064h,020h,064h,020h,020h,020h,020h,020h,064h,064h,064h,064h,003h	; 9bd8     d d     dddd.
	defb 000h,001h,00fh,004h,000h,00ch,001h,000h,006h,09ch,001h,001h,00dh,004h,000h,000h	; 9be8  ................
	defb 001h,001h,098h,09ch,002h,001h,00fh,002h,000h,000h,001h,002h,060h,09dh,096h,09ah	; 9bf8  ............`...
	defb 027h,0e9h,02ah,0e7h,000h,000h,0e5h,027h,02ah,027h,02fh,02eh,02ch,027h,02ah,0e9h	; 9c08  '.*....'*'/.,'*.
	defb 02ch,027h,000h,0e5h,020h,022h,023h,025h,0e9h,02ah,027h,027h,0e5h,025h,023h,000h	; 9c18  ,'.. "#%.*''.%#.
	defb 023h,0e7h,023h,0e5h,023h,0e7h,023h,0e5h,023h,0e7h,025h,0e7h,025h,0e5h,025h,0e7h	; 9c28  #.#.#.#.#.%.%.%.
	defb 025h,0e5h,025h,0e7h,027h,0e9h,02ah,0e7h,000h,000h,0e5h,027h,02ah,027h,02fh,02eh	; 9c38  %.%.'.*....'*'/.
	defb 02ch,027h,02ah,0e9h,02ch,033h,02ch,031h,0e7h,02fh,02eh,02ah,02fh,02eh,0e5h,02ch	; 9c48  ,'*.,3,1./.*/..,
	defb 0e7h,02ah,0e5h,025h,0e7h,027h,0e7h,027h,0e5h,027h,0e7h,027h,0e5h,027h,0e7h,02ah	; 9c58  .*.%.'.'.'.'.'.*
	defb 0e7h,02ah,0e5h,02ah,0e7h,02ah,0e5h,02ah,0e7h,02bh,0e9h,02eh,033h,0e9h,000h,0e5h	; 9c68  .*.*.*.*.+..3...
	defb 033h,031h,02eh,031h,0f4h,030h,0e5h,02eh,030h,0f4h,02ch,0e5h,02eh,02fh,0e9h,033h	; 9c78  31.1.0..0.,../.3
	defb 036h,0e9h,000h,0e5h,036h,035h,033h,031h,0f4h,02fh,0e7h,02eh,0ebh,080h,008h,09ch	; 9c88  6...6531./......
	defb 096h,09ah,089h,00ch,083h,001h,000h,0e5h,027h,0e9h,02ah,0e7h,000h,000h,0e5h,027h	; 9c98  ........'.*....'
	defb 02ah,027h,02fh,02eh,02ch,027h,02ah,0e9h,02ch,027h,000h,0e5h,020h,022h,023h,025h	; 9ca8  *'/.,'*.,'.. "#%
	defb 0e9h,02ah,027h,0e9h,027h,0e5h,025h,023h,000h,023h,0e7h,023h,0e5h,023h,0e7h,023h	; 9cb8  .*'.'.%#.#.#.#.#
	defb 0e5h,023h,0e7h,025h,0e7h,025h,0e5h,025h,0e7h,025h,0e5h,025h,089h,0f4h,027h,0e9h	; 9cc8  .#.%.%.%.%.%..'.
	defb 02ah,0e7h,000h,0f2h,027h,0e5h,02ah,027h,02fh,0e5h,02eh,02ch,027h,02ah,027h,02ah	; 9cd8  *...'.*'/..,'*'*
	defb 02ch,02fh,02eh,02ch,027h,02ah,02ch,02ch,02ch,0e9h,000h,0e5h,02eh,031h,02ch,02fh	; 9ce8  ,/.,'*,,,....1,/
	defb 02ah,02eh,025h,02ah,02fh,02eh,02fh,031h,033h,031h,033h,036h,027h,0e7h,027h,0e5h	; 9cf8  *.%*/./13136'.'.
	defb 027h,0e7h,027h,0e5h,027h,0e7h,02ah,0e7h,02ah,0e5h,02ah,0e7h,02ah,0e5h,02ah,0e7h	; 9d08  '.'.'.*.*.*.*.*.
	defb 089h,00ch,01bh,0e5h,01fh,022h,027h,02bh,027h,022h,01fh,01bh,01fh,022h,01fh,027h	; 9d18  ....."'+'"...".'
	defb 022h,02bh,027h,020h,024h,027h,02ch,030h,02ch,027h,024h,020h,024h,027h,02ah,02ch	; 9d28  "+' $',0,'$ $'*,
	defb 02ah,02ch,030h,023h,02ah,02fh,02ah,023h,02ah,02fh,02ah,023h,02fh,02fh,023h,02fh	; 9d38  *,0#*/*#*/*#//#/
	defb 023h,023h,02fh,01eh,025h,02ah,025h,01eh,025h,02ah,025h,01eh,02ah,02ah,01eh,02ah	; 9d48  ##/.%*%.%*%.**.*
	defb 01eh,01eh,02ah,089h,0f4h,080h,09ah,09ch,096h,09ah,097h,025h,09eh,08dh,010h,006h	; 9d58  ..*........%....
	defb 017h,0e5h,017h,023h,017h,092h,010h,09eh,081h,010h,068h,09dh,097h,02ch,09eh,014h	; 9d68  ...#......h..,..
	defb 014h,020h,014h,020h,014h,014h,020h,097h,025h,09eh,08dh,010h,004h,012h,012h,01eh	; 9d78  . . .. .%.......
	defb 012h,081h,010h,085h,09dh,097h,034h,09eh,023h,0e7h,023h,0e5h,023h,0e7h,023h,0e5h	; 9d88  ......4.#.#.#.#.
	defb 023h,001h,01eh,0e7h,01eh,0e5h,01eh,0e7h,01eh,0e5h,01eh,001h,0e3h,001h,097h,025h	; 9d98  #..............%
	defb 09eh,08dh,010h,006h,017h,0e5h,017h,023h,017h,092h,010h,09eh,081h,010h,0ach,09dh	; 9da8  .......#........
	defb 097h,02ch,09eh,014h,014h,020h,014h,014h,014h,020h,014h,097h,025h,09eh,08dh,010h	; 9db8  .,... ... ..%...
	defb 004h,012h,012h,01eh,012h,081h,010h,0c9h,09dh,097h,04ch,09eh,017h,023h,017h,023h	; 9dc8  ..........L..#.#
	defb 017h,023h,017h,023h,014h,020h,014h,020h,014h,020h,014h,020h,0e3h,001h,097h,041h	; 9dd8  .#.#. . . . ...A
	defb 09eh,08dh,010h,008h,00fh,0e5h,00fh,01bh,01bh,092h,016h,09eh,081h,010h,0ech,09dh	; 9de8  ................
	defb 08dh,010h,007h,017h,017h,023h,017h,092h,01eh,09eh,081h,010h,0fbh,09dh,097h,048h	; 9df8  .....#.........H
	defb 09eh,01eh,012h,02ah,01eh,080h,062h,09dh,003h,000h,0fdh,000h,000h,000h,0fbh,000h	; 9e08  ...*..b.........
	defb 000h,000h,005h,000h,000h,000h,005h,000h,000h,0fbh,000h,000h,000h,020h,020h,064h	; 9e18  .............  d
	defb 020h,000h,025h,09eh,020h,020h,064h,020h,020h,020h,064h,064h,064h,064h,064h,064h	; 9e28   .%.  d   dddddd
	defb 064h,044h,064h,064h,064h,064h,064h,044h,044h,020h,020h,064h,064h,000h,041h,09eh	; 9e38  dDdddddDD  dd.A.
	defb 064h,064h,020h,064h,064h,020h,064h,064h,020h,064h,064h,064h,064h,020h,064h,064h	; 9e48  dd dd dd dddd dd
	defb 020h,064h,064h,064h,044h,001h,004h,001h,00fh,000h,000h,000h,001h,002h,068h,09eh	; 9e58   dddD.........h.
	defb 093h,084h,080h,04dh,0e1h,04bh,089h,001h,095h,06bh,09eh,082h,001h,003h,001h,00fh	; 9e68  ...M.K...k......
	defb 000h,000h,000h,001h,002h,07fh,09eh,094h,081h,08dh,010h,00ch,00fh,0e4h,089h,003h	; 9e78  ................
	defb 081h,010h,084h,09eh,082h,001h,003h,001h,00fh,000h,000h,000h,001h,002h,098h,09eh	; 9e88  ................
	defb 094h,003h,08dh,010h,00ch,027h,0e4h,089h,0fdh,081h,010h,09dh,09eh,082h,001h,003h	; 9e98  .....'..........
	defb 001h,00fh,000h,000h,000h,001h,002h,0b1h,09eh,093h,080h,040h,048h,0e1h,054h,048h	; 9ea8  ...........@H.TH
	defb 0e4h,050h,0e1h,05ch,050h,0ebh,082h,001h,003h,002h,008h,000h,001h,000h,001h,002h	; 9eb8  .P.\P...........
	defb 0cah,09eh,08fh,01fh,08eh,01eh,08dh,010h,008h,019h,0e2h,08ah,001h,081h,010h,0d1h	; 9ec8  ................
	defb 09eh,090h,003h,08eh,000h,08fh,004h,093h,080h,050h,052h,0ebh,082h,001h,003h,001h	; 9ed8  .........PR.....
	defb 00fh,002h,000h,000h,001h,002h,0f0h,09eh,03fh,0e1h,094h,083h,036h,0e5h,082h,001h	; 9ee8  ........?...6...
	defb 003h,003h,00fh,002h,000h,000h,001h,002h,002h,09fh,08eh,007h,094h,004h,05eh,0e3h	; 9ef8  ..............^.
	defb 08fh,007h,08eh,01dh,094h,084h,05eh,0e7h,082h,001h,004h,003h,00fh,000h,001h,000h	; 9f08  ......^.........
	defb 001h,002h,01ch,09fh,08fh,018h,04eh,0e5h,093h,050h,0ffh,094h,002h,08fh,002h,0e7h	; 9f18  ......N..P......
	defb 082h,001h,004h,001h,00fh,000h,000h,000h,001h,002h,034h,09fh,093h,084h,080h,094h	; 9f28  ..........4.....
	defb 002h,033h,0e5h,03fh,095h,039h,09fh,082h,001h,004h,003h,00fh,000h,000h,000h,001h	; 9f38  .3.?.9..........
	defb 002h,04bh,09fh,08fh,01fh,008h,0e4h,093h,080h,090h,08fh,010h,00ah,0e8h,082h,001h	; 9f48  .K..............
	defb 004h,001h,00fh,002h,000h,000h,001h,002h,062h,09fh,093h,084h,030h,08dh,010h,006h	; 9f58  ........b...0...
	defb 03ah,0e1h,052h,0e3h,089h,004h,081h,010h,068h,09fh,089h,0ech,095h,065h,09fh,082h	; 9f68  :.R.....h....e..
	defb 001h,004h,001h,00fh,000h,000h,000h,001h,002h,083h,09fh,094h,001h,093h,084h,040h	; 9f78  ...............@
	defb 025h,0e2h,031h,03dh,089h,0ffh,095h,088h,09fh,082h,001h,004h,001h,00fh,005h,000h	; 9f88  %.1=............
	defb 000h,001h,002h,09dh,09fh,08dh,010h,00ch,094h,082h,03ah,0e3h,094h,002h,046h,089h	; 9f98  ..........:...F.
	defb 0fdh,081h,010h,0a0h,09fh,093h,080h,010h,094h,082h,046h,0e5h,094h,002h,052h,095h	; 9fa8  ..........F...R.
	defb 0b0h,09fh,082h,001h,003h,041h,00fh,000h,000h,000h,001h,002h,0c6h,09fh,094h,081h	; 9fb8  .....A..........
	defb 031h,0e3h,090h,001h,03dh,082h,001h,004h,001h,00fh,005h,000h,000h,001h,002h,0d9h	; 9fc8  1...=...........
	defb 09fh,094h,004h,019h,0e6h,094h,083h,019h,0e8h,082h,001h,003h,003h,00fh,003h,000h	; 9fd8  ................
	defb 000h,001h,002h,0edh,09fh,093h,08ah,010h,08fh,010h,012h,0e4h,000h,0e6h,095h,0f2h	; 9fe8  ................
	defb 09fh,082h,001h,003h,001h,00fh,002h,000h,000h,001h,002h,005h,0a0h,094h,004h,093h	; 9ff8  ................
	defb 080h,010h,038h,0e5h,095h,00ah,0a0h,082h,001h,003h,002h,00fh,007h,000h,000h,001h	; a008  ..8.............
	defb 002h,01bh,0a0h,093h,084h,060h,08fh,008h,08eh,001h,012h,0e8h,082h,001h,003h,003h	; a018  .....`..........
	defb 008h,000h,000h,000h,001h,002h,030h,0a0h,08fh,01fh,08dh,010h,00fh,00fh,0e4h,08ah	; a028  ......0.........
	defb 001h,08fh,01eh,081h,010h,035h,0a0h,093h,084h,0c0h,00fh,0e9h,082h,001h,003h,003h	; a038  .....5..........
	defb 00fh,000h,000h,000h,001h,002h,050h,0a0h,093h,084h,0ffh,08eh,002h,018h,0e3h,016h	; a048  ......P.........
	defb 0e7h,082h,001h,003h,001h,00fh,000h,000h,000h,001h,002h,065h,0a0h,094h,083h,093h	; a058  ...........e....
	defb 084h,010h,08dh,010h,008h,03fh,0e4h,089h,002h,081h,010h,06dh,0a0h,089h,0f0h,095h	; a068  .....?.....m....
	defb 06ah,0a0h,082h,001h,003h,001h,00fh,000h,003h,000h,001h,002h,086h,0a0h,093h,084h	; a078  j...............
	defb 0c0h,05eh,0e1h,052h,05ch,050h,0e7h,082h,002h,003h,003h,00fh,004h,000h,000h,001h	; a088  .^.R\P..........
	defb 001h,0a5h,0a0h,004h,001h,00fh,004h,000h,000h,001h,002h,0b2h,0a0h,093h,084h,030h	; a098  ...............0
	defb 08eh,00ah,094h,081h,012h,0e7h,095h,0ach,0a0h,082h,093h,084h,030h,094h,082h,01bh	; a0a8  ............0...
	defb 0e6h,095h,0b7h,0a0h,082h,003h,000h,003h,00fh,000h,000h,000h,001h,000h,0dch,0a0h	; a0b8  ................
	defb 001h,001h,00eh,000h,000h,000h,001h,001h,0e9h,0a0h,002h,001h,00eh,000h,000h,000h	; a0c8  ................
	defb 001h,002h,0f5h,0a0h,08fh,008h,093h,084h,008h,00fh,0e8h,08fh,001h,095h,0e1h,0a0h	; a0d8  ................
	defb 082h,093h,084h,008h,094h,082h,019h,0e3h,0e3h,095h,0eeh,0a0h,082h,093h,084h,008h	; a0e8  ................
	defb 094h,082h,029h,0e3h,02ch,095h,0fah,0a0h,082h,001h,004h,001h,00fh,000h,000h,000h	; a0f8  ..).,...........
	defb 001h,002h,00ch,0a1h,093h,084h,030h,094h,001h,03fh,0e4h,04bh,089h,0ffh,095h,011h	; a108  ......0..?.K....
	defb 0a1h,082h,001h,004h,001h,00fh,000h,000h,000h,001h,002h,025h,0a1h,093h,084h,060h	; a118  ...........%...`
	defb 094h,001h,08fh,002h,01eh,0e3h,02ah,0e4h,095h,02ch,0a1h,082h,001h,003h,002h,00fh	; a128  ......*..,......
	defb 000h,000h,000h,001h,002h,03fh,0a1h,093h,084h,030h,08fh,004h,00dh,0e3h,08fh,001h	; a138  .....?...0......
	defb 095h,044h,0a1h,082h,001h,003h,001h,00dh,000h,000h,000h,001h,002h,057h,0a1h,093h	; a148  .D...........W..
	defb 084h,020h,094h,005h,03fh,0e3h,04bh,089h,0ffh,095h,05ch,0a1h,082h,001h,003h,001h	; a158  . ..?.K...\.....
	defb 00dh,000h,000h,000h,001h,002h,070h,0a1h,093h,084h,020h,094h,083h,020h,0e4h,094h	; a168  ......p... .. ..
	defb 003h,02ch,095h,073h,0a1h,082h,001h,003h,001h,00dh,000h,000h,000h,001h,002h,089h	; a178  .,.s............
	defb 0a1h,093h,084h,020h,020h,0e1h,02ch,089h,001h,095h,08ch,0a1h,082h,001h,003h,001h	; a188  ...  .,.........
	defb 008h,000h,000h,000h,001h,002h,0a0h,0a1h,094h,082h,08dh,010h,008h,011h,0e3h,08ah	; a198  ................
	defb 001h,081h,010h,0a5h,0a1h,082h,001h,003h,001h,00fh,000h,000h,000h,001h,002h,0b9h	; a1a8  ................
	defb 0a1h,093h,084h,030h,094h,081h,04eh,0e3h,0e2h,095h,0beh,0a1h,082h,001h,003h,001h	; a1b8  ...0..N.........
	defb 00dh,000h,000h,000h,001h,002h,0d0h,0a1h,093h,084h,020h,094h,082h,01bh,0e5h,095h	; a1c8  .......... .....
	defb 0d5h,0a1h,082h,003h,000h,001h,00eh,001h,000h,000h,002h,000h,0fah,0a1h,001h,001h	; a1d8  ................
	defb 00bh,001h,041h,000h,002h,001h,004h,0a3h,002h,001h,00eh,004h,000h,000h,002h,002h	; a1e8  ..A.............
	defb 010h,0a3h,096h,0e3h,087h,008h,093h,00eh,003h,08dh,010h,002h,029h,0e9h,000h,0e5h	; a1f8  ............)...
	defb 029h,02bh,02ch,033h,0e7h,031h,0f2h,030h,0e5h,02ch,0e7h,02eh,0e9h,000h,0e5h,02eh	; a208  )+,3.1.0.,......
	defb 030h,02eh,02eh,0e9h,02dh,035h,000h,0e5h,035h,033h,031h,033h,0e7h,02fh,036h,0e5h	; a218  0...-5..5313./6.
	defb 033h,0f2h,035h,0e9h,000h,0e5h,035h,035h,035h,03ah,0f4h,000h,0e7h,03ah,0e9h,000h	; a228  3.5...555:...:..
	defb 0e5h,03ah,038h,036h,035h,0e7h,033h,031h,0e5h,033h,0f2h,035h,0ebh,030h,0f4h,02eh	; a238  .:865.31.3.5.0..
	defb 0e5h,030h,031h,0e9h,02eh,033h,030h,02eh,0f7h,000h,0e7h,081h,010h,004h,0a2h,093h	; a248  .01..30.........
	defb 001h,000h,088h,006h,08ah,0ffh,02ah,0e9h,033h,000h,0e7h,031h,0e5h,02fh,02eh,0e7h	; a258  ......*.3..1./..
	defb 02ch,0e5h,02ah,02ah,0ebh,029h,0f4h,025h,0e5h,027h,029h,0e9h,031h,000h,0e7h,02fh	; a268  ,.**.).%.').1../
	defb 0e5h,02eh,02ch,0e7h,02ah,0e5h,029h,027h,0ebh,02ah,0e9h,02fh,02eh,0f7h,000h,0e7h	; a278  ..,.*.)'.*./....
	defb 02eh,0f4h,030h,0e5h,02eh,02eh,0e9h,02dh,033h,0e9h,032h,0e7h,030h,032h,0ebh,030h	; a288  ..0....-3.2.02.0
	defb 0f4h,032h,0e5h,030h,030h,0e7h,02fh,02dh,02fh,026h,0ebh,025h,089h,0feh,088h,001h	; a298  .2.00./-/&.%....
	defb 08ah,001h,029h,0e9h,000h,0e5h,029h,02bh,02ch,033h,0e7h,031h,0f2h,030h,0e5h,02ch	; a2a8  ..)...)+,3.1.0.,
	defb 0e7h,02eh,0e9h,000h,0e5h,02eh,030h,02eh,02eh,0e9h,02dh,035h,000h,0e5h,035h,033h	; a2b8  ......0...-5..53
	defb 031h,033h,0e7h,02fh,036h,0e5h,033h,0f2h,035h,0e9h,000h,0e5h,035h,035h,035h,03ah	; a2c8  13./6.3.5...555:
	defb 0f4h,000h,0e7h,03ah,0e9h,000h,0e5h,03ah,038h,036h,035h,0e7h,033h,031h,0e5h,033h	; a2d8  ...:...:865.31.3
	defb 0f2h,035h,0ebh,096h,0d9h,030h,0f4h,02eh,0e5h,030h,031h,0e9h,02eh,096h,0cdh,033h	; a2e8  .5...0...01....3
	defb 030h,088h,006h,087h,00dh,093h,080h,014h,09ch,02eh,0edh,082h,096h,0e3h,000h,0f1h	; a2f8  0...............
	defb 087h,006h,093h,00bh,003h,080h,001h,0a2h,096h,0e3h,087h,009h,093h,00eh,003h,08dh	; a308  ................
	defb 010h,002h,019h,0e4h,019h,019h,019h,0e7h,019h,019h,0e5h,019h,014h,0e4h,014h,014h	; a318  ................
	defb 014h,0e7h,014h,014h,012h,0e4h,012h,012h,012h,0e7h,012h,012h,0e5h,012h,011h,0e7h	; a328  ................
	defb 011h,0e5h,011h,0e7h,011h,0e5h,01dh,011h,019h,0e7h,025h,0e5h,019h,019h,025h,019h	; a338  ..........%...%.
	defb 0e7h,017h,0e7h,023h,0e5h,017h,0e7h,017h,0e5h,023h,017h,016h,0e5h,022h,016h,022h	; a348  ...#.....#..."."
	defb 016h,022h,016h,022h,016h,022h,016h,022h,016h,022h,029h,022h,012h,0e4h,012h,012h	; a358  .".".".".")"....
	defb 012h,0e7h,01eh,0e4h,01eh,01eh,01eh,0e7h,014h,0e4h,014h,014h,014h,0e7h,020h,0e4h	; a368  .............. .
	defb 020h,020h,020h,0e7h,011h,0e4h,011h,011h,011h,0e7h,01dh,0e4h,01dh,01dh,01dh,0e7h	; a378     .............
	defb 011h,0e4h,011h,011h,011h,0e7h,029h,0e4h,029h,029h,029h,0e7h,012h,0e4h,012h,012h	; a388  ......).))).....
	defb 012h,0e7h,01eh,0e4h,01eh,01eh,01eh,0e7h,014h,0e4h,014h,014h,014h,0e7h,020h,0e4h	; a398  .............. .
	defb 020h,020h,020h,0e7h,016h,0e4h,016h,016h,016h,0e7h,022h,0e4h,022h,022h,022h,0e7h	; a3a8     .......".""".
	defb 016h,0e4h,016h,016h,016h,016h,016h,022h,022h,022h,022h,022h,022h,081h,010h,01ah	; a3b8  .......""""""...
	defb 0a3h,093h,001h,000h,08dh,010h,014h,017h,017h,017h,023h,023h,023h,092h,094h,0a4h	; a3c8  ..........###...
	defb 081h,010h,0cfh,0a3h,08dh,010h,008h,011h,0e4h,011h,011h,011h,0e7h,01dh,0e4h,01dh	; a3d8  ................
	defb 01dh,01dh,0e7h,092h,0a8h,0a4h,081h,010h,0dfh,0a3h,089h,0feh,019h,0e4h,019h,019h	; a3e8  ................
	defb 019h,0e7h,019h,019h,0e5h,019h,014h,0e4h,014h,014h,014h,0e7h,014h,014h,012h,0e4h	; a3f8  ................
	defb 012h,012h,012h,0e7h,012h,012h,0e5h,012h,011h,0e7h,011h,0e5h,011h,0e7h,011h,0e5h	; a408  ................
	defb 01dh,011h,019h,0e7h,025h,0e5h,019h,019h,025h,019h,0e7h,017h,0e7h,023h,0e5h,017h	; a418  ....%...%....#..
	defb 0e7h,017h,0e5h,023h,017h,016h,0e5h,022h,016h,022h,016h,022h,016h,022h,016h,022h	; a428  ...#..."."."."."
	defb 016h,022h,016h,022h,029h,022h,012h,0e4h,012h,012h,012h,0e7h,01eh,0e4h,01eh,01eh	; a438  .".")"..........
	defb 01eh,0e7h,014h,0e4h,014h,014h,014h,0e7h,020h,0e4h,020h,020h,020h,0e7h,011h,0e4h	; a448  ........ .   ...
	defb 011h,011h,011h,0e7h,01dh,0e4h,01dh,01dh,01dh,0e7h,096h,0d9h,011h,0e4h,011h,011h	; a458  ................
	defb 011h,0e7h,029h,0e4h,029h,029h,029h,0e7h,012h,0e4h,012h,012h,012h,0e7h,01eh,0e4h	; a468  ..).))).........
	defb 01eh,01eh,01eh,0e7h,096h,0cdh,014h,0e4h,014h,014h,014h,0e7h,020h,0e4h,020h,020h	; a478  ............ .
	defb 020h,0e7h,088h,006h,087h,00ch,093h,080h,014h,016h,0edh,082h,005h,000h,000h,000h	; a488   ...............
	defb 0fbh,000h,000h,000h,0feh,000h,000h,000h,003h,000h,000h,000h,0ffh,000h,000h,000h	; a498  ................
	defb 0fch,000h,002h,000h,0fdh,000h,005h,000h,003h,000h,001h,00fh,004h,000h,00ch,001h	; a4a8  ................
	defb 000h,0cfh,0a4h,001h,001h,00bh,004h,041h,00ch,001h,001h,024h,0a5h,002h,001h,00fh	; a4b8  .......A...$....
	defb 002h,000h,0f4h,001h,002h,02bh,0a5h,096h,0efh,023h,0e3h,024h,025h,0fah,024h,0e7h	; a4c8  .....+...#.$%.$.
	defb 023h,01eh,021h,0ebh,020h,0e9h,01ch,019h,0edh,021h,0e7h,028h,0e9h,021h,0e5h,000h	; a4d8  #.!. ....!.(.!..
	defb 023h,0e7h,02ah,0e9h,023h,0e5h,000h,023h,0e3h,024h,025h,0fah,028h,0e7h,02ah,02ch	; a4e8  #.*.#..#.$%.(.*,
	defb 02dh,0ebh,034h,033h,0edh,028h,0e7h,028h,000h,000h,02ah,000h,02ah,000h,088h,009h	; a4f8  -.43.(.(..*.*...
	defb 02bh,0ebh,032h,031h,02ah,029h,030h,02fh,028h,027h,000h,0e7h,088h,004h,028h,027h	; a508  +.21*)0/('....('
	defb 028h,027h,028h,027h,025h,023h,022h,020h,01fh,080h,0d1h,0a4h,096h,0efh,000h,0e7h	; a518  ('('%#" ........
	defb 080h,0d1h,0a4h,096h,0efh,097h,0cch,0a5h,08dh,010h,002h,025h,0e7h,025h,031h,031h	; a528  ...........%.%11
	defb 025h,025h,031h,025h,092h,0bdh,0a5h,081h,010h,033h,0a5h,025h,025h,025h,025h,025h	; a538  %%1%.....3.%%%%%
	defb 025h,025h,025h,089h,00ch,097h,0d3h,0a5h,021h,0e5h,001h,021h,0e9h,021h,0e7h,023h	; a548  %%%.....!..!.!.#
	defb 0e5h,001h,023h,0e9h,023h,0e5h,001h,097h,0cch,0a5h,08dh,010h,002h,025h,0e7h,025h	; a558  ..#.#........%.%
	defb 031h,031h,025h,025h,031h,025h,092h,0bfh,0a5h,081h,010h,065h,0a5h,097h,0dch,0a5h	; a568  11%%1%.....e....
	defb 025h,0e7h,025h,031h,031h,025h,025h,031h,025h,089h,0feh,097h,0e4h,0a5h,025h,025h	; a578  %.%11%%1%.....%%
	defb 025h,0e9h,089h,002h,025h,0e5h,001h,025h,0e7h,025h,0e9h,089h,001h,097h,0ebh,0a5h	; a588  %...%..%.%......
	defb 08dh,010h,00bh,025h,0e7h,025h,0e5h,001h,025h,0e7h,025h,0e5h,001h,092h,0c1h,0a5h	; a598  ...%.%..%.%.....
	defb 081h,010h,09bh,0a5h,097h,0f1h,0a5h,025h,0e5h,001h,025h,001h,025h,001h,025h,001h	; a5a8  .......%..%.%.%.
	defb 089h,007h,080h,02dh,0a5h,0f8h,0fch,002h,0fch,000h,000h,000h,0ffh,000h,0ffh,000h	; a5b8  ...-............
	defb 0ffh,000h,0fdh,000h,020h,020h,064h,020h,000h,0cch,0a5h,064h,044h,064h,020h,064h	; a5c8  ....  d ...dDd d
	defb 044h,064h,064h,044h,020h,020h,064h,020h,020h,020h,064h,064h,064h,064h,020h,064h	; a5d8  DddD  d   dddd d
	defb 044h,064h,020h,062h,069h,049h,000h,0ebh,0a5h,064h,044h,064h,044h,064h,044h,064h	; a5e8  Dd biI...dDdDdDd
	defb 044h,003h,000h,001h,00fh,004h,000h,0f4h,002h,000h,018h,0a6h,001h,001h,00fh,003h	; a5f8  D...............
	defb 000h,0f4h,002h,001h,088h,0a6h,002h,001h,00eh,002h,000h,000h,002h,002h,09ch,0a6h	; a608  ................
	defb 096h,0e6h,08dh,010h,004h,02dh,0e5h,02dh,02dh,034h,02dh,0e3h,02dh,0e5h,02dh,0e3h	; a618  .....-.--4-.-.-.
	defb 02dh,0e5h,035h,02dh,02dh,02dh,037h,02dh,0e3h,02dh,0e5h,02dh,0e3h,02dh,0e5h,039h	; a628  -.5---7-.-.-.-.9
	defb 092h,0b0h,0a6h,081h,010h,01dh,0a6h,02dh,0e5h,02dh,039h,02dh,0e3h,02dh,0e5h,02dh	; a638  .......-.-9-.-.-
	defb 0e3h,02dh,0e5h,034h,037h,089h,00ch,026h,026h,032h,026h,0e3h,026h,0e5h,026h,0e3h	; a648  .-.47..&&2&.&.&.
	defb 026h,0e5h,02eh,02dh,023h,023h,02fh,023h,0e3h,023h,0e5h,023h,0e3h,023h,0e5h,02ah	; a658  &..-##/#.#.#.#.*
	defb 02bh,028h,028h,034h,028h,0e3h,028h,0e5h,028h,0e3h,028h,0e5h,02fh,032h,028h,028h	; a668  +((4(.(.(.(./2((
	defb 034h,028h,0e3h,028h,0e5h,028h,0e3h,028h,0e5h,02fh,032h,089h,0f4h,080h,01ah,0a6h	; a678  4(.(.(.(./2.....
	defb 096h,0e6h,08dh,010h,034h,015h,0e3h,01ch,021h,01ch,092h,0b4h,0a6h,081h,010h,08dh	; a688  ....4...!.......
	defb 0a6h,080h,08ah,0a6h,096h,0e6h,097h,0e8h,0a6h,001h,0e7h,001h,001h,001h,001h,001h	; a698  ................
	defb 001h,001h,0e3h,001h,0f1h,080h,09eh,0a6h,005h,000h,0fbh,000h,0f9h,000h,000h,000h	; a6a8  ................
	defb 000h,000h,000h,000h,005h,000h,000h,000h,0fdh,000h,000h,000h,005h,000h,000h,000h	; a6b8  ................
	defb 005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a6c8  ................
	defb 0fbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a6d8  ................
	defb 042h,048h,000h,0e8h,0a6h,003h,000h,001h,00fh,00ah,041h,00ch,002h,000h,00ch,0a7h	; a6e8  BH........A.....
	defb 001h,001h,00eh,004h,000h,000h,002h,001h,046h,0a7h,002h,001h,00dh,00ah,041h,000h	; a6f8  ........F.....A.
	defb 002h,002h,0aah,0a7h,096h,0bch,087h,00fh,02ch,0f2h,02ch,0e5h,029h,02ch,031h,0f2h	; a708  ........,.,.),1.
	defb 031h,0e5h,033h,035h,033h,0e5h,02ch,0e3h,000h,02ch,000h,02ch,0fah,02eh,0f2h,02eh	; a718  1.353.,..,.,....
	defb 0e5h,02bh,02eh,033h,0f2h,033h,0e5h,035h,037h,038h,0edh,087h,00eh,038h,0f4h,036h	; a728  .+.3.3.578...8.6
	defb 0f3h,034h,0e5h,033h,0f4h,036h,0f3h,02fh,0e5h,02ch,0f8h,080h,00eh,0a7h,096h,0bch	; a738  .4.3.6./.,......
	defb 08dh,010h,002h,020h,0e5h,025h,027h,02ch,02ah,029h,081h,010h,04bh,0a7h,08dh,010h	; a748  ... .%',*)..K...
	defb 002h,020h,024h,025h,02ah,029h,027h,081h,010h,059h,0a7h,08dh,010h,002h,022h,027h	; a758  . $%*)'..Y...."'
	defb 029h,02eh,02ch,02bh,081h,010h,066h,0a7h,025h,020h,025h,020h,025h,020h,025h,027h	; a768  ).,+..f.% % % %'
	defb 024h,020h,024h,020h,024h,020h,024h,020h,08dh,010h,002h,021h,025h,028h,02ch,02ah	; a778  $ $ $ $ ...!%(,*
	defb 028h,081h,010h,083h,0a7h,08dh,010h,002h,017h,027h,02ah,02dh,02ch,02ah,081h,010h	; a788  (........'*-,*..
	defb 090h,0a7h,08dh,010h,004h,02ch,02ah,025h,031h,02ch,02ah,081h,010h,09dh,0a7h,080h	; a798  .....,*%1,*.....
	defb 048h,0a7h,096h,0bch,019h,0f6h,014h,00fh,014h,0ebh,014h,015h,0f6h,017h,019h,019h	; a7a8  H...............
	defb 080h,0ach,0a7h,003h,000h,001h,00fh,00ah,041h,000h,002h,000h,0dah,0a7h,001h,001h	; a7b8  ........A.......
	defb 00dh,004h,000h,000h,002h,001h,002h,0a8h,002h,001h,00fh,002h,000h,000h,002h,002h	; a7c8  ................
	defb 03fh,0a8h,096h,0deh,025h,0e9h,02ch,02bh,027h,02ah,0ebh,02fh,02eh,0e9h,028h,02ah	; a7d8  ?...%.,+'*./..(*
	defb 02bh,02eh,0ebh,033h,031h,0e9h,02ch,028h,025h,030h,0f4h,02fh,0e7h,02eh,0ebh,02fh	; a7e8  +..31.,(%0./.../
	defb 0e9h,02ah,027h,02fh,029h,0ebh,02eh,080h,0dch,0a7h,096h,0deh,02bh,0e5h,02ch,02fh	; a7f8  .*'/).......+.,/
	defb 02ch,02fh,031h,032h,033h,02bh,02ch,02fh,02ch,034h,033h,032h,031h,030h,0e9h,037h	; a808  ,/123+,/,43210.7
	defb 036h,0e5h,037h,038h,037h,036h,037h,033h,036h,035h,0e9h,02fh,035h,0e5h,036h,037h	; a818  6.78767365./5.67
	defb 036h,035h,036h,032h,035h,034h,0e9h,02eh,000h,0e5h,03ah,0e3h,039h,038h,0e5h,037h	; a828  656254....:.98.7
	defb 036h,035h,034h,033h,080h,004h,0a8h,096h,0deh,08dh,010h,010h,019h,0e5h,025h,019h	; a838  6543..........%.
	defb 025h,019h,025h,092h,055h,0a8h,081h,010h,044h,0a8h,080h,041h,0a8h,003h,000h,000h	; a848  %.%.U...D..A....
	defb 000h,0ffh,000h,000h,000h,0ffh,000h,000h,000h,0ffh,000h,000h,000h,003h,000h,001h	; a858  ................
	defb 00fh,004h,000h,000h,001h,000h,084h,0a8h,001h,001h,00ch,004h,041h,000h,001h,001h	; a868  ............A...
	defb 0e3h,0a8h,002h,001h,00fh,003h,000h,000h,001h,002h,0eah,0a8h,096h,0aah,035h,0e5h	; a878  ..............5.
	defb 031h,0e7h,02ch,0e7h,02ch,0e5h,02eh,030h,031h,0e9h,036h,035h,0e5h,033h,0e7h,033h	; a888  1.,.,..01.65.3.3
	defb 033h,0e5h,035h,033h,033h,0e9h,031h,034h,0e5h,034h,0e7h,03bh,0e7h,039h,0e5h,038h	; a898  3.533.14.4...9.8
	defb 036h,038h,0e9h,031h,034h,0e5h,034h,0e7h,034h,034h,0e5h,036h,038h,036h,0e9h,03bh	; a8a8  68.14.4.44.686..
	defb 089h,00ch,031h,0e5h,031h,0e7h,034h,031h,0e5h,02fh,02ch,02fh,0e5h,02fh,0e7h,031h	; a8b8  ..1.1.41./,/./.1
	defb 0e9h,000h,0e5h,02ch,0e5h,02ch,0e7h,02fh,02ch,0e5h,02ah,028h,025h,0e5h,025h,0e7h	; a8c8  ...,.,./,.*(%.%.
	defb 02ah,0e9h,000h,0e5h,027h,0edh,089h,0f4h,080h,086h,0a8h,096h,0aah,000h,0f1h,080h	; a8d8  *...'...........
	defb 086h,0a8h,096h,0aah,097h,068h,0a9h,019h,0e5h,019h,0e7h,025h,019h,0e5h,01dh,020h	; a8e8  .....h.....%...
	defb 012h,0e7h,01eh,012h,01eh,014h,0e5h,014h,0e7h,020h,014h,0e5h,01bh,020h,019h,0e7h	; a8f8  ......... ... ..
	defb 025h,019h,025h,017h,0e5h,017h,0e7h,023h,017h,0e5h,01eh,022h,019h,0e7h,025h,019h	; a908  %.%....#..."..%.
	defb 025h,097h,075h,0a9h,012h,0e5h,012h,0e7h,01eh,012h,0e5h,019h,01eh,014h,0e7h,001h	; a918  %.u.............
	defb 020h,001h,097h,07fh,0a9h,019h,0e5h,019h,0e7h,025h,019h,0e5h,020h,025h,015h,015h	; a928   ........%.. %..
	defb 001h,021h,0e7h,01eh,0e5h,01ch,019h,014h,014h,0e7h,020h,014h,0e5h,01bh,020h,012h	; a938  .!........ ... .
	defb 012h,001h,01eh,0e7h,012h,0e5h,019h,01eh,097h,08fh,0a9h,014h,014h,001h,014h,0e7h	; a948  ................
	defb 014h,0e5h,014h,014h,020h,020h,001h,020h,0e7h,020h,0e5h,020h,020h,080h,0ech,0a8h	; a958  ....  . . .  ...
	defb 020h,064h,020h,020h,064h,040h,020h,064h,020h,064h,000h,068h,0a9h,020h,064h,020h	; a968   d  d@ d d.h. d
	defb 020h,064h,064h,020h,044h,020h,044h,020h,064h,020h,020h,064h,064h,020h,020h,044h	; a978   dd D D d  dd  D
	defb 020h,020h,064h,020h,000h,07fh,0a9h,020h,020h,044h,020h,020h,064h,064h,020h,020h	; a988    d ...  D  dd
	defb 044h,020h,020h,064h,020h,003h,000h,001h,00fh,004h,041h,000h,003h,000h,0bch,0a9h	; a998  D  d .....A.....
	defb 001h,001h,00eh,004h,000h,000h,003h,001h,02fh,0aah,002h,001h,00fh,002h,041h,000h	; a9a8  ......../.....A.
	defb 003h,002h,069h,0aah,08dh,010h,002h,08dh,011h,004h,02fh,0e5h,036h,0e3h,081h,011h	; a9b8  ..i......./.6...
	defb 0c2h,0a9h,02fh,0e5h,036h,0e5h,02fh,0e5h,036h,0e3h,034h,033h,031h,02fh,02eh,02dh	; a9c8  ../.6./.6.431/.-
	defb 02ah,0e5h,000h,089h,00ch,087h,00dh,036h,0e3h,036h,036h,087h,00fh,089h,0f4h,081h	; a9d8  *......6.66.....
	defb 010h,0bfh,0a9h,027h,0e3h,000h,02ah,02eh,000h,031h,033h,000h,036h,03ah,000h,031h	; a9e8  ...'..*..13.6:.1
	defb 031h,000h,03ah,03ah,03bh,03bh,000h,03ah,03ah,000h,03ah,000h,039h,039h,000h,039h	; a9f8  1.::...::.:.99.9
	defb 038h,038h,000h,037h,08dh,010h,004h,02fh,0e5h,036h,0e3h,081h,010h,00fh,0aah,02fh	; aa08  88.7.../.6...../
	defb 0e5h,036h,0e5h,036h,0e3h,036h,000h,034h,034h,000h,033h,033h,031h,031h,02fh,02fh	; aa18  .6.6.6.44.3311//
	defb 02dh,02dh,000h,02ah,080h,0bch,0a9h,08dh,010h,002h,000h,0e3h,012h,0e7h,013h,014h	; aa28  --.*............
	defb 019h,0f1h,000h,0e3h,016h,0e7h,015h,014h,013h,0f1h,081h,010h,032h,0aah,000h,0e3h	; aa38  ............2...
	defb 016h,0e7h,019h,017h,016h,0f1h,000h,0e3h,017h,0e7h,016h,015h,014h,0f1h,000h,0e3h	; aa48  ................
	defb 012h,0e7h,013h,014h,019h,0f1h,000h,0e3h,016h,0e7h,015h,014h,013h,0f1h,080h,02fh	; aa58  .............../
	defb 0aah,097h,0b8h,0aah,08dh,010h,002h,012h,0e5h,001h,013h,001h,014h,001h,019h,001h	; aa68  ................
	defb 016h,001h,015h,001h,014h,001h,013h,0e3h,001h,001h,001h,081h,010h,06fh,0aah,097h	; aa78  .............o..
	defb 0cdh,0aah,016h,0e5h,001h,019h,001h,017h,001h,016h,001h,017h,001h,016h,001h,015h	; aa88  ................
	defb 001h,014h,0e3h,014h,000h,013h,097h,0b8h,0aah,012h,0e5h,001h,013h,001h,014h,001h	; aa98  ................
	defb 019h,001h,016h,001h,015h,001h,014h,001h,013h,0e3h,001h,001h,001h,080h,069h,0aah	; aaa8  ..............i.
	defb 020h,044h,020h,044h,020h,044h,020h,044h,020h,044h,020h,044h,020h,044h,020h,044h	; aab8   D D D D D D D D
	defb 044h,044h,000h,0b8h,0aah,020h,044h,020h,044h,020h,044h,020h,044h,020h,044h,020h	; aac8  DD... D D D D D
	defb 044h,020h,044h,064h,064h,020h,064h,003h,000h,001h,00eh,004h,041h,000h,002h,000h	; aad8  D Ddd d.....A...
	defb 0feh,0aah,001h,001h,00fh,004h,041h,000h,002h,001h,050h,0abh,002h,001h,00dh,009h	; aae8  ......A...P.....
	defb 000h,000h,002h,002h,0b2h,0abh,08dh,010h,002h,08dh,011h,002h,016h,0e5h,022h,01dh	; aaf8  ..............".
	defb 025h,000h,022h,0e7h,000h,0e5h,081h,011h,004h,0abh,08dh,011h,002h,014h,020h,01bh	; ab08  %."........... .
	defb 024h,000h,020h,0e7h,000h,0e5h,081h,011h,015h,0abh,081h,010h,001h,0abh,08dh,010h	; ab18  $. .............
	defb 002h,012h,01eh,019h,022h,000h,01eh,019h,012h,014h,020h,01bh,024h,000h,020h,01bh	; ab28  ...."..... .$. .
	defb 014h,016h,022h,01dh,027h,0e7h,025h,000h,0e5h,016h,022h,01dh,029h,0e7h,025h,000h	; ab38  ..".'.%...".).%.
	defb 0e5h,081h,010h,029h,0abh,080h,0feh,0aah,02eh,0e5h,031h,035h,038h,0e7h,037h,000h	; ab48  ...)......158.7.
	defb 0e5h,035h,037h,033h,0e9h,000h,0e7h,02ch,0ebh,030h,0e5h,02eh,02ch,0f3h,000h,0e5h	; ab58  .573...,.0..,...
	defb 02eh,0e5h,031h,035h,038h,0e7h,037h,000h,0e5h,035h,037h,033h,0e9h,000h,0e7h,02ch	; ab68  ..158.7..573...,
	defb 0f4h,000h,0e5h,030h,0e7h,02ch,0e5h,031h,02ch,033h,02ch,031h,030h,0e7h,02ch,033h	; ab78  ...0.,.1,3,10.,3
	defb 0e5h,031h,030h,000h,031h,0e7h,030h,033h,0e5h,031h,030h,02eh,02ch,02eh,0fch,000h	; ab88  .10.1.03.10.,...
	defb 0f3h,030h,0e7h,02ch,033h,0e5h,031h,030h,000h,031h,0e7h,030h,033h,0e5h,031h,030h	; ab98  .0.,3.10.1.03.10
	defb 02eh,02ch,000h,02eh,0f5h,000h,0ebh,080h,050h,0abh,000h,0edh,000h,0e5h,02ch,0f5h	; aba8  .,......P.....,.
	defb 000h,0e3h,030h,0e5h,02eh,02ch,0f3h,000h,0e3h,000h,02eh,0e5h,031h,035h,038h,0e7h	; abb8  ..0..,......158.
	defb 037h,000h,0e3h,000h,035h,0e5h,037h,033h,0e9h,000h,0f1h,000h,0e5h,02ch,0f4h,033h	; abc8  7...5.73.....,.3
	defb 0f2h,035h,0e7h,036h,035h,0e5h,033h,0e7h,030h,036h,0e5h,035h,033h,000h,035h,0e7h	; abd8  .5.65.3.06.53.5.
	defb 033h,036h,0e5h,035h,033h,031h,030h,025h,0fch,000h,0fbh,030h,0e7h,02ch,033h,0e5h	; abe8  36.5310%...0.,3.
	defb 031h,030h,000h,031h,0e7h,030h,033h,0e5h,031h,030h,02eh,02ch,0f1h,000h,0e5h,02eh	; abf8  10.1.03.10.,....
	defb 0fch,000h,0e9h,080h,0b2h,0abh,003h,000h,001h,00fh,004h,000h,00ch,002h,000h,02dh	; ac08  ...............-
	defb 0ach,001h,001h,00dh,002h,000h,0f4h,002h,001h,071h,0ach,002h,003h,00eh,002h,000h	; ac18  .........q......
	defb 0f4h,002h,002h,0a7h,0ach,096h,0f7h,08dh,010h,002h,02eh,0f2h,02bh,0e5h,02ch,02bh	; ac28  ............+.,+
	defb 000h,027h,0f3h,000h,0e5h,022h,024h,027h,02eh,000h,02eh,000h,032h,02eh,000h,030h	; ac38  .'..."$'....2..0
	defb 0fah,081h,010h,032h,0ach,02eh,0e5h,037h,0e7h,035h,0e5h,038h,037h,035h,033h,02bh	; ac48  ...2...7.5.8753+
	defb 02eh,033h,035h,038h,037h,035h,033h,030h,02ch,031h,02ch,033h,02ch,031h,02ch,030h	; ac58  .3587530,1,3,1,0
	defb 02ch,027h,031h,030h,0e7h,02ch,080h,02fh,0ach,096h,0f7h,08dh,010h,002h,08dh,011h	; ac68  ,'10.,./........
	defb 00ch,02bh,0e5h,027h,081h,011h,079h,0ach,020h,02ch,022h,02ch,024h,02ch,027h,030h	; ac78  .+.'..y. ,",$,'0
	defb 081h,010h,076h,0ach,08dh,010h,008h,02bh,027h,081h,010h,08fh,0ach,020h,000h,029h	; ac88  ..v....+'.... .)
	defb 000h,024h,000h,029h,000h,020h,0f2h,027h,0e5h,020h,0e7h,024h,080h,073h,0ach,096h	; ac98  .$.). .'. .$.s..
	defb 0f7h,097h,013h,0adh,08dh,010h,006h,02eh,0e5h,000h,02eh,000h,081h,010h,0afh,0ach	; aca8  ................
	defb 097h,01ah,0adh,027h,000h,027h,001h,027h,001h,02ch,001h,097h,013h,0adh,08dh,010h	; acb8  ...'.'.'.,......
	defb 006h,02eh,0e5h,000h,02eh,000h,081h,010h,0c9h,0ach,097h,022h,0adh,027h,000h,027h	; acc8  ...........".'.'
	defb 001h,027h,001h,0e3h,001h,02ch,001h,001h,001h,097h,013h,0adh,02eh,0e5h,000h,02eh	; acd8  .'...,..........
	defb 001h,02eh,000h,02eh,001h,097h,02dh,0adh,02eh,000h,02eh,001h,02eh,000h,02eh,000h	; ace8  ......-.........
	defb 097h,035h,0adh,024h,001h,022h,001h,024h,001h,022h,001h,038h,030h,0e3h,001h,02ch	; acf8  .5.$.".$.".80..,
	defb 001h,030h,001h,02ch,0e5h,02eh,030h,033h,080h,0a9h,0ach,020h,020h,064h,044h,000h	; ad08  .0.,..03...  dD.
	defb 013h,0adh,020h,020h,064h,044h,020h,044h,064h,044h,020h,020h,064h,044h,020h,044h	; ad18  ..  dD DdD  dD D
	defb 044h,064h,044h,044h,044h,020h,020h,064h,044h,020h,020h,064h,020h,020h,044h,020h	; ad28  DdDDD  dD  d  D
	defb 044h,020h,044h,020h,044h,064h,064h,044h,064h,044h,064h,044h,064h,064h,064h,064h	; ad38  D D DddDdDdDdddd
	defb 003h,000h,001h,00fh,002h,000h,000h,002h,000h,067h,0adh,001h,001h,00dh,002h,000h	; ad48  .........g......
	defb 00ch,002h,001h,0cch,0adh,002h,003h,00eh,002h,000h,000h,002h,002h,031h,0aeh,08dh	; ad58  .............1..
	defb 010h,002h,029h,0e5h,024h,027h,028h,029h,02ch,02bh,027h,022h,02eh,02ch,029h,02ch	; ad68  ..).$'(),+'".,),
	defb 02bh,029h,027h,029h,024h,027h,028h,029h,02ch,02bh,027h,022h,022h,023h,023h,024h	; ad78  +)')$'(),+'""##$
	defb 024h,027h,027h,081h,010h,06ah,0adh,029h,0e3h,024h,027h,028h,029h,02ch,000h,0fdh	; ad88  $''..j.).$'(),..
	defb 08dh,010h,002h,02ch,0e5h,01bh,02ah,02bh,02ch,02fh,02eh,02ah,019h,025h,02fh,02ch	; ad98  ...,..*+,/.*.%/,
	defb 02fh,02eh,02ch,02ah,02ch,01bh,02ah,02bh,02ch,02fh,02eh,02ah,019h,019h,01ah,01ah	; ada8  /.,*,.*+,/.*....
	defb 01bh,01bh,02ah,02ah,081h,010h,09bh,0adh,029h,0e3h,024h,027h,028h,029h,02ch,000h	; adb8  ..**....).$'(),.
	defb 0fdh,080h,067h,0adh,08dh,010h,002h,035h,0e5h,030h,033h,034h,035h,038h,037h,033h	; adc8  ..g....5.0345873
	defb 02eh,03ah,038h,035h,038h,037h,035h,033h,035h,030h,033h,034h,035h,038h,037h,033h	; add8  .:85875350345873
	defb 02eh,02eh,02fh,02fh,030h,030h,033h,033h,081h,010h,0cfh,0adh,035h,0e3h,030h,033h	; ade8  ..//0033....5.03
	defb 034h,035h,038h,000h,0fdh,08dh,010h,002h,038h,0e5h,027h,036h,037h,038h,03bh,03ah	; adf8  458.....8.'678.:
	defb 036h,025h,031h,03bh,038h,03bh,03ah,038h,036h,038h,027h,036h,037h,038h,03bh,03ah	; ae08  6%1.8.:868'678.:
	defb 036h,025h,025h,026h,026h,027h,027h,036h,036h,081h,010h,000h,0aeh,035h,0e3h,030h	; ae18  6%%&&''66....5.0
	defb 033h,034h,035h,038h,000h,0fdh,080h,0cch,0adh,08dh,010h,001h,097h,0f0h,0aeh,08dh	; ae28  3458............
	defb 011h,003h,011h,0e3h,011h,01dh,01dh,011h,011h,01dh,01dh,011h,011h,01dh,01dh,011h	; ae38  ................
	defb 01dh,011h,01dh,081h,011h,03ah,0aeh,016h,016h,022h,022h,015h,015h,021h,021h,097h	; ae48  .....:...""..!!.
	defb 0f7h,0aeh,014h,014h,020h,020h,013h,013h,01fh,01fh,097h,0f0h,0aeh,08dh,011h,003h	; ae58  ....  ..........
	defb 011h,0e3h,011h,01dh,01dh,011h,011h,01dh,01dh,011h,011h,01dh,01dh,011h,01dh,011h	; ae68  ................
	defb 01dh,081h,011h,068h,0aeh,097h,0fch,0aeh,016h,016h,022h,022h,015h,015h,021h,021h	; ae78  ...h......""..!!
	defb 014h,014h,020h,020h,013h,013h,01fh,01fh,081h,010h,0c2h,0aeh,097h,00ch,0afh,011h	; ae88  ..  ............
	defb 011h,011h,011h,011h,011h,097h,010h,0afh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh	; ae98  ................
	defb 01dh,01dh,097h,00ch,0afh,016h,016h,016h,016h,015h,015h,015h,015h,014h,014h,014h	; aea8  ................
	defb 014h,013h,013h,013h,013h,089h,003h,080h,034h,0aeh,089h,0fdh,097h,00ch,0afh,011h	; aeb8  ........4.......
	defb 011h,011h,011h,011h,011h,097h,010h,0afh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh	; aec8  ................
	defb 01dh,01dh,097h,00ch,0afh,016h,016h,016h,016h,015h,015h,015h,015h,014h,014h,014h	; aed8  ................
	defb 014h,013h,013h,013h,013h,080h,031h,0aeh,064h,020h,020h,020h,000h,0f0h,0aeh,064h	; aee8  ......1.d   ...d
	defb 020h,000h,0f7h,0aeh,064h,064h,064h,064h,064h,064h,064h,064h,064h,020h,020h,064h	; aef8   ...ddddddddd  d
	defb 020h,020h,064h,020h,064h,000h,00ch,0afh,020h,000h,010h,0afh	; af08    d d... ...

; ======================================================================
; CODIGO 0xaf14..0xb04b  (311 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== la contrasena: 20 letras de 5 bits (alfabeto de b1:B063) con todo lo que se lleva y dos sumas de control =====
; ----------------------------------------------------------------------
hace_contrasena:		; (funcion 6) la contrasena de la partida en 0xE023-0xE036: bolsas, vida, espada, escudo, armadura, objetos, cristales, dinero, jefes, objetos 0x0C y 4 bits al azar; dos sumas; todo cifrado y en pantalla
	ld hl,0e023h		;af14   ; los 20 bytes a 0
	ld de,0e024h		;af17   ; los 20 bytes (0xE023-0xE036) a cero
	ld bc,00013h		;af1a   ; 0x14 bytes
	ld (hl),000h		;af1d
	ldir		;af1f
	ld hl,0e025h		;af21   ; desde 0xE025 (las 2 primeras letras son la suma)
	ld c,000h		;af24   ; C = los bits ya metidos en la letra
	ld a,(0e063h)		;af26   ; las bolsas: 8 + 6 bits
	ld b,008h		;af29   ; 8 bits
	call mete_bits		;af2b   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,(0e064h)		;af2e   ; las otras bolsas, 6 bits
	ld b,006h		;af31
	call mete_bits		;af33   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,(0e061h)		;af36   ; los aumentos de vida: 8 + 5 bits
	ld b,008h		;af39   ; 8 bits
	call mete_bits		;af3b   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,(0e062h)		;af3e   ; los otros aumentos, 5 bits
	ld b,005h		;af41
	call mete_bits		;af43   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,(0e020h)		;af46   ; la espada: 0, 1 (fuerza 2) o 2 (fuerza 6), 2 bits
	cp 002h		;af49   ; fuerza 2: valor 1
	jr nz,L_AF51		;af4b
	ld a,001h		;af4d
	jr z,L_AF5A		;af4f
L_AF51:
	cp 006h		;af51   ; fuerza 6: valor 2
	jr nz,L_AF59		;af53
	ld a,002h		;af55
	jr z,L_AF5A		;af57
L_AF59:
	xor a			;af59
L_AF5A:
	ld b,002h		;af5a   ; la espada (0, 1, 2): 2 bits
	call mete_bits		;af5c   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,(0e01fh)		;af5f   ; el escudo, 2 bits
	ld b,002h		;af62   ; el escudo: 2 bits
	call mete_bits		;af64   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,(0e021h)		;af67   ; la armadura, 2 bits
	ld b,002h		;af6a   ; la armadura: 2 bits
	call mete_bits		;af6c   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,(0e01dh)		;af6f   ; los objetos, 3 bits
	ld b,003h		;af72   ; los objetos: 3 bits
	call mete_bits		;af74   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,(0e05fh)		;af77   ; los cristales, 7 bits
	ld b,007h		;af7a   ; los cristales: 7 bits
	call mete_bits		;af7c   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,(0e051h)		;af7f   ; el dinero: 6 + 8 bits
	ld b,006h		;af82   ; el dinero, 6 bits altos
	call mete_bits		;af84   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,(0e050h)		;af87   ; 0xE050 dinero (b7:503E)
	ld b,008h		;af8a   ; y 8 bajos
	call mete_bits		;af8c   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,(0e01eh)		;af8f   ; los jefes vencidos, 7 bits (el 7, GOLVELLIUS, no se guarda)
	ld b,007h		;af92   ; los jefes: 7 bits
	call mete_bits		;af94   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,(0e0a4h)		;af97   ; los objetos 0x0C, 2 bits
	ld b,002h		;af9a   ; los objetos 0x0C: 2 bits
	call mete_bits		;af9c   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,r		;af9f   ; 4 bits al azar (R): la misma partida da contrasenas distintas
	ld b,004h		;afa1   ; 4 bits al azar
	call mete_bits		;afa3   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	xor a			;afa6   ; la suma de las 14 letras de datos...
	ld h,a			;afa7   ; la suma a cero
	ld l,a			;afa8
	ld d,a			;afa9
	ld c,a			;afaa
	exx			;afab
	ld hl,0e025h		;afac   ; desde la letra 2, 14 letras
	ld b,00eh		;afaf
L_AFB1:
	ld a,(hl)			;afb1   ; la suma de los 14 datos
	exx			;afb2
	ld e,a			;afb3   ; la suma de 16 bits
	add hl,de			;afb4
	exx			;afb5
	inc hl			;afb6
	djnz L_AFB1		;afb7
	exx			;afb9
	ld e,l			;afba   ; DE = la suma
	ld d,h			;afbb   ; DE = la suma
	ld a,h			;afbc
	ld hl,0e033h		;afbd   ; ...a las letras 0x10-0x11...
	ld b,002h		;afc0   ; sus 2 bits altos y 8 bajos a las letras 0x10-0x11...
	call mete_bits		;afc2   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,e			;afc5   ; los 8 bits bajos
	ld b,008h		;afc6
	call mete_bits		;afc8   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld hl,0e023h		;afcb   ; ...y a las 0-1
	ld a,d			;afce   ; ...y a las 0-1
	ld b,002h		;afcf
	call mete_bits		;afd1   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,e			;afd4   ; los 8 bajos
	ld b,008h		;afd5
	call mete_bits		;afd7   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld hl,0e023h		;afda   ; la clave: (letra 0 + letra 1) & 0x1F
	ld a,(hl)			;afdd   ; letra 0...
	inc hl			;afde
	add a,(hl)			;afdf   ; ...+ letra 1
	inc hl			;afe0
	and 01fh		;afe1
	ld b,010h		;afe3   ; 16 letras cifradas
cifra:		; cada letra de 2 en adelante XOR la anterior, empezando por (letra 0 + letra 1) & 0x1F
	xor (hl)			;afe5   ; XOR la clave (que es la letra anterior cifrada)
	ld (hl),a			;afe6   ; al sprite
	inc hl			;afe7
	djnz cifra		;afe8
	xor a			;afea   ; la suma de las 18 primeras a las letras 0x12-0x13
	ld l,a			;afeb   ; la suma a cero
	ld h,a			;afec
	ld d,a			;afed
	ld c,a			;afee
	exx			;afef
	ld hl,0e023h		;aff0
	ld b,012h		;aff3
L_AFF5:
	ld a,(hl)			;aff5   ; la suma de las 18 primeras
	exx			;aff6   ; la suma de 16 bits
	ld e,a			;aff7
	add hl,de			;aff8
	exx			;aff9
	inc hl			;affa
	djnz L_AFF5		;affb
	exx			;affd
	ld e,l			;affe   ; sus 10 bits
	ld a,h			;afff
	ld hl,0e035h		;b000   ; a las letras 0x12-0x13
	ld b,002h		;b003   ; 2 bits altos
	call mete_bits		;b005   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld a,e			;b008
	ld b,008h		;b009   ; 8 bajos
	call mete_bits		;b00b   ; mete_bits: mete los B bits altos de A en las letras de 5 bits
	ld b,014h		;b00e   ; cada letra + su posicion (20, 19...) & 0x1F
	ld hl,0e023h		;b010   ; las 20, + su posicion
L_B013:
	ld a,(hl)			;b013   ; + su posicion (20 a 1)
	add a,b			;b014
	and 01fh		;b015
	ld (hl),a			;b017   ; al sprite
	inc hl			;b018
	djnz L_B013		;b019
	call 04010h		;b01b   ; las 20 letras en dos filas de 10 (0x39C7) por el alfabeto
	ld a,(00007h)		;b01e   ; el puerto de escritura del VDP (0x98)
	ld c,a			;b021   ; en C
	ld hl,0e023h		;b022
	exx			;b025
	ld hl,039c7h		;b026   ; en 0x39C7, dos filas de 10
	ld de,00020h		;b029
	ld b,002h		;b02c
L_B02E:
	call 00053h		;b02e   ; BIOS SETWRT - Enables VDP to write
	exx			;b031
	ld b,00ah		;b032
una_letra:		; la letra (0-31) por el alfabeto b1:B063
	ld e,(hl)			;b034   ; el valor de la letra
	ld d,000h		;b035
	push hl			;b037   ; la letra en el alfabeto
	ld hl,0b063h		;b038   ; su caracter en el alfabeto
	add hl,de			;b03b
	ld a,(hl)			;b03c
	out (c),a		;b03d   ; a la pantalla
	pop hl			;b03f
	inc hl			;b040
	djnz una_letra		;b041
	exx			;b043   ; la segunda fila
	add hl,de			;b044   ; la fila siguiente
	djnz L_B02E		;b045
	call 04019h		;b047   ; vdp_con_irq: R1 = 0xE2
	ret			;b04a

; ----------------------------------------------------------------------
; DATOS palabras_contrasena: lo que queda delante del alfabeto
;   0xb04b..0xb063  (24 bytes)
DATA_palabras_contrasena:
	defb 045h,039h,059h,04fh,055h,052h,020h,050h,041h,053h,053h,020h,057h,04fh,052h,044h	; b04b  E9YOUR PASS WORD
	defb 0ffh,08bh,039h,049h,053h,0ffh,0ffh,0ffh	; b05b  ..9IS...

; ----------------------------------------------------------------------
; DATOS alfabeto: las 32 letras de la contrasena:
;   PBZFNA3C4TGRDOWM2SJI8KLV7Q5UYH6E
;   0xb063..0xb083  (32 bytes)
DATA_alfabeto:
	defb 050h,042h,05ah,046h,04eh,041h,033h,043h,034h,054h,047h,052h,044h,04fh,057h,04dh	; b063  PBZFNA3C4TGRDOWM
	defb 032h,053h,04ah,049h,038h,04bh,04ch,056h,037h,051h,035h,055h,059h,048h,036h,045h	; b073  2SJI8KLV7Q5UYH6E

; ======================================================================
; CODIGO 0xb083..0xb1f6  (371 bytes)
; ======================================================================


letra_valor:		; A = el valor (0-31) de la letra de (DE) en el alfabeto; 0xFF si no esta
	push bc			;b083
	ex de,hl			;b084
	ld hl,0b063h		;b085
	ld b,020h		;b088
L_B08A:
	ld a,(de)			;b08a   ; la letra esta en el alfabeto?
	cp (hl)			;b08b
	jr z,L_B096		;b08c
	inc hl			;b08e
	djnz L_B08A		;b08f
	ex de,hl			;b091
	ld a,0ffh		;b092   ; no: 0xFF
	pop bc			;b094
	ret			;b095
L_B096:
	ex de,hl			;b096
	ld a,020h		;b097
	sub b			;b099
	pop bc			;b09a
	ret			;b09b
pide_contrasena:		; (funcion 7) la pantalla INPUT PASSWORD: un cursor por el teclado de letras de la pantalla (direcciones) o el teclado del ordenador; ',' borra, '-' salta, '.' acaba; con 20 letras se comprueba (b1:B336)
	ld a,022h		;b09c
	call 04046h		;b09e   ; b1 funcion 0x02: calla
	call 04055h		;b0a1   ; pantalla_off: R1 = 0x80
	ld a,060h		;b0a4
	call 04046h		;b0a6   ; b3 funcion 0x00: fondo_mapa
	call 0408bh		;b0a9   ; pinta_marco: el marco del marcador
	call 04010h		;b0ac   ; vdp_sin_irq: R1 = 0xC2
	ld a,0c2h		;b0af
	call 04046h		;b0b1   ; b6 funcion 0x02: fuente_3
	call 04019h		;b0b4   ; vdp_con_irq: R1 = 0xE2
	ld hl,0b23dh		;b0b7
	call 04022h		;b0ba   ; pinta_texto: [VRAM][caracteres..0xFF] hasta 0xFFFF, desde HL
	ld a,010h		;b0bd   ; sonido 0x10: la musica de la contrasena
	call 0404ch		;b0bf   ; sonido 0x10
	ld hl,00000h		;b0c2   ; el cursor en la letra (0, 0) del teclado de pantalla
	ld (0e017h),hl		;b0c5   ; 0xE017 columna de la pantalla en el mundo (b7:4CBC)
	ld hl,0e080h		;b0c8   ; las 20 letras escritas (0xE080) a 0
	ld de,0e081h		;b0cb
	ld (hl),000h		;b0ce
	ld bc,00013h		;b0d0
	ldir		;b0d3
contrasena_otra:		; empieza a escribir: posicion 0x3A48, 20 letras
	ld hl,03a48h		;b0d5   ; la primera letra en 0x3A48
	ld (0e07bh),hl		;b0d8
	ld hl,0e080h		;b0db   ; las letras escritas en 0xE080
	ld (0e07dh),hl		;b0de
	ld a,030h		;b0e1   ; el color que parpadea
	ld (0e07ah),a		;b0e3
	ld b,014h		;b0e6   ; 20 letras
cada_letra:		; cada letra: el cursor, la letra que hay debajo parpadea; con la direccion se mueve (b1:B4C2); con el disparo o una tecla se escribe
	push bc			;b0e8
L_B0E9:
	call 04028h		;b0e9   ; espera_cuadro: espera a que la interrupcion suba 0xE002 y lo vuelve a 0
	call 04010h		;b0ec   ; vdp_sin_irq: R1 = 0xC2
	ld hl,(0e07bh)		;b0ef   ; debajo de la letra
	ld de,00020h		;b0f2   ; la fila de debajo
	add hl,de			;b0f5
	ld a,01ah		;b0f6   ; el cursor (patron 0x1A) bajo la letra
	call 0004dh		;b0f8   ; BIOS WRTVRM - Writes data in VRAM
	call letra_cursor		;b0fb   ; la letra elegida del teclado de pantalla parpadea (cambia su color)
	ld l,a			;b0fe   ; HL = A
	ld h,000h		;b0ff   ; el color del patron de la letra del cursor (VRAM 0x2800 + letra * 8)...
	add hl,hl			;b101   ; * 4
	add hl,hl			;b102   ; la letra * 8
	add hl,hl			;b103
	ld de,02800h		;b104   ; + 0x2800: su color en el tercio 2
	add hl,de			;b107
	ld bc,00008h		;b108   ; 8 bytes
	ld a,(0e07ah)		;b10b   ; ...cambia cada cuadro: parpadea
	add a,020h		;b10e   ; el color siguiente (+0x20)
	ld (0e07ah),a		;b110
	call 00056h		;b113   ; BIOS FILVRM - Fills VRAM with value
	call 04019h		;b116   ; vdp_con_irq: R1 = 0xE2
	call direccion_cursor		;b119   ; una direccion: mueve el cursor
	or a			;b11c   ; una direccion?
	jp nz,mueve_cursor		;b11d   ; mueve_cursor: la direccion
	ld a,(0e000h)		;b120   ; disparo?
	bit 4,a		;b123   ; el disparo pulsado?
	jr z,L_B15C		;b125
	xor a			;b127   ; suelto
	ld (0e075h),a		;b128   ; 0xE075 el disparo se ha soltado (b7:451A)
	call tecla		;b12b   ; no: una tecla del teclado del ordenador?
	jp c,L_B0E9		;b12e
	push af			;b131   ; tecla: sonido 0x21 y se escribe
	ld a,021h		;b132   ; sonido 0x21
	call 0404ch		;b134   ; sonido 0x21
	ld hl,(0e07bh)		;b137   ; el cursor sube
	ld de,00020h		;b13a
	add hl,de			;b13d
	call 04010h		;b13e   ; vdp_sin_irq: R1 = 0xC2
	ld a,02fh		;b141   ; el cursor sube (patron 0x2F)
	call 0004dh		;b143   ; BIOS WRTVRM - Writes data in VRAM
	call 04019h		;b146   ; vdp_con_irq: R1 = 0xE2
	pop af			;b149
	cp 02ch		;b14a   ; ',' borra la anterior
	jp z,borra		;b14c   ; borra: ','
	cp 02dh		;b14f   ; '-' deja el hueco
	jp z,salta_letra		;b151   ; salta_letra: '-'
	cp 02eh		;b154   ; '.' acaba
	jp z,comprueba		;b156   ; comprueba: las 20 letras
	jp escribe_letra		;b159   ; escribe_letra: la letra en la pantalla y en 0xE080
L_B15C:
	ld hl,0e075h		;b15c   ; el disparo: la letra del teclado de pantalla
	ld a,(hl)			;b15f   ; el disparo se habia soltado?
	or a			;b160   ; ya se habia pulsado: nada
	jr nz,L_B0E9		;b161
	ld (hl),001h		;b163   ; ya no
	ld a,021h		;b165   ; sonido 0x21
	call 0404ch		;b167   ; sonido 0x21
	ld hl,(0e07bh)		;b16a   ; el cursor sube (patron 0x2F)
	ld de,00020h		;b16d   ; la fila de debajo
	add hl,de			;b170
	call 04010h		;b171   ; vdp_sin_irq: R1 = 0xC2
	ld a,02fh		;b174   ; el cursor sube (patron 0x2F)
	call 0004dh		;b176   ; BIOS WRTVRM - Writes data in VRAM
	call 04019h		;b179   ; vdp_con_irq: R1 = 0xE2
	call letra_cursor		;b17c   ; la letra del teclado de pantalla
	cp 02ch		;b17f   ; ',' borra
	jr z,borra		;b181
	cp 02dh		;b183   ; '-' salta
	jr z,salta_letra		;b185
	cp 02eh		;b187   ; '.' acaba
	jp z,comprueba		;b189   ; comprueba: las 20 letras
escribe_letra:		; la letra en la pantalla y en 0xE080
	push af			;b18c   ; la letra...
	call 04010h		;b18d   ; vdp_sin_irq: R1 = 0xC2
	pop af			;b190
	push af			;b191
	ld hl,(0e07bh)		;b192   ; ...en la pantalla...
	call 0004dh		;b195   ; BIOS WRTVRM - Writes data in VRAM
	call 04019h		;b198   ; vdp_con_irq: R1 = 0xE2
	pop af			;b19b
	ld hl,(0e07dh)		;b19c   ; ...y en la lista
	ld (hl),a			;b19f   ; al sprite
	inc hl			;b1a0
	ld (0e07dh),hl		;b1a1
	jr siguiente		;b1a4
salta_letra:		; '-': deja el hueco y sigue
	ld hl,(0e07dh)		;b1a6
	inc hl			;b1a9
	ld (0e07dh),hl		;b1aa
siguiente:		; la posicion siguiente (de 0x3A51 salta a la segunda fila, 0x3A88); con 20, a comprobar
	ld hl,(0e07bh)		;b1ad
	inc hl			;b1b0   ; la posicion siguiente
	ld a,l			;b1b1
	cp 052h		;b1b2   ; fin de la primera fila (0x3A52)...
	jr nz,L_B1B9		;b1b4
	ld hl,03a88h		;b1b6   ; ...a la segunda (0x3A88)
L_B1B9:
	ld (0e07bh),hl		;b1b9
	pop bc			;b1bc
	dec b			;b1bd
	jp nz,cada_letra		;b1be   ; cada_letra: cada letra
	push bc			;b1c1
	jp comprueba		;b1c2   ; comprueba: las 20 letras
borra:		; ',': la anterior (de 0x3A88 vuelve a 0x3A51)
	pop bc			;b1c5
	ld a,b			;b1c6   ; al principio: nada que borrar
	cp 014h		;b1c7
	jp z,cada_letra		;b1c9   ; cada_letra: cada letra
	inc b			;b1cc   ; una menos
	push bc			;b1cd
	ld hl,(0e07bh)		;b1ce
	ld a,l			;b1d1
	cp 088h		;b1d2   ; de la segunda fila a la primera
	jr nz,L_B1D9		;b1d4
	ld hl,03a52h		;b1d6
L_B1D9:
	dec hl			;b1d9   ; la posicion anterior
	ld (0e07bh),hl		;b1da
	ld hl,(0e07dh)		;b1dd   ; y la letra anterior de la lista
	dec hl			;b1e0
	ld (0e07dh),hl		;b1e1
	jr $+86		;b1e4
mueve_cursor:		; la direccion (1, 3, 5, 7) por la tabla b1:B1F6
	ld de,(0e017h)		;b1e6   ; 0xE017 columna de la pantalla en el mundo (b7:4CBC)
	ld c,a			;b1ea   ; C = la direccion
	ld b,000h		;b1eb
	ld hl,0b1f6h		;b1ed
	add hl,bc			;b1f0
	ld a,(hl)			;b1f1
	dec hl			;b1f2
	ld l,(hl)			;b1f3
	ld h,a			;b1f4
	jp (hl)			;b1f5

; ----------------------------------------------------------------------
; DATOS dir_cursor: izquierda (b1:B1FE), abajo (B229), arriba (B21B), derecha
;   (B20C)
;   0xb1f6..0xb1fe  (8 bytes)
DATA_dir_cursor:
	defw 0b1feh,0b229h,0b21bh,0b20ch	; b1f6  -> cursor_izq cursor_abajo cursor_arriba cursor_der

; ======================================================================
; CODIGO 0xb1fe..0xb23d  (63 bytes)
; ======================================================================


cursor_izq:		; columna - 1 (de 0 a 8)
	call color_letra		;b1fe   ; color_letra: el color de la letra del cursor
	ld a,e			;b201
	or a			;b202
	jr z,L_B208		;b203
	dec e			;b205
	jr L_B236		;b206
L_B208:
	ld e,008h		;b208
	jr L_B236		;b20a
cursor_der:		; columna + 1 (de 8 a 0)
	call color_letra		;b20c   ; color_letra: el color de la letra del cursor
	ld a,e			;b20f
	cp 008h		;b210
	jr z,L_B217		;b212
	inc e			;b214
	jr L_B236		;b215
L_B217:
	ld e,000h		;b217
	jr L_B236		;b219
cursor_arriba:		; fila - 1 (de 0 a 3)
	call color_letra		;b21b   ; color_letra: el color de la letra del cursor
	ld a,d			;b21e
	or a			;b21f
	jr z,L_B225		;b220
	dec d			;b222
	jr L_B236		;b223
L_B225:
	ld d,003h		;b225
	jr L_B236		;b227
cursor_abajo:		; fila + 1 (de 3 a 0)
	call color_letra		;b229   ; color_letra: el color de la letra del cursor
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
; DATOS txt_contrasena: INPUT PASSWORD, el teclado de pantalla (A-Z, 2-8 , -
;   .), las rayas y "パスワードが ちがいます。" (la contrasena no es correcta)
;   0xb23d..0xb2f5  (184 bytes)
DATA_txt_contrasena:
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


letra_cursor:		; A = la letra del teclado de pantalla en la fila (0xE018) y columna (0xE017): b1:B2BA + fila * 9 + columna
	ld bc,(0e017h)		;b2f5   ; 0xE017 columna de la pantalla en el mundo (b7:4CBC)
	ld a,b			;b2f9   ; fila * 9...
	add a,a			;b2fa   ; fila * 3...
	add a,b			;b2fb
	ld b,a			;b2fc
	add a,a			;b2fd   ; ...* 3 = fila * 9
	add a,b			;b2fe
	add a,c			;b2ff   ; ...+ columna
	ld c,a			;b300
	ld b,000h		;b301
	ld hl,0b2bah		;b303   ; el teclado de pantalla (b1:B2BA)
	add hl,bc			;b306   ; la letra
	ld a,(hl)			;b307
	ret			;b308
color_letra:		; el color de la letra del cursor: las cifras 0xF0, las letras 0xA0
	push de			;b309
	call letra_cursor		;b30a   ; letra_cursor: A = la letra del teclado de pantalla en la fila
	ld l,a			;b30d   ; HL = A
	ld h,000h		;b30e   ; el color de la letra (VRAM 0x2800 + letra * 8)
	add hl,hl			;b310   ; * 4
	add hl,hl			;b311   ; la letra * 8
	add hl,hl			;b312
	ld de,02800h		;b313
	add hl,de			;b316   ; + 0x2800
	cp 030h		;b317   ; las cifras 0-9...
	jr c,L_B324		;b319
	cp 03ah		;b31b
	jr nc,L_B324		;b31d
	ld a,0f0h		;b31f   ; las cifras: 0xF0 (blanco sobre negro)
	ex af,af'			;b321
	jr L_B327		;b322
L_B324:
	ld a,0a0h		;b324   ; ...y las letras
	ex af,af'			;b326
L_B327:
	call 04010h		;b327   ; vdp_sin_irq: R1 = 0xC2
	ld bc,00008h		;b32a
	ex af,af'			;b32d
	call 00056h		;b32e   ; BIOS FILVRM - Fills VRAM with value
	call 04019h		;b331   ; vdp_con_irq: R1 = 0xE2
	pop de			;b334
	ret			;b335
comprueba:		; las 20 letras: cada una por el alfabeto, menos su posicion, descifradas; las dos sumas tienen que dar; si dan, se cargan bolsas, vida, espada, escudo, armadura, objetos, cristales, dinero, jefes y objetos 0x0C, y se espera al disparo para jugar (0xE03C = 1)
	pop bc			;b336
	ld hl,0e080h		;b337   ; lo escrito a 0xE023
	ld de,0e023h		;b33a
	ld bc,00014h		;b33d
	ldir		;b340
	call color_letra		;b342   ; color_letra: el color de la letra del cursor
	ld hl,0e023h		;b345
	ld b,014h		;b348   ; cada letra a su valor (0-31); una que no esta: mal
L_B34A:
	ld a,(hl)			;b34a
	call letra_valor		;b34b   ; letra_valor: A = el valor
	cp 0ffh		;b34e
	jp z,mal		;b350   ; mal: "パスワードが ちがいます。" 0x80 cuadros y otra vez
	ld (hl),a			;b353   ; al sprite
	inc hl			;b354
	djnz L_B34A		;b355
	ld b,014h		;b357   ; menos su posicion
	ld hl,0e023h		;b359
L_B35C:
	ld a,(hl)			;b35c   ; cada letra menos su posicion
	sub b			;b35d   ; menos su posicion (20 a 1)
	and 01fh		;b35e
	ld (hl),a			;b360   ; al sprite
	inc hl			;b361
	djnz L_B35C		;b362
	xor a			;b364   ; la suma de las 18 primeras...
	ld h,a			;b365   ; la suma a cero
	ld l,a			;b366
	ld d,a			;b367
	exx			;b368
	ld hl,0e023h		;b369
	ld b,012h		;b36c   ; 18 letras
L_B36E:
	ld a,(hl)			;b36e   ; la suma de las 18 primeras
	inc hl			;b36f
	exx			;b370
	ld e,a			;b371
	add hl,de			;b372
	exx			;b373
	djnz L_B36E		;b374
	exx			;b376
	ld e,l			;b377   ; sus 10 bits altos, en dos letras de 5
	rl e		;b378   ; << 3
	rl h		;b37a
	rl e		;b37c
	rl h		;b37e
	rl e		;b380
	rl h		;b382
	ld a,h			;b384   ; la de arriba
	and 01fh		;b385
	ld d,a			;b387
	ld a,l			;b388   ; la de abajo
	and 01fh		;b389
	ld e,a			;b38b
	ld hl,0e035h		;b38c   ; ...tiene que ser la de las letras 0x12-0x13
	ld a,d			;b38f   ; tienen que ser las letras 0x12-0x13
	cp (hl)			;b390   ; igual que la letra 0x12?
	jp nz,mal		;b391   ; mal: "パスワードが ちがいます。" 0x80 cuadros y otra vez
	inc hl			;b394
	ld a,e			;b395
	cp (hl)			;b396   ; igual que la letra 0x13?
	jp nz,mal		;b397   ; mal: "パスワードが ちがいます。" 0x80 cuadros y otra vez
	ld b,00fh		;b39a   ; descifra: cada una XOR la anterior...
	ld hl,0e033h		;b39c
L_B39F:
	ld a,(hl)			;b39f   ; descifra de atras adelante: cada letra XOR la anterior
	inc hl			;b3a0
	xor (hl)			;b3a1   ; XOR la siguiente
	ld (hl),a			;b3a2
	dec hl			;b3a3
	dec hl			;b3a4
	djnz L_B39F		;b3a5   ; de atras adelante
	dec hl			;b3a7   ; la primera: XOR (letra 0 + letra 1)
	ld a,(hl)			;b3a8
	inc hl			;b3a9
	add a,(hl)			;b3aa   ; (letra 0 + letra 1) & 0x1F...
	inc hl			;b3ab
	and 01fh		;b3ac
	xor (hl)			;b3ae   ; ...XOR la letra 2
	ld (hl),a			;b3af
	dec hl			;b3b0
	ld de,0e034h		;b3b1   ; las letras 0x10-0x11 tienen que ser las 0-1
	ld a,(de)			;b3b4   ; la letra 0x11...
	cp (hl)			;b3b5
	jp nz,mal		;b3b6   ; mal: "パスワードが ちがいます。" 0x80 cuadros y otra vez
	dec de			;b3b9
	dec hl			;b3ba
	ld a,(de)			;b3bb   ; ...y la 0x10
	cp (hl)			;b3bc
	jp nz,mal		;b3bd   ; mal: "パスワードが ちがいます。" 0x80 cuadros y otra vez
	xor a			;b3c0   ; la suma de los datos tiene que ser la de las letras 0-1
	ld h,a			;b3c1   ; la suma a cero
	ld l,a			;b3c2
	ld d,a			;b3c3
	exx			;b3c4
	ld hl,0e025h		;b3c5   ; la suma de los 14 datos (letras 2-15)
	ld b,00eh		;b3c8
L_B3CA:
	ld a,(hl)			;b3ca   ; la suma de las letras de datos
	inc hl			;b3cb
	exx			;b3cc
	ld e,a			;b3cd
	add hl,de			;b3ce
	exx			;b3cf
	djnz L_B3CA		;b3d0
	exx			;b3d2
	ld e,l			;b3d3   ; las letras 0-1: los 10 bits altos de la suma (en dos de 5)
	rl e		;b3d4   ; << 3: los bits altos a H
	rl h		;b3d6
	rl e		;b3d8
	rl h		;b3da
	rl e		;b3dc
	rl h		;b3de
	ld a,h			;b3e0   ; la letra de arriba (bits 5-9)
	and 01fh		;b3e1
	ld d,a			;b3e3
	ld a,l			;b3e4   ; la de abajo (bits 0-4)
	and 01fh		;b3e5
	ld e,a			;b3e7
	ld hl,0e023h		;b3e8   ; tienen que ser las de la contrasena
	ld a,d			;b3eb   ; igual que la letra 0?
	cp (hl)			;b3ec
	jp nz,mal		;b3ed   ; mal: "パスワードが ちがいます。" 0x80 cuadros y otra vez
	inc hl			;b3f0
	ld a,e			;b3f1   ; igual que la letra 1?
	cp (hl)			;b3f2
	jp nz,mal		;b3f3   ; mal: "パスワードが ちがいます。" 0x80 cuadros y otra vez
	ld hl,0e025h		;b3f6   ; bien: a sacar los datos
	ld c,000h		;b3f9   ; desde el bit 0 de la letra 2
	ld b,008h		;b3fb   ; las bolsas: 8 bits...
	call saca_bits		;b3fd   ; saca_bits: A = B bits de las letras de 5 bits
	ld (0e063h),a		;b400   ; 0xE063 bolsas de dinero: bits (b7:501B)
	ld b,006h		;b403   ; ...y 6
	call saca_bits		;b405   ; saca_bits: A = B bits de las letras de 5 bits
	ld (0e064h),a		;b408   ; las 6 de la segunda
	ld b,008h		;b40b   ; los aumentos de vida: 8...
	call saca_bits		;b40d   ; saca_bits: A = B bits de las letras de 5 bits
	ld (0e061h),a		;b410   ; 0xE061 vida: los bits de los aumentos (b7:4F42)
	ld b,005h		;b413   ; ...y 5
	call saca_bits		;b415   ; saca_bits: A = B bits de las letras de 5 bits
	ld (0e062h),a		;b418   ; los 5 de la segunda
	ld b,002h		;b41b   ; la espada: 2 bits
	call saca_bits		;b41d   ; saca_bits: A = B bits de las letras de 5 bits
	ld e,a			;b420   ; DE = A
	ld d,000h		;b421
	push hl			;b423
	ld hl,0b49ch		;b424   ; su fuerza (b1:B49C)
	add hl,de			;b427
	ld a,(hl)			;b428
	pop hl			;b429
	ld (0e020h),a		;b42a   ; 0xE020 espada: fuerza - 1 (b7:58D5)
	ld b,002h		;b42d   ; el escudo: 2 bits
	call saca_bits		;b42f   ; saca_bits: A = B bits de las letras de 5 bits
	ld (0e01fh),a		;b432   ; 0xE01F escudo (b7:5868)
	ld b,002h		;b435   ; la armadura: 2 bits
	call saca_bits		;b437   ; saca_bits: A = B bits de las letras de 5 bits
	ld (0e021h),a		;b43a   ; 0xE021 objeto 0xE021 (b7:4E85)
	ld b,003h		;b43d   ; los objetos: 3 bits
	call saca_bits		;b43f   ; saca_bits: A = B bits de las letras de 5 bits
	ld (0e01dh),a		;b442   ; 0xE01D objetos (bits; b7:4E90)
	ld b,007h		;b445   ; los cristales: 7 bits
	call saca_bits		;b447   ; saca_bits: A = B bits de las letras de 5 bits
	ld (0e05fh),a		;b44a   ; 0xE05F cristales (b7:5075)
	ld b,006h		;b44d   ; el dinero: 6 bits altos...
	call saca_bits		;b44f   ; saca_bits: A = B bits de las letras de 5 bits
	ld (0e051h),a		;b452   ; el dinero alto
	ld b,008h		;b455   ; ...y 8 bajos
	call saca_bits		;b457   ; saca_bits: A = B bits de las letras de 5 bits
	ld (0e050h),a		;b45a   ; 0xE050 dinero (b7:503E)
	ld b,007h		;b45d   ; los jefes vencidos: 7 bits
	call saca_bits		;b45f   ; saca_bits: A = B bits de las letras de 5 bits
	ld (0e01eh),a		;b462   ; 0xE01E jefes vencidos (b7:593D)
	ld b,002h		;b465   ; los objetos 0x0C: 2 bits
	call saca_bits		;b467   ; saca_bits: A = B bits de las letras de 5 bits
	ld (0e0a4h),a		;b46a   ; 0xE0A4 objetos 0x0C que se tienen (b7:4EB4)
	ld a,001h		;b46d   ; espera el disparo (soltado antes)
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
	ld a,001h		;b494   ; 0xE03C = 1: continuar
	ld (0e03ch),a		;b496
	jp 0406ah		;b499   ; pon_vdp: pantalla apagada, sonido 0 y los 8 registros del VDP de b7

; ----------------------------------------------------------------------
; DATOS fuerza_espada: la fuerza por el valor de la contrasena: 0, 2, 6
;   0xb49c..0xb49f  (3 bytes)
DATA_fuerza_espada:
	defb 000h,002h,006h	; b49c

; ======================================================================
; CODIGO 0xb49f..0xb581  (226 bytes)
; ======================================================================


mal:		; "パスワードが ちがいます。" 0x80 cuadros y otra vez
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
	jp contrasena_otra		;b4bf   ; contrasena_otra: empieza a escribir
direccion_cursor:		; (funcion 8) A = la direccion pulsada (1, 3, 5, 7; 0 nada), con repeticion: la primera vez enseguida, luego cada 4 cuadros tras 0x18
	call 04025h		;b4c2   ; lee_mando: 0xE000 = mandos 1 y 2 + cursores y espacio
	ld a,(0e001h)		;b4c5   ; 0xE001 direccion 1-9 (4 quieto; b7:43B8)
	ld hl,0e076h		;b4c8
	cp (hl)			;b4cb
	ld b,a			;b4cc
	jr z,repite		;b4cd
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
repite:		; la tecla sigue: la repeticion
	ld hl,0e077h		;b4db   ; la cuenta de la repeticion
	dec (hl)			;b4de
	ld a,(hl)			;b4df
	and 07fh		;b4e0   ; aun no
	jr nz,L_B4D9		;b4e2
	ld (hl),084h		;b4e4   ; cada 4 cuadros (0x84 & 0x7F)
	jr L_B4D5		;b4e6
mete_bits:		; mete los B bits altos de A en las letras de 5 bits (HL, C = los bits que van en la letra)
	ex af,af'			;b4e8
	ld a,008h		;b4e9   ; los 8 - B bits que sobran...
	sub b			;b4eb
	jr z,L_B4F6		;b4ec
	exx			;b4ee   ; ...fuera por arriba de A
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
	ex af,af'			;b502   ; un bit de A a la letra
	rla			;b503
	rl (hl)		;b504
	inc c			;b506
	ex af,af'			;b507
	ld a,c			;b508   ; 5 bits por letra
	cp 005h		;b509
	jr nz,L_B510		;b50b
	ld c,000h		;b50d
	inc hl			;b50f
L_B510:
	djnz L_B502		;b510   ; los B bits
	ld a,005h		;b512   ; lo que falta para completar la letra...
	sub c			;b514
	cp 005h		;b515
	ret z			;b517
	ld b,a			;b518   ; ...se deja corrido en su sitio
L_B519:
	rl (hl)		;b519
	djnz L_B519		;b51b
	ret			;b51d
saca_bits:		; A = B bits de las letras de 5 bits (HL, C)
	xor a			;b51e
	ex af,af'			;b51f
	ld a,c			;b520
	add a,003h		;b521
L_B523:
	rlc (hl)		;b523
	dec a			;b525
	jr nz,L_B523		;b526
L_B528:
	ex af,af'			;b528   ; un bit de la letra a A
	rl (hl)		;b529   ; el bit a A
	rl a		;b52b
	inc c			;b52d
	ex af,af'			;b52e
	ld a,c			;b52f   ; 5 bits por letra
	cp 005h		;b530
	jr nz,L_B53D		;b532
	ld c,000h		;b534   ; la letra siguiente, con sus 5 bits arriba
	inc hl			;b536
	rlc (hl)		;b537   ; la letra siguiente: sus 5 bits arriba (<< 3)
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
tecla:		; (funcion 0x0A) A = la tecla pulsada del teclado (tabla b1:B581, filas 0-8); acarreo si ninguna o la misma de antes (0xE0A9)
	ld b,009h		;b549
L_B54B:
	ld a,009h		;b54b   ; las filas 0-8
	sub b			;b54d
	call 00141h		;b54e   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	push bc			;b551
	ld b,008h		;b552
L_B554:
	rrca			;b554   ; el bit a 0: pulsada
	jr nc,L_B563		;b555
	djnz L_B554		;b557
	pop bc			;b559
	djnz L_B54B		;b55a
L_B55C:
	ld hl,0e0a9h		;b55c   ; ninguna: 0xE0A9 = 0, acarreo
	ld (hl),000h		;b55f
L_B561:
	scf			;b561   ; acarreo: si
	ret			;b562
L_B563:
	dec b			;b563   ; la posicion: fila * 8 + bit
	ld d,b			;b564   ; D = el bit
	pop bc			;b565
	ld a,b			;b566   ; la fila (B - 1) * 8 + bit
	dec a			;b567   ; la fila - 1...
	add a,a			;b568   ; * 4
	add a,a			;b569   ; ...* 8 + bit
	add a,a			;b56a
	add a,d			;b56b
	ld e,a			;b56c   ; DE = A
	ld d,000h		;b56d
	ld hl,0b581h		;b56f   ; la letra de la tabla
	add hl,de			;b572
	ld a,(hl)			;b573   ; la tecla
	cp 020h		;b574   ; 0x20: no vale
	jr z,L_B55C		;b576
	ld hl,0e0a9h		;b578   ; la misma que antes: acarreo (hay que soltarla)
	cp (hl)			;b57b
	jr z,L_B561		;b57c
	ld (hl),a			;b57e   ; la de ahora
	or a			;b57f
	ret			;b580

; ----------------------------------------------------------------------
; DATOS teclado: las teclas de las filas 0-8 del teclado (8 por fila, al
;   reves): ',' '-' '.', A-Z, 0-9
;   0xb581..0xb5c9  (72 bytes)
DATA_teclado:
	defb 020h,020h,020h,020h,02ch,02dh,020h,020h	; b581      ,-
	defb 02eh,020h,02ch,020h,020h,020h,020h,020h	; b589  . ,
	defb 020h,020h,020h,020h,020h,020h,020h,020h	; b591
	defb 05ah,059h,058h,057h,056h,055h,054h,053h	; b599  ZYXWVUTS
	defb 052h,051h,050h,04fh,04eh,04dh,04ch,04bh	; b5a1  RQPONMLK
	defb 04ah,049h,048h,047h,046h,045h,044h,043h	; b5a9  JIHGFEDC
	defb 042h,041h,020h,020h,020h,020h,020h,020h	; b5b1  BA
	defb 020h,020h,020h,020h,020h,020h,039h,038h	; b5b9        98
	defb 037h,036h,035h,034h,033h,032h,031h,030h	; b5c1  76543210

; ----------------------------------------------------------------------
; DATOS relleno: 0xFF hasta el final del banco (2615 bytes)
;   0xb5c9..0xc000  (2615 bytes)
DATA_relleno:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5c9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5d9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5e9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5f9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b609  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b619  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b629  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b639  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b649  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b659  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b669  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b679  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b689  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b699  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6a9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6b9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6c9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6d9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6e9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6f9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b709  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b719  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b729  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b739  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b749  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b759  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b769  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b779  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b789  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b799  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7a9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7b9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7c9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7d9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7e9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7f9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b809  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b819  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b829  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b839  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b849  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b859  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b869  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b879  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b889  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b899  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8a9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8b9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8c9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8d9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8e9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8f9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b909  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b919  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b929  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b939  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b949  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b959  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b969  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b979  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b989  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b999  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9a9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9b9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9c9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9d9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9e9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9f9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba09  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba19  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba29  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba39  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba49  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba59  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba69  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bac9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bad9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bae9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baf9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb09  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb19  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb29  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb39  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb49  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb59  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb69  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bba9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbc9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbd9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc09  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc19  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc29  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc39  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc49  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc59  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc69  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bca9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcb9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcc9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcd9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bce9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcf9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd09  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd19  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd29  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd39  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd49  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd59  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd69  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bda9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdc9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdd9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bde9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdf9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be09  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be19  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be29  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be39  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be49  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be59  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be69  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beb9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bec9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bed9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bee9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bef9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf09  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf19  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf29  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf39  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf49  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf59  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf69  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff9
