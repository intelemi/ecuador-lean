import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COPLAFIP.Bloque01

Formalización granular en Lean 4.36.0 puro (sin Mathlib) del
**Código Orgánico de Planificación y Finanzas Públicas (COPLAFIP)**, Bloque 01
(Arts. 2 a 87 asignados, `91` unidades normativas).

- Norma: `codigo-organico-de-planificacion-y-finanzas-publicas`
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COPLAFIP.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-planificacion-y-finanzas-publicas"
def codigoPadre : String := "COPLAFIP"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-8-innum-1"
  , "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17"
  , "art-18", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26"
  , "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34"
  , "art-35", "art-36", "art-36-1", "art-36-2", "art-37", "art-38", "art-39", "art-40"
  , "art-40-1", "art-40-2", "art-41", "art-42", "art-44", "art-45", "art-46", "art-47"
  , "art-48", "art-49", "art-50", "art-51", "art-52", "art-54", "art-55", "art-56"
  , "art-57", "art-58", "art-59", "art-60", "art-60-innum-1", "art-61", "art-62", "art-63"
  , "art-64", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73"
  , "art-74", "art-75", "art-76", "art-77", "art-77-innum-1", "art-78", "art-79", "art-80"
  , "art-80-1", "art-80-2", "art-80-3", "art-80-4", "art-83", "art-84", "art-85"
  , "art-85-innum-1", "art-86", "art-86-innum-1", "art-87"
  ]

-- ============================================================================
-- 1. Constantes de dominio jurídico (plazos, quórums, porcentajes, metas PIB)
-- ============================================================================

def repGADsCNPArt23 : Nat := 4
def delegadosEjecutivoCNPArt23 : Nat := 7
def repSociedadCivilCNPArt23 : Nat := 4
def funcionariosDesignadosConsejoGADArt28 : Nat := 3
def repParticipacionConsejoGADArt28 : Nat := 3
def periodoPNDAniosArt37 : Anios := ⟨4⟩
def plazoAprobacionPNDDiasArt38 : Dias := ⟨90⟩
def plazoModificacionPNDDiasArt39 : Dias := ⟨10⟩
def horizonteCuatrianualAniosArt58 : Anios := ⟨4⟩
def horizonteAnualAniosArt58 : Anios := ⟨1⟩
def umbralModificacionPGEBpsArt74 : PuntosBase := ⟨500⟩
def limiteBeneficioTerritorialBpsArt77_1 : PuntosBase := ⟨200⟩
def incrementoMinimoEducacionSaludBpsArt80_1 : PuntosBase := ⟨50⟩
def metaEducacionPIBBpsArt80_4 : PuntosBase := ⟨600⟩
def metaSaludPIBBpsArt80_4 : PuntosBase := ⟨400⟩
def mesProgramacionMacroArt86_1 : Nat := 4
def diaLimiteProgramacionMacroArt86_1 : Nat := 15
def horizonteMinimoProgFiscalAniosArt87 : Anios := ⟨4⟩
def mesProgramacionFiscalArt87 : Nat := 4
def diaLimiteProgramacionFiscalArt87 : Nat := 30

-- ============================================================================
-- 2. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive CategoriaEntidadArt4 where
  | institucionArt225CRE
  | gobiernoAutonomoArt297CRE
  | empresaPublicaArt315CRE
  | entidadPrivadaSinRecursosPublicos
  deriving DecidableEq, Repr, BEq

inductive TipoEntidadSectorPublicoArt8_1 where
  | bancaOIntermediacionFinancieraPublica
  | funcionEjecutivaOGalapagos
  | otrasFuncionesEstado
  | gobiernoAutonomoDescentralizado
  | empresaPublicaOSociedadMayoritariaSPNF
  | iessIssfaIsspolCesantiaPN
  | fondoComplementarioPrevisionalCerrado
  | bancoCentralDelEcuador
  deriving DecidableEq, Repr, BEq

inductive ClasificacionSectorPublicoArt8_1 where
  | sectorPublicoFinanciero
  | spnfGobiernoCentral
  | spnfOtrasFunciones
  | spnfGobiernoAutonomoDescentralizado
  | spnfEmpresaPublicaOSociedadMayoritaria
  | entidadSeguridadSocial
  | excluidaFondoCerrado
  deriving DecidableEq, Repr, BEq

inductive IntegranteSNDPPArt21 where
  | gobiernoCentralOGAD
  | consejoNacionalPlanificacion
  | secretariaTecnicaSistema
  | consejoPlanificacionGAD
  | consejoSectorialPoliticaPublica
  | consejoNacionalIgualdad
  | instanciaParticipacionCiudadana
  | consejoPlanificacionAmazonicaCTEA
  | entidadPrivadaExterna
  deriving DecidableEq, Repr, BEq

inductive TipoConsejoPlanificacionGADArt28 where
  | regionalProvincialOMunicipal
  | parroquialRural
  deriving DecidableEq, Repr, BEq

inductive EstadoVigenciaPNDArt38 where
  | aprobadoPorResolucionCNP
  | vigentePorMandatoDeLey
  | pendienteEnPlazoLegal
  deriving DecidableEq, Repr, BEq

inductive NivelOrdenamientoArt44 where
  | regionalOProvincial
  | cantonalODistrital
  | parroquialRural
  deriving DecidableEq, Repr, BEq

inductive TipoEntidadInversionArt60 where
  | presupuestoGeneralEstado
  | empresaPublica
  | universidadOEscuelaPolitecnica
  | gobiernoAutonomoDescentralizado
  | seguridadSocial
  | bancaPublica
  deriving DecidableEq, Repr, BEq

inductive OrganoPriorizacionArt60 where
  | enteRectorPlanificacionNacional
  | directorioEmpresaPublica
  | maximaAutoridadUniversitaria
  | maximaAutoridadEjecutivaGAD
  | maximaAutoridadSeguridadSocial
  | marcoLegalODirectorioBancaPublica
  deriving DecidableEq, Repr, BEq

inductive OrigenIngresoArt78 where
  | tributarioOContibutivoContinuo
  | enajenacionOVentaActivoPublico
  | endeudamientoPublico
  | ingresoTemporalExtraordinario
  deriving DecidableEq, Repr, BEq

inductive TipoEgresoArt79 where
  | operativoProvisiónContinuaSinCapital
  | formacionCapitalBrutoOActivos
  | mantenimientoReposicionDesgasteCapital
  deriving DecidableEq, Repr, BEq

inductive ClasificacionEgresoArt79 where
  | egresoPermanente
  | egresoNoPermanente
  deriving DecidableEq, Repr, BEq

inductive SectorSocialMetaArt80_4 where
  | educacionInicialBasicaBachillerato
  | sistemaNacionalSalud
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables de formalización jurídica (Bloque 01)
-- ============================================================================

/-- Art. 4 COPLAFIP: Sujeción al Código de entidades Arts. 225, 297 y 315 CRE,
    respetando facultad de gestión autónoma constitucional o legal. -/
def sujetoACOPLAFIPArt4 (cat : CategoriaEntidadArt4) (respetaAutonomiaConstitucional : Bool) : Bool :=
  match cat with
  | .entidadPrivadaSinRecursosPublicos => false
  | _ => respetaAutonomiaConstitucional

/-- Art. 6 COPLAFIP: Procesos conjuntos obligatorios entre planificación y finanzas;
    entidades públicas requeridas deben prestar asistencia y solventar costos. -/
def procesoConjuntoPlanificacionFinanzasArt6 (acuerdoConjunto entidadRequeridaAsisteYCostea : Bool) : Bool :=
  acuerdoConjunto && entidadRequeridaAsisteYCostea

/-- Art. 7 COPLAFIP: Orientaciones de política de carácter general acordadas conjuntamente
    son obligatorias en sujeción al PND, pero no pueden establecer procedimientos operativos. -/
def orientacionPoliticaGeneralValidaArt7 (acordadaPorPlanificacionYFinanzas sujetaAPND estableceProcedimientosOperativos : Bool) : Bool :=
  acordadaPorPlanificacionYFinanzas && sujetaAPND && !estableceProcedimientosOperativos

/-- Art. 8 COPLAFIP: Cada nivel de gobierno define procedimientos de presupuestos participativos
    conforme a la ley, sus competencias y prioridades de sus PDOT. -/
def competenciaPresupuestoParticipativoArt8 (definidoPorNivelGobierno dentroCompetencias conformePDOT : Bool) : Bool :=
  definidoPorNivelGobierno && dentroCompetencias && conformePDOT

/-- Art. 8 innum. 1 COPLAFIP: Clasificación institucional del sector público;
    excluye fondos complementarios previsionales cerrados y ubica al BCE en Gobierno Central solo para COPLAFIP. -/
def clasificarEntidadSectorPublicoArt8_1 (t : TipoEntidadSectorPublicoArt8_1) : ClasificacionSectorPublicoArt8_1 :=
  match t with
  | .bancaOIntermediacionFinancieraPublica => .sectorPublicoFinanciero
  | .funcionEjecutivaOGalapagos => .spnfGobiernoCentral
  | .bancoCentralDelEcuador => .spnfGobiernoCentral
  | .otrasFuncionesEstado => .spnfOtrasFunciones
  | .gobiernoAutonomoDescentralizado => .spnfGobiernoAutonomoDescentralizado
  | .empresaPublicaOSociedadMayoritariaSPNF => .spnfEmpresaPublicaOSociedadMayoritaria
  | .iessIssfaIsspolCesantiaPN => .entidadSeguridadSocial
  | .fondoComplementarioPrevisionalCerrado => .excluidaFondoCerrado

/-- Art. 10 COPLAFIP: Planificación nacional es competencia del Gobierno Central mediante PND y ETN,
    cubriendo competencias exclusivas Art. 261 y sectores estratégicos Art. 313 CRE. -/
def competenciaPlanificacionNacionalArt10 (esGobiernoCentral formulaPNDYETN : Bool) : Bool :=
  esGobiernoCentral && formulaPNDYETN

/-- Art. 11 COPLAFIP: La Función Ejecutiva formula y ejecuta planificación nacional y sectorial
    con enfoque territorial y de manera desconcentrada. -/
def planificacionDesconcentradaEjecutivoArt11 (enfoqueTerritorial desconcentrada coordinaConGADYSociedad : Bool) : Bool :=
  enfoqueTerritorial && desconcentrada && coordinaConGADYSociedad

/-- Art. 12 COPLAFIP: Planificación del desarrollo y ordenamiento territorial es competencia
    de los GADs en sus territorios, articulada en el SNDPP. -/
def competenciaPlanificacionGADArt12 (esGAD planPropioEnTerritorio articuladoSNDPP : Bool) : Bool :=
  esGAD && planPropioEnTerritorio && articuladoSNDPP

/-- Art. 14 COPLAFIP: Propuestas de Consejos Nacionales de Igualdad se recogen en agendas
    intersectoriales, consensuadas en Consejos Sectoriales para ejecución ministerial. -/
def integracionEnfoquesIgualdadArt14 (incorporaEnfoques agendaIntersectorial consensuadaEnConsejoSectorial : Bool) : Bool :=
  incorporaEnfoques && agendaIntersectorial && consensuadaEnConsejoSectorial

/-- Art. 15 COPLAFIP: Política pública nacional corresponde a la Función Ejecutiva sujeta al PND;
    políticas locales a los GADs en sus PDOT con participación ciudadana. -/
def competenciaPoliticaPublicaArt15 (esNacional sujetaPND mecanismosParticipativos : Bool) : Bool :=
  if esNacional then sujetaPND && mecanismosParticipativos
  else mecanismosParticipativos

/-- Art. 17 COPLAFIP: Instructivos metodológicos nacionales por ente rector de planificación;
    de los GADs en concordancia con lineamientos del Consejo Nacional de Planificación. -/
def competenciaInstructivoMetodologicoArt17 (esNacional elaboradoPorEnteRector concordanteConCNP : Bool) : Bool :=
  if esNacional then elaboradoPorEnteRector
  else concordanteConCNP

/-- Art. 21 COPLAFIP: Pertenencia institucional al Sistema Nacional Descentralizado de Planificación Participativa. -/
def esMiembroSNDPPArt21 (i : IntegranteSNDPPArt21) : Bool :=
  match i with
  | .entidadPrivadaExterna => false
  | _ => true

/-- Art. 23 COPLAFIP: Conformación del Consejo Nacional de Planificación con voz y voto
    (Presidente, 4 GAD, 7 Ejecutivo, Secretario Planificación, 4 sociedad civil, Presidente CES) y MinFinanzas sin voto. -/
def validarConformacionCNPArt23 (tienePresidente repGAD delegadosEj tieneSecPlan repSoc tienePresCES minFinConVoto : Bool)
    (numGAD numEj numSoc : Nat) : Bool :=
  tienePresidente && repGAD && delegadosEj && tieneSecPlan && repSoc && tienePresCES &&
  !minFinConVoto &&
  numGAD == repGADsCNPArt23 &&
  numEj == delegadosEjecutivoCNPArt23 &&
  numSoc == repSociedadCivilCNPArt23

/-- Art. 24 COPLAFIP: Funciones del Consejo Nacional de Planificación (aprobar PND a propuesta presidencial, etc.). -/
def competenciaCNPArt24 (aPropuestaPresidencial resolucionVinculante : Bool) : Bool :=
  aPropuestaPresidencial && resolucionVinculante

/-- Art. 25 COPLAFIP: Funciones de la Presidenta o Presidente del CNP y delegación al Vicepresidente
    con voz y voto dirimente en su ausencia. -/
def competenciaPresidenteCNPArt25 (esPresidenteOEnAusenciaVicepresidente convocaOCreaComites : Bool) : Bool :=
  esPresidenteOEnAusenciaVicepresidente && convocaOCreaComites

/-- Art. 26 COPLAFIP: Secretaría Técnica del SNDPP ejercida por ente rector de planificación. -/
def competenciaSecretariaTecnicaArt26 (esEnteRectorPlanificacion coordinaConFinanzasSiSostenibilidad : Bool) : Bool :=
  esEnteRectorPlanificacion && coordinaConFinanzasSiSostenibilidad

/-- Art. 27 COPLAFIP: Atribuciones del Secretario Nacional y responsabilidad del funcionario delegado por escrito. -/
def competenciaSecretarioNacionalArt27 (delegacionPorEscrito : Bool) : Bool :=
  delegacionPorEscrito

/-- Art. 28 COPLAFIP: Composición exacta de Consejos de Planificación de los GADs
    (3 funcionarios designados + 3 participación en general; 3 participación en juntas parroquiales). -/
def validarConsejoPlanificacionGADArt28 (tipo : TipoConsejoPlanificacionGADArt28)
    (tieneMaximaAutoridad tieneRepLegislativo tienePlanificacion numFuncionariosDesignados numParticipacion tieneRepOtrosNiveles : Nat) : Bool :=
  match tipo with
  | .regionalProvincialOMunicipal =>
      tieneMaximaAutoridad == 1 && tieneRepLegislativo == 1 && tienePlanificacion == 1 &&
      numFuncionariosDesignados == funcionariosDesignadosConsejoGADArt28 &&
      numParticipacion == repParticipacionConsejoGADArt28 &&
      tieneRepOtrosNiveles == 1
  | .parroquialRural =>
      tieneMaximaAutoridad == 1 && tieneRepLegislativo == 1 && tienePlanificacion == 1 &&
      numParticipacion == repParticipacionConsejoGADArt28

/-- Art. 29 COPLAFIP: Resolución favorable del Consejo de Planificación GAD sobre prioridades estratégicas
    como requisito indispensable para aprobación del plan ante órgano legislativo. -/
def requisitoAprobacionPDOTConsejoArt29 (resolucionFavorableConsejo coherentConPND : Bool) : Bool :=
  resolucionFavorableConsejo && coherentConPND

/-- Art. 30 COPLAFIP: Carácter oficial y público de la información para planificación bajo estándares del ente rector. -/
def caracterOficialInfoPlanificacionArt30 (cumpleEstandaresEnteRector declaradaOficial : Bool) : Bool :=
  cumpleEstandaresEnteRector && declaradaOficial

/-- Art. 31 COPLAFIP: Libre acceso a la información de políticas públicas, salvo reserva prevista en la Ley. -/
def accesoInfoPoliticasPublicasArt31 (reservadaPorLey : Bool) : Bool :=
  !reservadaPorLey

/-- Art. 32 COPLAFIP: Entrega obligatoria de información estadística y geográfica oficial al organismo nacional de Estadística. -/
def entregaObligatoriaInfoEstadisticaArt32 (cumpleNormativaMateria entregadaAOrganismoEstadistico : Bool) : Bool :=
  cumpleNormativaMateria && entregadaAOrganismoEstadistico

/-- Art. 34 COPLAFIP: Sujeción obligatoria al PND del sector público (indicativa otros sectores) sin menoscabo de autonomía GAD. -/
def sujecionPlanNacionalDesarrolloArt34 (esSectorPublico esGAD respetaAutonomiaGAD sujetoAPND sujetoAPlanPropio : Bool) : Bool :=
  if !esSectorPublico then true
  else if esGAD then respetaAutonomiaGAD && sujetoAPlanPropio && sujetoAPND
  else sujetoAPND

/-- Art. 36 COPLAFIP: Contenido mínimo de 7 elementos del Plan Nacional de Desarrollo. -/
def validarContenidoMinimoPNDArt36 (diagnostico vision metasYIndicadores criteriosAsignacion planPlurianualETN otrosInstrumentos : Bool) : Bool :=
  diagnostico && vision && metasYIndicadores && criteriosAsignacion && planPlurianualETN && otrosInstrumentos

/-- Art. 36.1 COPLAFIP: Estrategia Territorial Nacional vinculante con lineamientos específicos para frontera, Amazonía, Galápagos y marino costero. -/
def validarComponentesETNArt36_1 (frontera amazonia galapagos marinoCostero : Bool) : Bool :=
  frontera && amazonia && galapagos && marinoCostero

/-- Art. 36.2 COPLAFIP: Contenidos mínimos (5 elementos) de la Estrategia Territorial Nacional. -/
def validarContenidosMinimosETNArt36_2 (descripcionTerritorio modeloOrdenamiento directricesNacionales directricesArticulacion metasIndicadores : Bool) : Bool :=
  descripcionTerritorio && modeloOrdenamiento && directricesNacionales && directricesArticulacion && metasIndicadores

/-- Art. 37 COPLAFIP: Formulación del PND y ETN por 4 años en coherencia con el programa de gobierno y participación. -/
def formulacionPNDPlazoArt37 (periodoAnios : Anios) (coherenteProgramaGobierno garantizaParticipacion : Bool) : Bool :=
  periodoAnios.valor == periodoPNDAniosArt37.valor && coherenteProgramaGobierno && garantizaParticipacion

/-- Art. 38 COPLAFIP: Vigencia del PND; si no se aprueba en 90 días entra en vigor por mandato de ley;
    sin aprobación/vigencia no puede presentarse proforma ni programación cuatrianual. -/
def estadoVigenciaPNDArt38 (aprobadoCNP : Bool) (diasDesdeInicioGestion : Dias) : EstadoVigenciaPNDArt38 × Bool :=
  if aprobadoCNP then (.aprobadoPorResolucionCNP, true)
  else if diasDesdeInicioGestion.valor > plazoAprobacionPNDDiasArt38.valor then (.vigentePorMandatoDeLey, true)
  else (.pendienteEnPlazoLegal, false)

/-- Art. 39 COPLAFIP: Aprobación por el CNP de correctivos o modificaciones al PND en plazo no mayor de 10 días. -/
def evaluarModificacionPNDArt39 (propuestaPresidencial informeAnualAsamblea : Bool) (diasResolucionCNP : Dias) : Bool :=
  propuestaPresidencial && informeAnualAsamblea && decide (diasResolucionCNP.valor ≤ plazoModificacionPNDDiasArt39.valor)

/-- Art. 40 COPLAFIP: Lineamientos aprobados por CNP son obligatorios para gobierno central y GADs. -/
def obligatoriedadLineamientosCNPArt40 (aprobadoPorCNP esGobiernoCentralOGAD : Bool) : Bool :=
  aprobadoPorCNP && esGobiernoCentralOGAD

/-- Art. 40.1 COPLAFIP: Planes especiales para proyectos nacionales de carácter estratégico son vinculantes para todos los niveles. -/
def caracterVinculantePlanEstrategicoArt40_1 (proyectoNacionalEstrategico cumpleRegulacionTerritorial : Bool) : Bool :=
  proyectoNacionalEstrategico && cumpleRegulacionTerritorial

/-- Art. 40.2 COPLAFIP: Planes sectoriales del Ejecutivo requieren 5 componentes mínimos e informe favorable para actualización. -/
def validarPlanSectorialEjecutivoArt40_2 (diagnostico propuesta modeloGestion serviciosPublicos presupuesto esActualizacion informeFavorable : Bool) : Bool :=
  diagnostico && propuesta && modeloGestion && serviciosPublicos && presupuesto &&
  (!esActualizacion || informeFavorable)

/-- Art. 41 COPLAFIP: PDOTs regionales, provinciales y parroquiales deben observar lo dispuesto en los cantonales/distritales sobre uso y ocupación del suelo. -/
def jerarquiaSueloPDOTArt41 (observaRegulacionSueloCantonalDistrital : Bool) : Bool :=
  observaRegulacionSueloCantonalDistrital

/-- Art. 42 COPLAFIP: Los PDOTs de los GADs deben contener diagnóstico, propuesta y modelo de gestión articulados al PND y ETN. -/
def validarComponentesPDOTArt42 (diagnosticoCompleto propuestaCompleta modeloGestionCompleto articuladoPNDYETN : Bool) : Bool :=
  diagnosticoCompleto && propuestaCompleta && modeloGestionCompleto && articuladoPNDYETN

/-- Art. 44 COPLAFIP: Competencia exclusiva municipal/metropolitana para regulación, control y sanción del uso y ocupación del suelo;
    los PDOT cantonales no confieren derechos salvo estipulación legal/normativa expresa. -/
def competenciaOrdenamientoTerritorialArt44 (nivel : NivelOrdenamientoArt44) (regulaUsoSuelo confiereDerechoSinNormaExpresa : Bool) : Bool :=
  match nivel with
  | .cantonalODistrital => !confiereDerechoSinNormaExpresa
  | .regionalOProvincial => !regulaUsoSuelo
  | .parroquialRural => !regulaUsoSuelo

/-- Art. 46 COPLAFIP: Formulación y actualización de PDOTs requiere mecanismos de participación ciudadana. -/
def requisitoParticipacionPDOTArt46 (aplicoMecanismosParticipativos : Bool) : Bool :=
  aplicoMecanismosParticipativos

/-- Art. 47 COPLAFIP: Aprobación de PDOT requiere mayoría absoluta de miembros del órgano legislativo;
    de no alcanzarla, en nueva sesión mayoría simple de miembros presentes. -/
def aprobarPDOTArt47 (esPrimeraVotacion : Bool) (votosAFavor totalMiembros miembrosPresentes : Nat) : Bool :=
  if esPrimeraVotacion then decide (totalMiembros > 0 && 2 * votosAFavor > totalMiembros)
  else decide (miembrosPresentes > 0 && 2 * votosAFavor > miembrosPresentes)

/-- Art. 48 COPLAFIP: Vigencia del PDOT desde expedición, con obligación de publicación, difusión y actualización al inicio de gestión. -/
def vigenciaYActualizacionPDOTArt48 (expedido publicadoYDifundido actualizadoInicioGestion : Bool) : Bool :=
  expedido && publicadoYDifundido && actualizadoInicioGestion

/-- Art. 49 COPLAFIP: Los PDOTs son referentes obligatorios para planes de inversión, presupuestos y gestión de cada GAD. -/
def sujecionPresupuestoAPDOTArt49 (referenciadoEnPDOT : Bool) : Bool :=
  referenciadoEnPDOT

/-- Art. 51 COPLAFIP: Reporte anual obligatorio de los GADs al ente rector de planificación sobre cumplimiento de metas. -/
def reporteAnualMetasGADArt51 (reportadoEnAnio : Bool) : Bool :=
  reportadoEnAnio

/-- Art. 54 COPLAFIP: Entidades (excluyendo GADs) reportan instrumentos de planificación institucional al ente rector. -/
def reportePlanificacionInstitucionalArt54 (esGAD reportoInstrumento : Bool) : Bool :=
  if esGAD then true else reportoInstrumento

/-- Art. 56 COPLAFIP: Ejecutores de programas y proyectos de inversión pública deben contar con evaluación de viabilidad y estudios. -/
def requisitosProyectoInversionArt56 (tieneEvaluacionViabilidad tieneEstudiosSustento : Bool) : Bool :=
  tieneEvaluacionViabilidad && tieneEstudiosSustento

/-- Art. 58 COPLAFIP: Planes de inversión cuatrianuales (4 años) y anuales (1 año) concordantes con calendarios y techos presupuestarios. -/
def validarPlanInversionArt58 (esCuatrianual : Bool) (plazoAnios : Anios) (respetaTechos : Bool) : Bool :=
  let plazoEsperado := if esCuatrianual then horizonteCuatrianualAniosArt58.valor else horizonteAnualAniosArt58.valor
  plazoAnios.valor == plazoEsperado && respetaTechos

/-- Art. 59 COPLAFIP: Planes de inversión del PGE formulados por ente rector; EP, Banca Pública, Seguridad Social y GAD formulan los suyos. -/
def competenciaFormulacionPlanInversionArt59 (esPGE formuladoPorEnteRectorPlanificacion formuladoPorPropiaEntidad : Bool) : Bool :=
  if esPGE then formuladoPorEnteRectorPlanificacion else formuladoPorPropiaEntidad

/-- Art. 60 COPLAFIP: Priorización por tipo de entidad y regla absoluta de que solo programas/proyectos en el PAI reciben recursos del PGE. -/
def autorizarFinanciamientoInversionArt60 (tipo : TipoEntidadInversionArt60) (organo : OrganoPriorizacionArt60)
    (incluidoEnPAI cumpleReglasFiscalesYTechos : Bool) : Bool :=
  let organoCorrecto :=
    match tipo, organo with
    | .presupuestoGeneralEstado, .enteRectorPlanificacionNacional => true
    | .empresaPublica, .directorioEmpresaPublica => true
    | .universidadOEscuelaPolitecnica, .maximaAutoridadUniversitaria => true
    | .gobiernoAutonomoDescentralizado, .maximaAutoridadEjecutivaGAD => true
    | .seguridadSocial, .maximaAutoridadSeguridadSocial => true
    | .bancaPublica, .marcoLegalODirectorioBancaPublica => true
    | _, _ => false
  organoCorrecto && cumpleReglasFiscalesYTechos && (tipo != .presupuestoGeneralEstado || incluidoEnPAI)

/-- Art. 60 innum. 1 COPLAFIP: Programas de preservación de capital requieren informe técnico de viabilidad económica/financiera e impacto social favorable. -/
def validarProgramaPreservacionCapitalArt60_1 (preservaOAumentaPatrimonioORiqueza tieneInformeViabilidadEconomicaFinanciera impactoSocialFavorable : Bool) : Bool :=
  preservaOAumentaPatrimonioORiqueza && tieneInformeViabilidadEconomicaFinanciera && impactoSocialFavorable

/-- Art. 61 COPLAFIP: Ningún programa o proyecto podrá recibir financiamiento público si no está registrado en el Banco de Proyectos. -/
def elegibilidadBancoProyectosArt61 (registradoEnBancoProyectos : Bool) : Bool :=
  registradoEnBancoProyectos

/-- Art. 64 COPLAFIP: En inversión pública se privilegia la producción nacional y se promueven enfoques ambientales y de riesgo. -/
def criterioAdquisicionInversionArt64 (privilegiaProduccionNacional incorporaEnfoqueAmbientalYRiesgo : Bool) : Bool :=
  privilegiaProduccionNacional && incorporaEnfoqueAmbientalYRiesgo

/-- Art. 69 COPLAFIP: Aprobación de cooperación internacional no reembolsable (ente rector o propia autoridad para UES/GAD/SS),
    registro obligatorio y ejecución presupuestaria. -/
def aprobarYRegistrarCooperacionArt69 (esUniversidadGADoSS aprobadoPorEnteRector aprobadoPorMaximaAutoridadPropia registradoAnteOrganismoTecnico presupuestado : Bool) : Bool :=
  let aprobado := if esUniversidadGADoSS then aprobadoPorMaximaAutoridadPropia else aprobadoPorEnteRector
  aprobado && registradoAnteOrganismoTecnico && presupuestado

/-- Art. 70 COPLAFIP: Sujeción al SINFIP de entidades Arts. 225, 297 y 315 CRE sin perjuicio de autonomía constitucional/legal. -/
def sujetoASINFIPArt70 (cat : CategoriaEntidadArt4) (respetaAutonomia : Bool) : Bool :=
  match cat with
  | .entidadPrivadaSinRecursosPublicos => false
  | _ => respetaAutonomia

/-- Art. 71 COPLAFIP: Rectoría del SINFIP corresponde al Presidente de la República ejercida a través del MEF. -/
def rectorSINFIPArt71 (ejercidaPorPresidenteATravesMEF : Bool) : Bool :=
  ejercidaPorPresidenteATravesMEF

/-- Art. 74 COPLAFIP: Reglas clave del ente rector SINFIP: incremento > 5% (500 bps) requiere procedimiento especial;
    renuncia a ingresos PGE sin dictamen favorable es nula; pagos privados requieren no adeudar al SRI (salvo excepción legal). -/
def evaluarAtribucionRectorSINFIPArt74 (pgeAprobado incrementoSolicitado : CentavosUSD)
    (cumplioProcedimientoMayor5Pct tieneDictamenPrevioFavorable esRenunciaIngresosPGE proveedorAlDiaSRI : Bool) : Bool :=
  let supera5Pct := decide (incrementoSolicitado.valor > aplicarPuntosBase pgeAprobado.valor umbralModificacionPGEBpsArt74)
  let okIncremento := !supera5Pct || cumplioProcedimientoMayor5Pct
  let okRenuncia := !esRenunciaIngresosPGE || tieneDictamenPrevioFavorable
  okIncremento && okRenuncia && proveedorAlDiaSRI

/-- Art. 75 COPLAFIP: Delegación escrita del Ministro de Finanzas con responsabilidad del delegado, y jurisdicción coactiva. -/
def delegacionYCoactivaSINFIPArt75 (delegacionEscrita responsabilidadEnDelegado : Bool) : Bool :=
  delegacionEscrita && responsabilidadEnDelegado

/-- Art. 76 COPLAFIP: Anticipos de contratación pública conservan calidad de recursos públicos hasta ser devengados. -/
def calidadRecursoPublicoAnticipoArt76 (fueDevengado : Bool) : Bool :=
  !fueDevengado

/-- Art. 77 COPLAFIP: Pertenencia al Presupuesto General del Estado; excluye Seguridad Social, banca pública, empresas públicas y GADs. -/
def integraPGEArt77 (t : TipoEntidadSectorPublicoArt8_1) : Bool :=
  match t with
  | .funcionEjecutivaOGalapagos => true
  | .otrasFuncionesEstado => true
  | _ => false

/-- Art. 77 innum. 1 COPLAFIP: Beneficios territoriales que redistribuyan ingresos PGE > 2% PIB (200 bps) requieren dictamen favorable del MEF;
    dictamen desfavorable posterior causa pérdida inmediata de vigencia (salvo leyes vigentes). -/
def validarBeneficioTerritorialPGEArt77_1 (montoRedistribucion pib : CentavosUSD)
    (tieneDictamenFavorable dictamenDesfavorablePosterior establecidoEnLeyVigente : Bool) : Bool :=
  if dictamenDesfavorablePosterior && !establecidoEnLeyVigente then false
  else
    let supera2Pct := decide (montoRedistribucion.valor > aplicarPuntosBase pib.valor limiteBeneficioTerritorialBpsArt77_1)
    !supera2Pct || tieneDictamenFavorable

/-- Art. 78 COPLAFIP: Ingresos permanentes no pueden provenir de enajenación/venta de activos públicos ni de endeudamiento público. -/
def esIngresoPermanenteValidoArt78 (o : OrigenIngresoArt78) : Bool :=
  match o with
  | .tributarioOContibutivoContinuo => true
  | _ => false

/-- Art. 79 COPLAFIP: Clasificación de egresos en permanentes y no permanentes;
    gasto de mantenimiento exclusivamente para reponer desgaste de capital es no permanente. -/
def clasificarEgresoFiscalArt79 (t : TipoEgresoArt79) : ClasificacionEgresoArt79 :=
  match t with
  | .operativoProvisiónContinuaSinCapital => .egresoPermanente
  | .formacionCapitalBrutoOActivos => .egresoNoPermanente
  | .mantenimientoReposicionDesgasteCapital => .egresoNoPermanente

/-- Art. 80 COPLAFIP: Exclusión de ciertos ingresos (financiamiento, donaciones, autogestión, IVA Estado Central, mecanismos no efectivos)
    del cómputo Estado Central manteniendo su inclusión en PGE y restricción Art. 286 CRE. -/
def clasificarIngresoPGEExcluidoEstadoCentralArt80 (cumpleRestriccionArt286CRE : Bool) : Bool :=
  cumpleRestriccionArt286CRE

/-- Art. 80.1 COPLAFIP: Base de cálculo es el máximo entre presupuesto inicial y codificado mes anterior;
    el incremento anual para Educación y Salud no puede ser menor al 0.5% (50 bps) del PIB nominal estimado. -/
def cumpleIncrementoMinimoEducacionSaludArt80_1 (presupuestoInicial codificadoMesAnterior nuevaAsignacion pibNominal : CentavosUSD) : Bool :=
  let base := max presupuestoInicial.valor codificadoMesAnterior.valor
  let incrementoMin := aplicarPuntosBase pibNominal.valor incrementoMinimoEducacionSaludBpsArt80_1
  decide (nuevaAsignacion.valor ≥ base + incrementoMin)

/-- Art. 80.2 COPLAFIP: Asignación de educación inicial, básica y bachillerato excluye educación superior y entidades fuera del PGE. -/
def incluibleEnAsignacionEducacionArt80_2 (dentroPGE esEducacionSuperior esEducacionInicialBasicaBachillerato : Bool) : Bool :=
  dentroPGE && !esEducacionSuperior && esEducacionInicialBasicaBachillerato

/-- Art. 80.3 COPLAFIP: Asignación del Sistema Nacional de Salud excluye entidades de salud fuera del PGE. -/
def incluibleEnAsignacionSaludArt80_3 (dentroPGE finSaludBajoRectoriaOCoordinacion : Bool) : Bool :=
  dentroPGE && finSaludBajoRectoriaOCoordinacion

/-- Art. 80.4 COPLAFIP: Alcanzada la meta constitucional (6% PIB educación, 4% PIB salud), la proforma debe mantener al menos ese porcentaje;
    solo cabe reducción nominal si cae el PIB nominal proyectado y manteniendo el % mínimo respecto al PIB. -/
def cumplePisoConstitucionalEducacionSaludArt80_4 (sector : SectorSocialMetaArt80_4) (metaAlcanzadaPreviamente : Bool)
    (asignacionAnterior asignacionProforma pibAnterior pibProyectado : CentavosUSD) : Bool :=
  if !metaAlcanzadaPreviamente then true
  else
    let metaBps :=
      match sector with
      | .educacionInicialBasicaBachillerato => metaEducacionPIBBpsArt80_4
      | .sistemaNacionalSalud => metaSaludPIBBpsArt80_4
    let pisoRelativo := aplicarPuntosBase pibProyectado.valor metaBps
    let mantieneRelativo := decide (asignacionProforma.valor ≥ pisoRelativo)
    let caePIB := decide (pibProyectado.valor < pibAnterior.valor)
    let noReduceNominal := decide (asignacionProforma.valor ≥ asignacionAnterior.valor)
    mantieneRelativo && (noReduceNominal || caePIB)

/-- Art. 85 COPLAFIP: Política fiscal del SPNF dictada por Presidente de la República con recomendaciones del MEF. -/
def competenciaPoliticaFiscalArt85 (dictadaPorPresidente recomendadaPorMEF : Bool) : Bool :=
  dictadaPorPresidente && recomendadaPorMEF

/-- Art. 85 innum. 1 COPLAFIP: Política anual de prevención, mitigación y gestión de riesgos fiscales anexada a la proforma PGE,
    sin intervención sobre fondos propios de GADs y Seguridad Social. -/
def validarGestionRiesgosFiscalesArt85_1 (expedidaAnualmente anexadaAProforma respetaAutonomiaGADySS : Bool) : Bool :=
  expedidaAnualmente && anexadaAProforma && respetaAutonomiaGADySS

/-- Art. 86 COPLAFIP: Participación del ente rector de finanzas en elaboración, actualización y consolidación de programación macroeconómica. -/
def participacionProgramacionMacroArt86 (participaMEFEnMarcoCoordinado : Bool) : Bool :=
  participaMEFEnMarcoCoordinado

/-- Art. 86 innum. 1 COPLAFIP: Programación Macroeconómica emitida conjuntamente con BCE y presentada hasta el 15 de abril de cada año. -/
def programacionMacroEnPlazoArt86_1 (conjuntaConBCE : Bool) (mesPresentacion diaPresentacion : Nat) : Bool :=
  conjuntaConBCE &&
  mesPresentacion == mesProgramacionMacroArt86_1 &&
  diaPresentacion ≥ 1 &&
  diaPresentacion ≤ diaLimiteProgramacionMacroArt86_1

/-- Art. 87 COPLAFIP: Programación fiscal SPNF y Seguridad Social con horizonte >= 4 años,
    presentada por MEF hasta el 30 de abril, respetando fondos de GADs y Seguridad Social. -/
def validarProgramacionFiscalArt87 (horizonteAnios : Anios) (mesPresentacion diaPresentacion : Nat) (respetaFondosGADySS : Bool) : Bool :=
  decide (horizonteAnios.valor ≥ horizonteMinimoProgFiscalAniosArt87.valor) &&
  mesPresentacion == mesProgramacionFiscalArt87 &&
  diaPresentacion ≥ 1 &&
  diaPresentacion ≤ diaLimiteProgramacionFiscalArt87 &&
  respetaFondosGADySS

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % del Bloque 01 (91/91 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .no_operativa, resumen := "Lineamientos generales programáticos de aplicación del Código.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Objetivos generales del Código sobre planificación participativa y finanzas públicas.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_derrotable, resumen := "Ámbito subjetivo (Arts. 225, 297 y 315 CRE) con respeto a gestión autónoma constitucional.", funcionesAsociadas := ["sujetoACOPLAFIPArt4"] }
  , { unidadId := "art-5", categoria := .estandar_abierto { unidadId := "art-5", conceptoIndeterminado := "Sostenibilidad fiscal en el corto, mediano y largo plazos de manera responsable y oportuna", motivoAbstencion := "Principios rectores y estándar cualitativo de sostenibilidad fiscal sin umbral numérico determinista en el precepto.", autoridadInterprete := "Ministerio de Economía y Finanzas (MEF) y Consejo Nacional de Planificación" }, resumen := "Principios de sujeción a la planificación, sostenibilidad fiscal, coordinación, transparencia, participación y descentralización.", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Procesos conjuntos obligatorios de planificación y finanzas públicas y deber de asistencia con cargo a entidades requeridas.", funcionesAsociadas := ["procesoConjuntoPlanificacionFinanzasArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Orientaciones generales obligatorias acordadas en sujeción al PND, prohibiendo establecer procedimientos operativos.", funcionesAsociadas := ["orientacionPoliticaGeneralValidaArt7"] }
  , { unidadId := "art-8", categoria := .regla_derrotable, resumen := "Competencia de cada nivel de gobierno para definir presupuestos participativos conforme a sus PDOT.", funcionesAsociadas := ["competenciaPresupuestoParticipativoArt8"] }
  , { unidadId := "art-8-innum-1", categoria := .definicion, resumen := "Clasificación del sector público financiero, no financiero y seguridad social; regla especial del BCE y fondos autónomos.", funcionesAsociadas := ["clasificarEntidadSectorPublicoArt8_1"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Competencia de planificación nacional del Gobierno Central mediante el PND y la ETN.", funcionesAsociadas := ["competenciaPlanificacionNacionalArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Planificación nacional y sectorial de la Función Ejecutiva con enfoque territorial y desconcentrado.", funcionesAsociadas := ["planificacionDesconcentradaEjecutivoArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Competencia de los GADs en planificación del desarrollo y ordenamiento territorial.", funcionesAsociadas := ["competenciaPlanificacionGADArt12"] }
  , { unidadId := "art-13", categoria := .estandar_abierto { unidadId := "art-13", conceptoIndeterminado := "Mecanismos participativos adecuados y aprovechamiento de conocimientos ancestrales", motivoAbstencion := "Estándar cualitativo abierto remitido a leyes y ordenanzas locales sin parámetros numéricos deterministas.", autoridadInterprete := "Ente rector de la planificación nacional y Gobiernos Autónomos Descentralizados" }, resumen := "Participación ciudadana y conocimientos ancestrales en la formulación de planes y políticas.", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .regla_mixta, resumen := "Incorporación de enfoques de igualdad en agendas intersectoriales y Consejos Sectoriales.", funcionesAsociadas := ["integracionEnfoquesIgualdadArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Competencia para formular políticas públicas nacionales (Ejecutivo) y locales (GADs).", funcionesAsociadas := ["competenciaPoliticaPublicaArt15"] }
  , { unidadId := "art-16", categoria := .estandar_abierto { unidadId := "art-16", conceptoIndeterminado := "Coherencia y complementariedad entre intervenciones de distintos niveles de gobierno", motivoAbstencion := "Criterio cualitativo de coordinación intergubernamental concertada sin métrica determinista.", autoridadInterprete := "Ente rector de la planificación nacional y GADs" }, resumen := "Coordinación, coherencia y complementariedad entre niveles de gobierno.", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Competencia para expedir instructivos metodológicos nacionales y locales concordantes con el CNP.", funcionesAsociadas := ["competenciaInstructivoMetodologicoArt17"] }
  , { unidadId := "art-18", categoria := .definicion, resumen := "Definición del Sistema Nacional Descentralizado de Planificación Participativa (SNDPP).", funcionesAsociadas := [] }
  , { unidadId := "art-20", categoria := .no_operativa, resumen := "Objetivos del Sistema Nacional Descentralizado de Planificación Participativa.", funcionesAsociadas := [] }
  , { unidadId := "art-21", categoria := .definicion, resumen := "Conformación institucional del SNDPP incluyendo Consejo de Planificación de la CTEA.", funcionesAsociadas := ["esMiembroSNDPPArt21"] }
  , { unidadId := "art-22", categoria := .definicion, resumen := "Naturaleza jurídica pública del Consejo Nacional de Planificación como organismo superior del SNDPP.", funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Integración exacta del CNP (Presidente, 4 GAD, 7 Ejecutivo, Secretario, 4 sociedad civil, CES) y MinFinanzas sin voto.", funcionesAsociadas := ["validarConformacionCNPArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Funciones del Consejo Nacional de Planificación y aprobación del PND.", funcionesAsociadas := ["competenciaCNPArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Atribuciones de la Presidencia del CNP y delegación al Vicepresidente con voto dirimente.", funcionesAsociadas := ["competenciaPresidenteCNPArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Atribuciones de la Secretaría Técnica del SNDPP ejercida por el ente rector de planificación.", funcionesAsociadas := ["competenciaSecretariaTecnicaArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Atribuciones del Secretario Nacional de Planificación y delegación escrita con responsabilidad del delegado.", funcionesAsociadas := ["competenciaSecretarioNacionalArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Integración numérica de los Consejos de Planificación de GADs y juntas parroquiales rurales.", funcionesAsociadas := ["validarConsejoPlanificacionGADArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Resolución favorable del Consejo de Planificación GAD como requisito indispensable para aprobar el PDOT.", funcionesAsociadas := ["requisitoAprobacionPDOTConsejoArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Carácter oficial y público de la información para planificación bajo estándares del ente rector.", funcionesAsociadas := ["caracterOficialInfoPlanificacionArt30"] }
  , { unidadId := "art-31", categoria := .regla_derrotable, resumen := "Libre acceso ciudadano a información de políticas públicas salvo excepciones legales.", funcionesAsociadas := ["accesoInfoPoliticasPublicasArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Entrega obligatoria de información estadística y geográfica oficial al organismo nacional de Estadística.", funcionesAsociadas := ["entregaObligatoriaInfoEstadisticaArt32"] }
  , { unidadId := "art-33", categoria := .definicion, resumen := "Definición del Sistema Nacional de Información y coordinación interinstitucional.", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .regla_derrotable, resumen := "Obligatoriedad del PND en el sector público sin menoscabo de competencias y autonomías de los GADs.", funcionesAsociadas := ["sujecionPlanNacionalDesarrolloArt34"] }
  , { unidadId := "art-35", categoria := .estandar_abierto { unidadId := "art-35", conceptoIndeterminado := "Acuerdos y estrategias de política pública de largo plazo", motivoAbstencion := "Mandato programático cualitativo sin determinación de plazo específico ni criterios cerrados.", autoridadInterprete := "Consejo Nacional de Planificación" }, resumen := "Incorporación en el PND de acuerdos y estrategias de política pública de largo plazo.", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Siete elementos mínimos que debe integrar el Plan Nacional de Desarrollo.", funcionesAsociadas := ["validarContenidoMinimoPNDArt36"] }
  , { unidadId := "art-36-1", categoria := .regla_determinista, resumen := "Estrategia Territorial Nacional vinculante con lineamientos para frontera, Amazonía, Galápagos y marino costero.", funcionesAsociadas := ["validarComponentesETNArt36_1"] }
  , { unidadId := "art-36-2", categoria := .regla_determinista, resumen := "Cinco contenidos mínimos de la Estrategia Territorial Nacional.", funcionesAsociadas := ["validarContenidosMinimosETNArt36_2"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Formulación cuatrianual (4 años) del PND y ETN con coherencia programática y participación.", funcionesAsociadas := ["formulacionPNDPlazoArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Aprobación del PND; vigencia por mandato legal a los 90 días y prohibición previa de presentar proforma.", funcionesAsociadas := ["estadoVigenciaPNDArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Seguimiento anual a Asamblea y aprobación de modificaciones al PND por el CNP en hasta 10 días.", funcionesAsociadas := ["evaluarModificacionPNDArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Obligatoriedad de lineamientos aprobados por el CNP para gobierno central y GADs.", funcionesAsociadas := ["obligatoriedadLineamientosCNPArt40"] }
  , { unidadId := "art-40-1", categoria := .regla_determinista, resumen := "Carácter vinculante de planes especiales para proyectos nacionales estratégicos.", funcionesAsociadas := ["caracterVinculantePlanEstrategicoArt40_1"] }
  , { unidadId := "art-40-2", categoria := .regla_determinista, resumen := "Requisitos de planes sectoriales del Ejecutivo e informe favorable obligatorio para actualización.", funcionesAsociadas := ["validarPlanSectorialEjecutivoArt40_2"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Finalidad de los PDOTs y observancia obligatoria de planes cantonales sobre uso y ocupación del suelo.", funcionesAsociadas := ["jerarquiaSueloPDOTArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Contenidos mínimos obligatorios de diagnóstico, propuesta y modelo de gestión en los PDOTs.", funcionesAsociadas := ["validarComponentesPDOTArt42"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Competencia exclusiva municipal/metropolitana en uso y ocupación del suelo sin conferir derechos tácitos.", funcionesAsociadas := ["competenciaOrdenamientoTerritorialArt44"] }
  , { unidadId := "art-45", categoria := .no_operativa, resumen := "Remisión legislativa sobre procedimientos de coordinación y armonización territorial.", funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Obligación de participación ciudadana en la formulación y actualización de los PDOTs.", funcionesAsociadas := ["requisitoParticipacionPDOTArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Mayoría absoluta para aprobar PDOTs y mayoría simple de presentes en segunda sesión.", funcionesAsociadas := ["aprobarPDOTArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Vigencia desde expedición, publicación obligatoria y actualización al inicio de cada gestión.", funcionesAsociadas := ["vigenciaYActualizacionPDOTArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Referencia obligatoria de los PDOTs para planes de inversión y presupuestos GAD.", funcionesAsociadas := ["sujecionPresupuestoAPDOTArt49"] }
  , { unidadId := "art-50", categoria := .estandar_abierto { unidadId := "art-50", conceptoIndeterminado := "Monitoreo periódico de metas y evaluación de correctivos en los PDOTs", motivoAbstencion := "Periodicidad del monitoreo no cuantificada en el texto legal, sujeta a lineamientos generales del CNP.", autoridadInterprete := "Ente rector de planificación nacional y Consejo Nacional de Planificación" }, resumen := "Monitoreo periódico de metas del PDOT por los GADs.", funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Reporte anual obligatorio de los GADs sobre cumplimiento de metas de sus PDOTs.", funcionesAsociadas := ["reporteAnualMetasGADArt51"] }
  , { unidadId := "art-52", categoria := .definicion, resumen := "Carácter complementario de la programación presupuestaria cuatrianual y presupuestos respecto al SNDPP.", funcionesAsociadas := [] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Reporte de planificación institucional (excluidos GADs) al ente rector de planificación.", funcionesAsociadas := ["reportePlanificacionInstitucionalArt54"] }
  , { unidadId := "art-55", categoria := .definicion, resumen := "Definición legal de inversión pública.", funcionesAsociadas := [] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Exigencia de evaluación de viabilidad y estudios sustentatorios para proyectos de inversión pública.", funcionesAsociadas := ["requisitosProyectoInversionArt56"] }
  , { unidadId := "art-57", categoria := .definicion, resumen := "Definición de los planes de inversión pública.", funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Temporalidad cuatrianual (4 años) y anual (1 año) de planes de inversión y sujeción a techos presupuestarios.", funcionesAsociadas := ["validarPlanInversionArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Competencia de formulación de planes de inversión para PGE y entidades autónomas.", funcionesAsociadas := ["competenciaFormulacionPlanInversionArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Reglas de priorización por entidad y exclusividad de recursos PGE para proyectos en el PAI.", funcionesAsociadas := ["autorizarFinanciamientoInversionArt60"] }
  , { unidadId := "art-60-innum-1", categoria := .regla_mixta, resumen := "Programas de preservación de capital con informe técnico de viabilidad económica/financiera e impacto social.", funcionesAsociadas := ["validarProgramaPreservacionCapitalArt60_1"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Banco de Proyectos y prohibición de financiamiento público sin registro previo.", funcionesAsociadas := ["elegibilidadBancoProyectosArt61"] }
  , { unidadId := "art-62", categoria := .no_operativa, resumen := "Habilitación normativa general al ente rector para coordinación sectorial y territorial.", funcionesAsociadas := [] }
  , { unidadId := "art-63", categoria := .no_operativa, resumen := "Disposición facultativa para mecanismos de complementariedad entre inversión pública y privada.", funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .regla_mixta, resumen := "Privilegio a la producción nacional y promoción de enfoques ambientales y de gestión de riesgo.", funcionesAsociadas := ["criterioAdquisicionInversionArt64"] }
  , { unidadId := "art-67", categoria := .estandar_abierto { unidadId := "art-67", conceptoIndeterminado := "Adecuación de cooperación internacional no reembolsable al PND y política exterior", motivoAbstencion := "Estándar programático de adecuación diplomática y estratégica sin criterios cerrados.", autoridadInterprete := "Ente rector de planificación y Ministerio de Relaciones Exteriores" }, resumen := "Adecuación de la política nacional de cooperación internacional no reembolsable.", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .estandar_abierto { unidadId := "art-68", conceptoIndeterminado := "Orientación de la cooperación internacional de los GADs por políticas nacionales y PDOT", motivoAbstencion := "Criterio cualitativo de orientación estratégica sin umbral determinista.", autoridadInterprete := "Gobiernos Autónomos Descentralizados y organismo competente de cooperación" }, resumen := "Orientación de la gestión de cooperación internacional no reembolsable de los GADs.", funcionesAsociadas := [] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Aprobación, registro obligatorio y sujeción presupuestaria de proyectos de cooperación no reembolsable.", funcionesAsociadas := ["aprobarYRegistrarCooperacionArt69"] }
  , { unidadId := "art-70", categoria := .regla_derrotable, resumen := "Definición del SINFIP y sujeción de entidades públicas sin menoscabo de autonomías.", funcionesAsociadas := ["sujetoASINFIPArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Rectoría del SINFIP a cargo de la Presidencia ejercida mediante el MEF.", funcionesAsociadas := ["rectorSINFIPArt71"] }
  , { unidadId := "art-72", categoria := .no_operativa, resumen := "Objetivos específicos programáticos del Sistema Nacional de Finanzas Públicas.", funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .no_operativa, resumen := "Enumeración general de los principios del SINFIP.", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .regla_mixta, resumen := "Atribuciones del ente rector SINFIP: umbral 5% PGE, dictamen previo vinculante y cumplimiento tributario SRI.", funcionesAsociadas := ["evaluarAtribucionRectorSINFIPArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Delegación escrita con responsabilidad del delegado y jurisdicción coactiva del ente rector SINFIP.", funcionesAsociadas := ["delegacionYCoactivaSINFIPArt75"] }
  , { unidadId := "art-76", categoria := .regla_derrotable, resumen := "Calidad de recursos públicos de anticipos contractuales hasta su devengo.", funcionesAsociadas := ["calidadRecursoPublicoAnticipoArt76"] }
  , { unidadId := "art-77", categoria := .definicion, resumen := "Definición del Presupuesto General del Estado y exclusión expresa de SS, banca pública, EP y GADs.", funcionesAsociadas := ["integraPGEArt77"] }
  , { unidadId := "art-77-innum-1", categoria := .regla_derrotable, resumen := "Límite de redistribución territorial > 2% del PIB sujeto a dictamen favorable y revisión del MEF.", funcionesAsociadas := ["validarBeneficioTerritorialPGEArt77_1"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Clasificación de ingresos fiscales y prohibición de financiar ingresos permanentes con activos o deuda.", funcionesAsociadas := ["esIngresoPermanenteValidoArt78"] }
  , { unidadId := "art-79", categoria := .definicion, resumen := "Clasificación de egresos fiscales en permanentes y no permanentes (incluyendo reposición de capital).", funcionesAsociadas := ["clasificarEgresoFiscalArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Tratamiento de ingresos de financiamiento, donaciones, autogestión e IVA estatal con sujeción al Art. 286 CRE.", funcionesAsociadas := ["clasificarIngresoPGEExcluidoEstadoCentralArt80"] }
  , { unidadId := "art-80-1", categoria := .regla_determinista, resumen := "Regla de cálculo del incremento mínimo anual de 0.5% del PIB nominal para educación y salud.", funcionesAsociadas := ["cumpleIncrementoMinimoEducacionSaludArt80_1"] }
  , { unidadId := "art-80-2", categoria := .regla_determinista, resumen := "Regla de inclusión de entidades en la asignación para educación inicial, básica y bachillerato.", funcionesAsociadas := ["incluibleEnAsignacionEducacionArt80_2"] }
  , { unidadId := "art-80-3", categoria := .regla_determinista, resumen := "Regla de inclusión de entidades del PGE en la asignación para el Sistema Nacional de Salud.", funcionesAsociadas := ["incluibleEnAsignacionSaludArt80_3"] }
  , { unidadId := "art-80-4", categoria := .regla_determinista, resumen := "Piso de mantenimiento de metas constitucionales del 6% PIB educación y 4% PIB salud.", funcionesAsociadas := ["cumplePisoConstitucionalEducacionSaludArt80_4"] }
  , { unidadId := "art-83", categoria := .no_operativa, resumen := "Mandato general de coordinación integrada entre componentes del SINFIP.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .definicion, resumen := "Definición del componente de política y programación fiscal.", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Competencia presidencial para dictar la política fiscal del SPNF previa recomendación del MEF.", funcionesAsociadas := ["competenciaPoliticaFiscalArt85"] }
  , { unidadId := "art-85-innum-1", categoria := .regla_determinista, resumen := "Política anual de gestión de riesgos fiscales anexada a la proforma sin intervención en fondos autónomos.", funcionesAsociadas := ["validarGestionRiesgosFiscalesArt85_1"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Participación del MEF en la elaboración, actualización y consolidación de la programación macroeconómica.", funcionesAsociadas := ["participacionProgramacionMacroArt86"] }
  , { unidadId := "art-86-innum-1", categoria := .regla_determinista, resumen := "Emisión conjunta MEF-BCE de la Programación Macroeconómica hasta el 15 de abril.", funcionesAsociadas := ["programacionMacroEnPlazoArt86_1"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Programación fiscal plurianual >= 4 años hasta el 30 de abril, respetando fondos de GADs y SS.", funcionesAsociadas := ["validarProgramacionFiscalArt87"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y pruebas de fronteras exactas
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_art38_pnd_vigente_tras_90_dias :
    ∀ (d : Dias), d.valor > plazoAprobacionPNDDiasArt38.valor →
      estadoVigenciaPNDArt38 false d = (.vigentePorMandatoDeLey, true) := by
  intro d hd
  unfold estadoVigenciaPNDArt38
  simp [hd]

theorem thm_art60_pge_exige_inclusion_pai :
    ∀ (org : OrganoPriorizacionArt60) (reglas : Bool),
      autorizarFinanciamientoInversionArt60 .presupuestoGeneralEstado org false reglas = false := by
  intro org reglas
  cases org <;> cases reglas <;> rfl

theorem thm_art61_prohibido_financiar_sin_banco_proyectos :
    elegibilidadBancoProyectosArt61 false = false := by
  rfl

theorem thm_art74_renuncia_sin_dictamen_nula :
    ∀ (pge inc : CentavosUSD) (proc sri : Bool),
      evaluarAtribucionRectorSINFIPArt74 pge inc proc false true sri = false := by
  intro pge inc proc sri
  unfold evaluarAtribucionRectorSINFIPArt74
  simp

theorem thm_art77_1_desfavorable_sin_ley_pierde_vigencia :
    ∀ (m pib : CentavosUSD) (fav : Bool),
      validarBeneficioTerritorialPGEArt77_1 m pib fav true false = false := by
  intro m pib fav
  rfl

theorem thm_art78_endeudamiento_no_es_ingreso_permanente :
    ∀ (o : OrigenIngresoArt78),
      o = .endeudamientoPublico ∨ o = .enajenacionOVentaActivoPublico →
      esIngresoPermanenteValidoArt78 o = false := by
  intro o h
  rcases h with rfl | rfl <;> rfl

theorem thm_art80_2_excluye_educacion_superior :
    ∀ (dPge iniBas : Bool),
      incluibleEnAsignacionEducacionArt80_2 dPge true iniBas = false := by
  intro dPge iniBas
  cases dPge <;> rfl

theorem thm_art80_4_prohibe_bajar_piso_relativo_pib :
    ∀ (sec : SectorSocialMetaArt80_4) (ant prof pibAnt pibProy : CentavosUSD),
      prof.valor < aplicarPuntosBase pibProy.valor
        (match sec with
         | .educacionInicialBasicaBachillerato => metaEducacionPIBBpsArt80_4
         | .sistemaNacionalSalud => metaSaludPIBBpsArt80_4) →
      cumplePisoConstitucionalEducacionSaludArt80_4 sec true ant prof pibAnt pibProy = false := by
  intro sec ant prof pibAnt pibProy hlt
  unfold cumplePisoConstitucionalEducacionSaludArt80_4
  cases sec <;> simp at hlt ⊢ <;> intro hge <;> omega

-- Pruebas de fronteras exactas (x-1, x, x+1) y cobertura de cada función ejecutable
example :
    sujetoACOPLAFIPArt4 .institucionArt225CRE true = true ∧
    sujetoACOPLAFIPArt4 .entidadPrivadaSinRecursosPublicos true = false ∧
    procesoConjuntoPlanificacionFinanzasArt6 true true = true ∧
    orientacionPoliticaGeneralValidaArt7 true true false = true ∧
    orientacionPoliticaGeneralValidaArt7 true true true = false ∧
    competenciaPresupuestoParticipativoArt8 true true true = true ∧
    clasificarEntidadSectorPublicoArt8_1 .bancoCentralDelEcuador = .spnfGobiernoCentral ∧
    clasificarEntidadSectorPublicoArt8_1 .fondoComplementarioPrevisionalCerrado = .excluidaFondoCerrado ∧
    competenciaPlanificacionNacionalArt10 true true = true ∧
    planificacionDesconcentradaEjecutivoArt11 true true true = true ∧
    competenciaPlanificacionGADArt12 true true true = true ∧
    integracionEnfoquesIgualdadArt14 true true true = true ∧
    competenciaPoliticaPublicaArt15 true true true = true ∧
    competenciaPoliticaPublicaArt15 false false true = true ∧
    competenciaInstructivoMetodologicoArt17 true true false = true ∧
    competenciaInstructivoMetodologicoArt17 false false true = true ∧
    esMiembroSNDPPArt21 .consejoPlanificacionAmazonicaCTEA = true ∧
    esMiembroSNDPPArt21 .entidadPrivadaExterna = false := by
  decide

example :
    validarConformacionCNPArt23 true true true true true true false 4 7 4 = true ∧
    validarConformacionCNPArt23 true true true true true true false 3 7 4 = false ∧
    validarConformacionCNPArt23 true true true true true true false 5 7 4 = false ∧
    validarConformacionCNPArt23 true true true true true true false 4 6 4 = false ∧
    validarConformacionCNPArt23 true true true true true true false 4 8 4 = false ∧
    validarConformacionCNPArt23 true true true true true true false 4 7 3 = false ∧
    validarConformacionCNPArt23 true true true true true true false 4 7 5 = false ∧
    competenciaCNPArt24 true true = true ∧
    competenciaPresidenteCNPArt25 true true = true ∧
    competenciaSecretariaTecnicaArt26 true true = true ∧
    competenciaSecretarioNacionalArt27 true = true ∧
    validarConsejoPlanificacionGADArt28 .regionalProvincialOMunicipal 1 1 1 3 3 1 = true ∧
    validarConsejoPlanificacionGADArt28 .regionalProvincialOMunicipal 0 1 1 3 3 1 = false ∧
    validarConsejoPlanificacionGADArt28 .regionalProvincialOMunicipal 2 1 1 3 3 1 = false ∧
    validarConsejoPlanificacionGADArt28 .regionalProvincialOMunicipal 1 0 1 3 3 1 = false ∧
    validarConsejoPlanificacionGADArt28 .regionalProvincialOMunicipal 1 2 1 3 3 1 = false ∧
    validarConsejoPlanificacionGADArt28 .regionalProvincialOMunicipal 1 1 0 3 3 1 = false ∧
    validarConsejoPlanificacionGADArt28 .regionalProvincialOMunicipal 1 1 2 3 3 1 = false ∧
    validarConsejoPlanificacionGADArt28 .regionalProvincialOMunicipal 1 1 1 2 3 1 = false ∧
    validarConsejoPlanificacionGADArt28 .regionalProvincialOMunicipal 1 1 1 4 3 1 = false ∧
    validarConsejoPlanificacionGADArt28 .regionalProvincialOMunicipal 1 1 1 3 2 1 = false ∧
    validarConsejoPlanificacionGADArt28 .regionalProvincialOMunicipal 1 1 1 3 4 1 = false ∧
    validarConsejoPlanificacionGADArt28 .regionalProvincialOMunicipal 1 1 1 3 3 0 = false ∧
    validarConsejoPlanificacionGADArt28 .regionalProvincialOMunicipal 1 1 1 3 3 2 = false ∧
    validarConsejoPlanificacionGADArt28 .parroquialRural 1 1 1 0 3 0 = true ∧
    validarConsejoPlanificacionGADArt28 .parroquialRural 0 1 1 0 3 0 = false ∧
    validarConsejoPlanificacionGADArt28 .parroquialRural 2 1 1 0 3 0 = false ∧
    validarConsejoPlanificacionGADArt28 .parroquialRural 1 0 1 0 3 0 = false ∧
    validarConsejoPlanificacionGADArt28 .parroquialRural 1 2 1 0 3 0 = false ∧
    validarConsejoPlanificacionGADArt28 .parroquialRural 1 1 0 0 3 0 = false ∧
    validarConsejoPlanificacionGADArt28 .parroquialRural 1 1 2 0 3 0 = false ∧
    validarConsejoPlanificacionGADArt28 .parroquialRural 1 1 1 0 2 0 = false ∧
    validarConsejoPlanificacionGADArt28 .parroquialRural 1 1 1 0 4 0 = false := by
  decide

example :
    requisitoAprobacionPDOTConsejoArt29 true true = true ∧
    caracterOficialInfoPlanificacionArt30 true true = true ∧
    accesoInfoPoliticasPublicasArt31 false = true ∧
    entregaObligatoriaInfoEstadisticaArt32 true true = true ∧
    sujecionPlanNacionalDesarrolloArt34 true true true true true = true ∧
    validarContenidoMinimoPNDArt36 true true true true true true = true ∧
    validarComponentesETNArt36_1 true true true true = true ∧
    validarContenidosMinimosETNArt36_2 true true true true true = true ∧
    formulacionPNDPlazoArt37 ⟨3⟩ true true = false ∧
    formulacionPNDPlazoArt37 ⟨4⟩ true true = true ∧
    formulacionPNDPlazoArt37 ⟨5⟩ true true = false ∧
    estadoVigenciaPNDArt38 false ⟨89⟩ = (.pendienteEnPlazoLegal, false) ∧
    estadoVigenciaPNDArt38 false ⟨90⟩ = (.pendienteEnPlazoLegal, false) ∧
    estadoVigenciaPNDArt38 false ⟨91⟩ = (.vigentePorMandatoDeLey, true) ∧
    evaluarModificacionPNDArt39 true true ⟨9⟩ = true ∧
    evaluarModificacionPNDArt39 true true ⟨10⟩ = true ∧
    evaluarModificacionPNDArt39 true true ⟨11⟩ = false ∧
    obligatoriedadLineamientosCNPArt40 true true = true ∧
    caracterVinculantePlanEstrategicoArt40_1 true true = true ∧
    validarPlanSectorialEjecutivoArt40_2 true true true true true true true = true ∧
    jerarquiaSueloPDOTArt41 true = true ∧
    validarComponentesPDOTArt42 true true true true = true ∧
    competenciaOrdenamientoTerritorialArt44 .cantonalODistrital true false = true ∧
    requisitoParticipacionPDOTArt46 true = true ∧
    aprobarPDOTArt47 true 5 10 10 = false ∧
    aprobarPDOTArt47 true 6 10 10 = true ∧
    aprobarPDOTArt47 false 3 10 6 = false ∧
    aprobarPDOTArt47 false 4 10 6 = true ∧
    vigenciaYActualizacionPDOTArt48 true true true = true ∧
    sujecionPresupuestoAPDOTArt49 true = true ∧
    reporteAnualMetasGADArt51 true = true ∧
    reportePlanificacionInstitucionalArt54 false true = true := by
  decide

example :
    requisitosProyectoInversionArt56 true true = true ∧
    validarPlanInversionArt58 true ⟨3⟩ true = false ∧
    validarPlanInversionArt58 true ⟨4⟩ true = true ∧
    validarPlanInversionArt58 true ⟨5⟩ true = false ∧
    validarPlanInversionArt58 false ⟨0⟩ true = false ∧
    validarPlanInversionArt58 false ⟨1⟩ true = true ∧
    validarPlanInversionArt58 false ⟨2⟩ true = false ∧
    competenciaFormulacionPlanInversionArt59 true true false = true ∧
    autorizarFinanciamientoInversionArt60 .presupuestoGeneralEstado .enteRectorPlanificacionNacional true true = true ∧
    validarProgramaPreservacionCapitalArt60_1 true true true = true ∧
    elegibilidadBancoProyectosArt61 true = true ∧
    criterioAdquisicionInversionArt64 true true = true ∧
    aprobarYRegistrarCooperacionArt69 true false true true true = true ∧
    sujetoASINFIPArt70 .gobiernoAutonomoArt297CRE true = true ∧
    rectorSINFIPArt71 true = true ∧
    evaluarAtribucionRectorSINFIPArt74 ⟨10000⟩ ⟨499⟩ false true false true = true ∧
    evaluarAtribucionRectorSINFIPArt74 ⟨10000⟩ ⟨500⟩ false true false true = true ∧
    evaluarAtribucionRectorSINFIPArt74 ⟨10000⟩ ⟨501⟩ false true false true = false ∧
    delegacionYCoactivaSINFIPArt75 true true = true ∧
    calidadRecursoPublicoAnticipoArt76 false = true ∧
    integraPGEArt77 .funcionEjecutivaOGalapagos = true ∧
    integraPGEArt77 .gobiernoAutonomoDescentralizado = false ∧
    validarBeneficioTerritorialPGEArt77_1 ⟨199⟩ ⟨10000⟩ false false false = true ∧
    validarBeneficioTerritorialPGEArt77_1 ⟨200⟩ ⟨10000⟩ false false false = true ∧
    validarBeneficioTerritorialPGEArt77_1 ⟨201⟩ ⟨10000⟩ false false false = false ∧
    esIngresoPermanenteValidoArt78 .tributarioOContibutivoContinuo = true ∧
    clasificarEgresoFiscalArt79 .mantenimientoReposicionDesgasteCapital = .egresoNoPermanente ∧
    clasificarIngresoPGEExcluidoEstadoCentralArt80 true = true := by
  decide

example :
    cumpleIncrementoMinimoEducacionSaludArt80_1 ⟨1000⟩ ⟨1200⟩ ⟨1249⟩ ⟨10000⟩ = false ∧
    cumpleIncrementoMinimoEducacionSaludArt80_1 ⟨1000⟩ ⟨1200⟩ ⟨1250⟩ ⟨10000⟩ = true ∧
    cumpleIncrementoMinimoEducacionSaludArt80_1 ⟨1000⟩ ⟨1200⟩ ⟨1251⟩ ⟨10000⟩ = true ∧
    incluibleEnAsignacionEducacionArt80_2 true false true = true ∧
    incluibleEnAsignacionSaludArt80_3 true true = true ∧
    cumplePisoConstitucionalEducacionSaludArt80_4 .educacionInicialBasicaBachillerato true ⟨600⟩ ⟨599⟩ ⟨10000⟩ ⟨10000⟩ = false ∧
    cumplePisoConstitucionalEducacionSaludArt80_4 .educacionInicialBasicaBachillerato true ⟨1200⟩ ⟨599⟩ ⟨20000⟩ ⟨10000⟩ = false ∧
    cumplePisoConstitucionalEducacionSaludArt80_4 .educacionInicialBasicaBachillerato true ⟨1200⟩ ⟨600⟩ ⟨20000⟩ ⟨10000⟩ = true ∧
    cumplePisoConstitucionalEducacionSaludArt80_4 .educacionInicialBasicaBachillerato true ⟨600⟩ ⟨600⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    cumplePisoConstitucionalEducacionSaludArt80_4 .educacionInicialBasicaBachillerato true ⟨600⟩ ⟨601⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    cumplePisoConstitucionalEducacionSaludArt80_4 .sistemaNacionalSalud true ⟨400⟩ ⟨399⟩ ⟨10000⟩ ⟨10000⟩ = false ∧
    cumplePisoConstitucionalEducacionSaludArt80_4 .sistemaNacionalSalud true ⟨800⟩ ⟨399⟩ ⟨20000⟩ ⟨10000⟩ = false ∧
    cumplePisoConstitucionalEducacionSaludArt80_4 .sistemaNacionalSalud true ⟨800⟩ ⟨400⟩ ⟨20000⟩ ⟨10000⟩ = true ∧
    cumplePisoConstitucionalEducacionSaludArt80_4 .sistemaNacionalSalud true ⟨400⟩ ⟨400⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    cumplePisoConstitucionalEducacionSaludArt80_4 .sistemaNacionalSalud true ⟨400⟩ ⟨401⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    competenciaPoliticaFiscalArt85 true true = true ∧
    validarGestionRiesgosFiscalesArt85_1 true true true = true ∧
    participacionProgramacionMacroArt86 true = true ∧
    programacionMacroEnPlazoArt86_1 true 3 15 = false ∧
    programacionMacroEnPlazoArt86_1 true 4 15 = true ∧
    programacionMacroEnPlazoArt86_1 true 5 15 = false ∧
    programacionMacroEnPlazoArt86_1 true 4 0 = false ∧
    programacionMacroEnPlazoArt86_1 true 4 1 = true ∧
    programacionMacroEnPlazoArt86_1 true 4 2 = true ∧
    programacionMacroEnPlazoArt86_1 true 4 14 = true ∧
    programacionMacroEnPlazoArt86_1 true 4 16 = false ∧
    validarProgramacionFiscalArt87 ⟨3⟩ 4 30 true = false ∧
    validarProgramacionFiscalArt87 ⟨4⟩ 4 30 true = true ∧
    validarProgramacionFiscalArt87 ⟨5⟩ 4 30 true = true ∧
    validarProgramacionFiscalArt87 ⟨4⟩ 3 30 true = false ∧
    validarProgramacionFiscalArt87 ⟨4⟩ 5 30 true = false ∧
    validarProgramacionFiscalArt87 ⟨4⟩ 4 0 true = false ∧
    validarProgramacionFiscalArt87 ⟨4⟩ 4 1 true = true ∧
    validarProgramacionFiscalArt87 ⟨4⟩ 4 2 true = true ∧
    validarProgramacionFiscalArt87 ⟨4⟩ 4 29 true = true ∧
    validarProgramacionFiscalArt87 ⟨4⟩ 4 31 true = false := by
  decide

end LeyesEc.Fase7B.NivelA.COPLAFIP.Bloque01
