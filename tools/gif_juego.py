#!/usr/bin/env python3
"""GIF jugados: el juego corriendo en tools/golv_run.py, con un guion de teclas sacado del codigo, una imagen cada 3
cuadros (20 por segundo; el juego va a 60 cuadros por segundo, uno por interrupcion).

Escenas:
  titulo      el titulo y las 10 palabras secretas que cambian la cara de Kelesis (b4:9A5B)
  sonido      la primera pantalla (0x8E): izquierda, derecha x3 (b4:9646) abre la entrada de la PRUEBA DE SONIDO
  cueva       la cueva de entrada (la 4, de lado: b7:4157)
  mundo       por el mundo desde la pantalla de salida

Uso:  gif_juego.py <escena> <fichero.gif>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import golv_run as G  # noqa: E402
import tms  # noqa: E402

CADA = 3


class Grabadora:
    def __init__(self, g, escala=1):
        self.g, self.escala, self.fotos = g, escala, []

    def foto(self):
        im = tms.pinta(self.g.vdp.vram, self.g.vdp.regs)
        if self.escala != 1:
            im = im.resize((im.width * self.escala, im.height * self.escala))
        self.fotos.append(im)

    def cuadros(self, n, teclas=()):
        v = 0xFF
        for t in teclas:
            v &= ~(1 << G.TECLA[t])
        self.g.teclas[8] = v
        for k in range(n):
            self.g.cuadros(1)
            if self.g.cuadro % CADA == 0:
                self.foto()
        self.g.teclas[8] = 0xFF

    def teclea(self, texto):
        for ch in texto:
            fila, bit = G.tecla_de(self.g, ch)
            self.g.teclas[fila] = 0xFF & ~(1 << bit)
            self.cuadros(4)
            self.g.teclas.pop(fila, None)
            self.cuadros(4)

    def guarda(self, ruta):
        # imagenes iguales seguidas se juntan (mas tiempo en una)
        out, dur = [], []
        for im in self.fotos:
            if out and im.tobytes() == out[-1].tobytes():
                dur[-1] += 1000 * CADA // 60
            else:
                out.append(im)
                dur.append(1000 * CADA // 60)
        out[0].save(ruta, save_all=True, append_images=out[1:], duration=dur, loop=0, optimize=True)
        return len(out)


def al_titulo():
    g = G.Golv()
    g.arranca()
    g.cuadros(300)
    return g


def al_mundo():
    """Partida nueva sin la cueva de entrada: 0xE03C = 1 al llegar a b7:4121 (como al continuar)."""
    g = al_titulo()
    G.juega(g, [(5, ["espacio"]), (60, []), (5, ["espacio"])])
    while g.pc != 0x4121:
        g.paso()
    g.mem[0xE03C] = 1
    g.cuadros(90)
    return g


def titulo(ruta):
    g = al_titulo()
    r = Grabadora(g)
    r.cuadros(60)
    for w in ("JEMINI", "MOO", "WAO", "LUNARIAN", "HOMME", "MIYAMOTO", "JANUS", "YORIKI", "PAC", "KELESIS"):
        r.teclea(w + ".")
        r.cuadros(40)
    return r.guarda(ruta)


def sonido(ruta):
    g = al_mundo()
    r = Grabadora(g)
    r.cuadros(30)
    # los datos de la pantalla (0xE094-0xE099, la entrada y su condicion) solo se cargan al CAMBIAR de pantalla
    # (b4 funcion 0x0E desde b7:4B63); al empezar estan a 0 (b4:B818): hay que salir y volver
    while g.mem[0xE043] == 0x8E:
        r.cuadros(4, ["izq"])
    r.cuadros(30)
    while g.mem[0xE043] != 0x8E:
        r.cuadros(4, ["der"])
    # lejos del borde: si no, cada `izquierda` de la secuencia saca a Kelesis de la pantalla (y b7:4B4C la borra)
    r.cuadros(60, ["der"])
    r.cuadros(30)
    # b4:9676: 1 7 1 7 1 7, soltando entre medias; Kelesis anda hasta encajar en la rejilla de 8 sin leer el
    # mando, asi que cada paso se mantiene y se suelta el tiempo de que el juego vea el mando suelto (0xE001 = 4)
    for _ in range(3):
        r.cuadros(10, ["izq"])
        r.cuadros(20)
        r.cuadros(10, ["der"])
        r.cuadros(20)
    r.cuadros(40)
    # a la entrada (0xE04A = X, 0xE04B = Y): primero en X, luego en Y
    for _ in range(400):
        x, y = g.mem[0xD002], g.mem[0xD001]
        tx, ty = g.mem[0xE04A], g.mem[0xE04B]
        if (x, y) == (tx, ty) or g.mem[0xD000] != 1:
            break
        d = "der" if x < tx else "izq" if x > tx else ("abajo" if y < ty else "arriba")
        r.cuadros(2, [d])
    r.cuadros(300)
    print("pc %04X banco %d" % (g.pc, g.bancos[0x8000] // 2))
    return r.guarda(ruta)


def cueva(ruta):
    g = al_titulo()
    G.juega(g, [(5, ["espacio"]), (60, []), (5, ["espacio"])])
    g.cuadros(400)
    r = Grabadora(g)
    for k in range(10):
        r.cuadros(30, ["der"])
        r.cuadros(12, ["der", "arriba"])
        r.cuadros(10, ["der", "espacio"])
    return r.guarda(ruta)


def mundo(ruta):
    """De la pantalla de salida a la de la izquierda (0x8D) y a la de arriba: en cada una, quieto dando
    espadazos mientras salen los enemigos de sus nubes (b7:46EB)."""
    g = al_mundo()
    r = Grabadora(g)
    for d in ("izq", "arriba"):
        antes = g.mem[0xE043]
        while g.mem[0xE043] == antes:
            r.cuadros(4, [d])
        r.cuadros(30, [d])
        for _ in range(6):
            r.cuadros(20)
            r.cuadros(10, ["espacio"])
            r.cuadros(10, ["der"])
            r.cuadros(10, ["izq"])
    return r.guarda(ruta)


class Recorte(Grabadora):
    """Solo la zona de juego (24 x 24 casillas, 192 x 192): sin el marcador."""
    def foto(self):
        im = tms.pinta(self.g.vdp.vram, self.g.vdp.regs).crop((0, 0, 192, 192))
        self.fotos.append(im)


def pantalla_con(d, tipo):
    """La primera pantalla del mundo con una clase de enemigo de ese tipo (b4:8C68 +4/+5 -> tabla b4:8142)."""
    import bancos as B
    m = B.banco(d, 4)
    tipos = m[0x8142 - 0x8000:0x8168 - 0x8000]
    for n in range(0x90):
        r = m[0x8C68 - 0x8000 + 6 * n:0x8C68 - 0x8000 + 6 * n + 6]
        if any(c and tipos[c] == tipo for c in (r[4], r[5])):
            return n
    return None


def a_pantalla(g, n):
    """Lleva a Kelesis a la pantalla n como un cambio de pantalla (b7:4B30: datos, sprites de sus enemigos) y vuelve
    al bucle de la zona (la vuelta empujada es b7:42B6, la espera del cuadro)."""
    while g.pc != 0x42B6:
        g.paso()
    g.mem[0xE017], g.mem[0xE018] = n % 12, n // 12
    g.mem[0xE012], g.mem[0xE013] = 1, 0x18      # como b4:9EC7: hacia arriba, 0x18 pasos
    g.sp = (g.sp - 2) & 0xFFFF
    g._escribir16(g.sp, 0x42B6)
    g.pc = 0x4B30


def enemigo(tipo, ruta, cuadros=480):
    """El enemigo `tipo` en una pantalla donde sale (pantalla_con): el juego lo saca de sus nubes; Kelesis quieto
    y dando algun espadazo."""
    import bancos as B
    g = al_mundo()
    n = pantalla_con(B.rom(), tipo)
    a_pantalla(g, n)
    g.cuadros(60)
    r = Recorte(g)
    for _ in range(cuadros // 60):
        r.cuadros(45)
        r.cuadros(15, ["espacio"])
    print("pantalla %02X" % n)
    return r.guarda(ruta)


def jefe(n, ruta):
    """La sala del jefe n como la prepara b7:4827 (la que se abre al acabar su cueva): 0xE06B = n."""
    g = al_mundo()
    while g.pc != 0x42B6:
        g.paso()
    g.mem[0xE05A], g.mem[0xE06B] = 0, n
    g.sp, g.pc = 0xF380, 0x4827
    r = Recorte(g)
    r.cuadros(300)
    for _ in range(6):
        r.cuadros(20, ["izq"])
        r.cuadros(10, ["izq", "espacio"])
        r.cuadros(20, ["der"])
        r.cuadros(10, ["der", "espacio"])
    return r.guarda(ruta)


if __name__ == "__main__":
    if sys.argv[1] in ("enemigo", "jefe"):
        n = int(sys.argv[2], 0)
        print(sys.argv[1], hex(n), globals()[sys.argv[1]](n, sys.argv[3]), "imagenes")
        sys.exit(0)
    escena, ruta = sys.argv[1], sys.argv[2]
    print(escena, globals()[escena](ruta), "imagenes")
