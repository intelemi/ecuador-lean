import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque03

Formalización granular integral de las 105 unidades del Bloque03 del
**Código de Comercio** (`codigo-de-comercio`, Arts. 218–322):
- Libro IV, Título I: obligaciones de resultado y de medios, mercantilidad del contrato,
  prohibición de términos de gracia, actos preparatorios, ejecución instantánea y tracto sucesivo (Arts. 218–224)
- Libro IV, Título II: formación del consentimiento, oferta verbal y escrita (plazo de 3 días),
  perfeccionamiento, feriados, arras, contratación electrónica y acuse de recibo (24 horas) (Arts. 225–247)
- Libro IV, Título III–VII: solución o pago (USD, finiquito, aprobación tácita de cuentas > 6 meses),
  interpretación y prueba, cesión de derechos/contratos/deudas, nulidad e inoponibilidad, prescripción (Arts. 248–294)
- Libro V, Título I (Cap. I, Sec. I–II): contratos mercantiles e innominados, compraventa mercantil,
  terminación unilateral (72 horas), entrega, conformidad y examen de mercaderías (7 días) (Arts. 295–322).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-comercio"
def codigoPadre : String := "CodigoComercio"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  ["art-218", "art-219", "art-220", "art-221", "art-222", "art-223", "art-224", "art-225", "art-226", "art-227", "art-228", "art-229", "art-230", "art-231", "art-232", "art-233", "art-234", "art-235", "art-236", "art-237", "art-238", "art-239", "art-240", "art-241", "art-242", "art-243", "art-244", "art-245", "art-246", "art-247", "art-248", "art-249", "art-250", "art-251", "art-252", "art-253", "art-254", "art-255", "art-256", "art-257", "art-258", "art-259", "art-260", "art-261", "art-262", "art-263", "art-264", "art-265", "art-266", "art-267", "art-268", "art-269", "art-270", "art-271", "art-272", "art-273", "art-274", "art-275", "art-276", "art-277", "art-278", "art-279", "art-280", "art-281", "art-282", "art-283", "art-284", "art-285", "art-286", "art-287", "art-288", "art-289", "art-290", "art-291", "art-292", "art-293", "art-294", "art-295", "art-296", "art-297", "art-298", "art-299", "art-300", "art-301", "art-302", "art-303", "art-304", "art-305", "art-306", "art-307", "art-308", "art-309", "art-310", "art-311", "art-312", "art-313", "art-314", "art-315", "art-316", "art-317", "art-318", "art-319", "art-320", "art-321", "art-322"]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 218 CCom: distinción entre obligación de resultado y obligación de medios. -/
inductive TipoObligacionMercantilArt218 where
  | deResultado
  | deMedios
  deriving DecidableEq, Repr, BEq

/-- Art. 222 CCom: contratos de ejecución instantánea frente a contratos de tracto sucesivo. -/
inductive FormaEjecucionContratoArt222 where
  | ejecucionInstantanea
  | tractoSucesivo
  deriving DecidableEq, Repr, BEq

/-- Art. 223 CCom: efectos de la resolución en contratos de ejecución instantánea. -/
inductive EfectoResolucionInstantaneaArt223 where
  | restitucionReciprocaEspecie
  | indemnizacionDanosYPerjuicios
  | improcedente
  deriving DecidableEq, Repr, BEq

/-- Art. 225 CCom: calificación de propuesta negocial según determinación del destinatario. -/
inductive CalificacionPropuestaArt225 where
  | ofertaVinculante
  | invitacionAHacerOfertas
  | propuestaIncompleta
  deriving DecidableEq, Repr, BEq

/-- Art. 232 CCom: lugar de efectos del contrato y fuero judicial del oferente. -/
inductive LugarEfectosContratoArt232 where
  | residenciaAceptante
  | domicilioOferenteSedeOEjecucion
  deriving DecidableEq, Repr, BEq

/-- Art. 240 CCom: supuestos legales de atribución del mensaje de datos al proponente. -/
inductive OrigenMensajeDatosArt240 where
  | propioEmisor
  | personaFacultada
  | sistemaProgramadoAutomatico
  | terceroNoAutorizado
  deriving DecidableEq, Repr, BEq

/-- Art. 247 CCom: regla de determinación del lugar de expedición y recepción del mensaje de datos. -/
inductive CriterioLugarMensajeArt247 where
  | pactoExpreso
  | establecimientoOperacionSubyacente
  | establecimientoPrincipal
  | residenciaHabitual
  deriving DecidableEq, Repr, BEq

/-- Art. 248 CCom: modalidades de pago directo y pago por equivalencia. -/
inductive ModalidadPagoArt248 where
  | dar
  | hacer
  | noHacer
  | pagoPorEquivalencia
  deriving DecidableEq, Repr, BEq

/-- Art. 263 CCom: criterios de interpretación de intención en contratos entre comerciantes. -/
inductive CriterioInterpretacionMercantilArt263 where
  | relacionPrecontractual
  | terminosContrato
  | negociacionesPrevias
  | practicasEntreContratantes
  | conductaPosterior
  | causaContrato
  | sentidoSectorEconomico
  deriving DecidableEq, Repr, BEq

/-- Art. 265 CCom: determinación de versión idiomática prevalente del contrato. -/
inductive VersionIdiomaPrevalenteArt265 where
  | versionPactadaPrevalente
  | versionRedaccionOriginaria
  deriving DecidableEq, Repr, BEq

/-- Art. 275 CCom: excepciones oponibles por el deudor al cesionario. -/
inductive TipoExcepcionCesionArt275 where
  | naturalezaYValidezCredito
  | personalConAcreedorOriginal
  | compensacionConNuevoAcreedor
  deriving DecidableEq, Repr, BEq

/-- Art. 278 CCom: alcance de la liberación del cedente pactada en la cesión de contrato. -/
inductive AlcanceLiberacionCedenteArt278 where
  | sinLiberacion
  | liberacionParcial
  | liberacionTotal
  deriving DecidableEq, Repr, BEq

/-- Art. 296 CCom: calificación del contrato cuando el precio mezcla dinero y otra cosa. -/
inductive NaturalezaContratoPrecioMixtoArt296 where
  | compraventa
  | permuta
  deriving DecidableEq, Repr, BEq

/-- Art. 298 CCom: jerarquía de fuentes en la compraventa mercantil. -/
inductive FuenteRegulacionCompraventaArt298 where
  | clausulaEstipulada
  | naturalezaContrato
  | usosYPracticasPartes
  deriving DecidableEq, Repr, BEq

/-- Art. 305 CCom: reglas supletorias del lugar de entrega de mercaderías. -/
inductive LugarEntregaVendedorArt305 where
  | lugarPactado
  | primerPorteador
  | lugarExtraccionOManufactura
  | establecimientoVendedor
  deriving DecidableEq, Repr, BEq

/-- Art. 309 CCom: momento exigible para la entrega de las mercaderías. -/
inductive ReglaMomentoEntregaArt309 where
  | fechaFijada
  | dentroDePlazo
  | inmediato
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 218 CCom: cumplimiento de obligación de resultado (objetivo específico) o de medios
    (emplear todos y los mejores esfuerzos como persona razonable o individuo experimentado). -/
def cumplimientoObligacionArt218
    (t : TipoObligacionMercantilArt218) (objetivoAlcanzado mejoresEsfuerzosRazonables : Bool) : Bool :=
  match t with
  | .deResultado => objetivoAlcanzado
  | .deMedios => mejoresEsfuerzosRazonables

/-- Art. 219 CCom: mercantilidad del contrato celebrado con comerciante/empresario sobre actos de comercio. -/
def esContratoMercantilArt219 (conComercianteOEmpresario refiereActoComercio : Bool) : Bool :=
  conComercianteOEmpresario && refiereActoComercio

/-- Art. 220 CCom: en materia mercantil no se reconocen términos de gracia ni usos que difieran
    el cumplimiento más allá del plazo convencional o legal. -/
def diferimientoPlazoPermitidoArt220
    (autorizadoPorConvencion autorizadoPorLey esTerminoGraciaOUso : Bool) : Bool :=
  !esTerminoGraciaOUso && (autorizadoPorConvencion || autorizadoPorLey)

/-- Art. 221 CCom: responsabilidad por interrupción o suspensión de negociaciones preparatorias
    con mala fe (ej. retractación no prevista en carta de intención causando gastos). -/
def responsabilidadRupturaNegociacionesArt221
    (huboMalaFe cartaIntencionSinRetractacion causoGastos : Bool) : Bool :=
  huboMalaFe || (cartaIntencionSinRetractacion && causoGastos)

/-- Art. 222 CCom: identifica si la prestación se agota en un solo acto (ejecución instantánea). -/
def seAgotaEnUnSoloActoArt222 (f : FormaEjecucionContratoArt222) : Bool :=
  match f with
  | .ejecucionInstantanea => true
  | .tractoSucesivo => false

/-- Art. 223 CCom: restitución recíproca al resolverse contrato de ejecución instantánea o
    indemnización de daños cuando la restitución en especie no fuere posible. -/
def efectoResolucionInstantaneaArt223
    (contratoResuelto restitucionReciproca posibleEnEspecie : Bool) : EfectoResolucionInstantaneaArt223 :=
  if !contratoResuelto then .improcedente
  else if !posibleEnEspecie then .indemnizacionDanosYPerjuicios
  else if restitucionReciproca then .restitucionReciprocaEspecie
  else .improcedente

/-- Art. 224 CCom: en tracto sucesivo las prestaciones ejecutadas antes de la terminación se reputan
    cumplidas; restitución por incumplimiento aplica condición resolutoria tácita del Código Civil. -/
def obligacionesEjecutadasReputadasCumplidasArt224
    (esTractoSucesivo ejecutadaAntesTerminacion : Bool) : Bool :=
  esTractoSucesivo && ejecutadaAntesTerminacion

def aplicaCondicionResolutoriaTacitaArt224 (derivadaDeIncumplimiento : Bool) : Bool :=
  derivadaDeIncumplimiento

/-- Art. 225 CCom: requisitos de la oferta vinculante frente a la simple invitación a hacer ofertas. -/
def calificarPropuestaArt225
    (contieneElementosEsenciales comunicada aPersonaDeterminada indicaClaramenteSerOferta : Bool) :
    CalificacionPropuestaArt225 :=
  if !contieneElementosEsenciales || !comunicada then .propuestaIncompleta
  else if aPersonaDeterminada || indicaClaramenteSerOferta then .ofertaVinculante
  else .invitacionAHacerOfertas

/-- Art. 226 CCom: propuesta verbal (o telefónica/telemática oral inmediata) exige aceptación
    inmediata, salvo que el proponente haya fijado un plazo. -/
def propuestaVerbalVinculanteArt226
    (aceptadaInmediatamente tienePlazoFijado aceptadaEnPlazo : Bool) : Bool :=
  aceptadaInmediatamente || (tienePlazoFijado && aceptadaEnPlazo)

/-- Art. 227 CCom: propuesta escrita debe aceptarse o rechazarse dentro de `3` días siguientes a la
    recepción, salvo plazo diferente en la propia propuesta. -/
def plazoAceptacionOfertaEscritaDiasArt227 : Dias := ⟨3⟩

def aceptacionEscritaEnPlazoArt227
    (tienePlazoPropio cumplePlazoPropio : Bool) (diasDesdeRecepcion : Dias) : Bool :=
  if tienePlazoPropio then cumplePlazoPropio
  else decide (diasDesdeRecepcion.valor ≤ plazoAceptacionOfertaEscritaDiasArt227.valor)

/-- Art. 228 CCom: perfeccionamiento con aceptación total o tácita inequívoca conocida en plazo;
    el silencio o inacción constituye negativa; muerte o incapacidad legal del proponente impide perfeccionar. -/
def contratoPerfeccionadoArt228
    (aceptacionTotal aceptacionTacitaInequivocaEnPlazo silencioOInaccion muerteOIncapacidadProponente : Bool) :
    Bool :=
  !muerteOIncapacidadProponente && !silencioOInaccion &&
  (aceptacionTotal || aceptacionTacitaInequivocaEnPlazo)

/-- Art. 229 CCom: feriados no se excluyen del cómputo, salvo prórroga al primer día laborable
    siguiente si el último día es feriado o no laborable e impide entrega en establecimiento del oferente. -/
def aceptacionOportunaConFeriadoArt229
    (diasTranscurridos plazoDias : Dias)
    (ultimoDiaFeriadoNoEntregable esPrimerDiaLaborableSiguiente : Bool) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoDias.valor) ||
  (ultimoDiaFeriadoNoEntregable && esPrimerDiaLaborableSiguiente &&
    decide (diasTranscurridos.valor == plazoDias.valor + 1))

/-- Art. 230 CCom: propuesta irrevocable mientras no venza el plazo; se extingue al llegar rechazo;
    la revocatoria injustificada obliga a indemnizar perjuicios. -/
def ofertaVigenteArt230 (plazoVencido rechazoLlegoAlOferente : Bool) : Bool :=
  !plazoVencido && !rechazoLlegoAlOferente

def debeIndemnizarPorRetractacionArt230
    (comunicada plazoVencido retractadaPorProponente rechazoLlego : Bool) : Bool :=
  comunicada && !plazoVencido && !rechazoLlego && retractadaPorProponente

/-- Art. 231 CCom: aceptación condicional, parcial, limitativa, con salvedades o extemporánea
    se considera nueva propuesta. -/
def esNuevaPropuestaArt231
    (condicional parcial limitativa conSalvedades extemporanea : Bool) : Bool :=
  condicional || parcial || limitativa || conSalvedades || extemporanea

/-- Art. 232 CCom: lugar de celebración en residencia del aceptante; fuero judicial en domicilio del
    oferente cuando allí sea sede de operaciones o lugar de ejecución. -/
def lugarEfectosContratoArt232 (demandaEnSedeOEjecucionOferente : Bool) : LugarEfectosContratoArt232 :=
  if demandaEnSedeOEjecucionOferente then .domicilioOferenteSedeOEjecucion
  else .residenciaAceptante

def fueroJudicialOferenteAdmisibleArt232 (esSedeOperacionesOferente esLugarEjecucion : Bool) : Bool :=
  esSedeOperacionesOferente || esLugarEjecucion

/-- Art. 233 CCom: ofertas públicas obligan en su plazo o hasta el día siguiente de la última
    publicación (`1` día); terminan por justa causa si se agotan mercaderías; precio debe desglosar recargos. -/
def plazoSupletorioOfertaPublicaDiasArt233 : Dias := ⟨1⟩

def ofertaPublicaExigibleArt233
    (tienePlazoValidez dentroPlazoValidez : Bool) (diasDesdePublicacion : Dias)
    (mercaderiasAgotadas : Bool) : Bool :=
  !mercaderiasAgotadas &&
  (if tienePlazoValidez then dentroPlazoValidez
   else decide (diasDesdePublicacion.valor ≤ plazoSupletorioOfertaPublicaDiasArt233.valor))

def precioPublicitadoValidoArt233
    (desglosaTributosYRecargos incluyeCostoNoDesglosado : Bool) : Bool :=
  desglosaTributosYRecargos && !incluyeCostoNoDesglosado

/-- Art. 234 CCom: la dación de arras no reserva derecho a arrepentirse salvo estipulación en contrario. -/
def arrasPermitenArrepentirseArt234 (estipuladoDerechoArrepentimiento : Bool) : Bool :=
  estipuladoDerechoArrepentimiento

/-- Art. 235 CCom: abandonar arras o devolverlas dobladas nunca exonera del cumplimiento del contrato. -/
def exoneraCumplimientoPorArrasArt235 (_abandonaODevuelveDobladas : Bool) : Bool := false

/-- Art. 236 CCom: cumplido el contrato o pagada indemnización, procede devolución de las arras. -/
def procedeDevolucionArrasArt236 (contratoCumplido indemnizacionPagada : Bool) : Bool :=
  contratoCumplido || indemnizacionPagada

/-- Art. 237 CCom: obligación que vence en domingo o día festivo es pagadera en el siguiente día hábil. -/
def exigibleEnDiaPagoArt237 (esDomingoOFestivo esSiguienteDiaHabil : Bool) : Bool :=
  !esDomingoOFestivo || esSiguienteDiaHabil

/-- Art. 238 CCom: contratación electrónica equivalente a escrita salvo disposición legal en contrario;
    débito automático telefónico exige siempre aceptación expresa electrónica. -/
def actoElectronicoValidoArt238
    (disposicionLegalEnContrario esOfertaTelefonicaConDebitoAutomatico aceptacionExpresaElectronica : Bool) :
    Bool :=
  !disposicionLegalEnContrario &&
  (!esOfertaTelefonicaConDebitoAutomatico || aceptacionExpresaElectronica)

/-- Art. 239 CCom: contratos en sistemas electrónicos automatizados atribuibles a quien controla la red. -/
def contratoSistemaAutomatizadoValidoArt239 (sistemaEnEsferaControl : Bool) : Bool :=
  sistemaEnEsferaControl

/-- Art. 240 CCom: atribución del mensaje de datos al proponente según su origen. -/
def mensajeAtribuibleAProponenteArt240 (o : OrigenMensajeDatosArt240) : Bool :=
  match o with
  | .propioEmisor => true
  | .personaFacultada => true
  | .sistemaProgramadoAutomatico => true
  | .terceroNoAutorizado => false

/-- Art. 241 CCom: emisión del mensaje de datos al salir del control del emisor o ingresar al destinatario. -/
def mensajeDatosEmitidoArt241
    (entroASistemaFueraControlEmisor ingresoAlDestinatario : Bool) : Bool :=
  entroASistemaFueraControlEmisor || ingresoAlDestinatario

/-- Art. 242 CCom: recepción en sistema designado o en sistema no designado con conocimiento y recuperabilidad. -/
def mensajeDatosRecibidoArt242
    (sistemaDesignado accedioAlSistema tieneConocimientoYPuedeRecuperar : Bool) : Bool :=
  if sistemaDesignado then accedioAlSistema
  else tieneConocimientoYPuedeRecuperar

/-- Art. 243 CCom: recepción, confirmación de recepción o apertura del mensaje no implica aceptación. -/
def recepcionOAperturaImplicaAceptacionArt243 (_recibido _confirmado _abierto : Bool) : Bool := false

/-- Art. 244 CCom: cuando no se haya indicado que los efectos del mensaje de datos estarán condicionados
    a la recepción de un acuse de recibo, se considerará que el mensaje de datos no ha sido enviado. -/
def mensajeConsideradoEnviadoArt244 (indicadoCondicionAcuseRecibo : Bool) : Bool :=
  indicadoCondicionAcuseRecibo

/-- Art. 245 CCom: cuando los efectos están condicionados a acuse de recibo, el aviso de fijación
    de plazo razonable no puede ser menor de `24` horas. -/
def plazoMinimoAcuseReciboHorasArt245 : Horas := ⟨24⟩

def plazoFijadoAcuseValidoArt245 (horasFijadas : Horas) : Bool :=
  decide (horasFijadas.valor ≥ plazoMinimoAcuseReciboHorasArt245.valor)

/-- Art. 246 CCom: las condiciones generales en comunicación electrónica deben incluirse íntegras. -/
def condicionesGeneralesElectronicasValidasArt246
    (incluyeCondicionesGenerales incluidasEnTodaExtension : Bool) : Bool :=
  !incluyeCondicionesGenerales || incluidasEnTodaExtension

/-- Art. 247 CCom: determinación del lugar de expedición/recepción del mensaje de datos. -/
def determinarLugarMensajeArt247
    (tienePacto tieneEstablecimiento tieneOperacionSubyacente : Bool) : CriterioLugarMensajeArt247 :=
  if tienePacto then .pactoExpreso
  else if !tieneEstablecimiento then .residenciaHabitual
  else if tieneOperacionSubyacente then .establecimientoOperacionSubyacente
  else .establecimientoPrincipal

/-- Art. 248 CCom: identifica si el cumplimiento corresponde a pago por equivalencia indemnizatorio. -/
def esPagoPorEquivalenciaArt248 (m : ModalidadPagoArt248) : Bool :=
  match m with
  | .pagoPorEquivalencia => true
  | _ => false

/-- Art. 249 CCom: pago en USD o en divisa extranjera estipulada / cotización vigente del día del pago. -/
def pagoMonetarioValidoArt249
    (enDolaresUSD contraidaEnDivisaExtranjera enDivisaEstipulada usaPrimeraCotizacionDiaPago : Bool) : Bool :=
  if !contraidaEnDivisaExtranjera then enDolaresUSD
  else enDivisaEstipulada || (enDolaresUSD && usaPrimeraCotizacionDiaPago)

/-- Art. 250 CCom: lugar de pago en domicilio del acreedor o del deudor si cambió y resulta más oneroso. -/
def lugarPagoPermitidoArt250
    (pactoEnContrario mismoDomicilioAcreedor pagoEnDomicilioAcreedor
     pagoEnDomicilioDeudor masOneroso dioNoticiaAcreedor : Bool) : Bool :=
  if pactoEnContrario then true
  else if mismoDomicilioAcreedor then pagoEnDomicilioAcreedor
  else pagoEnDomicilioAcreedor || (pagoEnDomicilioDeudor && masOneroso && dioNoticiaAcreedor)

/-- Art. 251 CCom: monedas excluidas de circulación se pagan en monedas corrientes según valor legal. -/
def pagoMonedaCorrientePorExclusionArt251
    (monedaExcluidaAntesVencimiento valorLegalEquivalente : Bool) : Bool :=
  !monedaExcluidaAntesVencimiento || valorLegalEquivalente

/-- Art. 252 CCom: ejecución de contratos celebrados en el extranjero exigibles en Ecuador se rige
    por leyes ecuatorianas salvo pacto en contrario. -/
def aplicaLeyEcuatorianaEjecucionArt252 (exigibleEnEcuador acuerdoEnContrario : Bool) : Bool :=
  exigibleEnEcuador && !acuerdoEnContrario

/-- Art. 253 CCom: estipulación de medidas extranjeras requiere conversión a medidas legales del Ecuador. -/
def requiereConversionMedidasEcuadorArt253 (estipulaMedidasExtranjeras : Bool) : Bool :=
  estipulaMedidasExtranjeras

/-- Art. 254 CCom: medidas no autorizadas por la ley imponen las usuales del lugar de cumplimiento. -/
def aplicaMedidaUsualLugarCumplimientoArt254
    (medidaAutorizadaPorLey usadaEnLugarCumplimiento : Bool) : Bool :=
  medidaAutorizadaPorLey || usadaEnLugarCumplimiento

/-- Art. 255 CCom: acreedor no obligado a aceptar pago anticipado salvo norma legal en contrario. -/
def acreedorObligadoAceptarPagoAnticipadoArt255 (normaLegalObliga : Bool) : Bool :=
  normaLegalObliga

/-- Art. 256 CCom: acreedor no está obligado a recibir cumplimiento parcial. -/
def acreedorObligadoAceptarPagoParcialArt256 (aceptaVoluntariamente : Bool) : Bool :=
  aceptaVoluntariamente

/-- Art. 257 CCom: el deudor que pague tiene derecho a exigir la respectiva factura. -/
def tieneDerechoExigirFacturaArt257 (pagoEfectuado : Bool) : Bool :=
  pagoEfectuado

/-- Art. 258 CCom: finiquito de deuda corriente hace presumir pago de las anteriores en cuentas periódicas. -/
def presumePagoDeudasAnterioresArt258
    (finiquitoDeudaCorriente arregloPorPeriodosFijos : Bool) : Bool :=
  finiquitoDeudaCorriente && arregloPorPeriodosFijos

/-- Art. 259 CCom: cuentas retenidas sin objetar por más de `6` meses se reputan aprobadas, sin perjuicio
    del derecho a rectificar errores u omisiones al pagar o dar finiquito. -/
def plazoAprobacionTacitaCuentaMesesArt259 : Meses := ⟨6⟩

def cuentaReputadaAprobadaArt259 (objetada : Bool) (mesesRetenida : Meses) : Bool :=
  !objetada && decide (mesesRetenida.valor > plazoAprobacionTacitaCuentaMesesArt259.valor)

/-- Art. 260 CCom: el finiquito de una cuota hace presumir el pago de cuotas anteriores de la misma carta. -/
def presumePagoCuotasAnterioresArt260 (finiquitoCuotaPosterior mismaCarta : Bool) : Bool :=
  finiquitoCuotaPosterior && mismaCarta

/-- Art. 261 CCom: imputación del pago sigue las reglas del Código Civil salvo estipulación en contrario. -/
def imputacionPagoSigueCodigoCivilArt261 (estipulacionEnContrario : Bool) : Bool :=
  !estipulacionEnContrario

/-- Art. 262 CCom: cumplimiento mediante transferencia efectiva a cuenta informada por el acreedor. -/
def pagoPorTransferenciaCumplidoArt262
    (cuentaInformadaPorAcreedor transferenciaEfectivaEnBancoAcreedor : Bool) : Bool :=
  cuentaInformadaPorAcreedor && transferenciaEfectivaEnBancoAcreedor

/-- Art. 263 CCom: prevalencia de la intención común en contratos entre comerciantes o empresarios. -/
def prevaleceIntencionPartesArt263
    (ambosComerciantesOEmpresarios : Bool) (_criterio : CriterioInterpretacionMercantilArt263) : Bool :=
  ambosComerciantesOEmpresarios

/-- Art. 264 CCom: dudas en contratos entre comerciante y no comerciante se interpretan a favor de éste. -/
def interpretaDudaAFavorNoComercianteArt264 (contratoConNoComerciante existeDuda : Bool) : Bool :=
  contratoConNoComerciante && existeDuda

/-- Art. 265 CCom: versión idiomática prevalente según pacto o redacción originaria. -/
def versionIdiomaPrevalenteArt265
    (tienePactoPrevalencia todasIgualValor : Bool) : VersionIdiomaPrevalenteArt265 :=
  if tienePactoPrevalencia && !todasIgualValor then .versionPactadaPrevalente
  else .versionRedaccionOriginaria

/-- Art. 266 CCom: prohibición de actuar en contradicción con un acuerdo celebrado con la contraparte. -/
def actuacionConformeAcuerdoArt266 (contradiceAcuerdoCelebrado : Bool) : Bool :=
  !contradiceAcuerdoCelebrado

/-- Art. 267 CCom: consideración de usos conocidos y observados en el comercio internacional salvo ilegalidad. -/
def usoInternacionalAplicableArt267 (conocidoYObservado aplicacionIlegal : Bool) : Bool :=
  conocidoYObservado && !aplicacionIlegal

/-- Art. 268 CCom: admisibilidad amplia de prueba testimonial en actos mercantiles salvo prohibición legal. -/
def pruebaTestigosAdmisibleArt268 (leyExigeExpresamenteOtraPrueba : Bool) : Bool :=
  !leyExigeExpresamenteOtraPrueba

/-- Art. 269 CCom: cuando la ley mercantil exige forma escrita, su falta hace tener el contrato por no celebrado. -/
def contratoConSolemnidadEscritaValidoArt269 (leyExigeEscrito constaPorEscrito : Bool) : Bool :=
  !leyExigeEscrito || constaPorEscrito

/-- Art. 270 CCom: aplicación subsidiaria de reglas civiles de prueba cuando no se exige forma escrita. -/
def aplicaPruebaCodigoCivilArt270 (exigeEscritoComoForma disposicionEspecialCCom : Bool) : Bool :=
  !exigeEscritoComoForma && !disposicionEspecialCCom

/-- Art. 271 CCom: presunción de certeza de fecha en títulos valores, endosos, avales y cesiones. -/
def fechaTituloValorPresumidaCiertaArt271
    (esTituloValorOEndosoAvalCesion probadaFalsedad : Bool) : Bool :=
  esTituloValorOEndosoAvalCesion && !probadaFalsedad

/-- Art. 272 CCom: eficacia entre cedente y cesionario por entrega del título o documentación adecuada
    (inclusive por medios electrónicos y firma electrónica). -/
def cesionDerechosEfectivaEntrePartesArt272
    (esTituloValor tituloEntregado documentacionAdecuada : Bool) : Bool :=
  if esTituloValor then tituloEntregado else documentacionAdecuada

/-- Art. 273 CCom: oponibilidad de la cesión al deudor y terceros tras notificación o aceptación. -/
def cesionOponibleADeudorYTercerosArt273 (notificadaAlDeudor aceptadaPorDeudor : Bool) : Bool :=
  notificadaAlDeudor || aceptadaPorDeudor

/-- Art. 274 CCom: validez de la cesión de créditos existentes o futuros siempre que sean identificables. -/
def cesionCreditosValidaArt274 (creditoIdentificable : Bool) : Bool :=
  creditoIdentificable

/-- Art. 275 CCom: régimen de excepciones del deudor frente al cesionario y compensación post-notificación. -/
def excepcionOponibleACesionarioArt275
    (t : TipoExcepcionCesionArt275) (cesionNotificada : Bool) : Bool :=
  match t with
  | .naturalezaYValidezCredito => true
  | .personalConAcreedorOriginal => false
  | .compensacionConNuevoAcreedor => cesionNotificada

/-- Art. 277 CCom: la cesión de contrato siempre requiere consentimiento de la contraparte contractual. -/
def cesionContratoValidaArt277 (consentimientoContraparte : Bool) : Bool :=
  consentimientoContraparte

/-- Art. 278 CCom: liberación total del cedente según el acuerdo con el cesionario. -/
def cedenteQuedaTotalmenteLiberadoArt278 (a : AlcanceLiberacionCedenteArt278) : Bool :=
  match a with
  | .liberacionTotal => true
  | _ => false

/-- Art. 279 CCom: eficacia de la sustitución contractual en contratos no concluidos con consentimiento. -/
def sustitucionContractualEficazArt279
    (ejecucionConcluida consienteContraparte consentimientoPrevio notificadaOAceptada : Bool) : Bool :=
  !ejecucionConcluida &&
  (if consentimientoPrevio then notificadaOAceptada else consienteContraparte)

/-- Art. 280 CCom: subsistencia de obligación del cedente cuando el cesionario declara no liberarlo. -/
def cedenteObligadoTrasCesionArt280
    (cesionarioDeclaraNoLiberar : Bool) (saldoIncumplido : CentavosUSD) : Bool :=
  cesionarioDeclaraNoLiberar && decide (saldoIncumplido.valor > 0)

/-- Art. 281 CCom: excepciones reales oponibles por el cesionario y reservas expresas al consentir. -/
def excepcionCesionarioAdmisibleArt281 (esExcepcionReal reservaExpresaAlConsentir : Bool) : Bool :=
  esExcepcionReal || reservaExpresaAlConsentir

/-- Art. 282 CCom: exclusión de cesiones sometidas a reglas especiales de transferencia de empresa. -/
def excluidaCesionEnTransferenciaEmpresaArt282 (enCursoTransferenciaEmpresa : Bool) : Bool :=
  enCursoTransferenciaEmpresa

/-- Art. 284 CCom: transferencia de deuda sin solidaridad del deudor originario exige consentimiento expreso
    del acreedor (o acuerdo directo acreedor-nuevo deudor). -/
def cesionDeudaSinSolidaridadOriginarioArt284
    (acuerdoConAcreedor consentimientoExpresoAcreedor : Bool) : Bool :=
  acuerdoConAcreedor || consentimientoExpresoAcreedor

/-- Art. 285 CCom: solidaridad por defecto entre deudor originario y nuevo deudor salvo liberación/pacto. -/
def deudorOriginarioYNuevoSolidariosArt285
    (acreedorLiberoOriginario pactoEnContrarioConAcreedor : Bool) : Bool :=
  !acreedorLiberoOriginario && !pactoEnContrarioConAcreedor

/-- Art. 286 CCom: consentimiento anticipado escrito y eficacia tras notificación o reconocimiento. -/
def cesionDeudaConsentimientoAnticipadoEficazArt286
    (constaPorEscritoConRefExpresa notificadaAlAcreedor reconocidaPorAcreedor : Bool) : Bool :=
  constaPorEscritoConRefExpresa && (notificadaAlAcreedor || reconocidaPorAcreedor)

/-- Art. 287 CCom: nuevo deudor solo opone excepciones reales del originario, no personales ni compensación. -/
def nuevoDeudorPuedeOponerArt287
    (esExcepcionReal esExcepcionPersonalOriginario esCompensacionOriginario : Bool) : Bool :=
  esExcepcionReal && !esExcepcionPersonalOriginario && !esCompensacionOriginario

/-- Art. 288 CCom: acto ineficaz no produce los efectos deseados aunque pueda producir otros distintos. -/
def produceEfectosDeseadosArt288 (declaradoIneficaz : Bool) : Bool :=
  !declaradoIneficaz

/-- Art. 290 CCom: inoponibilidad frente a terceros por omisión de requisitos legales de publicidad. -/
def oponibleATercerosArt290 (leyExigePublicidad cumplioRequisitosPublicidad : Bool) : Bool :=
  !leyExigePublicidad || cumplioRequisitosPublicidad

/-- Art. 291 CCom: nulidad parcial de cláusula solo acarrea nulidad total si el acto no se habría
    celebrado sin la estipulación viciada. -/
def nulidadTotalPorClausulaViciadaArt291 (clausulaNula noSeHabriaCelebradoSinElla : Bool) : Bool :=
  clausulaNula && noSeHabriaCelebradoSinElla

/-- Art. 292 CCom: cómputo del plazo de prescripción desde exigibilidad o día siguiente al vencimiento. -/
def diasPrescripcionTranscurridosArt292
    (esObligacionAPlazo : Bool) (diasDesdeExigibilidad diasDesdeDiaSiguienteVencimiento : Dias) : Dias :=
  if esObligacionAPlazo then diasDesdeDiaSiguienteVencimiento else diasDesdeExigibilidad

/-- Art. 293 CCom: prohibición absoluta al juez de declarar de oficio la prescripción. -/
def juezPuedeDeclararPrescripcionArt293 (opuestaPorParteInteresada : Bool) : Bool :=
  opuestaPorParteInteresada

/-- Art. 294 CCom: irrepetibilidad del pago efectuado en cumplimiento de una obligación prescrita. -/
def tieneDerechoRepeticionPagoPrescritoArt294 (_cumplioObligacionPrescrita : Bool) : Bool := false

/-- Art. 295 CCom: identificación de contratos innominados o atípicos de naturaleza mercantil. -/
def esContratoInnominadoMercantilArt295
    (reguladoEnCodigoOLeyEspecial tieneElementosMercantiles : Bool) : Bool :=
  !reguladoEnCodigoOLeyEspecial && tieneElementosMercantiles

/-- Art. 296 CCom: calificación entre permuta y compraventa cuando el precio incluye dinero y otra cosa. -/
def calificarContratoPrecioMixtoArt296
    (parteDinero valorOtraCosa : CentavosUSD) : NaturalezaContratoPrecioMixtoArt296 :=
  if valorOtraCosa.valor > parteDinero.valor then .permuta else .compraventa

/-- Art. 297 CCom: ámbito de aplicación del título de compraventa mercantil (excluye civil, remates y leyes especiales). -/
def aplicaTituloCompraventaMercantilArt297
    (esMercantil esCivil esRemateJudicial reguladaPorOtraLey : Bool) : Bool :=
  esMercantil && !esCivil && !esRemateJudicial && !reguladaPorOtraLey

/-- Art. 298 CCom: orden de prelación normativa en la compraventa mercantil. -/
def fuenteAplicableCompraventaArt298
    (existeClausula existeReglaNaturaleza : Bool) : FuenteRegulacionCompraventaArt298 :=
  if existeClausula then .clausulaEstipulada
  else if existeReglaNaturaleza then .naturalezaContrato
  else .usosYPracticasPartes

/-- Art. 299 CCom: lugar supletorio de perfeccionamiento en establecimiento o residencia del comprador. -/
def lugarPerfeccionamientoEsCompradorArt299 (tieneLugarFijado pruebaEnContrario : Bool) : Bool :=
  !tieneLugarFijado && !pruebaEnContrario

/-- Art. 300 CCom: admisibilidad de compraventa mercantil verbal salvo exigencia legal de escritura. -/
def compraventaVerbalValidaArt300 (otraLeyExigeEscrito acuerdoPartesVerbal : Bool) : Bool :=
  !otraLeyExigeEscrito && acuerdoPartesVerbal

/-- Art. 301 CCom: eficacia exclusiva de modificaciones escritas cuando el contrato escrito así lo estipula. -/
def modificacionContratoValidaArt301
    (contratoEscritoConClausulaModEscrita modificacionPorEscrito : Bool) : Bool :=
  !contratoEscritoConClausulaModEscrita || modificacionPorEscrito

/-- Art. 302 CCom: terminación unilateral surte efecto tras `72` horas de recibida la notificación
    escrita/electrónica, salvo cumplimiento dentro de ese lapso. -/
def horasGraciaTerminacionUnilateralArt302 : Horas := ⟨72⟩

def terminacionUnilateralEfectivaArt302
    (notificadaPorEscritoOTelematico cumplioEnPlazoGracia : Bool) (horasDesdeRecepcion : Horas) : Bool :=
  notificadaPorEscritoOTelematico && !cumplioEnPlazoGracia &&
  decide (horasDesdeRecepcion.valor ≥ horasGraciaTerminacionUnilateralArt302.valor)

/-- Art. 303 CCom: en la acción de resolución por incumplimiento, el juez o árbitro no puede
    conceder plazo de gracia al vendedor. -/
def juezPuedeDarPlazoGraciaEnResolucionArt303 (_ejercioAccionResolucion : Bool) : Bool := false

/-- Art. 304 CCom: obligaciones generales del vendedor (entrega, propiedad saneada, documentos, custodia). -/
def vendedorCumpleObligacionGeneralArt304
    (entregoMercaderias transmitioPropiedadSaneada entregoDocumentos custodioHastaEntrega : Bool) : Bool :=
  entregoMercaderias && transmitioPropiedadSaneada && entregoDocumentos && custodioHastaEntrega

/-- Art. 305 CCom: determinación supletoria del lugar de entrega por el vendedor. -/
def determinarLugarEntregaArt305
    (lugarDeterminado implicaTransporte masaOManufacturaEnLugar : Bool) : LugarEntregaVendedorArt305 :=
  if lugarDeterminado then .lugarPactado
  else if implicaTransporte then .primerPorteador
  else if masaOManufacturaEnLugar then .lugarExtraccionOManufactura
  else .establecimientoVendedor

/-- Art. 306 CCom: deber de enviar aviso de expedición cuando las mercaderías no estén individualizadas. -/
def requiereAvisoExpedicionArt306 (identificadaConSenas identificadaEnDocumentos : Bool) : Bool :=
  !identificadaConSenas && !identificadaEnDocumentos

/-- Art. 307 CCom: deber de concertar transporte por medios adecuados y condiciones usuales. -/
def gestionTransporteAdecuadaArt307 (transporteAdecuado condicionesUsuales : Bool) : Bool :=
  transporteAdecuado && condicionesUsuales

/-- Art. 308 CCom: deber de informar al comprador a petición para contratar seguro cuando vendedor no lo asume. -/
def obligadoInformarParaSeguroArt308 (vendedorObligadoASeguro solicitoComprador : Bool) : Bool :=
  !vendedorObligadoASeguro && solicitoComprador

/-- Art. 309 CCom: determinación del momento de entrega (fecha fijada, plazo o entrega inmediata). -/
def momentoEntregaArt309 (tieneFechaFijada tienePlazoFijado : Bool) : ReglaMomentoEntregaArt309 :=
  if tieneFechaFijada then .fechaFijada
  else if tienePlazoFijado then .dentroDePlazo
  else .inmediato

/-- Art. 310 CCom: subsanación anticipada de documentos sin inconvenientes ni gastos excesivos. -/
def subsanacionDocumentosAnticipadaPermitidaArt310
    (antesMomentoEntrega causaInconvenientesOGastosExcesivos : Bool) : Bool :=
  antesMomentoEntrega && !causaInconvenientesOGastosExcesivos

/-- Art. 311 CCom: prohibición de rescisión por lesión en obligaciones mercantiles, salvo inmuebles mercantiles. -/
def procedeRescisionPorLesionMercantilArt311 (esCompraventaInmuebleMercantil : Bool) : Bool :=
  esCompraventaInmuebleMercantil

/-- Art. 312 CCom: obligación de conformidad en cantidad, calidad, tipo y envase o embalaje estipulados. -/
def entregaConformeContratoArt312 (cantidadOK calidadOK tipoOK embalajeOK : Bool) : Bool :=
  cantidadOK && calidadOK && tipoOK && embalajeOK

/-- Art. 313 CCom: criterios supletorios de conformidad de mercaderías salvo pacto en contrario. -/
def mercaderiaConformeSubsidiariaArt313
    (pactoEnContrario usoOrdinario usoEspecialComunicado igualMuestra embalajeAdecuado : Bool) : Bool :=
  pactoEnContrario || (usoOrdinario && usoEspecialComunicado && igualMuestra && embalajeAdecuado)

/-- Art. 314 CCom: exención del vendedor por falta de conformidad conocida o cognoscible al contratar. -/
def vendedorExentoConformidadArt314 (compradorConociaONoPudoIgnorar : Bool) : Bool :=
  compradorConociaONoPudoIgnorar

/-- Art. 315 CCom: responsabilidad del vendedor por falta de conformidad al transmitirse el riesgo o bajo garantía. -/
def vendedorResponsableConformidadArt315
    (existiaAlTransmitirseRiesgo imputableAIncumplimientoOGarantia : Bool) : Bool :=
  existiaAlTransmitirseRiesgo || imputableAIncumplimientoOGarantia

/-- Art. 316 CCom: plazo máximo de `7` días desde la entrega (o llegada a destino) para examinar mercaderías. -/
def plazoExamenMercaderiasDiasArt316 : Dias := ⟨7⟩

def examenMercaderiasEnPlazoArt316
    (implicaTransporte llegoADestino : Bool) (diasDesdeEntregaODestino : Dias) : Bool :=
  (!implicaTransporte || llegoADestino) &&
  decide (diasDesdeEntregaODestino.valor ≤ plazoExamenMercaderiasDiasArt316.valor)

/-- Art. 317 CCom: pérdida del derecho a invocar falta de conformidad si no se comunica especificándola
    dentro de los `7` días desde su descubrimiento. -/
def plazoAvisoInconformidadDiasArt317 : Dias := ⟨7⟩

def conservaDerechoInconformidadArt317
    (especificoInconformidad : Bool) (diasDesdeDescubrimiento : Dias) : Bool :=
  especificoInconformidad &&
  decide (diasDesdeDescubrimiento.valor ≤ plazoAvisoInconformidadDiasArt317.valor)

/-- Art. 318 CCom: comprador no obligado a aceptar mercaderías no conformes; aceptación consuma las recibidas. -/
def compradorObligadoAceptarNoConformesArt318 (_esNoConforme : Bool) : Bool := false

def ventaConsumadaPorAceptacionArt318 (aceptoMercaderias : Bool) : Bool :=
  aceptoMercaderias

/-- Art. 319 CCom: deber de entregar mercaderías libres de gravámenes y pretensiones de terceros salvo aceptación. -/
def entregaLibreDeGravamenesValidaArt319
    (tieneGravamenOTercero compradorAceptoConGravamen : Bool) : Bool :=
  !tieneGravamenOTercero || compradorAceptoConGravamen

/-- Art. 321 CCom: facultad del comprador de exigir cumplimiento salvo ejercicio de acción incompatible. -/
def puedeExigirCumplimientoArt321 (ejercioAccionIncompatible : Bool) : Bool :=
  !ejercioAccionIncompatible

/-- Art. 322 CCom: derecho del comprador a exigir reparación de mercaderías no conformes al notificar. -/
def puedeExigirReparacionArt322 (mercaderiaNoConforme notificoEnPlazo : Bool) : Bool :=
  mercaderiaNoConforme && notificoEnPlazo

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque03 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-218", categoria := .definicion, resumen := "Definición de obligación de resultado y obligación de medios.", funcionesAsociadas := ["TipoObligacionMercantilArt218", "cumplimientoObligacionArt218"] }
  , { unidadId := "art-219", categoria := .definicion, resumen := "Mercantilidad del contrato celebrado con comerciante/empresario sobre actos de comercio.", funcionesAsociadas := ["esContratoMercantilArt219"] }
  , { unidadId := "art-220", categoria := .regla_determinista, resumen := "Prohibición de términos de gracia y usos dilatorios más allá del plazo convencional o legal.", funcionesAsociadas := ["diferimientoPlazoPermitidoArt220"] }
  , { unidadId := "art-221", categoria := .regla_derrotable, resumen := "Actos preparatorios y responsabilidad por ruptura de negociaciones de mala fe.", funcionesAsociadas := ["responsabilidadRupturaNegociacionesArt221"] }
  , { unidadId := "art-222", categoria := .definicion, resumen := "Definición de contratos de ejecución instantánea y contratos de tracto sucesivo.", funcionesAsociadas := ["FormaEjecucionContratoArt222", "seAgotaEnUnSoloActoArt222"] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Restitución recíproca o indemnización al resolverse contrato de ejecución instantánea.", funcionesAsociadas := ["EfectoResolucionInstantaneaArt223", "efectoResolucionInstantaneaArt223"] }
  , { unidadId := "art-224", categoria := .regla_mixta, resumen := "Reputación de cumplimiento en tracto sucesivo y condición resolutoria tácita.", funcionesAsociadas := ["obligacionesEjecutadasReputadasCumplidasArt224", "aplicaCondicionResolutoriaTacitaArt224"] }
  , { unidadId := "art-225", categoria := .regla_derrotable, resumen := "Oferta a persona determinada frente a invitación a hacer ofertas.", funcionesAsociadas := ["CalificacionPropuestaArt225", "calificarPropuestaArt225"] }
  , { unidadId := "art-226", categoria := .regla_derrotable, resumen := "Aceptación inmediata de propuesta verbal o telemática oral salvo plazo fijado.", funcionesAsociadas := ["propuestaVerbalVinculanteArt226"] }
  , { unidadId := "art-227", categoria := .regla_derrotable, resumen := "Plazo de 3 días para aceptar o rechazar propuesta escrita salvo plazo propio.", funcionesAsociadas := ["plazoAceptacionOfertaEscritaDiasArt227", "aceptacionEscritaEnPlazoArt227"] }
  , { unidadId := "art-228", categoria := .regla_derrotable, resumen := "Perfeccionamiento por aceptación total o tácita inequívoca; silencio es negativa.", funcionesAsociadas := ["contratoPerfeccionadoArt228"] }
  , { unidadId := "art-229", categoria := .regla_derrotable, resumen := "Cómputo de feriados y prórroga al primer día laborable si impide entrega al vencimiento.", funcionesAsociadas := ["aceptacionOportunaConFeriadoArt229"] }
  , { unidadId := "art-230", categoria := .regla_determinista, resumen := "Irrevocabilidad de oferta vigente, extinción por rechazo e indemnización por retractación.", funcionesAsociadas := ["ofertaVigenteArt230", "debeIndemnizarPorRetractacionArt230"] }
  , { unidadId := "art-231", categoria := .regla_determinista, resumen := "Aceptación condicional, parcial, limitativa o extemporánea equivale a nueva propuesta.", funcionesAsociadas := ["esNuevaPropuestaArt231"] }
  , { unidadId := "art-232", categoria := .regla_determinista, resumen := "Lugar de celebración en residencia del aceptante y fuero alternativo en sede del oferente.", funcionesAsociadas := ["LugarEfectosContratoArt232", "lugarEfectosContratoArt232", "fueroJudicialOferenteAdmisibleArt232"] }
  , { unidadId := "art-233", categoria := .regla_mixta, resumen := "Ofertas públicas, plazo de 1 día siguiente, agotamiento de stock y desglose de precio.", funcionesAsociadas := ["plazoSupletorioOfertaPublicaDiasArt233", "ofertaPublicaExigibleArt233", "precioPublicitadoValidoArt233"] }
  , { unidadId := "art-234", categoria := .regla_derrotable, resumen := "Dación de arras no da derecho a arrepentirse salvo estipulación en contrario.", funcionesAsociadas := ["arrasPermitenArrepentirseArt234"] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Abandono o devolución doblada de arras no exonera de cumplir el contrato.", funcionesAsociadas := ["exoneraCumplimientoPorArrasArt235"] }
  , { unidadId := "art-236", categoria := .regla_determinista, resumen := "Devolución de arras una vez cumplido el contrato o pagada la indemnización.", funcionesAsociadas := ["procedeDevolucionArrasArt236"] }
  , { unidadId := "art-237", categoria := .regla_determinista, resumen := "Traslado de vencimiento en domingo o festivo al siguiente día hábil.", funcionesAsociadas := ["exigibleEnDiaPagoArt237"] }
  , { unidadId := "art-238", categoria := .regla_derrotable, resumen := "Validez de contratación electrónica y aceptación expresa en débito automático telefónico.", funcionesAsociadas := ["actoElectronicoValidoArt238"] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Validez de contratos por sistemas automatizados y atribución a quien controla la red.", funcionesAsociadas := ["contratoSistemaAutomatizadoValidoArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Atribución de mensaje de datos al emisor, persona facultada o sistema programado.", funcionesAsociadas := ["OrigenMensajeDatosArt240", "mensajeAtribuibleAProponenteArt240"] }
  , { unidadId := "art-241", categoria := .regla_determinista, resumen := "Momento de emisión del mensaje de datos al salir del control del emisor.", funcionesAsociadas := ["mensajeDatosEmitidoArt241"] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Momento de recepción del mensaje de datos en sistema designado o no designado.", funcionesAsociadas := ["mensajeDatosRecibidoArt242"] }
  , { unidadId := "art-243", categoria := .regla_determinista, resumen := "Recepción, confirmación o apertura del mensaje de datos no implica aceptación.", funcionesAsociadas := ["recepcionOAperturaImplicaAceptacionArt243"] }
  , { unidadId := "art-244", categoria := .regla_determinista, resumen := "Efecto de la omisión de indicar condición de acuse de recibo sobre el envío.", funcionesAsociadas := ["mensajeConsideradoEnviadoArt244"] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Plazo mínimo de 24 horas para fijar requerimiento de acuse de recibo.", funcionesAsociadas := ["plazoMinimoAcuseReciboHorasArt245", "plazoFijadoAcuseValidoArt245"] }
  , { unidadId := "art-246", categoria := .regla_determinista, resumen := "Inclusión íntegra de condiciones generales en comunicaciones electrónicas.", funcionesAsociadas := ["condicionesGeneralesElectronicasValidasArt246"] }
  , { unidadId := "art-247", categoria := .regla_derrotable, resumen := "Lugar de expedición y recepción del mensaje de datos por establecimiento o residencia.", funcionesAsociadas := ["CriterioLugarMensajeArt247", "determinarLugarMensajeArt247"] }
  , { unidadId := "art-248", categoria := .definicion, resumen := "Definición de pago directo y pago por equivalencia indemnizatorio.", funcionesAsociadas := ["ModalidadPagoArt248", "esPagoPorEquivalenciaArt248"] }
  , { unidadId := "art-249", categoria := .regla_determinista, resumen := "Pago en dólares estadounidenses o en divisa extranjera según cotización vigente.", funcionesAsociadas := ["pagoMonetarioValidoArt249"] }
  , { unidadId := "art-250", categoria := .regla_derrotable, resumen := "Lugar de pago en domicilio del acreedor y traslado al del deudor por onerosidad.", funcionesAsociadas := ["lugarPagoPermitidoArt250"] }
  , { unidadId := "art-251", categoria := .regla_determinista, resumen := "Pago en monedas corrientes por su valor legal ante exclusión de piezas monetarias.", funcionesAsociadas := ["pagoMonedaCorrientePorExclusionArt251"] }
  , { unidadId := "art-252", categoria := .regla_derrotable, resumen := "Aplicación de ley ecuatoriana a ejecución de contratos extranjeros exigibles en Ecuador.", funcionesAsociadas := ["aplicaLeyEcuatorianaEjecucionArt252"] }
  , { unidadId := "art-253", categoria := .regla_determinista, resumen := "Conversión obligatoria de medidas extranjeras a medidas legales del Ecuador.", funcionesAsociadas := ["requiereConversionMedidasEcuadorArt253"] }
  , { unidadId := "art-254", categoria := .regla_determinista, resumen := "Uso obligatorio de medidas del lugar de cumplimiento cuando no estén autorizadas por ley.", funcionesAsociadas := ["aplicaMedidaUsualLugarCumplimientoArt254"] }
  , { unidadId := "art-255", categoria := .regla_derrotable, resumen := "Inexigibilidad de aceptación de pago anticipado salvo norma legal en contrario.", funcionesAsociadas := ["acreedorObligadoAceptarPagoAnticipadoArt255"] }
  , { unidadId := "art-256", categoria := .regla_determinista, resumen := "Inexigibilidad de recepción de cumplimiento parcial para el acreedor.", funcionesAsociadas := ["acreedorObligadoAceptarPagoParcialArt256"] }
  , { unidadId := "art-257", categoria := .regla_determinista, resumen := "Derecho del deudor que paga a exigir la respectiva factura.", funcionesAsociadas := ["tieneDerechoExigirFacturaArt257"] }
  , { unidadId := "art-258", categoria := .regla_determinista, resumen := "Presunción de pago de deudas anteriores por finiquito de deuda corriente.", funcionesAsociadas := ["presumePagoDeudasAnterioresArt258"] }
  , { unidadId := "art-259", categoria := .regla_determinista, resumen := "Derecho de rectificación y aprobación tácita de cuentas retenidas más de 6 meses.", funcionesAsociadas := ["plazoAprobacionTacitaCuentaMesesArt259", "cuentaReputadaAprobadaArt259"] }
  , { unidadId := "art-260", categoria := .regla_determinista, resumen := "Presunción de pago de cuotas anteriores de la misma carta por finiquito de cuota.", funcionesAsociadas := ["presumePagoCuotasAnterioresArt260"] }
  , { unidadId := "art-261", categoria := .regla_derrotable, resumen := "Remisión supletoria al Código Civil para imputación del pago salvo pacto.", funcionesAsociadas := ["imputacionPagoSigueCodigoCivilArt261"] }
  , { unidadId := "art-262", categoria := .regla_determinista, resumen := "Pago válido y liberatorio por transferencia efectiva a cuenta informada del acreedor.", funcionesAsociadas := ["pagoPorTransferenciaCumplidoArt262"] }
  , { unidadId := "art-263", categoria := .regla_determinista, resumen := "Prevalencia de la intención común y criterios interpretativos entre comerciantes.", funcionesAsociadas := ["CriterioInterpretacionMercantilArt263", "prevaleceIntencionPartesArt263"] }
  , { unidadId := "art-264", categoria := .regla_determinista, resumen := "Interpretación contra proferentem a favor del no comerciante en contratos mixtos.", funcionesAsociadas := ["interpretaDudaAFavorNoComercianteArt264"] }
  , { unidadId := "art-265", categoria := .regla_determinista, resumen := "Reglas de prevalencia idiomática en contratos redactados en varios idiomas.", funcionesAsociadas := ["VersionIdiomaPrevalenteArt265", "versionIdiomaPrevalenteArt265"] }
  , { unidadId := "art-266", categoria := .regla_determinista, resumen := "Prohibición de contradecir un acuerdo previamente celebrado con la contraparte.", funcionesAsociadas := ["actuacionConformeAcuerdoArt266"] }
  , { unidadId := "art-267", categoria := .regla_derrotable, resumen := "Valor interpretativo de usos del comercio internacional salvo ilegalidad.", funcionesAsociadas := ["usoInternacionalAplicableArt267"] }
  , { unidadId := "art-268", categoria := .regla_derrotable, resumen := "Admisibilidad amplia de prueba testimonial en actos mercantiles salvo prohibición legal.", funcionesAsociadas := ["pruebaTestigosAdmisibleArt268"] }
  , { unidadId := "art-269", categoria := .regla_determinista, resumen := "Sanción de inexistencia ante omisión de solemnidad escrita exigida por ley mercantil.", funcionesAsociadas := ["contratoConSolemnidadEscritaValidoArt269"] }
  , { unidadId := "art-270", categoria := .regla_derrotable, resumen := "Aplicación supletoria de prueba civil en contratos sin requisito de forma escrita.", funcionesAsociadas := ["aplicaPruebaCodigoCivilArt270"] }
  , { unidadId := "art-271", categoria := .regla_derrotable, resumen := "Certeza de fecha y presunción iuris tantum en títulos valores, endosos, avales y cesiones.", funcionesAsociadas := ["fechaTituloValorPresumidaCiertaArt271"] }
  , { unidadId := "art-272", categoria := .regla_determinista, resumen := "Perfección de cesión de derechos entre partes mediante entrega o documentación electrónica/física.", funcionesAsociadas := ["cesionDerechosEfectivaEntrePartesArt272"] }
  , { unidadId := "art-273", categoria := .regla_determinista, resumen := "Oponibilidad de la cesión al deudor y terceros desde notificación o aceptación.", funcionesAsociadas := ["cesionOponibleADeudorYTercerosArt273"] }
  , { unidadId := "art-274", categoria := .regla_derrotable, resumen := "Cesión válida de créditos existentes o futuros identificables.", funcionesAsociadas := ["cesionCreditosValidaArt274"] }
  , { unidadId := "art-275", categoria := .regla_determinista, resumen := "Excepciones reales oponibles al cesionario y compensación post-notificación.", funcionesAsociadas := ["TipoExcepcionCesionArt275", "excepcionOponibleACesionarioArt275"] }
  , { unidadId := "art-276", categoria := .no_operativa, resumen := "Remisión pura a las disposiciones del Código Civil sobre efectos de cesión de derechos.", funcionesAsociadas := [] }
  , { unidadId := "art-277", categoria := .regla_determinista, resumen := "Exigencia de consentimiento de la contraparte para la cesión de contrato.", funcionesAsociadas := ["cesionContratoValidaArt277"] }
  , { unidadId := "art-278", categoria := .regla_determinista, resumen := "Acuerdo de liberación total o parcial del cedente entre cedente y cesionario.", funcionesAsociadas := ["AlcanceLiberacionCedenteArt278", "cedenteQuedaTotalmenteLiberadoArt278"] }
  , { unidadId := "art-279", categoria := .regla_determinista, resumen := "Sustitución contractual en ejecución no concluida con consentimiento previo o posterior.", funcionesAsociadas := ["sustitucionContractualEficazArt279"] }
  , { unidadId := "art-280", categoria := .regla_derrotable, resumen := "Liberación del cedente o subsistencia solidaria ante declaración de no liberación.", funcionesAsociadas := ["cedenteObligadoTrasCesionArt280"] }
  , { unidadId := "art-281", categoria := .regla_derrotable, resumen := "Oponibilidad de excepciones reales del contrato frente a personales reservadas.", funcionesAsociadas := ["excepcionCesionarioAdmisibleArt281"] }
  , { unidadId := "art-282", categoria := .regla_determinista, resumen := "Exclusión de cesiones sujetas a reglas especiales de transferencia de empresa.", funcionesAsociadas := ["excluidaCesionEnTransferenciaEmpresaArt282"] }
  , { unidadId := "art-283", categoria := .no_operativa, resumen := "Remisión pura a cesión de derechos cuando la cesión contractual involucra créditos.", funcionesAsociadas := [] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Cesión de deuda, consentimiento expreso del acreedor y solidaridad por defecto.", funcionesAsociadas := ["cesionDeudaSinSolidaridadOriginarioArt284"] }
  , { unidadId := "art-285", categoria := .regla_derrotable, resumen := "Liberación del deudor originario por el acreedor o responsabilidad solidaria supletoria.", funcionesAsociadas := ["deudorOriginarioYNuevoSolidariosArt285"] }
  , { unidadId := "art-286", categoria := .regla_determinista, resumen := "Consentimiento anticipado por escrito del acreedor y eficacia tras notificación o reconocimiento.", funcionesAsociadas := ["cesionDeudaConsentimientoAnticipadoEficazArt286"] }
  , { unidadId := "art-287", categoria := .regla_determinista, resumen := "Excepciones oponibles por el nuevo deudor y exclusión de personales y compensación del originario.", funcionesAsociadas := ["nuevoDeudorPuedeOponerArt287"] }
  , { unidadId := "art-288", categoria := .definicion, resumen := "Definición de ineficacia jurídica frente a los efectos deseados del acto.", funcionesAsociadas := ["produceEfectosDeseadosArt288"] }
  , { unidadId := "art-289", categoria := .no_operativa, resumen := "Remisión pura a la ley para la determinación de la nulidad.", funcionesAsociadas := [] }
  , { unidadId := "art-290", categoria := .regla_determinista, resumen := "Inoponibilidad a terceros por incumplimiento de requisitos legales de publicidad.", funcionesAsociadas := ["oponibleATercerosArt290"] }
  , { unidadId := "art-291", categoria := .regla_derrotable, resumen := "Conservación del acto ante nulidad parcial de cláusula no esencial.", funcionesAsociadas := ["nulidadTotalPorClausulaViciadaArt291"] }
  , { unidadId := "art-292", categoria := .regla_determinista, resumen := "Cómputo de prescripción desde exigibilidad o desde el día siguiente al vencimiento del plazo.", funcionesAsociadas := ["diasPrescripcionTranscurridosArt292"] }
  , { unidadId := "art-293", categoria := .regla_determinista, resumen := "Prohibición de declaratoria de oficio de prescripción por el juez.", funcionesAsociadas := ["juezPuedeDeclararPrescripcionArt293"] }
  , { unidadId := "art-294", categoria := .regla_determinista, resumen := "Irrepetibilidad de lo pagado en cumplimiento de una obligación prescrita.", funcionesAsociadas := ["tieneDerechoRepeticionPagoPrescritoArt294"] }
  , { unidadId := "art-295", categoria := .definicion, resumen := "Definición de contratos mercantiles e innominados o atípicos de naturaleza mercantil.", funcionesAsociadas := ["esContratoInnominadoMercantilArt295"] }
  , { unidadId := "art-296", categoria := .regla_determinista, resumen := "Compraventa mercantil y criterio cuantitativo de distinción frente a permuta.", funcionesAsociadas := ["NaturalezaContratoPrecioMixtoArt296", "calificarContratoPrecioMixtoArt296"] }
  , { unidadId := "art-297", categoria := .regla_derrotable, resumen := "Ámbito material de aplicación del título de compraventa mercantil.", funcionesAsociadas := ["aplicaTituloCompraventaMercantilArt297"] }
  , { unidadId := "art-298", categoria := .regla_determinista, resumen := "Prelación de cláusulas estipuladas, naturaleza contractual y usos entre partes.", funcionesAsociadas := ["FuenteRegulacionCompraventaArt298", "fuenteAplicableCompraventaArt298"] }
  , { unidadId := "art-299", categoria := .regla_derrotable, resumen := "Presunción supletoria de lugar de perfeccionamiento en establecimiento/residencia del comprador.", funcionesAsociadas := ["lugarPerfeccionamientoEsCompradorArt299"] }
  , { unidadId := "art-300", categoria := .regla_derrotable, resumen := "Libertad de forma verbal o escrita en compraventa mercantil salvo exigencia legal expresa.", funcionesAsociadas := ["compraventaVerbalValidaArt300"] }
  , { unidadId := "art-301", categoria := .regla_determinista, resumen := "Exigencia de forma escrita para modificar contrato que pacta modificación escrita.", funcionesAsociadas := ["modificacionContratoValidaArt301"] }
  , { unidadId := "art-302", categoria := .regla_determinista, resumen := "Terminación unilateral por incumplimiento tras 72 horas de notificación escrita o telemática.", funcionesAsociadas := ["horasGraciaTerminacionUnilateralArt302", "terminacionUnilateralEfectivaArt302"] }
  , { unidadId := "art-303", categoria := .regla_determinista, resumen := "Acciones de cumplimiento o resolución y prohibición de plazo de gracia judicial al vendedor.", funcionesAsociadas := ["juezPuedeDarPlazoGraciaEnResolucionArt303"] }
  , { unidadId := "art-304", categoria := .regla_determinista, resumen := "Obligaciones generales del vendedor: entrega, propiedad saneada, documentos y custodia.", funcionesAsociadas := ["vendedorCumpleObligacionGeneralArt304"] }
  , { unidadId := "art-305", categoria := .regla_determinista, resumen := "Lugar supletorio de entrega: porteador, lugar de producción o establecimiento del vendedor.", funcionesAsociadas := ["LugarEntregaVendedorArt305", "determinarLugarEntregaArt305"] }
  , { unidadId := "art-306", categoria := .regla_determinista, resumen := "Obligación de aviso de expedición cuando las mercaderías no estén individualizadas.", funcionesAsociadas := ["requiereAvisoExpedicionArt306"] }
  , { unidadId := "art-307", categoria := .regla_determinista, resumen := "Deber del vendedor de concertar contratos de transporte adecuados y usuales.", funcionesAsociadas := ["gestionTransporteAdecuadaArt307"] }
  , { unidadId := "art-308", categoria := .regla_determinista, resumen := "Deber de entregar información disponible para contratación de seguro por el comprador.", funcionesAsociadas := ["obligadoInformarParaSeguroArt308"] }
  , { unidadId := "art-309", categoria := .regla_determinista, resumen := "Momento de entrega en fecha fijada, dentro de plazo o de forma inmediata.", funcionesAsociadas := ["ReglaMomentoEntregaArt309", "momentoEntregaArt309"] }
  , { unidadId := "art-310", categoria := .regla_determinista, resumen := "Entrega de documentos, subsanación anticipada y responsabilidad por detención aduanera/autoridad.", funcionesAsociadas := ["subsanacionDocumentosAnticipadaPermitidaArt310"] }
  , { unidadId := "art-311", categoria := .regla_derrotable, resumen := "Irrescindibilidad por lesión en obligaciones mercantiles salvo inmuebles y vicios redhibitorios.", funcionesAsociadas := ["procedeRescisionPorLesionMercantilArt311"] }
  , { unidadId := "art-312", categoria := .regla_determinista, resumen := "Conformidad contractual en cantidad, calidad, tipo y envase o embalaje.", funcionesAsociadas := ["entregaConformeContratoArt312"] }
  , { unidadId := "art-313", categoria := .regla_derrotable, resumen := "Criterios supletorios de conformidad: uso ordinario, especial, muestra y embalaje.", funcionesAsociadas := ["mercaderiaConformeSubsidiariaArt313"] }
  , { unidadId := "art-314", categoria := .regla_determinista, resumen := "Exoneración del vendedor por falta de conformidad conocida o no ignorable al contratar.", funcionesAsociadas := ["vendedorExentoConformidadArt314"] }
  , { unidadId := "art-315", categoria := .regla_determinista, resumen := "Responsabilidad por falta de conformidad al transmitirse el riesgo o bajo garantía.", funcionesAsociadas := ["vendedorResponsableConformidadArt315"] }
  , { unidadId := "art-316", categoria := .regla_derrotable, resumen := "Examen de mercaderías en plazo máximo de 7 días desde entrega o llegada a destino.", funcionesAsociadas := ["plazoExamenMercaderiasDiasArt316", "examenMercaderiasEnPlazoArt316"] }
  , { unidadId := "art-317", categoria := .regla_determinista, resumen := "Caducidad del reclamo por inconformidad si no se comunica especificándola en 7 días.", funcionesAsociadas := ["plazoAvisoInconformidadDiasArt317", "conservaDerechoInconformidadArt317"] }
  , { unidadId := "art-318", categoria := .regla_determinista, resumen := "Derecho a rechazar no conformes, consumación parcial por aceptación y remedios.", funcionesAsociadas := ["compradorObligadoAceptarNoConformesArt318", "ventaConsumadaPorAceptacionArt318"] }
  , { unidadId := "art-319", categoria := .regla_derrotable, resumen := "Entrega libre de gravámenes, derechos o pretensiones de terceros salvo aceptación.", funcionesAsociadas := ["entregaLibreDeGravamenesValidaArt319"] }
  , { unidadId := "art-320", categoria := .no_operativa, resumen := "Cláusula remisoria introductoria de derechos del comprador ante incumplimiento del vendedor.", funcionesAsociadas := [] }
  , { unidadId := "art-321", categoria := .regla_derrotable, resumen := "Derecho del comprador a exigir cumplimiento salvo acción incompatible ejercida.", funcionesAsociadas := ["puedeExigirCumplimientoArt321"] }
  , { unidadId := "art-322", categoria := .regla_determinista, resumen := "Derecho del comprador a exigir reparación de mercaderías no conformes al notificar.", funcionesAsociadas := ["puedeExigirReparacionArt322"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ccom_b3_arras_no_exoneran_cumplimiento_art235 :
    ∀ (b : Bool), exoneraCumplimientoPorArrasArt235 b = false := by
  intro b
  rfl

theorem thm_ccom_b3_recepcion_mensaje_no_implica_aceptacion_art243 :
    ∀ (r c a : Bool), recepcionOAperturaImplicaAceptacionArt243 r c a = false := by
  intro r c a
  rfl

theorem thm_ccom_b3_juez_no_declara_prescripcion_de_oficio_art293 :
    juezPuedeDeclararPrescripcionArt293 false = false := by
  rfl

theorem thm_ccom_b3_irrepetibilidad_pago_prescrito_art294 :
    ∀ (b : Bool), tieneDerechoRepeticionPagoPrescritoArt294 b = false := by
  intro b
  rfl

theorem thm_ccom_b3_sin_plazo_gracia_en_resolucion_art303 :
    ∀ (b : Bool), juezPuedeDarPlazoGraciaEnResolucionArt303 b = false := by
  intro b
  rfl

theorem thm_ccom_b3_terminacion_unilateral_exige_72h_art302 :
    ∀ (n c : Bool) (h : Horas),
      h.valor < 72 → terminacionUnilateralEfectivaArt302 n c h = false := by
  intro n c h hh
  unfold terminacionUnilateralEfectivaArt302 horasGraciaTerminacionUnilateralArt302
  have hf : decide (h.valor ≥ 72) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_ccom_b3_cuenta_no_objetada_aprobada_tras_6_meses_art259 :
    ∀ (m : Meses),
      m.valor ≤ 6 → cuentaReputadaAprobadaArt259 false m = false := by
  intro m hm
  unfold cuentaReputadaAprobadaArt259 plazoAprobacionTacitaCuentaMesesArt259
  have hf : decide (m.valor > 6) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_ccom_b3_examen_y_aviso_caducan_tras_7_dias_art316_317 :
    ∀ (t l e : Bool) (d : Dias),
      d.valor > 7 →
      examenMercaderiasEnPlazoArt316 t l d = false ∧
      conservaDerechoInconformidadArt317 e d = false := by
  intro t l e d hd
  unfold examenMercaderiasEnPlazoArt316 plazoExamenMercaderiasDiasArt316
    conservaDerechoInconformidadArt317 plazoAvisoInconformidadDiasArt317
  have hf : decide (d.valor ≤ 7) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_ccom_b3_permuta_si_cosa_supera_dinero_art296 :
    ∀ (dinero cosa : CentavosUSD),
      cosa.valor > dinero.valor →
      calificarContratoPrecioMixtoArt296 dinero cosa = .permuta := by
  intro dinero cosa h
  unfold calificarContratoPrecioMixtoArt296
  simp [h]

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    cumplimientoObligacionArt218 .deResultado true false = true ∧
    cumplimientoObligacionArt218 .deMedios false true = true ∧
    esContratoMercantilArt219 true true = true ∧
    esContratoMercantilArt219 false true = false ∧
    diferimientoPlazoPermitidoArt220 true false false = true ∧
    diferimientoPlazoPermitidoArt220 true false true = false ∧
    responsabilidadRupturaNegociacionesArt221 false true true = true ∧
    responsabilidadRupturaNegociacionesArt221 false true false = false ∧
    seAgotaEnUnSoloActoArt222 .ejecucionInstantanea = true ∧
    seAgotaEnUnSoloActoArt222 .tractoSucesivo = false ∧
    efectoResolucionInstantaneaArt223 true true true = .restitucionReciprocaEspecie ∧
    efectoResolucionInstantaneaArt223 true true false = .indemnizacionDanosYPerjuicios ∧
    obligacionesEjecutadasReputadasCumplidasArt224 true true = true ∧
    aplicaCondicionResolutoriaTacitaArt224 true = true ∧
    calificarPropuestaArt225 true true true false = .ofertaVinculante ∧
    calificarPropuestaArt225 true true false false = .invitacionAHacerOfertas ∧
    propuestaVerbalVinculanteArt226 true false false = true ∧
    propuestaVerbalVinculanteArt226 false true false = false ∧
    aceptacionEscritaEnPlazoArt227 false false ⟨2⟩ = true ∧
    aceptacionEscritaEnPlazoArt227 false false ⟨3⟩ = true ∧
    aceptacionEscritaEnPlazoArt227 false false ⟨4⟩ = false ∧
    contratoPerfeccionadoArt228 true false false false = true ∧
    contratoPerfeccionadoArt228 true false true false = false ∧
    aceptacionOportunaConFeriadoArt229 ⟨4⟩ ⟨3⟩ true true = true ∧
    aceptacionOportunaConFeriadoArt229 ⟨4⟩ ⟨3⟩ false true = false ∧
    ofertaVigenteArt230 false false = true ∧
    debeIndemnizarPorRetractacionArt230 true false true false = true ∧
    esNuevaPropuestaArt231 true false false false false = true ∧
    esNuevaPropuestaArt231 false false false false false = false ∧
    lugarEfectosContratoArt232 false = .residenciaAceptante ∧
    fueroJudicialOferenteAdmisibleArt232 true false = true := by
  decide

example :
    ofertaPublicaExigibleArt233 false false ⟨0⟩ false = true ∧
    ofertaPublicaExigibleArt233 false false ⟨1⟩ false = true ∧
    ofertaPublicaExigibleArt233 false false ⟨2⟩ false = false ∧
    precioPublicitadoValidoArt233 true false = true ∧
    precioPublicitadoValidoArt233 true true = false ∧
    arrasPermitenArrepentirseArt234 true = true ∧
    arrasPermitenArrepentirseArt234 false = false ∧
    exoneraCumplimientoPorArrasArt235 true = false ∧
    procedeDevolucionArrasArt236 true false = true ∧
    exigibleEnDiaPagoArt237 true true = true ∧
    exigibleEnDiaPagoArt237 true false = false ∧
    actoElectronicoValidoArt238 false true true = true ∧
    actoElectronicoValidoArt238 false true false = false ∧
    contratoSistemaAutomatizadoValidoArt239 true = true ∧
    mensajeAtribuibleAProponenteArt240 .sistemaProgramadoAutomatico = true ∧
    mensajeAtribuibleAProponenteArt240 .terceroNoAutorizado = false ∧
    mensajeDatosEmitidoArt241 true false = true ∧
    mensajeDatosRecibidoArt242 true true false = true ∧
    recepcionOAperturaImplicaAceptacionArt243 true true true = false ∧
    mensajeConsideradoEnviadoArt244 true = true ∧
    mensajeConsideradoEnviadoArt244 false = false ∧
    plazoFijadoAcuseValidoArt245 ⟨23⟩ = false ∧
    plazoFijadoAcuseValidoArt245 ⟨24⟩ = true ∧
    plazoFijadoAcuseValidoArt245 ⟨25⟩ = true ∧
    condicionesGeneralesElectronicasValidasArt246 true true = true ∧
    condicionesGeneralesElectronicasValidasArt246 true false = false ∧
    determinarLugarMensajeArt247 false true true = .establecimientoOperacionSubyacente ∧
    determinarLugarMensajeArt247 false false false = .residenciaHabitual ∧
    esPagoPorEquivalenciaArt248 .pagoPorEquivalencia = true ∧
    esPagoPorEquivalenciaArt248 .dar = false ∧
    pagoMonetarioValidoArt249 true false false false = true ∧
    lugarPagoPermitidoArt250 false false false true true true = true ∧
    pagoMonedaCorrientePorExclusionArt251 true true = true := by
  decide

example :
    aplicaLeyEcuatorianaEjecucionArt252 true false = true ∧
    aplicaLeyEcuatorianaEjecucionArt252 true true = false ∧
    requiereConversionMedidasEcuadorArt253 true = true ∧
    aplicaMedidaUsualLugarCumplimientoArt254 false true = true ∧
    acreedorObligadoAceptarPagoAnticipadoArt255 false = false ∧
    acreedorObligadoAceptarPagoParcialArt256 false = false ∧
    tieneDerechoExigirFacturaArt257 true = true ∧
    presumePagoDeudasAnterioresArt258 true true = true ∧
    cuentaReputadaAprobadaArt259 false ⟨5⟩ = false ∧
    cuentaReputadaAprobadaArt259 false ⟨6⟩ = false ∧
    cuentaReputadaAprobadaArt259 false ⟨7⟩ = true ∧
    cuentaReputadaAprobadaArt259 true ⟨8⟩ = false ∧
    presumePagoCuotasAnterioresArt260 true true = true ∧
    imputacionPagoSigueCodigoCivilArt261 false = true ∧
    pagoPorTransferenciaCumplidoArt262 true true = true ∧
    prevaleceIntencionPartesArt263 true .conductaPosterior = true ∧
    interpretaDudaAFavorNoComercianteArt264 true true = true ∧
    versionIdiomaPrevalenteArt265 true false = .versionPactadaPrevalente ∧
    versionIdiomaPrevalenteArt265 true true = .versionRedaccionOriginaria ∧
    actuacionConformeAcuerdoArt266 false = true ∧
    usoInternacionalAplicableArt267 true false = true ∧
    pruebaTestigosAdmisibleArt268 false = true ∧
    contratoConSolemnidadEscritaValidoArt269 true false = false ∧
    aplicaPruebaCodigoCivilArt270 false false = true ∧
    fechaTituloValorPresumidaCiertaArt271 true false = true ∧
    cesionDerechosEfectivaEntrePartesArt272 true true false = true ∧
    cesionOponibleADeudorYTercerosArt273 true false = true ∧
    cesionCreditosValidaArt274 true = true ∧
    excepcionOponibleACesionarioArt275 .naturalezaYValidezCredito false = true ∧
    excepcionOponibleACesionarioArt275 .personalConAcreedorOriginal true = false ∧
    excepcionOponibleACesionarioArt275 .compensacionConNuevoAcreedor true = true := by
  decide

example :
    cesionContratoValidaArt277 true = true ∧
    cedenteQuedaTotalmenteLiberadoArt278 .liberacionTotal = true ∧
    cedenteQuedaTotalmenteLiberadoArt278 .liberacionParcial = false ∧
    sustitucionContractualEficazArt279 false true false false = true ∧
    cedenteObligadoTrasCesionArt280 true ⟨100⟩ = true ∧
    cedenteObligadoTrasCesionArt280 true ⟨0⟩ = false ∧
    excepcionCesionarioAdmisibleArt281 false true = true ∧
    excluidaCesionEnTransferenciaEmpresaArt282 true = true ∧
    cesionDeudaSinSolidaridadOriginarioArt284 false true = true ∧
    deudorOriginarioYNuevoSolidariosArt285 false false = true ∧
    cesionDeudaConsentimientoAnticipadoEficazArt286 true true false = true ∧
    nuevoDeudorPuedeOponerArt287 true false false = true ∧
    nuevoDeudorPuedeOponerArt287 true false true = false ∧
    produceEfectosDeseadosArt288 false = true ∧
    oponibleATercerosArt290 true true = true ∧
    nulidadTotalPorClausulaViciadaArt291 true true = true ∧
    diasPrescripcionTranscurridosArt292 true ⟨10⟩ ⟨9⟩ = ⟨9⟩ ∧
    juezPuedeDeclararPrescripcionArt293 true = true ∧
    tieneDerechoRepeticionPagoPrescritoArt294 true = false ∧
    esContratoInnominadoMercantilArt295 false true = true ∧
    calificarContratoPrecioMixtoArt296 ⟨100⟩ ⟨100⟩ = .compraventa ∧
    calificarContratoPrecioMixtoArt296 ⟨100⟩ ⟨101⟩ = .permuta ∧
    aplicaTituloCompraventaMercantilArt297 true false false false = true ∧
    fuenteAplicableCompraventaArt298 false false = .usosYPracticasPartes ∧
    lugarPerfeccionamientoEsCompradorArt299 false false = true ∧
    compraventaVerbalValidaArt300 false true = true ∧
    modificacionContratoValidaArt301 true false = false := by
  decide

example :
    terminacionUnilateralEfectivaArt302 true false ⟨71⟩ = false ∧
    terminacionUnilateralEfectivaArt302 true false ⟨72⟩ = true ∧
    terminacionUnilateralEfectivaArt302 true false ⟨73⟩ = true ∧
    terminacionUnilateralEfectivaArt302 true true ⟨80⟩ = false ∧
    juezPuedeDarPlazoGraciaEnResolucionArt303 true = false ∧
    vendedorCumpleObligacionGeneralArt304 true true true true = true ∧
    determinarLugarEntregaArt305 false true false = .primerPorteador ∧
    requiereAvisoExpedicionArt306 false false = true ∧
    gestionTransporteAdecuadaArt307 true true = true ∧
    obligadoInformarParaSeguroArt308 false true = true ∧
    momentoEntregaArt309 false false = .inmediato ∧
    subsanacionDocumentosAnticipadaPermitidaArt310 true false = true ∧
    procedeRescisionPorLesionMercantilArt311 false = false ∧
    entregaConformeContratoArt312 true true true true = true ∧
    mercaderiaConformeSubsidiariaArt313 false true true true true = true ∧
    vendedorExentoConformidadArt314 true = true ∧
    vendedorResponsableConformidadArt315 true false = true ∧
    examenMercaderiasEnPlazoArt316 false false ⟨6⟩ = true ∧
    examenMercaderiasEnPlazoArt316 false false ⟨7⟩ = true ∧
    examenMercaderiasEnPlazoArt316 false false ⟨8⟩ = false ∧
    conservaDerechoInconformidadArt317 true ⟨6⟩ = true ∧
    conservaDerechoInconformidadArt317 true ⟨7⟩ = true ∧
    conservaDerechoInconformidadArt317 true ⟨8⟩ = false ∧
    compradorObligadoAceptarNoConformesArt318 true = false ∧
    ventaConsumadaPorAceptacionArt318 true = true ∧
    entregaLibreDeGravamenesValidaArt319 true false = false ∧
    puedeExigirCumplimientoArt321 false = true ∧
    puedeExigirReparacionArt322 true true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque03
