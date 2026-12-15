import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COGEP.Bloque04

Formalización granular integral de las 104 unidades del Bloque04 del
**Código Orgánico General de Procesos (COGEP)**
(`codigo-organico-general-de-procesos`):
- Libro IV (Títulos I–II): inventario de menores (3 parientes mayores, oposición sumaria,
  reclamos de dominio en ordinario; Arts. 344–346), procedimiento ejecutivo (títulos ejecutivos,
  calificación 3d, contestación 15d, 5 excepciones taxativas, traslado oposición 3d, audiencia
  única máx. 20d, exclusión de casación; Arts. 347–355) y procedimiento monitorio (tope 50 SBU,
  exención de abogado hasta 3 SBU, término de pago 15d; Arts. 356–361).
- Libro V (Ejecución, Títulos I–II): reglas generales y ejecución de dar/hacer/no hacer
  (entrega especie 5d, comprobantes costas 5d, mandamiento y oposición 5d, audiencia avalúo 15d,
  embargo de créditos 3d, copartícipes 3d, impugnación cuentas unidad productiva 10d, segunda
  convocatoria máx. 10d; Arts. 362–394, excl. 363), remate y adjudicación (aviso 20d, depósito
  10 % / 15 %, base 100 % / 75 %, plazo inmuebles máx. 5 años, notificación calificación 48h,
  apelación 15d, consignación 10d; Arts. 395–413) y procedimiento concursal (espera máx. 3 años,
  informe auditor 10d, pasivo > 120 % activo, junta 10–20d, oposiciones 10d, mayoría > 50 %,
  rehabilitación > 10 años abandono, interdicción 50 % masa común, síndico 24h e informe 15d;
  Arts. 414–439, excl. 415).
- Disposiciones Generales (1–4) y Disposiciones Transitorias (1–2 y 1–3 de ley reformatoria).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COGEP.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-general-de-procesos"
def codigoPadre : String := "COGEP"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-344", "art-345", "art-346", "art-347", "art-348", "art-349", "art-350", "art-351"
  , "art-352", "art-353", "art-354", "art-355", "art-356", "art-357", "art-358", "art-359"
  , "art-360", "art-361", "art-362", "art-364", "art-365", "art-366", "art-367", "art-368"
  , "art-369", "art-370", "art-370-a", "art-371", "art-372", "art-373", "art-374", "art-375"
  , "art-376", "art-377", "art-378", "art-379", "art-380", "art-381", "art-382", "art-383"
  , "art-384", "art-385", "art-386", "art-387", "art-388", "art-389", "art-390", "art-391"
  , "art-392", "art-393", "art-394", "art-395", "art-396", "art-397", "art-398", "art-399"
  , "art-400", "art-401", "art-402", "art-403", "art-404", "art-405", "art-406", "art-407"
  , "art-408", "art-409", "art-410", "art-411", "art-412", "art-413", "art-414", "art-416"
  , "art-417", "art-418", "art-419", "art-420", "art-421", "art-422", "art-423", "art-424"
  , "art-425", "art-426", "art-427", "art-428", "art-429", "art-430", "art-431", "art-432"
  , "art-433", "art-434", "art-435", "art-436", "art-437", "art-438", "art-439"
  , "disposicion-general-primera", "disposicion-general-segunda"
  , "disposicion-general-tercera", "disposicion-general-cuarta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-primera-2", "disposicion-transitoria-segunda-2"
  , "disposicion-transitoria-tercera"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ViaObjecionInventarioArt346 where
  | sumario
  | ordinarioSeparado
  deriving DecidableEq, Repr, BEq

inductive TituloEjecutivoArt347 where
  | declaracionParteJuramento
  | copiaEscrituraPublica
  | documentoPrivadoReconocidoOFirmaElectronica
  | letraCambio
  | pagareALaOrden
  | testamento
  | transaccionExtrajudicial
  | contratoMutuo
  | otroPorLey
  deriving DecidableEq, Repr, BEq

inductive ExcepcionEjecutivaArt353 where
  | tituloNoEjecutivo
  | nulidadFormalOFalsedad
  | extincionTotalOParcial
  | llamamientoJuicioUsuraOEnriquecimiento
  | excepcionesPreviasCOGEP
  | otraNoPrevista
  deriving DecidableEq, Repr, BEq

inductive PruebaMonitoriaArt356 where
  | documentoFirmadoOSenalDeudor
  | facturaORelacionPrevia
  | certificacionCondominioClubOEducativo
  | contratoODeclaracionArrendamientoMora
  | detalleRemuneracionesTrabajador
  deriving DecidableEq, Repr, BEq

inductive CausaOposicionMandamientoArt373 where
  | pagoODacionEnPago
  | transaccion
  | remision
  | novacion
  | confusion
  | compensacion
  | perdidaODestruccionCosaDebida
  | convenioArbitralCasosArt363
  | otraNoPrevista
  deriving DecidableEq, Repr, BEq

inductive TipoBienEmbargoArt377 where
  | dineroDeudor
  | bienGravadoGarantiaReal
  | bienConProvidenciaPreventiva
  | otroBienConPruebaPropiedad
  deriving DecidableEq, Repr, BEq

inductive TipoBienEfectoEmbargoArt389 where
  | inmueble
  | muebleRegistrable
  | muebleNoInscribible
  deriving DecidableEq, Repr, BEq

inductive ModalidadRemateArt398 where
  | plataformaConsejoJudicatura
  | entidadAutorizadaPorAcuerdo
  | martilloPublicoPorAcuerdo
  deriving DecidableEq, Repr, BEq

inductive FormaPagoPosturaArt401 where
  | contado
  | plazo
  deriving DecidableEq, Repr, BEq

inductive TipoBienRemateArt401 where
  | inmueble
  | mueble
  deriving DecidableEq, Repr, BEq

inductive CausalNulidadRemateArt406 where
  | diaDistintoAlSenalado
  | faltaPublicidadOrdenada
  | otraCausa
  deriving DecidableEq, Repr, BEq

inductive ProvidenciaRemateArt413 where
  | autoCalificacionPostura
  | autoAdjudicacion
  | otraProvidencia
  deriving DecidableEq, Repr, BEq

inductive TipoInsolvenciaArt417 where
  | fortuita
  | culpable
  | fraudulenta
  deriving DecidableEq, Repr, BEq

inductive PropuestaOposicionJuntaArt428 where
  | esperaConCapitalizacion
  | remisionMenorConvenio
  | combinacionIdenticaConvenio
  | otraPropuesta
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes legales y funciones ejecutables puras
-- ============================================================================

-- Constantes de umbrales exactos del Bloque04
def parientesFirmantesInventarioExiguoArt344 : Nat := 3
def terminoCalificacionEjecutivoDiasArt351 : Dias := ⟨3⟩
def terminoContestacionEjecutivoDiasArt351 : Dias := ⟨15⟩
def terminoTrasladoOposicionEjecutivoDiasArt354 : Dias := ⟨3⟩
def maxAudienciaUnicaEjecutivoDiasArt354 : Dias := ⟨20⟩
def topeMontoMonitorioSBUArt356 : SBU := ⟨50⟩
def topeSinAbogadoMonitorioSBUArt357 : SBU := ⟨3⟩
def terminoPagoMonitorioDiasArt358 : Dias := ⟨15⟩
def terminoEntregaEspecieDiasArt366 : Dias := ⟨5⟩
def terminoComprobantesCostasDiasArt371 : Dias := ⟨5⟩
def terminoCumplimientoMandamientoDiasArt372 : Dias := ⟨5⟩
def boletasNotificacionEjecucionArt372 : Nat := 3
def terminoOposicionMandamientoDiasArt373 : Dias := ⟨5⟩
def maxAudienciaEjecucionDiasArt375 : Dias := ⟨15⟩
def terminoOposicionCreditoEmbargadoDiasArt379 : Dias := ⟨3⟩
def terminoRehusoCoparticipeDiasArt380 : Dias := ⟨3⟩
def terminoImpugnacionCuentasUnidadProdDiasArt383 : Dias := ⟨10⟩
def maxReprogramacionesAudienciaEjecucionArt393 : Nat := 1
def maxNuevaAudienciaEjecucionDiasArt393 : Dias := ⟨10⟩
def anticipacionMinimaAvisoRemateDiasArt399 : Dias := ⟨20⟩
def depositoPosturaContadoBpsArt399 : PuntosBase := ⟨1000⟩
def depositoPosturaPlazoBpsArt399 : PuntosBase := ⟨1500⟩
def senalamientoMinimoRebajaRemateArt400 : Nat := 3
def posturaMinimaSenalamiento1y2BpsArt400 : PuntosBase := ⟨10000⟩
def posturaMinimaDesde3erBpsArt400 : PuntosBase := ⟨7500⟩
def maxPlazoInmuebleRemateAniosArt401 : Anios := ⟨5⟩
def plazoNotificacionCalificacionHorasArt402 : Horas := ⟨48⟩
def terminoFalloApelacionRemateDiasArt402 : Dias := ⟨15⟩
def depositoExcesoAcreedorBpsArt404 : PuntosBase := ⟨1000⟩
def terminoConsignacionPostorDiasArt407 : Dias := ⟨10⟩
def terminoConsignacionSiguientePostorDiasArt408 : Dias := ⟨10⟩
def maxEsperaConcursoPreventivoAniosArt419 : Anios := ⟨3⟩
def maxInformeAuditorPreventivoDiasArt420 : Dias := ⟨10⟩
def topePasivoSobreActivoPreventivoBpsArt420 : PuntosBase := ⟨12000⟩
def minConvocatoriaJuntaPreventivoDiasArt420 : Dias := ⟨10⟩
def maxConvocatoriaJuntaPreventivoDiasArt420 : Dias := ⟨20⟩
def terminoOposicionAcreedoresConcursoDiasArt425 : Dias := ⟨10⟩
def terminoOposicionPagoDeudorDiasArt426 : Dias := ⟨10⟩
def mayoriaCreditosConcordatoBpsArt427 : PuntosBase := ⟨5000⟩
def minAcreedoresSiUnoSuperaMitadArt427 : Nat := 2
def terminoOposicionAudienciaJuntaDiasArt428 : Dias := ⟨10⟩
def minAbandonoRehabilitacionAniosArt430 : Anios := ⟨10⟩
def porcentajeMasaComunFallidoBpsArt432 : PuntosBase := ⟨5000⟩
def plazoAceptacionSindicoHorasArt434 : Horas := ⟨24⟩
def terminoInformeSindicoDiasArt435 : Dias := ⟨15⟩

-- Libro IV, Título I, Cap. IV, Sec. V (Arts. 344–346): Inventario
def eximirInventarioSolemneArt344 (bienesMenorExiguos firmaRepLegal : Bool)
    (firmasParientesMayoresCercanos : Nat) : Bool :=
  bienesMenorExiguos && firmaRepLegal &&
  decide (firmasParientesMayoresCercanos ≥ parientesFirmantesInventarioExiguoArt344)

def aprobacionInventarioEnAudienciaArt345 (trasladadoAInteresados
    existenObservaciones existenReclamosPropiedad : Bool) : Bool × Bool :=
  let aprobado := trasladadoAInteresados && !existenObservaciones && !existenReclamosPropiedad
  (aprobado, aprobado)

def viaObjecionInventarioArt346 (esReclamoDominio : Bool) : ViaObjecionInventarioArt346 :=
  if esReclamoDominio then .ordinarioSeparado else .sumario

def apruebaParcialYAbrirFuerzaPublicaArt346 (hayParteNoObjetada negativaTerceroExamen : Bool) :
    Bool × Bool :=
  (hayParteNoObjetada, negativaTerceroExamen)

-- Libro IV, Título II, Cap. I (Arts. 347–355): Procedimiento Ejecutivo
def esTituloEjecutivoArt347 (t : TituloEjecutivoArt347) (contieneDarOHacer : Bool) : Bool :=
  contieneDarOHacer &&
  match t with
  | _ => true

def obligacionEjecutivaProcedenteArt348 (clara pura determinada actualmenteExigible
    esDinero liquidaOLiquidable clausulaAceleracionVencida condicionCumplidaOResolutoria
    soloParteLiquida acompanaLiquidacionPormenorizada : Bool) : Bool :=
  clara && pura && determinada && actualmenteExigible &&
  (!esDinero || liquidaOLiquidable || (soloParteLiquida && acompanaLiquidacionPormenorizada)) &&
  (condicionCumplidaOResolutoria || clausulaAceleracionVencida)

def demandaEjecutivaAdmisibleArt349 (cumpleRequisitosGenerales acompanaTituloEjecutivo : Bool) : Bool :=
  cumpleRequisitosGenerales && acompanaTituloEjecutivo

def denegacionPlanoEjecutivaArt350 (prestaMeritoEjecutivo : Bool) : Bool :=
  !prestaMeritoEjecutivo

def plazosYMedidasEjecutivoArt351 (diasCalificacion diasContestacion : Dias)
    (adjuntaCertificadosPropiedad esCreditoHipotecario solicitaEmbargoInmueble : Bool) :
    Bool × Bool × Bool :=
  (decide (diasCalificacion.valor ≤ terminoCalificacionEjecutivoDiasArt351.valor),
   decide (diasContestacion.valor ≤ terminoContestacionEjecutivoDiasArt351.valor),
   adjuntaCertificadosPropiedad || (!solicitaEmbargoInmueble || esCreditoHipotecario))

def sentenciaInmediataSinRecursoArt352 (vencioTermino sinCumplimiento
    excepcionesPermitidas : Bool) : Bool × Bool :=
  let dictaInmediata := vencioTermino && sinCumplimiento && !excepcionesPermitidas
  (dictaInmediata, !dictaInmediata)

def excepcionEjecutivaAdmisibleArt353 (e : ExcepcionEjecutivaArt353)
    (demandadoEsAcusadorOProcesoUsura : Bool) : Bool :=
  match e with
  | .otraNoPrevista => false
  | .llamamientoJuicioUsuraOEnriquecimiento => demandadoEsAcusadorOProcesoUsura
  | _ => true

def audienciaYRecursosEjecutivoArt354 (diasNotificacionOposicion diasAudienciaUnica : Dias)
    (consignoOCauciono : Bool) : Bool × Bool × Bool :=
  (decide (diasNotificacionOposicion.valor ≤ terminoTrasladoOposicionEjecutivoDiasArt354.valor) &&
   decide (diasAudienciaUnica.valor ≤ maxAudienciaUnicaEjecutivoDiasArt354.valor),
   consignoOCauciono,
   false)

-- Libro IV, Título II, Cap. II (Arts. 356–361): Procedimiento Monitorio
def procedeMonitorioArt356 (montoSBU : SBU) (liquidaExigibleVencida sinTituloEjecutivo
    esDocumentoUnilateral pruebaRelacionPrevia : Bool) (prueba : PruebaMonitoriaArt356) : Bool :=
  liquidaExigibleVencida &&
  sinTituloEjecutivo &&
  decide (montoSBU.cantidad ≤ topeMontoMonitorioSBUArt356.cantidad) &&
  match prueba with
  | .facturaORelacionPrevia => !esDocumentoUnilateral || pruebaRelacionPrevia
  | _ => true

def requierePatrocinioAbogadoMonitorioArt357 (montoSBU : SBU) (tieneFormularioOExplicacion : Bool) :
    Bool × Bool :=
  (tieneFormularioOExplicacion,
   decide (montoSBU.cantidad > topeSinAbogadoMonitorioSBUArt357.cantidad))

def mandamientoPagoMonitorioArt358 (demandaAdmisible citadoDeudor comparecioConOposicion : Bool)
    (diasParaPago : Dias) : Bool × Bool :=
  let enTermino := demandaAdmisible && citadoDeudor &&
    decide (diasParaPago.valor ≤ terminoPagoMonitorioDiasArt358.valor)
  (enTermino, enTermino && !comparecioConOposicion)

def tramiteOposicionMonitorioArt359 (hayOposicion intentaReformaDemanda intentaReconvencion : Bool) :
    Bool × Bool :=
  (hayOposicion, !intentaReformaDemanda && !intentaReconvencion)

def devengaInteresMaximoLegalMonitorioArt360 (citadoReclamo existenCompensatoriosPactados : Bool) :
    Bool :=
  citadoReclamo && !existenCompensatoriosPactados

def conclusionOAcuerdoMonitorioArt361 (pagoTotal acuerdoFormulaPago : Bool) : Bool × Bool :=
  (pagoTotal, acuerdoFormulaPago)

-- Libro V, Título I, Cap. I–II (Arts. 365–394): Reglas Generales y Ejecución
def accesoRegistrosPublicosEjecucionArt365 (deOficioOAOrdenParte esDatoBienesEjecutado : Bool) : Bool :=
  deOficioOAOrdenParte && esDatoBienesEjecutado

def ejecucionEspecieOCuerpoCiertoArt366 (diasEntrega : Dias)
    (oposicionFundadaTercero imposibilidadEntrega : Bool) : Bool × Bool :=
  (decide (diasEntrega.valor ≤ terminoEntregaEspecieDiasArt366.valor) && !oposicionFundadaTercero,
   imposibilidadEntrega)

def ejecucionGeneroYPensionesPeriodicasArt367 (esGenero esPensionPeriodica
    incluyePeriodosSubsiguientes : Bool) : Bool :=
  (esGenero || !esPensionPeriodica) || incluyePeriodosSubsiguientes

def ejecucionObligacionHacerArt368 (vencioTermino ordenoTercero esOtorgamientoInstrumento : Bool) :
    Bool × Bool :=
  (vencioTermino && ordenoTercero, esOtorgamientoInstrumento)

def ejecucionObligacionNoHacerArt369 (yaSeEfectuo posibleDeshacer : Bool) : Bool × Bool :=
  (yaSeEfectuo && posibleDeshacer, yaSeEfectuo && !posibleDeshacer)

def solicitudEjecucionTituloNoSentenciaArt370 (cumpleRequisitosDemanda identificaTituloEjecucion : Bool) :
    Bool :=
  cumpleRequisitosDemanda && identificaTituloEjecucion

def solicitudEjecucionActoPresuntoArt370A (declaracionJuramentoSinNotificacion
    acompaniaOriginalFeRecepcion : Bool) : Bool :=
  declaracionJuramentoSinNotificacion && acompaniaOriginalFeRecepcion

def liquidacionYComprobantesCostasArt371 (diasComprobantes : Dias) (esProcesoLaboral : Bool) :
    Bool × Bool :=
  (decide (diasComprobantes.valor ≤ terminoComprobantesCostasDiasArt371.valor), esProcesoLaboral)

def mandamientoEjecucionEnTerminoArt372 (esSentenciaEjecutoriada notificadoEnPersona : Bool)
    (boletasNotificadas : Nat) (diasCumplimiento : Dias) (cumplioObligacion : Bool) :
    Bool × Bool × Bool :=
  let notifValida := esSentenciaEjecutoriada || notificadoEnPersona ||
    decide (boletasNotificadas ≥ boletasNotificacionEjecucionArt372)
  let enTermino := decide (diasCumplimiento.valor ≤ terminoCumplimientoMandamientoDiasArt372.valor)
  (notifValida, enTermino, cumplioObligacion)

def oposicionMandamientoEjecucionArt373 (causa : CausaOposicionMandamientoArt373)
    (diasOposicion : Dias) (posteriorATitulo debidamenteJustificada casoFortuitoProbado : Bool) :
    Bool × Bool :=
  let causaValida :=
    match causa with
    | .otraNoPrevista => false
    | .perdidaODestruccionCosaDebida => casoFortuitoProbado
    | _ => true
  let admisible := causaValida && posteriorATitulo && debidamenteJustificada &&
    decide (diasOposicion.valor ≤ terminoOposicionMandamientoDiasArt373.valor)
  (admisible, false)

def formulaPagoEjecucionArt374 (esAPlazo incluyeGarantia ejecutanteDispensaGarantia
    oposicionTerceristas : Bool) : Bool × Bool :=
  ((!esAPlazo || incluyeGarantia || ejecutanteDispensaGarantia), !oposicionTerceristas)

def audienciaAvaluoEjecucionEnTerminoArt375 (diasAudiencia : Dias)
    (informeConSustentoYFirmaDepositario : Bool) : Bool :=
  informeConSustentoYFirmaDepositario &&
  decide (diasAudiencia.valor ≤ maxAudienciaEjecucionDiasArt375.valor)

def subsistenciaMedidaPreventivaEmbargoArt376 (medidaPrevia remateRealizado : Bool) : Bool :=
  medidaPrevia && !remateRealizado

def ordenPrelacionEmbargoArt377 (b : TipoBienEmbargoArt377) : Nat :=
  match b with
  | .dineroDeudor => 1
  | .bienGravadoGarantiaReal => 2
  | .bienConProvidenciaPreventiva => 3
  | .otroBienConPruebaPropiedad => 4

def embargoDineroPagoInmediatoArt378 (dineroAprehendido transferidoACuentaJudicatura : Bool) : Bool :=
  dineroAprehendido && transferidoACuentaJudicatura

def embargoCreditoOposicionEnTerminoArt379 (notificadoTerceroDeudor enAudiencia : Bool)
    (diasOposicion : Dias) : Bool :=
  notificadoTerceroDeudor &&
  (enAudiencia || decide (diasOposicion.valor ≤ terminoOposicionCreditoEmbargadoDiasArt379.valor))

def embargoCuotaYDepositoArt380 (esSociedadConyugal conyugeMayorEdad coparticipeRehusa : Bool)
    (diasRehuso : Dias) : Bool × Bool :=
  let depositarioCoparticipe := !coparticipeRehusa &&
    decide (diasRehuso.valor ≤ terminoRehusoCoparticipeDiasArt380.valor)
  let conyugeAdmin := esSociedadConyugal && conyugeMayorEdad && !coparticipeRehusa
  (depositarioCoparticipe, conyugeAdmin)

def embargoBienesMueblesArt381 (inventarioCompleto conAnticresisJudicial esRegistrable inscrito : Bool) :
    Bool × Bool :=
  (inventarioCompleto && (!esRegistrable || inscrito), conAnticresisJudicial)

def embargoVehiculoArt382 (intervencionPolicia sinMenoscabo comunicadoTransito : Bool) : Bool :=
  intervencionPolicia && sinMenoscabo && comunicadoTransito

def impugnacionCuentasUnidadProductivaArt383 (diasDesdeNotificacion : Dias)
    (impugnacionAceptada : Bool) : Bool × Bool :=
  (decide (diasDesdeNotificacion.valor ≤ terminoImpugnacionCuentasUnidadProdDiasArt383.valor),
   impugnacionAceptada)

def embargoInmuebleYContratosPreviosArt384 (perteneceEjecutado noEmbargadoPrevio
    contratoArriendoPosteriorAHipotecaOEmbargo : Bool) : Bool × Bool :=
  (perteneceEjecutado && noEmbargadoPrevio, !contratoArriendoPosteriorAHipotecaOEmbargo)

def prelacionEmbargoHipotecarioArt385 (segundoEsHipotecario primeroEsHipotecario
    segundaHipotecaEsAnterior : Bool) : Bool :=
  (segundoEsHipotecario && !primeroEsHipotecario) ||
  (segundoEsHipotecario && primeroEsHipotecario && segundaHipotecaEsAnterior)

def prelacionEmbargoLaboralColectivoArt386 (esEmbargoLaboralColectivo embargoPrevioEsAlimentos
    pagoEfectivoOChequeCertificado : Bool) : Bool × Bool :=
  (esEmbargoLaboralColectivo && !embargoPrevioEsAlimentos, !pagoEfectivoOChequeCertificado)

def medidasPolicialesEmbargoArt387 (ordenJudicial ingresoDesalojoDescerrajamientoOAprehension : Bool) :
    Bool :=
  ordenJudicial && ingresoDesalojoDescerrajamientoOAprehension

def actaEmbargoValidaArt388 (suscritaPoliciaYDepositario lugarDiaHora
    detalleYRespaldoDigital identificacionFuncionarios : Bool) : Bool :=
  suscritaPoliciaYDepositario && lugarDiaHora && detalleYRespaldoDigital && identificacionFuncionarios

def efectoEmbargoTercerosArt389 (tipo : TipoBienEfectoEmbargoArt389)
    (inscritoRegistro elaboradaActaEmbargo : Bool) : Bool :=
  match tipo with
  | .inmueble => inscritoRegistro
  | .muebleRegistrable => inscritoRegistro
  | .muebleNoInscribible => elaboradaActaEmbargo

def liberacionBienesAntesCierreRemateArt390 (antesCierreRemate consignoValorMandamiento : Bool) : Bool :=
  antesCierreRemate && consignoValorMandamiento

def cobroGastosDepositarioArt391 (gastosJustificados : Bool) : Bool :=
  gastosJustificados

def audienciaEjecucionYOfertaTerceroArt392 (precioOfrecidoTercero montoObligacion : CentavosUSD)
    (caucionSeriedadOferta acuerdoDeudorYAcreedor : Bool) : Bool :=
  caucionSeriedadOferta &&
  (acuerdoDeudorYAcreedor || decide (precioOfrecidoTercero.valor > montoObligacion.valor))

def reprogramacionAudienciaEjecucionArt393 (numReprogramaciones : Nat) (diasNuevaAudiencia : Dias)
    (asistioAlguno enSegundaConvocatoria peticionJustificada : Bool) : Bool × Bool :=
  let reprogramacionValida :=
    decide (numReprogramaciones ≤ maxReprogramacionesAudienciaEjecucionArt393) &&
    decide (diasNuevaAudiencia.valor ≤ maxNuevaAudienciaEjecucionDiasArt393.valor)
  let puedeCelebrarse :=
    if enSegundaConvocatoria then asistioAlguno || peticionJustificada
    else asistioAlguno
  (reprogramacionValida, puedeCelebrarse)

def tramiteTerceriaAudienciaEjecucionArt394 (esTerceriaDominio tituloInscrito
    terceriaCoadyuvanteAceptada : Bool) : Bool × Bool :=
  (esTerceriaDominio && tituloInscrito, !esTerceriaDominio && terceriaCoadyuvanteAceptada)

-- Libro V, Título I, Cap. III (Arts. 395–413): Remate y Liquidación
def conclusionEjecucionPorExtincionArt395 (antesRemate acreditadaExtincionObligacion : Bool) : Bool :=
  antesRemate && acreditadaExtincionObligacion

def entregaDirectaBienesEjecutanteArt396 (esDineroEspecieOGenericoDemandado : Bool) : Bool :=
  esDineroEspecieOGenericoDemandado

def ventaTitulosValoresBolsaArt397 (transableEnBolsa casaValoresSorteadaAutorizada : Bool) : Bool :=
  transableEnBolsa && casaValoresSorteadaAutorizada

def modalidadRemateBienesArt398 (m : ModalidadRemateArt398) (acuerdoPartes : Bool) : Bool :=
  match m with
  | .plataformaConsejoJudicatura => true
  | .entidadAutorizadaPorAcuerdo => acuerdoPartes
  | .martilloPublicoPorAcuerdo => acuerdoPartes

def avisoYDepositoPosturaRemateArt399 (diasAnticipacionAviso : Dias)
    (esEjecutante sinTerceriasCoadyuvantes pagoAPlazo : Bool)
    (montoPostura : CentavosUSD) : Bool × CentavosUSD :=
  let avisoValido := decide (diasAnticipacionAviso.valor ≥ anticipacionMinimaAvisoRemateDiasArt399.valor)
  let deposito :=
    if esEjecutante && sinTerceriasCoadyuvantes && !pagoAPlazo then ⟨0⟩
    else if pagoAPlazo then ⟨aplicarPuntosBase montoPostura.valor depositoPosturaPlazoBpsArt399⟩
    else ⟨aplicarPuntosBase montoPostura.valor depositoPosturaContadoBpsArt399⟩
  (avisoValido, deposito)

def posturaMinimaRemateArt400 (numeroSenalamiento : Nat) (avaluoPericial postura : CentavosUSD) : Bool :=
  if numeroSenalamiento == 0 then false
  else if numeroSenalamiento < senalamientoMinimoRebajaRemateArt400 then
    decide (postura.valor ≥ aplicarPuntosBase avaluoPericial.valor posturaMinimaSenalamiento1y2BpsArt400)
  else
    decide (postura.valor ≥ aplicarPuntosBase avaluoPericial.valor posturaMinimaDesde3erBpsArt400)

def formaPagoPosturaRemateArt401 (tipoBien : TipoBienRemateArt401) (forma : FormaPagoPosturaArt401)
    (plazoAnios : Anios) (ofreceInteresLegalAnualAdelantado acuerdoPartesPlazoMueble : Bool) : Bool :=
  match forma with
  | .contado => true
  | .plazo =>
    match tipoBien with
    | .inmueble =>
      decide (plazoAnios.valor ≤ maxPlazoInmuebleRemateAniosArt401.valor) &&
      ofreceInteresLegalAnualAdelantado
    | .mueble => acuerdoPartesPlazoMueble

def calificacionYApelacionPosturasArt402 (horasNotificacion : Horas) (diasFalloCorte : Dias) : Bool :=
  decide (horasNotificacion.valor ≤ plazoNotificacionCalificacionHorasArt402.valor) &&
  decide (diasFalloCorte.valor ≤ terminoFalloApelacionRemateDiasArt402.valor)

def adjudicacionAntePosturasIgualesArt403 (igualesYMejores enMismaAudiencia : Bool) : Bool :=
  igualesYMejores && enMismaAudiencia

def depositoExcesoAcreedorRemateArt404 (esTrabajador : Bool)
    (avaluoBienes creditoEjecucion : CentavosUSD) : CentavosUSD :=
  if esTrabajador then ⟨0⟩
  else if avaluoBienes.valor > creditoEjecucion.valor then
    ⟨aplicarPuntosBase (avaluoBienes.valor - creditoEjecucion.valor) depositoExcesoAcreedorBpsArt404⟩
  else ⟨0⟩

def alternativasSinPostoresArt405 (sinPostores solicitaRetasaOEmbargoOtros : Bool) : Bool :=
  sinPostores && solicitaRetasaOEmbargoOtros

def nulidadRemateArt406 (c : CausalNulidadRemateArt406) : Bool × Bool :=
  match c with
  | .otraCausa => (false, false)
  | _ => (true, false)

def consignacionYAdjudicacionRemateArt407 (diasConsignacion : Dias)
    (datosIdentidadYDominio cancelaGravamenesAnteriores : Bool) : Bool :=
  decide (diasConsignacion.valor ≤ terminoConsignacionPostorDiasArt407.valor) &&
  datosIdentidadYDominio && cancelaGravamenesAnteriores

def incumplimientoPostorYQuiebraArt408 (postorConsigno : Bool) (diasSiguientePostor : Dias) :
    Bool × Bool :=
  (!postorConsigno && decide (diasSiguientePostor.valor ≤ terminoConsignacionSiguientePostorDiasArt408.valor),
   !postorConsigno)

def quiebraRemateArt409 (precioPreferenteIncumplido precioAdjudicado : CentavosUSD) : CentavosUSD :=
  ⟨precioPreferenteIncumplido.valor - precioAdjudicado.valor⟩

def protocolizacionInscripcionAdjudicacionArt410 (protocolizado inscrito : Bool) : Bool :=
  protocolizado && inscrito

def tradicionMaterialBienRematadoArt411 (intervencionPoliciaYDepositario conformeInventario : Bool) :
    Bool :=
  intervencionPoliciaYDepositario && conformeInventario

def distribucionProductoRemateArt412 (retencionOtroJuez : Bool)
    (productoRemate deudaTotal : CentavosUSD) : CentavosUSD × CentavosUSD :=
  let pagoAcreedor := min productoRemate.valor deudaTotal.valor
  let sobrante := if retencionOtroJuez then 0 else productoRemate.valor - pagoAcreedor
  (⟨pagoAcreedor⟩, ⟨sobrante⟩)

def providenciaRemateApelableArt413 (p : ProvidenciaRemateArt413) : Bool :=
  match p with
  | .autoCalificacionPostura => true
  | .autoAdjudicacion => true
  | .otraProvidencia => false

-- Libro V, Título II (Arts. 414–439): Procedimiento Concursal
def procedeConcursoAcreedoresArt414 (cesionBienesOInsolvencia esComercianteMatriculado : Bool) :
    Bool × Bool :=
  (cesionBienesOInsolvencia, cesionBienesOInsolvencia && esComercianteMatriculado)

def sePresumeInsolvenciaArt416 (noPagaNiDimite bienesLitigiososOFueraOIrrecuperables
    bienesNetosMenoresQueDeuda embargadosEnOtroSinSuficiencia : Bool) : Bool :=
  noPagaNiDimite || bienesLitigiososOFueraOIrrecuperables ||
  bienesNetosMenoresQueDeuda || embargadosEnOtroSinSuficiencia

def clasificacionInsolvenciaArt417 (t : TipoInsolvenciaArt417) : Bool :=
  match t with
  | .fraudulenta => false
  | _ => true

def competenciaConcursalDomicilioArt418 (juzgadorDomicilioDeudor acumulaEjecuciones : Bool) : Bool :=
  juzgadorDomicilioDeudor && acumulaEjecuciones

def solicitudConcursoPreventivoValidaArt419 (requisitosDemanda listaAcreedoresYActivoPasivo
    planPagos : Bool) (esperaSolicitada : Anios) : Bool :=
  requisitosDemanda && listaAcreedoresYActivoPasivo && planPagos &&
  decide (esperaSolicitada.valor ≤ maxEsperaConcursoPreventivoAniosArt419.valor)

def tramiteConcursoPreventivoArt420 (diasInformeAuditor diasConvocatoriaJunta : Dias)
    (activoTotal pasivoTotal : CentavosUSD) (creditoVencidoPrevio : Bool) : Bool × Bool × Bool :=
  let auditorEnTermino := decide (diasInformeAuditor.valor ≤ maxInformeAuditorPreventivoDiasArt420.valor)
  let pasaAConcursoVoluntario := creditoVencidoPrevio ||
    decide (pasivoTotal.valor > aplicarPuntosBase activoTotal.valor topePasivoSobreActivoPreventivoBpsArt420)
  let juntaEnPlazo := !pasaAConcursoVoluntario &&
    decide (diasConvocatoriaJunta.valor ≥ minConvocatoriaJuntaPreventivoDiasArt420.valor) &&
    decide (diasConvocatoriaJunta.valor ≤ maxConvocatoriaJuntaPreventivoDiasArt420.valor)
  (auditorEnTermino, pasaAConcursoVoluntario, juntaEnPlazo)

def solicitudConcursoVoluntarioCompletaArt421 (relacionBienes estadoDeudas titulosActivos
    memoriaCausas : Bool) : Bool :=
  relacionBienes && estadoDeudas && titulosActivos && memoriaCausas

def solicitudConcursoNecesarioArt422 (acreedorCumplePresupuestos anteJuzgadorDomicilioDeudor : Bool) :
    Bool :=
  acreedorCumplePresupuestos && anteJuzgadorDomicilioDeudor

def autoAperturaConcursoVoluntarioArt423 (citaAcreedores designaSindicoYEmbargo
    anotacionInscripcionesYFiscalia prohibicionAusenciaPais : Bool) : Bool :=
  citaAcreedores && designaSindicoYEmbargo && anotacionInscripcionesYFiscalia &&
  prohibicionAusenciaPais

def autoAperturaConcursoNecesarioArt424 (declaraInterdiccion requiereDocumentos : Bool) :
    Bool × Bool :=
  (declaraInterdiccion && requiereDocumentos, true)

def oposicionAcreedoresConcursoEnTerminoArt425 (diasDesdeCitacion : Dias)
    (esAcreedor : Bool) : Bool × Bool :=
  (esAcreedor && decide (diasDesdeCitacion.valor ≤ terminoOposicionAcreedoresConcursoDiasArt425.valor),
   false)

def oposicionDeudorPagandoEnTerminoArt426 (diasDesdeCitacion : Dias) (pagaDeuda : Bool) : Bool :=
  pagaDeuda && decide (diasDesdeCitacion.valor ≤ terminoOposicionPagoDeudorDiasArt426.valor)

def quorumConcordatoJuntaAcreedoresArt427 (creditosAFavor totalPasivo : CentavosUSD)
    (acreedoresAFavor : Nat) (hayUnAcreedorConMasDeMitad : Bool) : Bool :=
  let superaMitad := decide (creditosAFavor.valor >
    aplicarPuntosBase totalPasivo.valor mayoriaCreditosConcordatoBpsArt427)
  let cumplePluralidad := !hayUnAcreedorConMasDeMitad ||
    decide (acreedoresAFavor ≥ minAcreedoresSiUnoSuperaMitadArt427)
  superaMitad && cumplePluralidad

def oposicionAcuerdosJuntaEnTerminoArt428 (ausenteOEnContraOAbstenido : Bool)
    (diasOposicion diasAudiencia : Dias) (prop : PropuestaOposicionJuntaArt428) : Bool :=
  ausenteOEnContraOAbstenido &&
  decide (diasOposicion.valor ≤ terminoOposicionAudienciaJuntaDiasArt428.valor) &&
  decide (diasAudiencia.valor ≤ terminoOposicionAudienciaJuntaDiasArt428.valor) &&
  match prop with
  | .otraPropuesta => false
  | _ => true

def procedimientoSinAcuerdoJuntaArt429 (acuerdoAlcanzado : Bool) : Bool :=
  !acuerdoAlcanzado

def procedeRehabilitacionFallidoArt430 (pagoTotal certificacionPagoAcreedores : Bool)
    (aniosAbandono : Anios) (declaracionFraudulencia : Bool) : Bool :=
  pagoTotal || certificacionPagoAcreedores ||
  (!declaracionFraudulencia && decide (aniosAbandono.valor > minAbandonoRehabilitacionAniosArt430.valor))

def entregaBienesASindicoArt431 (bienesYDocumentosConInventario enAudienciaRegimenConcursal : Bool) :
    Bool :=
  bienesYDocumentosConInventario && enAudienciaRegimenConcursal

def repartoBienesPosterioresFallidoArt432 (esPatrimonioFamiliar : Bool)
    (bienesAdquiridosPosterior : CentavosUSD) : CentavosUSD × CentavosUSD :=
  if esPatrimonioFamiliar then (⟨0⟩, bienesAdquiridosPosterior)
  else
    let masaComun := aplicarPuntosBase bienesAdquiridosPosterior.valor porcentajeMasaComunFallidoBpsArt432
    (⟨masaComun⟩, ⟨bienesAdquiridosPosterior.valor - masaComun⟩)

def facultadesRepresentacionSindicoArt433 (precautelaAcreedores recaudarHaberes : Bool) : Bool :=
  precautelaAcreedores || recaudarHaberes

def aceptacionCargoSindicoEnPlazoArt434 (registradoCJ aceptadoEnPlazo : Bool)
    (horasDesdeNotificacion : Horas) : Bool :=
  registradoCJ && aceptadoEnPlazo &&
  decide (horasDesdeNotificacion.valor ≤ plazoAceptacionSindicoHorasArt434.valor)

def informeSindicoEnTerminoArt435 (diasDesdePosesion : Dias)
    (incluyeAvaluoYGradacion : Bool) : Bool :=
  incluyeAvaluoYGradacion &&
  decide (diasDesdePosesion.valor ≤ terminoInformeSindicoDiasArt435.valor)

def rendicionCuentasSindicoArt436 (periodicaOrdenada finalGestion : Bool) : Bool :=
  periodicaOrdenada && finalGestion

def distribucionPrelacionConcursalArt437 (prelacionResuelta todosBienesVendidos : Bool) :
    Bool × Bool :=
  (prelacionResuelta && todosBienesVendidos, prelacionResuelta && !todosBienesVendidos)

def gastosSubsistenciaPreferentesArt438 (esGastoSubsistenciaDeudorOCargo : Bool) : Bool :=
  esGastoSubsistenciaDeudorOCargo

def nulidadYControlDeudorConcursoArt439 (actoEnFraudeAcreedores cumplioDocumentosVoluntario : Bool) :
    Bool × Bool :=
  (actoEnFraudeAcreedores, cumplioDocumentosVoluntario)

-- Disposiciones Transitorias (1–2 originales y 1–3 reformatoria)
def normativaAplicableProcesoEnTramiteDT1 (iniciadoAntesVigenciaCOGEP : Bool) : Bool :=
  iniciadoAntesVigenciaCOGEP

def regimenTransitorioCoactivaExpropiacionDT2 (esCoactivaOExpropiacion respetaDebidoProcesoCRE : Bool) :
    Bool :=
  esCoactivaOExpropiacion && respetaDebidoProcesoCRE

def normativaRecusacionEnTramiteDT1_2 (recusacionEnTramiteAlEntrarLey : Bool) : Bool :=
  recusacionEnTramiteAlEntrarLey

def normativaCasacionSinCalificarDT2_2 (admisionOInadmisionPendiente : Bool) : Bool :=
  admisionOInadmisionPendiente

def normativaCasacionYaCalificadaDT3 (autoAdmisionOInadmisionPrevio : Bool) : Bool :=
  autoAdmisionOInadmisionPrevio

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque04 (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-344", categoria := .regla_mixta, resumen := "Exención de inventario solemne de bienes exiguos de menor con apunte privado firmado por representante legal y al menos 3 parientes cercanos mayores de edad.", funcionesAsociadas := ["eximirInventarioSolemneArt344"] }
  , { unidadId := "art-345", categoria := .regla_determinista, resumen := "Traslado y aprobación del inventario en la misma audiencia sin observaciones ni reclamos de dominio; sentencia causa ejecutoria.", funcionesAsociadas := ["aprobacionInventarioEnAudienciaArt345"] }
  , { unidadId := "art-346", categoria := .regla_determinista, resumen := "Oposición al inventario en proceso sumario, aprobación parcial de lo no objetado, auxilio de fuerza pública y reclamos de dominio en ordinario separado.", funcionesAsociadas := ["viaObjecionInventarioArt346", "apruebaParcialYAbrirFuerzaPublicaArt346"] }
  , { unidadId := "art-347", categoria := .definicion, resumen := "Catálogo legal de títulos ejecutivos con obligaciones de dar o hacer.", funcionesAsociadas := ["esTituloEjecutivoArt347"] }
  , { unidadId := "art-348", categoria := .regla_derrotable, resumen := "Requisitos de procedencia del ejecutivo: obligación clara, pura, determinada, exigible y líquida o liquidable; cláusula de aceleración y liquidación parcial.", funcionesAsociadas := ["obligacionEjecutivaProcedenteArt348"] }
  , { unidadId := "art-349", categoria := .regla_determinista, resumen := "Demanda ejecutiva acompañada de título ejecutivo como requisito insubsanable bajo pena de inadmisión.", funcionesAsociadas := ["demandaEjecutivaAdmisibleArt349"] }
  , { unidadId := "art-350", categoria := .regla_determinista, resumen := "Denegación de plano de la acción ejecutiva cuando el título no presta mérito ejecutivo.", funcionesAsociadas := ["denegacionPlanoEjecutivaArt350"] }
  , { unidadId := "art-351", categoria := .regla_determinista, resumen := "Calificación en 3 días, providencias preventivas con certificados de propiedad, embargo hipotecario y contestación en término de 15 días.", funcionesAsociadas := ["plazosYMedidasEjecutivoArt351"] }
  , { unidadId := "art-352", categoria := .regla_determinista, resumen := "Sentencia inmediata sin recurso si el deudor no cumple ni deduce excepciones permitidas dentro del término.", funcionesAsociadas := ["sentenciaInmediataSinRecursoArt352"] }
  , { unidadId := "art-353", categoria := .regla_determinista, resumen := "Cinco excepciones taxativas admisibles en el procedimiento ejecutivo.", funcionesAsociadas := ["excepcionEjecutivaAdmisibleArt353"] }
  , { unidadId := "art-354", categoria := .regla_determinista, resumen := "Traslado de oposición en 3 días, audiencia única en máximo 20 días, apelación no suspensiva y exclusión de casación.", funcionesAsociadas := ["audienciaYRecursosEjecutivoArt354"] }
  , { unidadId := "art-355", categoria := .no_operativa, resumen := "Norma de remisión supletoria al procedimiento sumario en lo no previsto para el procedimiento ejecutivo.", funcionesAsociadas := [] }
  , { unidadId := "art-356", categoria := .regla_determinista, resumen := "Procedencia del procedimiento monitorio para deudas de dinero líquidas y vencidas de hasta 50 SBU sin título ejecutivo.", funcionesAsociadas := ["procedeMonitorioArt356"] }
  , { unidadId := "art-357", categoria := .regla_determinista, resumen := "Inicio del procedimiento monitorio y exención de patrocinio de abogado si la cuantía no excede de 3 SBU.", funcionesAsociadas := ["requierePatrocinioAbogadoMonitorioArt357"] }
  , { unidadId := "art-358", categoria := .regla_determinista, resumen := "Término de 15 días para pago en monitorio, interrupción de prescripción y cosa juzgada con embargo ante falta de oposición.", funcionesAsociadas := ["mandamientoPagoMonitorioArt358"] }
  , { unidadId := "art-359", categoria := .regla_determinista, resumen := "Audiencia única ante oposición en monitorio, sentencia en audiencia y prohibición de reforma de demanda y reconvención.", funcionesAsociadas := ["tramiteOposicionMonitorioArt359"] }
  , { unidadId := "art-360", categoria := .regla_derrotable, resumen := "Devengo del máximo interés convencional y de mora desde la citación en monitorio salvo compensatorios previos.", funcionesAsociadas := ["devengaInteresMaximoLegalMonitorioArt360"] }
  , { unidadId := "art-361", categoria := .regla_determinista, resumen := "Archivo del monitorio por pago del deudor y aprobación judicial de fórmula de pago en cualquier estado.", funcionesAsociadas := ["conclusionOAcuerdoMonitorioArt361"] }
  , { unidadId := "art-362", categoria := .definicion, resumen := "Definición general de ejecución como conjunto de actos procesales para cumplir un título de ejecución.", funcionesAsociadas := [] }
  , { unidadId := "art-364", categoria := .no_operativa, resumen := "Principio general de circunscripción de la ejecución al contenido del título e igualdad de las partes.", funcionesAsociadas := [] }
  , { unidadId := "art-365", categoria := .regla_determinista, resumen := "Facultad judicial de acceso directo a registros públicos de datos sobre bienes del ejecutado.", funcionesAsociadas := ["accesoRegistrosPublicosEjecucionArt365"] }
  , { unidadId := "art-366", categoria := .regla_derrotable, resumen := "Ejecución de obligación de dar especie o cuerpo cierto en 5 días, fuerza pública, precio de reposición y lanzamiento.", funcionesAsociadas := ["ejecucionEspecieOCuerpoCiertoArt366"] }
  , { unidadId := "art-367", categoria := .regla_determinista, resumen := "Ejecución de dinero, deuda de género determinado a precio de mercado y acumulación de pensiones periódicas subsiguientes.", funcionesAsociadas := ["ejecucionGeneroYPensionesPeriodicasArt367"] }
  , { unidadId := "art-368", categoria := .regla_determinista, resumen := "Ejecución de obligación de hacer por tercero a costa del deudor, indemnización u otorgamiento de instrumento por juzgador.", funcionesAsociadas := ["ejecucionObligacionHacerArt368"] }
  , { unidadId := "art-369", categoria := .regla_determinista, resumen := "Ejecución de obligación de no hacer mediante reposición o destrucción a costa del deudor o indemnización.", funcionesAsociadas := ["ejecucionObligacionNoHacerArt369"] }
  , { unidadId := "art-370", categoria := .regla_determinista, resumen := "Solicitud de ejecución de títulos distintos a sentencia o auto ejecutoriado con identificación del título habilitante.", funcionesAsociadas := ["solicitudEjecucionTituloNoSentenciaArt370"] }
  , { unidadId := "art-370-a", categoria := .regla_determinista, resumen := "Ejecución de acto administrativo presunto con audiencia, declaración jurada de silencio y original con fe de recepción.", funcionesAsociadas := ["solicitudEjecucionActoPresuntoArt370A"] }
  , { unidadId := "art-371", categoria := .regla_determinista, resumen := "Liquidación pericial, término de 5 días para presentar comprobantes de costas y cuantificación directa en fallo laboral.", funcionesAsociadas := ["liquidacionYComprobantesCostasArt371"] }
  , { unidadId := "art-372", categoria := .regla_determinista, resumen := "Mandamiento de ejecución con término de 5 días para pago y notificación en persona o 3 boletas para títulos no sentencia.", funcionesAsociadas := ["mandamientoEjecucionEnTerminoArt372"] }
  , { unidadId := "art-373", categoria := .regla_determinista, resumen := "Oposición al mandamiento en 5 días por 8 causas taxativas posteriores al título, sin efecto suspensivo.", funcionesAsociadas := ["oposicionMandamientoEjecucionArt373"] }
  , { unidadId := "art-374", categoria := .regla_derrotable, resumen := "Fórmula de pago con garantía a plazo, dación en pago y levantamiento de embargo sin oposición de terceristas.", funcionesAsociadas := ["formulaPagoEjecucionArt374"] }
  , { unidadId := "art-375", categoria := .regla_determinista, resumen := "Publicación de mandamiento, embargo, informe pericial de avalúo y audiencia de ejecución en máximo 15 días.", funcionesAsociadas := ["audienciaAvaluoEjecucionEnTerminoArt375"] }
  , { unidadId := "art-376", categoria := .regla_determinista, resumen := "Subsistencia de medidas preventivas anteriores pese al embargo hasta su cancelación o realización del remate.", funcionesAsociadas := ["subsistenciaMedidaPreventivaEmbargoArt376"] }
  , { unidadId := "art-377", categoria := .regla_determinista, resumen := "Orden de prelación legal del embargo (dinero, garantías reales, medidas preventivas y demás bienes).", funcionesAsociadas := ["ordenPrelacionEmbargoArt377"] }
  , { unidadId := "art-378", categoria := .regla_determinista, resumen := "Transferencia a cuenta judicial y pago inmediato al acreedor del dinero aprehendido en embargo.", funcionesAsociadas := ["embargoDineroPagoInmediatoArt378"] }
  , { unidadId := "art-379", categoria := .regla_determinista, resumen := "Embargo de crédito mediante notificación al tercero deudor y oposición en 3 días o en audiencia.", funcionesAsociadas := ["embargoCreditoOposicionEnTerminoArt379"] }
  , { unidadId := "art-380", categoria := .regla_derrotable, resumen := "Embargo de cuota en cosa común (rehúso de depósito dentro del 3er día) y administración por cónyuge mayor de edad.", funcionesAsociadas := ["embargoCuotaYDepositoArt380"] }
  , { unidadId := "art-381", categoria := .regla_determinista, resumen := "Embargo de bienes muebles con inventario, conservación en anticresis judicial e inscripción de muebles registrables.", funcionesAsociadas := ["embargoBienesMueblesArt381"] }
  , { unidadId := "art-382", categoria := .regla_determinista, resumen := "Embargo de vehículos con Policía Nacional, inmovilización sin menoscabo, notificación de tránsito y rastreo satelital.", funcionesAsociadas := ["embargoVehiculoArt382"] }
  , { unidadId := "art-383", categoria := .regla_determinista, resumen := "Embargo de unidad productiva, administración de depositario e impugnación de cuentas en término de 10 días.", funcionesAsociadas := ["impugnacionCuentasUnidadProductivaArt383"] }
  , { unidadId := "art-384", categoria := .regla_derrotable, resumen := "Embargo de inmuebles, verificación registral previa y respeto a arriendo o anticresis anteriores a hipoteca o embargo.", funcionesAsociadas := ["embargoInmuebleYContratosPreviosArt384"] }
  , { unidadId := "art-385", categoria := .regla_determinista, resumen := "Prevalencia del embargo del acreedor hipotecario o de hipoteca anterior sobre embargos previos.", funcionesAsociadas := ["prelacionEmbargoHipotecarioArt385"] }
  , { unidadId := "art-386", categoria := .regla_derrotable, resumen := "Prevalencia de embargo por conflicto colectivo de trabajo salvo embargo previo por alimentos legales.", funcionesAsociadas := ["prelacionEmbargoLaboralColectivoArt386"] }
  , { unidadId := "art-387", categoria := .regla_determinista, resumen := "Facultades de la Policía Nacional para ejecutar el embargo dispuesto por el juzgador.", funcionesAsociadas := ["medidasPolicialesEmbargoArt387"] }
  , { unidadId := "art-388", categoria := .regla_determinista, resumen := "Contenido obligatorio del acta policial de embargo y respaldo documental y digital de bienes.", funcionesAsociadas := ["actaEmbargoValidaArt388"] }
  , { unidadId := "art-389", categoria := .regla_determinista, resumen := "Momento en que el embargo surte efecto respecto a terceros según naturaleza del bien.", funcionesAsociadas := ["efectoEmbargoTercerosArt389"] }
  , { unidadId := "art-390", categoria := .regla_determinista, resumen := "Liberación de bienes embargados hasta antes del cierre del remate consignando el valor del mandamiento.", funcionesAsociadas := ["liberacionBienesAntesCierreRemateArt390"] }
  , { unidadId := "art-391", categoria := .regla_determinista, resumen := "Custodia por depositario judicial y derecho al cobro de gastos debidamente justificados.", funcionesAsociadas := ["cobroGastosDepositarioArt391"] }
  , { unidadId := "art-392", categoria := .regla_determinista, resumen := "Audiencia de ejecución y oferta de tercero adquirente con caución y prohibición de oposición si supera obligación.", funcionesAsociadas := ["audienciaEjecucionYOfertaTerceroArt392"] }
  , { unidadId := "art-393", categoria := .regla_determinista, resumen := "Reprogramación de audiencia de ejecución por una sola vez en máximo 10 días y realización con asistentes.", funcionesAsociadas := ["reprogramacionAudienciaEjecucionArt393"] }
  , { unidadId := "art-394", categoria := .regla_determinista, resumen := "Sustanciación de tercería de dominio con título inscrito y tercería coadyuvante en audiencia de ejecución.", funcionesAsociadas := ["tramiteTerceriaAudienciaEjecucionArt394"] }
  , { unidadId := "art-395", categoria := .regla_determinista, resumen := "Conclusión de la ejecución y archivo si se acredita extinción de la obligación antes del remate.", funcionesAsociadas := ["conclusionEjecucionPorExtincionArt395"] }
  , { unidadId := "art-396", categoria := .regla_determinista, resumen := "Entrega directa al acreedor ejecutante de dinero, especie o cuerpo cierto y bienes genéricos demandados.", funcionesAsociadas := ["entregaDirectaBienesEjecutanteArt396"] }
  , { unidadId := "art-397", categoria := .regla_determinista, resumen := "Venta en mercado bursátil de títulos valores transables mediante casa de valores sorteada.", funcionesAsociadas := ["ventaTitulosValoresBolsaArt397"] }
  , { unidadId := "art-398", categoria := .regla_determinista, resumen := "Remate electrónico en plataforma del Consejo de la Judicatura o por entidad autorizada o martillador por acuerdo.", funcionesAsociadas := ["modalidadRemateBienesArt398"] }
  , { unidadId := "art-399", categoria := .regla_mixta, resumen := "Aviso de remate con mínimo 20 días de anticipación y depósito de postura del 10 % al contado o 15 % a plazo.", funcionesAsociadas := ["avisoYDepositoPosturaRemateArt399"] }
  , { unidadId := "art-400", categoria := .regla_determinista, resumen := "Base mínima de posturas del 100 % en primer y segundo señalamiento y 75 % desde el tercero.", funcionesAsociadas := ["posturaMinimaRemateArt400"] }
  , { unidadId := "art-401", categoria := .regla_derrotable, resumen := "Pago al contado o plazo (máx. 5 años en inmuebles con interés legal; muebles al contado salvo acuerdo).", funcionesAsociadas := ["formaPagoPosturaRemateArt401"] }
  , { unidadId := "art-402", categoria := .regla_determinista, resumen := "Notificación del auto de calificación de posturas en 48 horas y fallo de apelación en 15 días sin recurso ulterior.", funcionesAsociadas := ["calificacionYApelacionPosturasArt402"] }
  , { unidadId := "art-403", categoria := .regla_determinista, resumen := "Adjudicación en la misma audiencia entre mejores posturas consideradas iguales.", funcionesAsociadas := ["adjudicacionAntePosturasIgualesArt403"] }
  , { unidadId := "art-404", categoria := .regla_determinista, resumen := "Postura del acreedor o trabajador con cargo a crédito y consignación del 10 % sobre el exceso del avalúo.", funcionesAsociadas := ["depositoExcesoAcreedorRemateArt404"] }
  , { unidadId := "art-405", categoria := .regla_determinista, resumen := "Retasa o embargo de otros bienes por falta de postores y remate de dividendos a plazo.", funcionesAsociadas := ["alternativasSinPostoresArt405"] }
  , { unidadId := "art-406", categoria := .regla_determinista, resumen := "Dos causales taxativas de nulidad del remate (día distinto o falta de publicidad) sin recurso ulterior.", funcionesAsociadas := ["nulidadRemateArt406"] }
  , { unidadId := "art-407", categoria := .regla_determinista, resumen := "Consignación en 10 días del valor ofrecido al contado y requisitos del auto de adjudicación.", funcionesAsociadas := ["consignacionYAdjudicacionRemateArt407"] }
  , { unidadId := "art-408", categoria := .regla_determinista, resumen := "Notificación al siguiente postor por 10 días ante incumplimiento y condena en costas y quiebra del remate.", funcionesAsociadas := ["incumplimientoPostorYQuiebraArt408"] }
  , { unidadId := "art-409", categoria := .definicion, resumen := "Definición de quiebra del remate como diferencia entre postura preferente incumplida y adjudicación posterior.", funcionesAsociadas := ["quiebraRemateArt409"] }
  , { unidadId := "art-410", categoria := .regla_determinista, resumen := "Protocolización e inscripción registral del auto de adjudicación como título de dominio.", funcionesAsociadas := ["protocolizacionInscripcionAdjudicacionArt410"] }
  , { unidadId := "art-411", categoria := .regla_determinista, resumen := "Tradición material del bien rematado con Policía Nacional, depositario e inventario.", funcionesAsociadas := ["tradicionMaterialBienRematadoArt411"] }
  , { unidadId := "art-412", categoria := .regla_derrotable, resumen := "Pago inmediato al acreedor del producto del remate y entrega del remanente al deudor salvo retención judicial.", funcionesAsociadas := ["distribucionProductoRemateArt412"] }
  , { unidadId := "art-413", categoria := .regla_determinista, resumen := "Apelabilidad exclusiva del auto de calificación de postura y el auto de adjudicación.", funcionesAsociadas := ["providenciaRemateApelableArt413"] }
  , { unidadId := "art-414", categoria := .regla_determinista, resumen := "Procedencia del concurso de acreedores por cesión de bienes o insolvencia y denominación de quiebra en comerciantes.", funcionesAsociadas := ["procedeConcursoAcreedoresArt414"] }
  , { unidadId := "art-416", categoria := .regla_derrotable, resumen := "Presunción de insolvencia por falta de pago/dimisión, bienes litigiosos/insuficientes o embargados sin suficiencia.", funcionesAsociadas := ["sePresumeInsolvenciaArt416"] }
  , { unidadId := "art-417", categoria := .definicion, resumen := "Clasificación de la insolvencia en fortuita, culpable y fraudulenta.", funcionesAsociadas := ["clasificacionInsolvenciaArt417"] }
  , { unidadId := "art-418", categoria := .regla_determinista, resumen := "Competencia del juzgador del domicilio del deudor en concurso y acumulación de ejecuciones.", funcionesAsociadas := ["competenciaConcursalDomicilioArt418"] }
  , { unidadId := "art-419", categoria := .regla_determinista, resumen := "Requisitos de solicitud de concurso preventivo y tiempo de espera máximo de 3 años.", funcionesAsociadas := ["solicitudConcursoPreventivoValidaArt419"] }
  , { unidadId := "art-420", categoria := .regla_determinista, resumen := "Informe de auditor en máx. 10 días, conversión a concurso voluntario si pasivo > 120 % del activo y junta entre 10 y 20 días.", funcionesAsociadas := ["tramiteConcursoPreventivoArt420"] }
  , { unidadId := "art-421", categoria := .regla_determinista, resumen := "Cuatro documentos obligatorios de la solicitud de concurso voluntario del deudor.", funcionesAsociadas := ["solicitudConcursoVoluntarioCompletaArt421"] }
  , { unidadId := "art-422", categoria := .regla_determinista, resumen := "Solicitud de concurso necesario por acreedor ante el juzgador del domicilio del deudor.", funcionesAsociadas := ["solicitudConcursoNecesarioArt422"] }
  , { unidadId := "art-423", categoria := .regla_determinista, resumen := "Contenido obligatorio del auto de apertura del concurso voluntario.", funcionesAsociadas := ["autoAperturaConcursoVoluntarioArt423"] }
  , { unidadId := "art-424", categoria := .regla_determinista, resumen := "Auto de apertura del concurso necesario, declaración de interdicción y apelación en efecto no suspensivo.", funcionesAsociadas := ["autoAperturaConcursoNecesarioArt424"] }
  , { unidadId := "art-425", categoria := .regla_determinista, resumen := "Oposición de acreedores al concurso voluntario en 10 días y resolución apelable no suspensiva sin recurso ulterior.", funcionesAsociadas := ["oposicionAcreedoresConcursoEnTerminoArt425"] }
  , { unidadId := "art-426", categoria := .regla_determinista, resumen := "Oposición del deudor en término de 10 días pagando la deuda.", funcionesAsociadas := ["oposicionDeudorPagandoEnTerminoArt426"] }
  , { unidadId := "art-427", categoria := .regla_mixta, resumen := "Junta de acreedores: aprobación de concordato por mayoría > 50 % de créditos y exigencia de al menos 2 acreedores.", funcionesAsociadas := ["quorumConcordatoJuntaAcreedoresArt427"] }
  , { unidadId := "art-428", categoria := .regla_determinista, resumen := "Oposición a acuerdos de la junta en 10 días, audiencia en 10 días y tres propuestas permitidas.", funcionesAsociadas := ["oposicionAcuerdosJuntaEnTerminoArt428"] }
  , { unidadId := "art-429", categoria := .regla_determinista, resumen := "Avalúo, balance, remate y gradación de créditos ante falta de acuerdo en la junta de acreedores.", funcionesAsociadas := ["procedimientoSinAcuerdoJuntaArt429"] }
  , { unidadId := "art-430", categoria := .regla_derrotable, resumen := "Rehabilitación del deudor por pago total, certificación de acreedores o abandono por más de 10 años sin fraudulencia.", funcionesAsociadas := ["procedeRehabilitacionFallidoArt430"] }
  , { unidadId := "art-431", categoria := .regla_determinista, resumen := "Entrega de bienes y documentos embargados al síndico mediante inventario en audiencia concursal.", funcionesAsociadas := ["entregaBienesASindicoArt431"] }
  , { unidadId := "art-432", categoria := .regla_determinista, resumen := "Interdicción del fallido: 50 % de bienes posteriores a masa común y 50 % para gastos personales; excluido patrimonio familiar.", funcionesAsociadas := ["repartoBienesPosterioresFallidoArt432"] }
  , { unidadId := "art-433", categoria := .regla_determinista, resumen := "Representación de la masa concursal por el síndico para precautelar derechos y recaudar haberes.", funcionesAsociadas := ["facultadesRepresentacionSindicoArt433"] }
  , { unidadId := "art-434", categoria := .regla_determinista, resumen := "Nombramiento de síndico registrado y plazo de 24 horas para aceptar o excusarse.", funcionesAsociadas := ["aceptacionCargoSindicoEnPlazoArt434"] }
  , { unidadId := "art-435", categoria := .regla_determinista, resumen := "Informe del síndico a los 15 días de posesión con inventario referencial y estado graduado de créditos.", funcionesAsociadas := ["informeSindicoEnTerminoArt435"] }
  , { unidadId := "art-436", categoria := .regla_determinista, resumen := "Rendición periódica y final obligatoria de cuentas del síndico.", funcionesAsociadas := ["rendicionCuentasSindicoArt436"] }
  , { unidadId := "art-437", categoria := .regla_determinista, resumen := "Distribución del producto según prelación y remate de bienes no vendidos.", funcionesAsociadas := ["distribucionPrelacionConcursalArt437"] }
  , { unidadId := "art-438", categoria := .regla_determinista, resumen := "Preferencia absoluta de gastos necesarios para subsistencia del deudor y personas a su cargo sin sujeción a prelación.", funcionesAsociadas := ["gastosSubsistenciaPreferentesArt438"] }
  , { unidadId := "art-439", categoria := .regla_derrotable, resumen := "Nulidad de actos en fraude de acreedores y pérdida de derechos de instrucción por omisión documental del deudor.", funcionesAsociadas := ["nulidadYControlDeudorConcursoArt439"] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa, resumen := "Mandato presupuestario al Ministerio de Finanzas para financiar la implementación del sistema procesal.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa, resumen := "Plan de implementación, infraestructura y reglamentación de formatos por el Consejo de la Judicatura.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "Inclusión de litigación oral en carreras de derecho por el Consejo de Educación Superior.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa, resumen := "Norma de remisión de ventas al martillo al artículo 314 del Código Orgánico de la Función Judicial.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Ultraactividad normativa para procesos en trámite y demandas presentadas antes de la vigencia del COGEP.", funcionesAsociadas := ["normativaAplicableProcesoEnTramiteDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Régimen transitorio de procedimientos coactivos y expropiación sujetos al debido proceso constitucional.", funcionesAsociadas := ["regimenTransitorioCoactivaExpropiacionDT2"] }
  , { unidadId := "disposicion-transitoria-primera-2", categoria := .regla_determinista, resumen := "Sustanciación de procesos de recusación en trámite conforme la normativa vigente al inicio.", funcionesAsociadas := ["normativaRecusacionEnTramiteDT1_2"] }
  , { unidadId := "disposicion-transitoria-segunda-2", categoria := .regla_determinista, resumen := "Aplicación inmediata de la ley reformatoria a casaciones pendientes de calificación de admisibilidad.", funcionesAsociadas := ["normativaCasacionSinCalificarDT2_2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Estabilidad de autos de admisión o inadmisión de casación dictados antes de la reforma.", funcionesAsociadas := ["normativaCasacionYaCalificadaDT3"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cogep_b4_ejecutivo_nunca_admite_casacion_art354 :
    ∀ (dNotif dAud : Dias) (caucion : Bool),
      (audienciaYRecursosEjecutivoArt354 dNotif dAud caucion).2.2 = false := by
  intro dNotif dAud caucion
  rfl

theorem thm_cogep_b4_monitorio_excede_50_sbu_improcedente_art356 :
    ∀ (sbu : SBU) (liq sinTit unilat rel : Bool) (p : PruebaMonitoriaArt356),
      sbu.cantidad > 50 →
      procedeMonitorioArt356 sbu liq sinTit unilat rel p = false := by
  intro sbu liq sinTit unilat rel p hsbu
  unfold procedeMonitorioArt356 topeMontoMonitorioSBUArt356
  have h : decide (sbu.cantidad ≤ 50) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  rw [h]
  simp

theorem thm_cogep_b4_postura_remate_plazo_mueble_sin_acuerdo_invalida_art401 :
    ∀ (p : Anios) (intLeg : Bool),
      formaPagoPosturaRemateArt401 .mueble .plazo p intLeg false = false := by
  intro p intLeg
  rfl

theorem thm_cogep_b4_trabajador_remate_exento_deposito_exceso_art404 :
    ∀ (avaluo credito : CentavosUSD),
      depositoExcesoAcreedorRemateArt404 true avaluo credito = ⟨0⟩ := by
  intro avaluo credito
  rfl

theorem thm_cogep_b4_rehabilitacion_fraudulenta_sin_pago_imposible_art430 :
    ∀ (anios : Anios),
      procedeRehabilitacionFallidoArt430 false false anios true = false := by
  intro anios
  rfl

theorem thm_cogep_b4_reparto_interdiccion_conserva_total_y_protege_patrimonio_familiar_art432 :
    ∀ (esPatFam : Bool) (bienes : CentavosUSD),
      (repartoBienesPosterioresFallidoArt432 esPatFam bienes).1.valor +
      (repartoBienesPosterioresFallidoArt432 esPatFam bienes).2.valor = bienes.valor ∧
      (repartoBienesPosterioresFallidoArt432 true bienes).1 = ⟨0⟩ := by
  intro esPatFam bienes
  constructor
  · cases esPatFam with
    | true => simp [repartoBienesPosterioresFallidoArt432]
    | false =>
      simp only [repartoBienesPosterioresFallidoArt432, aplicarPuntosBase,
        porcentajeMasaComunFallidoBpsArt432, Bool.false_eq_true, ↓reduceIte]
      have h : (bienes.valor * 5000) / 10000 ≤ bienes.valor := by
        rw [Nat.div_le_iff_le_mul_add_pred (by omega)]
        omega
      omega
  · rfl

theorem thm_cogep_b4_nulidad_remate_nunca_recurrible_art406 :
    ∀ (c : CausalNulidadRemateArt406),
      (nulidadRemateArt406 c).2 = false := by
  intro c
  cases c <;> rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    eximirInventarioSolemneArt344 true true 2 = false ∧
    eximirInventarioSolemneArt344 true true 3 = true ∧
    eximirInventarioSolemneArt344 true true 4 = true ∧
    aprobacionInventarioEnAudienciaArt345 true false false = (true, true) ∧
    viaObjecionInventarioArt346 false = .sumario ∧
    viaObjecionInventarioArt346 true = .ordinarioSeparado ∧
    apruebaParcialYAbrirFuerzaPublicaArt346 true true = (true, true) ∧
    esTituloEjecutivoArt347 .pagareALaOrden true = true ∧
    obligacionEjecutivaProcedenteArt348 true true true true true true true true false false = true ∧
    demandaEjecutivaAdmisibleArt349 true true = true ∧
    denegacionPlanoEjecutivaArt350 false = true ∧
    plazosYMedidasEjecutivoArt351 ⟨2⟩ ⟨14⟩ true false false = (true, true, true) ∧
    plazosYMedidasEjecutivoArt351 ⟨3⟩ ⟨15⟩ true false false = (true, true, true) ∧
    plazosYMedidasEjecutivoArt351 ⟨4⟩ ⟨15⟩ true false false = (false, true, true) ∧
    plazosYMedidasEjecutivoArt351 ⟨3⟩ ⟨16⟩ true false false = (true, false, true) ∧
    sentenciaInmediataSinRecursoArt352 true true false = (true, false) ∧
    excepcionEjecutivaAdmisibleArt353 .tituloNoEjecutivo false = true ∧
    excepcionEjecutivaAdmisibleArt353 .otraNoPrevista true = false ∧
    audienciaYRecursosEjecutivoArt354 ⟨2⟩ ⟨19⟩ true = (true, true, false) ∧
    audienciaYRecursosEjecutivoArt354 ⟨3⟩ ⟨20⟩ true = (true, true, false) ∧
    audienciaYRecursosEjecutivoArt354 ⟨4⟩ ⟨20⟩ true = (false, true, false) ∧
    audienciaYRecursosEjecutivoArt354 ⟨3⟩ ⟨21⟩ true = (false, true, false) := by
  decide

example :
    procedeMonitorioArt356 ⟨49⟩ true true false false .documentoFirmadoOSenalDeudor = true ∧
    procedeMonitorioArt356 ⟨50⟩ true true false false .documentoFirmadoOSenalDeudor = true ∧
    procedeMonitorioArt356 ⟨51⟩ true true false false .documentoFirmadoOSenalDeudor = false ∧
    requierePatrocinioAbogadoMonitorioArt357 ⟨2⟩ true = (true, false) ∧
    requierePatrocinioAbogadoMonitorioArt357 ⟨3⟩ true = (true, false) ∧
    requierePatrocinioAbogadoMonitorioArt357 ⟨4⟩ true = (true, true) ∧
    mandamientoPagoMonitorioArt358 true true false ⟨14⟩ = (true, true) ∧
    mandamientoPagoMonitorioArt358 true true false ⟨15⟩ = (true, true) ∧
    mandamientoPagoMonitorioArt358 true true false ⟨16⟩ = (false, false) ∧
    tramiteOposicionMonitorioArt359 true false false = (true, true) ∧
    devengaInteresMaximoLegalMonitorioArt360 true false = true ∧
    conclusionOAcuerdoMonitorioArt361 true false = (true, false) ∧
    accesoRegistrosPublicosEjecucionArt365 true true = true ∧
    ejecucionEspecieOCuerpoCiertoArt366 ⟨4⟩ false false = (true, false) ∧
    ejecucionEspecieOCuerpoCiertoArt366 ⟨5⟩ false false = (true, false) ∧
    ejecucionEspecieOCuerpoCiertoArt366 ⟨6⟩ false false = (false, false) ∧
    ejecucionGeneroYPensionesPeriodicasArt367 true false false = true ∧
    ejecucionObligacionHacerArt368 true true false = (true, false) ∧
    ejecucionObligacionNoHacerArt369 true true = (true, false) ∧
    solicitudEjecucionTituloNoSentenciaArt370 true true = true ∧
    solicitudEjecucionActoPresuntoArt370A true true = true ∧
    liquidacionYComprobantesCostasArt371 ⟨4⟩ false = (true, false) ∧
    liquidacionYComprobantesCostasArt371 ⟨5⟩ false = (true, false) ∧
    liquidacionYComprobantesCostasArt371 ⟨6⟩ false = (false, false) := by
  decide

example :
    mandamientoEjecucionEnTerminoArt372 false false 2 ⟨5⟩ false = (false, true, false) ∧
    mandamientoEjecucionEnTerminoArt372 false false 3 ⟨4⟩ false = (true, true, false) ∧
    mandamientoEjecucionEnTerminoArt372 false false 3 ⟨5⟩ false = (true, true, false) ∧
    mandamientoEjecucionEnTerminoArt372 false false 4 ⟨6⟩ false = (true, false, false) ∧
    oposicionMandamientoEjecucionArt373 .pagoODacionEnPago ⟨4⟩ true true false = (true, false) ∧
    oposicionMandamientoEjecucionArt373 .pagoODacionEnPago ⟨5⟩ true true false = (true, false) ∧
    oposicionMandamientoEjecucionArt373 .pagoODacionEnPago ⟨6⟩ true true false = (false, false) ∧
    formulaPagoEjecucionArt374 true true false false = (true, true) ∧
    audienciaAvaluoEjecucionEnTerminoArt375 ⟨14⟩ true = true ∧
    audienciaAvaluoEjecucionEnTerminoArt375 ⟨15⟩ true = true ∧
    audienciaAvaluoEjecucionEnTerminoArt375 ⟨16⟩ true = false ∧
    subsistenciaMedidaPreventivaEmbargoArt376 true false = true ∧
    ordenPrelacionEmbargoArt377 .dineroDeudor = 1 ∧
    ordenPrelacionEmbargoArt377 .bienGravadoGarantiaReal = 2 ∧
    ordenPrelacionEmbargoArt377 .bienConProvidenciaPreventiva = 3 ∧
    ordenPrelacionEmbargoArt377 .otroBienConPruebaPropiedad = 4 ∧
    embargoDineroPagoInmediatoArt378 true true = true ∧
    embargoCreditoOposicionEnTerminoArt379 true false ⟨2⟩ = true ∧
    embargoCreditoOposicionEnTerminoArt379 true false ⟨3⟩ = true ∧
    embargoCreditoOposicionEnTerminoArt379 true false ⟨4⟩ = false ∧
    embargoCuotaYDepositoArt380 true true false ⟨2⟩ = (true, true) ∧
    embargoCuotaYDepositoArt380 true true false ⟨3⟩ = (true, true) ∧
    embargoCuotaYDepositoArt380 true true false ⟨4⟩ = (false, true) ∧
    embargoBienesMueblesArt381 true false true true = (true, false) ∧
    embargoVehiculoArt382 true true true = true ∧
    impugnacionCuentasUnidadProductivaArt383 ⟨9⟩ true = (true, true) ∧
    impugnacionCuentasUnidadProductivaArt383 ⟨10⟩ true = (true, true) ∧
    impugnacionCuentasUnidadProductivaArt383 ⟨11⟩ true = (false, true) := by
  decide

example :
    embargoInmuebleYContratosPreviosArt384 true true false = (true, true) ∧
    prelacionEmbargoHipotecarioArt385 true false false = true ∧
    prelacionEmbargoLaboralColectivoArt386 true false false = (true, true) ∧
    medidasPolicialesEmbargoArt387 true true = true ∧
    actaEmbargoValidaArt388 true true true true = true ∧
    efectoEmbargoTercerosArt389 .inmueble true false = true ∧
    efectoEmbargoTercerosArt389 .muebleNoInscribible false true = true ∧
    liberacionBienesAntesCierreRemateArt390 true true = true ∧
    cobroGastosDepositarioArt391 true = true ∧
    audienciaEjecucionYOfertaTerceroArt392 ⟨1001⟩ ⟨1000⟩ true false = true ∧
    reprogramacionAudienciaEjecucionArt393 0 ⟨9⟩ true false false = (true, true) ∧
    reprogramacionAudienciaEjecucionArt393 1 ⟨10⟩ true false false = (true, true) ∧
    reprogramacionAudienciaEjecucionArt393 2 ⟨10⟩ true false false = (false, true) ∧
    reprogramacionAudienciaEjecucionArt393 1 ⟨11⟩ true false false = (false, true) ∧
    tramiteTerceriaAudienciaEjecucionArt394 true true false = (true, false) ∧
    conclusionEjecucionPorExtincionArt395 true true = true ∧
    entregaDirectaBienesEjecutanteArt396 true = true ∧
    ventaTitulosValoresBolsaArt397 true true = true ∧
    modalidadRemateBienesArt398 .plataformaConsejoJudicatura false = true ∧
    modalidadRemateBienesArt398 .martilloPublicoPorAcuerdo true = true ∧
    avisoYDepositoPosturaRemateArt399 ⟨19⟩ false true false ⟨10000⟩ = (false, ⟨1000⟩) ∧
    avisoYDepositoPosturaRemateArt399 ⟨20⟩ false true false ⟨10000⟩ = (true, ⟨1000⟩) ∧
    avisoYDepositoPosturaRemateArt399 ⟨21⟩ false true true ⟨10000⟩ = (true, ⟨1500⟩) := by
  decide

example :
    posturaMinimaRemateArt400 1 ⟨10000⟩ ⟨9999⟩ = false ∧
    posturaMinimaRemateArt400 2 ⟨10000⟩ ⟨9999⟩ = false ∧
    posturaMinimaRemateArt400 2 ⟨10000⟩ ⟨10000⟩ = true ∧
    posturaMinimaRemateArt400 3 ⟨10000⟩ ⟨7499⟩ = false ∧
    posturaMinimaRemateArt400 3 ⟨10000⟩ ⟨7500⟩ = true ∧
    posturaMinimaRemateArt400 4 ⟨10000⟩ ⟨7500⟩ = true ∧
    formaPagoPosturaRemateArt401 .inmueble .plazo ⟨4⟩ true false = true ∧
    formaPagoPosturaRemateArt401 .inmueble .plazo ⟨5⟩ true false = true ∧
    formaPagoPosturaRemateArt401 .inmueble .plazo ⟨6⟩ true false = false ∧
    calificacionYApelacionPosturasArt402 ⟨47⟩ ⟨14⟩ = true ∧
    calificacionYApelacionPosturasArt402 ⟨48⟩ ⟨15⟩ = true ∧
    calificacionYApelacionPosturasArt402 ⟨49⟩ ⟨15⟩ = false ∧
    calificacionYApelacionPosturasArt402 ⟨48⟩ ⟨16⟩ = false ∧
    adjudicacionAntePosturasIgualesArt403 true true = true ∧
    depositoExcesoAcreedorRemateArt404 false ⟨20000⟩ ⟨10000⟩ = ⟨1000⟩ ∧
    alternativasSinPostoresArt405 true true = true ∧
    nulidadRemateArt406 .diaDistintoAlSenalado = (true, false) ∧
    consignacionYAdjudicacionRemateArt407 ⟨9⟩ true true = true ∧
    consignacionYAdjudicacionRemateArt407 ⟨10⟩ true true = true ∧
    consignacionYAdjudicacionRemateArt407 ⟨11⟩ true true = false ∧
    incumplimientoPostorYQuiebraArt408 false ⟨9⟩ = (true, true) ∧
    incumplimientoPostorYQuiebraArt408 false ⟨10⟩ = (true, true) ∧
    incumplimientoPostorYQuiebraArt408 false ⟨11⟩ = (false, true) ∧
    quiebraRemateArt409 ⟨15000⟩ ⟨12000⟩ = ⟨3000⟩ ∧
    protocolizacionInscripcionAdjudicacionArt410 true true = true ∧
    tradicionMaterialBienRematadoArt411 true true = true ∧
    distribucionProductoRemateArt412 false ⟨12000⟩ ⟨10000⟩ = (⟨10000⟩, ⟨2000⟩) ∧
    providenciaRemateApelableArt413 .autoAdjudicacion = true ∧
    providenciaRemateApelableArt413 .otraProvidencia = false := by
  decide

example :
    procedeConcursoAcreedoresArt414 true true = (true, true) ∧
    sePresumeInsolvenciaArt416 true false false false = true ∧
    clasificacionInsolvenciaArt417 .fortuita = true ∧
    clasificacionInsolvenciaArt417 .fraudulenta = false ∧
    competenciaConcursalDomicilioArt418 true true = true ∧
    solicitudConcursoPreventivoValidaArt419 true true true ⟨2⟩ = true ∧
    solicitudConcursoPreventivoValidaArt419 true true true ⟨3⟩ = true ∧
    solicitudConcursoPreventivoValidaArt419 true true true ⟨4⟩ = false ∧
    tramiteConcursoPreventivoArt420 ⟨9⟩ ⟨9⟩ ⟨10000⟩ ⟨12000⟩ false = (true, false, false) ∧
    tramiteConcursoPreventivoArt420 ⟨10⟩ ⟨10⟩ ⟨10000⟩ ⟨12000⟩ false = (true, false, true) ∧
    tramiteConcursoPreventivoArt420 ⟨11⟩ ⟨20⟩ ⟨10000⟩ ⟨12000⟩ false = (false, false, true) ∧
    tramiteConcursoPreventivoArt420 ⟨10⟩ ⟨21⟩ ⟨10000⟩ ⟨12000⟩ false = (true, false, false) ∧
    tramiteConcursoPreventivoArt420 ⟨10⟩ ⟨15⟩ ⟨10000⟩ ⟨12001⟩ false = (true, true, false) ∧
    solicitudConcursoVoluntarioCompletaArt421 true true true true = true ∧
    solicitudConcursoNecesarioArt422 true true = true ∧
    autoAperturaConcursoVoluntarioArt423 true true true true = true ∧
    autoAperturaConcursoNecesarioArt424 true true = (true, true) ∧
    oposicionAcreedoresConcursoEnTerminoArt425 ⟨9⟩ true = (true, false) ∧
    oposicionAcreedoresConcursoEnTerminoArt425 ⟨10⟩ true = (true, false) ∧
    oposicionAcreedoresConcursoEnTerminoArt425 ⟨11⟩ true = (false, false) ∧
    oposicionDeudorPagandoEnTerminoArt426 ⟨9⟩ true = true ∧
    oposicionDeudorPagandoEnTerminoArt426 ⟨10⟩ true = true ∧
    oposicionDeudorPagandoEnTerminoArt426 ⟨11⟩ true = false := by
  decide

example :
    quorumConcordatoJuntaAcreedoresArt427 ⟨5000⟩ ⟨10000⟩ 2 false = false ∧
    quorumConcordatoJuntaAcreedoresArt427 ⟨5001⟩ ⟨10000⟩ 2 false = true ∧
    quorumConcordatoJuntaAcreedoresArt427 ⟨6000⟩ ⟨10000⟩ 1 true = false ∧
    quorumConcordatoJuntaAcreedoresArt427 ⟨6000⟩ ⟨10000⟩ 2 true = true ∧
    quorumConcordatoJuntaAcreedoresArt427 ⟨6000⟩ ⟨10000⟩ 3 true = true ∧
    oposicionAcuerdosJuntaEnTerminoArt428 true ⟨9⟩ ⟨9⟩ .esperaConCapitalizacion = true ∧
    oposicionAcuerdosJuntaEnTerminoArt428 true ⟨10⟩ ⟨10⟩ .esperaConCapitalizacion = true ∧
    oposicionAcuerdosJuntaEnTerminoArt428 true ⟨11⟩ ⟨10⟩ .esperaConCapitalizacion = false ∧
    oposicionAcuerdosJuntaEnTerminoArt428 true ⟨10⟩ ⟨11⟩ .esperaConCapitalizacion = false ∧
    procedimientoSinAcuerdoJuntaArt429 false = true ∧
    procedeRehabilitacionFallidoArt430 false false ⟨9⟩ false = false ∧
    procedeRehabilitacionFallidoArt430 false false ⟨10⟩ false = false ∧
    procedeRehabilitacionFallidoArt430 false false ⟨11⟩ false = true ∧
    entregaBienesASindicoArt431 true true = true ∧
    repartoBienesPosterioresFallidoArt432 false ⟨10000⟩ = (⟨5000⟩, ⟨5000⟩) ∧
    facultadesRepresentacionSindicoArt433 true false = true ∧
    aceptacionCargoSindicoEnPlazoArt434 true true ⟨23⟩ = true ∧
    aceptacionCargoSindicoEnPlazoArt434 true true ⟨24⟩ = true ∧
    aceptacionCargoSindicoEnPlazoArt434 true true ⟨25⟩ = false ∧
    informeSindicoEnTerminoArt435 ⟨14⟩ true = true ∧
    informeSindicoEnTerminoArt435 ⟨15⟩ true = true ∧
    informeSindicoEnTerminoArt435 ⟨16⟩ true = false ∧
    rendicionCuentasSindicoArt436 true true = true ∧
    distribucionPrelacionConcursalArt437 true true = (true, false) ∧
    gastosSubsistenciaPreferentesArt438 true = true ∧
    nulidadYControlDeudorConcursoArt439 true true = (true, true) ∧
    normativaAplicableProcesoEnTramiteDT1 true = true ∧
    regimenTransitorioCoactivaExpropiacionDT2 true true = true ∧
    normativaRecusacionEnTramiteDT1_2 true = true ∧
    normativaCasacionSinCalificarDT2_2 true = true ∧
    normativaCasacionYaCalificadaDT3 true = true := by
  decide

end LeyesEc.Fase7B.NivelA.COGEP.Bloque04
