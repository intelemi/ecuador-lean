#!/usr/bin/env python3
"""Pruebas unitarias del manifiesto oficial unificado (`fuentes/manifiesto_oficial.json`)
y del verificador independiente de fuentes oficiales (`scripts/verificar_fuentes_oficiales.py`).
"""
from __future__ import annotations

import ast
import base64
import hashlib
import http.server
import json
import pathlib
import socketserver
import subprocess
import sys
import tempfile
import threading
import unittest

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))

import generar_manifiesto_oficial as gmo  # noqa: E402
import verificar_fuentes_oficiales as vfo  # noqa: E402


class TestManifiestoYVerificadorOficial(unittest.TestCase):
    def test_cero_assert_en_scripts_nuevos(self):
        for rel in (
            "scripts/generar_manifiesto_oficial.py",
            "scripts/verificar_fuentes_oficiales.py",
            "scripts/test_verificador_fuentes.py",
        ):
            tree = ast.parse((ROOT / rel).read_text(encoding="utf-8"), filename=rel)
            asserts = [n.lineno for n in ast.walk(tree) if isinstance(n, ast.Assert)]
            self.assertEqual(asserts, [], f"ast.Assert prohibido en {rel}: {asserts}")

    def test_manifiesto_oficial_completo_determinista_y_limpio(self):
        man = gmo.construir_manifiesto_oficial(ROOT)
        r = man["resumen"]
        self.assertEqual(r["fuentes_auditoria_ro_total"], 52)
        self.assertEqual(r["facsimiles_primarios_catalogo"], 94)
        self.assertEqual(r["sentencias_corte_constitucional"], 41)
        self.assertEqual(r["hallazgos_verificados_oficiales"], 64)
        self.assertEqual(r["hallazgos_pendientes_cotejo_primario"], 123)
        self.assertEqual(r["total_hallazgos_auditados"], 187)

        disk = (ROOT / "fuentes" / "manifiesto_oficial.json").read_text(encoding="utf-8")
        expected = json.dumps(man, ensure_ascii=False, indent=2) + "\n"
        self.assertEqual(disk, expected)

        pat = vfo.cargar_patron_comercial(ROOT)
        self.assertIsNone(pat.search(disk))
        tercero_lit = base64.b64decode("YmFsdGE=").decode("ascii")
        self.assertNotIn(tercero_lit, disk.lower())
        self.assertNotIn("copia de un tercero", disk.lower())

    def test_shingles_y_mirror_url(self):
        txt = "Artículo 157. Duración máxima del contrato de aprendizaje artesanal en el Ecuador."
        self.assertEqual(vfo.calcular_score_verbatim(txt, "Encabezado oficial " + txt + " pie."), 1.0)
        self.assertLess(vfo.calcular_score_verbatim(txt, "Texto completamente distinto sin coincidencia alguna."), 0.2)

        sha = "a" * 64
        self.assertEqual(vfo.DEFAULT_MIRROR_URL, "https://fuentes.intelemi.com/leyes-ec")
        self.assertEqual(
            vfo.construir_url_mirror(vfo.DEFAULT_MIRROR_URL + "/", sha),
            f"https://fuentes.intelemi.com/leyes-ec/sha256/{sha}.pdf",
        )

    def test_pdf_local_y_rechazo_marca_comercial(self):
        # Construir un texto simulado con parcheo de extraer_texto_pdf para probar la lógica sin binarios sintéticos
        orig_extract = vfo.extraer_texto_pdf
        orig_sha = vfo.calcular_sha256_archivo
        u = vfo.cargar_unidad_normativa("codigo-del-trabajo:art-157", ROOT)
        u2 = vfo.cargar_unidad_normativa("codigo-del-trabajo:art-168", ROOT)
        marca = base64.b64decode("ZmlkZWx3ZWI=").decode("ascii")

        with tempfile.TemporaryDirectory(prefix="leyes-ec-vfo-") as td:
            dummy = pathlib.Path(td) / "facsimil.pdf"
            dummy.write_bytes(b"%PDF-1.4\n%simulado\n")
            try:
                vfo.extraer_texto_pdf = lambda _p: u["texto"] + "\n" + u2["texto"]
                ok = vfo.verificar_pdf_contra_hallazgo_local(dummy, "R03", root=ROOT)
                self.assertTrue(ok["verificado_ok"])
                self.assertTrue(ok["sin_marca_comercial"])
                self.assertTrue(all(a["score_shingles"] >= 0.99 for a in ok["articulos"]))

                # Inyectar marca comercial -> debe ser rechazado
                vfo.extraer_texto_pdf = lambda _p: u["texto"] + "\n" + u2["texto"] + f"\nCortesía de {marca}\n"
                bad = vfo.verificar_pdf_contra_hallazgo_local(dummy, "R03", root=ROOT)
                self.assertFalse(bad["verificado_ok"])
                self.assertFalse(bad["sin_marca_comercial"])
            finally:
                vfo.extraer_texto_pdf = orig_extract
                vfo.calcular_sha256_archivo = orig_sha

    def test_mirror_http_local_y_sha256(self):
        # Levanta un servidor HTTP local sirviendo /sha256/<sha>.pdf para probar --mirror-url end-to-end
        h = vfo.obtener_hallazgo("CC01", ROOT)
        f = h["fuentes_oficiales"][0]
        sha_esp = f["sha256_fuente_oficial"]
        u = vfo.cargar_unidad_normativa(f["articulo"], ROOT)

        payload = b"%PDF-1.4\n%mirror-test\n"
        sha_payload = hashlib.sha256(payload).hexdigest()

        with tempfile.TemporaryDirectory(prefix="leyes-ec-mirror-") as td:
            mirror_root = pathlib.Path(td) / "mirror"
            (mirror_root / "sha256").mkdir(parents=True, exist_ok=True)
            (mirror_root / "sha256" / f"{sha_esp}.pdf").write_bytes(payload)
            cache_dir = pathlib.Path(td) / "cache"

            class QuietHandler(http.server.SimpleHTTPRequestHandler):
                def __init__(self, *args, **kwargs):
                    super().__init__(*args, directory=str(mirror_root), **kwargs)

                def log_message(self, format, *args):
                    return

            server = socketserver.TCPServer(("127.0.0.1", 0), QuietHandler)
            port = server.server_address[1]
            t = threading.Thread(target=server.serve_forever, daemon=True)
            t.start()

            orig_extract = vfo.extraer_texto_pdf
            try:
                vfo.extraer_texto_pdf = lambda _p: u["texto"]
                # Como el payload sintético no coincide con sha_esp, debe fallar verificación SHA-256
                res = vfo.verificar_hallazgo_desde_fuente(
                    "CC01",
                    fuente="mirror",
                    mirror_url=f"http://127.0.0.1:{port}",
                    cache_dir=cache_dir,
                    root=ROOT,
                )
                self.assertFalse(res["verificado_ok"])
                self.assertEqual(res["modo"], "mirror")
                self.assertEqual(res["articulos"][0]["sha256_real"], sha_payload)
                self.assertFalse(res["articulos"][0]["sha256_ok"])
                self.assertTrue((cache_dir / "sha256" / f"{sha_esp}.pdf").exists())
            finally:
                vfo.extraer_texto_pdf = orig_extract
                server.shutdown()
                server.server_close()


if __name__ == "__main__":
    unittest.main()
