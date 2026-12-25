#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Kempelen Chess'
EDITOR = 'Andromeda Software / Pony Canyon'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/KempelenChess-disassembly'
SHA1 = 'a0c486d0f25a3dc586717d5d3e1f5a46d36735fc'
TAM = 131072
CODIGO = 19256
DATOS = 111816
RUTINAS = 1174
INSTRUCCIONES = 9636
COMENTARIOS = 5473


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Kempelen Chess</em> es un juego de Andromeda Software, en la versi&oacute;n de Pony Canyon de 1988, para MSX. Todos '
       'los derechos sobre el juego siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y '
       'documentaci&oacute;n, y la imagen del original no se distribuye.',
 'en': '<em>Kempelen Chess</em> is a 1988 Pony Canyon and Andromeda Software game for the MSX. All rights in the game remain '
       'with their holders. This is preservation, study and documentation work, and the image of the original is not '
       'distributed.'}

PORTADA = {'es': {'titulo': 'Kempelen Chess (MSX2) - desensamblado comentado',
        'claim': 'Un ajedrez con tres ej&eacute;rcitos: las piezas de siempre, <b>tanques y aviones</b>, o <b>caballeros contra '
                 'monstruos</b>. Aqu&iacute; est&aacute; c&oacute;mo piensa, <b>siete partidas ganadas, una por nivel</b>, todos '
                 'los dibujos y todas las m&uacute;sicas. Y sus secretos: <b>una prueba de sonido escondida</b>, un nivel que '
                 'pensar&iacute;a quince horas y un fallo que le hace <b>olvidar su mejor jugada</b>.',
        'ficha': ['&copy; <b>Andromeda Software 1987</b>',
                  '&copy; <b>Pony Canyon 1988</b>',
                  '<b>MSX2</b>, <b>128 KB</b>',
                  'Volcado <b>a0c486d0...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Kempelen Chess (MSX2) - commented disassembly',
        'claim': 'Chess with three armies: the usual pieces, <b>tanks and planes</b>, or <b>knights against monsters</b>. Here '
                 'is how it thinks, <b>seven games won, one per level</b>, all the pictures and all the music. And its secrets: '
                 '<b>a hidden sound test</b>, a level that would think for fifteen hours and a bug that makes it <b>forget its '
                 'best move</b>.',
        'ficha': ['&copy; <b>Andromeda Software 1987</b>',
                  '&copy; <b>Pony Canyon 1988</b>',
                  '<b>MSX2</b>, <b>128 KB</b>',
                  'Dump <b>a0c486d0...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the ROM's own data</b> "
                 'or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the menus, the controls and the rules it follows',
   'los men&uacute;s, los controles y las reglas que sigue'),
  ('THE-BOARDS.html',
   'LOS-TABLEROS.html',
   'The boards',
   'Los tableros',
   'the three armies, how they move and how they fall',
   'los tres ej&eacute;rcitos, c&oacute;mo se mueven y c&oacute;mo caen'),
  ('HOW-IT-THINKS.html',
   'COMO-PIENSA.html',
   'How it thinks',
   'C&oacute;mo piensa',
   'what it looks at, what it values and the levels',
   'qu&eacute; mira, qu&eacute; valora y los niveles'),
  ('THE-GAME-PLAYED.html',
   'LA-PARTIDA.html',
   'The game played',
   'La partida',
   'won against level 7, move by move',
   'ganada al nivel 7, jugada a jugada'),
  ('THE-SCREENS.html',
   'LAS-PANTALLAS.html',
   'The screens',
   'Las pantallas',
   'the title, the story and the six endings',
   'la portada, la historia y los seis finales'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'nine tunes, a voice and the noises',
   'nueve m&uacute;sicas, una voz y los ruidos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'all of them, translated', 'todos, traducidos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the hidden test and the forgotten move',
   'la prueba escondida y la jugada olvidada')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the figures, who made it and one doubtful byte',
   'las cifras, qui&eacute;n lo hizo y un byte dudoso')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_portada.png'
