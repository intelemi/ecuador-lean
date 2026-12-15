#!/usr/bin/env python3
"""Genera y verifica las pruebas formales de Fase 7C:
  - `lean/pruebas/fase7c-axiomas.lean` (#print axioms del 100 % de teoremas de Pilares 2, 3, 4 y Hallazgos7C)
  - `lean/pruebas/fase7c-control.lean` (#check de teoremas clave)
  - 9 pruebas sembradas negativas `lean/pruebas/sembrada-fase7c-*.lean` que el kernel debe rechazar.

Uso:
  python3 -O scripts/generar_pruebas_fase7c.py
  python3 -O scripts/generar_pruebas_fase7c.py --verificar
"""
from __future__ import annotations

import argparse
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent
LEAN_DIR = ROOT / "lean"
PRUEBAS_DIR = LEAN_DIR / "pruebas"

MODULOS_7C = [
    ("LeyesEc.Estado.GrafoEstatal", LEAN_DIR / "LeyesEc" / "Estado" / "GrafoEstatal.lean"),
    ("LeyesEc.Estado.PilotoSantoDomingo", LEAN_DIR / "LeyesEc" / "Estado" / "PilotoSantoDomingo.lean"),
    ("LeyesEc.Finanzas.Presupuesto", LEAN_DIR / "LeyesEc" / "Finanzas" / "Presupuesto.lean"),
    ("LeyesEc.Finanzas.ContratacionSERCOP", LEAN_DIR / "LeyesEc" / "Finanzas" / "ContratacionSERCOP.lean"),
    ("LeyesEc.Operacion.TransparenciaLOSEP", LEAN_DIR / "LeyesEc" / "Operacion" / "TransparenciaLOSEP.lean"),
    ("LeyesEc.Operacion.Ciudadania", LEAN_DIR / "LeyesEc" / "Operacion" / "Ciudadania.lean"),
    ("LeyesEc.Fase7C.Hallazgos7C", LEAN_DIR / "LeyesEc" / "Fase7C" / "Hallazgos7C.lean"),
]

THEOREM_RE = re.compile(r"^theorem\s+([A-Za-z0-9_']+)", re.M)

SEMBRADAS: list[tuple[str, str]] = [
    (
        "sembrada-fase7c-01-prefectura-uso-suelo.lean",
        """import LeyesEc.Estado.PilotoSantoDomingo

-- Prueba sembrada negativa: el GAD Provincial NO tiene competencia exclusiva de uso de suelo (Art. 264 CRE).
example : LeyesEc.Estado.PilotoSantoDomingo.competenteUsoSueloSD .gadProvincialSD .santoDomingo2301 = true := by
  decide +kernel
""",
    ),
    (
        "sembrada-fase7c-02-ep-crea-impuesto.lean",
        """import LeyesEc.Estado.PilotoSantoDomingo

-- Prueba sembrada negativa: una Empresa Pública JAMÁS puede crear impuestos (Art. 301 CRE / LOEP).
example : LeyesEc.Estado.PilotoSantoDomingo.actoServicioPublicoValidoSD .epEpmapaSD .aguaPotableYSaneamiento .creacionImpuesto = true := by
  decide +kernel
""",
    ),
    (
        "sembrada-fase7c-03-la-concordia-dpa-consistente.lean",
        """import LeyesEc.Estado.GrafoEstatal

-- Prueba sembrada negativa: La Concordia 08/0808 vs 23/2302 NO es consistente entre MEF e INEC.
example : LeyesEc.Estado.GrafoEstatal.dpaConsistenteMEFvsINEC
    { entidadIdMEF := "122-795-0", ruc := "0860040700001", provinciaMEF := 8, cantonMEF := 808, provinciaINEC := 23, cantonINEC := 2302 } = true := by
  decide +kernel
""",
    ),
    (
        "sembrada-fase7c-04-pge2026-regla-oro.lean",
        """import LeyesEc.Finanzas.Presupuesto

-- Prueba sembrada negativa: PGE 2026 (IP < GP por USD 1.802,29 M) NO cumple regla estricta Art. 286 CRE.
example : LeyesEc.Finanzas.Presupuesto.cumpleReglaOroArt286 2167991170987 2348220410707 .ninguna 0 = true := by
  decide +kernel
""",
    ),
    (
        "sembrada-fase7c-05-educacion2026-dt18.lean",
        """import LeyesEc.Finanzas.Presupuesto

-- Prueba sembrada negativa: Educación 2026 (5,271 % PIB) NO alcanza el piso DT 18 CRE (6 % PIB).
example : LeyesEc.Finanzas.Presupuesto.cumplePisoSocialPIB 732927289419 13904664000000 LeyesEc.Finanzas.Presupuesto.pisoEducacionDT18Bps = true := by
  decide +kernel
""",
    ),
    (
        "sembrada-fase7c-06-complementario-excede-8pct.lean",
        """import LeyesEc.Finanzas.ContratacionSERCOP

-- Prueba sembrada negativa: un contrato complementario ordinario de 8,00001 % viola Art. 101 LOSNCP (8 %).
example : LeyesEc.Finanzas.ContratacionSERCOP.cumpleTechoComplementarioArt101 10000000 800001 .complementarioOrdinario8Pct = true := by
  decide +kernel
""",
    ),
    (
        "sembrada-fase7c-07-lotaip-con-pii.lean",
        """import LeyesEc.Operacion.TransparenciaLOSEP

-- Prueba sembrada negativa: ninguna matriz LOTAIP con PII puede ser aceptada.
example : LeyesEc.Operacion.TransparenciaLOSEP.evaluarCumplimientoLOTAIP
    { institucionId := "gad-municipal-santo-domingo", anio := 2026, mes := 11,
      tieneOrganigrama := true, tieneBaseLegal := true, tieneDirectorioInstitucional := true,
      tieneDistributivoSalarialSinPII := true, tienePresupuesto := true,
      tieneContratos := true, tieneViaticos := true,
      enlacesRotosHTTP404 := 0, accesibleAbiertamente := true, contienePII := true } = .cumpleIntegralmente := by
  decide +kernel
""",
    ),
    (
        "sembrada-fase7c-08-epconst-njs5-conforme.lean",
        """import LeyesEc.Operacion.TransparenciaLOSEP

-- Prueba sembrada negativa: EP-CONST NJS5 (USD 3.418,00) NO es conforme con techo MDT-2024-039 (USD 3.247,00).
example : LeyesEc.Operacion.TransparenciaLOSEP.auditarPlazaNJS 5 341800 = .conformeEscala := by
  decide +kernel
""",
    ),
    (
        "sembrada-fase7c-09-asamblea-68-151-porcentaje.lean",
        """import LeyesEc.Operacion.Ciudadania

-- Prueba sembrada negativa: 68/151 mujeres NO es 43,71 % (4371 bps); es 45,03 % (4503 bps).
example : LeyesEc.Operacion.Ciudadania.porcentajeBps 68 151 = 4371 := by
  decide +kernel
""",
    ),
]


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(f"ERROR generar_pruebas_fase7c: {msg}")


def construir_archivos() -> dict[pathlib.Path, str]:
    archivos: dict[pathlib.Path, str] = {}
    ax_lines = [
        "-- Generado deterministamente por scripts/generar_pruebas_fase7c.py. No editar a mano.",
        "import LeyesEc.Fase7C",
        "",
    ]
    ctrl_lines = [
        "-- Generado deterministamente por scripts/generar_pruebas_fase7c.py. No editar a mano.",
        "import LeyesEc.Fase7C",
        "",
    ]
    total_thms = 0
    for mod_name, path in MODULOS_7C:
        check_req(path.exists(), f"Falta módulo Lean 7C: {path}")
        txt = path.read_text(encoding="utf-8")
        thms = THEOREM_RE.findall(txt)
        check_req(len(thms) > 0, f"Módulo sin teoremas: {mod_name}")
        for t in thms:
            fq = f"{mod_name}.{t}"
            ax_lines.append(f"#print axioms {fq}")
            ctrl_lines.append(f"#check @{fq}")
            total_thms += 1

    check_req(total_thms >= 25, f"Esperados >= 25 teoremas en Fase 7C, encontrados {total_thms}")
    archivos[PRUEBAS_DIR / "fase7c-axiomas.lean"] = "\n".join(ax_lines) + "\n"
    archivos[PRUEBAS_DIR / "fase7c-control.lean"] = "\n".join(ctrl_lines) + "\n"
    for fn, body in SEMBRADAS:
        archivos[PRUEBAS_DIR / fn] = body
    return archivos


def main() -> int:
    parser = argparse.ArgumentParser(description="Genera o verifica pruebas Lean de Fase 7C.")
    parser.add_argument("--verificar", action="store_true")
    args = parser.parse_args()

    archivos = construir_archivos()
    if args.verificar:
        for path, expected in archivos.items():
            check_req(path.exists(), f"Falta archivo de prueba: {path.relative_to(ROOT)}")
            actual = path.read_text(encoding="utf-8")
            check_req(actual == expected, f"Archivo desactualizado: {path.relative_to(ROOT)}")
        thms = sum(1 for l in archivos[PRUEBAS_DIR / "fase7c-axiomas.lean"].splitlines() if l.startswith("#print axioms "))
        print(f"OK generar_pruebas_fase7c --verificar: {thms} teoremas + {len(SEMBRADAS)} sembradas negativas verificadas.")
        return 0

    for path, content in archivos.items():
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content, encoding="utf-8")
    thms = sum(1 for l in archivos[PRUEBAS_DIR / "fase7c-axiomas.lean"].splitlines() if l.startswith("#print axioms "))
    print(f"OK generar_pruebas_fase7c: escritos {len(archivos)} archivos ({thms} teoremas, {len(SEMBRADAS)} sembradas).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
