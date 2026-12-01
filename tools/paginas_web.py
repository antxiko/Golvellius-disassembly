#!/usr/bin/env python3
"""Las paginas de la web (docs/*.md en ingles, docs/es/*.md en espanol) y sus imagenes, desde lo medido:
tools/mapa.py y cuevas.py (mapas), enemigos.py (cifras), gif_juego.py (GIF jugados, en work/gif), musica.py
(MP3 en work/mp3, cotejo en tests/datos/cotejo_psg.txt), textos.py + src/textos/traducciones.tsv (textos),
la tabla de pantallas de b4:8C68 (entradas escondidas, tiendas).

Uso:  paginas_web.py imagenes      copia y prepara las imagenes y el audio en docs/
      paginas_web.py paginas       escribe las paginas .md
"""
import html
import json
import os
import shutil
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import bancos as B  # noqa: E402

DOCS = os.path.join(RAIZ, "docs")
IMG = os.path.join(DOCS, "imagenes")
AUD = os.path.join(DOCS, "audio")

JEFES = ["DESVA", "CYPA", "TALBUR", "FOTHBUS", "WALSO", "JESPA", "HAIDEE", "GOLVELLIUS"]
# (vida, dano, sonido de su sala) leidos en b5:B836... (las notas de b5)
JEFE_CIFRAS = [(16, 14, 0x03), (21, 12, 0x13), (25, 20, 0x12), (33, 35, 0x15), (50, 50, 0x16), (68, 23, 0x19),
               (90, 63, 0x18), (138, 113, 0x0D)]
# en que cueva esta cada jefe (b4:913D: cueva -> jefe)
CUEVA_DE_JEFE = {0: 0, 2: 1, 4: 2, 6: 3, 1: 5, 3: 6, 5: 7, 7: 8}

# donde pide el codigo cada musica (ld a,n + sonido, y las calculadas: b7:41A3 espada, b4:8197 casas, b5:807C y
# b5:80E9 cuevas, b4:9B85 la prueba de sonido)
DONDE = {
    0x01: ("cueva de lado sin jefe (b5:8103)", "side cave with no boss (b5:8103)"),
    0x02: ("el mundo, sin espada (b7:41A9)", "the world, with no sword (b7:41A9)"),
    0x03: ("la sala de DESVA (b5:B886)", "DESVA's room (b5:B886)"),
    0x04: ("el t&iacute;tulo (b7:449B)", "the title (b7:449B)"),
    0x05: ("GAME OVER (b7:522F)", "GAME OVER (b7:522F)"),
    0x06: ("<b>nadie la pide</b>: solo en la prueba de sonido", "<b>never asked for</b>: only in the sound test"),
    0x07: ("la cueva 10 (b5:80FB)", "cave 10 (b5:80FB)"),
    0x08: ("<b>nadie la pide</b>: solo en la prueba de sonido", "<b>never asked for</b>: only in the sound test"),
    0x09: ("la sala de un jefe ya vencido (b5:BED5)", "the room of a boss already beaten (b5:BED5)"),
    0x0A: ("la cueva 9 (b5:8083)", "cave 9 (b5:8083)"),
    0x0B: ("la casa de ENNY (b4:8197)", "ENNY's house (b4:8197)"),
    0x0C: ("<b>nadie la pide</b>: solo en la prueba de sonido", "<b>never asked for</b>: only in the sound test"),
    0x0D: ("la sala de GOLVELLIUS (b5:BEB9)", "GOLVELLIUS's room (b5:BEB9)"),
    0x0E: ("la casa de RANDAR (b4:8197)", "RANDAR's house (b4:8197)"),
    0x0F: ("la casa de DINA (b4:8197)", "DINA's house (b4:8197)"),
    0x10: ("la contrase&ntilde;a (b1:B0BD)", "the password (b1:B0BD)"),
    0x11: ("las cuevas de lado con jefe (b5:80FF)", "the side caves with a boss (b5:80FF)"),
    0x12: ("la sala de TALBUR (b5:BA3E)", "TALBUR's room (b5:BA3E)"),
    0x13: ("la sala de CYPA (b5:B937)", "CYPA's room (b5:B937)"),
    0x14: ("el final (b6:801B)", "the ending (b6:801B)"),
    0x15: ("la sala de FOTHBUS (b5:BAB8)", "FOTHBUS's room (b5:BAB8)"),
    0x16: ("la sala de WALSO (b5:BBA3)", "WALSO's room (b5:BBA3)"),
    0x17: ("la casa de WINKLE (b4:8197)", "WINKLE's house (b4:8197)"),
    0x18: ("la sala de HAIDEE (b5:BD64)", "HAIDEE's room (b5:BD64)"),
    0x19: ("la sala de JESPA (b5:BC4D)", "JESPA's room (b5:BC4D)"),
    0x1A: ("las cuevas verticales (b5:8087)", "the vertical caves (b5:8087)"),
    0x1B: ("las casas con pista (b4:8197)", "the houses with a hint (b4:8197)"),
    0x1C: ("la cueva de GOLVELLIUS (b5:8107)", "GOLVELLIUS's cave (b5:8107)"),
    0x1D: ("COMPILE PRESENTS (b7:467E)", "COMPILE PRESENTS (b7:467E)"),
    0x1E: ("el jefe aparece (b4:A5D9)", "the boss appears (b4:A5D9)"),
    0x1F: ("el mundo, con la segunda espada (b7:41B1)", "the world, with the second sword (b7:41B1)"),
    0x20: ("el mundo, con la tercera espada (b7:41B5)", "the world, with the third sword (b7:41B5)"),
    0x2D: ("Kelesis muere (b7:51B2)", "Kelesis dies (b7:51B2)"),
    0x31: ("efecto de 4,3 s", "a 4.3 s effect"),
    0x38: ("un jefe estalla (b7:5D0A)", "a boss blows up (b7:5D0A)"),
}


def rom():
    return B.rom()


def imagenes():
    """El logotipo (el titulo desde la ROM), el mundo, las cuevas, los iconos, los GIF y los MP3 a docs/."""
    import mapa as M
    import cuevas as C
    import tms
    from PIL import Image
    os.makedirs(IMG, exist_ok=True)
    os.makedirs(AUD, exist_ok=True)
    d = rom()
    # el titulo: patrones b0:8086, colores b0:9886, nombres 0..0x2FF (b0:8033)
    b0 = B.banco(d, 0)
    v = bytearray(0x4000)
    v[0:0x1800] = b0[0x0086:0x1886]
    v[0x2000:0x3800] = b0[0x1886:0x3086]
    for i in range(0x300):
        v[0x3800 + i] = i & 0xFF
    regs = bytes([0x02, 0x62, 0x0E, 0xFF, 0x03, 0x76, 0x03, 0x01])
    tms.pinta(v, regs, sprites=False).resize((512, 384)).save(os.path.join(IMG, "logotipo.png"))
    M.mundo_png(os.path.join(IMG, "mundo.png"))
    Image.open(os.path.join(IMG, "mundo.png")).resize((1152, 1152)).save(os.path.join(IMG, "mundo_mitad.png"))
    for c in range(11):
        C.png(c, os.path.join(IMG, "cueva_%02d.png" % c))
    for f in os.listdir(os.path.join(RAIZ, "work", "gif")):
        if f.endswith(".gif"):
            shutil.copy(os.path.join(RAIZ, "work", "gif", f), os.path.join(IMG, f))
    for f in os.listdir(os.path.join(RAIZ, "work", "gif", "enemigos")):
        shutil.copy(os.path.join(RAIZ, "work", "gif", "enemigos", f), os.path.join(IMG, f))
    for f in os.listdir(os.path.join(RAIZ, "work", "mp3")):
        shutil.copy(os.path.join(RAIZ, "work", "mp3", f), os.path.join(AUD, f))
    # los iconos del recuadro ITEM y del mostrador (patrones 0xC0 + i*4, b7:4EF5)
    vm = M.vram_mapa(d)
    for i in range(14):
        a = 0xC0 + 4 * i
        im = M.pinta_nombres(vm, [[0x20] * 2] * 16 + [[a, a + 1], [a + 2, a + 3]]).crop((0, 128, 16, 144))
        im.resize((48, 48), Image.NEAREST).save(os.path.join(IMG, "icono_%02X.png" % i))


# ------------------------------------------------------------------------------------------------- datos

def pantallas(d):
    m = B.banco(d, 4)
    out = []
    for s in range(0x90):
        r = m[0x8C68 - 0x8000 + 6 * s:0x8C68 - 0x8000 + 6 * s + 6]
        out.append(dict(n=s, sala=r[0], casilla=r[1], cond=r[2], texto=r[3], e1=r[4], e2=r[5]))
    return out


def traducciones():
    out = {}
    for ln in open(os.path.join(RAIZ, "src", "textos", "traducciones.tsv"), encoding="utf-8"):
        p = ln.rstrip("\n").split("\t")
        if len(p) == 3:
            out[p[0]] = (p[1], p[2])
    return out


def textos_jp(d):
    import textos as T
    m = B.banco(d, 4)

    def w(a):
        return m[a - 0x8000] | m[a - 0x7FFF] << 8
    out = []
    for a, q in ((0x83ED, "RANDAR"), (0x844C, "DINA"), (0x84AE, "ENNY"), (0x8532, "WINKLE")):
        out.append(("b4:%04X" % a, q, T.lee(m, 0x8000, a)[0]))
    for i in range(63):
        a = w(0x8579 + 2 * i)
        out.append(("b4:%04X" % a, "0x%02X" % i, T.lee(m, 0x8000, a)[0]))
    return out


def final_jp(d):
    """Los parrafos del final (b6:820D) y los creditos."""
    import textos as T
    m6 = B.banco(d, 6)
    i = 0x820D - 0x8000
    lineas, parrafos, actual = [], [], []
    while True:
        c = m6[i]
        i += 1
        if c == 0xFF:
            actual.append(T.decodifica(lineas))
            lineas = []
            lo, hi = m6[i], m6[i + 1]
            i += 2
            if hi == 0:
                parrafos.append(actual)
                actual = []
                lo2, hi2 = m6[i], m6[i + 1]
                i += 2
                if (lo2, hi2) == (0xFF, 0xFF) or i > 0x854E - 0x8000:
                    break
            continue
        lineas.append(c)
    return parrafos


CONDICION = {   # la condicion (b4:9293) en palabras, por la rutina
    0x9325: ("nada", "nothing"),
    0x9234: ("siempre (abierta)", "always (open)"),
    0x9326: ("vencer 3 enemigos aqu&iacute;", "defeat 3 enemies here"),
    0x9330: ("vencer 6", "defeat 6"), 0x9334: ("vencer 1", "defeat 1"), 0x9338: ("vencer 10", "defeat 10"),
    0x933C: ("vencer 15", "defeat 15"), 0x9340: ("vencer 34", "defeat 34"),
    0x9344: ("con FOTHBUS vencido, vencer 3", "with FOTHBUS beaten, defeat 3"),
    0x934C: ("sin FOTHBUS vencido, vencer 6", "with FOTHBUS not beaten, defeat 6"),
    0x9354: ("10 espadazos cargados", "10 charged sword strikes"), 0x9358: ("15 espadazos", "15 strikes"),
    0x935C: ("20 espadazos", "20 strikes"), 0x9369: ("3 espadazos", "3 strikes"),
    0x9360: ("exactamente 30 espadazos y 500 cuadros quieto sin espada",
             "exactly 30 strikes and 500 frames still with no sword"),
    0x9373: ("con DESVA vencido", "with DESVA beaten"), 0x937C: ("sin DESVA vencido", "with DESVA not beaten"),
    0x9385: ("con CYPA vencido", "with CYPA beaten"), 0x938E: ("sin CYPA", "without CYPA"),
    0x9397: ("con TALBUR vencido", "with TALBUR beaten"), 0x93A0: ("sin TALBUR", "without TALBUR"),
    0x93A9: ("con FOTHBUS vencido", "with FOTHBUS beaten"), 0x93B2: ("con FOTHBUS y sin WALSO", "FOTHBUS, not WALSO"),
    0x93BE: ("con WALSO vencido", "with WALSO beaten"), 0x93C7: ("con WALSO y sin JESPA", "WALSO, not JESPA"),
    0x93D3: ("con JESPA vencido", "with JESPA beaten"), 0x93DC: ("con JESPA y sin HAIDEE", "JESPA, not HAIDEE"),
    0x93E8: ("con HAIDEE vencido", "with HAIDEE beaten"),
    0x93F1: ("vida m&aacute;xima de 0x50 o m&aacute;s", "maximum life 0x50 or more"),
    0x9407: ("vida m&aacute;xima menor de 0x80", "maximum life under 0x80"),
    0x9410: ("vida m&aacute;xima al tope", "maximum life at its top"),
    0x9419: ("<b>las teclas ARRIBA y ABAJO a la vez</b>", "<b>the UP and DOWN keys at once</b>"),
    0x9424: ("menos de 50 de dinero", "less than 50 money"), 0x9431: ("tope de dinero de 500 o m&aacute;s", "money cap 500 or more"),
    0x943E: ("tope de dinero al m&aacute;ximo", "money cap at its maximum"),
    0x944B: ("con el anillo", "with the ring"),
    0x9454: ("<b>la tecla RETURN</b>", "<b>the RETURN key</b>"),
    0x945F: ("con todo: anillo y las dos botas, el escudo 2, el colgante 2 y la espada 3",
             "with everything: ring and both boots, shield 2, pendant 2 and sword 3"),
    0x947A: ("<b>la barra espaciadora</b>", "<b>the space bar</b>"),
    0x9485: ("dar con la espada en 7 sitios", "hit 7 spots with the sword"),
    0x94E7: ("dar con la espada en un sitio", "hit one spot with the sword"),
    0x951E: ("romper una roca concreta", "break one particular rock"),
    0x953B: ("romper una roca", "break a rock"), 0x9543: ("vencer 6 sin romper ninguna roca", "defeat 6 without breaking any rock"),
    0x9551: ("romper 5 rocas", "break 5 rocks"),
    0x955A: ("los 7 cristales, 31 rocas rotas y la espada en un sitio", "the 7 crystals, 31 rocks broken and the sword on a spot"),
    0x956C: ("<b>esperar 1000 cuadros</b>", "<b>wait 1000 frames</b>"),
    0x957D: ("10 golpes en el mismo sitio", "10 strikes on the same spot"),
    0x95A6: ("3 golpes en un sitio", "3 strikes on one spot"),
    0x95B4: ("<b>500 cuadros sin tocar el mando</b>", "<b>500 frames without touching the controls</b>"),
    0x95D3: ("500 cuadros quieto sin espada", "500 frames still with no sword"),
    0x95DC: ("ponerse en un punto exacto", "stand on one exact spot"),
    0x95EC: ("sin DESVA vencido y con las botas rojas", "with DESVA not beaten and the red boots"),
    0x95FB: ("<b>suerte: 1 de cada 65536 entradas</b>", "<b>luck: 1 in 65536 visits</b>"),
    0x9604: ("<b>pulsar STOP (la pausa)</b>", "<b>press STOP (the pause)</b>"),
    0x960C: ("<b>10 direcciones: der, der, izq, izq, arriba, abajo, izq, abajo, abajo, abajo</b>",
             "<b>10 directions: right, right, left, left, up, down, left, down, down, down</b>"),
    0x9646: ("<b>izquierda, derecha, izquierda, derecha, izquierda, derecha</b>",
             "<b>left, right, left, right, left, right</b>"),
}


def condicion(d, c, idioma):
    ws = B.tabla(d, 4, 0x9293)
    a = ws[c] if c < len(ws) else 0
    k = 0 if idioma == "es" else 1
    if a in CONDICION:
        return CONDICION[a][k]
    if 0x94EA <= a <= 0x9519:
        return CONDICION[0x94E7][k]
    if 0x9521 <= a <= 0x9536 or a == 0x951E:
        return CONDICION[0x951E][k]
    if a in (0x95AD,):
        return CONDICION[0x95A6][k]
    return "b4:%04X" % a


SALA = {0: ("RANDAR (te cura)", "RANDAR (heals you)"), 1: ("ENNY (vida por dinero)", "ENNY (life for money)"),
        2: ("DINA (dinero por vida)", "DINA (money for life)"), 3: ("WINKLE (la contrase&ntilde;a)", "WINKLE (the password)"),
        4: ("una pista", "a hint"), 5: ("una tienda", "a shop"), 6: ("una cueva", "a cave"),
        7: ("<b>la prueba de sonido</b>", "<b>the sound test</b>")}


# ------------------------------------------------------------------------------------------------- paginas

def esc(t):
    return html.escape(t, quote=False).replace("|", "&#124;").replace("\n", "<br>")


def escribe(idioma, nombre, texto):
    ruta = os.path.join(DOCS, nombre) if idioma == "en" else os.path.join(DOCS, "es", nombre)
    os.makedirs(os.path.dirname(ruta), exist_ok=True)
    with open(ruta, "w", encoding="utf-8", newline="\n") as f:
        f.write(texto.strip() + "\n")
    print(ruta)


def pre(idioma):
    return "imagenes/" if idioma == "en" else "../imagenes/"


def pagina_mapas(idioma):
    p = pre(idioma)
    es = idioma == "es"
    t = ["# " + ("Los mapas" if es else "The maps"), ""]
    t.append(("El mundo de Golvellius son **12 x 12 pantallas** de 12 x 12 casillas de 16 x 16 p&iacute;xeles; cada "
              "pantalla va comprimida en RLE en el banco 2 (`b2:9FA9`) y cada casilla son 2 x 2 patrones de la tabla "
              "`b7:52DD`. Este mapa est&aacute; **pintado desde la ROM** (`tools/mapa.py`) y es **igual, casilla a "
              "casilla, al que monta el propio juego**: el cotejo ejecuta las rutinas del cartucho (`b7:4706` y "
              "`b7:4CB4`) para las 144 pantallas, sin ning&uacute;n jefe vencido y con los ocho, y compara el mapa de "
              "casillas, los patrones y la VRAM (`tools/coteja_mapas.py`: 288 de 288 iguales). As&iacute; queda al "
              "empezar: con los pasos que abren DESVA, CYPA y TALBUR todav&iacute;a cerrados.") if es else
             ("The world of Golvellius is **12 x 12 screens** of 12 x 12 tiles of 16 x 16 pixels; every screen is "
              "RLE-compressed in bank 2 (`b2:9FA9`) and every tile is 2 x 2 patterns from the table `b7:52DD`. This map "
              "is **painted from the ROM** (`tools/mapa.py`) and is **identical, tile by tile, to what the game itself "
              "builds**: the check runs the cartridge's own routines (`b7:4706` and `b7:4CB4`) for the 144 screens, "
              "with no boss beaten and with all eight, and compares the tile map, the patterns and the VRAM "
              "(`tools/coteja_mapas.py`: 288 of 288 equal). This is how it looks at the start: with the passages "
              "that DESVA, CYPA and TALBUR open still closed."))
    t += ["", "[![%s](%smundo_mitad.png)](%smundo.png)" % ("mundo" if es else "world", p, p), ""]
    t.append(("La partida empieza en la pantalla 0x8E (fila 11, columna 10: la pir&aacute;mide de ladrillo de abajo a la "
              "derecha), despu&eacute;s de la cueva de entrada.") if es else
             ("The game starts on screen 0x8E (row 11, column 10: the brick pyramid at the bottom right), after the "
              "entrance cave."))
    t += ["", "## " + ("Las 11 cuevas" if es else "The 11 caves"), ""]
    t.append(("Cada fila del mapa de una cueva es una palabra (`b5:881F`): 12 casillas en los 12 bits altos (pared o "
              "suelo), el dibujo del suelo en el bit 15 y el enemigo que sale en esa fila en los 4 bits bajos. Las "
              "cuevas 0-3 y 9 se recorren hacia arriba; las 4-8 y 10 son de lado, con saltos. Pintadas con el mismo "
              "algoritmo que `b5:8614` y `b5:8797` (los bordes de cada pared en sus vecinas) y cotejadas con esas "
              "rutinas ejecutadas: 3544 filas y 7656 columnas de patrones iguales.") if es else
             ("Every row of a cave map is one word (`b5:881F`): 12 tiles in the top 12 bits (wall or floor), the floor "
              "pattern in bit 15 and the enemy that comes out on that row in the low 4 bits. Caves 0-3 and 9 scroll "
              "upwards; 4-8 and 10 go sideways, with jumps. Painted with the same algorithm as `b5:8614` and "
              "`b5:8797` (the edges of each wall on its neighbours) and checked against those routines running: "
              "3544 rows and 7656 columns of patterns equal."))
    t.append("")
    jefe_cueva = {v: k for k, v in CUEVA_DE_JEFE.items()}
    for c in range(11):
        j = jefe_cueva.get(c)
        quien = JEFES[j] if j is not None and j < 8 else ("sin jefe" if es else "no boss")
        if c == 4:
            quien = ("la cueva de entrada, sin jefe" if es else "the entrance cave, no boss")
        if c >= 9:
            quien = ("sin sala de jefe" if es else "no boss room")
        t.append("- [%s %d](%scueva_%02d.png): %s" % ("Cueva" if es else "Cave", c, p, c, quien))
    return "\n".join(t)


def pagina_enemigos(idioma):
    import enemigos as E
    import gif_juego as J
    d = rom()
    p = pre(idioma)
    es = idioma == "es"
    t = ["# " + ("Los enemigos" if es else "The enemies"), ""]
    t.append(("Cada GIF es el juego **corriendo** (`tools/gif_juego.py`) en una pantalla donde sale ese enemigo, "
              "llegando a ella como el juego cambia de pantalla (`b7:4B30`): los enemigos salen de sus nubes "
              "(`b7:4AB8`) y Kelesis se queda quieto dando alg&uacute;n espadazo. Las cifras salen del c&oacute;digo "
              "de cada uno (`ld bc / ld de / call b7:595C`, `tools/enemigos.py`): la **vida** son los golpes (cada "
              "golpe quita la fuerza de la espada + 1), el **da&ntilde;o** lo que te quita (a la mitad, y menos con "
              "los colgantes: `b4:A1EC`) y el **dinero** lo que deja, en decenas como el marcador.") if es else
             ("Each GIF is the game **running** (`tools/gif_juego.py`) on a screen where that enemy appears, reached "
              "the way the game changes screens (`b7:4B30`): the enemies come out of their clouds (`b7:4AB8`) and "
              "Kelesis stands still swinging the sword now and then. The figures come from each one's code "
              "(`ld bc / ld de / call b7:595C`, `tools/enemigos.py`): **life** is hits (each hit takes the sword's "
              "strength + 1), **damage** what it takes from you (halved, and less with the pendants: `b4:A1EC`) and "
              "**money** what it drops, in tens like the panel."))
    t += ["", "| %s |" % (" | ".join(["GIF", "Tipo" if es else "Type", "Pantalla" if es else "Screen", "Vida" if es else "Life",
                                     "Da&ntilde;o" if es else "Damage", "Dinero" if es else "Money"])),
          "|---|---|---|---|---|---|"]
    tab = E.tabla(d)
    for tipo in (0x04, 0x06, 0x07, 0x08, 0x09, 0x0A, 0x0B, 0x0D, 0x0E, 0x0F, 0x10, 0x11, 0x12, 0x13):
        c = tab[tipo][2]
        n = J.pantalla_con(d, tipo)
        t.append("| ![0x%02X](%senemigo_%02X.gif) | 0x%02X | 0x%02X | %d | %d | %d |" % (
            tipo, p, tipo, tipo, n, c["vida"], c["dano"], c["dinero"] * 10))
    t += ["", ("El tipo 0x0C no es la clase de ninguna pantalla: sale de las variantes 0x4B-0x60.") if es else
          ("Type 0x0C is not the class of any screen: it comes out of the variants 0x4B-0x60."), ""]
    t += ["## " + ("Los ocho jefes" if es else "The eight bosses"), ""]
    t.append(("Cada jefe es un bloque grande de casillas del fondo que se mueve (`b5` funciones 4-6), con su vida y su "
              "da&ntilde;o puestos a mano en su rutina (`b5:B7D7`...). Los GIF son su sala como la prepara el juego al "
              "acabar su cueva (`b7:4827`). Al vencerlo, su bit de `0xE01E` abre pasos del mundo y condiciones de "
              "entradas, la vida y el dinero se llenan (`b7:5CC7`), y GOLVELLIUS, el &uacute;ltimo, no mira si ya "
              "estaba vencido.") if es else
             ("Each boss is a big block of background tiles that moves (`b5` functions 4-6), with its life and damage "
              "set by hand in its routine (`b5:B7D7`...). The GIFs are its room as the game prepares it at the end of "
              "its cave (`b7:4827`). Beating it sets its bit of `0xE01E`, which opens passages in the world and "
              "entrance conditions; life and money are filled up (`b7:5CC7`), and GOLVELLIUS, the last one, does not "
              "check whether it was already beaten."))
    t += ["", "| GIF | %s | %s | %s | %s | %s |" % ("Jefe" if es else "Boss", "Cueva" if es else "Cave",
                                                     "Vida" if es else "Life", "Da&ntilde;o" if es else "Damage",
                                                     "M&uacute;sica" if es else "Music"),
          "|---|---|---|---|---|---|"]
    for j in range(8):
        v, dn, s = JEFE_CIFRAS[j]
        c = CUEVA_DE_JEFE[j]
        t.append("| ![%s](%sjefe_%d.gif) | %s | %d | %d | %d | 0x%02X |" % (JEFES[j], p, j, JEFES[j], c, v, dn, s))
    return "\n".join(t)


def pagina_textos(idioma):
    d = rom()
    es = idioma == "es"
    tr = traducciones()
    t = ["# " + ("Los textos" if es else "The texts"), ""]
    t.append(("Golvellius habla en japon&eacute;s con su propia fuente: 100 dibujos en `b6:BCC2` (hiragana, katakana, "
              "el dakuten y el punto), y los nombres en letras latinas (`tools/textos.py`). Aqu&iacute; est&aacute;n "
              "**todos**: lo que dice cada persona, las **63 pistas** de las casas (cada pantalla dice cu&aacute;l "
              "se lee en la suya; la 0x3F es una al azar) y el final. Traducidos a mano.\n\n"
              "Tres pistas, la 0x03, la 0x05 y la 0x2D, no las pide ninguna pantalla: solo se leen si las saca la "
              "casa de la pista al azar (`b4:8358`, `R & 0x3F` sin dejar el 0x3F), y esa casa es una entrada "
              "escondida de la pantalla 0x34 que pide exactamente 30 espadazos y 500 cuadros quieto sin espada. "
              "Una de ellas es la que avisa de que WINKLE te da la contrase&ntilde;a.") if es else
             ("Golvellius talks in Japanese with its own font: 100 characters at `b6:BCC2` (hiragana, katakana, the "
              "dakuten and the full stop), and the names in Latin letters (`tools/textos.py`). Here they are, "
              "**all** of them: what each person says, the **63 hints** in the houses (each screen says which one is "
              "read in its house; 0x3F picks one at random) and the ending. Translated by hand.\n\n"
              "Three hints, 0x03, 0x05 and 0x2D, are asked for by no screen: they can only be read if the random-hint "
              "house draws them (`b4:8358`, `R & 0x3F` skipping 0x3F), and that house is a hidden entrance on screen "
              "0x34 that needs exactly 30 sword swings and 500 frames standing still without the sword. One of them "
              "is the one telling you that WINKLE gives you the password."))
    ps = pantallas(d)
    t += ["", "| %s | %s | %s | %s |" % ("Qui&eacute;n / pantallas" if es else "Who / screens", "Original",
                                         "Ingl&eacute;s" if es else "English", "Espa&ntilde;ol" if es else "Spanish"),
          "|---|---|---|---|"]
    for sitio, quien, jp in textos_jp(d):
        en, es_ = tr.get(sitio, ("", ""))
        if quien.startswith("0x"):
            k = int(quien, 16)
            donde = ", ".join("0x%02X" % x["n"] for x in ps if x["sala"] == 4 and x["texto"] == k)
            if not donde:
                # ninguna pantalla la pide: solo sale en la casa de la pista al azar (texto 0x3F, b4:8358)
                azar = ", ".join("0x%02X" % x["n"] for x in ps if x["sala"] == 4 and x["texto"] == 0x3F)
                donde = ("solo al azar en " if es else "only at random in ") + azar
            quien = "%s %s%s" % ("Pista" if es else "Hint", quien, (" (" + donde + ")") if donde else "")
        t.append("| %s | %s | %s | %s |" % (quien, esc(jp), esc(en.replace(" / ", "\n")), esc(es_.replace(" / ", "\n"))))
    t += ["", "## " + ("Los r&oacute;tulos de las cuevas" if es else "The cave captions"), ""]
    t.append(("Al entrar en una cueva (`b4:90C6`) sale *CAVE LEVEL n*, con n = 1 + su jefe, y debajo el nombre del "
              "jefe (`b4:9162`). Las cuevas 9 y 10, las que no tienen sala de jefe, llevan el jefe 9 (`b4:913D`), "
              "y su puntero es el de **ANOTHER CAVE**, que se pinta encima de la l&iacute;nea de CAVE LEVEL: en esas "
              "dos solo se lee *ANOTHER CAVE* (comprobado ejecutando la rutina). La cueva 4, la de entrada, lleva el "
              "jefe 8, cuyo puntero es 0x0000: pintar&iacute;a desde la BIOS, pero ninguna pantalla del mundo lleva "
              "a la cueva 4 y la partida entra en ella por otro camino (`b7:4157`).") if es else
             ("Entering a cave (`b4:90C6`) shows *CAVE LEVEL n*, with n = 1 + its boss, and the boss's name below "
              "(`b4:9162`). Caves 9 and 10, the ones without a boss room, carry boss 9 (`b4:913D`), whose pointer is "
              "**ANOTHER CAVE**, painted over the CAVE LEVEL line: in those two only *ANOTHER CAVE* is read (checked "
              "by running the routine). Cave 4, the entrance one, carries boss 8, whose pointer is 0x0000: it would "
              "paint from the BIOS, but no screen of the world leads to cave 4 and the game enters it another way "
              "(`b7:4157`)."))
    t += ["", "## " + ("El final" if es else "The ending"), ""]
    t.append(("Al salir de la sala de un jefe con los ocho vencidos (`b4:A4DE`) el banco 6 escribe el final letra a "
              "letra sobre sus dibujos (`b6:8008`) y se queda para siempre en `b6:8016`.") if es else
             ("Leaving a boss room with all eight beaten (`b4:A4DE`), bank 6 writes the ending letter by letter over "
              "its pictures (`b6:8008`) and stays forever at `b6:8016`."))
    t += ["", "| Original | %s | %s |" % ("Ingl&eacute;s" if es else "English", "Espa&ntilde;ol" if es else "Spanish"),
          "|---|---|---|"]
    par = final_jp(d)
    k = 1
    for p in par:
        jp = "\n".join(x for x in p if x)
        if not jp.strip():
            continue
        clave = "b6:final:p%d" % k
        if clave in tr:
            en, es_ = tr[clave]
            t.append("| %s | %s | %s |" % (esc(jp), esc(en), esc(es_)))
            k += 1
        else:
            t.append("| %s | %s | %s |" % (esc(jp), esc(jp), esc(jp)))
    return "\n".join(t)


def pagina_musica(idioma):
    es = idioma == "es"
    p = "audio/" if idioma == "en" else "../audio/"
    son = json.load(open(os.path.join(RAIZ, "work", "sonidos.json")))
    cot = {}
    for ln in open(os.path.join(RAIZ, "tests", "datos", "cotejo_psg.txt")):
        q = ln.split()
        cot[int(q[0].rstrip(":"), 16)] = int(q[1])
    t = ["# " + ("La m&uacute;sica" if es else "The music"), ""]
    t.append(("Las piezas est&aacute;n **tocadas por el propio motor de sonido del cartucho** (banco 1), ejecutado en un "
              "Z80 (`tools/musica.py`): se pide la pieza (`b1:8548`), se llama a su cuadro (`b1:801B`) 60 veces por "
              "segundo, se apuntan sus escrituras al PSG y se sintetizan. Seis canales sobre las tres voces del PSG, "
              "con envolventes, vibrato, portamento y 29 &oacute;rdenes (`b1:8142`).") if es else
             ("The tunes are **played by the cartridge's own sound engine** (bank 1), run on a Z80 "
              "(`tools/musica.py`): the tune is requested (`b1:8548`), its frame routine (`b1:801B`) is called 60 "
              "times a second, its writes to the PSG are logged and synthesised. Six channels over the three PSG "
              "voices, with envelopes, vibrato, portamento and 29 commands (`b1:8142`)."))
    t += ["", ("**Cotejadas con openMSX**: el juego, con la pieza cambiada por la del t&iacute;tulo "
               "(`tools/lanza_psg.ps1`), escribe en el PSG exactamente lo mismo, cuadro a cuadro, que el motor "
               "ejecutado aqu&iacute; (`tools/coteja_psg.py`): las escrituras id&eacute;nticas en todos los cuadros "
               "de las 35, m&aacute;s de una vuelta de cada una.") if es else
          ("**Checked against openMSX**: the game, with the title tune swapped for each one (`tools/lanza_psg.ps1`), "
           "writes exactly the same to the PSG, frame by frame, as the engine run here (`tools/coteja_psg.py`): "
           "identical writes on every frame of all 35, over a full loop of each."), ""]
    t += ["| N | %s | MP3 | %s | %s |" % ("D&oacute;nde suena" if es else "Where it plays",
                                         "Dura" if es else "Length", "Cotejo" if es else "Check"),
          "|---|---|---|---|---|"]
    for n in sorted(DONDE):
        k = "%02X" % n
        s = son.get(k, {})
        dur = s.get("cuadros", 0) / 60.0
        vuelta = s.get("vuelta")
        largo = ("%.1f s" % dur) + ((" + " + ("vuelta" if es else "loop")) if vuelta is not None else "")
        t.append("| 0x%s | %s | [mp3](%sgolvellius_%s.mp3) | %s | %s |" % (
            k, DONDE[n][0 if es else 1], p, k, largo, ("%d %s" % (cot[n], "cuadros iguales" if es else "frames equal"))
            if n in cot else ""))
    t += ["", ("Las 0x21-0x41 son efectos de menos de 7 segundos (golpes, la espada, las letras, comprar...). Las "
               "**0x06, 0x08 y 0x0C no las pide nunca el juego**: solo se oyen en la prueba de sonido (ver "
               "[Secretos](SECRETOS.html)).") if es else
          ("0x21-0x41 are effects under 7 seconds (hits, the sword, the letters, buying...). **0x06, 0x08 and 0x0C "
           "are never asked for by the game**: they are only heard in the sound test (see [Secrets](SECRETS.html))."),
          ]
    return "\n".join(t)


OBJETOS = [  # (rutina que lo da, icono, es, en)
    (0x96E6, 0x03, "la espada 2 (fuerza 2)", "sword 2 (strength 2)"),
    (0x96EC, 0x04, "la espada 3 (fuerza 6; hace falta la 2)", "sword 3 (strength 6; needs sword 2)"),
    (0x96F8, 0x05, "el colgante 1 (el da&ntilde;o a la mitad)", "pendant 1 (damage halved)"),
    (0x96FE, 0x06, "el colgante 2 (a la cuarta parte; hace falta el 1)", "pendant 2 (a quarter; needs pendant 1)"),
    (0x970A, 0x00, "el escudo 1 (para unas balas)", "shield 1 (stops some shots)"),
    (0x9710, 0x01, "el escudo 2 (para m&aacute;s; hace falta el 1)", "shield 2 (stops more; needs shield 1)"),
    (0x971C, 0x08, "las botas azules: dejan pasar las casillas 0x10-0x14 (b4:A025; seg&uacute;n las pistas, el mar)",
     "the blue boots: let you through tiles 0x10-0x14 (b4:A025; according to the hints, the sea)"),
    (0x9725, 0x09, "las botas rojas: cambian el paso de Kelesis en las casas (b4:9BC6) y lo que tarda en moverse tras un golpe (b4:A25C)",
     "the red boots: change Kelesis's step in the houses (b4:9BC6) and how soon he can move after a hit (b4:A25C)"),
    (0x972E, 0x07, "el anillo (rompe rocas)", "the ring (breaks rocks)"),
]


def tiendas(d):
    m = B.banco(d, 4)
    out = []
    for x in pantallas(d):
        if x["sala"] == 5:
            a = 0x8FC8 + 3 * x["texto"]
            ic, pr = m[a - 0x8000], m[a - 0x7FFF] | m[a - 0x7FFE] << 8
            out.append((x["n"], x["texto"], ic, pr * 10))
    return out


def pagina_juego(idioma):
    d = rom()
    p = pre(idioma)
    es = idioma == "es"
    if es:
        t = """# El juego

*Golvellius* (Compile, 1987) es una aventura de acci&oacute;n: Kelesis recorre un mundo de 144 pantallas con la
espada, entra en las casas y en las cuevas escondidas, compra objetos y vence a los ocho jefes, uno por cueva,
hasta GOLVELLIUS. Las cuevas son de dos clases: unas se recorren hacia arriba y otras de lado, con saltos.

## El principio

Despu&eacute;s de COMPILE PRESENTS y el t&iacute;tulo, el men&uacute; deja empezar (NEW GAME) o seguir
(CONTINUE: la &uacute;ltima partida o una contrase&ntilde;a). Una partida nueva empieza en la **cueva de entrada**,
la 4, de lado (`b7:4157`), y sale al mundo por la derecha, a la pantalla 0x8E.

![la cueva de entrada]({p}cueva.gif) ![el mundo]({p}mundo.gif)

## El marcador

**POWER** es la vida (de 16 en 16: cada aumento de vida sube la m&aacute;xima, `b7:4F42`), **FIND MAX** el
m&aacute;ximo de dinero (sube con cada bolsa, `b7:501B`) y **FIND** el dinero, que se guarda en decenas: en pantalla
siempre acaba en 0 (`b7:4FD0`). **CRYSTAL** muestra los siete cristales y **ITEM** lo que se lleva (`b7:4E5A`).

## La gente de las casas

Las entradas del mundo llevan a casas, a tiendas o a cuevas (la clase de cada pantalla, `b4:8C68`). En las casas
hay cuatro personas:

- **RANDAR** te llena la vida por 150 (`b4:81FA`).
- **ENNY** te sube la vida de 8 en 8 a cambio de 40 cada vez (`b4:8278`).
- **DINA** te da 30 por cada 8 de vida (`b4:8240`).
- **WINKLE** te da la contrase&ntilde;a (`b1:AF14`).

En las dem&aacute;s, alguien te dice una de las 63 pistas (ver [Los textos](LOS-TEXTOS.html)), y dos regalan
dinero (`b4:8348`): en una, a quien tiene menos de 1000 le dan 1000; en otra te llenan el dinero hasta el tope.

## Los objetos

""".format(p=p)
    else:
        t = """# The game

*Golvellius* (Compile, 1987) is an action adventure: Kelesis walks a 144-screen world with his sword, goes into
houses and hidden caves, buys items and beats the eight bosses, one per cave, up to GOLVELLIUS. Caves come in two
kinds: some scroll upwards and others go sideways, with jumps.

## The start

After COMPILE PRESENTS and the title, the menu lets you start (NEW GAME) or carry on (CONTINUE: the last game or a
password). A new game starts in the **entrance cave**, number 4, a side one (`b7:4157`), and comes out into the
world to the right, on screen 0x8E.

![the entrance cave]({p}cueva.gif) ![the world]({p}mundo.gif)

## The panel

**POWER** is your life (in steps of 16: every life upgrade raises the maximum, `b7:4F42`), **FIND MAX** the money
cap (raised by every bag, `b7:501B`) and **FIND** the money, kept in tens: on screen it always ends in 0
(`b7:4FD0`). **CRYSTAL** shows the seven crystals and **ITEM** what you carry (`b7:4E5A`).

## The people in the houses

The entrances in the world lead to houses, shops or caves (the class of each screen, `b4:8C68`). Four people live
in the houses:

- **RANDAR** fills up your life for 150 (`b4:81FA`).
- **ENNY** raises your life 8 at a time for 40 each time (`b4:8278`).
- **DINA** gives you 30 for every 8 of life (`b4:8240`).
- **WINKLE** gives you the password (`b1:AF14`).

In the others someone tells you one of the 63 hints (see [The texts](THE-TEXTS.html)), and two give money
(`b4:8348`): in one, whoever has less than 1000 gets 1000; in another one your money is filled up to the cap.

## The items

""".format(p=p)
    t += "| | %s | %s |\n|---|---|---|\n" % ("Objeto" if es else "Item", "Qu&eacute; hace en el c&oacute;digo" if es else "What it does in the code")
    for a, ic, e, n in OBJETOS:
        t += "| ![](%sicono_%02X.png) | %s | `b4:%04X` |\n" % (p, ic, e if es else n, a)
    t += ("| ![](%sicono_0C.png) | la hierba MEA (hasta 3: al morir revive con 1/4 de la vida, `b4:A231`) | `b4:987B` |\n" if es else
          "| ![](%sicono_0C.png) | the MEA herb (up to 3: on dying you come back with 1/4 of your life, `b4:A231`) | `b4:987B` |\n") % p
    t += ("\nY los siete cristales, catorce aumentos de vida y quince bolsas de dinero. Todo se compra en las "
          "**52 tiendas** del mundo, cada una con una sola cosa (la tabla `b4:8FC8`); lo que ya se tiene no se pone en "
          "el mostrador (`b4:9889`):\n\n" if es else
          "\nAnd the seven crystals, fourteen life upgrades and fifteen money bags. Everything is bought in the "
          "world's **52 shops**, each one selling one thing (the table `b4:8FC8`); what you already have is not put on "
          "the counter (`b4:9889`):\n\n")
    t += "| %s | %s | %s |\n|---|---|---|\n" % ("Pantalla" if es else "Screen", "Icono" if es else "Icon", "Precio" if es else "Price")
    for n, k, ic, pr in tiendas(d):
        t += "| 0x%02X | ![](%sicono_%02X.png) | %d |\n" % (n, p, ic, pr)
    t += ("\nLas botas rojas valen 300 y la espada 3, 30000. El icono 0x0A es un cristal, el 0x0B un aumento de "
          "vida y el 0x0D una bolsa.\n" if es else
          "\nThe red boots cost 300 and sword 3, 30000. Icon 0x0A is a crystal, 0x0B a life upgrade and 0x0D a "
          "bag.\n")
    return t


def pagina_secretos(idioma):
    d = rom()
    p = pre(idioma)
    es = idioma == "es"
    k = 0 if es else 1
    if es:
        t = """# Secretos

Todo lo de esta p&aacute;gina sale de **leer el c&oacute;digo**, y lo jugable est&aacute; **comprobado
jug&aacute;ndolo** en el emulador (`tools/gif_juego.py`).

## Las diez palabras del t&iacute;tulo

En el t&iacute;tulo el juego lee el teclado (`b4:9A5B`): lo que se escribe va a `0xE080`, y al pulsar el **punto**
lo busca entre diez palabras (`b4:9AC1`). Si es una de ellas, **le cambia la cara a Kelesis**: es un sprite sobre
el dibujo, y cada palabra pone otro de los diez que lleva el banco 0. Varias son nombres de los cr&eacute;ditos del
final (JEMINI Hirono, MOO Niitani, HOMME Okazaki, YORIKI, PAC Fujishima).

**KELESIS, JEMINI, MOO, WAO, LUNARIAN, HOMME, MIYAMOTO, JANUS, YORIKI, PAC**

![las diez caras]({p}titulo.gif)

**Dos fallos** en esta rutina, comprobados en el emulador:

- **Al encender, la primera palabra solo vale si tiene 8 letras.** El juego pone toda su RAM a cero al arrancar
  (`b4:B7A7`), as&iacute; que las 8 letras de `0xE080` empiezan a 0, pero las palabras de la tabla van rellenas de
  **espacios**. Escribir `PAC.` nada m&aacute;s encender no hace nada; a la segunda s&iacute;, porque el punto, acierte o
  no, deja las 8 letras a espacios (`b4:9A99`). LUNARIAN y MIYAMOTO, que llenan las 8, funcionan a la primera.
- **El contador de letras es el puntero de la contrase&ntilde;a.** El byte `0xE07D` cuenta las letras del
  t&iacute;tulo, y la pantalla de la contrase&ntilde;a guarda en `0xE07D-0xE07E` un puntero de dos bytes que sube de
  `0xE080` a `0xE094` (`b1:B0DE`). Al volver al t&iacute;tulo tras jugar con una contrase&ntilde;a, el contador vale
  0x94 y el tope (`cp 8`) no lo para: las letras se escriben en `0xE114` y siguientes, y otra vez la primera palabra
  falla. (Comprobado poniendo en la RAM lo que deja la contrase&ntilde;a; el camino entero contrase&ntilde;a,
  partida, fin y t&iacute;tulo sale del c&oacute;digo: nadie m&aacute;s escribe `0xE07D`.)

## La prueba de sonido, en la primera pantalla

La pantalla 0x8E, la de la pir&aacute;mide donde sale Kelesis, es de la clase 7: su entrada lleva a una **prueba
de sonido** (`b4:9B11`: ESC sale, las flechas eligen del 1 al 0x41, el disparo lo toca). Se abre haciendo
**izquierda, derecha, izquierda, derecha, izquierda, derecha**, soltando entre medias (`b4:9646`). Pero al
empezar los datos de la pantalla de salida est&aacute;n a cero (`b4:B818`) y solo se cargan al cambiar de
pantalla: **hay que salir y volver**. Las m&uacute;sicas 0x06, 0x08 y 0x0C solo suenan aqu&iacute;: el juego no
las pide nunca.

![la prueba de sonido]({p}sonido.gif)

## Las 73 entradas escondidas

Cada pantalla tiene una entrada (a una casa, una tienda, una cueva o la prueba de sonido) que aparece al cumplir
su condici&oacute;n (`b4:91EF`, 73 rutinas en `b4:9293`). Algunas son bromas: con **la barra espaciadora** (la
pantalla 0x88) la casa dice *"Vaya, jugar con el teclado, muy bien"*; con **arriba y abajo a la vez** (0x35)
anuncia *NEXT GAME "BLASTER BURN"*; con **RETURN** (0x63) dice *KUMIKO LOVE!*; con **diez direcciones** (0x6D)
nombra *FINAL JUSTICE, GULKAVE, GUARDIC*; con **STOP** (0x19) te ri&ntilde;e por pausar; y la de la pantalla 0x05
solo se abre si el n&uacute;mero al azar de la pantalla sale 0 (**1 de cada 65536 visitas**) y dice *"&iexcl;Qu&eacute;
suerte tienes!"* antes de llenarte el dinero.

## La pausa sin letrero

La tecla STOP pausa (`b5:BEE1`) con "PAUSE" parpadeando; con **SELECT** pulsada a la vez pausa sin el letrero.

## Todas las entradas

"""
    else:
        t = """# Secrets

Everything on this page comes from **reading the code**, and what can be played is **checked by playing it** in
the emulator (`tools/gif_juego.py`).

## The ten title words

On the title the game reads the keyboard (`b4:9A5B`): what you type goes to `0xE080`, and pressing the **full
stop** looks it up among ten words (`b4:9AC1`). If it is one of them, **Kelesis's face changes**: it is a sprite on
top of the picture, and each word puts up another of the ten that bank 0 carries. Several are names from the
ending credits (JEMINI Hirono, MOO Niitani, HOMME Okazaki, YORIKI, PAC Fujishima).

**KELESIS, JEMINI, MOO, WAO, LUNARIAN, HOMME, MIYAMOTO, JANUS, YORIKI, PAC**

![the ten faces]({p}titulo.gif)

**Two bugs** in this routine, checked in the emulator:

- **At power-on, the first word only works if it has 8 letters.** The game clears all its RAM to zero at boot
  (`b4:B7A7`), so the 8 letters at `0xE080` start at 0, but the words in the table are padded with **spaces**.
  Typing `PAC.` straight after power-on does nothing; the second time it works, because the full stop, hit or miss,
  sets the 8 letters to spaces (`b4:9A99`). LUNARIAN and MIYAMOTO, which fill all 8, work the first time.
- **The letter counter is the password pointer.** The byte `0xE07D` counts the title letters, and the password
  screen keeps at `0xE07D-0xE07E` a two-byte pointer that goes up from `0xE080` to `0xE094` (`b1:B0DE`). Back on the
  title after playing with a password, the counter is 0x94 and the limit (`cp 8`) does not stop it: the letters are
  written at `0xE114` onwards, and again the first word fails. (Checked by putting in RAM what the password leaves;
  the whole path password, game, game over and title comes from the code: nobody else writes `0xE07D`.)

## The sound test, on the first screen

Screen 0x8E, the pyramid where Kelesis appears, is class 7: its entrance leads to a **sound test** (`b4:9B11`: ESC
leaves, the arrows choose 1 to 0x41, fire plays it). It opens by doing **left, right, left, right, left, right**,
letting go in between (`b4:9646`). But at the start the data of the starting screen are zero (`b4:B818`) and they
are only loaded on changing screens: **you have to leave and come back**. Tunes 0x06, 0x08 and 0x0C are only heard
here: the game never asks for them.

![the sound test]({p}sonido.gif)

## The 73 hidden entrances

Every screen has an entrance (to a house, a shop, a cave or the sound test) that appears when its condition is met
(`b4:91EF`, 73 routines at `b4:9293`). Some are jokes: with **the space bar** (screen 0x88) the house says *"Playing
with the keyboard, how admirable"*; with **up and down at once** (0x35) it announces *NEXT GAME "BLASTER BURN"*;
with **RETURN** (0x63) it says *KUMIKO LOVE!*; with **ten directions** (0x6D) it names *FINAL JUSTICE, GULKAVE,
GUARDIC*; with **STOP** (0x19) it tells you off for pausing; and the one on screen 0x05 only opens if the screen's
random number comes out 0 (**1 in 65536 visits**) and says *"You're lucky!"* before filling up your money.

## The pause without the caption

The STOP key pauses (`b5:BEE1`) with "PAUSE" blinking; with **SELECT** held as well it pauses without the caption.

## All the entrances

"""
    t = t.format(p=p)
    t += "| %s | %s | %s |\n|---|---|---|\n" % ("Pantalla" if es else "Screen", "Lleva a" if es else "Leads to",
                                              "Se abre" if es else "Opens")
    for x in pantallas(d):
        t += "| 0x%02X | %s | %s |\n" % (x["n"], SALA[x["sala"]][k], condicion(d, x["cond"], idioma))
    return t


def pagina_curiosidades(idioma):
    es = idioma == "es"
    if es:
        return """# Curiosidades

## Una invencibilidad que nadie enciende

La herida (`b4:A1EC`) mira dos bytes que **nadie escribe** por su nombre: con `0xE06D` distinto de 0 no se resta
nada (invencible) y con `0xE0AB` distinto de 0 el da&ntilde;o no se divide entre dos. El arranque los pone a 0
(`b4:B7A7`, toda la RAM) y en una partida vigilada solo escribe ah&iacute; ese borrado. As&iacute; que el
da&ntilde;o siempre va a la mitad y la invencibilidad no se activa nunca. **Suposici&oacute;n**: son restos de
pruebas.

## C&oacute;digo sin uso

Rutinas a las que no apunta nadie en los 128 KB (barrido de `call`, `jp` y `ld` con su direcci&oacute;n),
sembradas y comentadas en el listado: un rellenado de la VRAM y un n&uacute;mero al azar (`b7:4401`, `b7:4411`), dos
versiones antiguas de la rutina que pinta textos (`b7:4452`, `b7:4475`), una copia de 16 bytes a la ficha de un
objeto (`b7:5433`), dos rutinas de la lista de sprites (`b7:5612`, `b7:5784`), un trozo de rutina de enemigo
(`b7:7204`) y un **descompresor RLE a la VRAM** entero en el banco 3 (`b3:805C`).

## PACGL

Entre dos rutinas del banco 4 (`b4:B7CD`) hay cinco letras, **PACGL**, que nadie lee. **Suposici&oacute;n**: una
firma; PAC FUJISHIMA firma el t&iacute;tulo y los cr&eacute;ditos.

## La m&uacute;sica del mundo depende de la espada

No hay una m&uacute;sica por zona: la del mundo la elige **la espada** (`b7:41A3`): sin espada la 0x02, con la
segunda la 0x1F y con la tercera la 0x20.

## La contrase&ntilde;a

20 letras de un alfabeto de 32 (`PBZFNA3C4TGRDOWM2SJI8KLV7Q5UYH6E`, `b1:B063`), 5 bits cada una: las bolsas, los
aumentos de vida, la espada, el escudo, el colgante, los objetos, los cristales, el dinero, los jefes vencidos (los
7 primeros: GOLVELLIUS no se guarda) y las hierbas, m&aacute;s **4 bits al azar**, as&iacute; que la misma partida
da contrase&ntilde;as distintas. Lleva dos sumas y va cifrada con un XOR encadenado (`b1:AF14` la hace,
`b1:B336` la comprueba). No hay contrase&ntilde;as especiales.

## Los cr&eacute;ditos

ORIGINAL STORY, GAME DESIGN, PROGRAM y GRAPHIC DESIGN: PAC FUJISHIMA. MUSIC PROGRAM y SOUND EFFECT: JEMINI HIRONO.
MUSIC COMPOSE: MIYAMO y TAKE SHANT. SPECIAL THANKS TO: KUMIKO SHARP, BAK OGMA, PFU SHUUI, GONGY EDGE, JADDIER, HOMME
OKAZAKI, YORIKI AND YOU. PRODUCE: MOO NIITANI. PRESENTED BY COMPILE (`b6:820D`).
"""
    return """# Curiosities

## An invincibility nobody switches on

Taking damage (`b4:A1EC`) looks at two bytes **nobody writes** by name: with `0xE06D` not 0 nothing is taken off
(invincible) and with `0xE0AB` not 0 the damage is not halved. The start sets them to 0 (`b4:B7A7`, all the RAM)
and in a watched game the only write there is that clearing. So the damage is always halved and the invincibility
never comes on. **Assumption**: leftovers from testing.

## Unused code

Routines nothing points at in the 128 KB (a sweep of `call`, `jp` and `ld` with their address), seeded and
commented in the listing: a VRAM fill and a random number (`b7:4401`, `b7:4411`), two old versions of the text
routine (`b7:4452`, `b7:4475`), a 16-byte copy into an object's record (`b7:5433`), two sprite list routines
(`b7:5612`, `b7:5784`), a piece of an enemy routine (`b7:7204`) and a whole **RLE decompressor to VRAM** in bank 3
(`b3:805C`).

## PACGL

Between two routines in bank 4 (`b4:B7CD`) there are five letters, **PACGL**, that nothing reads. **Assumption**: a
signature; PAC FUJISHIMA signs the title and the credits.

## The world music depends on the sword

There is no music per area: the world tune is chosen by **the sword** (`b7:41A3`): no sword 0x02, the second one
0x1F and the third one 0x20.

## The password

20 letters from a 32-letter alphabet (`PBZFNA3C4TGRDOWM2SJI8KLV7Q5UYH6E`, `b1:B063`), 5 bits each: the bags, the
life upgrades, the sword, the shield, the pendant, the items, the crystals, the money, the bosses beaten (the first
7: GOLVELLIUS is not stored) and the herbs, plus **4 random bits**, so the same game gives different passwords. It
carries two checksums and is encrypted with a chained XOR (`b1:AF14` makes it, `b1:B336` checks it). There are no
special passwords.

## The credits

ORIGINAL STORY, GAME DESIGN, PROGRAM and GRAPHIC DESIGN: PAC FUJISHIMA. MUSIC PROGRAM and SOUND EFFECT: JEMINI
HIRONO. MUSIC COMPOSE: MIYAMO and TAKE SHANT. SPECIAL THANKS TO: KUMIKO SHARP, BAK OGMA, PFU SHUUI, GONGY EDGE,
JADDIER, HOMME OKAZAKI, YORIKI AND YOU. PRODUCE: MOO NIITANI. PRESENTED BY COMPILE (`b6:820D`).
"""


def pagina_por_dentro(idioma):
    es = idioma == "es"
    if es:
        return """# Por dentro

## Rehacer la ROM

El listado son 8 m&oacute;dulos, uno por banco de 16 KB (`src/golvellius_b0.asm` ... `b7`), y `make verify` los
reensambla con pasmo: los 8 dan sus 16384 bytes y, juntos, la ROM entera (sha256 `73bb01ca...`). `make test` y
`make sanity` comprueban adem&aacute;s que no queda ni un byte sin explicar (`tools/presupuesto.py`), el 40 % de
comentarios en cada banco y ninguna rutina floja. La ROM no se distribuye: hay que poner la propia como
`golvellius.rom`.

## El mapper y el trampol&iacute;n

Mapper ASCII de 16 KB: escribir en `0x6000` pone un banco en `0x4000` y en `0x7000` lo pone en `0x8000`. El
arranque (banco 0) pone el 7 en `0x4000` (la **&uacute;nica** escritura a `0x6000` del cartucho) y ah&iacute; se
queda; los bancos 0-6 se turnan en `0x8000`. Cada uno empieza con una tabla de funciones, y se les llama por el
**trampol&iacute;n** del banco 7 con A = `bbbiiiii`: banco A >> 5, funci&oacute;n A & 0x1F (`b7:472A`). As&iacute;
cada llamada entre bancos se resuelve leyendo la tabla del banco destino (`tools/bancos.py`).

## La interrupci&oacute;n sin `ei`

El gancho de la interrupci&oacute;n (`H.KEYI` &rarr; `b7:5258`) quita la vuelta a la BIOS y sale por su cuenta, sin
`ei`. El programa principal no tiene ning&uacute;n `ei`: las interrupciones las vuelven a abrir las rutinas de la
BIOS que acaban con `ei` (WRTVDP, SETWRT...) y el motor de sonido (`b1:8030`).

## Los objetos

28 fichas de 0x30 bytes en `0xD000`; el tipo (+0) elige su rutina en la tabla `b7:7F03` (109 tipos). Kelesis es el
objeto 0, la espada el 1. Los enemigos salen de una nube (tipo 3) y al morir dejan dinero y, a veces, vida.

## Los formatos

- **El mundo**: 144 pantallas RLE (`b2:9FA9`), casillas de 2 x 2 patrones (`b7:52DD`) - `tools/mapa.py`.
- **Las cuevas**: filas de una palabra (`b5:881F`) - `tools/cuevas.py`.
- **Los textos**: kana con su fuente (`b6:BCC2`) - `tools/textos.py`.
- **La m&uacute;sica**: partituras del banco 1 con 29 &oacute;rdenes - `tools/musica.py`.
- **Las pantallas**: 6 bytes cada una en `b4:8C68` (clase de entrada, casilla, condici&oacute;n, texto, dos clases
  de enemigo).

## Las herramientas

`tools/golv_run.py` ejecuta el cartucho (Z80, el mapper, el VDP, la BIOS en Python con sus `ei`) y es la base de
los GIF (`tools/gif_juego.py`), de la m&uacute;sica y de los cotejos de los mapas (`tools/coteja_mapas.py`); la
m&uacute;sica se coteja con openMSX (`tools/lanza_psg.ps1`, `tools/coteja_psg.py`). El listado se anota con
`tools/anota.py` (lo que ya est&aacute; identificado) y `src/bN.notes` (lo escrito a mano).
"""
    return """# Under the hood

## Rebuilding the ROM

The listing is 8 modules, one per 16 KB bank (`src/golvellius_b0.asm` ... `b7`), and `make verify` reassembles them
with pasmo: each of the 8 gives its 16384 bytes and, together, the whole ROM (sha256 `73bb01ca...`). `make test`
and `make sanity` also check that not one byte is left unexplained (`tools/presupuesto.py`), 40% of comments in
every bank and no thin routine. The ROM is not distributed: put your own as `golvellius.rom`.

## The mapper and the trampoline

16 KB ASCII mapper: writing to `0x6000` puts a bank at `0x4000` and `0x7000` puts it at `0x8000`. The start (bank 0)
puts bank 7 at `0x4000` (the **only** write to `0x6000` in the cartridge) and there it stays; banks 0-6 take turns
at `0x8000`. Each one starts with a function table, and they are called through bank 7's **trampoline** with A =
`bbbiiiii`: bank A >> 5, function A & 0x1F (`b7:472A`). So every call between banks is resolved by reading the
target bank's table (`tools/bancos.py`).

## The interrupt without `ei`

The interrupt hook (`H.KEYI` &rarr; `b7:5258`) drops the return to the BIOS and leaves on its own, without `ei`.
The main program has no `ei` at all: interrupts are opened again by the BIOS routines that end with `ei` (WRTVDP,
SETWRT...) and by the sound engine (`b1:8030`).

## The objects

28 records of 0x30 bytes at `0xD000`; the type (+0) chooses its routine in the table `b7:7F03` (109 types). Kelesis
is object 0, the sword object 1. Enemies come out of a cloud (type 3) and when they die drop money and, sometimes,
life.

## The formats

- **The world**: 144 RLE screens (`b2:9FA9`), tiles of 2 x 2 patterns (`b7:52DD`) - `tools/mapa.py`.
- **The caves**: rows of one word (`b5:881F`) - `tools/cuevas.py`.
- **The texts**: kana with its own font (`b6:BCC2`) - `tools/textos.py`.
- **The music**: bank 1 scores with 29 commands - `tools/musica.py`.
- **The screens**: 6 bytes each at `b4:8C68` (entrance class, tile, condition, text, two enemy classes).

## The tools

`tools/golv_run.py` runs the cartridge (Z80, the mapper, the VDP, the BIOS in Python with its `ei`) and is the base
of the GIFs (`tools/gif_juego.py`), of the music and of the map checks (`tools/coteja_mapas.py`); the music is
checked against openMSX (`tools/lanza_psg.ps1`, `tools/coteja_psg.py`). The listing is annotated with
`tools/anota.py` (what is already identified) and `src/bN.notes` (what is written by hand).
"""


def main(argv):
    if argv[1] == "imagenes":
        imagenes()
    elif argv[1] == "paginas":
        for idioma in ("en", "es"):
            es = idioma == "es"
            escribe(idioma, "LOS-MAPAS.md" if es else "THE-MAPS.md", pagina_mapas(idioma))
            escribe(idioma, "LOS-ENEMIGOS.md" if es else "THE-ENEMIES.md", pagina_enemigos(idioma))
            escribe(idioma, "LOS-TEXTOS.md" if es else "THE-TEXTS.md", pagina_textos(idioma))
            escribe(idioma, "LA-MUSICA.md" if es else "THE-MUSIC.md", pagina_musica(idioma))
            escribe(idioma, "EL-JUEGO.md" if es else "THE-GAME.md", pagina_juego(idioma))
            escribe(idioma, "SECRETOS.md" if es else "SECRETS.md", pagina_secretos(idioma))
            escribe(idioma, "CURIOSIDADES.md" if es else "CURIOSITIES.md", pagina_curiosidades(idioma))
            escribe(idioma, "POR-DENTRO.md" if es else "UNDER-THE-HOOD.md", pagina_por_dentro(idioma))


if __name__ == "__main__":
    main(sys.argv)
