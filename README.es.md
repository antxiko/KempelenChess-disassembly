# Kempelen Chess - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Kempelen Chess** (Andromeda Software / Pony Canyon, 1988) para MSX, un cartucho MSX2 de 128 KB.

- **100 %** del binario explicado: 19.256 bytes de código y 111.816 de datos con nombre; ni un byte sin asignar.
- **56,8 %** de las instrucciones comentadas, 1.174 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Cómo elige la jugada, cuánto vale cada pieza y qué cambia en cada nivel: [CÓMO PIENSA](docs/es/COMO-PIENSA.md).
- Una partida ganada al nivel 7, entera: [LA PARTIDA](docs/es/LA-PARTIDA.md).
- La prueba de sonido escondida y el fallo que le hace olvidar su mejor jugada: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).

La web: <https://antxiko.github.io/KempelenChess-disassembly/es/>
(en inglés: <https://antxiko.github.io/KempelenChess-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `kempelen.rom` (sha1 `a0c486d0...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
