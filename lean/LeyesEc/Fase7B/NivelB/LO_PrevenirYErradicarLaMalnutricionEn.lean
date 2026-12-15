import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_PrevenirYErradicarLaMalnutricionEn

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para Prevenir y Erradicar la Malnutrición en el Ecuador**
(R.O. 750, Cuarto Suplemento, 24-02-2025; 39/39 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_PrevenirYErradicarLaMalnutricionEn

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (39/39 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 39
  , fechaVigenciaDesde := 20250224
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio sanitario, nutricional e institucional
-- ============================================================================

inductive PrincipioMalnutricion where
  | participacion
  | transparencia
  | igualdad
  | noDiscriminacion
  | interesSuperiorNinez
  | integralidad
  | sostenibilidad
  | intersectorialidad
  | calidadCalidezOportunidad
  deriving DecidableEq, Repr, BEq

inductive ClasificacionMalnutricion where
  | deficitAguda
  | deficitCronica
  | deficitBajoPeso
  | deficitMicronutrientes
  | excesoSobrepeso
  | excesoObesidad
  | dobleCarga
  deriving DecidableEq, Repr, BEq

inductive CondicionPoblacionObjetivo where
  | madreGestante
  | madreLactante
  | ninoMenorDeSeis (edadAnios : Anios)
  | adultoMayor
  | poblacionGeneral
  deriving DecidableEq, Repr, BEq

inductive MiembroComiteIntersectorial where
  | presidenteRepublica
  | organismoRectorDesnutricion
  | saludPublica
  | inclusionEconomicaSocial
  | finanzasPublicas
  | educacion
  | telecomunicaciones
  | agua
  | agricultura
  | registroCivil
  | registrosPublicos
  | estadisticaCensos
  | registroSocial
  | desarrolloUrbanoVivienda
  | planificacionNacional
  | derechosHumanos
  | representanteGAD
  deriving DecidableEq, Repr, BEq

inductive RolEnComiteArt9 where
  | presidente
  | organoTecnicoYSecretario
  | miembroPermanente
  deriving DecidableEq, Repr, BEq

inductive ComponentePaquetePriorizado where
  | saludYGestantes
  | desarrolloInfantilYProteccion
  | educacionInicial
  | entornosProtectoresYSaneamiento
  deriving DecidableEq, Repr, BEq

inductive EntidadResponsable where
  | organismoRectorDesnutricion
  | ministerioSaludPublica
  | ministerioInclusionEconomicaSocial
  | ministerioEducacion
  | gadMunicipal
  | autoridadAgrariaNacional
  | enteEstadisticaCensos
  | enteFinanzasPublicas
  deriving DecidableEq, Repr, BEq

inductive AmbitoMesaIntersectorial where
  | cantonal
  | parroquial
  | nacional
  deriving DecidableEq, Repr, BEq

inductive ActorConsejoConsultivo where
  | sociedadCivilConExperiencia
  | academia
  | cooperacionInternacional
  | sectorPrivado
  | entidadPublicaEjecutora
  deriving DecidableEq, Repr, BEq

structure ContenidoPlanEstrategicoArt16 where
  diagnosticoSituacional : Bool
  objetivosMenoresSeis : Bool
  marcoPriorizacion : Bool
  definicionPaquete : Bool
  responsablesYCorresponsables : Bool
  indicadoresYMetas : Bool
  seguimientoFinanciamiento : Bool
  sistemaMonitoreo : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt12Focalizacion : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado :=
      "Criterios técnicos de vulnerabilidad y exposición al riesgo para focalizar beneficiarios del Paquete Priorizado"
  , motivoAbstencion :=
      "Los puntajes y umbrales socioeconómicos/epidemiológicos de vulnerabilidad se difieren al reglamento de aplicación."
  , autoridadInterprete :=
      "Organismo rector de prevención y reducción de la desnutrición infantil y ente de Registro Social"
  }

def fronteraArt14DirectricesCalidad : FormalisationBoundary :=
  { unidadId := "art-14"
  , conceptoIndeterminado :=
      "Adecuación de protocolos especializados y minimización de barreras culturales, comunicacionales y actitudinales"
  , motivoAbstencion :=
      "Estándares cualitativos de calidad y adecuación cultural sujetos a protocolos sectoriales continuos."
  , autoridadInterprete :=
      "Ministerios proveedores del Paquete Priorizado y Autoridad Sanitaria Nacional"
  }

def fronteraArt23VigilanciaSocial : FormalisationBoundary :=
  { unidadId := "art-23"
  , conceptoIndeterminado :=
      "Participación ciudadana, auditoría social y adecuación a necesidades reales de la población"
  , motivoAbstencion :=
      "Cláusula abierta de control social sin procedimiento sancionador o umbral cuantitativo en esta ley."
  , autoridadInterprete :=
      "Organizaciones sociales y Consejo de Participación Ciudadana y Control Social"
  }

def fronteraArt30PertinenciaCultural : FormalisationBoundary :=
  { unidadId := "art-30"
  , conceptoIndeterminado :=
      "Alimentos sanos, nutritivos, suficientes y con pertinencia cultural"
  , motivoAbstencion :=
      "Estándar nutricional y cultural abierto dependiente de guías alimentarias territoriales."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional y Autoridad Agraria Nacional"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 4: Principios rectores
def esPrincipioRectorArt4 (p : PrincipioMalnutricion) : Bool :=
  match p with
  | .participacion => true
  | .transparencia => true
  | .igualdad => true
  | .noDiscriminacion => true
  | .interesSuperiorNinez => true
  | .integralidad => true
  | .sostenibilidad => true
  | .intersectorialidad => true
  | .calidadCalidezOportunidad => true

-- Art. 5: Definición etaria de desnutrición infantil (< 6 años) y tipología
def edadTopeDesnutricionInfantilArt5 : Anios := ⟨6⟩

def esEdadDesnutricionInfantilArt5 (edad : Anios) : Bool :=
  decide (edad.valor < edadTopeDesnutricionInfantilArt5.valor)

def esMalnutricionPorDeficitArt5 (c : ClasificacionMalnutricion) : Bool :=
  match c with
  | .deficitAguda => true
  | .deficitCronica => true
  | .deficitBajoPeso => true
  | .deficitMicronutrientes => true
  | _ => false

-- Art. 6: Prohibición de discriminación por embarazo, maternidad o lactancia
def prohibidoTratoMenosFavorableArt6
    (porEmbarazoMaternidadOLactancia : Bool) : Bool :=
  porEmbarazoMaternidadOLactancia

-- Art. 7: Competencia del organismo rector de desnutrición infantil
def rectorEjecucionDesnutricionArt7 : EntidadResponsable :=
  .organismoRectorDesnutricion

def ejerceRectoriaDesnutricionArt7 (e : EntidadResponsable) (edad : Anios) : Bool :=
  decide (e = rectorEjecucionDesnutricionArt7) && esEdadDesnutricionInfantilArt5 edad

-- Art. 8 y Art. 9: Comité Intersectorial (Art. 341 CRE) y roles
def integraSistemaProteccionNinezArt8 (esComiteIntersectorial : Bool) : Bool :=
  esComiteIntersectorial

def rolMiembroComiteArt9 (m : MiembroComiteIntersectorial) : RolEnComiteArt9 :=
  match m with
  | .presidenteRepublica => .presidente
  | .organismoRectorDesnutricion => .organoTecnicoYSecretario
  | _ => .miembroPermanente

-- Art. 10: Atribuciones del Comité Intersectorial
def comiteApruebaYCoordinaArt10
    (esComiteIntersectorial evitaDuplicidadTerritorial : Bool) : Bool :=
  esComiteIntersectorial && evitaDuplicidadTerritorial

-- Art. 11: Paquete Priorizado de Bienes y Servicios e irreductibilidad
def componentesBasePaqueteArt11 : Nat := 4

def esPoblacionObjetivoPaqueteArt11
    (enTerritorioNacional : Bool) (cond : CondicionPoblacionObjetivo) : Bool :=
  enTerritorioNacional &&
  (match cond with
   | .madreGestante => true
   | .madreLactante => true
   | .ninoMenorDeSeis edad => esEdadDesnutricionInfantilArt5 edad
   | .adultoMayor => false
   | .poblacionGeneral => false)

def responsableComponentePaqueteArt11 (c : ComponentePaquetePriorizado) : EntidadResponsable :=
  match c with
  | .saludYGestantes => .ministerioSaludPublica
  | .desarrolloInfantilYProteccion => .ministerioInclusionEconomicaSocial
  | .educacionInicial => .ministerioEducacion
  | .entornosProtectoresYSaneamiento => .gadMunicipal

def reglamentoRespetaPaqueteMinimoArt11 (componentesEnReglamento : Nat) : Bool :=
  decide (componentesBasePaqueteArt11 ≤ componentesEnReglamento)

-- Art. 13: Mecanismos de entrega articulada
def entregaArticuladaPaqueteValidaArt13
    (enfoqueUnificado diagnosticoSituacional planesTerritoriales : Bool) : Bool :=
  enfoqueUnificado && diagnosticoSituacional && planesTerritoriales

-- Art. 15: Política Pública y Plan Estratégico (MSP 6 primeros meses, actualización cada 4 años)
def plazoFormulacionMSPArt15 : Meses := ⟨6⟩
def periodicidadActualizacionPlanArt15 : Anios := ⟨4⟩

def formulacionPlanMSPValidaArt15
    (mesesDesdeInicioPeriodoPresidencial : Meses) (aprobadoPorComite : Bool) : Bool :=
  aprobadoPorComite &&
  decide (mesesDesdeInicioPeriodoPresidencial.valor ≤ plazoFormulacionMSPArt15.valor)

def requiereActualizacionPlanArt15 (aniosDesdeUltimaActualizacion : Anios) : Bool :=
  decide (periodicidadActualizacionPlanArt15.valor ≤ aniosDesdeUltimaActualizacion.valor)

-- Art. 16: Contenido mínimo obligatorio del Plan Estratégico Intersectorial
def planEstrategicoCompletoArt16 (p : ContenidoPlanEstrategicoArt16) : Bool :=
  p.diagnosticoSituacional && p.objetivosMenoresSeis && p.marcoPriorizacion &&
  p.definicionPaquete && p.responsablesYCorresponsables && p.indicadoresYMetas &&
  p.seguimientoFinanciamiento && p.sistemaMonitoreo

-- Art. 17: Corresponsabilidad y transferencia de información entre niveles
def articulacionMultinivelCumpleArt17
    (intercambiaInfoYProtocolos garantizaContinuidad : Bool) : Bool :=
  intercambiaInfoYProtocolos && garantizaContinuidad

-- Art. 18: Mesas Intersectoriales cantonales y parroquiales lideradas por GAD Municipales
def ambitoMesaIntersectorialValidoArt18 (a : AmbitoMesaIntersectorial) : Bool :=
  match a with
  | .cantonal => true
  | .parroquial => true
  | .nacional => false

def liderMesaIntersectorialArt18 (e : EntidadResponsable) : Bool :=
  decide (e = .gadMunicipal)

-- Art. 19: Consejo Consultivo Nacional
def elegibleConsejoConsultivoArt19 (a : ActorConsejoConsultivo) : Bool :=
  match a with
  | .sociedadCivilConExperiencia => true
  | .academia => true
  | .cooperacionInternacional => true
  | .sectorPrivado => true
  | .entidadPublicaEjecutora => false

-- Art. 20: Corresponsabilidad de padres, madres y cuidadores
def cumpleCorresponsabilidadCuidadorArt20
    (cumpleControlesPaquete garantizaEntornoSeguro : Bool) : Bool :=
  cumpleControlesPaquete && garantizaEntornoSeguro

-- Art. 21: Operación estadística anual INEC
def periodicidadEstadisticaArt21 : Anios := ⟨1⟩

def operacionEstadisticaCumpleArt21
    (entidad : EntidadResponsable) (periodicidad : Anios) (incluyeVarsInternacionales : Bool) : Bool :=
  entidad == .enteEstadisticaCensos &&
  decide (periodicidad.valor ≤ periodicidadEstadisticaArt21.valor) &&
  decide (1 ≤ periodicidad.valor) &&
  incluyeVarsInternacionales

-- Art. 22: Sistema Unificado y Universal de Seguimiento Nominal
def administradorSeguimientoNominalArt22 : EntidadResponsable :=
  .organismoRectorDesnutricion

def entregaDatosNominalValidaArt22
    (esProveedorPublico cumpleProteccionDatos : Bool) : Bool :=
  esProveedorPublico && cumpleProteccionDatos

-- Art. 24: Control y evaluación a entidades proveedoras
def sujetaAControlEvaluacionArt24 (atiendeGestantesOMenoresSeis esEntidadPublica : Bool) : Bool :=
  atiendeGestantesOMenoresSeis && esEntidadPublica

-- Art. 25: Políticas contra sobrepeso y obesidad basadas en evidencia científica
def politicaExcesoValidaArt25 (basadaEnEvidenciaCientifica : Bool) : Bool :=
  basadaEnEvidenciaCientifica

-- Art. 27 y Art. 28: Autoridad Sanitaria Nacional e integración de sistemas previo acuerdo
def lideraAbordajeExcesoArt27 (e : EntidadResponsable) : Bool :=
  e == .ministerioSaludPublica

def puedeIntegrarSistemaInfoArt28
    (formalizoAcuerdoPrevio optimizaGestionYDatos : Bool) : Bool :=
  formalizoAcuerdoPrevio && optimizaGestionYDatos

-- Art. 29 y Art. 31: Autoridad Agraria Nacional, agrobiodiversidad y agricultura urbana/periurbana
def politicaAgrariaProtegeAgrobiodiversidadArt29
    (e : EntidadResponsable) (protegeAgrobiodiversidadYSaberes : Bool) : Bool :=
  e == .autoridadAgrariaNacional && protegeAgrobiodiversidadYSaberes

def fomentoAgriculturaUrbanaValidoArt31
    (priorizaAreasUrbanasPobres : Bool) (e : EntidadResponsable) : Bool :=
  priorizaAreasUrbanasPobres &&
  (e == .autoridadAgrariaNacional || e == .gadMunicipal)

-- Art. 32: Educación alimentaria y nutricional en mallas curriculares
def mallaEducativaCumpleArt32
    (todosNivelesYModalidades advierteIngredientesCriticos : Bool) : Bool :=
  todosNivelesYModalidades && advierteIngredientesCriticos

-- Art. 33: Directrices y campañas para tercera edad
def programaTerceraEdadValidoArt33
    (emitidoPorSaludPublica participaRedGeriatrica : Bool) : Bool :=
  emitidoPorSaludPublica && participaRedGeriatrica

-- Art. 34 y Art. 35: Clasificador de gasto para la igualdad y metodología eficiente
def presupuestoCumpleClasificadorArt34
    (e : EntidadResponsable) (reflejadoEnSistemaFinanzas variableIgualdadIncluida : Bool) : Bool :=
  e == .enteFinanzasPublicas && reflejadoEnSistemaFinanzas && variableIgualdadIncluida

def cumpleMetodologiaGastoEficienteArt35
    (relacionRecursosResultados indicadoresMedibles integradoPlanificacionFinanzas : Bool) : Bool :=
  relacionRecursosResultados && indicadoresMedibles && integradoPlanificacionFinanzas

-- Disposición General Primera: Reglamento en 180 días
def plazoReglamentoDG1 : Dias := ⟨180⟩

def reglamentoEnPlazoDG1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDG1.valor)

-- Disposición General Segunda: Intervenciones objetivas y perfil epidemiológico
def intervencionCumpleCriterioObjetivoDG2
    (basadaEnDatosObjetivos cronogramaPeriodico perfilEpidemiologico : Bool) : Bool :=
  basadaEnDatosObjetivos && cronogramaPeriodico && perfilEpidemiologico

-- Disposición Transitoria Única: Plan Estratégico Intersectorial por organismo rector en máx. 12 meses
def plazoPlanEstrategicoDTU : Meses := ⟨12⟩

def elaboracionPlanRectorEnPlazoDTU (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesDesdeVigencia.valor ≤ plazoPlanEstrategicoDTU.valor)

-- Disposición Final Única: Vigencia desde publicación en RO
def leyVigenteDesdeRO_DFU (publicadaEnRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 39/39
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: prevenir y reducir malnutrición por déficit y por exceso mediante acciones intersectoriales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Naturaleza declarativa: disposiciones de salud y orden público, interés social y carácter integral."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Finalidad declarativa: articulación institucional para nutrición adecuada y desarrollo integral."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Nueve principios rectores de la política contra la malnutrición."
    , funcionesAsociadas := ["PrincipioMalnutricion", "esPrincipioRectorArt4"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Catorce definiciones legales, fijando el umbral etario < 6 años para desnutrición infantil y subtipos por déficit/exceso."
    , funcionesAsociadas := ["esEdadDesnutricionInfantilArt5", "esMalnutricionPorDeficitArt5", "ClasificacionMalnutricion"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Deberes del Estado y prohibición de trato menos favorable por embarazo, maternidad o lactancia."
    , funcionesAsociadas := ["prohibidoTratoMenosFavorableArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Atribuye al organismo rector de desnutrición infantil la ejecución y articulación intersectorial para menores de 6 años."
    , funcionesAsociadas := ["ejerceRectoriaDesnutricionArt7", "rectorEjecucionDesnutricionArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Crea el Comité Intersectorial como parte del Sistema Nacional Descentralizado de Protección Integral (Art. 341 CRE)."
    , funcionesAsociadas := ["integraSistemaProteccionNinezArt8"] }
  , { unidadId := "art-9"
    , categoria := .definicion
    , resumen := "Integración de 17 miembros permanentes del Comité Intersectorial, presidencia del Presidente y secretaría técnica del organismo rector."
    , funcionesAsociadas := ["MiembroComiteIntersectorial", "rolMiembroComiteArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Atribuciones de formulación, coordinación, seguimiento nominal, Presupuesto por Resultados y prevención de duplicidades."
    , funcionesAsociadas := ["comiteApruebaYCoordinaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Paquete Priorizado para gestantes, lactantes y menores de 6 años; 4 componentes y prohibición reglamentaria de disminuirlos."
    , funcionesAsociadas := ["esPoblacionObjetivoPaqueteArt11", "responsableComponentePaqueteArt11", "reglamentoRespetaPaqueteMinimoArt11"] }
  , { unidadId := "art-12"
    , categoria := .estandar_abierto { unidadId := "art-12", conceptoIndeterminado := fronteraArt12Focalizacion.conceptoIndeterminado, motivoAbstencion := fronteraArt12Focalizacion.motivoAbstencion, autoridadInterprete := fronteraArt12Focalizacion.autoridadInterprete }
    , resumen := "Estándar abierto de focalización de beneficiarios por vulnerabilidad y riesgo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-13"
    , categoria := .regla_mixta
    , resumen := "Articulación del Paquete Priorizado: enfoque unificado, diagnóstico situacional y planes zonales/distritales/locales."
    , funcionesAsociadas := ["entregaArticuladaPaqueteValidaArt13"] }
  , { unidadId := "art-14"
    , categoria := .estandar_abierto { unidadId := "art-14", conceptoIndeterminado := fronteraArt14DirectricesCalidad.conceptoIndeterminado, motivoAbstencion := fronteraArt14DirectricesCalidad.motivoAbstencion, autoridadInterprete := fronteraArt14DirectricesCalidad.autoridadInterprete }
    , resumen := "Directrices cualitativas de calidad, accesibilidad y adecuación cultural de servicios."
    , funcionesAsociadas := [] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Formulación por MSP en los 6 primeros meses del periodo presidencial, aprobación del Comité y actualización cada 4 años."
    , funcionesAsociadas := ["formulacionPlanMSPValidaArt15", "requiereActualizacionPlanArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Contenido mínimo obligatorio de 8 elementos en el Plan Estratégico Intersectorial."
    , funcionesAsociadas := ["planEstrategicoCompletoArt16", "ContenidoPlanEstrategicoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Corresponsabilidad multinivel y transferencia de servicios e información para continuidad de atención."
    , funcionesAsociadas := ["articulacionMultinivelCumpleArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Mesas Intersectoriales en ámbitos cantonales y parroquiales bajo liderazgo de GAD Municipales."
    , funcionesAsociadas := ["ambitoMesaIntersectorialValidoArt18", "liderMesaIntersectorialArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_mixta
    , resumen := "Consejo Consultivo Nacional integrado por sociedad civil, academia, cooperación y sector privado."
    , funcionesAsociadas := ["elegibleConsejoConsultivoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Obligación de padres, madres y cuidadores de cumplir controles del Paquete Priorizado y garantizar entornos seguros."
    , funcionesAsociadas := ["cumpleCorresponsabilidadCuidadorArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Operación estadística anual por el ente de Estadística y Censos con variables internacionales."
    , funcionesAsociadas := ["operacionEstadisticaCumpleArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Sistema de Seguimiento Nominal administrado por el ente articulador con reporte obligatorio bajo protección de datos."
    , funcionesAsociadas := ["administradorSeguimientoNominalArt22", "entregaDatosNominalValidaArt22"] }
  , { unidadId := "art-23"
    , categoria := .estandar_abierto { unidadId := "art-23", conceptoIndeterminado := fronteraArt23VigilanciaSocial.conceptoIndeterminado, motivoAbstencion := fronteraArt23VigilanciaSocial.motivoAbstencion, autoridadInterprete := fronteraArt23VigilanciaSocial.autoridadInterprete }
    , resumen := "Vigilancia ciudadana, auditoría social y transparencia en la acción pública."
    , funcionesAsociadas := [] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Sujeción de entidades públicas proveedoras a control y evaluación de autoridades competentes."
    , funcionesAsociadas := ["sujetaAControlEvaluacionArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Interés nacional de políticas contra sobrepeso, obesidad y ENT basadas en evidencia científica."
    , funcionesAsociadas := ["politicaExcesoValidaArt25"] }
  , { unidadId := "art-26"
    , categoria := .no_operativa
    , resumen := "Orientación programática general de estilos de vida saludables."
    , funcionesAsociadas := [] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Liderazgo de la Autoridad Sanitaria Nacional junto con RPIS, universidades e institutos en malnutrición por exceso."
    , funcionesAsociadas := ["lideraAbordajeExcesoArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_derrotable
    , resumen := "Seguimiento y monitoreo por Autoridad Sanitaria e integración de sistemas sujeta a acuerdo formalizado previo."
    , funcionesAsociadas := ["puedeIntegrarSistemaInfoArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_mixta
    , resumen := "Autoridad Agraria Nacional protege agrobiodiversidad y saberes ancestrales alimentarios."
    , funcionesAsociadas := ["politicaAgrariaProtegeAgrobiodiversidadArt29"] }
  , { unidadId := "art-30"
    , categoria := .estandar_abierto { unidadId := "art-30", conceptoIndeterminado := fronteraArt30PertinenciaCultural.conceptoIndeterminado, motivoAbstencion := fronteraArt30PertinenciaCultural.motivoAbstencion, autoridadInterprete := fronteraArt30PertinenciaCultural.autoridadInterprete }
    , resumen := "Estándar abierto de promoción alimentaria sana, nutritiva y culturalmente pertinente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-31"
    , categoria := .regla_mixta
    , resumen := "Fomento de Agricultura Urbana y Periurbana por Autoridad Agraria y GAD priorizando áreas urbanas pobres."
    , funcionesAsociadas := ["fomentoAgriculturaUrbanaValidoArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Educación Alimentaria y Nutricional obligatoria en mallas de todos los niveles con advertencia sobre ingredientes críticos."
    , funcionesAsociadas := ["mallaEducativaCumpleArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Directrices y campañas alimentarias del ente rector de salud para la tercera edad con geriátricos y fundaciones."
    , funcionesAsociadas := ["programaTerceraEdadValidoArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Priorización presupuestaria e inclusión obligatoria en el clasificador de gasto para la igualdad."
    , funcionesAsociadas := ["presupuestoCumpleClasificadorArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_mixta
    , resumen := "Metodología de gasto público eficiente por resultados integrada a planificación y finanzas."
    , funcionesAsociadas := ["cumpleMetodologiaGastoEficienteArt35"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días posteriores a la publicación para expedición del reglamento presidencial."
    , funcionesAsociadas := ["plazoReglamentoDG1", "reglamentoEnPlazoDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_mixta
    , resumen := "Intervenciones basadas en métodos objetivos, monitoreo por cronograma y perfil epidemiológico."
    , funcionesAsociadas := ["intervencionCumpleCriterioObjetivoDG2"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 12 meses para que el organismo rector elabore el Plan Estratégico Intersectorial."
    , funcionesAsociadas := ["plazoPlanEstrategicoDTU", "elaboracionPlanRectorEnPlazoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigor desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_paquete_excluye_mayores_o_igual_seis_art11 :
    ∀ (enTerr : Bool) (edad : Anios),
      edad.valor ≥ 6 →
      esPoblacionObjetivoPaqueteArt11 enTerr (.ninoMenorDeSeis edad) = false := by
  intro enTerr edad h
  unfold esPoblacionObjetivoPaqueteArt11 esEdadDesnutricionInfantilArt5
    edadTopeDesnutricionInfantilArt5
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

theorem thm_reglamento_no_puede_reducir_paquete_art11 :
    ∀ (n : Nat),
      n < 4 →
      reglamentoRespetaPaqueteMinimoArt11 n = false := by
  intro n h
  unfold reglamentoRespetaPaqueteMinimoArt11 componentesBasePaqueteArt11
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_asimetria_plazos_plan_estrategico_art15_vs_dtu :
    ∀ (m : Meses),
      formulacionPlanMSPValidaArt15 m true = true →
      elaboracionPlanRectorEnPlazoDTU m = true := by
  intro m h
  unfold formulacionPlanMSPValidaArt15 plazoFormulacionMSPArt15 at h
  unfold elaboracionPlanRectorEnPlazoDTU plazoPlanEstrategicoDTU
  simp only [Bool.true_and, decide_eq_true_eq] at h
  simp only [decide_eq_true_eq]
  omega

theorem thm_integracion_sistemas_art28_requiere_acuerdo :
    ∀ (opt : Bool),
      puedeIntegrarSistemaInfoArt28 false opt = false := by
  intro opt
  rfl

theorem thm_solo_gad_municipal_lidera_mesas_art18 :
    ∀ (e : EntidadResponsable),
      liderMesaIntersectorialArt18 e = true → e = .gadMunicipal := by
  intro e h
  unfold liderMesaIntersectorialArt18 at h
  exact of_decide_eq_true h

theorem thm_solo_rector_ejerce_rectoria_menores_seis_art7 :
    ∀ (e : EntidadResponsable) (edad : Anios),
      ejerceRectoriaDesnutricionArt7 e edad = true →
      e = .organismoRectorDesnutricion ∧ edad.valor < 6 := by
  intro e edad h
  unfold ejerceRectoriaDesnutricionArt7 rectorEjecucionDesnutricionArt7
    esEdadDesnutricionInfantilArt5 edadTopeDesnutricionInfantilArt5 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

-- ============================================================================
-- 7. Pruebas exhaustivas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 4, 5, 6, 7, 8, 9, 10 (frontera edad 5/6/7)
    esPrincipioRectorArt4 .calidadCalidezOportunidad = true ∧
    esEdadDesnutricionInfantilArt5 ⟨5⟩ = true ∧
    esEdadDesnutricionInfantilArt5 ⟨6⟩ = false ∧
    esMalnutricionPorDeficitArt5 .deficitCronica = true ∧
    prohibidoTratoMenosFavorableArt6 true = true ∧
    ejerceRectoriaDesnutricionArt7 .organismoRectorDesnutricion ⟨5⟩ = true ∧
    ejerceRectoriaDesnutricionArt7 .organismoRectorDesnutricion ⟨6⟩ = false ∧
    integraSistemaProteccionNinezArt8 true = true ∧
    rolMiembroComiteArt9 .organismoRectorDesnutricion = .organoTecnicoYSecretario ∧
    comiteApruebaYCoordinaArt10 true true = true ∧
    -- Art. 11, 13, 15, 16 (fronteras 3/4/5, 5/6/7)
    esPoblacionObjetivoPaqueteArt11 true .madreGestante = true ∧
    esPoblacionObjetivoPaqueteArt11 true (.ninoMenorDeSeis ⟨5⟩) = true ∧
    esPoblacionObjetivoPaqueteArt11 true (.ninoMenorDeSeis ⟨6⟩) = false ∧
    responsableComponentePaqueteArt11 .saludYGestantes = .ministerioSaludPublica ∧
    reglamentoRespetaPaqueteMinimoArt11 3 = false ∧
    reglamentoRespetaPaqueteMinimoArt11 4 = true ∧
    reglamentoRespetaPaqueteMinimoArt11 5 = true ∧
    entregaArticuladaPaqueteValidaArt13 true true true = true ∧
    formulacionPlanMSPValidaArt15 ⟨5⟩ true = true ∧
    formulacionPlanMSPValidaArt15 ⟨6⟩ true = true ∧
    formulacionPlanMSPValidaArt15 ⟨7⟩ true = false ∧
    requiereActualizacionPlanArt15 ⟨3⟩ = false ∧
    requiereActualizacionPlanArt15 ⟨4⟩ = true ∧
    requiereActualizacionPlanArt15 ⟨5⟩ = true ∧
    planEstrategicoCompletoArt16 ⟨true, true, true, true, true, true, true, true⟩ = true ∧
    -- Art. 17-35, DG1 (179/180/181), DG2, DTU (11/12/13), DFU
    articulacionMultinivelCumpleArt17 true true = true ∧
    ambitoMesaIntersectorialValidoArt18 .cantonal = true ∧
    liderMesaIntersectorialArt18 .gadMunicipal = true ∧
    elegibleConsejoConsultivoArt19 .academia = true ∧
    cumpleCorresponsabilidadCuidadorArt20 true true = true ∧
    operacionEstadisticaCumpleArt21 .enteEstadisticaCensos ⟨0⟩ true = false ∧
    operacionEstadisticaCumpleArt21 .enteEstadisticaCensos ⟨1⟩ true = true ∧
    operacionEstadisticaCumpleArt21 .enteEstadisticaCensos ⟨2⟩ true = false ∧
    administradorSeguimientoNominalArt22 = .organismoRectorDesnutricion ∧
    entregaDatosNominalValidaArt22 true true = true ∧
    sujetaAControlEvaluacionArt24 true true = true ∧
    politicaExcesoValidaArt25 true = true ∧
    lideraAbordajeExcesoArt27 .ministerioSaludPublica = true ∧
    puedeIntegrarSistemaInfoArt28 true true = true ∧
    politicaAgrariaProtegeAgrobiodiversidadArt29 .autoridadAgrariaNacional true = true ∧
    fomentoAgriculturaUrbanaValidoArt31 true .gadMunicipal = true ∧
    mallaEducativaCumpleArt32 true true = true ∧
    programaTerceraEdadValidoArt33 true true = true ∧
    presupuestoCumpleClasificadorArt34 .enteFinanzasPublicas true true = true ∧
    cumpleMetodologiaGastoEficienteArt35 true true true = true ∧
    reglamentoEnPlazoDG1 ⟨179⟩ = true ∧
    reglamentoEnPlazoDG1 ⟨180⟩ = true ∧
    reglamentoEnPlazoDG1 ⟨181⟩ = false ∧
    intervencionCumpleCriterioObjetivoDG2 true true true = true ∧
    elaboracionPlanRectorEnPlazoDTU ⟨11⟩ = true ∧
    elaboracionPlanRectorEnPlazoDTU ⟨12⟩ = true ∧
    elaboracionPlanRectorEnPlazoDTU ⟨13⟩ = false ∧
    leyVigenteDesdeRO_DFU true ⟨2025, 2, 24⟩ ⟨2025, 2, 24⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_PrevenirYErradicarLaMalnutricionEn
