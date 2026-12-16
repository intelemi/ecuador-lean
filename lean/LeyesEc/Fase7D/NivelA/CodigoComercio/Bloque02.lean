import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque02

Formalización granular integral de las 105 unidades del Bloque02 del
**Código de Comercio** (`codigo-de-comercio`):
- Títulos desmaterializados, al portador, representativos de mercaderías y títulos electrónicos (Arts. 109–113-innum-1)
- Letra de cambio: suplencia de omisiones, endoso, aceptación, aval, vencimientos, protesto, recursos, resaca, caducidad, fuerza mayor, copias, alteraciones y conflicto de leyes (Arts. 115–178, 180–185)
- Pagaré a la orden y firma electrónica (Arts. 187–189-innum-1)
- Cartas de crédito (Arts. 191–199)
- Facturas comerciales negociables físicas, electrónicas y desmaterializadas, factoring, notas promisorias y prestación irrisoria (Arts. 200–201, 203–215, 217).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-comercio"
def codigoPadre : String := "CodigoComercio"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-109", "art-110", "art-111", "art-112", "art-112-innum-1", "art-113-innum-1"
  , "art-115", "art-116", "art-117", "art-118", "art-119", "art-120", "art-121", "art-122"
  , "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130"
  , "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138"
  , "art-139", "art-140", "art-141", "art-142", "art-143", "art-144", "art-145", "art-146"
  , "art-147", "art-148", "art-149", "art-150", "art-151", "art-152", "art-153", "art-154"
  , "art-155", "art-156", "art-157", "art-158", "art-159", "art-160", "art-161", "art-162"
  , "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170"
  , "art-171", "art-172", "art-173", "art-174", "art-175", "art-176", "art-177", "art-178"
  , "art-180", "art-181", "art-182", "art-183", "art-184", "art-185", "art-187", "art-188"
  , "art-189", "art-189-innum-1", "art-191", "art-192", "art-193", "art-194", "art-195"
  , "art-196", "art-197", "art-198", "art-199", "art-200", "art-201", "art-203", "art-204"
  , "art-205", "art-206", "art-207", "art-208", "art-209", "art-210", "art-211", "art-212"
  , "art-213", "art-214", "art-215", "art-217"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ClaseTituloTransmisionArt112 where
  | aLaOrden
  | nominativo
  | alPortador
  deriving DecidableEq, Repr, BEq

inductive FormaTransmisionArt112 where
  | endoso
  | cesionNotificadaObligado
  | meraEntrega
  deriving DecidableEq, Repr, BEq

inductive ModalidadGiroLetraArt116 where
  | aOrdenPropioLibrador
  | contraPropioLibrador
  | porCuentaDeTercero
  deriving DecidableEq, Repr, BEq

inductive ModalidadVistaLetraArt118 where
  | aLaVista
  | aCiertoPlazoDeVista
  deriving DecidableEq, Repr, BEq

inductive ModalidadVencimientoLetraArt146 where
  | diaFijo
  | ciertoPlazoFecha
  | aLaVista
  | ciertoPlazoVista
  | vencimientosSucesivos
  | otroVencimiento
  deriving DecidableEq, Repr, BEq

inductive HechoProtestoArt150 where
  | noAceptacion
  | faltaDeFecha
  | vencimiento
  | faltaDePago
  | pagoParcial
  deriving DecidableEq, Repr, BEq

inductive ExpresionFechaMesArt153 where
  | principiosMes
  | mediadosMes
  | finesMes
  deriving DecidableEq, Repr, BEq

inductive ExpresionPlazoCortoArt153 where
  | ochoDias
  | quinceDias
  | medioMes
  deriving DecidableEq, Repr, BEq

inductive TipoAccionCambiariaArt160 where
  | directaContraAceptanteYAvalistas
  | regresoContraOtrosObligados
  deriving DecidableEq, Repr, BEq

inductive EjemplarFacturaFisicaArt204 where
  | originalCompradorNoNegociable
  | primeraCopiaEmisorTransferible
  | segundaCopiaEmisorNoNegociable
  deriving DecidableEq, Repr, BEq

inductive SoporteFacturaNegociableArt206 where
  | fisicaPrimeraCopia
  | desmaterializadaCertificadoDeposito
  | electronicaValidable
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 109 CCom: endoso de títulos desmaterializados mediante anotación en cuenta y registro en depósito. -/
def endosoDesmaterializadoValidoArt109
    (anotacionEnCuenta registroEntidadCompensacionLiquidacion : Bool) : Bool :=
  anotacionEnCuenta && registroEntidadCompensacionLiquidacion

/-- Art. 110 CCom: títulos al portador solo producen efectos cuando están autorizados expresamente por ley. -/
def tituloAlPortadorValidoArt110 (expresamenteAutorizadoPorLey : Bool) : Bool :=
  expresamenteAutorizadoPorLey

/-- Art. 111 CCom: definición de títulos representativos de mercaderías (crédito a restitución + disposición real). -/
def esTituloRepresentativoMercaderiasArt111
    (confiereCreditoRestitucion confierePoderDisposicionReal : Bool) : Bool :=
  confiereCreditoRestitucion && confierePoderDisposicionReal

/-- Art. 112 CCom: correspondencia ordinaria de transmisión según clase de título valor. -/
def transmisionTituloCorrespondeArt112
    (c : ClaseTituloTransmisionArt112) (f : FormaTransmisionArt112) : Bool :=
  match c, f with
  | .aLaOrden, .endoso => true
  | .nominativo, .cesionNotificadaObligado => true
  | .alPortador, .meraEntrega => true
  | _, _ => false

/-- Art. 112-innum-1 CCom: equivalencia jurídica y ejecutoria de títulos valor electrónicos;
    prohibición de títulos al portador electrónicos. -/
def tituloElectronicoAdmisibleArt112Innum1 (esAlPortador cumpleRequisitosElectronicos : Bool) : Bool :=
  !esAlPortador && cumpleRequisitosElectronicos

/-- Art. 113-innum-1 CCom: firma electrónica en cesión o aval de letra de cambio tiene igual validez que manuscrita. -/
def firmaElectronicaLetraValidaArt113Innum1 (firmaElectronicaConformeLey : Bool) : Bool :=
  firmaElectronicaConformeLey

/-- Art. 115 CCom: reglas supletorias cuando faltan especificaciones no esenciales en la letra de cambio. -/
def letraConSuplenciasValidaArt115
    (faltaVencimientoOAceptableAVista tieneLugarGiradoOEmissionOFijaMultiples : Bool) : Bool :=
  faltaVencimientoOAceptableAVista && tieneLugarGiradoOEmissionOFijaMultiples

/-- Art. 116 CCom: modalidades válidas de giro de la letra de cambio. -/
def modalidadGiroLetraValidaArt116 (_m : ModalidadGiroLetraArt116) : Bool := true

/-- Art. 117 CCom: letra de cambio domiciliada pagadera en domicilio de un tercero. -/
def esLetraDomiciliadaArt117 (pagaderaDomicilioTercero : Bool) : Bool := pagaderaDomicilioTercero

/-- Art. 118 CCom: determinación del vencimiento a la vista o a cierto plazo de vista. -/
def requiereVistoBuenoOFirmaParaPlazoArt118 (m : ModalidadVistaLetraArt118) : Bool :=
  match m with
  | .aLaVista => false
  | .aCiertoPlazoDeVista => true

/-- Art. 119 CCom: estipulación de intereses válida solo en letras a la vista o a cierto plazo de vista. -/
def estipulacionInteresesLetraValidaArt119 (esVistaOCiertoPlazoVista tasaIndicadaEnLetra : Bool) : Bool :=
  esVistaOCiertoPlazoVista && tasaIndicadaEnLetra

/-- Art. 120 CCom: prevalencia de monto en letras sobre cifras; entre múltiples sumas prevalece la menor. -/
def montoPrevalenteLetraCentavosArt120
    (_diferenciaLetrasYCifras multiplesMenciones : Bool)
    (montoLetrasCentavos montoMenorCentavos : CentavosUSD) : CentavosUSD :=
  if multiplesMenciones then montoMenorCentavos
  else montoLetrasCentavos

/-- Art. 121 CCom: independencia de obligaciones válidas frente a firmas falsas, ficticias o de incapaces. -/
def obligacionSuscriptorValidoSubsisteArt121 (firmaPropiaValida : Bool) : Bool := firmaPropiaValida

/-- Art. 122 CCom: firmante sin poder o con extralimitación queda obligado personalmente por la letra. -/
def firmanteSinPoderObligadoPersonalmenteArt122 (sinPoderOExtralimitado : Bool) : Bool :=
  sinPoderOExtralimitado

/-- Art. 123 CCom: girador puede exonerarse de garantía de aceptación, pero nunca de garantía de pago. -/
def clausulaExoneracionGiradorValidaArt123 (exoneraAceptacion exoneraPago : Bool) : Bool :=
  !exoneraPago && exoneraAceptacion

/-- Art. 124 CCom: transmisibilidad por endoso salvo cláusula "no a la orden". -/
def letraTransmisiblePorEndosoArt124 (tieneClausulaNoALaOrden : Bool) : Bool :=
  !tieneClausulaNoALaOrden

/-- Art. 125 CCom: nulidad del endoso parcial y del endoso "al portador"; condición se tiene por no escrita. -/
def endosoLetraValidoArt125 (esParcial esAlPortador : Bool) : Bool :=
  !esParcial && !esAlPortador

/-- Art. 126 CCom: forma física o electrónica del endoso y validez del endoso en blanco con firma. -/
def formaEndosoLetraValidaArt126 (enLetraOAdheridoOEnlaceFiable firmadoPorEndosante : Bool) : Bool :=
  enLetraOAdheridoOEnlaceFiable && firmadoPorEndosante

/-- Art. 127 CCom: endoso transmite todos los derechos; facultades sobre endoso en blanco. -/
def endosoEnBlancoHabilitaPortadorArt127 (esEndosoEnBlanco : Bool) : Bool := esEndosoEnBlanco

/-- Art. 128 CCom: endosante garantiza aceptación y pago salvo cláusula en contrario o prohibición de nuevo endoso. -/
def endosanteGaranteFrenteAUlteriorArt128
    (prohibioNuevoEndoso clausulaSinResponsabilidad esEndosatarioUlterior : Bool) : Bool :=
  !clausulaSinResponsabilidad && !(prohibioNuevoEndoso && esEndosatarioUlterior)

/-- Art. 129 CCom: portador legítimo por serie continua de endosos (testados = nulos); retención salvo mala fe/culpa grave. -/
def portadorLegitimoRetieneLetraArt129
    (serieContinuaEndososNoTestados adquirioMalaFeOCulpaGrave : Bool) : Bool :=
  serieContinuaEndososNoTestados && !adquirioMalaFeOCulpaGrave

/-- Art. 130 CCom: inoponibilidad de excepciones personales anteriores salvo acuerdo fraudulento. -/
def excepcionPersonalAnteriorOponibleArt130 (acuerdoFraudulentoEnTransmision : Bool) : Bool :=
  acuerdoFraudulentoEnTransmision

/-- Art. 131 CCom: endoso en procuración (solo endoso en procuración, excepciones contra endosante, sobrevive muerte). -/
def actoEndosatarioProcuracionValidoArt131 (nuevoEndosoSoloEnProcuracion : Bool) : Bool :=
  nuevoEndosoSoloEnProcuracion

/-- Art. 132 CCom: endoso en garantía/prenda (ulterior solo en procuración; inoponibilidad salvo fraude). -/
def actoEndosatarioGarantiaValidoArt132
    (ulteriorSoloProcuracion sinAcuerdoFraudulento : Bool) : Bool :=
  ulteriorSoloProcuracion && sinAcuerdoFraudulento

/-- Art. 133 CCom: endoso posterior al protesto por falta de pago o expiración de su plazo solo vale como cesión ordinaria. -/
def endosoPosteriorProduceEfectoCambiarioArt133
    (posteriorAProtestoOExpiracionPlazoProtesto : Bool) : Bool :=
  !posteriorAProtestoOExpiracionPlazoProtesto

/-- Art. 134 CCom: presentación válida a la aceptación hasta el vencimiento en domicilio/establecimiento/residencia. -/
def presentacionAceptacionOportunaArt134 (hastaVencimiento enLugarHabilitadoGirado : Bool) : Bool :=
  hastaVencimiento && enLugarHabilitadoGirado

/-- Art. 135 CCom: prohibición de presentación a la aceptación prohibida en letra domiciliada o a cierto plazo de vista. -/
def prohibicionAceptacionPermitidaArt135 (esDomiciliada esACiertoPlazoVista : Bool) : Bool :=
  !esDomiciliada && !esACiertoPlazoVista

/-- Art. 136 CCom: letra a cierto plazo de vista debe presentarse dentro de `6` meses de su emisión
    (salvo abreviación o ampliación permitidas). -/
def plazoPresentacionVistaMesesArt136 : Meses := ⟨6⟩

def presentacionVistaEnPlazoArt136 (mesesDesdeEmision : Meses) (plazoAbreviadoMeses : Option Meses) : Bool :=
  match plazoAbreviadoMeses with
  | some m => decide (mesesDesdeEmision.valor ≤ m.valor)
  | none => decide (mesesDesdeEmision.valor ≤ plazoPresentacionVistaMesesArt136.valor)

/-- Art. 137 CCom: segunda presentación al día siguiente exigible únicamente si consta en el protesto. -/
def puedeAlegarFaltaSegundaPresentacionArt137 (constaPeticionEnProtesto : Bool) : Bool :=
  constaPeticionEnProtesto

/-- Art. 138 CCom: aceptación escrita y firmada (o sola firma en anverso) con fecha cuando sea a plazo de vista. -/
def aceptacionFormalmenteValidaArt138
    (firmadaEnLetra requiereFecha tieneFechaOProtestoPorOmision : Bool) : Bool :=
  firmadaEnLetra && (!requiereFecha || tieneFechaOProtestoPorOmision)

/-- Art. 139 CCom: aceptación incondicional; modificación distinta a límite parcial equivale a rehúse. -/
def aceptacionEquivaleARehuseArt139 (esCondicional modificaTerminosDistintosDeMontoParcial : Bool) : Bool :=
  esCondicional || modificaTerminosDistintosDeMontoParcial

/-- Art. 140 CCom: indicación de pagador o dirección en la aceptación según lugar de pago. -/
def aceptanteObligadoPagarPorSiArt140 (designoTerceroPagadorEnLugarDistinto : Bool) : Bool :=
  !designoTerceroPagadorEnLugarDistinto

/-- Art. 141 CCom: acción directa contra el aceptante a falta de pago al vencimiento. -/
def procedeAccionDirectaAceptanteArt141 (aceptada faltaPagoAlVencimiento : Bool) : Bool :=
  aceptada && faltaPagoAlVencimiento

/-- Art. 142 CCom: tachadura de aceptación antes de entrega equivale a rehúse salvo comunicación escrita previa. -/
def aceptacionTachadaVinculaGiradoArt142
    (tachadaAntesEntrega comunicoPorEscritoAceptacionAPortadorOSignatario : Bool) : Bool :=
  !tachadaAntesEntrega || comunicoPorEscritoAceptacionAPortadorOSignatario

/-- Art. 143 CCom: garantía del pago mediante aval otorgado por tercero o signatario. -/
def avalAdmisiblePorSujetoArt143 (esTerceroOSignatario : Bool) : Bool := esTerceroOSignatario

/-- Art. 144 CCom: forma del aval y presunción de garantía solidaria de todas las partes a falta de indicación. -/
def avalLetraValidoArt144
    (enLetraAdheridoOSeparadoConLugar formulaAvalOSolaFirmaAnversoNoGiradoGirador : Bool) : Bool :=
  enLetraAdheridoOSeparadoConLugar && formulaAvalOSolaFirmaAnversoNoGiradoGirador

/-- Art. 145 CCom: obligación del avalista válida aun si garantizada es nula salvo vicio de forma. -/
def avalistaQuedaObligadoArt145 (obligacionPrincipalNulaPorVicioForma : Bool) : Bool :=
  !obligacionPrincipalNulaPorVicioForma

/-- Art. 146 CCom: formas taxativas de vencimiento y ejecución limitada a cuotas vencidas sin pacto de aceleración. -/
def vencimientoLetraValidoArt146 (m : ModalidadVencimientoLetraArt146) : Bool :=
  match m with
  | .otroVencimiento => false
  | _ => true

def ejecutaSoloCuotasEnMoraArt146 (vencimientosSucesivos existeConvencionAnticipacion : Bool) : Bool :=
  vencimientosSucesivos && !existeConvencionAnticipacion

/-- Art. 147 CCom: letra a la vista pagadera a presentación dentro de `6` meses de su fecha de emisión. -/
def plazoPresentacionPagoVistaMesesArt147 : Meses := ⟨6⟩

def presentacionPagoVistaEnPlazoArt147 (mesesDesdeEmision : Meses) : Bool :=
  decide (mesesDesdeEmision.valor ≤ plazoPresentacionPagoVistaMesesArt147.valor)

/-- Art. 148 CCom: vencimiento a cierto plazo de vista por fecha de aceptación, protesto o último día de plazo. -/
def usaUltimoDiaPlazoComoAceptacionArt148 (sinFechaAceptacion sinProtesto : Bool) : Bool :=
  sinFechaAceptacion && sinProtesto

/-- Art. 149 CCom: cláusula "con protesto" vs "sin protesto" y caducidad de acciones de regreso por omisión. -/
def accionesRegresoCaducanPorOmisionProtestoArt149
    (tieneClausulaConProtesto tieneClausulaSinProtesto protestoOmitido : Bool) : Bool :=
  tieneClausulaConProtesto && !tieneClausulaSinProtesto && protestoOmitido

/-- Art. 150 CCom: definición de protesto notarial y supuestos procedimentales. -/
def requiereDiligenciaNotarialProtestoArt150 (_h : HechoProtestoArt150) : Bool := true

/-- Art. 151 CCom: ausencia de la persona contra quien se hace protesto no suspende la diligencia. -/
def protestoValidoPeseAAusenciaArt151 (notarioAsentoAusencia : Bool) : Bool :=
  notarioAsentoAusencia

/-- Art. 152 CCom: lugar del protesto coincidente con el señalado para el cumplimiento o ejercicio de derechos. -/
def lugarProtestoValidoArt152 (enLugarCumplimientoOEjercicioDerechos : Bool) : Bool :=
  enLugarCumplimientoOEjercicioDerechos

/-- Art. 153 CCom: interpretación de expresiones calendario ("principios" = día `1`, "mediados" = día `15`)
    y plazos cortos ("ocho días" = `8`, "quince días" = `15`, "medio mes" = `15`). -/
def diaPrincipioMesArt153 : Nat := 1
def diaMediadosMesArt153 : Nat := 15
def diasExpresionOchoDiasArt153 : Dias := ⟨8⟩
def diasExpresionQuinceDiasArt153 : Dias := ⟨15⟩
def diasExpresionMedioMesArt153 : Dias := ⟨15⟩

def diaVencimientoExpresionArt153 (exp : ExpresionFechaMesArt153) (ultimoDiaDelMes : Nat) : Nat :=
  match exp with
  | .principiosMes => diaPrincipioMesArt153
  | .mediadosMes => diaMediadosMesArt153
  | .finesMes => ultimoDiaDelMes

def diasPlazoExpresionArt153 (exp : ExpresionPlazoCortoArt153) : Dias :=
  match exp with
  | .ochoDias => diasExpresionOchoDiasArt153
  | .quinceDias => diasExpresionQuinceDiasArt153
  | .medioMes => diasExpresionMedioMesArt153

/-- Art. 154 CCom: regla supletoria de calendario del lugar del pago salvo cláusula distinta. -/
def rigeCalendarioLugarPagoArt154 (intencionAdoptarReglaDiferente : Bool) : Bool :=
  !intencionAdoptarReglaDiferente

/-- Art. 155 CCom: presentación al pago al vencimiento o día hábil inmediato siguiente, o en cámara de compensación. -/
def presentacionPagoOportunaArt155
    (enDiaVencimiento vencimientoFeriadoPresentadoDiaHabilSiguiente enCamaraCompensacion : Bool) : Bool :=
  enDiaVencimiento || vencimientoFeriadoPresentadoDiaHabilSiguiente || enCamaraCompensacion

/-- Art. 156 CCom: entrega cancelada al pago total; facultad del portador en pago parcial con anotación y protesto. -/
def pagoParcialRegularmenteDocumentadoArt156
    (anotadoEnLetra reciboEntregado protestoPorSaldo : Bool) : Bool :=
  anotadoEnLetra && reciboEntregado && protestoPorSaldo

/-- Art. 157 CCom: prohibición de imponer pago anticipado y exoneración del pagador al vencimiento sin fraude ni culpa grave. -/
def pagoLetraExoneraAlGiradoArt157
    (pagadoAlVencimiento verificoRegularidadEndosos fraudeOCulpaGrave : Bool) : Bool :=
  pagadoAlVencimiento && verificoRegularidadEndosos && !fraudeOCulpaGrave

/-- Art. 158 CCom: pago en moneda extranjera pactada o en moneda de curso legal por acuerdo al tipo vigente. -/
def monedaPagoLetraValidaArt158 (enMonedaPactada acuerdoPagoMonedaCursoLegal : Bool) : Bool :=
  enMonedaPactada || acuerdoPagoMonedaCursoLegal

/-- Art. 159 CCom: consignación judicial del importe por el deudor ante falta de presentación en plazo. -/
def procedeConsignacionJudicialLetraArt159 (noPresentadaAlPagoEnPlazo : Bool) : Bool :=
  noPresentadaAlPagoEnPlazo

/-- Art. 160 CCom: clasificación entre acción cambiaria directa y de regreso. -/
def clasificarAccionCambiariaArt160 (contraAceptanteOSusAvalistas : Bool) : TipoAccionCambiariaArt160 :=
  if contraAceptanteOSusAvalistas then .directaContraAceptanteYAvalistas
  else .regresoContraOtrosObligados

/-- Art. 161 CCom: procedencia del recurso cambiario al vencimiento o anticipadamente por rehúse o insolvencia. -/
def procedeRecursoCambiarioArt161
    (impagoAlVencimiento rehusoAceptacion insolvenciaOQuiebraGirado quiebraGiradorSinAceptacion : Bool) : Bool :=
  impagoAlVencimiento || rehusoAceptacion || insolvenciaOQuiebraGirado || quiebraGiradorSinAceptacion

/-- Art. 162 CCom: oportunidad y modalidades válidas del protesto o declaración sustitutiva protocolizada. -/
def protestoLevantadoEnFormaYPlazoArt162
    (dentroPlazoLegalOProrrogaHabil declaracionFirmadaYProtocolizadaConConsentimiento : Bool) : Bool :=
  dentroPlazoLegalOProrrogaHabil || declaracionFirmadaYProtocolizadaConConsentimiento

/-- Art. 163 CCom: avisos de falta de aceptación o pago: portador dentro de `4` días hábiles y
    cada endosante dentro de `2` días; aplica también al avalista. -/
def plazoAvisoPortadorDiasHabilesArt163 : Dias := ⟨4⟩
def plazoAvisoEndosanteDiasArt163 : Dias := ⟨2⟩

def avisoProtestoOportunoArt163 (esPortador : Bool) (diasTranscurridos : Dias) : Bool :=
  if esPortador then decide (diasTranscurridos.valor ≤ plazoAvisoPortadorDiasHabilesArt163.valor)
  else decide (diasTranscurridos.valor ≤ plazoAvisoEndosanteDiasArt163.valor)

/-- Art. 164 CCom: cláusula "sin protesto" / "retorno sin gastos" dispensa protesto pero no presentación ni avisos. -/
def obligadoPresentarYDarAvisosConSinProtestoArt164 (_tieneClausulaSinProtesto : Bool) : Bool :=
  true

/-- Art. 165 CCom: solidaridad cambiaria de girador, aceptante, endosante y avalista sin orden de prelación. -/
def demandableIndividualOColectivamenteArt165
    (giroAceptoEndosoOAvaloLetra : Bool) : Bool :=
  giroAceptoEndosoOAvaloLetra

/-- Art. 166 CCom: comisión legal máxima en recurso cambiario a falta de convenio: un sexto por ciento (`1 / 600`)
    del principal. -/
def divisorComisionLegalArt166 : Nat := 600

def comisionMaximaLegalCentavosArt166 (principalCentavos : CentavosUSD) : CentavosUSD :=
  ⟨principalCentavos.valor / divisorComisionLegalArt166⟩

/-- Art. 167 CCom: derecho de quien reembolsó la letra a reclamar a garantes previos salvo cláusula sin responsabilidad. -/
def puedeReclamarReembolsoLetraArt167 (pagoIntegro tieneClausulaSinResponsabilidad : Bool) : Bool :=
  pagoIntegro && !tieneClausulaSinResponsabilidad

/-- Art. 168 CCom: entrega de letra, protesto y cuenta cancelada al que reembolsa y facultad de testar endosos posteriores. -/
def puedeExigirEntregaYTestarEndososArt168 (pagoTotalReembolso : Bool) : Bool :=
  pagoTotalReembolso

/-- Art. 169 CCom: requisitos documentales del recurso tras aceptación parcial. -/
def recursoAceptacionParcialHabilitadoArt169
    (anotadoEnLetra reciboOtorgado copiaCertificadaYProtestoEntregados : Bool) : Bool :=
  anotadoEnLetra && reciboOtorgado && copiaCertificadaYProtestoEntregados

/-- Art. 170 CCom: facultad de girar resaca a la vista no domiciliada contra garante salvo pacto contrario. -/
def puedeGirarResacaArt170
    (tieneDerechoRecurso estipulacionContraria noDomiciliadaYVista : Bool) : Bool :=
  tieneDerechoRecurso && !estipulacionContraria && noDomiciliadaYVista

/-- Art. 171 CCom: caducidad de acciones contra endosantes y girador por omisión de plazos,
    con subsistencia contra aceptante y por falta de provisión o enriquecimiento injusto. -/
def conservaAccionTrasCaducidadPlazosArt171
    (esContraAceptante giradorSinProvision enriquecimientoInjusto : Bool) : Bool :=
  esContraAceptante || giradorSinProvision || enriquecimientoInjusto

/-- Art. 172 CCom: fuerza mayor superior a `30` días exime de presentación y protesto (excluye hechos personales);
    letra perdida o destruida exigible con garantía satisfactoria. -/
def umbralFuerzaMayorDiasArt172 : Dias := ⟨30⟩

def recursoSinProtestoPorFuerzaMayorArt172
    (obstaculoInsuperable hechoPuramentePersonal avisoDado : Bool) (diasPersistencia : Dias) : Bool :=
  obstaculoInsuperable && !hechoPuramentePersonal && avisoDado &&
  decide (diasPersistencia.valor > umbralFuerzaMayorDiasArt172.valor)

/-- Art. 173 CCom: subsistencia de la acción por enriquecimiento sin causa tras caducidad cambiaria. -/
def subsisteAccionEnriquecimientoArt173 (accionCambiariaCaducada : Bool) : Bool :=
  accionCambiariaCaducada

/-- Art. 174 CCom: derecho a copias certificadas completas de la letra y su endoso/aval fechado. -/
def copiaLetraValidaYNegociableArt174 (copiaCompletaConAnotaciones tieneFechaEndosoOAval : Bool) : Bool :=
  copiaCompletaConAnotaciones && tieneFechaEndosoOAval

/-- Art. 175 CCom: indicación del tenedor del original en la copia y protesto por negativa de entrega. -/
def accionContraEndosantesCopiaProcedeArt175
    (indicaTenedorOriginal entregaOriginalOProtestoPorNegativa : Bool) : Bool :=
  indicaTenedorOriginal && entregaOriginalOProtestoPorNegativa

/-- Art. 176 CCom: copia con aval de endosantes anteriores o aceptante requiere cesión anotada en ella. -/
def transferenciaCopiaConAvalValidaArt176 (cesionAnotadaEnCopia : Bool) : Bool :=
  cesionAnotadaEnCopia

/-- Art. 177 CCom: falsificación de una firma no invalida las demás firmas auténticas. -/
def firmasAutenticasValidasPeseAFalsificacionArt177 (firmaAutenticaPropia : Bool) : Bool :=
  firmaAutenticaPropia

/-- Art. 178 CCom: alteración de texto obliga a posteriores por texto alterado y a anteriores por texto original. -/
def obligadoSegunTextoAlteradoArt178 (firmoPosteriorAAlteracion : Bool) : Bool :=
  firmoPosteriorAAlteracion

/-- Art. 180 CCom: interrupción de la prescripción solo surte efecto respecto de quien se efectuó. -/
def interrupcionPrescripcionAplicaASujetoArt180 (interrupcionEfectuadaContraEseSujeto : Bool) : Bool :=
  interrupcionEfectuadaContraEseSujeto

/-- Art. 181 CCom: prórroga de vencimientos y actos en feriado al primer día hábil siguiente; feriados intermedios cuentan. -/
def actoEnDiaHabilOProrrogadoValidoArt181
    (esDiaHabil ultimoDiaFeriadoProrrogadoPrimerHabilSiguiente : Bool) : Bool :=
  esDiaHabil || ultimoDiaFeriadoProrrogadoPrimerHabilSiguiente

/-- Art. 182 CCom: exclusión del día inicial en plazos y prohibición de días de gracia legales o judiciales. -/
def diasGraciaPermitidosArt182 : Dias := ⟨0⟩

def computoPlazoSinDiaInicialNiGraciaArt182 (excluyeDiaInicial : Bool) (diasGraciaAplicados : Dias) : Bool :=
  excluyeDiaInicial && decide (diasGraciaAplicados.valor == diasGraciaPermitidosArt182.valor)

/-- Art. 183 CCom: capacidad cambiaria internacional (ley nacional, reenvío o validez en país de suscripción). -/
def capazObligarseCambiariamenteArt183
    (capazSegunLeyNacionalOReenvio capazSegunLeyEstadoSuscripcion : Bool) : Bool :=
  capazSegunLeyNacionalOReenvio || capazSegunLeyEstadoSuscripcion

/-- Art. 184 CCom: forma de obligación cambiaria regida por ley del Estado de suscripción. -/
def formaObligacionValidaInternacionalArt184 (cumpleLeyEstadoSuscripcion : Bool) : Bool :=
  cumpleLeyEstadoSuscripcion

/-- Art. 185 CCom: forma y plazos de protesto regidos por ley del Estado donde deba realizarse el acto. -/
def protestoYActosConservacionValidosArt185 (cumpleLeyEstadoRealizacionActo : Bool) : Bool :=
  cumpleLeyEstadoRealizacionActo

/-- Art. 187 CCom: requisitos formales del pagaré a la orden. -/
def pagareCumpleRequisitosArt187
    (denominacionOClausulaALaOrden promesaIncondicionalSumaDeterminada vencimiento lugarPago
      beneficiario fechaYLugarSuscripcion firmaSuscriptor : Bool) : Bool :=
  denominacionOClausulaALaOrden && promesaIncondicionalSumaDeterminada && vencimiento &&
  lugarPago && beneficiario && fechaYLugarSuscripcion && firmaSuscriptor

/-- Art. 188 CCom: suplencias legales de omisiones en el pagaré a la orden. -/
def pagareConSuplenciasValidoArt188
    (supleVencimientoAVista tieneLugarEmisionOSuscriptor : Bool) : Bool :=
  supleVencimientoAVista && tieneLugarEmisionOSuscriptor

/-- Art. 189 CCom: aplicabilidad al pagaré de disposiciones de letra de cambio compatibles con su naturaleza. -/
def normaLetraAplicableAPagareArt189 (compatibleConNaturalezaPagare : Bool) : Bool :=
  compatibleConNaturalezaPagare

/-- Art. 189-innum-1 CCom: firma electrónica válida en suscripción, endoso, cesión o aval de pagaré a la orden. -/
def firmaElectronicaPagareValidaArt189Innum1 (firmaElectronicaConformeLey : Bool) : Bool :=
  firmaElectronicaConformeLey

/-- Art. 191 CCom: perfección de la carta de crédito condicionada a que el tomador haga uso del crédito abierto. -/
def cartaCreditoPerfeccionadaArt191 (tomadorHizoUsoDelCredito : Bool) : Bool :=
  tomadorHizoUsoDelCredito

/-- Art. 192 CCom: validez de letra girada al amparo de carta de crédito (hasta suma indicada y adherida). -/
def giroConCartaCreditoValidoArt192
    (letraAdheridaACartaCredito : Bool) (montoCentavos montoMaximoCartaCentavos : CentavosUSD) : Bool :=
  letraAdheridaACartaCredito && decide (montoCentavos.valor ≤ montoMaximoCartaCentavos.valor)

/-- Art. 193 CCom: designación de tiempo y cantidad en carta de crédito (sin cantidad vale como simple recomendación). -/
def cartaCreditoEsVinculanteNoRecomendacionArt193
    (expresaCantidadCredito expresaTiempoUso suscritaAlUsar : Bool) : Bool :=
  expresaCantidadCredito && expresaTiempoUso && suscritaAlUsar

/-- Art. 194 CCom: irrevocabilidad de carta de crédito salvo menoscabo del crédito sin provisión en poder del dador. -/
def revocacionCartaCreditoPermitidaArt194
    (accidenteMenoscabaCreditoTomador tomadorDejoValoresEnPoderDador : Bool) : Bool :=
  accidenteMenoscabaCreditoTomador && !tomadorDejoValoresEnPoderDador

/-- Art. 195 CCom: obligación del dador frente al corresponsal; pagador sin acción contra portador salvo fianza. -/
def pagadorTieneAccionContraPortadorArt195 (cartaEstipulaSimpleFianzaDelDador : Bool) : Bool :=
  cartaEstipulaSimpleFianzaDelDador

/-- Art. 196 CCom: recibos en carta de crédito y derecho a copia autorizada en uso parcial. -/
def usoParcialCartaCreditoDocumentadoArt196 (reciboEnCarta copiaAutorizadaEntregada : Bool) : Bool :=
  reciboEnCarta && copiaAutorizadaEntregada

/-- Art. 197 CCom: falta de pago de carta de crédito comprobable por protesto según reglas de letra de cambio. -/
def protestoCartaCreditoValidoArt197 (sigueReglasProtestoLetra : Bool) : Bool :=
  sigueReglasProtestoLetra

/-- Art. 198 CCom: carta dirigida a varios corresponsales exige recibo al dorso y copia autorizada en entrega parcial. -/
def entregaParcialMultiCorresponsalValidaArt198 (reciboAlDorso copiaAutorizadaPorPortador : Bool) : Bool :=
  reciboAlDorso && copiaAutorizadaPorPortador

/-- Art. 199 CCom: deber del portador de carta de crédito de acreditar identidad si el pagador lo exige. -/
def entregaFondosCartaCreditoProcedeArt199 (pagadorExigeIdentidad identidadProbada : Bool) : Bool :=
  !pagadorExigeIdentidad || identidadProbada

/-- Art. 200 CCom: prohibición de emitir factura sin entrega real de bienes o prestación efectiva de servicios. -/
def emisionFacturaValidaArt200 (cumpleNormasTributarias respaldoEntregaOServicioEfectivo : Bool) : Bool :=
  cumpleNormasTributarias && respaldoEntregaOServicioEfectivo

/-- Art. 201 CCom: derecho del comprador a exigir factura con formas de pago, monto pagado y saldo pendiente. -/
def facturaContieneDetallePagoExigibleArt201
    (indicaFormasPago identificaMontoPagadoYSaldo : Bool) : Bool :=
  indicaFormasPago && identificaMontoPagadoYSaldo

/-- Art. 203 CCom: factura comercial negociable constituye título negociable y ejecutivo tras aceptación expresa o tácita. -/
def facturaEsTituloNegociableYEjecutivoArt203
    (ordenIncondicionalPago aceptadaExpresaOTacitamente cumpleReglasCapitulo : Bool) : Bool :=
  ordenIncondicionalPago && aceptadaExpresaOTacitamente && cumpleReglasCapitulo

/-- Art. 204 CCom: emisión física en `3` ejemplares (solo 1ra copia transferible) o electrónica con disponibilidad. -/
def ejemplaresFacturaFisicaArt204 : Nat := 3

def emisionFacturaNegociableValidaArt204
    (esFisica : Bool) (numEjemplares : Nat) (ejemplar : EjemplarFacturaFisicaArt204)
    (comprobanteElectronicoDisponible : Bool) : Bool :=
  if esFisica then
    numEjemplares == ejemplaresFacturaFisicaArt204 &&
    match ejemplar with
    | .primeraCopiaEmisorTransferible => true
    | .originalCompradorNoNegociable => false
    | .segundaCopiaEmisorNoNegociable => false
  else comprobanteElectronicoDisponible

/-- Art. 205 CCom: transferencia de factura comercial negociable sin necesidad de notificación ni aceptación del deudor. -/
def transferenciaFacturaNegociableValidaArt205
    (endosoFisicoORegistroDesmaterializado : Bool) : Bool :=
  endosoFisicoORegistroDesmaterializado

/-- Art. 206 CCom: documentos habilitantes para cobro ejecutivo de factura comercial negociable según soporte. -/
def habilitanteCobroFacturaValidoArt206
    (s : SoporteFacturaNegociableArt206) (presentaTituloOCertificadoOValidacion : Bool) : Bool :=
  match s with
  | .fisicaPrimeraCopia => presentaTituloOCertificadoOValidacion
  | .desmaterializadaCertificadoDeposito => presentaTituloOCertificadoOValidacion
  | .electronicaValidable => presentaTituloOCertificadoOValidacion

/-- Art. 207 CCom: requisitos esenciales de la factura comercial negociable y vencimientos permitidos para pagaré. -/
def facturaNegociableCumpleRequisitosArt207
    (identificacionFCN fechaYLugar ordenIncondicional montoLetrasYNumeros
      declaracionSatisfaccion firmasYEndosos vencimientoPermitidoPagare : Bool) : Bool :=
  identificacionFCN && fechaYLugar && ordenIncondicional && montoLetrasYNumeros &&
  declaracionSatisfaccion && firmasYEndosos && vencimientoPermitidoPagare

/-- Art. 208 CCom: procedencia de vía ejecutiva para cobro de factura comercial negociable. -/
def procedeViaEjecutivaFacturaArt208
    (noDevueltaNiReclamada actualmenteExigible noPrescrita : Bool) : Bool :=
  noDevueltaNiReclamada && actualmenteExigible && noPrescrita

/-- Art. 209 CCom: obligación de pago al tenedor; excepciones por vicios ocultos inoponibles al tercero tenedor. -/
def excepcionViciosOcultosOponibleArt209 (reclamoContraEmisorOriginal : Bool) : Bool :=
  reclamoContraEmisorOriginal

/-- Art. 210 CCom: nulidad/prohibición de todo acuerdo que restrinja o prohíba libre circulación de factura negociable. -/
def clausulaRestriccionCirculacionPermitidaArt210 (restringeLibreCirculacion : Bool) : Bool :=
  !restringeLibreCirculacion

/-- Art. 211 CCom: endosatario o cesionario de factura negociable aceptada no asume saneamiento del vendedor. -/
def endosatarioAsumeSaneamientoArt211 (esVendedorOPrestadorOriginal : Bool) : Bool :=
  esVendedorOPrestadorOriginal

/-- Art. 212 CCom: pago de factura negociable en `30` días desde recepción a falta de mención expresa. -/
def plazoSupletorioPagoFacturaDiasArt212 : Dias := ⟨30⟩

def pagoFacturaEnPlazoSupletorioArt212 (mencionExpresaEnPlazo : Bool) (diasDesdeRecepcion : Dias) : Bool :=
  mencionExpresaEnPlazo || decide (diasDesdeRecepcion.valor ≤ plazoSupletorioPagoFacturaDiasArt212.valor)

/-- Art. 213 CCom: negociación bursátil/REB (si inscrita en Catastro Público MV) o privada vía IFI/compra cartera. -/
def negociacionFacturaNegociablePermitidaArt213
    (inscritaEnCatastroMV enMercadoValores enMercadoPrivadoIFIOCompraCartera : Bool) : Bool :=
  (inscritaEnCatastroMV && enMercadoValores) || (!inscritaEnCatastroMV && enMercadoPrivadoIFIOCompraCartera)

/-- Art. 214 CCom: habilitación de compañías comerciales dedicadas exclusivamente a factoring habitual. -/
def companiaFactoringHabilitadaArt214
    (objetoExclusivoFactoring cumpleRegulacionValoresYTributos : Bool) : Bool :=
  objetoExclusivoFactoring && cumpleRegulacionValoresYTributos

/-- Art. 215 CCom: reconocimiento de validez de notas promisorias conformes a la ley del país o convención. -/
def notaPromisoriaValidaArt215 (adecuaLeyPaisOConvencion : Bool) : Bool :=
  adecuaLeyPaisOConvencion

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque02 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-109", categoria := .regla_determinista, resumen := "Endoso y registro de títulos valores desmaterializados en mercado de valores.", funcionesAsociadas := ["endosoDesmaterializadoValidoArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Títulos al portador, tradición por entrega y restricción a casos autorizados por ley.", funcionesAsociadas := ["tituloAlPortadorValidoArt110"] }
  , { unidadId := "art-111", categoria := .definicion, resumen := "Definición de títulos representativos de mercaderías con crédito y poder de disposición real.", funcionesAsociadas := ["esTituloRepresentativoMercaderiasArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Reglas ordinarias de transmisión por endoso, cesión notificada o entrega y medios electrónicos.", funcionesAsociadas := ["ClaseTituloTransmisionArt112", "FormaTransmisionArt112", "transmisionTituloCorrespondeArt112"] }
  , { unidadId := "art-112-innum-1", categoria := .regla_derrotable, resumen := "Equivalencia jurídica de títulos electrónicos y prohibición de emisión electrónica al portador.", funcionesAsociadas := ["tituloElectronicoAdmisibleArt112Innum1"] }
  , { unidadId := "art-113-innum-1", categoria := .regla_determinista, resumen := "Validez jurídica equivalente de la firma electrónica al ceder o avalar letras de cambio.", funcionesAsociadas := ["firmaElectronicaLetraValidaArt113Innum1"] }
  , { unidadId := "art-115", categoria := .regla_derrotable, resumen := "Reglas supletorias ante omisión de vencimiento, lugar de pago o lugar de emisión en letra.", funcionesAsociadas := ["letraConSuplenciasValidaArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Modalidades de giro de la letra de cambio y definición indistinta de portador o tenedor.", funcionesAsociadas := ["ModalidadGiroLetraArt116", "modalidadGiroLetraValidaArt116"] }
  , { unidadId := "art-117", categoria := .definicion, resumen := "Definición de letra de cambio domiciliada pagadera en domicilio de tercero.", funcionesAsociadas := ["esLetraDomiciliadaArt117"] }
  , { unidadId := "art-118", categoria := .definicion, resumen := "Distinción entre letra a la vista y a cierto plazo de vista mediante visto bueno firmado.", funcionesAsociadas := ["ModalidadVistaLetraArt118", "requiereVistoBuenoOFirmaParaPlazoArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Estipulación válida de intereses únicamente en letras a la vista o a cierto plazo de vista.", funcionesAsociadas := ["estipulacionInteresesLetraValidaArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Prevalencia de la suma en letras y de la suma menor ante múltiples menciones.", funcionesAsociadas := ["montoPrevalenteLetraCentavosArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Autonomía de firmas válidas frente a firmas de incapaces, falsas o ficticias.", funcionesAsociadas := ["obligacionSuscriptorValidoSubsisteArt121"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Responsabilidad personal del firmante de letra sin poder o con extralimitación.", funcionesAsociadas := ["firmanteSinPoderObligadoPersonalmenteArt122"] }
  , { unidadId := "art-123", categoria := .regla_derrotable, resumen := "Garantía de aceptación y pago del girador e ineficacia de exoneración del pago.", funcionesAsociadas := ["clausulaExoneracionGiradorValidaArt123"] }
  , { unidadId := "art-124", categoria := .regla_derrotable, resumen := "Transmisibilidad de toda letra por endoso salvo cláusula expresa no a la orden.", funcionesAsociadas := ["letraTransmisiblePorEndosoArt124"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Incondicionalidad del endoso y nulidad del endoso parcial o al portador.", funcionesAsociadas := ["endosoLetraValidoArt125"] }
  , { unidadId := "art-126", categoria := .regla_determinista, resumen := "Forma física o electrónica del endoso y validez del endoso en blanco.", funcionesAsociadas := ["formaEndosoLetraValidaArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Transmisión integral de derechos y facultades del portador con endoso en blanco.", funcionesAsociadas := ["endosoEnBlancoHabilitaPortadorArt127"] }
  , { unidadId := "art-128", categoria := .regla_derrotable, resumen := "Garantía del endosante y liberación ulterior mediante prohibición de nuevo endoso.", funcionesAsociadas := ["endosanteGaranteFrenteAUlteriorArt128"] }
  , { unidadId := "art-129", categoria := .regla_derrotable, resumen := "Legitimación por serie continua de endosos y protección al portador salvo mala fe o culpa grave.", funcionesAsociadas := ["portadorLegitimoRetieneLetraArt129"] }
  , { unidadId := "art-130", categoria := .regla_derrotable, resumen := "Inoponibilidad de excepciones personales anteriores salvo acuerdo fraudulento.", funcionesAsociadas := ["excepcionPersonalAnteriorOponibleArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Efectos y límites del endoso en procuración o valor en cobro.", funcionesAsociadas := ["actoEndosatarioProcuracionValidoArt131"] }
  , { unidadId := "art-132", categoria := .regla_derrotable, resumen := "Efectos del endoso en garantía o prenda e inoponibilidad salvo fraude.", funcionesAsociadas := ["actoEndosatarioGarantiaValidoArt132"] }
  , { unidadId := "art-133", categoria := .regla_derrotable, resumen := "Degradación a cesión ordinaria del endoso posterior al protesto o vencido su plazo.", funcionesAsociadas := ["endosoPosteriorProduceEfectoCambiarioArt133"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Oportunidad y lugar de presentación de la letra de cambio a la aceptación.", funcionesAsociadas := ["presentacionAceptacionOportunaArt134"] }
  , { unidadId := "art-135", categoria := .regla_derrotable, resumen := "Estipulación o prohibición de presentación a la aceptación y sus excepciones.", funcionesAsociadas := ["prohibicionAceptacionPermitidaArt135"] }
  , { unidadId := "art-136", categoria := .regla_derrotable, resumen := "Plazo de 6 meses para presentar a aceptación letra a cierto plazo de vista.", funcionesAsociadas := ["plazoPresentacionVistaMesesArt136", "presentacionVistaEnPlazoArt136"] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "No entrega del título al girado y constancia en protesto de segunda presentación.", funcionesAsociadas := ["puedeAlegarFaltaSegundaPresentacionArt137"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Forma escrita de la aceptación, sola firma en anverso y exigencia de fecha.", funcionesAsociadas := ["aceptacionFormalmenteValidaArt138"] }
  , { unidadId := "art-139", categoria := .regla_derrotable, resumen := "Incondicionalidad de aceptación, aceptación parcial y equivalencia a rehúse por modificación.", funcionesAsociadas := ["aceptacionEquivaleARehuseArt139"] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "Designación de pagador o dirección de pago en la aceptación de letra domiciliada o en plaza.", funcionesAsociadas := ["aceptanteObligadoPagarPorSiArt140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Obligación directa del aceptante al vencimiento y acción directa del portador.", funcionesAsociadas := ["procedeAccionDirectaAceptanteArt141"] }
  , { unidadId := "art-142", categoria := .regla_derrotable, resumen := "Tachadura de aceptación antes de entrega como rehúse salvo comunicación escrita previa.", funcionesAsociadas := ["aceptacionTachadaVinculaGiradoArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Garantía cambiaria por aval de tercero o signatario de la letra.", funcionesAsociadas := ["avalAdmisiblePorSujetoArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Formalidades del aval y presunción solidaria cuando omite el garantizado.", funcionesAsociadas := ["avalLetraValidoArt144"] }
  , { unidadId := "art-145", categoria := .regla_derrotable, resumen := "Autonomía de la obligación del avalista salvo vicio de forma y derecho de recurso.", funcionesAsociadas := ["avalistaQuedaObligadoArt145"] }
  , { unidadId := "art-146", categoria := .regla_derrotable, resumen := "Vencimientos taxativos de la letra y ejecución por cuotas vencidas sin pacto de aceleración.", funcionesAsociadas := ["ModalidadVencimientoLetraArt146", "vencimientoLetraValidoArt146", "ejecutaSoloCuotasEnMoraArt146"] }
  , { unidadId := "art-147", categoria := .regla_derrotable, resumen := "Exigibilidad a la presentación y plazo de 6 meses para letras pagaderas a la vista.", funcionesAsociadas := ["plazoPresentacionPagoVistaMesesArt147", "presentacionPagoVistaEnPlazoArt147"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Determinación de vencimiento a cierto plazo de vista por aceptación, protesto o último día.", funcionesAsociadas := ["usaUltimoDiaPlazoComoAceptacionArt148"] }
  , { unidadId := "art-149", categoria := .regla_derrotable, resumen := "Cláusulas con protesto o sin protesto y caducidad de acciones de regreso por omisión.", funcionesAsociadas := ["accionesRegresoCaducanPorOmisionProtestoArt149"] }
  , { unidadId := "art-150", categoria := .definicion, resumen := "Definición de protesto notarial y hechos objeto de diligencia.", funcionesAsociadas := ["HechoProtestoArt150", "requiereDiligenciaNotarialProtestoArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "No suspensión de la diligencia de protesto por ausencia de la persona requerida.", funcionesAsociadas := ["protestoValidoPeseAAusenciaArt151"] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Lugar obligatorio de realización del protesto según el título.", funcionesAsociadas := ["lugarProtestoValidoArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Cómputo de vencimientos por meses, principios (1), mediados (15), 8 días, 15 días y medio mes.", funcionesAsociadas := ["ExpresionFechaMesArt153", "ExpresionPlazoCortoArt153", "diaPrincipioMesArt153", "diaMediadosMesArt153", "diasExpresionOchoDiasArt153", "diasExpresionQuinceDiasArt153", "diasExpresionMedioMesArt153", "diaVencimientoExpresionArt153", "diasPlazoExpresionArt153"] }
  , { unidadId := "art-154", categoria := .regla_derrotable, resumen := "Regla de conflicto de calendarios conforme al lugar del pago salvo estipulación distinta.", funcionesAsociadas := ["rigeCalendarioLugarPagoArt154"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Presentación al pago en día de vencimiento, prórroga al hábil siguiente o cámara de compensación.", funcionesAsociadas := ["presentacionPagoOportunaArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Entrega cancelada al pago total y formalidades de pago parcial con protesto del resto.", funcionesAsociadas := ["pagoParcialRegularmenteDocumentadoArt156"] }
  , { unidadId := "art-157", categoria := .regla_derrotable, resumen := "Riesgo del pago anticipado y exoneración al vencimiento verificando endosos sin fraude ni culpa grave.", funcionesAsociadas := ["pagoLetraExoneraAlGiradoArt157"] }
  , { unidadId := "art-158", categoria := .regla_derrotable, resumen := "Pago en moneda extranjera pactada o conversión acordada a moneda de curso legal.", funcionesAsociadas := ["monedaPagoLetraValidaArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Facultad del deudor de consignar judicialmente ante falta de presentación al pago en plazo.", funcionesAsociadas := ["procedeConsignacionJudicialLetraArt159"] }
  , { unidadId := "art-160", categoria := .definicion, resumen := "Definición de acción cambiaria directa contra aceptante/avalistas y de regreso contra obligados.", funcionesAsociadas := ["TipoAccionCambiariaArt160", "clasificarAccionCambiariaArt160"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Oportunidad de acciones cambiarias al vencimiento y causales anticipadas de regreso.", funcionesAsociadas := ["procedeRecursoCambiarioArt161"] }
  , { unidadId := "art-162", categoria := .regla_derrotable, resumen := "Plazos del protesto por falta de aceptación o pago y declaración sustitutiva protocolizada.", funcionesAsociadas := ["protestoLevantadoEnFormaYPlazoArt162"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Plazos de aviso al endosante y girador: 4 días hábiles para portador y 2 días para endosantes.", funcionesAsociadas := ["plazoAvisoPortadorDiasHabilesArt163", "plazoAvisoEndosanteDiasArt163", "avisoProtestoOportunoArt163"] }
  , { unidadId := "art-164", categoria := .regla_derrotable, resumen := "Dispensa de protesto por cláusula retorno sin gastos sin eximir presentación ni avisos.", funcionesAsociadas := ["obligadoPresentarYDarAvisosConSinProtestoArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Solidaridad cambiaria sin orden de prelación entre giradores, aceptantes, endosantes y avalistas.", funcionesAsociadas := ["demandableIndividualOColectivamenteArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Rubros del recurso cambiario y tope de comisión legal supletoria de un sexto por ciento (1/600).", funcionesAsociadas := ["divisorComisionLegalArt166", "comisionMaximaLegalCentavosArt166"] }
  , { unidadId := "art-167", categoria := .regla_derrotable, resumen := "Reclamación de reembolso integral contra garantes previos salvo cláusula sin responsabilidad.", funcionesAsociadas := ["puedeReclamarReembolsoLetraArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Entrega del título, protesto y cuenta cancelada al pagador y testadura de endosos.", funcionesAsociadas := ["puedeExigirEntregaYTestarEndososArt168"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Anotación, recibo y entrega de copia certificada y protesto en recurso por aceptación parcial.", funcionesAsociadas := ["recursoAceptacionParcialHabilitadoArt169"] }
  , { unidadId := "art-170", categoria := .regla_derrotable, resumen := "Derecho de reembolso mediante giro de resaca a la vista no domiciliada salvo pacto contrario.", funcionesAsociadas := ["puedeGirarResacaArt170"] }
  , { unidadId := "art-171", categoria := .regla_derrotable, resumen := "Caducidad de acciones de regreso y subsistencia contra aceptante, sin provisión o enriquecimiento.", funcionesAsociadas := ["conservaAccionTrasCaducidadPlazosArt171"] }
  , { unidadId := "art-172", categoria := .regla_derrotable, resumen := "Prórroga por fuerza mayor (>30 días dispensa protesto) y cobro de letra perdida con garantía.", funcionesAsociadas := ["umbralFuerzaMayorDiasArt172", "recursoSinProtestoPorFuerzaMayorArt172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Subsistencia de la acción por enriquecimiento sin causa tras caducidad de acción cambiaria.", funcionesAsociadas := ["subsisteAccionEnriquecimientoArt173"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Derecho a copias certificadas completas de la letra de cambio susceptibles de endoso y aval.", funcionesAsociadas := ["copiaLetraValidaYNegociableArt174"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Obligación de entrega del original al portador de la copia y protesto por negativa.", funcionesAsociadas := ["accionContraEndosantesCopiaProcedeArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Cesión anotada obligatoria para copias con aval por endosantes anteriores o aceptante.", funcionesAsociadas := ["transferenciaCopiaConAvalValidaArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Independencia y validez de firmas auténticas aun ante falsificación de firma de girador o aceptante.", funcionesAsociadas := ["firmasAutenticasValidasPeseAFalsificacionArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Vinculación según texto original para firmantes anteriores y texto alterado para posteriores.", funcionesAsociadas := ["obligadoSegunTextoAlteradoArt178"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Eficacia estrictamente personal de la interrupción de la prescripción cambiaria.", funcionesAsociadas := ["interrupcionPrescripcionAplicaASujetoArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Prórroga de actos cambiarios en día feriado al primer hábil siguiente e inclusión de feriados intermedios.", funcionesAsociadas := ["actoEnDiaHabilOProrrogadoValidoArt181"] }
  , { unidadId := "art-182", categoria := .regla_determinista, resumen := "Exclusión del día inicial en el cómputo de plazos y prohibición de días de gracia (0 días).", funcionesAsociadas := ["diasGraciaPermitidosArt182", "computoPlazoSinDiaInicialNiGraciaArt182"] }
  , { unidadId := "art-183", categoria := .regla_derrotable, resumen := "Conflicto de leyes sobre capacidad cambiaria con regla de validez según Estado de suscripción.", funcionesAsociadas := ["capazObligarseCambiariamenteArt183"] }
  , { unidadId := "art-184", categoria := .regla_determinista, resumen := "Sujeción de la forma de obligaciones cambiarias a la ley del Estado de suscripción.", funcionesAsociadas := ["formaObligacionValidaInternacionalArt184"] }
  , { unidadId := "art-185", categoria := .regla_determinista, resumen := "Sujeción de forma y plazos de protesto a la ley del Estado donde deba realizarse.", funcionesAsociadas := ["protestoYActosConservacionValidosArt185"] }
  , { unidadId := "art-187", categoria := .regla_determinista, resumen := "Requisitos esenciales de forma del pagaré a la orden.", funcionesAsociadas := ["pagareCumpleRequisitosArt187"] }
  , { unidadId := "art-188", categoria := .regla_derrotable, resumen := "Suplencia de omisiones en el pagaré respecto a vencimiento a la vista y lugar de pago.", funcionesAsociadas := ["pagareConSuplenciasValidoArt188"] }
  , { unidadId := "art-189", categoria := .regla_derrotable, resumen := "Remisión de normas compatibles de letra de cambio aplicables al pagaré a la orden.", funcionesAsociadas := ["normaLetraAplicableAPagareArt189"] }
  , { unidadId := "art-189-innum-1", categoria := .regla_determinista, resumen := "Validez de firma electrónica en suscripción, endoso, cesión y aval de pagaré a la orden.", funcionesAsociadas := ["firmaElectronicaPagareValidaArt189Innum1"] }
  , { unidadId := "art-191", categoria := .definicion, resumen := "Definición y perfección condicional de la carta de crédito por uso del crédito abierto.", funcionesAsociadas := ["cartaCreditoPerfeccionadaArt191"] }
  , { unidadId := "art-192", categoria := .regla_determinista, resumen := "Autorización de giro de letra adherida a la carta de crédito hasta el límite de suma.", funcionesAsociadas := ["giroConCartaCreditoValidoArt192"] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Mención de plazo y cantidad en carta de crédito y calificación como recomendación si falta suma.", funcionesAsociadas := ["cartaCreditoEsVinculanteNoRecomendacionArt193"] }
  , { unidadId := "art-194", categoria := .regla_derrotable, resumen := "Irrevocabilidad de carta de crédito salvo menoscabo sin provisión e indemnización por revocación intempestiva.", funcionesAsociadas := ["revocacionCartaCreditoPermitidaArt194"] }
  , { unidadId := "art-195", categoria := .regla_derrotable, resumen := "Obligación del dador con corresponsal y ausencia de acción del pagador contra portador salvo fianza.", funcionesAsociadas := ["pagadorTieneAccionContraPortadorArt195"] }
  , { unidadId := "art-196", categoria := .regla_determinista, resumen := "Anotación de recibos en carta de crédito y derecho a copia autorizada en uso parcial.", funcionesAsociadas := ["usoParcialCartaCreditoDocumentadoArt196"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Protesto por falta de pago de carta de crédito conforme a reglas de la letra de cambio.", funcionesAsociadas := ["protestoCartaCreditoValidoArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Recibo al dorso y copia autorizada en entregas parciales de carta dirigida a varios corresponsales.", funcionesAsociadas := ["entregaParcialMultiCorresponsalValidaArt198"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Obligación del portador de carta de crédito de probar su identidad a requerimiento del pagador.", funcionesAsociadas := ["entregaFondosCartaCreditoProcedeArt199"] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Concepto de factura y prohibición de emisión sin entrega real de bienes o servicios efectivos.", funcionesAsociadas := ["emisionFacturaValidaArt200"] }
  , { unidadId := "art-201", categoria := .regla_determinista, resumen := "Derecho a exigir factura con formas de pago, monto pagado y saldo pendiente.", funcionesAsociadas := ["facturaContieneDetallePagoExigibleArt201"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Calidad de título negociable y ejecutivo de la factura comercial negociable aceptada.", funcionesAsociadas := ["facturaEsTituloNegociableYEjecutivoArt203"] }
  , { unidadId := "art-204", categoria := .regla_determinista, resumen := "Emisión física en 3 ejemplares (primera copia transferible), electrónica y desmaterializada.", funcionesAsociadas := ["EjemplarFacturaFisicaArt204", "ejemplaresFacturaFisicaArt204", "emisionFacturaNegociableValidaArt204"] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Transmisión por endoso o anotación en cuenta sin notificación ni aceptación del deudor.", funcionesAsociadas := ["transferenciaFacturaNegociableValidaArt205"] }
  , { unidadId := "art-206", categoria := .regla_determinista, resumen := "Documentación habilitante y fuerza ejecutiva de factura física, electrónica o desmaterializada.", funcionesAsociadas := ["SoporteFacturaNegociableArt206", "habilitanteCobroFacturaValidoArt206"] }
  , { unidadId := "art-207", categoria := .regla_determinista, resumen := "Requisitos de contenido, firmas, endosos y vencimientos permitidos en factura comercial negociable.", funcionesAsociadas := ["facturaNegociableCumpleRequisitosArt207"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Requisitos de exigibilidad, no reclamo y no prescripción para cobro ejecutivo de factura.", funcionesAsociadas := ["procedeViaEjecutivaFacturaArt208"] }
  , { unidadId := "art-209", categoria := .regla_determinista, resumen := "Pago a presentación e inoponibilidad de vicios ocultos al tercero tenedor legítimo.", funcionesAsociadas := ["excepcionViciosOcultosOponibleArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Prohibición absoluta de estipulaciones que restrinjan la libre circulación de facturas negociables.", funcionesAsociadas := ["clausulaRestriccionCirculacionPermitidaArt210"] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Exclusión de obligaciones de saneamiento para endosatarios o cesionarios de facturas aceptadas.", funcionesAsociadas := ["endosatarioAsumeSaneamientoArt211"] }
  , { unidadId := "art-212", categoria := .regla_determinista, resumen := "Oportunidad de pago de factura negociable y plazo supletorio de 30 días desde recepción.", funcionesAsociadas := ["plazoSupletorioPagoFacturaDiasArt212", "pagoFacturaEnPlazoSupletorioArt212"] }
  , { unidadId := "art-213", categoria := .regla_determinista, resumen := "Negociación bursátil/REB y extrabursátil o privada de facturas comerciales negociables.", funcionesAsociadas := ["negociacionFacturaNegociablePermitidaArt213"] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Objeto exclusivo de compañías comerciales dedicadas profesionalmente a operaciones de factoring.", funcionesAsociadas := ["companiaFactoringHabilitadaArt214"] }
  , { unidadId := "art-215", categoria := .regla_determinista, resumen := "Validez de notas promisorias y documentos dinerarios adecuados a la ley de otorgamiento.", funcionesAsociadas := ["notaPromisoriaValidaArt215"] }
  , { unidadId := "art-217", categoria := .estandar_abierto { unidadId := "art-217", conceptoIndeterminado := "Prestación irrisoria, ínfima, inequivalente o desequilibrada y criterios comerciales razonables de lealtad negocial", motivoAbstencion := "Requiere valoración cualitativa del aprovechamiento injustificado, dependencia o necesidad apremiante, naturaleza/finalidad del contrato y lealtad comercial razonable.", autoridadInterprete := "Jueces y tribunales jurisdiccionales competentes" }, resumen := "Estándar abierto de nulidad y adaptación judicial por prestación contractual irrisoria.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ccom_b2_presentacion_vista_limite_6_meses_art136_147 :
    ∀ (m : Meses),
      m.valor > 6 →
      presentacionVistaEnPlazoArt136 m none = false ∧
      presentacionPagoVistaEnPlazoArt147 m = false := by
  intro m hm
  unfold presentacionVistaEnPlazoArt136 plazoPresentacionVistaMesesArt136
  unfold presentacionPagoVistaEnPlazoArt147 plazoPresentacionPagoVistaMesesArt147
  constructor <;> (simp only [decide_eq_false_iff_not]; omega)

theorem thm_ccom_b2_comision_legal_recurso_acotada_art166 :
    ∀ (p : CentavosUSD),
      (comisionMaximaLegalCentavosArt166 p).valor ≤ p.valor := by
  intro p
  unfold comisionMaximaLegalCentavosArt166 divisorComisionLegalArt166
  exact Nat.div_le_self p.valor 600

theorem thm_ccom_b2_fuerza_mayor_exige_mas_de_30_dias_art172 :
    ∀ (o h a : Bool) (d : Dias),
      d.valor ≤ 30 →
      recursoSinProtestoPorFuerzaMayorArt172 o h a d = false := by
  intro o h a d hd
  unfold recursoSinProtestoPorFuerzaMayorArt172 umbralFuerzaMayorDiasArt172
  have hf : decide (d.valor > 30) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_ccom_b2_sin_dias_gracia_art182 :
    ∀ (ex : Bool) (g : Dias),
      g.valor > 0 →
      computoPlazoSinDiaInicialNiGraciaArt182 ex g = false := by
  intro ex g hg
  unfold computoPlazoSinDiaInicialNiGraciaArt182 diasGraciaPermitidosArt182
  cases ex
  · rfl
  · simp only [Bool.true_and, decide_eq_false_iff_not, beq_iff_eq]
    omega

theorem thm_ccom_b2_titulo_electronico_prohibe_portador_art112_innum1 :
    ∀ (req : Bool),
      tituloElectronicoAdmisibleArt112Innum1 true req = false := by
  intro req
  rfl

theorem thm_ccom_b2_pago_factura_supletorio_vence_tras_30_dias_art212 :
    ∀ (d : Dias),
      d.valor > 30 →
      pagoFacturaEnPlazoSupletorioArt212 false d = false := by
  intro d hd
  unfold pagoFacturaEnPlazoSupletorioArt212 plazoSupletorioPagoFacturaDiasArt212
  simp only [Bool.false_or, decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    endosoDesmaterializadoValidoArt109 true true = true ∧
    tituloAlPortadorValidoArt110 false = false ∧
    esTituloRepresentativoMercaderiasArt111 true true = true ∧
    transmisionTituloCorrespondeArt112 .aLaOrden .endoso = true ∧
    transmisionTituloCorrespondeArt112 .nominativo .meraEntrega = false ∧
    tituloElectronicoAdmisibleArt112Innum1 false true = true ∧
    firmaElectronicaLetraValidaArt113Innum1 true = true ∧
    letraConSuplenciasValidaArt115 true true = true ∧
    modalidadGiroLetraValidaArt116 .porCuentaDeTercero = true ∧
    esLetraDomiciliadaArt117 true = true ∧
    requiereVistoBuenoOFirmaParaPlazoArt118 .aCiertoPlazoDeVista = true ∧
    estipulacionInteresesLetraValidaArt119 true true = true ∧
    montoPrevalenteLetraCentavosArt120 true false ⟨50000⟩ ⟨30000⟩ = ⟨50000⟩ ∧
    obligacionSuscriptorValidoSubsisteArt121 true = true ∧
    firmanteSinPoderObligadoPersonalmenteArt122 true = true ∧
    clausulaExoneracionGiradorValidaArt123 true false = true ∧
    letraTransmisiblePorEndosoArt124 false = true ∧
    endosoLetraValidoArt125 false false = true ∧
    formaEndosoLetraValidaArt126 true true = true ∧
    endosoEnBlancoHabilitaPortadorArt127 true = true ∧
    endosanteGaranteFrenteAUlteriorArt128 true false true = false ∧
    portadorLegitimoRetieneLetraArt129 true false = true ∧
    excepcionPersonalAnteriorOponibleArt130 false = false ∧
    actoEndosatarioProcuracionValidoArt131 true = true ∧
    actoEndosatarioGarantiaValidoArt132 true true = true ∧
    endosoPosteriorProduceEfectoCambiarioArt133 true = false ∧
    presentacionAceptacionOportunaArt134 true true = true ∧
    prohibicionAceptacionPermitidaArt135 false false = true := by
  decide

example :
    presentacionVistaEnPlazoArt136 ⟨5⟩ none = true ∧
    presentacionVistaEnPlazoArt136 ⟨6⟩ none = true ∧
    presentacionVistaEnPlazoArt136 ⟨7⟩ none = false ∧
    presentacionVistaEnPlazoArt136 ⟨3⟩ (some ⟨3⟩) = true ∧
    puedeAlegarFaltaSegundaPresentacionArt137 true = true ∧
    aceptacionFormalmenteValidaArt138 true true true = true ∧
    aceptacionEquivaleARehuseArt139 false true = true ∧
    aceptanteObligadoPagarPorSiArt140 false = true ∧
    procedeAccionDirectaAceptanteArt141 true true = true ∧
    aceptacionTachadaVinculaGiradoArt142 true false = false ∧
    avalAdmisiblePorSujetoArt143 true = true ∧
    avalLetraValidoArt144 true true = true ∧
    avalistaQuedaObligadoArt145 false = true ∧
    vencimientoLetraValidoArt146 .diaFijo = true ∧
    vencimientoLetraValidoArt146 .otroVencimiento = false ∧
    ejecutaSoloCuotasEnMoraArt146 true false = true ∧
    presentacionPagoVistaEnPlazoArt147 ⟨5⟩ = true ∧
    presentacionPagoVistaEnPlazoArt147 ⟨6⟩ = true ∧
    presentacionPagoVistaEnPlazoArt147 ⟨7⟩ = false ∧
    usaUltimoDiaPlazoComoAceptacionArt148 true true = true ∧
    accionesRegresoCaducanPorOmisionProtestoArt149 true false true = true ∧
    requiereDiligenciaNotarialProtestoArt150 .faltaDePago = true ∧
    protestoValidoPeseAAusenciaArt151 true = true ∧
    lugarProtestoValidoArt152 true = true ∧
    diaVencimientoExpresionArt153 .principiosMes 30 = 1 ∧
    diaVencimientoExpresionArt153 .mediadosMes 30 = 15 ∧
    diaVencimientoExpresionArt153 .finesMes 30 = 30 ∧
    diasPlazoExpresionArt153 .ochoDias = ⟨8⟩ ∧
    diasPlazoExpresionArt153 .quinceDias = ⟨15⟩ ∧
    diasPlazoExpresionArt153 .medioMes = ⟨15⟩ := by
  decide

example :
    rigeCalendarioLugarPagoArt154 false = true ∧
    presentacionPagoOportunaArt155 false true false = true ∧
    pagoParcialRegularmenteDocumentadoArt156 true true true = true ∧
    pagoLetraExoneraAlGiradoArt157 true true false = true ∧
    monedaPagoLetraValidaArt158 false true = true ∧
    procedeConsignacionJudicialLetraArt159 true = true ∧
    clasificarAccionCambiariaArt160 true = .directaContraAceptanteYAvalistas ∧
    procedeRecursoCambiarioArt161 false true false false = true ∧
    protestoLevantadoEnFormaYPlazoArt162 true false = true ∧
    avisoProtestoOportunoArt163 true ⟨3⟩ = true ∧
    avisoProtestoOportunoArt163 true ⟨4⟩ = true ∧
    avisoProtestoOportunoArt163 true ⟨5⟩ = false ∧
    avisoProtestoOportunoArt163 false ⟨1⟩ = true ∧
    avisoProtestoOportunoArt163 false ⟨2⟩ = true ∧
    avisoProtestoOportunoArt163 false ⟨3⟩ = false ∧
    obligadoPresentarYDarAvisosConSinProtestoArt164 true = true ∧
    demandableIndividualOColectivamenteArt165 true = true ∧
    comisionMaximaLegalCentavosArt166 ⟨600000⟩ = ⟨1000⟩ ∧
    puedeReclamarReembolsoLetraArt167 true false = true ∧
    puedeExigirEntregaYTestarEndososArt168 true = true ∧
    recursoAceptacionParcialHabilitadoArt169 true true true = true ∧
    puedeGirarResacaArt170 true false true = true ∧
    conservaAccionTrasCaducidadPlazosArt171 false true false = true ∧
    recursoSinProtestoPorFuerzaMayorArt172 true false true ⟨29⟩ = false ∧
    recursoSinProtestoPorFuerzaMayorArt172 true false true ⟨30⟩ = false ∧
    recursoSinProtestoPorFuerzaMayorArt172 true false true ⟨31⟩ = true ∧
    subsisteAccionEnriquecimientoArt173 true = true ∧
    copiaLetraValidaYNegociableArt174 true true = true ∧
    accionContraEndosantesCopiaProcedeArt175 true true = true := by
  decide

example :
    transferenciaCopiaConAvalValidaArt176 true = true ∧
    firmasAutenticasValidasPeseAFalsificacionArt177 true = true ∧
    obligadoSegunTextoAlteradoArt178 true = true ∧
    interrupcionPrescripcionAplicaASujetoArt180 true = true ∧
    actoEnDiaHabilOProrrogadoValidoArt181 false true = true ∧
    computoPlazoSinDiaInicialNiGraciaArt182 true ⟨0⟩ = true ∧
    computoPlazoSinDiaInicialNiGraciaArt182 true ⟨1⟩ = false ∧
    capazObligarseCambiariamenteArt183 false true = true ∧
    formaObligacionValidaInternacionalArt184 true = true ∧
    protestoYActosConservacionValidosArt185 true = true ∧
    pagareCumpleRequisitosArt187 true true true true true true true = true ∧
    pagareConSuplenciasValidoArt188 true true = true ∧
    normaLetraAplicableAPagareArt189 true = true ∧
    firmaElectronicaPagareValidaArt189Innum1 true = true ∧
    cartaCreditoPerfeccionadaArt191 true = true ∧
    giroConCartaCreditoValidoArt192 true ⟨5000⟩ ⟨10000⟩ = true ∧
    giroConCartaCreditoValidoArt192 false ⟨5000⟩ ⟨10000⟩ = false ∧
    cartaCreditoEsVinculanteNoRecomendacionArt193 true true true = true ∧
    revocacionCartaCreditoPermitidaArt194 true false = true ∧
    pagadorTieneAccionContraPortadorArt195 false = false ∧
    usoParcialCartaCreditoDocumentadoArt196 true true = true ∧
    protestoCartaCreditoValidoArt197 true = true ∧
    entregaParcialMultiCorresponsalValidaArt198 true true = true ∧
    entregaFondosCartaCreditoProcedeArt199 true true = true ∧
    emisionFacturaValidaArt200 true true = true ∧
    facturaContieneDetallePagoExigibleArt201 true true = true ∧
    facturaEsTituloNegociableYEjecutivoArt203 true true true = true ∧
    emisionFacturaNegociableValidaArt204 true 2 .primeraCopiaEmisorTransferible false = false ∧
    emisionFacturaNegociableValidaArt204 true 3 .primeraCopiaEmisorTransferible false = true ∧
    emisionFacturaNegociableValidaArt204 true 4 .primeraCopiaEmisorTransferible false = false ∧
    emisionFacturaNegociableValidaArt204 true 3 .originalCompradorNoNegociable false = false ∧
    transferenciaFacturaNegociableValidaArt205 true = true ∧
    habilitanteCobroFacturaValidoArt206 .electronicaValidable true = true ∧
    facturaNegociableCumpleRequisitosArt207 true true true true true true true = true ∧
    procedeViaEjecutivaFacturaArt208 true true true = true ∧
    excepcionViciosOcultosOponibleArt209 false = false ∧
    clausulaRestriccionCirculacionPermitidaArt210 true = false ∧
    endosatarioAsumeSaneamientoArt211 false = false ∧
    pagoFacturaEnPlazoSupletorioArt212 false ⟨29⟩ = true ∧
    pagoFacturaEnPlazoSupletorioArt212 false ⟨30⟩ = true ∧
    pagoFacturaEnPlazoSupletorioArt212 false ⟨31⟩ = false ∧
    negociacionFacturaNegociablePermitidaArt213 true true false = true ∧
    companiaFactoringHabilitadaArt214 true true = true ∧
    notaPromisoriaValidaArt215 true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque02
