-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.LeyesRestantes.Base4D
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C18

/-!
# LeyesEc.Fase4.LeyesRestantes.A3Restantes — 8 leyes sustantivas restantes de A3

Modela reglas operativas verificadas frente a `corpus/articulos/` para 8 leyes societarias,
mercantiles y registrales sin motor previo en A3.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-emprendimiento-e-innovacion`. -/
def anclas4D_a3_01 : List (String × Nat) := [("art-43", 44), ("art-55", 56)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-empresas-publicas`. -/
def anclas4D_a3_02 : List (String × Nat) := [("art-7", 6), ("art-10", 9), ("art-23", 22)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-vivienda-de-interes-social`. -/
def anclas4D_a3_03 : List (String × Nat) := [("art-52", 51), ("art-60", 59)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-de-regimen-de-maquila`. -/
def anclas4D_a3_04 : List (String × Nat) := [("art-7", 6), ("art-33", 16), ("art-40", 23)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-de-registro`. -/
def anclas4D_a3_05 : List (String × Nat) := [("art-13", 12), ("art-15", 14)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-de-camaras-de-comercio`. -/
def anclas4D_a3_06 : List (String × Nat) := [("art-12", 11), ("art-26", 25)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-de-ventas-por-sorteo`. -/
def anclas4D_a3_07 : List (String × Nat) := [("art-4", 3), ("art-10", 9), ("art-11", 11)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic`. -/
def anclas4D_a3_08 : List (String × Nat) := [("art-15", 14), ("art-21", 20), ("art-22", 21), ("art-23", 22)]
/-- Total derivado de anclas de vigencia en `a3`. -/
def totalAnclas4D_a3 : Nat := anclas4D_a3_01.length + anclas4D_a3_02.length + anclas4D_a3_03.length + anclas4D_a3_04.length + anclas4D_a3_05.length + anclas4D_a3_06.length + anclas4D_a3_07.length + anclas4D_a3_08.length
/-- Slugs de las leyes sustantivas cubiertas en `a3`. -/
def slugs4D_a3 : List String := ["ley-organica-de-emprendimiento-e-innovacion", "ley-organica-de-empresas-publicas", "ley-organica-de-vivienda-de-interes-social", "ley-de-regimen-de-maquila", "ley-de-registro", "ley-de-camaras-de-comercio", "ley-de-ventas-por-sorteo", "ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic"]

/-- Emprendimiento art. 55: acuerdo suscrito por el emprendedor y ≥ 2 acreedores que representen
    estrictamente más de la mitad del pasivo en negociación (rechaza `pasivoAprobado > pasivoTotal`). -/
def emprendimientoAcuerdoValido
    (suscritoEmprendedor : Bool) (numAcreedores pasivoAprobado pasivoTotal : Nat) : Eval4D Bool :=
  if pasivoTotal == 0 then .entradaInvalida "El pasivo total en negociación debe ser positivo"
  else if pasivoAprobado > pasivoTotal then .entradaInvalida "El pasivo aprobado no puede superar el pasivo total"
  else .determinado (suscritoEmprendedor && numAcreedores ≥ 2 && pasivoAprobado * 2 > pasivoTotal)

/-- Emprendimiento art. 43: liberación o reversión de fondos colaborativos en máximo 5 días hábiles. -/
def emprendimientoPlazoFondosHabiles (diasHabiles : Nat) : Eval4D Bool :=
  .determinado (diasHabiles ≤ 5)

/-- LOEP art. 23: monto máximo de retiro voluntario en SBU (7 SBU por año, tope exacto 210 SBU). -/
def loepRetiroVoluntarioMaxSbu (aniosServicio : Nat) : Eval4D Nat :=
  .determinado (min (aniosServicio * 7) 210)

/-- Vivienda de Interés Social art. 52: término máximo de 10 días para fase previa y 10 días para precalificación. -/
def visFaseSimplificadaDentroTermino (diasFasePrevia diasPrecalificacion : Nat) : Eval4D Bool :=
  .determinado (diasFasePrevia ≤ 10 && diasPrecalificacion ≤ 10)

/-- Vivienda de Interés Social art. 60: multa exacta por demora de obra (10 % primera vez; 90 % reincidencia). -/
def visMultaDemoraPorcentaje (reincidencia : Bool) : Eval4D Q4D :=
  if reincidencia then .determinado { num := 90, den := 100 }
  else .determinado { num := 10, den := 100 }

/-- Régimen de Maquila art. 7: importación en ≤ 6 meses; si existe ampliación ministerial autorizada
    superando 6 meses, abstención `.indeterminadoL4` (plazo ampliado fijado por acto administrativo). -/
def maquilaPlazoImportacion (mesesImportacion : Nat) (ampliacionMinisterioAutorizada : Bool) : Eval4D Bool :=
  if mesesImportacion ≤ 6 then .determinado true
  else if ampliacionMinisterioAutorizada then
    .indeterminadoL4 "Art. 7 permite ampliación del plazo de 6 meses por el Ministerio competente"
  else .determinado false

/-- Régimen de Maquila art. 40: separa los dos términos de 3 días (aviso al inspector y reinicio tras notificación). -/
def maquilaTerminosReinicioArt40 (diasAvisoInspector diasReinicioDesdeNotificacion : Nat) : Eval4D Bool :=
  .determinado (diasAvisoInspector ≤ 3 && diasReinicioDesdeNotificacion ≤ 3)

/-- Ley de Registro art. 13: la anotación en repertorio no caduca si fue convertida en inscripción o si han transcurrido < 2 meses. -/
def registroAnotacionVigente (convertidaEnInscripcion : Bool) (mesesDesdeAnotacion : Nat) : Eval4D Bool :=
  if convertidaEnInscripcion then .determinado true
  else .determinado (mesesDesdeAnotacion < 2)

/-- Cámaras de Comercio art. 26: pérdida de afiliación por mora ≥ 8 cuotas, requerimiento de 30 días e incumplimiento posterior. -/
def camaraComercioPierdeAfiliacion
    (cuotasImpagas diasDesdeRequerimiento : Nat) (incumplioRequerimientoPago : Bool) : Eval4D Bool :=
  .determinado (cuotasImpagas ≥ 8 && diasDesdeRequerimiento > 30 && incumplioRequerimientoPago)

/-- Ventas por Sorteo art. 11: utilidades líquidas ≤ 50 % y gastos plenamente justificados deducibles ≤ 50 %
    (si los gastos no están justificados, incumple; valida `utilidadesBrutas - gastos ≤ 50 %` y `gastos ≤ 50 %`). -/
def ventasSorteoLimitesCumplidos
    (valorBienes utilidadesBrutas gastos : Nat) (gastosPlenamenteJustificados : Bool) : Eval4D Bool :=
  if valorBienes == 0 then .entradaInvalida "El valor de los bienes sorteados debe ser positivo"
  else if gastos > utilidadesBrutas then .entradaInvalida "Los gastos deducidos no pueden exceder las utilidades brutas"
  else if !gastosPlenamenteJustificados then .determinado false
  else .determinado ((utilidadesBrutas - gastos) * 2 ≤ valorBienes && gastos * 2 ≤ valorBienes)

/-- Facilitación de Exportaciones art. 15: reserva total de hidrocarburos requiere ≥ 51 % de capital estatal. -/
def facilitacionExportacionesHidrocarburos (pctEstatal : Nat) : Eval4D Bool :=
  .determinado (pctEstatal ≥ 51)

/-- Facilitación de Exportaciones art. 23: silencio favorable exige solicitud procedente, ausencia de resolución y > 72 horas. -/
def facilitacionExportacionesSilencio72h
    (solicitudProcedenteReglamento sinResolucionEnPlazo : Bool) (horasTranscurridas : Nat) : Eval4D Bool :=
  .determinado (solicitudProcedenteReglamento && sinResolucionEnPlazo && horasTranscurridas > 72)

/-- Certifica en kernel (`decide +kernel`) que las 21 anclas de las 8 leyes de `a3` existen en su índice exacto y en estado `.vigente`. -/
theorem f4d_a3_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-emprendimiento-e-innovacion» anclas4D_a3_01 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-empresas-publicas» anclas4D_a3_02 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-vivienda-de-interes-social» anclas4D_a3_03 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-regimen-de-maquila» anclas4D_a3_04 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-registro» anclas4D_a3_05 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-camaras-de-comercio» anclas4D_a3_06 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-ventas-por-sorteo» anclas4D_a3_07 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic» anclas4D_a3_08 = true := by
  decide +kernel

/-- Certifica LOEP art. 23 (tope 210 SBU a 30 años), Emprendimiento arts. 43/55 (validación pasivo y emprendedor) y VIS arts. 52/60. -/
theorem f4d_a3_loep_emprendimiento_y_vis :
    loepRetiroVoluntarioMaxSbu 29 = .determinado 203 ∧
    loepRetiroVoluntarioMaxSbu 30 = .determinado 210 ∧
    loepRetiroVoluntarioMaxSbu 35 = .determinado 210 ∧
    emprendimientoAcuerdoValido true 2 51 100 = .determinado true ∧
    emprendimientoAcuerdoValido false 2 51 100 = .determinado false ∧
    emprendimientoAcuerdoValido true 2 120 100 = .entradaInvalida "El pasivo aprobado no puede superar el pasivo total" ∧
    emprendimientoPlazoFondosHabiles 5 = .determinado true ∧
    visFaseSimplificadaDentroTermino 10 10 = .determinado true ∧
    visMultaDemoraPorcentaje false = .determinado { num := 10, den := 100 } ∧
    visMultaDemoraPorcentaje true = .determinado { num := 90, den := 100 } := by
  decide +kernel

/-- Certifica Maquila (ampliación ministerial L4 y dos términos de 3 d), Registro (conversión), Cámaras (incumplimiento), Sorteo (gastos justificados) y Exportaciones. -/
theorem f4d_a3_maquila_registro_camaras_sorteo_y_exportaciones :
    maquilaPlazoImportacion 6 false = .determinado true ∧
    maquilaPlazoImportacion 7 true =
      .indeterminadoL4 "Art. 7 permite ampliación del plazo de 6 meses por el Ministerio competente" ∧
    maquilaPlazoImportacion 7 false = .determinado false ∧
    maquilaTerminosReinicioArt40 3 3 = .determinado true ∧
    maquilaTerminosReinicioArt40 3 4 = .determinado false ∧
    registroAnotacionVigente true 5 = .determinado true ∧
    registroAnotacionVigente false 2 = .determinado false ∧
    camaraComercioPierdeAfiliacion 8 31 true = .determinado true ∧
    camaraComercioPierdeAfiliacion 8 31 false = .determinado false ∧
    ventasSorteoLimitesCumplidos 1000 800 300 true = .determinado true ∧
    ventasSorteoLimitesCumplidos 1000 800 300 false = .determinado false ∧
    facilitacionExportacionesHidrocarburos 51 = .determinado true ∧
    facilitacionExportacionesSilencio72h true true 73 = .determinado true ∧
    facilitacionExportacionesSilencio72h true false 73 = .determinado false := by
  decide +kernel

end LeyesEc.Fase4
