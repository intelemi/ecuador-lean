-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.Codigos.Base4C
import LeyesEc.Corpus.C03

/-!
# LeyesEc.Fase4.Codigos.CootadExt — Profundización ejecutable del COOTAD (23 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion.jsonl`):
- Arts. 233, 235, 242, 244–245, 247–249: cronograma con desigualdades estrictas (`< 30 jul`, `< 10 sep`),
  sanción relativa `fechaAprobacion + 3 días` (no fecha fija), y piso social `≥ 10 %` ingresos no tributarios.
- Arts. 318–319, 321–324: aprobación legislativa obligatoria previa (2 debates + mayoría absoluta) antes de sanción,
  silencio de 8 días, objeción o insistencia 2/3.
- Arts. 507–508, 512: recargos condicionados al transcurso de 1 año desde declaratoria/notificación y excepciones del art. 507;
  12 quincenas de descuento predial urbano y recargo del 10 % desde julio.
- Arts. 533, 535, 549, 553, 556 y 559: alcabala exacta en `Q4C`, rebaja patente con L4 en tramo discrecional,
  1,5‰ activos totales exacto en `Q4C` y plusvalía con deducción 5 %/año + abstención L4 si falta el informe de
  desvalorización monetaria del Banco Central del Ecuador (`art. 559 lit. b`).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Ajuste porcentual del impuesto predial urbano según mes y quincena (COOTAD art. 512). -/
inductive AjustePredialCOOTAD where
  | descuentoPct (pct : Nat)
  | recargoPct (pct : Nat)
  | mesInvalido
  deriving DecidableEq, Repr

/-- Fase ejecutiva tras la aprobación legislativa de una ordenanza (COOTAD art. 322). -/
inductive AccionEjecutivoOrdenanzaCOOTAD where
  | sancionaEnPlazo
  | silencioMasDe8Dias
  | objetaConAllanamiento
  | objetaConInsistencia (votosInsistencia : Nat)
  deriving DecidableEq, Repr

/-- Arts. 318 y 319 COOTAD: horas mínimas de anticipación de convocatoria (72 h ordinaria, 24 h extraordinaria). -/
def anticipoConvocatoriaGADHoras (esExtraordinaria : Bool) : Nat :=
  if esExtraordinaria then 24 else 72

/-- Arts. 321, 322, 323 y 324 COOTAD: voto dirimente en empate, umbrales de votación y remisión de gaceta en 90 días. -/
def umbralMayoriaAbsolutaGAD (totalMiembros : Nat) : Nat := totalMiembros / 2 + 1
def umbralDosTerciosGAD (totalMiembros : Nat) : Nat := (2 * totalMiembros + 2) / 3
def plazoRemisionGacetaAsambleaDiasArt324COOTAD : Nat := 90

/-- Art. 322 COOTAD: validez de aprobación y promulgación de ordenanza.
    Exige SIEMPRE aprobación legislativa previa (`totalMiembros > 0`, `debatesDiasDistintos ≥ 2` y `votosFavor ≥ mayoría absoluta`)
    antes de evaluar sanción, silencio de 8 días, allanamiento o insistencia con 2/3. -/
def ordenanzaVigenteArt322COOTAD
    (totalMiembros votosFavor debatesDiasDistintos : Nat)
    (accionEjecutivo : AccionEjecutivoOrdenanzaCOOTAD) : Bool :=
  let aprobadaLegislativo :=
    (totalMiembros > 0) && (debatesDiasDistintos ≥ 2) && (votosFavor ≥ umbralMayoriaAbsolutaGAD totalMiembros)
  if !aprobadaLegislativo then
    false
  else
    match accionEjecutivo with
    | .sancionaEnPlazo        => true
    | .silencioMasDe8Dias     => true
    | .objetaConAllanamiento  => true
    | .objetaConInsistencia v => v ≥ umbralDosTerciosGAD totalMiembros

/-- Arts. 233, 235, 242, 244, 245, 247 y 248 COOTAD: valida una secuencia real de días ordinales de un año no bisiesto
    respetando las desigualdades estrictas (`< 30 jul = 211`, `< 10 sep = 253`), topes inclusivos (`≤ 31 oct = 304`,
    `≤ 20 nov = 324`, `≤ 10 dic = 344`, `≤ 15 dic = 349`, `≤ 20 dic = 354`) y sanción dentro de 3 días tras aprobación. -/
def cronogramaPresupuestoValidoArt233_248COOTAD
    (dEstimacion dPoa dProyecto dInforme dAprobacion dVeto dPronunciamiento dSancion : Nat) : Bool :=
  (dEstimacion < 211) && (dPoa < 253) && (dEstimacion ≤ dPoa) &&
  (dProyecto ≤ 304) && (dPoa ≤ dProyecto) &&
  (dInforme ≤ 324) && (dProyecto ≤ dInforme) &&
  (dAprobacion ≤ 344) && (dInforme ≤ dAprobacion) &&
  (dVeto ≤ 349) && (dAprobacion ≤ dVeto) &&
  (dPronunciamiento ≤ 354) && (dVeto ≤ dPronunciamiento) &&
  (dSancion ≥ dPronunciamiento) && (dSancion ≤ dPronunciamiento + 3) && (dSancion < 365)

/-- Art. 249 COOTAD: asignación mínima del 10 % de ingresos no tributarios a grupos de atención prioritaria. -/
def cumplePisoSocialArt249COOTAD (ingresosNoTributarios asignacionSocial : Nat) : Bool :=
  10 * asignacionSocial ≥ ingresosNoTributarios

/-- Art. 512 COOTAD: descuentos quincenales enero–junio (`10,9,8,7,6,5,4,3,3,2,2,1` %) y recargo del 10 % desde julio. -/
def ajustePredialUrbanoArt512COOTAD (mes : Nat) (primeraQuincena : Bool) : AjustePredialCOOTAD :=
  match mes, primeraQuincena with
  | 1, true  => .descuentoPct 10
  | 1, false => .descuentoPct 9
  | 2, true  => .descuentoPct 8
  | 2, false => .descuentoPct 7
  | 3, true  => .descuentoPct 6
  | 3, false => .descuentoPct 5
  | 4, true  => .descuentoPct 4
  | 4, false => .descuentoPct 3
  | 5, true  => .descuentoPct 3
  | 5, false => .descuentoPct 2
  | 6, true  => .descuentoPct 2
  | 6, false => .descuentoPct 1
  | m, _     => if 7 ≤ m && m ≤ 12 then .recargoPct 10 else .mesInvalido

/-- Arts. 507 y 508 COOTAD: recargos anuales en unidades por mil exigiendo ausencia de exención del art. 507
    y transcurso de 1 año desde declaratoria de zona de promoción inmediata (lit. a) o notificación (lit. b). -/
def recargoUrbanoPorMilArt507_508COOTAD
    (noEdificadoZonaUrbanizada exentoArt507 enZonaPromocionInmediata construccionObsoleta
     transcurrioAnioDeclaracion transcurrioAnioNotificacion : Bool) : Nat :=
  let base507 := if noEdificadoZonaUrbanizada && (!exentoArt507) then 2 else 0
  let adic508a := if enZonaPromocionInmediata && noEdificadoZonaUrbanizada && (!exentoArt507) && transcurrioAnioDeclaracion then 1 else 0
  let adic508b := if enZonaPromocionInmediata && construccionObsoleta && transcurrioAnioNotificacion then 2 else 0
  base507 + adic508a + adic508b

/-- Arts. 533 y 535 COOTAD: impuesto de alcabala exacto en `Q4C` (centavos exactos sobre `1000000`, cero truncamiento). -/
def rebajaAlcabalaPctArt533COOTAD : Nat → Nat
  | 1 => 40
  | 2 => 30
  | 3 => 20
  | _ => 0

def calcularAlcabalaExactaArt533_535COOTAD
    (baseCentavos anioDesdeTransferenciaPrev : Nat) (esPermuta : Bool) : Q4C :=
  let factorTenencia := 100 - rebajaAlcabalaPctArt533COOTAD anioDesdeTransferenciaPrev
  let factorPermuta := if esPermuta then 75 else 100
  { num := baseCentavos * factorTenencia * factorPermuta, den := 1000000 }

/-- Art. 549 COOTAD: rebaja de patente municipal (pérdidas -> mitad exacta en `Q4C`; descenso > 50 % -> abstención L4). -/
def evaluarRebajaPatenteArt549COOTAD
    (impuestoBaseCentavos : Nat) (demostroPerdidas descensoUtilidadMayor50 : Bool) : Eval4C Q4C :=
  if demostroPerdidas then
    .determinado { num := impuestoBaseCentavos, den := 2 }
  else if descensoUtilidadMayor50 then
    .indeterminadoL4 "COOTAD art. 549: reducción 'hasta de la tercera parte' requiere determinación discrecional municipal."
  else
    .determinado { num := impuestoBaseCentavos, den := 1 }

/-- Art. 553 COOTAD: impuesto del 1,5 por mil sobre activos totales en `Q4C` (base = activos - obligaciones ≤ 1 año - contingentes). -/
def calcularActivosTotalesExactoArt553COOTAD (activosTotales obligacionesCortoPlazo pasivosContingentes : Nat) : Q4C :=
  let base := activosTotales - (obligacionesCortoPlazo + pasivosContingentes)
  { num := base * 15, den := 10000 }

/-- Arts. 556 y 559 COOTAD: impuesto a la utilidad/plusvalía urbana en `Q4C`.
    Requiere el dato de desvalorización monetaria del BCE (`art. 559 lit. b`) y ausencia de modificación por ordenanza;
    si falta cualquiera de los dos y `aniosTenencia < 20`, se abstiene en L4. -/
def calcularPlusvaliaExactaArt556_559COOTAD
    (utilidadLiquidaCentavos aniosTenencia : Nat)
    (tarifaOrdenanzaModificadaSinDato : Bool)
    (deduccionDesvalorizacionBCE : Option Nat) : Eval4C Q4C :=
  if aniosTenencia ≥ 20 then
    .determinado { num := 0, den := 1000 }
  else if tarifaOrdenanzaModificadaSinDato then
    .indeterminadoL4 "COOTAD art. 556: porcentaje del 10 % puede ser modificado mediante ordenanza cantonal."
  else
    match deduccionDesvalorizacionBCE with
    | none => .indeterminadoL4 "COOTAD art. 559 lit. b: requiere deducción por desvalorización de la moneda según informe del BCE."
    | some desval =>
        let pctGravable := 100 - 5 * aniosTenencia
        let trasAniosNum := utilidadLiquidaCentavos * pctGravable
        let baseNum := if trasAniosNum > 100 * desval then trasAniosNum - 100 * desval else 0
        .determinado { num := baseNum, den := 1000 }

/-- Certifica que una ordenanza con 0 votos favorables JAMÁS se aprueba por silencio de 8 días (art. 322 COOTAD). -/
theorem f4c_cootad_art322_requiere_aprobacion_previa :
    ordenanzaVigenteArt322COOTAD 10 0 2 .silencioMasDe8Dias = false ∧
    ordenanzaVigenteArt322COOTAD 10 6 1 .sancionaEnPlazo = false ∧
    ordenanzaVigenteArt322COOTAD 10 6 2 .silencioMasDe8Dias = true ∧
    ordenanzaVigenteArt322COOTAD 10 6 2 (.objetaConInsistencia 6) = false ∧
    ordenanzaVigenteArt322COOTAD 10 6 2 (.objetaConInsistencia 7) = true := by
  decide

/-- Certifica las desigualdades estrictas `< 30 jul` y `< 10 sep` del cronograma presupuestario GAD (arts. 233–248 COOTAD). -/
theorem f4c_cootad_cronograma_desigualdades_estrictas :
    cronogramaPresupuestoValidoArt233_248COOTAD 210 252 304 324 344 349 354 357 = true ∧
    cronogramaPresupuestoValidoArt233_248COOTAD 211 252 304 324 344 349 354 357 = false ∧
    cronogramaPresupuestoValidoArt233_248COOTAD 210 253 304 324 344 349 354 357 = false := by
  decide

/-- Certifica la abstención L4 en plusvalía sin informe del BCE y la exoneración total desde los 20 años (arts. 556 y 559 COOTAD). -/
theorem f4c_cootad_art559_plusvalia_bce_y_20_anios :
    (match calcularPlusvaliaExactaArt556_559COOTAD 100000 5 false none with | .indeterminadoL4 _ => true | _ => false) = true ∧
    calcularPlusvaliaExactaArt556_559COOTAD 100000 20 false none = .determinado { num := 0, den := 1000 } := by
  decide

/-- Certifica la exigencia del transcurso de 1 año en art. 508 y las 12 quincenas de art. 512 COOTAD. -/
theorem f4c_cootad_art508_y_512 :
    recargoUrbanoPorMilArt507_508COOTAD true false true false false false = 2 ∧
    recargoUrbanoPorMilArt507_508COOTAD true false true false true false = 3 ∧
    recargoUrbanoPorMilArt507_508COOTAD true true true false true false = 0 ∧
    ajustePredialUrbanoArt512COOTAD 1 true = .descuentoPct 10 ∧
    ajustePredialUrbanoArt512COOTAD 7 true = .recargoPct 10 := by
  decide

/-- Lista de 23 anclas literales NUEVAS (id, índice real en corpus) verificadas en `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion`. -/
def anclasNuevas_cootad : List (String × Nat) := [
  ("art-233", 251),
  ("art-235", 253),
  ("art-242", 260),
  ("art-244", 262),
  ("art-245", 263),
  ("art-247", 265),
  ("art-248", 266),
  ("art-249", 267),
  ("art-318", 339),
  ("art-319", 340),
  ("art-321", 342),
  ("art-322", 343),
  ("art-323", 344),
  ("art-324", 345),
  ("art-507", 485),
  ("art-508", 486),
  ("art-512", 490),
  ("art-533", 512),
  ("art-535", 514),
  ("art-549", 530),
  ("art-553", 534),
  ("art-556", 537),
  ("art-559", 540)
]

/-- Anclas previas ya cubiertas en Bloques A1–A6 para `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion` (control de 0 solape). -/
def anclasPreviasA1A6_cootad : List String := ["art-15", "art-192", "art-198", "art-198-1", "art-22", "art-26", "art-320", "art-336", "art-504", "art-517", "art-548", "disposicion-transitoria-octava", "disposicion-transitoria-primera-2"]

/-- Certifica en kernel que las 23 anclas nuevas de `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion` existen en sus índices exactos y están en estado `.vigente`. -/
theorem f4c_cootad_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» anclasNuevas_cootad = true := by
  decide +kernel

/-- Certifica en kernel que las 23 anclas nuevas de `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion` son únicas y 100 % disjuntas de las anclas previas A1–A6. -/
theorem f4c_cootad_anclas_disjuntas_a1a6 :
    todosUnicosStr (anclasNuevas_cootad.map Prod.fst) = true ∧
    sinSolapeAnclas (anclasNuevas_cootad.map Prod.fst) anclasPreviasA1A6_cootad = true ∧
    anclasNuevas_cootad.length = 23 := by
  decide +kernel

end LeyesEc.Fase4
