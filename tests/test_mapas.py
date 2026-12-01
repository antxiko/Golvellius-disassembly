"""Los mapas desde la ROM (tools/mapa.py, tools/cuevas.py) son los que montan las rutinas del propio juego, ejecutadas
en tools/golv_run.py (tools/coteja_mapas.py; `coteja_mapas.py todo` hace las 144 pantallas y las 11 cuevas)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))


class LosMapas(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import bancos as B
        import coteja_mapas as K
        cls.K = K
        cls.d = B.rom()
        cls.g = K.maquina()

    def test_el_mundo(self):
        mal, vram_mal = self.K.mundo(self.g, self.d, range(0, 0x90, 7))
        self.assertEqual(mal, [])
        self.assertFalse(vram_mal)

    def test_una_cueva_vertical(self):
        bien, mal = self.K.cueva_vertical(self.g, self.d, 1)
        self.assertEqual(mal, 0)
        self.assertGreater(bien, 200)

    def test_una_cueva_de_lado(self):
        bien, mal = self.K.cueva_lado(self.g, self.d, 5)
        self.assertEqual(mal, 0)
        self.assertGreater(bien, 400)

    def test_las_pantallas_acaban_donde_empieza_el_relleno(self):
        import mapa as M
        import bancos as B
        m = B.banco(self.d, 2)
        p = M.punteros(self.d)
        fin = p[-1] + m[p[-1] - 1]
        self.assertEqual(0x8000 + fin, 0xBB1A)
        self.assertEqual(set(m[fin:]), {0xFF})


if __name__ == "__main__":
    unittest.main()
