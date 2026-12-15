-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A1.CodigoTributario

open LeyesEc.Ejecutable

def slugCT : String := "codigo-tributario"

/-- Regla de cómputo de plazos y términos tributarios (art. 12 CT, vigente):
    años y meses continuos; días siempre hábiles; vencimiento en inhábil prorroga al primer día hábil. -/
def tipoPlazoTributario : UnidadMedida → TipoPlazo
  | .dias => .habil
  | .diasHabiles => .habil
  | _ => .calendario

def prorrogarSiInhabil (diaVencimiento : Nat) (esDiaInhabil : Bool) (diasHastaPrimerHabil : Nat) : Nat :=
  if esDiaInhabil then diaVencimiento + diasHastaPrimerHabil else diaVencimiento

/-- Prescripción de la acción de cobro (art. 55 CT, vigente): 5 años según origen del cómputo,
    nunca declarable de oficio. -/
def plazoPrescripcionAnios : Nat := 5

inductive OrigenComputoPrescripcion where
  | desdeExigibilidad
  | desdeFechaDebioDeclarar
  | desdeDeterminacionFirmeOEjecutoriada
  | desdeVencimientoCuotaFacilidad
  deriving Repr, DecidableEq, BEq

structure CasoPrescripcion where
  origen : OrigenComputoPrescripcion
  anioInicio : Nat
  anioActual : Nat
  alegadaExpresamente : Bool
  deriving Repr, DecidableEq, BEq

def estaPrescrita (c : CasoPrescripcion) : Option Bool :=
  if c.anioActual < c.anioInicio then none
  else some (c.alegadaExpresamente && (c.anioActual - c.anioInicio ≥ plazoPrescripcionAnios))

/-- Modalidades y cómputo de caducidad de la facultad determinadora (art. 94 CT, vigente). -/
inductive ModalidadCaducidad where
  | conDeclaracionPresentada
  | sinDeclaracionPresentada
  | verificacionActoActivoOMixto
  deriving Repr, DecidableEq, BEq

def plazoCaducidadAnios : ModalidadCaducidad → Nat
  | .conDeclaracionPresentada => 4
  | .sinDeclaracionPresentada => 6
  | .verificacionActoActivoOMixto => 1

structure CasoCaducidad where
  modalidad : ModalidadCaducidad
  anioEventoInicial : Nat
  anioActual : Nat
  deriving Repr, DecidableEq, BEq

def facultadDeterminadoraCaducada (c : CasoCaducidad) : Option Bool :=
  if c.anioActual < c.anioEventoInicial then none
  else some (c.anioActual - c.anioEventoInicial ≥ plazoCaducidadAnios c.modalidad)

/-- Reclamo administrativo y resolución con suspensiones (arts. 115 y 132 CT, vigentes). -/
def plazoReclamoDiasHabiles : Nat := 20
def plazoRemisionInternaHoras : Nat := 48
def plazoMaxRequerimientoAclaracionDias : Nat := 60
def plazoMaxSuspensionReclamoDias : Nat := 90

def plazoResolucionReclamoDiasHabiles (esAduanero : Bool) : Nat :=
  if esAduanero then 30 else 120

def reclamoPresentadoEnTiempo (diasHabilesTranscurridos : Nat) : Bool :=
  diasHabilesTranscurridos ≤ plazoReclamoDiasHabiles

structure CasoResolucionReclamo where
  esAduanero : Bool := false
  diasHabilesTranscurridos : Nat
  requiereAclaracion : Bool := false
  diaRequerimientoAclaracion : Nat := 0
  diasSuspensionAclaracion : Nat := 0
  suspensionesAclaracionPrevias : Nat := 0
  enDeterminacionComplementaria : Bool := false
  diasSuspensionComplementaria : Nat := 0
  deriving Repr, DecidableEq, BEq

def suspensionAclaracionValida (c : CasoResolucionReclamo) : Bool :=
  if !c.requiereAclaracion then true
  else
    (c.suspensionesAclaracionPrevias == 0) &&
    (c.diaRequerimientoAclaracion ≤ plazoMaxRequerimientoAclaracionDias) &&
    (c.diaRequerimientoAclaracion + c.diasSuspensionAclaracion ≤ plazoMaxSuspensionReclamoDias)

def resolucionEnPlazoLegal (c : CasoResolucionReclamo) : Option Bool :=
  if !suspensionAclaracionValida c then none
  else
    let suspA := if c.requiereAclaracion then c.diasSuspensionAclaracion else 0
    let suspC := if c.enDeterminacionComplementaria then c.diasSuspensionComplementaria else 0
    let diasComputables := c.diasHabilesTranscurridos - (suspA + suspC)
    some (diasComputables ≤ plazoResolucionReclamoDiasHabiles c.esAduanero)

/-- Recargo determinador del 20 % sobre el principal tras imputar pagos previos (art. 90 CT). -/
def recargoDeterminacionPB : Nat := 2000

def calcularRecargoDeterminacion (principalCentavos pagosPreviosImputadosPrincipalCentavos : Nat) : Nat :=
  ((principalCentavos - pagosPreviosImputadosPrincipalCentavos) * recargoDeterminacionPB) / 10000

/-- Interés por mora anual en fracción exacta de puntos base `(num, den)` (art. 21 CT, P1-05):
    `1,0x` (`tasa / 1`) autodeterminada; `1,3x` (`tasa * 13 / 10`) determinada por la Administración. -/
def tasaInteresMoraAnualQ (tasaActivaBCE_PB : Nat) (determinadaPorAdmin : Bool) : Nat × Nat :=
  if determinadaPorAdmin then (tasaActivaBCE_PB * 13, 10) else (tasaActivaBCE_PB, 1)

/-- Sanciones pecuniarias con techo entero exacto para el mínimo del 6 % SBU (P1-05):
    contravenciones (art. 349: 6 % a 3 SBU, salvo sanción legal específica) y faltas reglamentarias
    (art. 351 innumerado 1: 6 % a 2 SBU). -/
def minimoMulta6PctTecho (sbuCentavos : Nat) : Nat :=
  (sbuCentavos * 6 + 99) / 100

def rangoMultaContravencion (sbuCentavos : Nat) (tieneSancionEspecifica : Bool) : Option (Nat × Nat) :=
  if tieneSancionEspecifica then none
  else some (minimoMulta6PctTecho sbuCentavos, sbuCentavos * 3)

def rangoMultaFaltaReglamentaria (sbuCentavos : Nat) : Nat × Nat :=
  (minimoMulta6PctTecho sbuCentavos, sbuCentavos * 2)

theorem ct_dias_siempre_habiles :
    tipoPlazoTributario .dias = .habil ∧ tipoPlazoTributario .meses = .calendario := by
  decide +kernel

theorem ct_prescripcion_nunca_de_oficio (o : OrigenComputoPrescripcion) (ini act : Nat) (h : ini ≤ act) :
    estaPrescrita ⟨o, ini, act, false⟩ = some false := by
  have hnot : ¬ (act < ini) := by omega
  simp [estaPrescrita, hnot]

theorem ct_caducidad_jerarquia_plazos :
    plazoCaducidadAnios .verificacionActoActivoOMixto < plazoCaducidadAnios .conDeclaracionPresentada ∧
    plazoCaducidadAnios .conDeclaracionPresentada < plazoCaducidadAnios .sinDeclaracionPresentada := by
  decide +kernel

theorem ct_recargo_cero_si_pagado (principal pagos : Nat) (h : principal ≤ pagos) :
    calcularRecargoDeterminacion principal pagos = 0 := by
  unfold calcularRecargoDeterminacion recargoDeterminacionPB
  have hsub : principal - pagos = 0 := Nat.sub_eq_zero_of_le h
  simp [hsub]

theorem ct_interes_admin_exacto_no_menor (tasaBCE : Nat) :
    (tasaInteresMoraAnualQ tasaBCE false).1 * (tasaInteresMoraAnualQ tasaBCE true).2 ≤
    (tasaInteresMoraAnualQ tasaBCE true).1 * (tasaInteresMoraAnualQ tasaBCE false).2 := by
  simp [tasaInteresMoraAnualQ]
  omega

theorem ct_interes_801_sin_truncamiento :
    tasaInteresMoraAnualQ 801 true = (10413, 10) := by
  decide +kernel

theorem ct_minimo_6pct_techo_exacto (sbu : Nat) :
    minimoMulta6PctTecho sbu * 100 ≥ sbu * 6 := by
  unfold minimoMulta6PctTecho
  omega

theorem ct_sanciones_rango_valido (sbu : Nat) (h : sbu ≥ 100) :
    (rangoMultaFaltaReglamentaria sbu).1 ≤ (rangoMultaFaltaReglamentaria sbu).2 ∧
    (rangoMultaFaltaReglamentaria sbu).2 < sbu * 3 := by
  unfold rangoMultaFaltaReglamentaria minimoMulta6PctTecho
  omega

end LeyesEc.Ejecutable.A1.CodigoTributario
