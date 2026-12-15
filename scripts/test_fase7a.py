#!/usr/bin/env python3
"""Pruebas unitarias de Fase 7A (Pirámide de Kelsen Art. 425 + Instituciones Art. 225 +
Constitución 100 % + Registro Canónico de Fuentes Oficiales + Cacería Z3).

Verifica bajo `python3 -O`:
  - 0 `ast.Assert` en todos los scripts de Fase 7A.
  - Manejo explícito de `z3.unknown` (`_StubUnknownSolver`).
  - Higiene estricta: 0 `sorry`, 0 `axiom`, 0 `native_decide`, 0 HTML en informes,
    0 rutas absolutas/internas, 0 marcas comerciales, 0 trazas de modelos.
  - Cobertura 100 % `#print axioms` sobre los 88 teoremas públicos de Fase 7A y
    alcanzabilidad transitiva estricta para 100 % de `def` (0 huérfanas).
  - Determinismo byte a byte de todos los artefactos JSON, Lean e informes de Fase 7A.
  - Integridad referencial y peldaños 1–8 en `fuentes/registro_fuentes.json` (incluyendo
    Santo Domingo cantonal y provincial) y `fuentes/instituciones_estado.json`.
  - Deduplicación estricta de `IN7_01` y `CN7_01` frente a los 187 hallazgos previos
    (`187 + 2 = 189`, 0 falsos positivos, 0 duplicados).
"""
from __future__ import annotations

import ast
import base64
import json
import pathlib
import re
import subprocess
import sys
import unittest

import z3

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))

import auditar_fase7a_z3 as a7a  # noqa: E402
import generar_instituciones_estado as gie  # noqa: E402
import generar_lean_fase7_constitucion100 as gc100  # noqa: E402
import generar_pruebas_fase7a as gp7a  # noqa: E402
import generar_registro_fuentes as grf  # noqa: E402

HTML_GENERIC_RE = re.compile(r"</?[a-z][a-z0-9]*(?:\s[^<>]*)?>", re.I)
_H_LIN = "/" + "home" + "/"
_H_MAC = "/" + "Users" + "/"
ABS_HOME_RE = re.compile(r"(?:" + _H_LIN + r"[A-Za-z0-9._-]+/|" + _H_MAC + r"[A-Za-z0-9._-]+/|C:\\[A-Za-z])")
MODEL_TRACE_RE = re.compile(r"\bgpt-\d+\.\d+", re.I)


def _cargar_patron_comercial() -> re.Pattern[str]:
    return grf.cargar_patron_comercial(ROOT)


EXT_RE = _cargar_patron_comercial()


class _StubUnknownSolver:
    def check(self):
        return z3.unknown

    def reason_unknown(self) -> str:
        return "timeout-simulado-fase7a"


class TestFase7A(unittest.TestCase):
    def test_cero_assert_en_ast_scripts_fase7a(self):
        for rel in (
            "scripts/generar_instituciones_estado.py",
            "scripts/generar_lean_fase7_constitucion100.py",
            "scripts/auditar_fase7a_z3.py",
            "scripts/generar_registro_fuentes.py",
            "scripts/generar_pruebas_fase7a.py",
            "scripts/test_fase7a.py",
        ):
            tree = ast.parse((ROOT / rel).read_text(encoding="utf-8"), filename=rel)
            asserts = [node.lineno for node in ast.walk(tree) if isinstance(node, ast.Assert)]
            self.assertEqual(asserts, [], f"ast.Assert prohibido en {rel}: líneas {asserts}")

    def test_z3_unknown_falla_explicitamente(self):
        with self.assertRaisesRegex(RuntimeError, r"Z3 devolvió unknown.*timeout-simulado-fase7a"):
            a7a.check_z3(_StubUnknownSolver(), "prueba-stub-7a")

    def test_higiene_estricta_fase7a(self):
        lean_files = [
            ROOT / "lean" / "LeyesEc" / "Jerarquia.lean",
            ROOT / "lean" / "LeyesEc" / "Instituciones.lean",
            ROOT / "lean" / "LeyesEc" / "Fase7" / "ConstitucionMotores.lean",
            ROOT / "lean" / "LeyesEc" / "Fase7" / "Constitucion100.lean",
            ROOT / "lean" / "LeyesEc" / "Fase7" / "Hallazgos7A.lean",
            ROOT / "lean" / "LeyesEc" / "Normativa.lean",
            ROOT / "lean" / "LeyesEc" / "Estado.lean",
            ROOT / "lean" / "LeyesEc" / "Finanzas.lean",
            ROOT / "lean" / "LeyesEc" / "Operacion.lean",
            ROOT / "lean" / "LeyesEc" / "Fase7.lean",
            ROOT / "lean" / "pruebas" / "fase7a-axiomas.lean",
            ROOT / "lean" / "pruebas" / "fase7a-control.lean",
            *(ROOT / "lean" / "pruebas" / fn for fn in gp7a.SEMBRADAS_FASE7A),
        ]
        for p in lean_files:
            self.assertTrue(p.exists(), f"Falta archivo Lean Fase 7A: {p}")
            txt = p.read_text(encoding="utf-8")
            sin_com = gp7a.strip_lean_comments(txt)
            self.assertNotRegex(sin_com, r"\bsorry\b|\baxiom\b|\bnative_decide\b", f"Término prohibido en {p}")
            self.assertIsNone(EXT_RE.search(txt), f"Rastro externo en {p}")
            self.assertIsNone(ABS_HOME_RE.search(txt), f"Ruta absoluta en {p}")
            self.assertIsNone(MODEL_TRACE_RE.search(txt), f"Traza de modelo en {p}")

        for p in (
            ROOT / "fuentes" / "instituciones_estado.json",
            ROOT / "fuentes" / "registro_fuentes.json",
            ROOT / "fuentes" / "registro_normas_bitemporal.json",
            ROOT / "Estado" / "esquema_grafo_7_relaciones.json",
            ROOT / "Normativa" / "README.md",
            ROOT / "Estado" / "README.md",
            ROOT / "Finanzas" / "README.md",
            ROOT / "Operacion" / "README.md",
            ROOT / "datos" / "README.md",
            ROOT / "lean" / "resultados" / "fase7a-constitucion-100.json",
            ROOT / "lean" / "resultados" / "z3-f7a-piramide-instituciones-constitucion.json",
            ROOT / "informes" / "fase7a-piramide-instituciones-constitucion.md",
            ROOT / "scripts" / "generar_instituciones_estado.py",
            ROOT / "scripts" / "generar_lean_fase7_constitucion100.py",
            ROOT / "scripts" / "auditar_fase7a_z3.py",
            ROOT / "scripts" / "generar_registro_fuentes.py",
            ROOT / "scripts" / "generar_pruebas_fase7a.py",
        ):
            txt = p.read_text(encoding="utf-8")
            self.assertIsNone(EXT_RE.search(txt), f"Rastro externo en {p}")
            self.assertIsNone(ABS_HOME_RE.search(txt), f"Ruta absoluta en {p}")
            self.assertIsNone(MODEL_TRACE_RE.search(txt), f"Traza de modelo en {p}")

        inf = (ROOT / "informes" / "fase7a-piramide-instituciones-constitucion.md").read_text(encoding="utf-8")
        self.assertIsNone(HTML_GENERIC_RE.search(inf), "HTML prohibido en informe Fase 7A")

    def test_cobertura_100pct_axiomas_y_cero_huerfanas_fase7a(self):
        teos = gp7a.extraer_teoremas_fase7a(ROOT)
        self.assertEqual(len(teos), 88, f"Esperados 88 teoremas públicos en Fase 7A, hallados {len(teos)}")

        ax_txt = (ROOT / "lean" / "pruebas" / "fase7a-axiomas.lean").read_text(encoding="utf-8")
        printed = re.findall(r"^#print axioms\s+(\S+)\s*$", ax_txt, re.M)
        self.assertEqual(set(printed), set(teos), "fase7a-axiomas.lean no cubre 100 % de los teoremas de Fase 7A")
        self.assertEqual(len(printed), len(teos), "Duplicados en fase7a-axiomas.lean")

        all_code = "\n".join(
            gp7a.strip_lean_comments((ROOT / rel).read_text(encoding="utf-8"))
            for rel, _ in gp7a.MODULOS_FASE7A
        )
        defs = re.findall(r"^(?:noncomputable\s+)?def\s+([A-Za-z0-9_]+)\b", all_code, re.M)
        self.assertTrue(defs)
        bodies: dict[str, str] = {}
        parts = re.split(r"(?m)^(?=(?:noncomputable\s+)?(?:def|theorem)\s+)", all_code)
        teo_bodies = []
        for part in parts:
            m_d = re.match(r"^(?:noncomputable\s+)?def\s+([A-Za-z0-9_]+)\b(.*)$", part, re.S)
            if m_d:
                bodies[m_d.group(1)] = m_d.group(2)
            elif re.match(r"^theorem\s+", part):
                teo_bodies.append(part)
        seed_text = "\n".join(teo_bodies)
        alcanzables = {d for d in defs if re.search(rf"\b{re.escape(d)}\b", seed_text)}
        cambio = True
        while cambio:
            cambio = False
            for d in list(alcanzables):
                b = bodies.get(d, "")
                for cand in defs:
                    if cand not in alcanzables and re.search(rf"\b{re.escape(cand)}\b", b):
                        alcanzables.add(cand)
                        cambio = True
        huerfanas = sorted(set(defs) - alcanzables)
        self.assertEqual(huerfanas, [], f"Definiciones huérfanas en Fase 7A: {huerfanas}")

    def test_determinismo_y_validacion_artefactos_fase7a(self):
        for script in (
            "scripts/generar_instituciones_estado.py",
            "scripts/generar_lean_fase7_constitucion100.py",
            "scripts/auditar_fase7a_z3.py",
            "scripts/generar_registro_fuentes.py",
            "scripts/generar_pruebas_fase7a.py",
        ):
            res = subprocess.run(
                [sys.executable, "-O", str(ROOT / script), "--verificar"],
                cwd=str(ROOT),
                capture_output=True,
                text=True,
            )
            self.assertEqual(res.returncode, 0, f"Falló {script} --verificar:\n{res.stderr}\n{res.stdout}")

    def test_auditoria_z3_en_vivo_y_registro_fuentes(self):
        data = a7a.construir_auditoria_7a(ROOT)
        r = data["resumen"]
        self.assertEqual(r["hallazgos_previos_fase6"], 187)
        self.assertEqual(r["hallazgos_nuevos_fase7a"], 2)
        self.assertEqual(r["total_acumulado_certificado"], 189)
        self.assertEqual(r["descartes_fase7a"], 4)
        self.assertEqual(r["falsos_positivos"], 0)
        self.assertEqual(r["duplicados_contra_187"], 0)
        self.assertEqual({h["id"] for h in data["hallazgos_nuevos"]}, {"IN7_01", "CN7_01"})

        reg = json.loads((ROOT / "fuentes" / "registro_fuentes.json").read_text(encoding="utf-8"))
        info = grf.validar_registro(ROOT, reg)
        self.assertEqual(info["peldanos_cubiertos"], [1, 2, 3, 4, 5, 6, 7, 8])
        self.assertGreaterEqual(info["total_fuentes"], 25)

        inst = json.loads((ROOT / "fuentes" / "instituciones_estado.json").read_text(encoding="utf-8"))
        self.assertEqual(inst["resumen"]["total_instituciones"], 197)
        self.assertEqual(inst["resumen"]["activas"], 98)
        self.assertEqual(inst["resumen"]["extintas_suprimidas"], 99)
        self.assertEqual(
            set(inst["resumen"]["por_relacion"].keys()),
            {"adscripcion", "competencia", "delegacion", "control", "coordinacion", "jurisdiccion", "sucesion"},
        )
        self.assertTrue(all("tiempo_validez" in x and "tiempo_conocimiento" in x for x in inst["instituciones"]))

        normas_bt = json.loads((ROOT / "fuentes" / "registro_normas_bitemporal.json").read_text(encoding="utf-8"))
        self.assertEqual(normas_bt["resumen"]["total_cuerpos"], 436)
        self.assertTrue(all("tiempo_validez" in n and "tiempo_conocimiento" in n for n in normas_bt["normas"]))

        cre = json.loads((ROOT / "lean" / "resultados" / "fase7a-constitucion-100.json").read_text(encoding="utf-8"))
        self.assertEqual(cre["total_unidades"], 507)
        self.assertEqual(cre["unidades_sin_clasificar"], 0)
        self.assertEqual(cre["cobertura_porcentaje"], 100.0)


if __name__ == "__main__":
    unittest.main()
