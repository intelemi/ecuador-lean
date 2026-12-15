-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A2.Losep

open LeyesEc.Ejecutable

def slugLosep : String := "ley-organica-del-servicio-publico"
def slugLoch : String := "ley-organica-del-derecho-al-cuidado-humano"

/-- Jornada ordinaria del sector público (art. 25 lit. a LOSEP): 8 h/día, 40 h/semana. -/
def jornadaOrdinariaLosepValida (horasDia horasSemana : Nat) : Bool :=
  horasDia == 8 && horasSemana == 40

/-- Vacaciones LOSEP (art. 29): 30 días tras 11 meses continuos; acumulación máx 60 días. -/
def tieneDerechoVacacionesLosep (mesesContinuos : Nat) : Bool :=
  mesesContinuos ≥ 11

def diasVacacionesAcumulablesLosep (diasAcumulados : Nat) : Nat :=
  Nat.min diasAcumulados 60

/-- Régimen disciplinario LOSEP (art. 43). -/
inductive SancionDisciplinariaLosep where
  | amonestacionVerbal
  | amonestacionEscrita
  | sancionPecuniaria
  | suspensionSinGoce
  | destitucion
  deriving Repr, DecidableEq, BEq

def correspondeAmonestacionEscrita (verbalesEnMismoMes : Nat) : Bool :=
  verbalesEnMismoMes ≥ 2

/-- Multa disciplinaria LOSEP (art. 43): no excederá del 10 % de la remuneración. -/
def multaLosepDentroDeTope (multaCentavos remuneracionCentavos : Nat) : Bool :=
  multaCentavos * 100 ≤ remuneracionCentavos * 10

/-- EA02 (separación estricta de circuito financiero y finalidad, P1-04):
    1. El circuito financiero secuencial (depósito del 100 % en cuenta única institucional conforme
       DG 11.ª -> transferencia posterior del 100 % al comité conforme art. 43 innumerado 1) es
       plenamente satisfacible (saldo institucional final = 0). -/
structure CircuitoFinancieroMultaLosep where
  depositoCuentaUnicaInstitucion : Nat
  transferenciaPosteriorComite : Nat
  saldoInstitucionalFinal : Nat
  deriving Repr, DecidableEq, BEq

def circuitoFinancieroSecuencialValido (c : CircuitoFinancieroMultaLosep) (montoMulta : Nat) : Bool :=
  c.depositoCuentaUnicaInstitucion == montoMulta &&
  c.transferenciaPosteriorComite == c.depositoCuentaUnicaInstitucion &&
  c.depositoCuentaUnicaInstitucion == c.transferenciaPosteriorComite + c.saldoInstitucionalFinal

/-- 2. La discordancia textual real de EA02 reside únicamente en la finalidad del monto cuando
       existe comité de servidores: art. 43 innumerado 1 (50 % capacitación / 50 % gastos de la
       organización) vs. DG 11.ª (100 % exclusivo formación y capacitación, 0 % gastos de organización),
       tensión susceptible de resolución por derogación tácita parcial (CC arts. 37-38). -/
structure FinalidadMultaLosep where
  pctCapacitacion : Nat
  pctGastosOrganizacion : Nat
  deriving Repr, DecidableEq, BEq

def cumpleFinalidadArt43Innum1 (f : FinalidadMultaLosep) : Bool :=
  f.pctCapacitacion == 50 && f.pctGastosOrganizacion == 50

def cumpleFinalidadDG11 (f : FinalidadMultaLosep) : Bool :=
  f.pctCapacitacion == 100 && f.pctGastosOrganizacion == 0

/-- EA03 (con fechas/días reales y reglas de favorabilidad LOCH DG 9.ª y 10.ª):
    - LOCH arts. 2, 14.4 y 21: hasta 15 meses adicionales desde el fin de la licencia remunerada
      (salvo excepciones legales del art. 21).
    - LOSEP art. 28 lit. f (reformado por LOCH DR-LOSEP 4.ª): hasta 12 meses adicionales y dentro
      de los primeros 15 meses de vida del niño o niña (`diasLicenciaRemunerada + 30 * m <= topeVidaDias`).
    - LOCH DG 9.ª y 10.ª: prevalece la norma más favorable al trabajador (15 meses). -/
def licenciaSinRemuneracionPermitidaLOCH (mesesAdicionales : Nat) : Bool :=
  1 ≤ mesesAdicionales && mesesAdicionales ≤ 15

def licenciaSinRemuneracionPermitidaLOSEP (mesesAdicionales diasLicenciaRemunerada topeVidaDias : Nat) : Bool :=
  1 ≤ mesesAdicionales &&
  mesesAdicionales ≤ 12 &&
  (diasLicenciaRemunerada + 30 * mesesAdicionales ≤ topeVidaDias)

def licenciaSinRemuneracionFavorableDG9 (mesesAdicionales : Nat) : Bool :=
  licenciaSinRemuneracionPermitidaLOCH mesesAdicionales

/-- Paternidad remunerada LOSEP (art. 27 lits. d-e tras LOCH 2023): se abstiene (`none`) si concurren
    enfermedad severa y cesárea/múltiple o prematuro (sin prioridad expresa en el texto). -/
def diasPaternidadLosep (cesareaOMultiple prematuro enfermedadODiscapacidadSevera : Bool) : Option Nat :=
  if enfermedadODiscapacidadSevera then
    if cesareaOMultiple || prematuro then none else some 25
  else
    some (15 + (if cesareaOMultiple then 5 else 0) + (if prematuro then 8 else 0))

/-- Términos de 90 días separados por hecho inicial y con reserva de término especial (arts. 90, 91, 92 LOSEP, P1-09). -/
def plazoDemandaArt90EnTermino (diasDesdeNotificacion : Nat) : Bool :=
  diasDesdeNotificacion ≤ 90

def plazoCaducidadArt91EnTermino (diasDesdeExigibilidad : Nat) (tieneTerminoEspecial : Bool) : Option Bool :=
  if tieneTerminoEspecial then none else some (diasDesdeExigibilidad ≤ 90)

def plazoPrescripcionDisciplinariaArt92EnTermino (diasDesdeConocimientoOSancion : Nat) (tieneTerminoEspecial : Bool) : Option Bool :=
  if tieneTerminoEspecial then none else some (diasDesdeConocimientoOSancion ≤ 90)

/-- Prohibición de reingreso del destituido (art. 15 LOSEP): 2 años y nunca a la misma institución. -/
def puedeReingresarDestituidoLosep (aniosTranscurridos : Nat) (mismaInstitucion : Bool) : Bool :=
  !mismaInstitucion && aniosTranscurridos ≥ 2

/-- Cuota de inclusión de personas con discapacidad o enfermedades catastróficas (art. 64 LOSEP, P1-09):
    exige inspección del Ministerio del Trabajo e imputabilidad a la autoridad nominadora;
    segunda multa (20 SBU) por persistencia del incumplimiento. -/
def sujetaACuotaDiscapacidadLosep (totalServidores : Nat) : Bool :=
  totalServidores > 25

def multaIncumplimientoArt64Centavos
    (inspeccionEImputabilidadNominadora persisteIncumplimientoTrasPrimeraMulta : Bool)
    (sbuCentavos : Nat) : Option Nat :=
  if !inspeccionEImputabilidadNominadora then none
  else some ((if persisteIncumplimientoTrasPrimeraMulta then 20 else 5) * sbuCentavos)

/-- Carrera y retiro obligatorio por edad (art. 81 LOSEP, P1-09):
    en IES la jubilación obligatoria es excepcional (no exclusión absoluta). -/
inductive RegimenEdadLosep where
  | general
  | docenteIES (aplicaExcepcionPermanencia : Option Bool)
  deriving Repr, DecidableEq, BEq

def enTopeCarreraArt81 (edad : Nat) : Bool := edad ≥ 65

def retiroObligatorioArt81 (edad : Nat) (cumpleRequisitosIess : Bool) (regimen : RegimenEdadLosep) : Option Bool :=
  if edad < 70 || !cumpleRequisitosIess then some false
  else match regimen with
  | .general => some true
  | .docenteIES (some true) => some false
  | .docenteIES (some false) => some true
  | .docenteIES none => none

/-- Estímulo económico por jubilación (art. 129 LOSEP, P1-09):
    5 SBU/año desde el 5.º año, tope 150 SBU (referido al SBU vigente al 1-I-2015),
    excluye FFAA y Policía Nacional y no se repite tras reingreso. -/
def compensacionJubilacionLosepCentavos
    (aniosServicio sbuReferencia2015Centavos : Nat)
    (esFuerzaPublica yaRecibioBeneficioPrevio : Bool) : Option Nat :=
  if esFuerzaPublica || yaRecibioBeneficioPrevio then none
  else if aniosServicio < 5 then some 0
  else some (Nat.min (5 * (aniosServicio - 4)) 150 * sbuReferencia2015Centavos)

/-! ### Teoremas formales de la LOSEP y hallazgos depurados EA02 y EA03 -/

/-- EA02 (circuito financiero compatible): depositar 100 % en la cuenta única institucional y
    transferirlo luego al comité es secuencialmente consistente (refuta el antiguo falso eje). -/
theorem losep_ea02_circuito_financiero_compatible (m : Nat) :
    circuitoFinancieroSecuencialValido ⟨m, m, 0⟩ m = true := by
  simp [circuitoFinancieroSecuencialValido]

/-- EA02 (eje real aislado de finalidad): ningún reparto de finalidad puede satisfacer
    simultáneamente 50/50 (`art-43-innum-1`) y 100/0 exclusivo (`DG 11.ª`). -/
theorem losep_ea02_finalidad_multas_unsat (f : FinalidadMultaLosep) :
    ¬ (cumpleFinalidadArt43Innum1 f = true ∧ cumpleFinalidadDG11 f = true) := by
  intro ⟨h1, h2⟩
  simp only [cumpleFinalidadArt43Innum1, cumpleFinalidadDG11,
    Bool.and_eq_true, beq_iff_eq] at h1 h2
  omega

/-- EA03 (con 84 días reales de maternidad simple y tope 456 días): para m ∈ {13, 14, 15},
    LOCH autoriza la licencia mientras LOSEP art. 28 lit. f la rechaza, operando LOCH DG 9.ª/10.ª. -/
theorem losep_ea03_asimetria_licencia_15_vs_12 (m : Nat) (h1 : 13 ≤ m) (h2 : m ≤ 15) :
    licenciaSinRemuneracionPermitidaLOCH m = true ∧
    licenciaSinRemuneracionPermitidaLOSEP m 84 456 = false ∧
    licenciaSinRemuneracionFavorableDG9 m = true := by
  simp only [licenciaSinRemuneracionPermitidaLOCH, licenciaSinRemuneracionPermitidaLOSEP,
    licenciaSinRemuneracionFavorableDG9, Bool.and_eq_true, Bool.and_eq_false_iff,
    decide_eq_true_eq, decide_eq_false_iff_not]
  refine ⟨by omega, ?_, by omega⟩
  left; right; omega

theorem losep_ea03_testigo_mes_15 :
    licenciaSinRemuneracionPermitidaLOCH 15 = true ∧
    licenciaSinRemuneracionPermitidaLOSEP 15 84 456 = false ∧
    licenciaSinRemuneracionPermitidaLOSEP 15 94 456 = false := by
  decide

theorem losep_compensacion_jubilacion_acotada_150 (anios sbu : Nat) :
    ∀ c, compensacionJubilacionLosepCentavos anios sbu false false = some c → c ≤ 150 * sbu := by
  intro c hc
  unfold compensacionJubilacionLosepCentavos at hc
  simp only [Bool.or_self, Bool.false_eq_true, ↓reduceIte] at hc
  split at hc
  · injection hc with h; subst h; omega
  · injection hc with h; subst h
    exact Nat.mul_le_mul_right sbu (Nat.min_le_right _ _)

theorem losep_vacaciones_acumulacion_acotada_60 (d : Nat) :
    diasVacacionesAcumulablesLosep d ≤ 60 := by
  unfold diasVacacionesAcumulablesLosep
  exact Nat.min_le_right _ _

end LeyesEc.Ejecutable.A2.Losep
