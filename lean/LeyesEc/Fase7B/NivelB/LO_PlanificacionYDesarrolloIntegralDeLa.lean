import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_PlanificacionYDesarrolloIntegralDeLa

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos,
sin evaluación nativa externa) de la **Ley Orgánica para la Planificación y Desarrollo Integral
de la Circunscripción Territorial Especial Amazónica**
(R.O. No. 245, Suplemento, 21-05-2018; texto vigente con reformas hasta R.O. 488, Suplemento,
30-01-2024; 120/120 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Reglas económicas (Arts. 59, 60, 60.1, 61, 63, 65, 66 y Disposiciones Reformatorias 4-8)
  calculadas mediante `aplicarPuntosBase` y `aplicarPuntosBaseProrrateo` en división entera única
  sin doble truncamiento.
- Anomalías normativas del texto positivo preservadas con fidelidad y demostradas formalmente:
  1. Contradicción entre `art-16` (cuarto nivel, 10 años profesión / 5 servicio público, selección
     desde terna) y `art-18` (tercer nivel mínimo, libre nombramiento y remoción, 2 años renovables).
  2. Errata de unidad monetaria en `art-41-3` (tramo >= 400.001 USD para personas naturales
     fijado en `6 USD` en lugar de `6 SBU` como en `art-41-1`, rompiendo la monotonicidad).
  3. Remisión numérica desfasada en `art-61` ("numerales 1, 2 y 3" frente a literales `a`, `b` y
     `c` de `art-60`) y denominación divergente en `art-63` ("Fondo para el Desarrollo Integral
     Amazónico" por "Fondo para el Desarrollo Sostenible Amazónico").
-/

namespace LeyesEc.Fase7B.NivelB.LO_PlanificacionYDesarrolloIntegralDeLa

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (120/120 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 120
  , fechaVigenciaDesde := 20180521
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
  , "art-33-1"
  , "art-33-2"
  , "art-33-3"
  , "art-34"
  , "art-35"
  , "art-36"
  , "art-37"
  , "art-38"
  , "art-39"
  , "art-40"
  , "art-41"
  , "art-41-1"
  , "art-41-2"
  , "art-41-3"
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
  , "art-56"
  , "art-57"
  , "art-57-1"
  , "art-57-2"
  , "art-57-3"
  , "art-58"
  , "art-59"
  , "art-60"
  , "art-60-1"
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-65"
  , "art-65-1"
  , "art-66"
  , "art-67"
  , "art-68"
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
  , "disposicion-general-novena-innum-1"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima"
  , "disposicion-transitoria-decima-primera"
  , "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera"
  , "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta"
  , "disposicion-transitoria-decima-septima"
  , "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena"
  , "disposicion-transitoria-vigesima"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-reformatoria-octava"
  , "disposicion-derogatoria-primera"
  , "disposicion-final-primera"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico de la CTEA
-- ============================================================================

inductive ProvinciaAmazonica where
  | moronaSantiago
  | napo
  | orellana
  | pastaza
  | sucumbios
  | zamoraChinchipe
  | nuevaCreadaEnCTEA
  | fueraDeCTEA
  deriving DecidableEq, Repr, BEq

inductive TipoActorAmbitoArt2 where
  | comunidadPuebloNacionalidad
  | institucionPublica
  | institucionPrivada
  | personaNatural (nacional : Bool)
  | personaJuridica (nacional : Bool)
  deriving DecidableEq, Repr, BEq

inductive TipoNormaContraste where
  | constitucional
  | organicaEspecialCTEA
  | organicaOtra
  | ordinariaOInferior
  deriving DecidableEq, Repr, BEq

inductive MiembroConsejoArt12 where
  | delegadoPresidente
  | autoridadPlanificacion
  | autoridadAmbiente
  | autoridadAgricultura
  | autoridadHidrocarburosOMineria
  | prefectoRepresentante
  | alcaldeRepresentante
  | presidenteParroquialRepresentante
  | representantePueblosNacionalidades
  | representanteEducacionSuperior
  | representanteSectoresProductivos
  | representanteSectoresAgropecuarios
  | representanteOrganizacionesMujeres
  deriving DecidableEq, Repr, BEq

inductive NivelTituloAcademico where
  | bachiller
  | tercerNivel
  | cuartoNivel
  deriving DecidableEq, Repr, BEq

structure PerfilSecretarioTecnico where
  ecuatoriano : Bool
  residenteAmazonico : Bool
  domiciliadoEnCTEA : Bool
  enGoceDerechosPoliticos : Bool
  titulo : NivelTituloAcademico
  aniosProfesion : Anios
  aniosDocenciaOServicioPublicoOCoop : Anios
  deriving DecidableEq, Repr, BEq

structure ComponentesPIAArt25 where
  diagnosticoIntegralBrechas : Bool
  visionLargoPlazo : Bool
  modeloGestion : Bool
  metasIndicadoresPresupuesto : Bool
  planComunicacionResultados : Bool
  sistemaSeguimiento : Bool
  sistemaEvaluacion : Bool
  deriving DecidableEq, Repr, BEq

inductive EstadoPermisoTurismoANPArt37 where
  | autorizado
  | sancionPecuniariaCOA
  | retiroPermisoOperacion
  | noAplicaHabitantePrevio
  deriving DecidableEq, Repr, BEq

inductive NivelPrelacionTerritorial where
  | parroquialOInfluenciaDirecta
  | cantonal
  | provincial
  | regionalCTEA
  | fueraDeCTEA
  deriving DecidableEq, Repr, BEq

inductive TipoEmpleador where
  | institucionPublicaLOSEP
  | empresaPublica
  | entidadPrivadaPersonaNatural
  | entidadPrivadaPersonaJuridica
  | empresaMixtaOComunitaria
  deriving DecidableEq, Repr, BEq

inductive RegimenSancionLaboral where
  | destitucionMaximaAutoridad
  | multaSBU (cantidad : SBU)
  | multaCentavos (monto : CentavosUSD)
  | sinInfraccion
  deriving DecidableEq, Repr, BEq

inductive TipoActividadAmbiental where
  | aprovechamientoForestalAutorizado
  | conversionSueloAgropecuarioPatrimonioForestal
  | conversionSueloAgropecuarioEcosistemaFragil
  | disposicionDesechosPeligrososRiesgoGrave
  | combustionGasMecherosAireLibre
  | cultivoTransgenicoOIntroduccionEspecieExotica
  | otraActividadCompatible
  deriving DecidableEq, Repr, BEq

inductive FondoAmazonicoArt58 where
  | fondoDesarrolloSostenibleAmazonico
  | fondoComunCTEA
  deriving DecidableEq, Repr, BEq

inductive BeneficiarioFDSA where
  | gadProvinciales
  | gadMunicipales
  | gadParroquialesRurales
  | secretariaTecnicaCTEA
  | creacionUniversidadesPublicas
  | fortalecimientoIKIAM_UEA_ESPOCH
  deriving DecidableEq, Repr, BEq

inductive NivelGAD where
  | provincial
  | municipal
  | parroquialRural
  deriving DecidableEq, Repr, BEq

inductive TipoGastoFDSA where
  | inversionObraProyecto
  | gastoCorrienteRemuneracionesViaticos
  | inversionAsistenciaYMonitoreoProyectos
  deriving DecidableEq, Repr, BEq

inductive FuenteFondoComunArt63 where
  | regaliasMineras
  | ventaMineraPrestacionServicios
  | utilidadesMinerasRegimenGeneral
  | utilidadesMinerasPequenaMineria
  | superavitElectricoPublico
  | utilidadesExcedentesElectricosPrivadoMixto
  | utilidadesHidrocarburosPrivadas
  | superavitPetroecuadorEP
  | excedentesSectorEstrategicoPublico
  deriving DecidableEq, Repr, BEq

structure DesgloseFondoComunArt65 where
  influenciaSocial : CentavosUSD
  influenciaAmbiental : CentavosUSD
  influenciaEconomicoProductivo : CentavosUSD
  regionalSocial : CentavosUSD
  regionalEconomicoProductivo : CentavosUSD
  regionalDerechosGenero : CentavosUSD
  deriving DecidableEq, Repr, BEq

inductive ParroquiaExternaDG1 where
  | rioVerdeBanos
  | rioNegroBanos
  | matusPenipe
  | elAltarPenipe
  | laCandelariaPenipe
  | bayusigPenipe
  | otraParroquia
  deriving DecidableEq, Repr, BEq

structure PerfilResidenciaDG3 where
  pertenecePuebloONacionalidadAmazonica : Bool
  nacidoEnCTEA : Bool
  aniosResidenciaCTEA : Anios
  procesosElectoralesEmpadronadoCTEA : Nat
  esJuventudEstudiantilSinPadron : Bool
  certificadoEstudiosEnCTEA : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoContratoHidrocarburosDR3 where
  | asociacion
  | participacion
  | prestacionServicios
  | otraDelegacionVigente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt3PrincipiosAbiertos : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado :=
      "Sumak Kawsay, igualdad material interseccional, reparación integral y medidas proporcionales de compensación"
  , motivoAbstencion :=
      "Los principios axiológicos generales y la cuantificación casuística de compensaciones ambientales y sociales no admiten fórmula numérica cerrada previa."
  , autoridadInterprete :=
      "Consejo de Planificación y Desarrollo Integral, Autoridad Ambiental Nacional o juez competente"
  }

def fronteraArt4Fines : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Reducción progresiva de inequidades, bienestar de la población amazónica y valoración integral de daños"
  , motivoAbstencion :=
      "La ponderación de fines programáticos e indicadores sociales de política pública depende de la planificación periódica y evaluación técnica."
  , autoridadInterprete :=
      "Consejo de Planificación y Desarrollo Integral y Secretaría Técnica de la CTEA"
  }

def fronteraArt7AccesoComunicaciones : FormalisationBoundary :=
  { unidadId := "art-7"
  , conceptoIndeterminado :=
      "Acceso universal de bajo costo a telecomunicaciones y consideración especial geográfica en el espectro"
  , motivoAbstencion :=
      "La fijación de tarifas de bajo costo y parámetros técnicos de cobertura en zonas dispersas se difiere a regulación sectorial."
  , autoridadInterprete :=
      "Autoridad Nacional de Telecomunicaciones (MINTEL / ARCOTEL)"
  }

def fronteraArt21EquidadDesarrollo : FormalisationBoundary :=
  { unidadId := "art-21"
  , conceptoIndeterminado :=
      "Desarrollo justo, equilibrado y equitativo con enfoque transversal de género e interseccionalidad"
  , motivoAbstencion :=
      "La suficiencia de las medidas transversales de equidad en planes y presupuestos requiere valoración cualitativa programática."
  , autoridadInterprete :=
      "Secretaría Técnica de la CTEA y entes rectores de planificación y derechos humanos"
  }

def fronteraArt23LineamientosPlanificacion : FormalisationBoundary :=
  { unidadId := "art-23"
  , conceptoIndeterminado :=
      "Fortalecimiento institucional con pertinencia territorial, diversificación productiva y seguridad integral"
  , motivoAbstencion :=
      "Los 24 lineamientos estratégicos orientan el contenido del Plan Integral para la Amazonía sin parámetros numéricos cerrados salvo la prohibición expresa de transgénicos y especies ajenas."
  , autoridadInterprete :=
      "Consejo de Planificación y Desarrollo Integral de la CTEA y Secretaría Nacional de Planificación"
  }

def fronteraArt27CalidadEducativa : FormalisationBoundary :=
  { unidadId := "art-27"
  , conceptoIndeterminado :=
      "Pertinencia local de mallas educativas, excelencia académica e investigación aplicada a la realidad amazónica"
  , motivoAbstencion :=
      "La pertinencia pedagógica e investigativa de programas educativos se determina por estándares técnicos sectoriales."
  , autoridadInterprete :=
      "Autoridad Educativa Nacional y órgano rector de la educación superior (SENESCYT / CES)"
  }

def fronteraArt28CondicionesSalud : FormalisationBoundary :=
  { unidadId := "art-28"
  , conceptoIndeterminado :=
      "Condiciones especiales del servicio de salud e integración de medicina ancestral con hospitales de docencia"
  , motivoAbstencion :=
      "La idoneidad clínica e intercultural de los programas de salud depende de protocolos médicos del ente rector."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional (MSP)"
  }

def fronteraArt30RetornoEconomicoHidrico : FormalisationBoundary :=
  { unidadId := "art-30"
  , conceptoIndeterminado :=
      "Retorno económico establecido técnicamente por provisión de agua potable desde fuente hídrica amazónica hacia fuera de la CTEA"
  , motivoAbstencion :=
      "La ley remite la cuantía del retorno económico a convenios de mutuo acuerdo basados en estudios técnicos no tarifados en el texto legal."
  , autoridadInterprete :=
      "GAD correspondientes con vigilancia de Secretaría Técnica y organismos de control"
  }

def fronteraArt33TecnologiasLimpias : FormalisationBoundary :=
  { unidadId := "art-33"
  , conceptoIndeterminado :=
      "Minimización de impactos negativos y uso de tecnologías limpias en actividades productivas"
  , motivoAbstencion :=
      "La calificación tecnológica de limpieza e impacto aceptable depende de normativa técnica ambiental y productiva vigente."
  , autoridadInterprete :=
      "Autoridad Ambiental Nacional y Secretaría Técnica de la CTEA"
  }

def fronteraArt33_1EstandaresInternacionales : FormalisationBoundary :=
  { unidadId := "art-33-1"
  , conceptoIndeterminado :=
      "Altos estándares internacionales y buenas prácticas éticas, ambientales, sociales y de calidad en I+D+i"
  , motivoAbstencion :=
      "La evaluación técnica de excelencia internacional y ponderación de puntaje adicional en concursos no fija una escala numérica en la ley."
  , autoridadInterprete :=
      "Entes rectores de producción, ciencia/tecnología y contratación pública"
  }

def fronteraArt34SoberaniaAlimentaria : FormalisationBoundary :=
  { unidadId := "art-34"
  , conceptoIndeterminado :=
      "Equilibrio entre uso forestal comercial y restauración ecológica, y ganadería estabulada no expansiva"
  , motivoAbstencion :=
      "La ponderación técnica agroecológica depende de la vocación del suelo en el ordenamiento territorial."
  , autoridadInterprete :=
      "Autoridad Agraria Nacional, Autoridad Ambiental Nacional y GAD"
  }

def fronteraArt35TurismoSostenible : FormalisationBoundary :=
  { unidadId := "art-35"
  , conceptoIndeterminado :=
      "Límites ambientales, seguridad, calidad y asignación de recursos necesarios para la cadena de valor turística"
  , motivoAbstencion :=
      "La suficiencia presupuestaria y capacidad de carga turística dependen de cada proforma y plan de manejo."
  , autoridadInterprete :=
      "Autoridad Nacional de Turismo y Consejo de Planificación y Desarrollo Integral"
  }

def fronteraArt39TasasIncentivos : FormalisationBoundary :=
  { unidadId := "art-39"
  , conceptoIndeterminado :=
      "Tasas preferenciales de interés, formas innovadoras de garantía y subsidios para actividades sostenibles"
  , motivoAbstencion :=
      "Los porcentajes concretos de tasas, subsidios y exoneraciones se difieren a regulación financiera y tributaria."
  , autoridadInterprete :=
      "Banca Pública, Junta de Política y Regulación Financiera y GAD"
  }

def fronteraArt43CalculoTarifario : FormalisationBoundary :=
  { unidadId := "art-43"
  , conceptoIndeterminado :=
      "Sistema tarifario eléctrico diferenciado y compensación en Tarifa de la Dignidad desde el tope máximo permitido"
  , motivoAbstencion :=
      "Los pliegos tarifarios y topes de kWh se fijan mediante estudios técnicos de la agencia reguladora eléctrica."
  , autoridadInterprete :=
      "Ministerio rector de energía y agencia de regulación del sector eléctrico"
  }

def fronteraArt45EstrategiaCultural : FormalisationBoundary :=
  { unidadId := "art-45"
  , conceptoIndeterminado :=
      "Estrategia territorializada cultural y currículo con identidad amazónica"
  , motivoAbstencion :=
      "El diseño pedagógico y cultural específico requiere concertación intercultural con pueblos y nacionalidades."
  , autoridadInterprete :=
      "Secretaría Técnica de la CTEA y Autoridad Nacional de Educación"
  }

def fronteraArt48Biodiversidad : FormalisationBoundary :=
  { unidadId := "art-48"
  , conceptoIndeterminado :=
      "Mantenimiento de funciones ecológicas y uso sustentable de la biodiversidad como recurso estratégico"
  , motivoAbstencion :=
      "Los umbrales ecológicos de conservación por ecosistema los define la Autoridad Ambiental Nacional."
  , autoridadInterprete :=
      "Autoridad Ambiental Nacional en coordinación con la Secretaría Técnica de la CTEA"
  }

def fronteraArt55CompensacionCorporativa : FormalisationBoundary :=
  { unidadId := "art-55"
  , conceptoIndeterminado :=
      "Criterios de sostenibilidad corporativa para mecanismos de compensación en conservación de bosques"
  , motivoAbstencion :=
      "Los esquemas voluntarios o regulados de compensación dependen de acuerdos y lineamientos ambientales específicos."
  , autoridadInterprete :=
      "Autoridad Ambiental Nacional y ente rector correspondiente"
  }

def fronteraArt57ReparacionIntegral : FormalisationBoundary :=
  { unidadId := "art-57"
  , conceptoIndeterminado :=
      "Alcance de la reparación integral, compensación e indemnización en común acuerdo con colectivos afectados"
  , motivoAbstencion :=
      "La valoración del daño ecológico y los términos del acuerdo con pueblos y comunidades afectadas son casuísticos."
  , autoridadInterprete :=
      "Autoridad Nacional en materia Ambiental y jurisdicción competente"
  }

def fronteraArt57_3IncentivosRSA : FormalisationBoundary :=
  { unidadId := "art-57-3"
  , conceptoIndeterminado :=
      "Incentivos corporativos de responsabilidad social y ambiental para zonas de influencia directa e indirecta"
  , motivoAbstencion :=
      "La política de incentivos y alianzas corporativas se configura caso a caso mediante proyectos."
  , autoridadInterprete :=
      "Secretaría Técnica de la CTEA"
  }

def fronteraDG8SuficienciaTratamiento : FormalisationBoundary :=
  { unidadId := "disposicion-general-octava"
  , conceptoIndeterminado :=
      "Recursos económicos necesarios y suficientes para cubrir tratamiento médico integral de enfermedades catastróficas, raras, huérfanas y ayudas técnicas"
  , motivoAbstencion :=
      "El costo médico necesario y suficiente depende del cuadro clínico individual, traslados y fase de la enfermedad."
  , autoridadInterprete :=
      "Secretaría Técnica de la CTEA y Autoridad Sanitaria Nacional"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 definiciones muertas)
-- ============================================================================

-- Art. 2: Ámbito territorial y subjetivo
def esProvinciaAmazonicaArt2 (p : ProvinciaAmazonica) : Bool :=
  match p with
  | .fueraDeCTEA => false
  | _ => true

def rigeLeyArt2 (p : ProvinciaAmazonica) (actor : TipoActorAmbitoArt2)
    (desarrollaActividadEnCTEA : Bool) : Bool :=
  let _ := actor
  esProvinciaAmazonicaArt2 p && desarrollaActividadEnCTEA

-- Art. 3: Principios operativos (especialidad, domicilio tributario, in dubio pro natura, repetición)
def prevaleceSobreNormaArt3 (n : TipoNormaContraste) : Bool :=
  match n with
  | .constitucional => false
  | .organicaEspecialCTEA => true
  | .organicaOtra => true
  | .ordinariaOInferior => true

def domicilioTributarioValidoArt3
    (cantonActividad cantonDomicilio : Nat) (fijaDomicilioEspecialFuera : Bool) : Bool :=
  !fijaDomicilioEspecialFuera && decide (cantonActividad == cantonDomicilio)

def inDubioProNaturaArt3 (opcionAFavoreceMasAmbiente : Bool) : Bool :=
  opcionAFavoreceMasAmbiente

def obligacionReparacionYRepeticionArt3
    (causoDanoOContamino estadoActuoEmergente : Bool) : Bool :=
  causoDanoOContamino && estadoActuoEmergente

-- Art. 4: Fines operativos (acciones por daño ambiental y criterios de brechas de género)
def criterioBrechasGeneroPlanificacionArt4
    (contieneObjetivosMetasIndicadoresReduccionBrechas : Bool) : Bool :=
  contieneObjetivosMetasIndicadoresReduccionBrechas

def accionLegalDanoAmbientalArt4 (danoIdentificado : Bool) : Bool :=
  danoIdentificado

-- Art. 5 y Art. 9 y Art. 10 y Art. 11: Definiciones y vinculación de planificación
def planificacionVinculanteArt5 (participativaAprobada : Bool) : Bool :=
  participativaAprobada

def esPlanificacionIntegralArt9
    (interactuanSectoresPublicoPrivadoSocial ordenaTerritorio : Bool) : Bool :=
  interactuanSectoresPublicoPrivadoSocial && ordenaTerritorio

def planificacionParroquialVinculanteArt10
    (articuladaConCantonalProvincial articularPresupuesto : Bool) : Bool :=
  articuladaConCantonalProvincial && articularPresupuesto

def instrumentosArticuladosPIAArt10
    (acogidoEnPlanNacional planesVida agendasIgualdad pdotGADs : Bool) : Bool :=
  acogidoEnPlanNacional && planesVida && agendasIgualdad && pdotGADs

def esOrganismoArticuladorArt11 (coordinaNivelesGobiernoYCiudadania : Bool) : Bool :=
  coordinaNivelesGobiernoYCiudadania

-- Art. 7 y Art. 8: Comunicaciones y transparencia
def obligacionInfraestructuraTelecomArt7
    (zonaExcluida empresaTelecomOperaEnRegion : Bool) : Bool :=
  zonaExcluida && empresaTelecomOperaEnRegion

def cumpleTransparenciaArt8
    (informesPeriodicosPublicos disponibleEnLenguaPropia sistemaInversionPublico : Bool) : Bool :=
  informesPeriodicosPublicos && disponibleEnLenguaPropia && sistemaInversionPublico

def procedeAccionCiudadanaArt8 (cumpleTransparencia : Bool) : Bool :=
  !cumpleTransparencia

-- Art. 12: Consejo de Planificación y Desarrollo Integral (13 miembros, quórum 7, período 2 años, 3 faltas)
def miembrosConsejoTotalArt12 : Nat := 13
def quorumMinimoConsejoArt12 : Nat := 7
def periodoRepresentantesAniosArt12 : Anios := ⟨2⟩
def sesionesOrdinariasMinimasMesArt12 : Nat := 1
def maxInasistenciasInjustificadasArt12 : Nat := 3

def miembroTieneVotoArt12 (_m : MiembroConsejoArt12) (esSecretarioTecnico : Bool) : Bool :=
  !esSecretarioTecnico

def hayQuorumConsejoArt12 (asistentesConVoto : Nat) : Bool :=
  decide (quorumMinimoConsejoArt12 ≤ asistentesConVoto && asistentesConVoto ≤ miembrosConsejoTotalArt12)

def sesionesMensualesSuficientesArt12 (sesionesMes : Nat) : Bool :=
  decide (sesionesOrdinariasMinimasMesArt12 ≤ sesionesMes)

def pierdeCalidadPorInasistenciasArt12 (inasistenciasInjustificadas : Nat) : Bool :=
  decide (maxInasistenciasInjustificadasArt12 ≤ inasistenciasInjustificadas)

def resuelveEmpatePresidenteArt12 (votosFavor votosContra : Nat) (votoPresidenteFavor : Bool) : Bool :=
  if votosFavor == votosContra then votoPresidenteFavor
  else decide (votosContra < votosFavor)

def conformacionRepresentantesValidaArt12
    (aniosPeriodo : Anios) (reeleccionInmediata originariosMismaProvincia : Bool)
    (paridadAlternanciaDelegaciones : Bool) : Bool :=
  decide (aniosPeriodo.valor ≤ periodoRepresentantesAniosArt12.valor) &&
  !reeleccionInmediata &&
  !originariosMismaProvincia &&
  paridadAlternanciaDelegaciones

-- Art. 13, 14, 15: Competencias Consejo y Presidencia
def competenciaConsejoArt13
    (aproboPIA priorizoProyectos nombroSecretario : Bool) : Bool :=
  aproboPIA && priorizoProyectos && nombroSecretario

def esPresidenteConsejoValidoArt14
    (delegadoPresidenteRepublica residenteAmazonico : Bool) : Bool :=
  delegadoPresidenteRepublica && residenteAmazonico

def ternaSecretarioValidaArt15 (candidatosResidenEnCTEA : Bool) (numCandidatos : Nat) : Bool :=
  candidatosResidenEnCTEA && decide (numCandidatos == 3)

def informeAnualPresidenteCumplidoArt15 (presentadoEnAnio : Bool) : Bool :=
  presentadoEnAnio

-- Art. 16, 17, 18, 19, 20: Secretaría Técnica (Puyo, requisitos Art. 16 vs Art. 18, informes)
def sedeSecretariaTecnicaArt16 : ProvinciaAmazonica := .pastaza
def minAniosProfesionArt16 : Anios := ⟨10⟩
def minAniosServicioPublicoArt16 : Anios := ⟨5⟩

def cumpleRequisitosSecretarioArt16 (p : PerfilSecretarioTecnico) : Bool :=
  p.ecuatoriano &&
  p.residenteAmazonico &&
  p.domiciliadoEnCTEA &&
  p.enGoceDerechosPoliticos &&
  (match p.titulo with
   | .cuartoNivel => true
   | _ => false) &&
  (decide (minAniosProfesionArt16.valor ≤ p.aniosProfesion.valor) ||
   decide (minAniosServicioPublicoArt16.valor ≤ p.aniosDocenciaOServicioPublicoOCoop.valor))

def proyectoElegibleSegunPIAoPDOTArt17
    (constaEnPIAOConsideradoEnPDOT calificadoPorST aprobadoPorConsejo : Bool) : Bool :=
  constaEnPIAOConsideradoEnPDOT && calificadoPorST && aprobadoPorConsejo

def evaluacionAnualPIACumplidaArt17 (evaluadoEnAnio : Bool) : Bool :=
  evaluadoEnAnio

def periodoSecretarioAniosArt18 : Anios := ⟨2⟩
def maxPeriodosSecretarioArt18 : Nat := 2

def cumpleRequisitosSecretarioArt18 (p : PerfilSecretarioTecnico) : Bool :=
  p.residenteAmazonico &&
  (match p.titulo with
   | .bachiller => false
   | .tercerNivel => true
   | .cuartoNivel => true)

def puedeSerDesignadoNuevoPeriodoArt18 (periodosPrevios : Nat) (aniosPeriodo : Anios) : Bool :=
  decide (periodosPrevios < maxPeriodosSecretarioArt18) &&
  decide (aniosPeriodo.valor ≤ periodoSecretarioAniosArt18.valor)

def plazoInformeGestionMesesArt19 : Meses := ⟨4⟩

def delegacionSecretarioValidaArt19 (porEscrito conocidaPorPresidente : Bool) : Bool :=
  porEscrito && conocidaPorPresidente

def informeCuatrimestralEnPlazoArt19 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ plazoInformeGestionMesesArt19.valor)

def periodicidadReporteMesesArt20 : Meses := ⟨3⟩

def reporteBeneficiarioEnPlazoArt20 (mesesDesdeUltimoReporte : Meses) : Bool :=
  decide (mesesDesdeUltimoReporte.valor ≤ periodicidadReporteMesesArt20.valor)

def sistemaIncluyeModuloViolenciasArt20
    (vinculadoRegistroUnicoViolencias reportaMetasBrechas : Bool) : Bool :=
  vinculadoRegistroUnicoViolencias && reportaMetasBrechas

-- Art. 21 y Art. 22
def politicaCumpleEnfoqueTransversalArt21
    (enfoqueGeneroInterseccional derechosHumanos : Bool) : Bool :=
  enfoqueGeneroInterseccional && derechosHumanos

def coordinacionRiesgosValidaArt22
    (coordinaConEnteRiesgos enMarcoSistemaNacional : Bool) : Bool :=
  coordinaConEnteRiesgos && enMarcoSistemaNacional

-- Art. 23, 24, 25, 26: Plan Integral para la Amazonía
def actividadPermitidaTransgenicosEspeciesArt23
    (usaTransgenicos introduceEspeciesAjenas : Bool) : Bool :=
  !usaTransgenicos && !introduceEspeciesAjenas

def horizontePlanAniosArt24 : Anios := ⟨5⟩
def actualizacionPlanAniosArt24 : Anios := ⟨4⟩

def regulaUsoSueloArt24 (esAreaProtegida : Bool) : Bool :=
  !esAreaProtegida

def planVigenteYActualizadoArt24 (aniosDesdeAdopcion aniosDesdeActualizacion : Anios) : Bool :=
  decide (aniosDesdeAdopcion.valor ≤ horizontePlanAniosArt24.valor) &&
  decide (aniosDesdeActualizacion.valor ≤ actualizacionPlanAniosArt24.valor)

def contieneComponentesMinimosPIAArt25 (c : ComponentesPIAArt25) : Bool :=
  c.diagnosticoIntegralBrechas &&
  c.visionLargoPlazo &&
  c.modeloGestion &&
  c.metasIndicadoresPresupuesto &&
  c.planComunicacionResultados &&
  c.sistemaSeguimiento &&
  c.sistemaEvaluacion

def insumosCompletosPIAArt26
    (observaPNDyETN consideraPDOTyPlanesVida : Bool) : Bool :=
  observaPNDyETN && consideraPDOTyPlanesVida

-- Art. 27, 28, 30, 31: Aspectos sociales
def lenguaPrincipalEducacionInterculturalArt27
    (usaLenguaNacionalidadComoPrincipal usaCastellanoRelacion : Bool) : Bool :=
  usaLenguaNacionalidadComoPrincipal && usaCastellanoRelacion

def becaRequiereDevengamientoLocalArt27
    (residenteCTEA devengaEnTerritorioProcedencia : Bool) : Bool :=
  residenteCTEA && devengaEnTerritorioProcedencia

def atencionGratuitaViolenciaMujerArt28
    (victimaViolencia incluyeExamenesMedicamentosPsicologico : Bool) : Bool :=
  victimaViolencia && incluyeExamenesMedicamentosPsicologico

def gadPuedeContratarPersonalSaludArt28
    (emergenciaSanitariaTerritorial coordinaEnteRector : Bool) : Bool :=
  emergenciaSanitariaTerritorial && coordinaEnteRector

def requiereConvenioRetornoHidricoArt30
    (fuenteUbicadaEnCTEA prestacionFueraCTEA : Bool) : Bool :=
  fuenteUbicadaEnCTEA && prestacionFueraCTEA

def organizacionDeportivaElegibleFondoComunArt31
    (personeriaJuridicaEnCTEA proyectoAprobadoFomentoDeportivo : Bool) : Bool :=
  personeriaJuridicaEnCTEA && proyectoAprobadoFomentoDeportivo

-- Art. 33, 33-1, 33-2, 33-3, 34, 35, 36, 37, 38, 39, 40: Económicos y productivos
def actividadEconomicaCompatibleArt33 (sujetaPIA : Bool) : Bool :=
  sujetaPIA

def otorgaPuntuacionAdicionalIPlusDArt33_1
    (industriaAmazonica transfiereConocimientoOTecnologia : Bool) : Bool :=
  industriaAmazonica && transfiereConocimientoOTecnologia

def aplicaIncentivoAdicionalLocalArt33_2 (asentadoEnCTEA : Bool) : Bool :=
  asentadoEnCTEA

def habilitadaContratarSectorEstrategicoArt33_3
    (estandaresDocumentados exigeAProveedores capacidadFinancieraJustificada : Bool) : Bool :=
  estandaresDocumentados && exigeAProveedores && capacidadFinancieraJustificada

def cultivoOSemillaPermitidaArt34 (esTransgenico : Bool) : Bool :=
  !esTransgenico

def proformaGadIncluyeTurismoArt35 (constaAsignacionEnProforma : Bool) : Bool :=
  constaAsignacionEnProforma

def competenciaTurismoArt36
    (esAutoridadNacionalTurismo coordinaConAutoridadAmbiental : Bool) : Bool :=
  esAutoridadNacionalTurismo && coordinaConAutoridadAmbiental

def evaluarActividadTuristicaANPArt37
    (habitantePrevioDeclaratoria introdujoEspecieExotica expulsoEspecieExotica : Bool) :
    EstadoPermisoTurismoANPArt37 :=
  if !habitantePrevioDeclaratoria then .noAplicaHabitantePrevio
  else if introdujoEspecieExotica && !expulsoEspecieExotica then .retiroPermisoOperacion
  else if introdujoEspecieExotica then .sancionPecuniariaCOA
  else .autorizado

def guiaTuristicoPrioritarioArt37 (habitanteAreaProtegida acreditado : Bool) : Bool :=
  habitanteAreaProtegida && acreditado

def elegibleFomentoArtesanalArt38
    (recursosRenovablesAncestrales certificadoParticipativo : Bool) : Bool :=
  recursosRenovablesAncestrales && certificadoParticipativo

def elegibleCreditoPreferencialArt39
    (actividadSostenibleEnCTEA tramiteSimplificado : Bool) : Bool :=
  actividadSostenibleEnCTEA && tramiteSimplificado

def proyectoEnergiaRenovableElegibleArt40
    (enCTEA coordinadoEnteElectrico : Bool) : Bool :=
  enCTEA && coordinadoEnteElectrico

-- Art. 41, 41-1, 41-2, 41-3: Régimen Especial Laboral y Provisión de Bienes y Servicios
def sujetoRegimenLaboralEspecialArt41 (realizaActividadesEnCTEA : Bool) : Bool :=
  realizaActividadesEnCTEA

def porcentajeMinimoNominaBpsArt41_1 : PuntosBase := ⟨8000⟩
def cuotaZonaDirectaBpsArt41_1 : PuntosBase := ⟨6000⟩
def cuotaProvinciaBpsArt41_1 : PuntosBase := ⟨2000⟩
def cuotaRegionalBpsArt41_1 : PuntosBase := ⟨2000⟩

def cumpleCuotaNominaArt41_1
    (residentesPermanentesTotal totalNominaIncluyendoTeletrabajo : Nat)
    (faltaManoObraCalificadaJustificada : Bool) : Bool :=
  if faltaManoObraCalificadaJustificada then true
  else
    0 < totalNominaIncluyendoTeletrabajo &&
    decide (totalNominaIncluyendoTeletrabajo * porcentajeMinimoNominaBpsArt41_1.valor ≤
            residentesPermanentesTotal * 10000)

def cumpleDistribucionSubcuotasArt41_1
    (enZonaDirecta enProvincia enRestoCTEA totalCuota80 : Nat) : Bool :=
  0 < totalCuota80 &&
  decide (totalCuota80 * cuotaZonaDirectaBpsArt41_1.valor ≤ enZonaDirecta * 10000) &&
  decide (totalCuota80 * cuotaProvinciaBpsArt41_1.valor ≤ enProvincia * 10000) &&
  decide (totalCuota80 * cuotaRegionalBpsArt41_1.valor ≤ enRestoCTEA * 10000) &&
  decide (totalCuota80 ≤ enZonaDirecta + enProvincia + enRestoCTEA)

-- Escala de multas a personas jurídicas compartida por Art. 41-1 y Art. 41-3
def multaPersonaJuridicaTablaSBU (ingresosAnuales : DolaresUSD) : SBU :=
  if ingresosAnuales.valor ≤ 200000 then ⟨2⟩
  else if ingresosAnuales.valor ≤ 400000 then ⟨4⟩
  else if ingresosAnuales.valor ≤ 600000 then ⟨8⟩
  else if ingresosAnuales.valor ≤ 800000 then ⟨16⟩
  else if ingresosAnuales.valor ≤ 1000000 then ⟨32⟩
  else if ingresosAnuales.valor ≤ 10000000 then ⟨64⟩
  else if ingresosAnuales.valor ≤ 100000000 then ⟨128⟩
  else ⟨256⟩

def multaPersonaNaturalSBUArt41_1 (ingresosAnuales : DolaresUSD) : SBU :=
  if ingresosAnuales.valor ≤ 200000 then ⟨1⟩
  else if ingresosAnuales.valor ≤ 400000 then ⟨3⟩
  else ⟨6⟩

def aplicarReincidenciaSBU (base : SBU) (reincidente : Bool) : SBU :=
  if reincidente then ⟨2 * base.cantidad⟩ else base

def sancionIncumplimientoArt41_1
    (empleador : TipoEmpleador) (ingresosAnuales : DolaresUSD)
    (cumpleCuota reincidente : Bool) : RegimenSancionLaboral :=
  if cumpleCuota then .sinInfraccion
  else
    match empleador with
    | .institucionPublicaLOSEP => .destitucionMaximaAutoridad
    | .empresaPublica => .destitucionMaximaAutoridad
    | .entidadPrivadaPersonaNatural =>
        .multaSBU (aplicarReincidenciaSBU (multaPersonaNaturalSBUArt41_1 ingresosAnuales) reincidente)
    | .entidadPrivadaPersonaJuridica =>
        .multaSBU (aplicarReincidenciaSBU (multaPersonaJuridicaTablaSBU ingresosAnuales) reincidente)
    | .empresaMixtaOComunitaria =>
        .multaSBU (aplicarReincidenciaSBU (multaPersonaJuridicaTablaSBU ingresosAnuales) reincidente)

def umbralTrabajadoresArt41_2 : Nat := 25
def cuotaPueblosNacionalidadesBpsArt41_2 : PuntosBase := ⟨1000⟩

def sujetoCuotaPueblosArt41_2 (totalTrabajadores : Nat) : Bool :=
  decide (umbralTrabajadoresArt41_2 < totalTrabajadores)

def cumpleCuotaPueblosArt41_2
    (servidoresPueblosNacionalidades totalTrabajadores : Nat) : Bool :=
  if !sujetoCuotaPueblosArt41_2 totalTrabajadores then true
  else
    decide (totalTrabajadores * cuotaPueblosNacionalidadesBpsArt41_2.valor ≤
            servidoresPueblosNacionalidades * 10000)

def porcentajeMinimoContratacionBpsArt41_3 : PuntosBase := ⟨8000⟩
def multaNaturalTramoAltoLiteralCentavosArt41_3 : CentavosUSD := ⟨600⟩

def cumpleCuotaContratacionArt41_3
    (serviciosOManoObraLocal totalServiciosOManoObra : Nat)
    (giroExclusivo prelacionRespetada : Bool) : Bool :=
  0 < totalServiciosOManoObra &&
  giroExclusivo &&
  prelacionRespetada &&
  decide (totalServiciosOManoObra * porcentajeMinimoContratacionBpsArt41_3.valor ≤
          serviciosOManoObraLocal * 10000)

-- Preserva literalmente el texto positivo de Art. 41-3: "De 400.001 USD en adelante, 6 USD."
def multaPersonaNaturalCentavosArt41_3
    (ingresosAnuales : DolaresUSD) (sbuEnCentavos : CentavosUSD) (reincidente : Bool) : CentavosUSD :=
  let base :=
    if ingresosAnuales.valor ≤ 200000 then sbuEnCentavos.valor
    else if ingresosAnuales.valor ≤ 400000 then 3 * sbuEnCentavos.valor
    else multaNaturalTramoAltoLiteralCentavosArt41_3.valor
  ⟨if reincidente then 2 * base else base⟩

def sancionIncumplimientoArt41_3
    (empleador : TipoEmpleador) (ingresosAnuales : DolaresUSD)
    (sbuEnCentavos : CentavosUSD) (cumpleContratacion reincidente : Bool) : RegimenSancionLaboral :=
  if cumpleContratacion then .sinInfraccion
  else
    match empleador with
    | .institucionPublicaLOSEP => .destitucionMaximaAutoridad
    | .empresaPublica => .destitucionMaximaAutoridad
    | .entidadPrivadaPersonaNatural =>
        .multaCentavos (multaPersonaNaturalCentavosArt41_3 ingresosAnuales sbuEnCentavos reincidente)
    | .entidadPrivadaPersonaJuridica =>
        .multaSBU (aplicarReincidenciaSBU (multaPersonaJuridicaTablaSBU ingresosAnuales) reincidente)
    | .empresaMixtaOComunitaria =>
        .multaSBU (aplicarReincidenciaSBU (multaPersonaJuridicaTablaSBU ingresosAnuales) reincidente)

-- Art. 42, 43, 44, 45, 46, 47: Crédito, energía, transporte y cultura
def cofinanciamientoCreditoValidoArt42
    (convenioBancaPublicaYConsejo parametrosArt63 : Bool) : Bool :=
  convenioBancaPublicaYConsejo && parametrosArt63

def aplicaTarifaDignidadDiferenciadaArt43
    (hogarEnCTEA grupoAtencionPrioritaria : Bool) : Bool :=
  hogarEnCTEA || grupoAtencionPrioritaria

def ordenPrelacionTransporteArt44 (nivel : NivelPrelacionTerritorial) : Nat :=
  match nivel with
  | .parroquialOInfluenciaDirecta => 1
  | .cantonal => 2
  | .provincial => 3
  | .regionalCTEA => 4
  | .fueraDeCTEA => 5

def prelacionTransporteValidaArt44 (elegido alternativoDisponible : NivelPrelacionTerritorial) : Bool :=
  decide (ordenPrelacionTransporteArt44 elegido ≤ ordenPrelacionTransporteArt44 alternativoDisponible)

def elegibleIncentivoMovilidadComunitariaArt44 (aereoOFluvialComunitarioEnCTEA : Bool) : Bool :=
  aereoOFluvialComunitarioEnCTEA

def proyectoFondoComunConCulturaArt45 (incluyeEstrategiaIdentidadCultural : Bool) : Bool :=
  incluyeEstrategiaIdentidadCultural

def proyectoAprobadoConComponenteCulturalArt46
    (financiadoFondoComun incluyeComponenteCultural : Bool) : Bool :=
  !financiadoFondoComun || incluyeComponenteCultural

def planVidaValidoArt47
    (construidoPorEquiposComunitariosYTecnicos plasmaCosmovision : Bool) : Bool :=
  construidoPorEquiposComunitariosYTecnicos && plasmaCosmovision

-- Art. 48 a 57-3: Aspectos ambientales
def actividadSujetaNormativaAmbientalArt48
    (cumplePrincipiosLey cumpleNormativaAutoridadAmbiental : Bool) : Bool :=
  cumplePrincipiosLey && cumpleNormativaAutoridadAmbiental

def proyectoConservacionElegibleFondosArt49
    (enAreaProtegidaOAmortiguamientoOCuenca temaConservacionRestauracionBio : Bool) : Bool :=
  enAreaProtegidaOAmortiguamientoOCuenca && temaConservacionRestauracionBio

def gadDebePresupuestarReparacionArt50
    (danoEnJurisdiccion imputableAPersonaNaturalOJuridica : Bool) : Bool :=
  danoEnJurisdiccion && !imputableAPersonaNaturalOJuridica

def prioridadConservacionEspecieArt51 (amenazadaOEndemica : Bool) : Nat :=
  if amenazadaOEndemica then 1 else 2

def otIncluyeZonificacionForestalArt52 (contemplaInstrumentosZonificacion : Bool) : Bool :=
  contemplaInstrumentosZonificacion

def actividadAmbientalPermitidaArt53Y57_2 (act : TipoActividadAmbiental) : Bool :=
  match act with
  | .aprovechamientoForestalAutorizado => true
  | .otraActividadCompatible => true
  | .conversionSueloAgropecuarioPatrimonioForestal => false
  | .conversionSueloAgropecuarioEcosistemaFragil => false
  | .disposicionDesechosPeligrososRiesgoGrave => false
  | .combustionGasMecherosAireLibre => false
  | .cultivoTransgenicoOIntroduccionEspecieExotica => false

def pdotIncluyeCambioClimaticoArt54 (criteriosAdaptacionMitigacion : Bool) : Bool :=
  criteriosAdaptacionMitigacion

def prioridadCambioClimaticoArt55 (grupoRiesgoOPobrezaOAtencionPrioritaria : Bool) : Bool :=
  grupoRiesgoOPobrezaOAtencionPrioritaria

def secretariaDebeDenunciarContaminacionExternaArt56
    (contaminacionHidrica provieneFueraCTEA : Bool) : Bool :=
  contaminacionHidrica && provieneFueraCTEA

def obligadoRepararEcosistemaArt57 (afectoEquilibrioEcologico : Bool) : Bool :=
  afectoEquilibrioEcologico

def valorJuridicoInformeComunitarioArt57_1
    (esVinculante consideracionObligatoriaPorAutoridad : Bool) : Bool :=
  !esVinculante && consideracionObligatoriaPorAutoridad

def procedeDestitucionPorOmisionArt57_2
    (autoridadOServidorNoImpidioDesechosPeligrosos : Bool) : Bool :=
  autoridadOServidorNoImpidioDesechosPeligrosos

def aplicaPoliticaRSACorporativaArt57_3 (petroleraMineraOMaderera : Bool) : Bool :=
  petroleraMineraOMaderera

-- Art. 58, 59, 60, 60-1, 61, 62: Fondo para el Desarrollo Sostenible Amazónico (FDSA)
def fondosLegalesArt58 (f : FondoAmazonicoArt58) : Bool :=
  match f with
  | .fondoDesarrolloSostenibleAmazonico => true
  | .fondoComunCTEA => true

def tasaBarrilFDSABpsArt59 : PuntosBase := ⟨400⟩
def pisoBarrilCentavosArt59 : CentavosUSD := ⟨200⟩

def aportePorBarrilCentavosArt59 (precioBarrilCentavos : CentavosUSD) : CentavosUSD :=
  ⟨max (aplicarPuntosBase precioBarrilCentavos.valor tasaBarrilFDSABpsArt59)
       pisoBarrilCentavosArt59.valor⟩

def aporteMensualFDSACentavosArt59
    (barrilesFiscalizadosNetos : Nat) (precioBarrilCentavos : CentavosUSD) : CentavosUSD :=
  ⟨barrilesFiscalizadosNetos * (aportePorBarrilCentavosArt59 precioBarrilCentavos).valor⟩

def diaLimiteTransferenciaBCEArt60 : Dias := ⟨10⟩
def aniosTransicionUniversidadesArt60 : Anios := ⟨5⟩

def transferenciaEnPlazoArt60 (diaDelMes : Dias) : Bool :=
  decide (1 ≤ diaDelMes.valor && diaDelMes.valor ≤ diaLimiteTransferenciaBCEArt60.valor)

def porcentajeBeneficiarioFDSABpsArt60
    (b : BeneficiarioFDSA) (anioVigencia : Anios) : PuntosBase :=
  let enTransicion := decide (anioVigencia.valor ≤ aniosTransicionUniversidadesArt60.valor)
  match b with
  | .gadProvinciales => if enTransicion then ⟨2600⟩ else ⟨2800⟩
  | .gadMunicipales => if enTransicion then ⟨5500⟩ else ⟨5800⟩
  | .gadParroquialesRurales => if enTransicion then ⟨1000⟩ else ⟨1300⟩
  | .secretariaTecnicaCTEA => ⟨100⟩
  | .creacionUniversidadesPublicas => if enTransicion then ⟨300⟩ else ⟨0⟩
  | .fortalecimientoIKIAM_UEA_ESPOCH => if enTransicion then ⟨500⟩ else ⟨0⟩

def asignacionBeneficiarioFDSACentavosArt60
    (fondoTotal : CentavosUSD) (b : BeneficiarioFDSA) (anioVigencia : Anios) : CentavosUSD :=
  ⟨aplicarPuntosBase fondoTotal.valor (porcentajeBeneficiarioFDSABpsArt60 b anioVigencia)⟩

def numProyectosCreacionUniversidadesArt60 : Nat := 4
def numCuentasFortalecimientoUnivArt60 : Nat := 6

def asignacionPorSubcuentaLitEArt60 (fondoTotal : CentavosUSD) (anioVigencia : Anios) : CentavosUSD :=
  let bps := porcentajeBeneficiarioFDSABpsArt60 .creacionUniversidadesPublicas anioVigencia
  ⟨aplicarPuntosBaseProrrateo fondoTotal.valor bps 1 numProyectosCreacionUniversidadesArt60⟩

def asignacionPorCuentaLitFArt60 (fondoTotal : CentavosUSD) (anioVigencia : Anios) : CentavosUSD :=
  let bps := porcentajeBeneficiarioFDSABpsArt60 .fortalecimientoIKIAM_UEA_ESPOCH anioVigencia
  ⟨aplicarPuntosBaseProrrateo fondoTotal.valor bps 1 numCuentasFortalecimientoUnivArt60⟩

def minimoViolenciaGeneroFDSABpsArt60_1 : PuntosBase := ⟨500⟩

def cumpleCuotaGeneroFDSAArt60_1
    (inversionGeneroCentavos montoFDSARecibido : CentavosUSD) : Bool :=
  0 < montoFDSARecibido.valor &&
  decide (montoFDSARecibido.valor * minimoViolenciaGeneroFDSABpsArt60_1.valor ≤
          inversionGeneroCentavos.valor * 10000)

def montoMinimoGeneroFDSAArt60_1 (montoFDSARecibido : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase montoFDSARecibido.valor minimoViolenciaGeneroFDSABpsArt60_1⟩

def cuotaIgualitariaFDSABpsArt61 : PuntosBase := ⟨4000⟩
def cuotaPoblacionalFDSABpsArt61 : PuntosBase := ⟨6000⟩

def asignacionGADFDSAArt61
    (montoNivelGAD : CentavosUSD) (numGadsNivel poblacionGAD poblacionTotalNivel : Nat) :
    CentavosUSD :=
  let parteIgual :=
    aplicarPuntosBaseProrrateo montoNivelGAD.valor cuotaIgualitariaFDSABpsArt61 1 numGadsNivel
  let partePob :=
    aplicarPuntosBaseProrrateo montoNivelGAD.valor cuotaPoblacionalFDSABpsArt61
      poblacionGAD poblacionTotalNivel
  ⟨parteIgual + partePob⟩

def topeGastoCorrienteSecretariaBpsArt62 : PuntosBase := ⟨5000⟩

def destinoGastoGADValidoArt62 (_nivel : NivelGAD) (gasto : TipoGastoFDSA) : Bool :=
  match gasto with
  | .inversionObraProyecto => true
  | .gastoCorrienteRemuneracionesViaticos => false
  | .inversionAsistenciaYMonitoreoProyectos => true

def gastoCorrienteSecretariaValidoArt62
    (gastoCorrienteST monto1PorCientoST : CentavosUSD)
    (autorizadoConsejoYSNP : Bool) : Bool :=
  if autorizadoConsejoYSNP then decide (gastoCorrienteST.valor ≤ monto1PorCientoST.valor)
  else
    0 < monto1PorCientoST.valor &&
    decide (gastoCorrienteST.valor * 10000 ≤
            monto1PorCientoST.valor * topeGastoCorrienteSecretariaBpsArt62.valor)

-- Art. 63, 64, 65, 65-1, 66, 67, 68: Fondo Común, tributación cantonal y control social
def tasaFuenteFondoComunBpsArt63 (f : FuenteFondoComunArt63) : PuntosBase :=
  match f with
  | .regaliasMineras => ⟨6000⟩
  | .ventaMineraPrestacionServicios => ⟨300⟩
  | .utilidadesMinerasRegimenGeneral => ⟨1200⟩
  | .utilidadesMinerasPequenaMineria => ⟨500⟩
  | .superavitElectricoPublico => ⟨3000⟩
  | .utilidadesExcedentesElectricosPrivadoMixto => ⟨1200⟩
  | .utilidadesHidrocarburosPrivadas => ⟨1200⟩
  | .superavitPetroecuadorEP => ⟨1200⟩
  | .excedentesSectorEstrategicoPublico => ⟨1200⟩

def aporteFondoComunCentavosArt63
    (baseCalculoCentavos : CentavosUSD) (f : FuenteFondoComunArt63) : CentavosUSD :=
  ⟨aplicarPuntosBase baseCalculoCentavos.valor (tasaFuenteFondoComunBpsArt63 f)⟩

def periodicidadLiquidacionTrimestralArt63 : Meses := ⟨3⟩

def liquidacionSectorEstrategicoEnPlazoArt63 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodicidadLiquidacionTrimestralArt63.valor)

def proyectoFondoComunAprobadoArt64
    (entidadHabilitada priorizadoST aprobadoConsejo auditadoAnualmente : Bool) : Bool :=
  entidadHabilitada && priorizadoST && aprobadoConsejo && auditadoAnualmente

def cuotaInfluenciaDirectaBpsArt65 : PuntosBase := ⟨6000⟩
def cuotaIncidenciaRegionalBpsArt65 : PuntosBase := ⟨4000⟩
def lineaInfluenciaSocialBpsArt65 : PuntosBase := ⟨4500⟩
def lineaInfluenciaAmbientalBpsArt65 : PuntosBase := ⟨1500⟩
def lineaInfluenciaEconomicaBpsArt65 : PuntosBase := ⟨4000⟩
def lineaRegionalSocialBpsArt65 : PuntosBase := ⟨5000⟩
def lineaRegionalEconomicaBpsArt65 : PuntosBase := ⟨3000⟩
def lineaRegionalDerechosGeneroBpsArt65 : PuntosBase := ⟨2000⟩
def pisoPlanesVidaBpsArt65 : PuntosBase := ⟨1000⟩
def pisoMujeresBpsArt65 : PuntosBase := ⟨500⟩

def distribuirFondoComunArt65 (montoTotal : CentavosUSD) : DesgloseFondoComunArt65 :=
  { influenciaSocial :=
      ⟨aplicarPuntosBaseProrrateo montoTotal.valor cuotaInfluenciaDirectaBpsArt65
         lineaInfluenciaSocialBpsArt65.valor 10000⟩
  , influenciaAmbiental :=
      ⟨aplicarPuntosBaseProrrateo montoTotal.valor cuotaInfluenciaDirectaBpsArt65
         lineaInfluenciaAmbientalBpsArt65.valor 10000⟩
  , influenciaEconomicoProductivo :=
      ⟨aplicarPuntosBaseProrrateo montoTotal.valor cuotaInfluenciaDirectaBpsArt65
         lineaInfluenciaEconomicaBpsArt65.valor 10000⟩
  , regionalSocial :=
      ⟨aplicarPuntosBaseProrrateo montoTotal.valor cuotaIncidenciaRegionalBpsArt65
         lineaRegionalSocialBpsArt65.valor 10000⟩
  , regionalEconomicoProductivo :=
      ⟨aplicarPuntosBaseProrrateo montoTotal.valor cuotaIncidenciaRegionalBpsArt65
         lineaRegionalEconomicaBpsArt65.valor 10000⟩
  , regionalDerechosGenero :=
      ⟨aplicarPuntosBaseProrrateo montoTotal.valor cuotaIncidenciaRegionalBpsArt65
         lineaRegionalDerechosGeneroBpsArt65.valor 10000⟩
  }

def cumplePisosTransversalesFCArt65
    (inversionPlanesVida inversionMujeres montoTotalFC : CentavosUSD) : Bool :=
  0 < montoTotalFC.valor &&
  decide (montoTotalFC.valor * pisoPlanesVidaBpsArt65.valor ≤ inversionPlanesVida.valor * 10000) &&
  decide (montoTotalFC.valor * pisoMujeresBpsArt65.valor ≤ inversionMujeres.valor * 10000)

def oscHabilitadaEjecutarFCArt65_1
    (legalmenteReconocida proyectoAprobado convenioSuscrito sujetaControlPublico : Bool) : Bool :=
  legalmenteReconocida && proyectoAprobado && convenioSuscrito && sujetaControlPublico

-- 1.5 por mil = 15 puntos base (15 / 10000)
def tasaActivosTotalesBpsArt66 : PuntosBase := ⟨15⟩

def impuestoActivosTotalesCentavosArt66 (activosTotales : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase activosTotales.valor tasaActivosTotalesBpsArt66⟩

def tributacionProporcionalCantonArt66
    (impuestoTotal : CentavosUSD) (actividadCanton actividadTotal : Nat) : CentavosUSD :=
  if actividadTotal == 0 then ⟨0⟩
  else ⟨(impuestoTotal.valor * actividadCanton) / actividadTotal⟩

def requierePresupuestoParticipativoFDSAArt67
    (asignadoMediantePresupuestoParticipativo : Bool) : Bool :=
  asignadoMediantePresupuestoParticipativo

def duracionVeeduriaAniosArt68 : Anios := ⟨1⟩

def veeduriaValidaArt68
    (duracion : Anios) (reelecto presentoInformeFinal : Bool) : Bool :=
  decide (duracion.valor ≤ duracionVeeduriaAniosArt68.valor) &&
  !reelecto &&
  presentoInformeFinal

-- Disposiciones Generales (DG1 a DG10 y DG9-innum-1)
def esParroquiaExternaBeneficiariaDG1 (p : ParroquiaExternaDG1) : Bool :=
  match p with
  | .otraParroquia => false
  | _ => true

def montoParroquiaExternaDG1 (p : ParroquiaExternaDG1) (liquidacion2017 : CentavosUSD) : CentavosUSD :=
  if esParroquiaExternaBeneficiariaDG1 p then liquidacion2017 else ⟨0⟩

def resolverConflictoAmbientalDG2
    (esMateriaAmbiental favLeyMasNaturaleza : Bool) : Bool :=
  esMateriaAmbiental && favLeyMasNaturaleza

def minAniosResidenciaDG3 : Anios := ⟨6⟩
def minProcesosElectoralesDG3 : Nat := 3

def esResidenteAmazonicoDG3 (p : PerfilResidenciaDG3) : Bool :=
  p.pertenecePuebloONacionalidadAmazonica ||
  p.nacidoEnCTEA ||
  decide (minAniosResidenciaDG3.valor ≤ p.aniosResidenciaCTEA.valor) ||
  decide (minProcesosElectoralesDG3 ≤ p.procesosElectoralesEmpadronadoCTEA) ||
  (p.esJuventudEstudiantilSinPadron && p.certificadoEstudiosEnCTEA)

def aplicaAccionAfirmativaConcursoDG4 (concursoPublico enCTEA esResidenteAmazonico : Bool) : Bool :=
  concursoPublico && enCTEA && esResidenteAmazonico

def porcentajeMinimoContratacionDG5 : PuntosBase := ⟨8000⟩

def cumpleContratacionLocalDG5
    (serviciosOManoObraJurisdiccion totalContratado : Nat) (constaEnTDRYContrato : Bool) : Bool :=
  0 < totalContratado &&
  constaEnTDRYContrato &&
  decide (totalContratado * porcentajeMinimoContratacionDG5.valor ≤
          serviciosOManoObraJurisdiccion * 10000)

def mesDiaCTEADG7 : Nat := 2
def diaMesCTEADG7 : Nat := 12

def esDiaFeriadoAmazonicoDG7 (f : FechaCalendario) (p : ProvinciaAmazonica) : Bool :=
  esProvinciaAmazonicaArt2 p &&
  decide (f.mes == mesDiaCTEADG7 && f.dia == diaMesCTEADG7)

def reglamentoNoRegresivoDG8
    (disminuyeAlcanceOBeneficiosPaciente : Bool) : Bool :=
  !disminuyeAlcanceOBeneficiosPaciente

def numProvinciasRotacionDG9 : Nat := 6

def cumbreAnualValidaDG9 (provinciasCubiertasEnCiclo : Nat) (rendicionAnualRealizada : Bool) : Bool :=
  rendicionAnualRealizada && decide (provinciasCubiertasEnCiclo == numProvinciasRotacionDG9)

def mesesReporteAreasInfluenciaDG10 : List Nat := [3, 6, 9, 12]

def esMesReporteAreasInfluenciaDG10 (mes : Nat) : Bool :=
  mesesReporteAreasInfluenciaDG10.contains mes

-- Disposiciones Transitorias (DT1 a DT20)
def cumplePlazoDias (plazo : Dias) (transcurridos : Dias) : Bool :=
  decide (transcurridos.valor ≤ plazo.valor)

def plazoDT1 : Dias := ⟨30⟩
def plazoDT2 : Dias := ⟨120⟩
def plazoInicioEstudioDT3 : Dias := ⟨60⟩
def plazoMaxEstudioDT3 : Dias := ⟨90⟩
def plazoDT4 : Dias := ⟨90⟩
def plazoDT5 : Dias := ⟨45⟩
def plazoDT6 : Dias := ⟨90⟩
def plazoDT7 : Dias := ⟨90⟩
def plazoDT8 : Dias := ⟨120⟩
def plazoDT9 : Dias := ⟨180⟩
def plazoMetodosAbreviadosDT10 : Dias := ⟨60⟩
def plazoPlanInversionesDT10 : Dias := ⟨90⟩
def plazoCreacionUniversidadesMesesDT10 : Meses := ⟨18⟩
def plazoDT11 : Dias := ⟨90⟩
def plazoDT12 : Dias := ⟨180⟩
def plazoDT13 : Dias := ⟨90⟩
def plazoCambioDomicilioDT14 : Dias := ⟨90⟩
def plazoDT15 : Dias := ⟨60⟩
def plazoDT16 : Dias := ⟨30⟩
def plazoDT17 : Dias := ⟨60⟩
def plazoDT18 : Dias := ⟨30⟩
def plazoInformeDT19 : Dias := ⟨30⟩
def plazoPlanPagosDT19 : Dias := ⟨90⟩
def miembrosComisionUnivDT20 : Nat := 6

def enPlazoDT1 (d : Dias) : Bool := cumplePlazoDias plazoDT1 d
def enPlazoDT2 (d : Dias) : Bool := cumplePlazoDias plazoDT2 d

def enPlazoEstudioDT3 (diasInicio duracionEstudio : Dias) : Bool :=
  cumplePlazoDias plazoInicioEstudioDT3 diasInicio &&
  cumplePlazoDias plazoMaxEstudioDT3 duracionEstudio

def enPlazoDT4 (d : Dias) : Bool := cumplePlazoDias plazoDT4 d
def enPlazoDT5 (d : Dias) : Bool := cumplePlazoDias plazoDT5 d
def enPlazoDT6 (d : Dias) : Bool := cumplePlazoDias plazoDT6 d
def enPlazoDT7 (d : Dias) : Bool := cumplePlazoDias plazoDT7 d
def enPlazoDT8 (d : Dias) : Bool := cumplePlazoDias plazoDT8 d
def enPlazoDT9 (d : Dias) : Bool := cumplePlazoDias plazoDT9 d

def cumplePlazosCreacionUnivDT10
    (diasMetodosAbreviados diasPlanInversiones : Dias) (mesesCreacion : Meses) : Bool :=
  cumplePlazoDias plazoMetodosAbreviadosDT10 diasMetodosAbreviados &&
  cumplePlazoDias plazoPlanInversionesDT10 diasPlanInversiones &&
  decide (mesesCreacion.valor ≤ plazoCreacionUniversidadesMesesDT10.valor)

def enPlazoDT11 (d : Dias) : Bool := cumplePlazoDias plazoDT11 d
def enPlazoDT12 (d : Dias) : Bool := cumplePlazoDias plazoDT12 d
def enPlazoDT13 (d : Dias) : Bool := cumplePlazoDias plazoDT13 d

def cumpleDomicilioYDeclaracionDT14
    (diasCambioDomicilio : Dias) (declaraEnCantonExplotacion : Bool) : Bool :=
  cumplePlazoDias plazoCambioDomicilioDT14 diasCambioDomicilio && declaraEnCantonExplotacion

def enPlazoDT15 (d : Dias) : Bool := cumplePlazoDias plazoDT15 d
def enPlazoDT16 (d : Dias) : Bool := cumplePlazoDias plazoDT16 d
def enPlazoDT17 (d : Dias) : Bool := cumplePlazoDias plazoDT17 d
def enPlazoDT18 (d : Dias) : Bool := cumplePlazoDias plazoDT18 d

def enPlazoDT19 (diasInforme diasPlanPagos : Dias) : Bool :=
  cumplePlazoDias plazoInformeDT19 diasInforme &&
  cumplePlazoDias plazoPlanPagosDT19 diasPlanPagos

def comisionUnivValidaDT20 (numMiembros : Nat) (presideDelegadoAsamblea : Bool) : Bool :=
  presideDelegadoAsamblea && decide (numMiembros == miembrosComisionUnivDT20)

-- Disposiciones Reformatorias (DR1 a DR8), Derogatoria (DP1) y Final (DF1)
def consejoIntegraSNP_DR1 (integradoAlSNP : Bool) : Bool := integradoAlSNP

def umbralIncrementoCapitalBpsDR2 : PuntosBase := ⟨3000⟩

def aplicaEstimuloCOOTADDR2
    (enCTEA mantieneActividadesContempladas : Bool) (incrementoCapitalBps : PuntosBase) : Bool :=
  enCTEA &&
  (mantieneActividadesContempladas ||
   decide (umbralIncrementoCapitalBpsDR2.valor < incrementoCapitalBps.valor))

def cambioDomicilioHidrocarburosPermitidoDR3
    (_contrato : TipoContratoHidrocarburosDR3) (autorizacionExpresaRegulador : Bool) : Bool :=
  autorizacionExpresaRegulador

def porcentajeVentaMineraBpsDR4 : PuntosBase := ⟨300⟩
def porcentajeUtilidadMineraMayorBpsDR5 : PuntosBase := ⟨1200⟩
def porcentajeUtilidadMineraMenorBpsDR5 : PuntosBase := ⟨500⟩
def porcentajeRegaliasMinerasBpsDR6 : PuntosBase := ⟨6000⟩
def porcentajeSuperavitElectricoBpsDR7 : PuntosBase := ⟨3000⟩
def porcentajeUtilidadElectricaBpsDR7 : PuntosBase := ⟨1200⟩
def porcentajeUtilidadHidroBpsDR8 : PuntosBase := ⟨1200⟩

def calculoAporteDR4 (ventaMineralesCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase ventaMineralesCentavos.valor porcentajeVentaMineraBpsDR4⟩

def calculoAporteDR5 (utilidadGeneral utilidadPequena : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase utilidadGeneral.valor porcentajeUtilidadMineraMayorBpsDR5 +
   aplicarPuntosBase utilidadPequena.valor porcentajeUtilidadMineraMenorBpsDR5⟩

def calculoAporteDR6 (regaliasMinerales : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase regaliasMinerales.valor porcentajeRegaliasMinerasBpsDR6⟩

def calculoAporteDR7 (superavitPublico utilidadPrivadaMixta : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase superavitPublico.valor porcentajeSuperavitElectricoBpsDR7 +
   aplicarPuntosBase utilidadPrivadaMixta.valor porcentajeUtilidadElectricaBpsDR7⟩

def calculoAporteDR8 (utilidadesHidrocarburos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase utilidadesHidrocarburos.valor porcentajeUtilidadHidroBpsDR8⟩

def normaDerogadaDP1 (esLeyFondoEcodesarrolloOContraria : Bool) : Bool :=
  esLeyFondoEcodesarrolloOContraria

def leyVigenteDesdeRO_DF1 (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 120/120 unidades
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: regular la planificación y gestión para el desarrollo integral y ordenamiento territorial de la CTEA."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito territorial (6 provincias amazónicas y las que se crearen) y subjetivo en la CTEA."
    , funcionesAsociadas := ["ProvinciaAmazonica", "esProvinciaAmazonicaArt2", "rigeLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Principios de especialidad, domicilio tributario cantonal, in dubio pro natura, reparación y repetición, con frontera abierta axiológica."
    , funcionesAsociadas := ["prevaleceSobreNormaArt3", "domicilioTributarioValidoArt3", "inDubioProNaturaArt3", "obligacionReparacionYRepeticionArt3", "fronteraArt3PrincipiosAbiertos"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Fines de la Ley incluyendo brechas de género e impulso legal ante daños ambientales."
    , funcionesAsociadas := ["criterioBrechasGeneroPlanificacionArt4", "accionLegalDanoAmbientalArt4", "fronteraArt4Fines"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Constitución de la Circunscripción Territorial Especial Amazónica y carácter participativo del PIA."
    , funcionesAsociadas := ["planificacionVinculanteArt5"] }
  , { unidadId := "art-6"
    , categoria := .estandar_abierto
        { unidadId := "art-6"
        , conceptoIndeterminado := "Intervención estatal oportuna, pertinente, preferente y diferenciada según interculturalidad"
        , motivoAbstencion := "Estándar cualitativo de pertinencia e intervención diferenciada sin criterio numérico cerrado."
        , autoridadInterprete := "Consejo de Planificación y Desarrollo Integral de la CTEA y Gobierno Central" }
    , resumen := "Reconocimiento territorial especial para intervención estatal oportuna, pertinente, preferente y diferenciada."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Derecho a la comunicación e internet gratuito y deber compartido de infraestructura telecom en zonas excluidas."
    , funcionesAsociadas := ["obligacionInfraestructuraTelecomArt7", "fronteraArt7AccesoComunicaciones"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Transparencia, acceso a la información en lengua propia y derecho ciudadano a accionar ante incumplimiento."
    , funcionesAsociadas := ["cumpleTransparenciaArt8", "procedeAccionCiudadanaArt8"] }
  , { unidadId := "art-9"
    , categoria := .definicion
    , resumen := "Definición de la planificación integral para la CTEA como conjunto de procesos participativos."
    , funcionesAsociadas := ["esPlanificacionIntegralArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Integración al SNDPP y planificación parroquial como unidad básica vinculante."
    , funcionesAsociadas := ["planificacionParroquialVinculanteArt10", "instrumentosArticuladosPIAArt10"] }
  , { unidadId := "art-11"
    , categoria := .definicion
    , resumen := "Creación del Consejo de Planificación y Desarrollo Integral como organismo articulador."
    , funcionesAsociadas := ["esOrganismoArticuladorArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Conformación (13 miembros), quórum (7), período (2 años sin reelección), sesión mensual, voto dirimente y pérdida por 3 inasistencias."
    , funcionesAsociadas := ["MiembroConsejoArt12", "hayQuorumConsejoArt12", "sesionesMensualesSuficientesArt12", "pierdeCalidadPorInasistenciasArt12", "resuelveEmpatePresidenteArt12", "conformacionRepresentantesValidaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Atribuciones y obligaciones del Consejo de Planificación y Desarrollo de la CTEA."
    , funcionesAsociadas := ["competenciaConsejoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Presidencia del Consejo ejercida por delegado del Presidente de la República con residencia amazónica."
    , funcionesAsociadas := ["esPresidenteConsejoValidoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Presidente del Consejo: terna de 3 residentes, convocatoria e informe anual."
    , funcionesAsociadas := ["ternaSecretarioValidaArt15", "informeAnualPresidenteCumplidoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Secretaría Técnica con sede en Puyo (Pastaza) y requisitos de cuarto nivel y 10/5 años para Secretario Técnico."
    , funcionesAsociadas := ["sedeSecretariaTecnicaArt16", "cumpleRequisitosSecretarioArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la Secretaría Técnica: calificación de proyectos, evaluación anual del PIA y monitoreo de PDOT."
    , funcionesAsociadas := ["proyectoElegibleSegunPIAoPDOTArt17", "evaluacionAnualPIACumplidaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Secretario Técnico de libre nombramiento y remoción, 2 años renovables por 1 período, título mínimo tercer nivel y residente."
    , funcionesAsociadas := ["cumpleRequisitosSecretarioArt18", "puedeSerDesignadoNuevoPeriodoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Secretario Técnico: representación, delegación escrita e informe cuatrimestral (4 meses)."
    , funcionesAsociadas := ["delegacionSecretarioValidaArt19", "informeCuatrimestralEnPlazoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Sistema de Seguimiento y Evaluación: remisión trimestral (3 meses) y módulo de Registro Único de Violencias."
    , funcionesAsociadas := ["reporteBeneficiarioEnPlazoArt20", "sistemaIncluyeModuloViolenciasArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_mixta
    , resumen := "Obligación compartida de desarrollo equilibrado y enfoque transversal de género e interseccionalidad."
    , funcionesAsociadas := ["politicaCumpleEnfoqueTransversalArt21", "fronteraArt21EquidadDesarrollo"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Gestión y coordinación de prevención y mitigación de riesgos naturales y antrópicos."
    , funcionesAsociadas := ["coordinacionRiesgosValidaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_mixta
    , resumen := "Lineamientos de planificación amazónica incluyendo prohibición de transgénicos y especies ajenas."
    , funcionesAsociadas := ["actividadPermitidaTransgenicosEspeciesArt23", "fronteraArt23LineamientosPlanificacion"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Plan Integral quinquenal (5 años) con actualización cuatrianual (4 años) y excepción de áreas protegidas en uso de suelo."
    , funcionesAsociadas := ["regulaUsoSueloArt24", "planVigenteYActualizadoArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Contenido mínimo obligatorio de 7 componentes del Plan Integral para la Amazonía."
    , funcionesAsociadas := ["ComponentesPIAArt25", "contieneComponentesMinimosPIAArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Articulación jerárquica e insumos obligatorios (PND, ETN, PDOT y Planes de Vida) para el PIA."
    , funcionesAsociadas := ["insumosCompletosPIAArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_mixta
    , resumen := "Criterios educativos: educación intercultural bilingüe en lengua de nacionalidad y becas con devengamiento local."
    , funcionesAsociadas := ["lenguaPrincipalEducacionInterculturalArt27", "becaRequiereDevengamientoLocalArt27", "fronteraArt27CalidadEducativa"] }
  , { unidadId := "art-28"
    , categoria := .regla_mixta
    , resumen := "Sistema Nacional de Salud: gratuidad para víctimas de violencia y contratación ocasional por emergencia territorial."
    , funcionesAsociadas := ["atencionGratuitaViolenciaMujerArt28", "gadPuedeContratarPersonalSaludArt28", "fronteraArt28CondicionesSalud"] }
  , { unidadId := "art-29"
    , categoria := .estandar_abierto
        { unidadId := "art-29"
        , conceptoIndeterminado := "Vivienda digna y adecuada al entorno, cosmovisión e identidad cultural amazónica"
        , motivoAbstencion := "Los estándares arquitectónicos y de pertinencia cultural de vivienda no se cuantifican en la ley."
        , autoridadInterprete := "Ente rector de desarrollo urbano y vivienda y GAD de la CTEA" }
    , resumen := "Programas de vivienda digna y adecuada al entorno, cosmovisión e identidad cultural."
    , funcionesAsociadas := [] }
  , { unidadId := "art-30"
    , categoria := .regla_mixta
    , resumen := "Prioridad de agua potable/saneamiento y convenio de retorno económico por uso hídrico fuera de la CTEA."
    , funcionesAsociadas := ["requiereConvenioRetornoHidricoArt30", "fronteraArt30RetornoEconomicoHidrico"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Promoción deportiva y acceso de organizaciones deportivas amazónicas al Fondo Común."
    , funcionesAsociadas := ["organizacionDeportivaElegibleFondoComunArt31"] }
  , { unidadId := "art-32"
    , categoria := .no_operativa
    , resumen := "Principio declarativo de responsabilidad compartida para grupos de atención prioritaria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-33"
    , categoria := .regla_mixta
    , resumen := "Sujeción de actividades económicas al PIA y uso de tecnologías limpias."
    , funcionesAsociadas := ["actividadEconomicaCompatibleArt33", "fronteraArt33TecnologiasLimpias"] }
  , { unidadId := "art-33-1"
    , categoria := .regla_mixta
    , resumen := "Transferencia tecnológica I+D+i y puntuación adicional en concursos para industrias amazónicas."
    , funcionesAsociadas := ["otorgaPuntuacionAdicionalIPlusDArt33_1", "fronteraArt33_1EstandaresInternacionales"] }
  , { unidadId := "art-33-2"
    , categoria := .regla_determinista
    , resumen := "Incentivos específicos adicionales para proyectos económicos y APP asentados en la CTEA."
    , funcionesAsociadas := ["aplicaIncentivoAdicionalLocalArt33_2"] }
  , { unidadId := "art-33-3"
    , categoria := .regla_determinista
    , resumen := "Estándares documentados de calidad/SSO/ambiente y solvencia financiera en sectores estratégicos y proveedores."
    , funcionesAsociadas := ["habilitadaContratarSectorEstrategicoArt33_3"] }
  , { unidadId := "art-34"
    , categoria := .regla_mixta
    , resumen := "Soberanía alimentaria, sistemas sostenibles y prohibición de cultivos y semillas transgénicas."
    , funcionesAsociadas := ["cultivoOSemillaPermitidaArt34", "fronteraArt34SoberaniaAlimentaria"] }
  , { unidadId := "art-35"
    , categoria := .regla_mixta
    , resumen := "Turismo sostenible con asignación determinada en proforma presupuestaria de los GAD."
    , funcionesAsociadas := ["proformaGadIncluyeTurismoArt35", "fronteraArt35TurismoSostenible"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Competencia de Autoridad Nacional de Turismo y políticas conjuntas con Autoridad Ambiental."
    , funcionesAsociadas := ["competenciaTurismoArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Turismo en áreas naturales protegidas: permisos a habitantes previos, expulsión de exóticas y guías locales."
    , funcionesAsociadas := ["evaluarActividadTuristicaANPArt37", "guiaTuristicoPrioritarioArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Fomento a artesanías con recursos renovables ancestrales y sistemas participativos de garantías."
    , funcionesAsociadas := ["elegibleFomentoArtesanalArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_mixta
    , resumen := "Incentivos, créditos preferenciales y simplificación de trámites para actividades sostenibles."
    , funcionesAsociadas := ["elegibleCreditoPreferencialArt39", "fronteraArt39TasasIncentivos"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Proyectos de energía renovable y eficiencia energética financiables por el Fondo Común."
    , funcionesAsociadas := ["proyectoEnergiaRenovableElegibleArt40"] }
  , { unidadId := "art-41"
    , categoria := .definicion
    , resumen := "Institución del régimen especial laboral y de provisión de bienes y servicios en la CTEA."
    , funcionesAsociadas := ["sujetoRegimenLaboralEspecialArt41"] }
  , { unidadId := "art-41-1"
    , categoria := .regla_derrotable
    , resumen := "Cuota mínima del 80% de nómina residente (60/20/20), teletrabajo, excepción por calificación, multas en SBU y doble por reincidencia."
    , funcionesAsociadas := ["cumpleCuotaNominaArt41_1", "cumpleDistribucionSubcuotasArt41_1", "multaPersonaNaturalSBUArt41_1", "multaPersonaJuridicaTablaSBU", "sancionIncumplimientoArt41_1"] }
  , { unidadId := "art-41-2"
    , categoria := .regla_determinista
    , resumen := "Cuota progresiva mínima del 10% de Pueblos y Nacionalidades en entidades públicas y privadas con más de 25 trabajadores."
    , funcionesAsociadas := ["sujetoCuotaPueblosArt41_2", "cumpleCuotaPueblosArt41_2"] }
  , { unidadId := "art-41-3"
    , categoria := .regla_derrotable
    , resumen := "Cuota del 80% de contratación local, giro exclusivo, prelación territorial y sanciones (con errata literal 6 USD tramo alto natural)."
    , funcionesAsociadas := ["cumpleCuotaContratacionArt41_3", "multaPersonaNaturalCentavosArt41_3", "sancionIncumplimientoArt41_3"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Tasas preferenciales de interés y cofinanciamiento entre Banca Pública y Fondo Común."
    , funcionesAsociadas := ["cofinanciamientoCreditoValidoArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_mixta
    , resumen := "Sistema tarifario eléctrico diferenciado y Tarifa de la Dignidad compensatoria."
    , funcionesAsociadas := ["aplicaTarifaDignidadDiferenciadaArt43", "fronteraArt43CalculoTarifario"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Infraestructura logística multimodal, prelación de contratación de transporte y fomento aéreo/fluvial comunitario."
    , funcionesAsociadas := ["prelacionTransporteValidaArt44", "elegibleIncentivoMovilidadComunitariaArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_mixta
    , resumen := "Estrategia cultural territorializada y currículo cultural con identidad amazónica."
    , funcionesAsociadas := ["proyectoFondoComunConCulturaArt45", "fronteraArt45EstrategiaCultural"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Componente cultural obligatorio en planificación GAD/CCE y en proyectos financiados por Fondo Común."
    , funcionesAsociadas := ["proyectoAprobadoConComponenteCulturalArt46"] }
  , { unidadId := "art-47"
    , categoria := .definicion
    , resumen := "Reconocimiento cultural, formas organizativas ancestrales y Planes de Vida de Pueblos y Nacionalidades."
    , funcionesAsociadas := ["planVidaValidoArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_mixta
    , resumen := "Conservación de la biodiversidad como recurso estratégico y sujeción obligatoria."
    , funcionesAsociadas := ["actividadSujetaNormativaAmbientalArt48", "fronteraArt48Biodiversidad"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Fortalecimiento del SNAP y elegibilidad de proyectos ambientales en áreas protegidas y cuencas."
    , funcionesAsociadas := ["proyectoConservacionElegibleFondosArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_derrotable
    , resumen := "Aplicación del COA y deber de GAD de presupuestar reparación integral salvo daño imputable a tercero."
    , funcionesAsociadas := ["gadDebePresupuestarReparacionArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Conservación y control de especies silvestres con prioridad para amenazadas y endémicas."
    , funcionesAsociadas := ["prioridadConservacionEspecieArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Inclusión de instrumentos de zonificación forestal en el ordenamiento territorial."
    , funcionesAsociadas := ["otIncluyeZonificacionForestalArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Autorización forestal bajo COA y prohibición de conversión agropecuaria en Patrimonio Forestal y ecosistemas frágiles."
    , funcionesAsociadas := ["actividadAmbientalPermitidaArt53Y57_2"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Incorporación de criterios y medidas de adaptación y mitigación al cambio climático en PDOT."
    , funcionesAsociadas := ["pdotIncluyeCambioClimaticoArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_mixta
    , resumen := "Priorización de grupos vulnerables ante cambio climático y mecanismos de compensación corporativa."
    , funcionesAsociadas := ["prioridadCambioClimaticoArt55", "fronteraArt55CompensacionCorporativa"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Manejo integral de cuencas hídricas y denuncia obligatoria por contaminación externa a la CTEA."
    , funcionesAsociadas := ["secretariaDebeDenunciarContaminacionExternaArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_mixta
    , resumen := "Reparación integral, compensación e indemnización por afectación ecológica en acuerdo con afectados."
    , funcionesAsociadas := ["obligadoRepararEcosistemaArt57", "fronteraArt57ReparacionIntegral"] }
  , { unidadId := "art-57-1"
    , categoria := .regla_determinista
    , resumen := "Monitoreo ambiental comunitario con informes no vinculantes de consideración obligatoria."
    , funcionesAsociadas := ["valorJuridicoInformeComunitarioArt57_1"] }
  , { unidadId := "art-57-2"
    , categoria := .regla_determinista
    , resumen := "Prohibición de desechos peligrosos riesgosos (sanción hasta destitución) y de combustión en mecheros."
    , funcionesAsociadas := ["actividadAmbientalPermitidaArt53Y57_2", "procedeDestitucionPorOmisionArt57_2"] }
  , { unidadId := "art-57-3"
    , categoria := .regla_mixta
    , resumen := "Política de responsabilidad social y ambiental corporativa para empresas petroleras, mineras y madereras."
    , funcionesAsociadas := ["aplicaPoliticaRSACorporativaArt57_3", "fronteraArt57_3IncentivosRSA"] }
  , { unidadId := "art-58"
    , categoria := .definicion
    , resumen := "Enumeración de los dos fondos amazónicos: FDSA y Fondo Común para la CTEA."
    , funcionesAsociadas := ["FondoAmazonicoArt58", "fondosLegalesArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Financiamiento del FDSA: 4% del precio de venta por barril fiscalizado neto con piso mínimo de USD 2,00."
    , funcionesAsociadas := ["aportePorBarrilCentavosArt59", "aporteMensualFDSACentavosArt59"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Transferencia directa BCE dentro de los primeros 10 días y distribución porcentual con transición universitaria a 5 años."
    , funcionesAsociadas := ["transferenciaEnPlazoArt60", "porcentajeBeneficiarioFDSABpsArt60", "asignacionBeneficiarioFDSACentavosArt60", "asignacionPorSubcuentaLitEArt60", "asignacionPorCuentaLitFArt60"] }
  , { unidadId := "art-60-1"
    , categoria := .regla_determinista
    , resumen := "Inversión anual mínima del 5% del FDSA por GAD provinciales y municipales para prevención de violencia de género e igualdad."
    , funcionesAsociadas := ["cumpleCuotaGeneroFDSAArt60_1", "montoMinimoGeneroFDSAArt60_1"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Distribución del FDSA entre GAD: 40% en partes iguales y 60% proporcional a población censal INEC."
    , funcionesAsociadas := ["asignacionGADFDSAArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Destino 100% inversión en GAD y tope máximo del 50% de gasto corriente en el 1% de la Secretaría Técnica."
    , funcionesAsociadas := ["destinoGastoGADValidoArt62", "gastoCorrienteSecretariaValidoArt62"] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Fuentes y porcentajes del Fondo Común (minería 60/3/12/5%, eléctrico 30/12%, hidrocarburos 12/12%, estratégicos 12%) y liquidación trimestral."
    , funcionesAsociadas := ["tasaFuenteFondoComunBpsArt63", "aporteFondoComunCentavosArt63", "liquidacionSectorEstrategicoEnPlazoArt63"] }
  , { unidadId := "art-64"
    , categoria := .regla_determinista
    , resumen := "Destino del Fondo Común a proyectos priorizados por ST y aprobados por Consejo; acceso de pueblos y nacionalidades."
    , funcionesAsociadas := ["proyectoFondoComunAprobadoArt64"] }
  , { unidadId := "art-65"
    , categoria := .regla_determinista
    , resumen := "Distribución del Fondo Común: 60% influencia directa (45/15/40%), 40% incidencia regional (50/30/20%), pisos 10% planes de vida y 5% mujeres."
    , funcionesAsociadas := ["distribuirFondoComunArt65", "cumplePisosTransversalesFCArt65"] }
  , { unidadId := "art-65-1"
    , categoria := .regla_determinista
    , resumen := "Acceso de organizaciones de la sociedad civil al Fondo Común mediante convenio y sujeción a LOSNCP, LOCGE y SRI."
    , funcionesAsociadas := ["oscHabilitadaEjecutarFCArt65_1"] }
  , { unidadId := "art-66"
    , categoria := .regla_determinista
    , resumen := "Patentes municipales, impuesto 1.5 por mil sobre activos totales y tributación proporcional en cantones del hecho generador."
    , funcionesAsociadas := ["impuestoActivosTotalesCentavosArt66", "tributacionProporcionalCantonArt66"] }
  , { unidadId := "art-67"
    , categoria := .regla_determinista
    , resumen := "Asignación participativa de fondos; 100% del FDSA para GAD mediante presupuesto participativo."
    , funcionesAsociadas := ["requierePresupuestoParticipativoFDSAArt67"] }
  , { unidadId := "art-68"
    , categoria := .regla_determinista
    , resumen := "Rendición de cuentas diferenciada y veedurías ciudadanas de 1 año sin reelección."
    , funcionesAsociadas := ["veeduriaValidaArt68"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Asignación irreductible según liquidación 2017 del FDSA a parroquias de Baños (Río Verde, Río Negro) y Penipe (Matus, El Altar, La Candelaria, Bayusig)."
    , funcionesAsociadas := ["esParroquiaExternaBeneficiariaDG1", "montoParroquiaExternaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Subsidiariedad ambiental y prevalencia de la norma más favorable a la naturaleza ante conflicto con el COA."
    , funcionesAsociadas := ["resolverConflictoAmbientalDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Criterios de calidad de residente amazónico (pueblos/nacionalidades, nacimiento, 6 años residencia, 3 elecciones o estudios)."
    , funcionesAsociadas := ["esResidenteAmazonicoDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Garantía de acciones afirmativas para residentes amazónicos en concursos públicos."
    , funcionesAsociadas := ["aplicaAccionAfirmativaConcursoDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Acciones afirmativas y mínimo 80% de servicios/mano de obra local en contratación pública y contratos privados con el Estado."
    , funcionesAsociadas := ["cumpleContratacionLocalDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .no_operativa
    , resumen := "Remisión competencial a instituciones públicas y ley de la materia para establecer acciones afirmativas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Declaratoria del 12 de febrero como Día de la CTEA y feriado en las seis provincias amazónicas."
    , funcionesAsociadas := ["esDiaFeriadoAmazonicoDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_mixta
    , resumen := "Cobertura integral a personas con enfermedades catastróficas, raras, huérfanas y discapacidad con prohibición de regresividad reglamentaria."
    , funcionesAsociadas := ["reglamentoNoRegresivoDG8", "fronteraDG8SuficienciaTratamiento"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .regla_determinista
    , resumen := "Rendición de cuentas mediante Cumbres Amazónicas anuales rotativas en las 6 provincias."
    , funcionesAsociadas := ["cumbreAnualValidaDG9"] }
  , { unidadId := "disposicion-general-decima"
    , categoria := .regla_determinista
    , resumen := "Reporte trimestral en marzo, junio, septiembre y diciembre sobre áreas de influencia, producción y tributo."
    , funcionesAsociadas := ["mesesReporteAreasInfluenciaDG10", "esMesReporteAreasInfluenciaDG10"] }
  , { unidadId := "disposicion-general-novena-innum-1"
    , categoria := .no_operativa
    , resumen := "Remisión pura a la ley de la materia para la creación de cantones en la CTEA."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para resolución de cálculo y liquidación petrolera fiscalizada neta del FDSA."
    , funcionesAsociadas := ["enPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para desarrollar plataforma virtual de empleo preferente Red Encuentroempleo."
    , funcionesAsociadas := ["enPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para establecer estudio técnico de enfermedades raras/catastróficas (duración máxima 90 días)."
    , funcionesAsociadas := ["enPlazoEstudioDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para aprobar reglamento de priorización del Fondo Común y modelo de incentivos."
    , funcionesAsociadas := ["enPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 45 días para reformas del Ministerio de Trabajo sobre empleo preferente y acciones afirmativas."
    , funcionesAsociadas := ["enPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para definición de tasa de interés preferencial en Banca Pública por Junta Financiera."
    , funcionesAsociadas := ["enPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para emitir directrices de tarifas eléctricas diferenciadas."
    , funcionesAsociadas := ["enPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para fase contractual del estudio de pasivos ambientales."
    , funcionesAsociadas := ["enPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para estrategia técnica de aprovechamiento de gas asociado y natural."
    , funcionesAsociadas := ["enPlazoDT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Plazos de 60 días (métodos abreviados), 90 días (plan inversiones) y 18 meses (creación de 4 universidades)."
    , funcionesAsociadas := ["cumplePlazosCreacionUnivDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para plan anual de inversiones plurianual de IKIAM, UEA y ESPOCH."
    , funcionesAsociadas := ["enPlazoDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para evaluación aeroportuaria, tarifas aéreas diferenciadas y factibilidad aeropuerto Jumandy."
    , funcionesAsociadas := ["enPlazoDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para comisión sectorial de tabla salarial hidrocarburífera."
    , funcionesAsociadas := ["enPlazoDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para cambio de domicilio tributario a CTEA y reglas de declaración de 1.5 por mil y patentes."
    , funcionesAsociadas := ["cumpleDomicilioYDeclaracionDT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para conformar el Comité Técnico del Turismo Amazónico y su reglamento."
    , funcionesAsociadas := ["enPlazoDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para normativa técnica de gestión y ejecución de proyectos del Fondo Común."
    , funcionesAsociadas := ["enPlazoDT16"] }
  , { unidadId := "disposicion-transitoria-decima-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para normativa de debido proceso en sanciones de Arts. 41.1 y 41.3."
    , funcionesAsociadas := ["enPlazoDT17"] }
  , { unidadId := "disposicion-transitoria-decima-octava"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para reglamento de organización y financiamiento de Cumbres Amazónicas."
    , funcionesAsociadas := ["enPlazoDT18"] }
  , { unidadId := "disposicion-transitoria-decima-novena"
    , categoria := .regla_determinista
    , resumen := "Plazos de 30 días (informe histórico FDSA) y 90 días (plan de pagos por transferencias pendientes)."
    , funcionesAsociadas := ["enPlazoDT19"] }
  , { unidadId := "disposicion-transitoria-vigesima"
    , categoria := .regla_determinista
    , resumen := "Comisión Técnica de 6 miembros presidida por delegado amazónico de Asamblea Nacional para seguimiento de universidades."
    , funcionesAsociadas := ["comisionUnivValidaDT20"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 21 del Código de Planificación: integra al Consejo de la CTEA en el Sistema Nacional de Planificación."
    , funcionesAsociadas := ["consejoIntegraSNP_DR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 498 del COOTAD: estímulos aplicables por actividades o incrementos de capital sobre el 30%."
    , funcionesAsociadas := ["aplicaEstimuloCOOTADDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_derrotable
    , resumen := "Reforma al Art. 2 Ley de Hidrocarburos: domicilio tributario cantonal inmodificable salvo autorización expresa del regulador."
    , funcionesAsociadas := ["cambioDomicilioHidrocarburosPermitidoDR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 40 Ley de Minería: 3% de venta minera financia al Fondo Común."
    , funcionesAsociadas := ["calculoAporteDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 67 Ley de Minería: 12% y 5% de utilidades mineras financian al Fondo Común."
    , funcionesAsociadas := ["calculoAporteDR5"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 93 Ley de Minería: 60% de regalías mineras financian al Fondo Común."
    , funcionesAsociadas := ["calculoAporteDR6"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 56 LOSPEE: 30% de superávit y 12% de utilidades eléctricas financian al Fondo Común."
    , funcionesAsociadas := ["calculoAporteDR7"] }
  , { unidadId := "disposicion-reformatoria-octava"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 94 Ley de Hidrocarburos: 12% de utilidades hidrocarburíferas financian al Fondo Común."
    , funcionesAsociadas := ["calculoAporteDR8"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de la Ley del Fondo para el Ecodesarrollo Amazónico y normas contrarias."
    , funcionesAsociadas := ["normaDerogadaDP1"] }
  , { unidadId := "disposicion-final-primera"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DF1"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos (∀)
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_aporte_barril_fdsa_piso_y_monotono :
    ∀ (p1 p2 : CentavosUSD) (b : Nat),
      p1.valor ≤ p2.valor →
      200 ≤ (aportePorBarrilCentavosArt59 p1).valor ∧
      (aportePorBarrilCentavosArt59 p1).valor ≤ (aportePorBarrilCentavosArt59 p2).valor ∧
      b * 200 ≤ (aporteMensualFDSACentavosArt59 b p1).valor := by
  intro p1 p2 b hp
  have hMono :
      aplicarPuntosBase p1.valor tasaBarrilFDSABpsArt59 ≤
      aplicarPuntosBase p2.valor tasaBarrilFDSABpsArt59 :=
    aplicarPuntosBase_monotono p1.valor p2.valor tasaBarrilFDSABpsArt59 hp
  unfold aporteMensualFDSACentavosArt59 aportePorBarrilCentavosArt59 pisoBarrilCentavosArt59
  dsimp
  have hPiso : 200 ≤ max (aplicarPuntosBase p1.valor tasaBarrilFDSABpsArt59) 200 := Nat.le_max_right _ _
  have hMul : b * 200 ≤ b * max (aplicarPuntosBase p1.valor tasaBarrilFDSABpsArt59) 200 :=
    Nat.mul_le_mul_left b hPiso
  omega

theorem thm_distribucion_fdsa_suma_10000 :
    ∀ (anio : Anios),
      (porcentajeBeneficiarioFDSABpsArt60 .gadProvinciales anio).valor +
      (porcentajeBeneficiarioFDSABpsArt60 .gadMunicipales anio).valor +
      (porcentajeBeneficiarioFDSABpsArt60 .gadParroquialesRurales anio).valor +
      (porcentajeBeneficiarioFDSABpsArt60 .secretariaTecnicaCTEA anio).valor +
      (porcentajeBeneficiarioFDSABpsArt60 .creacionUniversidadesPublicas anio).valor +
      (porcentajeBeneficiarioFDSABpsArt60 .fortalecimientoIKIAM_UEA_ESPOCH anio).valor = 10000 := by
  intro anio
  unfold porcentajeBeneficiarioFDSABpsArt60 aniosTransicionUniversidadesArt60
  by_cases h : anio.valor ≤ 5 <;> simp [h]

theorem thm_asignacion_gad_fdsa_monotona_poblacion :
    ∀ (monto : CentavosUSD) (n p1 p2 ptot : Nat),
      p1 ≤ p2 →
      (asignacionGADFDSAArt61 monto n p1 ptot).valor ≤
      (asignacionGADFDSAArt61 monto n p2 ptot).valor := by
  intro monto n p1 p2 ptot hp
  unfold asignacionGADFDSAArt61 aplicarPuntosBaseProrrateo
  dsimp
  by_cases hpt : ptot == 0
  · simp [hpt]
  · simp only [hpt, Bool.false_eq_true, ↓reduceIte]
    have hMul :
        monto.valor * cuotaPoblacionalFDSABpsArt61.valor * p1 ≤
        monto.valor * cuotaPoblacionalFDSABpsArt61.valor * p2 :=
      Nat.mul_le_mul_left _ hp
    have hDiv :
        (monto.valor * cuotaPoblacionalFDSABpsArt61.valor * p1) / (10000 * ptot) ≤
        (monto.valor * cuotaPoblacionalFDSABpsArt61.valor * p2) / (10000 * ptot) :=
      Nat.div_le_div_right hMul
    exact Nat.add_le_add_left hDiv _

theorem thm_fondo_comun_art65_componentes_suman_100 :
    ∀ (monto : CentavosUSD),
      cuotaInfluenciaDirectaBpsArt65.valor + cuotaIncidenciaRegionalBpsArt65.valor = 10000 ∧
      lineaInfluenciaSocialBpsArt65.valor + lineaInfluenciaAmbientalBpsArt65.valor +
        lineaInfluenciaEconomicaBpsArt65.valor = 10000 ∧
      lineaRegionalSocialBpsArt65.valor + lineaRegionalEconomicaBpsArt65.valor +
        lineaRegionalDerechosGeneroBpsArt65.valor = 10000 ∧
      let d := distribuirFondoComunArt65 monto
      d.influenciaSocial.valor + d.influenciaAmbiental.valor + d.influenciaEconomicoProductivo.valor +
      d.regionalSocial.valor + d.regionalEconomicoProductivo.valor + d.regionalDerechosGenero.valor ≤
        monto.valor := by
  intro monto
  refine ⟨rfl, rfl, rfl, ?_⟩
  unfold distribuirFondoComunArt65 aplicarPuntosBaseProrrateo
    cuotaInfluenciaDirectaBpsArt65 cuotaIncidenciaRegionalBpsArt65
    lineaInfluenciaSocialBpsArt65 lineaInfluenciaAmbientalBpsArt65 lineaInfluenciaEconomicaBpsArt65
    lineaRegionalSocialBpsArt65 lineaRegionalEconomicaBpsArt65 lineaRegionalDerechosGeneroBpsArt65
  dsimp
  have hSumDiv : ∀ (a1 a2 a3 a4 a5 a6 D : Nat),
      0 < D →
      a1 / D + a2 / D + a3 / D + a4 / D + a5 / D + a6 / D ≤
      (a1 + a2 + a3 + a4 + a5 + a6) / D := by
    intro a1 a2 a3 a4 a5 a6 D hD
    rw [Nat.le_div_iff_mul_le hD]
    have d1 := Nat.div_mul_le_self a1 D
    have d2 := Nat.div_mul_le_self a2 D
    have d3 := Nat.div_mul_le_self a3 D
    have d4 := Nat.div_mul_le_self a4 D
    have d5 := Nat.div_mul_le_self a5 D
    have d6 := Nat.div_mul_le_self a6 D
    have hDist :
        (a1 / D + a2 / D + a3 / D + a4 / D + a5 / D + a6 / D) * D =
        (a1 / D) * D + (a2 / D) * D + (a3 / D) * D + (a4 / D) * D + (a5 / D) * D + (a6 / D) * D := by
      simp only [Nat.add_mul]
    omega
  have hLe := hSumDiv
    (monto.valor * 6000 * 4500)
    (monto.valor * 6000 * 1500)
    (monto.valor * 6000 * 4000)
    (monto.valor * 4000 * 5000)
    (monto.valor * 4000 * 3000)
    (monto.valor * 4000 * 2000)
    (10000 * 10000)
    (by decide)
  have hNum :
      monto.valor * 6000 * 4500 + monto.valor * 6000 * 1500 + monto.valor * 6000 * 4000 +
      monto.valor * 4000 * 5000 + monto.valor * 4000 * 3000 + monto.valor * 4000 * 2000 =
      monto.valor * (10000 * 10000) := by
    omega
  rw [hNum, Nat.mul_div_left monto.valor (by decide)] at hLe
  exact hLe

theorem thm_excepcion_calificacion_derrota_cuota_art41_1 :
    ∀ (res tot : Nat),
      cumpleCuotaNominaArt41_1 res tot true = true := by
  intro res tot
  rfl

theorem thm_no_sujeto_pueblos_menor_igual_25_art41_2 :
    ∀ (serv tot : Nat),
      tot ≤ 25 →
      cumpleCuotaPueblosArt41_2 serv tot = true := by
  intro serv tot htot
  unfold cumpleCuotaPueblosArt41_2 sujetoCuotaPueblosArt41_2 umbralTrabajadoresArt41_2
  have hFalse : decide (25 < tot) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hFalse]

theorem thm_contradiccion_secretario_art16_art18 :
    ∀ (aniosProf aniosServ : Anios),
      aniosProf.valor < 10 →
      aniosServ.valor < 5 →
      let perfil : PerfilSecretarioTecnico :=
        ⟨true, true, true, true, .tercerNivel, aniosProf, aniosServ⟩
      cumpleRequisitosSecretarioArt18 perfil = true ∧
      cumpleRequisitosSecretarioArt16 perfil = false := by
  intro aniosProf aniosServ hp hs
  dsimp
  unfold cumpleRequisitosSecretarioArt18 cumpleRequisitosSecretarioArt16
    minAniosProfesionArt16 minAniosServicioPublicoArt16
  simp

theorem thm_anomalia_multa_art41_3_no_monotona :
    ∀ (sbu : CentavosUSD) (reincidente : Bool),
      200 < sbu.valor →
      (multaPersonaNaturalCentavosArt41_3 ⟨400001⟩ sbu reincidente).valor <
      (multaPersonaNaturalCentavosArt41_3 ⟨200001⟩ sbu reincidente).valor := by
  intro sbu reincidente hsbu
  unfold multaPersonaNaturalCentavosArt41_3 multaNaturalTramoAltoLiteralCentavosArt41_3
  cases reincidente <;> dsimp <;> omega

theorem thm_residente_amazonico_pueblo_indigena_siempre_valido_dg3 :
    ∀ (nac : Bool) (anios : Anios) (elec : Nat) (juv cert : Bool),
      esResidenteAmazonicoDG3 ⟨true, nac, anios, elec, juv, cert⟩ = true := by
  intro nac anios elec juv cert
  rfl

theorem thm_multa_juridica_tabla_monotona :
    ∀ (i1 i2 : DolaresUSD),
      i1.valor ≤ i2.valor →
      (multaPersonaJuridicaTablaSBU i1).cantidad ≤
      (multaPersonaJuridicaTablaSBU i2).cantidad := by
  intro i1 i2 hi
  unfold multaPersonaJuridicaTablaSBU
  by_cases h1 : i1.valor ≤ 200000 <;> simp only [h1, ↓reduceIte]
  · by_cases k1 : i2.valor ≤ 200000 <;> simp [k1] <;>
    (try by_cases k2 : i2.valor ≤ 400000 <;> simp [k2]) <;>
    (try by_cases k3 : i2.valor ≤ 600000 <;> simp [k3]) <;>
    (try by_cases k4 : i2.valor ≤ 800000 <;> simp [k4]) <;>
    (try by_cases k5 : i2.valor ≤ 1000000 <;> simp [k5]) <;>
    (try by_cases k6 : i2.valor ≤ 10000000 <;> simp [k6]) <;>
    (try by_cases k7 : i2.valor ≤ 100000000 <;> simp [k7])
  · by_cases h2 : i1.valor ≤ 400000 <;> simp only [h2, ↓reduceIte] <;>
    (try by_cases h3 : i1.valor ≤ 600000 <;> simp only [h3, ↓reduceIte]) <;>
    (try by_cases h4 : i1.valor ≤ 800000 <;> simp only [h4, ↓reduceIte]) <;>
    (try by_cases h5 : i1.valor ≤ 1000000 <;> simp only [h5, ↓reduceIte]) <;>
    (try by_cases h6 : i1.valor ≤ 10000000 <;> simp only [h6, ↓reduceIte]) <;>
    (try by_cases h7 : i1.valor ≤ 100000000 <;> simp only [h7, ↓reduceIte]) <;>
    (try by_cases k1 : i2.valor ≤ 200000 <;> simp [k1]) <;>
    (try by_cases k2 : i2.valor ≤ 400000 <;> simp [k2]) <;>
    (try by_cases k3 : i2.valor ≤ 600000 <;> simp [k3]) <;>
    (try by_cases k4 : i2.valor ≤ 800000 <;> simp [k4]) <;>
    (try by_cases k5 : i2.valor ≤ 1000000 <;> simp [k5]) <;>
    (try by_cases k6 : i2.valor ≤ 10000000 <;> simp [k6]) <;>
    (try by_cases k7 : i2.valor ≤ 100000000 <;> simp [k7]) <;>
    omega

-- ============================================================================
-- 7. Pruebas exhaustivas de fronteras (x-1, x, x+1) sobre TODA constante
-- ============================================================================

example :
    -- Art. 2 a 11
    esProvinciaAmazonicaArt2 .pastaza = true ∧
    esProvinciaAmazonicaArt2 .fueraDeCTEA = false ∧
    rigeLeyArt2 .napo (.personaNatural false) true = true ∧
    prevaleceSobreNormaArt3 .organicaOtra = true ∧
    prevaleceSobreNormaArt3 .constitucional = false ∧
    domicilioTributarioValidoArt3 1501 1501 false = true ∧
    inDubioProNaturaArt3 true = true ∧
    obligacionReparacionYRepeticionArt3 true true = true ∧
    criterioBrechasGeneroPlanificacionArt4 true = true ∧
    accionLegalDanoAmbientalArt4 true = true ∧
    planificacionVinculanteArt5 true = true ∧
    obligacionInfraestructuraTelecomArt7 true true = true ∧
    cumpleTransparenciaArt8 true true true = true ∧
    procedeAccionCiudadanaArt8 false = true ∧
    esPlanificacionIntegralArt9 true true = true ∧
    planificacionParroquialVinculanteArt10 true true = true ∧
    instrumentosArticuladosPIAArt10 true true true true = true ∧
    esOrganismoArticuladorArt11 true = true := by
  decide

example :
    -- Art. 12: 13 miembros, quórum 7 (6/7/8, 12/13/14), período 2 años (1/2/3), sesiones >= 1 (0/1/2), faltas >= 3 (2/3/4)
    miembroTieneVotoArt12 .delegadoPresidente false = true ∧
    miembroTieneVotoArt12 .delegadoPresidente true = false ∧
    hayQuorumConsejoArt12 6 = false ∧
    hayQuorumConsejoArt12 7 = true ∧
    hayQuorumConsejoArt12 13 = true ∧
    hayQuorumConsejoArt12 14 = false ∧
    sesionesMensualesSuficientesArt12 0 = false ∧
    sesionesMensualesSuficientesArt12 1 = true ∧
    sesionesMensualesSuficientesArt12 2 = true ∧
    pierdeCalidadPorInasistenciasArt12 2 = false ∧
    pierdeCalidadPorInasistenciasArt12 3 = true ∧
    pierdeCalidadPorInasistenciasArt12 4 = true ∧
    resuelveEmpatePresidenteArt12 6 6 true = true ∧
    resuelveEmpatePresidenteArt12 6 6 false = false ∧
    conformacionRepresentantesValidaArt12 ⟨1⟩ false false true = true ∧
    conformacionRepresentantesValidaArt12 ⟨2⟩ false false true = true ∧
    conformacionRepresentantesValidaArt12 ⟨3⟩ false false true = false := by
  decide

example :
    -- Art. 13 a 26: terna 3 (2/3/4), Art. 16 (9/10/11 prof, 4/5/6 serv), Art. 18 (1/2/3 periodos y anios), Art. 19 (3/4/5), Art. 20 (2/3/4), Art. 24 (4/5/6 y 3/4/5)
    competenciaConsejoArt13 true true true = true ∧
    esPresidenteConsejoValidoArt14 true true = true ∧
    ternaSecretarioValidaArt15 true 2 = false ∧
    ternaSecretarioValidaArt15 true 3 = true ∧
    ternaSecretarioValidaArt15 true 4 = false ∧
    informeAnualPresidenteCumplidoArt15 true = true ∧
    sedeSecretariaTecnicaArt16 = .pastaza ∧
    cumpleRequisitosSecretarioArt16 ⟨true, true, true, true, .cuartoNivel, ⟨9⟩, ⟨4⟩⟩ = false ∧
    cumpleRequisitosSecretarioArt16 ⟨true, true, true, true, .cuartoNivel, ⟨10⟩, ⟨0⟩⟩ = true ∧
    cumpleRequisitosSecretarioArt16 ⟨true, true, true, true, .cuartoNivel, ⟨0⟩, ⟨5⟩⟩ = true ∧
    proyectoElegibleSegunPIAoPDOTArt17 true true true = true ∧
    evaluacionAnualPIACumplidaArt17 true = true ∧
    cumpleRequisitosSecretarioArt18 ⟨false, true, false, false, .tercerNivel, ⟨0⟩, ⟨0⟩⟩ = true ∧
    puedeSerDesignadoNuevoPeriodoArt18 0 ⟨2⟩ = true ∧
    puedeSerDesignadoNuevoPeriodoArt18 1 ⟨2⟩ = true ∧
    puedeSerDesignadoNuevoPeriodoArt18 2 ⟨2⟩ = false ∧
    puedeSerDesignadoNuevoPeriodoArt18 0 ⟨3⟩ = false ∧
    delegacionSecretarioValidaArt19 true true = true ∧
    informeCuatrimestralEnPlazoArt19 ⟨3⟩ = true ∧
    informeCuatrimestralEnPlazoArt19 ⟨4⟩ = true ∧
    informeCuatrimestralEnPlazoArt19 ⟨5⟩ = false ∧
    reporteBeneficiarioEnPlazoArt20 ⟨2⟩ = true ∧
    reporteBeneficiarioEnPlazoArt20 ⟨3⟩ = true ∧
    reporteBeneficiarioEnPlazoArt20 ⟨4⟩ = false ∧
    sistemaIncluyeModuloViolenciasArt20 true true = true ∧
    politicaCumpleEnfoqueTransversalArt21 true true = true ∧
    coordinacionRiesgosValidaArt22 true true = true ∧
    actividadPermitidaTransgenicosEspeciesArt23 false false = true ∧
    regulaUsoSueloArt24 false = true ∧
    planVigenteYActualizadoArt24 ⟨4⟩ ⟨4⟩ = true ∧
    planVigenteYActualizadoArt24 ⟨5⟩ ⟨4⟩ = true ∧
    planVigenteYActualizadoArt24 ⟨6⟩ ⟨4⟩ = false ∧
    planVigenteYActualizadoArt24 ⟨5⟩ ⟨3⟩ = true ∧
    planVigenteYActualizadoArt24 ⟨5⟩ ⟨5⟩ = false ∧
    contieneComponentesMinimosPIAArt25 ⟨true, true, true, true, true, true, true⟩ = true ∧
    insumosCompletosPIAArt26 true true = true := by
  decide

example :
    -- Art. 27 a 40
    lenguaPrincipalEducacionInterculturalArt27 true true = true ∧
    becaRequiereDevengamientoLocalArt27 true true = true ∧
    atencionGratuitaViolenciaMujerArt28 true true = true ∧
    gadPuedeContratarPersonalSaludArt28 true true = true ∧
    requiereConvenioRetornoHidricoArt30 true true = true ∧
    organizacionDeportivaElegibleFondoComunArt31 true true = true ∧
    actividadEconomicaCompatibleArt33 true = true ∧
    otorgaPuntuacionAdicionalIPlusDArt33_1 true true = true ∧
    aplicaIncentivoAdicionalLocalArt33_2 true = true ∧
    habilitadaContratarSectorEstrategicoArt33_3 true true true = true ∧
    cultivoOSemillaPermitidaArt34 false = true ∧
    proformaGadIncluyeTurismoArt35 true = true ∧
    competenciaTurismoArt36 true true = true ∧
    evaluarActividadTuristicaANPArt37 true false false = .autorizado ∧
    evaluarActividadTuristicaANPArt37 true true true = .sancionPecuniariaCOA ∧
    evaluarActividadTuristicaANPArt37 true true false = .retiroPermisoOperacion ∧
    guiaTuristicoPrioritarioArt37 true true = true ∧
    elegibleFomentoArtesanalArt38 true true = true ∧
    elegibleCreditoPreferencialArt39 true true = true ∧
    proyectoEnergiaRenovableElegibleArt40 true true = true := by
  decide

example :
    -- Art. 41, 41-1 (8000/6000/2000 bps + multas naturales 1/3/6 y jurídicas 2/4/8/16/32/64/128/256), 41-2 (25 trab / 1000 bps), 41-3 (8000 bps / 600 centavos)
    sujetoRegimenLaboralEspecialArt41 true = true ∧
    cumpleCuotaNominaArt41_1 7999 10000 false = false ∧
    cumpleCuotaNominaArt41_1 8000 10000 false = true ∧
    cumpleCuotaNominaArt41_1 8001 10000 false = true ∧
    cumpleDistribucionSubcuotasArt41_1 5999 2000 2001 10000 = false ∧
    cumpleDistribucionSubcuotasArt41_1 6000 1999 2001 10000 = false ∧
    cumpleDistribucionSubcuotasArt41_1 6000 2001 1999 10000 = false ∧
    cumpleDistribucionSubcuotasArt41_1 6000 2000 2000 10000 = true ∧
    multaPersonaNaturalSBUArt41_1 ⟨200000⟩ = ⟨1⟩ ∧
    multaPersonaNaturalSBUArt41_1 ⟨200001⟩ = ⟨3⟩ ∧
    multaPersonaNaturalSBUArt41_1 ⟨400000⟩ = ⟨3⟩ ∧
    multaPersonaNaturalSBUArt41_1 ⟨400001⟩ = ⟨6⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨200000⟩ = ⟨2⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨200001⟩ = ⟨4⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨400000⟩ = ⟨4⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨400001⟩ = ⟨8⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨600000⟩ = ⟨8⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨600001⟩ = ⟨16⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨800000⟩ = ⟨16⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨800001⟩ = ⟨32⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨1000000⟩ = ⟨32⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨1000001⟩ = ⟨64⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨10000000⟩ = ⟨64⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨10000001⟩ = ⟨128⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨100000000⟩ = ⟨128⟩ ∧
    multaPersonaJuridicaTablaSBU ⟨100000001⟩ = ⟨256⟩ ∧
    sancionIncumplimientoArt41_1 .entidadPrivadaPersonaNatural ⟨100000⟩ false true = .multaSBU ⟨2⟩ ∧
    sujetoCuotaPueblosArt41_2 24 = false ∧
    sujetoCuotaPueblosArt41_2 25 = false ∧
    sujetoCuotaPueblosArt41_2 26 = true ∧
    cumpleCuotaPueblosArt41_2 999 10000 = false ∧
    cumpleCuotaPueblosArt41_2 1000 10000 = true ∧
    cumpleCuotaPueblosArt41_2 1001 10000 = true ∧
    cumpleCuotaContratacionArt41_3 7999 10000 true true = false ∧
    cumpleCuotaContratacionArt41_3 8000 10000 true true = true ∧
    cumpleCuotaContratacionArt41_3 8001 10000 true true = true ∧
    multaPersonaNaturalCentavosArt41_3 ⟨200000⟩ ⟨46000⟩ false = ⟨46000⟩ ∧
    multaPersonaNaturalCentavosArt41_3 ⟨200001⟩ ⟨46000⟩ false = ⟨138000⟩ ∧
    multaPersonaNaturalCentavosArt41_3 ⟨400000⟩ ⟨46000⟩ false = ⟨138000⟩ ∧
    multaPersonaNaturalCentavosArt41_3 ⟨400001⟩ ⟨46000⟩ false = ⟨600⟩ ∧
    sancionIncumplimientoArt41_3 .entidadPrivadaPersonaNatural ⟨400001⟩ ⟨46000⟩ false true = .multaCentavos ⟨1200⟩ := by
  decide

example :
    -- Art. 42 a 57-3
    cofinanciamientoCreditoValidoArt42 true true = true ∧
    aplicaTarifaDignidadDiferenciadaArt43 true false = true ∧
    ordenPrelacionTransporteArt44 .parroquialOInfluenciaDirecta = 1 ∧
    ordenPrelacionTransporteArt44 .cantonal = 2 ∧
    ordenPrelacionTransporteArt44 .provincial = 3 ∧
    ordenPrelacionTransporteArt44 .regionalCTEA = 4 ∧
    ordenPrelacionTransporteArt44 .fueraDeCTEA = 5 ∧
    prelacionTransporteValidaArt44 .parroquialOInfluenciaDirecta .cantonal = true ∧
    prelacionTransporteValidaArt44 .regionalCTEA .cantonal = false ∧
    elegibleIncentivoMovilidadComunitariaArt44 true = true ∧
    proyectoFondoComunConCulturaArt45 true = true ∧
    proyectoAprobadoConComponenteCulturalArt46 true true = true ∧
    planVidaValidoArt47 true true = true ∧
    actividadSujetaNormativaAmbientalArt48 true true = true ∧
    proyectoConservacionElegibleFondosArt49 true true = true ∧
    gadDebePresupuestarReparacionArt50 true false = true ∧
    prioridadConservacionEspecieArt51 true = 1 ∧
    prioridadConservacionEspecieArt51 false = 2 ∧
    otIncluyeZonificacionForestalArt52 true = true ∧
    actividadAmbientalPermitidaArt53Y57_2 .aprovechamientoForestalAutorizado = true ∧
    actividadAmbientalPermitidaArt53Y57_2 .combustionGasMecherosAireLibre = false ∧
    pdotIncluyeCambioClimaticoArt54 true = true ∧
    prioridadCambioClimaticoArt55 true = true ∧
    secretariaDebeDenunciarContaminacionExternaArt56 true true = true ∧
    obligadoRepararEcosistemaArt57 true = true ∧
    valorJuridicoInformeComunitarioArt57_1 false true = true ∧
    procedeDestitucionPorOmisionArt57_2 true = true ∧
    aplicaPoliticaRSACorporativaArt57_3 true = true := by
  decide

example :
    -- Art. 58 a 62: FDSA (400 bps, piso 200, día 10, transición 5 años, 4 subcuentas lit.e, 6 lit.f, 5% género, 40/60 GAD, 50% tope ST)
    fondosLegalesArt58 .fondoDesarrolloSostenibleAmazonico = true ∧
    aportePorBarrilCentavosArt59 ⟨4999⟩ = ⟨200⟩ ∧
    aportePorBarrilCentavosArt59 ⟨5000⟩ = ⟨200⟩ ∧
    aportePorBarrilCentavosArt59 ⟨5025⟩ = ⟨201⟩ ∧
    aportePorBarrilCentavosArt59 ⟨10000⟩ = ⟨400⟩ ∧
    aporteMensualFDSACentavosArt59 10 ⟨10000⟩ = ⟨4000⟩ ∧
    transferenciaEnPlazoArt60 ⟨0⟩ = false ∧
    transferenciaEnPlazoArt60 ⟨1⟩ = true ∧
    transferenciaEnPlazoArt60 ⟨10⟩ = true ∧
    transferenciaEnPlazoArt60 ⟨11⟩ = false ∧
    porcentajeBeneficiarioFDSABpsArt60 .gadProvinciales ⟨5⟩ = ⟨2600⟩ ∧
    porcentajeBeneficiarioFDSABpsArt60 .gadProvinciales ⟨6⟩ = ⟨2800⟩ ∧
    porcentajeBeneficiarioFDSABpsArt60 .gadMunicipales ⟨5⟩ = ⟨5500⟩ ∧
    porcentajeBeneficiarioFDSABpsArt60 .gadMunicipales ⟨6⟩ = ⟨5800⟩ ∧
    porcentajeBeneficiarioFDSABpsArt60 .gadParroquialesRurales ⟨5⟩ = ⟨1000⟩ ∧
    porcentajeBeneficiarioFDSABpsArt60 .gadParroquialesRurales ⟨6⟩ = ⟨1300⟩ ∧
    porcentajeBeneficiarioFDSABpsArt60 .secretariaTecnicaCTEA ⟨5⟩ = ⟨100⟩ ∧
    porcentajeBeneficiarioFDSABpsArt60 .creacionUniversidadesPublicas ⟨5⟩ = ⟨300⟩ ∧
    porcentajeBeneficiarioFDSABpsArt60 .creacionUniversidadesPublicas ⟨6⟩ = ⟨0⟩ ∧
    porcentajeBeneficiarioFDSABpsArt60 .fortalecimientoIKIAM_UEA_ESPOCH ⟨5⟩ = ⟨500⟩ ∧
    porcentajeBeneficiarioFDSABpsArt60 .fortalecimientoIKIAM_UEA_ESPOCH ⟨6⟩ = ⟨0⟩ ∧
    asignacionBeneficiarioFDSACentavosArt60 ⟨10000⟩ .gadProvinciales ⟨5⟩ = ⟨2600⟩ ∧
    asignacionPorSubcuentaLitEArt60 ⟨40000⟩ ⟨5⟩ = ⟨300⟩ ∧
    asignacionPorCuentaLitFArt60 ⟨60000⟩ ⟨5⟩ = ⟨500⟩ ∧
    cumpleCuotaGeneroFDSAArt60_1 ⟨499⟩ ⟨10000⟩ = false ∧
    cumpleCuotaGeneroFDSAArt60_1 ⟨500⟩ ⟨10000⟩ = true ∧
    montoMinimoGeneroFDSAArt60_1 ⟨10000⟩ = ⟨500⟩ ∧
    asignacionGADFDSAArt61 ⟨10000⟩ 1 0 1 = ⟨4000⟩ ∧
    asignacionGADFDSAArt61 ⟨10000⟩ 4 1 1 = ⟨7000⟩ ∧
    asignacionGADFDSAArt61 ⟨10000⟩ 4 100 1000 = ⟨1600⟩ ∧
    destinoGastoGADValidoArt62 .municipal .inversionObraProyecto = true ∧
    destinoGastoGADValidoArt62 .municipal .gastoCorrienteRemuneracionesViaticos = false ∧
    gastoCorrienteSecretariaValidoArt62 ⟨4999⟩ ⟨10000⟩ false = true ∧
    gastoCorrienteSecretariaValidoArt62 ⟨5000⟩ ⟨10000⟩ false = true ∧
    gastoCorrienteSecretariaValidoArt62 ⟨5001⟩ ⟨10000⟩ false = false ∧
    gastoCorrienteSecretariaValidoArt62 ⟨10000⟩ ⟨10000⟩ true = true := by
  decide

example :
    -- Art. 63 a 68: Fondo Común (6000/300/1200/500/3000/1200/1200/1200/1200 bps), liquidación 3 meses, Art. 65 (60/40; 45/15/40; 50/30/20; 10/5%), Art. 66 (15 bps), Art. 68 (1 año)
    aporteFondoComunCentavosArt63 ⟨10000⟩ .regaliasMineras = ⟨6000⟩ ∧
    aporteFondoComunCentavosArt63 ⟨10000⟩ .ventaMineraPrestacionServicios = ⟨300⟩ ∧
    aporteFondoComunCentavosArt63 ⟨10000⟩ .utilidadesMinerasRegimenGeneral = ⟨1200⟩ ∧
    aporteFondoComunCentavosArt63 ⟨10000⟩ .utilidadesMinerasPequenaMineria = ⟨500⟩ ∧
    aporteFondoComunCentavosArt63 ⟨10000⟩ .superavitElectricoPublico = ⟨3000⟩ ∧
    aporteFondoComunCentavosArt63 ⟨10000⟩ .utilidadesExcedentesElectricosPrivadoMixto = ⟨1200⟩ ∧
    aporteFondoComunCentavosArt63 ⟨10000⟩ .utilidadesHidrocarburosPrivadas = ⟨1200⟩ ∧
    aporteFondoComunCentavosArt63 ⟨10000⟩ .superavitPetroecuadorEP = ⟨1200⟩ ∧
    aporteFondoComunCentavosArt63 ⟨10000⟩ .excedentesSectorEstrategicoPublico = ⟨1200⟩ ∧
    liquidacionSectorEstrategicoEnPlazoArt63 ⟨2⟩ = true ∧
    liquidacionSectorEstrategicoEnPlazoArt63 ⟨3⟩ = true ∧
    liquidacionSectorEstrategicoEnPlazoArt63 ⟨4⟩ = false ∧
    proyectoFondoComunAprobadoArt64 true true true true = true ∧
    distribuirFondoComunArt65 ⟨10000⟩ = ⟨⟨2700⟩, ⟨900⟩, ⟨2400⟩, ⟨2000⟩, ⟨1200⟩, ⟨800⟩⟩ ∧
    cumplePisosTransversalesFCArt65 ⟨999⟩ ⟨500⟩ ⟨10000⟩ = false ∧
    cumplePisosTransversalesFCArt65 ⟨1000⟩ ⟨499⟩ ⟨10000⟩ = false ∧
    cumplePisosTransversalesFCArt65 ⟨1000⟩ ⟨500⟩ ⟨10000⟩ = true ∧
    oscHabilitadaEjecutarFCArt65_1 true true true true = true ∧
    impuestoActivosTotalesCentavosArt66 ⟨10000⟩ = ⟨15⟩ ∧
    tributacionProporcionalCantonArt66 ⟨1000⟩ 3 10 = ⟨300⟩ ∧
    requierePresupuestoParticipativoFDSAArt67 true = true ∧
    veeduriaValidaArt68 ⟨0⟩ false true = true ∧
    veeduriaValidaArt68 ⟨1⟩ false true = true ∧
    veeduriaValidaArt68 ⟨2⟩ false true = false := by
  decide

example :
    -- Disposiciones Generales (DG1 a DG10)
    montoParroquiaExternaDG1 .rioVerdeBanos ⟨50000⟩ = ⟨50000⟩ ∧
    montoParroquiaExternaDG1 .otraParroquia ⟨50000⟩ = ⟨0⟩ ∧
    resolverConflictoAmbientalDG2 true true = true ∧
    esResidenteAmazonicoDG3 ⟨false, false, ⟨5⟩, 2, false, false⟩ = false ∧
    esResidenteAmazonicoDG3 ⟨false, false, ⟨6⟩, 0, false, false⟩ = true ∧
    esResidenteAmazonicoDG3 ⟨false, false, ⟨0⟩, 3, false, false⟩ = true ∧
    esResidenteAmazonicoDG3 ⟨false, false, ⟨0⟩, 0, true, true⟩ = true ∧
    aplicaAccionAfirmativaConcursoDG4 true true true = true ∧
    cumpleContratacionLocalDG5 7999 10000 true = false ∧
    cumpleContratacionLocalDG5 8000 10000 true = true ∧
    esDiaFeriadoAmazonicoDG7 ⟨2025, 2, 11⟩ .napo = false ∧
    esDiaFeriadoAmazonicoDG7 ⟨2025, 2, 12⟩ .napo = true ∧
    esDiaFeriadoAmazonicoDG7 ⟨2025, 2, 13⟩ .napo = false ∧
    esDiaFeriadoAmazonicoDG7 ⟨2025, 1, 12⟩ .napo = false ∧
    esDiaFeriadoAmazonicoDG7 ⟨2025, 3, 12⟩ .napo = false ∧
    reglamentoNoRegresivoDG8 false = true ∧
    cumbreAnualValidaDG9 5 true = false ∧
    cumbreAnualValidaDG9 6 true = true ∧
    cumbreAnualValidaDG9 7 true = false ∧
    esMesReporteAreasInfluenciaDG10 2 = false ∧
    esMesReporteAreasInfluenciaDG10 3 = true ∧
    esMesReporteAreasInfluenciaDG10 4 = false ∧
    esMesReporteAreasInfluenciaDG10 5 = false ∧
    esMesReporteAreasInfluenciaDG10 6 = true ∧
    esMesReporteAreasInfluenciaDG10 7 = false ∧
    esMesReporteAreasInfluenciaDG10 8 = false ∧
    esMesReporteAreasInfluenciaDG10 9 = true ∧
    esMesReporteAreasInfluenciaDG10 10 = false ∧
    esMesReporteAreasInfluenciaDG10 11 = false ∧
    esMesReporteAreasInfluenciaDG10 12 = true ∧
    esMesReporteAreasInfluenciaDG10 13 = false := by
  decide

example :
    -- Disposiciones Transitorias (DT1 a DT20) fronteras exactas x-1, x, x+1
    enPlazoDT1 ⟨29⟩ = true ∧ enPlazoDT1 ⟨30⟩ = true ∧ enPlazoDT1 ⟨31⟩ = false ∧
    enPlazoDT2 ⟨119⟩ = true ∧ enPlazoDT2 ⟨120⟩ = true ∧ enPlazoDT2 ⟨121⟩ = false ∧
    enPlazoEstudioDT3 ⟨59⟩ ⟨89⟩ = true ∧
    enPlazoEstudioDT3 ⟨60⟩ ⟨90⟩ = true ∧
    enPlazoEstudioDT3 ⟨61⟩ ⟨90⟩ = false ∧
    enPlazoEstudioDT3 ⟨60⟩ ⟨91⟩ = false ∧
    enPlazoDT4 ⟨89⟩ = true ∧ enPlazoDT4 ⟨90⟩ = true ∧ enPlazoDT4 ⟨91⟩ = false ∧
    enPlazoDT5 ⟨44⟩ = true ∧ enPlazoDT5 ⟨45⟩ = true ∧ enPlazoDT5 ⟨46⟩ = false ∧
    enPlazoDT6 ⟨89⟩ = true ∧ enPlazoDT6 ⟨90⟩ = true ∧ enPlazoDT6 ⟨91⟩ = false ∧
    enPlazoDT7 ⟨89⟩ = true ∧ enPlazoDT7 ⟨90⟩ = true ∧ enPlazoDT7 ⟨91⟩ = false ∧
    enPlazoDT8 ⟨119⟩ = true ∧ enPlazoDT8 ⟨120⟩ = true ∧ enPlazoDT8 ⟨121⟩ = false ∧
    enPlazoDT9 ⟨179⟩ = true ∧ enPlazoDT9 ⟨180⟩ = true ∧ enPlazoDT9 ⟨181⟩ = false ∧
    cumplePlazosCreacionUnivDT10 ⟨59⟩ ⟨89⟩ ⟨17⟩ = true ∧
    cumplePlazosCreacionUnivDT10 ⟨60⟩ ⟨90⟩ ⟨18⟩ = true ∧
    cumplePlazosCreacionUnivDT10 ⟨61⟩ ⟨90⟩ ⟨18⟩ = false ∧
    cumplePlazosCreacionUnivDT10 ⟨60⟩ ⟨91⟩ ⟨18⟩ = false ∧
    cumplePlazosCreacionUnivDT10 ⟨60⟩ ⟨90⟩ ⟨19⟩ = false ∧
    enPlazoDT11 ⟨89⟩ = true ∧ enPlazoDT11 ⟨90⟩ = true ∧ enPlazoDT11 ⟨91⟩ = false ∧
    enPlazoDT12 ⟨179⟩ = true ∧ enPlazoDT12 ⟨180⟩ = true ∧ enPlazoDT12 ⟨181⟩ = false ∧
    enPlazoDT13 ⟨89⟩ = true ∧ enPlazoDT13 ⟨90⟩ = true ∧ enPlazoDT13 ⟨91⟩ = false ∧
    cumpleDomicilioYDeclaracionDT14 ⟨89⟩ true = true ∧
    cumpleDomicilioYDeclaracionDT14 ⟨90⟩ true = true ∧
    cumpleDomicilioYDeclaracionDT14 ⟨91⟩ true = false ∧
    enPlazoDT15 ⟨59⟩ = true ∧ enPlazoDT15 ⟨60⟩ = true ∧ enPlazoDT15 ⟨61⟩ = false ∧
    enPlazoDT16 ⟨29⟩ = true ∧ enPlazoDT16 ⟨30⟩ = true ∧ enPlazoDT16 ⟨31⟩ = false ∧
    enPlazoDT17 ⟨59⟩ = true ∧ enPlazoDT17 ⟨60⟩ = true ∧ enPlazoDT17 ⟨61⟩ = false ∧
    enPlazoDT18 ⟨29⟩ = true ∧ enPlazoDT18 ⟨30⟩ = true ∧ enPlazoDT18 ⟨31⟩ = false ∧
    enPlazoDT19 ⟨29⟩ ⟨89⟩ = true ∧
    enPlazoDT19 ⟨30⟩ ⟨90⟩ = true ∧
    enPlazoDT19 ⟨31⟩ ⟨90⟩ = false ∧
    enPlazoDT19 ⟨30⟩ ⟨91⟩ = false ∧
    comisionUnivValidaDT20 5 true = false ∧
    comisionUnivValidaDT20 6 true = true ∧
    comisionUnivValidaDT20 7 true = false := by
  decide

example :
    -- Disposiciones Reformatorias (DR1 a DR8), Derogatoria y Final
    consejoIntegraSNP_DR1 true = true ∧
    aplicaEstimuloCOOTADDR2 true false ⟨2999⟩ = false ∧
    aplicaEstimuloCOOTADDR2 true false ⟨3000⟩ = false ∧
    aplicaEstimuloCOOTADDR2 true false ⟨3001⟩ = true ∧
    cambioDomicilioHidrocarburosPermitidoDR3 .asociacion false = false ∧
    cambioDomicilioHidrocarburosPermitidoDR3 .asociacion true = true ∧
    calculoAporteDR4 ⟨10000⟩ = ⟨300⟩ ∧
    calculoAporteDR5 ⟨10000⟩ ⟨10000⟩ = ⟨1700⟩ ∧
    calculoAporteDR5 ⟨10000⟩ ⟨0⟩ = ⟨1200⟩ ∧
    calculoAporteDR5 ⟨0⟩ ⟨10000⟩ = ⟨500⟩ ∧
    calculoAporteDR6 ⟨10000⟩ = ⟨6000⟩ ∧
    calculoAporteDR7 ⟨10000⟩ ⟨10000⟩ = ⟨4200⟩ ∧
    calculoAporteDR7 ⟨10000⟩ ⟨0⟩ = ⟨3000⟩ ∧
    calculoAporteDR7 ⟨0⟩ ⟨10000⟩ = ⟨1200⟩ ∧
    calculoAporteDR8 ⟨10000⟩ = ⟨1200⟩ ∧
    normaDerogadaDP1 true = true ∧
    leyVigenteDesdeRO_DF1 true ⟨2018, 5, 21⟩ ⟨2018, 5, 21⟩ = true ∧
    leyVigenteDesdeRO_DF1 true ⟨2018, 5, 20⟩ ⟨2018, 5, 21⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_PlanificacionYDesarrolloIntegralDeLa
