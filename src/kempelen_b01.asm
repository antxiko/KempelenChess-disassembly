; ==========================================================================
; Kempelen Chess - Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 16 KB) - banco 1
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS hueco_b01: Tres ceros al principio del banco
;   0x8000..0x8003  (3 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 1: siempre en 0x8000 mientras se juega. La maquina de pensar y la voz del mate =====
; ----------------------------------------------------------------------
DATA_hueco_b01:
	defb 000h,000h,000h	; 8000

; ======================================================================
; CODIGO 0x8003..0x8ead  (3754 bytes)
; ======================================================================


valora_reyes:		; Al final de la partida, el sitio de cada rey y la oposicion
	ld a,(0d638h)		;8003   ; lo que valen todas las piezas del tablero, reyes incluidos
	cp 059h		;8006   ; 89 o mas: todavia hay demasiadas
	ret nc			;8008
	ld a,(0db34h)		;8009   ; cuantas piezas hay
	cp 003h		;800c   ; solo quedan tres piezas?
	jr z,valora_mate_basico		;800e   ; Tres piezas
	ld a,(0c54fh)		;8010   ; el rey blanco
	ld d,000h		;8013
	ld e,a			;8015
	ld hl,0d6ddh		;8016   ; cuanto vale su casilla
	add hl,de			;8019
	ld a,(hl)			;801a
	add a,a			;801b   ; por dos
	ld d,a			;801c
	ld a,(0c5eah)		;801d   ; la posicion
	add a,d			;8020   ; a favor de las blancas
	ld (0c5eah),a		;8021   ; la posicion
	ld a,(0c550h)		;8024   ; el rey negro
	ld d,000h		;8027
	ld e,a			;8029
	ld hl,0d6ddh		;802a   ; lo que vale cada casilla para las negras
	add hl,de			;802d
	ld a,(hl)			;802e
	add a,a			;802f   ; dos bytes por entrada
	ld d,a			;8030
	ld a,(0c5eah)		;8031   ; la posicion
	sub d			;8034   ; y en contra
	ld (0c5eah),a		;8035   ; la posicion
	ret			;8038
valora_mate_basico:		; Tres piezas: si a uno le basta para ganar, empuja al otro rey al borde
	ld a,(0c5eeh)		;8039   ; el balance de material
	cp 009h		;803c   ; ventaja de menos de 9...
	jr c,valora_oposicion		;803e   ; Reyes enfrentados con una casilla en medio
	cp 0f7h		;8040   ; ...o de menos de -9: no alcanza (peon, caballo o alfil)
	jr nc,valora_oposicion		;8042   ; Reyes enfrentados con una casilla en medio
	bit 7,a		;8044   ; quien lleva ventaja
	ld hl,0c54fh		;8046   ; el rey blanco es el que sufre
	jr nz,valora_mate_borde		;8049   ; Solo cuenta la casilla del rey que pierde
	ld hl,0c550h		;804b   ; o el negro
valora_mate_borde:		; Solo cuenta la casilla del rey que pierde
	ld d,000h		;804e
	ld e,(hl)			;8050
	ld hl,0d6ddh		;8051   ; lo que vale cada casilla para las negras
	add hl,de			;8054
	ld d,(hl)			;8055
	sla d		;8056   ; por dos
	bit 7,a		;8058   ; bit 7: negra?
	ld a,d			;805a
	jr nz,valora_mate_pon		;805b   ; Sustituye a toda la valoracion de posicion
	neg		;805d   ; cambia el signo
valora_mate_pon:		; Sustituye a toda la valoracion de posicion
	ld (0c5eah),a		;805f   ; la posicion
valora_oposicion:		; Reyes enfrentados con una casilla en medio
	ld hl,0c550h		;8062   ; la del rey negro
	ld a,(hl)			;8065
	dec hl			;8066
	sub (hl)			;8067
	cp 014h		;8068   ; dos filas justas, misma columna
	ret nz			;806a
	ld a,(0c5deh)		;806b   ; el bando que mueve en la busqueda
	ld d,00ah		;806e   ; 10 para quien acaba de mover
	or a			;8070   ; cero?
	jr z,valora_oposicion_pon		;8071   ; Lo suma
	ld d,0f6h		;8073   ; -10
valora_oposicion_pon:		; Lo suma
	ld a,(0c5eah)		;8075   ; la posicion
	add a,d			;8078
	ld (0c5eah),a		;8079   ; la posicion
	ret			;807c
suma_casilla:		; Suma lo que vale la casilla C604 para la pieza que llega a ella
	push bc			;807d
	ld a,(0c60eh)		;807e   ; tipo de pieza
	ld b,000h		;8081
	cp 006h		;8083   ; el rey no puntua por moverse
	jr z,suma_casilla_ataque		;8085   ; Si hay una pieza que no sea un rey, apunta quien la ataca
	ld a,(0c5e1h)		;8087   ; lo que hay en la otra casilla
	or a			;808a   ; vacia?
	jr z,suma_casilla_propia		;808b   ; Pieza propia
	ld hl,0c5e0h		;808d   ; la pieza que se mira
	xor (hl)			;8090   ; bit 7: distinto color?
	and 080h		;8091
	jr nz,suma_casilla_tabla		;8093   ; pieza contraria
suma_casilla_propia:		; Pieza propia: la defiende
	ld a,(0c5e1h)		;8095   ; lo que hay en la otra casilla
	and 007h		;8098   ; solo la pieza, sin color ni marcas
	cp 006h		;809a   ; defender al rey no cuenta
	jr z,suma_casilla_ataque		;809c   ; Si hay una pieza que no sea un rey, apunta quien la ataca
	ld hl,0c60eh		;809e   ; tipo de pieza
	cp (hl)			;80a1
	ld b,008h		;80a2
	jr c,suma_casilla_ataque		;80a4   ; ni defender algo de menos categoria
suma_casilla_tabla:		; La tabla de las negras o la de las blancas
	ld hl,0d6ddh		;80a6   ; casillas vistas desde las negras
	ld a,(0c5e0h)		;80a9   ; la pieza que se mira
	bit 7,a		;80ac   ; bit 7: negra?
	jr nz,suma_casilla_valor		;80ae   ; De 0 a 5, y 2 mas alrededor del rey contrario
	ld hl,0d755h		;80b0   ; y desde las blancas
suma_casilla_valor:		; De 0 a 5, y 2 mas alrededor del rey contrario
	ld de,(0c604h)		;80b3   ; casilla de destino
	ld d,000h		;80b7
	add hl,de			;80b9
	ld d,(hl)			;80ba
	bit 3,b		;80bb   ; es una pieza propia?
	jr nz,suma_casilla_dama		;80bd   ; La dama cuenta la mitad
	ld a,(0c5e1h)		;80bf   ; lo que hay en la otra casilla
	and 007h		;80c2   ; solo la pieza, sin color ni marcas
	jr z,suma_casilla_dama		;80c4   ; La dama cuenta la mitad
	inc d			;80c6   ; uno mas si hay algo que comer
suma_casilla_dama:		; La dama cuenta la mitad
	ld a,(0c60eh)		;80c7   ; tipo de pieza
	cp 005h		;80ca
	jr nz,suma_casilla_signo		;80cc   ; Las blancas suman, las negras restan
	srl d		;80ce
suma_casilla_signo:		; Las blancas suman, las negras restan
	ld a,d			;80d0
	ld hl,0c5e0h		;80d1   ; la pieza que se mira
	bit 7,(hl)		;80d4
	jr z,suma_casilla_pon		;80d6   ; A la posicion
	neg		;80d8   ; cambia el signo
suma_casilla_pon:		; A la posicion
	ld hl,0c5eah		;80da   ; la posicion
	add a,(hl)			;80dd
	ld (hl),a			;80de
suma_casilla_ataque:		; Si hay una pieza que no sea un rey, apunta quien la ataca
	ld a,(0c5e1h)		;80df   ; lo que hay en la otra casilla
	and 007h		;80e2   ; solo la pieza, sin color ni marcas
	jr z,suma_casilla_fin		;80e4   ; Lista
	cp 006h		;80e6
	jr z,suma_casilla_fin		;80e8   ; Lista
	call apunta_ataque		;80ea   ; Apunta en la tabla de D8C6 que la pieza C5E0 ataca o defiende la de C604
suma_casilla_fin:		; Lista
	pop bc			;80ed
	ret			;80ee

; ----------------------------------------------------------------------
; Lo que vale una posicion: material x 4 + actividad / 2, medido desde como estaba al empezar a pensar
; ----------------------------------------------------------------------
recorre_pieza:		; Recorre todo lo que alcanza la pieza C5E0 y lo suma
	ld a,(0c5e0h)		;80ef   ; la pieza que se mira
	and 087h		;80f2
	cp 081h		;80f4   ; peon negro?
	jr nz,recorre_tipo		;80f6   ; Sus direcciones
	dec a			;80f8   ; tipo 0
recorre_tipo:		; Sus direcciones
	and 007h		;80f9   ; solo la pieza, sin color ni marcas
	ld (0c610h),a		;80fb   ; tipo de la que se recorre
	ld iy,(0c610h)		;80fe   ; tipo de la que se recorre
	ld b,(iy-060h)		;8102   ; cuantas
	ld a,(iy-067h)		;8105   ; donde empiezan
	ld (0c614h),a		;8108   ; por que direccion va
	ld iy,(0c614h)		;810b   ; por que direccion va
recorre_direccion:		; Una direccion
	ld c,(iy-07fh)		;810f   ; cuanto suma
	ld a,(0c616h)		;8112   ; hay piezas clavadas?
	or a			;8115   ; cero?
	jr z,recorre_desde		;8116   ; Desde su casilla
	call clavada		;8118   ; esta, y en otra linea?
	jr z,recorre_otra		;811b   ; entonces por ahi no va
recorre_desde:		; Desde su casilla
	ld a,(0c606h)		;811d   ; casilla que se mira
	ld (0c604h),a		;8120   ; casilla de destino
recorre_paso:		; Un paso
	call 055e8h		;8123
	cp 003h		;8126   ; borde
	jr nc,recorre_otra		;8128   ; La siguiente
	or a			;812a
	ex af,af'			;812b
	ld a,(0c610h)		;812c   ; tipo de la que se recorre
	cp 002h		;812f   ; peon?
	jr c,recorre_peon		;8131   ; Los peones
	call suma_casilla		;8133   ; Suma lo que vale la casilla C604 para la pieza que llega a ella
	ex af,af'			;8136
	jr nz,recorre_otra		;8137   ; tapada
	ld a,(0c610h)		;8139   ; tipo de la que se recorre
	cp 006h		;813c   ; el rey, un paso
	jr z,recorre_otra		;813e   ; La siguiente
	cp 003h		;8140   ; el caballo tambien
	jr nc,recorre_paso		;8142   ; Un paso
recorre_otra:		; La siguiente
	inc iy		;8144
	djnz recorre_direccion		;8146
	ret			;8148
recorre_peon:		; Los peones: solo cuentan lo que atacan y si d y e siguen en su casilla
	ld a,b			;8149
	cp 003h		;814a   ; comer?
	jr c,recorre_peon_ataca		;814c   ; La casilla que ataca, aunque este vacia
	ld hl,0c5e0h		;814e   ; la pieza que se mira
	bit 3,(hl)		;8151   ; se ha movido?
	jp nz,recorre_otra		;8153   ; La siguiente
	ld a,(0c606h)		;8156   ; casilla que se mira
	cp 022h		;8159   ; d2
	jr z,recorre_peon_blanco		;815b   ; Que tiene delante
	cp 023h		;815d   ; e2
	jr z,recorre_peon_blanco		;815f   ; Que tiene delante
	cp 054h		;8161   ; d7
	jr z,recorre_peon_negro		;8163   ; O la de abajo
	cp 055h		;8165   ; e7
	jr z,recorre_peon_negro		;8167   ; O la de abajo
	jp recorre_otra		;8169   ; La siguiente
recorre_peon_blanco:		; Que tiene delante
	ld de,0000ah		;816c   ; la casilla de arriba
	jr recorre_peon_delante		;816f
recorre_peon_negro:		; O la de abajo
	ld de,0fff6h		;8171
recorre_peon_delante:		; Tapado es peor
	ld ix,(0c606h)		;8174   ; casilla que se mira
	add ix,de		;8178   ; el sitio siguiente
	ld a,(ix-04bh)		;817a   ; lo que hay en esa casilla
	and 007h		;817d   ; solo la pieza, sin color ni marcas
	jr z,recorre_peon_libre		;817f   ; libre
	ld a,0f9h		;8181   ; -7: peon central sin mover y tapado
	jr recorre_peon_signo		;8183
recorre_peon_libre:		; -4 si solo esta sin mover
	ld a,0fch		;8185
recorre_peon_signo:		; Con el signo de su bando
	bit 7,(hl)		;8187
	jr z,L_818D		;8189
	neg		;818b   ; cambia el signo
L_818D:
	ld hl,0c5eah		;818d   ; la posicion
	add a,(hl)			;8190
	ld (hl),a			;8191
	jp recorre_otra		;8192   ; La siguiente
recorre_peon_ataca:		; La casilla que ataca, aunque este vacia
	ex af,af'			;8195
	call suma_casilla		;8196   ; Suma lo que vale la casilla C604 para la pieza que llega a ella
	jp recorre_otra		;8199   ; La siguiente
valora:		; Valora la posicion para quien acaba de mover y deja la nota en C5E9: cuanto mas baja, mejor para el
	xor a			;819c
	ld (0d638h),a		;819d   ; material a la vista
	ld (0d7cfh),a		;81a0   ; piezas colgadas
	ld (0c5eah),a		;81a3   ; posicion
	ld (0db34h),a		;81a6   ; cuantas piezas
	ld (0c5ebh),a		;81a9   ; lo mas que puede perder quien ha movido
	ld (0c5ech),a		;81ac   ; lo mas que puede ganar
	ld (0c5edh),a		;81af   ; lo segundo
	ld (0c5f1h),a		;81b2   ; lo que arriesga la pieza que acaba de mover
	ld b,078h		;81b5   ; 120 casillas
	ld hl,0d8c6h		;81b7   ; la tabla de ataques
valora_limpia:		; 20h: nadie la ataca ni la defiende
	ld (hl),020h		;81ba   ; cuenta de atacantes menos defensores, desde 20h
	inc hl			;81bc
	ld (hl),000h		;81bd   ; el atacante mas barato, ninguno
	inc hl			;81bf
	djnz valora_limpia		;81c0
	ld de,0db3ch		;81c2   ; +2 en las ocho casillas...
	ld hl,0c54fh		;81c5   ; ...de alrededor del rey blanco
	ld bc,0d6ddh		;81c8
	call suma_rey		;81cb   ; en la tabla de las negras
	ld de,0db3ch		;81ce   ; +2 alrededor del rey
	ld hl,0c550h		;81d1   ; la del rey negro
	ld bc,0d755h		;81d4
	call suma_rey		;81d7   ; y del negro, en la de las blancas
	ld a,015h		;81da   ; a1
valora_casilla:		; Pieza a pieza
	ld (0c606h),a		;81dc   ; casilla que se mira
	ld ix,(0c606h)		;81df   ; casilla que se mira
	ld a,(ix-04bh)		;81e3   ; lo que hay en esa casilla
	or a			;81e6   ; cero?
	jp z,valora_sigue		;81e7   ; vacia
	cp 0ffh		;81ea   ; borde
	jp z,valora_sigue		;81ec   ; Hasta h8
	ld hl,0db34h		;81ef   ; cuantas piezas hay
	inc (hl)			;81f2   ; una pieza mas
	ld hl,0c5e0h		;81f3   ; la pieza que se mira
	ld (hl),a			;81f6
	and 007h		;81f7   ; solo la pieza, sin color ni marcas
	ld (0c60eh),a		;81f9   ; tipo de pieza
	cp 002h		;81fc   ; peon: nada mas
	jr c,valora_pieza		;81fe   ; Su actividad y su valor
	cp 004h		;8200   ; caballo o alfil
	jr c,valora_menor		;8202   ; Caballo o alfil
	cp 006h		;8204   ; rey
	jr z,valora_rey		;8206   ; El rey
	ld a,(0c5e4h)		;8208   ; dama o torre: que jugada es
	cp 007h		;820b   ; hasta la 6, mejor quietas
	jr c,valora_quieta		;820d   ; Rey, dama o torre
	jp valora_pieza		;820f   ; Su actividad y su valor
valora_rey:		; El rey
	bit 4,(hl)		;8212   ; ha enrocado?
	jr z,valora_quieta		;8214   ; Rey, dama o torre
	ld a,00bh		;8216   ; +11
	bit 7,(hl)		;8218
	jr z,valora_castigo_pon		;821a   ; A la posicion
	ld a,0f5h		;821c   ; -11 para las negras
	jp valora_castigo_pon		;821e   ; A la posicion
valora_quieta:		; Rey, dama o torre: castigo si se han movido
	bit 3,(hl)		;8221
	jr z,valora_pieza		;8223   ; Su actividad y su valor
	jp valora_castigo		;8225   ; 7 puntos menos
valora_menor:		; Caballo o alfil: castigo si no se han movido
	bit 3,(hl)		;8228
	jr nz,valora_pieza		;822a   ; Su actividad y su valor
valora_castigo:		; 7 puntos menos
	ld a,0f9h		;822c
	bit 7,(hl)		;822e
	jr z,valora_castigo_pon		;8230   ; A la posicion
	ld a,007h		;8232
valora_castigo_pon:		; A la posicion
	ld hl,0c5eah		;8234   ; la posicion
	add a,(hl)			;8237
	ld (hl),a			;8238
valora_pieza:		; Su actividad y su valor
	call recorre_pieza		;8239   ; Recorre todo lo que alcanza la pieza C5E0 y lo suma
	ld ix,(0c60eh)		;823c   ; tipo de pieza
	ld a,(ix-05ah)		;8240   ; 2 peon, 6 caballo, 7 alfil, 10 torre, 18 dama, 20 rey
	ld d,a			;8243
	cp 003h		;8244   ; los peones no entran en la cuenta del final de partida
	jr c,valora_material		;8246   ; Solo en la posicion de partida
	ld hl,0d638h		;8248   ; lo que valen las piezas del tablero
	add a,(hl)			;824b
	ld (hl),a			;824c
valora_material:		; Solo en la posicion de partida: despues, el material lo lleva 89CB
	ld a,(0c5e5h)		;824d   ; la profundidad
	or a			;8250   ; cero?
	jr nz,valora_sigue		;8251   ; Hasta h8
	ld a,d			;8253
	ld hl,0c5e0h		;8254   ; la pieza que se mira
	bit 7,(hl)		;8257
	jr z,valora_material_pon		;8259   ; Blancas, mas
	neg		;825b   ; cambia el signo
valora_material_pon:		; Blancas, mas; negras, menos
	ld hl,0c5eeh		;825d   ; el balance de material
	add a,(hl)			;8260
	ld (hl),a			;8261
valora_sigue:		; Hasta h8
	ld a,(0c606h)		;8262   ; casilla que se mira
	inc a			;8265
	cp 063h		;8266
	jp nz,valora_casilla		;8268   ; Pieza a pieza
	call mira_colgadas		;826b   ; que piezas estan colgadas
	call valora_reyes		;826e   ; los reyes
	ld a,(0c5f1h)		;8271   ; lo que arriesga la pieza que acaba de mover
	and a			;8274   ; cero?
	jr z,valora_pierde		;8275   ; Lo que el contrario puede comer, menos un punto
	cp 001h		;8277   ; la pieza que ha movido esta en peligro?
	jr z,valora_pierde		;8279   ; Lo que el contrario puede comer, menos un punto
	ld a,(0c5edh)		;827b   ; entonces su mejor amenaza no vale: la segunda pasa a ser la primera
	ld (0c5ech),a		;827e   ; su mejor amenaza
	xor a			;8281
	ld (0c5edh),a		;8282   ; la segunda
valora_pierde:		; Lo que el contrario puede comer, menos un punto
	ld a,(0c5ebh)		;8285   ; lo mas que puede perder
	or a			;8288   ; cero?
	jr z,valora_gana		;8289   ; Y la mitad de la SEGUNDA amenaza propia
	dec a			;828b
valora_gana:		; Y la mitad de la SEGUNDA amenaza propia: de la primera el contrario se libra
	ld b,a			;828c
	ld a,(0c5ech)		;828d   ; su mejor amenaza
	and a			;8290   ; cero?
	jr z,valora_junta		;8291   ; Junta material y posicion
	ld a,(0c5edh)		;8293   ; la segunda
	and a			;8296   ; cero?
	jr z,valora_junta		;8297   ; Junta material y posicion
	dec a			;8299
	srl a		;829a   ; la mitad
valora_junta:		; Junta material y posicion
	sub b			;829c
	ld b,a			;829d
	ld a,(0d7cfh)		;829e   ; piezas colgadas del contrario menos las propias
	add a,a			;82a1   ; dos puntos por pieza colgada de mas
	ld hl,0c5deh		;82a2   ; el bando que mueve en la busqueda
	bit 7,(hl)		;82a5
	jr z,valora_junta_colgadas		;82a7   ; A la posicion
	neg		;82a9   ; cambia el signo
valora_junta_colgadas:		; A la posicion
	ld hl,0c5eah		;82ab   ; la posicion
	add a,(hl)			;82ae
	ld (hl),a			;82af
	ld a,b			;82b0
	ld hl,0c5deh		;82b1   ; el bando que mueve en la busqueda
	bit 7,(hl)		;82b4
	jr z,valora_nota		;82b6   ; Todo, contra lo que habia al empezar a pensar
	neg		;82b8   ; cambia el signo
valora_nota:		; Todo, contra lo que habia al empezar a pensar
	ld hl,0c5eeh		;82ba   ; el balance de material
	add a,(hl)			;82bd   ; material, con lo que esta en el aire
	ld hl,0c5f0h		;82be   ; el material de partida
	sub (hl)			;82c1   ; menos el de partida
	ld b,a			;82c2
	ld a,01dh		;82c3   ; tope: 29
	call recorta		;82c5   ; A = B, sin pasar de +A ni de -A
	ld e,a			;82c8
	ld a,(0c5eah)		;82c9   ; la posicion
	bit 7,a		;82cc   ; bit 7: negra?
	jr z,valora_posicion		;82ce   ; La posicion, a la mitad
	neg		;82d0   ; cambia el signo
	srl a		;82d2   ; la mitad
	neg		;82d4   ; cambia el signo
	jr valora_posicion_tope		;82d6
valora_posicion:		; La posicion, a la mitad
	srl a		;82d8   ; la mitad
	ld (0c5eah),a		;82da   ; la posicion
valora_posicion_tope:		; Con tope: 8, lo que vale un peon
	ld hl,0c5efh		;82dd   ; la posicion de partida
	sub (hl)			;82e0   ; menos la de partida
	ld b,a			;82e1
	ld a,008h		;82e2   ; tope 8
	call recorta		;82e4   ; A = B, sin pasar de +A ni de -A
	ld d,a			;82e7
	ld a,e			;82e8
	add a,a			;82e9
	add a,a			;82ea   ; material x 4
	add a,d			;82eb   ; mas posicion
	ld hl,0c5deh		;82ec   ; el bando que mueve en la busqueda
	bit 7,(hl)		;82ef
	jr nz,valora_guarda		;82f1   ; 80h es quedarse como estaba
	neg		;82f3   ; del lado de quien ha movido, cuanto mas bajo mejor
valora_guarda:		; 80h es quedarse como estaba
	add a,080h		;82f5
	ld (0c5e9h),a		;82f7   ; la nota: 80h igual, menos mejor para quien ha movido
	ld ix,(0c61ah)		;82fa   ; la jugada que se mira
	ld (ix+005h),a		;82fe   ; en la jugada
	ld bc,0d6ddh		;8301
	ld de,0db53h		;8304   ; y quita el +2 de los reyes
	ld hl,0c54fh		;8307   ; la casilla del rey blanco
	call suma_rey		;830a   ; Suma la tabla DE a las casillas de alrededor del rey
	ld bc,0d755h		;830d
	ld de,0db53h		;8310   ; -2 alrededor del rey
	ld hl,0c550h		;8313   ; la del rey negro
	call suma_rey		;8316   ; Suma la tabla DE a las casillas de alrededor del rey
	ret			;8319
clavada:		; Z si la pieza esta clavada y la direccion C no es la de la clavada
	push bc			;831a
	ld d,c			;831b
	ld c,a			;831c
	ld b,000h		;831d
	ld a,(0c606h)		;831f   ; casilla que se mira
	ld hl,0c53bh		;8322   ; la lista de clavadas
	cpir		;8325
	jr nz,clavada_no		;8327   ; no esta
	push hl			;8329
	pop ix		;832a
	ld a,(ix+009h)		;832c   ; la direccion de la clavada
	cp d			;832f   ; en la misma linea?
	jr z,clavada_no		;8330   ; Puede ir
	neg		;8332   ; cambia el signo
	cp d			;8334   ; o en la contraria
	jr nz,clavada_si		;8335   ; No puede
clavada_no:		; Puede ir
	or 001h		;8337
	pop bc			;8339
	ret			;833a
clavada_si:		; No puede
	xor a			;833b
	pop bc			;833c
	ret			;833d
recorta:		; A = B, sin pasar de +A ni de -A
	bit 7,b		;833e
	jp z,recorta_positivo		;8340   ; Por arriba
	neg		;8343   ; cambia el signo
	cp b			;8345
	ret nc			;8346
	ld a,b			;8347
	ret			;8348
recorta_positivo:		; Por arriba
	cp b			;8349
	ret c			;834a
	ld a,b			;834b
	ret			;834c

; ----------------------------------------------------------------------
; Ordenar las jugadas: la mejor, delante
; ----------------------------------------------------------------------
prueba_jugada:		; Hace la jugada C61A, la valora y la deshace. Nota 0: ilegal; 1: da jaque
	call hace		;834d   ; la hace
	call jaques_y_clavadas		;8350   ; jaques y clavadas
	ld a,(0db35h)		;8353   ; 1 jugada ilegal, 2 da jaque
	dec a			;8356   ; 0 ilegal, 1 jaque, 0FFh lo demas
	ld ix,(0c61ah)		;8357   ; la jugada que se mira
	ld (ix+005h),a		;835b   ; la nota
	ld (0c5e9h),a		;835e   ; la nota: 80h igual, menos mejor para quien ha movido
	cp 002h		;8361
	jr nc,prueba_valora		;8363   ; La valora
	ld a,(0d636h)		;8365   ; la profundidad pedida
	cp 002h		;8368   ; primera pasada?
	jr nz,prueba_deshace		;836a   ; Y la deshace
	ld a,(0c5e9h)		;836c   ; la nota: 80h igual, menos mejor para quien ha movido
	cp 001h		;836f
	jr nz,prueba_deshace		;8371   ; Y la deshace
prueba_valora:		; La valora
	call cuenta_legales		;8373   ; Cuenta las valoradas en el primer nivel y guarda la ultima
	call valora		;8376   ; Valora la posicion para quien acaba de mover y deja la nota en C5E9
prueba_deshace:		; Y la deshace
	call deshace		;8379   ; Deshace la jugada C61A
	ret			;837c
ordena:		; Valora la lista recien hecha y la deja ordenada, de menor a mayor nota
	ld bc,(0c618h)		;837d   ; la lista de esta profundidad
	ld de,00000h		;8381
	xor a			;8384
	ld (0db39h),a		;8385   ; cuanto le saca la mejor a la segunda
ordena_jugada:		; Saca la siguiente de la lista
	ld h,b			;8388
	ld l,c			;8389
	ld c,(hl)			;838a
	inc hl			;838b
	ld b,(hl)			;838c
	ld (hl),d			;838d
	dec hl			;838e
	ld (hl),e			;838f
	xor a			;8390
	cp b			;8391
	ret z			;8392   ; no quedan
	ld (0c61ah),bc		;8393   ; la jugada que se mira
	ld a,(0c5e5h)		;8397   ; la profundidad
	ld hl,0d636h		;839a   ; la profundidad pedida
	cp (hl)			;839d   ; en la ultima profundidad?
	jr nc,ordena_rapido		;839e   ; Ahi basta una nota rapida
	call prueba_jugada		;83a0   ; Hace la jugada C61A, la valora y la deshace. Nota 0
	jr ordena_busca		;83a3
ordena_rapido:		; Ahi basta una nota rapida
	call nota_rapida		;83a5   ; Para la ultima profundidad
ordena_busca:		; Busca su sitio entre las ya ordenadas
	ld hl,(0c618h)		;83a8   ; la lista de esta profundidad
	ld bc,(0c61ah)		;83ab   ; la jugada que se mira
	ld a,001h		;83af
	ld (0db38h),a		;83b1   ; 1: de momento es la primera
ordena_compara:		; Compara con la siguiente
	ld e,(hl)			;83b4   ; la direccion de la tabla
	inc hl			;83b5
	ld d,(hl)			;83b6
	xor a			;83b7
	cp d			;83b8
	jr z,ordena_mete		;83b9   ; el final
	push de			;83bb
	pop ix		;83bc
	ld a,(0c5e9h)		;83be   ; la nota: 80h igual, menos mejor para quien ha movido
	cp 001h		;83c1   ; los jaques, delante
	jr z,ordena_mete		;83c3   ; La mete aqui
	sub (ix+005h)		;83c5   ; la nota
	jr nc,ordena_sigue		;83c8   ; es peor: mas atras
ordena_mete:		; La mete aqui
	ld (hl),b			;83ca
	dec hl			;83cb
	ld (hl),c			;83cc
	ld l,a			;83cd
	ld a,(0db38h)		;83ce   ; va la primera
	or a			;83d1   ; cero?
	jp z,ordena_jugada		;83d2   ; no va la primera
	ld a,l			;83d5
	neg		;83d6   ; cambia el signo
	ld (0db39h),a		;83d8   ; lo que le saca a la que era mejor
	jp ordena_jugada		;83db   ; Saca la siguiente de la lista
ordena_sigue:		; Mas atras
	ex de,hl			;83de
	xor a			;83df
	ld (0db38h),a		;83e0   ; va la primera
	jp ordena_compara		;83e3   ; Compara con la siguiente
jaques_y_clavadas:		; Sale de cada rey en las 16 direcciones: DB35 = 1 si la jugada es ilegal, 2 si da jaque; y apunta las clavadas
	xor a			;83e6
	ld (0c616h),a		;83e7   ; clavadas, ninguna
	ld (0db35h),a		;83ea   ; ni jaque
	ld de,0c54fh		;83ed   ; los dos reyes
	ld (0db36h),de		;83f0   ; el rey que se mira
jaques_rey:		; Un rey
	ld a,(de)			;83f4
	cp 0ffh		;83f5   ; ya estan los dos
	ret z			;83f7
	ld (0c606h),a		;83f8   ; casilla que se mira
	ld ix,(0c606h)		;83fb   ; casilla que se mira
	ld a,(ix-04bh)		;83ff   ; lo que hay en esa casilla
	ld (0c5e0h),a		;8402   ; la pieza que se mira
	ld b,010h		;8405   ; 16 direcciones
	xor a			;8407
	ld (0c614h),a		;8408   ; por que direccion va
	ld iy,(0c614h)		;840b   ; por que direccion va
jaques_direccion:		; Una direccion
	ld a,(0c606h)		;840f   ; casilla que se mira
	ld (0c604h),a		;8412   ; casilla de destino
	xor a			;8415
	ld (0c608h),a		;8416   ; ninguna propia delante
	ld d,000h		;8419
	ld c,(iy-07fh)		;841b   ; cuanto suma esa direccion
	ld a,b			;841e
	cp 009h		;841f   ; los saltos de caballo, aparte
	jp c,jaque_caballo		;8421   ; Los saltos
jaques_paso:		; Avanza hasta topar con algo
	inc d			;8424
	call 055e8h		;8425
	and a			;8428   ; cero?
	jr z,jaques_paso		;8429   ; Avanza hasta topar con algo
	cp 003h		;842b   ; el borde
	jp z,jaques_otra		;842d   ; La siguiente direccion, o el otro rey
	cp 002h		;8430   ; propia?
	ld a,(0c608h)		;8432   ; otra casilla
	jr z,jaques_propia		;8435   ; Una propia
	and a			;8437   ; hay una propia en medio?
	jp z,jaque_directo		;8438   ; no: puede ser jaque
	ld a,(0c60ch)		;843b   ; tipo de la otra
	cp 005h		;843e   ; dama: clava por todas
	jp z,jaques_clavada		;8440   ; Apunta la clavada
	ld l,a			;8443
	ld a,b			;8444
	cp 005h		;8445   ; recta o diagonal?
	jr c,jaques_clava_recta		;8447   ; Por la recta, la torre
	ld a,l			;8449
	cp 003h		;844a   ; alfil
	jp nz,jaques_otra		;844c   ; La siguiente direccion, o el otro rey
	jp jaques_clavada		;844f   ; Apunta la clavada
jaques_clava_recta:		; Por la recta, la torre
	ld a,l			;8452
	cp 004h		;8453   ; torre
	jp nz,jaques_otra		;8455   ; La siguiente direccion, o el otro rey
	jp jaques_clavada		;8458   ; Apunta la clavada
jaques_propia:		; Una propia: candidata a clavada
	and a			;845b   ; cero?
	jp nz,jaques_otra		;845c   ; la segunda: ya no hay clavada
	ld a,(0c604h)		;845f   ; casilla de destino
	ld (0c608h),a		;8462   ; donde esta
	jp jaques_paso		;8465   ; Avanza hasta topar con algo
jaques_clavada:		; Apunta la clavada: direccion y casilla
	ld hl,0c616h		;8468   ; cuantas clavadas hay
	inc (hl)			;846b   ; una mas
	ld ix,(0c616h)		;846c   ; cuantas clavadas hay
	ld (ix+044h),c		;8470   ; la direccion
	ld a,(0c608h)		;8473   ; otra casilla
	ld (ix+03ah),a		;8476   ; la casilla
jaques_otra:		; La siguiente direccion, o el otro rey
	inc iy		;8479
	djnz jaques_vuelve		;847b
	ld de,(0db36h)		;847d   ; el rey que se mira
	inc de			;8481
	ld (0db36h),de		;8482   ; el rey que se mira
	jp jaques_rey		;8486   ; Un rey
jaques_vuelve:		; Otra direccion
	jp jaques_direccion		;8489   ; Una direccion

; ----------------------------------------------------------------------
; La busqueda: profundizacion por pasos con poda alfa-beta
; ----------------------------------------------------------------------
busca:		; Deja en C61E la mejor jugada del bando C5DD
	call apertura		;848c   ; en la jugada 1 no piensa: tiene cuatro apuntadas
	ld hl,0c4b5h		;848f   ; el tablero de 10 x 12
	ld bc,00078h		;8492
	ld de,0d63bh		;8495   ; copia del tablero, por si hay que cortar
	ldir		;8498   ; los copia
	ld hl,(0c54fh)		;849a   ; la casilla del rey blanco
	ld (0d6b7h),hl		;849d   ; y de los reyes
	ld a,(0c5e4h)		;84a0   ; el numero de jugada
	ld (0d6bbh),a		;84a3   ; y del numero de jugada
	xor a			;84a6
	ld (0c5eeh),a		;84a7   ; material a cero
	ld (0d7d1h),a		;84aa   ; 1 o mas: solo quedan comidas
	ld (0c480h),a		;84ad   ; 1 en los finales de partida
	ld (0c5e5h),a		;84b0   ; profundidad 0
	ld a,002h		;84b3   ; la primera pasada, a dos jugadas
	ld (0d636h),a		;84b5   ; la profundidad pedida
	ld hl,00000h		;84b8
	ld (0c61eh),hl		;84bb   ; la jugada elegida: origen
	ld (0d6c1h),hl		;84be   ; la de la primera
	ld hl,0c636h		;84c1   ; la memoria de jugadas, vacia
	ld (0c622h),hl		;84c4   ; el sitio libre
	ld hl,0c578h		;84c7   ; la pila de listas de jugadas
	ld (0c618h),hl		;84ca   ; la lista de esta profundidad
	ld a,(0c5ddh)		;84cd   ; que bando lleva el ordenador
	xor 080h		;84d0   ; cambia de bando
	ld (0c5deh),a		;84d2   ; primero valora la posicion como si acabara de mover el contrario
	ld hl,0c552h		;84d5   ; la escalera de notas
	ld (0c61ch),hl		;84d8   ; la nota de esta profundidad
	ld b,00eh		;84db
	xor a			;84dd
busca_limpia:		; Todas las notas a cero
	ld (hl),a			;84de
	inc hl			;84df
	djnz busca_limpia		;84e0
	ld (0c5efh),a		;84e2   ; la posicion de partida
	ld (0c5f0h),a		;84e5   ; el material de partida
	call jaques_y_clavadas		;84e8   ; Sale de cada rey en las 16 direcciones
	call valora		;84eb   ; como esta ahora
	ld a,(0c5deh)		;84ee   ; el bando que mueve en la busqueda
	xor 080h		;84f1   ; y ahora si, su turno
	ld (0c5deh),a		;84f3   ; el bando que mueve en la busqueda
	ld a,(0c5eah)		;84f6   ; la posicion
	ld (0c5efh),a		;84f9   ; la posicion de partida
	ld a,(0c5eeh)		;84fc   ; el balance de material
	ld (0c5f0h),a		;84ff   ; el material de partida
	ld a,(0d638h)		;8502   ; lo que valen las piezas del tablero
	cp 041h		;8505   ; menos de 65 puntos en piezas?
	jr nc,baja		;8507   ; Una jugada mas de profundidad
	ld a,001h		;8509
	ld (0c480h),a		;850b   ; final de partida: los reyes ya no atraen
baja:		; Una jugada mas de profundidad
	ld hl,0c5e5h		;850e   ; la profundidad
	inc (hl)			;8511
	xor a			;8512
	ld (0d7d0h),a		;8513   ; jugadas legales valoradas
	ld (0c5e8h),a		;8516   ; hay alguna jugada legal
	call genera		;8519   ; todas las jugadas
	call ordena		;851c   ; ordenadas
	ld a,(0c5e5h)		;851f   ; la profundidad
	ld hl,0d636h		;8522   ; la profundidad pedida
	cp (hl)			;8525   ; no es la ultima
	call c,cuantas_mirar		;8526   ; cuantas mirar
	call mejor_delante		;8529   ; delante, la que fue mejor en esta profundidad
	call unica		;852c   ; si solo hay una legal, no piensa mas
	ld hl,(0c618h)		;852f   ; la lista de esta profundidad
	ld (0c61ah),hl		;8532   ; la jugada que se mira
siguiente_y_mira:		; Gasta una y mira el reloj
	ld de,0c628h		;8535   ; cuantas quedan por mirar en cada profundidad
	ld hl,(0c5e5h)		;8538   ; la profundidad
	add hl,de			;853b
	dec (hl)			;853c   ; una menos por mirar
	call mira_reloj		;853d   ; ensena la mejor y mira si hay que cortar
siguiente:		; La siguiente jugada de la lista
	ld hl,(0c61ah)		;8540   ; la jugada que se mira
	ld e,(hl)			;8543   ; la direccion de la tabla
	inc hl			;8544
	ld d,(hl)			;8545
	ld a,d			;8546
	and a			;8547   ; cero?
	jp z,sin_jugadas		;8548   ; no quedan
	ld (0c61ah),de		;854b   ; la jugada que se mira
	ld hl,(0c618h)		;854f   ; la lista de esta profundidad
	ld (hl),e			;8552
	inc hl			;8553
	ld (hl),d			;8554
	ld a,(0c5e5h)		;8555   ; la profundidad
	ld hl,0d636h		;8558   ; la profundidad pedida
	cp (hl)			;855b   ; por encima de la profundidad pedida?
	jr c,interior		;855c   ; Por encima de la ultima profundidad
	call hace		;855e   ; la hace
	call jaques_y_clavadas		;8561   ; Sale de cada rey en las 16 direcciones
	ld a,(0db35h)		;8564   ; 1 jugada ilegal, 2 da jaque
	cp 001h		;8567   ; ilegal?
	jr nz,hoja		;8569   ; En la profundidad pedida
	call deshace		;856b   ; la deshace
	jp siguiente		;856e   ; La siguiente jugada de la lista
hoja:		; En la profundidad pedida: valorar, o mirar una mas si hay cambios o jaque
	ld hl,0d636h		;8571   ; la profundidad pedida
	ld a,(0c5e5h)		;8574   ; la profundidad
	cp (hl)			;8577
	jp nz,valora_hoja		;8578   ; una mas alla: ya solo valora
	ld ix,(0c61ah)		;857b   ; la jugada que se mira
	ld a,(ix+005h)		;857f   ; la nota
	cp 083h		;8582   ; cambio de piezas mas o menos igual...
	jr nc,hoja_jaque		;8584   ; Un jaque tambien se mira una jugada mas
	cp 07dh		;8586   ; ...entre 7Dh y 82h?
	jr nc,baja_ya		;8588   ; si: una jugada mas
hoja_jaque:		; Un jaque tambien se mira una jugada mas
	ld a,(0db35h)		;858a   ; 1 jugada ilegal, 2 da jaque
	cp 002h		;858d
	jr z,baja_ya		;858f   ; Cambia de bando y baja
	jp valora_hoja		;8591   ; Valora y deshace
interior:		; Por encima de la ultima profundidad
	ld ix,(0c61ah)		;8594   ; la jugada que se mira
	ld a,(ix+005h)		;8598   ; la nota
	and a			;859b   ; cero?
	jr z,siguiente		;859c   ; ilegal
	call quedan_plazas		;859e   ; quedan plazas?
	jp z,siguiente_y_mira		;85a1   ; no: solo entran jaques y comidas
	call hace		;85a4   ; la hace
baja_ya:		; Cambia de bando y baja
	ld hl,0c5deh		;85a7   ; el bando que mueve en la busqueda
	ld a,080h		;85aa
	xor (hl)			;85ac   ; bit 7: distinto color?
	ld (hl),a			;85ad
	bit 7,a		;85ae   ; bit 7: negra?
	jr nz,baja_notas		;85b0   ; Hereda la cota de dos escalones antes
	ld hl,0c5e4h		;85b2   ; el numero de jugada
	inc (hl)			;85b5   ; mueven blancas: una jugada mas
baja_notas:		; Hereda la cota de dos escalones antes
	ld hl,(0c61ch)		;85b6   ; la nota de esta profundidad
	ld a,(hl)			;85b9
	inc hl			;85ba
	inc hl			;85bb
	ld (hl),a			;85bc
	dec hl			;85bd
	ld (0c61ch),hl		;85be   ; un escalon mas
	jp baja		;85c1   ; Una jugada mas de profundidad
sin_jugadas:		; Se han acabado las de este nivel
	ld a,(0c5e8h)		;85c4   ; hay alguna jugada legal
	and a			;85c7   ; cero?
	jr nz,sube_nota		;85c8   ; habia legales
	ld a,(0c5e7h)		;85ca   ; estaba en jaque?
	or a			;85cd
	ld a,080h		;85ce   ; ahogado: vale lo mismo que quedarse como estaba
	jp z,nota_nueva		;85d0   ; Compara la nota con las cotas
	ld hl,(0c5e5h)		;85d3   ; la profundidad
	dec hl			;85d6
	dec hl			;85d7
	ld de,0c628h		;85d8   ; cuantas quedan por mirar en cada profundidad
	add hl,de			;85db
	ld a,(hl)			;85dc
	cp 003h		;85dd
	jr c,mate_hallado		;85df   ; 0FFh
	inc (hl)			;85e1   ; una plaza mas para quien da mate
mate_hallado:		; 0FFh: mate
	ld a,0ffh		;85e2   ; 0FFh: ninguno
	jp nota_nueva		;85e4   ; Compara la nota con las cotas
sube_nota:		; Sube con la mejor nota encontrada
	ld a,(0c5e5h)		;85e7   ; la profundidad
	cp 001h		;85ea   ; arriba del todo?
	jp z,pasada_nueva		;85ec   ; acaba la pasada
	call sube		;85ef   ; deshace la jugada que llevo aqui
	ld hl,(0c61ch)		;85f2   ; la nota de esta profundidad
	inc hl			;85f5
	inc hl			;85f6
	ld a,(hl)			;85f7
	dec hl			;85f8
	dec hl			;85f9
	jp compara_nota		;85fa   ; Poda
valora_hoja:		; Valora y deshace
	call valora		;85fd   ; Valora la posicion para quien acaba de mover y deja la nota en C5E9
	call deshace		;8600   ; Deshace la jugada C61A
	ld a,(0c5e9h)		;8603   ; la nota: 80h igual, menos mejor para quien ha movido
nota_nueva:		; Compara la nota con las cotas
	ld hl,0c5e8h		;8606   ; hay alguna jugada legal
	set 0,(hl)		;8609   ; hay al menos una legal
	ld hl,(0c61ch)		;860b   ; la nota de esta profundidad
compara_nota:		; Poda: si el contrario ya tiene algo mejor, esta rama sobra
	cp (hl)			;860e
	jr c,poda		;860f   ; Sube sin mirar el resto
	jr z,poda		;8611   ; poda
	neg		;8613   ; vista por el otro bando
	inc hl			;8615
	cp (hl)			;8616   ; mejora?
	jp c,siguiente_y_mira		;8617   ; no
	jr nz,mejora		;861a   ; si
	ld d,a			;861c
	ld a,r		;861d   ; igual: a cara o cruz con el registro R
	and 001h		;861f
	jp z,siguiente_y_mira		;8621   ; se queda la de antes
	ld a,d			;8624
mejora:		; La mejor de este nivel hasta ahora
	ld (hl),a			;8625
	ld a,(0c5e5h)		;8626   ; la profundidad
	cp 001h		;8629   ; arriba del todo?
	jp nz,guarda_mejor		;862b   ; La mejor de cada profundidad, para probarla la primera en la pasada siguiente
	ld de,00004h		;862e
	ld hl,0d6bfh		;8631   ; la mejor jugada de cada profundidad
	add hl,de			;8634
	ld e,(hl)			;8635   ; la direccion de la tabla
	inc hl			;8636
	ld d,(hl)			;8637
	ld (0dbd9h),de		;8638   ; la respuesta que espera: el consejo de HOME
	ld ix,(0c61ah)		;863c   ; la jugada que se mira
	ld e,(ix+002h)		;8640   ; origen
	ld d,(ix+003h)		;8643   ; destino
	ld (0c61eh),de		;8646   ; la jugada elegida
	ld a,(0c553h)		;864a   ; la mejor nota de la primera profundidad
	cp 0ffh		;864d   ; mate?
	ld a,(0c5e5h)		;864f   ; la profundidad
	jp nz,guarda_mejor		;8652   ; La mejor de cada profundidad, para probarla la primera en la pasada siguiente
	ret			;8655   ; mate: no hace falta pensar mas
poda:		; Sube sin mirar el resto
	call sube		;8656   ; Deshace la jugada del nivel de arriba y vuelve a el
	jp siguiente_y_mira		;8659   ; Gasta una y mira el reloj
guarda_mejor:		; La mejor de cada profundidad, para probarla la primera en la pasada siguiente
	ld hl,0d6bfh		;865c   ; la mejor jugada de cada profundidad
	ld d,000h		;865f
	add a,a			;8661   ; dos bytes por entrada
	ld e,a			;8662
	add hl,de			;8663
	ld ix,(0c61ah)		;8664   ; la jugada que se mira
	ld a,(ix+002h)		;8668   ; origen
	ld (hl),a			;866b
	inc hl			;866c
	ld a,(ix+003h)		;866d   ; destino
	ld (hl),a			;8670
	jp siguiente_y_mira		;8671   ; Gasta una y mira el reloj
mira_reloj:		; Senala en el tablero la jugada elegida y corta si se ha acabado el tiempo
	call teclas_pensando		;8674   ; el teclado
	ld hl,(0c61eh)		;8677   ; la jugada elegida: origen
	ld a,h			;867a
	or l			;867b
	ret z			;867c   ; todavia no hay ninguna
	call 05094h		;867d   ; a letras
	ld a,001h		;8680
	ld (0c083h),a		;8682   ; 1 mientras se ensena la jugada pensada (nadie lo lee)
	call 06cbch		;8685   ; los dos marcos
	ld a,(0dbdbh)		;8688   ; 1 no empezar otra pasada, 2 cortar
	cp 002h		;868b   ; cortar?
	ret nz			;868d
	xor a			;868e
	ld (0c083h),a		;868f   ; 1 mientras se ensena la jugada pensada (nadie lo lee)
	ld hl,0d63bh		;8692   ; copia del tablero
	ld bc,00078h		;8695
	ld de,0c4b5h		;8698   ; el tablero de antes de pensar
	ldir		;869b   ; los copia
	ld hl,(0d6b7h)		;869d   ; copia de los reyes
	ld (0c54fh),hl		;86a0   ; los reyes
	ld a,(0d6bbh)		;86a3   ; copia del numero de jugada
	ld (0c5e4h),a		;86a6   ; el numero de jugada
	pop af			;86a9   ; y vuelve directamente a quien pidio la jugada
	ret			;86aa
teclas_pensando:		; Mientras piensa: SELECT ensena el registro y ESC la obliga a mover
	push ix		;86ab
	push iy		;86ad
	ld a,(0c3feh)		;86af   ; 1 juega una persona, 0 demostracion
	or a			;86b2   ; cero?
	jr z,teclas_pensando_demo		;86b3   ; en la demostracion
	ld a,(0dbc9h)		;86b5   ; 0FFh: se ve el registro
	or a			;86b8   ; cero?
	jr z,teclas_pensando_mira		;86b9   ; Las dos teclas
	ld hl,0dc08h		;86bb   ; el reloj de blancas
	call 04265h		;86be   ; el reloj de blancas
	ld hl,0dc1ah		;86c1   ; el reloj de negras
	call 04265h		;86c4   ; y el de negras
teclas_pensando_mira:		; Las dos teclas
	ld a,(0c037h)		;86c7   ; fila 7 del teclado
	bit 6,a		;86ca   ; SELECT
	call z,04d51h		;86cc   ; cambia entre tablero y registro
	ld a,(0c037h)		;86cf   ; fila 7 del teclado
	bit 2,a		;86d2   ; ESC
	jr nz,teclas_pensando_fin		;86d4   ; Devuelve los registros
	ld a,002h		;86d6   ; como si se hubiera acabado el tiempo
	ld (0dbdbh),a		;86d8   ; 1 no empezar otra pasada, 2 cortar
	ld a,(0dbc9h)		;86db   ; 0FFh: se ve el registro
	or a			;86de   ; cero?
	call nz,04d51h		;86df
teclas_pensando_fin:		; Devuelve los registros
	pop iy		;86e2
	pop ix		;86e4
	ret			;86e6
teclas_pensando_demo:		; En la demostracion, cualquier boton la corta
	call 043c4h		;86e7
	jr nz,teclas_pensando_fin		;86ea   ; Devuelve los registros
	ld a,002h		;86ec
	ld (0dbdbh),a		;86ee   ; 1 no empezar otra pasada, 2 cortar
	jr teclas_pensando_fin		;86f1
sube:		; Deshace la jugada del nivel de arriba y vuelve a el
	ld hl,0c5deh		;86f3   ; el bando que mueve en la busqueda
	ld a,080h		;86f6
	xor (hl)			;86f8   ; cambia de bando
	ld (hl),a			;86f9
	bit 7,a		;86fa   ; bit 7: negra?
	jr z,sube_listas		;86fc   ; Recupera su lista y su sitio
	ld hl,0c5e4h		;86fe   ; el numero de jugada
	dec (hl)			;8701   ; la jugada vuelve atras
sube_listas:		; Recupera su lista y su sitio
	ld hl,(0c61ch)		;8702   ; la nota de esta profundidad
	dec hl			;8705
	ld (0c61ch),hl		;8706   ; la nota de esta profundidad
	ld hl,0c5e5h		;8709   ; la profundidad
	dec (hl)			;870c   ; una profundidad menos
	ld hl,(0c618h)		;870d   ; la lista de esta profundidad
	dec hl			;8710
	ld d,(hl)			;8711
	dec hl			;8712
	ld e,(hl)			;8713
	ld (0c622h),de		;8714   ; la memoria de esa lista, libre
	dec hl			;8718
	ld d,(hl)			;8719
	dec hl			;871a
	ld e,(hl)			;871b
	ld (0c618h),hl		;871c   ; la lista de esta profundidad
	ld (0c61ah),de		;871f   ; la jugada que se mira
	call deshace		;8723   ; la deshace
	ret			;8726

; ----------------------------------------------------------------------
; Las aperturas: solo la primera jugada
; ----------------------------------------------------------------------
apertura:		; En la jugada 1, una de las cuatro apuntadas; y no vuelve a la busqueda
	ld a,(0c5e4h)		;8727   ; el numero de jugada
	cp 001h		;872a
	ret nz			;872c
	pop af			;872d   ; se salta la busqueda
	ld hl,0c553h		;872e   ; la mejor nota de la primera profundidad
	ld (hl),000h		;8731
	ld hl,0c440h		;8733   ; la lista
	ld (0db83h),hl		;8736   ; la apertura elegida
	ld hl,0db83h		;8739   ; la apertura elegida
	ld a,(0c5ddh)		;873c   ; que bando lleva
	and a			;873f   ; cero?
	jr nz,apertura_negras		;8740   ; Las negras contestan segun la primera de las blancas
	ld a,r		;8742   ; blancas: a cara o cruz
	bit 0,a		;8744
	jr z,apertura_ya		;8746   ; e2-e4
	inc (hl)			;8748   ; o d2-d4
	inc (hl)			;8749
	inc (hl)			;874a
	jr apertura_ya		;874b
apertura_negras:		; Las negras contestan segun la primera de las blancas
	inc (hl)			;874d
	inc (hl)			;874e
	inc (hl)			;874f
	inc (hl)			;8750
	inc (hl)			;8751
	inc (hl)			;8752
	ld ix,(0c61ah)		;8753   ; la jugada que se mira
	ld a,(ix+002h)		;8757   ; de donde salio
	cp 016h		;875a   ; b1: caballo
	jr z,apertura_d5		;875c   ; Caballos, d2, f2, g2 y h2
	cp 01bh		;875e   ; g1: el otro
	jr z,apertura_d5		;8760   ; Caballos, d2, f2, g2 y h2
	cp 022h		;8762   ; d2
	jr z,apertura_d5		;8764   ; d7-d5
	jr c,apertura_ya		;8766   ; a2, b2 y c2: e7-e5
	cp 023h		;8768   ; e2: e7-e5
	jr z,apertura_ya		;876a   ; La deja elegida
apertura_d5:		; Caballos, d2, f2, g2 y h2: d7-d5
	inc (hl)			;876c
	inc (hl)			;876d
	inc (hl)			;876e
apertura_ya:		; La deja elegida
	ld hl,(0db83h)		;876f   ; la apertura elegida
	ld e,(hl)			;8772   ; la direccion de la tabla
	inc hl			;8773
	ld d,(hl)			;8774
	ld (0c61eh),de		;8775   ; la jugada elegida: origen
	ret			;8779
unica:		; Si solo hay una jugada legal, la hace sin pensar
	ld a,(0c5e5h)		;877a   ; la profundidad
	cp 001h		;877d
	ret nz			;877f
	ld a,(0d7d0h)		;8780   ; jugadas legales valoradas
	cp 001h		;8783   ; cuantas se han valorado
	ret nz			;8785
	ld hl,(0d639h)		;8786   ; la unica jugada
	ld (0c61eh),hl		;8789   ; la jugada elegida: origen
	pop af			;878c   ; fuera de la busqueda
	ret			;878d
cuenta_legales:		; Cuenta las valoradas en el primer nivel y guarda la ultima
	ld a,(0c5e5h)		;878e   ; la profundidad
	cp 001h		;8791
	ret nz			;8793
	ld hl,0d7d0h		;8794   ; jugadas legales valoradas
	inc (hl)			;8797
	ld e,(ix+002h)		;8798   ; origen
	ld d,(ix+003h)		;879b   ; destino
	ld (0d639h),de		;879e   ; la unica jugada
	ret			;87a2
quedan_plazas:		; Z si ya se han mirado las que tocaban en esta profundidad y esta no es comida
	ld de,0c628h		;87a3   ; cuantas quedan por mirar en cada profundidad
	ld hl,(0c5e5h)		;87a6   ; la profundidad
	add hl,de			;87a9
	cp 001h		;87aa   ; un jaque?
	jr nz,quedan_plazas_mira		;87ac   ; Cuantas quedan
	inc (hl)			;87ae   ; no gasta plaza
quedan_plazas_mira:		; Cuantas quedan
	xor a			;87af
	cp (hl)			;87b0
	ld (0d7d1h),a		;87b1   ; 1 o mas: solo quedan comidas
	ret nz			;87b4   ; quedan
	ld (hl),001h		;87b5   ; no: solo las que comen
	ld a,(ix+004h)		;87b7   ; lo comido y las marcas
	and 007h		;87ba   ; solo la pieza, sin color ni marcas
	ld (0d7d1h),a		;87bc   ; y por debajo se mirara menos
	ret			;87bf
nota_rapida:		; Para la ultima profundidad: lo comido menos quien come, o la casilla de destino
	ld ix,(0c61ah)		;87c0   ; la jugada que se mira
	ld a,(ix+004h)		;87c4   ; lo comido y las marcas
	bit 5,a		;87c7   ; corona?
	jr nz,nota_rapida_corona		;87c9   ; 71h
	and 007h		;87cb   ; come?
	jr z,nota_rapida_quieta		;87cd   ; Sin comer
	ld (0c60eh),a		;87cf   ; tipo de pieza
	ld iy,(0c60eh)		;87d2   ; tipo de pieza
	ld b,(iy-05ah)		;87d6   ; lo que vale lo comido
	ld a,(ix+002h)		;87d9   ; origen
	ld (0c606h),a		;87dc   ; casilla que se mira
	ld iy,(0c606h)		;87df   ; casilla que se mira
	ld a,(iy-04bh)		;87e3   ; lo que hay en esa casilla
	and 007h		;87e6   ; solo la pieza, sin color ni marcas
	ld (0c60eh),a		;87e8   ; tipo de pieza
	ld iy,(0c60eh)		;87eb   ; tipo de pieza
	ld a,(iy-05ah)		;87ef   ; y quien come
	sub b			;87f2
	add a,080h		;87f3
nota_rapida_pon:		; La guarda
	ld (0c5e9h),a		;87f5   ; la nota: 80h igual, menos mejor para quien ha movido
	ld (ix+005h),a		;87f8   ; la nota
	ret			;87fb
nota_rapida_corona:		; 71h: coronar
	ld a,071h		;87fc
	jr nota_rapida_pon		;87fe
nota_rapida_quieta:		; Sin comer: 0F0h menos el valor de la casilla
	ld e,(ix+003h)		;8800   ; destino
	ld hl,0d6ddh		;8803   ; lo que vale cada casilla para las negras
	ld a,(0c5deh)		;8806   ; el bando que mueve en la busqueda
	jr nz,L_880E		;8809
	ld hl,0d755h		;880b   ; lo que vale para las blancas
L_880E:
	ld d,000h		;880e
	add hl,de			;8810
	ld a,0f0h		;8811
	sub (hl)			;8813
	jr nota_rapida_pon		;8814
cuantas_mirar:		; Cuantas jugadas se miran en esta profundidad: 5 como poco
	ld a,(0d7d1h)		;8816   ; 1 o mas: solo quedan comidas
	or a			;8819
	ld b,005h		;881a   ; 5 si ya solo entraban comidas
	jr nz,cuantas_pon		;881c   ; Guarda el numero
	ld a,(0d636h)		;881e   ; la profundidad pedida
	cp 002h		;8821   ; primera pasada?
	ld b,008h		;8823   ; 8
	jr nz,cuantas_menos		;8825   ; Menos cuanto mas destaca la primera
	ld b,02dh		;8827   ; en las demas, 45
cuantas_menos:		; Menos cuanto mas destaca la primera
	ld a,(0db39h)		;8829   ; ventaja de la mejor sobre la segunda
	srl a		;882c   ; la mitad
	srl a		;882e   ; su ventaja, entre 4
	sub b			;8830
	neg		;8831   ; cambia el signo
	ld b,005h		;8833
	cp 005h		;8835
	jr c,cuantas_pon		;8837   ; Guarda el numero
	bit 7,a		;8839   ; bit 7: negra?
	jr nz,cuantas_pon		;883b   ; Guarda el numero
	ld b,a			;883d
cuantas_pon:		; Guarda el numero
	ld hl,(0c5e5h)		;883e   ; la profundidad
	ld de,0c628h		;8841   ; cuantas quedan por mirar en cada profundidad
	add hl,de			;8844
	ld (hl),b			;8845
	ret			;8846
jaque_directo:		; Una contraria sin nada en medio: da jaque desde ahi?
	ld a,(0c60ch)		;8847   ; tipo de la otra
	ld e,a			;884a
	cp 005h		;884b   ; dama: si
	jr nz,jaque_rey		;884d   ; El otro rey, pegado
	call jaque_a_quien		;884f   ; A que rey
	jp jaques_otra		;8852   ; La siguiente direccion, o el otro rey
jaque_rey:		; El otro rey, pegado
	ld a,d			;8855
	cp 001h		;8856
	jr nz,jaque_diagonal		;8858   ; Por la diagonal, alfil o peon
	ld a,e			;885a
	cp 006h		;885b
	jr z,jaque_si		;885d   ; Da jaque
jaque_diagonal:		; Por la diagonal, alfil o peon
	ld a,b			;885f
	cp 00dh		;8860
	jr c,jaque_recta		;8862   ; Por la recta, la torre
	ld a,e			;8864
	cp 003h		;8865   ; alfil
	jr z,jaque_si		;8867   ; Da jaque
	ld a,d			;8869
	cp 001h		;886a   ; pegado
	jp nz,jaques_otra		;886c   ; La siguiente direccion, o el otro rey
	cp e			;886f   ; un peon
	jp nz,jaques_otra		;8870   ; La siguiente direccion, o el otro rey
	ld a,(0c5e1h)		;8873   ; lo que hay en la otra casilla
	bit 7,a		;8876   ; negro?
	jr z,jaque_peon_blanco		;8878   ; El peon blanco, desde abajo
	ld a,b			;887a
	cp 00fh		;887b
	jp c,jaques_otra		;887d   ; La siguiente direccion, o el otro rey
	jr jaque_si		;8880
jaque_peon_blanco:		; El peon blanco, desde abajo
	ld a,b			;8882
	cp 00fh		;8883
	jp nc,jaques_otra		;8885   ; La siguiente direccion, o el otro rey
	jr jaque_si		;8888
jaque_recta:		; Por la recta, la torre
	ld a,e			;888a
	cp 004h		;888b
	jp nz,jaques_otra		;888d   ; La siguiente direccion, o el otro rey
jaque_si:		; Da jaque
	call jaque_a_quien		;8890   ; A que rey
	jp jaques_otra		;8893   ; La siguiente direccion, o el otro rey
jaque_caballo:		; Los saltos: solo un caballo
	call 055e8h		;8896
	cp 001h		;8899   ; contraria?
	jp nz,jaques_otra		;889b   ; La siguiente direccion, o el otro rey
	ld a,(0c60ch)		;889e   ; tipo de la otra
	cp 002h		;88a1   ; caballo?
	jp nz,jaques_otra		;88a3   ; La siguiente direccion, o el otro rey
	call jaque_a_quien		;88a6   ; A que rey
	jp jaques_otra		;88a9   ; La siguiente direccion, o el otro rey
jaque_a_quien:		; A que rey
	ld a,(0db36h)		;88ac   ; el rey que se mira
	ld hl,0c54fh		;88af   ; la casilla del rey blanco
	cp l			;88b2   ; el primero de la lista es el blanco
	ld a,080h		;88b3
	jr nz,jaque_propio		;88b5   ; Si es al de quien ha movido, la jugada es ilegal y no se mira mas
	xor a			;88b7
jaque_propio:		; Si es al de quien ha movido, la jugada es ilegal y no se mira mas
	ld hl,0c5deh		;88b8   ; el bando que mueve en la busqueda
	xor (hl)			;88bb   ; bit 7: distinto color?
	jr nz,jaque_contrario		;88bc   ; 2
	inc a			;88be
	ld (0db35h),a		;88bf   ; 1: ilegal
	pop af			;88c2   ; fuera de 83E6
	ret			;88c3
jaque_contrario:		; 2: da jaque
	ld a,002h		;88c4
	ld (0db35h),a		;88c6   ; 1 jugada ilegal, 2 da jaque
	ret			;88c9

; ----------------------------------------------------------------------
; Las piezas en el aire: quien ataca a que y con que
; ----------------------------------------------------------------------
apunta_ataque:		; Apunta en la tabla de D8C6 que la pieza C5E0 ataca o defiende la de C604
	ld hl,0d8c6h		;88ca   ; dos bytes por casilla
	ld d,000h		;88cd
	ld a,(0c604h)		;88cf   ; casilla de destino
	add a,a			;88d2   ; dos bytes por entrada
	ld e,a			;88d3
	add hl,de			;88d4
	ex de,hl			;88d5
	ld hl,0c5e1h		;88d6   ; lo que hay en la otra casilla
	ld a,(0c5e0h)		;88d9   ; la pieza que se mira
	xor (hl)			;88dc   ; bit 7: distinto color?
	cpl			;88dd   ; le da la vuelta a los bits
	and 080h		;88de
	srl a		;88e0   ; bit 6 si es defensa
	ex af,af'			;88e2
	ld a,(0c5e1h)		;88e3   ; lo que hay en la otra casilla
	ld hl,0c5deh		;88e6   ; el bando que mueve en la busqueda
	xor (hl)			;88e9   ; bit 7 si es del contrario de quien ha movido
	and 080h		;88ea
	ex de,hl			;88ec
	or (hl)			;88ed
	ld (hl),a			;88ee
	ex af,af'			;88ef
	jr z,apunta_atacante		;88f0   ; Ataque
	dec (hl)			;88f2   ; defensa: uno menos
	or (hl)			;88f3   ; y queda la marca
	ld (hl),a			;88f4
	ret			;88f5
apunta_atacante:		; Ataque: uno mas, y el atacante mas barato
	inc (hl)			;88f6
	inc hl			;88f7
	or (hl)			;88f8
	jr nz,apunta_atacante_menor		;88f9   ; Mas barato que el que habia?
	ld a,(0c60eh)		;88fb   ; tipo de pieza
	ld (hl),a			;88fe   ; el primero
	ret			;88ff
apunta_atacante_menor:		; Mas barato que el que habia?
	ld a,(0c60eh)		;8900   ; tipo de pieza
	cp (hl)			;8903
	ret nc			;8904
	ld (hl),a			;8905
	ret			;8906
mira_colgadas:		; Recorre las casillas y busca piezas que se pueden comer con ganancia
	ld hl,0d8f1h		;8907   ; desde a1
	ld a,015h		;890a
	ld (0c606h),a		;890c   ; casilla que se mira
	ld ix,(0c606h)		;890f   ; casilla que se mira
	ld (0d8c4h),hl		;8913   ; la casilla en la tabla de ataques
mira_colgada:		; Una casilla
	xor a			;8916
	cp (hl)			;8917
	jr z,mira_colgada_otra		;8918   ; nadie la ataca
	ld a,(hl)			;891a
	ld (0c60ch),a		;891b   ; tipo de la otra
	ld iy,(0c60ch)		;891e   ; tipo de la otra
	ld a,(iy-05ah)		;8922   ; lo que vale el atacante mas barato
	ld (0c5e1h),a		;8925   ; lo que hay en la otra casilla
	ld a,(ix-04bh)		;8928   ; lo que hay en esa casilla
	and 007h		;892b   ; solo la pieza, sin color ni marcas
	ld (0c60ah),a		;892d   ; tipo de pieza
	ld iy,(0c60ah)		;8930   ; tipo de pieza
	ld a,(iy-05ah)		;8934   ; y la pieza
	ld (0c5e0h),a		;8937   ; la pieza que se mira
	dec hl			;893a
	push hl			;893b
	bit 6,(hl)		;893c   ; defendida?
	jr z,mira_colgada_pierde		;893e   ; no: se pierde entera
	ld a,(hl)			;8940
	and 03fh		;8941
	cp 020h		;8943
	jr z,mira_colgada_igual		;8945   ; Lo comido menos quien come
	jr c,mira_colgada_igual		;8947   ; mas defensores: se pierde la diferencia
	ld a,(0c5e0h)		;8949   ; la pieza que se mira
	ld hl,0c5e1h		;894c   ; lo que hay en la otra casilla
	sub (hl)			;894f
	add a,002h		;8950   ; mas atacantes: la diferencia y dos puntos
	jr mira_colgada_pierde		;8952
mira_colgada_igual:		; Lo comido menos quien come
	ld a,(0c5e0h)		;8954   ; la pieza que se mira
	ld hl,0c5e1h		;8957   ; lo que hay en la otra casilla
	sub (hl)			;895a
mira_colgada_pierde:		; Hay ganancia?
	pop hl			;895b
	dec a			;895c
	bit 7,a		;895d   ; bit 7: negra?
	jr nz,mira_colgada_otra		;895f   ; no
	inc a			;8961
	ld e,a			;8962
	bit 7,(hl)		;8963   ; de quien es?
	jr z,mira_colgada_propia		;8965   ; Es de quien ha movido
	ld hl,0d7cfh		;8967   ; piezas colgadas del contrario menos las propias
	inc (hl)			;896a   ; del contrario: una mas a favor
	ld hl,0c5ech		;896b   ; su mejor amenaza
	cp (hl)			;896e   ; la mayor?
	jr c,mira_colgada_segunda		;896f   ; La que era mayor, segunda
	ld a,(hl)			;8971
	ld (hl),e			;8972
mira_colgada_segunda:		; La que era mayor, segunda
	ld hl,0c5edh		;8973   ; la segunda
	cp (hl)			;8976
	jr c,mira_colgada_ya		;8977   ; La siguiente
	ld (hl),a			;8979
mira_colgada_ya:		; La siguiente
	jr mira_colgada_otra		;897a
mira_colgada_propia:		; Es de quien ha movido
	ld hl,0d7cfh		;897c   ; piezas colgadas del contrario menos las propias
	dec (hl)			;897f   ; una mas en contra
	ld hl,0c5ebh		;8980   ; lo mas que puede perder
	cp (hl)			;8983   ; la mayor?
	jr c,mira_colgada_movida		;8984   ; Es la pieza que acaba de mover?
	ld (hl),e			;8986
mira_colgada_movida:		; Es la pieza que acaba de mover?
	ld ix,(0c61ah)		;8987   ; la jugada que se mira
	ld a,(0c606h)		;898b   ; casilla que se mira
	cp (ix+003h)		;898e   ; destino
	jr nz,mira_colgada_otra		;8991   ; Hasta h8
	ld a,e			;8993
	ld (0c5f1h),a		;8994   ; lo que arriesga la pieza que acaba de mover
	jr mira_colgada_otra		;8997
mira_colgada_otra:		; Hasta h8
	ld hl,(0d8c4h)		;8999   ; la casilla en la tabla de ataques
	inc hl			;899c
	inc hl			;899d
	ld (0d8c4h),hl		;899e   ; la casilla en la tabla de ataques
	ld a,(0c606h)		;89a1   ; casilla que se mira
	inc a			;89a4
	cp 063h		;89a5
	ld (0c606h),a		;89a7   ; casilla que se mira
	ld ix,(0c606h)		;89aa   ; casilla que se mira
	jp nz,mira_colgada		;89ae   ; Una casilla
	ret			;89b1
suma_rey:		; Suma la tabla DE a las casillas de alrededor del rey (HL), en la tabla BC
	ld a,(0c480h)		;89b2   ; 1 en los finales de partida
	or a			;89b5   ; cero?
	ret nz			;89b6   ; en los finales, no
	ld a,(hl)			;89b7
	sub 00bh		;89b8   ; una fila y una columna antes
	ld l,a			;89ba
	ld h,000h		;89bb
	add hl,bc			;89bd
	ld b,017h		;89be   ; 23 casillas
suma_rey_casilla:		; Una casilla
	ld a,(de)			;89c0
	or a			;89c1   ; cero?
	jr z,suma_rey_sig		;89c2   ; La siguiente
	add a,(hl)			;89c4
	ld (hl),a			;89c5
suma_rey_sig:		; La siguiente
	inc hl			;89c6
	inc de			;89c7
	djnz suma_rey_casilla		;89c8
	ret			;89ca
cuenta_material:		; Suma o resta del balance lo comido (y 16 si corona)
	ld a,d			;89cb
	and 007h		;89cc   ; solo la pieza, sin color ni marcas
	jr z,cuenta_material_pon		;89ce   ; no come
	ld (0c60eh),a		;89d0   ; tipo de pieza
	ld ix,(0c60eh)		;89d3   ; tipo de pieza
	ld a,(ix-05ah)		;89d7   ; lo que vale
cuenta_material_pon:		; B = 1 al hacerla, 0 al deshacerla
	ld hl,0db3ah		;89da   ; lo ganado por coronar
	add a,(hl)			;89dd   ; mas la coronacion
	bit 0,b		;89de
	jr nz,cuenta_material_bando		;89e0   ; Blancas, mas
	neg		;89e2   ; cambia el signo
cuenta_material_bando:		; Blancas, mas; negras, menos
	ld (hl),a			;89e4
	bit 7,e		;89e5
	jr z,cuenta_material_ya		;89e7   ; Al balance
	neg		;89e9   ; cambia el signo
cuenta_material_ya:		; Al balance
	ld hl,0c5eeh		;89eb   ; el balance de material
	add a,(hl)			;89ee
	ld (hl),a			;89ef
	ret			;89f0
mejor_delante:		; Pone delante la jugada que gano en la pasada anterior
	ld hl,0d6bfh		;89f1   ; la mejor jugada de cada profundidad
	ld d,000h		;89f4
	ld a,(0c5e5h)		;89f6   ; la profundidad
	add a,a			;89f9   ; dos bytes por entrada
	ld e,a			;89fa
	add hl,de			;89fb
	ld c,(hl)			;89fc   ; origen
	inc hl			;89fd
	ld b,(hl)			;89fe   ; destino
	ld hl,(0c618h)		;89ff   ; la lista de esta profundidad
	ld (0c61ah),hl		;8a02   ; la jugada que se mira
mejor_delante_busca:		; La busca en la lista. Si ya es la primera, el cambio de enlaces la deja FUERA de la lista: esa jugada no se mira en esta pasada
	ld hl,(0c61ah)		;8a05   ; la jugada que se mira
	ld (0d6d9h),hl		;8a08   ; el enlace anterior
	ld e,(hl)			;8a0b   ; la direccion de la tabla
	inc hl			;8a0c
	ld d,(hl)			;8a0d
	ld a,d			;8a0e
	or a			;8a0f   ; cero?
	ret z			;8a10   ; no esta
	ld (0c61ah),de		;8a11   ; la jugada que se mira
	ld ix,(0c61ah)		;8a15   ; la jugada que se mira
	ld a,(ix+002h)		;8a19   ; origen
	cp c			;8a1c
	jr nz,mejor_delante_busca		;8a1d   ; La busca en la lista. Si ya es la primera, el cambio de enlaces la deja FUERA de la lista
	ld a,(ix+003h)		;8a1f   ; destino
	cp b			;8a22
	jr nz,mejor_delante_busca		;8a23   ; La busca en la lista. Si ya es la primera, el cambio de enlaces la deja FUERA de la lista
	ld hl,(0c618h)		;8a25   ; la saca de su sitio y la cuelga la primera
	ld c,(hl)			;8a28
	ld (hl),e			;8a29
	inc hl			;8a2a
	ld b,(hl)			;8a2b
	ld (hl),d			;8a2c
	ex de,hl			;8a2d
	ld e,(hl)			;8a2e
	ld (hl),c			;8a2f
	inc hl			;8a30
	ld d,(hl)			;8a31
	ld (hl),b			;8a32
	ld hl,(0d6d9h)		;8a33   ; el enlace anterior
	ld (hl),e			;8a36
	inc hl			;8a37
	ld (hl),d			;8a38
	ret			;8a39
pasada_nueva:		; Una jugada mas de profundidad y a empezar por arriba
	ld hl,0c552h		;8a3a   ; las notas, a cero
	ld (0c61ch),hl		;8a3d   ; la nota de esta profundidad
	ld b,00eh		;8a40
	xor a			;8a42
pasada_limpia:		; Las catorce
	ld (hl),a			;8a43
	inc hl			;8a44
	djnz pasada_limpia		;8a45
	ld a,(0dbdbh)		;8a47   ; 1 no empezar otra pasada, 2 cortar
	cp 001h		;8a4a   ; primer tiempo agotado: se queda con lo que tiene
	ret z			;8a4c
	ld hl,0d636h		;8a4d   ; la profundidad pedida
	ld a,(hl)			;8a50
	cp 00ah		;8a51   ; tope: diez
	ret z			;8a53
	inc (hl)			;8a54
	ld de,00004h		;8a55
	ld hl,0d6bfh		;8a58   ; la mejor jugada de cada profundidad
	add hl,de			;8a5b
	ld de,(0dbd9h)		;8a5c   ; la respuesta esperada, la primera en probarse
	ld (hl),e			;8a60
	inc hl			;8a61
	ld (hl),d			;8a62
	ld hl,0c636h		;8a63   ; memoria vacia
	ld (0c622h),hl		;8a66   ; el sitio libre
	ld hl,0c578h		;8a69   ; la pila de listas de jugadas
	ld (0c618h),hl		;8a6c   ; la lista de esta profundidad
	xor a			;8a6f
	ld (0c5e8h),a		;8a70   ; hay alguna jugada legal
	call genera		;8a73   ; las jugadas otra vez
	call ordena		;8a76   ; ordenadas
	call cuantas_mirar		;8a79   ; cuantas mirar
	call mejor_delante		;8a7c   ; la mejor de antes, delante
	ld hl,(0c618h)		;8a7f   ; la lista de esta profundidad
	ld (0c61ah),hl		;8a82   ; la jugada que se mira
	jp siguiente_y_mira		;8a85   ; Gasta una y mira el reloj

; ----------------------------------------------------------------------
; El generador de jugadas, el mismo que b00:5323, mas el balance de material
; ----------------------------------------------------------------------
genera:		; Apunta todas las jugadas del bando C5DE
	call rey_atacado		;8a88   ; esta en jaque?
	ld (0c5e7h),a		;8a8b   ; 1: el que mueve esta en jaque
	ld de,(0c622h)		;8a8e   ; el sitio libre
	ld hl,(0c618h)		;8a92   ; la lista de esta profundidad
	inc hl			;8a95
	inc hl			;8a96
	ld (hl),e			;8a97   ; donde empieza la lista
	inc hl			;8a98
	ld (hl),d			;8a99
	inc hl			;8a9a
	ld (0c618h),hl		;8a9b   ; la lista de esta profundidad
	ld (0c620h),hl		;8a9e   ; el ultimo enlace
	ld a,015h		;8aa1   ; a1
genera_mira:		; Una casilla
	ld (0c602h),a		;8aa3   ; casilla de origen
	ld ix,(0c602h)		;8aa6   ; casilla de origen
	ld a,(ix-04bh)		;8aaa   ; lo que hay en esa casilla
	and a			;8aad   ; cero?
	jr z,genera_otra		;8aae   ; vacia
	cp 0ffh		;8ab0   ; borde
	jr z,genera_otra		;8ab2   ; Hasta h8
	ld (0c5e0h),a		;8ab4   ; la pieza que se mira
	ld hl,0c5deh		;8ab7   ; el bando que mueve en la busqueda
	xor (hl)			;8aba   ; del bando que mueve?
	bit 7,a		;8abb   ; bit 7: negra?
	call z,jugadas_pieza		;8abd   ; sus jugadas
genera_otra:		; Hasta h8
	ld a,(0c602h)		;8ac0   ; casilla de origen
	inc a			;8ac3
	cp 063h		;8ac4
	jp nz,genera_mira		;8ac6   ; Una casilla
	ret			;8ac9
hace:		; Hace la jugada C61A y lleva la cuenta del material
	ld hl,(0c61ah)		;8aca   ; la jugada que se mira
	inc hl			;8acd
	inc hl			;8ace
	xor a			;8acf
	ld (0db3ah),a		;8ad0   ; lo ganado por coronar
hace_parte:		; Mueve una pieza
	ld a,(hl)			;8ad3
	ld (0c602h),a		;8ad4   ; origen
	inc hl			;8ad7
	ld a,(hl)			;8ad8
	ld (0c604h),a		;8ad9   ; destino
	inc hl			;8adc
	ld d,(hl)			;8add   ; las marcas
	ld ix,(0c602h)		;8ade   ; casilla de origen
	ld e,(ix-04bh)		;8ae2   ; la pieza
	bit 5,d		;8ae5   ; corona?
	jr nz,hace_corona		;8ae7   ; Peon a dama
	ld a,e			;8ae9
	and 007h		;8aea   ; solo la pieza, sin color ni marcas
	cp 006h		;8aec   ; rey?
	jr z,hace_rey_mira		;8aee   ; Con enroque, la marca
hace_mueve:		; Al destino, y el origen vacio
	ld iy,(0c604h)		;8af0   ; casilla de destino
	set 3,e		;8af4   ; ya se ha movido
	ld (iy-04bh),e		;8af6   ; lo que hay en esa casilla
	ld (ix-04bh),000h		;8af9   ; lo que hay en esa casilla
	bit 6,d		;8afd   ; jugada doble?
	jr nz,hace_doble		;8aff   ; La torre, o el peon comido al paso. Al volver no suma nada
	ld b,001h		;8b01   ; suma lo comido
	call cuenta_material		;8b03   ; Suma o resta del balance lo comido
	ret			;8b06
hace_corona:		; Peon a dama: 16 puntos, 18 menos 2
	set 2,e		;8b07
	ld a,010h		;8b09
	ld hl,0db3ah		;8b0b   ; lo ganado por coronar
	add a,(hl)			;8b0e
	ld (hl),a			;8b0f
	jp hace_mueve		;8b10   ; Al destino, y el origen vacio
hace_rey:		; Apunta donde queda el rey
	bit 7,e		;8b13
	jr z,hace_rey_pon		;8b15   ; Su casilla
	inc hl			;8b17
hace_rey_pon:		; Su casilla
	ld a,(0c604h)		;8b18   ; casilla de destino
	ld (hl),a			;8b1b
	jp hace_mueve		;8b1c   ; Al destino, y el origen vacio
hace_rey_mira:		; Con enroque, la marca
	ld hl,0c54fh		;8b1f   ; la casilla del rey blanco
	bit 6,d		;8b22
	jr z,hace_rey		;8b24   ; Apunta donde queda el rey
	set 4,e		;8b26   ; ha enrocado
	jp hace_rey		;8b28   ; Apunta donde queda el rey
hace_doble:		; La torre, o el peon comido al paso. Al volver no suma nada
	ld hl,(0c61ah)		;8b2b   ; la jugada que se mira
	ld de,00008h		;8b2e
	add hl,de			;8b31
	jp hace_parte		;8b32   ; Mueve una pieza
deshace:		; Deshace la jugada C61A
	ld hl,(0c61ah)		;8b35   ; la jugada que se mira
	inc hl			;8b38
	inc hl			;8b39
	xor a			;8b3a
	ld (0db3ah),a		;8b3b   ; lo ganado por coronar
deshace_parte:		; Devuelve una pieza
	ld a,(hl)			;8b3e
	ld (0c602h),a		;8b3f   ; origen
	inc hl			;8b42
	ld a,(hl)			;8b43
	ld (0c604h),a		;8b44   ; destino
	inc hl			;8b47
	ld d,(hl)			;8b48   ; las marcas
	ld ix,(0c604h)		;8b49   ; casilla de destino
	ld e,(ix-04bh)		;8b4d   ; lo que hay en esa casilla
	bit 5,d		;8b50   ; corono?
	jr nz,deshace_corona		;8b52   ; Vuelve a ser peon
	ld a,e			;8b54
	and 007h		;8b55   ; solo la pieza, sin color ni marcas
	cp 006h		;8b57
	jr z,deshace_rey_mira		;8b59   ; Sin la marca de enroque
deshace_mira:		; Era su primera jugada?
	bit 4,d		;8b5b
	jr nz,deshace_sin_mover		;8b5d   ; Sin marca de movida
deshace_mueve:		; La pieza a su sitio y lo comido al suyo
	ld iy,(0c602h)		;8b5f   ; casilla de origen
	ld (iy-04bh),e		;8b63   ; lo que hay en esa casilla
	ld a,d			;8b66
	and 08fh		;8b67
	ld (ix-04bh),a		;8b69   ; lo que hay en esa casilla
	bit 6,d		;8b6c
	jr nz,deshace_doble		;8b6e   ; La otra mitad
	ld b,000h		;8b70   ; resta lo comido
	call cuenta_material		;8b72   ; Suma o resta del balance lo comido
	ret			;8b75
deshace_corona:		; Vuelve a ser peon
	res 2,e		;8b76
	ld a,010h		;8b78
	ld hl,0db3ah		;8b7a   ; lo ganado por coronar
	add a,(hl)			;8b7d
	ld (hl),a			;8b7e
	jp deshace_mira		;8b7f   ; Era su primera jugada?
deshace_sin_mover:		; Sin marca de movida
	res 3,e		;8b82
	jp deshace_mueve		;8b84   ; La pieza a su sitio y lo comido al suyo
deshace_rey:		; La casilla de antes
	bit 7,e		;8b87
	jr z,deshace_rey_pon		;8b89   ; Lista
	inc hl			;8b8b
deshace_rey_pon:		; Lista
	ld a,(0c602h)		;8b8c   ; casilla de origen
	ld (hl),a			;8b8f
	jp deshace_mira		;8b90   ; Era su primera jugada?
deshace_rey_mira:		; Sin la marca de enroque
	ld hl,0c54fh		;8b93   ; la casilla del rey blanco
	bit 6,d		;8b96
	jr z,deshace_rey		;8b98   ; La casilla de antes
	res 4,e		;8b9a
	jp deshace_rey		;8b9c   ; La casilla de antes
deshace_doble:		; La otra mitad
	ld hl,(0c61ah)		;8b9f   ; la jugada que se mira
	ld de,00008h		;8ba2
	add hl,de			;8ba5
	jp deshace_parte		;8ba6   ; Devuelve una pieza
rey_atacado:		; A = 1 si el rey del bando C5DE esta en jaque
	ld a,(0c5deh)		;8ba9   ; el bando que mueve en la busqueda
	ld hl,0c54fh		;8bac   ; la casilla del rey blanco
	or a			;8baf   ; cero?
	jr z,rey_atacado_ya		;8bb0   ; Mira su casilla
	inc hl			;8bb2
rey_atacado_ya:		; Mira su casilla
	ld a,(hl)			;8bb3
	ld (0c606h),a		;8bb4   ; casilla que se mira
	ld ix,(0c606h)		;8bb7   ; casilla que se mira
	ld a,(ix-04bh)		;8bbb   ; lo que hay en esa casilla
	ld (0c5e0h),a		;8bbe   ; la pieza que se mira
	and 007h		;8bc1   ; solo la pieza, sin color ni marcas
	ld (0c60ah),a		;8bc3   ; tipo de pieza
	call casilla_atacada		;8bc6   ; Como b00
	ret			;8bc9
casilla_atacada:		; Como b00:5424: A = 1 si una contraria ataca la casilla C606
	push bc			;8bca
	xor a			;8bcb
	ld b,010h		;8bcc   ; 16 direcciones
	ld (0c614h),a		;8bce   ; por que direccion va
	ld iy,(0c614h)		;8bd1   ; por que direccion va
casilla_direccion:		; Una direccion
	ld c,(iy-07fh)		;8bd5   ; cuanto suma esa direccion
	ld d,000h		;8bd8
	ld a,(0c606h)		;8bda   ; casilla que se mira
	ld (0c604h),a		;8bdd   ; casilla de destino
casilla_paso:		; Un paso
	inc d			;8be0
	call 055e8h		;8be1
	cp 001h		;8be4   ; contraria
	jr z,casilla_contraria		;8be6   ; Contraria
	cp 002h		;8be8   ; propia
	jr z,casilla_propia		;8bea   ; Propia
	and a			;8bec   ; cero?
	jr nz,casilla_otra		;8bed   ; La siguiente
	ld a,b			;8bef
	cp 009h		;8bf0
	jr nc,casilla_paso		;8bf2   ; Un paso
casilla_otra:		; La siguiente
	inc iy		;8bf4
	djnz casilla_direccion		;8bf6
	xor a			;8bf8
casilla_fin:		; Vuelve
	pop bc			;8bf9
	ret			;8bfa
casilla_contraria:		; Contraria
	bit 6,d		;8bfb
	jr nz,casilla_otra		;8bfd   ; La siguiente
	set 5,d		;8bff
	jp casilla_quien		;8c01   ; Llega por ahi esa pieza?
casilla_propia:		; Propia
	bit 5,d		;8c04
	jr nz,casilla_otra		;8c06   ; La siguiente
	set 6,d		;8c08
casilla_quien:		; Llega por ahi esa pieza?
	ld a,(0c60ch)		;8c0a   ; tipo de la otra
	ld e,a			;8c0d
	ld a,b			;8c0e
	cp 009h		;8c0f
	jr c,casilla_caballo		;8c11   ; Caballo
	ld a,e			;8c13
	cp 005h		;8c14   ; dama
	jr nz,casilla_rey		;8c16   ; El rey, pegado
	set 7,d		;8c18
	jr casilla_llega		;8c1a
casilla_rey:		; El rey, pegado
	ld a,d			;8c1c
	and 00fh		;8c1d   ; el nibble bajo
	cp 001h		;8c1f
	jr nz,casilla_diagonal		;8c21   ; Alfil o peon
	ld a,e			;8c23
	cp 006h		;8c24
	jr z,casilla_llega		;8c26   ; Llega
casilla_diagonal:		; Alfil o peon
	ld a,b			;8c28
	cp 00dh		;8c29
	jr c,casilla_recta		;8c2b   ; Torre
	ld a,e			;8c2d
	cp 003h		;8c2e   ; alfil
	jr z,casilla_llega		;8c30   ; Llega
	ld a,d			;8c32
	and 00fh		;8c33   ; el nibble bajo
	cp 001h		;8c35
	jr nz,casilla_otra		;8c37   ; La siguiente
	cp e			;8c39   ; peon
	jr nz,casilla_otra		;8c3a   ; La siguiente
	ld a,(0c5e1h)		;8c3c   ; lo que hay en la otra casilla
	bit 7,a		;8c3f   ; negro?
	jr z,casilla_peon_blanco		;8c41   ; El blanco, desde abajo
	ld a,b			;8c43
	cp 00fh		;8c44
	jr c,casilla_otra		;8c46   ; La siguiente
	jr casilla_llega		;8c48
casilla_peon_blanco:		; El blanco, desde abajo
	ld a,b			;8c4a
	cp 00fh		;8c4b
	jr nc,casilla_otra		;8c4d   ; La siguiente
	jr casilla_llega		;8c4f
casilla_recta:		; Torre
	ld a,e			;8c51
	cp 004h		;8c52
	jr nz,casilla_otra		;8c54   ; La siguiente
	jr casilla_llega		;8c56
casilla_caballo:		; Caballo
	ld a,e			;8c58
	cp 002h		;8c59
	jr nz,casilla_otra		;8c5b   ; La siguiente
casilla_llega:		; Llega: era contraria?
	bit 5,d		;8c5d
	jr z,casilla_detras		;8c5f   ; Propia
	ld a,001h		;8c61
	jp casilla_fin		;8c63   ; Vuelve
casilla_detras:		; Propia: mira detras, sin efecto
	ld a,(0c60ch)		;8c66   ; tipo de la otra
	cp 006h		;8c69
	jp z,casilla_otra		;8c6b   ; La siguiente
	cp 002h		;8c6e
	jp z,casilla_otra		;8c70   ; La siguiente
	jp casilla_paso		;8c73   ; Un paso
busca_al_paso:		; Como b00:5573: la captura al paso
	ld a,(0c602h)		;8c76   ; casilla de origen
	ld hl,0c5e0h		;8c79   ; la pieza que se mira
	bit 7,(hl)		;8c7c
	jr z,busca_al_paso_mira		;8c7e   ; Solo desde la quinta fila de cada bando
	add a,00ah		;8c80
busca_al_paso_mira:		; Solo desde la quinta fila de cada bando
	cp 03dh		;8c82
	ret c			;8c84
	cp 045h		;8c85
	ret nc			;8c87
	ld ix,(0c61ah)		;8c88   ; la jugada anterior
	bit 4,(ix+004h)		;8c8c   ; primera vez que se movia?
	ret z			;8c90
	ld a,(ix+003h)		;8c91   ; destino
	ld (0c608h),a		;8c94   ; otra casilla
	ld ix,(0c608h)		;8c97   ; otra casilla
	ld a,(ix-04bh)		;8c9b   ; lo que hay en esa casilla
	ld (0c5e2h),a		;8c9e   ; el peon comido al paso
	and 007h		;8ca1   ; solo la pieza, sin color ni marcas
	cp 001h		;8ca3   ; un peon?
	ret nz			;8ca5
	ld a,(0c608h)		;8ca6   ; otra casilla
	ld hl,0c604h		;8ca9   ; casilla de destino
	sub (hl)			;8cac
	jp p,busca_al_paso_apunta		;8cad   ; Dos mitades
	neg		;8cb0   ; cambia el signo
busca_al_paso_apunta:		; Dos mitades: el que come y el comido
	cp 00ah		;8cb2   ; justo detras del destino?
	ret nz			;8cb4
	ld hl,0c5e1h		;8cb5   ; lo que hay en la otra casilla
	set 6,(hl)		;8cb8
	call anota_jugada		;8cba   ; Anade una jugada
	ld a,(0c602h)		;8cbd   ; casilla de origen
	ld (0c606h),a		;8cc0   ; casilla que se mira
	ld a,(0c608h)		;8cc3   ; otra casilla
	ld (0c602h),a		;8cc6   ; casilla de origen
	ld (0c604h),a		;8cc9   ; casilla de destino
	ld a,(0c5e2h)		;8ccc   ; el peon comido al paso
	ld (0c5e1h),a		;8ccf   ; lo que hay en la otra casilla
	call anota_jugada		;8cd2   ; Anade una jugada
	ld a,(0c606h)		;8cd5   ; casilla que se mira
	ld (0c602h),a		;8cd8   ; casilla de origen
corta_enlace:		; La segunda mitad no es otra jugada
	ld hl,(0c620h)		;8cdb   ; el ultimo enlace
	ld de,0fffah		;8cde
	add hl,de			;8ce1
	ld (0c620h),hl		;8ce2   ; el ultimo enlace
	ld (hl),000h		;8ce5
	inc hl			;8ce7
	ld (hl),000h		;8ce8
	ret			;8cea
jugadas_pieza:		; Las jugadas de una pieza
	xor (hl)			;8ceb   ; bit 7: distinto color?
	and 087h		;8cec
	cp 081h		;8cee   ; peon negro?
	jr nz,jugadas_pieza_tipo		;8cf0   ; Sus direcciones
	dec a			;8cf2
jugadas_pieza_tipo:		; Sus direcciones
	and 007h		;8cf3   ; solo la pieza, sin color ni marcas
	ld (0c60ah),a		;8cf5   ; tipo de pieza
	ld iy,(0c60ah)		;8cf8   ; tipo de pieza
	ld b,(iy-060h)		;8cfc   ; cuantas
	ld a,(iy-067h)		;8cff   ; donde empiezan
	ld (0c614h),a		;8d02   ; por que direccion va
	ld iy,(0c614h)		;8d05   ; por que direccion va
jugadas_pieza_dir:		; Una direccion
	ld c,(iy-07fh)		;8d09   ; cuanto suma esa direccion
	ld a,(0c602h)		;8d0c   ; casilla de origen
	ld (0c604h),a		;8d0f   ; casilla de destino
jugadas_pieza_paso:		; Un paso
	call 055e8h		;8d12
	cp 002h		;8d15   ; propia o borde
	jr nc,jugadas_pieza_otra		;8d17   ; La siguiente
	and a			;8d19
	ex af,af'			;8d1a
	ld a,(0c60ah)		;8d1b   ; tipo de pieza
	cp 002h		;8d1e   ; peon?
	jr c,jugadas_del_peon		;8d20   ; Los peones
	call anota_jugada		;8d22   ; la apunta
	ex af,af'			;8d25
	jr nz,jugadas_pieza_otra		;8d26   ; ha comido
	ld a,(0c60ah)		;8d28   ; tipo de pieza
	cp 006h		;8d2b   ; rey
	jr z,jugadas_pieza_otra		;8d2d   ; La siguiente
	cp 003h		;8d2f   ; caballo
	jr nc,jugadas_pieza_paso		;8d31   ; Un paso
jugadas_pieza_otra:		; La siguiente; al final, los enroques
	inc iy		;8d33
	djnz jugadas_pieza_dir		;8d35
	ld a,(0c60ah)		;8d37   ; tipo de pieza
	cp 006h		;8d3a
	call z,busca_enroques		;8d3c   ; Los dos enroques
	ret			;8d3f
jugadas_del_peon:		; Los peones
	ld a,b			;8d40
	cp 003h		;8d41
	jr c,jugadas_del_peon_come		;8d43   ; Comer
	jr z,jugadas_del_peon_salto		;8d45   ; El segundo
	ex af,af'			;8d47
	jr nz,jugadas_pieza_otra		;8d48   ; La siguiente
	ld a,(0c604h)		;8d4a   ; casilla de destino
	cp 05bh		;8d4d   ; octava
	jr nc,jugadas_del_peon_corona		;8d4f   ; Corona
	cp 01dh		;8d51   ; primera
	jr nc,jugadas_del_peon_dos		;8d53   ; Dos pasos si no se ha movido
jugadas_del_peon_corona:		; Corona
	ld hl,0c5e1h		;8d55   ; lo que hay en la otra casilla
	set 5,(hl)		;8d58
jugadas_del_peon_dos:		; Dos pasos si no se ha movido
	call anota_jugada		;8d5a   ; Anade una jugada
	inc iy		;8d5d
	dec b			;8d5f
	ld hl,0c5e0h		;8d60   ; la pieza que se mira
	bit 3,(hl)		;8d63
	jr z,jugadas_pieza_paso		;8d65   ; Un paso
	jp jugadas_pieza_otra		;8d67   ; La siguiente
jugadas_del_peon_salto:		; El segundo
	ex af,af'			;8d6a
	jr nz,jugadas_pieza_otra		;8d6b   ; La siguiente
jugadas_del_peon_pon:		; La apunta
	call anota_jugada		;8d6d   ; Anade una jugada
	jp jugadas_pieza_otra		;8d70   ; La siguiente
jugadas_del_peon_come:		; Comer
	ex af,af'			;8d73
	jr z,jugadas_del_peon_paso		;8d74   ; Al paso
	ld a,(0c604h)		;8d76   ; casilla de destino
	cp 05bh		;8d79
	jr nc,jugadas_del_peon_come_cor		;8d7b   ; Comer y coronar
	cp 01dh		;8d7d
	jr nc,jugadas_del_peon_pon		;8d7f   ; La apunta
jugadas_del_peon_come_cor:		; Comer y coronar
	ld hl,0c5e1h		;8d81   ; lo que hay en la otra casilla
	set 5,(hl)		;8d84
	jr jugadas_del_peon_pon		;8d86
jugadas_del_peon_paso:		; Al paso
	call busca_al_paso		;8d88   ; Como b00
	jp jugadas_pieza_otra		;8d8b   ; La siguiente
busca_enroques:		; Los dos enroques
	ld a,(0c5e0h)		;8d8e   ; la pieza que se mira
	bit 3,a		;8d91   ; el rey se ha movido
	ret nz			;8d93
	ld a,(0c5e7h)		;8d94   ; en jaque
	and a			;8d97   ; cero?
	ret nz			;8d98
	ld bc,0ff03h		;8d99   ; el corto
busca_enroque:		; Uno de ellos
	ld a,(0c602h)		;8d9c   ; casilla de origen
	add a,c			;8d9f
	ld c,a			;8da0
	ld (0c606h),a		;8da1   ; casilla que se mira
	ld ix,(0c606h)		;8da4   ; casilla que se mira
	ld a,(ix-04bh)		;8da8   ; lo que hay en esa casilla
	and 07fh		;8dab
	cp 004h		;8dad   ; una torre sin mover?
	jr nz,busca_enroque_otro		;8daf   ; Y el largo
	ld a,c			;8db1
	jr busca_enroque_pon		;8db2
busca_enroque_camino:		; Vacias y sin atacar
	ld ix,(0c606h)		;8db4   ; casilla que se mira
	ld a,(ix-04bh)		;8db8   ; lo que hay en esa casilla
	and a			;8dbb   ; cero?
	jr nz,busca_enroque_otro		;8dbc   ; Y el largo
	ld a,(0c606h)		;8dbe   ; casilla que se mira
	cp 016h		;8dc1   ; b1 y b8 no importan
	jr z,busca_enroque_pon		;8dc3   ; Hasta el rey
	cp 05ch		;8dc5
	jr z,busca_enroque_pon		;8dc7   ; Hasta el rey
	call casilla_atacada		;8dc9   ; atacada?
	and a			;8dcc   ; cero?
	jr nz,busca_enroque_otro		;8dcd   ; Y el largo
	ld a,(0c606h)		;8dcf   ; casilla que se mira
busca_enroque_pon:		; Hasta el rey; y la apunta en dos mitades
	add a,b			;8dd2
	ld (0c606h),a		;8dd3   ; casilla que se mira
	ld hl,0c602h		;8dd6   ; casilla de origen
	cp (hl)			;8dd9
	jr nz,busca_enroque_camino		;8dda   ; Vacias y sin atacar
	sub b			;8ddc
	sub b			;8ddd
	ld (0c604h),a		;8dde   ; casilla de destino
	ld hl,0c5e1h		;8de1   ; lo que hay en la otra casilla
	ld (hl),040h		;8de4   ; jugada doble
	call anota_jugada		;8de6   ; el rey
	ld hl,0c602h		;8de9   ; casilla de origen
	ld a,(hl)			;8dec
	ld (hl),c			;8ded
	sub b			;8dee
	ld (0c604h),a		;8def   ; casilla de destino
	xor a			;8df2
	ld (0c5e1h),a		;8df3   ; lo que hay en la otra casilla
	call anota_jugada		;8df6   ; la torre
	call corta_enlace		;8df9   ; La segunda mitad no es otra jugada
	ld a,(0c606h)		;8dfc   ; casilla que se mira
	ld (0c602h),a		;8dff   ; casilla de origen
busca_enroque_otro:		; Y el largo
	ld a,b			;8e02
	cp 001h		;8e03
	ret z			;8e05
	ld bc,001fch		;8e06
	jp busca_enroque		;8e09   ; Uno de ellos
anota_jugada:		; Anade una jugada: enlace, origen, destino, marcas y nota
	ld de,(0c622h)		;8e0c   ; el sitio libre
	ld hl,0d62ch		;8e10   ; tope: 681 jugadas
	and a			;8e13
	sbc hl,de		;8e14
	jr c,anota_jugada_llena		;8e16   ; no cabe
	ld hl,(0c620h)		;8e18   ; el ultimo enlace
	ld (0c620h),de		;8e1b   ; el ultimo enlace
	ld (hl),e			;8e1f
	inc hl			;8e20
	ld (hl),d			;8e21
	ld hl,0c5e0h		;8e22   ; la pieza que se mira
	bit 3,(hl)		;8e25
	jr nz,anota_jugada_datos		;8e27   ; Los seis bytes
	ld hl,0c5e1h		;8e29   ; lo que hay en la otra casilla
	set 4,(hl)		;8e2c   ; su primera vez
anota_jugada_datos:		; Los seis bytes
	ex de,hl			;8e2e
	ld (hl),000h		;8e2f
	inc hl			;8e31
	ld (hl),000h		;8e32
	inc hl			;8e34
	ld a,(0c602h)		;8e35   ; casilla de origen
	ld (hl),a			;8e38
	inc hl			;8e39
	ld a,(0c604h)		;8e3a   ; casilla de destino
	ld (hl),a			;8e3d
	inc hl			;8e3e
	ld a,(0c5e1h)		;8e3f   ; lo que hay en la otra casilla
	ld (hl),a			;8e42
	inc hl			;8e43
	ld (hl),000h		;8e44
	inc hl			;8e46
	ld (0c622h),hl		;8e47   ; el sitio libre
	ret			;8e4a
anota_jugada_llena:		; Sin sitio
	ld (hl),000h		;8e4b
	inc hl			;8e4d
	ld (hl),000h		;8e4e
	dec hl			;8e50
	ret			;8e51

; ----------------------------------------------------------------------
; La voz: 4.096 muestras de cuatro bits, tocadas con el volumen del canal A
; ----------------------------------------------------------------------
voz_mate:		; Dice lo que dice al dar mate
	call 0492eh		;8e52   ; sin interrupciones del juego
	ld a,007h		;8e55   ; registro 7
	ld e,0bfh		;8e57   ; mezclador cerrado: el canal A queda alto y su volumen hace de altavoz
	call 00093h		;8e59   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,008h		;8e5c   ; los tres volumenes a cero
	ld e,000h		;8e5e   ; valor 0
	call 00093h		;8e60   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,009h		;8e63   ; registro 9
	call 00093h		;8e65   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,00ah		;8e68   ; registro 10
	call 00093h		;8e6a   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld hl,08eadh		;8e6d   ; las muestras
	ld bc,00800h		;8e70   ; 2.048 bytes, dos muestras cada uno
voz_mate_byte:		; Dos muestras
	ld a,(hl)			;8e73
	cpl			;8e74   ; estan al reves
	ld d,a			;8e75
	and 00fh		;8e76   ; primero el nibble bajo
	ld e,a			;8e78
	ld a,008h		;8e79   ; volumen del canal A
	call 00093h		;8e7b   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,034h		;8e7e
voz_mate_espera:		; 52 vueltas
	dec a			;8e80
	jr nz,voz_mate_espera		;8e81   ; 52 vueltas
	ld a,d			;8e83
	rlca			;8e84
	rlca			;8e85
	rlca			;8e86
	rlca			;8e87   ; al nibble alto
	and 00fh		;8e88   ; y luego el alto
	ld e,a			;8e8a
	ld a,008h		;8e8b   ; registro 8
	call 00093h		;8e8d   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,034h		;8e90
voz_mate_espera_2:		; 52 vueltas
	dec a			;8e92
	jp nz,voz_mate_espera_2		;8e93   ; 52 vueltas
	inc hl			;8e96
	dec bc			;8e97
	ld a,b			;8e98
	or c			;8e99   ; BC es cero?
	jr nz,voz_mate_byte		;8e9a   ; Dos muestras
	call 04908h		;8e9c   ; vuelve el gancho
	di			;8e9f
	ld a,0c3h		;8ea0
	ld (0c034h),a		;8ea2   ; la rutina de cada interrupcion: `ret` o `jp`
	ld hl,04b86h		;8ea5   ; y el reloj del juego
	ld (0c035h),hl		;8ea8   ; a donde salta
	ei			;8eab
	ret			;8eac

; ----------------------------------------------------------------------
; DATOS voz_muestras: 2.048 bytes: dos muestras de cuatro bits en cada uno,
;   con los bits invertidos
;   0x8ead..0x96ad  (2048 bytes)
DATA_voz_muestras:
	defb 056h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,065h,076h,057h	; 8ead  VUUUUUUUUUUUUUUUUUUUUUUUUUUUUevW
	defb 034h,065h,055h,055h,055h,044h,044h,065h,065h,066h,045h,075h,088h,056h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,056h,044h,044h,085h	; 8ecd  4eUUUDDeefEu.VUUUUUUUUUUUUUUVDD.
	defb 057h,055h,076h,055h,077h,020h,044h,043h,054h,077h,078h,064h,066h,076h,067h,045h,032h,054h,055h,066h,056h,075h,067h,056h,034h,044h,044h,066h,057h,056h,054h,047h	; 8eed  WUvUw DCTwxdfvgE2TUfVugV4DDfWVTG
	defb 077h,055h,066h,054h,095h,068h,055h,023h,031h,003h,054h,065h,024h,023h,083h,07ah,011h,054h,0bah,06ah,053h,015h,054h,025h,098h,078h,037h,033h,030h,068h,0d7h,0b6h	; 8f0d  wUfT.hU#1.Te$#.z.T.jS.T%.x730h..
	defb 0abh,077h,034h,025h,055h,071h,066h,046h,068h,015h,030h,052h,010h,002h,050h,0b6h,05ah,032h,025h,088h,01bh,0dah,06bh,060h,017h,045h,012h,057h,076h,0a6h,021h,001h	; 8f2d  .w4%UqfFh.0R..P.Z2%...k`.E.Wv.!.
	defb 040h,003h,070h,066h,0f4h,003h,000h,060h,0abh,05bh,013h,070h,002h,000h,006h,060h,051h,006h,041h,004h,002h,01dh,099h,001h,0f0h,06eh,0a2h,000h,05ah,054h,01ah,071h	; 8f4d  @.pf...`.[.p...`Q.A......n..ZT.q
	defb 0e8h,0d5h,0abh,0fch,06bh,000h,020h,0aah,000h,002h,010h,068h,072h,06bh,000h,000h,005h,092h,040h,000h,010h,048h,00bh,050h,02eh,0b3h,000h,060h,0e4h,0f5h,001h,003h	; 8f6d  ....k. ....hrk....@..H.P...`....
	defb 0d0h,016h,040h,085h,035h,057h,009h,070h,000h,075h,005h,040h,041h,002h,000h,050h,0d2h,029h,0e0h,028h,000h,01ah,005h,000h,060h,080h,064h,019h,000h,00dh,005h,0a0h	; 8f8d  ..@.5W.p.u.@A..P.).(....`.d.....
	defb 0f8h,005h,08dh,095h,0f7h,029h,083h,000h,0a8h,000h,020h,05ah,070h,095h,001h,020h,00bh,002h,08dh,054h,060h,0a2h,0a3h,0f5h,030h,0e0h,0a1h,00eh,0b1h,0c0h,000h,050h	; 8fad  .....).... Zp.. ...T`...0......P
	defb 02ch,020h,02bh,004h,014h,046h,0b0h,015h,00eh,008h,008h,000h,050h,0b9h,000h,010h,00ah,000h,000h,000h,0d0h,0c4h,040h,094h,0b2h,041h,055h,0dch,000h,000h,004h,000h	; 8fcd  , +..F......P.........@..AU.....
	defb 094h,00bh,020h,0d1h,03ch,0efh,00fh,02fh,055h,015h,000h,000h,000h,078h,0edh,055h,055h,04fh,000h,000h,000h,000h,056h,055h,055h,005h,030h,055h,000h,000h,000h,056h	; 8fed  .. .<../U....x.UUO....VUU.0U...V
	defb 055h,055h,000h,05dh,005h,000h,000h,050h,055h,055h,00dh,050h,0a5h,000h,000h,040h,055h,055h,00dh,0f0h,055h,000h,000h,000h,055h,055h,000h,0b0h,055h,00fh,000h,000h	; 900d  UU.]...PUU.P...@UU..U...UU..U...
	defb 057h,055h,004h,000h,055h,005h,000h,027h,0f0h,055h,005h,000h,052h,075h,000h,050h,000h,055h,005h,050h,050h,035h,000h,010h,006h,052h,005h,000h,0f0h,055h,000h,000h	; 902d  WU..U..'.U..Ru.P.U.PP5...R...U..
	defb 005h,050h,055h,000h,00ah,055h,001h,050h,005h,000h,055h,003h,000h,05fh,005h,000h,003h,0c0h,055h,005h,030h,055h,000h,0f0h,005h,000h,055h,005h,000h,05bh,005h,000h	; 904d  .PU..U.P..U.._....U.0U....U..[..
	defb 055h,000h,055h,005h,080h,050h,001h,000h,075h,000h,055h,055h,000h,055h,005h,000h,055h,000h,055h,045h,000h,05dh,005h,000h,055h,000h,055h,055h,000h,094h,055h,000h	; 906d  U.U..P..u.UU.U..U.UE.]..U.UU..U.
	defb 050h,00eh,030h,055h,005h,050h,055h,000h,0f0h,015h,059h,055h,004h,000h,05bh,000h,000h,041h,055h,065h,000h,000h,052h,001h,030h,055h,0f1h,05dh,003h,000h,0c0h,005h	; 908d  P.0U.PU...YU..[..AUe..R.0U.]....
	defb 000h,02ch,0f2h,05eh,000h,000h,059h,005h,000h,04eh,004h,0fdh,005h,000h,040h,055h,000h,090h,000h,05eh,005h,001h,000h,055h,000h,030h,005h,005h,055h,003h,000h,055h	; 90ad  .,.^..Y..N....@U...^...U.0..U..U
	defb 005h,000h,059h,000h,052h,055h,009h,000h,055h,000h,070h,002h,000h,055h,055h,000h,001h,005h,050h,050h,000h,050h,055h,005h,000h,050h,000h,07ah,085h,000h,050h,055h	; 90cd  ..Y.RU..U.p..UU...PP.PU..P.z..PU
	defb 005h,000h,0f0h,074h,02fh,0a5h,053h,0b2h,055h,0c5h,000h,000h,0a3h,04fh,03ah,07bh,001h,014h,0adh,030h,080h,035h,0a2h,035h,0a0h,000h,04ah,050h,0cch,033h,000h,000h	; 90ed  ...t/.S.U....O:{...0.5.5..JP.3..
	defb 045h,050h,020h,003h,005h,0b2h,080h,040h,02ah,029h,005h,0d1h,0a0h,043h,030h,067h,042h,001h,05dh,0a0h,010h,072h,004h,00ah,001h,020h,023h,02ch,036h,0a1h,080h,034h	; 910d  EP ....@*)...C0gB.]..r... #,6..4
	defb 059h,049h,093h,062h,026h,048h,068h,044h,042h,055h,067h,056h,042h,073h,078h,067h,087h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 912d  YI.b&HhDBUgVBsxg.UUUUUUUUUUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,065h	; 914d  UUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUe
	defb 067h,076h,035h,047h,052h,0a6h,098h,00dh,030h,061h,06ch,0cch,066h,002h,025h,051h,0b3h,009h,045h,050h,043h,07ah,096h,057h,077h,054h,016h,062h,023h,076h,036h,054h	; 916d  gv5GR...0al.f.%Q..EPCz.WwT.b#v6T
	defb 052h,038h,095h,056h,046h,041h,066h,057h,000h,074h,077h,035h,074h,066h,07ah,021h,04ah,060h,038h,071h,028h,061h,05ah,074h,025h,094h,017h,085h,013h,065h,011h,075h	; 918d  R8.VFAfW.tw5tfz!J`8q(aZt%....e.u
	defb 057h,087h,036h,033h,032h,074h,0bbh,016h,020h,034h,061h,0b0h,052h,0ach,086h,057h,001h,000h,061h,099h,066h,068h,036h,033h,083h,055h,055h,055h,055h,055h,055h,055h	; 91ad  W.632t.. 4a.R..W..a.fh63.UUUUUUU
	defb 055h,065h,076h,066h,077h,077h,036h,045h,065h,077h,056h,013h,000h,020h,033h,075h,057h,043h,086h,099h,0aah,069h,012h,011h,0b2h,055h,00eh,000h,000h,000h,030h,055h	; 91cd  Uevfww6EewV.. 3uWC...i...U....0U
	defb 077h,068h,057h,055h,002h,000h,008h,000h,000h,024h,065h,001h,050h,058h,055h,0e9h,073h,000h,000h,000h,064h,09eh,003h,021h,050h,055h,055h,025h,003h,000h,000h,054h	; 91ed  whWU.....$e.PXU.s...d..!PUU%...T
	defb 0c1h,003h,020h,020h,055h,055h,055h,080h,000h,000h,040h,013h,01ch,000h,002h,055h,055h,055h,045h,007h,000h,000h,021h,00bh,013h,000h,041h,043h,055h,035h,003h,002h	; 920d  ..  UUU...@....UUUE...!...ACU5..
	defb 000h,000h,034h,0bdh,010h,020h,030h,050h,055h,055h,005h,002h,000h,001h,066h,0c1h,010h,030h,050h,023h,055h,055h,015h,002h,000h,000h,081h,0bbh,000h,020h,030h,0a5h	; 922d  ..4.. 0PUU....f..0P#UU....... 0.
	defb 055h,0c5h,055h,000h,000h,000h,080h,099h,000h,022h,030h,077h,055h,055h,005h,000h,000h,000h,080h,0a8h,000h,014h,043h,08ch,055h,055h,02eh,000h,000h,000h,090h,078h	; 924d  U.U......"0wUU........C.UU.....x
	defb 003h,015h,043h,0ach,055h,055h,04dh,000h,000h,000h,070h,07ah,005h,013h,052h,0cch,055h,055h,04dh,000h,000h,000h,050h,037h,004h,014h,074h,0ceh,055h,055h,030h,000h	; 926d  ..C.UUM...pz..R.UUM...P7..t.UU0.
	defb 000h,000h,070h,035h,035h,014h,053h,09ah,055h,055h,0d5h,000h,000h,000h,080h,033h,034h,002h,085h,0bch,055h,055h,055h,000h,000h,000h,080h,023h,002h,000h,020h,052h	; 928d  ..p55.S.UU.....34...UUU....#.. R
	defb 055h,006h,003h,0a0h,055h,003h,000h,0d4h,000h,000h,0b5h,055h,0b5h,004h,050h,055h,010h,000h,051h,000h,000h,000h,05eh,055h,01fh,000h,055h,0a5h,000h,09ah,080h,000h	; 92ad  U...U......U..PU..Q...^U..U.....
	defb 000h,050h,055h,055h,000h,055h,055h,000h,008h,0e0h,000h,000h,010h,055h,055h,000h,055h,055h,000h,005h,040h,000h,000h,060h,055h,055h,000h,055h,05eh,000h,005h,000h	; 92cd  .PUU.UU......UU.UU..@..`UU.U^...
	defb 050h,000h,050h,055h,053h,000h,055h,035h,030h,005h,000h,038h,000h,0b0h,055h,055h,0e0h,055h,009h,050h,000h,000h,005h,000h,050h,055h,005h,050h,005h,000h,055h,000h	; 92ed  P.PUS.U50..8..UU.U.P....PU.P..U.
	defb 050h,00fh,000h,051h,055h,009h,055h,005h,080h,005h,000h,055h,000h,070h,055h,005h,050h,055h,000h,05bh,000h,050h,005h,000h,05ah,055h,000h,055h,005h,050h,005h,000h	; 930d  P..QU.U....U.pU.PU.[.P..ZU.U.P..
	defb 055h,000h,050h,055h,000h,05ch,005h,020h,095h,000h,050h,000h,0d0h,025h,004h,050h,0f5h,000h,0f5h,000h,058h,001h,010h,035h,00eh,050h,075h,000h,075h,000h,052h,000h	; 932d  U.PU.\. ..P..%.P....X..5.Pu.u.R.
	defb 050h,055h,000h,05fh,005h,0b0h,045h,000h,015h,000h,058h,04eh,000h,055h,009h,050h,00ah,010h,004h,000h,0d5h,005h,050h,0f5h,000h,095h,000h,03bh,000h,05dh,07fh,070h	; 934d  PU._..E...XN.U.P......P......].p
	defb 055h,005h,050h,00bh,010h,00bh,020h,045h,000h,054h,005h,030h,0a2h,000h,00dh,020h,0c5h,000h,051h,055h,000h,0e5h,000h,09ah,000h,055h,005h,050h,055h,000h,05ah,001h	; 936d  U.P... E.T.0... ..QU.....U.PU.Z.
	defb 070h,000h,025h,005h,050h,055h,000h,02fh,00bh,0a0h,001h,085h,005h,050h,055h,000h,043h,009h,000h,050h,075h,000h,055h,005h,070h,025h,000h,03ah,051h,050h,070h,055h	; 938d  p.%.PU./.....PU.C..Pu.U.p%.:QPpU
	defb 007h,050h,005h,000h,0c0h,055h,003h,057h,0f5h,000h,055h,000h,080h,050h,005h,000h,055h,005h,020h,045h,000h,002h,055h,000h,050h,055h,000h,05dh,002h,050h,0f5h,005h	; 93ad  .P...U.W..U..P..U. E..U.PU.].P..
	defb 000h,05fh,0c5h,000h,055h,002h,053h,050h,005h,000h,055h,001h,040h,024h,000h,05bh,050h,00bh,000h,055h,005h,0f0h,0f5h,000h,0c8h,055h,005h,000h,055h,00ah,050h,00eh	; 93cd  ._..U.SP..U.@$.[P..U.....U..U.P.
	defb 000h,055h,055h,000h,0b0h,0d5h,00ah,020h,020h,040h,0bbh,051h,005h,000h,055h,005h,040h,0dbh,000h,058h,050h,005h,000h,055h,004h,090h,0c1h,000h,0abh,058h,059h,000h	; 93ed  .UU....  @.Q..U.@..XP..U.....XY.
	defb 051h,005h,000h,0c9h,009h,050h,055h,055h,000h,050h,005h,000h,0d4h,007h,0b0h,08bh,05fh,005h,000h,05dh,002h,000h,0adh,007h,058h,018h,055h,000h,030h,075h,000h,081h	; 940d  Q....PUU.P......_..]....X.U.0u..
	defb 000h,0e2h,016h,032h,0e5h,001h,090h,055h,000h,000h,047h,030h,09ah,0d6h,053h,000h,040h,055h,001h,0e0h,003h,0d0h,04ch,000h,055h,005h,000h,054h,001h,090h,024h,000h	; 942d  ...2...U..G0..S.@U....L.U..T..$.
	defb 08ch,001h,004h,015h,005h,020h,05ch,0c0h,0a0h,000h,0a0h,01dh,000h,039h,0c5h,00fh,040h,0a5h,000h,0d4h,009h,070h,0b4h,000h,051h,03bh,0c4h,00bh,000h,085h,007h,060h	; 944d  ..... \......9..@....p..Q......`
	defb 0d7h,000h,085h,007h,043h,099h,0c5h,005h,000h,05fh,000h,0c0h,0c3h,000h,049h,005h,000h,03ch,007h,053h,051h,000h,080h,045h,002h,055h,005h,000h,05dh,009h,070h,001h	; 946d  ....C...._....I..<.SQ..E.U..].p.
	defb 000h,04bh,05eh,000h,050h,005h,005h,000h,05ch,000h,050h,0afh,000h,0bbh,000h,000h,056h,050h,008h,000h,0a5h,00ch,0c0h,059h,000h,002h,05fh,062h,091h,055h,002h,085h	; 948d  .K^.P...\.P.....VP.....Y.._b.U..
	defb 0fbh,0c7h,005h,000h,05ah,09eh,030h,056h,009h,006h,073h,019h,0c2h,078h,000h,062h,059h,07bh,05eh,060h,050h,015h,00fh,000h,055h,012h,080h,038h,02ah,040h,088h,024h	; 94ad  ....Z.0V..s..x.bY{^`P...U..8*@.$
	defb 062h,026h,053h,0adh,053h,000h,0f0h,055h,004h,000h,0c5h,000h,000h,055h,055h,059h,045h,053h,085h,013h,071h,0deh,056h,000h,000h,0c5h,005h,000h,05ch,010h,030h,0a9h	; 94cd  b&S.S..U.....UUYES..q.V.....\.0.
	defb 007h,094h,08ch,010h,0d5h,02bh,000h,0c7h,079h,055h,005h,000h,050h,05fh,000h,0b0h,055h,004h,050h,0a0h,000h,05dh,004h,000h,04eh,00bh,000h,019h,0c9h,020h,005h,004h	; 94ed  .....+..yU..P_..U.P..]..N.... ..
	defb 0e0h,053h,000h,040h,0f5h,00ah,050h,0a0h,031h,0a0h,079h,003h,076h,05bh,023h,074h,045h,043h,076h,054h,000h,000h,042h,005h,000h,057h,09dh,000h,0d5h,0f5h,000h,0f0h	; 950d  .S.@..P.1.y.v[#tECvT..B..W......
	defb 0e3h,000h,0b0h,0b1h,003h,092h,0ach,013h,082h,069h,085h,005h,007h,0a0h,055h,000h,0a0h,002h,008h,000h,052h,000h,0d0h,053h,001h,060h,0e5h,006h,060h,0ceh,006h,050h	; 952d  .........i....U.....R..S.`..`..P
	defb 059h,005h,000h,0e0h,045h,000h,0c0h,055h,009h,000h,000h,02ch,008h,004h,0cfh,03ah,030h,0d7h,08ah,012h,043h,066h,047h,046h,063h,0a5h,00bh,000h,05fh,01ch,000h,009h	; 954d  Y...E..U...,...:0...CfGFc..._...
	defb 065h,000h,0a0h,0ceh,00fh,000h,0f9h,0b1h,000h,0c0h,0beh,003h,051h,0abh,048h,043h,044h,063h,015h,00bh,000h,05eh,05ch,000h,0d2h,0b4h,004h,040h,0fdh,005h,000h,0c4h	; 956d  e...........Q.HCDc...^\....@....
	defb 005h,000h,080h,00ch,01bh,000h,0a6h,07bh,024h,052h,065h,004h,015h,000h,000h,011h,02bh,000h,0d1h,0cfh,004h,020h,0a9h,049h,023h,063h,087h,046h,033h,055h,055h,055h	; 958d  .......{$Re.....+.... .I#c.F3UUU
	defb 055h,055h,055h,033h,022h,0b5h,065h,008h,000h,049h,0e1h,000h,030h,00ch,05eh,000h,060h,035h,00bh,000h,0ebh,06ah,010h,071h,0a9h,037h,033h,065h,057h,024h,022h,05bh	; 95ad  UUU3".e..I..0.^.`5...j.q.73eW$"[
	defb 0b0h,000h,0c0h,010h,00dh,002h,075h,0cch,036h,010h,043h,057h,005h,033h,076h,066h,044h,054h,055h,055h,055h,055h,055h,055h,055h,055h,01ah,0aah,000h,020h,0eah,07eh	; 95cd  ......u.6.CW.3vfDTUUUUUUUU... .~
	defb 002h,020h,0a6h,08ah,015h,043h,076h,067h,044h,042h,064h,066h,055h,055h,055h,066h,055h,044h,034h,054h,00ah,067h,000h,040h,0cah,07dh,003h,030h,096h,0aah,027h,012h	; 95ed  . ...CvgDBdfUUUfUD4T.g.@.}.0..'.
	defb 065h,067h,034h,032h,065h,077h,056h,033h,045h,066h,046h,034h,045h,044h,083h,07dh,007h,000h,082h,0edh,059h,000h,052h,0a9h,069h,012h,041h,077h,008h,002h,054h,098h	; 960d  eg42ewV3EfF4ED.}....Y.R.i.Aw..T.
	defb 077h,054h,065h,066h,057h,045h,045h,033h,053h,0c7h,06ah,000h,000h,095h,0abh,037h,000h,052h,0a8h,079h,055h,031h,071h,098h,068h,025h,044h,066h,065h,033h,032h,043h	; 962d  wTefWEE3S.j....7.R.yU1q.h%Dfe32C
	defb 076h,046h,032h,054h,0b7h,08ah,003h,000h,095h,0bch,058h,012h,041h,067h,057h,023h,011h,063h,077h,057h,034h,054h,077h,057h,045h,044h,065h,065h,0a8h,058h,002h,010h	; 964d  vF2T......X.AgW#.cwW4TwWEDee.X..
	defb 084h,08ah,045h,022h,064h,077h,067h,045h,043h,065h,055h,044h,044h,044h,065h,056h,043h,044h,043h,076h,046h,054h,055h,086h,067h,035h,021h,075h,087h,057h,034h,043h	; 966d  ..E"dwgECeUDDDeVCDCvFTU.g5!u.W4C
	defb 066h,056h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,011h,052h,087h,078h,036h,043h,066h,066h,056h,055h,055h,055h,055h,055h,055h,055h	; 968d  fVUUUUUUUUUUUUUU.R.x6CffVUUUUUUU

; ----------------------------------------------------------------------
; DATOS voz_cola: 83 bytes mas de la misma grabacion, que no llegan a sonar
;   0x96ad..0x9700  (83 bytes)
DATA_voz_cola:
	defb 041h,012h,00ch,0c0h,021h,021h,022h,033h,031h,020h,020h,000h,021h,023h,002h,033h,002h,031h,00ch,0c0h,011h,001h,055h,026h,060h,011h,000h,000h,011h,025h,056h,066h	; 96ad  A...!!"31  .!#.3.1....U&`....%Vf
	defb 061h,001h,00ch,0c0h,011h,005h,056h,066h,062h,031h,000h,000h,001h,005h,059h,099h,066h,031h,00ch,000h,001h,055h,099h,0aah,0a9h,030h,0c0h,000h,000h,009h,09bh,0bah	; 96cd  a.....Vfb1....Y.f1...U...0......
	defb 0aah,00ch,00ch,000h,000h,000h,09ah,0bah,0aah,000h,0c0h,000h,000h,000h,099h,0b9h,0aah,00ch,00ch	; 96ed  ...................

; ----------------------------------------------------------------------
; DATOS relleno_b01: 0FFh hasta el final del banco
;   0x9700..0xc000  (10496 bytes)
DATA_relleno_b01:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9700  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9710  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9720  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9730  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9740  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9750  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9760  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9770  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9780  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9790  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9800  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9810  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9820  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9830  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9840  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9850  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9860  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9870  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9880  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9890  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9900  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9910  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9920  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9930  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9940  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9950  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9960  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9970  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9980  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9990  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aa0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ab0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ac0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ad0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ae0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9af0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ba0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9be0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ca0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ce0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9da0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9db0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9de0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9df0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ea0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9eb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ec0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ed0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ee0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ef0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fa0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fe0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ff0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a000  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a010  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a020  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a030  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a040  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a050  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a060  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a070  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a080  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a090  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a100  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a110  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a120  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a130  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a140  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a150  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a160  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a170  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a180  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a190  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a200  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a210  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a220  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a230  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a240  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a250  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a260  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a270  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a280  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a290  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a300  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a310  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a320  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a330  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a340  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a350  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a360  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a370  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a380  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a390  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a400  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a410  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a420  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a430  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a440  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a450  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a460  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a470  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a480  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a490  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a500  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a510  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a520  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a530  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a540  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a550  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a560  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a570  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a580  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a590  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a600  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a610  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a620  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a630  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a640  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a650  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a660  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a670  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a680  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a690  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a700  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a710  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a720  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a730  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a740  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a750  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a760  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a770  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a780  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a790  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a800  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a810  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a820  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a830  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a840  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a850  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a860  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a870  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a880  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a890  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a900  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a910  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a920  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a930  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a940  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a950  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a960  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a970  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a980  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a990  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaa0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aab0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aac0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aad0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aae0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aba0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abe0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aca0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ace0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ada0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; add0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ade0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aea0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aeb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aec0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aed0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aee0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aef0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afa0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afe0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aff0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b000  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b010  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b020  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b030  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b040  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b050  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b060  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b070  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b080  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b090  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b100  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b110  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b120  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b130  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b140  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b150  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b160  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b170  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b180  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b190  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b200  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b210  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b220  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b230  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b240  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b250  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b260  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b270  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b280  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b290  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b300  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b310  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b320  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b330  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b340  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b350  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b360  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b370  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b380  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b390  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b400  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b410  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b420  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b430  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b440  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b450  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b460  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b470  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b480  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b490  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b500  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b510  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b520  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b530  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b540  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b550  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b560  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b570  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b580  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b590  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b600  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b610  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b620  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b630  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b640  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b650  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b660  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b670  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b680  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b690  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b700  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b710  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b720  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b730  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b740  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b750  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b760  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b770  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b780  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b790  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b800  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b810  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b820  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b830  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b840  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b850  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b860  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b870  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b880  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b890  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b900  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b910  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b920  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b930  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b940  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b950  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b960  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b970  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b980  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b990  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9a0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9b0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9d0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9e0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9f0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bac0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bad0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bae0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bba0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bca0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bce0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bda0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bde0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdf0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bec0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bed0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bee0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bef0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff0  ................
