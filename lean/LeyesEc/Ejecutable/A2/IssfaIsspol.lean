-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A2.IssfaIsspol

open LeyesEc.Ejecutable

def slugIssfa : String := "ley-de-seguridad-social-de-las-fuerzas-armadas"
def slugIsspol : String := "ley-de-seguridad-social-de-la-policia-nacional"
def slugCesantiaPN : String := "ley-del-servicio-de-cesantia-de-la-policia-nacional"

/-- Cohorte transitoria de la reforma de octubre de 2016 (ISSFA DT 12.ª y 14.ª; ISSPOL DT 14.ª, 16.ª y 21.ª, P1-07). -/
inductive CohorteFuerzaPublica where
  | activoPreOct2016
  | ingresoPostOct2016
  deriving Repr, DecidableEq, BEq

/-- Causal de baja para el Seguro de Retiro (ISSFA art. 21, ISSPOL art. 24, P1-07):
    en enfermedad/invalidez exige además haber cumplido el período de disponibilidad (ISSFA)
    o situación transitoria (ISSPOL). -/
inductive CausalBajaFuerzaPublica where
  | voluntaria
  | forzosaFaltaVacante
  | forzosaDesaparecimiento
  | forzosaEnfermedadOInvalidez (cumplioDisponibilidadOTransitoria : Bool)
  | forzosaFallecimiento
  deriving Repr, DecidableEq, BEq

def aniosMinimosRetiro (cohorte : CohorteFuerzaPublica) : CausalBajaFuerzaPublica → Nat
  | .voluntaria =>
      match cohorte with
      | .activoPreOct2016 => 20   -- ISSFA DT 12.ª / ISSPOL DT 14.ª
      | .ingresoPostOct2016 => 25 -- ISSFA art. 21 / ISSPOL art. 24
  | _ => 20

def cumpleRetiroFuerzaPublica (cohorte : CohorteFuerzaPublica) (causal : CausalBajaFuerzaPublica) (aniosServicio : Nat) : Bool :=
  let reqPrevio :=
    match causal with
    | .forzosaEnfermedadOInvalidez ok => ok
    | _ => true
  reqPrevio && aniosServicio ≥ aniosMinimosRetiro cohorte causal

/-- Porcentaje de pensión de retiro en puntos base (ISSFA art. 22, ISSPOL art. 25):
    70 % (7000 pb) con 20 años + 3 %/año + 0,25 %/mes, tope 100 % (10000 pb) desde 30 años. -/
def porcentajeRetiroPB (aniosCompletos mesesAdicionales : Nat) : Option Nat :=
  if aniosCompletos < 20 then none
  else if aniosCompletos ≥ 30 then some 10000
  else
    let pb := 7000 + (aniosCompletos - 20) * 300 + (Nat.min mesesAdicionales 11) * 25
    some (Nat.min pb 10000)

/-- Porcentaje de pensión de invalidez en milésimas de punto porcentual (100000 = 100 %):
    5 <= años < 20 -> 40 % + 2 %/año desde el 6.º + 0,166 %/mes (ISSFA art. 27) o 0,167 %/mes (ISSPOL art. 29). -/
def porcentajeInvalidezMilesimas (esIsspol : Bool) (aniosCompletos mesesAdicionales : Nat) : Option Nat :=
  if aniosCompletos < 5 || aniosCompletos ≥ 20 then none
  else
    let tasaMes := if esIsspol then 167 else 166
    some (40000 + (aniosCompletos - 5) * 2000 + (Nat.min mesesAdicionales 11) * tasaMes)

/-- Duración exacta de servicio en `(anios, diasAdicionales)` con `diasAdicionales < 365` (EA04 recalificado).
    Permite distinguir exactamente 5 años y 0 días (discontinuidad literal) frente a 5 años y 10 días
    (que sí acredita `> 5 años` y queda cubierto por el tramo de base de invalidez). -/
structure DuracionServicio where
  anios : Nat
  diasAdicionales : Nat
  deriving Repr, DecidableEq, BEq

def duracionValida (d : DuracionServicio) : Bool :=
  d.diasAdicionales < 365

/-- Clasificación de la regla PARTICULAR de determinación de cuantía del montepío por fallecimiento
    en servicio activo fuera de actos de servicio en el régimen permanente (EA04 recalificado):
    - Separa expresamente el reconocimiento general del Seguro de Muerte (`ISSFA art. 30`, `ISSPOL art. 32`),
      la cohorte transitoria pre-2016 (`ISSFA DT 14.ª`, `ISSPOL DT 16.ª`) y la calificación de
      derechohabientes (`ISSFA art. 31` / `ISSPOL art. 33`, modulados). -/
inductive RegimenCuantiaMontepioActivo where
  | regimenTransitorioPre2016
  | sinDerechoMenosDe5Anios
  | montepioBaseInvalidez
  | montepioBaseRetiro
  | discontinuidadCuantiaEA04
  deriving Repr, DecidableEq, BEq

def clasificarCuantiaMontepioIssfa (cohorte : CohorteFuerzaPublica) (d : DuracionServicio) : RegimenCuantiaMontepioActivo :=
  match cohorte with
  | .activoPreOct2016 => .regimenTransitorioPre2016
  | .ingresoPostOct2016 =>
      if d.anios < 5 then .sinDerechoMenosDe5Anios
      else if (d.anios > 5 || (d.anios == 5 && d.diasAdicionales > 0)) && d.anios < 20 then .montepioBaseInvalidez
      else if d.anios ≥ 20 then .montepioBaseRetiro
      else .discontinuidadCuantiaEA04

def clasificarCuantiaMontepioIsspol (cohorte : CohorteFuerzaPublica) (d : DuracionServicio) : RegimenCuantiaMontepioActivo :=
  match cohorte with
  | .activoPreOct2016 => .regimenTransitorioPre2016
  | .ingresoPostOct2016 =>
      if d.anios < 5 then .sinDerechoMenosDe5Anios
      else if (d.anios > 5 || (d.anios == 5 && d.diasAdicionales > 0)) && d.anios < 20 then .montepioBaseInvalidez
      else if d.anios ≥ 20 then .montepioBaseRetiro
      else .discontinuidadCuantiaEA04

/-- Aportes obligatorios en puntos base (ISSFA arts. 93 y 95; ISSPOL arts. 87, 89 y 91). -/
def aporteIndividualIssfaArt93PB : Nat := 1050 + 25 + 850 + 450 + 75 + 50 + 100
def aportePatronalIssfaArt95PB : Nat := 1050 + 25 + 850 + 350 + 75 + 50 + 200
def aporteIndividualIsspolArt87PB : Nat := 1250 + 25 + 250 + 50 + 25 + 50 + 100
def aportePatronalIsspolArt89PB : Nat := 1050 + 25 + 300 + 75 + 25 + 50 + 200
def aporteEstadoPensionesPB : Nat := 6000

/-- Tabla de porcentajes de la Ley del Servicio de Cesantía de la Policía Nacional (art. 48, parseada del corpus). -/
structure TramoCesantiaPN where
  impMin : Nat
  impMax : Nat
  pctPB : Nat
  deriving Repr, DecidableEq, BEq

def tablaCesantiaPNArt48 : List TramoCesantiaPN := [
  ⟨1, 60, 2500⟩,
  ⟨61, 120, 5000⟩,
  ⟨121, 180, 7500⟩,
  ⟨181, 240, 10000⟩
]

def porcentajeCesantiaPNArt48PB (imposiciones : Nat) : Option Nat :=
  let rec go : List TramoCesantiaPN → Option Nat
    | [] => none
    | t :: rest =>
        if t.impMin ≤ imposiciones && imposiciones ≤ t.impMax then some t.pctPB else go rest
  go tablaCesantiaPNArt48

/-- Régimen de cesantía policial coordinado por ISSPOL DT 21.ª (P1-07):
    - Post-2016 (ISSPOL art. 43): >= 2 años de servicio activo (cuenta individual).
    - Pre-2016 (Ley 79 art. 46): >= 240 imposiciones en 20 años ininterrumpidos, sin abonos ni período de aspirante. -/
def cumpleCesantiaPolicial
    (cohorte : CohorteFuerzaPublica)
    (aniosServicio imposiciones : Nat)
    (servicioIninterrumpidoSinAbonosNiAspirante : Bool) : Bool :=
  match cohorte with
  | .ingresoPostOct2016 => aniosServicio ≥ 2
  | .activoPreOct2016 =>
      servicioIninterrumpidoSinAbonosNiAspirante && aniosServicio ≥ 20 && imposiciones ≥ 240

/-! ### Teoremas formales de ISSFA, ISSPOL y discontinuidad literal EA04 -/

/-- EA04 (ISSFA arts. 37-38, régimen permanente): (5 años, 0 días) cae en discontinuidad literal,
    mientras (5 años, 10 días) SÍ acredita > 5 años y queda cubierto en `.montepioBaseInvalidez`. -/
theorem issfa_ea04_discontinuidad_5_anios_exactos :
    clasificarCuantiaMontepioIssfa .ingresoPostOct2016 ⟨4, 364⟩ = .sinDerechoMenosDe5Anios ∧
    clasificarCuantiaMontepioIssfa .ingresoPostOct2016 ⟨5, 0⟩ = .discontinuidadCuantiaEA04 ∧
    clasificarCuantiaMontepioIssfa .ingresoPostOct2016 ⟨5, 10⟩ = .montepioBaseInvalidez ∧
    clasificarCuantiaMontepioIssfa .ingresoPostOct2016 ⟨20, 0⟩ = .montepioBaseRetiro := by
  decide

/-- EA04 (ISSPOL arts. 38-39, régimen permanente): idéntica discontinuidad exacta en (5 años, 0 días). -/
theorem isspol_ea04_discontinuidad_5_anios_exactos :
    clasificarCuantiaMontepioIsspol .ingresoPostOct2016 ⟨4, 364⟩ = .sinDerechoMenosDe5Anios ∧
    clasificarCuantiaMontepioIsspol .ingresoPostOct2016 ⟨5, 0⟩ = .discontinuidadCuantiaEA04 ∧
    clasificarCuantiaMontepioIsspol .ingresoPostOct2016 ⟨5, 10⟩ = .montepioBaseInvalidez ∧
    clasificarCuantiaMontepioIsspol .ingresoPostOct2016 ⟨20, 0⟩ = .montepioBaseRetiro := by
  decide

/-- EA04 (unicidad en duración exacta): `⟨5, 0⟩` es el ÚNICO par `(anios, diasAdicionales)` que cae en
    `.discontinuidadCuantiaEA04` en el régimen permanente de ISSFA e ISSPOL. -/
theorem ea04_unicidad_5_anios_0_dias (d : DuracionServicio) :
    (clasificarCuantiaMontepioIssfa .ingresoPostOct2016 d = .discontinuidadCuantiaEA04 ↔ d = ⟨5, 0⟩) ∧
    (clasificarCuantiaMontepioIsspol .ingresoPostOct2016 d = .discontinuidadCuantiaEA04 ↔ d = ⟨5, 0⟩) := by
  cases d with
  | mk a dias =>
    unfold clasificarCuantiaMontepioIssfa clasificarCuantiaMontepioIsspol
    constructor <;> constructor <;> intro h
    · by_cases h1 : a < 5
      · simp [h1] at h
      · by_cases h2 : (a > 5 ∨ (a = 5 ∧ dias > 0)) ∧ a < 20
        · simp [h1, h2] at h
        · by_cases h3 : a ≥ 20
          · simp [h1, h2, h3] at h
          · have ha : a = 5 := by omega
            have hd : dias = 0 := by omega
            subst ha; subst hd; rfl
    · injection h with ha hd; subst ha; subst hd; decide
    · by_cases h1 : a < 5
      · simp [h1] at h
      · by_cases h2 : (a > 5 ∨ (a = 5 ∧ dias > 0)) ∧ a < 20
        · simp [h1, h2] at h
        · by_cases h3 : a ≥ 20
          · simp [h1, h2, h3] at h
          · have ha : a = 5 := by omega
            have hd : dias = 0 := by omega
            subst ha; subst hd; rfl
    · injection h with ha hd; subst ha; subst hd; decide

/-- P1-07: la cohorte pre-2016 conserva el retiro voluntario desde 20 años (DT 12.ª ISSFA / DT 14.ª ISSPOL). -/
theorem issfa_isspol_cohorte_pre2016_retiro_20_anios :
    cumpleRetiroFuerzaPublica .activoPreOct2016 .voluntaria 20 = true ∧
    cumpleRetiroFuerzaPublica .ingresoPostOct2016 .voluntaria 20 = false ∧
    cumpleRetiroFuerzaPublica .ingresoPostOct2016 .voluntaria 25 = true := by
  decide

theorem issfa_isspol_retiro_acotado_70_100 (anios meses : Nat) (h : anios ≥ 20) :
    ∃ p, porcentajeRetiroPB anios meses = some p ∧ 7000 ≤ p ∧ p ≤ 10000 := by
  unfold porcentajeRetiroPB
  have h1 : ¬ (anios < 20) := by omega
  simp only [h1, ↓reduceIte]
  by_cases h30 : anios ≥ 30
  · refine ⟨10000, ?_, by omega, by omega⟩
    simp [h30]
  · refine ⟨Nat.min (7000 + (anios - 20) * 300 + Nat.min meses 11 * 25) 10000, ?_, ?_, ?_⟩
    · simp [h30]
    · simp only [Nat.min_def]; split <;> (split <;> omega)
    · exact Nat.min_le_right _ _

theorem issfa_aportes_totales_exactos :
    aporteIndividualIssfaArt93PB = 2600 ∧ aportePatronalIssfaArt95PB = 2600 := by
  decide

theorem isspol_aportes_totales_exactos :
    aporteIndividualIsspolArt87PB = 1750 ∧ aportePatronalIsspolArt89PB = 1725 := by
  decide

theorem cesantia_pn_art48_tabla_4_tramos :
    tablaCesantiaPNArt48.length = 4 ∧
    porcentajeCesantiaPNArt48PB 1 = some 2500 ∧
    porcentajeCesantiaPNArt48PB 61 = some 5000 ∧
    porcentajeCesantiaPNArt48PB 121 = some 7500 ∧
    porcentajeCesantiaPNArt48PB 181 = some 10000 ∧
    porcentajeCesantiaPNArt48PB 240 = some 10000 := by
  decide

end LeyesEc.Ejecutable.A2.IssfaIsspol
