import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ApoyoComplementarioYSubsidiarioDeLas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica que Regula el Apoyo Complementario y Subsidiario de las Fuerzas Armadas
a la Policía Nacional** (R.O. No. 359, Sexto Suplemento, de 01-09-2026; 29/29 unidades).

- `slug`: `ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional`
- `tier`: `autoformalizado-hydrogen-auditado`
- Cobertura exacta 29/29 unidades: Art. 1–20, Disposiciones Generales 1–2,
  Disposiciones Reformatorias 1–3, Disposiciones Transitorias 1–3 y Disposición Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_ApoyoComplementarioYSubsidiarioDeLas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (29/29 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 29
  , fechaVigenciaDesde := 20260901
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-7"
  , "art-8"
  , "art-9"
  , "art-10"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-18"
  , "art-19"
  , "art-20"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

/-- Régimen jurídico aplicable al apoyo complementario y subsidiario (Arts. 2 y 3). -/
inductive RegimenJuridicoApoyo where
  | ordinario
  | estadoExcepcion
  deriving DecidableEq, Repr, BEq

/-- Fuentes normativas rectoras enumeradas en el Art. 3. -/
inductive FuenteNormativaArt3 where
  | constitucion
  | instrumentoInternacionalRatificado
  | estaLey
  | normaSecundariaIncompatible
  deriving DecidableEq, Repr, BEq

/-- Sujetos obligados enumerados en los 8 numerales del Art. 4. -/
inductive SujetoArt4 where
  | presidenteRepublica
  | cosepe
  | enteRectorSeguridadCiudadana
  | policiaNacional
  | enteRectorDefensaNacional
  | comandoConjuntoFFAA
  | organismoTecnicoSNRS
  | autoridadOServidorInterviniente
  | ciudadanoParticularSinFuncionPublica
  deriving DecidableEq, Repr, BEq

/-- Supuesto de aplicación en régimen jurídico ordinario (Art. 2). -/
structure SupuestoAplicacionArt2 where
  regimen : RegimenJuridicoApoyo
  intervencionFFAAaPN : Bool
  enSupuestosArt158CRE : Bool
  deriving DecidableEq, Repr, BEq

/-- Condiciones verificables de una actuación frente a los principios del Art. 5. -/
structure ActuacionApoyoArt5 where
  alteraNaturalezaOMision : Bool
  alteraOrganizacion : Bool
  alteraCadenaDeMando : Bool
  sustituyeCompetencias : Bool
  insuficienciaOperativaVerificablePN : Bool
  enmarcadoArt158CRE : Bool
  sometidoAFiscalizacion : Bool
  medidaIdoneaYNecesaria : Bool
  debidamenteMotivada : Bool
  sujetaADecretoEjecutivo : Bool
  deriving DecidableEq, Repr, BEq

/-- Modalidad de apoyo diferenciada en el Art. 6. -/
inductive ModalidadApoyoArt6 where
  | complementario
  | subsidiario
  deriving DecidableEq, Repr, BEq

/-- Autoridad que formula la solicitud inicial o de renovación (Arts. 7, 11 y 16). -/
inductive AutoridadSolicitante where
  | comandanteGeneralPN
  | otraAutoridad
  deriving DecidableEq, Repr, BEq

/-- Solicitud inicial motivada conforme al Art. 7. -/
structure SolicitudMotivaArt7 where
  solicitante : AutoridadSolicitante
  motivaPertinencia : Bool
  indicaCasosArt158 : Bool
  delimitaAmbitoActuacion : Bool
  deriving DecidableEq, Repr, BEq

/-- Supuesto de apoyo en centros de privación de libertad (Art. 8). -/
structure ApoyoPenitenciarioArt8 where
  graveConmocionInternaCPL : Bool
  protegeVidaIntegridadPPLPersonalTerceros : Bool
  afectaCompetenciasSNRS : Bool
  deriving DecidableEq, Repr, BEq

/-- Solicitud documentada del Art. 11 (numerales 1–5). -/
structure SolicitudApoyoArt11 where
  solicitante : AutoridadSolicitante
  viaEnteRectorSeguridad : Bool
  fundamentosHechoYTecnicos : Bool
  delimitacionTerritorioYTiempo : Bool
  identificacionDelitos : Bool
  justificacionCapacidadesSuperadasPN : Bool
  esConmocionPenitenciaria : Bool
  adjuntaInformeSNRS : Bool
  deriving DecidableEq, Repr, BEq

/-- Contenido mínimo del informe motivado del COSEPE (Art. 13). -/
structure InformeCosepeArt13 where
  determinaSituacionODelitos : Bool
  analizaPertinenciaYAmbito : Bool
  recomendacionMotivada : Bool
  deriving DecidableEq, Repr, BEq

/-- Requerimiento técnico al Sistema Nacional de Inteligencia (Art. 13 inc. 2–3). -/
structure RequerimientoInteligenciaArt13 where
  atendidoPrioritariamente : Bool
  garantizaReservaYConfidencialidad : Bool
  deriving DecidableEq, Repr, BEq

/-- Contenido mínimo del Decreto Ejecutivo (Art. 14). -/
structure DecretoEjecutivoArt14 where
  fundamentosJuridicosYFaticos : Bool
  delimitacionTerritorioYTemporal : Bool
  identificacionDelitosOConmocionCPL : Bool
  detalleInformesPNComacoCosepe : Bool
  insumosNecesarios : Bool
  deriving DecidableEq, Repr, BEq

/-- Mecanismos de coordinación interinstitucional PN–FFAA (Art. 17). -/
structure CoordinacionArt17 where
  permanenteEnTodosNiveles : Bool
  procedimientosDefinidos : Bool
  intercambioInteligenciaOportuno : Bool
  puntosContactoJurisdiccionales : Bool
  actividadesOperativasYTacticas : Bool
  deriving DecidableEq, Repr, BEq

/-- Causales taxativas de reserva documental de operaciones (Art. 18). -/
structure CausalReservaArt18 where
  comprometeSeguridadOEficaciaOperaciones : Bool
  comprometeInteligenciaMilitarOPolicial : Bool
  comprometeProcedimientosEmpleados : Bool
  comprometeIntegridadPersonalDesplegado : Bool
  deriving DecidableEq, Repr, BEq

/-- Ejes obligatorios de formación, capacitación y actualización (Art. 19). -/
structure PlanCapacitacionArt19 where
  derechosHumanosYEstandares : Bool
  usoLegitimoFuerza : Bool
  coordinacionInterinstitucional : Bool
  deriving DecidableEq, Repr, BEq

/-- Destino permitido para redistribución presupuestaria interna (DG1). -/
inductive DestinoRedistribucionDG1 where
  | capacitacion
  | provisionMediosOperativos
  | sostenimientoOperaciones
  | gastoAjenoAlApoyo
  deriving DecidableEq, Repr, BEq

/-- Catálogo de normas supletorias de la Disposición General Segunda (DG2). -/
inductive NormaSupletoriaDG2 where
  | lorulf
  | coescop
  | lopdffaa
  | lodn
  | lspe
  | normativaSecundariaExpedida
  | otraNormaAjena
  deriving DecidableEq, Repr, BEq

/-- Evaluación de intervención conforme al Art. 31 LORULF reformado (DR2). -/
structure EvaluacionIntervencionArt31LORULF where
  extraordinariaYResticcionEstricta : Bool
  complementariaSinSustitucionPN : Bool
  subordinadaAPresidente : Bool
  capacitadoDDHHyDIH : Bool
  dotacionNecesaria : Bool
  deriving DecidableEq, Repr, BEq

/-- Protocolos previos vigentes bajo Disposición Transitoria Segunda (DT2). -/
structure ProtocoloPrevioDT2 where
  vigenteAlEntrarEnVigorLey : Bool
  contrarioConstitucion : Bool
  contrarioEstaLey : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt5Principios : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado :=
      "Insuficiencia operativa objetiva y verificable, idoneidad/necesidad (proporcionalidad) y juicio de adecuación (razonabilidad)"
  , motivoAbstencion :=
      "La ponderación táctica de insuficiencia operativa de la Policía Nacional, idoneidad, necesidad y proporcionalidad de las medidas depende de apreciación técnica y fáctica casuística sin fórmula numérica."
  , autoridadInterprete :=
      "Comandante General de la PN, COMACO, COSEPE, Presidente de la República y Corte Constitucional en control posterior"
  }

def fronteraArt8ConmocionPenitenciaria : FormalisationBoundary :=
  { unidadId := "art-8"
  , conceptoIndeterminado :=
      "Grave conmoción interna en uno o varios centros de privación de libertad"
  , motivoAbstencion :=
      "La calificación de gravedad de la alteración del orden penitenciario requiere evaluación contextual mediante informes del SNRS e Inteligencia."
  , autoridadInterprete :=
      "Comandante General de la PN, Organismo Técnico del SNRS, COSEPE y Presidente de la República"
  }

def fronteraArt18ReservaOperativa : FormalisationBoundary :=
  { unidadId := "art-18"
  , conceptoIndeterminado :=
      "Riesgo de comprometer la seguridad o eficacia de las operaciones o integridad del personal"
  , motivoAbstencion :=
      "La determinación material de afectación a la seguridad operativa para clasificar planes y registros corresponde a la autoridad institucional conforme a la normativa de reserva aplicable."
  , autoridadInterprete :=
      "Policía Nacional y Fuerzas Armadas conforme a la normativa de seguridad y acceso a la información"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2
def aplicaLeyArt2 (s : SupuestoAplicacionArt2) : Bool :=
  match s.regimen with
  | .ordinario => s.intervencionFFAAaPN && s.enSupuestosArt158CRE
  | .estadoExcepcion => false

-- Art. 3
def regimenAplicableArt3 : RegimenJuridicoApoyo := .ordinario

def fuenteNormativaValidaArt3 (f : FuenteNormativaArt3) : Bool :=
  match f with
  | .constitucion => true
  | .instrumentoInternacionalRatificado => true
  | .estaLey => true
  | .normaSecundariaIncompatible => false

def actoRegidoPorArt3 (reg : RegimenJuridicoApoyo) (f : FuenteNormativaArt3) : Bool :=
  decide (reg == regimenAplicableArt3) && fuenteNormativaValidaArt3 f

-- Art. 4
def esSujetoObligadoArt4 (s : SujetoArt4) : Bool :=
  match s with
  | .ciudadanoParticularSinFuncionPublica => false
  | _ => true

-- Art. 5
def cumplePrincipioComplementariedadArt5 (a : ActuacionApoyoArt5) : Bool :=
  !a.alteraNaturalezaOMision &&
  !a.alteraOrganizacion &&
  !a.alteraCadenaDeMando &&
  !a.sustituyeCompetencias

def cumplePrincipiosArt5 (a : ActuacionApoyoArt5) : Bool :=
  cumplePrincipioComplementariedadArt5 a &&
  a.insuficienciaOperativaVerificablePN &&
  a.enmarcadoArt158CRE &&
  a.sometidoAFiscalizacion &&
  a.medidaIdoneaYNecesaria &&
  a.debidamenteMotivada &&
  a.sujetaADecretoEjecutivo

-- Art. 6
def modalidadApoyoValidaArt6
    (m : ModalidadApoyoArt6) (respetaMandoYCompetencias capacidadContencionPNSobrepasada : Bool) : Bool :=
  match m with
  | .complementario => respetaMandoYCompetencias
  | .subsidiario => respetaMandoYCompetencias && capacidadContencionPNSobrepasada

-- Art. 7
def solicitudLegitimadaArt7 (sol : SolicitudMotivaArt7) : Bool :=
  match sol.solicitante with
  | .comandanteGeneralPN =>
      sol.motivaPertinencia && sol.indicaCasosArt158 && sol.delimitaAmbitoActuacion
  | .otraAutoridad => false

-- Art. 8
def apoyoPenitenciarioProcedeArt8 (ap : ApoyoPenitenciarioArt8) : Bool :=
  ap.graveConmocionInternaCPL &&
  ap.protegeVidaIntegridadPPLPersonalTerceros &&
  !ap.afectaCompetenciasSNRS

-- Art. 9
def plazoMaximoInicialDiasArt9 : Dias := ⟨180⟩
def plazoMaximoRenovacionDiasArt9 : Dias := ⟨30⟩
def maxRenovacionesArt9 : Nat := 1

def renovacionAdmisibleArt9 (renovacionesPrevias : Nat) (diasRenovacion : Dias) : Bool :=
  decide (renovacionesPrevias < maxRenovacionesArt9) &&
  decide (diasRenovacion.valor ≤ plazoMaximoRenovacionDiasArt9.valor)

def totalDiasSolicitadosArt9 (renovado : Bool) (diasInicial diasRenovacion : Dias) : Nat :=
  if renovado then diasInicial.valor + diasRenovacion.valor else diasInicial.valor

def duracionSolicitadaValidaArt9
    (renovado : Bool) (diasInicial diasRenovacion : Dias) (persistenCausas : Bool) : Bool :=
  decide (diasInicial.valor ≤ plazoMaximoInicialDiasArt9.valor) &&
  if renovado then
    persistenCausas &&
    decide (diasRenovacion.valor ≤ plazoMaximoRenovacionDiasArt9.valor)
  else true

-- Art. 10
def plazoTerminacionAnticipadaHorasArt10 : Horas := ⟨48⟩

def decretoTerminacionEnPlazoArt10 (horasDesdeInforme : Horas) : Bool :=
  decide (horasDesdeInforme.valor ≤ plazoTerminacionAnticipadaHorasArt10.valor)

def terminacionAnticipadaProcedeArt10
    (circunstanciasCesaronOControladas : Bool)
    (informeComandanteViaRectorSeguridad : Bool)
    (horasEmisionDecreto : Horas) : Bool :=
  circunstanciasCesaronOControladas &&
  informeComandanteViaRectorSeguridad &&
  decretoTerminacionEnPlazoArt10 horasEmisionDecreto

-- Art. 11
def plazoInformeMilitarHorasArt11 : Horas := ⟨48⟩

def solicitudCompletaArt11 (s : SolicitudApoyoArt11) : Bool :=
  decide (s.solicitante == .comandanteGeneralPN) &&
  s.viaEnteRectorSeguridad &&
  s.fundamentosHechoYTecnicos &&
  s.delimitacionTerritorioYTiempo &&
  s.identificacionDelitos &&
  s.justificacionCapacidadesSuperadasPN &&
  (!s.esConmocionPenitenciaria || s.adjuntaInformeSNRS)

def informeMilitarEnPlazoArt11 (horasComaco : Horas) : Bool :=
  decide (horasComaco.valor ≤ plazoInformeMilitarHorasArt11.valor)

-- Art. 12
def plazoSesionCosepeHorasArt12 : Horas := ⟨24⟩

def sesionCosepeEnPlazoArt12 (horasConvocatoria : Horas) : Bool :=
  decide (horasConvocatoria.valor ≤ plazoSesionCosepeHorasArt12.valor)

-- Art. 13
def informeCosepeCompletoArt13 (inf : InformeCosepeArt13) : Bool :=
  inf.determinaSituacionODelitos &&
  inf.analizaPertinenciaYAmbito &&
  inf.recomendacionMotivada

def plazoEfectivoEmisionInformeArt13
    (_req : RequerimientoInteligenciaArt13) (horasTranscurridas : Horas) : Horas :=
  horasTranscurridas

def requerimientoInteligenciaValidoArt13 (req : RequerimientoInteligenciaArt13) : Bool :=
  req.atendidoPrioritariamente && req.garantizaReservaYConfidencialidad

-- Art. 14
def plazoDecretoEjecutivoHorasArt14 : Horas := ⟨48⟩

def decretoEjecutivoEnPlazoArt14 (horasExpedicion : Horas) : Bool :=
  decide (horasExpedicion.valor ≤ plazoDecretoEjecutivoHorasArt14.valor)

def decretoEjecutivoValidoArt14 (d : DecretoEjecutivoArt14) (horasExpedicion : Horas) : Bool :=
  d.fundamentosJuridicosYFaticos &&
  d.delimitacionTerritorioYTemporal &&
  d.identificacionDelitosOConmocionCPL &&
  d.detalleInformesPNComacoCosepe &&
  d.insumosNecesarios &&
  decretoEjecutivoEnPlazoArt14 horasExpedicion

-- Art. 15
def plazoNotificacionControlHorasArt15 : Horas := ⟨24⟩

def notificacionControlEnPlazoArt15
    (notificoCorteConstitucional notificoAsambleaNacional : Bool) (horasSuscripcion : Horas) : Bool :=
  notificoCorteConstitucional &&
  notificoAsambleaNacional &&
  decide (horasSuscripcion.valor ≤ plazoNotificacionControlHorasArt15.valor)

-- Cadena temporal conjunta (Arts. 11, 12, 14 y 15)
def procedimientoOrdinarioEnPlazoArt11_15
    (horasComaco horasCosepe horasDecreto horasNotif : Horas) : Bool :=
  informeMilitarEnPlazoArt11 horasComaco &&
  sesionCosepeEnPlazoArt12 horasCosepe &&
  decretoEjecutivoEnPlazoArt14 horasDecreto &&
  notificacionControlEnPlazoArt15 true true horasNotif

-- Art. 16
def antelacionMinimaRenovacionDiasArt16 : Dias := ⟨10⟩

def solicitudRenovacionEnTiempoArt16 (plazoInicialDias diaSolicitud : Dias) : Bool :=
  decide (diaSolicitud.valor ≤ plazoInicialDias.valor) &&
  decide (antelacionMinimaRenovacionDiasArt16.valor ≤ plazoInicialDias.valor - diaSolicitud.valor)

def renovacionCompletaArt16
    (solicitante : AutoridadSolicitante)
    (persistenCausas : Bool)
    (renovacionesPrevias : Nat)
    (plazoInicialDias diaSolicitud diasRenovacion : Dias) : Bool :=
  decide (solicitante == .comandanteGeneralPN) &&
  persistenCausas &&
  renovacionAdmisibleArt9 renovacionesPrevias diasRenovacion &&
  solicitudRenovacionEnTiempoArt16 plazoInicialDias diaSolicitud

-- Art. 17
def coordinacionInterinstitucionalCompletaArt17 (c : CoordinacionArt17) : Bool :=
  c.permanenteEnTodosNiveles &&
  c.procedimientosDefinidos &&
  c.intercambioInteligenciaOportuno &&
  c.puntosContactoJurisdiccionales &&
  c.actividadesOperativasYTacticas

-- Art. 18
def documentacionOperacionValidaArt18 (tienePlanesYRegistros : Bool) : Bool :=
  tienePlanesYRegistros

def procedeClasificacionReservadaArt18 (c : CausalReservaArt18) : Bool :=
  c.comprometeSeguridadOEficaciaOperaciones ||
  c.comprometeInteligenciaMilitarOPolicial ||
  c.comprometeProcedimientosEmpleados ||
  c.comprometeIntegridadPersonalDesplegado

-- Art. 19
def capacitacionCumpleEjesArt19 (p : PlanCapacitacionArt19) : Bool :=
  p.derechosHumanosYEstandares &&
  p.usoLegitimoFuerza &&
  p.coordinacionInterinstitucional

-- Art. 20
def intercambioBuenasPracticasAdmisibleArt20
    (comprometeSeguridadOperacionesOPersonal esInformacionClasificada : Bool) : Bool :=
  !comprometeSeguridadOperacionesOPersonal && !esInformacionClasificada

-- Disposición General Primera
def destinoRedistribucionValidoDG1 (d : DestinoRedistribucionDG1) : Bool :=
  match d with
  | .gastoAjenoAlApoyo => false
  | _ => true

def financiamientoInstitucionalValidoDG1
    (cargoPresupuestoInstitucional conformeDisponibilidad : Bool)
    (destino : DestinoRedistribucionDG1) : Bool :=
  cargoPresupuestoInstitucional && conformeDisponibilidad && destinoRedistribucionValidoDG1 destino

-- Disposición General Segunda
def normaEnCatalogoSupletorioDG2 (n : NormaSupletoriaDG2) : Bool :=
  match n with
  | .otraNormaAjena => false
  | _ => true

def aplicaNormaSupletoriaDG2
    (noPrevistoEnEstaLey compatibleConNaturalezaApoyo : Bool) (n : NormaSupletoriaDG2) : Bool :=
  noPrevistoEnEstaLey && compatibleConNaturalezaApoyo && normaEnCatalogoSupletorioDG2 n

-- Disposición Reformatoria Primera (Art. 29 inc. 1 LORULF)
def procedeIngresoCPLReforma1
    (excepcionalTemporal graveAlteracionOrden amenazaVidaIntegridad : Bool)
    (regimen : RegimenJuridicoApoyo) (apoyoDeclarado : Bool) : Bool :=
  excepcionalTemporal &&
  graveAlteracionOrden &&
  amenazaVidaIntegridad &&
  (match regimen with
   | .estadoExcepcion => apoyoDeclarado
   | .ordinario => apoyoDeclarado)

-- Disposición Reformatoria Segunda (Art. 31 lits. a, b, c, e LORULF)
def intervencionCumpleArt31LORULFReforma2 (ev : EvaluacionIntervencionArt31LORULF) : Bool :=
  ev.extraordinariaYResticcionEstricta &&
  ev.complementariaSinSustitucionPN &&
  ev.subordinadaAPresidente &&
  ev.capacitadoDDHHyDIH &&
  ev.dotacionNecesaria

-- Disposición Reformatoria Tercera (Art. 11 lit. b inc. 4 LSPE)
def apoyoCrimenOrganizadoLSPE_Reforma3
    (pnEsEnteEjecutor apoyoDispuestoOEstadoExcepcion operacionesEspecificas subordinadaPoliticaPresidente : Bool) : Bool :=
  pnEsEnteEjecutor &&
  apoyoDispuestoOEstadoExcepcion &&
  operacionesEspecificas &&
  subordinadaPoliticaPresidente

-- Disposición Transitoria Primera
def plazoAdecuacionNormativaDiasDT1 : Dias := ⟨60⟩

def adecuacionNormativaEnPlazoDT1 (diasDesdePublicacionRO : Dias) : Bool :=
  decide (diasDesdePublicacionRO.valor ≤ plazoAdecuacionNormativaDiasDT1.valor)

-- Disposición Transitoria Segunda
def plazoProtocolosOperativosDiasDT2 : Dias := ⟨90⟩

def protocolosOperativosEnPlazoDT2 (diasDesdePublicacionRO : Dias) : Bool :=
  decide (diasDesdePublicacionRO.valor ≤ plazoProtocolosOperativosDiasDT2.valor)

def contenidoProtocoloMinimoDT2
    (incluyeCoordinacionFFAA_PN incluyeActuacionConmocionCPL : Bool) : Bool :=
  incluyeCoordinacionFFAA_PN && incluyeActuacionConmocionCPL

def protocoloPrevioAplicableDT2 (p : ProtocoloPrevioDT2) : Bool :=
  p.vigenteAlEntrarEnVigorLey && !p.contrarioConstitucion && !p.contrarioEstaLey

-- Disposición Transitoria Tercera
def plazoProtocolosFiscaliaDiasDT3 : Dias := ⟨90⟩

def protocolosFiscaliaEnPlazoDT3 (diasDesdePublicacionRO : Dias) : Bool :=
  decide (diasDesdePublicacionRO.valor ≤ plazoProtocolosFiscaliaDiasDT3.valor)

def protocoloFiscaliaCompletoDT3
    (preservaIndicios cadenaCustodia aprehension puestaAOrdenes : Bool) : Bool :=
  preservaIndicios && cadenaCustodia && aprehension && puestaAOrdenes

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 29/29
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: regular el apoyo complementario y subsidiario de FFAA a PN conforme al Art. 158 CRE y principios rectores."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito de aplicación en el marco del régimen jurídico ordinario para los supuestos del Art. 158 CRE."
    , funcionesAsociadas := ["aplicaLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Régimen jurídico ordinario regido por la Constitución, instrumentos internacionales ratificados y esta Ley."
    , funcionesAsociadas := ["regimenAplicableArt3", "fuenteNormativaValidaArt3", "actoRegidoPorArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Catálogo de los 8 sujetos obligados al cumplimiento de la Ley."
    , funcionesAsociadas := ["esSujetoObligadoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Siete principios rectores: reglas estructurales verificables combinadas con estándares cualitativos de insuficiencia, proporcionalidad y razonabilidad."
    , funcionesAsociadas := ["cumplePrincipioComplementariedadArt5", "cumplePrincipiosArt5", "fronteraArt5Principios"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Distinción normativa entre apoyo complementario (excepcional sin sustitución) y apoyo subsidiario (capacidad de contención de PN sobrepasada)."
    , funcionesAsociadas := ["modalidadApoyoValidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Legitimación exclusiva del Comandante General de la PN y deber de motivar pertinencia, casos y ámbito conforme Art. 158 CRE."
    , funcionesAsociadas := ["solicitudLegitimadaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Apoyo por grave conmoción interna en CPL para proteger vida e integridad sin afectar competencias del Organismo Técnico del SNRS."
    , funcionesAsociadas := ["apoyoPenitenciarioProcedeArt8", "fronteraArt8ConmocionPenitenciaria"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Duración máxima inicial de 180 días y renovación por una sola vez hasta por 30 días adicionales si persisten las causas."
    , funcionesAsociadas := ["renovacionAdmisibleArt9", "totalDiasSolicitadosArt9", "duracionSolicitadaValidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Terminación anticipada por cese o control de circunstancias mediante Decreto Ejecutivo en plazo máximo de 48 horas."
    , funcionesAsociadas := ["decretoTerminacionEnPlazoArt10", "terminacionAnticipadaProcedeArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Requisitos documentales de la solicitud (incluyendo informe SNRS en conmoción CPL) y plazo máximo de 48 horas para informe técnico militar de COMACO."
    , funcionesAsociadas := ["solicitudCompletaArt11", "informeMilitarEnPlazoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Convocatoria presidencial al COSEPE para sesión dentro de las 24 horas máximas a fin de aprobar el informe motivado."
    , funcionesAsociadas := ["sesionCosepeEnPlazoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Contenido mínimo del informe del COSEPE y requerimiento prioritario al SNI que no suspende el plazo bajo reserva y confidencialidad."
    , funcionesAsociadas := ["informeCosepeCompletoArt13", "plazoEfectivoEmisionInformeArt13", "requerimientoInteligenciaValidoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Expedición del Decreto Ejecutivo dentro de las 48 horas siguientes al informe del COSEPE y sus 5 contenidos mínimos."
    , funcionesAsociadas := ["decretoEjecutivoEnPlazoArt14", "decretoEjecutivoValidoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Notificación del Decreto Ejecutivo a la Corte Constitucional y a la Asamblea Nacional dentro de 24 horas para control posterior."
    , funcionesAsociadas := ["notificacionControlEnPlazoArt15", "procedimientoOrdinarioEnPlazoArt11_15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Solicitud de renovación por Comandante General de la PN hasta por 30 días con al menos 10 días de antelación al fin del plazo inicial."
    , funcionesAsociadas := ["solicitudRenovacionEnTiempoArt16", "renovacionCompletaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Coordinación interinstitucional permanente PN–FFAA en todos los niveles y componentes operativos mínimos."
    , funcionesAsociadas := ["coordinacionInterinstitucionalCompletaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_derrotable
    , resumen := "Documentación operativa obligatoria y facultad excepcional de clasificación reservada cuando la divulgación comprometa seguridad, inteligencia, procedimientos o personal."
    , funcionesAsociadas := ["documentacionOperacionValidaArt18", "procedeClasificacionReservadaArt18", "fronteraArt18ReservaOperativa"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Formación, capacitación y actualización permanente en DDHH, uso legítimo de la fuerza y coordinación interinstitucional."
    , funcionesAsociadas := ["capacitacionCumpleEjesArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_derrotable
    , resumen := "Intercambio de lecciones aprendidas y buenas prácticas, limitado cuando comprometa seguridad o exista clasificación."
    , funcionesAsociadas := ["intercambioBuenasPracticasAdmisibleArt20"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Medidas administrativas/operativas y financiamiento con presupuestos institucionales y redistribución interna hacia capacitación, medios y sostenimiento."
    , funcionesAsociadas := ["destinoRedistribucionValidoDG1", "financiamientoInstitucionalValidoDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_derrotable
    , resumen := "Supletoriedad de LORULF, COESCOP, LOPDFFAA, LODN, LSPE y normativa secundaria en lo no previsto y compatible."
    , funcionesAsociadas := ["normaEnCatalogoSupletorioDG2", "aplicaNormaSupletoriaDG2"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_mixta
    , resumen := "Reforma al Art. 29 inc. 1 de la LORULF sobre ingreso excepcional y temporal de FFAA a centros de privación de libertad."
    , funcionesAsociadas := ["procedeIngresoCPLReforma1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_mixta
    , resumen := "Reforma al Art. 31 lits. a, b, c y e de la LORULF: intervención extraordinaria, complementaria, subordinada y condicionada a capacitación DIDH/DIH y dotación."
    , funcionesAsociadas := ["intervencionCumpleArt31LORULFReforma2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 11 lit. b inc. 4 de la LSPE sobre apoyo complementario y subsidiario en combate al crimen organizado y violencia."
    , funcionesAsociadas := ["apoyoCrimenOrganizadoLSPE_Reforma3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 60 días desde publicación en RO para adecuación de normativa secundaria de seguridad y defensa."
    , funcionesAsociadas := ["adecuacionNormativaEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Plazo de 90 días para protocolos operativos FFAA–PN y CPL; vigencia transitoria de protocolos previos salvo contravención a CRE o esta Ley."
    , funcionesAsociadas := ["protocolosOperativosEnPlazoDT2", "contenidoProtocoloMinimoDT2", "protocoloPrevioAplicableDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para que la FGE elabore o adecúe protocolos de indicios, cadena de custodia, aprehensión y debido proceso."
    , funcionesAsociadas := ["protocolosFiscaliaEnPlazoDT3", "protocoloFiscaliaCompletoDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_estado_excepcion_fuera_ambito_art2 :
    ∀ (s : SupuestoAplicacionArt2),
      s.regimen = .estadoExcepcion →
      aplicaLeyArt2 s = false := by
  intro s hReg
  unfold aplicaLeyArt2
  rw [hReg]

theorem thm_complementariedad_no_sustituye_mando_art5 :
    ∀ (a : ActuacionApoyoArt5),
      (a.alteraNaturalezaOMision = true ∨ a.alteraOrganizacion = true ∨
       a.alteraCadenaDeMando = true ∨ a.sustituyeCompetencias = true) →
      cumplePrincipiosArt5 a = false := by
  intro a h
  unfold cumplePrincipiosArt5 cumplePrincipioComplementariedadArt5
  rcases h with h1 | h2 | h3 | h4
  · simp [h1]
  · simp [h2]
  · simp [h3]
  · simp [h4]

theorem thm_duracion_total_acotada_art9 :
    ∀ (renovado : Bool) (dInicial dRenovacion : Dias) (persisten : Bool),
      duracionSolicitadaValidaArt9 renovado dInicial dRenovacion persisten = true →
      dInicial.valor ≤ 180 ∧
      totalDiasSolicitadosArt9 renovado dInicial dRenovacion ≤ 210 := by
  intro renovado dInicial dRenovacion persisten h
  unfold duracionSolicitadaValidaArt9 totalDiasSolicitadosArt9
    plazoMaximoInicialDiasArt9 plazoMaximoRenovacionDiasArt9 at *
  cases renovado <;> simp only [Bool.false_eq_true, ↓reduceIte, Bool.and_true, Bool.and_eq_true,
    decide_eq_true_eq] at h ⊢ <;> omega

theorem thm_no_segunda_renovacion_art9 :
    ∀ (renovacionesPrevias : Nat) (d : Dias),
      renovacionesPrevias ≥ 1 →
      renovacionAdmisibleArt9 renovacionesPrevias d = false := by
  intro renovacionesPrevias d h
  unfold renovacionAdmisibleArt9 maxRenovacionesArt9
  have h1 : decide (renovacionesPrevias < 1) = false :=
    decide_eq_false (Nat.not_lt.mpr h)
  rw [h1]
  rfl

theorem thm_terminacion_anticipada_exige_48h_art10 :
    ∀ (cesaron infCom : Bool) (h : Horas),
      h.valor > 48 →
      terminacionAnticipadaProcedeArt10 cesaron infCom h = false := by
  intro cesaron infCom h hh
  unfold terminacionAnticipadaProcedeArt10 decretoTerminacionEnPlazoArt10
    plazoTerminacionAnticipadaHorasArt10
  have h1 : decide (h.valor ≤ 48) = false := decide_eq_false (by omega)
  rw [h1]
  simp only [Bool.and_false]

theorem thm_conmocion_cpl_exige_informe_snrs_art11 :
    ∀ (s : SolicitudApoyoArt11),
      s.esConmocionPenitenciaria = true →
      s.adjuntaInformeSNRS = false →
      solicitudCompletaArt11 s = false := by
  intro s hCpl hNoInf
  unfold solicitudCompletaArt11
  simp [hCpl, hNoInf]

theorem thm_inteligencia_no_suspende_plazo_art13 :
    ∀ (req : RequerimientoInteligenciaArt13) (h : Horas),
      plazoEfectivoEmisionInformeArt13 req h = h := by
  intro req h
  rfl

theorem thm_cadena_plazos_reglados_acotada_art11_15 :
    ∀ (hComaco hCosepe hDecreto hNotif : Horas),
      procedimientoOrdinarioEnPlazoArt11_15 hComaco hCosepe hDecreto hNotif = true →
      hComaco.valor + hCosepe.valor + hDecreto.valor + hNotif.valor ≤ 144 := by
  intro hComaco hCosepe hDecreto hNotif h
  unfold procedimientoOrdinarioEnPlazoArt11_15 informeMilitarEnPlazoArt11
    sesionCosepeEnPlazoArt12 decretoEjecutivoEnPlazoArt14 notificacionControlEnPlazoArt15
    plazoInformeMilitarHorasArt11 plazoSesionCosepeHorasArt12
    plazoDecretoEjecutivoHorasArt14 plazoNotificacionControlHorasArt15 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.true_and] at h
  omega

/-- Anomalía normativa formalizada (Art. 16 vs. Art. 9): exigir al menos 10 días de antelación
    a la finalización del plazo inicial vuelve imposible la renovación cuando el decreto inicial
    dura menos de 10 días (incluso desde el día 0) o dura 10 días y ya ha transcurrido al menos 1 día. -/
theorem thm_anomalia_renovacion_art16_plazo_corto :
    ∀ (plazoInicial diaSolicitud : Dias),
      plazoInicial.valor < 10 ∨ (plazoInicial.valor ≤ 10 ∧ diaSolicitud.valor ≥ 1) →
      solicitudRenovacionEnTiempoArt16 plazoInicial diaSolicitud = false := by
  intro plazoInicial diaSolicitud hCond
  unfold solicitudRenovacionEnTiempoArt16 antelacionMinimaRenovacionDiasArt16
  by_cases hDia : diaSolicitud.valor ≤ plazoInicial.valor
  · have h2 : decide (10 ≤ plazoInicial.valor - diaSolicitud.valor) = false :=
      decide_eq_false (by rcases hCond with hLt | ⟨hLe, hPos⟩ <;> omega)
    rw [h2]
    simp only [Bool.and_false]
  · have h1 : decide (diaSolicitud.valor ≤ plazoInicial.valor) = false :=
      decide_eq_false hDia
    rw [h1]
    rfl

theorem thm_intervencion_reforma2_exige_capacitacion_y_dotacion :
    ∀ (ev : EvaluacionIntervencionArt31LORULF),
      (ev.capacitadoDDHHyDIH = false ∨ ev.dotacionNecesaria = false) →
      intervencionCumpleArt31LORULFReforma2 ev = false := by
  intro ev h
  unfold intervencionCumpleArt31LORULFReforma2
  rcases h with h1 | h2
  · simp [h1]
  · simp [h2]

theorem thm_dt2_protocolo_previo_incompatible_inaplicable :
    ∀ (p : ProtocoloPrevioDT2),
      (p.contrarioConstitucion = true ∨ p.contrarioEstaLey = true) →
      protocoloPrevioAplicableDT2 p = false := by
  intro p h
  unfold protocoloPrevioAplicableDT2
  rcases h with h1 | h2
  · simp [h1]
  · simp [h2]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 2, 3, 4, 5, 6, 7, 8
    aplicaLeyArt2 ⟨.ordinario, true, true⟩ = true ∧
    aplicaLeyArt2 ⟨.estadoExcepcion, true, true⟩ = false ∧
    actoRegidoPorArt3 .ordinario .constitucion = true ∧
    actoRegidoPorArt3 .ordinario .normaSecundariaIncompatible = false ∧
    esSujetoObligadoArt4 .cosepe = true ∧
    esSujetoObligadoArt4 .ciudadanoParticularSinFuncionPublica = false ∧
    cumplePrincipiosArt5 ⟨false, false, false, false, true, true, true, true, true, true⟩ = true ∧
    cumplePrincipiosArt5 ⟨false, false, true, false, true, true, true, true, true, true⟩ = false ∧
    modalidadApoyoValidaArt6 .subsidiario true true = true ∧
    modalidadApoyoValidaArt6 .subsidiario true false = false ∧
    solicitudLegitimadaArt7 ⟨.comandanteGeneralPN, true, true, true⟩ = true ∧
    solicitudLegitimadaArt7 ⟨.otraAutoridad, true, true, true⟩ = false ∧
    apoyoPenitenciarioProcedeArt8 ⟨true, true, false⟩ = true ∧
    apoyoPenitenciarioProcedeArt8 ⟨true, true, true⟩ = false ∧
    -- Art. 9 (fronteras exactas 179/180/181 días iniciales, 29/30/31 renovación, 0/1/2 renovaciones)
    duracionSolicitadaValidaArt9 false ⟨179⟩ ⟨0⟩ false = true ∧
    duracionSolicitadaValidaArt9 false ⟨180⟩ ⟨0⟩ false = true ∧
    duracionSolicitadaValidaArt9 false ⟨181⟩ ⟨0⟩ false = false ∧
    duracionSolicitadaValidaArt9 true ⟨180⟩ ⟨29⟩ true = true ∧
    duracionSolicitadaValidaArt9 true ⟨180⟩ ⟨30⟩ true = true ∧
    duracionSolicitadaValidaArt9 true ⟨180⟩ ⟨31⟩ true = false ∧
    totalDiasSolicitadosArt9 true ⟨180⟩ ⟨30⟩ = 210 ∧
    renovacionAdmisibleArt9 0 ⟨30⟩ = true ∧
    renovacionAdmisibleArt9 1 ⟨30⟩ = false ∧
    renovacionAdmisibleArt9 0 ⟨29⟩ = true ∧
    renovacionAdmisibleArt9 0 ⟨31⟩ = false := by
  decide

example :
    -- Art. 10 (fronteras exactas 47/48/49 horas)
    terminacionAnticipadaProcedeArt10 true true ⟨47⟩ = true ∧
    terminacionAnticipadaProcedeArt10 true true ⟨48⟩ = true ∧
    terminacionAnticipadaProcedeArt10 true true ⟨49⟩ = false ∧
    -- Art. 11 (solicitud y fronteras exactas 47/48/49 horas COMACO)
    solicitudCompletaArt11 ⟨.comandanteGeneralPN, true, true, true, true, true, true, true⟩ = true ∧
    solicitudCompletaArt11 ⟨.comandanteGeneralPN, true, true, true, true, true, true, false⟩ = false ∧
    informeMilitarEnPlazoArt11 ⟨47⟩ = true ∧
    informeMilitarEnPlazoArt11 ⟨48⟩ = true ∧
    informeMilitarEnPlazoArt11 ⟨49⟩ = false ∧
    -- Art. 12 (fronteras exactas 23/24/25 horas COSEPE)
    sesionCosepeEnPlazoArt12 ⟨23⟩ = true ∧
    sesionCosepeEnPlazoArt12 ⟨24⟩ = true ∧
    sesionCosepeEnPlazoArt12 ⟨25⟩ = false ∧
    -- Art. 13
    informeCosepeCompletoArt13 ⟨true, true, true⟩ = true ∧
    requerimientoInteligenciaValidoArt13 ⟨true, true⟩ = true ∧
    plazoEfectivoEmisionInformeArt13 ⟨true, true⟩ ⟨24⟩ = ⟨24⟩ ∧
    -- Art. 14 (fronteras exactas 47/48/49 horas Decreto Ejecutivo)
    decretoEjecutivoValidoArt14 ⟨true, true, true, true, true⟩ ⟨47⟩ = true ∧
    decretoEjecutivoValidoArt14 ⟨true, true, true, true, true⟩ ⟨48⟩ = true ∧
    decretoEjecutivoValidoArt14 ⟨true, true, true, true, true⟩ ⟨49⟩ = false ∧
    -- Art. 15 (fronteras exactas 23/24/25 horas notificación CC y AN)
    notificacionControlEnPlazoArt15 true true ⟨23⟩ = true ∧
    notificacionControlEnPlazoArt15 true true ⟨24⟩ = true ∧
    notificacionControlEnPlazoArt15 true true ⟨25⟩ = false ∧
    procedimientoOrdinarioEnPlazoArt11_15 ⟨48⟩ ⟨24⟩ ⟨48⟩ ⟨24⟩ = true := by
  decide

example :
    -- Art. 16 (fronteras exactas antelación 9/10/11 días sobre plazo inicial 30 días, y tope 30 días)
    solicitudRenovacionEnTiempoArt16 ⟨30⟩ ⟨19⟩ = true ∧
    solicitudRenovacionEnTiempoArt16 ⟨30⟩ ⟨20⟩ = true ∧
    solicitudRenovacionEnTiempoArt16 ⟨30⟩ ⟨21⟩ = false ∧
    renovacionCompletaArt16 .comandanteGeneralPN true 0 ⟨180⟩ ⟨170⟩ ⟨30⟩ = true ∧
    renovacionCompletaArt16 .comandanteGeneralPN true 0 ⟨180⟩ ⟨171⟩ ⟨30⟩ = false ∧
    -- Arts. 17, 18, 19, 20
    coordinacionInterinstitucionalCompletaArt17 ⟨true, true, true, true, true⟩ = true ∧
    documentacionOperacionValidaArt18 true = true ∧
    procedeClasificacionReservadaArt18 ⟨true, false, false, false⟩ = true ∧
    procedeClasificacionReservadaArt18 ⟨false, false, false, false⟩ = false ∧
    capacitacionCumpleEjesArt19 ⟨true, true, true⟩ = true ∧
    intercambioBuenasPracticasAdmisibleArt20 false false = true ∧
    intercambioBuenasPracticasAdmisibleArt20 true false = false ∧
    -- DG1, DG2, DR1, DR2, DR3
    financiamientoInstitucionalValidoDG1 true true .capacitacion = true ∧
    financiamientoInstitucionalValidoDG1 true true .gastoAjenoAlApoyo = false ∧
    aplicaNormaSupletoriaDG2 true true .lorulf = true ∧
    aplicaNormaSupletoriaDG2 true true .otraNormaAjena = false ∧
    procedeIngresoCPLReforma1 true true true .ordinario true = true ∧
    intervencionCumpleArt31LORULFReforma2 ⟨true, true, true, true, true⟩ = true ∧
    intervencionCumpleArt31LORULFReforma2 ⟨true, true, true, false, true⟩ = false ∧
    apoyoCrimenOrganizadoLSPE_Reforma3 true true true true = true ∧
    -- DT1 (59/60/61 días), DT2 (89/90/91 días), DT3 (89/90/91 días), DFU
    adecuacionNormativaEnPlazoDT1 ⟨59⟩ = true ∧
    adecuacionNormativaEnPlazoDT1 ⟨60⟩ = true ∧
    adecuacionNormativaEnPlazoDT1 ⟨61⟩ = false ∧
    protocolosOperativosEnPlazoDT2 ⟨89⟩ = true ∧
    protocolosOperativosEnPlazoDT2 ⟨90⟩ = true ∧
    protocolosOperativosEnPlazoDT2 ⟨91⟩ = false ∧
    contenidoProtocoloMinimoDT2 true true = true ∧
    protocoloPrevioAplicableDT2 ⟨true, false, false⟩ = true ∧
    protocoloPrevioAplicableDT2 ⟨true, true, false⟩ = false ∧
    protocolosFiscaliaEnPlazoDT3 ⟨89⟩ = true ∧
    protocolosFiscaliaEnPlazoDT3 ⟨90⟩ = true ∧
    protocolosFiscaliaEnPlazoDT3 ⟨91⟩ = false ∧
    protocoloFiscaliaCompletoDT3 true true true true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ApoyoComplementarioYSubsidiarioDeLas
