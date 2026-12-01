"""La web (docs/): las cifras de la portada son las medidas, cada pagina tiene su pareja, lo enlazado existe, no hay
nombres de otros juegos de la serie, y lo que cuenta Secretos lo dice la ROM."""
import json
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DOCS = os.path.join(RAIZ, "docs")
sys.path.insert(0, os.path.join(RAIZ, "tools"))


def paginas():
    out = []
    for base, sub in ((DOCS, ""), (os.path.join(DOCS, "es"), "es")):
        for f in sorted(os.listdir(base)):
            if f.endswith(".md"):
                out.append(os.path.join(base, f))
    return out


class LaWeb(unittest.TestCase):
    def test_las_cifras_son_las_medidas(self):
        import contenido_web as W
        code = data = 0
        for b in range(8):
            with open(os.path.join(RAIZ, "work", "b%d.trace.json" % b)) as f:
                t = json.load(f)
            for k, a, z in t["blocks"]:
                if k == "c":
                    code += z - a
                else:
                    data += z - a
        self.assertEqual((W.CODIGO, W.DATOS), (code, data))
        self.assertEqual(code + data, 131072)
        ins = com = rut = 0
        for b in range(8):
            ruta = os.path.join(RAIZ, "src", "golvellius_b%d.asm" % b)
            rut += sum(1 for ln in open(ruta, encoding="utf-8") if re.match(r"^[A-Za-z_]\w*:", ln))
            r = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), ruta],
                               capture_output=True, text=True).stdout
            m = re.search(r"en total: (\d+) instrucciones, (\d+) comentarios", r)
            ins += int(m.group(1))
            com += int(m.group(2))
        self.assertEqual((W.RUTINAS, W.INSTRUCCIONES, W.COMENTARIOS), (rut, ins, com))

    def test_cada_pagina_tiene_pareja(self):
        import contenido_web as W
        for bloque in W.PAGINAS:
            for en, es, *_ in bloque:
                self.assertTrue(os.path.exists(os.path.join(DOCS, en.replace(".html", ".md"))), en)
                self.assertTrue(os.path.exists(os.path.join(DOCS, "es", es.replace(".html", ".md"))), es)

    def test_lo_enlazado_existe(self):
        for ruta in paginas():
            texto = open(ruta, encoding="utf-8").read()
            for m in re.finditer(r"\]\(([^)#]+\.(?:png|gif|mp3))\)", texto):
                destino = os.path.normpath(os.path.join(os.path.dirname(ruta), m.group(1)))
                self.assertTrue(os.path.exists(destino), "%s -> %s" % (ruta, m.group(1)))

    def test_sin_nombres_de_otros_juegos(self):
        prohibidos = ("Konami", "Quarth", "Elevator", "Snatcher", "Taito", "consola", "console")
        for ruta in paginas() + [os.path.join(RAIZ, f) for f in ("README.md", "README.es.md", "AVISO-LEGAL.md",
                                                                "LEGAL-NOTICE.md")]:
            texto = open(ruta, encoding="utf-8").read()
            for p in prohibidos:
                self.assertNotIn(p, texto, "%s: %s" % (ruta, p))

    def test_lo_que_dice_secretos(self):
        import bancos as B
        d = B.rom()
        m4 = B.banco(d, 4)
        # la pantalla de salida (b4:B7D5 ld hl,0x0B0A: columna 10, fila 11) es la 0x8E y su entrada lleva a la
        # prueba de sonido
        self.assertEqual(m4[0xB7D5 - 0x8000], 0x21)
        self.assertEqual(m4[0xB7D7 - 0x8000] * 12 + m4[0xB7D6 - 0x8000], 0x8E)
        r = m4[0x8C68 - 0x8000 + 6 * 0x8E:0x8C68 - 0x8000 + 6 * 0x8E + 6]
        self.assertEqual(r[0], 7)
        self.assertEqual(B.tabla(d, 4, 0x9293)[r[2]], 0x9646)
        self.assertEqual(list(m4[0x9676 - 0x8000:0x967C - 0x8000]), [1, 7, 1, 7, 1, 7])
        # las diez palabras
        palabras = [bytes(m4[0x9AC1 - 0x8000 + 8 * k:0x9AC9 - 0x8000 + 8 * k]).decode().strip() for k in range(10)]
        self.assertEqual(palabras, ["KELESIS", "JEMINI", "MOO", "WAO", "LUNARIAN", "HOMME", "MIYAMOTO", "JANUS",
                                    "YORIKI", "PAC"])
        texto = open(os.path.join(DOCS, "es", "SECRETOS.md"), encoding="utf-8").read()
        for p in palabras:
            self.assertIn(p, texto)


if __name__ == "__main__":
    unittest.main()
