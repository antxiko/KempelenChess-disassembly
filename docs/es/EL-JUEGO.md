# El juego

![la portada](../imagenes/gif_portada.gif)

Un ajedrez para jugar contra el ordenador, contra otra persona, o para mirar cómo juega solo.

## Empezar

![el menú](../imagenes/gif_menu.gif)

Con el espacio llegas al menú, el de `menu`, 0x60B3.

- Las tres primeras líneas son **el tablero**: elegir una empieza la partida. Los tres están en [LOS TABLEROS](LOS-TABLEROS.html).
- La cuarta elige **contra quién**: el ordenador u otra persona.
- La quinta, **el nivel**, del 1 al 7.

Al empezar llevas las blancas. Si no tocas nada, el ordenador juega solo un minuto:

![la demostración](../imagenes/gif_demostracion.gif)

## Controles

| | Teclado | Mando |
|---|---|---|
| Mover el cursor | cursores | palanca |
| Elegir pieza y destino | espacio | botón A |
| Deshacer | DEL | botón B |
| Menú de la partida | SELECT | — |
| Pedir un consejo | HOME | — |
| ¡Mueve ya! | ESC, mientras piensa | — |
| Abandonar | STOP | — |

## Ayudas

**Pedir un consejo.** Dos marcos te enseñan la jugada que el ordenador esperaba de ti:

![consejo](../imagenes/gif_consejo.gif)

**Deshacer.** Quita su jugada y la tuya. Desde entonces el registro lleva la palabra «false» («falsa»).

![deshacer](../imagenes/gif_deshacer.gif)

**Verlo pensar.** Va señalando la mejor jugada que lleva:

![pensando](../imagenes/gif_pensando.gif)

## El menú de la partida

![el menú de la partida](../imagenes/gif_menu_de_la_partida.gif)

Se abre con SELECT. De arriba abajo:

**1. Otra partida.**

**2. Repetirla** desde el principio. Puedes pararla donde quieras y seguir jugando desde ahí:

![repetir](../imagenes/gif_repetir.gif)

**3. El registro**, con las jugadas y los relojes. Con F5 sale por la impresora:

![el registro](../imagenes/gif_registro.gif)

**4. Que el ordenador mueva por ti:**

![mueve el ordenador](../imagenes/gif_mueve_el_ordenador.gif)

**5. Cambiar de lado:**

![cambiar de lado](../imagenes/gif_cambiar_de_lado.gif)

**6. Rendirse.**

No se puede guardar, ni poner una posición, ni resolver problemas.

## Las reglas

Conoce las del ajedrez. Lo hemos comprobado en 161 posiciones: deja hacer todas las jugadas legales, y solo esas.

**Enroque.** Mueve el rey dos casillas:

![enroque](../imagenes/gif_enroque.gif)

**Comer al paso:**

![al paso](../imagenes/gif_al_paso.gif)

**Coronar.** Siempre sale una dama, no se puede elegir:

![coronar](../imagenes/gif_corona.gif)

**Jaque.** El fondo parpadea de colores:

![jaque](../imagenes/gif_jaque.gif)

**Rey ahogado.** Son tablas:

![ahogado](../imagenes/gif_ahogado.gif)

**Jugada ilegal.** Suena un aviso y vuelves a elegir:

![ilegal](../imagenes/gif_jugada_ilegal.gif)

### Lo que no sabe

Las demás tablas **no las conoce**: ni repetir tres veces la posición, ni los 50 movimientos, ni quedarse rey contra rey. En esos casos la partida sigue para siempre.
