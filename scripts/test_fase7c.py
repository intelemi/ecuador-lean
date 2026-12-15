#!/usr/bin/env python3
"""Suite de pruebas unitarias Python (-O) para Fase 7C (Gobierno Completo: Estado, Finanzas, Operación)."""
from __future__ import annotations

import json
import pathlib
import re
import sys
import unittest

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))

import auditar_fase7c_z3 as af7c  # noqa: E402
import generar_pruebas_fase7c as gp7c  # noqa: E402
import generar_registro_fuentes as grf  # noqa: E402
import verificar_datos_gobierno as vdg  # noqa: E402


class TestFase7CGobiernoCompleto(unittest.TestCase):
    def test_manifiesto_datos_y_cero_pii(self) -> None:
        vivo = vdg.construir_manifiesto()
        ref = json.loads((ROOT / "datos" / "manifiesto_datos.json").read_text(encoding="utf-8"))
        self.assertEqual(vivo, ref)
        self.assertEqual(vivo["total_archivos"], 12)
        self.assertEqual(vivo["politica_higiene"]["cedulas_modulo10_total"], 0)
        self.assertEqual(vivo["politica_higiene"]["rucs_persona_natural_total"], 0)
        self.assertEqual(vivo["politica_higiene"]["correos_personales_total"], 0)
        self.assertEqual(vivo["politica_higiene"]["rastros_comerciales_total"], 0)
        # Prueba positiva/negativa del validador módulo-10 (usando muestra sintética algebraica)
        self.assertTrue(vdg.es_cedula_ecuatoriana_valida("1710034065"))
        self.assertFalse(vdg.es_cedula_ecuatoriana_valida("1710034066"))
        self.assertFalse(vdg.es_cedula_ecuatoriana_valida("2360007880"))  # 3er digito 6 = sector publico

    def test_z3_gobierno_completo_reproducible(self) -> None:
        vivo = af7c.construir_auditoria()
        ref = json.loads((ROOT / "lean" / "resultados" / "z3-f7c-gobierno-completo.json").read_text(encoding="utf-8"))
        self.assertEqual(vivo, ref)
        self.assertEqual(vivo["estado"], "VERDE")
        self.assertEqual(vivo["nuevos_hallazgos_gobierno_7c"], 7)
        self.assertEqual(vivo["total_acumulado_gobierno_completo"], 199)
        self.assertEqual(vivo["duplicados_contra_previos"], 0)
        self.assertEqual(vivo["falsos_positivos"], 0)
        self.assertEqual(vivo["pii_detectado"], 0)

    def test_pilares_conteos_exactos(self) -> None:
        ref = json.loads((ROOT / "lean" / "resultados" / "z3-f7c-gobierno-completo.json").read_text(encoding="utf-8"))
        est = ref["pilares"]["estado"]
        fin = ref["pilares"]["finanzas"]
        ope = ref["pilares"]["operacion"]

        self.assertEqual(est["provincias_constitucionales_inec"], 24)
        self.assertEqual(est["entidades_mef_esigef"], 3140)
        self.assertEqual(est["piloto_santo_domingo_entidades_activas"], 52)
        self.assertEqual(est["anomalias_dpa_la_concordia"], 6)

        self.assertEqual(fin["z3_regla_oro_art286_2026"], "UNSAT")
        self.assertEqual(fin["z3_regla_oro_art286_2027"], "UNSAT")
        self.assertEqual(fin["z3_deuda_cumple_40pct"], "UNSAT")
        self.assertEqual(fin["z3_educacion_cumple_dt18"], "UNSAT")
        self.assertEqual(fin["z3_salud_cumple_dt22"], "SAT")
        self.assertEqual(fin["sercop_nacional_2026_procesos"], 124584)
        self.assertEqual(fin["sercop_santo_domingo_procesos"], 1694)
        self.assertEqual(fin["sercop_nacional_infimas_en_ocds"], 0)
        self.assertEqual(fin["sercop_nacional_amendments_poblados"], 0)

        self.assertEqual(ope["plazas_lotaip_anonimizadas_verificadas"], 4038)
        self.assertEqual(ope["plazas_sobre_techo_presidencial_5072"], 0)
        self.assertEqual(ope["z3_desviacion_njs5_epconst"], "SAT")
        self.assertEqual(ope["z3_discrepancia_porcentual_asamblea"], "SAT")

    def test_pureza_lean_fase7c_y_pruebas_sembradas(self) -> None:
        comm_re = grf.cargar_patron_comercial(ROOT)
        for mod_name, path in gp7c.MODULOS_7C:
            self.assertTrue(path.exists(), f"Falta {mod_name}")
            txt = path.read_text(encoding="utf-8")
            self.assertIsNone(re.search(r"\b(sorry|axiom|native_decide)\b", txt), f"Palabra prohibida en {path}")
            self.assertIsNone(comm_re.search(txt), f"Rastro comercial en {path}")

        archivos = gp7c.construir_archivos()
        for path, expected in archivos.items():
            self.assertTrue(path.exists(), f"Falta {path}")
            self.assertEqual(path.read_text(encoding="utf-8"), expected)

    def test_informe_fase7c_sin_html_ni_comercial(self) -> None:
        inf = ROOT / "informes" / "fase7c-gobierno-completo.md"
        self.assertTrue(inf.exists(), "Falta informes/fase7c-gobierno-completo.md")
        txt = inf.read_text(encoding="utf-8")
        self.assertIsNone(re.search(r"</?(?:div|span|table|tr|td|th|br|p|h[1-6]|script|style)\b", txt, re.I))
        self.assertIsNone(grf.cargar_patron_comercial(ROOT).search(txt))
        self.assertGreater(len(txt), 2500)


if __name__ == "__main__":
    unittest.main()
