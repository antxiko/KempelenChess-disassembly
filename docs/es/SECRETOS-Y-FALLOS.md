# Secretos y fallos

Comprobados en el programa y ejecutándolo.

## La prueba de sonido escondida

![la prueba de sonido](../imagenes/gif_prueba_de_sonido.gif)

Mantén apretado **ARRIBA** cuando vaya a salir la portada. Aparecen las músicas, una a una, con su nombre. El botón pasa a la siguiente.

![QUEEN'S TALK](../imagenes/pantalla_prueba_sonido.png)

Una pasa **sin sonar**: «SECOND DREAM». Apunta a la misma música que la anterior.

## El nivel de quince horas

El menú llega al 7. Pero en el programa hay **tres más**: el 8, el 9 y **LEVEL MAXIMUM**.

Hemos puesto el último a mano, en la memoria. Pensó **15 horas y 11 minutos** para una sola jugada. La misma que hace el nivel 1 en cinco segundos.

## Olvida su mejor jugada

Cada vez que vuelve a pensar, pone delante su mejor jugada. **Si ya estaba delante, la pierde**, y no la mira más. Lo hace `mejor_delante`, 0x89F1.

Casi siempre da igual. Pero si se le acaba el tiempo en ese momento, hace un disparate: en una posición de prueba, **regaló la dama**. Con el fallo arreglado, no.

## Explota otra pieza

En el tablero Battle, la tabla de las explosiones se lee mal. Comes una pieza y se ve explotar otra. Así tenía que ser:

![lo que tocaba](../imagenes/dibujos_battle_explosion_tabla.png)

## Tras 200 jugadas, DEL lo estropea

Al pasar de 200 jugadas, el registro empieza a escribirse encima de sí mismo. Si entonces deshaces, las piezas **vuelven a la posición inicial**.

## Un color que cambia

Después de mirar el registro, un gris oscuro del tablero se queda verde.

## Erratas

«**POWN**» por «pawn» (peón), «**Septemver**», «councellor» y «programed».

## Lo que quedó dentro

- **Diecisiete dibujos que no salen nunca**:

![los dibujos sin uso](../imagenes/dibujos_sin_uso.png)

- Una **mano abierta**, entre los iconos.
- El código para seguir un **libro de aperturas** que no está.
- Una segunda cabecera de cartucho en mitad del programa: los menús fueron antes un programa aparte.
