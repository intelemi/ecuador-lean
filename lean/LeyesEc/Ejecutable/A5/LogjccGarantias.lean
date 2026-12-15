-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.A3.CodigoCivil
import LeyesEc.Ejecutable.A4.Cogep

namespace LeyesEc.Ejecutable.A5.LogjccGarantias

open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A3.CodigoCivil
open LeyesEc.Ejecutable.A4.Cogep

def slugLOGJCC : String := "ley-organica-de-garantias-jurisdiccionales-y-control-constitucional"
def slugLOTAIP : String := "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica"
def slugDefensoria : String := "ley-organica-de-la-defensoria-del-pueblo"

inductive ActoLOGJCC where
  | calificacionDemanda24h
  | audienciaPrimeraInstancia3dHabiles
  | apelacionGarantia3dHabiles
  | remisionSentenciaCCE3d
  | accionExtraordinariaProteccion20dHabiles
  | remisionDecretoEstadoExcepcion48h
  | controlPrevioEstatutoAutonomia45d
  | consultaDeNorma45d
  deriving Repr, DecidableEq, BEq

def esTempestivoActoLOGJCC (acto : ActoLOGJCC) (cantidad : Nat) : Bool :=
  match acto with
  | .calificacionDemanda24h => cantidad ≤ 24
  | .audienciaPrimeraInstancia3dHabiles => cantidad ≤ 3
  | .apelacionGarantia3dHabiles => cantidad ≤ 3
  | .remisionSentenciaCCE3d => cantidad ≤ 3
  | .accionExtraordinariaProteccion20dHabiles => cantidad ≤ 20
  | .remisionDecretoEstadoExcepcion48h => cantidad ≤ 48
  | .controlPrevioEstatutoAutonomia45d => cantidad ≤ 45
  | .consultaDeNorma45d => cantidad ≤ 45

/-- Situación procesal y origen temporal del cómputo de la AEP (LOGJCC art. 60 y art. 46 Regl. CCE, P1-14):
    distingue parte procesal (notificación / ejecutoria) vs. tercero que debió ser parte (conocimiento). -/
inductive SituacionProcesalAEP where
  | fueParte
  | terceroDebioSerParte
  deriving Repr, DecidableEq, BEq

structure CasoAEP where
  situacion : SituacionProcesalAEP
  fechaNotificacion : Option FechaCivil
  fechaConocimientoTercero : Option FechaCivil
  fechaEjecutoria : Option FechaCivil := none
  fechaPresentacion : FechaCivil
  feriados : List FechaCivil := []
  deriving Repr, DecidableEq, BEq

def aepTempestivaCaso (c : CasoAEP) : Option Bool :=
  let origenOpt : Option FechaCivil :=
    match c.situacion with
    | .fueParte =>
        match c.fechaEjecutoria with
        | some fEj => some fEj
        | none => c.fechaNotificacion
    | .terceroDebioSerParte => c.fechaConocimientoTercero
  match origenOpt with
  | none => none
  | some fOrigen =>
      match diasHabilesEntreConFeriados fOrigen c.fechaPresentacion c.feriados with
      | none => none
      | some habiles => some (habiles ≤ 20)

/-- Dictamen de admisibilidad de juicio político en la Corte Constitucional (LOGJCC art. 148). -/
def cumpleDictamenJuicioPoliticoCCE (diasPonencia horasConvoc horasEmision votosPleno totalJueces : Nat) : Option Bool :=
  if totalJueces == 0 || votosPleno > totalJueces then none
  else
    let req23 := (2 * totalJueces + 2) / 3
    some (diasPonencia ≤ 3 && horasConvoc ≤ 24 && horasEmision ≤ 48 && votosPleno ≥ req23)

/-- Acceso a la información pública (LOTAIP arts. 34, 36 y 38, P1-15):
    separa expresamente oportunidad (10 + 5 d) de suficiencia material (completa, incompleta,
    denegada, sin respuesta o solo URL). -/
inductive TipoRespuestaLOTAIP where
  | completa
  | parcialOIncompleta
  | denegada
  | sinRespuesta
  | soloUrl
  deriving Repr, DecidableEq, BEq

structure CasoAccesoInfoLOTAIP where
  diasRespuesta : Nat
  prorrogaJustificadaEInformada : Bool
  tipoRespuesta : TipoRespuestaLOTAIP
  deriving Repr, DecidableEq, BEq

inductive ResultadoAccesoInfoLOTAIP where
  | respondidoCompletaEnPlazo
  | respuestaInsuficienteOIncompleta
  | denegadoOExtemporaneoHabilitaAccion
  deriving Repr, DecidableEq, BEq

def evaluarAccesoInfoLOTAIP (c : CasoAccesoInfoLOTAIP) : ResultadoAccesoInfoLOTAIP :=
  let limite := if c.prorrogaJustificadaEInformada then 15 else 10
  if c.diasRespuesta > limite then .denegadoOExtemporaneoHabilitaAccion
  else match c.tipoRespuesta with
  | .completa => .respondidoCompletaEnPlazo
  | .parcialOIncompleta | .soloUrl => .respuestaInsuficienteOIncompleta
  | .denegada | .sinRespuesta => .denegadoOExtemporaneoHabilitaAccion

theorem logjcc_aep_parte_tercero_y_feriados :
    -- Parte desde notificación 2025-03-03 -> 2025-03-31 = 20 días hábiles
    aepTempestivaCaso ⟨.fueParte, some ⟨2025, 3, 3⟩, none, none, ⟨2025, 3, 31⟩, []⟩ = some true ∧
    aepTempestivaCaso ⟨.fueParte, some ⟨2025, 3, 3⟩, none, none, ⟨2025, 4, 1⟩, []⟩ = some false ∧
    aepTempestivaCaso ⟨.fueParte, some ⟨2025, 3, 3⟩, none, none, ⟨2025, 4, 1⟩, [⟨2025, 3, 4⟩]⟩ = some true ∧
    -- Tercero que debió ser parte: computa desde fecha de conocimiento (no notificación previa)
    aepTempestivaCaso ⟨.terceroDebioSerParte, some ⟨2025, 1, 2⟩, some ⟨2025, 3, 3⟩, none, ⟨2025, 3, 31⟩, []⟩ = some true ∧
    aepTempestivaCaso ⟨.terceroDebioSerParte, some ⟨2025, 3, 3⟩, none, none, ⟨2025, 3, 10⟩, []⟩ = none := by
  decide +kernel

theorem logjcc_art148_dictamen_cce_pleno_9_exige_6_votos :
    cumpleDictamenJuicioPoliticoCCE 3 24 48 6 9 = some true ∧
    cumpleDictamenJuicioPoliticoCCE 3 24 48 5 9 = some false ∧
    cumpleDictamenJuicioPoliticoCCE 4 24 48 9 9 = some false := by
  decide +kernel

theorem lotaip_arts34_36_38_oportunidad_y_suficiencia :
    evaluarAccesoInfoLOTAIP ⟨10, false, .completa⟩ = .respondidoCompletaEnPlazo ∧
    evaluarAccesoInfoLOTAIP ⟨11, false, .completa⟩ = .denegadoOExtemporaneoHabilitaAccion ∧
    evaluarAccesoInfoLOTAIP ⟨15, true, .completa⟩ = .respondidoCompletaEnPlazo ∧
    evaluarAccesoInfoLOTAIP ⟨5, false, .parcialOIncompleta⟩ = .respuestaInsuficienteOIncompleta ∧
    evaluarAccesoInfoLOTAIP ⟨5, false, .denegada⟩ = .denegadoOExtemporaneoHabilitaAccion ∧
    evaluarAccesoInfoLOTAIP ⟨5, false, .soloUrl⟩ = .respuestaInsuficienteOIncompleta := by
  decide +kernel

end LeyesEc.Ejecutable.A5.LogjccGarantias
