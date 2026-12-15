-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.Codigos.Base4C
import LeyesEc.Corpus.C02

/-!
# LeyesEc.Fase4.Codigos.CodigoTrabajoExt — Profundización ejecutable del Código del Trabajo (24 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-del-trabajo.jsonl`):
- Art. 15: período de prueba exigiendo primer contrato indefinido y ausencia de prueba previa; exoneración de 6 meses
  sobre toda la plantilla solo en inicio de operaciones y únicamente sobre el incremento en ampliación/diversificación.
- Art. 17: distingue eventual por reemplazo (sin tope de 180 días), eventual por mayor demanda (`≤ 180 días` en 365) y
  ocasional (`≤ 30 días` en 1 año), con incremento exacto `+35 %` (`Q4C`) sobre el valor hora del salario básico sectorial.
- Art. 42 num. 33: cuota permanente del 4 % de discapacidad verificada mediante desigualdad exacta sin redondeo implícito.
- Arts. 71, 74 y 75: liquidación `1/24` en `Q4C`, recargo `+100 %` exigiendo labores técnicas/confianza + negativa patronal
  + salida sin goce, y acumulación hasta 3 años consecutivos.
- Arts. 100, 105–106, 112, 114, 154, 175, 187, 195-1 y 195-2: utilidades complementarias, plazos 15d/30d, exclusión de
  base de 13.º/14.º, estabilidad reforzada por embarazo/enfermedad/dirigencia y acción de despido ineficaz (30 días).
- Arts. 196 y 202: fondo de reserva por años completos posteriores al primero (`13 meses → 0` años completos), recargo
  `+50 %` solo con sentencia favorable e interés anual del 6 % para no afiliados.
- Arts. 369, 370, 373 y 374: incorpora la sustitución normativa expresa de los arts. 367–368 (abstención `.indeterminadoL4`
  remitiendo a la normativa vigente del IESS) y la discrecionalidad judicial de rebaja en trabajo ocasional `< 6 días`.
- Arts. 402 y 403: plazo de pago inspector `[30, 60]` días, recargo 50 % judicial, y prescripción diferenciando regla
  ordinaria (`> 3 años` desde accidente) vs manifestación tardía acreditada por informe IESS (siempre con techo `4 años`).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Régimen de exoneración temporal del tope del 15 % de trabajadores en período de prueba (CT art. 15). -/
inductive RegimenExoneracionPruebaCT where
  | ninguna
  | inicioOperaciones6Meses
  | ampliacionODiversificacion6Meses (incrementoTrabajadores : Nat)
  deriving DecidableEq, Repr

/-- Modalidades de contratación temporal del art. 17 CT. -/
inductive ModalidadTemporalArt17CT where
  | eventualReemplazoPersonal
  | eventualMayorDemanda
  | ocasionalEmergente
  deriving DecidableEq, Repr

/-- Art. 15 CT: validez del período de prueba exigiendo primer contrato indefinido, ausencia de prueba previa y respeto
    al cupo del 15 % (con exoneración total en inicio de operaciones o solo sobre el incremento en ampliación). -/
def periodoPruebaValidoArt15CT
    (esContratoIndefinidoPrimeraVez sinPruebaPreviaConEmpleador esServicioDomestico : Bool)
    (diasPrueba trabajadoresEnPrueba totalTrabajadores : Nat)
    (regimenExoneracion : RegimenExoneracionPruebaCT) : Bool :=
  if !(esContratoIndefinidoPrimeraVez && sinPruebaPreviaConEmpleador) then
    false
  else
    let maxDias := if esServicioDomestico then 15 else 90
    let cumpleCupo :=
      match regimenExoneracion with
      | .ninguna =>
          trabajadoresEnPrueba * 100 ≤ 15 * totalTrabajadores
      | .inicioOperaciones6Meses =>
          true
      | .ampliacionODiversificacion6Meses incTrab =>
          let baseExistente := totalTrabajadores - incTrab
          let pruebaEnBase := trabajadoresEnPrueba - incTrab
          pruebaEnBase * 100 ≤ 15 * baseExistente
    (diasPrueba ≤ maxDias) && cumpleCupo

/-- Art. 17 CT: valor hora exacto en `Q4C` (`+35 %` sobre el valor hora del salario básico del sector) verificando límites
    temporales solo para mayor demanda (`≤ 180d`) y ocasional (`≤ 30d`), sin tope de 180d en reemplazo de personal. -/
def valorHoraRecargadoArt17CT
    (modalidad : ModalidadTemporalArt17CT) (diasEnAnio valorHoraBasicoSectorialCentavos : Nat) : Eval4C Q4C :=
  let plazoValido :=
    match modalidad with
    | .eventualReemplazoPersonal => true
    | .eventualMayorDemanda      => diasEnAnio ≤ 180
    | .ocasionalEmergente        => diasEnAnio ≤ 30
  if !plazoValido then
    .entradaInvalida "CT art. 17: excede duración máxima legal (180 días mayor demanda / 30 días ocasional)."
  else
    .determinado { num := valorHoraBasicoSectorialCentavos * 135, den := 100 }

/-- Art. 42 num. 33 CT: cumplimiento exacto de la cuota permanente del 4 % en empleadores con ≥ 25 trabajadores
    (sin redondeo a la baja por división entera). -/
def cumpleCuotaDiscapacidadArt42Num33CT (totalTrabajadores contratadosConDiscapacidad : Nat) : Bool :=
  (totalTrabajadores < 25) || (100 * contratadosConDiscapacidad ≥ 4 * totalTrabajadores)

/-- Arts. 71, 74 y 75 CT: liquidación exacta en `Q4C` (`1/24` anual; doble `2/24` solo si concurren labores técnicas o
    de confianza + negativa patronal en un año + salida del servicio sin gozarlas) y acumulación máx 3 años. -/
def liquidacionVacacionesExactaArt71_74CT
    (remuneracionAnualCentavos : Nat)
    (esLaborTecnicaOConfianza negadaPorEmpleador salioSinGozarlas : Bool) : Q4C :=
  if esLaborTecnicaOConfianza && negadaPorEmpleador && salioSinGozarlas then
    { num := remuneracionAnualCentavos * 2, den := 24 }
  else
    { num := remuneracionAnualCentavos, den := 24 }

def acumulacionVacacionesValidaArt75CT (aniosConsecutivosNoGozados : Nat) : Bool :=
  aniosConsecutivosNoGozados ≤ 3

/-- Arts. 100, 105, 106, 112 y 114 CT: reglas deterministas de utilidades complementarias, plazos de pago/depósito y
    exclusión de la 13.ª y 14.ª remuneraciones de la base de aportes IESS, fondo de reserva, indemnizaciones y vacaciones. -/
def participaUtilidadesUsuariaArt100CT (esTrabajadorEmpresaComplementaria : Bool) : Bool :=
  esTrabajadorEmpresaComplementaria

def plazosUtilidadesDiasArt105_106CT : Nat × Nat := (15, 30)
def decimoComputaEnBaseAportesOIndemnizacionArt112_114CT : Bool := false

/-- Arts. 154, 175, 187, 195-1 y 195-2 CT: protecciones de estabilidad y plazo de acción de despido ineficaz (30 días). -/
def protegidoIncapacidadEmbarazoOEnfermedadArt154_175CT (mesesAusencia : Nat) : Bool :=
  mesesAusencia ≤ 12

def despidoIneficazEnPlazoArt187_195_2CT
    (esEmbarazoOMaternidadOActoDirigenteOAnioPosterior : Bool) (diasDesdeDespido : Nat) : Bool :=
  esEmbarazoOMaternidadOActoDirigenteOAnioPosterior && (diasDesdeDespido ≤ 30)

/-- Arts. 196 y 202 CT: fondo de reserva acumulado exacto en `Q4C` por cada **año completo posterior al primero**
    (`meses < 24 → 0` años completos), con recargo `+50 %` solo mediando sentencia judicial favorable y `6 %` anual si no afiliado. -/
def aniosCompletosFondoReservaArt196CT (mesesServicio : Nat) : Nat :=
  if mesesServicio < 24 then 0 else (mesesServicio / 12) - 1

def fondoReservaExigibleArt196_202CT
    (mesesServicio remuneracionMensualCentavos aniosInteresNoAfiliado : Nat)
    (noAfiliadoIESS sentenciaFavorableEnTodoOEnParte : Bool) : Q4C :=
  let aniosComp := aniosCompletosFondoReservaArt196CT mesesServicio
  let capital := aniosComp * remuneracionMensualCentavos
  let interesPct := if noAfiliadoIESS then 6 * aniosInteresNoAfiliado else 0
  let recargoPct := if sentenciaFavorableEnTodoOEnParte then 50 else 0
  { num := capital * (100 + interesPct + recargoPct), den := 100 }

/-- Arts. 369, 370, 373 y 374 CT: por mandato expreso del art. 367 (y art. 368), las reglas de cálculo de los arts.
    369–373 se sustituyen por las normas vigentes del IESS (abstención `.indeterminadoL4`), y la rebaja del art. 374
    en trabajo ocasional `< 6 días` es discrecional judicialmente (`.indeterminadoL4`). -/
def evaluarIndemnizacionRiesgoArt369_374CT (aplicaSustitucionIESSArt367 : Bool) (diasObraOcasional : Nat) : Eval4C String :=
  if aplicaSustitucionIESSArt367 then
    .indeterminadoL4 "CT arts. 367–368: las normas de cálculo de los arts. 369–373 se sustituyen por las disposiciones vigentes del IESS."
  else if diasObraOcasional < 6 then
    .indeterminadoL4 "CT art. 374: rebaja judicial discrecional de hasta el 50 % en trabajo ocasional < 6 días."
  else
    .indeterminadoL4 "CT arts. 369–373: requiere verificación de inaplicabilidad residual de la normativa del IESS."

/-- Arts. 402 y 403 CT: plazo del inspector `[30, 60]` días y prescripción distinguiendo regla ordinaria (`> 3 años` desde
    el accidente) vs manifestación tardía acreditada por informe IESS (`> 3 años` desde informe), siempre con techo `4 años`. -/
def plazoInspectorPagoValidoArt402CT (diasConcedidos : Nat) : Bool :=
  (30 ≤ diasConcedidos) && (diasConcedidos ≤ 60)

def accionRiesgoPrescritaArt403CT
    (aniosDesdeAccidente aniosDesdeInformeIESS : Nat)
    (manifestacionPosterior tieneInformeComisionCalificadora : Bool) : Bool :=
  if aniosDesdeAccidente > 4 then
    true
  else if manifestacionPosterior && tieneInformeComisionCalificadora then
    aniosDesdeInformeIESS > 3
  else
    aniosDesdeAccidente > 3

/-- Certifica las reglas del período de prueba: primer contrato, ampliación solo sobre incremento y tope 15d/90d (art. 15 CT). -/
theorem f4c_ct_art15_periodo_prueba_estricto :
    periodoPruebaValidoArt15CT false true false 30 1 10 .ninguna = false ∧
    periodoPruebaValidoArt15CT true false false 30 1 10 .ninguna = false ∧
    periodoPruebaValidoArt15CT true true true 15 1 10 .ninguna = true ∧
    periodoPruebaValidoArt15CT true true false 90 20 100 (.ampliacionODiversificacion6Meses 10) = true ∧
    periodoPruebaValidoArt15CT true true false 90 30 100 (.ampliacionODiversificacion6Meses 10) = false := by
  decide

/-- Certifica la precisión exacta de fondo de reserva por años completos posteriores al primero (13 meses → 0) y sentencia favorable (arts. 196 y 202 CT). -/
theorem f4c_ct_art196_202_fondo_reserva_exacto :
    aniosCompletosFondoReservaArt196CT 13 = 0 ∧
    aniosCompletosFondoReservaArt196CT 24 = 1 ∧
    fondoReservaExigibleArt196_202CT 13 100000 0 false false = { num := 0, den := 100 } ∧
    fondoReservaExigibleArt196_202CT 24 100000 0 false true = { num := 15000000, den := 100 } := by
  decide

/-- Certifica la distinción entre prescripción ordinaria y manifestación tardía acreditada en riesgos del trabajo (art. 403 CT). -/
theorem f4c_ct_art403_prescripcion_riesgos :
    accionRiesgoPrescritaArt403CT 4 1 false false = true ∧
    accionRiesgoPrescritaArt403CT 4 1 true true = false ∧
    accionRiesgoPrescritaArt403CT 5 1 true true = true := by
  decide

/-- Certifica la abstención L4 por sustitución normativa del IESS (arts. 367–373) y la cuota exacta del 4 % (art. 42 num. 33). -/
theorem f4c_ct_art367_l4_y_cuota_4pct :
    (match evaluarIndemnizacionRiesgoArt369_374CT true 10 with | .indeterminadoL4 _ => true | _ => false) = true ∧
    cumpleCuotaDiscapacidadArt42Num33CT 26 1 = false ∧
    cumpleCuotaDiscapacidadArt42Num33CT 26 2 = true ∧
    cumpleCuotaDiscapacidadArt42Num33CT 24 0 = true := by
  decide

/-- Lista de 24 anclas literales NUEVAS (id, índice real en corpus) verificadas en `codigo-del-trabajo`. -/
def anclasNuevas_ct : List (String × Nat) := [
  ("art-15", 14),
  ("art-17", 18),
  ("art-42", 48),
  ("art-71", 84),
  ("art-74", 87),
  ("art-75", 88),
  ("art-100", 114),
  ("art-105", 120),
  ("art-106", 122),
  ("art-112", 128),
  ("art-114", 130),
  ("art-154", 176),
  ("art-175", 203),
  ("art-187", 215),
  ("art-195-1", 224),
  ("art-195-2", 225),
  ("art-196", 227),
  ("art-202", 233),
  ("art-369", 428),
  ("art-370", 429),
  ("art-373", 432),
  ("art-374", 433),
  ("art-402", 461),
  ("art-403", 462)
]

/-- Anclas previas ya cubiertas en Bloques A1–A6 para `codigo-del-trabajo` (control de 0 solape). -/
def anclasPreviasA1A6_ct : List String := ["art-111", "art-113", "art-136", "art-152", "art-152-1", "art-155", "art-184", "art-185", "art-188", "art-190", "art-195-3", "art-216", "art-44", "art-47", "art-47-1", "art-47-2", "art-49", "art-50", "art-55", "art-628", "art-635", "art-636", "art-637", "art-69", "art-97"]

/-- Certifica en kernel que las 24 anclas nuevas de `codigo-del-trabajo` existen en sus índices exactos y están en estado `.vigente`. -/
theorem f4c_ct_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-del-trabajo» anclasNuevas_ct = true := by
  decide +kernel

/-- Certifica en kernel que las 24 anclas nuevas de `codigo-del-trabajo` son únicas y 100 % disjuntas de las anclas previas A1–A6. -/
theorem f4c_ct_anclas_disjuntas_a1a6 :
    todosUnicosStr (anclasNuevas_ct.map Prod.fst) = true ∧
    sinSolapeAnclas (anclasNuevas_ct.map Prod.fst) anclasPreviasA1A6_ct = true ∧
    anclasNuevas_ct.length = 24 := by
  decide +kernel

end LeyesEc.Fase4
