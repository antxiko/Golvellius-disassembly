"""La musica (tools/musica.py): el motor del banco 1 ejecutado. El cotejo con openMSX (tools/lanza_psg.ps1 +
tools/coteja_psg.py, guardado en tests/datos/cotejo_psg.txt) dio las escrituras al PSG identicas en todos los
cuadros de las 35 piezas; aqui se comprueba lo que no necesita openMSX."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))


class LaMusica(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import musica as M
        cls.M = M
        cls.g = M.maquina()

    def test_el_titulo_vuelve_al_principio(self):
        # la pieza 0x04 (la del titulo, b7:449D) se repite entera: a los 2016 cuadros el motor vuelve al estado
        # del cuadro 0 (medido con musica.py mide)
        cuadros, vuelta, parado = self.M.toca(self.g, 0x04)
        self.assertEqual(vuelta, 0)
        self.assertFalse(parado)
        self.assertEqual(len(cuadros), 2016)

    def test_un_efecto_acaba(self):
        cuadros, vuelta, parado = self.M.toca(self.g, 0x2E)
        self.assertTrue(parado)
        self.assertLess(len(cuadros), 30)

    def test_cada_cuadro_escribe_los_11_registros(self):
        cuadros, _, _ = self.M.toca(self.g, 0x02, maximo=50, corta=False)
        for c in cuadros:
            self.assertEqual([r for r, _ in c], list(range(11)))

    def test_el_cotejo_guardado_es_identico(self):
        lineas = open(os.path.join(RAIZ, "tests", "datos", "cotejo_psg.txt")).read().splitlines()
        self.assertEqual(len(lineas), 35)
        for ln in lineas:
            p = ln.split()
            self.assertIn("IGUAL", ln)
            self.assertEqual(p[1], p[-1], ln)    # escrituras identicas en todos los cuadros


if __name__ == "__main__":
    unittest.main()
