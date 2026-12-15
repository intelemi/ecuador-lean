import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COA.Bloque01

Formalización granular integral de las 121 unidades del Bloque01 del
**Código Orgánico Administrativo (COA)**
(`codigo-organico-administrativo`):
- Libro Preliminar (Normas Rectoras, principios, derechos, deberes y ámbitos de aplicación, Arts. 2–43)
- Libro I, Título I: Organización administrativa, personalidad jurídica, órganos colegiados
  (mínimo 3 miembros impar, quorum mitad y mayoría simple, convocatoria 1d, extraordinaria 3m,
  voto particular 3d), transferencia de competencias (aviso cambio titular 3d), conflicto de
  competencia (3d) y excusa/recusación (4to/2do grado, 1 año laboral, 5d/1d/3d) (Arts. 44–88)
- Libro I, Título II: Gobierno electrónico, acto administrativo, validez, motivación, eficacia,
  nulidad y convalidación, caducidad revocatoria 3 años, revisión de oficio 2 meses,
  aclaración/rectificación 3 días, simple administración, contratos, hechos y actos normativos (Arts. 89–133)
- Libro II, Título I (inicio): Procedencia, dirección, formularios, audiencias, razón de recepción
  e impulso procedimental (Arts. 134–139).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COA.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-administrativo"
def codigoPadre : String := "COA"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9"
  , "art-11", "art-13", "art-14", "art-15", "art-20", "art-23", "art-24", "art-25"
  , "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33"
  , "art-34", "art-35", "art-36", "art-39", "art-41", "art-42", "art-43", "art-44"
  , "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53"
  , "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61"
  , "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69"
  , "art-70", "art-71", "art-72", "art-73", "art-76", "art-77", "art-78", "art-79"
  , "art-80", "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87"
  , "art-88", "art-89", "art-90", "art-91", "art-92", "art-93", "art-94", "art-95"
  , "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103"
  , "art-104", "art-105", "art-106", "art-108", "art-109", "art-110", "art-111", "art-112"
  , "art-113", "art-114", "art-116", "art-117", "art-119", "art-120", "art-121", "art-122"
  , "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130"
  , "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138"
  , "art-139"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TipoServicioPublicoArt34 where
  | servicioPublicoPropio
  | servicioPublicoImpropio
  deriving DecidableEq, Repr, BEq

inductive MateriaAmbitoCOAArt42 where
  | relacionJuridicoAdministrativa
  | actividadJuridicaAdmin
  | basesComunesProcedimiento
  | procedimientoAdministrativo
  | impugnacionViaAdministrativa
  | responsabilidadExtracontractual
  | procedimientoSancionador
  | impugnacionDisciplinariaSubsidiaria
  | ejecucionCoactiva
  deriving DecidableEq, Repr, BEq

inductive TipoEnteSectorPublicoArt46 where
  | estadoRelacionInternacional
  | administracionCentral
  | personaJuridicaDerechoPublico
  | empresaPublica
  | divisionFuncionalCentral
  deriving DecidableEq, Repr, BEq

inductive DestinatarioDelegacionArt69 where
  | organoDependienteMismaAdmin
  | organoOtraAdminConCoordinacion
  | titularDependienteParaFirma
  | sujetoDerechoPrivadoConformeLey
  deriving DecidableEq, Repr, BEq

inductive ObjetoDelegacionRestringidoArt72 where
  | competenciaReservadaPorLey
  | subdelegacionSinAutorizacionTitular
  | disposicionCaracterGeneral
  | resolucionReclamoPropioActo
  | prestacionContratoDineral
  | competenciaOrdinariaDelegable
  deriving DecidableEq, Repr, BEq

inductive NivelAdministracionArt77 where
  | administracionCentral
  | gobiernoAutonomoDescentralizado
  deriving DecidableEq, Repr, BEq

inductive TipoActuacionAdministrativaArt89 where
  | actoAdministrativo
  | actoSimpleAdministracion
  | contratoAdministrativo
  | hechoAdministrativo
  | actoNormativoAdministrativo
  deriving DecidableEq, Repr, BEq

inductive CausaExtincionActoArt103 where
  | declaracionNulidad
  | revocatoria
  | cumplimientoEfectosAgotados
  | caducidadCondicionOPlazo
  | ejecucionDerechosUObligaciones
  deriving DecidableEq, Repr, BEq

inductive CausalNulidadActoArt105 where
  | contrarioConstitucionYLey
  | desviacionFinesCompetencia
  | incompetenciaMateriaTerritorioTiempo
  | fueraTiempoActoGravoso
  | actuacionesImposibles
  | contrarioSilencioPositivo
  | origenInfraccionPenalEjecutoriada
  | origenPrincipalActoSimpleAdmin
  | constitucionDerechosSinRequisitosMateriales
  | ningunaCausalNulidad
  deriving DecidableEq, Repr, BEq

inductive SupuestoPreclusionArt114 where
  | actuacionConocimientoONotificacionImpugnada
  | expedicionActoSinAlegarVicio
  | apelacionSinImpugnarVicio
  | actoCausaEstadoViaAdmin
  | eventoPreclusivoOportunidadIncompatibilidad
  deriving DecidableEq, Repr, BEq

inductive MomentoConvalidacionArt114 where
  | fechaActuacionInteresado
  | fechaExpedicionActo
  | fechaCausaEstado
  | fechaEventoPreclusivo
  deriving DecidableEq, Repr, BEq

inductive AutoridadDirimeCompetenciaArt85 where
  | maximaAutoridadMismaAdmin
  | superiorComun
  | tribunalContenciosoCOGEP
  | reglaConstitucionalCentralGAD
  deriving DecidableEq, Repr, BEq

inductive TipoProcedimientoArt134 where
  | procedimientoAdministrativoGeneral
  | procedimientoEspecialNoLibroIII
  | provisionBienesYServicios
  | controlRecursosPublicos
  | sancionadorOCoactivoLibroIII
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 4 COA: principio de eficiencia prohíbe dilaciones injustificadas y requisitos puramente formales. -/
def actuacionCumpleEficienciaArt4
    (facilitaDerechos dilacionInjustificada requisitoPuramenteFormal : Bool) : Bool :=
  facilitaDerechos && !dilacionInjustificada && !requisitoPuramenteFormal

/-- Art. 6 COA: principio de jerarquía faculta a superiores a dirigir, controlar y resolver conflictos
    entre órganos subordinados. -/
def facultadSuperiorJerarquicoArt6 (esOrganoSuperior esSubordinado : Bool) : Bool :=
  esOrganoSuperior && esSubordinado

/-- Art. 11 COA: principio de planificación exige definición de objetivos, ordenación de recursos,
    métodos y mecanismos de organización. -/
def actuacionPlanificadaValidaArt11
    (objetivosDefinidos recursosOrdenados metodosYMecanismos : Bool) : Bool :=
  objetivosDefinidos && recursosOrdenados && metodosYMecanismos

/-- Art. 13 COA: principio de evaluación exige canales permanentes de evaluación de satisfacción. -/
def canalEvaluacionHabilitadoArt13 (canalPermanenteActivo mideSatisfaccion : Bool) : Bool :=
  canalPermanenteActivo && mideSatisfaccion

/-- Art. 14 COA: principio de juridicidad somete toda actuación y potestad discrecional al Derecho. -/
def actuacionJuridicaValidaArt14 (conformeBloqueJuridico discrecionalidadConformeDerecho : Bool) : Bool :=
  conformeBloqueJuridico && discrecionalidadConformeDerecho

/-- Art. 15 COA: responsabilidad del Estado por falta/deficiencia en servicios o actos/omisiones de
    servidores o delegatarios privados; servidor responde por dolo o culpa sin exención. -/
def responsabilidadEstatalYServidorArt15
    (faltaODeficienciaServicio actoDolosoOCulposo : Bool) : Bool × Bool :=
  (faltaODeficienciaServicio, actoDolosoOCulposo)

/-- Art. 20 COA: órganos de control velan por juridicidad sin sustituir competencias del controlado. -/
def actividadControlValidaArt20 (velaJuridicidad sustituyeCompetenciaControlado : Bool) : Bool :=
  velaJuridicidad && !sustituyeCompetenciaControlado

/-- Art. 23 COA: principio de racionalidad exige que toda decisión administrativa esté motivada. -/
def decisionRacionalMotivadaArt23 (estaMotivada : Bool) : Bool :=
  estaMotivada

/-- Art. 24 COA: protección de la intimidad personal, familiar y vida privada en manejo de datos. -/
def manejoDatosIntimidadValidoArt24 (respetaIntimidadYPrivacidad : Bool) : Bool :=
  respetaIntimidadYPrivacidad

/-- Art. 25 COA: lealtad institucional obliga a ponderar intereses y facilitar información sobre
    actividad en ejercicio de propias competencias. -/
def cooperacionInformativaLealArt25
    (respetaCompetencias ponderaIntereses facilitaInfoPropia : Bool) : Bool :=
  respetaCompetencias && ponderaIntereses && facilitaInfoPropia

/-- Art. 27 COA: subsidiariedad en intervención de nivel superior, competencias concurrentes cercanas
    al domicilio y falta temporal. -/
def intervieneNivelSuperiorSubsidiarioArt27
    (nivelInferiorAlcanzaObjetivos esCompetenciaConcurrente faltaTemporalCompetente : Bool) : Bool :=
  faltaTemporalCompetente || (!nivelInferiorAlcanzaObjetivos && !esCompetenciaConcurrente)

/-- Art. 28 COA: deber de colaboración; negativa solo válida por incompetencia expresa, falta de
    medios o perjuicio grave a intereses tutelados/propias funciones. -/
def negativaAsistenciaValidaArt28
    (sinFacultadExpresa sinMediosSuficientes perjuicioGrave : Bool) : Bool :=
  sinFacultadExpresa || sinMediosSuficientes || perjuicioGrave

/-- Art. 29 COA: principio de tipicidad prohíbe analogía e interpretación extensiva en infracciones
    y sanciones. -/
def sancionTipicaValidaArt29
    (previstaEnLey tieneSancionCorrespondiente usaAnalogiaOExtensiva : Bool) : Bool :=
  previstaEnLey && tieneSancionCorrespondiente && !usaAnalogiaOExtensiva

/-- Art. 30 COA: irretroactividad sancionadora, salvo norma posterior más favorable al infractor. -/
def aplicaNormaPosteriorSancionArt30 (vigenteAlHecho masFavorableAlInfractor : Bool) : Bool :=
  vigenteAlHecho || masFavorableAlInfractor

/-- Art. 32 COA: derecho de petición exige respuesta motivada y oportuna. -/
def respuestaPeticionValidaArt32 (esMotivada esOportuna : Bool) : Bool :=
  esMotivada && esOportuna

/-- Art. 34 COA: titularidad estatal en servicios propios vs intervención excepcional en impropios. -/
def titularidadPublicaServicioArt34 (t : TipoServicioPublicoArt34) : Bool :=
  match t with
  | .servicioPublicoPropio => true
  | .servicioPublicoImpropio => false

/-- Art. 35 COA: deber de servidores de remover obstáculos que impidan, dificulten o retrasen derechos. -/
def actuacionRemocionObstaculosArt35 (adoptaMedidasRemocion : Bool) : Bool :=
  adoptaMedidasRemocion

/-- Art. 36 COA: prohibido exigir partidas actualizadas (salvo cambio de estado civil), partida de
    nacimiento con cédula o documentos ya acreditados en la misma Administración. -/
def exigenciaDocumentoFormalValidaArt36
    (pidePartidaActualizada huboCambioEstadoCivil pideNacimientoConCedula docYaAcreditadoMismaAdmin : Bool) : Bool :=
  !docYaAcreditadoMismaAdmin &&
  !pideNacimientoConCedula &&
  (!pidePartidaActualizada || huboCambioEstadoCivil)

/-- Art. 41 COA: deberes de colaboración de las personas (informes/inspecciones, identificar terceros,
    comparecer, denunciar corrupción). -/
def cumpleDeberColaboracionArt41
    (facilitaInspecciones identificaInteresados compareceSiRequerido denunciaCorrupcion : Bool) : Bool :=
  facilitaInspecciones && identificaInteresados && compareceSiRequerido && denunciaCorrupcion

/-- Art. 42 COA: ámbito material del COA y exclusividad en impugnación administrativa y coactiva. -/
def regimenExclusivoCOAArt42 (m : MateriaAmbitoCOAArt42) : Bool :=
  match m with
  | .impugnacionViaAdministrativa => true
  | .ejecucionCoactiva => true
  | _ => false

/-- Art. 43 COA: ámbito subjetivo; empresas públicas se rigen por COA en lo que no afecte sus normas
    especiales; incluye entes sin personalidad jurídica con derechos/obligaciones. -/
def sujetoComprendidoCOAArt43
    (esSectorPublico esEmpresaPublica afectaNormaEspecialEP esEnteConDerechosYObligaciones : Bool) : Bool :=
  (esSectorPublico && (!esEmpresaPublicoAfectado esEmpresaPublica afectaNormaEspecialEP)) ||
  esEnteConDerechosYObligaciones
where
  esEmpresaPublicoAfectado (ep af : Bool) : Bool := ep && af

/-- Art. 46 COA: personalidad jurídica en derecho interno e internacional. -/
def tienePersonalidadJuridicaInternaArt46 (e : TipoEnteSectorPublicoArt46) : Bool :=
  match e with
  | .estadoRelacionInternacional => false
  | .administracionCentral => true
  | .personaJuridicaDerechoPublico => true
  | .empresaPublica => true
  | .divisionFuncionalCentral => false

/-- Art. 47 COA: máxima autoridad ejerce representación legal sin delegación superior salvo ley expresa. -/
def representacionLegalMaximaAutoridadValidaArt47
    (esMaximaAutoridad leyExigeAutorizacion tieneAutorizacion : Bool) : Bool :=
  esMaximaAutoridad && (!leyExigeAutorizacion || tieneAutorizacion)

/-- Art. 48 COA: administraciones sin personería jurídica representadas por PGE en sede jurisdiccional. -/
def representadoPorPGEArt48 (tienePersoneriaJuridica : Bool) : Bool :=
  !tienePersoneriaJuridica

/-- Art. 51 COA: requisitos mínimos para creación de órgano o entidad administrativa. -/
def creacionOrganoValidaArt51
    (determinaIntegracion delimitaCompetencias especificaRecursos requiereInformePlanFin tieneInformePlanFin : Bool) : Bool :=
  determinaIntegracion && delimitaCompetencias && especificaRecursos &&
  (!requiereInformePlanFin || tieneInformePlanFin)

/-- Art. 52 COA: prohíbe duplicación de competencias salvo supresión o restricción simultánea. -/
def creacionSinDuplicacionArt52 (duplicaExistente suprimeORestringeExistente : Bool) : Bool :=
  !duplicaExistente || suprimeORestringeExistente

/-- Art. 54 COA: órganos colegiados se integran en número impar y con un mínimo de `3` miembros. -/
def minMiembrosOrganoColegiadoArt54 : Nat := 3

def integracionOrganoColegiadoValidaArt54 (numMiembros : Nat) : Bool :=
  decide (numMiembros ≥ minMiembrosOrganoColegiadoArt54 && numMiembros % 2 == 1)

/-- Art. 55 COA: órganos colegiados deciden sobre base de informes y jamás resuelven impugnaciones. -/
def decisionOrganoColegiadoValidaArt55
    (respaldadaEnInformes esRecursoImpugnacion : Bool) : Bool :=
  respaldadaEnInformes && !esRecursoImpugnacion

/-- Art. 56 COA: todo órgano colegiado designa presidente, vicepresidente y secretario. -/
def organizacionColegiadoCompletaArt56
    (tienePresidente tieneVicepresidente tieneSecretario : Bool) : Bool :=
  tienePresidente && tieneVicepresidente && tieneSecretario

/-- Art. 57 COA: derechos de los miembros (convocatoria oportuna, participación en debate, voto). -/
def garantiasMiembroColegiadoArt57
    (convocadoOportunamente participoDebate ejercioVoto : Bool) : Bool :=
  convocadoOportunamente && participoDebate && ejercioVoto

/-- Art. 58 COA: quorum de instalación (al menos la mitad de miembros) y decisorio (mayoría simple
    de votos afirmativos de los miembros asistentes). -/
def quorumInstalacionValidoArt58 (totalMiembros asistentes : Nat) : Bool :=
  decide (totalMiembros > 0 && asistentes ≤ totalMiembros && asistentes * 2 ≥ totalMiembros)

def quorumDecisorioValidoArt58 (asistentes votosAfirmativos : Nat) : Bool :=
  decide (asistentes > 0 && votosAfirmativos ≤ asistentes && votosAfirmativos * 2 > asistentes)

/-- Art. 59 COA: convocatoria cursada con al menos `1` día de anticipación con orden del día y documentos. -/
def diasAnticipacionConvocatoriaArt59 : Dias := ⟨1⟩

def convocatoriaColegiadoValidaArt59
    (diasAnticipacion : Dias) (constanciaExpediente ordenDelDiaYDocs : Bool) : Bool :=
  constanciaExpediente && ordenDelDiaYDocs &&
  decide (diasAnticipacion.valor ≥ diasAnticipacionConvocatoriaArt59.valor)

/-- Art. 60 COA: sesión extraordinaria válida con mayoría si hay urgencia grave, negativa presidencial
    de `3` meses o ausencia definitiva de presidente; o por unanimidad de todos los miembros. -/
def plazoNegativaConvocatoriaMesesArt60 : Meses := ⟨3⟩

def instalacionExtraordinariaValidaArt60
    (asisteMayoria asisteTodos unanimidad urgenciaMotivada mesesSinConvocarPresidente ausenciaDefinitivaPres : Bool)
    (mesesNegativa : Meses) : Bool :=
  (asisteTodos && unanimidad) ||
  (asisteMayoria && (urgenciaMotivada || ausenciaDefinitivaPres ||
    (mesesSinConvocarPresidente && decide (mesesNegativa.valor ≥ plazoNegativaConvocatoriaMesesArt60.valor))))

/-- Art. 61 COA: constancia de sesión con medios técnicos y razón completa de sesión. -/
def constanciaSesionCompletaArt61
    (tieneRegistroTecnico tieneRazonConDatosYDecision : Bool) : Bool :=
  tieneRegistroTecnico && tieneRazonConDatosYDecision

/-- Art. 62 COA: contenido mínimo del acta (nómina, orden del día, lugar/fecha, debates, decisiones). -/
def actaColegiadoCompletaArt62
    (nomina ordenDia lugarFecha debates decisiones aprobadaEnTiempo : Bool) : Bool :=
  nomina && ordenDia && lugarFecha && debates && decisiones && aprobadaEnTiempo

/-- Art. 63 COA: exención de responsabilidad por voto en contra/abstención y término de `3` días
    para formular voto particular por escrito desde la finalización de la sesión. -/
def terminoVotoParticularDiasArt63 : Dias := ⟨3⟩

def exencionResponsabilidadVotoArt63 (votoEnContra abstencion : Bool) : Bool :=
  votoEnContra || abstencion

def votoParticularEnTerminoArt63 (diasDesdeFinSesion : Dias) : Bool :=
  decide (diasDesdeFinSesion.valor ≤ terminoVotoParticularDiasArt63.valor)

/-- Art. 64 COA: sesiones colegiadas válidas por medios electrónicos. -/
def sesionElectronicaValidaArt64 (porMedioElectronico cumpleRequisitos : Bool) : Bool :=
  porMedioElectronico && cumpleRequisitos

/-- Art. 66 COA: si norma no especifica órgano, determina máxima autoridad prefiriendo instrumentos generales. -/
def organoDeterminadoPorMaximaAutoridadArt66
    (normaEspecificaOrgano asignadoPorMaximaAutoridad : Bool) : Bool :=
  normaEspecificaOrgano || asignadoPorMaximaAutoridad

/-- Art. 67 COA: alcance incluye lo necesario para cumplimiento de funciones. -/
def alcanceCompetenciaIncluyeNecesarioArt67 (expresoEnLey necesarioParaFuncion : Bool) : Bool :=
  expresoEnLey || necesarioParaFuncion

/-- Art. 68 COA: competencia es irrenunciable salvo formas legales de transferencia. -/
def transferenciaCompetenciaPermitidaArt68 (formaPrevistaEnLey renunciaSimple : Bool) : Bool :=
  formaPrevistaEnLey && !renunciaSimple

/-- Art. 69 COA: delegación de competencias a destinatarios autorizados sin cesión de titularidad. -/
def delegacionCompetenciaValidaArt69
    (d : DestinatarioDelegacionArt69) (coordinacionPrevia cedeTitularidad : Bool) : Bool :=
  !cedeTitularidad &&
  match d with
  | .organoOtraAdminConCoordinacion => coordinacionPrevia
  | _ => true

/-- Art. 70 COA: contenido obligatorio de la delegación (6 elementos + publicación institucional). -/
def contenidoDelegacionValidoArt70
    (especificaDelegadoYDelegante objetoDelegado lugarFechaNumero decisionesPublicadas : Bool) : Bool :=
  especificaDelegadoYDelegante && objetoDelegado && lugarFechaNumero && decisionesPublicadas

/-- Art. 71 COA: decisiones delegadas se consideran adoptadas por el delegante. -/
def decisionImputadaADeleganteArt71 (esActoDelegado : Bool) : Bool :=
  esActoDelegado

/-- Art. 72 COA: prohibiciones absolutas de delegación (salvo subdelegación con autorización expresa). -/
def objetoDelegableArt72 (o : ObjetoDelegacionRestringidoArt72) (autorizacionExpresaTitular : Bool) : Bool :=
  match o with
  | .competenciaOrdinariaDelegable => true
  | .subdelegacionSinAutorizacionTitular => autorizacionExpresaTitular
  | _ => false

/-- Art. 73 COA: cambio de titular no extingue delegación; obligación de informar al nuevo titular
    dentro de los `3` días siguientes a la posesión. -/
def terminoInformeDelegacionDiasArt73 : Dias := ⟨3⟩

def delegacionVigenteArt73 (revocada plazoOcondicionCumplidos : Bool) : Bool :=
  !revocada && !plazoOcondicionCumplidos

def informeCambioTitularEnTerminoArt73 (diasDesdePosesion : Dias) : Bool :=
  decide (diasDesdePosesion.valor ≤ terminoInformeDelegacionDiasArt73.valor)

/-- Art. 76 COA: delegación de gestión por contrato a sujeto de derecho privado requiere concurso
    público, pliegos y determinación expresa de coparticipación. -/
def delegacionContratoPrivadoValidaArt76
    (concursoPublico pliegosCompletos coparticipacionExpresa : Bool) : Bool :=
  concursoPublico && pliegosCompletos && coparticipacionExpresa

/-- Art. 77 COA: calificación de excepcionalidad corresponde al Presidente (central) o máxima
    autoridad administrativa (GAD) cuando la norma no la haya determinado de modo general. -/
def autoridadCalificaExcepcionalidadValidaArt77
    (nivel : NivelAdministracionArt77) (leyLocalODisposicionGeneral calificaPresidente calificaMaxAutGAD : Bool) : Bool :=
  leyLocalODisposicionGeneral ||
  match nivel with
  | .administracionCentral => calificaPresidente
  | .gobiernoAutonomoDescentralizado => calificaMaxAutGAD

/-- Art. 78 COA: avocación por órgano superior requiere notificación previa a interesados antes del acto. -/
def avocacionValidaArt78 (esSuperiorJerarquico notificadoAntesDeActo : Bool) : Bool :=
  esSuperiorJerarquico && notificadoAntesDeActo

/-- Art. 79 COA: en órganos no jerárquicamente dependientes, únicamente puede avocar el delegante. -/
def avocacionNoJerarquicaValidaArt79 (esOrganoDelegante : Bool) : Bool :=
  esOrganoDelegante

/-- Art. 80 COA: contra la decisión de avocación no cabe recurso autónomo; solo al impugnar el acto. -/
def impugnacionAvocacionPermitidaArt80 (esRecursoAutonomo impugnaConActoPrincipal : Bool) : Bool :=
  !esRecursoAutonomo && impugnaConActoPrincipal

/-- Art. 81 COA: suplencia procede únicamente en caso de ausencia temporal según instrumentos internos. -/
def suplenciaProcedenteArt81 (ausenciaTemporal conformeInstrumentos : Bool) : Bool :=
  ausenciaTemporal && conformeInstrumentos

/-- Art. 82 COA: subrogación por jerárquico inferior en ausencia del superior solo en casos previstos en ley. -/
def subrogacionProcedenteArt82 (ausenciaSuperior previstoEnLey : Bool) : Bool :=
  ausenciaSuperior && previstoEnLey

/-- Art. 85 COA: conflicto de competencia; remisión en término de `3` días y pronunciamiento del superior
    en término de `3` días. -/
def terminoConflictoCompetenciaDiasArt85 : Dias := ⟨3⟩

def remisionIncompetenciaEnTerminoArt85 (diasDesdeConocimiento : Dias) (comunicoInteresado : Bool) : Bool :=
  comunicoInteresado && decide (diasDesdeConocimiento.valor ≤ terminoConflictoCompetenciaDiasArt85.valor)

def resolucionConflictoCompetenciaArt85
    (mismaAdmin existeSuperior entreCentralYGAD : Bool) (diasSuperior : Dias) :
    AutoridadDirimeCompetenciaArt85 × Bool :=
  if entreCentralYGAD then (.reglaConstitucionalCentralGAD, true)
  else if mismaAdmin then (.maximaAutoridadMismaAdmin, true)
  else if existeSuperior then
    (.superiorComun, decide (diasSuperior.valor ≤ terminoConflictoCompetenciaDiasArt85.valor))
  else (.tribunalContenciosoCOGEP, true)

/-- Art. 86 COA: causales de excusa y recusación (`4`to grado consanguinidad, `2`do grado afinidad,
    relación laboral/servicios en `1` año inmediato anterior). -/
def maxGradoConsanguinidadArt86 : Nat := 4
def maxGradoAfinidadArt86 : Nat := 2
def ventanaRelacionLaboralAniosArt86 : Anios := ⟨1⟩

def causalExcusaRecusacionArt86
    (gradoConsang gradoAfin : Nat) (aniosDesdeRelacionLaboral : Anios)
    (tieneRelacionLaboralOServ interesPersonal relacionComercial amistadEnemistad fuePeritoTestigoRep : Bool) : Bool :=
  interesPersonal || relacionComercial || amistadEnemistad || fuePeritoTestigoRep ||
  decide (gradoConsang ≥ 1 && gradoConsang ≤ maxGradoConsanguinidadArt86) ||
  decide (gradoAfin ≥ 1 && gradoAfin ≤ maxGradoAfinidadArt86) ||
  (tieneRelacionLaboralOServ && decide (aniosDesdeRelacionLaboral.valor ≤ ventanaRelacionLaboralAniosArt86.valor))

/-- Art. 87 COA: excusa suspende el plazo y debe ser resuelta por el superior en término de `5` días. -/
def terminoResolucionExcusaDiasArt87 : Dias := ⟨5⟩

def excusaEnTerminoArt87 (porEscrito suspendePlazo : Bool) (diasSuperior : Dias) : Bool :=
  porEscrito && suspendePlazo && decide (diasSuperior.valor ≤ terminoResolucionExcusaDiasArt87.valor)

/-- Art. 88 COA: recusación; recusado responde al día siguiente (`1` día) y, si niega, superior
    resuelve en término de `3` días. -/
def terminoRespuestaRecusadoDiasArt88 : Dias := ⟨1⟩
def terminoResolucionRecusacionDiasArt88 : Dias := ⟨3⟩

def tramiteRecusacionEnTerminoArt88
    (diasRespuestaRecusado : Dias) (aceptaCausa : Bool) (diasResolucionSuperior : Dias) : Bool :=
  decide (diasRespuestaRecusado.valor ≤ terminoRespuestaRecusadoDiasArt88.valor) &&
  (aceptaCausa || decide (diasResolucionSuperior.valor ≤ terminoResolucionRecusacionDiasArt88.valor))

/-- Art. 90 COA: gobierno electrónico debe respetar principios, inalterabilidad, integridad y derechos. -/
def actuacionGobiernoElectronicoValidaArt90 (inalterable integra respetaDerechos : Bool) : Bool :=
  inalterable && integra && respetaDerechos

/-- Art. 91 COA: sede electrónica única con integridad, veracidad, actualización, accesibilidad y seguridad. -/
def sedeElectronicaValidaArt91 (unica integraYVeraz actualizada accesibleYSegura : Bool) : Bool :=
  unica && integraYVeraz && actualizada && accesibleYSegura

/-- Art. 92 COA: información electrónica sobre trámites y condiciones de acceso a registros y bases. -/
def infoElectronicaCompletaArt92 (publicaTramites publicaAccesoRegistros : Bool) : Bool :=
  publicaTramites && publicaAccesoRegistros

/-- Art. 93 COA: servicios electrónicos deben contar al menos con atención presencial, electrónica y telefónica. -/
def canalesServiciosElectronicosCompletosArt93
    (atencionPresencial accesoElectronico atencionTelefonica : Bool) : Bool :=
  atencionPresencial && accesoElectronico && atencionTelefonica

/-- Art. 94 COA: actividad administrativa emitida con certificados digitales de firma electrónica. -/
def firmaElectronicaValidaArt94 (certificadoDigitalValido : Bool) : Bool :=
  certificadoDigitalValido

/-- Art. 95 COA: organización de archivos digitales conservados, integrados y accesibles con autorización. -/
def gestionArchivoPublicoValidaArt95 (conservadoSeguro integrado accesoAutorizado : Bool) : Bool :=
  conservadoSeguro && integrado && accesoAutorizado

/-- Art. 96 COA: derechos del aportante sobre documentos en archivo público (acceso, exclusión, trazabilidad). -/
def derechoAccesoArchivoArt96 (accesoDoc exclusionYRestitucion trazabilidadAccesos : Bool) : Bool :=
  accesoDoc && exclusionYRestitucion && trazabilidadAccesos

/-- Art. 97 COA: reproducciones de fedatarios equivalen a originales; prohibido exigir certificación salvo ley. -/
def requerimientoCertificacionPermitidoArt97 (expresoEnOrdenamiento : Bool) : Bool :=
  expresoEnOrdenamiento

/-- Art. 99 COA: cinco requisitos de validez del acto administrativo. -/
def actoAdministrativoValidoArt99
    (competencia objeto voluntad procedimiento motivacion : Bool) : Bool :=
  competencia && objeto && voluntad && procedimiento && motivacion

/-- Art. 100 COA: motivación del acto administrativo exige normas, hechos probados, pertinencia y coherencia lógica. -/
def motivacionActoValidaArt100
    (senalaNormas calificaHechos explicaPertinencia derivaLogicamente remisionAccesible : Bool) : Bool :=
  senalaNormas && calificaHechos && explicaPertinencia && derivaLogicamente && remisionAccesible

/-- Art. 101 COA: acto administrativo es eficaz una vez notificado; ejecución previa vicia hecho administrativo. -/
def actoAdministrativoEficazArt101 (notificado : Bool) : Bool :=
  notificado

/-- Art. 102 COA: retroactividad del acto solo si es favorable, no lesiona terceros y existen supuestos de hecho. -/
def retroactividadActoFavorablePermitidaArt102
    (efectosFavorables lesionaTerceros existenSupuestosEnFecha : Bool) : Bool :=
  efectosFavorables && !lesionaTerceros && existenSupuestosEnFecha

/-- Art. 104 COA: presunción de validez del acto administrativo mientras no se declare nulidad. -/
def presuncionValidezActoArt104 (declaradoNulo : Bool) : Bool :=
  !declaradoNulo

/-- Art. 105 COA: causales de nulidad inconvalidable del acto administrativo. -/
def actoAdministrativoNuloArt105 (c : CausalNulidadActoArt105) : Bool :=
  match c with
  | .ningunaCausalNulidad => false
  | _ => true

/-- Art. 106 COA: legitimación para solicitar declaración de nulidad aun sin comparecencia previa. -/
def legitimacionSolicitudNulidadArt106 (derechoSubjetivoLesionado comparecioPreviamente : Bool) : Bool :=
  derechoSubjetivoLesionado || comparecioPreviamente

/-- Art. 108 COA: deber de oposición motivada del servidor y no obligatoriedad ante acto declarado nulo. -/
def deberOposicionActoNuloArt108 (declaradoNulo motivadaNegativa : Bool) : Bool :=
  declaradoNulo && motivadaNegativa

/-- Art. 109 COA: intransmisibilidad de nulidad parcial y conversión del acto nulo. -/
def nulidadAfectaParteIndependienteArt109 (esConsecuenciaOEsencial : Bool) : Bool :=
  esConsecuenciaOEsencial

def conversionActoNuloProcedeArt109 (contieneElementosOtroActo notificado : Bool) : Bool :=
  contieneElementosOtroActo && notificado

/-- Art. 110 COA: convalidación íntegra (no parcial) de vicios subsanables con efecto retroactivo. -/
def convalidacionActoValidaArt110 (vicioSubsanable esParcial declaradaOPrecluida : Bool) : Bool :=
  vicioSubsanable && !esParcial && declaradaOPrecluida

/-- Art. 111 COA: improcedencia de convalidación de actos con vicios subsanables o procedimiento nulo. -/
def improcedenciaConvalidacionArt111
    (impugnadoJudicialmente subsanacionImposible origenInteresado perjudicaTercerosOInteresGeneral procedimientoNulo : Bool) : Bool :=
  impugnadoJudicialmente || subsanacionImposible || origenInteresado ||
  perjudicaTercerosOInteresGeneral || procedimientoNulo

/-- Art. 112 COA: convalidación procede de oficio o a petición en aclaración o al resolver recurso. -/
def oportunidadConvalidacionValidaArt112 (enAclaracion enResolucionRecurso : Bool) : Bool :=
  enAclaracion || enResolucionRecurso

/-- Art. 113 COA: acto convalidatorio únicamente es impugnable junto con el acto convalidado. -/
def impugnacionConvalidacionValidaArt113 (impugnaJuntoConConvalidado notificado : Bool) : Bool :=
  impugnaJuntoConConvalidado && notificado

/-- Art. 114 COA: determinación del momento en que opera la convalidación por preclusión. -/
def fechaConvalidacionPreclusionArt114 (s : SupuestoPreclusionArt114) : MomentoConvalidacionArt114 :=
  match s with
  | .actuacionConocimientoONotificacionImpugnada => .fechaActuacionInteresado
  | .expedicionActoSinAlegarVicio => .fechaExpedicionActo
  | .apelacionSinImpugnarVicio => .fechaActuacionInteresado
  | .actoCausaEstadoViaAdmin => .fechaCausaEstado
  | .eventoPreclusivoOportunidadIncompatibilidad => .fechaEventoPreclusivo

/-- Art. 116 COA: caducidad de potestad revocatoria de actos favorables a los `3` años desde notificación. -/
def plazoCaducidadRevocatoriaAniosArt116 : Anios := ⟨3⟩

def potestadRevocatoriaCaducadaArt116 (aniosDesdeNotificacion : Anios) : Bool :=
  decide (aniosDesdeNotificacion.valor ≥ plazoCaducidadRevocatoriaAniosArt116.valor)

/-- Art. 117 COA: revocatoria de actos favorables compete a máxima autoridad vía procedimiento ordinario. -/
def revocatoriaFavorableValidaArt117 (esMaximaAutoridad viaProcedimientoOrdinario : Bool) : Bool :=
  esMaximaAutoridad && viaProcedimientoOrdinario

/-- Art. 119 COA: revocatoria de actos desfavorables compete a máxima autoridad vía procedimiento ordinario. -/
def revocatoriaDesfavorableValidaArt119 (esMaximaAutoridad viaProcedimientoOrdinario : Bool) : Bool :=
  esMaximaAutoridad && viaProcedimientoOrdinario

/-- Art. 121 COA: incumplimiento de instrucción/sumilla no afecta validez del acto (sí disciplina). -/
def incumplimientoInstruccionAfectaValidezArt121 (_incumplioInstruccion : Bool) : Bool :=
  false

/-- Art. 122 COA: requerimiento de dictamen o informe solo con expresa habilitación del ordenamiento. -/
def requerimientoDictamenValidoArt122 (habilitadoExpresamente : Bool) : Bool :=
  habilitadoExpresamente

/-- Art. 123 COA: alcance del dictamen o informe restringido a consulta, competencia y profesión/oficio. -/
def alcanceDictamenValidoArt123 (materiaConsulta dentroCompetenciaEmisor dentroProfesionSuscriptor : Bool) : Bool :=
  materiaConsulta && dentroCompetenciaEmisor && dentroProfesionSuscriptor

/-- Art. 124 COA: contenido obligatorio de informe y dictamen (conclusión inequívoca en dictámenes). -/
def contenidoDictamenInformeValidoArt124
    (determinacionSucinta fundamento anexos esDictamen tieneConclusionInequivoca : Bool) : Bool :=
  determinacionSucinta && fundamento && anexos && (!esDictamen || tieneConclusionInequivoca)

/-- Art. 126 COA: solución de controversias contractuales mediante mediación y arbitraje según cláusula. -/
def procedeMediacionOArbitrajeContratoArt126 (existeClausulaCompromisoria : Bool) : Bool :=
  existeClausulaCompromisoria

/-- Art. 127 COA: hecho administrativo contrario a acto presunto por silencio positivo es ilícito. -/
def hechoAdministrativoLicitoArt127 (contrarioASilencioPositivo : Bool) : Bool :=
  !contrarioASilencioPositivo

/-- Art. 129 COA: potestad reglamentaria del Presidente respecto de leyes formales es independiente de
    competencia normativa administrativa sobre administración central. -/
def competenciaReglamentariaPresidencialArt129 (esPresidente : Bool) : Bool :=
  esPresidente

/-- Art. 130 COA: competencia normativa de máximas autoridades solo para asuntos internos salvo habilitación legal. -/
def competenciaNormativaValidaArt130
    (esAsuntoInterno regulaPersonas habilitacionLegalExpresa : Bool) : Bool :=
  (esAsuntoInterno && !regulaPersonas) || (regulaPersonas && habilitacionLegalExpresa)

/-- Art. 131 COA: seis prohibiciones absolutas de la competencia normativa de carácter administrativo. -/
def actoNormativoCumpleProhibicionesArt131
    (restringeDerechos invadeReservaLey pideRequisitosExtra invadeOtraAdmin delegaCompetencia sinCompetencia : Bool) : Bool :=
  !restringeDerechos && !invadeReservaLey && !pideRequisitosExtra &&
  !invadeOtraAdmin && !delegaCompetencia && !sinCompetencia

/-- Art. 132 COA: revisión de oficio de acto nulo; caducidad del procedimiento en `2` meses desde día siguiente. -/
def plazoCaducidadRevisionOficioMesesArt132 : Meses := ⟨2⟩

def revisionOficioCaducadaArt132 (mesesDesdeInicio : Meses) : Bool :=
  decide (mesesDesdeInicio.valor ≥ plazoCaducidadRevisionOficioMesesArt132.valor)

/-- Art. 133 COA: aclaraciones, rectificaciones y subsanaciones dentro de `3` días; no interrumpe
    procedimiento ni plazos de recursos, y no varía decisión de fondo. -/
def terminoAclaracionDiasArt133 : Dias := ⟨3⟩

def aclaracionEnTerminoArt133 (diasTranscurridos : Dias) (variaDecisionFondo : Bool) : Bool :=
  !variaDecisionFondo && decide (diasTranscurridos.valor ≤ terminoAclaracionDiasArt133.valor)

def aclaracionInterrumpePlazosArt133 (_solicitaAclaracion : Bool) : Bool :=
  false

/-- Art. 134 COA: procedencia del Título I del Libro II (excluye control de recursos públicos;
    sancionador y coactivo van al Libro III). -/
def procedimientoRegidoPorTituloIArt134 (t : TipoProcedimientoArt134) : Bool :=
  match t with
  | .procedimientoAdministrativoGeneral => true
  | .procedimientoEspecialNoLibroIII => true
  | .provisionBienesYServicios => true
  | .controlRecursosPublicos => false
  | .sancionadorOCoactivoLibroIII => false

/-- Art. 135 COA: dirección del procedimiento corresponde a la Administración Pública. -/
def direccionProcedimientoAdminArt135 (dirigeAdministracion : Bool) : Bool :=
  dirigeAdministracion

/-- Art. 136 COA: elementos complementarios al formulario obligatorio no pueden inadmitirse y deben valorarse. -/
def admisionAnexosFormularioArt136 (acompanaElementosComplementarios : Bool) : Bool :=
  acompanaElementosComplementarios

/-- Art. 137 COA: audiencias facultativas sin alterar plazos; constancia en acta salvo obligatoriedad LOMH. -/
def audienciaProcedimentalValidaArt137
    (alteraEtapasOPlazos constaEnActa : Bool) : Bool :=
  !alteraEtapasOPlazos && constaEnActa

/-- Art. 138 COA: prohibido negar recepción de escritos salvo que falte lugar de notificación;
    los registros electrónicos deben estar disponibles 24 horas todos los días del año (≥ 365 días). -/
def negativaRecepcionEscritoPermitidaArt138 (consignoLugarNotificacion : Bool) : Bool :=
  !consignoLugarNotificacion

def registroElectronicoDisponibleArt138 (horasDisponiblesDiarias diasDisponiblesAnuales : Nat) : Bool :=
  horasDisponiblesDiarias == 24 && diasDisponiblesAnuales ≥ 365

/-- Art. 139 COA: deber de corregir errores de derecho ajenos a pretensión, excepto en sancionador. -/
def correccionErrorDerechoObligatoriaArt139
    (refiereAPretension esProcedimientoSancionador : Bool) : Bool :=
  !refiereAPretension && !esProcedimientoSancionador

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .no_operativa, resumen := "Cláusula general de aplicación de principios constitucionales, internacionales y del COA.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .estandar_abierto { unidadId := "art-3", conceptoIndeterminado := "Principio de eficacia y cumplimiento de fines previstos", motivoAbstencion := "Estándar teleológico cualitativo vinculado a los fines específicos de cada órgano sin umbral determinista.", autoridadInterprete := "Administraciones públicas y Tribunales Distritales de lo Contencioso Administrativo" }, resumen := "Estándar teleológico abierto del principio de eficacia.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_derrotable, resumen := "Principio de eficiencia: prohíbe dilaciones injustificadas y exigencia de requisitos puramente formales.", funcionesAsociadas := ["actuacionCumpleEficienciaArt4"] }
  , { unidadId := "art-5", categoria := .estandar_abierto { unidadId := "art-5", conceptoIndeterminado := "Satisfacción oportuna y adecuada de necesidades y expectativas con calidad", motivoAbstencion := "Concepto jurídico indeterminado dependiente de estándares de servicio y evaluación técnica sectorial.", autoridadInterprete := "Administraciones públicas y órganos de control" }, resumen := "Estándar cualitativo abierto del principio de calidad.", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Principio de jerarquía: dirección, control y resolución de conflictos sobre subordinados.", funcionesAsociadas := ["facultadSuperiorJerarquicoArt6"] }
  , { unidadId := "art-7", categoria := .definicion, resumen := "Definición conceptual del principio de desconcentración entre órganos de una misma administración.", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .definicion, resumen := "Definición conceptual del principio de descentralización entre distintas administraciones públicas.", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .estandar_abierto { unidadId := "art-9", conceptoIndeterminado := "Forma racional y ordenada evitando duplicidades y omisiones", motivoAbstencion := "Estándar organizativo cualitativo sin métrica cuantitativa en la norma.", autoridadInterprete := "Administraciones públicas" }, resumen := "Estándar cualitativo del principio de coordinación.", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Principio de planificación administrativa: objetivos, recursos, métodos y organización.", funcionesAsociadas := ["actuacionPlanificadaValidaArt11"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Principio de evaluación mediante canales permanentes de satisfacción ciudadana.", funcionesAsociadas := ["canalEvaluacionHabilitadoArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Principio de juridicidad y sometimiento al Derecho de la potestad discrecional.", funcionesAsociadas := ["actuacionJuridicaValidaArt14"] }
  , { unidadId := "art-15", categoria := .regla_derrotable, resumen := "Principio de responsabilidad estatal y de servidores por dolo o culpa sin exención.", funcionesAsociadas := ["responsabilidadEstatalYServidorArt15"] }
  , { unidadId := "art-20", categoria := .regla_derrotable, resumen := "Principio de control con prohibición de sustituir competencias del órgano controlado.", funcionesAsociadas := ["actividadControlValidaArt20"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Principio de racionalidad: exigencia obligatoria de motivación de decisiones.", funcionesAsociadas := ["decisionRacionalMotivadaArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Principio de protección de la intimidad personal, familiar y vida privada en datos personales.", funcionesAsociadas := ["manejoDatosIntimidadValidoArt24"] }
  , { unidadId := "art-25", categoria := .regla_derrotable, resumen := "Principio de lealtad institucional y deber de facilitar información interadministrativa.", funcionesAsociadas := ["cooperacionInformativaLealArt25"] }
  , { unidadId := "art-26", categoria := .estandar_abierto { unidadId := "art-26", conceptoIndeterminado := "Corresponsabilidad y gestión complementaria hacia el buen vivir", motivoAbstencion := "Mandato programático cualitativo sin criterio determinista autónomo.", autoridadInterprete := "Administraciones públicas" }, resumen := "Estándar abierto de corresponsabilidad y complementariedad.", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .regla_derrotable, resumen := "Principio de subsidiariedad: intervención superior, proximidad al domicilio y falta temporal.", funcionesAsociadas := ["intervieneNivelSuperiorSubsidiarioArt27"] }
  , { unidadId := "art-28", categoria := .regla_derrotable, resumen := "Principio de colaboración y causales taxativas para negar asistencia requerida.", funcionesAsociadas := ["negativaAsistenciaValidaArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Principio de tipicidad sancionadora y prohibición de analogía o interpretación extensiva.", funcionesAsociadas := ["sancionTipicaValidaArt29"] }
  , { unidadId := "art-30", categoria := .regla_derrotable, resumen := "Principio de irretroactividad con excepción de retroactividad favorable al presunto infractor.", funcionesAsociadas := ["aplicaNormaPosteriorSancionArt30"] }
  , { unidadId := "art-31", categoria := .no_operativa, resumen := "Declaración del derecho fundamental a la buena administración pública.", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Derecho de petición y obligación de respuesta motivada y oportuna.", funcionesAsociadas := ["respuestaPeticionValidaArt32"] }
  , { unidadId := "art-33", categoria := .no_operativa, resumen := "Garantía general declarativa del debido procedimiento administrativo.", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .definicion, resumen := "Definición de servicios públicos propios e impropios y acceso de las personas.", funcionesAsociadas := ["TipoServicioPublicoArt34", "titularidadPublicaServicioArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Deber de los servidores públicos de remover obstáculos al ejercicio pleno de derechos.", funcionesAsociadas := ["actuacionRemocionObstaculosArt35"] }
  , { unidadId := "art-36", categoria := .regla_derrotable, resumen := "Prohibición de exigir partidas actualizadas, partidas con cédula o documentos ya acreditados.", funcionesAsociadas := ["exigenciaDocumentoFormalValidaArt36"] }
  , { unidadId := "art-39", categoria := .no_operativa, resumen := "Deber general de respeto y cumplimiento al ordenamiento jurídico y autoridad legítima.", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Deberes de colaboración ciudadana, comparecencia y denuncia de corrupción.", funcionesAsociadas := ["cumpleDeberColaboracionArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Ámbito material del COA y exclusividad en impugnación administrativa y ejecución coactiva.", funcionesAsociadas := ["MateriaAmbitoCOAArt42", "regimenExclusivoCOAArt42"] }
  , { unidadId := "art-43", categoria := .regla_mixta, resumen := "Ámbito subjetivo del COA, régimen supletorio en empresas públicas y definición de persona.", funcionesAsociadas := ["sujetoComprendidoCOAArt43"] }
  , { unidadId := "art-44", categoria := .definicion, resumen := "Definición de Administración Pública conforme a los sectores públicos constitucionales.", funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Personalidad jurídica del Estado en derecho internacional e interno y divisiones centrales.", funcionesAsociadas := ["TipoEnteSectorPublicoArt46", "tienePersonalidadJuridicaInternaArt46"] }
  , { unidadId := "art-47", categoria := .regla_derrotable, resumen := "Representación legal por la máxima autoridad sin autorización superior salvo reserva legal.", funcionesAsociadas := ["representacionLegalMaximaAutoridadValidaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Representación jurisdiccional por el Procurador General del Estado en entes sin personería.", funcionesAsociadas := ["representadoPorPGEArt48"] }
  , { unidadId := "art-49", categoria := .definicion, resumen := "Definición de órgano administrativo como unidad básica cuyas competencias nacen de la ley.", funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .definicion, resumen := "Definición de entidad administrativa como conjunto de órganos con única misión institucional.", funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .regla_mixta, resumen := "Requisitos mínimos para la creación de órganos y entidades administrativos.", funcionesAsociadas := ["creacionOrganoValidaArt51"] }
  , { unidadId := "art-52", categoria := .regla_derrotable, resumen := "Prohibición de duplicación de competencias salvo supresión o restricción simultánea.", funcionesAsociadas := ["creacionSinDuplicacionArt52"] }
  , { unidadId := "art-53", categoria := .no_operativa, resumen := "Remisión normativa del régimen jurídico de los órganos colegiados.", funcionesAsociadas := [] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Integración de órganos colegiados en número impar y mínimo tres miembros.", funcionesAsociadas := ["minMiembrosOrganoColegiadoArt54", "integracionOrganoColegiadoValidaArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Competencias de órganos colegiados y prohibición absoluta de resolver impugnaciones.", funcionesAsociadas := ["decisionOrganoColegiadoValidaArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Organización mínima de órganos colegiados: presidente, vicepresidente y secretario.", funcionesAsociadas := ["organizacionColegiadoCompletaArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Derechos y deberes mínimos de los miembros de órganos colegiados.", funcionesAsociadas := ["garantiasMiembroColegiadoArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Quorum de instalación (mitad de miembros) y decisorio (mayoría simple de asistentes).", funcionesAsociadas := ["quorumInstalacionValidoArt58", "quorumDecisorioValidoArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Convocatoria de órganos colegiados con al menos un día de anticipación y orden del día.", funcionesAsociadas := ["diasAnticipacionConvocatoriaArt59", "convocatoriaColegiadoValidaArt59"] }
  , { unidadId := "art-60", categoria := .regla_derrotable, resumen := "Excepción de instalación en sesión extraordinaria (urgencia, negativa 3 meses, ausencia o unanimidad).", funcionesAsociadas := ["plazoNegativaConvocatoriaMesesArt60", "instalacionExtraordinariaValidaArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Registro técnico y razón de constancia de sesiones de órganos colegiados.", funcionesAsociadas := ["constanciaSesionCompletaArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Contenido mínimo y oportunidad de aprobación de las actas de sesiones.", funcionesAsociadas := ["actaColegiadoCompletaArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Exención de responsabilidad por voto contrario/abstención y término de 3 días para voto particular.", funcionesAsociadas := ["terminoVotoParticularDiasArt63", "exencionResponsabilidadVotoArt63", "votoParticularEnTerminoArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Validez de sesiones de órganos colegiados mediante medios electrónicos.", funcionesAsociadas := ["sesionElectronicaValidaArt64"] }
  , { unidadId := "art-65", categoria := .definicion, resumen := "Definición de competencia administrativa por materia, territorio, tiempo y grado.", funcionesAsociadas := [] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Distribución de competencias sin órgano especificado por parte de la máxima autoridad.", funcionesAsociadas := ["organoDeterminadoPorMaximaAutoridadArt66"] }
  , { unidadId := "art-67", categoria := .regla_mixta, resumen := "Alcance de competencias incluye lo necesario para el cumplimiento de funciones.", funcionesAsociadas := ["alcanceCompetenciaIncluyeNecesarioArt67"] }
  , { unidadId := "art-68", categoria := .regla_derrotable, resumen := "Irrenunciabilidad de la competencia salvo mecanismos de transferencia previstos en ley.", funcionesAsociadas := ["transferenciaCompetenciaPermitidaArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Delegación de competencias y gestión sin cesión de titularidad.", funcionesAsociadas := ["DestinatarioDelegacionArt69", "delegacionCompetenciaValidaArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Contenido mínimo del acto de delegación y publicación institucional.", funcionesAsociadas := ["contenidoDelegacionValidoArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Efectos de la delegación e imputación de decisiones adoptadas al delegante.", funcionesAsociadas := ["decisionImputadaADeleganteArt71"] }
  , { unidadId := "art-72", categoria := .regla_derrotable, resumen := "Prohibiciones de delegación de competencias reservadas, normativas, reclamos o subdelegación.", funcionesAsociadas := ["ObjetoDelegacionRestringidoArt72", "objetoDelegableArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Extinción de delegación e informe al nuevo titular dentro de 3 días tras cambio.", funcionesAsociadas := ["terminoInformeDelegacionDiasArt73", "delegacionVigenteArt73", "informeCambioTitularEnTerminoArt73"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Reglas de delegación de gestión por contrato a sujetos de derecho privado.", funcionesAsociadas := ["delegacionContratoPrivadoValidaArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Competencia para calificar excepcionalidad en sectores estratégicos y servicios públicos.", funcionesAsociadas := ["NivelAdministracionArt77", "autoridadCalificaExcepcionalidadValidaArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Alcance de la avocación por órgano superior con notificación previa a interesados.", funcionesAsociadas := ["avocacionValidaArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Avocación en órganos no jerárquicamente dependientes reservada al delegante.", funcionesAsociadas := ["avocacionNoJerarquicaValidaArt79"] }
  , { unidadId := "art-80", categoria := .regla_derrotable, resumen := "Irrecurribilidad autónoma de la avocación e impugnación conjunta con el acto.", funcionesAsociadas := ["impugnacionAvocacionPermitidaArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Procedencia de la suplencia únicamente en casos de ausencia temporal.", funcionesAsociadas := ["suplenciaProcedenteArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Procedencia de la subrogación por jerárquico inferior solo en casos legales.", funcionesAsociadas := ["subrogacionProcedenteArt82"] }
  , { unidadId := "art-83", categoria := .definicion, resumen := "Definición de descentralización hacia Gobiernos Autónomos Descentralizados.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .definicion, resumen := "Definición de desconcentración hacia niveles jerárquicamente dependientes.", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Resolución de conflictos de competencia con términos de 3 días para remisión y dirimencia.", funcionesAsociadas := ["terminoConflictoCompetenciaDiasArt85", "remisionIncompetenciaEnTerminoArt85", "resolucionConflictoCompetenciaArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Causales de excusa y recusación: 4to grado consanguinidad, 2do afinidad y 1 año laboral.", funcionesAsociadas := ["maxGradoConsanguinidadArt86", "maxGradoAfinidadArt86", "ventanaRelacionLaboralAniosArt86", "causalExcusaRecusacionArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Procedimiento de excusa: suspensión del plazo y resolución superior en 5 días.", funcionesAsociadas := ["terminoResolucionExcusaDiasArt87", "excusaEnTerminoArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Procedimiento de recusación: respuesta en 1 día y resolución superior en 3 días si niega.", funcionesAsociadas := ["terminoRespuestaRecusadoDiasArt88", "terminoResolucionRecusacionDiasArt88", "tramiteRecusacionEnTerminoArt88"] }
  , { unidadId := "art-89", categoria := .definicion, resumen := "Tipología de actuaciones administrativas e instrumentos excepcionales de derecho privado.", funcionesAsociadas := ["TipoActuacionAdministrativaArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Gobierno electrónico sujeto a integridad, inalterabilidad y derechos.", funcionesAsociadas := ["actuacionGobiernoElectronicoValidaArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Sede electrónica única bajo responsabilidad de integridad y seguridad de máxima autoridad.", funcionesAsociadas := ["sedeElectronicaValidaArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Obligación de publicar información electrónica sobre trámites y registros.", funcionesAsociadas := ["infoElectronicaCompletaArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Canales mínimos obligatorios de servicios electrónicos: presencial, electrónico y telefónico.", funcionesAsociadas := ["canalesServiciosElectronicosCompletosArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Emisión de actividad administrativa mediante certificados digitales de firma electrónica.", funcionesAsociadas := ["firmaElectronicaValidaArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Organización, conservación digitalizada e integración de archivos públicos.", funcionesAsociadas := ["gestionArchivoPublicoValidaArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Derechos de acceso, exclusión y trazabilidad de consulta en archivos públicos.", funcionesAsociadas := ["derechoAccesoArchivoArt96"] }
  , { unidadId := "art-97", categoria := .regla_derrotable, resumen := "Eficacia de copias de fedatarios y prohibición de exigir certificación salvo norma expresa.", funcionesAsociadas := ["requerimientoCertificacionPermitidoArt97"] }
  , { unidadId := "art-98", categoria := .definicion, resumen := "Definición legal del acto administrativo como declaración unilateral de efectos directos.", funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Cinco requisitos de validez del acto administrativo.", funcionesAsociadas := ["actoAdministrativoValidoArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Requisitos y coherencia lógica de la motivación del acto administrativo.", funcionesAsociadas := ["motivacionActoValidaArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Eficacia del acto administrativo condicionada a su notificación.", funcionesAsociadas := ["actoAdministrativoEficazArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Condiciones estrictas para la retroactividad del acto administrativo favorable.", funcionesAsociadas := ["retroactividadActoFavorablePermitidaArt102"] }
  , { unidadId := "art-103", categoria := .definicion, resumen := "Enumera las cinco causales de extinción del acto administrativo.", funcionesAsociadas := ["CausaExtincionActoArt103"] }
  , { unidadId := "art-104", categoria := .regla_derrotable, resumen := "Presunción de validez del acto administrativo mientras no se declare nulidad total o parcial.", funcionesAsociadas := ["presuncionValidezActoArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Causales taxativas de nulidad inconvalidable del acto administrativo.", funcionesAsociadas := ["CausalNulidadActoArt105", "actoAdministrativoNuloArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Declaración de nulidad de oficio o por solicitud de lesionado sin comparecencia previa.", funcionesAsociadas := ["legitimacionSolicitudNulidadArt106"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Inexigibilidad de cumplimiento y deber de oposición motivada frente a acto declarado nulo.", funcionesAsociadas := ["deberOposicionActoNuloArt108"] }
  , { unidadId := "art-109", categoria := .regla_derrotable, resumen := "Intransmisibilidad de nulidad parcial a partes independientes y conversión del acto nulo.", funcionesAsociadas := ["nulidadAfectaParteIndependienteArt109", "conversionActoNuloProcedeArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Convalidación íntegra de vicios subsanables con efectos retroactivos.", funcionesAsociadas := ["convalidacionActoValidaArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Improcedencia de convalidación de vicios subsanables y procedimiento nulo.", funcionesAsociadas := ["improcedenciaConvalidacionArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Oportunidad procesal para declarar la convalidación del acto administrativo.", funcionesAsociadas := ["oportunidadConvalidacionValidaArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Procedimiento convalidatorio e impugnación conjunta con el acto convalidado.", funcionesAsociadas := ["impugnacionConvalidacionValidaArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Cinco supuestos de convalidación por preclusión y determinación de su fecha.", funcionesAsociadas := ["SupuestoPreclusionArt114", "fechaConvalidacionPreclusionArt114"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Caducidad de potestad revocatoria de actos favorables a los 3 años desde notificación.", funcionesAsociadas := ["plazoCaducidadRevocatoriaAniosArt116", "potestadRevocatoriaCaducadaArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Competencia de máxima autoridad y trámite ordinario para revocatoria de actos favorables.", funcionesAsociadas := ["revocatoriaFavorableValidaArt117"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Competencia de máxima autoridad y trámite ordinario para revocatoria de actos desfavorables.", funcionesAsociadas := ["revocatoriaDesfavorableValidaArt119"] }
  , { unidadId := "art-120", categoria := .definicion, resumen := "Definición del acto de simple administración como declaración interna de efectos indirectos.", funcionesAsociadas := [] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Instrucciones u órdenes de servicio; su incumplimiento no afecta la validez del acto.", funcionesAsociadas := ["incumplimientoInstruccionAfectaValidezArt121"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Requerimiento de dictámenes o informes únicamente con habilitación expresa.", funcionesAsociadas := ["requerimientoDictamenValidoArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Alcance del dictamen o informe limitado a consulta, competencia y profesión.", funcionesAsociadas := ["alcanceDictamenValidoArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Contenido mínimo del dictamen o informe y conclusión inequívoca en dictámenes.", funcionesAsociadas := ["contenidoDictamenInformeValidoArt124"] }
  , { unidadId := "art-125", categoria := .definicion, resumen := "Definición del contrato administrativo y remisión a su ordenamiento específico.", funcionesAsociadas := [] }
  , { unidadId := "art-126", categoria := .regla_derrotable, resumen := "Solución de controversias contractuales por mediación y arbitraje según cláusula.", funcionesAsociadas := ["procedeMediacionOArbitrajeContratoArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Hecho administrativo e ilicitud de actuaciones materiales contrarias a silencio positivo.", funcionesAsociadas := ["hechoAdministrativoLicitoArt127"] }
  , { unidadId := "art-128", categoria := .definicion, resumen := "Definición del acto normativo de carácter administrativo con efectos generales.", funcionesAsociadas := [] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Potestad reglamentaria del Presidente sobre leyes formales y administración central.", funcionesAsociadas := ["competenciaReglamentariaPresidencialArt129"] }
  , { unidadId := "art-130", categoria := .regla_derrotable, resumen := "Competencia normativa interna de máximas autoridades y reserva legal frente a personas.", funcionesAsociadas := ["competenciaNormativaValidaArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Seis prohibiciones absolutas de la potestad normativa administrativa.", funcionesAsociadas := ["actoNormativoCumpleProhibicionesArt131"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Revisión de oficio de actos nulos y caducidad del procedimiento en 2 meses.", funcionesAsociadas := ["plazoCaducidadRevisionOficioMesesArt132", "revisionOficioCaducadaArt132"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Aclaraciones y rectificaciones en término/plazo de 3 días sin interrumpir recursos.", funcionesAsociadas := ["terminoAclaracionDiasArt133", "aclaracionEnTerminoArt133", "aclaracionInterrumpePlazosArt133"] }
  , { unidadId := "art-134", categoria := .regla_derrotable, resumen := "Ámbito de procedencia del Título I (excluye control de recursos públicos y Libro III).", funcionesAsociadas := ["TipoProcedimientoArt134", "procedimientoRegidoPorTituloIArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Dirección del procedimiento administrativo atribuida a la Administración Pública.", funcionesAsociadas := ["direccionProcedimientoAdminArt135"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Formularios obligatorios y prohibición de inadmitir precisiones complementarias.", funcionesAsociadas := ["admisionAnexosFormularioArt136"] }
  , { unidadId := "art-137", categoria := .regla_derrotable, resumen := "Audiencias facultativas sin afectar términos ni plazos y constancia en acta.", funcionesAsociadas := ["audienciaProcedimentalValidaArt137"] }
  , { unidadId := "art-138", categoria := .regla_derrotable, resumen := "Razón de recepción obligatoria salvo omisión del lugar de notificación y disponibilidad 24h/365d de registros electrónicos.", funcionesAsociadas := ["negativaRecepcionEscritoPermitidaArt138", "registroElectronicoDisponibleArt138"] }
  , { unidadId := "art-139", categoria := .regla_derrotable, resumen := "Impulso oficial y corrección de errores de derecho salvo pretensión o sancionador.", funcionesAsociadas := ["correccionErrorDerechoObligatoriaArt139"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coa_b1_organo_colegiado_nunca_resuelve_impugnacion_art55 :
    ∀ (inf : Bool), decisionOrganoColegiadoValidaArt55 inf true = false := by
  intro inf
  unfold decisionOrganoColegiadoValidaArt55
  simp

theorem thm_coa_b1_organo_colegiado_menor_3_o_par_invalido_art54 :
    ∀ (n : Nat),
      n < 3 ∨ n % 2 = 0 →
      integracionOrganoColegiadoValidaArt54 n = false := by
  intro n h
  unfold integracionOrganoColegiadoValidaArt54 minMiembrosOrganoColegiadoArt54
  simp only [decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

theorem thm_coa_b1_acto_no_notificado_es_ineficaz_art101 :
    actoAdministrativoEficazArt101 false = false := by
  rfl

theorem thm_coa_b1_convalidacion_parcial_prohibida_art110 :
    ∀ (sub dec : Bool), convalidacionActoValidaArt110 sub true dec = false := by
  intro sub dec
  unfold convalidacionActoValidaArt110
  simp

theorem thm_coa_b1_potestad_revocatoria_caduca_desde_3_anios_art116 :
    ∀ (a : Anios),
      a.valor ≥ 3 →
      potestadRevocatoriaCaducadaArt116 a = true := by
  intro a ha
  unfold potestadRevocatoriaCaducadaArt116 plazoCaducidadRevocatoriaAniosArt116
  simp only [decide_eq_true_eq]
  exact ha

theorem thm_coa_b1_revision_oficio_caduca_desde_2_meses_art132 :
    ∀ (m : Meses),
      m.valor ≥ 2 →
      revisionOficioCaducadaArt132 m = true := by
  intro m hm
  unfold revisionOficioCaducadaArt132 plazoCaducidadRevisionOficioMesesArt132
  simp only [decide_eq_true_eq]
  exact hm

theorem thm_coa_b1_aclaracion_nunca_interrumpe_plazos_art133 :
    ∀ (b : Bool), aclaracionInterrumpePlazosArt133 b = false := by
  intro b
  rfl

theorem thm_coa_b1_delegacion_subdelegacion_requiere_autorizacion_art72 :
    ∀ (aut : Bool),
      objetoDelegableArt72 .subdelegacionSinAutorizacionTitular aut = aut := by
  intro aut
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    actuacionCumpleEficienciaArt4 true false false = true ∧
    actuacionCumpleEficienciaArt4 true true false = false ∧
    facultadSuperiorJerarquicoArt6 true true = true ∧
    facultadSuperiorJerarquicoArt6 false true = false ∧
    actuacionPlanificadaValidaArt11 true true true = true ∧
    actuacionPlanificadaValidaArt11 true false true = false ∧
    canalEvaluacionHabilitadoArt13 true true = true ∧
    canalEvaluacionHabilitadoArt13 true false = false ∧
    actuacionJuridicaValidaArt14 true true = true ∧
    actuacionJuridicaValidaArt14 true false = false ∧
    responsabilidadEstatalYServidorArt15 true true = (true, true) ∧
    responsabilidadEstatalYServidorArt15 false false = (false, false) ∧
    actividadControlValidaArt20 true false = true ∧
    actividadControlValidaArt20 true true = false ∧
    decisionRacionalMotivadaArt23 true = true ∧
    decisionRacionalMotivadaArt23 false = false ∧
    manejoDatosIntimidadValidoArt24 true = true ∧
    manejoDatosIntimidadValidoArt24 false = false ∧
    cooperacionInformativaLealArt25 true true true = true ∧
    cooperacionInformativaLealArt25 true true false = false ∧
    intervieneNivelSuperiorSubsidiarioArt27 false false false = true ∧
    intervieneNivelSuperiorSubsidiarioArt27 true true false = false ∧
    negativaAsistenciaValidaArt28 false false true = true ∧
    negativaAsistenciaValidaArt28 false false false = false ∧
    sancionTipicaValidaArt29 true true false = true ∧
    sancionTipicaValidaArt29 true true true = false ∧
    aplicaNormaPosteriorSancionArt30 false true = true ∧
    aplicaNormaPosteriorSancionArt30 false false = false ∧
    respuestaPeticionValidaArt32 true true = true ∧
    respuestaPeticionValidaArt32 true false = false ∧
    titularidadPublicaServicioArt34 .servicioPublicoPropio = true ∧
    titularidadPublicaServicioArt34 .servicioPublicoImpropio = false ∧
    actuacionRemocionObstaculosArt35 true = true ∧
    actuacionRemocionObstaculosArt35 false = false ∧
    exigenciaDocumentoFormalValidaArt36 true true false false = true ∧
    exigenciaDocumentoFormalValidaArt36 true false false false = false ∧
    cumpleDeberColaboracionArt41 true true true true = true ∧
    cumpleDeberColaboracionArt41 true true false true = false ∧
    regimenExclusivoCOAArt42 .ejecucionCoactiva = true ∧
    regimenExclusivoCOAArt42 .procedimientoSancionador = false ∧
    sujetoComprendidoCOAArt43 true true false false = true ∧
    sujetoComprendidoCOAArt43 true true true false = false ∧
    tienePersonalidadJuridicaInternaArt46 .administracionCentral = true ∧
    tienePersonalidadJuridicaInternaArt46 .divisionFuncionalCentral = false ∧
    representacionLegalMaximaAutoridadValidaArt47 true false false = true ∧
    representacionLegalMaximaAutoridadValidaArt47 true true false = false ∧
    representadoPorPGEArt48 false = true ∧
    representadoPorPGEArt48 true = false ∧
    creacionOrganoValidaArt51 true true true false false = true ∧
    creacionOrganoValidaArt51 true true true true false = false ∧
    creacionSinDuplicacionArt52 true true = true ∧
    creacionSinDuplicacionArt52 true false = false := by
  decide

example :
    minMiembrosOrganoColegiadoArt54 = 3 ∧
    integracionOrganoColegiadoValidaArt54 1 = false ∧
    integracionOrganoColegiadoValidaArt54 2 = false ∧
    integracionOrganoColegiadoValidaArt54 3 = true ∧
    integracionOrganoColegiadoValidaArt54 4 = false ∧
    integracionOrganoColegiadoValidaArt54 5 = true ∧
    decisionOrganoColegiadoValidaArt55 true false = true ∧
    decisionOrganoColegiadoValidaArt55 true true = false ∧
    organizacionColegiadoCompletaArt56 true true true = true ∧
    organizacionColegiadoCompletaArt56 true false true = false ∧
    garantiasMiembroColegiadoArt57 true true true = true ∧
    garantiasMiembroColegiadoArt57 false true true = false ∧
    quorumInstalacionValidoArt58 0 0 = false ∧
    quorumInstalacionValidoArt58 4 1 = false ∧
    quorumInstalacionValidoArt58 4 2 = true ∧
    quorumInstalacionValidoArt58 3 1 = false ∧
    quorumInstalacionValidoArt58 3 2 = true ∧
    quorumDecisorioValidoArt58 0 0 = false ∧
    quorumDecisorioValidoArt58 4 2 = false ∧
    quorumDecisorioValidoArt58 4 3 = true ∧
    quorumDecisorioValidoArt58 3 1 = false ∧
    quorumDecisorioValidoArt58 3 2 = true ∧
    convocatoriaColegiadoValidaArt59 ⟨0⟩ true true = false ∧
    convocatoriaColegiadoValidaArt59 ⟨1⟩ true true = true ∧
    convocatoriaColegiadoValidaArt59 ⟨2⟩ true true = true ∧
    instalacionExtraordinariaValidaArt60 true false false false true false ⟨2⟩ = false ∧
    instalacionExtraordinariaValidaArt60 true false false false true false ⟨3⟩ = true ∧
    instalacionExtraordinariaValidaArt60 true false false false true false ⟨4⟩ = true ∧
    constanciaSesionCompletaArt61 true true = true ∧
    constanciaSesionCompletaArt61 true false = false ∧
    actaColegiadoCompletaArt62 true true true true true true = true ∧
    actaColegiadoCompletaArt62 true true true true true false = false ∧
    exencionResponsabilidadVotoArt63 false true = true ∧
    exencionResponsabilidadVotoArt63 false false = false ∧
    votoParticularEnTerminoArt63 ⟨2⟩ = true ∧
    votoParticularEnTerminoArt63 ⟨3⟩ = true ∧
    votoParticularEnTerminoArt63 ⟨4⟩ = false ∧
    sesionElectronicaValidaArt64 true true = true ∧
    sesionElectronicaValidaArt64 false true = false ∧
    organoDeterminadoPorMaximaAutoridadArt66 false true = true ∧
    organoDeterminadoPorMaximaAutoridadArt66 false false = false ∧
    alcanceCompetenciaIncluyeNecesarioArt67 false true = true ∧
    alcanceCompetenciaIncluyeNecesarioArt67 false false = false ∧
    transferenciaCompetenciaPermitidaArt68 true false = true ∧
    transferenciaCompetenciaPermitidaArt68 true true = false ∧
    delegacionCompetenciaValidaArt69 .organoOtraAdminConCoordinacion true false = true ∧
    delegacionCompetenciaValidaArt69 .organoOtraAdminConCoordinacion false false = false ∧
    contenidoDelegacionValidoArt70 true true true true = true ∧
    contenidoDelegacionValidoArt70 true false true true = false ∧
    decisionImputadaADeleganteArt71 true = true ∧
    decisionImputadaADeleganteArt71 false = false ∧
    objetoDelegableArt72 .competenciaOrdinariaDelegable false = true ∧
    objetoDelegableArt72 .disposicionCaracterGeneral true = false ∧
    delegacionVigenteArt73 false false = true ∧
    delegacionVigenteArt73 true false = false ∧
    informeCambioTitularEnTerminoArt73 ⟨2⟩ = true ∧
    informeCambioTitularEnTerminoArt73 ⟨3⟩ = true ∧
    informeCambioTitularEnTerminoArt73 ⟨4⟩ = false := by
  decide

example :
    delegacionContratoPrivadoValidaArt76 true true true = true ∧
    delegacionContratoPrivadoValidaArt76 false true true = false ∧
    autoridadCalificaExcepcionalidadValidaArt77 .administracionCentral false true false = true ∧
    autoridadCalificaExcepcionalidadValidaArt77 .gobiernoAutonomoDescentralizado false true false = false ∧
    avocacionValidaArt78 true true = true ∧
    avocacionValidaArt78 true false = false ∧
    avocacionNoJerarquicaValidaArt79 true = true ∧
    avocacionNoJerarquicaValidaArt79 false = false ∧
    impugnacionAvocacionPermitidaArt80 false true = true ∧
    impugnacionAvocacionPermitidaArt80 true true = false ∧
    suplenciaProcedenteArt81 true true = true ∧
    suplenciaProcedenteArt81 false true = false ∧
    subrogacionProcedenteArt82 true true = true ∧
    subrogacionProcedenteArt82 true false = false ∧
    remisionIncompetenciaEnTerminoArt85 ⟨2⟩ true = true ∧
    remisionIncompetenciaEnTerminoArt85 ⟨3⟩ true = true ∧
    remisionIncompetenciaEnTerminoArt85 ⟨4⟩ true = false ∧
    resolucionConflictoCompetenciaArt85 false true false ⟨3⟩ = (.superiorComun, true) ∧
    resolucionConflictoCompetenciaArt85 false true false ⟨4⟩ = (.superiorComun, false) ∧
    resolucionConflictoCompetenciaArt85 false false false ⟨1⟩ = (.tribunalContenciosoCOGEP, true) ∧
    causalExcusaRecusacionArt86 0 0 ⟨5⟩ false false false false false = false ∧
    causalExcusaRecusacionArt86 1 0 ⟨5⟩ false false false false false = true ∧
    causalExcusaRecusacionArt86 4 0 ⟨5⟩ false false false false false = true ∧
    causalExcusaRecusacionArt86 5 0 ⟨5⟩ false false false false false = false ∧
    causalExcusaRecusacionArt86 0 1 ⟨5⟩ false false false false false = true ∧
    causalExcusaRecusacionArt86 0 2 ⟨5⟩ false false false false false = true ∧
    causalExcusaRecusacionArt86 0 3 ⟨5⟩ false false false false false = false ∧
    causalExcusaRecusacionArt86 0 0 ⟨0⟩ true false false false false = true ∧
    causalExcusaRecusacionArt86 0 0 ⟨1⟩ true false false false false = true ∧
    causalExcusaRecusacionArt86 0 0 ⟨2⟩ true false false false false = false ∧
    excusaEnTerminoArt87 true true ⟨4⟩ = true ∧
    excusaEnTerminoArt87 true true ⟨5⟩ = true ∧
    excusaEnTerminoArt87 true true ⟨6⟩ = false ∧
    tramiteRecusacionEnTerminoArt88 ⟨0⟩ true ⟨0⟩ = true ∧
    tramiteRecusacionEnTerminoArt88 ⟨1⟩ true ⟨0⟩ = true ∧
    tramiteRecusacionEnTerminoArt88 ⟨2⟩ true ⟨0⟩ = false ∧
    tramiteRecusacionEnTerminoArt88 ⟨1⟩ false ⟨2⟩ = true ∧
    tramiteRecusacionEnTerminoArt88 ⟨1⟩ false ⟨3⟩ = true ∧
    tramiteRecusacionEnTerminoArt88 ⟨1⟩ false ⟨4⟩ = false := by
  decide

example :
    actuacionGobiernoElectronicoValidaArt90 true true true = true ∧
    actuacionGobiernoElectronicoValidaArt90 true false true = false ∧
    sedeElectronicaValidaArt91 true true true true = true ∧
    sedeElectronicaValidaArt91 false true true true = false ∧
    infoElectronicaCompletaArt92 true true = true ∧
    infoElectronicaCompletaArt92 true false = false ∧
    canalesServiciosElectronicosCompletosArt93 true true true = true ∧
    canalesServiciosElectronicosCompletosArt93 true false true = false ∧
    firmaElectronicaValidaArt94 true = true ∧
    firmaElectronicaValidaArt94 false = false ∧
    gestionArchivoPublicoValidaArt95 true true true = true ∧
    gestionArchivoPublicoValidaArt95 true true false = false ∧
    derechoAccesoArchivoArt96 true true true = true ∧
    derechoAccesoArchivoArt96 false true true = false ∧
    requerimientoCertificacionPermitidoArt97 true = true ∧
    requerimientoCertificacionPermitidoArt97 false = false ∧
    actoAdministrativoValidoArt99 true true true true true = true ∧
    actoAdministrativoValidoArt99 true true true true false = false ∧
    motivacionActoValidaArt100 true true true true true = true ∧
    motivacionActoValidaArt100 true true true false true = false ∧
    actoAdministrativoEficazArt101 true = true ∧
    actoAdministrativoEficazArt101 false = false ∧
    retroactividadActoFavorablePermitidaArt102 true false true = true ∧
    retroactividadActoFavorablePermitidaArt102 true true true = false ∧
    presuncionValidezActoArt104 false = true ∧
    presuncionValidezActoArt104 true = false ∧
    actoAdministrativoNuloArt105 .contrarioSilencioPositivo = true ∧
    actoAdministrativoNuloArt105 .ningunaCausalNulidad = false ∧
    legitimacionSolicitudNulidadArt106 true false = true ∧
    legitimacionSolicitudNulidadArt106 false false = false ∧
    deberOposicionActoNuloArt108 true true = true ∧
    deberOposicionActoNuloArt108 true false = false ∧
    nulidadAfectaParteIndependienteArt109 true = true ∧
    nulidadAfectaParteIndependienteArt109 false = false ∧
    conversionActoNuloProcedeArt109 true true = true ∧
    conversionActoNuloProcedeArt109 true false = false ∧
    convalidacionActoValidaArt110 true false true = true ∧
    convalidacionActoValidaArt110 true true true = false ∧
    improcedenciaConvalidacionArt111 false false false false true = true ∧
    improcedenciaConvalidacionArt111 false false false false false = false ∧
    oportunidadConvalidacionValidaArt112 true false = true ∧
    oportunidadConvalidacionValidaArt112 false false = false ∧
    impugnacionConvalidacionValidaArt113 true true = true ∧
    impugnacionConvalidacionValidaArt113 false true = false ∧
    fechaConvalidacionPreclusionArt114 .actoCausaEstadoViaAdmin = .fechaCausaEstado ∧
    fechaConvalidacionPreclusionArt114 .expedicionActoSinAlegarVicio = .fechaExpedicionActo := by
  decide

example :
    potestadRevocatoriaCaducadaArt116 ⟨2⟩ = false ∧
    potestadRevocatoriaCaducadaArt116 ⟨3⟩ = true ∧
    potestadRevocatoriaCaducadaArt116 ⟨4⟩ = true ∧
    revocatoriaFavorableValidaArt117 true true = true ∧
    revocatoriaFavorableValidaArt117 false true = false ∧
    revocatoriaDesfavorableValidaArt119 true true = true ∧
    revocatoriaDesfavorableValidaArt119 true false = false ∧
    incumplimientoInstruccionAfectaValidezArt121 true = false ∧
    requerimientoDictamenValidoArt122 true = true ∧
    requerimientoDictamenValidoArt122 false = false ∧
    alcanceDictamenValidoArt123 true true true = true ∧
    alcanceDictamenValidoArt123 true false true = false ∧
    contenidoDictamenInformeValidoArt124 true true true true true = true ∧
    contenidoDictamenInformeValidoArt124 true true true true false = false ∧
    procedeMediacionOArbitrajeContratoArt126 true = true ∧
    procedeMediacionOArbitrajeContratoArt126 false = false ∧
    hechoAdministrativoLicitoArt127 false = true ∧
    hechoAdministrativoLicitoArt127 true = false ∧
    competenciaReglamentariaPresidencialArt129 true = true ∧
    competenciaReglamentariaPresidencialArt129 false = false ∧
    competenciaNormativaValidaArt130 true false false = true ∧
    competenciaNormativaValidaArt130 false true false = false ∧
    competenciaNormativaValidaArt130 false true true = true ∧
    actoNormativoCumpleProhibicionesArt131 false false false false false false = true ∧
    actoNormativoCumpleProhibicionesArt131 false false false false true false = false ∧
    revisionOficioCaducadaArt132 ⟨1⟩ = false ∧
    revisionOficioCaducadaArt132 ⟨2⟩ = true ∧
    revisionOficioCaducadaArt132 ⟨3⟩ = true ∧
    aclaracionEnTerminoArt133 ⟨2⟩ false = true ∧
    aclaracionEnTerminoArt133 ⟨3⟩ false = true ∧
    aclaracionEnTerminoArt133 ⟨4⟩ false = false ∧
    aclaracionEnTerminoArt133 ⟨1⟩ true = false ∧
    aclaracionInterrumpePlazosArt133 true = false ∧
    procedimientoRegidoPorTituloIArt134 .procedimientoAdministrativoGeneral = true ∧
    procedimientoRegidoPorTituloIArt134 .controlRecursosPublicos = false ∧
    direccionProcedimientoAdminArt135 true = true ∧
    direccionProcedimientoAdminArt135 false = false ∧
    admisionAnexosFormularioArt136 true = true ∧
    admisionAnexosFormularioArt136 false = false ∧
    audienciaProcedimentalValidaArt137 false true = true ∧
    audienciaProcedimentalValidaArt137 true true = false ∧
    negativaRecepcionEscritoPermitidaArt138 false = true ∧
    negativaRecepcionEscritoPermitidaArt138 true = false ∧
    registroElectronicoDisponibleArt138 23 365 = false ∧
    registroElectronicoDisponibleArt138 24 365 = true ∧
    registroElectronicoDisponibleArt138 25 365 = false ∧
    registroElectronicoDisponibleArt138 24 364 = false ∧
    registroElectronicoDisponibleArt138 24 366 = true ∧
    correccionErrorDerechoObligatoriaArt139 false false = true ∧
    correccionErrorDerechoObligatoriaArt139 false true = false := by
  decide

end LeyesEc.Fase7B.NivelA.COA.Bloque01
