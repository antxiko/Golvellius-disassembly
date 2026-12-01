#!/usr/bin/env python3
"""EL CONTENIDO de la web de este cartucho: lo unico que es de este juego.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui.

Las cifras estan medidas sobre este cartucho: CODIGO y DATOS son los bloques del trazado (work/bN.trace.json, que
suman los 131.072 bytes; tools/presupuesto.py comprueba que cada byte de datos esta explicado), RUTINAS las
etiquetas del listado, INSTRUCCIONES y COMENTARIOS los de tools/densidad.py en los 8 bancos. tests/test_web.py
las vuelve a medir.
"""

NOMBRE = "Golvellius"
EMPRESA = "Compile"
ANIO = 1987
REPOSITORIO = "https://github.com/antxiko/Golvellius-disassembly"

CODIGO = 29501
DATOS = 101571
RUTINAS = 1848
INSTRUCCIONES = 13190
COMENTARIOS = 5984


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {
    "es": "<em>Golvellius</em> (ゴルベリアス) lo public&oacute; Compile para MSX en 1987: un MegaROM de 128 KB. "
          "Todos los derechos sobre el juego siguen siendo de sus titulares. Este trabajo es de "
          "preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del cartucho no se distribuye.",
    "en": "<em>Golvellius</em> (ゴルベリアス) was published by Compile for the MSX in 1987: a 128 KB MegaROM. "
          "All rights in the game remain with their holders. This is preservation, study and documentation "
          "work, and the cartridge image is not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Golvellius - desensamblado comentado",
        claim="El primer Compile de la serie: el mundo de 144 pantallas y las 11 cuevas pintados desde la ROM e "
              "id&eacute;nticos a lo que monta el juego, los ocho jefes y los enemigos jugados en GIF, las 35 "
              "m&uacute;sicas de su motor cotejadas con openMSX, todos los textos traducidos y los secretos: las "
              "diez palabras del t&iacute;tulo, la prueba de sonido de la primera pantalla y las 73 entradas "
              "escondidas.",
        ficha=["Compile - <b>(c) Compile 1987</b>", "MegaROM de <b>128 KB</b> (mapper ASCII de 16 KB)",
               "<b>MSX</b>", "Volcado <b>7a412693...</b> [FERPECT]"],
        aviso="<b>Aqu&iacute; no hay capturas del juego.</b> Las im&aacute;genes y los GIF son el cartucho "
              "<b>ejecutado por un emulador propio</b> (<code>tools/golv_run.py</code>) y pintado con "
              "<b>c&oacute;digo nuestro</b> desde la VRAM; los mapas salen de la ROM y son iguales, casilla a "
              "casilla, a los que montan las rutinas del juego (ver Por dentro).",
    ),
    "en": dict(
        titulo="Golvellius - commented disassembly",
        claim="The first Compile game in the series: the 144-screen world and the 11 caves painted from the ROM "
              "and identical to what the game builds, the eight bosses and the enemies played in GIF, the 35 "
              "tunes from its engine checked against openMSX, every text translated and the secrets: the ten "
              "title words, the sound test on the first screen and the 73 hidden entrances.",
        ficha=["Compile - <b>(c) Compile 1987</b>", "<b>128 KB</b> MegaROM (16 KB ASCII mapper)",
               "<b>MSX</b>", "Dump <b>7a412693...</b> [FERPECT]"],
        aviso="<b>There are no screenshots of the game here.</b> The pictures and GIFs are the cartridge "
              "<b>run by our own emulator</b> (<code>tools/golv_run.py</code>) and painted by <b>our own "
              "code</b> from the VRAM; the maps come from the ROM and match, tile by tile, the ones the game's "
              "routines build (see Under the hood).",
    ),
}

# Los tres bloques: el juego | curiosidades | por dentro.
# (en, es, titulo en, titulo es, que hay en, que hay es)
PAGINAS = [
    [("THE-GAME.html", "EL-JUEGO.html", "The game", "El juego",
      "how it plays, the start, the panel, the people in the houses, the shops and every item",
      "c&oacute;mo se juega, el principio, el marcador, la gente de las casas, las tiendas y cada objeto"),
     ("THE-MAPS.html", "LOS-MAPAS.html", "The maps", "Los mapas",
      "the whole world and the 11 caves, painted from the ROM",
      "el mundo entero y las 11 cuevas, pintados desde la ROM"),
     ("THE-ENEMIES.html", "LOS-ENEMIGOS.html", "The enemies", "Los enemigos",
      "the enemies and the eight bosses played in GIF, with their figures",
      "los enemigos y los ocho jefes jugados en GIF, con sus cifras"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "the 63 hints, the people, the ending and the credits, translated",
      "las 63 pistas, la gente, el final y los cr&eacute;ditos, traducidos"),
     ("THE-MUSIC.html", "LA-MUSICA.html", "The music", "La m&uacute;sica",
      "the tunes from its own sound engine, checked against openMSX",
      "las m&uacute;sicas de su propio motor, cotejadas con openMSX")],
    [("SECRETS.html", "SECRETOS.html", "Secrets", "Secretos",
      "the ten title words, the sound test, the 73 hidden entrances and the rooms with jokes",
      "las diez palabras del t&iacute;tulo, la prueba de sonido, las 73 entradas escondidas y las salas de broma"),
     ("CURIOSITIES.html", "CURIOSIDADES.html", "Curiosities", "Curiosidades",
      "unused code, the invincibility nobody switches on, the password, the credits",
      "c&oacute;digo sin uso, la invencibilidad que nadie enciende, la contrase&ntilde;a, los cr&eacute;ditos")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "rebuilding the ROM, the mapper and the trampoline, the interrupt, the objects, the formats, the tools",
      "rehacer la ROM, el mapper y el trampol&iacute;n, la interrupci&oacute;n, los objetos, los formatos, "
      "las herramientas")],
]

VIEJAS = {}

LOGOTIPO = "logotipo.png"
