# Under the hood

## Rebuilding the ROM

The image is not distributed. With yours in the root as `kempelen.rom` (131,072 bytes, sha1 `a0c486d0f25a3dc586717d5d3e1f5a46d36735fc`):

    make comprueba    # the sha256 of the dump
    make              # the listing, the byte for byte rebuild and the checks
    make test         # the tests (the ones on the game need gcc and the ROM of an MSX2)
    make web          # the pages, with Jekyll

## The figures

| | |
|---|---|
| bytes | 131,072 |
| of them, code | 19,256 |
| and data, with a name | 111,816 |
| unidentified bytes | 0 |
| instructions | 9,636 |
| commented instructions | 5,473 (56.8%) |
| routines and labels | 1,174 |

The part that thinks takes only **3,754 bytes**. **44 screens compared** with the cartridge running, 0 bytes differ. Everything is measured on our emulator, not on a real MSX.

## A doubtful byte

The dump going round **may be missing one bit**. Byte 0x2E21 is 72, and F2 would make sense. That is why the computer, playing black, gives no value to fourteen squares at the back.

- MAME [has it marked](https://github.com/mamedev/mame/blob/master/hash/msx2_cart.xml) as a bad dump, without saying why.
- Everything else we looked at is sound.
- With the bit changed, the game makes a different move in 6 out of 100 positions.

**We do not know whether the fault is in the cartridge or in the copy.** Another cartridge would have to be read. We changed nothing.

## Who made it

The cartridge says: **Andromeda Software**, 1987, and **Pony Canyon**, 1988. In the record: "logic by **attila kovacs**, made by **sch** and **kadocsa**". We have not found who the last two are.

According to the [Chess Programming Wiki](https://chessprogramming.org/Kempelen), Kempelen is a program by Attila Kovács for the Commodore 64, the Commodore 128 and the Atari ST, and it played in several world championships. It also says that in [Amsterdam](https://chessprogramming.org/WMCCC_1985) it ran on a Commodore 128, not on the C64 the game tells of.

According to [Generation MSX](https://www.generation-msx.nl/software/andromeda-software/kempelen-chess/release/1106/), it came out in Japan in December 1988, at 5,500 yen.

## The other copy

There is a French translation by an amateur, "Django". It only changes the texts and three letters.
