#!/usr/bin/env python3
"""El cartucho ejecutado: tools/ejecuta.py (Z80, interrupcion por cuadro, la BIOS en Python, lo que se apunta)
con el mapper ASCII de 16 KB de Golvellius y el VDP del MSX1 (z80run.Vdp).

El mapper: escribir n en 0x6000-0x67FF pone el banco n de 16 KB en 0x4000-0x7FFF, y en 0x7000-0x77FF lo pone en
0x8000-0xBFFF. La maquinaria de ejecuta.py cuenta en ventanas de 8 KB, asi que el banco n de 16 KB son sus
mitades 2n y 2n+1; banco16() lo devuelve.

Uso:  golv_run.py cobertura N [salida.json]   corre N cuadros sin tocar nada (la demostracion) y apunta
                                              cada (banco, pc) ejecutado y cada byte leido como dato
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from ejecuta import Partida  # noqa: E402


class Golv(Partida):
    def __init__(self, rom=None):
        if rom is None:
            rom = open(os.path.join(RAIZ, "golvellius.rom"), "rb").read()
        super().__init__(rom, msx2=False)
        self.pon16(0x4000, 0)
        self.pon16(0x8000, 0)

    def pon16(self, ventana, n):
        self.pon_banco(ventana, 2 * n)
        self.pon_banco(ventana + 0x2000, 2 * n + 1)

    def _escribir(self, d, v):
        d &= 0xFFFF
        v &= 0xFF
        if 0x6000 <= d < 0x6800:
            self.pon16(0x4000, v & 7)
            return
        if 0x7000 <= d < 0x7800:
            self.pon16(0x8000, v & 7)
            return
        if 0x4000 <= d < 0xC000:
            return                                  # escribir en la ROM no hace nada
        self.mem[d] = v

    @staticmethod
    def banco16(k):
        """(banco de 8 KB, pc) -> (banco de 16 KB, pc)."""
        b, pc = k
        return (None if b is None else b // 2, pc)

    # Las rutinas de la BIOS que acaban con `ei` (leidas en la BIOS del VG-8020, vg8020_basic-bios1.rom): WRTVDP
    # 057F, RDVRM y WRTVRM (por SETRD/SETWRT), SETRD 07EC, SETWRT 07DF, FILVRM, WRTPSG 1102, SNSMAT 1452.
    # Golvellius no tiene ningun `ei` en el banco 7: son ellas las que dejan entrar la interrupcion.
    EI_BIOS = {0x0047, 0x004A, 0x004D, 0x0050, 0x0053, 0x0056, 0x0093, 0x0141}

    def bios(self, pc):
        if pc == 0x0050:                                  # SETRD: la direccion de lectura de la VRAM
            self.vdp.dir = ((self.h << 8) | self.l) & 0x3FFF
        else:
            super().bios(pc)
        if pc in self.EI_BIOS:
            self.iff = True

    def _atiende(self):
        """Una interrupcion entera. El gancho de Golvellius (H.TIMI -> b7:5258) se salta la salida de la BIOS:
        `pop af` (el retorno a la BIOS), sus propios pops y `ret` SIN `ei` (b7:5258-527D); el `ei` lo pone el
        bucle principal. Asi que acaba cuando la pila y el pc vuelven a los de antes de la interrupcion."""
        sp0, pc0 = self.sp, self.pc
        self.interrupcion()
        guarda = 0
        while not (self.sp == sp0 and self.pc == pc0):
            if self.iff and self.sp == sp0:
                break
            self.paso()
            guarda += 1
            if guarda > 400000:
                from z80run import ParadaZ80
                raise ParadaZ80("la interrupcion no acaba (pc %04X)" % self.pc)

    def arranca(self):
        self.arranca_cartucho(0x400B)


# fila 8 del teclado (SNSMAT, b7:437A-439B): bit 0 espacio (disparo), 4 izquierda, 5 arriba, 6 abajo, 7 derecha
TECLA = {"espacio": 0, "izq": 4, "arriba": 5, "abajo": 6, "der": 7}


def juega(g, guion):
    """guion: [(cuadros, [teclas])]: cada tramo, esas teclas pulsadas durante esos cuadros."""
    for n, teclas in guion:
        v = 0xFF
        for t in teclas:
            v &= ~(1 << TECLA[t])
        g.teclas[8] = v
        g.cuadros(n)
    g.teclas[8] = 0xFF


def tecla_de(g, ch):
    """(fila, bit) del teclado para la letra ch, por la tabla del propio juego (b1:B581, 9 filas de 8: la fila t de
    la tabla es la fila 8 - t de SNSMAT y la posicion p el bit 7 - p; b1:B549-B57F)."""
    t = g.rom[1 * 0x4000 + 0x3581:1 * 0x4000 + 0x3581 + 72]
    i = t.index(ord(ch))
    return 8 - i // 8, 7 - i % 8


def teclea(g, texto, pulsada=4, suelta=4):
    """Escribe el texto con el teclado: cada letra pulsada `pulsada` cuadros y suelta `suelta`."""
    for ch in texto:
        fila, bit = tecla_de(g, ch)
        g.teclas[fila] = 0xFF & ~(1 << bit)
        g.cuadros(pulsada)
        g.teclas.pop(fila, None)
        g.cuadros(suelta)


def cobertura(n, salida=None, guion=None):
    import time
    t0 = time.time()
    g = Golv()
    g.arranca()
    g.cuadros(n)
    if guion:
        juega(g, guion)
    print("%.0f s" % (time.time() - t0))
    ej = sorted({g.banco16(k) for k in g.ejecutado if k[0] is not None}, key=lambda k: (k[0], k[1]))
    le = sorted({g.banco16(k) for k in g.leido}, key=lambda k: (k[0], k[1]))
    por = {}
    for b, pc in ej:
        por[b] = por.get(b, 0) + 1
    print("cuadros %d, pc %04X; instrucciones distintas por banco: %s" % (g.cuadro, g.pc, por))
    if salida:
        json.dump(dict(ejecutado=ej, leido=le), open(salida, "w"))
    return g


if __name__ == "__main__":
    if len(sys.argv) > 2 and sys.argv[1] == "cobertura":
        cobertura(int(sys.argv[2]), sys.argv[3] if len(sys.argv) > 3 else None)
    elif len(sys.argv) > 2 and sys.argv[1] == "partida":
        # pulsa espacio para empezar y anda: arriba, derecha, abajo, izquierda, disparando a ratos
        paseo = []
        for d in ("arriba", "der", "abajo", "izq") * 4:
            paseo += [(60, [d]), (10, [d, "espacio"])]
        cobertura(int(sys.argv[2]), sys.argv[3] if len(sys.argv) > 3 else None,
                  [(5, ["espacio"]), (200, []), (5, ["espacio"]), (200, [])] + paseo)
    else:
        sys.exit(__doc__)
