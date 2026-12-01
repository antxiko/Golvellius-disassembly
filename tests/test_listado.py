"""El listado de los 8 bancos: cada byte explicado, al menos un 40 % de las instrucciones comentadas y ninguna rutina
por debajo del 10 %."""
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))


def densidad(b):
    r = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"),
                        os.path.join(RAIZ, "src", "golvellius_b%d.asm" % b)], capture_output=True, text=True)
    m = re.search(r"en total: (\d+) instrucciones, (\d+) comentarios", r.stdout)
    return int(m.group(1)), int(m.group(2))


class ElListado(unittest.TestCase):
    def test_cada_byte_explicado(self):
        import presupuesto as P
        for b in range(8):
            self.assertEqual(P.huecos(b), [], "b%d" % b)

    def test_cuarenta_por_ciento(self):
        for b in range(8):
            n, c = densidad(b)
            self.assertGreaterEqual(c * 100, 40 * n, "b%d: %d de %d" % (b, c, n))

    def test_ninguna_rutina_floja(self):
        import flojas as F
        for b in range(8):
            flojas = [nom for nom, cu in F.rutinas(b)
                      if len(cu) >= 6 and sum(1 for _, _, x in cu if x) * 10 < len(cu)]
            self.assertEqual(flojas, [], "b%d" % b)

    def test_los_sin_uso_estan_sembrados_y_explicados(self):
        # cada SIN USO de los .entries va con su porque
        for b in range(8):
            ruta = os.path.join(RAIZ, "src", "b%d.entries" % b)
            if not os.path.exists(ruta):
                continue
            for ln in open(ruta, encoding="utf-8"):
                if "SIN USO" in ln:
                    self.assertIn("nadie apunta", ln, ln)


if __name__ == "__main__":
    unittest.main()
