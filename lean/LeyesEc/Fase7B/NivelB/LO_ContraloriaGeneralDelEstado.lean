import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_ContraloriaGeneralDelEstado

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos,
sin evaluación nativa externa) de la **Ley Orgánica de la Contraloría General del Estado**
(R.O. 595, Suplemento, 12-06-2002; consolidado vigente al 2026-12-11; 117/117 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 117 unidades oficiales:
  - Ámbito y recursos públicos (Arts. 1–4, incl. reforma 2025 a entidades financieras privadas
    supervisadas por Superintendencia de Bancos y modulación CC `003-09-SIN-CC` al Art. 3).
  - Sistema de Control Interno y Auditoría Interna (Arts. 5–17: plan anual hasta 30 de septiembre,
    remisión de informes UAI en 8 días, independencia y incompatibilidades).
  - Control Externo y Auditoría Gubernamental (Arts. 18–28: modalidades clásicas y reformas 2024
    de auditoría forense preventiva/detectiva e informática, prohibición de 5 años / parentesco
    4.º consanguinidad / 2.º afinidad, plazos fatales de 180 días y 30 días en Art. 26 con
    precedente CNJ Res. 010-2021).
  - Organización de la CGE (Arts. 29–37: 39 atribuciones del Art. 31 incl. baja de títulos ≤ USD 40
    y declaración patrimonial cada 2 años; incompatibilidades del Contralor e inhabilidades Art. 34;
    delegación sin subdelegación en Art. 36).
  - Determinación de Responsabilidades (Arts. 38–68: presunción de legitimidad, obediencia debida
    con objeción e insistencia escritas, prelación de pago indebido y solidaridad, causales del
    Art. 45 con anomalía de doble numeral 14, sanciones de 1 a 20 SBU / destitución, multas de
    USD 10 a USD 500 a terceros, caducidad perentoria de 60 días en Art. 48 según CNJ Res. 013-2024,
    glosas 60d, reintegro 90d/reconsideración 30d, caducidad fatal de 180 días en Art. 56 según
    CNJ Res. 012-2021, coactiva exclusiva y retención automática a contratistas Art. 57.1, revisión
    60d/30d/60d e IRP).
  - Contencioso Administrativo, Caducidad y Prescripción (Arts. 69–75: 7 años, 1 año, 3 años,
    10 años, interrupción coactiva > 5 años).
  - Deberes, eliminación segura en 30 días (Art. 76 innum. 1, reforma 2026), intereses Art. 84,
    denegación tácita Art. 85, acceso y multas hasta 100 SMV / entrega en 10 días Art. 88,
    notificaciones y prensa +8 días Art. 90, delegaciones/contratación Arts. 96–97, reserva
    internacional Art. 98, derogatorias/reformas Arts. 99–100 y disposiciones transitorias/finales.
-/

namespace LeyesEc.Fase7B.NivelB.LO_ContraloriaGeneralDelEstado

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (117/117 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-la-contraloria-general-del-estado"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 117
  , fechaVigenciaDesde := 20020612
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
  , "art-18-1"
  , "art-19"
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-23-1"
  , "art-23-2"
  , "art-23-3"
  , "art-24"
  , "art-25"
  , "art-26"
  , "art-27"
  , "art-28"
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-32-innum-1"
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
  , "art-57-1"
  , "art-58"
  , "art-59"
  , "art-60"
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-65"
  , "art-66"
  , "art-66-1"
  , "art-67"
  , "art-68"
  , "art-69"
  , "art-70"
  , "art-71"
  , "art-72"
  , "art-73"
  , "art-74"
  , "art-75"
  , "art-76"
  , "art-76-innum-1"
  , "art-77"
  , "art-78"
  , "art-79"
  , "art-80"
  , "art-81"
  , "art-82"
  , "art-83"
  , "art-84"
  , "art-85"
  , "art-86"
  , "art-87"
  , "art-88"
  , "art-89"
  , "art-90"
  , "art-91"
  , "art-92"
  , "art-93"
  , "art-94"
  , "art-95"
  , "art-96"
  , "art-97"
  , "art-98"
  , "art-99"
  , "art-100"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-final-primera"
  , "disposicion-final-segunda"
  , "disposicion-general-2006-44--unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico de la Contraloría General del Estado
-- ============================================================================

/-- Salarios Mínimos Vitales (unidad histórica mantenida en el Art. 88 inc. 3). -/
structure SMV where
  cantidad : Nat
  deriving DecidableEq, Repr, BEq, Ord

inductive TipoEntidadControlada where
  | institucionPublica225
  | empresaPublica315
  | personaPrivadaConRecursosPublicos211
  | entidadFinancieraPrivadaParticipacionEstatal
  | entidadPrivadaSinRecursosPublicos
  deriving DecidableEq, Repr, BEq

structure SupuestoAmbitoArt2 where
  tipoEntidad : TipoEntidadControlada
  administraDirectamentePGE : Bool
  supervisadaSuperBancosCOMF : Bool
  actuacionAccionistaPublico : Bool
  deriving DecidableEq, Repr, BEq

inductive OrigenRecursoArt3 where
  | bienesYFondosEstatales
  | prestamoODonacionAEstado
  | administradoPorEntidadPrivada (transferidoDefinitivamenteConformeLey : Bool)
  deriving DecidableEq, Repr, BEq

inductive ObjetoControlDelegacion where
  | gestionEntidadDelegante
  | empresaPrivadaDelegatariaInterna
  | responsabilidadDeterminableCGE
  deriving DecidableEq, Repr, BEq

inductive EjecutorControlArt6 where
  | controlInternoInstitucional
  | controlExternoCGE
  | otroOrganoControlCompetente
  deriving DecidableEq, Repr, BEq

inductive AreaActividadInstitucionalArt10 where
  | administrativaOApoyo
  | financiera
  | operativa
  | ambiental
  deriving DecidableEq, Repr, BEq

inductive MomentoControlInternoArt12 where
  | previo
  | continuo
  | posterior
  deriving DecidableEq, Repr, BEq

inductive ResponsableControlInternoArt12 where
  | servidoresInstitucion
  | unidadAuditoriaInterna
  deriving DecidableEq, Repr, BEq

inductive TipoEntidadUAIArt14 where
  | gobiernoAutonomoDescentralizado
  | otraInstitucionEstado
  deriving DecidableEq, Repr, BEq

inductive FinanciadorJefeUAIArt14 where
  | contraloriaGeneralEstado
  | propiaInstitucion
  deriving DecidableEq, Repr, BEq

inductive ModalidadAuditoriaExterna where
  | examenEspecial
  | auditoriaFinanciera
  | auditoriaGestion
  | auditoriaAmbiental
  | auditoriaObraPublica
  | auditoriaForensePreventiva
  | auditoriaForenseDetectiva
  | auditoriaInformaticaTI
  deriving DecidableEq, Repr, BEq

inductive TipoInformeAuditoria where
  | informeConComentariosConclusionesRecomendaciones
  | informeProfesionalConOpinionFinanciera
  | informeAmplioSinOpinionProfesional
  deriving DecidableEq, Repr, BEq

inductive GradoParentesco where
  | sinParentesco
  | conyuge
  | consanguinidad (grado : Nat)
  | afinidad (grado : Nat)
  deriving DecidableEq, Repr, BEq

structure SupuestoIncompatibilidadAuditorArt25 where
  aniosDesdeServicioEnEntidad : Anios
  prestoServiciosEnEntidad : Bool
  actuoComoAuditorInterno : Bool
  parentescoConAuditado : GradoParentesco
  conflictoIntereses : Bool
  deriving DecidableEq, Repr, BEq

structure SupuestoAprobacionInformeArt26 where
  diasDesdeOrdenTrabajo : Dias
  diasDesdeSuscripcionDirector : Dias
  aprobadoPorAutoridadCompetente : Bool
  deriving DecidableEq, Repr, BEq

inductive ValidezActoControl where
  | validoEnPlazo
  | caducidadNulidadAbsoluta
  | pendienteAprobacion
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoCGEArt30 where
  | presupuestoGeneralEstado
  | recursosAutogestion
  deriving DecidableEq, Repr, BEq

inductive CargoCGEArt35 where
  | subcontralor
  | secretarioGeneralOParticular
  | coordinador
  | asesor
  | directorNacionalORegional
  | delegadoProvincial
  | servidorCarreraAdministrativa
  deriving DecidableEq, Repr, BEq

structure SupuestoInhabilidadContralorArt34 where
  parentescoPresidencialOVice : GradoParentesco
  sentenciaOLlamamientoDelitoDolosoPenaPrivativa : Bool
  contratistaObraServicioExplotacionEstado : Bool
  miembroFuerzaPublicaActivo : Bool
  interesORepresentacionAreaControlada : Bool
  deriving DecidableEq, Repr, BEq

inductive ModalidadContratacionAuditoriaArt28 where
  | porConvenioInternacionalContratacionDirecta
  | contratadaPorCGE
  | prohibidaSinAutorizacionCGE
  deriving DecidableEq, Repr, BEq

structure SupuestoDelegacionArt36 where
  habilitadoEnReglamento : Bool
  esSubdelegacion : Bool
  actuoAlMargenInstrucciones : Bool
  deriving DecidableEq, Repr, BEq

inductive ResultadoOrdenSuperiorArt41 where
  | responsabilidadSubordinado
  | responsabilidadRecaeEnSuperior
  deriving DecidableEq, Repr, BEq

inductive TipoDeudorPagoIndebidoArt43 where
  | beneficiarioPagoIndebido
  | servidorCulposoSubsidiario
  deriving DecidableEq, Repr, BEq

inductive CausalRespAdminCulposaArt45 where
  | faltaIndicadoresGestion
  | abusoEjercicioCargo
  | violacionLeyONormas
  | exigirORecibirDineroOPremios
  | inobservanciaSubsistemasFinancieros
  | inobservanciaControlInternoOExterno
  | inobservanciaSistemasPlanificacionBienesRRHH
  | compromisosContravencionOInsistenciaIlegal
  | omisionAccionesCorrectivasInmediatas
  | faltaInfoOColaboracionAuditores
  | ilegalDeterminacionORecaudacionIngresos
  | ingresoNoOportunoRecursos
  | cambioNoAutorizadoPlanesOContratos
  | incumplimientoLOTAIP
  | otrasNormasLegalesVigentes
  deriving DecidableEq, Repr, BEq

structure SupuestoSancionAdminArt48 where
  diasDefensaImplicado : Dias
  diasResolucionDesdeFinDefensa : Dias
  imponeDestitucion : Bool
  imponeMulta : Bool
  deriving DecidableEq, Repr, BEq

inductive EjecutorSancionArt48 where
  | autoridadNominadoraEntidad
  | contraloriaDirectamente
  deriving DecidableEq, Repr, BEq

inductive RecaudadorMultaArt51 where
  | entidadMedianteRetencionOCoactiva
  | organismoRentasTituloCredito
  deriving DecidableEq, Repr, BEq

inductive EstadoPlazoResolucionCGE where
  | enPlazo
  | vencidoCaducadoNulo
  | denegacionTacita
  deriving DecidableEq, Repr, BEq

inductive EstadoObligacionContratistaArt57_1 where
  | sinObligacionesPendientes
  | obligacionEnFirme (monto : DolaresUSD)
  | obligacionImpugnadaEnSede
  deriving DecidableEq, Repr, BEq

inductive CausalRevisionArt60 where
  | errorEvidenteHechoODerecho
  | documentosIgnorados
  | documentosFalsosONulosEjecutoriados
  | delitoServidorCGEEnResolucion
  | ningunaCausal
  deriving DecidableEq, Repr, BEq

inductive ObstaculoRevisionArt64 where
  | ninguno
  | enConocimientoOResueltaTDCA
  | enJusticiaOrdinariaCivilOPenal
  | extemporaneaMayor60Dias
  | sinFundamentacionLegalODocumental
  deriving DecidableEq, Repr, BEq

inductive TipoActoCGEArt69 where
  | resolucionResponsabilidadAdminOCivil
  | ordenReintegro
  | informeAuditoriaOExamenEspecial
  | dictamenOInformeLegal
  | actuacionIndiciosPenales
  deriving DecidableEq, Repr, BEq

inductive OrigenInteresArt84 where
  | resolucionConfirmatoriaEjecutoriada
  | delitoContraEstado
  | faltanteCubiertoEnExamen
  | pagoIndebido
  | multaNotificada
  deriving DecidableEq, Repr, BEq

inductive MomentoInicioInteresArt84 where
  | fechaOcasionoPerjuicio
  | fechaRealOPresuntaInfraccion
  | fechaRealOPresuntaFaltante
  | fechaDesembolsoPagoIndebido
  | fechaNotificacionMulta
  deriving DecidableEq, Repr, BEq

inductive MedioNotificacionArt90 where
  | correoElectronicoOCasillero
  | personalOBoleta
  | publicacionPorPrensa
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención para estándares mixtos
-- ============================================================================

def fronteraArt14JustificacionUAI : FormalisationBoundary :=
  { unidadId := "art-14"
  , conceptoIndeterminado :=
      "Creación o supresión de Unidad de Auditoría Interna 'cuando se justifique'"
  , motivoAbstencion :=
      "La evaluación de necesidad organizacional para crear o suprimir una UAI depende de criterio técnico e informe previo discrecional de la CGE."
  , autoridadInterprete := "Contraloría General del Estado"
  }

def fronteraArt46GraduacionSancion : FormalisationBoundary :=
  { unidadId := "art-46"
  , conceptoIndeterminado :=
      "Graduación proporcional entre 1 y 20 RBU/SBU y procedencia de destitución según gravedad, jerarquía, volumen de recursos y reincidencia"
  , motivoAbstencion :=
      "Los 6 criterios cualitativos de dosimetría sancionadora no admiten ponderación aritmética fija en la ley; solo el intervalo 1–20 SBU es determinista."
  , autoridadInterprete := "Contraloría General del Estado y Tribunales Distritales de lo Contencioso Administrativo"
  }

def fronteraArt76_1SeguridadTrazabilidad : FormalisationBoundary :=
  { unidadId := "art-76-innum-1"
  , conceptoIndeterminado :=
      "Estrictas medidas de seguridad institucional, trazabilidad y protocolos técnicos de seguridad física y digital"
  , motivoAbstencion :=
      "Los estándares técnicos específicos de borrado seguro y trazabilidad quedan diferidos a la normativa secundaria de la CGE."
  , autoridadInterprete := "Contraloría General del Estado"
  }

-- ============================================================================
-- 4. Helpers compartidos (cero duplicación de lógica y cero constantes muertas)
-- ============================================================================

def gradoParentescoConsanguinidadLimite : Nat := 4
def gradoParentescoAfinidadLimite : Nat := 2

/-- Verifica parentesco inhabilitante común a Arts. 25, 31 num. 9 y 34 lit. a):
    cónyuge, hasta 4.º grado de consanguinidad o hasta 2.º grado de afinidad. -/
def esParienteInhabilitante4Cons2Afin (g : GradoParentesco) : Bool :=
  match g with
  | .sinParentesco => false
  | .conyuge => true
  | .consanguinidad n => decide (1 ≤ n && n ≤ gradoParentescoConsanguinidadLimite)
  | .afinidad n => decide (1 ≤ n && n ≤ gradoParentescoAfinidadLimite)

def dentroDePlazoDias (transcurridos limite : Dias) : Bool :=
  decide (transcurridos.valor ≤ limite.valor)

def enRangoInclusivo (x minimo maximo : Nat) : Bool :=
  decide (minimo ≤ x && x ≤ maximo)

-- ============================================================================
-- 5. Funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 2: Ámbito institucional y excepción SFN privado (reforma 2025)
def esEntidadSectorPublicoArt2 (t : TipoEntidadControlada) : Bool :=
  match t with
  | .institucionPublica225 => true
  | .empresaPublica315 => true
  | _ => false

def sujetaControlCGEArt2 (s : SupuestoAmbitoArt2) : Bool :=
  match s.tipoEntidad with
  | .institucionPublica225 => true
  | .empresaPublica315 => true
  | .personaPrivadaConRecursosPublicos211 => true
  | .entidadFinancieraPrivadaParticipacionEstatal =>
      if !s.administraDirectamentePGE && s.supervisadaSuperBancosCOMF then
        s.actuacionAccionistaPublico
      else
        true
  | .entidadPrivadaSinRecursosPublicos => false

-- Art. 3: Recursos públicos (modulado por CC 003-09-SIN-CC)
def esRecursoPublicoArt3 (perteneceAEstadoOInstituciones : Bool) (origen : OrigenRecursoArt3) : Bool :=
  perteneceAEstadoOInstituciones ||
  match origen with
  | .bienesYFondosEstatales => true
  | .prestamoODonacionAEstado => true
  | .administradoPorEntidadPrivada transferido => !transferido

def calidadRecursoPublicoArt3 (origen : OrigenRecursoArt3) : Bool :=
  match origen with
  | .bienesYFondosEstatales => true
  | .prestamoODonacionAEstado => true
  | .administradoPorEntidadPrivada transferido => !transferido

-- Art. 4 y Art. 96: Personas privadas y delegaciones/concesiones
def sometidaControlPrivadoArt4 (disponeRecursosPublicos : Bool) (montoDolares : DolaresUSD) : Bool :=
  disponeRecursosPublicos && decide (montoDolares.valor ≥ 0)

def alcanceControlDelegacionArt4_96
    (existeDelegacionOConcesion : Bool) (objeto : ObjetoControlDelegacion) : Bool :=
  if !existeDelegacionOConcesion then true
  else
    match objeto with
    | .gestionEntidadDelegante => true
    | .responsabilidadDeterminableCGE => true
    | .empresaPrivadaDelegatariaInterna => false

-- Art. 6, 10, 11, 12, 14, 15, 16, 17: Control interno y Auditoría Interna
def ejecutorControlSistemaArt6 (esInterno : Bool) (competeCGE : Bool) : EjecutorControlArt6 :=
  if esInterno then .controlInternoInstitucional
  else if competeCGE then .controlExternoCGE
  else .otroOrganoControlCompetente

def cumpleControlesBasicosInternosArt11
    (funcionesIncompatiblesSeparadas depositoIntactoInmediato emiteRecibos pagoRedBancaria
     separaOrdenadorGastoYPago reglamentoPublicadoRO : Bool) : Bool :=
  funcionesIncompatiblesSeparadas && depositoIntactoInmediato && emiteRecibos &&
  pagoRedBancaria && separaOrdenadorGastoYPago && reglamentoPublicadoRO

def responsableControlInternoArt12 (m : MomentoControlInternoArt12) : ResponsableControlInternoArt12 :=
  match m with
  | .previo => .servidoresInstitucion
  | .continuo => .servidoresInstitucion
  | .posterior => .unidadAuditoriaInterna

def dependenciaYFinanciamientoUAIArt14 (ent : TipoEntidadUAIArt14) : FinanciadorJefeUAIArt14 :=
  match ent with
  | .gobiernoAutonomoDescentralizado => .contraloriaGeneralEstado
  | .otraInstitucionEstado => .propiaInstitucion

def requisitosJefeUAIArt14 (tituloUniversitario formacionCompatibleAuditoria : Bool) : Bool :=
  tituloUniversitario && formacionCompatibleAuditoria

def auditorInternoIndependienteArt15 (intervieneEnAutorizacionOAprobacion : Bool) : Bool :=
  !intervieneEnAutorizacionOAprobacion

def mesLimitePlanAnualUAIArt16 : Nat := 9
def diaLimitePlanAnualUAIArt16 : Nat := 30

def planAnualUAIEnPlazoArt16 (mes dia : Nat) : Bool :=
  decide (mes < mesLimitePlanAnualUAIArt16 ||
    (mes == mesLimitePlanAnualUAIArt16 && dia ≤ diaLimitePlanAnualUAIArt16))

def plazoEnvioInformeUAIArt17 : Dias := ⟨8⟩

def envioInformeUAIEnPlazoArt17 (diasDesdeSuscripcion : Dias) : Bool :=
  dentroDePlazoDias diasDesdeSuscripcion plazoEnvioInformeUAIArt17

-- Art. 18, 19, 20, 21, 22, 23-1, 23-2: Control externo y modalidades
def auditoriaExternaPuedeModificarResolucionArt18 (definioSituacionOTerminoReclamo : Bool) : Bool :=
  !definioSituacionOTerminoReclamo

def objetoInformeModalidadArt19_20_21 (m : ModalidadAuditoriaExterna) : TipoInformeAuditoria :=
  match m with
  | .auditoriaFinanciera => .informeProfesionalConOpinionFinanciera
  | .auditoriaGestion => .informeAmplioSinOpinionProfesional
  | _ => .informeConComentariosConclusionesRecomendaciones

def facultadAuditoriaImpactoAmbientalArt22 (proyectoConImpactoAmbiental : Bool) : Bool :=
  proyectoConImpactoAmbiental

def efectoRecomendacionForensePreventivaArt23_1 (esForensePreventivaOConcurrente : Bool) : Bool :=
  esForensePreventivaOConcurrente

def procedeAuditoriaForenseDetectivaArt23_2 (existenIndiciosPenales : Bool) : Bool :=
  existenIndiciosPenales

-- Art. 25: Independencia del auditor (5 años, salvo auditor interno; 4C/2A)
def aniosInhabilidadAuditorArt25 : Anios := ⟨5⟩

def puedeAuditarArt25 (s : SupuestoIncompatibilidadAuditorArt25) : Bool :=
  let bloqueadoPorServicio :=
    s.prestoServiciosEnEntidad &&
    decide (s.aniosDesdeServicioEnEntidad.valor ≤ aniosInhabilidadAuditorArt25.valor) &&
    !s.actuoComoAuditorInterno
  !bloqueadoPorServicio &&
  !(esParienteInhabilitante4Cons2Afin s.parentescoConAuditado) &&
  !s.conflictoIntereses

-- Art. 26: Términos fatales de aprobación de informes (180 días y 30 días; CNJ Res. 010-2021)
def plazoMaximoOrdenTrabajoAAprobacionArt26 : Dias := ⟨180⟩
def plazoMaximoSuscripcionAAprobacionArt26 : Dias := ⟨30⟩

def validezAprobacionInformeArt26 (s : SupuestoAprobacionInformeArt26) : ValidezActoControl :=
  if s.diasDesdeOrdenTrabajo.valor > plazoMaximoOrdenTrabajoAAprobacionArt26.valor ||
     s.diasDesdeSuscripcionDirector.valor > plazoMaximoSuscripcionAAprobacionArt26.valor then
    .caducidadNulidadAbsoluta
  else if s.aprobadoPorAutoridadCompetente then
    .validoEnPlazo
  else
    .pendienteAprobacion

-- Art. 28: Auditoría por compañías privadas
def modalidadContratacionAuditoriaPrivadaArt28
    (convenioInternacionalOrdenaDirecta autorizadaPorCGE : Bool) : ModalidadContratacionAuditoriaArt28 :=
  if convenioInternacionalOrdenaDirecta then .porConvenioInternacionalContratacionDirecta
  else if autorizadaPorCGE then .contratadaPorCGE
  else .prohibidaSinAutorizacionCGE

def requiereAprobacionArt26 (esAuditoriaFinancieraPrivada : Bool) : Bool :=
  esAuditoriaFinancieraPrivada

-- Art. 29, 31, 32-innum-1, 33, 34, 35, 36, 37: Organización CGE
def naturalezaJuridicaCGEArt29 (autonomiaAdminPresupFinanciera : Bool) : Bool :=
  autonomiaAdminPresupFinanciera

def aniosDeclaracionPeriodicaArt31_9 : Anios := ⟨2⟩
def cuantiaMaximaBajaTituloCreditoArt31_33 : DolaresUSD := ⟨40⟩

def declaracionPatrimonialPeriodicaRequeridaArt31_9
    (aniosDesdeUltimaDeclaracion : Anios) (separaAnticipadamente : Bool) : Bool :=
  separaAnticipadamente ||
  decide (aniosDesdeUltimaDeclaracion.valor ≥ aniosDeclaracionPeriodicaArt31_9.valor)

def procedeBajaTituloCreditoArt31_33
    (demostradoIncobrable : Bool) (cuantiaMasIntereses : DolaresUSD) : Bool :=
  demostradoIncobrable &&
  decide (cuantiaMasIntereses.valor ≤ cuantiaMaximaBajaTituloCreditoArt31_33.valor)

def contralorPuedeIntegrarOrganismoArt32Innum1 (sujetoAControlOPercibeRecursosPublicos : Bool) : Bool :=
  !sujetoAControlOPercibeRecursosPublicos

def subrogaContralorArt33 (ausenciaTemporalODefinitiva : Bool) : Bool :=
  ausenciaTemporalODefinitiva

def inhabilitadoParaContralorArt34 (s : SupuestoInhabilidadContralorArt34) : Bool :=
  esParienteInhabilitante4Cons2Afin s.parentescoPresidencialOVice ||
  s.sentenciaOLlamamientoDelitoDolosoPenaPrivativa ||
  s.contratistaObraServicioExplotacionEstado ||
  s.miembroFuerzaPublicaActivo ||
  s.interesORepresentacionAreaControlada

def esCargoLibreRemocionCGEArt35 (c : CargoCGEArt35) : Bool :=
  match c with
  | .servidorCarreraAdministrativa => false
  | _ => true

def delegacionAtribucionesValidaArt36 (s : SupuestoDelegacionArt36) : Bool :=
  s.habilitadoEnReglamento && !s.esSubdelegacion

def responsabilidadDelegadoExcesoArt36 (s : SupuestoDelegacionArt36) : Bool :=
  s.actuoAlMargenInstrucciones

def impugnableViaContenciosaPersonalArt37 (materiaAdministracionPersonal : Bool) : Bool :=
  materiaAdministracionPersonal

-- Art. 38, 39, 41, 43, 44: Generalidades determinación de responsabilidades
def presuncionLegalidadOperacionesArt38 (declaradoEnContrarioTrasAuditoria : Bool) : Bool :=
  !declaradoEnContrarioTrasAuditoria

def potestadExclusivaResponsabilidadesArt39
    (derivadoAuditoriaGubernamental debidaMotivacion evidenciaFormal : Bool) : Bool :=
  derivadoAuditoriaGubernamental && debidaMotivacion && evidenciaFormal

def relevoResponsabilidadPorOrdenSuperiorArt41 (s : ResultadoOrdenSuperiorArt41) : Bool :=
  match s with
  | .responsabilidadRecaeEnSuperior => true
  | .responsabilidadSubordinado => false

def ordenSuperiorArt41 (objetoPorEscrito superiorInsistioPorEscrito : Bool) : ResultadoOrdenSuperiorArt41 :=
  if objetoPorEscrito && superiorInsistioPorEscrito then .responsabilidadRecaeEnSuperior
  else .responsabilidadSubordinado

def responsabilidadRecaeEnSuperiorArt41 (objetoPorEscrito superiorInsistioPorEscrito : Bool) : Bool :=
  relevoResponsabilidadPorOrdenSuperiorArt41
    (ordenSuperiorArt41 objetoPorEscrito superiorInsistioPorEscrito)

def ordenPrelacionPagoIndebidoArt43 (d : TipoDeudorPagoIndebidoArt43) : Bool :=
  -- Devuelve `true` si responde principalmente (sin beneficios de orden y excusión)
  match d with
  | .beneficiarioPagoIndebido => true
  | .servidorCulposoSubsidiario => false

def hayResponsabilidadSolidariaArt44 (numeroCoautores : Nat) : Bool :=
  decide (numeroCoautores ≥ 2)

-- Art. 45, 46, 47, 48, 49, 50, 51: Responsabilidad administrativa culposa
def configuraRespAdminCulposaArt45 (_c : CausalRespAdminCulposaArt45) (inobservanciaDocumentada : Bool) : Bool :=
  inobservanciaDocumentada

def multaMinSBUArt46 : SBU := ⟨1⟩
def multaMaxSBUArt46 : SBU := ⟨20⟩

def multaAcotadaArt46 (m : SBU) : SBU :=
  ⟨min multaMaxSBUArt46.cantidad (max multaMinSBUArt46.cantidad m.cantidad)⟩

def sancionAdminValidaArt46 (multa : SBU) : Bool :=
  enRangoInclusivo multa.cantidad multaMinSBUArt46.cantidad multaMaxSBUArt46.cantidad

def multaMinTerceroArt47 : DolaresUSD := ⟨10⟩
def multaMaxTerceroArt47 : DolaresUSD := ⟨500⟩

def multaTerceroValidaArt47 (multa : DolaresUSD) (contravinoRequerimientoAuditoria : Bool) : Bool :=
  contravinoRequerimientoAuditoria &&
  enRangoInclusivo multa.valor multaMinTerceroArt47.valor multaMaxTerceroArt47.valor

def plazoDefensaAdminArt48 : Dias := ⟨30⟩
def plazoResolucionAdminArt48 : Dias := ⟨60⟩

def estadoProcedimientoSancionadorArt48 (s : SupuestoSancionAdminArt48) : EstadoPlazoResolucionCGE :=
  if !(s.imponeDestitucion || s.imponeMulta) then .enPlazo
  else if s.diasDefensaImplicado.valor > plazoDefensaAdminArt48.valor then .vencidoCaducadoNulo
  else if s.diasResolucionDesdeFinDefensa.valor > plazoResolucionAdminArt48.valor then .vencidoCaducadoNulo
  else .enPlazo

def competenciaEjecucionSancionArt48
    (autoridadNominadoraOmitio entidadEsSujetoPasivo sancionAPrivadoOTercero : Bool) : EjecutorSancionArt48 :=
  if autoridadNominadoraOmitio || entidadEsSujetoPasivo || sancionAPrivadoOTercero then
    .contraloriaDirectamente
  else
    .autoridadNominadoraEntidad

def terminoImpugnacionDestitucionArt49 : Dias := ⟨30⟩

def impugnacionDestitucionEnTerminoArt49 (diasDesdeDiaSiguienteNotificacion : Dias) : Bool :=
  dentroDePlazoDias diasDesdeDiaSiguienteNotificacion terminoImpugnacionDestitucionArt49

def sancionAdminEnervaPenalArt50 (_multaODestitucion : Bool) : Bool :=
  false

def recaudadorMultaArt51 (esServidorEnFunciones : Bool) : RecaudadorMultaArt51 :=
  if esServidorEnFunciones then .entidadMedianteRetencionOCoactiva
  else .organismoRentasTituloCredito

-- Art. 53, 54, 56, 57, 57-1, 58, 59, 60, 61, 62, 63, 64: Responsabilidad civil culposa y revisión
def plazoContestacionGlosaArt53 : Dias := ⟨60⟩
def plazoReintegroImprorrogableArt53 : Dias := ⟨90⟩
def plazoResolucionReconsideracionArt53 : Dias := ⟨30⟩

def estadoContestacionGlosaArt53 (diasDesdeNotificacion : Dias) : Bool :=
  dentroDePlazoDias diasDesdeNotificacion plazoContestacionGlosaArt53

def estadoOrdenReintegroArt53
    (diasParaReintegrar : Dias) (solicitoReconsideracion : Bool) (diasResolucionReconsid : Dias) :
    EstadoPlazoResolucionCGE :=
  if solicitoReconsideracion then
    if diasParaReintegrar.valor > plazoReintegroImprorrogableArt53.valor then .vencidoCaducadoNulo
    else if diasResolucionReconsid.valor > plazoResolucionReconsideracionArt53.valor then .denegacionTacita
    else .enPlazo
  else if diasParaReintegrar.valor ≤ plazoReintegroImprorrogableArt53.valor then .enPlazo
  else .vencidoCaducadoNulo

def alcanceResponsabilidadContratacionArt54
    (dirigioEstudiosPrevios supervisoEjecucion : Bool) : Bool :=
  dirigioEstudiosPrevios || supervisoEjecucion

def plazoResolucionCivilArt56 : Dias := ⟨180⟩

def estadoResolucionCivilArt56 (diasDesdeUltimaNotificacion : Dias) : EstadoPlazoResolucionCGE :=
  if dentroDePlazoDias diasDesdeUltimaNotificacion plazoResolucionCivilArt56 then .enPlazo
  else .vencidoCaducadoNulo

def competenciaCoactivaExclusivaCGEArt57 (derivadaResolucionConfirmatoria : Bool) : Bool :=
  derivadaResolucionConfirmatoria

def retencionAutomaticaContratistaArt57_1
    (estado : EstadoObligacionContratistaArt57_1) : Option DolaresUSD :=
  match estado with
  | .sinObligacionesPendientes => none
  | .obligacionImpugnadaEnSede => none
  | .obligacionEnFirme monto => some monto

def resolucionEjecutoriadaArt58 (noImpugnadaEnTermino resueltaDefinitivamente : Bool) : Bool :=
  noImpugnadaEnTermino || resueltaDefinitivamente

def procedeRectificacionAritmeticaArt59 (esErrorAritmetico dentroCaducidadYPrescripcion : Bool) : Bool :=
  esErrorAritmetico && dentroCaducidadYPrescripcion

def aplicaCausalRevisionArt60 (esOrdenReintegro : Bool) (c : CausalRevisionArt60) : Bool :=
  if esOrdenReintegro then false
  else
    match c with
    | .ningunaCausal => false
    | _ => true

def plazoInterposicionRevisionArt61 : Dias := ⟨60⟩
def plazoCalificacionRevisionArt61 : Dias := ⟨30⟩

def revisionEnPlazoArt61 (diasDesdeDiaSiguienteNotif : Dias) : Bool :=
  dentroDePlazoDias diasDesdeDiaSiguienteNotif plazoInterposicionRevisionArt61

def calificacionRevisionEnPlazoArt61 (diasDesdeInterposicion : Dias) : Bool :=
  dentroDePlazoDias diasDesdeInterposicion plazoCalificacionRevisionArt61

def recurribleNegativaRevisionArt61 : Bool := false

def efectoConcesionRevisionArt62 (providenciaNotificada : Bool) : Bool :=
  providenciaNotificada

def revisionEsRequisitoPrevioTDCAArt62 : Bool := false

def plazoResolucionRevisionArt63 : Dias := ⟨60⟩
def plazoContenciosoPostRevisionArt63 : Dias := ⟨60⟩

def estadoResolucionRevisionArt63 (diasDesdeNotifProvidencia : Dias) : EstadoPlazoResolucionCGE :=
  if dentroDePlazoDias diasDesdeNotifProvidencia plazoResolucionRevisionArt63 then .enPlazo
  else .denegacionTacita

def accionPostRevisionEnPlazoArt63 (diasDesdeFalloRevision : Dias) : Bool :=
  dentroDePlazoDias diasDesdeFalloRevision plazoContenciosoPostRevisionArt63

def puedeIniciarCoactivaArt63 (resolucionCGE_Ejecutoriada falloJudicialEjecutoriado : Bool) : Bool :=
  resolucionCGE_Ejecutoriada && falloJudicialEjecutoriado

def plazoMaximoRevisionArt64 : Dias := ⟨60⟩

def procedeRecursoRevisionArt64
    (obs : ObstaculoRevisionArt64) (diasDesdeNotifOriginal : Dias) : Bool :=
  match obs with
  | .ninguno => dentroDePlazoDias diasDesdeNotifOriginal plazoMaximoRevisionArt64
  | _ => false

-- Art. 65, 66, 66-1, 67, 68, 69, 70: Indicios de Responsabilidad Penal y Contencioso
def procedimientoIRPArt65 (vistoBuenoSupervisor aprobadoContralorODelegado : Bool) : Bool :=
  vistoBuenoSupervisor && aprobadoContralorODelegado

def deberComunicacionInmediataUAI_IRPArt66 (evidencioIndiciosPenales : Bool) : Bool :=
  evidencioIndiciosPenales

def deberRemisionParaisosFiscalesArt66_1
    (sujetoConsulta2017 cursoPedidosExterior detectoParaisoFiscal existenIRP : Bool) : Bool :=
  sujetoConsulta2017 && cursoPedidosExterior && detectoParaisoFiscal && existenIRP

def remisionIRPOtrosDelitosArt67 (indiciosDelitoContraAdminPublica : Bool) : Bool :=
  indiciosDelitoContraAdminPublica

def efectoSentenciaPenalSinAcusacionArt68 (sentenciaPenalEjecutoriada : Bool) : Bool :=
  sentenciaPenalEjecutoriada

def actoImpugnableTDCAArt69 (acto : TipoActoCGEArt69) : Bool :=
  match acto with
  | .resolucionResponsabilidadAdminOCivil => true
  | .ordenReintegro => true
  | .informeAuditoriaOExamenEspecial => false
  | .dictamenOInformeLegal => false
  | .actuacionIndiciosPenales => false

def terminoImpugnacionContenciosaArt70 (notificacionRealizada : Bool) : Bool :=
  notificacionRealizada

-- Art. 71, 72, 73, 74, 75: Caducidad y prescripción
def aniosCaducidadControlArt71 : Anios := ⟨7⟩
def aniosCaducidadRecursoArt71 : Anios := ⟨1⟩
def aniosCaducidadDeclaracionElectoArt71 : Anios := ⟨3⟩

def facultadControlCGEVigenciaArt71
    (aniosDesdeActo : Anios) (_presuntoPeculadoCohechoConcusionEnriquecimiento : Bool) : Bool :=
  -- Art. 71 inc. 2: incluso en los 4 delitos constitucionales aplica el plazo de 7 años para la CGE
  decide (aniosDesdeActo.valor ≤ aniosCaducidadControlArt71.valor)

def caducidadResolucionRecursoArt71
    (aniosDesdeNotifProvidencia : Anios) (resolucionExpedida : Bool) : Bool :=
  !resolucionExpedida &&
  decide (aniosDesdeNotifProvidencia.valor ≥ aniosCaducidadRecursoArt71.valor)

def caducidadDeclaracionElectoArt71 (aniosDesdeTerminoFunciones : Anios) : Bool :=
  decide (aniosDesdeTerminoFunciones.valor > aniosCaducidadDeclaracionElectoArt71.valor)

def declaratoriaCaducidadArt72 (caducidadVerificada : Bool) : Bool :=
  caducidadVerificada

def aniosPrescripcionCivilArt73 : Anios := ⟨10⟩

def obligacionCivilPrescritaArt73
    (aniosDesdeEjecutoria : Anios)
    (origenSentenciaPenalPeculadoCohechoConcusionEnriquecimiento : Bool)
    (interrumpidaPorImpugnacionORevision : Bool) : Bool :=
  if origenSentenciaPenalPeculadoCohechoConcusionEnriquecimiento then false
  else if interrumpidaPorImpugnacionORevision then false
  else decide (aniosDesdeEjecutoria.valor ≥ aniosPrescripcionCivilArt73.valor)

def aniosInactividadCoactivaArt74 : Anios := ⟨5⟩

def interrumpePrescripcionArt74
    (reconocimientoDeudor citacionAutoPago : Bool)
    (aniosSinContinuarCoactiva : Anios) (suspensionOrdenadaJuez : Bool) : Bool :=
  reconocimientoDeudor ||
  (citacionAutoPago &&
    (suspensionOrdenadaJuez ||
      decide (aniosSinContinuarCoactiva.valor ≤ aniosInactividadCoactivaArt74.valor)))

def responsabilidadPorCaducidadOPrescripcionArt75
    (produjoCaducidad produjoPrescripcion produjoSilencioAdmin : Bool) : Bool :=
  produjoCaducidad || produjoPrescripcion || produjoSilencioAdmin

-- Art. 76, 76-innum-1, 80, 81, 82, 84, 85, 86, 87, 88, 89, 90, 92, 93, 94, 97, 98
def obligadoInformarAuditoriaArt76 (requeridoPorEscritoParaAuditoria : Bool) : Bool :=
  requeridoPorEscritoParaAuditoria

def plazoEliminacionDocClasificadoArt76_1 : Dias := ⟨30⟩

def debeEliminarDocClasificadoArt76_1
    (concluidoYEjecutoriado : Bool)
    (diasDesdeConclusion : Dias)
    (procesoJudicialOPenalPendiente : Bool)
    (responsabilidadOIrpNoPrescrita : Bool) : Bool :=
  concluidoYEjecutoriado &&
  dentroDePlazoDias diasDesdeConclusion plazoEliminacionDocClasificadoArt76_1 &&
  !procesoJudicialOPenalPendiente &&
  !responsabilidadOIrpNoPrescrita

def deberInformarOtrosOrganismosArt80 (actoDerivadoInspeccionControl : Bool) : Bool :=
  actoDerivadoInspeccionControl

def plazoSancionSuperBancosArt81 : Dias := ⟨15⟩

def sancionSuperBancosEnTerminoArt81 (diasDesdePeticionContralor : Dias) : Bool :=
  dentroDePlazoDias diasDesdePeticionContralor plazoSancionSuperBancosArt81

def obligadoInformarFinancieroArt81 (esDepositarioOContratoRecaudacionPago : Bool) : Bool :=
  esDepositarioOContratoRecaudacionPago

def aniosConservacionContabilidadArt82 : Anios := ⟨5⟩

def debeConservarRespaldosArt82 (recibioAsignacionPublica : Bool) (aniosTranscurridos : Anios) : Bool :=
  recibioAsignacionPublica &&
  decide (aniosTranscurridos.valor ≤ aniosConservacionContabilidadArt82.valor)

def inicioDevengoInteresesArt84 (o : OrigenInteresArt84) : MomentoInicioInteresArt84 :=
  match o with
  | .resolucionConfirmatoriaEjecutoriada => .fechaOcasionoPerjuicio
  | .delitoContraEstado => .fechaRealOPresuntaInfraccion
  | .faltanteCubiertoEnExamen => .fechaRealOPresuntaFaltante
  | .pagoIndebido => .fechaDesembolsoPagoIndebido
  | .multaNotificada => .fechaNotificacionMulta

def efectoVencimientoPlazoResolucionArt85 (plazoVencido : Bool) : EstadoPlazoResolucionCGE :=
  if plazoVencido then .denegacionTacita else .enPlazo

def responsabilidadServidoresCGEArt86 (ejercicioIndebidoCausoDanio : Bool) : Bool :=
  ejercicioIndebidoCausoDanio

def usoPermitidoDenominacionContraloriaArt87 (esCGE esUnidadAuditoriaInterna : Bool) : Bool :=
  esCGE || esUnidadAuditoriaInterna

def plazoDestitucionOMultaSubsidiariaArt88 : Dias := ⟨30⟩
def multaMaximaSMVPrivadaArt88 : SMV := ⟨100⟩
def plazoEntregaInfoRequeridaArt88 : Dias := ⟨10⟩

def entregaInfoEnPlazoArt88 (diasDesdeRecepcionRequerimiento : Dias) : Bool :=
  dentroDePlazoDias diasDesdeRecepcionRequerimiento plazoEntregaInfoRequeridaArt88

def competenciaSancionObstaculoArt88 (diasDesdeSolicitudContralor : Dias) : EjecutorSancionArt48 :=
  if decide (diasDesdeSolicitudContralor.valor ≤ plazoDestitucionOMultaSubsidiariaArt88.valor) then
    .autoridadNominadoraEntidad
  else
    .contraloriaDirectamente

def multaPrivadaValidaArt88 (multa : SMV) : Bool :=
  decide (multa.cantidad ≤ multaMaximaSMVPrivadaArt88.cantidad)

def suscriptorInformeAuditoriaArt89 (implicaDictamenFinanciero : Bool) : Bool :=
  -- `true` = Contador Público Autorizado; `false` = jefe/director de auditoría externa
  implicaDictamenFinanciero

def diasEsperaPrensaArt90 : Dias := ⟨8⟩

def diaInicioPlazoTrasNotificacionArt90 (medio : MedioNotificacionArt90) (diaNotif : Dias) : Dias :=
  match medio with
  | .correoElectronicoOCasillero => ⟨diaNotif.valor + 1⟩
  | .personalOBoleta => ⟨diaNotif.valor + 1⟩
  | .publicacionPorPrensa => ⟨diaNotif.valor + diasEsperaPrensaArt90.valor⟩

def caracterRecomendacionAuditoriaArt92 (comunicadaAEntidad : Bool) : Bool :=
  comunicadaAEntidad

def patrocinioDefensaPermitidoArt93 (abogadoLibreEjercicio sinRelacionConCGE : Bool) : Bool :=
  abogadoLibreEjercicio && sinRelacionConCGE

def accionPopularDenunciaArt94 (irregularidadEnAdminOCGE : Bool) : Bool :=
  irregularidadEnAdminOCGE

def regimenContratacionPrivadasArt97 (sometidaArt4 : Bool) : Bool :=
  -- `true` = aplica normativa interna propia auditable (no LCP/Ley de Consultoría)
  sometidaArt4

def examenAnualReservaInternacionalArt98 (esReservaLibreDisponibilidad : Bool) : Bool :=
  esReservaLibreDisponibilidad

-- Disposiciones Transitorias, Finales y Ley Reformatoria 2006-44
def regimenTransitorioTramiteDT1 (enTramiteAlVigencia : Bool) : Bool :=
  enTramiteAlVigencia

def designacionUAIEnVacantesDT4 (esVacanteDesdeVigencia : Bool) : Bool :=
  esVacanteDesdeVigencia

def plazoDeclaracionInicialDT6 : Dias := ⟨30⟩

def declaracionInicialDT6EnPlazo (diasDesdeVigencia : Dias) : Bool :=
  dentroDePlazoDias diasDesdeVigencia plazoDeclaracionInicialDT6

def plazoReglamentoDF1 : Dias := ⟨90⟩

def reglamentoEnPlazoDF1 (diasDesdeVigencia : Dias) : Bool :=
  dentroDePlazoDias diasDesdeVigencia plazoReglamentoDF1

def leyOrganicaVigenteDesdeRO_DF2 (publicadaEnRO : Bool) (diaActual diaPubRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPubRO.valor ≤ diaActual.valor)

def independenciaAdministrativaCGE_DG2006 (dependeDeEntidadControlada : Bool) : Bool :=
  !dependeDeEntidadControlada

-- ============================================================================
-- 6. Clasificación exhaustiva 117/117 unidades en orden exacto del corpus
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: establecer y mantener el Sistema de Control, Fiscalización y Auditoría del Estado bajo dirección de la CGE."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Ámbito (Arts. 225, 315 y 211 Const.) con exclusión de entidades financieras privadas con participación estatal supervisadas por SuperBancos que no administren PGE, salvo actuaciones de accionistas públicos."
    , funcionesAsociadas := ["sujetaControlCGEArt2", "esEntidadSectorPublicoArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Definición de recursos públicos y conservación de su calidad en entidades privadas hasta transferencia legal (modulado por Sentencia 003-09-SIN-CC)."
    , funcionesAsociadas := ["esRecursoPublicoArt3", "calidadRecursoPublicoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "Control sobre privadas solo respecto de bienes/rentas/subvenciones públicas; en delegaciones y concesiones no se extiende a la empresa delegataria sino a la entidad delegante."
    , funcionesAsociadas := ["sometidaControlPrivadoArt4", "alcanceControlDelegacionArt4_96"] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Fines y principios del Sistema de Control: rendición de cuentas, cumplimiento de deberes, control interno propio y coordinación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Ejecución dual del sistema mediante control interno institucional y control externo de la CGE y otros órganos."
    , funcionesAsociadas := ["ejecutorControlSistemaArt6"] }
  , { unidadId := "art-7"
    , categoria := .estandar_abierto { unidadId := "art-7", conceptoIndeterminado := "Normas técnicas de control interno, auditoría gubernamental, INTOSAI y pertinencia de manuales institucionales", motivoAbstencion := "Potestad normativa y adaptación técnica abierta sin umbrales cuantitativos en el artículo.", autoridadInterprete := "Contraloría General del Estado" }
    , resumen := "Facultad normativa y de adaptación técnica de la CGE para regular el sistema de control."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .estandar_abierto { unidadId := "art-8", conceptoIndeterminado := "Criterios de legalidad, efectividad, economía, eficiencia e indicadores de gestión y desempeño", motivoAbstencion := "Estándares cualitativos y de desempeño variables por entidad y programa.", autoridadInterprete := "Contraloría General del Estado" }
    , resumen := "Objeto del control sobre gestiones administrativa, financiera, operativa y ambiental."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .estandar_abierto { unidadId := "art-9", conceptoIndeterminado := "Seguridad razonable, entorno de control, idoneidad del personal y corrección oportuna de deficiencias", motivoAbstencion := "Concepto procesal cualitativo del sistema de control interno institucional.", autoridadInterprete := "Máxima autoridad institucional y Contraloría General del Estado" }
    , resumen := "Concepto y elementos constitutivos del control interno institucional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .definicion
    , resumen := "Clasificación funcional de actividades institucionales en administrativas, financieras, operativas y ambientales."
    , funcionesAsociadas := ["AreaActividadInstitucionalArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Controles básicos obligatorios: funciones incompatibles, depósito intacto e inmediato, recibos, pagos bancarios y separación ordenador gasto/pago."
    , funcionesAsociadas := ["cumpleControlesBasicosInternosArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Control interno previo, continuo (servidores) y posterior (Unidad de Auditoría Interna)."
    , funcionesAsociadas := ["responsableControlInternoArt12"] }
  , { unidadId := "art-13"
    , categoria := .estandar_abierto { unidadId := "art-13", conceptoIndeterminado := "Principios de contabilidad generalmente aceptados aplicables al sector público y normativa del MEF", motivoAbstencion := "Remisión técnica a estándares contables y políticas emitidas por el ente rector de finanzas.", autoridadInterprete := "Ministerio de Economía y Finanzas y Contraloría General del Estado" }
    , resumen := "Finalidades del sistema único de Contabilidad Gubernamental."
    , funcionesAsociadas := [] }
  , { unidadId := "art-14"
    , categoria := .regla_mixta
    , resumen := "Unidad de Auditoría Interna dependiente de CGE; financiamiento del jefe UAI en GAD por CGE vs otras entidades; requisitos de título y estándar abierto de justificación."
    , funcionesAsociadas := ["dependenciaYFinanciamientoUAIArt14", "requisitosJefeUAIArt14", "fronteraArt14JustificacionUAI"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Independencia del auditor interno, prohibición de autorizar o aprobar procesos y sujeción a incompatibilidades del Art. 25."
    , funcionesAsociadas := ["auditorInternoIndependienteArt15", "puedeAuditarArt25"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Presentación obligatoria del Plan Anual de Trabajo de UAI a la CGE hasta el 30 de septiembre de cada año."
    , funcionesAsociadas := ["mesLimitePlanAnualUAIArt16", "diaLimitePlanAnualUAIArt16", "planAnualUAIEnPlazoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Remisión de informes de UAI y documentación probatoria a la CGE en el término de 8 días desde su suscripción."
    , funcionesAsociadas := ["plazoEnvioInformeUAIArt17", "envioInformeUAIEnPlazoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_derrotable
    , resumen := "Control externo mediante auditoría gubernamental y examen especial; prohibición de modificar resoluciones firmes que definieron situaciones o reclamos."
    , funcionesAsociadas := ["auditoriaExternaPuedeModificarResolucionArt18"] }
  , { unidadId := "art-18-1"
    , categoria := .estandar_abierto { unidadId := "art-18-1", conceptoIndeterminado := "Controles que la CGE considere necesarios en contratación pública de forma ágil, integral, oportuna y eficiente", motivoAbstencion := "Reforma 2025 de facultad discrecional cualitativa sin umbrales deterministas.", autoridadInterprete := "Contraloría General del Estado" }
    , resumen := "Facultad de control ágil y oportuno sobre procesos de contratación pública."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19"
    , categoria := .definicion
    , resumen := "Definición de examen especial posterior de aspectos limitados e informe con comentarios, conclusiones y recomendaciones."
    , funcionesAsociadas := ["objetoInformeModalidadArt19_20_21"] }
  , { unidadId := "art-20"
    , categoria := .definicion
    , resumen := "Definición de auditoría financiera sobre estados financieros con emisión de informe profesional y opinión."
    , funcionesAsociadas := ["objetoInformeModalidadArt19_20_21"] }
  , { unidadId := "art-21"
    , categoria := .definicion
    , resumen := "Definición de auditoría de gestión sobre economía, efectividad y eficiencia mediante informe amplio sin opinión profesional."
    , funcionesAsociadas := ["objetoInformeModalidadArt19_20_21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Potestad de auditar en cualquier momento los procedimientos y aprobación de estudios de impacto ambiental."
    , funcionesAsociadas := ["facultadAuditoriaImpactoAmbientalArt22"] }
  , { unidadId := "art-23"
    , categoria := .estandar_abierto { unidadId := "art-23", conceptoIndeterminado := "Eficacia de sistemas de mantenimiento y evaluación técnica de obras en construcción y contratación pública", motivoAbstencion := "Estándar técnico de ingeniería y evaluación física sin regla aritmética fija.", autoridadInterprete := "Contraloría General del Estado" }
    , resumen := "Alcance de evaluación de obras públicas, contratistas y mantenimiento."
    , funcionesAsociadas := [] }
  , { unidadId := "art-23-1"
    , categoria := .regla_determinista
    , resumen := "Reforma 2024: auditoría forense preventiva y concurrente en cualquier momento con recomendaciones de efecto vinculante."
    , funcionesAsociadas := ["efectoRecomendacionForensePreventivaArt23_1"] }
  , { unidadId := "art-23-2"
    , categoria := .regla_determinista
    , resumen := "Reforma 2024: auditoría forense detectiva obligatoria ante indicios penales, cuyo informe tiene valor probatorio y se remite a Fiscalía."
    , funcionesAsociadas := ["procedeAuditoriaForenseDetectivaArt23_2"] }
  , { unidadId := "art-23-3"
    , categoria := .estandar_abierto { unidadId := "art-23-3", conceptoIndeterminado := "Eficiencia, efectividad, vulnerabilidades y riesgos de integridad, confidencialidad y disponibilidad informática", motivoAbstencion := "Estándar técnico de ciberseguridad y auditoría TI sin umbrales legales fijos.", autoridadInterprete := "Contraloría General del Estado" }
    , resumen := "Reforma 2024: auditoría de recursos informáticos y sistemas TI."
    , funcionesAsociadas := [] }
  , { unidadId := "art-24"
    , categoria := .estandar_abierto { unidadId := "art-24", conceptoIndeterminado := "Planificación previa y evaluación posterior según políticas y normas de auditoría", motivoAbstencion := "Principio metodológico general de ejecución de auditorías.", autoridadInterprete := "Contraloría General del Estado" }
    , resumen := "Principio de planificación previa y evaluación posterior de auditoría."
    , funcionesAsociadas := [] }
  , { unidadId := "art-25"
    , categoria := .regla_derrotable
    , resumen := "Independencia del auditor: inhabilidad por haber prestado servicios en los últimos 5 años (excepto auditor interno), parentesco 4C/2A o conflicto de intereses."
    , funcionesAsociadas := ["aniosInhabilidadAuditorArt25", "esParienteInhabilitante4Cons2Afin", "puedeAuditarArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Términos fatales improrrogables de 180 días desde orden de trabajo y 30 días desde suscripción hasta aprobación (Precedente CNJ Res. 010-2021: caducidad y nulidad absoluta)."
    , funcionesAsociadas := ["plazoMaximoOrdenTrabajoAAprobacionArt26", "plazoMaximoSuscripcionAAprobacionArt26", "validezAprobacionInformeArt26"] }
  , { unidadId := "art-27"
    , categoria := .estandar_abierto { unidadId := "art-27", conceptoIndeterminado := "Normas técnicas específicas aplicables a fiscalización ambiental de proyectos con impacto", motivoAbstencion := "Remisión técnica abierta a estándares ambientales vigentes.", autoridadInterprete := "Contraloría General del Estado y autoridad ambiental nacional" }
    , resumen := "Complementariedad de normas ambientales en auditoría externa."
    , funcionesAsociadas := [] }
  , { unidadId := "art-28"
    , categoria := .regla_mixta
    , resumen := "Contratación de compañías privadas de auditoría externa, sujeción de informe financiero a aprobación del Art. 26 y cargo de costos a la entidad auditada."
    , funcionesAsociadas := ["modalidadContratacionAuditoriaPrivadaArt28", "requiereAprobacionArt26"] }
  , { unidadId := "art-29"
    , categoria := .definicion
    , resumen := "Naturaleza jurídica de la CGE como persona jurídica de derecho público con autonomía administrativa, presupuestaria y financiera."
    , funcionesAsociadas := ["naturalezaJuridicaCGEArt29"] }
  , { unidadId := "art-30"
    , categoria := .definicion
    , resumen := "Fuentes de financiamiento del presupuesto de la CGE: PGE y autogestión."
    , funcionesAsociadas := ["FuenteFinanciamientoCGEArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_mixta
    , resumen := "Catálogo de atribuciones de la CGE (39 numerales, con nums. 16 y 35 derogados): declaración patrimonial cada 2 años, investigación hasta 4C/2A y baja de títulos incobrables <= USD 40."
    , funcionesAsociadas := ["aniosDeclaracionPeriodicaArt31_9", "cuantiaMaximaBajaTituloCreditoArt31_33", "declaracionPatrimonialPeriodicaRequeridaArt31_9", "procedeBajaTituloCreditoArt31_33"] }
  , { unidadId := "art-32"
    , categoria := .no_operativa
    , resumen := "Remisión constitucional sobre el Contralor General como máxima autoridad, período y requisitos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-32-innum-1"
    , categoria := .regla_derrotable
    , resumen := "Prohibición absoluta al Contralor de integrar organismos públicos/privados sujetos a control o comités de contratación, manteniendo potestad de control preventivo/concurrente/posterior."
    , funcionesAsociadas := ["contralorPuedeIntegrarOrganismoArt32Innum1"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Subrogación del Subcontralor General ante ausencia temporal o definitiva y sujeción a iguales requisitos y prohibiciones."
    , funcionesAsociadas := ["subrogaContralorArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Causales taxativas de inhabilidad para ser designado Contralor General (parentesco 4C/2A con Presidente/Vicepresidente, condena/llamamiento doloso, contratista, fuerza pública, intereses)."
    , funcionesAsociadas := ["inhabilitadoParaContralorArt34", "esParienteInhabilitante4Cons2Afin"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Reglamento Orgánico Funcional, carrera administrativa y listado taxativo de cargos de libre nombramiento y remoción."
    , funcionesAsociadas := ["esCargoLibreRemocionCGEArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_derrotable
    , resumen := "Delegación de atribuciones prohibiendo subdelegación y estableciendo responsabilidad personal y pecuniaria por exceso."
    , funcionesAsociadas := ["delegacionAtribucionesValidaArt36", "responsabilidadDelegadoExcesoArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Definitividad en vía administrativa e impugnabilidad contencioso administrativa de decisiones de personal."
    , funcionesAsociadas := ["impugnableViaContenciosaPersonalArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_derrotable
    , resumen := "Presunción legal de legitimidad de operaciones públicas, derrotada por declaración en contrario de CGE tras auditoría."
    , funcionesAsociadas := ["presuncionLegalidadOperacionesArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Potestad exclusiva de la CGE para determinar responsabilidades administrativas, civiles culposas e IRP con motivación y evidencia formal."
    , funcionesAsociadas := ["potestadExclusivaResponsabilidadesArt39"] }
  , { unidadId := "art-40"
    , categoria := .estandar_abierto { unidadId := "art-40", conceptoIndeterminado := "Diligencia y empeño que emplean generalmente en la administración de sus propios negocios", motivoAbstencion := "Estándar civil clásico de diligencia ordinaria del buen padre de familia.", autoridadInterprete := "Contraloría General del Estado y Tribunales Distritales de lo Contencioso Administrativo" }
    , resumen := "Estándar general de diligencia debida de autoridades y servidores."
    , funcionesAsociadas := [] }
  , { unidadId := "art-41"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de alegar obediencia debida, derrotada únicamente cuando el servidor objeta por escrito y el superior insiste por escrito."
    , funcionesAsociadas := ["ordenSuperiorArt41", "relevoResponsabilidadPorOrdenSuperiorArt41", "responsabilidadRecaeEnSuperiorArt41"] }
  , { unidadId := "art-42"
    , categoria := .estandar_abierto { unidadId := "art-42", conceptoIndeterminado := "Culpa leve y faltas de veracidad, oportunidad, pertinencia o conformidad con planes y presupuestos", motivoAbstencion := "Estándar cualitativo de culpa leve aplicable en sede de control administrativo y civil.", autoridadInterprete := "Contraloría General del Estado y Tribunales Distritales de lo Contencioso Administrativo" }
    , resumen := "Responsabilidad hasta por culpa leve en la gestión pública."
    , funcionesAsociadas := [] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Prelación en pago indebido: responsabilidad principal del beneficiario y subsidiaria del servidor culposo con beneficios de orden y excusión."
    , funcionesAsociadas := ["ordenPrelacionPagoIndebidoArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad solidaria cuando dos o más personas concurren como coautoras."
    , funcionesAsociadas := ["hayResponsabilidadSolidariaArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_mixta
    , resumen := "Causales de responsabilidad administrativa culposa (anomalía textual: numeral 14 duplicado para LOTAIP y cláusula residual)."
    , funcionesAsociadas := ["CausalRespAdminCulposaArt45", "configuraRespAdminCulposaArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_mixta
    , resumen := "Sanción de multa de 1 a 20 RBU/SBU y posible destitución; graduación cualitativa según 6 criterios."
    , funcionesAsociadas := ["multaMinSBUArt46", "multaMaxSBUArt46", "multaAcotadaArt46", "sancionAdminValidaArt46", "fronteraArt46GraduacionSancion"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Multa de USD 10 a USD 500 a particulares/representantes/testigos renuentes a comparecer o exhibir documentos."
    , funcionesAsociadas := ["multaMinTerceroArt47", "multaMaxTerceroArt47", "multaTerceroValidaArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Procedimiento sancionador: hasta 30 días de defensa y 60 días perentorios para resolver (CNJ Res. 013-2024: caducidad/nulidad para destitución y multa)."
    , funcionesAsociadas := ["plazoDefensaAdminArt48", "plazoResolucionAdminArt48", "estadoProcedimientoSancionadorArt48", "competenciaEjecucionSancionArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Definitividad administrativa de destitución e impugnación ante TDCA en término de 30 días desde el día siguiente a la notificación."
    , funcionesAsociadas := ["terminoImpugnacionDestitucionArt49", "impugnacionDestitucionEnTerminoArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Las sanciones de multa y/o destitución no enervan la acción penal."
    , funcionesAsociadas := ["sancionAdminEnervaPenalArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Recaudación de multas mediante retención en la propia entidad para servidores activos y título de crédito para exservidores o privados."
    , funcionesAsociadas := ["recaudadorMultaArt51"] }
  , { unidadId := "art-52"
    , categoria := .estandar_abierto { unidadId := "art-52", conceptoIndeterminado := "Cautelas necesarias e impericia, imprudencia, imprevisión, improvisación, impreparación o negligencia", motivoAbstencion := "Naturaleza cuasidelictual y estándar probatorio de culpa civil sujeto a apreciación probatoria.", autoridadInterprete := "Contraloría General del Estado y Tribunales Distritales de lo Contencioso Administrativo" }
    , resumen := "Naturaleza cuasidelictual y carga probatoria de la responsabilidad civil culposa."
    , funcionesAsociadas := [] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Determinación privativa civil culposa: glosa con 60 días para contestar y orden de reintegro con 90 días improrrogables y 30 días para resolver reconsideración."
    , funcionesAsociadas := ["plazoContestacionGlosaArt53", "plazoReintegroImprorrogableArt53", "plazoResolucionReconsideracionArt53", "estadoContestacionGlosaArt53", "estadoOrdenReintegroArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad en contratación pública de quienes dirigen estudios/procesos previos y de quienes supervisan o dirigen la ejecución."
    , funcionesAsociadas := ["alcanceResponsabilidadContratacionArt54"] }
  , { unidadId := "art-55"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente por Disp. Reformatoria Cuarta num. 2 de la Ley s/n (R.O. 496-2S, 9-II-2024)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Plazo fatal de 180 días desde día hábil siguiente a última notificación para resolver glosas civiles (CNJ Res. 012-2021: caducidad y nulidad)."
    , funcionesAsociadas := ["plazoResolucionCivilArt56", "estadoResolucionCivilArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Coactiva exclusiva a través de la CGE conforme al COA y transferencia de valores recaudados a la Cuenta Única del Tesoro Nacional."
    , funcionesAsociadas := ["competenciaCoactivaExclusivaCGEArt57"] }
  , { unidadId := "art-57-1"
    , categoria := .regla_derrotable
    , resumen := "Reforma 2025: retención automática en pago final a contratistas por obligaciones en firme con CGE, derrotada si se encuentran impugnadas."
    , funcionesAsociadas := ["retencionAutomaticaContratistaArt57_1"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Ejecutoria de resoluciones por falta de impugnación en término o por resolución definitiva."
    , funcionesAsociadas := ["resolucionEjecutoriadaArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_derrotable
    , resumen := "Rectificación de errores aritméticos o de cálculo en cualquier tiempo dentro de los plazos de caducidad y prescripción."
    , funcionesAsociadas := ["procedeRectificacionAritmeticaArt59"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Procedencia del recurso de revisión por 4 causales taxativas contra resoluciones civiles originales, excluyendo órdenes de reintegro."
    , funcionesAsociadas := ["aplicaCausalRevisionArt60"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Interposición de revisión en 60 días y calificación en 30 días; inimpugnabilidad de la negativa sin perjuicio del Art. 70."
    , funcionesAsociadas := ["plazoInterposicionRevisionArt61", "plazoCalificacionRevisionArt61", "revisionEnPlazoArt61", "calificacionRevisionEnPlazoArt61", "recurribleNegativaRevisionArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Notificación de concesión de revisión interrumpe caducidad/prescripción y suspende efectos; revisión es optativa antes del TDCA."
    , funcionesAsociadas := ["efectoConcesionRevisionArt62", "revisionEsRequisitoPrevioTDCAArt62"] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Resolución motivada de revisión en 60 días; acción contenciosa dentro de 60 días tras fallo; exigencia de ejecutoria para coactiva."
    , funcionesAsociadas := ["plazoResolucionRevisionArt63", "plazoContenciosoPostRevisionArt63", "estadoResolucionRevisionArt63", "accionPostRevisionEnPlazoArt63", "puedeIniciarCoactivaArt63"] }
  , { unidadId := "art-64"
    , categoria := .regla_determinista
    , resumen := "Causales taxativas de improcedencia de revisión: conocimiento/resolución TDCA, justicia ordinaria, >60 días o falta de fundamentación."
    , funcionesAsociadas := ["plazoMaximoRevisionArt64", "procedeRecursoRevisionArt64"] }
  , { unidadId := "art-65"
    , categoria := .regla_determinista
    , resumen := "Trámite de indicios de responsabilidad penal por peculado y enriquecimiento ilícito: remisión a Fiscalía e inhabilitación permanente tras sentencia."
    , funcionesAsociadas := ["procedimientoIRPArt65"] }
  , { unidadId := "art-66"
    , categoria := .regla_determinista
    , resumen := "Deber del jefe de UAI de comunicar inmediatamente a CGE los indicios del Art. 65."
    , funcionesAsociadas := ["deberComunicacionInmediataUAI_IRPArt66"] }
  , { unidadId := "art-66-1"
    , categoria := .regla_determinista
    , resumen := "Reforma 2024: deber de remitir a Fiscalía hallazgos de bienes en paraísos fiscales de sujetos obligados tras pedidos internacionales."
    , funcionesAsociadas := ["deberRemisionParaisosFiscalesArt66_1"] }
  , { unidadId := "art-67"
    , categoria := .regla_determinista
    , resumen := "Extensión del trámite de remisión penal del Art. 65 a otros delitos contra la administración pública."
    , funcionesAsociadas := ["remisionIRPOtrosDelitosArt67"] }
  , { unidadId := "art-68"
    , categoria := .regla_determinista
    , resumen := "Efectos civiles de sentencia penal ejecutoriada sin acusación particular y recaudación vía Art. 57."
    , funcionesAsociadas := ["efectoSentenciaPenalSinAcusacionArt68"] }
  , { unidadId := "art-69"
    , categoria := .regla_derrotable
    , resumen := "Impugnabilidad ante TDCA de resoluciones de responsabilidad, excluyendo informes de auditoría, dictámenes e IRP."
    , funcionesAsociadas := ["actoImpugnableTDCAArt69"] }
  , { unidadId := "art-70"
    , categoria := .regla_mixta
    , resumen := "Presentación de demanda contenciosa desde día siguiente a notificación con remisión procedimental a la LJCA."
    , funcionesAsociadas := ["terminoImpugnacionContenciosaArt70"] }
  , { unidadId := "art-71"
    , categoria := .regla_determinista
    , resumen := "Caducidades: 7 años para control y responsabilidades (incl. delitos constitucionales); 1 año para resolver revisión/reconsideración dejando firme la original; 3 años para declaración de electos."
    , funcionesAsociadas := ["aniosCaducidadControlArt71", "aniosCaducidadRecursoArt71", "aniosCaducidadDeclaracionElectoArt71", "facultadControlCGEVigenciaArt71", "caducidadResolucionRecursoArt71", "caducidadDeclaracionElectoArt71"] }
  , { unidadId := "art-72"
    , categoria := .regla_determinista
    , resumen := "Declaratoria obligatoria de caducidad de oficio o a petición de parte por Contralor o TDCA."
    , funcionesAsociadas := ["declaratoriaCaducidadArt72"] }
  , { unidadId := "art-73"
    , categoria := .regla_derrotable
    , resumen := "Prescripción en 10 años desde ejecutoria confirmatoria con interrupción por impugnación/revisión; imprescriptibilidad civil si deriva de sentencia penal por peculado, cohecho, concusión o enriquecimiento ilícito."
    , funcionesAsociadas := ["aniosPrescripcionCivilArt73", "obligacionCivilPrescritaArt73"] }
  , { unidadId := "art-74"
    , categoria := .regla_derrotable
    , resumen := "Interrupción de prescripción por reconocimiento o citación del auto de pago, anulada si coactiva cesa por >5 años sin suspensión judicial."
    , funcionesAsociadas := ["aniosInactividadCoactivaArt74", "interrumpePrescripcionArt74"] }
  , { unidadId := "art-75"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad administrativa culposa de funcionarios por cuya acción u omisión opere caducidad, prescripción o silencio administrativo."
    , funcionesAsociadas := ["responsabilidadPorCaducidadOPrescripcionArt75"] }
  , { unidadId := "art-76"
    , categoria := .regla_determinista
    , resumen := "Obligación de entidades públicas y privadas sujetas a control de entregar información escrita para fines de auditoría."
    , funcionesAsociadas := ["obligadoInformarAuditoriaArt76"] }
  , { unidadId := "art-76-innum-1"
    , categoria := .regla_derrotable
    , resumen := "Reforma 2026: borrado/destrucción segura en <= 30 días calendario tras conclusión y ejecutoria, prohibido si hay procesos pendientes o responsabilidades no prescritas."
    , funcionesAsociadas := ["plazoEliminacionDocClasificadoArt76_1", "debeEliminarDocClasificadoArt76_1", "fronteraArt76_1SeguridadTrazabilidad"] }
  , { unidadId := "art-77"
    , categoria := .estandar_abierto { unidadId := "art-77", conceptoIndeterminado := "Profesionalismo, oportunidad y adecuación de gestión de titulares, unidades administrativas, financiera y UAI", motivoAbstencion := "Catálogo amplio de deberes orgánicos y de gestión cualitativa.", autoridadInterprete := "Contraloría General del Estado" }
    , resumen := "Atribuciones y obligaciones específicas del titular, unidad administrativa, financiera y UAI."
    , funcionesAsociadas := [] }
  , { unidadId := "art-78"
    , categoria := .no_operativa
    , resumen := "Mandato reglamentario para describir deberes de autoridades y unidades en regulaciones de CGE."
    , funcionesAsociadas := [] }
  , { unidadId := "art-79"
    , categoria := .estandar_abierto { unidadId := "art-79", conceptoIndeterminado := "Independencia, profesionalismo, objetividad, garantías constitucionales y reserva", motivoAbstencion := "Deberes deontológicos y constitucionales de los auditores de la CGE.", autoridadInterprete := "Contraloría General del Estado" }
    , resumen := "Deberes de los servidores que intervienen en auditoría y determinación de responsabilidades."
    , funcionesAsociadas := [] }
  , { unidadId := "art-80"
    , categoria := .regla_determinista
    , resumen := "Deber de los organismos de control de informar a la CGE los actos derivados de inspección, supervisión y control."
    , funcionesAsociadas := ["deberInformarOtrosOrganismosArt80"] }
  , { unidadId := "art-81"
    , categoria := .regla_determinista
    , resumen := "Entrega irrestricta de información bancaria y término de 15 días para que SuperBancos informe la sanción ante negativa."
    , funcionesAsociadas := ["plazoSancionSuperBancosArt81", "sancionSuperBancosEnTerminoArt81", "obligadoInformarFinancieroArt81"] }
  , { unidadId := "art-82"
    , categoria := .regla_determinista
    , resumen := "Deber de personas jurídicas privadas receptoras de fondos públicos de conservar contabilidad y respaldos por 5 años."
    , funcionesAsociadas := ["aniosConservacionContabilidadArt82", "debeConservarRespaldosArt82"] }
  , { unidadId := "art-83"
    , categoria := .no_operativa
    , resumen := "Autorización al Contralor para desconcentración funcional y territorial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-84"
    , categoria := .regla_determinista
    , resumen := "Devengo de intereses a tasa máxima convencional y reglas exactas de fecha de inicio según el acto de origen."
    , funcionesAsociadas := ["inicioDevengoInteresesArt84"] }
  , { unidadId := "art-85"
    , categoria := .regla_determinista
    , resumen := "Efecto de denegación tácita por falta de expedición oportuna de resoluciones sobre impugnaciones y reconsideraciones de reintegro."
    , funcionesAsociadas := ["efectoVencimientoPlazoResolucionArt85"] }
  , { unidadId := "art-86"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad civil y penal de servidores de CGE por daños causados en ejercicio indebido del control."
    , funcionesAsociadas := ["responsabilidadServidoresCGEArt86"] }
  , { unidadId := "art-87"
    , categoria := .regla_determinista
    , resumen := "Prohibición de denominaciones 'Contraloría'/'Contralor' y reserva de 'Auditoría/Auditor Gubernamental'."
    , funcionesAsociadas := ["usoPermitidoDenominacionContraloriaArt87"] }
  , { unidadId := "art-88"
    , categoria := .regla_mixta
    , resumen := "Acceso irrestricto a pruebas, plazo de 30 días para destitución/multa subsidiaria, multa hasta 100 SMV a privadas y entrega de documentos en <= 10 días."
    , funcionesAsociadas := ["plazoDestitucionOMultaSubsidiariaArt88", "multaMaximaSMVPrivadaArt88", "plazoEntregaInfoRequeridaArt88", "entregaInfoEnPlazoArt88", "competenciaSancionObstaculoArt88", "multaPrivadaValidaArt88"] }
  , { unidadId := "art-89"
    , categoria := .regla_determinista
    , resumen := "Suscripción de informes de auditoría por jefes/directores de auditoría externa vs dictamen financiero por CPA."
    , funcionesAsociadas := ["suscriptorInformeAuditoriaArt89"] }
  , { unidadId := "art-90"
    , categoria := .regla_determinista
    , resumen := "Notificación electrónica, personal o por boleta inicia cómputo del Art. 53 al día hábil siguiente; por prensa inicia 8 días después."
    , funcionesAsociadas := ["diasEsperaPrensaArt90", "diaInicioPlazoTrasNotificacionArt90"] }
  , { unidadId := "art-91"
    , categoria := .estandar_abierto { unidadId := "art-91", conceptoIndeterminado := "Resolución en lo posible de opiniones divergentes durante el curso del examen", motivoAbstencion := "Estándar procedimental cualitativo de comunicación y constancia en informe.", autoridadInterprete := "Contraloría General del Estado" }
    , resumen := "Tratamiento de opiniones divergentes entre auditores y auditados."
    , funcionesAsociadas := [] }
  , { unidadId := "art-92"
    , categoria := .regla_determinista
    , resumen := "Aplicación inmediata, obligatoria y sancionable de recomendaciones de auditoría comunicadas."
    , funcionesAsociadas := ["caracterRecomendacionAuditoriaArt92"] }
  , { unidadId := "art-93"
    , categoria := .regla_determinista
    , resumen := "Patrocinio obligatorio por abogado en libre ejercicio sin relación con CGE e incompatibilidad de abogados de CGE."
    , funcionesAsociadas := ["patrocinioDefensaPermitidoArt93"] }
  , { unidadId := "art-94"
    , categoria := .regla_determinista
    , resumen := "Concesión de acción popular para denunciar irregularidades en administración pública y CGE."
    , funcionesAsociadas := ["accionPopularDenunciaArt94"] }
  , { unidadId := "art-95"
    , categoria := .no_operativa
    , resumen := "Cláusula habilitante reglamentaria general de la CGE."
    , funcionesAsociadas := [] }
  , { unidadId := "art-96"
    , categoria := .regla_derrotable
    , resumen := "En delegación de servicios públicos el control se dirige a la entidad delegante y no a la delegataria, salvo determinación de responsabilidades."
    , funcionesAsociadas := ["alcanceControlDelegacionArt4_96"] }
  , { unidadId := "art-97"
    , categoria := .regla_determinista
    , resumen := "Régimen de contratación propio para personas privadas del Art. 4 con normativa interna de selección y adjudicación auditable por CGE."
    , funcionesAsociadas := ["regimenContratacionPrivadasArt97"] }
  , { unidadId := "art-98"
    , categoria := .regla_determinista
    , resumen := "Examen anual de la reserva internacional de libre disponibilidad con informe al Presidente y Legislatura."
    , funcionesAsociadas := ["examenAnualReservaInternacionalArt98"] }
  , { unidadId := "art-99"
    , categoria := .no_operativa
    , resumen := "Derogatorias expresas de Títulos VI–XII de la LOAFYC y decretos supremos anteriores."
    , funcionesAsociadas := [] }
  , { unidadId := "art-100"
    , categoria := .no_operativa
    , resumen := "Veintiséis reformas concordantes a leyes sectoriales y decretos supremos históricos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Ultraactividad procesal de la LOAFYC para glosas, resoluciones y recursos en trámite a la vigencia."
    , funcionesAsociadas := ["regimenTransitorioTramiteDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .no_operativa
    , resumen := "Vigencia transitoria de reglamentos y normas internas existentes hasta su sustitución."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .no_operativa
    , resumen := "Autorización de transformación, fortalecimiento institucional y movimientos presupuestarios internos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Garantía de carrera del personal de UAI y aplicación de designaciones del Art. 14 a vacantes desde la vigencia."
    , funcionesAsociadas := ["designacionUAIEnVacantesDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .no_operativa
    , resumen := "Remisión transitoria para compras de inmuebles en el extranjero en trámite al Art. 100 num. 1."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días desde vigencia para declaración patrimonial inicial de sujetos del Art. 31 num. 9 inc. 2."
    , funcionesAsociadas := ["plazoDeclaracionInicialDT6", "declaracionInicialDT6EnPlazo"] }
  , { unidadId := "disposicion-final-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para que el Presidente de la República dicte el reglamento de la Ley."
    , funcionesAsociadas := ["plazoReglamentoDF1", "reglamentoEnPlazoDF1"] }
  , { unidadId := "disposicion-final-segunda"
    , categoria := .regla_determinista
    , resumen := "Prevalencia de ley orgánica y vigencia desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyOrganicaVigenteDesdeRO_DF2"] }
  , { unidadId := "disposicion-general-2006-44--unica"
    , categoria := .regla_determinista
    , resumen := "Garantía legal de independencia administrativa de la CGE respecto de las entidades fiscalizadas (Ley 2006-44)."
    , funcionesAsociadas := ["independenciaAdministrativaCGE_DG2006"] }
  ]

-- ============================================================================
-- 7. Cobertura exacta 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_art2_entidad_financiera_privada_excluida :
    ∀ (s : SupuestoAmbitoArt2),
      s.tipoEntidad = .entidadFinancieraPrivadaParticipacionEstatal →
      s.administraDirectamentePGE = false →
      s.supervisadaSuperBancosCOMF = true →
      sujetaControlCGEArt2 s = s.actuacionAccionistaPublico := by
  intro s hTipo hPge hSb
  unfold sujetaControlCGEArt2
  rw [hTipo, hPge, hSb]
  simp

theorem thm_art3_recursos_privados_sin_transferencia_siguen_publicos :
    ∀ (pertenece : Bool),
      esRecursoPublicoArt3 pertenece (.administradoPorEntidadPrivada false) = true := by
  intro pertenece
  cases pertenece <;> rfl

theorem thm_art4_96_delegacion_excluye_delegataria_permite_delegante :
    ∀ (existeDeleg : Bool),
      existeDeleg = true →
      alcanceControlDelegacionArt4_96 existeDeleg .empresaPrivadaDelegatariaInterna = false ∧
      alcanceControlDelegacionArt4_96 existeDeleg .gestionEntidadDelegante = true := by
  intro existeDeleg h
  subst h
  decide

theorem thm_art25_servicio_en_5_anios_sin_auditor_interno_inhabilita :
    ∀ (anios : Anios) (par : GradoParentesco) (conflicto : Bool),
      anios.valor ≤ 5 →
      puedeAuditarArt25 ⟨anios, true, false, par, conflicto⟩ = false := by
  intro anios par conflicto hAnios
  unfold puedeAuditarArt25 aniosInhabilidadAuditorArt25
  have hDec : decide (anios.valor ≤ 5) = true := decide_eq_true hAnios
  simp [hDec]

theorem thm_art26_caducidad_fatal_180_o_30 :
    ∀ (s : SupuestoAprobacionInformeArt26),
      (s.diasDesdeOrdenTrabajo.valor > 180 ∨ s.diasDesdeSuscripcionDirector.valor > 30) →
      validezAprobacionInformeArt26 s = .caducidadNulidadAbsoluta := by
  intro s h
  unfold validezAprobacionInformeArt26 plazoMaximoOrdenTrabajoAAprobacionArt26
    plazoMaximoSuscripcionAAprobacionArt26
  rcases h with h180 | h30
  · simp [h180]
  · simp [h30]

theorem thm_art41_solo_objecion_e_insistencia_escritas_relevan :
    ∀ (obj ins : Bool),
      relevoResponsabilidadPorOrdenSuperiorArt41 (ordenSuperiorArt41 obj ins) = true ↔
      (obj = true ∧ ins = true) := by
  intro obj ins
  cases obj <;> cases ins <;> decide

theorem thm_art46_multa_acotada_1_a_20_sbu :
    ∀ (m : SBU),
      1 ≤ (multaAcotadaArt46 m).cantidad ∧
      (multaAcotadaArt46 m).cantidad ≤ 20 ∧
      sancionAdminValidaArt46 (multaAcotadaArt46 m) = true := by
  intro m
  unfold multaAcotadaArt46 sancionAdminValidaArt46 enRangoInclusivo
    multaMinSBUArt46 multaMaxSBUArt46
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

theorem thm_art48_caducidad_sancion_60_dias_destitucion_o_multa :
    ∀ (dDef dRes : Dias) (dest mult : Bool),
      (dest = true ∨ mult = true) →
      dRes.valor > 60 →
      estadoProcedimientoSancionadorArt48 ⟨dDef, dRes, dest, mult⟩ = .vencidoCaducadoNulo := by
  intro dDef dRes dest mult hSanc h60
  unfold estadoProcedimientoSancionadorArt48 plazoDefensaAdminArt48 plazoResolucionAdminArt48
  rcases hSanc with hD | hM
  · subst hD
    simp only [Bool.true_or, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    split <;> simp_all
  · subst hM
    simp only [Bool.or_true, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    split <;> simp_all

theorem thm_art56_caducidad_civil_180_dias :
    ∀ (d : Dias),
      d.valor > 180 →
      estadoResolucionCivilArt56 d = .vencidoCaducadoNulo := by
  intro d hd
  unfold estadoResolucionCivilArt56 dentroDePlazoDias plazoResolucionCivilArt56
  have hFalse : decide (d.valor ≤ 180) = false := decide_eq_false (by omega)
  simp [hFalse]

theorem thm_art57_1_obligacion_impugnada_impide_retencion :
    retencionAutomaticaContratistaArt57_1 .obligacionImpugnadaEnSede = none ∧
    ∀ (m : DolaresUSD), retencionAutomaticaContratistaArt57_1 (.obligacionEnFirme m) = some m := by
  refine ⟨rfl, ?_⟩
  intro m
  rfl

theorem thm_art71_vs_art73_asimetria_peculado :
    ∀ (anios : Anios),
      anios.valor > 7 →
      facultadControlCGEVigenciaArt71 anios true = false ∧
      obligacionCivilPrescritaArt73 anios true false = false := by
  intro anios h7
  unfold facultadControlCGEVigenciaArt71 aniosCaducidadControlArt71 obligacionCivilPrescritaArt73
  have hF : decide (anios.valor ≤ 7) = false := decide_eq_false (by omega)
  exact ⟨hF, rfl⟩

/-- Tensión normativa formalizada (Art. 63/85 vs Art. 71 inc. 3): vencidos los 60 días
    para resolver el recurso de revisión ya opera la denegación tácita (Art. 85),
    mientras la facultad resolutoria de la CGE no caduca hasta transcurrido 1 año (Art. 71 inc. 3),
    momento en que la resolución original queda firme. -/
theorem thm_art63_85_vs_art71_brecha_denegacion_vs_firmeza :
    ∀ (dias : Dias),
      dias.valor > 60 →
      estadoResolucionRevisionArt63 dias = .denegacionTacita ∧
      caducidadResolucionRecursoArt71 ⟨0⟩ false = false ∧
      caducidadResolucionRecursoArt71 ⟨1⟩ false = true := by
  intro dias h60
  unfold estadoResolucionRevisionArt63 dentroDePlazoDias plazoResolucionRevisionArt63
    caducidadResolucionRecursoArt71 aniosCaducidadRecursoArt71
  have hF : decide (dias.valor ≤ 60) = false := decide_eq_false (by omega)
  refine ⟨by simp [hF], by decide, by decide⟩

theorem thm_art74_coactiva_inactiva_mas_5_anios_no_interrumpe :
    ∀ (anios : Anios),
      anios.valor > 5 →
      interrumpePrescripcionArt74 false true anios false = false := by
  intro anios h5
  unfold interrumpePrescripcionArt74 aniosInactividadCoactivaArt74
  have hF : decide (anios.valor ≤ 5) = false := decide_eq_false (by omega)
  simp [hF]

theorem thm_art76_1_proceso_pendiente_prohibe_eliminacion :
    ∀ (concl : Bool) (d : Dias) (noPresc : Bool),
      debeEliminarDocClasificadoArt76_1 concl d true noPresc = false := by
  intro concl d noPresc
  unfold debeEliminarDocClasificadoArt76_1
  simp

-- ============================================================================
-- 8. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Ámbito Arts. 2, 3, 4, 6, 11, 12, 14, 15
    esEntidadSectorPublicoArt2 .institucionPublica225 = true ∧
    esEntidadSectorPublicoArt2 .personaPrivadaConRecursosPublicos211 = false ∧
    sujetaControlCGEArt2 ⟨.entidadFinancieraPrivadaParticipacionEstatal, false, true, false⟩ = false ∧
    sujetaControlCGEArt2 ⟨.entidadFinancieraPrivadaParticipacionEstatal, false, true, true⟩ = true ∧
    calidadRecursoPublicoArt3 (.administradoPorEntidadPrivada true) = false ∧
    sometidaControlPrivadoArt4 true ⟨1⟩ = true ∧
    ejecutorControlSistemaArt6 false true = .controlExternoCGE ∧
    cumpleControlesBasicosInternosArt11 true true true true true true = true ∧
    responsableControlInternoArt12 .posterior = .unidadAuditoriaInterna ∧
    dependenciaYFinanciamientoUAIArt14 .gobiernoAutonomoDescentralizado = .contraloriaGeneralEstado ∧
    requisitosJefeUAIArt14 true true = true ∧
    auditorInternoIndependienteArt15 false = true ∧
    -- Art. 16 (mes 8/9/10 y día 29/30/31) y Art. 17 (7/8/9 días)
    planAnualUAIEnPlazoArt16 8 31 = true ∧
    planAnualUAIEnPlazoArt16 9 29 = true ∧
    planAnualUAIEnPlazoArt16 9 30 = true ∧
    planAnualUAIEnPlazoArt16 9 31 = false ∧
    planAnualUAIEnPlazoArt16 10 1 = false ∧
    envioInformeUAIEnPlazoArt17 ⟨7⟩ = true ∧
    envioInformeUAIEnPlazoArt17 ⟨8⟩ = true ∧
    envioInformeUAIEnPlazoArt17 ⟨9⟩ = false ∧
    -- Arts. 18, 19-21, 22, 23-1, 23-2, 28, 29, 32-1, 33, 35, 36, 37, 38, 39
    auditoriaExternaPuedeModificarResolucionArt18 true = false ∧
    objetoInformeModalidadArt19_20_21 .auditoriaFinanciera = .informeProfesionalConOpinionFinanciera ∧
    objetoInformeModalidadArt19_20_21 .auditoriaGestion = .informeAmplioSinOpinionProfesional ∧
    facultadAuditoriaImpactoAmbientalArt22 true = true ∧
    efectoRecomendacionForensePreventivaArt23_1 true = true ∧
    procedeAuditoriaForenseDetectivaArt23_2 true = true ∧
    modalidadContratacionAuditoriaPrivadaArt28 false true = .contratadaPorCGE ∧
    requiereAprobacionArt26 true = true ∧
    naturalezaJuridicaCGEArt29 true = true ∧
    contralorPuedeIntegrarOrganismoArt32Innum1 true = false ∧
    subrogaContralorArt33 true = true ∧
    esCargoLibreRemocionCGEArt35 .subcontralor = true ∧
    esCargoLibreRemocionCGEArt35 .servidorCarreraAdministrativa = false ∧
    delegacionAtribucionesValidaArt36 ⟨true, false, false⟩ = true ∧
    responsabilidadDelegadoExcesoArt36 ⟨true, false, true⟩ = true ∧
    impugnableViaContenciosaPersonalArt37 true = true ∧
    presuncionLegalidadOperacionesArt38 false = true ∧
    potestadExclusivaResponsabilidadesArt39 true true true = true := by
  decide

example :
    -- Parentesco común 4C/2A (Arts. 25, 31.9, 34.a): fronteras 1..4 y 1..2
    esParienteInhabilitante4Cons2Afin (.consanguinidad 1) = true ∧
    esParienteInhabilitante4Cons2Afin (.consanguinidad 3) = true ∧
    esParienteInhabilitante4Cons2Afin (.consanguinidad 4) = true ∧
    esParienteInhabilitante4Cons2Afin (.consanguinidad 5) = false ∧
    esParienteInhabilitante4Cons2Afin (.afinidad 1) = true ∧
    esParienteInhabilitante4Cons2Afin (.afinidad 2) = true ∧
    esParienteInhabilitante4Cons2Afin (.afinidad 3) = false ∧
    esParienteInhabilitante4Cons2Afin .conyuge = true ∧
    esParienteInhabilitante4Cons2Afin .sinParentesco = false ∧
    inhabilitadoParaContralorArt34 ⟨.consanguinidad 4, false, false, false, false⟩ = true ∧
    inhabilitadoParaContralorArt34 ⟨.consanguinidad 5, false, false, false, false⟩ = false ∧
    -- Art. 25 (4/5/6 años)
    puedeAuditarArt25 ⟨⟨4⟩, true, false, .sinParentesco, false⟩ = false ∧
    puedeAuditarArt25 ⟨⟨5⟩, true, false, .sinParentesco, false⟩ = false ∧
    puedeAuditarArt25 ⟨⟨6⟩, true, false, .sinParentesco, false⟩ = true ∧
    puedeAuditarArt25 ⟨⟨5⟩, true, true, .sinParentesco, false⟩ = true ∧
    -- Art. 26 (179/180/181 y 29/30/31 días)
    validezAprobacionInformeArt26 ⟨⟨179⟩, ⟨29⟩, true⟩ = .validoEnPlazo ∧
    validezAprobacionInformeArt26 ⟨⟨180⟩, ⟨30⟩, true⟩ = .validoEnPlazo ∧
    validezAprobacionInformeArt26 ⟨⟨181⟩, ⟨30⟩, true⟩ = .caducidadNulidadAbsoluta ∧
    validezAprobacionInformeArt26 ⟨⟨180⟩, ⟨31⟩, true⟩ = .caducidadNulidadAbsoluta ∧
    -- Art. 31.9 (1/2/3 años) y Art. 31.33 (39/40/41 USD)
    declaracionPatrimonialPeriodicaRequeridaArt31_9 ⟨1⟩ false = false ∧
    declaracionPatrimonialPeriodicaRequeridaArt31_9 ⟨2⟩ false = true ∧
    declaracionPatrimonialPeriodicaRequeridaArt31_9 ⟨3⟩ false = true ∧
    procedeBajaTituloCreditoArt31_33 true ⟨39⟩ = true ∧
    procedeBajaTituloCreditoArt31_33 true ⟨40⟩ = true ∧
    procedeBajaTituloCreditoArt31_33 true ⟨41⟩ = false := by
  decide

example :
    -- Arts. 41, 43, 44 (1/2/3 coautores), 45, 46 (1..20 SBU), 47 (10..500 USD)
    responsabilidadRecaeEnSuperiorArt41 true true = true ∧
    responsabilidadRecaeEnSuperiorArt41 true false = false ∧
    ordenPrelacionPagoIndebidoArt43 .beneficiarioPagoIndebido = true ∧
    ordenPrelacionPagoIndebidoArt43 .servidorCulposoSubsidiario = false ∧
    hayResponsabilidadSolidariaArt44 1 = false ∧
    hayResponsabilidadSolidariaArt44 2 = true ∧
    hayResponsabilidadSolidariaArt44 3 = true ∧
    configuraRespAdminCulposaArt45 .incumplimientoLOTAIP true = true ∧
    sancionAdminValidaArt46 ⟨0⟩ = false ∧
    sancionAdminValidaArt46 ⟨1⟩ = true ∧
    sancionAdminValidaArt46 ⟨2⟩ = true ∧
    sancionAdminValidaArt46 ⟨19⟩ = true ∧
    sancionAdminValidaArt46 ⟨20⟩ = true ∧
    sancionAdminValidaArt46 ⟨21⟩ = false ∧
    multaTerceroValidaArt47 ⟨9⟩ true = false ∧
    multaTerceroValidaArt47 ⟨10⟩ true = true ∧
    multaTerceroValidaArt47 ⟨11⟩ true = true ∧
    multaTerceroValidaArt47 ⟨499⟩ true = true ∧
    multaTerceroValidaArt47 ⟨500⟩ true = true ∧
    multaTerceroValidaArt47 ⟨501⟩ true = false ∧
    -- Art. 48 (29/30/31 y 59/60/61 días), Art. 49 (29/30/31 días), Arts. 50-51
    estadoProcedimientoSancionadorArt48 ⟨⟨29⟩, ⟨59⟩, true, false⟩ = .enPlazo ∧
    estadoProcedimientoSancionadorArt48 ⟨⟨30⟩, ⟨60⟩, true, false⟩ = .enPlazo ∧
    estadoProcedimientoSancionadorArt48 ⟨⟨31⟩, ⟨60⟩, true, false⟩ = .vencidoCaducadoNulo ∧
    estadoProcedimientoSancionadorArt48 ⟨⟨30⟩, ⟨61⟩, false, true⟩ = .vencidoCaducadoNulo ∧
    competenciaEjecucionSancionArt48 false false false = .autoridadNominadoraEntidad ∧
    competenciaEjecucionSancionArt48 true false false = .contraloriaDirectamente ∧
    impugnacionDestitucionEnTerminoArt49 ⟨29⟩ = true ∧
    impugnacionDestitucionEnTerminoArt49 ⟨30⟩ = true ∧
    impugnacionDestitucionEnTerminoArt49 ⟨31⟩ = false ∧
    sancionAdminEnervaPenalArt50 true = false ∧
    recaudadorMultaArt51 true = .entidadMedianteRetencionOCoactiva ∧
    recaudadorMultaArt51 false = .organismoRentasTituloCredito := by
  decide

example :
    -- Arts. 53 (59/60/61; 89/90/91; 29/30/31), 54, 56 (179/180/181), 57-64 (59/60/61; 29/30/31)
    estadoContestacionGlosaArt53 ⟨59⟩ = true ∧
    estadoContestacionGlosaArt53 ⟨60⟩ = true ∧
    estadoContestacionGlosaArt53 ⟨61⟩ = false ∧
    estadoOrdenReintegroArt53 ⟨89⟩ false ⟨0⟩ = .enPlazo ∧
    estadoOrdenReintegroArt53 ⟨90⟩ false ⟨0⟩ = .enPlazo ∧
    estadoOrdenReintegroArt53 ⟨91⟩ false ⟨0⟩ = .vencidoCaducadoNulo ∧
    estadoOrdenReintegroArt53 ⟨90⟩ true ⟨29⟩ = .enPlazo ∧
    estadoOrdenReintegroArt53 ⟨90⟩ true ⟨30⟩ = .enPlazo ∧
    estadoOrdenReintegroArt53 ⟨90⟩ true ⟨31⟩ = .denegacionTacita ∧
    alcanceResponsabilidadContratacionArt54 true false = true ∧
    estadoResolucionCivilArt56 ⟨179⟩ = .enPlazo ∧
    estadoResolucionCivilArt56 ⟨180⟩ = .enPlazo ∧
    estadoResolucionCivilArt56 ⟨181⟩ = .vencidoCaducadoNulo ∧
    competenciaCoactivaExclusivaCGEArt57 true = true ∧
    resolucionEjecutoriadaArt58 true false = true ∧
    procedeRectificacionAritmeticaArt59 true true = true ∧
    aplicaCausalRevisionArt60 false .errorEvidenteHechoODerecho = true ∧
    aplicaCausalRevisionArt60 true .errorEvidenteHechoODerecho = false ∧
    revisionEnPlazoArt61 ⟨59⟩ = true ∧
    revisionEnPlazoArt61 ⟨60⟩ = true ∧
    revisionEnPlazoArt61 ⟨61⟩ = false ∧
    calificacionRevisionEnPlazoArt61 ⟨29⟩ = true ∧
    calificacionRevisionEnPlazoArt61 ⟨30⟩ = true ∧
    calificacionRevisionEnPlazoArt61 ⟨31⟩ = false ∧
    recurribleNegativaRevisionArt61 = false ∧
    efectoConcesionRevisionArt62 true = true ∧
    revisionEsRequisitoPrevioTDCAArt62 = false ∧
    estadoResolucionRevisionArt63 ⟨59⟩ = .enPlazo ∧
    estadoResolucionRevisionArt63 ⟨60⟩ = .enPlazo ∧
    estadoResolucionRevisionArt63 ⟨61⟩ = .denegacionTacita ∧
    accionPostRevisionEnPlazoArt63 ⟨59⟩ = true ∧
    accionPostRevisionEnPlazoArt63 ⟨60⟩ = true ∧
    accionPostRevisionEnPlazoArt63 ⟨61⟩ = false ∧
    puedeIniciarCoactivaArt63 true true = true ∧
    procedeRecursoRevisionArt64 .ninguno ⟨59⟩ = true ∧
    procedeRecursoRevisionArt64 .ninguno ⟨60⟩ = true ∧
    procedeRecursoRevisionArt64 .ninguno ⟨61⟩ = false := by
  decide

example :
    -- Arts. 65-75 (IRP, TDCA, 7/1/3/10/5 años)
    procedimientoIRPArt65 true true = true ∧
    deberComunicacionInmediataUAI_IRPArt66 true = true ∧
    deberRemisionParaisosFiscalesArt66_1 true true true true = true ∧
    remisionIRPOtrosDelitosArt67 true = true ∧
    efectoSentenciaPenalSinAcusacionArt68 true = true ∧
    actoImpugnableTDCAArt69 .resolucionResponsabilidadAdminOCivil = true ∧
    actoImpugnableTDCAArt69 .informeAuditoriaOExamenEspecial = false ∧
    terminoImpugnacionContenciosaArt70 true = true ∧
    facultadControlCGEVigenciaArt71 ⟨6⟩ true = true ∧
    facultadControlCGEVigenciaArt71 ⟨7⟩ true = true ∧
    facultadControlCGEVigenciaArt71 ⟨8⟩ true = false ∧
    caducidadResolucionRecursoArt71 ⟨0⟩ false = false ∧
    caducidadResolucionRecursoArt71 ⟨1⟩ false = true ∧
    caducidadResolucionRecursoArt71 ⟨2⟩ false = true ∧
    caducidadDeclaracionElectoArt71 ⟨2⟩ = false ∧
    caducidadDeclaracionElectoArt71 ⟨3⟩ = false ∧
    caducidadDeclaracionElectoArt71 ⟨4⟩ = true ∧
    declaratoriaCaducidadArt72 true = true ∧
    obligacionCivilPrescritaArt73 ⟨9⟩ false false = false ∧
    obligacionCivilPrescritaArt73 ⟨10⟩ false false = true ∧
    obligacionCivilPrescritaArt73 ⟨11⟩ false false = true ∧
    interrumpePrescripcionArt74 false true ⟨4⟩ false = true ∧
    interrumpePrescripcionArt74 false true ⟨5⟩ false = true ∧
    interrumpePrescripcionArt74 false true ⟨6⟩ false = false ∧
    responsabilidadPorCaducidadOPrescripcionArt75 true false false = true := by
  decide

example :
    -- Arts. 76-98, DT, DF, DG2006 (30d, 15d, 5a, 30d/100SMV/10d, 8d, 30d, 90d)
    obligadoInformarAuditoriaArt76 true = true ∧
    debeEliminarDocClasificadoArt76_1 true ⟨29⟩ false false = true ∧
    debeEliminarDocClasificadoArt76_1 true ⟨30⟩ false false = true ∧
    debeEliminarDocClasificadoArt76_1 true ⟨31⟩ false false = false ∧
    deberInformarOtrosOrganismosArt80 true = true ∧
    sancionSuperBancosEnTerminoArt81 ⟨14⟩ = true ∧
    sancionSuperBancosEnTerminoArt81 ⟨15⟩ = true ∧
    sancionSuperBancosEnTerminoArt81 ⟨16⟩ = false ∧
    obligadoInformarFinancieroArt81 true = true ∧
    debeConservarRespaldosArt82 true ⟨4⟩ = true ∧
    debeConservarRespaldosArt82 true ⟨5⟩ = true ∧
    debeConservarRespaldosArt82 true ⟨6⟩ = false ∧
    inicioDevengoInteresesArt84 .pagoIndebido = .fechaDesembolsoPagoIndebido ∧
    efectoVencimientoPlazoResolucionArt85 true = .denegacionTacita ∧
    responsabilidadServidoresCGEArt86 true = true ∧
    usoPermitidoDenominacionContraloriaArt87 false false = false ∧
    entregaInfoEnPlazoArt88 ⟨9⟩ = true ∧
    entregaInfoEnPlazoArt88 ⟨10⟩ = true ∧
    entregaInfoEnPlazoArt88 ⟨11⟩ = false ∧
    competenciaSancionObstaculoArt88 ⟨29⟩ = .autoridadNominadoraEntidad ∧
    competenciaSancionObstaculoArt88 ⟨30⟩ = .autoridadNominadoraEntidad ∧
    competenciaSancionObstaculoArt88 ⟨31⟩ = .contraloriaDirectamente ∧
    multaPrivadaValidaArt88 ⟨99⟩ = true ∧
    multaPrivadaValidaArt88 ⟨100⟩ = true ∧
    multaPrivadaValidaArt88 ⟨101⟩ = false ∧
    suscriptorInformeAuditoriaArt89 true = true ∧
    diaInicioPlazoTrasNotificacionArt90 .publicacionPorPrensa ⟨10⟩ = ⟨18⟩ ∧
    caracterRecomendacionAuditoriaArt92 true = true ∧
    patrocinioDefensaPermitidoArt93 true true = true ∧
    accionPopularDenunciaArt94 true = true ∧
    regimenContratacionPrivadasArt97 true = true ∧
    examenAnualReservaInternacionalArt98 true = true ∧
    regimenTransitorioTramiteDT1 true = true ∧
    designacionUAIEnVacantesDT4 true = true ∧
    declaracionInicialDT6EnPlazo ⟨29⟩ = true ∧
    declaracionInicialDT6EnPlazo ⟨30⟩ = true ∧
    declaracionInicialDT6EnPlazo ⟨31⟩ = false ∧
    reglamentoEnPlazoDF1 ⟨89⟩ = true ∧
    reglamentoEnPlazoDF1 ⟨90⟩ = true ∧
    reglamentoEnPlazoDF1 ⟨91⟩ = false ∧
    leyOrganicaVigenteDesdeRO_DF2 true ⟨100⟩ ⟨100⟩ = true ∧
    independenciaAdministrativaCGE_DG2006 false = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ContraloriaGeneralDelEstado
