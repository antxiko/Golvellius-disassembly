"""El reparto de bancos (tools/cartucho.py) y el trazado de cartucho entero (tools/bancos.py), medidos en la ROM."""
import json
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
ROM = os.path.join(RAIZ, "golvellius.rom")
FALTA = ("falta golvellius.rom en la raiz del repo: los 131.072 bytes de Golvellius (Compile, 1987), "
         "sha256 73bb01cabd605679fb4d209f0b1f33d3b1568d1370482e77572f8a1d430936a3. No se distribuye.")


def hay_rom():
    if not os.path.exists(ROM):
        raise AssertionError(FALTA)


class ElMapper(unittest.TestCase):
    def setUp(self):
        hay_rom()
        self.d = open(ROM, "rb").read()

    def escrituras(self, reg):
        """Cada `ld (reg),a` de la ROM: [(banco, offset en el banco)]."""
        out = []
        for i in range(len(self.d) - 2):
            if self.d[i] == 0x32 and (self.d[i + 1] | self.d[i + 2] << 8) == reg:
                out.append((i // 0x4000, i % 0x4000))
        return out

    def test_el_banco_7_se_pone_una_sola_vez(self):
        # la unica escritura a 0x6000 es la del arranque (b0:402C), y pone el 7
        self.assertEqual(self.escrituras(0x6000), [(0, 0x2C)])
        self.assertEqual(self.d[0x2A:0x2C], bytes([0x3E, 0x07]))

    def test_la_cabecera_del_banco_7_entra_en_0x40B8(self):
        b7 = self.d[7 * 0x4000:]
        self.assertEqual(b7[:2], b"AB")
        self.assertEqual(b7[2] | b7[3] << 8, 0x40B8)

    def test_cada_escritura_a_0x7000_apunta_su_copia_en_0xE041(self):
        # las que cambian de banco escriben tambien la copia en RAM (salvo la del arranque, b0:4024)
        for b, o in self.escrituras(0x7000):
            if (b, o) == (0, 0x24):
                continue
            cerca = self.d[b * 0x4000 + o - 4:b * 0x4000 + o + 7]
            self.assertIn(bytes([0x32, 0x41, 0xE0]), cerca, "b%d:%04X" % (b, o))


class ElTrampolin(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        hay_rom()
        import bancos as B
        cls.B = B
        cls.d, cls.ts, cls.extra, cls.datos = B.todo()

    def test_destino_lee_la_tabla_del_banco(self):
        # A = 0x22: banco 1, funcion 2 -> la palabra de b1:8004
        b1 = self.B.banco(self.d, 1)
        self.assertEqual(self.B.destino(self.d, 0x22), (1, b1[4] | b1[5] << 8))

    def test_toda_llamada_resuelta_cae_en_codigo(self):
        for b in range(8):
            for pc, n, (bd, a) in self.B.llamadas(self.d, b, self.ts[b]):
                if 0x8000 <= a < 0xC000 or bd == 7:
                    self.assertIn(a, self.ts[bd].starts, "b%d:%04X A=%02X" % (b, pc, n))

    def test_la_tabla_de_objetos_acaba_en_el_relleno(self):
        ws = self.B.tabla(self.d, 7, 0x7F03)
        self.assertEqual(len(ws), 109)
        fin = 0x7F03 + 2 * len(ws) - 0x4000
        b7 = self.B.banco(self.d, 7)
        self.assertEqual(b7[fin:fin + 2], b"\xff\xff")

    def test_los_tipos_20_27_van_al_banco_5(self):
        ws = self.B.tabla(self.d, 7, 0x7F03)
        for t in range(0x20, 0x28):
            self.assertEqual(ws[t], 0x5E96)
            self.assertEqual(self.B.destino(self.d, (t + 0x8C) & 0xFF)[0], 5)

    def test_ningun_salto_ciego_sin_explicar(self):
        import cartucho as C
        tablas = {(b, pc) for b, pc, a, n in C.TABLAS}
        for b in range(8):
            for pc, t, a, ds in self.B.tablas(self.d, b, self.ts[b]):
                tablas.add((b, pc - 0))
            for pc, k in self.ts[b].blind:
                explicado = (b, pc) in tablas or (b, pc) in C.CIEGOS_SIN_DESTINO
                self.assertTrue(explicado, "b%d:%04X %s" % (b, pc, k))


class LaPartida(unittest.TestCase):
    """El juego corriendo en tools/golv_run.py: llega al titulo y lo ejecutado es codigo del trazado."""

    @classmethod
    def setUpClass(cls):
        hay_rom()
        import golv_run as G
        cls.g = G.Golv()
        cls.g.arranca()
        cls.g.cuadros(300)
        G.juega(cls.g, [(5, ["espacio"]), (150, []), (5, ["espacio"]), (150, []), (60, ["arriba"])])

    def test_pantalla_en_screen_2(self):
        import tms
        self.assertEqual(tms.modo(self.g.vdp.regs), "G2")

    def test_la_interrupcion_corre(self):
        # el contador de cuadros de la interrupcion (b7:525F `inc (0xE002)`) lo pone a 0 el bucle (b7:42B6)
        self.assertIn(self.g.pc, range(0x42B6, 0x42C2))

    def test_lo_ejecutado_esta_en_el_trazado(self):
        import golv_run as G
        fuera = []
        for k in self.g.ejecutado:
            b, pc = G.Golv.banco16(k)
            if b is None:
                continue
            if b == 0 and 0x400B <= pc < 0x4034:
                continue                    # el arranque, en su copia de 0x800B
            with open(os.path.join(RAIZ, "work", "b%d.trace.json" % b)) as f:
                t = json.load(f)
            if not any(kk == "c" and a <= pc < z for kk, a, z in t["blocks"]):
                fuera.append("b%d:%04X" % (b, pc))
        self.assertEqual(fuera, [])


if __name__ == "__main__":
    unittest.main()
