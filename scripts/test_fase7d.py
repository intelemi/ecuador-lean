#!/usr/bin/env python3
"""
Pruebas unitarias Python (-O) para Fase 7D:
Peldaño 4 100 % (274/274 leyes ordinarias, 0 pendiente_granular) + Ordenanzas GADs +
Normativa Secundaria + R2 ecuador-lean/ + Cierre L4 (0 deuda P1-P4) + Benchmark 344 casos + Z3.

Cumple estrictamente 0 `ast.Assert` (seguro bajo `python3 -O`).
"""
from __future__ import annotations

import ast
import json
import pathlib
import re
import sys
import unittest
import z3

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))

import auditar_fase7d_z3 as a7d  # noqa: E402
import generar_pruebas_fase7d as gp7d  # noqa: E402
import generar_registro_fuentes as grf  # noqa: E402

HTML_RE = re.compile(r"</?[a-z][a-z0-9]*(?:\s[^<>]*)?>", re.I)
EXT_RE = grf.cargar_patron_comercial(ROOT)
_H_LIN = "/" + "home" + "/"
_H_MAC = "/" + "Users" + "/"
ABS_HOME_RE = re.compile(r"(?:" + _H_LIN + r"[A-Za-z0-9._-]+/|" + _H_MAC + r"[A-Za-z0-9._-]+/|C:\\[A-Za-z])")


class _StubUnknownSolver:
    def check(self):
        return z3.unknown

    def reason_unknown(self) -> str:
        return "timeout-simulado-fase7d"


class TestFase7D(unittest.TestCase):
    def test_cero_assert_en_scripts_fase7d(self):
        for rel in (
            "scripts/auditar_fase7d_z3.py",
            "scripts/auditar_2148_l4.py",
            "scripts/generar_pruebas_fase7d.py",
            "scripts/test_fase7d.py",
        ):
            p = ROOT / rel
            self.assertTrue(p.exists(), f"Falta {rel}")
            tree = ast.parse(p.read_text(encoding="utf-8"), filename=rel)
            asserts = [n.lineno for n in ast.walk(tree) if isinstance(n, ast.Assert)]
            self.assertEqual(asserts, [], f"ast.Assert prohibido en {rel}: {asserts}")
        exp = ROOT / "scripts" / "exportar_monorepo_opensource.py"
        if exp.exists():
            tree = ast.parse(exp.read_text(encoding="utf-8"), filename=str(exp))
            asserts = [n.lineno for n in ast.walk(tree) if isinstance(n, ast.Assert)]
            self.assertEqual(asserts, [], f"ast.Assert prohibido en exportar_monorepo_opensource.py: {asserts}")

    def test_z3_unknown_falla_explicitamente(self):
        with self.assertRaisesRegex(RuntimeError, r"Z3 devolvió unknown.*timeout-simulado-fase7d"):
            a7d.check_solver(_StubUnknownSolver(), "stub-7d")

    def test_inventario_peldano4_100_y_cero_pendiente(self):
        inv = json.loads((ROOT / "lean" / "resultados" / "fase7d-inventario-peldano4.json").read_text(encoding="utf-8"))
        self.assertEqual(inv["peldano4_esperadas"], 274)
        self.assertEqual(inv["peldano4_formalizadas"], 274)
        self.assertEqual(inv["peldano4_pendientes"], 0)
        self.assertEqual(inv["unidades_peldano4_total"], 11659)
        tiers = inv["desglose_por_tier"]
        self.assertEqual(tiers["artesanal-neon-nucleos-p4"]["leyes"], 10)
        self.assertEqual(tiers["autoformalizado-hydrogen-auditado-nivel-a-granular"]["bloques_submodulos"], 65)
        self.assertEqual(tiers["autoformalizado-hydrogen-auditado-nivel-b"]["leyes"], 264)
        self.assertEqual(tiers["pendiente_granular_unidades"], 0)
        self.assertEqual(tiers["pendiente_leyes"], 0)

    def test_auditoria_l4_cero_deuda_peldanos_1_a_4(self):
        l4 = json.loads((ROOT / "lean" / "resultados" / "auditoria-2148-l4.json").read_text(encoding="utf-8"))
        desp = l4["resumen_despues_fase7b"]
        self.assertEqual(desp["deuda_tecnica_pendiente_peldano3_nivel_a_granular"], 0)
        self.assertEqual(desp["deuda_tecnica_pendiente_peldano4_fase7d"], 0)
        self.assertEqual(desp["deuda_tecnica_restante_en_peldanos_1_2_3_4"], 0)
        self.assertEqual(desp["deuda_tecnica_resuelta_total_7a_7b_7d"], 1925)
        self.assertEqual(desp["abstenciones_legitimas_preservadas"], 223)
        self.assertEqual(desp["articulos_solo_l4_despues_7d"], 223)

    def test_benchmark_semantica_cero_deuda_p1_p4(self):
        bm = json.loads((ROOT / "lean" / "resultados" / "benchmark-semantica-ec.json").read_text(encoding="utf-8"))
        m = bm["metricas_separadas"]
        self.assertEqual(bm["estado"], "VERDE")
        self.assertGreaterEqual(bm["total_casos"], 344)
        self.assertEqual(m["exactitud_pct"], 100.0)
        self.assertEqual(m["cobertura_con_abstenciones_justificadas_pct"], 100.0)
        self.assertEqual(m["deuda_tecnica_peldano4"], 0)
        self.assertEqual(m["deuda_tecnica_peldanos_1_2_3_4"], 0)
        self.assertEqual(m["errores_definitivos"], 0)

    def test_z3_fase7d_sin_duplicados_y_r2_ecuador_lean(self):
        z3d = a7d.run_audit(verificar=True)
        self.assertEqual(z3d["hallazgos_previos_deduplicados"], 201)
        self.assertEqual(z3d["hallazgos_nuevos_total"], 1)
        self.assertEqual(z3d["hallazgos_acumulados_repositorio"], 202)
        self.assertEqual(z3d["duplicados_detectados"], 0)
        self.assertEqual(z3d["falsos_positivos"], 0)

        # Verifica que el deduplicador rechaza hallazgos intra-ley previos y descartes históricos
        prior_ids, prior_pairs, discard_pairs = a7d.load_prior_201_ids_and_pairs()
        with self.assertRaisesRegex(RuntimeError, r"Par normativo duplicado"):
            a7d.validate_no_duplicates_or_discards(
                [{"id": "TEST_DUP", "norma_a": "codigo-del-trabajo", "articulo_a": "art-157",
                  "norma_b": "codigo-del-trabajo", "articulo_b": "art-168"}],
                prior_ids, prior_pairs, discard_pairs,
            )
        with self.assertRaisesRegex(RuntimeError, r"descartado en auditoría histórica"):
            a7d.validate_no_duplicates_or_discards(
                [{"id": "TEST_DESC1", "norma_a": "ley-de-seguridad-social", "articulo_a": "art-201",
                  "norma_b": "ley-de-seguridad-social", "articulo_b": "art-229"}],
                prior_ids, prior_pairs, discard_pairs,
            )
        with self.assertRaisesRegex(RuntimeError, r"descartado en auditoría histórica"):
            a7d.validate_no_duplicates_or_discards(
                [{"id": "TEST_DESC2", "norma_a": "codigo-civil", "articulo_a": "art-21",
                  "norma_b": "codigo-de-la-ninez-y-adolescencia", "articulo_b": "art-4"}],
                prior_ids, prior_pairs, discard_pairs,
            )

        man = json.loads((ROOT / "fuentes" / "manifiesto_oficial.json").read_text(encoding="utf-8"))
        self.assertEqual(man["mirror_url_default"], "https://fuentes.intelemi.com/leyes-ec")
        self.assertEqual(man["mirror_url_ecuador_lean"], "https://fuentes.intelemi.com/ecuador-lean")
        self.assertGreaterEqual(len(man.get("fuentes_fase7d_gads_secundaria", [])), 8)

    def test_higiene_cero_sorry_axiom_comercial_html(self):
        f7d_dir = ROOT / "lean" / "LeyesEc" / "Fase7D"
        lean_files = sorted(f7d_dir.rglob("*.lean")) + [ROOT / "lean" / "LeyesEc" / "Fase7D.lean"]
        self.assertGreaterEqual(len(lean_files), 340)
        for p in lean_files:
            txt = p.read_text(encoding="utf-8")
            clean = gp7d.strip_lean_comments(txt)
            self.assertNotRegex(clean, r"(?m)\bsorry\b|\badmit\b|\bnative_decide\b|^\s*axiom\b", f"Prohibido en {p}")
            self.assertIsNone(EXT_RE.search(txt), f"Marca comercial en {p}")
            self.assertIsNone(ABS_HOME_RE.search(txt), f"Ruta absoluta en {p}")

        inf = (ROOT / "informes" / "fase7d-peldano4-gads-v010.md").read_text(encoding="utf-8")
        self.assertIsNone(HTML_RE.search(inf), "HTML prohibido en informe Fase 7D")
        self.assertIsNone(EXT_RE.search(inf), "Marca comercial en informe Fase 7D")


if __name__ == "__main__":
    unittest.main()
