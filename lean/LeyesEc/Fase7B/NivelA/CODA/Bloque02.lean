import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.CODA.Bloque02

Formalización granular integral de las 97 unidades del Bloque02 del
**Código Orgánico del Ambiente (CODA)** (`codigo-organico-del-ambiente`):
- Patrimonio genético, acceso a recursos genéticos, bioseguridad, biotecnología moderna y biocomercio (Arts. 73–81)
- Servicios ambientales, prohibición de apropiación, retribución, financiamiento y evaluación integral (Arts. 82–87)
- Régimen Forestal Nacional, Patrimonio Forestal Nacional, páramos, manglares, PDOT, planes de conservación y manejo integral, títulos habilitantes, Tasa de Regulación Forestal, Registro Forestal, productos no maderables, plantaciones, sistemas agroforestales, control, vuelo forestal (Arts. 88–138)
- Bienestar animal y fauna urbana: sintiencia, necesidades básicas, prohibiciones y excepciones, consulta popular del 7 de mayo de 2011 (Arts. 139–151)
- Infraestructura Verde y Arbolado Urbano: participación, prohibición de disminución, planes maestros, fondo ambiental local (Arts. 153–157E)
- Calidad Ambiental y Sistema Único de Manejo Ambiental (SUMA): normas técnicas, prohibición de regresividad, acceso a la información (Arts. 158–163).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.CODA.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-del-ambiente"
def codigoPadre : String := "CODA"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88"
  , "art-89", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97"
  , "art-98", "art-100", "art-101", "art-102", "art-103", "art-105", "art-106", "art-107"
  , "art-108", "art-109", "art-110", "art-111", "art-112", "art-113", "art-114", "art-115"
  , "art-116", "art-117", "art-118", "art-119", "art-120", "art-122", "art-123", "art-124"
  , "art-125", "art-126", "art-127", "art-128", "art-129", "art-130", "art-131", "art-132"
  , "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139", "art-140"
  , "art-141", "art-142", "art-143", "art-144", "art-145", "art-145a", "art-145b", "art-145c"
  , "art-145d", "art-145e", "art-145f", "art-146", "art-147", "art-148", "art-149", "art-150"
  , "art-151", "art-153", "art-154", "art-155", "art-156", "art-157", "art-157a", "art-157b"
  , "art-157c", "art-157d", "art-157e", "art-158", "art-159", "art-160", "art-161", "art-162"
  , "art-163"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 74 CODA: causales para limitar total o parcialmente el acceso a recursos genéticos. -/
inductive CausalLimitacionAccesoGeneticoArt74 where
  | endemismoRarezaOAmenazaExtincion
  | vulnerabilidadOFragilidadEcosistema
  | efectosAdversosSaludOIdentidadCultural
  | impactosDificilmenteControlables
  | peligroErosionGenetica
  | regulacionBioseguridadOBiotecnologia
  | recursoGeneticoPriorizado
  | otroCriterioAutoridadAmbientalNacional
  deriving DecidableEq, Repr, BEq

/-- Art. 84 CODA: tipos de servicios ambientales. -/
inductive TipoServicioAmbientalArt84 where
  | aprovisionamiento
  | regulacion
  | habitat
  | culturales
  | otrosAutoridadAmbientalNacional
  deriving DecidableEq, Repr, BEq

/-- Art. 86 CODA: fuentes admisibles para financiar mecanismos de retribución. -/
inductive FuenteFinanciamientoServiciosArt86 where
  | aportePublico
  | aportePrivado
  | donacion
  | prestamoOAporteInternacional
  | impuestoOTasa
  | otraFuenteIdentificada
  deriving DecidableEq, Repr, BEq

/-- Art. 89 CODA: componentes del Patrimonio Forestal Nacional. -/
inductive ComponentePatrimonioForestalArt89 where
  | bosqueNaturalYTierraAptitudForestal
  | vegetacionNoArboreaManglarParamoMoretal
  | bosqueYVegetacionProtectora
  | bosqueIntervenidoOSecundario
  | tierraRestauracionEcologicaOProteccion
  | plantacionOSistemaAgroforestalVoluntario
  | plantacionComercialNoAdscrita
  deriving DecidableEq, Repr, BEq

/-- Art. 93 CODA: siete disposiciones fundamentales de gestión del Patrimonio Forestal Nacional. -/
inductive DisposicionFundamentalForestalArt93 where
  | integridadTerritorialEstado
  | obligacionProteccionConcurrente
  | tutelaJuridicaAdministrativaInmediata
  | auxilioPoliciaNacionalYFFAA
  | incentivosConservacionYRestauracion
  | manejoForestalSostenible
  | regularizacionSeguridadJuridicaTierra
  deriving DecidableEq, Repr, BEq

/-- Art. 101 CODA: condición de intervención del páramo y autoridad competente del instrumento. -/
inductive EstadoIntervencionParamoArt101 where
  | intervenidoConActividadAgraria
  | noIntervenido
  deriving DecidableEq, Repr, BEq

inductive AutoridadManejoParamoArt101 where
  | autoridadNacionalAgriculturaConLineamientosAAN
  | autoridadAmbientalNacionalConGAD
  deriving DecidableEq, Repr, BEq

/-- Art. 105 CODA: categorías de incorporación obligatoria en los PDOT de los GAD. -/
inductive CategoriaPlanificacionTerritorialArt105 where
  | representacionDirectaSNAPProtectoras
  | ecosistemaFragil
  | ordenacionBosqueNatural
  deriving DecidableEq, Repr, BEq

/-- Art. 113 CODA: modalidad de aplicación de la Tasa de Regulación Forestal. -/
inductive RegimenTasaForestalArt113 where
  | exentoPorCertificacionVoluntariaReconocida
  | devolucionPorCumplimientoSostenible
  | pagoOrdinarioControlAdministrativo
  deriving DecidableEq, Repr, BEq

/-- Art. 140 CODA: composición de la fauna urbana. -/
inductive CategoriaFaunaUrbanaArt140 where
  | animalDomestico
  | animalHabitatEspacioPublicoAreaVerde
  | animalRiesgoContagioPerimetroCantonal
  deriving DecidableEq, Repr, BEq

/-- Art. 141 CODA: caracterización de la fauna silvestre urbana. -/
structure FaunaSilvestreUrbanaArt141 where
  esEspecieSilvestre : Bool
  habitaOIntroducidaEnZonaUrbana : Bool
  propendeRetornoHabitatNatural : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 142 CODA: cinco destinos de animales sujetos a normas de bienestar animal. -/
inductive DestinoAnimalArt142 where
  | compania
  | trabajoUOficio
  | consumo
  | entretenimiento
  | experimentacion
  deriving DecidableEq, Repr, BEq

/-- Art. 143 CODA: autoridades rectoras de normas técnicas por ámbito de bienestar animal. -/
inductive EnteRectorTecnicoFaunaArt143 where
  | autoridadNacionalAgricultura
  | autoridadNacionalSalud
  | autoridadNacionalEducacion
  | autoridadNacionalInvestigacion
  | autoridadAmbientalNacional
  deriving DecidableEq, Repr, BEq

/-- Art. 146 CODA: conductas prohibidas y excepciones expresas a provocar la muerte. -/
inductive ExcepcionMuerteAnimalArt146 where
  | destinadoAConsumo
  | riesgoSaludPublicaAnimalOAmbiental
  | eutanasiaProfesionalAutorizado
  deriving DecidableEq, Repr, BEq

inductive ConductaProhibidaAnimalArt146 where
  | provocarMuerteSinExcepcion
  | bestialismoOZoofilia
  | maltratoDanoOAbandono
  | hacinamientoOAislamientoPermanente
  | suministroAlimentoDaninoOToxico
  | combateOPeleaSalvoArt148
  | comercioAnimalCompaniaDigitalOInsumos
  | reproduccionRazaBraquicefala
  deriving DecidableEq, Repr, BEq

/-- Art. 147 CODA: prohibiciones especiales de uso y explotación animal. -/
inductive ProhibicionEspecialAnimalArt147 where
  | donacionReclamoPublicitario
  | entregaLaboratorioSinCriadorAutorizado
  | capturaCalleParaExperimentacion
  | trabajoEnEstadoFisicoPrecario
  | crianzaComercioFaunaSilvestre
  | capturaPosesionImportacionFaunaSilvestre
  | espectaculoCircenseConAnimales
  | usoIndustrialOCosmetologico
  | viviseccionEducacionInicialBasicaBachillerato
  | zoologicoSinFinConservacion
  | carreraConAnimalesSalvoCaballosEcuestres
  | eventoApuestasSalvoCaballosOGallosRegulados
  deriving DecidableEq, Repr, BEq

/-- Art. 157B CODA: definición jurídica de Infraestructura Verde. -/
structure InfraestructuraVerdeArt157b where
  redPlanificadaInterconectada : Bool
  zonasNaturalesYSeminaturales : Bool
  proveeServiciosEcosistemicos : Bool
  ambitoUrbanoYRuralCantonal : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 157C CODA: componentes de la matriz territorial y urbana de Infraestructura Verde. -/
inductive ComponenteInfraestructuraVerdeArt157c where
  | espacioNaturalOAnilloVerde
  | terrenoAgricolaOAgroforestal
  | bosqueQuebradaHumedalManglarCuerpoAgua
  | bosqueYVegetacionProtectoraCircundante
  | parqueJardinPlazaHuertoCalleArbolada
  | cubiertaFachadaBalconMuroVerde
  | vegetacionArvenseRuderalYSolarVacante
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Funciones ejecutables puras y totales por artículo/subgrupo
-- ============================================================================

/-- Art. 73 CODA: administración y control estatal del acceso al patrimonio genético. -/
def accesoRecursosGeneticosControladoArt73
    (autorizacionAdministrativaEstatal controlComponentesYDerivados : Bool) : Bool :=
  autorizacionAdministrativaEstatal && controlComponentesYDerivados

/-- Art. 74 CODA: facultad de la Autoridad Ambiental Nacional de limitar el acceso total o parcialmente. -/
def accesoRecursoGeneticoLimitadoArt74
    (causal : Option CausalLimitacionAccesoGeneticoArt74) (restriccionTotal : Bool) : Bool :=
  match causal with
  | none => false
  | some _ => restriccionTotal || !restriccionTotal

/-- Art. 75 CODA: regulación de bioseguridad sobre productos de la biotecnología moderna. -/
def productoBiotecnologiaModernaReguladoArt75
    (cumpleNormasYPlanBioseguridad controlRiesgosAAN : Bool) : Bool :=
  cumpleNormasYPlanBioseguridad && controlRiesgosAAN

/-- Art. 77 CODA: evaluación científica del riesgo de productos de la biotecnología moderna. -/
def evaluacionRiesgoBiotecnologiaValidaArt77
    (procedimientosCientificosSolidos principiosConstitucionalesYCODA instrumentosInternacionales : Bool) : Bool :=
  procedimientosCientificosSolidos && principiosConstitucionalesYCODA && instrumentosInternacionales

/-- Art. 78 CODA: prohibición absoluta de introducir organismos, material o prácticas que
    puedan alterar de manera definitiva el patrimonio genético nacional. -/
def introduccionMaterialAlteraPatrimonioGeneticoPermitidaArt78
    (alteraPatrimonioGeneticoDefinitivamente : Bool) : Bool :=
  !alteraPatrimonioGeneticoDefinitivamente

/-- Art. 79 CODA: control efectivo mediante el Sistema Nacional de Bioseguridad. -/
def sistemaNacionalBioseguridadCoordinadoArt79
    (planificacionEjecucionAAN coordinacionInstitucional : Bool) : Bool :=
  planificacionEjecucionAAN && coordinacionInstitucional

/-- Art. 80 CODA: regulación del biocomercio bajo criterios de conservación y distribución justa. -/
def actividadBiocomercioConformeArt80
    (conservacionBiodiversidad sostenibilidadTriple distribucionJustaBeneficios : Bool) : Bool :=
  conservacionBiodiversidad && sostenibilidadTriple && distribucionJustaBeneficios

/-- Art. 81 CODA: biocomercio con biodiversidad nativa sin degradación genética y participación
    de comunas, comunidades, pueblos y nacionalidades en resultados y beneficios. -/
def biocomercioBiodiversidadNativaValidoArt81
    (evitaDegradacionGenetica garantizaParticipacionBeneficiosComunidades : Bool) : Bool :=
  evitaDegradacionGenetica && garantizaParticipacionBeneficiosComunidades

/-- Art. 85 CODA: prohibición de apropiación de servicios ambientales y retribución equitativa
    entre prestador y beneficiario bajo lineamientos de la AAN. -/
def retribucionServicioAmbientalValidaArt85
    (sinApropiacionServicio existePrestadorYBeneficiario cumpleLineamientosJustosAAN : Bool) : Bool :=
  sinApropiacionServicio && existePrestadorYBeneficiario && cumpleLineamientosJustosAAN

/-- Art. 86 CODA: admisibilidad de fuentes para financiar la retribución de servicios ambientales. -/
def fuenteFinanciamientoServiciosAmbientalesAdmisibleArt86
    (f : FuenteFinanciamientoServiciosArt86) (vinculadaAConservacionOManejo : Bool) : Bool :=
  match f with
  | .aportePublico => vinculadaAConservacionOManejo
  | .aportePrivado => vinculadaAConservacionOManejo
  | .donacion => vinculadaAConservacionOManejo
  | .prestamoOAporteInternacional => vinculadaAConservacionOManejo
  | .impuestoOTasa => vinculadaAConservacionOManejo
  | .otraFuenteIdentificada => vinculadaAConservacionOManejo

/-- Art. 87 CODA: evaluación y seguimiento integral de servicios ambientales basada en evidencia. -/
def evaluacionServiciosAmbientalesIntegralArt87
    (internalizaContribucionesBiodiversidad usaValoracionYAnalisisEconomico : Bool) : Bool :=
  internalizaContribucionesBiodiversidad && usaValoracionYAnalisisEconomico

/-- Art. 89 CODA: pertenencia al Patrimonio Forestal Nacional e incorporación obligatoria en PDOT. -/
def pertenecePatrimonioForestalArt89 (c : ComponentePatrimonioForestalArt89) : Bool :=
  match c with
  | .plantacionComercialNoAdscrita => false
  | _ => true

def incorporacionOrdenamientoTerritorialArt89 (incorporadoEnPDOTYSuelo : Bool) : Bool :=
  incorporadoEnPDOTYSuelo

/-- Art. 92 CODA: reglas del ejercicio del derecho de propiedad dentro del Patrimonio Forestal Nacional. -/
def ejercicioPropiedadPatrimonioForestalValidoArt92
    (usoAsignadoPorOT respetaSostenibilidad respetaServidumbresEcologicas : Bool) : Bool :=
  usoAsignadoPorOT && respetaSostenibilidad && respetaServidumbresEcologicas

/-- Art. 93 CODA: validez de actuación en el marco de las disposiciones fundamentales forestales. -/
def gestionPatrimonioForestalConformeArt93
    (disp : DisposicionFundamentalForestalArt93) (sujetaALimitesConstitucionalesYLegales : Bool) : Bool :=
  match disp with
  | .auxilioPoliciaNacionalYFFAA => sujetaALimitesConstitucionalesYLegales
  | _ => sujetaALimitesConstitucionalesYLegales

/-- Art. 94 CODA: prohibición de convertir uso del suelo a usos agropecuarios en áreas del
    Patrimonio Forestal Nacional o áreas de bosque natural/ecosistema frágil asignadas en POT. -/
def conversionUsoAgropecuarioPermitidaArt94
    (enPatrimonioForestalNacional enAreaBosqueOEcosistemaFragilPOT : Bool) : Bool :=
  !enPatrimonioForestalNacional && !enAreaBosqueOEcosistemaFragilPOT

/-- Art. 95 CODA: suspensión precautelar inmediata in situ de degradación y deforestación. -/
def suspensionPrecautelarForestalProcedenteArt95
    (riesgoDegradacionODeforestacion coordinacionPoliciaOFFAA : Bool) : Bool :=
  riesgoDegradacionODeforestacion && coordinacionPoliciaOFFAA

/-- Art. 96 CODA: observancia de tradiciones y usos culturales en tierras comunitarias. -/
def gestionForestalTerritorioColectivoValidaArt96
    (enPropiedadComunaPueblo observaTradicionesYUsosCulturales : Bool) : Bool :=
  !enPropiedadComunaPueblo || observaTradicionesYUsosCulturales

/-- Art. 97 CODA: competencia de la Autoridad Nacional de Agricultura sobre plantaciones
    y sistemas agroforestales comerciales. -/
def competenciaPlantacionesComercialesArt97
    (esPlantacionOSistemaAgroforestalComercial ejercidaPorAutoridadAgricultura : Bool) : Bool :=
  !esPlantacionOSistemaAgroforestalComercial || ejercidaPorAutoridadAgricultura

/-- Art. 98 CODA: registro obligatorio integrado al SUIA y autorización de aprovechamiento/circulación. -/
def plantacionComercialCumpleRegistroYGuiaArt98
    (inscritaRegistroIntegradoSUIA cuentaConAutorizacionMovilizacion : Bool) : Bool :=
  inscritaRegistroIntegradoSUIA && cuentaConAutorizacionMovilizacion

/-- Art. 100 CODA: planes de GAD Provinciales, Metropolitanos o Municipales para el ecosistema páramo. -/
def planGADParamoConformeArt100
    (consideraCaracteristicasEcosistemicas bajoPoliticaNacionalAAN : Bool) : Bool :=
  consideraCaracteristicasEcosistemicas && bajoPoliticaNacionalAAN

/-- Art. 101 CODA: autoridad competente para elaborar instrumentos de manejo del páramo. -/
def autoridadManejoParamoArt101 (e : EstadoIntervencionParamoArt101) : AutoridadManejoParamoArt101 :=
  match e with
  | .intervenidoConActividadAgraria => .autoridadNacionalAgriculturaConLineamientosAAN
  | .noIntervenido => .autoridadAmbientalNacionalConGAD

/-- Art. 102 CODA: reconocimiento de áreas voluntarias de conservación y amortiguamiento en páramos. -/
def areaVoluntariaParamoReconocibleArt102
    (enPlanManejoParamo actividadSostenibleORestauracion : Bool) : Bool :=
  enPlanManejoParamo && actividadSostenibleORestauracion

/-- Art. 103 CODA: manglar fuera del comercio, imprescriptible, aprovechable solo por concesión
    pesquera o custodia ancestral concedida bajo lineamientos técnicos de la AAN. -/
def aprovechamientoManglarLicitoArt103
    (pretendeApropiacionOPrescripcion tieneConcesionPesqueraOCustodiaAncestral cumpleTecnicaAAN : Bool) : Bool :=
  !pretendeApropiacionOPrescripcion && tieneConcesionPesqueraOCustodiaAncestral && cumpleTecnicaAAN

/-- Art. 105 CODA: incorporación obligatoria de categorías de conservación en los PDOT. -/
def pdotIncorporaCategoriasAmbientalesArt105
    (c : CategoriaPlanificacionTerritorialArt105) (incorporadaEnPDOT : Bool) : Bool :=
  match c with
  | .representacionDirectaSNAPProtectoras => incorporadaEnPDOT
  | .ecosistemaFragil => incorporadaEnPDOT
  | .ordenacionBosqueNatural => incorporadaEnPDOT

/-- Art. 106 CODA: inscripción gratuita (costo `0` centavos) de planes de conservación de bosque
    natural aprobados por la AAN en los Registros de la Propiedad y Forestal. -/
def inscripcionPlanConservacionBosqueValidaArt106
    (aprobadoPorAAN inscritoPropiedadYForestal : Bool) (tasaCobrada : CentavosUSD → Bool) : Bool :=
  aprobadoPorAAN && inscritoPropiedadYForestal && tasaCobrada ⟨0⟩

def verificarInscripcionGratuitaPlanArt106
    (aprobadoPorAAN inscritoPropiedadYForestal : Bool) (tasaCobradaCentavos : CentavosUSD) : Bool :=
  aprobadoPorAAN && inscritoPropiedadYForestal && decide (tasaCobradaCentavos.valor == 0)

/-- Art. 107 CODA: validez e incorporación de servidumbres ecológicas en planes de manejo integral. -/
def planManejoIntegralValidoArt107
    (formuladoPorTitular incorporaServidumbresEcologicas concuerdaConPOT : Bool) : Bool :=
  formuladoPorTitular && incorporaServidumbresEcologicas && concuerdaConPOT

/-- Art. 108 CODA: imposibilidad absoluta de declarar ociosas o abandonadas tierras con
    cobertura boscosa/vegetal nativa o con uso comprobado en plan de manejo integral. -/
def tierraPuedeDeclararseAbandonadaArt108
    (tieneCoberturaBoscosaONativa tienePlanManejoIntegralAprobado : Bool) : Bool :=
  !tieneCoberturaBoscosaONativa && !tienePlanManejoIntegralAprobado

/-- Art. 109 CODA: tasa de aprovechamiento no superior a capacidad de recuperación del bosque
    y exención de instrumento de manejo para uso tradicional/subsistencia/ritual en el predio. -/
def tasaAprovechamientoSostenibleArt109
    (tasaAprovechamiento capacidadRecuperacionBosque : Nat) : Bool :=
  decide (tasaAprovechamiento ≤ capacidadRecuperacionBosque)

def requiereInstrumentoManejoForestalArt109
    (usoTradicionalSubsistenciaORitualEnPredio actividadComercial : Bool) : Bool :=
  !usoTradicionalSubsistenciaORitualEnPredio || actividadComercial

/-- Art. 111 CODA: exigencia de título habilitante y carácter excepcional de permisos de conversión. -/
def aprovechamientoForestalConTituloArt111
    (cuentaTituloHabilitante cumplePlanManejoIntegral : Bool) : Bool :=
  cuentaTituloHabilitante && cumplePlanManejoIntegral

def permisoConversionExcepcionalArt111
    (conversionNecesariaOInevitable conformePOTyPlanManejo : Bool) : Bool :=
  conversionNecesariaOInevitable && conformePOTyPlanManejo

/-- Art. 112 CODA: validez de cláusula contractual de decisión dirimente de la AAN. -/
def clausulaDirimenteAANValidaArt112
    (acuerdoExpresoPartes conformeNormaSecundaria : Bool) : Bool :=
  acuerdoExpresoPartes && conformeNormaSecundaria

/-- Art. 113 CODA: exención, devolución o pago de la Tasa de Regulación Forestal. -/
def tratamientoTasaRegulacionForestalArt113
    (certificacionVoluntariaReconocida cumpleManejoSostenibleVerificado : Bool) : RegimenTasaForestalArt113 :=
  if certificacionVoluntariaReconocida then .exentoPorCertificacionVoluntariaReconocida
  else if cumpleManejoSostenibleVerificado then .devolucionPorCumplimientoSostenible
  else .pagoOrdinarioControlAdministrativo

/-- Art. 114 CODA: obligatoriedad de inscripción en el Registro Forestal para ejercer actividades. -/
def habilitadoActividadForestalArt114 (inscritoRegistroForestal : Bool) : Bool :=
  inscritoRegistroForestal

/-- Art. 115 CODA: garantías de inafectabilidad agraria (salvo expropiación) y tutela de desalojo. -/
def garantiaInafectabilidadReformaAgrariaArt115
    (inscritoOTituloHabilitante finesExpropiatorios : Bool) : Bool :=
  inscritoOTituloHabilitante && !finesExpropiatorios

def tutelaDesalojoOcupacionIlegalArt115
    (inscritoOTituloHabilitante ocupacionIlegalSinTitulo : Bool) : Bool :=
  inscritoOTituloHabilitante && ocupacionIlegalSinTitulo

/-- Art. 116 CODA: requisitos para aprovechamiento, movilización y exportación no maderable. -/
def gestionProductoNoMaderableValidaArt116
    (autorizacionAdmin predioRegistrado esExportacion cumpleTratadosIntl : Bool) : Bool :=
  autorizacionAdmin && predioRegistrado && (!esExportacion || cumpleTratadosIntl)

/-- Art. 119 CODA: requisitos de procedencia para plantaciones forestales con fines de conservación. -/
def plantacionConservacionProcedenteArt119
    (combinacionEspeciesNativas enriquecimientoOSucesionSecundaria zonaPrioritariaSeleccionada : Bool) : Bool :=
  combinacionEspeciesNativas || enriquecimientoOSucesionSecundaria || zonaPrioritariaSeleccionada

/-- Art. 120 CODA: internalización de costos de regeneración/repoblación forestal en proyectos hidroeléctricos. -/
def planificacionHidroelectricaForestalValidaArt120
    (internalizaCostosRegeneracion participaciónPoblacionCuencaAlta : Bool) : Bool :=
  internalizaCostosRegeneracion && participaciónPoblacionCuencaAlta

/-- Art. 122 CODA: prohibición de sustituir bosques naturales, vegetación nativa, ecosistemas frágiles,
    servidumbres ecológicas, zonas de protección hídrica, incentivos o SNAP con plantaciones forestales. -/
def ubicacionPlantacionForestalPermitidaArt122
    (afectaAreaProhibida asignadaEnPOT : Bool) : Bool :=
  !afectaAreaProhibida && asignadaEnPOT

/-- Art. 123 CODA: guía de circulación obligatoria y gravabilidad/titularización del vuelo forestal. -/
def operacionPlantacionProductivaValidaArt123
    (tieneGuiaCirculacion vueloIndependienteDelSuelo : Bool) : Bool :=
  tieneGuiaCirculacion && vueloIndependienteDelSuelo

/-- Art. 124 CODA: calificación y procedimiento simplificado para sistemas agroforestales. -/
def sistemaAgroforestalCalificadoYAutorizadoArt124
    (densidadSuficiente procedimientoSimplificado tieneGuiaCirculacion : Bool) : Bool :=
  densidadSuficiente && procedimientoSimplificado && tieneGuiaCirculacion

/-- Art. 126 CODA: prohibición de exigir aval oficial de actuación a profesionales forestales. -/
def requiereAvalOficialProfesionalForestalArt126 (_laborEnManejoSostenible : Bool) : Bool :=
  false

/-- Art. 127 CODA: límite al secreto profesional ante ilícitos administrativos o penales forestales. -/
def secretoProfesionalForestalAplicableArt127
    (constituyeIlicitoAdminOPenalForestal : Bool) : Bool :=
  !constituyeIlicitoAdminOPenalForestal

/-- Art. 128 CODA: control forestal e inspecciones en industrias y trazabilidad. -/
def inspeccionControlForestalHabilitadaArt128
    (enCompetenciaAAN requiereFuerzaPublica acompanamientoFuerzaPublica : Bool) : Bool :=
  enCompetenciaAAN && (!requiereFuerzaPublica || acompanamientoFuerzaPublica)

/-- Art. 129 CODA: obligación de colaboración de Policía Nacional y FFAA en control forestal. -/
def auxilioFuerzaPublicaForestalObligatorioArt129 (solicitadoPorAutoridadForestal : Bool) : Bool :=
  solicitadoPorAutoridadForestal

/-- Art. 131 CODA: garantía del origen legal de la madera en procesos de compras públicas. -/
def compraPublicaMaderaValidaArt131 (verificaOrigenLegalMadera : Bool) : Bool :=
  verificaOrigenLegalMadera

/-- Art. 132 CODA: sujeción a control estatal de germoplasma, huertos semilleros y viveros forestales. -/
def gestionGermoplasmaYSemillasSujetaControlArt132 (cumpleControlesCompetentes : Bool) : Bool :=
  cumpleControlesCompetentes

/-- Art. 134 CODA: elegibilidad de maquinaria y equipos de optimización maderera como producción limpia. -/
def maquinariaProduccionLimpiaElegibleArt134
    (minimizaDesperdicio maximizaCalidad : Bool) : Bool :=
  minimizaDesperdicio && maximizaCalidad

/-- Art. 135 CODA: prohibición de exportar madera rolliza de bosque natural (salvo fin científico/experimental
    autorizado) y requisitos de importación forestal. -/
def exportacionMaderaRollizaPermitidaArt135
    (provieneDeBosqueNatural finCientificoOExperimental cuentaAutorizacion : Bool) : Bool :=
  !provieneDeBosqueNatural || (finCientificoOExperimental && cuentaAutorizacion)

def importacionProductoForestalValidaArt135
    (certificadoOrigen controlCalidad conformidadFitosanitaria bioseguridad : Bool) : Bool :=
  certificadoOrigen && controlCalidad && conformidadFitosanitaria && bioseguridad

/-- Art. 138 CODA: transferibilidad y gravamen del vuelo forestal independiente del bien raíz. -/
def vueloForestalIndependienteGravableArt138 (esCoberturaArboreaAutorizada : Bool) : Bool :=
  esCoberturaArboreaAutorizada

/-- Art. 143 CODA: determinación de la autoridad rectora según ámbito técnico de fauna urbana. -/
def enteNormativoFaunaUrbanaArt143 (d : DestinoAnimalArt142) (esSilvestre : Bool) : EnteRectorTecnicoFaunaArt143 :=
  if esSilvestre then .autoridadAmbientalNacional
  else match d with
    | .consumo => .autoridadNacionalAgricultura
    | .trabajoUOficio => .autoridadNacionalAgricultura
    | .experimentacion => .autoridadNacionalInvestigacion
    | .compania => .autoridadNacionalSalud
    | .entretenimiento => .autoridadAmbientalNacional

/-- Art. 144 CODA: prohibición de comercialización de animales en espacio público e informe preceptivo. -/
def comercializacionAnimalEspacioPublicoPermitidaArt144 (enEspacioPublico : Bool) : Bool :=
  !enEspacioPublico

/-- Art. 145 CODA: satisfacción obligatoria de las cuatro necesidades básicas del animal. -/
def tenenciaAnimalCumpleNecesidadesBasicasArt145
    (alimentacionAguaRefugio tratoLibreMaltrato atencionVeterinaria respetaComportamientoNatural : Bool) : Bool :=
  alimentacionAguaRefugio && tratoLibreMaltrato && atencionVeterinaria && respetaComportamientoNatural

/-- Art. 145A CODA: reconocimiento de sintiencia, exclusión del carácter prevalente de mercancía
    y aplicación subsidiaria análoga del régimen de cosas del Código Civil. -/
def estatutoJuridicoAnimalArt145a
    (reconoceSintiencia prevaleceCaracterMercancia : Bool) : Bool :=
  reconoceSintiencia && !prevaleceCaracterMercancia

/-- Art. 145B CODA: licitud de alojamiento y adquisición de dominio animal sin maltrato ni crueldad. -/
def adquisicionYAlojamientoAnimalValidoArt145b
    (condicionesEcologicasBiologicas controlesBioeticosSanitarios sinMaltratoNiCrueldad : Bool) : Bool :=
  condicionesEcologicasBiologicas && controlesBioeticosSanitarios && sinMaltratoNiCrueldad

/-- Art. 145C CODA: prohibición de posesión por caza o pesca cruel salvo métodos ancestrales
    de pueblos y nacionalidades indígenas, afroecuatorianos o montubios en sus territorios. -/
def posesionPorCazaOPescaPermitidaArt145c
    (esMetodoCruel esMetodoAncestralEnTerritorioPropio : Bool) : Bool :=
  !esMetodoCruel || esMetodoAncestralEnTerritorioPropio

/-- Art. 145D CODA: manejo bajo analgesia, anestesia, eutanasia y bioética para consumo o experimento. -/
def manejoBioeticoAlimentacionOExperimentoArt145d
    (buenasPracticasAnalgesiaAnestesiaEutanasia cumpleNormasBioeticas : Bool) : Bool :=
  buenasPracticasAnalgesiaAnestesiaEutanasia && cumpleNormasBioeticas

/-- Art. 145E CODA: prohibición de experimentación con sufrimiento físico/psicológico y vivisección didáctica. -/
def experimentacionOViviseccionPermitidaArt145e
    (implicaSufrimientoFisicoOPsicologico esViviseccionDidactica cumpleReglamento : Bool) : Bool :=
  !implicaSufrimientoFisicoOPsicologico && !esViviseccionDidactica && cumpleReglamento

/-- Art. 145F CODA: prohibición de venta de perros y gatos con fines de reproducción comercial. -/
def ventaPerroOGatoReproduccionComercialPermitidaArt145f
    (esPerroOGato finReproduccionParaComercializacion : Bool) : Bool :=
  !(esPerroOGato && finReproduccionParaComercializacion)

/-- Art. 146 CODA: prohibiciones absolutas y excepciones justificadas sobre muerte y trato animal. -/
def conductaAnimalPermitidaArt146
    (c : ConductaProhibidaAnimalArt146) (excepcionMuerte : Option ExcepcionMuerteAnimalArt146)
    (procedimientoCientificoOVeterinarioOCultural : Bool) : Bool :=
  match c with
  | .provocarMuerteSinExcepcion => excepcionMuerte.isSome
  | .bestialismoOZoofilia => false
  | .maltratoDanoOAbandono => procedimientoCientificoOVeterinarioOCultural
  | .hacinamientoOAislamientoPermanente => procedimientoCientificoOVeterinarioOCultural
  | .suministroAlimentoDaninoOToxico => procedimientoCientificoOVeterinarioOCultural
  | .combateOPeleaSalvoArt148 => false
  | .comercioAnimalCompaniaDigitalOInsumos => false
  | .reproduccionRazaBraquicefala => false

/-- Art. 147 CODA: prohibiciones especiales y regla 3R en experimentación universitaria sin alternativa. -/
def actividadReguladaAnimalArt147
    (p : ProhibicionEspecialAnimalArt147) (esExcepcionLegalRegulada : Bool) : Bool :=
  match p with
  | .carreraConAnimalesSalvoCaballosEcuestres => esExcepcionLegalRegulada
  | .eventoApuestasSalvoCaballosOGallosRegulados => esExcepcionLegalRegulada
  | .zoologicoSinFinConservacion => false
  | _ => false

def experimentacionUniversitariaValidaArt147
    (noExisteAlternativa aplicaPrincipio3R cumpleEstandaresBioeticos : Bool) : Bool :=
  noExisteAlternativa && aplicaPrincipio3R && cumpleEstandaresBioeticos

/-- Art. 148 CODA: prohibición de corridas de toros con muerte del animal en cantones con
    pronunciamiento afirmativo en la consulta popular del 7 de mayo de 2011. -/
def anioConsultaPopularArt148 : Nat := 2011
def mesConsultaPopularArt148 : Nat := 5
def diaConsultaPopularArt148 : Nat := 7

def fechaConsultaPopularTorosArt148 : FechaCalendario :=
  ⟨anioConsultaPopularArt148, mesConsultaPopularArt148, diaConsultaPopularArt148⟩

def corridaTorosConMuertePermitidaArt148
    (fechaConsultaCanton : FechaCalendario) (ciudadaniaVotoProhibicion : Bool) : Bool :=
  !(fechaConsultaCanton == fechaConsultaPopularTorosArt148 && ciudadaniaVotoProhibicion)

/-- Art. 149 CODA: cinco medidas mínimas obligatorias de control de sobrepoblación animal por GAD. -/
def planControlSobrepoblacionGADCompletoArt149
    (educacionTenencia gestionResiduos adopcionPermanente vacunacionEsterilizacion controlReproduccionComercial : Bool) : Bool :=
  educacionTenencia && gestionResiduos && adopcionPermanente && vacunacionEsterilizacion && controlReproduccionComercial

/-- Art. 150 CODA: centros de acogida temporal y eutanasia exclusivamente como último mecanismo. -/
def eutanasiaControlAnimalProcedenteArt150
    (agotadosRescateEsterilizacionYAdopcion aplicaEstandarInternacional : Bool) : Bool :=
  agotadosRescateEsterilizacionYAdopcion && aplicaEstandarInternacional

/-- Art. 155 CODA: prohibición de disminuir infraestructura verde y arbolado urbano salvo triple
    justificación (política, técnica y acuerdo comunitario) más propuesta de mejora ambiental. -/
def remocionArboladoUrbanoPermitidaArt155
    (justificacionPolitica analisisTecnico acuerdoComunitario propuestaMejoraZonaAfectada : Bool) : Bool :=
  justificacionPolitica && analisisTecnico && acuerdoComunitario && propuestaMejoraZonaAfectada

/-- Art. 156 CODA: planes maestros (largo), de gestión (mediano) y de acción (corto) con censo diagnóstico. -/
def planificacionArboladoUrbanoCompletaArt156
    (planMaestroLargo planGestionMediano planAccionCorto incluyeCensoDiagnostico : Bool) : Bool :=
  planMaestroLargo && planGestionMediano && planAccionCorto && incluyeCensoDiagnostico

/-- Art. 157 CODA: fondo ambiental local con trazabilidad e indicadores a largo plazo. -/
def fondoAmbientalLocalValidoArt157
    (cuentaFondoLocal garantizaTrazabilidad tieneIndicadoresLargoPlazo : Bool) : Bool :=
  cuentaFondoLocal && garantizaTrazabilidad && tieneIndicadoresLargoPlazo

/-- Art. 157A CODA: incorporación prioritaria de ambientes naturales y seminaturales en red de Infraestructura Verde. -/
def redInfraestructuraVerdeIncorporadaArt157a
    (incorporadaEnOrdenamientoTerritorial gestionArboreaDesdeGermoplasma : Bool) : Bool :=
  incorporadaEnOrdenamientoTerritorial && gestionArboreaDesdeGermoplasma

/-- Art. 157D CODA: protocolo cíclico de Infraestructura Verde desde germoplasma hasta residuos. -/
def protocoloCiclicoInfraestructuraVerdeArt157d
    (protegeGermoplasma gestionaRetiroYReemplazo gestionaResiduos : Bool) : Bool :=
  protegeGermoplasma && gestionaRetiroYReemplazo && gestionaResiduos

/-- Art. 157E CODA: requisitos del plan maestro de Infraestructura Verde y Arbolado Urbano. -/
def planMaestroInfraestructuraVerdeCompletoArt157e
    (protocolosEmergencia censoYMedicion cartografiaYOrdenanza informesAnualesYFinal : Bool) : Bool :=
  protocolosEmergencia && censoYMedicion && cartografiaYOrdenanza && informesAnualesYFinal

/-- Art. 160 CODA: coordinación transectorial y sujeción al Sistema Único de Manejo Ambiental (SUMA). -/
def actuacionSUMACoordinadaArt160
    (enfoqueTransectorial sujetaAPoliticaNacionalSUMA evitaDuplicidadYConflicto : Bool) : Bool :=
  enfoqueTransectorial && sujetaAPoliticaNacionalSUMA && evitaDuplicidadYConflicto

/-- Art. 161 CODA: facultad de GAD de dictar normas más rigurosas previa aprobación AAN y
    prohibición absoluta de normas ambientales regresivas. -/
def normaTecnicaGADValidaArt161
    (aprobacionPreviaAAN masRigurosaONoContrariaAAN esRegresivaPerjudicaEcosistema : Bool) : Bool :=
  aprobacionPreviaAAN && masRigurosaONoContrariaAAN && !esRegresivaPerjudicaEcosistema

def normaAmbientalPermitidaNoRegresivaArt161 (esRegresivaPerjudicaEcosistema : Bool) : Bool :=
  !esRegresivaPerjudicaEcosistema

/-- Art. 162 CODA: sujeción obligatoria al SUMA de todo proyecto, obra, actividad o su modificación. -/
def sujetoACumplimientoSUMAArt162
    (puedeCausarRiesgoOImpacto esAmpliacionOModificacionConRiesgo : Bool) : Bool :=
  puedeCausarRiesgoOImpacto || esAmpliacionOModificacionConRiesgo

/-- Art. 163 CODA: acceso garantizado de la sociedad civil a la información ambiental de proyectos. -/
def accesoInfoAmbientalGarantizadoArt163
    (enRegularizacionOAutorizado accesoPublicoConcedido : Bool) : Bool :=
  !enRegularizacionOAutorizado || accesoPublicoConcedido

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque02 (97/97 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-73", categoria := .regla_determinista, resumen := "Patrimonio genético como sector estratégico bajo administración y control estatal.", funcionesAsociadas := ["accesoRecursosGeneticosControladoArt73"] }
  , { unidadId := "art-74", categoria := .regla_derrotable, resumen := "Ocho causales de limitación total o parcial al acceso a recursos genéticos.", funcionesAsociadas := ["accesoRecursoGeneticoLimitadoArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Regulación y planes de bioseguridad sobre productos de la biotecnología moderna.", funcionesAsociadas := ["productoBiotecnologiaModernaReguladoArt75"] }
  , { unidadId := "art-76", categoria := .estandar_abierto { unidadId := "art-76", conceptoIndeterminado := "Medidas de precaución y restricción para actividades con posibles impactos adversos en vida silvestre y salud humana", motivoAbstencion := "Estándar cualitativo de precaución sin umbrales técnicos numéricos fijados directamente en el precepto.", autoridadInterprete := "Autoridad Ambiental Nacional" }, resumen := "Estándar abierto de precaución y restricción en conservación y uso sostenible.", funcionesAsociadas := [] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Evaluación de riesgo de biotecnología moderna con base científica y principios ambientales.", funcionesAsociadas := ["evaluacionRiesgoBiotecnologiaValidaArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Prohibición absoluta de introducir organismos, material o prácticas que alteren definitivamente el patrimonio genético.", funcionesAsociadas := ["introduccionMaterialAlteraPatrimonioGeneticoPermitidaArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Planificación y ejecución del sistema nacional de bioseguridad y fomento científico.", funcionesAsociadas := ["sistemaNacionalBioseguridadCoordinadoArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Regulación del biocomercio bajo objetivos de conservación, sostenibilidad y distribución justa.", funcionesAsociadas := ["actividadBiocomercioConformeArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Biocomercio de biodiversidad nativa sin degradación genética y con participación comunitaria en beneficios.", funcionesAsociadas := ["biocomercioBiodiversidadNativaValidoArt81"] }
  , { unidadId := "art-82", categoria := .no_operativa, resumen := "Objeto del título de servicios ambientales.", funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .no_operativa, resumen := "Declaración sobre funciones ecológicas y generación de servicios ambientales.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .definicion, resumen := "Clasificación de los cinco tipos de servicios ambientales.", funcionesAsociadas := ["TipoServicioAmbientalArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Inapropiabilidad de los servicios ambientales y retribución justa entre prestador y beneficiario.", funcionesAsociadas := ["retribucionServicioAmbientalValidaArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Fuentes admisibles de financiamiento para mecanismos de retribución de servicios ambientales.", funcionesAsociadas := ["fuenteFinanciamientoServiciosAmbientalesAdmisibleArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Evaluación y seguimiento integral de servicios ambientales basada en evidencia.", funcionesAsociadas := ["evaluacionServiciosAmbientalesIntegralArt87"] }
  , { unidadId := "art-88", categoria := .no_operativa, resumen := "Institución declarativa del Régimen Forestal Nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Conformación del Patrimonio Forestal Nacional e incorporación obligatoria en PDOT.", funcionesAsociadas := ["pertenecePatrimonioForestalArt89", "incorporacionOrdenamientoTerritorialArt89"] }
  , { unidadId := "art-91", categoria := .no_operativa, resumen := "Garantía principial del carácter multifuncional de los bosques naturales.", funcionesAsociadas := [] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Condiciones del ejercicio del derecho de propiedad dentro del Patrimonio Forestal Nacional.", funcionesAsociadas := ["ejercicioPropiedadPatrimonioForestalValidoArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Siete disposiciones fundamentales de gestión e integridad territorial del Patrimonio Forestal.", funcionesAsociadas := ["gestionPatrimonioForestalConformeArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Prohibición de convertir uso del suelo a agropecuario en Patrimonio Forestal y ecosistemas frágiles.", funcionesAsociadas := ["conversionUsoAgropecuarioPermitidaArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Potestad precautelar de suspensión inmediata in situ contra degradación y deforestación.", funcionesAsociadas := ["suspensionPrecautelarForestalProcedenteArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Observancia de tradiciones, usos y manifestaciones culturales en tierras comunitarias.", funcionesAsociadas := ["gestionForestalTerritorioColectivoValidaArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Competencia de la Autoridad Nacional de Agricultura en plantaciones comerciales.", funcionesAsociadas := ["competenciaPlantacionesComercialesArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Registro obligatorio integrado al SUIA y autorizaciones de plantaciones comerciales.", funcionesAsociadas := ["plantacionComercialCumpleRegistroYGuiaArt98"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Deber de los GAD de establecer planes para conservación del ecosistema páramo.", funcionesAsociadas := ["planGADParamoConformeArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Distribución de competencia en instrumentos de manejo para páramos intervenidos y no intervenidos.", funcionesAsociadas := ["autoridadManejoParamoArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Reconocimiento de áreas voluntarias de conservación comunitaria y privada en páramos.", funcionesAsociadas := ["areaVoluntariaParamoReconocibleArt102"] }
  , { unidadId := "art-103", categoria := .regla_derrotable, resumen := "Ecosistema manglar imprescriptible e inapropiable; aprovechamiento solo por concesión o custodia ancestral.", funcionesAsociadas := ["aprovechamientoManglarLicitoArt103"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Incorporación obligatoria de categorías de conservación y ecosistemas frágiles en PDOT.", funcionesAsociadas := ["pdotIncorporaCategoriasAmbientalesArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Planes de conservación de bosque natural e inscripción gratuita (0 centavos) en registros.", funcionesAsociadas := ["inscripcionPlanConservacionBosqueValidaArt106", "verificarInscripcionGratuitaPlanArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Planes de manejo integral para manejo forestal sostenible y servidumbres ecológicas.", funcionesAsociadas := ["planManejoIntegralValidoArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Prohibición de declarar ociosas o abandonadas tierras con cobertura boscosa o plan de manejo.", funcionesAsociadas := ["tierraPuedeDeclararseAbandonadaArt108"] }
  , { unidadId := "art-109", categoria := .regla_derrotable, resumen := "Tasa de aprovechamiento sostenible y exención de instrumento para uso tradicional no comercial.", funcionesAsociadas := ["tasaAprovechamientoSostenibleArt109", "requiereInstrumentoManejoForestalArt109"] }
  , { unidadId := "art-110", categoria := .no_operativa, resumen := "Norma programática de fomento de menor uso forestal y asistencia técnica prioritaria.", funcionesAsociadas := [] }
  , { unidadId := "art-111", categoria := .regla_derrotable, resumen := "Títulos habilitantes forestales y carácter excepcional de permisos de conversión.", funcionesAsociadas := ["aprovechamientoForestalConTituloArt111", "permisoConversionExcepcionalArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Cláusula contractual facultativa de acatamiento a decisión dirimente de la AAN.", funcionesAsociadas := ["clausulaDirimenteAANValidaArt112"] }
  , { unidadId := "art-113", categoria := .regla_derrotable, resumen := "Tasa de Regulación Forestal, devolución por manejo sostenible y exención por certificación.", funcionesAsociadas := ["tratamientoTasaRegulacionForestalArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Inscripción obligatoria en el Registro Forestal como habilitación de actividad.", funcionesAsociadas := ["habilitadoActividadForestalArt114"] }
  , { unidadId := "art-115", categoria := .regla_derrotable, resumen := "Garantías de inafectabilidad agraria (salvo expropiación) y tutela de desalojo inmediato.", funcionesAsociadas := ["garantiaInafectabilidadReformaAgrariaArt115", "tutelaDesalojoOcupacionIlegalArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Autorización administrativa, registro de predios y tratados para productos no maderables.", funcionesAsociadas := ["gestionProductoNoMaderableValidaArt116"] }
  , { unidadId := "art-117", categoria := .no_operativa, resumen := "Incentivos y simplificación administrativa para registro de productos no maderables.", funcionesAsociadas := [] }
  , { unidadId := "art-118", categoria := .estandar_abierto { unidadId := "art-118", conceptoIndeterminado := "Priorización de regeneración natural cuando sea posible técnica, económica y socialmente", motivoAbstencion := "Valoración técnica, económica y social multicriterio dependiente del ecosistema y contexto local.", autoridadInterprete := "Autoridad Ambiental Nacional y Gobiernos Autónomos Descentralizados" }, resumen := "Estándar abierto sobre factibilidad de regeneración natural en restauración ecológica.", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Requisitos de especies nativas, sucesión secundaria o zona prioritaria en plantaciones de conservación.", funcionesAsociadas := ["plantacionConservacionProcedenteArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Sostenibilidad financiera e internalización de costos forestales en proyectos hidroeléctricos.", funcionesAsociadas := ["planificacionHidroelectricaForestalValidaArt120"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Prohibición absoluta de reemplazar bosques naturales, ecosistemas frágiles o SNAP con plantaciones.", funcionesAsociadas := ["ubicacionPlantacionForestalPermitidaArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Guías de circulación y gravabilidad independiente del vuelo forestal en plantaciones productivas.", funcionesAsociadas := ["operacionPlantacionProductivaValidaArt123"] }
  , { unidadId := "art-124", categoria := .regla_mixta, resumen := "Régimen simplificado de sistemas agroforestales y árboles de regeneración natural.", funcionesAsociadas := ["sistemaAgroforestalCalificadoYAutorizadoArt124"] }
  , { unidadId := "art-125", categoria := .no_operativa, resumen := "Declaración del monitoreo y seguimiento como actos de tutela del Patrimonio Forestal Nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-126", categoria := .regla_determinista, resumen := "Exención de aval oficial de actuación para profesionales forestales en manejo sostenible.", funcionesAsociadas := ["requiereAvalOficialProfesionalForestalArt126"] }
  , { unidadId := "art-127", categoria := .regla_derrotable, resumen := "Sujeción profesional al Régimen Forestal y exclusión del secreto profesional ante ilícitos.", funcionesAsociadas := ["secretoProfesionalForestalAplicableArt127"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Control forestal e inspecciones con acompañamiento de fuerza pública y trazabilidad.", funcionesAsociadas := ["inspeccionControlForestalHabilitadaArt128"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Colaboración obligatoria de Policía Nacional y Fuerzas Armadas en control forestal.", funcionesAsociadas := ["auxilioFuerzaPublicaForestalObligatorioArt129"] }
  , { unidadId := "art-130", categoria := .no_operativa, resumen := "Promoción de la certificación forestal voluntaria.", funcionesAsociadas := [] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Incorporación obligatoria de garantías de origen legal de la madera en compras públicas.", funcionesAsociadas := ["compraPublicaMaderaValidaArt131"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Sujeción a control estatal de germoplasma, huertos semilleros, viveros y semillas forestales.", funcionesAsociadas := ["gestionGermoplasmaYSemillasSujetaControlArt132"] }
  , { unidadId := "art-133", categoria := .no_operativa, resumen := "Mandato programático de investigación científica, innovación y extensión forestal.", funcionesAsociadas := [] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Optimización del procesamiento de madera y elegibilidad de maquinaria para producción limpia.", funcionesAsociadas := ["maquinariaProduccionLimpiaElegibleArt134"] }
  , { unidadId := "art-135", categoria := .regla_derrotable, resumen := "Prohibición de exportar madera rolliza de bosque natural (salvo fin científico) y requisitos de importación.", funcionesAsociadas := ["exportacionMaderaRollizaPermitidaArt135", "importacionProductoForestalValidaArt135"] }
  , { unidadId := "art-136", categoria := .no_operativa, resumen := "Mandato genérico de coordinación fitosanitaria y control de plagas forestales.", funcionesAsociadas := [] }
  , { unidadId := "art-137", categoria := .no_operativa, resumen := "Programas de asistencia técnica, extensión forestal y crédito preferencial.", funcionesAsociadas := [] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Transferencia y gravamen independiente del vuelo forestal respecto del bien raíz.", funcionesAsociadas := ["vueloForestalIndependienteGravableArt138"] }
  , { unidadId := "art-139", categoria := .no_operativa, resumen := "Objeto y deber general de promover y garantizar el bienestar animal.", funcionesAsociadas := [] }
  , { unidadId := "art-140", categoria := .definicion, resumen := "Definición de la composición de la fauna urbana.", funcionesAsociadas := ["CategoriaFaunaUrbanaArt140"] }
  , { unidadId := "art-141", categoria := .definicion, resumen := "Definición de la fauna silvestre urbana y propensión a su hábitat natural.", funcionesAsociadas := ["FaunaSilvestreUrbanaArt141"] }
  , { unidadId := "art-142", categoria := .definicion, resumen := "Clasificación de los cinco destinos de animales para normas de bienestar animal.", funcionesAsociadas := ["DestinoAnimalArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Asignación de competencias técnicas normativas sectoriales sobre manejo de fauna urbana.", funcionesAsociadas := ["enteNormativoFaunaUrbanaArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Atribuciones municipales/metropolitanas y prohibición de venta de animales en espacio público.", funcionesAsociadas := ["comercializacionAnimalEspacioPublicoPermitidaArt144"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Cuatro necesidades básicas obligatorias en la tenencia y establecimientos de animales.", funcionesAsociadas := ["tenenciaAnimalCumpleNecesidadesBasicasArt145"] }
  , { unidadId := "art-145a", categoria := .regla_determinista, resumen := "Estatuto de seres sintientes, prohibición de prevalencia mercantil y aplicación análoga civil.", funcionesAsociadas := ["estatutoJuridicoAnimalArt145a"] }
  , { unidadId := "art-145b", categoria := .regla_determinista, resumen := "Condiciones bioéticas de alojamiento y prohibición de adquirir dominio con maltrato.", funcionesAsociadas := ["adquisicionYAlojamientoAnimalValidoArt145b"] }
  , { unidadId := "art-145c", categoria := .regla_derrotable, resumen := "Prohibición de caza o pesca cruel salvo métodos ancestrales de pueblos y nacionalidades.", funcionesAsociadas := ["posesionPorCazaOPescaPermitidaArt145c"] }
  , { unidadId := "art-145d", categoria := .regla_determinista, resumen := "Buenas prácticas de analgesia, anestesia, eutanasia y bioética en consumo o experimento.", funcionesAsociadas := ["manejoBioeticoAlimentacionOExperimentoArt145d"] }
  , { unidadId := "art-145e", categoria := .regla_determinista, resumen := "Prohibición de experimentación con sufrimiento y de vivisección con fines didácticos.", funcionesAsociadas := ["experimentacionOViviseccionPermitidaArt145e"] }
  , { unidadId := "art-145f", categoria := .regla_determinista, resumen := "Prohibición de venta de perros y gatos con fines de reproducción comercial.", funcionesAsociadas := ["ventaPerroOGatoReproduccionComercialPermitidaArt145f"] }
  , { unidadId := "art-146", categoria := .regla_derrotable, resumen := "Prohibiciones de muerte, maltrato, pelea, venta digital/tiendas y reproducción braquicéfala.", funcionesAsociadas := ["conductaAnimalPermitidaArt146"] }
  , { unidadId := "art-147", categoria := .regla_derrotable, resumen := "Doce prohibiciones especiales de explotación animal y regla 3R universitaria.", funcionesAsociadas := ["actividadReguladaAnimalArt147", "experimentacionUniversitariaValidaArt147"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Prohibición de corridas de toros con muerte según consulta popular del 7 de mayo de 2011.", funcionesAsociadas := ["fechaConsultaPopularTorosArt148", "corridaTorosConMuertePermitidaArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Cinco medidas mínimas obligatorias de los GAD para prevenir y controlar sobrepoblación animal.", funcionesAsociadas := ["planControlSobrepoblacionGADCompletoArt149"] }
  , { unidadId := "art-150", categoria := .regla_derrotable, resumen := "Centros de acogida temporal y eutanasia exclusivamente como último mecanismo de control.", funcionesAsociadas := ["eutanasiaControlAnimalProcedenteArt150"] }
  , { unidadId := "art-151", categoria := .estandar_abierto { unidadId := "art-151", conceptoIndeterminado := "Parámetros y protocolos nacionales e internacionales de bienestar animal y minimización de sufrimiento en sacrificio", motivoAbstencion := "Estándar técnico evolutivo que remite a protocolos veterinarios internacionales sin umbral cuantitativo en la ley.", autoridadInterprete := "Autoridad Nacional de Agricultura y Ente Rector Nacional de Bienestar Animal" }, resumen := "Estándar abierto de bienestar animal en la cadena de producción y sacrificio para consumo.", funcionesAsociadas := [] }
  , { unidadId := "art-153", categoria := .no_operativa, resumen := "Fomento de participación ciudadana e iniciativas locales en Infraestructura Verde.", funcionesAsociadas := [] }
  , { unidadId := "art-154", categoria := .no_operativa, resumen := "Promoción de forestación urbana con especies nativas ornamentales y viveros.", funcionesAsociadas := [] }
  , { unidadId := "art-155", categoria := .regla_derrotable, resumen := "Prohibición de disminuir Infraestructura Verde salvo triple justificación y mejora ambiental.", funcionesAsociadas := ["remocionArboladoUrbanoPermitidaArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Planes maestros, de gestión y de acción de arbolado urbano con censo diagnóstico.", funcionesAsociadas := ["planificacionArboladoUrbanoCompletaArt156"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Fondo ambiental local de los GAD para Infraestructura Verde con trazabilidad e indicadores.", funcionesAsociadas := ["fondoAmbientalLocalValidoArt157"] }
  , { unidadId := "art-157a", categoria := .regla_determinista, resumen := "Incorporación prioritaria de ambientes naturales y seminaturales en red de Infraestructura Verde.", funcionesAsociadas := ["redInfraestructuraVerdeIncorporadaArt157a"] }
  , { unidadId := "art-157b", categoria := .definicion, resumen := "Definición jurídica de Infraestructura Verde como estructura viva ecosistémica interconectada.", funcionesAsociadas := ["InfraestructuraVerdeArt157b"] }
  , { unidadId := "art-157c", categoria := .definicion, resumen := "Conformación territorial y urbana de la matriz de Infraestructura Verde.", funcionesAsociadas := ["ComponenteInfraestructuraVerdeArt157c"] }
  , { unidadId := "art-157d", categoria := .regla_determinista, resumen := "Protocolo cíclico y autosustentado del plan maestro de Infraestructura Verde.", funcionesAsociadas := ["protocoloCiclicoInfraestructuraVerdeArt157d"] }
  , { unidadId := "art-157e", categoria := .regla_determinista, resumen := "Contenido técnico obligatorio, cartografía, ordenanza e informes del plan maestro.", funcionesAsociadas := ["planMaestroInfraestructuraVerdeCompletoArt157e"] }
  , { unidadId := "art-158", categoria := .no_operativa, resumen := "Objeto del Libro Tercero sobre Calidad Ambiental.", funcionesAsociadas := [] }
  , { unidadId := "art-159", categoria := .no_operativa, resumen := "Principio sistémico de diseño de las normas ambientales para el buen vivir y derechos de la naturaleza.", funcionesAsociadas := [] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Rectoría de la AAN y coordinación transectorial descentralizada en el SUMA.", funcionesAsociadas := ["actuacionSUMACoordinadaArt160"] }
  , { unidadId := "art-161", categoria := .regla_derrotable, resumen := "Normas técnicas más rigurosas de los GAD previa aprobación AAN y prohibición de regresividad.", funcionesAsociadas := ["normaTecnicaGADValidaArt161", "normaAmbientalPermitidaNoRegresivaArt161"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Sujeción obligatoria al SUMA de todo proyecto, obra, actividad o ampliación con riesgo ambiental.", funcionesAsociadas := ["sujetoACumplimientoSUMAArt162"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Garantía de acceso de la sociedad civil a la información ambiental de proyectos.", funcionesAsociadas := ["accesoInfoAmbientalGarantizadoArt163"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coda_b2_patrimonio_genetico_prohibe_alteracion_definitiva_art78 :
    introduccionMaterialAlteraPatrimonioGeneticoPermitidaArt78 true = false := by
  rfl

theorem thm_coda_b2_conversion_agropecuaria_prohibida_en_patrimonio_forestal_art94 :
    ∀ (areaFragil : Bool),
      conversionUsoAgropecuarioPermitidaArt94 true areaFragil = false := by
  intro areaFragil
  rfl

theorem thm_coda_b2_tierra_con_cobertura_boscosa_nunca_es_ociosa_art108 :
    ∀ (tienePlan : Bool),
      tierraPuedeDeclararseAbandonadaArt108 true tienePlan = false := by
  intro tienePlan
  rfl

theorem thm_coda_b2_inscripcion_plan_bosque_natural_gratuita_art106 :
    ∀ (c : CentavosUSD),
      c.valor > 0 →
      verificarInscripcionGratuitaPlanArt106 true true c = false := by
  intro c hc
  unfold verificarInscripcionGratuitaPlanArt106
  simp only [Bool.true_and, decide_eq_false_iff_not, beq_iff_eq]
  omega

theorem thm_coda_b2_plantacion_prohibida_sobre_bosque_o_snap_art122 :
    ∀ (pot : Bool),
      ubicacionPlantacionForestalPermitidaArt122 true pot = false := by
  intro pot
  rfl

theorem thm_coda_b2_tasa_aprovechamiento_acotada_por_recuperacion_art109 :
    ∀ (tasa cap : Nat),
      tasa > cap →
      tasaAprovechamientoSostenibleArt109 tasa cap = false := by
  intro tasa cap hgt
  unfold tasaAprovechamientoSostenibleArt109
  simp only [decide_eq_false_iff_not, Nat.not_le]
  exact hgt

theorem thm_coda_b2_norma_regresiva_siempre_prohibida_art161 :
    ∀ (aprob rig : Bool),
      normaTecnicaGADValidaArt161 aprob rig true = false ∧
      normaAmbientalPermitidaNoRegresivaArt161 true = false := by
  intro aprob rig
  exact ⟨by cases aprob <;> cases rig <;> rfl, rfl⟩

theorem thm_coda_b2_prohibiciones_absolutas_bienestar_animal_art146 :
    ∀ (ex : Option ExcepcionMuerteAnimalArt146) (proc : Bool),
      conductaAnimalPermitidaArt146 .bestialismoOZoofilia ex proc = false ∧
      conductaAnimalPermitidaArt146 .reproduccionRazaBraquicefala ex proc = false ∧
      conductaAnimalPermitidaArt146 .comercioAnimalCompaniaDigitalOInsumos ex proc = false := by
  intro ex proc
  exact ⟨rfl, rfl, rfl⟩

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    accesoRecursosGeneticosControladoArt73 true true = true ∧
    accesoRecursosGeneticosControladoArt73 true false = false ∧
    accesoRecursoGeneticoLimitadoArt74 none true = false ∧
    accesoRecursoGeneticoLimitadoArt74 (some .endemismoRarezaOAmenazaExtincion) true = true ∧
    productoBiotecnologiaModernaReguladoArt75 true true = true ∧
    productoBiotecnologiaModernaReguladoArt75 true false = false ∧
    evaluacionRiesgoBiotecnologiaValidaArt77 true true true = true ∧
    evaluacionRiesgoBiotecnologiaValidaArt77 true false true = false ∧
    introduccionMaterialAlteraPatrimonioGeneticoPermitidaArt78 false = true ∧
    introduccionMaterialAlteraPatrimonioGeneticoPermitidaArt78 true = false ∧
    sistemaNacionalBioseguridadCoordinadoArt79 true true = true ∧
    sistemaNacionalBioseguridadCoordinadoArt79 false true = false ∧
    actividadBiocomercioConformeArt80 true true true = true ∧
    actividadBiocomercioConformeArt80 true true false = false ∧
    biocomercioBiodiversidadNativaValidoArt81 true true = true ∧
    biocomercioBiodiversidadNativaValidoArt81 true false = false ∧
    retribucionServicioAmbientalValidaArt85 true true true = true ∧
    retribucionServicioAmbientalValidaArt85 false true true = false ∧
    fuenteFinanciamientoServiciosAmbientalesAdmisibleArt86 .aportePublico true = true ∧
    fuenteFinanciamientoServiciosAmbientalesAdmisibleArt86 .donacion false = false ∧
    evaluacionServiciosAmbientalesIntegralArt87 true true = true ∧
    evaluacionServiciosAmbientalesIntegralArt87 false true = false := by
  decide

example :
    pertenecePatrimonioForestalArt89 .bosqueNaturalYTierraAptitudForestal = true ∧
    pertenecePatrimonioForestalArt89 .plantacionComercialNoAdscrita = false ∧
    incorporacionOrdenamientoTerritorialArt89 true = true ∧
    incorporacionOrdenamientoTerritorialArt89 false = false ∧
    ejercicioPropiedadPatrimonioForestalValidoArt92 true true true = true ∧
    ejercicioPropiedadPatrimonioForestalValidoArt92 true false true = false ∧
    gestionPatrimonioForestalConformeArt93 .integridadTerritorialEstado true = true ∧
    gestionPatrimonioForestalConformeArt93 .auxilioPoliciaNacionalYFFAA false = false ∧
    conversionUsoAgropecuarioPermitidaArt94 false false = true ∧
    conversionUsoAgropecuarioPermitidaArt94 true false = false ∧
    conversionUsoAgropecuarioPermitidaArt94 false true = false ∧
    suspensionPrecautelarForestalProcedenteArt95 true true = true ∧
    suspensionPrecautelarForestalProcedenteArt95 true false = false ∧
    gestionForestalTerritorioColectivoValidaArt96 true true = true ∧
    gestionForestalTerritorioColectivoValidaArt96 true false = false ∧
    competenciaPlantacionesComercialesArt97 true true = true ∧
    competenciaPlantacionesComercialesArt97 true false = false ∧
    plantacionComercialCumpleRegistroYGuiaArt98 true true = true ∧
    plantacionComercialCumpleRegistroYGuiaArt98 false true = false ∧
    planGADParamoConformeArt100 true true = true ∧
    planGADParamoConformeArt100 true false = false ∧
    autoridadManejoParamoArt101 .intervenidoConActividadAgraria =
      .autoridadNacionalAgriculturaConLineamientosAAN ∧
    autoridadManejoParamoArt101 .noIntervenido =
      .autoridadAmbientalNacionalConGAD ∧
    areaVoluntariaParamoReconocibleArt102 true true = true ∧
    areaVoluntariaParamoReconocibleArt102 false true = false ∧
    aprovechamientoManglarLicitoArt103 false true true = true ∧
    aprovechamientoManglarLicitoArt103 true true true = false ∧
    pdotIncorporaCategoriasAmbientalesArt105 .ecosistemaFragil true = true ∧
    pdotIncorporaCategoriasAmbientalesArt105 .ecosistemaFragil false = false := by
  decide

example :
    inscripcionPlanConservacionBosqueValidaArt106 true true (fun c => decide (c.valor == 0)) = true ∧
    verificarInscripcionGratuitaPlanArt106 true true ⟨0⟩ = true ∧
    verificarInscripcionGratuitaPlanArt106 true true ⟨1⟩ = false ∧
    planManejoIntegralValidoArt107 true true true = true ∧
    planManejoIntegralValidoArt107 true false true = false ∧
    tierraPuedeDeclararseAbandonadaArt108 false false = true ∧
    tierraPuedeDeclararseAbandonadaArt108 true false = false ∧
    tierraPuedeDeclararseAbandonadaArt108 false true = false ∧
    tasaAprovechamientoSostenibleArt109 9 10 = true ∧
    tasaAprovechamientoSostenibleArt109 10 10 = true ∧
    tasaAprovechamientoSostenibleArt109 11 10 = false ∧
    requiereInstrumentoManejoForestalArt109 true false = false ∧
    requiereInstrumentoManejoForestalArt109 true true = true ∧
    aprovechamientoForestalConTituloArt111 true true = true ∧
    aprovechamientoForestalConTituloArt111 false true = false ∧
    permisoConversionExcepcionalArt111 true true = true ∧
    permisoConversionExcepcionalArt111 true false = false ∧
    clausulaDirimenteAANValidaArt112 true true = true ∧
    clausulaDirimenteAANValidaArt112 false true = false ∧
    tratamientoTasaRegulacionForestalArt113 true false = .exentoPorCertificacionVoluntariaReconocida ∧
    tratamientoTasaRegulacionForestalArt113 false true = .devolucionPorCumplimientoSostenible ∧
    tratamientoTasaRegulacionForestalArt113 false false = .pagoOrdinarioControlAdministrativo ∧
    habilitadoActividadForestalArt114 true = true ∧
    habilitadoActividadForestalArt114 false = false ∧
    garantiaInafectabilidadReformaAgrariaArt115 true false = true ∧
    garantiaInafectabilidadReformaAgrariaArt115 true true = false ∧
    tutelaDesalojoOcupacionIlegalArt115 true true = true ∧
    tutelaDesalojoOcupacionIlegalArt115 true false = false ∧
    gestionProductoNoMaderableValidaArt116 true true true true = true ∧
    gestionProductoNoMaderableValidaArt116 true true true false = false := by
  decide

example :
    plantacionConservacionProcedenteArt119 true false false = true ∧
    plantacionConservacionProcedenteArt119 false false false = false ∧
    planificacionHidroelectricaForestalValidaArt120 true true = true ∧
    planificacionHidroelectricaForestalValidaArt120 true false = false ∧
    ubicacionPlantacionForestalPermitidaArt122 false true = true ∧
    ubicacionPlantacionForestalPermitidaArt122 true true = false ∧
    operacionPlantacionProductivaValidaArt123 true true = true ∧
    operacionPlantacionProductivaValidaArt123 false true = false ∧
    sistemaAgroforestalCalificadoYAutorizadoArt124 true true true = true ∧
    sistemaAgroforestalCalificadoYAutorizadoArt124 false true true = false ∧
    requiereAvalOficialProfesionalForestalArt126 true = false ∧
    requiereAvalOficialProfesionalForestalArt126 false = false ∧
    secretoProfesionalForestalAplicableArt127 false = true ∧
    secretoProfesionalForestalAplicableArt127 true = false ∧
    inspeccionControlForestalHabilitadaArt128 true true true = true ∧
    inspeccionControlForestalHabilitadaArt128 true true false = false ∧
    auxilioFuerzaPublicaForestalObligatorioArt129 true = true ∧
    auxilioFuerzaPublicaForestalObligatorioArt129 false = false ∧
    compraPublicaMaderaValidaArt131 true = true ∧
    compraPublicaMaderaValidaArt131 false = false ∧
    gestionGermoplasmaYSemillasSujetaControlArt132 true = true ∧
    gestionGermoplasmaYSemillasSujetaControlArt132 false = false ∧
    maquinariaProduccionLimpiaElegibleArt134 true true = true ∧
    maquinariaProduccionLimpiaElegibleArt134 true false = false ∧
    exportacionMaderaRollizaPermitidaArt135 true false false = false ∧
    exportacionMaderaRollizaPermitidaArt135 true true true = true ∧
    importacionProductoForestalValidaArt135 true true true true = true ∧
    importacionProductoForestalValidaArt135 true true false true = false ∧
    vueloForestalIndependienteGravableArt138 true = true ∧
    vueloForestalIndependienteGravableArt138 false = false := by
  decide

example :
    enteNormativoFaunaUrbanaArt143 .consumo false = .autoridadNacionalAgricultura ∧
    enteNormativoFaunaUrbanaArt143 .consumo true = .autoridadAmbientalNacional ∧
    comercializacionAnimalEspacioPublicoPermitidaArt144 true = false ∧
    comercializacionAnimalEspacioPublicoPermitidaArt144 false = true ∧
    tenenciaAnimalCumpleNecesidadesBasicasArt145 true true true true = true ∧
    tenenciaAnimalCumpleNecesidadesBasicasArt145 true true false true = false ∧
    estatutoJuridicoAnimalArt145a true false = true ∧
    estatutoJuridicoAnimalArt145a true true = false ∧
    adquisicionYAlojamientoAnimalValidoArt145b true true true = true ∧
    adquisicionYAlojamientoAnimalValidoArt145b true true false = false ∧
    posesionPorCazaOPescaPermitidaArt145c true false = false ∧
    posesionPorCazaOPescaPermitidaArt145c true true = true ∧
    manejoBioeticoAlimentacionOExperimentoArt145d true true = true ∧
    manejoBioeticoAlimentacionOExperimentoArt145d false true = false ∧
    experimentacionOViviseccionPermitidaArt145e false false true = true ∧
    experimentacionOViviseccionPermitidaArt145e false true true = false ∧
    ventaPerroOGatoReproduccionComercialPermitidaArt145f true true = false ∧
    ventaPerroOGatoReproduccionComercialPermitidaArt145f true false = true ∧
    conductaAnimalPermitidaArt146 .provocarMuerteSinExcepcion (some .eutanasiaProfesionalAutorizado) false = true ∧
    conductaAnimalPermitidaArt146 .provocarMuerteSinExcepcion none false = false ∧
    actividadReguladaAnimalArt147 .eventoApuestasSalvoCaballosOGallosRegulados true = true ∧
    actividadReguladaAnimalArt147 .espectaculoCircenseConAnimales true = false ∧
    experimentacionUniversitariaValidaArt147 true true true = true ∧
    experimentacionUniversitariaValidaArt147 false true true = false := by
  decide

example :
    corridaTorosConMuertePermitidaArt148 ⟨2010, 5, 7⟩ true = true ∧
    corridaTorosConMuertePermitidaArt148 ⟨2012, 5, 7⟩ true = true ∧
    corridaTorosConMuertePermitidaArt148 ⟨2011, 4, 7⟩ true = true ∧
    corridaTorosConMuertePermitidaArt148 ⟨2011, 6, 7⟩ true = true ∧
    corridaTorosConMuertePermitidaArt148 ⟨2011, 5, 6⟩ true = true ∧
    corridaTorosConMuertePermitidaArt148 ⟨2011, 5, 8⟩ true = true ∧
    corridaTorosConMuertePermitidaArt148 ⟨2011, 5, 7⟩ true = false ∧
    corridaTorosConMuertePermitidaArt148 ⟨2011, 5, 7⟩ false = true ∧
    planControlSobrepoblacionGADCompletoArt149 true true true true true = true ∧
    planControlSobrepoblacionGADCompletoArt149 true true false true true = false ∧
    eutanasiaControlAnimalProcedenteArt150 true true = true ∧
    eutanasiaControlAnimalProcedenteArt150 false true = false ∧
    remocionArboladoUrbanoPermitidaArt155 true true true true = true ∧
    remocionArboladoUrbanoPermitidaArt155 true true false true = false ∧
    planificacionArboladoUrbanoCompletaArt156 true true true true = true ∧
    planificacionArboladoUrbanoCompletaArt156 true true true false = false ∧
    fondoAmbientalLocalValidoArt157 true true true = true ∧
    fondoAmbientalLocalValidoArt157 true false true = false ∧
    redInfraestructuraVerdeIncorporadaArt157a true true = true ∧
    redInfraestructuraVerdeIncorporadaArt157a false true = false ∧
    protocoloCiclicoInfraestructuraVerdeArt157d true true true = true ∧
    protocoloCiclicoInfraestructuraVerdeArt157d true true false = false ∧
    planMaestroInfraestructuraVerdeCompletoArt157e true true true true = true ∧
    planMaestroInfraestructuraVerdeCompletoArt157e true false true true = false ∧
    actuacionSUMACoordinadaArt160 true true true = true ∧
    actuacionSUMACoordinadaArt160 true false true = false ∧
    normaTecnicaGADValidaArt161 true true false = true ∧
    normaTecnicaGADValidaArt161 true true true = false ∧
    normaAmbientalPermitidaNoRegresivaArt161 false = true ∧
    normaAmbientalPermitidaNoRegresivaArt161 true = false ∧
    sujetoACumplimientoSUMAArt162 true false = true ∧
    sujetoACumplimientoSUMAArt162 false false = false ∧
    accesoInfoAmbientalGarantizadoArt163 true true = true ∧
    accesoInfoAmbientalGarantizadoArt163 true false = false := by
  decide

end LeyesEc.Fase7B.NivelA.CODA.Bloque02
