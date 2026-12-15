import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_DefensaNacional

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de la Defensa Nacional**
(R.O. 4, Suplemento, 19-01-2007; 80/80 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 80 unidades oficiales (`art-1` a `disposicion-transitoria-cuarta`),
  incluyendo la estructura orgánica de la defensa nacional, competencias y delegación
  presidencial (Arts. 3–5), atribuciones ministeriales y del CC.FF.AA. con silencio
  administrativo positivo de 45 días (Art. 16), elegibilidad, período de 2 años y cese
  del Jefe del CC.FF.AA. y Comandantes Generales (Arts. 19 y 31), la cadena completa de
  5 Consejos reguladores e instancias recursivas hasta el Ministro (Arts. 33–49),
  personal permanente, reserva instruida (5 años) y sin instrucción (18–55 años)
  (Arts. 55–63), fuerza auxiliar y órganos de apoyo (Arts. 64–66), y disposiciones
  generales y transitorias (incl. 120 días de la Disposición Transitoria Cuarta).
-/

namespace LeyesEc.Fase7B.NivelB.LO_DefensaNacional

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (80/80 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-la-defensa-nacional"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 80
  , fechaVigenciaDesde := 20070119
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
  , "art-13-innum-1"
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
  , "art-56"
  , "art-57"
  , "art-58"
  , "art-59"
  , "art-60"
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-65"
  , "art-66"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-general-novena"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

/-- Ramas operativas principales de las Fuerzas Armadas (Arts. 21, 25). -/
inductive RamaFuerzaArmada where
  | terrestre
  | naval
  | aerea
  deriving DecidableEq, Repr, BEq

/-- Misiones constitucionales y legales de las Fuerzas Armadas (Art. 2). -/
inductive MisionFuerzasArmadas where
  | defenderSoberaniaIntegridad
  | protegerDerechosLibertadesGarantias
  | intervenirSeguridadSegunLey
  | actividadEconomicaDefensa
  deriving DecidableEq, Repr, BEq

/-- Ámbito de ejercicio de las atribuciones presidenciales sobre las FF.AA. (Art. 3). -/
inductive AmbitoFuncionPresidencial where
  | politicoAdministrativo
  | militarEstrategico
  deriving DecidableEq, Repr, BEq

/-- Escenarios de conflicto externo que habilitan dirección política de guerra (Art. 4). -/
inductive EscenarioConflictoExterno where
  | pazNormal
  | inminenteAgresionExterna
  | guerraInternacional
  deriving DecidableEq, Repr, BEq

/-- Escenarios internos de estado de excepción o emergencia (Art. 5). -/
inductive EscenarioExcepcionInterna where
  | normalidad
  | graveConmocionInterna
  | catastrofeNatural
  deriving DecidableEq, Repr, BEq

/-- Órganos de la Defensa Nacional enumerados en el Art. 6. -/
inductive OrganoDefensaNacional where
  | consejoSeguridadPublicaEstado
  | ministerioDefensaNacional
  | comandoConjuntoFFAA
  | ramaFuerza (rama : RamaFuerzaArmada)
  | organoReguladorPersonal
  | organoAsesor
  | entidadAdscritaDependienteApoyo
  | consejoSeguridadNacionalDerogado
  deriving DecidableEq, Repr, BEq

/-- Autoridades con facultad de designación o conformación en el nivel ministerial (Arts. 6, 9, 12, 13). -/
inductive AutoridadDefensa where
  | presidenteRepublica
  | ministroDefensa
  | subsecretarioGeneral
  | viceministroDefensa
  | jefeComandoConjunto
  | comandanteGeneralFuerza (rama : RamaFuerzaArmada)
  deriving DecidableEq, Repr, BEq

/-- Naturaleza funcional de órganos del Ministerio de Defensa (Arts. 8, 11, 13-innum-1). -/
inductive ComponenteMinisterioDefensa where
  | ministro
  | subsecretarioGeneral
  | subsecretarias
  | asesoramientoYPlanificacion
  | control
  | administrativo
  | desarrollo
  deriving DecidableEq, Repr, BEq

/-- Modalidad de actuación de autoridades delegadas en el Ministerio (Arts. 12, 13). -/
inductive ModalidadActuacionSubordinada where
  | atribucionPropiaAutonoma
  | porDelegacionTitular
  | porSubrogacionTitular
  deriving DecidableEq, Repr, BEq

/-- Clasificación de cargos en el Ministerio de Defensa (Art. 14). -/
inductive NaturalezaCargoMinisterio where
  | profesionMilitar
  | servicioCivil
  deriving DecidableEq, Repr, BEq

/-- Tipo de personal vinculado al sector defensa (Arts. 14, 59). -/
inductive TipoPersonalDefensa where
  | militarServicioActivo (rama : RamaFuerzaArmada)
  | servidorPublicoCivil
  deriving DecidableEq, Repr, BEq

/-- Atribuciones del Ministro de Defensa Nacional (Art. 10). -/
inductive AtribucionMinistroDefensa where
  | administrarFFAA
  | representarLegalmenteMinisterioYRamas
  | dirigirPoliticaDefensa
  | proformasPresupuestarias
  | vicepresidenteJuntaDefensaNacional
  | delegarRepresentacionLegal
  | resolverImpugnacionesConsejoSupremo
  | garantizarDerechosHumanos
  deriving DecidableEq, Repr, BEq

/-- Atribuciones principales del Comando Conjunto de las FF.AA. (Art. 16). -/
inductive AtribucionCCFFAA where
  | conduccionEstrategicaDelegada
  | planificacionSeguridadYAuxiliar
  | proformasPresupuestariasMilitares
  | doctrinaConjuntaEInteroperabilidad
  | calificarRecursosEstrategicos
  | controlArmasExplosivosAfines
  | misionesInternacionalesPaz
  | informesZonasSeguridadYReservadas
  deriving DecidableEq, Repr, BEq

/-- Componentes orgánicos del Comando Conjunto de las FF.AA. (Art. 17). -/
inductive ComponenteCCFFAA where
  | comando
  | organoOperativo
  | organoPlaneamientoAsesoramiento
  | organoTecnicoAdministrativo
  deriving DecidableEq, Repr, BEq

/-- Miembros integrantes del Comando del CC.FF.AA. (Art. 18). -/
inductive MiembroComandoCCFFAA where
  | jefeComandoConjunto
  | comandanteTerrestre
  | comandanteNaval
  | comandanteAerea
  deriving DecidableEq, Repr, BEq

/-- Causales de cesación definitiva del Jefe del CC.FF.AA. y Comandantes Generales (Arts. 19, 31). -/
inductive CausalCeseMando where
  | ninguna
  | terminacionPeriodo
  | fallecimiento
  | separacionVoluntariaServicioActivo
  | incapacidadDeclaradaCSFA
  | incompatibilidadComprobada
  | tiempoMaximoServicioMilitar
  | designadoJefeCCFFAA
  | decisionPresidencial
  deriving DecidableEq, Repr, BEq

/-- Atribuciones del Jefe del Comando Conjunto (Art. 20). -/
inductive AtribucionJefeCCFFAA where
  | dirigirCCFFAA
  | comandarPreparacionYEmpleo
  | integrarCOSEPE
  | informarPresidenteViaMinistro
  | conducirOperacionesExcepcionDelegadas
  | coordinarPermanentementeCOSEPE
  deriving DecidableEq, Repr, BEq

/-- Componentes internos de cada Rama de las Fuerzas Armadas (Art. 27). -/
inductive ComponenteRamaFuerza where
  | comandoGeneralFuerza
  | planeamientoYAsesoramiento
  | control
  | operativo
  | tecnicoAdministrativo
  | desarrollo
  | formacionInvestigacionPerfeccionamiento
  deriving DecidableEq, Repr, BEq

/-- Atribuciones de los Comandantes Generales de Fuerza (Art. 32). -/
inductive AtribucionComandanteFuerza where
  | comandarYAdministrarFuerza
  | elaborarPlanificacionSometidaCCFFAA
  | dirigirParticipacionDesarrollo
  | politicasReglamentoOrganicoYPresupuesto
  | conformarComandoConjunto
  deriving DecidableEq, Repr, BEq

/-- Grados y categorías militares sujetos a los órganos reguladores (Arts. 34–49). -/
inductive GradoMilitar where
  | generalEjercitoODivision
  | generalBrigadaOCoronel
  | tenienteCoronelOMayor
  | oficialSubalterno
  | personalTropa
  deriving DecidableEq, Repr, BEq

/-- Órganos reguladores y de alzada en materia de situación militar y profesional (Arts. 33–49, 10 n). -/
inductive AutoridadResolucion where
  | consejoPersonalTropa
  | consejoOficialesSubalternos
  | consejoOficialesSuperiores
  | consejoOficialesGeneralesFuerza
  | consejoSupremoFFAA
  | ministroDefensa
  deriving DecidableEq, Repr, BEq

/-- Materias de competencia de los Consejos reguladores (Arts. 36, 38, 41, 44, 47). -/
inductive MateriaConsejo where
  | situacionMilitarYProfesional
  | calificacionAscenso
  | apelacionConsejoInferior
  | seleccionAgregaduriasYExterior
  deriving DecidableEq, Repr, BEq

/-- Recursos administrativos militares previstos en los Arts. 37, 40, 43, 46 y 49. -/
inductive RecursoMilitar where
  | reconsideracionOReposicion
  | apelacion
  deriving DecidableEq, Repr, BEq

/-- Órganos asesores enumerados en el Art. 50. -/
inductive OrganoAsesor where
  | consejoGeneralesOAlmirantesFuerza
  | consejoAmpliadoOficialesGenerales
  | otroConsejoNecesario
  deriving DecidableEq, Repr, BEq

/-- Composición de efectivos de las FF.AA. (Arts. 55–57, 60). -/
inductive CondicionEfectivos where
  | fuerzasArmadasPermanentes
  | reservas
  deriving DecidableEq, Repr, BEq

/-- Categorías del personal militar permanente en servicio activo (Art. 56). -/
inductive CategoriaPermanente where
  | oficiales
  | aspirantesOficiales
  | tropa
  | aspirantesTropa
  | conscriptos
  deriving DecidableEq, Repr, BEq

/-- Clasificación del personal militar en servicio activo (Art. 57). -/
inductive ClasificacionServicioActivo where
  | arma
  | tecnicos
  | servicios
  | especialistas
  deriving DecidableEq, Repr, BEq

/-- Clasificación de las reservas y situación ciudadana frente al servicio militar (Arts. 60–62). -/
inductive TipoReserva where
  | reservaInstruida
  | reservaSinInstruccion
  | noClasificadoEnReserva
  deriving DecidableEq, Repr, BEq

/-- Origen de ciudadanía/militar para evaluar pertenencia a la Reserva Instruida (Art. 61). -/
inductive OrigenReservaInstruida where
  | oficialOTropaServicioPasivo
  | conscriptoLicenciado (aniosDisposicion : Anios)
  | oficialOTropaReservaConCurso
  | ciudadanoSinConscripcion
  deriving DecidableEq, Repr, BEq

/-- Régimen laboral aplicable al personal civil vs militar (Art. 59). -/
inductive RegimenLaboralDefensa where
  | leyPersonalFuerzasArmadas
  | leyOrganicaServicioPublico
  deriving DecidableEq, Repr, BEq

/-- Instituciones consideradas órganos de apoyo a la defensa (Art. 65). -/
inductive TipoOrganoApoyo where
  | aviacionCivil
  | comisionesTransito
  | cuerposBomberos
  | marinaMercante
  | companiasSeguridadPrivada
  | policiasMunicipales
  | otraInstitucionSimilar
  deriving DecidableEq, Repr, BEq

/-- Causales específicas de estado de excepción para subordinación al CC.FF.AA. (Art. 66). -/
inductive CausalEstadoExcepcion where
  | inminenteAgresionExterna
  | graveConmocionInterna
  | otraCalamidadNoComprendida
  deriving DecidableEq, Repr, BEq

/-- Normas expresamente derogadas o reformadas en la Disposición Transitoria Tercera. -/
inductive NormaMencionadaDT3 where
  | art10Transnave
  | art11Dine
  | art15Diaf
  | referenciaJuntaDefensaLeyesEconomicas
  | ds185FianzasJuntaDefensa
  | art99LitEServicioMilitar
  | ds701De1971
  | leyOrganicaFFAA1990
  | otraNormaCompatible
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt2AmbitosSeguridad : FormalisationBoundary :=
  { unidadId := "art-2"
  , conceptoIndeterminado :=
      "Ámbitos relacionados con la seguridad y actividades económicas exclusivamente relacionadas con la defensa nacional"
  , motivoAbstencion :=
      "La determinación material de qué ámbitos conexos a la seguridad o qué actividades económicas guardan relación exclusiva con la defensa nacional depende de apreciación estratégica y normativa sectorial vigente."
  , autoridadInterprete :=
      "Presidente de la República, Ministro de Defensa Nacional y Corte Constitucional en control constitucional"
  }

def fronteraArt4InminenteAgresion : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Inminente agresión externa y contenido de la planificación militar"
  , motivoAbstencion :=
      "La calificación geopolítica de inminencia de una agresión externa y la delimitación reservada de zonas en planes militares no admiten umbral numérico previo."
  , autoridadInterprete :=
      "Presidente de la República con asesoramiento del Comando Conjunto de las FF.AA."
  }

def fronteraArt16RecursosEstrategicos : FormalisationBoundary :=
  { unidadId := "art-16"
  , conceptoIndeterminado :=
      "Calificación de recursos estratégicos relacionados con la seguridad nacional y fundamentación estratégica de informes"
  , motivoAbstencion :=
      "Los criterios técnicos de suficiencia de fundamentación y calificación estratégica son cualitativos; solo el plazo máximo de 45 días y el silencio favorable son deterministas."
  , autoridadInterprete :=
      "Comando Conjunto de las Fuerzas Armadas"
  }

def fronteraArt23EnLoPosible : FormalisationBoundary :=
  { unidadId := "art-23"
  , conceptoIndeterminado :=
      "Directores del Estado Mayor del CC.FF.AA. serán en lo posible más antiguos que los titulares de direcciones de las respectivas Fuerzas"
  , motivoAbstencion :=
      "La cláusula 'en lo posible' introduce un estándar de flexibilidad administrativa ante disponibilidad de cuadros de antigüedad."
  , autoridadInterprete :=
      "Jefe del Comando Conjunto de las Fuerzas Armadas y Ministro de Defensa Nacional"
  }

def fronteraArt53InteresEstrategico : FormalisationBoundary :=
  { unidadId := "art-53"
  , conceptoIndeterminado :=
      "Actividades de interés estratégico y límite de no distraer a las FF.AA. de sus funciones específicas"
  , motivoAbstencion :=
      "La ponderación operativa de cuándo una entidad adscrita distrae a la fuerza de su misión constitucional es cualitativa y casuística."
  , autoridadInterprete :=
      "Ministerio de Defensa Nacional y leyes constitutivas de cada entidad"
  }

def fronteraArt62IdoneidadMilitar : FormalisationBoundary :=
  { unidadId := "art-62"
  , conceptoIndeterminado :=
      "Ciudadanos ecuatorianos idóneos para el servicio militar"
  , motivoAbstencion :=
      "La idoneidad psicofísica y aptitud médica para el servicio militar remiten a valoración técnica reglamentaria; solo la franja etaria 18-55 años es determinista."
  , autoridadInterprete :=
      "Dirección de Movilización / Comando Conjunto conforme a reglamentos de reclutamiento"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Constantes legales verificables
def plazoMaximoInformeCCFFAAArt16 : Dias := ⟨45⟩
def rangoMaximoElegibleArt19 : Nat := 3
def periodoMandatoJefeArt19 : Anios := ⟨2⟩
def rangoMaximoElegibleArt31 : Nat := 3
def periodoMandatoComandanteArt31 : Anios := ⟨2⟩
def miembrosConVotoCSFAArt35 : Nat := 5
def numVocalesTitularesSuperioresArt42 : Nat := 4
def numVocalesSuplentesSuperioresArt42 : Nat := 4
def numVocalesTenientesCoronelesSubalternosArt45 : Nat := 4
def numTenientesCoronelesTropaArt48 : Nat := 4
def numSuboficialesMayoresTropaArt48 : Nat := 2
def aniosConscriptoReservaInstruidaArt61 : Anios := ⟨5⟩
def edadMinReservaSinInstruccionArt62 : Anios := ⟨18⟩
def edadMaxReservaSinInstruccionArt62 : Anios := ⟨55⟩
def plazoUnidadJurisdiccionalDT4 : Dias := ⟨120⟩
def fechaPublicacionLey : FechaCalendario := ⟨2007, 1, 19⟩

-- Art. 2
def actividadEconomicaPermitidaArt2 (relacionExclusivaDefensa : Bool) : Bool :=
  relacionExclusivaDefensa

def intervencionSeguridadArt2 (m : MisionFuerzasArmadas) (conformeOrdenamiento : Bool) : Bool :=
  match m with
  | .defenderSoberaniaIntegridad => true
  | .protegerDerechosLibertadesGarantias => true
  | .intervenirSeguridadSegunLey => conformeOrdenamiento
  | .actividadEconomicaDefensa => conformeOrdenamiento

-- Art. 3
def organoImplementacionPresidencialArt3 (ambito : AmbitoFuncionPresidencial) : AutoridadDefensa :=
  match ambito with
  | .politicoAdministrativo => .ministroDefensa
  | .militarEstrategico => .jefeComandoConjunto

def ejerceFuncionDirectaArt3 (asumeDirectamente : Bool) (ambito : AmbitoFuncionPresidencial) : AutoridadDefensa :=
  if asumeDirectamente then .presidenteRepublica
  else organoImplementacionPresidencialArt3 ambito

-- Art. 4
def puedeDelegarMandoEstrategicoArt4
    (escenario : EscenarioConflictoExterno) (planMilitarAprobado : Bool) : Bool :=
  match escenario with
  | .pazNormal => false
  | .inminenteAgresionExterna => planMilitarAprobado
  | .guerraInternacional => planMilitarAprobado

def requiereDecretoDivisionZonasArt4 (escenario : EscenarioConflictoExterno) : Bool :=
  match escenario with
  | .pazNormal => false
  | .inminenteAgresionExterna => true
  | .guerraInternacional => true

-- Art. 5
def puedeDelegarAFuerzaTareaArt5
    (escenario : EscenarioExcepcionInterna) (estadoExcepcionDeclarado : Bool) : Bool :=
  match escenario with
  | .normalidad => false
  | .graveConmocionInterna => estadoExcepcionDeclarado
  | .catastrofeNatural => estadoExcepcionDeclarado

def cumpleDisposicionesEmergenciaArt5
    (estadoEmergenciaDeclarado cumpleLey cumpleDecreto : Bool) : Bool :=
  estadoEmergenciaDeclarado && cumpleLey && cumpleDecreto

-- Art. 6
def esOrganoDefensaNacionalArt6 (o : OrganoDefensaNacional) : Bool :=
  match o with
  | .consejoSeguridadNacionalDerogado => false
  | _ => true

def puedeConformarFuerzaTareaConjuntaArt6 (a : AutoridadDefensa) : Bool :=
  match a with
  | .presidenteRepublica => true
  | .ministroDefensa => true
  | _ => false

-- Art. 8, 9, 10, 11, 12, 13, 13-innum-1, 14
def naturalezaMinisterioDefensaArt8 : String :=
  "organo-politico-estrategico-administrativo"

def quienEjerceMinisterioDefensaArt9 (ausenciaOImpedimentoTitular : Bool) : AutoridadDefensa :=
  if ausenciaOImpedimentoTitular then .subsecretarioGeneral else .ministroDefensa

def autoridadDesignaCargoArt9 (cargo : AutoridadDefensa) : Option AutoridadDefensa :=
  match cargo with
  | .ministroDefensa => some .presidenteRepublica
  | .subsecretarioGeneral => some .ministroDefensa
  | _ => none

def ministroTieneAtribucionArt10 (_a : AtribucionMinistroDefensa) : Bool :=
  true

def ministroPuedeDelegarRepresentacionArt10
    (delegatario : AutoridadDefensa) (conformeEJAFE : Bool) : Bool :=
  if !conformeEJAFE then false
  else
    match delegatario with
    | .subsecretarioGeneral => true
    | .jefeComandoConjunto => true
    | .comandanteGeneralFuerza _ => true
    | _ => false

def ministroResuelveImpugnacionCSFAArt10 (contraResolucionCSFA : Bool) : Bool :=
  contraResolucionCSFA

def esComponenteMinisterioArt11 (c : ComponenteMinisterioDefensa) : Bool :=
  match c with
  | .ministro => true
  | .subsecretarioGeneral => true
  | .subsecretarias => true
  | .asesoramientoYPlanificacion => true
  | .control => true
  | .administrativo => true
  | .desarrollo => true

def actuacionPorDelegacionOSubrogacion (m : ModalidadActuacionSubordinada) : Bool :=
  match m with
  | .atribucionPropiaAutonoma => false
  | .porDelegacionTitular => true
  | .porSubrogacionTitular => true

def subsecretarioGeneralPuedeActuarArt12 (m : ModalidadActuacionSubordinada) : Bool :=
  actuacionPorDelegacionOSubrogacion m

def dependienteDeSubsecretariasArt12 (c : ComponenteMinisterioDefensa) : Bool :=
  match c with
  | .administrativo => true
  | .desarrollo => true
  | _ => false

def viceministroPuedeActuarArt13 (creadoPorMinistro : Bool) (m : ModalidadActuacionSubordinada) : Bool :=
  creadoPorMinistro && actuacionPorDelegacionOSubrogacion m

def organoMinisterioValidoArt13Innum (c : ComponenteMinisterioDefensa) : Bool :=
  match c with
  | .asesoramientoYPlanificacion => true
  | .control => true
  | .administrativo => true
  | .desarrollo => true
  | _ => false

def personalAptoCargoMinisterioArt14
    (cargo : NaturalezaCargoMinisterio) (persona : TipoPersonalDefensa) : Bool :=
  match cargo, persona with
  | .profesionMilitar, .militarServicioActivo _ => true
  | .servicioCivil, .servidorPublicoCivil => true
  | _, _ => false

-- Art. 15, 16, 17, 18
def rolComandoConjuntoArt15 (c : ComponenteCCFFAA) : Bool :=
  match c with
  | .comando => true
  | .organoOperativo => true
  | .organoPlaneamientoAsesoramiento => true
  | .organoTecnicoAdministrativo => true

def evaluarInformePrevioCCFFAAArt16
    (emitido fundamentado enZonaDelimitada : Bool) (diasTranscurridos : Dias) : Bool :=
  if !enZonaDelimitada then false
  else if emitido then fundamentado
  else decide (diasTranscurridos.valor > plazoMaximoInformeCCFFAAArt16.valor)

def informeEsFavorablePorSilencioArt16 (emitido : Bool) (diasTranscurridos : Dias) : Bool :=
  !emitido && decide (diasTranscurridos.valor > plazoMaximoInformeCCFFAAArt16.valor)

def ccffaaTieneAtribucionArt16 (_a : AtribucionCCFFAA) : Bool :=
  true

def esComponenteCCFFAAArt17 (c : ComponenteCCFFAA) : Bool :=
  rolComandoConjuntoArt17 c
where
  rolComandoConjuntoArt17 : ComponenteCCFFAA → Bool
    | _ => true

def esMiembroComandoArt18 (m : MiembroComandoCCFFAA) : Bool :=
  match m with
  | .jefeComandoConjunto => true
  | .comandanteTerrestre => true
  | .comandanteNaval => true
  | .comandanteAerea => true

-- Art. 19, 20, 21, 22, 23, 24
def esElegibleJefeCCFFAAArt19
    (rangoAntiguedad : Nat) (enServicioActivo esOficialGeneral : Bool) : Bool :=
  enServicioActivo && esOficialGeneral &&
  decide (1 ≤ rangoAntiguedad && rangoAntiguedad ≤ rangoMaximoElegibleArt19)

def debeCesarMandoComun
    (aniosEnCargo : Anios) (periodo : Anios) (conflictoBelicoInternacional : Bool)
    (causal : CausalCeseMando) : Bool :=
  match causal with
  | .ninguna => false
  | .terminacionPeriodo =>
      decide (aniosEnCargo.valor ≥ periodo.valor) && !conflictoBelicoInternacional
  | _ => true

def debeCesarJefeCCFFAAArt19
    (aniosEnCargo : Anios) (conflictoBelicoInternacional : Bool)
    (causal : CausalCeseMando) : Bool :=
  match causal with
  | .designadoJefeCCFFAA => false
  | _ => debeCesarMandoComun aniosEnCargo periodoMandatoJefeArt19 conflictoBelicoInternacional causal

def reemplazoTemporalJefeCCFFAAArt19 (esOficialGeneralMasAntiguoFFAA : Bool) : Bool :=
  esOficialGeneralMasAntiguoFFAA

def jefeCCFFAATieneAtribucionArt20 (_a : AtribucionJefeCCFFAA) : Bool :=
  true

def esOrganoOperativoCCFFAAArt21 (esRamaPrincipal esMedioOperativoPropio : Bool) : Bool :=
  esRamaPrincipal || esMedioOperativoPropio

def competenciaOrganoPlaneamientoArt22 (apoyaConduccionEstrategicaYConjunta : Bool) : Bool :=
  apoyaConduccionEstrategicaYConjunta

def puedeSerJefeEstadoMayorCCFFAAArt23
    (esOficialGeneralDeArma enServicioActivo pedidoJefeCCFFAA designadoPorMinistro : Bool) : Bool :=
  esOficialGeneralDeArma && enServicioActivo && pedidoJefeCCFFAA && designadoPorMinistro

def directorEstadoMayorPreferenteArt23 (masAntiguoQueTitularFuerza : Bool) : Bool :=
  masAntiguoQueTitularFuerza

def funcionOrganoTecnicoAdminArt24 (apoyaCCFFAAUOperativos : Bool) : Bool :=
  apoyaCCFFAAUOperativos

-- Art. 25, 27, 28, 30, 31, 32
def esRamaPrincipalFFAAArt25 (r : RamaFuerzaArmada) : Bool :=
  match r with
  | .terrestre => true
  | .naval => true
  | .aerea => true

def esComponenteRamaArt27 (c : ComponenteRamaFuerza) : Bool :=
  match c with
  | .comandoGeneralFuerza => true
  | .planeamientoYAsesoramiento => true
  | .control => true
  | .operativo => true
  | .tecnicoAdministrativo => true
  | .desarrollo => true
  | .formacionInvestigacionPerfeccionamiento => true

def rolComandoGeneralFuerzaArt28 (ejerceComandoYAdministracion : Bool) : Bool :=
  ejerceComandoYAdministracion

def esMaximoOrganoRamaArt30 (c : ComponenteRamaFuerza) : Bool :=
  match c with
  | .comandoGeneralFuerza => true
  | _ => false

def esElegibleComandanteFuerzaArt31
    (rangoAntiguedadFuerza : Nat) (enServicioActivo esOficialGeneral : Bool) : Bool :=
  enServicioActivo && esOficialGeneral &&
  decide (1 ≤ rangoAntiguedadFuerza && rangoAntiguedadFuerza ≤ rangoMaximoElegibleArt31)

def debeCesarComandanteFuerzaArt31
    (aniosEnCargo : Anios) (conflictoBelicoInternacional : Bool)
    (causal : CausalCeseMando) : Bool :=
  debeCesarMandoComun aniosEnCargo periodoMandatoComandanteArt31 conflictoBelicoInternacional causal

def reemplazoTemporalComandanteFuerzaArt31 (esJefeEstadoMayorDeFuerza : Bool) : Bool :=
  esJefeEstadoMayorDeFuerza

def comandanteFuerzaTieneAtribucionArt32 (_a : AtribucionComandanteFuerza) : Bool :=
  true

-- Art. 33–49: Órganos reguladores, integración y cadena recursiva
def garantizaDebidoProcesoArt33 (a : AutoridadResolucion) : Bool :=
  match a with
  | .ministroDefensa => false
  | _ => true

def organoPrimeraInstanciaArt34 (g : GradoMilitar) : AutoridadResolucion :=
  match g with
  | .generalEjercitoODivision => .consejoSupremoFFAA
  | .generalBrigadaOCoronel => .consejoOficialesGeneralesFuerza
  | .tenienteCoronelOMayor => .consejoOficialesSuperiores
  | .oficialSubalterno => .consejoOficialesSubalternos
  | .personalTropa => .consejoPersonalTropa

def siguienteInstanciaApelacion (a : AutoridadResolucion) : Option AutoridadResolucion :=
  match a with
  | .consejoPersonalTropa => some .consejoOficialesSubalternos
  | .consejoOficialesSubalternos => some .consejoOficialesSuperiores
  | .consejoOficialesSuperiores => some .consejoOficialesGeneralesFuerza
  | .consejoOficialesGeneralesFuerza => some .consejoSupremoFFAA
  | .consejoSupremoFFAA => some .ministroDefensa
  | .ministroDefensa => none

def nivelJerarquicoResolucion (a : AutoridadResolucion) : Nat :=
  match a with
  | .consejoPersonalTropa => 1
  | .consejoOficialesSubalternos => 2
  | .consejoOficialesSuperiores => 3
  | .consejoOficialesGeneralesFuerza => 4
  | .consejoSupremoFFAA => 5
  | .ministroDefensa => 6

def integracionCSFACompletaArt35 (miembrosConVoto : Nat) : Bool :=
  decide (miembrosConVoto == miembrosConVotoCSFAArt35)

def suplenteCSFAArt35 (esComandanteGeneral titularJefeEstadoMayorCCFFAA : Bool) : String :=
  if esComandanteGeneral then "jefe-estado-mayor-de-fuerza"
  else if titularJefeEstadoMayorCCFFAA then "director-operaciones-ccffaa"
  else "sin-suplencia"

def consejoSupremoCompetenteArt36 (m : MateriaConsejo) (g : GradoMilitar) : Bool :=
  match m, g with
  | .situacionMilitarYProfesional, .generalEjercitoODivision => true
  | .calificacionAscenso, .generalEjercitoODivision => true
  | .apelacionConsejoInferior, .generalBrigadaOCoronel => true
  | _, _ => false

def instanciaRecursoArt37 (r : RecursoMilitar) : AutoridadResolucion :=
  match r with
  | .reconsideracionOReposicion => .consejoSupremoFFAA
  | .apelacion => .ministroDefensa

def consejoGeneralesFuerzaCompetenteArt38 (m : MateriaConsejo) (g : GradoMilitar) : Bool :=
  match m, g with
  | .situacionMilitarYProfesional, .generalBrigadaOCoronel => true
  | .calificacionAscenso, .generalBrigadaOCoronel => true
  | .apelacionConsejoInferior, .tenienteCoronelOMayor => true
  | .seleccionAgregaduriasYExterior, _ => true
  | _, _ => false

def puedeIntegrarConsejoGeneralesArt39
    (esOficialGeneralOAlmiranteFuerza esJefeCCFFAA : Bool) : Bool :=
  esOficialGeneralOAlmiranteFuerza && !esJefeCCFFAA

def instanciaRecursoArt40 (r : RecursoMilitar) : AutoridadResolucion :=
  match r with
  | .reconsideracionOReposicion => .consejoOficialesGeneralesFuerza
  | .apelacion => .consejoSupremoFFAA

def consejoSuperioresCompetenteArt41 (m : MateriaConsejo) (g : GradoMilitar) : Bool :=
  match m, g with
  | .situacionMilitarYProfesional, .tenienteCoronelOMayor => true
  | .calificacionAscenso, .tenienteCoronelOMayor => true
  | .apelacionConsejoInferior, .oficialSubalterno => true
  | _, _ => false

def composicionValidaConsejoSuperioresArt42 (coronelesTitulares suplentes : Nat) : Bool :=
  decide (coronelesTitulares == numVocalesTitularesSuperioresArt42 &&
          suplentes == numVocalesSuplentesSuperioresArt42)

def instanciaRecursoArt43 (r : RecursoMilitar) : AutoridadResolucion :=
  match r with
  | .reconsideracionOReposicion => .consejoOficialesSuperiores
  | .apelacion => .consejoOficialesGeneralesFuerza

def consejoSubalternosCompetenteArt44 (m : MateriaConsejo) (g : GradoMilitar) : Bool :=
  match m, g with
  | .situacionMilitarYProfesional, .oficialSubalterno => true
  | .calificacionAscenso, .oficialSubalterno => true
  | .apelacionConsejoInferior, .personalTropa => true
  | _, _ => false

def composicionValidaConsejoSubalternosArt45 (tenientesCoroneles : Nat) : Bool :=
  decide (tenientesCoroneles == numVocalesTenientesCoronelesSubalternosArt45)

def instanciaRecursoArt46 (r : RecursoMilitar) : AutoridadResolucion :=
  match r with
  | .reconsideracionOReposicion => .consejoOficialesSubalternos
  | .apelacion => .consejoOficialesSuperiores

def consejoTropaCompetenteArt47 (m : MateriaConsejo) (g : GradoMilitar) : Bool :=
  match m, g with
  | .calificacionAscenso, .personalTropa => true
  | .seleccionAgregaduriasYExterior, .personalTropa => true
  | _, _ => false

def totalVocalesTropaArt48 : Nat :=
  numTenientesCoronelesTropaArt48 + numSuboficialesMayoresTropaArt48

def composicionValidaConsejoTropaArt48
    (tenientesCoroneles suboficialesMayores : Nat) : Bool :=
  decide (tenientesCoroneles == numTenientesCoronelesTropaArt48 &&
          suboficialesMayores == numSuboficialesMayoresTropaArt48 &&
          tenientesCoroneles + suboficialesMayores == totalVocalesTropaArt48)

def instanciaRecursoArt49 (r : RecursoMilitar) : AutoridadResolucion :=
  match r with
  | .reconsideracionOReposicion => .consejoPersonalTropa
  | .apelacion => .consejoOficialesSubalternos

-- Art. 50–54
def esOrganoAsesorArt50 (o : OrganoAsesor) : Bool :=
  match o with
  | .consejoGeneralesOAlmirantesFuerza => true
  | .consejoAmpliadoOficialesGenerales => true
  | .otroConsejoNecesario => true

def integraConsejoAsesorFuerzaArt51
    (esOficialGeneralOAlmirante enServicioActivo prestaServiciosEnPais esJefeCCFFAA : Bool) : Bool :=
  esOficialGeneralOAlmirante && enServicioActivo && prestaServiciosEnPais && !esJefeCCFFAA

def integraConsejoAmpliadoArt52
    (esOficialGeneralOAlmirante prestaServiciosEnPais : Bool) : Bool :=
  esOficialGeneralOAlmirante && prestaServiciosEnPais

def presidenteConsejoAmpliadoArt52
    (ministroPresente subsecretarioPresentePorDelegacion : Bool) : AutoridadDefensa :=
  if ministroPresente then .ministroDefensa
  else if subsecretarioPresentePorDelegacion then .subsecretarioGeneral
  else .jefeComandoConjunto

def entidadAdscritaPermitidaArt53
    (relacionExclusivaDefensa interesEstrategico noDistraeFuncionesEspecificas : Bool) : Bool :=
  relacionExclusivaDefensa && interesEstrategico && noDistraeFuncionesEspecificas

def jurisdiccionPenalMilitarValidaArt54
    (sometidaUnidadJurisdiccional establecidaPorJudicaturaYMinDef : Bool) : Bool :=
  sometidaUnidadJurisdiccional && establecidaPorJudicaturaYMinDef

-- Art. 55–63: Personal y Reservas
def esComponentePersonalArt55 (c : CondicionEfectivos) : Bool :=
  match c with
  | .fuerzasArmadasPermanentes => true
  | .reservas => true

def esMilitarServicioActivoArt56 (c : CategoriaPermanente) (enServicioActivo : Bool) : Bool :=
  match c with
  | .oficiales => enServicioActivo
  | .aspirantesOficiales => enServicioActivo
  | .tropa => enServicioActivo
  | .aspirantesTropa => enServicioActivo
  | .conscriptos => enServicioActivo

def clasificacionValidaArt57 (c : ClasificacionServicioActivo) : Bool :=
  match c with
  | .arma => true
  | .tecnicos => true
  | .servicios => true
  | .especialistas => true

def regimenAplicablePersonalArt59 (esMilitarServicioActivo : Bool) : RegimenLaboralDefensa :=
  if esMilitarServicioActivo then .leyPersonalFuerzasArmadas
  else .leyOrganicaServicioPublico

def esTipoReservaArt60 (r : TipoReserva) : Bool :=
  match r with
  | .reservaInstruida => true
  | .reservaSinInstruccion => true
  | .noClasificadoEnReserva => false

def perteneceReservaInstruidaArt61 (origen : OrigenReservaInstruida) : Bool :=
  match origen with
  | .oficialOTropaServicioPasivo => true
  | .conscriptoLicenciado aniosDisposicion =>
      decide (aniosDisposicion.valor ≥ aniosConscriptoReservaInstruidaArt61.valor)
  | .oficialOTropaReservaConCurso => true
  | .ciudadanoSinConscripcion => false

def perteneceReservaSinInstruccionArt62
    (ciudadanoEcuatoriano idoneoServicioMilitar cumplioConscripcion : Bool)
    (edad : Anios) : Bool :=
  ciudadanoEcuatoriano &&
  idoneoServicioMilitar &&
  !cumplioConscripcion &&
  decide (edadMinReservaSinInstruccionArt62.valor ≤ edad.valor &&
          edad.valor ≤ edadMaxReservaSinInstruccionArt62.valor)

def clasificarReservaCiudadano
    (origen : OrigenReservaInstruida)
    (ciudadanoEcuatoriano idoneoServicioMilitar : Bool)
    (edad : Anios) : TipoReserva :=
  if perteneceReservaInstruidaArt61 origen then .reservaInstruida
  else
    let cumplioConscripcion :=
      match origen with
      | .ciudadanoSinConscripcion => false
      | _ => true
    if perteneceReservaSinInstruccionArt62 ciudadanoEcuatoriano idoneoServicioMilitar
        cumplioConscripcion edad
    then .reservaSinInstruccion
    else .noClasificadoEnReserva

def sujetoAReentrenamientoArt63 (t : TipoReserva) (planificadoPorCCFFAA : Bool) : Bool :=
  esTipoReservaArt60 t && planificadoPorCCFFAA

-- Art. 64–66: Fuerza Auxiliar y Órganos de Apoyo
def policiaEsFuerzaAuxiliarArt64
    (enEstadoExcepcion defensaSoberaniaIntegridad : Bool) : Bool :=
  enEstadoExcepcion && defensaSoberaniaIntegridad

def esOrganoApoyoDefensaArt65 (_t : TipoOrganoApoyo) (capacidadApoyoOperaciones : Bool) : Bool :=
  capacidadApoyoOperaciones

def subordinadoACCFFAAArt66
    (estadoExcepcionDecretado : Bool) (causal : CausalEstadoExcepcion) : Bool :=
  if !estadoExcepcionDecretado then false
  else
    match causal with
    | .inminenteAgresionExterna => true
    | .graveConmocionInterna => true
    | .otraCalamidadNoComprendida => false

-- Disposiciones Generales y Transitorias
def publicacionSecretaDG1 (calificadoSecreto : Bool) : String :=
  if calificadoSecreto then "registro-oficial-reservado" else "registro-oficial-ordinario"

def responsableEdicionReservadaDG1 : AutoridadDefensa :=
  .jefeComandoConjunto

def esDocumentoOficialOrdenGeneralDG2 (autoridad : AutoridadDefensa) : Bool :=
  match autoridad with
  | .ministroDefensa => true
  | .jefeComandoConjunto => true
  | .comandanteGeneralFuerza _ => true
  | _ => false

def sujetoAJurisdiccionPenalMilitarDG4
    (militarServicioActivo infraccionEnEjercicioFunciones : Bool) : Bool :=
  militarServicioActivo && infraccionEnEjercicioFunciones

def autoridadPromulgaReglamentoDG5 : AutoridadDefensa :=
  .ministroDefensa

def colaboracionDesastresDG6 (esDesastreOContingencia : Bool) : Bool :=
  esDesastreOContingencia

def procedeMisionPazONUDG7 (conformePoliticaExterior requerimientoONU : Bool) : Bool :=
  conformePoliticaExterior && requerimientoONU

def usoPersonalBienesPermitidoDG8
    (actividadSectorPrivado _remunerada _conContrato : Bool) : Bool :=
  !actividadSectorPrivado

def actoAdministrativoValidoDG9 (motivado notificadoAlInteresado : Bool) : Bool :=
  motivado && notificadoAlInteresado

def sancionDisciplinariaValidaDG9 (motivado notificado oidoPreviamente : Bool) : Bool :=
  actoAdministrativoValidoDG9 motivado notificado && oidoPreviamente

def reglamentoAnteriorAplicableDT1
    (nuevoReglamentoExpedido seOponeALey : Bool) : Bool :=
  !nuevoReglamentoExpedido && !seOponeALey

def normaDerogadaExpresamenteDT3 (n : NormaMencionadaDT3) : Bool :=
  match n with
  | .otraNormaCompatible => false
  | _ => true

def estadoTransicionJusticiaDT4 (diasDesdePublicacion : Dias) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasDesdePublicacion ⟨0⟩ plazoUnidadJurisdiccionalDT4 false

def transicionJusticiaEnPlazoDT4 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoUnidadJurisdiccionalDT4.valor)

def leyVigenteEnFecha (publicadaEnRO : Bool) (fechaConsulta : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionLey fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 80/80
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: determina misiones, organización, atribuciones y relación de mando de los órganos de la defensa nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Misiones de las FF.AA., intervención en seguridad según ley (estándar abierto) y regla de actividades económicas exclusivas de defensa."
    , funcionesAsociadas := ["MisionFuerzasArmadas", "actividadEconomicaPermitidaArt2", "intervencionSeguridadArt2", "fronteraArt2AmbitosSeguridad"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Presidente de la República como máxima autoridad: canal político-administrativo (Ministerio) y militar-estratégico (CC.FF.AA.), o ejercicio directo."
    , funcionesAsociadas := ["AmbitoFuncionPresidencial", "organoImplementacionPresidencialArt3", "ejerceFuncionDirectaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Dirección política de la guerra y delegación estratégica/territorial ante inminente agresión externa o guerra internacional; decreto ejecutivo de zonas."
    , funcionesAsociadas := ["EscenarioConflictoExterno", "puedeDelegarMandoEstrategicoArt4", "requiereDecretoDivisionZonasArt4", "fronteraArt4InminenteAgresion"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Delegación de operaciones a Comandantes de Fuerzas de Tarea en grave conmoción interna o catástrofes, condicionada a declaratoria previa de estado de excepción."
    , funcionesAsociadas := ["EscenarioExcepcionInterna", "puedeDelegarAFuerzaTareaArt5", "cumpleDisposicionesEmergenciaArt5"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Catálogo de los órganos de la Defensa Nacional y facultad del Presidente o Ministro para conformar fuerzas de tarea conjunta."
    , funcionesAsociadas := ["OrganoDefensaNacional", "esOrganoDefensaNacionalArt6", "puedeConformarFuerzaTareaConjuntaArt6"] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente en el texto vigente del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .definicion
    , resumen := "Define al Ministerio de Defensa Nacional como órgano político, estratégico y administrativo de la defensa nacional."
    , funcionesAsociadas := ["naturalezaMinisterioDefensaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Designación del Ministro por el Presidente y subrogación temporal por el Subsecretario General designado por el Ministro."
    , funcionesAsociadas := ["quienEjerceMinisterioDefensaArt9", "autoridadDesignaCargoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Atribuciones y obligaciones del Ministro de Defensa Nacional (administración, representación legal, delegación, impugnaciones CSFA, DD.HH.)."
    , funcionesAsociadas := ["AtribucionMinistroDefensa", "ministroTieneAtribucionArt10", "ministroPuedeDelegarRepresentacionArt10", "ministroResuelveImpugnacionCSFAArt10"] }
  , { unidadId := "art-11"
    , categoria := .definicion
    , resumen := "Estructura administrativa del Ministerio de Defensa Nacional (Ministro, Subsecretario General, subsecretarías y órganos)."
    , funcionesAsociadas := ["ComponenteMinisterioDefensa", "esComponenteMinisterioArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Subsecretarías de asesoramiento y apoyo, dependencia de órganos administrativos/desarrollo y actuación del Subsecretario General solo por delegación o subrogación."
    , funcionesAsociadas := ["ModalidadActuacionSubordinada", "subsecretarioGeneralPuedeActuarArt12", "dependienteDeSubsecretariasArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Facultad ministerial de crear un Viceministerio de Defensa cuya actuación procede únicamente por delegación o subrogación."
    , funcionesAsociadas := ["viceministroPuedeActuarArt13"] }
  , { unidadId := "art-13-innum-1"
    , categoria := .definicion
    , resumen := "Órganos de asesoramiento y planificación, control, administración y desarrollo del Ministerio de Defensa."
    , funcionesAsociadas := ["organoMinisterioValidoArt13Innum"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Separación orgánica de cargos: funciones inherentes a la profesión militar para miembros de FF.AA. y servicio civil para servidores públicos."
    , funcionesAsociadas := ["NaturalezaCargoMinisterio", "TipoPersonalDefensa", "personalAptoCargoMinisterioArt14"] }
  , { unidadId := "art-15"
    , categoria := .definicion
    , resumen := "Define al Comando Conjunto de las FF.AA. como máximo órgano de planificación, preparación, conducción estratégica y asesoramiento."
    , funcionesAsociadas := ["rolComandoConjuntoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_mixta
    , resumen := "Atribuciones del CC.FF.AA. y regla de informes previos fundamentados en 45 días máximo con silencio administrativo positivo (favorable)."
    , funcionesAsociadas := ["plazoMaximoInformeCCFFAAArt16", "evaluarInformePrevioCCFFAAArt16", "informeEsFavorablePorSilencioArt16", "ccffaaTieneAtribucionArt16", "fronteraArt16RecursosEstrategicos"] }
  , { unidadId := "art-17"
    , categoria := .definicion
    , resumen := "Integración orgánica del Comando Conjunto: Comando, órganos operativos, planeamiento/asesoramiento y técnico-administrativos."
    , funcionesAsociadas := ["ComponenteCCFFAA", "esComponenteCCFFAAArt17"] }
  , { unidadId := "art-18"
    , categoria := .definicion
    , resumen := "Integración del Comando del CC.FF.AA. por Jefe del CC.FF.AA. y los Comandantes Generales Terrestre, Naval y Aéreo."
    , funcionesAsociadas := ["MiembroComandoCCFFAA", "esMiembroComandoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Designación del Jefe del CC.FF.AA. entre los 3 Generales más antiguos, período de 2 años (prorrogable en guerra o cesable por causas b-g) y reemplazo temporal."
    , funcionesAsociadas := ["esElegibleJefeCCFFAAArt19", "debeCesarJefeCCFFAAArt19", "reemplazoTemporalJefeCCFFAAArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Atribuciones y obligaciones del Jefe del Comando Conjunto (dirección, mando, integración y coordinación con COSEPE)."
    , funcionesAsociadas := ["AtribucionJefeCCFFAA", "jefeCCFFAATieneAtribucionArt20"] }
  , { unidadId := "art-21"
    , categoria := .definicion
    , resumen := "Define los órganos operativos del CC.FF.AA.: Fuerzas Terrestre, Naval y Aérea y medios operativos propios."
    , funcionesAsociadas := ["esOrganoOperativoCCFFAAArt21"] }
  , { unidadId := "art-22"
    , categoria := .definicion
    , resumen := "Define los órganos de planeamiento y asesoramiento del CC.FF.AA. como apoyo a la conducción estratégica y operativa conjunta."
    , funcionesAsociadas := ["competenciaOrganoPlaneamientoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_mixta
    , resumen := "Requisitos de designación del Jefe del Estado Mayor del CC.FF.AA. y criterio flexible 'en lo posible' de mayor antigüedad para sus Directores."
    , funcionesAsociadas := ["puedeSerJefeEstadoMayorCCFFAAArt23", "directorEstadoMayorPreferenteArt23", "fronteraArt23EnLoPosible"] }
  , { unidadId := "art-24"
    , categoria := .definicion
    , resumen := "Define los órganos técnico-administrativos de apoyo al CC.FF.AA. y sus órganos operativos."
    , funcionesAsociadas := ["funcionOrganoTecnicoAdminArt24"] }
  , { unidadId := "art-25"
    , categoria := .definicion
    , resumen := "Define las Ramas de las Fuerzas Armadas (Terrestre, Naval y Aérea) como órganos operativos principales del CC.FF.AA."
    , funcionesAsociadas := ["RamaFuerzaArmada", "esRamaPrincipalFFAAArt25"] }
  , { unidadId := "art-26"
    , categoria := .estandar_abierto
        { unidadId := "art-26"
        , conceptoIndeterminado := "Desarrollo del poder militar para objetivos institucionales derivados de la planificación estratégica militar"
        , motivoAbstencion := "La suficiencia del poder militar y el contenido reservado de la planificación estratégica militar no admiten regla numérica cerrada en sede legal."
        , autoridadInterprete := "Comando Conjunto de las Fuerzas Armadas y Ministerio de Defensa Nacional"
        }
    , resumen := "Estándar estratégico abierto sobre el desarrollo del poder militar de cada Rama."
    , funcionesAsociadas := [] }
  , { unidadId := "art-27"
    , categoria := .definicion
    , resumen := "Conformación orgánica de las Fuerzas Terrestre, Naval y Aérea en 7 componentes."
    , funcionesAsociadas := ["ComponenteRamaFuerza", "esComponenteRamaArt27"] }
  , { unidadId := "art-28"
    , categoria := .definicion
    , resumen := "Define los Comandos Generales de Fuerza como órganos de comando y administración de cada Fuerza."
    , funcionesAsociadas := ["rolComandoGeneralFuerzaArt28"] }
  , { unidadId := "art-29"
    , categoria := .no_operativa
    , resumen := "Remisión normativa y organizativa a leyes, reglamentos e instructivos según las necesidades de cada Fuerza."
    , funcionesAsociadas := [] }
  , { unidadId := "art-30"
    , categoria := .definicion
    , resumen := "Califica a los Comandos Generales de Fuerza como máximos órganos del mando operativo y administrativo de cada Rama."
    , funcionesAsociadas := ["esMaximoOrganoRamaArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_derrotable
    , resumen := "Designación de Comandantes Generales entre los 3 Generales más antiguos de cada Fuerza, período de 2 años, causales de cese y reemplazo por Jefe de EM."
    , funcionesAsociadas := ["esElegibleComandanteFuerzaArt31", "debeCesarComandanteFuerzaArt31", "reemplazoTemporalComandanteFuerzaArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Atribuciones y obligaciones de los Comandantes Generales de Fuerza."
    , funcionesAsociadas := ["AtribucionComandanteFuerza", "comandanteFuerzaTieneAtribucionArt32"] }
  , { unidadId := "art-33"
    , categoria := .definicion
    , resumen := "Catálogo de los 5 Consejos reguladores de situación militar y profesional con garantía del debido proceso."
    , funcionesAsociadas := ["AutoridadResolucion", "garantizaDebidoProcesoArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Competencia del Consejo Supremo de las FF.AA. sobre Generales de Ejército y División y apelaciones de Consejos de Oficiales Generales de Fuerza."
    , funcionesAsociadas := ["GradoMilitar", "organoPrimeraInstanciaArt34", "siguienteInstanciaApelacion"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Integración de 5 miembros con voto del Consejo Supremo de las FF.AA., asesor y secretario sin voto, y suplentes."
    , funcionesAsociadas := ["miembrosConVotoCSFAArt35", "integracionCSFACompletaArt35", "suplenteCSFAArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo Supremo de las FF.AA. en situación militar, ascensos y apelaciones."
    , funcionesAsociadas := ["MateriaConsejo", "consejoSupremoCompetenteArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Régimen recursivo contra resoluciones del Consejo Supremo: reconsideración/reposición ante el mismo Consejo y apelación ante el Ministro de Defensa."
    , funcionesAsociadas := ["RecursoMilitar", "instanciaRecursoArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Competencia y atribuciones del Consejo de Oficiales Generales o Almirantes de Fuerza (Generales de Brigada y Coroneles)."
    , funcionesAsociadas := ["consejoGeneralesFuerzaCompetenteArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Integración del Consejo de Oficiales Generales o Almirantes de Fuerza (excluyendo al Jefe del CC.FF.AA.)."
    , funcionesAsociadas := ["puedeIntegrarConsejoGeneralesArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Recursos contra el Consejo de Oficiales Generales o Almirantes de Fuerza: reposición y apelación ante el Consejo Supremo."
    , funcionesAsociadas := ["instanciaRecursoArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Competencia y atribuciones del Consejo de Oficiales Superiores de Fuerza (Tenientes Coroneles y Mayores)."
    , funcionesAsociadas := ["consejoSuperioresCompetenteArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Integración del Consejo de Oficiales Superiores de Fuerza: Jefe de EM + 4 Coroneles titulares más antiguos y 4 suplentes subsiguientes."
    , funcionesAsociadas := ["composicionValidaConsejoSuperioresArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Recursos contra el Consejo de Oficiales Superiores de Fuerza: reposición y apelación ante el Consejo de Oficiales Generales de Fuerza."
    , funcionesAsociadas := ["instanciaRecursoArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Competencia y atribuciones del Consejo de Oficiales Subalternos de Fuerza y apelaciones de Tropa."
    , funcionesAsociadas := ["consejoSubalternosCompetenteArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Integración del Consejo de Oficiales Subalternos de Fuerza: Director de Operaciones/Comandante Naval + 4 Tenientes Coroneles más antiguos."
    , funcionesAsociadas := ["composicionValidaConsejoSubalternosArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Recursos contra el Consejo de Oficiales Subalternos: reposición y apelación ante el Consejo de Oficiales Superiores."
    , funcionesAsociadas := ["instanciaRecursoArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo del Personal de Tropa de Fuerza en ascensos y agregadurías."
    , funcionesAsociadas := ["consejoTropaCompetenteArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Integración del Consejo del Personal de Tropa: Director de Personal + 4 Tenientes Coroneles + 2 Suboficiales Mayores."
    , funcionesAsociadas := ["totalVocalesTropaArt48", "composicionValidaConsejoTropaArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Recursos contra el Consejo de Personal de Tropa: reposición y apelación ante el Consejo de Oficiales Subalternos."
    , funcionesAsociadas := ["instanciaRecursoArt49"] }
  , { unidadId := "art-50"
    , categoria := .definicion
    , resumen := "Enumera los órganos asesores militares (Consejos de Generales de Fuerza, Consejo Ampliado y otros)."
    , funcionesAsociadas := ["OrganoAsesor", "esOrganoAsesorArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Conformación y competencias del Consejo de Oficiales Generales o Almirantes en cada Fuerza."
    , funcionesAsociadas := ["integraConsejoAsesorFuerzaArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Conformación y orden de precedencia presidencial del Consejo Ampliado de Oficiales Generales y Almirantes."
    , funcionesAsociadas := ["integraConsejoAmpliadoArt52", "presidenteConsejoAmpliadoArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_mixta
    , resumen := "Entidades adscritas o dependientes para desarrollo y actividades económicas exclusivas de defensa e interés estratégico, sin distraerlas de sus funciones."
    , funcionesAsociadas := ["entidadAdscritaPermitidaArt53", "fronteraArt53InteresEstrategico"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Sometimiento de la justicia penal militar a la unidad jurisdiccional y competencia del Consejo de la Judicatura en coordinación con el Ministerio de Defensa."
    , funcionesAsociadas := ["jurisdiccionPenalMilitarValidaArt54"] }
  , { unidadId := "art-55"
    , categoria := .definicion
    , resumen := "Composición bipartita de las Fuerzas Armadas por condición de efectivos: permanentes y reservas."
    , funcionesAsociadas := ["CondicionEfectivos", "esComponentePersonalArt55"] }
  , { unidadId := "art-56"
    , categoria := .definicion
    , resumen := "Categorías que integran las Fuerzas Armadas permanentes en servicio activo."
    , funcionesAsociadas := ["CategoriaPermanente", "esMilitarServicioActivoArt56"] }
  , { unidadId := "art-57"
    , categoria := .definicion
    , resumen := "Clasificación del personal militar en servicio activo: Arma, Técnicos, Servicios y Especialistas."
    , funcionesAsociadas := ["ClasificacionServicioActivo", "clasificacionValidaArt57"] }
  , { unidadId := "art-58"
    , categoria := .no_operativa
    , resumen := "Remisión pura a la Ley de Personal de las Fuerzas Armadas y su reglamento."
    , funcionesAsociadas := [] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Sujeción del personal civil que no forma parte del personal militar activo a la Ley Orgánica del Servicio Público."
    , funcionesAsociadas := ["RegimenLaboralDefensa", "regimenAplicablePersonalArt59"] }
  , { unidadId := "art-60"
    , categoria := .definicion
    , resumen := "Clasificación de las reservas en reserva instruida y reserva sin instrucción."
    , funcionesAsociadas := ["TipoReserva", "esTipoReservaArt60"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Integración de la reserva instruida, incluido requisito de 5 años a disposición para conscriptos licenciados."
    , funcionesAsociadas := ["OrigenReservaInstruida", "aniosConscriptoReservaInstruidaArt61", "perteneceReservaInstruidaArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_mixta
    , resumen := "Reserva sin instrucción: ciudadanos idóneos (estándar abierto) sin conscripción entre 18 y 55 años de edad."
    , funcionesAsociadas := ["edadMinReservaSinInstruccionArt62", "edadMaxReservaSinInstruccionArt62", "perteneceReservaSinInstruccionArt62", "clasificarReservaCiudadano", "fronteraArt62IdoneidadMilitar"] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Obligación de reentrenamiento de las reservas conforme a planificación del CC.FF.AA."
    , funcionesAsociadas := ["sujetoAReentrenamientoArt63"] }
  , { unidadId := "art-64"
    , categoria := .regla_derrotable
    , resumen := "Policía Nacional como fuerza auxiliar en estado de excepción para defensa de soberanía e integridad territorial."
    , funcionesAsociadas := ["policiaEsFuerzaAuxiliarArt64"] }
  , { unidadId := "art-65"
    , categoria := .definicion
    , resumen := "Catálogo de órganos de apoyo a la defensa y atribución de planeamiento/empleo militar del CC.FF.AA."
    , funcionesAsociadas := ["TipoOrganoApoyo", "esOrganoApoyoDefensaArt65"] }
  , { unidadId := "art-66"
    , categoria := .regla_derrotable
    , resumen := "Subordinación total o parcial de fuerza auxiliar y órganos de apoyo al CC.FF.AA. solo bajo estado de excepción por agresión externa o grave conmoción interna."
    , funcionesAsociadas := ["CausalEstadoExcepcion", "subordinadoACCFFAAArt66"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Promulgación de actos secretos de defensa nacional en el Registro Oficial Reservado bajo responsabilidad del Jefe del CC.FF.AA."
    , funcionesAsociadas := ["publicacionSecretaDG1", "responsableEdicionReservadaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .definicion
    , resumen := "Define la Orden General como documento oficial del Ministerio, CC.FF.AA. y Comandancias Generales de Fuerza."
    , funcionesAsociadas := ["esDocumentoOficialOrdenGeneralDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .no_operativa
    , resumen := "Remisión a reglamentos internos para el funcionamiento de órganos reguladores y asesores."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Sometimiento del personal militar activo a leyes penales militares por infracciones cometidas en ejercicio de funciones."
    , funcionesAsociadas := ["sujetoAJurisdiccionPenalMilitarDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Elaboración de reglamentos internos de gestión por órganos de FF.AA. y promulgación por el Ministro de Defensa Nacional."
    , funcionesAsociadas := ["autoridadPromulgaReglamentoDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Colaboración de prevención y respuesta inmediata de las FF.AA. en desastres naturales y contingencias en apoyo a autoridades civiles."
    , funcionesAsociadas := ["colaboracionDesastresDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Participación de FF.AA. en operaciones de mantenimiento de la paz y ayuda humanitaria según política exterior y requerimiento de la ONU."
    , funcionesAsociadas := ["procedeMisionPazONUDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de usar personal y bienes a cargo de FF.AA. en actividades propias del sector privado."
    , funcionesAsociadas := ["usoPersonalBienesPermitidoDG8"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .regla_determinista
    , resumen := "Naturaleza de acto administrativo de decisiones sobre personal militar: motivación, notificación, derecho a impugnar y audiencia previa en sanciones."
    , funcionesAsociadas := ["actoAdministrativoValidoDG9", "sancionDisciplinariaValidaDG9"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Ultractividad transitoria de reglamentos vigentes en cuanto no se opongan a la Ley hasta la expedición de los nuevos."
    , funcionesAsociadas := ["reglamentoAnteriorAplicableDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .no_operativa
    , resumen := "Remisión organizativa transitoria de justicia penal militar a la Ley Orgánica de la Función Judicial y normas pertinentes."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Derogatorias expresas de 11 cuerpos normativos y supresión de menciones a la H. Junta de Defensa Nacional."
    , funcionesAsociadas := ["NormaMencionadaDT3", "normaDerogadaExpresamenteDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 120 días desde la publicación para someter la justicia penal militar a la unidad jurisdiccional (Art. 54) y fecha de vigencia."
    , funcionesAsociadas := ["plazoUnidadJurisdiccionalDT4", "estadoTransicionJusticiaDT4", "transicionJusticiaEnPlazoDT4", "leyVigenteEnFecha"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_delegacion_guerra_art4_requiere_conflicto :
    ∀ (esc : EscenarioConflictoExterno) (planAprobado : Bool),
      puedeDelegarMandoEstrategicoArt4 esc planAprobado = true →
      esc ≠ .pazNormal ∧ planAprobado = true := by
  intro esc planAprobado h
  cases esc <;> simp [puedeDelegarMandoEstrategicoArt4] at h ⊢ <;> exact h

theorem thm_delegacion_fuerza_tarea_art5_requiere_excepcion :
    ∀ (esc : EscenarioExcepcionInterna) (declarado : Bool),
      declarado = false →
      puedeDelegarAFuerzaTareaArt5 esc declarado = false := by
  intro esc declarado h
  subst h
  cases esc <;> rfl

theorem thm_silencio_positivo_art16_sobre_45_dias :
    ∀ (dias : Dias),
      dias.valor > 45 →
      informeEsFavorablePorSilencioArt16 false dias = true ∧
      evaluarInformePrevioCCFFAAArt16 false false true dias = true := by
  intro dias h
  unfold informeEsFavorablePorSilencioArt16 evaluarInformePrevioCCFFAAArt16
    plazoMaximoInformeCCFFAAArt16
  simp only [Bool.not_false, Bool.not_true, Bool.true_and, Bool.false_eq_true,
    ↓reduceIte, decide_eq_true_eq]
  exact ⟨h, h⟩

theorem thm_informe_art16_en_plazo_no_genera_silencio :
    ∀ (emitido : Bool) (dias : Dias),
      dias.valor ≤ 45 →
      informeEsFavorablePorSilencioArt16 emitido dias = false := by
  intro emitido dias h
  unfold informeEsFavorablePorSilencioArt16 plazoMaximoInformeCCFFAAArt16
  cases emitido with
  | true => rfl
  | false =>
      simp only [Bool.not_false, Bool.true_and, decide_eq_false_iff_not]
      omega

theorem thm_elegibilidad_mandos_acotada_art19_art31 :
    ∀ (rango : Nat) (activo general : Bool),
      (esElegibleJefeCCFFAAArt19 rango activo general = true ∨
       esElegibleComandanteFuerzaArt31 rango activo general = true) →
      1 ≤ rango ∧ rango ≤ 3 ∧ activo = true ∧ general = true := by
  intro rango activo general h
  rcases h with h1 | h2
  · unfold esElegibleJefeCCFFAAArt19 rangoMaximoElegibleArt19 at h1
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h1
    exact ⟨h1.2.1, h1.2.2, h1.1.1, h1.1.2⟩
  · unfold esElegibleComandanteFuerzaArt31 rangoMaximoElegibleArt31 at h2
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h2
    exact ⟨h2.2.1, h2.2.2, h2.1.1, h2.1.2⟩

/-- Anomalía formalizada (Arts. 19 g y 31 h): pese a fijar un período legal de 2 años,
    la causal de decisión presidencial permite cesar al titular en cualquier momento. -/
theorem thm_cese_discrecional_anula_garantia_2_anios :
    ∀ (anios : Anios) (guerra : Bool),
      anios.valor < 2 →
      debeCesarJefeCCFFAAArt19 anios guerra .decisionPresidencial = true ∧
      debeCesarComandanteFuerzaArt31 anios guerra .decisionPresidencial = true := by
  intro anios guerra _
  constructor <;> rfl

/-- Jerarquía recursiva estrictamente creciente de los 5 Consejos hasta el Ministro (Arts. 34–49, 10 n). -/
theorem thm_cadena_recursiva_consejos_estrictamente_ascendente :
    ∀ (inst next : AutoridadResolucion),
      siguienteInstanciaApelacion inst = some next →
      nivelJerarquicoResolucion inst < nivelJerarquicoResolucion next := by
  intro inst next h
  cases inst <;> simp [siguienteInstanciaApelacion] at h <;> subst h <;> decide

/-- Anomalía formalizada (Arts. 56 e, 61 b y 62): un conscripto licenciado fuera del servicio activo
    con menos de 5 años a disposición no encaja ni en reserva instruida ni en reserva sin instrucción. -/
theorem thm_laguna_conscripto_menor_5_anios_art61_art62 :
    ∀ (aniosDisp edad : Anios) (ecuatoriano idoneo : Bool),
      aniosDisp.valor < 5 →
      clasificarReservaCiudadano (.conscriptoLicenciado aniosDisp) ecuatoriano idoneo edad =
        .noClasificadoEnReserva := by
  intro aniosDisp edad ecuatoriano idoneo h
  unfold clasificarReservaCiudadano perteneceReservaInstruidaArt61
    aniosConscriptoReservaInstruidaArt61 perteneceReservaSinInstruccionArt62
  have hFalse : decide (aniosDisp.valor ≥ 5) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hFalse]

theorem thm_subordinacion_art66_requiere_decreto_y_causal :
    ∀ (decretado : Bool) (causal : CausalEstadoExcepcion),
      subordinadoACCFFAAArt66 decretado causal = true →
      decretado = true ∧ causal ≠ .otraCalamidadNoComprendida := by
  intro decretado causal h
  cases decretado with
  | false => simp [subordinadoACCFFAAArt66] at h
  | true =>
      cases causal <;> simp [subordinadoACCFFAAArt66] at h ⊢

theorem thm_prohibicion_sector_privado_dg8_absoluta :
    ∀ (remunerada conContrato : Bool),
      usoPersonalBienesPermitidoDG8 true remunerada conContrato = false := by
  intro remunerada conContrato
  rfl

theorem thm_sancion_dg9_exige_tres_garantias :
    ∀ (motivado notificado oido : Bool),
      sancionDisciplinariaValidaDG9 motivado notificado oido = true →
      motivado = true ∧ notificado = true ∧ oido = true := by
  intro motivado notificado oido h
  unfold sancionDisciplinariaValidaDG9 actoAdministrativoValidoDG9 at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem thm_transicion_dt4_acotada_120_dias :
    ∀ (d : Dias),
      transicionJusticiaEnPlazoDT4 d = true →
      d.valor ≤ 120 := by
  intro d h
  unfold transicionJusticiaEnPlazoDT4 plazoUnidadJurisdiccionalDT4 at h
  simp only [decide_eq_true_eq] at h
  exact h

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13, 14, 15
    actividadEconomicaPermitidaArt2 true = true ∧
    actividadEconomicaPermitidaArt2 false = false ∧
    intervencionSeguridadArt2 .intervenirSeguridadSegunLey true = true ∧
    ejerceFuncionDirectaArt3 false .politicoAdministrativo = .ministroDefensa ∧
    ejerceFuncionDirectaArt3 true .militarEstrategico = .presidenteRepublica ∧
    puedeDelegarMandoEstrategicoArt4 .inminenteAgresionExterna true = true ∧
    requiereDecretoDivisionZonasArt4 .pazNormal = false ∧
    puedeDelegarAFuerzaTareaArt5 .graveConmocionInterna true = true ∧
    cumpleDisposicionesEmergenciaArt5 true true true = true ∧
    esOrganoDefensaNacionalArt6 .comandoConjuntoFFAA = true ∧
    esOrganoDefensaNacionalArt6 .consejoSeguridadNacionalDerogado = false ∧
    puedeConformarFuerzaTareaConjuntaArt6 .ministroDefensa = true ∧
    naturalezaMinisterioDefensaArt8 = "organo-politico-estrategico-administrativo" ∧
    quienEjerceMinisterioDefensaArt9 true = .subsecretarioGeneral ∧
    autoridadDesignaCargoArt9 .ministroDefensa = some .presidenteRepublica ∧
    ministroTieneAtribucionArt10 .administrarFFAA = true ∧
    ministroPuedeDelegarRepresentacionArt10 .jefeComandoConjunto true = true ∧
    ministroResuelveImpugnacionCSFAArt10 true = true ∧
    esComponenteMinisterioArt11 .subsecretarias = true ∧
    subsecretarioGeneralPuedeActuarArt12 .porSubrogacionTitular = true ∧
    subsecretarioGeneralPuedeActuarArt12 .atribucionPropiaAutonoma = false ∧
    dependienteDeSubsecretariasArt12 .administrativo = true ∧
    viceministroPuedeActuarArt13 true .porDelegacionTitular = true ∧
    organoMinisterioValidoArt13Innum .control = true ∧
    personalAptoCargoMinisterioArt14 .profesionMilitar (.militarServicioActivo .naval) = true ∧
    personalAptoCargoMinisterioArt14 .profesionMilitar .servidorPublicoCivil = false ∧
    rolComandoConjuntoArt15 .comando = true ∧
    -- Art. 16 (fronteras exactas 44/45/46 días)
    evaluarInformePrevioCCFFAAArt16 false false true ⟨44⟩ = false ∧
    evaluarInformePrevioCCFFAAArt16 false false true ⟨45⟩ = false ∧
    evaluarInformePrevioCCFFAAArt16 false false true ⟨46⟩ = true ∧
    informeEsFavorablePorSilencioArt16 false ⟨45⟩ = false ∧
    informeEsFavorablePorSilencioArt16 false ⟨46⟩ = true ∧
    ccffaaTieneAtribucionArt16 .controlArmasExplosivosAfines = true ∧
    esComponenteCCFFAAArt17 .organoOperativo = true ∧
    esMiembroComandoArt18 .comandanteAerea = true := by
  decide

example :
    -- Art. 19 y 31 (fronteras rango 0/1/2/3/4 y período 1/2/3 años)
    esElegibleJefeCCFFAAArt19 0 true true = false ∧
    esElegibleJefeCCFFAAArt19 1 true true = true ∧
    esElegibleJefeCCFFAAArt19 2 true true = true ∧
    esElegibleJefeCCFFAAArt19 3 true true = true ∧
    esElegibleJefeCCFFAAArt19 4 true true = false ∧
    debeCesarJefeCCFFAAArt19 ⟨1⟩ false .terminacionPeriodo = false ∧
    debeCesarJefeCCFFAAArt19 ⟨2⟩ false .terminacionPeriodo = true ∧
    debeCesarJefeCCFFAAArt19 ⟨3⟩ true .terminacionPeriodo = false ∧
    reemplazoTemporalJefeCCFFAAArt19 true = true ∧
    jefeCCFFAATieneAtribucionArt20 .integrarCOSEPE = true ∧
    esOrganoOperativoCCFFAAArt21 false true = true ∧
    competenciaOrganoPlaneamientoArt22 true = true ∧
    puedeSerJefeEstadoMayorCCFFAAArt23 true true true true = true ∧
    directorEstadoMayorPreferenteArt23 true = true ∧
    funcionOrganoTecnicoAdminArt24 true = true ∧
    esRamaPrincipalFFAAArt25 .terrestre = true ∧
    esComponenteRamaArt27 .formacionInvestigacionPerfeccionamiento = true ∧
    rolComandoGeneralFuerzaArt28 true = true ∧
    esMaximoOrganoRamaArt30 .comandoGeneralFuerza = true ∧
    esElegibleComandanteFuerzaArt31 0 true true = false ∧
    esElegibleComandanteFuerzaArt31 1 true true = true ∧
    esElegibleComandanteFuerzaArt31 3 true true = true ∧
    esElegibleComandanteFuerzaArt31 4 true true = false ∧
    debeCesarComandanteFuerzaArt31 ⟨1⟩ false .terminacionPeriodo = false ∧
    debeCesarComandanteFuerzaArt31 ⟨2⟩ false .terminacionPeriodo = true ∧
    debeCesarComandanteFuerzaArt31 ⟨3⟩ false .terminacionPeriodo = true ∧
    reemplazoTemporalComandanteFuerzaArt31 true = true ∧
    comandanteFuerzaTieneAtribucionArt32 .conformarComandoConjunto = true := by
  decide

example :
    -- Arts. 33–54 (Consejos, niveles 1..6, quórum 5, vocales 4/4/4/2, asesores y justicia)
    garantizaDebidoProcesoArt33 .consejoSupremoFFAA = true ∧
    organoPrimeraInstanciaArt34 .generalEjercitoODivision = .consejoSupremoFFAA ∧
    nivelJerarquicoResolucion .consejoPersonalTropa = 1 ∧
    nivelJerarquicoResolucion .consejoOficialesSubalternos = 2 ∧
    nivelJerarquicoResolucion .consejoOficialesSuperiores = 3 ∧
    nivelJerarquicoResolucion .consejoOficialesGeneralesFuerza = 4 ∧
    nivelJerarquicoResolucion .consejoSupremoFFAA = 5 ∧
    nivelJerarquicoResolucion .ministroDefensa = 6 ∧
    integracionCSFACompletaArt35 4 = false ∧
    integracionCSFACompletaArt35 5 = true ∧
    integracionCSFACompletaArt35 6 = false ∧
    suplenteCSFAArt35 false true = "director-operaciones-ccffaa" ∧
    consejoSupremoCompetenteArt36 .calificacionAscenso .generalEjercitoODivision = true ∧
    instanciaRecursoArt37 .apelacion = .ministroDefensa ∧
    consejoGeneralesFuerzaCompetenteArt38 .situacionMilitarYProfesional .generalBrigadaOCoronel = true ∧
    puedeIntegrarConsejoGeneralesArt39 true false = true ∧
    puedeIntegrarConsejoGeneralesArt39 true true = false ∧
    instanciaRecursoArt40 .apelacion = .consejoSupremoFFAA ∧
    consejoSuperioresCompetenteArt41 .calificacionAscenso .tenienteCoronelOMayor = true ∧
    composicionValidaConsejoSuperioresArt42 3 4 = false ∧
    composicionValidaConsejoSuperioresArt42 4 4 = true ∧
    composicionValidaConsejoSuperioresArt42 5 4 = false ∧
    composicionValidaConsejoSuperioresArt42 4 3 = false ∧
    composicionValidaConsejoSuperioresArt42 4 5 = false ∧
    instanciaRecursoArt43 .apelacion = .consejoOficialesGeneralesFuerza ∧
    consejoSubalternosCompetenteArt44 .apelacionConsejoInferior .personalTropa = true ∧
    composicionValidaConsejoSubalternosArt45 3 = false ∧
    composicionValidaConsejoSubalternosArt45 4 = true ∧
    composicionValidaConsejoSubalternosArt45 5 = false ∧
    instanciaRecursoArt46 .apelacion = .consejoOficialesSuperiores ∧
    consejoTropaCompetenteArt47 .calificacionAscenso .personalTropa = true ∧
    composicionValidaConsejoTropaArt48 3 2 = false ∧
    composicionValidaConsejoTropaArt48 4 2 = true ∧
    composicionValidaConsejoTropaArt48 5 2 = false ∧
    composicionValidaConsejoTropaArt48 4 1 = false ∧
    composicionValidaConsejoTropaArt48 4 3 = false ∧
    instanciaRecursoArt49 .apelacion = .consejoOficialesSubalternos ∧
    esOrganoAsesorArt50 .consejoAmpliadoOficialesGenerales = true ∧
    integraConsejoAsesorFuerzaArt51 true true true false = true ∧
    integraConsejoAmpliadoArt52 true true = true ∧
    presidenteConsejoAmpliadoArt52 false true = .subsecretarioGeneral ∧
    entidadAdscritaPermitidaArt53 true true true = true ∧
    jurisdiccionPenalMilitarValidaArt54 true true = true := by
  decide

example :
    -- Arts. 55–66 y Disposiciones (fronteras 4/5/6 años, 17/18/19 y 54/55/56 edad, 119/120/121 días)
    esComponentePersonalArt55 .reservas = true ∧
    esMilitarServicioActivoArt56 .conscriptos true = true ∧
    clasificacionValidaArt57 .especialistas = true ∧
    regimenAplicablePersonalArt59 false = .leyOrganicaServicioPublico ∧
    esTipoReservaArt60 .reservaInstruida = true ∧
    perteneceReservaInstruidaArt61 (.conscriptoLicenciado ⟨4⟩) = false ∧
    perteneceReservaInstruidaArt61 (.conscriptoLicenciado ⟨5⟩) = true ∧
    perteneceReservaInstruidaArt61 (.conscriptoLicenciado ⟨6⟩) = true ∧
    perteneceReservaSinInstruccionArt62 true true false ⟨17⟩ = false ∧
    perteneceReservaSinInstruccionArt62 true true false ⟨18⟩ = true ∧
    perteneceReservaSinInstruccionArt62 true true false ⟨19⟩ = true ∧
    perteneceReservaSinInstruccionArt62 true true false ⟨54⟩ = true ∧
    perteneceReservaSinInstruccionArt62 true true false ⟨55⟩ = true ∧
    perteneceReservaSinInstruccionArt62 true true false ⟨56⟩ = false ∧
    clasificarReservaCiudadano .ciudadanoSinConscripcion true true ⟨25⟩ = .reservaSinInstruccion ∧
    sujetoAReentrenamientoArt63 .reservaInstruida true = true ∧
    policiaEsFuerzaAuxiliarArt64 true true = true ∧
    esOrganoApoyoDefensaArt65 .cuerposBomberos true = true ∧
    subordinadoACCFFAAArt66 true .graveConmocionInterna = true ∧
    publicacionSecretaDG1 true = "registro-oficial-reservado" ∧
    responsableEdicionReservadaDG1 = .jefeComandoConjunto ∧
    esDocumentoOficialOrdenGeneralDG2 (.comandanteGeneralFuerza .naval) = true ∧
    sujetoAJurisdiccionPenalMilitarDG4 true true = true ∧
    autoridadPromulgaReglamentoDG5 = .ministroDefensa ∧
    colaboracionDesastresDG6 true = true ∧
    procedeMisionPazONUDG7 true true = true ∧
    usoPersonalBienesPermitidoDG8 true false false = false ∧
    sancionDisciplinariaValidaDG9 true true true = true ∧
    reglamentoAnteriorAplicableDT1 false false = true ∧
    normaDerogadaExpresamenteDT3 .leyOrganicaFFAA1990 = true ∧
    estadoTransicionJusticiaDT4 ⟨120⟩ = .enTermino ∧
    transicionJusticiaEnPlazoDT4 ⟨119⟩ = true ∧
    transicionJusticiaEnPlazoDT4 ⟨120⟩ = true ∧
    transicionJusticiaEnPlazoDT4 ⟨121⟩ = false ∧
    leyVigenteEnFecha true ⟨2007, 1, 19⟩ = true ∧
    leyVigenteEnFecha true ⟨2007, 1, 18⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_DefensaNacional
