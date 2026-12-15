import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_AtencionIntegralDelCancer

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Atención Integral del Cáncer**
(R.O. 236, Séptimo Suplemento, 04-03-2026; 78/78 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 78 unidades oficiales (Arts. 1–55, Disposiciones Generales 1–12,
  Disposiciones Transitorias 1–6, Disposición Reformatoria Única, Disposiciones Derogatorias 1–3
  y Disposición Final Única).
-/

namespace LeyesEc.Fase7B.NivelB.LO_AtencionIntegralDelCancer

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (78/78 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-atencion-integral-del-cancer"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 78
  , fechaVigenciaDesde := 20260304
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
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "art-36"
  , "art-37"
  , "art-38"
  , "art-39"
  , "art-40"
  , "art-41"
  , "art-42"
  , "art-43"
  , "art-44"
  , "art-45"
  , "art-46"
  , "art-47"
  , "art-48"
  , "art-49"
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-general-novena"
  , "disposicion-general-decima"
  , "disposicion-general-decima-primera"
  , "disposicion-general-decima-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-reformatoria-unica"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-derogatoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico oncológico
-- ============================================================================

inductive ActorSNS where
  | entidadPublicaSNS
  | entidadPrivada
  | entidadComunitaria
  | entidadAcademicaOInvestigacion
  | otroSinVinculoOncologico
  deriving DecidableEq, Repr, BEq

inductive DefinicionOncologicaArt4 where
  | atencionIntegralOncologica
  | promocionSalud
  | prevencion
  | tamizaje
  | prevencionPrimaria
  | prevencionSecundaria
  | prevencionTerciaria
  | prevencionCuaternaria
  | tratamientoIntegralOncologico
  | asesoramientoGenetico
  | determinantesSalud
  | tecnologiasSanitarias
  | cuidadosPaliativos
  | personaSustitutaDirecta
  | personaCuidadora
  | registroSanitarioCondicional
  deriving DecidableEq, Repr, BEq

inductive VinculoFamiliarArt4 where
  | consanguinidad (grado : Nat)
  | afinidad (grado : Nat)
  | conyugeOUnionDeHecho
  | representanteOApoderadoLegal
  | responsableManutencionOCuidado
  | padreMadreORepLegalNNA
  | hijoMayorEdad
  | curadoraAutorizada
  | terceroSinVinculo
  deriving DecidableEq, Repr, BEq

inductive MotivoTerminacionLaboralArt5 where
  | relacionadoConEnfermedad
  | causalLegalJustificadaAjena (justificacionRazonableYSuficiente : Bool) (procedimientoLegal : Bool)
  deriving DecidableEq, Repr, BEq

inductive AlcanceOlvidoArt6 where
  | negocioJuridicoGeneral
  | seguroPrivadoMedicinaPrepagada
  | seguroVidaHipotecaFinanciero
  deriving DecidableEq, Repr, BEq

inductive GrupoPrioritarioArt9 where
  | ninaNinoAdolescente
  | personaGrupoVulnerable
  | adultoNoVulnerable
  deriving DecidableEq, Repr, BEq

structure CumplimientoEntidadSNSArt8 where
  garantizaAccesoIntegral : Bool
  usaRecursosEficientemente : Bool
  aplicaGuiasYProtocolosASN : Bool
  ejecutaAuditoriasInternas : Bool
  notificaEventosSeguridad : Bool
  deriving DecidableEq, Repr, BEq

structure TecnologiaSanitariaArt11 where
  seguridadProbada : Bool
  eficaciaProbada : Bool
  calidadProbada : Bool
  aniosSeguimientoEvidencia : Anios
  reguladaYTrazable : Bool
  deriving DecidableEq, Repr, BEq

inductive AutoridadSanitariaRole where
  | autoridadSanitariaNacional
  | entidadControlCalidadSeguridad
  | entidadControlVigilanciaSanitaria
  | enteRectorTrabajo
  | enteRectorInclusionSocial
  | enteRectorEducacion
  | enteRectorAmbiente
  | agenciaFitoZoosanitaria
  | comiteNacionalCancer
  deriving DecidableEq, Repr, BEq

structure ContenidoPlanNacionalArt15 where
  formacionRecursosHumanos : Bool
  capacitacionFamilias : Bool
  medidasDifusion : Bool
  lineasEstrategicasNNA : Bool
  guiasYProtocolosDeteccion : Bool
  confidencialidadYCalidadDatos : Bool
  deriving DecidableEq, Repr, BEq

inductive NivelAtencionSNS where
  | primerNivel
  | segundoNivel
  | tercerNivel
  | cuartoNivel
  deriving DecidableEq, Repr, BEq

structure ProgramaEducativoOncologicoArt19 where
  infoAdaptadaIntercultural : Bool
  inclusionCurricular : Bool
  promocionVacunacion : Bool
  participacionComunidadEducativa : Bool
  seguimientoPsicoOncologicoDECE : Bool
  deriving DecidableEq, Repr, BEq

inductive CondicionClinicaTPHArt21 where
  | oncoHematologica
  | falloMedular
  | inmunodeficiencia
  | otraNoAplicaTPH
  deriving DecidableEq, Repr, BEq

structure ServicioPediatricoArt25 where
  diagnosticoOportuno : Bool
  accesoPrioritarioEficacia : Bool
  apoyoPsicosocialEducativo : Bool
  asentimientoYConsentimiento : Bool
  seguimientoEfectosTardios : Bool
  programasDiferenciadosAdolescentes : Bool
  deriving DecidableEq, Repr, BEq

structure ProtocoloTransicionArt30 where
  continuidadTerapeuticaSeguimiento : Bool
  transferenciaCompletaOportuna : Bool
  acompanamientoPsicosocial : Bool
  participacionActivaPaciente : Bool
  deriving DecidableEq, Repr, BEq

structure SolicitudEnsayoNNAArt35 where
  principiosBioeticosEstrictos : Bool
  consentimientoRepresentantes : Bool
  asentimientoMenor : Bool
  beneficioDirectoParticipanteOGrupo : Bool
  aprobadoComiteEticaAcreditado : Bool
  deriving DecidableEq, Repr, BEq

structure RegistroNacionalCancerArt41 where
  articuladoConSOLCA : Bool
  datosAnonimizadosOSeudonimizados : Bool
  registroPoblacional : Bool
  registroHospitalario : Bool
  moduloCalidadYSobrevida : Bool
  infoEpidemiologicaYRiesgo : Bool
  deriving DecidableEq, Repr, BEq

inductive EntidadNotificadoraArt43 where
  | laboratorioClinicoHistopatologico
  | institucionSaludOncologica
  | centroRadiodiagnostico
  | establecimientoRedEspecializada
  | solca
  | otraUnidadNotificadoraASN
  | entidadNoNotificadora
  deriving DecidableEq, Repr, BEq

inductive IntegranteComiteArt45 where
  | presidenteASN
  | mies
  | educacionYEdSuperior
  | iess
  | issfa
  | isspol
  | solca
  | redPrivadaComplementaria
  | facultadesMedicina
  | organizacionesPacientes
  | sociedadesCientificas
  deriving DecidableEq, Repr, BEq

inductive TipoTerapiaAvanzadaArt50 where
  | terapiaCelular
  | terapiaGenica
  | inmunoterapia
  | ingenieriaTisular
  | medicinaPrecision
  deriving DecidableEq, Repr, BEq

inductive CriterioCancerCondicionalArt51 where
  | altoGrado
  | noTratableConDisponibles
  | rapidoPotencialProgresion
  | tratamientoEstandarDisponible
  deriving DecidableEq, Repr, BEq

structure SolicitudBiobancoArt52 where
  establecimientoOncologicoAutorizado : Bool
  cumpleProteccionDatos : Bool
  consentimientoEspecificoBioetica : Bool
  protocoloGobernanzaAcceso : Bool
  interoperableRNCyTumores : Bool
  priorizaInvestigacionPediatrica : Bool
  deriving DecidableEq, Repr, BEq

structure ObligacionesEstablecimientoArt54 where
  aplicaGuiasYProtocolos : Bool
  respetaPlazosMaximos : Bool
  garantizaInfoYConsentimiento : Bool
  farmacovigilanciaYCalidad : Bool
  cuidadosPaliativosTodosEstadios : Bool
  reportaRNCyOncopediatrico : Bool
  protegeDatosSensibles : Bool
  noDiscrimina : Bool
  deriving DecidableEq, Repr, BEq

inductive NormaPreviaDerogatoria where
  | leyCancerCervicoUterino2024
  | acuerdoMinisterial00002180De2012
  | otraNorma (peldano : Peldano425) (contrapuesta : Bool)
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos en reglas mixtas/derrotables)
-- ============================================================================

def fronteraArt8EstandaresCalidad : FormalisationBoundary :=
  { unidadId := "art-8"
  , conceptoIndeterminado :=
      "Uso eficiente de recursos, infraestructura adecuada y mejor evidencia científica disponible"
  , motivoAbstencion :=
      "La adecuación técnica de infraestructura y suficiencia de evidencia científica dependen de guías clínicas dinámicas de la Autoridad Sanitaria Nacional."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional y entidad de control de calidad y seguridad"
  }

def fronteraArt15CalidadPlan : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado :=
      "Parámetros de veracidad de fuentes, calidad técnica de guías y contenido pedagógico del Plan"
  , motivoAbstencion :=
      "El detalle técnico-clínico de cada guía de práctica clínica se actualiza periódicamente según evidencia médica y no admite umbrales numéricos estáticos."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional en el marco del Plan Nacional del Cáncer"
  }

def fronteraArt17DistribucionEquitativa : FormalisationBoundary :=
  { unidadId := "art-17"
  , conceptoIndeterminado :=
      "Distribución equitativa de recursos con especial atención amazónica, rural, fronteriza y de difícil acceso"
  , motivoAbstencion :=
      "La ponderación territorial de brechas de infraestructura y talento humano depende de planificación sanitaria periódica y presupuesto."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional"
  }

def fronteraArt19PertinenciaEducativa : FormalisationBoundary :=
  { unidadId := "art-19"
  , conceptoIndeterminado :=
      "Información adaptada por niveles educativos con enfoque intercultural y contención psico-oncológica"
  , motivoAbstencion :=
      "La pertinencia pedagógica e intercultural por edad y territorio es un estándar educativo abierto."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional en coordinación con entes rectores de educación y educación superior"
  }

def fronteraArt22DobleVulnerabilidad : FormalisationBoundary :=
  { unidadId := "art-22"
  , conceptoIndeterminado :=
      "Condición de doble vulnerabilidad y medidas de protección social y económica aplicables"
  , motivoAbstencion :=
      "La calificación socioeconómica de doble vulnerabilidad y los montos de asistencia quedan deferidos a criterios técnicos del ente rector de inclusión."
  , autoridadInterprete :=
      "Ente rector de inclusión económica y social en coordinación con la Autoridad Sanitaria Nacional"
  }

def fronteraArt25AutonomiaProgresiva : FormalisationBoundary :=
  { unidadId := "art-25"
  , conceptoIndeterminado :=
      "Autonomía progresiva de niñas, niños y adolescentes y tratamientos de mayor eficacia clínica"
  , motivoAbstencion :=
      "La evaluación clínica de eficacia comparativa y del desarrollo madurativo es casuística."
  , autoridadInterprete :=
      "Equipo médico pediátrico tratante bajo guías de la Autoridad Sanitaria Nacional"
  }

def fronteraArt29MadurezAsentimiento : FormalisationBoundary :=
  { unidadId := "art-29"
  , conceptoIndeterminado :=
      "Asentimiento del menor según su edad y madurez"
  , motivoAbstencion :=
      "La Ley remite la valoración de edad y madurez a evaluación clínica y bioética individual sin fijar una edad numérica única para el asentimiento."
  , autoridadInterprete :=
      "Personal médico tratante, comité de bioética y autoridad judicial competente en caso de conflicto"
  }

def fronteraArt34PerfilEpidemiologico : FormalisationBoundary :=
  { unidadId := "art-34"
  , conceptoIndeterminado :=
      "Necesidades institucionales sanitarias de acuerdo al perfil epidemiológico"
  , motivoAbstencion :=
      "La actualización de perfiles profesionales varía dinámicamente según la epidemiología oncológica nacional."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional en coordinación con el ente rector de trabajo"
  }

def fronteraArt40PlazoRazonable : FormalisationBoundary :=
  { unidadId := "art-40"
  , conceptoIndeterminado :=
      "Plazo razonable para referencia, derivación, contrarreferencia, referencia inversa y transferencia"
  , motivoAbstencion :=
      "El Art. 40 numeral 4 utiliza expresamente el estándar abierto 'plazo razonable' según la gravedad clínica y capacidad resolutiva, diferido a norma técnica."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional mediante norma técnica de derivación"
  }

def fronteraArt47ProliferacionGrave : FormalisationBoundary :=
  { unidadId := "art-47"
  , conceptoIndeterminado :=
      "Necesidad específica y focalizada, evidencia epidemiológica y proliferación grave de casos"
  , motivoAbstencion :=
      "La creación de Subcomités Técnicos requiere motivación basada en umbrales epidemiológicos variables definidos reglamentariamente."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional previo criterio epidemiológico"
  }

-- ============================================================================
-- 4. Funciones ejecutables y constantes por unidad normativa (0 muertos)
-- ============================================================================

-- Art. 2
def sujetoObligadoLeyArt2
    (enTerritorioNacional : Bool) (actor : ActorSNS) (vinculadaAtencionOncologica : Bool) : Bool :=
  enTerritorioNacional &&
  match actor with
  | .entidadPublicaSNS => true
  | .entidadPrivada => vinculadaAtencionOncologica
  | .entidadComunitaria => vinculadaAtencionOncologica
  | .entidadAcademicaOInvestigacion => vinculadaAtencionOncologica
  | .otroSinVinculoOncologico => false

-- Art. 4
def maxGradoConsanguinidadSustitutoArt4 : Nat := 4
def maxGradoAfinidadSustitutoArt4 : Nat := 2
def maxSustitutosPorPacienteArt4 : Nat := 1

def esPersonaSustitutaDirectaArt4
    (vinculo : VinculoFamiliarArt4) (impideSubsistencia : Bool) : Bool :=
  match vinculo with
  | .consanguinidad g => impideSubsistencia && decide (1 ≤ g && g ≤ maxGradoConsanguinidadSustitutoArt4)
  | .afinidad g => impideSubsistencia && decide (1 ≤ g && g ≤ maxGradoAfinidadSustitutoArt4)
  | .conyugeOUnionDeHecho => impideSubsistencia
  | .representanteOApoderadoLegal => impideSubsistencia
  | .responsableManutencionOCuidado => impideSubsistencia
  | .padreMadreORepLegalNNA => true
  | .hijoMayorEdad => false
  | .curadoraAutorizada => false
  | .terceroSinVinculo => false

def asignacionSustitutoValidaArt4 (sustitutosAsignados : Nat) : Bool :=
  decide (sustitutosAsignados ≤ maxSustitutosPorPacienteArt4)

def esPersonaCuidadoraArt4 (vinculo : VinculoFamiliarArt4) (autorizada : Bool) : Bool :=
  autorizada &&
  match vinculo with
  | .padreMadreORepLegalNNA => true
  | .conyugeOUnionDeHecho => true
  | .hijoMayorEdad => true
  | .representanteOApoderadoLegal => true
  | .curadoraAutorizada => true
  | _ => false

-- Art. 5
def terminacionLaboralValidaArt5
    (esTrabajadorConCancer : Bool) (esSustitutoOCuidadorConImpedimento : Bool)
    (motivo : MotivoTerminacionLaboralArt5) : Bool :=
  if !(esTrabajadorConCancer || esSustitutoOCuidadorConImpedimento) then true
  else
    match motivo with
    | .relacionadoConEnfermedad => false
    | .causalLegalJustificadaAjena justif proc => justif && proc

def procedeConsentimientoArt5 (consentimientoLibreInformado : Bool) (excepcionLegalExpresa : Bool) : Bool :=
  consentimientoLibreInformado || excepcionLegalExpresa

-- Art. 6
def plazoOlvidoGeneralAniosArt6 : Anios := ⟨5⟩
def plazoOlvidoJuvenilAniosArt6 : Anios := ⟨3⟩
def edadLimiteDiagnosticoJuvenilArt6 : Anios := ⟨18⟩

def plazoMinimoOlvidoArt6 (edadAlDiagnostico : Anios) : Anios :=
  if edadAlDiagnostico.valor < edadLimiteDiagnosticoJuvenilArt6.valor then
    plazoOlvidoJuvenilAniosArt6
  else
    plazoOlvidoGeneralAniosArt6

def tieneDerechoOlvidoOncologicoArt6
    (edadAlDiagnostico aniosSinRecaida : Anios)
    (plenamenteRecuperada sinEvidenciaRecaida : Bool)
    (alcance : AlcanceOlvidoArt6) : Bool :=
  let plazoRequerido :=
    match alcance with
    | .seguroVidaHipotecaFinanciero => (plazoMinimoOlvidoArt6 edadAlDiagnostico).valor
    | .negocioJuridicoGeneral => (plazoMinimoOlvidoArt6 edadAlDiagnostico).valor
    | .seguroPrivadoMedicinaPrepagada => (plazoMinimoOlvidoArt6 edadAlDiagnostico).valor
  plenamenteRecuperada && sinEvidenciaRecaida && decide (plazoRequerido ≤ aniosSinRecaida.valor)

def clausulaContratoValidaArt6
    (gozaOlvido : Bool) (usaHistorialOIncrementoArancelario : Bool) : Bool :=
  !(gozaOlvido && usaHistorialOIncrementoArancelario)

-- Art. 8
def cumpleObligacionesMinimasSNSArt8 (c : CumplimientoEntidadSNSArt8) : Bool :=
  c.garantizaAccesoIntegral &&
  c.usaRecursosEficientemente &&
  c.aplicaGuiasYProtocolosASN &&
  c.ejecutaAuditoriasInternas &&
  c.notificaEventosSeguridad

-- Art. 9
def esAtencionPrioritariaArt9 (g : GrupoPrioritarioArt9) : Bool :=
  match g with
  | .ninaNinoAdolescente => true
  | .personaGrupoVulnerable => true
  | .adultoNoVulnerable => false

def requiereAtencionPediatricaEspecializadaArt9 (g : GrupoPrioritarioArt9) : Bool :=
  match g with
  | .ninaNinoAdolescente => true
  | _ => false

-- Art. 11
def seguimientoMinimoEvidenciaAniosArt11 : Anios := ⟨3⟩

def cumpleRequisitoProvisionGratuitaArt11 (t : TecnologiaSanitariaArt11) : Bool :=
  t.seguridadProbada &&
  t.eficaciaProbada &&
  t.calidadProbada &&
  t.reguladaYTrazable &&
  decide (seguimientoMinimoEvidenciaAniosArt11.valor ≤ t.aniosSeguimientoEvidencia.valor)

-- Art. 12
def periodicidadRevisionREMO_MesesArt12 : Meses := ⟨6⟩
def carenciaConflictoREMO_AniosArt12 : Anios := ⟨2⟩

def integranteComiteREMOElegibleArt12
    (especialistaOSociedadReconocida : Bool)
    (tuvoRelacionIndustriaOncologica : Bool)
    (aniosDesdeUltimaRelacion : Anios) : Bool :=
  especialistaOSociedadReconocida &&
  (!tuvoRelacionIndustriaOncologica ||
    decide (carenciaConflictoREMO_AniosArt12.valor < aniosDesdeUltimaRelacion.valor))

def inclusionREMOEsVinculanteArt12 (incluidoEnREMO : Bool) : Bool :=
  incluidoEnREMO

def revisionREMOEnPlazoArt12 (mesesDesdeUltimaRevision : Meses) : Bool :=
  decide (mesesDesdeUltimaRevision.valor ≤ periodicidadRevisionREMO_MesesArt12.valor)

-- Art. 14
def autoridadCompetentePlanArt14 : AutoridadSanitariaRole := .autoridadSanitariaNacional

def convenioPlanNacionalValidoArt14
    (aprobadoPorASN : Bool) (tematicaOncologica : Bool) (cumpleInteroperabilidad : Bool) : Bool :=
  aprobadoPorASN && tematicaOncologica && cumpleInteroperabilidad

-- Art. 15
def planNacionalCumpleContenidoMinimoArt15 (c : ContenidoPlanNacionalArt15) : Bool :=
  c.formacionRecursosHumanos &&
  c.capacitacionFamilias &&
  c.medidasDifusion &&
  c.lineasEstrategicasNNA &&
  c.guiasYProtocolosDeteccion &&
  c.confidencialidadYCalidadDatos

-- Art. 16
def vigenciaPlanNacionalAniosArt16 : Anios := ⟨5⟩
def mesRevisionMedioTerminoPlanArt16 : Meses := ⟨30⟩
def mesInicioPublicacionAvancesPlanArt16 : Meses := ⟨12⟩

def planNacionalVigenteAniosArt16 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ vigenciaPlanNacionalAniosArt16.valor)

def requiereRevisionMedioTerminoArt16 (mesesVigenciaTranscurridos : Meses) : Bool :=
  decide (mesRevisionMedioTerminoPlanArt16.valor ≤ mesesVigenciaTranscurridos.valor)

def debePublicarAvancesWebArt16 (mesesVigenciaTranscurridos : Meses) : Bool :=
  decide (mesInicioPublicacionAvancesPlanArt16.valor ≤ mesesVigenciaTranscurridos.valor)

def requiereNuevoPlanArt16 (aniosTranscurridos : Anios) : Bool :=
  !(planNacionalVigenteAniosArt16 aniosTranscurridos)

-- Art. 17
def periodicidadEvaluacionDeteccionMesesArt17 : Meses := ⟨12⟩

def cuidadosPaliativosPermitidosArt17 (n : NivelAtencionSNS) : Bool :=
  match n with
  | .primerNivel => true
  | .segundoNivel => true
  | .tercerNivel => true
  | .cuartoNivel => true

def evaluacionDeteccionEnPlazoArt17 (mesesDesdeUltimaEval : Meses) : Bool :=
  decide (mesesDesdeUltimaEval.valor ≤ periodicidadEvaluacionDeteccionMesesArt17.valor)

-- Art. 19
def programaEducativoCumpleArt19 (p : ProgramaEducativoOncologicoArt19) : Bool :=
  p.infoAdaptadaIntercultural &&
  p.inclusionCurricular &&
  p.promocionVacunacion &&
  p.participacionComunidadEducativa &&
  p.seguimientoPsicoOncologicoDECE

-- Art. 21
def elegibleProgramaTPHArt21
    (cond : CondicionClinicaTPHArt21) (alineadoNormativaTrasplantes : Bool) : Bool :=
  alineadoNormativaTrasplantes &&
  match cond with
  | .oncoHematologica => true
  | .falloMedular => true
  | .inmunodeficiencia => true
  | .otraNoAplicaTPH => false

-- Art. 22
def aplicaProteccionDobleVulnerabilidadArt22
    (diagnosticoCancer : Bool) (dobleVulnerabilidad : Bool) (autoridad : AutoridadSanitariaRole) : Bool :=
  diagnosticoCancer && dobleVulnerabilidad &&
  match autoridad with
  | .enteRectorInclusionSocial => true
  | _ => false

-- Art. 23
def periodicidadIndicadoresNNA_MesesArt23 : Meses := ⟨6⟩

def publicacionIndicadoresNNAAtiempoArt23 (mesesDesdeUltimaPub : Meses) : Bool :=
  decide (mesesDesdeUltimaPub.valor ≤ periodicidadIndicadoresNNA_MesesArt23.valor)

-- Art. 25
def servicioPediatricoCumpleMinimosArt25 (s : ServicioPediatricoArt25) : Bool :=
  s.diagnosticoOportuno &&
  s.accesoPrioritarioEficacia &&
  s.apoyoPsicosocialEducativo &&
  s.asentimientoYConsentimiento &&
  s.seguimientoEfectosTardios &&
  s.programasDiferenciadosAdolescentes

-- Art. 26
def incluyeAtencionSaludMentalPediatricoArt26
    (esNNA : Bool) (atencionPsicologicaOPsiquiatrica : Bool) : Bool :=
  !esNNA || atencionPsicologicaOPsiquiatrica

-- Art. 27
def cumpleCapacidadPediatricaPorNivelArt27
    (nivel : NivelAtencionSNS)
    (tamizajeYRemisionInmediata : Bool)
    (equipoMultidisciplinarioYProtocolos : Bool) : Bool :=
  match nivel with
  | .primerNivel => tamizajeYRemisionInmediata
  | .segundoNivel => equipoMultidisciplinarioYProtocolos
  | .tercerNivel => equipoMultidisciplinarioYProtocolos
  | .cuartoNivel => equipoMultidisciplinarioYProtocolos

-- Art. 28
def plazoDiagnosticoNNA_DiasHabilesArt28 : Dias := ⟨15⟩

def diagnosticoNNAEnPlazoArt28 (diasHabilesDesdeSospecha : Dias) : Bool :=
  decide (diasHabilesDesdeSospecha.valor ≤ plazoDiagnosticoNNA_DiasHabilesArt28.valor)

def establecimientoCumpleGuiasNNAArt28
    (diasHabiles : Dias) (accesoPreferenteDiag : Bool) (reporteRegistroTumores : Bool) : Bool :=
  diagnosticoNNAEnPlazoArt28 diasHabiles && accesoPreferenteDiag && reporteRegistroTumores

-- Art. 29
def consentimientoPediatricoValidoArt29
    (consentimientoPadresOTutores : Bool) (tieneMadurezParaAsentir : Bool) (asentimientoMenor : Bool) : Bool :=
  consentimientoPadresOTutores && (!tieneMadurezParaAsentir || asentimientoMenor)

-- Art. 30
def protocoloTransicionValidoArt30 (p : ProtocoloTransicionArt30) : Bool :=
  p.continuidadTerapeuticaSeguimiento &&
  p.transferenciaCompletaOportuna &&
  p.acompanamientoPsicosocial &&
  p.participacionActivaPaciente

-- Art. 31
def medicamentoPediatricoAutorizadoArt31
    (enCNMBPediatrico : Bool) (autorizacionSanitaria : Bool) (seguridadEficaciaCalidadTrazabilidad : Bool) : Bool :=
  enCNMBPediatrico && autorizacionSanitaria && seguridadEficaciaCalidadTrazabilidad

-- Art. 32
def proteccionCuidadorNNAArt32
    (esCuidadorPrincipalNNA : Bool) (licenciaRemunerada : Bool) (sinRepresalias : Bool) : Bool :=
  !esCuidadorPrincipalNNA || (licenciaRemunerada && sinRepresalias)

def procedeTeletrabajoCuidadorNNAArt32
    (esCuidadorPrincipalNNA : Bool) (naturalezaFuncionesPermite : Bool) : Bool :=
  esCuidadorPrincipalNNA && naturalezaFuncionesPermite

-- Art. 34
def autoridadPerfilesProfesionalesArt34 (a : AutoridadSanitariaRole) : Bool :=
  match a with
  | .autoridadSanitariaNacional => true
  | .enteRectorTrabajo => true
  | _ => false

-- Art. 35
def ensayoClinicoNNAAutorizableArt35 (s : SolicitudEnsayoNNAArt35) : Bool :=
  s.principiosBioeticosEstrictos &&
  s.consentimientoRepresentantes &&
  s.asentimientoMenor &&
  s.beneficioDirectoParticipanteOGrupo &&
  s.aprobadoComiteEticaAcreditado

-- Art. 36
def participacionInvestigacionValidaArt36
    (consentimientoExpresoEspecificoRevocable : Bool) (tratamientoDatosConformeLDP : Bool) : Bool :=
  consentimientoExpresoEspecificoRevocable && tratamientoDatosConformeLDP

-- Art. 37
def normativaTecnicaObligatoriaArt37
    (emitidaPorASN : Bool) (actor : ActorSNS) (vinculadaOncologia : Bool) : Bool :=
  emitidaPorASN && sujetoObligadoLeyArt2 true actor vinculadaOncologia

-- Art. 38
def establecimientoAdmisibleEnRedArt38
    (enRPISORedPrivada : Bool) (autorizadoCalidadSeguridad : Bool) (clasificadoPorComplejidad : Bool) : Bool :=
  enRPISORedPrivada && autorizadoCalidadSeguridad && clasificadoPorComplejidad

-- Art. 39
def unidadRedCumpleEstructuraArt39
    (unidadDeteccionPrecoz : Bool) (carteraMinimaPorPatologia : Bool) (guiasReferenciaObligatorias : Bool) : Bool :=
  unidadDeteccionPrecoz && carteraMinimaPorPatologia && guiasReferenciaObligatorias

-- Art. 40
def auditoriaJustificaRetrasoPagoArt40 (auditoriaEnCurso : Bool) : Bool :=
  let _ := auditoriaEnCurso
  false

def puedeParalizarTratamientoPorMoraArt40 (enMoraPago : Bool) (auditoriaEnCurso : Bool) : Bool :=
  let _ := enMoraPago
  let _ := auditoriaEnCurso
  false

-- Art. 41
def periodicidadActualizacionWebRegistroMesesArt41 : Meses := ⟨1⟩

def registroNacionalCumpleModulosArt41 (r : RegistroNacionalCancerArt41) : Bool :=
  r.articuladoConSOLCA &&
  r.datosAnonimizadosOSeudonimizados &&
  r.registroPoblacional &&
  r.registroHospitalario &&
  r.moduloCalidadYSobrevida &&
  r.infoEpidemiologicaYRiesgo

def actualizacionRegistroEnPlazoArt41 (mesesDesdeUltimaAct : Meses) : Bool :=
  decide (mesesDesdeUltimaAct.valor ≤ periodicidadActualizacionWebRegistroMesesArt41.valor)

-- Art. 42
def seguimientoOncopediatricoAniosArt42 : Anios := ⟨5⟩

def requiereSeguimientoOncopediatricoArt42
    (diagnosticoConfirmadoNNA : Bool) (aniosPostTratamientoOTPH : Anios) : Bool :=
  diagnosticoConfirmadoNNA &&
  decide (aniosPostTratamientoOTPH.valor ≤ seguimientoOncopediatricoAniosArt42.valor)

-- Art. 43
def periodicidadReporteRegistroMesesArt43 : Meses := ⟨6⟩

def entidadObligadaReportarArt43 (e : EntidadNotificadoraArt43) : Bool :=
  match e with
  | .entidadNoNotificadora => false
  | _ => true

def reporteRegistroEnPlazoArt43 (mesesDesdeUltimoReporte : Meses) : Bool :=
  decide (mesesDesdeUltimoReporte.valor ≤ periodicidadReporteRegistroMesesArt43.valor)

-- Art. 44
def naturalezaComiteNacionalArt44 (a : AutoridadSanitariaRole) : Bool :=
  match a with
  | .comiteNacionalCancer => true
  | _ => false

-- Art. 45
def resolverVotacionComiteArt45
    (votosAFavor votosEnContra : Nat) (presidenteVotaAFavor : Bool) : Bool :=
  if votosAFavor > votosEnContra then true
  else if votosEnContra > votosAFavor then false
  else presidenteVotaAFavor

-- Art. 46
def periodicidadInformeComiteMesesArt46 : Meses := ⟨12⟩

def informeAnualComiteEnPlazoArt46 (mesesDesdeUltimoInforme : Meses) : Bool :=
  decide (mesesDesdeUltimoInforme.valor ≤ periodicidadInformeComiteMesesArt46.valor)

-- Art. 47
def procedeCreacionSubcomiteArt47
    (justificadoYMotivado : Bool) (evidenciaEpidemiologica : Bool) (proliferacionGrave : Bool) : Bool :=
  justificadoYMotivado && evidenciaEpidemiologica && proliferacionGrave

-- Art. 48
def subcomitePediatricoObligatorioArt48 (existeEnComite : Bool) : Bool :=
  existeEnComite

-- Art. 49
def establecimientoHabilitadoArt49
    (permisoPorEntidadCalidad : Bool) (atencionOportunaYSegura : Bool) : Bool :=
  permisoPorEntidadCalidad && atencionOportunaYSegura

-- Art. 50
def terapiaAvanzadaAutorizableArt50
    (tipo : TipoTerapiaAvanzadaArt50)
    (calidadSeguridadEvidenciaBioetica : Bool) : Bool :=
  match tipo with
  | .terapiaCelular => calidadSeguridadEvidenciaBioetica
  | .terapiaGenica => calidadSeguridadEvidenciaBioetica
  | .inmunoterapia => calidadSeguridadEvidenciaBioetica
  | .ingenieriaTisular => calidadSeguridadEvidenciaBioetica
  | .medicinaPrecision => calidadSeguridadEvidenciaBioetica

-- Art. 51
def vigenciaInicialRegCondicionalMesesArt51 : Meses := ⟨12⟩
def maxReinscripcionesRegCondicionalArt51 : Nat := 1
def antelacionMinimaReinscripcionMesesArt51 : Meses := ⟨3⟩

def elegibleRegistroCondicionalArt51
    (c : CriterioCancerCondicionalArt51)
    (cumpleRequisitosReglamento balanceBeneficioRiesgoFavorable obligacionSeguimiento : Bool) : Bool :=
  cumpleRequisitosReglamento && balanceBeneficioRiesgoFavorable && obligacionSeguimiento &&
  match c with
  | .altoGrado => true
  | .noTratableConDisponibles => true
  | .rapidoPotencialProgresion => true
  | .tratamientoEstandarDisponible => false

def reinscripcionEnPlazoArt51 (mesesRestantesParaVencer : Meses) (reinscripcionesPrevias : Nat) : Bool :=
  decide (reinscripcionesPrevias < maxReinscripcionesRegCondicionalArt51) &&
  decide (antelacionMinimaReinscripcionMesesArt51.valor ≤ mesesRestantesParaVencer.valor)

def vigenciaTotalMaximaRegCondicionalMesesArt51 : Meses :=
  ⟨vigenciaInicialRegCondicionalMesesArt51.valor +
    maxReinscripcionesRegCondicionalArt51 * vigenciaInicialRegCondicionalMesesArt51.valor⟩

def comercializacionPermitidaArt51
    (mesesVigenciaAcumulados : Meses) (registroOrdinarioSolicitadoOConcedido : Bool) : Bool :=
  decide (mesesVigenciaAcumulados.valor ≤ vigenciaTotalMaximaRegCondicionalMesesArt51.valor) ||
  registroOrdinarioSolicitadoOConcedido

-- Art. 52
def biobancoAutorizableArt52 (s : SolicitudBiobancoArt52) : Bool :=
  s.establecimientoOncologicoAutorizado &&
  s.cumpleProteccionDatos &&
  s.consentimientoEspecificoBioetica &&
  s.protocoloGobernanzaAcceso &&
  s.interoperableRNCyTumores &&
  s.priorizaInvestigacionPediatrica

-- Art. 53
def competenciaVigilanciaSanitariaArt53 (a : AutoridadSanitariaRole) : Bool :=
  match a with
  | .autoridadSanitariaNacional => true
  | .entidadControlVigilanciaSanitaria => true
  | .entidadControlCalidadSeguridad => true
  | _ => false

-- Art. 54
def establecimientoCumpleObligacionesArt54 (o : ObligacionesEstablecimientoArt54) : Bool :=
  o.aplicaGuiasYProtocolos &&
  o.respetaPlazosMaximos &&
  o.garantizaInfoYConsentimiento &&
  o.farmacovigilanciaYCalidad &&
  o.cuidadosPaliativosTodosEstadios &&
  o.reportaRNCyOncopediatrico &&
  o.protegeDatosSensibles &&
  o.noDiscrimina

-- Art. 55
def regimenSancionIncumplimientoArt55 (huboIncumplimiento : Bool) (aplicaLOSyEntesAdscritos : Bool) : Bool :=
  !huboIncumplimiento || aplicaLOSyEntesAdscritos

-- Disposiciones Generales
def entidadSNSVinculadaDG1 (perteneceSNS : Bool) : Bool :=
  perteneceSNS

def tasaContribucionCreditoBpsDG2 : PuntosBase := ⟨50⟩

def calculoContribucionCreditoCentavosDG2 (operacionCredito : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase operacionCredito.valor tasaContribucionCreditoBpsDG2⟩

def recursosSujetosALeyCancerDG2
    (monto : CentavosUSD) (esParticipacionDirectaSOLCA : Bool) : Bool :=
  !esParticipacionDirectaSOLCA && decide (0 < monto.valor)

def periodicidadInformeEjecucionMesesDG4 : Meses := ⟨12⟩

def informeEjecucionAnualEnPlazoDG4 (mesesDesdeUltimoInforme : Meses) : Bool :=
  decide (mesesDesdeUltimoInforme.valor ≤ periodicidadInformeEjecucionMesesDG4.valor)

def solcaMantieneAutonomiaYFondosDG5 (esSOLCA : Bool) : Bool :=
  esSOLCA

def institucionReceptoraCumpleControlDG6
    (entregaInfoPeriodicaVerazVerificable : Bool) (sujetaAuditoriaControl : Bool) : Bool :=
  entregaInfoPeriodicaVerazVerificable && sujetaAuditoriaControl

def tratamientoDatosOMuestrasValidoDG7 (cumpleLeyProteccionDatos : Bool) : Bool :=
  cumpleLeyProteccionDatos

def reglamentoIncluyeCervicoUterinoDG9
    (incluyePrevencionYPromocion : Bool)
    (incluyeDiagnosticoTratamientoSeguimiento : Bool)
    (incluyeMonitoreoEvaluacion : Bool) : Bool :=
  incluyePrevencionYPromocion && incluyeDiagnosticoTratamientoSeguimiento && incluyeMonitoreoEvaluacion

def periodicidadReporteSeguridadMesesDG10 : Meses := ⟨12⟩

def reporteFarmacovigilanciaEnPlazoDG10 (mesesDesdeUltimoReporte : Meses) : Bool :=
  decide (mesesDesdeUltimoReporte.valor ≤ periodicidadReporteSeguridadMesesDG10.valor)

def requiereTrazabilidadAgroquimicoDG11 (contieneCancerigenoOMutagenico : Bool) : Bool :=
  contieneCancerigenoOMutagenico

def periodicidadCertificadoEscolarPeriodosDG12 : Nat := 2

def requiereCertificadoMedicoEscolarDG12
    (esIngresoInicial : Bool) (periodosDesdeUltimoCertificado : Nat) : Bool :=
  esIngresoInicial || decide (periodicidadCertificadoEscolarPeriodosDG12 ≤ periodosDesdeUltimoCertificado)

-- Disposiciones Transitorias
def plazoReglamentoDT1 : Dias := ⟨180⟩
def plazoPlanNacionalDT2 : Dias := ⟨180⟩
def plazoNormativaOlvidoDT4 : Dias := ⟨180⟩
def plazoNormativaLaboralDT5 : Dias := ⟨180⟩
def plazoNormativaEducativaDT6 : Dias := ⟨180⟩

def reglamentoEnPlazoDT1 (diasDesdePublicacionRO : Dias) : Bool :=
  decide (diasDesdePublicacionRO.valor ≤ plazoReglamentoDT1.valor)

def planNacionalEnPlazoDT2 (diasDesdePublicacionReglamento : Dias) : Bool :=
  decide (diasDesdePublicacionReglamento.valor ≤ plazoPlanNacionalDT2.valor)

def reglamentoCervicoUterinoVigenteDT3 (reglamentoNuevaLeyPublicadoEnRO : Bool) : Bool :=
  !reglamentoNuevaLeyPublicadoEnRO

def normativaOlvidoFinancieroEnPlazoDT4 (diasDesdePublicacionRO : Dias) : Bool :=
  decide (diasDesdePublicacionRO.valor ≤ plazoNormativaOlvidoDT4.valor)

def normativaLaboralEnPlazoDT5 (diasDesdePublicacionRO : Dias) : Bool :=
  decide (diasDesdePublicacionRO.valor ≤ plazoNormativaLaboralDT5.valor)

def normativaEducativaEnPlazoDT6 (diasDesdePublicacionRO : Dias) : Bool :=
  decide (diasDesdePublicacionRO.valor ≤ plazoNormativaEducativaDT6.valor)

-- Disposición Reformatoria Única (Art. 20 CNA)
def experimentoNNAValidoReformatoria
    (poneEnPeligroVidaOIntegridad : Bool)
    (cumpleNormativaASNYEstandaresEticos : Bool) : Bool :=
  !poneEnPeligroVidaOIntegridad && cumpleNormativaASNYEstandaresEticos

-- Disposiciones Derogatorias 1, 2 y 3
def normaPreviaVigenteTrasDerogatorias
    (n : NormaPreviaDerogatoria) (leyCancerVigente : Bool) : Bool :=
  if !leyCancerVigente then true
  else
    match n with
    | .leyCancerCervicoUterino2024 => false
    | .acuerdoMinisterial00002180De2012 => false
    | .otraNorma p contrapuesta => !(contrapuesta && peldanoSuperiorOIgual .leyOrganica p)

-- Disposición Final Única
def fechaVigenciaLeyCancerDFU : FechaCalendario := ⟨2026, 3, 4⟩

def leyCancerVigenteEnFechaDFU (f : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyCancerDFU f

-- ============================================================================
-- 5. Clasificación exhaustiva 78/78
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: marco normativo para garantizar el derecho a la salud en promoción, prevención, tratamiento y cuidados paliativos del cáncer."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Cumplimiento obligatorio nacional para todos los actores del SNS y entidades públicas, privadas, comunitarias o académicas vinculadas."
    , funcionesAsociadas := ["ActorSNS", "sujetoObligadoLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .estandar_abierto
        { unidadId := "art-3"
        , conceptoIndeterminado := "Catorce principios rectores: acceso universal, integralidad, equidad, interés superior NNA, bioética, humanización, interculturalidad y sostenibilidad"
        , motivoAbstencion := "Los principios constitucionales y bioéticos actúan como mandatos de optimización cualitativos cuya ponderación es casuística."
        , autoridadInterprete := "Autoridad Sanitaria Nacional, jueces constitucionales y comités de bioética"
        }
    , resumen := "Catálogo de 14 principios rectores de aplicación de la Ley (incluyendo confidencialidad de datos sensibles y evidencia científica)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Dieciséis definiciones legales, con reglas exactas de persona sustituta directa (4.º consanguinidad, 2.º afinidad, máx. 1 sustituto), cuidadora y registro condicional."
    , funcionesAsociadas := ["DefinicionOncologicaArt4", "VinculoFamiliarArt4", "maxGradoConsanguinidadSustitutoArt4", "maxGradoAfinidadSustitutoArt4", "maxSustitutosPorPacienteArt4", "esPersonaSustitutaDirectaArt4", "asignacionSustitutoValidaArt4", "esPersonaCuidadoraArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Derechos de pacientes: consentimiento informado/revocable y estabilidad laboral reforzada (derrotable solo por causal legal justificada ajena a la enfermedad)."
    , funcionesAsociadas := ["MotivoTerminacionLaboralArt5", "terminacionLaboralValidaArt5", "procedeConsentimientoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Derecho al olvido oncológico tras 5 años sin recaída (3 años si diagnóstico < 18 años) en contratos, seguros privados y servicios financieros."
    , funcionesAsociadas := ["AlcanceOlvidoArt6", "plazoOlvidoGeneralAniosArt6", "plazoOlvidoJuvenilAniosArt6", "edadLimiteDiagnosticoJuvenilArt6", "plazoMinimoOlvidoArt6", "tieneDerechoOlvidoOncologicoArt6", "clausulaContratoValidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .estandar_abierto
        { unidadId := "art-7"
        , conceptoIndeterminado := "Especial atención a grupos vulnerables y zonas rurales mediante campañas móviles para los tipos de cáncer más frecuentes"
        , motivoAbstencion := "La focalización territorial y priorización epidemiológica de campañas depende de planificación operativa de la Autoridad Sanitaria Nacional."
        , autoridadInterprete := "Autoridad Sanitaria Nacional"
        }
    , resumen := "Derecho a promoción, prevención, tamizaje móvil y diagnóstico oportuno con prioridad rural y de grupos vulnerables."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Doce obligaciones operativas de entidades del SNS (guías, auditorías internas, notificación de eventos) junto a estándares de calidad."
    , funcionesAsociadas := ["CumplimientoEntidadSNSArt8", "cumpleObligacionesMinimasSNSArt8", "fronteraArt8EstandaresCalidad"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Sujetos de atención prioritaria: grupos vulnerables y NNA con atención integral, especializada y focalizada por grupo etario."
    , funcionesAsociadas := ["GrupoPrioritarioArt9", "esAtencionPrioritariaArt9", "requiereAtencionPediatricaEspecializadaArt9"] }
  , { unidadId := "art-10"
    , categoria := .estandar_abierto
        { unidadId := "art-10"
        , conceptoIndeterminado := "Reconocimiento del cáncer como prioridad nacional y modelo intersectorial de atención integral"
        , motivoAbstencion := "Mandato programático de política pública intersectorial sin umbral cuantitativo autónomo."
        , autoridadInterprete := "Autoridad Sanitaria Nacional bajo el Plan Nacional del Cáncer"
        }
    , resumen := "Declaratoria del cáncer como prioridad nacional y modelo intersectorial bajo rectoría de la Autoridad Sanitaria Nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Provisión estatal gratuita de medicamentos/tecnologías que cuenten con seguridad, eficacia, calidad, trazabilidad y evidencia con seguimiento mínimo de 3 años."
    , funcionesAsociadas := ["TecnologiaSanitariaArt11", "seguimientoMinimoEvidenciaAniosArt11", "cumpleRequisitoProvisionGratuitaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Registro Dinámico de Medicamentos Oncológicos (REMO): revisión semestral, carencia de 2 años en conflictos de interés del comité y efecto vinculante al CNMB."
    , funcionesAsociadas := ["periodicidadRevisionREMO_MesesArt12", "carenciaConflictoREMO_AniosArt12", "integranteComiteREMOElegibleArt12", "inclusionREMOEsVinculanteArt12", "revisionREMOEnPlazoArt12"] }
  , { unidadId := "art-13"
    , categoria := .estandar_abierto
        { unidadId := "art-13"
        , conceptoIndeterminado := "Protocolos clínicos y administrativos orientados a prevenir la interrupción, fragmentación o abandono del tratamiento"
        , motivoAbstencion := "El diseño de protocolos de adherencia terapéutica corresponde a normativa clínica secundaria por patología."
        , autoridadInterprete := "Autoridad Sanitaria Nacional"
        }
    , resumen := "Adopción de protocolos para prevenir interrupción o abandono terapéutico y priorizar la adherencia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Competencia exclusiva de la ASN para elaborar y aprobar el Plan Nacional del Cáncer y suscribir convenios bajo interoperabilidad."
    , funcionesAsociadas := ["autoridadCompetentePlanArt14", "convenioPlanNacionalValidoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Contenido mínimo obligatorio del Plan Nacional del Cáncer (formación, familias, NNA, guías, datos) más parámetros técnicos."
    , funcionesAsociadas := ["ContenidoPlanNacionalArt15", "planNacionalCumpleContenidoMinimoArt15", "fronteraArt15CalidadPlan"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Vigencia de 5 años del Plan Nacional, revisión a la mitad (30 meses), publicación web tras el primer año (12 meses) y renovación automática."
    , funcionesAsociadas := ["vigenciaPlanNacionalAniosArt16", "mesRevisionMedioTerminoPlanArt16", "mesInicioPublicacionAvancesPlanArt16", "planNacionalVigenteAniosArt16", "requiereRevisionMedioTerminoArt16", "debePublicarAvancesWebArt16", "requiereNuevoPlanArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Estructura en 4 niveles de atención, cuidados paliativos en todos los niveles y evaluación anual de metas de detección temprana."
    , funcionesAsociadas := ["NivelAtencionSNS", "periodicidadEvaluacionDeteccionMesesArt17", "cuidadosPaliativosPermitidosArt17", "evaluacionDeteccionEnPlazoArt17", "fronteraArt17DistribucionEquitativa"] }
  , { unidadId := "art-18"
    , categoria := .estandar_abierto
        { unidadId := "art-18"
        , conceptoIndeterminado := "Enfoque de costo-eficiencia que reduzca hospitalizaciones evitables sin afectar calidad ni derechos"
        , motivoAbstencion := "El balance económico-clínico de costo-eficiencia requiere evaluación sanitaria continua caso por caso."
        , autoridadInterprete := "Autoridad Sanitaria Nacional"
        }
    , resumen := "Planificación con enfoque de costo-eficiencia sin menoscabo de la calidad ni de los derechos del paciente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19"
    , categoria := .regla_mixta
    , resumen := "Programas educativos oncológicos permanentes (5 componentes obligatorios incluyendo DECE/bienestar estudiantil) con estándar intercultural."
    , funcionesAsociadas := ["ProgramaEducativoOncologicoArt19", "programaEducativoCumpleArt19", "fronteraArt19PertinenciaEducativa"] }
  , { unidadId := "art-20"
    , categoria := .estandar_abierto
        { unidadId := "art-20"
        , conceptoIndeterminado := "Estrategias territoriales e interculturales para cánceres prevenibles y de mayor morbilidad"
        , motivoAbstencion := "La priorización de cánceres prevenibles y despliegue de brigadas móviles depende del perfil epidemiológico vigente."
        , autoridadInterprete := "Autoridad Sanitaria Nacional"
        }
    , resumen := "Acciones de prevención, vacunación, tamizajes móviles con enfoque territorial e intercultural y análisis de riesgo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Creación y elegibilidad del Programa Nacional de Trasplante de Progenitores Hematopoyéticos (TPH) sujeto a normativa de trasplantes."
    , funcionesAsociadas := ["CondicionClinicaTPHArt21", "elegibleProgramaTPHArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_mixta
    , resumen := "Competencia del ente rector de inclusión económica y social en coordinación con ASN para medidas por doble vulnerabilidad."
    , funcionesAsociadas := ["aplicaProteccionDobleVulnerabilidadArt22", "fronteraArt22DobleVulnerabilidad"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Garantías integrales para NNA con cáncer y publicación semestral obligatoria (cada 6 meses) de indicadores de impacto en el portal ASN."
    , funcionesAsociadas := ["periodicidadIndicadoresNNA_MesesArt23", "publicacionIndicadoresNNAAtiempoArt23"] }
  , { unidadId := "art-24"
    , categoria := .estandar_abierto
        { unidadId := "art-24"
        , conceptoIndeterminado := "Estrategias intersectoriales para entornos saludables y reducción de factores ambientales asociados al riesgo oncológico en NNA"
        , motivoAbstencion := "Mandato programático intersectorial salud-ambiente sin umbrales técnicos fijados en la Ley."
        , autoridadInterprete := "Autoridad Sanitaria Nacional y ente rector en materia ambiental"
        }
    , resumen := "Estrategias ambientales intersectoriales para prevención del cáncer en NNA."
    , funcionesAsociadas := [] }
  , { unidadId := "art-25"
    , categoria := .regla_mixta
    , resumen := "Seis prestaciones mínimas obligatorias en servicios pediátricos oncológicos RPIS, con estándar abierto sobre autonomía progresiva."
    , funcionesAsociadas := ["ServicioPediatricoArt25", "servicioPediatricoCumpleMinimosArt25", "fronteraArt25AutonomiaProgresiva"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Inclusión obligatoria de atención psicológica o psiquiátrica en el tratamiento oncológico de NNA."
    , funcionesAsociadas := ["incluyeAtencionSaludMentalPediatricoArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Diferenciación obligatoria de capacidades pediátricas entre primer nivel (tamizaje/remisión inmediata) y niveles superiores (equipos/protocolos)."
    , funcionesAsociadas := ["cumpleCapacidadPediatricaPorNivelArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 15 días hábiles desde sospecha clínica hasta confirmación diagnóstica en NNA, acceso preferente y reporte al RNT."
    , funcionesAsociadas := ["plazoDiagnosticoNNA_DiasHabilesArt28", "diagnosticoNNAEnPlazoArt28", "establecimientoCumpleGuiasNNAArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_derrotable
    , resumen := "Consentimiento informado de padres/tutores y asentimiento del menor según su edad y madurez en tratamiento e investigación."
    , funcionesAsociadas := ["consentimientoPediatricoValidoArt29", "fronteraArt29MadurezAsentimiento"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Cuatro garantías obligatorias de los protocolos de transición de atención pediátrica adolescente hacia atención de adultos."
    , funcionesAsociadas := ["ProtocoloTransicionArt30", "protocoloTransicionValidoArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Incorporación obligatoria de medicamentos oncológicos pediátricos en el CNMB con autorización y trazabilidad."
    , funcionesAsociadas := ["medicamentoPediatricoAutorizadoArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_derrotable
    , resumen := "Estabilidad laboral reforzada, licencias remuneradas y teletrabajo (derrotable si la naturaleza de funciones no lo permite) para cuidadores de NNA."
    , funcionesAsociadas := ["proteccionCuidadorNNAArt32", "procedeTeletrabajoCuidadorNNAArt32"] }
  , { unidadId := "art-33"
    , categoria := .estandar_abierto
        { unidadId := "art-33"
        , conceptoIndeterminado := "Fomento de inclusión curricular en educación superior y creación facultativa de posgrados y programas de investigación"
        , motivoAbstencion := "Competencia facultativa y promocional de autonomía universitaria sin obligación determinista."
        , autoridadInterprete := "Entes rectores de educación superior y aseguramiento de la calidad en coordinación con la ASN"
        }
    , resumen := "Fomento de contenidos oncológicos en mallas de pregrado/posgrado e investigación en instituciones de educación superior."
    , funcionesAsociadas := [] }
  , { unidadId := "art-34"
    , categoria := .regla_mixta
    , resumen := "Competencia ASN para formación continua RPIS y competencia conjunta ASN-Trabajo para perfiles profesionales según perfil epidemiológico."
    , funcionesAsociadas := ["autoridadPerfilesProfesionalesArt34", "fronteraArt34PerfilEpidemiologico"] }
  , { unidadId := "art-35"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de investigación en NNA salvo cumplimiento acumulativo de bioética, consentimiento/asentimiento, beneficio directo y comité acreditado."
    , funcionesAsociadas := ["SolicitudEnsayoNNAArt35", "ensayoClinicoNNAAutorizableArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Calificación como dato sensible y exigencia de consentimiento expreso, específico y revocable para ensayos clínicos y datos."
    , funcionesAsociadas := ["participacionInvestigacionValidaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Potestad normativa técnica obligatoria de la ASN sobre entidades públicas y privadas vinculadas al tratamiento integral del cáncer."
    , funcionesAsociadas := ["normativaTecnicaObligatoriaArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Conformación de la Red Nacional Especializada por establecimientos RPIS y Red Privada autorizados y clasificados por complejidad."
    , funcionesAsociadas := ["establecimientoAdmisibleEnRedArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Articulación de la Red con unidades obligatorias de detección precoz, cartera mínima por patología y guías de referencia."
    , funcionesAsociadas := ["unidadRedCumpleEstructuraArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_mixta
    , resumen := "Prohibición absoluta de retrasar pagos por auditorías o paralizar tratamientos por mora, junto al estándar abierto de plazo razonable."
    , funcionesAsociadas := ["auditoriaJustificaRetrasoPagoArt40", "puedeParalizarTratamientoPorMoraArt40", "fronteraArt40PlazoRazonable"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Registro Nacional de Cáncer articulado con SOLCA, 5 módulos obligatorios de datos anonimizados/seudonimizados y actualización web mensual."
    , funcionesAsociadas := ["RegistroNacionalCancerArt41", "periodicidadActualizacionWebRegistroMesesArt41", "registroNacionalCumpleModulosArt41", "actualizacionRegistroEnPlazoArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Registro Oncopediátrico de NNA con seguimiento obligatorio por 5 años de morbimortalidad postratamiento y post-TPH."
    , funcionesAsociadas := ["seguimientoOncopediatricoAniosArt42", "requiereSeguimientoOncopediatricoArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Obligación de reporte semestral (cada 6 meses) al Registro Nacional de Cáncer para 6 categorías de entidades públicas y privadas."
    , funcionesAsociadas := ["EntidadNotificadoraArt43", "periodicidadReporteRegistroMesesArt43", "entidadObligadaReportarArt43", "reporteRegistroEnPlazoArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Creación del Comité Nacional de Atención al Cáncer como órgano asesor, consultivo y de coordinación adscrito al ente rector."
    , funcionesAsociadas := ["naturalezaComiteNacionalArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Integración de 11 miembros del Comité (ASN presidente + 10 entidades/representantes) con voz, voto y voto dirimente presidencial."
    , funcionesAsociadas := ["IntegranteComiteArt45", "resolverVotacionComiteArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Catorce atribuciones del Comité Nacional incluyendo informe anual de gestión (cada 12 meses) a ASN y Asamblea Nacional."
    , funcionesAsociadas := ["periodicidadInformeComiteMesesArt46", "informeAnualComiteEnPlazoArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_derrotable
    , resumen := "Facultad reglada de crear Subcomités Técnicos condicionada a motivación en evidencia epidemiológica y proliferación grave."
    , funcionesAsociadas := ["procedeCreacionSubcomiteArt47", "fronteraArt47ProliferacionGrave"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Creación obligatoria del Subcomité Técnico para la atención integral del cáncer en niñas, niños y adolescentes."
    , funcionesAsociadas := ["subcomitePediatricoObligatorioArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Exigencia de permiso de funcionamiento emitido por la entidad de control de calidad y seguridad para establecimientos oncológicos."
    , funcionesAsociadas := ["establecimientoHabilitadoArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_derrotable
    , resumen := "Autorización de terapias avanzadas (celular, génica, inmunoterapia, tisular, precisión) condicionada a calidad, seguridad, evidencia y bioética."
    , funcionesAsociadas := ["TipoTerapiaAvanzadaArt50", "terapiaAvanzadaAutorizableArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_derrotable
    , resumen := "Registro sanitario condicional: patologías graves/sin alternativa, vigencia 12 meses, 1 reinscripción (máx. 24 meses) solicitada >= 3 meses antes."
    , funcionesAsociadas := ["CriterioCancerCondicionalArt51", "vigenciaInicialRegCondicionalMesesArt51", "maxReinscripcionesRegCondicionalArt51", "antelacionMinimaReinscripcionMesesArt51", "elegibleRegistroCondicionalArt51", "reinscripcionEnPlazoArt51", "vigenciaTotalMaximaRegCondicionalMesesArt51", "comercializacionPermitidaArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_derrotable
    , resumen := "Autorización y supervisión de biobancos oncológicos sujeta a protección de datos, consentimiento específico, gobernanza, interoperabilidad y prioridad NNA."
    , funcionesAsociadas := ["SolicitudBiobancoArt52", "biobancoAutorizableArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Competencia de inspección, control, farmacovigilancia, tecnovigilancia y vigilancia activa de eventos adversos."
    , funcionesAsociadas := ["competenciaVigilanciaSanitariaArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Ocho obligaciones exigibles a establecimientos públicos y privados (guías, plazos, consentimiento, calidad, paliativos, RNC, datos, no discriminación)."
    , funcionesAsociadas := ["ObligacionesEstablecimientoArt54", "establecimientoCumpleObligacionesArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Remisión sancionatoria a la Ley Orgánica de Salud y normativa de entidades adscritas de control y vigilancia sanitaria."
    , funcionesAsociadas := ["regimenSancionIncumplimientoArt55"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Obligatoriedad general de cumplimiento y ejecución de la Ley para todas las entidades del Sistema Nacional de Salud."
    , funcionesAsociadas := ["entidadSNSVinculadaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_derrotable
    , resumen := "Financiamiento por contribución del 0,5 % (50 bps) a operaciones de crédito (DG 14.ª COMF), excluyendo participación directa de SOLCA."
    , funcionesAsociadas := ["tasaContribucionCreditoBpsDG2", "calculoContribucionCreditoCentavosDG2", "recursosSujetosALeyCancerDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .estandar_abierto
        { unidadId := "disposicion-general-tercera"
        , conceptoIndeterminado := "Políticas públicas con indicadores de seguimiento y control para uso eficiente de recursos de contribución especial"
        , motivoAbstencion := "El diseño de métricas presupuestarias de eficiencia corresponde a normativa secundaria de la Autoridad Sanitaria Nacional."
        , autoridadInterprete := "Autoridad Sanitaria Nacional"
        }
    , resumen := "Mandato de emitir políticas e indicadores para garantizar uso eficiente de la contribución especial al crédito."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Obligación de publicar anualmente (cada 12 meses) en el sitio web oficial el informe público de ejecución de recursos."
    , funcionesAsociadas := ["periodicidadInformeEjecucionMesesDG4", "informeEjecucionAnualEnPlazoDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento de autonomía administrativa, operativa, científica y financiera de SOLCA y su participación en la DG 14.ª COMF."
    , funcionesAsociadas := ["solcaMantieneAutonomiaYFondosDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Carácter público de los fondos, sujeción a auditoría/control y deber de reporte veraz y verificable de toda institución receptora."
    , funcionesAsociadas := ["institucionReceptoraCumpleControlDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Sujeción obligatoria de todo manejo de datos personales o muestras biológicas a la Ley de Protección de Datos Personales."
    , funcionesAsociadas := ["tratamientoDatosOMuestrasValidoDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .estandar_abierto
        { unidadId := "disposicion-general-octava"
        , conceptoIndeterminado := "Implementación progresiva de modelos innovadores previa valoración de impacto clínico, social y económico"
        , motivoAbstencion := "La adopción gradual de rutas clínicas innovadoras depende de evaluación técnica de impacto y sostenibilidad."
        , autoridadInterprete := "Autoridad Sanitaria Nacional"
        }
    , resumen := "Fomento progresivo de rutas clínicas integradas y modelos innovadores previa evaluación de impacto."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .regla_determinista
    , resumen := "Mandato de incorporar en el Reglamento las medidas de prevención, diagnóstico, tratamiento y monitoreo del cáncer cérvico uterino."
    , funcionesAsociadas := ["reglamentoIncluyeCervicoUterinoDG9"] }
  , { unidadId := "disposicion-general-decima"
    , categoria := .regla_determinista
    , resumen := "Fortalecimiento de farmacovigilancia activa y publicación anual (cada 12 meses) de reportes de seguridad y efectividad."
    , funcionesAsociadas := ["periodicidadReporteSeguridadMesesDG10", "reporteFarmacovigilanciaEnPlazoDG10"] }
  , { unidadId := "disposicion-general-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Control y trazabilidad interinstitucional obligatoria de agroquímicos con compuestos cancerígenos o mutagénicos."
    , funcionesAsociadas := ["requiereTrazabilidadAgroquimicoDG11"] }
  , { unidadId := "disposicion-general-decima-segunda"
    , categoria := .regla_derrotable
    , resumen := "Exigencia progresiva de certificado médico escolar al ingreso y cada 2 periodos escolares, con gratuidad y no discriminación."
    , funcionesAsociadas := ["periodicidadCertificadoEscolarPeriodosDG12", "requiereCertificadoMedicoEscolarDG12"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días desde la publicación en el Registro Oficial para que el Presidente expida el Reglamento."
    , funcionesAsociadas := ["plazoReglamentoDT1", "reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días desde la publicación del Reglamento para que la ASN elabore y ejecute el Plan Nacional del Cáncer."
    , funcionesAsociadas := ["plazoPlanNacionalDT2", "planNacionalEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_derrotable
    , resumen := "Ultraactividad del Reglamento a la Ley para la Prevención y Control del Cáncer Cérvico Uterino hasta publicarse el nuevo Reglamento."
    , funcionesAsociadas := ["reglamentoCervicoUterinoVigenteDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde el R.O. para que reguladores financieros y de seguros emitan normativa de derecho al olvido oncológico."
    , funcionesAsociadas := ["plazoNormativaOlvidoDT4", "normativaOlvidoFinancieroEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde el R.O. para que el ente rector laboral emita normativa de estabilidad laboral reforzada."
    , funcionesAsociadas := ["plazoNormativaLaboralDT5", "normativaLaboralEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días desde el R.O. para normativa secundaria de certificado médico escolar cada 2 periodos escolares."
    , funcionesAsociadas := ["plazoNormativaEducativaDT6", "normativaEducativaEnPlazoDT6"] }
  , { unidadId := "disposicion-reformatoria-unica"
    , categoria := .regla_derrotable
    , resumen := "Reforma al Art. 20 CNA: prohíbe experimentos peligrosos y permite ensayos clínicos en NNA desde el nacimiento conforme normativa y ética."
    , funcionesAsociadas := ["experimentoNNAValidoReformatoria"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de la Ley para la Prevención y Control del Cáncer Cérvico Uterino (R.O.S. 687 de 20-11-2024)."
    , funcionesAsociadas := ["NormaPreviaDerogatoria", "normaPreviaVigenteTrasDerogatorias"] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa del Acuerdo Ministerial No. 00002180 (R.O. 827 de 09-11-2012)."
    , funcionesAsociadas := ["NormaPreviaDerogatoria", "normaPreviaVigenteTrasDerogatorias"] }
  , { unidadId := "disposicion-derogatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria orgánica de toda norma de igual o inferior jerarquía (peldaño <= leyOrgánica) contraria a esta Ley."
    , funcionesAsociadas := ["NormaPreviaDerogatoria", "normaPreviaVigenteTrasDerogatorias"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (R.O. 236, Séptimo Suplemento, 04-03-2026)."
    , funcionesAsociadas := ["fechaVigenciaLeyCancerDFU", "leyCancerVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos (thm_*)
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_olvido_juvenil_acotado_art6 :
    ∀ (edad : Anios),
      (plazoMinimoOlvidoArt6 edad).valor ≤ plazoOlvidoGeneralAniosArt6.valor ∧
      (edad.valor < 18 → (plazoMinimoOlvidoArt6 edad).valor = 3) := by
  intro edad
  unfold plazoMinimoOlvidoArt6 plazoOlvidoGeneralAniosArt6 plazoOlvidoJuvenilAniosArt6 edadLimiteDiagnosticoJuvenilArt6
  dsimp only
  split
  · dsimp; constructor <;> omega
  · dsimp; constructor
    · omega
    · intro hLt; omega

theorem thm_olvido_imposible_con_recaida_art6 :
    ∀ (edad anios : Anios) (rec : Bool) (alc : AlcanceOlvidoArt6),
      tieneDerechoOlvidoOncologicoArt6 edad anios rec false alc = false := by
  intro edad anios rec alc
  unfold tieneDerechoOlvidoOncologicoArt6
  simp

theorem thm_sustituto_unico_y_grados_art4 :
    ∀ (g n : Nat) (incap : Bool),
      (asignacionSustitutoValidaArt4 n = true → n ≤ 1) ∧
      (esPersonaSustitutaDirectaArt4 (.consanguinidad g) incap = true → g ≤ 4 ∧ incap = true) := by
  intro g n incap
  constructor
  · intro h
    unfold asignacionSustitutoValidaArt4 maxSustitutosPorPacienteArt4 at h
    simp only [decide_eq_true_eq] at h
    exact h
  · intro h
    unfold esPersonaSustitutaDirectaArt4 maxGradoConsanguinidadSustitutoArt4 at h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    exact ⟨h.2.2, h.1⟩

/-- Anomalía normativa formalizada (Art. 11 vs Art. 51): la provisión pública gratuita del Art. 11
    exige seguimiento mínimo de 3 años, bloqueando medicamentos con registro sanitario condicional
    del Art. 51 cuya vigencia máxima total es de 24 meses (2 años) con evidencia preliminar. -/
theorem thm_tension_art11_vs_art51_registro_condicional :
    ∀ (t : TecnologiaSanitariaArt11),
      t.aniosSeguimientoEvidencia.valor * 12 ≤ vigenciaTotalMaximaRegCondicionalMesesArt51.valor →
      cumpleRequisitoProvisionGratuitaArt11 t = false := by
  intro t hMeses
  unfold cumpleRequisitoProvisionGratuitaArt11 seguimientoMinimoEvidenciaAniosArt11
  unfold vigenciaTotalMaximaRegCondicionalMesesArt51 vigenciaInicialRegCondicionalMesesArt51 maxReinscripcionesRegCondicionalArt51 at hMeses
  dsimp at hMeses
  have hFalse : decide (3 ≤ t.aniosSeguimientoEvidencia.valor) = false :=
    decide_eq_false (by omega)
  dsimp
  rw [hFalse]
  simp

/-- Anomalía normativa formalizada (Art. 41 vs Art. 43): la actualización web mensual del Registro
    Nacional de Cáncer (1 mes) excede la cadencia de reporte obligatorio semestral (6 meses). -/
theorem thm_tension_art41_vs_art43_cadencia_registro :
    ∀ (m : Meses),
      actualizacionRegistroEnPlazoArt41 m = true →
      m.valor < periodicidadReporteRegistroMesesArt43.valor := by
  intro m h
  unfold actualizacionRegistroEnPlazoArt41 periodicidadActualizacionWebRegistroMesesArt41 at h
  unfold periodicidadReporteRegistroMesesArt43
  simp only [decide_eq_true_eq] at h
  dsimp at h ⊢
  omega

theorem thm_mora_pago_nunca_paraliza_tratamiento_art40 :
    ∀ (enMora auditoria : Bool),
      puedeParalizarTratamientoPorMoraArt40 enMora auditoria = false ∧
      auditoriaJustificaRetrasoPagoArt40 auditoria = false := by
  intro enMora auditoria
  exact ⟨rfl, rfl⟩

theorem thm_ensayo_nna_requiere_beneficio_y_etica_art35 :
    ∀ (s : SolicitudEnsayoNNAArt35),
      ensayoClinicoNNAAutorizableArt35 s = true →
      s.consentimientoRepresentantes = true ∧
      s.asentimientoMenor = true ∧
      s.beneficioDirectoParticipanteOGrupo = true ∧
      s.aprobadoComiteEticaAcreditado = true := by
  intro s h
  unfold ensayoClinicoNNAAutorizableArt35 at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1.1.2, h.1.1.2, h.1.2, h.2⟩

theorem thm_reinscripcion_condicional_art51_acotada :
    ∀ (meses : Meses) (prev : Nat),
      reinscripcionEnPlazoArt51 meses prev = true →
      meses.valor ≥ 3 ∧ prev = 0 := by
  intro meses prev h
  unfold reinscripcionEnPlazoArt51 maxReinscripcionesRegCondicionalArt51 antelacionMinimaReinscripcionMesesArt51 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

theorem thm_solca_excluido_contribucion_05_dg2 :
    ∀ (m1 m2 : CentavosUSD),
      recursosSujetosALeyCancerDG2 m1 true = false ∧
      (m1.valor ≤ m2.valor →
        (calculoContribucionCreditoCentavosDG2 m1).valor ≤
        (calculoContribucionCreditoCentavosDG2 m2).valor) := by
  intro m1 m2
  constructor
  · rfl
  · intro h
    unfold calculoContribucionCreditoCentavosDG2
    exact aplicarPuntosBase_monotono m1.valor m2.valor tasaContribucionCreditoBpsDG2 h

/-- Tensión formalizada (DR1 vs DT3): la Ley de Cáncer Cérvico Uterino de 2024 queda derogada
    de inmediato con la vigencia de la Ley, pero su Reglamento sobrevive ultraactivamente
    hasta que se publique el nuevo Reglamento. -/
theorem thm_ultraactividad_dt3_frente_derogatoria_dr1 :
    ∀ (nuevoReglamentoPublicado : Bool),
      normaPreviaVigenteTrasDerogatorias .leyCancerCervicoUterino2024 true = false ∧
      reglamentoCervicoUterinoVigenteDT3 nuevoReglamentoPublicado = !nuevoReglamentoPublicado := by
  intro b
  exact ⟨rfl, rfl⟩

theorem thm_plazo_acumulado_plan_nacional_dt1_dt2 :
    ∀ (dReg dPlan : Dias),
      reglamentoEnPlazoDT1 dReg = true →
      planNacionalEnPlazoDT2 dPlan = true →
      dReg.valor + dPlan.valor ≤ 360 := by
  intro dReg dPlan h1 h2
  unfold reglamentoEnPlazoDT1 plazoReglamentoDT1 at h1
  unfold planNacionalEnPlazoDT2 plazoPlanNacionalDT2 at h2
  simp only [decide_eq_true_eq] at h1 h2
  omega

theorem thm_derogatoria_organica_no_deroga_constitucion_dr3 :
    ∀ (contrapuesta : Bool),
      normaPreviaVigenteTrasDerogatorias (.otraNorma .constitucion contrapuesta) true = true := by
  intro contrapuesta
  cases contrapuesta <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 y Art. 4 (consanguinidad 3/4/5, afinidad 1/2/3, sustituto máx. 1/2)
    sujetoObligadoLeyArt2 true .entidadPrivada true = true ∧
    sujetoObligadoLeyArt2 true .entidadPrivada false = false ∧
    esPersonaSustitutaDirectaArt4 (.consanguinidad 3) true = true ∧
    esPersonaSustitutaDirectaArt4 (.consanguinidad 4) true = true ∧
    esPersonaSustitutaDirectaArt4 (.consanguinidad 5) true = false ∧
    esPersonaSustitutaDirectaArt4 (.afinidad 1) true = true ∧
    esPersonaSustitutaDirectaArt4 (.afinidad 2) true = true ∧
    esPersonaSustitutaDirectaArt4 (.afinidad 3) true = false ∧
    asignacionSustitutoValidaArt4 1 = true ∧
    asignacionSustitutoValidaArt4 2 = false ∧
    esPersonaCuidadoraArt4 .hijoMayorEdad true = true ∧
    -- Art. 5 y Art. 6 (olvido oncológico 4/5/6 años, 2/3/4 años, edad 17/18/19)
    terminacionLaboralValidaArt5 true false .relacionadoConEnfermedad = false ∧
    procedeConsentimientoArt5 false false = false ∧
    plazoMinimoOlvidoArt6 ⟨17⟩ = ⟨3⟩ ∧
    plazoMinimoOlvidoArt6 ⟨18⟩ = ⟨5⟩ ∧
    plazoMinimoOlvidoArt6 ⟨19⟩ = ⟨5⟩ ∧
    tieneDerechoOlvidoOncologicoArt6 ⟨25⟩ ⟨4⟩ true true .negocioJuridicoGeneral = false ∧
    tieneDerechoOlvidoOncologicoArt6 ⟨25⟩ ⟨5⟩ true true .negocioJuridicoGeneral = true ∧
    tieneDerechoOlvidoOncologicoArt6 ⟨25⟩ ⟨6⟩ true true .negocioJuridicoGeneral = true ∧
    tieneDerechoOlvidoOncologicoArt6 ⟨17⟩ ⟨2⟩ true true .seguroVidaHipotecaFinanciero = false ∧
    tieneDerechoOlvidoOncologicoArt6 ⟨17⟩ ⟨3⟩ true true .seguroVidaHipotecaFinanciero = true ∧
    tieneDerechoOlvidoOncologicoArt6 ⟨17⟩ ⟨4⟩ true true .seguroVidaHipotecaFinanciero = true ∧
    clausulaContratoValidaArt6 true true = false ∧
    -- Art. 8, Art. 9, Art. 11 (seguimiento 2/3/4 años), Art. 12 (REMO 5/6/7 meses, conflicto 1/2/3 años)
    cumpleObligacionesMinimasSNSArt8 ⟨true, true, true, true, true⟩ = true ∧
    esAtencionPrioritariaArt9 .ninaNinoAdolescente = true ∧
    requiereAtencionPediatricaEspecializadaArt9 .adultoNoVulnerable = false ∧
    cumpleRequisitoProvisionGratuitaArt11 ⟨true, true, true, ⟨2⟩, true⟩ = false ∧
    cumpleRequisitoProvisionGratuitaArt11 ⟨true, true, true, ⟨3⟩, true⟩ = true ∧
    cumpleRequisitoProvisionGratuitaArt11 ⟨true, true, true, ⟨4⟩, true⟩ = true ∧
    revisionREMOEnPlazoArt12 ⟨5⟩ = true ∧
    revisionREMOEnPlazoArt12 ⟨6⟩ = true ∧
    revisionREMOEnPlazoArt12 ⟨7⟩ = false ∧
    integranteComiteREMOElegibleArt12 true true ⟨1⟩ = false ∧
    integranteComiteREMOElegibleArt12 true true ⟨2⟩ = false ∧
    integranteComiteREMOElegibleArt12 true true ⟨3⟩ = true ∧
    inclusionREMOEsVinculanteArt12 true = true := by
  decide

example :
    -- Art. 14, 15, 16 (vigencia 4/5/6 años, revisión 29/30/31 meses, publicación 11/12/13 meses)
    autoridadCompetentePlanArt14 = .autoridadSanitariaNacional ∧
    convenioPlanNacionalValidoArt14 true true true = true ∧
    planNacionalCumpleContenidoMinimoArt15 ⟨true, true, true, true, true, true⟩ = true ∧
    planNacionalVigenteAniosArt16 ⟨4⟩ = true ∧
    planNacionalVigenteAniosArt16 ⟨5⟩ = true ∧
    planNacionalVigenteAniosArt16 ⟨6⟩ = false ∧
    requiereRevisionMedioTerminoArt16 ⟨29⟩ = false ∧
    requiereRevisionMedioTerminoArt16 ⟨30⟩ = true ∧
    requiereRevisionMedioTerminoArt16 ⟨31⟩ = true ∧
    debePublicarAvancesWebArt16 ⟨11⟩ = false ∧
    debePublicarAvancesWebArt16 ⟨12⟩ = true ∧
    debePublicarAvancesWebArt16 ⟨13⟩ = true ∧
    requiereNuevoPlanArt16 ⟨6⟩ = true ∧
    -- Art. 17 (11/12/13 meses), 19, 21, 22, 23 (5/6/7 meses), 25, 26, 27
    cuidadosPaliativosPermitidosArt17 .primerNivel = true ∧
    evaluacionDeteccionEnPlazoArt17 ⟨11⟩ = true ∧
    evaluacionDeteccionEnPlazoArt17 ⟨12⟩ = true ∧
    evaluacionDeteccionEnPlazoArt17 ⟨13⟩ = false ∧
    programaEducativoCumpleArt19 ⟨true, true, true, true, true⟩ = true ∧
    elegibleProgramaTPHArt21 .oncoHematologica true = true ∧
    aplicaProteccionDobleVulnerabilidadArt22 true true .enteRectorInclusionSocial = true ∧
    publicacionIndicadoresNNAAtiempoArt23 ⟨5⟩ = true ∧
    publicacionIndicadoresNNAAtiempoArt23 ⟨6⟩ = true ∧
    publicacionIndicadoresNNAAtiempoArt23 ⟨7⟩ = false ∧
    servicioPediatricoCumpleMinimosArt25 ⟨true, true, true, true, true, true⟩ = true ∧
    incluyeAtencionSaludMentalPediatricoArt26 true false = false ∧
    cumpleCapacidadPediatricaPorNivelArt27 .primerNivel true false = true ∧
    -- Art. 28 (14/15/16 días hábiles), 29, 30, 31, 32, 34, 35, 36, 37, 38, 39
    establecimientoCumpleGuiasNNAArt28 ⟨14⟩ true true = true ∧
    establecimientoCumpleGuiasNNAArt28 ⟨15⟩ true true = true ∧
    establecimientoCumpleGuiasNNAArt28 ⟨16⟩ true true = false ∧
    consentimientoPediatricoValidoArt29 true true false = false ∧
    protocoloTransicionValidoArt30 ⟨true, true, true, true⟩ = true ∧
    medicamentoPediatricoAutorizadoArt31 true true true = true ∧
    proteccionCuidadorNNAArt32 true true true = true ∧
    procedeTeletrabajoCuidadorNNAArt32 true false = false ∧
    autoridadPerfilesProfesionalesArt34 .enteRectorTrabajo = true ∧
    ensayoClinicoNNAAutorizableArt35 ⟨true, true, true, true, true⟩ = true ∧
    participacionInvestigacionValidaArt36 true true = true ∧
    normativaTecnicaObligatoriaArt37 true .entidadPrivada true = true ∧
    establecimientoAdmisibleEnRedArt38 true true true = true ∧
    unidadRedCumpleEstructuraArt39 true true true = true := by
  decide

example :
    -- Art. 41 (1/2 meses), 42 (4/5/6 años), 43 (5/6/7 meses), 44, 45, 46 (11/12/13 meses), 47-55
    registroNacionalCumpleModulosArt41 ⟨true, true, true, true, true, true⟩ = true ∧
    actualizacionRegistroEnPlazoArt41 ⟨1⟩ = true ∧
    actualizacionRegistroEnPlazoArt41 ⟨2⟩ = false ∧
    requiereSeguimientoOncopediatricoArt42 true ⟨4⟩ = true ∧
    requiereSeguimientoOncopediatricoArt42 true ⟨5⟩ = true ∧
    requiereSeguimientoOncopediatricoArt42 true ⟨6⟩ = false ∧
    entidadObligadaReportarArt43 .solca = true ∧
    reporteRegistroEnPlazoArt43 ⟨5⟩ = true ∧
    reporteRegistroEnPlazoArt43 ⟨6⟩ = true ∧
    reporteRegistroEnPlazoArt43 ⟨7⟩ = false ∧
    naturalezaComiteNacionalArt44 .comiteNacionalCancer = true ∧
    resolverVotacionComiteArt45 5 5 true = true ∧
    informeAnualComiteEnPlazoArt46 ⟨11⟩ = true ∧
    informeAnualComiteEnPlazoArt46 ⟨12⟩ = true ∧
    informeAnualComiteEnPlazoArt46 ⟨13⟩ = false ∧
    procedeCreacionSubcomiteArt47 true true true = true ∧
    subcomitePediatricoObligatorioArt48 true = true ∧
    establecimientoHabilitadoArt49 true true = true ∧
    terapiaAvanzadaAutorizableArt50 .terapiaGenica true = true ∧
    elegibleRegistroCondicionalArt51 .altoGrado true true true = true ∧
    reinscripcionEnPlazoArt51 ⟨2⟩ 0 = false ∧
    reinscripcionEnPlazoArt51 ⟨3⟩ 0 = true ∧
    reinscripcionEnPlazoArt51 ⟨4⟩ 0 = true ∧
    reinscripcionEnPlazoArt51 ⟨4⟩ 1 = false ∧
    comercializacionPermitidaArt51 ⟨23⟩ false = true ∧
    comercializacionPermitidaArt51 ⟨24⟩ false = true ∧
    comercializacionPermitidaArt51 ⟨25⟩ false = false ∧
    biobancoAutorizableArt52 ⟨true, true, true, true, true, true⟩ = true ∧
    competenciaVigilanciaSanitariaArt53 .entidadControlVigilanciaSanitaria = true ∧
    establecimientoCumpleObligacionesArt54 ⟨true, true, true, true, true, true, true, true⟩ = true ∧
    regimenSancionIncumplimientoArt55 true true = true := by
  decide

example :
    -- Disposiciones Generales (50 bps, 11/12/13 meses, 1/2/3 periodos), Transitorias (179/180/181 días),
    -- Reformatoria, Derogatorias y Disposición Final Única (2026-03-04)
    entidadSNSVinculadaDG1 true = true ∧
    calculoContribucionCreditoCentavosDG2 ⟨100000⟩ = ⟨500⟩ ∧
    recursosSujetosALeyCancerDG2 ⟨100000⟩ false = true ∧
    informeEjecucionAnualEnPlazoDG4 ⟨11⟩ = true ∧
    informeEjecucionAnualEnPlazoDG4 ⟨12⟩ = true ∧
    informeEjecucionAnualEnPlazoDG4 ⟨13⟩ = false ∧
    solcaMantieneAutonomiaYFondosDG5 true = true ∧
    institucionReceptoraCumpleControlDG6 true true = true ∧
    tratamientoDatosOMuestrasValidoDG7 true = true ∧
    reglamentoIncluyeCervicoUterinoDG9 true true true = true ∧
    reporteFarmacovigilanciaEnPlazoDG10 ⟨11⟩ = true ∧
    reporteFarmacovigilanciaEnPlazoDG10 ⟨12⟩ = true ∧
    reporteFarmacovigilanciaEnPlazoDG10 ⟨13⟩ = false ∧
    requiereTrazabilidadAgroquimicoDG11 true = true ∧
    requiereCertificadoMedicoEscolarDG12 false 1 = false ∧
    requiereCertificadoMedicoEscolarDG12 false 2 = true ∧
    requiereCertificadoMedicoEscolarDG12 false 3 = true ∧
    reglamentoEnPlazoDT1 ⟨179⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨180⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨181⟩ = false ∧
    planNacionalEnPlazoDT2 ⟨179⟩ = true ∧
    planNacionalEnPlazoDT2 ⟨180⟩ = true ∧
    planNacionalEnPlazoDT2 ⟨181⟩ = false ∧
    reglamentoCervicoUterinoVigenteDT3 false = true ∧
    normativaOlvidoFinancieroEnPlazoDT4 ⟨179⟩ = true ∧
    normativaOlvidoFinancieroEnPlazoDT4 ⟨180⟩ = true ∧
    normativaOlvidoFinancieroEnPlazoDT4 ⟨181⟩ = false ∧
    normativaLaboralEnPlazoDT5 ⟨179⟩ = true ∧
    normativaLaboralEnPlazoDT5 ⟨180⟩ = true ∧
    normativaLaboralEnPlazoDT5 ⟨181⟩ = false ∧
    normativaEducativaEnPlazoDT6 ⟨179⟩ = true ∧
    normativaEducativaEnPlazoDT6 ⟨180⟩ = true ∧
    normativaEducativaEnPlazoDT6 ⟨181⟩ = false ∧
    experimentoNNAValidoReformatoria false true = true ∧
    normaPreviaVigenteTrasDerogatorias .acuerdoMinisterial00002180De2012 true = false ∧
    leyCancerVigenteEnFechaDFU ⟨2026, 3, 3⟩ = false ∧
    leyCancerVigenteEnFechaDFU ⟨2026, 3, 4⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_AtencionIntegralDelCancer
