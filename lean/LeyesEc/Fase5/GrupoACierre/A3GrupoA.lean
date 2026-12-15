-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.GrupoACierre.Base5C
import LeyesEc.Corpus.C19

/-!
# LeyesEc.Fase5.GrupoACierre.A3GrupoA — Cierre de la última ley pendiente de Grupo A en A3

Cierra el 100 % del Grupo A en el Área A3 (`5` en Fase 4D + `1` en Fase 5C = `6/6`).
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc

/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador`. -/
def anclas5C_a3_01 : List (String × Nat) := [("art-7", 6), ("disposicion-reformatoria-sexta", 26), ("disposicion-transitoria-primera", 31), ("disposicion-transitoria-quinta", 35), ("disposicion-transitoria-novena", 39)]
/-- Total derivado de anclas `.vigente` verificadas en `a3`. -/
def totalAnclas5C_a3 : Nat := anclas5C_a3_01.length
/-- Slugs de las leyes sustantivas del Grupo A cerradas en `a3`. -/
def slugs5C_a3 : List String := ["ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador"]

/-- Mujeres Emprendedoras DR 6.ª (reforma art. 358 COMF): evalúa independientemente el límite de `≤ 4` años
    a partir de la última fecha de vigencia de la operación de crédito y el límite de `≤ 2` años anteriores
    a la fecha de expedición del reporte crediticio. -/
def mujeresEmprendedorasReporteCrediticioValido
    (aniosDesdeUltimaVigencia aniosDesdeExpedicionReporte : Nat) : Eval5C Bool :=
  .determinado (aniosDesdeUltimaVigencia ≤ 4 && aniosDesdeExpedicionReporte ≤ 2)

/-- Mujeres Emprendedoras DT 1.ª, 5.ª y 9.ª: reglamento ≤ 180 d, pagos MEF ≤ 60 d, programa garantías CFN ≤ 3 meses. -/
def mujeresEmprendedorasPlazosImplementacion (diasReglamento diasPagosMef mesesGarantiasCfn : Nat) : Eval5C Bool :=
  .determinado (diasReglamento ≤ 180 && diasPagosMef ≤ 60 && mesesGarantiasCfn ≤ 3)

/-- Certifica en kernel (`decide +kernel`) las 5 anclas `.vigente` de la ley pendiente de Grupo A en A3. -/
theorem f5c_a3_anclas_vigentes :
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador» anclas5C_a3_01 = true := by
  decide +kernel

/-- Teorema universal A3: `mujeresEmprendedorasReporteCrediticioValido` aprueba si y solo si ambas cotas
    independientes (`≤ 4` años desde última vigencia y `≤ 2` años desde expedición) se cumplen. -/
theorem f5c_a3_universal_cotas_independientes :
    ∀ h r : Nat,
      mujeresEmprendedorasReporteCrediticioValido h r = .determinado true ↔ (h ≤ 4 ∧ r ≤ 2) := by
  intro h r
  unfold mujeresEmprendedorasReporteCrediticioValido
  simp [Bool.and_eq_true]

/-- Certifica reglas ejecutables de la Ley Orgánica para Impulsar la Economía de las Mujeres Emprendedoras. -/
theorem f5c_a3_mujeres_emprendedoras :
    mujeresEmprendedorasReporteCrediticioValido 4 2 = .determinado true ∧
    mujeresEmprendedorasReporteCrediticioValido 1 2 = .determinado true ∧
    mujeresEmprendedorasReporteCrediticioValido 4 3 = .determinado false ∧
    mujeresEmprendedorasReporteCrediticioValido 5 2 = .determinado false ∧
    mujeresEmprendedorasPlazosImplementacion 180 60 3 = .determinado true ∧
    mujeresEmprendedorasPlazosImplementacion 180 61 3 = .determinado false := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
