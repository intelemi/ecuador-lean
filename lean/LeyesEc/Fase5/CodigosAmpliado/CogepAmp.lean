-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.CogepAmp — Ampliación profunda COGEP (26 anclas nuevas)

Modela capítulos ejecutables restantes del COGEP diferenciando explícitamente unidades procesales
(días hábiles conforme arts. 73 y 78 COGEP vs. horas), separando regularidad de citación por
boletas e inicio del término para contestar por prensa (arts. 55–56), tipificando modificaciones de
términos (arts. 75–76), separando calificación oportuna (art. 146) de admisibilidad (art. 147), y
completando requisitos de allanamiento (arts. 241–242), oposición ejecutiva (arts. 372–373) e
insolvencia (art. 416), con 0 solape frente a A1–A6 (19) y 4C (25).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del COGEP en Fase 5D. -/
def anclasNuevas5D_cogep : List (String × Nat) := [
  ("art-55", 56),
  ("art-56", 58),
  ("art-65", 67),
  ("art-75", 78),
  ("art-76", 79),
  ("art-77", 80),
  ("art-79", 82),
  ("art-82", 85),
  ("art-125", 128),
  ("art-127", 130),
  ("art-146", 149),
  ("art-147", 150),
  ("art-148", 151),
  ("art-151", 154),
  ("art-227", 230),
  ("art-240", 243),
  ("art-241", 244),
  ("art-267", 270),
  ("art-269", 272),
  ("art-355", 358),
  ("art-372", 376),
  ("art-373", 377),
  ("art-389", 393),
  ("art-395", 399),
  ("art-414", 418),
  ("art-416", 420)
]

/-- Art. 55 COGEP: regularidad de la citación por boletas (al menos 3 boletas en días distintos y seguidos). -/
def citacionBoletasRegularArt55COGEP (boletas : Nat) (diasDistintosYSeguidos : Bool) : Bool :=
  boletas ≥ 3 && diasDistintosYSeguidos

/-- Art. 56 COGEP: inicio del término para contestar tras citación por prensa (3 publicaciones en
    fechas distintas + transcurso de 20 días hábiles desde la última publicación). -/
def terminoContestarIniciadoPrensaArt56COGEP (publicacionesDistintas diasHabilesDesdeUltima : Nat) : Bool :=
  publicacionesDistintas ≥ 3 && diasHabilesDesdeUltima ≥ 20

/-- Art. 65 y 127 COGEP: notificación de providencias (≤ 24 horas) y convocatoria de audiencia preventiva (≤ 48 horas). -/
def oportunidadNotificacionYPreventivaCOGEP (esProvidenciaPreventiva : Bool) (horasTranscurridas : Nat) : Bool :=
  if esProvidenciaPreventiva then horasTranscurridas ≤ 48 else horasTranscurridas ≤ 24

/-- Modalidad de alteración de un término procesal (arts. 75–76 COGEP). -/
inductive TipoModificacionTerminoArt76COGEP where
  | abreviacion
  | renuncia
  | ampliacion
  | suspension
  deriving DecidableEq, Repr

/-- Art. 75, 76 y 77 COGEP: el término legal es irrenunciable/improrrogable (solo admite suspensión
    por causa legal como fuerza mayor, enfermedad grave, calamidad doméstica o mediación tributaria);
    en término judicial común, la abreviación o renuncia requiere acuerdo de partes y aprobación judicial. -/
def modificacionTerminoPermitidaArt75_76COGEP
    (esTerminoLegal esComun acuerdoTodasPartes aprobacionJuez causaSuspensionLegal : Bool)
    (tipo : TipoModificacionTerminoArt76COGEP) : Bool :=
  match tipo with
  | .suspension => causaSuspensionLegal
  | .abreviacion | .renuncia =>
      if esTerminoLegal then false
      else if esComun then acuerdoTodasPartes && aprobacionJuez
      else acuerdoTodasPartes
  | .ampliacion =>
      if esTerminoLegal then false
      else acuerdoTodasPartes

/-- Art. 79 y 82 COGEP: suspensión justificada de audiencia (≤ 2 días hábiles por absoluta necesidad;
    ≤ 10 días hábiles por caso fortuito o fuerza mayor). -/
def suspensionAudienciaValidaArt82COGEP
    (diasHabilesSuspension : Nat) (porCasoFortuitoOFuerzaMayor conCausaLegalJustificada : Bool) : Bool :=
  conCausaLegalJustificada &&
    if porCasoFortuitoOFuerzaMayor then diasHabilesSuspension ≤ 10 else diasHabilesSuspension ≤ 2

/-- Art. 146 COGEP: oportunidad del examen/calificación de demanda (≤ 5 días hábiles), independiente
    del resultado de admisión o inadmisión. -/
def calificacionEnTerminoArt146COGEP (diasHabilesCalificacion : Nat) : Bool :=
  diasHabilesCalificacion ≤ 5

/-- Art. 147, 148 y 151 COGEP: causales objetivas de admisibilidad (competencia y acumulación válida). -/
def demandaAdmisibleArt147COGEP (competente acumulacionValida : Bool) : Bool :=
  competente && acumulacionValida

/-- Art. 240 y 241 COGEP (con remisión a art. 242): allanamiento antes de sentencia sobre derechos
    disponibles, sin causal de ineficacia del art. 242, y con concurrencia de todos si obligación indivisible. -/
def allanamientoAdmisibleArt241COGEP
    (antesDeSentencia esDerechoIndisponible esObligacionIndivisible concurrenTodos sinCausalIneficaciaArt242 : Bool) : Bool :=
  antesDeSentencia && !esDerechoIndisponible && sinCausalIneficaciaArt242 &&
    (!esObligacionIndivisible || concurrenTodos)

/-- Art. 125, 227, 267, 269, 355, 372 y 373 COGEP: oposición al mandamiento de ejecución en término
    de 5 días hábiles por causal taxativa producida con posterioridad a la ejecutoria/exigibilidad y
    debidamente justificada con prueba. -/
def oposicionEjecucionAdmisibleArt372_373COGEP
    (diasHabilesTermino : Nat) (causalTaxativaArt373 causalPosteriorAEjecutoria conJustificacionProbatoria : Bool) : Bool :=
  diasHabilesTermino ≤ 5 && causalTaxativaArt373 && causalPosteriorAEjecutoria && conJustificacionProbatoria

/-- Art. 389, 395, 414 y 416 COGEP: presunción de insolvencia si no paga ni dimite bienes hábiles,
    no litigiosos y suficientes para el embargo. -/
def presumeInsolvenciaArt416COGEP (pagoEfectuado dimitioBienesHabilesYSuficientes : Bool) : Bool :=
  !pagoEfectuado && !dimitioBienesHabilesYSuficientes

/-- Art. 267 y 269 COGEP: admisibilidad de fondo del recurso de casación corresponde a la CNJ (`.indeterminadoL4`). -/
def evaluarFondoCasacionArt269COGEP (dentroDeTerminoHabil : Bool) : Eval5D Bool :=
  if !dentroDeTerminoHabil then
    .determinado false
  else
    .indeterminadoL4 "calificación de fondo del recurso de casación compete a la Corte Nacional de Justicia (art. 269 COGEP)"

/-- Teorema universal: ningún término legal (art. 75 COGEP) puede abreviarse, renunciarse ni ampliarse por acuerdo de partes. -/
theorem f5d_cogep_art75_termino_legal_improrrogable :
    ∀ (c a j s : Bool),
      modificacionTerminoPermitidaArt75_76COGEP true c a j s .abreviacion = false ∧
      modificacionTerminoPermitidaArt75_76COGEP true c a j s .renuncia = false ∧
      modificacionTerminoPermitidaArt75_76COGEP true c a j s .ampliacion = false := by
  intro c a j s
  exact ⟨rfl, rfl, rfl⟩

/-- Teorema universal: la suspensión de audiencia por absoluta necesidad > 2 días hábiles siempre es inválida (art. 82 num. 1). -/
theorem f5d_cogep_art82_suspension_necesidad_max_2d :
    ∀ (d : Nat) (just : Bool), d > 2 → suspensionAudienciaValidaArt82COGEP d false just = false := by
  intro d just hd
  unfold suspensionAudienciaValidaArt82COGEP
  cases just <;> simp [Nat.not_le.mpr hd]

/-- Fronteras COGEP ampliadas (arts. 55–56, 65, 75–76, 82, 127, 146–147, 241, 269, 372–373, 416). -/
theorem f5d_cogep_fronteras_ampliadas :
    citacionBoletasRegularArt55COGEP 3 true = true ∧
    citacionBoletasRegularArt55COGEP 3 false = false ∧
    terminoContestarIniciadoPrensaArt56COGEP 3 20 = true ∧
    terminoContestarIniciadoPrensaArt56COGEP 3 19 = false ∧
    oportunidadNotificacionYPreventivaCOGEP false 24 = true ∧
    oportunidadNotificacionYPreventivaCOGEP true 48 = true ∧
    oportunidadNotificacionYPreventivaCOGEP true 49 = false ∧
    modificacionTerminoPermitidaArt75_76COGEP false true true true false .abreviacion = true ∧
    modificacionTerminoPermitidaArt75_76COGEP false true true false false .abreviacion = false ∧
    modificacionTerminoPermitidaArt75_76COGEP true false false false true .suspension = true ∧
    suspensionAudienciaValidaArt82COGEP 2 false true = true ∧
    suspensionAudienciaValidaArt82COGEP 10 true true = true ∧
    suspensionAudienciaValidaArt82COGEP 11 true true = false ∧
    calificacionEnTerminoArt146COGEP 5 = true ∧
    calificacionEnTerminoArt146COGEP 6 = false ∧
    demandaAdmisibleArt147COGEP true true = true ∧
    demandaAdmisibleArt147COGEP false true = false ∧
    allanamientoAdmisibleArt241COGEP true false true true true = true ∧
    allanamientoAdmisibleArt241COGEP true false true false true = false ∧
    oposicionEjecucionAdmisibleArt372_373COGEP 5 true true true = true ∧
    oposicionEjecucionAdmisibleArt372_373COGEP 5 true false true = false ∧
    presumeInsolvenciaArt416COGEP false false = true ∧
    evaluarFondoCasacionArt269COGEP true =
      .indeterminadoL4 "calificación de fondo del recurso de casación compete a la Corte Nacional de Justicia (art. 269 COGEP)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del COGEP son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_cogep_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_cogep.length = 26 ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-general-de-procesos» anclasNuevas5D_cogep = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_cogep.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cogep.map Prod.fst) anclasPreviasA1A6_cogep = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cogep.map Prod.fst) (anclasNuevas_cogep.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
