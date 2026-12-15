import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COGEP.Bloque03

Formalización granular integral de las 107 unidades del Bloque03 del
**Código Orgánico General de Procesos (COGEP)**
(`codigo-organico-general-de-procesos`):
- Libro III (Títulos II–IV): prueba pericial e inspección judicial (Arts. 231–232), formas
  extraordinarias de conclusión del proceso (conciliación, transacción, retiro máx. 2 veces,
  desistimiento, allanamiento, abandono con espera de 6 meses / extinción a la 2da vez) e
  impugnación (recursos horizontales 3d/48h/24h, apelación 10d/5d y audiencia 15d/10d, casación
  30d / examen 15d / completar 5d / traslado 30d / caución 3d+10d / audiencia 30d, recurso de
  hecho 3d / remisión 5d), costas (Arts. 231–288, excl. 233, 245, 257, 276).
- Libro IV (Procesos, Títulos I–II): procedimiento ordinario (contestación 30d, reconvención
  3d+30d, audiencia preliminar 3d + 10–20d, subsanación 6d/10d, juicio 30d), contencioso
  tributario y administrativo (plazos 60d/90d/3a/5a, caución 10 % y abandono 30d en coactiva,
  caución tributaria 10 % en 25d), procedimiento sumario (hijos menores de 21 años) y
  procedimientos voluntarios (audiencia 10–20d, oposición 15d) (Arts. 289–343, excl. 330, 333).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COGEP.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-general-de-procesos"
def codigoPadre : String := "COGEP"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-231", "art-232", "art-234", "art-235", "art-236", "art-237", "art-238", "art-239"
  , "art-240", "art-241", "art-242", "art-243", "art-244", "art-246", "art-247", "art-248"
  , "art-249", "art-250", "art-251", "art-252", "art-253", "art-254", "art-255", "art-256"
  , "art-258", "art-259", "art-260", "art-261", "art-262", "art-263", "art-264", "art-265"
  , "art-266", "art-267", "art-268", "art-269", "art-270", "art-271", "art-272", "art-273"
  , "art-274", "art-275", "art-277", "art-278", "art-279", "art-280", "art-281", "art-282"
  , "art-283", "art-284", "art-285", "art-286", "art-287", "art-288", "art-289", "art-290"
  , "art-291", "art-292", "art-293", "art-294", "art-295", "art-296", "art-297", "art-298"
  , "art-299", "art-300", "art-301", "art-302", "art-303", "art-304", "art-305", "art-306"
  , "art-307", "art-308", "art-309", "art-310", "art-311", "art-312", "art-313", "art-314"
  , "art-315", "art-316", "art-317", "art-318", "art-319", "art-320", "art-321", "art-322"
  , "art-323", "art-324", "art-325", "art-326", "art-327", "art-328", "art-329", "art-331"
  , "art-332", "art-334", "art-335", "art-336", "art-337", "art-338", "art-339", "art-340"
  , "art-341", "art-342", "art-343"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ResponsableHonorariosPeritoArt232 where
  | consejoJudicatura
  | parteSolicitante
  deriving DecidableEq, Repr, BEq

inductive CausaExclusionAbandonoArt247 where
  | ordinariaCivilOMercantil
  | nnaIncapacesAdultosMayoresDiscapacidad
  | derechosLaboralesTrabajador
  | procesoVoluntario
  | accionSubjetivaContenciosaAdmin
  | etapaEjecucion
  deriving DecidableEq, Repr, BEq

inductive RecursoCOGEPArt251 where
  | aclaracion
  | reforma
  | ampliacion
  | revocatoria
  | apelacion
  | casacion
  | hecho
  deriving DecidableEq, Repr, BEq

inductive EfectoApelacionArt259 where
  | suspensivo
  | noSuspensivo
  | diferido
  deriving DecidableEq, Repr, BEq

inductive CausalCasacionArt268 where
  | nulidadOIndefensionProcesal
  | requisitosMotivacionOContradiccion
  | extraUltraOCitraPetita
  | valoracionPruebaConInfraccionSustantiva
  | infraccionDirectaNormaSustantivaOPrecedente
  | otraCausalNoTaxativa
  deriving DecidableEq, Repr, BEq

inductive ResultadoCasacionArt275 where
  | aceptadoTotal
  | aceptadoParcial
  | rechazadoTotal
  deriving DecidableEq, Repr, BEq

inductive DestinoCaucionArt275 where
  | devueltaTotalRecurrente
  | distribucionJudicialParcial
  | entregadaTotalPerjudicado
  deriving DecidableEq, Repr, BEq

inductive DomicilioCompetenteEstadoArt299 where
  | domicilioActor
  | domicilioDemandado
  deriving DecidableEq, Repr, BEq

inductive AccionContenciosaArt306 where
  | subjetivaOPlenaJurisdiccion
  | objetivaOAnulacion
  | materiaContractual
  | lesividad
  | tributariaImpugnacionODirecta
  | reglamentariaTributariaArt320_2
  | pagoIndebidoOExceso
  deriving DecidableEq, Repr, BEq

inductive ExcepcionCoactivaArt316 where
  | inexistenciaOExencion
  | extincionTotalOParcial
  | incompetenciaEjecutor
  | ilegitimidadPersoneria
  | noDeudorDirectoNiResponsable
  | reclamoOObservacionPendiente
  | facilidadesPagoOVencimiento
  | demandaContenciosoTributariaPrevia
  | duplicacionTitulos
  | nulidadAutoPagoOEjecucion
  | otraNoPrevista
  deriving DecidableEq, Repr, BEq

inductive ResultadoConsignacionArt338 where
  | faltaDepositoCosa
  | concluidoPorAceptacion
  | extinguidaPorIncomparecenciaAcreedor
  | sustanciacionSumariaPorOposicion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes numéricas y reglas ejecutables puras
-- ============================================================================

def maxRetirosDemandaArt236 : Nat := 2
def esperaNuevaDemandaAbandonoMesesArt249 : Meses := ⟨6⟩
def maxAbandonosExtingueDerechoArt249 : Nat := 2

def plazoRecursoHorizontalEscritoDiasArt255 : Dias := ⟨3⟩
def plazoTrasladoHorizontalHorasArt255 : Horas := ⟨48⟩
def plazoResolucionHorizontalHorasArt255 : Horas := ⟨24⟩

def plazoContestacionApelacionGeneralDiasArt258 : Dias := ⟨10⟩
def plazoContestacionApelacionNinezDiasArt258 : Dias := ⟨5⟩
def plazoAudienciaApelacionGeneralDiasArt260 : Dias := ⟨15⟩
def plazoAudienciaApelacionNinezDiasArt260 : Dias := ⟨10⟩

def plazoInterposicionCasacionDiasArt266 : Dias := ⟨30⟩
def plazoExamenConjuezCasacionDiasArt270 : Dias := ⟨15⟩
def plazoCompletarCasacionDiasArt270 : Dias := ⟨5⟩
def plazoContestacionCasacionDiasArt270 : Dias := ⟨30⟩
def plazoFijarCaucionCasacionDiasArt271 : Dias := ⟨3⟩
def plazoConsignarCaucionCasacionDiasArt271 : Dias := ⟨10⟩
def plazoAudienciaCasacionDiasArt272 : Dias := ⟨30⟩
def plazoRemisionNulidadCasacionDiasArt273 : Dias := ⟨30⟩

def plazoInterposicionHechoDiasArt280 : Dias := ⟨3⟩
def plazoRemisionHechoDiasArt281 : Dias := ⟨5⟩

def plazoContestacionOrdinarioDiasArt291 : Dias := ⟨30⟩
def plazoNotifReconvencionOrdinarioDiasArt291 : Dias := ⟨3⟩
def maxDiferimientosMutuoAcuerdoArt293 : Nat := 1
def plazoConvocatoriaPreliminarDiasArt292 : Dias := ⟨3⟩
def minRealizacionPreliminarDiasArt292 : Dias := ⟨10⟩
def maxRealizacionPreliminarDiasArt292 : Dias := ⟨20⟩
def plazoSubsanarDefectoFormaActorDiasArt295 : Dias := ⟨6⟩
def plazoSubsanarCapacidadOLitisDiasArt295 : Dias := ⟨10⟩
def plazoMaxAudienciaJuicioDiasArt297 : Dias := ⟨30⟩

def plazoSubjetivaYLesiDiasArt306 : Dias := ⟨90⟩
def plazoTributariaDiasArt306 : Dias := ⟨60⟩
def plazoObjetivaYDevolucionAniosArt306 : Anios := ⟨3⟩
def plazoContractualAniosArt306 : Anios := ⟨5⟩

def porcentajeCaucionCoactivaBpsArt317 : PuntosBase := ⟨1000⟩
def plazoSuspensionSinImpulsoCoactivaDiasArt317 : Dias := ⟨30⟩
def porcentajeCaucionTributariaBpsArt324 : PuntosBase := ⟨1000⟩
def plazoRendirCaucionTributariaDiasArt324 : Dias := ⟨25⟩

def edadLimiteAlimentosDivorcioAniosArt332 : Anios := ⟨21⟩
def minAudienciaVoluntarioDiasArt335 : Dias := ⟨10⟩
def maxAudienciaVoluntarioDiasArt335 : Dias := ⟨20⟩
def plazoPruebaOposicionVoluntarioDiasArt336 : Dias := ⟨15⟩

-- Prueba (cierre) y formas extraordinarias de conclusión del proceso

def fuerzaPublicaInspeccionProcedenteArt231 (debeIntervenir colaboraEfectivamente : Bool) : Bool :=
  debeIntervenir && !colaboraEfectivamente

def responsableHonorariosPeritoArt232 (solicitadaDeOficio : Bool) :
    ResponsableHonorariosPeritoArt232 :=
  if solicitadaDeOficio then .consejoJudicatura else .parteSolicitante

def efectoConciliacionArt234 (esTotal enFaseEjecucion : Bool) : Bool × Bool :=
  (esTotal, enFaseEjecucion)

def efectoTransaccionArt235 (validamenteCelebrada esTotal : Bool) : Bool × Bool :=
  (validamenteCelebrada && esTotal, validamenteCelebrada)

def retiroDemandaPermitidoArt236 (yaFueCitada : Bool) (retirosIncluyendoActual : Nat) : Bool :=
  !yaFueCitada &&
  retirosIncluyendoActual > 0 &&
  retirosIncluyendoActual ≤ maxRetirosDemandaArt236

def desistimientoPretensionAdmisibleArt237 (antesSentenciaPrimeraInstancia derechoDisponible
    noAfectaContraparteNiTerceros : Bool) : Bool :=
  antesSentenciaPrimeraInstancia && derechoDisponible && noAfectaContraparteNiTerceros

def desistimientoRecursoProduceFirmezaArt238 (antesSentenciaDefinitiva contraparteRecurrio
    contraparteTambienDesiste : Bool) : Bool :=
  antesSentenciaDefinitiva && (!contraparteRecurrio || contraparteTambienDesiste)

def desistimientoValidoArt239 (voluntarioYCapaz firmaReconocidaEnAutos aprobadoPorJuzgador
    esCondicional consentimientoContraparte : Bool) : Bool :=
  voluntarioYCapaz && firmaReconocidaEnAutos && aprobadoPorJuzgador &&
  (!esCondicional || consentimientoContraparte)

def puedeDesistirProcesoArt240 (puedeComprometerArbitraje eludeProvechoTercero
    representanteEstadoSinAutorizacionPGE actorAlimentos : Bool) : Bool :=
  puedeComprometerArbitraje && !eludeProvechoTercero &&
  !representanteEstadoSinAutorizacionPGE && !actorAlimentos

def allanamientoAceptableArt241 (antesSentencia derechoDisponible obligacionIndivisible
    todosDemandadosSeAllanan : Bool) : Bool :=
  antesSentencia && derechoDisponible && (!obligacionIndivisible || todosDemandadosSeAllanan)

def allanamientoEficazArt242 (demandadoIncapaz esPersonaJuridica derechoDisponible
    probablePorDeclaracionParte cosaJuzgadaTerceros : Bool) : Bool :=
  (!demandadoIncapaz || esPersonaJuridica) &&
  derechoDisponible && probablePorDeclaracionParte && !cosaJuzgadaTerceros

def allanamientoEstatalValidoArt243 (esEntidadEstatal autorizacionExpresaPGE : Bool) : Bool :=
  !esEntidadEstatal || autorizacionExpresaPGE

def aprobacionAllanamientoEjecutoriadoArt244 (allanamientoValido : Bool) : Bool :=
  allanamientoValido

def abandonoComputadoDesdeDiaSiguienteArt246 (diasDesdeDiaSiguienteUltimaActuacion
    plazoAbandono : Dias) : Bool :=
  decide (diasDesdeDiaSiguienteUltimaActuacion.valor ≥ plazoAbandono.valor)

def procedeAbandonoPorMateriaArt247 (causa : CausaExclusionAbandonoArt247) : Bool :=
  match causa with
  | .ordinariaCivilOMercantil => true
  | _ => false

def declaracionAbandonoValidaArt248 (transcurrioTermino huboActoOPeticionPosterior
    conEfectoRetroactivo : Bool) : Bool :=
  transcurrioTermino && !huboActoOPeticionPosterior && !conEfectoRetroactivo

def puedeNuevaDemandaTrasAbandonoArt249 (numeroOcasionAbandono : Nat)
    (mesesDesdeAutoAbandono : Meses) : Bool :=
  if numeroOcasionAbandono == 0 then true
  else if numeroOcasionAbandono < maxAbandonosExtingueDerechoArt249 then
    decide (mesesDesdeAutoAbandono.valor ≥ esperaNuevaDemandaAbandonoMesesArt249.valor)
  else false

-- Impugnación y Costas

def legitimadoImpugnarArt250 (interesesPatrimonialesEstado esPGEOParte
    recursoPrevistoLey : Bool) : Bool :=
  recursoPrevistoLey && (!interesesPatrimonialesEstado || esPGEOParte)

def recursoAdmisibleUnicaVezArt251 (_ : RecursoCOGEPArt251) (yaInterpuestoAntes : Bool) : Bool :=
  !yaInterpuestoAntes

def interposicionSimultaneaRecursosValidaArt252 (horizontalesYVerticalesSucesivos
    esAclaracionOAmpliacion : Bool) : Bool :=
  !horizontalesYVerticalesSucesivos || esAclaracionOAmpliacion

def procedeAclaracionOAmpliacionArt253 (sentenciaOscura omitioPuntoFrutoInteresCostas : Bool) : Bool :=
  sentenciaOscura || omitioPuntoFrutoInteresCostas

def procedeRevocatoriaOReformaArt254 (esAutoSustanciacion : Bool) : Bool :=
  esAutoSustanciacion

def tramiteHorizontalEnTerminoArt255 (enAudiencia aclaracionOAmpliacionFundamentada : Bool)
    (diasEscrito : Dias) (horasTraslado horasResolucion : Horas) : Bool :=
  aclaracionOAmpliacionFundamentada &&
  if enAudiencia then true
  else
    decide (diasEscrito.valor ≤ plazoRecursoHorizontalEscritoDiasArt255.valor) &&
    decide (horasTraslado.valor ≤ plazoTrasladoHorizontalHorasArt255.valor) &&
    decide (horasResolucion.valor ≤ plazoResolucionHorizontalHorasArt255.valor)

def procedeApelacionPrimeraInstanciaArt256 (sentenciaOAutoInterlocutorioPrimeraInstancia
    concedidaExpresamenteLey : Bool) : Bool :=
  sentenciaOAutoInterlocutorioPrimeraInstancia || concedidaExpresamenteLey

def contestacionApelacionValidaArt258 (esNinez fundamentada pruebaHechoNuevoOPosterior : Bool)
    (diasContestacion : Dias) : Bool :=
  let lim :=
    if esNinez then plazoContestacionApelacionNinezDiasArt258
    else plazoContestacionApelacionGeneralDiasArt258
  fundamentada && pruebaHechoNuevoOPosterior && decide (diasContestacion.valor ≤ lim.valor)

def efectoApelacionPorDefectoArt259 (efectoExpreso : Option EfectoApelacionArt259) :
    EfectoApelacionArt259 :=
  match efectoExpreso with
  | some e => e
  | none => .suspensivo

def audienciaSegundaInstanciaEnTerminoArt260 (esNinez : Bool) (diasConvocatoria : Dias) : Bool :=
  let lim :=
    if esNinez then plazoAudienciaApelacionNinezDiasArt260
    else plazoAudienciaApelacionGeneralDiasArt260
  decide (diasConvocatoria.valor ≤ lim.valor)

def efectoApelacionProcedenteArt262 (esSentenciaOAutoFinProceso
    esExcepcionOPuebaPreliminarLey esCasoNoSuspensivoLey : Bool) : EfectoApelacionArt259 :=
  if esCasoNoSuspensivoLey then .noSuspensivo
  else if esExcepcionOPuebaPreliminarLey then .diferido
  else if esSentenciaOAutoFinProceso then .suspensivo
  else .suspensivo

def adhesionApelacionSubsisteArt263 (adhesionMotivadaYSustentada : Bool) : Bool :=
  adhesionMotivadaYSustentada

def ejecucionParcialTrasApelacionArt264 (esApelacionParcial : Bool) : Bool :=
  esApelacionParcial

def recursoContraApelacionAdmisibleArt265 (r : RecursoCOGEPArt251) : Bool :=
  match r with
  | .aclaracion => true
  | .ampliacion => true
  | .casacion => true
  | _ => false

def casacionProcedenteYEnTerminoArt266 (procesoConocimientoOEjecucionContradictoria
    dictadoPorCorteOTribunal : Bool) (diasDesdeEjecutoria : Dias) : Bool :=
  procesoConocimientoOEjecucionContradictoria &&
  dictadoPorCorteOTribunal &&
  decide (diasDesdeEjecutoria.valor ≤ plazoInterposicionCasacionDiasArt266.valor)

def escritoCasacionCompletoArt267 (indicaResolucionYFecha normasInfringidas
    causales exposicionMotivos : Bool) : Bool :=
  indicaResolucionYFecha && normasInfringidas && causales && exposicionMotivos

def causalCasacionValidaArt268 : CausalCasacionArt268 → Bool
  | .otraCausalNoTaxativa => false
  | _ => true

def calificacionProvincialCasacionValidaArt269 (presentadoDentroTermino : Bool) : Bool :=
  presentadoDentroTermino

def tramiteAdmisionCasacionEnTerminoArt270 (pretendeRevisionPrueba : Bool)
    (diasExamenConjuez diasCompletar diasContestacion : Dias) : Bool :=
  !pretendeRevisionPrueba &&
  decide (diasExamenConjuez.valor ≤ plazoExamenConjuezCasacionDiasArt270.valor) &&
  decide (diasCompletar.valor ≤ plazoCompletarCasacionDiasArt270.valor) &&
  decide (diasContestacion.valor ≤ plazoContestacionCasacionDiasArt270.valor)

def suspensionEjecucionCasacionArt271 (solicitoSuspension : Bool)
    (diasFijarCaucion diasConsignarCaucion : Dias) : Bool :=
  solicitoSuspension &&
  decide (diasFijarCaucion.valor ≤ plazoFijarCaucionCasacionDiasArt271.valor) &&
  decide (diasConsignarCaucion.valor ≤ plazoConsignarCaucionCasacionDiasArt271.valor)

def audienciaCasacionEnTerminoArt272 (diasConvocatoria : Dias) : Bool :=
  decide (diasConvocatoria.valor ≤ plazoAudienciaCasacionDiasArt272.valor)

def remisionPorNulidadCasacionEnTerminoArt273 (esCausalNulidadProcesal : Bool)
    (diasRemision : Dias) : Bool :=
  !esCausalNulidadProcesal ||
  decide (diasRemision.valor ≤ plazoRemisionNulidadCasacionDiasArt273.valor)

def seEjecutaPeseACasacionArt274 (sobreEstadoCivil propuestoPorSectorPublico : Bool) : Bool :=
  !sobreEstadoCivil && !propuestoPorSectorPublico

def destinoCaucionCasacionArt275 (r : ResultadoCasacionArt275) : DestinoCaucionArt275 :=
  match r with
  | .aceptadoTotal => .devueltaTotalRecurrente
  | .aceptadoParcial => .distribucionJudicialParcial
  | .rechazadoTotal => .entregadaTotalPerjudicado

def legitimadoCasacionArt277 (recibioAgravio apeloOAdhirio sentenciaSuperiorConfirmatoria
    esAdhesionACasacion : Bool) : Bool :=
  !esAdhesionACasacion &&
  recibioAgravio &&
  (!sentenciaSuperiorConfirmatoria || apeloOAdhirio)

def procedeRecursoHechoArt278 (niegaApelacionOCasacion : Bool) : Bool :=
  niegaApelacionOCasacion

def recursoHechoImprocedenteArt279 (leyNiegaRecurso recursoExtemporaneo
    impugnaSoloEfectoNoSuspensivo : Bool) : Bool :=
  leyNiegaRecurso || recursoExtemporaneo || impugnaSoloEfectoNoSuspensivo

def interposicionRecursoHechoEnTerminoArt280 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ plazoInterposicionHechoDiasArt280.valor)

def remisionRecursoHechoEnTerminoArt281 (esEfectoDiferido : Bool) (diasRemision : Dias) : Bool :=
  !esEfectoDiferido && decide (diasRemision.valor ≤ plazoRemisionHechoDiasArt281.valor)

def resolucionRecursoHechoArt283 (admitido : Bool) : Bool :=
  admitido

def condenaCostasLitigacionAbusivaArt284 (litigioAbusivoOMalicioso esEstado : Bool) : Bool × Bool :=
  if !litigioAbusivoOMalicioso then (false, false)
  else if esEstado then (false, true)
  else (true, true)

def condenaCostasObligatoriaArt286 (inasistenciaAudienciaSolicitada desistimientoSinAcuerdo
    recursoDesiertoOAbusivo incumpleConsignacion : Bool) : Bool :=
  inasistenciaAudienciaSolicitada || desistimientoSinAcuerdo ||
  recursoDesiertoOAbusivo || incumpleConsignacion

def juzgadorPagaCostasPorNulidadArt287 (debioDeclararNulidad noLaDeclaro : Bool) : Bool :=
  debioDeclararNulidad && noLaDeclaro

def ejecucionPrincipalAnteApelacionCostasArt288 (apelaSoloCostas : Bool) : Bool :=
  apelaSoloCostas

-- Libro IV: Procedimientos ordinario, contencioso, sumario y voluntario

def correspondeProcedimientoOrdinarioArt289 (tieneTramiteEspecial : Bool) : Bool :=
  !tieneTramiteEspecial

def procedeAccionColusoriaOrdinariaArt290 (privaDominioPosesionODerechoRealPorColusion : Bool) : Bool :=
  privaDominioPosesionODerechoRealPorColusion

def plazosOrdinarioContestacionYReconvencionArt291 (hayReconvencion : Bool)
    (diasContestacion diasNotifReconv diasContestacionReconv : Dias) : Bool :=
  decide (diasContestacion.valor ≤ plazoContestacionOrdinarioDiasArt291.valor) &&
  (!hayReconvencion ||
    (decide (diasNotifReconv.valor ≤ plazoNotifReconvencionOrdinarioDiasArt291.valor) &&
     decide (diasContestacionReconv.valor ≤ plazoContestacionOrdinarioDiasArt291.valor)))

def audienciaPreliminarEnPlazoArt292 (diasConvocatoria diasRealizacion : Dias) : Bool :=
  decide (diasConvocatoria.valor ≤ plazoConvocatoriaPreliminarDiasArt292.valor) &&
  decide (diasRealizacion.valor ≥ minRealizacionPreliminarDiasArt292.valor) &&
  decide (diasRealizacion.valor ≤ maxRealizacionPreliminarDiasArt292.valor)

def comparecenciaYDiferimientoPreliminarArt293 (comparecePersonalOProcuradorOVideoconf
    solicitaDiferimientoMutuo : Bool) (diferimientosPrevios : Nat) : Bool :=
  comparecePersonalOProcuradorOVideoconf &&
  (!solicitaDiferimientoMutuo || diferimientosPrevios < maxDiferimientosMutuoAcuerdoArt293)

def etapasAudienciaPreliminarCumplidasArt294 (excepcionesYSaneamiento debateYConciliacion
    anuncioYAdmisibilidadPrueba : Bool) : Bool :=
  excepcionesYSaneamiento && debateYConciliacion && anuncioYAdmisibilidadPrueba

def subsanacionExcepcionPreviaEnTerminoArt295 (esDefectoForma esCapacidadOLitis : Bool)
    (diasActor diasDemandado : Dias) : Bool :=
  if esDefectoForma then
    decide (diasActor.valor ≤ plazoSubsanarDefectoFormaActorDiasArt295.valor) &&
    decide (diasDemandado.valor ≤ plazoSubsanarCapacidadOLitisDiasArt295.valor)
  else if esCapacidadOLitis then
    decide (diasActor.valor ≤ plazoSubsanarCapacidadOLitisDiasArt295.valor)
  else true

def efectoApelacionExcepcionPreviaArt296 (acogeExcepcionOPoneFin : Bool) :
    EfectoApelacionArt259 :=
  if acogeExcepcionOPoneFin then .suspensivo else .diferido

def audienciaJuicioEnTerminoArt297 (diasDesdePreliminar : Dias) : Bool :=
  decide (diasDesdePreliminar.valor ≤ plazoMaxAudienciaJuicioDiasArt297.valor)

def domicilioCompetenteEstadoArt299 (estadoEsDemandado : Bool) : DomicilioCompetenteEstadoArt299 :=
  if estadoEsDemandado then .domicilioActor else .domicilioDemandado

def reclamoAdministrativoExtinguidoArt300 (presentoAccionContenciosa : Bool) : Bool :=
  presentoAccionContenciosa

def normativaAplicableContenciosoArt302 (oponeANormaEspecial : Bool) : Bool :=
  !oponeANormaEspecial

def legitimadoActivoContenciosoArt303 (interesDirectoOTitularOLesionado : Bool) : Bool :=
  interesDirectoOTitularOLesionado

def legitimadoPasivoContenciosoArt304 (autoridadEmisoraEjecutorBeneficiarioOContratante : Bool) : Bool :=
  autoridadEmisoraEjecutorBeneficiarioOContratante

def patrocinioAdministracionValidoArt305 (designadoMedianteOficio requiereIntervencionPGE
    intervencionPGE : Bool) : Bool :=
  designadoMedianteOficio && (!requiereIntervencionPGE || intervencionPGE)

def accionContenciosaEnTerminoArt306 (acc : AccionContenciosaArt306)
    (diasTranscurridos : Dias) (aniosTranscurridos : Anios) : Bool :=
  match acc with
  | .subjetivaOPlenaJurisdiccion => decide (diasTranscurridos.valor ≤ plazoSubjetivaYLesiDiasArt306.valor)
  | .lesividad => decide (diasTranscurridos.valor ≤ plazoSubjetivaYLesiDiasArt306.valor)
  | .tributariaImpugnacionODirecta => decide (diasTranscurridos.valor ≤ plazoTributariaDiasArt306.valor)
  | .objetivaOAnulacion => decide (aniosTranscurridos.valor ≤ plazoObjetivaYDevolucionAniosArt306.valor)
  | .reglamentariaTributariaArt320_2 => decide (aniosTranscurridos.valor ≤ plazoObjetivaYDevolucionAniosArt306.valor)
  | .pagoIndebidoOExceso => decide (aniosTranscurridos.valor ≤ plazoObjetivaYDevolucionAniosArt306.valor)
  | .materiaContractual => decide (aniosTranscurridos.valor ≤ plazoContractualAniosArt306.valor)

def admisibilidadPorOportunidadContenciosaArt307 (presentadaEnTerminoLegal : Bool) : Bool :=
  presentadaEnTerminoLegal

def demandaContenciosaCompletaYNoArchivableArt308 (adjuntaCopiaActoYRazon
    fueAclaradaYCompletada : Bool) : Bool × Bool :=
  (adjuntaCopiaActoYRazon, fueAclaradaYCompletada)

def contestacionAdministracionCompletaArt309 (adjuntaCopiasYExpedienteOriginal : Bool) : Bool :=
  adjuntaCopiasYExpedienteOriginal

def pruebaAdmisibleContenciosoArt310 (esDeclaracionParteServidorPublico
    esInformeAutoridad : Bool) : Bool :=
  !esDeclaracionParteServidorPublico || esInformeAutoridad

def cargaPruebaTributariaAdministracionArt311 (esActoTributarioImpugnado : Bool) : Bool :=
  esActoTributarioImpugnado

def sentenciaContenciosaOrdenaRestitucionArt313 (admitePretension pagoIndebidoOExceso : Bool) : Bool :=
  admitePretension && pagoIndebidoOExceso

def ejecucionSentenciaContenciosaArt314 (ejecutoriada imposibilidadMaterialOLegal
    indemnizaPerjudicado : Bool) : Bool :=
  ejecutoriada && (!imposibilidadMaterialOLegal || indemnizaPerjudicado)

def tramiteExcepcionesCoactivaArt315 (demandaCalificada : Bool) : Bool :=
  demandaCalificada

def excepcionCoactivaAdmisibleArt316 (exc : ExcepcionCoactivaArt316)
    (discutidaYResueltaEnContencioso : Bool) : Bool :=
  match exc with
  | .otraNoPrevista => false
  | .inexistenciaOExencion => !discutidaYResueltaEnContencioso
  | .extincionTotalOParcial => !discutidaYResueltaEnContencioso
  | .ilegitimidadPersoneria => !discutidaYResueltaEnContencioso
  | .noDeudorDirectoNiResponsable => !discutidaYResueltaEnContencioso
  | .duplicacionTitulos => !discutidaYResueltaEnContencioso
  | _ => true

def montoCaucionSuspenderCoactivaArt317 (deudaTotal : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase deudaTotal.valor porcentajeCaucionCoactivaBpsArt317⟩

def estadoExcepcionCoactivaArt317 (consignoCaucion acuerdoTotal : Bool)
    (diasSinImpulso : Dias) : Bool × Bool :=
  (consignoCaucion,
   !acuerdoTotal && decide (diasSinImpulso.valor ≤ plazoSuspensionSinImpulsoCoactivaDiasArt317.valor))

def impugnacionTributariaEnOrdinarioArt320 (esImpugnacionTributaria : Bool) : Bool :=
  esImpugnacionTributaria

def convierteEnPagoIndebidoArt321 (impugnacionEnTramite pagoObligacionDuranteTramite : Bool) : Bool :=
  impugnacionEnTramite && pagoObligacionDuranteTramite

def accionEspecialTributariaAdmisibleArt322 (esAccionNulidadCoactiva
    yaPagoOConsignoSubastaOPrecio : Bool) : Bool :=
  !esAccionNulidadCoactiva || !yaPagoOConsignoSubastaOPrecio

def acumulacionDemandaTributariaValidaArt323 (mismoSujetoPasivo mismaAdministracionTributaria
    relacionadasOPrescripcion : Bool) : Bool :=
  mismoSujetoPasivo && mismaAdministracionTributaria && relacionadasOPrescripcion

def montoCaucionTributariaArt324 (obligacion : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase obligacion.valor porcentajeCaucionTributariaBpsArt324⟩

def suspendeActoTributarioArt324 (esObligacionDeDar rindioCaucionSuficiente : Bool)
    (diasDesdeCalificacion : Dias) : Bool :=
  esObligacionDeDar &&
  rindioCaucionSuficiente &&
  decide (diasDesdeCalificacion.valor ≤ plazoRendirCaucionTributariaDiasArt324.valor)

def efectoAbandonoTributarioArt325 (declaradoAbandono : Bool) : Bool :=
  declaradoAbandono

def esSumarioContenciosoAdminArt327 (esPagoConsignacionOExpropiacion : Bool) : Bool :=
  esPagoConsignacionOExpropiacion

def procedeRepeticionSolidariaArt328 (sentenciaDeclaroResponsabilidad : Bool) : Bool :=
  sentenciaDeclaroResponsabilidad

def actoAdministrativoPresuntoLegitimoArt329 (declaradoIlegalONulo : Bool) : Bool :=
  !declaradoIlegalONulo

def cumplimientoSentenciaAdminArt331 (ejecutoriada imposibilidadLegalOMaterial
    indemnizado : Bool) : Bool :=
  ejecutoriada && (!imposibilidadLegalOMaterial || indemnizado)

def pensionProvisionalDivorcioProcedenteArt332 (edadHijo : Anios)
    (tieneDiscapacidad : Bool) : Bool :=
  decide (edadHijo.valor < edadLimiteAlimentosDivorcioAniosArt332.valor) || tieneDiscapacidad

def audienciaVoluntarioEnPlazoArt335 (cumpleRequisitosDemanda : Bool)
    (diasDesdeCitacion : Dias) : Bool :=
  cumpleRequisitosDemanda &&
  decide (diasDesdeCitacion.valor ≥ minAudienciaVoluntarioDiasArt335.valor) &&
  decide (diasDesdeCitacion.valor ≤ maxAudienciaVoluntarioDiasArt335.valor)

def oposicionVoluntarioConvierteASumarioArt336 (antesConvocatoriaAudiencia conFundamento : Bool)
    (diasAnuncioPrueba : Dias) : Bool :=
  antesConvocatoriaAudiencia &&
  conFundamento &&
  decide (diasAnuncioPrueba.valor ≤ plazoPruebaOposicionVoluntarioDiasArt336.valor)

def apelableEnVoluntarioArt337 (inadmiteSolicitudONiega : Bool) : Bool :=
  inadmiteSolicitudONiega

def resultadoConsignacionArt338 (cosaPuestaAOrdenes acreedorComparece
    acreedorAcepta acreedorSeOpone : Bool) : ResultadoConsignacionArt338 :=
  if !cosaPuestaAOrdenes then .faltaDepositoCosa
  else if !acreedorComparece then .extinguidaPorIncomparecenciaAcreedor
  else if acreedorSeOpone then .sustanciacionSumariaPorOposicion
  else if acreedorAcepta then .concluidoPorAceptacion
  else .sustanciacionSumariaPorOposicion

def rendicionCuentasPasaASumarioArt339 (existeObjecionCuentas existeOposicionRendirlas : Bool) : Bool :=
  existeObjecionCuentas || existeOposicionRendirlas

def divorcioMutuoVoluntarioJudicialArt340 (mutuoConsentimiento hijosDependientes
    situacionPreviamenteResuelta : Bool) : Bool :=
  mutuoConsentimiento && hijosDependientes && !situacionPreviamenteResuelta

def competenciaInventarioYParticionArt341 (tieneOPresumeDerecho : Bool) : Bool :=
  tieneOPresumeDerecho

def inventarioCompletoArt342 (identificacionYPerito lugarYObjetosConAvaluo
    papelesYTitulos afirmacionYEntrega : Bool) : Bool :=
  identificacionYPerito && lugarYObjetosConAvaluo && papelesYTitulos && afirmacionYEntrega

def inventarioEspecialValidoArt343 (esHerenciaYacente hayContraposicionMenores
    asistenJuzgadorSecretarioYTestigos asistenRepresentantesSecretarioDosTestigosYPerito : Bool) : Bool :=
  (!esHerenciaYacente || asistenJuzgadorSecretarioYTestigos) &&
  (!hayContraposicionMenores || asistenRepresentantesSecretarioDosTestigosYPerito)

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque03 (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-231", categoria := .regla_determinista, resumen := "Deber de colaboración en inspección judicial y empleo de fuerza pública ante negativa.", funcionesAsociadas := ["fuerzaPublicaInspeccionProcedenteArt231"] }
  , { unidadId := "art-232", categoria := .regla_determinista, resumen := "Pago de honorarios periciales por el Consejo de la Judicatura si es de oficio o por la parte solicitante.", funcionesAsociadas := ["responsableHonorariosPeritoArt232"] }
  , { unidadId := "art-234", categoria := .regla_determinista, resumen := "Conciliación total o parcial en audiencia o fase de ejecución.", funcionesAsociadas := ["efectoConciliacionArt234"] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Transacción total o parcial y ejecución forzosa del acta transaccional.", funcionesAsociadas := ["efectoTransaccionArt235"] }
  , { unidadId := "art-236", categoria := .regla_determinista, resumen := "Retiro de la demanda antes de citación hasta un máximo de 2 ocasiones.", funcionesAsociadas := ["retiroDemandaPermitidoArt236"] }
  , { unidadId := "art-237", categoria := .regla_derrotable, resumen := "Desistimiento de la pretensión antes de sentencia de primera instancia y prohibición de nueva demanda.", funcionesAsociadas := ["desistimientoPretensionAdmisibleArt237"] }
  , { unidadId := "art-238", categoria := .regla_derrotable, resumen := "Desistimiento de recurso o instancia antes de sentencia definitiva y firmeza condicionada.", funcionesAsociadas := ["desistimientoRecursoProduceFirmezaArt238"] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Requisitos de validez del desistimiento (capacidad, firma reconocida, aprobación y consentimiento condicional).", funcionesAsociadas := ["desistimientoValidoArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Impedimentos absolutos para desistir del proceso (arbitraje, fraude, Estado sin PGE, alimentos).", funcionesAsociadas := ["puedeDesistirProcesoArt240"] }
  , { unidadId := "art-241", categoria := .regla_derrotable, resumen := "Allanamiento antes de sentencia y exigencia de totalidad en obligaciones indivisibles.", funcionesAsociadas := ["allanamientoAceptableArt241"] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Causales de ineficacia del allanamiento.", funcionesAsociadas := ["allanamientoEficazArt242"] }
  , { unidadId := "art-243", categoria := .regla_determinista, resumen := "Requisito de autorización expresa del Procurador General del Estado para allanamiento estatal.", funcionesAsociadas := ["allanamientoEstatalValidoArt243"] }
  , { unidadId := "art-244", categoria := .regla_determinista, resumen := "Aprobación del allanamiento mediante sentencia ejecutoriada.", funcionesAsociadas := ["aprobacionAllanamientoEjecutoriadoArt244"] }
  , { unidadId := "art-246", categoria := .regla_determinista, resumen := "Cómputo del término de abandono desde el día siguiente a la última notificación o actuación.", funcionesAsociadas := ["abandonoComputadoDesdeDiaSiguienteArt246"] }
  , { unidadId := "art-247", categoria := .regla_determinista, resumen := "Causas excluidas de abandono (NNA, incapaces, adultos mayores, discapacidad, laboral, voluntario, contencioso subjetivo, ejecución).", funcionesAsociadas := ["procedeAbandonoPorMateriaArt247"] }
  , { unidadId := "art-248", categoria := .regla_derrotable, resumen := "Declaración de abandono, prohibición tras acto posterior o con efecto retroactivo e impugnación por error de cómputo.", funcionesAsociadas := ["declaracionAbandonoValidaArt248"] }
  , { unidadId := "art-249", categoria := .regla_mixta, resumen := "Efectos del abandono: espera de 6 meses tras el primer abandono y extinción del derecho en el segundo.", funcionesAsociadas := ["puedeNuevaDemandaTrasAbandonoArt249"] }
  , { unidadId := "art-250", categoria := .regla_derrotable, resumen := "Legitimación del PGE en intereses patrimoniales del Estado y taxatividad de recursos.", funcionesAsociadas := ["legitimadoImpugnarArt250"] }
  , { unidadId := "art-251", categoria := .regla_determinista, resumen := "Catálogo taxativo de recursos y prohibición de interponer el mismo recurso por segunda vez.", funcionesAsociadas := ["recursoAdmisibleUnicaVezArt251"] }
  , { unidadId := "art-252", categoria := .regla_derrotable, resumen := "Improcedencia de recursos horizontales y verticales sucesivos salvo aclaración o ampliación.", funcionesAsociadas := ["interposicionSimultaneaRecursosValidaArt252"] }
  , { unidadId := "art-253", categoria := .regla_determinista, resumen := "Procedencia de aclaración por oscuridad y ampliación por omisión de puntos, frutos, intereses o costas.", funcionesAsociadas := ["procedeAclaracionOAmpliacionArt253"] }
  , { unidadId := "art-254", categoria := .regla_determinista, resumen := "Procedencia de revocatoria y reforma de autos de sustanciación.", funcionesAsociadas := ["procedeRevocatoriaOReformaArt254"] }
  , { unidadId := "art-255", categoria := .regla_determinista, resumen := "Término de 3 días por escrito, traslado 48 horas y resolución en 24 horas en recursos horizontales.", funcionesAsociadas := ["tramiteHorizontalEnTerminoArt255"] }
  , { unidadId := "art-256", categoria := .regla_determinista, resumen := "Procedencia de apelación contra sentencias y autos interlocutorios de primera instancia.", funcionesAsociadas := ["procedeApelacionPrimeraInstanciaArt256"] }
  , { unidadId := "art-258", categoria := .regla_determinista, resumen := "Contestación y adhesión en apelación en 10 días (5 días niñez) y prueba exclusiva de hechos nuevos.", funcionesAsociadas := ["contestacionApelacionValidaArt258"] }
  , { unidadId := "art-259", categoria := .regla_determinista, resumen := "Admisión de apelación y efecto suspensivo supletorio ante silencio judicial.", funcionesAsociadas := ["efectoApelacionPorDefectoArt259"] }
  , { unidadId := "art-260", categoria := .regla_determinista, resumen := "Convocatoria a audiencia de segunda instancia en 15 días (10 días niñez).", funcionesAsociadas := ["audienciaSegundaInstanciaEnTerminoArt260"] }
  , { unidadId := "art-261", categoria := .definicion, resumen := "Definición de los tres efectos de concesión del recurso de apelación y regla general suspensiva.", funcionesAsociadas := [] }
  , { unidadId := "art-262", categoria := .regla_determinista, resumen := "Reglas de procedencia de efectos no suspensivo, suspensivo y diferido de la apelación.", funcionesAsociadas := ["efectoApelacionProcedenteArt262"] }
  , { unidadId := "art-263", categoria := .regla_determinista, resumen := "Subsistencia de la adhesión motivada aun ante desistimiento o falta de fundamentación del apelante.", funcionesAsociadas := ["adhesionApelacionSubsisteArt263"] }
  , { unidadId := "art-264", categoria := .regla_determinista, resumen := "Apelación parcial con ejecución de lo no impugnado y apelación sobre costas.", funcionesAsociadas := ["ejecucionParcialTrasApelacionArt264"] }
  , { unidadId := "art-265", categoria := .regla_determinista, resumen := "Taxatividad de aclaración, ampliación y casación contra lo resuelto en apelación.", funcionesAsociadas := ["recursoContraApelacionAdmisibleArt265"] }
  , { unidadId := "art-266", categoria := .regla_determinista, resumen := "Procedencia de casación en procesos de conocimiento y término de 30 días.", funcionesAsociadas := ["casacionProcedenteYEnTerminoArt266"] }
  , { unidadId := "art-267", categoria := .regla_determinista, resumen := "Cuatro requisitos formales obligatorios del escrito de interposición de casación.", funcionesAsociadas := ["escritoCasacionCompletoArt267"] }
  , { unidadId := "art-268", categoria := .regla_determinista, resumen := "Cinco causales taxativas de procedencia del recurso de casación.", funcionesAsociadas := ["causalCasacionValidaArt268"] }
  , { unidadId := "art-269", categoria := .regla_determinista, resumen := "Competencia de la Corte Nacional de Justicia y calificación de oportunidad por Corte Provincial.", funcionesAsociadas := ["calificacionProvincialCasacionValidaArt269"] }
  , { unidadId := "art-270", categoria := .regla_determinista, resumen := "Examen de Conjuez CNJ en 15 días, subsanación en 5 días y traslado por 30 días.", funcionesAsociadas := ["tramiteAdmisionCasacionEnTerminoArt270"] }
  , { unidadId := "art-271", categoria := .regla_determinista, resumen := "Suspensión de ejecución en casación con caución fijada en 3 días y consignada en 10 días.", funcionesAsociadas := ["suspensionEjecucionCasacionArt271"] }
  , { unidadId := "art-272", categoria := .regla_determinista, resumen := "Convocatoria a audiencia de casación en el término de 30 días.", funcionesAsociadas := ["audienciaCasacionEnTerminoArt272"] }
  , { unidadId := "art-273", categoria := .regla_determinista, resumen := "Resolución de casación y remisión en máximo 30 días cuando se declara nulidad procesal.", funcionesAsociadas := ["remisionPorNulidadCasacionEnTerminoArt273"] }
  , { unidadId := "art-274", categoria := .regla_derrotable, resumen := "Ejecución pese a admisión de casación, salvo estado civil o entidad del sector público.", funcionesAsociadas := ["seEjecutaPeseACasacionArt274"] }
  , { unidadId := "art-275", categoria := .regla_determinista, resumen := "Devolución, distribución o entrega de caución según resultado de la casación.", funcionesAsociadas := ["destinoCaucionCasacionArt275"] }
  , { unidadId := "art-277", categoria := .regla_derrotable, resumen := "Legitimación por agravio, exclusión de sentencia confirmatoria sin apelación y prohibición de adhesión.", funcionesAsociadas := ["legitimadoCasacionArt277"] }
  , { unidadId := "art-278", categoria := .regla_determinista, resumen := "Procedencia del recurso de hecho contra providencias que niegan apelación o casación.", funcionesAsociadas := ["procedeRecursoHechoArt278"] }
  , { unidadId := "art-279", categoria := .regla_determinista, resumen := "Tres causales taxativas de improcedencia del recurso de hecho.", funcionesAsociadas := ["recursoHechoImprocedenteArt279"] }
  , { unidadId := "art-280", categoria := .regla_determinista, resumen := "Término de 3 días para interponer el recurso de hecho.", funcionesAsociadas := ["interposicionRecursoHechoEnTerminoArt280"] }
  , { unidadId := "art-281", categoria := .regla_determinista, resumen := "Remisión del recurso de hecho al tribunal en 5 días salvo apelación con efecto diferido.", funcionesAsociadas := ["remisionRecursoHechoEnTerminoArt281"] }
  , { unidadId := "art-282", categoria := .no_operativa, resumen := "Norma de remisión general sobre ejecución o suspensión durante el recurso de hecho.", funcionesAsociadas := [] }
  , { unidadId := "art-283", categoria := .regla_determinista, resumen := "Admisión o inadmisión del recurso de hecho y traslado conforme Art. 258.", funcionesAsociadas := ["resolucionRecursoHechoArt283"] }
  , { unidadId := "art-284", categoria := .regla_mixta, resumen := "Condena en costas por litigación abusiva, maliciosa o temeraria y exención estatal.", funcionesAsociadas := ["condenaCostasLitigacionAbusivaArt284"] }
  , { unidadId := "art-285", categoria := .definicion, resumen := "Fijación de costas estatales por el CJ y rubros integrantes de costas procesales.", funcionesAsociadas := [] }
  , { unidadId := "art-286", categoria := .regla_derrotable, resumen := "Casos obligatorios de condena en costas procesales.", funcionesAsociadas := ["condenaCostasObligatoriaArt286"] }
  , { unidadId := "art-287", categoria := .regla_determinista, resumen := "Responsabilidad en costas del juzgador que omitió declarar la nulidad debida.", funcionesAsociadas := ["juzgadorPagaCostasPorNulidadArt287"] }
  , { unidadId := "art-288", categoria := .regla_determinista, resumen := "Ejecución de lo principal ante apelación exclusiva de costas y apelación del juzgador.", funcionesAsociadas := ["ejecucionPrincipalAnteApelacionCostasArt288"] }
  , { unidadId := "art-289", categoria := .regla_determinista, resumen := "Cláusula residual del procedimiento ordinario para pretensiones sin trámite especial.", funcionesAsociadas := ["correspondeProcedimientoOrdinarioArt289"] }
  , { unidadId := "art-290", categoria := .regla_determinista, resumen := "Tramitación de acciones colusorias en procedimiento ordinario y efectos restitutorios.", funcionesAsociadas := ["procedeAccionColusoriaOrdinariaArt290"] }
  , { unidadId := "art-291", categoria := .regla_determinista, resumen := "Procedimiento ordinario: contestación 30d, notificación reconvención 3d y contestación 30d.", funcionesAsociadas := ["plazosOrdinarioContestacionYReconvencionArt291"] }
  , { unidadId := "art-292", categoria := .regla_determinista, resumen := "Convocatoria a audiencia preliminar en 3 días para celebrarse entre 10 y 20 días.", funcionesAsociadas := ["audienciaPreliminarEnPlazoArt292"] }
  , { unidadId := "art-293", categoria := .regla_derrotable, resumen := "Comparecencia personal obligatoria a audiencia preliminar y diferimiento por 1 sola vez.", funcionesAsociadas := ["comparecenciaYDiferimientoPreliminarArt293"] }
  , { unidadId := "art-294", categoria := .regla_determinista, resumen := "Desarrollo secuencial de la audiencia preliminar (excepciones, saneamiento, conciliación y prueba).", funcionesAsociadas := ["etapasAudienciaPreliminarCumplidasArt294"] }
  , { unidadId := "art-295", categoria := .regla_determinista, resumen := "Resolución de excepciones previas y plazos de subsanación de 6 días y 10 días.", funcionesAsociadas := ["subsanacionExcepcionPreviaEnTerminoArt295"] }
  , { unidadId := "art-296", categoria := .regla_determinista, resumen := "Efecto diferido al rechazar excepciones previas y suspensivo al acogerlas o terminar el proceso.", funcionesAsociadas := ["efectoApelacionExcepcionPreviaArt296"] }
  , { unidadId := "art-297", categoria := .regla_determinista, resumen := "Realización de audiencia de juicio dentro de máximo 30 días desde la preliminar.", funcionesAsociadas := ["audienciaJuicioEnTerminoArt297"] }
  , { unidadId := "art-298", categoria := .no_operativa, resumen := "Norma de enlace sobre inicio y sustanciación de la segunda instancia.", funcionesAsociadas := [] }
  , { unidadId := "art-299", categoria := .regla_determinista, resumen := "Competencia territorial por domicilio del actor o demandado según rol del Estado.", funcionesAsociadas := ["domicilioCompetenteEstadoArt299"] }
  , { unidadId := "art-300", categoria := .regla_determinista, resumen := "Objeto de lo contencioso tributario/administrativo y extinción del reclamo administrativo.", funcionesAsociadas := ["reclamoAdministrativoExtinguidoArt300"] }
  , { unidadId := "art-301", categoria := .definicion, resumen := "Delimitación de administración pública, administración tributaria y concesionarios.", funcionesAsociadas := [] }
  , { unidadId := "art-302", categoria := .regla_determinista, resumen := "Aplicación de normas especiales y supletoriedad en lo contencioso.", funcionesAsociadas := ["normativaAplicableContenciosoArt302"] }
  , { unidadId := "art-303", categoria := .regla_determinista, resumen := "Legitimación activa en procedimiento contencioso tributario y administrativo.", funcionesAsociadas := ["legitimadoActivoContenciosoArt303"] }
  , { unidadId := "art-304", categoria := .regla_determinista, resumen := "Legitimación pasiva en procedimiento contencioso tributario y administrativo.", funcionesAsociadas := ["legitimadoPasivoContenciosoArt304"] }
  , { unidadId := "art-305", categoria := .regla_determinista, resumen := "Designación mediante oficio de patrocinador público e intervención del PGE.", funcionesAsociadas := ["patrocinioAdministracionValidoArt305"] }
  , { unidadId := "art-306", categoria := .regla_determinista, resumen := "Términos y plazos de ejercicio de acciones contenciosas (60d, 90d, 3 años y 5 años).", funcionesAsociadas := ["accionContenciosaEnTerminoArt306"] }
  , { unidadId := "art-307", categoria := .regla_determinista, resumen := "Verificación obligatoria de oportunidad e inadmisión de demanda extemporánea.", funcionesAsociadas := ["admisibilidadPorOportunidadContenciosaArt307"] }
  , { unidadId := "art-308", categoria := .regla_determinista, resumen := "Anexos de demanda contenciosa y prohibición de archivo tras aclaración.", funcionesAsociadas := ["demandaContenciosaCompletaYNoArchivableArt308"] }
  , { unidadId := "art-309", categoria := .regla_determinista, resumen := "Obligación de la administración de adjuntar copias certificadas y expediente original.", funcionesAsociadas := ["contestacionAdministracionCompletaArt309"] }
  , { unidadId := "art-310", categoria := .regla_derrotable, resumen := "Admisibilidad probatoria contenciosa y exclusión de declaración de parte de servidores públicos.", funcionesAsociadas := ["pruebaAdmisibleContenciosoArt310"] }
  , { unidadId := "art-311", categoria := .regla_derrotable, resumen := "Presunción de validez del acto público y carga probatoria tributaria de la administración.", funcionesAsociadas := ["cargaPruebaTributariaAdministracionArt311"] }
  , { unidadId := "art-312", categoria := .no_operativa, resumen := "Norma orgánica interna que asigna la sustanciación al juzgador ponente.", funcionesAsociadas := [] }
  , { unidadId := "art-313", categoria := .regla_determinista, resumen := "Control de legalidad en sentencia contenciosa y restitución de pagos indebidos o en exceso.", funcionesAsociadas := ["sentenciaContenciosaOrdenaRestitucionArt313"] }
  , { unidadId := "art-314", categoria := .regla_derrotable, resumen := "Ejecución obligatoria de sentencias contra el Estado e indemnización por imposibilidad.", funcionesAsociadas := ["ejecucionSentenciaContenciosaArt314"] }
  , { unidadId := "art-315", categoria := .regla_determinista, resumen := "Procedimiento ordinario en excepciones a la coactiva y suspensión tras calificación.", funcionesAsociadas := ["tramiteExcepcionesCoactivaArt315"] }
  , { unidadId := "art-316", categoria := .regla_derrotable, resumen := "Diez excepciones taxativas a la coactiva y exclusión de causales ya resueltas en contencioso.", funcionesAsociadas := ["excepcionCoactivaAdmisibleArt316"] }
  , { unidadId := "art-317", categoria := .regla_mixta, resumen := "Caución del 10 % para suspender coactiva, abandono tras 30 días sin impulso y mediación tributaria.", funcionesAsociadas := ["montoCaucionSuspenderCoactivaArt317", "estadoExcepcionCoactivaArt317"] }
  , { unidadId := "art-318", categoria := .definicion, resumen := "Reglas de domicilio de personas naturales, jurídicas y extranjeros en lo contencioso tributario.", funcionesAsociadas := [] }
  , { unidadId := "art-319", categoria := .definicion, resumen := "Clasificación de acciones tributarias en impugnación, otras acciones y especiales.", funcionesAsociadas := [] }
  , { unidadId := "art-320", categoria := .regla_determinista, resumen := "Acciones de impugnación tributarias tramitadas en procedimiento ordinario.", funcionesAsociadas := ["impugnacionTributariaEnOrdinarioArt320"] }
  , { unidadId := "art-321", categoria := .regla_determinista, resumen := "Otras acciones de pago indebido/exceso y conversión por pago durante el trámite.", funcionesAsociadas := ["convierteEnPagoIndebidoArt321"] }
  , { unidadId := "art-322", categoria := .regla_derrotable, resumen := "Acciones especiales tributarias en vía sumaria y límite temporal de nulidad coactiva.", funcionesAsociadas := ["accionEspecialTributariaAdmisibleArt322"] }
  , { unidadId := "art-323", categoria := .regla_determinista, resumen := "Acumulación en una demanda de resoluciones o prescripciones de la misma administración tributaria.", funcionesAsociadas := ["acumulacionDemandaTributariaValidaArt323"] }
  , { unidadId := "art-324", categoria := .regla_determinista, resumen := "Suspensión de efectos del acto tributario con caución del 10 % en término de 25 días.", funcionesAsociadas := ["montoCaucionTributariaArt324", "suspendeActoTributarioArt324"] }
  , { unidadId := "art-325", categoria := .regla_determinista, resumen := "Efectos del abandono tributario sobre firmeza del acto, coactiva y garantías.", funcionesAsociadas := ["efectoAbandonoTributarioArt325"] }
  , { unidadId := "art-326", categoria := .definicion, resumen := "Catálogo de acciones contencioso administrativas (subjetiva, objetiva, lesividad y especiales).", funcionesAsociadas := [] }
  , { unidadId := "art-327", categoria := .regla_determinista, resumen := "Vía ordinaria en contencioso administrativo salvo consignación y expropiación en sumario.", funcionesAsociadas := ["esSumarioContenciosoAdminArt327"] }
  , { unidadId := "art-328", categoria := .regla_determinista, resumen := "Acción de repetición solidaria en procedimiento ordinario tras declaratoria de responsabilidad.", funcionesAsociadas := ["procedeRepeticionSolidariaArt328"] }
  , { unidadId := "art-329", categoria := .regla_derrotable, resumen := "Presunciones de legitimidad y ejecutoriedad de los actos administrativos.", funcionesAsociadas := ["actoAdministrativoPresuntoLegitimoArt329"] }
  , { unidadId := "art-331", categoria := .regla_derrotable, resumen := "Ejecución de sentencias contencioso administrativas e indemnización por imposibilidad.", funcionesAsociadas := ["cumplimientoSentenciaAdminArt331"] }
  , { unidadId := "art-332", categoria := .regla_mixta, resumen := "Procedimiento sumario, pensión provisional de alimentos para menores de 21 años y términos especiales.", funcionesAsociadas := ["pensionProvisionalDivorcioProcedenteArt332"] }
  , { unidadId := "art-334", categoria := .definicion, resumen := "Catálogo de procedimientos voluntarios de competencia judicial exclusiva.", funcionesAsociadas := [] }
  , { unidadId := "art-335", categoria := .regla_determinista, resumen := "Solicitud voluntaria, citación y audiencia entre 10 y 20 días siguientes.", funcionesAsociadas := ["audienciaVoluntarioEnPlazoArt335"] }
  , { unidadId := "art-336", categoria := .regla_determinista, resumen := "Oposición fundada en voluntario, conversión a sumario y 15 días para anunciar prueba.", funcionesAsociadas := ["oposicionVoluntarioConvierteASumarioArt336"] }
  , { unidadId := "art-337", categoria := .regla_determinista, resumen := "Apelabilidad restringida en procedimientos voluntarios a inadmisión o negativa.", funcionesAsociadas := ["apelableEnVoluntarioArt337"] }
  , { unidadId := "art-338", categoria := .regla_determinista, resumen := "Pago por consignación: aceptación, extinción por incomparecencia u oposición en sumario.", funcionesAsociadas := ["resultadoConsignacionArt338"] }
  , { unidadId := "art-339", categoria := .regla_determinista, resumen := "Rendición de cuentas y sustanciación sumaria de objeciones u oposición.", funcionesAsociadas := ["rendicionCuentasPasaASumarioArt339"] }
  , { unidadId := "art-340", categoria := .regla_determinista, resumen := "Divorcio o terminación de unión de hecho por mutuo consentimiento judicial con hijos dependientes.", funcionesAsociadas := ["divorcioMutuoVoluntarioJudicialArt340"] }
  , { unidadId := "art-341", categoria := .regla_determinista, resumen := "Formación de inventario con perito y competencia del mismo juzgador para partición.", funcionesAsociadas := ["competenciaInventarioYParticionArt341"] }
  , { unidadId := "art-342", categoria := .regla_determinista, resumen := "Seis elementos obligatorios del inventario y entrega a depositario, heredero o albacea.", funcionesAsociadas := ["inventarioCompletoArt342"] }
  , { unidadId := "art-343", categoria := .regla_determinista, resumen := "Formalidades especiales de inventario en herencia yacente o contraposición de menores.", funcionesAsociadas := ["inventarioEspecialValidoArt343"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cogep_b3_segundo_abandono_extingue_derecho_art249 :
    ∀ (n : Nat) (m : Meses),
      n ≥ 2 →
      puedeNuevaDemandaTrasAbandonoArt249 n m = false := by
  intro n m hn
  unfold puedeNuevaDemandaTrasAbandonoArt249 maxAbandonosExtingueDerechoArt249
  have h1 : (n == 0) = false := by
    cases n with
    | zero => omega
    | succ _ => rfl
  rw [h1]
  simp only [Bool.false_eq_true, ↓reduceIte]
  have h2 : ¬ (n < 2) := by omega
  simp [h2]

theorem thm_cogep_b3_actor_alimentos_y_estado_sin_pge_no_desisten_art240 :
    ∀ (arb elude : Bool),
      puedeDesistirProcesoArt240 arb elude true false = false ∧
      puedeDesistirProcesoArt240 arb elude false true = false := by
  intro arb elude
  unfold puedeDesistirProcesoArt240
  simp

theorem thm_cogep_b3_recurso_contra_apelacion_excluye_hecho_y_revocatoria_art265 :
    ∀ (r : RecursoCOGEPArt251),
      r ≠ .aclaracion → r ≠ .ampliacion → r ≠ .casacion →
      recursoContraApelacionAdmisibleArt265 r = false := by
  intro r h1 h2 h3
  cases r with
  | aclaracion => contradiction
  | ampliacion => contradiction
  | casacion => contradiction
  | reforma => rfl
  | revocatoria => rfl
  | apelacion => rfl
  | hecho => rfl

theorem thm_cogep_b3_adhesion_casacion_siempre_prohibida_art277 :
    ∀ (ag ap conf : Bool),
      legitimadoCasacionArt277 ag ap conf true = false := by
  intro ag ap conf
  rfl

theorem thm_cogep_b3_estado_nunca_condenado_en_costas_art284 :
    ∀ (ab : Bool),
      (condenaCostasLitigacionAbusivaArt284 ab true).1 = false := by
  intro ab
  cases ab <;> rfl

theorem thm_cogep_b3_caucion_coactiva_y_tributaria_es_decima_parte_art317_art324 :
    ∀ (m : CentavosUSD),
      (montoCaucionSuspenderCoactivaArt317 m).valor = m.valor / 10 ∧
      (montoCaucionTributariaArt324 m).valor = m.valor / 10 := by
  intro m
  unfold montoCaucionSuspenderCoactivaArt317 montoCaucionTributariaArt324
    porcentajeCaucionCoactivaBpsArt317 porcentajeCaucionTributariaBpsArt324
    aplicarPuntosBase
  dsimp only
  have h : (m.valor * 1000) / 10000 = m.valor / 10 := by
    rw [show (10000 : Nat) = 10 * 1000 by rfl]
    exact Nat.mul_div_mul_right m.valor 10 (by omega)
  exact ⟨h, h⟩

theorem thm_cogep_b3_monotonia_caucion_tributaria_art324 :
    ∀ (m1 m2 : CentavosUSD),
      m1.valor ≤ m2.valor →
      (montoCaucionTributariaArt324 m1).valor ≤ (montoCaucionTributariaArt324 m2).valor := by
  intro m1 m2 h
  unfold montoCaucionTributariaArt324
  exact aplicarPuntosBase_monotono m1.valor m2.valor porcentajeCaucionTributariaBpsArt324 h

theorem thm_cogep_b3_efectos_por_defecto_apelacion_suspensivo_art259 :
    efectoApelacionPorDefectoArt259 none = .suspensivo := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    fuerzaPublicaInspeccionProcedenteArt231 true false = true ∧
    fuerzaPublicaInspeccionProcedenteArt231 true true = false ∧
    responsableHonorariosPeritoArt232 true = .consejoJudicatura ∧
    responsableHonorariosPeritoArt232 false = .parteSolicitante ∧
    efectoConciliacionArt234 true false = (true, false) ∧
    efectoTransaccionArt235 true true = (true, true) ∧
    retiroDemandaPermitidoArt236 false 0 = false ∧
    retiroDemandaPermitidoArt236 false 1 = true ∧
    retiroDemandaPermitidoArt236 false 2 = true ∧
    retiroDemandaPermitidoArt236 false 3 = false ∧
    desistimientoPretensionAdmisibleArt237 true true true = true ∧
    desistimientoPretensionAdmisibleArt237 false true true = false ∧
    desistimientoRecursoProduceFirmezaArt238 true false false = true ∧
    desistimientoRecursoProduceFirmezaArt238 true true false = false ∧
    desistimientoValidoArt239 true true true false false = true ∧
    desistimientoValidoArt239 true true true true false = false ∧
    puedeDesistirProcesoArt240 true false false false = true ∧
    puedeDesistirProcesoArt240 true false false true = false ∧
    allanamientoAceptableArt241 true true true true = true ∧
    allanamientoAceptableArt241 true true true false = false ∧
    allanamientoEficazArt242 true true true true false = true ∧
    allanamientoEficazArt242 true false true true false = false ∧
    allanamientoEstatalValidoArt243 true true = true ∧
    allanamientoEstatalValidoArt243 true false = false ∧
    aprobacionAllanamientoEjecutoriadoArt244 true = true ∧
    abandonoComputadoDesdeDiaSiguienteArt246 ⟨179⟩ ⟨180⟩ = false ∧
    abandonoComputadoDesdeDiaSiguienteArt246 ⟨180⟩ ⟨180⟩ = true ∧
    procedeAbandonoPorMateriaArt247 .ordinariaCivilOMercantil = true ∧
    procedeAbandonoPorMateriaArt247 .etapaEjecucion = false ∧
    declaracionAbandonoValidaArt248 true false false = true ∧
    declaracionAbandonoValidaArt248 true true false = false ∧
    puedeNuevaDemandaTrasAbandonoArt249 0 ⟨0⟩ = true ∧
    puedeNuevaDemandaTrasAbandonoArt249 1 ⟨5⟩ = false ∧
    puedeNuevaDemandaTrasAbandonoArt249 1 ⟨6⟩ = true ∧
    puedeNuevaDemandaTrasAbandonoArt249 1 ⟨7⟩ = true ∧
    puedeNuevaDemandaTrasAbandonoArt249 2 ⟨12⟩ = false ∧
    puedeNuevaDemandaTrasAbandonoArt249 3 ⟨12⟩ = false := by
  decide

example :
    legitimadoImpugnarArt250 true true true = true ∧
    legitimadoImpugnarArt250 true false true = false ∧
    recursoAdmisibleUnicaVezArt251 .apelacion false = true ∧
    recursoAdmisibleUnicaVezArt251 .apelacion true = false ∧
    interposicionSimultaneaRecursosValidaArt252 true true = true ∧
    interposicionSimultaneaRecursosValidaArt252 true false = false ∧
    procedeAclaracionOAmpliacionArt253 true false = true ∧
    procedeAclaracionOAmpliacionArt253 false false = false ∧
    procedeRevocatoriaOReformaArt254 true = true ∧
    procedeRevocatoriaOReformaArt254 false = false ∧
    tramiteHorizontalEnTerminoArt255 false true ⟨2⟩ ⟨47⟩ ⟨23⟩ = true ∧
    tramiteHorizontalEnTerminoArt255 false true ⟨3⟩ ⟨48⟩ ⟨24⟩ = true ∧
    tramiteHorizontalEnTerminoArt255 false true ⟨4⟩ ⟨48⟩ ⟨24⟩ = false ∧
    tramiteHorizontalEnTerminoArt255 false true ⟨3⟩ ⟨49⟩ ⟨24⟩ = false ∧
    tramiteHorizontalEnTerminoArt255 false true ⟨3⟩ ⟨48⟩ ⟨25⟩ = false ∧
    procedeApelacionPrimeraInstanciaArt256 true false = true ∧
    procedeApelacionPrimeraInstanciaArt256 false false = false ∧
    contestacionApelacionValidaArt258 false true true ⟨9⟩ = true ∧
    contestacionApelacionValidaArt258 false true true ⟨10⟩ = true ∧
    contestacionApelacionValidaArt258 false true true ⟨11⟩ = false ∧
    contestacionApelacionValidaArt258 true true true ⟨4⟩ = true ∧
    contestacionApelacionValidaArt258 true true true ⟨5⟩ = true ∧
    contestacionApelacionValidaArt258 true true true ⟨6⟩ = false ∧
    efectoApelacionPorDefectoArt259 none = .suspensivo ∧
    efectoApelacionPorDefectoArt259 (some .diferido) = .diferido ∧
    audienciaSegundaInstanciaEnTerminoArt260 false ⟨14⟩ = true ∧
    audienciaSegundaInstanciaEnTerminoArt260 false ⟨15⟩ = true ∧
    audienciaSegundaInstanciaEnTerminoArt260 false ⟨16⟩ = false ∧
    audienciaSegundaInstanciaEnTerminoArt260 true ⟨9⟩ = true ∧
    audienciaSegundaInstanciaEnTerminoArt260 true ⟨10⟩ = true ∧
    audienciaSegundaInstanciaEnTerminoArt260 true ⟨11⟩ = false ∧
    efectoApelacionProcedenteArt262 false false true = .noSuspensivo ∧
    efectoApelacionProcedenteArt262 false true false = .diferido ∧
    efectoApelacionProcedenteArt262 true false false = .suspensivo ∧
    adhesionApelacionSubsisteArt263 true = true ∧
    ejecucionParcialTrasApelacionArt264 true = true ∧
    recursoContraApelacionAdmisibleArt265 .casacion = true ∧
    recursoContraApelacionAdmisibleArt265 .apelacion = false := by
  decide

example :
    casacionProcedenteYEnTerminoArt266 true true ⟨29⟩ = true ∧
    casacionProcedenteYEnTerminoArt266 true true ⟨30⟩ = true ∧
    casacionProcedenteYEnTerminoArt266 true true ⟨31⟩ = false ∧
    escritoCasacionCompletoArt267 true true true true = true ∧
    escritoCasacionCompletoArt267 true false true true = false ∧
    causalCasacionValidaArt268 .nulidadOIndefensionProcesal = true ∧
    causalCasacionValidaArt268 .otraCausalNoTaxativa = false ∧
    calificacionProvincialCasacionValidaArt269 true = true ∧
    tramiteAdmisionCasacionEnTerminoArt270 false ⟨14⟩ ⟨4⟩ ⟨29⟩ = true ∧
    tramiteAdmisionCasacionEnTerminoArt270 false ⟨15⟩ ⟨5⟩ ⟨30⟩ = true ∧
    tramiteAdmisionCasacionEnTerminoArt270 false ⟨16⟩ ⟨5⟩ ⟨30⟩ = false ∧
    tramiteAdmisionCasacionEnTerminoArt270 false ⟨15⟩ ⟨6⟩ ⟨30⟩ = false ∧
    tramiteAdmisionCasacionEnTerminoArt270 false ⟨15⟩ ⟨5⟩ ⟨31⟩ = false ∧
    suspensionEjecucionCasacionArt271 true ⟨2⟩ ⟨9⟩ = true ∧
    suspensionEjecucionCasacionArt271 true ⟨3⟩ ⟨10⟩ = true ∧
    suspensionEjecucionCasacionArt271 true ⟨4⟩ ⟨10⟩ = false ∧
    suspensionEjecucionCasacionArt271 true ⟨3⟩ ⟨11⟩ = false ∧
    audienciaCasacionEnTerminoArt272 ⟨29⟩ = true ∧
    audienciaCasacionEnTerminoArt272 ⟨30⟩ = true ∧
    audienciaCasacionEnTerminoArt272 ⟨31⟩ = false ∧
    remisionPorNulidadCasacionEnTerminoArt273 true ⟨29⟩ = true ∧
    remisionPorNulidadCasacionEnTerminoArt273 true ⟨30⟩ = true ∧
    remisionPorNulidadCasacionEnTerminoArt273 true ⟨31⟩ = false ∧
    seEjecutaPeseACasacionArt274 false false = true ∧
    seEjecutaPeseACasacionArt274 true false = false ∧
    destinoCaucionCasacionArt275 .aceptadoTotal = .devueltaTotalRecurrente ∧
    destinoCaucionCasacionArt275 .rechazadoTotal = .entregadaTotalPerjudicado ∧
    legitimadoCasacionArt277 true true true false = true ∧
    legitimadoCasacionArt277 true false true false = false ∧
    procedeRecursoHechoArt278 true = true ∧
    recursoHechoImprocedenteArt279 false true false = true ∧
    recursoHechoImprocedenteArt279 false false false = false ∧
    interposicionRecursoHechoEnTerminoArt280 ⟨2⟩ = true ∧
    interposicionRecursoHechoEnTerminoArt280 ⟨3⟩ = true ∧
    interposicionRecursoHechoEnTerminoArt280 ⟨4⟩ = false ∧
    remisionRecursoHechoEnTerminoArt281 false ⟨4⟩ = true ∧
    remisionRecursoHechoEnTerminoArt281 false ⟨5⟩ = true ∧
    remisionRecursoHechoEnTerminoArt281 false ⟨6⟩ = false ∧
    resolucionRecursoHechoArt283 true = true ∧
    condenaCostasLitigacionAbusivaArt284 true false = (true, true) ∧
    condenaCostasLitigacionAbusivaArt284 true true = (false, true) ∧
    condenaCostasObligatoriaArt286 true false false false = true ∧
    juzgadorPagaCostasPorNulidadArt287 true true = true ∧
    ejecucionPrincipalAnteApelacionCostasArt288 true = true := by
  decide

example :
    correspondeProcedimientoOrdinarioArt289 false = true ∧
    correspondeProcedimientoOrdinarioArt289 true = false ∧
    procedeAccionColusoriaOrdinariaArt290 true = true ∧
    plazosOrdinarioContestacionYReconvencionArt291 true ⟨29⟩ ⟨2⟩ ⟨29⟩ = true ∧
    plazosOrdinarioContestacionYReconvencionArt291 true ⟨30⟩ ⟨3⟩ ⟨30⟩ = true ∧
    plazosOrdinarioContestacionYReconvencionArt291 true ⟨31⟩ ⟨3⟩ ⟨30⟩ = false ∧
    plazosOrdinarioContestacionYReconvencionArt291 true ⟨30⟩ ⟨4⟩ ⟨30⟩ = false ∧
    plazosOrdinarioContestacionYReconvencionArt291 true ⟨30⟩ ⟨3⟩ ⟨31⟩ = false ∧
    audienciaPreliminarEnPlazoArt292 ⟨2⟩ ⟨10⟩ = true ∧
    audienciaPreliminarEnPlazoArt292 ⟨3⟩ ⟨9⟩ = false ∧
    audienciaPreliminarEnPlazoArt292 ⟨3⟩ ⟨10⟩ = true ∧
    audienciaPreliminarEnPlazoArt292 ⟨3⟩ ⟨20⟩ = true ∧
    audienciaPreliminarEnPlazoArt292 ⟨3⟩ ⟨21⟩ = false ∧
    audienciaPreliminarEnPlazoArt292 ⟨4⟩ ⟨15⟩ = false ∧
    comparecenciaYDiferimientoPreliminarArt293 true true 0 = true ∧
    comparecenciaYDiferimientoPreliminarArt293 true true 1 = false ∧
    comparecenciaYDiferimientoPreliminarArt293 true true 2 = false ∧
    etapasAudienciaPreliminarCumplidasArt294 true true true = true ∧
    subsanacionExcepcionPreviaEnTerminoArt295 true false ⟨5⟩ ⟨9⟩ = true ∧
    subsanacionExcepcionPreviaEnTerminoArt295 true false ⟨6⟩ ⟨10⟩ = true ∧
    subsanacionExcepcionPreviaEnTerminoArt295 true false ⟨7⟩ ⟨10⟩ = false ∧
    subsanacionExcepcionPreviaEnTerminoArt295 true false ⟨6⟩ ⟨11⟩ = false ∧
    subsanacionExcepcionPreviaEnTerminoArt295 false true ⟨10⟩ ⟨0⟩ = true ∧
    subsanacionExcepcionPreviaEnTerminoArt295 false true ⟨11⟩ ⟨0⟩ = false ∧
    efectoApelacionExcepcionPreviaArt296 true = .suspensivo ∧
    efectoApelacionExcepcionPreviaArt296 false = .diferido ∧
    audienciaJuicioEnTerminoArt297 ⟨29⟩ = true ∧
    audienciaJuicioEnTerminoArt297 ⟨30⟩ = true ∧
    audienciaJuicioEnTerminoArt297 ⟨31⟩ = false ∧
    domicilioCompetenteEstadoArt299 true = .domicilioActor ∧
    domicilioCompetenteEstadoArt299 false = .domicilioDemandado ∧
    reclamoAdministrativoExtinguidoArt300 true = true ∧
    normativaAplicableContenciosoArt302 false = true ∧
    legitimadoActivoContenciosoArt303 true = true ∧
    legitimadoPasivoContenciosoArt304 true = true ∧
    patrocinioAdministracionValidoArt305 true true true = true := by
  decide

example :
    accionContenciosaEnTerminoArt306 .subjetivaOPlenaJurisdiccion ⟨89⟩ ⟨0⟩ = true ∧
    accionContenciosaEnTerminoArt306 .subjetivaOPlenaJurisdiccion ⟨90⟩ ⟨0⟩ = true ∧
    accionContenciosaEnTerminoArt306 .subjetivaOPlenaJurisdiccion ⟨91⟩ ⟨0⟩ = false ∧
    accionContenciosaEnTerminoArt306 .tributariaImpugnacionODirecta ⟨59⟩ ⟨0⟩ = true ∧
    accionContenciosaEnTerminoArt306 .tributariaImpugnacionODirecta ⟨60⟩ ⟨0⟩ = true ∧
    accionContenciosaEnTerminoArt306 .tributariaImpugnacionODirecta ⟨61⟩ ⟨0⟩ = false ∧
    accionContenciosaEnTerminoArt306 .objetivaOAnulacion ⟨0⟩ ⟨2⟩ = true ∧
    accionContenciosaEnTerminoArt306 .objetivaOAnulacion ⟨0⟩ ⟨3⟩ = true ∧
    accionContenciosaEnTerminoArt306 .objetivaOAnulacion ⟨0⟩ ⟨4⟩ = false ∧
    accionContenciosaEnTerminoArt306 .materiaContractual ⟨0⟩ ⟨4⟩ = true ∧
    accionContenciosaEnTerminoArt306 .materiaContractual ⟨0⟩ ⟨5⟩ = true ∧
    accionContenciosaEnTerminoArt306 .materiaContractual ⟨0⟩ ⟨6⟩ = false ∧
    admisibilidadPorOportunidadContenciosaArt307 true = true ∧
    demandaContenciosaCompletaYNoArchivableArt308 true true = (true, true) ∧
    contestacionAdministracionCompletaArt309 true = true ∧
    pruebaAdmisibleContenciosoArt310 true false = false ∧
    pruebaAdmisibleContenciosoArt310 true true = true ∧
    cargaPruebaTributariaAdministracionArt311 true = true ∧
    sentenciaContenciosaOrdenaRestitucionArt313 true true = true ∧
    ejecucionSentenciaContenciosaArt314 true true true = true ∧
    tramiteExcepcionesCoactivaArt315 true = true ∧
    excepcionCoactivaAdmisibleArt316 .inexistenciaOExencion true = false ∧
    excepcionCoactivaAdmisibleArt316 .otraNoPrevista false = false ∧
    excepcionCoactivaAdmisibleArt316 .incompetenciaEjecutor false = true ∧
    excepcionCoactivaAdmisibleArt316 .extincionTotalOParcial false = true := by
  decide

example :
    montoCaucionSuspenderCoactivaArt317 ⟨10000⟩ = ⟨1000⟩ ∧
    estadoExcepcionCoactivaArt317 true false ⟨29⟩ = (true, true) ∧
    estadoExcepcionCoactivaArt317 true false ⟨30⟩ = (true, true) ∧
    estadoExcepcionCoactivaArt317 true false ⟨31⟩ = (true, false) ∧
    impugnacionTributariaEnOrdinarioArt320 true = true ∧
    convierteEnPagoIndebidoArt321 true true = true ∧
    accionEspecialTributariaAdmisibleArt322 true false = true ∧
    accionEspecialTributariaAdmisibleArt322 true true = false ∧
    acumulacionDemandaTributariaValidaArt323 true true true = true ∧
    montoCaucionTributariaArt324 ⟨10000⟩ = ⟨1000⟩ ∧
    suspendeActoTributarioArt324 true true ⟨24⟩ = true ∧
    suspendeActoTributarioArt324 true true ⟨25⟩ = true ∧
    suspendeActoTributarioArt324 true true ⟨26⟩ = false ∧
    efectoAbandonoTributarioArt325 true = true ∧
    esSumarioContenciosoAdminArt327 true = true ∧
    procedeRepeticionSolidariaArt328 true = true ∧
    actoAdministrativoPresuntoLegitimoArt329 false = true ∧
    cumplimientoSentenciaAdminArt331 true true true = true ∧
    pensionProvisionalDivorcioProcedenteArt332 ⟨20⟩ false = true ∧
    pensionProvisionalDivorcioProcedenteArt332 ⟨21⟩ false = false ∧
    pensionProvisionalDivorcioProcedenteArt332 ⟨22⟩ false = false ∧
    pensionProvisionalDivorcioProcedenteArt332 ⟨25⟩ true = true ∧
    audienciaVoluntarioEnPlazoArt335 true ⟨9⟩ = false ∧
    audienciaVoluntarioEnPlazoArt335 true ⟨10⟩ = true ∧
    audienciaVoluntarioEnPlazoArt335 true ⟨11⟩ = true ∧
    audienciaVoluntarioEnPlazoArt335 true ⟨19⟩ = true ∧
    audienciaVoluntarioEnPlazoArt335 true ⟨20⟩ = true ∧
    audienciaVoluntarioEnPlazoArt335 true ⟨21⟩ = false ∧
    oposicionVoluntarioConvierteASumarioArt336 true true ⟨14⟩ = true ∧
    oposicionVoluntarioConvierteASumarioArt336 true true ⟨15⟩ = true ∧
    oposicionVoluntarioConvierteASumarioArt336 true true ⟨16⟩ = false ∧
    apelableEnVoluntarioArt337 true = true ∧
    resultadoConsignacionArt338 true false false false = .extinguidaPorIncomparecenciaAcreedor ∧
    resultadoConsignacionArt338 true true true false = .concluidoPorAceptacion ∧
    rendicionCuentasPasaASumarioArt339 true false = true ∧
    divorcioMutuoVoluntarioJudicialArt340 true true false = true ∧
    competenciaInventarioYParticionArt341 true = true ∧
    inventarioCompletoArt342 true true true true = true ∧
    inventarioEspecialValidoArt343 true true true true = true := by
  decide

end LeyesEc.Fase7B.NivelA.COGEP.Bloque03
