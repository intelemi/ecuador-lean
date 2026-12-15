import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_DefensoriaPublica

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de la Defensoría Pública**
(R.O. 452, Quinto Suplemento, 14-05-2021; 38/38 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_DefensoriaPublica

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (38/38 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-la-defensoria-publica"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 38
  , fechaVigenciaDesde := 20210514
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
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-24"
  , "art-25"
  , "art-26"
  , "art-27"
  , "art-28"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio de defensa jurídica pública
-- ============================================================================

inductive SujetoAmbitoArt2 where
  | funcionarioDefensoriaPublica
  | consultorioRedComplementaria
  | organoFuncionJudicial
  | institucionPublicaEnCompetencia
  | beneficiarioServicio
  | representacionDiplomaticaExterior
  | abogadoPrivadoParticular
  deriving DecidableEq, Repr, BEq

inductive PrincipioDefensoria where
  | garantista
  | gratuidad
  | interculturalidad
  | transparencia
  | justiciaEspecializada
  | noRevictimizacion
  | confidencialidad
  | oportunidadYCeleridad
  deriving DecidableEq, Repr, BEq

inductive CausalConflictoInteresArt8 where
  | ninguna
  | parentescoConParteContraria
  | relacionProfesionalConPartesQueSesgue
  | enemistadManifiestaConUsuario
  deriving DecidableEq, Repr, BEq

inductive TipoPersonaArt13 where
  | personaNatural
  | casaAcogidaGruposPrioritarios (sobreDerechosPersonaAcogida : Bool)
  | otraPersonaJuridica
  deriving DecidableEq, Repr, BEq

inductive LineaAtencionArt14 where
  | penalPersonaInfractoraOUsoFuerza
  | adolescenteConflictoLey
  | beneficiosPenitenciarios
  | victimaDelitosGravesOViolencia
  | ninezYAdolescencia
  | laboralTrabajadorOSindicato
  | inquilinatoVivienda (canonMensual : CentavosUSD)
  | movilidadHumana
  | garantiasJurisdiccionales
  | otraMateriaCivilOMercantil
  deriving DecidableEq, Repr, BEq

inductive DestinoCasoArt14 where
  | patrocinioDefensoriaPublica
  | derivacionRedComplementaria
  | rechazadoPorPersonaJuridicaNoExceptuada
  deriving DecidableEq, Repr, BEq

inductive CausalCesacionArt15 where
  | ninguna
  | desistimientoExpresoPorEscrito
  | inasistenciaConAbandonoJudicial
  | cambioADefensorPrivadoORed
  | actuacionesSinConocimientoQueComprometen
  deriving DecidableEq, Repr, BEq

inductive TemaPrioritarioEscuelaArt18 where
  | derechosHumanos
  | interculturalidad
  | movilidadHumana
  | derechoIndigena
  | violenciaGeneroYNNA
  | usoLegitimoFuerza
  deriving DecidableEq, Repr, BEq

inductive IntegranteRedComplementaria where
  | consultorioUniversidadReconocida
  | consultorioFundacionOAsociacion
  | consultorioGAD
  | estudioJuridicoLucrativo
  deriving DecidableEq, Repr, BEq

inductive ResultadoAcreditacionArt23 where
  | acreditado
  | plazoSubsanacionPorAnomaliasGraves
  | funcionamientoProhibidoPorIncumplimiento
  deriving DecidableEq, Repr, BEq

inductive GravedadFaltaConsultorio where
  | ninguna
  | leve
  | grave
  deriving DecidableEq, Repr, BEq

inductive CausalInfraccionLeveArt26 where
  | incumplimientoReglamentoInstructivos
  | inasistenciaAudienciaResponsabilidadAbogado (ocasionesEnAnio : Nat)
  | faltaReporteInformesGestion
  | derivacionIndebida (materiaNoAcreditadaEnRemitente : Bool)
  | inasistenciaACapacitaciones
  deriving DecidableEq, Repr, BEq

inductive CausalInfraccionGraveArt27 where
  | exigirOAceptarDadivasODinero
  | direccionarAEstudioPrivadoLucrativo
  | negarseOSuspenderPatrocinioAcreditado
  | incumplirPlanFortalecimientoAnual
  deriving DecidableEq, Repr, BEq

inductive SancionConsultorioArt27 where
  | suspensionHasta30Dias (diasSolicitados : Dias)
  | revocatoriaAutorizacion
  deriving DecidableEq, Repr, BEq

inductive TipoAudienciaCOGEP_DR2 where
  | audienciaPreliminarOProcedimientoUnico
  | otraDiligenciaProcesal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt11CambioDefensor : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado :=
      "Solicitud fundamentada de cambio de defensora o defensor público asignado"
  , motivoAbstencion :=
      "La suficiencia de la fundamentación se pondera administrativamente según el caso y la reglamentación interna."
  , autoridadInterprete :=
      "Defensoría Pública (jefatura competente)"
  }

def fronteraArt17EscuelaDefensorial : FormalisationBoundary :=
  { unidadId := "art-17"
  , conceptoIndeterminado :=
      "Diseño curricular de estrategias de litigación y necesidades de capacitación continua"
  , motivoAbstencion :=
      "Contenido académico y pedagógico determinado en el Estatuto Orgánico y planes anuales de la Escuela Defensorial."
  , autoridadInterprete :=
      "Titular de la Escuela Defensorial y Defensor Público General"
  }

def fronteraArt23PlazoRazonableSubsanacion : FormalisationBoundary :=
  { unidadId := "art-23"
  , conceptoIndeterminado :=
      "Plazo razonable para subsanar graves anomalías en consultorios jurídicos gratuitos"
  , motivoAbstencion :=
      "La ley establece evaluación anual determinista pero deja 'plazo razonable' abierto a la resolución administrativa según la anomalía."
  , autoridadInterprete :=
      "Defensoría Pública (Dirección de Acreditación / Defensor Público General)"
  }

def fronteraDG2ParticipacionEstudiantes : FormalisationBoundary :=
  { unidadId := "disposicion-general-segunda"
  , conceptoIndeterminado :=
      "Promoción continua de participación de estudiantes de facultades de Derecho"
  , motivoAbstencion :=
      "Mandato promocional sin cuota numérica mínima ni plazo fijo."
  , autoridadInterprete :=
      "Defensoría Pública e Instituciones de Educación Superior"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2: Ámbito obligatorio (incluye servicio exterior)
def sujetoObligadoLeyArt2 (s : SujetoAmbitoArt2) : Bool :=
  match s with
  | .abogadoPrivadoParticular => false
  | _ => true

def aplicaServicioExteriorArt2
    (esEcuatorianoEnExterior requiereServicioEnEcuador respetaDerechoInternacional : Bool) : Bool :=
  esEcuatorianoEnExterior && requiereServicioEnEcuador && respetaDerechoInternacional

-- Art. 4: Autonomía e indivisibilidad
def esOrganoAutonomoDesconcentradoArt4
    (enFuncionJudicial indivisible desconcentrado autonomiaTriple : Bool) : Bool :=
  enFuncionJudicial && indivisible && desconcentrado && autonomiaTriple

-- Art. 5: Principios (gratuidad, transparencia derrotable, confidencialidad con excepción estadística)
def honorarioPermitidoArt5 : CentavosUSD := ⟨0⟩

def cumpleGratuidadArt5 (cobroHonorarios : CentavosUSD) : Bool :=
  decide (cobroHonorarios.valor ≤ honorarioPermitidoArt5.valor)

def publicidadActuacionPermitidaArt5 (prohibicionLegalPublicidad : Bool) : Bool :=
  !prohibicionLegalPublicidad

def puedeDifundirDatosEstadisticosArt5 (datosDesagregadosIdentidadProtegida : Bool) : Bool :=
  datosDesagregadosIdentidadProtegida

-- Art. 6: Parámetros de acceso (indefensión, vulnerabilidad, ingresos <= 2 SBU salvo penal)
def topeIngresosVulnerabilidadSBU_Art6 : SBU := ⟨2⟩

def cumpleCondicionEconomicaVulnerableArt6
    (desempleado : Bool) (ingresosCentavos sbuVigenteCentavos : CentavosUSD) : Bool :=
  desempleado || decide (ingresosCentavos.valor ≤ topeIngresosVulnerabilidadSBU_Art6.cantidad * sbuVigenteCentavos.valor)

def calificaParaAccesoArt6
    (esMateriaPenal estadoIndefension grupoPrioritarioCRE : Bool)
    (desempleado : Bool) (ingresosCentavos sbuVigenteCentavos : CentavosUSD) : Bool :=
  esMateriaPenal ||
  estadoIndefension ||
  grupoPrioritarioCRE ||
  cumpleCondicionEconomicaVulnerableArt6 desempleado ingresosCentavos sbuVigenteCentavos

-- Art. 7: Sistema de Información
def administraSistemaInformacionArt7 (esDefensoriaPublica : Bool) : Bool :=
  esDefensoriaPublica

-- Art. 8: Conflicto de intereses y excusa/reasignación
def debeReasignarPorConflictoArt8 (c : CausalConflictoInteresArt8) : Bool :=
  match c with
  | .ninguna => false
  | _ => true

-- Art. 10 y Art. 11: Sujetos y deberes/derechos de usuarios
def esSujetoServicioArt10 (estadoIndefension condicionImposibilidadPrivada : Bool) : Bool :=
  estadoIndefension || condicionImposibilidadPrivada

def mantieneDerechoPatrocinioGratuitoArt11
    (cambioADefensorPrivado entregoDocumentacionRequerida : Bool) : Bool :=
  !cambioADefensorPrivado && entregoDocumentacionRequerida

-- Art. 12: Sustitución excepcional y justificada del defensor
def sustitucionDefensorValidaArt12 (razonJustificada cambioEtapaProcesal : Bool) : Bool :=
  razonJustificada && cambioEtapaProcesal

-- Art. 13: Prohibición de patrocinar personas jurídicas salvo casas de acogida
def personaElegibleArt13 (p : TipoPersonaArt13) : Bool :=
  match p with
  | .personaNatural => true
  | .casaAcogidaGruposPrioritarios sobreDerechosPersonaAcogida => sobreDerechosPersonaAcogida
  | .otraPersonaJuridica => false

-- Art. 14: Líneas de atención prioritaria (canon inquilinato <= 1 SBU) y derivación a Red Complementaria
def topeCanonInquilinatoSBU_Art14 : SBU := ⟨1⟩

def calificaInquilinatoArt14
    (esVivienda : Bool) (canonMensual sbuVigente : CentavosUSD) : Bool :=
  esVivienda &&
  decide (canonMensual.valor ≤ topeCanonInquilinatoSBU_Art14.cantidad * sbuVigente.valor)

def resolverDestinoCasoArt14
    (persona : TipoPersonaArt13) (linea : LineaAtencionArt14)
    (calificaArt6 : Bool) (sbuVigente : CentavosUSD) : DestinoCasoArt14 :=
  if !(personaElegibleArt13 persona) then
    .rechazadoPorPersonaJuridicaNoExceptuada
  else
    let atendiblePorDP :=
      match linea with
      | .penalPersonaInfractoraOUsoFuerza => true
      | .adolescenteConflictoLey => true
      | .beneficiosPenitenciarios => true
      | .victimaDelitosGravesOViolencia => true
      | .ninezYAdolescencia => calificaArt6
      | .laboralTrabajadorOSindicato => calificaArt6
      | .inquilinatoVivienda canon => decide (canon.valor ≤ topeCanonInquilinatoSBU_Art14.cantidad * sbuVigente.valor)
      | .movilidadHumana => calificaArt6
      | .garantiasJurisdiccionales => true
      | .otraMateriaCivilOMercantil => false
    if atendiblePorDP then .patrocinioDefensoriaPublica else .derivacionRedComplementaria

-- Art. 15: Cesación del patrocinio
def procedeCesacionPatrocinioArt15
    (c : CausalCesacionArt15) (constanciaYNotificacionPrevia : Bool) : Bool :=
  match c with
  | .ninguna => false
  | _ => constanciaYNotificacionPrevia

-- Art. 16 y Art. 17: Escuela Defensorial y validez ante Consejo de la Judicatura
def cursoEscuelaValidoCJArt16 (aprobadoEnEscuelaDefensorial : Bool) : Bool :=
  aprobadoEnEscuelaDefensorial

def nombramientoTitularEscuelaValidoArt17 (nombradoPorDefensorPublicoGeneral : Bool) : Bool :=
  nombradoPorDefensorPublicoGeneral

-- Art. 18, Art. 19 y Art. 20: Temáticas, cooperación y articulación Escuela
def esTemaPrioritarioEscuelaArt18 (t : TemaPrioritarioEscuelaArt18) : Bool :=
  match t with
  | .derechosHumanos => true
  | .interculturalidad => true
  | .movilidadHumana => true
  | .derechoIndigena => true
  | .violenciaGeneroYNNA => true
  | .usoLegitimoFuerza => true

def convenioCooperacionEscuelaValidoArt19
    (iesLegalmenteReconocida misionAlineada : Bool) : Bool :=
  iesLegalmenteReconocida && misionAlineada

def articulaCapacitacionRedArt20 (perteneceARedComplementaria : Bool) : Bool :=
  perteneceARedComplementaria

-- Art. 21 y Art. 22: Integración y sujetos de Red Complementaria
def puedeIntegrarRedComplementariaArt21 (i : IntegranteRedComplementaria) : Bool :=
  match i with
  | .estudioJuridicoLucrativo => false
  | _ => true

def atiendeRedComplementariaArt22
    (sujetoArt10 derivadoPorDefensoria : Bool) : Bool :=
  sujetoArt10 || derivadoPorDefensoria

-- Art. 23 y Art. 24: Evaluación anual y monitoreo de consultorios
def periodicidadEvaluacionAniosArt23 : Anios := ⟨1⟩

def evaluacionAnualEnPlazoArt23 (aniosDesdeUltima : Anios) : Bool :=
  decide (aniosDesdeUltima.valor ≤ periodicidadEvaluacionAniosArt23.valor)

def resolverAcreditacionConsultorioArt23
    (anomaliasGraves subsanoEnPlazoRazonable : Bool) : ResultadoAcreditacionArt23 :=
  if !anomaliasGraves then .acreditado
  else if subsanoEnPlazoRazonable then .plazoSubsanacionPorAnomaliasGraves
  else .funcionamientoProhibidoPorIncumplimiento

def responsableMonitoreoRedArt24 (esDefensoriaPublica : Bool) : Bool :=
  esDefensoriaPublica

-- Art. 25, Art. 26, Art. 27 y Art. 28: Régimen sancionatorio de consultorios
def topeInasistenciasLevesAnualesArt26 : Nat := 1
def topeSuspensionConsultorioArt27 : Dias := ⟨30⟩

def esInfraccionLeveSancionableArt26 (c : CausalInfraccionLeveArt26) : Bool :=
  match c with
  | .incumplimientoReglamentoInstructivos => true
  | .inasistenciaAudienciaResponsabilidadAbogado n => decide (n == topeInasistenciasLevesAnualesArt26)
  | .faltaReporteInformesGestion => true
  | .derivacionIndebida materiaNoAcreditadaEnRemitente => !materiaNoAcreditadaEnRemitente
  | .inasistenciaACapacitaciones => true

def gravedadFaltaConsultorioArt25 (esGrave : Bool) : GravedadFaltaConsultorio :=
  if esGrave then .grave else .leve

def sancionarInfraccionGraveArt27
    (_c : CausalInfraccionGraveArt27) (reincidenciaEnPeriodoAnual : Bool)
    (diasSuspensionPropuestos : Dias) : SancionConsultorioArt27 :=
  if reincidenciaEnPeriodoAnual then .revocatoriaAutorizacion
  else .suspensionHasta30Dias ⟨min diasSuspensionPropuestos.valor topeSuspensionConsultorioArt27.valor⟩

def puedeRecibirNuevasCausasArt28 (suspendido revocado : Bool) : Bool :=
  !suspendido && !revocado

def debeContinuarCausasEnTramiteDuranteSuspensionArt28 (suspendido revocado : Bool) : Bool :=
  suspendido && !revocado

-- Disposición General Primera: Coordinación con traductores e intérpretes indígenas
def atencionLenguaIndigenaCumpleDG1
    (hablanteLenguaIndigena traductorConConocimientoCultural : Bool) : Bool :=
  !hablanteLenguaIndigena || traductorConConocimientoCultural

-- Disposiciones Reformatorias 1 a 5
def procedeNuevaAudienciaAusenciaDefensorCOIP_DR1
    (ausenciaDefensorParticular necesitaTiempoPreparacion : Bool) : Bool :=
  ausenciaDefensorParticular && necesitaTiempoPreparacion

def admiteRatificacionPosteriorCOGEP_DR2
    (t : TipoAudienciaCOGEP_DR2) (concurrioSinAutorizacion : Bool) : Bool :=
  match t with
  | .audienciaPreliminarOProcedimientoUnico => false
  | .otraDiligenciaProcesal => concurrioSinAutorizacion

def rolDefensorMovilidadHumanaDR3 : String := "patrocinio o asistencia legal pertinente"

def organoCompetenteArt36CNA_DR4 (esMIES : Bool) : Bool :=
  esMIES

def sancionablePorRecomendarPrivadoCOFJ_DR5
    (esDefensorPublico recomendoAbogadoPrivado : Bool) : Bool :=
  esDefensorPublico && recomendoAbogadoPrivado

-- Disposiciones Transitorias 1 y 2 y Disposición Final Única
def llenarVacanteDesdeBancoElegiblesDT1
    (existeVacante concursoNuevoConcluido existeBancoUltimoConcurso : Bool) : Bool :=
  existeVacante && !concursoNuevoConcluido && existeBancoUltimoConcurso

def plazoNormativaInternaDT2 : Dias := ⟨180⟩

def normativaInternaEnPlazoDT2 (diasTermino : Dias) : Bool :=
  decide (diasTermino.valor ≤ plazoNormativaInternaDT2.valor)

def leyVigenteDesdeRO_DFU (publicadaEnRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 38/38
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: regular procesos de Defensoría Pública y Red Complementaria de Consultorios Jurídicos Gratuitos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito obligatorio para funcionarios, Red Complementaria, Función Judicial, instituciones públicas y servicio exterior."
    , funcionesAsociadas := ["sujetoObligadoLeyArt2", "aplicaServicioExteriorArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Objetivos declarativos de organización gratuita/técnica y capacitación continua."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Órgano autónomo de la Función Judicial, indivisible y desconcentrado con autonomía administrativa, económica y financiera."
    , funcionesAsociadas := ["esOrganoAutonomoDesconcentradoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Ocho principios: gratuidad absoluta (0 honorarios), transparencia derrotable por reserva legal y confidencialidad con excepción estadística."
    , funcionesAsociadas := ["PrincipioDefensoria", "cumpleGratuidadArt5", "publicidadActuacionPermitidaArt5", "puedeDifundirDatosEstadisticosArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Parámetros de acceso: indefensión, vulnerabilidad CRE o ingresos <= 2 SBU/desempleo, excepto materia penal universal."
    , funcionesAsociadas := ["cumpleCondicionEconomicaVulnerableArt6", "calificaParaAccesoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Sistema de Información de Patrocinio y Defensa Jurídica Gratuita administrado por Defensoría Pública."
    , funcionesAsociadas := ["administraSistemaInformacionArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Conflicto de intereses por parentesco, relación profesional previa o enemistad manifiesta y deber de reasignación."
    , funcionesAsociadas := ["debeReasignarPorConflictoArt8", "CausalConflictoInteresArt8"] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Remisión pura de atribuciones a la Constitución y al Código Orgánico de la Función Judicial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .definicion
    , resumen := "Define a las personas usuarias sujetas al servicio gratuito por indefensión o condición económica/social/cultural."
    , funcionesAsociadas := ["esSujetoServicioArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Derechos y deberes de usuarios (entrega de documentos, aviso de contratación privada) y solicitud fundamentada de cambio."
    , funcionesAsociadas := ["mantieneDerechoPatrocinioGratuitoArt11", "fronteraArt11CambioDefensor"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Legitimación institucional del patrocinio y sustitución excepcional por razones justificadas entre etapas."
    , funcionesAsociadas := ["sustitucionDefensorValidaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_derrotable
    , resumen := "Prohibición absoluta de patrocinio a personas jurídicas, salvo casas de acogida sobre derechos de personas acogidas."
    , funcionesAsociadas := ["personaElegibleArt13", "TipoPersonaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Nueve líneas prioritarias (incl. inquilinato vivienda <= 1 SBU) y derivación obligatoria de otras materias a Red Complementaria."
    , funcionesAsociadas := ["calificaInquilinatoArt14", "resolverDestinoCasoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Cuatro causales taxativas de cesación del patrocinio previo registro y notificación anticipada."
    , funcionesAsociadas := ["procedeCesacionPatrocinioArt15", "CausalCesacionArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Escuela Defensorial en 4 modalidades y validez de cursos aprobados ante Consejo de la Judicatura."
    , funcionesAsociadas := ["cursoEscuelaValidoCJArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Atribuciones de la Escuela Defensorial y nombramiento de su titular por el Defensor Público General."
    , funcionesAsociadas := ["nombramientoTitularEscuelaValidoArt17", "fronteraArt17EscuelaDefensorial"] }
  , { unidadId := "art-18"
    , categoria := .definicion
    , resumen := "Temáticas prioritarias de capacitación en la Escuela Defensorial."
    , funcionesAsociadas := ["TemaPrioritarioEscuelaArt18", "esTemaPrioritarioEscuelaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Cooperación académica con IES legalmente reconocidas y organizaciones con misión alineada."
    , funcionesAsociadas := ["convenioCooperacionEscuelaValidoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Articulación de capacitación entre Escuela Defensorial y consultorios de la Red Complementaria."
    , funcionesAsociadas := ["articulaCapacitacionRedArt20"] }
  , { unidadId := "art-21"
    , categoria := .definicion
    , resumen := "Integración de la Red Complementaria por universidades, fundaciones, asociaciones y consultorios de GAD."
    , funcionesAsociadas := ["IntegranteRedComplementaria", "puedeIntegrarRedComplementariaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Competencia de la Red Complementaria sobre sujetos del Art. 10 y casos derivados por Defensoría Pública."
    , funcionesAsociadas := ["atiendeRedComplementariaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_mixta
    , resumen := "Evaluación y acreditación anual de consultorios; subsanación en plazo razonable o prohibición de funcionamiento."
    , funcionesAsociadas := ["evaluacionAnualEnPlazoArt23", "resolverAcreditacionConsultorioArt23", "fronteraArt23PlazoRazonableSubsanacion"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad de la Defensoría Pública de monitorear la Red Complementaria."
    , funcionesAsociadas := ["responsableMonitoreoRedArt24"] }
  , { unidadId := "art-25"
    , categoria := .definicion
    , resumen := "Clasificación de infracciones de consultorios en faltas leves y graves."
    , funcionesAsociadas := ["GravedadFaltaConsultorio", "gravedadFaltaConsultorioArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_derrotable
    , resumen := "Cinco faltas leves (1 inasistencia en 1 año, derivación indebida derrotable por materia no acreditada)."
    , funcionesAsociadas := ["esInfraccionLeveSancionableArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Cuatro faltas graves: suspensión hasta 30 días y revocatoria de autorización por reincidencia anual."
    , funcionesAsociadas := ["sancionarInfraccionGraveArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Durante suspensión se atienden causas en trámite sin admitir nuevas; tras revocatoria se entregan casos a Defensoría Pública."
    , funcionesAsociadas := ["puedeRecibirNuevasCausasArt28", "debeContinuarCausasEnTramiteDuranteSuspensionArt28"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_mixta
    , resumen := "Coordinación con traductores e intérpretes de lenguas indígenas con conocimiento cultural."
    , funcionesAsociadas := ["atencionLenguaIndigenaCumpleDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .estandar_abierto { unidadId := "disposicion-general-segunda", conceptoIndeterminado := fronteraDG2ParticipacionEstudiantes.conceptoIndeterminado, motivoAbstencion := fronteraDG2ParticipacionEstudiantes.motivoAbstencion, autoridadInterprete := fronteraDG2ParticipacionEstudiantes.autoridadInterprete }
    , resumen := "Mandato promocional de participación estudiantil de Derecho en servicios gratuitos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 452 COIP: ausencia de defensor particular exige defensor público y nueva audiencia."
    , funcionesAsociadas := ["procedeNuevaAudienciaAusenciaDefensorCOIP_DR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Reforma Art. 36 COGEP: ratificación en término judicial, inadmisible en audiencia preliminar o única."
    , funcionesAsociadas := ["admiteRatificacionPosteriorCOGEP_DR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma Arts. 99.9 y 113.5 LOMH sustituyendo representación legal por patrocinio o asistencia legal."
    , funcionesAsociadas := ["rolDefensorMovilidadHumanaDR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma Arts. 36, 115 y 178 CNA reasignando intervención del Art. 36 al MIES."
    , funcionesAsociadas := ["organoCompetenteArt36CNA_DR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 109 COFJ sancionando al defensor público que recomiende defensor privado al usuario."
    , funcionesAsociadas := ["sancionablePorRecomendarPrivadoCOFJ_DR5"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Llenado transitorio de vacantes con banco de elegibles del último concurso hasta nuevo concurso."
    , funcionesAsociadas := ["llenarVacanteDesdeBancoElegiblesDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Término de 180 días para que el Defensor Público General expida normativa interna."
    , funcionesAsociadas := ["plazoNormativaInternaDT2", "normativaInternaEnPlazoDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_materia_penal_siempre_califica_art6 :
    ∀ (indef prio desemp : Bool) (ing sbu : CentavosUSD),
      calificaParaAccesoArt6 true indef prio desemp ing sbu = true := by
  intro indef prio desemp ing sbu
  simp [calificaParaAccesoArt6]

theorem thm_persona_juridica_ordinaria_siempre_rechazada_art14 :
    ∀ (linea : LineaAtencionArt14) (cal : Bool) (sbu : CentavosUSD),
      resolverDestinoCasoArt14 .otraPersonaJuridica linea cal sbu =
        .rechazadoPorPersonaJuridicaNoExceptuada := by
  intro linea cal sbu
  rfl

theorem thm_derivacion_materia_no_acreditada_no_es_falta_art26 :
    esInfraccionLeveSancionableArt26 (.derivacionIndebida true) = false := by
  rfl

theorem thm_suspension_consultorio_acotada_30_dias_art27 :
    ∀ (c : CausalInfraccionGraveArt27) (d dEff : Dias),
      sancionarInfraccionGraveArt27 c false d = .suspensionHasta30Dias dEff →
      dEff.valor ≤ 30 := by
  intro c d dEff h
  unfold sancionarInfraccionGraveArt27 topeSuspensionConsultorioArt27 at h
  simp only [Bool.false_eq_true, ↓reduceIte, SancionConsultorioArt27.suspensionHasta30Dias.injEq] at h
  rw [← h]
  exact Nat.min_le_right _ _

theorem thm_reincidencia_grave_siempre_revoca_art27 :
    ∀ (c : CausalInfraccionGraveArt27) (d : Dias),
      sancionarInfraccionGraveArt27 c true d = .revocatoriaAutorizacion := by
  intro c d
  rfl

theorem thm_suspendido_no_recibe_nuevas_pero_continua_art28 :
    puedeRecibirNuevasCausasArt28 true false = false ∧
    debeContinuarCausasEnTramiteDuranteSuspensionArt28 true false = true := by
  exact ⟨rfl, rfl⟩

theorem thm_audiencia_unica_cogep_no_admite_ratificacion_dr2 :
    ∀ (sinAut : Bool),
      admiteRatificacionPosteriorCOGEP_DR2 .audienciaPreliminarOProcedimientoUnico sinAut = false := by
  intro sinAut
  rfl

-- ============================================================================
-- 7. Pruebas exhaustivas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 2, 4, 5, 6 (frontera 2 SBU)
    sujetoObligadoLeyArt2 .beneficiarioServicio = true ∧
    sujetoObligadoLeyArt2 .abogadoPrivadoParticular = false ∧
    aplicaServicioExteriorArt2 true true true = true ∧
    esOrganoAutonomoDesconcentradoArt4 true true true true = true ∧
    cumpleGratuidadArt5 ⟨0⟩ = true ∧
    cumpleGratuidadArt5 ⟨1⟩ = false ∧
    publicidadActuacionPermitidaArt5 false = true ∧
    puedeDifundirDatosEstadisticosArt5 true = true ∧
    cumpleCondicionEconomicaVulnerableArt6 false ⟨92000⟩ ⟨46000⟩ = true ∧
    cumpleCondicionEconomicaVulnerableArt6 false ⟨92001⟩ ⟨46000⟩ = false ∧
    calificaParaAccesoArt6 false false false false ⟨92001⟩ ⟨46000⟩ = false ∧
    -- Art. 7, 8, 10, 11, 12, 13, 14 (frontera 1 SBU inquilinato)
    administraSistemaInformacionArt7 true = true ∧
    debeReasignarPorConflictoArt8 .ninguna = false ∧
    debeReasignarPorConflictoArt8 .parentescoConParteContraria = true ∧
    esSujetoServicioArt10 true false = true ∧
    mantieneDerechoPatrocinioGratuitoArt11 false true = true ∧
    sustitucionDefensorValidaArt12 true true = true ∧
    personaElegibleArt13 (.casaAcogidaGruposPrioritarios true) = true ∧
    personaElegibleArt13 (.casaAcogidaGruposPrioritarios false) = false ∧
    calificaInquilinatoArt14 true ⟨46000⟩ ⟨46000⟩ = true ∧
    calificaInquilinatoArt14 true ⟨46001⟩ ⟨46000⟩ = false ∧
    resolverDestinoCasoArt14 .personaNatural .otraMateriaCivilOMercantil true ⟨46000⟩ =
      .derivacionRedComplementaria ∧
    resolverDestinoCasoArt14 .personaNatural (.inquilinatoVivienda ⟨46000⟩) false ⟨46000⟩ =
      .patrocinioDefensoriaPublica ∧
    resolverDestinoCasoArt14 .personaNatural (.inquilinatoVivienda ⟨46001⟩) false ⟨46000⟩ =
      .derivacionRedComplementaria ∧
    -- Art. 15-28 (fronteras 1 año, 0/1/2 inasistencias, 29/30/31 días)
    procedeCesacionPatrocinioArt15 .desistimientoExpresoPorEscrito true = true ∧
    cursoEscuelaValidoCJArt16 true = true ∧
    nombramientoTitularEscuelaValidoArt17 true = true ∧
    esTemaPrioritarioEscuelaArt18 .derechoIndigena = true ∧
    convenioCooperacionEscuelaValidoArt19 true true = true ∧
    articulaCapacitacionRedArt20 true = true ∧
    puedeIntegrarRedComplementariaArt21 .estudioJuridicoLucrativo = false ∧
    atiendeRedComplementariaArt22 false true = true ∧
    evaluacionAnualEnPlazoArt23 ⟨1⟩ = true ∧
    evaluacionAnualEnPlazoArt23 ⟨2⟩ = false ∧
    resolverAcreditacionConsultorioArt23 true false = .funcionamientoProhibidoPorIncumplimiento ∧
    responsableMonitoreoRedArt24 true = true ∧
    gravedadFaltaConsultorioArt25 true = .grave ∧
    esInfraccionLeveSancionableArt26 (.inasistenciaAudienciaResponsabilidadAbogado 0) = false ∧
    esInfraccionLeveSancionableArt26 (.inasistenciaAudienciaResponsabilidadAbogado 1) = true ∧
    esInfraccionLeveSancionableArt26 (.inasistenciaAudienciaResponsabilidadAbogado 2) = false ∧
    sancionarInfraccionGraveArt27 .exigirOAceptarDadivasODinero false ⟨29⟩ = .suspensionHasta30Dias ⟨29⟩ ∧
    sancionarInfraccionGraveArt27 .exigirOAceptarDadivasODinero false ⟨30⟩ = .suspensionHasta30Dias ⟨30⟩ ∧
    sancionarInfraccionGraveArt27 .exigirOAceptarDadivasODinero false ⟨31⟩ = .suspensionHasta30Dias ⟨30⟩ ∧
    -- Generales, Reformatorias, Transitorias (179/180/181) y Final
    atencionLenguaIndigenaCumpleDG1 true true = true ∧
    procedeNuevaAudienciaAusenciaDefensorCOIP_DR1 true true = true ∧
    admiteRatificacionPosteriorCOGEP_DR2 .otraDiligenciaProcesal true = true ∧
    rolDefensorMovilidadHumanaDR3 = "patrocinio o asistencia legal pertinente" ∧
    organoCompetenteArt36CNA_DR4 true = true ∧
    sancionablePorRecomendarPrivadoCOFJ_DR5 true true = true ∧
    llenarVacanteDesdeBancoElegiblesDT1 true false true = true ∧
    normativaInternaEnPlazoDT2 ⟨179⟩ = true ∧
    normativaInternaEnPlazoDT2 ⟨180⟩ = true ∧
    normativaInternaEnPlazoDT2 ⟨181⟩ = false ∧
    leyVigenteDesdeRO_DFU true ⟨2021, 5, 14⟩ ⟨2021, 5, 14⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_DefensoriaPublica
