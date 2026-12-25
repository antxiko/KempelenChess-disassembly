# The game

![the title](imagenes/gif_portada.gif)

Chess against the computer, against another person, or just to watch it play itself.

## Starting

![the menu](imagenes/gif_menu.gif)

The space bar takes you to the menu, which is `menu`, 0x60B3.

- The first three lines are **the board**: choosing one starts the game. All three are in [THE BOARDS](THE-BOARDS.html).
- The fourth picks **who you play**: the computer or another person.
- The fifth, **the level**, from 1 to 7.

You start with white. If you touch nothing, the computer plays itself for a minute:

![the demonstration](imagenes/gif_demostracion.gif)

## Controls

| | Keyboard | Joystick |
|---|---|---|
| Move the cursor | cursor keys | stick |
| Choose piece and destination | space | button A |
| Take back | DEL | button B |
| Menu during the game | SELECT | — |
| Ask for a hint | HOME | — |
| Move now! | ESC, while it thinks | — |
| Give up the game | STOP | — |

## Help

**Ask for a hint.** Two frames show you the move the computer expected from you:

![hint](imagenes/gif_consejo.gif)

**Take back.** It removes its move and yours. From then on the record carries the word "false".

![take back](imagenes/gif_deshacer.gif)

**Watch it think.** It keeps pointing at the best move so far:

![thinking](imagenes/gif_pensando.gif)

## The menu during the game

![the menu during the game](imagenes/gif_menu_de_la_partida.gif)

It opens with SELECT. From top to bottom:

**1. Another game.**

**2. Replay it** from the start. You can stop it wherever you like and carry on playing from there:

![replay](imagenes/gif_repetir.gif)

**3. The record**, with the moves and the clocks. F5 prints it:

![the record](imagenes/gif_registro.gif)

**4. Let the computer move for you:**

![the computer moves](imagenes/gif_mueve_el_ordenador.gif)

**5. Swap sides:**

![swap sides](imagenes/gif_cambiar_de_lado.gif)

**6. Resign.**

You cannot save, set up a position or solve problems.

## The rules

It knows those of chess. We checked it on 161 positions: it allows every legal move, and only those.

**Castling.** Move the king two squares:

![castling](imagenes/gif_enroque.gif)

**Capturing en passant:**

![en passant](imagenes/gif_al_paso.gif)

**Promotion.** You always get a queen, there is no choice:

![promotion](imagenes/gif_corona.gif)

**Check.** The background flashes in colours:

![check](imagenes/gif_jaque.gif)

**Stalemate.** It is a draw:

![stalemate](imagenes/gif_ahogado.gif)

**Illegal move.** A warning sounds and you choose again:

![illegal](imagenes/gif_jugada_ilegal.gif)

### What it does not know

It knows **no other draw**: not repeating the position three times, nor the 50 moves, nor being left king against king. In those cases the game goes on for ever.
