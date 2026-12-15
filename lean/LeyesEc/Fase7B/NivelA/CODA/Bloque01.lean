import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.CODA.Bloque01

Formalización granular integral de las 85 unidades del Bloque01 del
**Código Orgánico del Ambiente (CODA)**
(`codigo-organico-del-ambiente`):
- Libro Preliminar: Ámbito obligatorio, derechos, deberes, responsabilidades estatales y
  régimen de responsabilidad ambiental objetiva (Arts. 2–8, 10–11)
- Libro I: Sistema Nacional Descentralizado de Gestión Ambiental, instrumentos (SUIA,
  educación ambiental, fondos), facultades de la Autoridad Ambiental Nacional y de los
  GAD provinciales, municipales/metropolitanos y parroquiales (Arts. 12–28)
- Libro II, Títulos I–IV (Cap. I): Conservación de la biodiversidad in situ y ex situ,
  Sistema Nacional de Áreas Protegidas (subsistemas estatal, GAD, comunitario y privado,
  regla de 5 años de posesión para legalización y prohibición a extranjeros, prohibición de
  minería metálica en áreas protegidas, centros urbanos y zonas intangibles), áreas especiales,
  servidumbres ecológicas, Geoparques Mundiales UNESCO, especies exóticas, prohibición de caza
  y separación de recursos genéticos (Arts. 29–72).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.CODA.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-del-ambiente"
def codigoPadre : String := "CODA"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18"
  , "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26"
  , "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34"
  , "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42"
  , "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58"
  , "art-59", "art-60", "art-61", "art-62", "art-63", "art-63a", "art-63b", "art-63c"
  , "art-63d", "art-63e", "art-63f", "art-63g", "art-63h", "art-63i", "art-63j", "art-63k"
  , "art-63l", "art-63m", "art-63n", "art-63o", "art-64", "art-65", "art-66", "art-67"
  , "art-68", "art-69", "art-70", "art-71", "art-72"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive DerechoAmbienteSanoArt5 where
  | conservacionPatrimonioNatural
  | manejoEcosistemasFragiles
  | intangibilidadSNAP
  | conservacionRecursosHidricos
  | conservacionUsoSostenibleSuelo
  | prevencionControlReparacionDanos
  | evaluacionImpactoTodasFases
  | tecnologiasLimpiasYAlternativas
  | biotecnologiaConBioseguridad
  | participacionEnDecisionesAmbientales
  | politicasYGarantiasDerecho
  | mitigacionYAdaptacionClimatica
  deriving DecidableEq, Repr, BEq

inductive FacultadCompetenciaAmbientalArt14 where
  | rectoria
  | planificacion
  | regulacion
  | control
  | gestion
  deriving DecidableEq, Repr, BEq

inductive InstrumentoGestionAmbientalArt15 where
  | educacionAmbiental
  | investigacionAmbiental
  | participacionCiudadana
  | sistemaUnicoInformacionAmbiental
  | fondosGestionAmbiental
  | sistemaNacionalAreasProtegidas
  | regimenForestalNacional
  | sistemaUnicoManejoAmbiental
  | incentivosAmbientales
  | otrosInstrumentos
  deriving DecidableEq, Repr, BEq

inductive AmbitoEducacionAmbientalArt16 where
  | formal
  | noFormal
  | informal
  deriving DecidableEq, Repr, BEq

inductive MecanismoParticipacionAmbientalArt18 where
  | consejoCiudadanoSectorial
  | consejosConsultivosLocales
  deriving DecidableEq, Repr, BEq

inductive ObjetoFondoNacionalGestionArt21 where
  | investigacionConservacionBiodiversidad
  | serviciosAmbientales
  | reparacionIntegralDanos
  | mitigacionAdaptacionClimatica
  | incentivosAmbientales
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoFondoArt22 where
  | asignacionPresupuestariaExclusiva
  | tasasConveniosAutorizacionesConcesiones
  | serviciosAmbientalesEcosistemas
  | usosBienesServiciosAsignados
  | multasDecomisosSancionatorios
  | cooperacionYDonaciones
  | creditosNacionalesEInternacionales
  | otrasAjustadasAGestionAmbiental
  deriving DecidableEq, Repr, BEq

inductive MecanismoConservacionInSituArt36 where
  | sistemaNacionalAreasProtegidas
  | areasEspecialesConservacion
  | gestionPaisajesNaturales
  | otrosAutoridadAmbiental
  deriving DecidableEq, Repr, BEq

inductive CategoriaSNAPArt41 where
  | parqueNacional
  | refugioVidaSilvestre
  | reservaProduccionFauna
  | areaNacionalRecreacion
  | reservaMarina
  deriving DecidableEq, Repr, BEq

inductive SubsistemaSNAPArt37 where
  | estatal
  | autonomoDescentralizado
  | comunitario
  | privado
  deriving DecidableEq, Repr, BEq

inductive HerramientaGestionSNAPArt42 where
  | planEstrategicoSNAP
  | planesDeManejo
  | planesGestionOperativa
  | evaluacionesEfectividadManejo
  | estrategiasSostenibilidadFinanciera
  | otrasAutoridadAmbiental
  deriving DecidableEq, Repr, BEq

inductive ZonaSensibilidadExtractivaArt54 where
  | areaProtegidaSNAP
  | zonaIntangible
  | centroUrbano
  | otraZonaPermitida
  deriving DecidableEq, Repr, BEq

inductive ActividadExtractivaArt54 where
  | hidrocarburos
  | mineriaNoMetalica
  | explotacionForestal
  | mineriaMetalica
  deriving DecidableEq, Repr, BEq

inductive TipoAreaEspecialBiodiversidadArt56 where
  | sitioInstrumentoInternacional
  | zonaAmortiguamientoAmbiental
  | corredorConectividad
  | servidumbreEcologica
  deriving DecidableEq, Repr, BEq

inductive CriterioGestionPaisajesArt63 where
  | integracionPaisajes
  | representatividadEcosistemica
  | bioseguridad
  | conectividadBiologica
  | integridadPaisajes
  deriving DecidableEq, Repr, BEq

inductive CriterioEspecieExSituArt65 where
  | poblacionReducidaODistribucionRestringida
  | importanciaCientificaEconomicaMedicinal
  | aptaCrianzaCultivoMejoramiento
  | objetoSeleccionDomesticacionGermoplasma
  | funcionClaveCadenaTrofica
  | noReintroducibleAlMedioNatural
  | utilidadControlBiologico
  | otraDeterminadaPorAAN
  deriving DecidableEq, Repr, BEq

inductive MedioConservacionExSituArt66 where
  | vivero
  | jardinBotanico
  | zoologico
  | centroCriaReproduccionSostenible
  | centroRescateRehabilitacion
  | bancoGermoplasma
  | acuario
  | otroEstablecidoAAN
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 2 CODA: obligatoriedad para sujetos en territorio nacional y sujeción ambiental
    de recursos naturales no renovables y actividades productivas. -/
def sujetoObligadoCODAArt2 (enTerritorioNacional gestionAmbientalDeRecursoOActividad : Bool) : Bool :=
  enTerritorioNacional || gestionAmbientalDeRecursoOActividad

/-- Art. 5 CODA: obligación de toda obra, proyecto o actividad en todas sus fases de
    sujetarse al procedimiento de evaluación de impacto ambiental (num. 7). -/
def obraSujetaEvaluacionImpactoArt5 (_esObraProyectoOActividad : Bool) : Bool :=
  true

/-- Art. 7 CODA: deberes de interés público del Estado y personas (uso racional,
    protección, prevención/reparación y denuncia de actividad contaminante). -/
def deberesAmbientalesCumplidosArt7
    (usoRacionalYSostenible prevencionOReparacionIntegral informaActividadContaminante : Bool) : Bool :=
  usoRacionalYSostenible && prevencionOReparacionIntegral && informaActividadContaminante

/-- Art. 8 CODA: responsabilidades estatales de tutela efectiva, consulta ambiental a la
    comunidad e integración de planificación y ordenamiento territorial. -/
def autorizacionEstatalConConsultaYOTArt8
    (afectaAlAmbiente consultadaAComunidad ampliaYOportuna integradaConOT : Bool) : Bool :=
  (!afectaAlAmbiente || (consultadaAComunidad && ampliaYOportuna)) && integradaConOT

/-- Art. 10 CODA: obligación jurídica del Estado, personas y colectivos de responder por
    daños o impactos ambientales causados. -/
def obligadoResponderPorDanoAmbientalArt10 (causoDanoOImpactoAmbiental : Bool) : Bool :=
  causoDanoOImpactoAmbiental

/-- Art. 11 CODA: responsabilidad objetiva por daño ambiental (independiente de dolo, culpa o
    negligencia) y obligación de mantener sistema de control ambiental permanente. -/
def existeResponsabilidadObjetivaArt11
    (causoDanoAmbiental _tieneDolo _tieneCulpa _tieneNegligencia : Bool) : Bool :=
  causoDanoAmbiental

def controlPermanenteOperadorValidoArt11 (sistemaControlPermanente medidasPreventivas : Bool) : Bool :=
  sistemaControlPermanente && medidasPreventivas

/-- Art. 12 CODA: aplicación obligatoria de principios del CODA aun por entidades estatales
    sin competencia ambiental y ejercicio supletorio por GAD no acreditados. -/
def aplicacionObligatoriaEntidadEstatalArt12 (_tieneCompetenciaAmbiental : Bool) : Bool :=
  true

/-- Art. 16 CODA: educación ambiental obligatoria como eje transversal; educación formal sujeta
    a estándares y currículos bajo rectoría educativa en articulación con AAN. -/
def educacionAmbientalValidaArt16
    (a : AmbitoEducacionAmbientalArt16) (enInstrumentoCurricular articuladaAENyAAN : Bool) : Bool :=
  match a with
  | .formal => enInstrumentoCurricular && articuladaAENyAAN
  | .noFormal => articuladaAENyAAN
  | .informal => articuladaAENyAAN

/-- Art. 17 CODA: deber estatal de mantener datos científicos y técnicos actualizados
    permanentemente sobre biodiversidad y ambiente. -/
def datosBiodiversidadConformesArt17 (actualizadosPermanentemente compiladosPorAAN : Bool) : Bool :=
  actualizadosPermanentemente && compiladosPorAAN

/-- Art. 19 CODA: Sistema Único de Información Ambiental como herramienta informática
    pública y obligatoria para regularización ambiental nacional y provisión cartográfica. -/
def regularizacionAmbientalEnSUIAArt19 (registradoEnSUIA proveeCartografiaDefensa : Bool) : Bool :=
  registradoEnSUIA && proveeCartografiaDefensa

/-- Art. 20 CODA: proyectos ambientales ejecutados con fondos privados requieren registro y
    autorización ante la Autoridad Ambiental Nacional. -/
def proyectoFondoPrivadoValidoArt20
    (ejecutadoConFondosPrivados registradoAnteAAN tieneAutorizacion : Bool) : Bool :=
  !ejecutadoConFondosPrivados || (registradoAnteAAN && tieneAutorizacion)

/-- Art. 23 CODA: designación del Ministerio del Ambiente como Autoridad Ambiental Nacional
    rectora y coordinadora del SNDGA. -/
def esAutoridadRectoraSNDGAArt23 (esAutoridadAmbientalNacional : Bool) : Bool :=
  esAutoridadAmbientalNacional

/-- Art. 24 CODA: atribuciones de la Autoridad Ambiental Nacional (política, acreditación,
    autorizaciones, declaratorias SNAP, listas de amenaza, potestad sancionatoria/coactiva). -/
def actoRectorAANCompetenteArt24 (emitidoPorAAN enMarcoCompetencias : Bool) : Bool :=
  emitidoPorAAN && enMarcoCompetencias

/-- Art. 25 CODA: sujeción de los GAD al control y seguimiento de la AAN para acreditación. -/
def gadHabilitadoAcreditacionArt25 (sujetoAControlYSeguimientoAAN : Bool) : Bool :=
  sujetoAControlYSeguimientoAAN

/-- Art. 26 CODA: facultades ambientales de GAD Provinciales en áreas rurales; normar y
    sancionar contaminación requiere acreditación ante SUMA y reporte anual a AEN/AAN. -/
def gadProvincialFacultadValidaArt26
    (enAreaRural requiereNormarOSancionar acreditadoSUMA reporteAnualPresentado : Bool) : Bool :=
  enAreaRural && (!requiereNormarOSancionar || acreditadoSUMA) && reporteAnualPresentado

/-- Art. 27 CODA: facultades de GAD Metropolitanos/Municipales; prohibición absoluta de
    descargar aguas residuales en cuerpos de agua (num. 17) y ámbito urbano si provincial
    ostenta competencia. -/
def gadMunicipalActuacionValidaArt27
    (descargaAguasResidualesEnCuerpoAgua provincialTieneCompetencia enZonaUrbana
     requiereNormarOSancionar acreditadoSUMA : Bool) : Bool :=
  !descargaAguasResidualesEnCuerpoAgua &&
  (!provincialTieneCompetencia || enZonaUrbana) &&
  (!requiereNormarOSancionar || acreditadoSUMA)

/-- Art. 28 CODA: facultades de GAD Parroquiales Rurales articuladas con planes superiores y
    reporte anual de programas de educación ambiental. -/
def gadParroquialActuacionValidaArt28 (articuladaConPlanSuperior reporteAnualPresentado : Bool) : Bool :=
  articuladaConPlanSuperior && reporteAnualPresentado

/-- Art. 31 CODA: selección de modalidad de conservación in situ o ex situ según ecología,
    endemismo y amenaza conforme política de AAN. -/
def modalidadConservacionValidaArt31
    (consideraEcologiaEndemismoAmenaza conformePoliticaAAN : Bool) : Bool :=
  consideraEcologiaEndemismoAmenaza && conformePoliticaAAN

/-- Art. 32 CODA: regulación científica de actividades sobre vida silvestre con mecanismos de
    rastreo y monitoreo de la biodiversidad. -/
def investigacionVidaSilvestreValidaArt32
    (autorizadaPorEnteCienciaYTecnologia conRastreoYMonitoreo : Bool) : Bool :=
  autorizadaPorEnteCienciaYTecnologia && conRastreoYMonitoreo

/-- Art. 34 CODA: obligaciones y condiciones fijadas por la AAN en planes de manejo para
    conservación, uso sostenible y recuperación de espacios degradados. -/
def planManejoAANValidoArt34 (establecidoPorAAN garantizaConservacionYRecuperacion : Bool) : Bool :=
  establecidoPorAAN && garantizaConservacionYRecuperacion

/-- Art. 35 CODA: prohibición general de extracción de especies de vida silvestre de su hábitat
    natural, salvo investigación, repoblación de amenazadas, subsistencia y prácticas medicinales. -/
def extraccionVidaSilvestrePermitidaArt35
    (paraInvestigacion paraRepoblacionAmenazada usoSubsistenciaOMedicinal : Bool) : Bool :=
  paraInvestigacion || paraRepoblacionAmenazada || usoSubsistenciaOMedicinal

/-- Art. 37 CODA: prohibición de fraccionar la declaratoria de un área protegida; excepción para
    enajenación o fraccionamiento de tierras de propietarios o posesionarios anteriores a la
    declaratoria, sujeto en tierras comunitarias a restricciones constitucionales. -/
def fraccionamientoEnAreaProtegidaPermitidoArt37
    (fraccionaDeclaratoriaSNAP esPropietarioOPosesionarioAnterior
     esTierraComunitaria cumpleRestriccionConstitucional : Bool) : Bool :=
  if fraccionaDeclaratoriaSNAP then false
  else esPropietarioOPosesionarioAnterior && (!esTierraComunitaria || cumpleRestriccionConstitucional)

/-- Art. 40 CODA: criterios para declaratoria de áreas protegidas (escasa representatividad,
    ecosistema frágil, especie amenazada/endémica, servicios ecosistémicos, valor cultural). -/
def cumpleCriterioDeclaratoriaSNAPArt40
    (escasaRepresentatividad ecosistemaFragil especieAmenazadaOEndemica
     generaServiciosEcosistemicos valorCulturalOEspiritual : Bool) : Bool :=
  escasaRepresentatividad || ecosistemaFragil || especieAmenazadaOEndemica ||
  generaServiciosEcosistemicos || valorCulturalOEspiritual

/-- Art. 43 CODA: subsistema estatal del SNAP: integración inmediata en OT de GAD y sujeción
    de propiedades privadas anteriores a plan de manejo y zonificación. -/
def gestionSubsistemaEstatalValidaArt43
    (incorporadaInmediatamenteEnOT propiedadPrivadaAnterior cumplePlanYZonificacion : Bool) : Bool :=
  incorporadaInmediatamenteEnOT && (!propiedadPrivadaAnterior || cumplePlanYZonificacion)

/-- Art. 44 CODA: subsistema autónomo descentralizado del SNAP: declaratoria por AAN y
    administración/financiamiento por el GAD respectivo. -/
def gestionSubsistemaGADValidaArt44
    (declaradaPorAAN administradaYFinanciadaPorGAD propiedadPrivadaCumplePlan : Bool) : Bool :=
  declaradaPorAAN && administradaYFinanciadaPorGAD && propiedadPrivadaCumplePlan

/-- Art. 45 CODA: subsistema comunitario del SNAP: declaratoria por AAN y administración de
    actividades del plan de manejo por comuna, comunidad, pueblo o nacionalidad. -/
def gestionSubsistemaComunitarioValidaArt45
    (declaradaPorAAN administradaPorComunaOPueblo conformePlanManejo : Bool) : Bool :=
  declaradaPorAAN && administradaPorComunaOPueblo && conformePlanManejo

/-- Art. 46 CODA: subsistema privado del SNAP: declaratoria por AAN y administración de
    actividades del plan de manejo por propietarios privados. -/
def gestionSubsistemaPrivadoValidaArt46
    (declaradaPorAAN administradaPorPropietarios conformePlanManejo : Bool) : Bool :=
  declaradaPorAAN && administradaPorPropietarios && conformePlanManejo

/-- Art. 47 CODA: delegación de administración únicamente en subsistemas estatal y GAD, bajo
    criterios de AAN y garantía de objetivos constitucionales. -/
def delegacionAdministracionSNAPValidaArt47
    (sub : SubsistemaSNAPArt37) (cumpleCriteriosAAN garantizaObjetivosConstitucionales : Bool) : Bool :=
  match sub with
  | .estatal => cumpleCriteriosAAN && garantizaObjetivosConstitucionales
  | .autonomoDescentralizado => cumpleCriteriosAAN && garantizaObjetivosConstitucionales
  | .comunitario => false
  | .privado => false

/-- Art. 48 CODA: aprovechamiento sostenible por comunas/pueblos en SNAP para usos tradicionales,
    artesanales ancestrales y subsistencia conforme plan de manejo y zonificación. -/
def aprovechamientoTradicionalSNAPValidoArt48
    (usoTradicionalOSubsistencia conformePlanCategoriaYZonificacion : Bool) : Bool :=
  usoTradicionalOSubsistencia && conformePlanCategoriaYZonificacion

/-- Art. 49 CODA: prohibición absoluta de invasión u ocupación ilegal con cualquier fin en
    áreas incorporadas al SNAP. -/
def ocupacionAreaProtegidaLicitaArt49 (esInvasionUOcupacionIlegal : Bool) : Bool :=
  !esInvasionUOcupacionIlegal

/-- Art. 50 CODA: régimen de propiedad y posesión en SNAP y Patrimonio Forestal Nacional:
    excepción a prohibición de ingreso para legalización exige ocupación material de buena fe,
    sin violencia ni clandestinidad, por período ininterrumpido no menor a `5` años antes de
    la declaratoria o posesión ancestral; prohibición absoluta a extranjeros. -/
def minAniosOcupacionLegalizacionArt50 : Anios := ⟨5⟩

def legalizacionTierrasSNAPValidaArt50
    (esExtranjero ocupacionBuenaFeSinViolenciaNiClandestinidad : Bool)
    (aniosOcupacionIninterrumpidaPrevia : Anios) (esPosesionAncestral : Bool) : Bool :=
  if esExtranjero then false
  else
    esPosesionAncestral ||
    (ocupacionBuenaFeSinViolenciaNiClandestinidad &&
      decide (aniosOcupacionIninterrumpidaPrevia.valor ≥ minAniosOcupacionLegalizacionArt50.valor))

def obraComunitariaSNAPValidaArt50
    (paraSaludEducacionOEcoturismo afectaFuncionalidadOConservacion conformePlanYZonificacion tieneAutorizacionAAN : Bool) : Bool :=
  paraSaludEducacionOEcoturismo && !afectaFuncionalidadOConservacion &&
  conformePlanYZonificacion && tieneAutorizacionAAN

/-- Art. 51 CODA: registro nacional de áreas protegidas, notificación a 5 entidades competentes
    e inscripción en el Registro de la Propiedad cantonal. -/
def registroAreaProtegidaCompletoArt51
    (registradoEnRNAP notificoAgriculturaAguaTurismoGadCatastro inscritoRegistroPropiedadCantonal : Bool) : Bool :=
  registradoEnRNAP && notificoAgriculturaAguaTurismoGadCatastro && inscritoRegistroPropiedadCantonal

/-- Art. 52 CODA: condiciones para turismo y recreación definidas por AAN y Turismo conforme
    plan de manejo. -/
def turismoEnAreaProtegidaValidoArt52
    (definidoAANYTurismo conformePlanManejo : Bool) : Bool :=
  definidoAANYTurismo && conformePlanManejo

/-- Art. 53 CODA: autorización excepcional en SNAP y ecosistemas frágiles exige no afectar
    funcionalidad, conformidad con plan de manejo y ausencia de prohibición constitucional/legal. -/
def autorizacionExcepcionalObraSNAPArt53
    (afectaFuncionalidad conformePlanYZonificacion contrariaProhibicionConstOLegal : Bool) : Bool :=
  !afectaFuncionalidad && conformePlanYZonificacion && !contrariaProhibicionConstOLegal

/-- Art. 54 CODA: prohibición absoluta de minería metálica en cualquier fase en áreas protegidas,
    centros urbanos y zonas intangibles; prohibición de hidrocarburos, minería no metálica y
    explotación forestal en SNAP y zonas intangibles salvo excepción constitucional. -/
def actividadExtractivaPermitidaArt54
    (act : ActividadExtractivaArt54) (zona : ZonaSensibilidadExtractivaArt54)
    (excepcionConstitucional : Bool) : Bool :=
  match act, zona with
  | .mineriaMetalica, .areaProtegidaSNAP => false
  | .mineriaMetalica, .zonaIntangible => false
  | .mineriaMetalica, .centroUrbano => false
  | _, .areaProtegidaSNAP => excepcionConstitucional
  | _, .zonaIntangible => excepcionConstitucional
  | _, _ => true

/-- Art. 55 CODA: áreas especiales complementarias al SNAP: registro en GAD y SUIA; si un área
    especial es anterior a un área protegida, prevalecen las reglas de áreas protegidas. -/
def areaEspecialComplementariaValidaArt55
    (registradaEnGADySUIA prevaleceSNAPSiSuperpuesta : Bool) : Bool :=
  registradaEnGADySUIA && prevaleceSNAPSiSuperpuesta

/-- Art. 57 CODA: criterios técnicos AAN para obras en áreas especiales sin afectar derecho de
    propiedad y considerando OT y modelos de desarrollo. -/
def obraEnAreaEspecialValidaArt57
    (cumpleCriteriosTecnicosAAN respetaPropiedad consideraOT : Bool) : Bool :=
  cumpleCriteriosTecnicosAAN && respetaPropiedad && consideraOT

/-- Art. 59 CODA: zonas de amortiguamiento colindantes a SNAP o expansión urbana definidas en
    plan de manejo y contribuyentes a objetivos del SNAP. -/
def zonaAmortiguamientoValidaArt59
    (definidaEnPlanManejo contribuyeAObjetivosSNAP : Bool) : Bool :=
  definidaEnPlanManejo && contribuyeAObjetivosSNAP

/-- Art. 61 CODA: servidumbres ecológicas voluntarias u obligatorias (franjas ribereñas y
    laderas escarpadas); uso de cobertura boscosa limitado a no maderables de simple recolección
    y usos no consuntivos. -/
def aprovechamientoServidumbreEcologicaPermitidoArt61
    (esNoMaderableSimpleRecoleccionOUsoNoConsuntivo : Bool) : Bool :=
  esNoMaderableSimpleRecoleccionOUsoNoConsuntivo

/-- Art. 63b CODA: incorporación de geoparques mundiales UNESCO en planificación territorial
    nacional y de GAD e implementación de recomendaciones del Consejo UNESCO. -/
def planificacionGeoparqueValidaArt63b
    (incorporadoEnPlanNacionalYGAD implementaRecomendacionesConsejoUNESCO : Bool) : Bool :=
  incorporadoEnPlanNacionalYGAD && implementaRecomendacionesConsejoUNESCO

/-- Art. 63d CODA: Comité Ecuatoriano de Geoparques como órgano asesor y enlace con Comisión
    Nacional UNESCO. -/
def coordinacionComiteGeoparquesValidaArt63d
    (coordinaOrganoDirectivoYSistema comunicaComisionNacionalUNESCO : Bool) : Bool :=
  coordinaOrganoDirectivoYSistema && comunicaComisionNacionalUNESCO

/-- Art. 63e CODA: lineamientos de uso y gestión del suelo por el Sistema Ecuatoriano de
    Geoparques exceptúan las áreas protegidas. -/
def lineamientoSueloGeoparqueAplicaArt63e (esAreaProtegida : Bool) : Bool :=
  !esAreaProtegida

/-- Art. 63f CODA: integración del órgano directivo del Sistema de Geoparques (6 integrantes
    permanentes más Galápagos si existe geoparque reconocido en Ecuador Insular). -/
def requiereDelegadoGalapagosDirectivoArt63f (existeGeoparqueEnEcuadorInsular : Bool) : Bool :=
  existeGeoparqueEnEcuadorInsular

/-- Art. 63g CODA: Consejo Consultivo Territorial sujeto a lineamientos del Sistema y promoción
    nacional coordinada por Ministerio de Turismo. -/
def promocionGeoparqueValidaArt63g (sujetoALineamientosSistema coordinadoTurismoYEjecutivo : Bool) : Bool :=
  sujetoALineamientosSistema && coordinadoTurismoYEjecutivo

/-- Art. 63h CODA: los seis requisitos nacionales adicionales para candidatura de geoparque en Ecuador. -/
def requisitosDeclaratoriaGeoparqueArt63h
    (cartaProvincial cartaParroquialMunicipalProvincial planTrabajoConjunto
     planAccionPatrimonio planCogestion decisionesAutoridadesMateria : Bool) : Bool :=
  cartaProvincial && cartaParroquialMunicipalProvincial && planTrabajoConjunto &&
  planAccionPatrimonio && planCogestion && decisionesAutoridadesMateria

/-- Art. 63i CODA: reconocimiento como geoparque UNESCO no requiere ser área natural protegida,
    pero exige precautelar patrimonio geológico y derechos de la naturaleza. -/
def candidatoGeoparqueHabilitadoArt63i
    (_esAreaNaturalProtegida precautelaPatrimonioGeologico : Bool) : Bool :=
  precautelaPatrimonioGeologico

/-- Art. 63j CODA: coordinación exterior de candidaturas y promoción de geoturismo en el exterior. -/
def gestionExteriorGeoparqueValidaArt63j (coordinadoPorRelacionesExteriores : Bool) : Bool :=
  coordinadoPorRelacionesExteriores

/-- Art. 63k CODA: geoparques reconocidos por UNESCO con territorio de frontera total o parcial
    deben declararse zonas de atención preferencial. -/
def debeDeclararseAtencionPreferencialArt63k
    (reconocidoUNESCO tieneTerritorioFronteraTotalOParcial : Bool) : Bool :=
  reconocidoUNESCO && tieneTerritorioFronteraTotalOParcial

/-- Art. 63l CODA: obligación jurídica de responder por daños o impactos ambientales en zonas
    de geoparques mundiales UNESCO. -/
def responsableDanoEnGeoparqueArt63l (causoDanoOImpactoEnGeoparque : Bool) : Bool :=
  causoDanoOImpactoEnGeoparque

/-- Art. 63m CODA: procedencia de acciones contencioso administrativas ante incumplimiento de
    compromisos de geoparque por Gobierno Central o GAD. -/
def procedeAccionContenciosaGeoparqueArt63m (incumplioCompromisosGeoparque : Bool) : Bool :=
  incumplioCompromisosGeoparque

/-- Art. 63o CODA: deber del Ministerio competente de emitir normativa técnica para evaluar daños
    ambientales de naturaleza geológica. -/
def evaluacionDanoGeologicoConformeArt63o (aplicaNormativaTecnicaMAATE : Bool) : Bool :=
  aplicaNormativaTecnicaMAATE

/-- Art. 64 CODA: conservación ex situ complementaria a in situ con evaluación periódica de
    sostenibilidad por la AAN. -/
def actividadExSituSostenibleArt64 (complementaInSitu evaluadaPeriodicamenteAAN : Bool) : Bool :=
  complementaInSitu && evaluadaPeriodicamenteAAN

/-- Art. 66 CODA: medios ex situ regulados por AAN, excepto bancos de germoplasma a cargo del
    Instituto Público de Investigación Científica sobre biodiversidad; trazabilidad y bienestar animal. -/
def entidadReguladoraCentroExSituValidaArt66
    (m : MedioConservacionExSituArt66)
    (esAAN esInstitutoPublicoBiodiversidad conTrazabilidadYBienestar : Bool) : Bool :=
  let enteCorrecto := match m with
    | .bancoGermoplasma => esInstitutoPublicoBiodiversidad
    | _ => esAAN
  enteCorrecto && conTrazabilidadYBienestar

/-- Art. 67 CODA: introducción de especies exóticas sujeta a evaluación de riesgo y principio de
    precaución; prohibición de introducir fauna silvestre exótica o material reproductivo capaz de
    perturbar equilibrio ecológico, salvo pedido expreso de AAN por Art. 71. -/
def introduccionEspecieExoticaPermitidaArt67
    (evaluacionRiesgoYPrecaucion puedePerturbarEquilibrio pedidoExpresoAANArt71 : Bool) : Bool :=
  evaluacionRiesgoYPrecaucion && (!puedePerturbarEquilibrio || pedidoExpresoAANArt71)

/-- Art. 68 CODA: coordinación interinstitucional por AAN mediante plan de acción articulado de
    especies exóticas. -/
def controlEspeciesExoticasArticuladoArt68 (bajoPlanAccionAAN : Bool) : Bool :=
  bajoPlanAccionAAN

/-- Art. 69 CODA: prohibición de introducir especies exóticas en SNAP salvo control biológico
    con justificación técnico-científica y evaluación de riesgo e impacto aprobada por AAN;
    prohibición absoluta de usar químicos nocivos en control dentro del SNAP. -/
def controlExoticasEnSNAPValidoArt69
    (esControlBiologico justificacionTecnicaCientifica evalRiesgoEImpactoAprobadaAAN usaQuimicosNocivos : Bool) : Bool :=
  !usaQuimicosNocivos && esControlBiologico && justificacionTecnicaCientifica && evalRiesgoEImpactoAprobadaAAN

/-- Art. 70 CODA: prohibición de caza de vida silvestre, amenazadas, en peligro o migratorias;
    prohibición en SNAP, áreas especiales, Patrimonio Forestal o zonas de reproducción salvo
    especies exóticas/invasoras; reconocimiento de caza de subsistencia y medicinal no comercial. -/
def cazaPermitidaArt70
    (esAmenazadaOPeligroOMigratoria esComercialOLucro enZonaProtegidaOReproduccion
     esExoticaOInvasora esSubsistenciaOMedicinalTradicional : Bool) : Bool :=
  if esAmenazadaOPeligroOMigratoria || esComercialOLucro then false
  else if enZonaProtegidaOReproduccion then esExoticaOInvasora
  else esExoticaOInvasora || esSubsistenciaOMedicinalTradicional

/-- Art. 71 CODA: cacería de control autorizada sujeta a regulación por AAN de zonas, épocas,
    métodos, cantidades, medios y listado actualizado. -/
def caceriaControlValidaArt71
    (especieEnListadoAAN cumpleZonaEpocaMetodoCantidadMedio : Bool) : Bool :=
  especieEnListadoAAN && cumpleZonaEpocaMetodoCantidadMedio

/-- Art. 72 CODA: derechos o autorizaciones sobre recursos biológicos o especímenes no conceden
    acceso alguno a recursos genéticos, derivados ni conocimientos colectivos; recopilación por INABIO. -/
def autorizacionBiologicaConcedeAccesoGeneticoArt72 (_tieneAutorizacionBiologica : Bool) : Bool :=
  false

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .regla_determinista, resumen := "Obligatoriedad territorial del CODA y sujeción ambiental de recursos no renovables y actividades productivas.", funcionesAsociadas := ["sujetoObligadoCODAArt2"] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Enumera los doce fines programáticos del Código Orgánico del Ambiente.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .no_operativa, resumen := "Cláusula declarativa sobre promoción y caracteres constitucionales de los derechos de la naturaleza y ambiente sano.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Define los doce elementos del derecho a vivir en un ambiente sano, incluyendo evaluación de impacto en todas las fases.", funcionesAsociadas := ["DerechoAmbienteSanoArt5", "obraSujetaEvaluacionImpactoArt5"] }
  , { unidadId := "art-6", categoria := .estandar_abierto { unidadId := "art-6", conceptoIndeterminado := "Criterios ambientales territoriales y lineamientos sobre ciclos vitales de la naturaleza", motivoAbstencion := "Estándar técnico y ecosistémico cualitativo delegado a la Autoridad Ambiental Nacional.", autoridadInterprete := "Autoridad Ambiental Nacional (MAATE)" }, resumen := "Estándar abierto sobre criterios ambientales territoriales y ciclos vitales.", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Deberes de interés público del Estado y personas: uso racional, prevención/reparación y denuncia.", funcionesAsociadas := ["deberesAmbientalesCumplidosArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Responsabilidades ambientales del Estado, consulta previa a la comunidad e integración de OT.", funcionesAsociadas := ["autorizacionEstatalConConsultaYOTArt8"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Obligación jurídica del Estado, personas y colectivos de responder por daños o impactos ambientales.", funcionesAsociadas := ["obligadoResponderPorDanoAmbientalArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Responsabilidad objetiva por daño ambiental sin dolo ni culpa y control ambiental permanente.", funcionesAsociadas := ["existeResponsabilidadObjetivaArt11", "controlPermanenteOperadorValidoArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Articulación del SNDGA y sujeción obligatoria aun de entidades sin competencia ambiental.", funcionesAsociadas := ["aplicacionObligatoriaEntidadEstatalArt12"] }
  , { unidadId := "art-13", categoria := .estandar_abierto { unidadId := "art-13", conceptoIndeterminado := "Incremento no justificado de exigencias administrativas en concurrencia de competencias", motivoAbstencion := "Estándar cualitativo de proporcionalidad administrativa y coordinación sin umbral cuantitativo.", autoridadInterprete := "Autoridad Ambiental Nacional y entidades del SNDGA" }, resumen := "Estándar cualitativo de coordinación interinstitucional para evitar duplicidades injustificadas.", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .definicion, resumen := "Define las cinco facultades del ejercicio de competencias ambientales.", funcionesAsociadas := ["FacultadCompetenciaAmbientalArt14"] }
  , { unidadId := "art-15", categoria := .definicion, resumen := "Enumera los diez instrumentos de gestión del Sistema Nacional Descentralizado.", funcionesAsociadas := ["InstrumentoGestionAmbientalArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Educación ambiental como eje transversal obligatorio en ámbitos formal, no formal e informal.", funcionesAsociadas := ["AmbitoEducacionAmbientalArt16", "educacionAmbientalValidaArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Deber estatal de actualización permanente y compilación científica de datos de biodiversidad.", funcionesAsociadas := ["datosBiodiversidadConformesArt17"] }
  , { unidadId := "art-18", categoria := .definicion, resumen := "Mecanismos de participación ciudadana ambiental: Consejo Ciudadano Sectorial y Consejos Locales.", funcionesAsociadas := ["MecanismoParticipacionAmbientalArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "SUIA como herramienta informática pública y obligatoria para regularización ambiental nacional.", funcionesAsociadas := ["regularizacionAmbientalEnSUIAArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Regulación de fondos ambientales y registro obligatorio de proyectos con fondos privados ante AAN.", funcionesAsociadas := ["proyectoFondoPrivadoValidoArt20"] }
  , { unidadId := "art-21", categoria := .definicion, resumen := "Define el objeto de financiamiento del Fondo Nacional para la Gestión Ambiental.", funcionesAsociadas := ["ObjetoFondoNacionalGestionArt21"] }
  , { unidadId := "art-22", categoria := .definicion, resumen := "Enumera las ocho fuentes de financiamiento del Fondo Nacional para la Gestión Ambiental.", funcionesAsociadas := ["FuenteFinanciamientoFondoArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Designa al Ministerio del Ambiente como Autoridad Ambiental Nacional rectora del SNDGA.", funcionesAsociadas := ["esAutoridadRectoraSNDGAArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Dieciocho atribuciones rectoras, regulatorias, de control y sancionatorias de la AAN.", funcionesAsociadas := ["actoRectorAANCompetenteArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Sujeción de los Gobiernos Autónomos Descentralizados al control y seguimiento de AAN para acreditación.", funcionesAsociadas := ["gadHabilitadoAcreditacionArt25"] }
  , { unidadId := "art-26", categoria := .regla_derrotable, resumen := "Facultades ambientales rurales de GAD Provinciales sujetas a acreditación SUMA y reporte anual.", funcionesAsociadas := ["gadProvincialFacultadValidaArt26"] }
  , { unidadId := "art-27", categoria := .regla_derrotable, resumen := "Facultades municipales/metropolitanas y prohibición absoluta de descarga de aguas residuales.", funcionesAsociadas := ["gadMunicipalActuacionValidaArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Facultades ambientales de GAD Parroquiales Rurales y reporte anual educativo.", funcionesAsociadas := ["gadParroquialActuacionValidaArt28"] }
  , { unidadId := "art-29", categoria := .no_operativa, resumen := "Norma declarativa de objeto del título y carácter estratégico nacional de la biodiversidad.", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .no_operativa, resumen := "Enumera los once objetivos programáticos del Estado relativos a la biodiversidad.", funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Modalidades de conservación in situ o ex situ según endemismo, ecología y amenaza.", funcionesAsociadas := ["modalidadConservacionValidaArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Regulación de investigaciones científicas sobre vida silvestre con rastreo y monitoreo.", funcionesAsociadas := ["investigacionVidaSilvestreValidaArt32"] }
  , { unidadId := "art-33", categoria := .estandar_abierto { unidadId := "art-33", conceptoIndeterminado := "Uso sostenible que no ocasione disminución a largo plazo de componentes", motivoAbstencion := "Estándar ecológico cualitativo e intergeneracional sin umbral numérico en el texto vigente.", autoridadInterprete := "Autoridad Ambiental Nacional (MAATE)" }, resumen := "Estándar abierto de conservación in situ sin disminución a largo plazo.", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Responsabilidad de la AAN y facultad de establecer obligaciones en planes de manejo.", funcionesAsociadas := ["planManejoAANValidoArt34"] }
  , { unidadId := "art-35", categoria := .regla_derrotable, resumen := "Prohibición de extracción de vida silvestre salvo investigación, repoblación o subsistencia.", funcionesAsociadas := ["extraccionVidaSilvestrePermitidaArt35"] }
  , { unidadId := "art-36", categoria := .definicion, resumen := "Enumera los mecanismos legales para la conservación in situ de la biodiversidad.", funcionesAsociadas := ["MecanismoConservacionInSituArt36"] }
  , { unidadId := "art-37", categoria := .regla_derrotable, resumen := "Subsistemas del SNAP, prohibición de fraccionar declaratoria y salvedad de tierras privadas anteriores.", funcionesAsociadas := ["SubsistemaSNAPArt37", "fraccionamientoEnAreaProtegidaPermitidoArt37"] }
  , { unidadId := "art-38", categoria := .no_operativa, resumen := "Enumera los doce objetivos programáticos de las áreas naturales del SNAP.", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .estandar_abierto { unidadId := "art-39", conceptoIndeterminado := "Criterios cualitativos de manejo integral, representatividad, singularidad y complementariedad", motivoAbstencion := "Principios y criterios de gestión cualitativa del SNAP sin métrica determinista en la norma.", autoridadInterprete := "Autoridad Ambiental Nacional (MAATE)" }, resumen := "Estándar abierto de principios y criterios de administración del SNAP.", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Criterios habilitantes para la declaratoria de nuevas áreas protegidas.", funcionesAsociadas := ["cumpleCriterioDeclaratoriaSNAPArt40"] }
  , { unidadId := "art-41", categoria := .definicion, resumen := "Cinco categorías del SNAP y obligación de zonificación normativa de usos.", funcionesAsociadas := ["CategoriaSNAPArt41"] }
  , { unidadId := "art-42", categoria := .definicion, resumen := "Enumera las seis herramientas de gestión de las áreas protegidas.", funcionesAsociadas := ["HerramientaGestionSNAPArt42"] }
  , { unidadId := "art-43", categoria := .regla_derrotable, resumen := "Subsistema estatal SNAP, integración en OT y limitaciones a propiedad privada anterior.", funcionesAsociadas := ["gestionSubsistemaEstatalValidaArt43"] }
  , { unidadId := "art-44", categoria := .regla_derrotable, resumen := "Subsistema autónomo descentralizado SNAP bajo administración y financiamiento de GAD.", funcionesAsociadas := ["gestionSubsistemaGADValidaArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Subsistema comunitario SNAP administrado por comunas, comunidades, pueblos o nacionalidades.", funcionesAsociadas := ["gestionSubsistemaComunitarioValidaArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Subsistema privado SNAP administrado por sus propietarios conforme al plan de manejo.", funcionesAsociadas := ["gestionSubsistemaPrivadoValidaArt46"] }
  , { unidadId := "art-47", categoria := .regla_derrotable, resumen := "Delegación de administración restringida a subsistemas estatal y GAD garantizando objetivos.", funcionesAsociadas := ["delegacionAdministracionSNAPValidaArt47"] }
  , { unidadId := "art-48", categoria := .regla_derrotable, resumen := "Aprovechamiento tradicional y de subsistencia en SNAP sujeto a plan de manejo y zonificación.", funcionesAsociadas := ["aprovechamientoTradicionalSNAPValidoArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Expropiación por conectividad y prohibición absoluta de invasión u ocupación ilegal en SNAP.", funcionesAsociadas := ["ocupacionAreaProtegidaLicitaArt49"] }
  , { unidadId := "art-50", categoria := .regla_derrotable, resumen := "Legalización en SNAP/Patrimonio Forestal exige >= 5 años de posesión previa o ancestral; prohibido a extranjeros.", funcionesAsociadas := ["minAniosOcupacionLegalizacionArt50", "legalizacionTierrasSNAPValidaArt50", "obraComunitariaSNAPValidaArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Notificación del Registro Nacional de Áreas Protegidas a entidades e inscripción cantonal.", funcionesAsociadas := ["registroAreaProtegidaCompletoArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Regulación conjunta AAN y Turismo del turismo sostenible según plan de manejo.", funcionesAsociadas := ["turismoEnAreaProtegidaValidoArt52"] }
  , { unidadId := "art-53", categoria := .regla_derrotable, resumen := "Autorización excepcional de obras en SNAP y ecosistemas frágiles sin afectar funcionalidad.", funcionesAsociadas := ["autorizacionExcepcionalObraSNAPArt53"] }
  , { unidadId := "art-54", categoria := .regla_derrotable, resumen := "Prohibición absoluta de minería metálica y prohibición extractiva en SNAP y zonas intangibles.", funcionesAsociadas := ["ZonaSensibilidadExtractivaArt54", "ActividadExtractivaArt54", "actividadExtractivaPermitidaArt54"] }
  , { unidadId := "art-55", categoria := .regla_derrotable, resumen := "Áreas especiales complementarias al SNAP y prevalencia de reglas de área protegida.", funcionesAsociadas := ["areaEspecialComplementariaValidaArt55"] }
  , { unidadId := "art-56", categoria := .definicion, resumen := "Enumera los cuatro tipos de áreas especiales para la conservación de la biodiversidad.", funcionesAsociadas := ["TipoAreaEspecialBiodiversidadArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Obras en áreas especiales bajo criterios técnicos AAN sin afectar derecho de propiedad.", funcionesAsociadas := ["obraEnAreaEspecialValidaArt57"] }
  , { unidadId := "art-58", categoria := .no_operativa, resumen := "Mandato programático de impulso a áreas especiales de humedales, aves y patrimonio mundial.", funcionesAsociadas := [] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Zonas de amortiguamiento colindantes definidas en planes de manejo y compatibles con SNAP.", funcionesAsociadas := ["zonaAmortiguamientoValidaArt59"] }
  , { unidadId := "art-60", categoria := .definicion, resumen := "Define el concepto y finalidad de conectividad biológica de los corredores de conectividad.", funcionesAsociadas := [] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Servidumbres ecológicas voluntarias y obligatorias con aprovechamiento limitado a no maderables.", funcionesAsociadas := ["aprovechamientoServidumbreEcologicaPermitidoArt61"] }
  , { unidadId := "art-62", categoria := .no_operativa, resumen := "Cláusula programática de gestión sostenible de paisajes naturales y seminaturales.", funcionesAsociadas := [] }
  , { unidadId := "art-63", categoria := .definicion, resumen := "Enumera los cinco criterios ambientales de gestión sostenible de paisajes.", funcionesAsociadas := ["CriterioGestionPaisajesArt63"] }
  , { unidadId := "art-63a", categoria := .definicion, resumen := "Define los geoparques mundiales de la UNESCO y su enfoque holístico participativo.", funcionesAsociadas := [] }
  , { unidadId := "art-63b", categoria := .regla_determinista, resumen := "Inclusión de geoparques UNESCO en planificación territorial nacional y de GAD.", funcionesAsociadas := ["planificacionGeoparqueValidaArt63b"] }
  , { unidadId := "art-63c", categoria := .definicion, resumen := "Define al Sistema Ecuatoriano de Geoparques Mundiales de la UNESCO como órgano directivo.", funcionesAsociadas := [] }
  , { unidadId := "art-63d", categoria := .regla_determinista, resumen := "Rol asesor del Comité Ecuatoriano de Geoparques y enlace con la Comisión Nacional UNESCO.", funcionesAsociadas := ["coordinacionComiteGeoparquesValidaArt63d"] }
  , { unidadId := "art-63e", categoria := .regla_derrotable, resumen := "Funciones del Sistema de Geoparques con exclusión de áreas protegidas en lineamientos de suelo.", funcionesAsociadas := ["lineamientoSueloGeoparqueAplicaArt63e"] }
  , { unidadId := "art-63f", categoria := .regla_derrotable, resumen := "Integración del órgano directivo del Sistema de Geoparques e inclusión condicionada de Galápagos.", funcionesAsociadas := ["requiereDelegadoGalapagosDirectivoArt63f"] }
  , { unidadId := "art-63g", categoria := .regla_determinista, resumen := "Creación del Consejo Consultivo Territorial y promoción nacional coordinada por Turismo.", funcionesAsociadas := ["promocionGeoparqueValidaArt63g"] }
  , { unidadId := "art-63h", categoria := .regla_determinista, resumen := "Seis requisitos nacionales obligatorios para la declaratoria y candidatura de geoparques.", funcionesAsociadas := ["requisitosDeclaratoriaGeoparqueArt63h"] }
  , { unidadId := "art-63i", categoria := .regla_determinista, resumen := "Innecesariedad de ser área protegida para geoparque UNESCO sin perjuicio de tutela geológica.", funcionesAsociadas := ["candidatoGeoparqueHabilitadoArt63i"] }
  , { unidadId := "art-63j", categoria := .regla_determinista, resumen := "Competencia del organismo de relaciones exteriores en candidaturas y geoturismo exterior.", funcionesAsociadas := ["gestionExteriorGeoparqueValidaArt63j"] }
  , { unidadId := "art-63k", categoria := .regla_determinista, resumen := "Declaratoria obligatoria de zona de atención preferencial para geoparques en territorio fronterizo.", funcionesAsociadas := ["debeDeclararseAtencionPreferencialArt63k"] }
  , { unidadId := "art-63l", categoria := .regla_determinista, resumen := "Obligación jurídica de responder por daños o impactos ambientales causados en geoparques.", funcionesAsociadas := ["responsableDanoEnGeoparqueArt63l"] }
  , { unidadId := "art-63m", categoria := .regla_determinista, resumen := "Procedencia de acciones contencioso administrativas por incumplimiento de compromisos de geoparque.", funcionesAsociadas := ["procedeAccionContenciosaGeoparqueArt63m"] }
  , { unidadId := "art-63n", categoria := .no_operativa, resumen := "Norma de remisión pura al Libro VII para la determinación de daños ambientales en geoparques.", funcionesAsociadas := [] }
  , { unidadId := "art-63o", categoria := .regla_determinista, resumen := "Obligación de emitir normativa técnica específica para evaluar daños ambientales geológicos.", funcionesAsociadas := ["evaluacionDanoGeologicoConformeArt63o"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Conservación ex situ complementaria a in situ bajo evaluación periódica de sostenibilidad.", funcionesAsociadas := ["actividadExSituSostenibleArt64"] }
  , { unidadId := "art-65", categoria := .definicion, resumen := "Enumera ocho categorías de especies de vida silvestre susceptibles de conservación ex situ.", funcionesAsociadas := ["CriterioEspecieExSituArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Medios ex situ, regulación por AAN vs Instituto Público en germoplasma y bienestar animal.", funcionesAsociadas := ["MedioConservacionExSituArt66", "entidadReguladoraCentroExSituValidaArt66"] }
  , { unidadId := "art-67", categoria := .regla_derrotable, resumen := "Evaluación de riesgo y prohibición de introducir fauna silvestre exótica salvo pedido Art. 71.", funcionesAsociadas := ["introduccionEspecieExoticaPermitidaArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Plan de acción interinstitucional coordinado por AAN para control de especies exóticas.", funcionesAsociadas := ["controlEspeciesExoticasArticuladoArt68"] }
  , { unidadId := "art-69", categoria := .regla_derrotable, resumen := "Prohibición de exóticas en SNAP salvo control biológico aprobado y veto absoluto a químicos nocivos.", funcionesAsociadas := ["controlExoticasEnSNAPValidoArt69"] }
  , { unidadId := "art-70", categoria := .regla_derrotable, resumen := "Prohibición de caza de vida silvestre/amenazada salvo exóticas/invasoras o subsistencia no comercial.", funcionesAsociadas := ["cazaPermitidaArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Regulación estricta de cacería de control autorizada y listado actualizado de especies.", funcionesAsociadas := ["caceriaControlValidaArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Separación estricta entre autorización de recursos biológicos y acceso a recursos genéticos.", funcionesAsociadas := ["autorizacionBiologicaConcedeAccesoGeneticoArt72"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coda_b1_responsabilidad_objetiva_sin_culpa_art11 :
    ∀ (d c n : Bool),
      existeResponsabilidadObjetivaArt11 true d c n = true ∧
      existeResponsabilidadObjetivaArt11 false d c n = false := by
  intro d c n
  exact ⟨rfl, rfl⟩

theorem thm_coda_b1_prohibicion_descarga_aguas_residuales_gad_art27 :
    ∀ (p u r a : Bool),
      gadMunicipalActuacionValidaArt27 true p u r a = false := by
  intro p u r a
  rfl

theorem thm_coda_b1_prohibicion_absoluta_fraccionar_declaratoria_snap_art37 :
    ∀ (p c r : Bool),
      fraccionamientoEnAreaProtegidaPermitidoArt37 true p c r = false := by
  intro p c r
  rfl

theorem thm_coda_b1_delegacion_exclusiva_estatal_y_gad_art47 :
    ∀ (c g : Bool),
      delegacionAdministracionSNAPValidaArt47 .comunitario c g = false ∧
      delegacionAdministracionSNAPValidaArt47 .privado c g = false := by
  intro c g
  exact ⟨rfl, rfl⟩

theorem thm_coda_b1_extranjeros_prohibidos_adquirir_tierras_snap_art50 :
    ∀ (b : Bool) (a : Anios) (anc : Bool),
      legalizacionTierrasSNAPValidaArt50 true b a anc = false := by
  intro b a anc
  rfl

theorem thm_coda_b1_prohibicion_absoluta_mineria_metalica_sensible_art54 :
    ∀ (exc : Bool),
      actividadExtractivaPermitidaArt54 .mineriaMetalica .areaProtegidaSNAP exc = false ∧
      actividadExtractivaPermitidaArt54 .mineriaMetalica .zonaIntangible exc = false ∧
      actividadExtractivaPermitidaArt54 .mineriaMetalica .centroUrbano exc = false := by
  intro exc
  exact ⟨rfl, rfl, rfl⟩

theorem thm_coda_b1_prohibicion_quimicos_nocivos_en_snap_art69 :
    ∀ (cb jt ev : Bool),
      controlExoticasEnSNAPValidoArt69 cb jt ev true = false := by
  intro cb jt ev
  cases cb <;> cases jt <;> cases ev <;> rfl

theorem thm_coda_b1_caza_amenazada_o_comercial_siempre_prohibida_art70 :
    ∀ (z ex sub : Bool),
      cazaPermitidaArt70 true false z ex sub = false ∧
      cazaPermitidaArt70 false true z ex sub = false := by
  intro z ex sub
  exact ⟨rfl, rfl⟩

theorem thm_coda_b1_recurso_biologico_nunca_otorga_acceso_genetico_art72 :
    ∀ (b : Bool),
      autorizacionBiologicaConcedeAccesoGeneticoArt72 b = false := by
  intro b
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    sujetoObligadoCODAArt2 true false = true ∧
    sujetoObligadoCODAArt2 false false = false ∧
    obraSujetaEvaluacionImpactoArt5 true = true ∧
    deberesAmbientalesCumplidosArt7 true true true = true ∧
    deberesAmbientalesCumplidosArt7 true true false = false ∧
    autorizacionEstatalConConsultaYOTArt8 true true true true = true ∧
    autorizacionEstatalConConsultaYOTArt8 true false true true = false ∧
    obligadoResponderPorDanoAmbientalArt10 true = true ∧
    obligadoResponderPorDanoAmbientalArt10 false = false ∧
    existeResponsabilidadObjetivaArt11 true false false false = true ∧
    controlPermanenteOperadorValidoArt11 true true = true ∧
    controlPermanenteOperadorValidoArt11 false true = false ∧
    aplicacionObligatoriaEntidadEstatalArt12 false = true ∧
    educacionAmbientalValidaArt16 .formal true true = true ∧
    educacionAmbientalValidaArt16 .formal false true = false ∧
    educacionAmbientalValidaArt16 .noFormal false true = true ∧
    datosBiodiversidadConformesArt17 true true = true ∧
    datosBiodiversidadConformesArt17 true false = false ∧
    regularizacionAmbientalEnSUIAArt19 true true = true ∧
    regularizacionAmbientalEnSUIAArt19 false true = false ∧
    proyectoFondoPrivadoValidoArt20 true true true = true ∧
    proyectoFondoPrivadoValidoArt20 true true false = false ∧
    esAutoridadRectoraSNDGAArt23 true = true ∧
    esAutoridadRectoraSNDGAArt23 false = false ∧
    actoRectorAANCompetenteArt24 true true = true ∧
    actoRectorAANCompetenteArt24 false true = false ∧
    gadHabilitadoAcreditacionArt25 true = true ∧
    gadHabilitadoAcreditacionArt25 false = false ∧
    gadProvincialFacultadValidaArt26 true true true true = true ∧
    gadProvincialFacultadValidaArt26 true true false true = false ∧
    gadMunicipalActuacionValidaArt27 false true true true true = true ∧
    gadMunicipalActuacionValidaArt27 true true true true true = false ∧
    gadParroquialActuacionValidaArt28 true true = true ∧
    gadParroquialActuacionValidaArt28 false true = false ∧
    modalidadConservacionValidaArt31 true true = true ∧
    modalidadConservacionValidaArt31 true false = false ∧
    investigacionVidaSilvestreValidaArt32 true true = true ∧
    investigacionVidaSilvestreValidaArt32 true false = false ∧
    planManejoAANValidoArt34 true true = true ∧
    planManejoAANValidoArt34 false true = false ∧
    extraccionVidaSilvestrePermitidaArt35 true false false = true ∧
    extraccionVidaSilvestrePermitidaArt35 false false false = false := by
  decide

example :
    fraccionamientoEnAreaProtegidaPermitidoArt37 false true false false = true ∧
    fraccionamientoEnAreaProtegidaPermitidoArt37 true true false false = false ∧
    cumpleCriterioDeclaratoriaSNAPArt40 false true false false false = true ∧
    cumpleCriterioDeclaratoriaSNAPArt40 false false false false false = false ∧
    gestionSubsistemaEstatalValidaArt43 true true true = true ∧
    gestionSubsistemaEstatalValidaArt43 true true false = false ∧
    gestionSubsistemaGADValidaArt44 true true true = true ∧
    gestionSubsistemaGADValidaArt44 false true true = false ∧
    gestionSubsistemaComunitarioValidaArt45 true true true = true ∧
    gestionSubsistemaComunitarioValidaArt45 true false true = false ∧
    gestionSubsistemaPrivadoValidaArt46 true true true = true ∧
    gestionSubsistemaPrivadoValidaArt46 true true false = false ∧
    delegacionAdministracionSNAPValidaArt47 .estatal true true = true ∧
    delegacionAdministracionSNAPValidaArt47 .comunitario true true = false ∧
    aprovechamientoTradicionalSNAPValidoArt48 true true = true ∧
    aprovechamientoTradicionalSNAPValidoArt48 true false = false ∧
    ocupacionAreaProtegidaLicitaArt49 false = true ∧
    ocupacionAreaProtegidaLicitaArt49 true = false ∧
    legalizacionTierrasSNAPValidaArt50 false true ⟨4⟩ false = false ∧
    legalizacionTierrasSNAPValidaArt50 false true ⟨5⟩ false = true ∧
    legalizacionTierrasSNAPValidaArt50 false true ⟨6⟩ false = true ∧
    legalizacionTierrasSNAPValidaArt50 false false ⟨4⟩ true = true ∧
    legalizacionTierrasSNAPValidaArt50 true true ⟨10⟩ true = false ∧
    obraComunitariaSNAPValidaArt50 true false true true = true ∧
    obraComunitariaSNAPValidaArt50 true true true true = false ∧
    registroAreaProtegidaCompletoArt51 true true true = true ∧
    registroAreaProtegidaCompletoArt51 true true false = false ∧
    turismoEnAreaProtegidaValidoArt52 true true = true ∧
    turismoEnAreaProtegidaValidoArt52 false true = false ∧
    autorizacionExcepcionalObraSNAPArt53 false true false = true ∧
    autorizacionExcepcionalObraSNAPArt53 true true false = false ∧
    actividadExtractivaPermitidaArt54 .hidrocarburos .areaProtegidaSNAP false = false ∧
    actividadExtractivaPermitidaArt54 .hidrocarburos .areaProtegidaSNAP true = true ∧
    actividadExtractivaPermitidaArt54 .mineriaMetalica .centroUrbano true = false ∧
    areaEspecialComplementariaValidaArt55 true true = true ∧
    areaEspecialComplementariaValidaArt55 true false = false ∧
    obraEnAreaEspecialValidaArt57 true true true = true ∧
    obraEnAreaEspecialValidaArt57 true false true = false ∧
    zonaAmortiguamientoValidaArt59 true true = true ∧
    zonaAmortiguamientoValidaArt59 false true = false ∧
    aprovechamientoServidumbreEcologicaPermitidoArt61 true = true ∧
    aprovechamientoServidumbreEcologicaPermitidoArt61 false = false := by
  decide

example :
    planificacionGeoparqueValidaArt63b true true = true ∧
    planificacionGeoparqueValidaArt63b true false = false ∧
    coordinacionComiteGeoparquesValidaArt63d true true = true ∧
    coordinacionComiteGeoparquesValidaArt63d false true = false ∧
    lineamientoSueloGeoparqueAplicaArt63e false = true ∧
    lineamientoSueloGeoparqueAplicaArt63e true = false ∧
    requiereDelegadoGalapagosDirectivoArt63f true = true ∧
    requiereDelegadoGalapagosDirectivoArt63f false = false ∧
    promocionGeoparqueValidaArt63g true true = true ∧
    promocionGeoparqueValidaArt63g true false = false ∧
    requisitosDeclaratoriaGeoparqueArt63h true true true true true true = true ∧
    requisitosDeclaratoriaGeoparqueArt63h true true true true true false = false ∧
    candidatoGeoparqueHabilitadoArt63i false true = true ∧
    candidatoGeoparqueHabilitadoArt63i true false = false ∧
    gestionExteriorGeoparqueValidaArt63j true = true ∧
    gestionExteriorGeoparqueValidaArt63j false = false ∧
    debeDeclararseAtencionPreferencialArt63k true true = true ∧
    debeDeclararseAtencionPreferencialArt63k true false = false ∧
    responsableDanoEnGeoparqueArt63l true = true ∧
    responsableDanoEnGeoparqueArt63l false = false ∧
    procedeAccionContenciosaGeoparqueArt63m true = true ∧
    procedeAccionContenciosaGeoparqueArt63m false = false ∧
    evaluacionDanoGeologicoConformeArt63o true = true ∧
    evaluacionDanoGeologicoConformeArt63o false = false ∧
    actividadExSituSostenibleArt64 true true = true ∧
    actividadExSituSostenibleArt64 true false = false ∧
    entidadReguladoraCentroExSituValidaArt66 .vivero true false true = true ∧
    entidadReguladoraCentroExSituValidaArt66 .bancoGermoplasma true false true = false ∧
    entidadReguladoraCentroExSituValidaArt66 .bancoGermoplasma false true true = true ∧
    introduccionEspecieExoticaPermitidaArt67 true true false = false ∧
    introduccionEspecieExoticaPermitidaArt67 true true true = true ∧
    controlEspeciesExoticasArticuladoArt68 true = true ∧
    controlEspeciesExoticasArticuladoArt68 false = false ∧
    controlExoticasEnSNAPValidoArt69 true true true false = true ∧
    controlExoticasEnSNAPValidoArt69 true true true true = false ∧
    cazaPermitidaArt70 false false true false true = false ∧
    cazaPermitidaArt70 false false true true false = true ∧
    cazaPermitidaArt70 false false false false true = true ∧
    caceriaControlValidaArt71 true true = true ∧
    caceriaControlValidaArt71 false true = false ∧
    autorizacionBiologicaConcedeAccesoGeneticoArt72 true = false := by
  decide

end LeyesEc.Fase7B.NivelA.CODA.Bloque01
