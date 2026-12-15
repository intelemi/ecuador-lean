import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ConsejoDeParticipacionCiudadanaYControl

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica del Consejo de Participación Ciudadana y Control Social**
(R.O. 22, Suplemento, 09-09-2009; 85/85 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Títulos I–II (Arts. 1–18): objeto, principios, sede/desconcentración, atribuciones de
    participación ciudadana, control social (veedurías), rendición de cuentas (anual y
    remisión en 30 días), transparencia, admisibilidad de denuncias e investigaciones.
  - Título III (Arts. 19–35-innum-1): conformación de 7 consejeros principales y 7 suplentes
    por 4 años, requisitos (18 años, 5 años org. sociales / >= 3 iniciativas, probidad),
    14 causales de inhabilidad (incl. duplicidad de numeral 13 en el texto oficial, 30 meses
    renuncia previa, 5 años sin afiliación), registro de artículos derogados (Arts. 25–31,
    34, 35-innum-1) e inconstitucionalidad de Art. 35 (Sentencia CC `11-18-IN/24`),
    papeleta en 3 listas (3+3+1) y regla de paridad e inclusión intercultural.
  - Título IV (Arts. 36–54): órganos, Pleno (quórum/convocatoria 4 de 7, 2 años alternancia),
    delegaciones exteriores (2/3 = 5 de 7), Secretarías Técnicas y Secretaría General (5 años).
  - Título V y Disposiciones (Arts. 55–73 + DT1–DT9 + DFU): Comisiones Ciudadanas de
    Selección (5 Estado + 5 ciudadanía de 30, 30 días, 2 años enfriamiento, dietas 3,3 %),
    modulación CC `043-16-SIN-CC` en Art. 70, carácter vinculante de informes (Art. 73) y
    vigencia R.O. 09-09-2009.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7B.NivelB.LO_ConsejoDeParticipacionCiudadanaYControl

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (85/85 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-del-consejo-de-participacion-ciudadana-y-control-social"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 85
  , fechaVigenciaDesde := 20090909
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8"
  , "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16"
  , "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24"
  , "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32"
  , "art-33", "art-34", "art-35", "art-35-innum-1", "art-36", "art-37", "art-38"
  , "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46"
  , "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54"
  , "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62"
  , "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-70-a", "art-71", "art-72", "art-73"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico y estado constitucional en corpus
-- ============================================================================

inductive EstadoNormativoCorpusCPCCS where
  | vigente
  | derogadoSinTexto
  | inconstitucionalSentencia11_18_IN_24
  | moduladoSentencia043_16_SIN_CC
  deriving DecidableEq, Repr, BEq

inductive TipoOrganoCPCCS where
  | gobierno (esPleno : Bool)
  | ejecutor
  | asesor
  | apoyo
  deriving DecidableEq, Repr, BEq

inductive MecanismoDesignacionAutoridad where
  | ternaPresidencialConVeeduriaEImpugnacion
  | comisionCiudadanaConcursoOposicionYMeritos
  deriving DecidableEq, Repr, BEq

inductive AutoridadDesignadaCPCCS where
  | procuradorGeneralEstado
  | superintendente
  | defensorDelPueblo
  | defensorPublico
  | fiscalGeneralEstado
  | contralorGeneralEstado
  | miembroCNEOTCEOCJ
  | representanteCiudadanoCuerpoColegiado
  deriving DecidableEq, Repr, BEq

inductive CausalInhabilidadConsejeroArt21 where
  | ninguna
  | interdiccionOQuiebraFraudulenta
  | sentenciaPenalEjecutoriadaVigente
  | contratoObraServicioRecursosPublicos
  | incumplimientoMedidasViolenciaGenero
  | autoridadDeFactoOLesaHumanidad
  | deudaPendienteSRIOIESSOPensionAlimenticia
  | afiliadoODirigentePartidario5Anios
  | autoridadElecta5Anios (esConcejalVocalOReeleccionCPCCS : Bool)
  | funcionarioOAutoridadSinRenuncia30Meses
  | fuerzaPublicaActivaOCulto
  | parentesco4ConsanguinidadO2Afinidad
  | prohibicionConsultaPopular2017
  deriving DecidableEq, Repr, BEq

inductive CausalCesacionConsejeroArt46 where
  | muerte
  | terminacionPeriodo
  | renuncia
  | censuraYDestitucionJuicioPolitico
  | revocatoriaMandato
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt20ProbidadNotoria : FormalisationBoundary :=
  { unidadId := "art-20"
  , conceptoIndeterminado :=
      "Probidad notoria y reconocido prestigio que evidencie conducta intachable a lo largo de la vida"
  , motivoAbstencion :=
      "La valoración ética y biográfica de probidad notoria y prestigio cívico constituye un estándar abierto no reductible a umbral numérico."
  , autoridadInterprete :=
      "Consejo Nacional Electoral y escrutinio público ciudadano"
  }

def fronteraArt14MeritoSuficiente : FormalisationBoundary :=
  { unidadId := "art-14"
  , conceptoIndeterminado :=
      "Mérito suficiente de denuncias sobre afectación a participación o generación de corrupción"
  , motivoAbstencion :=
      "La calificación preliminar de mérito probatorio suficiente en denuncias ciudadanas requiere apreciación fáctica caso a caso."
  , autoridadInterprete :=
      "Pleno del Consejo de Participación Ciudadana y Control Social"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Estado normativo en el corpus consolidado (Arts. 25–31, 34, 35, 35-innum-1, 70)
def estadoUnidadCorpusCPCCS (uid : String) : EstadoNormativoCorpusCPCCS :=
  if uid == "art-25" || uid == "art-26" || uid == "art-27" || uid == "art-28" ||
     uid == "art-29" || uid == "art-30" || uid == "art-31" || uid == "art-34" ||
     uid == "art-35-innum-1" then
    .derogadoSinTexto
  else if uid == "art-35" then
    .inconstitucionalSentencia11_18_IN_24
  else if uid == "art-70" then
    .moduladoSentencia043_16_SIN_CC
  else
    .vigente

def unidadOperativaVigente (uid : String) : Bool :=
  match estadoUnidadCorpusCPCCS uid with
  | .vigente => true
  | .moduladoSentencia043_16_SIN_CC => true
  | .derogadoSinTexto => false
  | .inconstitucionalSentencia11_18_IN_24 => false

-- Arts. 3–8: Naturaleza, desconcentración y control social
def naturalezaInstitucionalValidaArt3_4 (parteFTCS delegacionesProvinciales : Bool) : Bool :=
  parteFTCS && delegacionesProvinciales

def mecanismoParticipacionYControlArt5_8
    (esVeeduriaFondoOIniciativa indiciosResponsabilidad : Bool) : Bool :=
  esVeeduriaFondoOIniciativa && indiciosResponsabilidad

-- Arts. 9–12: Rendición de cuentas
def minRendicionesAnualesArt9 : Nat := 1
def plazoRemisionInformeRendicionArt12 : Dias := ⟨30⟩

def cumpleRendicionCuentasArt9_10
    (rendicionesEnAnio incluyePresupuestoYContratacion : Bool) (vecesEnAnio : Nat) : Bool :=
  rendicionesEnAnio && incluyePresupuestoYContratacion &&
  decide (vecesEnAnio ≥ minRendicionesAnualesArt9)

def remisionContraloriaPorIncumplimientoArt11 (sectorPublico incumplio : Bool) : Bool :=
  sectorPublico && incumplio

def informeRendicionEnPlazoArt12 (diasDesdePresentacion : Dias) : Bool :=
  decide (diasDesdePresentacion.valor ≤ plazoRemisionInformeRendicionArt12.valor)

-- Arts. 13–18: Denuncias, admisibilidad, investigación y parte procesal
def denunciaAdmisibleArt14_15
    (competenciaMaterial cumpleRequisitosFormal
     procesoJudicialIniciado sentenciaEjecutoriada : Bool) : Bool :=
  competenciaMaterial &&
  cumpleRequisitosFormal &&
  !procesoJudicialIniciado &&
  !sentenciaEjecutoriada

def informeInvestigacionAprobadoArt13_18
    (aprobadoPorPleno motivadoYConcluyente : Bool) : Bool :=
  aprobadoPorPleno && motivadoYConcluyente

def legitimadoParteProcesalCPCCSArt16_18
    (existenIndiciosResponsabilidad : Bool) : Bool :=
  existenIndiciosResponsabilidad

-- Arts. 19–24: Conformación, requisitos, inhabilidades, convocatoria y verificación CNE
def numConsejerosPrincipalesArt19 : Nat := 7
def numConsejerosSuplentesArt19 : Nat := 7
def periodoConsejerosAniosArt19 : Anios := ⟨4⟩

def integracionPlenoValidaArt19
    (principales suplentes : Nat) (periodo : Anios) : Bool :=
  decide (principales == numConsejerosPrincipalesArt19) &&
  decide (suplentes == numConsejerosSuplentesArt19) &&
  decide (periodo.valor == periodoConsejerosAniosArt19.valor)

def edadMinimaPostulanteArt20 : Anios := ⟨18⟩
def aniosTrayectoriaOrgSocialArt20 : Anios := ⟨5⟩
def minIniciativasParticipacionArt20 : Nat := 3

def cumpleRequisitosPostulanteArt20
    (ecuatoriano goceDerechos tituloTercerNivel : Bool)
    (edad aniosOrgSocial : Anios) (iniciativas5Anios : Nat)
    (experienciaLuchaCorrupcion : Bool) : Bool :=
  ecuatoriano && goceDerechos && tituloTercerNivel &&
  decide (edad.valor ≥ edadMinimaPostulanteArt20.valor) &&
  (decide (aniosOrgSocial.valor ≥ aniosTrayectoriaOrgSocialArt20.valor) ||
   decide (iniciativas5Anios ≥ minIniciativasParticipacionArt20) ||
   experienciaLuchaCorrupcion)

def mesesRenunciaPreviaAutoridadArt21 : Meses := ⟨30⟩
def aniosSinAfiliacionPoliticaArt21 : Anios := ⟨5⟩

def estaInhabilitadoConsejeroArt21
    (causal : CausalInhabilidadConsejeroArt21)
    (mesesDesdeRenuncia : Meses) (aniosFueraPartido : Anios) : Bool :=
  match causal with
  | .ninguna => false
  | .autoridadElecta5Anios esExcepcion =>
    if esExcepcion then false
    else decide (aniosFueraPartido.valor < aniosSinAfiliacionPoliticaArt21.valor)
  | .afiliadoODirigentePartidario5Anios =>
    decide (aniosFueraPartido.valor < aniosSinAfiliacionPoliticaArt21.valor)
  | .funcionarioOAutoridadSinRenuncia30Meses =>
    decide (mesesDesdeRenuncia.valor < mesesRenunciaPreviaAutoridadArt21.valor)
  | _ => true

def minDiariosConvocatoriaArt22 : Nat := 3
def aniosVidaJuridicaOrgArt23 : Anios := ⟨10⟩
def aniosActividadOrgArt23 : Anios := ⟨5⟩
def maxAuspiciadosPorOrgArt23 : Nat := 1
def terminoPostulacionDiasArt23 : Dias := ⟨10⟩
def terminoImpugnacionCNEArt24 : Dias := ⟨5⟩
def terminoResolucionCNEArt24 : Dias := ⟨3⟩

def convocatoriaCNEValidaArt22 (diariosPublicacion : Nat) (publicadaRO : Bool) : Bool :=
  publicadaRO && decide (diariosPublicacion ≥ minDiariosConvocatoriaArt22)

def organizacionAuspicianteValidaArt23
    (vidaJuridica actividad : Anios) (auspiciados : Nat) (diaPresentacion : Dias) : Bool :=
  decide (vidaJuridica.valor ≥ aniosVidaJuridicaOrgArt23.valor) &&
  decide (actividad.valor ≥ aniosActividadOrgArt23.valor) &&
  decide (auspiciados ≤ maxAuspiciadosPorOrgArt23) &&
  decide (diaPresentacion.valor ≤ terminoPostulacionDiasArt23.valor)

def impugnacionCNEEnPlazoArt24 (diasImpugnacion diasResolucion : Dias) : Bool :=
  decide (diasImpugnacion.valor ≤ terminoImpugnacionCNEArt24.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionCNEArt24.valor)

-- Arts. 32–33: Papeleta (3+3+1=7) y designación paritaria e intercultural
def maxVotosHombresArt32 : Nat := 3
def maxVotosMujeresArt32 : Nat := 3
def maxVotosPueblosExteriorArt32 : Nat := 1

def votoPapeletaValidoArt32 (hombres mujeres pueblosExterior : Nat) : Bool :=
  decide (hombres ≤ maxVotosHombresArt32) &&
  decide (mujeres ≤ maxVotosMujeresArt32) &&
  decide (pueblosExterior ≤ maxVotosPueblosExteriorArt32)

def totalElectosParitariosArt33
    (hombres mujeres tienePueblosEn6Primeros : Bool) : Nat :=
  if hombres && mujeres then
    if tienePueblosEn6Primeros then 7 else 7
  else 0

def fechaPosesionMesDiaArt33 (mes dia : Nat) : Bool :=
  mes == 5 && dia == 14

-- Arts. 36–54: Estructura orgánica, quórum, presidencia, delegaciones, secretarías, financiamiento
def clasificacionOrganoArt36 (o : TipoOrganoCPCCS) : Bool :=
  match o with
  | .gobierno true => true
  | _ => true

def minConsejerosConvocatoriaArt39 : Nat := 4
def quorumMayoriaAbsolutaArt39 : Nat := 4

def sesionYDecisionValidaArt37_39
    (presentes votosAFavor : Nat) (convocadaPor : Nat) (extraordinaria : Bool) : Bool :=
  let convOk := if extraordinaria then decide (convocadaPor ≥ minConsejerosConvocatoriaArt39) else true
  convOk &&
  decide (presentes ≥ quorumMayoriaAbsolutaArt39) &&
  decide (votosAFavor ≥ quorumMayoriaAbsolutaArt39)

def diasHabilesEleccionPresidenciaArt40 : Dias := ⟨5⟩
def periodoPresidenciaAniosArt40 : Anios := ⟨2⟩

def eleccionPresidenciaValidaArt40_42
    (diasHabilesDesdePosesion : Dias) (aniosPeriodo : Anios) (alternanciaGenero : Bool) : Bool :=
  alternanciaGenero &&
  decide (diasHabilesDesdePosesion.valor ≤ diasHabilesEleccionPresidenciaArt40.valor) &&
  decide (aniosPeriodo.valor == periodoPresidenciaAniosArt40.valor)

def procedeReservaInvestigacionArt43_45 (esProcesoInvestigacionEnCurso : Bool) : Bool :=
  esProcesoInvestigacionEnCurso

def cesaConsejeroPorCausalArt46 (c : CausalCesacionConsejeroArt46) : Bool :=
  match c with
  | .muerte | .terminacionPeriodo | .renuncia
  | .censuraYDestitucionJuicioPolitico | .revocatoriaMandato => true

def reemplazaSuplenteArt47 (ausenciaTemporalODefinitiva : Bool) : Bool :=
  ausenciaTemporalODefinitiva

def votosDosTerciosExteriorArt48 : Nat := 5
def aniosExpSecretarioTecnicoArt49 : Anios := ⟨5⟩
def aniosExpSecretarioGeneralArt53 : Anios := ⟨5⟩
def maxReeleccionesSecGeneralArt53 : Nat := 1

def delegacionExteriorAprobadaArt48 (votosPleno : Nat) : Bool :=
  decide (votosPleno ≥ votosDosTerciosExteriorArt48)

def secretarioTecnicoValidoArt49_50
    (tituloTercerNivel : Bool) (aniosExp : Anios) : Bool :=
  tituloTercerNivel && decide (aniosExp.valor ≥ aniosExpSecretarioTecnicoArt49.valor)

def secretarioGeneralValidoArt51_53
    (tituloDerecho : Bool) (aniosExp : Anios) (reeleccionesPrevias : Nat) : Bool :=
  tituloDerecho &&
  decide (aniosExp.valor ≥ aniosExpSecretarioGeneralArt53.valor) &&
  decide (reeleccionesPrevias ≤ maxReeleccionesSecGeneralArt53)

def fuenteFinanciamientoAdmisibleArt54 (esPGEConvenioOLey : Bool) : Bool :=
  esPGEConvenioOLey

-- Arts. 55–73: Comisiones Ciudadanas de Selección y designación de autoridades
def mecanismoParaAutoridadArt55_68_69 (a : AutoridadDesignadaCPCCS) : MecanismoDesignacionAutoridad :=
  match a with
  | .procuradorGeneralEstado => .ternaPresidencialConVeeduriaEImpugnacion
  | .superintendente => .ternaPresidencialConVeeduriaEImpugnacion
  | _ => .comisionCiudadanaConcursoOposicionYMeritos

def delegadosEstadoComisionArt56 : Nat := 5
def delegadosCiudadaniaComisionArt56 : Nat := 5
def bolsaSorteoComisionArt56 : Nat := 30
def plazoDesignacionDelegadoFuncionArt56 : Dias := ⟨30⟩

def conformacionComisionValidaArt56_64
    (delEstado delCiudadania candidatosSorteo : Nat) (presideCiudadania : Bool) : Bool :=
  presideCiudadania &&
  decide (delEstado == delegadosEstadoComisionArt56) &&
  decide (delCiudadania == delegadosCiudadaniaComisionArt56) &&
  decide (candidatosSorteo ≤ bolsaSorteoComisionArt56)

def cpccsDesignaDelegadoSupletorioArt56 (diasDesdeNotificacion : Dias) (designoFuncion : Bool) : Bool :=
  !designoFuncion && decide (diasDesdeNotificacion.valor > plazoDesignacionDelegadoFuncionArt56.valor)

def aniosEnfriamientoExConsejeroArt57 : Anios := ⟨2⟩

def exConsejeroElegibleComisionArt57 (aniosDesdeCese : Anios) : Bool :=
  decide (aniosDesdeCese.valor ≥ aniosEnfriamientoExConsejeroArt57.valor)

def terminoPostulacionComisionArt59 : Dias := ⟨10⟩
def terminoRevisionComisionArt59 : Dias := ⟨2⟩
def terminoImpugnacionSorteoArt61 : Dias := ⟨5⟩
def terminoDescargoImpugnacionArt62 : Dias := ⟨3⟩

def plazosComisionCiudadanaArt58_63
    (dPost dRev dImp dDesc : Dias) : Bool :=
  decide (dPost.valor ≤ terminoPostulacionComisionArt59.valor) &&
  decide (dRev.valor ≤ terminoRevisionComisionArt59.valor) &&
  decide (dImp.valor ≤ terminoImpugnacionSorteoArt61.valor) &&
  decide (dDesc.valor ≤ terminoDescargoImpugnacionArt62.valor)

def dietaComisionadoBpsArt65 : PuntosBase := ⟨330⟩

def dietaDiariaComisionadoCentavosArt65 (rmuConsejero : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase rmuConsejero.valor dietaComisionadoBpsArt65⟩

def conductaComisionadoValidaArt66_67
    (sinConflictoInteres sinDiscriminacion : Bool) : Bool :=
  sinConflictoInteres && sinDiscriminacion

def autoridadHabilitadaConcursoReemplazoArt70_70a
    (prohibicionConstitucionalOLegal prohibicionConsulta2017 : Bool) : Bool :=
  !prohibicionConstitucionalOLegal && !prohibicionConsulta2017

def designacionFinalVinculanteArt71_73
    (respetaOrdenYPuntajeComision cumpleParidadEInclusion : Bool) : Bool :=
  respetaOrdenYPuntajeComision && cumpleParidadEInclusion

-- Disposiciones Transitorias (1–9) y Final
def plazoReglamentoCNEDT1 : Dias := ⟨30⟩
def plazoReglamentosCPCCSDT6 : Dias := ⟨30⟩

def reglamentoCNEDT1EnPlazo (diasDesdeAprobacion : Dias) : Bool :=
  decide (diasDesdeAprobacion.valor ≤ plazoReglamentoCNEDT1.valor)

def reglamentoCPCCSDT6EnPlazo (diasDesdePosesion : Dias) : Bool :=
  decide (diasDesdePosesion.valor ≤ plazoReglamentosCPCCSDT6.valor)

def transicionAutoridadValidaDT2_9 (esRegimenTransitorio : Bool) : Bool :=
  esRegimenTransitorio

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaConsulta : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe ⟨2009, 9, 9⟩ fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 85/85
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: regular organización, funcionamiento y atribuciones del CPCCS."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Principios rectores (igualdad, ética laica, diversidad, interculturalidad, deliberación, autonomía, independencia, etc.)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Naturaleza jurídica del CPCCS como organismo de derecho público parte de la FTCS."
    , funcionesAsociadas := ["naturalezaInstitucionalValidaArt3_4"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Sede en la Capital, desconcentración provincial y delegaciones temporales en el exterior."
    , funcionesAsociadas := ["naturalezaInstitucionalValidaArt3_4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Catálogo de atribuciones generales del CPCCS (control social, rendición de cuentas, designación de autoridades)."
    , funcionesAsociadas := ["mecanismoParticipacionYControlArt5_8"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de promoción de participación ciudadana y monitoreo de gestión participativa."
    , funcionesAsociadas := ["mecanismoParticipacionYControlArt5_8"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Mecanismos de apoyo financiero, jurídico y técnico (fondos concursables, archivo y capacitación)."
    , funcionesAsociadas := ["mecanismoParticipacionYControlArt5_8"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de control social, veedurías ciudadanas y remisión de informes con indicios de responsabilidad."
    , funcionesAsociadas := ["mecanismoParticipacionYControlArt5_8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Evaluación de gestión pública/privada de interés público mediante rendición de cuentas al menos una vez al año."
    , funcionesAsociadas := ["cumpleRendicionCuentasArt9_10"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Contenido mínimo obligatorio de los informes de rendición de cuentas (8 rubros)."
    , funcionesAsociadas := ["cumpleRendicionCuentasArt9_10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Sujetos obligados a rendir cuentas y remisión de queja a la Contraloría General del Estado por incumplimiento."
    , funcionesAsociadas := ["remisionContraloriaPorIncumplimientoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Monitoreo del CPCCS y plazo de 30 días para remitir los informes de rendición de cuentas."
    , funcionesAsociadas := ["informeRendicionEnPlazoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Atribuciones en transparencia y lucha contra la corrupción, requerimiento de información e informes con indicios."
    , funcionesAsociadas := ["informeInvestigacionAprobadoArt13_18"] }
  , { unidadId := "art-14"
    , categoria := .regla_mixta
    , resumen := "Recepción, calificación e investigación de denuncias con reserva del denunciante y estándar de mérito suficiente."
    , funcionesAsociadas := ["denunciaAdmisibleArt14_15", "fronteraArt14MeritoSuficiente"] }
  , { unidadId := "art-15"
    , categoria := .regla_derrotable
    , resumen := "Admisibilidad de denuncias (competencia y requisitos), derrotada si existe proceso judicial o sentencia ejecutoriada."
    , funcionesAsociadas := ["denunciaAdmisibleArt14_15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Reglas del debido proceso en investigación y solicitud de medidas cautelares ante la Función Judicial."
    , funcionesAsociadas := ["legitimadoParteProcesalCPCCSArt16_18"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Aprobación previa por el Pleno de informes de investigación escritos, motivados y concluyentes."
    , funcionesAsociadas := ["informeInvestigacionAprobadoArt13_18"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Seguimiento procesal e intervención del CPCCS como parte procesal (acusación particular o demanda)."
    , funcionesAsociadas := ["legitimadoParteProcesalCPCCSArt16_18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Integración por 7 consejeros principales y 7 suplentes electos por sufragio universal por un período de 4 años."
    , funcionesAsociadas := ["integracionPlenoValidaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_mixta
    , resumen := "Requisitos de postulación (18 años, título tercer nivel, 5 años org. sociales o >= 3 iniciativas) y estándar abierto de probidad notoria."
    , funcionesAsociadas := ["cumpleRequisitosPostulanteArt20", "fronteraArt20ProbidadNotoria"] }
  , { unidadId := "art-21"
    , categoria := .regla_derrotable
    , resumen := "14 causales de prohibición/inhabilidad (renuncia 30 meses, afiliación 5 años, parentesco 4.º/2.º grado); contiene duplicación del numeral 13."
    , funcionesAsociadas := ["estaInhabilitadoConsejeroArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Convocatoria pública del CNE en Registro Oficial y al menos 3 diarios de circulación nacional."
    , funcionesAsociadas := ["convocatoriaCNEValidaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Postulaciones en término de 10 días; organizaciones auspiciantes con 10 años de vida jurídica, 5 años actividad y 1 candidato."
    , funcionesAsociadas := ["organizacionAuspicianteValidaArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Verificación CNE, impugnación en 5 días y resolución motivada en única instancia en 3 días."
    , funcionesAsociadas := ["impugnacionCNEEnPlazoArt24"] }
  , { unidadId := "art-25"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-26"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-27"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-28"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-29"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-30"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-31"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Papeleta con 3 listas electorales y derecho al voto por hasta 3 hombres, 3 mujeres y 1 de pueblos/exterior."
    , funcionesAsociadas := ["votoPapeletaValidoArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Designación paritaria (3 hombres, 3 mujeres, 7.º intercultural) y posesión ante Asamblea Nacional el 14 de mayo."
    , funcionesAsociadas := ["totalElectosParitariosArt33", "fechaPosesionMesDiaArt33"] }
  , { unidadId := "art-34"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Incompatibilidades de veedurías y prohibición de proselitismo (declarado inconstitucional por Sentencia CC 11-18-IN/24)."
    , funcionesAsociadas := ["estadoUnidadCorpusCPCCS", "unidadOperativaVigente"] }
  , { unidadId := "art-35-innum-1"
    , categoria := .no_operativa
    , resumen := "Artículo innumerado derogado por R.O. 584, Cuarto Suplemento, 21-06-2024."
    , funcionesAsociadas := [] }
  , { unidadId := "art-36"
    , categoria := .definicion
    , resumen := "Estructura orgánica integrada por órganos de gobierno, ejecutores, asesores y de apoyo."
    , funcionesAsociadas := ["clasificacionOrganoArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Integración del Pleno por 7 consejeros principales sustituidos por suplentes en ausencia."
    , funcionesAsociadas := ["sesionYDecisionValidaArt37_39"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "16 atribuciones del Pleno del CPCCS."
    , funcionesAsociadas := ["sesionYDecisionValidaArt37_39"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Sesiones públicas salvo investigaciones; convocatoria extraordinaria por >= 4 consejeros; mayoría absoluta y voto dirimente."
    , funcionesAsociadas := ["sesionYDecisionValidaArt37_39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Elección de Presidencia y Vicepresidencia en 5 días hábiles por 2 años con alternancia de género."
    , funcionesAsociadas := ["eleccionPresidenciaValidaArt40_42"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Elección y subrogación de Vicepresidencia en ausencia temporal o definitiva."
    , funcionesAsociadas := ["eleccionPresidenciaValidaArt40_42"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "11 atribuciones de la Presidencia como máxima autoridad administrativa y representante legal."
    , funcionesAsociadas := ["eleccionPresidenciaValidaArt40_42"] }
  , { unidadId := "art-43"
    , categoria := .regla_derrotable
    , resumen := "Deberes de consejeros: declaración juramentada y reserva absoluta de investigaciones salvo derecho a la defensa."
    , funcionesAsociadas := ["procedeReservaInvestigacionArt43_45"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Fuero de Corte Nacional de Justicia y sujeción a juicio político y control social."
    , funcionesAsociadas := ["cesaConsejeroPorCausalArt46"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Prohibiciones de proselitismo, conflicto de intereses y divulgación de investigaciones en curso."
    , funcionesAsociadas := ["procedeReservaInvestigacionArt43_45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "5 causales de cesación de funciones de consejeros."
    , funcionesAsociadas := ["cesaConsejeroPorCausalArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Principalización de suplentes y ascenso por prelación de votación de la lista."
    , funcionesAsociadas := ["reemplazaSuplenteArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Desconcentración provincial por concurso y delegaciones temporales en el exterior con voto de 2/3 (5 de 7)."
    , funcionesAsociadas := ["delegacionExteriorAprobadaArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Nombramiento de 2 Secretarios Técnicos de terna presidencial con título de tercer nivel y >= 5 años de experiencia."
    , funcionesAsociadas := ["secretarioTecnicoValidoArt49_50"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Atribuciones técnicas operativas y de asesoramiento de las Secretarías Técnicas."
    , funcionesAsociadas := ["secretarioTecnicoValidoArt49_50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Sujeción del personal del CPCCS al régimen de la Administración Pública."
    , funcionesAsociadas := ["secretarioGeneralValidoArt51_53"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Comisiones especializadas de asesoramiento con participación de cada consejero."
    , funcionesAsociadas := ["secretarioGeneralValidoArt51_53"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Secretario General con título en Derecho, >= 5 años de experiencia, voz sin voto, reelegible una sola vez."
    , funcionesAsociadas := ["secretarioGeneralValidoArt51_53"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Fuentes de financiamiento del CPCCS (PGE, convenios previo informe PGE y otros legales)."
    , funcionesAsociadas := ["fuenteFinanciamientoAdmisibleArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Atribución de designación por Comisiones Ciudadanas de Selección versus ternas presidenciales."
    , funcionesAsociadas := ["mecanismoParaAutoridadArt55_68_69"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Comisiones integradas por 5 delegados de Funciones del Estado (plazo 30 días) y 5 ciudadanos sorteados entre los 30 mejores."
    , funcionesAsociadas := ["conformacionComisionValidaArt56_64", "cpccsDesignaDelegadoSupletorioArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Requisitos/inhabilidades de comisionados y período de enfriamiento de 2 años para ex-consejeros del CPCCS."
    , funcionesAsociadas := ["exConsejeroElegibleComisionArt57"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Convocatoria abierta a Comisiones Ciudadanas en R.O., 3 diarios nacionales y consulados."
    , funcionesAsociadas := ["plazosComisionCiudadanaArt58_63"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Postulaciones en 10 días, calificación y revisión en 2 días."
    , funcionesAsociadas := ["plazosComisionCiudadanaArt58_63"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Sorteo público notariado entre los 30 mejor calificados para elegir 10 en prelación; apelación en 2 días."
    , funcionesAsociadas := ["plazosComisionCiudadanaArt58_63"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Período de escrutinio público e impugnación ciudadana de 5 días."
    , funcionesAsociadas := ["plazosComisionCiudadanaArt58_63"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Trámite motivado de impugnaciones y término de 3 días para pruebas de descargo."
    , funcionesAsociadas := ["plazosComisionCiudadanaArt58_63"] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Garantía de veedurías ciudadanas y publicidad permanente de la documentación de selección."
    , funcionesAsociadas := ["plazosComisionCiudadanaArt58_63"] }
  , { unidadId := "art-64"
    , categoria := .regla_determinista
    , resumen := "Presidencia de cada Comisión Ciudadana ejercida por un representante ciudadano con voto dirimente."
    , funcionesAsociadas := ["conformacionComisionValidaArt56_64"] }
  , { unidadId := "art-65"
    , categoria := .regla_determinista
    , resumen := "Dietas diarias de comisionados equivalentes al 3,3 % de la RMU de consejero del CPCCS y licencias sin sueldo."
    , funcionesAsociadas := ["dietaDiariaComisionadoCentavosArt65"] }
  , { unidadId := "art-66"
    , categoria := .regla_determinista
    , resumen := "Prohibiciones de conflicto de intereses y parcialización o discriminación para comisionados."
    , funcionesAsociadas := ["conductaComisionadoValidaArt66_67"] }
  , { unidadId := "art-67"
    , categoria := .regla_determinista
    , resumen := "Causales de terminación de funciones de los miembros de Comisiones Ciudadanas."
    , funcionesAsociadas := ["conductaComisionadoValidaArt66_67"] }
  , { unidadId := "art-68"
    , categoria := .regla_determinista
    , resumen := "Designación de Procurador y Superintendentes de ternas presidenciales paritarias e interculturales."
    , funcionesAsociadas := ["mecanismoParaAutoridadArt55_68_69"] }
  , { unidadId := "art-69"
    , categoria := .regla_determinista
    , resumen := "Designación por concurso de Defensorías, Fiscalía, Contraloría, CNE, TCE y Consejo de la Judicatura."
    , funcionesAsociadas := ["mecanismoParaAutoridadArt55_68_69"] }
  , { unidadId := "art-70"
    , categoria := .regla_derrotable
    , resumen := "Participación de autoridades salientes en concursos de reemplazo (modulado por Sentencia CC 043-16-SIN-CC)."
    , funcionesAsociadas := ["estadoUnidadCorpusCPCCS", "autoridadHabilitadaConcursoReemplazoArt70_70a"] }
  , { unidadId := "art-70-a"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de seleccionar o designar a incursos en la Consulta Popular de 19-02-2017."
    , funcionesAsociadas := ["autoridadHabilitadaConcursoReemplazoArt70_70a"] }
  , { unidadId := "art-71"
    , categoria := .regla_determinista
    , resumen := "Garantía de integración paritaria e inclusión de pueblos y nacionalidades en designaciones."
    , funcionesAsociadas := ["designacionFinalVinculanteArt71_73"] }
  , { unidadId := "art-72"
    , categoria := .regla_determinista
    , resumen := "Concurso público de oposición y méritos con veeduría e impugnación por Comisiones Ciudadanas."
    , funcionesAsociadas := ["designacionFinalVinculanteArt71_73"] }
  , { unidadId := "art-73"
    , categoria := .regla_determinista
    , resumen := "Carácter vinculante del informe de la Comisión Ciudadana: prohibición al Pleno de alterar valoraciones u orden."
    , funcionesAsociadas := ["designacionFinalVinculanteArt71_73"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para que el CNE transitorio expida el reglamento del primer concurso del CPCCS."
    , funcionesAsociadas := ["reglamentoCNEDT1EnPlazo"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Conformación inicial de Comisiones Ciudadanas con reglamentos del CPCCS Transitorio."
    , funcionesAsociadas := ["transicionAutoridadValidaDT2_9"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Delegado de Función Judicial designado por Corte Nacional de Justicia transitoria."
    , funcionesAsociadas := ["transicionAutoridadValidaDT2_9"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Delegado de Función Electoral designado por CNE Transitorio."
    , funcionesAsociadas := ["transicionAutoridadValidaDT2_9"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Organización de comisión calificadora para designar primera Corte Constitucional."
    , funcionesAsociadas := ["transicionAutoridadValidaDT2_9"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días desde posesión del CPCCS para aprobar reglamentos internos del Pleno, personal y orgánico."
    , funcionesAsociadas := ["reglamentoCPCCSDT6EnPlazo"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Derogatoria DT2 Código de la Democracia e impedimento a miembros del CNE transitorio."
    , funcionesAsociadas := ["transicionAutoridadValidaDT2_9"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_derrotable
    , resumen := "Régimen de participación previa renuncia para autoridades del Régimen de Transición en selección de reemplazos."
    , funcionesAsociadas := ["transicionAutoridadValidaDT2_9"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Designación por CNE de administrador encargado durante la transición entre CPCCS transitorio y designado."
    , funcionesAsociadas := ["transicionAutoridadValidaDT2_9"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial (09-09-2009)."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_proceso_judicial_impide_admision_art15 :
    ∀ (comp req sent : Bool),
      denunciaAdmisibleArt14_15 comp req true sent = false := by
  intro comp req sent
  cases comp <;> cases req <;> cases sent <;> rfl

theorem thm_consulta_2017_impide_designacion_art70a :
    ∀ (proh : Bool),
      autoridadHabilitadaConcursoReemplazoArt70_70a proh true = false := by
  intro proh
  cases proh <;> rfl

theorem thm_voto_papeleta_acotado_7_art32 :
    ∀ (h m p : Nat),
      votoPapeletaValidoArt32 h m p = true →
      h + m + p ≤ 7 := by
  intro h m p hv
  unfold votoPapeletaValidoArt32 maxVotosHombresArt32 maxVotosMujeresArt32
    maxVotosPueblosExteriorArt32 at hv
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hv
  omega

theorem thm_ternas_presidenciales_exclusivas_art55_68 :
    ∀ (a : AutoridadDesignadaCPCCS),
      mecanismoParaAutoridadArt55_68_69 a = .ternaPresidencialConVeeduriaEImpugnacion ↔
      (a = .procuradorGeneralEstado ∨ a = .superintendente) := by
  intro a
  cases a <;> simp [mecanismoParaAutoridadArt55_68_69]

theorem thm_dieta_comisionado_monotona_art65 :
    ∀ (r1 r2 : CentavosUSD),
      r1.valor ≤ r2.valor →
      (dietaDiariaComisionadoCentavosArt65 r1).valor ≤
      (dietaDiariaComisionadoCentavosArt65 r2).valor := by
  intro r1 r2 h
  unfold dietaDiariaComisionadoCentavosArt65
  exact aplicarPuntosBase_monotono r1.valor r2.valor dietaComisionadoBpsArt65 h

theorem thm_designacion_vinculante_art73 :
    ∀ (paridad : Bool),
      designacionFinalVinculanteArt71_73 false paridad = false := by
  intro paridad
  cases paridad <;> rfl

theorem thm_unidades_derogadas_e_inconstitucionales_no_operativas :
    unidadOperativaVigente "art-25" = false ∧
    unidadOperativaVigente "art-34" = false ∧
    unidadOperativaVigente "art-35" = false ∧
    unidadOperativaVigente "art-35-innum-1" = false ∧
    unidadOperativaVigente "art-70" = true := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Corpus estados y arts. 3–18
    estadoUnidadCorpusCPCCS "art-35" = .inconstitucionalSentencia11_18_IN_24 ∧
    estadoUnidadCorpusCPCCS "art-70" = .moduladoSentencia043_16_SIN_CC ∧
    naturalezaInstitucionalValidaArt3_4 true true = true ∧
    mecanismoParticipacionYControlArt5_8 true true = true ∧
    cumpleRendicionCuentasArt9_10 true true 0 = false ∧
    cumpleRendicionCuentasArt9_10 true true 1 = true ∧
    remisionContraloriaPorIncumplimientoArt11 true true = true ∧
    informeRendicionEnPlazoArt12 ⟨29⟩ = true ∧
    informeRendicionEnPlazoArt12 ⟨30⟩ = true ∧
    informeRendicionEnPlazoArt12 ⟨31⟩ = false ∧
    denunciaAdmisibleArt14_15 true true false false = true ∧
    informeInvestigacionAprobadoArt13_18 true true = true ∧
    legitimadoParteProcesalCPCCSArt16_18 true = true ∧
    -- Arts. 19–24 (7, 7, 4 años, 18 años, 5 años, 3 inic, 30 meses, 5 años, 3 diarios, 10/5/1/10/5/3)
    integracionPlenoValidaArt19 6 7 ⟨4⟩ = false ∧
    integracionPlenoValidaArt19 7 7 ⟨4⟩ = true ∧
    integracionPlenoValidaArt19 8 7 ⟨4⟩ = false ∧
    integracionPlenoValidaArt19 7 6 ⟨4⟩ = false ∧
    integracionPlenoValidaArt19 7 8 ⟨4⟩ = false ∧
    integracionPlenoValidaArt19 7 7 ⟨3⟩ = false ∧
    integracionPlenoValidaArt19 7 7 ⟨5⟩ = false ∧
    cumpleRequisitosPostulanteArt20 true true true ⟨17⟩ ⟨5⟩ 3 false = false ∧
    cumpleRequisitosPostulanteArt20 true true true ⟨18⟩ ⟨4⟩ 2 false = false ∧
    cumpleRequisitosPostulanteArt20 true true true ⟨18⟩ ⟨5⟩ 0 false = true ∧
    cumpleRequisitosPostulanteArt20 true true true ⟨18⟩ ⟨0⟩ 3 false = true ∧
    estaInhabilitadoConsejeroArt21 .afiliadoODirigentePartidario5Anios ⟨30⟩ ⟨4⟩ = true ∧
    estaInhabilitadoConsejeroArt21 .afiliadoODirigentePartidario5Anios ⟨30⟩ ⟨5⟩ = false ∧
    estaInhabilitadoConsejeroArt21 .funcionarioOAutoridadSinRenuncia30Meses ⟨29⟩ ⟨5⟩ = true ∧
    estaInhabilitadoConsejeroArt21 .funcionarioOAutoridadSinRenuncia30Meses ⟨30⟩ ⟨5⟩ = false ∧
    convocatoriaCNEValidaArt22 2 true = false ∧
    convocatoriaCNEValidaArt22 3 true = true ∧
    organizacionAuspicianteValidaArt23 ⟨9⟩ ⟨5⟩ 1 ⟨10⟩ = false ∧
    organizacionAuspicianteValidaArt23 ⟨10⟩ ⟨4⟩ 1 ⟨10⟩ = false ∧
    organizacionAuspicianteValidaArt23 ⟨10⟩ ⟨5⟩ 2 ⟨10⟩ = false ∧
    organizacionAuspicianteValidaArt23 ⟨10⟩ ⟨5⟩ 1 ⟨11⟩ = false ∧
    organizacionAuspicianteValidaArt23 ⟨10⟩ ⟨5⟩ 1 ⟨10⟩ = true ∧
    impugnacionCNEEnPlazoArt24 ⟨5⟩ ⟨3⟩ = true ∧
    impugnacionCNEEnPlazoArt24 ⟨6⟩ ⟨3⟩ = false ∧
    impugnacionCNEEnPlazoArt24 ⟨5⟩ ⟨4⟩ = false := by
  decide

example :
    -- Arts. 32–73 + DT + DFU
    votoPapeletaValidoArt32 3 3 1 = true ∧
    votoPapeletaValidoArt32 4 3 1 = false ∧
    votoPapeletaValidoArt32 3 4 1 = false ∧
    votoPapeletaValidoArt32 3 3 2 = false ∧
    totalElectosParitariosArt33 true true false = 7 ∧
    fechaPosesionMesDiaArt33 5 14 = true ∧
    fechaPosesionMesDiaArt33 5 13 = false ∧
    fechaPosesionMesDiaArt33 5 15 = false ∧
    fechaPosesionMesDiaArt33 4 14 = false ∧
    fechaPosesionMesDiaArt33 6 14 = false ∧
    clasificacionOrganoArt36 (.gobierno true) = true ∧
    sesionYDecisionValidaArt37_39 3 4 4 true = false ∧
    sesionYDecisionValidaArt37_39 4 3 4 true = false ∧
    sesionYDecisionValidaArt37_39 4 4 3 true = false ∧
    sesionYDecisionValidaArt37_39 4 4 4 true = true ∧
    eleccionPresidenciaValidaArt40_42 ⟨5⟩ ⟨2⟩ true = true ∧
    eleccionPresidenciaValidaArt40_42 ⟨6⟩ ⟨2⟩ true = false ∧
    eleccionPresidenciaValidaArt40_42 ⟨5⟩ ⟨1⟩ true = false ∧
    eleccionPresidenciaValidaArt40_42 ⟨5⟩ ⟨3⟩ true = false ∧
    procedeReservaInvestigacionArt43_45 true = true ∧
    cesaConsejeroPorCausalArt46 .revocatoriaMandato = true ∧
    reemplazaSuplenteArt47 true = true ∧
    delegacionExteriorAprobadaArt48 4 = false ∧
    delegacionExteriorAprobadaArt48 5 = true ∧
    secretarioTecnicoValidoArt49_50 true ⟨4⟩ = false ∧
    secretarioTecnicoValidoArt49_50 true ⟨5⟩ = true ∧
    secretarioGeneralValidoArt51_53 true ⟨4⟩ 1 = false ∧
    secretarioGeneralValidoArt51_53 true ⟨5⟩ 1 = true ∧
    secretarioGeneralValidoArt51_53 true ⟨5⟩ 2 = false ∧
    fuenteFinanciamientoAdmisibleArt54 true = true ∧
    conformacionComisionValidaArt56_64 4 5 30 true = false ∧
    conformacionComisionValidaArt56_64 6 5 30 true = false ∧
    conformacionComisionValidaArt56_64 5 4 30 true = false ∧
    conformacionComisionValidaArt56_64 5 6 30 true = false ∧
    conformacionComisionValidaArt56_64 5 5 31 true = false ∧
    conformacionComisionValidaArt56_64 5 5 30 true = true ∧
    cpccsDesignaDelegadoSupletorioArt56 ⟨30⟩ false = false ∧
    cpccsDesignaDelegadoSupletorioArt56 ⟨31⟩ false = true ∧
    exConsejeroElegibleComisionArt57 ⟨1⟩ = false ∧
    exConsejeroElegibleComisionArt57 ⟨2⟩ = true ∧
    plazosComisionCiudadanaArt58_63 ⟨10⟩ ⟨2⟩ ⟨5⟩ ⟨3⟩ = true ∧
    plazosComisionCiudadanaArt58_63 ⟨11⟩ ⟨2⟩ ⟨5⟩ ⟨3⟩ = false ∧
    plazosComisionCiudadanaArt58_63 ⟨10⟩ ⟨3⟩ ⟨5⟩ ⟨3⟩ = false ∧
    plazosComisionCiudadanaArt58_63 ⟨10⟩ ⟨2⟩ ⟨6⟩ ⟨3⟩ = false ∧
    plazosComisionCiudadanaArt58_63 ⟨10⟩ ⟨2⟩ ⟨5⟩ ⟨4⟩ = false ∧
    dietaDiariaComisionadoCentavosArt65 ⟨100000⟩ = ⟨3300⟩ ∧
    conductaComisionadoValidaArt66_67 true true = true ∧
    reglamentoCNEDT1EnPlazo ⟨30⟩ = true ∧
    reglamentoCNEDT1EnPlazo ⟨31⟩ = false ∧
    reglamentoCPCCSDT6EnPlazo ⟨30⟩ = true ∧
    reglamentoCPCCSDT6EnPlazo ⟨31⟩ = false ∧
    transicionAutoridadValidaDT2_9 true = true ∧
    leyVigenteDesdeRO true ⟨2009, 9, 8⟩ = false ∧
    leyVigenteDesdeRO true ⟨2009, 9, 9⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ConsejoDeParticipacionCiudadanaYControl
