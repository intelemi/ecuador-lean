-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A4.Coip

open LeyesEc.Ejecutable

def slugCOIP : String := "codigo-organico-integral-penal"

/-- Tope general de penas privativas de libertad: 40 años = 480 meses (COIP arts. 55 y 59). -/
def topeGeneralPenaMeses : Nat := 480

/-- Tope agravado de acumulación para >= 3 delitos dolosos autónomos cuya suma > 40 años:
    60 años = 720 meses (COIP arts. 55 y 59). -/
def topeAgravadoAcumulacionMeses : Nat := 720

/-- Resultado tipado de dosimetría (P1-06, COIP arts. 44 y 57):
    Nunca fija automáticamente la pena ordinaria en el mínimo; cuando no aplican >= 2 atenuantes
    ni >= 1 agravante no constitutiva ni reincidencia, devuelve el intervalo legal `[min, max]`. -/
inductive ResultadoDosimetriaCOIP where
  | invalido
  | penaDeterminadaTerciosMes (numTercios : Nat)
  | rangoOrdinarioMeses (minMeses maxMeses : Nat)
  deriving Repr, DecidableEq, BEq

def penaModificadaArt44COIP (minMeses maxMeses numAtenNoConstitutivas numAgravNoConstitutivas : Nat)
    (esReincidente : Bool) : ResultadoDosimetriaCOIP :=
  if minMeses == 0 || minMeses > maxMeses then .invalido
  else if esReincidente || numAgravNoConstitutivas > 0 then
    .penaDeterminadaTerciosMes (min (maxMeses * 4) (topeGeneralPenaMeses * 3))
  else if numAtenNoConstitutivas >= 2 then
    .penaDeterminadaTerciosMes (minMeses * 2)
  else
    .rangoOrdinarioMeses minMeses maxMeses

/-- Acumulación de penas privativas de libertad (P1-06, COIP arts. 55 y 59):
    Rechaza listas vacías o penas cero y exige concurso real autónomo (`concursoRealAutonomo`).
    - Regla general: min(suma, min(2 * maxPena, 480)).
    - Excepción agravada: >= 3 delitos dolosos autónomos e independientes con suma > 480 meses:
      min(suma, min(2 * maxPena, 720)). -/
def penaAcumuladaCOIPMeses (penasMeses : List Nat) (concursoRealAutonomo todosDolosos : Bool) : Option Nat :=
  if !concursoRealAutonomo || penasMeses.isEmpty || penasMeses.any (· == 0) then none
  else
    let suma := penasMeses.foldl (· + ·) 0
    let maxP := penasMeses.foldl max 0
    let tope :=
      if todosDolosos && penasMeses.length >= 3 && suma > topeGeneralPenaMeses then
        topeAgravadoAcumulacionMeses
      else
        topeGeneralPenaMeses
    some (min suma (min (2 * maxP) tope))

/-- Acumulación de multas penales: hasta el doble de la máxima impuesta (COIP art. 55 inc. 2). -/
def multaAcumuladaCOIP (multasCtv : List Nat) : Option Nat :=
  if multasCtv.isEmpty then none
  else
    let suma := multasCtv.foldl (· + ·) 0
    let maxM := multasCtv.foldl max 0
    some (min suma (2 * maxM))

/-- Prescripción del ejercicio de la acción penal (P1-07, COIP arts. 16 num. 4 y 417):
    - Devuelve duración racional exacta en medios de mes `(numMediosMes, 2)` para no truncar
      el incremento de la mitad en terrorismo/delincuencia organizada (p. ej. 121 m -> 363/2 = 181,5 m).
    - Distingue expresamente el hito inicial del cómputo (comisión, inicio de instrucción fiscal,
      citación de querella o inicio de procedimiento contravencional).
    - El piso de 5 años (120/2 meses) en el numeral 7 se aplica por integración sistemática con
      los numerales 3.a y 4 del art. 417. -/
inductive HitoPrescripcionCOIP where
  | desdeComision
  | desdeInicioInstruccionFiscal
  | desdeCitacionQuerella
  | desdeInicioProcedimientoContravencional
  deriving Repr, DecidableEq, BEq

inductive TipoAccionPenalCOIP where
  | imprescriptibleArt16
  | publicoOrdinario (penaMaxMeses : Nat) (procesoIniciado : Bool)
  | publicoTerrorismoODelincOrg (penaMaxMeses : Nat) (procesoIniciado : Bool)
  | privado (procesoIniciado : Bool)
  | contravencion (procesoIniciado : Bool)
  deriving Repr, DecidableEq, BEq

def plazoPrescripcionAccionCOIPRacional : TipoAccionPenalCOIP → Option (Nat × Nat × HitoPrescripcionCOIP)
  | .imprescriptibleArt16 => none
  | .publicoOrdinario pMax proc =>
      let hito := if proc then .desdeInicioInstruccionFiscal else .desdeComision
      some (max (pMax * 2) 120, 2, hito)
  | .publicoTerrorismoODelincOrg pMax proc =>
      let hito := if proc then .desdeInicioInstruccionFiscal else .desdeComision
      some (max (pMax * 3) 120, 2, hito)
  | .privado false => some (12, 2, .desdeComision)
  | .privado true => some (48, 2, .desdeCitacionQuerella)
  | .contravencion false => some (6, 2, .desdeComision)
  | .contravencion true => some (24, 2, .desdeInicioProcedimientoContravencional)

/-- Requisitos de prisión preventiva (P1-08, COIP art. 534) y tope máximo nominal de caducidad
    (art. 541, estado `modulado` en el corpus, concordante con Const. art. 77 num. 9; no resuelve
    interrupciones concretas ni cómputo bajo modulación constitucional). -/
structure CasoPrisionPreventivaCOIP where
  esEjercicioPublico : Bool
  elementosDelitoSuficientes : Bool
  elementosAutoriaClaros : Bool
  medidasNoPrivInsuf : Bool
  penaMaxMeses : Nat
  deriving Repr, DecidableEq, BEq

def prisionPreventivaAdmisibleCOIP (c : CasoPrisionPreventivaCOIP) : Bool :=
  c.esEjercicioPublico &&
  c.elementosDelitoSuficientes &&
  c.elementosAutoriaClaros &&
  c.medidasNoPrivInsuf &&
  (c.penaMaxMeses > 12)

def caducidadPrisionPreventivaNominalMeses (penaMaxMeses : Nat) : Option Nat :=
  if penaMaxMeses == 0 then none
  else if penaMaxMeses <= 60 then some 6
  else some 12

/-- Procedimiento abreviado (P0-02, COIP arts. 635 y 636):
    - Exige penaAplicadaMeses > 0, penaSugeridaMeses > 0, penaSugeridaMeses <= penaMaxTipoMeses,
      3 * penaSugeridaMeses >= 2 * penaMinTipoMeses, 3 * penaAplicadaMeses >= 2 * penaMinTipoMeses
      y penaAplicadaMeses <= penaSugeridaMeses (rechaza pena cero y penas fuera de escala!).
    - Exige admisión libre del hecho y acreditación de la defensa.
    - Si `concurrenAgravantesOReincidencia` es `none` o `some true` (incidencia combinada de
      agravantes/reincidencia en art. 636), devuelve `none` para abstener L4. -/
structure CasoAbreviadoCOIP where
  penaMinTipoMeses : Nat
  penaMaxTipoMeses : Nat
  delitoExcluidoArt635 : Bool
  admisionHechoLibre : Bool
  defensorAcreditaConsentimiento : Bool
  concurrenAgravantesOReincidencia : Option Bool
  penaSugeridaMeses : Nat
  penaAplicadaMeses : Nat
  deriving Repr, DecidableEq, BEq

def evaluarAbreviadoCOIP (c : CasoAbreviadoCOIP) : Option Bool :=
  if c.penaMinTipoMeses == 0 || c.penaMinTipoMeses > c.penaMaxTipoMeses || c.penaMaxTipoMeses > 120 then
    some false
  else if c.delitoExcluidoArt635 || !c.admisionHechoLibre || !c.defensorAcreditaConsentimiento then
    some false
  else if c.penaSugeridaMeses == 0 || c.penaAplicadaMeses == 0 then
    some false
  else if c.penaSugeridaMeses > c.penaMaxTipoMeses || c.penaAplicadaMeses > c.penaSugeridaMeses then
    some false
  else if 3 * c.penaSugeridaMeses < 2 * c.penaMinTipoMeses || 3 * c.penaAplicadaMeses < 2 * c.penaMinTipoMeses then
    some false
  else
    match c.concurrenAgravantesOReincidencia with
    | some false => some true
    | _ => none

/-- Procedimiento directo (P1-09, COIP art. 640):
    Valida `sbuCtv > 0` únicamente cuando interviene la rama de delitos contra la propiedad
    (no bloquea la rama general <= 5 años cuando `sbuCtv == 0`). -/
def procedimientoDirectoAdmisibleCOIP (flagrante delitoExcluido contraPropiedad : Bool)
    (penaMaxMeses montoCtv sbuCtv : Nat) : Option Bool :=
  if !flagrante || delitoExcluido then some false
  else if penaMaxMeses > 0 && penaMaxMeses <= 60 then some true
  else if contraPropiedad then
    if sbuCtv == 0 then none
    else some (montoCtv <= 30 * sbuCtv)
  else some false

/-- Suspensión condicional de la pena (P1-09, COIP art. 630):
    Incorpora todos los presupuestos del art. 630 (pena <= 5 años, <= 72 h, no excluido,
    sin otra sentencia/proceso ni salida alternativa previa y sin necesidad de ejecución). -/
structure CasoSuspensionCondicionalCOIP where
  penaTipoMaxMeses : Nat
  horasDesdeDecision : Nat
  delitoExcluido : Bool
  tieneOtroProcesoOSentencia : Bool
  tuvoSalidaAlternativaPrevia : Bool
  noNecesidadEjecucionAcreditada : Bool
  deriving Repr, DecidableEq, BEq

def suspensionCondicionalAdmisibleCOIP (c : CasoSuspensionCondicionalCOIP) : Bool :=
  c.penaTipoMaxMeses > 0 &&
  c.penaTipoMaxMeses <= 60 &&
  c.horasDesdeDecision <= 72 &&
  (!c.delitoExcluido) &&
  (!c.tieneOtroProcesoOSentencia) &&
  (!c.tuvoSalidaAlternativaPrevia) &&
  c.noNecesidadEjecucionAcreditada

/-- Tabla general completa de multas COIP art. 70 (P0-03):
    Recibe el intervalo penal tipado completo con su unidad original, distingue los 15 numerales
    (incluyendo 1–30 días, 1–2 meses y 2–6 meses), separa infracciones sin pena privativa de
    libertad (multa específica del tipo) y abstiene (`none`) en rangos > 30 años (ET07) o no tipificados.
    Devuelve `(minSbuCtv, maxSbuCtv)` donde 100 = 1 SBU (25 = 25 % SBU). -/
inductive TramoPenaArt70COIP where
  | sinPenaPrivativa
  | dias1a30
  | meses1a2
  | meses2a6
  | meses6a1Anio
  | meses6a2Anios
  | anios1a3
  | anios3a5
  | anios5a7
  | anios7a10
  | anios10a13
  | anios13a16
  | anios16a19
  | anios19a22
  | anios22a26
  | anios26a30
  | superiorA30AniosET07
  | rangoNoTipificadoArt70
  deriving Repr, DecidableEq, BEq

inductive ResultadoMultaArt70COIP where
  | multaEspecificaDelTipo
  | rangoSbuCentesimas (minCentesimas maxCentesimas : Nat)
  | indeterminadoSinTramoArt70
  deriving Repr, DecidableEq, BEq

def rangoMultaArt70COIP : TramoPenaArt70COIP → ResultadoMultaArt70COIP
  | .sinPenaPrivativa => .multaEspecificaDelTipo
  | .dias1a30 => .rangoSbuCentesimas 25 25
  | .meses1a2 => .rangoSbuCentesimas 100 200
  | .meses2a6 => .rangoSbuCentesimas 200 300
  | .meses6a1Anio => .rangoSbuCentesimas 300 400
  | .meses6a2Anios => .rangoSbuCentesimas 300 800
  | .anios1a3 => .rangoSbuCentesimas 400 1000
  | .anios3a5 => .rangoSbuCentesimas 1000 1200
  | .anios5a7 => .rangoSbuCentesimas 1200 2000
  | .anios7a10 => .rangoSbuCentesimas 2000 4000
  | .anios10a13 => .rangoSbuCentesimas 4000 6000
  | .anios13a16 => .rangoSbuCentesimas 10000 30000
  | .anios16a19 => .rangoSbuCentesimas 30000 60000
  | .anios19a22 => .rangoSbuCentesimas 60000 80000
  | .anios22a26 => .rangoSbuCentesimas 80000 100000
  | .anios26a30 => .rangoSbuCentesimas 100000 150000
  | .superiorA30AniosET07 => .indeterminadoSinTramoArt70
  | .rangoNoTipificadoArt70 => .indeterminadoSinTramoArt70

-- Teoremas verificados en el kernel de Lean 4 (COIP)

theorem coip_acumulacion_topes_y_validaciones :
    penaAcumuladaCOIPMeses [300, 300] true true = some 480 ∧
    penaAcumuladaCOIPMeses [360, 360, 360] true true = some 720 ∧
    penaAcumuladaCOIPMeses [180, 180, 180] true true = some 360 ∧
    penaAcumuladaCOIPMeses [300, 300, 300] true false = some 480 ∧
    penaAcumuladaCOIPMeses [] true true = none := by
  decide +kernel

theorem coip_prescripcion_racional_sin_truncamiento :
    plazoPrescripcionAccionCOIPRacional (.publicoOrdinario 24 false) = some (120, 2, .desdeComision) ∧
    plazoPrescripcionAccionCOIPRacional (.publicoTerrorismoODelincOrg 121 true) = some (363, 2, .desdeInicioInstruccionFiscal) ∧
    plazoPrescripcionAccionCOIPRacional .imprescriptibleArt16 = none ∧
    plazoPrescripcionAccionCOIPRacional (.privado true) = some (48, 2, .desdeCitacionQuerella) ∧
    plazoPrescripcionAccionCOIPRacional (.contravencion false) = some (6, 2, .desdeComision) := by
  decide +kernel

theorem coip_abreviado_rechaza_cero_y_exceso_escala :
    evaluarAbreviadoCOIP ⟨36, 60, false, true, true, some false, 24, 24⟩ = some true ∧
    evaluarAbreviadoCOIP ⟨36, 60, false, true, true, some false, 24, 0⟩ = some false ∧
    evaluarAbreviadoCOIP ⟨36, 60, false, true, true, some false, 600, 24⟩ = some false ∧
    evaluarAbreviadoCOIP ⟨36, 60, false, true, true, some false, 23, 23⟩ = some false ∧
    evaluarAbreviadoCOIP ⟨36, 60, false, true, true, some true, 36, 36⟩ = none := by
  decide +kernel

theorem coip_art70_distingue_tramos_cortos_y_sin_ppl :
    rangoMultaArt70COIP .sinPenaPrivativa = .multaEspecificaDelTipo ∧
    rangoMultaArt70COIP .dias1a30 = .rangoSbuCentesimas 25 25 ∧
    rangoMultaArt70COIP .meses1a2 = .rangoSbuCentesimas 100 200 ∧
    rangoMultaArt70COIP .meses2a6 = .rangoSbuCentesimas 200 300 ∧
    rangoMultaArt70COIP .superiorA30AniosET07 = .indeterminadoSinTramoArt70 := by
  decide +kernel

theorem coip_dosimetria_y_directo_p1 :
    penaModificadaArt44COIP 36 60 0 0 false = .rangoOrdinarioMeses 36 60 ∧
    penaModificadaArt44COIP 36 60 2 0 false = .penaDeterminadaTerciosMes 72 ∧
    penaModificadaArt44COIP 36 60 2 1 false = .penaDeterminadaTerciosMes 240 ∧
    procedimientoDirectoAdmisibleCOIP true false false 48 0 0 = some true ∧
    procedimientoDirectoAdmisibleCOIP true false true 84 1380000 0 = none := by
  decide +kernel

end LeyesEc.Ejecutable.A4.Coip
