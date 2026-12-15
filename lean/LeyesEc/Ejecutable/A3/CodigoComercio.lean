-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.A3.CodigoCivil

namespace LeyesEc.Ejecutable.A3.CodigoComercio

open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A3.CodigoCivil

def slugCCom : String := "codigo-de-comercio"

/-- Aceptación tácita de la factura comercial negociable (art. 202 CCom, P1-06):
    exige recepción o notificación acreditada, vencimiento del plazo de 8 días sin reclamo válido. -/
def facturaAceptadaTacitamenteCCom
    (recepcionAcreditada : Bool)
    (diasCompletosDesdeRecepcion : Nat)
    (huboReclamoValidoEnPlazo : Bool) : Option Bool :=
  if !recepcionAcreditada then none
  else some ((!huboReclamoValidoEnPlazo) && diasCompletosDesdeRecepcion ≥ 8)

/-- Máximo derivado para el supuesto ordinario de seguro no paramétrico bajo art. 726 CCom
    (coherente con CQ02): 30 días para aceptar/negar tras formalización + 10 días para pagar = 40 días. -/
def plazoMaximoDerivadoSeguroOrdinarioNoParametricoDias : Nat := 30 + 10

/-- Modalidades de caducidad de seguro por falta de pago de prima (arts. 779 y 780 CCom — P0-06). -/
inductive ModalidadSeguroCaducidad where
  | generalNoVida
  | vidaPrimaMensual (aniosPagados : Nat)
  | vidaPlanAhorro (primasAtrasadasOPrestamosMasInteresesCtv valorRescateCtv : Nat)
  | vidaTemporalMuerteOExcepcionAutorizada
  | asistenciaMedicaOSaludPrepagada
  deriving Repr, DecidableEq, BEq

/-- Caducidad por mora en el pago de prima (arts. 779 y 780 CCom) usando fechas civiles reales
    para el plazo de 3 meses calendario del art. 780 y devolviendo `none` (L4) en salud prepagada
    remitida a ley especial. -/
def evaluarCaducidadSeguroCCom
    (mod : ModalidadSeguroCaducidad)
    (fechaUltimoPago fechaActual : FechaCivil) : Option Bool :=
  if !fechaCivilValida fechaUltimoPago || !fechaCivilValida fechaActual || !fechaLe fechaUltimoPago fechaActual then
    none
  else
    let diasMora := diasEntreFechas fechaUltimoPago fechaActual
    match mod with
    | .generalNoVida => some (diasMora > 30)
    | .vidaTemporalMuerteOExcepcionAutorizada => some (diasMora > 30)
    | .vidaPrimaMensual aniosPagados =>
        if aniosPagados ≥ 2 then
          let fechaLimite3Meses := sumarMesesCivil fechaUltimoPago 3
          some (fechaLt fechaLimite3Meses fechaActual)
        else
          some (diasMora > 30)
    | .vidaPlanAhorro deudaCtv rescateCtv =>
        some (deudaCtv > rescateCtv)
    | .asistenciaMedicaOSaludPrepagada =>
        none

/-- Duración nominal ordinaria de prescripciones mercantiles en meses (CCom arts. 179–1348). -/
inductive AccionMercantilCCom where
  | letraCambioOPagare      -- art. 179 y 189: 5 años
  | reservaDominio          -- art. 368: 3 años (interrumpible por demanda)
  | contratoSeguro          -- art. 729: 3 años (con suspensión por desconocimiento/impedimento, tope 5 años)
  | prenda                  -- art. 648: 2 años
  | maritimoGeneral         -- art. 1213: 2 años
  | comision                -- art. 479: 1 año
  | correduria              -- art. 520: 1 año
  | fletePasaje             -- art. 1210: 1 año
  | transporteMultimodal    -- art. 1348: 1 año (sin procedimiento judicial/arbitral)
  | averiaGruesa            -- art. 1211: 6 meses
  deriving Repr, DecidableEq, BEq

def plazoNominalMesesCCom : AccionMercantilCCom → Nat
  | .letraCambioOPagare => 60
  | .reservaDominio => 36
  | .contratoSeguro => 36
  | .prenda => 24
  | .maritimoGeneral => 24
  | .comision => 12
  | .correduria => 12
  | .fletePasaje => 12
  | .transporteMultimodal => 12
  | .averiaGruesa => 6

/-- Evaluación completa de prescripción mercantil (art. 293, 368, 729 y 1348 CCom — P0-07):
    exige oposición expresa de parte, fechas civiles reales y ausencia de interrupción/impedimento;
    cuando existe impedimento o dato procesal desconocido, abstiene (devuelve `none` -> L4) o aplica
    el tope absoluto de 5 años del art. 729 desde el siniestro. -/
structure CasoPrescripcionCCom where
  accion : AccionMercantilCCom
  fechaOrigen : FechaCivil
  fechaActual : FechaCivil
  opuestaPorParte : Bool
  huboInterrupcionOProcesoIniciado : Option Bool
  huboDesconocimientoOImpedimentoArt729 : Bool
  deriving Repr, DecidableEq, BEq

def evaluarPrescripcionCCom (c : CasoPrescripcionCCom) : Option Bool :=
  if !c.opuestaPorParte then
    some false
  else if !fechaCivilValida c.fechaOrigen || !fechaCivilValida c.fechaActual || !fechaLe c.fechaOrigen c.fechaActual then
    none
  else match c.huboInterrupcionOProcesoIniciado with
  | none => none
  | some true => some false
  | some false =>
      match c.accion with
      | .contratoSeguro =>
          let tope5Anios := sumarAniosCivil c.fechaOrigen 5
          if fechaLt tope5Anios c.fechaActual then
            some true
          else if c.huboDesconocimientoOImpedimentoArt729 then
            none
          else
            let venc3Anios := sumarAniosCivil c.fechaOrigen 3
            some (fechaLt venc3Anios c.fechaActual)
      | _ =>
          let venc := sumarMesesCivil c.fechaOrigen (plazoNominalMesesCCom c.accion)
          some (fechaLt venc c.fechaActual)

theorem ccom_prescripcion_nunca_de_oficio (acc : AccionMercantilCCom) (f1 f2 : FechaCivil) (hi : Option Bool) (imp : Bool) :
    evaluarPrescripcionCCom ⟨acc, f1, f2, false, hi, imp⟩ = some false := by
  simp [evaluarPrescripcionCCom]

theorem ccom_seguro_art729_impedimento_abstiene_y_tope_5_anios :
    evaluarPrescripcionCCom ⟨.contratoSeguro, ⟨2021, 1, 10⟩, ⟨2024, 6, 1⟩, true, some false, true⟩ = none ∧
    evaluarPrescripcionCCom ⟨.contratoSeguro, ⟨2021, 1, 10⟩, ⟨2026, 1, 11⟩, true, some false, true⟩ = some true ∧
    evaluarPrescripcionCCom ⟨.contratoSeguro, ⟨2021, 1, 10⟩, ⟨2024, 1, 11⟩, true, some false, false⟩ = some true := by
  decide

theorem ccom_seguro_vida_art780_meses_civiles_y_plan_ahorro :
    -- 3 meses civiles desde 2025-01-15 vencen el 2025-04-15 (90 días); el 2025-04-15 NO caduca; 2025-04-16 SÍ
    evaluarCaducidadSeguroCCom (.vidaPrimaMensual 2) ⟨2025, 1, 15⟩ ⟨2025, 4, 15⟩ = some false ∧
    evaluarCaducidadSeguroCCom (.vidaPrimaMensual 2) ⟨2025, 1, 15⟩ ⟨2025, 4, 16⟩ = some true ∧
    -- Plan de ahorro: caduca solo si primas atrasadas/préstamos + intereses > valor de rescate
    evaluarCaducidadSeguroCCom (.vidaPlanAhorro 50000 50000) ⟨2025, 1, 15⟩ ⟨2025, 6, 1⟩ = some false ∧
    evaluarCaducidadSeguroCCom (.vidaPlanAhorro 50001 50000) ⟨2025, 1, 15⟩ ⟨2025, 6, 1⟩ = some true ∧
    -- Salud prepagada se abstiene (remitida a ley de la materia)
    evaluarCaducidadSeguroCCom .asistenciaMedicaOSaludPrepagada ⟨2025, 1, 15⟩ ⟨2025, 3, 1⟩ = none := by
  decide

theorem ccom_factura_aceptacion_tacita_frontera :
    facturaAceptadaTacitamenteCCom true 7 false = some false ∧
    facturaAceptadaTacitamenteCCom true 8 false = some true ∧
    facturaAceptadaTacitamenteCCom true 10 true = some false ∧
    facturaAceptadaTacitamenteCCom false 10 false = none := by
  decide

theorem ccom_cq02_seguro_40_vs_comf_30 :
    plazoMaximoDerivadoSeguroOrdinarioNoParametricoDias = 40 ∧
    plazoMaximoDerivadoSeguroOrdinarioNoParametricoDias > 30 := by
  decide

theorem ccom_prescripciones_jerarquia :
    plazoNominalMesesCCom .averiaGruesa < plazoNominalMesesCCom .comision ∧
    plazoNominalMesesCCom .comision < plazoNominalMesesCCom .prenda ∧
    plazoNominalMesesCCom .prenda < plazoNominalMesesCCom .contratoSeguro ∧
    plazoNominalMesesCCom .contratoSeguro < plazoNominalMesesCCom .letraCambioOPagare := by
  decide

end LeyesEc.Ejecutable.A3.CodigoComercio
