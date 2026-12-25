# How it thinks

## Step by step

It is run by `busca`, 0x848C.

1. It writes down all its possible moves and gives each one a mark.
2. It starts with the best one. It imagines your answer, then its own, and so on a few moves ahead.
3. **It does not look at everything.** Of those with worse marks it only looks at the ones that capture something or give check.
4. When it finishes, it starts again looking one move further.
5. When time runs out, it plays the best it has.

## What each piece is worth

Counted in pawns:

| Pawn | Knight | Bishop | Rook | Queen |
|---|---|---|---|---|
| 1 | 3 | 3½ | 5 | 9 |

## What else it likes

- **The centre.** It adds points for each square it attacks, more the nearer to the middle:

[![what each square is worth](imagenes/tabla_casillas_en_peq.png)](imagenes/tabla_casillas_en.png)

- **Castling.** And it dislikes moving the king without castling.
- **Bringing out knights and bishops** early, and leaving the queen and rooks for later.
- **Pushing the two centre pawns.**
- **Attacking near your king.**
- **Not leaving its pieces undefended.**

All that together never weighs more than **one pawn**. It knows nothing about doubled, isolated or nearly promoted pawns.

## The opening

It knows **one single move** by heart, the first:

- with white, it pushes the king's pawn or the queen's, on the toss of a coin;
- with black, it answers with its own on the same side.

From there on, it thinks.

## Does it use chance?

Hardly at all: only if two moves tie. In 60 test positions, chance did not change a single move.

## The levels

**They all know the same. Only the time changes.** Measured over seven games:

| Level | Thinks for | Moves it looks ahead |
|---|---|---|
| 1 | 5 seconds | none, really |
| 2 | 18 seconds | 2 to 4 |
| 3 | 30 seconds | 2 to 4 |
| 4 | 1 minute | 2 to 4 |
| 5 | 2 minutes | nearly always 4 |
| 6 | 2 minutes 40 seconds | 4 to 6 |
| 7 | 18 minutes | 5 to 7 |

Its moves and yours are both counted.

**Level 1 never gets to think.** Its time runs out before it has finished looking at the first move, so it plays the one that looks best at a glance.

## What it does badly

**It cannot finish you off.** With a queen, with a rook or even with two rooks against your lone king, level 2 goes round in circles and never gets to mate. And since it does not know about repetition, it never ends.

If you are losing badly, hold on: sometimes it leaves your king stalemated, and that is a draw.
