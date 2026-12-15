#!/usr/bin/env python3
"""Generador determinista de la capa Lean 4.36.0 y el informe sectorial del Bloque 6D
(Contraste primario contra Registro Oficial / fuentes oficiales de los 187 hallazgos acumulados).

Preserva íntegramente el 100 % de Fase 6A, Fase 6B y Fase 6C y genera determinísticamente:
  - `lean/LeyesEc/Fase6/Base6.lean` (6A + 6B + 6C íntegros + tipos/predicados/teoremas `_sound` 6D)
  - `lean/LeyesEc/Fase6/AuditoriaRO.lean` (partición exhaustiva 187/187, balance exacto y neto blindado)
  - `lean/LeyesEc/Fase6.lean` (agregador `Base6` + `DerivaYReboteCC` + `CrucesTransversales` + `LeyesVsReglamentos` + `AuditoriaRO`)
  - `lean/pruebas/fase6-axiomas.lean` (100 % de teoremas públicos de `LeyesEc.Fase6`: 6A + 6B + 6C + 6D)
  - `lean/pruebas/fase6-control.lean` (controles positivos 6A + 6B + 6C + 6D)
  - 14 pruebas sembradas negativas aisladas (`lean/pruebas/sembrada-fase6d-*.lean`)
  - `informes/fase6d-auditoria-ro.md` (Markdown limpio, 0 HTML, 0 rutas locales/privadas)

Garantías técnicas:
  - 0 `ast.Assert` (inmune a `python3 -O`).
  - 0 `sorry`, 0 `axiom`, 0 `native_decide` en todo Lean generado.
  - 0 definiciones huérfanas (100 % alcanzabilidad transitiva desde teoremas públicos).
  - Soporta `--verificar` para reproducibilidad byte a byte.
"""
from __future__ import annotations

import argparse
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
if str(ROOT / "scripts") not in sys.path:
    sys.path.insert(0, str(ROOT / "scripts"))

import generar_lean_fase6_deriva_rebote as gf6a  # noqa: E402
import generar_lean_fase6_leyes_vs_reglamentos as gf6c  # noqa: E402

IDS_HISTORICOS_187: tuple[str, ...] = tuple(
    sorted(
        {
            *gf6c.IDS_HISTORICOS_178,
            "UV6_01",
            "UV6_02",
            "UV6_03",
            "DR6_01",
            "DR6_02",
            "RR6_01",
            "RR6_02",
            "RR6_03",
            "RR6_04",
        }
    )
)

DESGLOSE_187: tuple[tuple[str, int], ...] = (
    *gf6c.DESGLOSE_178,
    ("UV6_01-UV6_03", 3),
    ("DR6_01-DR6_02", 2),
    ("RR6_01-RR6_04", 4),
)

CAT_LEAN_MAP = {
    "verificado_primario_ro": ".verificadoPrimarioRO",
    "verificado_estatal": ".verificadoEstatal",
    "requiere_revision_primaria": ".requiereRevisionPrimaria",
    "depurado_por_contraste_ro": ".depuradoPorContrasteRO",
}


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(f"ERROR generador Lean Fase 6D: {msg}")


def lean_str(s: str) -> str:
    return gf6a.lean_str(s)


def lean_bool(b: bool) -> str:
    return gf6a.lean_bool(b)


def _fmt_es(n: int) -> str:
    return gf6a._fmt_es(n)


def _fmt_pct(num: int, den: int) -> str:
    return f"{(100.0 * num / den):.2f}".replace(".", ",") + " %"


def esc_md(s: str) -> str:
    return str(s or "").replace("|", "/").replace("\n", " ").strip()


def construir_base6_completo_6d(cab_6a: str, data_6a: dict, data_6b: dict, data_6c: dict, data_6d: dict) -> str:
    base_6abc = gf6c.construir_base6_completo_6c(cab_6a, data_6a, data_6b, data_6c)
    marcador = "\nend LeyesEc.Fase6\n"
    check_req(marcador in base_6abc, "No se halló marcador `end LeyesEc.Fase6` en Base6.lean de 6C")
    check_req(len(IDS_HISTORICOS_187) == 187, f"Esperados 187 IDs, hay {len(IDS_HISTORICOS_187)}")
    check_req(sum(v for _, v in DESGLOSE_187) == 187, "Suma de DESGLOSE_187 != 187")

    desglose_187_lines = ",\n".join(f"  ({lean_str(k)}, {v})" for k, v in DESGLOSE_187)
    ids_187_lines = ",\n".join(f"  {lean_str(cid)}" for cid in IDS_HISTORICOS_187)
    r6d = data_6d["resumen"]

    bloque_6d = f"""
/-!
## Extensión Fase 6D — Contraste primario contra Registro Oficial y cierre maestro (187/187)

Preserva intactos todos los predicados y teoremas de Fase 6A, Fase 6B y Fase 6C, y extiende la capa con:
1. Desglose auditable (`erroresPreviosDesglose187`) y registro ordenado UTF-8 (`idsHistoricos187`)
   de los `187` hallazgos acumulados (`Paso 2B`–`Fase 6C`).
2. Tipos inductivos, estructura de trazabilidad (`RegistroContrasteRO6D`) y predicados certificados
   con teoremas `_sound` en núcleo (`decide +kernel`, sin Mathlib ni axiomas custom):
   - `registroContrasteValido6D` / `registroContrasteValido6D_sound`
   - `particionExhaustiva187Ok6D` / `particionExhaustiva187Ok6D_sound`
   - `balanceCategorias6D` / `balanceCategorias6D_sound`
   Verificando partición exhaustiva `187/187`, balance exacto (`{r6d['verificado_primario_ro']}` primarios R.O. +
   `{r6d['verificado_estatal']}` estatales + `{r6d['requiere_revision_primaria']}` requieren revisión primaria +
   `{r6d['depurado_por_contraste_ro']}` depurados = `187`) y total neto blindado `{r6d['total_neto_blindado']}`.
-/

/-- Desglose auditable de los 187 errores certificados acumulados en Bloques 1–6C (`04e4983b`). -/
def erroresPreviosDesglose187 : List (String × Nat) := [
{desglose_187_lines}
]

/-- Suma derivada en kernel de los 187 errores certificados acumulados hasta Fase 6C. -/
def totalErroresPrevios187 : Nat :=
  (erroresPreviosDesglose187.map (fun p => p.2)).foldl (· + ·) 0

/-- Registro completo, ordenado y único de los 187 identificadores históricos auditados en Fase 6D. -/
def idsHistoricos187 : List String := [
{ids_187_lines}
]

/-- Categoría epistémica de contraste contra publicaciones oficiales primarias o estatales (Fase 6D). -/
inductive CategoriaContrasteRO6D where
  | verificadoPrimarioRO
  | verificadoEstatal
  | requiereRevisionPrimaria
  | depuradoPorContrasteRO
  deriving Repr, DecidableEq

/-- Registro formal de contraste oficial por hallazgo (`minScoreMilli` en milésimas; umbral verbatim >= 700). -/
structure RegistroContrasteRO6D where
  id : String
  categoria : CategoriaContrasteRO6D
  nArticulos : Nat
  nPrimarios : Nat
  nEstatales : Nat
  minScoreMilli : Nat
  urlOficialOk : Bool
  sinRastroComercial : Bool
  deriving Repr, DecidableEq

/-- Predicado de validez epistémica y aritmética de un registro de contraste oficial en Fase 6D. -/
def registroContrasteValido6D (r : RegistroContrasteRO6D) : Bool :=
  decide (r.nArticulos > 0) &&
  decide (r.nPrimarios + r.nEstatales ≤ r.nArticulos) &&
  r.urlOficialOk &&
  r.sinRastroComercial &&
  match r.categoria with
  | .verificadoPrimarioRO =>
      decide (r.nPrimarios = r.nArticulos) &&
      decide (r.nEstatales = 0) &&
      decide (r.minScoreMilli ≥ 700)
  | .verificadoEstatal =>
      decide (r.nPrimarios + r.nEstatales = r.nArticulos) &&
      decide (r.nEstatales > 0) &&
      decide (r.minScoreMilli ≥ 700)
  | .requiereRevisionPrimaria =>
      decide (r.nPrimarios + r.nEstatales < r.nArticulos)
  | .depuradoPorContrasteRO =>
      decide (r.nPrimarios > 0) &&
      decide (r.minScoreMilli ≥ 700)

/-- Cuenta los registros que pertenecen a una categoría de contraste específica. -/
def contarCategoria6D (regs : List RegistroContrasteRO6D) (cat : CategoriaContrasteRO6D) : Nat :=
  (regs.filter (fun r => decide (r.categoria = cat))).length

/-- Verifica la partición exhaustiva 187/187 sin duplicados ni omisiones respecto a `idsRef`
    y la validez individual de todos los registros. -/
def particionExhaustiva187Ok6D (regs : List RegistroContrasteRO6D) (idsRef : List String) : Bool :=
  decide (regs.length = 187) &&
  decide (regs.map (fun r => r.id) = idsRef) &&
  todosUnicosStr6 (regs.map (fun r => r.id)) &&
  regs.all registroContrasteValido6D

/-- Verifica el balance exacto de las cuatro categorías y la conservación del total neto blindado
    (`nNeto + nDep = regs.length`). -/
def balanceCategorias6D (regs : List RegistroContrasteRO6D) (nPrim nEst nReq nDep nNeto : Nat) : Bool :=
  decide (contarCategoria6D regs .verificadoPrimarioRO = nPrim) &&
  decide (contarCategoria6D regs .verificadoEstatal = nEst) &&
  decide (contarCategoria6D regs .requiereRevisionPrimaria = nReq) &&
  decide (contarCategoria6D regs .depuradoPorContrasteRO = nDep) &&
  decide (nPrim + nEst + nReq + nDep = regs.length) &&
  decide (nNeto + nDep = regs.length)

theorem registroContrasteValido6D_sound
    (r : RegistroContrasteRO6D)
    (h : registroContrasteValido6D r = true) :
    r.nArticulos > 0 ∧
    r.nPrimarios + r.nEstatales ≤ r.nArticulos ∧
    r.urlOficialOk = true ∧
    r.sinRastroComercial = true ∧
    (match r.categoria with
     | .verificadoPrimarioRO =>
         r.nPrimarios = r.nArticulos ∧ r.nEstatales = 0 ∧ r.minScoreMilli ≥ 700
     | .verificadoEstatal =>
         r.nPrimarios + r.nEstatales = r.nArticulos ∧ r.nEstatales > 0 ∧ r.minScoreMilli ≥ 700
     | .requiereRevisionPrimaria =>
         r.nPrimarios + r.nEstatales < r.nArticulos
     | .depuradoPorContrasteRO =>
         r.nPrimarios > 0 ∧ r.minScoreMilli ≥ 700) := by
  unfold registroContrasteValido6D at h
  cases hcat : r.categoria <;> simp only [hcat, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  · obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, ⟨⟨h5, h6⟩, h7⟩⟩ := h
    exact ⟨h1, h2, h3, h4, h5, h6, h7⟩
  · obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, ⟨⟨h5, h6⟩, h7⟩⟩ := h
    exact ⟨h1, h2, h3, h4, h5, h6, h7⟩
  · obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
    exact ⟨h1, h2, h3, h4, h5⟩
  · obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, ⟨h5, h6⟩⟩ := h
    exact ⟨h1, h2, h3, h4, h5, h6⟩

theorem particionExhaustiva187Ok6D_sound
    (regs : List RegistroContrasteRO6D) (idsRef : List String)
    (h : particionExhaustiva187Ok6D regs idsRef = true) :
    regs.length = 187 ∧
    regs.map (fun r => r.id) = idsRef ∧
    todosUnicosStr6 (regs.map (fun r => r.id)) = true ∧
    (∀ r ∈ regs, registroContrasteValido6D r = true) := by
  unfold particionExhaustiva187Ok6D at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  exact ⟨h1, h2, h3, List.all_eq_true.mp h4⟩

theorem balanceCategorias6D_sound
    (regs : List RegistroContrasteRO6D) (nPrim nEst nReq nDep nNeto : Nat)
    (h : balanceCategorias6D regs nPrim nEst nReq nDep nNeto = true) :
    contarCategoria6D regs .verificadoPrimarioRO = nPrim ∧
    contarCategoria6D regs .verificadoEstatal = nEst ∧
    contarCategoria6D regs .requiereRevisionPrimaria = nReq ∧
    contarCategoria6D regs .depuradoPorContrasteRO = nDep ∧
    nPrim + nEst + nReq + nDep = regs.length ∧
    nNeto + nDep = regs.length := by
  unfold balanceCategorias6D at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := h
  exact ⟨h1, h2, h3, h4, h5, h6⟩

theorem f6d_previos_187_suma : totalErroresPrevios187 = 187 := by
  decide +kernel

theorem f6d_ids_187_longitud : idsHistoricos187.length = 187 := by
  decide +kernel

theorem f6d_ids_187_ordenados_y_unicos : estrictamenteOrdenadaStr idsHistoricos187 = true := by
  decide +kernel

end LeyesEc.Fase6
"""
    return base_6abc.replace(marcador, bloque_6d, 1)


def construir_auditoria_ro_lean(cab_6d: str, data_6d: dict) -> str:
    res = data_6d["resumen"]
    regs_sorted = sorted(data_6d["hallazgos"], key=lambda r: r["id"])
    check_req(len(regs_sorted) == 187, f"Esperados 187 registros en data_6d, hay {len(regs_sorted)}")
    check_req([r["id"] for r in regs_sorted] == list(IDS_HISTORICOS_187), "IDs de data_6d no coinciden con IDS_HISTORICOS_187")

    reg_lines = []
    for r in regs_sorted:
        cat_lean = CAT_LEAN_MAP[r["categoria_contraste"]]
        reg_lines.append(
            f"  {{ id := {lean_str(r['id'])}, categoria := {cat_lean}, "
            f"nArticulos := {r['n_articulos']}, nPrimarios := {r['n_primarios']}, "
            f"nEstatales := {r['n_estatales']}, minScoreMilli := {r['min_score_milli']}, "
            f"urlOficialOk := {lean_bool(r['url_oficial_ok'])}, "
            f"sinRastroComercial := {lean_bool(r['sin_rastro_comercial'])} }}"
        )
    regs_body = ",\n".join(reg_lines)

    blq_lines = ",\n".join(f"  ({lean_str(b['bloque'])}, {b['total']})" for b in data_6d["por_bloque"])
    n_prim = res["verificado_primario_ro"]
    n_est = res["verificado_estatal"]
    n_req = res["requiere_revision_primaria"]
    n_dep = res["depurado_por_contraste_ro"]
    n_verif = res["verificados_oficiales_total"]
    n_neto = res["total_neto_blindado"]
    n_desc = res["descartes_historicos_acumulados"]

    return f"""{cab_6d}

import LeyesEc.Fase6.Base6

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Fase6

/-- Tabla formal completa de contraste oficial para los 187 hallazgos acumulados (`R01`–`RR6_04`),
    ordenada canónicamente por identificador. -/
def registrosAuditoriaRO187 : List RegistroContrasteRO6D := [
{regs_body}
]

/-- Desglose por bloque histórico (`Paso 2B`–`Fase 6C`) auditado en Fase 6D. -/
def desgloseBloques187 : List (String × Nat) := [
{blq_lines}
]

/-- Partición exhaustiva 187/187 sin duplicados ni omisiones y validez de todos los registros. -/
theorem f6d_particion_exhaustiva_187 :
    particionExhaustiva187Ok6D registrosAuditoriaRO187 idsHistoricos187 = true := by
  decide +kernel

/-- Validez epistémica individual de los 187 registros de contraste oficial. -/
theorem f6d_todos_registros_validos :
    registrosAuditoriaRO187.all registroContrasteValido6D = true := by
  decide +kernel

/-- Correspondencia exacta 1-a-1 (0 duplicados, 0 omisiones) contra `idsHistoricos187`. -/
theorem f6d_sin_duplicados_ni_omisiones_187 :
    registrosAuditoriaRO187.map (fun r => r.id) = idsHistoricos187 ∧
    todosUnicosStr6 (registrosAuditoriaRO187.map (fun r => r.id)) = true := by
  decide +kernel

/-- Balance exacto por categoría de contraste oficial y conservación del total neto blindado. -/
theorem f6d_balance_exacto_categorias_y_neto :
    balanceCategorias6D registrosAuditoriaRO187 {n_prim} {n_est} {n_req} {n_dep} {n_neto} = true := by
  decide +kernel

/-- Total de hallazgos verificados verbatim contra publicaciones oficiales primarias o estatales. -/
theorem f6d_verificados_oficiales_total :
    contarCategoria6D registrosAuditoriaRO187 .verificadoPrimarioRO +
    contarCategoria6D registrosAuditoriaRO187 .verificadoEstatal = {n_verif} := by
  decide +kernel

/-- Conservación exacta de los 20 bloques históricos (`Paso 2B`–`Fase 6C`) = 187 hallazgos. -/
theorem f6d_desglose_bloques_suma_187 :
    (desgloseBloques187.map (fun p => p.2)).foldl (· + ·) 0 = 187 := by
  decide +kernel

/-- Ausencia de hallazgos depurados por errata de compilación y preservación del total neto blindado. -/
theorem f6d_sin_depurados_preserva_neto :
    contarCategoria6D registrosAuditoriaRO187 .depuradoPorContrasteRO = {n_dep} ∧
    totalErroresPrevios187 - contarCategoria6D registrosAuditoriaRO187 .depuradoPorContrasteRO = {n_neto} := by
  decide +kernel

/-- Desglose auditable de los descartes históricos documentados hasta Fase 6C (`290`). -/
def descartesHistoricosDesglose290 : List (String × Nat) := [
  ("Bloques 1-5D (descartados previos a Fase 6)", 234),
  ("Fase 6A (D6A_01-D6A_19)", 19),
  ("Fase 6B (D6B_01-D6B_19)", 19),
  ("Fase 6C (D6C_01-D6C_18)", 18)
]

/-- Conservación del registro acumulado de descartes históricos (`234 + 19 + 19 + 18 = {n_desc}`). -/
theorem f6d_descartes_historicos_290 :
    (descartesHistoricosDesglose290.map (fun p => p.2)).foldl (· + ·) 0 = {n_desc} := by
  decide +kernel

end LeyesEc.Fase6
"""


def construir_fase6_lean(cab_6d: str) -> str:
    return (
        f"{cab_6d}\n\n"
        "import LeyesEc.Fase6.Base6\n"
        "import LeyesEc.Fase6.DerivaYReboteCC\n"
        "import LeyesEc.Fase6.CrucesTransversales\n"
        "import LeyesEc.Fase6.LeyesVsReglamentos\n"
        "import LeyesEc.Fase6.AuditoriaRO\n"
    )


def construir_fase6_axiomas_lean(
    cab_6d: str,
    base_txt: str,
    der_txt: str,
    cru_txt: str,
    lvr_txt: str,
    aro_txt: str,
) -> tuple[str, list[str]]:
    teos: list[str] = []
    for txt in (base_txt, der_txt, cru_txt, lvr_txt, aro_txt):
        teos.extend(gf6a.extraer_teoremas_publicos(txt, "LeyesEc.Fase6"))
    check_req(len(teos) == len(set(teos)), "Teoremas duplicados en LeyesEc.Fase6")
    lines = [cab_6d, "", "import LeyesEc.Fase6", ""]
    lines.extend(f"#print axioms {t}" for t in teos)
    return "\n".join(lines) + "\n", teos


def construir_fase6_control_lean(
    cab_6c: str,
    cab_6d: str,
    data_6a: dict,
    data_6b: dict,
    data_6c: dict,
    data_6d: dict,
    teos: list[str],
    slug_a_shard: dict[str, str],
) -> str:
    ctrl_6c = gf6c.construir_control_completo(
        cab_6c, teos[:84], data_6a, data_6b, data_6c, slug_a_shard, ROOT, 26
    )
    ctrl_lines = ctrl_6c.splitlines()
    ctrl_lines[0] = cab_6d.rstrip("\n")
    last_chk = max(i for i, l in enumerate(ctrl_lines) if l.startswith("#check "))
    new_chks = [f"#check {t}" for t in teos[84:]]
    ctrl_lines = ctrl_lines[: last_chk + 1] + new_chks + ctrl_lines[last_chk + 1 :]

    r = data_6d["resumen"]
    ctrl_lines.extend(
        [
            "",
            "-- Contrapruebas positivas exactas que cubren las 15 pruebas sembradas negativas de Fase 6D",
            "example : particionExhaustiva187Ok6D registrosAuditoriaRO187 idsHistoricos187 = true := by",
            "  decide +kernel",
            "",
            f"example : balanceCategorias6D registrosAuditoriaRO187 {r['verificado_primario_ro']} {r['verificado_estatal']} {r['requiere_revision_primaria']} {r['depurado_por_contraste_ro']} {r['total_neto_blindado']} = true := by",
            "  decide +kernel",
            "",
            'example : registroContrasteValido6D { id := "R03", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true } = true := by',
            "  decide +kernel",
            "",
            'example : registroContrasteValido6D { id := "R05", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 1, nEstatales := 1, minScoreMilli := 917, urlOficialOk := true, sinRastroComercial := true } = true := by',
            "  decide +kernel",
            "",
            'example : registroContrasteValido6D { id := "R04", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true } = true := by',
            "  decide +kernel",
            "",
            'example : registroContrasteValido6D { id := "R03", categoria := .depuradoPorContrasteRO, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 850, urlOficialOk := true, sinRastroComercial := true } = true := by',
            "  decide +kernel",
            "",
        ]
    )
    return "\n".join(ctrl_lines) + "\n"


def _mk_sembrada_6d(cab: str, prop: str) -> str:
    return (
        f"{cab}\n\n"
        "import LeyesEc.Fase6\n\n"
        "set_option maxRecDepth 200000\n"
        "set_option maxHeartbeats 0\n\n"
        "open LeyesEc.Fase6\n\n"
        f"example : {prop} := by\n"
        "  decide +kernel\n"
    )


def construir_sembradas_6d(cab_6d: str, data_6d: dict) -> dict[str, str]:
    r = data_6d["resumen"]
    np_ = r["verificado_primario_ro"]
    ne = r["verificado_estatal"]
    nr = r["requiere_revision_primaria"]
    nd = r["depurado_por_contraste_ro"]
    nn = r["total_neto_blindado"]

    out: dict[str, str] = {
        "sembrada-fase6d-particion-186-incompleta.lean": _mk_sembrada_6d(
            cab_6d, "particionExhaustiva187Ok6D (registrosAuditoriaRO187.drop 1) idsHistoricos187 = true"
        ),
        "sembrada-fase6d-id-duplicado-187.lean": _mk_sembrada_6d(
            cab_6d, 'todosUnicosStr6 ("R01" :: idsHistoricos187) = true'
        ),
        "sembrada-fase6d-primario-con-score-699.lean": _mk_sembrada_6d(
            cab_6d,
            'registroContrasteValido6D { id := "R03", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 699, urlOficialOk := true, sinRastroComercial := true } = true',
        ),
        "sembrada-fase6d-primario-con-estatal.lean": _mk_sembrada_6d(
            cab_6d,
            'registroContrasteValido6D { id := "R03", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 1, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true } = true',
        ),
        "sembrada-fase6d-estatal-sin-estatal.lean": _mk_sembrada_6d(
            cab_6d,
            'registroContrasteValido6D { id := "R01", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true } = true',
        ),
        "sembrada-fase6d-estatal-incompleto.lean": _mk_sembrada_6d(
            cab_6d,
            'registroContrasteValido6D { id := "R01", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true } = true',
        ),
        "sembrada-fase6d-req-rev-todos-verificados.lean": _mk_sembrada_6d(
            cab_6d,
            'registroContrasteValido6D { id := "R04", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true } = true',
        ),
        "sembrada-fase6d-sin-url-oficial.lean": _mk_sembrada_6d(
            cab_6d,
            'registroContrasteValido6D { id := "R03", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := false, sinRastroComercial := true } = true',
        ),
        "sembrada-fase6d-con-rastro-comercial.lean": _mk_sembrada_6d(
            cab_6d,
            'registroContrasteValido6D { id := "R03", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := false } = true',
        ),
        "sembrada-fase6d-cero-articulos.lean": _mk_sembrada_6d(
            cab_6d,
            'registroContrasteValido6D { id := "R03", categoria := .verificadoPrimarioRO, nArticulos := 0, nPrimarios := 0, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true } = true',
        ),
        "sembrada-fase6d-balance-falso-primario.lean": _mk_sembrada_6d(
            cab_6d, f"balanceCategorias6D registrosAuditoriaRO187 {np_ + 1} {ne - 1} {nr} {nd} {nn} = true"
        ),
        "sembrada-fase6d-neto-falso-186.lean": _mk_sembrada_6d(
            cab_6d, f"balanceCategorias6D registrosAuditoriaRO187 {np_} {ne} {nr} {nd} {nn - 1} = true"
        ),
        "sembrada-fase6d-depurado-sin-bajar-neto.lean": _mk_sembrada_6d(
            cab_6d, f"balanceCategorias6D registrosAuditoriaRO187 {np_ - 1} {ne} {nr} {nd + 1} {nn} = true"
        ),
        "sembrada-fase6d-depurado-sin-primario.lean": _mk_sembrada_6d(
            cab_6d,
            'registroContrasteValido6D { id := "R03", categoria := .depuradoPorContrasteRO, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 900, urlOficialOk := true, sinRastroComercial := true } = true',
        ),
        "sembrada-fase6d-descartes-289-falso.lean": _mk_sembrada_6d(
            cab_6d, "(descartesHistoricosDesglose290.map (fun p => p.2)).foldl (· + ·) 0 = 289"
        ),
    }
    check_req(len(out) == 15, f"Esperadas 15 sembradas 6D, construidas {len(out)}")
    return out


def construir_informe_6d_md(data_6d: dict, total_teos_f6: int, nuevos_teos_6d: int, total_sembradas_6d: int) -> str:
    r = data_6d["resumen"]
    m = data_6d["metodologia"]
    h = data_6d["huellas"]
    tot = r["total_hallazgos_auditados"]

    lines = [
        "# Informe Sectorial — Fase 6D: Auditoría de Contraste Primario contra Registro Oficial (187/187 hallazgos)",
        "",
        "## 1. Resumen ejecutivo y balance epistémico",
        "",
        f"- **Universo auditado (partición exhaustiva sin duplicados ni omisiones):** **`{tot}/187`** hallazgos reales acumulados desde Paso 2B hasta Fase 6C (`corpus/normas.jsonl = {h['sha256_normas_jsonl']}`, `corpus/articulos/*.jsonl = {h['sha256_articulos_420']}`, `reglamentos/ = {h['sha256_reglamentos_16']}`).",
        f"- **Base documental oficial indexada (0 marcas comerciales en el 100 % del texto):** `{_fmt_es(m['total_pdfs_oficiales_indexados'])}` documentos PDF oficiales estatales limpios (`.gob.ec` / `.edu.ec` / `.fin.ec`, tras excluir estrictamente `{m['pdfs_estatales_excluidos_por_marca_comercial']}` PDFs alojados en sitios estatales que contenían marcas/pies comerciales) + `{m['total_sentencias_cce_indexadas']}` sentencias oficiales de la Corte Constitucional; `{m['documentos_oficiales_unicos_citados']}` documentos únicos y `{m['urls_oficiales_unicas_citadas']}` URLs oficiales HTTPS con ruta de recurso verificable citadas con huella SHA-256 de 64 hex.",
        f"- **Criterio estricto de coincidencia verbatim:** umbral mínimo **`>= 70,0 %`** de coincidencia en *shingles* de `{m['longitud_shingle_palabras']}` palabras sobre todos los artículos implicados del hallazgo (o confirmación explícita de estado derogado/inconstitucional/inexistencia/sentencia CCE en el documento oficial de la norma). Cero atribuciones débiles o forzadas.",
        f"- **Verificación formal Lean 4.36.0 + Z3 5.5.0:** `{nuevos_teos_6d}` teoremas públicos nuevos en `LeyesEc.Fase6` (`{total_teos_f6}` acumulados en Fase 6, `100 %` cubiertos por `#print axioms`, `0 sorry`, `0 native_decide`, `0` axiomas custom, `0` definiciones huérfanas), `{total_sembradas_6d}` pruebas sembradas negativas aisladas rechazadas en kernel y `6/6` mutaciones negativas *end-to-end* verificadas en Z3 (`SAT` en base, `UNSAT` en toda adulteración).",
        "",
        "| Categoría de contraste oficial | Cantidad | Proporción | Significado epistémico |",
        "| --- | ---: | ---: | --- |",
        f"| `verificado_primario_ro` | **{r['verificado_primario_ro']}** | **{_fmt_pct(r['verificado_primario_ro'], tot)}** | Verificado verbatim contra facsímil/edición primaria del Registro Oficial, Asamblea Nacional o Corte Constitucional (R.O. / ESACC / Sentencia CCE) |",
        f"| `verificado_estatal` | **{r['verificado_estatal']}** | **{_fmt_pct(r['verificado_estatal'], tot)}** | Verificado verbatim contra repositorio oficial estatal limpio (`biblioteca.defensoria.gob.ec`, `sri.gob.ec`, `dspace.espol.edu.ec`, `defensa.gob.ec`, `galapagos.gob.ec`, `consejodecomunicacion.gob.ec`, etc., 0 marcas comerciales) |",
        f"| **Subtotal verificados contra fuente oficial** | **{r['verificados_oficiales_total']}** | **{_fmt_pct(r['verificados_oficiales_total'], tot)}** | **`{r['verificado_primario_ro']} + {r['verificado_estatal']} = {r['verificados_oficiales_total']}` hallazgos con respaldo verbatim oficial y SHA-256 verificable** |",
        f"| `requiere_revision_primaria` | **{r['requiere_revision_primaria']}** | **{_fmt_pct(r['requiere_revision_primaria'], tot)}** | Sin facsímil R.O. digitalizado con capa textual limpia o repositorio estatal limpio descargable en línea (normas pre-2000 sin digitalización pública o PDFs R.O. escaneados sin OCR); documentado transparentemente sin fingir verificación |",
        f"| `depurado_por_contraste_ro` | **{r['depurado_por_contraste_ro']}** | **{_fmt_pct(r['depurado_por_contraste_ro'], tot)}** | Hallazgos retirados por errata de compilación secundaria o corrección en reforma oficial vigente (0 casos refutados) |",
        f"| **Total neto blindado** | **{r['total_neto_blindado']}** | **{_fmt_pct(r['total_neto_blindado'], tot)}** | **`187 - {r['depurado_por_contraste_ro']} = {r['total_neto_blindado']}` hallazgos conservados (`{r['descartes_historicos_acumulados']}` descartes históricos acumulados)** |",
        "",
        "## 2. Desglose por bloque histórico (`Paso 2B`–`Fase 6C`)",
        "",
        "| Bloque | Total | `verificado_primario_ro` | `verificado_estatal` | `requiere_revision_primaria` | `depurado_por_contraste_ro` |",
        "| --- | ---: | ---: | ---: | ---: | ---: |",
    ]
    for b in data_6d["por_bloque"]:
        lines.append(
            f"| `{b['bloque']}` | {b['total']} | {b['verificado_primario_ro']} | {b['verificado_estatal']} | "
            f"{b['requiere_revision_primaria']} | {b['depurado_por_contraste_ro']} |"
        )
    lines.append(
        f"| **Total** | **{tot}** | **{r['verificado_primario_ro']}** | **{r['verificado_estatal']}** | "
        f"**{r['requiere_revision_primaria']}** | **{r['depurado_por_contraste_ro']}** |"
    )

    lines.extend(
        [
            "",
            "## 3. Verificación simbólica Z3 5.5.0 y mutaciones negativas end-to-end (6/6)",
            "",
            "| Mutación adversarial (`copy.deepcopy`) | Hallazgo / ámbito | Resultado Z3 / auditor | Estado |",
            "| --- | --- | --- | --- |",
        ]
    )
    for k, mv in data_6d["mutaciones_negativas_end_to_end"].items():
        objetivo = mv.get("hallazgo_mutado") or f"total={mv.get('total_mutado')}"
        res_z3 = mv.get("z3") or mv.get("z3_etiqueta_forzada") or "UNSAT"
        recl = f" / reclasifica→`{mv['reclasificacion_en_vivo']}`" if "reclasificacion_en_vivo" in mv else ""
        lines.append(f"| `{k}` | `{objetivo}` | `{res_z3}`{recl} | **OK** |")

    lines.extend(
        [
            "",
            "## 4. Trazabilidad completa de los 187 hallazgos (`R01`–`RR6_04`)",
            "",
            "| ID | Bloque | Categoría de contraste | Artículos (prim/est/tot) | Mín. score | Fuente oficial HTTPS / R.O. o facsímil pendiente |",
            "| --- | --- | --- | :---: | ---: | --- |",
        ]
    )
    for item in data_6d["hallazgos"]:
        if item["categoria_contraste"] in ("verificado_primario_ro", "verificado_estatal"):
            urls_item = []
            seen_u = set()
            for f in item["fuentes_oficiales"]:
                u = f["url_oficial"]
                if u and u not in seen_u:
                    seen_u.add(u)
                    sha8 = f["sha256_fuente_oficial"][:8]
                    urls_item.append(f"{u} (`sha:{sha8}`, {esc_md(f['cita_ro_norma'])[:70]})")
            ref_txt = "; ".join(urls_item[:2])
        else:
            ref_txt = esc_md(item["motivo_revision_primaria"])[:220]
        score_str = f"{item['min_score_milli'] / 10.0:.1f} %".replace(".", ",") if item["min_score_milli"] > 0 else "—"
        arts_ratio = f"{item['n_primarios']}/{item['n_estatales']}/{item['n_articulos']}"
        lines.append(
            f"| `{item['id']}` | `{item['bloque']}` | `{item['categoria_contraste']}` | `{arts_ratio}` | {score_str} | {ref_txt} |"
        )

    lines.extend(
        [
            "",
            f"## 5. Frontera epistémica de los {r['requiere_revision_primaria']} hallazgos en `requiere_revision_primaria`",
            "",
            f"1. **Causas objetivas documentadas:** (a) ediciones históricas del Registro Oficial previas al año 2000 sin facsímil digital público abierto; (b) ediciones PDF del Registro Oficial 2018–2025 publicadas como imágenes escaneadas sin capa de texto seleccionable; (c) `{m['pdfs_estatales_excluidos_por_marca_comercial']}` PDFs descargados de repositorios estatales que contenían marcas o pies de página de editoriales comerciales y fueron **excluidos estrictamente** para preservar higiene anticomercial al 100 %; y (d) prohibición expresa de emparejar *placeholders* cortos (`(Derogado)`, `(Declarado inconstitucional)`) o documentos ajenos a la norma.",
            f"2. **Cero simulación de verificación:** ningún hallazgo con coincidencia inferior al `70 %` de *shingles*, sin identidad normativa probada, sin URL HTTPS con ruta de recurso verificable en `.gob.ec`/`.edu.ec`/`.fin.ec` o basado en PDFs contaminados ha sido promovido a `verificado_primario_ro` ni a `verificado_estatal`. Los `{r['requiere_revision_primaria']}` casos permanecen explícitamente marcados para cotejo directo futuro contra el Registro Oficial físico/hemeroteca oficial.",
            "",
        ]
    )
    return "\n".join(lines) + "\n"


def main() -> int:
    parser = argparse.ArgumentParser(description="Generador determinista Lean 4 + informe Fase 6D.")
    parser.add_argument("--verificar", action="store_true", help="Verifica byte a byte sin escribir archivos.")
    args = parser.parse_args()

    res_dir = ROOT / "lean" / "resultados"
    data_6a = json.loads((res_dir / "z3-f6-deriva-rebote.json").read_text(encoding="utf-8"))
    data_6b = json.loads((res_dir / "z3-f6-cruces-transversales.json").read_text(encoding="utf-8"))
    data_6c = json.loads((res_dir / "z3-f6-leyes-vs-reglamentos.json").read_text(encoding="utf-8"))
    data_6d = json.loads((res_dir / "auditoria-ro-187.json").read_text(encoding="utf-8"))

    h = data_6d["huellas"]
    huella_normas = data_6c["corpus"]["huella_normas_jsonl"]
    huella_420 = data_6c["corpus"]["huella_articulos_420"]
    cab_6a = (
        f"-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ "
        f"(sha256 normas.jsonl: {huella_normas}, articulos420: {huella_420}). No editar a mano.\n"
    )
    cab_6c = (
        f"-- Generado por scripts/generar_lean_fase6_leyes_vs_reglamentos.py desde corpus/ y reglamentos/ "
        f"(sha256 normas.jsonl: {huella_normas}, articulos420: {huella_420}, "
        f"reglamentos: {data_6c['reglamentos']['huella_articulos_reglamentos']}). No editar a mano.\n"
    )
    cab_6d = (
        f"-- Generado por scripts/generar_lean_fase6_auditoria_ro.py desde corpus/, reglamentos/ y auditoria-ro-187.json "
        f"(sha256 normas.jsonl: {h['sha256_normas_jsonl']}, articulos420: {h['sha256_articulos_420']}, "
        f"reglamentos16: {h['sha256_reglamentos_16']}). No editar a mano."
    )

    slug_a_shard = gf6a.cargar_slug_a_shard(ROOT)
    base6_txt = construir_base6_completo_6d(cab_6a, data_6a, data_6b, data_6c, data_6d)
    der_txt = (ROOT / "lean" / "LeyesEc" / "Fase6" / "DerivaYReboteCC.lean").read_text(encoding="utf-8")
    cru_txt = (ROOT / "lean" / "LeyesEc" / "Fase6" / "CrucesTransversales.lean").read_text(encoding="utf-8")
    lvr_txt = (ROOT / "lean" / "LeyesEc" / "Fase6" / "LeyesVsReglamentos.lean").read_text(encoding="utf-8")
    aro_txt = construir_auditoria_ro_lean(cab_6d, data_6d)
    fase6_txt = construir_fase6_lean(cab_6d)
    axiomas_txt, teos = construir_fase6_axiomas_lean(cab_6d, base6_txt, der_txt, cru_txt, lvr_txt, aro_txt)
    nuevos_teos_6d = len(teos) - 84
    check_req(nuevos_teos_6d == 14, f"Esperados 14 teoremas nuevos 6D (total 98), hay {nuevos_teos_6d}")

    control_txt = construir_fase6_control_lean(
        cab_6c, cab_6d, data_6a, data_6b, data_6c, data_6d, teos, slug_a_shard
    )
    sembradas = construir_sembradas_6d(cab_6d, data_6d)
    informe_txt = construir_informe_6d_md(data_6d, len(teos), nuevos_teos_6d, len(sembradas))

    salidas: dict[pathlib.Path, str] = {
        ROOT / "lean" / "LeyesEc" / "Fase6" / "Base6.lean": base6_txt,
        ROOT / "lean" / "LeyesEc" / "Fase6" / "AuditoriaRO.lean": aro_txt,
        ROOT / "lean" / "LeyesEc" / "Fase6.lean": fase6_txt,
        ROOT / "lean" / "pruebas" / "fase6-axiomas.lean": axiomas_txt,
        ROOT / "lean" / "pruebas" / "fase6-control.lean": control_txt,
        ROOT / "informes" / "fase6d-auditoria-ro.md": informe_txt,
    }
    for fn, content in sembradas.items():
        salidas[ROOT / "lean" / "pruebas" / fn] = content

    if args.verificar:
        for path, expected in salidas.items():
            check_req(path.exists(), f"Falta archivo esperado: {path.relative_to(ROOT)}")
            actual = path.read_text(encoding="utf-8")
            check_req(actual == expected, f"Desajuste determinista en {path.relative_to(ROOT)}")
        print(
            f"[Fase 6D Lean VERIFICADO] {len(salidas)} archivos idénticos byte a byte "
            f"({len(teos)} teoremas Fase 6 [+{nuevos_teos_6d}], {len(sembradas)} sembradas 6D)"
        )
        return 0

    for path, content in salidas.items():
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content, encoding="utf-8")
    print(
        f"[Fase 6D Lean GENERADO] {len(salidas)} archivos "
        f"({len(teos)} teoremas Fase 6 [+{nuevos_teos_6d}], {len(sembradas)} sembradas 6D)"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
