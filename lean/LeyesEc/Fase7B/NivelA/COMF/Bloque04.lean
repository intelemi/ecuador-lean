import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COMF.Bloque04

Formalización granular integral de las 127 unidades del Bloque04 del
**Código Orgánico Monetario y Financiero (COMF)**
(`codigo-organico-monetario-y-financiero`, Arts. 316–439.7):
- Cierre de liquidación, Seguro de Depósitos, Fondo de Liquidez (1 día / 365 días, garantías ≥ 140 %, tope 30 % activos / 100 % patrimonio técnico) y Fondo de Seguros Privados (0,7 % / 0,8 % hasta 120 % básica) (Arts. 316–351)
- Sigilo, reserva, Registro de Datos Crediticios (antigüedad 4 años, reportes 2 años, consulta terceros 3 años) y profundización financiera (60 días) (Arts. 352–360.1)
- Sector Financiero Público: creación, directorio (5 miembros, 8 días notificación, 5 años experiencia), operación > 2 %, prohibiciones, exenciones y prescripción doble (Arts. 361–388)
- Sector Financiero Privado: constitución (≥ 2 promotores, 50 % depósito, USD 11M bancos, 180 días, 6+6 meses), dividendos anticipados (min 40 % / 80 %), directorio (5–15 miembros, 2 años, 90 días junta), grupos financieros (20 %, 1 % Fintech) (Arts. 389–426)
- Entidades de Servicios Financieros (almacenes 50x patrimonio, prescripción 5 años, aviso 15 días tras 1 año), Servicios Auxiliares y Servicios Financieros Tecnológicos / Fintech (Arts. 427–439.7).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COMF.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-monetario-y-financiero"
def codigoPadre : String := "COMF"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-316", "art-317", "art-318", "art-319", "art-320", "art-321", "art-322", "art-323"
  , "art-324", "art-325", "art-326", "art-327", "art-329", "art-330", "art-331", "art-332"
  , "art-333", "art-334", "art-335", "art-336", "art-337", "art-338", "art-339", "art-340"
  , "art-341", "art-342", "art-343", "art-344", "art-345", "art-346", "art-347", "art-348"
  , "art-349", "art-350", "art-351", "art-352", "art-354", "art-355", "art-356", "art-357"
  , "art-358", "art-359", "art-360", "art-360-innum-1", "art-361", "art-362", "art-365", "art-366"
  , "art-367", "art-368", "art-370", "art-371", "art-372", "art-373", "art-374", "art-375"
  , "art-376", "art-377", "art-378", "art-379", "art-380", "art-381", "art-382", "art-383"
  , "art-384", "art-385", "art-386", "art-387", "art-388", "art-389", "art-390", "art-391"
  , "art-392", "art-393", "art-394", "art-395", "art-396", "art-397", "art-398", "art-399"
  , "art-400", "art-401", "art-402", "art-403", "art-404", "art-405", "art-406", "art-407"
  , "art-408", "art-409", "art-410", "art-411", "art-412", "art-413", "art-414", "art-415"
  , "art-416", "art-417", "art-418", "art-419", "art-420", "art-421", "art-422", "art-423"
  , "art-424", "art-425", "art-426", "art-427", "art-428", "art-429", "art-430", "art-431"
  , "art-432", "art-433", "art-434", "art-435", "art-436", "art-437", "art-438", "art-439"
  , "art-439-1", "art-439-2", "art-439-3", "art-439-4", "art-439-5", "art-439-6", "art-439-7"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ModalidadDepositoArt322 where
  | cuentaCorriente
  | cuentaAhorros
  | depositoPlazoFijo
  | otraModalidadAutorizada
  | emisionObligacionLMV
  deriving DecidableEq, Repr, BEq

inductive TipoCreditoFondoLiquidezArt338 where
  | ordinario
  | extraordinario
  deriving DecidableEq, Repr, BEq

inductive CausalRestitucionFondoLiquidezArt343 where
  | exclusionYTransferencia
  | liquidacionVoluntariaOForzosa
  | excesoAporteFusion
  | ninguna
  deriving DecidableEq, Repr, BEq

inductive ExcepcionSigiloArt354 where
  | juezOFiscalia
  | tenedorChequeSinFondos
  | organismoControlOSRI
  | jprfViaControl
  | divulgacionSituacionPublicaControl
  | convenioReciprocoAntidelincuencia
  | convenioReciprocoControlTributarioBancario
  | disposicionLegalExpresa
  | ninguna
  deriving DecidableEq, Repr, BEq

inductive ProhibicionPublicaArt385 where
  | creditoFueraPoliticaOJPRF
  | garantiaRealBajoMontoJPRF
  | condonarDeuda
  | donarAPrivadoSinExcepcionCOPLAFIP
  deriving DecidableEq, Repr, BEq

inductive EntidadServicioFinancieroArt427 where
  | almacenGeneralDeposito
  | casaCambio
  | corporacionMercadoSecundarioHipotecas
  deriving DecidableEq, Repr, BEq

inductive OrganoControlFintech where
  | superintendenciaBancos
  | seps
  | bancoCentral
  | scvs
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes legales numéricas del Bloque04
-- ============================================================================

def plazoCreditoOrdinarioDiasArt338 : Dias := ⟨1⟩
def maxPlazoCreditoExtraordinarioDiasArt338 : Dias := ⟨365⟩
def aporteInicialMinFondoLiquidezPrivUSDArt340 : DolaresUSD := ⟨50000⟩
def bpsGarantiaCreditoExtraordinarioArt340 : PuntosBase := ⟨14000⟩
def bpsMaxExposicionActivosFondoLiquidezArt341 : PuntosBase := ⟨3000⟩
def bpsMaxExposicionPatrimonioFondoLiquidezArt341 : PuntosBase := ⟨10000⟩

def bpsMaxContribBasicaFondoSegurosArt349 : PuntosBase := ⟨70⟩
def bpsMaxContribVariableFondoSegurosArt349 : PuntosBase := ⟨80⟩
def bpsTopeVariableSobreBasicaArt349 : PuntosBase := ⟨12000⟩

def maxAntiguedadInfoCrediticiaAniosArt358 : Anios := ⟨4⟩
def ventanaReporteCrediticioAniosArt358 : Anios := ⟨2⟩
def ventanaConsultaTercerosAniosArt360 : Anios := ⟨3⟩
def maxDiasInicioRecaudacionPublicaArt360_1 : Dias := ⟨60⟩

def totalMiembrosDirectorioPublicoArt373 : Nat := 5
def diasNotificacionDesignacionPublicaArt373 : Dias := ⟨8⟩
def minExperienciaDirectorYGerentePublicoAniosArt374 : Anios := ⟨5⟩
def bpsUmbralOperacionDirectorioPublicoArt375 : PuntosBase := ⟨200⟩
def bpsUmbralConsolidacionInversionPublicaArt384 : PuntosBase := ⟨5000⟩
def factorMultiplicadorPrescripcionPublicaArt386 : Nat := 2

def minPromotoresPrivadaArt389 : Nat := 2
def bpsDepositoIntegracionCapitalArt391 : PuntosBase := ⟨5000⟩
def bpsCalificacionPromotorOAccionistaArt391 : PuntosBase := ⟨600⟩
def capitalMinimoBancoPrivadoUSDArt392 : DolaresUSD := ⟨11000000⟩
def plazoTramiteConstitucionDiasArt393 : Dias := ⟨180⟩
def plazoImplementacionBaseMesesArt395 : Meses := ⟨6⟩
def plazoImplementacionAmpliacionMesesArt395 : Meses := ⟨6⟩
def bpsCapitalPagadoAutorizacionArt396 : PuntosBase := ⟨10000⟩

def minAccionistasPrivadaArt399 : Nat := 2
def valorNominalBaseAccionArt401 : Nat := 100
def minCalificadorasCapitalizacionArt403 : Nat := 2
def bpsMaxDividendoUtilidadCorrienteArt406 : PuntosBase := ⟨4000⟩
def bpsMaxDividendoUtilidadAnteriorArt406 : PuntosBase := ⟨8000⟩
def plazoJuntaOrdinariaDiasArt408 : Dias := ⟨90⟩
def minDirectoresPrivadaArt409 : Nat := 5
def maxDirectoresPrivadaArt409 : Nat := 15
def maxPeriodoDirectorPrivadaAniosArt409 : Anios := ⟨2⟩
def diasNotificacionDesignacionPrivadaArt409 : Dias := ⟨8⟩
def bpsUmbralOperacionDirectorioPrivadoArt410 : PuntosBase := ⟨200⟩
def convocatoriasInoperanciaDirectorioArt411 : Nat := 2
def diasConvocatoriaTrasRemocionArt412 : Dias := ⟨3⟩
def diasPlazoLiquidacionPorInoperanciaArt412 : Dias := ⟨30⟩
def diasRemisionActaObservacionesSBArt414 : Dias := ⟨1⟩

def bpsDependenciaGrupoFinancieroArt419 : PuntosBase := ⟨2000⟩
def bpsMaxInversionBancoEnFintechArt419 : PuntosBase := ⟨100⟩
def factorMaxCertificadosPatrimonioAlmacenArt430 : Nat := 50
def aniosPrescripcionCertificadoAlmacenArt430 : Anios := ⟨5⟩
def diasAvisoPrevioVentaMartilloArt431 : Dias := ⟨15⟩
def aniosSinPagoParaMartilloArt431 : Anios := ⟨1⟩

-- ============================================================================
-- 3. Funciones ejecutables puras y totales por artículo
-- ============================================================================

/-- Art. 316 COMF: valores no reclamados dentro del plazo en liquidación pueden usarse
    para pago de acreencias respetando el orden del Art. 315. -/
def destinoValoresNoReclamadosEnProcesoArt316
    (vencioPlazoReclamo respetaOrdenArt315 : Bool) : Bool :=
  vencioPlazoReclamo && respetaOrdenArt315

/-- Art. 317 COMF: al concluir liquidación, valores monetarios no reclamados van a Cuenta Única
    del Tesoro Nacional y el resto de activos a la entidad de gestión inmobiliaria del Estado. -/
def destinoActivosNoReclamadosCierreArt317 (esValorMonetario : Bool) : String :=
  if esValorMonetario then "cuenta_unica_tesoro_nacional"
  else "gestion_inmobiliaria_estado"

/-- Art. 318 COMF: conciliación, cierre contable, informe final y extinción con exclusión del Catastro. -/
def cierreYExtincionLiquidacionArt318
    (conciliacionYCierreRealizados informePresentadoYNotificado : Bool) : Bool :=
  conciliacionYCierreRealizados && informePresentadoYNotificado

/-- Art. 320 COMF: obligación de entidades privadas y SFPS de aportar al Seguro de Depósitos
    y Fondo de Liquidez. -/
def obligadoAportarCOSEDEYLiquidezArt320 (esPrivadoOSFPS : Bool) : Bool :=
  esPrivadoOSFPS

/-- Art. 322 COMF: modalidades de depósito elegibles en entidades autorizadas privadas y SFPS. -/
def depositoModalidadElegibleSeguroArt322
    (entidadAutorizadaPrivadaOSFPS : Bool) (modalidad : ModalidadDepositoArt322) : Bool :=
  if !entidadAutorizadaPrivadaOSFPS then false
  else match modalidad with
    | .emisionObligacionLMV => false
    | _ => true

/-- Art. 323 COMF: exclusiones de cobertura del Seguro de Depósitos (vinculados, socios/admin SFPS,
    oficinas exterior, LMV, incumplimiento de condiciones y exceso del monto protegido). -/
def depositoProtegidoPorSeguroArt323
    (esVinculado esAdminOSocioSFPS enOficinaExterior esObligacionLMV cumpleCondicionesCodigo : Bool)
    (saldoCentavos montoProtegidoCentavos : CentavosUSD) : CentavosUSD :=
  if esVinculado || esAdminOSocioSFPS || enOficinaExterior || esObligacionLMV || !cumpleCondicionesCodigo then ⟨0⟩
  else ⟨min saldoCentavos.valor montoProtegidoCentavos.valor⟩

/-- Art. 325 COMF: naturaleza pública, inembargabilidad y exención tributaria de recursos y
    fideicomisos del Seguro de Depósitos, con responsabilidad de contribuyentes limitada a aportes. -/
def recursoSeguroDepositosInembargableYExentoArt325 (esRecursoSeguroDepositos : Bool) : Bool :=
  esRecursoSeguroDepositos

/-- Art. 329 COMF: exigibilidad del pago del Seguro de Depósitos desde notificación de declaratoria
    de liquidación forzosa a COSEDE. -/
def derechoPagoSeguroExigibleArt329 (notificadaLiquidacionForzosaACOSEDE : Bool) : Bool :=
  notificadaLiquidacionForzosaACOSEDE

/-- Art. 330 COMF: COSEDE adquiere el derecho de cobro de la acreencia por el valor pagado. -/
def adquiereCobroCOSEDEPorPagoArt330 (valorPagado : CentavosUSD) : CentavosUSD :=
  valorPagado

/-- Art. 331 COMF: subrogación probatoria suficiente mediante cualquier mecanismo de transferencia
    efectuada al beneficiario por el Seguro de Depósitos. -/
def subrogacionProbatoriaCOSEDEArt331 (transferenciaEfectuada : Bool) : Bool :=
  transferenciaEfectuada

/-- Art. 333 COMF: elegibilidad de entidades privadas y SFPS al Fondo de Liquidez condicionada
    a patrimonio técnico conforme Art. 190 y administración reglamentaria de liquidez. -/
def elegiblePrestamoFondoLiquidezArt333
    (esPrivadaOSFPS cumplePatrimonioArt190 administraLiquidezConformeNorma : Bool) : Bool :=
  esPrivadaOSFPS && cumplePatrimonioArt190 && administraLiquidezConformeNorma

/-- Art. 335 COMF: inembargabilidad de recursos privados del Fondo de Liquidez salvo para pago
    de operaciones de ventanilla de redescuento e inversión doméstica de excedentes. -/
def afectableRecursoFondoLiquidezArt335 (esRedescuentoOInversionDomestica : Bool) : Bool :=
  esRedescuentoOInversionDomestica

/-- Art. 337 COMF: inversión prudencial del Fondo de Liquidez con prohibición absoluta de invertir
    en bonos emitidos por el Ministerio de Finanzas. -/
def inversionFondoLiquidezPermitidaArt337
    (cumpleSeguridadLiquidezDiversifRentabilidad esBonoMinFinanzas : Bool) : Bool :=
  cumpleSeguridadLiquidezDiversifRentabilidad && !esBonoMinFinanzas

/-- Art. 338 COMF: plazos de créditos ordinarios (1 día hábil renovable) y extraordinarios
    (máximo 365 días) del Fondo de Liquidez. -/
def plazoCreditoFondoLiquidezValidoArt338
    (tipo : TipoCreditoFondoLiquidezArt338) (diasPlazo : Dias) : Bool :=
  match tipo with
  | .ordinario => decide (diasPlazo.valor ≤ plazoCreditoOrdinarioDiasArt338.valor)
  | .extraordinario => decide (diasPlazo.valor ≤ maxPlazoCreditoExtraordinarioDiasArt338.valor)

/-- Art. 339 COMF: monto máximo de crédito ordinario hasta el aporte efectuado al Fondo de Liquidez. -/
def montoCreditoOrdinarioFondoLiquidezValidoArt339
    (montoCredito aporteEfectuado : DolaresUSD) : Bool :=
  decide (montoCredito.valor ≤ aporteEfectuado.valor)

/-- Art. 340 COMF: aporte inicial mínimo de USD 50.000 al fideicomiso de garantía en sector privado
    y garantías ≥ 140 % del monto de cada crédito extraordinario. -/
def cumpleGarantiaFondoLiquidezArt340
    (esSectorPrivado : Bool) (aporteInicialUSD : DolaresUSD)
    (requiereCreditoExtraordinario : Bool) (garantiaAdecuadaUSD creditoExtraordinarioUSD : DolaresUSD) : Bool :=
  let inicialOk := !esSectorPrivado ||
    decide (aporteInicialUSD.valor ≥ aporteInicialMinFondoLiquidezPrivUSDArt340.valor)
  let extraOk := !requiereCreditoExtraordinario ||
    decide (garantiaAdecuadaUSD.valor ≥
      aplicarPuntosBase creditoExtraordinarioUSD.valor bpsGarantiaCreditoExtraordinarioArt340)
  inicialOk && extraOk

/-- Art. 341 COMF: exposición total vigente del Fondo de Liquidez no puede exceder del 30 % de activos
    ni del 100 % del patrimonio técnico de la entidad financiera. -/
def exposicionFondoLiquidezEnLimiteArt341
    (exposicionVig activos patrimonioTecnico : DolaresUSD) : Bool :=
  decide (exposicionVig.valor ≤ aplicarPuntosBase activos.valor bpsMaxExposicionActivosFondoLiquidezArt341) &&
  decide (exposicionVig.valor ≤ aplicarPuntosBase patrimonioTecnico.valor bpsMaxExposicionPatrimonioFondoLiquidezArt341)

/-- Art. 342 COMF: verificación anual de cuentas del Fondo de Liquidez por auditoría externa calificada. -/
def auditoriaFondoLiquidezCalificadaArt342
    (verificacionAnualRealizada auditorCalificadoPorSBOSep : Bool) : Bool :=
  verificacionAnualRealizada && auditorCalificadoPorSBOSep

/-- Art. 343 COMF: procedencia de restitución de aportes al Fondo de Liquidez en los 3 supuestos legales. -/
def procedeRestitucionAporteFondoLiquidezArt343 (c : CausalRestitucionFondoLiquidezArt343) : Bool :=
  match c with
  | .ninguna => false
  | _ => true

/-- Art. 344 COMF: cobertura de garantía de seguros para pólizas vigentes con prima totalmente cancelada. -/
def polizaCubiertaFondoSegurosArt344
    (polizaVigente primaTotalCancelada enEmpresaSistemaSeguroPrivado : Bool) : Bool :=
  polizaVigente && primaTotalCancelada && enEmpresaSistemaSeguroPrivado

/-- Art. 345 COMF: exclusión de cobertura de seguro privado por sentencia de narcotráfico/lavado
    o por pólizas emitidas por compañías no constituidas legalmente en Ecuador. -/
def excluidoGarantiaSeguroPrivadoArt345
    (sentenciadoNarcoOLavado aseguradoraNoConstituidaEcuador : Bool) : Bool :=
  sentenciadoNarcoOLavado || aseguradoraNoConstituidaEcuador

/-- Art. 346 COMF: acumulación total de pólizas por persona en la aseguradora a la fecha de inicio
    de liquidación forzosa con tope de cobertura. -/
def montoComputablePolizasLiquidacionArt346
    (sumaPolizasPersona topeCobertura : CentavosUSD) : CentavosUSD :=
  ⟨min sumaPolizasPersona.valor topeCobertura.valor⟩

/-- Art. 347 COMF: activación del Fondo de Seguros Privados y subrogación de pleno derecho tras pago. -/
def activacionYSubrogacionFondoSegurosArt347
    (notificadaLiquidacionForzosa pagoRecibidoPorAsegurado : Bool) : Bool × Bool :=
  (notificadaLiquidacionForzosa, notificadaLiquidacionForzosa && pagoRecibidoPorAsegurado)

/-- Art. 348 COMF: inembargabilidad, exención tributaria y responsabilidad limitada del Fondo de Seguros. -/
def fondoSegurosInembargableYExentoArt348 (esPatrimonioFondoSeguros : Bool) : Bool :=
  esPatrimonioFondoSeguros

/-- Art. 349 COMF: contribuciones al Fondo de Seguros Privados (básica ≤ 0,7 %, variable ≤ 0,8 %
    y variable ≤ 120 % de la básica) y prohibición de gasto administrativo o activos fijos. -/
def topeVariablePorBasicaArt349 (bpsBasica : Nat) : Nat :=
  (bpsBasica * bpsTopeVariableSobreBasicaArt349.valor) / 10000

def contribucionesFondoSegurosValidasArt349
    (bpsBasica bpsVariable : PuntosBase) (destinadaAGastosAdminOActivosFijos : Bool) : Bool :=
  !destinadaAGastosAdminOActivosFijos &&
  decide (bpsBasica.valor ≤ bpsMaxContribBasicaFondoSegurosArt349.valor) &&
  decide (bpsVariable.valor ≤ bpsMaxContribVariableFondoSegurosArt349.valor) &&
  decide (bpsVariable.valor ≤ topeVariablePorBasicaArt349 bpsBasica.valor)

/-- Art. 350 COMF: inembargabilidad de contribuciones e intereses del Fondo de Seguros Privados. -/
def contribucionFondoSegurosInembargableArt350 (esContribucionOInteresFondo : Bool) : Bool :=
  esContribucionOInteresFondo

/-- Art. 351 COMF: auditoría externa anual calificada del Fondo de Seguros Privados. -/
def auditoriaFondoSegurosValidaArt351 (auditorCalificadoPorOrganoControl : Bool) : Bool :=
  auditorCalificadoPorOrganoControl

/-- Art. 352 COMF: acceso a datos personales en el SFN permitido al titular, autorizado o por ley. -/
def accesoDatosPersonalesSFNPermitidoArt352
    (esTitular cuentaConAutorizacionTitular autorizadoPorCOMF : Bool) : Bool :=
  esTitular || cuentaConAutorizacionTitular || autorizadoPorCOMF

/-- Art. 354 COMF: excepciones al sigilo y reserva y traslado de la obligación de reserva
    (no traslada responsabilidad en convenios internacionales nums. 6 y 7). -/
def aplicaExcepcionSigiloArt354
    (excepcion : ExcepcionSigiloArt354) (finJustificado : Bool) : Bool × Bool :=
  match excepcion with
  | .ninguna => (false, false)
  | .convenioReciprocoAntidelincuencia | .convenioReciprocoControlTributarioBancario =>
    (finJustificado, false)
  | _ => (finJustificado, finJustificado)

/-- Art. 355 COMF: prohibición general de divulgar información sometida a sigilo o reserva. -/
def divulgacionInfoSigiloPermitidaArt355 (sometidaASigiloOReserva : Bool) : Bool :=
  !sometidaASigiloOReserva

/-- Art. 356 COMF: deber inmediato de denunciar a Fiscalía General del Estado ante indicios de delito. -/
def debeDenunciarIndicioDelitoArt356 (conocimientoIndicioDelitoFinanciero : Bool) : Bool :=
  conocimientoIndicioDelitoFinanciero

/-- Art. 357 COMF: licitud del uso y comercialización de referencias crediticias exclusivamente para
    análisis crediticio y a sujetos legalmente autorizados. -/
def usoYComercializacionDatosCrediticiosValidoArt357
    (soloFinalidadAnalisisCrediticio clienteAutorizadoEvaluarRiesgo : Bool) : Bool :=
  soloFinalidadAnalisisCrediticio && clienteAutorizadoEvaluarRiesgo

/-- Art. 358 COMF: antigüedad máxima de datos de riesgo crediticio de 4 años y alcance de reportes
    limitado a los 2 últimos años anteriores a su expedición. -/
def vigenciaInfoYReporteCrediticioArt358
    (antiguedadDatoAnios antiguedadOperacionReporteAnios : Anios) : Bool × Bool :=
  ( decide (antiguedadDatoAnios.valor ≤ maxAntiguedadInfoCrediticiaAniosArt358.valor)
  , decide (antiguedadOperacionReporteAnios.valor ≤ ventanaReporteCrediticioAniosArt358.valor) )

/-- Art. 360 COMF: acceso irrestricto para el titular, ventana de consulta de hasta 3 años para
    terceros autorizados, prohibición de comercialización por terceros y responsabilidad objetiva
    de la fuente ante información errónea (no exonerada por ausencia de dolo o culpa). -/
def consultaRegistroCrediticioPermitidaArt360
    (esTitular terceroDebidamenteAutorizado : Bool) (antiguedadOperacionAnios : Anios)
    (finalidadAnalisisCrediticio sinComercializacionTercero : Bool) : Bool :=
  if esTitular then true
  else
    terceroDebidamenteAutorizado && finalidadAnalisisCrediticio && sinComercializacionTercero &&
    decide (antiguedadOperacionAnios.valor ≤ ventanaConsultaTercerosAniosArt360.valor)

def responsabilidadFuenteErrorCrediticioArt360
    (infoIlegalInexactaOErronea alegaAusenciaDoloOCulpa : Bool) : Bool :=
  let _ := alegaAusenciaDoloOCulpa
  infoIlegalInexactaOErronea

/-- Art. 360 innum. 1 COMF: inicio de gestión de cobro de créditos públicos en máximo 60 días
    desde autorización, bajo pena de inhabilitación en BCE y SFN. -/
def gestionRecaudacionPublicaEnPlazoArt360_innum1
    (tieneAutorizacionTitularServicio : Bool) (diasDesdeAutorizacion : Dias) : Bool :=
  tieneAutorizacionTitularServicio &&
  decide (diasDesdeAutorizacion.valor ≤ maxDiasInicioRecaudacionPublicaArt360_1.valor)

/-- Art. 361 COMF: contenido mínimo obligatorio del decreto ejecutivo de creación (7 elementos). -/
def decretoCreacionPublicaCompletoArt361
    (den obj cap pat adm dur dom : Bool) : Bool :=
  den && obj && cap && pat && adm && dur && dom

/-- Art. 362 COMF: denominación diferenciada visiblemente pública en entidades financieras públicas. -/
def denominacionEntidadPublicaValidaArt362 (haceVisibleNaturalezaPublica : Bool) : Bool :=
  haceVisibleNaturalezaPublica

/-- Art. 368 COMF: aprobación del estatuto social por directorio y posteriormente por SB. -/
def estatutoEntidadPublicaAprobadoArt368
    (aprobadoDirectorio aprobadoSuperintendencia : Bool) : Bool :=
  aprobadoDirectorio && aprobadoSuperintendencia

/-- Art. 370 COMF: facultad de entidades del sector financiero público para actuar como fiduciarios. -/
def facultadFiduciariaPublicaArt370 (esEntidadFinancieraPublica : Bool) : Bool :=
  esEntidadFinancieraPublica

/-- Art. 373 COMF: integración de 5 miembros en directorio público y notificación a superintendencia
    dentro de los 8 días siguientes a la designación. -/
def directorioPublicoYNotificacionValidosArt373
    (delegadoPresidente tresSecretariosSectoriales titularPoliticaEconomica : Nat)
    (diasNotificacion : Dias) : Bool :=
  delegadoPresidente == 1 && tresSecretariosSectoriales == 3 && titularPoliticaEconomica == 1 &&
  (delegadoPresidente + tresSecretariosSectoriales + titularPoliticaEconomica == totalMiembrosDirectorioPublicoArt373) &&
  decide (diasNotificacion.valor ≤ diasNotificacionDesignacionPublicaArt373.valor)

/-- Art. 374 COMF: calificación de idoneidad de delegados al directorio de entidad pública. -/
def delegadoDirectorioPublicoIdoneoArt374
    (ecuatoriano tercerNivelAfin : Bool) (aniosExperiencia : Anios)
    (sinConflictoInteres requisitosServidorPublico calificadoSB : Bool) : Bool :=
  ecuatoriano && tercerNivelAfin &&
  decide (aniosExperiencia.valor ≥ minExperienciaDirectorYGerentePublicoAniosArt374.valor) &&
  sinConflictoInteres && requisitosServidorPublico && calificadoSB

/-- Art. 375 num. 5 COMF: aprobación por el directorio de operaciones activas y contingentes
    que individualmente excedan el 2 % del patrimonio técnico. -/
def requiereAprobacionDirectorioOperacionArt375
    (montoOperacion patrimonioTecnico : DolaresUSD) : Bool :=
  decide (montoOperacion.valor > aplicarPuntosBase patrimonioTecnico.valor bpsUmbralOperacionDirectorioPublicoArt375)

/-- Art. 377 COMF: requisitos del Gerente General de entidad pública (cuarto nivel y ≥ 5 años exp.). -/
def gerenteGeneralPublicoIdoneoArt377
    (ecuatoriano cuartoNivelAfin : Bool) (aniosExperiencia : Anios)
    (sinConflictoInteres requisitosServidorPublico calificadoSB : Bool) : Bool :=
  ecuatoriano && cuartoNivelAfin &&
  decide (aniosExperiencia.valor ≥ minExperienciaDirectorYGerentePublicoAniosArt374.valor) &&
  sinConflictoInteres && requisitosServidorPublico && calificadoSB

/-- Art. 381 COMF: capital y reservas estatutarios no menores al mínimo fijado por JPRF. -/
def capitalReservasPublicaCumpleMinimoJPRFArt381 (capitalYReservas minimoJPRF : DolaresUSD) : Bool :=
  decide (capitalYReservas.valor ≥ minimoJPRF.valor)

/-- Art. 382 COMF: aumento de capital en entidad pública con dictamen previo del ente rector de
    finanzas públicas si compromete PGE y notificación a SB. -/
def aumentoCapitalPublicaValidoArt382
    (comprometePGE tieneDictamenFinanzasPublicas notificadoSB : Bool) : Bool :=
  (!comprometePGE || tieneDictamenFinanzasPublicas) && notificadoSB

/-- Art. 383 COMF: autorización de operaciones y permiso de funcionamiento previo en sector público. -/
def operacionEntidadPublicaAutorizadaArt383
    (autorizadaControlO_JPRF tienePermisoFuncionamiento : Bool) : Bool :=
  autorizadaControlO_JPRF && tienePermisoFuncionamiento

/-- Art. 384 COMF: consolidación obligatoria si entidad pública posee > 50 % del capital en
    entidades privadas, de seguros o valores. -/
def requiereConsolidacionInversionPublicaArt384 (bpsParticipacionCapital : PuntosBase) : Bool :=
  decide (bpsParticipacionCapital.valor > bpsUmbralConsolidacionInversionPublicaArt384.valor)

/-- Art. 385 COMF: calificación sancionatoria de prohibiciones a entidades financieras públicas
    (numerales 1, 2, 3 muy graves; numeral 4 grave con excepción del Art. 104 COPLAFIP). -/
def sancionProhibicionPublicaArt385
    (p : ProhibicionPublicaArt385) (excepcionArt104COPLAFIP : Bool) : String :=
  match p with
  | .creditoFueraPoliticaOJPRF | .garantiaRealBajoMontoJPRF | .condonarDeuda => "infraccion_muy_grave"
  | .donarAPrivadoSinExcepcionCOPLAFIP =>
    if excepcionArt104COPLAFIP then "permitido" else "infraccion_grave"

/-- Art. 386 COMF: exenciones tributarias (excepto IVA por servicios) y prescripción al doble
    del tiempo general para recuperación de créditos de entidades públicas. -/
def exencionTributariaPublicaArt386 (esIVAPorServicios : Bool) : Bool :=
  !esIVAPorServicios

def plazoPrescripcionCreditoPublicoArt386 (aniosPrescripcionGeneral : Anios) : Anios :=
  ⟨aniosPrescripcionGeneral.valor * factorMultiplicadorPrescripcionPublicaArt386⟩

/-- Art. 388 COMF: diferenciación competencial (SB/SEPS actividad financiera; CGE recursos públicos
    administrativos); actos fuera de competencia son nulos de pleno derecho. -/
def actoControlPublicoCompetenteArt388
    (esSuperintendencia esCGE sobreActividadFinanciera sobreUsoRecursosPublicosAdmin : Bool) : Bool :=
  (esSuperintendencia && sobreActividadFinanciera && !sobreUsoRecursosPublicosAdmin) ||
  (esCGE && sobreUsoRecursosPublicosAdmin && !sobreActividadFinanciera)

/-- Art. 389 COMF: constitución de entidad privada como sociedad anónima con mínimo 2 promotores. -/
def constitucionPrivadaMinimoPromotoresArt389 (esSociedadAnonima : Bool) (numPromotores : Nat) : Bool :=
  esSociedadAnonima && decide (numPromotores ≥ minPromotoresPrivadaArt389)

/-- Art. 390 COMF: reserva previa y autorización de razón social o denominación comercial ante SB. -/
def denominacionEntidadPrivadaAutorizadaArt390 (reservadaYAutorizadaSB : Bool) : Bool :=
  reservadaYAutorizadaSB

/-- Art. 391 COMF: depósito ≥ 50 % del capital mínimo en cuenta de integración y calificación
    de promotores jurídicos/socios con aporte ≥ 6 %. -/
def solicitudConstitucionPrivadaValidaArt391
    (requisitosCompletos : Bool) (depositoIntegracionUSD capitalMinimoUSD : DolaresUSD)
    (bpsAportePromotorJuridico : PuntosBase) (calificadoPorSB : Bool) : Bool :=
  let depOk := decide (depositoIntegracionUSD.valor ≥
    aplicarPuntosBase capitalMinimoUSD.valor bpsDepositoIntegracionCapitalArt391)
  let califOk := bpsAportePromotorJuridico.valor < bpsCalificacionPromotorOAccionistaArt391.valor || calificadoPorSB
  requisitosCompletos && depOk && califOk

/-- Art. 392 COMF: capital suscrito y pagado mínimo de USD 11.000.000 para bancos privados. -/
def cumpleCapitalMinimoBancoArt392
    (capitalPagadoUSD : DolaresUSD) (pagadoEnDineroOCompensacionAutorizada : Bool) : Bool :=
  pagadoEnDineroOCompensacionAutorizada &&
  decide (capitalPagadoUSD.valor ≥ capitalMinimoBancoPrivadoUSDArt392.valor)

/-- Art. 393 COMF: trámite de verificación y oposición en SB dentro de 180 días. -/
def tramiteConstitucionEnPlazoArt393 (diasTramite : Dias) (noObjecionJPRF : Bool) : Bool :=
  noObjecionJPRF && decide (diasTramite.valor ≤ plazoTramiteConstitucionDiasArt393.valor)

/-- Art. 394 COMF: causales de negativa de constitución de entidad financiera privada. -/
def procedeNegativaConstitucionArt394
    (incumpleArt391 moratoriaDeclarada objecionJPRF oposicionTerceroAceptada : Bool) : Bool :=
  incumpleArt391 || moratoriaDeclarada || objecionJPRF || oposicionTerceroAceptada

/-- Art. 395 COMF: plazo de 6 meses para implementar constitución, ampliable una sola vez hasta 6 meses. -/
def implementacionConstitucionEnPlazoArt395
    (mesesImplementacion : Meses) (ampliacionJustificadaAutorizadaAntesVencimiento : Bool) : Bool :=
  let tope :=
    if ampliacionJustificadaAutorizadaAntesVencimiento then
      plazoImplementacionBaseMesesArt395.valor + plazoImplementacionAmpliacionMesesArt395.valor
    else
      plazoImplementacionBaseMesesArt395.valor
  decide (mesesImplementacion.valor ≤ tope)

/-- Art. 396 COMF: verificación del 100 % del capital suscrito y pagado e inscripción en Catastro Público. -/
def autorizacionActividadesPrivadaValidaArt396
    (bpsCapitalPagado : PuntosBase) (inscritaCatastroPublico : Bool) : Bool :=
  decide (bpsCapitalPagado.valor ≥ bpsCapitalPagadoAutorizacionArt396.valor) && inscritaCatastroPublico

/-- Art. 397 COMF: permiso de funcionamiento por oficina operativa y exhibición al público. -/
def permisoOficinaValidoArt397 (permisoExpedido exhibidoAlPublico : Bool) : Bool :=
  permisoExpedido && exhibidoAlPublico

/-- Art. 399 COMF: mínimo 2 accionistas, exclusión de prohibidos (con salvedad Art. 443 y grupos)
    y calificación SB cuando participación ≥ 6 %. -/
def accionistaEntidadPrivadaHabilitadoArt399
    (numAccionistas : Nat) (incursoProhibicion : Bool) (bpsParticipacion : PuntosBase)
    (calificadoSB : Bool) : Bool :=
  decide (numAccionistas ≥ minAccionistasPrivadaArt399) &&
  !incursoProhibicion &&
  (bpsParticipacion.valor < bpsCalificacionPromotorOAccionistaArt391.valor || calificadoSB)

/-- Art. 400 COMF: objeto social específico sin actividades distintas a la financiera. -/
def objetoSocialPrivadaValidoArt400
    (especificoAlTipoEntidad contieneActividadesNoFinancieras : Bool) : Bool :=
  especificoAlTipoEntidad && !contieneActividadesNoFinancieras

/-- Art. 401 COMF: estatuto aprobado por Junta General y SB, sin exclusión de utilidades y
    valor nominal de acciones igual a 100 o múltiplo de 100. -/
def estatutoYValorNominalAccionValidoArt401
    (aprobadoJuntaYSB excluyeAccionistaUtilidades : Bool) (valorNominalAccion : Nat) : Bool :=
  aprobadoJuntaYSB && !excluyeAccionistaUtilidades &&
  valorNominalAccion > 0 && (valorNominalAccion % valorNominalBaseAccionArt401 == 0)

/-- Art. 403 COMF: aumento de capital mediante fuentes autorizadas; capitalización de acreencias
    por vencer requiere valoración por al menos 2 calificadoras de riesgo y autorización SB. -/
def aumentoCapitalPrivadaValidoArt403
    (esCapitalizacionAcreenciasPorVencer : Bool) (numCalificadorasRiesgo : Nat)
    (autorizacionSB fuenteLicita : Bool) : Bool :=
  if !fuenteLicita then false
  else if esCapitalizacionAcreenciasPorVencer then
    decide (numCalificadorasRiesgo ≥ minCalificadorasCapitalizacionArt403) && autorizacionSB
  else true

/-- Art. 405 COMF: procedencia de distribución de utilidades cumplidas provisiones y límites prudenciales. -/
def procedeDistribucionUtilidadesArt405
    (provisionesYReservasConstituidas cumpleLimitesSolvenciaYLiquidez : Bool) : Bool :=
  provisionesYReservasConstituidas && cumpleLimitesSolvenciaYLiquidez

/-- Art. 406 COMF: dividendo anticipado máximo igual al menor valor entre 40 % de utilidades acumuladas
    del ejercicio en curso y 80 % de la utilidad neta del ejercicio anterior. -/
def montoMaximoDividendoAnticipadoArt406
    (utilidadAcumuladaCurso utilidadNetaAnterior : DolaresUSD) : DolaresUSD :=
  let tope40 := aplicarPuntosBase utilidadAcumuladaCurso.valor bpsMaxDividendoUtilidadCorrienteArt406
  let tope80 := aplicarPuntosBase utilidadNetaAnterior.valor bpsMaxDividendoUtilidadAnteriorArt406
  ⟨min tope40 tope80⟩

def dividendoAnticipadoValidoArt406
    (cumpleArt405 autorizacionSB : Bool)
    (dividendoPropuesto utilidadAcumuladaCurso utilidadNetaAnterior : DolaresUSD) : Bool :=
  cumpleArt405 && autorizacionSB &&
  decide (dividendoPropuesto.valor ≤
    (montoMaximoDividendoAnticipadoArt406 utilidadAcumuladaCurso utilidadNetaAnterior).valor)

/-- Art. 408 COMF: celebración de junta general ordinaria dentro de los 90 días siguientes al cierre anual. -/
def juntaGeneralOrdinariaEnPlazoArt408 (diasDesdeCierreAnual : Dias) (votoEscritoYActa : Bool) : Bool :=
  decide (diasDesdeCierreAnual.valor ≤ plazoJuntaOrdinariaDiasArt408.valor) && votoEscritoYActa

/-- Art. 409 COMF: directorio privado impar de 5 a 15 miembros principales, igual número de suplentes,
    período ≤ 2 años y notificación a SB en 8 días. -/
def enRangoDirectoresPrivadaArt409 (numPrincipales : Nat) : Bool :=
  decide (numPrincipales ≥ minDirectoresPrivadaArt409) &&
  decide (numPrincipales ≤ maxDirectoresPrivadaArt409)

def directorioPrivadoValidoArt409
    (numPrincipales numSuplentes : Nat) (periodoAnios : Anios) (diasNotificacion : Dias) : Bool :=
  (numPrincipales % 2 == 1) &&
  enRangoDirectoresPrivadaArt409 numPrincipales &&
  (numSuplentes == numPrincipales) &&
  decide (periodoAnios.valor ≤ maxPeriodoDirectorPrivadaAniosArt409.valor) &&
  decide (diasNotificacion.valor ≤ diasNotificacionDesignacionPrivadaArt409.valor)

/-- Art. 410 num. 3 COMF: aprobación por directorio de operaciones > 2 % del patrimonio técnico. -/
def operacionRequiereDirectorioPrivadoArt410 (montoOperacion patrimonioTecnico : DolaresUSD) : Bool :=
  decide (montoOperacion.valor > aplicarPuntosBase patrimonioTecnico.valor bpsUmbralOperacionDirectorioPrivadoArt410)

/-- Art. 411 COMF: presunción de inoperancia por falta de quórum en 2 convocatorias sucesivas. -/
def presumeInoperanciaDirectorioArt411
    (convocatoriasSinQuorum : Nat) (notificadasEstatutariamente : Bool) : Bool :=
  notificadasEstatutariamente && decide (convocatoriasSinQuorum ≥ convocatoriasInoperanciaDirectorioArt411)

/-- Art. 412 COMF: convocatoria a junta en 3 días tras remoción de directores y plazo fatal de 30 días
    bajo sanción de liquidación forzosa. -/
def plazosRemocionDirectorioArt412 (diasConvocatoria diasSubsanacionYAcuerdo : Dias) : Bool :=
  decide (diasConvocatoria.valor ≤ diasConvocatoriaTrasRemocionArt412.valor) &&
  decide (diasSubsanacionYAcuerdo.valor ≤ diasPlazoLiquidacionPorInoperanciaArt412.valor)

/-- Art. 414 COMF: informe mensual del representante legal sobre operaciones > 2 % patrimonio técnico
    y remisión a SB de copia certificada de acta dentro de 1 día término. -/
def cumpleInformesRepresentanteLegalArt414
    (informeMensualOperacionesSobre2Pct : Bool) (diasRemisionActaObservaciones : Dias) : Bool :=
  informeMensualOperacionesSobre2Pct &&
  decide (diasRemisionActaObservaciones.valor ≤ diasRemisionActaObservacionesSBArt414.valor)

/-- Art. 415 COMF: autorización previa de SB o JPRF para operaciones del sector privado. -/
def operacionSectorPrivadoAutorizadaArt415 (autorizadaSBO_JPRF : Bool) : Bool :=
  autorizadaSBO_JPRF

/-- Art. 418 COMF: prohibición a subsidiarias y afiliadas de adquirir acciones de la matriz,
    integrantes del grupo, accionistas o sociedades no financieras. -/
def tenenciaAccionariaSubsidiariaPermitidaArt418
    (accionesGrupoOAccionistas accionesEmpresaNoFinanciera : Bool) : Bool :=
  !accionesGrupoOAccionistas && !accionesEmpresaNoFinanciera

/-- Art. 419 COMF: presunción de grupo financiero por dependencia operativa ≥ 20 % y límite del 1 %
    del patrimonio del banco privado para inversión en entidades de finanzas tecnológicas. -/
def presumeGrupoEInversionFintechBancoArt419
    (bpsDependenciaOperativa : PuntosBase) (inversionFintechUSD patrimonioBancoUSD : DolaresUSD) : Bool × Bool :=
  ( decide (bpsDependenciaOperativa.valor ≥ bpsDependenciaGrupoFinancieroArt419.valor)
  , decide (inversionFintechUSD.valor ≤
      aplicarPuntosBase patrimonioBancoUSD.valor bpsMaxInversionBancoEnFintechArt419) )

/-- Art. 420 COMF: identificación obligatoria como "Grupo Financiero" e igualdad de condiciones
    intragrupo respecto de operaciones con terceros. -/
def operacionIntragrupoValidaArt420
    (incluyeDenominacionGrupoFinanciero condicionesIgualesATerceros : Bool) : Bool :=
  incluyeDenominacionGrupoFinanciero && condicionesIgualesATerceros

/-- Art. 421 COMF: responsabilidad patrimonial de cabeza de grupo hasta por el valor porcentual
    de su participación en la integrante. -/
def topeResponsabilidadCabezaGrupoArt421
    (perdidaPatrimonialIntegranteUSD : DolaresUSD) (bpsParticipacionCabeza : PuntosBase) : DolaresUSD :=
  ⟨aplicarPuntosBase perdidaPatrimonialIntegranteUSD.valor bpsParticipacionCabeza⟩

/-- Art. 423 COMF: deducción del capital invertido en subsidiarias/afiliadas del patrimonio técnico
    de la cabeza de grupo. -/
def patrimonioTecnicoNetoGrupoArt423 (patrimonioTecnicoTotal capitalInvertidoSubsidiarias : DolaresUSD) : DolaresUSD :=
  ⟨patrimonioTecnicoTotal.valor - capitalInvertidoSubsidiarias.valor⟩

/-- Art. 424 COMF: prohibiciones específicas al sector financiero privado (socio SFPS, crédito a empleados
    fuera Art. 215, Art. 255 -> muy grave; gravámenes inmuebles sin autorización SB -> grave). -/
def prohibicionEntidadPrivadaArt424
    (esSocioSFPS creditoEmpleadoFueraArt215 gravaInmuebleSinAutorizacionSB : Bool) : String :=
  if esSocioSFPS || creditoEmpleadoFueraArt215 then "infraccion_muy_grave"
  else if gravaInmuebleSinAutorizacionSB then "infraccion_grave"
  else "cumple"

/-- Art. 428 COMF: exclusión de exclusión/transferencia, seguro de depósitos y fondo de liquidez
    para entidades de servicios financieros constituidas como S.A. de objeto específico. -/
def regimenAplicableServiciosFinancierosArt428 (esSociedadAnonimaObjetoEspecifico : Bool) : Bool × Bool :=
  (esSociedadAnonimaObjetoEspecifico, false)

/-- Art. 429 COMF: exclusividad de operaciones autorizadas por SB según objeto social. -/
def operacionServicioFinancieroAutorizadaArt429
    (autorizadaSB conformeObjetoSocial : Bool) : Bool :=
  autorizadaSB && conformeObjetoSocial

/-- Art. 430 COMF: emisión de certificados de depósito hasta 50 veces el patrimonio del almacén,
    prohibición de emisión/transferencia en favor propio/empleados, y prescripción en 5 años. -/
def certificadoDepositoAlmacenValidoArt430
    (montoCertificadosEmitidos patrimonioAlmacen : DolaresUSD)
    (aFavorPropioOEmpleados : Bool) (aniosDesdeExpedicion : Anios) : Bool × Bool :=
  let emisionOk := !aFavorPropioOEmpleados &&
    decide (montoCertificadosEmitidos.valor ≤ patrimonioAlmacen.valor * factorMaxCertificadosPatrimonioAlmacenArt430)
  let accionVigente := decide (aniosDesdeExpedicion.valor ≤ aniosPrescripcionCertificadoAlmacenArt430.valor)
  (emisionOk, accionVigente)

/-- Art. 431 COMF: procedencia de venta al martillo en almacenes generales de depósito tras 1 año
    sin pago de almacenamiento (o peligro de perecer) previo aviso escrito con al menos 15 días. -/
def ventaMartilloAlmacenProcedeArt431
    (aniosDesdeDeposito : Anios) (pagoAlmacenamiento amenazaPerecer : Bool) (diasAvisoPrevio : Dias) : Bool :=
  decide (diasAvisoPrevio.valor ≥ diasAvisoPrevioVentaMartilloArt431.valor) &&
  (amenazaPerecer || (decide (aniosDesdeDeposito.valor ≥ aniosSinPagoParaMartilloArt431.valor) && !pagoAlmacenamiento))

/-- Art. 432 COMF: prohibición a entidades de servicios financieros de captar recursos del público,
    excepto emisión de obligaciones bajo la Ley de Mercado de Valores. -/
def captacionServicioFinancieroPermitidaArt432 (emiteObligacionesLMV : Bool) : Bool :=
  emiteObligacionesLMV

/-- Art. 434 COMF: prestación de servicios auxiliares a terceros permitida sin autorización si no
    tiene capital de entidad financiera privada, o con autorización motivada SB si lo tiene. -/
def serviciosAuxiliaresATercerosPermitidoArt434
    (tieneCapitalEntidadFinanciera autorizacionMotivadaSB : Bool) : Bool :=
  !tieneCapitalEntidadFinanciera || autorizacionMotivadaSB

/-- Art. 436 COMF: calificación previa y proporcionalidad del capital de compañías auxiliares. -/
def companiaAuxiliarCalificadaArt436 (calificadaPreviamente capitalProporcionalOperaciones : Bool) : Bool :=
  calificadaPreviamente && capitalProporcionalOperaciones

/-- Art. 438 COMF: prohibición a compañías auxiliares con accionistas entidades privadas de invertir
    en el capital de otra persona jurídica. -/
def inversionAuxiliarEnOtraSociedadPermitidaArt438 (tieneAccionistaEntidadPrivada : Bool) : Bool :=
  !tieneAccionistaEntidadPrivada

/-- Art. 439.2 COMF: constitución obligatoria de Fintech como S.A. con objeto específico y exclusivo. -/
def sociedadFintechObjetoValidoArt439_2
    (esSociedadAnonima objetoExclusivoFintech : Bool) : Bool :=
  esSociedadAnonima && objetoExclusivoFintech

/-- Art. 439.3 COMF: prohibición a entidades financieras privadas de participar en el capital de Fintech. -/
def participacionPrivadaEnFintechPermitidaArt439_3 (esEntidadFinancieraPrivada : Bool) : Bool :=
  !esEntidadFinancieraPrivada

/-- Art. 439.4 COMF: calificación previa de compañías Fintech ante SB, SEPS o BCE. -/
def calificacionFintechValidaArt439_4
    (organo : OrganoControlFintech) (calificadaConCriteriosRiesgo : Bool) : Bool :=
  match organo with
  | .scvs => false
  | .superintendenciaBancos | .seps | .bancoCentral => calificadaConCriteriosRiesgo

/-- Art. 439.6 COMF: competencia de supervisión en Fintech (SCVS societario; SB/SEPS/BCE en alto riesgo). -/
def controlFintechAltoRiesgoArt439_6
    (calificadaAltoRiesgoJPRF : Bool) (organo : OrganoControlFintech) : Bool :=
  if calificadaAltoRiesgoJPRF then
    match organo with
    | .superintendenciaBancos | .seps | .bancoCentral => true
    | .scvs => false
  else
    match organo with
    | .scvs => true
    | _ => false

/-- Art. 439.7 COMF: operación dentro de entorno de pruebas regulatorias (sandbox) de SB o BCE. -/
def operacionEnSandboxFintechValidaArt439_7
    (autorizadoSBOBCE bajoSupervisionConstante : Bool) : Bool :=
  autorizadoSBOBCE && bajoSupervisionConstante

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % de las 127 unidades del Bloque04
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-316", categoria := .regla_determinista, resumen := "Uso de valores no reclamados dentro del plazo de liquidación para pagar acreencias según el orden del Art. 315.", funcionesAsociadas := ["destinoValoresNoReclamadosEnProcesoArt316"] }
  , { unidadId := "art-317", categoria := .regla_determinista, resumen := "Depósito en Cuenta Única del Tesoro Nacional de valores monetarios no reclamados al cierre y transferencia de demás activos a gestión inmobiliaria estatal.", funcionesAsociadas := ["destinoActivosNoReclamadosCierreArt317"] }
  , { unidadId := "art-318", categoria := .regla_determinista, resumen := "Conciliación, cierre contable, informe final de liquidación, extinción jurídica y exclusión del Catastro Público.", funcionesAsociadas := ["cierreYExtincionLiquidacionArt318"] }
  , { unidadId := "art-319", categoria := .no_operativa, resumen := "Atribución orgánica de administración del Seguro de Depósitos por COSEDE.", funcionesAsociadas := [] }
  , { unidadId := "art-320", categoria := .regla_determinista, resumen := "Participación obligatoria de entidades privadas y SFPS en aportes al Seguro de Depósitos, Fondo de Liquidez y garantías.", funcionesAsociadas := ["obligadoAportarCOSEDEYLiquidezArt320"] }
  , { unidadId := "art-321", categoria := .no_operativa, resumen := "Mandato orgánico de gestión fiduciaria independiente de recursos del Seguro de Depósitos en el BCE.", funcionesAsociadas := [] }
  , { unidadId := "art-322", categoria := .regla_determinista, resumen := "Cobertura limitada del Seguro de Depósitos sobre cuentas corrientes, ahorros, plazo fijo y modalidades aceptadas en entidades autorizadas.", funcionesAsociadas := ["depositoModalidadElegibleSeguroArt322"] }
  , { unidadId := "art-323", categoria := .regla_derrotable, resumen := "Exclusiones del Seguro de Depósitos: vinculados, socios/administradores SFPS, oficinas en exterior, LMV, incumplimiento de condiciones y exceso del tope.", funcionesAsociadas := ["depositoProtegidoPorSeguroArt323"] }
  , { unidadId := "art-324", categoria := .no_operativa, resumen := "Creación de fideicomisos independientes de Seguro de Depósitos para sector privado y sector financiero popular y solidario.", funcionesAsociadas := [] }
  , { unidadId := "art-325", categoria := .regla_determinista, resumen := "Fuentes de financiamiento del Seguro de Depósitos, carácter público, inembargabilidad, exención tributaria y responsabilidad limitada a contribuciones.", funcionesAsociadas := ["recursoSeguroDepositosInembargableYExentoArt325"] }
  , { unidadId := "art-326", categoria := .no_operativa, resumen := "Atribución de la JPRF para fijar primas fijas y variables de contribución al Seguro de Depósitos.", funcionesAsociadas := [] }
  , { unidadId := "art-327", categoria := .estandar_abierto { unidadId := "art-327", conceptoIndeterminado := "Principios de seguridad, liquidez, diversificación y rentabilidad", motivoAbstencion := "Estándar cualitativo abierto de gestión de portafolio cuya ponderación concreta corresponde a las políticas de inversión de la JPRF.", autoridadInterprete := "Junta de Política y Regulación Financiera" }, resumen := "Estándar abierto sobre principios de inversión de recursos del Seguro de Depósitos.", funcionesAsociadas := [] }
  , { unidadId := "art-329", categoria := .regla_determinista, resumen := "Exigibilidad del pago del Seguro de Depósitos a partir de la notificación de declaratoria de liquidación forzosa a COSEDE.", funcionesAsociadas := ["derechoPagoSeguroExigibleArt329"] }
  , { unidadId := "art-330", categoria := .regla_determinista, resumen := "Adquisición del derecho de cobro de la acreencia por COSEDE en proporción exacta al valor pagado.", funcionesAsociadas := ["adquiereCobroCOSEDEPorPagoArt330"] }
  , { unidadId := "art-331", categoria := .regla_determinista, resumen := "Subrogación de derechos de cobro de COSEDE con suficiencia probatoria de la transferencia efectuada.", funcionesAsociadas := ["subrogacionProbatoriaCOSEDEArt331"] }
  , { unidadId := "art-332", categoria := .no_operativa, resumen := "Distribución competencial de control sobre fideicomisos del Seguro de Depósitos entre SB, SEPS y Contraloría.", funcionesAsociadas := [] }
  , { unidadId := "art-333", categoria := .regla_determinista, resumen := "Condiciones de acceso al Fondo de Liquidez como prestamista de última instancia (patrimonio Art. 190 y administración reglamentaria de liquidez).", funcionesAsociadas := ["elegiblePrestamoFondoLiquidezArt333"] }
  , { unidadId := "art-334", categoria := .no_operativa, resumen := "Constitución de fideicomisos independientes del Fondo de Liquidez para sector privado y SFPS.", funcionesAsociadas := [] }
  , { unidadId := "art-335", categoria := .regla_derrotable, resumen := "Naturaleza privada, exención tributaria e inembargabilidad de recursos del Fondo de Liquidez salvo redescuento e inversión doméstica.", funcionesAsociadas := ["afectableRecursoFondoLiquidezArt335"] }
  , { unidadId := "art-336", categoria := .no_operativa, resumen := "Potestad de la JPRF para determinar aportes diferenciados y periodicidad al Fondo de Liquidez.", funcionesAsociadas := [] }
  , { unidadId := "art-337", categoria := .regla_determinista, resumen := "Inversión prudencial de recursos del Fondo de Liquidez y prohibición absoluta de invertir en bonos del Ministerio de Finanzas.", funcionesAsociadas := ["inversionFondoLiquidezPermitidaArt337"] }
  , { unidadId := "art-338", categoria := .regla_determinista, resumen := "Plazos legales de operaciones activas del Fondo de Liquidez: 1 día hábil renovable para créditos ordinarios y hasta 365 días para extraordinarios.", funcionesAsociadas := ["plazoCreditoFondoLiquidezValidoArt338"] }
  , { unidadId := "art-339", categoria := .regla_determinista, resumen := "Tope de créditos ordinarios equivalente al aporte efectuado por la entidad y sujeción de extraordinarios a solvencia mínima JPRF.", funcionesAsociadas := ["montoCreditoOrdinarioFondoLiquidezValidoArt339"] }
  , { unidadId := "art-340", categoria := .regla_determinista, resumen := "Fideicomiso de garantía del Fondo de Liquidez: aporte inicial mínimo de USD 50.000 en sector privado y garantías ≥ 140 % en créditos extraordinarios.", funcionesAsociadas := ["cumpleGarantiaFondoLiquidezArt340"] }
  , { unidadId := "art-341", categoria := .regla_determinista, resumen := "Límites máximos de exposición vigente del Fondo de Liquidez a una entidad: 30 % de sus activos y 100 % de su patrimonio técnico.", funcionesAsociadas := ["exposicionFondoLiquidezEnLimiteArt341"] }
  , { unidadId := "art-342", categoria := .regla_determinista, resumen := "Verificación anual obligatoria de cuentas del Fondo de Liquidez mediante auditoría externa calificada por SB o SEPS.", funcionesAsociadas := ["auditoriaFondoLiquidezCalificadaArt342"] }
  , { unidadId := "art-343", categoria := .regla_determinista, resumen := "Causales taxativas de restitución de aportes al Fondo de Liquidez (exclusión/transferencia, liquidación y exceso en fusiones).", funcionesAsociadas := ["procedeRestitucionAporteFondoLiquidezArt343"] }
  , { unidadId := "art-344", categoria := .regla_determinista, resumen := "Cobertura del Fondo de Seguros Privados para pólizas vigentes con prima cancelada por siniestros pendientes a la liquidación forzosa.", funcionesAsociadas := ["polizaCubiertaFondoSegurosArt344"] }
  , { unidadId := "art-345", categoria := .regla_derrotable, resumen := "Exclusión de garantía de seguro privado para sentenciados por narcotráfico/lavado y pólizas de aseguradoras no constituidas en Ecuador.", funcionesAsociadas := ["excluidoGarantiaSeguroPrivadoArt345"] }
  , { unidadId := "art-346", categoria := .regla_determinista, resumen := "Cómputo acumulado de todas las pólizas de cada persona en la aseguradora al inicio de la liquidación forzosa dentro del tope protegido.", funcionesAsociadas := ["montoComputablePolizasLiquidacionArt346"] }
  , { unidadId := "art-347", categoria := .regla_determinista, resumen := "Activación del Fondo de Seguros Privados desde notificación de liquidación forzosa y subrogación de pleno derecho por pagos efectuados.", funcionesAsociadas := ["activacionYSubrogacionFondoSegurosArt347"] }
  , { unidadId := "art-348", categoria := .regla_determinista, resumen := "Constitución fiduciaria, inembargabilidad, exención tributaria y responsabilidad limitada del Fondo de Seguros Privados.", funcionesAsociadas := ["fondoSegurosInembargableYExentoArt348"] }
  , { unidadId := "art-349", categoria := .regla_determinista, resumen := "Contribuciones al Fondo de Seguros Privados: básica ≤ 0,7 % y variable ≤ 0,8 % con tope de 120 % de la básica; prohibición de gasto administrativo o activos fijos.", funcionesAsociadas := ["contribucionesFondoSegurosValidasArt349"] }
  , { unidadId := "art-350", categoria := .regla_determinista, resumen := "Inembargabilidad de contribuciones e intereses del Fondo de Seguros Privados y facultad de débito en cuentas por COSEDE.", funcionesAsociadas := ["contribucionFondoSegurosInembargableArt350"] }
  , { unidadId := "art-351", categoria := .regla_determinista, resumen := "Verificación anual del Fondo de Seguros Privados por auditoría externa calificada por el órgano de control.", funcionesAsociadas := ["auditoriaFondoSegurosValidaArt351"] }
  , { unidadId := "art-352", categoria := .regla_derrotable, resumen := "Protección de datos personales en el SFN: entrega únicamente al titular, a su autorizado o por disposición del COMF.", funcionesAsociadas := ["accesoDatosPersonalesSFNPermitidoArt352"] }
  , { unidadId := "art-354", categoria := .regla_derrotable, resumen := "Ocho excepciones taxativas al sigilo y reserva y regla de traslado de responsabilidad salvo convenios internacionales.", funcionesAsociadas := ["aplicaExcepcionSigiloArt354"] }
  , { unidadId := "art-355", categoria := .regla_determinista, resumen := "Prohibición general a toda persona de divulgar total o parcialmente información sometida a sigilo o reserva.", funcionesAsociadas := ["divulgacionInfoSigiloPermitidaArt355"] }
  , { unidadId := "art-356", categoria := .regla_determinista, resumen := "Obligación inmediata de denuncia a Fiscalía General del Estado ante conocimiento de indicios de delitos financieros.", funcionesAsociadas := ["debeDenunciarIndicioDelitoArt356"] }
  , { unidadId := "art-357", categoria := .regla_determinista, resumen := "Servicio de referencias crediticias restringido exclusivamente a análisis de riesgo crediticio y comercialización a sujetos autorizados.", funcionesAsociadas := ["usoYComercializacionDatosCrediticiosValidoArt357"] }
  , { unidadId := "art-358", categoria := .regla_determinista, resumen := "Antigüedad máxima de información de riesgo crediticio de 4 años y referencia en reportes limitada a los 2 últimos años.", funcionesAsociadas := ["vigenciaInfoYReporteCrediticioArt358"] }
  , { unidadId := "art-359", categoria := .no_operativa, resumen := "Potestad regulatoria de la JPRF sobre prestadoras de referencias crediticias y libertad de pacto tarifario.", funcionesAsociadas := [] }
  , { unidadId := "art-360", categoria := .regla_mixta, resumen := "Confidencialidad, consulta de terceros limitada a 3 años, acceso irrestricto del titular y responsabilidad objetiva de fuentes ante información errónea.", funcionesAsociadas := ["consultaRegistroCrediticioPermitidaArt360", "responsabilidadFuenteErrorCrediticioArt360"] }
  , { unidadId := "art-360-innum-1", categoria := .regla_determinista, resumen := "Recaudación de créditos públicos vía instituciones públicas/seguridad social con autorización del titular e inicio en máximo 60 días bajo pena de inhabilitación.", funcionesAsociadas := ["gestionRecaudacionPublicaEnPlazoArt360_innum1"] }
  , { unidadId := "art-361", categoria := .regla_determinista, resumen := "Creación de entidades del sector financiero público mediante decreto ejecutivo con los 7 requisitos mínimos.", funcionesAsociadas := ["decretoCreacionPublicaCompletoArt361"] }
  , { unidadId := "art-362", categoria := .regla_determinista, resumen := "Obligación de denominación diferenciada haciendo visible la naturaleza pública de la entidad financiera.", funcionesAsociadas := ["denominacionEntidadPublicaValidaArt362"] }
  , { unidadId := "art-365", categoria := .definicion, resumen := "Definición de entidades del sector financiero público como personas jurídicas de derecho público con autonomía administrativa, financiera y presupuestaria.", funcionesAsociadas := [] }
  , { unidadId := "art-366", categoria := .no_operativa, resumen := "Determinación del objeto específico de entidades financieras públicas en su decreto ejecutivo de creación.", funcionesAsociadas := [] }
  , { unidadId := "art-367", categoria := .definicion, resumen := "Definición y constitución autónoma del patrimonio de las entidades del sector financiero público.", funcionesAsociadas := [] }
  , { unidadId := "art-368", categoria := .regla_determinista, resumen := "Aprobación del estatuto social de entidades financieras públicas por su directorio y posteriormente por la Superintendencia de Bancos.", funcionesAsociadas := ["estatutoEntidadPublicaAprobadoArt368"] }
  , { unidadId := "art-370", categoria := .regla_determinista, resumen := "Habilitación legal de entidades del sector financiero público para actuar como administradores fiduciarios.", funcionesAsociadas := ["facultadFiduciariaPublicaArt370"] }
  , { unidadId := "art-371", categoria := .definicion, resumen := "Estructura de gobierno de entidades financieras públicas (Directorio y Gerencia General) y definición de administradores.", funcionesAsociadas := [] }
  , { unidadId := "art-372", categoria := .no_operativa, resumen := "Atribución de la JPRF para dictar las políticas públicas del sector financiero público.", funcionesAsociadas := [] }
  , { unidadId := "art-373", categoria := .regla_determinista, resumen := "Integración de 5 miembros en directorios públicos y notificación a superintendencia dentro de los 8 días de su designación.", funcionesAsociadas := ["directorioPublicoYNotificacionValidosArt373"] }
  , { unidadId := "art-374", categoria := .regla_determinista, resumen := "Requisitos de idoneidad y calificación previa de delegados permanentes al directorio público (tercer nivel y ≥ 5 años de experiencia).", funcionesAsociadas := ["delegadoDirectorioPublicoIdoneoArt374"] }
  , { unidadId := "art-375", categoria := .regla_determinista, resumen := "Funciones del directorio de entidades financieras públicas y aprobación de operaciones individuales superiores al 2 % del patrimonio técnico.", funcionesAsociadas := ["requiereAprobacionDirectorioOperacionArt375"] }
  , { unidadId := "art-376", categoria := .no_operativa, resumen := "Catálogo orgánico de funciones del presidente del directorio de entidades financieras públicas.", funcionesAsociadas := [] }
  , { unidadId := "art-377", categoria := .regla_determinista, resumen := "Requisitos de idoneidad del Gerente General de entidad financiera pública (título de cuarto nivel y ≥ 5 años de experiencia).", funcionesAsociadas := ["gerenteGeneralPublicoIdoneoArt377"] }
  , { unidadId := "art-378", categoria := .no_operativa, resumen := "Catálogo orgánico de atribuciones operativas y coactivas del Gerente General de entidades financieras públicas.", funcionesAsociadas := [] }
  , { unidadId := "art-379", categoria := .no_operativa, resumen := "Principio organizativo de desconcentración de la gestión administrativa en el sector financiero público.", funcionesAsociadas := [] }
  , { unidadId := "art-380", categoria := .no_operativa, resumen := "Remisión al régimen laboral de la LOSEP y Código del Trabajo para servidores de entidades financieras públicas.", funcionesAsociadas := [] }
  , { unidadId := "art-381", categoria := .regla_determinista, resumen := "Sujeción del capital y reservas estatutarios de entidades financieras públicas a los mínimos dictados por la JPRF.", funcionesAsociadas := ["capitalReservasPublicaCumpleMinimoJPRFArt381"] }
  , { unidadId := "art-382", categoria := .regla_determinista, resumen := "Aumento de capital en entidades financieras públicas con dictamen previo de finanzas públicas si compromete el PGE y notificación a SB.", funcionesAsociadas := ["aumentoCapitalPublicaValidoArt382"] }
  , { unidadId := "art-383", categoria := .regla_determinista, resumen := "Autorización de operaciones activas/pasivas/contingentes y permiso de funcionamiento previo para entidades financieras públicas.", funcionesAsociadas := ["operacionEntidadPublicaAutorizadaArt383"] }
  , { unidadId := "art-384", categoria := .regla_determinista, resumen := "Obligación de consolidar estados financieros cuando entidades públicas mantengan inversiones preexistentes > 50 % en entidades privadas, seguros o valores.", funcionesAsociadas := ["requiereConsolidacionInversionPublicaArt384"] }
  , { unidadId := "art-385", categoria := .regla_derrotable, resumen := "Prohibiciones a entidades financieras públicas (numerales 1–3 infracción muy grave; numeral 4 donaciones infracción grave salvo Art. 104 COPLAFIP).", funcionesAsociadas := ["sancionProhibicionPublicaArt385"] }
  , { unidadId := "art-386", categoria := .regla_mixta, resumen := "Exenciones tributarias de entidades públicas y BCE (salvo IVA por servicios) y duplicación del plazo de prescripción de cobro de créditos.", funcionesAsociadas := ["exencionTributariaPublicaArt386", "plazoPrescripcionCreditoPublicoArt386"] }
  , { unidadId := "art-387", categoria := .no_operativa, resumen := "Distribución competencial de control entre SB y SEPS sobre entidades financieras públicas y denuncia penal.", funcionesAsociadas := [] }
  , { unidadId := "art-388", categoria := .regla_determinista, resumen := "Separación competencial entre superintendencias y Contraloría General del Estado con nulidad de pleno derecho de actos incompetentes.", funcionesAsociadas := ["actoControlPublicoCompetenteArt388"] }
  , { unidadId := "art-389", categoria := .regla_determinista, resumen := "Constitución de entidades financieras privadas como sociedades anónimas ante SB con mínimo 2 promotores.", funcionesAsociadas := ["constitucionPrivadaMinimoPromotoresArt389"] }
  , { unidadId := "art-390", categoria := .regla_determinista, resumen := "Reserva previa y autorización de razón social y denominaciones comerciales por la Superintendencia de Bancos.", funcionesAsociadas := ["denominacionEntidadPrivadaAutorizadaArt390"] }
  , { unidadId := "art-391", categoria := .regla_determinista, resumen := "Requisitos documentales de constitución, depósito mínimo del 50 % del capital requerido y calificación de aportes ≥ 6 %.", funcionesAsociadas := ["solicitudConstitucionPrivadaValidaArt391"] }
  , { unidadId := "art-392", categoria := .regla_determinista, resumen := "Capital suscrito y pagado mínimo de USD 11.000.000 para bancos privados, pagado en dinero salvo compensación autorizada.", funcionesAsociadas := ["cumpleCapitalMinimoBancoArt392"] }
  , { unidadId := "art-393", categoria := .regla_determinista, resumen := "Plazo de 180 días en SB para verificación, calificación y oposición con no objeción de la JPRF.", funcionesAsociadas := ["tramiteConstitucionEnPlazoArt393"] }
  , { unidadId := "art-394", categoria := .regla_determinista, resumen := "Causales de negativa de constitución de entidad financiera privada por parte de la Superintendencia de Bancos.", funcionesAsociadas := ["procedeNegativaConstitucionArt394"] }
  , { unidadId := "art-395", categoria := .regla_determinista, resumen := "Plazo de 6 meses (ampliable por una sola vez hasta 6 meses) para implementar constitución e inicio de actividades bajo caducidad ipso jure.", funcionesAsociadas := ["implementacionConstitucionEnPlazoArt395"] }
  , { unidadId := "art-396", categoria := .regla_determinista, resumen := "Verificación del 100 % del capital suscrito y pagado e inscripción en Catastro Público para expedir autorización intransferible.", funcionesAsociadas := ["autorizacionActividadesPrivadaValidaArt396"] }
  , { unidadId := "art-397", categoria := .regla_determinista, resumen := "Expedición de permiso de funcionamiento por oficina operativa y exhibición obligatoria al público.", funcionesAsociadas := ["permisoOficinaValidoArt397"] }
  , { unidadId := "art-398", categoria := .definicion, resumen := "Definición de entidades del sector financiero privado como personas jurídicas de derecho privado.", funcionesAsociadas := [] }
  , { unidadId := "art-399", categoria := .regla_derrotable, resumen := "Mínimo 2 accionistas en todo tiempo, prohibiciones subjetivas y calificación SB desde el 6 % de participación.", funcionesAsociadas := ["accionistaEntidadPrivadaHabilitadoArt399"] }
  , { unidadId := "art-400", categoria := .regla_determinista, resumen := "Objeto social específico al tipo de entidad financiera privada con exclusión de actividades no financieras.", funcionesAsociadas := ["objetoSocialPrivadaValidoArt400"] }
  , { unidadId := "art-401", categoria := .regla_determinista, resumen := "Aprobación estatutaria por Junta General y SB, prohibición de exclusión de utilidades y valor nominal accionario de 100 o múltiplo.", funcionesAsociadas := ["estatutoYValorNominalAccionValidoArt401"] }
  , { unidadId := "art-402", categoria := .no_operativa, resumen := "Declaración programática de finalidad y objetivo del sector financiero privado.", funcionesAsociadas := [] }
  , { unidadId := "art-403", categoria := .regla_determinista, resumen := "Fuentes lícitas de aumento de capital y exigencia de al menos 2 calificadoras de riesgo y autorización SB para acreencias por vencer.", funcionesAsociadas := ["aumentoCapitalPrivadaValidoArt403"] }
  , { unidadId := "art-404", categoria := .no_operativa, resumen := "Norma remisoria al Art. 168 respecto del fondo de reserva legal en entidades financieras privadas.", funcionesAsociadas := [] }
  , { unidadId := "art-405", categoria := .regla_determinista, resumen := "Condiciones previas obligatorias de provisiones, reservas y límites prudenciales para distribución de utilidades.", funcionesAsociadas := ["procedeDistribucionUtilidadesArt405"] }
  , { unidadId := "art-406", categoria := .regla_determinista, resumen := "Reparto de dividendos anticipados con tope igual al menor entre 40 % de utilidades acumuladas del curso y 80 % de utilidad neta anterior.", funcionesAsociadas := ["montoMaximoDividendoAnticipadoArt406", "dividendoAnticipadoValidoArt406"] }
  , { unidadId := "art-407", categoria := .definicion, resumen := "Integración del gobierno de entidades privadas (Junta, Directorio, Representante legal) y exclusión de procuradores judiciales.", funcionesAsociadas := [] }
  , { unidadId := "art-408", categoria := .regla_determinista, resumen := "Celebración obligatoria de junta general ordinaria dentro de los 90 días siguientes al cierre anual con elección por voto escrito.", funcionesAsociadas := ["juntaGeneralOrdinariaEnPlazoArt408"] }
  , { unidadId := "art-409", categoria := .regla_determinista, resumen := "Directorio privado impar de 5 a 15 miembros principales e igual número de suplentes por hasta 2 años, notificado a SB en 8 días.", funcionesAsociadas := ["directorioPrivadoValidoArt409"] }
  , { unidadId := "art-410", categoria := .regla_determinista, resumen := "Funciones del directorio privado incluyendo aprobación de operaciones activas y contingentes superiores al 2 % del patrimonio técnico.", funcionesAsociadas := ["operacionRequiereDirectorioPrivadoArt410"] }
  , { unidadId := "art-411", categoria := .regla_determinista, resumen := "Presunción de inoperancia del directorio por falta de quórum en 2 convocatorias sucesivas notificadas estatutariamente.", funcionesAsociadas := ["presumeInoperanciaDirectorioArt411"] }
  , { unidadId := "art-412", categoria := .regla_determinista, resumen := "Causales de remoción de directores, convocatoria en 3 días para reemplazo y liquidación forzosa tras 30 días de inoperancia.", funcionesAsociadas := ["plazosRemocionDirectorioArt412"] }
  , { unidadId := "art-413", categoria := .no_operativa, resumen := "Remisión estatutaria y aplicación de los Arts. 258 y 412 a la representación legal de entidades privadas.", funcionesAsociadas := [] }
  , { unidadId := "art-414", categoria := .regla_determinista, resumen := "Deber del representante legal de reportar mensualmente operaciones > 2 % patrimonio técnico y remitir copia certificada de acta a SB en 1 día.", funcionesAsociadas := ["cumpleInformesRepresentanteLegalArt414"] }
  , { unidadId := "art-415", categoria := .regla_determinista, resumen := "Autorización previa de SB o JPRF para realizar operaciones del sector financiero privado.", funcionesAsociadas := ["operacionSectorPrivadoAutorizadaArt415"] }
  , { unidadId := "art-416", categoria := .no_operativa, resumen := "Facultad de entidades financieras privadas para contratar servicios auxiliares de sociedades no financieras.", funcionesAsociadas := [] }
  , { unidadId := "art-417", categoria := .definicion, resumen := "Definición conceptual y composición mínima (al menos un banco) de los grupos financieros.", funcionesAsociadas := [] }
  , { unidadId := "art-418", categoria := .regla_determinista, resumen := "Prohibición a subsidiarias y afiliadas de adquirir acciones de la cabeza de grupo, integrantes, accionistas o sociedades no financieras.", funcionesAsociadas := ["tenenciaAccionariaSubsidiariaPermitidaArt418"] }
  , { unidadId := "art-419", categoria := .regla_determinista, resumen := "Presunción de grupo financiero por dependencia operativa ≥ 20 % y facultad de bancos privados de invertir hasta el 1 % de su patrimonio en Fintech.", funcionesAsociadas := ["presumeGrupoEInversionFintechBancoArt419"] }
  , { unidadId := "art-420", categoria := .regla_determinista, resumen := "Uso obligatorio de la denominación Grupo Financiero y prohibición de condiciones intragrupo distintas a terceros.", funcionesAsociadas := ["operacionIntragrupoValidaArt420"] }
  , { unidadId := "art-421", categoria := .regla_determinista, resumen := "Responsabilidad patrimonial de la cabeza de grupo por pérdidas de integrantes hasta por su porcentaje de participación.", funcionesAsociadas := ["topeResponsabilidadCabezaGrupoArt421"] }
  , { unidadId := "art-422", categoria := .no_operativa, resumen := "Cláusula de sujeción individual y consolidada de grupos financieros a normas de solvencia y control SB.", funcionesAsociadas := [] }
  , { unidadId := "art-423", categoria := .regla_determinista, resumen := "Deducción del capital invertido en subsidiarias y afiliadas respecto del patrimonio técnico de la cabeza de grupo.", funcionesAsociadas := ["patrimonioTecnicoNetoGrupoArt423"] }
  , { unidadId := "art-424", categoria := .regla_derrotable, resumen := "Prohibiciones al sector financiero privado: ser socio SFPS y crédito fuera Art. 215 (muy graves); gravámenes inmobiliarios sin autorización SB (grave).", funcionesAsociadas := ["prohibicionEntidadPrivadaArt424"] }
  , { unidadId := "art-425", categoria := .no_operativa, resumen := "Atribución competencial de control de la Superintendencia de Bancos sobre entidades privadas.", funcionesAsociadas := [] }
  , { unidadId := "art-426", categoria := .no_operativa, resumen := "Norma remisoria sobre auditoría interna y externa de entidades privadas.", funcionesAsociadas := [] }
  , { unidadId := "art-427", categoria := .definicion, resumen := "Enumeración taxativa de entidades de servicios financieros (almacenes generales de depósito, casas de cambio y corporaciones hipotecarias).", funcionesAsociadas := [] }
  , { unidadId := "art-428", categoria := .regla_derrotable, resumen := "Constitución como S.A. de objeto específico y exclusión de exclusión/transferencia, seguro de depósitos y fondo de liquidez.", funcionesAsociadas := ["regimenAplicableServiciosFinancierosArt428"] }
  , { unidadId := "art-429", categoria := .regla_determinista, resumen := "Exclusividad de operaciones autorizadas por SB conforme al objeto social de la entidad de servicios financieros.", funcionesAsociadas := ["operacionServicioFinancieroAutorizadaArt429"] }
  , { unidadId := "art-430", categoria := .regla_determinista, resumen := "Certificados de depósito hasta 50 veces patrimonio del almacén, prohibición de emisión en favor propio y prescripción en 5 años.", funcionesAsociadas := ["certificadoDepositoAlmacenValidoArt430"] }
  , { unidadId := "art-431", categoria := .regla_derrotable, resumen := "Custodia en almacenes generales de depósito y procedencia de venta al martillo tras 1 año impago o peligro de perecer con aviso previo ≥ 15 días.", funcionesAsociadas := ["ventaMartilloAlmacenProcedeArt431"] }
  , { unidadId := "art-432", categoria := .regla_derrotable, resumen := "Prohibición a entidades de servicios financieros de captar recursos del público excepto emisión de obligaciones bajo LMV.", funcionesAsociadas := ["captacionServicioFinancieroPermitidaArt432"] }
  , { unidadId := "art-433", categoria := .definicion, resumen := "Catálogo de servicios auxiliares de actividades financieras (numerales 1 a 10).", funcionesAsociadas := [] }
  , { unidadId := "art-434", categoria := .regla_derrotable, resumen := "Forma societaria (S.A. o Cía. Ltda.) de servicios auxiliares y regla de prestación a terceros según participación de entidades financieras.", funcionesAsociadas := ["serviciosAuxiliaresATercerosPermitidoArt434"] }
  , { unidadId := "art-435", categoria := .no_operativa, resumen := "Facultad de entidades privadas de participar en el capital de servicios auxiliares convirtiéndolas en subsidiarias o afiliadas.", funcionesAsociadas := [] }
  , { unidadId := "art-436", categoria := .regla_determinista, resumen := "Calificación previa de compañías de servicios auxiliares y proporcionalidad de su capital al volumen de operaciones.", funcionesAsociadas := ["companiaAuxiliarCalificadaArt436"] }
  , { unidadId := "art-437", categoria := .no_operativa, resumen := "Remisión regulatoria a la JPRF sobre definición y alcance de operaciones de servicios auxiliares.", funcionesAsociadas := [] }
  , { unidadId := "art-438", categoria := .regla_determinista, resumen := "Prohibición a compañías de servicios auxiliares con accionistas entidades privadas de invertir en el capital de otra persona jurídica.", funcionesAsociadas := ["inversionAuxiliarEnOtraSociedadPermitidaArt438"] }
  , { unidadId := "art-439", categoria := .no_operativa, resumen := "Distribución de control societario (SCVS) y de servicios financieros (SB) sobre compañías auxiliares.", funcionesAsociadas := [] }
  , { unidadId := "art-439-1", categoria := .definicion, resumen := "Definición y catálogo de servicios financieros tecnológicos (concesión digital, neobancos, finanzas personales y otros JPRF/JPRM).", funcionesAsociadas := [] }
  , { unidadId := "art-439-2", categoria := .regla_determinista, resumen := "Constitución obligatoria de compañías Fintech como sociedades anónimas con objeto social exclusivo para Actividades Fintech.", funcionesAsociadas := ["sociedadFintechObjetoValidoArt439_2"] }
  , { unidadId := "art-439-3", categoria := .regla_determinista, resumen := "Prohibición absoluta a entidades financieras privadas de participar en el capital de compañías de servicios financieros tecnológicos.", funcionesAsociadas := ["participacionPrivadaEnFintechPermitidaArt439_3"] }
  , { unidadId := "art-439-4", categoria := .regla_determinista, resumen := "Calificación previa de compañías Fintech ante SB, SEPS o BCE conforme criterios diferenciados de riesgo.", funcionesAsociadas := ["calificacionFintechValidaArt439_4"] }
  , { unidadId := "art-439-5", categoria := .no_operativa, resumen := "Atribución regulatoria de JPRF y JPRM sobre definición y acciones de entidades Fintech.", funcionesAsociadas := [] }
  , { unidadId := "art-439-6", categoria := .regla_determinista, resumen := "Supervisión diferenciada de Fintech: SCVS en control societario y SB, SEPS o BCE para actividades de alto riesgo calificadas por JPRF.", funcionesAsociadas := ["controlFintechAltoRiesgoArt439_6"] }
  , { unidadId := "art-439-7", categoria := .regla_determinista, resumen := "Operación de nuevos modelos Fintech en entornos de pruebas regulatorias (sandbox) autorizados y supervisados por SB o BCE.", funcionesAsociadas := ["operacionEnSandboxFintechValidaArt439_7"] }
  ]

-- ============================================================================
-- 5. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_comf_b4_bonos_minfinanzas_siempre_prohibidos_fondo_liquidez_art337 :
    ∀ (pr : Bool), inversionFondoLiquidezPermitidaArt337 pr true = false := by
  intro pr
  cases pr <;> rfl

theorem thm_comf_b4_exposicion_fondo_liquidez_acotada_art341 :
    ∀ (exp act pt : DolaresUSD),
      exposicionFondoLiquidezEnLimiteArt341 exp act pt = true →
      exp.valor ≤ aplicarPuntosBase act.valor bpsMaxExposicionActivosFondoLiquidezArt341 ∧
      exp.valor ≤ aplicarPuntosBase pt.valor bpsMaxExposicionPatrimonioFondoLiquidezArt341 := by
  intro exp act pt h
  unfold exposicionFondoLiquidezEnLimiteArt341 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

theorem thm_comf_b4_fuente_crediticia_no_se_exonera_sin_dolo_art360 :
    ∀ (err dolo : Bool),
      responsabilidadFuenteErrorCrediticioArt360 err dolo = err := by
  intro err dolo
  rfl

theorem thm_comf_b4_prescripcion_entidad_publica_duplica_general_art386 :
    ∀ (a : Anios),
      (plazoPrescripcionCreditoPublicoArt386 a).valor = 2 * a.valor := by
  intro a
  unfold plazoPrescripcionCreditoPublicoArt386 factorMultiplicadorPrescripcionPublicaArt386
  exact Nat.mul_comm a.valor 2

theorem thm_comf_b4_dividendo_anticipado_no_supera_ambos_topes_art406 :
    ∀ (uCurso uAnt : DolaresUSD),
      (montoMaximoDividendoAnticipadoArt406 uCurso uAnt).valor ≤
        aplicarPuntosBase uCurso.valor bpsMaxDividendoUtilidadCorrienteArt406 ∧
      (montoMaximoDividendoAnticipadoArt406 uCurso uAnt).valor ≤
        aplicarPuntosBase uAnt.valor bpsMaxDividendoUtilidadAnteriorArt406 := by
  intro uCurso uAnt
  unfold montoMaximoDividendoAnticipadoArt406
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

theorem thm_comf_b4_competencias_sb_y_cge_mutuamente_excluyentes_art388 :
    ∀ (esSB esCGE : Bool),
      actoControlPublicoCompetenteArt388 esSB esCGE true true = false := by
  intro esSB esCGE
  cases esSB <;> cases esCGE <;> rfl

theorem thm_comf_b4_entidades_privadas_prohibidas_en_capital_fintech_art439_3 :
    participacionPrivadaEnFintechPermitidaArt439_3 true = false ∧
    participacionPrivadaEnFintechPermitidaArt439_3 false = true := by
  decide

-- ============================================================================
-- 6. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    destinoValoresNoReclamadosEnProcesoArt316 true true = true ∧
    destinoValoresNoReclamadosEnProcesoArt316 false true = false ∧
    destinoActivosNoReclamadosCierreArt317 true = "cuenta_unica_tesoro_nacional" ∧
    destinoActivosNoReclamadosCierreArt317 false = "gestion_inmobiliaria_estado" ∧
    cierreYExtincionLiquidacionArt318 true true = true ∧
    cierreYExtincionLiquidacionArt318 true false = false ∧
    obligadoAportarCOSEDEYLiquidezArt320 true = true ∧
    obligadoAportarCOSEDEYLiquidezArt320 false = false ∧
    depositoModalidadElegibleSeguroArt322 true .cuentaCorriente = true ∧
    depositoModalidadElegibleSeguroArt322 true .emisionObligacionLMV = false ∧
    depositoProtegidoPorSeguroArt323 false false false false true ⟨5000000⟩ ⟨3200000⟩ = ⟨3200000⟩ ∧
    depositoProtegidoPorSeguroArt323 true false false false true ⟨5000000⟩ ⟨3200000⟩ = ⟨0⟩ ∧
    recursoSeguroDepositosInembargableYExentoArt325 true = true ∧
    derechoPagoSeguroExigibleArt329 true = true ∧
    adquiereCobroCOSEDEPorPagoArt330 ⟨3200000⟩ = ⟨3200000⟩ ∧
    subrogacionProbatoriaCOSEDEArt331 true = true := by
  decide

example :
    elegiblePrestamoFondoLiquidezArt333 true true true = true ∧
    elegiblePrestamoFondoLiquidezArt333 true false true = false ∧
    afectableRecursoFondoLiquidezArt335 true = true ∧
    afectableRecursoFondoLiquidezArt335 false = false ∧
    inversionFondoLiquidezPermitidaArt337 true false = true ∧
    inversionFondoLiquidezPermitidaArt337 true true = false ∧
    plazoCreditoFondoLiquidezValidoArt338 .ordinario ⟨1⟩ = true ∧
    plazoCreditoFondoLiquidezValidoArt338 .ordinario ⟨2⟩ = false ∧
    plazoCreditoFondoLiquidezValidoArt338 .extraordinario ⟨364⟩ = true ∧
    plazoCreditoFondoLiquidezValidoArt338 .extraordinario ⟨365⟩ = true ∧
    plazoCreditoFondoLiquidezValidoArt338 .extraordinario ⟨366⟩ = false ∧
    montoCreditoOrdinarioFondoLiquidezValidoArt339 ⟨1000⟩ ⟨1000⟩ = true ∧
    montoCreditoOrdinarioFondoLiquidezValidoArt339 ⟨1001⟩ ⟨1000⟩ = false ∧
    cumpleGarantiaFondoLiquidezArt340 true ⟨49999⟩ false ⟨0⟩ ⟨0⟩ = false ∧
    cumpleGarantiaFondoLiquidezArt340 true ⟨50000⟩ false ⟨0⟩ ⟨0⟩ = true ∧
    cumpleGarantiaFondoLiquidezArt340 true ⟨50001⟩ true ⟨13999⟩ ⟨10000⟩ = false ∧
    cumpleGarantiaFondoLiquidezArt340 true ⟨50000⟩ true ⟨14000⟩ ⟨10000⟩ = true ∧
    cumpleGarantiaFondoLiquidezArt340 true ⟨50000⟩ true ⟨14001⟩ ⟨10000⟩ = true := by
  decide

example :
    exposicionFondoLiquidezEnLimiteArt341 ⟨2999⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    exposicionFondoLiquidezEnLimiteArt341 ⟨3000⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    exposicionFondoLiquidezEnLimiteArt341 ⟨3001⟩ ⟨10000⟩ ⟨10000⟩ = false ∧
    exposicionFondoLiquidezEnLimiteArt341 ⟨1000⟩ ⟨10000⟩ ⟨999⟩ = false ∧
    exposicionFondoLiquidezEnLimiteArt341 ⟨1000⟩ ⟨10000⟩ ⟨1000⟩ = true ∧
    exposicionFondoLiquidezEnLimiteArt341 ⟨10000⟩ ⟨100000⟩ ⟨10000⟩ = true ∧
    exposicionFondoLiquidezEnLimiteArt341 ⟨10001⟩ ⟨100000⟩ ⟨10000⟩ = false ∧
    auditoriaFondoLiquidezCalificadaArt342 true true = true ∧
    procedeRestitucionAporteFondoLiquidezArt343 .excesoAporteFusion = true ∧
    procedeRestitucionAporteFondoLiquidezArt343 .ninguna = false ∧
    polizaCubiertaFondoSegurosArt344 true true true = true ∧
    polizaCubiertaFondoSegurosArt344 true false true = false ∧
    excluidoGarantiaSeguroPrivadoArt345 true false = true ∧
    excluidoGarantiaSeguroPrivadoArt345 false false = false ∧
    montoComputablePolizasLiquidacionArt346 ⟨1500⟩ ⟨1000⟩ = ⟨1000⟩ ∧
    activacionYSubrogacionFondoSegurosArt347 true true = (true, true) ∧
    fondoSegurosInembargableYExentoArt348 true = true ∧
    contribucionesFondoSegurosValidasArt349 ⟨70⟩ ⟨80⟩ false = true ∧
    contribucionesFondoSegurosValidasArt349 ⟨71⟩ ⟨80⟩ false = false ∧
    contribucionesFondoSegurosValidasArt349 ⟨70⟩ ⟨81⟩ false = false ∧
    contribucionesFondoSegurosValidasArt349 ⟨50⟩ ⟨60⟩ false = true ∧
    contribucionesFondoSegurosValidasArt349 ⟨50⟩ ⟨61⟩ false = false ∧
    topeVariablePorBasicaArt349 10000 = 12000 ∧
    contribucionFondoSegurosInembargableArt350 true = true ∧
    auditoriaFondoSegurosValidaArt351 true = true := by
  decide

example :
    accesoDatosPersonalesSFNPermitidoArt352 true false false = true ∧
    accesoDatosPersonalesSFNPermitidoArt352 false false false = false ∧
    aplicaExcepcionSigiloArt354 .juezOFiscalia true = (true, true) ∧
    aplicaExcepcionSigiloArt354 .convenioReciprocoAntidelincuencia true = (true, false) ∧
    aplicaExcepcionSigiloArt354 .ninguna true = (false, false) ∧
    divulgacionInfoSigiloPermitidaArt355 true = false ∧
    debeDenunciarIndicioDelitoArt356 true = true ∧
    usoYComercializacionDatosCrediticiosValidoArt357 true true = true ∧
    usoYComercializacionDatosCrediticiosValidoArt357 false true = false ∧
    vigenciaInfoYReporteCrediticioArt358 ⟨4⟩ ⟨2⟩ = (true, true) ∧
    vigenciaInfoYReporteCrediticioArt358 ⟨5⟩ ⟨2⟩ = (false, true) ∧
    vigenciaInfoYReporteCrediticioArt358 ⟨4⟩ ⟨3⟩ = (true, false) ∧
    consultaRegistroCrediticioPermitidaArt360 true false ⟨10⟩ false false = true ∧
    consultaRegistroCrediticioPermitidaArt360 false true ⟨3⟩ true true = true ∧
    consultaRegistroCrediticioPermitidaArt360 false true ⟨4⟩ true true = false ∧
    responsabilidadFuenteErrorCrediticioArt360 true true = true ∧
    gestionRecaudacionPublicaEnPlazoArt360_innum1 true ⟨59⟩ = true ∧
    gestionRecaudacionPublicaEnPlazoArt360_innum1 true ⟨60⟩ = true ∧
    gestionRecaudacionPublicaEnPlazoArt360_innum1 true ⟨61⟩ = false := by
  decide

example :
    decretoCreacionPublicaCompletoArt361 true true true true true true true = true ∧
    decretoCreacionPublicaCompletoArt361 true true true true true true false = false ∧
    denominacionEntidadPublicaValidaArt362 true = true ∧
    estatutoEntidadPublicaAprobadoArt368 true true = true ∧
    facultadFiduciariaPublicaArt370 true = true ∧
    directorioPublicoYNotificacionValidosArt373 1 3 1 ⟨8⟩ = true ∧
    directorioPublicoYNotificacionValidosArt373 0 3 1 ⟨8⟩ = false ∧
    directorioPublicoYNotificacionValidosArt373 2 3 1 ⟨8⟩ = false ∧
    directorioPublicoYNotificacionValidosArt373 1 2 1 ⟨8⟩ = false ∧
    directorioPublicoYNotificacionValidosArt373 1 4 1 ⟨8⟩ = false ∧
    directorioPublicoYNotificacionValidosArt373 1 3 0 ⟨8⟩ = false ∧
    directorioPublicoYNotificacionValidosArt373 1 3 2 ⟨8⟩ = false ∧
    directorioPublicoYNotificacionValidosArt373 1 3 1 ⟨9⟩ = false ∧
    delegadoDirectorioPublicoIdoneoArt374 true true ⟨4⟩ true true true = false ∧
    delegadoDirectorioPublicoIdoneoArt374 true true ⟨5⟩ true true true = true ∧
    delegadoDirectorioPublicoIdoneoArt374 true true ⟨6⟩ true true true = true ∧
    requiereAprobacionDirectorioOperacionArt375 ⟨200⟩ ⟨10000⟩ = false ∧
    requiereAprobacionDirectorioOperacionArt375 ⟨201⟩ ⟨10000⟩ = true ∧
    gerenteGeneralPublicoIdoneoArt377 true true ⟨4⟩ true true true = false ∧
    gerenteGeneralPublicoIdoneoArt377 true true ⟨5⟩ true true true = true := by
  decide

example :
    capitalReservasPublicaCumpleMinimoJPRFArt381 ⟨1000⟩ ⟨1000⟩ = true ∧
    capitalReservasPublicaCumpleMinimoJPRFArt381 ⟨999⟩ ⟨1000⟩ = false ∧
    aumentoCapitalPublicaValidoArt382 true true true = true ∧
    aumentoCapitalPublicaValidoArt382 true false true = false ∧
    operacionEntidadPublicaAutorizadaArt383 true true = true ∧
    requiereConsolidacionInversionPublicaArt384 ⟨5000⟩ = false ∧
    requiereConsolidacionInversionPublicaArt384 ⟨5001⟩ = true ∧
    sancionProhibicionPublicaArt385 .condonarDeuda false = "infraccion_muy_grave" ∧
    sancionProhibicionPublicaArt385 .donarAPrivadoSinExcepcionCOPLAFIP false = "infraccion_grave" ∧
    sancionProhibicionPublicaArt385 .donarAPrivadoSinExcepcionCOPLAFIP true = "permitido" ∧
    exencionTributariaPublicaArt386 false = true ∧
    exencionTributariaPublicaArt386 true = false ∧
    plazoPrescripcionCreditoPublicoArt386 ⟨5⟩ = ⟨10⟩ ∧
    actoControlPublicoCompetenteArt388 true false true false = true ∧
    actoControlPublicoCompetenteArt388 false true false true = true ∧
    actoControlPublicoCompetenteArt388 false true true false = false ∧
    constitucionPrivadaMinimoPromotoresArt389 true 1 = false ∧
    constitucionPrivadaMinimoPromotoresArt389 true 2 = true ∧
    constitucionPrivadaMinimoPromotoresArt389 true 3 = true ∧
    denominacionEntidadPrivadaAutorizadaArt390 true = true := by
  decide

example :
    solicitudConstitucionPrivadaValidaArt391 true ⟨4999⟩ ⟨10000⟩ ⟨500⟩ false = false ∧
    solicitudConstitucionPrivadaValidaArt391 true ⟨5000⟩ ⟨10000⟩ ⟨599⟩ false = true ∧
    solicitudConstitucionPrivadaValidaArt391 true ⟨5000⟩ ⟨10000⟩ ⟨600⟩ false = false ∧
    solicitudConstitucionPrivadaValidaArt391 true ⟨5000⟩ ⟨10000⟩ ⟨600⟩ true = true ∧
    cumpleCapitalMinimoBancoArt392 ⟨10999999⟩ true = false ∧
    cumpleCapitalMinimoBancoArt392 ⟨11000000⟩ true = true ∧
    cumpleCapitalMinimoBancoArt392 ⟨11000001⟩ true = true ∧
    tramiteConstitucionEnPlazoArt393 ⟨180⟩ true = true ∧
    tramiteConstitucionEnPlazoArt393 ⟨181⟩ true = false ∧
    procedeNegativaConstitucionArt394 false false true false = true ∧
    procedeNegativaConstitucionArt394 false false false false = false ∧
    implementacionConstitucionEnPlazoArt395 ⟨6⟩ false = true ∧
    implementacionConstitucionEnPlazoArt395 ⟨7⟩ false = false ∧
    implementacionConstitucionEnPlazoArt395 ⟨12⟩ true = true ∧
    implementacionConstitucionEnPlazoArt395 ⟨13⟩ true = false ∧
    autorizacionActividadesPrivadaValidaArt396 ⟨9999⟩ true = false ∧
    autorizacionActividadesPrivadaValidaArt396 ⟨10000⟩ true = true ∧
    permisoOficinaValidoArt397 true true = true := by
  decide

example :
    accionistaEntidadPrivadaHabilitadoArt399 1 false ⟨500⟩ false = false ∧
    accionistaEntidadPrivadaHabilitadoArt399 2 false ⟨599⟩ false = true ∧
    accionistaEntidadPrivadaHabilitadoArt399 2 false ⟨600⟩ false = false ∧
    accionistaEntidadPrivadaHabilitadoArt399 2 false ⟨600⟩ true = true ∧
    objetoSocialPrivadaValidoArt400 true false = true ∧
    objetoSocialPrivadaValidoArt400 true true = false ∧
    estatutoYValorNominalAccionValidoArt401 true false 0 = false ∧
    estatutoYValorNominalAccionValidoArt401 true false 99 = false ∧
    estatutoYValorNominalAccionValidoArt401 true false 100 = true ∧
    estatutoYValorNominalAccionValidoArt401 true false 101 = false ∧
    estatutoYValorNominalAccionValidoArt401 true false 200 = true ∧
    aumentoCapitalPrivadaValidoArt403 true 1 true true = false ∧
    aumentoCapitalPrivadaValidoArt403 true 2 true true = true ∧
    aumentoCapitalPrivadaValidoArt403 true 3 true true = true ∧
    procedeDistribucionUtilidadesArt405 true true = true ∧
    montoMaximoDividendoAnticipadoArt406 ⟨10000⟩ ⟨10000⟩ = ⟨4000⟩ ∧
    montoMaximoDividendoAnticipadoArt406 ⟨30000⟩ ⟨10000⟩ = ⟨8000⟩ ∧
    dividendoAnticipadoValidoArt406 true true ⟨4000⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    dividendoAnticipadoValidoArt406 true true ⟨4001⟩ ⟨10000⟩ ⟨10000⟩ = false ∧
    juntaGeneralOrdinariaEnPlazoArt408 ⟨90⟩ true = true ∧
    juntaGeneralOrdinariaEnPlazoArt408 ⟨91⟩ true = false := by
  decide

example :
    enRangoDirectoresPrivadaArt409 4 = false ∧
    enRangoDirectoresPrivadaArt409 5 = true ∧
    enRangoDirectoresPrivadaArt409 15 = true ∧
    enRangoDirectoresPrivadaArt409 16 = false ∧
    directorioPrivadoValidoArt409 4 4 ⟨2⟩ ⟨8⟩ = false ∧
    directorioPrivadoValidoArt409 5 5 ⟨2⟩ ⟨8⟩ = true ∧
    directorioPrivadoValidoArt409 6 6 ⟨2⟩ ⟨8⟩ = false ∧
    directorioPrivadoValidoArt409 15 15 ⟨2⟩ ⟨8⟩ = true ∧
    directorioPrivadoValidoArt409 16 16 ⟨2⟩ ⟨8⟩ = false ∧
    directorioPrivadoValidoArt409 5 5 ⟨3⟩ ⟨8⟩ = false ∧
    directorioPrivadoValidoArt409 5 5 ⟨2⟩ ⟨9⟩ = false ∧
    operacionRequiereDirectorioPrivadoArt410 ⟨200⟩ ⟨10000⟩ = false ∧
    operacionRequiereDirectorioPrivadoArt410 ⟨201⟩ ⟨10000⟩ = true ∧
    presumeInoperanciaDirectorioArt411 1 true = false ∧
    presumeInoperanciaDirectorioArt411 2 true = true ∧
    plazosRemocionDirectorioArt412 ⟨3⟩ ⟨30⟩ = true ∧
    plazosRemocionDirectorioArt412 ⟨4⟩ ⟨30⟩ = false ∧
    plazosRemocionDirectorioArt412 ⟨3⟩ ⟨31⟩ = false ∧
    cumpleInformesRepresentanteLegalArt414 true ⟨1⟩ = true ∧
    cumpleInformesRepresentanteLegalArt414 true ⟨2⟩ = false ∧
    operacionSectorPrivadoAutorizadaArt415 true = true ∧
    tenenciaAccionariaSubsidiariaPermitidaArt418 false false = true ∧
    tenenciaAccionariaSubsidiariaPermitidaArt418 true false = false := by
  decide

example :
    presumeGrupoEInversionFintechBancoArt419 ⟨1999⟩ ⟨100⟩ ⟨10000⟩ = (false, true) ∧
    presumeGrupoEInversionFintechBancoArt419 ⟨2000⟩ ⟨100⟩ ⟨10000⟩ = (true, true) ∧
    presumeGrupoEInversionFintechBancoArt419 ⟨2000⟩ ⟨101⟩ ⟨10000⟩ = (true, false) ∧
    operacionIntragrupoValidaArt420 true true = true ∧
    topeResponsabilidadCabezaGrupoArt421 ⟨10000⟩ ⟨5000⟩ = ⟨5000⟩ ∧
    patrimonioTecnicoNetoGrupoArt423 ⟨5000⟩ ⟨1000⟩ = ⟨4000⟩ ∧
    prohibicionEntidadPrivadaArt424 true false false = "infraccion_muy_grave" ∧
    prohibicionEntidadPrivadaArt424 false false true = "infraccion_grave" ∧
    prohibicionEntidadPrivadaArt424 false false false = "cumple" ∧
    regimenAplicableServiciosFinancierosArt428 true = (true, false) ∧
    operacionServicioFinancieroAutorizadaArt429 true true = true ∧
    certificadoDepositoAlmacenValidoArt430 ⟨500⟩ ⟨10⟩ false ⟨5⟩ = (true, true) ∧
    certificadoDepositoAlmacenValidoArt430 ⟨501⟩ ⟨10⟩ false ⟨5⟩ = (false, true) ∧
    certificadoDepositoAlmacenValidoArt430 ⟨500⟩ ⟨10⟩ false ⟨6⟩ = (true, false) ∧
    ventaMartilloAlmacenProcedeArt431 ⟨1⟩ false false ⟨14⟩ = false ∧
    ventaMartilloAlmacenProcedeArt431 ⟨1⟩ false false ⟨15⟩ = true ∧
    ventaMartilloAlmacenProcedeArt431 ⟨0⟩ false false ⟨15⟩ = false ∧
    captacionServicioFinancieroPermitidaArt432 true = true ∧
    captacionServicioFinancieroPermitidaArt432 false = false ∧
    serviciosAuxiliaresATercerosPermitidoArt434 false false = true ∧
    serviciosAuxiliaresATercerosPermitidoArt434 true false = false ∧
    companiaAuxiliarCalificadaArt436 true true = true ∧
    inversionAuxiliarEnOtraSociedadPermitidaArt438 false = true ∧
    inversionAuxiliarEnOtraSociedadPermitidaArt438 true = false ∧
    sociedadFintechObjetoValidoArt439_2 true true = true ∧
    participacionPrivadaEnFintechPermitidaArt439_3 true = false ∧
    calificacionFintechValidaArt439_4 .bancoCentral true = true ∧
    calificacionFintechValidaArt439_4 .scvs true = false ∧
    controlFintechAltoRiesgoArt439_6 true .superintendenciaBancos = true ∧
    controlFintechAltoRiesgoArt439_6 true .scvs = false ∧
    operacionEnSandboxFintechValidaArt439_7 true true = true := by
  decide

end LeyesEc.Fase7B.NivelA.COMF.Bloque04
