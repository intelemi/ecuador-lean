import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque04

Formalización granular integral de las 105 unidades del Bloque04 del
**Código de Comercio** (`codigo-de-comercio`, Arts. 323–427):
- Libro V, Título I (Cap. I, Sec. II–V): derechos ante incumplimiento del vendedor (72 horas, 7 días),
  obligaciones del comprador (pago, recepción, 72 horas), transmisión del riesgo, incumplimiento previsible,
  daños, intereses, fuerza mayor, efectos de resolución y conservación de mercaderías (Arts. 323–355)
- Libro V, Título I (Cap. II–III) y Título II: venta con reserva de dominio (registro, 10 días aviso domicilio,
  tope indemnización 1/3, recuperación 15 días, prescripción 3 años), venta comercial de inmuebles
  y permuta mercantil (Arts. 356–374)
- Libro V, Título III: transferencia de empresa y establecimiento de comercio (balance general, no competencia
  2 años, cese solidaridad 1 año, oposición 2 meses, subrogación 1/6 meses, arrendamiento y usufructo) (Arts. 375–396)
- Libro V, Título IV–V: contrato de suministro, arrendamiento de locales comerciales (5 días aviso de fallas)
  y leasing o arrendamiento mercantil (opción de compra ≥ 20 %) (Arts. 397–427).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-comercio"
def codigoPadre : String := "CodigoComercio"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  ["art-323", "art-324", "art-325", "art-326", "art-327", "art-328", "art-329", "art-330", "art-331", "art-332", "art-333", "art-334", "art-335", "art-336", "art-337", "art-338", "art-339", "art-340", "art-341", "art-342", "art-343", "art-344", "art-345", "art-346", "art-347", "art-348", "art-349", "art-350", "art-351", "art-352", "art-353", "art-354", "art-355", "art-356", "art-357", "art-358", "art-359", "art-360", "art-361", "art-362", "art-363", "art-364", "art-365", "art-366", "art-367", "art-368", "art-369", "art-370", "art-371", "art-372", "art-373", "art-374", "art-375", "art-376", "art-377", "art-378", "art-379", "art-380", "art-381", "art-382", "art-383", "art-384", "art-385", "art-386", "art-387", "art-388", "art-389", "art-390", "art-391", "art-392", "art-393", "art-394", "art-395", "art-396", "art-397", "art-398", "art-399", "art-400", "art-401", "art-402", "art-403", "art-404", "art-405", "art-406", "art-407", "art-408", "art-409", "art-410", "art-411", "art-412", "art-413", "art-414", "art-415", "art-416", "art-417", "art-418", "art-419", "art-420", "art-421", "art-422", "art-423", "art-424", "art-425", "art-426", "art-427"]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 330 CCom: lugar de pago del precio a falta de estipulación. -/
inductive LugarPagoCompradorArt330 where
  | lugarDeterminado
  | establecimientoVendedor
  | lugarEntregaContraMercaderiaODocs
  deriving DecidableEq, Repr, BEq

/-- Art. 392 CCom: asignación de gastos ordinarios y extraordinarios en arriendo/usufructo de empresa. -/
inductive ResponsableGastoEmpresaArt392 where
  | arrendatarioOUsufr
  | arrendadorONudoProp
  deriving DecidableEq, Repr, BEq

/-- Art. 397 CCom: modalidades de ejecución del contrato de suministro. -/
inductive ModalidadSuministroArt397 where
  | periodico
  | continuado
  deriving DecidableEq, Repr, BEq

/-- Art. 413 CCom: categorías de inmuebles para determinar destino comercial o habitacional. -/
inductive TipoInmuebleArrendadoArt413 where
  | vivienda
  | viviendaTaller
  | viviendaNegocio
  | localCentroComercial
  | bodegaOGalpon
  | estacionamiento
  | quioscoOStand
  | otroLocalComercial
  deriving DecidableEq, Repr, BEq

/-- Art. 422 CCom: contenido mínimo obligatorio del contrato de arrendamiento comercial. -/
structure ContenidoMinimoArriendoArt422 where
  especificacionesFisicas : Bool
  destinoInstalaciones : Bool
  duracionArrendamiento : Bool
  canonArrendamiento : Bool
  obligacionesArrendador : Bool
  obligacionesArrendatario : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 427 CCom: opciones alternativas del arrendatario al finalizar el plazo inicial forzoso de leasing. -/
inductive OpcionFinPlazoForzosoLeasingArt427 where
  | compraValorResidual
  | prorrogaRentaInferior
  | parteInferiorValorResidualVentaTercero
  | bienSustitutivo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 324 CCom: petición de plazo adicional del vendedor (no mayor al original); silencio del
    comprador por más de `72` horas implica rechazo; antes de ese vencimiento el comprador no puede accionar. -/
def horasRespuestaPeticionPlazoArt324 : Horas := ⟨72⟩

def peticionPlazoAdicionalRechazadaArt324
    (plazoPedidoSuperaOriginal respondioComprador : Bool) (horasSinRespuesta : Horas) : Bool :=
  plazoPedidoSuperaOriginal ||
  (!respondioComprador && decide (horasSinRespuesta.valor > horasRespuestaPeticionPlazoArt324.valor))

def compradorPuedeAccionarDuranteEsperaArt324
    (horasTranscurridas : Horas) (acuerdoAmpliacionVigente respondioComprador : Bool) : Bool :=
  respondioComprador ||
  (!acuerdoAmpliacionVigente && decide (horasTranscurridas.valor > horasRespuestaPeticionPlazoArt324.valor))

/-- Art. 325 CCom: caducidad del derecho del comprador a terminar tras la entrega: `72` horas en
    entrega tardía o `7` días máximo en cualquier otro incumplimiento desde su conocimiento. -/
def plazoTerminacionEntregaTardiaHorasArt325 : Horas := ⟨72⟩
def plazoTerminacionOtroIncumplimientoDiasArt325 : Dias := ⟨7⟩

def conservaDerechoTerminarArt325
    (esEntregaTardia : Bool) (horasDesdeConocimiento : Horas) (diasDesdeConocimiento : Dias) : Bool :=
  if esEntregaTardia then
    decide (horasDesdeConocimiento.valor ≤ plazoTerminacionEntregaTardiaHorasArt325.valor)
  else
    decide (diasDesdeConocimiento.valor ≤ plazoTerminacionOtroIncumplimientoDiasArt325.valor)

/-- Art. 326 CCom: facultad de rehusar entrega anticipada o excedente; si acepta todo o parte
    del excedente, debe pagarlo al precio del contrato. -/
def puedeRehusarEntregaAnticipadaOExcedenteArt326 (esAnticipada tieneExcedente : Bool) : Bool :=
  esAnticipada || tieneExcedente

def debePagarExcedenteArt326 (aceptoTotalOParcialExcedente : Bool) : Bool :=
  aceptoTotalOParcialExcedente

/-- Art. 327 CCom: obligación principal del comprador de pagar el precio y recibir las mercaderías. -/
def compradorCumpleObligacionPrincipalArt327 (pagoPrecio recibioMercaderias : Bool) : Bool :=
  pagoPrecio && recibioMercaderias

/-- Art. 328 CCom: determinación implícita al precio ordinariamente cobrado en el tráfico mercantil
    cuando el contrato válido no señaló precio ni medio para determinarlo. -/
def aplicaPrecioOrdinarioMercadoArt328
    (contratoValido precioSenalado tieneMedioDeterminacion indicacionEnContrario : Bool) : Bool :=
  contratoValido && !precioSenalado && !tieneMedioDeterminacion && !indicacionEnContrario

/-- Art. 329 CCom: en caso de duda sobre precio fijado por peso, rige el peso neto al entregar. -/
def usaPesoNetoAlMomentoEntregaArt329 (precioPorPeso existeDuda : Bool) : Bool :=
  precioPorPeso && existeDuda

/-- Art. 330 CCom: lugar de pago del comprador (determinado, establecimiento del vendedor o entrega). -/
def lugarPagoCompradorArt330
    (tieneLugarDeterminado pagoContraEntrega : Bool) : LugarPagoCompradorArt330 :=
  if tieneLugarDeterminado then .lugarDeterminado
  else if pagoContraEntrega then .lugarEntregaContraMercaderiaODocs
  else .establecimientoVendedor

/-- Art. 331 CCom: vendedor asume gastos adicionales de pago por cambio de establecimiento posterior. -/
def vendedorAsumeGastosPagoArt331 (cambioEstablecimientoPosteriorAlContrato : Bool) : Bool :=
  cambioEstablecimientoPosteriorAlContrato

/-- Art. 332 CCom: exigibilidad del pago al ponerse mercaderías/documentos a disposición, sujeta a
    posibilidad previa de examen salvo estipulación o modalidad incompatible. -/
def compradorObligadoPagarArt332
    (mercaderiaODocsDisponibles tuvoPosibilidadExaminar pactoOModalidadIncompatibleExamen : Bool) : Bool :=
  mercaderiaODocsDisponibles && (tuvoPosibilidadExaminar || pactoOModalidadIncompatibleExamen)

/-- Art. 333 CCom: pago en fecha fijada o determinable sin necesidad de requerimiento del vendedor. -/
def moraAutomaticaSinRequerimientoArt333 (fechaPagoVencida : Bool) : Bool :=
  fechaPagoVencida

/-- Art. 335 CCom: obligación del comprador de realizar todos los actos razonables para posibilitar entrega. -/
def compradorCumpleActosRecepcionArt335 (realizoActosNecesariosParaEntrega : Bool) : Bool :=
  realizoActosNecesariosParaEntrega

/-- Art. 336 CCom: recepción de las mercaderías obliga a pagar el precio y cumplir demás deberes. -/
def obligadoPagarPorRecepcionArt336 (recibioMercaderias : Bool) : Bool :=
  recibioMercaderias

/-- Art. 337 CCom: durante el plazo suplementario fijado al comprador, el vendedor no puede accionar
    salvo notificación negativa del comprador, conservando indemnización por demora. -/
def vendedorPuedeAccionarDurantePlazoSuplementarioArt337 (notificoCompradorNoCumplira : Bool) : Bool :=
  notificoCompradorNoCumplira

def conservaDanosPorDemoraArt337 (_fijoPlazoSuplementario : Bool) : Bool := true

/-- Art. 338 CCom: pérdida del derecho del vendedor a declarar terminado el contrato si el comprador
    pagó el precio: en cumplimiento tardío antes de conocerlo, o en otro caso tras `72` horas. -/
def plazoTerminacionVendedorHorasArt338 : Horas := ⟨72⟩

def vendedorConservaTerminacionArt338
    (precioPagado esCumplimientoTardio conocioCumplimientoAntes acuerdoAmpliacion : Bool)
    (horasDesdeHito : Horas) : Bool :=
  if !precioPagado then true
  else if esCumplimientoTardio then !conocioCumplimientoAntes
  else acuerdoAmpliacion || decide (horasDesdeHito.valor ≤ plazoTerminacionVendedorHorasArt338.valor)

/-- Art. 339 CCom: especificación vinculante por el vendedor si el comprador omite especificar
    y no la modifica dentro del plazo tras recibir detalles. -/
def especificacionVendedorVinculanteArt339
    (compradorOmitioEspecificar vendedorInformoDetalles compradorNoModificoEnPlazo : Bool) : Bool :=
  compradorOmitioEspecificar && vendedorInformoDetalles && compradorNoModificoEnPlazo

/-- Art. 340 CCom: transmisión del riesgo al perfeccionarse el contrato; liberación del pago solo por
    acto/omisión, fraude/culpa del vendedor o vicio interno y oculto. -/
def compradorLiberaPagoPorPerdidaArt340
    (actoOmisionVendedor fraudeOCulpaVendedor vicioInternoOculto : Bool) : Bool :=
  actoOmisionVendedor || fraudeOCulpaVendedor || vicioInternoOculto

/-- Art. 341 CCom: transmisión del riesgo en compraventa con transporte e identificación clara. -/
def riesgoTransmitidoEnTransporteArt341
    (entregadaAPorteador lugarDeterminadoPactado entregadaEnLugarDeterminado mercaderiaIdentificada : Bool) :
    Bool :=
  mercaderiaIdentificada &&
  (if lugarDeterminadoPactado then entregadaEnLugarDeterminado else entregadaAPorteador)

/-- Art. 342 CCom: riesgo en mercaderías vendidas en tránsito, salvo ocultación dolosa/culposa de pérdida. -/
def riesgoEnTransitoPasaACompradorArt342
    (vendedorOcultoPerdidaConocidaODebidaConocer : Bool) : Bool :=
  !vendedorOcultoPerdidaConocidaODebidaConocer

/-- Art. 343 CCom: transmisión del riesgo al hacerse cargo, rehusar recepción o puesta a disposición
    conocida en lugar distinto, siempre que esté identificada. -/
def riesgoTransmitidoOtrosCasosArt343
    (seHizoCargo rehusoRecepcionDisponible lugarDistintoConocido mercaderiaIdentificada : Bool) : Bool :=
  mercaderiaIdentificada && (seHizoCargo || rehusoRecepcionDisponible || lugarDistintoConocido)

/-- Art. 344 CCom: el incumplimiento del vendedor deja subsistentes todas las acciones del comprador
    pese a las reglas de transmisión del riesgo. -/
def conservaAccionesCompradorPeseARiesgoArt344 (vendedorIncumplioContrato : Bool) : Bool :=
  vendedorIncumplioContrato

/-- Art. 345 CCom: facultad de diferir cumplimiento o detener en tránsito ante menoscabo grave o
    inejecución preparatoria, comunicando de inmediato y cumpliendo si se otorgan seguridades. -/
def puedeDiferirODetenerEntregaArt345
    (menoscaboGraveOSolvencia inejecucionPreparatoria dioSeguridadesSuficientes comunicoInmediatamente : Bool) :
    Bool :=
  (menoscaboGraveOSolvencia || inejecucionPreparatoria) && comunicoInmediatamente && !dioSeguridadesSuficientes

/-- Art. 346 CCom: en entregas sucesivas, incumplimiento de una entrega permite liberar y terminar esa entrega. -/
def puedeTerminarEntregaIncumplidaArt346 (esEntregasSucesivas incumplioEntrega : Bool) : Bool :=
  esEntregasSucesivas && incumplioEntrega

/-- Art. 347 CCom: indemnización de daños y perjuicios incluye daño emergente más lucro cesante. -/
def indemnizacionTotalArt347 (danoEmergente lucroCesante : CentavosUSD) : CentavosUSD :=
  ⟨danoEmergente.valor + lucroCesante.valor⟩

/-- Art. 348 CCom: mora en el pago de precio o suma adeudada genera derecho a percibir intereses legales. -/
def generaInteresesMoratoriosArt348 (impagoDeSumaAdeudada : Bool) : Bool :=
  impagoDeSumaAdeudada

/-- Art. 349 CCom: exoneración por caso fortuito o fuerza mayor; si ejecutó tercero, exige doble exoneración. -/
def exoneradoPorFuerzaMayorArt349
    (pruebaCasoFortuitoOFuerzaMayor ejecutadoPorTercero terceroTambienExonerado : Bool) : Bool :=
  pruebaCasoFortuitoOFuerzaMayor && (!ejecutadoPorTercero || terceroTambienExonerado)

/-- Art. 350 CCom: prohibición de reclamar incumplimiento causado por acción u omisión del reclamante. -/
def puedeReclamarIncumplimientoArt350 (causadoPorAccionUOmisionReclamante : Bool) : Bool :=
  !causadoPorAccionUOmisionReclamante

/-- Art. 351 CCom: supervivencia de cláusulas de solución de controversias y simultaneidad en restituciones. -/
def clausulaControversiasSobreviveArt351 (_contratoResueltoOTerminado : Bool) : Bool := true

def restitucionDebeSerSimultaneaArt351 (ambasPartesDebenRestituir : Bool) : Bool :=
  ambasPartesDebenRestituir

/-- Art. 352 CCom: obligación del comprador de abonar intereses equivalentes al precio desde entrega. -/
def compradorDebeInteresesPorRestitucionArt352
    (debeRestituirMercaderias imposibleEnEstadoIdenticoConResolucionOSustitucion : Bool) : Bool :=
  debeRestituirMercaderias || imposibleEnEstadoIdenticoConResolucionOSustitucion

/-- Art. 353 CCom: derecho de retención del vendedor por gastos de conservación hasta obtener reembolso. -/
def vendedorTieneDerechoRetencionGastosArt353
    (enPosesionODisposicion demoraRecepcionOImpagoSimultaneo reembolsoRealizado : Bool) : Bool :=
  enPosesionODisposicion && demoraRecepcionOImpagoSimultaneo && !reembolsoRealizado

/-- Art. 354 CCom: deber del comprador que rechaza en destino de tomar posesión sin pago ni gastos excesivos. -/
def compradorDebeTomarPosesionYConservarArt354
    (rechazaMercaderia vendedorPresenteEnDestino sinPagoNiGastosExcesivos : Bool) : Bool :=
  rechazaMercaderia && !vendedorPresenteEnDestino && sinPagoNiGastosExcesivos

/-- Art. 355 CCom: depósito de mercaderías en almacenes de tercero a expensas de la contraparte previo aviso. -/
def depositoEnAlmacenTerceroValidoArt355 (obligadoConservar comunicoAOtraParte : Bool) : Bool :=
  obligadoConservar && comunicoAOtraParte

/-- Art. 356 CCom: venta con reserva de dominio sobre muebles a plazos singularizados; adquisición
    del dominio con el pago total y asunción del riesgo desde recepción física. -/
def ventaReservaDominioAdmisibleArt356
    (esCosaMueble esAPlazos singularizadaIdentificable : Bool) : Bool :=
  esCosaMueble && esAPlazos && singularizadaIdentificable

def compradorAdquirioDominioReservaArt356 (pagoTotalidadPrecio : Bool) : Bool :=
  pagoTotalidadPrecio

def riesgoEnCompradorReservaArt356 (recibioFisicamente : Bool) : Bool :=
  recibioFisicamente

/-- Art. 357 CCom: contrato de reserva de dominio y cesiones por escrito, suscritos e inscritos
    en el Registro Mercantil de la jurisdicción de entrega física. -/
def contratoReservaDominioFormalizadoArt357
    (porEscrito suscritoPorPartes inscritoRegistroMercantilEntrega : Bool) : Bool :=
  porEscrito && suscritoPorPartes && inscritoRegistroMercantilEntrega

/-- Art. 358 CCom: comprador debe notificar cambio de domicilio dentro de los `10` días posteriores. -/
def plazoAvisoCambioDomicilioDiasArt358 : Dias := ⟨10⟩

def avisoCambioDomicilioEnPlazoArt358 (diasDesdeCambio : Dias) : Bool :=
  decide (diasDesdeCambio.valor ≤ plazoAvisoCambioDomicilioDiasArt358.valor)

/-- Art. 359 CCom: prohibición de enajenar, prender, arrendar o sacar del país el bien con reserva
    de dominio sin pago total o autorización expresa escrita del vendedor. -/
def disposicionPorCompradorValidaArt359
    (pagoTotalidad autorizacionEscritaVendedor : Bool) : Bool :=
  pagoTotalidad || autorizacionEscritaVendedor

/-- Art. 360 CCom: retención pactada de cuotas a título de indemnización no puede exceder de la
    `1/3` parte del precio (devolviendo exceso); recuperación posible dentro de `15` días del vencimiento. -/
def denominadorTopeIndemnizacionArt360 : Nat := 3
def plazoRecuperacionReservaDiasArt360 : Dias := ⟨15⟩

def retencionIndemnizacionValidaArt360 (precioContrato cuotasPagadas : CentavosUSD) : Bool :=
  decide (cuotasPagadas.valor * denominadorTopeIndemnizacionArt360 ≤ precioContrato.valor)

def excesoADevolverReservaArt360 (precioContrato cuotasPagadas : CentavosUSD) : CentavosUSD :=
  let tope := precioContrato.valor / denominadorTopeIndemnizacionArt360
  if cuotasPagadas.valor > tope then ⟨cuotasPagadas.valor - tope⟩ else ⟨0⟩

def compradorPuedeRecuperarBienArt360
    (diasDesdeVencimiento : Dias) (sePusoAlDiaConInteresesYCostos dioGarantiaSuficiente : Bool) : Bool :=
  decide (diasDesdeVencimiento.valor ≤ plazoRecuperacionReservaDiasArt360.valor) &&
  (sePusoAlDiaConInteresesYCostos || dioGarantiaSuficiente)

/-- Art. 361 CCom: aplicación del producto del remate a cuotas vencidas y gastos, y saldo para comprador. -/
def saldoRemateParaCompradorArt361
    (productoRemate cuotasVencidas gastosRemate : CentavosUSD) : CentavosUSD :=
  let deudaTotal := cuotasVencidas.valor + gastosRemate.valor
  if productoRemate.valor > deudaTotal then ⟨productoRemate.valor - deudaTotal⟩ else ⟨0⟩

/-- Art. 362 CCom: accesiones y aumento de valor de la cosa recuperada benefician al vendedor. -/
def accesionesYAumentoParaVendedorArt362 (recuperadaPorIncumplimiento : Bool) : Bool :=
  recuperadaPorIncumplimiento

/-- Art. 363 CCom: subrogación de acreedores en quiebra/concurso pagando cuotas vencidas y gastos. -/
def acreedoresConservanBienEnQuiebraArt363 (pagaronCuotasVencidasYGastos : Bool) : Bool :=
  pagaronCuotasVencidasYGastos

/-- Art. 364 CCom: oposición a embargo o secuestro exhibiendo contrato registrado y certificado vigente. -/
def oposicionEmbargoReservaProcedeArt364
    (contratoRegistrado certificadoNoCancelado : Bool) : Bool :=
  contratoRegistrado && certificadoNoCancelado

/-- Art. 365 CCom: aprehensión judicial del bien con contrato conforme y certificado del Registrador. -/
def procedeAprehensionReservaArt365
    (contratoCumpleRequisitos certificadoRegistrador : Bool) : Bool :=
  contratoCumpleRequisitos && certificadoRegistrador

/-- Art. 366 CCom: cobro directo por el vendedor de indemnizaciones de seguro como acreedor prendario. -/
def vendedorCobraIndemnizacionSeguroArt366
    (bienAseguradoPorComprador hayIndemnizacionSeguro : Bool) : Bool :=
  bienAseguradoPorComprador && hayIndemnizacionSeguro

/-- Art. 367 CCom: requisitos formales, notificación judicial/notarial y registro de cesión del crédito. -/
def cesionCreditoReservaEficazArt367
    (constanciaEnContrato fechaNombreYFirma notificacionJudicialONotarial inscritaEnRegistro : Bool) :
    Bool :=
  constanciaEnContrato && fechaNombreYFirma && notificacionJudicialONotarial && inscritaEnRegistro

/-- Art. 368 CCom: prescripción en `3` años desde el vencimiento del pago, interrumpible por demanda. -/
def aniosPrescripcionReservaDominioArt368 : Anios := ⟨3⟩

def accionReservaPrescritaArt368 (aniosDesdeVencimiento : Anios) (interrumpidaPorDemanda : Bool) : Bool :=
  !interrumpidaPorDemanda && decide (aniosDesdeVencimiento.valor ≥ aniosPrescripcionReservaDominioArt368.valor)

/-- Art. 369 CCom: sustanciación en procedimiento sumario salvo procedimiento expreso distinto. -/
def sustanciacionProcedimientoSumarioArt369 (procedimientoEspecialEstablecido : Bool) : Bool :=
  !procedimientoEspecialEstablecido

/-- Art. 370 CCom: venta comercial de bienes raíces, escritura pública e inscripción en Registro de la Propiedad. -/
def esVentaComercialInmuebleArt370
    (porCorredorOSociedadObjetoInmobiliario giroHabitual : Bool) : Bool :=
  porCorredorOSociedadObjetoInmobiliario && giroHabitual

def ventaInmuebleFormalizadaArt370 (escrituraPublica inscritaRegistroPropiedad : Bool) : Bool :=
  escrituraPublica && inscritaRegistroPropiedad

/-- Art. 371 CCom: cumplimiento de las cinco obligaciones legales del vendedor de inmuebles comerciales. -/
def vendedorInmuebleCumpleArt371
    (entregoInmueble informoGravamenes entregoTitulos transfirioConforme calidadMaterialesOK : Bool) :
    Bool :=
  entregoInmueble && informoGravamenes && entregoTitulos && transfirioConforme && calidadMaterialesOK

/-- Art. 372 CCom: obtención y puesta a disposición de todos los permisos del proyecto inmobiliario. -/
def constructorCumplePermisosArt372
    (obtuvoTodosPermisos disponiblesParaCompradores : Bool) : Bool :=
  obtuvoTodosPermisos && disponiblesParaCompradores

/-- Art. 373 CCom: aplicabilidad de lesión enorme civil añadiendo intereses, costas y gastos. -/
def procedeLesionEnormeConInteresesYCostasArt373 (existeLesionEnormeCC : Bool) : Bool :=
  existeLesionEnormeCC

/-- Art. 374 CCom: permuta mercantil regida supletoriamente por las normas de compraventa comercial. -/
def permutaSigueNormasCompraventaArt374 (esPermutaMercantil compatibleConNaturaleza : Bool) : Bool :=
  esPermutaMercantil && compatibleConNaturaleza

/-- Art. 375 CCom: transferencia en bloque de empresa mediante balance general firmado por enajenante
    y contador público autorizado. -/
def transferenciaEmpresaValidaArt375
    (referenciaBalanceGeneral firmaEnajenante firmaContadorAutorizado : Bool) : Bool :=
  referenciaBalanceGeneral && firmaEnajenante && firmaContadorAutorizado

/-- Art. 376 CCom: libre acuerdo de precio, términos y condiciones en transmisión de empresa entre vivos. -/
def precioTransferenciaLibreAcuerdoArt376 (acuerdoEntrePartes : Bool) : Bool :=
  acuerdoEntrePartes

/-- Art. 377 CCom: exigencia de escritura pública para la enajenación de la empresa. -/
def enajenacionEmpresaFormalArt377 (constaEnEscrituraPublica : Bool) : Bool :=
  constaEnEscrituraPublica

/-- Art. 378 CCom: detalle expreso en escritura de activos cuya transferencia requiera inscripción registral. -/
def detalleRegistralObligatorioArt378
    (contieneActivosRegistrables detalladosEnEscritura : Bool) : Bool :=
  !contieneActivosRegistrables || detalladosEnEscritura

/-- Art. 379 CCom: exclusión pactada de elementos mientras no comprometa la existencia de la empresa. -/
def exclusionElementosEmpresaPermitidaArt379 (comprometeExistenciaEmpresa : Bool) : Bool :=
  !comprometeExistenciaEmpresa

/-- Art. 380 CCom: entrega de documentación contable y listas de clientes, proveedores y colaboradores. -/
def entregaDocumentacionEmpresaCumplidaArt380
    (entregoContabilidad entregoListas esEstablecimiento indicoClientesSeparables : Bool) : Bool :=
  entregoContabilidad && entregoListas && (!esEstablecimiento || indicoClientesSeparables)

/-- Art. 381 CCom: responsabilidad por discrepancias con el balance salvo conocimiento del adquirente. -/
def transferenteResponsableBalanceArt381
    (discrepanciaConBalance adquirenteConociaONoPudoIgnorar : Bool) : Bool :=
  discrepanciaConBalance && !adquirenteConociaONoPudoIgnorar

/-- Art. 382 CCom: obligación legal supletoria de no competencia de `2` años tras transferir la empresa. -/
def aniosNoCompetenciaSupletoriaArt382 : Anios := ⟨2⟩

def enPeriodoNoCompetenciaLegalArt382
    (pactoEnContrario esSoloEstablecimiento : Bool) (aniosDesdeTransferencia : Anios) : Bool :=
  !pactoEnContrario && !esSoloEstablecimiento &&
  decide (aniosDesdeTransferencia.valor ≤ aniosNoCompetenciaSupletoriaArt382.valor)

/-- Art. 383 CCom: cese de solidaridad del transferente transcurrido `1` año desde inscripción con
    avisos a acreedores, publicaciones y ausencia de oposición. -/
def anioCeseSolidaridadTransferenteArt383 : Anios := ⟨1⟩

def responsabilidadTransferenteCesaArt383
    (aniosDesdeInscripcion : Anios) (avisoAcreedores avisoDiarioCapitalYLocal huboOposicion : Bool) :
    Bool :=
  decide (aniosDesdeInscripcion.valor ≥ anioCeseSolidaridadTransferenteArt383.valor) &&
  avisoAcreedores && avisoDiarioCapitalYLocal && !huboOposicion

/-- Art. 384 CCom: acreedores oponentes dentro de `2` meses del registro pueden exigir garantías o
    hacer exigibles obligaciones a plazo. -/
def mesesOposicionAcreedoresArt384 : Meses := ⟨2⟩

def acreedorOponenteExigeVencimientoAnticipadoArt384
    (mesesDesdeRegistro : Meses) (garantiaPrestadaOportunamente : Bool) : Bool :=
  decide (mesesDesdeRegistro.valor ≤ mesesOposicionAcreedoresArt384.valor) && !garantiaPrestadaOportunamente

/-- Art. 385 CCom: contraparte puede dejar sin efecto contrato subrogado comunicando en `1` mes de
    la noticia, manteniendo relación `6` meses salvo término anterior o acuerdo; excluido en concurso. -/
def mesAvisoTerminacionContratoSubrogadoArt385 : Meses := ⟨1⟩
def mesesMantenimientoContratoSubrogadoArt385 : Meses := ⟨6⟩

def contrapartePuedeTerminarSubrogacionArt385
    (enConcursoAcreedores : Bool) (mesesDesdeNoticia : Meses) : Bool :=
  !enConcursoAcreedores &&
  decide (mesesDesdeNoticia.valor ≤ mesAvisoTerminacionContratoSubrogadoArt385.valor)

def liberacionEfectivaSubrogacionArt385
    (mesesMantenidosDesdeAviso : Meses) (plazoOriginalTerminoAntes acuerdoPartes : Bool) : Bool :=
  plazoOriginalTerminoAntes || acuerdoPartes ||
  decide (mesesMantenidosDesdeAviso.valor ≥ mesesMantenimientoContratoSubrogadoArt385.valor)

/-- Art. 386 CCom: solidaridad del adquirente por obligaciones no registradas solo si actuó a sabiendas. -/
def adquirenteRespondeObligacionOcultaArt386
    (constaEnLibrosODocumento adquirenteActuoASabiendas : Bool) : Bool :=
  constaEnLibrosODocumento || adquirenteActuoASabiendas

/-- Art. 387 CCom: transferente responde por legitimidad del crédito cedido, no por solvencia salvo pacto. -/
def transferenteRespondeCreditoArt387
    (creditoIlegitimo deudorInsolvente pactoGarantiaSolvencia : Bool) : Bool :=
  creditoIlegitimo || (deudorInsolvente && pactoGarantiaSolvencia)

/-- Art. 388 CCom: transferencia de responsabilidad de gestión en arrendamiento o usufructo al hacerse cargo. -/
def gestionTransferidaAArrendatarioArt388 (seHizoCargo : Bool) : Bool :=
  seHizoCargo

/-- Art. 389 CCom: explotación prudente sin cambiar destino y prohibición de subarriendo sin consentimiento. -/
def explotacionEmpresaConformeArt389
    (mantieneDestino conservaEficiencia gestionProfesional : Bool) : Bool :=
  mantieneDestino && conservaEficiencia && gestionProfesional

def subarriendoEmpresaValidoArt389 (consentimientoArrendador : Bool) : Bool :=
  consentimientoArrendador

/-- Art. 390 CCom: prohibición al arrendatario/usufructuario de enajenar activos fijos salvo facultad conferida. -/
def enajenacionActivoFijoPermitidaArt390 (facultadConferidaPorConcedente : Bool) : Bool :=
  facultadConferidaPorConcedente

/-- Art. 391 CCom: resolución o rescate por deterioro grave si no hay declaración de concurso de acreedores. -/
def puedeResolverPorDeterioroGraveArt391
    (deterioroGraveExplotacion declaradoEnConcursoAcreedores : Bool) : Bool :=
  deterioroGraveExplotacion && !declaradoEnConcursoAcreedores

/-- Art. 392 CCom: distribución de gastos ordinarios y extraordinarios entre arrendatario y propietario. -/
def responsableGastoEmpresaArt392
    (esExtraordinarioNecesario danoImputableAArrendatario : Bool) : ResponsableGastoEmpresaArt392 :=
  if esExtraordinarioNecesario && !danoImputableAArrendatario then .arrendadorONudoProp
  else .arrendatarioOUsufr

/-- Art. 393 CCom: prohibición bilateral de competencia durante el arrendamiento o usufructo empresarial. -/
def competenciaDuranteArriendoPermitidaArt393
    (esArrendatario consentimientoPropietario : Bool) : Bool :=
  esArrendatario && consentimientoPropietario

/-- Art. 394 CCom: restitución de empresa en funcionamiento y participación proporcional en utilidades. -/
def correspondeUtilidadProporcionalArt394
    (pactoEnContrario restituyoEnFuncionamiento : Bool) : Bool :=
  !pactoEnContrario && restituyoEnFuncionamiento

/-- Art. 395 CCom: presunción de enajenación en bloque del establecimiento y límite por beneficio de inventario. -/
def enajenacionTotalPresumeEnBloqueArt395 (esEnajenacionTotalEstablecimiento : Bool) : Bool :=
  esEnajenacionTotalEstablecimiento

def herederoRespondeUltraViresArt395 (aceptoConBeneficioInventario : Bool) : Bool :=
  !aceptoConBeneficioInventario

/-- Art. 396 CCom: enajenación de establecimiento de comercio debe constar en escritura pública. -/
def enajenacionEstablecimientoFormalArt396 (constaEnEscrituraPublica : Bool) : Bool :=
  constaEnEscrituraPublica

/-- Art. 397 CCom: definición del contrato de suministro de prestaciones periódicas o continuadas. -/
def esContratoSuministroArt397
    (prestacionIndependiente tieneContraprestacion : Bool) (_m : ModalidadSuministroArt397) : Bool :=
  prestacionIndependiente && tieneContraprestacion

/-- Art. 398 CCom: aclaración de controversias sobre cantidad o calidad por actos de ejecución previos. -/
def criterioAclaracionSuministroArt398
    (acuerdoExpresoClaro existeControversia actosPreviosEjecucion : Bool) : Bool :=
  acuerdoExpresoClaro || (existeControversia && actosPreviosEjecucion)

/-- Art. 399 CCom: determinación del precio en bienes no individualizados (precio medio + despacho/transporte). -/
def precioSuministroNoDeterminadoArt399
    (precioMedioLugarReceptor costosDespachoTransporte : CentavosUSD) : CentavosUSD :=
  ⟨precioMedioLugarReceptor.valor + costosDespachoTransporte.valor⟩

/-- Art. 400 CCom: presunción de igual precio para bienes de la misma especie salvo variación sustancial. -/
def presumeIgualPrecioMismaEspecieArt400
    (mismaEspecie variacionSustancialMercado : Bool) : Bool :=
  mismaEspecie && !variacionSustancialMercado

/-- Art. 401 CCom: suministro diario se reputa continuo y se paga conforme la costumbre a falta de pacto. -/
def suministroEsContinuoArt401 (esContinuo esDiario : Bool) : Bool :=
  esContinuo || esDiario

def pagoSigueCostumbreArt401 (tieneAcuerdoPago : Bool) : Bool :=
  !tieneAcuerdoPago

/-- Art. 402 CCom: precio por prestación y presunción de precio medio en caso de discrepancia. -/
def usaPrecioMedioPorDiscrepanciaArt402
    (esPeriodico precioIndividualizado existeDiscrepancia : Bool) : Bool :=
  esPeriodico && !precioIndividualizado && existeDiscrepancia

/-- Art. 403 CCom: prohibición de variar unilateralmente el plazo fijado para cada prestación. -/
def variacionUnilateralPlazoSuministroValidaArt403 (acuerdoAmbasPartes : Bool) : Bool :=
  acuerdoAmbasPartes

/-- Art. 404 CCom: suministro estacional o de cosecha dentro de su época o varias épocas del ejercicio. -/
def cumplimientoEstacionalValidoArt404
    (soloUnaEpoca dentroEpocaCosecha satisfechaPrestacion : Bool) : Bool :=
  if soloUnaEpoca then dentroEpocaCosecha else satisfechaPrestacion

/-- Art. 405 CCom: resolución del suministro deja vigentes actos previos permitiendo reclamar lo pendiente. -/
def actosPreviosSuministroVigentesTrasResolucionArt405 (_contratoResuelto : Bool) : Bool := true

/-- Art. 408 CCom: definición de relación arrendaticia comercial entre titular/gestor y arrendatario comercial. -/
def esRelacionArrendaticiaComercialArt408
    (arrendadorTitularOGestor destinoActividadesComerciales : Bool) : Bool :=
  arrendadorTitularOGestor && destinoActividadesComerciales

/-- Art. 409 CCom: prohibición de que el arrendamiento de locales adopte forma de concesión mercantil. -/
def modalidadArrendamientoLocalValidaArt409 (adoptaFormaConcesionMercantil : Bool) : Bool :=
  !adoptaFormaConcesionMercantil

/-- Art. 410 CCom: fijación convencional del precio y forma de pago en arrendamiento comercial. -/
def fijacionPrecioArriendoValidaArt410 (acordadoPorPartes : Bool) : Bool :=
  acordadoPorPartes

/-- Art. 411 CCom: obligación del arrendatario de pagar el canon en la cuantía y oportunidad pactadas. -/
def pagoCanonConformeArt411 (cantidadCorrecta enOportunidadFijada : Bool) : Bool :=
  cantidadCorrecta && enOportunidadFijada

/-- Art. 412 CCom: libertad contractual de las partes para establecer términos y condiciones del arriendo. -/
def clausulaArriendoValidaArt412 (acordadaLibrementePorPartes : Bool) : Bool :=
  acordadaLibrementePorPartes

/-- Art. 413 CCom: distinción entre inmuebles comerciales y vivienda, vivienda-taller o vivienda-negocio. -/
def esInmuebleUsoComercialArt413
    (t : TipoInmuebleArrendadoArt413) (destinadoActividadComercial : Bool) : Bool :=
  match t with
  | .vivienda => false
  | .viviendaTaller => false
  | .viviendaNegocio => false
  | _ => destinadoActividadComercial

/-- Art. 414 CCom: obligación del arrendador de entregar el local en buen estado de mantenimiento. -/
def entregaLocalEnBuenEstadoArt414 (buenEstadoMantenimientoYConservacion : Bool) : Bool :=
  buenEstadoMantenimientoYConservacion

/-- Art. 415 CCom: exclusión de responsabilidad del arrendatario por desgaste normal, caso fortuito o fuerza mayor. -/
def arrendatarioRespondeDanoAlRestituirArt415
    (esDesgasteNormal esCasoFortuitoOFuerzaMayor : Bool) : Bool :=
  !esDesgasteNormal && !esCasoFortuitoOFuerzaMayor

/-- Art. 416 CCom: reparaciones mayores a cargo del arrendador salvo daño imputable; aviso de falla
    por el arrendatario dentro de `5` días desde la detección. -/
def plazoNotificacionFallaLocalDiasArt416 : Dias := ⟨5⟩

def arrendadorAsumeReparacionMayorArt416
    (esReparacionMayor danoImputableAArrendatario : Bool) : Bool :=
  esReparacionMayor && !danoImputableAArrendatario

def notificacionFallaEnPlazoArt416 (diasDesdeDeteccion : Dias) : Bool :=
  decide (diasDesdeDeteccion.valor ≤ plazoNotificacionFallaLocalDiasArt416.valor)

/-- Art. 417 CCom: compensación de mejoras autorizadas salvo pacto; las no autorizadas quedan para el local. -/
def mejoraDebeCompensarseArt417 (autorizadaPorArrendador pactoEnContrario : Bool) : Bool :=
  autorizadaPorArrendador && !pactoEnContrario

/-- Art. 418 CCom: imputabilidad al arrendatario por instalaciones requiere pacto, detalle exacto o culpa/dolo. -/
def imputableAArrendatarioInstalacionesArt418
    (pactoEnContrario adjuntoDetalleExacto culpaODoloArrendatario : Bool) : Bool :=
  culpaODoloArrendatario || (pactoEnContrario && adjuntoDetalleExacto)

/-- Art. 419 CCom: titularidad de bienes muebles dentro del local corresponde a quien la demuestre. -/
def titularidadMueblesLocalArt419 (demostroTitularidad : Bool) : Bool :=
  demostroTitularidad

/-- Art. 420 CCom: prohibición de imponer compra de muebles del local sin manifestación voluntaria. -/
def imposicionCompraMueblesValidaArt420 (manifestacionVoluntariaArrendatario : Bool) : Bool :=
  manifestacionVoluntariaArrendatario

/-- Art. 421 CCom: prohibición de cambiar uso sin autorización y prohibición de exclusividad de marcas
    o proveedores salvo pacto expreso limitado a mantenimiento, reparación, cuidado u ornato. -/
def cambioUsoORubroPermitidoArt421 (autorizadoEnContrato : Bool) : Bool :=
  autorizadoEnContrato

def clausulaExclusividadProveedoresValidaArt421 (esMantenimientoUOrnato pactoExpreso : Bool) : Bool :=
  esMantenimientoUOrnato && pactoExpreso

/-- Art. 422 CCom: verificación de contenido mínimo esencial del contrato de arrendamiento comercial. -/
def contratoArriendoCompletoArt422 (c : ContenidoMinimoArriendoArt422) : Bool :=
  c.especificacionesFisicas && c.destinoInstalaciones && c.duracionArrendamiento &&
  c.canonArrendamiento && c.obligacionesArrendador && c.obligacionesArrendatario

/-- Art. 423 CCom: arrendador no responde por permisos de actividad comercial salvo acuerdo expreso. -/
def arrendadorResponsablePermisosArt423 (acuerdoExpresoEnContrato : Bool) : Bool :=
  acuerdoExpresoEnContrato

/-- Art. 424 CCom: prohibición de ceder el local arrendado sin permiso expreso del arrendador. -/
def cesionLocalPermitidaArt424 (permisoExpresoArrendador : Bool) : Bool :=
  permisoExpresoArrendador

/-- Art. 425 CCom: obligatoriedad de forma escrita para el contrato de arrendamiento de local comercial. -/
def formaArriendoLocalValidaArt425 (otorgadoPorEscrito : Bool) : Bool :=
  otorgadoPorEscrito

/-- Art. 426 CCom: presunción de mala fe del arrendador cuando encubre vivienda bajo local comercial. -/
def presumeMalaFeArrendadorEncubiertoArt426
    (esEnRealidadViviendaOViviendaTallerONegocio pruebaDistorsionPorArrendatario : Bool) : Bool :=
  esEnRealidadViviendaOViviendaTallerONegocio && !pruebaDistorsionPorArrendatario

/-- Art. 427 CCom: requisitos del leasing o arrendamiento mercantil, incluida opción de compra
    no inferior al `20 %` (`2000` bps) del total de rentas devengadas. -/
def porcentajeMinimoOpcionCompraBpsArt427 : PuntosBase := ⟨2000⟩

def opcionCompraLeasingValidaArt427
    (totalRentasDevengadas precioOpcionCompra : CentavosUSD) : Bool :=
  totalRentasDevengadas.valor > 0 &&
  decide (precioOpcionCompra.valor * 10000 ≥ totalRentasDevengadas.valor * porcentajeMinimoOpcionCompraBpsArt427.valor)

def contratoLeasingValidoArt427
    (escritoEInscrito plazoInicialForzoso sumaRentasYOpcionMayorAdquisicion
     arrendadorEsPropietario : Bool) (_opcion : OpcionFinPlazoForzosoLeasingArt427) : Bool :=
  escritoEInscrito && plazoInicialForzoso &&
  sumaRentasYOpcionMayorAdquisicion && arrendadorEsPropietario

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque04 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-323", categoria := .estandar_abierto { unidadId := "art-323", conceptoIndeterminado := "Plazo razonable suplementario para cumplimiento del vendedor", motivoAbstencion := "La duración razonable del plazo suplementario depende de la naturaleza de las mercaderías y circunstancias del contrato.", autoridadInterprete := "Juez competente o tribunal arbitral en materia mercantil" }, resumen := "Estándar abierto sobre fijación de plazo razonable suplementario al vendedor.", funcionesAsociadas := [] }
  , { unidadId := "art-324", categoria := .regla_determinista, resumen := "Petición de plazo adicional y rechazo tácito si comprador no responde en 72 horas.", funcionesAsociadas := ["horasRespuestaPeticionPlazoArt324", "peticionPlazoAdicionalRechazadaArt324", "compradorPuedeAccionarDuranteEsperaArt324"] }
  , { unidadId := "art-325", categoria := .regla_determinista, resumen := "Caducidad del derecho a terminar tras entrega: 72 horas en mora y 7 días en otros casos.", funcionesAsociadas := ["plazoTerminacionEntregaTardiaHorasArt325", "plazoTerminacionOtroIncumplimientoDiasArt325", "conservaDerechoTerminarArt325"] }
  , { unidadId := "art-326", categoria := .regla_determinista, resumen := "Rechazo o aceptación de entrega anticipada o cantidad excedente con obligación de pago.", funcionesAsociadas := ["puedeRehusarEntregaAnticipadaOExcedenteArt326", "debePagarExcedenteArt326"] }
  , { unidadId := "art-327", categoria := .regla_determinista, resumen := "Obligación principal del comprador de pagar el precio y recibir las mercaderías.", funcionesAsociadas := ["compradorCumpleObligacionPrincipalArt327"] }
  , { unidadId := "art-328", categoria := .regla_derrotable, resumen := "Determinación implícita al precio ordinariamente cobrado en el tráfico mercantil.", funcionesAsociadas := ["aplicaPrecioOrdinarioMercadoArt328"] }
  , { unidadId := "art-329", categoria := .regla_determinista, resumen := "Regla del peso neto al momento de entrega cuando el precio se fija por peso.", funcionesAsociadas := ["usaPesoNetoAlMomentoEntregaArt329"] }
  , { unidadId := "art-330", categoria := .regla_determinista, resumen := "Lugar de pago del precio en establecimiento del vendedor o contra entrega.", funcionesAsociadas := ["LugarPagoCompradorArt330", "lugarPagoCompradorArt330"] }
  , { unidadId := "art-331", categoria := .regla_determinista, resumen := "Asunción por el vendedor de gastos de pago por cambio de establecimiento.", funcionesAsociadas := ["vendedorAsumeGastosPagoArt331"] }
  , { unidadId := "art-332", categoria := .regla_derrotable, resumen := "Pago contra disponibilidad sujeto a examen previo salvo pacto o modalidad incompatible.", funcionesAsociadas := ["compradorObligadoPagarArt332"] }
  , { unidadId := "art-333", categoria := .regla_determinista, resumen := "Exigibilidad del precio en fecha fijada sin necesidad de requerimiento previo.", funcionesAsociadas := ["moraAutomaticaSinRequerimientoArt333"] }
  , { unidadId := "art-334", categoria := .no_operativa, resumen := "Cláusula remisoria introductoria de derechos del vendedor en recepción de mercadería.", funcionesAsociadas := [] }
  , { unidadId := "art-335", categoria := .regla_determinista, resumen := "Deber del comprador de ejecutar los actos razonables necesarios para posibilitar la entrega.", funcionesAsociadas := ["compradorCumpleActosRecepcionArt335"] }
  , { unidadId := "art-336", categoria := .regla_determinista, resumen := "Obligación de pago del precio y cumplimiento contractual derivada de la recepción.", funcionesAsociadas := ["obligadoPagarPorRecepcionArt336"] }
  , { unidadId := "art-337", categoria := .regla_derrotable, resumen := "Plazo suplementario fijado por vendedor y suspensión de acciones conservando daños por demora.", funcionesAsociadas := ["vendedorPuedeAccionarDurantePlazoSuplementarioArt337", "conservaDanosPorDemoraArt337"] }
  , { unidadId := "art-338", categoria := .regla_derrotable, resumen := "Caducidad de terminación por vendedor tras pago del precio (antes de conocer o 72 horas).", funcionesAsociadas := ["plazoTerminacionVendedorHorasArt338", "vendedorConservaTerminacionArt338"] }
  , { unidadId := "art-339", categoria := .regla_determinista, resumen := "Especificación supletoria por el vendedor con fuerza vinculante ante omisión del comprador.", funcionesAsociadas := ["especificacionVendedorVinculanteArt339"] }
  , { unidadId := "art-340", categoria := .regla_derrotable, resumen := "Transmisión del riesgo al comprador al perfeccionarse el contrato y causales de liberación.", funcionesAsociadas := ["compradorLiberaPagoPorPerdidaArt340"] }
  , { unidadId := "art-341", categoria := .regla_determinista, resumen := "Transmisión del riesgo al primer porteador o en lugar determinado con identificación.", funcionesAsociadas := ["riesgoTransmitidoEnTransporteArt341"] }
  , { unidadId := "art-342", categoria := .regla_derrotable, resumen := "Transmisión del riesgo en mercaderías en tránsito salvo ocultamiento del vendedor.", funcionesAsociadas := ["riesgoEnTransitoPasaACompradorArt342"] }
  , { unidadId := "art-343", categoria := .regla_determinista, resumen := "Transmisión del riesgo al hacerse cargo, rehusar o conocer puesta a disposición.", funcionesAsociadas := ["riesgoTransmitidoOtrosCasosArt343"] }
  , { unidadId := "art-344", categoria := .regla_determinista, resumen := "Subsistencia de acciones del comprador por incumplimiento pese a transmisión del riesgo.", funcionesAsociadas := ["conservaAccionesCompradorPeseARiesgoArt344"] }
  , { unidadId := "art-345", categoria := .regla_derrotable, resumen := "Diferimiento o detención en tránsito ante incumplimiento previsible y seguridades.", funcionesAsociadas := ["puedeDiferirODetenerEntregaArt345"] }
  , { unidadId := "art-346", categoria := .regla_determinista, resumen := "Terminación parcial respecto de la entrega incumplida en contratos de entregas sucesivas.", funcionesAsociadas := ["puedeTerminarEntregaIncumplidaArt346"] }
  , { unidadId := "art-347", categoria := .regla_determinista, resumen := "Alcance de indemnización de daños y perjuicios (daño emergente y lucro cesante).", funcionesAsociadas := ["indemnizacionTotalArt347"] }
  , { unidadId := "art-348", categoria := .regla_determinista, resumen := "Derecho a percibir intereses moratorios a tasa estatal sobre sumas adeudadas impagas.", funcionesAsociadas := ["generaInteresesMoratoriosArt348"] }
  , { unidadId := "art-349", categoria := .regla_derrotable, resumen := "Exoneración por caso fortuito o fuerza mayor y regla de tercero encargado.", funcionesAsociadas := ["exoneradoPorFuerzaMayorArt349"] }
  , { unidadId := "art-350", categoria := .regla_determinista, resumen := "Prohibición de reclamar incumplimiento causado por acción u omisión propia.", funcionesAsociadas := ["puedeReclamarIncumplimientoArt350"] }
  , { unidadId := "art-351", categoria := .regla_determinista, resumen := "Supervivencia de cláusulas de solución de controversias y restitución simultánea.", funcionesAsociadas := ["clausulaControversiasSobreviveArt351", "restitucionDebeSerSimultaneaArt351"] }
  , { unidadId := "art-352", categoria := .regla_determinista, resumen := "Obligación recíproca de intereses en restituciones derivadas de resolución o sustitución.", funcionesAsociadas := ["compradorDebeInteresesPorRestitucionArt352"] }
  , { unidadId := "art-353", categoria := .regla_mixta, resumen := "Conservación de mercaderías por vendedor ante demora y derecho de retención por gastos.", funcionesAsociadas := ["vendedorTieneDerechoRetencionGastosArt353"] }
  , { unidadId := "art-354", categoria := .regla_mixta, resumen := "Conservación y toma de posesión por comprador que rechaza mercaderías en destino.", funcionesAsociadas := ["compradorDebeTomarPosesionYConservarArt354"] }
  , { unidadId := "art-355", categoria := .regla_determinista, resumen := "Facultad de depósito en almacenes de tercero a expensas de la otra parte previo aviso.", funcionesAsociadas := ["depositoEnAlmacenTerceroValidoArt355"] }
  , { unidadId := "art-356", categoria := .regla_determinista, resumen := "Venta con reserva de dominio sobre muebles a plazos, dominio al pago y riesgo al recibir.", funcionesAsociadas := ["ventaReservaDominioAdmisibleArt356", "compradorAdquirioDominioReservaArt356", "riesgoEnCompradorReservaArt356"] }
  , { unidadId := "art-357", categoria := .regla_determinista, resumen := "Formalización escrita e inscripción obligatoria en Registro Mercantil de entrega.", funcionesAsociadas := ["contratoReservaDominioFormalizadoArt357"] }
  , { unidadId := "art-358", categoria := .regla_determinista, resumen := "Aviso de cambio de domicilio en 10 días, medidas cautelares y levantamiento de embargo.", funcionesAsociadas := ["plazoAvisoCambioDomicilioDiasArt358", "avisoCambioDomicilioEnPlazoArt358"] }
  , { unidadId := "art-359", categoria := .regla_derrotable, resumen := "Prohibición de enajenar, prender o sacar del país bien con reserva sin autorización escrita.", funcionesAsociadas := ["disposicionPorCompradorValidaArt359"] }
  , { unidadId := "art-360", categoria := .regla_determinista, resumen := "Tope de indemnización de hasta 1/3 del precio y plazo de 15 días para recuperar el bien.", funcionesAsociadas := ["denominadorTopeIndemnizacionArt360", "plazoRecuperacionReservaDiasArt360", "retencionIndemnizacionValidaArt360", "excesoADevolverReservaArt360", "compradorPuedeRecuperarBienArt360"] }
  , { unidadId := "art-361", categoria := .regla_determinista, resumen := "Remate judicial alternativo, imputación del producto y cobro de saldo por COGEP.", funcionesAsociadas := ["saldoRemateParaCompradorArt361"] }
  , { unidadId := "art-362", categoria := .regla_determinista, resumen := "Atribución al vendedor del aumento de valor y accesiones de la cosa recuperada.", funcionesAsociadas := ["accesionesYAumentoParaVendedorArt362"] }
  , { unidadId := "art-363", categoria := .regla_derrotable, resumen := "Derecho de recuperación en quiebra o subrogación de acreedores pagando cuotas vencidas.", funcionesAsociadas := ["acreedoresConservanBienEnQuiebraArt363"] }
  , { unidadId := "art-364", categoria := .regla_determinista, resumen := "Oposición del vendedor a embargo/secuestro con contrato registrado y certificado vigente.", funcionesAsociadas := ["oposicionEmbargoReservaProcedeArt364"] }
  , { unidadId := "art-365", categoria := .regla_determinista, resumen := "Aprehensión judicial y entrega inmediata de bienes con reserva de dominio al vendedor.", funcionesAsociadas := ["procedeAprehensionReservaArt365"] }
  , { unidadId := "art-366", categoria := .regla_determinista, resumen := "Subrogación real del vendedor sobre indemnizaciones de seguros como acreedor prendario.", funcionesAsociadas := ["vendedorCobraIndemnizacionSeguroArt366"] }
  , { unidadId := "art-367", categoria := .regla_determinista, resumen := "Cesión de créditos con dominio reservado, notificación judicial/notarial e inscripción.", funcionesAsociadas := ["cesionCreditoReservaEficazArt367"] }
  , { unidadId := "art-368", categoria := .regla_determinista, resumen := "Prescripción de 3 años de acciones de reserva de dominio e interrupción por demanda.", funcionesAsociadas := ["aniosPrescripcionReservaDominioArt368", "accionReservaPrescritaArt368"] }
  , { unidadId := "art-369", categoria := .regla_derrotable, resumen := "Tramitación en procedimiento sumario de acciones derivadas de venta con reserva.", funcionesAsociadas := ["sustanciacionProcedimientoSumarioArt369"] }
  , { unidadId := "art-370", categoria := .regla_determinista, resumen := "Venta comercial de bienes raíces, escritura pública e inscripción en Registro de Propiedad.", funcionesAsociadas := ["esVentaComercialInmuebleArt370", "ventaInmuebleFormalizadaArt370"] }
  , { unidadId := "art-371", categoria := .regla_determinista, resumen := "Obligaciones legales del vendedor comercial de bienes inmuebles.", funcionesAsociadas := ["vendedorInmuebleCumpleArt371"] }
  , { unidadId := "art-372", categoria := .regla_determinista, resumen := "Obtención y disponibilidad de permisos del proyecto inmobiliario para compradores.", funcionesAsociadas := ["constructorCumplePermisosArt372"] }
  , { unidadId := "art-373", categoria := .regla_determinista, resumen := "Aplicación de lesión enorme del Código Civil más intereses, costas y gastos.", funcionesAsociadas := ["procedeLesionEnormeConInteresesYCostasArt373"] }
  , { unidadId := "art-374", categoria := .regla_determinista, resumen := "Permuta mercantil y sujeción supletoria a reglas de compraventa mercantil.", funcionesAsociadas := ["permutaSigueNormasCompraventaArt374"] }
  , { unidadId := "art-375", categoria := .regla_determinista, resumen := "Transferencia en bloque de empresa mediante balance general firmado por contador autorizado.", funcionesAsociadas := ["transferenciaEmpresaValidaArt375"] }
  , { unidadId := "art-376", categoria := .regla_determinista, resumen := "Libertad contractual de precio, términos y condiciones en transmisión de empresa.", funcionesAsociadas := ["precioTransferenciaLibreAcuerdoArt376"] }
  , { unidadId := "art-377", categoria := .regla_determinista, resumen := "Solemnidad de escritura pública para la enajenación de empresa.", funcionesAsociadas := ["enajenacionEmpresaFormalArt377"] }
  , { unidadId := "art-378", categoria := .regla_determinista, resumen := "Detalle obligatorio en escritura de activos sujetos a registro o inscripción.", funcionesAsociadas := ["detalleRegistralObligatorioArt378"] }
  , { unidadId := "art-379", categoria := .regla_derrotable, resumen := "Facultad de excluir elementos siempre que no se comprometa la existencia de la empresa.", funcionesAsociadas := ["exclusionElementosEmpresaPermitidaArt379"] }
  , { unidadId := "art-380", categoria := .regla_determinista, resumen := "Entrega de documentación contable y listas de clientes, proveedores y colaboradores.", funcionesAsociadas := ["entregaDocumentacionEmpresaCumplidaArt380"] }
  , { unidadId := "art-381", categoria := .regla_derrotable, resumen := "Responsabilidad por inconformidad con el balance general salvo conocimiento previo.", funcionesAsociadas := ["transferenteResponsableBalanceArt381"] }
  , { unidadId := "art-382", categoria := .regla_derrotable, resumen := "Obligación de no competencia por 2 años supletorios en transferencia de empresa.", funcionesAsociadas := ["aniosNoCompetenciaSupletoriaArt382", "enPeriodoNoCompetenciaLegalArt382"] }
  , { unidadId := "art-383", categoria := .regla_determinista, resumen := "Responsabilidad solidaria y cese tras 1 año desde inscripción con avisos y sin oposición.", funcionesAsociadas := ["anioCeseSolidaridadTransferenteArt383", "responsabilidadTransferenteCesaArt383"] }
  , { unidadId := "art-384", categoria := .regla_determinista, resumen := "Asunción de deudas contables y derecho de acreedores a garantías dentro de 2 meses.", funcionesAsociadas := ["mesesOposicionAcreedoresArt384", "acreedorOponenteExigeVencimientoAnticipadoArt384"] }
  , { unidadId := "art-385", categoria := .regla_derrotable, resumen := "Subrogación contractual y oposición dentro de 1 mes con mantenimiento por 6 meses.", funcionesAsociadas := ["mesAvisoTerminacionContratoSubrogadoArt385", "mesesMantenimientoContratoSubrogadoArt385", "contrapartePuedeTerminarSubrogacionArt385", "liberacionEfectivaSubrogacionArt385"] }
  , { unidadId := "art-386", categoria := .regla_derrotable, resumen := "Obligaciones no contables a cargo del enajenante salvo actuación a sabiendas del adquirente.", funcionesAsociadas := ["adquirenteRespondeObligacionOcultaArt386"] }
  , { unidadId := "art-387", categoria := .regla_derrotable, resumen := "Cesión automática de créditos y garantía de existencia sin garantía de solvencia salvo pacto.", funcionesAsociadas := ["transferenteRespondeCreditoArt387"] }
  , { unidadId := "art-388", categoria := .regla_determinista, resumen := "Arrendamiento o usufructo de empresa y transferencia de responsabilidad de gestión.", funcionesAsociadas := ["gestionTransferidaAArrendatarioArt388"] }
  , { unidadId := "art-389", categoria := .regla_determinista, resumen := "Deberes de explotación ordenada y prohibición de subarriendo sin consentimiento.", funcionesAsociadas := ["explotacionEmpresaConformeArt389", "subarriendoEmpresaValidoArt389"] }
  , { unidadId := "art-390", categoria := .regla_derrotable, resumen := "Prohibición de enajenar activos fijos salvo facultad conferida por arrendador/concedente.", funcionesAsociadas := ["enajenacionActivoFijoPermitidaArt390"] }
  , { unidadId := "art-391", categoria := .regla_derrotable, resumen := "Responsabilidad por dolo o negligencia y resolución/rescate ante deterioro grave.", funcionesAsociadas := ["puedeResolverPorDeterioroGraveArt391"] }
  , { unidadId := "art-392", categoria := .regla_derrotable, resumen := "Distribución de gastos ordinarios y extraordinarios necesarios entre partes.", funcionesAsociadas := ["ResponsableGastoEmpresaArt392", "responsableGastoEmpresaArt392"] }
  , { unidadId := "art-393", categoria := .regla_derrotable, resumen := "Prohibición bilateral de competencia durante la vigencia del arriendo o usufructo.", funcionesAsociadas := ["competenciaDuranteArriendoPermitidaArt393"] }
  , { unidadId := "art-394", categoria := .regla_derrotable, resumen := "Restitución de empresa en funcionamiento y utilidades proporcionales al cierre.", funcionesAsociadas := ["correspondeUtilidadProporcionalArt394"] }
  , { unidadId := "art-395", categoria := .regla_derrotable, resumen := "Presunción de enajenación en bloque del establecimiento y beneficio de inventario mortis causa.", funcionesAsociadas := ["enajenacionTotalPresumeEnBloqueArt395", "herederoRespondeUltraViresArt395"] }
  , { unidadId := "art-396", categoria := .regla_determinista, resumen := "Escritura pública para establecimiento de comercio y régimen societario para empresas.", funcionesAsociadas := ["enajenacionEstablecimientoFormalArt396"] }
  , { unidadId := "art-397", categoria := .definicion, resumen := "Definición del contrato de suministro de prestaciones periódicas o continuadas.", funcionesAsociadas := ["ModalidadSuministroArt397", "esContratoSuministroArt397"] }
  , { unidadId := "art-398", categoria := .regla_determinista, resumen := "Determinación de prestaciones y aclaración por actos previos de ejecución.", funcionesAsociadas := ["criterioAclaracionSuministroArt398"] }
  , { unidadId := "art-399", categoria := .regla_determinista, resumen := "Cálculo supletorio del precio mediante precio medio en domicilio receptor más despacho.", funcionesAsociadas := ["precioSuministroNoDeterminadoArt399"] }
  , { unidadId := "art-400", categoria := .regla_derrotable, resumen := "Presunción de igual precio para bienes de la misma especie salvo variación sustancial.", funcionesAsociadas := ["presumeIgualPrecioMismaEspecieArt400"] }
  , { unidadId := "art-401", categoria := .regla_derrotable, resumen := "Suministro continuo (incluye diario) y pago supletorio conforme a la costumbre.", funcionesAsociadas := ["suministroEsContinuoArt401", "pagoSigueCostumbreArt401"] }
  , { unidadId := "art-402", categoria := .regla_determinista, resumen := "Suministro periódico por prestación y presunción de precio medio ante discrepancia.", funcionesAsociadas := ["usaPrecioMedioPorDiscrepanciaArt402"] }
  , { unidadId := "art-403", categoria := .regla_determinista, resumen := "Intangibilidad unilateral del plazo fijado para cada prestación de suministro.", funcionesAsociadas := ["variacionUnilateralPlazoSuministroValidaArt403"] }
  , { unidadId := "art-404", categoria := .regla_derrotable, resumen := "Cumplimiento en épocas determinadas o de cosecha y suministro multiepocas.", funcionesAsociadas := ["cumplimientoEstacionalValidoArt404"] }
  , { unidadId := "art-405", categoria := .regla_determinista, resumen := "Condición resolutoria tácita en suministro manteniendo vigencia de actos previos.", funcionesAsociadas := ["actosPreviosSuministroVigentesTrasResolucionArt405"] }
  , { unidadId := "art-406", categoria := .estandar_abierto { unidadId := "art-406", conceptoIndeterminado := "Anticipación acorde con la naturaleza del suministro para terminación sin plazo", motivoAbstencion := "Cuando no se pactó duración ni término de preaviso, la anticipación depende de la naturaleza económica del suministro.", autoridadInterprete := "Juez competente o tribunal arbitral en materia mercantil" }, resumen := "Estándar abierto sobre preaviso acorde a la naturaleza del suministro sin duración pactada.", funcionesAsociadas := [] }
  , { unidadId := "art-407", categoria := .no_operativa, resumen := "Remisión pura a regulaciones sectoriales para suministros sujetos a control estatal.", funcionesAsociadas := [] }
  , { unidadId := "art-408", categoria := .definicion, resumen := "Definición de relación arrendaticia en materia comercial.", funcionesAsociadas := ["esRelacionArrendaticiaComercialArt408"] }
  , { unidadId := "art-409", categoria := .regla_determinista, resumen := "Arrendamiento de locales comerciales y prohibición de forma de concesión mercantil.", funcionesAsociadas := ["modalidadArrendamientoLocalValidaArt409"] }
  , { unidadId := "art-410", categoria := .regla_determinista, resumen := "Fijación convencional del precio y forma de pago del arriendo comercial.", funcionesAsociadas := ["fijacionPrecioArriendoValidaArt410"] }
  , { unidadId := "art-411", categoria := .regla_determinista, resumen := "Obligación del arrendatario de pagar el canon en cuantía y oportunidad estipuladas.", funcionesAsociadas := ["pagoCanonConformeArt411"] }
  , { unidadId := "art-412", categoria := .regla_determinista, resumen := "Libertad contractual de términos y condiciones del arrendamiento comercial.", funcionesAsociadas := ["clausulaArriendoValidaArt412"] }
  , { unidadId := "art-413", categoria := .definicion, resumen := "Calificación y presunciones legales de inmuebles destinados al uso comercial.", funcionesAsociadas := ["TipoInmuebleArrendadoArt413", "esInmuebleUsoComercialArt413"] }
  , { unidadId := "art-414", categoria := .regla_determinista, resumen := "Deber del arrendador de entregar el inmueble comercial en buen estado de mantenimiento.", funcionesAsociadas := ["entregaLocalEnBuenEstadoArt414"] }
  , { unidadId := "art-415", categoria := .regla_derrotable, resumen := "Restitución del local excluyendo desgaste normal y daños por caso fortuito o fuerza mayor.", funcionesAsociadas := ["arrendatarioRespondeDanoAlRestituirArt415"] }
  , { unidadId := "art-416", categoria := .regla_derrotable, resumen := "Reparaciones mayores por arrendador y notificación de fallas dentro de 5 días.", funcionesAsociadas := ["plazoNotificacionFallaLocalDiasArt416", "arrendadorAsumeReparacionMayorArt416", "notificacionFallaEnPlazoArt416"] }
  , { unidadId := "art-417", categoria := .regla_derrotable, resumen := "Régimen de compensación de mejoras autorizadas frente a mejoras no autorizadas.", funcionesAsociadas := ["mejoraDebeCompensarseArt417"] }
  , { unidadId := "art-418", categoria := .regla_derrotable, resumen := "Responsabilidad por instalaciones eléctricas/sanitarias/agua salvo detalle previo o culpa.", funcionesAsociadas := ["imputableAArrendatarioInstalacionesArt418"] }
  , { unidadId := "art-419", categoria := .regla_determinista, resumen := "Titularidad de bienes muebles situados en el local según prueba de propiedad.", funcionesAsociadas := ["titularidadMueblesLocalArt419"] }
  , { unidadId := "art-420", categoria := .regla_determinista, resumen := "Prohibición de prestaciones ajenas o compra forzosa de muebles sin voluntad expresa.", funcionesAsociadas := ["imposicionCompraMueblesValidaArt420"] }
  , { unidadId := "art-421", categoria := .regla_derrotable, resumen := "Intangibilidad de uso/rubro y prohibición de exclusividad de marcas o proveedores.", funcionesAsociadas := ["cambioUsoORubroPermitidoArt421", "clausulaExclusividadProveedoresValidaArt421"] }
  , { unidadId := "art-422", categoria := .regla_determinista, resumen := "Contenido mínimo obligatorio del contrato de arrendamiento comercial.", funcionesAsociadas := ["ContenidoMinimoArriendoArt422", "contratoArriendoCompletoArt422"] }
  , { unidadId := "art-423", categoria := .regla_derrotable, resumen := "Exención del arrendador respecto a permisos de actividad salvo pacto expreso.", funcionesAsociadas := ["arrendadorResponsablePermisosArt423"] }
  , { unidadId := "art-424", categoria := .regla_determinista, resumen := "Prohibición de cesión del local arrendado sin permiso expreso del arrendador.", funcionesAsociadas := ["cesionLocalPermitidaArt424"] }
  , { unidadId := "art-425", categoria := .regla_determinista, resumen := "Exigencia de otorgamiento por escrito para arrendamiento de locales comerciales.", funcionesAsociadas := ["formaArriendoLocalValidaArt425"] }
  , { unidadId := "art-426", categoria := .regla_derrotable, resumen := "Prohibición de simular local comercial sobre vivienda y presunción de mala fe.", funcionesAsociadas := ["presumeMalaFeArrendadorEncubiertoArt426"] }
  , { unidadId := "art-427", categoria := .regla_determinista, resumen := "Requisitos del leasing o arrendamiento mercantil y opción de compra mínima del 20 %.", funcionesAsociadas := ["OpcionFinPlazoForzosoLeasingArt427", "porcentajeMinimoOpcionCompraBpsArt427", "opcionCompraLeasingValidaArt427", "contratoLeasingValidoArt427"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ccom_b4_indemnizacion_no_supera_tercera_parte_art360 :
    ∀ (precio cuotas : CentavosUSD),
      retencionIndemnizacionValidaArt360 precio cuotas = true →
      cuotas.valor * 3 ≤ precio.valor := by
  intro precio cuotas h
  unfold retencionIndemnizacionValidaArt360 denominadorTopeIndemnizacionArt360 at h
  simp only [decide_eq_true_eq] at h
  exact h

theorem thm_ccom_b4_exceso_reserva_nulo_si_retencion_valida_art360 :
    ∀ (precio cuotas : CentavosUSD),
      retencionIndemnizacionValidaArt360 precio cuotas = true →
      excesoADevolverReservaArt360 precio cuotas = ⟨0⟩ := by
  intro precio cuotas h
  have hle : cuotas.valor * 3 ≤ precio.valor :=
    thm_ccom_b4_indemnizacion_no_supera_tercera_parte_art360 precio cuotas h
  unfold excesoADevolverReservaArt360 denominadorTopeIndemnizacionArt360
  have hdiv : cuotas.valor ≤ precio.valor / 3 := by omega
  have hnot : ¬(cuotas.valor > precio.valor / 3) := by omega
  simp [hnot]

theorem thm_ccom_b4_prescripcion_reserva_interrumpida_no_prescribe_art368 :
    ∀ (a : Anios), accionReservaPrescritaArt368 a true = false := by
  intro a
  rfl

theorem thm_ccom_b4_vivienda_nunca_es_local_comercial_art413 :
    ∀ (d : Bool),
      esInmuebleUsoComercialArt413 .vivienda d = false ∧
      esInmuebleUsoComercialArt413 .viviendaTaller d = false ∧
      esInmuebleUsoComercialArt413 .viviendaNegocio d = false := by
  intro d
  exact ⟨rfl, rfl, rfl⟩

theorem thm_ccom_b4_leasing_exige_20_por_ciento_rentas_art427 :
    ∀ (rentas opcion : CentavosUSD),
      opcion.valor * 5 < rentas.valor →
      opcionCompraLeasingValidaArt427 rentas opcion = false := by
  intro rentas opcion h
  unfold opcionCompraLeasingValidaArt427 porcentajeMinimoOpcionCompraBpsArt427
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

theorem thm_ccom_b4_subrogacion_excluida_en_concurso_art385 :
    ∀ (m : Meses), contrapartePuedeTerminarSubrogacionArt385 true m = false := by
  intro m
  rfl

theorem thm_ccom_b4_clausula_controversias_sobrevive_resolucion_art351 :
    ∀ (b : Bool), clausulaControversiasSobreviveArt351 b = true := by
  intro b
  rfl

theorem thm_ccom_b4_indemnizacion_incluye_ambos_rubros_art347 :
    ∀ (de lc : CentavosUSD),
      (indemnizacionTotalArt347 de lc).valor ≥ de.valor ∧
      (indemnizacionTotalArt347 de lc).valor ≥ lc.valor := by
  intro de lc
  unfold indemnizacionTotalArt347
  exact ⟨Nat.le_add_right _ _, Nat.le_add_left _ _⟩

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    peticionPlazoAdicionalRechazadaArt324 false false ⟨71⟩ = false ∧
    peticionPlazoAdicionalRechazadaArt324 false false ⟨72⟩ = false ∧
    peticionPlazoAdicionalRechazadaArt324 false false ⟨73⟩ = true ∧
    compradorPuedeAccionarDuranteEsperaArt324 ⟨71⟩ false false = false ∧
    compradorPuedeAccionarDuranteEsperaArt324 ⟨72⟩ false false = false ∧
    compradorPuedeAccionarDuranteEsperaArt324 ⟨73⟩ false false = true ∧
    conservaDerechoTerminarArt325 true ⟨71⟩ ⟨0⟩ = true ∧
    conservaDerechoTerminarArt325 true ⟨72⟩ ⟨0⟩ = true ∧
    conservaDerechoTerminarArt325 true ⟨73⟩ ⟨0⟩ = false ∧
    conservaDerechoTerminarArt325 false ⟨0⟩ ⟨6⟩ = true ∧
    conservaDerechoTerminarArt325 false ⟨0⟩ ⟨7⟩ = true ∧
    conservaDerechoTerminarArt325 false ⟨0⟩ ⟨8⟩ = false ∧
    puedeRehusarEntregaAnticipadaOExcedenteArt326 true false = true ∧
    debePagarExcedenteArt326 true = true ∧
    compradorCumpleObligacionPrincipalArt327 true true = true ∧
    aplicaPrecioOrdinarioMercadoArt328 true false false false = true ∧
    usaPesoNetoAlMomentoEntregaArt329 true true = true ∧
    lugarPagoCompradorArt330 false true = .lugarEntregaContraMercaderiaODocs ∧
    vendedorAsumeGastosPagoArt331 true = true ∧
    compradorObligadoPagarArt332 true true false = true ∧
    moraAutomaticaSinRequerimientoArt333 true = true ∧
    compradorCumpleActosRecepcionArt335 true = true ∧
    obligadoPagarPorRecepcionArt336 true = true ∧
    vendedorPuedeAccionarDurantePlazoSuplementarioArt337 true = true ∧
    conservaDanosPorDemoraArt337 true = true := by
  decide

example :
    vendedorConservaTerminacionArt338 true false false false ⟨71⟩ = true ∧
    vendedorConservaTerminacionArt338 true false false false ⟨72⟩ = true ∧
    vendedorConservaTerminacionArt338 true false false false ⟨73⟩ = false ∧
    especificacionVendedorVinculanteArt339 true true true = true ∧
    compradorLiberaPagoPorPerdidaArt340 false false true = true ∧
    riesgoTransmitidoEnTransporteArt341 true false false true = true ∧
    riesgoEnTransitoPasaACompradorArt342 false = true ∧
    riesgoTransmitidoOtrosCasosArt343 true false false true = true ∧
    conservaAccionesCompradorPeseARiesgoArt344 true = true ∧
    puedeDiferirODetenerEntregaArt345 true false false true = true ∧
    puedeTerminarEntregaIncumplidaArt346 true true = true ∧
    indemnizacionTotalArt347 ⟨500⟩ ⟨300⟩ = ⟨800⟩ ∧
    generaInteresesMoratoriosArt348 true = true ∧
    exoneradoPorFuerzaMayorArt349 true true true = true ∧
    puedeReclamarIncumplimientoArt350 false = true ∧
    clausulaControversiasSobreviveArt351 true = true ∧
    restitucionDebeSerSimultaneaArt351 true = true ∧
    compradorDebeInteresesPorRestitucionArt352 true false = true ∧
    vendedorTieneDerechoRetencionGastosArt353 true true false = true ∧
    compradorDebeTomarPosesionYConservarArt354 true false true = true ∧
    depositoEnAlmacenTerceroValidoArt355 true true = true ∧
    ventaReservaDominioAdmisibleArt356 true true true = true ∧
    compradorAdquirioDominioReservaArt356 true = true ∧
    riesgoEnCompradorReservaArt356 true = true ∧
    contratoReservaDominioFormalizadoArt357 true true true = true := by
  decide

example :
    avisoCambioDomicilioEnPlazoArt358 ⟨9⟩ = true ∧
    avisoCambioDomicilioEnPlazoArt358 ⟨10⟩ = true ∧
    avisoCambioDomicilioEnPlazoArt358 ⟨11⟩ = false ∧
    disposicionPorCompradorValidaArt359 false true = true ∧
    disposicionPorCompradorValidaArt359 false false = false ∧
    retencionIndemnizacionValidaArt360 ⟨300⟩ ⟨100⟩ = true ∧
    retencionIndemnizacionValidaArt360 ⟨300⟩ ⟨101⟩ = false ∧
    excesoADevolverReservaArt360 ⟨300⟩ ⟨150⟩ = ⟨50⟩ ∧
    compradorPuedeRecuperarBienArt360 ⟨14⟩ true false = true ∧
    compradorPuedeRecuperarBienArt360 ⟨15⟩ true false = true ∧
    compradorPuedeRecuperarBienArt360 ⟨16⟩ true false = false ∧
    saldoRemateParaCompradorArt361 ⟨1000⟩ ⟨700⟩ ⟨100⟩ = ⟨200⟩ ∧
    accesionesYAumentoParaVendedorArt362 true = true ∧
    acreedoresConservanBienEnQuiebraArt363 true = true ∧
    oposicionEmbargoReservaProcedeArt364 true true = true ∧
    procedeAprehensionReservaArt365 true true = true ∧
    vendedorCobraIndemnizacionSeguroArt366 true true = true ∧
    cesionCreditoReservaEficazArt367 true true true true = true ∧
    accionReservaPrescritaArt368 ⟨2⟩ false = false ∧
    accionReservaPrescritaArt368 ⟨3⟩ false = true ∧
    accionReservaPrescritaArt368 ⟨4⟩ false = true ∧
    sustanciacionProcedimientoSumarioArt369 false = true ∧
    esVentaComercialInmuebleArt370 true true = true ∧
    ventaInmuebleFormalizadaArt370 true true = true ∧
    vendedorInmuebleCumpleArt371 true true true true true = true ∧
    constructorCumplePermisosArt372 true true = true ∧
    procedeLesionEnormeConInteresesYCostasArt373 true = true ∧
    permutaSigueNormasCompraventaArt374 true true = true := by
  decide

example :
    transferenciaEmpresaValidaArt375 true true true = true ∧
    precioTransferenciaLibreAcuerdoArt376 true = true ∧
    enajenacionEmpresaFormalArt377 true = true ∧
    detalleRegistralObligatorioArt378 true true = true ∧
    exclusionElementosEmpresaPermitidaArt379 false = true ∧
    entregaDocumentacionEmpresaCumplidaArt380 true true false false = true ∧
    transferenteResponsableBalanceArt381 true false = true ∧
    enPeriodoNoCompetenciaLegalArt382 false false ⟨1⟩ = true ∧
    enPeriodoNoCompetenciaLegalArt382 false false ⟨2⟩ = true ∧
    enPeriodoNoCompetenciaLegalArt382 false false ⟨3⟩ = false ∧
    responsabilidadTransferenteCesaArt383 ⟨0⟩ true true false = false ∧
    responsabilidadTransferenteCesaArt383 ⟨1⟩ true true false = true ∧
    responsabilidadTransferenteCesaArt383 ⟨2⟩ true true false = true ∧
    acreedorOponenteExigeVencimientoAnticipadoArt384 ⟨1⟩ false = true ∧
    acreedorOponenteExigeVencimientoAnticipadoArt384 ⟨2⟩ false = true ∧
    acreedorOponenteExigeVencimientoAnticipadoArt384 ⟨3⟩ false = false ∧
    contrapartePuedeTerminarSubrogacionArt385 false ⟨0⟩ = true ∧
    contrapartePuedeTerminarSubrogacionArt385 false ⟨1⟩ = true ∧
    contrapartePuedeTerminarSubrogacionArt385 false ⟨2⟩ = false ∧
    liberacionEfectivaSubrogacionArt385 ⟨5⟩ false false = false ∧
    liberacionEfectivaSubrogacionArt385 ⟨6⟩ false false = true ∧
    liberacionEfectivaSubrogacionArt385 ⟨7⟩ false false = true ∧
    adquirenteRespondeObligacionOcultaArt386 false true = true ∧
    transferenteRespondeCreditoArt387 true false false = true ∧
    gestionTransferidaAArrendatarioArt388 true = true ∧
    explotacionEmpresaConformeArt389 true true true = true ∧
    subarriendoEmpresaValidoArt389 true = true ∧
    enajenacionActivoFijoPermitidaArt390 true = true ∧
    puedeResolverPorDeterioroGraveArt391 true false = true ∧
    responsableGastoEmpresaArt392 true false = .arrendadorONudoProp ∧
    competenciaDuranteArriendoPermitidaArt393 true true = true ∧
    correspondeUtilidadProporcionalArt394 false true = true ∧
    enajenacionTotalPresumeEnBloqueArt395 true = true ∧
    herederoRespondeUltraViresArt395 false = true ∧
    enajenacionEstablecimientoFormalArt396 true = true := by
  decide

example :
    esContratoSuministroArt397 true true .periodico = true ∧
    criterioAclaracionSuministroArt398 false true true = true ∧
    precioSuministroNoDeterminadoArt399 ⟨1000⟩ ⟨200⟩ = ⟨1200⟩ ∧
    presumeIgualPrecioMismaEspecieArt400 true false = true ∧
    suministroEsContinuoArt401 false true = true ∧
    pagoSigueCostumbreArt401 false = true ∧
    usaPrecioMedioPorDiscrepanciaArt402 true false true = true ∧
    variacionUnilateralPlazoSuministroValidaArt403 false = false ∧
    cumplimientoEstacionalValidoArt404 true true false = true ∧
    actosPreviosSuministroVigentesTrasResolucionArt405 true = true ∧
    esRelacionArrendaticiaComercialArt408 true true = true ∧
    modalidadArrendamientoLocalValidaArt409 false = true ∧
    fijacionPrecioArriendoValidaArt410 true = true ∧
    pagoCanonConformeArt411 true true = true ∧
    clausulaArriendoValidaArt412 true = true ∧
    esInmuebleUsoComercialArt413 .localCentroComercial true = true ∧
    esInmuebleUsoComercialArt413 .vivienda true = false ∧
    entregaLocalEnBuenEstadoArt414 true = true ∧
    arrendatarioRespondeDanoAlRestituirArt415 false false = true ∧
    arrendadorAsumeReparacionMayorArt416 true false = true ∧
    notificacionFallaEnPlazoArt416 ⟨4⟩ = true ∧
    notificacionFallaEnPlazoArt416 ⟨5⟩ = true ∧
    notificacionFallaEnPlazoArt416 ⟨6⟩ = false ∧
    mejoraDebeCompensarseArt417 true false = true ∧
    imputableAArrendatarioInstalacionesArt418 true true false = true ∧
    titularidadMueblesLocalArt419 true = true ∧
    imposicionCompraMueblesValidaArt420 false = false ∧
    cambioUsoORubroPermitidoArt421 false = false ∧
    clausulaExclusividadProveedoresValidaArt421 true true = true ∧
    contratoArriendoCompletoArt422 ⟨true, true, true, true, true, true⟩ = true ∧
    arrendadorResponsablePermisosArt423 false = false ∧
    cesionLocalPermitidaArt424 true = true ∧
    formaArriendoLocalValidaArt425 true = true ∧
    presumeMalaFeArrendadorEncubiertoArt426 true false = true ∧
    opcionCompraLeasingValidaArt427 ⟨10000⟩ ⟨1999⟩ = false ∧
    opcionCompraLeasingValidaArt427 ⟨10000⟩ ⟨2000⟩ = true ∧
    opcionCompraLeasingValidaArt427 ⟨10000⟩ ⟨2001⟩ = true ∧
    contratoLeasingValidoArt427 true true true true .compraValorResidual = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque04
