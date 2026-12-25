# Por dentro

## Rehacer la ROM

La imagen no se distribuye. Con la tuya en la raíz como `kempelen.rom` (131.072 bytes, sha1 `a0c486d0f25a3dc586717d5d3e1f5a46d36735fc`):

    make comprueba    # el sha256 del volcado
    make              # el listado, el reensamblado byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y la ROM de un MSX2)
    make web          # las páginas, con Jekyll

## Las cifras

| | |
|---|---|
| bytes | 131.072 |
| de ellos, código | 19.256 |
| y datos, con nombre | 111.816 |
| bytes sin identificar | 0 |
| instrucciones | 9.636 |
| instrucciones comentadas | 5.473 (56,8 %) |
| rutinas y etiquetas | 1.174 |

La parte que piensa ocupa solo **3.754 bytes**. **44 pantallas comparadas** con el cartucho en marcha, 0 bytes distintos. Todo está medido en nuestro emulador, no en un MSX de verdad.

## Un byte dudoso

Al volcado que circula **puede faltarle un bit**. El byte 0x2E21 vale 72, y lo lógico sería F2. Por eso el ordenador, con negras, no valora catorce casillas del fondo.

- MAME [lo tiene marcado](https://github.com/mamedev/mame/blob/master/hash/msx2_cart.xml) como volcado malo, sin decir por qué.
- Todo lo demás que hemos mirado está sano.
- Con el bit cambiado, el juego hace otra jugada en 6 de cada 100 posiciones.

**No sabemos si el fallo es del cartucho o de la copia.** Haría falta leer otro cartucho. No hemos cambiado nada.

## Quién lo hizo

El cartucho dice: **Andromeda Software**, 1987, y **Pony Canyon**, 1988. En el registro: «logic by **attila kovacs**, made by **sch** and **kadocsa**». No hemos encontrado quiénes son estos dos últimos.

Según [Chess Programming Wiki](https://chessprogramming.org/Kempelen), Kempelen es un programa de Attila Kovács para el Commodore 64, el Commodore 128 y el Atari ST, y jugó varios campeonatos del mundo. Dice también que en [Ámsterdam](https://chessprogramming.org/WMCCC_1985) corría en un Commodore 128, no en el C64 que cuenta el juego.

Según [Generation MSX](https://www.generation-msx.nl/software/andromeda-software/kempelen-chess/release/1106/), salió en Japón en diciembre de 1988, a 5.500 yenes.

## La otra copia

Hay una traducción al francés, de un aficionado, «Django». Solo cambia los textos y tres letras.
