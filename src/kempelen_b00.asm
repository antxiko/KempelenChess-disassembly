; ==========================================================================
; Kempelen Chess - Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 16 KB) - banco 0
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: Cartucho: "AB" e INIT en 0x4010; lo demas, a cero
;   0x4000..0x4010  (16 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0: siempre en 0x4000 durante la partida. Arranque, pantalla, menu, reglas del ajedrez, los tres tableros y los efectos =====
; ----------------------------------------------------------------------
DATA_cabecera:
	defb 041h,042h	; 4000
	defw 04010h,00000h,00000h,00000h,00000h,00000h,00000h	; 4002

; ======================================================================
; CODIGO 0x4010..0x444d  (1085 bytes)
; ======================================================================


init:		; Lo primero que corre: limpia la RAM, busca sus ranuras y prepara la pantalla
	di			;4010   ; sin interrupciones
	ld a,0c9h		;4011   ; 0C9h es `ret`...
	ld (0fd9fh),a		;4013   ; ...en H.TIMI: nadie colgado del reloj todavia
	ld sp,0f37fh		;4016   ; pila bajo las variables de la BIOS
	ld hl,0c000h		;4019   ; todas las variables: C000-F37F
	ld bc,03380h		;401c   ; 13.184 bytes
init_limpia:		; Pone la RAM a cero
	ld (hl),000h		;401f   ; byte a cero
	inc hl			;4021
	dec bc			;4022   ; uno menos
	ld a,b			;4023   ; BC es cero?
	or c			;4024   ; BC es cero?
	jr nz,init_limpia		;4025   ; Pone la RAM a cero
	ld a,r		;4027   ; el registro R del Z80: distinto en cada encendido
	ld (0c004h),a		;4029   ; la semilla del azar
	ld b,a			;402c   ; y ademas ese numero de vueltas
init_azar:		; Avanza el azar para no arrancar siempre igual
	call azar		;402d   ; un numero mas
	djnz init_azar		;4030
	call busca_ranuras		;4032   ; ranuras y banco 1
	jp sigue_init		;4035   ; sigue con pantalla y sonido
busca_ranuras:		; Averigua en que ranura estan el cartucho y la RAM, y pone el cartucho en 0x8000
	call ranura_rom		;4038   ; la ranura de la pagina 1, la del cartucho
	ld (0c000h),a		;403b   ; se guarda
	ld h,080h		;403e   ; en 0x8000
	call 00024h		;4040   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: tambien ahi el cartucho
	ld a,001h		;4043   ; banco 1, el de la maquina de pensar
	ld (07000h),a		;4045   ; registro del mapper para 0x8000
	call ranura_ram		;4048   ; la ranura de la pagina 3, la RAM
	ld (0c001h),a		;404b   ; se guarda: 0x8000 tambien se usa como RAM
	ld hl,pon_banco_rom		;404e   ; la rutina que cambia de banco...
	ld de,0f080h		;4051   ; ...va a F080
	ld bc,00006h		;4054   ; son 6 bytes
	ldir		;4057   ; copiada
	ret			;4059
ranura_rom:		; A = ranura de la pagina 1, lista para ENASLT
	call 00138h		;405a   ; BIOS RSLREG - Reads the primary slot register | registro de ranuras primarias
	rrca			;405d   ; la pagina 1 son los bits 2 y 3
	rrca			;405e
	and 003h		;405f   ; solo dos bits
	ld c,a			;4061
	ld hl,0fcc1h		;4062   ; EXPTBL: que ranuras son expandidas
	add a,l			;4065   ; la que toca
	ld l,a			;4066
	jr nc,ranura_rom_exp		;4067   ; acarreo
	inc h			;4069   ; con el
ranura_rom_exp:		; Junta la marca de ranura expandida
	ld a,c			;406a
	or (hl)			;406b   ; junta el bit 7
	ret p			;406c   ; no expandida: basta la primaria
	ld c,a			;406d
	inc hl			;406e
	inc hl			;406f
	inc hl			;4070
	inc hl			;4071
	ld a,(hl)			;4072   ; SLTTBL: cuatro bytes mas alla, las secundarias
	and 00ch		;4073   ; la secundaria de la pagina 1
	or c			;4075   ; junta las dos
	ret			;4076
ranura_ram:		; A = ranura de la pagina 3, la de la RAM
	call 00138h		;4077   ; BIOS RSLREG - Reads the primary slot register | RSLREG
	rlca			;407a   ; la pagina 3 son los bits 6 y 7
	rlca			;407b
	and 003h		;407c   ; solo dos bits
	ld c,a			;407e
	ld hl,0fcc1h		;407f   ; EXPTBL
	add a,l			;4082   ; suma A a HL
	ld l,a			;4083
	jr nc,ranura_ram_exp		;4084   ; Junta la marca de ranura expandida
	inc h			;4086   ; con el
ranura_ram_exp:		; Junta la marca de ranura expandida
	ld a,c			;4087
	or (hl)			;4088
	ret p			;4089   ; no expandida
	ld c,a			;408a
	inc hl			;408b
	inc hl			;408c
	inc hl			;408d
	inc hl			;408e
	ld a,(hl)			;408f   ; SLTTBL
	rlca			;4090   ; cuatro giros: bits 6 y 7 a los bits 2 y 3
	rlca			;4091
	rlca			;4092
	rlca			;4093   ; al nibble alto
	and 00ch		;4094   ; la secundaria de la pagina 3
	or c			;4096   ; junta las dos
	ret			;4097
pon_banco_rom:		; Original de la rutina que corre en F080: pone el banco A en 0x8000
	di			;4098
	ld (07000h),a		;4099   ; registro del mapper ASCII de 16 KB
	ei			;409c
	ret			;409d
sigue_init:		; Pantalla, sonido y a la presentacion
	call 0003bh		;409e   ; BIOS INITIO - Initialises the device | INITIO: el PSG, como recien encendido
	call prepara_vdp		;40a1   ; puertos y registros del VDP
	ld e,0bfh		;40a4   ; 0BFh: ningun canal suena
	ld a,007h		;40a6   ; registro 7, el mezclador
	call 00093h		;40a8   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	call borra_pantalla		;40ab   ; pantalla apagada y llena de fondo
	jp a_la_presentacion		;40ae   ; y al banco 7
apunta_rom:		; Direccion de 18 bits A:HL de la ROM: pone su banco y deja HL en 0x8000-0xBFFF
	rlc h		;40b1   ; los dos bits altos de H...
	rla			;40b3   ; ...pasan a A: el numero de banco
	rlc h		;40b4
	rla			;40b6
	rrc h		;40b7   ; H vuelve a su sitio
	rrc h		;40b9
	ld (0c003h),a		;40bb   ; el banco pedido
	push bc			;40be
	push de			;40bf
	push hl			;40c0
	call 0f080h		;40c1   ; pone el banco
	ld a,(0c000h)		;40c4   ; la ranura del cartucho
	ld h,080h		;40c7
	call 00024h		;40c9   ; BIOS ENASLT - Switches to specified slot and page definitively | el cartucho en 0x8000
	ei			;40cc
	pop hl			;40cd
	pop de			;40ce
	pop bc			;40cf
	ld a,h			;40d0   ; quita los dos bits altos...
	and 03fh		;40d1
	or 080h		;40d3   ; ...y los cambia por los de la ventana 0x8000
	ld h,a			;40d5
	ret			;40d6
vuelve_banco1:		; Deja el banco 1 (la maquina de pensar) en 0x8000
	ld a,(0c000h)		;40d7   ; la ranura del cartucho
	ld h,080h		;40da   ; en 0x8000
	call 00024h		;40dc   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	ld a,001h		;40df   ; banco 1
	ld (07000h),a		;40e1   ; el registro del mapper para 0x8000
	ei			;40e4
	ret			;40e5

; ----------------------------------------------------------------------
; Sin llamadas en este banco: el banco 7 tiene una igual (543E) que es la que se usa
; ----------------------------------------------------------------------
lee_seguido_b00:		; Lee un byte de la ROM y salta al banco siguiente al llegar a 0xC000
	ld a,(de)			;40e6   ; el byte
	inc de			;40e7
	inc e			;40e8
	dec e			;40e9
	ret nz			;40ea   ; no se ha cambiado de pagina
	ld e,a			;40eb
	ld a,d			;40ec
	cp 0c0h		;40ed   ; fin de la ventana?
	ld a,e			;40ef
	ld e,000h		;40f0
	ret nz			;40f2
	ld e,a			;40f3
	ld a,(0c003h)		;40f4   ; el banco siguiente
	inc a			;40f7
	ld (0c003h),a		;40f8   ; el banco puesto por la lectura de graficos
	call 0f080h		;40fb   ; pone el banco A en 0x8000
	ld a,e			;40fe
	ld de,08000h		;40ff   ; sigue al principio de la ventana
	ret			;4102
azar:		; A = numero al azar; semilla = semilla x 3D09h - 1
	push bc			;4103
	push de			;4104
	push hl			;4105
	ld hl,(0c004h)		;4106   ; la semilla del azar
	ld de,03d09h		;4109   ; 15.625
	call multiplica		;410c   ; HL x DE
	dec hl			;410f   ; menos uno
	ld (0c004h),hl		;4110   ; la semilla del azar
	ld a,l			;4113   ; el byte bajo es el resultado
	pop hl			;4114
	pop de			;4115
	pop bc			;4116
	ret			;4117
multiplica:		; HL = HL x DE, 16 bits
	ld b,h			;4118   ; el multiplicando en BC
	ld c,l			;4119
	ld hl,00000h		;411a   ; el total
	ld a,d			;411d   ; primero el byte alto del multiplicador
	or a			;411e   ; cero?
	call nz,multiplica_byte		;411f   ; si no es cero, sus ocho bits
	ld a,e			;4122   ; y luego el bajo
multiplica_byte:		; Ocho pasos iguales, desenrollados: dobla y suma si el bit esta a uno
	add hl,hl			;4123
	rla			;4124   ; bit alto fuera
	jr nc,L_4128		;4125
	add hl,bc			;4127   ; suma
L_4128:
	add hl,hl			;4128
	rla			;4129
	jr nc,L_412D		;412a
	add hl,bc			;412c
L_412D:
	add hl,hl			;412d
	rla			;412e
	jr nc,L_4132		;412f
	add hl,bc			;4131
L_4132:
	add hl,hl			;4132
	rla			;4133
	jr nc,L_4137		;4134
	add hl,bc			;4136
L_4137:
	add hl,hl			;4137
	rla			;4138
	jr nc,L_413C		;4139
	add hl,bc			;413b
L_413C:
	add hl,hl			;413c
	rla			;413d
	jr nc,L_4141		;413e
	add hl,bc			;4140
L_4141:
	add hl,hl			;4141
	rla			;4142
	jr nc,L_4146		;4143
	add hl,bc			;4145
L_4146:
	add hl,hl			;4146
	rla			;4147
	jr nc,L_414B		;4148
	add hl,bc			;414a
L_414B:
	ret			;414b
enciende_pantalla:		; Pantalla y sprites a la vista
	push af			;414c
	push bc			;414d
	ld a,(0f3e0h)		;414e   ; copia de R#1
	set 6,a		;4151   ; bit 6: imagen encendida
	ld c,001h		;4153   ; R#1
	ld b,a			;4155
	call 00047h		;4156   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,(0ffe7h)		;4159   ; copia de R#8
	res 1,a		;415c   ; bit 1 a cero: sprites encendidos
	ld c,008h		;415e   ; R#8
	ld b,a			;4160
	call 00047h		;4161   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop bc			;4164
	pop af			;4165
	ret			;4166
apaga_pantalla:		; Sprites y pantalla fuera
	push af			;4167
	push bc			;4168
	ld a,(0ffe7h)		;4169   ; copia de R#8
	set 1,a		;416c   ; bit 1: sin sprites
	ld c,008h		;416e   ; R#8
	ld b,a			;4170
	call 00047h		;4171   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,(0f3e0h)		;4174   ; copia de R#1
	res 6,a		;4177   ; bit 6 a cero: pantalla apagada
	ld c,001h		;4179   ; R#1
	ld b,a			;417b
	call 00047h		;417c   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop bc			;417f
	pop af			;4180
	ret			;4181
borra_pantalla:		; Llena la pantalla de color 0 y quita los sprites
	call apaga_pantalla		;4182   ; Sprites y pantalla fuera
	ld a,(0f3dfh)		;4185   ; copia de R#0
	bit 3,a		;4188   ; bit 3: SCREEN 8
	ld bc,06a00h		;418a   ; 212 lineas de 128 bytes
	jr z,borra_pantalla_ya		;418d   ; Llena BC bytes de VRAM desde 0
	ld bc,0d400h		;418f   ; en SCREEN 8, de 256 bytes
borra_pantalla_ya:		; Llena BC bytes de VRAM desde 0
	ld hl,00000h		;4192   ; desde la VRAM 0x0000
	xor a			;4195
	call 0016bh		;4196   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	jp quita_sprites		;4199   ; Aparta los 32 sprites y olvida sus colores
prepara_vdp:		; Fabrica en F090 las rutinas de E/S del VDP con los puertos que dice la BIOS y entra en SCREEN 5
	ld a,0c9h		;419c   ; `ret`, para rematar cada una
	ld de,(00006h)		;419e   ; E = puerto de lectura, D = puerto de escritura
	ld l,0d3h		;41a2   ; 0D3h: `out (n),a`
	ld h,d			;41a4
	ld (0f090h),hl		;41a5   ; F090: escribir en la VRAM
	ld (0f092h),a		;41a8   ; su `ret`
	inc d			;41ab   ; puerto siguiente
	ld h,d			;41ac
	ld (0f096h),hl		;41ad   ; F096: escribir en los registros
	ld (0f098h),a		;41b0   ; su `ret`
	inc d			;41b3
	ld h,d			;41b4
	ld (0f099h),hl		;41b5   ; F099: escribir en la paleta
	ld (0f09bh),a		;41b8   ; su `ret`
	ld l,0dbh		;41bb   ; 0DBh: `in a,(n)`
	ld h,e			;41bd
	ld (0f093h),hl		;41be   ; F093: leer de la VRAM
	ld (0f095h),a		;41c1   ; su `ret`
	inc e			;41c4
	ld h,e			;41c5
	ld (0f09ch),hl		;41c6   ; F09C: leer el estado
	ld (0f09eh),a		;41c9   ; su `ret`
	ld a,005h		;41cc   ; SCREEN 5
	call 0005fh		;41ce   ; BIOS CHGMOD - Switches to given screen mode | CHGMOD: SCREEN 5
	xor a			;41d1   ; pagina 0...
	ld (0faf5h),a		;41d2   ; se ve
	ld (0faf6h),a		;41d5   ; y se pinta
	ld ix,0013dh		;41d8   ; SETPAG de la SUB-ROM
	call 0015fh		;41dc   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	ld de,00000h		;41df   ; color 0...
	xor a			;41e2   ; ...negro
	ld ix,0014dh		;41e3   ; SETPLT
	call 0015fh		;41e7   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	ld c,007h		;41ea   ; borde de color 0
	ld b,000h		;41ec   ; valor 0x00
	call 00047h		;41ee   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,(0ffe7h)		;41f1   ; copia de R#8
	set 5,a		;41f4   ; bit 5: el color 0 tambien se pinta
	ld c,008h		;41f6   ; R#8
	ld b,a			;41f8
	call 00047h		;41f9   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	call apaga_pantalla		;41fc   ; Sprites y pantalla fuera
	ld a,(0ffe8h)		;41ff   ; copia de R#9
	set 7,a		;4202
	ld c,009h		;4204   ; bit 7: 212 lineas
	ld b,a			;4206
	call 00047h		;4207   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld c,012h		;420a   ; R#18: centra la imagen
	ld b,00dh		;420c   ; valor 0x0D
	call 00047h		;420e   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,(0f3e0h)		;4211   ; copia de R#1
	res 0,a		;4214   ; bit 0 a cero: sprites sin ampliar
	ld c,001h		;4216   ; R#1
	ld b,a			;4218
	call 00047h		;4219   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,(0f3e0h)		;421c   ; copia de R#1
	set 1,a		;421f   ; bit 1: sprites de 16x16
	ld c,001h		;4221   ; R#1
	ld b,a			;4223
	call 00047h		;4224   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld c,005h		;4227   ; los atributos de los sprites, en 7600
	ld b,0efh		;4229   ; valor 0xEF
	call 00047h		;422b   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld c,00bh		;422e   ; R#11
	ld b,000h		;4230   ; y sus colores, en 7400
	call 00047h		;4232   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld c,006h		;4235   ; R#6
	ld b,00fh		;4237   ; los dibujos de los sprites, en 7800
	call 00047h		;4239   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld bc,0ffffh		;423c   ; 0xFFFF bytes
	ld hl,00000h		;423f   ; borra los 64 KB de la pagina
	xor a			;4242
	call 0016bh		;4243   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	ld hl,escribe		;4246   ; no se usa: HL apuntaba a la rutina siguiente
	ld d,000h		;4249   ; desde el color 0
paleta_negra:		; Los 16 colores, a negro
	xor a			;424b
	ld e,000h		;424c   ; nada de verde
	ld ix,0014dh		;424e   ; SETPLT, elige el color 0...
	call 0015fh		;4252   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	inc d			;4255
paleta_negra_color:		; ...y los demas van seguidos por el puerto de la paleta
	xor a			;4256   ; rojo y azul
	call 0f099h		;4257   ; a la paleta
	xor a			;425a   ; verde
	call 0f099h		;425b   ; a la paleta
	inc d			;425e
	ld a,d			;425f
	cp 010h		;4260   ; quince colores
	jr nz,paleta_negra_color		;4262   ; ...y los demas van seguidos por el puerto de la paleta
	ret			;4264

; ----------------------------------------------------------------------
; Las letras: 8x8 puntos a un bit; en SCREEN 5 salen a mitad de ancho
; ----------------------------------------------------------------------
escribe:		; Escribe en la VRAM el texto HL: dos bytes de posicion y las letras hasta un cero
	ld e,(hl)			;4265   ; direccion de la VRAM
	inc hl			;4266
	ld d,(hl)			;4267
	inc hl			;4268
	ex de,hl			;4269
escribe_letra:		; Letra a letra
	ld a,(de)			;426a
	or a			;426b   ; el cero acaba
	ret z			;426c
	call letra		;426d   ; Pinta la letra A en la direccion HL de la VRAM y deja HL en la siguiente
	inc de			;4270
	jr escribe_letra		;4271
letra:		; Pinta la letra A en la direccion HL de la VRAM y deja HL en la siguiente
	push de			;4273
	or a			;4274   ; cero?
	jr z,letra_dibujo		;4275   ; Busca su dibujo, 8 bytes
	sub 020h		;4277   ; el primer dibujo es el del espacio
letra_dibujo:		; Busca su dibujo, 8 bytes
	ex de,hl			;4279
	ld l,a			;427a
	ld h,000h		;427b
	add hl,hl			;427d   ; por ocho
	add hl,hl			;427e
	add hl,hl			;427f   ; por 8
	ld bc,0444dh		;4280   ; los dibujos de las letras
	add hl,bc			;4283
	ex de,hl			;4284
	ld a,(0c006h)		;4285   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	and 00fh		;4288   ; el color
	ld b,a			;428a
	rlca			;428b   ; los dos puntos de cada byte, del mismo color
	rlca			;428c
	rlca			;428d
	rlca			;428e   ; al nibble alto
	or b			;428f
	ld (0c009h),a		;4290   ; el color, en los dos puntos del byte
	ld a,(0c006h)		;4293   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	and 080h		;4296   ; bit 7: letra en negativo
	jr z,letra_negativo		;4298   ; Apunta si va en negativo
	ld a,0ffh		;429a   ; 0FFh: ninguno
letra_negativo:		; Apunta si va en negativo
	ld (0c007h),a		;429c   ; letra en negativo
	ld a,(0c006h)		;429f   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	and 040h		;42a2   ; bit 6: letra de doble alto
	jr z,letra_doble		;42a4   ; Apunta si va a doble alto
	ld a,0ffh		;42a6   ; 0FFh: ninguno
letra_doble:		; Apunta si va a doble alto
	ld (0c008h),a		;42a8   ; letra de doble alto
	push hl			;42ab
	ld b,008h		;42ac   ; ocho filas
letra_fila:		; Una fila del dibujo
	call 00171h		;42ae   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ex de,hl			;42b1
	ld c,(hl)			;42b2   ; la fila del dibujo
	call punto_letra		;42b3   ; dos puntos
	call 0f090h		;42b6   ; a la VRAM
	call punto_letra		;42b9   ; dos mas
	call 0f090h		;42bc   ; a la VRAM
	call punto_letra		;42bf   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;42c2   ; a la VRAM
	call punto_letra		;42c5   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;42c8   ; a la VRAM
	ld a,(0f3dfh)		;42cb   ; en SCREEN 8 van ocho bytes por letra
	bit 3,a		;42ce
	jr z,letra_repite		;42d0   ; Con doble alto, la fila sale dos veces
	call punto_letra		;42d2   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;42d5   ; a la VRAM
	call punto_letra		;42d8   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;42db   ; a la VRAM
	call punto_letra		;42de   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;42e1   ; a la VRAM
	call punto_letra		;42e4   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;42e7   ; a la VRAM
letra_repite:		; Con doble alto, la fila sale dos veces
	ex de,hl			;42ea
	ld a,(0c008h)		;42eb   ; letra de doble alto
	or a			;42ee   ; cero?
	jr z,letra_baja		;42ef   ; Fila siguiente
	inc h			;42f1   ; en SCREEN 8 la linea de abajo esta a 256 bytes
	ld a,(0f3dfh)		;42f2   ; copia de R#0
	bit 3,a		;42f5
	jr nz,letra_repite_ya		;42f7   ; La misma fila otra vez
	dec h			;42f9   ; y en SCREEN 5, a 128
	ld a,080h		;42fa
	add a,l			;42fc   ; suma A a HL
	ld l,a			;42fd
	jr nc,letra_repite_ya		;42fe   ; La misma fila otra vez
	inc h			;4300   ; con el
letra_repite_ya:		; La misma fila otra vez
	call 00171h		;4301   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ex de,hl			;4304
	ld c,(hl)			;4305
	call punto_letra		;4306   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;4309   ; a la VRAM
	call punto_letra		;430c   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;430f   ; a la VRAM
	call punto_letra		;4312   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;4315   ; a la VRAM
	call punto_letra		;4318   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;431b   ; a la VRAM
	ld a,(0f3dfh)		;431e   ; copia de R#0
	bit 3,a		;4321
	jr z,L_433D		;4323
	call punto_letra		;4325   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;4328   ; a la VRAM
	call punto_letra		;432b   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;432e   ; a la VRAM
	call punto_letra		;4331   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;4334   ; a la VRAM
	call punto_letra		;4337   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;433a   ; a la VRAM
L_433D:
	ex de,hl			;433d
letra_baja:		; Fila siguiente
	inc de			;433e
	inc h			;433f
	ld a,(0f3dfh)		;4340   ; copia de R#0
	bit 3,a		;4343
	jr nz,letra_sigue		;4345   ; Ocho filas y a la letra de al lado
	dec h			;4347
	ld a,080h		;4348
	add a,l			;434a   ; suma A a HL
	ld l,a			;434b
	jr nc,letra_sigue		;434c   ; Ocho filas y a la letra de al lado
	inc h			;434e   ; con el
letra_sigue:		; Ocho filas y a la letra de al lado
	dec b			;434f
	jp nz,letra_fila		;4350   ; Una fila del dibujo
	pop hl			;4353
	ld a,(0f3dfh)		;4354   ; copia de R#0
	bit 3,a		;4357
	ld a,004h		;4359   ; cuatro bytes mas a la derecha en SCREEN 5
	jr z,L_435F		;435b
	ld a,008h		;435d   ; ocho en SCREEN 8
L_435F:
	add a,l			;435f   ; suma A a HL
	ld l,a			;4360
	jr nc,L_4364		;4361   ; sin acarreo
	inc h			;4363   ; con el
L_4364:
	pop de			;4364
	ret			;4365
punto_letra:		; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	ld a,(0c007h)		;4366   ; letra en negativo
	or a			;4369   ; cero?
	jr nz,punto_negativo		;436a   ; Lo mismo con tinta y fondo cambiados
	ld a,(0f3dfh)		;436c   ; copia de R#0
	bit 3,a		;436f
	jr nz,punto_sc8		;4371   ; En SCREEN 8 cada punto es un byte
	ld a,c			;4373   ; saca dos bits de C
	rrc c		;4374
	rrc c		;4376
	and 003h		;4378
	jr nz,punto_uno		;437a   ; ningun punto encendido
	xor a			;437c
	ret			;437d
punto_uno:		; Solo el de la derecha, o el de la izquierda
	dec a			;437e
	jr nz,punto_dos		;437f   ; Los dos encendidos, o solo el derecho
	ld a,(0c009h)		;4381   ; el color, en los dos puntos del byte
	and 0f0h		;4384   ; el punto izquierdo
	ret			;4386
punto_dos:		; Los dos encendidos, o solo el derecho
	dec a			;4387
	ld a,(0c009h)		;4388   ; el color, en los dos puntos del byte
	ret nz			;438b   ; los dos
	and 00fh		;438c   ; el punto derecho
	ret			;438e
punto_sc8:		; En SCREEN 8 cada punto es un byte
	rrc c		;438f   ; un bit
	ld a,000h		;4391   ; apagado
	ret nc			;4393
	dec a			;4394   ; 0FFh: blanco
	ret			;4395
punto_negativo:		; Lo mismo con tinta y fondo cambiados
	ld a,(0f3dfh)		;4396   ; copia de R#0
	bit 3,a		;4399
	jr nz,punto_neg_sc8		;439b   ; El negativo en SCREEN 8
	ld a,c			;439d
	rrc c		;439e
	rrc c		;43a0
	and 003h		;43a2
	jr nz,punto_neg_uno		;43a4   ; Tinta solo a la izquierda
	ld a,(0c009h)		;43a6   ; ninguno: todo tinta
	ret			;43a9
punto_neg_uno:		; Tinta solo a la izquierda
	dec a			;43aa
	jr nz,punto_neg_dos		;43ab   ; Tinta solo a la derecha
	ld a,(0c009h)		;43ad   ; el color, en los dos puntos del byte
	and 0f0h		;43b0   ; el nibble alto
	ret			;43b2
punto_neg_dos:		; Tinta solo a la derecha
	dec a			;43b3
	ld a,000h		;43b4
	ret nz			;43b6
	ld a,(0c009h)		;43b7   ; el color, en los dos puntos del byte
	and 00fh		;43ba   ; el nibble bajo
	ret			;43bc
punto_neg_sc8:		; El negativo en SCREEN 8
	rrc c		;43bd
	ld a,000h		;43bf
	ret c			;43c1
	dec a			;43c2
	ret			;43c3

; ----------------------------------------------------------------------
; Los mandos: espacio, disparos, palancas y cursores en un solo byte
; ----------------------------------------------------------------------
hay_boton:		; Z si se pulsa espacio o el disparo de cualquiera de los dos mandos
	ld a,(0c00ah)		;43c4   ; el mando 1
	bit 4,a		;43c7   ; bit 4: disparo
	ret z			;43c9
	ld a,(0c00bh)		;43ca   ; el mando 2
	bit 4,a		;43cd
	ret z			;43cf
	ld a,(0c038h)		;43d0   ; fila 8 del teclado
	bit 0,a		;43d3   ; bit 0 de la fila 8: espacio
	ret			;43d5
lee_mando:		; Deja en C00C el mando del jugador: bits 0-3 las direcciones, 4 elegir, 5 deshacer (a cero, pulsado)
	push af			;43d6   ; guarda los registros
	push bc			;43d7
	push de			;43d8
	ld a,(0c00ah)		;43d9   ; primero el mando 1
	call mando_movido		;43dc   ; Acarreo si el mando A tiene algo pulsado
	jr c,lee_mando_filtra		;43df   ; Con el tablero normal el mando se repite
	ld a,(0c00bh)		;43e1   ; luego el 2
	call mando_movido		;43e4   ; Acarreo si el mando A tiene algo pulsado
	jr c,lee_mando_filtra		;43e7   ; Con el tablero normal el mando se repite
	call lee_teclado		;43e9   ; y si ninguno se mueve, el teclado
lee_mando_filtra:		; Con el tablero normal el mando se repite; con los otros dos, un paso por pulsacion
	cpl			;43ec   ; a cero, pulsado
	and 03fh		;43ed
	ld c,a			;43ef
	ld a,(0c3ffh)		;43f0   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	or a			;43f3   ; tablero normal?
	jr nz,L_440E		;43f4
	ld a,(0c00dh)		;43f6   ; lo pulsado la vez anterior
	or c			;43f9   ; el de la vez anterior
	and 010h		;43fa
	jr nz,lee_mando_nuevo		;43fc   ; disparo recien apretado?
	ld a,c			;43fe
	set 4,a		;43ff
	jr lee_mando_fin		;4401   ; no: como si no lo estuviera
lee_mando_nuevo:		; Apunta la pulsacion
	ld a,c			;4403
	ld (0c00dh),a		;4404   ; lo pulsado la vez anterior
lee_mando_fin:		; Deja el resultado
	ld (0c00ch),a		;4407   ; lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado
	pop de			;440a   ; y los devuelve
	pop bc			;440b
	pop af			;440c
	ret			;440d
L_440E:
	ld a,(0c00dh)		;440e   ; lo pulsado la vez anterior
	cp c			;4411   ; igual que la vez anterior?
	jr nz,lee_mando_nuevo		;4412   ; es distinto: vale
	ld a,03fh		;4414   ; 3Fh: nada pulsado
	jr lee_mando_fin		;4416
lee_teclado:		; Los cursores, espacio y DEL, con el mismo reparto de bits que el mando
	ld a,(0c038h)		;4418   ; fila 8 del teclado
	ld b,000h		;441b
	bit 5,a		;441d   ; bit 5: arriba
	jr nz,teclado_abajo		;441f   ; Cursor abajo
	set 0,b		;4421   ; direccion 0
teclado_abajo:		; Cursor abajo
	bit 6,a		;4423   ; bit 6: abajo
	jr nz,teclado_izquierda		;4425   ; Cursor a la izquierda
	set 1,b		;4427
teclado_izquierda:		; Cursor a la izquierda
	bit 4,a		;4429   ; bit 4: izquierda
	jr nz,teclado_derecha		;442b   ; Cursor a la derecha
	set 2,b		;442d
teclado_derecha:		; Cursor a la derecha
	bit 7,a		;442f   ; bit 7: derecha
	jr nz,teclado_espacio		;4431   ; El espacio hace de disparo
	set 3,b		;4433
teclado_espacio:		; El espacio hace de disparo
	bit 0,a		;4435   ; bit 0: espacio
	jr nz,teclado_del		;4437   ; DEL hace de segundo disparo
	set 4,b		;4439
teclado_del:		; DEL hace de segundo disparo
	bit 3,a		;443b   ; bit 3: DEL
	jr nz,teclado_fin		;443d   ; Lo devuelve en A
	set 5,b		;443f   ; deshacer
teclado_fin:		; Lo devuelve en A
	ld a,b			;4441
	ret			;4442
mando_movido:		; Acarreo si el mando A tiene algo pulsado
	cpl			;4443   ; a uno, pulsado
	and 03fh		;4444   ; seis bits: cuatro direcciones y dos disparos
	ld b,a			;4446
	ld a,000h		;4447
	ret z			;4449
	ld a,b			;444a
	scf			;444b
	ret			;444c

; ----------------------------------------------------------------------
; DATOS letras_b00: Los dibujos de las letras, del espacio en adelante: 96 de
;   8 bytes a un bit por punto
;   0x444d..0x474d  (768 bytes)
DATA_letras_b00:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 444d  ........
	defb 00ch,00ch,00ch,00ch,000h,00ch,00ch,000h	; 4455  ........
	defb 036h,024h,012h,000h,000h,000h,000h,000h	; 445d  6$......
	defb 016h,03fh,03fh,016h,016h,03fh,016h,000h	; 4465  .??..?..
	defb 008h,03ch,00ah,01ch,028h,01eh,008h,000h	; 446d  .<..(...
	defb 000h,023h,013h,008h,004h,032h,031h,000h	; 4475  .#...21.
	defb 01eh,027h,00eh,007h,037h,027h,01eh,000h	; 447d  .'..7'..
	defb 00ch,008h,004h,000h,000h,000h,000h,000h	; 4485  ........
	defb 018h,01ch,00eh,006h,00eh,01ch,018h,000h	; 448d  ........
	defb 006h,00eh,01ch,018h,01ch,00eh,006h,000h	; 4495  ........
	defb 00ch,02dh,01eh,03fh,01eh,02dh,00ch,000h	; 449d  .-.?.-..
	defb 000h,000h,00ch,01eh,01eh,00ch,000h,000h	; 44a5  ........
	defb 000h,000h,000h,000h,000h,00ch,008h,004h	; 44ad  ........
	defb 000h,000h,000h,03eh,03eh,000h,000h,000h	; 44b5  ...>>...
	defb 000h,000h,000h,000h,000h,006h,006h,000h	; 44bd  ........
	defb 040h,020h,010h,008h,004h,002h,001h,000h	; 44c5  @ ......
	defb 01ch,026h,063h,063h,063h,032h,01ch,000h	; 44cd  .&ccc2..
	defb 018h,01ch,018h,018h,018h,018h,07eh,000h	; 44d5  ......~.
	defb 03eh,063h,070h,038h,01eh,007h,07fh,000h	; 44dd  >cp8....
	defb 07eh,030h,018h,03ch,060h,063h,03eh,000h	; 44e5  ~0.<`c>.
	defb 038h,03ch,036h,033h,07fh,030h,030h,000h	; 44ed  8<63.00.
	defb 03eh,002h,03eh,060h,060h,063h,03eh,000h	; 44f5  >.>``c>.
	defb 03ch,006h,003h,03fh,063h,063h,03eh,000h	; 44fd  <..?cc>.
	defb 07fh,063h,030h,018h,00ch,00ch,00ch,000h	; 4505  .c0.....
	defb 01eh,023h,027h,01eh,079h,061h,03eh,000h	; 450d  .#'.ya>.
	defb 03eh,063h,063h,07eh,060h,030h,01eh,000h	; 4515  >cc~`0..
	defb 000h,006h,006h,000h,006h,006h,000h,000h	; 451d  ........
	defb 000h,006h,006h,000h,006h,004h,002h,000h	; 4525  ........
	defb 030h,038h,01ch,00eh,01ch,038h,030h,000h	; 452d  08...80.
	defb 000h,000h,03eh,03eh,000h,03eh,03eh,000h	; 4535  ..>>.>>.
	defb 007h,00eh,01ch,00ch,00eh,007h,003h,000h	; 453d  ........
	defb 01eh,039h,038h,038h,01ch,000h,01ch,000h	; 4545  .988....
	defb 03eh,042h,0d9h,085h,085h,0d9h,042h,03eh	; 454d  >B....B>
	defb 01eh,03fh,039h,039h,03fh,039h,039h,000h	; 4555  .?99?99.
	defb 01fh,027h,027h,01fh,027h,027h,01fh,000h	; 455d  .''.''..
	defb 01eh,027h,007h,007h,007h,027h,01eh,000h	; 4565  .'...'..
	defb 01fh,027h,027h,027h,027h,027h,01fh,000h	; 456d  .'''''..
	defb 03eh,007h,007h,01fh,007h,007h,03eh,000h	; 4575  >.....>.
	defb 03eh,007h,007h,01fh,007h,007h,007h,000h	; 457d  >.......
	defb 01eh,027h,007h,007h,037h,027h,01eh,000h	; 4585  .'..7'..
	defb 027h,027h,027h,03fh,027h,027h,027h,000h	; 458d  '''?'''.
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,000h	; 4595  ........
	defb 038h,038h,038h,038h,038h,03ah,01ch,000h	; 459d  88888:..
	defb 027h,027h,017h,00fh,017h,027h,027h,000h	; 45a5  ''...''.
	defb 007h,007h,007h,007h,007h,007h,03fh,000h	; 45ad  ......?.
	defb 016h,03fh,02bh,02bh,02bh,02bh,02bh,000h	; 45b5  .?+++++.
	defb 01eh,027h,027h,027h,027h,027h,027h,000h	; 45bd  .''''''.
	defb 01eh,027h,027h,027h,027h,027h,01eh,000h	; 45c5  .'''''..
	defb 01fh,027h,027h,01fh,007h,007h,007h,000h	; 45cd  .''.....
	defb 01eh,027h,027h,027h,027h,027h,01eh,020h	; 45d5  .'''''.
	defb 01fh,027h,027h,01fh,027h,027h,027h,000h	; 45dd  .''.'''.
	defb 01eh,023h,00fh,01eh,03ch,031h,01eh,000h	; 45e5  .#..<1..
	defb 03eh,01ch,01ch,01ch,01ch,01ch,01ch,000h	; 45ed  >.......
	defb 027h,027h,027h,027h,027h,027h,01eh,000h	; 45f5  ''''''..
	defb 027h,027h,027h,01eh,01eh,01eh,00ch,000h	; 45fd  '''.....
	defb 035h,035h,035h,035h,035h,03fh,01ah,000h	; 4605  55555?..
	defb 027h,027h,027h,01eh,027h,027h,027h,000h	; 460d  '''.'''.
	defb 027h,027h,027h,03eh,01ch,01ch,01ch,000h	; 4615  '''>....
	defb 03fh,038h,018h,00ch,006h,007h,03fh,000h	; 461d  ?8....?.
	defb 03ch,00eh,00eh,00eh,00eh,00eh,00eh,03ch	; 4625  <......<
	defb 001h,002h,004h,008h,010h,020h,040h,000h	; 462d  ..... @.
	defb 01eh,038h,038h,038h,038h,038h,035h,01eh	; 4635  .888885.
	defb 000h,000h,004h,00eh,013h,000h,000h,000h	; 463d  ........
	defb 000h,000h,000h,000h,000h,000h,07fh,000h	; 4645  ........
	defb 00ch,00ch,004h,008h,000h,000h,000h,000h	; 464d  ........
	defb 000h,000h,01eh,039h,039h,039h,036h,000h	; 4655  ...9996.
	defb 007h,007h,01fh,027h,027h,027h,01eh,000h	; 465d  ...'''..
	defb 000h,000h,01eh,027h,007h,027h,01eh,000h	; 4665  ...'.'..
	defb 038h,038h,03eh,039h,039h,039h,01eh,000h	; 466d  88>999..
	defb 000h,000h,01eh,027h,01fh,007h,03eh,000h	; 4675  ...'..>.
	defb 01ch,02eh,00eh,03eh,00eh,00eh,00eh,000h	; 467d  ...>....
	defb 000h,000h,01eh,039h,039h,03eh,038h,01fh	; 4685  ...99>8.
	defb 007h,007h,007h,01fh,027h,027h,027h,000h	; 468d  ....'''.
	defb 01ch,000h,01ch,01ch,01ch,01ch,01ch,000h	; 4695  ........
	defb 038h,000h,038h,038h,038h,038h,03ah,01ch	; 469d  8.8888:.
	defb 007h,027h,027h,01fh,027h,027h,027h,000h	; 46a5  .''.'''.
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,000h	; 46ad  ........
	defb 000h,000h,016h,03fh,02bh,02bh,02bh,000h	; 46b5  ...?+++.
	defb 000h,000h,01eh,027h,027h,027h,027h,000h	; 46bd  ...''''.
	defb 000h,000h,01eh,027h,027h,027h,01eh,000h	; 46c5  ...'''..
	defb 000h,000h,01fh,027h,027h,027h,01fh,007h	; 46cd  ...'''..
	defb 000h,000h,03eh,039h,039h,039h,03eh,038h	; 46d5  ..>999>8
	defb 000h,000h,01ch,02eh,00eh,00eh,00eh,000h	; 46dd  ........
	defb 000h,000h,01eh,023h,00ch,031h,01eh,000h	; 46e5  ...#.1..
	defb 00eh,00eh,03eh,00eh,00eh,02eh,01ch,000h	; 46ed  ..>.....
	defb 000h,000h,027h,027h,027h,027h,01eh,000h	; 46f5  ..''''..
	defb 000h,000h,027h,027h,016h,016h,00ch,000h	; 46fd  ..''....
	defb 000h,000h,035h,035h,035h,03fh,01ah,000h	; 4705  ..555?..
	defb 000h,000h,027h,027h,01eh,027h,027h,000h	; 470d  ..''.''.
	defb 000h,000h,039h,039h,039h,03eh,038h,01fh	; 4715  ..999>8.
	defb 018h,018h,07eh,018h,018h,018h,018h,000h	; 471d  ..~.....
	defb 038h,03ch,00ch,00eh,00ch,00ch,03ch,038h	; 4725  8<....<8
	defb 008h,008h,008h,008h,008h,008h,008h,008h	; 472d  ........
	defb 00eh,01eh,018h,038h,018h,018h,01eh,00eh	; 4735  ...8....
	defb 000h,000h,000h,026h,019h,000h,000h,000h	; 473d  ...&....
	defb 018h,00ch,006h,03fh,006h,00ch,018h,000h	; 4745  ...?....

; ======================================================================
; CODIGO 0x474d..0x4a0d  (704 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Sin llamadas: una biblioteca de ordenes del VDP (rellenar, copiar) y otra manera de poner sprites
; ----------------------------------------------------------------------
sin_uso_rellena:		; Orden 0C0h (HMMV): rellena un rectangulo. Nadie la llama
	di			;474d
	push bc			;474e
	ld c,011h		;474f   ; R#17...
	ld b,024h		;4751   ; ...apunta a R#36, el destino
	call escribe_registro		;4753   ; R#C = B, y la copia en RAM que lleva la BIOS
	pop bc			;4756
	ld a,(00007h)		;4757   ; el puerto de escritura
	add a,003h		;475a   ; mas tres: el de registros indirectos
	ld c,a			;475c
	xor a			;475d
	out (c),h		;475e   ; X
	out (c),a		;4760
	out (c),l		;4762   ; Y
	out (c),a		;4764
	ld a,h			;4766
	sub d			;4767   ; ancho
	ld d,004h		;4768   ; hacia la derecha
	jp nc,L_4771		;476a
	ld d,000h		;476d
	neg		;476f   ; hacia la izquierda
L_4771:
	ld h,a			;4771
	ld a,l			;4772
	sub e			;4773   ; alto
	ld e,008h		;4774
	jp nc,L_477D		;4776
	ld e,000h		;4779
	neg		;477b   ; cambia el signo
L_477D:
	out (c),h		;477d
	ld h,a			;477f
	xor a			;4780
	out (c),a		;4781
	out (c),h		;4783
	out (c),a		;4785
	out (c),b		;4787   ; el color
	or d			;4789
	or e			;478a
	out (c),a		;478b   ; el sentido
	ld a,0c0h		;478d   ; 0C0h: HMMV
	out (c),a		;478f
	jp vdp_espera		;4791   ; Espera a que el VDP acabe la orden
sin_uso_copia_y:		; Orden 0E0h (YMMV): mueve filas. Nadie la llama
	di			;4794
	push bc			;4795
	ld c,011h		;4796
	ld b,022h		;4798   ; desde R#34
	call escribe_registro		;479a   ; R#C = B, y la copia en RAM que lleva la BIOS
	ld a,(00007h)		;479d   ; el puerto de escritura del VDP
	add a,003h		;47a0
	ld c,a			;47a2
	xor a			;47a3
	out (c),l		;47a4
	out (c),a		;47a6
	ld a,l			;47a8
	sub e			;47a9
	ld e,008h		;47aa
	jp nc,L_47B3		;47ac
	ld e,000h		;47af
	neg		;47b1   ; cambia el signo
L_47B3:
	ld l,a			;47b3
	ld a,d			;47b4
	or e			;47b5
	pop de			;47b6
	push af			;47b7
	xor a			;47b8
	out (c),d		;47b9
	out (c),a		;47bb
	out (c),e		;47bd
	out (c),a		;47bf
	out (c),a		;47c1
	out (c),a		;47c3
	out (c),l		;47c5
	out (c),a		;47c7
	out (c),a		;47c9
	pop af			;47cb
	out (c),a		;47cc
	ld a,0e0h		;47ce
sin_uso_lanza:		; Manda la orden y espera
	out (c),a		;47d0   ; YMMV
	jr vdp_espera		;47d2
sin_uso_copia:		; Orden 0D0h (HMMM) con el origen en BC. Nadie la llama
	di			;47d4
	push bc			;47d5
	jr sin_uso_copia_ya		;47d6
sin_uso_copia_2:		; La misma, entrando por otro sitio
	di			;47d8
	push bc			;47d9
	ld l,c			;47da
sin_uso_copia_ya:		; Orden 0D0h: copia un rectangulo de VRAM a VRAM
	ld c,011h		;47db
	ld b,020h		;47dd   ; desde R#32: origen, destino y tamano
	call escribe_registro		;47df   ; R#C = B, y la copia en RAM que lleva la BIOS
	ld a,(00007h)		;47e2   ; el puerto de escritura del VDP
	add a,003h		;47e5
	ld c,a			;47e7
	xor a			;47e8
	out (c),h		;47e9
	out (c),a		;47eb
	out (c),l		;47ed
	out (c),a		;47ef
	ld a,h			;47f1
	sub d			;47f2
	ld d,004h		;47f3
	jr nc,L_47FB		;47f5
	ld d,000h		;47f7
	neg		;47f9   ; cambia el signo
L_47FB:
	ld h,a			;47fb
	ld a,l			;47fc
	sub e			;47fd
	ld e,008h		;47fe
	jr nc,L_4806		;4800
	ld e,000h		;4802
	neg		;4804   ; cambia el signo
L_4806:
	ld l,a			;4806
	ld a,d			;4807
	or e			;4808
	pop de			;4809
	push af			;480a
	xor a			;480b
	out (c),d		;480c
	out (c),a		;480e
	out (c),e		;4810
	out (c),a		;4812
	out (c),h		;4814
	out (c),a		;4816
	out (c),l		;4818
	out (c),a		;481a
	out (c),a		;481c
	pop af			;481e
	out (c),a		;481f
	ld a,0d0h		;4821   ; HMMM
	out (c),a		;4823
vdp_espera:		; Espera a que el VDP acabe la orden
	push bc			;4825
vdp_espera_mas:		; Mira el bit CE del registro de estado 2
	ld c,00fh		;4826   ; R#15...
	ld b,002h		;4828   ; ...registro de estado 2
	call escribe_registro		;482a   ; R#C = B, y la copia en RAM que lleva la BIOS
	call 0f09ch		;482d   ; lee el estado
	and 001h		;4830   ; bit 0: orden en marcha
	jp nz,vdp_espera_mas		;4832   ; Mira el bit CE del registro de estado 2
	ld c,00fh		;4835
	ld b,000h		;4837   ; deja el registro de estado 0
	call escribe_registro		;4839   ; R#C = B, y la copia en RAM que lleva la BIOS
	call 0f09ch		;483c   ; lee el estado
	pop bc			;483f
	ei			;4840
	ret			;4841
escribe_registro:		; R#C = B, y la copia en RAM que lleva la BIOS
	ld a,b			;4842   ; el valor
	call 0f096h		;4843   ; al VDP
	ld a,c			;4846   ; el numero, con el bit 7
	or 080h		;4847
	call 0f096h		;4849   ; al VDP
	push hl			;484c
	ld hl,0f3dfh		;484d   ; copia de R#0
	ld a,c			;4850
	cp 008h		;4851
	jr c,L_4858		;4853   ; del 8 en adelante, en FFE7
	ld hl,0ffe7h		;4855   ; copia de R#8
L_4858:
	add a,l			;4858   ; suma A a HL
	ld l,a			;4859
	jr nc,L_485D		;485a   ; sin acarreo
	inc h			;485c   ; con el
L_485D:
	ld (hl),b			;485d
	pop hl			;485e
	ret			;485f

; ----------------------------------------------------------------------
; Sprites: cada uno, 4 bytes en 7600 y 16 de color en 7400
; ----------------------------------------------------------------------
pon_sprite:		; Sprite A en Y = D, X = E, con el dibujo B y el color C
	push bc			;4860
	push de			;4861
	and 01fh		;4862   ; 32 sprites
	push af			;4864
	add a,a			;4865   ; cuatro bytes cada uno
	add a,a			;4866   ; por 4
	ld hl,07600h		;4867   ; la tabla de atributos
	add a,l			;486a   ; suma A a HL
	ld l,a			;486b
	jr nc,pon_sprite_ya		;486c   ; Escribe Y, X y dibujo
	inc h			;486e   ; con el
pon_sprite_ya:		; Escribe Y, X y dibujo; el color, solo si ha cambiado
	call 00171h		;486f   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,d			;4872   ; Y
	call 0f090h		;4873   ; a la VRAM
	ld a,e			;4876   ; X
	call 0f090h		;4877   ; a la VRAM
	ld a,b			;487a   ; dibujo
	call 0f090h		;487b   ; a la VRAM
	pop af			;487e
	push af			;487f
	ld hl,0c00eh		;4880   ; el color que ya tenia
	add a,l			;4883   ; suma A a HL
	ld l,a			;4884
	jr nc,L_4888		;4885   ; sin acarreo
	inc h			;4887   ; con el
L_4888:
	ld a,(hl)			;4888
	cp c			;4889   ; igual?
	jr z,pon_sprite_fin		;488a   ; no hace falta
	ld (hl),c			;488c
	pop af			;488d
	ld l,a			;488e
	ld h,000h		;488f
	add hl,hl			;4891
	add hl,hl			;4892
	add hl,hl			;4893
	add hl,hl			;4894   ; 16 bytes de color
	ld de,07400h		;4895   ; la tabla de colores
	add hl,de			;4898
	ld a,c			;4899
	ld bc,00010h		;489a   ; uno por linea
	call 0016bh		;489d   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	pop de			;48a0
	pop bc			;48a1
	ret			;48a2
pon_sprite_fin:		; Ya tenia ese color
	pop af			;48a3
	pop de			;48a4
	pop bc			;48a5
	ret			;48a6
sin_uso_sprite_colores:		; Como 4860, pero con los 16 colores leidos de HL. Nadie la llama
	push bc			;48a7
	push de			;48a8
	push hl			;48a9
	and 01fh		;48aa
	push af			;48ac
	add a,a			;48ad
	add a,a			;48ae   ; por 4
	ld hl,07600h		;48af   ; la VRAM 0x7600
	add a,l			;48b2   ; suma A a HL
	ld l,a			;48b3
	jr nc,L_48B7		;48b4   ; sin acarreo
	inc h			;48b6   ; con el
L_48B7:
	call 00171h		;48b7   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,d			;48ba
	call 0f090h		;48bb   ; a la VRAM
	ld a,e			;48be
	call 0f090h		;48bf   ; a la VRAM
	ld a,b			;48c2
	call 0f090h		;48c3   ; a la VRAM
	pop af			;48c6
	ld l,a			;48c7
	ld h,000h		;48c8
	add hl,hl			;48ca
	add hl,hl			;48cb
	add hl,hl			;48cc
	add hl,hl			;48cd   ; por 16
	ld de,07400h		;48ce
	add hl,de			;48d1
	call 00171h		;48d2   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld b,010h		;48d5
	pop hl			;48d7
sin_uso_sprite_linea:		; Color de cada linea, junto con C
	ld a,(hl)			;48d8
	inc hl			;48d9
	or c			;48da
	call 0f090h		;48db   ; a la VRAM
	djnz sin_uso_sprite_linea		;48de
	pop de			;48e0
	pop bc			;48e1
	ret			;48e2
quita_sprites:		; Aparta los 32 sprites y olvida sus colores
	ld hl,07600h		;48e3   ; la VRAM 0x7600
	call 00171h		;48e6   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld b,020h		;48e9
quita_sprites_uno:		; Y = 0D9h: fuera de las 212 lineas
	ld a,0d9h		;48eb   ; fuera de la pantalla
	call 0f090h		;48ed   ; a la VRAM
	xor a			;48f0
	call 0f090h		;48f1   ; X, dibujo y relleno
	call 0f090h		;48f4   ; a la VRAM
	call 0f090h		;48f7   ; a la VRAM
	djnz quita_sprites_uno		;48fa
	ld hl,0c00eh		;48fc   ; la lista de colores puestos
	ld a,0ffh		;48ff   ; 0FFh: ninguno
	ld b,020h		;4901
quita_sprites_color:		; Los 32 colores, olvidados
	ld (hl),a			;4903
	inc hl			;4904
	djnz quita_sprites_color		;4905
	ret			;4907

; ----------------------------------------------------------------------
; El reloj del juego: el gancho H.TIMI
; ----------------------------------------------------------------------
pon_gancho:		; Guarda el gancho de la BIOS y pone el del juego (494A)
	di			;4908
	ld hl,0fd9fh		;4909   ; el gancho H.TIMI
	ld de,0c02eh		;490c   ; la copia
	ld bc,00005h		;490f
	ldir		;4912   ; los copia
	ld a,0c3h		;4914   ; `jp`...
	ld hl,interrupcion		;4916   ; ...a 494A
	ld (0fd9fh),a		;4919   ; el gancho H.TIMI
	ld (0fda0h),hl		;491c   ; a donde salta H.TIMI
	ld a,0c9h		;491f   ; `ret`: de momento no hace nada mas
	ld (0c034h),a		;4921   ; la rutina de cada interrupcion: `ret` o `jp`
	ld a,0ffh		;4924   ; nada pulsado
	ld (0c037h),a		;4926   ; fila 7 del teclado
	ld (0c038h),a		;4929   ; fila 8 del teclado
	ei			;492c
	ret			;492d
quita_gancho:		; Devuelve el gancho de la BIOS
	di			;492e
	ld hl,0c02eh		;492f   ; el gancho H.TIMI de la BIOS, guardado
	ld de,0fd9fh		;4932   ; el gancho H.TIMI
	ld bc,00005h		;4935
	ldir		;4938   ; los copia
	ei			;493a
	ret			;493b
espera_cuadro:		; Espera a la interrupcion siguiente
	push bc			;493c
	ld a,(0c033h)		;493d   ; contador de cuadros
	inc a			;4940   ; el cuadro que viene
	ld c,a			;4941
espera_cuadro_mas:		; Hasta que el contador llegue
	ld a,(0c033h)		;4942   ; contador de cuadros
	cp c			;4945
	jr nz,espera_cuadro_mas		;4946   ; Hasta que el contador llegue
	pop bc			;4948
	ret			;4949
interrupcion:		; 60 veces por segundo (50 en un MSX europeo): lee los mandos y el teclado y corre lo que haya en C034
	push af			;494a
	ld a,002h		;494b   ; SCNCNT = 2: la BIOS no lee el teclado este cuadro
	ld (0f3f6h),a		;494d   ; SCNCNT
	ld hl,0c033h		;4950   ; un cuadro mas
	inc (hl)			;4953
	ld e,083h		;4954   ; el mando 1
	ld a,00fh		;4956   ; registro 15
	call 00093h		;4958   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,00eh		;495b   ; registro 14
	call 00096h		;495d   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	ld (0c00ah),a		;4960   ; el mando 1
	ld e,0cch		;4963   ; el mando 2
	ld a,00fh		;4965   ; registro 15
	call 00093h		;4967   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,00eh		;496a   ; registro 14
	call 00096h		;496c   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	ld (0c00bh),a		;496f   ; el mando 2
	ld a,007h		;4972   ; fila 7: RETURN, SELECT, STOP, ESC, F5...
	call 00141h		;4974   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	ld (0c037h),a		;4977   ; fila 7 del teclado
	ld a,008h		;497a   ; fila 8: cursores, DEL, HOME, espacio
	call 00141h		;497c   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	ld (0c038h),a		;497f   ; fila 8 del teclado
	call 0c034h		;4982   ; el reloj y los sonidos (4B86)
	pop af			;4985
	jp 0c02eh		;4986   ; y lo que tuviera la BIOS
a_la_presentacion:		; Al banco 7, a la presentacion
	call pon_gancho		;4989   ; Guarda el gancho de la BIOS y pone el del juego
	ld hl,05400h		;498c   ; 5400: el arranque del banco 7
	jp salta_al_banco7		;498f   ; Pone la RAM en 0x8000, copia alli la puerta y salta con el destino en HL

; ----------------------------------------------------------------------
; La partida: aqui vuelve el banco 7 con el nivel, el contrario y el tablero elegidos
; ----------------------------------------------------------------------
empieza_partida:		; Prepara la partida y la dibuja
	di			;4992
	ld sp,0f37fh		;4993
	call pon_gancho		;4996   ; Guarda el gancho de la BIOS y pone el del juego
	call paleta_negra		;4999   ; pantalla a negro
	call pon_variables		;499c   ; las variables del ajedrez
	call pon_nivel		;499f   ; los tiempos del nivel
	call borra_pantalla		;49a2   ; Llena la pantalla de color 0 y quita los sprites
	call carga_sprites		;49a5   ; los sprites
	call pinta_marco		;49a8   ; el marco del tablero
	call partida_nueva		;49ab   ; la posicion inicial
	call fx_calla		;49ae   ; sin efectos sonando
	di			;49b1
	call fx_calla		;49b2   ; Quita todos los efectos
	ld a,0c3h		;49b5   ; `jp`...
	ld (0c034h),a		;49b7   ; la rutina de cada interrupcion: `ret` o `jp`
	ld hl,04b86h		;49ba   ; ...al reloj del juego
	ld (0c035h),hl		;49bd   ; a donde salta
	ei			;49c0
	xor a			;49c1
	ld (0c083h),a		;49c2   ; 1 mientras se ensena la jugada pensada (nadie lo lee)
	ld b,007h		;49c5   ; tinta del tablero normal
	ld a,(0c3ffh)		;49c7   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	or a			;49ca   ; cero?
	jr z,pon_tinta		;49cb   ; Color de los letreros y del cursor
	ld b,00ch		;49cd   ; la del BATTLE
	dec a			;49cf
	jr z,pon_tinta		;49d0   ; Color de los letreros y del cursor
	ld b,004h		;49d2   ; y la del RPG
pon_tinta:		; Color de los letreros y del cursor
	ld a,b			;49d4
	ld (0c006h),a		;49d5   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	ld (0c03bh),a		;49d8   ; color de los letreros; en el banco 7, opcion o cuenta
	ld hl,04a0dh		;49db   ; DEMONSTRATION
	ld a,(0c3feh)		;49de   ; 1 juega una persona, 0 demostracion
	or a			;49e1   ; en la demostracion...
	call z,escribe		;49e2   ; ...sale su letrero
	ld a,(0c3ffh)		;49e5   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	ld hl,0a080h		;49e8   ; el cursor, abajo a la derecha del tablero normal
	or a			;49eb   ; cero?
	jr z,aparece_tablero		;49ec   ; Enciende la pantalla y sube la paleta poco a poco
	ld hl,03165h		;49ee   ; en los otros dos, en e1: columna y fila en ASCII
aparece_tablero:		; Enciende la pantalla y sube la paleta poco a poco
	ld (0c039h),hl		;49f1   ; donde se dejo el cursor; en el banco 7, lineas del dibujo
	call enciende_pantalla		;49f4   ; Pantalla y sprites a la vista
	ld a,(0c3ffh)		;49f7   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	add a,a			;49fa
	add a,a			;49fb
	add a,a			;49fc
	add a,a			;49fd
	add a,a			;49fe   ; por 32
	ld hl,0581ah		;49ff   ; la paleta de este tablero: 32 bytes
	add a,l			;4a02   ; suma A a HL
	ld l,a			;4a03
	jr nc,L_4A07		;4a04   ; sin acarreo
	inc h			;4a06   ; con el
L_4A07:
	call sube_paleta		;4a07   ; De negro a la paleta HL en siete pasos
	jp bucle		;4a0a   ; al bucle de la partida

; ----------------------------------------------------------------------
; DATOS texto_demo: «DEMONSTRATION»
;   0x4a0d..0x4a1d  (16 bytes)
DATA_texto_demo:
	defb 026h,064h,044h,045h,04dh,04fh,04eh,053h,054h,052h,041h,054h,049h,04fh,04eh,000h	; 4a0d  &dDEMONSTRATION.

; ======================================================================
; CODIGO 0x4a1d..0x4a58  (59 bytes)
; ======================================================================


demostracion:		; El ordenador juega contra si mismo un minuto y vuelve a la presentacion
	ld hl,00e10h		;4a1d   ; 3.600 cuadros: un minuto
	ld (0c03ch),hl		;4a20   ; cuadros que quedan de demostracion
demostracion_jugada:		; Una jugada de cada bando, hasta que acaba el tiempo o se pulsa algo
	ld a,(0dbe0h)		;4a23   ; 1: partida acabada
	or a			;4a26   ; ha acabado la partida?
	jp nz,se_acabo		;4a27   ; Partida acabada
	call juega_por_ti		;4a2a   ; juega un bando y luego el otro
	ld a,(0c03dh)		;4a2d   ; el byte alto de la cuenta
	or a			;4a30   ; negativo: se ha acabado el minuto
	ld hl,05400h		;4a31
	jp m,demostracion_fin		;4a34   ; Se va al banco 7
	call hay_boton		;4a37   ; un boton?
	jr nz,demostracion_jugada		;4a3a   ; no: otra jugada
	ld hl,05406h		;4a3c   ; 5406: directo al menu
demostracion_fin:		; Se va al banco 7
	jp salta_al_banco7		;4a3f   ; Pone la RAM en 0x8000, copia alli la puerta y salta con el destino en HL

; ----------------------------------------------------------------------
; Los niveles: cada uno es un reloj, no una profundidad
; ----------------------------------------------------------------------
pon_nivel:		; Carga los dos tiempos del nivel C3FD y su letrero
	ld a,032h		;4a42   ; 50 cuadros por unidad de tiempo
	ld (0c03fh),a		;4a44   ; cuadros por unidad de tiempo
	ld a,(0c3fdh)		;4a47   ; el nivel, de 0 a 9
	add a,a			;4a4a   ; una palabra por nivel
	ld hl,04a58h		;4a4b
	add a,l			;4a4e   ; suma A a HL
	ld l,a			;4a4f
	jr nc,pon_nivel_salta		;4a50   ; Salta a la rutina del nivel
	inc h			;4a52   ; con el
pon_nivel_salta:		; Salta a la rutina del nivel
	ld a,(hl)			;4a53   ; la direccion de la tabla
	inc hl			;4a54
	ld h,(hl)			;4a55
	ld l,a			;4a56
	jp (hl)			;4a57

; ----------------------------------------------------------------------
; DATOS tabla_niveles: Una rutina por nivel, de Level 1 a LEVEL MAXIMUM
;   0x4a58..0x4a6c  (20 bytes)
DATA_tabla_niveles:
	defw 04a6ch,04a7bh,04a85h,04a8fh,04a99h	; 4a58
	defw 04aa3h,04aadh,04ab7h,04ac1h,04acbh	; 4a62

; ======================================================================
; CODIGO 0x4a6c..0x4e89  (1053 bytes)
; ======================================================================


nivel_1:		; Level 1: no empieza otra pasada tras 1 unidad de 3 cuadros; corta a las 4
	ld a,003h		;4a6c
	ld (0c03fh),a		;4a6e   ; en el nivel 1 la unidad son 3 cuadros
	ld a,031h		;4a71   ; '1'
	ld hl,00001h		;4a73   ; tiempo para no empezar otra pasada
	ld de,00004h		;4a76   ; tiempo para cortar en seco
	jr pon_nivel_guarda		;4a79
nivel_2:		; Level 2: 16 y 22 unidades
	ld a,032h		;4a7b   ; '2'
	ld hl,00010h		;4a7d   ; 16
	ld de,00016h		;4a80   ; 22
	jr pon_nivel_guarda		;4a83
nivel_3:		; Level 3: 24 y 36
	ld a,033h		;4a85   ; '3'
	ld hl,00018h		;4a87   ; 24
	ld de,00024h		;4a8a   ; 36
	jr pon_nivel_guarda		;4a8d
nivel_4:		; Level 4: 52 y 74
	ld a,034h		;4a8f   ; '4'
	ld hl,00034h		;4a91   ; 52
	ld de,0004ah		;4a94   ; 74
	jr pon_nivel_guarda		;4a97
nivel_5:		; Level 5: 110 y 140
	ld a,035h		;4a99   ; '5'
	ld hl,0006eh		;4a9b   ; 110
	ld de,0008ch		;4a9e   ; 140
	jr pon_nivel_guarda		;4aa1
nivel_6:		; Level 6: 150 y 194
	ld a,036h		;4aa3   ; '6'
	ld hl,00096h		;4aa5   ; 150
	ld de,000c2h		;4aa8   ; 194
	jr pon_nivel_guarda		;4aab
nivel_7:		; Level 7: 800 y 1300
	ld a,037h		;4aad   ; '7'
	ld hl,00320h		;4aaf   ; 800
	ld de,00514h		;4ab2   ; 1300
	jr pon_nivel_guarda		;4ab5
nivel_8:		; Level 8: 2500 y 3700. El menu no deja llegar aqui
	ld a,038h		;4ab7   ; '8'
	ld hl,009c4h		;4ab9   ; 2500
	ld de,00e74h		;4abc   ; 3700
	jr pon_nivel_guarda		;4abf
nivel_9:		; Level 9: 6800 y 8600. El menu no deja llegar aqui
	ld a,039h		;4ac1   ; '9'
	ld hl,01a90h		;4ac3   ; 6800
	ld de,02198h		;4ac6   ; 8600
	jr pon_nivel_guarda		;4ac9
nivel_maximo:		; LEVEL MAXIMUM: 65500 y 65530. El menu no deja llegar aqui
	ld a,058h		;4acb   ; 'X'
	ld hl,0ffdch		;4acd   ; 65500
	ld de,0fffah		;4ad0   ; 65530
pon_nivel_guarda:		; Guarda los dos tiempos y la cifra del letrero
	ld (0dbd3h),hl		;4ad3   ; tiempo para no empezar otra pasada
	ld (0dbd5h),de		;4ad6   ; tiempo para cortar
	ld (0dbf2h),a		;4ada   ; la cifra del nivel
	ret			;4add
partida_nueva:		; Posicion inicial, relojes parados y jugada 1
	xor a			;4ade
	ld (0dbc7h),a		;4adf   ; relojes parados
	ld (0c5deh),a		;4ae2   ; el bando que mueve en la busqueda
	ld (0c5dch),a		;4ae5   ; mueven blancas
	ld (0dbc8h),a		;4ae8   ; blancas abajo
	ld (0dbdch),a		;4aeb   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	ld (0dbe0h),a		;4aee   ; 1: partida acabada
	ld (0dbe3h),a		;4af1   ; 0FFh: se ha deshecho alguna jugada
	call pon_inicial		;4af4   ; la posicion inicial
	call pinta_tablero		;4af7   ; Pinta las 64 casillas del tablero elegido
	call copia_tablero		;4afa   ; a la copia que se dibuja
	ld a,001h		;4afd
	ld (0c5e4h),a		;4aff   ; jugada 1
	ld a,080h		;4b02   ; el ordenador lleva negras
	ld (0c5ddh),a		;4b04   ; que bando lleva el ordenador
	ld hl,03030h		;4b07   ; "001" en el letrero
	ld (0dbf6h),hl		;4b0a   ; centenas y decenas de la jugada
	ld a,031h		;4b0d
	ld (0dbf8h),a		;4b0f   ; unidades de la jugada
	call numero_en_letrero		;4b12   ; A un `ret`
	ld hl,0dc6ah		;4b15   ; el registro, vacio
	ld (0dbcah),hl		;4b18   ; la ultima jugada del registro
	ld (0dbceh),hl		;4b1b   ; el final del registro
	ret			;4b1e
marca_casillas:		; Pone el bit 6 en las casillas de un color, como en un damero
	ld hl,0db87h		;4b1f   ; la copia del tablero que se dibuja
	ld d,040h		;4b22
	ld c,008h		;4b24   ; ocho filas
marca_fila:		; Ocho casillas
	ld b,008h		;4b26
marca_casilla:		; Una si y otra no
	ld a,(hl)			;4b28
	and 0bfh		;4b29
	or d			;4b2b
	ld (hl),a			;4b2c
	inc hl			;4b2d
	ld a,d			;4b2e
	xor 040h		;4b2f   ; cambia de color
	ld d,a			;4b31
	djnz marca_casilla		;4b32
	ld a,d			;4b34
	xor 040h		;4b35
	ld d,a			;4b37   ; y cada fila empieza al reves
	dec c			;4b38
	jr nz,marca_fila		;4b39   ; Ocho casillas
	ret			;4b3b
pon_inicial:		; La posicion inicial en el tablero de 10 x 12
	ld b,078h		;4b3c   ; 120 casillas
	ld hl,0c4b5h		;4b3e   ; el tablero de 10 x 12
pon_inicial_borde:		; Todo borde (0FFh)
	ld (hl),0ffh		;4b41
	inc hl			;4b43
	djnz pon_inicial_borde		;4b44
	ld b,008h		;4b46
	ld ix,0c4b5h		;4b48   ; ocho columnas
pon_inicial_columna:		; Piezas, peones y cuatro casillas vacias por columna
	ld a,(ix-008h)		;4b4c   ; la pieza de esa columna (C4AD: T C A D R A C T)
	ld (ix+015h),a		;4b4f   ; en la primera fila, blanca
	set 7,a		;4b52   ; con el bit 7, negra
	ld (ix+05bh),a		;4b54   ; en la octava
	ld (ix+01fh),001h		;4b57   ; peon blanco
	ld (ix+051h),081h		;4b5b   ; peon negro
	ld (ix+029h),000h		;4b5f   ; cuatro casillas vacias
	ld (ix+033h),000h		;4b63
	ld (ix+03dh),000h		;4b67
	ld (ix+047h),000h		;4b6b
	inc ix		;4b6f
	djnz pon_inicial_columna		;4b71
	ld ix,0c54fh		;4b73   ; la casilla del rey blanco
	ld (ix+000h),019h		;4b77   ; el rey blanco en e1 (25)
	ld (ix+001h),05fh		;4b7b   ; el negro en e8 (95)
	ld hl,00000h		;4b7f
	ld (0db85h),hl		;4b82   ; sin libro de aperturas
	ret			;4b85

; ----------------------------------------------------------------------
; Lo que corre en cada interrupcion durante la partida: relojes, tiempo de pensar y sonidos
; ----------------------------------------------------------------------
reloj:		; Descuenta los relojes, ensena la jugada que va mejor y toca los efectos
	ld a,(0dbc7h)		;4b86   ; 1: relojes en marcha
	or a			;4b89   ; cero?
	jp z,reloj_sonido		;4b8a   ; con los relojes parados, solo el sonido
	ld hl,0c03eh		;4b8d   ; cuadros que faltan para la siguiente unidad de tiempo
	dec (hl)			;4b90   ; la unidad de pensar
	call z,recarga_unidad		;4b91   ; Vuelve a contar 50 cuadros
	ld hl,0dbd0h		;4b94   ; cuadros que faltan para un segundo
	dec (hl)			;4b97   ; 60 cuadros: un segundo del reloj de la partida
	call z,suma_segundo		;4b98   ; Un segundo mas en el reloj de quien mueve
reloj_sonido:		; Efectos, y la cuenta atras de la demostracion
	call mira_tiempo		;4b9b   ; Mientras piensa el ordenador
	call fx_cuadro		;4b9e   ; los efectos
	ld a,(0c3feh)		;4ba1   ; 1 juega una persona, 0 demostracion
	or a			;4ba4   ; cero?
	ret nz			;4ba5
	ld hl,(0c03ch)		;4ba6   ; cuadros que quedan de demostracion
	dec hl			;4ba9   ; un cuadro menos de demostracion
	ld (0c03ch),hl		;4baa   ; cuadros que quedan de demostracion
	ret			;4bad
recarga_unidad:		; Vuelve a contar 50 cuadros (3 en el nivel 1)
	ld a,(0c03fh)		;4bae   ; cuadros por unidad de tiempo
	ld (0c03eh),a		;4bb1   ; cuadros que faltan para la siguiente unidad de tiempo
	ret			;4bb4
suma_segundo:		; Un segundo mas en el reloj de quien mueve
	ld a,03ch		;4bb5
	ld (0dbd0h),a		;4bb7   ; 60 cuadros
	ld a,(0dbe0h)		;4bba   ; 1: partida acabada
	or a			;4bbd   ; cero?
	ret nz			;4bbe   ; partida acabada
	ld de,05754h		;4bbf   ; los topes de cada cifra
	ld hl,0dc18h		;4bc2   ; las unidades del reloj blanco
	ld a,(0c5dch)		;4bc5   ; de quien es el turno: 0 blancas, 80h negras
	or a			;4bc8   ; mueven blancas
	jr z,L_4BCE		;4bc9
	ld hl,0dc2ah		;4bcb   ; el negro
L_4BCE:
	ex de,hl			;4bce
suma_cifra:		; Suma de derecha a izquierda, con acarreo
	ld a,(de)			;4bcf
	cp 02dh		;4bd0   ; '-': la salta
	jr z,L_4BE0		;4bd2
	cp 020h		;4bd4   ; ' ': se acabo
	jr z,no_hace_nada		;4bd6   ; Un `ret`
	inc a			;4bd8
	ld (de),a			;4bd9
	cp (hl)			;4bda   ; llega al tope?
	jr nz,no_hace_nada		;4bdb   ; Un `ret`
	ld a,030h		;4bdd   ; vuelve a '0' y sigue
	ld (de),a			;4bdf
L_4BE0:
	inc hl			;4be0
	dec de			;4be1
	jr suma_cifra		;4be2
no_hace_nada:		; Un `ret`: el final de suma_cifra, que 4DF4 usa para no hacer nada
	ret			;4be4
mira_tiempo:		; Mientras piensa el ordenador: ensena la jugada mejor y vigila el tiempo
	ld a,(0c5ddh)		;4be5   ; que bando lleva el ordenador
	ld hl,0c5dch		;4be8   ; de quien es el turno: 0 blancas, 80h negras
	xor (hl)			;4beb   ; mueve el ordenador?
	ret nz			;4bec
	ld a,(0c3fch)		;4bed   ; 0 contra el ordenador, 0FFh contra otro jugador
	or a			;4bf0   ; contra otro jugador no hay nada que vigilar
	ret nz			;4bf1
	ld hl,0dbd7h		;4bf2   ; la jugada escrita en el letrero
	ld a,(0c61eh)		;4bf5   ; la jugada elegida: origen
	or a			;4bf8   ; ha cambiado?
	jr z,mira_tiempo_cuenta		;4bf9   ; Cada unidad, un paso mas
	cp (hl)			;4bfb
	jr nz,mira_tiempo_nueva		;4bfc   ; Hay jugada nueva
	inc hl			;4bfe
	ld a,(0c61fh)		;4bff   ; la jugada elegida: destino
	cp (hl)			;4c02
	jr z,mira_tiempo_cuenta		;4c03   ; Cada unidad, un paso mas
mira_tiempo_nueva:		; Hay jugada nueva: al letrero
	ld a,(0dbc9h)		;4c05   ; 0FFh: se ve el registro
	or a			;4c08   ; cero?
	jr nz,mira_tiempo_cuenta		;4c09   ; Cada unidad, un paso mas
	call jugada_a_letras		;4c0b   ; la pasa a letras
	ld hl,(0c61eh)		;4c0e   ; la jugada elegida: origen
	ld (0dbd7h),hl		;4c11   ; la jugada escrita en el letrero
mira_tiempo_cuenta:		; Cada unidad, un paso mas
	ld a,(0c03eh)		;4c14   ; cuadros que faltan para la siguiente unidad de tiempo
	cp 001h		;4c17   ; ha pasado una unidad?
	ret nz			;4c19
	ld hl,(0dbd1h)		;4c1a   ; tiempo pensado
	inc hl			;4c1d   ; una mas
	ld (0dbd1h),hl		;4c1e   ; tiempo pensado
	ld bc,(0dbd3h)		;4c21   ; el primer tiempo
	or a			;4c25
	sbc hl,bc		;4c26
	jr nz,mira_tiempo_corte		;4c28   ; El segundo tiempo corta la busqueda
	ld a,001h		;4c2a   ; 1: no empieces otra pasada
	ld (0dbdbh),a		;4c2c   ; 1 no empezar otra pasada, 2 cortar
mira_tiempo_corte:		; El segundo tiempo corta la busqueda
	ld hl,(0dbd1h)		;4c2f   ; tiempo pensado
	ld bc,(0dbd5h)		;4c32   ; el segundo tiempo
	or a			;4c36
	sbc hl,bc		;4c37
	ret nz			;4c39
	ld a,(0dbf2h)		;4c3a   ; la cifra del nivel
	cp 030h		;4c3d   ; '0': sin limite; ningun nivel lo pone
	ret z			;4c3f
	ld a,002h		;4c40   ; 2: deja de pensar ya
	ld (0dbdbh),a		;4c42   ; 1 no empezar otra pasada, 2 cortar
	ret			;4c45

; ----------------------------------------------------------------------
; Las teclas de la partida: SELECT menu, HOME consejo, DEL deshacer, STOP a la presentacion
; ----------------------------------------------------------------------
teclas_partida:		; Mira las teclas de fuera del tablero
	ld a,(0c3feh)		;4c46   ; 1 juega una persona, 0 demostracion
	or a			;4c49   ; cero?
	ret z			;4c4a   ; en la demostracion, ninguna
	push ix		;4c4b
	push iy		;4c4d
	ld a,(0c037h)		;4c4f   ; fila 7 del teclado
	bit 6,a		;4c52   ; bit 6: SELECT
	jr nz,teclas_registro		;4c54   ; Con el registro de jugadas a la vista solo valen SELECT y F5
	call menu_partida		;4c56   ; el menu
	jr teclas_fin		;4c59
teclas_registro:		; Con el registro de jugadas a la vista solo valen SELECT y F5
	ld a,(0dbc9h)		;4c5b   ; 0FFh: se ve el registro
	or a			;4c5e   ; cero?
	jp nz,teclas_imprimir		;4c5f   ; F5 imprime el registro
	ld a,(0c038h)		;4c62   ; fila 8 del teclado
	bit 1,a		;4c65   ; bit 1: HOME
	jr nz,teclas_deshacer		;4c67   ; DEL o el segundo disparo
	call consejo		;4c69   ; el consejo
	jr teclas_fin		;4c6c
teclas_deshacer:		; DEL o el segundo disparo
	ld a,(0c00ch)		;4c6e   ; lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado
	bit 5,a		;4c71
	jr nz,teclas_stop		;4c73   ; STOP abandona la partida
	call deshacer		;4c75   ; deshace dos jugadas
	jr teclas_fin		;4c78
teclas_stop:		; STOP abandona la partida
	ld a,(0c037h)		;4c7a   ; fila 7 del teclado
	bit 4,a		;4c7d   ; bit 4: STOP
	jr nz,teclas_fin		;4c7f   ; Sin nada mas que mirar
	ld a,001h		;4c81
	ld (0dbe0h),a		;4c83   ; partida acabada
	ld hl,05400h		;4c86   ; la presentacion
	jp salta_al_banco7		;4c89   ; Pone la RAM en 0x8000, copia alli la puerta y salta con el destino en HL
teclas_fin:		; Sin nada mas que mirar
	pop iy		;4c8c
	pop ix		;4c8e
	ret			;4c90
teclas_imprimir:		; F5 imprime el registro
	ld a,(0c037h)		;4c91   ; fila 7 del teclado
	bit 1,a		;4c94   ; bit 1: F5
	call z,imprime		;4c96   ; a la impresora
	jr teclas_fin		;4c99
consejo:		; Ensena la respuesta que el ordenador esperaba del jugador
	or a			;4c9b
	ld hl,(0dbceh)		;4c9c   ; solo en la ultima jugada del registro
	ld de,(0dbcah)		;4c9f   ; la ultima jugada del registro
	sbc hl,de		;4ca3
	ret nz			;4ca5
	ld hl,(0dbd9h)		;4ca6   ; la segunda jugada de la linea que penso
	ld a,h			;4ca9
	or a			;4caa   ; cero?
	ret z			;4cab   ; no la hay
	ld (0c61eh),hl		;4cac   ; la jugada elegida: origen
	call jugada_a_letras		;4caf   ; a letras
	call senala_jugada		;4cb2   ; la senala con los dos cursores
	ld hl,00000h		;4cb5
	ld (0dbd9h),hl		;4cb8   ; y solo una vez
	ret			;4cbb
deshacer:		; Quita dos jugadas, la del ordenador y la del jugador
	ld a,0ffh		;4cbc   ; 0FFh: ninguno
	ld (0dbe3h),a		;4cbe   ; 0FFh: se ha deshecho alguna jugada
	xor a			;4cc1
	ld (0dbdch),a		;4cc2   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	ld (0dbe0h),a		;4cc5   ; 1: partida acabada
	call quita_jugada		;4cc8   ; una
	call quita_jugada		;4ccb   ; y otra
	call sin_elegir		;4cce   ; El cursor, sin nada elegido
	call pinta_tablero		;4cd1   ; Pinta las 64 casillas del tablero elegido
	ret			;4cd4
quita_jugada:		; Vuelve a la posicion inicial y repite el registro menos la ultima
	ld hl,0dc6ah		;4cd5   ; principio del registro
	ld de,(0dbcah)		;4cd8   ; la ultima jugada del registro
	sbc hl,de		;4cdc
	ret z			;4cde   ; no hay nada que quitar
	dec de			;4cdf
	dec de			;4ce0
	ld (0dbcah),de		;4ce1   ; una jugada menos
	ld de,0dc6ah		;4ce5   ; el registro de jugadas, dos bytes cada una
	ld (0dbcch),de		;4ce8   ; la que se repite
	ld a,080h		;4cec
	ld (0c5ddh),a		;4cee   ; que bando lleva el ordenador
	ld a,(0c5dch)		;4cf1   ; de quien es el turno: 0 blancas, 80h negras
	xor 080h		;4cf4   ; cambia el turno
	ld (0c5dch),a		;4cf6   ; de quien es el turno: 0 blancas, 80h negras
	jr z,quita_repone		;4cf9   ; Tablero inicial, y a repetir
	ld hl,0c5e4h		;4cfb   ; si vuelve a tocar a negras...
	dec (hl)			;4cfe
	ld hl,0dbf8h		;4cff   ; ...el numero de jugada baja uno
	ld b,003h		;4d02
	ld a,02fh		;4d04
quita_cifra:		; Resta uno al numero en letras
	dec (hl)			;4d06
	cp (hl)			;4d07
	jr nz,L_4D0F		;4d08
	ld (hl),039h		;4d0a
	dec hl			;4d0c
	djnz quita_cifra		;4d0d
L_4D0F:
	call no_hace_nada_2		;4d0f   ; Otro `ret`
quita_repone:		; Tablero inicial, y a repetir
	xor a			;4d12
	ld (0c5dch),a		;4d13   ; de quien es el turno: 0 blancas, 80h negras
	call pon_inicial		;4d16   ; La posicion inicial en el tablero de 10 x 12
quita_repite:		; Una jugada del registro
	or a			;4d19
	ld hl,(0dbcah)		;4d1a   ; la ultima jugada del registro
	ld de,(0dbcch)		;4d1d   ; la que se repite
	sbc hl,de		;4d21
	jr z,quita_fin		;4d23   ; hasta el final
	inc de			;4d25
	inc de			;4d26
	ld (0dbcch),de		;4d27   ; la que se repite
	ld a,(de)			;4d2b   ; origen, sin la marca de jaque
	and 07fh		;4d2c
	ld (0dbfdh),a		;4d2e   ; origen: columna y fila en letras
	inc de			;4d31
	ld a,(de)			;4d32   ; destino
	and 07fh		;4d33
	ld (0dbfeh),a		;4d35   ; la fila del origen
	call comprueba_jugada		;4d38   ; la hace
	ld a,(0c5ddh)		;4d3b   ; que bando lleva el ordenador
	xor 080h		;4d3e   ; cambian los bandos
	ld (0c5ddh),a		;4d40   ; que bando lleva el ordenador
	ld a,(0c5dch)		;4d43   ; de quien es el turno: 0 blancas, 80h negras
	xor 080h		;4d46   ; cambia de bando
	ld (0c5dch),a		;4d48   ; de quien es el turno: 0 blancas, 80h negras
	jr quita_repite		;4d4b
quita_fin:		; A la copia que se dibuja
	call copia_tablero		;4d4d   ; Pasa el tablero de 10 x 12 a la copia de 8 x 8 que se dibuja
	ret			;4d50

; ----------------------------------------------------------------------
; El registro de la partida: otra pagina de la VRAM con las jugadas y los relojes
; ----------------------------------------------------------------------
registro:		; Cambia entre el tablero y el registro de jugadas
	ld a,(0dbc9h)		;4d51   ; 0FFh: se ve el registro
	xor 0ffh		;4d54
	ld (0dbc9h),a		;4d56   ; 0FFh: se ve el registro
	jp nz,registro_pinta		;4d59   ; si toca, a pintar el registro
	call apaga_pantalla		;4d5c   ; Sprites y pantalla fuera
	xor a			;4d5f   ; la pagina 0: el tablero
	ld (0faf6h),a		;4d60   ; ACPAGE: la pagina en que se pinta
	ld (0faf5h),a		;4d63   ; DPPAGE: la pagina que se ve
	ld ix,0013dh		;4d66   ; SETPAG
	call 0015fh		;4d6a   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	ld a,(0c3ffh)		;4d6d   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	add a,a			;4d70
	add a,a			;4d71
	add a,a			;4d72
	add a,a			;4d73   ; por 32
	add a,a			;4d74   ; por 32
	ld hl,0581bh		;4d75
	add a,l			;4d78   ; suma A a HL
	ld l,a			;4d79
	jr nc,L_4D7D		;4d7a   ; sin acarreo
	inc h			;4d7c   ; con el
L_4D7D:
	ld a,(hl)			;4d7d   ; el color 1 de la paleta del tablero
	inc hl			;4d7e
	ld e,(hl)			;4d7f
	ld d,001h		;4d80
	ld ix,0014dh		;4d82   ; SETPLT de la SUB-ROM
	call 0015fh		;4d86   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | SETPLT
	call enciende_pantalla		;4d89   ; Pantalla y sprites a la vista
	call pinta_tablero		;4d8c   ; Pinta las 64 casillas del tablero elegido
	ld a,(0c5ddh)		;4d8f   ; que bando lleva el ordenador
	ld hl,(0c5dch)		;4d92   ; de quien es el turno: 0 blancas, 80h negras
	xor (hl)			;4d95   ; bit 7: distinto color?
	ret nz			;4d96
	ld a,(0dbe0h)		;4d97   ; 1: partida acabada
	or a			;4d9a   ; cero?
	ret nz			;4d9b
	ld a,(0c61eh)		;4d9c   ; la jugada elegida: origen
	or a			;4d9f   ; cero?
	ret z			;4da0
	call jugada_a_letras		;4da1   ; La mejor jugada, al letrero
	ld hl,(0c61eh)		;4da4   ; la jugada elegida: origen
	ld (0dbd7h),hl		;4da7   ; la jugada que piensa, otra vez al letrero
	ret			;4daa
registro_pinta:		; Pinta las ultimas jugadas en la pagina 1
	call apaga_pantalla		;4dab   ; Sprites y pantalla fuera
	ld a,(0c03bh)		;4dae   ; color de los letreros; en el banco 7, opcion o cuenta
	ld (0c006h),a		;4db1   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	ld a,001h		;4db4   ; la pagina 1
	ld (0faf6h),a		;4db6   ; ACPAGE: la pagina en que se pinta
	ld (0faf5h),a		;4db9   ; DPPAGE: la pagina que se ve
	ld ix,0013dh		;4dbc   ; SETPAG
	call 0015fh		;4dc0   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	ld a,077h		;4dc3   ; el color 1, gris claro
	ld de,00107h		;4dc5
	ld ix,0014dh		;4dc8   ; SETPLT
	call 0015fh		;4dcc   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	call borra_pantalla		;4dcf   ; Llena la pantalla de color 0 y quita los sprites
	ld hl,01000h		;4dd2   ; una raya de color 1
	ld bc,00100h		;4dd5   ; 0x0100 bytes
	ld a,011h		;4dd8   ; con 0x11
	call 0016bh		;4dda   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	ld hl,01f00h		;4ddd   ; y otra 30 lineas mas abajo
	ld bc,00100h		;4de0   ; 0x0100 bytes
	ld a,011h		;4de3   ; con 0x11
	call 0016bh		;4de5   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	ld hl,04e89h		;4de8   ; «logic by attila kovacs»
	call escribe		;4deb   ; Escribe en la VRAM el texto HL
	ld hl,04ea2h		;4dee   ; «made by sch and kadocsa»
	call escribe		;4df1   ; Escribe en la VRAM el texto HL
	call no_hace_nada		;4df4   ; solo un `ret`
	call enciende_pantalla		;4df7   ; Pantalla y sprites a la vista
	ld hl,04ebch		;4dfa   ; «     »
	ld a,(0dbe3h)		;4dfd   ; 0FFh: se ha deshecho alguna jugada
	or a			;4e00   ; cero?
	jr z,registro_guarda		;4e01   ; no se ha deshecho nada
	ld hl,04ec4h		;4e03   ; «false»
registro_guarda:		; Guarda el letrero de jugada, que se reaprovecha
	call escribe		;4e06   ; Escribe en la VRAM el texto HL
	ld hl,(0dbcah)		;4e09   ; la ultima jugada del registro
	inc hl			;4e0c
	inc hl			;4e0d
	ld (0dbcch),hl		;4e0e   ; la que se repite
	ld hl,0dbf4h		;4e11   ; posicion del numero de jugada
	ld de,0dc2ch		;4e14   ; en el sitio del tablero de antes
	ld bc,0001ah		;4e17   ; 26 bytes de letrero
	ldir		;4e1a   ; los copia
	ld hl,05e20h		;4e1c   ; abajo, columna de las blancas
	ld a,(0c5dch)		;4e1f   ; de quien es el turno: 0 blancas, 80h negras
	ld (0dbe7h),a		;4e22   ; de quien toca
	or a			;4e25   ; cero?
	jr nz,L_4E2E		;4e26
	call descuenta_jugada		;4e28   ; el numero, uno menos
	ld hl,05e58h		;4e2b   ; columna de las negras
L_4E2E:
	ld (0dbfah),hl		;4e2e   ; donde se escribe la jugada
registro_jugada:		; De la ultima hacia atras, de abajo arriba
	ld hl,(0dbcch)		;4e31   ; la que se repite
	dec hl			;4e34
	dec hl			;4e35
	ld (0dbcch),hl		;4e36   ; la que se repite
	push hl			;4e39
	ld bc,0dc6ch		;4e3a   ; antes del principio?
	or a			;4e3d
	sbc hl,bc		;4e3e
	jr c,registro_fin		;4e40   ; Devuelve el letrero de jugada
	pop hl			;4e42
	call escribe_jugada		;4e43   ; la escribe
	ld hl,(0dbfah)		;4e46   ; donde se escribe la jugada
	ld bc,00038h		;4e49
	ld a,(0dbe7h)		;4e4c   ; 79h mientras se repite la partida; bando en el registro
	xor 080h		;4e4f   ; cambia de bando
	ld (0dbe7h),a		;4e51   ; 79h mientras se repite la partida; bando en el registro
	jr nz,registro_sube		;4e54   ; Sube una fila
	push hl			;4e56
	ld bc,00014h		;4e57   ; el numero, 20 bytes a la izquierda
	or a			;4e5a
	sbc hl,bc		;4e5b
	ld (0dbf4h),hl		;4e5d   ; posicion del numero de jugada
	ld hl,0dbf4h		;4e60   ; posicion del numero de jugada
	call escribe		;4e63   ; lo escribe
	call descuenta_jugada		;4e66   ; y uno menos
	pop hl			;4e69
	ld bc,003c8h		;4e6a   ; a la fila de encima, columna de las negras
registro_sube:		; Sube una fila; se para al llegar a la cabecera
	or a			;4e6d
	sbc hl,bc		;4e6e
	ld (0dbfah),hl		;4e70   ; donde se escribe la jugada
	ld bc,02000h		;4e73
	sbc hl,bc		;4e76
	jr c,L_4E7D		;4e78
	jr registro_jugada		;4e7a
registro_fin:		; Devuelve el letrero de jugada
	pop hl			;4e7c
L_4E7D:
	ld hl,0dc2ch		;4e7d   ; sitio de paso
	ld de,0dbf4h		;4e80   ; posicion del numero de jugada
	ld bc,0001ah		;4e83
	ldir		;4e86   ; los copia
	ret			;4e88

; ----------------------------------------------------------------------
; DATOS texto_logic: «logic by attila kovacs»
;   0x4e89..0x4ea2  (25 bytes)
DATA_texto_logic:
	defb 00ch,014h,06ch,06fh,067h,069h,063h,020h,062h,079h,020h,061h,074h,074h,069h,06ch	; 4e89  ..logic by attil
	defb 061h,020h,06bh,06fh,076h,061h,063h,073h,000h	; 4e99  a kovacs.

; ----------------------------------------------------------------------
; DATOS texto_made: «made by sch and kadocsa»
;   0x4ea2..0x4ebc  (26 bytes)
DATA_texto_made:
	defb 010h,018h,06dh,061h,064h,065h,020h,062h,079h,020h,073h,063h,068h,020h,061h,06eh	; 4ea2  ..made by sch an
	defb 064h,020h,06bh,061h,064h,06fh,063h,073h,061h,000h	; 4eb2  d kadocsa.

; ----------------------------------------------------------------------
; DATOS texto_vacio: Cinco espacios: borra el «false»
;   0x4ebc..0x4ec4  (8 bytes)
DATA_texto_vacio:
	defb 068h,004h,020h,020h,020h,020h,020h,000h	; 4ebc  h.     .

; ----------------------------------------------------------------------
; DATOS texto_false: «false»: sale en el registro cuando se ha deshecho alguna
;   jugada
;   0x4ec4..0x4ecc  (8 bytes)
DATA_texto_false:
	defb 068h,004h,066h,061h,06ch,073h,065h,000h	; 4ec4  h.false.

; ======================================================================
; CODIGO 0x4ecc..0x519a  (718 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Quien mueve: el ordenador, el jugador o los dos
; ----------------------------------------------------------------------
juega_por_ti:		; Opcion MOVE: el ordenador hace tu jugada y luego la suya
	ld a,(0dbe0h)		;4ecc   ; 1: partida acabada
	or a			;4ecf   ; cero?
	jp nz,se_acabo		;4ed0   ; Partida acabada
	ld (0dbdch),a		;4ed3   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	ld a,001h		;4ed6
	ld (0dbc7h),a		;4ed8   ; relojes en marcha
	xor a			;4edb
	ld (0c3fch),a		;4edc   ; de vuelta contra el ordenador
	call pinta_tablero		;4edf   ; Pinta las 64 casillas del tablero elegido
	ld a,(0c5ddh)		;4ee2   ; que bando lleva el ordenador
	ld hl,0dbc8h		;4ee5   ; 80h: tablero del reves
	xor (hl)			;4ee8   ; lleva el ordenador el bando de abajo?
	jp nz,juega_los_dos		;4ee9   ; Primero por el otro bando
	ld (0dbe9h),a		;4eec   ; bando de la jugada ilegal
	jr juega_el_suyo		;4eef
juega_los_dos:		; Primero por el otro bando
	ld a,(0c5ddh)		;4ef1   ; que bando lleva el ordenador
	xor 080h		;4ef4   ; cambia de bando
	ld (0c5ddh),a		;4ef6   ; que bando lleva el ordenador
	call piensa		;4ef9   ; piensa y mueve
	ld a,(0c3feh)		;4efc   ; 1 juega una persona, 0 demostracion
	or a			;4eff   ; cero?
	jr nz,juega_el_suyo		;4f00   ; Y despues con su bando
	call hay_boton		;4f02   ; en la demostracion se puede cortar entre jugada y jugada
	ret z			;4f05
juega_el_suyo:		; Y despues con su bando
	ld a,(0c5ddh)		;4f06   ; que bando lleva el ordenador
	xor 080h		;4f09   ; cambia de bando
	ld (0c5ddh),a		;4f0b   ; que bando lleva el ordenador
	ld a,(0dbe9h)		;4f0e   ; bando de la jugada ilegal
	or a			;4f11   ; cero?
	ret nz			;4f12
	jp piensa		;4f13   ; El ordenador piensa y mueve
cambia_lados:		; Opcion TURN: gira el tablero y cambia de bando
	ld a,(0dbc8h)		;4f16   ; 80h: tablero del reves
	xor 080h		;4f19   ; el tablero, del reves
	ld (0dbc8h),a		;4f1b   ; 80h: tablero del reves
	jp juega_por_ti		;4f1e   ; el ordenador juega el bando que tocaba al jugador
otra_partida:		; Opcion NEW: empieza de nuevo con el mismo nivel
	ld a,(0c3ffh)		;4f21   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	ld hl,0a080h		;4f24
	or a			;4f27   ; cero?
	jr z,L_4F2D		;4f28
	ld hl,03165h		;4f2a
L_4F2D:
	ld (0c039h),hl		;4f2d   ; donde se dejo el cursor; en el banco 7, lineas del dibujo
	jp partida_nueva		;4f30   ; Posicion inicial, relojes parados y jugada 1
avanza_registro:		; Repite la jugada siguiente del registro; HL = 0 si no quedan
	xor a			;4f33
	ld (0dbdch),a		;4f34   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	ld hl,(0dbceh)		;4f37   ; el final del registro
	ld de,(0dbcah)		;4f3a   ; la ultima jugada del registro
	or a			;4f3e   ; quedan jugadas?
	sbc hl,de		;4f3f
	ret z			;4f41   ; no
	inc de			;4f42   ; la siguiente
	inc de			;4f43
	ld (0dbcah),de		;4f44   ; la ultima jugada del registro
	ld a,(de)			;4f48   ; origen
	and 07fh		;4f49
	ld (0dbfdh),a		;4f4b   ; origen: columna y fila en letras
	inc de			;4f4e
	ld a,(de)			;4f4f   ; destino, con el bit 7 si fue la ultima
	push af			;4f50
	and 07fh		;4f51
	ld (0dbfeh),a		;4f53   ; la fila del origen
	call comprueba_jugada		;4f56   ; la hace
	call mira_enroque		;4f59   ; y la pasa a la copia que se dibuja
	pop af			;4f5c
	and 080h		;4f5d
	jr z,avanza_turno		;4f5f   ; no era la ultima
	ld a,001h		;4f61
	ld (0dbe0h),a		;4f63   ; 1: partida acabada
	call se_acabo		;4f66   ; Partida acabada
avanza_turno:		; Cambia el turno
	ld a,(0c5ddh)		;4f69   ; que bando lleva el ordenador
	xor 080h		;4f6c   ; cambia de bando
	ld (0c5ddh),a		;4f6e   ; que bando lleva el ordenador
	ld a,(0c5dch)		;4f71   ; de quien es el turno: 0 blancas, 80h negras
	xor 080h		;4f74   ; cambia de bando
	ld (0c5dch),a		;4f76   ; de quien es el turno: 0 blancas, 80h negras
	call z,cuenta_jugada		;4f79   ; Una jugada mas, en letras y en numero
	call pinta_tablero		;4f7c   ; Pinta las 64 casillas del tablero elegido
	ld a,(0dbe7h)		;4f7f   ; 79h mientras se repite la partida; bando en el registro
	or a			;4f82   ; cero?
	ret nz			;4f83
	jp sin_elegir		;4f84   ; El cursor, sin nada elegido
repeticion:		; Opcion REPLAY: vuelve a pasar la partida desde el principio
	ld a,079h		;4f87   ; 0x79: que no quite el cursor
	ld (0dbe7h),a		;4f89   ; 79h mientras se repite la partida; bando en el registro
	ld hl,(0dbceh)		;4f8c   ; el final del registro
	push hl			;4f8f
	call partida_nueva		;4f90   ; posicion inicial
	pop hl			;4f93
	ld (0dbceh),hl		;4f94   ; el registro sigue ahi
	ld hl,0dc6ah		;4f97   ; el registro de jugadas, dos bytes cada una
	ld (0dbcah),hl		;4f9a   ; desde la primera
repeticion_espera:		; 150 vueltas entre jugada y jugada
	ld b,096h		;4f9d
repeticion_mira:		; Un boton la corta
	push bc			;4f9f
	call hay_boton		;4fa0   ; Z si se pulsa espacio o el disparo de cualquiera de los dos mandos
	pop bc			;4fa3
	jr z,repeticion_fin		;4fa4   ; Se acabo el registro
	djnz repeticion_mira		;4fa6
	call avanza_registro		;4fa8   ; una blanca
	ld a,h			;4fab
	or l			;4fac
	jr z,repeticion_fin		;4fad   ; Se acabo el registro
	call avanza_registro		;4faf   ; y una negra
	ld a,h			;4fb2
	or l			;4fb3
	jr nz,repeticion_espera		;4fb4   ; 150 vueltas entre jugada y jugada
repeticion_fin:		; Se acabo el registro
	xor a			;4fb6
	ld (0dbe7h),a		;4fb7   ; 79h mientras se repite la partida; bando en el registro
	jp sin_elegir		;4fba   ; El cursor, sin nada elegido
numero_en_letrero:		; A un `ret`: antes hacia algo
	jp no_hace_nada_2		;4fbd   ; Otro `ret`
copia_tablero:		; Pasa el tablero de 10 x 12 a la copia de 8 x 8 que se dibuja
	ld hl,0c4cah		;4fc0   ; desde a1
	ld b,050h		;4fc3   ; 80 casillas
	ld de,0db87h		;4fc5   ; la copia del tablero que se dibuja
copia_casilla:		; Los bordes no se copian
	ld a,(hl)			;4fc8
	cp 0ffh		;4fc9   ; 0FFh?
	jr z,L_4FD1		;4fcb
	and 087h		;4fcd   ; solo la pieza y el color
	ld (de),a			;4fcf
	inc de			;4fd0
L_4FD1:
	inc hl			;4fd1
	djnz copia_casilla		;4fd2
	jp pinta_tablero		;4fd4   ; Pinta las 64 casillas del tablero elegido
haz_jugada:		; Hace la jugada DBDE-DBDF si es legal, la apunta y la dibuja
	ld bc,(0dbfdh)		;4fd7   ; el letrero de la jugada
	ld (0c040h),bc		;4fdb   ; para la animacion
	ld a,(0dbdeh)		;4fdf   ; origen
	ld (0dbfdh),a		;4fe2   ; origen: columna y fila en letras
	ld a,(0dbdfh)		;4fe5   ; destino
	ld (0dbfeh),a		;4fe8   ; la fila del origen
	ld hl,0db87h		;4feb   ; la copia del tablero que se dibuja
	ld de,0dc2ch		;4fee   ; el tablero de antes
	ld bc,00040h		;4ff1
	ldir		;4ff4   ; los copia
	call comprueba_jugada		;4ff6   ; la busca entre las legales
	ei			;4ff9
	or a			;4ffa   ; cero?
	jp nz,jugada_ilegal		;4ffb   ; ilegal
	ld hl,(0dbcah)		;4ffe   ; la ultima jugada del registro
	ld de,0df8ah		;5001   ; tope del registro: 400 medias jugadas
	sbc hl,de		;5004
	ld hl,(0dbcah)		;5006   ; la ultima jugada del registro
	jr nz,haz_jugada_apunta		;5009   ; La mete en el registro
	ld hl,0dc6ah		;500b   ; lleno: vuelve a empezar encima
haz_jugada_apunta:		; La mete en el registro
	inc hl			;500e
	inc hl			;500f
	ld (0dbcah),hl		;5010   ; la ultima jugada del registro
	ld (0dbceh),hl		;5013   ; el final del registro, tambien
	ld a,(0dbdeh)		;5016   ; origen
	ld (hl),a			;5019
	inc hl			;501a
	ld a,(0dbdfh)		;501b   ; destino
	ld (hl),a			;501e
	call anima_jugada		;501f   ; la mueve en pantalla
	call mira_enroque		;5022   ; el tablero nuevo, a la copia
	ld a,(0c5dch)		;5025   ; de quien es el turno: 0 blancas, 80h negras
	xor 080h		;5028   ; cambia el turno
	ld (0c5dch),a		;502a   ; de quien es el turno: 0 blancas, 80h negras
	call z,cuenta_jugada		;502d   ; tras las negras, una jugada mas
	jp mira_final		;5030   ; jaque, mate o ahogado?
jugada_del_jugador:		; Pasa a casillas lo que senalan los cursores y contesta el ordenador
	ld a,(0dbe0h)		;5033   ; 1: partida acabada
	or a			;5036   ; cero?
	jp nz,se_acabo		;5037   ; la partida ha acabado
	ld de,(0dbfdh)		;503a   ; origen, en letras
	ld h,e			;503e
	ld l,d			;503f
	call letras_a_casilla		;5040   ; a casilla
	sub b			;5043
	jp z,aviso		;5044   ; fuera del tablero
	ld (0dbdeh),a		;5047   ; origen, en casilla
	ld de,(0dc00h)		;504a   ; destino
	ld h,e			;504e
	ld l,d			;504f
	call letras_a_casilla		;5050   ; a casilla
	sub b			;5053
	jp z,aviso		;5054   ; El sonido de jugada ilegal y el tablero otra vez
	ld (0dbdfh),a		;5057   ; destino, en casilla
	call haz_jugada		;505a   ; la hace; si es ilegal, no vuelve aqui
piensa:		; El ordenador piensa y mueve
	ld a,(0dbe0h)		;505d   ; 1: partida acabada
	or a			;5060   ; cero?
	jp nz,se_acabo		;5061   ; Partida acabada
	call fx_calla		;5064   ; sin efectos
	ld a,(0c3fch)		;5067   ; 0 contra el ordenador, 0FFh contra otro jugador
	or a			;506a   ; cero?
	jp nz,sin_elegir		;506b   ; contra otro jugador no piensa
	xor a			;506e
	ld (0dbdbh),a		;506f   ; tiempo a cero
	ld (0dbe9h),a		;5072   ; bando de la jugada ilegal
	ld hl,00000h		;5075
	ld (0dbd7h),hl		;5078   ; la jugada escrita en el letrero
	ld (0dbd1h),hl		;507b   ; tiempo pensado
	ld hl,00000h		;507e
	ld (0c61eh),hl		;5081   ; sin jugada todavia
	call vuelve_banco1		;5084   ; el banco 1
	call 0848ch		;5087   ; la busqueda
	di			;508a
	call jugada_a_letras		;508b   ; la jugada, a letras
	call mueve_ordenador		;508e   ; y la hace
	jp fx_calla		;5091   ; Quita todos los efectos
jugada_a_letras:		; La mejor jugada, al letrero: «e2-e4»
	ld a,(0c61eh)		;5094   ; la jugada elegida: origen
	ld (0dbdeh),a		;5097   ; origen, en casilla
	ld d,a			;509a
	call casilla_a_letras		;509b   ; origen, a letras
	ld (0dbfdh),hl		;509e   ; origen: columna y fila en letras
	ld a,02dh		;50a1   ; '-'
	ld (0dbffh),a		;50a3   ; el signo del jaque o el guion
	ld a,(0c61fh)		;50a6   ; la jugada elegida: destino
	ld (0dbdfh),a		;50a9   ; destino, en casilla
	ld d,a			;50ac
	call casilla_a_letras		;50ad   ; destino
	ld (0dc00h),hl		;50b0   ; destino: columna y fila en letras
	ret			;50b3
mueve_ordenador:		; Hace la jugada elegida
	call haz_jugada		;50b4   ; Hace la jugada DBDE-DBDF si es legal, la apunta y la dibuja
sin_elegir:		; El cursor, sin nada elegido
	xor a			;50b7
	ld (0dbdch),a		;50b8   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	ret			;50bb
jugada_ilegal:		; Vuelve sin mover y suena el aviso
	pop af			;50bc   ; se salta la vuelta a quien la pidio
	ld a,(0c5dch)		;50bd   ; de quien es el turno: 0 blancas, 80h negras
	or a			;50c0   ; cero?
	jr z,aviso		;50c1   ; El sonido de jugada ilegal y el tablero otra vez
	ld (0dbe9h),a		;50c3   ; bando de la jugada ilegal
	ld (0dbe8h),a		;50c6   ; su copia
aviso:		; El sonido de jugada ilegal y el tablero otra vez
	call fx_calla		;50c9   ; Quita todos los efectos
	call fx_aviso		;50cc   ; Jugada ilegal o casilla equivocada
	call pinta_tablero		;50cf   ; Pinta las 64 casillas del tablero elegido
	jp sin_elegir		;50d2   ; El cursor, sin nada elegido
cuenta_jugada:		; Una jugada mas, en letras y en numero
	ld hl,0dbf8h		;50d5   ; unidades de la jugada
	ld b,003h		;50d8   ; tres cifras
	ld a,03ah		;50da   ; ':', el que sigue al '9'
cuenta_cifra:		; Suma con acarreo
	inc (hl)			;50dc
	cp (hl)			;50dd
	jr nz,cuenta_numero		;50de   ; Y en C5E4, el de la maquina
	ld (hl),030h		;50e0
	dec hl			;50e2
	djnz cuenta_cifra		;50e3
cuenta_numero:		; Y en C5E4, el de la maquina
	ld hl,0c5e4h		;50e5   ; el numero de jugada
	inc (hl)			;50e8
no_hace_nada_2:		; Otro `ret`: aqui se escribia el numero de jugada
	ret			;50e9
descuenta_jugada:		; Una jugada menos en el letrero
	ld hl,0dbf8h		;50ea   ; unidades de la jugada
descuenta_cifra:		; Resta con acarreo
	dec (hl)			;50ed
	ld a,02fh		;50ee
	sub (hl)			;50f0
	ret c			;50f1
	ld (hl),039h		;50f2
	dec hl			;50f4
	jr descuenta_cifra		;50f5
sin_uso_gira:		; Dos veces la de abajo. Nadie la llama
	call sin_uso_gira_copia		;50f7   ; Cambia el tablero que se ve por la copia dada la vuelta. Nadie la llama
sin_uso_gira_copia:		; Cambia el tablero que se ve por la copia dada la vuelta. Nadie la llama
	ld de,0db87h		;50fa   ; la copia del tablero que se dibuja
	ld hl,0dc2ch		;50fd   ; sitio de paso
	ld bc,00040h		;5100
sin_uso_gira_casilla:		; Casilla a casilla
	ld a,(de)			;5103
	ldi		;5104
	dec hl			;5106
	ld (hl),a			;5107
	inc hl			;5108
	jp pe,sin_uso_gira_casilla		;5109   ; Casilla a casilla
	jp pinta_tablero		;510c   ; Pinta las 64 casillas del tablero elegido

; ----------------------------------------------------------------------
; Las reglas: legales, jaque, enroque, al paso, coronacion, mate y ahogado
; ----------------------------------------------------------------------
mira_final:		; Jaque, mate o ahogado del bando que va a mover
	ld hl,(0c61ah)		;510f   ; la jugada que se mira
	push hl			;5112
	xor a			;5113
	ld (0dbe0h),a		;5114   ; 1: partida acabada
	ld a,(0c5dch)		;5117   ; de quien es el turno: 0 blancas, 80h negras
	ld (0c5deh),a		;511a   ; el bando que va a mover
	call en_jaque		;511d   ; esta en jaque?
	ld (0dbe1h),a		;5120   ; se guarda: distingue el mate del ahogado
	or a			;5123   ; cero?
	call nz,jaque		;5124   ; parpadeo y marca de jaque
	ld hl,0c578h		;5127   ; la pila de listas de jugadas
	ld (0c618h),hl		;512a   ; la lista de esta profundidad
	ld hl,0d234h		;512d   ; sitio libre para las suyas
	ld (0c622h),hl		;5130   ; el sitio libre
	call genera_jugadas		;5133   ; todas sus jugadas
	ld ix,0d234h		;5136   ; sitio para las jugadas de mirar el final
mira_final_jugada:		; Prueba una a una hasta dar con una legal
	ld (0c61ah),ix		;513a   ; la jugada que se mira
	call haz		;513e   ; la hace
	call en_jaque		;5141   ; deja al rey en jaque?
	or a			;5144   ; cero?
	jr z,mira_final_sigue		;5145   ; no: hay jugada legal y la partida sigue
	call deshaz		;5147   ; la deshace
	ld ix,(0c61ah)		;514a   ; la jugada que se mira
	ld e,(ix+000h)		;514e   ; la siguiente
	ld d,(ix+001h)		;5151   ; enlace, alto
	xor a			;5154
	cp d			;5155   ; no quedan: se acabo
	jr z,fin_de_partida		;5156   ; Sin jugadas legales
	push de			;5158
	pop ix		;5159
	jr mira_final_jugada		;515b
mira_final_sigue:		; La deshace y vuelve
	call deshaz		;515d   ; Deshace la jugada C61A
L_5160:
	pop hl			;5160
	ld (0c61ah),hl		;5161   ; la jugada que se mira
	ret			;5164
fin_de_partida:		; Sin jugadas legales: mate o ahogado
	call vuelve_banco1		;5165   ; Deja el banco 1
	ld a,001h		;5168
	ld (0dbe0h),a		;516a   ; partida acabada
	ld a,080h		;516d   ; la marca de final...
	ld hl,(0dbcah)		;516f   ; la ultima jugada del registro
	inc hl			;5172
	or (hl)			;5173   ; ...en el destino de la ultima jugada
	ld (hl),a			;5174
	ld a,(0dbe1h)		;5175   ; 1: jaque
	or a			;5178   ; estaba en jaque?
	jr z,ahogado		;5179   ; Tablas por ahogado
	call 08e52h		;517b   ; mate: la voz (banco 1)
	jp L_5160		;517e
ahogado:		; Tablas por ahogado: «DRAW» hasta que se pulse
	ld a,(0c03bh)		;5181   ; color de los letreros; en el banco 7, opcion o cuenta
	ld (0c006h),a		;5184   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	ld hl,0519ah		;5187   ; «DRAW»
	call escribe		;518a   ; Escribe en la VRAM el texto HL
ahogado_espera:		; Espera al disparo
	call lee_mando		;518d   ; Deja en C00C el mando del jugador
	ld a,(0c00ch)		;5190   ; lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado
	bit 4,a		;5193
	jr nz,ahogado_espera		;5195   ; Espera al disparo
	jp L_5160		;5197

; ----------------------------------------------------------------------
; DATOS texto_draw: «DRAW»
;   0x519a..0x51a1  (7 bytes)
DATA_texto_draw:
	defb 038h,064h,044h,052h,041h,057h,000h	; 519a

; ======================================================================
; CODIGO 0x51a1..0x5739  (1432 bytes)
; ======================================================================


jaque:		; Marca el jaque en el registro y hace parpadear la paleta
	ld hl,(0dbfah)		;51a1   ; donde se escribe la jugada
	ld de,00006h		;51a4   ; los puertos del VDP, segun la BIOS
	add hl,de			;51a7
	ld (0dc04h),hl		;51a8   ; donde va el signo
	ld hl,(0dbcah)		;51ab   ; la ultima jugada del registro
	ld a,(hl)			;51ae
	or 080h		;51af
	ld (hl),a			;51b1   ; bit 7 en el origen: el '+' del registro
	call parpadeo		;51b2   ; el parpadeo
	ret			;51b5
se_acabo:		; Partida acabada: a la escena del mate o a la presentacion
	call pinta_tablero		;51b6   ; Pinta las 64 casillas del tablero elegido
	ld hl,05400h		;51b9   ; ahogado: a la presentacion
	ld a,(0dbe1h)		;51bc   ; 1: jaque
	or a			;51bf   ; cero?
	jr z,L_51C5		;51c0
	ld hl,deshaz_rey+1		;51c2   ; mate: a su escena
L_51C5:
	jp salta_al_banco7		;51c5   ; Pone la RAM en 0x8000, copia alli la puerta y salta con el destino en HL
escribe_jugada:		; Escribe una jugada del registro: numero, origen, guion y destino
	ld b,(hl)			;51c8
	inc hl			;51c9
	ld c,(hl)			;51ca
	inc hl			;51cb
	ld d,b			;51cc
	ld a,020h		;51cd   ; ' '
	bit 7,d		;51cf   ; dio jaque?
	jr z,L_51D5		;51d1
	ld a,07ah		;51d3   ; el dibujo 7Ah es un '+'
L_51D5:
	ld (0dc02h),a		;51d5   ; el signo
	call casilla_a_letras		;51d8   ; origen
	ld (0dbfdh),hl		;51db   ; origen: columna y fila en letras
	ld d,c			;51de
	ld a,02dh		;51df   ; '-'
	bit 7,d		;51e1   ; fue mate o ahogado?
	jr z,L_51E7		;51e3
	ld a,07ah		;51e5   ; '+'
L_51E7:
	ld (0dbffh),a		;51e7   ; el signo del jaque o el guion
	call casilla_a_letras		;51ea   ; destino
	ld (0dc00h),hl		;51ed   ; destino: columna y fila en letras
	ld hl,(0dbfah)		;51f0   ; donde se escribe la jugada
	inc hl			;51f3   ; cuatro bytes: una letra a la derecha
	inc hl			;51f4
	inc hl			;51f5
	inc hl			;51f6
	ld de,0dbfdh		;51f7   ; origen: columna y fila en letras
	ld a,(de)			;51fa
	sub 020h		;51fb
	inc de			;51fd
	call letra		;51fe   ; el signo o el espacio
	call escribe_letra_de		;5201   ; Una letra de DE
	call escribe_letra_de		;5204   ; Una letra de DE
	ld a,(de)			;5207
	sub 020h		;5208
	inc de			;520a
	call letra		;520b   ; Pinta la letra A en la direccion HL de la VRAM y deja HL en la siguiente
	call escribe_letra_de		;520e   ; Una letra de DE
escribe_letra_de:		; Una letra de DE
	ld a,(de)			;5211
	inc de			;5212
	jp letra		;5213   ; Pinta la letra A en la direccion HL de la VRAM y deja HL en la siguiente
en_jaque:		; A = 1 si el rey del bando C5DE esta atacado
	ld a,(0c5deh)		;5216   ; el bando que mueve en la busqueda
	ld hl,0c54fh		;5219   ; la casilla del rey blanco
	and a			;521c   ; cero?
	jr z,en_jaque_rey		;521d   ; Mira su casilla
	inc hl			;521f   ; la del negro
en_jaque_rey:		; Mira su casilla
	ld a,(hl)			;5220
	ld (0c606h),a		;5221   ; desde la casilla del rey...
	ld ix,(0c606h)		;5224   ; casilla que se mira
	ld a,(ix-04bh)		;5228   ; lo que hay en esa casilla
	ld (0c5e0h),a		;522b   ; ...y con su color
	and 007h		;522e   ; solo la pieza, sin color ni marcas
	ld (0c60ah),a		;5230   ; tipo de pieza
	call atacada		;5233   ; algo la ataca?
	ret			;5236
comprueba_jugada:		; Busca la jugada entre las posibles y la hace si no deja al rey en jaque; A = 1, ilegal
	ld hl,(0c61ah)		;5237   ; la jugada que se mira
	push hl			;523a
	ld hl,0c578h		;523b   ; la pila de listas
	ld (0c618h),hl		;523e   ; la lista de esta profundidad
	ld a,(0c5dch)		;5241   ; de quien es el turno: 0 blancas, 80h negras
	ld (0c5deh),a		;5244   ; el bando que mueve en la busqueda
	ld hl,0ca36h		;5247   ; sitio para las jugadas de comprobar
	ld (0c622h),hl		;524a   ; el sitio libre
	call genera_jugadas		;524d   ; todas las del bando
	ld ix,0ca36h		;5250   ; sitio para las jugadas de comprobar
comprueba_busca:		; Compara origen y destino
	ld a,(0dbfdh)		;5254   ; origen: columna y fila en letras
	cp (ix+002h)		;5257   ; mismo origen?
	jr nz,comprueba_sigue		;525a   ; La siguiente de la lista
	ld a,(0dbfeh)		;525c   ; la fila del origen
	cp (ix+003h)		;525f   ; mismo destino?
	jr z,comprueba_legal		;5262   ; es esta
comprueba_sigue:		; La siguiente de la lista
	ld e,(ix+000h)		;5264   ; enlace con la siguiente
	ld d,(ix+001h)		;5267   ; enlace, alto
	xor a			;526a
	cp d			;526b
	jr z,comprueba_no		;526c   ; no esta: ilegal
	push de			;526e
	pop ix		;526f
	jr comprueba_busca		;5271
comprueba_legal:		; La hace y mira al rey
	ld (0c61ah),ix		;5273   ; la jugada que se mira
	call haz		;5277   ; la hace
	call en_jaque		;527a   ; A = 1 si el rey del bando C5DE esta atacado
	and a			;527d   ; cero?
	jr nz,comprueba_ilegal		;527e   ; deja al rey en jaque
	pop hl			;5280
	ld hl,(0c61ah)		;5281   ; la jugada que se mira
	ld de,0db6bh		;5284   ; la ultima jugada
	ld bc,0000eh		;5287   ; sus 14 bytes: hacen falta para comer al paso
	ldir		;528a   ; los copia
	ld hl,0db6bh		;528c   ; la ultima jugada
	ld (0c61ah),hl		;528f   ; la jugada que se mira
	ld hl,(0db85h)		;5292   ; el libro de aperturas
	ld a,h			;5295
	or a			;5296   ; cero?
	ret z			;5297   ; siempre cero: no hay libro en este cartucho
libro_busca:		; Sigue la jugada por un arbol de aperturas. No llega a correr: DB85 nunca deja de ser cero
	ld a,(hl)			;5298
	and 07fh		;5299
	ld b,a			;529b
	ld a,(0dbfdh)		;529c   ; origen: columna y fila en letras
	cp b			;529f   ; mismo origen?
	jr nz,libro_otra		;52a0   ; Prueba la rama siguiente
	inc hl			;52a2
	ld a,(hl)			;52a3
	and 07fh		;52a4
	ld b,a			;52a6
	ld a,(0dbfeh)		;52a7   ; la fila del origen
	cp b			;52aa   ; mismo destino?
	jr nz,libro_otra		;52ab   ; Prueba la rama siguiente
	bit 7,(hl)		;52ad   ; bit 7: hoja, no hay mas
	jr nz,libro_fuera		;52af   ; Fuera del libro
	dec hl			;52b1
	bit 7,(hl)		;52b2   ; bit 7: hay otra rama
	jr z,libro_baja		;52b4   ; Baja a la respuesta
	inc hl			;52b6
	inc hl			;52b7
libro_baja:		; Baja a la respuesta
	inc hl			;52b8
	inc hl			;52b9
	ld (0db85h),hl		;52ba   ; por donde va el libro
	xor a			;52bd
	ret			;52be
libro_otra:		; Prueba la rama siguiente
	ld hl,(0db85h)		;52bf   ; por donde va el libro
	bit 7,(hl)		;52c2
	jr nz,libro_salta		;52c4   ; Salta a la rama hermana
libro_fuera:		; Fuera del libro
	ld hl,00000h		;52c6
	ld (0db85h),hl		;52c9   ; por donde va el libro
	xor a			;52cc
	ret			;52cd
libro_salta:		; Salta a la rama hermana
	inc hl			;52ce
	inc hl			;52cf
	ld e,(hl)			;52d0   ; la direccion de la tabla
	inc hl			;52d1
	ld d,(hl)			;52d2
	ld hl,00000h		;52d3
	add hl,de			;52d6
	ld (0db85h),hl		;52d7   ; por donde va el libro
	jp libro_busca		;52da   ; Sigue la jugada por un arbol de aperturas. No llega a correr
comprueba_ilegal:		; La deshace
	call deshaz		;52dd   ; Deshace la jugada C61A
comprueba_no:		; A = 1: no vale
	ld a,001h		;52e0
	pop hl			;52e2
	ld (0c61ah),hl		;52e3   ; la jugada que se mira
	ret			;52e6
mira_enroque:		; Copia el tablero y clasifica la jugada en B; nadie usa ya ese numero
	push ix		;52e7
	push af			;52e9
	ld ix,(0c61ah)		;52ea   ; la jugada que se mira
	call copia_tablero		;52ee   ; Pasa el tablero de 10 x 12 a la copia de 8 x 8 que se dibuja
	ld d,(ix+004h)		;52f1   ; las marcas de la jugada
	ld b,000h		;52f4
	bit 6,d		;52f6   ; bit 6: jugada doble, enroque o al paso
	jr z,L_531F		;52f8
	ld de,00006h		;52fa   ; la segunda mitad
	add ix,de		;52fd   ; el sitio siguiente
	ld c,(ix+002h)		;52ff   ; origen
	ld e,(ix+003h)		;5302   ; destino
	ld a,e			;5305
	cp c			;5306   ; misma casilla: al paso
	jr nz,enroque_corto		;5307   ; Torre desde la columna h
	inc b			;5309
	jr L_531E		;530a
enroque_corto:		; Torre desde la columna h
	cp 01ah		;530c
	jr nz,enroque_corto_negro		;530e   ; La de las negras
	set 1,b		;5310
	jr L_531E		;5312
enroque_corto_negro:		; La de las negras
	cp 060h		;5314
	jr nz,enroque_largo		;5316   ; 4
	set 1,b		;5318
	jr L_531E		;531a
enroque_largo:		; 4: el largo
	set 2,b		;531c
L_531E:
	nop			;531e
L_531F:
	pop af			;531f
	pop ix		;5320
	ret			;5322

; ----------------------------------------------------------------------
; Generador de jugadas. Gemelo del que usa la maquina de pensar en el banco 1 (8A88-8E51), repetido aqui para las reglas
; ----------------------------------------------------------------------
genera_jugadas:		; Apunta en una lista todas las jugadas del bando C5DE, sin mirar si dejan al rey en jaque
	call en_jaque		;5323   ; A = 1 si el rey del bando C5DE esta atacado
	ld (0c5e7h),a		;5326   ; 1: esta en jaque, y entonces no puede enrocar
	ld de,(0c622h)		;5329   ; el sitio libre
	ld hl,(0c618h)		;532d   ; la lista de esta profundidad
	inc hl			;5330
	inc hl			;5331
	ld (hl),e			;5332   ; donde empieza la lista de este bando
	inc hl			;5333
	ld (hl),d			;5334
	inc hl			;5335
	ld (0c618h),hl		;5336   ; la lista de esta profundidad
	ld (0c620h),hl		;5339   ; el eslabon que hay que rellenar
	ld a,015h		;533c   ; a1, la casilla 21
genera_casilla:		; Mira las 78 casillas de a1 a h8, con los bordes
	ld (0c602h),a		;533e   ; casilla de origen
	ld ix,(0c602h)		;5341   ; casilla de origen
	ld a,(ix-04bh)		;5345   ; que hay
	and a			;5348   ; cero?
	jr z,genera_sigue		;5349   ; vacia
	cp 0ffh		;534b   ; borde
	jr z,genera_sigue		;534d   ; Hasta h8, la casilla 98
	ld (0c5e0h),a		;534f   ; la pieza que se mira
	ld hl,0c5deh		;5352   ; el bando que mueve en la busqueda
	xor (hl)			;5355   ; es de los que mueven?
	bit 7,a		;5356   ; bit 7: negra?
	call z,jugadas_de_pieza		;5358   ; sus jugadas
genera_sigue:		; Hasta h8, la casilla 98
	ld a,(0c602h)		;535b   ; casilla de origen
	inc a			;535e
	cp 063h		;535f
	jp nz,genera_casilla		;5361   ; Mira las 78 casillas de a1 a h8, con los bordes
	ret			;5364

; ----------------------------------------------------------------------
; Hacer y deshacer una jugada sobre el tablero
; ----------------------------------------------------------------------
haz:		; Hace la jugada C61A en el tablero
	ld hl,(0c61ah)		;5365   ; la jugada que se mira
	inc hl			;5368
	inc hl			;5369   ; detras del enlace de la lista
haz_parte:		; Mueve una pieza: origen, destino y marcas
	ld a,(hl)			;536a
	ld (0c602h),a		;536b   ; origen
	inc hl			;536e
	ld a,(hl)			;536f
	ld (0c604h),a		;5370   ; destino
	inc hl			;5373
	ld d,(hl)			;5374   ; las marcas
	ld ix,(0c602h)		;5375   ; casilla de origen
	ld e,(ix-04bh)		;5379   ; la pieza
	bit 5,d		;537c   ; corona?
	jr nz,haz_corona		;537e   ; Peon
	ld a,e			;5380
	and 007h		;5381   ; solo la pieza, sin color ni marcas
	cp 006h		;5383   ; es un rey?
	jr z,haz_rey_mira		;5385   ; Si enroca, el rey queda marcado con el bit 4
haz_mueve:		; La pone en el destino y vacia el origen
	ld iy,(0c604h)		;5387   ; casilla de destino
	set 3,e		;538b   ; bit 3: ya se ha movido
	ld (iy-04bh),e		;538d   ; lo que hay en esa casilla
	ld (ix-04bh),000h		;5390   ; el origen, vacio
	bit 6,d		;5394   ; jugada doble?
	jr nz,haz_doble		;5396   ; La otra mitad
	ret			;5398
haz_corona:		; Peon (1) con el bit 2 es 5: siempre dama, no hay otra pieza a elegir
	set 2,e		;5399
	jp haz_mueve		;539b   ; La pone en el destino y vacia el origen
haz_rey:		; Apunta la casilla nueva del rey
	bit 7,e		;539e   ; rey negro?
	jr z,L_53A3		;53a0
	inc hl			;53a2
L_53A3:
	ld a,(0c604h)		;53a3   ; casilla de destino
	ld (hl),a			;53a6
	jp haz_mueve		;53a7   ; La pone en el destino y vacia el origen
haz_rey_mira:		; Si enroca, el rey queda marcado con el bit 4
	ld hl,0c54fh		;53aa   ; la casilla del rey blanco
	bit 6,d		;53ad   ; enroque?
	jr z,haz_rey		;53af   ; Apunta la casilla nueva del rey
	set 4,e		;53b1
	jp haz_rey		;53b3   ; Apunta la casilla nueva del rey
haz_doble:		; La otra mitad: la torre, o el peon comido al paso
	ld hl,(0c61ah)		;53b6   ; la jugada que se mira
	ld de,00008h		;53b9   ; al registro siguiente
	add hl,de			;53bc
	jp haz_parte		;53bd   ; Mueve una pieza
deshaz:		; Deshace la jugada C61A
	ld hl,(0c61ah)		;53c0   ; la jugada que se mira
	inc hl			;53c3
	inc hl			;53c4
deshaz_parte:		; Devuelve una pieza a su origen
	ld a,(hl)			;53c5
	ld (0c602h),a		;53c6   ; origen
	inc hl			;53c9
	ld a,(hl)			;53ca
	ld (0c604h),a		;53cb   ; destino
	inc hl			;53ce
	ld d,(hl)			;53cf   ; las marcas
	ld ix,(0c604h)		;53d0   ; casilla de destino
	ld e,(ix-04bh)		;53d4   ; lo que hay en esa casilla
	bit 5,d		;53d7   ; corono?
	jr nz,deshaz_corona		;53d9   ; La dama vuelve a ser peon
	ld a,e			;53db
	and 007h		;53dc   ; solo la pieza, sin color ni marcas
	cp 006h		;53de
	jr z,deshaz_rey_mira		;53e0   ; Si habia enrocado, le quita la marca
deshaz_mira:		; Si era su primera jugada, vuelve a estar sin mover
	bit 4,d		;53e2   ; bit 4: era la primera vez que se movia
	jr nz,deshaz_sin_mover		;53e4   ; Quita la marca de movida
deshaz_mueve:		; La pieza a su sitio y, en el destino, lo comido
	ld iy,(0c602h)		;53e6   ; casilla de origen
	ld (iy-04bh),e		;53ea   ; lo que hay en esa casilla
	ld a,d			;53ed
	and 08fh		;53ee   ; lo comido, con su color y si se habia movido
	ld (ix-04bh),a		;53f0   ; lo que hay en esa casilla
	bit 6,d		;53f3   ; jugada doble?
	jr nz,deshaz_doble		;53f5   ; La otra mitad
	ret			;53f7
deshaz_corona:		; La dama vuelve a ser peon
	res 2,e		;53f8
	jp deshaz_mira		;53fa   ; Si era su primera jugada, vuelve a estar sin mover
deshaz_sin_mover:		; Quita la marca de movida
	res 3,e		;53fd
	jp deshaz_mueve		;53ff   ; La pieza a su sitio y, en el destino, lo comido
deshaz_rey:		; La casilla del rey, la de antes
	bit 7,e		;5402
	jr z,L_5407		;5404
	inc hl			;5406
L_5407:
	ld a,(0c602h)		;5407   ; casilla de origen
	ld (hl),a			;540a
	jp deshaz_mira		;540b   ; Si era su primera jugada, vuelve a estar sin mover
deshaz_rey_mira:		; Si habia enrocado, le quita la marca
	ld hl,0c54fh		;540e   ; la casilla del rey blanco
	bit 6,d		;5411
	jr z,deshaz_rey		;5413   ; La casilla del rey, la de antes
	res 4,e		;5415
	jp deshaz_rey		;5417   ; La casilla del rey, la de antes
deshaz_doble:		; La otra mitad
	ld hl,(0c61ah)		;541a   ; la jugada que se mira
	ld de,00008h		;541d
	add hl,de			;5420
	jp deshaz_parte		;5421   ; Devuelve una pieza a su origen
atacada:		; A = 1 si alguna pieza contraria ataca la casilla C606 (C5E0 dice de quien es)
	push bc			;5424
	xor a			;5425
	ld b,010h		;5426   ; 16 direcciones: 4 diagonales, 4 rectas y 8 saltos de caballo
	ld (0c614h),a		;5428   ; por que direccion va
	ld iy,(0c614h)		;542b   ; por que direccion va
atacada_direccion:		; Sale de la casilla en una direccion
	ld c,(iy-07fh)		;542f   ; cuanto suma
	ld d,000h		;5432   ; pasos dados
	ld a,(0c606h)		;5434   ; casilla que se mira
	ld (0c604h),a		;5437   ; casilla de destino
atacada_paso:		; Un paso mas
	inc d			;543a
	call mira_paso		;543b   ; que hay ahi
	cp 001h		;543e   ; una contraria
	jr z,atacada_contraria		;5440   ; Contraria
	cp 002h		;5442   ; una propia
	jr z,atacada_propia		;5444   ; Propia
	and a			;5446   ; vacia?
	jr nz,atacada_otra		;5447   ; La direccion siguiente
	ld a,b			;5449
	cp 009h		;544a   ; el caballo solo da un paso
	jr nc,atacada_paso		;544c   ; Un paso mas
atacada_otra:		; La direccion siguiente
	inc iy		;544e
	djnz atacada_direccion		;5450
	xor a			;5452
atacada_fin:		; Devuelve A
	pop bc			;5453
	ret			;5454
atacada_contraria:		; Contraria: vale si no hay una propia delante
	bit 6,d		;5455
	jr nz,atacada_otra		;5457   ; La direccion siguiente
	set 5,d		;5459
	jp atacada_quien		;545b   ; Puede esa pieza llegar por esta direccion?
atacada_propia:		; Propia: marca que tapa
	bit 5,d		;545e
	jr nz,atacada_otra		;5460   ; La direccion siguiente
	set 6,d		;5462
atacada_quien:		; Puede esa pieza llegar por esta direccion?
	ld a,(0c60ch)		;5464   ; tipo de la otra
	ld e,a			;5467   ; que pieza es
	ld a,b			;5468
	cp 009h		;5469   ; los saltos?
	jr c,atacada_caballo		;546b   ; De salto, el caballo
	ld a,e			;546d
	cp 005h		;546e   ; una dama llega por todas
	jr nz,atacada_rey		;5470   ; El rey, solo a un paso
	set 7,d		;5472
	jr atacada_llega		;5474
atacada_rey:		; El rey, solo a un paso
	ld a,d			;5476
	and 00fh		;5477   ; el nibble bajo
	cp 001h		;5479   ; pegada?
	jr nz,atacada_diagonal		;547b   ; Por la diagonal, el alfil y el peon
	ld a,e			;547d
	cp 006h		;547e   ; es el rey
	jr z,atacada_llega		;5480   ; Llega
atacada_diagonal:		; Por la diagonal, el alfil y el peon
	ld a,b			;5482
	cp 00dh		;5483   ; diagonal?
	jr c,atacada_recta		;5485   ; Por la recta, la torre
	ld a,e			;5487
	cp 003h		;5488   ; alfil
	jr z,atacada_llega		;548a   ; Llega
	ld a,d			;548c
	and 00fh		;548d   ; el nibble bajo
	cp 001h		;548f   ; el peon, pegado
	jr nz,atacada_otra		;5491   ; La direccion siguiente
	cp e			;5493   ; es un peon?
	jr nz,atacada_otra		;5494   ; La direccion siguiente
	ld a,(0c5e1h)		;5496   ; lo que hay en la otra casilla
	bit 7,a		;5499   ; negro?
	jr z,atacada_peon_blanco		;549b   ; Y el negro, desde arriba
	ld a,b			;549d
	cp 00fh		;549e   ; el peon blanco ataca desde abajo
	jr c,atacada_otra		;54a0   ; La direccion siguiente
	jr atacada_llega		;54a2
atacada_peon_blanco:		; Y el negro, desde arriba
	ld a,b			;54a4
	cp 00fh		;54a5
	jr nc,atacada_otra		;54a7   ; La direccion siguiente
	jr atacada_llega		;54a9
atacada_recta:		; Por la recta, la torre
	ld a,e			;54ab
	cp 004h		;54ac   ; torre
	jr nz,atacada_otra		;54ae   ; La direccion siguiente
	jr atacada_llega		;54b0
atacada_caballo:		; De salto, el caballo
	ld a,e			;54b2
	cp 002h		;54b3   ; caballo
	jr nz,atacada_otra		;54b5   ; La direccion siguiente
atacada_llega:		; Llega: si es contraria, la casilla esta atacada
	bit 5,d		;54b7   ; era contraria?
	jr z,atacada_detras		;54b9   ; Si es propia, mira que hay detras
	ld a,001h		;54bb
	jp atacada_fin		;54bd   ; Devuelve A
atacada_detras:		; Si es propia, mira que hay detras; no cambia el resultado
	ld a,(0c60ch)		;54c0   ; tipo de la otra
	cp 006h		;54c3   ; el rey tapa
	jp z,atacada_otra		;54c5   ; La direccion siguiente
	cp 002h		;54c8   ; y el caballo
	jp z,atacada_otra		;54ca   ; La direccion siguiente
	jp atacada_paso		;54cd   ; Un paso mas
jugadas_de_pieza:		; Las jugadas de la pieza que hay en C602
	xor (hl)			;54d0   ; recupera la pieza
	and 087h		;54d1
	cp 081h		;54d3   ; peon negro?
	jr nz,jugadas_tipo		;54d5   ; Busca sus direcciones
	dec a			;54d7   ; es el tipo 0: camina al reves
jugadas_tipo:		; Busca sus direcciones
	and 007h		;54d8   ; solo la pieza, sin color ni marcas
	ld (0c60ah),a		;54da   ; tipo de pieza
	ld iy,(0c60ah)		;54dd   ; tipo de pieza
	ld b,(iy-060h)		;54e1   ; cuantas tiene
	ld a,(iy-067h)		;54e4   ; donde empiezan
	ld (0c614h),a		;54e7   ; por que direccion va
	ld iy,(0c614h)		;54ea   ; por que direccion va
jugadas_direccion:		; Una direccion
	ld c,(iy-07fh)		;54ee   ; cuanto suma
	ld a,(0c602h)		;54f1   ; desde su casilla
	ld (0c604h),a		;54f4   ; casilla de destino
jugadas_paso:		; Un paso en esa direccion
	call mira_paso		;54f7   ; Suma C al destino C604 y dice que hay
	cp 002h		;54fa   ; propia o borde: por aqui no se sigue
	jr nc,jugadas_otra		;54fc   ; La direccion siguiente
	and a			;54fe   ; Z, vacia; NZ, hay una contraria
	ex af,af'			;54ff
	ld a,(0c60ah)		;5500   ; tipo de pieza
	cp 002h		;5503   ; es un peon?
	jr c,jugadas_peon		;5505   ; Los peones
	call apunta_jugada		;5507   ; apunta la jugada
	ex af,af'			;550a
	jr nz,jugadas_otra		;550b   ; ha comido: no sigue
	ld a,(0c60ah)		;550d   ; tipo de pieza
	cp 006h		;5510   ; el rey, un paso
	jr z,jugadas_otra		;5512   ; La direccion siguiente
	cp 003h		;5514   ; alfil, torre y dama siguen; el caballo no
	jr nc,jugadas_paso		;5516   ; Un paso en esa direccion
jugadas_otra:		; La direccion siguiente; al acabar, el rey mira los enroques
	inc iy		;5518
	djnz jugadas_direccion		;551a
	ld a,(0c60ah)		;551c   ; tipo de pieza
	cp 006h		;551f
	call z,enroques		;5521   ; Los dos enroques del rey
	ret			;5524
jugadas_peon:		; Los peones: avanzar uno, avanzar dos, comer a un lado y al otro
	ld a,b			;5525
	cp 003h		;5526   ; comer?
	jr c,jugadas_peon_come		;5528   ; Comer
	jr z,jugadas_peon_salto		;552a   ; el salto de dos, ya mirado
	ex af,af'			;552c
	jr nz,jugadas_otra		;552d   ; tapado
	ld a,(0c604h)		;552f   ; casilla de destino
	cp 05bh		;5532   ; llega a la octava?
	jr nc,jugadas_corona		;5534   ; Bit 5
	cp 01dh		;5536   ; o a la primera
	jr nc,jugadas_peon_dos		;5538   ; Si no se ha movido, tambien dos casillas
jugadas_corona:		; Bit 5: corona
	ld hl,0c5e1h		;553a   ; lo que hay en la otra casilla
	set 5,(hl)		;553d
jugadas_peon_dos:		; Si no se ha movido, tambien dos casillas
	call apunta_jugada		;553f   ; apunta el paso
	inc iy		;5542
	dec b			;5544
	ld hl,0c5e0h		;5545   ; la pieza que se mira
	bit 3,(hl)		;5548   ; ya se ha movido?
	jr z,jugadas_paso		;554a   ; no: prueba la siguiente
	jp jugadas_otra		;554c   ; La direccion siguiente
jugadas_peon_salto:		; El segundo paso
	ex af,af'			;554f
	jr nz,jugadas_otra		;5550   ; La direccion siguiente
jugadas_peon_apunta:		; Apunta la jugada
	call apunta_jugada		;5552   ; Anade una jugada a la lista
	jp jugadas_otra		;5555   ; La direccion siguiente
jugadas_peon_come:		; Comer: hace falta una contraria
	ex af,af'			;5558
	jr z,jugadas_peon_al_paso		;5559   ; vacia: mira si se puede comer al paso
	ld a,(0c604h)		;555b   ; casilla de destino
	cp 05bh		;555e
	jr nc,jugadas_peon_come_corona		;5560   ; Come y corona
	cp 01dh		;5562
	jr nc,jugadas_peon_apunta		;5564   ; Apunta la jugada
jugadas_peon_come_corona:		; Come y corona
	ld hl,0c5e1h		;5566   ; lo que hay en la otra casilla
	set 5,(hl)		;5569
	jr jugadas_peon_apunta		;556b
jugadas_peon_al_paso:		; Mira la captura al paso
	call al_paso		;556d   ; Apunta la captura al paso, si la ultima jugada fue un peon que dio dos pasos al lado
	jp jugadas_otra		;5570   ; La direccion siguiente
al_paso:		; Apunta la captura al paso, si la ultima jugada fue un peon que dio dos pasos al lado
	ld a,(0c602h)		;5573   ; casilla de origen
	ld hl,0c5e0h		;5576   ; la pieza que se mira
	bit 7,(hl)		;5579
	jr z,al_paso_mira		;557b   ; Solo desde la quinta fila
	add a,00ah		;557d   ; las negras, una fila mas abajo
al_paso_mira:		; Solo desde la quinta fila (la cuarta, las negras)
	cp 03dh		;557f   ; casilla 61
	ret c			;5581
	cp 045h		;5582   ; casilla 69
	ret nc			;5584
	ld ix,(0c61ah)		;5585   ; la ultima jugada
	bit 4,(ix+004h)		;5589   ; era la primera vez que se movia esa pieza?
	ret z			;558d
	ld a,(ix+003h)		;558e   ; destino
	ld (0c608h),a		;5591   ; donde ha quedado
	ld ix,(0c608h)		;5594   ; otra casilla
	ld a,(ix-04bh)		;5598   ; lo que hay en esa casilla
	ld (0c5e2h),a		;559b   ; el peon comido al paso
	and 007h		;559e   ; solo la pieza, sin color ni marcas
	cp 001h		;55a0   ; un peon?
	ret nz			;55a2
	ld a,(0c608h)		;55a3   ; otra casilla
	ld hl,0c604h		;55a6   ; casilla de destino
	sub (hl)			;55a9
	jp p,al_paso_apunta		;55aa   ; Justo detras del destino
	neg		;55ad   ; cambia el signo
al_paso_apunta:		; Justo detras del destino: la apunta en dos mitades
	cp 00ah		;55af   ; detras mismo?
	ret nz			;55b1
	ld hl,0c5e1h		;55b2   ; lo que hay en la otra casilla
	set 6,(hl)		;55b5   ; bit 6: jugada doble
	call apunta_jugada		;55b7   ; el peon que come
	ld a,(0c602h)		;55ba   ; casilla de origen
	ld (0c606h),a		;55bd   ; casilla que se mira
	ld a,(0c608h)		;55c0   ; otra casilla
	ld (0c602h),a		;55c3   ; casilla de origen
	ld (0c604h),a		;55c6   ; casilla de destino
	ld a,(0c5e2h)		;55c9   ; el peon comido al paso
	ld (0c5e1h),a		;55cc   ; lo que hay en la otra casilla
	call apunta_jugada		;55cf   ; y el comido, que se quita
	ld a,(0c606h)		;55d2   ; casilla que se mira
	ld (0c602h),a		;55d5   ; casilla de origen
borra_enlace:		; La segunda mitad no cuenta como jugada: corta su enlace
	ld hl,(0c620h)		;55d8   ; el ultimo enlace
	ld de,0fffah		;55db
	add hl,de			;55de
	ld (0c620h),hl		;55df   ; el ultimo enlace
	ld (hl),000h		;55e2
	inc hl			;55e4
	ld (hl),000h		;55e5
	ret			;55e7
mira_paso:		; Suma C al destino C604 y dice que hay: 0 vacia, 1 contraria, 2 propia, 3 borde
	ld hl,0c604h		;55e8   ; casilla de destino
	ld a,(hl)			;55eb
	add a,c			;55ec
	ld (hl),a			;55ed
	ld ix,(0c604h)		;55ee   ; casilla de destino
	ld a,(ix-04bh)		;55f2   ; lo que hay en esa casilla
	cp 0ffh		;55f5   ; fuera del tablero
	jr z,L_5613		;55f7
	ld (0c5e1h),a		;55f9   ; lo que hay
	and 007h		;55fc   ; la pieza, sin color
	ld (0c60ch),a		;55fe   ; tipo de la otra
	ret z			;5601   ; vacia
	ld a,(0c5e1h)		;5602   ; lo que hay en la otra casilla
	ld hl,0c5e0h		;5605   ; la pieza que se mira
	xor (hl)			;5608   ; del mismo color?
	bit 7,a		;5609   ; bit 7: negra?
	jr z,L_5610		;560b
	ld a,001h		;560d
	ret			;560f
L_5610:
	ld a,002h		;5610
	ret			;5612
L_5613:
	ld a,003h		;5613
	ret			;5615
enroques:		; Los dos enroques del rey
	ld a,(0c5e0h)		;5616   ; la pieza que se mira
	bit 3,a		;5619   ; el rey se ha movido
	ret nz			;561b
	ld a,(0c5e7h)		;561c   ; esta en jaque
	and a			;561f   ; cero?
	ret nz			;5620
	ld bc,0ff03h		;5621   ; el corto: la torre, tres casillas a la derecha
enroque:		; Prueba un enroque
	ld a,(0c602h)		;5624   ; casilla de origen
	add a,c			;5627   ; la casilla de la torre
	ld c,a			;5628
	ld (0c606h),a		;5629   ; casilla que se mira
	ld ix,(0c606h)		;562c   ; casilla que se mira
	ld a,(ix-04bh)		;5630   ; lo que hay en esa casilla
	and 07fh		;5633
	cp 004h		;5635   ; una torre sin mover?
	jr nz,enroque_otro		;5637   ; Y despues el largo
	ld a,c			;5639
	jr enroque_apunta		;563a
enroque_camino:		; Todas las casillas entre los dos, vacias y sin atacar
	ld ix,(0c606h)		;563c   ; casilla que se mira
	ld a,(ix-04bh)		;5640   ; lo que hay en esa casilla
	and a			;5643   ; vacia?
	jr nz,enroque_otro		;5644   ; Y despues el largo
	ld a,(0c606h)		;5646   ; casilla que se mira
	cp 016h		;5649   ; b1 y b8 pueden estar atacadas
	jr z,enroque_apunta		;564b   ; Acerca la casilla al rey
	cp 05ch		;564d
	jr z,enroque_apunta		;564f   ; Acerca la casilla al rey
	call atacada		;5651   ; atacada?
	and a			;5654   ; cero?
	jr nz,enroque_otro		;5655   ; Y despues el largo
	ld a,(0c606h)		;5657   ; casilla que se mira
enroque_apunta:		; Acerca la casilla al rey; al llegar, lo apunta
	add a,b			;565a
	ld (0c606h),a		;565b   ; casilla que se mira
	ld hl,0c602h		;565e   ; casilla de origen
	cp (hl)			;5661   ; ha llegado al rey?
	jr nz,enroque_camino		;5662   ; Todas las casillas entre los dos, vacias y sin atacar
	sub b			;5664
	sub b			;5665   ; el rey, dos casillas
	ld (0c604h),a		;5666   ; casilla de destino
	ld hl,0c5e1h		;5669   ; lo que hay en la otra casilla
	ld (hl),040h		;566c   ; jugada doble
	call apunta_jugada		;566e   ; el rey
	ld hl,0c602h		;5671   ; casilla de origen
	ld a,(hl)			;5674
	ld (hl),c			;5675
	sub b			;5676
	ld (0c604h),a		;5677   ; la torre, al otro lado
	xor a			;567a
	ld (0c5e1h),a		;567b   ; lo que hay en la otra casilla
	call apunta_jugada		;567e   ; la torre
	call borra_enlace		;5681   ; La segunda mitad no cuenta como jugada
	ld a,(0c606h)		;5684   ; casilla que se mira
	ld (0c602h),a		;5687   ; casilla de origen
enroque_otro:		; Y despues el largo
	ld a,b			;568a
	cp 001h		;568b   ; ya se han probado los dos?
	ret z			;568d
	ld bc,001fch		;568e   ; el largo: la torre, cuatro a la izquierda
	jp enroque		;5691   ; Prueba un enroque
apunta_jugada:		; Anade una jugada a la lista: enlace, origen, destino, marcas y valor
	ld de,(0c622h)		;5694   ; el sitio libre
	ld hl,0d62ch		;5698   ; tope de la memoria de jugadas
	and a			;569b
	sbc hl,de		;569c
	jr c,apunta_jugada_llena		;569e   ; no cabe: se pierde
	ld hl,(0c620h)		;56a0   ; el ultimo enlace
	ld (0c620h),de		;56a3   ; el eslabon siguiente
	ld (hl),e			;56a7
	inc hl			;56a8
	ld (hl),d			;56a9
	ld hl,0c5e0h		;56aa   ; la pieza que se mira
	bit 3,(hl)		;56ad   ; se habia movido?
	jr nz,apunta_jugada_datos		;56af   ; Los seis bytes
	ld hl,0c5e1h		;56b1   ; lo que hay en la otra casilla
	set 4,(hl)		;56b4   ; es su primera vez
apunta_jugada_datos:		; Los seis bytes
	ex de,hl			;56b6
	ld (hl),000h		;56b7   ; sin siguiente
	inc hl			;56b9
	ld (hl),000h		;56ba
	inc hl			;56bc
	ld a,(0c602h)		;56bd   ; origen
	ld (hl),a			;56c0
	inc hl			;56c1
	ld a,(0c604h)		;56c2   ; destino
	ld (hl),a			;56c5
	inc hl			;56c6
	ld a,(0c5e1h)		;56c7   ; lo comido y las marcas
	ld (hl),a			;56ca
	inc hl			;56cb
	ld (hl),000h		;56cc   ; el valor, por calcular
	inc hl			;56ce
	ld (0c622h),hl		;56cf   ; el sitio libre
	ret			;56d2
apunta_jugada_llena:		; Sin sitio: corta la lista
	ld (hl),000h		;56d3
	inc hl			;56d5
	ld (hl),000h		;56d6
	dec hl			;56d8
	ret			;56d9

; ----------------------------------------------------------------------
; De casilla a letras y al reves
; ----------------------------------------------------------------------
casilla_a_letras:		; Casilla D a letras: L = columna, H = fila
	ld a,d			;56da
	and 07fh		;56db   ; sin marcas
	ld d,a			;56dd
	sub a			;56de
	ld e,00ah		;56df   ; diez por fila
	call divide		;56e1   ; D = D / E y A = resto
	dec d			;56e4
	add a,060h		;56e5   ; 'a' es el 61h
	ld l,a			;56e7
	ld a,d			;56e8
	add a,030h		;56e9   ; '1' es el 31h
	ld h,a			;56eb
	ret			;56ec
divide:		; D = D / E y A = resto
	push bc			;56ed
	xor a			;56ee
	ld b,008h		;56ef
divide_bit:		; Ocho bits
	sla d		;56f1
	rla			;56f3
	sub e			;56f4
	jp m,divide_no		;56f5   ; No cabe
divide_cabe:		; Cabe
	inc d			;56f8
	jr divide_sigue		;56f9
divide_no:		; No cabe
	add a,e			;56fb
divide_sigue:		; Bit siguiente
	djnz divide_bit		;56fc
	pop bc			;56fe
	ret			;56ff
letras_a_casilla:		; Fila L y columna H, en letras, a casilla; B = A si esta fuera
	ld a,l			;5700
	sub 030h		;5701   ; la fila
	cp 001h		;5703
	jp m,letras_mal		;5705   ; Fuera del tablero
	ld (0c5fdh),a		;5708   ; la fila
	cp 009h		;570b   ; del 1 al 8
	jr nc,letras_mal		;570d   ; Fuera del tablero
	inc a			;570f
	ld d,a			;5710
	ld e,00ah		;5711   ; por 10
	call multiplica_corta		;5713   ; A = D x E, en ocho bits
	ld a,h			;5716
	sub 060h		;5717   ; la columna
	cp 001h		;5719
	jp m,letras_mal		;571b   ; Fuera del tablero
	cp 009h		;571e   ; de la a a la h
	jr nc,letras_mal		;5720   ; Fuera del tablero
	add a,d			;5722
	ld b,000h		;5723
	ret			;5725
letras_mal:		; Fuera del tablero
	ld b,a			;5726
	ret			;5727
multiplica_corta:		; A = D x E, en ocho bits
	push bc			;5728
	xor a			;5729
	ld b,008h		;572a
multiplica_corta_bit:		; Un bit
	bit 0,d		;572c
	jr z,multiplica_corta_sigue		;572e   ; El siguiente
	add a,e			;5730
multiplica_corta_sigue:		; El siguiente
	sra a		;5731
	rr d		;5733
	djnz multiplica_corta_bit		;5735
	pop bc			;5737
	ret			;5738

; ----------------------------------------------------------------------
; DATOS texto_enroque_corto: «o-o» con su posicion: nadie lo escribe
;   0x5739..0x5741  (8 bytes)
DATA_texto_enroque_corto:
	defb 075h,002h,06fh,02dh,06fh,020h,020h,02eh	; 5739  u.o-o  .

; ----------------------------------------------------------------------
; DATOS texto_enroque_largo: «o-o-o», idem: el registro apunta el enroque como
;   la jugada del rey, e1-g1
;   0x5741..0x5749  (8 bytes)
DATA_texto_enroque_largo:
	defb 075h,002h,06fh,02dh,06fh,02dh,06fh,02eh	; 5741  u.o-o-o.

; ----------------------------------------------------------------------
; DATOS relojes_a_cero: Resto de una plantilla: dos casillas en blanco y
;   «0-00-00»
;   0x5749..0x5754  (11 bytes)
DATA_relojes_a_cero:
	defb 060h,030h,060h,030h,030h,02dh,030h,030h,02dh,030h,030h	; 5749  `0`00-00-00

; ----------------------------------------------------------------------
; DATOS topes_reloj: Lo que sigue a la ultima cifra de segundos, minutos y
;   horas, de derecha a izquierda (4BCF)
;   0x5754..0x575b  (7 bytes)
DATA_topes_reloj:
	defb 03ah,036h,02dh,03ah,036h,02dh,03ah	; 5754

; ======================================================================
; CODIGO 0x575b..0x581a  (191 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Fundidos: la paleta sube un punto por vuelta hasta la que se pide
; ----------------------------------------------------------------------
sube_paleta:		; De negro a la paleta HL en siete pasos
	ex de,hl			;575b
	ld b,020h		;575c   ; 32 bytes
	ld hl,0c043h		;575e   ; la paleta que se ve
sube_paleta_cero:		; Empieza en negro
	ld (hl),000h		;5761
	inc hl			;5763
	djnz sube_paleta_cero		;5764
	ex de,hl			;5766
	ld de,0c043h		;5767   ; la paleta que se ve; en el banco 7, direccion de paso
	ld b,007h		;576a   ; siete pasos
sube_paleta_paso:		; Los 16 colores, un paso cada uno
	ld a,b			;576c
	rlca			;576d
	rlca			;576e
	rlca			;576f
	rlca			;5770   ; al nibble alto
	ld (0c042h),a		;5771   ; el paso, en el nibble alto
	push hl			;5774
	push de			;5775
	ld c,000h		;5776   ; color 0
sube_paleta_azul:		; Sube el azul si le toca ya
	ld a,(hl)			;5778
	and 00fh		;5779   ; el nibble bajo
	cp b			;577b
	jr c,sube_paleta_rojo		;577c   ; Sube el rojo
	ld a,(de)			;577e
	inc a			;577f
	ld (de),a			;5780
sube_paleta_rojo:		; Sube el rojo
	ld a,(hl)			;5781
	and 0f0h		;5782   ; el nibble alto
	push hl			;5784
	ld hl,0c042h		;5785   ; el paso del fundido
	cp (hl)			;5788
	pop hl			;5789
	jr c,sube_paleta_verde		;578a   ; Sube el verde
	ld a,(de)			;578c
	add a,010h		;578d
	ld (de),a			;578f
sube_paleta_verde:		; Sube el verde
	ld a,(de)			;5790
	ld (0c063h),a		;5791   ; rojo y azul listos
	inc de			;5794
	inc hl			;5795
	ld a,(hl)			;5796
	cp b			;5797
	jr c,sube_paleta_pon		;5798   ; Lo manda al VDP
	ld a,(de)			;579a
	inc a			;579b
	ld (de),a			;579c
sube_paleta_pon:		; Lo manda al VDP
	ld a,(de)			;579d
	push hl			;579e
	push de			;579f
	ld e,a			;57a0
	ld a,(0c063h)		;57a1   ; rojo y azul del color
	ld d,c			;57a4
	ld ix,0014dh		;57a5   ; SETPLT
	call 0015fh		;57a9   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	pop de			;57ac
	pop hl			;57ad
	push bc			;57ae
	ld bc,00300h		;57af   ; 768 vueltas de espera
sube_paleta_espera:		; Espera entre color y color
	dec bc			;57b2
	ld a,b			;57b3
	or c			;57b4   ; BC es cero?
	jr nz,sube_paleta_espera		;57b5   ; Espera entre color y color
	pop bc			;57b7
	inc de			;57b8
	inc hl			;57b9
	inc c			;57ba
	ld a,c			;57bb
	cp 010h		;57bc
	jr nz,sube_paleta_azul		;57be   ; Sube el azul si le toca ya
	pop de			;57c0
	pop hl			;57c1
	dec b			;57c2
	jr nz,sube_paleta_paso		;57c3   ; Los 16 colores, un paso cada uno
	ret			;57c5
sin_uso_baja_paleta:		; El fundido contrario, a negro. En este banco nadie lo llama; el que corre es b07:6A6C
	push hl			;57c6
	ld de,0c043h		;57c7   ; la paleta que se ve; en el banco 7, direccion de paso
	ld bc,00020h		;57ca   ; parte de la paleta que se pide
	ldir		;57cd   ; los copia
	pop hl			;57cf
	ld de,0c043h		;57d0   ; la paleta que se ve; en el banco 7, direccion de paso
	ld b,007h		;57d3   ; siete pasos
sin_uso_baja_paso:		; Un paso
	ld c,000h		;57d5
	push de			;57d7
sin_uso_baja_color:		; Azul
	ld a,(de)			;57d8
	and 00fh		;57d9   ; el nibble bajo
	or a			;57db   ; cero?
	jr z,sin_uso_baja_rojo		;57dc   ; Rojo
	ld a,(de)			;57de
	dec a			;57df
	ld (de),a			;57e0
sin_uso_baja_rojo:		; Rojo
	ld a,(de)			;57e1
	and 0f0h		;57e2   ; el nibble alto
	or a			;57e4   ; cero?
	jr z,sin_uso_baja_verde		;57e5   ; Verde
	ld a,(de)			;57e7
	sub 010h		;57e8
	ld (de),a			;57ea
sin_uso_baja_verde:		; Verde
	ld a,(de)			;57eb
	ld (0c063h),a		;57ec   ; rojo y azul del color
	inc de			;57ef
	ld a,(de)			;57f0
	or a			;57f1   ; cero?
	jr z,sin_uso_baja_pon		;57f2   ; Lo manda al VDP
	dec a			;57f4
	ld (de),a			;57f5
sin_uso_baja_pon:		; Lo manda al VDP
	push de			;57f6
	ld e,a			;57f7
	ld a,(0c063h)		;57f8   ; rojo y azul del color
	ld d,c			;57fb
	ld ix,0014dh		;57fc   ; SETPLT de la SUB-ROM
	call 0015fh		;5800   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	pop de			;5803
	push bc			;5804
	ld bc,00300h		;5805
sin_uso_baja_espera:		; Espera
	dec bc			;5808
	ld a,b			;5809
	or c			;580a   ; BC es cero?
	jr nz,sin_uso_baja_espera		;580b   ; Espera
	pop bc			;580d
	inc de			;580e
	inc c			;580f
	ld a,c			;5810
	cp 010h		;5811
	jr nz,sin_uso_baja_color		;5813   ; Azul
	pop de			;5815
	dec b			;5816
	jr nz,sin_uso_baja_paso		;5817   ; Un paso
	ret			;5819

; ----------------------------------------------------------------------
; DATOS paletas_partida: Las paletas de los tres tableros, NORMAL, BATTLE y
;   RPG: 16 colores de dos bytes, 0RRR0BBB y 00000GGG
;   0x581a..0x587a  (96 bytes)
DATA_paletas_partida:
	defb 000h,000h,011h,001h,022h,002h,033h,003h,044h,004h,055h,005h,066h,006h,077h,007h,012h,001h,013h,002h,043h,003h,034h,003h,045h,004h,057h,004h,065h,005h,076h,006h	; 581a  ....".3.D.U.f.w.....C.4.E.W.e.v.
	defb 000h,000h,010h,001h,021h,002h,032h,003h,043h,004h,054h,005h,074h,002h,076h,004h,011h,001h,022h,002h,033h,003h,044h,004h,056h,005h,012h,001h,023h,002h,034h,003h	; 583a  ....!.2.C.T.t.v...".3.D.V...#.4.
	defb 000h,000h,011h,001h,022h,002h,033h,003h,044h,004h,012h,001h,023h,002h,045h,002h,056h,003h,020h,001h,031h,002h,042h,003h,000h,001h,011h,002h,022h,003h,042h,001h	; 585a  ....".3.D...#.E.V. .1.B.....".B.

; ======================================================================
; CODIGO 0x587a..0x59be  (324 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La puerta al banco 7: 12 bytes que corren en RAM porque el banco 0 desaparece de 0x4000
; ----------------------------------------------------------------------
salta_al_banco7:		; Pone la RAM en 0x8000, copia alli la puerta y salta con el destino en HL
	push hl			;587a
	ld a,(0c001h)		;587b   ; la ranura de la RAM
	ld h,080h		;587e
	call 00024h		;5880   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	ei			;5883
	ld hl,puerta_banco7		;5884   ; la puerta
	ld de,08000h		;5887
	ld bc,0000ch		;588a   ; 12 bytes
	ldir		;588d   ; los copia
	pop hl			;588f
	jp 08000h		;5890   ; ya en RAM
puerta_banco7:		; Suelta el gancho, pone el banco 7 en 0x4000 y salta a HL. Corre en 0x8000
	push hl			;5893
	call quita_gancho		;5894   ; Devuelve el gancho de la BIOS
	di			;5897
	ld a,007h		;5898
	ld (06000h),a		;589a   ; registro del mapper para 0x4000: aqui el banco 0 desaparece
	pop hl			;589d
	jp (hl)			;589e   ; ya es el banco 7

; ----------------------------------------------------------------------
; El menu de la partida: seis iconos hechos con sprites
; ----------------------------------------------------------------------
menu_partida:		; Saca los iconos y espera a que se elija uno
	ld a,(0dbc9h)		;589f   ; 0FFh: se ve el registro
	or a			;58a2   ; cero?
	jp nz,registro		;58a3   ; con el registro a la vista, SELECT solo lo cierra
	ld de,03ce4h		;58a6   ; Y = 60, X = 228
	ld b,030h		;58a9   ; dibujo
	ld a,(0c03bh)		;58ab   ; color de los letreros; en el banco 7, opcion o cuenta
	ld c,a			;58ae
	ld a,001h		;58af   ; sprite 1
	call pon_sprite		;58b1   ; icono 1
	ld de,050e4h		;58b4   ; 20 lineas mas abajo
	ld b,028h		;58b7   ; dibujo 40
	ld a,(0c03bh)		;58b9   ; color de los letreros; en el banco 7, opcion o cuenta
	ld c,a			;58bc
	ld a,002h		;58bd   ; sprite 2
	call pon_sprite		;58bf   ; icono 2
	ld de,064e4h		;58c2   ; Y, X = 100, 228
	ld b,02ch		;58c5   ; dibujo 44
	ld a,(0c03bh)		;58c7   ; color de los letreros; en el banco 7, opcion o cuenta
	ld c,a			;58ca
	ld a,003h		;58cb   ; sprite 3
	call pon_sprite		;58cd   ; icono 3
	ld a,(0c3fch)		;58d0   ; contra otro jugador...
	or a			;58d3   ; cero?
	jr nz,menu_partida_dos		;58d4   ; ...no salen los tres ultimos
	ld de,078e4h		;58d6   ; Y, X = 120, 228
	ld b,038h		;58d9   ; dibujo 56
	ld a,(0c03bh)		;58db   ; color de los letreros; en el banco 7, opcion o cuenta
	ld c,a			;58de
	ld a,004h		;58df   ; sprite 4
	call pon_sprite		;58e1   ; icono 4
	ld de,08ce4h		;58e4   ; Y, X = 140, 228
	ld b,034h		;58e7   ; dibujo 52
	ld a,(0c03bh)		;58e9   ; color de los letreros; en el banco 7, opcion o cuenta
	ld c,a			;58ec
	ld a,005h		;58ed   ; sprite 5
	call pon_sprite		;58ef   ; icono 5
	ld de,0a0e4h		;58f2   ; Y, X = 160, 228
	ld b,040h		;58f5   ; dibujo 64
	ld a,(0c03bh)		;58f7   ; color de los letreros; en el banco 7, opcion o cuenta
	ld c,a			;58fa
	ld a,006h		;58fb   ; sprite 6
	call pon_sprite		;58fd   ; icono 6
	ld a,005h		;5900   ; la ultima opcion
	jr menu_partida_nivel		;5902
menu_partida_dos:		; Contra otro jugador, solo tres
	ld a,002h		;5904
menu_partida_nivel:		; Escribe el nivel debajo
	ld (0c065h),a		;5906   ; la ultima opcion
	ld a,(0c3fdh)		;5909   ; el nivel, de 0 a 9
	cp 009h		;590c   ; el maximo?
	ld hl,059beh		;590e   ; «LEVEL MAXIMUM»
	jr z,L_5916		;5911
	ld hl,0dbeah		;5913   ; «Level n»
L_5916:
	call escribe		;5916   ; Escribe en la VRAM el texto HL
menu_partida_suelta:		; Espera a que se suelte SELECT
	ld a,(0c037h)		;5919   ; fila 7 del teclado
	bit 6,a		;591c   ; bit 6: casilla oscura?
	jr z,menu_partida_suelta		;591e   ; Espera a que se suelte SELECT
	jr menu_partida_dedo		;5920
menu_partida_mira:		; Mueve el dedo con arriba y abajo
	call espera_cuadro		;5922   ; Espera a la interrupcion siguiente
	ld a,(0c037h)		;5925   ; fila 7 del teclado
	bit 6,a		;5928   ; bit 6: casilla oscura?
	jp z,menu_partida_cierra		;592a   ; SELECT otra vez: lo cierra
	ld a,(0c3ffh)		;592d   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	push af			;5930
	ld a,001h		;5931
	ld (0c3ffh),a		;5933   ; como en los tableros de color: un paso por pulsacion
	call lee_mando		;5936   ; Deja en C00C el mando del jugador
	pop af			;5939
	ld (0c3ffh),a		;593a   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	ld a,(0c00ch)		;593d   ; lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado
	bit 4,a		;5940   ; elegido?
	jr z,menu_partida_elige		;5942   ; A la rutina de cada opcion
	bit 1,a		;5944   ; abajo?
	jr z,menu_partida_baja		;5946   ; Una mas abajo
	bit 0,a		;5948   ; arriba?
	jr nz,menu_partida_mira		;594a   ; Mueve el dedo con arriba y abajo
	ld a,(0c064h)		;594c   ; la opcion del menu
	or a			;594f   ; cero?
	jr z,menu_partida_da_vuelta		;5950   ; De la primera a la ultima
	dec a			;5952
	jr menu_partida_pon		;5953
menu_partida_da_vuelta:		; De la primera a la ultima
	ld a,(0c065h)		;5955   ; la ultima opcion
	jr menu_partida_pon		;5958
menu_partida_primera:		; De la ultima a la primera
	xor a			;595a
	jr menu_partida_pon		;595b
menu_partida_baja:		; Una mas abajo
	ld a,(0c064h)		;595d   ; la opcion del menu
	push hl			;5960
	ld hl,0c065h		;5961   ; la ultima opcion
	cp (hl)			;5964
	pop hl			;5965
	jr z,menu_partida_primera		;5966   ; De la ultima a la primera
	inc a			;5968
menu_partida_pon:		; Guarda la opcion
	ld (0c064h),a		;5969   ; la opcion del menu
menu_partida_dedo:		; Pone el dedo en Y = 60 + 20 x opcion
	ld a,(0c064h)		;596c   ; la opcion del menu
	add a,a			;596f   ; dos bytes por entrada
	ld b,a			;5970
	add a,a			;5971
	add a,a			;5972
	add a,b			;5973
	add a,a			;5974   ; por 10
	add a,03ch		;5975
	ld d,a			;5977
	ld e,0d2h		;5978
	ld a,(0c03bh)		;597a   ; color de los letreros; en el banco 7, opcion o cuenta
	ld c,a			;597d
	ld b,03ch		;597e   ; el dedo
	ld a,000h		;5980   ; sprite 0
	call pon_sprite		;5982   ; Sprite A en Y = D, X = E, con el dibujo B y el color C
	jr menu_partida_mira		;5985
menu_partida_elige:		; A la rutina de cada opcion
	ld hl,059ceh		;5987   ; borra el letrero
	call escribe		;598a   ; Escribe en la VRAM el texto HL
	call esconde_sprites		;598d   ; y los sprites
	ld a,(0c064h)		;5990   ; la opcion del menu
	or a			;5993   ; cero?
	jp z,otra_partida		;5994   ; 0: empezar otra
	dec a			;5997
	jp z,repeticion		;5998   ; 1: repetir la partida
	dec a			;599b
	jp z,registro		;599c   ; 2: el registro de jugadas
	dec a			;599f
	jp z,juega_por_ti		;59a0   ; 3: que mueva el ordenador
	dec a			;59a3
	jp z,cambia_lados		;59a4   ; 4: cambiar de lado
	ld hl,05403h		;59a7   ; 5: rendirse
	jp salta_al_banco7		;59aa   ; Pone la RAM en 0x8000, copia alli la puerta y salta con el destino en HL
menu_partida_cierra:		; Sin elegir nada
	ld hl,059ceh		;59ad   ; «»
	call escribe		;59b0   ; Escribe en la VRAM el texto HL
	call esconde_sprites		;59b3   ; Y = 0D8h en el primero
menu_partida_cierra_espera:		; Espera a que se suelte SELECT
	ld a,(0c037h)		;59b6   ; fila 7 del teclado
	bit 6,a		;59b9   ; bit 6: casilla oscura?
	jr z,menu_partida_cierra_espera		;59bb   ; Espera a que se suelte SELECT
	ret			;59bd

; ----------------------------------------------------------------------
; DATOS texto_nivel_max: «LEVEL MAXIMUM»
;   0x59be..0x59ce  (16 bytes)
DATA_texto_nivel_max:
	defb 026h,064h,04ch,045h,056h,045h,04ch,020h,04dh,041h,058h,049h,04dh,055h,04dh,000h	; 59be  &dLEVEL MAXIMUM.

; ----------------------------------------------------------------------
; DATOS texto_nivel_vacio: Trece espacios: lo borra
;   0x59ce..0x59de  (16 bytes)
DATA_texto_nivel_vacio:
	defb 026h,064h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 59ce  &d             .

; ======================================================================
; CODIGO 0x59de..0x5a7b  (157 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La impresora: F5 en el registro saca la pagina entera como dibujo de puntos
; ----------------------------------------------------------------------
imprime:		; Vuelca 212 lineas de cuatro en cuatro, con ordenes ESC de impresora MSX
	ld de,05a7bh		;59de   ; ESC T12: renglones de 12/144 de pulgada
	call imprime_texto		;59e1   ; Manda a la impresora hasta un cero
	ld de,05a88h		;59e4   ; margen
	call imprime_texto		;59e7   ; Manda a la impresora hasta un cero
	ld hl,00000h		;59ea
	ld e,034h		;59ed   ; 52 tiras de 4 lineas
imprime_tira:		; Una tira de cuatro lineas
	push de			;59ef
	ld a,e			;59f0
	srl a		;59f1   ; par o impar
	jr c,imprime_tira_ya		;59f3   ; ESC S0512
	sub 014h		;59f5
	cp 002h		;59f7
	jr nc,imprime_tira_ya		;59f9   ; ESC S0512
	ld de,05a88h		;59fb
	call imprime_texto		;59fe   ; Manda a la impresora hasta un cero
imprime_tira_ya:		; ESC S0512: 512 columnas de puntos
	ld de,05a81h		;5a01
	call imprime_texto		;5a04   ; Manda a la impresora hasta un cero
	ld d,080h		;5a07   ; 128 bytes por linea
imprime_byte:		; Cuatro lineas de dos puntos: cuatro columnas de papel
	push hl			;5a09
	call imprime_lee		;5a0a   ; los lee
	call imprime_columnas		;5a0d   ; los imprime
	pop hl			;5a10
	inc hl			;5a11
	dec d			;5a12
	jp nz,imprime_byte		;5a13   ; Cuatro lineas de dos puntos
	ld de,05a88h		;5a16
	call imprime_texto		;5a19   ; Manda a la impresora hasta un cero
	ld bc,00180h		;5a1c   ; a la tira siguiente
	add hl,bc			;5a1f
	pop de			;5a20
	dec e			;5a21
	jp nz,imprime_tira		;5a22   ; Una tira de cuatro lineas
	ld de,05a88h		;5a25
	call imprime_texto		;5a28   ; Manda a la impresora hasta un cero
	ret			;5a2b
imprime_lee:		; Lee el mismo byte de cuatro lineas seguidas
	push bc			;5a2c
	push de			;5a2d
	ld bc,00080h		;5a2e
	ld de,0c066h		;5a31   ; los cuatro bytes que se imprimen
	call 0016eh		;5a34   ; BIOS NSETRD - Same function as SETRD (with 16-bit VRAM-address) | NSETRD
	call 0f093h		;5a37   ; linea 1
	ld (de),a			;5a3a
	inc de			;5a3b
	add hl,bc			;5a3c
	call 0016eh		;5a3d   ; BIOS NSETRD - Same function as SETRD (with 16-bit VRAM-address) | NSETRD
	call 0f093h		;5a40   ; linea 2
	ld (de),a			;5a43
	inc de			;5a44
	add hl,bc			;5a45
	call 0016eh		;5a46   ; BIOS NSETRD - Same function as SETRD (with 16-bit VRAM-address) | NSETRD
	call 0f093h		;5a49   ; linea 3
	ld (de),a			;5a4c
	inc de			;5a4d
	add hl,bc			;5a4e
	call 0016eh		;5a4f   ; BIOS NSETRD - Same function as SETRD (with 16-bit VRAM-address) | NSETRD
	call 0f093h		;5a52   ; linea 4
	ld (de),a			;5a55
	inc de			;5a56
	add hl,bc			;5a57
	pop de			;5a58
	pop bc			;5a59
	ret			;5a5a
imprime_columnas:		; Cuatro columnas: se llama a si misma dos veces y sigue
	call imprime_dos		;5a5b   ; Dos columnas
imprime_dos:		; Dos columnas
	call imprime_columna		;5a5e   ; Una columna de ocho agujas
imprime_columna:		; Una columna de ocho agujas: dos por punto
	ld hl,0c066h		;5a61   ; los cuatro bytes que se imprimen
	ld b,004h		;5a64
imprime_punto:		; Dos bits mas
	srl c		;5a66
	srl c		;5a68
	rlc (hl)		;5a6a
	rlc (hl)		;5a6c
	jr nc,imprime_punto_sig		;5a6e   ; Siguiente linea
	ld a,c			;5a70
	or 0c0h		;5a71   ; dos agujas
	ld c,a			;5a73
imprime_punto_sig:		; Siguiente linea
	inc hl			;5a74
	djnz imprime_punto		;5a75
	ld a,c			;5a77
	jp 000a5h		;5a78   ; BIOS LPTOUT - Sends one character to printer | LPTOUT

; ----------------------------------------------------------------------
; DATOS ordenes_papel: CR, ESC «T12»: el avance del papel
;   0x5a7b..0x5a81  (6 bytes)
DATA_ordenes_papel:
	defb 00eh,01bh,054h,031h,032h,000h	; 5a7b

; ----------------------------------------------------------------------
; DATOS ordenes_dibujo: ESC «S0512»: vienen 512 columnas de dibujo
;   0x5a81..0x5a88  (7 bytes)
DATA_ordenes_dibujo:
	defb 01bh,053h,030h,035h,031h,032h,000h	; 5a81

; ----------------------------------------------------------------------
; DATOS ordenes_renglon: CR, LF y seis espacios de margen
;   0x5a88..0x5a91  (9 bytes)
DATA_ordenes_renglon:
	defb 00dh,00ah,020h,020h,020h,020h,020h,020h,000h	; 5a88  ..      .

; ======================================================================
; CODIGO 0x5a91..0x5a9a  (9 bytes)
; ======================================================================


imprime_texto:		; Manda a la impresora hasta un cero
	ld a,(de)			;5a91
	or a			;5a92   ; cero?
	ret z			;5a93
	inc de			;5a94
	call 000a5h		;5a95   ; BIOS LPTOUT - Sends one character to printer | LPTOUT
	jr imprime_texto		;5a98

; ----------------------------------------------------------------------
; DATOS dibujos_normal: El tablero NORMAL: donde esta en la ROM cada dibujo de
;   16x16. Casilla vacia clara y oscura, sus mitades y la parte de arriba de
;   cada pieza; por color de pieza y de casilla
;   0x5a9a..0x5b06  (108 bytes)
DATA_dibujos_normal:
	defw 08000h,08080h,08100h,08180h	; 5a9a
	defw 08200h,08280h,08300h,08380h	; 5aa2
	defw 08400h,08480h,08500h,08580h,08600h,08680h	; 5aaa
	defw 08700h,08780h,08800h,08880h,08900h,08980h	; 5ab6
	defw 08a00h,08a80h,08b00h,08b80h,08c00h,08c80h	; 5ac2
	defw 08d00h,08d80h,08e00h,08e80h,08f00h,08f80h	; 5ace
	defw 09000h,09080h,09100h,09180h,09200h,09280h	; 5ada
	defw 09300h,09380h,09400h,09480h,09500h,09580h	; 5ae6
	defw 09600h,09680h,09700h,09780h,09800h,09880h	; 5af2
	defw 09900h,09980h,09a00h,09a80h	; 5afe

; ----------------------------------------------------------------------
; DATOS dibujos_battle: El tablero BATTLE: las seis fichas negras y las seis
;   blancas
;   0x5b06..0x5b1e  (24 bytes)
DATA_dibujos_battle:
	defw 09d00h,09b00h,09c00h,09b80h,09d80h,09c80h	; 5b06
	defw 0a000h,09e00h,09f00h,09e80h,0a080h,09f80h	; 5b12

; ----------------------------------------------------------------------
; DATOS dibujo_battle_vacia: La casilla vacia del BATTLE
;   0x5b1e..0x5b20  (2 bytes)
DATA_dibujo_battle_vacia:
	defb 000h,0aah	; 5b1e

; ----------------------------------------------------------------------
; DATOS dibujos_combate: Las explosiones del BATTLE: dos dibujos por pieza,
;   las seis negras y las seis blancas; el ultimo del rey blanco, 0C80h, no
;   apunta a un dibujo. 66F4 y 6702 la leen mal
;   0x5b20..0x5b52  (50 bytes)
DATA_dibujos_combate:
	defw 0a600h,0a280h,0a100h,0a180h,0a300h,0a380h,0a200h,0a280h,0a500h,0a580h,0a400h,0a280h	; 5b20
	defw 0a800h,0a280h,0a600h,0a180h,0a700h,0a380h,0a680h,0a280h,0a880h,0a580h,09b00h,00c80h	; 5b38
	defw 0a280h	; 5b50

; ----------------------------------------------------------------------
; DATOS dibujos_explosion: Los dos ultimos pasos de la explosion y otros
;   dibujos del BATTLE
;   0x5b52..0x5b72  (32 bytes)
DATA_dibujos_explosion:
	defw 0a900h,0a980h,0ab00h,0ab80h,0ac00h,0ac80h,0ad00h,0ad80h	; 5b52
	defw 0ae00h,0ae80h,0af00h,0af80h,0b000h,0b080h,0aa80h,0ab00h	; 5b62

; ----------------------------------------------------------------------
; DATOS tabla_andar: El tablero RPG: que lista de dibujos usa cada pieza al
;   andar; las seis negras y las seis blancas
;   0x5b72..0x5b8a  (24 bytes)
DATA_tabla_andar:
	defw 05b8ah,05b96h,05ba2h,05baeh,05bbah,05bc6h	; 5b72
	defw 05bd2h,05bdeh,05beah,05bf6h,05bfch,05c02h	; 5b7e

; ----------------------------------------------------------------------
; DATOS dibujos_andar: Las doce listas, acabadas en cero
;   0x5b8a..0x5c08  (126 bytes)
DATA_dibujos_andar:
	defw 0c900h,0c980h,0c900h,0ca00h,0c980h,00000h	; 5b8a
	defw 0c000h,0c080h,0c100h,0c180h,0c200h,00000h	; 5b96
	defw 0b180h,0b200h,0b200h,0b280h,0b300h,00000h	; 5ba2
	defw 0bc80h,0bd00h,0bd80h,0bc80h,0bd80h,00000h	; 5bae
	defw 0b580h,0b600h,0b700h,0b780h,0b800h,00000h	; 5bba
	defw 0c400h,0c480h,0c500h,0c580h,0c600h,00000h	; 5bc6
	defw 0d380h,0d400h,0d380h,0d380h,0d480h,00000h	; 5bd2
	defw 0cf80h,0d000h,0d080h,0d100h,0d180h,00000h	; 5bde
	defw 0cc00h,0cc00h,0cc80h,0cd00h,0cc00h,00000h	; 5bea
	defw 0d680h,0d700h,00000h,0db80h,0dc00h,00000h	; 5bf6
	defw 0d900h,0d980h,00000h	; 5c02

; ----------------------------------------------------------------------
; DATOS tabla_atacar: La lista de cada pieza cuando come
;   0x5c08..0x5c20  (24 bytes)
DATA_tabla_atacar:
	defw 05c20h,05c2ah,05c34h,05c3eh,05c48h,05c52h	; 5c08
	defw 05c5eh,05c68h,05c72h,05c7ch,05c86h,05c90h	; 5c14

; ----------------------------------------------------------------------
; DATOS dibujos_atacar: Las doce listas de comer, acabadas en cero
;   0x5c20..0x5c9a  (122 bytes)
DATA_dibujos_atacar:
	defw 0ca80h,0cb00h,0cb80h,0b500h,00000h	; 5c20
	defw 0c280h,0c300h,0c380h,0b500h,00000h	; 5c2a
	defw 0b380h,0b400h,0b480h,0b500h,00000h	; 5c34
	defw 0be00h,0be80h,0bf00h,0b500h,00000h	; 5c3e
	defw 0b880h,0b900h,0b980h,0b500h,00000h	; 5c48
	defw 0c680h,0c700h,0c780h,00000h,0c800h	; 5c52
	defw 0c880h,0d500h,0d580h,0d600h,0bf00h	; 5c5c
	defw 00000h,0d200h,0d280h,0d300h,0bf00h	; 5c66
	defw 00000h,0cd80h,0ce00h,0ce80h,0bf00h	; 5c70
	defw 00000h,0d780h,0d800h,0d880h,0bf00h	; 5c7a
	defw 00000h,0db80h,0dc00h,0dc80h,0bf00h	; 5c84
	defw 00000h,0da00h,0da80h,0db00h,0bf00h	; 5c8e
	defw 00000h	; 5c98

; ----------------------------------------------------------------------
; DATOS dibujos_pies: La franja de debajo de cada figura, mientras anda y
;   mientras come
;   0x5c9a..0x5cd0  (54 bytes)
DATA_dibujos_pies:
	defw 0e080h,0e080h,0e0c0h,0e0c0h,0e080h,00000h	; 5c9a
	defw 0e1adh,0e1adh,0e1edh,0e1adh,0e1adh,00000h	; 5ca6
	defw 0e100h,0e140h,0bf80h,0bf80h,0e22dh,0e26dh	; 5cb2
	defw 0bf80h,0bf80h,0bf80h,0bf80h,0bf80h,0bf80h	; 5cbe
	defw 0bf80h,0bf80h,00000h	; 5cca

; ======================================================================
; CODIGO 0x5cd0..0x5cf3  (35 bytes)
; ======================================================================


carga_sprites:		; Los 17 dibujos de sprites y sus colores
	ld de,07800h		;5cd0   ; a la VRAM 0x7800
	ld hl,05cf3h		;5cd3   ; desde 0x5CF3
	ld bc,00220h		;5cd6   ; 544 bytes: 17 dibujos
	call 0005ch		;5cd9   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	ld hl,07400h		;5cdc   ; los colores
	call 00171h		;5cdf   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld bc,00220h		;5ce2
carga_sprites_color:		; Todos de color 7
	ld a,007h		;5ce5
	call 0f090h		;5ce7   ; a la VRAM
	dec bc			;5cea
	ld a,b			;5ceb
	or c			;5cec   ; BC es cero?
	jr nz,carga_sprites_color		;5ced   ; Todos de color 7
	call esconde_sprites		;5cef   ; Y = 0D8h en el primero
	ret			;5cf2

; ----------------------------------------------------------------------
; DATOS dibujos_sprites: Los 17 sprites de 16x16: una mano, las siluetas de
;   las seis piezas, tres marcos (redondo, normal y LOCK ON), los seis iconos
;   del menu y el dedo que los senala
;   0x5cf3..0x5f13  (544 bytes)
DATA_dibujos_sprites:
	defb 000h,001h,003h,005h,005h,005h,01dh,02dh,024h,024h,010h,010h,008h,004h,002h,003h,000h,0e0h,050h,058h,054h,054h,054h,054h,004h,004h,004h,004h,004h,004h,004h,0fch	; 5cf3  .......-$$........PXTTTT........
	defb 003h,004h,008h,008h,008h,008h,004h,00ah,008h,004h,002h,004h,008h,008h,004h,003h,0c0h,020h,010h,010h,010h,010h,020h,0d0h,010h,020h,040h,020h,010h,010h,020h,0c0h	; 5d13  ................. .... .. @ .. .
	defb 007h,00ah,008h,010h,010h,010h,011h,010h,010h,010h,010h,008h,00ch,00ah,004h,003h,080h,040h,020h,090h,008h,008h,008h,0f0h,060h,020h,010h,010h,030h,050h,020h,0c0h	; 5d33  .................@ .....` ..0P .
	defb 003h,004h,008h,010h,010h,00fh,008h,008h,00eh,004h,002h,004h,008h,008h,004h,003h,0e0h,090h,008h,008h,0c8h,088h,010h,030h,0d0h,020h,040h,020h,010h,010h,020h,0c0h	; 5d53  .......................0. @ .. .
	defb 005h,00dh,01ah,010h,010h,018h,016h,011h,010h,008h,008h,004h,00ah,008h,004h,003h,0e0h,030h,018h,008h,008h,018h,028h,0a8h,0a8h,050h,010h,020h,050h,010h,020h,0c0h	; 5d73  .................0....(..P. P. .
	defb 009h,01ah,026h,024h,020h,026h,02ah,021h,011h,010h,008h,004h,00ah,008h,004h,003h,0d0h,0c8h,060h,0ach,034h,024h,024h,044h,048h,0c8h,010h,020h,050h,010h,020h,0c0h	; 5d93  ..&$ &*!..........`.4$$DH.. P. .
	defb 003h,009h,00eh,00eh,049h,083h,080h,0c0h,070h,01fh,008h,004h,00ah,008h,004h,003h,0c0h,090h,070h,074h,092h,0c1h,021h,003h,00eh,0f8h,030h,060h,050h,010h,020h,0c0h	; 5db3  ....I...p.........pt..!...0`P. .
	defb 003h,04dh,031h,030h,040h,040h,080h,0e1h,0e1h,080h,040h,040h,030h,031h,04dh,003h,0c0h,0b2h,08ch,00ch,002h,002h,001h,087h,087h,001h,002h,002h,00ch,08ch,0b2h,0c0h	; 5dd3  .M10@@....@@01M.................
	defb 071h,0c0h,080h,080h,000h,000h,000h,080h,080h,000h,000h,000h,080h,080h,0c0h,071h,08eh,003h,001h,001h,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,003h,08eh	; 5df3  q..............q................
	defb 000h,000h,000h,000h,000h,000h,000h,08ch,092h,092h,0ech,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,06ah,08ch,08ch,06ah,000h,0c9h,02dh,02bh,0c9h	; 5e13  .......................j..j..-+.
	defb 0ffh,080h,0bfh,0bch,0b8h,0b3h,0a7h,0a6h,0a7h,0a7h,0b3h,0b1h,0b8h,0bfh,080h,0ffh,0ffh,001h,0fdh,03dh,01dh,00dh,08dh,001h,005h,08dh,0ddh,0fdh,0fdh,0fdh,001h,0ffh	; 5e33  ...................=............
	defb 0ffh,080h,0bfh,0bfh,0a3h,081h,089h,081h,083h,0afh,0b4h,0b9h,0bch,0bfh,080h,0ffh,0ffh,001h,0fdh,0fdh,0c5h,081h,091h,081h,0c1h,0f5h,02dh,09dh,03dh,0fdh,001h,0ffh	; 5e53  ..........................-.=...
	defb 0ffh,0d5h,0aah,0d5h,0aah,0d5h,0aah,0d5h,080h,0ffh,0b4h,0b5h,094h,0a5h,0b4h,0ffh,0ffh,061h,07dh,07dh,07dh,07dh,07dh,07dh,07dh,0ffh,05dh,0d5h,0d5h,0d5h,06bh,0ffh	; 5e73  .................a}}}}}}}.]...k.
	defb 0ffh,080h,0bfh,0b9h,0b6h,0ach,09fh,080h,0bch,0bbh,0b1h,0a0h,080h,0bfh,080h,0ffh,0ffh,001h,0fdh,061h,039h,015h,06dh,09dh,081h,0e1h,0c5h,08dh,01dh,0fdh,001h,0ffh	; 5e93  ...................a9.m.........
	defb 0ffh,081h,0bfh,0feh,080h,0beh,0a0h,0a9h,0a1h,0a1h,0bfh,080h,0aah,095h,080h,0ffh,0ffh,083h,07dh,0fdh,0feh,0aah,0feh,07eh,00dh,061h,05dh,07dh,07dh,07dh,041h,0ffh	; 5eb3  ..................}....~.a]}}}A.
	defb 000h,000h,001h,00fh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,000h,000h,000h,0feh,0ffh,0ffh,0feh,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0c0h,080h,000h	; 5ed3  ................................
	defb 0ffh,080h,0bfh,0b9h,0b8h,0b9h,0b9h,0b9h,0b9h,0b8h,0b9h,0b9h,0b9h,0bfh,080h,0ffh,0ffh,001h,0fdh,0fdh,065h,095h,0f5h,0f5h,0f5h,065h,09dh,0fdh,0fdh,0fdh,001h,0ffh	; 5ef3  ....................e....e......

; ======================================================================
; CODIGO 0x5f13..0x6484  (1393 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El marco de cada tablero
; ----------------------------------------------------------------------
pinta_marco:		; Dibuja el decorado de alrededor segun el tablero elegido
	ld a,(0c3ffh)		;5f13   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	or a			;5f16   ; cero?
	ret z			;5f17   ; el NORMAL no lleva marco
	dec a			;5f18
	jp z,marco_battle		;5f19   ; BATTLE
	ld c,007h		;5f1c   ; RPG: siete filas de suelo
	ld hl,00c1fh		;5f1e   ; fila 0, columna 1
marco_rpg_fila:		; Las juntas entre casillas, columna a columna
	push hl			;5f21
	ld b,00ah		;5f22
marco_rpg_columna:		; Un trozo de 16x16
	push bc			;5f24
	push hl			;5f25
	ld a,008h		;5f26
	ld (0c06bh),a		;5f28   ; ancho del dibujo en bytes; en 6AC0, alto
	ld a,010h		;5f2b
	ld (0c06ah),a		;5f2d   ; alto del dibujo; fila; en 6AC0, ancho
	ld de,0bf80h		;5f30   ; la baldosa del suelo
	call pinta_dibujo		;5f33   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop hl			;5f36
	ld bc,00800h		;5f37   ; 16 lineas mas abajo
	add hl,bc			;5f3a
	pop bc			;5f3b
	djnz marco_rpg_columna		;5f3c
	pop hl			;5f3e
	ld a,00ah		;5f3f
	add a,l			;5f41   ; suma A a HL
	ld l,a			;5f42
	jr nc,marco_rpg_borde		;5f43   ; La esquina y el borde de arriba
	inc h			;5f45   ; con el
marco_rpg_borde:		; La esquina y el borde de arriba
	dec c			;5f46
	jr nz,marco_rpg_fila		;5f47   ; Las juntas entre casillas, columna a columna
	ld a,008h		;5f49
	ld (0c06bh),a		;5f4b   ; ancho del dibujo en bytes; en 6AC0, alto
	ld a,008h		;5f4e
	ld (0c06ah),a		;5f50   ; alto del dibujo; fila; en 6AC0, ancho
	ld hl,00813h		;5f53   ; a la VRAM 0x0813
	ld de,0de80h		;5f56   ; esquina
	call pinta_dibujo		;5f59   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	ld b,009h		;5f5c   ; nueve tramos
	ld hl,0081bh		;5f5e   ; a la VRAM 0x081B
marco_rpg_arriba:		; Un tramo del borde de arriba
	push bc			;5f61
	push hl			;5f62
	ld de,0dec0h		;5f63   ; el dibujo 0xDEC0
	call pinta_dibujo		;5f66   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop hl			;5f69
	ld a,008h		;5f6a
	add a,l			;5f6c   ; suma A a HL
	ld l,a			;5f6d
	jr nc,marco_rpg_arriba_sig		;5f6e   ; El siguiente
	inc h			;5f70   ; con el
marco_rpg_arriba_sig:		; El siguiente
	pop bc			;5f71
	djnz marco_rpg_arriba		;5f72
	ld (0c070h),hl		;5f74   ; donde se pinta, en la VRAM
	ld hl,00861h		;5f77   ; a la VRAM 0x0861
	ld de,0df00h		;5f7a   ; la otra esquina
	call pinta_dibujo		;5f7d   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	ld hl,(0c070h)		;5f80   ; donde se pinta, en la VRAM
	ld bc,00402h		;5f83
	add hl,bc			;5f86
	ld (0c070h),hl		;5f87   ; donde se pinta, en la VRAM
	ld hl,00c0fh		;5f8a
	ld b,014h		;5f8d   ; veinte tramos por cada lado
marco_rpg_lados:		; Los lados; cada piedra sale al azar entre dos
	push bc			;5f8f
	push hl			;5f90
	call azar		;5f91   ; al azar...
	ld de,0dfc0h		;5f94   ; una piedra
	and 001h		;5f97
	jr z,marco_rpg_izquierda		;5f99   ; Lado izquierdo
	ld de,0e000h		;5f9b   ; o la otra
marco_rpg_izquierda:		; Lado izquierdo
	call pinta_dibujo		;5f9e   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	ld hl,(0c070h)		;5fa1   ; donde se pinta, en la VRAM
	ld de,0df40h		;5fa4
	call azar		;5fa7   ; tambien al azar
	and 001h		;5faa
	jr nz,marco_rpg_derecha		;5fac   ; Lado derecho
	ld de,0df80h		;5fae   ; el dibujo 0xDF80
marco_rpg_derecha:		; Lado derecho
	call pinta_dibujo		;5fb1   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop hl			;5fb4
	ld bc,00400h		;5fb5
	add hl,bc			;5fb8
	ex de,hl			;5fb9
	ld hl,(0c070h)		;5fba   ; donde se pinta, en la VRAM
	add hl,bc			;5fbd
	ld (0c070h),hl		;5fbe   ; donde se pinta, en la VRAM
	ex de,hl			;5fc1
	pop bc			;5fc2
	dec b			;5fc3
	jr nz,marco_rpg_lados		;5fc4   ; Los lados
	ld hl,05b8fh		;5fc6   ; a la VRAM 0x5B8F
	ld de,0e040h		;5fc9   ; esquina de abajo
	call pinta_dibujo		;5fcc   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	ld hl,05b97h		;5fcf   ; a la VRAM 0x5B97
	ld b,00ah		;5fd2   ; diez tramos
marco_rpg_abajo:		; Un tramo del borde de abajo
	push bc			;5fd4
	push hl			;5fd5
	ld de,0de40h		;5fd6   ; el dibujo 0xDE40
	call pinta_dibujo		;5fd9   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop hl			;5fdc
	ld a,008h		;5fdd
	add a,l			;5fdf   ; suma A a HL
	ld l,a			;5fe0
	jr nc,marco_rpg_abajo_sig		;5fe1   ; El siguiente
	inc h			;5fe3   ; con el
marco_rpg_abajo_sig:		; El siguiente
	pop bc			;5fe4
	djnz marco_rpg_abajo		;5fe5
	ld hl,05be3h		;5fe7   ; a la VRAM 0x5BE3
	ld de,0de00h		;5fea   ; la ultima esquina
	call pinta_dibujo		;5fed   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	call vuelve_banco1		;5ff0   ; Deja el banco 1
	ret			;5ff3
marco_battle:		; El marco del BATTLE
	ld a,008h		;5ff4
	ld (0c06bh),a		;5ff6   ; ancho del dibujo en bytes; en 6AC0, alto
	ld a,010h		;5ff9
	ld (0c06ah),a		;5ffb   ; alto del dibujo; fila; en 6AC0, ancho
	ld hl,00792h		;5ffe   ; a la VRAM 0x0792
	ld de,0ac80h		;6001   ; esquina
	call pinta_dibujo		;6004   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	ld hl,00797h		;6007   ; a la VRAM 0x0797
	ld de,0ad00h		;600a   ; el borde de arriba
	ld b,003h		;600d
marco_battle_arriba:		; Tres tramos
	push hl			;600f
	push de			;6010
	push bc			;6011
	call pinta_dibujo		;6012   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop bc			;6015
	pop de			;6016
	pop hl			;6017
	ld a,008h		;6018
	add a,l			;601a   ; suma A a HL
	ld l,a			;601b
	jr nc,marco_battle_arriba_sig		;601c   ; El siguiente
	inc h			;601e   ; con el
marco_battle_arriba_sig:		; El siguiente
	djnz marco_battle_arriba		;601f
	ld de,0ad80h		;6021   ; el adorno del centro
	push hl			;6024
	call pinta_dibujo		;6025   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop hl			;6028
	ld a,008h		;6029
	add a,l			;602b   ; suma A a HL
	ld l,a			;602c
	jr nc,marco_battle_arriba_2		;602d   ; Y seis tramos mas
	inc h			;602f   ; con el
marco_battle_arriba_2:		; Y seis tramos mas
	ld de,0ad00h		;6030   ; el dibujo 0xAD00
	ld b,006h		;6033
marco_battle_arriba_3:		; Un tramo
	push hl			;6035
	push de			;6036
	push bc			;6037
	call pinta_dibujo		;6038   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop bc			;603b
	pop de			;603c
	pop hl			;603d
	ld a,008h		;603e
	add a,l			;6040   ; suma A a HL
	ld l,a			;6041
	jr nc,marco_battle_arriba_4		;6042   ; El siguiente
	inc h			;6044   ; con el
marco_battle_arriba_4:		; El siguiente
	djnz marco_battle_arriba_3		;6045
	ld de,0ae00h		;6047   ; la otra esquina
	ld hl,007e1h		;604a   ; a la VRAM 0x07E1
	call pinta_dibujo		;604d   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	ld ix,00c12h		;6050   ; el lado izquierdo
	ld iy,00c61h		;6054   ; y el derecho
	ld b,00ah		;6058   ; diez trozos
marco_battle_lados:		; Los dos lados a la vez
	ld de,0ae80h		;605a   ; izquierda
	push bc			;605d
	ld (0c070h),ix		;605e   ; donde se pinta, en la VRAM
	ld hl,(0c070h)		;6062   ; donde se pinta, en la VRAM
	call pinta_dibujo		;6065   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	ld (0c070h),iy		;6068   ; donde se pinta, en la VRAM
	ld hl,(0c070h)		;606c   ; donde se pinta, en la VRAM
	ld de,0af00h		;606f   ; derecha
	call pinta_dibujo		;6072   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	ld de,00800h		;6075
	add ix,de		;6078   ; el sitio siguiente
	add iy,de		;607a
	pop bc			;607c
	djnz marco_battle_lados		;607d
	ld hl,05792h		;607f   ; a la VRAM 0x5792
	ld de,0af80h		;6082   ; esquina de abajo
	call pinta_dibujo		;6085   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	ld hl,0579ah		;6088   ; a la VRAM 0x579A
	ld de,0b080h		;608b   ; el borde de abajo
	ld b,005h		;608e
marco_battle_abajo:		; Cinco tramos
	push bc			;6090
	push hl			;6091
	push de			;6092
	call pinta_dibujo		;6093   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop de			;6096
	pop hl			;6097
	ld a,008h		;6098
	add a,l			;609a   ; suma A a HL
	ld l,a			;609b
	jr nc,marco_battle_abajo_sig		;609c   ; El siguiente
	inc h			;609e   ; con el
marco_battle_abajo_sig:		; El siguiente
	pop bc			;609f
	djnz marco_battle_abajo		;60a0
	ld de,0b000h		;60a2   ; el adorno
	push hl			;60a5
	call pinta_dibujo		;60a6   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop hl			;60a9
	ld a,008h		;60aa
	add a,l			;60ac   ; suma A a HL
	ld l,a			;60ad
	jr nc,marco_battle_abajo_2		;60ae   ; Y tres mas
	inc h			;60b0   ; con el
marco_battle_abajo_2:		; Y tres mas
	ld de,0b080h		;60b1   ; el dibujo 0xB080
	ld b,003h		;60b4
marco_battle_abajo_3:		; Un tramo
	push bc			;60b6
	push hl			;60b7
	push de			;60b8
	call pinta_dibujo		;60b9   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop de			;60bc
	pop hl			;60bd
	ld a,008h		;60be
	add a,l			;60c0   ; suma A a HL
	ld l,a			;60c1
	jr nc,marco_battle_abajo_4		;60c2   ; El siguiente
	inc h			;60c4   ; con el
marco_battle_abajo_4:		; El siguiente
	pop bc			;60c5
	djnz marco_battle_abajo_3		;60c6
	ld hl,057e1h		;60c8   ; a la VRAM 0x57E1
	ld de,0b100h		;60cb   ; la ultima esquina
	call pinta_dibujo		;60ce   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	ld hl,00b15h		;60d1
	ld d,000h		;60d4
	ld c,009h		;60d6   ; nueve lineas del tablero
marco_battle_raya_v:		; Las rayas verticales, de color 13 en el punto derecho
	ld b,0a0h		;60d8
	push hl			;60da
marco_battle_raya_punto:		; 160 lineas
	call 0016eh		;60db   ; BIOS NSETRD - Same function as SETRD (with 16-bit VRAM-address) | NSETRD
	call 0f093h		;60de   ; de la VRAM
	and 0f0h		;60e1   ; deja el punto izquierdo
	ld e,00dh		;60e3
	add a,e			;60e5
	push af			;60e6
	call 00171h		;60e7   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	pop af			;60ea
	call 0f090h		;60eb   ; a la VRAM
	ld e,080h		;60ee
	add hl,de			;60f0
	djnz marco_battle_raya_punto		;60f1
	pop hl			;60f3
	ld a,00ah		;60f4
	add a,l			;60f6   ; suma A a HL
	ld l,a			;60f7
	jr nc,marco_battle_raya_v_sig		;60f8   ; La siguiente
	inc h			;60fa   ; con el
marco_battle_raya_v_sig:		; La siguiente
	dec c			;60fb
	jr nz,marco_battle_raya_v		;60fc   ; Las rayas verticales, de color 13 en el punto derecho
	ld hl,00b16h		;60fe   ; la VRAM 0x0B16
	ld c,009h		;6101
marco_battle_raya_h:		; Las horizontales
	ld b,050h		;6103
	call 00171h		;6105   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
marco_battle_raya_h_byte:		; 160 puntos de color 13
	ld a,0ddh		;6108
	call 0f090h		;610a   ; a la VRAM
	djnz marco_battle_raya_h_byte		;610d
	ld de,00a00h		;610f
	add hl,de			;6112
	dec c			;6113
	jr nz,marco_battle_raya_h		;6114   ; Las horizontales
	call vuelve_banco1		;6116   ; Deja el banco 1
	ret			;6119

; ----------------------------------------------------------------------
; Pintar un dibujo de la ROM en la VRAM
; ----------------------------------------------------------------------
pinta_dibujo:		; Copia a la VRAM HL el dibujo de la direccion DE de la ROM (los primeros 64 KB): C06A lineas de C06B bytes
	ex de,hl			;611a
	ld a,000h		;611b
	call apunta_rom		;611d   ; pone su banco
	ex de,hl			;6120
	ld a,(0c06ah)		;6121   ; lineas
	ld c,a			;6124
pinta_dibujo_linea:		; Una linea
	ld a,(0c06bh)		;6125   ; bytes
	ld b,a			;6128
	call 00171h		;6129   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
pinta_dibujo_byte:		; Dos puntos por byte
	ld a,(de)			;612c
	inc de			;612d
	call 0f090h		;612e   ; a la VRAM
	djnz pinta_dibujo_byte		;6131
	ld a,080h		;6133
	add a,l			;6135   ; suma A a HL
	ld l,a			;6136
	jr nc,L_613A		;6137   ; sin acarreo
	inc h			;6139   ; con el
L_613A:
	dec c			;613a
	jr nz,pinta_dibujo_linea		;613b   ; Una linea
	ret			;613d

; ----------------------------------------------------------------------
; El cursor
; ----------------------------------------------------------------------
marco_a_casilla:		; Que casilla hay debajo del marco: B y C en letras; A = 0FFh si esta fuera
	ld a,(0dbdch)		;613e   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	ld b,016h		;6141   ; al elegir la pieza la punta esta 22 lineas mas abajo
	cp 002h		;6143
	jr nz,marco_a_columna		;6145   ; La columna
	ld b,00eh		;6147   ; y al soltarla, 14
marco_a_columna:		; La columna
	ld a,(0c06eh)		;6149   ; la X del marco
	sub 029h		;614c   ; donde empieza el tablero
	cp 0a0h		;614e   ; 160 puntos de ancho
	jr nc,marco_fuera		;6150   ; Fuera del tablero
	push bc			;6152
	ld d,a			;6153
	ld e,014h		;6154   ; entre 20
	call divide		;6156   ; D = D / E y A = resto
	ld a,d			;6159
	ld (0c06ch),a		;615a   ; la pieza que hay en el destino
	pop bc			;615d
	ld a,(0c06fh)		;615e   ; la Y del marco
	sub b			;6161
	cp 0a0h		;6162
	jr nc,marco_fuera		;6164   ; Fuera del tablero
	ld d,a			;6166
	ld e,014h		;6167   ; la fila, entre 20
	call divide		;6169   ; D = D / E y A = resto
	ld a,007h		;616c
	sub d			;616e
	ld b,a			;616f
	ld a,(0c06ch)		;6170   ; la pieza que hay en el destino
	ld c,a			;6173
	ld a,(0dbc8h)		;6174   ; 80h: tablero del reves
	or a			;6177   ; tablero del reves?
	jr z,marco_a_letras		;6178   ; A letras
	ld hl,00707h		;617a   ; entonces 7 menos cada una
	sbc hl,bc		;617d
	ld b,h			;617f
	ld c,l			;6180
	ld a,061h		;6181
	add a,c			;6183
	ld c,a			;6184
	ld a,031h		;6185
	add a,b			;6187
	ld b,a			;6188
	xor a			;6189
	ret			;618a
marco_a_letras:		; A letras
	ld a,061h		;618b
	add a,c			;618d
	ld c,a			;618e
	ld a,031h		;618f
	add a,b			;6191
	ld b,a			;6192
	xor a			;6193
	ret			;6194
marco_fuera:		; Fuera del tablero
	ld a,0ffh		;6195   ; 0FFh: ninguno
	ret			;6197
casilla_a_marco:		; Donde poner el marco para senalar una casilla
	call fila_columna_girada		;6198   ; fila y columna
	ld a,b			;619b
	add a,a			;619c
	add a,a			;619d
	add a,b			;619e
	add a,a			;619f
	add a,a			;61a0   ; por 20
	ld b,016h		;61a1   ; por 20, mas 22
	add a,b			;61a3
	ld b,a			;61a4
	ld a,c			;61a5
	add a,a			;61a6
	add a,a			;61a7
	add a,c			;61a8
	add a,a			;61a9
	add a,a			;61aa   ; por 20
	ld c,02dh		;61ab   ; por 20, mas 45
	add a,c			;61ad
	ld c,a			;61ae
	ret			;61af
mando_a_paso:		; Cuanto se mueve el marco: B y C, de dos en dos puntos; A = 0FFh si se pulsa el disparo
	ld a,(0c00ch)		;61b0   ; lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado
	ld bc,00000h		;61b3
	bit 4,a		;61b6
	jp z,paso_disparo		;61b8   ; Disparo
	bit 0,a		;61bb   ; arriba
	call z,paso_arriba		;61bd   ; Dos hacia arriba
	bit 1,a		;61c0   ; abajo
	call z,paso_abajo		;61c2   ; Dos hacia abajo
	bit 2,a		;61c5   ; izquierda
	call z,paso_izquierda		;61c7   ; Dos a la izquierda
	bit 3,a		;61ca   ; derecha
	call z,paso_derecha		;61cc   ; Dos puntos a la derecha
	xor a			;61cf
	ret			;61d0
paso_disparo:		; Disparo
	ld a,0ffh		;61d1   ; 0FFh: ninguno
	ret			;61d3
paso_derecha:		; Dos puntos a la derecha
	ld c,002h		;61d4
	ret			;61d6
paso_izquierda:		; Dos a la izquierda
	ld c,0feh		;61d7
	ret			;61d9
paso_abajo:		; Dos hacia abajo
	ld b,002h		;61da
	ret			;61dc
paso_arriba:		; Dos hacia arriba
	ld b,0feh		;61dd
	ret			;61df

; ----------------------------------------------------------------------
; El bucle de la partida
; ----------------------------------------------------------------------
bucle:		; Un cuadro: las teclas, los relojes en el registro y el cursor
	call espera_cuadro		;61e0   ; al paso de la pantalla
	call teclas_partida		;61e3   ; SELECT, HOME, DEL, STOP
	ld a,(0dbc9h)		;61e6   ; 0FFh: se ve el registro
	or a			;61e9   ; cero?
	jr z,bucle_tablero		;61ea   ; con el registro a la vista...
	ld hl,0dc08h		;61ec   ; ...el reloj de blancas
	call escribe		;61ef   ; Escribe en la VRAM el texto HL
	ld hl,0dc1ah		;61f2   ; ...y el de negras
	call escribe		;61f5   ; Escribe en la VRAM el texto HL
bucle_tablero:		; La demostracion se va por su lado
	ld a,(0c3feh)		;61f8   ; 1 juega una persona, 0 demostracion
	or a			;61fb   ; cero?
	jp z,demostracion		;61fc   ; a la demostracion
	ld a,(0c3ffh)		;61ff   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	or a			;6202   ; cero?
	jr z,bucle_normal		;6203   ; el tablero NORMAL lleva el marco suelto
	jr bucle_casillas		;6205
bucle_normal:		; El tablero NORMAL: un marco que se mueve punto a punto
	ld a,(0dbdch)		;6207   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	or a			;620a   ; cero?
	call z,elige		;620b   ; sin nada elegido: saca el marco
	call lee_mando		;620e   ; Deja en C00C el mando del jugador
	ld a,(0c00ch)		;6211   ; lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado
	and 01fh		;6214
	cp 01fh		;6216   ; algo pulsado?
	call nz,mueve_marco		;6218   ; Mueve el marco o elige
	jr bucle		;621b
bucle_casillas:		; Los tableros BATTLE y RPG: el cursor va de casilla en casilla
	ld a,(0dbdch)		;621d   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	or a			;6220   ; cero?
	call z,elige		;6221   ; Disparo
	call lee_mando		;6224   ; Deja en C00C el mando del jugador
	ld a,(0c00ch)		;6227   ; lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado
	and 01fh		;622a
	cp 01fh		;622c
	call nz,mueve_cursor		;622e   ; Mueve el cursor de casilla o elige
	jr bucle		;6231
mueve_marco:		; Mueve el marco o elige
	call mando_a_paso		;6233   ; Cuanto se mueve el marco
	or a			;6236   ; cero?
	jp nz,elige		;6237   ; el disparo elige
	ld a,(0c06eh)		;623a   ; la X del marco
	add a,c			;623d
	ld (0c06eh),a		;623e   ; X
	ld a,(0c06fh)		;6241   ; la Y del marco
	add a,b			;6244
	ld (0c06fh),a		;6245   ; Y
	jp pinta_cursor		;6248   ; la pinta
mueve_cursor:		; Mueve el cursor de casilla o elige
	ld a,(0c00ch)		;624b   ; lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado
	bit 4,a		;624e
	jp z,elige		;6250   ; el disparo elige
	bit 0,a		;6253
	jr z,cursor_arriba		;6255   ; arriba
	bit 1,a		;6257
	jr z,cursor_abajo		;6259   ; abajo
	bit 2,a		;625b
	jr z,cursor_izquierda		;625d   ; izquierda
	bit 3,a		;625f
	jr z,cursor_derecha		;6261   ; derecha
	ret			;6263
cursor_derecha:		; Una columna mas
	ld b,001h		;6264
	jr cursor_columna		;6266
cursor_izquierda:		; Una menos
	ld b,0ffh		;6268
cursor_columna:		; Suma B a la columna, dando la vuelta de la h a la a
	ld hl,0dbfdh		;626a   ; el origen
	ld a,(0dbdch)		;626d   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	cp 001h		;6270
	jr z,cursor_columna_ya		;6272   ; De 1 a 8
	ld hl,0dc00h		;6274   ; o el destino
cursor_columna_ya:		; De 1 a 8
	ld a,(hl)			;6277
	and 0f0h		;6278   ; el nibble alto
	ld c,a			;627a
	ld a,(hl)			;627b
	dec a			;627c
	add a,b			;627d
	and 007h		;627e   ; da la vuelta
	inc a			;6280
	or c			;6281
	ld (hl),a			;6282
	jr cursor_pinta		;6283
cursor_abajo:		; Una fila menos
	ld b,0ffh		;6285
	jr cursor_fila		;6287
cursor_arriba:		; Una mas
	ld b,001h		;6289
cursor_fila:		; Suma B a la fila, dando la vuelta
	ld hl,0dbfeh		;628b   ; la fila del origen
	ld a,(0dbdch)		;628e   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	cp 001h		;6291
	jr z,cursor_fila_ya		;6293   ; De 1 a 8
	ld hl,0dc01h		;6295   ; la fila del destino
cursor_fila_ya:		; De 1 a 8
	ld a,(hl)			;6298
	and 0f0h		;6299   ; el nibble alto
	ld c,a			;629b
	ld a,(hl)			;629c
	dec a			;629d
	add a,b			;629e
	and 007h		;629f   ; solo la pieza, sin color ni marcas
	inc a			;62a1
	or c			;62a2
	ld (hl),a			;62a3
cursor_pinta:		; Y lo pinta
	jp pinta_cursor		;62a4   ; Pinta el cursor del tablero que toque
esconde_sprites:		; Y = 0D8h en el primero: el VDP no pinta ninguno
	ld hl,07600h		;62a7   ; la VRAM 0x7600
	call 00171h		;62aa   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,0d8h		;62ad   ; 216: fin de la lista
	call 0f090h		;62af   ; a la VRAM
	ret			;62b2
quita_resto_sprites:		; Aparta los sprites del A al 15
	ld d,0e0h		;62b3
	push af			;62b5
	call pon_sprite		;62b6   ; Sprite A en Y = D, X = E, con el dibujo B y el color C
	pop af			;62b9
	inc a			;62ba
	cp 010h		;62bb
	jr nz,quita_resto_sprites		;62bd   ; Aparta los sprites del A al 15
	ret			;62bf
elige:		; Disparo: primero la pieza y luego el destino
	ld a,001h		;62c0
	ld (0dbc7h),a		;62c2   ; en marcha los relojes
	ld a,(0dbe0h)		;62c5   ; 1: partida acabada
	or a			;62c8   ; cero?
	jp nz,se_acabo		;62c9   ; acabada
	ld a,(0c3ffh)		;62cc   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	or a			;62cf   ; cero?
	jr z,elige_normal		;62d0   ; En el tablero NORMAL
	jp elige_casillas		;62d2   ; Lo mismo en BATTLE y RPG
elige_normal:		; En el tablero NORMAL
	ld a,(0dbdch)		;62d5   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	or a			;62d8   ; cero?
	jr nz,elige_normal_pieza		;62d9   ; ya hay cursor
	call esconde_sprites		;62db   ; Y = 0D8h en el primero
	ld hl,(0c039h)		;62de   ; donde se dejo el marco
	ld a,(0c5dch)		;62e1   ; de quien es el turno: 0 blancas, 80h negras
	or a			;62e4   ; cero?
	jr z,elige_normal_pon		;62e5   ; Saca el marco
	ld hl,(0c039h)		;62e7   ; donde se dejo el cursor; en el banco 7, lineas del dibujo
elige_normal_pon:		; Saca el marco
	ld (0c06eh),hl		;62ea   ; la X del marco
	ld a,001h		;62ed   ; 1: eligiendo pieza
	ld (0dbdch),a		;62ef   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	jp pinta_cursor		;62f2   ; Pinta el cursor del tablero que toque
elige_normal_pieza:		; Coge la pieza de debajo
	cp 001h		;62f5
	jr nz,elige_normal_destino		;62f7   ; ya la llevaba: es el destino
	call marco_a_casilla		;62f9   ; que casilla es
	or a			;62fc   ; cero?
	ret nz			;62fd   ; fuera del tablero
	call fx_coger		;62fe   ; el sonido de coger
	ld a,002h		;6301   ; 2: eligiendo destino
	ld (0dbdch),a		;6303   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	ld (0dbfdh),bc		;6306   ; origen: columna y fila en letras
	ld d,b			;630a
	ld e,c			;630b
	call casilla_a_marco		;630c   ; el marco, encima de la casilla
	ld (0c06eh),bc		;630f   ; la X del marco
	ld de,(0dbfdh)		;6313   ; origen: columna y fila en letras
	call fila_columna_girada		;6317   ; Lo mismo, contando si el tablero esta del reves
	call que_hay_girada		;631a   ; que pieza hay
	ld (0c06ch),a		;631d   ; la pieza que hay en el destino
	and 007h		;6320   ; solo la pieza, sin color ni marcas
	or a			;6322   ; cero?
	jr z,elige_mal		;6323   ; ninguna: aviso
	ld a,(0c06ch)		;6325   ; la pieza que hay en el destino
	and 080h		;6328
	ld hl,0c5dch		;632a   ; de quien es el turno: 0 blancas, 80h negras
	xor (hl)			;632d   ; es del que mueve?
	jp z,pinta_cursor		;632e   ; Pinta el cursor del tablero que toque
elige_mal:		; Casilla vacia o pieza contraria: a elegir otra vez, con aviso
	ld a,001h		;6331
	ld (0dbdch),a		;6333   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	call fx_calla		;6336   ; Quita todos los efectos
	call fx_aviso		;6339   ; Jugada ilegal o casilla equivocada
	ret			;633c
elige_normal_destino:		; Suelta la pieza
	ld bc,(0c06eh)		;633d   ; la X del marco
	ld (0c039h),bc		;6341   ; recuerda donde queda el marco
	call marco_a_casilla		;6345   ; Que casilla hay debajo del marco
	or a			;6348   ; cero?
	ret nz			;6349   ; fuera del tablero
	ld (0dc00h),bc		;634a   ; destino: columna y fila en letras
	xor a			;634e
	ld (0dbdch),a		;634f   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	call esconde_sprites		;6352   ; Y = 0D8h en el primero
	jp jugada_del_jugador		;6355   ; la juega
elige_casillas:		; Lo mismo en BATTLE y RPG
	ld a,(0dbdch)		;6358   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	or a			;635b   ; cero?
	jr nz,elige_casillas_pieza		;635c   ; Coge la pieza de la casilla
	call esconde_sprites		;635e   ; Y = 0D8h en el primero
	ld hl,(0c039h)		;6361   ; donde se dejo el cursor; en el banco 7, lineas del dibujo
	ld a,(0c5dch)		;6364   ; de quien es el turno: 0 blancas, 80h negras
	or a			;6367   ; cero?
	jr z,elige_casillas_pon		;6368   ; Saca el cursor
	ld hl,(0c039h)		;636a   ; donde se dejo el cursor; en el banco 7, lineas del dibujo
elige_casillas_pon:		; Saca el cursor
	ld (0dbfdh),hl		;636d   ; origen: columna y fila en letras
	ld a,001h		;6370
	ld (0dbdch),a		;6372   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	jp pinta_cursor		;6375   ; Pinta el cursor del tablero que toque
elige_casillas_pieza:		; Coge la pieza de la casilla
	cp 001h		;6378
	jr nz,elige_casillas_destino		;637a   ; Y la suelta
	ld a,002h		;637c   ; 2: eligiendo destino
	ld (0dbdch),a		;637e   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	ld de,(0dbfdh)		;6381   ; origen: columna y fila en letras
	ld (0dc00h),de		;6385   ; destino: columna y fila en letras
	ld a,02dh		;6389   ; '-'
	ld (0dbffh),a		;638b   ; el signo del jaque o el guion
	call fila_columna		;638e   ; D = fila y E = columna en letras
	call que_hay		;6391   ; que pieza hay
	ld (0c06ch),a		;6394   ; la pieza que hay en el destino
	and 007h		;6397   ; solo la pieza, sin color ni marcas
	or a			;6399   ; cero?
	jr z,elige_mal		;639a   ; ninguna
	ld a,(0c06ch)		;639c   ; la pieza que hay en el destino
	and 080h		;639f
	ld hl,0c5dch		;63a1   ; de quien es el turno: 0 blancas, 80h negras
	xor (hl)			;63a4   ; es del que mueve?
	jp z,pinta_cursor		;63a5   ; Pinta el cursor del tablero que toque
	jp elige_mal		;63a8   ; Casilla vacia o pieza contraria
elige_casillas_destino:		; Y la suelta
	ld bc,(0dc00h)		;63ab   ; destino: columna y fila en letras
	ld (0c039h),bc		;63af   ; donde se dejo el cursor; en el banco 7, lineas del dibujo
	xor a			;63b3
	ld (0dbdch),a		;63b4   ; sin cursor
	ld hl,07600h		;63b7   ; la VRAM 0x7600
	call 00171h		;63ba   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,0d8h		;63bd
	call 0f090h		;63bf   ; a la VRAM
	jp jugada_del_jugador		;63c2   ; la juega

; ----------------------------------------------------------------------
; Las animaciones de mover y de comer: una por tablero
; ----------------------------------------------------------------------
anima_jugada:		; Mueve la pieza de C040 a DC00 en pantalla
	ld a,(0dbc9h)		;63c5   ; 0FFh: se ve el registro
	or a			;63c8   ; cero?
	call nz,registro		;63c9   ; si se ve el registro, vuelve al tablero
	ld a,(0c3ffh)		;63cc   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	or a			;63cf   ; cero?
	jp z,anima_normal		;63d0   ; NORMAL
	dec a			;63d3
	jp z,anima_battle		;63d4   ; BATTLE
	jp anima_rpg		;63d7   ; RPG
anima_rpg:		; RPG: primero el combate, si come, y luego anda hasta alli
	ld de,(0c040h)		;63da   ; de donde sale la pieza, en letras; en el banco 7, contador
	call fila_columna		;63de   ; D = fila y E = columna en letras
	call que_hay		;63e1   ; A = la pieza de la fila B y la columna C
	ld (0c07fh),a		;63e4   ; la pieza que mueve
	ld de,(0dc00h)		;63e7   ; destino: columna y fila en letras
	call fila_columna		;63eb   ; D = fila y E = columna en letras
	ld a,b			;63ee
	ld (0c06ah),a		;63ef   ; alto del dibujo; fila; en 6AC0, ancho
	call casilla_a_vram		;63f2   ; donde esta el destino en la VRAM
	ld (0c070h),hl		;63f5   ; donde se pinta, en la VRAM
	call que_hay		;63f8   ; A = la pieza de la fila B y la columna C
	ld (0c06ch),a		;63fb   ; lo que hay alli
	ld hl,(0c070h)		;63fe   ; donde se pinta, en la VRAM
	ld de,00800h		;6401
	add hl,de			;6404
	ld (0c073h),hl		;6405   ; 16 lineas mas abajo, los pies
	ld a,(0c06ch)		;6408   ; la pieza que hay en el destino
	and 007h		;640b   ; solo la pieza, sin color ni marcas
	or a			;640d   ; cero?
	jp z,anima_rpg_anda		;640e   ; nada que comer
	dec a			;6411
	add a,a			;6412   ; dos bytes por entrada
	ld hl,05c08h		;6413   ; los dibujos de la que cae
	add a,l			;6416   ; suma A a HL
	ld l,a			;6417
	jr nc,anima_rpg_cae		;6418   ; Los de su color
	inc h			;641a   ; con el
anima_rpg_cae:		; Los de su color
	ld a,(0c06ch)		;641b   ; la pieza que hay en el destino
	bit 7,a		;641e   ; bit 7: negra?
	jr nz,anima_rpg_pies		;6420   ; Y los de sus pies
	ld a,00ch		;6422
	add a,l			;6424   ; suma A a HL
	ld l,a			;6425
	jr nc,anima_rpg_pies		;6426   ; Y los de sus pies
	inc h			;6428   ; con el
anima_rpg_pies:		; Y los de sus pies
	ld a,(0c06ch)		;6429   ; la pieza que hay en el destino
	and 007h		;642c   ; solo la pieza, sin color ni marcas
	cp 001h		;642e   ; el peon?
	jr nz,L_6437		;6430
	ld de,05cb2h		;6432   ; los del peon
	jr anima_rpg_combate		;6435
L_6437:
	ld de,05cc2h		;6437   ; los demas
anima_rpg_combate:		; Con su sonido
	ld a,(hl)			;643a   ; la direccion de la tabla
	inc hl			;643b
	ld h,(hl)			;643c
	ld l,a			;643d
	call fx_comer_rpg		;643e   ; el sonido de caer
anima_rpg_combate_paso:		; Un dibujo del combate, y otro, hasta el cero
	ld b,(hl)			;6441
	ld a,b			;6442
	inc hl			;6443
	or (hl)			;6444
	jp z,anima_rpg_anda		;6445   ; fin de la lista
	push hl			;6448
	push de			;6449
	ld e,b			;644a
	ld d,(hl)			;644b
	ld hl,(0c070h)		;644c   ; donde se pinta, en la VRAM
	ld a,008h		;644f
	ld (0c06bh),a		;6451   ; ancho del dibujo en bytes; en 6AC0, alto
	ld a,010h		;6454
	ld (0c06ah),a		;6456   ; alto del dibujo; fila; en 6AC0, ancho
	call pinta_dibujo		;6459   ; el cuerpo
	pop hl			;645c
	ld e,(hl)			;645d   ; la direccion de la tabla
	inc hl			;645e
	ld d,(hl)			;645f
	inc hl			;6460
	push hl			;6461
	ld hl,(0c073h)		;6462   ; los pies en la VRAM, o la lista de dibujos
	ld a,008h		;6465
	ld (0c06bh),a		;6467   ; ancho del dibujo en bytes; en 6AC0, alto
	ld a,004h		;646a   ; cuatro lineas
	ld (0c06ah),a		;646c   ; alto del dibujo; fila; en 6AC0, ancho
	call pinta_dibujo		;646f   ; los pies
	pop de			;6472
	ld hl,05000h		;6473   ; 20.480 vueltas de espera
anima_rpg_combate_espera:		; Espera
	dec hl			;6476
	ld a,h			;6477
	or l			;6478   ; HL es cero?
	jr nz,anima_rpg_combate_espera		;6479   ; Espera
	pop hl			;647b
	inc hl			;647c
	jr anima_rpg_combate_paso		;647d
vuelve_banco1_y_anda:		; Resto: nadie salta aqui
	call vuelve_banco1		;647f   ; Deja el banco 1
	jr $+26		;6482

; ----------------------------------------------------------------------
; DATOS tabla_pasos: El sonido de cada pieza al andar en el tablero RPG: las
;   seis negras y las seis blancas
;   0x6484..0x649c  (24 bytes)
DATA_tabla_pasos:
	defw 071bah,072b6h,0720ah,07356h,07305h,073a7h	; 6484
	defw 0720ah,072b6h,0720ah,0725ch,0725ch,0725ch	; 6490

; ======================================================================
; CODIGO 0x649c..0x6dac  (2320 bytes)
; ======================================================================


anima_rpg_anda:		; Busca el sonido de la que anda
	ld de,(0c040h)		;649c   ; de donde sale la pieza, en letras; en el banco 7, contador
	call fila_columna		;64a0   ; D = fila y E = columna en letras
	call que_hay		;64a3   ; A = la pieza de la fila B y la columna C
	ld a,(hl)			;64a6
	and 007h		;64a7   ; solo la pieza, sin color ni marcas
	add a,a			;64a9   ; dos bytes por entrada
	ld hl,06482h		;64aa   ; la tabla empieza por el peon, el tipo 1
	add a,l			;64ad   ; suma A a HL
	ld l,a			;64ae
	jr nc,anima_rpg_anda_color		;64af   ; Las blancas, seis mas alla
	inc h			;64b1   ; con el
anima_rpg_anda_color:		; Las blancas, seis mas alla
	ld a,(0c07fh)		;64b2   ; la pieza que mueve
	bit 7,a		;64b5   ; bit 7: negra?
	jr nz,anima_rpg_anda_suena		;64b7   ; Y lo toca
	ld a,00ch		;64b9
	add a,l			;64bb   ; suma A a HL
	ld l,a			;64bc
	jr nc,anima_rpg_anda_suena		;64bd   ; Y lo toca
	inc h			;64bf   ; con el
anima_rpg_anda_suena:		; Y lo toca
	ld a,(hl)			;64c0   ; la direccion de la tabla
	inc hl			;64c1
	ld h,(hl)			;64c2
	ld l,a			;64c3
	ld (0c077h),hl		;64c4   ; la rutina del sonido
	ld hl,anima_rpg_vacia		;64c7   ; vuelve ahi
	push hl			;64ca
	ld hl,(0c077h)		;64cb   ; la rutina del sonido
	jp (hl)			;64ce   ; el sonido de la pieza
anima_rpg_vacia:		; Vacia origen y destino y vuelve a pintar el tablero
	ld de,(0dc00h)		;64cf   ; destino: columna y fila en letras
	call fila_columna		;64d3   ; D = fila y E = columna en letras
	call que_hay		;64d6   ; A = la pieza de la fila B y la columna C
	ld a,(hl)			;64d9
	and 0f8h		;64da   ; sin pieza
	ld (hl),a			;64dc
	call pinta_tablero		;64dd   ; el tablero sin ella
	ld de,(0dc00h)		;64e0   ; destino: columna y fila en letras
	call fila_columna		;64e4   ; D = fila y E = columna en letras
	ld a,b			;64e7
	add a,a			;64e8
	add a,a			;64e9
	add a,b			;64ea
	add a,a			;64eb   ; por 10
	ld b,a			;64ec
	ld a,c			;64ed
	add a,a			;64ee
	add a,a			;64ef
	add a,c			;64f0
	add a,a			;64f1   ; por 10
	ld c,a			;64f2
	ld (0c07bh),bc		;64f3   ; a donde va: X en bytes, Y en pares de lineas
	ld de,(0c040h)		;64f7   ; de donde sale la pieza, en letras; en el banco 7, contador
	call fila_columna		;64fb   ; D = fila y E = columna en letras
	push bc			;64fe
	call que_hay		;64ff   ; A = la pieza de la fila B y la columna C
	ld a,(hl)			;6502
	and 0f8h		;6503   ; el origen, vacio
	ld (hl),a			;6505
	pop bc			;6506
	ld a,b			;6507
	add a,a			;6508
	add a,a			;6509
	add a,b			;650a
	add a,a			;650b   ; por 10
	ld b,a			;650c
	ld a,c			;650d
	add a,a			;650e
	add a,a			;650f
	add a,c			;6510
	add a,a			;6511   ; por 10
	ld c,a			;6512
	ld (0c079h),bc		;6513   ; de donde sale
	ld a,(0c07ah)		;6517   ; por donde va la pieza, Y
	add a,a			;651a   ; dos bytes por entrada
	ld l,a			;651b
	ld h,000h		;651c
	ld de,00080h		;651e
	call multiplica		;6521   ; por 128
	ld bc,00c17h		;6524   ; la esquina del tablero
	add hl,bc			;6527
	ld a,(0c079h)		;6528   ; por donde va la pieza, X
	add a,l			;652b   ; suma A a HL
	ld l,a			;652c
	jr nc,anima_rpg_lista		;652d   ; La lista de dibujos de andar de esa pieza
	inc h			;652f   ; con el
anima_rpg_lista:		; La lista de dibujos de andar de esa pieza
	ld (0c070h),hl		;6530   ; donde se pinta, en la VRAM
	ld a,(0c07fh)		;6533   ; la pieza que mueve
	and 007h		;6536   ; solo la pieza, sin color ni marcas
	add a,a			;6538   ; dos bytes por entrada
	ld hl,05b70h		;6539   ; empieza por el peon, el tipo 1
	add a,l			;653c   ; suma A a HL
	ld l,a			;653d
	jr nc,anima_rpg_lista_color		;653e   ; Las blancas, seis mas alla
	inc h			;6540   ; con el
anima_rpg_lista_color:		; Las blancas, seis mas alla
	ld a,(0c07fh)		;6541   ; la pieza que mueve
	bit 7,a		;6544   ; bit 7: negra?
	jr nz,anima_rpg_lista_pies		;6546   ; Y los pies
	ld a,00ch		;6548
	add a,l			;654a   ; suma A a HL
	ld l,a			;654b
	jr nc,anima_rpg_lista_pies		;654c   ; Y los pies
	inc h			;654e   ; con el
anima_rpg_lista_pies:		; Y los pies: dama, torre y rey llevan otros
	ld a,(hl)			;654f   ; la direccion de la tabla
	inc hl			;6550
	ld h,(hl)			;6551
	ld l,a			;6552
	ld (0c073h),hl		;6553   ; los pies en la VRAM, o la lista de dibujos
	push hl			;6556
	pop ix		;6557
	inc ix		;6559
	inc ix		;655b
	ld a,(0c07fh)		;655d   ; la pieza que mueve
	bit 7,a		;6560   ; bit 7: negra?
	jr nz,anima_rpg_lista_pies_2		;6562   ; Los demas
	ld a,(0c07fh)		;6564   ; la pieza que mueve
	and 007h		;6567   ; solo la pieza, sin color ni marcas
	cp 004h		;6569   ; torre, dama o rey?
	jr c,anima_rpg_lista_pies_2		;656b   ; Los demas
	ld de,05c9ah		;656d
	jr anima_rpg_lista_ya		;6570
anima_rpg_lista_pies_2:		; Los demas
	ld de,05cc2h		;6572
anima_rpg_lista_ya:		; Guarda las dos listas
	push de			;6575
	pop iy		;6576
	ld (0c075h),de		;6578   ; la lista de los pies
anima_rpg_paso:		; Un paso: primero en X
	ld bc,(0c079h)		;657c   ; por donde va la pieza, X
	ld (0c07dh),bc		;6580   ; donde estaba
	ld a,(0c07bh)		;6584   ; a donde va, X
	sub c			;6587   ; cuanto falta
	jr c,anima_rpg_izquierda		;6588   ; a la izquierda
	or a			;658a   ; cero?
	jr z,anima_rpg_vertical		;658b   ; ya esta en su columna
	jr anima_rpg_derecha		;658d
anima_rpg_izquierda:		; Dos puntos a la izquierda, borrando el rastro
	call borra_derecha		;658f   ; Repone la columna que deja al ir a la izquierda
	ld a,(0c079h)		;6592   ; por donde va la pieza, X
	dec a			;6595
	jr anima_rpg_x		;6596
anima_rpg_derecha:		; Dos puntos a la derecha
	call borra_izquierda		;6598   ; Repone el suelo de la columna que deja al ir a la derecha
	ld a,(0c079h)		;659b   ; por donde va la pieza, X
	inc a			;659e
anima_rpg_x:		; La columna nueva
	ld (0c079h),a		;659f   ; por donde va la pieza, X
anima_rpg_vertical:		; Y a la vez en Y
	ld bc,(0c07dh)		;65a2   ; donde estaba
	ld a,(0c07ch)		;65a6   ; a donde va, Y
	sub b			;65a9
	jr c,anima_rpg_arriba		;65aa   ; hacia arriba
	or a			;65ac   ; cero?
	jr z,anima_rpg_pinta		;65ad   ; Donde cae ahora
	jr anima_rpg_abajo		;65af
anima_rpg_arriba:		; Dos lineas hacia arriba
	call borra_abajo		;65b1   ; Repone las dos que deja al subir
	ld a,(0c07ah)		;65b4   ; por donde va la pieza, Y
	dec a			;65b7
	jr anima_rpg_y		;65b8
anima_rpg_abajo:		; Dos lineas hacia abajo
	call borra_arriba		;65ba   ; Repone las dos lineas que deja al bajar
	ld a,(0c07ah)		;65bd   ; por donde va la pieza, Y
	inc a			;65c0
anima_rpg_y:		; La linea nueva
	ld (0c07ah),a		;65c1   ; por donde va la pieza, Y
anima_rpg_pinta:		; Donde cae ahora
	ld a,(0c07ah)		;65c4   ; por donde va la pieza, Y
	add a,a			;65c7   ; dos bytes por entrada
	ld l,a			;65c8
	ld h,000h		;65c9
	ld de,00080h		;65cb
	call multiplica		;65ce   ; HL = HL x DE, 16 bits
	ld bc,00c17h		;65d1
	add hl,bc			;65d4
	ld a,(0c079h)		;65d5   ; por donde va la pieza, X
	add a,l			;65d8   ; suma A a HL
	ld l,a			;65d9
	jr nc,anima_rpg_pinta_ya		;65da   ; Pinta el cuerpo
	inc h			;65dc   ; con el
anima_rpg_pinta_ya:		; Pinta el cuerpo
	ld (0c070h),hl		;65dd   ; donde se pinta, en la VRAM
	push hl			;65e0
anima_rpg_cuerpo:		; El dibujo siguiente de la lista, que da la vuelta
	ld e,(ix+000h)		;65e1
	inc ix		;65e4
	ld d,(ix+000h)		;65e6
	inc ix		;65e9
	ld a,d			;65eb
	or e			;65ec
	jp nz,anima_rpg_cuerpo_ya		;65ed   ; 16 lineas
	ld ix,(0c073h)		;65f0   ; los pies en la VRAM, o la lista de dibujos
	jr anima_rpg_cuerpo		;65f4
anima_rpg_cuerpo_ya:		; 16 lineas
	pop hl			;65f6
	push hl			;65f7
	ld a,010h		;65f8
	ld (0c06ah),a		;65fa   ; alto del dibujo; fila; en 6AC0, ancho
	ld a,008h		;65fd
	ld (0c06bh),a		;65ff   ; ancho del dibujo en bytes; en 6AC0, alto
	call pinta_dibujo		;6602   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop hl			;6605
	ld de,00800h		;6606
	add hl,de			;6609
anima_rpg_pie:		; Y el de los pies
	ld e,(iy+000h)		;660a
	inc iy		;660d
	ld d,(iy+000h)		;660f
	inc iy		;6612
	ld a,e			;6614
	or d			;6615
	jr nz,anima_rpg_pie_ya		;6616   ; Cuatro lineas y cinco cuadros de espera
	ld iy,(0c075h)		;6618   ; la lista de los pies
	jr anima_rpg_pie		;661c
anima_rpg_pie_ya:		; Cuatro lineas y cinco cuadros de espera
	ld a,004h		;661e
	ld (0c06ah),a		;6620   ; alto del dibujo; fila; en 6AC0, ancho
	ld a,008h		;6623
	ld (0c06bh),a		;6625   ; ancho del dibujo en bytes; en 6AC0, alto
	call pinta_dibujo		;6628   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	call espera_cuadro		;662b   ; cinco cuadros por paso
	call espera_cuadro		;662e   ; Espera a la interrupcion siguiente
	call espera_cuadro		;6631   ; Espera a la interrupcion siguiente
	call espera_cuadro		;6634   ; Espera a la interrupcion siguiente
	call espera_cuadro		;6637   ; Espera a la interrupcion siguiente
	ld bc,(0c079h)		;663a   ; por donde va la pieza, X
	ld a,(0c07bh)		;663e   ; a donde va, X
	sub c			;6641
	jp nz,anima_rpg_paso		;6642   ; Un paso
	ld a,(0c07ch)		;6645   ; a donde va, Y
	sub b			;6648
	jr z,anima_rpg_fin		;6649   ; Ha llegado
	jp anima_rpg_paso		;664b   ; Un paso
anima_rpg_fin:		; Ha llegado
	call vuelve_banco1		;664e   ; Deja el banco 1
	jp fx_calla		;6651   ; Quita todos los efectos
borra_izquierda:		; Repone el suelo de la columna que deja al ir a la derecha
	ld hl,(0c070h)		;6654   ; donde se pinta, en la VRAM
borra_columna:		; Una columna de un byte, 20 lineas, con la baldosa BF80
	ld de,0bf80h		;6657
	ex de,hl			;665a
	ld a,000h		;665b
	call apunta_rom		;665d   ; Direccion de 18 bits A
	ex de,hl			;6660
	ld b,010h		;6661
borra_columna_16:		; Las 16 de arriba
	call 00171h		;6663   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,(de)			;6666
	call 0f090h		;6667   ; a la VRAM
	ld a,008h		;666a
	add a,e			;666c
	ld e,a			;666d
	jr nc,borra_columna_16b		;666e   ; Siguiente linea del dibujo
	inc d			;6670
borra_columna_16b:		; Siguiente linea del dibujo
	ld a,080h		;6671
	add a,l			;6673   ; suma A a HL
	ld l,a			;6674
	jr nc,borra_columna_16c		;6675   ; Siguiente linea de la pantalla
	inc h			;6677   ; con el
borra_columna_16c:		; Siguiente linea de la pantalla
	djnz borra_columna_16		;6678
	ld de,0bf80h		;667a
	ex de,hl			;667d
	ld a,000h		;667e
	call apunta_rom		;6680   ; Direccion de 18 bits A
	ex de,hl			;6683
	ld b,004h		;6684
borra_columna_4:		; Y las cuatro de los pies
	call 00171h		;6686   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,(de)			;6689
	call 0f090h		;668a   ; a la VRAM
	ld a,008h		;668d
	add a,e			;668f
	ld e,a			;6690
	jr nc,borra_columna_4b		;6691   ; Siguiente linea del dibujo
	inc d			;6693
borra_columna_4b:		; Siguiente linea del dibujo
	ld a,080h		;6694
	add a,l			;6696   ; suma A a HL
	ld l,a			;6697
	jr nc,borra_columna_4c		;6698   ; Siguiente linea de la pantalla
	inc h			;669a   ; con el
borra_columna_4c:		; Siguiente linea de la pantalla
	djnz borra_columna_4		;669b
	ret			;669d
borra_derecha:		; Repone la columna que deja al ir a la izquierda
	ld hl,(0c070h)		;669e   ; donde se pinta, en la VRAM
	ld a,007h		;66a1
	add a,l			;66a3   ; suma A a HL
	ld l,a			;66a4
	jr nc,borra_derecha_ya		;66a5   ; La misma rutina
	inc h			;66a7   ; con el
borra_derecha_ya:		; La misma rutina
	jr borra_columna		;66a8
borra_arriba:		; Repone las dos lineas que deja al bajar
	ld hl,(0c070h)		;66aa   ; donde se pinta, en la VRAM
borra_lineas:		; Dos lineas de la baldosa
	ld de,0bf80h		;66ad   ; el dibujo 0xBF80
	ld a,002h		;66b0
	ld (0c06ah),a		;66b2   ; alto del dibujo; fila; en 6AC0, ancho
	ld a,008h		;66b5
	ld (0c06bh),a		;66b7   ; ancho del dibujo en bytes; en 6AC0, alto
	call pinta_dibujo		;66ba   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	ret			;66bd
borra_abajo:		; Repone las dos que deja al subir
	ld hl,(0c070h)		;66be   ; donde se pinta, en la VRAM
	ld de,00900h		;66c1
	add hl,de			;66c4
	jr borra_lineas		;66c5
anima_battle:		; BATTLE: la explosion, si come, y la pieza salta de casilla en casilla
	ld de,(0c040h)		;66c7   ; de donde sale la pieza, en letras; en el banco 7, contador
	call fila_columna		;66cb   ; D = fila y E = columna en letras
	call que_hay		;66ce   ; A = la pieza de la fila B y la columna C
	ld (0c07fh),a		;66d1   ; la pieza que mueve
	ld de,(0dc00h)		;66d4   ; destino: columna y fila en letras
	call fila_columna		;66d8   ; D = fila y E = columna en letras
	ld a,b			;66db
	ld (0c06ah),a		;66dc   ; alto del dibujo; fila; en 6AC0, ancho
	call casilla_a_vram		;66df   ; HL = donde empieza en la VRAM la casilla de la fila B y la columna C
	ld (0c070h),hl		;66e2   ; donde se pinta, en la VRAM
	call que_hay		;66e5   ; A = la pieza de la fila B y la columna C
	ld (0c06ch),a		;66e8   ; lo que hay en el destino
	ld a,(0c06ch)		;66eb   ; la pieza que hay en el destino
	and 007h		;66ee   ; solo la pieza, sin color ni marcas
	or a			;66f0   ; cero?
	jr z,anima_battle_mueve		;66f1   ; nada que comer
	dec a			;66f3
	add a,a			;66f4   ; por dos, y tendria que ser por cuatro: la tabla lleva dos dibujos por pieza
	ld hl,05b20h		;66f5   ; los dibujos de la que cae
	add a,l			;66f8   ; suma A a HL
	ld l,a			;66f9
	jr nc,anima_battle_cae		;66fa   ; Suma 24 si es negra, y la tabla lleva las negras delante
	inc h			;66fc   ; con el
anima_battle_cae:		; Suma 24 si es negra, y la tabla lleva las negras delante: sale el color contrario
	ld a,(0c06ch)		;66fd   ; la pieza que hay en el destino
	bit 7,a		;6700   ; bit 7: negra?
	jr z,anima_battle_explota		;6702   ; Dos dibujos propios y dos comunes
	ld a,018h		;6704
	add a,l			;6706   ; suma A a HL
	ld l,a			;6707
	jr nc,anima_battle_explota		;6708   ; Dos dibujos propios y dos comunes
	inc h			;670a   ; con el
anima_battle_explota:		; Dos dibujos propios y dos comunes
	call fx_comer_battle		;670b   ; el sonido
	ld a,008h		;670e
	ld (0c06bh),a		;6710   ; ancho del dibujo en bytes; en 6AC0, alto
	ld a,010h		;6713
	ld (0c06ah),a		;6715   ; alto del dibujo; fila; en 6AC0, ancho
	ld b,002h		;6718
	call explosion		;671a   ; los dos suyos
	ld hl,05b52h		;671d   ; los dos ultimos
	ld b,002h		;6720
	call explosion		;6722   ; Pinta B dibujos seguidos de la lista HL
	ld hl,(0c070h)		;6725   ; donde se pinta, en la VRAM
	ld de,0aa00h		;6728   ; y la casilla vacia
	call pinta_dibujo		;672b   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	call vuelve_banco1		;672e   ; Deja el banco 1
anima_battle_mueve:		; Quita la pieza y la hace saltar
	ld de,(0dc00h)		;6731   ; destino: columna y fila en letras
	call fila_columna		;6735   ; D = fila y E = columna en letras
	ld (0c07bh),bc		;6738   ; destino
	ld de,(0c040h)		;673c   ; de donde sale la pieza, en letras; en el banco 7, contador
	call fila_columna		;6740   ; D = fila y E = columna en letras
	ld (0c079h),bc		;6743   ; origen
	call que_hay		;6747   ; A = la pieza de la fila B y la columna C
	ld (0c07fh),a		;674a   ; la pieza que mueve
	ld a,(hl)			;674d
	and 0f8h		;674e
	ld (hl),a			;6750
anima_battle_paso:		; Una casilla hacia el destino, en X, en Y o en las dos
	call fx_salto		;6751   ; el sonido del salto
	ld bc,(0c079h)		;6754   ; por donde va la pieza, X
	ld (0c07dh),bc		;6758   ; donde estaba
	ld a,(0c07bh)		;675c   ; a donde va, X
	sub c			;675f
	jr c,anima_battle_izquierda		;6760   ; a la izquierda
	or a			;6762   ; cero?
	jr z,anima_battle_vertical		;6763   ; Y la fila
	jr anima_battle_derecha		;6765
anima_battle_izquierda:		; Una columna menos
	ld a,(0c079h)		;6767   ; por donde va la pieza, X
	dec a			;676a
	jr anima_battle_x		;676b
anima_battle_derecha:		; Una mas
	ld a,(0c079h)		;676d   ; por donde va la pieza, X
	inc a			;6770
anima_battle_x:		; La columna nueva
	ld (0c079h),a		;6771   ; por donde va la pieza, X
anima_battle_vertical:		; Y la fila
	ld a,(0c07ch)		;6774   ; a donde va, Y
	sub b			;6777
	jr c,anima_battle_arriba		;6778   ; Una fila menos
	or a			;677a   ; cero?
	jr z,anima_battle_pinta		;677b   ; La pinta en la nueva y repone la de antes
	jr anima_battle_abajo		;677d
anima_battle_arriba:		; Una fila menos
	ld a,(0c07ah)		;677f   ; por donde va la pieza, Y
	dec a			;6782
	jr anima_battle_y		;6783
anima_battle_abajo:		; Una mas
	ld a,(0c07ah)		;6785   ; por donde va la pieza, Y
	inc a			;6788
anima_battle_y:		; La fila nueva
	ld (0c07ah),a		;6789   ; por donde va la pieza, Y
anima_battle_pinta:		; La pinta en la nueva y repone la de antes
	ld bc,(0c079h)		;678c   ; por donde va la pieza, X
	ld a,(0c07fh)		;6790   ; la pieza que mueve
	ld (0c06dh),a		;6793   ; la pieza que se pinta
	call pinta_battle_esta		;6796   ; Pinta la pieza C06D en la fila B y la columna C
	ld bc,(0c07dh)		;6799   ; donde estaba
	call pinta_battle_pieza		;679d   ; la casilla que deja
	ld bc,(0c079h)		;67a0   ; por donde va la pieza, X
	ld a,(0c07bh)		;67a4   ; a donde va, X
	sub c			;67a7
	jr nz,anima_battle_espera		;67a8   ; Entre salto y salto
	ld a,(0c07ch)		;67aa   ; a donde va, Y
	sub b			;67ad
	ret z			;67ae   ; ha llegado
anima_battle_espera:		; Entre salto y salto
	ld hl,06000h		;67af   ; el registro del mapper para 0x4000
anima_battle_espera_mas:		; 24.576 vueltas
	dec hl			;67b2
	ld a,h			;67b3
	or l			;67b4   ; HL es cero?
	jr nz,anima_battle_espera_mas		;67b5   ; 24.576 vueltas
	jr anima_battle_paso		;67b7
explosion:		; Pinta B dibujos seguidos de la lista HL
	push hl			;67b9
	ld e,(hl)			;67ba   ; la direccion de la tabla
	inc hl			;67bb
	ld d,(hl)			;67bc
	ex de,hl			;67bd
	ld a,000h		;67be
	call apunta_rom		;67c0   ; Direccion de 18 bits A
	ex de,hl			;67c3
	ld hl,(0c070h)		;67c4   ; donde se pinta, en la VRAM
	push bc			;67c7
	call pinta_dibujo		;67c8   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop bc			;67cb
	ld hl,04000h		;67cc   ; 16.384 vueltas de espera
explosion_espera:		; Espera
	dec hl			;67cf
	ld a,h			;67d0
	or l			;67d1   ; HL es cero?
	jr nz,explosion_espera		;67d2   ; Espera
	pop hl			;67d4
	inc hl			;67d5
	inc hl			;67d6
	djnz explosion		;67d7
	ret			;67d9
anima_normal:		; NORMAL: solo si come, la pieza comida se va apagando
	ld de,(0c040h)		;67da   ; de donde sale la pieza, en letras; en el banco 7, contador
	call fila_columna_girada		;67de   ; Lo mismo, contando si el tablero esta del reves
	call que_hay_girada		;67e1   ; Lo mismo con el tablero del reves
	ld (0c07fh),a		;67e4   ; la pieza que mueve
	ld de,(0dc00h)		;67e7   ; destino: columna y fila en letras
	call fila_columna_girada		;67eb   ; Lo mismo, contando si el tablero esta del reves
	ld a,b			;67ee
	ld (0c06ah),a		;67ef   ; alto del dibujo; fila; en 6AC0, ancho
	push bc			;67f2
	call casilla_a_vram		;67f3   ; HL = donde empieza en la VRAM la casilla de la fila B y la columna C
	ld (0c070h),hl		;67f6   ; donde se pinta, en la VRAM
	call que_hay_girada		;67f9   ; Lo mismo con el tablero del reves
	ld (0c06ch),a		;67fc   ; lo que hay en el destino
	and 007h		;67ff   ; solo la pieza, sin color ni marcas
	pop bc			;6801
	ld c,a			;6802
	or a			;6803   ; cero?
	jp z,fx_coger		;6804   ; no come: solo el sonido
	call fx_comer_normal		;6807   ; el sonido de comer
	ld b,008h		;680a   ; ocho pasos
desvanece:		; Un paso de los ocho
	push bc			;680c
	ld hl,(0c070h)		;680d   ; donde se pinta, en la VRAM
	ld c,010h		;6810   ; 16 lineas
desvanece_linea:		; Una linea de 16 puntos
	ld b,008h		;6812
desvanece_punto:		; Lee dos puntos y los sube un color, hasta el de la casilla
	push bc			;6814
	call 0016eh		;6815   ; BIOS NSETRD - Same function as SETRD (with 16-bit VRAM-address) | NSETRD
	call 0f093h		;6818   ; de la VRAM
	ld (0c06dh),a		;681b   ; la pieza que se pinta
	and 0f0h		;681e   ; el punto izquierdo
	cp 070h		;6820   ; del 7 en adelante ya no es de la pieza
	jr nc,desvanece_fondo		;6822   ; Ya es fondo
	or a			;6824   ; cero?
	jr z,desvanece_borde		;6825   ; En la fila de arriba las dos ultimas lineas son del canto del tablero
desvanece_sube:		; Un color mas
	add a,010h		;6827
	jr desvanece_derecho		;6829
desvanece_borde:		; En la fila de arriba las dos ultimas lineas son del canto del tablero
	ld a,(0c06ah)		;682b   ; alto del dibujo; fila; en 6AC0, ancho
	or a			;682e   ; cero?
	jr nz,desvanece_sube		;682f   ; Un color mas
	ld a,c			;6831
	cp 00eh		;6832
	jr c,desvanece_sube		;6834   ; Un color mas
	xor a			;6836
	jr desvanece_derecho		;6837
desvanece_fondo:		; Ya es fondo: el color de la casilla
	pop bc			;6839
	push bc			;683a
	ld a,(0c06ch)		;683b   ; la pieza que hay en el destino
	bit 6,a		;683e   ; casilla oscura?
	jr z,desvanece_clara_mira		;6840   ; Las dos ultimas lineas son de la casilla de encima
	ld a,c			;6842
	cp 00eh		;6843
	jr nc,desvanece_clara		;6845   ; 13
desvanece_oscura:		; 9: casilla oscura
	ld a,090h		;6847
	jr desvanece_derecho		;6849
desvanece_clara_mira:		; Las dos ultimas lineas son de la casilla de encima
	ld a,c			;684b
	cp 00eh		;684c
	jr nc,desvanece_oscura		;684e   ; 9
desvanece_clara:		; 13: casilla clara
	ld a,0d0h		;6850
desvanece_derecho:		; Y lo mismo con el punto derecho
	ld (0c072h),a		;6852   ; el punto izquierdo, ya cambiado
	ld a,(0c06ah)		;6855   ; alto del dibujo; fila; en 6AC0, ancho
	or a			;6858   ; cero?
	call z,desvanece_canto		;6859   ; En el canto del tablero no se toca
	ld a,(0c06dh)		;685c   ; la pieza que se pinta
	and 00fh		;685f   ; el nibble bajo
	cp 007h		;6861
	jr nc,desvanece_derecho_fondo		;6863   ; Como 6839
	or a			;6865   ; cero?
	jr z,desvanece_derecho_borde		;6866   ; Como 682B, para el derecho
desvanece_derecho_sube:		; Un color mas
	inc a			;6868
	jr desvanece_pon		;6869
desvanece_canto:		; En el canto del tablero no se toca
	ld a,c			;686b
	cp 00eh		;686c
	ret c			;686e
	xor a			;686f
	ld (0c072h),a		;6870   ; el punto izquierdo, ya cambiado
	ret			;6873
desvanece_derecho_borde:		; Como 682B, para el derecho
	ld a,(0c06ah)		;6874   ; alto del dibujo; fila; en 6AC0, ancho
	or a			;6877   ; cero?
	jr nz,desvanece_derecho_sube		;6878   ; Un color mas
	ld a,c			;687a
	cp 00eh		;687b
	jr c,desvanece_derecho_sube		;687d   ; Un color mas
	xor a			;687f
	jr desvanece_pon		;6880
desvanece_derecho_fondo:		; Como 6839
	pop bc			;6882
	push bc			;6883
	ld a,(0c06ch)		;6884   ; la pieza que hay en el destino
	bit 6,a		;6887   ; bit 6: casilla oscura?
	jr z,desvanece_derecho_mira		;6889   ; Como 684B
	ld a,c			;688b
	cp 00eh		;688c
	jr nc,desvanece_derecho_clara		;688e   ; 13
desvanece_derecho_oscura:		; 9
	ld a,009h		;6890
	jr desvanece_pon		;6892
desvanece_derecho_mira:		; Como 684B
	ld a,c			;6894
	cp 00eh		;6895
	jr nc,desvanece_derecho_oscura		;6897   ; 9
desvanece_derecho_clara:		; 13
	ld a,00dh		;6899
desvanece_pon:		; Junta los dos y los devuelve a la VRAM
	ld b,a			;689b
	ld a,(0c06ah)		;689c   ; alto del dibujo; fila; en 6AC0, ancho
	or a			;689f   ; cero?
	call z,desvanece_canto_derecho		;68a0   ; En el canto, nada
	ld a,(0c072h)		;68a3   ; el punto izquierdo, ya cambiado
	add a,b			;68a6
	push af			;68a7
	call 00171h		;68a8   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	pop af			;68ab
	call 0f090h		;68ac   ; a la VRAM
	inc hl			;68af
	pop bc			;68b0
	dec b			;68b1
	jp nz,desvanece_punto		;68b2   ; Lee dos puntos y los sube un color, hasta el de la casilla
	ld de,00078h		;68b5   ; a la linea siguiente
	add hl,de			;68b8
	dec c			;68b9
	jp nz,desvanece_linea		;68ba   ; Una linea de 16 puntos
	ld bc,01000h		;68bd   ; 4.096 vueltas de espera
desvanece_espera:		; Entre paso y paso
	dec bc			;68c0
	ld a,b			;68c1
	or c			;68c2   ; BC es cero?
	jr nz,desvanece_espera		;68c3   ; Entre paso y paso
	pop bc			;68c5
	dec b			;68c6
	jp nz,desvanece		;68c7   ; Un paso de los ocho
	ret			;68ca
desvanece_canto_derecho:		; En el canto, nada
	ld a,c			;68cb
	cp 00eh		;68cc
	ret c			;68ce
	ld b,000h		;68cf
	ret			;68d1

; ----------------------------------------------------------------------
; De letras a fila y columna
; ----------------------------------------------------------------------
fila_columna:		; D = fila y E = columna en letras; deja B = fila contando desde arriba y C = columna, de 0 a 7
	ld a,d			;68d2
	and 00fh		;68d3   ; el nibble bajo
	dec a			;68d5
	ld b,a			;68d6
	ld a,007h		;68d7
	sub b			;68d9   ; 7 menos la fila
	ld b,a			;68da
	ld a,e			;68db
	and 00fh		;68dc   ; el nibble bajo
	dec a			;68de   ; la columna
	ld c,a			;68df
	ret			;68e0
fila_columna_girada:		; Lo mismo, contando si el tablero esta del reves
	ld a,d			;68e1
	and 00fh		;68e2   ; el nibble bajo
	dec a			;68e4
	ld b,a			;68e5
	ld a,007h		;68e6
	sub b			;68e8
	ld b,a			;68e9
	ld a,e			;68ea
	and 00fh		;68eb   ; el nibble bajo
	dec a			;68ed
	ld c,a			;68ee
	ld a,(0dbc8h)		;68ef   ; 80h: tablero del reves
	or a			;68f2   ; cero?
	ret z			;68f3
	ld hl,00707h		;68f4   ; 7 menos cada una
	sbc hl,bc		;68f7
	ld b,h			;68f9
	ld c,l			;68fa
	ret			;68fb
que_hay:		; A = la pieza de la fila B y la columna C; HL, su sitio en la copia
	ld a,007h		;68fc
	sub b			;68fe
	ld b,000h		;68ff
	rlca			;6901   ; por ocho
	rlca			;6902
	rlca			;6903   ; por 8
	add a,c			;6904
	ld c,a			;6905
	ld hl,0db87h		;6906   ; la copia del tablero
	add hl,bc			;6909
	ld a,(hl)			;690a
	ret			;690b
que_hay_girada:		; Lo mismo con el tablero del reves
	ld a,007h		;690c
	sub b			;690e
	ld b,000h		;690f
	rlca			;6911
	rlca			;6912
	rlca			;6913   ; por 8
	add a,c			;6914
	ld c,a			;6915
	ld a,(0dbc8h)		;6916   ; 80h: tablero del reves
	or a			;6919   ; cero?
	jr z,que_hay_girada_ya		;691a   ; La lee
	ld hl,0003fh		;691c   ; 63 menos la casilla
	sbc hl,bc		;691f
	ld b,h			;6921
	ld c,l			;6922
que_hay_girada_ya:		; La lee
	ld hl,0db87h		;6923   ; la copia del tablero que se dibuja
	add hl,bc			;6926
	ld a,(hl)			;6927
	ret			;6928

; ----------------------------------------------------------------------
; Dibujar el tablero entero
; ----------------------------------------------------------------------
pinta_tablero:		; Pinta las 64 casillas del tablero elegido
	ld a,(0dbc9h)		;6929   ; 0FFh: se ve el registro
	or a			;692c   ; cero?
	jp nz,registro		;692d   ; si estaba el registro, vuelve al tablero
	call marca_casillas		;6930   ; casillas claras y oscuras
	ld a,(0c3ffh)		;6933   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	or a			;6936   ; cero?
	jp z,pinta_normal		;6937   ; NORMAL
	dec a			;693a
	jp z,pinta_battle		;693b   ; BATTLE
	jp pinta_rpg		;693e   ; RPG
pinta_rpg:		; Las ocho filas del RPG
	ld c,008h		;6941
pinta_rpg_fila:		; Las ocho columnas
	ld b,008h		;6943
pinta_rpg_casilla:		; Una casilla
	push bc			;6945
	dec b			;6946
	dec c			;6947
	call pinta_rpg_pieza		;6948   ; Una casilla del RPG
	pop bc			;694b
	djnz pinta_rpg_casilla		;694c
	dec c			;694e
	jr nz,pinta_rpg_fila		;694f   ; Las ocho columnas
	ret			;6951
pinta_rpg_pieza:		; Una casilla del RPG: 16 lineas de figura y 4 de pies
	push bc			;6952
	call que_hay		;6953   ; que pieza hay
	pop bc			;6956
	ld (0c06dh),a		;6957   ; la pieza que se pinta
	call casilla_a_vram		;695a   ; donde cae
	push hl			;695d
	ld a,(0c06dh)		;695e   ; la pieza que se pinta
	and 007h		;6961   ; solo la pieza, sin color ni marcas
	or a			;6963   ; cero?
	jr z,pinta_rpg_vacia		;6964   ; vacia
	dec a			;6966
	add a,a			;6967   ; dos bytes por entrada
	ld hl,05b72h		;6968   ; la lista de andar de esa pieza
	add a,l			;696b   ; suma A a HL
	ld l,a			;696c
	jr nc,pinta_rpg_color		;696d   ; Las blancas, seis mas alla
	inc h			;696f   ; con el
pinta_rpg_color:		; Las blancas, seis mas alla
	ld a,(0c06dh)		;6970   ; la pieza que se pinta
	bit 7,a		;6973   ; bit 7: negra?
	jr nz,pinta_rpg_primero		;6975   ; El primer dibujo de la lista
	ld a,00ch		;6977
	add a,l			;6979   ; suma A a HL
	ld l,a			;697a
	jr nc,pinta_rpg_ya		;697b   ; Salta tres instrucciones repetidas
	inc h			;697d   ; con el
pinta_rpg_ya:		; Salta tres instrucciones repetidas
	jr pinta_rpg_primero		;697e
pinta_rpg_resto:		; Resto: la misma eleccion de color, saltada
	bit 7,a		;6980   ; bit 7: negra?
	jr z,pinta_rpg_primero		;6982   ; El primer dibujo de la lista
	ld a,00ch		;6984
	add a,l			;6986   ; suma A a HL
	ld l,a			;6987
	jr nc,pinta_rpg_primero		;6988   ; El primer dibujo de la lista
	inc h			;698a   ; con el
pinta_rpg_primero:		; El primer dibujo de la lista
	ld a,(hl)			;698b   ; la direccion de la tabla
	inc hl			;698c
	ld h,(hl)			;698d
	ld l,a			;698e
pinta_rpg_dibujo:		; La figura
	ld e,(hl)			;698f   ; la direccion de la tabla
	inc hl			;6990
	ld d,(hl)			;6991
	pop hl			;6992
	push hl			;6993
	ld a,010h		;6994
	ld (0c06ah),a		;6996   ; alto del dibujo; fila; en 6AC0, ancho
	ld a,008h		;6999
	ld (0c06bh),a		;699b   ; ancho del dibujo en bytes; en 6AC0, alto
	call pinta_dibujo		;699e   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop hl			;69a1
	ld de,00800h		;69a2   ; 16 lineas mas abajo
	add hl,de			;69a5
pinta_rpg_pies:		; Los pies: las negras del 4 en adelante llevan otros
	ld a,(0c06dh)		;69a6   ; la pieza que se pinta
	bit 7,a		;69a9   ; bit 7: negra?
	jr nz,pinta_rpg_suelo		;69ab   ; O la baldosa
L_69AD:
	and 007h		;69ad   ; solo la pieza, sin color ni marcas
	cp 004h		;69af
	jr c,pinta_rpg_suelo		;69b1   ; O la baldosa
	ld de,0e080h		;69b3
	jr pinta_rpg_pies_ya		;69b6
pinta_rpg_pies_resto:		; Resto saltado
	bit 7,a		;69b8   ; bit 7: negra?
	jr z,pinta_rpg_suelo		;69ba   ; O la baldosa
	jr L_69AD		;69bc
pinta_rpg_suelo:		; O la baldosa
	ld de,0bf80h		;69be   ; el dibujo 0xBF80
pinta_rpg_pies_ya:		; Cuatro lineas
	ld a,004h		;69c1
	ld (0c06ah),a		;69c3   ; alto del dibujo; fila; en 6AC0, ancho
	ld a,008h		;69c6
	ld (0c06bh),a		;69c8   ; ancho del dibujo en bytes; en 6AC0, alto
	call pinta_dibujo		;69cb   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	call vuelve_banco1		;69ce   ; Deja el banco 1
	ret			;69d1
pinta_rpg_vacia:		; Casilla vacia
	ld hl,05cc2h		;69d2
	ld a,(0c06dh)		;69d5   ; la pieza que se pinta
	bit 6,a		;69d8   ; casilla oscura?
	jr z,pinta_rpg_dibujo		;69da   ; La figura
	pop hl			;69dc
	ld b,002h		;69dd   ; la oscura, dos medias baldosas
pinta_rpg_vacia_media:		; Media baldosa
	push bc			;69df
	push hl			;69e0
	ld de,0bf80h		;69e1   ; el dibujo 0xBF80
	ld a,008h		;69e4
	ld (0c06ah),a		;69e6   ; alto del dibujo; fila; en 6AC0, ancho
	ld a,008h		;69e9
	ld (0c06bh),a		;69eb   ; ancho del dibujo en bytes; en 6AC0, alto
	call pinta_dibujo		;69ee   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	pop hl			;69f1
	ld de,00400h		;69f2
	add hl,de			;69f5
	pop bc			;69f6
	djnz pinta_rpg_vacia_media		;69f7
	jr pinta_rpg_pies		;69f9
pinta_battle:		; Las ocho filas del BATTLE
	ld c,008h		;69fb
pinta_battle_fila:		; Las ocho columnas
	ld b,008h		;69fd
pinta_battle_casilla:		; Una casilla
	push bc			;69ff
	dec b			;6a00
	dec c			;6a01
	call pinta_battle_pieza		;6a02   ; Una casilla del BATTLE
	pop bc			;6a05
	djnz pinta_battle_casilla		;6a06
	dec c			;6a08
	jr nz,pinta_battle_fila		;6a09   ; Las ocho columnas
	ret			;6a0b
pinta_battle_pieza:		; Una casilla del BATTLE
	push bc			;6a0c
	call que_hay		;6a0d   ; A = la pieza de la fila B y la columna C
	pop bc			;6a10
	ld (0c06dh),a		;6a11   ; la pieza que se pinta
pinta_battle_esta:		; Pinta la pieza C06D en la fila B y la columna C
	call casilla_a_vram		;6a14   ; HL = donde empieza en la VRAM la casilla de la fila B y la columna C
	push hl			;6a17
	ld a,(0c06dh)		;6a18   ; la pieza que se pinta
	and 007h		;6a1b   ; solo la pieza, sin color ni marcas
	or a			;6a1d   ; cero?
	jr z,pinta_battle_vacia		;6a1e   ; vacia
	dec a			;6a20
	add a,a			;6a21   ; dos bytes por entrada
	ld hl,05b06h		;6a22   ; los dibujos de las piezas
	add a,l			;6a25   ; suma A a HL
	ld l,a			;6a26
	jr nc,pinta_battle_color		;6a27   ; Las blancas, seis mas alla
	inc h			;6a29   ; con el
pinta_battle_color:		; Las blancas, seis mas alla
	ld a,(0c06dh)		;6a2a   ; la pieza que se pinta
	bit 7,a		;6a2d   ; bit 7: negra?
	jr nz,pinta_battle_dibujo		;6a2f   ; 16x16
	ld a,00ch		;6a31
	add a,l			;6a33   ; suma A a HL
	ld l,a			;6a34
	jr nc,pinta_battle_ya		;6a35   ; Salta tres instrucciones repetidas
	inc h			;6a37   ; con el
pinta_battle_ya:		; Salta tres instrucciones repetidas
	jr pinta_battle_dibujo		;6a38
pinta_battle_resto:		; Resto saltado
	bit 7,a		;6a3a   ; bit 7: negra?
	jr z,pinta_battle_dibujo		;6a3c   ; 16x16
	ld a,00ch		;6a3e
	add a,l			;6a40   ; suma A a HL
	ld l,a			;6a41
	jr nc,pinta_battle_dibujo		;6a42   ; 16x16
	inc h			;6a44   ; con el
pinta_battle_dibujo:		; 16x16
	ld e,(hl)			;6a45   ; la direccion de la tabla
	inc hl			;6a46
	ld d,(hl)			;6a47
	pop hl			;6a48
	ld a,010h		;6a49
	ld (0c06ah),a		;6a4b   ; alto del dibujo; fila; en 6AC0, ancho
	ld a,008h		;6a4e
	ld (0c06bh),a		;6a50   ; ancho del dibujo en bytes; en 6AC0, alto
	call pinta_dibujo		;6a53   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	call vuelve_banco1		;6a56   ; Deja el banco 1
	ret			;6a59
pinta_battle_vacia:		; La casilla vacia
	ld hl,05b1eh		;6a5a
	jr pinta_battle_dibujo		;6a5d
pinta_normal:		; El NORMAL: nueve filas, porque cada pieza asoma por la casilla de encima
	ld c,008h		;6a5f
pinta_normal_fila:		; Ocho columnas
	ld b,009h		;6a61
pinta_normal_casilla:		; Una casilla
	push bc			;6a63
	dec b			;6a64
	dec c			;6a65
	call pinta_normal_pieza		;6a66   ; Una casilla del NORMAL
	pop bc			;6a69
	djnz pinta_normal_casilla		;6a6a
	dec c			;6a6c
	jr nz,pinta_normal_fila		;6a6d   ; Ocho columnas
	ret			;6a6f
pinta_normal_pieza:		; Una casilla del NORMAL: el dibujo de 16x16 y un marco de dos puntos
	ld a,b			;6a70
	ld (0c080h),a		;6a71   ; la fila que se pinta
	call casilla_a_vram		;6a74   ; donde cae
	push hl			;6a77
	push bc			;6a78
	ld a,b			;6a79
	cp 008h		;6a7a   ; la novena fila es el canto de delante
	jr nz,pinta_normal_que		;6a7c   ; Que pieza hay
	dec b			;6a7e
pinta_normal_que:		; Que pieza hay
	ld a,007h		;6a7f
	sub b			;6a81
	ld b,000h		;6a82
	rlca			;6a84
	rlca			;6a85
	rlca			;6a86   ; por 8
	add a,c			;6a87
	ld c,a			;6a88
	ld a,(0dbc8h)		;6a89   ; 80h: tablero del reves
	or a			;6a8c   ; tablero del reves?
	jr z,pinta_normal_que_ya		;6a8d   ; La lee
	ld hl,0003fh		;6a8f
	sbc hl,bc		;6a92
	ld b,h			;6a94
	ld c,l			;6a95
pinta_normal_que_ya:		; La lee
	ld hl,0db87h		;6a96   ; la copia del tablero que se dibuja
	add hl,bc			;6a99
	ld a,(hl)			;6a9a
	ld c,a			;6a9b
	ld (0c06dh),a		;6a9c   ; la pieza que se pinta
	and 007h		;6a9f   ; solo la pieza, sin color ni marcas
	or a			;6aa1   ; cero?
	jp z,pinta_normal_vacia		;6aa2   ; vacia
	dec a			;6aa5
	add a,a			;6aa6   ; dos bytes por entrada
	ld hl,05aa6h		;6aa7   ; los dibujos de las piezas
	add a,l			;6aaa   ; suma A a HL
	ld l,a			;6aab
	jr nc,pinta_normal_color		;6aac   ; Las negras, 24 bytes mas alla
	inc h			;6aae   ; con el
pinta_normal_color:		; Las negras, 24 bytes mas alla
	ld a,c			;6aaf
	bit 7,a		;6ab0   ; bit 7: negra?
	jr z,pinta_normal_casilla_color		;6ab2   ; Y en casilla oscura, 12 mas
	ld de,00018h		;6ab4
	add hl,de			;6ab7
pinta_normal_casilla_color:		; Y en casilla oscura, 12 mas
	bit 6,a		;6ab8   ; bit 6: casilla oscura?
	jr z,pinta_normal_fila_0		;6aba   ; En la fila de arriba van sin nada detras
	ld de,0000ch		;6abc
	add hl,de			;6abf
pinta_normal_fila_0:		; En la fila de arriba van sin nada detras: otros 48 mas alla
	pop bc			;6ac0
	push af			;6ac1
	ld a,b			;6ac2
	cp 008h		;6ac3
	jp z,pinta_normal_canto		;6ac5   ; el canto
	pop af			;6ac8
	ld a,b			;6ac9
	or a			;6aca   ; cero?
	jr nz,pinta_normal_dibujo		;6acb   ; El dibujo
	ld de,00030h		;6acd
	add hl,de			;6ad0
pinta_normal_dibujo:		; El dibujo
	ld e,(hl)			;6ad1   ; la direccion de la tabla
	inc hl			;6ad2
	ld d,(hl)			;6ad3
	ex de,hl			;6ad4
	ld a,000h		;6ad5
	call apunta_rom		;6ad7   ; Direccion de 18 bits A
	ex de,hl			;6ada
	pop hl			;6adb
	push hl			;6adc
	ld a,010h		;6add
	ld (0c06ah),a		;6adf   ; alto del dibujo; fila; en 6AC0, ancho
	ld a,008h		;6ae2
	ld (0c06bh),a		;6ae4   ; ancho del dibujo en bytes; en 6AC0, alto
	call pinta_dibujo		;6ae7   ; Copia a la VRAM HL el dibujo de la direccion DE de la ROM
	call vuelve_banco1		;6aea   ; Deja el banco 1
	pop hl			;6aed
	dec hl			;6aee
	ld a,(0c06dh)		;6aef   ; la pieza que se pinta
	bit 6,a		;6af2   ; bit 6: casilla oscura?
	jr z,pinta_normal_clara		;6af4   ; Los dos colores, al reves
	ld a,0ddh		;6af6   ; marco de color 13
	ld (0c06dh),a		;6af8   ; la pieza que se pinta
	ld a,099h		;6afb   ; 9
	ld (0c06ch),a		;6afd   ; la pieza que hay en el destino
	jr pinta_normal_marco		;6b00
pinta_normal_clara:		; Los dos colores, al reves
	ld a,0ddh		;6b02
	ld (0c06ch),a		;6b04   ; la pieza que hay en el destino
	ld a,099h		;6b07
	ld (0c06dh),a		;6b09   ; la pieza que se pinta
pinta_normal_marco:		; El marco: dos puntos a cada lado y cuatro lineas debajo
	ld a,00dh		;6b0c   ; 13 lineas
	ld (0c06ah),a		;6b0e   ; alto del dibujo; fila; en 6AC0, ancho
	ld a,(0c080h)		;6b11   ; la fila que se pinta
	or a			;6b14   ; cero?
	jp z,pinta_normal_primera		;6b15   ; primera fila
	cp 008h		;6b18
	jp z,pinta_normal_ultima		;6b1a   ; la ultima
pinta_normal_lado:		; Tres lineas con el color de la casilla de detras
	ld d,003h		;6b1d
pinta_normal_lado_linea:		; Los dos lados
	push hl			;6b1f
	call 00171h		;6b20   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,(0c06dh)		;6b23   ; la pieza que se pinta
	call 0f090h		;6b26   ; a la VRAM
	ld a,009h		;6b29
	add a,l			;6b2b   ; suma A a HL
	ld l,a			;6b2c
	jr nc,pinta_normal_lado_der		;6b2d   ; El derecho
	inc h			;6b2f   ; con el
pinta_normal_lado_der:		; El derecho
	call 00171h		;6b30   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,(0c06dh)		;6b33   ; la pieza que se pinta
	call 0f090h		;6b36   ; a la VRAM
	pop hl			;6b39
	ld bc,00080h		;6b3a
	add hl,bc			;6b3d
	dec d			;6b3e
	jr nz,pinta_normal_lado_linea		;6b3f   ; Los dos lados
	ld a,(0c06ah)		;6b41   ; alto del dibujo; fila; en 6AC0, ancho
	ld d,a			;6b44
pinta_normal_lado_2:		; Las demas, con el de la casilla
	push hl			;6b45
	call 00171h		;6b46   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,(0c06ch)		;6b49   ; la pieza que hay en el destino
	call 0f090h		;6b4c   ; a la VRAM
	ld a,009h		;6b4f
	add a,l			;6b51   ; suma A a HL
	ld l,a			;6b52
	jr nc,pinta_normal_lado_2_der		;6b53   ; El derecho
	inc h			;6b55   ; con el
pinta_normal_lado_2_der:		; El derecho
	call 00171h		;6b56   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,(0c06ch)		;6b59   ; la pieza que hay en el destino
	call 0f090h		;6b5c   ; a la VRAM
	pop hl			;6b5f
	add hl,bc			;6b60
	dec d			;6b61
	jr nz,pinta_normal_lado_2		;6b62   ; Las demas, con el de la casilla
	ld a,(0c06ah)		;6b64   ; alto del dibujo; fila; en 6AC0, ancho
	cp 003h		;6b67   ; el canto no lleva mas
	jr z,L_6B81		;6b69
	ld de,00080h		;6b6b
	ld c,004h		;6b6e   ; cuatro lineas debajo
pinta_normal_debajo:		; Una linea de 20 puntos
	ld b,00ah		;6b70
	call 00171h		;6b72   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
pinta_normal_debajo_byte:		; Dos puntos
	ld a,(0c06ch)		;6b75   ; la pieza que hay en el destino
	call 0f090h		;6b78   ; a la VRAM
	djnz pinta_normal_debajo_byte		;6b7b
	add hl,de			;6b7d
	dec c			;6b7e
	jr nz,pinta_normal_debajo		;6b7f   ; Una linea de 20 puntos
L_6B81:
	ret			;6b81
pinta_normal_vacia:		; Los dibujos de la casilla vacia
	ld hl,05a9ah		;6b82
	ld a,c			;6b85
	bit 6,a		;6b86   ; bit 6: casilla oscura?
	jr z,pinta_normal_vacia_fila		;6b88   ; Segun la fila
	inc hl			;6b8a
	inc hl			;6b8b
pinta_normal_vacia_fila:		; Segun la fila
	pop bc			;6b8c
	push af			;6b8d
	ld a,b			;6b8e
	or a			;6b8f   ; la de arriba
	jr z,pinta_normal_vacia_ya		;6b90   ; A pintarla
	cp 008h		;6b92   ; el canto
	jr z,pinta_normal_canto		;6b94   ; El canto de delante
	ld a,004h		;6b96
	add a,l			;6b98   ; suma A a HL
	ld l,a			;6b99
	jr nc,pinta_normal_vacia_ya		;6b9a   ; A pintarla
	inc h			;6b9c   ; con el
pinta_normal_vacia_ya:		; A pintarla
	pop af			;6b9d
	jp pinta_normal_dibujo		;6b9e   ; El dibujo
pinta_normal_canto:		; El canto de delante
	ld hl,05aa2h		;6ba1
	pop af			;6ba4
	bit 6,a		;6ba5   ; bit 6: casilla oscura?
	jr z,pinta_normal_canto_ya		;6ba7   ; A pintarlo
	inc hl			;6ba9
	inc hl			;6baa
pinta_normal_canto_ya:		; A pintarlo
	jp pinta_normal_dibujo		;6bab   ; El dibujo
pinta_normal_primera:		; En la primera fila detras no hay nada: color 0
	xor a			;6bae
	ld (0c06dh),a		;6baf   ; la pieza que se pinta
	jp pinta_normal_lado		;6bb2   ; Tres lineas con el color de la casilla de detras
pinta_normal_ultima:		; El canto: tres lineas mas oscuras
	ld a,003h		;6bb5
	ld (0c06ah),a		;6bb7   ; alto del dibujo; fila; en 6AC0, ancho
	ld a,(0c06ch)		;6bba   ; la pieza que hay en el destino
	ld (0c06dh),a		;6bbd   ; la pieza que se pinta
	cp 0ddh		;6bc0
	jr z,pinta_normal_ultima_clara		;6bc2   ; 11
	ld a,088h		;6bc4   ; 8
pinta_normal_ultima_ya:		; Con ese color
	ld (0c06ch),a		;6bc6   ; la pieza que hay en el destino
	jp pinta_normal_lado		;6bc9   ; Tres lineas con el color de la casilla de detras
pinta_normal_ultima_clara:		; 11
	ld a,0bbh		;6bcc
	jr pinta_normal_ultima_ya		;6bce
casilla_a_vram:		; HL = donde empieza en la VRAM la casilla de la fila B y la columna C
	push bc			;6bd0
	ld a,b			;6bd1
	ld hl,00000h		;6bd2
	or a			;6bd5   ; cero?
	jr z,casilla_a_vram_columna		;6bd6   ; Y la columna
	ld de,00a00h		;6bd8   ; 20 lineas por fila
casilla_a_vram_fila:		; Suma filas
	add hl,de			;6bdb
	djnz casilla_a_vram_fila		;6bdc
casilla_a_vram_columna:		; Y la columna
	ex de,hl			;6bde
	ld hl,00c17h		;6bdf   ; la esquina: X = 46, Y = 24
	add hl,de			;6be2
	pop bc			;6be3
	push bc			;6be4
	ld a,c			;6be5
	add a,a			;6be6   ; dos bytes por entrada
	ld c,a			;6be7
	add a,a			;6be8
	add a,a			;6be9   ; por 4
	add a,c			;6bea   ; diez bytes, 20 puntos
	add a,l			;6beb   ; suma A a HL
	ld l,a			;6bec
	jr nc,casilla_a_vram_fin		;6bed   ; Lista
	inc h			;6bef   ; con el
casilla_a_vram_fin:		; Lista
	pop bc			;6bf0
	ret			;6bf1
sin_uso_gira_casilla_vram:		; Resto: girar la casilla si el tablero esta del reves
	ld a,(0dbc8h)		;6bf2   ; 80h: tablero del reves
	or a			;6bf5   ; cero?
	jr z,casilla_a_sprite		;6bf6   ; B y C a la Y y la X del marco del cursor
	ld hl,00707h		;6bf8
	sbc hl,bc		;6bfb
	ld b,h			;6bfd
	ld c,l			;6bfe
casilla_a_sprite:		; B y C a la Y y la X del marco del cursor
	ld a,c			;6bff
	add a,a			;6c00
	add a,a			;6c01   ; por 4
	ld c,a			;6c02
	add a,a			;6c03
	add a,a			;6c04   ; por 4
	add a,c			;6c05
	ld c,02eh		;6c06   ; por 20, mas 46
	add a,c			;6c08
	ld c,a			;6c09
	ld a,b			;6c0a
	add a,a			;6c0b
	add a,a			;6c0c   ; por 4
	ld b,a			;6c0d
	add a,a			;6c0e
	add a,a			;6c0f   ; por 4
	add a,b			;6c10
	ld b,018h		;6c11   ; por 20, mas 24
	add a,b			;6c13
	ld b,a			;6c14
	ret			;6c15

; ----------------------------------------------------------------------
; El cursor, con sprites
; ----------------------------------------------------------------------
pinta_cursor:		; Pinta el cursor del tablero que toque
	ld a,(0c3ffh)		;6c16   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	or a			;6c19   ; cero?
	jr z,cursor_suelto		;6c1a   ; NORMAL
	jp cursor_marco		;6c1c   ; BATTLE y RPG
cursor_suelto:		; NORMAL: un marco que va punto a punto
	ld a,(0c5ddh)		;6c1f   ; que bando lleva el ordenador
	ld hl,0c5dch		;6c22   ; de quien es el turno: 0 blancas, 80h negras
	xor (hl)			;6c25   ; le toca al ordenador?
	jr nz,cursor_suelto_ya		;6c26   ; Eligiendo pieza, el marco solo
	ld a,(0c3fch)		;6c28   ; 0 contra el ordenador, 0FFh contra otro jugador
	or a			;6c2b   ; contra otro jugador siempre se ve
	jr nz,cursor_suelto_ya		;6c2c   ; Eligiendo pieza, el marco solo
	ret			;6c2e
cursor_suelto_ya:		; Eligiendo pieza, el marco solo
	ld a,(0dbdch)		;6c2f   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	cp 001h		;6c32
	jr nz,cursor_suelto_lleva		;6c34   ; Con la pieza cogida
	ld bc,(0c06eh)		;6c36   ; la X del marco
	ld d,b			;6c3a
	ld e,c			;6c3b
	ld b,020h		;6c3c   ; el dibujo del marco
	xor a			;6c3e
	ld c,007h		;6c3f   ; blanca
	call pon_sprite		;6c41   ; Sprite A en Y = D, X = E, con el dibujo B y el color C
	ld a,001h		;6c44   ; sin mas sprites
	call quita_resto_sprites		;6c46   ; Aparta los sprites del A al 15
	ret			;6c49
cursor_suelto_lleva:		; Con la pieza cogida: marco en el origen y la silueta de la pieza, que se mueve
	cp 002h		;6c4a
	ret nz			;6c4c
	ld de,(0dbfdh)		;6c4d   ; origen: columna y fila en letras
	call fila_columna_girada		;6c51   ; Lo mismo, contando si el tablero esta del reves
	push bc			;6c54
	call que_hay_girada		;6c55   ; Lo mismo con el tablero del reves
	ld (0c06ch),a		;6c58   ; la pieza que hay en el destino
	pop bc			;6c5b
	call casilla_a_sprite		;6c5c   ; B y C a la Y y la X del marco del cursor
	ld d,b			;6c5f
	ld e,c			;6c60
	ld b,020h		;6c61   ; dibujo 32
	xor a			;6c63
	ld c,007h		;6c64   ; color 7
	call pon_sprite		;6c66   ; el marco
	ld bc,(0c06eh)		;6c69   ; la X del marco
	ld a,(0c06ch)		;6c6d   ; la pieza que hay en el destino
	and 007h		;6c70   ; la pieza
	add a,a			;6c72   ; un dibujo por pieza
	add a,a			;6c73   ; por 4
	ld d,b			;6c74
	ld e,c			;6c75
	ld b,a			;6c76
	ld a,001h		;6c77   ; sprite 1
	ld c,007h		;6c79   ; color 7
	call pon_sprite		;6c7b   ; la silueta
	ld a,002h		;6c7e
	call quita_resto_sprites		;6c80   ; Aparta los sprites del A al 15
	ret			;6c83
cursor_marco:		; BATTLE y RPG
	ld a,(0c5ddh)		;6c84   ; que bando lleva el ordenador
	ld hl,0c5dch		;6c87   ; de quien es el turno: 0 blancas, 80h negras
	xor (hl)			;6c8a   ; bit 7: distinto color?
	jr nz,cursor_marco_ya		;6c8b   ; Eligiendo pieza, un marco
	ld a,(0c3fch)		;6c8d   ; 0 contra el ordenador, 0FFh contra otro jugador
	or a			;6c90   ; cero?
	jr nz,cursor_marco_ya		;6c91   ; Eligiendo pieza, un marco
	ret			;6c93
cursor_marco_ya:		; Eligiendo pieza, un marco
	ld a,(0dbdch)		;6c94   ; el cursor: 0 no, 1 eligiendo pieza, 2 destino
	cp 001h		;6c97
	jr nz,cursor_marco_dos		;6c99   ; Y con ella cogida, dos
	ld de,(0dbfdh)		;6c9b   ; origen: columna y fila en letras
	call fila_columna		;6c9f   ; D = fila y E = columna en letras
	call casilla_a_sprite		;6ca2   ; B y C a la Y y la X del marco del cursor
	ld d,b			;6ca5
	ld e,c			;6ca6
	ld b,020h		;6ca7   ; el marco
	ld a,(0c03bh)		;6ca9   ; color de los letreros; en el banco 7, opcion o cuenta
	ld c,a			;6cac
	xor a			;6cad
	call pon_sprite		;6cae   ; Sprite A en Y = D, X = E, con el dibujo B y el color C
	ld a,001h		;6cb1
	call quita_resto_sprites		;6cb3   ; Aparta los sprites del A al 15
	ret			;6cb6
cursor_marco_dos:		; Y con ella cogida, dos
	cp 002h		;6cb7
	jp nz,L_6D4D		;6cb9
senala_jugada:		; Un marco en el origen y otro en el destino
	ld de,(0dbfdh)		;6cbc   ; el origen
	ld a,(0c3ffh)		;6cc0   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	or a			;6cc3   ; cero?
	jr z,senala_normal		;6cc4   ; En el NORMAL cuenta si el tablero esta del reves
	call fila_columna		;6cc6   ; D = fila y E = columna en letras
	call casilla_a_sprite		;6cc9   ; B y C a la Y y la X del marco del cursor
	jr senala_origen		;6ccc
senala_normal:		; En el NORMAL cuenta si el tablero esta del reves
	call fila_columna_girada		;6cce   ; Lo mismo, contando si el tablero esta del reves
	call casilla_a_sprite		;6cd1   ; B y C a la Y y la X del marco del cursor
senala_origen:		; El primer marco
	ld d,b			;6cd4
	ld e,c			;6cd5
	ld b,020h		;6cd6   ; dibujo 32
	ld a,(0c03bh)		;6cd8   ; color de los letreros; en el banco 7, opcion o cuenta
	ld c,a			;6cdb
	xor a			;6cdc
	call pon_sprite		;6cdd   ; Sprite A en Y = D, X = E, con el dibujo B y el color C
	ld de,(0dc00h)		;6ce0   ; el destino
	ld a,(0c3ffh)		;6ce4   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	or a			;6ce7   ; cero?
	jr z,senala_normal_destino		;6ce8   ; Tambien girado
	call fila_columna		;6cea   ; D = fila y E = columna en letras
	push bc			;6ced
	call que_hay		;6cee   ; A = la pieza de la fila B y la columna C
	pop bc			;6cf1
	jr senala_destino		;6cf2
senala_normal_destino:		; Tambien girado
	call fila_columna_girada		;6cf4   ; Lo mismo, contando si el tablero esta del reves
	push bc			;6cf7
	call que_hay_girada		;6cf8   ; Lo mismo con el tablero del reves
	pop bc			;6cfb
senala_destino:		; El segundo marco: en BATTLE cambia si hay algo que comer
	ld (0c06ch),a		;6cfc   ; la pieza que hay en el destino
	call casilla_a_sprite		;6cff   ; B y C a la Y y la X del marco del cursor
	ld a,(0c3ffh)		;6d02   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	dec a			;6d05
	jr nz,senala_otros		;6d06   ; 20h
	ld a,(0c06ch)		;6d08   ; la pieza que hay en el destino
	and 007h		;6d0b   ; solo la pieza, sin color ni marcas
	ld a,01ch		;6d0d   ; casilla vacia: el marco redondo
	jr z,senala_ya		;6d0f   ; Lo pone
	ld a,(0c5dch)		;6d11   ; de quien es el turno: 0 blancas, 80h negras
	or a			;6d14   ; cero?
	jr nz,senala_negras		;6d15   ; Lo mismo cuando mueven negras
	ld a,(0c06ch)		;6d17   ; la pieza que hay en el destino
	and 080h		;6d1a
	ld hl,0c5dch		;6d1c   ; de quien es el turno: 0 blancas, 80h negras
	xor (hl)			;6d1f   ; pieza propia o contraria?
	jr nz,senala_comer		;6d20   ; 24h
	ld a,01ch		;6d22
	jr senala_ya		;6d24
senala_negras:		; Lo mismo cuando mueven negras
	ld a,(0c06ch)		;6d26   ; la pieza que hay en el destino
	and 080h		;6d29
	ld hl,0c5dch		;6d2b   ; de quien es el turno: 0 blancas, 80h negras
	xor (hl)			;6d2e   ; bit 7: distinto color?
	jr nz,senala_comer		;6d2f   ; 24h
	ld a,01ch		;6d31
	jr senala_ya		;6d33
senala_comer:		; 24h: «LOCK ON»
	ld a,024h		;6d35
	jr senala_ya		;6d37
senala_otros:		; 20h: el marco de siempre
	ld a,020h		;6d39
senala_ya:		; Lo pone
	ld d,b			;6d3b
	ld e,c			;6d3c
	ld b,a			;6d3d
	ld a,(0c03bh)		;6d3e   ; color de los letreros; en el banco 7, opcion o cuenta
	ld c,a			;6d41
	ld a,001h		;6d42   ; sprite 1
	call pon_sprite		;6d44   ; Sprite A en Y = D, X = E, con el dibujo B y el color C
	ld a,002h		;6d47
	call quita_resto_sprites		;6d49   ; Aparta los sprites del A al 15
	ret			;6d4c
L_6D4D:
	ret			;6d4d
parpadeo:		; Al dar jaque, el borde y el color 0 cambian al azar diez veces, cada tres cuadros
	xor a			;6d4e
	ld ix,00149h		;6d4f   ; GETPLT: el color 0 de ahora
	call 0015fh		;6d53   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	ld (0c081h),bc		;6d56   ; el color 0 de antes
	ld b,00ah		;6d5a   ; diez veces
parpadeo_vez:		; Un color al azar
	call azar		;6d5c   ; A = numero al azar
	and 00fh		;6d5f   ; azul
	ld e,a			;6d61
	call azar		;6d62   ; rojo y azul...
	ld d,000h		;6d65
	ld ix,0014dh		;6d67   ; SETPLT
	call 0015fh		;6d6b   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	call espera_cuadro		;6d6e   ; tres cuadros
	call espera_cuadro		;6d71   ; Espera a la interrupcion siguiente
	call espera_cuadro		;6d74   ; Espera a la interrupcion siguiente
	djnz parpadeo_vez		;6d77
	ld a,(0c081h)		;6d79   ; y vuelve el de antes
	ld e,a			;6d7c
	ld a,(0c082h)		;6d7d   ; su verde
	ld d,000h		;6d80
	ld ix,0014dh		;6d82   ; SETPLT de la SUB-ROM
	call 0015fh		;6d86   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	ret			;6d89

; ----------------------------------------------------------------------
; La RAM del ajedrez
; ----------------------------------------------------------------------
pon_variables:		; Borra C400-DC6B y reparte las tablas empaquetadas
	ld hl,0c400h		;6d8a   ; las variables del ajedrez
	ld bc,0186ch		;6d8d   ; 6.252 bytes
pon_variables_borra:		; Todo a cero
	ld (hl),000h		;6d90
	inc hl			;6d92
	dec bc			;6d93
	ld a,b			;6d94
	or c			;6d95   ; BC es cero?
	jr nz,pon_variables_borra		;6d96   ; Todo a cero
	ld hl,06dach		;6d98   ; los trozos
pon_variables_trozo:		; Cada trozo: direccion, cuantos bytes y los bytes; direccion 0, el final
	ld e,(hl)			;6d9b   ; la direccion de la tabla
	inc hl			;6d9c
	ld d,(hl)			;6d9d
	ld a,d			;6d9e
	or e			;6d9f
	ret z			;6da0
	inc hl			;6da1
	ld b,(hl)			;6da2
	inc hl			;6da3
pon_variables_byte:		; Los copia
	ld a,(hl)			;6da4
	inc hl			;6da5
	ld (de),a			;6da6
	inc de			;6da7
	djnz pon_variables_byte		;6da8
	jr pon_variables_trozo		;6daa

; ----------------------------------------------------------------------
; DATOS var_aperturas: A C440: las cuatro primeras jugadas (8727): e2-e4 y
;   d2-d4 para las blancas, e7-e5 y d7-d5 para las negras. El tercer byte de
;   cada una no se lee
;   0x6dac..0x6dbb  (15 bytes)
DATA_var_aperturas:
	defb 040h,0c4h,00ch	; 6dac
	defb 023h,037h,010h	; 6daf
	defb 022h,036h,010h	; 6db2
	defb 055h,041h,010h	; 6db5
	defb 054h,040h,010h	; 6db8

; ----------------------------------------------------------------------
; DATOS var_tablas: A C480: hacia donde anda cada pieza (de la 0 a la 24),
;   donde empieza cada tipo, cuantas tiene, lo que vale y la fila inicial
;   0x6dbb..0x6df3  (56 bytes)
DATA_var_tablas:
	defb 080h,0c4h,035h,000h	; 6dbb
	defb 009h,00bh,0f5h,0f7h,00ah,0f6h,001h,0ffh	; 6dbf  ........
	defb 0ebh,0f4h,008h,013h,015h,00ch,0f8h,0edh	; 6dc7  ........
	defb 00ah,00ah,00bh,009h,0f6h,0f6h,0f5h,0f7h	; 6dcf  ........
	defb 014h,010h,008h,000h,004h,000h,000h	; 6dd7
	defb 004h,004h,008h,004h,004h,008h,008h	; 6dde
	defb 002h,006h,007h,00ah,012h,014h	; 6de5
	defb 004h,002h,003h,005h,006h,003h,002h,004h	; 6deb  ........

; ----------------------------------------------------------------------
; DATOS var_reyes: A C54F: las casillas de los reyes (4B3C las cambia) y el
;   0FFh que cierra la lista
;   0x6df3..0x6df9  (6 bytes)
DATA_var_reyes:
	defb 04fh,0c5h,003h,018h,05fh,0ffh	; 6df3

; ----------------------------------------------------------------------
; DATOS var_turno: A C5DA: de quien es el turno y que bando lleva el ordenador
;   0x6df9..0x6e02  (9 bytes)
DATA_var_turno:
	defb 0dah,0c5h,006h,0beh,000h,000h,080h,000h,02eh	; 6df9  .........

; ----------------------------------------------------------------------
; DATOS var_punteros: A C603: los bytes altos, todos C5h, de los indices de
;   una casilla
;   0x6e02..0x6e1c  (26 bytes)
DATA_var_punteros:
	defb 003h,0c6h,017h,0c5h,000h,0c5h,000h,0c5h,000h,0c5h,000h,0c5h,000h,0c5h,000h,0c5h	; 6e02  ................
	defb 000h,0c5h,000h,0c5h,000h,0c5h,000h,0c5h,07ah,0c5h	; 6e12  ........z.

; ----------------------------------------------------------------------
; DATOS var_libre: A C622: el sitio libre de las listas
;   0x6e1c..0x6e21  (5 bytes)
DATA_var_libre:
	defb 022h,0c6h,002h,036h,0c6h	; 6e1c

; ----------------------------------------------------------------------
; DATOS var_casillas_perdidas: A D672: son las 14 casillas que le faltan a la
;   tabla de D700 (primera fila y a2-d2); tendrian que ir a D6F2. Un bit
;   cambiado, 72h por F2h, las deja donde nadie las lee
;   0x6e21..0x6e32  (17 bytes)
DATA_var_casillas_perdidas:
	defb 072h,0d6h,00eh,002h,002h,003h,004h,004h,003h,002h,002h,002h,002h,002h,003h,004h	; 6e21  r...............
	defb 004h	; 6e31

; ----------------------------------------------------------------------
; DATOS var_casillas_blancas: A D700: cuanto vale cada casilla para las
;   blancas (D6DD + casilla)
;   0x6e32..0x6e73  (65 bytes)
DATA_var_casillas_blancas:
	defb 000h,0d7h,03eh,004h,004h,003h,002h,002h,001h,002h,003h,004h,004h,004h,004h,003h	; 6e32  ..>.............
	defb 002h,001h,001h,002h,003h,004h,005h,005h,004h,003h,002h,001h,000h,001h,002h,003h	; 6e42  ................
	defb 004h,004h,003h,002h,001h,000h,000h,001h,002h,003h,003h,003h,003h,002h,001h,000h	; 6e52  ................
	defb 000h,000h,001h,002h,002h,002h,002h,001h,000h,000h,000h,000h,000h,001h,002h,002h	; 6e62  ................
	defb 001h	; 6e72

; ----------------------------------------------------------------------
; DATOS var_casillas_negras: A D76C, D775 y D843: lo mismo para las negras
;   (D755 + casilla)
;   0x6e73..0x6ec4  (81 bytes)
DATA_var_casillas_negras:
	defb 06ch,0d7h,004h,001h,002h,002h,001h,075h,0d7h,043h,001h,002h,002h,002h,002h,001h	; 6e73  l......u.C......
	defb 000h,000h,000h,001h,002h,003h,003h,003h,003h,002h,001h,000h,000h,001h,002h,003h	; 6e83  ................
	defb 004h,004h,003h,002h,001h,001h,001h,002h,003h,004h,005h,005h,004h,003h,002h,001h	; 6e93  ................
	defb 001h,002h,003h,004h,004h,004h,004h,003h,002h,001h,001h,002h,003h,004h,004h,004h	; 6ea3  ................
	defb 004h,003h,002h,002h,002h,002h,002h,003h,004h,004h,003h,002h,002h,043h,0d8h,001h	; 6eb3  .............C..
	defb 081h	; 6ec3

; ----------------------------------------------------------------------
; DATOS var_rey_mas (tramo): A DB3C: +2 alrededor de cada rey
;   0x6ec4..0x6ed9  (21 bytes)  de 0x6ec4..0x6ee5 (33 bytes)
DATA_var_rey_mas:
	defb 03ch,0dbh,003h,002h,002h,002h,046h,0dbh,003h,002h,000h,002h,050h,0dbh,006h,002h	; 6ec4  <.....F.....P...
	defb 002h,002h,0feh,0feh,0feh	; 6ed4

; ----------------------------------------------------------------------
; DATOS var_rey_menos: A DB5D y DB67: el final de la tabla que lo quita (DB53)
;   0x6ed9..0x6ee5  (12 bytes)
DATA_var_rey_menos:
	defb 05dh,0dbh,003h,0feh,000h,0feh,067h,0dbh,003h,0feh,0feh,0feh	; 6ed9  ].....g.....

; ----------------------------------------------------------------------
; DATOS var_tablero: A DB87: una posicion inicial con dama y rey cambiados;
;   4FC0 la pisa antes de verse
;   0x6ee5..0x6f28  (67 bytes)
DATA_var_tablero:
	defb 087h,0dbh,040h	; 6ee5
	defb 044h,002h,043h,006h,045h,003h,042h,004h	; 6ee8  D.C.E.B.
	defb 001h,041h,001h,041h,001h,041h,001h,041h	; 6ef0  .A.A.A.A
	defb 040h,000h,040h,000h,040h,000h,040h,000h	; 6ef8  @.@.@.@.
	defb 000h,040h,000h,040h,000h,040h,000h,040h	; 6f00  .@.@.@.@
	defb 040h,000h,040h,000h,040h,000h,040h,000h	; 6f08  @.@.@.@.
	defb 000h,040h,000h,040h,000h,040h,000h,040h	; 6f10  .@.@.@.@
	defb 0c1h,081h,0c1h,081h,0c1h,081h,0c1h,081h	; 6f18  ........
	defb 084h,0c2h,083h,0c6h,085h,0c3h,082h,0c4h	; 6f20  ........

; ----------------------------------------------------------------------
; DATOS var_reloj: A DBD0 y DBDC: el segundero y el modo del cursor
;   0x6f28..0x6f30  (8 bytes)
DATA_var_reloj:
	defb 0d0h,0dbh,001h,00ah,0dch,0dbh,001h,002h	; 6f28  ........

; ----------------------------------------------------------------------
; DATOS var_letreros: A DBEA: los letreros «Level 1», «001», la jugada y los
;   dos relojes
;   0x6f30..0x6f77  (71 bytes)
DATA_var_letreros:
	defb 0eah,0dbh,042h,032h,064h,04ch,065h,076h,065h,06ch,020h,031h,000h,074h,024h,030h	; 6f30  ..B2dLevel 1.t$0
	defb 030h,031h,000h,064h,034h,020h,020h,020h,020h,020h,020h,020h,000h,064h,034h,07ah	; 6f40  01.d4       .d4z
	defb 000h,01ch,004h,077h,068h,069h,074h,065h,020h,020h,020h,030h,02dh,030h,030h,02dh	; 6f50  ...white   0-00-
	defb 030h,030h,000h,01ch,008h,062h,06ch,061h,063h,06bh,020h,020h,020h,030h,02dh,030h	; 6f60  00...black   0-0
	defb 030h,02dh,030h,030h,000h,000h,000h	; 6f70

; ======================================================================
; CODIGO 0x6f77..0x6f96  (31 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los efectos de sonido: cada rutina pone uno en los tres canales
; ----------------------------------------------------------------------
fx_comer_normal:		; Comer en el tablero NORMAL
	push ix		;6f77   ; guarda los registros
	push hl			;6f79
	push de			;6f7a
	push bc			;6f7b
	push af			;6f7c
	ld de,06f96h		;6f7d   ; canal A, con ruido
	call fx_canal_a_ruido		;6f80   ; Tono y ruido en el canal A
	ld de,06fach		;6f83   ; canal B
	call fx_canal_b		;6f86   ; Un efecto de tono en el canal B
	ld de,06fbah		;6f89   ; canal C
	call fx_canal_c		;6f8c   ; Un efecto de tono en el canal C
	pop af			;6f8f   ; y los devuelve
	pop bc			;6f90
	pop de			;6f91
	pop hl			;6f92
	pop ix		;6f93
	ret			;6f95

; ----------------------------------------------------------------------
; DATOS fx_comer_normal_datos: Tres canales: numero de sitio, donde empiezan
;   los pasos, periodo de tono y registros; luego pasos de registro, valor y
;   cuadros
;   0x6f96..0x6fc8  (50 bytes)
DATA_fx_comer_normal_datos:
	defb 002h,0a8h,06fh,000h,049h,001h,001h,008h,010h,00bh,000h,00ch,007h,006h,007h,00dh	; 6f96  ..o.I...........
	defb 007h,0ffh,008h,010h,001h,0feh,002h,0b6h,06fh,002h,04ah,003h,001h,009h,010h,0ffh	; 6fa6  ........o.J.....
	defb 009h,010h,001h,0feh,002h,0c4h,06fh,004h,04bh,005h,001h,00ah,010h,0ffh,00ah,010h	; 6fb6  ......o.K.......
	defb 001h,0feh	; 6fc6

; ======================================================================
; CODIGO 0x6fc8..0x6fe7  (31 bytes)
; ======================================================================


fx_salto:		; Cada salto de una pieza en el BATTLE
	push ix		;6fc8   ; guarda los registros
	push hl			;6fca
	push de			;6fcb
	push bc			;6fcc
	push af			;6fcd
	ld de,06fe7h		;6fce
	call fx_canal_a_ruido		;6fd1   ; Tono y ruido en el canal A
	ld de,06ffdh		;6fd4
	call fx_canal_b		;6fd7   ; Un efecto de tono en el canal B
	ld de,0700bh		;6fda
	call fx_canal_c		;6fdd   ; Un efecto de tono en el canal C
	pop af			;6fe0   ; y los devuelve
	pop bc			;6fe1
	pop de			;6fe2
	pop hl			;6fe3
	pop ix		;6fe4
	ret			;6fe6

; ----------------------------------------------------------------------
; DATOS fx_salto_datos: Sus tres canales
;   0x6fe7..0x7019  (50 bytes)
DATA_fx_salto_datos:
	defb 003h,0f9h,06fh,000h,042h,001h,001h,008h,010h,006h,00fh,00bh,000h,00ch,017h,00dh	; 6fe7  ..o.B...........
	defb 003h,0ffh,008h,010h,001h,0feh,003h,007h,070h,002h,097h,003h,001h,009h,010h,0ffh	; 6ff7  ........p.......
	defb 009h,010h,001h,0feh,003h,015h,070h,004h,096h,005h,001h,00ah,010h,0ffh,00ah,010h	; 7007  ......p.........
	defb 001h,0feh	; 7017

; ======================================================================
; CODIGO 0x7019..0x7038  (31 bytes)
; ======================================================================


fx_coger:		; Coger y soltar en el tablero NORMAL
	push ix		;7019   ; guarda los registros
	push hl			;701b
	push de			;701c
	push bc			;701d
	push af			;701e
	ld de,07038h		;701f
	call fx_canal_a		;7022   ; Un efecto de tono en el canal A
	ld de,0704ch		;7025
	call fx_canal_b		;7028   ; Un efecto de tono en el canal B
	ld de,0705ah		;702b
	call fx_canal_c		;702e   ; Un efecto de tono en el canal C
	pop af			;7031   ; y los devuelve
	pop bc			;7032
	pop de			;7033
	pop hl			;7034
	pop ix		;7035
	ret			;7037

; ----------------------------------------------------------------------
; DATOS fx_coger_datos: Sus tres canales
;   0x7038..0x7069  (49 bytes)
DATA_fx_coger_datos:
	defb 005h,048h,070h,000h,0ddh,000h,006h,008h,010h,00bh,01eh,00ch,004h,00dh,003h,0ffh	; 7038  .Hp.............
	defb 008h,010h,001h,0feh,005h,056h,070h,002h,014h,003h,000h,009h,010h,0ffh,009h,010h	; 7048  .....Vp.........
	defb 001h,0feh,005h,064h,070h,004h,0e1h,005h,006h,00ah,010h,0ffh,00ah,010h,001h,0feh	; 7058  ...dp...........
	defb 0ddh	; 7068

; ======================================================================
; CODIGO 0x7069..0x7087  (30 bytes)
; ======================================================================


fx_sin_uso_6:		; Un efecto con el sitio 6. Nadie lo llama
	push hl			;7069
	push hl			;706a
	push de			;706b
	push bc			;706c
	push af			;706d
	ld de,07087h		;706e
	call fx_canal_a		;7071   ; Un efecto de tono en el canal A
	ld de,0709bh		;7074
	call fx_canal_b		;7077   ; Un efecto de tono en el canal B
	ld de,070a9h		;707a
	call fx_canal_c		;707d   ; Un efecto de tono en el canal C
	pop af			;7080   ; y los devuelve
	pop bc			;7081
	pop de			;7082
	pop hl			;7083
	pop ix		;7084
	ret			;7086

; ----------------------------------------------------------------------
; DATOS fx_sin_uso_6_datos: Sus tres canales
;   0x7087..0x70b7  (48 bytes)
DATA_fx_sin_uso_6_datos:
	defb 006h,097h,070h,000h,06ah,001h,00eh,008h,010h,00bh,000h,00ch,00fh,00dh,003h,0ffh	; 7087  ..p.j...........
	defb 008h,010h,001h,0feh,006h,0a5h,070h,002h,078h,003h,00eh,009h,010h,0ffh,009h,010h	; 7097  ......p.x.......
	defb 001h,0feh,006h,0b3h,070h,004h,044h,005h,00eh,00ah,010h,0ffh,00ah,010h,001h,0feh	; 70a7  ....p.D.........

; ======================================================================
; CODIGO 0x70b7..0x70ca  (19 bytes)
; ======================================================================


fx_comer_battle:		; La explosion del BATTLE: solo el canal C
	push ix		;70b7   ; guarda los registros
	push hl			;70b9
	push de			;70ba
	push bc			;70bb
	push af			;70bc
	ld de,070cah		;70bd
	call fx_canal_c_ruido		;70c0   ; Tono y ruido en el canal C
	pop af			;70c3   ; y los devuelve
	pop bc			;70c4
	pop de			;70c5
	pop hl			;70c6
	pop ix		;70c7
	ret			;70c9

; ----------------------------------------------------------------------
; DATOS fx_comer_battle_datos: Un canal
;   0x70ca..0x70e0  (22 bytes)
DATA_fx_comer_battle_datos:
	defb 007h,0dch,070h,004h,034h,005h,00fh,00ah,010h,006h,01ch,00bh,000h,00ch,078h,00dh	; 70ca  ..p.4.........x.
	defb 003h,0ffh,00ah,010h,001h,0feh	; 70da

; ======================================================================
; CODIGO 0x70e0..0x70ff  (31 bytes)
; ======================================================================


fx_sin_uso_8:		; Un efecto entero, con su rutina, que nadie llama
	push ix		;70e0   ; guarda los registros
	push hl			;70e2
	push de			;70e3
	push bc			;70e4
	push af			;70e5
	ld de,070ffh		;70e6
	call fx_canal_a_ruido		;70e9   ; Tono y ruido en el canal A
	ld de,07115h		;70ec
	call fx_canal_b		;70ef   ; Un efecto de tono en el canal B
	ld de,07123h		;70f2
	call fx_canal_c		;70f5   ; Un efecto de tono en el canal C
	pop af			;70f8   ; y los devuelve
	pop bc			;70f9
	pop de			;70fa
	pop hl			;70fb
	pop ix		;70fc
	ret			;70fe

; ----------------------------------------------------------------------
; DATOS fx_sin_uso_8_datos: Sus tres canales
;   0x70ff..0x7132  (51 bytes)
DATA_fx_sin_uso_8_datos:
	defb 008h,011h,071h,000h,059h,001h,00ch,008h,010h,006h,01ah,00bh,000h,00ch,078h,00dh	; 70ff  ..q.Y.........x.
	defb 003h,0ffh,008h,010h,001h,0feh,008h,01fh,071h,002h,07bh,003h,00ah,009h,010h,0ffh	; 710f  ........q.{.....
	defb 009h,010h,001h,0feh,008h,02dh,071h,004h,099h,005h,004h,00ah,010h,0ffh,00ah,010h	; 711f  .....-q.........
	defb 001h,0feh,0ddh	; 712f

; ======================================================================
; CODIGO 0x7132..0x7144  (18 bytes)
; ======================================================================


fx_sin_uso_9:		; Otro, solo en el canal A. Nadie lo llama
	push hl			;7132
	push hl			;7133
	push de			;7134
	push bc			;7135
	push af			;7136
	ld de,07144h		;7137
	call fx_canal_a_ruido		;713a   ; Tono y ruido en el canal A
	pop af			;713d   ; y los devuelve
	pop bc			;713e
	pop de			;713f
	pop hl			;7140
	pop ix		;7141
	ret			;7143

; ----------------------------------------------------------------------
; DATOS fx_sin_uso_9_datos: Un canal
;   0x7144..0x7157  (19 bytes)
DATA_fx_sin_uso_9_datos:
	defb 009h,052h,071h,006h,01ch,008h,010h,00bh,001h,00ch,043h,00dh,00dh,0ffh,008h,010h	; 7144  .Rq.......C.....
	defb 001h,0feh,0ddh	; 7154

; ======================================================================
; CODIGO 0x7157..0x7175  (30 bytes)
; ======================================================================


fx_sin_uso_10:		; Y otro. Nadie lo llama
	push hl			;7157
	push hl			;7158
	push de			;7159
	push bc			;715a
	push af			;715b
	ld de,07175h		;715c
	call fx_canal_a		;715f   ; Un efecto de tono en el canal A
	ld de,0718ch		;7162
	call fx_canal_b		;7165   ; Un efecto de tono en el canal B
	ld de,071a3h		;7168
	call fx_canal_c		;716b   ; Un efecto de tono en el canal C
	pop af			;716e   ; y los devuelve
	pop bc			;716f
	pop de			;7170
	pop hl			;7171
	pop ix		;7172
	ret			;7174

; ----------------------------------------------------------------------
; DATOS fx_sin_uso_10_datos: Sus tres canales
;   0x7175..0x71ba  (69 bytes)
DATA_fx_sin_uso_10_datos:
	defb 00ah,07fh,071h,000h,02bh,001h,003h,008h,00ah,0ffh,008h,005h,001h,008h,008h,001h	; 7175  ..q.+...........
	defb 008h,00ah,001h,008h,008h,001h,0ffh,00ah,096h,071h,002h,0e7h,003h,007h,009h,010h	; 7185  .........q......
	defb 0ffh,009h,005h,001h,009h,008h,001h,009h,00ah,001h,009h,008h,001h,0ffh,00ah,0adh	; 7195  ................
	defb 071h,004h,0feh,005h,00eh,00ah,010h,0ffh,00ah,005h,001h,00ah,008h,001h,00ah,00ah	; 71a5  q...............
	defb 001h,00ah,008h,001h,0ffh	; 71b5

; ======================================================================
; CODIGO 0x71ba..0x71d9  (31 bytes)
; ======================================================================


fx_peon_negro:		; El peon negro al andar en el RPG
	push ix		;71ba   ; guarda los registros
	push hl			;71bc
	push de			;71bd
	push bc			;71be
	push af			;71bf
	ld de,071d9h		;71c0
	call fx_canal_a		;71c3   ; Un efecto de tono en el canal A
	ld de,071eeh		;71c6
	call fx_canal_b		;71c9   ; Un efecto de tono en el canal B
	ld de,071fch		;71cc
	call fx_canal_c		;71cf   ; Un efecto de tono en el canal C
	pop af			;71d2   ; y los devuelve
	pop bc			;71d3
	pop de			;71d4
	pop hl			;71d5
	pop ix		;71d6
	ret			;71d8

; ----------------------------------------------------------------------
; DATOS fx_peon_negro_datos: Sus tres canales
;   0x71d9..0x720a  (49 bytes)
DATA_fx_peon_negro_datos:
	defb 001h,0e7h,071h,000h,00fh,001h,000h,008h,010h,00bh,000h,00ch,001h,0ffh,00dh,000h	; 71d9  ..q.............
	defb 001h,008h,010h,014h,0feh,001h,0f8h,071h,002h,033h,003h,000h,009h,010h,0ffh,009h	; 71e9  .......q.3......
	defb 010h,001h,0feh,001h,006h,072h,004h,03bh,005h,000h,00ah,010h,0ffh,00ah,010h,001h	; 71f9  .....r..........
	defb 0feh	; 7209

; ======================================================================
; CODIGO 0x720a..0x7229  (31 bytes)
; ======================================================================


fx_peon_y_alfiles:		; El peon blanco y los alfiles
	push ix		;720a   ; guarda los registros
	push hl			;720c
	push de			;720d
	push bc			;720e
	push af			;720f
	ld de,07229h		;7210
	call fx_canal_a_ruido		;7213   ; Tono y ruido en el canal A
	ld de,07240h		;7216
	call fx_canal_b		;7219   ; Un efecto de tono en el canal B
	ld de,0724eh		;721c
	call fx_canal_c		;721f   ; Un efecto de tono en el canal C
	pop af			;7222   ; y los devuelve
	pop bc			;7223
	pop de			;7224
	pop hl			;7225
	pop ix		;7226
	ret			;7228

; ----------------------------------------------------------------------
; DATOS fx_peon_y_alfiles_datos: Sus tres canales
;   0x7229..0x725c  (51 bytes)
DATA_fx_peon_y_alfiles_datos:
	defb 00bh,039h,072h,000h,0f7h,001h,000h,008h,010h,006h,01ch,00bh,000h,00ch,001h,0ffh	; 7229  .9r.............
	defb 00dh,000h,001h,008h,010h,014h,0feh,00bh,04ah,072h,002h,0abh,003h,005h,009h,010h	; 7239  ........Jr......
	defb 0ffh,009h,010h,001h,0feh,00bh,058h,072h,004h,067h,005h,001h,00ah,010h,0ffh,00ah	; 7249  ......Xr.g......
	defb 010h,001h,0feh	; 7259

; ======================================================================
; CODIGO 0x725c..0x727b  (31 bytes)
; ======================================================================


fx_torre_dama_rey:		; La torre, la dama y el rey blancos
	push ix		;725c   ; guarda los registros
	push hl			;725e
	push de			;725f
	push bc			;7260
	push af			;7261
	ld de,0727bh		;7262
	call fx_canal_a_ruido		;7265   ; Tono y ruido en el canal A
	ld de,07294h		;7268
	call fx_canal_b		;726b   ; Un efecto de tono en el canal B
	ld de,072a5h		;726e
	call fx_canal_c		;7271   ; Un efecto de tono en el canal C
	pop af			;7274   ; y los devuelve
	pop bc			;7275
	pop de			;7276
	pop hl			;7277
	pop ix		;7278
	ret			;727a

; ----------------------------------------------------------------------
; DATOS fx_torre_dama_rey_datos: Sus tres canales
;   0x727b..0x72b6  (59 bytes)
DATA_fx_torre_dama_rey_datos:
	defb 00ch,08dh,072h,000h,00fh,001h,000h,008h,010h,006h,01fh,00bh,000h,00ch,001h,00dh	; 727b  ..r.............
	defb 008h,0ffh,008h,010h,008h,008h,000h,018h,0feh,00ch,09eh,072h,002h,0eah,003h,000h	; 728b  ...........r....
	defb 009h,010h,0ffh,009h,010h,008h,009h,000h,018h,0feh,00ch,0afh,072h,004h,0ffh,005h	; 729b  ............r...
	defb 000h,00ah,010h,0ffh,00ah,010h,008h,00ah,000h,018h,0feh	; 72ab  ...........

; ======================================================================
; CODIGO 0x72b6..0x72d5  (31 bytes)
; ======================================================================


fx_caballo:		; Los caballos
	push ix		;72b6   ; guarda los registros
	push hl			;72b8
	push de			;72b9
	push bc			;72ba
	push af			;72bb
	ld de,072d5h		;72bc
	call fx_canal_a		;72bf   ; Un efecto de tono en el canal A
	ld de,072e9h		;72c2
	call fx_canal_b		;72c5   ; Un efecto de tono en el canal B
	ld de,072f7h		;72c8
	call fx_canal_c		;72cb   ; Un efecto de tono en el canal C
	pop af			;72ce   ; y los devuelve
	pop bc			;72cf
	pop de			;72d0
	pop hl			;72d1
	pop ix		;72d2
	ret			;72d4

; ----------------------------------------------------------------------
; DATOS fx_caballo_datos: Sus tres canales
;   0x72d5..0x7305  (48 bytes)
DATA_fx_caballo_datos:
	defb 00dh,0e5h,072h,000h,04ch,001h,00dh,008h,010h,00bh,000h,00ch,009h,00dh,00eh,0ffh	; 72d5  ..r.L...........
	defb 008h,010h,001h,0feh,00dh,0f3h,072h,002h,036h,003h,003h,009h,010h,0ffh,009h,010h	; 72e5  ......r.6.......
	defb 001h,0feh,00dh,001h,073h,004h,041h,005h,003h,00ah,010h,0ffh,00ah,010h,001h,0feh	; 72f5  ....s.A.........

; ======================================================================
; CODIGO 0x7305..0x7324  (31 bytes)
; ======================================================================


fx_dama_negra:		; La dama negra
	push ix		;7305   ; guarda los registros
	push hl			;7307
	push de			;7308
	push bc			;7309
	push af			;730a
	ld de,07324h		;730b
	call fx_canal_a_ruido		;730e   ; Tono y ruido en el canal A
	ld de,0733ah		;7311
	call fx_canal_b		;7314   ; Un efecto de tono en el canal B
	ld de,07348h		;7317
	call fx_canal_c		;731a   ; Un efecto de tono en el canal C
	pop af			;731d   ; y los devuelve
	pop bc			;731e
	pop de			;731f
	pop hl			;7320
	pop ix		;7321
	ret			;7323

; ----------------------------------------------------------------------
; DATOS fx_dama_negra_datos: Sus tres canales
;   0x7324..0x7356  (50 bytes)
DATA_fx_dama_negra_datos:
	defb 00eh,036h,073h,000h,0b0h,001h,003h,008h,010h,006h,012h,00bh,000h,00ch,000h,00dh	; 7324  .6s.............
	defb 00ah,0ffh,008h,010h,001h,0feh,00eh,044h,073h,002h,023h,003h,006h,009h,010h,0ffh	; 7334  .......Ds.#.....
	defb 009h,010h,001h,0feh,00eh,052h,073h,004h,077h,005h,003h,00ah,010h,0ffh,00ah,010h	; 7344  .....Rs.w.......
	defb 001h,0feh	; 7354

; ======================================================================
; CODIGO 0x7356..0x7375  (31 bytes)
; ======================================================================


fx_torre_negra:		; La torre negra
	push ix		;7356   ; guarda los registros
	push hl			;7358
	push de			;7359
	push bc			;735a
	push af			;735b
	ld de,07375h		;735c
	call fx_canal_a_ruido		;735f   ; Tono y ruido en el canal A
	ld de,0738bh		;7362
	call fx_canal_b		;7365   ; Un efecto de tono en el canal B
	ld de,07399h		;7368
	call fx_canal_c		;736b   ; Un efecto de tono en el canal C
	pop af			;736e   ; y los devuelve
	pop bc			;736f
	pop de			;7370
	pop hl			;7371
	pop ix		;7372
	ret			;7374

; ----------------------------------------------------------------------
; DATOS fx_torre_negra_datos: Sus tres canales
;   0x7375..0x73a7  (50 bytes)
DATA_fx_torre_negra_datos:
	defb 004h,087h,073h,000h,0b0h,001h,003h,008h,010h,006h,012h,00bh,032h,00ch,000h,00dh	; 7375  ..s.........2...
	defb 00ah,0ffh,008h,010h,001h,0feh,004h,095h,073h,002h,023h,003h,006h,009h,010h,0ffh	; 7385  ........s.#.....
	defb 009h,010h,001h,0feh,004h,0a3h,073h,004h,077h,005h,003h,00ah,010h,0ffh,00ah,010h	; 7395  ......s.w.......
	defb 001h,0feh	; 73a5

; ======================================================================
; CODIGO 0x73a7..0x73c6  (31 bytes)
; ======================================================================


fx_rey_negro:		; El rey negro
	push ix		;73a7   ; guarda los registros
	push hl			;73a9
	push de			;73aa
	push bc			;73ab
	push af			;73ac
	ld de,073c6h		;73ad
	call fx_canal_a		;73b0   ; Un efecto de tono en el canal A
	ld de,073dch		;73b3
	call fx_canal_b		;73b6   ; Un efecto de tono en el canal B
	ld de,073eah		;73b9
	call fx_canal_c		;73bc   ; Un efecto de tono en el canal C
	pop af			;73bf   ; y los devuelve
	pop bc			;73c0
	pop de			;73c1
	pop hl			;73c2
	pop ix		;73c3
	ret			;73c5

; ----------------------------------------------------------------------
; DATOS fx_rey_negro_datos: Sus tres canales
;   0x73c6..0x73f8  (50 bytes)
DATA_fx_rey_negro_datos:
	defb 00fh,0d8h,073h,000h,00fh,001h,00fh,008h,010h,006h,01fh,00bh,000h,00ch,007h,00dh	; 73c6  ..s.............
	defb 00ch,0ffh,008h,010h,001h,0feh,00fh,0e6h,073h,002h,0eah,003h,00fh,009h,010h,0ffh	; 73d6  ........s.......
	defb 009h,010h,001h,0feh,00fh,0f4h,073h,004h,0ffh,005h,00fh,00ah,010h,0ffh,00ah,010h	; 73e6  ......s.........
	defb 001h,0feh	; 73f6

; ======================================================================
; CODIGO 0x73f8..0x7417  (31 bytes)
; ======================================================================


fx_comer_rpg:		; Comer en el RPG
	push ix		;73f8   ; guarda los registros
	push hl			;73fa
	push de			;73fb
	push bc			;73fc
	push af			;73fd
	ld de,07417h		;73fe
	call fx_canal_a_ruido		;7401   ; Tono y ruido en el canal A
	ld de,0742dh		;7404
	call fx_canal_b		;7407   ; Un efecto de tono en el canal B
	ld de,0743bh		;740a
	call fx_canal_c		;740d   ; Un efecto de tono en el canal C
	pop af			;7410   ; y los devuelve
	pop bc			;7411
	pop de			;7412
	pop hl			;7413
	pop ix		;7414
	ret			;7416

; ----------------------------------------------------------------------
; DATOS fx_comer_rpg_datos: Sus tres canales
;   0x7417..0x7449  (50 bytes)
DATA_fx_comer_rpg_datos:
	defb 010h,029h,074h,000h,021h,000h,00ch,008h,010h,006h,01dh,00bh,0cah,00ch,012h,00dh	; 7417  .)t.!...........
	defb 003h,0ffh,008h,010h,001h,0feh,010h,037h,074h,002h,02dh,003h,006h,009h,010h,0ffh	; 7427  .......7t.-.....
	defb 009h,010h,001h,0feh,010h,045h,074h,004h,032h,005h,000h,00ah,010h,0ffh,00ah,010h	; 7437  .....Et.2.......
	defb 001h,0feh	; 7447

; ======================================================================
; CODIGO 0x7449..0x7468  (31 bytes)
; ======================================================================


fx_aviso:		; Jugada ilegal o casilla equivocada
	push ix		;7449   ; guarda los registros
	push hl			;744b
	push de			;744c
	push bc			;744d
	push af			;744e
	ld de,07468h		;744f
	call fx_canal_a		;7452   ; Un efecto de tono en el canal A
	ld de,074a9h		;7455
	call fx_canal_b		;7458   ; Un efecto de tono en el canal B
	ld de,074d8h		;745b
	call fx_canal_c		;745e   ; Un efecto de tono en el canal C
	pop af			;7461   ; y los devuelve
	pop bc			;7462
	pop de			;7463
	pop hl			;7464
	pop ix		;7465
	ret			;7467

; ----------------------------------------------------------------------
; DATOS fx_aviso_datos: Sus tres canales
;   0x7468..0x7507  (159 bytes)
DATA_fx_aviso_datos:
	defb 011h,078h,074h,000h,027h,001h,000h,008h,000h,00bh,000h,00ch,018h,00dh,001h,0ffh	; 7468  .xt.'...........
	defb 008h,010h,001h,00dh,001h,001h,001h,000h,001h,000h,027h,001h,00dh,001h,001h,001h	; 7478  ..........'.....
	defb 001h,001h,000h,03eh,001h,00dh,001h,001h,001h,000h,001h,000h,05eh,001h,00dh,001h	; 7488  ...>........^...
	defb 001h,001h,000h,001h,000h,02ch,001h,00dh,001h,001h,001h,000h,001h,000h,047h,001h	; 7498  .....,........G.
	defb 0ffh,011h,0b3h,074h,002h,027h,003h,000h,009h,000h,0ffh,009h,000h,004h,009h,010h	; 74a8  ...t.'..........
	defb 001h,003h,000h,002h,002h,027h,001h,003h,001h,002h,002h,03eh,001h,003h,000h,002h	; 74b8  .....'.....>....
	defb 002h,05eh,001h,003h,000h,002h,002h,02ch,001h,003h,000h,002h,002h,047h,001h,0ffh	; 74c8  .^.....,.....G..
	defb 011h,0e2h,074h,004h,027h,005h,000h,00ah,000h,0ffh,00ah,000h,008h,00ah,010h,001h	; 74d8  ..t.'...........
	defb 005h,000h,002h,004h,027h,001h,005h,001h,002h,004h,03eh,001h,005h,000h,002h,004h	; 74e8  ....'.....>.....
	defb 05eh,001h,005h,000h,002h,004h,02ch,001h,005h,000h,002h,004h,047h,001h,0ffh	; 74f8  ^.....,.....G..

; ======================================================================
; CODIGO 0x7507..0x75a8  (161 bytes)
; ======================================================================


fx_calla:		; Quita todos los efectos
	di			;7507
	push ix		;7508   ; guarda los registros
	push hl			;750a
	push de			;750b
	push bc			;750c
	push af			;750d
	ld hl,0c088h		;750e   ; los 20 sitios de efectos del canal A
	ld bc,00262h		;7511   ; los 61 sitios de 10 bytes
fx_calla_byte:		; A cero
	ld (hl),000h		;7514
	inc hl			;7516
	dec bc			;7517
	ld a,b			;7518
	or c			;7519   ; BC es cero?
	jr nz,fx_calla_byte		;751a   ; A cero
	ld a,0ffh		;751c   ; ningun sitio sonando en cada canal
	ld (0c2e0h),a		;751e   ; que efecto suena en el A
	ld (0c2e3h),a		;7521   ; que efecto suena en el B
	ld (0c2e6h),a		;7524   ; que efecto suena en el C
	pop af			;7527   ; y los devuelve
	pop bc			;7528
	pop de			;7529
	pop hl			;752a
	pop ix		;752b
	ei			;752d
	ret			;752e

; ----------------------------------------------------------------------
; El tocador de efectos: 20 sitios por canal; el de numero mas bajo tapa a los demas
; ----------------------------------------------------------------------
fx_canal_a:		; Un efecto de tono en el canal A
	ld b,0feh		;752f   ; mezclador: tono A
	jr fx_canal_a_pon		;7531
fx_canal_a_ruido:		; Tono y ruido en el canal A
	ld b,0f6h		;7533   ; tono A y ruido A
fx_canal_a_pon:		; En los sitios del canal A
	ld hl,0c088h		;7535   ; los 20 sitios de efectos del canal A
	jr fx_pon		;7538
fx_canal_b:		; Un efecto de tono en el canal B
	ld b,0fdh		;753a   ; tono B
	jr fx_canal_b_pon		;753c
fx_canal_b_ruido:		; Con ruido en el B: nadie la llama
	ld b,0edh		;753e
fx_canal_b_pon:		; En los sitios del canal B
	ld hl,0c150h		;7540   ; los 20 del canal B
	jr fx_pon		;7543
fx_canal_c:		; Un efecto de tono en el canal C
	ld b,0fbh		;7545   ; tono C
	jr fx_canal_c_pon		;7547
fx_canal_c_ruido:		; Tono y ruido en el canal C
	ld b,0dbh		;7549   ; tono C y ruido C
fx_canal_c_pon:		; En los sitios del canal C
	ld hl,0c218h		;754b   ; los 20 del canal C
fx_pon:		; Apunta el efecto DE en su sitio
	di			;754e
	ld a,(de)			;754f   ; que sitio
	inc de			;7550
	ld c,a			;7551
	add a,a			;7552   ; por diez
	add a,a			;7553
	add a,c			;7554
	add a,a			;7555   ; por 10
	add a,l			;7556   ; suma A a HL
	ld l,a			;7557
	jr nc,fx_pon_ya		;7558   ; Rellena los diez bytes
	inc h			;755a   ; con el
fx_pon_ya:		; Rellena los diez bytes
	ld (hl),002h		;755b   ; recien puesto
	inc hl			;755d
	ld (hl),b			;755e   ; el mezclador
	inc hl			;755f
	ld a,(de)			;7560   ; donde empiezan los pasos
	ld c,a			;7561
	inc de			;7562
	ld a,(de)			;7563
	ld b,a			;7564
	inc de			;7565
	ld (hl),c			;7566   ; por donde va
	inc hl			;7567
	ld (hl),b			;7568
	inc hl			;7569
	ld (hl),c			;756a   ; a donde vuelve
	inc hl			;756b
	ld (hl),b			;756c
	inc hl			;756d
	ld (hl),001h		;756e   ; ya
	inc hl			;7570
	ld (hl),e			;7571   ; los registros de arranque
	inc hl			;7572
	ld (hl),d			;7573
	ei			;7574
	ret			;7575
fx_cuadro:		; Un cuadro de los tres canales
	ld a,(0c2e9h)		;7576   ; el PSG ya esta preparado
	or a			;7579   ; cero?
	jr z,fx_prepara		;757a   ; la primera vez, prepara el PSG
	call fx_busca_a		;757c   ; que suena en el A
	call fx_busca_b		;757f   ; en el B
	call fx_busca_c		;7582   ; y en el C
	call fx_mezclador		;7585   ; el mezclador
	call fx_pasos		;7588   ; el paso de cada uno
	call fx_cuenta_a		;758b   ; cuenta cuadros en el A
	call fx_cuenta_b		;758e   ; en el B
	jp fx_cuenta_c		;7591   ; y en el C
fx_prepara:		; La primera vez
	ld a,001h		;7594
	ld (0c2e9h),a		;7596   ; el PSG ya esta preparado
	ld hl,075a8h		;7599
fx_prepara_registro:		; Los pares registro y valor
	ld a,(hl)			;759c
	cp 0ffh		;759d   ; 0FFh?
	ret z			;759f
	inc hl			;75a0
	ld e,(hl)			;75a1
	inc hl			;75a2
	call 00093h		;75a3   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	jr fx_prepara_registro		;75a6

; ----------------------------------------------------------------------
; DATOS fx_registros: Mezclador cerrado y los tres volumenes a cero
;   0x75a8..0x75b1  (9 bytes)
DATA_fx_registros:
	defb 007h,0bfh,008h,000h,009h,000h,00ah,000h,0ffh	; 75a8  .........

; ======================================================================
; CODIGO 0x75b1..0x76fc  (331 bytes)
; ======================================================================


fx_busca_a:		; Que efecto toca ahora en el canal A
	ld hl,0c2e0h		;75b1   ; que efecto suena en el A
	ld ix,0c088h		;75b4   ; los 20 sitios de efectos del canal A
	jr fx_busca		;75b8
fx_busca_b:		; En el B
	ld hl,0c2e3h		;75ba   ; que efecto suena en el B
	ld ix,0c150h		;75bd   ; los 20 del canal B
	jr fx_busca		;75c1
fx_busca_c:		; En el C
	ld hl,0c2e6h		;75c3   ; que efecto suena en el C
	ld ix,0c218h		;75c6   ; los 20 del canal C
fx_busca:		; El primer sitio ocupado manda
	ld b,014h		;75ca
fx_busca_sitio:		; Mira los 20
	ld a,(ix+000h)		;75cc   ; 0 libre, 1 sonando, 2 recien puesto
	or a			;75cf   ; cero?
	jr nz,fx_encontrado		;75d0   ; ocupado
	ld de,0000ah		;75d2
	add ix,de		;75d5   ; el sitio siguiente
	djnz fx_busca_sitio		;75d7
	ld (hl),0ffh		;75d9   ; ninguno
	ret			;75db
fx_encontrado:		; Es otro que el de antes, o acaba de llegar?
	ld a,014h		;75dc
	sub b			;75de
	ld c,a			;75df
	ld a,(ix+000h)		;75e0   ; 0 libre, 1 sonando, 2 recien puesto
	cp 002h		;75e3   ; recien puesto?
	jr z,fx_cambia		;75e5   ; Apunta el nuevo y reinicia los de menos importancia
	ld a,c			;75e7
	cp (hl)			;75e8
	ret z			;75e9   ; el mismo: sigue
fx_cambia:		; Apunta el nuevo y reinicia los de menos importancia
	ld (hl),c			;75ea
	ld (ix+000h),001h		;75eb   ; 0 libre, 1 sonando, 2 recien puesto
	push ix		;75ef
	pop de			;75f1
	push de			;75f2
	inc hl			;75f3
	ld (hl),e			;75f4
	inc hl			;75f5
	ld (hl),d			;75f6
	dec b			;75f7
	jp m,fx_arranca		;75f8   ; Manda sus registros de arranque
	jr z,fx_arranca		;75fb   ; Manda sus registros de arranque
fx_cambia_resto:		; Los que tapa, al acabar este, vuelven con sus registros
	ld a,(ix+00ah)		;75fd   ; el sitio siguiente
	or a			;7600   ; cero?
	jr z,fx_cambia_sig		;7601   ; El siguiente
	ld (ix+00ah),001h		;7603   ; el sitio siguiente
fx_cambia_sig:		; El siguiente
	ld de,0000ah		;7607
	add ix,de		;760a   ; el sitio siguiente
	djnz fx_cambia_resto		;760c
fx_arranca:		; Manda sus registros de arranque
	pop ix		;760e
	ld l,(ix+007h)		;7610   ; registros de arranque
	ld h,(ix+008h)		;7613   ; registros de arranque, alto
fx_arranca_registro:		; Registro y valor hasta 0FFh
	ld a,(hl)			;7616
	cp 0ffh		;7617   ; 0FFh?
	ret z			;7619
	inc hl			;761a
	ld e,(hl)			;761b
	inc hl			;761c
	call 00093h		;761d   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	jr fx_arranca_registro		;7620
fx_mezclador:		; Junta los mezcladores de los tres
	ld d,000h		;7622
	ld c,d			;7624
	ld a,(0c2e0h)		;7625   ; que efecto suena en el A
	inc a			;7628   ; suena algo en el A?
	jr z,fx_mezclador_b		;7629   ; El del B
	ld hl,(0c2e1h)		;762b   ; su ficha
	inc hl			;762e
	ld a,(hl)			;762f
	cpl			;7630   ; le da la vuelta a los bits
fx_mezclador_b:		; El del B
	or c			;7631
	ld c,a			;7632
	ld a,(0c2e3h)		;7633   ; que efecto suena en el B
	inc a			;7636
	jr z,fx_mezclador_c		;7637   ; El del C
	ld hl,(0c2e4h)		;7639   ; su ficha
	inc hl			;763c
	ld a,(hl)			;763d
	cpl			;763e   ; le da la vuelta a los bits
fx_mezclador_c:		; El del C
	or c			;763f
	ld c,a			;7640
	ld a,(0c2e6h)		;7641   ; que efecto suena en el C
	inc a			;7644
	jr z,fx_mezclador_pon		;7645   ; Y al registro 7
	ld hl,(0c2e7h)		;7647   ; su ficha
	inc hl			;764a
	ld a,(hl)			;764b
	cpl			;764c   ; le da la vuelta a los bits
fx_mezclador_pon:		; Y al registro 7
	or c			;764d
	cpl			;764e   ; le da la vuelta a los bits
	and 03fh		;764f
	or 080h		;7651
	ld e,a			;7653
	ld a,007h		;7654   ; registro 7
	jp 00093h		;7656   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
fx_pasos:		; Manda el paso actual de cada canal
	ld a,(0c2e0h)		;7659   ; que efecto suena en el A
	cp 0ffh		;765c   ; 0FFh?
	ld ix,(0c2e1h)		;765e   ; su ficha
	call nz,fx_paso		;7662   ; Un registro y su valor
	ld a,(0c2e3h)		;7665   ; que efecto suena en el B
	cp 0ffh		;7668   ; 0FFh?
	ld ix,(0c2e4h)		;766a   ; su ficha
	call nz,fx_paso		;766e   ; Un registro y su valor
	ld a,(0c2e6h)		;7671   ; que efecto suena en el C
	cp 0ffh		;7674   ; 0FFh?
	ret z			;7676
	ld ix,(0c2e7h)		;7677   ; su ficha
fx_paso:		; Un registro y su valor
	ld l,(ix+002h)		;767b   ; por donde va
	ld h,(ix+003h)		;767e   ; por donde va, alto
	ld a,(hl)			;7681
	inc hl			;7682
	ld e,(hl)			;7683
	jp 00093h		;7684   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
fx_cuenta_a:		; Cuenta los cuadros del canal A
	ld ix,0c088h		;7687   ; los 20 sitios de efectos del canal A
	ld c,000h		;768b   ; registros 0 y 1
	jr fx_cuenta		;768d
fx_cuenta_b:		; Los del B
	ld ix,0c150h		;768f   ; los 20 del canal B
	ld c,002h		;7693   ; registros 2 y 3
	jr fx_cuenta		;7695
fx_cuenta_c:		; Los del C
	ld ix,0c218h		;7697   ; los 20 del canal C
	ld c,004h		;769b   ; registros 4 y 5
fx_cuenta:		; Los 20 sitios del canal
	ld b,014h		;769d
fx_cuenta_sitio:		; Uno a uno
	ld a,(ix+000h)		;769f   ; 0 libre, 1 sonando, 2 recien puesto
	or a			;76a2   ; cero?
	call nz,fx_cuenta_uno		;76a3   ; Un cuadro menos del paso
	ld de,0000ah		;76a6
	add ix,de		;76a9   ; el sitio siguiente
	djnz fx_cuenta_sitio		;76ab
	ret			;76ad
fx_cuenta_uno:		; Un cuadro menos del paso
	ld a,(ix+006h)		;76ae   ; cuadros que quedan del paso
	or a			;76b1   ; cero?
	jr z,fx_paso_siguiente		;76b2   ; Pasa al paso siguiente
	dec (ix+006h)		;76b4   ; cuadros que quedan del paso
	ret			;76b7
fx_paso_siguiente:		; Pasa al paso siguiente
	ld e,(ix+002h)		;76b8   ; por donde va
	ld d,(ix+003h)		;76bb   ; por donde va, alto
	inc de			;76be
	inc de			;76bf
	inc de			;76c0
	ld a,(de)			;76c1
	inc a			;76c2   ; 0FFh: se acabo
	jr z,fx_acaba		;76c3   ; Calla el canal y deja libre el sitio
	inc a			;76c5   ; 0FEh: vuelve a empezar
	jr z,fx_repite		;76c6   ; Vuelve al primer paso
	ld (ix+002h),e		;76c8   ; por donde va
	ld (ix+003h),d		;76cb   ; por donde va, alto
	inc de			;76ce
	inc de			;76cf
	ld a,(de)			;76d0
	ld (ix+006h),a		;76d1   ; cuadros que quedan del paso
	ret			;76d4
fx_acaba:		; Calla el canal y deja libre el sitio
	ld a,c			;76d5
	ld e,000h		;76d6   ; valor 0
	call 00093h		;76d8   ; BIOS WRTPSG - Writes data to PSG-register | periodo bajo
	inc a			;76db
	call 00093h		;76dc   ; BIOS WRTPSG - Writes data to PSG-register | periodo alto
	srl a		;76df   ; la mitad
	add a,008h		;76e1
	call 00093h		;76e3   ; BIOS WRTPSG - Writes data to PSG-register | volumen
	ld (ix+000h),000h		;76e6   ; 0 libre, 1 sonando, 2 recien puesto
	ret			;76ea
fx_repite:		; Vuelve al primer paso
	ld e,(ix+004h)		;76eb   ; a donde vuelve
	ld d,(ix+005h)		;76ee   ; a donde vuelve, alto
	ld (ix+002h),e		;76f1   ; por donde va
	ld (ix+003h),d		;76f4   ; por donde va, alto
	ld (ix+006h),001h		;76f7   ; cuadros que quedan del paso
	ret			;76fb

; ----------------------------------------------------------------------
; DATOS relleno_b00: Ceros hasta el final del banco
;   0x76fc..0x8000  (2308 bytes)
DATA_relleno_b00:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 76fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 770c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 771c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 772c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 773c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 774c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 775c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 776c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 777c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 778c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 779c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 780c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 781c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 782c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 783c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 784c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 785c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 786c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 787c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 788c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 789c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 790c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 791c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 792c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 793c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 794c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 795c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 796c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 797c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 798c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 799c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7aac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7abc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7acc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7adc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7aec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7afc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bbc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bcc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bdc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bfc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cbc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ccc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cdc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cfc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dbc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dcc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ddc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dfc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7eac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ebc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ecc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7edc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7eec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7efc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fbc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fcc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fdc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fec  ................
	defb 000h,000h,000h,000h	; 7ffc
