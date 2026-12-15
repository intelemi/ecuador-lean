#!/usr/bin/env python3
"""Generador determinista de la capa Lean 4.36.0 y el informe sectorial del Bloque 6B
(Cruces Transversales en las 420 leyes vigentes — 4 frentes inter-materia).

Lee `lean/resultados/z3-f6-cruces-transversales.json`, `lean/resultados/z3-f6-deriva-rebote.json`
y `corpus/`, preservando íntegramente el 100 % de Fase 6A, y genera determinísticamente:
  - `lean/LeyesEc/Fase6/Base6.lean` (6A íntegro + registro 170/170 y predicados/teoremas de 6B)
  - `lean/LeyesEc/Fase6/CrucesTransversales.lean` (certificados formales de los 8 hallazgos 6B)
  - `lean/LeyesEc/Fase6.lean` (agregador `Base6` + `DerivaYReboteCC` + `CrucesTransversales`)
  - `lean/pruebas/fase6-axiomas.lean` (100 % teoremas públicos de `LeyesEc.Fase6`)
  - `lean/pruebas/fase6-control.lean` (controles positivos 6A + 6B)
  - 22 pruebas sembradas negativas aisladas (`lean/pruebas/sembrada-fase6b-*.lean`)
  - `informes/fase6b-cruces-transversales.md` (Markdown limpio, 0 HTML, 0 rutas absolutas)

Garantías técnicas:
  - 0 `ast.Assert` en todo el archivo (inmune a `python3 -O`).
  - 0 `sorry`, 0 `axiom`, 0 `native_decide` en todo Lean generado.
  - 0 definiciones sin referencia transitiva desde teoremas públicos.
  - 0 bytes modificados en `DerivaYReboteCC.lean` ni en capas congeladas previas.
  - Soporta `--verificar` para comprobar reproducibilidad byte a byte.

Uso:
  python3 -O scripts/generar_lean_fase6_cruces_transversales.py
  python3 -O scripts/generar_lean_fase6_cruces_transversales.py --verificar
"""
from __future__ import annotations

import argparse
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
if str(ROOT / "scripts") not in sys.path:
    sys.path.insert(0, str(ROOT / "scripts"))

import generar_lean_fase6_deriva_rebote as gf6a  # noqa: E402

IDS_HISTORICOS_170: tuple[str, ...] = tuple(
    sorted(
        {
            *gf6a.IDS_HISTORICOS_156,
            *(f"DS{i:02d}" for i in range(1, 11)),
            *(f"CC6_{i:02d}" for i in range(1, 5)),
        }
    )
)

DESGLOSE_170: tuple[tuple[str, int], ...] = (
    *gf6a.DESGLOSE_156,
    ("DS01-DS10", 10),
    ("CC6_01-CC6_04", 4),
)


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(f"ERROR generador Lean Fase 6B: {msg}")


def lean_str(s: str) -> str:
    return gf6a.lean_str(s)


def lean_bool(b: bool) -> str:
    return gf6a.lean_bool(b)


def _fmt_es(n: int) -> str:
    return gf6a._fmt_es(n)


def _ancla_tuple_lean(a: dict) -> str:
    return f'(«{a["norma"]}», {a["indice_corpus"]}, {lean_str(a["articulo_id"])})'


def _ancla_list_lean(anclas: list[dict]) -> str:
    return "[" + ", ".join(_ancla_tuple_lean(a) for a in anclas) + "]"


def construir_base6_completo(cab_6a: str, data_6a: dict, data_6b: dict) -> str:
    """Preserva 100 % del cuerpo de Fase 6A en `Base6.lean` y agrega los predicados y
    teoremas de corrección estructural de Fase 6B antes de `end LeyesEc.Fase6`."""
    base_6a = gf6a.construir_base6(cab_6a, data_6a)
    marcador = "\nend LeyesEc.Fase6\n"
    check_req(marcador in base_6a, "No se halló marcador `end LeyesEc.Fase6` en Base6.lean de 6A")

    check_req(len(IDS_HISTORICOS_170) == 170, f"Se esperaban 170 IDs históricos, hay {len(IDS_HISTORICOS_170)}")
    check_req(sum(v for _, v in DESGLOSE_170) == 170, "Suma de DESGLOSE_170 distinta de 170")

    desglose_170_lines = ",\n".join(f"  ({lean_str(k)}, {v})" for k, v in DESGLOSE_170)
    ids_170_lines = ",\n".join(f"  {lean_str(cid)}" for cid in IDS_HISTORICOS_170)

    res_6b = data_6b["resumen"]
    n_tot = res_6b["total_nuevos_fase6b"]
    n_acum = res_6b["total_acumulado_certificado"]
    n_desc = res_6b["descartes_documentados_fase6b"]

    bloque_6b = f"""
/-!
## Extensión Fase 6B — Cruces transversales (420 leyes, registro 170/170)

Preserva intactos todos los predicados y teoremas de Fase 6A y extiende la capa con:
1. Desglose auditable (`erroresPreviosDesglose170`) y registro ordenado UTF-8 (`idsHistoricos170`)
   de los `170` errores certificados acumulados hasta el cierre del Bloque 6A (`3ae25ab2`).
2. Predicados formales y teoremas de corrección estructural (`_sound`) verificados en kernel
   (`decide +kernel`, sin Mathlib ni axiomas custom) para los 4 frentes transversales (`{n_tot}` nuevos
   errores reales certificados, acumulado `170 + {n_tot} = {n_acum}`, `{n_desc}` descartes documentados):
   - Frente 1: `esConflictoPlazoPostCOA6B`, `esConflictoDiesAQuo6B`.
   - Frente 2: `esConflictoUnidadSMV6B`, `esConflictoHabilitacionPrescripcion6B`.
   - Frente 3: `esConflictoCompetencia6B` (con separación estricta de cuerpos normativos `sinSolapeStr6`).
   - Frente 4: `esTechoSucresSubcentavo6B` (con prueba aritmética en kernel de que ningún pago positivo
     en centavos de dólar satisface el techo) y `esEscalafonBajoSBU6B` (con anclaje en kernel de las
     7 leyes distintas de escalafón profesional y las 5 anclas de piso constitucional/laboral SBU).
-/

/-- Desglose auditable de los 170 errores certificados acumulados en Bloques 1–6A (`main` base `3ae25ab2`). -/
def erroresPreviosDesglose170 : List (String × Nat) := [
{desglose_170_lines}
]

/-- Suma derivada en kernel de los 170 errores previos certificados hasta Fase 6A. -/
def totalErroresPrevios170 : Nat :=
  (erroresPreviosDesglose170.map (fun p => p.2)).foldl (· + ·) 0

/-- Registro completo, ordenado y único de los 170 identificadores históricos previos a Fase 6B. -/
def idsHistoricos170 : List String := [
{ids_170_lines}
]

/-- Verifica en kernel que todas las anclas `(norma, idx, articulo_id)` de una lista existen y están `.vigente`. -/
def todasUnidadesVigentes6B (anclas : List (Norma × Nat × String)) : Bool :=
  anclas.all (fun a => unidadConEstadoEn6 a.1 a.2.1 a.2.2 .vigente)

/-- Frente 1 (PR6_01): norma sectorial posterior al COA que fija caducidad de apelación administrativa
    en plazo de días mayor al término único del COA, chocando con COA arts. 42, 158 y 224. -/
def esConflictoPlazoPostCOA6B
    (nEsp : Norma) (idxEsp : Nat) (idEsp : String)
    (nCoa42 : Norma) (idxCoa42 : Nat) (idCoa42 : String)
    (nCoa224 : Norma) (idxCoa224 : Nat) (idCoa224 : String)
    (nCoa158 : Norma) (idxCoa158 : Nat) (idCoa158 : String)
    (anioEsp anioCoa diasEsp diasCoa : Nat)
    (coaExclusivo espUsaPlazoDias coaProhibePlazoDias : Bool) : Bool :=
  unidadConEstadoEn6 nEsp idxEsp idEsp .vigente &&
  unidadConEstadoEn6 nCoa42 idxCoa42 idCoa42 .vigente &&
  unidadConEstadoEn6 nCoa224 idxCoa224 idCoa224 .vigente &&
  unidadConEstadoEn6 nCoa158 idxCoa158 idCoa158 .vigente &&
  decide (anioEsp > anioCoa) &&
  decide (diasCoa > 0) &&
  decide (diasEsp > diasCoa) &&
  coaExclusivo &&
  espUsaPlazoDias &&
  coaProhibePlazoDias

/-- Frente 1 (PR6_02): incompatibilidad de `dies a quo` sobre el mismo término de 90 días (`LOSEP art. 91`
    frente a `LOSEP arts. 90 y 92` y `COGEP art. 306 num. 1`), con testigo aritmético `(tNotif, tDem)`
    donde la acción ya caducó bajo A pero es oportuna bajo B, C y D. -/
def esConflictoDiesAQuo6B
    (nA : Norma) (idxA : Nat) (idA : String)
    (nB : Norma) (idxB : Nat) (idB : String)
    (nC : Norma) (idxC : Nat) (idC : String)
    (nD : Norma) (idxD : Nat) (idD : String)
    (diasA diasB diasC diasD tNotif tDem : Nat)
    (relojesDivergen : Bool) : Bool :=
  unidadConEstadoEn6 nA idxA idA .vigente &&
  unidadConEstadoEn6 nB idxB idB .vigente &&
  unidadConEstadoEn6 nC idxC idC .vigente &&
  unidadConEstadoEn6 nD idxD idD .vigente &&
  decide (diasA > 0) &&
  decide (diasB > 0) &&
  decide (diasC > 0) &&
  decide (diasD > 0) &&
  decide (tNotif ≥ 1) &&
  decide (tDem ≥ tNotif) &&
  decide (tDem > diasA) &&
  decide (tDem - tNotif ≤ diasB) &&
  decide (tDem - tNotif ≤ diasC) &&
  decide (tDem - tNotif ≤ diasD) &&
  relojesDivergen

/-- Frente 2 (DF6_01): redefinición transversal universal de «salario mínimo vital» como SBU frente al
    valor legal fijo e invariable de USD 4,00 (400 centavos) en toda la legislación vigente. -/
def esConflictoUnidadSMV6B
    (nLC : Norma) (idxLC : Nat) (idLC : String)
    (nComf : Norma) (idxComf : Nat) (idComf : String)
    (nCT : Norma) (idxCT : Nat) (idCT : String)
    (smvComfCtvs smvCtCtvs sbuRefCtvs : Nat)
    (lcAlcanceGeneral lcEquiparaSBU comfAlcanceGeneral ctAlcanceGeneral : Bool) : Bool :=
  unidadConEstadoEn6 nLC idxLC idLC .vigente &&
  unidadConEstadoEn6 nComf idxComf idComf .vigente &&
  unidadConEstadoEn6 nCT idxCT idCT .vigente &&
  decide (smvComfCtvs > 0) &&
  decide (smvComfCtvs = smvCtCtvs) &&
  decide (sbuRefCtvs > smvComfCtvs) &&
  lcAlcanceGeneral &&
  lcEquiparaSBU &&
  comfAlcanceGeneral &&
  ctAlcanceGeneral

/-- Frente 2 (DF6_02): contradicción interna y sectorial sobre quién está legalmente habilitado para
    prescribir medicamentos de salud mental (exclusividad psiquiátrica en `art. 49 inc. 1` + `art. 45 lit. a`
    y sanción grave `art. 71 lit. b` vs. médicos de tercer nivel en `art. 49 inc. 2` y `LOS art. 168`). -/
def esConflictoHabilitacionPrescripcion6B
    (nSM49 : Norma) (idxSM49 : Nat) (idSM49 : String)
    (nSM45 : Norma) (idxSM45 : Nat) (idSM45 : String)
    (nSM71 : Norma) (idxSM71 : Nat) (idSM71 : String)
    (nLOS168 : Norma) (idxLOS168 : Nat) (idLOS168 : String)
    (inc1SoloEspecialistas inc2HabilitaTercerNivel art45SoloPsiquiatras art71Sanciona los168FacultaMedicos : Bool) : Bool :=
  unidadConEstadoEn6 nSM49 idxSM49 idSM49 .vigente &&
  unidadConEstadoEn6 nSM45 idxSM45 idSM45 .vigente &&
  unidadConEstadoEn6 nSM71 idxSM71 idSM71 .vigente &&
  unidadConEstadoEn6 nLOS168 idxLOS168 idLOS168 .vigente &&
  inc1SoloEspecialistas &&
  inc2HabilitaTercerNivel &&
  art45SoloPsiquiatras &&
  art71Sanciona &&
  los168FacultaMedicos

/-- Frente 3 (CM6_01): conflicto de competencias exclusivas de control administrativo entre dos cuerpos
    normativos distintos (slugs disjuntos) sobre el mismo sujeto/materia sin exclusión ni derogatoria expresa. -/
def esConflictoCompetencia6B
    (anclasA anclasB : List (Norma × Nat × String))
    (normaAExclusiva solapeMaterial normaBAtribuye sinExclusionExpresa : Bool) : Bool :=
  decide (anclasA.length ≥ 1) &&
  decide (anclasB.length ≥ 1) &&
  sinSolapeStr6 (anclasA.map (fun a => a.1.slug)) (anclasB.map (fun b => b.1.slug)) &&
  todasUnidadesVigentes6B anclasA &&
  todasUnidadesVigentes6B anclasB &&
  normaAExclusiva &&
  solapeMaterial &&
  normaBAtribuye &&
  sinExclusionExpresa

/-- Frente 4 (MN6_01, MN6_02): techo legal vigente expresado en sucres que, convertido a la paridad de
    25.000 sucres/USD (250 sucres por centavo), resulta estrictamente menor que 1 centavo de dólar. -/
def esTechoSucresSubcentavo6B
    (nLey : Norma) (idxLey : Nat) (idLey : String)
    (nComf : Norma) (idxComf : Nat) (idComf : String)
    (topeSucres tasaSucresPorUsd : Nat)
    (tieneModalidadTecho : Bool) : Bool :=
  unidadConEstadoEn6 nLey idxLey idLey .vigente &&
  unidadConEstadoEn6 nComf idxComf idComf .vigente &&
  decide (tasaSucresPorUsd = 25000) &&
  decide (topeSucres > 0) &&
  decide (topeSucres < tasaSucresPorUsd / 100) &&
  tieneModalidadTecho

/-- Frente 4 (MN6_03): consolidado de 7 leyes vigentes y distintas de escalafón profesional que fijan
    el sueldo básico de primera categoría en `multSmv * smvCtvs` estrictamente inferior al piso SBU
    obligatorio anclado en las 5 disposiciones constitucionales/laborales/monetarias. -/
def esEscalafonBajoSBU6B
    (anclasEscalafon anclasPiso : List (Norma × Nat × String))
    (multSmv smvCtvs sbuPisoCtvs : Nat)
    (creObligatorio ctProhibeInferior ct117Sbu : Bool) : Bool :=
  decide (anclasEscalafon.length = 7) &&
  todosUnicosStr6 (anclasEscalafon.map (fun a => a.1.slug)) &&
  decide (anclasPiso.length = 5) &&
  todasUnidadesVigentes6B anclasEscalafon &&
  todasUnidadesVigentes6B anclasPiso &&
  decide (multSmv > 0) &&
  decide (smvCtvs > 0) &&
  decide (multSmv * smvCtvs < sbuPisoCtvs) &&
  creObligatorio &&
  ctProhibeInferior &&
  ct117Sbu

theorem todasUnidadesVigentes6B_sound (anclas : List (Norma × Nat × String))
    (h : todasUnidadesVigentes6B anclas = true) :
    ∀ a ∈ anclas, ∃ u, a.1.unidades[a.2.1]? = some u ∧ u.id = a.2.2 ∧ u.estado = .vigente := by
  unfold todasUnidadesVigentes6B at h
  rw [List.all_eq_true] at h
  intro a ha
  exact unidadConEstadoEn6_sound a.1 a.2.1 a.2.2 .vigente (h a ha)

theorem esConflictoPlazoPostCOA6B_sound
    (nEsp : Norma) (idxEsp : Nat) (idEsp : String)
    (nCoa42 : Norma) (idxCoa42 : Nat) (idCoa42 : String)
    (nCoa224 : Norma) (idxCoa224 : Nat) (idCoa224 : String)
    (nCoa158 : Norma) (idxCoa158 : Nat) (idCoa158 : String)
    (anioEsp anioCoa diasEsp diasCoa : Nat)
    (coaExcl espPlazo coaProh : Bool)
    (h : esConflictoPlazoPostCOA6B nEsp idxEsp idEsp nCoa42 idxCoa42 idCoa42
           nCoa224 idxCoa224 idCoa224 nCoa158 idxCoa158 idCoa158
           anioEsp anioCoa diasEsp diasCoa coaExcl espPlazo coaProh = true) :
    (∃ u1, nEsp.unidades[idxEsp]? = some u1 ∧ u1.id = idEsp ∧ u1.estado = .vigente) ∧
    (∃ u2, nCoa42.unidades[idxCoa42]? = some u2 ∧ u2.id = idCoa42 ∧ u2.estado = .vigente) ∧
    (∃ u3, nCoa224.unidades[idxCoa224]? = some u3 ∧ u3.id = idCoa224 ∧ u3.estado = .vigente) ∧
    (∃ u4, nCoa158.unidades[idxCoa158]? = some u4 ∧ u4.id = idCoa158 ∧ u4.estado = .vigente) ∧
    anioEsp > anioCoa ∧ diasCoa > 0 ∧ diasEsp > diasCoa ∧
    coaExcl = true ∧ espPlazo = true ∧ coaProh = true := by
  unfold esConflictoPlazoPostCOA6B at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩ := h
  exact ⟨unidadConEstadoEn6_sound nEsp idxEsp idEsp .vigente h1,
         unidadConEstadoEn6_sound nCoa42 idxCoa42 idCoa42 .vigente h2,
         unidadConEstadoEn6_sound nCoa224 idxCoa224 idCoa224 .vigente h3,
         unidadConEstadoEn6_sound nCoa158 idxCoa158 idCoa158 .vigente h4,
         h5, h6, h7, h8, h9, h10⟩

theorem esConflictoDiesAQuo6B_sound
    (nA : Norma) (idxA : Nat) (idA : String)
    (nB : Norma) (idxB : Nat) (idB : String)
    (nC : Norma) (idxC : Nat) (idC : String)
    (nD : Norma) (idxD : Nat) (idD : String)
    (diasA diasB diasC diasD tNotif tDem : Nat) (relDiv : Bool)
    (h : esConflictoDiesAQuo6B nA idxA idA nB idxB idB nC idxC idC nD idxD idD
           diasA diasB diasC diasD tNotif tDem relDiv = true) :
    (∃ u1, nA.unidades[idxA]? = some u1 ∧ u1.id = idA ∧ u1.estado = .vigente) ∧
    (∃ u2, nB.unidades[idxB]? = some u2 ∧ u2.id = idB ∧ u2.estado = .vigente) ∧
    (∃ u3, nC.unidades[idxC]? = some u3 ∧ u3.id = idC ∧ u3.estado = .vigente) ∧
    (∃ u4, nD.unidades[idxD]? = some u4 ∧ u4.id = idD ∧ u4.estado = .vigente) ∧
    diasA > 0 ∧ diasB > 0 ∧ diasC > 0 ∧ diasD > 0 ∧
    tNotif ≥ 1 ∧ tDem ≥ tNotif ∧ tDem > diasA ∧
    tDem - tNotif ≤ diasB ∧ tDem - tNotif ≤ diasC ∧ tDem - tNotif ≤ diasD ∧
    relDiv = true := by
  unfold esConflictoDiesAQuo6B at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩, h11⟩, h12⟩, h13⟩, h14⟩, h15⟩ := h
  exact ⟨unidadConEstadoEn6_sound nA idxA idA .vigente h1,
         unidadConEstadoEn6_sound nB idxB idB .vigente h2,
         unidadConEstadoEn6_sound nC idxC idC .vigente h3,
         unidadConEstadoEn6_sound nD idxD idD .vigente h4,
         h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15⟩

theorem esConflictoUnidadSMV6B_sound
    (nLC : Norma) (idxLC : Nat) (idLC : String)
    (nComf : Norma) (idxComf : Nat) (idComf : String)
    (nCT : Norma) (idxCT : Nat) (idCT : String)
    (smvComf smvCt sbuRef : Nat) (lcGen lcSbu comfGen ctGen : Bool)
    (h : esConflictoUnidadSMV6B nLC idxLC idLC nComf idxComf idComf nCT idxCT idCT
           smvComf smvCt sbuRef lcGen lcSbu comfGen ctGen = true) :
    (∃ u1, nLC.unidades[idxLC]? = some u1 ∧ u1.id = idLC ∧ u1.estado = .vigente) ∧
    (∃ u2, nComf.unidades[idxComf]? = some u2 ∧ u2.id = idComf ∧ u2.estado = .vigente) ∧
    (∃ u3, nCT.unidades[idxCT]? = some u3 ∧ u3.id = idCT ∧ u3.estado = .vigente) ∧
    smvComf > 0 ∧ smvComf = smvCt ∧ sbuRef > smvComf ∧
    lcGen = true ∧ lcSbu = true ∧ comfGen = true ∧ ctGen = true := by
  unfold esConflictoUnidadSMV6B at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩ := h
  exact ⟨unidadConEstadoEn6_sound nLC idxLC idLC .vigente h1,
         unidadConEstadoEn6_sound nComf idxComf idComf .vigente h2,
         unidadConEstadoEn6_sound nCT idxCT idCT .vigente h3,
         h4, h5, h6, h7, h8, h9, h10⟩

theorem esConflictoHabilitacionPrescripcion6B_sound
    (nSM49 : Norma) (idxSM49 : Nat) (idSM49 : String)
    (nSM45 : Norma) (idxSM45 : Nat) (idSM45 : String)
    (nSM71 : Norma) (idxSM71 : Nat) (idSM71 : String)
    (nLOS168 : Norma) (idxLOS168 : Nat) (idLOS168 : String)
    (inc1 inc2 art45 art71 los168 : Bool)
    (h : esConflictoHabilitacionPrescripcion6B nSM49 idxSM49 idSM49 nSM45 idxSM45 idSM45
           nSM71 idxSM71 idSM71 nLOS168 idxLOS168 idLOS168 inc1 inc2 art45 art71 los168 = true) :
    (∃ u1, nSM49.unidades[idxSM49]? = some u1 ∧ u1.id = idSM49 ∧ u1.estado = .vigente) ∧
    (∃ u2, nSM45.unidades[idxSM45]? = some u2 ∧ u2.id = idSM45 ∧ u2.estado = .vigente) ∧
    (∃ u3, nSM71.unidades[idxSM71]? = some u3 ∧ u3.id = idSM71 ∧ u3.estado = .vigente) ∧
    (∃ u4, nLOS168.unidades[idxLOS168]? = some u4 ∧ u4.id = idLOS168 ∧ u4.estado = .vigente) ∧
    inc1 = true ∧ inc2 = true ∧ art45 = true ∧ art71 = true ∧ los168 = true := by
  unfold esConflictoHabilitacionPrescripcion6B at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩ := h
  exact ⟨unidadConEstadoEn6_sound nSM49 idxSM49 idSM49 .vigente h1,
         unidadConEstadoEn6_sound nSM45 idxSM45 idSM45 .vigente h2,
         unidadConEstadoEn6_sound nSM71 idxSM71 idSM71 .vigente h3,
         unidadConEstadoEn6_sound nLOS168 idxLOS168 idLOS168 .vigente h4,
         h5, h6, h7, h8, h9⟩

theorem esConflictoCompetencia6B_sound
    (anclasA anclasB : List (Norma × Nat × String))
    (exclA solape atribB sinExcl : Bool)
    (h : esConflictoCompetencia6B anclasA anclasB exclA solape atribB sinExcl = true) :
    anclasA.length ≥ 1 ∧ anclasB.length ≥ 1 ∧
    sinSolapeStr6 (anclasA.map (fun a => a.1.slug)) (anclasB.map (fun b => b.1.slug)) = true ∧
    (∀ a ∈ anclasA, ∃ u, a.1.unidades[a.2.1]? = some u ∧ u.id = a.2.2 ∧ u.estado = .vigente) ∧
    (∀ b ∈ anclasB, ∃ u, b.1.unidades[b.2.1]? = some u ∧ u.id = b.2.2 ∧ u.estado = .vigente) ∧
    exclA = true ∧ solape = true ∧ atribB = true ∧ sinExcl = true := by
  unfold esConflictoCompetencia6B at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩ := h
  exact ⟨h1, h2, h3, todasUnidadesVigentes6B_sound anclasA h4, todasUnidadesVigentes6B_sound anclasB h5,
         h6, h7, h8, h9⟩

theorem esTechoSucresSubcentavo6B_sound
    (nLey : Norma) (idxLey : Nat) (idLey : String)
    (nComf : Norma) (idxComf : Nat) (idComf : String)
    (topeSucres tasa : Nat) (modTecho : Bool)
    (h : esTechoSucresSubcentavo6B nLey idxLey idLey nComf idxComf idComf topeSucres tasa modTecho = true) :
    (∃ u1, nLey.unidades[idxLey]? = some u1 ∧ u1.id = idLey ∧ u1.estado = .vigente) ∧
    (∃ u2, nComf.unidades[idxComf]? = some u2 ∧ u2.id = idComf ∧ u2.estado = .vigente) ∧
    tasa = 25000 ∧ topeSucres > 0 ∧
    (∀ c : Nat, c ≥ 1 → (tasa / 100) * c > topeSucres) ∧
    modTecho = true := by
  unfold esTechoSucresSubcentavo6B at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := h
  refine ⟨unidadConEstadoEn6_sound nLey idxLey idLey .vigente h1,
          unidadConEstadoEn6_sound nComf idxComf idComf .vigente h2,
          h3, h4, ?_, h6⟩
  intro c hc
  have hle : tasa / 100 ≤ (tasa / 100) * c := Nat.le_mul_of_pos_right (tasa / 100) hc
  exact Nat.lt_of_lt_of_le h5 hle

theorem esEscalafonBajoSBU6B_sound
    (anclasEsc anclasPiso : List (Norma × Nat × String))
    (multSmv smvCtvs sbuPiso : Nat) (creObl ctProh ct117 : Bool)
    (h : esEscalafonBajoSBU6B anclasEsc anclasPiso multSmv smvCtvs sbuPiso creObl ctProh ct117 = true) :
    anclasEsc.length = 7 ∧
    todosUnicosStr6 (anclasEsc.map (fun a => a.1.slug)) = true ∧
    anclasPiso.length = 5 ∧
    (∀ a ∈ anclasEsc, ∃ u, a.1.unidades[a.2.1]? = some u ∧ u.id = a.2.2 ∧ u.estado = .vigente) ∧
    (∀ b ∈ anclasPiso, ∃ u, b.1.unidades[b.2.1]? = some u ∧ u.id = b.2.2 ∧ u.estado = .vigente) ∧
    multSmv > 0 ∧ smvCtvs > 0 ∧ multSmv * smvCtvs < sbuPiso ∧
    creObl = true ∧ ctProh = true ∧ ct117 = true := by
  unfold esEscalafonBajoSBU6B at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩, h11⟩ := h
  exact ⟨h1, h2, h3, todasUnidadesVigentes6B_sound anclasEsc h4, todasUnidadesVigentes6B_sound anclasPiso h5,
         h6, h7, h8, h9, h10, h11⟩

theorem f6b_previos_170_suma : totalErroresPrevios170 = 170 := by
  decide +kernel

theorem f6b_ids_170_longitud : idsHistoricos170.length = 170 := by
  decide +kernel

theorem f6b_ids_170_ordenados_y_unicos : estrictamenteOrdenadaStr idsHistoricos170 = true := by
  decide +kernel
"""

    return base_6a.replace(marcador, "\n" + bloque_6b + marcador, 1)


def construir_cruces_transversales(cab: str, data_6b: dict, slug_a_shard: dict[str, str]) -> str:
    hallazgos = data_6b["hallazgos"]
    descartes = data_6b["candidatos_descartados"]

    shards: set[str] = set()
    for h in hallazgos:
        shards.add(slug_a_shard[h["ancla_primaria"]["norma"]])
        for ac in h["anclas_contraparte"]:
            shards.add(slug_a_shard[ac["norma"]])
        if "anclas_escalafon_7" in h:
            for ae in h["anclas_escalafon_7"]:
                shards.add(slug_a_shard[ae["norma"]])

    imports = "\n".join(f"import LeyesEc.Corpus.{sh}" for sh in sorted(shards))

    ids_nuevos = [h["id"] for h in hallazgos]
    claves_nuevas = [f"{h['norma']}:{h['articulo_id']}" for h in hallazgos]
    ids_descartes = [d["id"] for d in descartes]

    teos: list[str] = []
    for h in hallazgos:
        hid = h["id"]
        tname = f"f6b_{hid}_certificado"
        ap = h["ancla_primaria"]
        acs = h["anclas_contraparte"]
        pe = h["parametros_extraidos"]

        if hid == "PR6_01":
            a42, a224, a158 = acs[0], acs[1], acs[2]
            prop = (
                f"esConflictoPlazoPostCOA6B "
                f"«{ap['norma']}» {ap['indice_corpus']} {lean_str(ap['articulo_id'])} "
                f"«{a42['norma']}» {a42['indice_corpus']} {lean_str(a42['articulo_id'])} "
                f"«{a224['norma']}» {a224['indice_corpus']} {lean_str(a224['articulo_id'])} "
                f"«{a158['norma']}» {a158['indice_corpus']} {lean_str(a158['articulo_id'])} "
                f"{pe['anio_codificacion_loei']} {pe['anio_coa']} {pe['dias_loei']} {pe['dias_coa']} "
                f"{lean_bool(pe['coa_exclusivo'])} {lean_bool(pe['loei_usa_plazo_dias'])} "
                f"{lean_bool(pe['coa_prohibe_plazo_dias'])} = true"
            )
        elif hid == "PR6_02":
            a90, a92, a306 = acs[0], acs[1], acs[2]
            tm = h["testigo_modelo"]
            relojes_div = (
                pe["reloj_91_efectivo"]
                and pe["reloj_90_notificacion"]
                and pe["reloj_92_notificacion"]
                and pe["reloj_cogep306_notificacion"]
            )
            prop = (
                f"esConflictoDiesAQuo6B "
                f"«{ap['norma']}» {ap['indice_corpus']} {lean_str(ap['articulo_id'])} "
                f"«{a90['norma']}» {a90['indice_corpus']} {lean_str(a90['articulo_id'])} "
                f"«{a92['norma']}» {a92['indice_corpus']} {lean_str(a92['articulo_id'])} "
                f"«{a306['norma']}» {a306['indice_corpus']} {lean_str(a306['articulo_id'])} "
                f"{pe['dias_losep91']} {pe['dias_losep90']} {pe['dias_losep92']} {pe['dias_cogep306']} "
                f"{tm['t_notificacion']} {tm['t_demanda']} {lean_bool(relojes_div)} = true"
            )
        elif hid == "DF6_01":
            a_comf, a_ct = acs[0], acs[1]
            prop = (
                f"esConflictoUnidadSMV6B "
                f"«{ap['norma']}» {ap['indice_corpus']} {lean_str(ap['articulo_id'])} "
                f"«{a_comf['norma']}» {a_comf['indice_corpus']} {lean_str(a_comf['articulo_id'])} "
                f"«{a_ct['norma']}» {a_ct['indice_corpus']} {lean_str(a_ct['articulo_id'])} "
                f"{pe['smv_comf_centavos']} {pe['smv_ct_centavos']} {pe['sbu_referencia_centavos']} "
                f"{lean_bool(pe['lc_alcance_general'])} {lean_bool(pe['lc_equipara_sbu'])} "
                f"{lean_bool(pe['comf_alcance_general'])} {lean_bool(pe['ct_alcance_general'])} = true"
            )
        elif hid == "DF6_02":
            a45, a71, a168 = acs[0], acs[1], acs[2]
            prop = (
                f"esConflictoHabilitacionPrescripcion6B "
                f"«{ap['norma']}» {ap['indice_corpus']} {lean_str(ap['articulo_id'])} "
                f"«{a45['norma']}» {a45['indice_corpus']} {lean_str(a45['articulo_id'])} "
                f"«{a71['norma']}» {a71['indice_corpus']} {lean_str(a71['articulo_id'])} "
                f"«{a168['norma']}» {a168['indice_corpus']} {lean_str(a168['articulo_id'])} "
                f"{lean_bool(pe['inc1_solo_especialistas'])} {lean_bool(pe['inc2_habilita_tercer_nivel'])} "
                f"{lean_bool(pe['art45_solo_psiquiatras'])} {lean_bool(pe['art71_sanciona_art49'])} "
                f"{lean_bool(pe['los168_faculta_medicos'])} = true"
            )
        elif hid == "CM6_01":
            anclas_a = [ap, acs[6], acs[7]]
            anclas_b = acs[:6]
            excl_a = pe["deporte_facultad_exclusiva"] and pe["deporte_potestad_intervencion"]
            solape = pe["deporte_derecho_privado_sfl"] and pe["ts_incluye_todas_privadas_sfl"]
            atrib_b = (
                pe["ts_seps_control_e_intervencion"]
                and pe["ts_dr1_control_administrativo_seps"]
                and pe["ts_dr2_incluye_clubes_y_fines_deportivos"]
            )
            sin_excl = (not pe["ts_excluye_organizaciones_deportivas"]) and pe["ts_dg9_exige_competencia_transferida"]
            prop = (
                f"esConflictoCompetencia6B "
                f"{_ancla_list_lean(anclas_a)} {_ancla_list_lean(anclas_b)} "
                f"{lean_bool(excl_a)} {lean_bool(solape)} {lean_bool(atrib_b)} {lean_bool(sin_excl)} = true"
            )
        elif hid in ("MN6_01", "MN6_02"):
            a_comf = acs[0]
            prop = (
                f"esTechoSucresSubcentavo6B "
                f"«{ap['norma']}» {ap['indice_corpus']} {lean_str(ap['articulo_id'])} "
                f"«{a_comf['norma']}» {a_comf['indice_corpus']} {lean_str(a_comf['articulo_id'])} "
                f"{pe['tope_sucres']} {pe['tasa_sucres_por_usd']} "
                f"{lean_bool(pe['tiene_modalidad_techo'])} = true"
            )
        elif hid == "MN6_03":
            anclas_esc = h["anclas_escalafon_7"]
            anclas_piso = acs
            prop = (
                f"esEscalafonBajoSBU6B "
                f"{_ancla_list_lean(anclas_esc)} {_ancla_list_lean(anclas_piso)} "
                f"{pe['multiplicador_smv']} {pe['smv_centavos']} {pe['piso_sbu_referencia_centavos']} "
                f"{lean_bool(pe['cre_salario_basico_obligatorio'])} "
                f"{lean_bool(pe['ct81_prohibe_inferior_minimo'])} "
                f"{lean_bool(pe['ct117_sbu'])} = true"
            )
        else:
            raise RuntimeError(f"ID 6B no soportado: {hid}")

        teos.append(f"theorem {tname} :\n    {prop} := by\n  decide +kernel")

    ids_n_lines = ",\n".join(f"  {lean_str(x)}" for x in ids_nuevos)
    claves_n_lines = ",\n".join(f"  {lean_str(x)}" for x in claves_nuevas)
    ids_d_lines = ",\n".join(f"  {lean_str(x)}" for x in ids_descartes)
    teos_block = "\n\n".join(teos)

    n_tot = len(ids_nuevos)
    n_f1 = sum(1 for x in ids_nuevos if x.startswith("PR6_"))
    n_f2 = sum(1 for x in ids_nuevos if x.startswith("DF6_"))
    n_f3 = sum(1 for x in ids_nuevos if x.startswith("CM6_"))
    n_f4 = sum(1 for x in ids_nuevos if x.startswith("MN6_"))
    n_acum = 170 + n_tot
    n_desc = len(ids_descartes)

    return f"""{cab}
import LeyesEc.Fase6.Base6
{imports}

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Fase6
open LeyesEc LeyesEc.Corpus

/-- Catálogo completo de los {n_tot} nuevos identificadores certificados en Fase 6B (`PR6_01`–`MN6_03`). -/
def idsNuevos6B : List String := [
{ids_n_lines}
]

/-- Claves primarias canónicas `(norma:articulo_id)` de los {n_tot} hallazgos certificados en Fase 6B. -/
def clavesNuevas6B : List String := [
{claves_n_lines}
]

/-- Catálogo de los {n_desc} descartes auditados y documentados en Fase 6B (`{ids_descartes[0]}`–`{ids_descartes[-1]}`). -/
def idsDescartes6B : List String := [
{ids_d_lines}
]

{teos_block}

theorem f6b_ids_nuevos_{n_tot}_longitud : idsNuevos6B.length = {n_tot} := by
  decide +kernel

theorem f6b_ids_nuevos_{n_tot}_unicos : todosUnicosStr6 idsNuevos6B = true := by
  decide +kernel

theorem f6b_claves_nuevas_{n_tot}_unicas :
    clavesNuevas6B.length = idsNuevos6B.length ∧ todosUnicosStr6 clavesNuevas6B = true := by
  decide +kernel

theorem f6b_sin_solape_ids_170 : sinSolapeStr6 idsNuevos6B idsHistoricos170 = true := by
  decide +kernel

theorem f6b_desglose_frentes_{n_f1}_{n_f2}_{n_f3}_{n_f4} :
    (idsNuevos6B.filter (fun s => s.startsWith "PR6_")).length = {n_f1} ∧
    (idsNuevos6B.filter (fun s => s.startsWith "DF6_")).length = {n_f2} ∧
    (idsNuevos6B.filter (fun s => s.startsWith "CM6_")).length = {n_f3} ∧
    (idsNuevos6B.filter (fun s => s.startsWith "MN6_")).length = {n_f4} := by
  decide +kernel

theorem f6b_total_acumulado_{n_acum} : totalErroresPrevios170 + idsNuevos6B.length = {n_acum} := by
  decide +kernel

theorem f6b_descartes_{n_desc}_unicos :
    idsDescartes6B.length = {n_desc} ∧ todosUnicosStr6 idsDescartes6B = true := by
  decide +kernel

end LeyesEc.Fase6
"""


def construir_fase6_agregador(cab: str) -> str:
    return f"""{cab}
import LeyesEc.Fase6.Base6
import LeyesEc.Fase6.DerivaYReboteCC
import LeyesEc.Fase6.CrucesTransversales
"""


def construir_axiomas(cab: str, teoremas: list[str]) -> str:
    lines = "\n".join(f"#print axioms {t}" for t in teoremas)
    return f"""{cab}
import LeyesEc.Fase6

{lines}
"""


def _imports_para_slugs(slugs: list[str], slug_a_shard: dict[str, str]) -> str:
    shards = sorted({slug_a_shard[s] for s in slugs})
    return "\n".join(["import LeyesEc.Fase6", *(f"import LeyesEc.Corpus.{sh}" for sh in shards)])


def construir_control_completo(
    cab: str,
    teoremas: list[str],
    data_6a: dict,
    data_6b: dict,
    slug_a_shard: dict[str, str],
    root: pathlib.Path,
    total_sembradas_6b: int,
) -> str:
    control_6a = gf6a.construir_control(cab, [], data_6a, slug_a_shard, root)
    marcador_6a = "-- Contrapruebas positivas exactas (1-a-1) de las 19 pruebas sembradas negativas de Fase 6A"
    check_req(marcador_6a in control_6a, "No se encontró bloque de contrapruebas 6A")
    bloque_controles_6a = control_6a[control_6a.index(marcador_6a):].strip()

    by_id = {h["id"]: h for h in data_6b["hallazgos"]}
    pr1 = by_id["PR6_01"]
    pr2 = by_id["PR6_02"]
    df1 = by_id["DF6_01"]
    df2 = by_id["DF6_02"]
    cm1 = by_id["CM6_01"]
    mn1 = by_id["MN6_01"]
    mn2 = by_id["MN6_02"]
    mn3 = by_id["MN6_03"]
    n_acum = data_6b["resumen"]["total_acumulado_certificado"]

    shards: set[str] = set()
    for m in re.finditer(r"^import LeyesEc\.Corpus\.(C\d+)", control_6a, re.M):
        shards.add(m.group(1))
    for h in data_6b["hallazgos"]:
        shards.add(slug_a_shard[h["ancla_primaria"]["norma"]])
        for ac in h["anclas_contraparte"]:
            shards.add(slug_a_shard[ac["norma"]])
        if "anclas_escalafon_7" in h:
            for ae in h["anclas_escalafon_7"]:
                shards.add(slug_a_shard[ae["norma"]])

    imps = "\n".join(["import LeyesEc.Fase6", *(f"import LeyesEc.Corpus.{sh}" for sh in sorted(shards))])
    checks = "\n".join(f"#check {t}" for t in teoremas)

    pr1_p, pr1_c = pr1["ancla_primaria"], pr1["anclas_contraparte"]
    pr2_p, pr2_c = pr2["ancla_primaria"], pr2["anclas_contraparte"]
    pr2_tm = pr2["testigo_modelo"]
    df1_p, df1_c = df1["ancla_primaria"], df1["anclas_contraparte"]
    df2_p, df2_c = df2["ancla_primaria"], df2["anclas_contraparte"]
    cm1_a = [cm1["ancla_primaria"], cm1["anclas_contraparte"][6], cm1["anclas_contraparte"][7]]
    cm1_b = cm1["anclas_contraparte"][:6]
    mn1_p, mn1_c = mn1["ancla_primaria"], mn1["anclas_contraparte"][0]
    mn2_p, mn2_c = mn2["ancla_primaria"], mn2["anclas_contraparte"][0]
    mn3_esc, mn3_piso = mn3["anclas_escalafon_7"], mn3["anclas_contraparte"]

    return f"""{cab}
{imps}

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

{checks}

{bloque_controles_6a}

-- Contrapruebas positivas base que cubren las {total_sembradas_6b} pruebas sembradas negativas de Fase 6B
example : unidadConEstadoEn6 «{pr1_p['norma']}» {pr1_p['indice_corpus']} {lean_str(pr1_p['articulo_id'])} .vigente = true := by
  decide +kernel

example : sinSolapeStr6 idsNuevos6B idsHistoricos170 = true := by
  decide +kernel

example : todosUnicosStr6 clavesNuevas6B = true := by
  decide +kernel

example : esConflictoPlazoPostCOA6B «{pr1_p['norma']}» {pr1_p['indice_corpus']} {lean_str(pr1_p['articulo_id'])} «{pr1_c[0]['norma']}» {pr1_c[0]['indice_corpus']} {lean_str(pr1_c[0]['articulo_id'])} «{pr1_c[1]['norma']}» {pr1_c[1]['indice_corpus']} {lean_str(pr1_c[1]['articulo_id'])} «{pr1_c[2]['norma']}» {pr1_c[2]['indice_corpus']} {lean_str(pr1_c[2]['articulo_id'])} 2024 2017 30 10 true true true = true := by
  decide +kernel

example : esConflictoDiesAQuo6B «{pr2_p['norma']}» {pr2_p['indice_corpus']} {lean_str(pr2_p['articulo_id'])} «{pr2_c[0]['norma']}» {pr2_c[0]['indice_corpus']} {lean_str(pr2_c[0]['articulo_id'])} «{pr2_c[1]['norma']}» {pr2_c[1]['indice_corpus']} {lean_str(pr2_c[1]['articulo_id'])} «{pr2_c[2]['norma']}» {pr2_c[2]['indice_corpus']} {lean_str(pr2_c[2]['articulo_id'])} 90 90 90 90 {pr2_tm['t_notificacion']} {pr2_tm['t_demanda']} true = true := by
  decide +kernel

example : esConflictoUnidadSMV6B «{df1_p['norma']}» {df1_p['indice_corpus']} {lean_str(df1_p['articulo_id'])} «{df1_c[0]['norma']}» {df1_c[0]['indice_corpus']} {lean_str(df1_c[0]['articulo_id'])} «{df1_c[1]['norma']}» {df1_c[1]['indice_corpus']} {lean_str(df1_c[1]['articulo_id'])} 400 400 46000 true true true true = true := by
  decide +kernel

example : esConflictoHabilitacionPrescripcion6B «{df2_p['norma']}» {df2_p['indice_corpus']} {lean_str(df2_p['articulo_id'])} «{df2_c[0]['norma']}» {df2_c[0]['indice_corpus']} {lean_str(df2_c[0]['articulo_id'])} «{df2_c[1]['norma']}» {df2_c[1]['indice_corpus']} {lean_str(df2_c[1]['articulo_id'])} «{df2_c[2]['norma']}» {df2_c[2]['indice_corpus']} {lean_str(df2_c[2]['articulo_id'])} true true true true true = true := by
  decide +kernel

example : esConflictoCompetencia6B {_ancla_list_lean(cm1_a)} {_ancla_list_lean(cm1_b)} true true true true = true := by
  decide +kernel

example : esTechoSucresSubcentavo6B «{mn1_p['norma']}» {mn1_p['indice_corpus']} {lean_str(mn1_p['articulo_id'])} «{mn1_c['norma']}» {mn1_c['indice_corpus']} {lean_str(mn1_c['articulo_id'])} 5 25000 true = true := by
  decide +kernel

example : esTechoSucresSubcentavo6B «{mn2_p['norma']}» {mn2_p['indice_corpus']} {lean_str(mn2_p['articulo_id'])} «{mn2_c['norma']}» {mn2_c['indice_corpus']} {lean_str(mn2_c['articulo_id'])} 30 25000 true = true := by
  decide +kernel

example : esEscalafonBajoSBU6B {_ancla_list_lean(mn3_esc)} {_ancla_list_lean(mn3_piso)} 12 400 46000 true true true = true := by
  decide +kernel

example : totalErroresPrevios170 + idsNuevos6B.length = {n_acum} := by
  decide +kernel
"""


def construir_sembradas_6b(
    cab: str,
    data_6b: dict,
    slug_a_shard: dict[str, str],
) -> dict[str, str]:
    """Construye 22 pruebas sembradas negativas aisladas de Fase 6B (todas deben fallar en kernel)."""
    by_id = {h["id"]: h for h in data_6b["hallazgos"]}
    pr1 = by_id["PR6_01"]
    pr2 = by_id["PR6_02"]
    df1 = by_id["DF6_01"]
    df2 = by_id["DF6_02"]
    cm1 = by_id["CM6_01"]
    mn1 = by_id["MN6_01"]
    mn2 = by_id["MN6_02"]
    mn3 = by_id["MN6_03"]
    n_acum = data_6b["resumen"]["total_acumulado_certificado"]
    n_falso = n_acum - 1

    pr1_p, pr1_c = pr1["ancla_primaria"], pr1["anclas_contraparte"]
    pr2_p, pr2_c = pr2["ancla_primaria"], pr2["anclas_contraparte"]
    pr2_tm = pr2["testigo_modelo"]
    df1_p, df1_c = df1["ancla_primaria"], df1["anclas_contraparte"]
    df2_p, df2_c = df2["ancla_primaria"], df2["anclas_contraparte"]
    cm1_a = [cm1["ancla_primaria"], cm1["anclas_contraparte"][6], cm1["anclas_contraparte"][7]]
    cm1_b = cm1["anclas_contraparte"][:6]
    mn1_p, mn1_c = mn1["ancla_primaria"], mn1["anclas_contraparte"][0]
    mn2_p, mn2_c = mn2["ancla_primaria"], mn2["anclas_contraparte"][0]
    mn3_esc, mn3_piso = mn3["anclas_escalafon_7"], mn3["anclas_contraparte"]

    cm1_b_mut_dr1 = [
        *(_ancla_tuple_lean(a) for a in cm1_b[:4]),
        f'(mutarEstadoUnidad6 «{cm1_b[4]["norma"]}» {lean_str(cm1_b[4]["articulo_id"])} .derogado, {cm1_b[4]["indice_corpus"]}, {lean_str(cm1_b[4]["articulo_id"])})',
        _ancla_tuple_lean(cm1_b[5]),
    ]
    cm1_b_mut_dr1_str = "[" + ", ".join(cm1_b_mut_dr1) + "]"

    mn3_esc_mut0 = [
        f'(mutarEstadoUnidad6 «{mn3_esc[0]["norma"]}» {lean_str(mn3_esc[0]["articulo_id"])} .derogado, {mn3_esc[0]["indice_corpus"]}, {lean_str(mn3_esc[0]["articulo_id"])})',
        *(_ancla_tuple_lean(a) for a in mn3_esc[1:]),
    ]
    mn3_esc_mut0_str = "[" + ", ".join(mn3_esc_mut0) + "]"
    mn3_esc_dup = [mn3_esc[0], mn3_esc[0], *mn3_esc[2:]]
    mn3_slugs = [a["norma"] for a in mn3_esc] + [a["norma"] for a in mn3_piso]

    specs: tuple[tuple[str, str, str, str], ...] = (
        (
            "sembrada-fase6b-ancla-inventada-loei.lean",
            _imports_para_slugs([pr1_p["norma"]], slug_a_shard),
            "Intenta anclar un artículo inexistente en la LOEI (debe fallar).",
            f'unidadConEstadoEn6 «{pr1_p["norma"]}» {pr1_p["indice_corpus"]} "art-9999" .vigente = true',
        ),
        (
            "sembrada-fase6b-dedup-colision-id-170-ds10.lean",
            "import LeyesEc.Fase6",
            "Inyecta un ID de Fase 6A (`DS10`) en `idsNuevos6B` y afirma 0 solape contra `idsHistoricos170` (debe fallar).",
            'sinSolapeStr6 ("DS10" :: idsNuevos6B) idsHistoricos170 = true',
        ),
        (
            "sembrada-fase6b-dedup-colision-id-170-cc6.lean",
            "import LeyesEc.Fase6",
            "Inyecta un ID de Fase 6A (`CC6_04`) en `idsNuevos6B` y afirma 0 solape contra `idsHistoricos170` (debe fallar).",
            'sinSolapeStr6 ("CC6_04" :: idsNuevos6B) idsHistoricos170 = true',
        ),
        (
            "sembrada-fase6b-dedup-colision-clave-6b.lean",
            "import LeyesEc.Fase6",
            "Inyecta una clave primaria duplicada en `clavesNuevas6B` y afirma unicidad (debe fallar).",
            f'todosUnicosStr6 ({lean_str(pr1["norma"] + ":" + pr1["articulo_id"])} :: clavesNuevas6B) = true',
        ),
        (
            "sembrada-fase6b-pr6-01-loei-derogado.lean",
            _imports_para_slugs([pr1_p["norma"], pr1_c[0]["norma"]], slug_a_shard),
            "Muta `LOEI:art-175` a `.derogado` e intenta certificar `PR6_01` (debe fallar).",
            f'esConflictoPlazoPostCOA6B (mutarEstadoUnidad6 «{pr1_p["norma"]}» {lean_str(pr1_p["articulo_id"])} .derogado) {pr1_p["indice_corpus"]} {lean_str(pr1_p["articulo_id"])} «{pr1_c[0]["norma"]}» {pr1_c[0]["indice_corpus"]} {lean_str(pr1_c[0]["articulo_id"])} «{pr1_c[1]["norma"]}» {pr1_c[1]["indice_corpus"]} {lean_str(pr1_c[1]["articulo_id"])} «{pr1_c[2]["norma"]}» {pr1_c[2]["indice_corpus"]} {lean_str(pr1_c[2]["articulo_id"])} 2024 2017 30 10 true true true = true',
        ),
        (
            "sembrada-fase6b-pr6-01-frontera-plazos-iguales.lean",
            _imports_para_slugs([pr1_p["norma"], pr1_c[0]["norma"]], slug_a_shard),
            "Alinea el plazo LOEI a `10` días igual al COA (`diasEsp = diasCoa`) en `PR6_01` (debe fallar).",
            f'esConflictoPlazoPostCOA6B «{pr1_p["norma"]}» {pr1_p["indice_corpus"]} {lean_str(pr1_p["articulo_id"])} «{pr1_c[0]["norma"]}» {pr1_c[0]["indice_corpus"]} {lean_str(pr1_c[0]["articulo_id"])} «{pr1_c[1]["norma"]}» {pr1_c[1]["indice_corpus"]} {lean_str(pr1_c[1]["articulo_id"])} «{pr1_c[2]["norma"]}» {pr1_c[2]["indice_corpus"]} {lean_str(pr1_c[2]["articulo_id"])} 2024 2017 10 10 true true true = true',
        ),
        (
            "sembrada-fase6b-pr6-01-pre-coa-rechazado.lean",
            _imports_para_slugs([pr1_p["norma"], pr1_c[0]["norma"]], slug_a_shard),
            "Inyecta año igual al COA (`2017 = 2017`) para probar desigualdad estricta post-COA en `PR6_01` (debe fallar).",
            f'esConflictoPlazoPostCOA6B «{pr1_p["norma"]}» {pr1_p["indice_corpus"]} {lean_str(pr1_p["articulo_id"])} «{pr1_c[0]["norma"]}» {pr1_c[0]["indice_corpus"]} {lean_str(pr1_c[0]["articulo_id"])} «{pr1_c[1]["norma"]}» {pr1_c[1]["indice_corpus"]} {lean_str(pr1_c[1]["articulo_id"])} «{pr1_c[2]["norma"]}» {pr1_c[2]["indice_corpus"]} {lean_str(pr1_c[2]["articulo_id"])} 2017 2017 30 10 true true true = true',
        ),
        (
            "sembrada-fase6b-pr6-02-relojes-alineados.lean",
            _imports_para_slugs([pr2_p["norma"], pr2_c[2]["norma"]], slug_a_shard),
            "Fija `relojesDivergen = false` en `PR6_02` e intenta certificar conflicto de dies a quo (debe fallar).",
            f'esConflictoDiesAQuo6B «{pr2_p["norma"]}» {pr2_p["indice_corpus"]} {lean_str(pr2_p["articulo_id"])} «{pr2_c[0]["norma"]}» {pr2_c[0]["indice_corpus"]} {lean_str(pr2_c[0]["articulo_id"])} «{pr2_c[1]["norma"]}» {pr2_c[1]["indice_corpus"]} {lean_str(pr2_c[1]["articulo_id"])} «{pr2_c[2]["norma"]}» {pr2_c[2]["indice_corpus"]} {lean_str(pr2_c[2]["articulo_id"])} 90 90 90 90 {pr2_tm["t_notificacion"]} {pr2_tm["t_demanda"]} false = true',
        ),
        (
            "sembrada-fase6b-pr6-02-notif-inmediata-cero.lean",
            _imports_para_slugs([pr2_p["norma"], pr2_c[2]["norma"]], slug_a_shard),
            "Fija notificación simultánea (`tNotif = 0`) donde ambos relojes coinciden en `PR6_02` (debe fallar).",
            f'esConflictoDiesAQuo6B «{pr2_p["norma"]}» {pr2_p["indice_corpus"]} {lean_str(pr2_p["articulo_id"])} «{pr2_c[0]["norma"]}» {pr2_c[0]["indice_corpus"]} {lean_str(pr2_c[0]["articulo_id"])} «{pr2_c[1]["norma"]}» {pr2_c[1]["indice_corpus"]} {lean_str(pr2_c[1]["articulo_id"])} «{pr2_c[2]["norma"]}» {pr2_c[2]["indice_corpus"]} {lean_str(pr2_c[2]["articulo_id"])} 90 90 90 90 0 {pr2_tm["t_demanda"]} true = true',
        ),
        (
            "sembrada-fase6b-df6-01-sin-alcance-general.lean",
            _imports_para_slugs([df1_p["norma"], df1_c[0]["norma"], df1_c[1]["norma"]], slug_a_shard),
            "Suprime alcance general (`lcAlcanceGeneral = false`) en `DF6_01` (debe fallar).",
            f'esConflictoUnidadSMV6B «{df1_p["norma"]}» {df1_p["indice_corpus"]} {lean_str(df1_p["articulo_id"])} «{df1_c[0]["norma"]}» {df1_c[0]["indice_corpus"]} {lean_str(df1_c[0]["articulo_id"])} «{df1_c[1]["norma"]}» {df1_c[1]["indice_corpus"]} {lean_str(df1_c[1]["articulo_id"])} 400 400 46000 false true true true = true',
        ),
        (
            "sembrada-fase6b-df6-01-valores-iguales.lean",
            _imports_para_slugs([df1_p["norma"], df1_c[0]["norma"], df1_c[1]["norma"]], slug_a_shard),
            "Iguala `sbuRefCtvs = smvComfCtvs = 400` para probar desigualdad estricta en `DF6_01` (debe fallar).",
            f'esConflictoUnidadSMV6B «{df1_p["norma"]}» {df1_p["indice_corpus"]} {lean_str(df1_p["articulo_id"])} «{df1_c[0]["norma"]}» {df1_c[0]["indice_corpus"]} {lean_str(df1_c[0]["articulo_id"])} «{df1_c[1]["norma"]}» {df1_c[1]["indice_corpus"]} {lean_str(df1_c[1]["articulo_id"])} 400 400 400 true true true true = true',
        ),
        (
            "sembrada-fase6b-df6-02-sin-exclusividad-inc1.lean",
            _imports_para_slugs([df2_p["norma"], df2_c[2]["norma"]], slug_a_shard),
            "Suprime exclusividad del inciso 1 (`inc1SoloEspecialistas = false`) en `DF6_02` (debe fallar).",
            f'esConflictoHabilitacionPrescripcion6B «{df2_p["norma"]}» {df2_p["indice_corpus"]} {lean_str(df2_p["articulo_id"])} «{df2_c[0]["norma"]}» {df2_c[0]["indice_corpus"]} {lean_str(df2_c[0]["articulo_id"])} «{df2_c[1]["norma"]}» {df2_c[1]["indice_corpus"]} {lean_str(df2_c[1]["articulo_id"])} «{df2_c[2]["norma"]}» {df2_c[2]["indice_corpus"]} {lean_str(df2_c[2]["articulo_id"])} false true true true true = true',
        ),
        (
            "sembrada-fase6b-cm6-01-con-exclusion-expresa.lean",
            _imports_para_slugs([cm1_a[0]["norma"], cm1_b[0]["norma"]], slug_a_shard),
            "Supone exclusión expresa de organizaciones deportivas (`sinExclusionExpresa = false`) en `CM6_01` (debe fallar).",
            f'esConflictoCompetencia6B {_ancla_list_lean(cm1_a)} {_ancla_list_lean(cm1_b)} true true true false = true',
        ),
        (
            "sembrada-fase6b-cm6-01-misma-norma-rechazada.lean",
            _imports_para_slugs([cm1_a[0]["norma"]], slug_a_shard),
            "Inyecta la misma ley en ambos lados de `esConflictoCompetencia6B` para probar `sinSolapeStr6` (debe fallar).",
            f'esConflictoCompetencia6B {_ancla_list_lean(cm1_a)} {_ancla_list_lean(cm1_a)} true true true true = true',
        ),
        (
            "sembrada-fase6b-cm6-01-ts-dr1-derogada.lean",
            _imports_para_slugs([cm1_a[0]["norma"], cm1_b[0]["norma"]], slug_a_shard),
            "Muta `Transparencia Social:disposicion-reformatoria-primera` a `.derogado` en `CM6_01` (debe fallar).",
            f'esConflictoCompetencia6B {_ancla_list_lean(cm1_a)} {cm1_b_mut_dr1_str} true true true true = true',
        ),
        (
            "sembrada-fase6b-mn6-01-frontera-un-centavo-250.lean",
            _imports_para_slugs([mn1_p["norma"], mn1_c["norma"]], slug_a_shard),
            "Prueba frontera exacta `250 sucres = USD 0,01` (ya satisfacible en centavos) en `MN6_01` (debe fallar).",
            f'esTechoSucresSubcentavo6B «{mn1_p["norma"]}» {mn1_p["indice_corpus"]} {lean_str(mn1_p["articulo_id"])} «{mn1_c["norma"]}» {mn1_c["indice_corpus"]} {lean_str(mn1_c["articulo_id"])} 250 25000 true = true',
        ),
        (
            "sembrada-fase6b-mn6-02-sin-modalidad-techo.lean",
            _imports_para_slugs([mn2_p["norma"], mn2_c["norma"]], slug_a_shard),
            "Desactiva `tieneModalidadTecho = false` (piso en lugar de techo) en `MN6_02` (debe fallar).",
            f'esTechoSucresSubcentavo6B «{mn2_p["norma"]}» {mn2_p["indice_corpus"]} {lean_str(mn2_p["articulo_id"])} «{mn2_c["norma"]}» {mn2_c["indice_corpus"]} {lean_str(mn2_c["articulo_id"])} 30 25000 false = true',
        ),
        (
            "sembrada-fase6b-mn6-03-una-ley-derogada.lean",
            _imports_para_slugs(mn3_slugs, slug_a_shard),
            "Muta una de las 7 leyes de escalafón (Economistas art. 8) a `.derogado` en `MN6_03` (debe fallar).",
            f"esEscalafonBajoSBU6B {mn3_esc_mut0_str} {_ancla_list_lean(mn3_piso)} 12 400 46000 true true true = true",
        ),
        (
            "sembrada-fase6b-mn6-03-frontera-igual-sbu.lean",
            _imports_para_slugs(mn3_slugs, slug_a_shard),
            "Eleva el sueldo escalafonario a `115 * 400 = 46000` centavos (= 1 SBU exacto) en `MN6_03` (debe fallar).",
            f"esEscalafonBajoSBU6B {_ancla_list_lean(mn3_esc)} {_ancla_list_lean(mn3_piso)} 115 400 46000 true true true = true",
        ),
        (
            "sembrada-fase6b-mn6-03-solo-6-leyes.lean",
            _imports_para_slugs(mn3_slugs, slug_a_shard),
            "Omite una de las 7 leyes de escalafón (lista de 6) en `MN6_03` (debe fallar).",
            f"esEscalafonBajoSBU6B {_ancla_list_lean(mn3_esc[:6])} {_ancla_list_lean(mn3_piso)} 12 400 46000 true true true = true",
        ),
        (
            "sembrada-fase6b-mn6-03-ley-duplicada.lean",
            _imports_para_slugs(mn3_slugs, slug_a_shard),
            "Repite la misma ley de escalafón dentro de la lista de 7 para probar `todosUnicosStr6` en `MN6_03` (debe fallar).",
            f"esEscalafonBajoSBU6B {_ancla_list_lean(mn3_esc_dup)} {_ancla_list_lean(mn3_piso)} 12 400 46000 true true true = true",
        ),
        (
            f"sembrada-fase6b-acumulado-{n_falso}-falso.lean",
            "import LeyesEc.Fase6",
            f"Afirma un total acumulado incorrecto (`{n_falso}` en lugar de `{n_acum}`) (debe fallar).",
            f"totalErroresPrevios170 + idsNuevos6B.length = {n_falso}",
        ),
    )

    out: dict[str, str] = {}
    for fname, imps, desc, prop in specs:
        out[fname] = (
            f"{cab}\n"
            f"{imps}\n\n"
            f"open LeyesEc LeyesEc.Corpus LeyesEc.Fase6\n\n"
            f"-- Prueba sembrada negativa Fase 6B: {desc}\n"
            f"example : {prop} := by\n"
            f"  decide +kernel\n"
        )
    return out


def construir_informe_md(
    data_6b: dict,
    total_teoremas_f6: int,
    nuevos_teoremas_6b: int,
    total_sembradas_6b: int,
) -> str:
    res = data_6b["resumen"]
    tel = data_6b["telemetria_barrido_420"]
    ded = data_6b["deduplicacion"]
    corp = data_6b["corpus"]
    hallazgos = data_6b["hallazgos"]
    descartes = data_6b["candidatos_descartados"]

    def esc_md(s: str) -> str:
        return s.replace("|", "\\|").replace("\n", " ").strip()

    f1 = [h for h in hallazgos if h["id"].startswith("PR6_")]
    f2 = [h for h in hallazgos if h["id"].startswith("DF6_")]
    f3 = [h for h in hallazgos if h["id"].startswith("CM6_")]
    f4 = [h for h in hallazgos if h["id"].startswith("MN6_")]

    lines: list[str] = [
        "# Informe Sectorial — Fase 6B: Cruces Transversales en las 420 Leyes Vigentes",
        "",
        "## 1. Resumen ejecutivo y métricas verificadas",
        "",
        f"- **Corpus auditado:** `{corp['total_normas']}/420` leyes vigentes (`{_fmt_es(corp['total_unidades'])}` unidades: `{_fmt_es(corp['estados_unidades']['vigente'])}` vigentes, `{_fmt_es(corp['estados_unidades']['derogado'])}` derogadas, `{corp['estados_unidades']['inconstitucional']}` inconstitucionales, `{corp['estados_unidades']['modulado']}` moduladas).",
        f"- **Huellas SHA-256:** `corpus/normas.jsonl = {corp['huella_normas_jsonl']}`, `corpus/articulos/*.jsonl = {corp['huella_articulos_420']}`.",
        f"- **Nuevos errores reales certificados en Fase 6B:** **`{res['total_nuevos_fase6b']}`** (`{res['nuevos_frente1_prescripcion_caducidad']}` en Frente 1 — Prescripción/caducidad `PR6_01`–`PR6_02`, `{res['nuevos_frente2_definiciones']}` en Frente 2 — Definiciones `DF6_01`–`DF6_02`, `{res['nuevos_frente3_competencias']}` en Frente 3 — Competencias `CM6_01`, y `{res['nuevos_frente4_monetarias']}` en Frente 4 — Unidades monetarias `MN6_01`–`MN6_03`, con `MN6_03` consolidando 7 leyes vigentes de escalafón profesional en un solo hallazgo para evitar inflación de conteo).",
        f"- **Acumulado global certificado:** `{res['errores_previos_acumulados']} + {res['total_nuevos_fase6b']} =` **`{res['total_acumulado_certificado']}` errores reales** (`0` falsos positivos, `0` duplicados contra los `{ded['hallazgos_previos_verificados']}` históricos [`{ded['claves_historicas_previas_verificadas']}` claves], `0` regresiones contra los `{ded['descartados_historicos_totales']}` descartes históricos).",
        f"- **Descartes documentados en Fase 6B:** `{res['descartes_documentados_fase6b']}` (`{descartes[0]['id']}`–`{descartes[-1]['id']}`, incluyendo `D6B_19` retirado por auditoría adversarial independiente; acumulado histórico de descartes `{res['descartes_historicos_previos']} + {res['descartes_documentados_fase6b']} = {res['total_descartes_acumulados']}`).",
        f"- **Verificación formal Lean 4.36.0 + Z3 {data_6b['z3_version']}:** `{nuevos_teoremas_6b}` teoremas públicos nuevos de Fase 6B (`{total_teoremas_f6}` teoremas públicos acumulados en `LeyesEc.Fase6`, `100 %` auditados con `#print axioms`, `0 sorry`, `0 native_decide`, `0` axiomas custom), `{total_sembradas_6b}` pruebas sembradas negativas aisladas rechazadas en kernel y `{len(hallazgos)}/{len(hallazgos)}` pruebas de mutación negativa end-to-end en Z3 con testigos extraídos directamente desde `s_wit.model()`.",
        "",
        "### Telemetría del barrido transversal 420/420",
        "",
        "| Frente / Indicador | Artículos vigentes | Leyes |",
        "| --- | ---: | ---: |",
        f"| Frente 1 — Plazos de prescripción y caducidad | {tel['frente1_prescripcion_caducidad']['articulos_vigentes_barridos']} | {tel['frente1_prescripcion_caducidad']['leyes_con_plazos']} |",
        f"| Frente 2 — Artículos definitorios / glosarios | {tel['frente2_definiciones']['articulos_definitorios_vigentes_barridos']} | {tel['frente2_definiciones']['leyes_con_definiciones']} |",
        f"| Frente 3 — Competencias exclusivas o sancionatorias | {tel['frente3_competencias']['articulos_competencia_exclusiva_o_sancion_vigentes']} | {tel['frente3_competencias']['leyes_con_competencias']} |",
        f"| Frente 4 — Referencias vigentes a sucres | {tel['frente4_unidades_monetarias']['articulos_vigentes_sucres']} | {tel['frente4_unidades_monetarias']['leyes_sucres']} |",
        f"| Frente 4 — Referencias vigentes a SMV | {tel['frente4_unidades_monetarias']['articulos_vigentes_smv']} | {tel['frente4_unidades_monetarias']['leyes_smv']} |",
        f"| Frente 4 — Referencias vigentes a UVC | {tel['frente4_unidades_monetarias']['articulos_vigentes_uvc']} | {tel['frente4_unidades_monetarias']['leyes_uvc']} |",
        f"| Frente 4 — Referencias vigentes a SBU / RBU | {tel['frente4_unidades_monetarias']['articulos_vigentes_sbu_rbu']} | {tel['frente4_unidades_monetarias']['leyes_sbu_rbu']} |",
        "",
        f"## 2. Tabla consolidada de nuevos errores reales certificados ({len(hallazgos)} hallazgos)",
        "",
        "| ID | Frente | Norma y artículo primario (`.vigente`) | Contraparte(s) vigente(s) | Z3 (coherencia / testigo / mutación) | Explicación concisa |",
        "| --- | --- | --- | --- | --- | --- |",
    ]
    for h in hallazgos:
        contras = ", ".join(
            f"`{ac['norma']}:{ac['articulo_id']}`" for ac in h["anclas_contraparte"]
        )
        z3_col = f"`{h['z3_coherencia']}` / `{h['z3_testigo_conflicto']}` / `mut:OK`"
        lines.append(
            f"| `{h['id']}` | {esc_md(h['frente'])} | `{h['norma']}:{h['articulo_id']}` | "
            f"{contras} | {z3_col} | {esc_md(h['resumen'])} |"
        )

    secciones = [
        ("3", "Frente 1 — Plazos de prescripción y caducidad incompatibles", f1),
        ("4", "Frente 2 — Definiciones y habilitaciones legales contradictorias", f2),
        ("5", "Frente 3 — Competencias regulatorias o sancionatorias contradictorias", f3),
        ("6", "Frente 4 — Rezagos y contradicciones monetarias / de unidades", f4),
    ]
    for num, titulo, grupo in secciones:
        suf = "hallazgo" if len(grupo) == 1 else "hallazgos"
        lines.extend(["", f"## {num}. {titulo} ({len(grupo)} {suf})", ""])
        for h in grupo:
            ap = h["ancla_primaria"]
            lines.extend([
                f"### `{h['id']}` — `{ap['norma']}:{ap['articulo_id']}` (`{ap['titulo_norma']}`)",
                "",
                f"- **Resumen técnico:** {h['resumen']}",
                f"- **Ancla primaria verbatim (`.{ap['estado']}`, idx={ap['indice_corpus']}, sha256={ap['sha256_texto']}):** «{ap['cita_literal']}»",
            ])
            if "anclas_escalafon_7" in h:
                lines.append("- **Siete leyes vigentes de escalafón consolidadas en `MN6_03`:**")
                for ae in h["anclas_escalafon_7"]:
                    lines.append(
                        f"  - `{ae['norma']}:{ae['articulo_id']}` (`.{ae['estado']}`, idx={ae['indice_corpus']}): «{ae['cita_literal']}»"
                    )
            for ac in h["anclas_contraparte"]:
                lines.append(
                    f"- **Contraparte verbatim (`{ac['norma']}:{ac['articulo_id']}`, `.{ac['estado']}`, idx={ac['indice_corpus']}):** «{ac['cita_literal']}»"
                )
            lines.extend([
                f"- **Testigo Z3 5.5.0 (extraído de `s_wit.model()`):** `{json.dumps(h['testigo_modelo'], ensure_ascii=False, sort_keys=True)}` (coherencia `{h['z3_coherencia']}`, testigo `{h['z3_testigo_conflicto']}`).",
                f"- **Mutación negativa end-to-end:** {h['mutacion_negativa']['escenario']} → coherencia `{h['mutacion_negativa']['z3_coherencia']}`, testigo `{h['mutacion_negativa']['z3_testigo_conflicto']}`, certificado `{h['mutacion_negativa']['certificado']}`.",
                f"- **Teorema en kernel Lean 4:** `LeyesEc.Fase6.f6b_{h['id']}_certificado`.",
                "",
            ])

    lines.extend([
        f"## 7. Candidatos auditados y descartados ({descartes[0]['id']}–{descartes[-1]['id']}, {len(descartes)} descartes)",
        "",
        "| ID | Frente | Norma y unidad | Contraparte revisada | Categoría | Motivo del descarte |",
        "| --- | --- | --- | --- | --- | --- |",
    ])
    for d in descartes:
        lines.append(
            f"| `{d['id']}` | {esc_md(d['frente'])} | `{d['norma']}:{d['articulo_id']}` | "
            f"`{d['norma_contraparte']}:{d['articulo_contraparte']}` | `{d['motivo_clase']}` | {esc_md(d['motivo'])} |"
        )

    lines.extend([
        "",
        "## 8. Congelación y trazabilidad",
        "",
        "- **Capas congeladas preservadas (0 bytes modificados desde `3ae25ab2`):** `LeyesEc/Ejecutable/**`, `LeyesEc/Fase4/**`, `LeyesEc/Fase5/**`, `LeyesEc/Fase6/DerivaYReboteCC.lean`, todos los `lean/resultados/z3-*.json` previos e `informes/informe-maestro-420-leyes.md` (que se consolidará en el Bloque 6D). En `Base6.lean`, `Fase6.lean`, `fase6-axiomas.lean` y `fase6-control.lean` se preserva intacto el 100 % de Fase 6A.",
        f"- **Artefactos producidos en Fase 6B:** `lean/resultados/z3-f6-cruces-transversales.json`, `lean/LeyesEc/Fase6/CrucesTransversales.lean`, extensión de `lean/LeyesEc/Fase6/Base6.lean`, `lean/LeyesEc/Fase6.lean`, `lean/pruebas/fase6-axiomas.lean`, `lean/pruebas/fase6-control.lean`, `{total_sembradas_6b}` pruebas sembradas negativas `lean/pruebas/sembrada-fase6b-*.lean`, `scripts/auditar_fase6_cruces_transversales.py`, `scripts/generar_lean_fase6_cruces_transversales.py`, `scripts/test_fase6_cruces_transversales.py` e `informes/fase6b-cruces-transversales.md`.",
        "",
    ])
    return "\n".join(lines)


def generar_todo(root: pathlib.Path = ROOT, verificar: bool = False) -> dict:
    z3_6a = root / "lean" / "resultados" / "z3-f6-deriva-rebote.json"
    z3_6b = root / "lean" / "resultados" / "z3-f6-cruces-transversales.json"
    check_req(z3_6a.exists(), f"Falta {z3_6a}")
    check_req(z3_6b.exists(), f"Falta {z3_6b}; ejecute scripts/auditar_fase6_cruces_transversales.py primero.")

    data_6a = json.loads(z3_6a.read_text(encoding="utf-8"))
    data_6b = json.loads(z3_6b.read_text(encoding="utf-8"))

    huella_normas = data_6b["corpus"]["huella_normas_jsonl"]
    huella_420 = data_6b["corpus"]["huella_articulos_420"]
    check_req(
        huella_normas == data_6a["corpus"]["huella_normas_sha256_12"]
        and huella_420 == data_6a["corpus"]["huella_articulos420_sha256_12"],
        "Las huellas SHA-256 del corpus entre 6A y 6B no coinciden",
    )

    cab_6a = (
        f"-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ "
        f"(sha256 normas.jsonl: {huella_normas}, articulos420: {huella_420}). No editar a mano.\n"
    )
    cab_6b = (
        f"-- Generado por scripts/generar_lean_fase6_cruces_transversales.py desde corpus/ "
        f"(sha256 normas.jsonl: {huella_normas}, articulos420: {huella_420}). No editar a mano.\n"
    )

    slug_a_shard = gf6a.cargar_slug_a_shard(root)
    base6_txt = construir_base6_completo(cab_6a, data_6a, data_6b)
    deriva_path = root / "lean" / "LeyesEc" / "Fase6" / "DerivaYReboteCC.lean"
    check_req(deriva_path.exists(), f"Falta archivo congelado 6A: {deriva_path}")
    deriva_txt = deriva_path.read_text(encoding="utf-8")

    cruces_txt = construir_cruces_transversales(cab_6b, data_6b, slug_a_shard)
    fase6_txt = construir_fase6_agregador(cab_6b)

    teos_base = gf6a.extraer_teoremas_publicos(base6_txt, "LeyesEc.Fase6")
    teos_deriva = gf6a.extraer_teoremas_publicos(deriva_txt, "LeyesEc.Fase6")
    teos_cruces = gf6a.extraer_teoremas_publicos(cruces_txt, "LeyesEc.Fase6")
    teoremas = teos_base + teos_deriva + teos_cruces
    check_req(len(teoremas) == len(set(teoremas)), "Teoremas públicos duplicados en Fase 6")

    teos_6a_base = gf6a.extraer_teoremas_publicos(gf6a.construir_base6(cab_6a, data_6a), "LeyesEc.Fase6")
    nuevos_teos_6b = (len(teos_base) - len(teos_6a_base)) + len(teos_cruces)

    sembradas = construir_sembradas_6b(cab_6b, data_6b, slug_a_shard)
    axiomas_txt = construir_axiomas(cab_6b, teoremas)
    control_txt = construir_control_completo(cab_6b, teoremas, data_6a, data_6b, slug_a_shard, root, len(sembradas))
    informe_txt = construir_informe_md(data_6b, len(teoremas), nuevos_teos_6b, len(sembradas))

    archivos: dict[pathlib.Path, str] = {
        root / "lean" / "LeyesEc" / "Fase6" / "Base6.lean": base6_txt,
        root / "lean" / "LeyesEc" / "Fase6" / "CrucesTransversales.lean": cruces_txt,
        root / "lean" / "LeyesEc" / "Fase6.lean": fase6_txt,
        root / "lean" / "pruebas" / "fase6-axiomas.lean": axiomas_txt,
        root / "lean" / "pruebas" / "fase6-control.lean": control_txt,
        root / "informes" / "fase6b-cruces-transversales.md": informe_txt,
    }
    for fname, content in sembradas.items():
        archivos[root / "lean" / "pruebas" / fname] = content

    if verificar:
        for p, esperado in archivos.items():
            check_req(p.exists(), f"Falta archivo generado: {p.relative_to(root)}")
            actual = p.read_text(encoding="utf-8")
            check_req(actual == esperado, f"Archivo desincronizado: {p.relative_to(root)}")
        existentes_6b = {p.name for p in (root / "lean" / "pruebas").glob("sembrada-fase6b-*.lean")}
        esperadas_6b = set(sembradas.keys())
        check_req(existentes_6b == esperadas_6b, f"Sembradas 6B desincronizadas: extra={sorted(existentes_6b - esperadas_6b)}")
        print(
            f"  OK Fase 6B Lean + informe verificados: {len(teoremas)} teoremas públicos Fase 6 "
            f"(+{nuevos_teos_6b} nuevos 6B), {len(sembradas)} sembradas negativas 6B, {len(archivos)} archivos exactos"
        )
    else:
        pruebas_dir = root / "lean" / "pruebas"
        for old_p in pruebas_dir.glob("sembrada-fase6b-*.lean"):
            if old_p.name not in sembradas:
                old_p.unlink()
        for p, content in archivos.items():
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(content, encoding="utf-8")
        print(
            f"  OK generados {len(archivos)} archivos Fase 6B: {len(teoremas)} teoremas públicos Fase 6 "
            f"(+{nuevos_teos_6b} nuevos 6B), {len(sembradas)} sembradas negativas 6B"
        )

    return {
        "teoremas_publicos": teoremas,
        "nuevos_teoremas_6b": nuevos_teos_6b,
        "sembradas": sorted(sembradas.keys()),
        "total_archivos": len(archivos),
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="Generador Lean 4.36.0 e informe sectorial Fase 6B.")
    parser.add_argument("--verificar", action="store_true", help="Verifica byte a byte sin reescribir.")
    args = parser.parse_args()
    generar_todo(ROOT, verificar=args.verificar)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
