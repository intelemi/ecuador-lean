import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque02

Formalización granular integral de las 105 unidades del Bloque02 del
**Código de la Niñez y Adolescencia** (`codigo-de-la-ninez-y-adolescencia`,
`art-105` a `art-178`, excluyendo `art-106` formalizado en el módulo padre):
- Patria potestad: contenido, reconocimiento, conflicto de intereses, autorización
  de salida del país (modulado CC 71-23-IN/26, 15 días), limitación, suspensión (>6 meses),
  privación (>6 meses / parientes 3er grado), pobreza y migración (4to grado), legitimación,
  medidas de protección y restitución (Arts. 105–117)
- Tenencia y derecho a visitas: cambio, apremio y allanamiento sin fuero, retorno
  internacional, regulación, violencia, extensión hasta 4to grado colateral y retención
  indebida (Arts. 118–125)
- Derecho de alimentos (innumerados 1–45): naturaleza, 9 rubros, caracteres, titulares
  (hasta 21 años por estudios, discapacidad), obligados subsidiarios, legitimación (>15 años),
  prueba de ADN, pago dentro de los 5 primeros días, tabla mínima e indexación al 15 de
  enero / 31 de enero, beneficios adicionales (2 pensiones + 5 % utilidades), retención 48 h
  (2x/3x), mora de 2+ pensiones, apremios reales (modulado CC 012-17-SIN-CC), privilegio de
  primera clase, interés BCE, extinción, sanción a jueces (30–45 días) y 14 unidades derogadas
- Alimentos de la mujer embarazada (12 meses lactancia/post-pérdida) (Arts. 148–150)
- Adopción nacional: adopción plena, 12 principios, irrevocabilidad, prohibición de lucro,
  unidad fraterna, edad (<18 / excepción 18–21), adoptabilidad (3er grado, 10 días),
  trámite por consentimiento (3/3/15/10 días), requisitos de adoptantes (>25, brecha 14–45 /
  10–45, >3 años pareja), tutor, consentimientos, asesoramiento (10 días), fase administrativa
  (UTE 45 días, vigencia idoneidad 2 años, subsanación 10 días, Comité 3 miembros,
  emparentamiento 40 días), fase judicial (inscripción 3 días, nulidad 2 años) (Arts. 151–178).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-la-ninez-y-adolescencia"
def codigoPadre : String := "CodigoNinezAdolescencia"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-105", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-113"
  , "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120", "art-121"
  , "art-122", "art-123", "art-124", "art-125"
  , "art-125-innum-1", "art-125-innum-2", "art-125-innum-3", "art-125-innum-4"
  , "art-125-innum-5", "art-125-innum-6", "art-125-innum-7", "art-125-innum-8"
  , "art-125-innum-9", "art-125-innum-10", "art-125-innum-11", "art-125-innum-12"
  , "art-125-innum-13", "art-125-innum-14", "art-125-innum-15", "art-125-innum-16"
  , "art-125-innum-17", "art-125-innum-18", "art-125-innum-19", "art-125-innum-20"
  , "art-125-innum-21", "art-125-innum-22", "art-125-innum-23", "art-125-innum-24"
  , "art-125-innum-25", "art-125-innum-26", "art-125-innum-27", "art-125-innum-28"
  , "art-125-innum-29", "art-125-innum-30", "art-125-innum-31", "art-125-innum-32"
  , "art-125-innum-33", "art-125-innum-34", "art-125-innum-35", "art-125-innum-36"
  , "art-125-innum-37", "art-125-innum-38", "art-125-innum-39", "art-125-innum-40"
  , "art-125-innum-41", "art-125-innum-42", "art-125-innum-43", "art-125-innum-44"
  , "art-125-innum-45"
  , "art-148", "art-149", "art-150", "art-151", "art-152", "art-153", "art-154"
  , "art-155", "art-156", "art-157", "art-158", "art-158-1", "art-158-2", "art-158-3"
  , "art-158-4", "art-158-5", "art-159", "art-160", "art-161", "art-162", "art-163"
  , "art-164", "art-165", "art-166", "art-167", "art-168", "art-168-1", "art-168-2"
  , "art-168-3", "art-168-4", "art-169", "art-170", "art-171", "art-172", "art-173"
  , "art-174", "art-175", "art-176", "art-177", "art-178"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive DeberPatriaPotestadArt105 where
  | cuidado
  | educacion
  | desarrolloIntegral
  | defensaDerechosYGarantias
  deriving DecidableEq, Repr, BEq

inductive RepresentanteEnConflictoArt108 where
  | ambosProgenitores
  | progenitorSinConflicto
  | curadorEspecialJudicial
  deriving DecidableEq, Repr, BEq

inductive ModalidadViajeExteriorArt109 where
  | conAmbosProgenitores
  | conUnProgenitor
  | soloOConTerceros
  deriving DecidableEq, Repr, BEq

inductive CausalSuspensionPatriaPotestadArt112 where
  | ausenciaInjustificada
  | maltratoNoPrivativo
  | interdiccionJudicial
  | privacionLibertadEjecutoriada
  | alcoholismoODrogodependencia
  | incitacionActosIntegridad
  deriving DecidableEq, Repr, BEq

inductive EjercicioTrasSuspensionArt112 where
  | otroProgenitorNoInhabilitado
  | tutorDesignado
  deriving DecidableEq, Repr, BEq

inductive CausalPrivacionPatriaPotestadArt113 where
  | maltratoGraveOReiterado
  | atentadoIntegridadSexualOReproductiva
  | explotacionSexualLaboralEconomica
  | interdiccionPorDemencia
  | faltaInteresManifiesta
  | incumplimientoGraveDeberes
  | induccionMendicidad
  | modificacionSexoBiologicoNoIntersexual
  | reinsercionFamiliarFallida
  deriving DecidableEq, Repr, BEq

inductive SolicitanteMedidaPatriaPotestadArt115 where
  | progenitorNoAfectado
  | parienteConsanguineo (grado : Nat)
  | juntaCantonalProteccion
  | representanteEntidadAtencion
  | terceroSinLegitimacion
  deriving DecidableEq, Repr, BEq

inductive RegimenVisitasViolenciaArt122 where
  | visitasRegulares
  | visitasDirigidas
  | visitasNegadasPorGravedad
  deriving DecidableEq, Repr, BEq

inductive RubroNecesidadBasicaArt125_2 where
  | alimentacionNutritiva
  | saludIntegral
  | educacion
  | cuidado
  | vestuarioAdecuado
  | viviendaSegura
  | transporte
  | culturaRecreacionDeportes
  | rehabilitacionYAyudasTecnicas
  deriving DecidableEq, Repr, BEq

inductive TitularAlimentosArt125_4 where
  | ninoNinaOAdolescente (emancipadoConIngresosPropios : Bool)
  | adultoEstudios (edadAnios : Nat) (cursaEstudiosYCareceRecursos : Bool)
  | personaConDiscapacidad (certificadoDiscapacidadImposibilita : Bool)
  deriving DecidableEq, Repr, BEq

inductive TipoObligadoAlimentosArt125_5 where
  | progenitorPrincipal
  | abueloSubsidiario (discapacitado : Bool)
  | hermanoSubsidiario (edadAnios : Nat) (esTitularAlimentos discapacitado : Bool)
  | tioSubsidiario (discapacitado : Bool)
  deriving DecidableEq, Repr, BEq

inductive TipoPeticionAlimentariaArt125_8 where
  | fijacionInicial
  | aumentoPension
  | reduccionPension
  deriving DecidableEq, Repr, BEq

inductive MomentoExigibilidadArt125_8 where
  | desdePresentacionDemandaOIncidente
  | desdeResolucionQueDeclara
  deriving DecidableEq, Repr, BEq

inductive ResultadoADNArt125_10 where
  | negativaDemandadoSinCarenciaRecursos
  | positivoConfirmado
  | negativaConCarenciaRecursosComprobada
  | negativoExcluyente
  deriving DecidableEq, Repr, BEq

inductive EfectoADNArt125_10 where
  | presuncionFiliacionYPensionProvisional
  | declaratoriaFiliacionYPensionDefinitiva
  | examenGratuitoMSP
  | descarteFiliacion
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionAlimentosArt125_32 where
  | muerteTitularDerecho
  | muerteTodosObligados
  | desaparicionTodasCircunstancias
  deriving DecidableEq, Repr, BEq

inductive PrincipioAdopcionArt153 where
  | interesSuperiorPrevalente
  | subsidiariedadFrenteFamiliaBiologica
  | prioridadNacionalSobreInternacional
  | parejaHeterosexualOPersonaSinPareja
  | preferenciaFamiliaOrigenTercerGrado
  | escuchaNNAYConsentimientoAdolescente
  | derechoConocerOrigenes
  | idoneidadCandidatos
  | preparacionAdecuada
  | preferenciaPropiaCultura
  | celeridadYEficacia
  | acompanamientoYEstabilidad
  deriving DecidableEq, Repr, BEq

inductive ExcepcionEdadAdultoArt157 where
  | sinExcepcion
  | parienteConsanguineo (grado : Nat)
  | acogimientoFamiliar (anios : Anios)
  | integracionDesdeNinez
  | integracionDesdeAdolescencia (anios : Anios)
  | hijoDelConyuge
  deriving DecidableEq, Repr, BEq

inductive OrganismoFaseAdministrativaArt167 where
  | unidadTecnicaAdopciones
  | comiteAsignacionFamiliar
  deriving DecidableEq, Repr, BEq

inductive EfectoNoAceptacionArt172 where
  | aceptada
  | rechazoMotivadoSinSancion
  | eliminacionRegistroPorDiscriminacion
  deriving DecidableEq, Repr, BEq

inductive CausalNulidadAdopcionArt177 where
  | falsedadInformesODocumentos
  | inobservanciaEdadAdoptado
  | faltaRequisitosAdoptante
  | omisionOVicioConsentimientos
  | incumplimientoCuentasTutor
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 105 CONA: contenido integral de deberes y derechos de la patria potestad. -/
def patriaPotestadComprendeDeberArt105 (d : DeberPatriaPotestadArt105) (hijoEmancipado : Bool) : Bool :=
  match d with
  | .cuidado => !hijoEmancipado
  | .educacion => !hijoEmancipado
  | .desarrolloIntegral => !hijoEmancipado
  | .defensaDerechosYGarantias => !hijoEmancipado

/-- Art. 107 CONA: el reconocimiento posterior confiere derecho al ejercicio de la patria potestad. -/
def ejercicioPatriaPotestadPorReconocimientoArt107
    (reconocimientoPosterior privadoOSuspendido : Bool) : Bool :=
  reconocimientoPosterior && !privadoOSuspendido

/-- Art. 108 CONA: suspensión de representación legal ante intereses contrapuestos. -/
def determinarRepresentanteLegalArt108
    (conflictoProgenitorA conflictoProgenitorB : Bool) : RepresentanteEnConflictoArt108 :=
  if conflictoProgenitorA && conflictoProgenitorB then .curadorEspecialJudicial
  else if conflictoProgenitorA || conflictoProgenitorB then .progenitorSinConflicto
  else .ambosProgenitores

/-- Art. 109 CONA: requisitos de autorización de salida del país según compañía. -/
def autorizacionSalidaPaisValidaArt109
    (modalidad : ModalidadViajeExteriorArt109)
    (autorizacionOtroProgenitor otroPrivadoPatriaPotestad autorizacionAmbos autorizacionJudicial : Bool)
    (constaMotivoTiempoResidencia notificadoMinisterioInterior : Bool) : Bool :=
  match modalidad with
  | .conAmbosProgenitores => true
  | .conUnProgenitor =>
    autorizacionOtroProgenitor || otroPrivadoPatriaPotestad || autorizacionJudicial
  | .soloOConTerceros =>
    let permisoSuficiente :=
      autorizacionAmbos || (otroPrivadoPatriaPotestad && autorizacionOtroProgenitor) || autorizacionJudicial
    permisoSuficiente && constaMotivoTiempoResidencia && notificadoMinisterioInterior

/-- Art. 110 CONA (modulado CC 71-23-IN/26): autorización ante Juez o Notario;
    en negativa, ausencia o incapacidad, el Juez resuelve en plazo no mayor de 15 días. -/
def plazoAutorizacionJudicialSalidaDiasArt110 : Dias := ⟨15⟩

def autorizacionSalidaAnteAutoridadValidaArt110
    (anteJuezONotario casoContencioso : Bool) (diasResolucionJudicial : Dias) : Bool :=
  if !casoContencioso then anteJuezONotario
  else anteJuezONotario && decide (diasResolucionJudicial.valor ≤ plazoAutorizacionJudicialSalidaDiasArt110.valor)

/-- Art. 112 CONA: suspensión judicial de patria potestad (ausencia injustificada > 6 meses)
    y ejercicio residual por el otro progenitor o tutor. -/
def umbralAusenciaSuspensionMesesArt112 : Meses := ⟨6⟩

def procedeSuspensionPatriaPotestadArt112
    (causal : CausalSuspensionPatriaPotestadArt112) (mesesAusencia : Meses) (peligroDesarrollo : Bool) : Bool :=
  match causal with
  | .ausenciaInjustificada => decide (mesesAusencia.valor > umbralAusenciaSuspensionMesesArt112.valor)
  | .alcoholismoODrogodependencia => peligroDesarrollo
  | .maltratoNoPrivativo => true
  | .interdiccionJudicial => true
  | .privacionLibertadEjecutoriada => true
  | .incitacionActosIntegridad => true

def quienEjerceTrasSuspensionArt112 (otroProgenitorInhabilitado : Bool) : EjercicioTrasSuspensionArt112 :=
  if otroProgenitorInhabilitado then .tutorDesignado
  else .otroProgenitorNoInhabilitado

/-- Art. 113 CONA: privación de patria potestad (falta de interés > 6 meses, excepción
    intersexual en numeral 8) y adoptabilidad cuando no hay parientes hasta 3er grado. -/
def umbralDesinteresPrivacionMesesArt113 : Meses := ⟨6⟩
def gradoParientesTutelaArt113 : Nat := 3

def procedePrivacionPatriaPotestadArt113
    (causal : CausalPrivacionPatriaPotestadArt113)
    (mesesDesinteres : Meses) (esIntervencionIntersexualNecesaria : Bool) : Bool :=
  match causal with
  | .faltaInteresManifiesta => decide (mesesDesinteres.valor > umbralDesinteresPrivacionMesesArt113.valor)
  | .modificacionSexoBiologicoNoIntersexual => !esIntervencionIntersexualNecesaria
  | _ => true

def procedeAdoptabilidadTrasPrivacionArt113
    (ambosOUnicoPrivados existeParienteIdoneoHastaGrado : Bool) (gradoPariente : Nat) : Bool :=
  let hayParienteEnGrado := existeParienteIdoneoHastaGrado && (gradoPariente ≥ 1 && gradoPariente ≤ gradoParientesTutelaArt113)
  ambosOUnicoPrivados && !hayParienteEnGrado

/-- Art. 114 CONA: pobreza o migración por necesidades económicas no justifican limitación
    ni privación; en migración al cuidado de pariente en línea recta o hasta 4to grado
    colateral, solo procede suspensión para tutela. -/
def maxGradoColateralMigracionArt114 : Nat := 4

def medidaPermitidaPorPobrezaOMigracionArt114
    (esMigracionEconomica esParienteLineaRecta : Bool) (gradoColateral : Nat)
    (esPrivacionOLimitacion esSuspensionParaTutela : Bool) : Bool :=
  if esPrivacionOLimitacion then false
  else if !esMigracionEconomica then false
  else
    let parienteHabilitado := esParienteLineaRecta || (gradoColateral ≥ 1 && gradoColateral ≤ maxGradoColateralMigracionArt114)
    parienteHabilitado && esSuspensionParaTutela

/-- Art. 115 CONA: legitimación activa (incluidos parientes hasta 4to grado de consanguinidad). -/
def maxGradoConsanguinidadAccionArt115 : Nat := 4

def legitimadoAccionPatriaPotestadArt115 (s : SolicitanteMedidaPatriaPotestadArt115) : Bool :=
  match s with
  | .progenitorNoAfectado => true
  | .parienteConsanguineo g => decide (g ≥ 1 && g ≤ maxGradoConsanguinidadAccionArt115)
  | .juntaCantonalProteccion => true
  | .representanteEntidadAtencion => true
  | .terceroSinLegitimacion => false

/-- Art. 116 CONA: toda resolución de privación, suspensión o limitación debe incluir ≥ 1 medida de protección. -/
def minMedidasProteccionResolucionArt116 : Nat := 1

def resolucionPatriaPotestadConProteccionValidaArt116 (cantidadMedidasProteccion : Nat) : Bool :=
  decide (cantidadMedidasProteccion ≥ minMedidasProteccionResolucionArt116)

/-- Art. 117 CONA: restitución o sustitución requiere petición de parte, variación sustancial
    probada, y audiencia previa al solicitante original y al hijo/hija según su desarrollo. -/
def restitucionOSustitucionPatriaPotestadValidaArt117
    (peticionParte variacionSustancialProbada oidoSolicitanteOriginal oidoHijo : Bool) : Bool :=
  peticionParte && variacionSustancialProbada && oidoSolicitanteOriginal && oidoHijo

/-- Art. 119 CONA: las resoluciones de tenencia no causan ejecutoria y exigen medidas de apoyo en cambio. -/
def modificacionTenenciaValidaArt119 (convieneDerechosHijo esCambioTenencia medidasApoyoDispuestas : Bool) : Bool :=
  convieneDerechosHijo && (!esCambioTenencia || medidasApoyoDispuestas)

/-- Art. 120 CONA: ejecución inmediata de tenencia mediante apremio/allanamiento sin fuero alguno. -/
def ejecucionTenenciaSinFueroValidaArt120 (cumplimientoInmediato invocaFueroObstaculo : Bool) : Bool :=
  cumplimientoInmediato && !invocaFueroObstaculo

/-- Art. 121 CONA: retorno inmediato cuando el NNA ha sido llevado ilícitamente al extranjero. -/
def activaRetornoInternacionalArt121 (trasladoExtranjeroEnViolacion : Bool) : Bool :=
  trasladoExtranjeroEnViolacion

/-- Art. 122 CONA: regulación de visitas obligatoria y restricción por violencia. -/
def regularVisitasArt122 (medidaPorViolencia violenciaGrave : Bool) : RegimenVisitasViolenciaArt122 :=
  if !medidaPorViolencia then .visitasRegulares
  else if violenciaGrave then .visitasNegadasPorGravedad
  else .visitasDirigidas

/-- Art. 123 CONA: fijación de visitas por acuerdo conveniente o evaluación parental e informes técnicos. -/
def fijacionVisitasValidaArt123 (acuerdoConveniente evaluaObligacionesEInformes : Bool) : Bool :=
  acuerdoConveniente || evaluaObligacionesEInformes

/-- Art. 124 CONA: extensión de visitas a ascendientes, parientes hasta 4to grado colateral y ligados afectivamente. -/
def maxGradoColateralVisitasArt124 : Nat := 4

def legitimadoVisitasExtendidasArt124
    (esAscendiente esParienteColateral : Bool) (gradoColateral : Nat) (ligadoAfectivamente : Bool) : Bool :=
  esAscendiente ||
  (esParienteColateral && gradoColateral ≥ 1 && gradoColateral ≤ maxGradoColateralVisitasArt124) ||
  ligadoAfectivamente

/-- Art. 125 CONA: requerimiento judicial, indemnización, apremio personal y allanamiento por retención indebida. -/
def procedeApremioYAllanamientoArt125 (retieneOObstaculiza incumpleRequerimiento : Bool) : Bool :=
  retieneOObstaculiza && incumpleRequerimiento

/-- Art. 125 innum. 2 CONA: 9 rubros taxativos de necesidades básicas del derecho a alimentos. -/
def totalRubrosAlimentosArt125_2 : Nat := 9

def rubroIncluidoEnAlimentosArt125_2 (_ : RubroNecesidadBasicaArt125_2) (rubrosCubiertos : Nat) : Bool :=
  decide (rubrosCubiertos ≤ totalRubrosAlimentosArt125_2)

/-- Art. 125 innum. 3 CONA: caracteres del derecho a alimentos y excepciones de compensación/transmisión. -/
def admiteCompensacionOTransmisionHerederosArt125_3
    (esPensionFijadaNoPagada esGastoPrenatalNoReconocido : Bool) : Bool :=
  esPensionFijadaNoPagada || esGastoPrenatalNoReconocido

/-- Art. 125 innum. 4 CONA: titulares del derecho a alimentos (adultos hasta 21 años por estudios,
    NNA no emancipados con ingresos, o personas con discapacidad certificada). -/
def edadTopeEstudiosAlimentosArt125_4 : Nat := 21

def tieneDerechoAlimentosArt125_4 (t : TitularAlimentosArt125_4) : Bool :=
  match t with
  | .ninoNinaOAdolescente emancipadoConIngresos => !emancipadoConIngresos
  | .adultoEstudios edad cursaYCarece => decide (edad ≤ edadTopeEstudiosAlimentosArt125_4) && cursaYCarece
  | .personaConDiscapacidad certificadoImposibilita => certificadoImposibilita

/-- Art. 125 innum. 5 CONA: obligados principales y subsidiarios (hermanos ≥ 21 años no titulares de alimentos). -/
def edadMinimaHermanoSubsidiarioArt125_5 : Nat := 21

def esObligadoSubsidiarioElegibleArt125_5
    (imposibilidadPrincipalComprobada : Bool) (o : TipoObligadoAlimentosArt125_5) : Bool :=
  match o with
  | .progenitorPrincipal => true
  | .abueloSubsidiario discapacitado => imposibilidadPrincipalComprobada && !discapacitado
  | .hermanoSubsidiario edad esTitular discapacitado =>
    imposibilidadPrincipalComprobada &&
    decide (edad ≥ edadMinimaHermanoSubsidiarioArt125_5) &&
    !esTitular && !discapacitado
  | .tioSubsidiario discapacitado => imposibilidadPrincipalComprobada && !discapacitado

/-- Art. 125 innum. 6 CONA: legitimación activa propia de adolescentes mayores de 15 años sin patrocinio obligatorio. -/
def edadMinimaLegitimacionPropiaArt125_6 : Nat := 15

def legitimadoDemandaAlimentosArt125_6
    (esProgenitorOCuidadorORepresentante : Bool) (edadAdolescente : Nat) : Bool :=
  esProgenitorOCuidadorORepresentante || decide (edadAdolescente > edadMinimaLegitimacionPropiaArt125_6)

/-- Art. 125 innum. 7 CONA: procedencia bajo el mismo techo y exclusión de familia ampliada acogiente. -/
def procedeDemandaAlimentosYNoSubsidiarioAcogienteArt125_7
    (_convivenMismoTecho esFamiliaAmpliadaPorMedidaOTutela : Bool) : Bool :=
  !esFamiliaAmpliadaPorMedidaOTutela

/-- Art. 125 innum. 8 CONA: momento de exigibilidad de fijación, aumento y reducción. -/
def momentoExigibilidadArt125_8 (tipo : TipoPeticionAlimentariaArt125_8) : MomentoExigibilidadArt125_8 :=
  match tipo with
  | .fijacionInicial => .desdePresentacionDemandaOIncidente
  | .aumentoPension => .desdePresentacionDemandaOIncidente
  | .reduccionPension => .desdeResolucionQueDeclara

/-- Art. 125 innum. 9 CONA: prohibición de acuerdo inferior a la Tabla de Pensiones Alimenticias Mínimas. -/
def pensionAcordadaValidaArt125_9 (pensionAcordadaCentavos minimoTablaCentavos : CentavosUSD) : Bool :=
  decide (pensionAcordadaCentavos.valor ≥ minimoTablaCentavos.valor)

/-- Art. 125 innum. 10 CONA: reglas sobre examen de ADN (prohibido en el que está por nacer). -/
def adnPermitidoArt125_10 (estaPorNacer : Bool) : Bool :=
  !estaPorNacer

def efectoPruebaADNArt125_10 (r : ResultadoADNArt125_10) : EfectoADNArt125_10 :=
  match r with
  | .negativaDemandadoSinCarenciaRecursos => .presuncionFiliacionYPensionProvisional
  | .positivoConfirmado => .declaratoriaFiliacionYPensionDefinitiva
  | .negativaConCarenciaRecursosComprobada => .examenGratuitoMSP
  | .negativoExcluyente => .descarteFiliacion

/-- Art. 125 innum. 11 CONA: condiciones de validez probatoria del examen de ADN. -/
def pruebaADNTieneValorProbatorioArt125_11
    (esPrivado permisoMSP peritoCalificadoFiscalia identidadYHuella cadenaCustodia : Bool) : Bool :=
  (!esPrivado || permisoMSP) && peritoCalificadoFiscalia && identidadYHuella && cadenaCustodia

/-- Art. 125 innum. 12 CONA: responsabilidad solidaria del laboratorio por informes falsos o adulterados. -/
def responsabilidadSolidariaLaboratorioArt125_12 (resultadoFalsoOAdulterado : Bool) : Bool :=
  resultadoFalsoOAdulterado

/-- Art. 125 innum. 13 CONA: suficiencia de prueba ADN idónea salvo incumplimiento probado de condiciones. -/
def procedeNuevaPruebaADNArt125_13 (cumpleCondicionesIdoneidad incumplimientoFundadoYProbado : Bool) : Bool :=
  !cumpleCondicionesIdoneidad || incumplimientoFundadoYProbado

/-- Art. 125 innum. 14 CONA: depósito mensual anticipado dentro de los 5 primeros días y prohibición de convivencia forzada. -/
def diaLimitePagoMensualAnticipadoArt125_14 : Nat := 5

def pagoYModalidadAlimentosValidaArt125_14
    (diaPagoDelMes : Nat) (imponeConvivenciaComoEspecie inmuebleGravado : Bool) : Bool :=
  decide (diaPagoDelMes ≥ 1 && diaPagoDelMes ≤ diaLimitePagoMensualAnticipadoArt125_14) &&
  !imponeConvivenciaComoEspecie && !inmuebleGravado

/-- Art. 125 innum. 15 CONA: piso mínimo de tabla e indexación automática dentro de los 15 primeros días de enero. -/
def diaLimiteIndexacionEneroArt125_15 : Nat := 15

def fijacionEIndexacionPensionValidaArt125_15
    (pensionFijadaCentavos minimoTablaCentavos : CentavosUSD) (mesIndexacion diaIndexacion : Nat) : Bool :=
  decide (pensionFijadaCentavos.valor ≥ minimoTablaCentavos.valor) &&
  decide (mesIndexacion == 1 && diaIndexacion ≥ 1 && diaIndexacion ≤ diaLimiteIndexacionEneroArt125_15)

/-- Art. 125 innum. 16 CONA: 2 pensiones adicionales y 5 % (500 bps) de utilidades por cargas prorrateado. -/
def pensionesAdicionalesAnualesArt125_16 : Nat := 2
def porcentajeUtilidadesCargasBpsArt125_16 : PuntosBase := ⟨500⟩

def totalPensionesAnualesConAdicionalesArt125_16 (mesesOrdinarios : Nat) : Nat :=
  mesesOrdinarios + pensionesAdicionalesAnualesArt125_16

def utilidadPorAlimentadoCentavosArt125_16
    (utilidadesTotalesCentavos : CentavosUSD) (numBeneficiarios : Nat) : CentavosUSD :=
  if numBeneficiarios == 0 then ⟨0⟩
  else ⟨aplicarPuntosBase utilidadesTotalesCentavos.valor porcentajeUtilidadesCargasBpsArt125_16 / numBeneficiarios⟩

/-- Art. 125 innum. 17 CONA: providencia alimentaria no causa efecto de cosa juzgada. -/
def permiteRevisionPensionSinCosaJuzgadaArt125_17 (cambioCircunstanciasORequerimiento : Bool) : Bool :=
  cambioCircunstanciasORequerimiento

/-- Art. 125 innum. 18 CONA: retención por empleador/pagador en término de 48 horas; multa 2x o 3x en reincidencia. -/
def terminoRetencionEmpleadorHorasArt125_18 : Horas := ⟨48⟩
def factorMultaPrimeraVezArt125_18 : Nat := 2
def factorMultaReincidenciaArt125_18 : Nat := 3

def retencionEmpleadorEnTerminoArt125_18 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ terminoRetencionEmpleadorHorasArt125_18.valor)

def multaEmpleadorIncumplidoArt125_18 (esReincidente : Bool) (pensionCentavos : CentavosUSD) : CentavosUSD :=
  let factor := if esReincidente then factorMultaReincidenciaArt125_18 else factorMultaPrimeraVezArt125_18
  ⟨pensionCentavos.valor * factor⟩

/-- Art. 125 innum. 19 CONA: disposición de cuenta corriente o de ahorros en primera providencia. -/
def providenciaInicialConCuentaValidaArt125_19 (disponeDeterminarCuenta : Bool) : Bool :=
  disponeDeterminarCuenta

/-- Art. 125 innum. 20 CONA: prohibición de salida del país y registro de deudores por mora de 2 o más pensiones. -/
def umbralPensionesMoraArt125_20 : Nat := 2

def aplicaProhibicionSalidaYRegistroArt125_20 (pensionesAdeudadas : Nat) (canceladaObligacion : Bool) : Bool :=
  !canceladaObligacion && decide (pensionesAdeudadas ≥ umbralPensionesMoraArt125_20)

/-- Art. 125 innum. 21 CONA: inhabilidades del deudor moroso de 2 o más pensiones (salvo enajenación
    autorizada judicialmente para el pago directo). -/
def inhabilitadoPorMoraAlimentariaArt125_21
    (pensionesAdeudadas : Nat) (enajenacionParaPagoConAutorizacion : Bool) : Bool :=
  decide (pensionesAdeudadas ≥ umbralPensionesMoraArt125_20) && !enajenacionParaPagoConAutorizacion

/-- Art. 125 innum. 24 CONA (modulado CC 012-17-SIN-CC): medidas cautelares reales a obligados subsidiarios
    exigen previa citación legal con la demanda bajo prevenciones de ley. -/
def medidaCautelarSubsidiarioValidaArt125_24 (esObligadoSubsidiario legalmenteCitado : Bool) : Bool :=
  !esObligadoSubsidiario || legalmenteCitado

/-- Art. 125 innum. 25 CONA (modulado CC 012-17-SIN-CC): prohibición de ausentarse del país en primera
    providencia procede a petición de parte sin notificación previa. -/
def prohibicionAusentarsePrimeraProvidenciaArt125_25 (aPeticionDeParte : Bool) : Bool :=
  aPeticionDeParte

/-- Art. 125 innum. 26 CONA: apremios reales del COGEP para asegurar pago de alimentos. -/
def apremioRealAseguramientoPermitidoArt125_26 (contempladoEnCOGEP : Bool) : Bool :=
  contempladoEnCOGEP

/-- Art. 125 innum. 28 CONA: progenitor en mora no puede solicitar entrega de patria potestad, pero sí visitas. -/
def solicitudPermitidaEnMoraArt125_28 (enMora solicitaEntregaPatriaPotestad : Bool) : Bool :=
  !(enMora && solicitaEntregaPatriaPotestad)

/-- Art. 125 innum. 30 CONA: privilegio de primera clase preferente para prestación económica de alimentos. -/
def tienePrivilegioPrimeraClaseAlimentosArt125_30 (esCreditoAlimentos : Bool) : Bool :=
  esCreditoAlimentos

/-- Art. 125 innum. 31 CONA: interés por mora BCE aplicable por cada día de retraso (≥ 1 día). -/
def umbralDiasMoraInteresArt125_31 : Dias := ⟨1⟩

def devengaInteresMoraBCEArt125_31 (diasRetraso : Dias) : Bool :=
  decide (diasRetraso.valor ≥ umbralDiasMoraInteresArt125_31.valor)

/-- Art. 125 innum. 32 CONA: causales taxativas de extinción del derecho a percibir alimentos. -/
def derechoAlimentosExtinguidoArt125_32 (c : CausalExtincionAlimentosArt125_32) (confirmada : Bool) : Bool :=
  match c with
  | .muerteTitularDerecho => confirmada
  | .muerteTodosObligados => confirmada
  | .desaparicionTodasCircunstancias => confirmada

/-- Art. 125 innum. 43 CONA: publicación de Tabla hasta el 31 de enero e indexación automática si es inferior. -/
def mesPublicacionTablaEneroArt125_43 : Nat := 1
def diaLimitePublicacionEneroArt125_43 : Nat := 31

def publicacionTablaEnPlazoArt125_43 (mes dia : Nat) : Bool :=
  decide (mes == mesPublicacionTablaEneroArt125_43 && dia ≥ 1 && dia ≤ diaLimitePublicacionEneroArt125_43)

def requiereIndexacionAutomaticaArt125_43 (pensionActualCentavos minimoTablaCentavos : CentavosUSD) : Bool :=
  decide (pensionActualCentavos.valor < minimoTablaCentavos.valor)

/-- Art. 125 innum. 44 CONA: sanción del Consejo de la Judicatura a jueces (suspensión de 30 a 45 días;
    destitución en caso de reincidencia). -/
def minSuspensionJuezDiasArt125_44 : Dias := ⟨30⟩
def maxSuspensionJuezDiasArt125_44 : Dias := ⟨45⟩

def sancionJuezPorIncumplimientoValidaArt125_44
    (esReincidente destituido : Bool) (diasSuspension : Dias) : Bool :=
  if esReincidente then destituido
  else !destituido &&
       decide (diasSuspension.valor ≥ minSuspensionJuezDiasArt125_44.valor &&
               diasSuspension.valor ≤ maxSuspensionJuezDiasArt125_44.valor)

/-- Art. 148 CONA: alimentos para mujer embarazada desde concepción hasta 12 meses de lactancia
    (o hasta 12 meses tras muerte fetal o del niño/niña). -/
def duracionMaximaLactanciaMesesArt148 : Meses := ⟨12⟩

def coberturaAlimentosEmbarazoMesesArt148 (mesesDesdeEvento : Meses) : Bool :=
  decide (mesesDesdeEvento.valor ≤ duracionMaximaLactanciaMesesArt148.valor)

/-- Art. 149 CONA: procedencia de alimentos prenatales ante indicios precisos, suficientes y concordantes. -/
def procedeAlimentosPrenatalesArt149
    (paternidadEstablecida indiciosPrecisosSuficientesYConcordantes : Bool) : Bool :=
  paternidadEstablecida || indiciosPrecisosSuficientesYConcordantes

/-- Art. 152 CONA: adopción plena extingue parentesco de origen salvo impedimentos matrimoniales. -/
def efectoAdopcionPlenaArt152 (esImpedimentoMatrimonialOrigen : Bool) : Bool :=
  esImpedimentoMatrimonialOrigen

/-- Art. 153 CONA: 12 principios específicos de la adopción (consentimiento obligatorio del adolescente). -/
def totalPrincipiosAdopcionArt153 : Nat := 12

def principioAdopcionValidoArt153
    (_ : PrincipioAdopcionArt153) (principiosObservados : Nat) (esAdolescente consintioAdolescente : Bool) : Bool :=
  decide (principiosObservados ≤ totalPrincipiosAdopcionArt153) &&
  (!esAdolescente || consintioAdolescente)

/-- Art. 154 CONA: irrevocabilidad de la adopción y nulidad de condiciones impuestas. -/
def adopcionIrrevocableYSinModalidadesArt154 (revocablePorPartes aplicaModalidad : Bool) : Bool :=
  !revocablePorPartes && !aplicaModalidad

/-- Art. 155 CONA: prohibición de contraprestación económica o intermediación lucrativa en adopción. -/
def beneficioEconomicoAdopcionProhibidoArt155 (montoCentavos : CentavosUSD) (finDeLucro : Bool) : Bool :=
  decide (montoCentavos.valor ≥ 1) || finDeLucro

/-- Art. 156 CONA: preservación de unidad fraterna salvo razones técnicas motivadas y sin oposición de adolescente. -/
def separacionHermanosPermitidaArt156
    (razonTecnicaMotivada oposicionAdolescente aseguraComunicacion : Bool) : Bool :=
  razonTecnicaMotivada && !oposicionAdolescente && aseguraComunicacion

/-- Art. 157 CONA: adoptabilidad por edad (< 18 años; excepción 18..21 años con límite máximo 21 años). -/
def edadOrdinariaAdoptadoArt157 : Nat := 18
def edadMaximaExcepcionalAdoptadoArt157 : Nat := 21
def minAcogimientoAdultoAniosArt157 : Anios := ⟨2⟩
def minIntegracionAdolescenteAniosArt157 : Anios := ⟨4⟩
def gradoParentescoAdultoArt157 : Nat := 5

def personaAdoptablePorEdadArt157 (edadAnios : Nat) (excep : ExcepcionEdadAdultoArt157) : Bool :=
  if edadAnios < edadOrdinariaAdoptadoArt157 then true
  else if edadAnios > edadMaximaExcepcionalAdoptadoArt157 then false
  else
    match excep with
    | .sinExcepcion => false
    | .parienteConsanguineo g => decide (g ≥ 1 && g ≤ gradoParentescoAdultoArt157)
    | .acogimientoFamiliar a => decide (a.valor ≥ minAcogimientoAdultoAniosArt157.valor)
    | .integracionDesdeNinez => true
    | .integracionDesdeAdolescencia a => decide (a.valor ≥ minIntegracionAdolescenteAniosArt157.valor)
    | .hijoDelConyuge => true

/-- Art. 158 CONA: declaratoria de adoptabilidad (carencia de parientes idóneos hasta 3er grado,
    evaluación individualizada motivada, y notificación a UTE en máximo 10 días desde ejecutoria). -/
def gradoParientesAdoptabilidadArt158 : Nat := 3
def plazoNotificacionAdoptabilidadDiasArt158 : Dias := ⟨10⟩

def procedeDeclaratoriaAdoptabilidadArt158
    (causalValida existeParienteIdoneo : Bool) (gradoPariente : Nat)
    (evaluacionIndividualizadaYMotivada : Bool) (diasNotificacionUTE : Dias) : Bool :=
  let hayParienteEnGrado := existeParienteIdoneo && (gradoPariente ≥ 1 && gradoPariente ≤ gradoParientesAdoptabilidadArt158)
  causalValida && !hayParienteEnGrado && evaluacionIndividualizadaYMotivada &&
  decide (diasNotificacionUTE.valor ≤ plazoNotificacionAdoptabilidadDiasArt158.valor)

/-- Art. 158.1 CONA: declaratoria de adoptabilidad ejecutoriada como requisito previo indispensable
    para iniciar la fase administrativa. -/
def faseAdministrativaHabilitadaArt158_1 (declaratoriaAdoptabilidadEjecutoriada : Bool) : Bool :=
  declaratoriaAdoptabilidadEjecutoriada

/-- Art. 158.2 CONA: competencia del juez del domicilio de la niña, niño o adolescente. -/
def juezCompetenteAdoptabilidadConsentimientoArt158_2 (esJuezDomicilioNNA : Bool) : Bool :=
  esJuezDomicilioNNA

/-- Art. 158.3 CONA: legitimación de progenitores en petición de adoptabilidad por consentimiento. -/
def peticionAdoptabilidadConsentimientoLegitimadaArt158_3 (esProgenitor : Bool) : Bool :=
  esProgenitor

/-- Art. 158.4 CONA: requisitos documentales de petición de adoptabilidad por consentimiento. -/
def requisitosPeticionAdoptabilidadConsentimientoArt158_4
    (identificacionYDomicilio certificadoNacimiento informeAsesoramiento : Bool) : Bool :=
  identificacionYDomicilio && certificadoNacimiento && informeAsesoramiento

/-- Art. 158.5 CONA: términos del trámite por consentimiento (3 días calificación, 3 días firma,
    15 días audiencia) y notificación en máx. 10 días. -/
def terminoCalificacionAdoptabilidadDiasArt158_5 : Dias := ⟨3⟩
def terminoReconocimientoFirmaDiasArt158_5 : Dias := ⟨3⟩
def terminoAudienciaAdoptabilidadDiasArt158_5 : Dias := ⟨15⟩

def tramiteAdoptabilidadConsentimientoEnPlazoArt158_5
    (diasCalif diasFirma diasAudiencia : Dias) (parienteTercerGradoDispuesto : Bool) : Bool :=
  decide (diasCalif.valor ≤ terminoCalificacionAdoptabilidadDiasArt158_5.valor) &&
  decide (diasFirma.valor ≤ terminoReconocimientoFirmaDiasArt158_5.valor) &&
  decide (diasAudiencia.valor ≤ terminoAudienciaAdoptabilidadDiasArt158_5.valor) &&
  !parienteTercerGradoDispuesto

/-- Art. 159 CONA: requisitos de candidatos a adoptantes (> 25 años, diferencia 14..45 o 10..45
    para hijo de cónyuge/conviviente, pareja heterosexual unida > 3 años, sin pena > 5 años). -/
def edadMinimaAdoptanteArt159 : Nat := 25
def diffMinEdadAdoptanteArt159 : Nat := 14
def diffMinEdadHijoConyugeArt159 : Nat := 10
def diffMaxEdadAdoptanteArt159 : Nat := 45
def minAniosUnionParejaArt159 : Anios := ⟨3⟩
def umbralPenaAntecedenteAniosArt159 : Anios := ⟨5⟩

def candidatoAdoptanteElegibleArt159
    (domiciliadoCapazYDerechosPoliticos : Bool)
    (edadAdoptanteMasJoven edadAdoptado : Nat)
    (esAdopcionEntreParientes esHijoConyugeOConviviente : Bool)
    (esPareja esParejaHeterosexual : Bool) (aniosUnionPareja : Anios)
    (saludYRecursosAdecuados antecedentesDelitoSexualOViolencia : Bool)
    (penaMaxOtroDelitoAnios : Anios) : Bool :=
  let edadOk := decide (edadAdoptanteMasJoven > edadMinimaAdoptanteArt159)
  let diff := edadAdoptanteMasJoven - edadAdoptado
  let diffMin := if esHijoConyugeOConviviente then diffMinEdadHijoConyugeArt159 else diffMinEdadAdoptanteArt159
  let diffOk := esAdopcionEntreParientes ||
    (edadAdoptanteMasJoven ≥ edadAdoptado &&
     decide (diff ≥ diffMin && diff ≤ diffMaxEdadAdoptanteArt159))
  let parejaOk := !esPareja ||
    (esParejaHeterosexual && decide (aniosUnionPareja.valor > minAniosUnionParejaArt159.valor))
  let penalOk := !antecedentesDelitoSexualOViolencia &&
    decide (penaMaxOtroDelitoAnios.valor ≤ umbralPenaAntecedenteAniosArt159.valor)
  domiciliadoCapazYDerechosPoliticos && edadOk && diffOk && parejaOk && saludYRecursosAdecuados && penalOk

/-- Art. 160 CONA: adopción del pupilo por tutor tras cesación legal y aprobación judicial de cuentas. -/
def tutorPuedeAdoptarPupiloArt160 (cesoLegalmente cuentasAprobadasJudicialmente : Bool) : Bool :=
  cesoLegalmente && cuentasAprobadasJudicialmente

/-- Art. 161 CONA: consentimientos obligatorios y constatación judicial personal de libertad y espontaneidad. -/
def consentimientosAdopcionCompletosArt161
    (esAdolescente consintioAdolescente consintieronProgenitoresNoPrivados : Bool)
    (tieneTutor consintioTutor tieneConyuge consintioConyuge : Bool)
    (progenitorEsAdolescente consintieronAbuelos constatadoPorJuez : Bool) : Bool :=
  (!esAdolescente || consintioAdolescente) &&
  consintieronProgenitoresNoPrivados &&
  (!tieneTutor || consintioTutor) &&
  (!tieneConyuge || consintioConyuge) &&
  (!progenitorEsAdolescente || consintieronAbuelos) &&
  constatadoPorJuez

/-- Art. 162 CONA: asesoramiento gratuito obligatorio e informe de UTE en plazo máximo de 10 días. -/
def plazoInformeAsesoramientoDiasArt162 : Dias := ⟨10⟩

def asesoramientoYConsentimientoValidoArt162
    (consentimientoLibreExpresoInformado sinPresionNiCompensacion : Bool) (diasInforme : Dias) : Bool :=
  consentimientoLibreExpresoInformado && sinPresionNiCompensacion &&
  decide (diasInforme.valor ≤ plazoInformeAsesoramientoDiasArt162.valor)

/-- Art. 163 CONA: prohibición de adoptar al que está por nacer y a candidatos predeterminados
    salvo parientes hasta 4to grado de consanguinidad o hijo del cónyuge/conviviente. -/
def maxGradoParientePredeterminadoArt163 : Nat := 4

def adopcionPermitidaArt163
    (estaPorNacer candidatoPredeterminado : Bool)
    (gradoConsanguinidad : Nat) (esHijoConyugeOConviviente declaradoIdoneo : Bool) : Bool :=
  if estaPorNacer then false
  else if !candidatoPredeterminado then true
  else
    let excepcion := (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoParientePredeterminadoArt163) || esHijoConyugeOConviviente
    excepcion && declaradoIdoneo

/-- Art. 164 CONA: opinión obligatoria del adolescente (y niño capaz) en fases administrativa y judicial. -/
def participacionEnProcesoAdopcionValidaArt164
    (esAdolescente ninoCapazExpresarse opinionRecabada : Bool) : Bool :=
  !(esAdolescente || ninoCapazExpresarse) || opinionRecabada

/-- Art. 165 CONA: facultad privativa del Comité de Asignación Familiar en la fase administrativa. -/
def asignacionPorAutoridadCompetenteArt165 (esComiteAsignacionFamiliar faseAdminPreviaConcluida : Bool) : Bool :=
  esComiteAsignacionFamiliar && faseAdminPreviaConcluida

/-- Art. 166 CONA: prohibición de preasignación (salvo difícil adopción, ej. edad > 4 años)
    y prohibición de emparentamiento sin adoptabilidad, informe e idoneidad. -/
def umbralEdadDificilAdopcionArt166 : Nat := 4

def preasignacionYEmparentamientoValidosArt166
    (esPreasignacion enfermedadODiscapacidad justificado : Bool) (edadNNA : Nat)
    (esEmparentamiento tieneAdoptabilidad tieneInformeSituacion tieneIdoneidad : Bool) : Bool :=
  let preOk := !esPreasignacion || enfermedadODiscapacidad || justificado || decide (edadNNA > umbralEdadDificilAdopcionArt166)
  let empOk := !esEmparentamiento || (tieneAdoptabilidad && tieneInformeSituacion && tieneIdoneidad)
  preOk && empOk

/-- Art. 167 CONA: organismos competentes de la fase administrativa de adopción. -/
def organismoCompetenteFaseAdminArt167 (o : OrganismoFaseAdministrativaArt167) (asignaFamilia : Bool) : Bool :=
  match o with
  | .unidadTecnicaAdopciones => !asignaFamilia
  | .comiteAsignacionFamiliar => asignaFamilia

/-- Art. 168 CONA: acceso al expediente reservado de adopción (adoptado ≥ 18 años, padres adoptivos o legitimados nulidad). -/
def edadAccesoInformesAdoptadoArt168 : Nat := 18

def accesoInformesAdopcionPermitidoArt168
    (esAdoptado edadAdoptado : Nat) (esPadreAdoptivo esLegitimadoNulidad : Bool) : Bool :=
  (esAdoptado == 1 && decide (edadAdoptado ≥ edadAccesoInformesAdoptadoArt168)) ||
  esPadreAdoptivo || esLegitimadoNulidad

/-- Art. 168.1 CONA: emisión del Informe de Situación, Condiciones y Necesidades en término máximo de 45 días. -/
def terminoInformeSituacionDiasArt168_1 : Dias := ⟨45⟩

def informeSituacionEnTerminoArt168_1 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoInformeSituacionDiasArt168_1.valor)

/-- Art. 168.2 CONA: notificación judicial en máx. 10 días e inicio de fase administrativa por vías legales. -/
def plazoNotificacionUTEDiasArt168_2 : Dias := ⟨10⟩

def inicioFaseAdminPorNotificacionArt168_2 (diasNotificacion : Dias) (conocimientoPorViaAlterna : Bool) : Bool :=
  decide (diasNotificacion.valor ≤ plazoNotificacionUTEDiasArt168_2.valor) || conocimientoPorViaAlterna

/-- Art. 168.3 CONA: vigencia de 2 años de la declaratoria de idoneidad de adoptantes. -/
def vigenciaIdoneidadAniosArt168_3 : Anios := ⟨2⟩

def idoneidadVigenteArt168_3 (aniosDesdeEmision : Anios) (perdidaCondicionesInformada : Bool) : Bool :=
  decide (aniosDesdeEmision.valor ≤ vigenciaIdoneidadAniosArt168_3.valor) && !perdidaCondicionesInformada

/-- Art. 168.4 CONA: subsanación máx. 10 días, solicitud nueva evaluación máx. 10 días,
    y resolución de idoneidad máx. 45 días desde registro. -/
def plazoSubsanacionIdoneidadDiasArt168_4 : Dias := ⟨10⟩
def plazoNuevaEvaluacionDiasArt168_4 : Dias := ⟨10⟩
def terminoResolucionIdoneidadDiasArt168_4 : Dias := ⟨45⟩

def procedimientoIdoneidadEnPlazoArt168_4 (diasSubsanacion diasNuevaEval diasResolucion : Dias) : Bool :=
  decide (diasSubsanacion.valor ≤ plazoSubsanacionIdoneidadDiasArt168_4.valor) &&
  decide (diasNuevaEval.valor ≤ plazoNuevaEvaluacionDiasArt168_4.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionIdoneidadDiasArt168_4.valor)

/-- Art. 169 CONA: recurso administrativo ante el Ministro rector contra negativa de la UTE. -/
def procedeRecursoMinistroArt169 (solicitudNegadaPorUTE : Bool) : Bool :=
  solicitudNegadaPorUTE

/-- Art. 170 CONA: Comité de Asignación Familiar integrado por 3 miembros (2 del MIES y 1 municipal). -/
def miembrosMinisterialesComiteArt170 : Nat := 2
def miembrosMunicipalesComiteArt170 : Nat := 1
def totalMiembrosComiteArt170 : Nat := 3

def integracionComiteValidaArt170 (mMinisteriales mMunicipales : Nat) : Bool :=
  decide (mMinisteriales == miembrosMinisterialesComiteArt170 &&
          mMunicipales == miembrosMunicipalesComiteArt170 &&
          mMinisteriales + mMunicipales == totalMiembrosComiteArt170)

/-- Art. 171 CONA: requisitos e inhabilidades (agencias y parientes hasta 4to consanguinidad o 2do afinidad). -/
def maxConsangInhabilComiteArt171 : Nat := 4
def maxAfinidadInhabilComiteArt171 : Nat := 2

def miembroComiteElegibleArt171
    (acreditaExperiencia esDeAgenciaAdopcion : Bool) (gradoConsangAgencia gradoAfinidadAgencia : Nat) : Bool :=
  let inhabilConsang := gradoConsangAgencia ≥ 1 && gradoConsangAgencia ≤ maxConsangInhabilComiteArt171
  let inhabilAfin := gradoAfinidadAgencia ≥ 1 && gradoAfinidadAgencia ≤ maxAfinidadInhabilComiteArt171
  acreditaExperiencia && !esDeAgenciaAdopcion && !inhabilConsang && !inhabilAfin

/-- Art. 172 CONA: efecto de no aceptación de asignación (eliminación del registro si es discriminatoria). -/
def efectoNoAceptacionAsignacionArt172
    (aceptaAsignacion motivoDiscriminatorio : Bool) : EfectoNoAceptacionArt172 :=
  if aceptaAsignacion then .aceptada
  else if motivoDiscriminatorio then .eliminacionRegistroPorDiscriminacion
  else .rechazoMotivadoSinSancion

/-- Art. 173 CONA: causales obligatorias para negar la asignación familiar. -/
def debeNegarAsignacionArt173
    (adolescenteNoConsiente ninoOpinaEnContra candidatosDesistenONoPronuncian : Bool) : Bool :=
  adolescenteNoConsiente || ninoOpinaEnContra || candidatosDesistenONoPronuncian

/-- Art. 174 CONA: etapa de emparentamiento (preparación previa y término máximo de 40 días). -/
def duracionMaximaEmparentamientoDiasArt174 : Dias := ⟨40⟩

def emparentamientoValidoArt174 (preparacionPreviaRecibida : Bool) (diasEmparentamiento : Dias) : Bool :=
  preparacionPreviaRecibida && decide (diasEmparentamiento.valor ≤ duracionMaximaEmparentamientoDiasArt174.valor)

/-- Art. 176 CONA: inscripción de sentencia de adopción en Registro Civil en término de 3 días
    y acceso al expediente reservado según mayoría de edad. -/
def terminoInscripcionRegistroCivilDiasArt176 : Dias := ⟨3⟩

def inscripcionYAccesoExpedienteValidoArt176
    (diasInscripcion : Dias) (esMenorDeEdad medianteRepresentanteLegal : Bool) : Bool :=
  decide (diasInscripcion.valor ≤ terminoInscripcionRegistroCivilDiasArt176.valor) &&
  (!esMenorDeEdad || medianteRepresentanteLegal)

/-- Art. 177 CONA: causales taxativas de nulidad judicial de la adopción. -/
def procedeNulidadAdopcionArt177 (_ : CausalNulidadAdopcionArt177) (probadaEnJuicio : Bool) : Bool :=
  probadaEnJuicio

/-- Art. 178 CONA: legitimación activa restringida y prescripción de acción de nulidad en 2 años. -/
def prescripcionNulidadAdopcionAniosArt178 : Anios := ⟨2⟩

def accionNulidadAdopcionAdmisibleArt178
    (esAdoptadoOConsentimientoOmitido : Bool) (aniosDesdeInscripcion : Anios) : Bool :=
  esAdoptadoOConsentimientoOmitido &&
  decide (aniosDesdeInscripcion.valor ≤ prescripcionNulidadAdopcionAniosArt178.valor)

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque02 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-105", categoria := .definicion, resumen := "Definición del contenido de derechos y obligaciones de la patria potestad.", funcionesAsociadas := ["DeberPatriaPotestadArt105", "patriaPotestadComprendeDeberArt105"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "El reconocimiento posterior del hijo o hija da derecho al ejercicio de la patria potestad.", funcionesAsociadas := ["ejercicioPatriaPotestadPorReconocimientoArt107"] }
  , { unidadId := "art-108", categoria := .regla_derrotable, resumen := "Suspensión de representación legal por intereses contrapuestos y curador especial.", funcionesAsociadas := ["RepresentanteEnConflictoArt108", "determinarRepresentanteLegalArt108"] }
  , { unidadId := "art-109", categoria := .regla_derrotable, resumen := "Autorización de salida del país de NNA según acompañamiento y control migratorio.", funcionesAsociadas := ["ModalidadViajeExteriorArt109", "autorizacionSalidaPaisValidaArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Autorización ante Juez o Notario y resolución judicial contenciosa hasta 15 días (modulado CC 71-23-IN/26).", funcionesAsociadas := ["plazoAutorizacionJudicialSalidaDiasArt110", "autorizacionSalidaAnteAutoridadValidaArt110"] }
  , { unidadId := "art-111", categoria := .estandar_abierto { unidadId := "art-111", conceptoIndeterminado := "Interés superior del hijo o hija que aconseja limitar funciones de la patria potestad", motivoAbstencion := "Estándar cualitativo abierto de ponderación casuística sobre restricción parcial de funciones parentales.", autoridadInterprete := "Juez de la Familia, Mujer, Niñez y Adolescencia" }, resumen := "Estándar abierto para limitación judicial de patria potestad.", funcionesAsociadas := [] }
  , { unidadId := "art-112", categoria := .regla_mixta, resumen := "Causales de suspensión judicial de patria potestad (ausencia > 6 meses), restitución y ejercicio residual.", funcionesAsociadas := ["umbralAusenciaSuspensionMesesArt112", "CausalSuspensionPatriaPotestadArt112", "EjercicioTrasSuspensionArt112", "procedeSuspensionPatriaPotestadArt112", "quienEjerceTrasSuspensionArt112"] }
  , { unidadId := "art-113", categoria := .regla_mixta, resumen := "Causales de privación de patria potestad (> 6 meses de desinterés, excepción intersexual) y adoptabilidad sin parientes hasta 3er grado.", funcionesAsociadas := ["umbralDesinteresPrivacionMesesArt113", "gradoParientesTutelaArt113", "CausalPrivacionPatriaPotestadArt113", "procedePrivacionPatriaPotestadArt113", "procedeAdoptabilidadTrasPrivacionArt113"] }
  , { unidadId := "art-114", categoria := .regla_derrotable, resumen := "Prohibición de limitar o privar patria potestad por pobreza o migración económica (cuidado hasta 4to grado colateral).", funcionesAsociadas := ["maxGradoColateralMigracionArt114", "medidaPermitidaPorPobrezaOMigracionArt114"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Legitimación activa para solicitar limitación, suspensión o privación de patria potestad (hasta 4to grado).", funcionesAsociadas := ["maxGradoConsanguinidadAccionArt115", "SolicitanteMedidaPatriaPotestadArt115", "legitimadoAccionPatriaPotestadArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Obligación judicial de disponer medidas de protección al limitar, suspender o privar patria potestad.", funcionesAsociadas := ["minMedidasProteccionResolucionArt116", "resolucionPatriaPotestadConProteccionValidaArt116"] }
  , { unidadId := "art-117", categoria := .regla_derrotable, resumen := "Restitución o sustitución de patria potestad tras variación sustancial probada y escucha previa.", funcionesAsociadas := ["restitucionOSustitucionPatriaPotestadValidaArt117"] }
  , { unidadId := "art-118", categoria := .estandar_abierto { unidadId := "art-118", conceptoIndeterminado := "Conveniencia para el desarrollo integral del hijo o hija al confiar la tenencia", motivoAbstencion := "Valoración judicial discrecional del bienestar integral para asignar cuidado, crianza y facultades de tenencia.", autoridadInterprete := "Juez de la Familia, Mujer, Niñez y Adolescencia" }, resumen := "Estándar abierto sobre conveniencia para el desarrollo integral en tenencia.", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .regla_derrotable, resumen := "Ausencia de cosa juzgada material en tenencia y medidas de apoyo ante cambio.", funcionesAsociadas := ["modificacionTenenciaValidaArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Ejecución inmediata de resoluciones sobre tenencia sin reconocimiento de fuero.", funcionesAsociadas := ["ejecucionTenenciaSinFueroValidaArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Obligación estatal de retorno inmediato y exhorto ante traslado ilícito al extranjero.", funcionesAsociadas := ["activaRetornoInternacionalArt121"] }
  , { unidadId := "art-122", categoria := .regla_derrotable, resumen := "Regulación obligatoria de visitas y restricción/negativa en casos de violencia.", funcionesAsociadas := ["RegimenVisitasViolenciaArt122", "regularVisitasArt122"] }
  , { unidadId := "art-123", categoria := .regla_derrotable, resumen := "Criterios de fijación y modificación del régimen de visitas.", funcionesAsociadas := ["fijacionVisitasValidaArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Extensión de visitas a ascendientes, parientes hasta 4to grado colateral y vínculos afectivos.", funcionesAsociadas := ["maxGradoColateralVisitasArt124", "legitimadoVisitasExtendidasArt124"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Apremio personal, allanamiento e indemnización por retención indebida u obstaculización de visitas.", funcionesAsociadas := ["procedeApremioYAllanamientoArt125"] }
  , { unidadId := "art-125-innum-1", categoria := .no_operativa, resumen := "Cláusula de ámbito y remisión supletoria al Código Civil sobre derecho a alimentos.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-2", categoria := .definicion, resumen := "Definición del derecho a alimentos y enumeración de 9 rubros de necesidades básicas.", funcionesAsociadas := ["RubroNecesidadBasicaArt125_2", "totalRubrosAlimentosArt125_2", "rubroIncluidoEnAlimentosArt125_2"] }
  , { unidadId := "art-125-innum-3", categoria := .regla_derrotable, resumen := "Caracteres irrenunciables del derecho a alimentos y excepciones de compensación/transmisión.", funcionesAsociadas := ["admiteCompensacionOTransmisionHerederosArt125_3"] }
  , { unidadId := "art-125-innum-4", categoria := .regla_derrotable, resumen := "Titulares del derecho a alimentos (NNA, estudiantes hasta 21 años, personas con discapacidad).", funcionesAsociadas := ["edadTopeEstudiosAlimentosArt125_4", "TitularAlimentosArt125_4", "tieneDerechoAlimentosArt125_4"] }
  , { unidadId := "art-125-innum-5", categoria := .regla_mixta, resumen := "Obligados principales y prelación de obligados subsidiarios (abuelos, hermanos ≥ 21 años, tíos).", funcionesAsociadas := ["edadMinimaHermanoSubsidiarioArt125_5", "TipoObligadoAlimentosArt125_5", "esObligadoSubsidiarioElegibleArt125_5"] }
  , { unidadId := "art-125-innum-6", categoria := .regla_determinista, resumen := "Legitimación procesal para demandar alimentos (incluye adolescentes > 15 años).", funcionesAsociadas := ["edadMinimaLegitimacionPropiaArt125_6", "legitimadoDemandaAlimentosArt125_6"] }
  , { unidadId := "art-125-innum-7", categoria := .regla_derrotable, resumen := "Procedencia bajo el mismo techo y exclusión de familia ampliada acogiente como subsidiaria.", funcionesAsociadas := ["procedeDemandaAlimentosYNoSubsidiarioAcogienteArt125_7"] }
  , { unidadId := "art-125-innum-8", categoria := .regla_determinista, resumen := "Exigibilidad temporal de fijación, aumento y reducción de pensión alimenticia.", funcionesAsociadas := ["TipoPeticionAlimentariaArt125_8", "MomentoExigibilidadArt125_8", "momentoExigibilidadArt125_8"] }
  , { unidadId := "art-125-innum-9", categoria := .regla_determinista, resumen := "Pensión provisional según Tabla Mínima, acuerdo no inferior y orden de ADN.", funcionesAsociadas := ["pensionAcordadaValidaArt125_9"] }
  , { unidadId := "art-125-innum-10", categoria := .regla_mixta, resumen := "Reglas y efectos probatorios del examen de ADN (prohibido al que está por nacer).", funcionesAsociadas := ["ResultadoADNArt125_10", "EfectoADNArt125_10", "adnPermitidoArt125_10", "efectoPruebaADNArt125_10"] }
  , { unidadId := "art-125-innum-11", categoria := .regla_determinista, resumen := "Requisitos de validez probatoria, identificación y cadena de custodia de pruebas de ADN.", funcionesAsociadas := ["pruebaADNTieneValorProbatorioArt125_11"] }
  , { unidadId := "art-125-innum-12", categoria := .regla_determinista, resumen := "Responsabilidad de peritos y responsabilidad civil solidaria del laboratorio.", funcionesAsociadas := ["responsabilidadSolidariaLaboratorioArt125_12"] }
  , { unidadId := "art-125-innum-13", categoria := .regla_derrotable, resumen := "Suficiencia de prueba de ADN idónea y prohibición de nuevas pruebas dilatorias.", funcionesAsociadas := ["procedeNuevaPruebaADNArt125_13"] }
  , { unidadId := "art-125-innum-14", categoria := .regla_determinista, resumen := "Pago mensual anticipado dentro de los 5 primeros días y formas alternativas válidas.", funcionesAsociadas := ["diaLimitePagoMensualAnticipadoArt125_14", "pagoYModalidadAlimentosValidaArt125_14"] }
  , { unidadId := "art-125-innum-15", categoria := .regla_determinista, resumen := "Tabla de Pensiones Mínimas e indexación anual dentro de los 15 primeros días de enero.", funcionesAsociadas := ["diaLimiteIndexacionEneroArt125_15", "fijacionEIndexacionPensionValidaArt125_15"] }
  , { unidadId := "art-125-innum-16", categoria := .regla_determinista, resumen := "Beneficios adicionales: subsidios, 2 pensiones adicionales y 5 % de utilidades prorrateado.", funcionesAsociadas := ["pensionesAdicionalesAnualesArt125_16", "porcentajeUtilidadesCargasBpsArt125_16", "totalPensionesAnualesConAdicionalesArt125_16", "utilidadPorAlimentadoCentavosArt125_16"] }
  , { unidadId := "art-125-innum-17", categoria := .regla_determinista, resumen := "Inexistencia de efecto de cosa juzgada en providencia que fija pensión de alimentos.", funcionesAsociadas := ["permiteRevisionPensionSinCosaJuzgadaArt125_17"] }
  , { unidadId := "art-125-innum-18", categoria := .regla_determinista, resumen := "Retención por empleador en término de 48 horas y multa del doble o triple en reincidencia.", funcionesAsociadas := ["terminoRetencionEmpleadorHorasArt125_18", "factorMultaPrimeraVezArt125_18", "factorMultaReincidenciaArt125_18", "retencionEmpleadorEnTerminoArt125_18", "multaEmpleadorIncumplidoArt125_18"] }
  , { unidadId := "art-125-innum-19", categoria := .regla_determinista, resumen := "Determinación obligatoria de cuenta bancaria en la primera providencia.", funcionesAsociadas := ["providenciaInicialConCuentaValidaArt125_19"] }
  , { unidadId := "art-125-innum-20", categoria := .regla_determinista, resumen := "Prohibición de salida del país y registro de deudores por mora de 2 o más pensiones.", funcionesAsociadas := ["umbralPensionesMoraArt125_20", "aplicaProhibicionSalidaYRegistroArt125_20"] }
  , { unidadId := "art-125-innum-21", categoria := .regla_derrotable, resumen := "Inhabilidades políticas, públicas y patrimoniales por mora de 2 o más pensiones.", funcionesAsociadas := ["inhabilitadoPorMoraAlimentariaArt125_21"] }
  , { unidadId := "art-125-innum-22", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-23", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-24", categoria := .regla_determinista, resumen := "Medidas cautelares reales a obligados subsidiarios previa citación legal (modulado CC 012-17-SIN-CC).", funcionesAsociadas := ["medidaCautelarSubsidiarioValidaArt125_24"] }
  , { unidadId := "art-125-innum-25", categoria := .regla_determinista, resumen := "Prohibición de ausentarse del territorio nacional a petición de parte en primera providencia (modulado CC 012-17-SIN-CC).", funcionesAsociadas := ["prohibicionAusentarsePrimeraProvidenciaArt125_25"] }
  , { unidadId := "art-125-innum-26", categoria := .regla_determinista, resumen := "Apremios reales del COGEP para asegurar el pago de la prestación alimentaria.", funcionesAsociadas := ["apremioRealAseguramientoPermitidoArt125_26"] }
  , { unidadId := "art-125-innum-27", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente (modulación CC 012-17-SIN-CC).", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-28", categoria := .regla_determinista, resumen := "Progenitor en mora no puede pedir entrega de patria potestad pero conserva visitas.", funcionesAsociadas := ["solicitudPermitidaEnMoraArt125_28"] }
  , { unidadId := "art-125-innum-29", categoria := .no_operativa, resumen := "Remisión aplicativa obligatoria a este Título en otros procesos familiares.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-30", categoria := .regla_determinista, resumen := "Privilegio de primera clase de la prestación económica de alimentos.", funcionesAsociadas := ["tienePrivilegioPrimeraClaseAlimentosArt125_30"] }
  , { unidadId := "art-125-innum-31", categoria := .regla_determinista, resumen := "Tasa de interés por mora del BCE aplicable por cada día de retraso.", funcionesAsociadas := ["umbralDiasMoraInteresArt125_31", "devengaInteresMoraBCEArt125_31"] }
  , { unidadId := "art-125-innum-32", categoria := .regla_determinista, resumen := "Causales taxativas de extinción del derecho a percibir alimentos.", funcionesAsociadas := ["CausalExtincionAlimentosArt125_32", "derechoAlimentosExtinguidoArt125_32"] }
  , { unidadId := "art-125-innum-33", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-34", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-35", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-36", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-37", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-38", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-39", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-40", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-41", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-42", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-125-innum-43", categoria := .regla_determinista, resumen := "Publicación de Tabla hasta el 31 de enero e indexación automática de pensiones inferiores.", funcionesAsociadas := ["mesPublicacionTablaEneroArt125_43", "diaLimitePublicacionEneroArt125_43", "publicacionTablaEnPlazoArt125_43", "requiereIndexacionAutomaticaArt125_43"] }
  , { unidadId := "art-125-innum-44", categoria := .regla_determinista, resumen := "Sanción disciplinaria a jueces de 30 a 45 días de suspensión y destitución por reincidencia.", funcionesAsociadas := ["minSuspensionJuezDiasArt125_44", "maxSuspensionJuezDiasArt125_44", "sancionJuezPorIncumplimientoValidaArt125_44"] }
  , { unidadId := "art-125-innum-45", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Derecho de la mujer embarazada a alimentos desde concepción hasta 12 meses de lactancia o post-pérdida.", funcionesAsociadas := ["duracionMaximaLactanciaMesesArt148", "coberturaAlimentosEmbarazoMesesArt148"] }
  , { unidadId := "art-149", categoria := .regla_derrotable, resumen := "Obligados a alimentos prenatales y fijación por indicios precisos, suficientes y concordantes.", funcionesAsociadas := ["procedeAlimentosPrenatalesArt149"] }
  , { unidadId := "art-150", categoria := .no_operativa, resumen := "Remisión normativa a las reglas del derecho de alimentos del hijo o hija.", funcionesAsociadas := [] }
  , { unidadId := "art-151", categoria := .no_operativa, resumen := "Objeto programático general de la adopción.", funcionesAsociadas := [] }
  , { unidadId := "art-152", categoria := .regla_derrotable, resumen := "Adopción plena exclusiva y subsistencia de impedimentos matrimoniales de origen.", funcionesAsociadas := ["efectoAdopcionPlenaArt152"] }
  , { unidadId := "art-153", categoria := .definicion, resumen := "Los 12 principios específicos rectores de la adopción.", funcionesAsociadas := ["PrincipioAdopcionArt153", "totalPrincipiosAdopcionArt153", "principioAdopcionValidoArt153"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Irrevocabilidad de la adopción y prohibición de modalidades o condiciones.", funcionesAsociadas := ["adopcionIrrevocableYSinModalidadesArt154"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Prohibición de beneficios económicos indebidos e intermediación lucrativa en adopción.", funcionesAsociadas := ["beneficioEconomicoAdopcionProhibidoArt155"] }
  , { unidadId := "art-156", categoria := .regla_derrotable, resumen := "Regla de unidad fraterna, excepción técnica motivada y veto del adolescente.", funcionesAsociadas := ["separacionHermanosPermitidaArt156"] }
  , { unidadId := "art-157", categoria := .regla_derrotable, resumen := "Límites de edad del adoptado (<18 años; excepciones 18–21 años; tope 21 años).", funcionesAsociadas := ["edadOrdinariaAdoptadoArt157", "edadMaximaExcepcionalAdoptadoArt157", "minAcogimientoAdultoAniosArt157", "minIntegracionAdolescenteAniosArt157", "gradoParentescoAdultoArt157", "ExcepcionEdadAdultoArt157", "personaAdoptablePorEdadArt157"] }
  , { unidadId := "art-158", categoria := .regla_mixta, resumen := "Causales y requisitos de declaratoria judicial de adoptabilidad (parientes 3er grado, notificación 10 días).", funcionesAsociadas := ["gradoParientesAdoptabilidadArt158", "plazoNotificacionAdoptabilidadDiasArt158", "procedeDeclaratoriaAdoptabilidadArt158"] }
  , { unidadId := "art-158-1", categoria := .regla_determinista, resumen := "Declaratoria de adoptabilidad como requisito previo indispensable para la fase administrativa.", funcionesAsociadas := ["faseAdministrativaHabilitadaArt158_1"] }
  , { unidadId := "art-158-2", categoria := .regla_determinista, resumen := "Competencia territorial del juez del domicilio del NNA en adoptabilidad por consentimiento.", funcionesAsociadas := ["juezCompetenteAdoptabilidadConsentimientoArt158_2"] }
  , { unidadId := "art-158-3", categoria := .regla_determinista, resumen := "Legitimación activa de progenitores para pedir adoptabilidad por consentimiento.", funcionesAsociadas := ["peticionAdoptabilidadConsentimientoLegitimadaArt158_3"] }
  , { unidadId := "art-158-4", categoria := .regla_determinista, resumen := "Requisitos formales y anexos obligatorios de la petición de adoptabilidad por consentimiento.", funcionesAsociadas := ["requisitosPeticionAdoptabilidadConsentimientoArt158_4"] }
  , { unidadId := "art-158-5", categoria := .regla_determinista, resumen := "Plazos judiciales de calificación (3 días), firma (3 días) y audiencia (15 días) en adoptabilidad por consentimiento.", funcionesAsociadas := ["terminoCalificacionAdoptabilidadDiasArt158_5", "terminoReconocimientoFirmaDiasArt158_5", "terminoAudienciaAdoptabilidadDiasArt158_5", "tramiteAdoptabilidadConsentimientoEnPlazoArt158_5"] }
  , { unidadId := "art-159", categoria := .regla_derrotable, resumen := "Requisitos de candidatos a adoptantes (>25 años, diferencia 14–45/10–45, pareja >3 años, sin pena >5 años).", funcionesAsociadas := ["edadMinimaAdoptanteArt159", "diffMinEdadAdoptanteArt159", "diffMinEdadHijoConyugeArt159", "diffMaxEdadAdoptanteArt159", "minAniosUnionParejaArt159", "umbralPenaAntecedenteAniosArt159", "candidatoAdoptanteElegibleArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Adopción por tutor condicionada a cesación legal y aprobación judicial de cuentas.", funcionesAsociadas := ["tutorPuedeAdoptarPupiloArt160"] }
  , { unidadId := "art-161", categoria := .regla_derrotable, resumen := "Consentimientos obligatorios y constatación judicial personal en audiencia.", funcionesAsociadas := ["consentimientosAdopcionCompletosArt161"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Asesoramiento gratuito de UTE, consentimiento informado e informe en máximo 10 días.", funcionesAsociadas := ["plazoInformeAsesoramientoDiasArt162", "asesoramientoYConsentimientoValidoArt162"] }
  , { unidadId := "art-163", categoria := .regla_derrotable, resumen := "Prohibición de adoptar por nacer o por candidatos predeterminados salvo 4to grado o hijo de cónyuge.", funcionesAsociadas := ["maxGradoParientePredeterminadoArt163", "adopcionPermitidaArt163"] }
  , { unidadId := "art-164", categoria := .regla_determinista, resumen := "Derecho de opinión del niño, niña o adolescente en fases administrativa y judicial.", funcionesAsociadas := ["participacionEnProcesoAdopcionValidaArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Objeto de fase administrativa previa y atribución privativa del Comité de Asignación Familiar.", funcionesAsociadas := ["asignacionPorAutoridadCompetenteArt165"] }
  , { unidadId := "art-166", categoria := .regla_derrotable, resumen := "Prohibición de preasignación (salvo >4 años/discapacidad/enfermedad) y de emparentamiento prematuro.", funcionesAsociadas := ["umbralEdadDificilAdopcionArt166", "preasignacionYEmparentamientoValidosArt166"] }
  , { unidadId := "art-167", categoria := .definicion, resumen := "Organismos a cargo de la fase administrativa: Unidades Técnicas y Comités de Asignación Familiar.", funcionesAsociadas := ["OrganismoFaseAdministrativaArt167", "organismoCompetenteFaseAdminArt167"] }
  , { unidadId := "art-168", categoria := .regla_derrotable, resumen := "Funciones de UTE, reserva documental y acceso del adoptado al cumplir 18 años.", funcionesAsociadas := ["edadAccesoInformesAdoptadoArt168", "accesoInformesAdopcionPermitidoArt168"] }
  , { unidadId := "art-168-1", categoria := .regla_determinista, resumen := "Estudio integral por UTE y emisión del Informe de Situación en término máximo de 45 días.", funcionesAsociadas := ["terminoInformeSituacionDiasArt168_1", "informeSituacionEnTerminoArt168_1"] }
  , { unidadId := "art-168-2", categoria := .regla_determinista, resumen := "Notificación judicial a UTE en máximo 10 días e inicio de fase administrativa.", funcionesAsociadas := ["plazoNotificacionUTEDiasArt168_2", "inicioFaseAdminPorNotificacionArt168_2"] }
  , { unidadId := "art-168-3", categoria := .regla_determinista, resumen := "Declaratoria interdisciplinaria de idoneidad con vigencia de 2 años y deber de informar cambios.", funcionesAsociadas := ["vigenciaIdoneidadAniosArt168_3", "idoneidadVigenteArt168_3"] }
  , { unidadId := "art-168-4", categoria := .regla_determinista, resumen := "Plazos de subsanación (10 días), nueva evaluación (10 días) y resolución de idoneidad (45 días).", funcionesAsociadas := ["plazoSubsanacionIdoneidadDiasArt168_4", "plazoNuevaEvaluacionDiasArt168_4", "terminoResolucionIdoneidadDiasArt168_4", "procedimientoIdoneidadEnPlazoArt168_4"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Recurso administrativo ante el Ministro contra negativa de solicitud por la UTE.", funcionesAsociadas := ["procedeRecursoMinistroArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Integración de Comités de Asignación Familiar: 3 miembros (2 ministeriales y 1 municipal).", funcionesAsociadas := ["miembrosMinisterialesComiteArt170", "miembrosMunicipalesComiteArt170", "totalMiembrosComiteArt170", "integracionComiteValidaArt170"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Requisitos e inhabilidades de miembros del Comité (agencias y parientes 4to/2do grado).", funcionesAsociadas := ["maxConsangInhabilComiteArt171", "maxAfinidadInhabilComiteArt171", "miembroComiteElegibleArt171"] }
  , { unidadId := "art-172", categoria := .regla_derrotable, resumen := "Asignación familiar y eliminación del registro ante rechazo por motivos discriminatorios.", funcionesAsociadas := ["EfectoNoAceptacionArt172", "efectoNoAceptacionAsignacionArt172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Causales obligatorias de negativa de asignación familiar.", funcionesAsociadas := ["debeNegarAsignacionArt173"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Etapa de emparentamiento con preparación previa y término máximo de 40 días.", funcionesAsociadas := ["duracionMaximaEmparentamientoDiasArt174", "emparentamientoValidoArt174"] }
  , { unidadId := "art-175", categoria := .no_operativa, resumen := "Remisión procedimental al Capítulo IV del Título X del Libro III para el juicio de adopción.", funcionesAsociadas := [] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Inscripción de sentencia en Registro Civil en término de 3 días y acceso reservado a orígenes.", funcionesAsociadas := ["terminoInscripcionRegistroCivilDiasArt176", "inscripcionYAccesoExpedienteValidoArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Causales taxativas de nulidad judicial de la adopción.", funcionesAsociadas := ["CausalNulidadAdopcionArt177", "procedeNulidadAdopcionArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Legitimación activa restringida y prescripción de acción de nulidad en 2 años.", funcionesAsociadas := ["prescripcionNulidadAdopcionAniosArt178", "accionNulidadAdopcionAdmisibleArt178"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cona_b2_pobreza_nunca_justifica_privacion_patria_potestad_art114 :
    ∀ (mig recta : Bool) (g : Nat) (susp : Bool),
      medidaPermitidaPorPobrezaOMigracionArt114 mig recta g true susp = false := by
  intro mig recta g susp
  rfl

theorem thm_cona_b2_prohibido_adn_por_nacer_art125_10 :
    adnPermitidoArt125_10 true = false := by
  rfl

theorem thm_cona_b2_prohibida_adopcion_por_nacer_art163 :
    ∀ (pred : Bool) (g : Nat) (hc idon : Bool),
      adopcionPermitidaArt163 true pred g hc idon = false := by
  intro pred g hc idon
  rfl

theorem thm_cona_b2_mayor_21_anos_nunca_adoptable_art157 :
    ∀ (edad : Nat) (ex : ExcepcionEdadAdultoArt157),
      edad > 21 → personaAdoptablePorEdadArt157 edad ex = false := by
  intro edad ex h
  unfold personaAdoptablePorEdadArt157 edadOrdinariaAdoptadoArt157 edadMaximaExcepcionalAdoptadoArt157
  have h1 : ¬ (edad < 18) := by omega
  simp [h1, h]

theorem thm_cona_b2_mora_impide_solicitar_patria_potestad_art125_28 :
    solicitudPermitidaEnMoraArt125_28 true true = false ∧
    solicitudPermitidaEnMoraArt125_28 true false = true := by
  decide

theorem thm_cona_b2_familia_acogiente_no_es_obligado_subsidiario_art125_7 :
    ∀ (techo : Bool),
      procedeDemandaAlimentosYNoSubsidiarioAcogienteArt125_7 techo true = false := by
  intro techo
  cases techo <;> rfl

theorem thm_cona_b2_multa_empleador_reincidente_triple_art125_18 :
    ∀ (p : CentavosUSD),
      (multaEmpleadorIncumplidoArt125_18 true p).valor = 3 * p.valor := by
  intro p
  unfold multaEmpleadorIncumplidoArt125_18 factorMultaReincidenciaArt125_18
  simp [Nat.mul_comm]

theorem thm_cona_b2_emparentamiento_exige_tres_requisitos_art166 :
    ∀ (pre enf just : Bool) (ed : Nat) (adop inf idon : Bool),
      (adop = false ∨ inf = false ∨ idon = false) →
      preasignacionYEmparentamientoValidosArt166 pre enf just ed true adop inf idon = false := by
  intro pre enf just ed adop inf idon h
  unfold preasignacionYEmparentamientoValidosArt166
  rcases h with rfl | rfl | rfl <;> simp

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    patriaPotestadComprendeDeberArt105 .cuidado false = true ∧
    patriaPotestadComprendeDeberArt105 .educacion true = false ∧
    ejercicioPatriaPotestadPorReconocimientoArt107 true false = true ∧
    ejercicioPatriaPotestadPorReconocimientoArt107 true true = false ∧
    determinarRepresentanteLegalArt108 false false = .ambosProgenitores ∧
    determinarRepresentanteLegalArt108 true false = .progenitorSinConflicto ∧
    determinarRepresentanteLegalArt108 true true = .curadorEspecialJudicial ∧
    autorizacionSalidaPaisValidaArt109 .conAmbosProgenitores false false false false false false = true ∧
    autorizacionSalidaPaisValidaArt109 .conUnProgenitor true false false false false false = true ∧
    autorizacionSalidaPaisValidaArt109 .conUnProgenitor false false false false false false = false ∧
    autorizacionSalidaPaisValidaArt109 .soloOConTerceros false false true false true true = true ∧
    autorizacionSalidaPaisValidaArt109 .soloOConTerceros false false true false false true = false ∧
    autorizacionSalidaAnteAutoridadValidaArt110 true false ⟨20⟩ = true ∧
    autorizacionSalidaAnteAutoridadValidaArt110 true true ⟨14⟩ = true ∧
    autorizacionSalidaAnteAutoridadValidaArt110 true true ⟨15⟩ = true ∧
    autorizacionSalidaAnteAutoridadValidaArt110 true true ⟨16⟩ = false ∧
    procedeSuspensionPatriaPotestadArt112 .ausenciaInjustificada ⟨5⟩ false = false ∧
    procedeSuspensionPatriaPotestadArt112 .ausenciaInjustificada ⟨6⟩ false = false ∧
    procedeSuspensionPatriaPotestadArt112 .ausenciaInjustificada ⟨7⟩ false = true ∧
    procedeSuspensionPatriaPotestadArt112 .alcoholismoODrogodependencia ⟨0⟩ true = true ∧
    quienEjerceTrasSuspensionArt112 false = .otroProgenitorNoInhabilitado ∧
    quienEjerceTrasSuspensionArt112 true = .tutorDesignado ∧
    procedePrivacionPatriaPotestadArt113 .faltaInteresManifiesta ⟨5⟩ false = false ∧
    procedePrivacionPatriaPotestadArt113 .faltaInteresManifiesta ⟨6⟩ false = false ∧
    procedePrivacionPatriaPotestadArt113 .faltaInteresManifiesta ⟨7⟩ false = true ∧
    procedePrivacionPatriaPotestadArt113 .modificacionSexoBiologicoNoIntersexual ⟨0⟩ true = false ∧
    procedePrivacionPatriaPotestadArt113 .modificacionSexoBiologicoNoIntersexual ⟨0⟩ false = true ∧
    procedeAdoptabilidadTrasPrivacionArt113 true true 2 = false ∧
    procedeAdoptabilidadTrasPrivacionArt113 true true 3 = false ∧
    procedeAdoptabilidadTrasPrivacionArt113 true true 4 = true := by
  decide

example :
    medidaPermitidaPorPobrezaOMigracionArt114 true false 3 false true = true ∧
    medidaPermitidaPorPobrezaOMigracionArt114 true false 4 false true = true ∧
    medidaPermitidaPorPobrezaOMigracionArt114 true false 5 false true = false ∧
    legitimadoAccionPatriaPotestadArt115 (.parienteConsanguineo 3) = true ∧
    legitimadoAccionPatriaPotestadArt115 (.parienteConsanguineo 4) = true ∧
    legitimadoAccionPatriaPotestadArt115 (.parienteConsanguineo 5) = false ∧
    legitimadoAccionPatriaPotestadArt115 .terceroSinLegitimacion = false ∧
    resolucionPatriaPotestadConProteccionValidaArt116 0 = false ∧
    resolucionPatriaPotestadConProteccionValidaArt116 1 = true ∧
    resolucionPatriaPotestadConProteccionValidaArt116 2 = true ∧
    restitucionOSustitucionPatriaPotestadValidaArt117 true true true true = true ∧
    restitucionOSustitucionPatriaPotestadValidaArt117 true true true false = false ∧
    modificacionTenenciaValidaArt119 true true true = true ∧
    modificacionTenenciaValidaArt119 true true false = false ∧
    ejecucionTenenciaSinFueroValidaArt120 true false = true ∧
    ejecucionTenenciaSinFueroValidaArt120 true true = false ∧
    activaRetornoInternacionalArt121 true = true ∧
    activaRetornoInternacionalArt121 false = false ∧
    regularVisitasArt122 false false = .visitasRegulares ∧
    regularVisitasArt122 true false = .visitasDirigidas ∧
    regularVisitasArt122 true true = .visitasNegadasPorGravedad ∧
    fijacionVisitasValidaArt123 false true = true ∧
    fijacionVisitasValidaArt123 false false = false ∧
    legitimadoVisitasExtendidasArt124 false true 3 false = true ∧
    legitimadoVisitasExtendidasArt124 false true 4 false = true ∧
    legitimadoVisitasExtendidasArt124 false true 5 false = false ∧
    procedeApremioYAllanamientoArt125 true true = true ∧
    procedeApremioYAllanamientoArt125 true false = false := by
  decide

example :
    rubroIncluidoEnAlimentosArt125_2 .educacion 8 = true ∧
    rubroIncluidoEnAlimentosArt125_2 .educacion 9 = true ∧
    rubroIncluidoEnAlimentosArt125_2 .educacion 10 = false ∧
    admiteCompensacionOTransmisionHerederosArt125_3 false false = false ∧
    admiteCompensacionOTransmisionHerederosArt125_3 true false = true ∧
    tieneDerechoAlimentosArt125_4 (.adultoEstudios 20 true) = true ∧
    tieneDerechoAlimentosArt125_4 (.adultoEstudios 21 true) = true ∧
    tieneDerechoAlimentosArt125_4 (.adultoEstudios 22 true) = false ∧
    tieneDerechoAlimentosArt125_4 (.ninoNinaOAdolescente false) = true ∧
    tieneDerechoAlimentosArt125_4 (.ninoNinaOAdolescente true) = false ∧
    esObligadoSubsidiarioElegibleArt125_5 true (.hermanoSubsidiario 20 false false) = false ∧
    esObligadoSubsidiarioElegibleArt125_5 true (.hermanoSubsidiario 21 false false) = true ∧
    esObligadoSubsidiarioElegibleArt125_5 true (.hermanoSubsidiario 22 false false) = true ∧
    legitimadoDemandaAlimentosArt125_6 false 14 = false ∧
    legitimadoDemandaAlimentosArt125_6 false 15 = false ∧
    legitimadoDemandaAlimentosArt125_6 false 16 = true ∧
    procedeDemandaAlimentosYNoSubsidiarioAcogienteArt125_7 true false = true ∧
    momentoExigibilidadArt125_8 .aumentoPension = .desdePresentacionDemandaOIncidente ∧
    momentoExigibilidadArt125_8 .reduccionPension = .desdeResolucionQueDeclara ∧
    pensionAcordadaValidaArt125_9 ⟨15000⟩ ⟨15000⟩ = true ∧
    pensionAcordadaValidaArt125_9 ⟨14999⟩ ⟨15000⟩ = false ∧
    adnPermitidoArt125_10 false = true ∧
    efectoPruebaADNArt125_10 .positivoConfirmado = .declaratoriaFiliacionYPensionDefinitiva ∧
    pruebaADNTieneValorProbatorioArt125_11 true true true true true = true ∧
    pruebaADNTieneValorProbatorioArt125_11 true false true true true = false ∧
    responsabilidadSolidariaLaboratorioArt125_12 true = true ∧
    responsabilidadSolidariaLaboratorioArt125_12 false = false ∧
    procedeNuevaPruebaADNArt125_13 true false = false ∧
    procedeNuevaPruebaADNArt125_13 true true = true := by
  decide

example :
    pagoYModalidadAlimentosValidaArt125_14 4 false false = true ∧
    pagoYModalidadAlimentosValidaArt125_14 5 false false = true ∧
    pagoYModalidadAlimentosValidaArt125_14 6 false false = false ∧
    fijacionEIndexacionPensionValidaArt125_15 ⟨10000⟩ ⟨10000⟩ 1 14 = true ∧
    fijacionEIndexacionPensionValidaArt125_15 ⟨10000⟩ ⟨10000⟩ 1 15 = true ∧
    fijacionEIndexacionPensionValidaArt125_15 ⟨10000⟩ ⟨10000⟩ 1 16 = false ∧
    totalPensionesAnualesConAdicionalesArt125_16 12 = 14 ∧
    utilidadPorAlimentadoCentavosArt125_16 ⟨100000⟩ 1 = ⟨5000⟩ ∧
    utilidadPorAlimentadoCentavosArt125_16 ⟨100000⟩ 2 = ⟨2500⟩ ∧
    permiteRevisionPensionSinCosaJuzgadaArt125_17 true = true ∧
    permiteRevisionPensionSinCosaJuzgadaArt125_17 false = false ∧
    retencionEmpleadorEnTerminoArt125_18 ⟨47⟩ = true ∧
    retencionEmpleadorEnTerminoArt125_18 ⟨48⟩ = true ∧
    retencionEmpleadorEnTerminoArt125_18 ⟨49⟩ = false ∧
    multaEmpleadorIncumplidoArt125_18 false ⟨10000⟩ = ⟨20000⟩ ∧
    multaEmpleadorIncumplidoArt125_18 true ⟨10000⟩ = ⟨30000⟩ ∧
    providenciaInicialConCuentaValidaArt125_19 true = true ∧
    providenciaInicialConCuentaValidaArt125_19 false = false ∧
    aplicaProhibicionSalidaYRegistroArt125_20 1 false = false ∧
    aplicaProhibicionSalidaYRegistroArt125_20 2 false = true ∧
    aplicaProhibicionSalidaYRegistroArt125_20 3 false = true ∧
    inhabilitadoPorMoraAlimentariaArt125_21 1 false = false ∧
    inhabilitadoPorMoraAlimentariaArt125_21 2 false = true ∧
    inhabilitadoPorMoraAlimentariaArt125_21 2 true = false ∧
    medidaCautelarSubsidiarioValidaArt125_24 true true = true ∧
    medidaCautelarSubsidiarioValidaArt125_24 true false = false ∧
    prohibicionAusentarsePrimeraProvidenciaArt125_25 true = true ∧
    prohibicionAusentarsePrimeraProvidenciaArt125_25 false = false ∧
    apremioRealAseguramientoPermitidoArt125_26 true = true ∧
    apremioRealAseguramientoPermitidoArt125_26 false = false ∧
    tienePrivilegioPrimeraClaseAlimentosArt125_30 true = true ∧
    tienePrivilegioPrimeraClaseAlimentosArt125_30 false = false ∧
    devengaInteresMoraBCEArt125_31 ⟨0⟩ = false ∧
    devengaInteresMoraBCEArt125_31 ⟨1⟩ = true ∧
    devengaInteresMoraBCEArt125_31 ⟨2⟩ = true ∧
    derechoAlimentosExtinguidoArt125_32 .muerteTitularDerecho true = true ∧
    derechoAlimentosExtinguidoArt125_32 .muerteTodosObligados false = false := by
  decide

example :
    publicacionTablaEnPlazoArt125_43 1 30 = true ∧
    publicacionTablaEnPlazoArt125_43 1 31 = true ∧
    publicacionTablaEnPlazoArt125_43 1 32 = false ∧
    publicacionTablaEnPlazoArt125_43 2 1 = false ∧
    requiereIndexacionAutomaticaArt125_43 ⟨9999⟩ ⟨10000⟩ = true ∧
    requiereIndexacionAutomaticaArt125_43 ⟨10000⟩ ⟨10000⟩ = false ∧
    sancionJuezPorIncumplimientoValidaArt125_44 false false ⟨29⟩ = false ∧
    sancionJuezPorIncumplimientoValidaArt125_44 false false ⟨30⟩ = true ∧
    sancionJuezPorIncumplimientoValidaArt125_44 false false ⟨31⟩ = true ∧
    sancionJuezPorIncumplimientoValidaArt125_44 false false ⟨44⟩ = true ∧
    sancionJuezPorIncumplimientoValidaArt125_44 false false ⟨45⟩ = true ∧
    sancionJuezPorIncumplimientoValidaArt125_44 false false ⟨46⟩ = false ∧
    coberturaAlimentosEmbarazoMesesArt148 ⟨11⟩ = true ∧
    coberturaAlimentosEmbarazoMesesArt148 ⟨12⟩ = true ∧
    coberturaAlimentosEmbarazoMesesArt148 ⟨13⟩ = false ∧
    procedeAlimentosPrenatalesArt149 false true = true ∧
    procedeAlimentosPrenatalesArt149 false false = false ∧
    efectoAdopcionPlenaArt152 true = true ∧
    efectoAdopcionPlenaArt152 false = false ∧
    principioAdopcionValidoArt153 .interesSuperiorPrevalente 11 true true = true ∧
    principioAdopcionValidoArt153 .interesSuperiorPrevalente 12 true true = true ∧
    principioAdopcionValidoArt153 .interesSuperiorPrevalente 13 true true = false ∧
    adopcionIrrevocableYSinModalidadesArt154 false false = true ∧
    adopcionIrrevocableYSinModalidadesArt154 true false = false ∧
    beneficioEconomicoAdopcionProhibidoArt155 ⟨0⟩ false = false ∧
    beneficioEconomicoAdopcionProhibidoArt155 ⟨1⟩ false = true ∧
    separacionHermanosPermitidaArt156 true false true = true ∧
    separacionHermanosPermitidaArt156 true true true = false := by
  decide

example :
    personaAdoptablePorEdadArt157 17 .sinExcepcion = true ∧
    personaAdoptablePorEdadArt157 18 .sinExcepcion = false ∧
    personaAdoptablePorEdadArt157 19 .sinExcepcion = false ∧
    personaAdoptablePorEdadArt157 20 (.parienteConsanguineo 4) = true ∧
    personaAdoptablePorEdadArt157 20 (.parienteConsanguineo 5) = true ∧
    personaAdoptablePorEdadArt157 20 (.parienteConsanguineo 6) = false ∧
    personaAdoptablePorEdadArt157 20 (.acogimientoFamiliar ⟨1⟩) = false ∧
    personaAdoptablePorEdadArt157 20 (.acogimientoFamiliar ⟨2⟩) = true ∧
    personaAdoptablePorEdadArt157 20 (.acogimientoFamiliar ⟨3⟩) = true ∧
    personaAdoptablePorEdadArt157 20 (.integracionDesdeAdolescencia ⟨3⟩) = false ∧
    personaAdoptablePorEdadArt157 20 (.integracionDesdeAdolescencia ⟨4⟩) = true ∧
    personaAdoptablePorEdadArt157 20 (.integracionDesdeAdolescencia ⟨5⟩) = true ∧
    personaAdoptablePorEdadArt157 21 .hijoDelConyuge = true ∧
    personaAdoptablePorEdadArt157 22 .hijoDelConyuge = false ∧
    procedeDeclaratoriaAdoptabilidadArt158 true true 3 true ⟨10⟩ = false ∧
    procedeDeclaratoriaAdoptabilidadArt158 true true 4 true ⟨10⟩ = true ∧
    procedeDeclaratoriaAdoptabilidadArt158 true false 0 true ⟨9⟩ = true ∧
    procedeDeclaratoriaAdoptabilidadArt158 true false 0 true ⟨10⟩ = true ∧
    procedeDeclaratoriaAdoptabilidadArt158 true false 0 true ⟨11⟩ = false ∧
    faseAdministrativaHabilitadaArt158_1 true = true ∧
    faseAdministrativaHabilitadaArt158_1 false = false ∧
    juezCompetenteAdoptabilidadConsentimientoArt158_2 true = true ∧
    juezCompetenteAdoptabilidadConsentimientoArt158_2 false = false ∧
    peticionAdoptabilidadConsentimientoLegitimadaArt158_3 true = true ∧
    peticionAdoptabilidadConsentimientoLegitimadaArt158_3 false = false ∧
    requisitosPeticionAdoptabilidadConsentimientoArt158_4 true true true = true ∧
    requisitosPeticionAdoptabilidadConsentimientoArt158_4 true false true = false ∧
    tramiteAdoptabilidadConsentimientoEnPlazoArt158_5 ⟨2⟩ ⟨3⟩ ⟨15⟩ false = true ∧
    tramiteAdoptabilidadConsentimientoEnPlazoArt158_5 ⟨3⟩ ⟨3⟩ ⟨15⟩ false = true ∧
    tramiteAdoptabilidadConsentimientoEnPlazoArt158_5 ⟨4⟩ ⟨3⟩ ⟨15⟩ false = false ∧
    tramiteAdoptabilidadConsentimientoEnPlazoArt158_5 ⟨3⟩ ⟨2⟩ ⟨15⟩ false = true ∧
    tramiteAdoptabilidadConsentimientoEnPlazoArt158_5 ⟨3⟩ ⟨4⟩ ⟨15⟩ false = false ∧
    tramiteAdoptabilidadConsentimientoEnPlazoArt158_5 ⟨3⟩ ⟨3⟩ ⟨14⟩ false = true ∧
    tramiteAdoptabilidadConsentimientoEnPlazoArt158_5 ⟨3⟩ ⟨3⟩ ⟨16⟩ false = false := by
  decide

example :
    candidatoAdoptanteElegibleArt159 true 25 5 false false false false ⟨0⟩ true false ⟨0⟩ = false ∧
    candidatoAdoptanteElegibleArt159 true 26 5 false false false false ⟨0⟩ true false ⟨0⟩ = true ∧
    candidatoAdoptanteElegibleArt159 true 30 17 false false false false ⟨0⟩ true false ⟨0⟩ = false ∧
    candidatoAdoptanteElegibleArt159 true 30 16 false false false false ⟨0⟩ true false ⟨0⟩ = true ∧
    candidatoAdoptanteElegibleArt159 true 30 15 false false false false ⟨0⟩ true false ⟨0⟩ = true ∧
    candidatoAdoptanteElegibleArt159 true 30 21 false true false false ⟨0⟩ true false ⟨0⟩ = false ∧
    candidatoAdoptanteElegibleArt159 true 30 20 false true false false ⟨0⟩ true false ⟨0⟩ = true ∧
    candidatoAdoptanteElegibleArt159 true 30 19 false true false false ⟨0⟩ true false ⟨0⟩ = true ∧
    candidatoAdoptanteElegibleArt159 true 50 6 false false false false ⟨0⟩ true false ⟨0⟩ = true ∧
    candidatoAdoptanteElegibleArt159 true 50 5 false false false false ⟨0⟩ true false ⟨0⟩ = true ∧
    candidatoAdoptanteElegibleArt159 true 50 4 false false false false ⟨0⟩ true false ⟨0⟩ = false ∧
    candidatoAdoptanteElegibleArt159 true 35 10 false false true true ⟨3⟩ true false ⟨0⟩ = false ∧
    candidatoAdoptanteElegibleArt159 true 35 10 false false true true ⟨4⟩ true false ⟨0⟩ = true ∧
    candidatoAdoptanteElegibleArt159 true 35 10 false false false false ⟨0⟩ true false ⟨4⟩ = true ∧
    candidatoAdoptanteElegibleArt159 true 35 10 false false false false ⟨0⟩ true false ⟨5⟩ = true ∧
    candidatoAdoptanteElegibleArt159 true 35 10 false false false false ⟨0⟩ true false ⟨6⟩ = false ∧
    tutorPuedeAdoptarPupiloArt160 true true = true ∧
    tutorPuedeAdoptarPupiloArt160 true false = false ∧
    consentimientosAdopcionCompletosArt161 true true true false false false false false false true = true ∧
    consentimientosAdopcionCompletosArt161 true false true false false false false false false true = false ∧
    asesoramientoYConsentimientoValidoArt162 true true ⟨9⟩ = true ∧
    asesoramientoYConsentimientoValidoArt162 true true ⟨10⟩ = true ∧
    asesoramientoYConsentimientoValidoArt162 true true ⟨11⟩ = false ∧
    adopcionPermitidaArt163 false true 3 false true = true ∧
    adopcionPermitidaArt163 false true 4 false true = true ∧
    adopcionPermitidaArt163 false true 5 false true = false ∧
    participacionEnProcesoAdopcionValidaArt164 true false true = true ∧
    participacionEnProcesoAdopcionValidaArt164 true false false = false := by
  decide

example :
    asignacionPorAutoridadCompetenteArt165 true true = true ∧
    asignacionPorAutoridadCompetenteArt165 false true = false ∧
    preasignacionYEmparentamientoValidosArt166 true false false 3 false false false false = false ∧
    preasignacionYEmparentamientoValidosArt166 true false false 4 false false false false = false ∧
    preasignacionYEmparentamientoValidosArt166 true false false 5 false false false false = true ∧
    organismoCompetenteFaseAdminArt167 .comiteAsignacionFamiliar true = true ∧
    organismoCompetenteFaseAdminArt167 .unidadTecnicaAdopciones true = false ∧
    accesoInformesAdopcionPermitidoArt168 1 17 false false = false ∧
    accesoInformesAdopcionPermitidoArt168 1 18 false false = true ∧
    accesoInformesAdopcionPermitidoArt168 1 19 false false = true ∧
    informeSituacionEnTerminoArt168_1 ⟨44⟩ = true ∧
    informeSituacionEnTerminoArt168_1 ⟨45⟩ = true ∧
    informeSituacionEnTerminoArt168_1 ⟨46⟩ = false ∧
    inicioFaseAdminPorNotificacionArt168_2 ⟨9⟩ false = true ∧
    inicioFaseAdminPorNotificacionArt168_2 ⟨10⟩ false = true ∧
    inicioFaseAdminPorNotificacionArt168_2 ⟨11⟩ false = false ∧
    idoneidadVigenteArt168_3 ⟨1⟩ false = true ∧
    idoneidadVigenteArt168_3 ⟨2⟩ false = true ∧
    idoneidadVigenteArt168_3 ⟨3⟩ false = false ∧
    procedimientoIdoneidadEnPlazoArt168_4 ⟨9⟩ ⟨10⟩ ⟨45⟩ = true ∧
    procedimientoIdoneidadEnPlazoArt168_4 ⟨10⟩ ⟨10⟩ ⟨45⟩ = true ∧
    procedimientoIdoneidadEnPlazoArt168_4 ⟨11⟩ ⟨10⟩ ⟨45⟩ = false ∧
    procedimientoIdoneidadEnPlazoArt168_4 ⟨10⟩ ⟨9⟩ ⟨45⟩ = true ∧
    procedimientoIdoneidadEnPlazoArt168_4 ⟨10⟩ ⟨11⟩ ⟨45⟩ = false ∧
    procedimientoIdoneidadEnPlazoArt168_4 ⟨10⟩ ⟨10⟩ ⟨44⟩ = true ∧
    procedimientoIdoneidadEnPlazoArt168_4 ⟨10⟩ ⟨10⟩ ⟨46⟩ = false ∧
    procedeRecursoMinistroArt169 true = true ∧
    procedeRecursoMinistroArt169 false = false := by
  decide

example :
    integracionComiteValidaArt170 2 1 = true ∧
    integracionComiteValidaArt170 1 1 = false ∧
    integracionComiteValidaArt170 3 1 = false ∧
    integracionComiteValidaArt170 2 0 = false ∧
    integracionComiteValidaArt170 2 2 = false ∧
    miembroComiteElegibleArt171 true false 3 0 = false ∧
    miembroComiteElegibleArt171 true false 4 0 = false ∧
    miembroComiteElegibleArt171 true false 5 0 = true ∧
    miembroComiteElegibleArt171 true false 0 1 = false ∧
    miembroComiteElegibleArt171 true false 0 2 = false ∧
    miembroComiteElegibleArt171 true false 0 3 = true ∧
    efectoNoAceptacionAsignacionArt172 false true = .eliminacionRegistroPorDiscriminacion ∧
    efectoNoAceptacionAsignacionArt172 false false = .rechazoMotivadoSinSancion ∧
    debeNegarAsignacionArt173 true false false = true ∧
    debeNegarAsignacionArt173 false false false = false ∧
    emparentamientoValidoArt174 true ⟨39⟩ = true ∧
    emparentamientoValidoArt174 true ⟨40⟩ = true ∧
    emparentamientoValidoArt174 true ⟨41⟩ = false ∧
    inscripcionYAccesoExpedienteValidoArt176 ⟨2⟩ true true = true ∧
    inscripcionYAccesoExpedienteValidoArt176 ⟨3⟩ true true = true ∧
    inscripcionYAccesoExpedienteValidoArt176 ⟨4⟩ true true = false ∧
    procedeNulidadAdopcionArt177 .falsedadInformesODocumentos true = true ∧
    procedeNulidadAdopcionArt177 .incumplimientoCuentasTutor false = false ∧
    accionNulidadAdopcionAdmisibleArt178 true ⟨1⟩ = true ∧
    accionNulidadAdopcionAdmisibleArt178 true ⟨2⟩ = true ∧
    accionNulidadAdopcionAdmisibleArt178 true ⟨3⟩ = false := by
  decide

example :
    procedeAdoptabilidadTrasPrivacionArt113 true true 1 = false ∧
    medidaPermitidaPorPobrezaOMigracionArt114 true false 1 false true = true ∧
    legitimadoAccionPatriaPotestadArt115 (.parienteConsanguineo 1) = true ∧
    legitimadoVisitasExtendidasArt124 false true 1 false = true ∧
    pagoYModalidadAlimentosValidaArt125_14 1 false false = true ∧
    fijacionEIndexacionPensionValidaArt125_15 ⟨10000⟩ ⟨10000⟩ 1 1 = true ∧
    publicacionTablaEnPlazoArt125_43 1 1 = true ∧
    personaAdoptablePorEdadArt157 20 (.parienteConsanguineo 1) = true ∧
    procedeDeclaratoriaAdoptabilidadArt158 true true 1 true ⟨10⟩ = false ∧
    adopcionPermitidaArt163 false true 1 false true = true ∧
    miembroComiteElegibleArt171 true false 1 0 = false := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque02
