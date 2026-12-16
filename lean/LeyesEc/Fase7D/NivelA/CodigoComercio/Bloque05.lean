import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque05

Formalización granular integral de las 105 unidades del Bloque05 del
**Código de Comercio** (`codigo-de-comercio`, Arts. 428–532):
- Libro V, Título V, Cap. II: Leasing o arrendamiento mercantil (plazo forzoso mínimo de
  5 años en inmuebles, amortización, opción de compra, evicción/vicios ocultos, recuperación
  inmediata, cesión prohibida sin consentimiento, exclusión de masa concursal, crédito externo
  en divisas, seguro contra todo riesgo e inscripción registral, Arts. 428–440)
- Libro V, Título VI, Cap. I: La comisión mercantil (perfeccionamiento, forma escrita,
  actuación en nombre propio, rehusamiento y depósito/venta tras 48 horas, examen en 8 días,
  instrucciones, delegación, remuneración, privilegio y retención, imputación de pagos,
  revocación, caducidad y prescripción de 1 año, Arts. 441–480)
- Libro V, Título VI, Cap. II: El contrato de agencia (exclusión laboral, dependencia,
  exclusividad, respuesta en 8 días, 50 % sin intervención, terminación e indemnización,
  Arts. 481–500)
- Libro V, Título VI, Cap. III–IV: El corretaje o intermediación mercantil (corredores de
  bienes raíces, prohibiciones, 50 % por gestión parcial, prescripción de 1 año, calidad de
  comerciante, Arts. 501–521)
- Libro V, Título VII, Cap. I–II: Sistemas de distribución y concesión mercantil (disposiciones
  generales, exclusión laboral, forma escrita y presunción legal, Arts. 522–532).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque05

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-comercio"
def codigoPadre : String := "CodigoComercio"
def bloqueId : String := "Bloque05"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-428", "art-429", "art-430", "art-431", "art-432", "art-433", "art-434", "art-435"
  , "art-436", "art-437", "art-438", "art-439", "art-440", "art-441", "art-442", "art-443"
  , "art-444", "art-445", "art-446", "art-447", "art-448", "art-449", "art-450", "art-451"
  , "art-452", "art-453", "art-454", "art-455", "art-456", "art-457", "art-458", "art-459"
  , "art-460", "art-461", "art-462", "art-463", "art-464", "art-465", "art-466", "art-467"
  , "art-468", "art-469", "art-470", "art-471", "art-472", "art-473", "art-474", "art-475"
  , "art-476", "art-477", "art-478", "art-479", "art-480", "art-481", "art-482", "art-483"
  , "art-484", "art-485", "art-486", "art-487", "art-488", "art-489", "art-490", "art-491"
  , "art-492", "art-493", "art-494", "art-495", "art-496", "art-497", "art-498", "art-499"
  , "art-500", "art-501", "art-502", "art-503", "art-504", "art-505", "art-506", "art-507"
  , "art-508", "art-509", "art-510", "art-511", "art-512", "art-513", "art-514", "art-515"
  , "art-516", "art-517", "art-518", "art-519", "art-520", "art-521", "art-522", "art-523"
  , "art-524", "art-525", "art-526", "art-527", "art-528", "art-529", "art-530", "art-531"
  , "art-532"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TipoBienLeasingArt428 where
  | inmueble
  | otroBien
  deriving DecidableEq, Repr, BEq

inductive CalificacionUtilidadPostAmortizacionArt429 where
  | rentaOrdinariaEnAmortizacion
  | gananciaOcasionalDeCapital
  deriving DecidableEq, Repr, BEq

inductive RolParteComisionArt441 where
  | comitente
  | comisionista
  deriving DecidableEq, Repr, BEq

inductive FuenteRetribucionComisionArt459 where
  | acuerdoContractual
  | usoOCostumbrePlaza
  | retribucionRazonableMercadoAfin
  deriving DecidableEq, Repr, BEq

inductive ReglaImputacionPagoArt476 where
  | operacionAnotada
  | prorrataUnicaOperacionMultiInteresados
  | prorrataDistintasOperacionesIgualVencimiento
  | primeroVencidosYExcesoProporcionalNoVencidos
  deriving DecidableEq, Repr, BEq

inductive ModalidadContratoAgenciaArt481 where
  | promoverYExplotar
  | promoverExplotarYConcluirConFacultad
  deriving DecidableEq, Repr, BEq

inductive FuenteRemuneracionAgenciaArt491 where
  | pactoFijoOVariableOMixto
  | usoComercioPlaza
  | retribucionRazonableCircunstancias
  deriving DecidableEq, Repr, BEq

inductive TipoDuracionAgenciaArt496 where
  | tiempoDeterminado
  | tiempoIndefinido
  deriving DecidableEq, Repr, BEq

inductive CriterioDiferenciacionAgenteArt500 where
  | cuentaPropiaHabitualConAnimoLucro
  | relacionDependenciaLaboral
  deriving DecidableEq, Repr, BEq

inductive SujetoSistemaDistribucionArt522 where
  | fabricante
  | proveedor
  | mayorista
  | importador
  | distribuidorTercero
  deriving DecidableEq, Repr, BEq

inductive NaturalezaDistribucionArt524 where
  | independienteConRiesgoYVentura
  | vinculacionLaboralExcluida
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 428–532)
-- ============================================================================

/-- Art. 428 CCom: el plazo forzoso en arrendamiento mercantil de inmuebles no podrá ser inferior
    a `5` años; en los demás bienes debe coincidir con su lapso de vida útil. -/
def plazoForzosoMinInmueblesAniosArt428 : Anios := ⟨5⟩

def plazoForzosoLeasingValidoArt428
    (tipo : TipoBienLeasingArt428) (plazoForzosoAnios vidaUtilAnios : Anios) : Bool :=
  match tipo with
  | .inmueble => decide (plazoForzosoAnios.valor ≥ plazoForzosoMinInmueblesAniosArt428.valor)
  | .otroBien => vidaUtilAnios.valor > 0 && decide (plazoForzosoAnios.valor == vidaUtilAnios.valor)

/-- Art. 429 CCom: opción del propietario de amortizar en el plazo forzoso; utilidades posteriores
    a la amortización se consideran ganancias ocasionales de capital. -/
def calificarUtilidadLeasingArt429 (optaAmortizacionEnPlazoForzoso posteriorAAmortizacion : Bool) :
    CalificacionUtilidadPostAmortizacionArt429 :=
  if optaAmortizacionEnPlazoForzoso && posteriorAAmortizacion then .gananciaOcasionalDeCapital
  else .rentaOrdinariaEnAmortizacion

/-- Art. 430 CCom: cuando el arrendatario ejerce opción de compra por el valor residual, éste es
    la base imponible para los impuestos de transferencia de dominio. -/
def baseImponibleOpcionCompraLeasingArt430
    (ejerceOpcionCompra : Bool) (valorResidualCentavos : CentavosUSD) : CentavosUSD :=
  if ejerceOpcionCompra then valorResidualCentavos else ⟨0⟩

/-- Art. 431 CCom: importación de bienes en leasing otorga al arrendador beneficios/franquicias del
    arrendatario, figurando éste como consignatario en los permisos y documentos de comercio. -/
def importacionLeasingValidaArt431
    (bienesImportados arrendatarioComoConsignatario : Bool) : Bool :=
  !bienesImportados || arrendatarioComoConsignatario

/-- Art. 432 CCom: salvo pacto en contrario, arrendador no responde por evicción ni vicios ocultos;
    responde hasta culpa leve; arrendatario puede demandar saneamiento a terceros/fabricantes. -/
def responsabilidadArrendadorLeasingArt432
    (pactoExpresoEviccionOVicios esEviccionOVicioOculto culpaLeveArrendador : Bool) : Bool :=
  culpaLeveArrendador || (esEviccionOVicioOculto && pactoExpresoEviccionOVicios)

/-- Art. 433 CCom: recuperación inmediata de la cosa arrendada ante causal acreditada con contrato
    inscrito; apelación concedida únicamente en efecto devolutivo. -/
def procedeRecuperacionInmediataLeasingArt433
    (causalValida afirmacionEnDemanda contratoInscritoAdjunto docsPublicosSiRequiere : Bool) : Bool :=
  causalValida && afirmacionEnDemanda && contratoInscritoAdjunto && docsPublicosSiRequiere

/-- Art. 434 CCom: cesión de derechos del arrendatario requiere consentimiento del arrendador;
    muerte o disolución del arrendatario faculta a declarar la terminación. -/
def cesionDerechosArrendatarioLeasingValidaArt434 (consentimientoArrendador : Bool) : Bool :=
  consentimientoArrendador

def causalTerminacionLeasingArrendadorArt434 (muerteODisolucionArrendatario : Bool) : Bool :=
  muerteODisolucionArrendatario

/-- Art. 435 CCom: en suspensión de pagos, insolvencia o quiebra, los bienes en leasing no entran
    a la masa del concurso de acreedores ni pueden ser objeto de convenio. -/
def bienesLeasingEntranMasaConcursoArt435 (esArrendamientoMercantil : Bool) : Bool :=
  !esArrendamientoMercantil

/-- Art. 436 CCom: pacto de renta en divisas solo procede si el arrendador contrajo crédito externo
    en divisas y éste se encuentra registrado en el Banco Central del Ecuador. -/
def estipulacionRentaEnDivisasValidaArt436
    (creditoExternoEnDivisas registradoEnBCE : Bool) : Bool :=
  creditoExternoEnDivisas && registradoEnBCE

/-- Art. 437 CCom: préstamos locales al arrendador para leasing no están sujetos a límites relativos
    al capital social del arrendador. -/
def prestamoLeasingSometidoALimiteCapitalArt437 (esPrestamoNacionalParaLeasing : Bool) : Bool :=
  !esPrestamoNacionalParaLeasing

/-- Art. 438 CCom: obligatoriedad de cobertura de seguro contra todo riesgo sobre bienes arrendados. -/
def seguroObligatorioLeasingValidoArt438 (tieneSeguroContraTodoRiesgo : Bool) : Bool :=
  tieneSeguroContraTodoRiesgo

/-- Art. 439 CCom: inscripción obligatoria en el Registro Mercantil (o de la Propiedad con
    funciones mercantiles) del cantón de conservación del bien. -/
def inscripcionLeasingValidaArt439
    (inscritoEnRegistroCantonConservacion : Bool) : Bool :=
  inscritoEnRegistroCantonConservacion

/-- Art. 440 CCom: cobro registral ajustado al arancel establecido por la autoridad competente. -/
def cobroInscripcionLeasingValidoArt440 (conformeArancelAutoridadCompetente : Bool) : Bool :=
  conformeArancelAutoridadCompetente

/-- Art. 442 CCom: perfeccionamiento por aceptación (presunta por gestión); obligación de aviso
    inmediato si no acepta, bajo responsabilidad de daños y perjuicios. -/
def comisionPerfeccionadaArt442 (aceptacionExpresa realizoGestionEnDesempeno : Bool) : Bool :=
  aceptacionExpresa || realizoGestionEnDesempeno

def respondePorNoComunicarNegativaArt442 (aceptoEncargo comunicoInmediatamenteNegativa : Bool) : Bool :=
  !aceptoEncargo && !comunicoInmediatamenteNegativa

/-- Art. 443 CCom: contrato de comisión por escrito con menciones esenciales y bienes/provisión
    cuando corresponda. -/
def contratoComisionValidoArt443
    (porEscrito describeEncargo fijaValorYFormaPago detalleDuracionSiMultiple detalleBienesSiConsigna : Bool) : Bool :=
  porEscrito && describeEncargo && fijaValorYFormaPago && detalleDuracionSiMultiple && detalleBienesSiConsigna

/-- Art. 444 CCom: comisionista obligado directa y personalmente con tercero; comitente responde
    por calidad y saneamiento salvo defectos atribuibles al comisionista. -/
def comitenteRespondeSaneamientoArt444 (defectoAtribuibleAComisionista : Bool) : Bool :=
  !defectoAtribuibleAComisionista

/-- Art. 445 CCom: ausencia de acción directa recíproca entre comitente y tercero que trató con
    el comisionista. -/
def tieneAccionDirectaComitenteTerceroArt445 (contratoEnNombrePropioComisionista : Bool) : Bool :=
  !contratoEnNombrePropioComisionista

/-- Art. 446 CCom: actuación bajo nombre del comitente se rige por el mandato civil, pero el
    mandato mercantil nunca es gratuito por naturaleza. -/
def mandatoMercantilEsGratuitoPorNaturalezaArt446 : Bool := false

def rigeMandatoCivilComisionArt446 (bajoNombreComitente : Bool) : Bool :=
  bajoNombreComitente && !mandatoMercantilEsGratuitoPorNaturalezaArt446

/-- Art. 447 CCom: quien rehúsa el encargo debe avisar de inmediato y ejecutar medidas conservativas. -/
def obligacionRehuseComisionCumplidaArt447
    (avisoInmediato medidasConservativasUrgentes : Bool) : Bool :=
  avisoInmediato && medidasConservativasUrgentes

/-- Art. 448 CCom: falta de instrucciones inmediatas o dentro de `48` horas habilita depósito
    judicial y venta autorizada hasta cubrir el monto erogado por la consignación. -/
def plazoInstruccionesRehuseHorasArt448 : Horas := ⟨48⟩

def puedeDepositarYVenderConsignacionArt448
    (requirioInstrucciones recibioInstruccionesEnPlazo horasTranscurridas : Horas) : Bool :=
  let sinInstrucciones := recibioInstruccionesEnPlazo.valor == 0
  requirioInstrucciones.valor > 0 && sinInstrucciones &&
  decide (horasTranscurridas.valor > plazoInstruccionesRehuseHorasArt448.valor)

def montoMaximoVentaConsignacionArt448 (valorMercaderias montoErogado : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min valorMercaderias.valor montoErogado.valor⟩

/-- Art. 449 CCom: responsabilidad por inejecución o ejecución deficiente tras aceptación sin causa legal. -/
def respondeIncumplimientoComisionArt449
    (aceptoEncargo ejecutoCompletamente tieneCausaLegal : Bool) : Bool :=
  aceptoEncargo && !ejecutoCompletamente && !tieneCausaLegal

/-- Art. 450 CCom: facultad de no ejecutar o suspender la comisión cuando falta o se agota la
    provisión de fondos requerida. -/
def puedeSuspenderPorFaltaProvisionArt450
    (requiereProvision provisionCompleta provisionParcialAgotada : Bool) : Bool :=
  requiereProvision && (!provisionCompleta || provisionParcialAgotada)

/-- Art. 451 CCom: examen en entrega-recepción y comunicación de deterioros o pérdidas dentro de
    `8` días; de lo contrario, se presume conformidad con factura o carta de porte. -/
def plazoAvisoDeterioroDiasArt451 : Dias := ⟨8⟩

def presumeConformidadConsignacionArt451
    (dejoConstanciaEnActo comunicoDentroDeDias : Dias) (avisoRealizado : Bool) : Bool :=
  !(dejoConstanciaEnActo.valor > 0 && avisoRealizado &&
    decide (comunicoDentroDeDias.valor ≤ plazoAvisoDeterioroDiasArt451.valor))

/-- Art. 452 CCom: responsabilidad del comisionista por pérdida o deterioro salvo caso fortuito o
    vicio propio de la cosa (considerando motivos de demora). -/
def comisionistaRespondePerdidaArt452
    (casoFortuitoSinCulpa vicioPropioCosa demoraImputableAComisionista : Bool) : Bool :=
  (!casoFortuitoSinCulpa && !vicioPropioCosa) || demoraImputableAComisionista

/-- Art. 453 CCom: comisionista se hace dueño y deudor del dinero y efectos al portador, asumiendo
    riesgos salvo convención en contrario. -/
def comisionistaAsumeRiesgoDineroArt453 (pactoEnContrario : Bool) : Bool :=
  !pactoEnContrario

/-- Art. 454 CCom: sujeción estricta a instrucciones; facultad de suspender por daño grave con aviso;
    prohibido obrar contra disposiciones expresas; prudencia como negocio propio en imprevistos o arbitrio. -/
def actuacionInstruccionesComisionValidaArt454
    (contraDisposicionExpresa riesgoDanoGrave avisoSuspension imprevistoSinConsulta procedioPrudencialmente : Bool) : Bool :=
  if contraDisposicionExpresa then false
  else if riesgoDanoGrave then avisoSuspension
  else if imprevistoSinConsulta then procedioPrudencialmente
  else true

/-- Art. 455 CCom: diligencia desde aceptación, suspensión prudente por riesgo imprevisto con aviso,
    y actuación conforme a usos y buena fe cuando no cabe consulta inmediata. -/
def suspensionPrudenteComisionValidaArt455
    (circunstanciaImprevistaRiesgosa comunicoParaNuevasInstrucciones procedioConformeUsosYBuenaFe : Bool) : Bool :=
  if circunstanciaImprevistaRiesgosa then comunicoParaNuevasInstrucciones
  else procedioConformeUsosYBuenaFe

/-- Art. 456 CCom: comunicación oportuna de noticias que puedan motivar modificación o revocación
    de instrucciones. -/
def cumpleDeberNoticiasComisionArt456 (comunicoOportunamenteNoticiasRelevantes : Bool) : Bool :=
  comunicoOportunamenteNoticiasRelevantes

/-- Art. 457 CCom: desempeño personal; responsabilidad por delegado sin autorización previa, o por
    delegar a persona notoriamente incapaz o insolvente sin designación expresa. -/
def comisionistaRespondePorDelegadoArt457
    (autorizacionPrevia personaDesignadaPorComitente delegadoNotoriamenteIncapazOInsolvente : Bool) : Bool :=
  if !autorizacionPrevia then true
  else !personaDesignadaPorComitente && delegadoNotoriamenteIncapazOInsolvente

/-- Art. 458 CCom: prohibición de representar intereses opuestos en un mismo negocio sin
    consentimiento expreso de los interesados. -/
def representacionInteresesOpuestosPermitidaArt458
    (interesesOpuestos consentimientoExpresoInteresados : Bool) : Bool :=
  !interesesOpuestos || consentimientoExpresoInteresados

/-- Art. 459 CCom: determinación supletoria de la fuente de retribución del comisionista
    (contrato -> usos/costumbre de plaza -> retribución razonable en mercado afín). -/
def determinarFuenteRemuneracionComisionArt459
    (pactadaEnContrato existenUsosPlaza : Bool) : FuenteRetribucionComisionArt459 :=
  if pactadaEnContrato then .acuerdoContractual
  else if existenUsosPlaza then .usoOCostumbrePlaza
  else .retribucionRazonableMercadoAfin

/-- Art. 460 CCom: obligaciones del comitente (pago, provisión e indemnización sin culpa del
    comisionista). -/
def comitenteDebeIndemnizarComisionistaArt460
    (danoPorCumplimiento culpaAtribuibleAComisionista : Bool) : Bool :=
  danoPorCumplimiento && !culpaAtribuibleAComisionista

/-- Art. 461 CCom: economías y ventajas obtenidas por cuenta ajena pertenecen y deben abonarse
    al comitente. -/
def economiasParaComitenteArt461 (negocioPorCuentaAjena : Bool) : Bool :=
  negocioPorCuentaAjena

/-- Art. 462 CCom: deberes al evacuar negociación: aviso inmediato, cuenta detallada y comprobada,
    y pago del saldo por medio designado o uso de plaza. -/
def cierreComisionCumplidoArt462
    (avisoInmediato cuentaDetalladaYComprobada pagoSaldo : Bool) : Bool :=
  avisoInmediato && cuentaDetalladaYComprobada && pagoSaldo

/-- Art. 463 CCom: intereses por retención indebida y sobre suplementos del comisionista salvo
    demora causada por no rendir oportunamente la cuenta. -/
def devengaInteresSuplementoArt463 (suplioFondos demoraPorNoRendirCuenta : Bool) : Bool :=
  suplioFondos && !demoraPorNoRendirCuenta

def debeInteresRetencionIndebidaArt463 (retuvoContraOrdenComitente : Bool) : Bool :=
  retuvoContraOrdenComitente

/-- Art. 464 CCom: privilegio y retención sobre mercaderías en poder, de tercero, aduana o tránsito
    con carta de porte; preferencia frente a acreedores excepto porteador por flete. -/
def subsistePrivilegioComisionistaArt464
    (enPoderODisposicion enTransitoConCartaPorte : Bool) : Bool :=
  enPoderODisposicion || enTransitoConCartaPorte

def tienePrelacionSobreComisionistaArt464 (esPorteadorPorPrecioTransporte : Bool) : Bool :=
  esPorteadorPorPrecioTransporte

/-- Art. 465 CCom: privilegio y retención sobre mercaderías compradas por cuenta del comitente
    mientras estén a disposición o no entregadas en almacenes del comitente con carta de porte. -/
def subsistePrivilegioCompraComisionistaArt465
    (enPoderODisposicion entregadaEnAlmacenComitente tieneCartaPorteExpedicion : Bool) : Bool :=
  enPoderODisposicion || (!entregadaEnAlmacenComitente && tieneCartaPorteExpedicion)

/-- Art. 466 CCom: sanción por cuenta disconforme con asientos, alteración de precios/condiciones
    o gastos supuestos/aumentados. -/
def incurreFalsedadCuentaComisionArt466
    (conformeAsientos alteroPreciosOCondiciones supusoOAumentoGastos : Bool) : Bool :=
  !conformeAsientos || alteroPreciosOCondiciones || supusoOAumentoGastos

/-- Art. 467 CCom: propiedad del comitente y transporte por su cuenta y riesgo salvo pacto en contrario. -/
def riesgoTransporteEsDelComitenteArt467 (convencionEnContrario : Bool) : Bool :=
  !convencionEnContrario

/-- Art. 468 CCom: venta urgente en almoneda para evitar próxima pérdida o deterioro sin tiempo para
    esperar disposiciones, dando cuenta sin dilación. -/
def procedeVentaUrgenteAlmonedaArt468
    (riesgoProximoDeterioroOPerdida tiempoParaEsperarOrdenes : Bool) : Bool :=
  riesgoProximoDeterioroOPerdida && !tiempoParaEsperarOrdenes

/-- Art. 469 CCom: deber de contramarca para especies iguales de distintos comitentes y prohibición
    de alterar marcas sin autorización expresa. -/
def manejoMarcasConsignacionValidoArt469
    (distintosComitentesMismaEspecie pusoContramarca alteroMarca autorizacionExpresa : Bool) : Bool :=
  (!distintosComitentesMismaEspecie || pusoContramarca) &&
  (!alteroMarca || autorizacionExpresa)

/-- Art. 470 CCom: préstamos, anticipaciones o ventas al fiado sin autorización permiten exigir el
    importe al comisionista, salvo cortos términos de uso de plaza al contado sin orden en contra. -/
def comisionistaRespondeFiadoArt470
    (autorizadoComitente cortoTerminoUsoPlazaAlContado ordenEnContrario : Bool) : Bool :=
  !autorizadoComitente && (!cortoTerminoUsoPlazaAlContado || ordenEnContrario)

/-- Art. 471 CCom: prohibición absoluta de vender a plazo a persona de insolvencia declarada o
    exponer al comitente a riesgo manifiesto. -/
def ventaAPlazoPermitidaArt471
    (autorizadoVenderPlazo insolvenciaDeclaradaComprador riesgoManifiesto : Bool) : Bool :=
  autorizadoVenderPlazo && !insolvenciaDeclaradaComprador && !riesgoManifiesto

/-- Art. 472 CCom: omisión del nombre de compradores a plazo en cuentas y avisos hace presumir
    venta al contado. -/
def ventaSeEntiendeAlContadoArt472 (expresoNombresCompradoresEnCuentasYAvisos : Bool) : Bool :=
  !expresoNombresCompradoresEnCuentasYAvisos

/-- Art. 473 CCom: deber de cobro al vencimiento; responde por omisión salvo que acredite uso
    oportuno de medios legales. -/
def respondeOmisionCobroArt473
    (creditoVencido cobroAlVencimiento acreditoMediosLegalesOportunos : Bool) : Bool :=
  creditoVencido && !cobroAlVencimiento && !acreditoMediosLegalesOportunos

/-- Art. 474 CCom: comisionista que percibe comisión de garantía responde del pago al vencimiento. -/
def garantizaPagoAlVencimientoArt474 (percibeComisionGarantia : Bool) : Bool :=
  percibeComisionGarantia

/-- Art. 475 CCom: distinción obligatoria en factura y libros mediante marcas y contramarcas en
    negociaciones conjuntas. -/
def distincionFacturaYLibrosValidaArt475
    (distintoOrigenEnMismaNegociacion distinguidoEnFacturaYLibros : Bool) : Bool :=
  !distintoOrigenEnMismaNegociacion || distinguidoEnFacturaYLibros

/-- Art. 476 CCom: reglas de imputación de entregas parciales cuando existen créditos de distintos
    comitentes o propios y ajenos. -/
def reglaImputacionPagoSinAnotacionArt476
    (tieneAnotacionEnAsientoYRecibo unicaOperacionMultiInteresados todosVencidosOTodosPorVencer : Bool) :
    ReglaImputacionPagoArt476 :=
  if tieneAnotacionEnAsientoYRecibo then .operacionAnotada
  else if unicaOperacionMultiInteresados then .prorrataUnicaOperacionMultiInteresados
  else if todosVencidosOTodosPorVencer then .prorrataDistintasOperacionesIgualVencimiento
  else .primeroVencidosYExcesoProporcionalNoVencidos

/-- Art. 477 CCom: revocación o modificación libre por el comitente; resultados previos a su cargo
    y deber de cancelar comisiones adeudadas. -/
def comitenteAsumeOperacionPrevioRevocatoriaArt477
    (ejecutadaAntesConocimientoRevocatoria : Bool) : Bool :=
  ejecutadaAntesConocimientoRevocatoria

/-- Art. 478 CCom: la comisión caduca por fallecimiento o inhabilidad del comisionista, pero no
    termina por muerte del comitente (revocable por herederos). -/
def comisionCaducaPorEventoArt478
    (falleceOInhabilitadoComisionista falleceComitente revocanHerederosComitente : Bool) : Bool :=
  falleceOInhabilitadoComisionista || (falleceComitente && revocanHerederosComitente)

/-- Art. 479 CCom: prescripción de `1` año para acciones recíprocas entre comitente y comisionista. -/
def prescripcionComisionAniosArt479 : Anios := ⟨1⟩

def accionComisionPrescritaArt479 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≥ prescripcionComisionAniosArt479.valor)

/-- Art. 482 CCom: exclusión del carácter de agente para representantes y personas con relación laboral. -/
def esAgenteMercantilArt482 (tieneRelacionLaboralOEsRepresentante : Bool) : Bool :=
  !tieneRelacionLaboralOEsRepresentante

/-- Art. 483 CCom: responsabilidad personal del agente por sus actuaciones y las de sus dependientes. -/
def agenteRespondePorActuacionArt483 (actuacionPropiaODeDependiente : Bool) : Bool :=
  actuacionPropiaODeDependiente

/-- Art. 484 CCom: facultad de concluir negocios requiere atribución expresa; subagente requiere
    autorización expresa del principal. -/
def agentePuedeConcluirArt484 (tieneAtribucionExpresa : Bool) : Bool :=
  tieneAtribucionExpresa

def subagenteAutorizadoArt484 (autorizacionExpresaPrincipal : Bool) : Bool :=
  autorizacionExpresaPrincipal

/-- Art. 485 CCom: exclusividad territorial, comisión en zona exclusiva solo si se acordó, y
    licitud del pacto de no competencia sujeto al Control del Poder de Mercado. -/
def comisionVentaDirectaZonaExclusivaArt485
    (zonaExclusiva acuerdoPagoComisionDirecta : Bool) : Bool :=
  zonaExclusiva && acuerdoPagoComisionDirecta

def pactoNoCompetenciaAgenteValidoArt485 (contravieneControlPoderMercado : Bool) : Bool :=
  !contravieneControlPoderMercado

/-- Art. 486 CCom: preferencia de ley especial (p. ej. turística) y aplicación supletoria de agencia. -/
def aplicaRegimenGeneralAgenciaArt486 (reguladoPorLeyEspecial : Bool) : Bool :=
  !reguladoPorLeyEspecial

/-- Art. 487 CCom: cumplimiento de deberes legales del agente (instrucciones sin perder
    independencia, diligencia, información, contabilidad independiente, reclamos, lealtad). -/
def cumpleObligacionesAgenteArt487
    (cumpleInstruccionesSinPerderIndep diligenciaProfesional contabilidadIndependiente comunicaInfoYReclamos sinCompetenciaDesleal : Bool) : Bool :=
  cumpleInstruccionesSinPerderIndep && diligenciaProfesional &&
  contabilidadIndependiente && comunicaInfoYReclamos && sinCompetenciaDesleal

/-- Art. 488 CCom: deber del principal de comunicar aceptación, rechazo o falta de ejecución dentro
    de `8` días. -/
def plazoRespuestaPrincipalAgenciaDiasArt488 : Dias := ⟨8⟩

def principalComunicaEnPlazoArt488 (diasDesdeComunicacion : Dias) : Bool :=
  decide (diasDesdeComunicacion.valor ≤ plazoRespuestaPrincipalAgenciaDiasArt488.valor)

/-- Art. 489 CCom: elementos obligatorios del contenido del contrato de agencia. -/
def contenidoMinimoAgenciaCompletoArt489
    (facultades duracion territorio formaYPeriodicidadRetribucion : Bool) : Bool :=
  facultades && duracion && territorio && formaYPeriodicidadRetribucion

/-- Art. 490 CCom: contrato escrito y registrado; su falta no es oponible a terceros de buena fe. -/
def agenciaOponibleATerceroBuenaFeArt490
    (contratoEscritoYRegistrado terceroDeBuenaFe : Bool) : Bool :=
  contratoEscritoYRegistrado || !terceroDeBuenaFe

/-- Art. 491 CCom: fuente de remuneración del agente (pacto -> usos de plaza -> razonable). -/
def fuenteRemuneracionAgenciaArt491
    (existeAcuerdo existenUsosComercioPlaza : Bool) : FuenteRemuneracionAgenciaArt491 :=
  if existeAcuerdo then .pactoFijoOVariableOMixto
  else if existenUsosComercioPlaza then .usoComercioPlaza
  else .retribucionRazonableCircunstancias

/-- Art. 492 CCom: devengo obligatorio cuando el acto concluye por intervención profesional del agente. -/
def agenteDevengaRemuneracionArt492 (concluidoPorIntervencionAgente : Bool) : Bool :=
  concluidoPorIntervencionAgente

/-- Art. 493 CCom: `50 %` (`5000` bps) de retribución por operaciones sin intervención del agente
    cuando tiene exclusividad de zona o grupo. -/
def porcentajeExclusividadAgenciaBpsArt493 : PuntosBase := ⟨5000⟩

def retribucionAgenteSinIntervencionArt493
    (exclusivo vigente : Bool) (retribucionCompleta : CentavosUSD) :
    CentavosUSD :=
  if exclusivo && vigente then ⟨aplicarPuntosBase retribucionCompleta.valor porcentajeExclusividadAgenciaBpsArt493⟩
  else ⟨0⟩

/-- Art. 494 CCom: derecho a retribución íntegra por causa imputable al principal, y proporcional
    en muerte o terminación sin culpa si llega a concretarse. -/
def porcentajeRetribucionAgenciaImputableBpsArt494
    (imputablePrincipal ejecucionParcialSinCulpaYConcretada : Bool) : PuntosBase :=
  if imputablePrincipal then ⟨10000⟩
  else if ejecucionParcialSinCulpaYConcretada then ⟨5000⟩
  else ⟨0⟩

/-- Art. 495 CCom: exigibilidad de pago en fecha contractual o al ejecutar el acto comercial. -/
def esExigiblePagoAgenciaArt495 (llegoFechaPactada ejecutoActoSinFechaPactada : Bool) : Bool :=
  llegoFechaPactada || ejecutoActoSinFechaPactada

/-- Art. 496 CCom: duración pactada; ausencia de plazo fijado presume tiempo indefinido. -/
def determinarDuracionAgenciaArt496 (fijoDuracionDeterminada : Bool) : TipoDuracionAgenciaArt496 :=
  if fijoDuracionDeterminada then .tiempoDeterminado else .tiempoIndefinido

/-- Art. 497 CCom: justas causas de terminación unilateral y procedencia de suspensión inmediata judicial. -/
def existeJustaCausaTerminacionAgenciaArt497
    (incumplimiento violacionLegal afectacionGrave quiebraOInsolvencia liquidacionActividades : Bool) : Bool :=
  incumplimiento || violacionLegal || afectacionGrave || quiebraOInsolvencia || liquidacionActividades

/-- Art. 498 CCom: cálculo de indemnización por terminación sin justa causa (promedio anual de
    utilidades multiplicado por años); nula si el principal termina por falta grave del agente. -/
def indemnizacionTerminacionAgenciaArt498
    (sinCausa graveAgente : Bool) (promedioAnualUtilidadesCentavos : CentavosUSD)
    (aniosDuracion : Anios) : CentavosUSD :=
  if graveAgente then ⟨0⟩
  else if sinCausa then ⟨promedioAnualUtilidadesCentavos.valor * aniosDuracion.valor⟩
  else ⟨0⟩

/-- Art. 499 CCom: a la terminación, subsiste el derecho a cobrar por contratos perfeccionados
    por gestión del agente aun sin concluir. -/
def agenteCobraContratosPerfeccionadosArt499 (perfeccionadoPorGestionAgente : Bool) : Bool :=
  perfeccionadoPorGestionAgente

/-- Art. 501 CCom: ejercicio del corretaje de bienes raíces exige habilitación legal como corredor
    de bienes raíces. -/
def habilitadoParaCorretajeInmobiliarioArt501
    (esBienRaiz tieneHabilitacionCorredorBienesRaices : Bool) : Bool :=
  !esBienRaiz || tieneHabilitacionCorredorBienesRaices

/-- Art. 502 CCom: representación restringida a corredores de bienes raíces, y de una sola parte
    salvo acuerdo expreso de ambas partes. -/
def representacionCorredorPermitidaArt502
    (esCorredorBienesRaices representaUnaSolaParte acuerdoDeAmbasPartes : Bool) : Bool :=
  esCorredorBienesRaices && (representaUnaSolaParte || acuerdoDeAmbasPartes)

/-- Art. 503 CCom: encargo escrito; personas jurídicas inmobiliarias deben actuar mediante
    corredores de bienes raíces habilitados. -/
def corredorInmobiliarioJuridicoValidoArt503
    (encargoEscrito intervieneCorredorHabilitado : Bool) : Bool :=
  encargoEscrito && intervieneCorredorHabilitado

/-- Art. 504 CCom: vencimiento del plazo escrito libera al cliente para desistir o contratar a otro
    si el incumplimiento no es imputable al cliente. -/
def clienteLibreTrasVencimientoPlazoArt504
    (plazoVencido incumplimientoImputableCliente : Bool) : Bool :=
  plazoVencido && !incumplimientoImputableCliente

/-- Art. 505 CCom: división en partes iguales entre corredores cuando falta convención y no puede
    establecerse quién concretó la negociación. -/
def honorarioPorCorredorCentavosArt505
    (totalHonorariosCentavos : CentavosUSD) (numCorredores : Nat) : CentavosUSD :=
  if numCorredores == 0 then ⟨0⟩
  else ⟨totalHonorariosCentavos.valor / numCorredores⟩

/-- Art. 506 CCom: facultad de incorporar encargos inmobiliarios en bolsas o listados múltiples
    salvo pacto en contrario. -/
def corredorPuedeCompartirEncargoArt506 (pactoEnContrario : Bool) : Bool :=
  !pactoEnContrario

/-- Art. 507 CCom: responsabilidad solidaria frente a terceros cuando intervienen dos o más corredores. -/
def responsabilidadSolidariaCorredoresArt507 (numCorredores : Nat) : Bool :=
  decide (numCorredores ≥ 2)

/-- Art. 508 CCom: prohibición de invadir competencia exclusiva y de vender o prometer inmuebles
    en planos sin fideicomiso o garantías económicas de terminación. -/
def actoCorredorPermitidoArt508
    (invadeCompetenciaExclusiva esVentaEnPlanos tieneFideicomisoGarantia : Bool) : Bool :=
  !invadeCompetenciaExclusiva && (!esVentaEnPlanos || tieneFideicomisoGarantia)

/-- Art. 509 CCom: retribución íntegra al celebrar negocio, o `50 %` (`5000` bps) si inició sin
    concluir o concluyó sin iniciar, salvo pacto en contrario. -/
def bpsRetribucionParcialCorredorArt509 : PuntosBase := ⟨5000⟩

def retribucionCorredorCentavosArt509
    (montoBaseCentavos : CentavosUSD) (inicioGestion concluyoGestion pactoDiferente : Bool) : CentavosUSD :=
  if inicioGestion && concluyoGestion then montoBaseCentavos
  else if (inicioGestion || concluyoGestion) && !pactoDiferente then
    ⟨aplicarPuntosBase montoBaseCentavos.valor bpsRetribucionParcialCorredorArt509⟩
  else if pactoDiferente && (inicioGestion || concluyoGestion) then montoBaseCentavos
  else ⟨0⟩

/-- Art. 510 CCom: derecho al abono de expensas aun sin celebración del negocio, salvo pacto en
    contrario o tratarse de corredores de seguros. -/
def corredorTieneDerechoExpensasArt510
    (esCorredorSeguros pactoEnContrario : Bool) : Bool :=
  !esCorredorSeguros && !pactoEnContrario

/-- Art. 511 CCom: devengo en condición suspensiva vs. resolutoria; subsistencia ante nulidad
    cuando el corredor ignoró la causal de invalidez. -/
def remuneracionCorredorBajoCondicionArt511
    (esSuspensiva condicionCumplida contratoNulo corredorIgnoroInvalidez : Bool) : Bool :=
  let condicionOk := !esSuspensiva || condicionCumplida
  let validezOk := !contratoNulo || corredorIgnoroInvalidez
  condicionOk && validezOk

/-- Art. 512 CCom: deber de comunicar a las partes circunstancias conocidas que influyan en el negocio. -/
def corredorCumpleDeberInformacionArt512 (comunicoCircunstanciasInfluyentesConocidas : Bool) : Bool :=
  comunicoCircunstanciasInfluyentesConocidas

/-- Art. 513 CCom: conservación de muestras mientras subsista controversia y registro completo en libros. -/
def corredorCumpleMuestrasYLibrosArt513
    (hayControversia conservoMuestras llevoRegistroCompletoLibros : Bool) : Bool :=
  (!hayControversia || conservoMuestras) && llevoRegistroCompletoLibros

/-- Art. 514 CCom: responsabilidad por daños ante quebrantamiento de deberes, buena fe o lealtad. -/
def corredorRespondeDanosLealtadArt514 (quebrantoDeberesBuenaFeOLealtad : Bool) : Bool :=
  quebrantoDeberesBuenaFeOLealtad

/-- Art. 515 CCom: responsabilidad por identidad, capacidad y perjuicios directos de incapaces. -/
def corredorRespondePorIncapazArt515 (contratoConPersonaIncapaz : Bool) : Bool :=
  contratoConPersonaIncapaz

/-- Art. 516 CCom: ausencia de garantía sobre cantidad/calidad salvo mala fe. -/
def corredorGarantizaCalidadCantidadArt516 (actuoMalaFe : Bool) : Bool :=
  actuoMalaFe

/-- Art. 517 CCom: prohibición de demandar precio o devolución a su nombre, salvo si obra como
    comisionista. -/
def corredorPuedeDemandarPrecioArt517 (obraComoComisionista : Bool) : Bool :=
  obraComoComisionista

/-- Art. 518 CCom: compatibilidad de ser mandatario del vendedor para recibir el precio. -/
def corredorPuedeRecibirComoMandatarioArt518 (esMandatarioDelVendedor : Bool) : Bool :=
  esMandatarioDelVendedor

/-- Art. 519 CCom: endoso con cláusula "valor recibido al contado" faculta recibir y liberar pago. -/
def pagoACorredorLiberaDeudorArt519 (endosoValorRecibidoAlContado : Bool) : Bool :=
  endosoValorRecibidoAlContado

/-- Art. 520 CCom: prescripción de `1` año para acciones de correduría desde conclusión (o desde
    inscripción registral en bienes inmuebles o derechos reales). -/
def prescripcionCorretajeAniosArt520 : Anios := ⟨1⟩

def accionCorretajePrescritaArt520
    (esInmuebleODerechoReal inscritoEnRegistro : Bool) (aniosDesdeHito : Anios) : Bool :=
  let hitoCumplido := !esInmuebleODerechoReal || inscritoEnRegistro
  hitoCumplido && decide (aniosDesdeHito.valor ≥ prescripcionCorretajeAniosArt520.valor)

/-- Art. 521 CCom: calidad legal de comerciantes o empresarios de comisionistas, agentes y corredores. -/
def sujetoTieneCalidadComercianteArt521 (esComisionistaAgenteOCorredor : Bool) : Bool :=
  esComisionistaAgenteOCorredor

/-- Art. 523 CCom: aplicación común supletoria salvo estipulación especial a distribución, franquicia
    y know-how. -/
def aplicaRegimenComunDistribucionArt523 (existeEstipulacionEspecial : Bool) : Bool :=
  !existeEstipulacionEspecial

/-- Art. 525 CCom: libertad de pacto sobre territorio, exclusividad, volúmenes y remuneración. -/
def clausulasDistribucionPermitidasArt525 (acordadasPorLasPartes : Bool) : Bool :=
  acordadasPorLasPartes

/-- Art. 526 CCom: sujeción de los contratos de distribución exclusiva a la ley de control del
    poder de mercado. -/
def distribucionExclusivaValidaArt526 (cumpleLeyControlPoderMercado : Bool) : Bool :=
  cumpleLeyControlPoderMercado

/-- Art. 527 CCom: comercialización directa o mediante red propia en zona geográfica determinada. -/
def comercializacionDistribuidorPermitidaArt527
    (dentroZonaDeterminada directaOPorRedPropiaAutorizada : Bool) : Bool :=
  dentroZonaDeterminada && directaOPorRedPropiaAutorizada

/-- Art. 528 CCom: exclusión del Código de Comercio para agencia o distribución con vínculo laboral. -/
def excluidoPorVinculoLaboralArt528 (tieneVinculacionLaboral : Bool) : Bool :=
  tieneVinculacionLaboral

/-- Art. 529 CCom: independencia económica y autonomía jurídica entre proveedor y distribuidor. -/
def mantieneAutonomiaDistribucionArt529
    (independenciaEconomica autonomiaJuridica : Bool) : Bool :=
  independenciaEconomica && autonomiaJuridica

/-- Art. 530 CCom: forma escrita y requisitos a–f; falta de c–f presume contrato si existen a y b;
    carga probatoria contra parte culpable de falta de formalización escrita. -/
def validezFormalDistribucionArt530
    (tieneIdentificacionPartesA describeObjetoNegocioB tieneClausulasCF : Bool) : Bool :=
  let _ := tieneClausulasCF
  tieneIdentificacionPartesA && describeObjetoNegocioB

/-- Art. 531 CCom: signos distintivos y propiedad intelectual en distribución pertenecen al principal
    salvo pacto en contrario. -/
def titularidadPrincipalPropiedadIntelectualArt531 (pactoEnContrario : Bool) : Bool :=
  !pactoEnContrario

/-- Art. 532 CCom: admisibilidad de pactos voluntarios afines a la naturaleza de la distribución. -/
def pactoAfinDistribucionValidoArt532 (afinConNaturalezaDistribucion : Bool) : Bool :=
  afinConNaturalezaDistribucion

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque05
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-428", categoria := .regla_determinista, resumen := "Plazo forzoso mínimo de 5 años en leasing de inmuebles y vida útil en demás bienes.", funcionesAsociadas := ["TipoBienLeasingArt428", "plazoForzosoMinInmueblesAniosArt428", "plazoForzosoLeasingValidoArt428"] }
  , { unidadId := "art-429", categoria := .regla_determinista, resumen := "Amortización del bien en el plazo forzoso y ganancia ocasional posterior.", funcionesAsociadas := ["CalificacionUtilidadPostAmortizacionArt429", "calificarUtilidadLeasingArt429"] }
  , { unidadId := "art-430", categoria := .regla_determinista, resumen := "Base imponible igual al valor residual al ejercer opción de compra.", funcionesAsociadas := ["baseImponibleOpcionCompraLeasingArt430"] }
  , { unidadId := "art-431", categoria := .regla_determinista, resumen := "Franquicias de importación en leasing y calidad de consignatario del arrendatario.", funcionesAsociadas := ["importacionLeasingValidaArt431"] }
  , { unidadId := "art-432", categoria := .regla_derrotable, resumen := "Exoneración de evicción y vicios salvo pacto; responsabilidad hasta culpa leve.", funcionesAsociadas := ["responsabilidadArrendadorLeasingArt432"] }
  , { unidadId := "art-433", categoria := .regla_determinista, resumen := "Recuperación inmediata del bien arrendado y apelación en efecto devolutivo.", funcionesAsociadas := ["procedeRecuperacionInmediataLeasingArt433"] }
  , { unidadId := "art-434", categoria := .regla_determinista, resumen := "Consentimiento para cesión y terminación por muerte o disolución del arrendatario.", funcionesAsociadas := ["cesionDerechosArrendatarioLeasingValidaArt434", "causalTerminacionLeasingArrendadorArt434"] }
  , { unidadId := "art-435", categoria := .regla_determinista, resumen := "Exclusión de bienes en leasing de la masa del concurso de acreedores.", funcionesAsociadas := ["bienesLeasingEntranMasaConcursoArt435"] }
  , { unidadId := "art-436", categoria := .regla_determinista, resumen := "Pago de renta en divisas condicionado a registro de crédito externo en BCE.", funcionesAsociadas := ["estipulacionRentaEnDivisasValidaArt436"] }
  , { unidadId := "art-437", categoria := .regla_determinista, resumen := "Exención de límites al capital social en préstamos nacionales para leasing.", funcionesAsociadas := ["prestamoLeasingSometidoALimiteCapitalArt437"] }
  , { unidadId := "art-438", categoria := .regla_determinista, resumen := "Obligación de seguro contra todo riesgo para bienes dados en leasing.", funcionesAsociadas := ["seguroObligatorioLeasingValidoArt438"] }
  , { unidadId := "art-439", categoria := .regla_determinista, resumen := "Inscripción registral obligatoria del contrato de leasing en cantón de conservación.", funcionesAsociadas := ["inscripcionLeasingValidaArt439"] }
  , { unidadId := "art-440", categoria := .regla_determinista, resumen := "Cobro registral sujeto a lo fijado por la autoridad competente.", funcionesAsociadas := ["cobroInscripcionLeasingValidoArt440"] }
  , { unidadId := "art-441", categoria := .definicion, resumen := "Definición de comisión mercantil, comitente y comisionista habitual.", funcionesAsociadas := ["RolParteComisionArt441"] }
  , { unidadId := "art-442", categoria := .regla_determinista, resumen := "Perfeccionamiento por aceptación o gestión y aviso inmediato ante negativa.", funcionesAsociadas := ["comisionPerfeccionadaArt442", "respondePorNoComunicarNegativaArt442"] }
  , { unidadId := "art-443", categoria := .regla_determinista, resumen := "Forma escrita y contenido mínimo obligatorio del contrato de comisión.", funcionesAsociadas := ["contratoComisionValidoArt443"] }
  , { unidadId := "art-444", categoria := .regla_determinista, resumen := "Obligación personal del comisionista y saneamiento a cargo del comitente.", funcionesAsociadas := ["comitenteRespondeSaneamientoArt444"] }
  , { unidadId := "art-445", categoria := .regla_determinista, resumen := "Inexistencia de acción directa recíproca entre comitente y tercero.", funcionesAsociadas := ["tieneAccionDirectaComitenteTerceroArt445"] }
  , { unidadId := "art-446", categoria := .regla_determinista, resumen := "Remisión al mandato civil si obra en nombre del comitente; onerosidad natural.", funcionesAsociadas := ["mandatoMercantilEsGratuitoPorNaturalezaArt446", "rigeMandatoCivilComisionArt446"] }
  , { unidadId := "art-447", categoria := .regla_determinista, resumen := "Aviso inmediato y medidas conservativas urgentes al rehusar la comisión.", funcionesAsociadas := ["obligacionRehuseComisionCumplidaArt447"] }
  , { unidadId := "art-448", categoria := .regla_determinista, resumen := "Depósito judicial y venta hasta cubrir lo erogado tras 48 horas sin instrucciones.", funcionesAsociadas := ["plazoInstruccionesRehuseHorasArt448", "puedeDepositarYVenderConsignacionArt448", "montoMaximoVentaConsignacionArt448"] }
  , { unidadId := "art-449", categoria := .regla_derrotable, resumen := "Deber de ejecutar y concluir la comisión aceptada salvo causa legal.", funcionesAsociadas := ["respondeIncumplimientoComisionArt449"] }
  , { unidadId := "art-450", categoria := .regla_determinista, resumen := "Suspensión legítima de la comisión mientras falte o se agote provisión de fondos.", funcionesAsociadas := ["puedeSuspenderPorFaltaProvisionArt450"] }
  , { unidadId := "art-451", categoria := .regla_determinista, resumen := "Examen en recepción y aviso de deterioros en plazo máximo de 8 días.", funcionesAsociadas := ["plazoAvisoDeterioroDiasArt451", "presumeConformidadConsignacionArt451"] }
  , { unidadId := "art-452", categoria := .regla_derrotable, resumen := "Responsabilidad por deterioro o pérdida salvo caso fortuito o vicio propio.", funcionesAsociadas := ["comisionistaRespondePerdidaArt452"] }
  , { unidadId := "art-453", categoria := .regla_derrotable, resumen := "Asunción de dominio, deuda y riesgo sobre dinero y efectos al portador.", funcionesAsociadas := ["comisionistaAsumeRiesgoDineroArt453"] }
  , { unidadId := "art-454", categoria := .regla_mixta, resumen := "Sujeción estricta a instrucciones, suspensión ante daño grave y prudencia en imprevistos.", funcionesAsociadas := ["actuacionInstruccionesComisionValidaArt454"] }
  , { unidadId := "art-455", categoria := .regla_mixta, resumen := "Diligencia, suspensión por riesgo imprevisto y actuación conforme a usos y buena fe.", funcionesAsociadas := ["suspensionPrudenteComisionValidaArt455"] }
  , { unidadId := "art-456", categoria := .regla_determinista, resumen := "Deber de comunicar noticias que induzcan a modificar o revocar instrucciones.", funcionesAsociadas := ["cumpleDeberNoticiasComisionArt456"] }
  , { unidadId := "art-457", categoria := .regla_derrotable, resumen := "Desempeño personal y responsabilidad por delegación no autorizada o a incapaz/insolvente.", funcionesAsociadas := ["comisionistaRespondePorDelegadoArt457"] }
  , { unidadId := "art-458", categoria := .regla_derrotable, resumen := "Prohibición de representar intereses opuestos sin consentimiento expreso.", funcionesAsociadas := ["representacionInteresesOpuestosPermitidaArt458"] }
  , { unidadId := "art-459", categoria := .regla_mixta, resumen := "Prelación de fuentes para fijar la remuneración del comisionista.", funcionesAsociadas := ["FuenteRetribucionComisionArt459", "determinarFuenteRemuneracionComisionArt459"] }
  , { unidadId := "art-460", categoria := .regla_determinista, resumen := "Obligaciones del comitente de pago, provisión e indemnización sin culpa.", funcionesAsociadas := ["comitenteDebeIndemnizarComisionistaArt460"] }
  , { unidadId := "art-461", categoria := .regla_determinista, resumen := "Abono obligatorio al comitente de economías y ventajas obtenidas.", funcionesAsociadas := ["economiasParaComitenteArt461"] }
  , { unidadId := "art-462", categoria := .regla_determinista, resumen := "Aviso inmediato, rendición de cuenta comprobada y pago de saldo al concluir.", funcionesAsociadas := ["cierreComisionCumplidoArt462"] }
  , { unidadId := "art-463", categoria := .regla_derrotable, resumen := "Intereses por retención indebida y sobre suplementos salvo demora imputable.", funcionesAsociadas := ["devengaInteresSuplementoArt463", "debeInteresRetencionIndebidaArt463"] }
  , { unidadId := "art-464", categoria := .regla_determinista, resumen := "Privilegio y retención sobre mercaderías consignadas salvo porteador.", funcionesAsociadas := ["subsistePrivilegioComisionistaArt464", "tienePrelacionSobreComisionistaArt464"] }
  , { unidadId := "art-465", categoria := .regla_determinista, resumen := "Privilegio y retención sobre mercaderías compradas por cuenta del comitente.", funcionesAsociadas := ["subsistePrivilegioCompraComisionistaArt465"] }
  , { unidadId := "art-466", categoria := .regla_determinista, resumen := "Sanción por disconformidad contable, alteración de precios o gastos supuestos.", funcionesAsociadas := ["incurreFalsedadCuentaComisionArt466"] }
  , { unidadId := "art-467", categoria := .regla_derrotable, resumen := "Propiedad y riesgo de transporte a cargo del comitente salvo pacto en contrario.", funcionesAsociadas := ["riesgoTransporteEsDelComitenteArt467"] }
  , { unidadId := "art-468", categoria := .regla_determinista, resumen := "Venta urgente en almoneda para evitar pérdida o deterioro inminente.", funcionesAsociadas := ["procedeVentaUrgenteAlmonedaArt468"] }
  , { unidadId := "art-469", categoria := .regla_determinista, resumen := "Uso de contramarcas y prohibición de alterar marcas sin autorización.", funcionesAsociadas := ["manejoMarcasConsignacionValidoArt469"] }
  , { unidadId := "art-470", categoria := .regla_derrotable, resumen := "Responsabilidad por fiado sin autorización salvo uso de plaza al contado.", funcionesAsociadas := ["comisionistaRespondeFiadoArt470"] }
  , { unidadId := "art-471", categoria := .regla_determinista, resumen := "Prohibición de vender a plazo a insolvente declarado o con riesgo manifiesto.", funcionesAsociadas := ["ventaAPlazoPermitidaArt471"] }
  , { unidadId := "art-472", categoria := .regla_determinista, resumen := "Presunción de venta al contado si se omite nombre de compradores a plazo.", funcionesAsociadas := ["ventaSeEntiendeAlContadoArt472"] }
  , { unidadId := "art-473", categoria := .regla_derrotable, resumen := "Obligación de cobro al vencimiento salvo acreditación de medios legales oportunos.", funcionesAsociadas := ["respondeOmisionCobroArt473"] }
  , { unidadId := "art-474", categoria := .regla_determinista, resumen := "Responsabilidad de abono al vencimiento por percepción de comisión de garantía.", funcionesAsociadas := ["garantizaPagoAlVencimientoArt474"] }
  , { unidadId := "art-475", categoria := .regla_determinista, resumen := "Distinción en factura y libros mediante marcas en negociaciones conjuntas.", funcionesAsociadas := ["distincionFacturaYLibrosValidaArt475"] }
  , { unidadId := "art-476", categoria := .regla_determinista, resumen := "Reglas supletorias de imputación a prorrata y prelación de vencidos en pagos.", funcionesAsociadas := ["ReglaImputacionPagoArt476", "reglaImputacionPagoSinAnotacionArt476"] }
  , { unidadId := "art-477", categoria := .regla_determinista, resumen := "Facultad de revocación o modificación por el comitente y cancelación de adeudos.", funcionesAsociadas := ["comitenteAsumeOperacionPrevioRevocatoriaArt477"] }
  , { unidadId := "art-478", categoria := .regla_determinista, resumen := "Caducidad por fallecimiento o inhabilidad del comisionista y continuidad ante muerte del comitente.", funcionesAsociadas := ["comisionCaducaPorEventoArt478"] }
  , { unidadId := "art-479", categoria := .regla_determinista, resumen := "Prescripción anual (1 año) para reclamaciones recíprocas de comisión.", funcionesAsociadas := ["prescripcionComisionAniosArt479", "accionComisionPrescritaArt479"] }
  , { unidadId := "art-480", categoria := .no_operativa, resumen := "Remisión supletoria pura al Código Civil sobre mandato.", funcionesAsociadas := [] }
  , { unidadId := "art-481", categoria := .definicion, resumen := "Definición del contrato de agencia comercial estable y sin asunción de riesgo.", funcionesAsociadas := ["ModalidadContratoAgenciaArt481"] }
  , { unidadId := "art-482", categoria := .regla_determinista, resumen := "Exclusión de representantes y dependientes laborales de la noción de agente.", funcionesAsociadas := ["esAgenteMercantilArt482"] }
  , { unidadId := "art-483", categoria := .regla_determinista, resumen := "Actuación directa o por dependientes y responsabilidad personal del agente.", funcionesAsociadas := ["agenteRespondePorActuacionArt483"] }
  , { unidadId := "art-484", categoria := .regla_determinista, resumen := "Atribución expresa para concluir negocios y autorización expresa para subagente.", funcionesAsociadas := ["agentePuedeConcluirArt484", "subagenteAutorizadoArt484"] }
  , { unidadId := "art-485", categoria := .regla_derrotable, resumen := "Exclusividad territorial, comisión directa pactada y pacto lícito de no competencia.", funcionesAsociadas := ["comisionVentaDirectaZonaExclusivaArt485", "pactoNoCompetenciaAgenteValidoArt485"] }
  , { unidadId := "art-486", categoria := .regla_derrotable, resumen := "Preferencia normativa de leyes especiales para agencias turísticas y otras.", funcionesAsociadas := ["aplicaRegimenGeneralAgenciaArt486"] }
  , { unidadId := "art-487", categoria := .regla_determinista, resumen := "Obligaciones legales del agente mercantil (independencia, diligencia, libros, lealtad).", funcionesAsociadas := ["cumpleObligacionesAgenteArt487"] }
  , { unidadId := "art-488", categoria := .regla_determinista, resumen := "Obligaciones del principal y plazo máximo de 8 días para comunicar aceptación o rechazo.", funcionesAsociadas := ["plazoRespuestaPrincipalAgenciaDiasArt488", "principalComunicaEnPlazoArt488"] }
  , { unidadId := "art-489", categoria := .regla_determinista, resumen := "Contenido mínimo del contrato de agencia (facultades, duración, territorio, pago).", funcionesAsociadas := ["contenidoMinimoAgenciaCompletoArt489"] }
  , { unidadId := "art-490", categoria := .regla_determinista, resumen := "Forma escrita, registro publicitario e inoponibilidad a terceros de buena fe.", funcionesAsociadas := ["agenciaOponibleATerceroBuenaFeArt490"] }
  , { unidadId := "art-491", categoria := .regla_mixta, resumen := "Fuentes supletorias para determinar la remuneración del agente.", funcionesAsociadas := ["FuenteRemuneracionAgenciaArt491", "fuenteRemuneracionAgenciaArt491"] }
  , { unidadId := "art-492", categoria := .regla_determinista, resumen := "Devengo necesario de remuneración por operación concluida mediante intervención.", funcionesAsociadas := ["agenteDevengaRemuneracionArt492"] }
  , { unidadId := "art-493", categoria := .regla_determinista, resumen := "Retribución del 50 % sin intervención del agente en zona o grupo exclusivo.", funcionesAsociadas := ["porcentajeExclusividadAgenciaBpsArt493", "retribucionAgenteSinIntervencionArt493"] }
  , { unidadId := "art-494", categoria := .regla_determinista, resumen := "Retribución íntegra por causa imputable al principal y proporcional por muerte sin culpa.", funcionesAsociadas := ["porcentajeRetribucionAgenciaImputableBpsArt494"] }
  , { unidadId := "art-495", categoria := .regla_determinista, resumen := "Oportunidad de pago pactada o al momento de ejecución del acto mercantil.", funcionesAsociadas := ["esExigiblePagoAgenciaArt495"] }
  , { unidadId := "art-496", categoria := .regla_determinista, resumen := "Presunción de contrato de agencia por tiempo indefinido ante falta de plazo.", funcionesAsociadas := ["TipoDuracionAgenciaArt496", "determinarDuracionAgenciaArt496"] }
  , { unidadId := "art-497", categoria := .regla_determinista, resumen := "Justas causas de terminación unilateral y suspensión judicial inmediata.", funcionesAsociadas := ["existeJustaCausaTerminacionAgenciaArt497"] }
  , { unidadId := "art-498", categoria := .regla_determinista, resumen := "Indemnización por terminación sin justa causa y pérdida por falta grave del agente.", funcionesAsociadas := ["indemnizacionTerminacionAgenciaArt498"] }
  , { unidadId := "art-499", categoria := .regla_determinista, resumen := "Cancelación pendiente por contratos perfeccionados tras terminación de agencia.", funcionesAsociadas := ["agenteCobraContratosPerfeccionadosArt499"] }
  , { unidadId := "art-500", categoria := .definicion, resumen := "Distinción entre agente mercantil por cuenta propia y agente laboral.", funcionesAsociadas := ["CriterioDiferenciacionAgenteArt500"] }
  , { unidadId := "art-501", categoria := .regla_mixta, resumen := "Definición de corretaje y exigencia de habilitación en bienes raíces.", funcionesAsociadas := ["habilitadoParaCorretajeInmobiliarioArt501"] }
  , { unidadId := "art-502", categoria := .regla_derrotable, resumen := "Representación exclusiva de corredores de bienes raíces y restricción bilateral.", funcionesAsociadas := ["representacionCorredorPermitidaArt502"] }
  , { unidadId := "art-503", categoria := .regla_determinista, resumen := "Encargo escrito e intervención de corredores habilitados en personas jurídicas.", funcionesAsociadas := ["corredorInmobiliarioJuridicoValidoArt503"] }
  , { unidadId := "art-504", categoria := .regla_derrotable, resumen := "Libertad del cliente tras vencimiento de plazo sin culpa propia.", funcionesAsociadas := ["clienteLibreTrasVencimientoPlazoArt504"] }
  , { unidadId := "art-505", categoria := .regla_determinista, resumen := "División equitativa de honorarios entre varios corredores a falta de pacto y prueba.", funcionesAsociadas := ["honorarioPorCorredorCentavosArt505"] }
  , { unidadId := "art-506", categoria := .regla_derrotable, resumen := "Responsabilidad por dependientes e incorporación a bolsas inmobiliarias salvo pacto.", funcionesAsociadas := ["corredorPuedeCompartirEncargoArt506"] }
  , { unidadId := "art-507", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de dos o más corredores frente a terceros.", funcionesAsociadas := ["responsabilidadSolidariaCorredoresArt507"] }
  , { unidadId := "art-508", categoria := .regla_determinista, resumen := "Prohibiciones de invadir competencias exclusivas y vender en planos sin fideicomiso.", funcionesAsociadas := ["actoCorredorPermitidoArt508"] }
  , { unidadId := "art-509", categoria := .regla_mixta, resumen := "Retribución íntegra o del 50 % por gestión parcial y distribución entre varios corredores.", funcionesAsociadas := ["bpsRetribucionParcialCorredorArt509", "retribucionCorredorCentavosArt509"] }
  , { unidadId := "art-510", categoria := .regla_derrotable, resumen := "Reembolso de expensas aun sin cierre salvo pacto o corretaje de seguros.", funcionesAsociadas := ["corredorTieneDerechoExpensasArt510"] }
  , { unidadId := "art-511", categoria := .regla_derrotable, resumen := "Devengo bajo condición suspensiva/resolutoria e inocuidad de nulidad ignorada.", funcionesAsociadas := ["remuneracionCorredorBajoCondicionArt511"] }
  , { unidadId := "art-512", categoria := .regla_determinista, resumen := "Deber del corredor de comunicar circunstancias conocidas influyentes.", funcionesAsociadas := ["corredorCumpleDeberInformacionArt512"] }
  , { unidadId := "art-513", categoria := .regla_determinista, resumen := "Conservación de muestras en controversia y asiento obligatorio en libros.", funcionesAsociadas := ["corredorCumpleMuestrasYLibrosArt513"] }
  , { unidadId := "art-514", categoria := .regla_determinista, resumen := "Responsabilidad por daños ante quebrantamiento de deberes, buena fe o lealtad.", funcionesAsociadas := ["corredorRespondeDanosLealtadArt514"] }
  , { unidadId := "art-515", categoria := .regla_determinista, resumen := "Responsabilidad del corredor por identidad y capacidad de contratantes.", funcionesAsociadas := ["corredorRespondePorIncapazArt515"] }
  , { unidadId := "art-516", categoria := .regla_derrotable, resumen := "Exención de garantía sobre cantidad o calidad salvo mala fe.", funcionesAsociadas := ["corredorGarantizaCalidadCantidadArt516"] }
  , { unidadId := "art-517", categoria := .regla_derrotable, resumen := "Prohibición de demandar precio a nombre propio salvo actuación como comisionista.", funcionesAsociadas := ["corredorPuedeDemandarPrecioArt517"] }
  , { unidadId := "art-518", categoria := .regla_determinista, resumen := "Habilitación para actuar como mandatario del vendedor y percibir el precio.", funcionesAsociadas := ["corredorPuedeRecibirComoMandatarioArt518"] }
  , { unidadId := "art-519", categoria := .regla_determinista, resumen := "Efecto liberatorio de entrega de precio ante endoso valor recibido al contado.", funcionesAsociadas := ["pagoACorredorLiberaDeudorArt519"] }
  , { unidadId := "art-520", categoria := .regla_determinista, resumen := "Prescripción de 1 año en acciones de correduría desde conclusión o inscripción.", funcionesAsociadas := ["prescripcionCorretajeAniosArt520", "accionCorretajePrescritaArt520"] }
  , { unidadId := "art-521", categoria := .definicion, resumen := "Reconocimiento de calidad de comerciantes o empresarios a comisionistas, agentes y corredores.", funcionesAsociadas := ["sujetoTieneCalidadComercianteArt521"] }
  , { unidadId := "art-522", categoria := .definicion, resumen := "Definición general de los sistemas de distribución de productos o servicios.", funcionesAsociadas := ["SujetoSistemaDistribucionArt522"] }
  , { unidadId := "art-523", categoria := .regla_derrotable, resumen := "Aplicación común supletoria a distribución, franquicia y know-how salvo estipulación especial.", funcionesAsociadas := ["aplicaRegimenComunDistribucionArt523"] }
  , { unidadId := "art-524", categoria := .definicion, resumen := "Definición de contrato de distribución o concesión mercantil independiente.", funcionesAsociadas := ["NaturalezaDistribucionArt524"] }
  , { unidadId := "art-525", categoria := .regla_determinista, resumen := "Libertad de configuración contractual de territorio, exclusividad y volúmenes.", funcionesAsociadas := ["clausulasDistribucionPermitidasArt525"] }
  , { unidadId := "art-526", categoria := .regla_determinista, resumen := "Sujeción de acuerdos de distribución exclusiva a la ley de control del poder de mercado.", funcionesAsociadas := ["distribucionExclusivaValidaArt526"] }
  , { unidadId := "art-527", categoria := .regla_determinista, resumen := "Autorización de comercialización directa o por red propia en zona geográfica determinada.", funcionesAsociadas := ["comercializacionDistribuidorPermitidaArt527"] }
  , { unidadId := "art-528", categoria := .regla_determinista, resumen := "Exclusión del Código de Comercio para agencia y distribución con relación laboral.", funcionesAsociadas := ["excluidoPorVinculoLaboralArt528"] }
  , { unidadId := "art-529", categoria := .regla_determinista, resumen := "Independencia económica y autonomía jurídica de proveedor y distribuidor.", funcionesAsociadas := ["mantieneAutonomiaDistribucionArt529"] }
  , { unidadId := "art-530", categoria := .regla_mixta, resumen := "Forma escrita, requisitos esenciales (a-b), presunción legal (c-f) y carga probatoria.", funcionesAsociadas := ["validezFormalDistribucionArt530"] }
  , { unidadId := "art-531", categoria := .regla_derrotable, resumen := "Pactos facultativos de delegación, exclusividad y titularidad de propiedad intelectual.", funcionesAsociadas := ["titularidadPrincipalPropiedadIntelectualArt531"] }
  , { unidadId := "art-532", categoria := .regla_determinista, resumen := "Libertad de pactos voluntarios afines con la naturaleza del contrato de distribución.", funcionesAsociadas := ["pactoAfinDistribucionValidoArt532"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ccom_b5_leasing_inmuebles_minimo_5_anios_art428 :
    ∀ (a v : Anios),
      a.valor < 5 →
      plazoForzosoLeasingValidoArt428 .inmueble a v = false := by
  intro a v ha
  unfold plazoForzosoLeasingValidoArt428 plazoForzosoMinInmueblesAniosArt428
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_ccom_b5_bienes_leasing_excluidos_masa_concurso_art435 :
    bienesLeasingEntranMasaConcursoArt435 true = false := by
  rfl

theorem thm_ccom_b5_mandato_mercantil_no_gratuito_art446 :
    mandatoMercantilEsGratuitoPorNaturalezaArt446 = false := by
  rfl

theorem thm_ccom_b5_venta_consignacion_acotada_erogado_art448 :
    ∀ (v e : CentavosUSD),
      (montoMaximoVentaConsignacionArt448 v e).valor ≤ e.valor ∧
      (montoMaximoVentaConsignacionArt448 v e).valor ≤ v.valor := by
  intro v e
  unfold montoMaximoVentaConsignacionArt448
  exact ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

theorem thm_ccom_b5_agencia_exclusiva_mitad_sin_intervencion_art493 :
    ∀ (tv : CentavosUSD),
      (retribucionAgenteSinIntervencionArt493 true true tv).valor =
      (tv.valor * 5000) / 10000 := by
  intro tv
  rfl

theorem thm_ccom_b5_agente_terminado_por_falta_grave_sin_indemnizacion_art498 :
    ∀ (s1 : CentavosUSD) (b : Bool) (a : Anios),
      indemnizacionTerminacionAgenciaArt498 b true s1 a = ⟨0⟩ := by
  intro s1 b a
  rfl

theorem thm_ccom_b5_corretaje_inmobiliario_exige_habilitacion_art501 :
    habilitadoParaCorretajeInmobiliarioArt501 true false = false := by
  rfl

theorem thm_ccom_b5_prescripcion_comision_y_corretaje_anual_art479_520 :
    prescripcionComisionAniosArt479 = ⟨1⟩ ∧
    prescripcionCorretajeAniosArt520 = ⟨1⟩ := by
  exact ⟨rfl, rfl⟩

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    plazoForzosoLeasingValidoArt428 .inmueble ⟨4⟩ ⟨10⟩ = false ∧
    plazoForzosoLeasingValidoArt428 .inmueble ⟨5⟩ ⟨10⟩ = true ∧
    plazoForzosoLeasingValidoArt428 .inmueble ⟨6⟩ ⟨10⟩ = true ∧
    plazoForzosoLeasingValidoArt428 .otroBien ⟨3⟩ ⟨3⟩ = true ∧
    plazoForzosoLeasingValidoArt428 .otroBien ⟨2⟩ ⟨3⟩ = false ∧
    calificarUtilidadLeasingArt429 true true = .gananciaOcasionalDeCapital ∧
    calificarUtilidadLeasingArt429 true false = .rentaOrdinariaEnAmortizacion ∧
    baseImponibleOpcionCompraLeasingArt430 true ⟨50000⟩ = ⟨50000⟩ ∧
    baseImponibleOpcionCompraLeasingArt430 false ⟨50000⟩ = ⟨0⟩ ∧
    importacionLeasingValidaArt431 true true = true ∧
    importacionLeasingValidaArt431 true false = false ∧
    responsabilidadArrendadorLeasingArt432 false true false = false ∧
    responsabilidadArrendadorLeasingArt432 true true false = true ∧
    responsabilidadArrendadorLeasingArt432 false false true = true ∧
    procedeRecuperacionInmediataLeasingArt433 true true true true = true ∧
    procedeRecuperacionInmediataLeasingArt433 true true false true = false ∧
    cesionDerechosArrendatarioLeasingValidaArt434 true = true ∧
    cesionDerechosArrendatarioLeasingValidaArt434 false = false ∧
    causalTerminacionLeasingArrendadorArt434 true = true ∧
    causalTerminacionLeasingArrendadorArt434 false = false ∧
    bienesLeasingEntranMasaConcursoArt435 false = true ∧
    estipulacionRentaEnDivisasValidaArt436 true true = true ∧
    estipulacionRentaEnDivisasValidaArt436 true false = false ∧
    prestamoLeasingSometidoALimiteCapitalArt437 true = false ∧
    prestamoLeasingSometidoALimiteCapitalArt437 false = true ∧
    seguroObligatorioLeasingValidoArt438 true = true ∧
    seguroObligatorioLeasingValidoArt438 false = false ∧
    inscripcionLeasingValidaArt439 true = true ∧
    inscripcionLeasingValidaArt439 false = false ∧
    cobroInscripcionLeasingValidoArt440 true = true ∧
    cobroInscripcionLeasingValidoArt440 false = false := by
  decide

example :
    RolParteComisionArt441.comitente ≠ RolParteComisionArt441.comisionista ∧
    comisionPerfeccionadaArt442 false true = true ∧
    comisionPerfeccionadaArt442 false false = false ∧
    respondePorNoComunicarNegativaArt442 false false = true ∧
    respondePorNoComunicarNegativaArt442 false true = false ∧
    contratoComisionValidoArt443 true true true true true = true ∧
    contratoComisionValidoArt443 false true true true true = false ∧
    comitenteRespondeSaneamientoArt444 false = true ∧
    comitenteRespondeSaneamientoArt444 true = false ∧
    tieneAccionDirectaComitenteTerceroArt445 true = false ∧
    tieneAccionDirectaComitenteTerceroArt445 false = true ∧
    rigeMandatoCivilComisionArt446 true = true ∧
    rigeMandatoCivilComisionArt446 false = false ∧
    obligacionRehuseComisionCumplidaArt447 true true = true ∧
    obligacionRehuseComisionCumplidaArt447 true false = false ∧
    puedeDepositarYVenderConsignacionArt448 ⟨1⟩ ⟨0⟩ ⟨47⟩ = false ∧
    puedeDepositarYVenderConsignacionArt448 ⟨1⟩ ⟨0⟩ ⟨48⟩ = false ∧
    puedeDepositarYVenderConsignacionArt448 ⟨1⟩ ⟨0⟩ ⟨49⟩ = true ∧
    montoMaximoVentaConsignacionArt448 ⟨1000⟩ ⟨600⟩ = ⟨600⟩ ∧
    respondeIncumplimientoComisionArt449 true false false = true ∧
    respondeIncumplimientoComisionArt449 true false true = false ∧
    puedeSuspenderPorFaltaProvisionArt450 true false false = true ∧
    puedeSuspenderPorFaltaProvisionArt450 true true false = false ∧
    presumeConformidadConsignacionArt451 ⟨1⟩ ⟨7⟩ true = false ∧
    presumeConformidadConsignacionArt451 ⟨1⟩ ⟨8⟩ true = false ∧
    presumeConformidadConsignacionArt451 ⟨1⟩ ⟨9⟩ true = true ∧
    comisionistaRespondePerdidaArt452 false false false = true ∧
    comisionistaRespondePerdidaArt452 true false false = false ∧
    comisionistaAsumeRiesgoDineroArt453 false = true ∧
    comisionistaAsumeRiesgoDineroArt453 true = false := by
  decide

example :
    actuacionInstruccionesComisionValidaArt454 true false false false false = false ∧
    actuacionInstruccionesComisionValidaArt454 false true true false false = true ∧
    suspensionPrudenteComisionValidaArt455 true true false = true ∧
    suspensionPrudenteComisionValidaArt455 true false false = false ∧
    cumpleDeberNoticiasComisionArt456 true = true ∧
    cumpleDeberNoticiasComisionArt456 false = false ∧
    comisionistaRespondePorDelegadoArt457 false false false = true ∧
    comisionistaRespondePorDelegadoArt457 true false false = false ∧
    comisionistaRespondePorDelegadoArt457 true false true = true ∧
    representacionInteresesOpuestosPermitidaArt458 true false = false ∧
    representacionInteresesOpuestosPermitidaArt458 true true = true ∧
    determinarFuenteRemuneracionComisionArt459 true false = .acuerdoContractual ∧
    determinarFuenteRemuneracionComisionArt459 false true = .usoOCostumbrePlaza ∧
    determinarFuenteRemuneracionComisionArt459 false false = .retribucionRazonableMercadoAfin ∧
    comitenteDebeIndemnizarComisionistaArt460 true false = true ∧
    comitenteDebeIndemnizarComisionistaArt460 true true = false ∧
    economiasParaComitenteArt461 true = true ∧
    economiasParaComitenteArt461 false = false ∧
    cierreComisionCumplidoArt462 true true true = true ∧
    cierreComisionCumplidoArt462 true false true = false ∧
    devengaInteresSuplementoArt463 true false = true ∧
    devengaInteresSuplementoArt463 true true = false ∧
    debeInteresRetencionIndebidaArt463 true = true ∧
    debeInteresRetencionIndebidaArt463 false = false ∧
    subsistePrivilegioComisionistaArt464 true false = true ∧
    subsistePrivilegioComisionistaArt464 false false = false ∧
    tienePrelacionSobreComisionistaArt464 true = true ∧
    tienePrelacionSobreComisionistaArt464 false = false ∧
    subsistePrivilegioCompraComisionistaArt465 false false true = true ∧
    subsistePrivilegioCompraComisionistaArt465 false true true = false := by
  decide

example :
    incurreFalsedadCuentaComisionArt466 false false false = true ∧
    incurreFalsedadCuentaComisionArt466 true false false = false ∧
    riesgoTransporteEsDelComitenteArt467 false = true ∧
    riesgoTransporteEsDelComitenteArt467 true = false ∧
    procedeVentaUrgenteAlmonedaArt468 true false = true ∧
    procedeVentaUrgenteAlmonedaArt468 true true = false ∧
    manejoMarcasConsignacionValidoArt469 true true false false = true ∧
    manejoMarcasConsignacionValidoArt469 true false false false = false ∧
    comisionistaRespondeFiadoArt470 false true false = false ∧
    comisionistaRespondeFiadoArt470 false true true = true ∧
    ventaAPlazoPermitidaArt471 true false false = true ∧
    ventaAPlazoPermitidaArt471 true true false = false ∧
    ventaSeEntiendeAlContadoArt472 false = true ∧
    ventaSeEntiendeAlContadoArt472 true = false ∧
    respondeOmisionCobroArt473 true false false = true ∧
    respondeOmisionCobroArt473 true false true = false ∧
    garantizaPagoAlVencimientoArt474 true = true ∧
    garantizaPagoAlVencimientoArt474 false = false ∧
    distincionFacturaYLibrosValidaArt475 true true = true ∧
    distincionFacturaYLibrosValidaArt475 true false = false ∧
    reglaImputacionPagoSinAnotacionArt476 true false false = .operacionAnotada ∧
    reglaImputacionPagoSinAnotacionArt476 false false false = .primeroVencidosYExcesoProporcionalNoVencidos ∧
    comitenteAsumeOperacionPrevioRevocatoriaArt477 true = true ∧
    comitenteAsumeOperacionPrevioRevocatoriaArt477 false = false ∧
    comisionCaducaPorEventoArt478 true false false = true ∧
    comisionCaducaPorEventoArt478 false true false = false ∧
    accionComisionPrescritaArt479 ⟨0⟩ = false ∧
    accionComisionPrescritaArt479 ⟨1⟩ = true ∧
    accionComisionPrescritaArt479 ⟨2⟩ = true := by
  decide

example :
    ModalidadContratoAgenciaArt481.promoverYExplotar ≠ ModalidadContratoAgenciaArt481.promoverExplotarYConcluirConFacultad ∧
    esAgenteMercantilArt482 false = true ∧
    esAgenteMercantilArt482 true = false ∧
    agenteRespondePorActuacionArt483 true = true ∧
    agenteRespondePorActuacionArt483 false = false ∧
    agentePuedeConcluirArt484 true = true ∧
    agentePuedeConcluirArt484 false = false ∧
    subagenteAutorizadoArt484 true = true ∧
    subagenteAutorizadoArt484 false = false ∧
    comisionVentaDirectaZonaExclusivaArt485 true true = true ∧
    comisionVentaDirectaZonaExclusivaArt485 true false = false ∧
    pactoNoCompetenciaAgenteValidoArt485 false = true ∧
    pactoNoCompetenciaAgenteValidoArt485 true = false ∧
    aplicaRegimenGeneralAgenciaArt486 false = true ∧
    aplicaRegimenGeneralAgenciaArt486 true = false ∧
    cumpleObligacionesAgenteArt487 true true true true true = true ∧
    cumpleObligacionesAgenteArt487 false true true true true = false ∧
    principalComunicaEnPlazoArt488 ⟨7⟩ = true ∧
    principalComunicaEnPlazoArt488 ⟨8⟩ = true ∧
    principalComunicaEnPlazoArt488 ⟨9⟩ = false ∧
    contenidoMinimoAgenciaCompletoArt489 true true true true = true ∧
    contenidoMinimoAgenciaCompletoArt489 true false true true = false ∧
    agenciaOponibleATerceroBuenaFeArt490 false true = false ∧
    agenciaOponibleATerceroBuenaFeArt490 true true = true ∧
    fuenteRemuneracionAgenciaArt491 true false = .pactoFijoOVariableOMixto ∧
    fuenteRemuneracionAgenciaArt491 false false = .retribucionRazonableCircunstancias ∧
    agenteDevengaRemuneracionArt492 true = true ∧
    agenteDevengaRemuneracionArt492 false = false ∧
    retribucionAgenteSinIntervencionArt493 true true ⟨10000⟩ = ⟨5000⟩ ∧
    retribucionAgenteSinIntervencionArt493 false true ⟨10000⟩ = ⟨0⟩ ∧
    porcentajeRetribucionAgenciaImputableBpsArt494 true false = ⟨10000⟩ ∧
    porcentajeRetribucionAgenciaImputableBpsArt494 false true = ⟨5000⟩ := by
  decide

example :
    esExigiblePagoAgenciaArt495 false true = true ∧
    esExigiblePagoAgenciaArt495 false false = false ∧
    determinarDuracionAgenciaArt496 true = .tiempoDeterminado ∧
    determinarDuracionAgenciaArt496 false = .tiempoIndefinido ∧
    existeJustaCausaTerminacionAgenciaArt497 true false false false false = true ∧
    existeJustaCausaTerminacionAgenciaArt497 false false false false false = false ∧
    indemnizacionTerminacionAgenciaArt498 true false ⟨1000⟩ ⟨3⟩ = ⟨3000⟩ ∧
    indemnizacionTerminacionAgenciaArt498 true true ⟨1000⟩ ⟨3⟩ = ⟨0⟩ ∧
    agenteCobraContratosPerfeccionadosArt499 true = true ∧
    agenteCobraContratosPerfeccionadosArt499 false = false ∧
    CriterioDiferenciacionAgenteArt500.cuentaPropiaHabitualConAnimoLucro ≠ CriterioDiferenciacionAgenteArt500.relacionDependenciaLaboral ∧
    habilitadoParaCorretajeInmobiliarioArt501 true true = true ∧
    habilitadoParaCorretajeInmobiliarioArt501 true false = false ∧
    representacionCorredorPermitidaArt502 true true false = true ∧
    representacionCorredorPermitidaArt502 false true false = false ∧
    corredorInmobiliarioJuridicoValidoArt503 true true = true ∧
    corredorInmobiliarioJuridicoValidoArt503 true false = false ∧
    clienteLibreTrasVencimientoPlazoArt504 true false = true ∧
    clienteLibreTrasVencimientoPlazoArt504 true true = false ∧
    honorarioPorCorredorCentavosArt505 ⟨1000⟩ 2 = ⟨500⟩ ∧
    honorarioPorCorredorCentavosArt505 ⟨1000⟩ 0 = ⟨0⟩ ∧
    corredorPuedeCompartirEncargoArt506 false = true ∧
    corredorPuedeCompartirEncargoArt506 true = false ∧
    responsabilidadSolidariaCorredoresArt507 1 = false ∧
    responsabilidadSolidariaCorredoresArt507 2 = true ∧
    responsabilidadSolidariaCorredoresArt507 3 = true ∧
    actoCorredorPermitidoArt508 false true true = true ∧
    actoCorredorPermitidoArt508 false true false = false := by
  decide

example :
    retribucionCorredorCentavosArt509 ⟨10000⟩ true true false = ⟨10000⟩ ∧
    retribucionCorredorCentavosArt509 ⟨10000⟩ true false false = ⟨5000⟩ ∧
    retribucionCorredorCentavosArt509 ⟨10000⟩ false false false = ⟨0⟩ ∧
    corredorTieneDerechoExpensasArt510 false false = true ∧
    corredorTieneDerechoExpensasArt510 true false = false ∧
    remuneracionCorredorBajoCondicionArt511 true true false false = true ∧
    remuneracionCorredorBajoCondicionArt511 true false false false = false ∧
    corredorCumpleDeberInformacionArt512 true = true ∧
    corredorCumpleDeberInformacionArt512 false = false ∧
    corredorCumpleMuestrasYLibrosArt513 true true true = true ∧
    corredorCumpleMuestrasYLibrosArt513 true false true = false ∧
    corredorRespondeDanosLealtadArt514 true = true ∧
    corredorRespondeDanosLealtadArt514 false = false ∧
    corredorRespondePorIncapazArt515 true = true ∧
    corredorRespondePorIncapazArt515 false = false ∧
    corredorGarantizaCalidadCantidadArt516 true = true ∧
    corredorGarantizaCalidadCantidadArt516 false = false ∧
    corredorPuedeDemandarPrecioArt517 true = true ∧
    corredorPuedeDemandarPrecioArt517 false = false ∧
    corredorPuedeRecibirComoMandatarioArt518 true = true ∧
    corredorPuedeRecibirComoMandatarioArt518 false = false ∧
    pagoACorredorLiberaDeudorArt519 true = true ∧
    pagoACorredorLiberaDeudorArt519 false = false ∧
    accionCorretajePrescritaArt520 true true ⟨0⟩ = false ∧
    accionCorretajePrescritaArt520 true true ⟨1⟩ = true ∧
    accionCorretajePrescritaArt520 true true ⟨2⟩ = true ∧
    sujetoTieneCalidadComercianteArt521 true = true ∧
    sujetoTieneCalidadComercianteArt521 false = false := by
  decide

example :
    SujetoSistemaDistribucionArt522.fabricante ≠ SujetoSistemaDistribucionArt522.distribuidorTercero ∧
    aplicaRegimenComunDistribucionArt523 false = true ∧
    aplicaRegimenComunDistribucionArt523 true = false ∧
    NaturalezaDistribucionArt524.independienteConRiesgoYVentura ≠ NaturalezaDistribucionArt524.vinculacionLaboralExcluida ∧
    clausulasDistribucionPermitidasArt525 true = true ∧
    clausulasDistribucionPermitidasArt525 false = false ∧
    distribucionExclusivaValidaArt526 true = true ∧
    distribucionExclusivaValidaArt526 false = false ∧
    comercializacionDistribuidorPermitidaArt527 true true = true ∧
    comercializacionDistribuidorPermitidaArt527 false true = false ∧
    excluidoPorVinculoLaboralArt528 true = true ∧
    excluidoPorVinculoLaboralArt528 false = false ∧
    mantieneAutonomiaDistribucionArt529 true true = true ∧
    mantieneAutonomiaDistribucionArt529 true false = false ∧
    validezFormalDistribucionArt530 true true false = true ∧
    validezFormalDistribucionArt530 false true true = false ∧
    titularidadPrincipalPropiedadIntelectualArt531 false = true ∧
    titularidadPrincipalPropiedadIntelectualArt531 true = false ∧
    pactoAfinDistribucionValidoArt532 true = true ∧
    pactoAfinDistribucionValidoArt532 false = false := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque05
