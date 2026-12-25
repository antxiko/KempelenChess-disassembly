; ==========================================================================
; Kempelen Chess - Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 16 KB) - banco 7
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS imagen_0_cola: El final de la imagen 0 (la mitad izquierda de la
;   portada), que empieza en el banco 6
;   0x4000..0x4344  (836 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 7: en 0x4000 mientras no se juega. La presentacion, los menus, las escenas del mate, la historia y la musica =====
; ----------------------------------------------------------------------
DATA_imagen_0_cola:
	defb 082h,0aah,0bah,002h,0bbh,081h,0cch,002h,099h,085h,011h,0b3h,03bh,013h,011h,002h	; 4000  ................
	defb 033h,002h,0b9h,081h,099h,004h,0b9h,082h,0aah,0abh,002h,0bbh,082h,0abh,0aah,006h	; 4010  3...............
	defb 0cch,083h,0bah,0bbh,0aah,002h,011h,00bh,033h,085h,034h,033h,034h,044h,034h,002h	; 4020  ........3.434D4.
	defb 033h,081h,032h,002h,036h,084h,034h,036h,034h,036h,003h,034h,009h,033h,084h,037h	; 4030  3.2.6.4646.4.3.7
	defb 034h,074h,024h,002h,032h,082h,042h,052h,002h,042h,082h,032h,021h,002h,032h,083h	; 4040  4t$.2.BR.B.2!.2.
	defb 043h,033h,023h,005h,021h,002h,012h,089h,013h,014h,023h,022h,012h,022h,021h,011h	; 4050  C3#.!.....#"."!.
	defb 012h,002h,024h,084h,032h,021h,013h,023h,003h,032h,083h,031h,022h,023h,003h,013h	; 4060  ..$.2!.#.2.1"#..
	defb 002h,023h,00dh,033h,003h,032h,019h,022h,003h,023h,002h,032h,081h,033h,002h,023h	; 4070  .#.3.2.".#.2.3.#
	defb 003h,032h,003h,022h,003h,021h,00ch,011h,003h,012h,00fh,022h,081h,0aah,002h,0bbh	; 4080  .2.".!....."....
	defb 081h,0cch,002h,099h,084h,011h,019h,0b3h,03bh,003h,011h,007h,0bbh,081h,0aah,003h	; 4090  ................
	defb 0bbh,081h,0bch,002h,0cch,081h,0cah,005h,0abh,082h,0bbh,0aah,002h,011h,00ah,033h	; 40a0  ...............3
	defb 082h,035h,034h,002h,044h,081h,043h,003h,044h,082h,062h,026h,002h,042h,002h,026h	; 40b0  .54.D.C.D.b&.B.&
	defb 083h,042h,022h,021h,004h,022h,002h,032h,005h,033h,083h,077h,073h,074h,003h,044h	; 40c0  .B"!.".2.3.wst.D
	defb 083h,023h,011h,022h,002h,032h,081h,033h,002h,023h,081h,022h,002h,032h,082h,031h	; 40d0  .#.".2.3.#.".2.1
	defb 033h,003h,041h,081h,042h,003h,022h,003h,011h,083h,012h,024h,042h,002h,021h,087h	; 40e0  3.A.B."....$B.!.
	defb 013h,032h,021h,022h,013h,023h,032h,006h,033h,003h,032h,006h,033h,003h,032h,01ah	; 40f0  .2!".#2.3.2.3.2.
	defb 022h,003h,023h,082h,032h,033h,002h,023h,003h,032h,005h,022h,002h,021h,00ah,011h	; 4100  ".#.23.#.2.".!..
	defb 003h,012h,017h,022h,083h,0aah,0bbh,0cch,004h,099h,085h,011h,033h,0b3h,01ah,011h	; 4110  ..."........3...
	defb 002h,0bbh,081h,099h,002h,0bbh,083h,099h,0bbh,0aah,003h,0bbh,002h,0cah,081h,0abh	; 4120  ................
	defb 007h,0bbh,081h,0aah,002h,011h,009h,033h,084h,034h,055h,044h,042h,003h,044h,088h	; 4130  .......3.4UDB.D.
	defb 046h,022h,062h,026h,062h,063h,024h,044h,002h,042h,082h,032h,033h,002h,023h,002h	; 4140  F"b&bc$D.B.23.#.
	defb 022h,084h,012h,032h,031h,032h,003h,033h,088h,077h,074h,044h,047h,074h,077h,013h	; 4150  "..212.3.wtDGtw.
	defb 021h,004h,022h,082h,032h,033h,002h,032h,002h,023h,002h,012h,002h,011h,081h,021h	; 4160  !.".23.2.#.....!
	defb 002h,011h,08dh,013h,012h,032h,022h,044h,021h,013h,032h,022h,011h,023h,033h,023h	; 4170  .....2"D!.2".#3#
	defb 005h,033h,006h,022h,003h,032h,01bh,022h,002h,023h,081h,032h,002h,033h,081h,023h	; 4180  .3.".2.".#.2.3.#
	defb 003h,032h,004h,022h,004h,021h,008h,011h,004h,012h,009h,022h,003h,021h,003h,022h	; 4190  .2.".!.....".!."
	defb 081h,012h,009h,022h,003h,023h,081h,022h,002h,0aah,082h,0cbh,09ch,003h,099h,081h	; 41a0  ...".#."........
	defb 011h,002h,033h,082h,0a3h,011h,002h,0bbh,081h,099h,002h,0bbh,083h,099h,0bah,0aah	; 41b0  ..3.............
	defb 00ch,0bbh,002h,0aah,002h,011h,009h,033h,083h,055h,044h,052h,002h,045h,088h,044h	; 41c0  .......3.UDR.E.D
	defb 066h,022h,024h,044h,033h,042h,032h,002h,024h,003h,042h,084h,024h,032h,024h,023h	; 41d0  f"$D3B2.$.B.$2$#
	defb 004h,022h,085h,021h,012h,011h,021h,037h,002h,075h,002h,077h,083h,047h,073h,011h	; 41e0  .".!..!7.u.w.Gs.
	defb 006h,022h,082h,032h,023h,002h,022h,082h,032h,023h,002h,022h,082h,012h,021h,003h	; 41f0  .".2#.".2#."..!.
	defb 013h,086h,031h,022h,042h,023h,032h,023h,007h,033h,002h,032h,021h,022h,002h,023h	; 4200  ..1"B#2#.3.2!".#
	defb 002h,033h,003h,032h,004h,022h,003h,021h,00ah,011h,002h,012h,002h,022h,007h,021h	; 4210  .3.2.".!.....".!
	defb 002h,011h,004h,012h,005h,022h,004h,021h,003h,012h,082h,013h,023h,006h,033h,081h	; 4220  .....".!....#.3.
	defb 022h,002h,0aah,082h,0bbh,0cch,003h,099h,081h,013h,002h,033h,082h,0a3h,01ah,006h	; 4230  "..........3....
	defb 09bh,002h,0aah,003h,0bbh,081h,0bch,004h,0cch,081h,0ach,003h,0bbh,002h,0aah,002h	; 4240  ................
	defb 011h,009h,033h,08dh,034h,053h,045h,024h,055h,046h,062h,022h,042h,032h,044h,022h	; 4250  ..3.4SE$UFb"B2D"
	defb 042h,009h,022h,085h,023h,022h,032h,012h,021h,003h,011h,081h,037h,003h,075h,085h	; 4260  B.".#"2.!...7.u.
	defb 047h,074h,047h,013h,021h,003h,022h,081h,021h,002h,023h,085h,033h,032h,022h,033h	; 4270  GtG.!.".!.#.32"3
	defb 021h,003h,022h,081h,013h,003h,022h,081h,023h,002h,022h,083h,032h,023h,032h,004h	; 4280  !."...".#.".2#2.
	defb 033h,002h,032h,019h,022h,005h,023h,006h,032h,004h,022h,003h,021h,012h,011h,008h	; 4290  3.2.".#.2.".!...
	defb 012h,009h,022h,002h,012h,003h,022h,003h,023h,006h,033h,003h,032h,003h,022h,002h	; 42a0  .."...".#.3.2.".
	defb 0aah,082h,0bbh,0cch,003h,099h,002h,033h,002h,011h,082h,0a3h,0b9h,002h,0bbh,003h	; 42b0  .......3........
	defb 0b9h,002h,0aah,002h,0bbh,083h,0bch,0cch,0cah,002h,0abh,083h,0cbh,0cch,0ach,002h	; 42c0  ................
	defb 0bbh,002h,0aah,002h,011h,007h,033h,091h,043h,053h,043h,045h,055h,056h,066h,063h	; 42d0  ......3.CSCEUVfc
	defb 022h,033h,046h,011h,033h,011h,034h,011h,012h,002h,011h,081h,031h,005h,022h,082h	; 42e0  "3F.3.4.....1.".
	defb 023h,022h,002h,012h,082h,023h,015h,002h,044h,089h,073h,077h,075h,057h,075h,037h	; 42f0  #"...#..D.swuWu7
	defb 031h,011h,023h,002h,033h,002h,032h,002h,023h,002h,032h,003h,022h,082h,023h,033h	; 4300  1.#.3.2.#.2.".#3
	defb 002h,023h,081h,032h,003h,033h,083h,022h,023h,032h,002h,033h,002h,032h,011h,022h	; 4310  .#.2.3."#2.3.2."
	defb 006h,023h,005h,032h,008h,022h,004h,021h,00bh,011h,007h,012h,014h,022h,005h,023h	; 4320  .#.2.".!.....".#
	defb 005h,033h,003h,032h,00ah,022h,002h,0aah,082h,0bbh,0cch,003h,099h,002h,033h,081h	; 4330  .3.2."........3.
	defb 011h,002h,033h,000h	; 4340

; ----------------------------------------------------------------------
; DATOS imagen_10: La mitad derecha de la portada, comprimida
;   0x4344..0x5289  (3909 bytes)
DATA_imagen_10:
	defb 082h,00bh,09bh,002h,0bbh,082h,01bh,09bh,002h,0aah,002h,0bbh,002h,0cch,081h,0aah	; 4344  ................
	defb 003h,0bbh,002h,0cch,082h,0aah,0bbh,002h,0aah,002h,011h,007h,033h,081h,055h,002h	; 4354  ............3.U.
	defb 043h,002h,053h,084h,063h,044h,073h,034h,002h,044h,08ch,024h,014h,033h,031h,013h	; 4364  C.S.cDs4.D.$.31.
	defb 021h,011h,012h,022h,046h,043h,044h,002h,036h,082h,066h,065h,003h,066h,089h,056h	; 4374  !.."FCD.6.fe.f.V
	defb 055h,044h,077h,073h,077h,057h,075h,073h,003h,011h,083h,013h,023h,033h,002h,032h	; 4384  UDwswWus....#3.2
	defb 084h,022h,021h,023h,033h,002h,032h,002h,023h,082h,032h,033h,004h,032h,004h,023h	; 4394  ."!#3.2.#.23.2.#
	defb 008h,022h,007h,023h,005h,032h,00ah,023h,007h,021h,004h,011h,007h,012h,015h,022h	; 43a4  .".#.2.#.!....."
	defb 006h,023h,009h,033h,004h,032h,004h,022h,009h,023h,002h,033h,081h,022h,002h,0aah	; 43b4  .#.3.2.".#.3."..
	defb 082h,0bbh,0cch,003h,099h,003h,011h,082h,033h,011h,006h,0b9h,002h,0aah,002h,0bbh	; 43c4  ........3.......
	defb 081h,0cbh,002h,0cch,082h,0bah,0bbh,002h,0cch,083h,0cah,0aah,0bbh,002h,0aah,002h	; 43d4  ................
	defb 011h,00dh,033h,088h,043h,035h,044h,043h,024h,044h,046h,031h,003h,014h,082h,013h	; 43e4  ..3.C5DC$DF1....
	defb 063h,006h,066h,083h,055h,043h,032h,003h,062h,084h,067h,045h,077h,035h,002h,037h	; 43f4  c.f.UC2.b.gEw5.7
	defb 084h,077h,033h,011h,013h,002h,031h,088h,012h,021h,023h,013h,012h,031h,021h,022h	; 4404  .w3...1..!#..1!"
	defb 003h,033h,002h,032h,003h,022h,082h,021h,022h,003h,023h,081h,022h,008h,032h,081h	; 4414  .3.2.".!".#.".2.
	defb 022h,00bh,032h,004h,021h,004h,011h,007h,012h,015h,022h,006h,023h,00ah,033h,006h	; 4424  ".2.!.....".#.3.
	defb 032h,005h,022h,081h,033h,013h,032h,085h,042h,022h,0aah,0bbh,0cch,005h,099h,002h	; 4434  2.".3.2.B"......
	defb 033h,081h,011h,002h,0bbh,004h,099h,002h,0aah,002h,0bbh,081h,0abh,002h,0cah,085h	; 4444  3...............
	defb 0abh,0bbh,0cbh,0cah,0abh,002h,0bbh,002h,0aah,002h,011h,00eh,033h,084h,055h,022h	; 4454  ............3.U"
	defb 025h,013h,002h,044h,003h,066h,084h,032h,022h,053h,056h,005h,066h,088h,055h,033h	; 4464  %..D.f.2"SV.f.U3
	defb 022h,015h,031h,014h,022h,057h,002h,055h,084h,033h,077h,073h,033h,002h,012h,081h	; 4474  ".1."W.U.3ws3...
	defb 013h,002h,012h,082h,022h,012h,004h,022h,002h,012h,088h,011h,032h,022h,032h,021h	; 4484  ....".."....2"2!
	defb 011h,012h,021h,002h,022h,081h,032h,003h,033h,081h,023h,030h,022h,004h,032h,013h	; 4494  ..!.".2.3.#0".2.
	defb 022h,00ah,023h,002h,022h,010h,023h,003h,033h,084h,022h,0aah,0bbh,0cch,004h,099h	; 44a4  ".#.".#.3.".....
	defb 084h,0a1h,03ah,033h,011h,006h,0bbh,002h,0aah,005h,0bbh,002h,0bch,003h,0cch,082h	; 44b4  ..:3............
	defb 0aah,0bbh,002h,0aah,002h,011h,010h,033h,002h,023h,081h,022h,002h,032h,002h,052h	; 44c4  .......3.#.".2.R
	defb 002h,032h,086h,042h,053h,056h,064h,063h,032h,002h,042h,088h,022h,023h,033h,024h	; 44d4  .2.BSVdc2.B."#3$
	defb 012h,024h,032h,075h,002h,055h,002h,033h,002h,044h,086h,022h,032h,023h,022h,032h	; 44e4  .$2u.U.3.D."2#"2
	defb 023h,002h,032h,087h,023h,024h,022h,032h,023h,012h,021h,002h,011h,081h,012h,002h	; 44f4  #.2.#$"2#.!.....
	defb 022h,082h,042h,021h,002h,024h,081h,022h,002h,032h,081h,033h,002h,023h,020h,022h	; 4504  ".B!.$.".2.3.# "
	defb 00fh,023h,003h,022h,004h,032h,025h,033h,006h,032h,082h,031h,022h,002h,0aah,082h	; 4514  .#.".2%3.2.1"...
	defb 0bbh,0cch,004h,099h,082h,033h,0a3h,002h,011h,002h,0bbh,004h,099h,002h,0aah,002h	; 4524  .....3..........
	defb 0bbh,081h,0bch,002h,0cch,002h,0cah,083h,0cch,0bah,0abh,002h,0bbh,002h,0aah,002h	; 4534  ................
	defb 011h,019h,033h,004h,023h,007h,033h,08ch,063h,022h,021h,022h,021h,052h,055h,035h	; 4544  ..3.#.3.c"!"!RU5
	defb 033h,044h,043h,022h,002h,033h,002h,022h,082h,032h,023h,002h,022h,087h,042h,024h	; 4554  3DC".3.".2#.".B$
	defb 022h,021h,033h,011h,022h,002h,011h,084h,045h,054h,053h,011h,003h,044h,002h,033h	; 4564  "!3."...ETS..D.3
	defb 082h,023h,022h,002h,032h,081h,033h,005h,023h,015h,022h,009h,023h,012h,033h,081h	; 4574  .#".2.3.#.".#.3.
	defb 034h,007h,032h,010h,033h,005h,032h,081h,031h,007h,021h,006h,011h,081h,022h,002h	; 4584  4.2.3.2.1.!...".
	defb 0aah,082h,0bbh,0cch,003h,099h,081h,091h,002h,033h,082h,019h,011h,006h,09bh,002h	; 4594  .........3......
	defb 0aah,002h,0bbh,083h,0abh,0cah,0cbh,003h,0cch,081h,0ach,003h,0bbh,002h,0aah,002h	; 45a4  ................
	defb 011h,01fh,033h,003h,032h,003h,033h,085h,013h,031h,011h,014h,011h,002h,055h,087h	; 45b4  ..3.2.3..1....U.
	defb 044h,023h,032h,023h,044h,022h,033h,002h,022h,081h,034h,003h,022h,093h,045h,022h	; 45c4  D#2#D"3.".4.".E"
	defb 011h,033h,012h,021h,012h,011h,033h,044h,033h,023h,044h,024h,022h,042h,032h,034h	; 45d4  .3.!..3D3#D$"B24
	defb 044h,002h,033h,00bh,023h,008h,032h,007h,033h,008h,034h,004h,033h,006h,043h,002h	; 45e4  D.3.#.2.3.4.3.C.
	defb 023h,006h,032h,005h,022h,005h,032h,006h,022h,004h,032h,004h,021h,008h,011h,003h	; 45f4  #.2.".2.".2.!...
	defb 012h,005h,013h,003h,023h,087h,013h,033h,022h,0aah,0bbh,0bch,0c9h,003h,099h,081h	; 4604  ....#..3".......
	defb 011h,002h,033h,002h,099h,002h,0bbh,081h,0b9h,002h,0bbh,083h,0b9h,0bbh,0aah,004h	; 4614  ..3.............
	defb 0bbh,002h,0abh,082h,0bah,0cah,002h,0cch,082h,0bah,0bbh,002h,0aah,002h,011h,01bh	; 4624  ................
	defb 033h,002h,032h,002h,024h,083h,046h,045h,055h,002h,025h,002h,032h,003h,033h,084h	; 4634  3.2.$.FEU.%.2.3.
	defb 043h,055h,054h,044h,003h,033h,086h,042h,024h,033h,023h,022h,044h,004h,022h,086h	; 4644  CUTD.3.B$3#"D.".
	defb 055h,022h,011h,033h,011h,022h,002h,011h,081h,044h,003h,033h,081h,044h,002h,034h	; 4654  U".3."...D.3.D.4
	defb 002h,033h,003h,023h,007h,022h,007h,024h,002h,044h,006h,043h,00ch,032h,002h,022h	; 4664  .3.#.".$.D.C.2."
	defb 009h,021h,005h,031h,007h,021h,081h,011h,00bh,012h,006h,013h,004h,023h,00fh,033h	; 4674  .!.1.!.......#.3
	defb 002h,034h,082h,022h,0aah,002h,0bbh,081h,0cch,004h,099h,002h,033h,081h,031h,002h	; 4684  .4."........3.1.
	defb 099h,002h,0bbh,081h,099h,002h,0bbh,083h,099h,0bbh,0aah,003h,0bbh,005h,0bch,002h	; 4694  ................
	defb 0ach,002h,0bbh,002h,0aah,002h,011h,081h,022h,01ah,033h,002h,046h,083h,053h,066h	; 46a4  ........".3.F.Sf
	defb 047h,003h,056h,003h,055h,081h,025h,002h,032h,082h,022h,055h,002h,044h,081h,034h	; 46b4  G.V.U.%.2."U.D.4
	defb 002h,033h,086h,022h,055h,022h,033h,022h,055h,004h,022h,089h,054h,022h,011h,033h	; 46c4  .3."U"3"U.".T".3
	defb 011h,021h,011h,013h,044h,003h,033h,081h,043h,002h,034h,082h,043h,033h,003h,034h	; 46d4  .!..D.3.C.4.C3.4
	defb 003h,043h,002h,042h,003h,043h,004h,023h,081h,022h,003h,032h,009h,022h,00eh,013h	; 46e4  .C.B.C.#.".2."..
	defb 003h,023h,006h,022h,00ah,023h,00ch,033h,00ch,034h,009h,044h,002h,042h,002h,043h	; 46f4  .#.".#.3.4.D.B.C
	defb 082h,022h,0abh,002h,0bbh,082h,0bch,0c9h,003h,099h,084h,091h,033h,03ah,011h,002h	; 4704  ."..........3:..
	defb 099h,002h,0b9h,081h,099h,002h,0b9h,084h,099h,0b9h,0aah,0bah,002h,0bbh,081h,0cbh	; 4714  ................
	defb 003h,0cch,003h,0cah,082h,0aah,0bbh,002h,0aah,002h,011h,081h,022h,01ch,033h,082h	; 4724  ............".3.
	defb 055h,063h,002h,033h,082h,073h,077h,002h,067h,002h,056h,090h,055h,047h,025h,034h	; 4734  Uc.3.sw.g.V.UG%4
	defb 057h,045h,044h,034h,033h,023h,022h,044h,022h,033h,022h,044h,002h,022h,085h,023h	; 4744  WED43#"D"3"D.".#
	defb 042h,021h,023h,032h,003h,011h,082h,033h,044h,005h,033h,002h,043h,082h,035h,024h	; 4754  B!#2...3D.3.C.5$
	defb 003h,034h,006h,033h,081h,023h,00ah,033h,081h,023h,019h,033h,00eh,034h,005h,044h	; 4764  .4.3.#.3.#.3.4.D
	defb 00eh,043h,00bh,033h,006h,032h,082h,02ah,0abh,002h,0bbh,085h,0bch,0c9h,099h,091h	; 4774  .C.3.2.*........
	defb 011h,002h,013h,083h,03ah,0a3h,011h,002h,099h,007h,0bbh,002h,0aah,003h,0bbh,082h	; 4784  ....:...........
	defb 0bah,0cbh,002h,0cch,081h,0bch,004h,0bbh,082h,0aah,0bah,002h,011h,081h,022h,01bh	; 4794  ..............".
	defb 033h,081h,053h,006h,033h,003h,073h,002h,077h,084h,057h,044h,033h,055h,002h,044h	; 47a4  3.S.3.s.w.WD3U.D
	defb 086h,034h,033h,023h,022h,033h,032h,002h,033h,002h,022h,086h,033h,022h,011h,033h	; 47b4  .43#"32.3.".3".3
	defb 011h,021h,002h,011h,081h,044h,009h,033h,082h,054h,053h,002h,055h,007h,045h,00ah	; 47c4  .!...D.3.TS.U.E.
	defb 034h,011h,044h,009h,043h,005h,033h,003h,034h,00bh,033h,081h,043h,009h,032h,009h	; 47d4  4.D.C.3.4.3.C.2.
	defb 022h,009h,021h,083h,022h,02ah,0abh,003h,0bbh,084h,0cch,099h,091h,011h,002h,019h	; 47e4  ".!."*..........
	defb 085h,031h,033h,0aah,013h,011h,002h,099h,002h,0bbh,003h,099h,082h,09bh,0bbh,002h	; 47f4  .13.............
	defb 0aah,003h,0bbh,003h,0bch,003h,0cch,083h,0bch,0bah,0bbh,002h,0aah,002h,011h,082h	; 4804  ................
	defb 021h,022h,025h,033h,08ch,076h,077h,057h,045h,034h,053h,045h,044h,034h,033h,023h	; 4814  !"%3.vwWE4SED43#
	defb 022h,003h,033h,086h,022h,023h,032h,022h,011h,022h,003h,011h,082h,013h,044h,00ah	; 4824  ".3."#2"."....D.
	defb 033h,082h,043h,044h,003h,034h,00ch,053h,007h,043h,085h,044h,043h,033h,043h,033h	; 4834  3.CD.4.S.C.DC3C3
	defb 00ch,032h,00ah,022h,005h,032h,00eh,021h,015h,011h,084h,012h,02ah,0aah,0abh,002h	; 4844  .2.".2.!....*...
	defb 0bbh,088h,0bch,0c9h,091h,011h,019h,099h,091h,019h,002h,013h,083h,03ah,033h,013h	; 4854  .............:3.
	defb 002h,091h,081h,0b9h,005h,0bbh,083h,0b9h,099h,0aah,003h,0bbh,007h,0cah,084h,0abh	; 4864  ................
	defb 0bbh,0bah,0aah,004h,011h,082h,022h,031h,024h,033h,08ah,063h,076h,077h,057h,045h	; 4874  ......"1$3.cvwWE
	defb 034h,053h,043h,034h,033h,002h,023h,086h,032h,033h,022h,031h,021h,012h,004h,011h	; 4884  4SC43.#.23"1!...
	defb 082h,013h,044h,00eh,033h,002h,053h,002h,045h,083h,035h,034h,033h,002h,023h,085h	; 4894  ..D.3.S.E.543.#.
	defb 043h,053h,055h,035h,033h,002h,023h,081h,022h,002h,042h,082h,033h,034h,002h,033h	; 48a4  CSU53.#.".B.34.3
	defb 081h,032h,002h,034h,002h,033h,002h,023h,083h,013h,012h,032h,007h,033h,006h,023h	; 48b4  .2.4.3.#...2.3.#
	defb 007h,013h,003h,023h,081h,022h,007h,012h,006h,022h,00bh,012h,081h,021h,004h,011h	; 48c4  ...#."..."...!..
	defb 082h,012h,02ah,002h,0aah,002h,0bbh,082h,0bch,0c9h,002h,011h,084h,019h,099h,091h	; 48d4  ..*.............
	defb 013h,002h,033h,087h,03bh,0bbh,0bah,033h,031h,011h,01ah,008h,099h,002h,0aah,002h	; 48e4  ..3....31.......
	defb 0bbh,002h,0cch,081h,0bch,007h,0bbh,002h,0aah,003h,011h,081h,012h,002h,011h,081h	; 48f4  ................
	defb 031h,024h,033h,086h,063h,076h,055h,057h,055h,057h,006h,032h,003h,022h,081h,011h	; 4904  1$3.cvUWUW.2."..
	defb 002h,012h,083h,013h,034h,043h,014h,033h,003h,053h,003h,045h,002h,034h,083h,054h	; 4914  ....4C.3.S.E.4.T
	defb 045h,025h,002h,034h,002h,023h,081h,022h,002h,042h,002h,034h,083h,023h,043h,042h	; 4924  E%.4.#.".B.4.#CB
	defb 002h,034h,003h,033h,081h,043h,005h,044h,081h,024h,007h,034h,007h,033h,002h,023h	; 4934  .4.3.C.D.$.4.3.#
	defb 010h,033h,009h,023h,005h,022h,002h,0aah,08dh,0abh,0bbh,0bch,0c9h,099h,091h,019h	; 4944  .3.#."..........
	defb 091h,093h,013h,033h,03bh,0b1h,002h,0b3h,002h,033h,002h,011h,082h,01ah,0a1h,008h	; 4954  ...3.....3......
	defb 099h,002h,0aah,002h,0bbh,082h,0aah,0cah,002h,0cch,004h,0bch,002h,0bbh,002h,0aah	; 4964  ................
	defb 008h,011h,081h,032h,023h,033h,081h,063h,002h,056h,083h,057h,075h,046h,002h,034h	; 4974  ...2#3.c.V.WuF.4
	defb 08ah,025h,032h,021h,011h,021h,012h,014h,023h,034h,043h,01ch,033h,007h,053h,002h	; 4984  .%2!.!..#4C.3.S.
	defb 045h,082h,035h,034h,002h,023h,088h,022h,042h,025h,035h,032h,023h,043h,042h,004h	; 4994  E.54.#."B%52#CB.
	defb 034h,002h,033h,083h,032h,023h,033h,007h,042h,006h,043h,082h,044h,024h,00ch,034h	; 49a4  4.3.2#3.B.C.D$.4
	defb 002h,032h,00ch,043h,081h,042h,002h,02ah,085h,0aah,0abh,0bbh,0bch,0c9h,002h,099h	; 49b4  .2.C.B.*........
	defb 083h,019h,099h,01ah,002h,039h,082h,03bh,0b3h,003h,033h,002h,031h,002h,019h,083h	; 49c4  .....9....3.1...
	defb 01ah,0a1h,011h,008h,099h,002h,0aah,003h,0bbh,081h,0ach,002h,0cch,004h,0cah,081h	; 49d4  ................
	defb 0aah,002h,0bbh,002h,0aah,007h,011h,082h,01ah,02ah,003h,032h,021h,033h,083h,063h	; 49e4  .........*.2!3.c
	defb 066h,033h,004h,063h,007h,043h,029h,033h,004h,053h,082h,035h,025h,002h,045h,086h	; 49f4  f3.c.C)3.S.5%.E.
	defb 024h,034h,032h,023h,043h,042h,002h,044h,003h,043h,002h,024h,002h,034h,081h,032h	; 4a04  $42#CB.D.C.$.4.2
	defb 004h,023h,002h,033h,081h,032h,003h,023h,003h,033h,005h,032h,004h,023h,007h,043h	; 4a14  .#.3.2.#.3.2.#.C
	defb 081h,023h,005h,032h,082h,02ah,0aah,002h,0abh,002h,0bch,083h,0cah,0a9h,09bh,002h	; 4a24  .#.2.*..........
	defb 0aah,081h,0abh,002h,0bah,085h,0aah,0abh,09ah,099h,031h,002h,019h,085h,091h,099h	; 4a34  ..........1.....
	defb 091h,01ah,0a1h,002h,011h,007h,09bh,002h,099h,083h,0aah,0bah,0bbh,002h,0cch,082h	; 4a44  ................
	defb 0cah,0abh,004h,0bch,004h,0bbh,081h,0aah,002h,011h,082h,0bbh,011h,002h,0a1h,003h	; 4a54  ................
	defb 01ah,081h,02ah,002h,0a2h,002h,02ah,002h,032h,05ch,033h,081h,053h,003h,045h,002h	; 4a64  ..*...*.2\3.S.E.
	defb 034h,082h,033h,023h,002h,043h,003h,034h,081h,043h,006h,044h,002h,024h,003h,034h	; 4a74  4.3#.C.4.C.D.$.4
	defb 003h,032h,081h,023h,003h,033h,003h,032h,006h,023h,081h,022h,003h,021h,002h,022h	; 4a84  .2.#.3.2.#.".!."
	defb 002h,02ah,081h,0aah,002h,0abh,002h,0bbh,085h,0bch,0c9h,09ah,099h,0bah,004h,0aah	; 4a94  .*..............
	defb 081h,0bbh,005h,0aah,084h,099h,011h,019h,091h,002h,01ah,081h,0a1h,003h,011h,002h	; 4aa4  ................
	defb 0bbh,005h,0b9h,002h,099h,002h,0aah,081h,0bbh,002h,0abh,081h,0bbh,003h,0cch,081h	; 4ab4  ................
	defb 0cah,002h,0cch,081h,0bch,002h,0bbh,082h,0bah,0aah,002h,011h,082h,0b2h,03bh,002h	; 4ac4  ................
	defb 011h,002h,0a1h,085h,02ah,0a2h,0bbh,02bh,0abh,002h,0aah,081h,02ah,002h,032h,05dh	; 4ad4  ....*..+....*.2]
	defb 033h,003h,053h,083h,045h,043h,045h,003h,034h,002h,043h,003h,034h,00ah,044h,00bh	; 4ae4  3.S.ECE.4.C.4.D.
	defb 034h,003h,033h,002h,032h,082h,02ah,0aah,002h,0abh,081h,0bbh,003h,0bch,002h,0c9h	; 4af4  4.3.2.*.........
	defb 002h,099h,083h,09ah,0a9h,0bbh,005h,0aah,081h,0bbh,002h,0aah,087h,0bah,0b9h,091h	; 4b04  ................
	defb 019h,09ah,01ah,0a1h,005h,011h,002h,0bbh,081h,09bh,002h,0bbh,082h,09bh,0bbh,002h	; 4b14  ................
	defb 099h,082h,0a9h,0aah,003h,0bbh,003h,0cch,081h,0aah,002h,0abh,002h,0cch,082h,0bah	; 4b24  ................
	defb 0bbh,002h,0aah,002h,011h,083h,0b1h,0bbh,01bh,004h,011h,082h,0a1h,0c1h,002h,0bch	; 4b34  ................
	defb 081h,0bbh,002h,0abh,002h,0aah,002h,02ah,003h,032h,06dh,033h,00ah,043h,004h,042h	; 4b44  .......*.2m3.C.B
	defb 003h,02ah,002h,0abh,003h,0bch,002h,0c1h,003h,091h,002h,093h,081h,033h,002h,03bh	; 4b54  .*...........3..
	defb 082h,09ah,0bbh,002h,0abh,004h,0aah,087h,0bah,0abh,0aah,099h,091h,01ah,0aah,006h	; 4b64  ................
	defb 011h,082h,019h,099h,002h,0b9h,081h,099h,003h,0b9h,003h,099h,002h,0aah,002h,0bbh	; 4b74  ................
	defb 081h,0cah,003h,0cch,081h,0bch,002h,0cch,082h,0cbh,0aah,002h,0bbh,002h,0aah,002h	; 4b84  ................
	defb 011h,083h,0b1h,0bbh,03bh,002h,011h,002h,012h,003h,011h,082h,0c1h,0c9h,002h,0bch	; 4b94  ................
	defb 081h,0bbh,002h,0abh,003h,0aah,004h,02ah,003h,032h,067h,033h,004h,032h,005h,02ah	; 4ba4  .......*.2g3.2.*
	defb 081h,0aah,002h,0abh,002h,0ach,081h,0bch,003h,0c9h,002h,091h,081h,09bh,002h,0abh	; 4bb4  ................
	defb 086h,0aah,03ah,033h,093h,099h,0b9h,002h,039h,081h,031h,003h,0aah,002h,0bah,002h	; 4bc4  ..:3....9.1.....
	defb 0b9h,003h,0bah,082h,091h,0aah,005h,011h,002h,019h,002h,099h,002h,0bbh,081h,09bh	; 4bd4  ................
	defb 007h,099h,002h,0aah,081h,0bah,002h,0bbh,081h,0cah,003h,0cch,083h,0cah,0bah,0abh	; 4be4  ................
	defb 003h,0bbh,002h,0aah,005h,011h,082h,0b1h,031h,002h,021h,002h,031h,003h,013h,002h	; 4bf4  ........1.!.1...
	defb 091h,082h,0c1h,0c9h,003h,0bch,002h,0bbh,003h,0abh,003h,0aah,004h,02ah,003h,032h	; 4c04  .............*.2
	defb 053h,033h,006h,032h,007h,02ah,002h,0aah,004h,0abh,081h,0bbh,003h,0bch,002h,0c9h	; 4c14  S3.2.*..........
	defb 081h,099h,003h,091h,084h,019h,011h,03ah,0bbh,002h,0aah,081h,0bbh,002h,0aah,081h	; 4c24  .......:........
	defb 093h,003h,03ah,084h,09ah,099h,011h,019h,003h,0a1h,081h,011h,002h,019h,083h,09ah	; 4c34  ..:.............
	defb 0a1h,01ah,005h,011h,081h,019h,007h,099h,005h,0bbh,003h,099h,003h,0aah,003h,0bbh	; 4c44  ................
	defb 083h,0ach,0bch,0ach,004h,0bch,003h,0bbh,002h,0aah,006h,011h,082h,02bh,02ah,002h	; 4c54  .............+*.
	defb 0aah,083h,01ah,011h,031h,002h,03bh,002h,013h,002h,011h,081h,091h,002h,0c1h,081h	; 4c64  ....1...........
	defb 0c9h,002h,0bch,004h,0bbh,003h,0abh,003h,0aah,004h,02ah,004h,032h,03bh,033h,009h	; 4c74  ..........*.2.3.
	defb 032h,007h,02ah,008h,0aah,003h,0abh,005h,0bch,004h,0c9h,003h,091h,002h,013h,002h	; 4c84  2.*.............
	defb 01bh,085h,091h,019h,091h,033h,0bbh,004h,0aah,081h,0bbh,006h,0bah,083h,099h,019h	; 4c94  .....3..........
	defb 091h,002h,019h,002h,091h,083h,01ah,0a1h,01ah,004h,011h,081h,019h,008h,099h,002h	; 4ca4  ................
	defb 0bbh,081h,0b9h,008h,099h,002h,0aah,081h,0bah,002h,0bbh,081h,0cbh,003h,0cch,003h	; 4cb4  ................
	defb 0cah,081h,0aah,002h,0bbh,002h,0aah,006h,011h,081h,0bbh,004h,0bah,084h,0aah,02ah	; 4cc4  ...............*
	defb 011h,033h,002h,0b3h,003h,0abh,081h,01bh,003h,01ah,081h,011h,003h,0c1h,004h,0bch	; 4cd4  .3..............
	defb 004h,0bbh,002h,0abh,005h,0aah,006h,02ah,016h,032h,010h,033h,00ah,032h,005h,02ah	; 4ce4  .......*.2.3.2.*
	defb 00ah,0aah,005h,0abh,002h,0bbh,005h,0bch,005h,0c9h,004h,099h,003h,011h,003h,013h	; 4cf4  ................
	defb 002h,03bh,084h,0b3h,0b1h,031h,011h,002h,019h,083h,033h,0b3h,0abh,004h,0aah,083h	; 4d04  .....1....3.....
	defb 0bah,0abh,0bbh,003h,0bah,085h,0bbh,099h,09bh,09ah,01ah,004h,0a1h,003h,011h,002h	; 4d14  ................
	defb 019h,015h,099h,003h,0aah,003h,0bbh,082h,0bah,0cbh,002h,0cch,081h,0bch,004h,0bbh	; 4d24  ................
	defb 081h,0abh,002h,0aah,002h,011h,081h,0a1h,002h,01ah,082h,02ah,0bbh,002h,0bah,003h	; 4d34  ...........*....
	defb 0abh,082h,031h,011h,004h,031h,002h,033h,004h,0b3h,082h,03bh,013h,002h,011h,002h	; 4d44  ..1..1.3........
	defb 019h,081h,011h,002h,0c1h,004h,0c9h,004h,0bch,002h,0ach,006h,0abh,016h,0aah,00fh	; 4d54  ................
	defb 02ah,007h,0aah,007h,0abh,004h,0ach,006h,0bch,008h,0c9h,081h,099h,006h,091h,003h	; 4d64  *...............
	defb 013h,003h,01bh,003h,03bh,002h,0b3h,002h,0b9h,082h,039h,019h,002h,091h,002h,093h	; 4d74  ..........9.....
	defb 002h,03bh,081h,0b3h,002h,0b1h,005h,0abh,002h,0aah,002h,0bah,084h,0abh,099h,0b1h	; 4d84  ................
	defb 0a1h,007h,011h,081h,019h,019h,099h,002h,0aah,081h,0bah,002h,0bbh,003h,0bch,003h	; 4d94  ................
	defb 0cch,082h,0bch,0bah,002h,0bbh,002h,0aah,081h,01ah,004h,011h,083h,0a2h,0bah,0abh	; 4da4  ................
	defb 002h,0aah,082h,0abh,012h,002h,011h,004h,091h,006h,019h,087h,031h,0b3h,033h,013h	; 4db4  ............1.3.
	defb 011h,091h,011h,003h,013h,004h,033h,003h,093h,002h,099h,004h,0c9h,002h,0c3h,002h	; 4dc4  ......3.........
	defb 0c9h,009h,0bch,00ah,0bbh,009h,0abh,008h,0ach,002h,0bch,002h,0b9h,002h,09ah,081h	; 4dd4  ................
	defb 0a9h,006h,0c9h,006h,099h,003h,091h,003h,093h,004h,033h,002h,011h,004h,091h,084h	; 4de4  ..........3.....
	defb 093h,033h,03bh,0b3h,002h,0b1h,081h,031h,003h,039h,082h,019h,091h,002h,093h,003h	; 4df4  .3.....1.9......
	defb 013h,003h,03bh,083h,0b3h,0b9h,039h,002h,019h,003h,091h,081h,011h,002h,01ah,081h	; 4e04  ......9.........
	defb 0aah,005h,0b1h,007h,011h,081h,019h,01dh,099h,002h,0aah,002h,0bbh,007h,0cah,081h	; 4e14  ................
	defb 0abh,002h,0bbh,003h,0aah,004h,011h,083h,02ah,0aah,0bbh,002h,0aah,082h,021h,022h	; 4e24  ........*.....!"
	defb 002h,0bbh,005h,03bh,081h,01bh,006h,013h,002h,032h,082h,033h,013h,002h,022h,003h	; 4e34  .........2.3..".
	defb 031h,002h,011h,003h,031h,003h,033h,002h,091h,087h,099h,091h,031h,033h,03bh,033h	; 4e44  1...1.3.....13.3
	defb 093h,005h,091h,003h,093h,002h,0c3h,010h,0c1h,083h,0c3h,093h,013h,005h,093h,085h	; 4e54  ................
	defb 099h,09bh,09ah,0aah,0bbh,005h,0aah,082h,099h,091h,006h,093h,004h,091h,005h,033h	; 4e64  ...............3
	defb 002h,013h,007h,033h,084h,03bh,0b1h,011h,099h,003h,093h,005h,03bh,081h,0b3h,004h	; 4e74  ...3............
	defb 0b9h,004h,091h,081h,011h,003h,01ah,004h,0a1h,008h,011h,004h,019h,021h,099h,081h	; 4e84  .............!..
	defb 0a9h,002h,0aah,00ch,0bbh,002h,0aah,081h,01ah,003h,011h,002h,0b1h,085h,0abh,0bbh	; 4e94  ................
	defb 021h,022h,02ah,002h,012h,003h,019h,081h,011h,008h,031h,002h,021h,081h,031h,002h	; 4ea4  !"*.......1.!.1.
	defb 033h,002h,013h,007h,091h,083h,011h,03bh,033h,002h,013h,082h,011h,091h,002h,019h	; 4eb4  3.......3.......
	defb 083h,011h,0b1h,0b3h,002h,03bh,002h,013h,081h,011h,004h,031h,011h,033h,007h,03bh	; 4ec4  ...........1.3..
	defb 083h,0a9h,09bh,0bbh,002h,0aah,081h,0bah,006h,0abh,083h,09ah,039h,03bh,002h,0b1h	; 4ed4  ............9...
	defb 082h,031h,033h,002h,03bh,004h,013h,081h,011h,003h,031h,002h,039h,002h,019h,082h	; 4ee4  .13.......1.9...
	defb 011h,013h,002h,033h,085h,031h,011h,099h,011h,0b1h,002h,0b9h,082h,039h,019h,004h	; 4ef4  ...3.1.......9..
	defb 091h,081h,011h,004h,01ah,004h,0a1h,006h,011h,005h,019h,02ah,099h,081h,0a9h,002h	; 4f04  ...........*....
	defb 0aah,00bh,0bbh,081h,0abh,002h,0aah,081h,01ah,004h,011h,002h,012h,002h,01ah,082h	; 4f14  ................
	defb 012h,0a9h,002h,0a1h,002h,01bh,004h,09ah,004h,091h,004h,019h,081h,011h,002h,0b1h	; 4f24  ................
	defb 004h,03bh,005h,033h,084h,011h,0b1h,031h,033h,002h,022h,002h,011h,081h,091h,003h	; 4f34  ...3...13.".....
	defb 013h,083h,031h,0b1h,0b3h,003h,03bh,081h,033h,00ah,013h,003h,01bh,081h,03bh,004h	; 4f44  ..1.....3.......
	defb 0b3h,081h,033h,002h,031h,004h,039h,083h,09ah,0b9h,0abh,003h,0aah,082h,0bbh,0aah	; 4f54  ..3.1.9.........
	defb 005h,0abh,082h,09ah,099h,005h,091h,081h,031h,002h,0b1h,008h,03bh,004h,033h,002h	; 4f64  ........1.....3.
	defb 031h,003h,011h,082h,091h,09ah,004h,01ah,005h,0a1h,005h,011h,005h,019h,034h,099h	; 4f74  1.............4.
	defb 081h,0a9h,002h,0aah,00bh,0bbh,081h,0abh,002h,0aah,003h,011h,083h,022h,02bh,0bbh	; 4f84  ............."+.
	defb 002h,0aah,081h,022h,004h,099h,081h,019h,004h,011h,008h,0a1h,006h,01ah,009h,011h	; 4f94  ..."............
	defb 004h,013h,003h,033h,082h,031h,039h,006h,019h,002h,0b9h,009h,0b1h,081h,031h,002h	; 4fa4  ...3.19.......1.
	defb 033h,083h,03bh,01bh,013h,005h,091h,081h,011h,004h,013h,082h,093h,0b9h,003h,0abh	; 4fb4  3...............
	defb 081h,0aah,002h,0bah,081h,0abh,003h,0aah,082h,0a9h,09ah,00ah,033h,004h,011h,007h	; 4fc4  ............3...
	defb 01ah,005h,0a1h,007h,011h,004h,019h,03eh,099h,002h,0aah,081h,0bah,00bh,0bbh,002h	; 4fd4  .......>........
	defb 0aah,081h,01ah,002h,011h,081h,022h,002h,0bbh,081h,0abh,002h,0aah,081h,022h,005h	; 4fe4  ......".......".
	defb 099h,009h,019h,008h,011h,005h,0a1h,081h,0a3h,008h,03ah,00ah,01ah,002h,011h,009h	; 4ff4  ..........:.....
	defb 091h,081h,011h,004h,031h,002h,0b3h,008h,03bh,002h,0b1h,081h,0bah,003h,09ah,004h	; 5004  ....1...........
	defb 0b9h,003h,0abh,081h,099h,006h,01ah,009h,0a1h,00bh,011h,005h,019h,046h,099h,002h	; 5014  .............F..
	defb 0aah,00ch,0bbh,084h,0aah,0a1h,012h,02bh,002h,0abh,002h,0bbh,002h,0aah,081h,022h	; 5024  .......+......."
	defb 013h,099h,00ch,019h,00fh,011h,01ch,0a1h,008h,011h,003h,091h,007h,011h,00ah,019h	; 5034  ................
	defb 055h,099h,081h,0a9h,002h,0aah,006h,0bbh,003h,0b1h,083h,012h,01bh,02bh,007h,0bbh	; 5044  U............+..
	defb 002h,0aah,082h,02ah,092h,034h,099h,016h,019h,002h,011h,005h,019h,06ah,099h,081h	; 5054  ...*.4.......j..
	defb 0a9h,002h,0aah,002h,0b9h,002h,019h,082h,01ah,0bah,00dh,0bbh,002h,0aah,081h,022h	; 5064  ..............."
	defb 07fh,099h,043h,099h,002h,0aah,00dh,0bbh,002h,0aah,081h,022h,07fh,099h,043h,099h	; 5074  ..C........"..C.
	defb 081h,0a9h,002h,0aah,00ch,0bbh,081h,0abh,002h,0aah,081h,022h,07fh,099h,042h,099h	; 5084  ..........."..B.
	defb 081h,019h,002h,0aah,006h,0bbh,081h,0a2h,006h,0bbh,002h,0aah,081h,022h,07fh,099h	; 5094  ............."..
	defb 043h,099h,081h,0a9h,002h,0aah,004h,0bbh,081h,0a2h,002h,029h,002h,0b2h,003h,0bbh	; 50a4  C..........)....
	defb 002h,0aah,082h,02ah,092h,07fh,099h,00eh,099h,002h,09ah,00ah,0abh,081h,0aah,002h	; 50b4  ...*............
	defb 099h,005h,09bh,021h,099h,002h,0aah,003h,0bbh,082h,0a2h,029h,004h,099h,084h,029h	; 50c4  ...!.......)...)
	defb 0b2h,0bbh,0bah,002h,0aah,081h,022h,07fh,099h,00ch,099h,082h,09ah,0abh,00ch,0bbh	; 50d4  ......".........
	defb 081h,0aah,002h,099h,081h,0b9h,002h,09bh,081h,0b9h,022h,099h,081h,0a9h,002h,0aah	; 50e4  ..........".....
	defb 083h,0bbh,0a2h,029h,007h,099h,002h,029h,002h,0a2h,081h,022h,07fh,099h,00bh,099h	; 50f4  ...)...)..."....
	defb 082h,09ah,0abh,00dh,0bbh,081h,0aah,003h,099h,003h,09bh,022h,099h,081h,092h,002h	; 5104  ..........."....
	defb 0aah,081h,022h,07fh,099h,019h,099h,081h,0aah,00eh,0bbh,081h,0aah,002h,099h,081h	; 5114  ..".............
	defb 0b9h,003h,09bh,081h,0b9h,022h,099h,002h,029h,07fh,099h,019h,099h,081h,0aah,00fh	; 5124  ....."..).......
	defb 0bbh,081h,0aah,002h,099h,005h,09bh,07fh,099h,03dh,099h,081h,0aah,00fh,0bbh,081h	; 5134  .........=......
	defb 0aah,003h,099h,083h,0b9h,0bbh,09bh,07fh,099h,03eh,099h,082h,0a9h,0bah,00dh,0bbh	; 5144  .........>......
	defb 082h,0bah,0a9h,002h,099h,005h,0b9h,07fh,099h,03eh,099h,081h,0aah,00dh,0bbh,081h	; 5154  .........>......
	defb 0aah,003h,099h,003h,0b9h,002h,09bh,07fh,099h,03fh,099h,081h,0aah,00bh,0bbh,081h	; 5164  .........?......
	defb 0aah,004h,099h,003h,0b9h,07fh,099h,042h,099h,081h,0a9h,002h,0bah,005h,0bbh,002h	; 5174  .......B........
	defb 0bah,081h,0a9h,006h,099h,003h,09bh,07fh,099h,044h,099h,005h,0a9h,008h,099h,081h	; 5184  .........D......
	defb 0bbh,003h,099h,081h,0bbh,07fh,099h,043h,099h,005h,09ah,009h,099h,004h,09bh,07fh	; 5194  .......C........
	defb 099h,040h,099h,081h,09ah,002h,0abh,005h,0bbh,002h,0abh,081h,09ah,005h,099h,081h	; 51a4  .@..............
	defb 0b9h,002h,09bh,082h,0bbh,09bh,07fh,099h,03fh,099h,081h,0aah,00bh,0bbh,081h,0aah	; 51b4  ........?.......
	defb 004h,099h,005h,09bh,07fh,099h,03eh,099h,081h,0aah,00dh,0bbh,081h,0aah,004h,099h	; 51c4  ......>.........
	defb 083h,0b9h,0bbh,09bh,07fh,099h,03eh,099h,082h,09ah,0abh,00dh,0bbh,082h,0abh,09ah	; 51d4  ......>.........
	defb 002h,099h,005h,0b9h,07fh,099h,03dh,099h,081h,0aah,007h,0bbh,081h,0bah,007h,0bbh	; 51e4  ......=.........
	defb 081h,0aah,002h,099h,003h,0b9h,002h,09bh,07fh,099h,03dh,099h,081h,0aah,006h,0bbh	; 51f4  ..........=.....
	defb 083h,0aah,099h,0aah,006h,0bbh,081h,0aah,002h,099h,003h,0b9h,07fh,099h,040h,099h	; 5204  ..............@.
	defb 081h,0aah,005h,0bbh,083h,0aah,099h,0aah,005h,0bbh,081h,0aah,003h,099h,081h,09bh	; 5214  ................
	defb 003h,0b9h,081h,09bh,07fh,099h,03eh,099h,082h,0a9h,0bah,004h,0bbh,083h,0aah,099h	; 5224  ......>.........
	defb 0aah,004h,0bbh,082h,0bah,0a9h,004h,099h,003h,0b9h,07fh,099h,040h,099h,082h,0a9h	; 5234  ............@...
	defb 0bah,003h,0bbh,083h,0aah,099h,0aah,003h,0bbh,082h,0bah,0a9h,004h,099h,081h,0b9h	; 5244  ................
	defb 002h,0bbh,002h,0b9h,07fh,099h,041h,099h,081h,0a9h,002h,0bah,083h,0aah,099h,0aah	; 5254  ......A.........
	defb 002h,0bah,081h,0a9h,006h,099h,002h,09bh,002h,0bbh,081h,09bh,07fh,099h,07fh,099h	; 5264  ................
	defb 07fh,099h,07fh,099h,07fh,099h,07fh,099h,07fh,099h,07fh,099h,07fh,099h,07fh,099h	; 5274  ................
	defb 07fh,099h,05dh,099h,000h	; 5284

; ----------------------------------------------------------------------
; DATOS resto_imagen_10: 198 bytes de otra version de la imagen, detras de su
;   final: nadie los lee
;   0x5289..0x534f  (198 bytes)
DATA_resto_imagen_10:
	defb 031h,002h,011h,002h,0cch,082h,011h,0cch,002h,011h,082h,0c1h,01ch,007h,011h,083h	; 5289  1...............
	defb 0cch,0ddh,0cch,004h,0ddh,083h,011h,0b1h,01ch,004h,0cch,005h,0ddh,081h,0cch,00ch	; 5299  ................
	defb 0eeh,083h,0edh,0ech,0cdh,004h,0ddh,081h,011h,002h,0cch,085h,09dh,0d1h,0ddh,011h	; 52a9  ................
	defb 0c1h,002h,011h,081h,0c1h,002h,0cch,002h,011h,081h,0cch,00eh,011h,088h,01ch,0c9h	; 52b9  ................
	defb 0cdh,09dh,0deh,0ebh,0b8h,0bah,002h,0aah,002h,08ah,002h,0aah,084h,0afh,08fh,08ah	; 52c9  ................
	defb 0a8h,002h,088h,085h,08bh,0beh,0edh,0d9h,09ch,003h,0cch,002h,0c1h,009h,011h,081h	; 52d9  ................
	defb 0c1h,002h,0cch,087h,01ch,0c1h,01ch,0c1h,011h,01ch,011h,002h,01ch,081h,0c1h,007h	; 52e9  ................
	defb 011h,083h,0cch,0ddh,0cch,004h,0ddh,082h,01ch,0eeh,005h,0cch,005h,0ddh,081h,0cch	; 52f9  ................
	defb 00ah,0eeh,083h,0edh,0dch,0cdh,006h,0ddh,002h,011h,085h,0c1h,091h,0d1h,0ddh,099h	; 5309  ................
	defb 003h,011h,083h,01ch,0c1h,0cch,002h,011h,081h,0cch,00bh,011h,088h,01ch,0c9h,0cdh	; 5319  ................
	defb 09eh,0dbh,0ebh,0b8h,08ah,004h,0aah,081h,0fah,002h,0aah,082h,0afh,0fah,003h,0aah	; 5329  ................
	defb 002h,088h,086h,08bh,0beh,0edh,0d9h,099h,0cch,002h,0c1h,00dh,011h,002h,0cch,081h	; 5339  ................
	defb 0c1h,003h,0cch,083h,01ch,0cch	; 5349

; ----------------------------------------------------------------------
; DATOS cabecera_presentacion: Otra cabecera de cartucho, «AB» e INIT en 535F:
;   la presentacion fue un programa aparte antes de meterla aqui
;   0x534f..0x535f  (16 bytes)
DATA_cabecera_presentacion:
	defb 041h,042h	; 534f
	defw 0535fh,00000h,00000h,00000h,00000h,00000h,00000h	; 5351

; ======================================================================
; CODIGO 0x535f..0x57a5  (1094 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; De 535F a 5CE0, el mismo codigo que el banco 0 de 4007 a 4988, ensamblado para estas direcciones
; ----------------------------------------------------------------------
init_b7:		; Lo primero que corre: limpia la RAM, busca sus ranuras y prepara la pantalla
	di			;535f   ; sin interrupciones
	ld a,0c9h		;5360   ; 0C9h es `ret`...
	ld (0fd9fh),a		;5362   ; ...en H.TIMI: nadie colgado del reloj todavia
	ld sp,0f37fh		;5365   ; pila bajo las variables de la BIOS
	ld hl,0c000h		;5368   ; todas las variables: C000-F37F
	ld bc,03380h		;536b   ; 13.184 bytes
init_limpia_b7:		; Pone la RAM a cero
	ld (hl),000h		;536e   ; byte a cero
	inc hl			;5370
	dec bc			;5371   ; uno menos
	ld a,b			;5372   ; BC es cero?
	or c			;5373   ; BC es cero?
	jr nz,init_limpia_b7		;5374   ; Pone la RAM a cero
	ld a,r		;5376   ; el registro R del Z80: distinto en cada encendido
	ld (0c004h),a		;5378   ; la semilla del azar
	ld b,a			;537b   ; y ademas ese numero de vueltas
init_azar_b7:		; Avanza el azar para no arrancar siempre igual
	call azar_b7		;537c   ; un numero mas
	djnz init_azar_b7		;537f
	call busca_ranuras_b7		;5381   ; ranuras y banco 1
	jp sigue_init_b7		;5384   ; sigue con pantalla y sonido
busca_ranuras_b7:		; Averigua en que ranura estan el cartucho y la RAM, y pone el cartucho en 0x8000
	call ranura_rom_b7		;5387   ; la ranura de la pagina 1, la del cartucho
	ld (0c000h),a		;538a   ; se guarda
	ld h,080h		;538d   ; en 0x8000
	call 00024h		;538f   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: tambien ahi el cartucho
	ld a,001h		;5392   ; banco 1, el de la maquina de pensar
	ld (07000h),a		;5394   ; registro del mapper para 0x8000
	call ranura_ram_b7		;5397   ; la ranura de la pagina 3, la RAM
	ld (0c001h),a		;539a   ; se guarda: 0x8000 tambien se usa como RAM
	ld hl,pon_banco_rom_b7		;539d   ; la rutina que cambia de banco...
	ld de,0f080h		;53a0   ; ...va a F080
	ld bc,00006h		;53a3   ; son 6 bytes
	ldir		;53a6   ; copiada
	ret			;53a8
ranura_rom_b7:		; A = ranura de la pagina 1, lista para ENASLT
	call 00138h		;53a9   ; BIOS RSLREG - Reads the primary slot register | registro de ranuras primarias
	rrca			;53ac   ; la pagina 1 son los bits 2 y 3
	rrca			;53ad
	and 003h		;53ae   ; solo dos bits
	ld c,a			;53b0
	ld hl,0fcc1h		;53b1   ; EXPTBL: que ranuras son expandidas
	add a,l			;53b4   ; la que toca
	ld l,a			;53b5
	jr nc,ranura_rom_exp_b7		;53b6   ; acarreo
	inc h			;53b8   ; con el
ranura_rom_exp_b7:		; Junta la marca de ranura expandida
	ld a,c			;53b9
	or (hl)			;53ba   ; junta el bit 7
	ret p			;53bb   ; no expandida: basta la primaria
	ld c,a			;53bc
	inc hl			;53bd
	inc hl			;53be
	inc hl			;53bf
	inc hl			;53c0
	ld a,(hl)			;53c1   ; SLTTBL: cuatro bytes mas alla, las secundarias
	and 00ch		;53c2   ; la secundaria de la pagina 1
	or c			;53c4   ; junta las dos
	ret			;53c5
ranura_ram_b7:		; A = ranura de la pagina 3, la de la RAM
	call 00138h		;53c6   ; BIOS RSLREG - Reads the primary slot register | RSLREG
	rlca			;53c9   ; la pagina 3 son los bits 6 y 7
	rlca			;53ca
	and 003h		;53cb   ; solo dos bits
	ld c,a			;53cd
	ld hl,0fcc1h		;53ce   ; EXPTBL
	add a,l			;53d1   ; suma A a HL
	ld l,a			;53d2
	jr nc,ranura_ram_exp_b7		;53d3   ; Junta la marca de ranura expandida
	inc h			;53d5   ; con el
ranura_ram_exp_b7:		; Junta la marca de ranura expandida
	ld a,c			;53d6
	or (hl)			;53d7
	ret p			;53d8   ; no expandida
	ld c,a			;53d9
	inc hl			;53da
	inc hl			;53db
	inc hl			;53dc
	inc hl			;53dd
	ld a,(hl)			;53de   ; SLTTBL
	rlca			;53df   ; cuatro giros: bits 6 y 7 a los bits 2 y 3
	rlca			;53e0
	rlca			;53e1
	rlca			;53e2   ; al nibble alto
	and 00ch		;53e3   ; la secundaria de la pagina 3
	or c			;53e5   ; junta las dos
	ret			;53e6
pon_banco_rom_b7:		; Original de la rutina que corre en F080: pone el banco A en 0x8000
	di			;53e7
	ld (07000h),a		;53e8   ; registro del mapper ASCII de 16 KB
	ei			;53eb
	ret			;53ec
sigue_init_b7:		; Pantalla, sonido y a la presentacion
	call 0003bh		;53ed   ; BIOS INITIO - Initialises the device | INITIO: el PSG, como recien encendido
	call prepara_vdp_b7		;53f0   ; puertos y registros del VDP
	ld e,0bfh		;53f3   ; 0BFh: ningun canal suena
	ld a,007h		;53f5   ; registro 7, el mezclador
	call 00093h		;53f7   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	call borra_pantalla_b7		;53fa   ; pantalla apagada y llena de fondo
	jp entrada_inicio		;53fd   ; y al banco 7
entrada_inicio:		; Tres puertas: la presentacion...
	jp presentacion		;5400   ; Portada, personajes y, si nadie toca nada, la demostracion
entrada_mate:		; ...la escena del mate...
	jp fin_de_partida_b7		;5403   ; Tras el mate o la rendicion
entrada_menu:		; ...y el menu
	jp menu_directo		;5406   ; Entra por el menu, sin portada
apunta_rom_b7:		; Direccion de 18 bits A:HL de la ROM: pone su banco y deja HL en 0x8000-0xBFFF
	rlc h		;5409   ; los dos bits altos de H...
	rla			;540b   ; ...pasan a A: el numero de banco
	rlc h		;540c
	rla			;540e
	rrc h		;540f   ; H vuelve a su sitio
	rrc h		;5411
	ld (0c003h),a		;5413   ; el banco pedido
	push bc			;5416
	push de			;5417
	push hl			;5418
	call 0f080h		;5419   ; pone el banco
	ld a,(0c000h)		;541c   ; la ranura del cartucho
	ld h,080h		;541f
	call 00024h		;5421   ; BIOS ENASLT - Switches to specified slot and page definitively | el cartucho en 0x8000
	ei			;5424
	pop hl			;5425
	pop de			;5426
	pop bc			;5427
	ld a,h			;5428   ; quita los dos bits altos...
	and 03fh		;5429
	or 080h		;542b   ; ...y los cambia por los de la ventana 0x8000
	ld h,a			;542d
	ret			;542e
vuelve_banco1_b7:		; Deja el banco 1 (la maquina de pensar) en 0x8000
	ld a,(0c000h)		;542f   ; la ranura del cartucho
	ld h,080h		;5432   ; en 0x8000
	call 00024h		;5434   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	ld a,001h		;5437   ; banco 1
	ld (07000h),a		;5439   ; el registro del mapper para 0x8000
	ei			;543c
	ret			;543d

; ----------------------------------------------------------------------
; Sin llamadas en este banco: el banco 7 tiene una igual (543E) que es la que se usa
; ----------------------------------------------------------------------
lee_seguido_b00_b7:		; Lee un byte de la ROM y salta al banco siguiente al llegar a 0xC000
	ld a,(de)			;543e   ; el byte
	inc de			;543f
	inc e			;5440
	dec e			;5441
	ret nz			;5442   ; no se ha cambiado de pagina
	ld e,a			;5443
	ld a,d			;5444
	cp 0c0h		;5445   ; fin de la ventana?
	ld a,e			;5447
	ld e,000h		;5448
	ret nz			;544a
	ld e,a			;544b
	ld a,(0c003h)		;544c   ; el banco siguiente
	inc a			;544f
	ld (0c003h),a		;5450   ; el banco puesto por la lectura de graficos
	call 0f080h		;5453   ; pone el banco A en 0x8000
	ld a,e			;5456
	ld de,08000h		;5457   ; sigue al principio de la ventana
	ret			;545a
azar_b7:		; A = numero al azar; semilla = semilla x 3D09h - 1
	push bc			;545b
	push de			;545c
	push hl			;545d
	ld hl,(0c004h)		;545e   ; la semilla del azar
	ld de,03d09h		;5461   ; 15.625
	call multiplica_b7		;5464   ; HL x DE
	dec hl			;5467   ; menos uno
	ld (0c004h),hl		;5468   ; la semilla del azar
	ld a,l			;546b   ; el byte bajo es el resultado
	pop hl			;546c
	pop de			;546d
	pop bc			;546e
	ret			;546f
multiplica_b7:		; HL = HL x DE, 16 bits
	ld b,h			;5470   ; el multiplicando en BC
	ld c,l			;5471
	ld hl,00000h		;5472   ; el total
	ld a,d			;5475   ; primero el byte alto del multiplicador
	or a			;5476   ; cero?
	call nz,multiplica_byte_b7		;5477   ; si no es cero, sus ocho bits
	ld a,e			;547a   ; y luego el bajo
multiplica_byte_b7:		; Ocho pasos iguales, desenrollados: dobla y suma si el bit esta a uno
	add hl,hl			;547b
	rla			;547c   ; bit alto fuera
	jr nc,L_5480		;547d
	add hl,bc			;547f   ; suma
L_5480:
	add hl,hl			;5480
	rla			;5481
	jr nc,L_5485		;5482
	add hl,bc			;5484
L_5485:
	add hl,hl			;5485
	rla			;5486
	jr nc,L_548A		;5487
	add hl,bc			;5489
L_548A:
	add hl,hl			;548a
	rla			;548b
	jr nc,L_548F		;548c
	add hl,bc			;548e
L_548F:
	add hl,hl			;548f
	rla			;5490
	jr nc,L_5494		;5491
	add hl,bc			;5493
L_5494:
	add hl,hl			;5494
	rla			;5495
	jr nc,L_5499		;5496
	add hl,bc			;5498
L_5499:
	add hl,hl			;5499
	rla			;549a
	jr nc,L_549E		;549b
	add hl,bc			;549d
L_549E:
	add hl,hl			;549e
	rla			;549f
	jr nc,L_54A3		;54a0
	add hl,bc			;54a2
L_54A3:
	ret			;54a3
enciende_pantalla_b7:		; Pantalla y sprites a la vista
	push af			;54a4
	push bc			;54a5
	ld a,(0f3e0h)		;54a6   ; copia de R#1
	set 6,a		;54a9   ; bit 6: imagen encendida
	ld c,001h		;54ab   ; R#1
	ld b,a			;54ad
	call 00047h		;54ae   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,(0ffe7h)		;54b1   ; copia de R#8
	res 1,a		;54b4   ; bit 1 a cero: sprites encendidos
	ld c,008h		;54b6   ; R#8
	ld b,a			;54b8
	call 00047h		;54b9   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop bc			;54bc
	pop af			;54bd
	ret			;54be
apaga_pantalla_b7:		; Sprites y pantalla fuera
	push af			;54bf
	push bc			;54c0
	ld a,(0ffe7h)		;54c1   ; copia de R#8
	set 1,a		;54c4   ; bit 1: sin sprites
	ld c,008h		;54c6   ; R#8
	ld b,a			;54c8
	call 00047h		;54c9   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,(0f3e0h)		;54cc   ; copia de R#1
	res 6,a		;54cf   ; bit 6 a cero: pantalla apagada
	ld c,001h		;54d1   ; R#1
	ld b,a			;54d3
	call 00047h		;54d4   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	pop bc			;54d7
	pop af			;54d8
	ret			;54d9
borra_pantalla_b7:		; Llena la pantalla de color 0 y quita los sprites
	call apaga_pantalla_b7		;54da   ; Sprites y pantalla fuera
	ld a,(0f3dfh)		;54dd   ; copia de R#0
	bit 3,a		;54e0   ; bit 3: SCREEN 8
	ld bc,06a00h		;54e2   ; 212 lineas de 128 bytes
	jr z,borra_pantalla_ya_b7		;54e5   ; Llena BC bytes de VRAM desde 0
	ld bc,0d400h		;54e7   ; en SCREEN 8, de 256 bytes
borra_pantalla_ya_b7:		; Llena BC bytes de VRAM desde 0
	ld hl,00000h		;54ea   ; desde la VRAM 0x0000
	xor a			;54ed
	call 0016bh		;54ee   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	jp quita_sprites_b7		;54f1   ; Aparta los 32 sprites y olvida sus colores
prepara_vdp_b7:		; Fabrica en F090 las rutinas de E/S del VDP con los puertos que dice la BIOS y entra en SCREEN 5
	ld a,0c9h		;54f4   ; `ret`, para rematar cada una
	ld de,(00006h)		;54f6   ; E = puerto de lectura, D = puerto de escritura
	ld l,0d3h		;54fa   ; 0D3h: `out (n),a`
	ld h,d			;54fc
	ld (0f090h),hl		;54fd   ; F090: escribir en la VRAM
	ld (0f092h),a		;5500   ; su `ret`
	inc d			;5503   ; puerto siguiente
	ld h,d			;5504
	ld (0f096h),hl		;5505   ; F096: escribir en los registros
	ld (0f098h),a		;5508   ; su `ret`
	inc d			;550b
	ld h,d			;550c
	ld (0f099h),hl		;550d   ; F099: escribir en la paleta
	ld (0f09bh),a		;5510   ; su `ret`
	ld l,0dbh		;5513   ; 0DBh: `in a,(n)`
	ld h,e			;5515
	ld (0f093h),hl		;5516   ; F093: leer de la VRAM
	ld (0f095h),a		;5519   ; su `ret`
	inc e			;551c
	ld h,e			;551d
	ld (0f09ch),hl		;551e   ; F09C: leer el estado
	ld (0f09eh),a		;5521   ; su `ret`
	ld a,005h		;5524   ; SCREEN 5
	call 0005fh		;5526   ; BIOS CHGMOD - Switches to given screen mode | CHGMOD: SCREEN 5
	xor a			;5529   ; pagina 0...
	ld (0faf5h),a		;552a   ; se ve
	ld (0faf6h),a		;552d   ; y se pinta
	ld ix,0013dh		;5530   ; SETPAG de la SUB-ROM
	call 0015fh		;5534   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	ld de,00000h		;5537   ; color 0...
	xor a			;553a   ; ...negro
	ld ix,0014dh		;553b   ; SETPLT
	call 0015fh		;553f   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	ld c,007h		;5542   ; borde de color 0
	ld b,000h		;5544   ; valor 0x00
	call 00047h		;5546   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,(0ffe7h)		;5549   ; copia de R#8
	set 5,a		;554c   ; bit 5: el color 0 tambien se pinta
	ld c,008h		;554e   ; R#8
	ld b,a			;5550
	call 00047h		;5551   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	call apaga_pantalla_b7		;5554   ; Sprites y pantalla fuera
	ld a,(0ffe8h)		;5557   ; copia de R#9
	set 7,a		;555a
	ld c,009h		;555c   ; bit 7: 212 lineas
	ld b,a			;555e
	call 00047h		;555f   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld c,012h		;5562   ; R#18: centra la imagen
	ld b,00dh		;5564   ; valor 0x0D
	call 00047h		;5566   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,(0f3e0h)		;5569   ; copia de R#1
	res 0,a		;556c   ; bit 0 a cero: sprites sin ampliar
	ld c,001h		;556e   ; R#1
	ld b,a			;5570
	call 00047h		;5571   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,(0f3e0h)		;5574   ; copia de R#1
	set 1,a		;5577   ; bit 1: sprites de 16x16
	ld c,001h		;5579   ; R#1
	ld b,a			;557b
	call 00047h		;557c   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld c,005h		;557f   ; los atributos de los sprites, en 7600
	ld b,0efh		;5581   ; valor 0xEF
	call 00047h		;5583   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld c,00bh		;5586   ; R#11
	ld b,000h		;5588   ; y sus colores, en 7400
	call 00047h		;558a   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld c,006h		;558d   ; R#6
	ld b,00fh		;558f   ; los dibujos de los sprites, en 7800
	call 00047h		;5591   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld bc,0ffffh		;5594   ; 0xFFFF bytes
	ld hl,00000h		;5597   ; borra los 64 KB de la pagina
	xor a			;559a
	call 0016bh		;559b   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	ld hl,escribe_b7		;559e   ; no se usa: HL apuntaba a la rutina siguiente
	ld d,000h		;55a1   ; desde el color 0
paleta_negra_b7:		; Los 16 colores, a negro
	xor a			;55a3
	ld e,000h		;55a4   ; nada de verde
	ld ix,0014dh		;55a6   ; SETPLT, elige el color 0...
	call 0015fh		;55aa   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	inc d			;55ad
paleta_negra_color_b7:		; ...y los demas van seguidos por el puerto de la paleta
	xor a			;55ae   ; rojo y azul
	call 0f099h		;55af   ; a la paleta
	xor a			;55b2   ; verde
	call 0f099h		;55b3   ; a la paleta
	inc d			;55b6
	ld a,d			;55b7
	cp 010h		;55b8   ; quince colores
	jr nz,paleta_negra_color_b7		;55ba   ; ...y los demas van seguidos por el puerto de la paleta
	ret			;55bc

; ----------------------------------------------------------------------
; Las letras: 8x8 puntos a un bit; en SCREEN 5 salen a mitad de ancho
; ----------------------------------------------------------------------
escribe_b7:		; Escribe en la VRAM el texto HL: dos bytes de posicion y las letras hasta un cero
	ld e,(hl)			;55bd   ; direccion de la VRAM
	inc hl			;55be
	ld d,(hl)			;55bf
	inc hl			;55c0
	ex de,hl			;55c1
escribe_letra_b7:		; Letra a letra
	ld a,(de)			;55c2
	or a			;55c3   ; el cero acaba
	ret z			;55c4
	call letra_b7		;55c5   ; Pinta la letra A en la direccion HL de la VRAM y deja HL en la siguiente
	inc de			;55c8
	jr escribe_letra_b7		;55c9
letra_b7:		; Pinta la letra A en la direccion HL de la VRAM y deja HL en la siguiente
	push de			;55cb
	or a			;55cc   ; cero?
	jr z,letra_dibujo_b7		;55cd   ; Busca su dibujo, 8 bytes
	sub 020h		;55cf   ; el primer dibujo es el del espacio
letra_dibujo_b7:		; Busca su dibujo, 8 bytes
	ex de,hl			;55d1
	ld l,a			;55d2
	ld h,000h		;55d3
	add hl,hl			;55d5   ; por ocho
	add hl,hl			;55d6
	add hl,hl			;55d7   ; por 8
	ld bc,057a5h		;55d8   ; los dibujos de las letras
	add hl,bc			;55db
	ex de,hl			;55dc
	ld a,(0c006h)		;55dd   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	and 00fh		;55e0   ; el color
	ld b,a			;55e2
	rlca			;55e3   ; los dos puntos de cada byte, del mismo color
	rlca			;55e4
	rlca			;55e5
	rlca			;55e6   ; al nibble alto
	or b			;55e7
	ld (0c009h),a		;55e8   ; el color, en los dos puntos del byte
	ld a,(0c006h)		;55eb   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	and 080h		;55ee   ; bit 7: letra en negativo
	jr z,letra_negativo_b7		;55f0   ; Apunta si va en negativo
	ld a,0ffh		;55f2   ; 0FFh: ninguno
letra_negativo_b7:		; Apunta si va en negativo
	ld (0c007h),a		;55f4   ; letra en negativo
	ld a,(0c006h)		;55f7   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	and 040h		;55fa   ; bit 6: letra de doble alto
	jr z,letra_doble_b7		;55fc   ; Apunta si va a doble alto
	ld a,0ffh		;55fe   ; 0FFh: ninguno
letra_doble_b7:		; Apunta si va a doble alto
	ld (0c008h),a		;5600   ; letra de doble alto
	push hl			;5603
	ld b,008h		;5604   ; ocho filas
letra_fila_b7:		; Una fila del dibujo
	call 00171h		;5606   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ex de,hl			;5609
	ld c,(hl)			;560a   ; la fila del dibujo
	call punto_letra_b7		;560b   ; dos puntos
	call 0f090h		;560e   ; a la VRAM
	call punto_letra_b7		;5611   ; dos mas
	call 0f090h		;5614   ; a la VRAM
	call punto_letra_b7		;5617   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;561a   ; a la VRAM
	call punto_letra_b7		;561d   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;5620   ; a la VRAM
	ld a,(0f3dfh)		;5623   ; en SCREEN 8 van ocho bytes por letra
	bit 3,a		;5626
	jr z,letra_repite_b7		;5628   ; Con doble alto, la fila sale dos veces
	call punto_letra_b7		;562a   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;562d   ; a la VRAM
	call punto_letra_b7		;5630   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;5633   ; a la VRAM
	call punto_letra_b7		;5636   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;5639   ; a la VRAM
	call punto_letra_b7		;563c   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;563f   ; a la VRAM
letra_repite_b7:		; Con doble alto, la fila sale dos veces
	ex de,hl			;5642
	ld a,(0c008h)		;5643   ; letra de doble alto
	or a			;5646   ; cero?
	jr z,letra_baja_b7		;5647   ; Fila siguiente
	inc h			;5649   ; en SCREEN 8 la linea de abajo esta a 256 bytes
	ld a,(0f3dfh)		;564a   ; copia de R#0
	bit 3,a		;564d
	jr nz,letra_repite_ya_b7		;564f   ; La misma fila otra vez
	dec h			;5651   ; y en SCREEN 5, a 128
	ld a,080h		;5652
	add a,l			;5654   ; suma A a HL
	ld l,a			;5655
	jr nc,letra_repite_ya_b7		;5656   ; La misma fila otra vez
	inc h			;5658   ; con el
letra_repite_ya_b7:		; La misma fila otra vez
	call 00171h		;5659   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ex de,hl			;565c
	ld c,(hl)			;565d
	call punto_letra_b7		;565e   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;5661   ; a la VRAM
	call punto_letra_b7		;5664   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;5667   ; a la VRAM
	call punto_letra_b7		;566a   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;566d   ; a la VRAM
	call punto_letra_b7		;5670   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;5673   ; a la VRAM
	ld a,(0f3dfh)		;5676   ; copia de R#0
	bit 3,a		;5679
	jr z,L_5695		;567b
	call punto_letra_b7		;567d   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;5680   ; a la VRAM
	call punto_letra_b7		;5683   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;5686   ; a la VRAM
	call punto_letra_b7		;5689   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;568c   ; a la VRAM
	call punto_letra_b7		;568f   ; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	call 0f090h		;5692   ; a la VRAM
L_5695:
	ex de,hl			;5695
letra_baja_b7:		; Fila siguiente
	inc de			;5696
	inc h			;5697
	ld a,(0f3dfh)		;5698   ; copia de R#0
	bit 3,a		;569b
	jr nz,letra_sigue_b7		;569d   ; Ocho filas y a la letra de al lado
	dec h			;569f
	ld a,080h		;56a0
	add a,l			;56a2   ; suma A a HL
	ld l,a			;56a3
	jr nc,letra_sigue_b7		;56a4   ; Ocho filas y a la letra de al lado
	inc h			;56a6   ; con el
letra_sigue_b7:		; Ocho filas y a la letra de al lado
	dec b			;56a7
	jp nz,letra_fila_b7		;56a8   ; Una fila del dibujo
	pop hl			;56ab
	ld a,(0f3dfh)		;56ac   ; copia de R#0
	bit 3,a		;56af
	ld a,004h		;56b1   ; cuatro bytes mas a la derecha en SCREEN 5
	jr z,L_56B7		;56b3
	ld a,008h		;56b5   ; ocho en SCREEN 8
L_56B7:
	add a,l			;56b7   ; suma A a HL
	ld l,a			;56b8
	jr nc,L_56BC		;56b9   ; sin acarreo
	inc h			;56bb   ; con el
L_56BC:
	pop de			;56bc
	ret			;56bd
punto_letra_b7:		; A = el byte de VRAM de los dos puntos siguientes del dibujo C
	ld a,(0c007h)		;56be   ; letra en negativo
	or a			;56c1   ; cero?
	jr nz,punto_negativo_b7		;56c2   ; Lo mismo con tinta y fondo cambiados
	ld a,(0f3dfh)		;56c4   ; copia de R#0
	bit 3,a		;56c7
	jr nz,punto_sc8_b7		;56c9   ; En SCREEN 8 cada punto es un byte
	ld a,c			;56cb   ; saca dos bits de C
	rrc c		;56cc
	rrc c		;56ce
	and 003h		;56d0
	jr nz,punto_uno_b7		;56d2   ; ningun punto encendido
	xor a			;56d4
	ret			;56d5
punto_uno_b7:		; Solo el de la derecha, o el de la izquierda
	dec a			;56d6
	jr nz,punto_dos_b7		;56d7   ; Los dos encendidos, o solo el derecho
	ld a,(0c009h)		;56d9   ; el color, en los dos puntos del byte
	and 0f0h		;56dc   ; el punto izquierdo
	ret			;56de
punto_dos_b7:		; Los dos encendidos, o solo el derecho
	dec a			;56df
	ld a,(0c009h)		;56e0   ; el color, en los dos puntos del byte
	ret nz			;56e3   ; los dos
	and 00fh		;56e4   ; el punto derecho
	ret			;56e6
punto_sc8_b7:		; En SCREEN 8 cada punto es un byte
	rrc c		;56e7   ; un bit
	ld a,000h		;56e9   ; apagado
	ret nc			;56eb
	dec a			;56ec   ; 0FFh: blanco
	ret			;56ed
punto_negativo_b7:		; Lo mismo con tinta y fondo cambiados
	ld a,(0f3dfh)		;56ee   ; copia de R#0
	bit 3,a		;56f1
	jr nz,punto_neg_sc8_b7		;56f3   ; El negativo en SCREEN 8
	ld a,c			;56f5
	rrc c		;56f6
	rrc c		;56f8
	and 003h		;56fa
	jr nz,punto_neg_uno_b7		;56fc   ; Tinta solo a la izquierda
	ld a,(0c009h)		;56fe   ; ninguno: todo tinta
	ret			;5701
punto_neg_uno_b7:		; Tinta solo a la izquierda
	dec a			;5702
	jr nz,punto_neg_dos_b7		;5703   ; Tinta solo a la derecha
	ld a,(0c009h)		;5705   ; el color, en los dos puntos del byte
	and 0f0h		;5708   ; el nibble alto
	ret			;570a
punto_neg_dos_b7:		; Tinta solo a la derecha
	dec a			;570b
	ld a,000h		;570c
	ret nz			;570e
	ld a,(0c009h)		;570f   ; el color, en los dos puntos del byte
	and 00fh		;5712   ; el nibble bajo
	ret			;5714
punto_neg_sc8_b7:		; El negativo en SCREEN 8
	rrc c		;5715
	ld a,000h		;5717
	ret c			;5719
	dec a			;571a
	ret			;571b

; ----------------------------------------------------------------------
; Los mandos: espacio, disparos, palancas y cursores en un solo byte
; ----------------------------------------------------------------------
hay_boton_b7:		; Z si se pulsa espacio o el disparo de cualquiera de los dos mandos
	ld a,(0c00ah)		;571c   ; el mando 1
	bit 4,a		;571f   ; bit 4: disparo
	ret z			;5721
	ld a,(0c00bh)		;5722   ; el mando 2
	bit 4,a		;5725
	ret z			;5727
	ld a,(0c038h)		;5728   ; fila 8 del teclado
	bit 0,a		;572b   ; bit 0 de la fila 8: espacio
	ret			;572d
lee_mando_b7:		; Deja en C00C el mando del jugador: bits 0-3 las direcciones, 4 elegir, 5 deshacer (a cero, pulsado)
	push af			;572e   ; guarda los registros
	push bc			;572f
	push de			;5730
	ld a,(0c00ah)		;5731   ; primero el mando 1
	call mando_movido_b7		;5734   ; Acarreo si el mando A tiene algo pulsado
	jr c,lee_mando_filtra_b7		;5737   ; Con el tablero normal el mando se repite
	ld a,(0c00bh)		;5739   ; luego el 2
	call mando_movido_b7		;573c   ; Acarreo si el mando A tiene algo pulsado
	jr c,lee_mando_filtra_b7		;573f   ; Con el tablero normal el mando se repite
	call lee_teclado_b7		;5741   ; y si ninguno se mueve, el teclado
lee_mando_filtra_b7:		; Con el tablero normal el mando se repite; con los otros dos, un paso por pulsacion
	cpl			;5744   ; a cero, pulsado
	and 03fh		;5745
	ld c,a			;5747
	ld a,(0c3ffh)		;5748   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	or a			;574b   ; tablero normal?
	jr nz,L_5766		;574c
	ld a,(0c00dh)		;574e   ; lo pulsado la vez anterior
	or c			;5751   ; el de la vez anterior
	and 010h		;5752
	jr nz,lee_mando_nuevo_b7		;5754   ; disparo recien apretado?
	ld a,c			;5756
	set 4,a		;5757
	jr lee_mando_fin_b7		;5759   ; no: como si no lo estuviera
lee_mando_nuevo_b7:		; Apunta la pulsacion
	ld a,c			;575b
	ld (0c00dh),a		;575c   ; lo pulsado la vez anterior
lee_mando_fin_b7:		; Deja el resultado
	ld (0c00ch),a		;575f   ; lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado
	pop de			;5762   ; y los devuelve
	pop bc			;5763
	pop af			;5764
	ret			;5765
L_5766:
	ld a,(0c00dh)		;5766   ; lo pulsado la vez anterior
	cp c			;5769   ; igual que la vez anterior?
	jr nz,lee_mando_nuevo_b7		;576a   ; es distinto: vale
	ld a,03fh		;576c   ; 3Fh: nada pulsado
	jr lee_mando_fin_b7		;576e
lee_teclado_b7:		; Los cursores, espacio y DEL, con el mismo reparto de bits que el mando
	ld a,(0c038h)		;5770   ; fila 8 del teclado
	ld b,000h		;5773
	bit 5,a		;5775   ; bit 5: arriba
	jr nz,teclado_abajo_b7		;5777   ; Cursor abajo
	set 0,b		;5779   ; direccion 0
teclado_abajo_b7:		; Cursor abajo
	bit 6,a		;577b   ; bit 6: abajo
	jr nz,teclado_izquierda_b7		;577d   ; Cursor a la izquierda
	set 1,b		;577f
teclado_izquierda_b7:		; Cursor a la izquierda
	bit 4,a		;5781   ; bit 4: izquierda
	jr nz,teclado_derecha_b7		;5783   ; Cursor a la derecha
	set 2,b		;5785
teclado_derecha_b7:		; Cursor a la derecha
	bit 7,a		;5787   ; bit 7: derecha
	jr nz,teclado_espacio_b7		;5789   ; El espacio hace de disparo
	set 3,b		;578b
teclado_espacio_b7:		; El espacio hace de disparo
	bit 0,a		;578d   ; bit 0: espacio
	jr nz,teclado_del_b7		;578f   ; DEL hace de segundo disparo
	set 4,b		;5791
teclado_del_b7:		; DEL hace de segundo disparo
	bit 3,a		;5793   ; bit 3: DEL
	jr nz,teclado_fin_b7		;5795   ; Lo devuelve en A
	set 5,b		;5797   ; deshacer
teclado_fin_b7:		; Lo devuelve en A
	ld a,b			;5799
	ret			;579a
mando_movido_b7:		; Acarreo si el mando A tiene algo pulsado
	cpl			;579b   ; a uno, pulsado
	and 03fh		;579c   ; seis bits: cuatro direcciones y dos disparos
	ld b,a			;579e
	ld a,000h		;579f
	ret z			;57a1
	ld a,b			;57a2
	scf			;57a3
	ret			;57a4

; ----------------------------------------------------------------------
; DATOS letras_b00_b7: Los dibujos de las letras, del espacio en adelante: 96
;   de 8 bytes a un bit por punto
;   0x57a5..0x5aa5  (768 bytes)
DATA_letras_b00_b7:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 57a5  ........
	defb 00ch,00ch,00ch,00ch,000h,00ch,00ch,000h	; 57ad  ........
	defb 036h,024h,012h,000h,000h,000h,000h,000h	; 57b5  6$......
	defb 016h,03fh,03fh,016h,016h,03fh,016h,000h	; 57bd  .??..?..
	defb 008h,03ch,00ah,01ch,028h,01eh,008h,000h	; 57c5  .<..(...
	defb 000h,023h,013h,008h,004h,032h,031h,000h	; 57cd  .#...21.
	defb 01eh,027h,00eh,007h,037h,027h,01eh,000h	; 57d5  .'..7'..
	defb 00ch,008h,004h,000h,000h,000h,000h,000h	; 57dd  ........
	defb 018h,01ch,00eh,006h,00eh,01ch,018h,000h	; 57e5  ........
	defb 006h,00eh,01ch,018h,01ch,00eh,006h,000h	; 57ed  ........
	defb 00ch,02dh,01eh,03fh,01eh,02dh,00ch,000h	; 57f5  .-.?.-..
	defb 000h,000h,00ch,01eh,01eh,00ch,000h,000h	; 57fd  ........
	defb 000h,000h,000h,000h,000h,00ch,008h,004h	; 5805  ........
	defb 000h,000h,000h,03eh,03eh,000h,000h,000h	; 580d  ...>>...
	defb 000h,000h,000h,000h,000h,006h,006h,000h	; 5815  ........
	defb 040h,020h,010h,008h,004h,002h,001h,000h	; 581d  @ ......
	defb 01ch,026h,063h,063h,063h,032h,01ch,000h	; 5825  .&ccc2..
	defb 018h,01ch,018h,018h,018h,018h,07eh,000h	; 582d  ......~.
	defb 03eh,063h,070h,038h,01eh,007h,07fh,000h	; 5835  >cp8....
	defb 07eh,030h,018h,03ch,060h,063h,03eh,000h	; 583d  ~0.<`c>.
	defb 038h,03ch,036h,033h,07fh,030h,030h,000h	; 5845  8<63.00.
	defb 03eh,002h,03eh,060h,060h,063h,03eh,000h	; 584d  >.>``c>.
	defb 03ch,006h,003h,03fh,063h,063h,03eh,000h	; 5855  <..?cc>.
	defb 07fh,063h,030h,018h,00ch,00ch,00ch,000h	; 585d  .c0.....
	defb 01eh,023h,027h,01eh,079h,061h,03eh,000h	; 5865  .#'.ya>.
	defb 03eh,063h,063h,07eh,060h,030h,01eh,000h	; 586d  >cc~`0..
	defb 000h,006h,006h,000h,006h,006h,000h,000h	; 5875  ........
	defb 000h,006h,006h,000h,006h,004h,002h,000h	; 587d  ........
	defb 030h,038h,01ch,00eh,01ch,038h,030h,000h	; 5885  08...80.
	defb 000h,000h,03eh,03eh,000h,03eh,03eh,000h	; 588d  ..>>.>>.
	defb 007h,00eh,01ch,00ch,00eh,007h,003h,000h	; 5895  ........
	defb 01eh,039h,038h,038h,01ch,000h,01ch,000h	; 589d  .988....
	defb 03eh,042h,0d9h,085h,085h,0d9h,042h,03eh	; 58a5  >B....B>
	defb 01eh,03fh,039h,039h,03fh,039h,039h,000h	; 58ad  .?99?99.
	defb 01fh,027h,027h,01fh,027h,027h,01fh,000h	; 58b5  .''.''..
	defb 01eh,027h,007h,007h,007h,027h,01eh,000h	; 58bd  .'...'..
	defb 01fh,027h,027h,027h,027h,027h,01fh,000h	; 58c5  .'''''..
	defb 03eh,007h,007h,01fh,007h,007h,03eh,000h	; 58cd  >.....>.
	defb 03eh,007h,007h,01fh,007h,007h,007h,000h	; 58d5  >.......
	defb 01eh,027h,007h,007h,037h,027h,01eh,000h	; 58dd  .'..7'..
	defb 027h,027h,027h,03fh,027h,027h,027h,000h	; 58e5  '''?'''.
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,000h	; 58ed  ........
	defb 038h,038h,038h,038h,038h,03ah,01ch,000h	; 58f5  88888:..
	defb 027h,027h,017h,00fh,017h,027h,027h,000h	; 58fd  ''...''.
	defb 007h,007h,007h,007h,007h,007h,03fh,000h	; 5905  ......?.
	defb 016h,03fh,02bh,02bh,02bh,02bh,02bh,000h	; 590d  .?+++++.
	defb 01eh,027h,027h,027h,027h,027h,027h,000h	; 5915  .''''''.
	defb 01eh,027h,027h,027h,027h,027h,01eh,000h	; 591d  .'''''..
	defb 01fh,027h,027h,01fh,007h,007h,007h,000h	; 5925  .''.....
	defb 01eh,027h,027h,027h,027h,027h,01eh,020h	; 592d  .'''''.
	defb 01fh,027h,027h,01fh,027h,027h,027h,000h	; 5935  .''.'''.
	defb 01eh,023h,00fh,01eh,03ch,031h,01eh,000h	; 593d  .#..<1..
	defb 03eh,01ch,01ch,01ch,01ch,01ch,01ch,000h	; 5945  >.......
	defb 027h,027h,027h,027h,027h,027h,01eh,000h	; 594d  ''''''..
	defb 027h,027h,027h,01eh,01eh,01eh,00ch,000h	; 5955  '''.....
	defb 035h,035h,035h,035h,035h,03fh,01ah,000h	; 595d  55555?..
	defb 027h,027h,027h,01eh,027h,027h,027h,000h	; 5965  '''.'''.
	defb 027h,027h,027h,03eh,01ch,01ch,01ch,000h	; 596d  '''>....
	defb 03fh,038h,018h,00ch,006h,007h,03fh,000h	; 5975  ?8....?.
	defb 03ch,00eh,00eh,00eh,00eh,00eh,00eh,03ch	; 597d  <......<
	defb 001h,002h,004h,008h,010h,020h,040h,000h	; 5985  ..... @.
	defb 01eh,038h,038h,038h,038h,038h,035h,01eh	; 598d  .888885.
	defb 000h,000h,004h,00eh,013h,000h,000h,000h	; 5995  ........
	defb 000h,000h,000h,000h,000h,000h,07fh,000h	; 599d  ........
	defb 00ch,00ch,004h,008h,000h,000h,000h,000h	; 59a5  ........
	defb 000h,000h,01eh,039h,039h,039h,036h,000h	; 59ad  ...9996.
	defb 007h,007h,01fh,027h,027h,027h,01eh,000h	; 59b5  ...'''..
	defb 000h,000h,01eh,027h,007h,027h,01eh,000h	; 59bd  ...'.'..
	defb 038h,038h,03eh,039h,039h,039h,01eh,000h	; 59c5  88>999..
	defb 000h,000h,01eh,027h,01fh,007h,03eh,000h	; 59cd  ...'..>.
	defb 01ch,02eh,00eh,03eh,00eh,00eh,00eh,000h	; 59d5  ...>....
	defb 000h,000h,01eh,039h,039h,03eh,038h,01fh	; 59dd  ...99>8.
	defb 007h,007h,007h,01fh,027h,027h,027h,000h	; 59e5  ....'''.
	defb 01ch,000h,01ch,01ch,01ch,01ch,01ch,000h	; 59ed  ........
	defb 038h,000h,038h,038h,038h,038h,03ah,01ch	; 59f5  8.8888:.
	defb 007h,027h,027h,01fh,027h,027h,027h,000h	; 59fd  .''.'''.
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,000h	; 5a05  ........
	defb 000h,000h,016h,03fh,02bh,02bh,02bh,000h	; 5a0d  ...?+++.
	defb 000h,000h,01eh,027h,027h,027h,027h,000h	; 5a15  ...''''.
	defb 000h,000h,01eh,027h,027h,027h,01eh,000h	; 5a1d  ...'''..
	defb 000h,000h,01fh,027h,027h,027h,01fh,007h	; 5a25  ...'''..
	defb 000h,000h,03eh,039h,039h,039h,03eh,038h	; 5a2d  ..>999>8
	defb 000h,000h,01ch,02eh,00eh,00eh,00eh,000h	; 5a35  ........
	defb 000h,000h,01eh,023h,00ch,031h,01eh,000h	; 5a3d  ...#.1..
	defb 00eh,00eh,03eh,00eh,00eh,02eh,01ch,000h	; 5a45  ..>.....
	defb 000h,000h,027h,027h,027h,027h,01eh,000h	; 5a4d  ..''''..
	defb 000h,000h,027h,027h,016h,016h,00ch,000h	; 5a55  ..''....
	defb 000h,000h,035h,035h,035h,03fh,01ah,000h	; 5a5d  ..555?..
	defb 000h,000h,027h,027h,01eh,027h,027h,000h	; 5a65  ..''.''.
	defb 000h,000h,039h,039h,039h,03eh,038h,01fh	; 5a6d  ..999>8.
	defb 018h,018h,07eh,018h,018h,018h,018h,000h	; 5a75  ..~.....
	defb 038h,03ch,00ch,00eh,00ch,00ch,03ch,038h	; 5a7d  8<....<8
	defb 008h,008h,008h,008h,008h,008h,008h,008h	; 5a85  ........
	defb 00eh,01eh,018h,038h,018h,018h,01eh,00eh	; 5a8d  ...8....
	defb 000h,000h,000h,026h,019h,000h,000h,000h	; 5a95  ...&....
	defb 018h,00ch,006h,03fh,006h,00ch,018h,000h	; 5a9d  ...?....

; ======================================================================
; CODIGO 0x5aa5..0x5d8b  (742 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Sin llamadas: una biblioteca de ordenes del VDP (rellenar, copiar) y otra manera de poner sprites
; ----------------------------------------------------------------------
sin_uso_rellena_b7:		; Orden 0C0h (HMMV): rellena un rectangulo. Nadie la llama
	di			;5aa5
	push bc			;5aa6
	ld c,011h		;5aa7   ; R#17...
	ld b,024h		;5aa9   ; ...apunta a R#36, el destino
	call escribe_registro_b7		;5aab   ; R#C = B, y la copia en RAM que lleva la BIOS
	pop bc			;5aae
	ld a,(00007h)		;5aaf   ; el puerto de escritura
	add a,003h		;5ab2   ; mas tres: el de registros indirectos
	ld c,a			;5ab4
	xor a			;5ab5
	out (c),h		;5ab6   ; X
	out (c),a		;5ab8
	out (c),l		;5aba   ; Y
	out (c),a		;5abc
	ld a,h			;5abe
	sub d			;5abf   ; ancho
	ld d,004h		;5ac0   ; hacia la derecha
	jp nc,L_5AC9		;5ac2
	ld d,000h		;5ac5
	neg		;5ac7   ; hacia la izquierda
L_5AC9:
	ld h,a			;5ac9
	ld a,l			;5aca
	sub e			;5acb   ; alto
	ld e,008h		;5acc
	jp nc,L_5AD5		;5ace
	ld e,000h		;5ad1
	neg		;5ad3   ; cambia el signo
L_5AD5:
	out (c),h		;5ad5
	ld h,a			;5ad7
	xor a			;5ad8
	out (c),a		;5ad9
	out (c),h		;5adb
	out (c),a		;5add
	out (c),b		;5adf   ; el color
	or d			;5ae1
	or e			;5ae2
	out (c),a		;5ae3   ; el sentido
	ld a,0c0h		;5ae5   ; 0C0h: HMMV
	out (c),a		;5ae7
	jp vdp_espera_b7		;5ae9   ; Espera a que el VDP acabe la orden
sin_uso_copia_y_b7:		; Orden 0E0h (YMMV): mueve filas. Nadie la llama
	di			;5aec
	push bc			;5aed
	ld c,011h		;5aee
	ld b,022h		;5af0   ; desde R#34
	call escribe_registro_b7		;5af2   ; R#C = B, y la copia en RAM que lleva la BIOS
	ld a,(00007h)		;5af5   ; el puerto de escritura del VDP
	add a,003h		;5af8
	ld c,a			;5afa
	xor a			;5afb
	out (c),l		;5afc
	out (c),a		;5afe
	ld a,l			;5b00
	sub e			;5b01
	ld e,008h		;5b02
	jp nc,L_5B0B		;5b04
	ld e,000h		;5b07
	neg		;5b09   ; cambia el signo
L_5B0B:
	ld l,a			;5b0b
	ld a,d			;5b0c
	or e			;5b0d
	pop de			;5b0e
	push af			;5b0f
	xor a			;5b10
	out (c),d		;5b11
	out (c),a		;5b13
	out (c),e		;5b15
	out (c),a		;5b17
	out (c),a		;5b19
	out (c),a		;5b1b
	out (c),l		;5b1d
	out (c),a		;5b1f
	out (c),a		;5b21
	pop af			;5b23
	out (c),a		;5b24
	ld a,0e0h		;5b26
sin_uso_lanza_b7:		; Manda la orden y espera
	out (c),a		;5b28   ; YMMV
	jr vdp_espera_b7		;5b2a
sin_uso_copia_b7:		; Orden 0D0h (HMMM) con el origen en BC. Nadie la llama
	di			;5b2c
	push bc			;5b2d
	jr sin_uso_copia_ya_b7		;5b2e
sin_uso_copia_2_b7:		; La misma, entrando por otro sitio
	di			;5b30
	push bc			;5b31
	ld l,c			;5b32
sin_uso_copia_ya_b7:		; Orden 0D0h: copia un rectangulo de VRAM a VRAM
	ld c,011h		;5b33
	ld b,020h		;5b35   ; desde R#32: origen, destino y tamano
	call escribe_registro_b7		;5b37   ; R#C = B, y la copia en RAM que lleva la BIOS
	ld a,(00007h)		;5b3a   ; el puerto de escritura del VDP
	add a,003h		;5b3d
	ld c,a			;5b3f
	xor a			;5b40
	out (c),h		;5b41
	out (c),a		;5b43
	out (c),l		;5b45
	out (c),a		;5b47
	ld a,h			;5b49
	sub d			;5b4a
	ld d,004h		;5b4b
	jr nc,L_5B53		;5b4d
	ld d,000h		;5b4f
	neg		;5b51   ; cambia el signo
L_5B53:
	ld h,a			;5b53
	ld a,l			;5b54
	sub e			;5b55
	ld e,008h		;5b56
	jr nc,L_5B5E		;5b58
	ld e,000h		;5b5a
	neg		;5b5c   ; cambia el signo
L_5B5E:
	ld l,a			;5b5e
	ld a,d			;5b5f
	or e			;5b60
	pop de			;5b61
	push af			;5b62
	xor a			;5b63
	out (c),d		;5b64
	out (c),a		;5b66
	out (c),e		;5b68
	out (c),a		;5b6a
	out (c),h		;5b6c
	out (c),a		;5b6e
	out (c),l		;5b70
	out (c),a		;5b72
	out (c),a		;5b74
	pop af			;5b76
	out (c),a		;5b77
	ld a,0d0h		;5b79   ; HMMM
	out (c),a		;5b7b
vdp_espera_b7:		; Espera a que el VDP acabe la orden
	push bc			;5b7d
vdp_espera_mas_b7:		; Mira el bit CE del registro de estado 2
	ld c,00fh		;5b7e   ; R#15...
	ld b,002h		;5b80   ; ...registro de estado 2
	call escribe_registro_b7		;5b82   ; R#C = B, y la copia en RAM que lleva la BIOS
	call 0f09ch		;5b85   ; lee el estado
	and 001h		;5b88   ; bit 0: orden en marcha
	jp nz,vdp_espera_mas_b7		;5b8a   ; Mira el bit CE del registro de estado 2
	ld c,00fh		;5b8d
	ld b,000h		;5b8f   ; deja el registro de estado 0
	call escribe_registro_b7		;5b91   ; R#C = B, y la copia en RAM que lleva la BIOS
	call 0f09ch		;5b94   ; lee el estado
	pop bc			;5b97
	ei			;5b98
	ret			;5b99
escribe_registro_b7:		; R#C = B, y la copia en RAM que lleva la BIOS
	ld a,b			;5b9a   ; el valor
	call 0f096h		;5b9b   ; al VDP
	ld a,c			;5b9e   ; el numero, con el bit 7
	or 080h		;5b9f
	call 0f096h		;5ba1   ; al VDP
	push hl			;5ba4
	ld hl,0f3dfh		;5ba5   ; copia de R#0
	ld a,c			;5ba8
	cp 008h		;5ba9
	jr c,L_5BB0		;5bab   ; del 8 en adelante, en FFE7
	ld hl,0ffe7h		;5bad   ; copia de R#8
L_5BB0:
	add a,l			;5bb0   ; suma A a HL
	ld l,a			;5bb1
	jr nc,L_5BB5		;5bb2   ; sin acarreo
	inc h			;5bb4   ; con el
L_5BB5:
	ld (hl),b			;5bb5
	pop hl			;5bb6
	ret			;5bb7

; ----------------------------------------------------------------------
; Sprites: cada uno, 4 bytes en 7600 y 16 de color en 7400
; ----------------------------------------------------------------------
pon_sprite_b7:		; Sprite A en Y = D, X = E, con el dibujo B y el color C
	push bc			;5bb8
	push de			;5bb9
	and 01fh		;5bba   ; 32 sprites
	push af			;5bbc
	add a,a			;5bbd   ; cuatro bytes cada uno
	add a,a			;5bbe   ; por 4
	ld hl,07600h		;5bbf   ; la tabla de atributos
	add a,l			;5bc2   ; suma A a HL
	ld l,a			;5bc3
	jr nc,pon_sprite_ya_b7		;5bc4   ; Escribe Y, X y dibujo
	inc h			;5bc6   ; con el
pon_sprite_ya_b7:		; Escribe Y, X y dibujo; el color, solo si ha cambiado
	call 00171h		;5bc7   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,d			;5bca   ; Y
	call 0f090h		;5bcb   ; a la VRAM
	ld a,e			;5bce   ; X
	call 0f090h		;5bcf   ; a la VRAM
	ld a,b			;5bd2   ; dibujo
	call 0f090h		;5bd3   ; a la VRAM
	pop af			;5bd6
	push af			;5bd7
	ld hl,0c00eh		;5bd8   ; el color que ya tenia
	add a,l			;5bdb   ; suma A a HL
	ld l,a			;5bdc
	jr nc,L_5BE0		;5bdd   ; sin acarreo
	inc h			;5bdf   ; con el
L_5BE0:
	ld a,(hl)			;5be0
	cp c			;5be1   ; igual?
	jr z,pon_sprite_fin_b7		;5be2   ; no hace falta
	ld (hl),c			;5be4
	pop af			;5be5
	ld l,a			;5be6
	ld h,000h		;5be7
	add hl,hl			;5be9
	add hl,hl			;5bea
	add hl,hl			;5beb
	add hl,hl			;5bec   ; 16 bytes de color
	ld de,07400h		;5bed   ; la tabla de colores
	add hl,de			;5bf0
	ld a,c			;5bf1
	ld bc,00010h		;5bf2   ; uno por linea
	call 0016bh		;5bf5   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	pop de			;5bf8
	pop bc			;5bf9
	ret			;5bfa
pon_sprite_fin_b7:		; Ya tenia ese color
	pop af			;5bfb
	pop de			;5bfc
	pop bc			;5bfd
	ret			;5bfe
sin_uso_sprite_colores_b7:		; Como 5BB8, pero con los 16 colores leidos de HL. Nadie la llama
	push bc			;5bff
	push de			;5c00
	push hl			;5c01
	and 01fh		;5c02
	push af			;5c04
	add a,a			;5c05
	add a,a			;5c06   ; por 4
	ld hl,07600h		;5c07   ; la VRAM 0x7600
	add a,l			;5c0a   ; suma A a HL
	ld l,a			;5c0b
	jr nc,L_5C0F		;5c0c   ; sin acarreo
	inc h			;5c0e   ; con el
L_5C0F:
	call 00171h		;5c0f   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,d			;5c12
	call 0f090h		;5c13   ; a la VRAM
	ld a,e			;5c16
	call 0f090h		;5c17   ; a la VRAM
	ld a,b			;5c1a
	call 0f090h		;5c1b   ; a la VRAM
	pop af			;5c1e
	ld l,a			;5c1f
	ld h,000h		;5c20
	add hl,hl			;5c22
	add hl,hl			;5c23
	add hl,hl			;5c24
	add hl,hl			;5c25   ; por 16
	ld de,07400h		;5c26
	add hl,de			;5c29
	call 00171h		;5c2a   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld b,010h		;5c2d
	pop hl			;5c2f
sin_uso_sprite_linea_b7:		; Color de cada linea, junto con C
	ld a,(hl)			;5c30
	inc hl			;5c31
	or c			;5c32
	call 0f090h		;5c33   ; a la VRAM
	djnz sin_uso_sprite_linea_b7		;5c36
	pop de			;5c38
	pop bc			;5c39
	ret			;5c3a
quita_sprites_b7:		; Aparta los 32 sprites y olvida sus colores
	ld hl,07600h		;5c3b   ; la VRAM 0x7600
	call 00171h		;5c3e   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld b,020h		;5c41
quita_sprites_uno_b7:		; Y = 0D9h: fuera de las 212 lineas
	ld a,0d9h		;5c43   ; fuera de la pantalla
	call 0f090h		;5c45   ; a la VRAM
	xor a			;5c48
	call 0f090h		;5c49   ; X, dibujo y relleno
	call 0f090h		;5c4c   ; a la VRAM
	call 0f090h		;5c4f   ; a la VRAM
	djnz quita_sprites_uno_b7		;5c52
	ld hl,0c00eh		;5c54   ; la lista de colores puestos
	ld a,0ffh		;5c57   ; 0FFh: ninguno
	ld b,020h		;5c59
quita_sprites_color_b7:		; Los 32 colores, olvidados
	ld (hl),a			;5c5b
	inc hl			;5c5c
	djnz quita_sprites_color_b7		;5c5d
	ret			;5c5f

; ----------------------------------------------------------------------
; El reloj del juego: el gancho H.TIMI
; ----------------------------------------------------------------------
pon_gancho_b7:		; Guarda el gancho de la BIOS y pone el del juego (5CA2)
	di			;5c60
	ld hl,0fd9fh		;5c61   ; el gancho H.TIMI
	ld de,0c02eh		;5c64   ; la copia
	ld bc,00005h		;5c67
	ldir		;5c6a   ; los copia
	ld a,0c3h		;5c6c   ; `jp`...
	ld hl,interrupcion_b7		;5c6e   ; ...a 5CA2
	ld (0fd9fh),a		;5c71   ; el gancho H.TIMI
	ld (0fda0h),hl		;5c74   ; a donde salta H.TIMI
	ld a,0c9h		;5c77   ; `ret`: de momento no hace nada mas
	ld (0c034h),a		;5c79   ; la rutina de cada interrupcion: `ret` o `jp`
	ld a,0ffh		;5c7c   ; nada pulsado
	ld (0c037h),a		;5c7e   ; fila 7 del teclado
	ld (0c038h),a		;5c81   ; fila 8 del teclado
	ei			;5c84
	ret			;5c85
quita_gancho_b7:		; Devuelve el gancho de la BIOS
	di			;5c86
	ld hl,0c02eh		;5c87   ; el gancho H.TIMI de la BIOS, guardado
	ld de,0fd9fh		;5c8a   ; el gancho H.TIMI
	ld bc,00005h		;5c8d
	ldir		;5c90   ; los copia
	ei			;5c92
	ret			;5c93
espera_cuadro_b7:		; Espera a la interrupcion siguiente
	push bc			;5c94
	ld a,(0c033h)		;5c95   ; contador de cuadros
	inc a			;5c98   ; el cuadro que viene
	ld c,a			;5c99
espera_cuadro_mas_b7:		; Hasta que el contador llegue
	ld a,(0c033h)		;5c9a   ; contador de cuadros
	cp c			;5c9d
	jr nz,espera_cuadro_mas_b7		;5c9e   ; Hasta que el contador llegue
	pop bc			;5ca0
	ret			;5ca1
interrupcion_b7:		; 60 veces por segundo (50 en un MSX europeo): lee los mandos y el teclado y corre lo que haya en C034
	push af			;5ca2
	ld a,002h		;5ca3   ; SCNCNT = 2: la BIOS no lee el teclado este cuadro
	ld (0f3f6h),a		;5ca5   ; SCNCNT
	ld hl,0c033h		;5ca8   ; un cuadro mas
	inc (hl)			;5cab
	ld e,083h		;5cac   ; el mando 1
	ld a,00fh		;5cae   ; registro 15
	call 00093h		;5cb0   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,00eh		;5cb3   ; registro 14
	call 00096h		;5cb5   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	ld (0c00ah),a		;5cb8   ; el mando 1
	ld e,0cch		;5cbb   ; el mando 2
	ld a,00fh		;5cbd   ; registro 15
	call 00093h		;5cbf   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,00eh		;5cc2   ; registro 14
	call 00096h		;5cc4   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	ld (0c00bh),a		;5cc7   ; el mando 2
	ld a,007h		;5cca   ; fila 7: RETURN, SELECT, STOP, ESC, F5...
	call 00141h		;5ccc   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	ld (0c037h),a		;5ccf   ; fila 7 del teclado
	ld a,008h		;5cd2   ; fila 8: cursores, DEL, HOME, espacio
	call 00141h		;5cd4   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	ld (0c038h),a		;5cd7   ; fila 8 del teclado
	call 0c034h		;5cda   ; el reloj y los sonidos (4B86)
	pop af			;5cdd
	jp 0c02eh		;5cde   ; y lo que tuviera la BIOS
presentacion:		; Portada, personajes y, si nadie toca nada, la demostracion
	ld sp,0f37fh		;5ce1
	call pon_gancho_b7		;5ce4   ; el gancho
	call musica_en_gancho		;5ce7   ; la musica en la interrupcion
	call paleta_negra_b7		;5cea   ; a negro
	ld a,0ffh		;5ced   ; sin musica
	call musica		;5cef   ; Toca la cancion A
	xor a			;5cf2
	ld (0c3fdh),a		;5cf3   ; Level 1
	ld (0c3fch),a		;5cf6   ; contra el ordenador
	call creditos		;5cf9   ; los creditos
	call portada		;5cfc   ; la portada
	ld a,(0c3feh)		;5cff   ; 1 juega una persona, 0 demostracion
	or a			;5d02   ; se ha pulsado algo?
	jr nz,al_menu		;5d03   ; al menu
	call personajes		;5d05   ; los personajes, uno a uno
	ld (0c3feh),a		;5d08   ; 1 juega una persona, 0 demostracion
	or a			;5d0b   ; cero?
	jr nz,al_menu		;5d0c   ; pulsado: al menu
presentacion_demo:		; La demostracion, con un tablero al azar
	call azar_b7		;5d0e   ; A = numero al azar
	and 003h		;5d11   ; de 0 a 3
	jr z,presentacion_demo		;5d13   ; el 0 no vale
	dec a			;5d15
	ld (0c3ffh),a		;5d16   ; tablero de la demostracion
	jr a_la_partida		;5d19
menu_directo:		; Entra por el menu, sin portada
	ld sp,0f37fh		;5d1b
	call pon_gancho_b7		;5d1e   ; Guarda el gancho de la BIOS y pone el del juego
	call musica_en_gancho		;5d21   ; La interrupcion corre el tocador de musica
	call paleta_negra_b7		;5d24   ; Los 16 colores, a negro
	ld a,0ffh		;5d27   ; la cancion 255
	call musica		;5d29   ; Toca la cancion A
al_menu:		; El menu y, elegido, los personajes de ese tablero
	ld a,001h		;5d2c
	ld (0c3feh),a		;5d2e   ; juega una persona
	call menu		;5d31   ; el menu
	call personajes		;5d34   ; sus piezas, con los nombres
a_la_partida:		; Baja la musica y vuelve al banco 0
	ld a,0ffh		;5d37   ; la cancion 255
	call musica		;5d39   ; que se vaya apagando
	ld b,0a0h		;5d3c   ; 160 cuadros
a_la_partida_espera:		; Mientras se apaga
	call espera_cuadro_b7		;5d3e   ; Espera a la interrupcion siguiente
	djnz a_la_partida_espera		;5d41
	call quita_gancho_b7		;5d43   ; suelta el gancho
	ld a,(0c001h)		;5d46   ; la RAM
	ld h,080h		;5d49
	call 00024h		;5d4b   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	ld hl,puerta_banco0		;5d4e   ; la puerta de vuelta
	ld de,08000h		;5d51
	ld bc,0000bh		;5d54   ; 11 bytes
	ldir		;5d57   ; los copia
	jp 08000h		;5d59
fin_de_partida_b7:		; Tras el mate o la rendicion: la escena, y seguir o la historia
	ld sp,0f37fh		;5d5c
	call pon_gancho_b7		;5d5f   ; Guarda el gancho de la BIOS y pone el del juego
	call escena_mate		;5d62   ; la escena
	ld a,(0c03bh)		;5d65   ; color de los letreros; en el banco 7, opcion o cuenta
	or a			;5d68   ; pulsado a tiempo?
	jr nz,al_menu		;5d69   ; al menu
	call historia		;5d6b   ; la historia de Kempelen
	ld a,0ffh		;5d6e   ; la cancion 255
	call musica		;5d70   ; Toca la cancion A
	ld b,050h		;5d73   ; 80 cuadros
fin_de_partida_espera:		; Mientras se apaga la musica
	call espera_cuadro_b7		;5d75   ; Espera a la interrupcion siguiente
	djnz fin_de_partida_espera		;5d78
	call quita_gancho_b7		;5d7a   ; Devuelve el gancho de la BIOS
	jp presentacion		;5d7d   ; Portada, personajes y, si nadie toca nada, la demostracion
puerta_banco0:		; Pone el banco 0 en 0x4000 y salta a 4992. Corre en 0x8000
	xor a			;5d80
	ld (06000h),a		;5d81   ; registro del mapper para 0x4000
	nop			;5d84
	nop			;5d85
	nop			;5d86
	nop			;5d87
	jp 04992h		;5d88   ; ya es el banco 0

; ----------------------------------------------------------------------
; DATOS dibujos_canto: Dibujos de 16x16 para la presentacion de las piezas: el
;   pie de cada pieza del NORMAL (solo se usa el primero)
;   0x5d8b..0x5d8f  (4 bytes)
DATA_dibujos_canto:
	defw 08200h,08280h	; 5d8b

; ----------------------------------------------------------------------
; DATOS dibujos_presenta_normal: Las seis piezas del NORMAL, negras y blancas:
;   la parte de arriba de cada una
;   0x5d8f..0x5da7  (24 bytes)
DATA_dibujos_presenta_normal:
	defw 08f00h,08f80h,09000h,09080h,09100h,09180h,09500h,09580h,09600h,09680h,09700h,09780h	; 5d8f

; ----------------------------------------------------------------------
; DATOS dibujos_presenta_battle: Las del BATTLE
;   0x5da7..0x5dbf  (24 bytes)
DATA_dibujos_presenta_battle:
	defw 09d00h,09b00h,09c00h,09b80h,09d80h,09c80h,0a000h,09e00h,09f00h,09e80h,0a080h,09f80h	; 5da7

; ----------------------------------------------------------------------
; DATOS dibujos_presenta_rpg: Las del RPG, y sus pies
;   0x5dbf..0x5ddf  (32 bytes)
DATA_dibujos_presenta_rpg:
	defw 0c900h,0c000h,0b180h,0bc80h,0b580h,0c400h,0d380h,0cf80h,0cc00h,0d680h,0db80h,0d900h	; 5dbf
	defw 0e080h,00000h,0e080h,00000h	; 5dd7

; ======================================================================
; CODIGO 0x5ddf..0x5e7a  (155 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Pintar dibujos de la ROM
; ----------------------------------------------------------------------
pinta_de_rom:		; Copia a la VRAM HL el dibujo DE: C039 lineas de C03A bytes
	ex de,hl			;5ddf
	ld a,000h		;5de0
	call apunta_rom_b7		;5de2   ; Direccion de 18 bits A
	ex de,hl			;5de5
pinta_de_ram:		; Lo mismo desde la RAM
	ld a,(0c039h)		;5de6   ; donde se dejo el cursor; en el banco 7, lineas del dibujo
	ld c,a			;5de9   ; lineas
pinta_linea:		; Una linea
	ld a,(0c03ah)		;5dea   ; bytes por linea del dibujo
	ld b,a			;5ded   ; bytes
	call 00171h		;5dee   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
pinta_byte:		; Dos puntos
	ld a,(de)			;5df1
	inc de			;5df2
	call 0f090h		;5df3   ; a la VRAM
	djnz pinta_byte		;5df6
	ld a,080h		;5df8
	add a,l			;5dfa   ; suma A a HL
	ld l,a			;5dfb
	jr nc,pinta_linea_sig		;5dfc   ; La siguiente
	inc h			;5dfe   ; con el
pinta_linea_sig:		; La siguiente
	dec c			;5dff
	jr nz,pinta_linea		;5e00   ; Una linea
	ret			;5e02
musica_en_gancho:		; La interrupcion corre el tocador de musica (7AB3)
	di			;5e03
	ld a,0c3h		;5e04   ; `jp`
	ld (0c034h),a		;5e06   ; la rutina de cada interrupcion: `ret` o `jp`
	ld hl,07ab3h		;5e09
	ld (0c035h),hl		;5e0c   ; a donde salta
	ei			;5e0f
	ret			;5e10

; ----------------------------------------------------------------------
; Las pantallas de antes de jugar
; ----------------------------------------------------------------------
creditos:		; «-ORIGINAL GAME- 1 @ 1987 ANDROMEDA SOFTWARE LTD.»: se escribe en una pagina mientras se ve la otra
	call apaga_pantalla_b7		;5e11   ; Sprites y pantalla fuera
	ld a,(0f3dfh)		;5e14   ; copia de R#0
	and 0f1h		;5e17
	or 006h		;5e19   ; SCREEN 5
	ld c,000h		;5e1b   ; R#0
	ld b,a			;5e1d
	call 00047h		;5e1e   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,001h		;5e21   ; pagina 1
	ld (0faf5h),a		;5e23   ; DPPAGE: la pagina que se ve
	ld (0faf6h),a		;5e26   ; ACPAGE: la pagina en que se pinta
	ld ix,0013dh		;5e29   ; SETPAG
	call 0015fh		;5e2d   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	call borra_pantalla_b7		;5e30   ; Llena la pantalla de color 0 y quita los sprites
	ld a,077h		;5e33   ; el color 1, gris claro
	ld de,00107h		;5e35
	ld ix,0014dh		;5e38   ; SETPLT
	call 0015fh		;5e3c   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	ld a,001h		;5e3f
	ld (0c006h),a		;5e41   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	ld hl,05e7ah		;5e44   ; «-ORIGINAL GAME-»
	call escribe_b7		;5e47   ; Escribe en la VRAM el texto HL
	ld hl,05e8ah		;5e4a   ; «@ 1987 ANDROMEDA SOFTWARE LTD.»
	call escribe_b7		;5e4d   ; Escribe en la VRAM el texto HL
	ld hl,05each		;5e50   ; «:REPROGRAMMED BY»
	call escribe_b7		;5e53   ; Escribe en la VRAM el texto HL
	ld hl,05ebeh		;5e56   ; «1988 PONY CANYON INC.»
	call escribe_b7		;5e59   ; Escribe en la VRAM el texto HL
	xor a			;5e5c
	ld (0faf6h),a		;5e5d   ; a pintar en la otra pagina
	ld ix,0013dh		;5e60   ; SETPAG de la SUB-ROM
	call 0015fh		;5e64   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	call borra_pantalla_b7		;5e67   ; Llena la pantalla de color 0 y quita los sprites
	call enciende_pantalla_b7		;5e6a   ; se ve
	ld a,(0c033h)		;5e6d   ; contador de cuadros
	add a,040h		;5e70   ; 64 cuadros
	ld c,a			;5e72
creditos_espera:		; Un segundo, mas lo que tarda en prepararse la portada
	ld a,(0c033h)		;5e73   ; contador de cuadros
	cp c			;5e76
	jr nz,creditos_espera		;5e77   ; Un segundo, mas lo que tarda en prepararse la portada
	ret			;5e79

; ----------------------------------------------------------------------
; DATOS texto_original: «-ORIGINAL GAME»
;   0x5e7a..0x5e8a  (16 bytes)
DATA_texto_original:
	defb 004h,02dh,04fh,052h,049h,047h,049h,04eh,041h,04ch,020h,047h,041h,04dh,045h,000h	; 5e7a  .-ORIGINAL GAME.

; ----------------------------------------------------------------------
; DATOS texto_andromeda: «1 @ 1987 ANDROMEDA SOFTWARE LTD.»
;   0x5e8a..0x5eac  (34 bytes)
DATA_texto_andromeda:
	defb 084h,031h,020h,040h,020h,031h,039h,038h,037h,020h,041h,04eh,044h,052h,04fh,04dh	; 5e8a  .1 @ 1987 ANDROM
	defb 045h,044h,041h,020h,053h,04fh,046h,054h,057h,041h,052h,045h,020h,04ch,054h,044h	; 5e9a  EDA SOFTWARE LTD
	defb 02eh,000h	; 5eaa

; ----------------------------------------------------------------------
; DATOS texto_reprogrammed: «REPROGRAMMED BY»
;   0x5eac..0x5ebe  (18 bytes)
DATA_texto_reprogrammed:
	defb 084h,03ah,052h,045h,050h,052h,04fh,047h,052h,041h,04dh,04dh,045h,044h,020h,042h	; 5eac  .:REPROGRAMMED B
	defb 059h,000h	; 5ebc

; ----------------------------------------------------------------------
; DATOS texto_pony: «1988 PONY CANYON INC.»
;   0x5ebe..0x5ed9  (27 bytes)
DATA_texto_pony:
	defb 004h,03fh,020h,020h,020h,031h,039h,038h,038h,020h,050h,04fh,04eh,059h,020h,043h	; 5ebe  .?   1988 PONY C
	defb 041h,04eh,059h,04fh,04eh,020h,049h,04eh,043h,02eh,000h	; 5ece  ANYON INC..

; ======================================================================
; CODIGO 0x5ed9..0x5f4f  (118 bytes)
; ======================================================================


portada:		; La portada en dos mitades, y encima el rotulo que se va formando
	xor a			;5ed9
	call saca_imagen		;5eda   ; descomprime la imagen 0
	ld de,08000h		;5edd   ; desde 0x8000
	ld hl,00000h		;5ee0   ; a la VRAM 0x0000
	ld a,0d4h		;5ee3   ; 212 lineas
	ld (0c039h),a		;5ee5   ; donde se dejo el cursor; en el banco 7, lineas del dibujo
	ld a,040h		;5ee8   ; 64 bytes: 128 puntos
	ld (0c03ah),a		;5eea   ; bytes por linea del dibujo
	call pinta_de_ram		;5eed   ; la mitad izquierda
	ld a,00ah		;5ef0   ; la imagen 10
	call saca_imagen		;5ef2   ; Descomprime la imagen A en la RAM, desde 0x8000
	ld de,08000h		;5ef5   ; desde 0x8000
	ld hl,00040h		;5ef8   ; a la VRAM 0x0040
	call pinta_de_ram		;5efb   ; la derecha
	ld a,001h		;5efe   ; la imagen 1, el rotulo, de reserva
	call saca_imagen		;5f00   ; Descomprime la imagen A en la RAM, desde 0x8000
	call apaga_pantalla_b7		;5f03   ; Sprites y pantalla fuera
	xor a			;5f06
	ld (0faf5h),a		;5f07   ; a la vista
	ld ix,0013dh		;5f0a   ; SETPAG de la SUB-ROM
	call 0015fh		;5f0e   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	call paleta_negra_b7		;5f11   ; Los 16 colores, a negro
	call enciende_pantalla_b7		;5f14   ; Pantalla y sprites a la vista
	xor a			;5f17
	ld (0c3ffh),a		;5f18   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	call lee_mando_b7		;5f1b   ; los mandos
	ld a,(0c00ch)		;5f1e   ; lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado
	bit 0,a		;5f21   ; arriba apretado?
	jr z,$+76		;5f23   ; si: la prueba de sonido
	ld hl,05f4fh		;5f25   ; su paleta
	call sube_paleta_b7		;5f28   ; sube desde negro
	ld a,000h		;5f2b   ; la musica 0
	call musica		;5f2d   ; Toca la cancion A
	ld a,001h		;5f30   ; 256 cuadros
	call espera_boton		;5f32   ; Espera A x 256 cuadros
	or a			;5f35   ; cero?
	jr nz,portada_fin		;5f36   ; pulsado
	ld hl,03018h		;5f38   ; donde va el rotulo
	ld de,08000h		;5f3b
	call forma_rotulo		;5f3e   ; lo forma
	ld a,003h		;5f41   ; 768 cuadros mas
	call espera_boton		;5f43   ; Espera A x 256 cuadros
portada_fin:		; Baja a negro
	ld (0c3feh),a		;5f46   ; 1 juega una persona, 0 demostracion
	ld hl,05f4fh		;5f49
	jp baja_paleta		;5f4c   ; De la paleta HL a negro en siete pasos

; ----------------------------------------------------------------------
; DATOS paleta_portada: La paleta de la portada
;   0x5f4f..0x5f6f  (32 bytes)
DATA_paleta_portada:
	defb 000h,000h,000h,000h,011h,001h,022h,002h,033h,003h,044h,004h,055h,005h,066h,006h	; 5f4f  ......".3.D.U.f.
	defb 077h,007h,011h,001h,022h,002h,033h,003h,044h,004h,054h,004h,065h,005h,076h,006h	; 5f5f  w...".3.D.T.e.v.

; ======================================================================
; CODIGO 0x5f6f..0x5fbd  (78 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Escondida: la prueba de sonido. Sale con ARRIBA apretado al aparecer la portada
; ----------------------------------------------------------------------
prueba_sonido:		; Las diez musicas, una detras de otra, con su nombre
	call borra_pantalla_b7		;5f6f   ; Llena la pantalla de color 0 y quita los sprites
	ld hl,05f4fh		;5f72
	call baja_paleta		;5f75   ; De la paleta HL a negro en siete pasos
	call enciende_pantalla_b7		;5f78   ; Pantalla y sprites a la vista
	ld hl,05fbdh		;5f7b   ; los nombres
	ld a,007h		;5f7e   ; letra blanca
	ld (0c006h),a		;5f80   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	ld b,000h		;5f83   ; desde la primera
prueba_sonido_una:		; Escribe su nombre y la toca
	push bc			;5f85
	ld (0c043h),hl		;5f86   ; la paleta que se ve; en el banco 7, direccion de paso
	call escribe_b7		;5f89   ; el nombre
	ld a,b			;5f8c
	cp 003h		;5f8d   ; la cuarta no se toca aqui:
	jr z,prueba_sonido_sig		;5f8f   ; solo deja el nombre escrito
	ld hl,05f4fh		;5f91
	call sube_paleta_b7		;5f94   ; De negro a la paleta HL en siete pasos, como b00
	pop bc			;5f97
	push bc			;5f98
	ld a,b			;5f99
	call musica		;5f9a   ; la toca
	ld a,00eh		;5f9d   ; 14 x 256 cuadros, o un boton
	call espera_boton		;5f9f   ; Espera A x 256 cuadros
	ld a,0ffh		;5fa2   ; la apaga
	call musica		;5fa4   ; Toca la cancion A
	ld hl,05f4fh		;5fa7
	call baja_paleta		;5faa   ; De la paleta HL a negro en siete pasos
prueba_sonido_sig:		; La siguiente; tras la decima, otra vez
	ld hl,(0c043h)		;5fad   ; la paleta que se ve; en el banco 7, direccion de paso
	ld de,00014h		;5fb0   ; 20 bytes por nombre
	add hl,de			;5fb3
	pop bc			;5fb4
	inc b			;5fb5
	ld a,b			;5fb6
	cp 00ah		;5fb7   ; diez
	jr nz,prueba_sonido_una		;5fb9   ; Escribe su nombre y la toca
	jr prueba_sonido		;5fbb

; ----------------------------------------------------------------------
; DATOS textos_musicas: Los nombres de las diez musicas
;   0x5fbd..0x6085  (200 bytes)
DATA_textos_musicas:
	defb 019h,032h,020h,020h,051h,055h,045h,045h,04eh,027h,053h,020h,054h,041h,04ch,04bh,020h,020h,020h,000h	; 5fbd  .2  QUEEN'S TALK   .
	defb 01bh,032h,020h,020h,020h,020h,04ah,055h,050h,049h,054h,045h,052h,020h,020h,020h,020h,020h,020h,000h	; 5fd1  .2    JUPITER      .
	defb 01bh,032h,020h,020h,020h,020h,020h,020h,020h,057h,053h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 5fe5  .2       WS        .
	defb 01bh,032h,020h,020h,053h,045h,043h,04fh,04eh,044h,020h,044h,052h,045h,041h,04dh,020h,020h,020h,000h	; 5ff9  .2  SECOND DREAM   .
	defb 019h,032h,04fh,04eh,045h,020h,04eh,049h,047h,048h,054h,020h,04dh,074h,02eh,048h,041h,047h,045h,000h	; 600d  .2ONE NIGHT Mt.HAGE.
	defb 019h,032h,020h,020h,053h,049h,04ch,045h,04eh,043h,045h,020h,04fh,056h,045h,052h,020h,020h,020h,000h	; 6021  .2  SILENCE OVER   .
	defb 01bh,032h,020h,020h,020h,043h,04fh,04dh,049h,04eh,047h,020h,053h,04fh,04fh,04eh,020h,020h,020h,000h	; 6035  .2   COMING SOON   .
	defb 019h,032h,020h,020h,020h,057h,049h,04ch,049h,041h,04dh,020h,054h,045h,04ch,04ch,020h,020h,020h,000h	; 6049  .2   WILIAM TELL   .
	defb 019h,032h,020h,020h,020h,020h,020h,042h,055h,047h,020h,04fh,046h,046h,020h,020h,020h,020h,020h,000h	; 605d  .2     BUG OFF     .
	defb 019h,032h,020h,020h,020h,052h,055h,02dh,04eh,02dh,054h,041h,02dh,054h,054h,041h,020h,020h,020h,000h	; 6071  .2   RU-N-TA-TTA   .

; ======================================================================
; CODIGO 0x6085..0x6234  (431 bytes)
; ======================================================================


espera_boton:		; Espera A x 256 cuadros; A = 1 si se pulsa un boton antes
	ld (0c03dh),a		;6085   ; su byte alto; en el banco 7, vueltas de espera
	xor a			;6088
	ld (0c040h),a		;6089   ; de donde sale la pieza, en letras; en el banco 7, contador
espera_boton_256:		; Una vuelta entera del contador
	ld a,(0c033h)		;608c   ; contador de cuadros
	dec a			;608f
	ld (0c03bh),a		;6090   ; color de los letreros; en el banco 7, opcion o cuenta
espera_boton_mira:		; Mira el boton hasta que el contador llegue
	ld hl,0c03bh		;6093   ; color de los letreros; en el banco 7, opcion o cuenta
	ld a,(0c033h)		;6096   ; contador de cuadros
	cp (hl)			;6099
	jr z,espera_boton_otra		;609a   ; Una vuelta mas
	call hay_boton_b7		;609c   ; Z si se pulsa espacio o el disparo de cualquiera de los dos mandos
	jr nz,espera_boton_mira		;609f   ; Mira el boton hasta que el contador llegue
	ld a,001h		;60a1   ; pulsado
	ret			;60a3
espera_boton_otra:		; Una vuelta mas
	ld a,(0c040h)		;60a4   ; de donde sale la pieza, en letras; en el banco 7, contador
	inc a			;60a7
	ld (0c040h),a		;60a8   ; de donde sale la pieza, en letras; en el banco 7, contador
	ld hl,0c03dh		;60ab   ; su byte alto; en el banco 7, vueltas de espera
	cp (hl)			;60ae
	jr nz,espera_boton_256		;60af   ; Una vuelta entera del contador
	xor a			;60b1   ; nadie ha tocado nada
	ret			;60b2

; ----------------------------------------------------------------------
; El menu, en SCREEN 8
; ----------------------------------------------------------------------
menu:		; Tablero, contrario y nivel; vuelve con la eleccion hecha
	ld a,040h		;60b3   ; letra de doble alto
	ld (0c006h),a		;60b5   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	ld a,0ffh		;60b8   ; la cancion 255
	call musica		;60ba   ; Toca la cancion A
	call musica_en_gancho		;60bd   ; La interrupcion corre el tocador de musica
	call apaga_pantalla_b7		;60c0   ; Sprites y pantalla fuera
	ld a,(0f3dfh)		;60c3   ; copia de R#0
	and 0f1h		;60c6
	or 00eh		;60c8   ; SCREEN 8
	ld c,000h		;60ca   ; R#0
	ld b,a			;60cc
	call 00047h		;60cd   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld hl,00000h		;60d0   ; desde la VRAM 0x0000
	ld bc,0d400h		;60d3   ; 212 lineas de 256 bytes
	xor a			;60d6
	call 0016bh		;60d7   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	call menu_escribe_nivel		;60da   ; el nivel
	ld a,(0c3fch)		;60dd   ; 0 contra el ordenador, 0FFh contra otro jugador
	or a			;60e0   ; contra quien
	push af			;60e1
	call z,menu_vs_ordenador		;60e2   ; «VS Computer»
	pop af			;60e5
	call nz,menu_vs_jugador		;60e6   ; «VS Other Player»
	ld hl,06234h		;60e9   ; «NORMAL CHARACTER»
	call escribe_b7		;60ec   ; Escribe en la VRAM el texto HL
	ld hl,06247h		;60ef   ; «BATTLE CHARACTER»
	call escribe_b7		;60f2   ; Escribe en la VRAM el texto HL
	ld hl,0625ah		;60f5   ; «RPG CHARACTER»
	call escribe_b7		;60f8   ; Escribe en la VRAM el texto HL
	ld ix,0626dh		;60fb   ; los tres marcos
	ld hl,013b4h		;60ff   ; X = 180, Y = 19
	ld b,003h		;6102   ; tres
menu_marco:		; La muestra de cada tablero
	push hl			;6104
	push bc			;6105
	ld e,(ix+000h)		;6106   ; su dibujo
	inc ix		;6109
	ld d,(ix+000h)		;610b
	inc ix		;610e
	ex de,hl			;6110
	ld a,000h		;6111
	call apunta_rom_b7		;6113   ; Direccion de 18 bits A
	ex de,hl			;6116
	push hl			;6117
	push bc			;6118
	ld c,018h		;6119   ; 24 lineas
	call pinta_sc8		;611b   ; la mitad izquierda
	pop bc			;611e
	pop hl			;611f
	ld a,008h		;6120
	add a,l			;6122   ; suma A a HL
	ld l,a			;6123
	jr nc,menu_marco_der		;6124   ; Y la derecha
	inc h			;6126   ; con el
menu_marco_der:		; Y la derecha
	push bc			;6127
	ld c,018h		;6128
	call pinta_sc8		;612a   ; C lineas de 8 puntos en SCREEN 8
	pop bc			;612d
	pop bc			;612e
	pop hl			;612f
	ld de,02800h		;6130   ; 40 lineas mas abajo
	add hl,de			;6133
	dec b			;6134
	jr nz,menu_marco		;6135   ; La muestra de cada tablero
	call enciende_pantalla_b7		;6137   ; se ve
	xor a			;613a
	ld (0c03bh),a		;613b   ; la primera opcion
	ld hl,01814h		;613e   ; X = 20, Y = 24
	ld (0c043h),hl		;6141   ; la paleta que se ve; en el banco 7, direccion de paso
	ld bc,00000h		;6144
	call menu_flecha		;6147   ; la flecha
menu_mira:		; Arriba, abajo y elegir
	ld a,001h		;614a
	ld (0c3ffh),a		;614c   ; un paso por pulsacion
	call lee_mando_b7		;614f   ; Deja en C00C el mando del jugador
	ld a,(0c00ch)		;6152   ; lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado
	bit 4,a		;6155   ; elegir
	jr z,menu_elige		;6157   ; Las tres primeras son los tableros
	bit 0,a		;6159   ; arriba
	jr z,menu_sube		;615b   ; Una opcion mas arriba
	bit 1,a		;615d   ; abajo
	jr z,menu_baja		;615f   ; Una mas abajo
	jr menu_mira		;6161
menu_elige:		; Las tres primeras son los tableros: a jugar
	ld a,(0c03bh)		;6163   ; color de los letreros; en el banco 7, opcion o cuenta
	cp 003h		;6166
	jr nc,menu_nivel		;6168   ; La quinta sube el nivel
	ld (0c3ffh),a		;616a   ; el tablero elegido
	ld a,007h		;616d   ; la musica 7
	call musica		;616f   ; Toca la cancion A
	ret			;6172
menu_nivel:		; La quinta sube el nivel
	jr z,menu_contrario		;6173   ; la cuarta: contra quien
	ld a,(0c3fdh)		;6175   ; el nivel, de 0 a 9
	inc a			;6178
	cp 007h		;6179   ; del 1 al 7: los niveles 8, 9 y MAXIMUM no salen nunca
	jr c,menu_nivel_pon		;617b   ; Lo escribe
	xor a			;617d   ; vuelta al 1
menu_nivel_pon:		; Lo escribe
	ld (0c3fdh),a		;617e   ; el nivel, de 0 a 9
	call menu_escribe_nivel		;6181   ; «LEVEL n» debajo de todo
	jr menu_mira		;6184
menu_contrario:		; Cambia entre el ordenador y otro jugador
	ld a,(0c3fch)		;6186   ; 0 contra el ordenador, 0FFh contra otro jugador
	or a			;6189   ; cero?
	jr z,menu_contrario_otro		;618a   ; Contra otro jugador
	call menu_vs_ordenador		;618c   ; «VS   Computer»
	jr menu_mira		;618f
menu_contrario_otro:		; Contra otro jugador
	call menu_vs_jugador		;6191   ; «VS Other Player», y sin nivel
	jr menu_mira		;6194
menu_sube:		; Una opcion mas arriba
	ld a,(0c03bh)		;6196   ; color de los letreros; en el banco 7, opcion o cuenta
	or a			;6199   ; cero?
	jr z,menu_sube_vuelta		;619a   ; de la primera a la ultima
	dec a			;619c
	ld bc,0d800h		;619d   ; -40 lineas
	jr menu_sube_pon		;61a0
menu_sube_vuelta:		; Contra otro jugador no hay nivel: cuatro opciones
	ld a,(0c3fch)		;61a2   ; 0 contra el ordenador, 0FFh contra otro jugador
	or a			;61a5
	ld bc,0a000h		;61a6
	ld a,004h		;61a9
	jr z,menu_sube_pon		;61ab   ; Mueve la flecha
	ld bc,07800h		;61ad
	ld a,003h		;61b0
menu_sube_pon:		; Mueve la flecha
	ld (0c03bh),a		;61b2   ; color de los letreros; en el banco 7, opcion o cuenta
	call menu_flecha		;61b5   ; Borra la flecha y la pinta BC mas alla
	jr menu_mira		;61b8
menu_baja:		; Una mas abajo
	ld a,(0c3fch)		;61ba   ; 0 contra el ordenador, 0FFh contra otro jugador
	or a			;61bd
	ld bc,06000h		;61be
	ld d,004h		;61c1
	jr z,menu_baja_mira		;61c3   ; Es la ultima?
	ld bc,08800h		;61c5
	ld d,003h		;61c8
menu_baja_mira:		; Es la ultima?
	ld a,(0c03bh)		;61ca   ; color de los letreros; en el banco 7, opcion o cuenta
	cp d			;61cd
	jr z,menu_baja_vuelta		;61ce   ; A la primera
	ld bc,02800h		;61d0   ; 40 lineas
	inc a			;61d3
	jr menu_baja_pon		;61d4
menu_baja_vuelta:		; A la primera
	xor a			;61d6
menu_baja_pon:		; Mueve la flecha
	ld (0c03bh),a		;61d7   ; color de los letreros; en el banco 7, opcion o cuenta
	call menu_flecha		;61da   ; Borra la flecha y la pinta BC mas alla
	jp menu_mira		;61dd   ; Arriba, abajo y elegir
menu_flecha:		; Borra la flecha y la pinta BC mas alla
	push bc			;61e0
	ld hl,(0c043h)		;61e1   ; la paleta que se ve; en el banco 7, direccion de paso
	call borra_flecha		;61e4   ; borra la de antes
	pop bc			;61e7
	ld hl,(0c043h)		;61e8   ; la paleta que se ve; en el banco 7, direccion de paso
	add hl,bc			;61eb
	ld (0c043h),hl		;61ec   ; la paleta que se ve; en el banco 7, direccion de paso
	push hl			;61ef
	ld de,0e700h		;61f0   ; el dibujo
	ex de,hl			;61f3
	ld a,000h		;61f4
	call apunta_rom_b7		;61f6   ; Direccion de 18 bits A
	ex de,hl			;61f9
	ld c,010h		;61fa   ; 16 lineas
	call pinta_sc8		;61fc   ; media
	pop hl			;61ff
	ld bc,00008h		;6200
	add hl,bc			;6203
	ld c,010h		;6204
	call pinta_sc8		;6206   ; y la otra media
	ret			;6209
pinta_sc8:		; C lineas de 8 puntos en SCREEN 8
	call 00171h		;620a   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld b,008h		;620d
pinta_sc8_punto:		; Un byte por punto
	ld a,(de)			;620f
	inc de			;6210
	call 0f090h		;6211   ; a la VRAM
	djnz pinta_sc8_punto		;6214
	inc h			;6216
	dec c			;6217
	jr nz,pinta_sc8		;6218   ; C lineas de 8 puntos en SCREEN 8
	ret			;621a
borra_flecha:		; Borra 16x16
	ex de,hl			;621b
	ld a,000h		;621c
	call apunta_rom_b7		;621e   ; Direccion de 18 bits A
	ex de,hl			;6221
	ld c,010h		;6222
borra_flecha_linea:		; Una linea
	call 00171h		;6224   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld b,010h		;6227
borra_flecha_punto:		; Un punto
	xor a			;6229
	call 0f090h		;622a   ; a la VRAM
	djnz borra_flecha_punto		;622d
	inc h			;622f
	dec c			;6230
	jr nz,borra_flecha_linea		;6231   ; Una linea
	ret			;6233

; ----------------------------------------------------------------------
; DATOS texto_menu_normal: «NORMAL CHARACTER»
;   0x6234..0x6247  (19 bytes)
DATA_texto_menu_normal:
	defb 028h,01ah,04eh,04fh,052h,04dh,041h,04ch,020h,043h,048h,041h,052h,041h,043h,054h	; 6234  (.NORMAL CHARACT
	defb 045h,052h,000h	; 6244

; ----------------------------------------------------------------------
; DATOS texto_menu_battle: «BATTLE CHARACTER»
;   0x6247..0x625a  (19 bytes)
DATA_texto_menu_battle:
	defb 028h,042h,042h,041h,054h,054h,04ch,045h,020h,043h,048h,041h,052h,041h,043h,054h	; 6247  (BBATTLE CHARACT
	defb 045h,052h,000h	; 6257

; ----------------------------------------------------------------------
; DATOS texto_menu_rpg: «RPG    CHARACTER»
;   0x625a..0x626d  (19 bytes)
DATA_texto_menu_rpg:
	defb 028h,06ah,052h,050h,047h,020h,020h,020h,020h,043h,048h,041h,052h,041h,043h,054h	; 625a  (jRPG    CHARACT
	defb 045h,052h,000h	; 626a

; ----------------------------------------------------------------------
; DATOS marcos_menu: Donde estan en la ROM las tres muestras de 16x24
;   0x626d..0x6273  (6 bytes)
DATA_marcos_menu:
	defw 0e280h,0e400h,0e580h	; 626d

; ----------------------------------------------------------------------
; DATOS sin_uso_menu: Una paleta y un sprite de flecha de 16x16 que nadie usa
;   0x6273..0x62b3  (64 bytes)
DATA_sin_uso_menu:
	defb 000h,000h,000h,000h,011h,001h,022h,002h,033h,003h,044h,004h,055h,005h,066h,006h,071h,001h,017h,007h,061h,001h,016h,006h,051h,001h,015h,005h,041h,001h,014h,004h	; 6273  ......".3.D.U.f.q...a...Q...A...
	defb 000h,000h,001h,00fh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,000h,000h,000h,0feh,0ffh,0ffh,0feh,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0c0h,080h,000h	; 6293  ................................

; ======================================================================
; CODIGO 0x62b3..0x62d1  (30 bytes)
; ======================================================================


menu_escribe_nivel:		; «LEVEL n» debajo de todo
	ld a,(0c3fdh)		;62b3   ; el nivel, de 0 a 9
	cp 009h		;62b6
	jr z,menu_escribe_maximo		;62b8   ; «LEVEL MAXIMUM»
	ld hl,062d1h		;62ba   ; «LEVEL»
	call escribe_b7		;62bd   ; Escribe en la VRAM el texto HL
	ld a,(0c3fdh)		;62c0   ; el nivel, de 0 a 9
	add a,031h		;62c3   ; la cifra
	ld hl,0ba58h		;62c5
	jp letra_b7		;62c8   ; Pinta la letra A en la direccion HL de la VRAM y deja HL en la siguiente
menu_escribe_maximo:		; «LEVEL MAXIMUM»: desde el menu no se llega
	ld hl,062e1h		;62cb   ; «LEVEL MAXIMUM»
	jp escribe_b7		;62ce   ; Escribe en la VRAM el texto HL

; ----------------------------------------------------------------------
; DATOS texto_level: «LEVEL»
;   0x62d1..0x62e1  (16 bytes)
DATA_texto_level:
	defb 028h,0bah,04ch,045h,056h,045h,04ch,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 62d1  (.LEVEL        .

; ----------------------------------------------------------------------
; DATOS texto_level_maximum: «LEVEL MAXIMUM»
;   0x62e1..0x62f1  (16 bytes)
DATA_texto_level_maximum:
	defb 028h,0bah,04ch,045h,056h,045h,04ch,020h,04dh,041h,058h,049h,04dh,055h,04dh,000h	; 62e1  (.LEVEL MAXIMUM.

; ----------------------------------------------------------------------
; DATOS texto_level_vacio: Espacios: contra otro jugador no hay nivel
;   0x62f1..0x6301  (16 bytes)
DATA_texto_level_vacio:
	defb 028h,0bah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 62f1  (.             .

; ======================================================================
; CODIGO 0x6301..0x631f  (30 bytes)
; ======================================================================


menu_vs_ordenador:		; «VS   Computer»
	xor a			;6301
	ld (0c3fch),a		;6302   ; 0 contra el ordenador, 0FFh contra otro jugador
	ld hl,0631fh		;6305   ; «VS Computer»
	call escribe_b7		;6308   ; Escribe en la VRAM el texto HL
	jp menu_escribe_nivel		;630b   ; «LEVEL n» debajo de todo
menu_vs_jugador:		; «VS Other Player», y sin nivel
	ld a,0ffh		;630e   ; 0FFh: ninguno
	ld (0c3fch),a		;6310   ; 0 contra el ordenador, 0FFh contra otro jugador
	ld hl,06331h		;6313   ; «VS Other Player»
	call escribe_b7		;6316   ; Escribe en la VRAM el texto HL
	ld hl,062f1h		;6319   ; «»
	jp escribe_b7		;631c   ; Escribe en la VRAM el texto HL

; ----------------------------------------------------------------------
; DATOS texto_vs_computer: «VS   Computer»
;   0x631f..0x6331  (18 bytes)
DATA_texto_vs_computer:
	defb 028h,092h,056h,053h,020h,020h,020h,043h,06fh,06dh,070h,075h,074h,065h,072h,020h	; 631f  (.VS   Computer
	defb 020h,000h	; 632f

; ----------------------------------------------------------------------
; DATOS texto_vs_other: «VS Other Player»
;   0x6331..0x6343  (18 bytes)
DATA_texto_vs_other:
	defb 028h,092h,056h,053h,020h,04fh,074h,068h,065h,072h,020h,050h,06ch,061h,079h,065h	; 6331  (.VS Other Playe
	defb 072h,000h	; 6341

; ======================================================================
; CODIGO 0x6343..0x6474  (305 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Las piezas de cada tablero, con sus nombres
; ----------------------------------------------------------------------
personajes:		; En la presentacion, los tres tableros; tras el menu, solo el elegido. A = 1 si se pulsa algo
	ld a,(0f3dfh)		;6343   ; copia de R#0
	and 0f1h		;6346
	or 006h		;6348   ; SCREEN 5
	ld c,000h		;634a   ; R#0
	ld b,a			;634c
	call 00047h		;634d   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	call borra_pantalla_b7		;6350   ; Llena la pantalla de color 0 y quita los sprites
	ld a,(0c3feh)		;6353   ; 1 juega una persona, 0 demostracion
	or a			;6356   ; cero?
	jr nz,personajes_lista		;6357   ; viene del menu
personajes_tablero:		; Uno de los tres
	ld (0c3ffh),a		;6359   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	call borra_pantalla_b7		;635c   ; Llena la pantalla de color 0 y quita los sprites
personajes_lista:		; Sus doce dibujos
	ld a,(0c3ffh)		;635f   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	add a,a			;6362   ; dos bytes por entrada
	ld hl,06474h		;6363
	add a,l			;6366   ; suma A a HL
	ld l,a			;6367
	jr nc,personajes_pinta		;6368   ; Dos columnas de seis
	inc h			;636a   ; con el
personajes_pinta:		; Dos columnas de seis: las blancas y las negras
	ld e,(hl)			;636b   ; la direccion de la tabla
	inc hl			;636c
	ld d,(hl)			;636d
	ld (0c041h),de		;636e   ; puntero de paso
	ld ix,(0c041h)		;6372   ; puntero de paso
	ld hl,00f1eh		;6376   ; X = 60, Y = 30
	ld c,002h		;6379
personajes_columna:		; Seis piezas
	push hl			;637b
	ld b,006h		;637c
	ld a,(0c03eh)		;637e   ; cuadros que faltan para la siguiente unidad de tiempo
	xor 080h		;6381   ; cambia de color
	ld (0c03eh),a		;6383   ; cuadros que faltan para la siguiente unidad de tiempo
personajes_pieza:		; Una pieza de 16x16
	push bc			;6386
	ld a,(0c03eh)		;6387   ; cuadros que faltan para la siguiente unidad de tiempo
	and 0f0h		;638a   ; el nibble alto
	add a,b			;638c
	ld (0c03eh),a		;638d   ; cuadros que faltan para la siguiente unidad de tiempo
	ld e,(ix+000h)		;6390
	inc ix		;6393
	ld d,(ix+000h)		;6395
	inc ix		;6398
	push ix		;639a
	ld a,008h		;639c
	ld (0c03ah),a		;639e   ; bytes por linea del dibujo
	ld a,010h		;63a1
	ld (0c039h),a		;63a3   ; donde se dejo el cursor; en el banco 7, lineas del dibujo
	call pinta_de_rom		;63a6   ; la figura
	ld a,(0c3ffh)		;63a9   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	dec a			;63ac
	jr z,personajes_sig		;63ad   ; BATTLE: entera en 16 lineas
	dec a			;63af
	jp z,personajes_pies		;63b0   ; RPG: con pies
	ld de,(05d8bh)		;63b3   ; NORMAL: y su media de abajo
	push hl			;63b7
	call pinta_de_rom		;63b8   ; Copia a la VRAM HL el dibujo DE
	pop hl			;63bb
personajes_sig:		; Otra
	ld de,00500h		;63bc   ; 10 lineas...
	add hl,de			;63bf
	pop ix		;63c0
	pop bc			;63c2
	dec b			;63c3
	jp nz,personajes_pieza		;63c4   ; Una pieza de 16x16
	pop hl			;63c7
	ld de,00036h		;63c8   ; y la otra columna
	add hl,de			;63cb
	dec c			;63cc
	jr nz,personajes_columna		;63cd   ; Seis piezas
	ld b,007h		;63cf
	ld a,(0c3ffh)		;63d1   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	or a			;63d4   ; cero?
	jr z,personajes_nombres		;63d5   ; Los seis nombres
	ld b,00ch		;63d7
	dec a			;63d9
	jr z,personajes_nombres		;63da   ; Los seis nombres
	ld b,004h		;63dc
personajes_nombres:		; Los seis nombres
	ld a,b			;63de
	ld (0c006h),a		;63df   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	ld hl,064dah		;63e2   ; «POWN»
	ld b,006h		;63e5
personajes_nombre:		; «POWN», «KNIGHT», «BISHOP», «ROOK», «QUEEN», «KING»
	push bc			;63e7
	push hl			;63e8
	call escribe_b7		;63e9   ; Escribe en la VRAM el texto HL
	pop hl			;63ec
	pop bc			;63ed
	ld de,00009h		;63ee   ; nueve bytes cada uno
	add hl,de			;63f1
	djnz personajes_nombre		;63f2
	call enciende_pantalla_b7		;63f4   ; Pantalla y sprites a la vista
	ld a,(0c3ffh)		;63f7   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	add a,a			;63fa
	add a,a			;63fb
	add a,a			;63fc
	add a,a			;63fd
	add a,a			;63fe   ; por 32
	ld hl,0647ah		;63ff   ; la paleta de ese tablero
	add a,l			;6402   ; suma A a HL
	ld l,a			;6403
	jr nc,personajes_ve		;6404   ; Sube la paleta y espera
	inc h			;6406   ; con el
personajes_ve:		; Sube la paleta y espera
	ld (0c041h),hl		;6407   ; puntero de paso
	call sube_paleta_b7		;640a   ; De negro a la paleta HL en siete pasos, como b00
	ld a,(0c3feh)		;640d   ; 1 juega una persona, 0 demostracion
	or a			;6410   ; cero?
	jr z,personajes_demo		;6411   ; en la presentacion pasa solo
personajes_espera:		; Tras el menu, hasta que se pulse
	ld a,006h		;6413   ; 6 x 256 cuadros
	call espera_boton		;6415   ; Espera A x 256 cuadros
	or a			;6418   ; cero?
	jr z,personajes_espera		;6419   ; Tras el menu, hasta que se pulse
	ld a,0ffh		;641b   ; la cancion 255
	call musica		;641d   ; Toca la cancion A
	ld hl,(0c041h)		;6420   ; puntero de paso
	jp baja_paleta		;6423   ; a negro
personajes_demo:		; 768 cuadros cada uno
	ld a,003h		;6426   ; 3 x 256 cuadros
	call espera_boton		;6428   ; Espera A x 256 cuadros
	push af			;642b
	ld hl,(0c041h)		;642c   ; puntero de paso
	call baja_paleta		;642f   ; De la paleta HL a negro en siete pasos
	pop af			;6432
	or a			;6433   ; cero?
	jr z,personajes_otro		;6434   ; El tablero siguiente
	ld a,0ffh		;6436   ; la cancion 255
	call musica		;6438   ; Toca la cancion A
	ld a,001h		;643b   ; pulsado
	ret			;643d
personajes_otro:		; El tablero siguiente
	ld a,(0c3ffh)		;643e   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	inc a			;6441
	cp 003h		;6442   ; tres
	jp nz,personajes_tablero		;6444   ; Uno de los tres
	xor a			;6447   ; nadie ha tocado nada
	ret			;6448
personajes_pies:		; Los pies de las del RPG
	ld a,(0c03eh)		;6449   ; cuadros que faltan para la siguiente unidad de tiempo
	bit 7,a		;644c   ; bit 7: negra?
	jp nz,personajes_sig		;644e   ; Otra
	and 007h		;6451   ; solo la pieza, sin color ni marcas
	cp 004h		;6453
	jp nc,personajes_sig		;6455   ; Otra
	ld de,0e080h		;6458
	cp 001h		;645b
	jr nz,personajes_pies_ya		;645d   ; Ocho lineas
	ld de,0e080h		;645f   ; el dibujo 0xE080
personajes_pies_ya:		; Ocho lineas
	ld a,008h		;6462
	ld (0c03ah),a		;6464   ; bytes por linea del dibujo
	ld a,008h		;6467
	ld (0c039h),a		;6469   ; donde se dejo el cursor; en el banco 7, lineas del dibujo
	push hl			;646c
	call pinta_de_rom		;646d   ; Copia a la VRAM HL el dibujo DE
	pop hl			;6470
	jp personajes_sig		;6471   ; Otra

; ----------------------------------------------------------------------
; DATOS listas_personajes: Los doce dibujos de cada tablero
;   0x6474..0x647a  (6 bytes)
DATA_listas_personajes:
	defw 05d8fh,05da7h,05dbfh	; 6474  -> DATA_dibujos_presenta_normal DATA_dibujos_presenta_battle DATA_dibujos_presenta_rpg

; ----------------------------------------------------------------------
; DATOS paletas_personajes: Las tres paletas
;   0x647a..0x64da  (96 bytes)
DATA_paletas_personajes:
	defb 000h,000h,011h,001h,022h,002h,033h,003h,044h,004h,055h,005h,066h,006h,077h,007h,012h,001h,013h,002h,043h,003h,034h,003h,045h,004h,057h,004h,065h,005h,076h,006h	; 647a  ....".3.D.U.f.w.....C.4.E.W.e.v.
	defb 000h,000h,010h,001h,021h,002h,032h,003h,043h,004h,054h,005h,044h,000h,044h,002h,011h,001h,022h,002h,033h,003h,044h,004h,056h,005h,012h,001h,023h,002h,034h,003h	; 649a  ....!.2.C.T.D.D...".3.D.V...#.4.
	defb 000h,000h,011h,001h,022h,002h,033h,003h,044h,004h,012h,001h,023h,002h,045h,002h,056h,003h,020h,001h,031h,002h,042h,003h,000h,001h,011h,002h,022h,003h,042h,001h	; 64ba  ....".3.D...#.E.V. .1.B.....".B.

; ----------------------------------------------------------------------
; DATOS textos_piezas: Los nombres de las seis piezas; el peon, «POWN»
;   0x64da..0x6510  (54 bytes)
DATA_textos_piezas:
	defb 036h,012h,050h,04fh,057h,04eh,020h,020h,000h	; 64da  6.POWN  .
	defb 032h,01fh,04bh,04eh,049h,047h,048h,054h,000h	; 64e3  2.KNIGHT.
	defb 032h,02ch,042h,049h,053h,048h,04fh,050h,000h	; 64ec  2,BISHOP.
	defb 036h,039h,052h,04fh,04fh,04bh,020h,020h,000h	; 64f5  69ROOK  .
	defb 034h,046h,051h,055h,045h,045h,04eh,020h,000h	; 64fe  4FQUEEN .
	defb 036h,053h,04bh,049h,04eh,047h,020h,020h,000h	; 6507  6SKING  .

; ======================================================================
; CODIGO 0x6510..0x65cd  (189 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El mate: una escena por tablero y por bando
; ----------------------------------------------------------------------
escena_mate:		; La escena del que ha perdido, con su musica, y el tiempo para seguir
	call musica_en_gancho		;6510   ; La interrupcion corre el tocador de musica
	ld hl,07600h		;6513   ; la VRAM 0x7600
	call 00171h		;6516   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,0d8h		;6519   ; sin sprites
	call 0f090h		;651b   ; a la VRAM
	ld a,(0c3ffh)		;651e   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	add a,a			;6521   ; dos por tablero
	ld b,a			;6522
	ld a,(0c5dch)		;6523   ; de quien es el turno: 0 blancas, 80h negras
	rlca			;6526   ; mas uno si pierden las negras
	add a,b			;6527
	ld hl,065cdh		;6528   ; la musica de cada escena
	add a,l			;652b   ; suma A a HL
	ld l,a			;652c
	jr nc,escena_mate_musica		;652d   ; La toca
	inc h			;652f   ; con el
escena_mate_musica:		; La toca
	ld a,(hl)			;6530
	push af			;6531
	call musica		;6532   ; ya suena, con el tablero delante
	call lee_mando_b7		;6535   ; Deja en C00C el mando del jugador
	ld a,(0c3feh)		;6538   ; 1 juega una persona, 0 demostracion
	or a			;653b   ; en la demostracion no espera
	jr z,escena_mate_pinta		;653c   ; Borra el sitio de la escena
escena_mate_boton:		; El tablero se queda a la vista hasta que se pulse el boton
	call lee_mando_b7		;653e   ; Deja en C00C el mando del jugador
	ld a,(0c00ch)		;6541   ; lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado
	bit 4,a		;6544
	jr nz,escena_mate_boton		;6546   ; El tablero se queda a la vista hasta que se pulse el boton
escena_mate_pinta:		; Borra el sitio de la escena
	call apaga_pantalla_b7		;6548   ; Sprites y pantalla fuera
	call paleta_negra_b7		;654b   ; Los 16 colores, a negro
	ld hl,0151fh		;654e   ; la VRAM 0x151F
	ld c,080h		;6551   ; 128 lineas
escena_mate_borra:		; Una linea
	call 00171h		;6553   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld b,040h		;6556
escena_mate_borra_b:		; 64 bytes
	xor a			;6558
	call 0f090h		;6559   ; a la VRAM
	djnz escena_mate_borra_b		;655c
	ld de,00080h		;655e
	add hl,de			;6561
	dec c			;6562
	jr nz,escena_mate_borra		;6563   ; Una linea
	ld a,(0c3ffh)		;6565   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	add a,a			;6568   ; dos bytes por entrada
	add a,004h		;6569   ; las imagenes 4 a 9
	ld b,a			;656b
	ld a,(0c5dch)		;656c   ; de quien es el turno: 0 blancas, 80h negras
	rlca			;656f
	add a,b			;6570
	call saca_imagen		;6571   ; descomprime
	ld de,08000h		;6574   ; desde 0x8000
	ld hl,0141eh		;6577   ; X = 60, Y = 40
	ld a,080h		;657a   ; 128 lineas
	ld (0c039h),a		;657c   ; donde se dejo el cursor; en el banco 7, lineas del dibujo
	ld a,040h		;657f   ; 128 puntos
	ld (0c03ah),a		;6581   ; bytes por linea del dibujo
	call pinta_de_ram		;6584   ; Lo mismo desde la RAM
	call enciende_pantalla_b7		;6587   ; Pantalla y sprites a la vista
	ld a,(0c113h)		;658a   ; 0FFh: la musica ya se ha acabado
	cp 0ffh		;658d   ; 0FFh?
	jr nz,escena_mate_ve		;658f   ; Sube su paleta y espera
	call musica		;6591   ; Toca la cancion A
	pop af			;6594
	push af			;6595
	cp 004h		;6596   ; la 4 y la 9 vuelven a sonar
	call z,musica		;6598   ; Toca la cancion A
	pop af			;659b
	push af			;659c
	cp 009h		;659d
	call z,musica		;659f   ; Toca la cancion A
escena_mate_ve:		; Sube su paleta y espera
	pop af			;65a2
	ld a,(0c3ffh)		;65a3   ; el tablero: 0 NORMAL, 1 BATTLE, 2 RPG
	add a,a			;65a6   ; por 32
	ld l,a			;65a7
	ld a,(0c5dch)		;65a8   ; de quien es el turno: 0 blancas, 80h negras
	rlca			;65ab
	add a,l			;65ac
	add a,a			;65ad
	add a,a			;65ae
	add a,a			;65af
	add a,a			;65b0
	add a,a			;65b1   ; por 32
	ld h,000h		;65b2
	ld l,a			;65b4
	ld de,065d3h		;65b5   ; las seis paletas
	add hl,de			;65b8
	ld (0c041h),hl		;65b9   ; puntero de paso
	call sube_paleta_b7		;65bc   ; De negro a la paleta HL en siete pasos, como b00
	ld a,005h		;65bf   ; 1.280 cuadros para pulsar y seguir
	call espera_boton		;65c1   ; Espera A x 256 cuadros
	ld (0c03bh),a		;65c4   ; color de los letreros; en el banco 7, opcion o cuenta
	ld hl,(0c041h)		;65c7   ; puntero de paso
	jp baja_paleta		;65ca   ; a negro

; ----------------------------------------------------------------------
; DATOS musicas_mate: Que musica lleva cada escena: 4, 9, 8, 2, 6 y 1
;   0x65cd..0x65d3  (6 bytes)
DATA_musicas_mate:
	defb 004h,009h,008h,002h,006h,001h	; 65cd

; ----------------------------------------------------------------------
; DATOS paletas_mate: Las seis paletas
;   0x65d3..0x6693  (192 bytes)
DATA_paletas_mate:
	defb 000h,000h,000h,000h,012h,001h,034h,003h,056h,005h,023h,002h,045h,004h,067h,006h,020h,000h,021h,001h,075h,006h,054h,004h,010h,000h,031h,001h,042h,003h,077h,007h	; 65d3  ......4.V.#.E.g. .!.u.T...1.B.w.
	defb 000h,000h,000h,000h,012h,001h,034h,003h,056h,005h,023h,002h,045h,004h,067h,006h,065h,005h,021h,001h,076h,006h,054h,004h,010h,000h,031h,001h,042h,003h,077h,007h	; 65f3  ......4.V.#.E.g.e.!.v.T...1.B.w.
	defb 000h,000h,000h,000h,001h,001h,022h,003h,044h,005h,022h,002h,044h,004h,066h,006h,031h,001h,011h,001h,062h,003h,076h,006h,051h,002h,020h,000h,030h,000h,077h,007h	; 6613  ......".D.".D.f.1...b.v.Q. .0.w.
	defb 000h,000h,000h,000h,011h,001h,022h,003h,044h,005h,033h,003h,044h,004h,066h,006h,031h,001h,023h,004h,062h,003h,065h,005h,051h,002h,041h,001h,007h,001h,077h,007h	; 6633  ......".D.3.D.f.1.#.b.e.Q.A...w.
	defb 000h,000h,000h,000h,001h,002h,022h,004h,044h,006h,023h,002h,045h,004h,067h,006h,041h,001h,020h,000h,061h,002h,072h,001h,051h,001h,020h,000h,030h,000h,077h,007h	; 6653  ......".D.#.E.g.A. .a.r.Q. .0.w.
	defb 000h,000h,000h,000h,001h,002h,022h,004h,044h,006h,023h,002h,045h,004h,067h,006h,063h,003h,064h,005h,061h,006h,050h,000h,007h,001h,021h,001h,044h,004h,077h,007h	; 6673  ......".D.#.E.g.c.d.a.P...!.D.w.

; ======================================================================
; CODIGO 0x6693..0x677d  (234 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La historia: el baron Von Kempelen y su maquina, si no se quiere seguir
; ----------------------------------------------------------------------
historia:		; Dos dibujos y dos paginas de texto en SCREEN 8
	ld a,0ffh		;6693   ; la cancion 255
	call musica		;6695   ; Toca la cancion A
	call musica_en_gancho		;6698   ; La interrupcion corre el tocador de musica
	call apaga_pantalla_b7		;669b   ; Sprites y pantalla fuera
	ld a,(0f3dfh)		;669e   ; copia de R#0
	and 0f1h		;66a1
	or 00eh		;66a3   ; SCREEN 8
	ld c,000h		;66a5   ; R#0
	ld b,a			;66a7
	call 00047h		;66a8   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld hl,00000h		;66ab   ; desde la VRAM 0x0000
	ld bc,0d400h		;66ae   ; 0xD400 bytes
	xor a			;66b1
	call 0016bh		;66b2   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	ld a,002h		;66b5   ; la imagen 2
	call saca_imagen		;66b7   ; Descomprime la imagen A en la RAM, desde 0x8000
	ld a,005h		;66ba   ; la musica 5
	call musica		;66bc   ; Toca la cancion A
	ld hl,00a10h		;66bf   ; a la izquierda
	call historia_dibujo		;66c2   ; 112 x 112 puntos
	ld a,003h		;66c5   ; la imagen 3
	call saca_imagen		;66c7   ; Descomprime la imagen A en la RAM, desde 0x8000
	ld hl,00a80h		;66ca
	call historia_dibujo		;66cd   ; a la derecha
	ld hl,00a80h		;66d0
	ld a,06ch		;66d3
	call historia_dibujo		;66d5   ; y otra vez encima, sin efecto
	ld a,(0f3e0h)		;66d8   ; copia de R#1
	set 6,a		;66db   ; a la vista
	ld c,001h		;66dd   ; R#1
	ld b,a			;66df
	call 00047h		;66e0   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ld a,007h		;66e3
	ld (0c006h),a		;66e5   ; color de las letras y sus marcas: bit 7 negativo, bit 6 doble alto
	ld b,007h		;66e8   ; siete renglones
	ld hl,0677dh		;66ea   ; «One of the great surprises...»
	call historia_texto		;66ed   ; Escribe B renglones, letra a letra
	ld a,001h		;66f0   ; 1 x 256 cuadros
	call espera_boton		;66f2   ; Espera A x 256 cuadros
	or a			;66f5   ; cero?
	ret nz			;66f6   ; pulsado
	ld hl,08008h		;66f7   ; borra el texto
	ld bc,03e00h		;66fa   ; 0x3E00 bytes
	call 0016bh		;66fd   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | BIGFIL
	ld b,009h		;6700   ; nueve renglones
	ld hl,06854h		;6702   ; «The program was named after...»
	call historia_texto		;6705   ; Escribe B renglones, letra a letra
	ld a,001h		;6708   ; 1 x 256 cuadros
	call espera_boton		;670a   ; Espera A x 256 cuadros
	ret			;670d
historia_texto:		; Escribe B renglones, letra a letra
	push bc			;670e
	ld e,(hl)			;670f   ; la direccion de la tabla
	inc hl			;6710
	ld d,(hl)			;6711
	inc hl			;6712
	ex de,hl			;6713
historia_letra:		; Una letra
	ld a,(de)			;6714
	or a			;6715   ; cero?
	jr z,historia_renglon		;6716   ; El siguiente
	call letra_b7		;6718   ; Pinta la letra A en la direccion HL de la VRAM y deja HL en la siguiente
	push hl			;671b
	push de			;671c
	push bc			;671d
	ld bc,00150h		;671e   ; 336 vueltas entre letra y letra
historia_espera:		; Un boton corta la historia
	push bc			;6721
	call lee_mando_b7		;6722   ; Deja en C00C el mando del jugador
	ld a,(0c00ch)		;6725   ; lo que se pulsa: 0-3 direcciones, 4 elegir, 5 deshacer; a cero, pulsado
	bit 4,a		;6728
	pop bc			;672a
	jr z,historia_corta		;672b   ; Fuera, de golpe
	dec bc			;672d
	ld a,b			;672e
	or c			;672f   ; BC es cero?
	jr nz,historia_espera		;6730   ; Un boton corta la historia
	pop bc			;6732
	pop de			;6733
	pop hl			;6734
	inc de			;6735
	jr historia_letra		;6736
historia_renglon:		; El siguiente
	ex de,hl			;6738
	inc hl			;6739
	pop bc			;673a
	djnz historia_texto		;673b
	ret			;673d
historia_corta:		; Fuera, de golpe
	pop bc			;673e
	pop de			;673f
	pop hl			;6740
	pop bc			;6741
	pop af			;6742
	ret			;6743
historia_dibujo:		; 112 x 112 puntos
	ld (0c03bh),a		;6744   ; color de los letreros; en el banco 7, opcion o cuenta
	ld de,08000h		;6747
	ld c,070h		;674a
historia_dibujo_linea:		; Una linea
	ld b,070h		;674c
	call 00171h		;674e   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
historia_dibujo_punto:		; Un punto
	ld a,(de)			;6751
	inc de			;6752
	call 0f090h		;6753   ; a la VRAM
	djnz historia_dibujo_punto		;6756
	inc h			;6758
	dec c			;6759
	jr nz,historia_dibujo_linea		;675a   ; Una linea
	ret			;675c
sin_uso_trozo:		; Copia 16 lineas de 8 bytes saltando de 64 en 64. Nadie la llama
	ld c,010h		;675d
sin_uso_trozo_linea:		; Una linea
	ld b,008h		;675f
	call 00171h		;6761   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
sin_uso_trozo_byte:		; Un byte
	ld a,(de)			;6764
	inc de			;6765
	call 0f090h		;6766   ; a la VRAM
	djnz sin_uso_trozo_byte		;6769
	ld a,038h		;676b
	add a,e			;676d
	ld e,a			;676e
	jr nc,sin_uso_trozo_sig		;676f   ; La siguiente
	inc d			;6771
sin_uso_trozo_sig:		; La siguiente
	ld a,080h		;6772
	add a,l			;6774   ; suma A a HL
	ld l,a			;6775
	jr nc,sin_uso_trozo_cuenta		;6776   ; Dieciseis
	inc h			;6778   ; con el
sin_uso_trozo_cuenta:		; Dieciseis
	dec c			;6779
	jr nz,sin_uso_trozo_linea		;677a   ; Una linea
	ret			;677c

; ----------------------------------------------------------------------
; DATOS textos_historia_1: La primera pagina, siete renglones
;   0x677d..0x6854  (215 bytes)
DATA_textos_historia_1:
	defb 008h,080h,020h,04fh,06eh,065h,020h,06fh,066h,020h,074h,068h,065h,020h,067h,072h	; 677d  .. One of the gr
	defb 065h,061h,074h,020h,073h,075h,072h,070h,072h,069h,073h,065h,073h,020h,06fh,06eh	; 678d  eat surprises on
	defb 000h,008h,089h,074h,068h,065h,020h,020h,035h,074h,068h,020h,020h,057h,06fh,072h	; 679d  ...the  5th  Wor
	defb 06ch,064h,020h,020h,04dh,069h,063h,072h,06fh,063h,06fh,06dh,070h,075h,074h,065h	; 67ad  ld  Microcompute
	defb 072h,000h,008h,092h,043h,068h,065h,073h,073h,020h,020h,043h,068h,061h,06dh,070h	; 67bd  r...Chess  Champ
	defb 069h,06fh,06eh,073h,068h,069h,070h,020h,020h,069h,06eh,000h,008h,09bh,041h,06dh	; 67cd  ionship  in...Am
	defb 073h,074h,065h,072h,064h,061h,06dh,02ch,020h,020h,053h,065h,070h,074h,065h,06dh	; 67dd  sterdam,  Septem
	defb 076h,065h,072h,020h,020h,031h,039h,038h,035h,02ch,000h,008h,0a4h,077h,061h,073h	; 67ed  ver  1985,...was
	defb 020h,074h,068h,065h,020h,069h,06eh,074h,072h,06fh,064h,075h,063h,074h,069h,06fh	; 67fd   the introductio
	defb 06eh,020h,06fh,066h,020h,061h,020h,06eh,065h,077h,000h,008h,0adh,043h,036h,034h	; 680d  n of a new...C64
	defb 020h,070h,072h,06fh,067h,072h,061h,06dh,02ch,020h,063h,061h,06ch,06ch,065h,064h	; 681d   program, called
	defb 020h,04bh,065h,06dh,070h,065h,06ch,065h,06eh,02ch,000h,008h,0b6h,063h,072h,065h	; 682d   Kempelen,...cre
	defb 061h,074h,065h,064h,020h,062h,079h,020h,041h,074h,074h,069h,06ch,061h,020h,04bh	; 683d  ated by Attila K
	defb 06fh,076h,061h,063h,073h,02eh,000h	; 684d

; ----------------------------------------------------------------------
; DATOS textos_historia_2: La segunda, nueve
;   0x6854..0x696a  (278 bytes)
DATA_textos_historia_2:
	defb 008h,080h,020h,054h,068h,065h,020h,070h,072h,06fh,067h,072h,061h,06dh,020h,077h	; 6854  .. The program w
	defb 061h,073h,020h,06eh,061h,06dh,065h,064h,020h,061h,066h,074h,065h,072h,000h,008h	; 6864  as named after..
	defb 089h,074h,068h,065h,020h,020h,066h,061h,06dh,06fh,075h,073h,020h,020h,020h,031h	; 6874  .the  famous   1
	defb 038h,074h,068h,020h,020h,043h,065h,06eh,074h,075h,072h,079h,000h,008h,092h,048h	; 6884  8th  Century...H
	defb 075h,06eh,067h,061h,072h,069h,061h,06eh,020h,042h,061h,072h,06fh,06eh,020h,06fh	; 6894  ungarian Baron o
	defb 066h,020h,04bh,065h,06dh,070h,065h,06ch,065h,06eh,02ch,000h,008h,09bh,063h,06fh	; 68a4  f Kempelen,...co
	defb 075h,06eh,063h,065h,06ch,06ch,06fh,072h,020h,020h,069h,06eh,020h,020h,074h,068h	; 68b4  uncellor  in  th
	defb 065h,020h,063h,06fh,075h,072h,074h,020h,06fh,066h,000h,008h,0a4h,051h,075h,065h	; 68c4  e court of...Que
	defb 065h,06eh,020h,020h,04dh,061h,072h,069h,061h,020h,020h,054h,068h,065h,072h,065h	; 68d4  en  Maria  There
	defb 073h,061h,02ch,020h,020h,020h,061h,06eh,064h,000h,008h,0adh,063h,072h,065h,061h	; 68e4  sa,   and...crea
	defb 074h,06fh,072h,020h,020h,06fh,066h,020h,020h,074h,068h,065h,020h,066h,069h,072h	; 68f4  tor  of  the fir
	defb 073h,074h,020h,063h,068h,065h,073h,073h,000h,008h,0b6h,070h,06ch,061h,079h,069h	; 6904  st chess...playi
	defb 06eh,067h,020h,06dh,061h,063h,068h,069h,06eh,065h,020h,069h,06eh,020h,020h,068h	; 6914  ng machine in  h
	defb 069h,073h,074h,06fh,072h,079h,02eh,000h,008h,0bfh,020h,054h,068h,069h,073h,020h	; 6924  istory.... This
	defb 020h,063h,061h,072h,074h,072h,069h,064h,067h,065h,020h,070h,072h,06fh,067h,072h	; 6934   cartridge progr
	defb 061h,06dh,020h,020h,069h,073h,000h,008h,0c8h,070h,072h,06fh,067h,072h,061h,06dh	; 6944  am  is...program
	defb 065h,064h,020h,020h,020h,066h,06fh,072h,020h,020h,04dh,053h,058h,032h,020h,020h	; 6954  ed   for  MSX2
	defb 075h,073h,065h,072h,02eh,000h	; 6964

; ======================================================================
; CODIGO 0x696a..0x6b70  (518 bytes)
; ======================================================================


forma_rotulo:		; El rotulo de la portada se forma a puntos sueltos: tres pasadas, un byte de cada tres
	xor a			;696a
	ld (0c040h),a		;696b   ; de donde sale la pieza, en letras; en el banco 7, contador
	ld (0c045h),a		;696e   ; por donde empieza la linea
	ld c,000h		;6971   ; primera pasada
forma_pasada:		; Una pasada
	push bc			;6973
	push hl			;6974
	push de			;6975
	ld c,008h		;6976
forma_tramo:		; Ocho tramos
	ld b,00ah		;6978
forma_banda:		; Diez bandas a la vez, separadas 8 lineas
	push bc			;697a
	push hl			;697b
	push de			;697c
forma_byte:		; Uno de cada tres
	ld a,003h		;697d
	add a,l			;697f   ; suma A a HL
	ld l,a			;6980
	jr nc,forma_byte_ram		;6981   ; Y el mismo en el dibujo
	inc h			;6983   ; con el
forma_byte_ram:		; Y el mismo en el dibujo
	ld a,003h		;6984
	add a,e			;6986
	ld e,a			;6987
	jr nc,forma_cuenta		;6988   ; Hasta acabar la linea de 80 bytes
	inc d			;698a
forma_cuenta:		; Hasta acabar la linea de 80 bytes
	ld a,(0c040h)		;698b   ; de donde sale la pieza, en letras; en el banco 7, contador
	add a,003h		;698e
	ld (0c040h),a		;6990   ; de donde sale la pieza, en letras; en el banco 7, contador
	and a			;6993
	ld a,(0c040h)		;6994   ; de donde sale la pieza, en letras; en el banco 7, contador
	cp 050h		;6997
	jr nc,forma_linea		;6999   ; Fin de la linea
	call 00171h		;699b   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT
	ld a,(de)			;699e
	call 0f090h		;699f   ; a la VRAM
	push af			;69a2
	pop af			;69a3
	jr forma_byte		;69a4
forma_linea:		; Fin de la linea
	push af			;69a6
	ld a,00ah		;69a7
	cp b			;69a9   ; la primera banda dice por donde se sigue
	jr nz,forma_banda_sig		;69aa   ; A la banda siguiente
	pop af			;69ac
	sub 050h		;69ad
	ld (0c03bh),a		;69af   ; color de los letreros; en el banco 7, opcion o cuenta
	ld (0c041h),de		;69b2   ; puntero de paso
	ld (0c043h),hl		;69b6   ; la paleta que se ve; en el banco 7, direccion de paso
	push af			;69b9
forma_banda_sig:		; A la banda siguiente
	pop af			;69ba
	ld a,(0c045h)		;69bb   ; por donde empieza la linea
	ld (0c040h),a		;69be   ; de donde sale la pieza, en letras; en el banco 7, contador
	pop de			;69c1
	pop hl			;69c2
	ld bc,00400h		;69c3   ; 8 lineas de pantalla
	add hl,bc			;69c6
	ld bc,00280h		;69c7   ; 8 del dibujo, a 80 bytes
	ex de,hl			;69ca
	add hl,bc			;69cb
	ex de,hl			;69cc
	pop bc			;69cd
	dec b			;69ce
	jr nz,forma_banda		;69cf   ; Diez bandas a la vez, separadas 8 lineas
	ld a,(0c03bh)		;69d1   ; color de los letreros; en el banco 7, opcion o cuenta
	ld (0c040h),a		;69d4   ; de donde sale la pieza, en letras; en el banco 7, contador
	ld (0c045h),a		;69d7   ; por donde empieza la linea
	ld hl,(0c043h)		;69da   ; la paleta que se ve; en el banco 7, direccion de paso
	ld a,030h		;69dd
	add a,l			;69df   ; suma A a HL
	ld l,a			;69e0
	jr nc,forma_tramo_sig		;69e1   ; El tramo siguiente
	inc h			;69e3   ; con el
forma_tramo_sig:		; El tramo siguiente
	ld de,(0c041h)		;69e4   ; puntero de paso
	dec c			;69e8
	jr nz,forma_tramo		;69e9   ; Ocho tramos
	pop de			;69eb
	pop hl			;69ec
	dec de			;69ed
	dec hl			;69ee
	pop bc			;69ef
	inc c			;69f0
	ld a,c			;69f1
	cpl			;69f2   ; le da la vuelta a los bits
	inc a			;69f3
	ld (0c045h),a		;69f4   ; por donde empieza la linea
	ld (0c040h),a		;69f7   ; de donde sale la pieza, en letras; en el banco 7, contador
	ld a,c			;69fa
	cp 003h		;69fb   ; tres pasadas
	jp nz,forma_pasada		;69fd   ; Una pasada
	ret			;6a00

; ----------------------------------------------------------------------
; Fundidos
; ----------------------------------------------------------------------
sube_paleta_b7:		; De negro a la paleta HL en siete pasos, como b00:575B
	ex de,hl			;6a01
	ld b,020h		;6a02
	ld hl,0c047h		;6a04   ; la paleta que se ve
sube_paleta_b7_cero:		; Empieza en negro
	ld (hl),000h		;6a07
	inc hl			;6a09
	djnz sube_paleta_b7_cero		;6a0a
	ex de,hl			;6a0c
	ld de,0c047h		;6a0d   ; la paleta que se ve
	ld b,007h		;6a10
sube_paleta_b7_paso:		; Un paso
	ld a,b			;6a12
	rlca			;6a13
	rlca			;6a14
	rlca			;6a15
	rlca			;6a16   ; al nibble alto
	ld (0c046h),a		;6a17   ; el paso del fundido
	push hl			;6a1a
	push de			;6a1b
	ld c,000h		;6a1c
sube_paleta_b7_azul:		; El azul
	ld a,(hl)			;6a1e
	and 00fh		;6a1f   ; el nibble bajo
	cp b			;6a21
	jr c,sube_paleta_b7_rojo		;6a22   ; El rojo
	ld a,(de)			;6a24
	inc a			;6a25
	ld (de),a			;6a26
sube_paleta_b7_rojo:		; El rojo
	ld a,(hl)			;6a27
	and 0f0h		;6a28   ; el nibble alto
	push hl			;6a2a
	ld hl,0c046h		;6a2b   ; el paso del fundido
	cp (hl)			;6a2e
	pop hl			;6a2f
	jr c,sube_paleta_b7_verde		;6a30   ; El verde
	ld a,(de)			;6a32
	add a,010h		;6a33
	ld (de),a			;6a35
sube_paleta_b7_verde:		; El verde
	ld a,(de)			;6a36
	ld (0c067h),a		;6a37   ; rojo y azul del color
	inc de			;6a3a
	inc hl			;6a3b
	ld a,(hl)			;6a3c
	cp b			;6a3d
	jr c,sube_paleta_b7_pon		;6a3e   ; Al VDP
	ld a,(de)			;6a40
	inc a			;6a41
	ld (de),a			;6a42
sube_paleta_b7_pon:		; Al VDP
	ld a,(de)			;6a43
	push hl			;6a44
	push de			;6a45
	ld e,a			;6a46
	ld a,(0c067h)		;6a47   ; rojo y azul del color
	ld d,c			;6a4a
	ld ix,0014dh		;6a4b   ; SETPLT
	call 0015fh		;6a4f   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	pop de			;6a52
	pop hl			;6a53
	push bc			;6a54
	ld bc,00300h		;6a55
sube_paleta_b7_espera:		; Espera
	dec bc			;6a58
	ld a,b			;6a59
	or c			;6a5a   ; BC es cero?
	jr nz,sube_paleta_b7_espera		;6a5b   ; Espera
	pop bc			;6a5d
	inc de			;6a5e
	inc hl			;6a5f
	inc c			;6a60
	ld a,c			;6a61
	cp 010h		;6a62
	jr nz,sube_paleta_b7_azul		;6a64   ; El azul
	pop de			;6a66
	pop hl			;6a67
	dec b			;6a68
	jr nz,sube_paleta_b7_paso		;6a69   ; Un paso
	ret			;6a6b
baja_paleta:		; De la paleta HL a negro en siete pasos
	push hl			;6a6c
	ld de,0c047h		;6a6d   ; la paleta que se ve
	ld bc,00020h		;6a70
	ldir		;6a73   ; los copia
	pop hl			;6a75
	ld de,0c047h		;6a76   ; la paleta que se ve
	ld b,007h		;6a79
baja_paleta_paso:		; Un paso
	ld c,000h		;6a7b
	push de			;6a7d
baja_paleta_azul:		; El azul
	ld a,(de)			;6a7e
	and 00fh		;6a7f   ; el nibble bajo
	or a			;6a81   ; cero?
	jr z,baja_paleta_rojo		;6a82   ; El rojo
	ld a,(de)			;6a84
	dec a			;6a85
	ld (de),a			;6a86
baja_paleta_rojo:		; El rojo
	ld a,(de)			;6a87
	and 0f0h		;6a88   ; el nibble alto
	or a			;6a8a   ; cero?
	jr z,baja_paleta_verde		;6a8b   ; El verde
	ld a,(de)			;6a8d
	sub 010h		;6a8e
	ld (de),a			;6a90
baja_paleta_verde:		; El verde
	ld a,(de)			;6a91
	ld (0c067h),a		;6a92   ; rojo y azul del color
	inc de			;6a95
	ld a,(de)			;6a96
	or a			;6a97   ; cero?
	jr z,baja_paleta_pon		;6a98   ; Al VDP
	dec a			;6a9a
	ld (de),a			;6a9b
baja_paleta_pon:		; Al VDP
	push de			;6a9c
	ld e,a			;6a9d
	ld a,(0c067h)		;6a9e   ; rojo y azul del color
	ld d,c			;6aa1
	ld ix,0014dh		;6aa2   ; SETPLT
	call 0015fh		;6aa6   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | EXTROM
	pop de			;6aa9
	push bc			;6aaa
	ld bc,00300h		;6aab
baja_paleta_espera:		; Espera
	dec bc			;6aae
	ld a,b			;6aaf
	or c			;6ab0   ; BC es cero?
	jr nz,baja_paleta_espera		;6ab1   ; Espera
	pop bc			;6ab3
	inc de			;6ab4
	inc c			;6ab5
	ld a,c			;6ab6
	cp 010h		;6ab7
	jr nz,baja_paleta_azul		;6ab9   ; El azul
	pop de			;6abb
	dec b			;6abc
	jr nz,baja_paleta_paso		;6abd   ; Un paso
	ret			;6abf

; ----------------------------------------------------------------------
; Las imagenes grandes: comprimidas por columnas
; ----------------------------------------------------------------------
saca_imagen:		; Descomprime la imagen A en la RAM, desde 0x8000
	ld c,a			;6ac0
	add a,a			;6ac1
	add a,a			;6ac2   ; por 4
	add a,c			;6ac3   ; cinco bytes por imagen
	ld hl,06b70h		;6ac4
	add a,l			;6ac7   ; suma A a HL
	ld l,a			;6ac8
	jr nc,saca_imagen_datos		;6ac9   ; Ancho, alto y donde esta
	inc h			;6acb   ; con el
saca_imagen_datos:		; Ancho, alto y donde esta
	ld a,(hl)			;6acc
	inc hl			;6acd
	ld (0c06ah),a		;6ace   ; bytes de ancho
	ld a,(hl)			;6ad1
	inc hl			;6ad2
	ld (0c06bh),a		;6ad3   ; lineas
	ld e,(hl)			;6ad6   ; la direccion de la tabla
	inc hl			;6ad7
	ld d,(hl)			;6ad8
	inc hl			;6ad9
	ld a,(hl)			;6ada
	ex de,hl			;6adb
	call apunta_rom_b7		;6adc   ; Direccion de 18 bits A
	ex de,hl			;6adf
	call descomprime		;6ae0   ; Repeticiones y tramos sueltos, de arriba abajo y columna a columna
	ld a,(0c001h)		;6ae3   ; la RAM, en 0x8000
	ld h,080h		;6ae6
	call 00024h		;6ae8   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	ei			;6aeb
	ret			;6aec
descomprime:		; Repeticiones y tramos sueltos, de arriba abajo y columna a columna
	ld hl,08000h		;6aed
	ld (0c068h),hl		;6af0   ; principio de la columna
	exx			;6af3
	ld a,(0c06bh)		;6af4   ; ancho del dibujo en bytes; en 6AC0, alto
	ld b,a			;6af7   ; lineas que faltan en esta columna
	exx			;6af8
descomprime_orden:		; Lee la orden
	push de			;6af9
	push hl			;6afa
	ld a,(0c000h)		;6afb   ; el cartucho en 0x8000...
	ld h,080h		;6afe
	call 00024h		;6b00   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	ei			;6b03
	pop hl			;6b04
	pop de			;6b05
	call lee_seguido_b00_b7		;6b06   ; la orden
	or a			;6b09
	ld b,a			;6b0a
	ret z			;6b0b   ; cero: fin
	jp m,descomprime_suelto		;6b0c   ; con el bit 7, tramo suelto
	call lee_seguido_b00_b7		;6b0f   ; el byte que se repite
	push de			;6b12
	push af			;6b13
	push bc			;6b14
	push hl			;6b15
	ld a,(0c001h)		;6b16   ; ...y otra vez la RAM
	ld h,080h		;6b19
	call 00024h		;6b1b   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	ei			;6b1e
	pop hl			;6b1f
	pop bc			;6b20
	pop af			;6b21
descomprime_repite:		; A veces
	push af			;6b22
	call descomprime_byte		;6b23   ; Un byte, y a la linea de abajo
	pop af			;6b26
	djnz descomprime_repite		;6b27
	pop de			;6b29
	jr descomprime_orden		;6b2a
descomprime_suelto:		; Un tramo de hasta 127 bytes
	res 7,b		;6b2c
	push bc			;6b2e
	push hl			;6b2f
	ld hl,0c06ch		;6b30   ; pasa por aqui: el cartucho y la RAM no caben a la vez en 0x8000
descomprime_lee:		; Los lee
	call lee_seguido_b00_b7		;6b33   ; Lee un byte de la ROM y salta al banco siguiente al llegar a 0xC000
	ld (hl),a			;6b36
	inc hl			;6b37
	djnz descomprime_lee		;6b38
	push de			;6b3a
	ld a,(0c001h)		;6b3b   ; la ranura de la RAM
	ld h,080h		;6b3e
	call 00024h		;6b40   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	ei			;6b43
	pop de			;6b44
	pop hl			;6b45
	pop bc			;6b46
	push de			;6b47
	ld de,0c06ch		;6b48   ; la pieza que hay en el destino
descomprime_pon:		; Y los pone
	ld a,(de)			;6b4b
	inc de			;6b4c
	call descomprime_byte		;6b4d   ; Un byte, y a la linea de abajo
	djnz descomprime_pon		;6b50
	pop de			;6b52
	jr descomprime_orden		;6b53
descomprime_byte:		; Un byte, y a la linea de abajo
	ld (hl),a			;6b55
	ld a,(0c06ah)		;6b56   ; alto del dibujo; fila; en 6AC0, ancho
	add a,l			;6b59   ; una linea mas abajo
	ld l,a			;6b5a
	jr nc,descomprime_columna		;6b5b   ; Al acabar la columna, a la siguiente
	inc h			;6b5d   ; con el
descomprime_columna:		; Al acabar la columna, a la siguiente
	exx			;6b5e
	djnz descomprime_fin		;6b5f
	exx			;6b61
	ld hl,(0c068h)		;6b62   ; principio de la columna
	inc hl			;6b65   ; un byte a la derecha
	ld (0c068h),hl		;6b66   ; principio de la columna
	exx			;6b69
	ld a,(0c06bh)		;6b6a   ; ancho del dibujo en bytes; en 6AC0, alto
	ld b,a			;6b6d
descomprime_fin:		; Vuelve al juego de registros normal
	exx			;6b6e
	ret			;6b6f

; ----------------------------------------------------------------------
; DATOS imagenes: Once imagenes: ancho en bytes, alto, direccion y banco (de
;   64 KB)
;   0x6b70..0x6ba7  (55 bytes)
DATA_imagenes:
	defb 040h,0d4h,0f6h,0b3h,001h	; 6b70
	defb 050h,050h,000h,0e8h,000h	; 6b75
	defb 070h,070h,000h,000h,001h	; 6b7a
	defb 070h,070h,098h,025h,001h	; 6b7f
	defb 040h,080h,0f3h,03fh,001h	; 6b84
	defb 040h,080h,01bh,050h,001h	; 6b89
	defb 040h,080h,0f0h,061h,001h	; 6b8e
	defb 040h,080h,0b2h,071h,001h	; 6b93
	defb 040h,080h,035h,089h,001h	; 6b98
	defb 040h,080h,0e0h,09dh,001h	; 6b9d
	defb 040h,0d4h,044h,0c3h,001h	; 6ba2

; ======================================================================
; CODIGO 0x6ba7..0x6be3  (60 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La musica: diez canciones escritas en letras, como las de PLAY del BASIC
; ----------------------------------------------------------------------
musica:		; Toca la cancion A; 0FFh la va apagando
	cp 0ffh		;6ba7   ; 0FFh?
	jr z,musica_apaga		;6ba9   ; Empieza a bajar el volumen
	push af			;6bab
	ld a,(0c154h)		;6bac   ; la que suena
	cp 0ffh		;6baf   ; 0FFh?
	jr z,musica_pon		;6bb1   ; La pone
	cp 003h		;6bb3   ; de la 3 en adelante no se corta en seco: se apaga
	jr nc,musica_no		;6bb5   ; La que suena sigue mandando
musica_pon:		; La pone
	pop af			;6bb7
	ld (0c154h),a		;6bb8   ; la cancion que suena
	push bc			;6bbb
	push de			;6bbc
	push hl			;6bbd
	add a,a			;6bbe   ; dos bytes por entrada
	ld hl,07a38h		;6bbf
	add a,l			;6bc2   ; suma A a HL
	ld l,a			;6bc3
	jr nc,musica_pon_ya		;6bc4   ; Direccion de la cancion
	inc h			;6bc6   ; con el
musica_pon_ya:		; Direccion de la cancion
	ld e,(hl)			;6bc7   ; la direccion de la tabla
	inc hl			;6bc8
	ld d,(hl)			;6bc9
	call musica_arranca		;6bca   ; Prepara los tres canales con la cancion DE
	pop hl			;6bcd
	pop de			;6bce
	pop bc			;6bcf
	ret			;6bd0
musica_no:		; La que suena sigue mandando
	pop af			;6bd1
musica_apaga:		; Empieza a bajar el volumen
	ld a,(0c154h)		;6bd2   ; la cancion que suena
	cp 0ffh		;6bd5   ; 0FFh?
	ret z			;6bd7
	ld a,0ffh		;6bd8   ; 0FFh: ninguno
	ld (0c154h),a		;6bda   ; la cancion que suena
	ld a,00ch		;6bdd   ; doce pasos
	ld (0c155h),a		;6bdf   ; los puntos de volumen que quedan al apagarse
	ret			;6be2

; ----------------------------------------------------------------------
; DATOS cancion_0: La portada
;   0x6be3..0x6ed2  (751 bytes)
DATA_cancion_0:
	defb 054h,033h,02ah,030h,02ch,031h,035h,02ch,030h,02ch,030h,02ch,031h,033h,02ch,031h	; 6be3  T3*0,15,0,0,13,1
	defb 02ch,035h,04fh,036h,023h,043h,034h,04fh,035h,041h,04fh,036h,044h,04fh,035h,042h	; 6bf3  ,5O6#C4O5AO6DO5B
	defb 038h,047h,034h,04fh,036h,023h,043h,04fh,035h,041h,04fh,036h,044h,04fh,035h,042h	; 6c03  8G4O6#CO5AO6DO5B
	defb 038h,047h,034h,041h,047h,042h,047h,04fh,036h,023h,043h,04fh,035h,041h,04fh,036h	; 6c13  8G4AGBGO6#CO5AO6
	defb 044h,04fh,035h,042h,038h,047h,034h,04fh,036h,023h,043h,04fh,035h,041h,04fh,036h	; 6c23  DO5B8G4O6#CO5AO6
	defb 044h,04fh,035h,042h,038h,047h,034h,041h,047h,042h,047h,04fh,036h,023h,043h,04fh	; 6c33  DO5B8G4AGBGO6#CO
	defb 035h,041h,04fh,036h,045h,044h,038h,04fh,035h,042h,034h,04fh,036h,023h,043h,04fh	; 6c43  5AO6ED8O5B4O6#CO
	defb 035h,041h,04fh,036h,045h,044h,038h,04fh,035h,042h,034h,042h,041h,047h,038h,04fh	; 6c53  5AO6ED8O5B4BAG8O
	defb 036h,023h,043h,034h,04fh,035h,041h,04fh,036h,045h,044h,038h,04fh,035h,042h,034h	; 6c63  6#C4O5AO6ED8O5B4
	defb 04fh,036h,023h,043h,04fh,035h,041h,04fh,036h,045h,044h,038h,04fh,035h,042h,034h	; 6c73  O6#CO5AO6ED8O5B4
	defb 042h,041h,047h,038h,05bh,032h,023h,046h,034h,047h,041h,042h,035h,032h,023h,046h	; 6c83  BAG8[2#F4GAB52#F
	defb 034h,047h,042h,041h,035h,032h,05dh,05bh,034h,044h,034h,023h,046h,041h,023h,043h	; 6c93  4GBA52][4D4#FA#C
	defb 045h,047h,044h,023h,046h,041h,023h,043h,045h,047h,044h,023h,046h,041h,038h,05dh	; 6ca3  EGD#FA#CEGD#FA8]
	defb 05bh,032h,04fh,036h,023h,043h,033h,044h,023h,043h,032h,04fh,035h,042h,034h,041h	; 6cb3  [2O6#C3D#C2O5B4A
	defb 031h,032h,041h,033h,042h,041h,032h,047h,034h,047h,041h,038h,041h,034h,047h,042h	; 6cc3  12A3BA2G4GA8A4GB
	defb 047h,04fh,036h,023h,043h,033h,044h,023h,043h,032h,04fh,035h,042h,034h,041h,031h	; 6cd3  GO6#C3D#C2O5B4A1
	defb 032h,041h,033h,042h,041h,032h,047h,034h,047h,031h,032h,047h,033h,041h,042h,032h	; 6ce3  2A3BA2G4G12G3AB2
	defb 04fh,036h,023h,043h,033h,044h,045h,032h,05dh,05dh,03ah,054h,033h,02ah,030h,02ch	; 6cf3  O6#C3DE2]]:T3*0,
	defb 031h,033h,02ch,030h,02ch,030h,02ch,031h,033h,02ch,031h,02ch,035h,04fh,035h,023h	; 6d03  13,0,0,13,1,5O5#
	defb 043h,038h,044h,031h,036h,023h,043h,038h,044h,031h,036h,044h,038h,044h,023h,043h	; 6d13  C8D16#C8D16D8D#C
	defb 044h,031h,036h,023h,043h,038h,044h,031h,036h,044h,038h,044h,023h,043h,044h,031h	; 6d23  D16#C8D16D8D#CD1
	defb 036h,023h,043h,038h,044h,031h,036h,044h,038h,044h,023h,043h,044h,031h,036h,023h	; 6d33  6#C8D16D8D#CD16#
	defb 043h,038h,044h,031h,036h,044h,038h,044h,04fh,034h,041h,041h,041h,041h,041h,041h	; 6d43  C8D16D8DO4AAAAAA
	defb 041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h	; 6d53  AAAAAAAAAAAAAAAA
	defb 041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,031h,032h,041h,041h,041h	; 6d63  AAAAAAAAAAA12AAA
	defb 041h,038h,041h,041h,031h,032h,041h,041h,041h,041h,038h,041h,041h,031h,032h,041h	; 6d73  A8AA12AAAA8AA12A
	defb 041h,041h,041h,038h,041h,041h,031h,032h,041h,041h,041h,041h,038h,041h,04fh,035h	; 6d83  AAA8AA12AAAA8AO5
	defb 023h,043h,031h,032h,044h,023h,043h,04fh,034h,041h,041h,038h,041h,04fh,035h,023h	; 6d93  #C12D#CO4AA8AO5#
	defb 043h,031h,032h,044h,023h,043h,04fh,034h,041h,041h,038h,041h,04fh,035h,023h,043h	; 6da3  C12D#CO4AA8AO5#C
	defb 031h,032h,044h,023h,043h,04fh,034h,041h,041h,038h,041h,04fh,035h,023h,043h,031h	; 6db3  12D#CO4AA8AO5#C1
	defb 032h,044h,023h,043h,04fh,034h,041h,041h,038h,041h,05dh,03ah,054h,033h,02ah,030h	; 6dc3  2D#CO4AA8A]:T3*0
	defb 02ch,031h,034h,02ch,030h,02ch,030h,02ch,031h,031h,02ch,031h,02ch,035h,04fh,034h	; 6dd3  ,14,0,0,11,1,5O4
	defb 041h,038h,047h,031h,036h,041h,038h,047h,031h,036h,047h,038h,047h,041h,047h,031h	; 6de3  A8G16A8G16G8GAG1
	defb 036h,041h,038h,047h,031h,036h,047h,038h,047h,041h,047h,031h,036h,041h,038h,047h	; 6df3  6A8G16G8GAG16A8G
	defb 031h,036h,047h,038h,047h,041h,047h,031h,036h,041h,038h,04fh,032h,044h,034h,023h	; 6e03  16G8GAG16A8O2D4#
	defb 046h,047h,04fh,033h,043h,038h,04fh,032h,042h,034h,047h,041h,05bh,032h,04fh,033h	; 6e13  FGO3C8O2B4GA[2O3
	defb 044h,047h,04fh,034h,044h,04fh,033h,047h,04fh,034h,044h,04fh,033h,047h,044h,047h	; 6e23  DGO4DO3GO4DO3GDG
	defb 04fh,034h,044h,04fh,033h,047h,04fh,034h,044h,04fh,033h,047h,044h,047h,04fh,034h	; 6e33  O4DO3GO4DO3GDGO4
	defb 044h,04fh,033h,044h,05dh,05bh,032h,044h,047h,04fh,034h,044h,04fh,032h,044h,04fh	; 6e43  DO3D][2DGO4DO2DO
	defb 034h,044h,04fh,033h,047h,044h,047h,04fh,034h,044h,04fh,032h,044h,04fh,034h,044h	; 6e53  4DO3GDGO4DO2DO4D
	defb 04fh,033h,047h,044h,047h,04fh,034h,044h,04fh,033h,044h,05dh,05bh,032h,042h,031h	; 6e63  O3GDGO4DO3D][2B1
	defb 032h,041h,042h,038h,044h,034h,047h,041h,047h,044h,042h,047h,041h,05dh,04fh,032h	; 6e73  2AB8D4GAGDBGA]O2
	defb 042h,031h,032h,041h,042h,038h,04fh,034h,044h,034h,047h,041h,047h,044h,042h,047h	; 6e83  B12AB8O4D4GAGDBG
	defb 041h,04fh,032h,042h,031h,032h,041h,042h,038h,04fh,034h,044h,034h,047h,041h,047h	; 6e93  AO2B12AB8O4D4GAG
	defb 044h,042h,04fh,035h,023h,043h,044h,04fh,034h,041h,031h,032h,047h,044h,044h,044h	; 6ea3  DBO5#CDO4A12GDDD
	defb 038h,044h,041h,031h,032h,047h,044h,044h,044h,038h,044h,041h,031h,032h,047h,044h	; 6eb3  8DA12GDDD8DA12GD
	defb 044h,044h,038h,044h,041h,031h,032h,047h,044h,044h,044h,038h,044h,05dh,000h	; 6ec3  DD8DA12GDDD8D].

; ----------------------------------------------------------------------
; DATOS cancion_1: Mate en el tablero RPG a las negras
;   0x6ed2..0x6fe7  (277 bytes)
DATA_cancion_1:
	defb 054h,031h,02ah,030h,02ch,031h,033h,02ch,030h,02ch,030h,02ch,031h,033h,02ch,031h	; 6ed2  T1*0,13,0,0,13,1
	defb 02ch,038h,05bh,04fh,035h,047h,031h,036h,044h,045h,046h,045h,044h,047h,044h,045h	; 6ee2  ,8[O5G16DEFEDGDE
	defb 04fh,034h,041h,042h,04fh,035h,043h,047h,044h,045h,046h,038h,047h,041h,031h,036h	; 6ef2  O4ABO5CGDEF8GA16
	defb 047h,035h,041h,047h,036h,046h,031h,036h,045h,035h,046h,045h,036h,044h,031h,036h	; 6f02  G5AG6F16E5FE6D16
	defb 04fh,034h,041h,035h,047h,041h,036h,042h,031h,036h,04fh,035h,043h,05dh,03ah,054h	; 6f12  O4A5GA6B16O5C]:T
	defb 031h,02ah,030h,02ch,031h,033h,02ch,030h,02ch,030h,02ch,031h,033h,02ch,031h,02ch	; 6f22  1*0,13,0,0,13,1,
	defb 038h,052h,034h,05bh,052h,034h,04fh,035h,047h,031h,036h,044h,045h,046h,045h,044h	; 6f32  8R4[R4O5G16DEFED
	defb 047h,044h,045h,04fh,034h,041h,042h,04fh,035h,043h,047h,044h,045h,046h,038h,047h	; 6f42  GDEO4ABO5CGDEF8G
	defb 041h,031h,036h,047h,035h,041h,047h,036h,046h,031h,036h,045h,035h,046h,045h,036h	; 6f52  A16G5AG6F16E5FE6
	defb 044h,031h,036h,04fh,034h,041h,035h,047h,041h,036h,042h,031h,036h,04fh,035h,043h	; 6f62  D16O4A5GA6B16O5C
	defb 031h,032h,047h,031h,036h,04fh,036h,044h,045h,046h,045h,044h,04fh,035h,047h,04fh	; 6f72  12G16O6DEFEDO5GO
	defb 036h,044h,045h,04fh,035h,041h,042h,04fh,036h,043h,047h,044h,045h,046h,038h,047h	; 6f82  6DEO5ABO6CGDEF8G
	defb 041h,031h,036h,047h,035h,041h,047h,036h,046h,031h,036h,045h,035h,046h,045h,036h	; 6f92  A16G5AG6F16E5FE6
	defb 044h,031h,036h,04fh,035h,041h,035h,047h,047h,036h,042h,031h,036h,04fh,036h,043h	; 6fa2  D16O5A5GG6B16O6C
	defb 05dh,03ah,054h,031h,02ah,031h,033h,02ch,031h,031h,02ch,030h,02ch,030h,02ch,031h	; 6fb2  ]:T1*13,11,0,0,1
	defb 031h,02ch,031h,02ch,031h,030h,05bh,04fh,033h,05bh,047h,031h,036h,052h,033h,032h	; 6fc2  1,1,10[O3[G16R32
	defb 046h,031h,036h,052h,033h,032h,047h,031h,036h,052h,033h,032h,044h,031h,036h,052h	; 6fd2  F16R32G16R32D16R
	defb 033h,032h,05dh,05dh,000h	; 6fe2

; ----------------------------------------------------------------------
; DATOS cancion_2_3: Las canciones 2 y 3 son la misma
;   0x6fe7..0x70ec  (261 bytes)
DATA_cancion_2_3:
	defb 054h,032h,02ah,030h,02ch,031h,035h,02ch,030h,02ch,030h,02ch,031h,034h,02ch,031h	; 6fe7  T2*0,15,0,0,14,1
	defb 02ch,035h,05bh,032h,04fh,035h,047h,034h,052h,047h,023h,046h,052h,023h,046h,043h	; 6ff7  ,5[2O5G4RG#FR#FC
	defb 044h,045h,043h,044h,038h,044h,023h,046h,034h,045h,023h,046h,047h,041h,038h,047h	; 7007  DECD8D#F4E#FGA8G
	defb 034h,023h,046h,047h,038h,05dh,04fh,036h,043h,034h,052h,043h,04fh,035h,042h,052h	; 7017  4#FG8]O6C4RCO5BR
	defb 042h,047h,038h,041h,034h,042h,04fh,036h,044h,038h,04fh,034h,044h,044h,044h,044h	; 7027  BG8A4BO6D8O4DDDD
	defb 034h,045h,023h,046h,047h,041h,038h,04fh,036h,043h,034h,052h,043h,04fh,035h,042h	; 7037  4E#FGA8O6C4RCO5B
	defb 052h,042h,047h,041h,042h,047h,041h,038h,052h,034h,038h,05dh,03ah,054h,032h,02ah	; 7047  RBGABGA8R48]:T2*
	defb 030h,02ch,031h,035h,02ch,030h,02ch,030h,02ch,031h,032h,02ch,031h,02ch,035h,04fh	; 7057  0,15,0,0,12,1,5O
	defb 034h,041h,031h,032h,04fh,035h,044h,04fh,034h,041h,031h,036h,044h,038h,044h,044h	; 7067  4A12O5DO4A16D8DD
	defb 044h,044h,044h,044h,05bh,032h,041h,031h,032h,042h,041h,031h,036h,044h,038h,041h	; 7077  DDDD[2A12BA16D8A
	defb 038h,04fh,035h,044h,034h,04fh,034h,041h,04fh,035h,044h,045h,044h,038h,045h,034h	; 7087  8O5D4O4AO5DED8E4
	defb 044h,045h,038h,05dh,04fh,034h,041h,031h,032h,04fh,035h,044h,04fh,034h,041h,031h	; 7097  DE8]O4A12O5DO4A1
	defb 036h,044h,038h,044h,044h,044h,044h,044h,044h,05dh,05dh,03ah,054h,032h,02ah,030h	; 70a7  6D8DDDDDD]]:T2*0
	defb 02ch,031h,035h,02ch,030h,02ch,030h,02ch,031h,032h,02ch,031h,02ch,035h,05bh,034h	; 70b7  ,15,0,0,12,1,5[4
	defb 04fh,034h,044h,031h,032h,044h,043h,031h,036h,04fh,033h,041h,038h,044h,034h,047h	; 70c7  O4D12DC16O3A8D4G
	defb 041h,04fh,034h,043h,04fh,033h,047h,041h,044h,047h,041h,04fh,035h,043h,04fh,034h	; 70d7  AO4CO3GADGAO5CO4
	defb 047h,041h,05dh,05dh,03ah	; 70e7

; ----------------------------------------------------------------------
; DATOS cancion_4: Mate en el NORMAL a las blancas
;   0x70ec..0x71c6  (218 bytes)
DATA_cancion_4:
	defb 054h,031h,02ah,030h,02ch,031h,033h,02ch,030h,02ch,030h,02ch,031h,033h,02ch,033h	; 70ec  T1*0,13,0,0,13,3
	defb 02ch,034h,030h,04fh,032h,046h,036h,034h,045h,039h,036h,044h,033h,032h,045h,046h	; 70fc  ,40O2F64E96D32EF
	defb 023h,047h,039h,036h,041h,033h,032h,043h,039h,036h,043h,031h,031h,043h,043h,031h	; 710c  #G96A32C96C11CC1
	defb 030h,043h,039h,036h,043h,031h,031h,043h,043h,031h,030h,043h,038h,052h,035h,036h	; 711c  0C96C11CC10C8R56
	defb 044h,038h,052h,035h,036h,03ah,054h,031h,02ah,030h,02ch,031h,033h,02ch,030h,02ch	; 712c  D8R56:T1*0,13,0,
	defb 030h,02ch,031h,033h,02ch,033h,02ch,034h,030h,04fh,033h,046h,036h,034h,045h,039h	; 713c  0,13,3,40O3F64E9
	defb 036h,044h,033h,032h,045h,046h,023h,047h,039h,036h,041h,033h,032h,043h,039h,036h	; 714c  6D32EF#G96A32C96
	defb 043h,031h,031h,043h,043h,031h,030h,043h,039h,036h,043h,031h,031h,043h,043h,031h	; 715c  C11CC10C96C11CC1
	defb 030h,043h,031h,036h,052h,034h,038h,044h,031h,036h,052h,034h,038h,03ah,054h,031h	; 716c  0C16R48D16R48:T1
	defb 02ah,031h,034h,02ch,031h,034h,02ch,030h,02ch,031h,02ch,031h,033h,02ch,031h,02ch	; 717c  *14,14,0,1,13,1,
	defb 037h,04fh,032h,05bh,031h,030h,04eh,033h,031h,043h,038h,047h,04eh,031h,036h,047h	; 718c  7O2[10N31C8GN16G
	defb 04eh,033h,031h,047h,047h,04eh,030h,047h,04eh,033h,032h,047h,04eh,033h,031h,047h	; 719c  N31GGN0GN32GN31G
	defb 05dh,04eh,033h,031h,047h,033h,032h,04eh,036h,034h,052h,033h,032h,04eh,033h,031h	; 71ac  ]N31G32N64R32N31
	defb 047h,033h,032h,04eh,036h,034h,052h,033h,032h,000h	; 71bc  G32N64R32.

; ----------------------------------------------------------------------
; DATOS cancion_5: La historia
;   0x71c6..0x745c  (662 bytes)
DATA_cancion_5:
	defb 054h,033h,02ah,030h,02ch,031h,031h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,032h	; 71c6  T3*0,11,0,0,10,2
	defb 030h,04fh,033h,041h,031h,036h,052h,038h,04fh,034h,041h,04fh,033h,023h,047h,031h	; 71d6  0O3A16R8O4AO3#G1
	defb 036h,052h,038h,04fh,034h,023h,047h,04fh,033h,045h,031h,036h,052h,038h,04fh,034h	; 71e6  6R8O4#GO3E16R8O4
	defb 045h,04fh,033h,041h,031h,036h,052h,038h,04fh,034h,041h,04fh,033h,041h,031h,036h	; 71f6  EO3A16R8O4AO3A16
	defb 052h,038h,04fh,034h,041h,04fh,033h,041h,031h,036h,052h,038h,04fh,034h,041h,04fh	; 7206  R8O4AO3A16R8O4AO
	defb 033h,047h,031h,036h,052h,038h,04fh,034h,047h,04fh,033h,043h,031h,036h,052h,038h	; 7216  3G16R8O4GO3C16R8
	defb 04fh,034h,043h,04fh,033h,043h,031h,036h,052h,038h,04fh,034h,043h,04fh,033h,042h	; 7226  O4CO3C16R8O4CO3B
	defb 031h,036h,052h,038h,04fh,034h,042h,04fh,033h,042h,031h,036h,052h,038h,04fh,034h	; 7236  16R8O4BO3B16R8O4
	defb 042h,04fh,033h,041h,031h,036h,052h,038h,04fh,034h,041h,04fh,033h,041h,031h,036h	; 7246  BO3A16R8O4AO3A16
	defb 052h,038h,04fh,034h,041h,04fh,033h,023h,047h,031h,036h,052h,038h,041h,045h,031h	; 7256  R8O4AO3#G16R8AE1
	defb 036h,052h,038h,04fh,034h,045h,04fh,033h,041h,031h,036h,052h,038h,04fh,034h,041h	; 7266  6R8O4EO3A16R8O4A
	defb 043h,031h,036h,052h,038h,04fh,035h,043h,04fh,033h,042h,031h,036h,052h,038h,04fh	; 7276  C16R8O5CO3B16R8O
	defb 034h,042h,04fh,033h,042h,031h,036h,052h,038h,04fh,034h,042h,04fh,033h,041h,031h	; 7286  4BO3B16R8O4BO3A1
	defb 036h,052h,038h,04fh,034h,041h,04fh,033h,041h,031h,036h,052h,038h,04fh,034h,041h	; 7296  6R8O4AO3A16R8O4A
	defb 04fh,033h,023h,047h,031h,036h,052h,038h,041h,04fh,033h,045h,031h,036h,052h,038h	; 72a6  O3#G16R8AO3E16R8
	defb 04fh,034h,045h,04fh,033h,041h,031h,036h,052h,03ah,054h,033h,02ah,030h,02ch,031h	; 72b6  O4EO3A16R:T3*0,1
	defb 031h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,032h,030h,052h,038h,04fh,034h,041h	; 72c6  1,0,0,10,20R8O4A
	defb 04fh,035h,043h,04fh,034h,045h,052h,023h,047h,042h,045h,052h,023h,047h,042h,045h	; 72d6  O5CO4ER#GBER#GBE
	defb 052h,041h,04fh,035h,043h,04fh,034h,045h,052h,041h,04fh,035h,043h,04fh,034h,043h	; 72e6  RAO5CO4ERAO5CO4C
	defb 052h,047h,04fh,035h,043h,04fh,034h,043h,052h,042h,04fh,035h,044h,04fh,034h,047h	; 72f6  RGO5CO4CRBO5DO4G
	defb 052h,047h,04fh,035h,043h,04fh,034h,043h,052h,04fh,035h,043h,045h,04fh,034h,045h	; 7306  RGO5CO4CRO5CEO4E
	defb 052h,023h,046h,042h,04fh,033h,042h,052h,04fh,034h,042h,04fh,035h,044h,04fh,033h	; 7316  R#FBO3BRO4BO5DO3
	defb 042h,052h,04fh,034h,045h,041h,04fh,033h,041h,052h,04fh,034h,041h,04fh,035h,045h	; 7326  BRO4EAO3ARO4AO5E
	defb 04fh,034h,045h,052h,042h,04fh,035h,045h,04fh,034h,045h,052h,042h,04fh,035h,045h	; 7336  O4ERBO5EO4ERBO5E
	defb 04fh,034h,045h,052h,04fh,035h,043h,045h,04fh,034h,041h,052h,04fh,035h,043h,045h	; 7346  O4ERO5CEO4ARO5CE
	defb 04fh,034h,045h,052h,04fh,034h,023h,046h,042h,04fh,033h,042h,052h,04fh,034h,042h	; 7356  O4ERO4#FBO3BRO4B
	defb 04fh,035h,044h,04fh,034h,044h,052h,038h,045h,041h,04fh,033h,041h,052h,04fh,034h	; 7366  O5DO4DR8EAO3ARO4
	defb 041h,04fh,035h,045h,04fh,034h,045h,052h,042h,04fh,035h,045h,04fh,034h,045h,052h	; 7376  AO5EO4ERBO5EO4ER
	defb 042h,04fh,035h,045h,04fh,034h,045h,052h,04fh,035h,043h,045h,04fh,034h,041h,03ah	; 7386  BO5EO4ERO5CEO4A:
	defb 054h,033h,02ah,030h,02ch,031h,032h,02ch,030h,02ch,030h,02ch,031h,032h,02ch,032h	; 7396  T3*0,12,0,0,12,2
	defb 030h,04fh,035h,043h,033h,032h,04fh,034h,042h,042h,034h,04fh,035h,043h,044h,031h	; 73a6  0O5C32O4BB4O5CD1
	defb 036h,043h,034h,04fh,034h,042h,042h,038h,04fh,035h,043h,043h,031h,036h,043h,032h	; 73b6  6C4O4BB8O5CC16C2
	defb 034h,043h,034h,044h,023h,044h,038h,045h,045h,045h,044h,034h,045h,046h,031h,036h	; 73c6  4C4D#D8EEED4EF16
	defb 045h,034h,044h,044h,038h,045h,045h,031h,036h,045h,033h,032h,023h,044h,044h,038h	; 73d6  E4DD8EE16E32#DD8
	defb 04fh,034h,042h,034h,04fh,035h,023h,043h,044h,038h,045h,034h,044h,044h,038h,023h	; 73e6  O4B4O5#CD8E4DD8#
	defb 043h,043h,031h,036h,043h,033h,032h,04fh,034h,042h,031h,036h,04fh,035h,043h,04fh	; 73f6  CC16C32O4B16O5CO
	defb 034h,042h,034h,04fh,035h,043h,044h,031h,036h,043h,034h,04fh,034h,042h,041h,038h	; 7406  4B4O5CD16C4O4BA8
	defb 041h,034h,042h,04fh,035h,043h,038h,043h,034h,044h,045h,033h,032h,023h,044h,044h	; 7416  A4BO5C8C4DE32#DD
	defb 038h,04fh,034h,042h,034h,04fh,035h,023h,043h,044h,038h,045h,034h,044h,044h,038h	; 7426  8O4B4O5#CD8E4DD8
	defb 023h,043h,043h,031h,036h,043h,033h,032h,04fh,034h,042h,031h,036h,04fh,035h,043h	; 7436  #CC16C32O4B16O5C
	defb 04fh,034h,042h,034h,04fh,035h,043h,044h,031h,036h,043h,034h,04fh,034h,042h,04fh	; 7446  O4B4O5CD16C4O4BO
	defb 034h,041h,031h,036h,052h,000h	; 7456

; ----------------------------------------------------------------------
; DATOS cancion_6: Mate en el RPG a las blancas
;   0x745c..0x75d5  (377 bytes)
DATA_cancion_6:
	defb 054h,032h,02ah,031h,034h,02ch,031h,032h,02ch,030h,02ch,030h,02ch,031h,032h,02ch	; 745c  T2*14,12,0,0,12,
	defb 032h,02ch,031h,032h,04fh,032h,044h,038h,04fh,033h,044h,031h,036h,04fh,032h,047h	; 746c  2,12O2D8O3D16O2G
	defb 038h,041h,031h,036h,044h,04fh,033h,043h,04fh,032h,041h,044h,038h,04fh,033h,044h	; 747c  8A16DO3CO2AD8O3D
	defb 031h,036h,04fh,032h,047h,038h,041h,031h,036h,047h,038h,041h,04fh,033h,044h,04fh	; 748c  16O2G8A16G8AO3DO
	defb 032h,047h,041h,04fh,033h,043h,04fh,032h,044h,04fh,033h,044h,031h,036h,04fh,032h	; 749c  2GAO3CO2DO3D16O2
	defb 047h,038h,041h,031h,036h,044h,04fh,033h,043h,04fh,032h,041h,044h,038h,04fh,033h	; 74ac  G8A16DO3CO2AD8O3
	defb 044h,031h,036h,04fh,032h,047h,038h,041h,031h,036h,047h,038h,041h,04fh,033h,043h	; 74bc  D16O2G8A16G8AO3C
	defb 04fh,032h,047h,04fh,033h,044h,04fh,032h,041h,05dh,03ah,054h,032h,02ah,031h,034h	; 74cc  O2GO3DO2A]:T2*14
	defb 02ch,031h,032h,02ch,030h,02ch,030h,02ch,031h,032h,02ch,032h,02ch,031h,032h,052h	; 74dc  ,12,0,0,12,2,12R
	defb 031h,036h,05bh,04fh,032h,044h,038h,04fh,033h,044h,031h,036h,04fh,032h,047h,038h	; 74ec  16[O2D8O3D16O2G8
	defb 041h,031h,036h,044h,04fh,033h,043h,04fh,032h,041h,044h,038h,04fh,033h,044h,031h	; 74fc  A16DO3CO2AD8O3D1
	defb 036h,04fh,032h,047h,038h,041h,031h,036h,047h,038h,041h,04fh,033h,044h,04fh,032h	; 750c  6O2G8A16G8AO3DO2
	defb 047h,041h,04fh,033h,043h,04fh,032h,044h,04fh,033h,044h,031h,036h,04fh,032h,047h	; 751c  GAO3CO2DO3D16O2G
	defb 038h,041h,031h,036h,044h,04fh,033h,043h,04fh,032h,041h,044h,038h,04fh,033h,044h	; 752c  8A16DO3CO2AD8O3D
	defb 031h,036h,04fh,032h,047h,038h,041h,031h,036h,047h,038h,041h,04fh,033h,043h,04fh	; 753c  16O2G8A16G8AO3CO
	defb 032h,047h,04fh,033h,044h,04fh,032h,041h,05dh,03ah,054h,032h,02ah,031h,034h,02ch	; 754c  2GO3DO2A]:T2*14,
	defb 031h,032h,02ch,030h,02ch,030h,02ch,031h,032h,02ch,032h,02ch,031h,032h,052h,033h	; 755c  12,0,0,12,2,12R3
	defb 032h,05bh,04fh,032h,044h,038h,04fh,033h,044h,031h,036h,04fh,032h,047h,038h,041h	; 756c  2[O2D8O3D16O2G8A
	defb 031h,036h,044h,04fh,033h,043h,04fh,032h,041h,044h,038h,04fh,033h,044h,031h,036h	; 757c  16DO3CO2AD8O3D16
	defb 04fh,032h,047h,038h,041h,031h,036h,047h,038h,041h,04fh,033h,044h,04fh,032h,047h	; 758c  O2G8A16G8AO3DO2G
	defb 041h,04fh,033h,043h,04fh,032h,044h,04fh,033h,044h,031h,036h,04fh,032h,047h,038h	; 759c  AO3CO2DO3D16O2G8
	defb 041h,031h,036h,044h,04fh,033h,043h,04fh,032h,041h,044h,038h,04fh,033h,044h,031h	; 75ac  A16DO3CO2AD8O3D1
	defb 036h,04fh,032h,047h,038h,041h,031h,036h,047h,038h,041h,04fh,033h,043h,04fh,032h	; 75bc  6O2G8A16G8AO3CO2
	defb 047h,04fh,033h,044h,04fh,032h,041h,05dh,000h	; 75cc  GO3DO2A].

; ----------------------------------------------------------------------
; DATOS cancion_8: Mate en el BATTLE a las blancas
;   0x75d5..0x7725  (336 bytes)
DATA_cancion_8:
	defb 054h,031h,02ah,030h,02ch,031h,035h,02ch,030h,02ch,030h,02ch,031h,031h,02ch,031h	; 75d5  T1*0,15,0,0,11,1
	defb 02ch,035h,04fh,036h,024h,045h,038h,043h,046h,043h,047h,043h,05dh,03ah,054h,031h	; 75e5  ,5O6$E8CFCGC]:T1
	defb 02ah,030h,02ch,031h,035h,02ch,030h,02ch,030h,02ch,031h,034h,02ch,031h,02ch,035h	; 75f5  *0,15,0,0,14,1,5
	defb 052h,039h,036h,04fh,035h,043h,031h,036h,024h,045h,034h,046h,047h,038h,041h,024h	; 7605  R96O5C16$E4FG8A$
	defb 042h,04fh,036h,043h,031h,036h,04fh,035h,024h,042h,034h,041h,024h,042h,041h,047h	; 7615  BO6C16O5$B4A$BAG
	defb 046h,047h,038h,043h,024h,045h,047h,046h,044h,04fh,034h,024h,042h,041h,024h,042h	; 7625  FG8C$EGFDO4$BA$B
	defb 04fh,035h,043h,044h,043h,024h,045h,043h,052h,043h,052h,043h,052h,043h,024h,045h	; 7635  O5CDC$ECRCRCRC$E
	defb 046h,047h,041h,024h,042h,043h,034h,024h,045h,046h,047h,041h,024h,042h,024h,042h	; 7645  FGA$BC4$EFGA$B$B
	defb 038h,04fh,036h,043h,04fh,035h,047h,043h,024h,045h,046h,024h,045h,047h,024h,045h	; 7655  8O6CO5GC$EF$EG$E
	defb 043h,052h,043h,052h,043h,052h,04fh,034h,024h,042h,052h,024h,042h,052h,024h,042h	; 7665  CRCRCRO4$BR$BR$B
	defb 052h,047h,052h,047h,052h,047h,052h,043h,052h,043h,052h,043h,052h,031h,030h,034h	; 7675  RGRGRGRCRCRCR104
	defb 05dh,03ah,054h,031h,02ah,030h,02ch,031h,035h,02ch,030h,02ch,030h,02ch,031h,031h	; 7685  ]:T1*0,15,0,0,11
	defb 02ch,031h,02ch,035h,05bh,032h,04fh,034h,043h,038h,04fh,033h,047h,04fh,034h,044h	; 7695  ,1,5[2O4C8O3GO4D
	defb 04fh,033h,047h,04fh,034h,045h,04fh,033h,047h,05dh,05bh,032h,04fh,033h,043h,031h	; 76a5  O3GO4EO3G][2O3C1
	defb 036h,046h,024h,042h,047h,046h,038h,024h,045h,031h,036h,046h,038h,05dh,04fh,034h	; 76b5  6F$BGF8$E16F8]O4
	defb 043h,031h,036h,04fh,033h,024h,042h,04fh,034h,043h,04fh,033h,043h,047h,038h,024h	; 76c5  C16O3$BO4CO3CG8$
	defb 045h,031h,036h,046h,038h,043h,031h,036h,024h,045h,046h,04fh,032h,024h,042h,038h	; 76d5  E16F8C16$EFO2$B8
	defb 04fh,033h,024h,045h,043h,04fh,032h,024h,042h,04fh,033h,043h,031h,036h,05bh,032h	; 76e5  O3$ECO2$BO3C16[2
	defb 04fh,032h,047h,032h,034h,04fh,033h,043h,05dh,05bh,032h,04fh,032h,024h,042h,031h	; 76f5  O2G24O3C][2O2$B1
	defb 036h,04fh,033h,024h,045h,043h,05dh,05bh,032h,04fh,034h,043h,038h,04fh,033h,047h	; 7705  6O3$EC][2O4C8O3G
	defb 04fh,034h,044h,04fh,033h,047h,04fh,034h,024h,045h,04fh,033h,047h,05dh,05dh,000h	; 7715  O4DO3GO4$EO3G]].

; ----------------------------------------------------------------------
; DATOS cancion_9: Mate en el NORMAL a las negras
;   0x7725..0x7920  (507 bytes)
DATA_cancion_9:
	defb 054h,031h,02ah,030h,02ch,031h,035h,02ch,030h,02ch,030h,02ch,031h,034h,02ch,031h	; 7725  T1*0,15,0,0,14,1
	defb 02ch,035h,05bh,034h,052h,031h,036h,04fh,035h,045h,045h,05dh,041h,038h,047h,04fh	; 7735  ,5[4R16O5EE]A8GO
	defb 036h,043h,04fh,035h,047h,04fh,036h,045h,043h,047h,045h,047h,046h,045h,044h,047h	; 7745  6CO5GO6ECGEGFEDG
	defb 043h,045h,043h,045h,04fh,035h,047h,04fh,036h,047h,043h,045h,043h,045h,04fh,035h	; 7755  CECEO5GO6GCECEO5
	defb 047h,04fh,036h,043h,04fh,035h,042h,04fh,036h,043h,04fh,035h,042h,04fh,036h,043h	; 7765  GO6CO5BO6CO5BO6C
	defb 04fh,035h,042h,04fh,036h,046h,045h,044h,043h,04fh,035h,041h,046h,045h,052h,045h	; 7775  O5BO6FEDCO5AFERE
	defb 046h,045h,046h,04fh,036h,043h,052h,04fh,035h,042h,041h,047h,031h,036h,042h,038h	; 7785  FEFO6CRO5BAG16B8
	defb 047h,042h,04fh,036h,044h,047h,046h,045h,046h,047h,046h,044h,046h,045h,031h,036h	; 7795  GBO6DGFEFGFDFE16
	defb 052h,043h,046h,038h,047h,034h,046h,045h,038h,044h,043h,031h,036h,052h,031h,039h	; 77a5  RCF8G4FE8DC16R19
	defb 032h,04fh,035h,041h,038h,047h,04fh,036h,043h,04fh,035h,047h,04fh,036h,045h,043h	; 77b5  2O5A8GO6CO5GO6EC
	defb 047h,045h,047h,046h,045h,044h,047h,043h,045h,043h,045h,04fh,035h,047h,04fh,036h	; 77c5  GEGFEDGCECEO5GO6
	defb 047h,043h,045h,043h,045h,04fh,035h,047h,04fh,036h,043h,04fh,035h,042h,04fh,036h	; 77d5  GCECEO5GO6CO5BO6
	defb 043h,04fh,035h,042h,04fh,036h,043h,04fh,035h,042h,04fh,036h,046h,045h,044h,043h	; 77e5  CO5BO6CO5BO6FEDC
	defb 04fh,035h,041h,046h,045h,052h,045h,046h,045h,046h,04fh,036h,043h,052h,04fh,035h	; 77f5  O5AFEREFEFO6CRO5
	defb 042h,041h,047h,031h,036h,042h,038h,047h,042h,04fh,036h,044h,047h,046h,045h,046h	; 7805  BAG16B8GBO6DGFEF
	defb 047h,046h,044h,046h,045h,031h,036h,052h,043h,046h,038h,047h,034h,046h,045h,038h	; 7815  GFDFE16RCF8G4FE8
	defb 044h,043h,031h,036h,052h,039h,036h,04fh,035h,043h,031h,036h,052h,04fh,034h,042h	; 7825  DC16R96O5C16RO4B
	defb 04fh,035h,043h,052h,052h,05dh,03ah,054h,031h,02ah,030h,02ch,031h,035h,02ch,030h	; 7835  O5CRR]:T1*0,15,0
	defb 02ch,030h,02ch,031h,031h,02ch,031h,02ch,035h,05bh,034h,052h,031h,036h,04fh,035h	; 7845  ,0,11,1,5[4R16O5
	defb 043h,043h,05dh,05bh,038h,052h,043h,043h,05dh,05bh,034h,052h,04fh,034h,042h,042h	; 7855  CC][8RCC][4RO4BB
	defb 05dh,05bh,031h,032h,052h,04fh,035h,043h,043h,05dh,05bh,034h,052h,04fh,034h,042h	; 7865  ][12RO5CC][4RO4B
	defb 042h,05dh,052h,04fh,035h,043h,043h,052h,04fh,034h,042h,042h,047h,052h,047h,047h	; 7875  B]RO5CCRO4BBGRGG
	defb 052h,052h,05dh,03ah,054h,031h,02ah,030h,02ch,031h,035h,02ch,030h,02ch,030h,02ch	; 7885  RR]:T1*0,15,0,0,
	defb 031h,031h,02ch,031h,02ch,035h,05bh,032h,04fh,034h,043h,031h,036h,047h,047h,04fh	; 7895  11,1,5[2O4C16GGO
	defb 033h,047h,04fh,034h,047h,047h,05dh,05bh,032h,043h,047h,047h,04fh,033h,047h,04fh	; 78a5  3GO4GG][2CGGO3GO
	defb 034h,047h,047h,05dh,05bh,032h,04fh,033h,041h,04fh,034h,041h,041h,04fh,033h,046h	; 78b5  4GG][2O3AO4AAO3F
	defb 04fh,034h,041h,041h,05dh,05bh,032h,04fh,033h,042h,04fh,034h,047h,047h,04fh,033h	; 78c5  O4AA][2O3BO4GGO3
	defb 047h,04fh,034h,047h,047h,05dh,05bh,034h,043h,047h,047h,04fh,033h,047h,04fh,034h	; 78d5  GO4GG][4CGGO3GO4
	defb 047h,047h,05dh,05bh,032h,04fh,033h,041h,04fh,034h,041h,041h,04fh,033h,046h,04fh	; 78e5  GG][2O3AO4AAO3FO
	defb 034h,041h,041h,05dh,05bh,032h,04fh,033h,042h,04fh,034h,047h,047h,04fh,033h,047h	; 78f5  4AA][2O3BO4GGO3G
	defb 04fh,034h,047h,047h,05dh,043h,047h,047h,04fh,033h,047h,04fh,034h,047h,047h,043h	; 7905  O4GG]CGGO3GO4GGC
	defb 052h,04fh,033h,047h,04fh,034h,043h,052h,052h,05dh,000h	; 7915  RO3GO4CRR].

; ----------------------------------------------------------------------
; DATOS cancion_7: Al empezar la partida
;   0x7920..0x7a38  (280 bytes)
DATA_cancion_7:
	defb 054h,031h,02ah,030h,02ch,031h,032h,02ch,030h,02ch,030h,02ch,031h,032h,02ch,031h	; 7920  T1*0,12,0,0,12,1
	defb 02ch,035h,04fh,034h,042h,031h,036h,052h,038h,042h,034h,042h,042h,031h,036h,052h	; 7930  ,5O4B16R8B4BB16R
	defb 038h,042h,034h,042h,042h,038h,023h,047h,045h,023h,047h,042h,023h,047h,042h,04fh	; 7940  8B4BB8#GE#GB#GBO
	defb 035h,045h,04fh,034h,042h,023h,047h,045h,023h,047h,042h,023h,047h,042h,04fh,035h	; 7950  5EO4B#GE#GB#GBO5
	defb 045h,05bh,034h,04fh,034h,042h,031h,036h,052h,038h,042h,034h,042h,05dh,05bh,034h	; 7960  E[4O4B16R8B4B][4
	defb 042h,038h,042h,034h,042h,042h,038h,042h,05dh,042h,037h,032h,03ah,054h,031h,02ah	; 7970  B8B4BB8B]B72:T1*
	defb 030h,02ch,031h,032h,02ch,030h,02ch,030h,02ch,031h,032h,02ch,031h,02ch,035h,052h	; 7980  0,12,0,0,12,1,5R
	defb 031h,032h,038h,04fh,035h,023h,047h,031h,036h,052h,038h,023h,047h,034h,023h,047h	; 7990  128O5#G16R8#G4#G
	defb 023h,047h,031h,036h,052h,038h,023h,047h,034h,023h,047h,023h,047h,038h,023h,046h	; 79a0  #G16R8#G4#G#G8#F
	defb 045h,023h,046h,023h,047h,042h,041h,023h,047h,023h,046h,023h,047h,023h,046h,041h	; 79b0  E#F#GBA#G#F#G#FA
	defb 023h,047h,023h,046h,045h,023h,047h,05bh,034h,023h,046h,038h,023h,046h,034h,023h	; 79c0  #G#FE#G[4#F8#F4#
	defb 046h,023h,046h,038h,023h,046h,05dh,023h,046h,037h,032h,03ah,054h,031h,02ah,030h	; 79d0  F#F8#F]#F72:T1*0
	defb 02ch,031h,032h,02ch,030h,02ch,030h,02ch,031h,032h,02ch,031h,02ch,035h,052h,039h	; 79e0  ,12,0,0,12,1,5R9
	defb 036h,05bh,033h,04fh,035h,045h,031h,036h,052h,038h,045h,034h,045h,05dh,045h,038h	; 79f0  6[3O5E16R8E4E]E8
	defb 04fh,034h,042h,023h,047h,042h,04fh,035h,045h,023h,047h,023h,046h,045h,04fh,034h	; 7a00  O4B#GBO5E#G#FEO4
	defb 042h,04fh,035h,045h,04fh,034h,042h,04fh,035h,023h,046h,045h,04fh,034h,042h,023h	; 7a10  BO5EO4BO5#FEO4B#
	defb 047h,04fh,035h,045h,05bh,034h,023h,044h,023h,044h,034h,023h,044h,023h,044h,038h	; 7a20  GO5E[4#D#D4#D#D8
	defb 023h,044h,05dh,023h,044h,037h,032h,000h	; 7a30  #D]#D72.

; ----------------------------------------------------------------------
; DATOS tabla_canciones: Donde esta cada una
;   0x7a38..0x7a4c  (20 bytes)
DATA_tabla_canciones:
	defw 06be3h,06ed2h,06fe7h,06fe7h,070ech	; 7a38
	defw 071c6h,0745ch,07920h,075d5h,07725h	; 7a42

; ======================================================================
; CODIGO 0x7a4c..0x7de7  (923 bytes)
; ======================================================================


musica_arranca:		; Prepara los tres canales con la cancion DE
	ld hl,0c0f2h		;7a4c   ; las pilas de los corchetes, vacias
	ld (0c0ech),hl		;7a4f   ; la pila de corchetes del canal A
	ld hl,0c0fbh		;7a52   ; la pila del canal B
	ld (0c0eeh),hl		;7a55   ; la del canal B
	ld hl,0c104h		;7a58   ; la pila del canal C
	ld (0c0f0h),hl		;7a5b   ; la del canal C
	ld hl,0c10dh		;7a5e   ; donde empieza cada voz
	ld b,006h		;7a61
musica_arranca_borra:		; Punteros de canal, a 0FFh
	ld (hl),0ffh		;7a63
	inc hl			;7a65
	djnz musica_arranca_borra		;7a66
	ld hl,0c10dh		;7a68   ; donde empieza cada voz
	ld b,003h		;7a6b   ; tres voces
musica_voz:		; Donde empieza cada voz
	ld (hl),e			;7a6d
	inc hl			;7a6e
	ld (hl),d			;7a6f
	inc hl			;7a70
musica_voz_busca:		; Van separadas por dos puntos
	ld a,(de)			;7a71
	inc de			;7a72
	or a			;7a73   ; cero?
	jr z,musica_canales		;7a74   ; Las tres fichas de canal
	cp 03ah		;7a76   ; ':'
	jr nz,musica_voz_busca		;7a78   ; Van separadas por dos puntos
	djnz musica_voz		;7a7a
musica_canales:		; Las tres fichas de canal
	ld e,0bfh		;7a7c   ; todo callado
	ld a,007h		;7a7e   ; registro 7
	call 00093h		;7a80   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld hl,0c10dh		;7a83   ; donde empieza cada voz
	ld ix,0c118h		;7a86   ; las fichas de los tres canales
	ld b,003h		;7a8a
	ld de,00014h		;7a8c   ; 20 bytes cada una
musica_canal:		; Una ficha
	ld c,(hl)			;7a8f
	inc hl			;7a90
	ld (ix+001h),c		;7a91   ; por donde va
	ld (ix+003h),c		;7a94   ; y donde empieza
	ld a,(hl)			;7a97
	inc hl			;7a98
	ld (ix+002h),a		;7a99   ; por donde va, alto
	ld (ix+004h),a		;7a9c   ; donde empieza la voz, alto
	and c			;7a9f
	add a,001h		;7aa0
	sbc a,a			;7aa2   ; 0FFh si no hay voz: canal parado
	ld (ix+000h),a		;7aa3   ; fase del volumen; bit 7, canal parado
	ld (ix+005h),001h		;7aa6   ; la primera nota, ya
	ld (ix+006h),000h		;7aaa   ; cuadros que quedan, alto
	add ix,de		;7aae   ; el sitio siguiente
	djnz musica_canal		;7ab0
	ret			;7ab2
musica_cuadro:		; Un cuadro de los tres canales: lo llama la interrupcion
	ld a,0ffh		;7ab3   ; 0FFh: ninguno
	ld (0c113h),a		;7ab5   ; 0FFh: todo parado, mientras no se vea lo contrario
	ld ix,0c118h		;7ab8   ; las fichas de los tres canales
	inc a			;7abc
musica_cuadro_canal:		; Un canal
	ld (0c114h),a		;7abd   ; el canal que se mira
	bit 7,(ix+000h)		;7ac0   ; parado?
	jr nz,musica_cuadro_sig		;7ac4   ; El siguiente
	xor a			;7ac6
	ld (0c113h),a		;7ac7   ; 0FFh cuando ha acabado la cancion
	call canal		;7aca   ; Un cuadro del canal
musica_cuadro_sig:		; El siguiente
	ld de,00014h		;7acd
	add ix,de		;7ad0   ; el sitio siguiente
	ld a,(0c114h)		;7ad2   ; el canal que se mira
	inc a			;7ad5
	cp 003h		;7ad6
	jr c,musica_cuadro_canal		;7ad8   ; Un canal
	ld a,(0c113h)		;7ada   ; 0FFh cuando ha acabado la cancion
	or a			;7add   ; cero?
	ret z			;7ade
	scf			;7adf
	ret			;7ae0
canal:		; Un cuadro del canal: cuenta la nota o lee la siguiente
	ld l,(ix+005h)		;7ae1   ; cuadros que quedan de nota
	ld h,(ix+006h)		;7ae4   ; cuadros que quedan, alto
	dec hl			;7ae7   ; queda menos nota
	ld (ix+005h),l		;7ae8   ; cuadros que quedan de nota
	ld (ix+006h),h		;7aeb   ; cuadros que quedan, alto
	ld a,l			;7aee
	or h			;7aef
	jp nz,canal_sigue		;7af0   ; Sigue la nota
	ld e,(ix+001h)		;7af3   ; por donde va
	ld d,(ix+002h)		;7af6   ; por donde va, alto
	ld a,(ix+010h)		;7af9   ; la octava
	ld (0c115h),a		;7afc   ; la octava de esta nota
	xor a			;7aff
	ld (0c116h),a		;7b00   ; sin sostenido ni bemol
canal_lee:		; Lee letras hasta dar con una nota
	ld a,(de)			;7b03
	or a			;7b04   ; cero?
	jr z,canal_acaba		;7b05   ; fin de la cancion
	cp 03ah		;7b07   ; o de la voz
	jr z,canal_acaba		;7b09   ; Fin
	inc de			;7b0b
	call canal_orden		;7b0c   ; Una letra
	jr canal_lee		;7b0f
canal_orden:		; Una letra
	cp 04eh		;7b11   ; 'N': ruido
	jp z,mus_ruido		;7b13   ; 'N'
	cp 05bh		;7b16   ; '[': empieza una repeticion
	jr z,mus_abre		;7b18   ; '['
	cp 05dh		;7b1a   ; ']': y acaba
	jp z,mus_cierra		;7b1c   ; ']'
	cp 02ah		;7b1f   ; '*': la forma del volumen, siete numeros
	jp z,mus_forma		;7b21   ; '*'
	cp 054h		;7b24   ; 'T': tempo
	jp z,mus_tempo		;7b26   ; 'T'
	cp 056h		;7b29   ; 'V': volumen fijo
	jp z,mus_volumen		;7b2b   ; 'V'
	cp 04fh		;7b2e   ; 'O': octava
	jp z,mus_octava		;7b30   ; 'O'
	cp 02bh		;7b33   ; '+': octava arriba
	jp z,mus_sube		;7b35   ; '+'
	cp 02dh		;7b38   ; '-': octava abajo
	jp z,mus_baja		;7b3a   ; '-'
	cp 023h		;7b3d   ; '#': sostenido
	jp z,mus_sostenido		;7b3f   ; '#'
	cp 024h		;7b42   ; '$': bemol
	jp z,mus_bemol		;7b44   ; '$'
	pop hl			;7b47   ; lo demas es una nota
	call mus_nota		;7b48   ; C D E F G A B o R
	jr c,canal_lee		;7b4b   ; letra que no es nada: la salta
	call mus_duracion		;7b4d   ; su duracion
	call vol_ataque		;7b50   ; y su ataque
	jr canal_nota		;7b53
canal_acaba:		; Fin: canal parado
	xor a			;7b55
	ld (ix+012h),a		;7b56   ; el periodo
	ld (ix+013h),a		;7b59   ; el periodo, alto
	set 7,(ix+000h)		;7b5c   ; fase del volumen; bit 7, canal parado
canal_nota:		; La toca
	ld (ix+001h),e		;7b60   ; por donde va
	ld (ix+002h),d		;7b63   ; por donde va, alto
	ld l,(ix+012h)		;7b66   ; el periodo
	ld h,(ix+013h)		;7b69   ; el periodo, alto
	ld a,(0c114h)		;7b6c   ; el canal que se mira
	ld c,a			;7b6f
	call pon_tono		;7b70   ; Periodo HL en el canal C
	jr canal_volumen		;7b73
canal_sigue:		; Sigue la nota: el volumen
	call vol_cuadro		;7b75   ; Un cuadro del volumen
canal_volumen:		; Al PSG
	ld a,(0c114h)		;7b78   ; el canal que se mira
	ld c,a			;7b7b
	ld a,(ix+00fh)		;7b7c   ; el volumen de ahora
	call pon_volumen		;7b7f   ; El volumen, menos lo que se haya apagado
	ret			;7b82

; ----------------------------------------------------------------------
; Las ordenes de la musica
; ----------------------------------------------------------------------
mus_abre:		; '[': guarda cuantas veces y donde empieza
	ld a,(0c114h)		;7b83   ; el canal que se mira
	add a,a			;7b86   ; dos bytes por entrada
	ld hl,0c0ech		;7b87   ; la pila de corchetes del canal A
	add a,l			;7b8a   ; suma A a HL
	ld l,a			;7b8b
	jr nc,mus_abre_veces		;7b8c   ; Sin numero, sin fin
	inc h			;7b8e   ; con el
mus_abre_veces:		; Sin numero, sin fin
	call lee_numero		;7b8f   ; A = el numero que venga en letras
	jr nc,mus_abre_pila		;7b92   ; A la pila del canal
	ld a,0ffh		;7b94   ; para siempre
mus_abre_pila:		; A la pila del canal
	ld c,(hl)			;7b96
	inc hl			;7b97
	ld b,(hl)			;7b98
	ld (bc),a			;7b99
	inc bc			;7b9a
	ld a,e			;7b9b
	ld (bc),a			;7b9c
	inc bc			;7b9d
	ld a,d			;7b9e
	ld (bc),a			;7b9f
	inc bc			;7ba0
	ld (hl),b			;7ba1
	dec hl			;7ba2
	ld (hl),c			;7ba3
	ret			;7ba4
mus_cierra:		; ']': vuelve al principio si quedan veces
	ld a,(0c114h)		;7ba5   ; el canal que se mira
	or a			;7ba8   ; cero?
	jr nz,mus_cierra_b		;7ba9   ; Lo mismo en el canal B
	ld hl,(0c0ech)		;7bab   ; la pila de corchetes del canal A
	ld bc,0c0f2h		;7bae
	or a			;7bb1
	sbc hl,bc		;7bb2
	jr z,mus_vuelve		;7bb4   ; sin '[' : vuelve al principio de la voz
	ld hl,(0c0ech)		;7bb6   ; la pila de corchetes del canal A
	ld b,d			;7bb9
	ld c,e			;7bba
	dec hl			;7bbb
	ld d,(hl)			;7bbc
	dec hl			;7bbd
	ld e,(hl)			;7bbe
	dec hl			;7bbf
	ld a,(hl)			;7bc0
	cp 0ffh		;7bc1   ; sin fin
	ret z			;7bc3
	dec (hl)			;7bc4   ; una menos
	ret nz			;7bc5
	ld (0c0ech),hl		;7bc6   ; la pila de corchetes del canal A
	ld d,b			;7bc9
	ld e,c			;7bca
	ret			;7bcb
mus_cierra_b:		; Lo mismo en el canal B
	dec a			;7bcc
	jr nz,mus_cierra_c		;7bcd   ; Y en el C
	ld hl,(0c0eeh)		;7bcf   ; la del canal B
	ld bc,0c0fbh		;7bd2
	or a			;7bd5
	sbc hl,bc		;7bd6
	jr z,mus_vuelve		;7bd8   ; Al principio de la voz
	ld hl,(0c0eeh)		;7bda   ; la del canal B
	ld b,d			;7bdd
	ld c,e			;7bde
	dec hl			;7bdf
	ld d,(hl)			;7be0
	dec hl			;7be1
	ld e,(hl)			;7be2
	dec hl			;7be3
	ld a,(hl)			;7be4
	cp 0ffh		;7be5   ; 0FFh?
	ret z			;7be7
	dec (hl)			;7be8
	ret nz			;7be9
	ld (0c0eeh),hl		;7bea   ; la del canal B
	ld d,b			;7bed
	ld e,c			;7bee
	ret			;7bef
mus_cierra_c:		; Y en el C
	ld hl,(0c0f0h)		;7bf0   ; la del canal C
	ld bc,0c104h		;7bf3
	or a			;7bf6
	sbc hl,bc		;7bf7
	jr z,mus_vuelve		;7bf9   ; Al principio de la voz
	ld hl,(0c0f0h)		;7bfb   ; la del canal C
	ld b,d			;7bfe
	ld c,e			;7bff
	dec hl			;7c00
	ld d,(hl)			;7c01
	dec hl			;7c02
	ld e,(hl)			;7c03
	dec hl			;7c04
	ld a,(hl)			;7c05
	cp 0ffh		;7c06   ; 0FFh?
	ret z			;7c08
	dec (hl)			;7c09
	ret nz			;7c0a
	ld (0c0f0h),hl		;7c0b   ; la del canal C
	ld d,b			;7c0e
	ld e,c			;7c0f
	ret			;7c10
mus_vuelve:		; Al principio de la voz
	ld e,(ix+003h)		;7c11   ; donde empieza la voz
	ld d,(ix+004h)		;7c14   ; donde empieza la voz, alto
	ret			;7c17
mus_ruido:		; 'N': de 0 a 31 abre el ruido; con mas, lo cierra
	call lee_numero		;7c18   ; A = el numero que venga en letras
	push de			;7c1b
	cp 040h		;7c1c
	jr nc,mus_ruido_no		;7c1e   ; Sin ruido
	ld e,a			;7c20
	ld a,006h		;7c21   ; periodo del ruido
	call 00093h		;7c23   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,007h		;7c26   ; registro 7
	call 00096h		;7c28   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	res 5,a		;7c2b   ; ruido en el canal C
	jr mus_ruido_pon		;7c2d
mus_ruido_no:		; Sin ruido
	ld a,007h		;7c2f   ; registro 7
	call 00096h		;7c31   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	set 5,a		;7c34
mus_ruido_pon:		; Al mezclador
	ld e,a			;7c36
	ld a,007h		;7c37   ; registro 7
	call 00093h		;7c39   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	pop de			;7c3c
	ret			;7c3d
mus_forma:		; '*': siete numeros seguidos, a ix+08
	push ix		;7c3e
	pop hl			;7c40
	ld bc,00008h		;7c41
	add hl,bc			;7c44
	ld b,007h		;7c45
mus_forma_numero:		; Uno, y una coma
	call lee_numero		;7c47   ; A = el numero que venga en letras
	ret c			;7c4a
	ld (hl),a			;7c4b
	inc hl			;7c4c
	dec b			;7c4d
	ret z			;7c4e
	ld a,(de)			;7c4f
	cp 02ch		;7c50   ; ','
	ret nz			;7c52
	inc de			;7c53
	jr mus_forma_numero		;7c54
mus_tempo:		; 'T'
	call lee_numero		;7c56   ; A = el numero que venga en letras
	ret c			;7c59
	ld (0c117h),a		;7c5a   ; el tempo
	ret			;7c5d
mus_volumen:		; 'V': sin ataque ni caida
	call lee_numero		;7c5e   ; A = el numero que venga en letras
	ret c			;7c61
	ld (ix+00ch),a		;7c62   ; volumen que se mantiene
	xor a			;7c65
	ld (ix+00ah),a		;7c66   ; cuadros por paso al subir
	ld (ix+00bh),a		;7c69   ; cuadros por paso al bajar
	ld (ix+00eh),a		;7c6c   ; cuadros antes del final en que se apaga
	ret			;7c6f
mus_octava:		; 'O': un numero, + o -
	ld a,(de)			;7c70
	cp 02bh		;7c71
	jr z,mus_octava_mas		;7c73   ; O+
	cp 02dh		;7c75
	jr z,mus_octava_menos		;7c77   ; O-
	call lee_numero		;7c79   ; A = el numero que venga en letras
	ret c			;7c7c
	jr mus_octava_pon		;7c7d
mus_octava_mas:		; O+
	ld a,001h		;7c7f
	jr mus_octava_suma		;7c81
mus_octava_menos:		; O-
	ld a,0ffh		;7c83   ; 0FFh: ninguno
mus_octava_suma:		; La cambia
	add a,(ix+010h)		;7c85   ; la octava
	inc de			;7c88
mus_octava_pon:		; La guarda
	ld (ix+010h),a		;7c89   ; la octava
	ld (0c115h),a		;7c8c   ; la octava de esta nota
	ret			;7c8f
mus_sube:		; '+': una octava arriba solo en esta nota
	ld hl,0c115h		;7c90   ; la octava de esta nota
	inc (hl)			;7c93
	ret			;7c94
mus_baja:		; '-': una abajo
	ld hl,0c115h		;7c95   ; la octava de esta nota
	dec (hl)			;7c98
	ret			;7c99
mus_sostenido:		; '#'
	ld a,001h		;7c9a
	ld (0c116h),a		;7c9c   ; sostenido o bemol
	ret			;7c9f
mus_bemol:		; '$'
	ld a,0ffh		;7ca0   ; 0FFh: ninguno
	ld (0c116h),a		;7ca2   ; sostenido o bemol
	ret			;7ca5
mus_nota:		; C D E F G A B o R: deja el periodo en ix+12; acarreo si no es ninguna
	ld b,008h		;7ca6
	ld hl,07de7h		;7ca8
mus_nota_busca:		; La busca
	cp (hl)			;7cab
	inc hl			;7cac
	jr z,mus_nota_periodo		;7cad   ; Su periodo
	inc hl			;7caf
	djnz mus_nota_busca		;7cb0
	scf			;7cb2
	ret			;7cb3
mus_nota_periodo:		; Su periodo
	ld a,(hl)			;7cb4
	cp 0ffh		;7cb5   ; R: silencio
	jr z,mus_silencio		;7cb7   ; Periodo 0
	ld a,(0c116h)		;7cb9   ; sostenido o bemol
	add a,(hl)			;7cbc   ; mas el semitono
	add a,a			;7cbd   ; dos bytes por entrada
	ld hl,07df7h		;7cbe
	ld c,a			;7cc1
	ld b,000h		;7cc2
	add hl,bc			;7cc4
	ld a,(hl)			;7cc5   ; la direccion de la tabla
	inc hl			;7cc6
	ld h,(hl)			;7cc7
	ld l,a			;7cc8
	ld a,(0c115h)		;7cc9   ; la octava de esta nota
	inc a			;7ccc
	jp m,mus_nota_octava_1		;7ccd   ; octava 0 o menos
	jr nz,mus_nota_octava		;7cd0   ; De la 1 a la 8
mus_nota_octava_1:		; La primera
	ld a,001h		;7cd2
mus_nota_octava:		; De la 1 a la 8
	cp 009h		;7cd4
	jr c,mus_nota_mitad		;7cd6   ; La mitad de periodo por octava
	ld a,008h		;7cd8
mus_nota_mitad:		; La mitad de periodo por octava
	dec a			;7cda
	jr z,mus_nota_pon		;7cdb   ; Redondea y lo guarda
	srl h		;7cdd
	rr l		;7cdf
	jr mus_nota_mitad		;7ce1
mus_silencio:		; Periodo 0
	ld hl,00000h		;7ce3
mus_nota_pon:		; Redondea y lo guarda
	jr nc,L_7CE9		;7ce6
	inc hl			;7ce8
L_7CE9:
	ld (ix+012h),l		;7ce9   ; el periodo
	ld (ix+013h),h		;7cec   ; el periodo, alto
	xor a			;7cef
	ret			;7cf0
mus_duracion:		; Cuadros = longitud x tempo; sin numero, la de antes
	call lee_numero		;7cf1   ; A = el numero que venga en letras
	jr c,mus_duracion_ya		;7cf4   ; Multiplica sumando
	ld (ix+011h),a		;7cf6   ; la longitud de nota
mus_duracion_ya:		; Multiplica sumando
	ld c,(ix+011h)		;7cf9   ; la longitud de nota
	ld a,(0c117h)		;7cfc   ; el tempo
	ld hl,00000h		;7cff
	ld b,h			;7d02
mus_duracion_suma:		; Una vez por unidad de tempo
	add hl,bc			;7d03
	dec a			;7d04
	jr nz,mus_duracion_suma		;7d05   ; Una vez por unidad de tempo
	ld (ix+005h),l		;7d07   ; cuadros que quedan de nota
	ld (ix+006h),h		;7d0a   ; cuadros que quedan, alto
	ret			;7d0d

; ----------------------------------------------------------------------
; El volumen de cada nota: sube, baja, se mantiene y se apaga
; ----------------------------------------------------------------------
vol_cuadro:		; Un cuadro del volumen
	dec (ix+007h)		;7d0e   ; cuadros hasta el paso de volumen
	ret nz			;7d11   ; todavia no toca
	ld a,(ix+000h)		;7d12   ; fase del volumen; bit 7, canal parado
	or a			;7d15   ; fase 0
	jr z,vol_sube		;7d16   ; Fase 0
	dec a			;7d18   ; fase 1
	jr z,vol_baja		;7d19   ; Fase 1
	dec a			;7d1b   ; fase 2
	jr z,vol_mantiene		;7d1c   ; Fase 2
	dec a			;7d1e   ; fase 3
	jr z,vol_apaga		;7d1f   ; Fase 3
	ret			;7d21
vol_sube:		; Fase 0: sube hasta ix+09
	inc (ix+00fh)		;7d22   ; el volumen de ahora
	ld a,(ix+00fh)		;7d25   ; el volumen de ahora
	cp (ix+009h)		;7d28   ; volumen de arriba
	jr nc,vol_al_tope		;7d2b   ; Ya arriba
	ld a,(ix+00ah)		;7d2d   ; cuadros por paso al subir
	jp vol_espera		;7d30   ; Y cuantos cuadros hasta el paso siguiente
vol_baja:		; Fase 1: va hacia ix+0C
	ld a,(ix+00ch)		;7d33   ; volumen que se mantiene
	cp (ix+00fh)		;7d36   ; el volumen de ahora
	jr z,vol_estable		;7d39   ; En su sitio
	jr nc,vol_baja_sube		;7d3b   ; O sube, si estaba por debajo
	dec (ix+00fh)		;7d3d   ; el volumen de ahora
	jr z,vol_estable		;7d40   ; En su sitio
	jr vol_baja_espera		;7d42
vol_baja_sube:		; O sube, si estaba por debajo
	inc (ix+00fh)		;7d44   ; el volumen de ahora
	jr z,vol_estable		;7d47   ; En su sitio
vol_baja_espera:		; Cada ix+0B cuadros
	ld a,(ix+00bh)		;7d49   ; cuadros por paso al bajar
	jr vol_espera		;7d4c
vol_mantiene:		; Fase 2: hasta que queden ix+0E cuadros
	ld a,(ix+006h)		;7d4e   ; cuadros que quedan, alto
	or a			;7d51   ; cero?
	jr nz,vol_mantiene_espera		;7d52   ; Mira en cada cuadro
	ld a,(ix+00eh)		;7d54   ; cuadros antes del final en que se apaga
	cp (ix+005h)		;7d57   ; cuadros que quedan de nota
	jr nc,vol_final		;7d5a   ; A apagarse
vol_mantiene_espera:		; Mira en cada cuadro
	ld a,001h		;7d5c
	jr vol_espera		;7d5e
vol_apaga:		; Fase 3: un punto cada ix+0D cuadros
	dec (ix+00fh)		;7d60   ; el volumen de ahora
	jr z,vol_quieto		;7d63   ; Fase 4
	ld a,(ix+00dh)		;7d65   ; cuadros por paso al apagarse
	jr vol_espera		;7d68
vol_ataque:		; Al empezar una nota
	ld a,(ix+012h)		;7d6a   ; el periodo
	or (ix+013h)		;7d6d   ; el periodo, alto
	jr z,vol_quieto		;7d70   ; silencio
	ld a,(ix+008h)		;7d72   ; volumen de salida
	ld (ix+00fh),a		;7d75   ; el volumen de ahora
	cp (ix+009h)		;7d78   ; volumen de arriba
	jr nc,vol_al_tope		;7d7b   ; Ya arriba
	ld b,000h		;7d7d   ; fase 0
	ld a,(ix+00ah)		;7d7f   ; cuadros por paso al subir
	or a			;7d82   ; cero?
	jr nz,vol_fase		;7d83   ; Guarda la fase
	ld a,(ix+009h)		;7d85   ; volumen de arriba
	ld (ix+00fh),a		;7d88   ; el volumen de ahora
vol_al_tope:		; Ya arriba
	ld b,001h		;7d8b   ; fase 1
	ld a,(ix+00bh)		;7d8d   ; cuadros por paso al bajar
	or a			;7d90   ; cero?
	jr nz,vol_fase		;7d91   ; Guarda la fase
	ld a,(ix+00ch)		;7d93   ; volumen que se mantiene
	ld (ix+00fh),a		;7d96   ; el volumen de ahora
vol_estable:		; En su sitio
	ld a,(ix+00fh)		;7d99   ; el volumen de ahora
	or a			;7d9c   ; cero?
	jr z,vol_quieto		;7d9d   ; Fase 4
	ld a,(ix+006h)		;7d9f   ; cuadros que quedan, alto
	or a			;7da2   ; cero?
	jr nz,vol_estable_mira		;7da3   ; Queda nota?
	ld a,(ix+005h)		;7da5   ; cuadros que quedan de nota
	cp (ix+00eh)		;7da8   ; cuadros antes del final en que se apaga
vol_estable_mira:		; Queda nota?
	ld b,002h		;7dab   ; fase 2
	ld a,001h		;7dad
	jr nc,vol_fase		;7daf   ; Guarda la fase
vol_final:		; A apagarse
	ld b,003h		;7db1   ; fase 3
	ld a,(ix+00dh)		;7db3   ; cuadros por paso al apagarse
	or a			;7db6   ; cero?
	jr nz,vol_fase		;7db7   ; Guarda la fase
	ld (ix+00fh),000h		;7db9   ; el volumen de ahora
vol_quieto:		; Fase 4: nada mas que hacer
	ld b,004h		;7dbd
vol_fase:		; Guarda la fase
	ld (ix+000h),b		;7dbf   ; fase del volumen; bit 7, canal parado
vol_espera:		; Y cuantos cuadros hasta el paso siguiente
	ld (ix+007h),a		;7dc2   ; cuadros hasta el paso de volumen
	ret			;7dc5

; ----------------------------------------------------------------------
; Ayudas de la musica
; ----------------------------------------------------------------------
lee_numero:		; A = el numero que venga en letras; acarreo si no hay
	call lee_cifra		;7dc6   ; Una cifra
	ret c			;7dc9
	push bc			;7dca
lee_numero_cifra:		; Otra cifra: por diez y la suma
	ld b,a			;7dcb
	call lee_cifra		;7dcc   ; Una cifra
	jr c,lee_numero_fin		;7dcf   ; Vuelve
	ld c,a			;7dd1
	ld a,b			;7dd2
	add a,a			;7dd3
	add a,a			;7dd4
	add a,b			;7dd5
	add a,a			;7dd6   ; por diez
	add a,c			;7dd7
	jr lee_numero_cifra		;7dd8
lee_numero_fin:		; Vuelve
	ld a,b			;7dda
	or a			;7ddb
	pop bc			;7ddc
	ret			;7ddd
lee_cifra:		; Una cifra
	ld a,(de)			;7dde
	sub 030h		;7ddf
	cp 00ah		;7de1
	ccf			;7de3
	ret c			;7de4
	inc de			;7de5
	ret			;7de6

; ----------------------------------------------------------------------
; DATOS notas: Las letras de las notas y su semitono; R es silencio
;   0x7de7..0x7df7  (16 bytes)
DATA_notas:
	defb 043h,001h	; 7de7
	defb 044h,003h	; 7de9
	defb 045h,005h	; 7deb
	defb 046h,006h	; 7ded
	defb 047h,008h	; 7def
	defb 041h,00ah	; 7df1
	defb 042h,00ch	; 7df3
	defb 052h,0ffh	; 7df5

; ----------------------------------------------------------------------
; DATOS periodos: Los periodos de la primera octava, de si bemol a do
;   0x7df7..0x7e13  (28 bytes)
DATA_periodos:
	defw 00fd2h,00eeeh,00e18h,00d4dh,00c8eh,00bdah,00b2fh,00a8fh,009f7h,00968h,008e1h,00861h,007e9h,00777h	; 7df7

; ======================================================================
; CODIGO 0x7e13..0x7e8e  (123 bytes)
; ======================================================================


pon_tono:		; Periodo HL en el canal C; 0, callado
	ld a,h			;7e13
	or l			;7e14
	jr z,cierra_canal		;7e15   ; Y lo cierra
	call pon_periodo		;7e17   ; Los dos registros del canal
	call abre_canal		;7e1a   ; Abre el tono en el mezclador
	ret			;7e1d
pon_periodo:		; Los dos registros del canal
	push af			;7e1e
	push de			;7e1f
	ld a,c			;7e20
	add a,a			;7e21   ; dos bytes por entrada
	ld e,l			;7e22
	call 00093h		;7e23   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc a			;7e26
	ld e,h			;7e27
	call 00093h		;7e28   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	pop de			;7e2b
	pop af			;7e2c
	ret			;7e2d
abre_canal:		; Abre el tono en el mezclador
	push af			;7e2e
	push de			;7e2f
	call bit_del_canal		;7e30   ; E = 1 << C
	ld a,e			;7e33
	cpl			;7e34   ; le da la vuelta a los bits
	ld e,a			;7e35
	ld a,007h		;7e36   ; registro 7
	call 00096h		;7e38   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	and e			;7e3b
	ld e,a			;7e3c
	ld a,007h		;7e3d   ; registro 7
	call 00093h		;7e3f   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	pop de			;7e42
	pop af			;7e43
	ret			;7e44
cierra_canal:		; Y lo cierra
	push af			;7e45
	push de			;7e46
	call bit_del_canal		;7e47   ; E = 1 << C
	ld a,007h		;7e4a   ; registro 7
	call 00096h		;7e4c   ; BIOS RDPSG - Reads value from PSG-register | RDPSG
	or e			;7e4f
	ld e,a			;7e50
	ld a,007h		;7e51   ; registro 7
	call 00093h		;7e53   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	pop de			;7e56
	pop af			;7e57
	ret			;7e58
bit_del_canal:		; E = 1 << C
	ld a,c			;7e59
	ld e,001h		;7e5a
	or a			;7e5c   ; cero?
	ret z			;7e5d
bit_del_canal_mas:		; Un giro por canal
	rlc e		;7e5e
	dec a			;7e60
	jr nz,bit_del_canal_mas		;7e61   ; Un giro por canal
	ret			;7e63
pon_volumen:		; El volumen, menos lo que se haya apagado
	push de			;7e64
	ld e,a			;7e65
	ld a,(0c154h)		;7e66   ; la cancion que suena
	cp 0ffh		;7e69   ; apagandose?
	call z,baja_volumen		;7e6b   ; Un punto menos cada 32 veces
	ld a,c			;7e6e
	or 008h		;7e6f   ; registros 8, 9 y 10
	call 00093h		;7e71   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	pop de			;7e74
	ret			;7e75
baja_volumen:		; Un punto menos cada 32 veces
	ld a,(0c155h)		;7e76   ; los puntos de volumen que quedan al apagarse
	ld e,a			;7e79
	ld a,(0c156h)		;7e7a   ; cuenta para apagarse
	inc a			;7e7d
	and 01fh		;7e7e
	ld (0c156h),a		;7e80   ; cuenta para apagarse
	ret nz			;7e83
	ld a,(0c155h)		;7e84   ; los puntos de volumen que quedan al apagarse
	or a			;7e87   ; cero?
	ret z			;7e88
	dec a			;7e89
	ld (0c155h),a		;7e8a   ; los puntos de volumen que quedan al apagarse
	ret			;7e8d

; ----------------------------------------------------------------------
; DATOS resto_codigo: Siete bytes de una rutina que ya no esta entera
;   0x7e8e..0x7e95  (7 bytes)
DATA_resto_codigo:
	defb 055h,0c1h,0c9h,032h,055h,0c1h,0c9h	; 7e8e

; ----------------------------------------------------------------------
; DATOS resto_imagen: Los 363 ultimos bytes son los mismos que los del final
;   del banco 5: es lo que habia en la memoria al grabar
;   0x7e95..0x8000  (363 bytes)
DATA_resto_imagen:
	defb 002h,066h,081h,0b6h,00eh,0eeh,082h,06bh,0b6h,00ah,0eeh,084h,0e4h,099h,093h,022h	; 7e95  .f.....k......."
	defb 002h,021h,082h,092h,039h,002h,012h,002h,022h,081h,011h,002h,022h,082h,011h,022h	; 7ea5  .!..9..."...".."
	defb 005h,011h,081h,017h,002h,057h,002h,076h,082h,066h,076h,003h,055h,081h,052h,005h	; 7eb5  .....W.v.fv.U.R.
	defb 022h,002h,021h,081h,011h,002h,012h,003h,011h,081h,021h,002h,022h,002h,021h,08dh	; 7ec5  ".!.......!.".!.
	defb 022h,012h,022h,012h,021h,055h,011h,015h,011h,0f7h,077h,0f7h,07fh,00bh,0eeh,084h	; 7ed5  ".".!U....w.....
	defb 044h,033h,022h,0e2h,008h,0eeh,083h,0ffh,077h,07eh,002h,0f7h,08eh,0f5h,06fh,0bfh	; 7ee5  D3".....w~....o.
	defb 0bbh,06bh,0bbh,0b6h,06bh,056h,06bh,065h,066h,0b6h,0e6h,00ah,0eeh,082h,0b6h,06bh	; 7ef5  .k..kVkef......k
	defb 00ah,0eeh,002h,033h,002h,011h,082h,032h,023h,002h,022h,082h,032h,031h,002h,021h	; 7f05  ...3...2#.".21.!
	defb 081h,011h,002h,021h,005h,011h,083h,017h,077h,076h,002h,066h,081h,065h,002h,052h	; 7f15  ...!....wv.f.e.R
	defb 082h,055h,022h,002h,052h,082h,055h,025h,004h,021h,081h,011h,003h,022h,002h,025h	; 7f25  .U".R.U%.!...".%
	defb 082h,012h,015h,002h,011h,081h,012h,003h,022h,081h,027h,002h,055h,082h,057h,017h	; 7f35  ........".'.U.W.
	defb 002h,057h,084h,011h,077h,0feh,077h,00ch,0eeh,084h,044h,033h,022h,0e2h,006h,0eeh	; 7f45  .W..w.w...D3"...
	defb 083h,0efh,0feh,07eh,003h,077h,002h,0ffh,082h,056h,057h,002h,0f5h,08bh,0ffh,0bfh	; 7f55  ...~.w...VW.....
	defb 06fh,0bbh,06bh,0bbh,0b6h,06bh,066h,056h,0ebh,008h,0eeh,082h,0beh,0b6h,00ah,0eeh	; 7f65  o.k..kfV........
	defb 088h,032h,024h,029h,021h,091h,031h,027h,017h,003h,011h,081h,0cch,002h,01ch,005h	; 7f75  .2$)!.1'........
	defb 011h,083h,077h,0ffh,077h,003h,055h,081h,025h,006h,022h,085h,052h,022h,021h,012h	; 7f85  ..w.w.U.%.".R"!.
	defb 011h,003h,022h,083h,051h,015h,017h,004h,057h,083h,077h,027h,057h,002h,072h,082h	; 7f95  ..".Q...W.w'W.r.
	defb 022h,051h,005h,011h,081h,012h,00fh,0eeh,083h,044h,034h,022h,008h,0eeh,084h,0ffh	; 7fa5  "Q.......D4"....
	defb 07eh,077h,07fh,002h,0f7h,084h,0f5h,077h,075h,065h,002h,055h,082h,077h,066h,002h	; 7fb5  ~w.....wue.U.wf.
	defb 0f6h,002h,0bfh,082h,06fh,06bh,002h,066h,002h,0ebh,006h,0eeh,082h,0beh,06eh,00ah	; 7fc5  ....ok.f......n.
	defb 0eeh,081h,0efh,007h,0f7h,002h,077h,081h,057h,002h,0cfh,002h,0cch,081h,0cdh,002h	; 7fd5  ......w.W.......
	defb 011h,085h,077h,071h,077h,055h,022h,002h,055h,085h,052h,022h,021h,025h,011h,003h	; 7fe5  ..wqwU".U.R"!%..
	defb 021h,08ch,012h,015h,012h,011h,022h,015h,022h,055h,057h	; 7ff5  !....."."UW
