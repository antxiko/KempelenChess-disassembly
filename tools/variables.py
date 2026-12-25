"""Los nombres de lo que se sabe de la RAM del juego y de los parametros de las rutinas. Lo usa tools/anota.py. Cada
nombre sale de leer el codigo que lo escribe y lo lee; las rutinas estan en src/<modulo>.mano."""

VARIABLES = {
    0xC000: "la ranura del cartucho", 0xC001: "la ranura de la RAM", 0xC003: "el banco puesto por la lectura de graficos", 0xC004: "la semilla del azar",
    0xC006: "color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto", 0xC007: "letra en negativo", 0xC008: "letra de doble alto", 0xC009: "el color, en los dos puntos del byte",
    0xC00A: "el mando 1", 0xC00B: "el mando 2", 0xC00C: "lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado", 0xC00D: "lo pulsado la vez anterior",
    0xC00E: "el color que tiene cada sprite", 0xC02E: "el gancho H.TIMI de la BIOS, guardado", 0xC033: "contador de cuadros", 0xC034: "la rutina de cada interrupcion: `ret` o `jp`",
    0xC035: "a donde salta", 0xC037: "fila 7 del teclado", 0xC038: "fila 8 del teclado", 0xC039: "donde se dejo el cursor; en el banco 7, lineas del dibujo",
    0xC03A: "bytes por linea del dibujo", 0xC03B: "color de los letreros; en el banco 7, opcion o cuenta", 0xC03C: "cuadros que quedan de demostracion", 0xC03D: "su byte alto; en el banco 7, vueltas de espera",
    0xC03E: "cuadros que faltan para la siguiente unidad de tiempo", 0xC03F: "cuadros por unidad de tiempo", 0xC040: "de donde sale la pieza, en letras; en el banco 7, contador",
    0xC041: "puntero de paso", 0xC042: "el paso del fundido", 0xC043: "la paleta que se ve; en el banco 7, direccion de paso", 0xC045: "por donde empieza la linea", 0xC046: "el paso del fundido", 0xC047: "la paleta que se ve",
    0xC063: "rojo y azul del color", 0xC064: "la opcion del menu", 0xC065: "la ultima opcion", 0xC066: "los cuatro bytes que se imprimen", 0xC067: "rojo y azul del color",
    0xC068: "principio de la columna", 0xC06A: "alto del dibujo; fila; en 6AC0, ancho", 0xC06B: "ancho del dibujo en bytes; en 6AC0, alto", 0xC06C: "la pieza que hay en el destino", 0xC06D: "la pieza que se pinta",
    0xC06E: "la X del marco", 0xC06F: "la Y del marco", 0xC070: "donde se pinta, en la VRAM", 0xC072: "el punto izquierdo, ya cambiado", 0xC073: "los pies en la VRAM, o la lista de dibujos",
    0xC075: "la lista de los pies", 0xC077: "la rutina del sonido", 0xC079: "por donde va la pieza, X", 0xC07A: "por donde va la pieza, Y", 0xC07B: "a donde va, X", 0xC07C: "a donde va, Y",
    0xC07D: "donde estaba", 0xC07F: "la pieza que mueve", 0xC080: "la fila que se pinta", 0xC081: "el color 0 de antes", 0xC082: "su verde", 0xC083: "1 mientras se ensena la jugada pensada (nadie lo lee)",
    0xC088: "los 20 sitios de efectos del canal A", 0xC150: "los 20 del canal B", 0xC218: "los 20 del canal C", 0xC2E0: "que efecto suena en el A", 0xC2E1: "su ficha", 0xC2E3: "que efecto suena en el B",
    0xC2E4: "su ficha", 0xC2E6: "que efecto suena en el C", 0xC2E7: "su ficha", 0xC2E9: "el PSG ya esta preparado",
    0xC0EC: "la pila de corchetes del canal A", 0xC0EE: "la del canal B", 0xC0F0: "la del canal C", 0xC0F2: "la pila del canal A", 0xC0FB: "la pila del canal B", 0xC104: "la pila del canal C",
    0xC10D: "donde empieza cada voz", 0xC113: "0FFh cuando ha acabado la cancion", 0xC114: "el canal que se mira", 0xC115: "la octava de esta nota", 0xC116: "sostenido o bemol",
    0xC117: "el tempo", 0xC118: "las fichas de los tres canales", 0xC154: "la cancion que suena", 0xC155: "los puntos de volumen que quedan al apagarse", 0xC156: "cuenta para apagarse",
    0xC3FC: "0 contra el ordenador, 0FFh contra otro jugador", 0xC3FD: "el nivel, de 0 a 9", 0xC3FE: "1 juega una persona, 0 demostracion", 0xC3FF: "el tablero: 0 NORMAL, 1 BATTLE, 2 RPG",
    0xC400: "las variables del ajedrez", 0xC480: "1 en los finales de partida", 0xC4B5: "el tablero de 10 x 12", 0xC4CA: "a1", 0xC53B: "las piezas clavadas",
    0xC54F: "la casilla del rey blanco", 0xC550: "la del rey negro", 0xC552: "la escalera de notas", 0xC553: "la mejor nota de la primera profundidad", 0xC578: "la pila de listas de jugadas",
    0xC5DC: "de quien es el turno: 0 blancas, 80h negras", 0xC5DD: "que bando lleva el ordenador", 0xC5DE: "el bando que mueve en la busqueda", 0xC5E0: "la pieza que se mira",
    0xC5E1: "lo que hay en la otra casilla", 0xC5E2: "el peon comido al paso", 0xC5E4: "el numero de jugada", 0xC5E5: "la profundidad", 0xC5E7: "1: el que mueve esta en jaque", 0xC5E8: "hay alguna jugada legal",
    0xC5E9: "la nota: 80h igual, menos mejor para quien ha movido", 0xC5EA: "la posicion", 0xC5EB: "lo mas que puede perder", 0xC5EC: "su mejor amenaza", 0xC5ED: "la segunda",
    0xC5EE: "el balance de material", 0xC5EF: "la posicion de partida", 0xC5F0: "el material de partida", 0xC5F1: "lo que arriesga la pieza que acaba de mover", 0xC5FD: "la fila",
    0xC602: "casilla de origen", 0xC604: "casilla de destino", 0xC606: "casilla que se mira", 0xC608: "otra casilla", 0xC60A: "tipo de pieza", 0xC60C: "tipo de la otra", 0xC60E: "tipo de pieza",
    0xC610: "tipo de la que se recorre", 0xC614: "por que direccion va", 0xC616: "cuantas clavadas hay", 0xC618: "la lista de esta profundidad", 0xC61A: "la jugada que se mira", 0xC61C: "la nota de esta profundidad",
    0xC61E: "la jugada elegida: origen", 0xC61F: "la jugada elegida: destino", 0xC620: "el ultimo enlace", 0xC622: "el sitio libre", 0xC628: "cuantas quedan por mirar en cada profundidad", 0xC636: "la memoria de jugadas",
    0xCA36: "sitio para las jugadas de comprobar", 0xD234: "sitio para las jugadas de mirar el final",
    0xD636: "la profundidad pedida", 0xD638: "lo que valen las piezas del tablero", 0xD639: "la unica jugada", 0xD63B: "copia del tablero", 0xD6B7: "copia de los reyes", 0xD6BB: "copia del numero de jugada",
    0xD6BF: "la mejor jugada de cada profundidad", 0xD6C1: "la de la primera", 0xD6D9: "el enlace anterior", 0xD6DD: "lo que vale cada casilla para las negras", 0xD755: "lo que vale para las blancas",
    0xD7CF: "piezas colgadas del contrario menos las propias", 0xD7D0: "jugadas legales valoradas", 0xD7D1: "1 o mas: solo quedan comidas", 0xD8C4: "la casilla en la tabla de ataques", 0xD8C6: "la tabla de ataques", 0xD8F1: "a1 en la tabla de ataques",
    0xDB34: "cuantas piezas hay", 0xDB35: "1 jugada ilegal, 2 da jaque", 0xDB36: "el rey que se mira", 0xDB38: "va la primera", 0xDB39: "ventaja de la mejor sobre la segunda", 0xDB3A: "lo ganado por coronar",
    0xDB3C: "+2 alrededor del rey", 0xDB53: "-2 alrededor del rey", 0xDB6B: "la ultima jugada", 0xDB83: "la apertura elegida", 0xDB85: "por donde va el libro", 0xDB87: "la copia del tablero que se dibuja",
    0xDBC7: "1: relojes en marcha", 0xDBC8: "80h: tablero del reves", 0xDBC9: "0FFh: se ve el registro", 0xDBCA: "la ultima jugada del registro", 0xDBCC: "la que se repite", 0xDBCE: "el final del registro",
    0xDBD0: "cuadros que faltan para un segundo", 0xDBD1: "tiempo pensado", 0xDBD3: "tiempo para no empezar otra pasada", 0xDBD5: "tiempo para cortar", 0xDBD7: "la jugada escrita en el letrero", 0xDBD9: "la respuesta esperada",
    0xDBDB: "1 no empezar otra pasada, 2 cortar", 0xDBDC: "el cursor: 0 no, 1 eligiendo pieza, 2 destino", 0xDBDE: "origen, en casilla", 0xDBDF: "destino, en casilla", 0xDBE0: "1: partida acabada", 0xDBE1: "1: jaque",
    0xDBE3: "0FFh: se ha deshecho alguna jugada", 0xDBE7: "79h mientras se repite la partida; bando en el registro", 0xDBE8: "su copia", 0xDBE9: "bando de la jugada ilegal", 0xDBEA: "«Level n»", 0xDBF2: "la cifra del nivel",
    0xDBF4: "posicion del numero de jugada", 0xDBF6: "centenas y decenas de la jugada", 0xDBF8: "unidades de la jugada", 0xDBFA: "donde se escribe la jugada", 0xDBFD: "origen: columna y fila en letras", 0xDBFE: "la fila del origen",
    0xDBFF: "el signo del jaque o el guion", 0xDC00: "destino: columna y fila en letras", 0xDC01: "la fila del destino", 0xDC02: "el signo", 0xDC04: "donde va el signo", 0xDC08: "el reloj de blancas", 0xDC1A: "el reloj de negras",
    0xDC18: "los segundos de blancas", 0xDC2A: "los segundos de negras", 0xDC2C: "sitio de paso", 0xDC6A: "el registro de jugadas, dos bytes cada una", 0xDC6C: "la primera del registro", 0xDF8A: "el tope del registro",
    0xF080: "pon_banco, en RAM", 0xF090: "escribir en la VRAM", 0xF093: "leer de la VRAM", 0xF096: "escribir en los registros del VDP", 0xF099: "escribir en la paleta", 0xF09C: "leer el estado del VDP",
    0xF092: "su `ret`", 0xF095: "su `ret`", 0xF098: "su `ret`", 0xF09B: "su `ret`", 0xF09E: "su `ret`",
    0xF3DF: "copia de R#0", 0xF3E0: "copia de R#1", 0xF3F6: "SCNCNT", 0xFAF5: "DPPAGE: la pagina que se ve", 0xFAF6: "ACPAGE: la pagina en que se pinta", 0xFCC1: "EXPTBL",
    0xFD9F: "el gancho H.TIMI", 0xFDA0: "a donde salta H.TIMI", 0xFFE7: "copia de R#8", 0xFFE8: "copia de R#9",
    0x6000: "el registro del mapper para 0x4000", 0x7000: "el registro del mapper para 0x8000", 0x0006: "los puertos del VDP, segun la BIOS", 0x0007: "el puerto de escritura del VDP",
}

BIOS = {0x0024: "ENASLT", 0x003B: "INITIO: el PSG, como nuevo", 0x0047: "WRTVDP", 0x005C: "LDIRVM", 0x005F: "CHGMOD", 0x0093: "WRTPSG", 0x0096: "RDPSG", 0x00A5: "LPTOUT", 0x0138: "RSLREG",
        0x0141: "SNSMAT", 0x015F: "EXTROM", 0x016B: "BIGFIL", 0x016E: "NSETRD", 0x0171: "NSTWRT", 0xF080: "pone el banco A en 0x8000", 0xF090: "a la VRAM", 0xF093: "de la VRAM", 0xF096: "al VDP", 0xF099: "a la paleta",
        0xF09C: "lee el estado", 0xC034: "la rutina de cada interrupcion", 0xC02E: "el gancho de la BIOS"}

# La ficha de cada canal de la musica (IX = C118 + 20 x canal)
MUSICA_IX = {0: "fase del volumen; bit 7, canal parado", 1: "por donde va", 2: "por donde va, alto", 3: "donde empieza la voz", 4: "donde empieza la voz, alto", 5: "cuadros que quedan de nota", 6: "cuadros que quedan, alto",
             7: "cuadros hasta el paso de volumen", 8: "volumen de salida", 9: "volumen de arriba", 10: "cuadros por paso al subir", 11: "cuadros por paso al bajar", 12: "volumen que se mantiene", 13: "cuadros por paso al apagarse",
             14: "cuadros antes del final en que se apaga", 15: "el volumen de ahora", 16: "la octava", 17: "la longitud de nota", 18: "el periodo", 19: "el periodo, alto"}
# Cada sitio de efecto de sonido, diez bytes
EFECTO_IX = {0: "0 libre, 1 sonando, 2 recien puesto", 1: "mezclador", 2: "por donde va", 3: "por donde va, alto", 4: "a donde vuelve", 5: "a donde vuelve, alto", 6: "cuadros que quedan del paso", 7: "registros de arranque",
             8: "registros de arranque, alto", 10: "el sitio siguiente"}
JUGADA_IX = {0: "enlace con la siguiente", 1: "enlace, alto", 2: "origen", 3: "destino", 4: "lo comido y las marcas", 5: "la nota", 9: "la direccion de la clavada", -0x4B: "lo que hay en esa casilla", -0x5A: "lo que vale esa pieza",
             0x44: "direccion de la clavada", 0x3A: "casilla de la clavada"}
TIPO_IY = {-0x60: "cuantas direcciones tiene", -0x67: "donde empiezan", -0x7F: "cuanto suma esa direccion", -0x5A: "lo que vale esa pieza", -0x4B: "lo que hay en esa casilla"}
FICHA_IX, FICHA_IY, BITS_IX = {}, {}, {}
RANGOS = [("b00", 0x5120, 0x56E0, JUGADA_IX, TIPO_IY), ("b01", 0x8000, 0x8E52, JUGADA_IX, TIPO_IY), ("b00", 0x7576, 0x76FC, EFECTO_IX, None), ("b07", 0x7A4C, 0x7E8E, MUSICA_IX, None)]
# Que se le pasa a cada rutina: registro y como se dice. %d un byte; con dos %, alto y bajo.
PARAMS = {
    "pon_sprite": [("a", "sprite %d"), ("b", "dibujo %d"), ("de", "Y, X = %d, %d"), ("c", "color %d")],
    "pinta_dibujo": [("de", "el dibujo 0x%02X%02X"), ("hl", "a la VRAM 0x%02X%02X")], "divide": [("e", "entre %d")], "multiplica_corta": [("e", "por %d")],
    "musica": [("a", "la cancion %d")], "espera_boton": [("a", "%d x 256 cuadros")], "saca_imagen": [("a", "la imagen %d")], "recorta": [("a", "tope %d")],
    "pinta_de_ram": [("de", "desde 0x%02X%02X"), ("hl", "a la VRAM 0x%02X%02X")], "pinta_de_rom": [("de", "el dibujo 0x%02X%02X")], "musica_arranca": [],
}
PARAMS_BIOS = {0x0093: [("a", "registro %d"), ("e", "valor %d")], 0x0096: [("a", "registro %d")], 0x0141: [("a", "fila %d del teclado")],
               0x005C: [("hl", "desde 0x%02X%02X"), ("de", "a la VRAM 0x%02X%02X"), ("bc", "0x%02X%02X bytes")],
               0x016B: [("hl", "desde la VRAM 0x%02X%02X"), ("bc", "0x%02X%02X bytes"), ("a", "con 0x%02X")],
               0x0171: [("hl", "la VRAM 0x%02X%02X")], 0x0047: [("c", "R#%d"), ("b", "valor 0x%02X")], 0x005F: [("a", "SCREEN %d")]}
SUBROM = {0x013D: "SETPAG", 0x0149: "GETPLT", 0x014D: "SETPLT"}

# Secuencias que se repiten igual y hacen siempre lo mismo
MODISMOS = [
    [(r"push ix", "guarda los registros"), (r"push hl", ""), (r"push de", ""), (r"push bc", ""), (r"push af", "")],
    [(r"pop af", "y los devuelve"), (r"pop bc", ""), (r"pop de", ""), (r"pop hl", ""), (r"pop ix", "")],
    [(r"push af", "guarda los registros"), (r"push bc", ""), (r"push de", "")], [(r"pop de", "y los devuelve"), (r"pop bc", ""), (r"pop af", "")],
    [(r"add a,l", "suma A a HL"), (r"ld l,a", ""), (r"jr nc.*", "sin acarreo"), (r"inc h", "con el")],
    [(r"add a,a", ""), (r"add a,a", ""), (r"add a,a", ""), (r"add a,a", ""), (r"add a,a", "por 32")],
    [(r"add a,a", ""), (r"add a,a", ""), (r"add a,\w", ""), (r"add a,a", ""), (r"add a,a", "por 20")],
    [(r"add a,a", ""), (r"add a,a", ""), (r"add a,\w", ""), (r"add a,a", "por 10")],
    [(r"add a,a", ""), (r"add a,a", "por 4")], [(r"add a,a", "dos bytes por entrada")],
    [(r"add hl,hl", ""), (r"add hl,hl", ""), (r"add hl,hl", ""), (r"add hl,hl", "por 16")], [(r"add hl,hl", ""), (r"add hl,hl", ""), (r"add hl,hl", "por 8")],
    [(r"e?x? ?ex de,hl", "")], [(r"ld e,\(hl\)", "la direccion de la tabla"), (r"inc hl", ""), (r"ld d,\(hl\)", "")],
    [(r"ld a,\(hl\)", "la direccion de la tabla"), (r"inc hl", ""), (r"ld h,\(hl\)", ""), (r"ld l,a", "")],
    [(r"rlca", ""), (r"rlca", ""), (r"rlca", ""), (r"rlca", "al nibble alto")], [(r"rlca", ""), (r"rlca", ""), (r"rlca", "por 8")],
    [(r"xor 080h", "cambia de bando")], [(r"and 007h", "solo la pieza, sin color ni marcas")], [(r"and 00fh", "el nibble bajo")], [(r"and 0f0h", "el nibble alto")],
    [(r"cp 0ffh", "0FFh?")], [(r"dec bc", ""), (r"ld a,b", ""), (r"or c", "BC es cero?")], [(r"dec hl", ""), (r"ld a,h", ""), (r"or l", "HL es cero?")],
    [(r"add ix,de", "el sitio siguiente")], [(r"ldir", "los copia")], [(r"djnz \$-\d+", "otra vuelta")], [(r"bit 7,a", "bit 7: negra?")], [(r"bit 6,a", "bit 6: casilla oscura?")],
    [(r"or a", "cero?"), (r"(?:jr|jp|ret|call) n?z.*", "")], [(r"and a", "cero?"), (r"(?:jr|jp|ret|call) n?z.*", "")], [(r"neg", "cambia el signo")], [(r"srl a", "la mitad")],
    [(r"xor \(hl\)", "bit 7: distinto color?")], [(r"ld a,0ffh", "0FFh: ninguno")], [(r"cpl", "le da la vuelta a los bits")],
]
