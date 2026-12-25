# Secrets and bugs

Checked in the program and by running it.

## The hidden sound test

![the sound test](imagenes/gif_prueba_de_sonido.gif)

Hold **UP** when the title is about to appear. The tunes come up one by one, with their names. The button goes to the next.

![QUEEN'S TALK](imagenes/pantalla_prueba_sonido.png)

One goes by **without a sound**: "SECOND DREAM". It points to the same tune as the one before.

## The fifteen-hour level

The menu stops at 7. But there are **three more** in the program: 8, 9 and **LEVEL MAXIMUM**.

We set the last one by hand, in memory. It thought for **15 hours and 11 minutes** about a single move. The same one level 1 makes in five seconds.

## It forgets its best move

Each time it thinks again, it puts its best move first. **If it was already first, it loses it**, and never looks at it again. This is `mejor_delante`, 0x89F1.

Nearly always it makes no difference. But if time runs out right then, it does something silly: in a test position, it **gave away the queen**. With the bug fixed, it does not.

## The wrong piece explodes

On the Battle board, the table of explosions is read wrongly. You capture one piece and see another explode. This is how it should have been:

![what it should be](imagenes/dibujos_battle_explosion_tabla_en.png)

## After 200 moves, DEL breaks it

Past 200 moves, the record starts writing over itself. If you take back a move then, the pieces **go back to the starting position**.

## A colour that changes

After looking at the record, a dark grey on the board stays green.

## Misprints

"**POWN**" for "pawn", "**Septemver**", "councellor" and "programed".

## What was left inside

- **Seventeen drawings that never appear**:

![the unused drawings](imagenes/dibujos_sin_uso.png)

- An **open hand**, among the icons.
- The code to follow a **book of openings** that is not there.
- A second cartridge header in the middle of the program: the menus used to be a separate program.
