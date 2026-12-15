-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A2.SeguridadSocialIess

open LeyesEc.Ejecutable

def slugIess : String := "ley-de-seguridad-social"

/-- Tramo de pensión mínima mensual del IESS (art. 234 LSS, parseado del corpus):
    tiempo aportado en años enteros y porcentaje del SBU en puntos base (100 pb = 1 %). -/
structure TramoPensionMinimaIESS where
  aniosMin : Nat
  aniosMax : Option Nat
  pctSbuPB : Nat
  deriving Repr, DecidableEq, BEq

def tablaPensionMinimaArt234 : List TramoPensionMinimaIESS := [
  ⟨0, some 10, 5000⟩,
  ⟨11, some 20, 6000⟩,
  ⟨21, some 30, 7000⟩,
  ⟨31, some 35, 8000⟩,
  ⟨36, some 39, 9000⟩,
  ⟨40, none, 10000⟩
]

def buscarPensionMinimaArt234PB (aniosAportados : Nat) : Option Nat :=
  let rec go : List TramoPensionMinimaIESS → Option Nat
    | [] => none
    | t :: rest =>
        let enTramo :=
          match t.aniosMax with
          | some hi => t.aniosMin ≤ aniosAportados && aniosAportados ≤ hi
          | none => t.aniosMin ≤ aniosAportados
        if enTramo then some t.pctSbuPB else go rest
  go tablaPensionMinimaArt234

/-- Pensión mínima exacta en fracción racional `(num, den)` y mínimo representable en centavos por techo
    para no pagar jamás por debajo del porcentaje legal (art. 234 LSS, P1-05). -/
def pensionMinimaMensualQ (aniosAportados sbuCentavos : Nat) : Option (Nat × Nat) :=
  (buscarPensionMinimaArt234PB aniosAportados).map (fun pb => (sbuCentavos * pb, 10000))

def pensionMinimaMensualCentavosTecho (aniosAportados sbuCentavos : Nat) : Option Nat :=
  (buscarPensionMinimaArt234PB aniosAportados).map (fun pb => (sbuCentavos * pb + 9999) / 10000)

/-- Plazos de inscripción y avisos patronales (art. 73 LSS). -/
def avisoEntradaEnPlazo (dias : Nat) : Bool := dias ≤ 15
def avisoNovedadEnTermino (diasHabiles : Nat) : Bool := diasHabiles ≤ 3
def pagoAportesEnPlazo (diasPostMes : Nat) : Bool := diasPostMes ≤ 15

/-- Tiempos de espera del Seguro General de Salud (art. 107 LSS, P1-06):
    incorpora excepción por accidente o emergencia (desde el primer día), jubilado/huérfano
    y conservación de derechos hasta 2 meses posteriores al cese de aportaciones. -/
def cumpleEsperaEnfermedadIESS
    (impContinuas : Nat)
    (esJubiladoOHuerfano esAccidenteOEmergencia enPeriodoConservacion2Meses : Bool) : Bool :=
  esJubiladoOHuerfano || esAccidenteOEmergencia || enPeriodoConservacion2Meses || impContinuas ≥ 6

def cumpleEsperaMaternidadIESS
    (impContinuasPreviasParto : Nat)
    (enPeriodoConservacion2Meses : Bool) : Bool :=
  enPeriodoConservacion2Meses || impContinuasPreviasParto ≥ 12

/-- Cargo patronal exacto en los 3 primeros días de enfermedad no profesional (art. 106 LSS, P1-05): 50 % sueldo. -/
def subsidioPatronal3DiasQ (remuneracionDiariaCentavos diasIncapacidad : Nat) : Nat × Nat :=
  (remuneracionDiariaCentavos * Nat.min diasIncapacidad 3 * 50, 100)

/-- Jubilación ordinaria de vejez (art. 185 LSS):
    (edad >= 60 ∧ imp >= 360) ∨ (imp >= 480 sin límite de edad). -/
def cumpleJubilacionOrdinariaVejez (edad impMensuales : Nat) : Bool :=
  (edad ≥ 60 && impMensuales ≥ 360) || (impMensuales ≥ 480)

/-- Situación laboral para jubilación por incapacidad total y permanente (art. 186 LSS, P1-06):
    distingue actividad, período de inactividad compensada y cese dentro de 2 años, además de la
    incompatibilidad con otra pensión jubilar (salvo ahorro individual por la misma contingencia). -/
inductive SituacionAfiliadoArt186 where
  | enActividad
  | enInactividadCompensada
  | cesante (aniosDesdeCese : Nat)
  deriving Repr, DecidableEq, BEq

def cumpleInvalidezIESS
    (sit : SituacionAfiliadoArt186)
    (impTotales impPreviasInmediatas : Nat)
    (tieneOtraPensionJubilar esAhorroIndividualMismaContingencia : Bool) : Bool :=
  match sit with
  | .enActividad | .enInactividadCompensada =>
      impTotales ≥ 60 && impPreviasInmediatas ≥ 6
  | .cesante aniosDesdeCese =>
      let sinIncompatibilidad := !tieneOtraPensionJubilar || esAhorroIndividualMismaContingencia
      aniosDesdeCese ≤ 2 && impTotales ≥ 120 && sinIncompatibilidad

/-- Montepío (art. 193 LSS) y auxilio de funerales (art. 197 LSS, P1-06: distingue jubilado de afiliado). -/
def causaDerechoMontepioIESS (eraJubilado : Bool) (impMensuales : Nat) : Bool :=
  eraJubilado || impMensuales ≥ 60

def cumpleAuxilioFuneralesIESS (eraJubilado : Bool) (impUltimos12Meses : Nat) : Bool :=
  eraJubilado || impUltimos12Meses ≥ 6

/-- Seguro Social Campesino (art. 134 LSS, P1-06):
    piso inicial de USD 100 con parámetro explícito `pisoIndexadoSbuCentavos` (incremento anual
    automático en el mismo porcentaje del SBU). -/
def aniosAporteRequeridosSSC (edad : Nat) : Option Nat :=
  if edad < 65 then none
  else if edad ≤ 70 then some 10
  else
    let rebaja := edad - 70
    some (if rebaja ≥ 5 then 5 else 10 - rebaja)

def pensionCampesinaMinimaCentavos (salarioMinAportacionCentavos pisoIndexadoSbuCentavos : Nat) : Nat :=
  Nat.max ((salarioMinAportacionCentavos * 75 + 99) / 100) (Nat.max pisoIndexadoSbuCentavos 10000)

/-- Trabajo No Remunerado del Hogar (art. 219-innum-2 LSS, P1-06):
    distingue base exacta (25/50/75 % SBU) frente al piso abierto `100 % o más` del literal d). -/
inductive BaseAportacionHogar where
  | exactaPB (pb : Nat)
  | minimoPB (pb : Nat)
  deriving Repr, DecidableEq, BEq

def baseAportacionHogarArt219 (ingresosFamiliaresCentavos sbuCentavos : Nat) : BaseAportacionHogar :=
  if ingresosFamiliaresCentavos * 100 < sbuCentavos * 50 then .exactaPB 2500
  else if ingresosFamiliaresCentavos * 100 < sbuCentavos * 100 then .exactaPB 5000
  else if ingresosFamiliaresCentavos * 100 < sbuCentavos * 150 then .exactaPB 7500
  else .minimoPB 10000

def cumpleJubilacionHogarIESS (edad impMensuales : Nat) : Bool :=
  edad ≥ 65 && impMensuales ≥ 240

/-- Seguro de Desempleo (arts. 275-innum-2, 4, 7, 8 LSS, P1-06 y P2-01):
    exige consistencia cronológica (`diaSolicitud ≤ diasCesante + 1`, impidiendo solicitar el día 106
    con solo 60 días de cesantía), 24 imp no simultáneas en relación de dependencia, 6 continuas
    inmediatas, no jubilado; además expone los parámetros normativos de financiamiento y duración. -/
def duracionMaximaDesempleoMeses : Nat := 5
def diaInicioPagoDesempleo : Nat := 91
def aporteDesempleoPersonalPB : Nat := 200
def aporteDesempleoPatronalSolidarioPB : Nat := 100

def cumpleRequisitosAccesoDesempleoIESS
    (impNoSimultaneasDependencia impContinuasInmediatas diasCesante diaSolicitud : Nat)
    (esJubilado : Bool) : Bool :=
  !esJubilado &&
  impNoSimultaneasDependencia ≥ 24 &&
  impContinuasInmediatas ≥ 6 &&
  impContinuasInmediatas ≤ impNoSimultaneasDependencia &&
  diasCesante ≥ 60 &&
  61 ≤ diaSolicitud &&
  diaSolicitud ≤ 106 &&
  diaSolicitud ≤ diasCesante + 1

/-- Fondos de Reserva (arts. 279 y 280 LSS, P1-06) y Cesantía (art. 283-innum-1). -/
def cumpleRetiroFondoReservaIESS (impAcumuladas : Nat) (acreditaVejezOInvalidez : Bool) : Bool :=
  acreditaVejezOInvalidez || impAcumuladas ≥ 36

def cumpleRetiroCesantiaIESS (impNoSimultaneas diasCesante : Nat) : Bool :=
  impNoSimultaneas ≥ 24 && diasCesante ≥ 60

/-! ### Teoremas formales de la Ley de Seguridad Social (IESS) -/

theorem iess_art234_tabla_6_tramos :
    tablaPensionMinimaArt234.length = 6 := by
  decide

theorem iess_art234_total_en_enteros (anios : Nat) :
    (buscarPensionMinimaArt234PB anios).isSome = true := by
  unfold buscarPensionMinimaArt234PB tablaPensionMinimaArt234
  simp only [buscarPensionMinimaArt234PB.go]
  by_cases h1 : anios ≤ 10
  · simp [h1]
  · by_cases h2 : anios ≤ 20
    · have : 11 ≤ anios := by omega
      simp [h1, h2, this]
    · by_cases h3 : anios ≤ 30
      · have : 21 ≤ anios := by omega
        simp [h1, h2, h3, this]
      · by_cases h4 : anios ≤ 35
        · have : 31 ≤ anios := by omega
          simp [h1, h2, h3, h4, this]
        · by_cases h5 : anios ≤ 39
          · have : 36 ≤ anios := by omega
            simp [h1, h2, h3, h4, h5, this]
          · have : 40 ≤ anios := by omega
            simp [h1, h2, h3, h4, h5, this]

theorem iess_art234_tasas_estrictamente_crecientes :
    buscarPensionMinimaArt234PB 10 = some 5000 ∧
    buscarPensionMinimaArt234PB 11 = some 6000 ∧
    buscarPensionMinimaArt234PB 21 = some 7000 ∧
    buscarPensionMinimaArt234PB 31 = some 8000 ∧
    buscarPensionMinimaArt234PB 36 = some 9000 ∧
    buscarPensionMinimaArt234PB 40 = some 10000 := by
  decide

/-- P1-05: la pensión mínima con techo entero jamás cae por debajo del porcentaje legal del SBU. -/
theorem iess_art234_piso_garantizado_sin_truncamiento (anios sbu pb : Nat)
    (h : buscarPensionMinimaArt234PB anios = some pb) :
    ∃ r, pensionMinimaMensualCentavosTecho anios sbu = some r ∧ r * 10000 ≥ sbu * pb := by
  unfold pensionMinimaMensualCentavosTecho
  rw [h]
  refine ⟨(sbu * pb + 9999) / 10000, rfl, ?_⟩
  omega

/-- P1-06: el modelo de desempleo rechaza una cronología inconsistente (solicitud día 106 con 60 d cesante). -/
theorem iess_desempleo_rechaza_cronologia_inconsistente :
    cumpleRequisitosAccesoDesempleoIESS 24 6 60 106 false = false ∧
    cumpleRequisitosAccesoDesempleoIESS 24 6 105 106 false = true := by
  decide

theorem iess_ssc_piso_5_anios_desde_75 (edad : Nat) (h : edad ≥ 75) :
    aniosAporteRequeridosSSC edad = some 5 := by
  unfold aniosAporteRequeridosSSC
  have h1 : ¬ (edad < 65) := by omega
  have h2 : ¬ (edad ≤ 70) := by omega
  have h3 : edad - 70 ≥ 5 := by omega
  simp [h1, h2, h3]

theorem iess_vejez_480_sin_limite_edad (edad : Nat) :
    cumpleJubilacionOrdinariaVejez edad 480 = true := by
  simp [cumpleJubilacionOrdinariaVejez]

end LeyesEc.Ejecutable.A2.SeguridadSocialIess
