-- Generado por scripts/generar_motor_hibrido_f5.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.Base5
import LeyesEc.Fase5.CaceriaAltoRetorno
import LeyesEc.Fase5.MotorHibrido.HibridoBase
import LeyesEc.Fase5.MotorHibrido.HibridoA1
import LeyesEc.Fase5.MotorHibrido.HibridoA2
import LeyesEc.Fase5.MotorHibrido.HibridoA3
import LeyesEc.Fase5.MotorHibrido.HibridoA4
import LeyesEc.Fase5.MotorHibrido.HibridoA5
import LeyesEc.Fase5.MotorHibrido.HibridoA6
import LeyesEc.Corpus.C04

set_option maxRecDepth 200000
set_option maxHeartbeats 0

/-!
# LeyesEc.Fase5.MotorHibrido — Consolidador Global 420/420 + Certificación `HB01` (COIP art. 279)

Consolida las 6 áreas `A1`–`A6` sobre las `420/420` normas de `LeyesEc.Corpus`, demostrando
en el kernel de Lean 4:
1. Conservación exacta 100 % de las `15.230` reglas (`5.497 + 4612 + 5121 = 15.230`).
2. Salto exacto de cobertura sobre los `10.466` artículos ejecutables (`5.497 -> 8318`).
3. Validez estricta de banda (`bandaValida`, implicando existencia de testigo racional) y certificado
   `transformacionCompatible` para el 100 % de las reglas contextuales.
4. Certificación formal en kernel de `HB01` (`codigo-organico-integral-penal:art-279`, discontinuidad
   aritmética literal exacta en `x = 400 SBU` bajo art. 13 COIP) + **equivalencia universal en kernel**
   entre `tramoCoip279` y las tres reglas reales de `COIP art. 279` compiladas en `HibridoA4` (P0-01).
-/

namespace LeyesEc.Fase5.MotorHibrido

open LeyesEc
open LeyesEc.Corpus
open LeyesEc.Ejecutable
open LeyesEc.Fase5

def resumenGlobalHibrido : ResumenAreaHibrida :=
  sumarResumenesAreas [
    resumenAreaA1, resumenAreaA2, resumenAreaA3,
    resumenAreaA4, resumenAreaA5, resumenAreaA6
  ]

def todasReglasHibridas : List ReglaHibrida :=
  reglasHibridasA1 ++ reglasHibridasA2 ++ reglasHibridasA3 ++
  reglasHibridasA4 ++ reglasHibridasA5 ++ reglasHibridasA6

def todosSlugsHibridos420 : List String :=
  resumenNormasA1.map ResumenNormaHibrida.slug ++
  resumenNormasA2.map ResumenNormaHibrida.slug ++
  resumenNormasA3.map ResumenNormaHibrida.slug ++
  resumenNormasA4.map ResumenNormaHibrida.slug ++
  resumenNormasA5.map ResumenNormaHibrida.slug ++
  resumenNormasA6.map ResumenNormaHibrida.slug

/-- Conservación exacta global de las `15.230` reglas y las `9.733` contextuales en las 420 normas. -/
theorem f5b_conservacion_global_15230 :
    resumenGlobalHibrido.totalNormas = 420 ∧
    resumenGlobalHibrido.totalReglas = 15230 ∧
    resumenGlobalHibrido.directasPrevias = 5497 ∧
    resumenGlobalHibrido.desbloqueadasHibridas = 4612 ∧
    resumenGlobalHibrido.irreductiblesL4 = 5121 ∧
    resumenGlobalHibrido.desbloqueadasHibridas + resumenGlobalHibrido.irreductiblesL4 = 9733 ∧
    resumenGlobalHibrido.directasPrevias + resumenGlobalHibrido.desbloqueadasHibridas + resumenGlobalHibrido.irreductiblesL4 = 15230 := by
  decide +kernel

/-- Salto global exacto de cobertura ejecutable por artículos (`10.466` artículos ejecutables). -/
theorem f5b_cobertura_global_articulos_10466 :
    resumenGlobalHibrido.articulosEjecutables = 10466 ∧
    resumenGlobalHibrido.articulosDirectosPrevios = 5497 ∧
    resumenGlobalHibrido.articulosGanadosHibridos = 2821 ∧
    resumenGlobalHibrido.articulosSoloL4 = 2148 ∧
    resumenGlobalHibrido.articulosDirectosPrevios + resumenGlobalHibrido.articulosGanadosHibridos = 8318 ∧
    resumenGlobalHibrido.articulosDirectosPrevios + resumenGlobalHibrido.articulosGanadosHibridos + resumenGlobalHibrido.articulosSoloL4 = 10466 := by
  decide +kernel

/-- Correspondencia exacta 420/420 con los slugs particionados de `LeyesEc.Corpus`. -/
theorem f5b_correspondencia_420_normas :
    todosSlugsHibridos420.length = 420 ∧
    todosUnicosStr5 todosSlugsHibridos420 = true ∧
    todosSlugsHibridos420 =
      slugsDeArea .a1TributarioFinanciero ++
      slugsDeArea .a2LaboralSeguridadSocial ++
      slugsDeArea .a3SocietarioMercantilCivil ++
      slugsDeArea .a4ProcesalPenalAdministrativo ++
      slugsDeArea .a5ConstitucionalTerritorialDerechos ++
      slugsDeArea .a6SectorialEconomicoSocial := by
  decide +kernel

/-- Desglose exhaustivo y suma exacta de las 9 causas de abstención obligatoria L4. -/
theorem f5b_desglose_causas_l4_exacto :
    contarCausaL4 todasReglasHibridas .remisionReglamentoONormaTecnica = 219 ∧
    contarCausaL4 todasReglasHibridas .conceptoJuridicoIndeterminado = 52 ∧
    contarCausaL4 todasReglasHibridas .facultadDiscrecionalPura = 41 ∧
    contarCausaL4 todasReglasHibridas .negacionOExcepcionCompleja = 1090 ∧
    contarCausaL4 todasReglasHibridas .unidadNoCanonicaOMonedaObsoleta = 117 ∧
    contarCausaL4 todasReglasHibridas .ventanaRetrospectivaOInhabilidad = 137 ∧
    contarCausaL4 todasReglasHibridas .alcanceCuantitativoAmbiguo = 3379 ∧
    contarCausaL4 todasReglasHibridas .discrepanciaTextoCifraODeonticaAbierta = 39 ∧
    contarCausaL4 todasReglasHibridas .clausulaTransitoriaOHistoricaFija = 47 ∧
    (219 + 52 + 41 + 1090 + 117 + 137 + 3379 + 39 + 47) = 5121 := by
  decide +kernel

/-- Validez universal en kernel (`bandaValida` estricta + unidad canónica) para el 100 % de
    las `4612` reglas desbloqueadas en las 6 áreas. -/
theorem f5b_todas_desbloqueadas_validas_global :
    todasDesbloqueadasValidas reglasHibridasA1 = true ∧
    todasDesbloqueadasValidas reglasHibridasA2 = true ∧
    todasDesbloqueadasValidas reglasHibridasA3 = true ∧
    todasDesbloqueadasValidas reglasHibridasA4 = true ∧
    todasDesbloqueadasValidas reglasHibridasA5 = true ∧
    todasDesbloqueadasValidas reglasHibridasA6 = true :=
  ⟨f5b_a1_todas_desbloqueadas_validas,
   f5b_a2_todas_desbloqueadas_validas,
   f5b_a3_todas_desbloqueadas_validas,
   f5b_a4_todas_desbloqueadas_validas,
   f5b_a5_todas_desbloqueadas_validas,
   f5b_a6_todas_desbloqueadas_validas⟩

/-! ### Certificación Formal de `HB01`: Discontinuidad Aritmética Literal en `COIP art. 279` (`400 SBU`) -/

/-- Tramos literales de `COIP art. 279` en centi-SBU:
    - Tramo 1 (`3–5 años`): `0 < x ≤ 200 SBU` (`20000` centi-SBU).
    - Tramo 2 (`5–7 años`): `200 SBU < x < 400 SBU` (`20000 < x < 40000`).
    - Tramo 3 (`7–10 años`): `x > 400 SBU` (`40000 < x`). -/
def tramoCoip279 (xCentiSbu : Nat) : Option Nat :=
  if 0 < xCentiSbu && xCentiSbu ≤ 20000 then some 1
  else if 20000 < xCentiSbu && xCentiSbu < 40000 then some 2
  else if 40000 < xCentiSbu then some 3
  else none

/-- Versión saneada de control (incluye `≤ 400 SBU` en Tramo 2). -/
def tramoCoip279Saneado (xCentiSbu : Nat) : Option Nat :=
  if 0 < xCentiSbu && xCentiSbu ≤ 20000 then some 1
  else if 20000 < xCentiSbu && xCentiSbu ≤ 40000 then some 2
  else if 40000 < xCentiSbu then some 3
  else none

def esHuecoCoip279Certificado (nCoip : Norma) (idx279 idx13 : Nat) (xCentiSbu : Nat) : Bool :=
  unidadVigenteEn5 nCoip idx279 "art-279" &&
  unidadVigenteEn5 nCoip idx13 "art-13" &&
  (xCentiSbu > 0) &&
  (tramoCoip279 xCentiSbu == none)

/-- Teorema universal en kernel: sobre todo `x > 0` (en centi-SBU), `tramoCoip279 x = none ↔ x = 40000`. -/
theorem f5b_HB01_hueco_unico_400_sbu (x : Nat) (hx : 0 < x) :
    tramoCoip279 x = none ↔ x = 40000 := by
  unfold tramoCoip279
  constructor
  · intro h
    by_cases h1 : x ≤ 20000
    · simp [hx, h1] at h
    · by_cases h2 : x < 40000
      · have hgt200 : 20000 < x := Nat.lt_of_not_ge h1
        simp [hx, h1, hgt200, h2] at h
      · by_cases h3 : 40000 < x
        · simp [hx, h1, h2, h3] at h
        · exact Nat.le_antisymm (Nat.le_of_not_lt h3) (Nat.le_of_not_lt h2)
  · intro hEq
    subst hEq
    decide

/-- Teorema universal en kernel: la versión saneada cubre el 100 % de `x > 0`. -/
theorem f5b_HB01_saneado_sin_hueco (x : Nat) (hx : 0 < x) :
    tramoCoip279Saneado x ≠ none := by
  unfold tramoCoip279Saneado
  by_cases h1 : x ≤ 20000
  · simp [hx, h1]
  · by_cases h2 : x ≤ 40000
    · have hgt200 : 20000 < x := Nat.lt_of_not_ge h1
      simp [hx, h1, hgt200, h2]
    · have hgt400 : 40000 < x := Nat.lt_of_not_ge h2
      simp [hx, h1, h2, hgt400]

/-- Certificación de `HB01` anclada directamente en `LeyesEc.Corpus` sobre `art-279` y `art-13`
    del COIP en estado `.vigente`, más testigo exacto `x = 400 SBU` (`40000` centi-SBU). -/
theorem f5b_HB01_certificado :
    esHuecoCoip279Certificado «codigo-organico-integral-penal» 309 12 40000 = true := by
  decide +kernel

def buscarReglaA4 (rid : String) : Option ReglaHibrida :=
  reglasHibridasA4.find? (fun r => r.id == rid)

/-- Premisas habilitantes constantes para evaluar los 3 tramos de `COIP art. 279`. -/
def premisasCoip279 : List (String × Bool) :=
  [("clausula:codigo-organico-integral-penal:art-279:001", true),
   ("clausula:codigo-organico-integral-penal:art-279:003", true),
   ("clausula:codigo-organico-integral-penal:art-279:005", true)]

/-- Hechos parametrizados para evaluar las 3 reglas de umbral de `COIP art. 279` con sus claves exactas. -/
def hechosCoip279 (xCentiSbu : Nat) : EstadoHechosHibridos :=
  { valorNum := some (Int.ofNat xCentiSbu),
     valorDen := 1,
     unidadValor := .sbu,
     premisas := premisasCoip279,
     excepciones := [] }

/-- Reglas canónicas exactas de los 3 tramos de `COIP art. 279` que deben coincidir con `HibridoA4`. -/
def reglaCoip279Tramo3 : ReglaHibrida :=
  ⟨"codigo-organico-integral-penal:art-279:001", "art-279", .conservaCotasYUnidad,
   .desbloqueada .umbralCuantitativo .activacionSupuesto .sbu
     (some ⟨.gt, 40000, 1⟩) none
     (.requierePremisa "clausula:codigo-organico-integral-penal:art-279:001") .sinExcepcion⟩

def reglaCoip279Tramo2 : ReglaHibrida :=
  ⟨"codigo-organico-integral-penal:art-279:003", "art-279", .reconstruyeIntervaloCompuesto,
   .desbloqueada .umbralCuantitativo .activacionSupuesto .sbu
     (some ⟨.gt, 20000, 1⟩) (some ⟨.lt, 40000, 1⟩)
     (.requierePremisa "clausula:codigo-organico-integral-penal:art-279:003") .sinExcepcion⟩

def reglaCoip279Tramo1 : ReglaHibrida :=
  ⟨"codigo-organico-integral-penal:art-279:005", "art-279", .reconstruyeIntervaloCompuesto,
   .desbloqueada .umbralCuantitativo .activacionSupuesto .sbu
     (some ⟨.gt, 0, 1⟩) (some ⟨.le, 20000, 1⟩)
     (.requierePremisa "clausula:codigo-organico-integral-penal:art-279:005") .sinExcepcion⟩

/-- Verifica en kernel que las 3 reglas reales compiladas en `HibridoA4` son idénticas a los 3 tramos canónicos (P0-01). -/
theorem f5b_HB01_reglas_hibridoA4_exactas :
    buscarReglaA4 "codigo-organico-integral-penal:art-279:001" = some reglaCoip279Tramo3 ∧
    buscarReglaA4 "codigo-organico-integral-penal:art-279:003" = some reglaCoip279Tramo2 ∧
    buscarReglaA4 "codigo-organico-integral-penal:art-279:005" = some reglaCoip279Tramo1 := by
  decide +kernel

/-- Evaluador unificado de los 3 tramos reales del Motor Híbrido para `COIP art. 279`. -/
def tramoMotorHibridoCoip279 (xCentiSbu : Nat) : Option Nat :=
  let h := hechosCoip279 xCentiSbu
  if evaluarReglaHibrida reglaCoip279Tramo1 h == .cumple reglaCoip279Tramo1.id then some 1
  else if evaluarReglaHibrida reglaCoip279Tramo2 h == .cumple reglaCoip279Tramo2.id then some 2
  else if evaluarReglaHibrida reglaCoip279Tramo3 h == .cumple reglaCoip279Tramo3.id then some 3
  else none

/-- Equivalencia universal en kernel (P0-01): para TODO `x : Nat` (en centi-SBU), el evaluador
    del Motor Híbrido sobre las 3 reglas de `COIP art. 279` devuelve exactamente el mismo tramo
    que `tramoCoip279 x` (incluyendo `none` exclusivamente en `x = 40000` para `x > 0`, y las
    3 reglas devuelven `.noAplica` — nunca `.incumple` — cuando `x` cae fuera de su tramo). -/
theorem f5b_HB01_equivalencia_universal_motor_hibrido (x : Nat) :
    tramoMotorHibridoCoip279 x = tramoCoip279 x := by
  have hU : (UnidadTipada.sbu == UnidadTipada.otraNoCanonica) = false := by decide
  have hU2 : (UnidadTipada.sbu != UnidadTipada.sbu) = false := by decide
  have hD : ((1 : Nat) == 0) = false := by decide
  have hp1 : buscarBoolClave premisasCoip279 "clausula:codigo-organico-integral-penal:art-279:005" = some true := by decide
  have hp2 : buscarBoolClave premisasCoip279 "clausula:codigo-organico-integral-penal:art-279:003" = some true := by decide
  have hp3 : buscarBoolClave premisasCoip279 "clausula:codigo-organico-integral-penal:art-279:001" = some true := by decide
  have hc1 : (ResultadoHibrido.cumple "codigo-organico-integral-penal:art-279:005" == ResultadoHibrido.cumple "codigo-organico-integral-penal:art-279:005") = true := by decide
  have hn1 : (ResultadoHibrido.noAplica "codigo-organico-integral-penal:art-279:005" == ResultadoHibrido.cumple "codigo-organico-integral-penal:art-279:005") = false := by decide
  have hc2 : (ResultadoHibrido.cumple "codigo-organico-integral-penal:art-279:003" == ResultadoHibrido.cumple "codigo-organico-integral-penal:art-279:003") = true := by decide
  have hn2 : (ResultadoHibrido.noAplica "codigo-organico-integral-penal:art-279:003" == ResultadoHibrido.cumple "codigo-organico-integral-penal:art-279:003") = false := by decide
  have hc3 : (ResultadoHibrido.cumple "codigo-organico-integral-penal:art-279:001" == ResultadoHibrido.cumple "codigo-organico-integral-penal:art-279:001") = true := by decide
  have hn3 : (ResultadoHibrido.noAplica "codigo-organico-integral-penal:art-279:001" == ResultadoHibrido.cumple "codigo-organico-integral-penal:art-279:001") = false := by decide
  have hEv1 : evaluarReglaHibrida reglaCoip279Tramo1 (hechosCoip279 x) =
      if (0 < x ∧ x ≤ 20000) then .cumple "codigo-organico-integral-penal:art-279:005" else .noAplica "codigo-organico-integral-penal:art-279:005" := by
    unfold evaluarReglaHibrida reglaCoip279Tramo1
    simp only [hU, Bool.false_eq_true, ↓reduceIte, hechosCoip279, hp1, evaluarConExcepcion, evaluarCotasHibridas,
      hU2, hD, cumpleCotasHibridasQ, cumpleCotaHibridaQ, Bool.or_self, Int.ofNat_eq_natCast]
    by_cases h1 : 0 < x ∧ x ≤ 20000
    · rcases h1 with ⟨ha, hb⟩
      have hle : (x : Int) ≤ (20000 : Int) := by omega
      simp [ha, hb, hle]
    · by_cases ha : 0 < x
      · have hngt : ¬(x ≤ 20000) := by omega
        have hnle : ¬((x : Int) ≤ (20000 : Int)) := by omega
        simp [ha, hngt, hnle]
      · simp [ha]
  have hEv2 : evaluarReglaHibrida reglaCoip279Tramo2 (hechosCoip279 x) =
      if (20000 < x ∧ x < 40000) then .cumple "codigo-organico-integral-penal:art-279:003" else .noAplica "codigo-organico-integral-penal:art-279:003" := by
    unfold evaluarReglaHibrida reglaCoip279Tramo2
    simp only [hU, Bool.false_eq_true, ↓reduceIte, hechosCoip279, hp2, evaluarConExcepcion, evaluarCotasHibridas,
      hU2, hD, cumpleCotasHibridasQ, cumpleCotaHibridaQ, Bool.or_self, Int.ofNat_eq_natCast]
    by_cases h2 : 20000 < x ∧ x < 40000
    · rcases h2 with ⟨ha, hb⟩
      have hgt : (20000 : Int) < (x : Int) := by omega
      have hlt : (x : Int) < (40000 : Int) := by omega
      simp [ha, hb, hgt, hlt]
    · by_cases ha : 20000 < x
      · have hgt : (20000 : Int) < (x : Int) := by omega
        have hnlt : ¬((x : Int) < (40000 : Int)) := by omega
        simp [h2, hgt, hnlt]
      · have hngt : ¬((20000 : Int) < (x : Int)) := by omega
        simp [h2, hngt]
  have hEv3 : evaluarReglaHibrida reglaCoip279Tramo3 (hechosCoip279 x) =
      if (40000 < x) then .cumple "codigo-organico-integral-penal:art-279:001" else .noAplica "codigo-organico-integral-penal:art-279:001" := by
    unfold evaluarReglaHibrida reglaCoip279Tramo3
    simp only [hU, Bool.false_eq_true, ↓reduceIte, hechosCoip279, hp3, evaluarConExcepcion, evaluarCotasHibridas,
      hU2, hD, cumpleCotasHibridasQ, cumpleCotaHibridaQ, Bool.or_self, Int.ofNat_eq_natCast]
    by_cases h3 : 40000 < x
    · have hgt : (40000 : Int) < (x : Int) := by omega
      simp [h3, hgt]
    · have hngt : ¬((40000 : Int) < (x : Int)) := by omega
      simp [h3, hngt]
  unfold tramoMotorHibridoCoip279 tramoCoip279
  dsimp only
  rw [hEv1, hEv2, hEv3]
  dsimp only [reglaCoip279Tramo1, reglaCoip279Tramo2, reglaCoip279Tramo3]
  by_cases h0 : 0 < x
  · by_cases h200 : x ≤ 20000
    · simp [h0, h200, hc1]
    · by_cases h400 : x < 40000
      · have hgt200 : 20000 < x := Nat.lt_of_not_ge h200
        simp [h0, h200, hgt200, h400, hn1, hc2]
      · by_cases hgt400 : 40000 < x
        · simp [h0, h200, h400, hgt400, hn1, hn2, hc3]
        · have hx400 : x = 40000 := Nat.le_antisymm (Nat.le_of_not_lt hgt400) (Nat.le_of_not_lt h400)
          subst hx400
          simp [hn1, hn2, hn3]
  · have hx0 : x = 0 := Nat.eq_zero_of_not_pos h0
    subst hx0
    simp [hn1, hn2, hn3]

/-- Verificación en los 6 puntos de frontera (199,99 / 200 / 200,01 / 399,99 / 400 / 400,01 SBU)
    directamente sobre las reglas reales de `HibridoA4` (P0-01). -/
theorem f5b_HB01_seis_fronteras_motor_hibrido :
    tramoMotorHibridoCoip279 19999 = some 1 ∧
    tramoMotorHibridoCoip279 20000 = some 1 ∧
    tramoMotorHibridoCoip279 20001 = some 2 ∧
    tramoMotorHibridoCoip279 39999 = some 2 ∧
    tramoMotorHibridoCoip279 40000 = none ∧
    tramoMotorHibridoCoip279 40001 = some 3 ∧
    evaluarReglaHibrida reglaCoip279Tramo1 (hechosCoip279 40000) = .noAplica reglaCoip279Tramo1.id ∧
    evaluarReglaHibrida reglaCoip279Tramo2 (hechosCoip279 40000) = .noAplica reglaCoip279Tramo2.id ∧
    evaluarReglaHibrida reglaCoip279Tramo3 (hechosCoip279 40000) = .noAplica reglaCoip279Tramo3.id ∧
    evaluarReglaHibrida reglaCoip279Tramo2 (hechosCoip279 20000) = .noAplica reglaCoip279Tramo2.id := by
  decide +kernel

/-- Catálogo de hallazgos certificados en Fase 5B (`HB01`), sin solape contra los 151 previos
    (`126` históricos + `25` de Fase 5A) y acumulado exacto `151 + 1 = 152`. -/
def idsHallazgos5B : List String := ["HB01"]

def idsPrevios151 : List String :=
  idsHistoricos126 ++ (catalogoFase5A.map (fun r => r.idHallazgo))

theorem f5b_dedup_151_y_acumulado_152 :
    idsPrevios151.length = 151 ∧
    todosUnicosStr5 idsPrevios151 = true ∧
    sinSolapeStr5 idsHallazgos5B idsPrevios151 = true ∧
    totalErroresPrevios126 + catalogoFase5A.length + idsHallazgos5B.length = 152 := by
  decide +kernel

end LeyesEc.Fase5.MotorHibrido
