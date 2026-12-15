import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_CuidadosPaliativos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Cuidados Paliativos**
(R.O. 8, Tercer Suplemento, 28-03-2025; 30/30 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cobertura exacta de las 30 unidades (`art-1` a `art-20`, 2 Disposiciones Generales,
  6 Disposiciones Transitorias, Disposición Derogatoria Única y Disposición Final Única).
- Fronteras explícitas (`FormalisationBoundary`) para conceptos jurídicos indeterminados
  genuinos y anomalías normativas detectadas en el texto oficial (remisión vacía al
  consentimiento informado en Art. 3 num. 3; tensión entre gratuidad universal privada
  del Art. 5 y régimen de convenios del Art. 16; apertura temporal de la DT5 tras DT3).
-/

namespace LeyesEc.Fase7B.NivelB.LO_CuidadosPaliativos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (30/30 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-cuidados-paliativos"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 30
  , fechaVigenciaDesde := 20250328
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

/-- Condición diagnóstica de entrada al Sistema Nacional de Cuidados Paliativos (Art. 1). -/
inductive EstadoDiagnosticoArt1 where
  | sinDiagnostico
  | enfermedadAvanzada
  | enfermedadIncurable
  | otraEnfermedadNoAvanzadaNiIncurable
  deriving DecidableEq, Repr, BEq

/-- Naturaleza jurídica del establecimiento integrante del Sistema Nacional de Salud (Arts. 2, 5, 10, 11, 12, 15). -/
inductive TipoEstablecimientoSNS where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

structure SujetoSNSArt2 where
  tipo : TipoEstablecimientoSNS
  integraSNS : Bool
  enTerritorioNacional : Bool
  deriving DecidableEq, Repr, BEq

/-- Catálogo exhaustivo de los 11 términos definidos en el Art. 3. -/
inductive DefinicionArt3 where
  | cuidadosPaliativos
  | cuidadoIntegral
  | etapaFinalDeVida
  | calidadDeVida
  | estructuraCuidadosPaliativos
  | enfermedadAvanzada
  | enfermedadProgresiva
  | enfermedadIncurable
  | enfermedadSintomasMultiples
  | vidaDigna
  | soporteEmocionalPsicologico
  deriving DecidableEq, Repr, BEq

/-- Dimensiones del alivio del sufrimiento (Art. 3 num. 1). -/
inductive DimensionCuidadoPaliativo where
  | fisico
  | psicologico
  | social
  | espiritual
  deriving DecidableEq, Repr, BEq

/-- Situación clínica y jurídica para decisiones anticipadas en etapa final de vida (Art. 3 num. 3). -/
structure SituacionPacienteFinVidaArt3 where
  enFaseTerminal : Bool
  plenaCapacidadDiscernimiento : Bool
  completoUsoFacultadesMentales : Bool
  competenciaLegal : Bool
  tieneRepresentanteOFamiliar : Bool
  situacionAbandonoVerificada : Bool
  constaEnHistoriaClinica : Bool
  deriving DecidableEq, Repr, BEq

/-- Sujeto habilitado para adoptar decisiones anticipadas o definir el tratamiento en fase terminal (Art. 3 num. 3). -/
inductive QuienDecideFinVidaArt3 where
  | propioPaciente
  | representanteOFamilia
  | autoridadSanitariaNacional
  | noHabilitado
  deriving DecidableEq, Repr, BEq

/-- Características estructurales del Sistema Nacional de Cuidados Paliativos (Art. 4). -/
structure PerfilSistemaArt4 where
  multimodal : Bool
  interdisciplinario : Bool
  complementario : Bool
  solidario : Bool
  deriving DecidableEq, Repr, BEq

/-- Los 8 principios rectores de los cuidados paliativos (Art. 5). -/
inductive PrincipioArt5 where
  | equidad
  | universalidad
  | solidaridad
  | calidad
  | eficiencia
  | interculturalidad
  | autonomia
  | bioetica
  deriving DecidableEq, Repr, BEq

structure PracticaCulturalArt5 where
  practicaDePacienteOFamilia : Bool
  interfiereSaludOBienestar : Bool
  deriving DecidableEq, Repr, BEq

/-- Derechos garantizados por el Estado en el Art. 6 nums. 1–7. -/
structure CoberturaDerechosArt6 where
  politicasPromocionPrevencionRecupRehabPaliativos : Bool
  accesoTodosNivelesAtencion : Bool
  atencionOportunaHospitalariaYAmbulatoria : Bool
  esperanzaVidaRealista : Bool
  expresionEmocionesYAcompanamiento : Bool
  informacionClaraYHonesta : Bool
  acompanamientoFinVidaEticoHumanitarioCientifico : Bool
  deriving DecidableEq, Repr, BEq

/-- Modalidades del Sistema Nacional de Cuidados Paliativos (Art. 7). -/
inductive ModalidadAtencionArt7 where
  | hospitalizacion
  | ambulatoria
  | domiciliaria
  deriving DecidableEq, Repr, BEq

structure ConfiguracionModalidadArt7 where
  modalidad : ModalidadAtencionArt7
  tieneEquipoInterdisciplinario : Bool
  camasYSalasSuficientes : Bool
  consultoriosTodosNiveles : Bool
  equipoDomiciliarioTodosNiveles : Bool
  deriving DecidableEq, Repr, BEq

/-- Niveles de atención del Sistema Nacional de Salud (Art. 8). -/
inductive NivelAtencionSalud where
  | primerNivel
  | segundoNivel
  | tercerNivel
  deriving DecidableEq, Repr, BEq

inductive TipoCapacitacionArt8 where
  | especializacionCuartoNivel
  | capacitacionAmpliacionPrimerNivel
  deriving DecidableEq, Repr, BEq

/-- Roles legales del voluntariado colaborador en cuidados paliativos (Art. 9). -/
inductive RolVoluntariadoArt9 where
  | apoyo
  | asistencia
  | vigilancia
  | control
  deriving DecidableEq, Repr, BEq

/-- Composición obligatoria del equipo interdisciplinario (Art. 11). -/
structure ComposicionEquipoArt11 where
  tieneMedicos : Bool
  tieneEnfermeros : Bool
  tienePsicologos : Bool
  tieneTrabajadoresSociales : Bool
  otrosProfesionalesSegunNecesidad : Bool
  deriving DecidableEq, Repr, BEq

/-- Autoridad competente para fijar la estructura organizativa (Art. 12). -/
inductive AutoridadEstructuraArt12 where
  | enteRectorSalud
  | propioEstablecimientoSujetoALey
  deriving DecidableEq, Repr, BEq

/-- Registro de las obligaciones del establecimiento y equipo interdisciplinario (Art. 13 nums. 1–8). -/
structure RegistroObligacionesArt13 where
  evaluaSituacionClinica : Bool
  realizaHistoriaClinica : Bool
  evaluaProblemasFisicosPsiquicosEspiritualesSociales : Bool
  atiendeYDerivaUrgencias : Bool
  apoyaTratamientoFisicoPsiquicoEspiritual : Bool
  realizaSeguimientoYControl : Bool
  llenaCertificadosDefuncion : Bool
  realizaSeguimientoDueloFamilia : Bool
  deriving DecidableEq, Repr, BEq

/-- Solicitud de derivación complementaria hacia establecimiento privado (Art. 16). -/
structure SolicitudDerivacionArt16 where
  existeConvenioSuscrito : Bool
  cumpleFormaReglamentaria : Bool
  camasOcupadasPrivado : Nat
  capacidadCamasAdmitidaPrivado : Nat
  pacienteDerivadoDesdePublico : Bool
  pacienteSinCobertura : Bool
  deriving DecidableEq, Repr, BEq

/-- Componentes mínimos del programa nacional del ente rector de salud (Art. 17). -/
structure ProgramaEnteRectorArt17 where
  enfoqueIntegralCientificoHumanitario : Bool
  cubreEnfermedadesCronicasAvanzadasYTerminales : Bool
  controlDolorYSintomasFisicosPsicosociales : Bool
  apoyoRehabilitacionYVidaActiva : Bool
  apoyoAFamiliaYDuelo : Bool
  docenciaInvestigacionYDifusion : Bool
  deriving DecidableEq, Repr, BEq

/-- Instituciones con deberes presupuestarios en el Art. 18. -/
inductive InstitucionPresupuestoArt18 where
  | autoridadNacionalSalud
  | ministerioEconomiaFinanzas
  | ministerioTrabajo
  | secretariaEducacionSuperior
  | ministerioInclusionEconomicaSocial
  | otraInstitucionPublica
  deriving DecidableEq, Repr, BEq

inductive MandatoPresupuestarioArt18 where
  | redistribuirPresupuestoTrasAnalisis
  | requerirDistribucionPartidasPresupuestarias
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos y anomalías)
-- ============================================================================

def fronteraArt3ConsentimientoInformado : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado :=
      "Reglas establecidas en esta Ley para el otorgamiento del consentimiento informado y evaluación clínica de discernimiento/abandono"
  , motivoAbstencion :=
      "Anomalía normativa y estándar clínico abierto: el Art. 3 num. 3 remite a 'las reglas establecidas en esta Ley para el otorgamiento del consentimiento informado', pero ningún artículo de esta Ley regula dicho consentimiento; además, la evaluación de plena capacidad de discernimiento y situación de abandono requiere valoración médica y social casuística."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional y equipo interdisciplinario tratante conforme normativa sanitaria supletoria"
  }

def fronteraArt5CalidadYBioetica : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado :=
      "Mejor calidad posible, uso eficiente de recursos y proporcionalidad bioética de tratamientos"
  , motivoAbstencion :=
      "La determinación de suficiencia de infraestructura, eficiencia clínica y proporcionalidad terapéutica constituye un estándar bioético y técnico abierto que depende del caso concreto y del reglamento."
  , autoridadInterprete :=
      "Sistema Nacional de Salud, comités de bioética asistencial y Autoridad Sanitaria Nacional"
  }

def fronteraArt6EsperanzaRealista : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado :=
      "Esperanza de vida realista acorde al momento de enfermedad y acompañamiento ético-humanitario-científico"
  , motivoAbstencion :=
      "Concepto clínico-comunicacional cualitativo no reductible a umbral numérico sin sustituir el juicio médico."
  , autoridadInterprete :=
      "Equipo interdisciplinario de cuidados paliativos y Autoridad Sanitaria Nacional"
  }

def fronteraArt9RolVoluntariado : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado :=
      "Determinación concreta del rol del voluntariado conforme a la Ley Orgánica para la Acción Voluntaria"
  , motivoAbstencion :=
      "El detalle operativo de las funciones de apoyo, asistencia, vigilancia y control se difiere a la regulación del ente rector de salud en articulación con la ley especial de voluntariado."
  , autoridadInterprete :=
      "Ente rector de salud y especialistas en cuidados paliativos"
  }

def fronteraArt17ProgramaNacional : FormalisationBoundary :=
  { unidadId := "art-17"
  , conceptoIndeterminado :=
      "Catálogo reglamentario de enfermedades crónicas y avanzadas reconocidas y alcance de terapias farmacológicas/no farmacológicas"
  , motivoAbstencion :=
      "La lista clínica de patologías cubiertas y los protocolos terapéuticos se difieren expresamente a la reglamentación del Ministerio de Salud Pública."
  , autoridadInterprete :=
      "Ministerio de Salud Pública (ente rector de salud)"
  }

def fronteraArt18AnalisisPresupuestario : FormalisationBoundary :=
  { unidadId := "art-18"
  , conceptoIndeterminado :=
      "Análisis de necesidad y monto de presupuesto a redistribuir o asignar por partidas"
  , motivoAbstencion :=
      "La Ley exige análisis previo y redistribución/requerimiento presupuestario sin fijar un porcentaje o monto fijo en dólares."
  , autoridadInterprete :=
      "Autoridad Nacional en Salud y Ministerio de Economía y Finanzas"
  }

def fronteraDG1Constitucional : FormalisationBoundary :=
  { unidadId := "disposicion-general-primera"
  , conceptoIndeterminado :=
      "Valor establecido en la Disposición Transitoria Vigésima Segunda de la Constitución de la República del Ecuador"
  , motivoAbstencion :=
      "La Disposición General Primera remite íntegramente a una disposición constitucional externa sin reproducir cuantía ni fórmula propia en esta Ley."
  , autoridadInterprete :=
      "Función Ejecutiva, Ministerio de Economía y Finanzas y Corte Constitucional"
  }

def fronteraDG2ZonasFronterizas : FormalisationBoundary :=
  { unidadId := "disposicion-general-segunda"
  , conceptoIndeterminado :=
      "Preferencias constitucionales, principalmente la del artículo 249 CRE sobre zonas fronterizas"
  , motivoAbstencion :=
      "Estándar de priorización territorial y aplicación preferente diferido a la política pública sanitaria y al texto constitucional."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional y órganos ejecutores del Sistema Nacional de Salud"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1
def tieneDerechoAtencionArt1 (estado : EstadoDiagnosticoArt1) (_enCualquierEtapa : Bool) : Bool :=
  match estado with
  | .enfermedadAvanzada => true
  | .enfermedadIncurable => true
  | .sinDiagnostico => false
  | .otraEnfermedadNoAvanzadaNiIncurable => false

-- Art. 2
def aplicacionObligatoriaArt2 (s : SujetoSNSArt2) : Bool :=
  match s.tipo with
  | .publico => s.integraSNS && s.enTerritorioNacional
  | .privado => s.integraSNS && s.enTerritorioNacional

-- Art. 3
def dimensionesCuidadoPaliativoArt3 : List DimensionCuidadoPaliativo :=
  [.fisico, .psicologico, .social, .espiritual]

def esDefinicionLegalArt3 (d : DefinicionArt3) : Bool :=
  match d with
  | .cuidadosPaliativos | .cuidadoIntegral | .etapaFinalDeVida | .calidadDeVida
  | .estructuraCuidadosPaliativos | .enfermedadAvanzada | .enfermedadProgresiva
  | .enfermedadIncurable | .enfermedadSintomasMultiples | .vidaDigna
  | .soporteEmocionalPsicologico => true

def esEnfermedadElegibleArt3
    (avanzada progresiva incurable sintomasMultiples grave cronica : Bool) : Bool :=
  (avanzada && progresiva && incurable && sintomasMultiples) || grave || incurable || cronica

def cubreCuatroDimensionesArt3 (dims : List DimensionCuidadoPaliativo) : Bool :=
  dimensionesCuidadoPaliativoArt3.all (fun d => dims.contains d)

def decisorPlanificacionAnticipadaArt3 (p : SituacionPacienteFinVidaArt3) : QuienDecideFinVidaArt3 :=
  if !p.enFaseTerminal then .noHabilitado
  else if p.plenaCapacidadDiscernimiento && p.completoUsoFacultadesMentales && p.competenciaLegal then
    .propioPaciente
  else if p.tieneRepresentanteOFamiliar then
    .representanteOFamilia
  else if p.situacionAbandonoVerificada then
    .autoridadSanitariaNacional
  else
    .noHabilitado

def decisionAnticipadaValidaArt3 (p : SituacionPacienteFinVidaArt3) : Bool :=
  decisorPlanificacionAnticipadaArt3 p != .noHabilitado && p.constaEnHistoriaClinica

-- Art. 4
def cumpleCaracteristicasSistemaArt4 (p : PerfilSistemaArt4) : Bool :=
  p.multimodal && p.interdisciplinario && p.complementario && p.solidario

-- Art. 5
def esPrincipioRectorArt5 (p : PrincipioArt5) : Bool :=
  match p with
  | .equidad | .universalidad | .solidaridad | .calidad
  | .eficiencia | .interculturalidad | .autonomia | .bioetica => true

def accesoGratuitoUniversalArt5 (requiereCP : Bool) (tipo : TipoEstablecimientoSNS) : Bool :=
  match tipo with
  | .publico => requiereCP
  | .privado => requiereCP

def practicaCulturalAdmisibleArt5 (p : PracticaCulturalArt5) : Bool :=
  p.practicaDePacienteOFamilia && !p.interfiereSaludOBienestar

def rechazoTratamientoBioeticoAdmisibleArt5 (invasivoNoDeseadoODesproporcionado : Bool) : Bool :=
  invasivoNoDeseadoODesproporcionado

-- Art. 6
def garantiaIntegralDerechosArt6 (c : CoberturaDerechosArt6) : Bool :=
  c.politicasPromocionPrevencionRecupRehabPaliativos &&
  c.accesoTodosNivelesAtencion &&
  c.atencionOportunaHospitalariaYAmbulatoria &&
  c.esperanzaVidaRealista &&
  c.expresionEmocionesYAcompanamiento &&
  c.informacionClaraYHonesta &&
  c.acompanamientoFinVidaEticoHumanitarioCientifico

-- Art. 7
def modalidadHabilitadaArt7 (cfg : ConfiguracionModalidadArt7) : Bool :=
  match cfg.modalidad with
  | .hospitalizacion => cfg.tieneEquipoInterdisciplinario && cfg.camasYSalasSuficientes
  | .ambulatoria => cfg.tieneEquipoInterdisciplinario && cfg.consultoriosTodosNiveles
  | .domiciliaria => cfg.equipoDomiciliarioTodosNiveles

-- Art. 8
def capacitacionCorrespondienteArt8 (nivel : NivelAtencionSalud) : TipoCapacitacionArt8 :=
  match nivel with
  | .primerNivel => .capacitacionAmpliacionPrimerNivel
  | .segundoNivel => .especializacionCuartoNivel
  | .tercerNivel => .especializacionCuartoNivel

-- Art. 9
def voluntariadoValidoArt9
    (rol : RolVoluntariadoArt9) (conformeLeyVoluntaria supervisionEspecialista : Bool) : Bool :=
  let rolReconocido :=
    match rol with
    | .apoyo | .asistencia | .vigilancia | .control => true
  rolReconocido && conformeLeyVoluntaria && supervisionEspecialista

-- Art. 10
def establecimientoHabilitadoArt10
    (tipo : TipoEstablecimientoSNS) (cumpleRequisitosLeyYReglamento : Bool) : Bool :=
  match tipo with
  | .publico => cumpleRequisitosLeyYReglamento
  | .privado => cumpleRequisitosLeyYReglamento

-- Art. 11
def equipoInterdisciplinarioValidoArt11 (c : ComposicionEquipoArt11) : Bool :=
  c.tieneMedicos && c.tieneEnfermeros && c.tienePsicologos && c.tieneTrabajadoresSociales

-- Art. 12
def autoridadEstructuraArt12 (tipo : TipoEstablecimientoSNS) : AutoridadEstructuraArt12 :=
  match tipo with
  | .publico => .enteRectorSalud
  | .privado => .propioEstablecimientoSujetoALey

-- Art. 13
def obligacionesMinimasCumplidasArt13 (r : RegistroObligacionesArt13) : Bool :=
  r.evaluaSituacionClinica &&
  r.realizaHistoriaClinica &&
  r.evaluaProblemasFisicosPsiquicosEspiritualesSociales &&
  r.atiendeYDerivaUrgencias &&
  r.apoyaTratamientoFisicoPsiquicoEspiritual &&
  r.realizaSeguimientoYControl &&
  r.llenaCertificadosDefuncion &&
  r.realizaSeguimientoDueloFamilia

-- Art. 14
def ofertaAcademicaEducacionSuperiorValidaArt14
    (pregradoYPostgrado accesoEspecializacionNacionalYExterior homologacionTitulos : Bool) : Bool :=
  pregradoYPostgrado && accesoEspecializacionNacionalYExterior && homologacionTitulos

-- Art. 15
def servicioComplementarioValidoArt15
    (_tipo : TipoEstablecimientoSNS) (coordinado continuo acordeDiagnosticoYNecesidades : Bool) : Bool :=
  coordinado && continuo && acordeDiagnosticoYNecesidades

-- Art. 16
def derivacionPermitidaArt16 (s : SolicitudDerivacionArt16) : Bool :=
  s.existeConvenioSuscrito &&
  s.cumpleFormaReglamentaria &&
  decide (s.camasOcupadasPrivado < s.capacidadCamasAdmitidaPrivado)

def procedeSuministroMedicamentosConvenioArt16
    (s : SolicitudDerivacionArt16) (convenioIncluyeMedicamentos : Bool) : Bool :=
  derivacionPermitidaArt16 s &&
  s.pacienteDerivadoDesdePublico &&
  s.pacienteSinCobertura &&
  convenioIncluyeMedicamentos

-- Art. 17
def programaEnteRectorValidoArt17 (p : ProgramaEnteRectorArt17) : Bool :=
  p.enfoqueIntegralCientificoHumanitario &&
  p.cubreEnfermedadesCronicasAvanzadasYTerminales &&
  p.controlDolorYSintomasFisicosPsicosociales &&
  p.apoyoRehabilitacionYVidaActiva &&
  p.apoyoAFamiliaYDuelo &&
  p.docenciaInvestigacionYDifusion

-- Art. 18
def mandatoPresupuestarioArt18
    (inst : InstitucionPresupuestoArt18) (analisisPrevioRealizado : Bool) :
    Option MandatoPresupuestarioArt18 :=
  match inst with
  | .autoridadNacionalSalud =>
      if analisisPrevioRealizado then some .redistribuirPresupuestoTrasAnalisis else none
  | .ministerioEconomiaFinanzas
  | .ministerioTrabajo
  | .secretariaEducacionSuperior
  | .ministerioInclusionEconomicaSocial
  | .otraInstitucionPublica =>
      some .requerirDistribucionPartidasPresupuestarias

-- Art. 19
def campanaDifusionValidaArt19
    (seminariosCursosTalleres coordinadaConPublicoYPrivado alcanceNacional : Bool) : Bool :=
  seminariosCursosTalleres && coordinadaConPublicoYPrivado && alcanceNacional

-- Art. 20
def apoyoEspecializacionValidoArt20
    (becasEstudiantiles facilidadesExterior homologacionTitulos : Bool) : Bool :=
  becasEstudiantiles && facilidadesExterior && homologacionTitulos

-- Disposición General Primera
def garantiaFondosDG1 (fondosAsignadosDT22 fondosRequeridos : CentavosUSD) : Bool :=
  decide (fondosRequeridos.valor ≤ fondosAsignadosDT22.valor)

-- Disposición General Segunda
def aplicaPreferenciaConstitucionalDG2
    (esZonaFronterizaArt249 otraPreferenciaConstitucional : Bool) : Bool :=
  esZonaFronterizaArt249 || otraPreferenciaConstitucional

-- Disposición Transitoria Primera (180 días)
def plazoReglamentoDT1 : Dias := ⟨180⟩

def reglamentoEnPlazoDT1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDT1.valor)

-- Disposición Transitoria Segunda (200 días)
def plazoNormativaSecundariaDT2 : Dias := ⟨200⟩

def normativaSecundariaEnPlazoDT2 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoNormativaSecundariaDT2.valor)

-- Disposición Transitoria Tercera (200 días)
def plazoReorganizacionPresupuestariaDT3 : Dias := ⟨200⟩

def reorganizacionPresupuestariaEnPlazoDT3 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReorganizacionPresupuestariaDT3.valor)

-- Disposición Transitoria Cuarta (180 días)
def plazoPoliticasMSPDT4 : Dias := ⟨180⟩

def politicasMSPEnPlazoDT4 (diasDesdePromulgacion : Dias) (enfoqueIntercultural : Bool) : Bool :=
  enfoqueIntercultural && decide (diasDesdePromulgacion.valor ≤ plazoPoliticasMSPDT4.valor)

-- Disposición Transitoria Quinta (cumplido el plazo de DT3 = 200 días)
def adecuacionesEstablecimientosExigiblesDT5
    (diasDesdePublicacion : Dias) (perteneceSNS : Bool) : Bool :=
  perteneceSNS && decide (plazoReorganizacionPresupuestariaDT3.valor ≤ diasDesdePublicacion.valor)

-- Disposición Transitoria Sexta (200 días)
def plazoMallasCurricularesDT6 : Dias := ⟨200⟩

def mallasCurricularesEnPlazoDT6 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoMallasCurricularesDT6.valor)

-- Disposición Derogatoria Única
def derogadaPorDisposicionDerogatoria (peldanoNorma : Peldano425) (seOponeOInconforme : Bool) : Bool :=
  seOponeOInconforme && peldanoSuperiorOIgual jerarquiaNorma peldanoNorma

-- Disposición Final Única
def leyVigenteDesdeRO
    (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 30/30
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Objetivo del Sistema Nacional de Cuidados Paliativos: atención integral desde el diagnóstico de enfermedad avanzada o incurable en cualquier etapa."
    , funcionesAsociadas := ["EstadoDiagnosticoArt1", "tieneDerechoAtencionArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Orden público e interés social; aplicación obligatoria en todo el Sistema Nacional de Salud en el territorio nacional."
    , funcionesAsociadas := ["TipoEstablecimientoSNS", "SujetoSNSArt2", "aplicacionObligatoriaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "11 definiciones legales y régimen derrotable de decisiones anticipadas en etapa final de vida (con remisión vacía al consentimiento informado)."
    , funcionesAsociadas := ["DefinicionArt3", "esDefinicionLegalArt3", "esEnfermedadElegibleArt3", "cubreCuatroDimensionesArt3", "decisorPlanificacionAnticipadaArt3", "decisionAnticipadaValidaArt3", "fronteraArt3ConsentimientoInformado"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Caracterización estructural del sistema: multimodal, interdisciplinario, complementario y solidario."
    , funcionesAsociadas := ["PerfilSistemaArt4", "cumpleCaracteristicasSistemaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Ocho principios rectores, gratuidad universal pública/privada, límite de interculturalidad y frontera bioética."
    , funcionesAsociadas := ["PrincipioArt5", "esPrincipioRectorArt5", "accesoGratuitoUniversalArt5", "practicaCulturalAdmisibleArt5", "rechazoTratamientoBioeticoAdmisibleArt5", "fronteraArt5CalidadYBioetica"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Catálogo de siete derechos de pacientes y familias con estándar cualitativo abierto de esperanza realista."
    , funcionesAsociadas := ["CoberturaDerechosArt6", "garantiaIntegralDerechosArt6", "fronteraArt6EsperanzaRealista"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Tres modalidades del sistema multimodal: hospitalización, ambulatoria y domiciliaria con requisitos por modalidad."
    , funcionesAsociadas := ["ModalidadAtencionArt7", "ConfiguracionModalidadArt7", "modalidadHabilitadaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Programas de capacitación por nivel de atención: cuarto nivel para niveles 2 y 3, ampliación para nivel 1."
    , funcionesAsociadas := ["NivelAtencionSalud", "TipoCapacitacionArt8", "capacitacionCorrespondienteArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Voluntariado colaborador en apoyo, asistencia, vigilancia y control bajo Ley de Acción Voluntaria y supervisión especialista."
    , funcionesAsociadas := ["RolVoluntariadoArt9", "voluntariadoValidoArt9", "fronteraArt9RolVoluntariado"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Habilitación de establecimientos públicos y privados que cumplan requisitos legales y reglamentarios."
    , funcionesAsociadas := ["establecimientoHabilitadoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Composición obligatoria del equipo interdisciplinario (médicos, enfermeros, psicólogos y trabajadores sociales)."
    , funcionesAsociadas := ["ComposicionEquipoArt11", "equipoInterdisciplinarioValidoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Competencia sobre estructura organizativa: ente rector en establecimientos públicos y propio establecimiento en privados sujeto a la Ley."
    , funcionesAsociadas := ["AutoridadEstructuraArt12", "autoridadEstructuraArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Obligaciones clínicas, de historia clínica, certificados de defunción y seguimiento de duelo del establecimiento y equipo."
    , funcionesAsociadas := ["RegistroObligacionesArt13", "obligacionesMinimasCumplidasArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Obligaciones del ente rector de educación superior en oferta de pre/postgrado, especialización y homologación."
    , funcionesAsociadas := ["ofertaAcademicaEducacionSuperiorValidaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Deber de servicio coordinado y continuo que garantice complementariedad público-privada según diagnóstico."
    , funcionesAsociadas := ["servicioComplementarioValidoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_derrotable
    , resumen := "Convenios de complementariedad, suministro de medicamentos sin cobertura y prohibición absoluta de exceder camas privadas admitidas."
    , funcionesAsociadas := ["SolicitudDerivacionArt16", "derivacionPermitidaArt16", "procedeSuministroMedicamentosConvenioArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Nueve atribuciones del ente rector de salud incluyendo programa integral, dolor, rehabilitación, duelo y docencia."
    , funcionesAsociadas := ["ProgramaEnteRectorArt17", "programaEnteRectorValidoArt17", "fronteraArt17ProgramaNacional"] }
  , { unidadId := "art-18"
    , categoria := .regla_mixta
    , resumen := "Redistribución presupuestaria de la Autoridad Nacional en Salud tras análisis y requerimiento de partidas por otras entidades públicas."
    , funcionesAsociadas := ["InstitucionPresupuestoArt18", "MandatoPresupuestarioArt18", "mandatoPresupuestarioArt18", "fronteraArt18AnalisisPresupuestario"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Difusión ciudadana nacional mediante seminarios, cursos y talleres coordinados con entidades públicas y privadas."
    , funcionesAsociadas := ["campanaDifusionValidaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Becas estudiantiles, facilidades de estudio en el exterior y homologación de títulos por el ente rector de educación superior."
    , funcionesAsociadas := ["apoyoEspecializacionValidoArt20"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_mixta
    , resumen := "Garantía estatal de fondos conforme a la Disposición Transitoria Vigésima Segunda de la Constitución."
    , funcionesAsociadas := ["garantiaFondosDG1", "fronteraDG1Constitucional"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_mixta
    , resumen := "Aplicación preferente constitucional, principalmente Art. 249 CRE sobre zonas fronterizas."
    , funcionesAsociadas := ["aplicaPreferenciaConstitucionalDG2", "fronteraDG2ZonasFronterizas"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde publicación en Registro Oficial para emisión del Reglamento por el Presidente."
    , funcionesAsociadas := ["plazoReglamentoDT1", "reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 200 días desde publicación en Registro Oficial para normativa secundaria del ente rector de salud."
    , funcionesAsociadas := ["plazoNormativaSecundariaDT2", "normativaSecundariaEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 200 días desde publicación en Registro Oficial para reorganización presupuestaria del ente rector de salud."
    , funcionesAsociadas := ["plazoReorganizacionPresupuestariaDT3", "reorganizacionPresupuestariaEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde promulgación en Registro Oficial para políticas y programas interculturales del MSP."
    , funcionesAsociadas := ["plazoPoliticasMSPDT4", "politicasMSPEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Adecuaciones de establecimientos públicos y privados del SNS exigibles al cumplirse el plazo de 200 días de DT3."
    , funcionesAsociadas := ["adecuacionesEstablecimientosExigiblesDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 200 días desde publicación en Registro Oficial para normativa de mallas curriculares por educación superior."
    , funcionesAsociadas := ["plazoMallasCurricularesDT6", "mallasCurricularesEnPlazoDT6"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_derrotable
    , resumen := "Derogatoria de disposiciones de igual o menor jerarquía que se opongan o no guarden conformidad con la Ley."
    , funcionesAsociadas := ["derogadaPorDisposicionDerogatoria"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir del día de publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_art1_diagnostico_habilita_en_cualquier_etapa :
    ∀ (etapa : Bool),
      tieneDerechoAtencionArt1 .enfermedadAvanzada etapa = true ∧
      tieneDerechoAtencionArt1 .enfermedadIncurable etapa = true ∧
      tieneDerechoAtencionArt1 .sinDiagnostico etapa = false := by
  intro etapa
  exact ⟨rfl, rfl, rfl⟩

theorem thm_art3_autonomia_paciente_prevalece_sobre_terceros :
    ∀ (s : SituacionPacienteFinVidaArt3),
      s.enFaseTerminal = true →
      s.plenaCapacidadDiscernimiento = true →
      s.completoUsoFacultadesMentales = true →
      s.competenciaLegal = true →
      decisorPlanificacionAnticipadaArt3 s = .propioPaciente := by
  intro s h1 h2 h3 h4
  simp [decisorPlanificacionAnticipadaArt3, h1, h2, h3, h4]

theorem thm_art3_autoridad_solo_subsidiaria_en_abandono :
    ∀ (s : SituacionPacienteFinVidaArt3),
      decisorPlanificacionAnticipadaArt3 s = .autoridadSanitariaNacional →
      s.enFaseTerminal = true ∧
      s.tieneRepresentanteOFamiliar = false ∧
      s.situacionAbandonoVerificada = true ∧
      !(s.plenaCapacidadDiscernimiento && s.completoUsoFacultadesMentales && s.competenciaLegal) = true := by
  intro s h
  unfold decisorPlanificacionAnticipadaArt3 at h
  cases hTerm : s.enFaseTerminal
  · simp [hTerm] at h
  · cases hCap : (s.plenaCapacidadDiscernimiento && s.completoUsoFacultadesMentales && s.competenciaLegal)
    · cases hRep : s.tieneRepresentanteOFamiliar
      · cases hAb : s.situacionAbandonoVerificada
        · simp [hTerm, hCap, hRep, hAb] at h
        · exact ⟨rfl, rfl, rfl, rfl⟩
      · simp [hTerm, hCap, hRep] at h
    · simp [hTerm, hCap] at h

theorem thm_art5_interculturalidad_derrotada_si_interfiere_salud :
    ∀ (p : PracticaCulturalArt5),
      p.interfiereSaludOBienestar = true →
      practicaCulturalAdmisibleArt5 p = false := by
  intro p h
  simp [practicaCulturalAdmisibleArt5, h]

theorem thm_art5_universalidad_gratuita_publico_y_privado :
    ∀ (t : TipoEstablecimientoSNS),
      accesoGratuitoUniversalArt5 true t = true := by
  intro t
  cases t <;> rfl

theorem thm_art11_equipo_requiere_cuatro_disciplinas :
    ∀ (c : ComposicionEquipoArt11),
      equipoInterdisciplinarioValidoArt11 c = true →
      c.tieneMedicos = true ∧
      c.tieneEnfermeros = true ∧
      c.tienePsicologos = true ∧
      c.tieneTrabajadoresSociales = true := by
  intro c h
  unfold equipoInterdisciplinarioValidoArt11 at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1.1, h.1.1.2, h.1.2, h.2⟩

theorem thm_art16_derivacion_nunca_excede_capacidad_camas :
    ∀ (s : SolicitudDerivacionArt16),
      derivacionPermitidaArt16 s = true →
      s.camasOcupadasPrivado + 1 ≤ s.capacidadCamasAdmitidaPrivado ∧
      s.existeConvenioSuscrito = true ∧
      s.cumpleFormaReglamentaria = true := by
  intro s h
  unfold derivacionPermitidaArt16 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨by omega, h.1.1, h.1.2⟩

theorem thm_plazos_dt1_dt4_implican_dt2_dt3_dt6 :
    ∀ (d : Dias),
      reglamentoEnPlazoDT1 d = true →
      normativaSecundariaEnPlazoDT2 d = true ∧
      reorganizacionPresupuestariaEnPlazoDT3 d = true ∧
      mallasCurricularesEnPlazoDT6 d = true := by
  intro d h
  unfold reglamentoEnPlazoDT1 plazoReglamentoDT1 at h
  unfold normativaSecundariaEnPlazoDT2 plazoNormativaSecundariaDT2
  unfold reorganizacionPresupuestariaEnPlazoDT3 plazoReorganizacionPresupuestariaDT3
  unfold mallasCurricularesEnPlazoDT6 plazoMallasCurricularesDT6
  simp only [decide_eq_true_eq] at h ⊢
  omega

theorem thm_dt5_exigible_tras_vencimiento_dt3 :
    ∀ (d : Dias),
      reorganizacionPresupuestariaEnPlazoDT3 d = false →
      adecuacionesEstablecimientosExigiblesDT5 d true = true := by
  intro d h
  unfold reorganizacionPresupuestariaEnPlazoDT3 plazoReorganizacionPresupuestariaDT3 at h
  unfold adecuacionesEstablecimientosExigiblesDT5 plazoReorganizacionPresupuestariaDT3
  simp only [decide_eq_false_iff_not] at h
  simp only [Bool.true_and, decide_eq_true_eq]
  omega

theorem thm_derogatoria_no_alcanza_rango_superior_a_ley_organica :
    ∀ (p : Peldano425) (opone : Bool),
      peldanoEstrictoSuperior p .leyOrganica = true →
      derogadaPorDisposicionDerogatoria p opone = false := by
  intro p opone hSup
  cases p <;> simp_all [peldanoEstrictoSuperior, peldanoSuperiorOIgual,
    derogadaPorDisposicionDerogatoria, jerarquiaNorma, rangoPeldano, Nat.blt, Nat.ble]

/-- Tensión normativa formalizada (Art. 5 Universalidad vs Art. 16 Convenios):
    Art. 5 ordena acceso gratuito en todo establecimiento privado sin condicionar a convenio,
    pero sin convenio suscrito el Art. 16 impide derivación y suministro de medicamentos. -/
theorem thm_tension_universalidad_art5_vs_convenio_art16 :
    ∀ (s : SolicitudDerivacionArt16) (inclMed : Bool),
      s.existeConvenioSuscrito = false →
      accesoGratuitoUniversalArt5 true .privado = true ∧
      derivacionPermitidaArt16 s = false ∧
      procedeSuministroMedicamentosConvenioArt16 s inclMed = false := by
  intro s inclMed hNoConv
  simp [accesoGratuitoUniversalArt5, procedeSuministroMedicamentosConvenioArt16,
    derivacionPermitidaArt16, hNoConv]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 y Art. 2
    tieneDerechoAtencionArt1 .enfermedadAvanzada true = true ∧
    tieneDerechoAtencionArt1 .otraEnfermedadNoAvanzadaNiIncurable true = false ∧
    aplicacionObligatoriaArt2 ⟨.privado, true, true⟩ = true ∧
    aplicacionObligatoriaArt2 ⟨.privado, true, false⟩ = false ∧
    -- Art. 3 (definiciones, elegibilidad, dimensiones, decisor fin de vida)
    esDefinicionLegalArt3 .etapaFinalDeVida = true ∧
    esEnfermedadElegibleArt3 false false false false true false = true ∧
    esEnfermedadElegibleArt3 false false false false false false = false ∧
    cubreCuatroDimensionesArt3 [.fisico, .psicologico, .social, .espiritual] = true ∧
    cubreCuatroDimensionesArt3 [.fisico, .psicologico, .social] = false ∧
    decisorPlanificacionAnticipadaArt3 ⟨true, true, true, true, true, false, true⟩ = .propioPaciente ∧
    decisorPlanificacionAnticipadaArt3 ⟨true, false, true, true, true, false, true⟩ = .representanteOFamilia ∧
    decisorPlanificacionAnticipadaArt3 ⟨true, false, false, false, false, true, true⟩ = .autoridadSanitariaNacional ∧
    decisionAnticipadaValidaArt3 ⟨true, true, true, true, false, false, true⟩ = true ∧
    decisionAnticipadaValidaArt3 ⟨true, true, true, true, false, false, false⟩ = false ∧
    -- Art. 4, Art. 5, Art. 6
    cumpleCaracteristicasSistemaArt4 ⟨true, true, true, true⟩ = true ∧
    esPrincipioRectorArt5 .bioetica = true ∧
    accesoGratuitoUniversalArt5 true .publico = true ∧
    practicaCulturalAdmisibleArt5 ⟨true, false⟩ = true ∧
    practicaCulturalAdmisibleArt5 ⟨true, true⟩ = false ∧
    rechazoTratamientoBioeticoAdmisibleArt5 true = true ∧
    garantiaIntegralDerechosArt6 ⟨true, true, true, true, true, true, true⟩ = true ∧
    -- Art. 7, Art. 8, Art. 9, Art. 10
    modalidadHabilitadaArt7 ⟨.hospitalizacion, true, true, false, false⟩ = true ∧
    modalidadHabilitadaArt7 ⟨.ambulatoria, true, false, true, false⟩ = true ∧
    modalidadHabilitadaArt7 ⟨.domiciliaria, false, false, false, true⟩ = true ∧
    capacitacionCorrespondienteArt8 .primerNivel = .capacitacionAmpliacionPrimerNivel ∧
    capacitacionCorrespondienteArt8 .segundoNivel = .especializacionCuartoNivel ∧
    capacitacionCorrespondienteArt8 .tercerNivel = .especializacionCuartoNivel ∧
    voluntariadoValidoArt9 .apoyo true true = true ∧
    establecimientoHabilitadoArt10 .privado true = true := by
  decide

example :
    -- Art. 11, 12, 13, 14, 15
    equipoInterdisciplinarioValidoArt11 ⟨true, true, true, true, false⟩ = true ∧
    equipoInterdisciplinarioValidoArt11 ⟨true, true, false, true, true⟩ = false ∧
    autoridadEstructuraArt12 .publico = .enteRectorSalud ∧
    autoridadEstructuraArt12 .privado = .propioEstablecimientoSujetoALey ∧
    obligacionesMinimasCumplidasArt13 ⟨true, true, true, true, true, true, true, true⟩ = true ∧
    ofertaAcademicaEducacionSuperiorValidaArt14 true true true = true ∧
    servicioComplementarioValidoArt15 .privado true true true = true ∧
    -- Art. 16 (frontera capacidad camas: cap-1, cap, cap+1)
    derivacionPermitidaArt16 ⟨true, true, 9, 10, true, true⟩ = true ∧
    derivacionPermitidaArt16 ⟨true, true, 10, 10, true, true⟩ = false ∧
    derivacionPermitidaArt16 ⟨true, true, 11, 10, true, true⟩ = false ∧
    procedeSuministroMedicamentosConvenioArt16 ⟨true, true, 9, 10, true, true⟩ true = true ∧
    procedeSuministroMedicamentosConvenioArt16 ⟨true, true, 9, 10, true, false⟩ true = false ∧
    -- Art. 17, 18, 19, 20, DG1, DG2
    programaEnteRectorValidoArt17 ⟨true, true, true, true, true, true⟩ = true ∧
    mandatoPresupuestarioArt18 .autoridadNacionalSalud true = some .redistribuirPresupuestoTrasAnalisis ∧
    mandatoPresupuestarioArt18 .autoridadNacionalSalud false = none ∧
    mandatoPresupuestarioArt18 .ministerioEconomiaFinanzas false = some .requerirDistribucionPartidasPresupuestarias ∧
    campanaDifusionValidaArt19 true true true = true ∧
    apoyoEspecializacionValidoArt20 true true true = true ∧
    garantiaFondosDG1 ⟨1000⟩ ⟨1000⟩ = true ∧
    garantiaFondosDG1 ⟨999⟩ ⟨1000⟩ = false ∧
    aplicaPreferenciaConstitucionalDG2 true false = true ∧
    -- DT1 (179, 180, 181 días) y DT4 (179, 180, 181 días)
    reglamentoEnPlazoDT1 ⟨179⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨180⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨181⟩ = false ∧
    politicasMSPEnPlazoDT4 ⟨179⟩ true = true ∧
    politicasMSPEnPlazoDT4 ⟨180⟩ true = true ∧
    politicasMSPEnPlazoDT4 ⟨181⟩ true = false ∧
    -- DT2, DT3, DT5, DT6 (199, 200, 201 días)
    normativaSecundariaEnPlazoDT2 ⟨199⟩ = true ∧
    normativaSecundariaEnPlazoDT2 ⟨200⟩ = true ∧
    normativaSecundariaEnPlazoDT2 ⟨201⟩ = false ∧
    reorganizacionPresupuestariaEnPlazoDT3 ⟨199⟩ = true ∧
    reorganizacionPresupuestariaEnPlazoDT3 ⟨200⟩ = true ∧
    reorganizacionPresupuestariaEnPlazoDT3 ⟨201⟩ = false ∧
    adecuacionesEstablecimientosExigiblesDT5 ⟨199⟩ true = false ∧
    adecuacionesEstablecimientosExigiblesDT5 ⟨200⟩ true = true ∧
    adecuacionesEstablecimientosExigiblesDT5 ⟨201⟩ true = true ∧
    mallasCurricularesEnPlazoDT6 ⟨199⟩ = true ∧
    mallasCurricularesEnPlazoDT6 ⟨200⟩ = true ∧
    mallasCurricularesEnPlazoDT6 ⟨201⟩ = false ∧
    -- Disposición Derogatoria Única y Disposición Final Única
    derogadaPorDisposicionDerogatoria .leyOrganica true = true ∧
    derogadaPorDisposicionDerogatoria .leyOrdinaria true = true ∧
    derogadaPorDisposicionDerogatoria .constitucion true = false ∧
    leyVigenteDesdeRO true ⟨2025, 3, 28⟩ ⟨2025, 3, 28⟩ = true ∧
    leyVigenteDesdeRO true ⟨2025, 3, 27⟩ ⟨2025, 3, 28⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_CuidadosPaliativos
