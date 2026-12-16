#!/usr/bin/env python3
"""
Pruebas unitarias de Fase 7B (Peldaño 2 2A-2E + Peldaño 3 Híbrido 145/145 +
CC Moduladas + Auditoría 2.148 L4 + Benchmark Semántico ~312 casos + Z3 Inter-Peldaño).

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

import auditar_fase7b_z3 as a7b  # noqa: E402
import generar_pruebas_fase7b as gp7b  # noqa: E402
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
        return "timeout-simulado-fase7b"


class TestFase7B(unittest.TestCase):
    def test_cero_assert_en_scripts_fase7b(self):
        scripts = [
            "scripts/verificar_mutaciones_ley.py",
            "scripts/auditar_2148_l4.py",
            "scripts/generar_benchmark_semantica.py",
            "scripts/evaluar_benchmark_semantica.py",
            "scripts/auditar_fase7b_z3.py",
            "scripts/auditar_fase7bbis_z3.py",
            "scripts/generar_pruebas_fase7b.py",
            "scripts/test_fase7b.py",
        ]
        for rel in scripts:
            p = ROOT / rel
            self.assertTrue(p.exists(), f"Falta script {rel}")
            tree = ast.parse(p.read_text(encoding="utf-8"), filename=rel)
            asserts = [n.lineno for n in ast.walk(tree) if isinstance(n, ast.Assert)]
            self.assertEqual(asserts, [], f"ast.Assert prohibido en {rel}: líneas {asserts}")

    def test_z3_unknown_falla_explicitamente(self):
        with self.assertRaisesRegex(RuntimeError, r"Z3 devolvió unknown.*timeout-simulado-fase7b"):
            a7b.check_solver(_StubUnknownSolver(), "prueba-stub-7b")

    def test_higiene_cero_sorry_axiom_comercial_html(self):
        f7b_dir = ROOT / "lean" / "LeyesEc" / "Fase7B"
        lean_files = sorted(f7b_dir.rglob("*.lean")) + [ROOT / "lean" / "LeyesEc" / "Fase7B.lean"]
        self.assertGreater(len(lean_files), 140, "Faltan módulos Fase 7B")
        for p in lean_files:
            txt = p.read_text(encoding="utf-8")
            clean = gp7b.strip_lean_comments(txt)
            self.assertNotRegex(clean, r"(?m)\bsorry\b|\badmit\b|\bnative_decide\b|^\s*axiom\b", f"Prohibido en {p}")
            self.assertIsNone(EXT_RE.search(txt), f"Marca comercial en {p}")
            self.assertIsNone(ABS_HOME_RE.search(txt), f"Ruta absoluta en {p}")

        inf = (ROOT / "informes" / "fase7b-peldanos-2-3-hibrido.md").read_text(encoding="utf-8")
        self.assertIsNone(HTML_RE.search(inf), "HTML prohibido en informe Fase 7B")
        self.assertIsNone(EXT_RE.search(inf), "Marca comercial en informe Fase 7B")

    def test_inventario_peldano3_completo_y_tiers_separados(self):
        inv = json.loads((ROOT / "lean" / "resultados" / "fase7b-inventario-peldano3.json").read_text(encoding="utf-8"))
        self.assertEqual(inv["peldano3_esperadas"], 145)
        self.assertEqual(inv["peldano3_formalizadas"], 145)
        self.assertEqual(inv["peldano3_pendientes"], 0)
        tiers = inv["desglose_por_tier"]
        self.assertEqual(tiers["artesanal-neon"]["leyes"], 20)
        self.assertEqual(tiers["artesanal-neon"]["unidades_clasificadas"], 897)
        self.assertEqual(tiers["autoformalizado-hydrogen-auditado-nivel-a-granular"]["bloques_submodulos"], 70)
        self.assertEqual(tiers["autoformalizado-hydrogen-auditado-nivel-a-granular"]["unidades_clasificadas"], 6993)
        self.assertEqual(tiers["autoformalizado-hydrogen-auditado"]["leyes"], 125)
        self.assertEqual(tiers["pendiente_granular_unidades_nivel_a"], 0)
        self.assertEqual(tiers["pendiente"], 0)
        na_bloques = sorted((ROOT / "lean" / "LeyesEc" / "Fase7B" / "NivelA").glob("*/Bloque*.lean"))
        self.assertEqual(len(na_bloques), 70)
        ax_txt = (ROOT / "lean" / "pruebas" / "fase7b-axiomas.lean").read_text(encoding="utf-8")
        for bp in na_bloques:
            mod_prefix = f"LeyesEc.Fase7B.NivelA.{bp.parent.name}.{bp.stem}."
            self.assertIn(f"#print axioms {mod_prefix}cobertura_bloque_100", ax_txt)

    def test_peldano2_tratados_y_capa2e_separados(self):
        p2 = json.loads((ROOT / "fuentes" / "peldano2_tratados.json").read_text(encoding="utf-8"))
        self.assertEqual(len(p2["tratados"]), 26)
        self.assertEqual(len(p2["capa_interpretativa_2E"]), 6)
        ids_trat = {t["id"] for t in p2["tratados"]}
        for acto in p2["capa_interpretativa_2E"]:
            self.assertFalse(acto["es_tratado_peldano_2"])
            self.assertIn(acto["tratado_interpretado"], ids_trat)

    def test_auditoria_2148_l4_consistente(self):
        aud = json.loads((ROOT / "lean" / "resultados" / "auditoria-2148-l4.json").read_text(encoding="utf-8"))
        antes = aud["resumen_antes_fase7b"]["por_categoria_articulos"]
        self.assertEqual(
            antes["indeterminacion_juridica_genuina"]
            + antes["hechos_externos_no_codificables"]
            + antes["deuda_tecnica_recuperable"],
            2148,
        )
        desp = aud["resumen_despues_fase7b"]
        self.assertEqual(desp["deuda_tecnica_restante_en_peldano1_y_nivel_b"], 0)
        self.assertEqual(desp["deuda_tecnica_pendiente_peldano3_nivel_a_granular"], 0)
        self.assertEqual(desp["deuda_tecnica_restante_en_peldanos_1_2_3"], 0)
        self.assertEqual(desp["deuda_tecnica_resuelta_peldano3_nivel_a_artesanal"], 29)
        self.assertEqual(desp["deuda_tecnica_resuelta_peldano3_nivel_a_hydrogen_granular"], 446)
        self.assertEqual(
            desp.get("deuda_tecnica_resuelta_total_7a_7b_7d", desp["deuda_tecnica_resuelta_total_7a_7b"])
            + desp["deuda_tecnica_pendiente_peldano3_nivel_a_granular"]
            + desp["deuda_tecnica_pendiente_peldano4_fase7d"],
            desp["deuda_tecnica_antes"],
        )

    def test_benchmark_semantica_300_casos_y_montecristi(self):
        bench = json.loads((ROOT / "evaluacion" / "benchmark_semantica_ec.json").read_text(encoding="utf-8"))
        res = json.loads((ROOT / "lean" / "resultados" / "benchmark-semantica-ec.json").read_text(encoding="utf-8"))
        self.assertGreaterEqual(bench["total_casos"], 300)
        self.assertEqual(res["estado"], "VERDE")
        self.assertEqual(res["metricas_separadas"]["errores_definitivos"], 0)
        self.assertEqual(res["metricas_separadas"]["exactitud_pct"], 100.0)
        mc = res["cruce_montecristi_escanos"]
        self.assertEqual(mc["provinciales_literal_cre118"], 128)
        self.assertEqual(mc["provinciales_cne2025_con_dmq"], 130)
        self.assertEqual(mc["total_asamblea_cne2025_con_dmq"], 151)

    def test_z3_fase7b_hallazgos_sin_duplicados(self):
        z3r = json.loads((ROOT / "lean" / "resultados" / "z3-f7b-peldanos123.json").read_text(encoding="utf-8"))
        self.assertEqual(z3r["estado"], "VERDE")
        self.assertEqual(z3r["duplicados_contra_previos"], 0)
        self.assertEqual(z3r["falsos_positivos"], 0)
        self.assertEqual(z3r["total_nuevos_7b"], 3)
        self.assertEqual(z3r["total_acumulado_7b"], 192)
        z3bis = json.loads((ROOT / "lean" / "resultados" / "z3-f7bbis-nivel-a-granular.json").read_text(encoding="utf-8"))
        self.assertEqual(z3bis["estado"], "VERDE")
        self.assertEqual(z3bis["duplicados_contra_previos"], 0)
        self.assertEqual(z3bis["falsos_positivos"], 0)
        self.assertEqual(z3bis["total_nuevos_7bbis"], 2)
        self.assertEqual(z3bis["total_acumulado_monorepo"], 201)


if __name__ == "__main__":
    unittest.main()
