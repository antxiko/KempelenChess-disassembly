# Kempelen Chess - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Kempelen Chess** (Andromeda Software / Pony Canyon, 1988) for the MSX, a 128 KB MSX2 cartridge.

- **100 %** of the binary explained: 19,256 bytes of code and 111,816 of named data; not one byte unassigned.
- **56.8 %** of the instructions commented, 1,174 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- How it picks a move, what each piece is worth and what each level changes: [HOW IT THINKS](docs/HOW-IT-THINKS.md).
- A game won against level 7, whole: [THE GAME PLAYED](docs/THE-GAME-PLAYED.md).
- The hidden sound test and the bug that makes it forget its best move: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).

The site: <https://antxiko.github.io/KempelenChess-disassembly/>
(in Spanish: <https://antxiko.github.io/KempelenChess-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `kempelen.rom` (sha1 `a0c486d0...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
