import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COGEP.Bloque01

Formalización granular integral de las 114 unidades del Bloque01 del
**Código Orgánico General de Procesos (COGEP)**
(`codigo-organico-general-de-procesos`):
- Libro I, Título I: Disposiciones Preliminares (principios rectores, dirección del proceso,
  oralidad y comparecencia telemática, sistema dispositivo, inmediación, intimidad y publicidad, Arts. 2–8)
- Libro I, Título II: Competencia (fuero territorial general, concurrente y excluyente, tribunales
  conformados, excepción de incompetencia, conflicto de competencia judicial y administrativa 3d/10d,
  acumulación de procesos, excusa y recusación 4to/2do grado, máx 2 recusaciones, 3d/5d, 1 SBU, Arts. 9–29)
- Libro I, Título III: Sujetos del Proceso (partes, capacidad, representación NNA/jurídicas/herencia/insolvente,
  patrocinio, procurador común, naturaleza, procuración judicial y renuncia 15d, tercerías 10d/5d,
  litisconsorcio, Arts. 30–52)
- Libro II, Título I: Disposiciones Generales de Actividad Procesal (citación y SINE, 3 dirigentes
  comunidad, prescripción retroactiva 6m, notificación 24h, deprecatorios, término supletorio
  3d + 1d/100 folios, suspensión 8d, días/horas hábiles, audiencias 2d/10d y objeción grabación 24h,
  providencias judiciales 10d/10d, expropiación < 15 %, cosa juzgada, homologación extranjera 5d/30d/20d,
  nulidades procesales y de sentencia ejecutoriada, expedientes físico y electrónico, Arts. 53–115).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COGEP.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-general-de-procesos"
def codigoPadre : String := "COGEP"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9"
  , "art-10", "art-11", "art-12", "art-13", "art-14", "art-14-a", "art-15", "art-16"
  , "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24"
  , "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32"
  , "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48"
  , "art-49", "art-50", "art-51", "art-52", "art-53", "art-53-1", "art-54", "art-55-1"
  , "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64"
  , "art-65", "art-66", "art-67", "art-68", "art-68-1", "art-69", "art-70", "art-71"
  , "art-72", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-88", "art-89"
  , "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97"
  , "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-104", "art-105"
  , "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-113"
  , "art-114", "art-115"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ModoDomicilioDemandadoArt9 where
  | domicilioUnico
  | pluralidadDomiciliosRelacionEspecial
  | sinDomicilioFijoLugarHallado
  | personaJuridicaSucursalOAgencia
  | domicilioContractualNoNotificadoCambio
  deriving DecidableEq, Repr, BEq

inductive SupuestoCompetenciaConcurrenteArt10 where
  | lugarPagoOCumplimiento
  | lugarCelebracionContratoConPresencia
  | sumisionExpresaEnContrato
  | ubicacionInmueble
  | casaHabitacionVariosCantones
  | inmuebleEnDemandaMueblesEInmuebles
  | lugarCausacionDanos
  | lugarEventoDanoAmbiental
  | lugarAdministracionBienesAjenos
  | domicilioTitularAlimentosOFiliacion
  | domicilioEspecialTributario
  | domicilioActorContraEstado
  deriving DecidableEq, Repr, BEq

inductive SupuestoCompetenciaExcluyenteArt11 where
  | domicilioTrabajadorDemandado
  | ubicacionCosaLinderosAguasPosesion
  | ultimoDomicilioCausante
  | lugarAperturaSucesionInventario
  | domicilioPupiloTutelaCuraduria
  deriving DecidableEq, Repr, BEq

inductive CausalAcumulacionArt16 where
  | cosaJuzgadaOtroProceso
  | litispendenciaMismoObjeto
  | identidadPersonasCosasAcciones
  | divisionContinenciaCausa
  deriving DecidableEq, Repr, BEq

inductive SupuestoDivisionContinenciaArt17 where
  | personasYCosasAccionesDiversas
  | personasYAccionesCosasDiversas
  | accionesYCosasPersonasDiversas
  | mismaCausaPersonasYCosasDiversas
  | especieComprendidaEnGenero
  deriving DecidableEq, Repr, BEq

inductive CategoriaParteProcesalArt30 where
  | personaNatural
  | personaJuridica
  | comunidadPuebloNacionalidadColectivo
  | naturaleza
  deriving DecidableEq, Repr, BEq

inductive ModalidadProcuracionArt42 where
  | delegacionPGEUOficioSectorPublico
  | escritoReconocidoAnteJuzgador
  | poderOtorgadoAnteAutoridadCompetente
  | verbalEnAudiencia
  deriving DecidableEq, Repr, BEq

inductive TipoTerceriaArt47 where
  | excluyenteDeDominio
  | coadyuvante
  deriving DecidableEq, Repr, BEq

inductive ProcesoTerceriaArt48 where
  | ordinario
  | sumario
  | ejecucion
  deriving DecidableEq, Repr, BEq

inductive LugarNotificacionArt66 where
  | casilleroJudicial
  | domicilioJudicialElectronico
  | correoDefensorInscrito
  | correoElectronicoPersonal
  deriving DecidableEq, Repr, BEq

inductive CausalSuspensionAudienciaArt82 where
  | absolutaNecesidad
  | casoFortuitoOFuerzaMayor
  deriving DecidableEq, Repr, BEq

inductive TipoProvidenciaArt88 where
  | sentencia
  | autoInterlocutorio
  | autoSustanciacion
  deriving DecidableEq, Repr, BEq

inductive SolemnidadSustancialArt107 where
  | jurisdiccion
  | competenciaJuzgador
  | legitimidadPersoneria
  | citacionDemanda
  | notificacionConvocatoriaAudiencias
  | notificacionSentencia
  | conformacionTribunalNumeroLegal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes normativas y funciones ejecutables puras
-- ============================================================================

/-- Art. 3: dirección del proceso por la o el juzgador para evitar dilaciones innecesarias. -/
def direccionProcesoJuzgadorValidaArt3
    (controlaPartes evitaDilaciones ejerceMedidasCorrectivas : Bool) : Bool :=
  controlaPartes && evitaDilaciones && ejerceMedidasCorrectivas

/-- Art. 4: sistema oral y comparecencia telemática; negativa solo por imperiosa necesidad motivada. -/
def negativaTelematicaValidaArt4
    (imperiosaNecesidadPersonal resolucionMotivada : Bool) : Bool :=
  imperiosaNecesidadPersonal && resolucionMotivada

/-- Art. 5: impulso procesal corresponde a las partes conforme al sistema dispositivo. -/
def impulsoProcesalDispositivoValidoArt5 (impulsoPorParte : Bool) : Bool :=
  impulsoPorParte

/-- Art. 6: inmediación en audiencias; nulidad si no es conducida por el juzgador. -/
def audienciaInmediacionValidaArt6
    (conducidaPorJuzgador partesPresentes delegacionSoloFueraTerritorio : Bool) : Bool :=
  conducidaPorJuzgador && partesPresentes && delegacionSoloFueraTerritorio

/-- Art. 7: protección de datos personales en el proceso; divulgación requiere consentimiento o ley. -/
def divulgacionDatosProcesoLicitaArt7
    (consentimientoLibrePrevioExpreso obligacionLegalLegitima : Bool) : Bool :=
  consentimientoLibrePrevioExpreso || obligacionLegalLegitima

/-- Art. 8: publicidad procesal salvo excepciones por intimidad, honor, seguridad o reserva legal. -/
def informacionProcesoPublicaArt8
    (afectaIntimidadHonorOSeguridad diligenciaReservadaPorLey : Bool) : Bool :=
  !afectaIntimidadHonorOSeguridad && !diligenciaReservadaPorLey

/-- Art. 9: fuero territorial general según domicilio del demandado y modalidad aplicable. -/
def fueroTerritorialGeneralValidoArt9
    (modo : ModoDomicilioDemandadoArt9) (enLugarCorrespondiente : Bool) : Bool :=
  match modo with
  | .domicilioContractualNoNotificadoCambio => enLugarCorrespondiente
  | _ => enLugarCorrespondiente

/-- Art. 10: competencia concurrente a elección de la parte actora. -/
def competenciaConcurrenteValidaArt10
    (_s : SupuestoCompetenciaConcurrenteArt10) (elegidaPorActor : Bool) : Bool :=
  elegidaPorActor

/-- Art. 11: competencia excluyente y prohibición de renuncia de domicilio del trabajador. -/
def competenciaExcluyenteValidaArt11
    (s : SupuestoCompetenciaExcluyenteArt11) (renunciaDomicilioTrabajador enFueroExcluyente : Bool) : Bool :=
  enFueroExcluyente &&
  match s with
  | .domicilioTrabajadorDemandado => !renunciaDomicilioTrabajador
  | _ => true

/-- Art. 12: tribunales conformados (ponencia en sustanciación, tribunal en interlocutorios, conjuez en casación). -/
def actuacionTribunalValidaArt12
    (esCasacionCalificacion esAutoInterlocutorio firmaUnConjuez firmaPonente firmanTodos : Bool) : Bool :=
  if esCasacionCalificacion then firmaUnConjuez
  else if esAutoInterlocutorio then firmanTodos
  else firmaPonente

/-- Art. 13: incompetencia aceptada remite sin nulidad salvo incompetencia en razón de la materia. -/
def efectoIncompetenciaArt13 (incompetenciaPorMateria : Bool) : Bool × Bool :=
  if incompetenciaPorMateria then (true, false)
  else (false, true)

/-- Art. 14: conflicto de competencia: contestación en `3` días, resolución en `10` días, irrecurrible. -/
def terminoContestacionConflictoDiasArt14 : Dias := ⟨3⟩
def terminoResolucionConflictoDiasArt14 : Dias := ⟨10⟩

def conflictoCompetenciaEnTerminoArt14
    (diasContestacion diasResolucion : Dias) (procesoPrincipalSuspendido : Bool) : Bool :=
  procesoPrincipalSuspendido &&
  decide (diasContestacion.valor ≤ terminoContestacionConflictoDiasArt14.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionConflictoDiasArt14.valor)

def recursoContraDirimenciaPermitidoArt14 (_interponeRecurso : Bool) : Bool :=
  false

/-- Art. 14 A: conflicto entre órganos administrativos sin superior ante TCA: `3` días y `10` días. -/
def terminoAlegatosConflictoAdminDiasArt14A : Dias := ⟨3⟩
def terminoResolucionConflictoAdminDiasArt14A : Dias := ⟨10⟩

def conflictoCompetenciaAdminEnTerminoArt14A
    (sinSuperiorAdmin : Bool) (diasAlegatos diasResolucion : Dias) : Bool :=
  sinSuperiorAdmin &&
  decide (diasAlegatos.valor ≤ terminoAlegatosConflictoAdminDiasArt14A.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionConflictoAdminDiasArt14A.valor)

/-- Art. 15: atribución de Salas Especializadas de CNJ y Cortes Provinciales para dirimir conflictos. -/
def organoDirimeConflictoJudicialArt15 (esSalaEspecializadaCNJOCorteProv : Bool) : Bool :=
  esSalaEspecializadaCNJOCorteProv

/-- Art. 16: acumulación hasta audiencia preliminar o primera fase de audiencia única. -/
def procedeAcumulacionArt16
    (_c : CausalAcumulacionArt16) (antesDeFaseSaneamiento : Bool) : Bool :=
  antesDeFaseSaneamiento

/-- Art. 17: cinco supuestos que dividen la continencia de la causa. -/
def divideContinenciaCausaArt17 (_s : SupuestoDivisionContinenciaArt17) : Bool :=
  true

/-- Art. 18: tres requisitos concurrentes para autorizar acumulación. -/
def requisitosAcumulacionCumplidosArt18
    (competenteEnTodos mismoProcedimientoOAceptado mismaInstancia : Bool) : Bool :=
  competenteEnTodos && mismoProcedimientoOAceptado && mismaInstancia

/-- Art. 19: trámite de solicitud de acumulación según momento procesal. -/
def tramiteAcumulacionValidoArt19
    (convocadaAudienciaPreliminar notificoContraparte resolvioEnAudiencia : Bool) : Bool :=
  if convocadaAudienciaPreliminar then resolvioEnAudiencia
  else notificoContraparte

/-- Art. 20: resolución de acumulación por quien previno e irrecurribilidad en apelación. -/
def resolucionAcumulacionValidaArt20
    (juezQuePrevino determinaEstadoProcesal apelaResolucion : Bool) : Bool :=
  juezQuePrevino && determinaEstadoProcesal && !apelaResolucion

/-- Art. 21: acumulación a procesos concursales solo con sentencia ejecutoriada. -/
def acumulacionAConcursalPermitidaArt21 (tieneSentenciaEjecutoriada : Bool) : Bool :=
  tieneSentenciaEjecutoriada

/-- Art. 22: causales de excusa/recusación (`4`to grado consanguinidad, `2`do grado afinidad). -/
def maxGradoConsanguinidadArt22 : Nat := 4
def maxGradoAfinidadArt22 : Nat := 2

def causalExcusaRecusacionCOGEPArt22
    (gradoConsang gradoAfin : Nat) (otraCausalLegal : Bool) : Bool :=
  otraCausalLegal ||
  decide (gradoConsang ≥ 1 && gradoConsang ≤ maxGradoConsanguinidadArt22) ||
  decide (gradoAfin ≥ 1 && gradoAfin ≤ maxGradoAfinidadArt22)

/-- Art. 23: obligación de excusa o, a falta de ella, demanda de recusación. -/
def apartamientoJuzgadorProcedenteArt23 (presentoExcusa demandoRecusacion : Bool) : Bool :=
  presentoExcusa || demandoRecusacion

/-- Art. 24: veda recusar al juez de la recusación y límite de `2` recusaciones por causa principal. -/
def maxRecusacionesCausaPrincipalArt24 : Nat := 2

def recusacionAdmisibleArt24
    (contraJuezDeRecusacion : Bool) (numRecusacion : Nat)
    (huboSustitucionPrevYNewCausalNoRetardo : Bool) : Bool :=
  !contraJuezDeRecusacion &&
  (decide (numRecusacion ≤ maxRecusacionesCausaPrincipalArt24) || huboSustitucionPrevYNewCausalNoRetardo)

/-- Art. 25: suspensión de competencia tras citación al correo institucional (si retardo, solo al admitirse). -/
def competenciaSuspendidaPorRecusacionArt25
    (citadoCorreoInstitucional esPorRetardoInjustificado admitida : Bool) : Bool :=
  citadoCorreoInstitucional && (!esPorRetardoInjustificado || admitida)

/-- Art. 26: competencia para conocer recusación (mismo nivel/materia o demás miembros del tribunal). -/
def organoCompetenteRecusacionArt26
    (esTribunalColegiado otroMismoNivelYMateria miembrosNoRecusados : Bool) : Bool :=
  if esTribunalColegiado then miembrosNoRecusados else otroMismoNivelYMateria

/-- Art. 27: admisión y traslado dentro del término de `3` días. -/
def terminoAdmisionTrasladoRecusacionDiasArt27 : Dias := ⟨3⟩

def admisionYTrasladoRecusacionEnTerminoArt27 (diasAdmision diasTraslado : Dias) : Bool :=
  decide (diasAdmision.valor ≤ terminoAdmisionTrasladoRecusacionDiasArt27.valor) &&
  decide (diasTraslado.valor ≤ terminoAdmisionTrasladoRecusacionDiasArt27.valor)

/-- Art. 28: audiencia en `5` días y multa de `1` SBU al defensor si tuvo objeto dilatorio. -/
def terminoAudienciaRecusacionDiasArt28 : Dias := ⟨5⟩
def multaRecusacionIndebidaSBUArt28 : SBU := ⟨1⟩

def audienciaYSancionRecusacionArt28 (diasAudiencia : Dias) (objetoRetardoIndebido : Bool) : Bool × SBU :=
  let enTermino := decide (diasAudiencia.valor ≤ terminoAudienciaRecusacionDiasArt28.valor)
  let multa := if objetoRetardoIndebido then multaRecusacionIndebidaSBUArt28 else ⟨0⟩
  (enTermino, multa)

/-- Art. 29: en laboral y niñez/adolescencia, incompetencia solo alegable como excepción. -/
def alegacionIncompetenciaLaboralNinezValidaArt29
    (esMateriaLaboralONinez planteadaComoExcepcion : Bool) : Bool :=
  !esMateriaLaboralONinez || planteadaComoExcepcion

/-- Art. 31: capacidad procesal, adolescentes en derechos/garantías y escucha de NNA. -/
def capacidadComparecenciaValidaArt31
    (esCapaz adolescenteEnDerechos esComunidadConRep nnaEscuchado : Bool) : Bool :=
  (esCapaz || adolescenteEnDerechos || esComunidadConRep) && nnaEscuchado

/-- Art. 32: representación legal de NNA/pupilos y curador ad litem en conflicto de intereses. -/
def representacionIncapazValidaArt32
    (conflictoConProgenitor tieneRepLegal tieneCuradorAdLitem : Bool) : Bool :=
  if conflictoConProgenitor then tieneCuradorAdLitem else tieneRepLegal

/-- Art. 33: representación de persona jurídica; laboral contra quien ejerza dirección/administración. -/
def representacionPersonaJuridicaValidaArt33
    (esAccionLaboral tieneRepLegalOJudicial ejerceDireccionOAdmin : Bool) : Bool :=
  tieneRepLegalOJudicial || (esAccionLaboral && ejerceDireccionOAdmin)

/-- Art. 34: legitimación pasiva de herederos condicionada a aceptación o curador de herencia yacente. -/
def legitimacionPasivaHerenciaValidaArt34
    (aceptoHerencia demandadoCuradorHerenciaYacente : Bool) : Bool :=
  aceptoHerencia || demandadoCuradorHerenciaYacente

/-- Art. 35: insolvente representado por síndico en bienes; capacidad propia en extrapatrimoniales. -/
def comparecenciaInsolventeValidaArt35
    (derechoExtrapatrimonial representadoPorSindico : Bool) : Bool :=
  derechoExtrapatrimonial || representadoPorSindico

/-- Art. 36: patrocinio de defensor y ratificación (no aplicable a audiencia preliminar o única). -/
def patrocinioYRatificacionValidaArt36
    (tieneAutorizacionPrev esAudienciaPreliminarOUnica ratificadoEnTermino : Bool) : Bool :=
  tieneAutorizacionPrev || (!esAudienciaPreliminarOUnica && ratificadoEnTermino)

/-- Art. 37: procurador común cuando hay ≥ `2` litigantes por mismo derecho; no requiere abogado. -/
def minPartesProcuradorComunArt37 : Nat := 2

def procuracionComunValidaArt37
    (numPartesMismoDerecho : Nat) (constituyoODesignoProcurador revocado comparecioNuevo : Bool) : Bool :=
  (numPartesMismoDerecho < minPartesProcuradorComunArt37 || constituyoODesignoProcurador) &&
  (!revocado || comparecioNuevo)

/-- Art. 38: legitimación amplia para representar a la naturaleza; prohibido demandarla o reconvenirla. -/
def actuacionNaturalezaValidaArt38
    (demandadaOReconvenidaNaturaleza accionesAmbientalYTercerosSeparadas : Bool) : Bool :=
  !demandadaOReconvenidaNaturaleza && accionesAmbientalYTercerosSeparadas

/-- Art. 39: improcedencia de acción ambiental si daño ya fue remediado bajo otras leyes. -/
def procedeAccionAmbientalArt39 (yaRemediadoBajoOtrasLeyes : Bool) : Bool :=
  !yaRemediadoBajoOtrasLeyes

/-- Art. 40: prohibición de doble recuperación de indemnizaciones ambientales. -/
def dobleRecuperacionPermitidaArt40 (_reclamaDoble : Bool) : Bool :=
  false

/-- Art. 41: obligatoriedad de comparecencia personal del mandante para diligencias personales. -/
def comparecenciaMandanteDiligenciaArt41
    (esDiligenciaPersonal comparecioMandanteOExhorto : Bool) : Bool :=
  !esDiligenciaPersonal || comparecioMandanteOExhorto

/-- Art. 42: cuatro modalidades válidas de conferir procuración judicial. -/
def procuracionConferidaValidaArt42
    (m : ModalidadProcuracionArt42) (habilitantesYApostillaCompletos : Bool) : Bool :=
  match m with
  | .delegacionPGEUOficioSectorPublico => habilitantesYApostillaCompletos
  | .escritoReconocidoAnteJuzgador => habilitantesYApostillaCompletos
  | .poderOtorgadoAnteAutoridadCompetente => habilitantesYApostillaCompletos
  | .verbalEnAudiencia => habilitantesYApostillaCompletos

/-- Art. 43: actos dispositivos requieren cláusula especial tanto para procurador como defensor. -/
def actuacionProcuradorAutorizadaArt43
    (requiereClausulaEspecial tieneClausulaEspecial : Bool) : Bool :=
  !requiereClausulaEspecial || tieneClausulaEspecial

/-- Art. 44: renuncia de defensor; plazo de `15` días para nombrar reemplazo sin suspender términos. -/
def plazoNuevoProcuradorDiasArt44 : Dias := ⟨15⟩

def renunciaDefensorYReemplazoArt44
    (informadaConConstanciaAMandante : Bool) (diasParaReemplazo : Dias) : Bool :=
  informadaConConstanciaAMandante && decide (diasParaReemplazo.valor ≤ plazoNuevoProcuradorDiasArt44.valor)

/-- Art. 45: continuidad del procurador tras fallecimiento del poderdante hasta curador o herederos. -/
def procuradorContinuaPostMortemArt45
    (fallecioDespuesDemanda comparecioCuradorOHerederos : Bool) : Bool :=
  fallecioDespuesDemanda && !comparecioCuradorOHerederos

/-- Art. 46: tercería requiere perjuicio directo a un derecho, no mera expectativa. -/
def procedeTerceriaPorPerjuicioArt46 (comprometeDerecho esMeraExpectativa : Bool) : Bool :=
  comprometeDerecho && !esMeraExpectativa

/-- Art. 48: plazos de tercería: `10`d ordinario, `5`d antes sumario, ejecución hasta audiencia;
    inadmisible con adjudicación en firme. -/
def terminoTerceriaOrdinarioDiasArt48 : Dias := ⟨10⟩
def terminoTerceriaSumarioDiasArt48 : Dias := ⟨5⟩

def terceriaEnTerminoArt48
    (proceso : ProcesoTerceriaArt48) (dias : Dias)
    (enVentanaEjecucion adjudicacionEnFirme : Bool) : Bool :=
  !adjudicacionEnFirme &&
  match proceso with
  | .ordinario => decide (dias.valor ≤ terminoTerceriaOrdinarioDiasArt48.valor)
  | .sumario => decide (dias.valor ≥ terminoTerceriaSumarioDiasArt48.valor)
  | .ejecucion => enVentanaEjecucion

/-- Art. 49: anuncio de pruebas en solicitud y porte en audiencia de ejecución. -/
def terceroCumplePruebaArt49 (anuncioEnSolicitud esEjecucion portaEnAudiencia : Bool) : Bool :=
  anuncioEnSolicitud && (!esEjecucion || portaEnAudiencia)

/-- Art. 50: tercero admitido tiene mismos derechos, deberes y efectos de resoluciones. -/
def efectosTerceroAceptadoArt50 (intervencionAceptada : Bool) : Bool :=
  intervencionAceptada

/-- Art. 51: litisconsorcio entre ≥ `2` personas con pretensiones conexas o afectación mutua. -/
def minLitigantesLitisconsorcioArt51 : Nat := 2

def procedeLitisconsorcioArt51 (numLitigantes : Nat) (conexidadOEfecto : Bool) : Bool :=
  conexidadOEfecto && decide (numLitigantes ≥ minLitigantesLitisconsorcioArt51)

/-- Art. 52: actos de un litisconsorte no aprovechan ni perjudican a los demás salvo ley. -/
def actoLitisconsorteAfectaAOtroArt52 (disposicionLegalExpresa : Bool) : Bool :=
  disposicionLegalExpresa

/-- Art. 53: citación, citación tácita y publicación íntegra en sistema del CJ. -/
def citacionValidaYPublicadaArt53
    (formaLegalOTacita publicadaIntegraEnSistemaCJ : Bool) : Bool :=
  formaLegalOTacita && publicadaIntegraEnSistemaCJ

/-- Art. 53.1: citación telemática obligatoria al sector público vía SINE. -/
def citacionSectorPublicoSINEValidaArt53_1 (viaSINE : Bool) : Bool :=
  viaSINE

/-- Art. 54: citación personal con entrega de demanda/providencias y acta del citador. -/
def citacionPersonalValidaArt54 (entregaPersonalORepLegal elaboroActa : Bool) : Bool :=
  entregaPersonalORepLegal && elaboroActa

/-- Art. 55.1: citación en domicilio electrónico pactado en contrato y razón de boletas. -/
def citacionDomicilioElectronicoValidaArt55_1
    (pactoExpresoEnContrato constanciaBoletasActuario : Bool) : Bool :=
  pactoExpresoEnContrato && constanciaBoletasActuario

/-- Art. 57: citación a ecuatorianos en el exterior mediante exhorto consular. -/
def citacionExteriorExhortoValidaArt57 (domicilioConocido exhortoConsular : Bool) : Bool :=
  domicilioConocido && exhortoConsular

/-- Art. 58: citación a herederos conocidos (personal/boleta) y desconocidos (prensa). -/
def citacionHerederosValidaArt58 (esConocido personalOBoleta medioComunicacion : Bool) : Bool :=
  if esConocido then personalOBoleta else medioComunicacion

/-- Art. 59: citación a comunidades mediante entrega a `3` dirigentes, carteles y lengua propia. -/
def minDirigentesCitacionComunidadArt59 : Nat := 3

def citacionComunidadValidaArt59
    (numDirigentesEntregados : Nat) (cartelesFijados copiasCastellanoYIdiomaComunidad : Bool) : Bool :=
  cartelesFijados && copiasCastellanoYIdiomaComunidad &&
  decide (numDirigentesEntregados ≥ minDirigentesCitacionComunidadArt59)

/-- Art. 61: citación a agentes diplomáticos vía Ministerio de Relaciones Exteriores y nota agregada. -/
def citacionAgenteDiplomaticoValidaArt61 (viaCancilleriaPorOficio notaRecepcionAgregada : Bool) : Bool :=
  viaCancilleriaPorOficio && notaRecepcionAgregada

/-- Art. 62: citador impedido únicamente cuando datos hacen imposible determinar lugar. -/
def citadorPuedeAbstenerseArt62 (imposibleDeterminarLugar defectoFormalSubsanable : Bool) : Bool :=
  imposibleDeterminarLugar && !defectoFormalSubsanable

/-- Art. 63: contenido obligatorio del acta de citación. -/
def actaCitacionValidaArt63 (nombreCompleto formaCitacion fechaHoraLugar : Bool) : Bool :=
  nombreCompleto && formaCitacion && fechaHoraLugar

/-- Art. 64: interrupción de prescripción retroactiva si se cita dentro de `6` meses de presentada. -/
def plazoCitacionRetroactivaPrescripcionMesesArt64 : Meses := ⟨6⟩

def prescripcionInterrumpidaRetroactivaArt64 (mesesDesdeDemanda : Meses) : Bool :=
  decide (mesesDesdeDemanda.valor ≤ plazoCitacionRetroactivaPrescripcionMesesArt64.valor)

/-- Art. 65: notificación de providencias dentro de las `24` horas siguientes al pronunciamiento. -/
def plazoNotificacionProvidenciaHorasArt65 : Horas := ⟨24⟩

def notificacionEnPlazoArt65 (horasDesdePronunciamiento : Horas) : Bool :=
  decide (horasDesdePronunciamiento.valor ≤ plazoNotificacionProvidenciaHorasArt65.valor)

/-- Art. 66: idoneidad de lugares señalados para recibir notificaciones. -/
def lugarNotificacionIdoneoArt66 (_l : LugarNotificacionArt66) : Bool :=
  true

/-- Art. 67: notificación en persona en audiencia o por `1` boleta si ausente. -/
def boletasNotificacionAusenteArt67 : Nat := 1

def notificacionAudienciaValidaArt67 (presente : Bool) (boletasEntregadas : Nat) : Bool :=
  presente || decide (boletasEntregadas ≥ boletasNotificacionAusenteArt67)

/-- Art. 68: registro de notificaciones en sistema con lugar, día y hora. -/
def registroNotificacionCompletoArt68 (lugar dia hora : Bool) : Bool :=
  lugar && dia && hora

/-- Art. 68.1: notificación a herederos por fallecimiento (`1` boleta o `1` publicación en prensa). -/
def publicacionesPrensaHerederosArt68_1 : Nat := 1

def notificacionHerederosFallecidoValidaArt68_1
    (conocido personalO1Boleta : Bool) (publicacionesPrensa : Nat) (contieneExtracto : Bool) : Bool :=
  if conocido then personalO1Boleta
  else contieneExtracto && decide (publicacionesPrensa ≥ publicacionesPrensaHerederosArt68_1)

/-- Art. 69: comunicaciones judiciales registradas por medio físico o digital. -/
def comunicacionAutoridadValidaArt69 (registradaEnProceso medioFisicoODigital : Bool) : Bool :=
  registradaEnProceso && medioFisicoODigital

/-- Art. 70: comunicaciones al extranjero vía exhorto o carta rogatoria conforme tratados. -/
def comunicacionExtranjeroValidaArt70 (exhortoOCartaRogatoria conformeTratados : Bool) : Bool :=
  exhortoOCartaRogatoria && conformeTratados

/-- Art. 71: deber inmediato y claro de entregar información requerida por el juzgador. -/
def requerimientoInfoCumplidoArt71 (inmediata clara : Bool) : Bool :=
  inmediata && clara

/-- Art. 72: deprecatorio/comisión dentro del país; prohibido para audiencias y práctica de pruebas. -/
def deprecatorioPermitidoArt72 (dentroTerritorio esAudienciaOPrueba : Bool) : Bool :=
  dentroTerritorio && !esAudienciaOPrueba

/-- Art. 74: término supletorio para providencias: `3` días + `1` día adicional por cada `100` folios. -/
def terminoBaseProvidenciaDiasArt74 : Dias := ⟨3⟩
def foliosPorDiaAdicionalArt74 : Nat := 100

def terminoMaximoProvidenciaDiasArt74 (folios : Nat) : Dias :=
  ⟨terminoBaseProvidenciaDiasArt74.valor + folios / foliosPorDiaAdicionalArt74⟩

/-- Art. 75: términos legales son irrenunciables e improrrogables. -/
def terminoLegalEsRenunciableOProrrogableArt75 (_solicitaRenunciaOProrroga : Bool) : Bool :=
  false

/-- Art. 76: términos judiciales; suspensión por fuerza mayor/enfermedad/calamidad hasta `8` días. -/
def maxSuspensionTerminoDiasArt76 : Dias := ⟨8⟩

def suspensionTerminoValidaArt76
    (concedidaPorJuzgador conPruebas : Bool) (diasSuspension : Dias) (esMediacionTributaria : Bool) : Bool :=
  esMediacionTributaria ||
  (concedidaPorJuzgador && conPruebas && decide (diasSuspension.valor ≤ maxSuspensionTerminoDiasArt76.valor))

/-- Art. 77: inicio común del término desde día hábil siguiente a última citación/notificación. -/
def terminoEnCursoArt77 (diaDesdeUltimaCitacionOPrueba : Nat) : Bool :=
  decide (diaDesdeUltimaCitacionOPrueba ≥ 1)

/-- Art. 78: no corren términos en sábados, domingos ni feriados; horas hábiles del CJ. -/
def diaYHoraHabilArt78 (esSabadoODomingo esFeriadoOTralado enHorarioCJ diligenciaYaIniciada : Bool) : Bool :=
  !esSabadoODomingo && !esFeriadoOTralado && (enHorarioCJ || diligenciaYaIniciada)

/-- Art. 79: reglas generales de audiencia (inicio actora, contradicción, traductor/intérprete, no suspensión por horizontales). -/
def desarrolloAudienciaValidoArt79
    (inicioActora contradiccionGarantizada asistenciaIdiomaOAudicion : Bool) : Bool :=
  inicioActora && contradiccionGarantizada && asistenciaIdiomaOAudicion

/-- Art. 80: dirección exclusiva de audiencias por juzgador o ponente y facultades disciplinarias. -/
def direccionAudienciaValidaArt80 (dirigeJuzgadorOPonente moderaDebate : Bool) : Bool :=
  dirigeJuzgadorOPonente && moderaDebate

/-- Art. 81: presencia continua del juzgador; ausencia injustificada causa nulidad no subsanable. -/
def continuidadJuzgadorAudienciaArt81 (ausenciaInjustificada reinicioPorCasoFortuito : Bool) : Bool :=
  !ausenciaInjustificada || reinicioPorCasoFortuito

/-- Art. 82: suspensión de audiencia: `2` días por absoluta necesidad, `10` días por caso fortuito/fuerza mayor. -/
def maxSuspensionNecesidadDiasArt82 : Dias := ⟨2⟩
def maxSuspensionFuerzaMayorDiasArt82 : Dias := ⟨10⟩

def suspensionAudienciaValidaArt82 (causal : CausalSuspensionAudienciaArt82) (dias : Dias) : Bool :=
  match causal with
  | .absolutaNecesidad => decide (dias.valor ≤ maxSuspensionNecesidadDiasArt82.valor)
  | .casoFortuitoOFuerzaMayor => decide (dias.valor ≤ maxSuspensionFuerzaMayorDiasArt82.valor)

/-- Art. 83: grabación oficial exclusiva, restricción de copias protegidas y objeción hasta `24` horas. -/
def plazoObjecionGrabacionHorasArt83 : Horas := ⟨24⟩

def grabacionYObjecionAudienciaArt83
    (grabacionOficial difusionMedios vulneraNNAOSecretoTributario entregaCopia : Bool) (horasObjecion : Horas) : Bool :=
  grabacionOficial && !difusionMedios &&
  (!vulneraNNAOSecretoTributario || !entregaCopia) &&
  decide (horasObjecion.valor ≤ plazoObjecionGrabacionHorasArt83.valor)

/-- Art. 84: deber de respeto, silencio y prohibición de elementos perturbadores en audiencias. -/
def comportamientoAudienciaPermitidoArt84 (guardaRespetoYSilencio portaElementoPerturbador : Bool) : Bool :=
  guardaRespetoYSilencio && !portaElementoPerturbador

/-- Art. 85: libre comunicación entre partes y defensores sin perturbar el orden. -/
def comunicacionConDefensorPermitidaArt85 (perturbaOrden : Bool) : Bool :=
  !perturbaOrden

/-- Art. 86: comparecencia personal obligatoria a audiencias salvo 3 excepciones legales. -/
def comparecenciaAudienciaValidaArt86
    (personal procuradorConClausulaTransigir delegadoPublicoAcreditado videoconferenciaAutorizada : Bool) : Bool :=
  personal || procuradorConClausulaTransigir || delegadoPublicoAcreditado || videoconferenciaAutorizada

/-- Art. 89: motivación obligatoria de sentencias y autos bajo pena de nulidad (apelación/casación). -/
def motivacionProvidenciaValidaArt89
    (enunciaNormasYPrincipios explicaPertinencia valoraPruebas : Bool) : Bool :=
  enunciaNormasYPrincipios && explicaPertinencia && valoraPruebas

/-- Art. 90: siete requisitos formales mínimos de todo pronunciamiento judicial escrito. -/
def contenidoPronunciamientoEscritoValidoArt90
    (juzgador fechaYLugar partes antecedentes motivacion decision firma : Bool) : Bool :=
  juzgador && fechaYLugar && partes && antecedentes && motivacion && decision && firma

/-- Art. 91: iura novit curia sin conceder más ni distinto ni hechos ajenos a los alegados. -/
def correccionDerechoCongruenteArt91
    (corrigeErrorDerecho otorgaMasODistintoALoPretendido usaHechosDistintos : Bool) : Bool :=
  corrigeErrorDerecho && !otorgaMasODistintoALoPretendido && !usaHechosDistintos

/-- Art. 92: congruencia, claridad y precisión de la sentencia sobre puntos litigiosos. -/
def sentenciaCongruenteArt92 (claraYPrecisa resuelveTodasPeticiones : Bool) : Bool :=
  claraYPrecisa && resuelveTodasPeticiones

/-- Art. 93: decisión oral en audiencia; suspensión máx `10`d por complejidad; notificación escrita máx `10`d. -/
def maxSuspensionDecisionOralDiasArt93 : Dias := ⟨10⟩
def maxNotificacionEscritaSentenciaDiasArt93 : Dias := ⟨10⟩

def emisionYNotificacionSentenciaEnTerminoArt93
    (suspendidaPorComplejidad : Bool) (diasSuspension diasNotificacionEscrita : Dias) : Bool :=
  (!suspendidaPorComplejidad || decide (diasSuspension.valor ≤ maxSuspensionDecisionOralDiasArt93.valor)) &&
  decide (diasNotificacionEscrita.valor ≤ maxNotificacionEscritaSentenciaDiasArt93.valor)

/-- Art. 94: contenido mínimo de resoluciones de fondo dictadas en audiencia. -/
def resolucionFondoAudienciaValidaArt94
    (pronunciamientoFondo determinaCosaCantidadOHecho resuelveIndemnizacionInteresesCostas : Bool) : Bool :=
  pronunciamientoFondo && determinaCosaCantidadOHecho && resuelveIndemnizacionInteresesCostas

/-- Art. 95: requisitos de sentencia escrita, traducción kichwa/shuar y extracto comprensible para NNA. -/
def sentenciaEscritaCompletaArt95
    (nueveRequisitosBasicos requiereTraduccionKichwaOShuar traducida involucraNNA tieneExtractoComprensible : Bool) : Bool :=
  nueveRequisitosBasicos &&
  (!requiereTraduccionKichwaOShuar || traducida) &&
  (!involucraNNA || tieneExtractoComprensible)

/-- Art. 96: sentencia de expropiación y orden de expropiación total si remanente < `15 %` (`1500` bps). -/
def bpsUmbralRemanenteExpropiacionTotalArt96 : PuntosBase := ⟨1500⟩

def procedeExpropiacionTotalPorRemanenteArt96
    (valorRemanente valorTotalPropiedad : Nat) (cancelaGravamenes : Bool) : Bool :=
  cancelaGravamenes &&
  decide (valorRemanente < aplicarPuntosBase valorTotalPropiedad bpsUmbralRemanenteExpropiacionTotalArt96)

/-- Art. 97: efecto relativo de sentencias y autos (solo partes que litigaron salvo ley). -/
def sentenciaObligaATerceroArt97 (litigoEnProceso excepcionLegal : Bool) : Bool :=
  litigoEnProceso || excepcionLegal

/-- Art. 98: fijación de importe de daños y perjuicios o bases de liquidación. -/
def fijacionDanosPerjuiciosValidaArt98 (fijaImporte estableceBasesLiquidacion : Bool) : Bool :=
  fijaImporte || estableceBasesLiquidacion

/-- Art. 99: cuatro causales de cosa juzgada y modificabilidad de auto interlocutorio no definitivo. -/
def pasaACosaJuzgadaArt99
    (sinRecurso acuerdoPartes vencioTermino recursosResueltosODesistidos : Bool) : Bool :=
  sinRecurso || acuerdoPartes || vencioTermino || recursosResueltosODesistidos

/-- Art. 100: cesación de competencia tras sentencia salvo aclaración/ampliación o error material/cálculo. -/
def modificacionSentenciaPermitidaArt100
    (cambiaSentidoDecision esAclaracionOAmpliacionEnTermino esErrorEscrituraOCalculo : Bool) : Bool :=
  !cambiaSentidoDecision && (esAclaracionOAmpliacionEnTermino || esErrorEscrituraOCalculo)

/-- Art. 101: cosa juzgada material exige identidad subjetiva y objetiva (resolutiva y motivación). -/
def existeCosaJuzgadaMaterialArt101 (identidadSubjetiva identidadObjetiva : Bool) : Bool :=
  identidadSubjetiva && identidadObjetiva

/-- Art. 102: competencia de Corte Provincial para homologación y primer nivel para ejecución extranjera. -/
def competenciaHomologacionYEjecucionExtranjeraArt102
    (esHomologacion salaCorteProvDomicilioRequerido juezPrimerNivelDomicilioOBienes : Bool) : Bool :=
  if esHomologacion then salaCorteProvDomicilioRequerido else juezPrimerNivelDomicilioOBienes

/-- Art. 103: prohibición de revisión sobre el asunto de fondo de actos extranjeros homologados. -/
def procedeRevisionFondoHomologacionArt103 (_solicitaRevisionFondo : Bool) : Bool :=
  false

/-- Art. 104: cinco requisitos de homologación y requisitos reforzados contra el Estado. -/
def requisitosHomologacionCumplidosArt104
    (cincoRequisitosBasicos contraEstadoNoComercial cumpleConstitucionYReciprocidad : Bool) : Bool :=
  cincoRequisitosBasicos && (!contraEstadoNoComercial || cumpleConstitucionYReciprocidad)

/-- Art. 105: plazos de homologación: `5`d oposición, `30`d resolución, `20`d convocatoria audiencia. -/
def terminoOposicionHomologacionDiasArt105 : Dias := ⟨5⟩
def terminoResolucionHomologacionDiasArt105 : Dias := ⟨30⟩
def terminoConvocatoriaAudienciaHomologacionDiasArt105 : Dias := ⟨20⟩

def tramiteHomologacionEnTerminoArt105
    (diasOposicion diasResolucion diasConvocatoriaAudiencia : Dias) (hayOposicion : Bool) : Bool :=
  decide (diasResolucion.valor ≤ terminoResolucionHomologacionDiasArt105.valor) &&
  (!hayOposicion || (decide (diasOposicion.valor ≤ terminoOposicionHomologacionDiasArt105.valor) &&
                     decide (diasConvocatoriaAudiencia.valor ≤ terminoConvocatoriaAudienciaHomologacionDiasArt105.valor)))

/-- Art. 106: eficacia probatoria de sentencia o acta extranjera condicionada a homologación previa. -/
def eficaciaProbatoriaExtranjeraValidaArt106 (previamenteHomologada : Bool) : Bool :=
  previamenteHomologada

/-- Art. 107: siete solemnidades sustanciales comunes y especificidad de la nulidad procesal. -/
def procedeNulidadProcesalArt107 (_s : SolemnidadSustancialArt107) (senaloExpresamenteLey : Bool) : Bool :=
  senaloExpresamenteLey

/-- Art. 108: nulidad por falta de citación requiere indefensión efectiva y reclamo. -/
def procedeNulidadFaltaCitacionArt108
    (omitioCitacion impidioExcepcionesODefensa reclamoOmision : Bool) : Bool :=
  omitioCitacion && impidioExcepcionesODefensa && reclamoOmision

/-- Art. 109: efecto retroactivo de la nulidad al momento procesal anterior al acto nulo. -/
def efectoRetroactivoNulidadArt109 (actoDeclaradoNulo retrotraeAlAnterior : Bool) : Bool :=
  actoDeclaradoNulo && retrotraeAlAnterior

/-- Art. 110: prohibición de alegar nulidad provocada y preclusión tras audiencia preliminar/saneamiento. -/
def puedeDeclararseNulidadArt110
    (provocadaPorSolicitante discutidaEnSaneamiento invocadaEnApelacionOCasacion : Bool) : Bool :=
  !provocadaPorSolicitante && !discutidaEnSaneamiento && invocadaEnApelacionOCasacion

/-- Art. 111: nulidad en apelación debe ser determinante; inferior no puede anular lo conocido por superior. -/
def controlNulidadApelacionValidoArt111
    (reclamadaYDeterminante conocidoPorSuperior anulaInferior : Bool) : Bool :=
  reclamadaYDeterminante && !(conocidoPorSuperior && anulaInferior)

/-- Art. 112: nulidad de sentencia ejecutoriada: causales, antes de ejecución, juez distinto, no CNJ. -/
def procedeNulidadSentenciaEjecutoriadaArt112
    (causalValidaYaNoExcepcionPrevia sentenciaEjecutada mismoJuzgadorQueDicto expedidaPorCNJ : Bool) : Bool :=
  causalValidaYaNoExcepcionPrevia && !sentenciaEjecutada && !mismoJuzgadorQueDicto && !expedidaPorCNJ

/-- Art. 113: reposición de expediente físico sobre impresiones certificadas del expediente electrónico. -/
def reposicionExpedienteValidaArt113 (impresionElectronicaCertificada : Bool) : Bool :=
  impresionElectronicaCertificada

/-- Art. 114: expediente físico contiene escritos y registros de realización oral (no su contenido). -/
def contenidoExpedienteFisicoValidoArt114
    (documentosEscritos registroRealizacionOral incluyeContenidoOral : Bool) : Bool :=
  documentosEscritos && registroRealizacionOral && !incluyeContenidoOral

/-- Art. 115: expediente electrónico: publicidad salvo ley, misma fuerza probatoria y preservación segura. -/
def expedienteElectronicoValidoArt115
    (publicoSalvoExcepcionLegal seguridadEIntegridad contieneCuatroElementos : Bool) : Bool :=
  publicoSalvoExcepcionLegal && seguridadEIntegridad && contieneCuatroElementos

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque01 (114/114 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .no_operativa, resumen := "Cláusula general de remisión a principios constitucionales, internacionales, COFJ y COGEP.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "Dirección del proceso por el juzgador y medidas correctivas contra dilaciones.", funcionesAsociadas := ["direccionProcesoJuzgadorValidaArt3"] }
  , { unidadId := "art-4", categoria := .regla_derrotable, resumen := "Oralidad procesal y comparecencia telemática; negativa solo por necesidad imperiosa motivada.", funcionesAsociadas := ["negativaTelematicaValidaArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Impulso procesal de las partes conforme al sistema dispositivo.", funcionesAsociadas := ["impulsoProcesalDispositivoValidoArt5"] }
  , { unidadId := "art-6", categoria := .regla_derrotable, resumen := "Inmediación en audiencias conducidas por el juzgador bajo sanción de nulidad.", funcionesAsociadas := ["audienciaInmediacionValidaArt6"] }
  , { unidadId := "art-7", categoria := .regla_derrotable, resumen := "Protección de datos personales en el proceso salvo consentimiento expreso u obligación legal.", funcionesAsociadas := ["divulgacionDatosProcesoLicitaArt7"] }
  , { unidadId := "art-8", categoria := .regla_derrotable, resumen := "Publicidad procesal salvo excepciones estrictas de intimidad, honor, seguridad o reserva.", funcionesAsociadas := ["informacionProcesoPublicaArt8"] }
  , { unidadId := "art-9", categoria := .regla_derrotable, resumen := "Competencia territorial general por domicilio del demandado, sucursales y domicilio contractual.", funcionesAsociadas := ["ModoDomicilioDemandadoArt9", "fueroTerritorialGeneralValidoArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Once supuestos de competencia concurrente a elección de la parte actora y regla contra el Estado.", funcionesAsociadas := ["SupuestoCompetenciaConcurrenteArt10", "competenciaConcurrenteValidaArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Cinco casos de competencia excluyente e irrenunciabilidad del domicilio del trabajador.", funcionesAsociadas := ["SupuestoCompetenciaExcluyenteArt11", "competenciaExcluyenteValidaArt11"] }
  , { unidadId := "art-12", categoria := .regla_derrotable, resumen := "Competencia de tribunales conformados, ponente y calificación de casación por conjuez.", funcionesAsociadas := ["actuacionTribunalValidaArt12"] }
  , { unidadId := "art-13", categoria := .regla_derrotable, resumen := "Excepción de incompetencia: remisión sin nulidad salvo incompetencia en razón de la materia.", funcionesAsociadas := ["efectoIncompetenciaArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Conflicto de competencia judicial: 3 días contestación, 10 días resolución e irrecurribilidad.", funcionesAsociadas := ["conflictoCompetenciaEnTerminoArt14", "recursoContraDirimenciaPermitidoArt14"] }
  , { unidadId := "art-14-a", categoria := .regla_determinista, resumen := "Conflicto administrativo sin superior ante TCA: 3 días argumentos y 10 días resolución.", funcionesAsociadas := ["conflictoCompetenciaAdminEnTerminoArt14A"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Atribución de Salas Especializadas de CNJ y Cortes Provinciales para dirimir conflictos.", funcionesAsociadas := ["organoDirimeConflictoJudicialArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Cuatro causales de acumulación de procesos hasta audiencia preliminar o primera fase.", funcionesAsociadas := ["CausalAcumulacionArt16", "procedeAcumulacionArt16"] }
  , { unidadId := "art-17", categoria := .definicion, resumen := "Definición de los cinco supuestos en que se divide la continencia de la causa.", funcionesAsociadas := ["SupuestoDivisionContinenciaArt17", "divideContinenciaCausaArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Tres requisitos concurrentes para autorizar la acumulación de procesos.", funcionesAsociadas := ["requisitosAcumulacionCumplidosArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Trámite inmediato de acumulación y facultad de actuar con defensor común.", funcionesAsociadas := ["tramiteAcumulacionValidoArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Contenido de la resolución de acumulación, prevención del juez e irrecurribilidad.", funcionesAsociadas := ["resolucionAcumulacionValidaArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Acumulación a procesos concursales únicamente con sentencia ejecutoriada.", funcionesAsociadas := ["acumulacionAConcursalPermitidaArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Doce causales de excusa y recusación (4to grado consanguinidad, 2do grado afinidad).", funcionesAsociadas := ["causalExcusaRecusacionCOGEPArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Deber de excusa o demanda subsidiaria de recusación contra el juzgador.", funcionesAsociadas := ["apartamientoJuzgadorProcedenteArt23"] }
  , { unidadId := "art-24", categoria := .regla_derrotable, resumen := "Inadmisibilidad contra juez de recusación y límite de 2 recusaciones salvo sustitución.", funcionesAsociadas := ["recusacionAdmisibleArt24"] }
  , { unidadId := "art-25", categoria := .regla_derrotable, resumen := "Suspensión de competencia por citación al correo institucional o admisión en retardo.", funcionesAsociadas := ["competenciaSuspendidaPorRecusacionArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Órgano competente para conocer la demanda de recusación individual o colegiada.", funcionesAsociadas := ["organoCompetenteRecusacionArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Término de 3 días para admitir la recusación y correr traslado al recusado.", funcionesAsociadas := ["admisionYTrasladoRecusacionEnTerminoArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Audiencia de recusación en 5 días y multa de 1 SBU al defensor por retardo indebido.", funcionesAsociadas := ["audienciaYSancionRecusacionArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Alegación de incompetencia en procesos laborales y de niñez solo como excepción.", funcionesAsociadas := ["alegacionIncompetenciaLaboralNinezValidaArt29"] }
  , { unidadId := "art-30", categoria := .definicion, resumen := "Definición de parte actora, demandada y cuatro categorías de partes procesales.", funcionesAsociadas := ["CategoriaParteProcesalArt30"] }
  , { unidadId := "art-31", categoria := .regla_derrotable, resumen := "Capacidad procesal, acciones de adolescentes y escucha obligatoria de NNA.", funcionesAsociadas := ["capacidadComparecenciaValidaArt31"] }
  , { unidadId := "art-32", categoria := .regla_derrotable, resumen := "Representación legal de NNA/pupilos y curador ad litem ante conflicto de intereses.", funcionesAsociadas := ["representacionIncapazValidaArt32"] }
  , { unidadId := "art-33", categoria := .regla_derrotable, resumen := "Representación de personas jurídicas y regla especial en acciones laborales.", funcionesAsociadas := ["representacionPersonaJuridicaValidaArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Legitimación pasiva de herederos tras aceptación o curador de herencia yacente.", funcionesAsociadas := ["legitimacionPasivaHerenciaValidaArt34"] }
  , { unidadId := "art-35", categoria := .regla_derrotable, resumen := "Representación del insolvente por síndico salvo derechos extrapatrimoniales.", funcionesAsociadas := ["comparecenciaInsolventeValidaArt35"] }
  , { unidadId := "art-36", categoria := .regla_derrotable, resumen := "Patrocinio de defensor, Defensoría Pública y ratificación salvo audiencia única/preliminar.", funcionesAsociadas := ["patrocinioYRatificacionValidaArt36"] }
  , { unidadId := "art-37", categoria := .regla_derrotable, resumen := "Procurador común obligatorio con 2 o más litigantes y continuidad hasta reemplazo.", funcionesAsociadas := ["procuracionComunValidaArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Representación de la naturaleza, veto de demandarla/reconvenirla y separación de acciones.", funcionesAsociadas := ["actuacionNaturalezaValidaArt38"] }
  , { unidadId := "art-39", categoria := .regla_derrotable, resumen := "Innecesariedad de acción ambiental si el daño fue remediado conforme otras leyes.", funcionesAsociadas := ["procedeAccionAmbientalArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Prohibición de doble recuperación indemnizatoria y derecho de repetición estatal.", funcionesAsociadas := ["dobleRecuperacionPermitidaArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Procuración judicial y comparecencia personal del mandante en diligencias personales.", funcionesAsociadas := ["comparecenciaMandanteDiligenciaArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Cuatro modalidades de otorgamiento de procuración judicial y requisitos del sector público.", funcionesAsociadas := ["ModalidadProcuracionArt42", "procuracionConferidaValidaArt42"] }
  , { unidadId := "art-43", categoria := .regla_derrotable, resumen := "Facultades generales del procurador y actos sujetos a cláusula especial.", funcionesAsociadas := ["actuacionProcuradorAutorizadaArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Renuncia de defensores y plazo de 15 días para nuevo procurador sin suspender términos.", funcionesAsociadas := ["renunciaDefensorYReemplazoArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Terminación de procuración y representación sucesoria provisional post-mortem.", funcionesAsociadas := ["procuradorContinuaPostMortemArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Procedencia de tercería por perjuicio directo a un derecho y no mera expectativa.", funcionesAsociadas := ["procedeTerceriaPorPerjuicioArt46"] }
  , { unidadId := "art-47", categoria := .definicion, resumen := "Definición de tercería excluyente de dominio y tercería coadyuvante.", funcionesAsociadas := ["TipoTerceriaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Términos de tercería: 10d ordinario, 5d antes sumario, ejecución sin adjudicación firme.", funcionesAsociadas := ["ProcesoTerceriaArt48", "terceriaEnTerminoArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Anuncio obligatorio de prueba en tercería y porte de pruebas en audiencia de ejecución.", funcionesAsociadas := ["terceroCumplePruebaArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Equiparación de derechos, deberes y efectos de resoluciones para tercero admitido.", funcionesAsociadas := ["efectosTerceroAceptadoArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Litisconsorcio facultativo por conexidad de causa/objeto o afectación por sentencia.", funcionesAsociadas := ["procedeLitisconsorcioArt51"] }
  , { unidadId := "art-52", categoria := .regla_derrotable, resumen := "Autonomía de actos de cada litisconsorte respecto de la contraparte salvo ley.", funcionesAsociadas := ["actoLitisconsorteAfectaAOtroArt52"] }
  , { unidadId := "art-53", categoria := .regla_mixta, resumen := "Definición de citación, citación tácita, publicación íntegra CJ y correo informativo.", funcionesAsociadas := ["citacionValidaYPublicadaArt53"] }
  , { unidadId := "art-53-1", categoria := .regla_determinista, resumen := "Citación telemática obligatoria al sector público mediante el sistema SINE.", funcionesAsociadas := ["citacionSectorPublicoSINEValidaArt53_1"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Citación personal mediante entrega al demandado o representante y acta de citación.", funcionesAsociadas := ["citacionPersonalValidaArt54"] }
  , { unidadId := "art-55-1", categoria := .regla_determinista, resumen := "Citación en domicilio electrónico contractual expreso y constancia de boletas.", funcionesAsociadas := ["citacionDomicilioElectronicoValidaArt55_1"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Citación a ecuatorianos en el exterior de domicilio conocido por exhorto consular.", funcionesAsociadas := ["citacionExteriorExhortoValidaArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Citación personal/boleta a herederos conocidos y por prensa a desconocidos.", funcionesAsociadas := ["citacionHerederosValidaArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Citación a comunidades: entrega a 3 dirigentes, carteles y copias en idioma propio.", funcionesAsociadas := ["citacionComunidadValidaArt59"] }
  , { unidadId := "art-60", categoria := .no_operativa, resumen := "Remisión legal sobre citación al Procurador General del Estado.", funcionesAsociadas := [] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Citación a agentes diplomáticos extranjeros ante CNJ vía Cancillería por oficio.", funcionesAsociadas := ["citacionAgenteDiplomaticoValidaArt61"] }
  , { unidadId := "art-62", categoria := .regla_derrotable, resumen := "Impedimento del citador limitado a imposibilidad de determinar el lugar.", funcionesAsociadas := ["citadorPuedeAbstenerseArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Requisitos del acta de citación y responsabilidad administrativa, civil y penal.", funcionesAsociadas := ["actaCitacionValidaArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Efectos de la citación e interrupción retroactiva de prescripción dentro de 6 meses.", funcionesAsociadas := ["prescripcionInterrumpidaRetroactivaArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Definición de notificación y plazo máximo de 24 horas tras pronunciamiento.", funcionesAsociadas := ["notificacionEnPlazoArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Cuatro lugares idóneos para recibir notificaciones en el proceso.", funcionesAsociadas := ["LugarNotificacionArt66", "lugarNotificacionIdoneoArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Notificación en persona en audiencia o por 1 boleta ante ausencia.", funcionesAsociadas := ["notificacionAudienciaValidaArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Registro obligatorio de notificaciones en sistema con lugar, día y hora.", funcionesAsociadas := ["registroNotificacionCompletoArt68"] }
  , { unidadId := "art-68-1", categoria := .regla_determinista, resumen := "Notificación a herederos tras fallecimiento: 1 boleta o 1 publicación con extracto.", funcionesAsociadas := ["notificacionHerederosFallecidoValidaArt68_1"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Comunicaciones a autoridades o terceros registradas por medio físico o digital.", funcionesAsociadas := ["comunicacionAutoridadValidaArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Comunicaciones a autoridades extranjeras por exhorto o carta rogatoria.", funcionesAsociadas := ["comunicacionExtranjeroValidaArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Deber inmediato y claro de informar ante requerimiento judicial.", funcionesAsociadas := ["requerimientoInfoCumplidoArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Deprecatorio o comisión nacional con exclusión de audiencias y práctica de pruebas.", funcionesAsociadas := ["deprecatorioPermitidoArt72"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Término supletorio de providencias: 3 días más 1 día adicional por cada 100 folios.", funcionesAsociadas := ["terminoMaximoProvidenciaDiasArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Irrenunciabilidad e improrrogabilidad absoluta de los términos legales.", funcionesAsociadas := ["terminoLegalEsRenunciableOProrrogableArt75"] }
  , { unidadId := "art-76", categoria := .regla_mixta, resumen := "Términos judiciales, acuerdo de partes y suspensión por fuerza mayor hasta 8 días.", funcionesAsociadas := ["suspensionTerminoValidaArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Inicio común del término desde día hábil siguiente a última citación o notificación.", funcionesAsociadas := ["terminoEnCursoArt77"] }
  , { unidadId := "art-78", categoria := .regla_derrotable, resumen := "Exclusión de sábados, domingos y feriados; horario hábil del CJ y continuación.", funcionesAsociadas := ["diaYHoraHabilArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Reglas generales de audiencias, contradicción, traducción e irrecurribilidad suspensiva.", funcionesAsociadas := ["desarrolloAudienciaValidoArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Dirección exclusiva de audiencias por juzgador o ponente y orden del debate.", funcionesAsociadas := ["direccionAudienciaValidaArt80"] }
  , { unidadId := "art-81", categoria := .regla_derrotable, resumen := "Continuidad del juzgador bajo nulidad no subsanable salvo caso fortuito o fuerza mayor.", funcionesAsociadas := ["continuidadJuzgadorAudienciaArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Suspensión de audiencia: máximo 2 días por necesidad o 10 días por fuerza mayor.", funcionesAsociadas := ["CausalSuspensionAudienciaArt82", "suspensionAudienciaValidaArt82"] }
  , { unidadId := "art-83", categoria := .regla_derrotable, resumen := "Grabación oficial exclusiva, reserva de copias y objeción dentro de 24 horas.", funcionesAsociadas := ["grabacionYObjecionAudienciaArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Deber de respeto y silencio en audiencias y prohibición de elementos perturbadores.", funcionesAsociadas := ["comportamientoAudienciaPermitidoArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Libre comunicación de las partes con sus defensores durante la audiencia.", funcionesAsociadas := ["comunicacionConDefensorPermitidaArt85"] }
  , { unidadId := "art-86", categoria := .regla_derrotable, resumen := "Comparecencia personal obligatoria a audiencias salvo tres excepciones tasadas.", funcionesAsociadas := ["comparecenciaAudienciaValidaArt86"] }
  , { unidadId := "art-88", categoria := .definicion, resumen := "Clasificación de providencias judiciales: sentencia, auto interlocutorio y sustanciación.", funcionesAsociadas := ["TipoProvidenciaArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Motivación obligatoria de sentencias y autos bajo pena de nulidad.", funcionesAsociadas := ["motivacionProvidenciaValidaArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Siete requisitos mínimos de contenido de todo pronunciamiento judicial escrito.", funcionesAsociadas := ["contenidoPronunciamientoEscritoValidoArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Corrección de errores de derecho con prohibición de ultra, extra petita y hechos ajenos.", funcionesAsociadas := ["correccionDerechoCongruenteArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Claridad, precisión y congruencia de las sentencias con los puntos litigiosos.", funcionesAsociadas := ["sentenciaCongruenteArt92"] }
  , { unidadId := "art-93", categoria := .regla_derrotable, resumen := "Decisión oral en audiencia, suspensión hasta 10 días y notificación escrita hasta 10 días.", funcionesAsociadas := ["emisionYNotificacionSentenciaEnTerminoArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Tres elementos obligatorios de las resoluciones de fondo dictadas en audiencia.", funcionesAsociadas := ["resolucionFondoAudienciaValidaArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Nueve requisitos de sentencia escrita, traducción kichwa/shuar y extracto para NNA.", funcionesAsociadas := ["sentenciaEscritaCompletaArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Contenido de sentencia de expropiación y orden total si remanente inferior al 15 %.", funcionesAsociadas := ["procedeExpropiacionTotalPorRemanenteArt96"] }
  , { unidadId := "art-97", categoria := .regla_derrotable, resumen := "Efecto relativo de sentencias y autos respecto de las partes que litigaron.", funcionesAsociadas := ["sentenciaObligaATerceroArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Fijación de importe de daños y perjuicios o bases de liquidación en fallo.", funcionesAsociadas := ["fijacionDanosPerjuiciosValidaArt98"] }
  , { unidadId := "art-99", categoria := .regla_derrotable, resumen := "Cuatro supuestos de cosa juzgada y modificabilidad de auto interlocutorio no final.", funcionesAsociadas := ["pasaACosaJuzgadaArt99"] }
  , { unidadId := "art-100", categoria := .regla_derrotable, resumen := "Inmutabilidad de sentencia tras notificación salvo aclaración o error material/cálculo.", funcionesAsociadas := ["modificacionSentenciaPermitidaArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Cosa juzgada material condicionada a identidad subjetiva y objetiva (parte y motivación).", funcionesAsociadas := ["existeCosaJuzgadaMaterialArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Competencia para homologación en Corte Provincial y ejecución en primer nivel.", funcionesAsociadas := ["competenciaHomologacionYEjecucionExtranjeraArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Fuerza internacional de fallos homologados sin revisión sobre el asunto de fondo.", funcionesAsociadas := ["procedeRevisionFondoHomologacionArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Cinco requisitos de homologación y reglas reforzadas frente al Estado.", funcionesAsociadas := ["requisitosHomologacionCumplidosArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Trámite de homologación: 5 días oposición, 30 días resolución y 20 días audiencia.", funcionesAsociadas := ["tramiteHomologacionEnTerminoArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Homologación previa obligatoria para efectos probatorios de fallos extranjeros.", funcionesAsociadas := ["eficaciaProbatoriaExtranjeraValidaArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Siete solemnidades sustanciales comunes y principio de especificidad de nulidad.", funcionesAsociadas := ["SolemnidadSustancialArt107", "procedeNulidadProcesalArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Nulidad por falta de citación condicionada a indefensión y reclamo oportuno.", funcionesAsociadas := ["procedeNulidadFaltaCitacionArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Efecto retroactivo de la nulidad al momento procesal anterior al acto viciado.", funcionesAsociadas := ["efectoRetroactivoNulidadArt109"] }
  , { unidadId := "art-110", categoria := .regla_derrotable, resumen := "Declaración de nulidad, veto a quien la provocó y preclusión tras saneamiento.", funcionesAsociadas := ["puedeDeclararseNulidadArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Control de nulidad determinante en apelación y veto de anulación por juez inferior.", funcionesAsociadas := ["controlNulidadApelacionValidoArt111"] }
  , { unidadId := "art-112", categoria := .regla_derrotable, resumen := "Nulidad de sentencia ejecutoriada no ejecutada ni dictada por Corte Nacional.", funcionesAsociadas := ["procedeNulidadSentenciaEjecutoriadaArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Reposición del expediente físico con impresiones certificadas del expediente electrónico.", funcionesAsociadas := ["reposicionExpedienteValidaArt113"] }
  , { unidadId := "art-114", categoria := .definicion, resumen := "Definición de expediente físico: escritos y registros de realización oral sin contenido.", funcionesAsociadas := ["contenidoExpedienteFisicoValidoArt114"] }
  , { unidadId := "art-115", categoria := .regla_derrotable, resumen := "Expediente electrónico, publicidad salvo ley, valor probatorio e integridad.", funcionesAsociadas := ["expedienteElectronicoValidoArt115"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cogep_b1_dirimencia_competencia_siempre_irrecurrible_art14 :
    ∀ (b : Bool), recursoContraDirimenciaPermitidoArt14 b = false := by
  intro b
  rfl

theorem thm_cogep_b1_doble_recuperacion_ambiental_siempre_prohibida_art40 :
    ∀ (b : Bool), dobleRecuperacionPermitidaArt40 b = false := by
  intro b
  rfl

theorem thm_cogep_b1_termino_legal_siempre_irrenunciable_e_improrrogable_art75 :
    ∀ (b : Bool), terminoLegalEsRenunciableOProrrogableArt75 b = false := by
  intro b
  rfl

theorem thm_cogep_b1_homologacion_nunca_revisa_fondo_art103 :
    ∀ (b : Bool), procedeRevisionFondoHomologacionArt103 b = false := by
  intro b
  rfl

theorem thm_cogep_b1_termino_providencia_al_menos_3_dias_y_monotono_art74 :
    ∀ (f1 f2 : Nat),
      f1 ≤ f2 →
      3 ≤ (terminoMaximoProvidenciaDiasArt74 f1).valor ∧
      (terminoMaximoProvidenciaDiasArt74 f1).valor ≤ (terminoMaximoProvidenciaDiasArt74 f2).valor := by
  intro f1 f2 h
  unfold terminoMaximoProvidenciaDiasArt74 terminoBaseProvidenciaDiasArt74 foliosPorDiaAdicionalArt74
  constructor
  · exact Nat.le_add_right 3 (f1 / 100)
  · exact Nat.add_le_add_left (Nat.div_le_div_right h) 3

theorem thm_cogep_b1_incompetencia_materia_anula_y_otra_conserva_art13 :
    efectoIncompetenciaArt13 true = (true, false) ∧
    efectoIncompetenciaArt13 false = (false, true) := by
  constructor <;> rfl

theorem thm_cogep_b1_nulidad_sentencia_ejecutoriada_imposible_si_ejecutada_o_cnj_art112 :
    ∀ (c m cnj : Bool),
      procedeNulidadSentenciaEjecutoriadaArt112 c true m cnj = false ∧
      ∀ (ej : Bool), procedeNulidadSentenciaEjecutoriadaArt112 c ej m true = false := by
  intro c m cnj
  constructor
  · unfold procedeNulidadSentenciaEjecutoriadaArt112
    simp
  · intro ej
    unfold procedeNulidadSentenciaEjecutoriadaArt112
    simp

theorem thm_cogep_b1_sentencia_cambiando_sentido_siempre_prohibida_art100 :
    ∀ (acl err : Bool),
      modificacionSentenciaPermitidaArt100 true acl err = false := by
  intro acl err
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    direccionProcesoJuzgadorValidaArt3 true true true = true ∧
    direccionProcesoJuzgadorValidaArt3 true false true = false ∧
    negativaTelematicaValidaArt4 true true = true ∧
    negativaTelematicaValidaArt4 false true = false ∧
    impulsoProcesalDispositivoValidoArt5 true = true ∧
    impulsoProcesalDispositivoValidoArt5 false = false ∧
    audienciaInmediacionValidaArt6 true true true = true ∧
    audienciaInmediacionValidaArt6 false true true = false ∧
    divulgacionDatosProcesoLicitaArt7 false true = true ∧
    divulgacionDatosProcesoLicitaArt7 false false = false ∧
    informacionProcesoPublicaArt8 false false = true ∧
    informacionProcesoPublicaArt8 true false = false ∧
    fueroTerritorialGeneralValidoArt9 .domicilioUnico true = true ∧
    fueroTerritorialGeneralValidoArt9 .domicilioContractualNoNotificadoCambio false = false ∧
    competenciaConcurrenteValidaArt10 .lugarPagoOCumplimiento true = true ∧
    competenciaConcurrenteValidaArt10 .domicilioActorContraEstado false = false ∧
    competenciaExcluyenteValidaArt11 .domicilioTrabajadorDemandado false true = true ∧
    competenciaExcluyenteValidaArt11 .domicilioTrabajadorDemandado true true = false ∧
    actuacionTribunalValidaArt12 true false true false false = true ∧
    actuacionTribunalValidaArt12 false true false false true = true ∧
    actuacionTribunalValidaArt12 false false false true false = true ∧
    actuacionTribunalValidaArt12 false true false true false = false ∧
    efectoIncompetenciaArt13 true = (true, false) ∧
    efectoIncompetenciaArt13 false = (false, true) ∧
    conflictoCompetenciaEnTerminoArt14 ⟨2⟩ ⟨9⟩ true = true ∧
    conflictoCompetenciaEnTerminoArt14 ⟨3⟩ ⟨10⟩ true = true ∧
    conflictoCompetenciaEnTerminoArt14 ⟨4⟩ ⟨10⟩ true = false ∧
    conflictoCompetenciaEnTerminoArt14 ⟨3⟩ ⟨11⟩ true = false ∧
    recursoContraDirimenciaPermitidoArt14 true = false ∧
    conflictoCompetenciaAdminEnTerminoArt14A true ⟨2⟩ ⟨9⟩ = true ∧
    conflictoCompetenciaAdminEnTerminoArt14A true ⟨3⟩ ⟨10⟩ = true ∧
    conflictoCompetenciaAdminEnTerminoArt14A true ⟨4⟩ ⟨10⟩ = false ∧
    conflictoCompetenciaAdminEnTerminoArt14A true ⟨3⟩ ⟨11⟩ = false ∧
    organoDirimeConflictoJudicialArt15 true = true ∧
    organoDirimeConflictoJudicialArt15 false = false ∧
    procedeAcumulacionArt16 .cosaJuzgadaOtroProceso true = true ∧
    procedeAcumulacionArt16 .cosaJuzgadaOtroProceso false = false ∧
    divideContinenciaCausaArt17 .especieComprendidaEnGenero = true ∧
    requisitosAcumulacionCumplidosArt18 true true true = true ∧
    requisitosAcumulacionCumplidosArt18 true false true = false ∧
    tramiteAcumulacionValidoArt19 true false true = true ∧
    tramiteAcumulacionValidoArt19 false true false = true ∧
    tramiteAcumulacionValidoArt19 true true false = false ∧
    resolucionAcumulacionValidaArt20 true true false = true ∧
    resolucionAcumulacionValidaArt20 true true true = false ∧
    acumulacionAConcursalPermitidaArt21 true = true ∧
    acumulacionAConcursalPermitidaArt21 false = false := by
  decide

example :
    causalExcusaRecusacionCOGEPArt22 0 0 false = false ∧
    causalExcusaRecusacionCOGEPArt22 1 0 false = true ∧
    causalExcusaRecusacionCOGEPArt22 4 0 false = true ∧
    causalExcusaRecusacionCOGEPArt22 5 0 false = false ∧
    causalExcusaRecusacionCOGEPArt22 0 1 false = true ∧
    causalExcusaRecusacionCOGEPArt22 0 2 false = true ∧
    causalExcusaRecusacionCOGEPArt22 0 3 false = false ∧
    apartamientoJuzgadorProcedenteArt23 true false = true ∧
    apartamientoJuzgadorProcedenteArt23 false false = false ∧
    recusacionAdmisibleArt24 false 1 false = true ∧
    recusacionAdmisibleArt24 false 2 false = true ∧
    recusacionAdmisibleArt24 false 3 false = false ∧
    recusacionAdmisibleArt24 false 3 true = true ∧
    recusacionAdmisibleArt24 true 1 true = false ∧
    competenciaSuspendidaPorRecusacionArt25 true false false = true ∧
    competenciaSuspendidaPorRecusacionArt25 true true false = false ∧
    competenciaSuspendidaPorRecusacionArt25 true true true = true ∧
    organoCompetenteRecusacionArt26 false true false = true ∧
    organoCompetenteRecusacionArt26 true false true = true ∧
    organoCompetenteRecusacionArt26 true true false = false ∧
    admisionYTrasladoRecusacionEnTerminoArt27 ⟨2⟩ ⟨2⟩ = true ∧
    admisionYTrasladoRecusacionEnTerminoArt27 ⟨3⟩ ⟨3⟩ = true ∧
    admisionYTrasladoRecusacionEnTerminoArt27 ⟨4⟩ ⟨3⟩ = false ∧
    admisionYTrasladoRecusacionEnTerminoArt27 ⟨3⟩ ⟨4⟩ = false ∧
    audienciaYSancionRecusacionArt28 ⟨4⟩ false = (true, ⟨0⟩) ∧
    audienciaYSancionRecusacionArt28 ⟨5⟩ true = (true, ⟨1⟩) ∧
    audienciaYSancionRecusacionArt28 ⟨6⟩ true = (false, ⟨1⟩) ∧
    alegacionIncompetenciaLaboralNinezValidaArt29 true true = true ∧
    alegacionIncompetenciaLaboralNinezValidaArt29 true false = false ∧
    capacidadComparecenciaValidaArt31 true false false true = true ∧
    capacidadComparecenciaValidaArt31 true false false false = false ∧
    representacionIncapazValidaArt32 true false true = true ∧
    representacionIncapazValidaArt32 true true false = false ∧
    representacionPersonaJuridicaValidaArt33 true false true = true ∧
    representacionPersonaJuridicaValidaArt33 false false true = false ∧
    legitimacionPasivaHerenciaValidaArt34 false true = true ∧
    legitimacionPasivaHerenciaValidaArt34 false false = false ∧
    comparecenciaInsolventeValidaArt35 true false = true ∧
    comparecenciaInsolventeValidaArt35 false false = false ∧
    patrocinioYRatificacionValidaArt36 false false true = true ∧
    patrocinioYRatificacionValidaArt36 false true true = false ∧
    procuracionComunValidaArt37 1 false false false = true ∧
    procuracionComunValidaArt37 2 false false false = false ∧
    procuracionComunValidaArt37 2 true true true = true ∧
    procuracionComunValidaArt37 3 true true false = false := by
  decide

example :
    actuacionNaturalezaValidaArt38 false true = true ∧
    actuacionNaturalezaValidaArt38 true true = false ∧
    procedeAccionAmbientalArt39 false = true ∧
    procedeAccionAmbientalArt39 true = false ∧
    dobleRecuperacionPermitidaArt40 true = false ∧
    comparecenciaMandanteDiligenciaArt41 true true = true ∧
    comparecenciaMandanteDiligenciaArt41 true false = false ∧
    procuracionConferidaValidaArt42 .verbalEnAudiencia true = true ∧
    procuracionConferidaValidaArt42 .escritoReconocidoAnteJuzgador false = false ∧
    actuacionProcuradorAutorizadaArt43 true true = true ∧
    actuacionProcuradorAutorizadaArt43 true false = false ∧
    renunciaDefensorYReemplazoArt44 true ⟨14⟩ = true ∧
    renunciaDefensorYReemplazoArt44 true ⟨15⟩ = true ∧
    renunciaDefensorYReemplazoArt44 true ⟨16⟩ = false ∧
    procuradorContinuaPostMortemArt45 true false = true ∧
    procuradorContinuaPostMortemArt45 true true = false ∧
    procedeTerceriaPorPerjuicioArt46 true false = true ∧
    procedeTerceriaPorPerjuicioArt46 true true = false ∧
    terceriaEnTerminoArt48 .ordinario ⟨9⟩ false false = true ∧
    terceriaEnTerminoArt48 .ordinario ⟨10⟩ false false = true ∧
    terceriaEnTerminoArt48 .ordinario ⟨11⟩ false false = false ∧
    terceriaEnTerminoArt48 .sumario ⟨4⟩ false false = false ∧
    terceriaEnTerminoArt48 .sumario ⟨5⟩ false false = true ∧
    terceriaEnTerminoArt48 .sumario ⟨6⟩ false false = true ∧
    terceriaEnTerminoArt48 .ejecucion ⟨0⟩ true true = false ∧
    terceroCumplePruebaArt49 true true true = true ∧
    terceroCumplePruebaArt49 true true false = false ∧
    efectosTerceroAceptadoArt50 true = true ∧
    efectosTerceroAceptadoArt50 false = false ∧
    procedeLitisconsorcioArt51 1 true = false ∧
    procedeLitisconsorcioArt51 2 true = true ∧
    procedeLitisconsorcioArt51 3 true = true ∧
    actoLitisconsorteAfectaAOtroArt52 true = true ∧
    actoLitisconsorteAfectaAOtroArt52 false = false ∧
    citacionValidaYPublicadaArt53 true true = true ∧
    citacionValidaYPublicadaArt53 true false = false ∧
    citacionSectorPublicoSINEValidaArt53_1 true = true ∧
    citacionSectorPublicoSINEValidaArt53_1 false = false ∧
    citacionPersonalValidaArt54 true true = true ∧
    citacionPersonalValidaArt54 true false = false ∧
    citacionDomicilioElectronicoValidaArt55_1 true true = true ∧
    citacionDomicilioElectronicoValidaArt55_1 false true = false ∧
    citacionExteriorExhortoValidaArt57 true true = true ∧
    citacionExteriorExhortoValidaArt57 true false = false ∧
    citacionHerederosValidaArt58 true true false = true ∧
    citacionHerederosValidaArt58 false false true = true ∧
    citacionHerederosValidaArt58 false true false = false := by
  decide

example :
    citacionComunidadValidaArt59 2 true true = false ∧
    citacionComunidadValidaArt59 3 true true = true ∧
    citacionComunidadValidaArt59 4 true true = true ∧
    citacionAgenteDiplomaticoValidaArt61 true true = true ∧
    citacionAgenteDiplomaticoValidaArt61 true false = false ∧
    citadorPuedeAbstenerseArt62 true false = true ∧
    citadorPuedeAbstenerseArt62 true true = false ∧
    actaCitacionValidaArt63 true true true = true ∧
    actaCitacionValidaArt63 true false true = false ∧
    prescripcionInterrumpidaRetroactivaArt64 ⟨5⟩ = true ∧
    prescripcionInterrumpidaRetroactivaArt64 ⟨6⟩ = true ∧
    prescripcionInterrumpidaRetroactivaArt64 ⟨7⟩ = false ∧
    notificacionEnPlazoArt65 ⟨23⟩ = true ∧
    notificacionEnPlazoArt65 ⟨24⟩ = true ∧
    notificacionEnPlazoArt65 ⟨25⟩ = false ∧
    lugarNotificacionIdoneoArt66 .casilleroJudicial = true ∧
    notificacionAudienciaValidaArt67 false 0 = false ∧
    notificacionAudienciaValidaArt67 false 1 = true ∧
    notificacionAudienciaValidaArt67 false 2 = true ∧
    registroNotificacionCompletoArt68 true true true = true ∧
    registroNotificacionCompletoArt68 true true false = false ∧
    notificacionHerederosFallecidoValidaArt68_1 false false 0 true = false ∧
    notificacionHerederosFallecidoValidaArt68_1 false false 1 true = true ∧
    notificacionHerederosFallecidoValidaArt68_1 false false 2 true = true ∧
    comunicacionAutoridadValidaArt69 true true = true ∧
    comunicacionAutoridadValidaArt69 false true = false ∧
    comunicacionExtranjeroValidaArt70 true true = true ∧
    comunicacionExtranjeroValidaArt70 true false = false ∧
    requerimientoInfoCumplidoArt71 true true = true ∧
    requerimientoInfoCumplidoArt71 true false = false ∧
    deprecatorioPermitidoArt72 true false = true ∧
    deprecatorioPermitidoArt72 true true = false ∧
    terminoMaximoProvidenciaDiasArt74 99 = ⟨3⟩ ∧
    terminoMaximoProvidenciaDiasArt74 100 = ⟨4⟩ ∧
    terminoMaximoProvidenciaDiasArt74 101 = ⟨4⟩ ∧
    terminoMaximoProvidenciaDiasArt74 200 = ⟨5⟩ ∧
    terminoLegalEsRenunciableOProrrogableArt75 true = false ∧
    suspensionTerminoValidaArt76 true true ⟨7⟩ false = true ∧
    suspensionTerminoValidaArt76 true true ⟨8⟩ false = true ∧
    suspensionTerminoValidaArt76 true true ⟨9⟩ false = false ∧
    terminoEnCursoArt77 0 = false ∧
    terminoEnCursoArt77 1 = true ∧
    terminoEnCursoArt77 2 = true ∧
    diaYHoraHabilArt78 false false true false = true ∧
    diaYHoraHabilArt78 true false true false = false := by
  decide

example :
    desarrolloAudienciaValidoArt79 true true true = true ∧
    desarrolloAudienciaValidoArt79 true false true = false ∧
    direccionAudienciaValidaArt80 true true = true ∧
    direccionAudienciaValidaArt80 false true = false ∧
    continuidadJuzgadorAudienciaArt81 false false = true ∧
    continuidadJuzgadorAudienciaArt81 true false = false ∧
    suspensionAudienciaValidaArt82 .absolutaNecesidad ⟨1⟩ = true ∧
    suspensionAudienciaValidaArt82 .absolutaNecesidad ⟨2⟩ = true ∧
    suspensionAudienciaValidaArt82 .absolutaNecesidad ⟨3⟩ = false ∧
    suspensionAudienciaValidaArt82 .casoFortuitoOFuerzaMayor ⟨9⟩ = true ∧
    suspensionAudienciaValidaArt82 .casoFortuitoOFuerzaMayor ⟨10⟩ = true ∧
    suspensionAudienciaValidaArt82 .casoFortuitoOFuerzaMayor ⟨11⟩ = false ∧
    grabacionYObjecionAudienciaArt83 true false false false ⟨23⟩ = true ∧
    grabacionYObjecionAudienciaArt83 true false false false ⟨24⟩ = true ∧
    grabacionYObjecionAudienciaArt83 true false false false ⟨25⟩ = false ∧
    comportamientoAudienciaPermitidoArt84 true false = true ∧
    comportamientoAudienciaPermitidoArt84 true true = false ∧
    comunicacionConDefensorPermitidaArt85 false = true ∧
    comunicacionConDefensorPermitidaArt85 true = false ∧
    comparecenciaAudienciaValidaArt86 false false false true = true ∧
    comparecenciaAudienciaValidaArt86 false false false false = false ∧
    motivacionProvidenciaValidaArt89 true true true = true ∧
    motivacionProvidenciaValidaArt89 true false true = false ∧
    contenidoPronunciamientoEscritoValidoArt90 true true true true true true true = true ∧
    contenidoPronunciamientoEscritoValidoArt90 true true true true true true false = false ∧
    correccionDerechoCongruenteArt91 true false false = true ∧
    correccionDerechoCongruenteArt91 true true false = false ∧
    sentenciaCongruenteArt92 true true = true ∧
    sentenciaCongruenteArt92 true false = false ∧
    emisionYNotificacionSentenciaEnTerminoArt93 true ⟨9⟩ ⟨9⟩ = true ∧
    emisionYNotificacionSentenciaEnTerminoArt93 true ⟨10⟩ ⟨10⟩ = true ∧
    emisionYNotificacionSentenciaEnTerminoArt93 true ⟨11⟩ ⟨10⟩ = false ∧
    emisionYNotificacionSentenciaEnTerminoArt93 true ⟨10⟩ ⟨11⟩ = false ∧
    resolucionFondoAudienciaValidaArt94 true true true = true ∧
    resolucionFondoAudienciaValidaArt94 true true false = false ∧
    sentenciaEscritaCompletaArt95 true true true true true = true ∧
    sentenciaEscritaCompletaArt95 true true true true false = false ∧
    procedeExpropiacionTotalPorRemanenteArt96 1499 10000 true = true ∧
    procedeExpropiacionTotalPorRemanenteArt96 1500 10000 true = false ∧
    procedeExpropiacionTotalPorRemanenteArt96 1501 10000 true = false := by
  decide

example :
    sentenciaObligaATerceroArt97 false true = true ∧
    sentenciaObligaATerceroArt97 false false = false ∧
    fijacionDanosPerjuiciosValidaArt98 false true = true ∧
    fijacionDanosPerjuiciosValidaArt98 false false = false ∧
    pasaACosaJuzgadaArt99 false false true false = true ∧
    pasaACosaJuzgadaArt99 false false false false = false ∧
    modificacionSentenciaPermitidaArt100 false true false = true ∧
    modificacionSentenciaPermitidaArt100 true true false = false ∧
    existeCosaJuzgadaMaterialArt101 true true = true ∧
    existeCosaJuzgadaMaterialArt101 true false = false ∧
    competenciaHomologacionYEjecucionExtranjeraArt102 true true false = true ∧
    competenciaHomologacionYEjecucionExtranjeraArt102 false false true = true ∧
    competenciaHomologacionYEjecucionExtranjeraArt102 true false true = false ∧
    procedeRevisionFondoHomologacionArt103 true = false ∧
    requisitosHomologacionCumplidosArt104 true true true = true ∧
    requisitosHomologacionCumplidosArt104 true true false = false ∧
    tramiteHomologacionEnTerminoArt105 ⟨4⟩ ⟨29⟩ ⟨19⟩ true = true ∧
    tramiteHomologacionEnTerminoArt105 ⟨5⟩ ⟨30⟩ ⟨20⟩ true = true ∧
    tramiteHomologacionEnTerminoArt105 ⟨6⟩ ⟨30⟩ ⟨20⟩ true = false ∧
    tramiteHomologacionEnTerminoArt105 ⟨5⟩ ⟨31⟩ ⟨20⟩ true = false ∧
    tramiteHomologacionEnTerminoArt105 ⟨5⟩ ⟨30⟩ ⟨21⟩ true = false ∧
    eficaciaProbatoriaExtranjeraValidaArt106 true = true ∧
    eficaciaProbatoriaExtranjeraValidaArt106 false = false ∧
    procedeNulidadProcesalArt107 .citacionDemanda true = true ∧
    procedeNulidadProcesalArt107 .citacionDemanda false = false ∧
    procedeNulidadFaltaCitacionArt108 true true true = true ∧
    procedeNulidadFaltaCitacionArt108 true true false = false ∧
    efectoRetroactivoNulidadArt109 true true = true ∧
    efectoRetroactivoNulidadArt109 true false = false ∧
    puedeDeclararseNulidadArt110 false false true = true ∧
    puedeDeclararseNulidadArt110 true false true = false ∧
    controlNulidadApelacionValidoArt111 true true false = true ∧
    controlNulidadApelacionValidoArt111 true true true = false ∧
    procedeNulidadSentenciaEjecutoriadaArt112 true false false false = true ∧
    procedeNulidadSentenciaEjecutoriadaArt112 true true false false = false ∧
    reposicionExpedienteValidaArt113 true = true ∧
    reposicionExpedienteValidaArt113 false = false ∧
    contenidoExpedienteFisicoValidoArt114 true true false = true ∧
    contenidoExpedienteFisicoValidoArt114 true true true = false ∧
    expedienteElectronicoValidoArt115 true true true = true ∧
    expedienteElectronicoValidoArt115 true false true = false := by
  decide

end LeyesEc.Fase7B.NivelA.COGEP.Bloque01
