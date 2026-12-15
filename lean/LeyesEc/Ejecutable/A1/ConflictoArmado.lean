-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A1.ConflictoArmado

open LeyesEc.Ejecutable

def slugConflictoArmado : String :=
  "ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi"

/-- Resultado estructurado de las contribuciones temporales (arts. 2–16, P1-11):
    distingue `.noAplica` de monto cero, preserva no deducibilidad y prohibición de facilidades,
    y abstiene explícitamente en `.indeterminadoET02` para USD 5.000.000,00 exactos. -/
inductive ResultadoContribucion where
  | noAplica
  | monto (centavos : Nat) (deducibleIR : Bool) (admiteFacilidades : Bool)
  | indeterminadoET02
  deriving Repr, DecidableEq, BEq

inductive SujetoCTS where
  | sociedadResidenteOEstablecimientoPermanente
  | microPequenaEmpresa
  | banco
  | cooperativaAhorroCredito
  | otroNoSujeto
  deriving Repr, DecidableEq, BEq

structure CasoCTS where
  sujeto : SujetoCTS
  ejercicioFiscal : Nat
  tuvoIngresosGravados2022 : Bool
  utilidadGravada2022Centavos : Nat
  deriving Repr, DecidableEq, BEq

def tarifaCTSPB : Nat := 325
def multaMensualCTSPB : Nat := 300

def fechaPagoCTSValida (ejercicioFiscal mes dia : Nat) : Bool :=
  (ejercicioFiscal == 2024 || ejercicioFiscal == 2025) &&
  ((mes == 1 && 1 ≤ dia && dia ≤ 31) ||
   (mes == 2 && 1 ≤ dia && dia ≤ 29) ||
   (mes == 3 && 1 ≤ dia && dia ≤ 31))

def calcularCTS (c : CasoCTS) : ResultadoContribucion :=
  if c.sujeto != .sociedadResidenteOEstablecimientoPermanente then
    .noAplica
  else if !(c.ejercicioFiscal == 2024 || c.ejercicioFiscal == 2025) then
    .noAplica
  else if !c.tuvoIngresosGravados2022 then
    .noAplica
  else
    .monto ((c.utilidadGravada2022Centavos * tarifaCTSPB) / 10000) false false

def calcularMultaRetrasoCTS (obligacionCentavos mesesOFraccion : Nat) : Nat :=
  (obligacionCentavos * multaMensualCTSPB * mesesOFraccion) / 10000

/-- Contribución temporal de Bancos y Cooperativas sobre utilidades 2023 (arts. 10–16, vigente).
    Grupo 1 (< 5'000.000,00) y Grupo 2 (> 5'000.000,00 hasta 10'000.000,00),
    dejando un hueco exacto en 500.000.000 centavos (USD 5.000.000,00 — hallazgo ET02). -/
def tarifaContribucionBancaPB (utilidad2023Centavos : Nat) : Option Nat :=
  if utilidad2023Centavos < 500000000 then some 500
  else if 500000000 < utilidad2023Centavos && utilidad2023Centavos ≤ 1000000000 then some 1000
  else if 1000000000 < utilidad2023Centavos && utilidad2023Centavos ≤ 5000000000 then some 1500
  else if 5000000000 < utilidad2023Centavos && utilidad2023Centavos ≤ 10000000000 then some 2000
  else if 10000000000 < utilidad2023Centavos then some 2500
  else none

structure CasoContribucionBanca where
  esBancoOCoopAhorroCreditoDomiciliado : Bool
  tuvoUtilidadGravada2023 : Bool
  utilidadGravada2023Centavos : Nat
  deriving Repr, DecidableEq, BEq

def fechaPagoBancaValida (anio mes dia : Nat) : Bool :=
  anio == 2024 &&
  ((mes ≥ 1 && mes ≤ 4 && 1 ≤ dia && dia ≤ 31) ||
   (mes == 5 && 1 ≤ dia && dia ≤ 31))

def calcularContribucionBanca (c : CasoContribucionBanca) : ResultadoContribucion :=
  if !c.esBancoOCoopAhorroCreditoDomiciliado || !c.tuvoUtilidadGravada2023 then
    .noAplica
  else
    match tarifaContribucionBancaPB c.utilidadGravada2023Centavos with
    | none => .indeterminadoET02
    | some pb => .monto ((c.utilidadGravada2023Centavos * pb) / 10000) false false

/-- Reformas permanentes (Disposiciones Reformatorias 1ª y 3ª, General y Transitoria Únicas). -/
def ivaGeneralLegalPB : Nat := 1300
def ivaMinPresidencialPB : Nat := 1300
def ivaMaxPresidencialPB : Nat := 1500
def ivaMaterialesConstruccionPB : Nat := 500
def isdTopeLegalPB : Nat := 500
def plazoReglamentoDias : Nat := 30

def ivaPresidencialPermitido (pb : Nat) (dictamenFinanzas : Bool) : Bool :=
  dictamenFinanzas && (ivaMinPresidencialPB ≤ pb) && (pb ≤ ivaMaxPresidencialPB)

def isdPresidencialPermitido (pb : Nat) (dictamenFinanzas : Bool) : Bool :=
  dictamenFinanzas && (pb ≤ isdTopeLegalPB)

theorem cai_et02_hueco_exacto_500m :
    tarifaContribucionBancaPB 500000000 = none ∧
    calcularContribucionBanca ⟨true, true, 500000000⟩ = .indeterminadoET02 := by
  decide +kernel

theorem cai_et02_unicidad_hueco (u : Nat) :
    tarifaContribucionBancaPB u = none ↔ u = 500000000 := by
  unfold tarifaContribucionBancaPB
  repeat (first | split | simp_all | omega)

theorem cai_banca_tarifa_monotona (u1 u2 pb1 pb2 : Nat)
    (hle : u1 ≤ u2)
    (h1 : tarifaContribucionBancaPB u1 = some pb1)
    (h2 : tarifaContribucionBancaPB u2 = some pb2) :
    pb1 ≤ pb2 := by
  unfold tarifaContribucionBancaPB at h1 h2
  repeat (first | split at h1 | split at h2 | simp_all | omega)

theorem cai_cts_excluye_mype_y_banca (ej u : Nat) (ing : Bool) :
    calcularCTS ⟨.microPequenaEmpresa, ej, ing, u⟩ = .noAplica ∧
    calcularCTS ⟨.banco, ej, ing, u⟩ = .noAplica ∧
    calcularCTS ⟨.cooperativaAhorroCredito, ej, ing, u⟩ = .noAplica := by
  have h1 : (SujetoCTS.microPequenaEmpresa != .sociedadResidenteOEstablecimientoPermanente) = true := by decide
  have h2 : (SujetoCTS.banco != .sociedadResidenteOEstablecimientoPermanente) = true := by decide
  have h3 : (SujetoCTS.cooperativaAhorroCredito != .sociedadResidenteOEstablecimientoPermanente) = true := by decide
  simp [calcularCTS, h1, h2, h3]

theorem cai_cts_fuera_ejercicios_no_aplica (u : Nat) :
    calcularCTS ⟨.sociedadResidenteOEstablecimientoPermanente, 2026, true, u⟩ = .noAplica := by
  simp [calcularCTS]

theorem cai_isd_tope_legal (pb : Nat) (d : Bool) :
    isdPresidencialPermitido pb d = true ↔ (d = true ∧ pb ≤ 500) := by
  cases d
  · simp [isdPresidencialPermitido, isdTopeLegalPB]
  · simp [isdPresidencialPermitido, isdTopeLegalPB]
    exact decide_eq_true_iff

end LeyesEc.Ejecutable.A1.ConflictoArmado
