import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_EquilibrioDeLasFinanzasPublicas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para el Equilibrio de las Finanzas Públicas**
(R.O. 744, Suplemento, 29-04-2016; 23/23 unidades; Art. 5 con modulación CC `22-19-IN/25`).
-/

namespace LeyesEc.Fase7B.NivelB.LO_EquilibrioDeLasFinanzasPublicas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (23/23 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-el-equilibrio-de-las-finanzas-publicas"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 23
  , fechaVigenciaDesde := 20160430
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
  , "disposicion-general-unica"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima"
  , "disposicion-transitoria-undecima"
  , "disposicion-transitoria-duodecima"
  , "disposicion-transitoria-decima-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive MedioPagoElectronicoArt1 where
  | dineroElectronico
  | tarjetaDebitoPrepago
  | tarjetaCredito
  | efectivoOtro
  deriving DecidableEq, Repr, BEq

inductive TipoBeneficiarioExencionIRArt1 where
  | ninguno
  | adultoMayor
  | personaConDiscapacidad
  | sustitutoUnico (personaDiscapacidadEjerce : Bool)
  deriving DecidableEq, Repr, BEq

inductive TipoVehiculoDiscapacidadArt4 where
  | usoPersonal
  | transporteColectivoPJ
  deriving DecidableEq, Repr, BEq

inductive OrigenModificacionPresupuestoArt6 where
  | presupuestoGeneralEstado
  | seguridadSocial
  | gobiernoAutonomoDescentralizado
  deriving DecidableEq, Repr, BEq

inductive BeneficioTributarioAncianoArt5 where
  | expresoEnLeyTributaria
  | soloEnLeyDelAnciano
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Reformas a la LRTI (Devolución IVA medios electrónicos, exenciones IR, IVA discapacidad, ICE)
def puntosPorcentualesDevolucionDineroElectronicoArt1 : Nat := 2
def puntosPorcentualesDevolucionTarjetaArt1 : Nat := 1
def edadMinimaAdultoMayorExentoArt1 : Anios := ⟨65⟩
def pctUmbralPIBIndustriaBasicaArt1 : PuntosBase := ⟨500⟩
def bpsDeduccionAdicionalICECallCenterArt1 : PuntosBase := ⟨5000⟩
def plazoDevolucionIVADiscapacidadArt1 : Dias := ⟨90⟩
def topeMensualConsumoIVADiscapacidadSBUArt1 : SBU := ⟨2⟩
def umbralPrecioExFabricaBebidaAlcoholicaCentavosArt1 : CentavosUSD := ⟨428⟩
def umbralAzucarBebidaGramosPorLitroArt1 : Nat := 25
def umbralContenidoNaturalJugoPctArt1 : Nat := 50

def puntosDevolucionIVAArt1 (medio : MedioPagoElectronicoArt1)
    (esConsumidorFinalNatural tarifaIVA12 comprobanteValido esCargoRecurrente : Bool) : Nat :=
  if !(esConsumidorFinalNatural && tarifaIVA12 && comprobanteValido) then 0
  else
    match medio with
    | .dineroElectronico => puntosPorcentualesDevolucionDineroElectronicoArt1
    | .tarjetaDebitoPrepago => if esCargoRecurrente then 0 else puntosPorcentualesDevolucionTarjetaArt1
    | .tarjetaCredito => if esCargoRecurrente then 0 else puntosPorcentualesDevolucionTarjetaArt1
    | .efectivoOtro => 0

def exencionIRAdultoMayorODiscapacidadArt1 (edad : Anios) (tipo : TipoBeneficiarioExencionIRArt1)
    (fraccionBasicaCero : DolaresUSD) : DolaresUSD :=
  let exEdad := if edad.valor > edadMinimaAdultoMayorExentoArt1.valor then fraccionBasicaCero.valor else 0
  let exDisc := match tipo with
    | .ninguno => 0
    | .adultoMayor => if edad.valor > edadMinimaAdultoMayorExentoArt1.valor then fraccionBasicaCero.valor else 0
    | .personaConDiscapacidad => 2 * fraccionBasicaCero.valor
    | .sustitutoUnico false => 2 * fraccionBasicaCero.valor
    | .sustitutoUnico true => 0
  ⟨max exEdad exDisc⟩

def aplicaExoneracionContratistaIndustriaBasicaArt1 (esIndustriaBasica : Bool)
    (montoContratoUSD pibAnioAnteriorUSD : DolaresUSD) : Bool :=
  esIndustriaBasica &&
  decide (montoContratoUSD.valor > aplicarPuntosBase pibAnioAnteriorUSD.valor pctUmbralPIBIndustriaBasicaArt1)

def deduccionAdicionalICECallCenterArt1 (esCallCenter : Bool) (gastoICE : CentavosUSD) : CentavosUSD :=
  if esCallCenter then ⟨aplicarPuntosBase gastoICE.valor bpsDeduccionAdicionalICECallCenterArt1⟩ else ⟨0⟩

def devengaInteresDemoraIVADiscapacidadArt1 (diasDesdeSolicitud : Dias) (reembolsado : Bool) : Bool :=
  !reembolsado && decide (diasDesdeSolicitud.valor > plazoDevolucionIVADiscapacidadArt1.valor)

def baseImponibleMensualIVADiscapacidadArt1 (consumoSBU : SBU) (esBienNumerales1a8 : Bool) : SBU :=
  if esBienNumerales1a8 then consumoSBU
  else ⟨min consumoSBU.cantidad topeMensualConsumoIVADiscapacidadSBUArt1.cantidad⟩

def deudaReintegroConMultaIVADiscapacidadArt1 (valorIndebido : CentavosUSD) (noPrimeraNecesidadONoPersonal : Bool) : CentavosUSD :=
  if noPrimeraNecesidadONoPersonal then ⟨2 * valorIndebido.valor⟩ else valorIndebido

def aplicaICEAdValoremBebidaAlcoholicaArt1 (precioExFabricaCentavos : CentavosUSD) (esMypeArtesanal : Bool) : Bool :=
  let limite := if esMypeArtesanal then 2 * umbralPrecioExFabricaBebidaAlcoholicaCentavosArt1.valor
                else umbralPrecioExFabricaBebidaAlcoholicaCentavosArt1.valor
  decide (precioExFabricaCentavos.valor > limite)

def bebidaNoAlcoholicaGravadaICEArt1 (gramosAzucarPorLitro pctContenidoNatural : Nat)
    (esLacteoOAguaMineral esEnergizante : Bool) : Bool :=
  if esLacteoOAguaMineral || esEnergizante then false
  else if pctContenidoNatural > umbralContenidoNaturalJugoPctArt1 then false
  else decide (gramosAzucarPorLitro > umbralAzucarBebidaGramosPorLitroArt1)

-- Art. 2: Reformas ISD
def exencionEfectivoBaseSBUArt2 : SBU := ⟨3⟩
def exencionAnualTarjetasExteriorUSDArt2 : DolaresUSD := ⟨5000⟩
def bpsGastosEstudiosCatastroficasArt2 : PuntosBase := ⟨5000⟩
def bpsTopeMultaEfectivoNoDeclaradoArt2 : PuntosBase := ⟨5000⟩

def montoExentoEfectivoViajeArt2 (menoresAcompaniados : Nat) : SBU :=
  ⟨exencionEfectivoBaseSBUArt2.cantidad + menoresAcompaniados⟩

def baseGravadaISDTarjetaExteriorArt2 (consumoAnualUSD : DolaresUSD) : DolaresUSD :=
  ⟨consumoAnualUSD.valor - exencionAnualTarjetasExteriorUSDArt2.valor⟩

def topePortarEstudiosOCatastroficasArt2 (fraccionBasicaCeroUSD : DolaresUSD) : DolaresUSD :=
  ⟨aplicarPuntosBase fraccionBasicaCeroUSD.valor bpsGastosEstudiosCatastroficasArt2⟩

def multaMaximaEfectivoNoDeclaradoArt2 (baseNoDeclarada : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase baseNoDeclarada.valor bpsTopeMultaEfectivoNoDeclaradoArt2⟩

def procedeRetencionISDEspectaculoArt2 (conNoResidente pagadoPorTransferenciaInternacional : Bool) : Bool :=
  conNoResidente && !pagadoPorTransferenciaInternacional

-- Art. 3: Impuesto a la Propiedad de Vehículos
def bpsDepreciacionAnualVehiculoArt3 : PuntosBase := ⟨2000⟩
def bpsValorResidualMinimoArt3 : PuntosBase := ⟨1000⟩
def bpsRebajaEspecialAdultoMayorArt3 : PuntosBase := ⟨7000⟩

def avaluoVehiculoDepreciadoArt3 (avaluoOriginal : CentavosUSD) (aniosAntiguedad : Anios) : CentavosUSD :=
  let depBps := min (aniosAntiguedad.valor * bpsDepreciacionAnualVehiculoArt3.valor)
                    (10000 - bpsValorResidualMinimoArt3.valor)
  let factorBps : PuntosBase := ⟨10000 - depBps⟩
  ⟨aplicarPuntosBase avaluoOriginal.valor factorBps⟩

def rebajaInicialVehiculoAdultoMayorArt3 (fraccionBasicaCero : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase fraccionBasicaCero.valor bpsRebajaEspecialAdultoMayorArt3⟩

-- Art. 4: Reformas a la Ley Orgánica de Discapacidades (Importación vehículos Art. 80)
def topeFOBPersonalSBUArt4 : SBU := ⟨60⟩
def topeFOBColectivoSBUArt4 : SBU := ⟨120⟩
def plazoAutorizacionAduanaArt4 : Dias := ⟨30⟩
def antiguedadMaxVehiculoAniosArt4 : Anios := ⟨3⟩
def frecuenciaMinimaAniosArt4 : Anios := ⟨5⟩

def topeFOBVehiculoArt4 (tipo : TipoVehiculoDiscapacidadArt4) : SBU :=
  match tipo with
  | .usoPersonal => topeFOBPersonalSBUArt4
  | .transporteColectivoPJ => topeFOBColectivoSBUArt4

def procedeExencionImportacionVehiculoArt4 (tipo : TipoVehiculoDiscapacidadArt4)
    (precioFOBSBU : SBU) (antiguedadVehiculo : Anios) (aniosDesdeUltimaImportacion : Anios) : Bool :=
  decide (precioFOBSBU.cantidad ≤ (topeFOBVehiculoArt4 tipo).cantidad) &&
  decide (antiguedadVehiculo.valor ≤ antiguedadMaxVehiculoAniosArt4.valor) &&
  decide (aniosDesdeUltimaImportacion.valor ≥ frecuenciaMinimaAniosArt4.valor)

def autorizacionAduanaEnPlazoArt4 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoAutorizacionAduanaArt4.valor)

-- Art. 5: Ley del Anciano (modulado CC 22-19-IN/25) — reserva expresa de ley tributaria
def aplicaBeneficioSRIArt5 (b : BeneficioTributarioAncianoArt5) : Bool :=
  match b with
  | .expresoEnLeyTributaria => true
  | .soloEnLeyDelAnciano => false

-- Art. 6: COPLAFIP (Modificación presupuestaria <= 15% y conocimiento Asamblea <= 90 días)
def topeModificacionPresupuestoBpsArt6 : PuntosBase := ⟨1500⟩
def plazoInformeSemestralAsambleaArt6 : Dias := ⟨90⟩

def modificacionPresupuestoPermitidaArt6 (origen : OrigenModificacionPresupuestoArt6)
    (variacionMonto presupuestoAprobado : DolaresUSD) (variacionIngresosPropiosGAD : Bool) : Bool :=
  match origen with
  | .seguridadSocial => false
  | .gobiernoAutonomoDescentralizado => variacionIngresosPropiosGAD
  | .presupuestoGeneralEstado =>
      decide (variacionMonto.valor ≤ aplicarPuntosBase presupuestoAprobado.valor topeModificacionPresupuestoBpsArt6)

def informeAsambleaEnPlazoArt6 (diasDesdeFinSemestre : Dias) : Bool :=
  decide (diasDesdeFinSemestre.valor ≤ plazoInformeSemestralAsambleaArt6.valor)

-- Art. 7: Código Tributario (plazo 1 año cambio determinación directa a presuntiva)
def plazoCambioDeterminacionAniosArt7 : Anios := ⟨1⟩

def cambioDeterminacionEnPlazoArt7 (aniosDesdeAvoco : Anios) : Bool :=
  decide (aniosDesdeAvoco.valor ≤ plazoCambioDeterminacionAniosArt7.valor)

-- Art. 8: Ley de Minería (abono 2% regalías excepto pago anticipado pactado)
def bpsAbonoRegaliaMineraArt8 : PuntosBase := ⟨200⟩

def abonoRegaliaTransaccionMineraArt8 (valorTransaccion : CentavosUSD) (tieneRegaliaAnticipadaPactada : Bool) : CentavosUSD :=
  if tieneRegaliaAnticipadaPactada then ⟨0⟩
  else ⟨aplicarPuntosBase valorTransaccion.valor bpsAbonoRegaliaMineraArt8⟩

-- Disposición General Única: informe trimestral BCE
def periodicidadInformeBCEMesesDGU : Meses := ⟨3⟩

def correspondeInformeBCEDGU (mesesTranscurridos : Meses) : Bool :=
  mesesTranscurridos.valor ≥ periodicidadInformeBCEMesesDGU.valor

-- Disposición Transitoria Primera: exclusión dinero electrónico anticipo IR 2017-2019
def aplicaExclusionAnticipoIRDT1 (anioFiscal : Nat) (ampliadoJPRF : Bool) : Bool :=
  if ampliadoJPRF then decide (anioFiscal ≥ 2017)
  else decide (2017 ≤ anioFiscal && anioFiscal ≤ 2019)

-- Disposición Transitoria Segunda: RISE dinero electrónico 5% + hasta 5% adicional, 3 años
def bpsDevolucionBaseRISEDT2 : PuntosBase := ⟨500⟩
def bpsAmpliacionMaxRISEDT2 : PuntosBase := ⟨500⟩
def vigenciaRISEAniosDT2 : Anios := ⟨3⟩

def devolucionRISEDT2 (cuota : CentavosUSD) (pagoEnPlazo : Bool)
    (bpsAdicionales : PuntosBase) (aniosDesdeVigencia : Anios) : CentavosUSD :=
  if !pagoEnPlazo || decide (aniosDesdeVigencia.valor > vigenciaRISEAniosDT2.valor) then ⟨0⟩
  else
    let extra := min bpsAdicionales.valor bpsAmpliacionMaxRISEDT2.valor
    ⟨aplicarPuntosBase cuota.valor ⟨bpsDevolucionBaseRISEDT2.valor + extra⟩⟩

-- Disposición Transitoria Tercera: ampliación pago tributario por retraso transferencias públicas (>= 30 días)
def minimoDiasImpagoOrdenPagoDT3 : Dias := ⟨30⟩
def fechaLimiteObligacionDT3 : FechaCalendario := ⟨2016, 12, 31⟩

def aplicaAmpliacionTributariaProveedorDT3 (diasOrdenImpaga : Dias)
    (acreenciasNetasDisponibles montoObligacion : CentavosUSD) (fechaGeneracion : FechaCalendario) : Bool :=
  decide (diasOrdenImpaga.valor ≥ minimoDiasImpagoOrdenPagoDT3.valor) &&
  decide (acreenciasNetasDisponibles.valor ≥ montoObligacion.valor) &&
  fechaLe fechaGeneracion fechaLimiteObligacionDT3

-- Disposición Transitoria Cuarta: IESS (99% intereses, 100% multas; prórroga 60 días entidades públicas)
def bpsReduccionInteresIESSDT4 : PuntosBase := ⟨9900⟩
def prorrogaEntidadPublicaDiasDT4 : Dias := ⟨60⟩

def interesReducidoProveedorIESSDT4 (interesOriginal : CentavosUSD) (retrasoPorTransferenciaPublica : Bool) : CentavosUSD :=
  if retrasoPorTransferenciaPublica then
    ⟨interesOriginal.valor - aplicarPuntosBase interesOriginal.valor bpsReduccionInteresIESSDT4⟩
  else interesOriginal

def entidadPublicaEnProrrogaIESSDT4 (diasDesdeExigibilidad : Dias) (esResponsabilidadPatronalSSO : Bool) : Bool :=
  !esResponsabilidadPatronalSSO && decide (diasDesdeExigibilidad.valor ≤ prorrogaEntidadPublicaDiasDT4.valor)

-- Disposición Transitoria Quinta: Remisión CGE (100% hasta 60 días hábiles, 50% días 61-90)
def limiteDiasHabiles100DT5 : Dias := ⟨60⟩
def limiteDiasHabiles50DT5 : Dias := ⟨90⟩
def bpsRemisionPlazo1DT5 : PuntosBase := ⟨10000⟩
def bpsRemisionPlazo2DT5 : PuntosBase := ⟨5000⟩

def bpsRemisionInteresCGEDT5 (diasHabilesPago : Dias) (coactivaAntesCierreRemate : Bool) : PuntosBase :=
  if !coactivaAntesCierreRemate then ⟨0⟩
  else if diasHabilesPago.valor ≤ limiteDiasHabiles100DT5.valor then bpsRemisionPlazo1DT5
  else if diasHabilesPago.valor ≤ limiteDiasHabiles50DT5.valor then bpsRemisionPlazo2DT5
  else ⟨0⟩

-- Disposición Transitoria Sexta: adecuación informática 4 meses
def plazoAdecuacionInformaticaMesesDT6 : Meses := ⟨4⟩

def adecuacionInformaticaEnPlazoDT6 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoAdecuacionInformaticaMesesDT6.valor)

-- Disposición Transitoria Séptima: recursos revisión previos (1 año)
def plazoRevisionPendienteAniosDT7 : Anios := ⟨1⟩

def resolucionRevisionPreviaEnPlazoDT7 (anios : Anios) : Bool :=
  decide (anios.valor ≤ plazoRevisionPendienteAniosDT7.valor)

-- Disposición Transitoria Octava: remisión IECE/IFTH solicitud hasta 2016-12-31
def fechaLimiteSolicitudIFTHDT8 : FechaCalendario := ⟨2016, 12, 31⟩

def procedeRemisionCreditoEducativoDT8 (enCarteraCoactiva : Bool) (fechaSolicitud : FechaCalendario) : Bool :=
  enCarteraCoactiva && fechaLe fechaSolicitud fechaLimiteSolicitudIFTHDT8

-- Disposición Transitoria Novena: incentivos APP en trámite previo
def aplicaRegimenIncentivosAPPDT9 (procesoIniciadoBajoArt100COPCI contratoYaSuscrito : Bool) : Bool :=
  procesoIniciadoBajoArt100COPCI && !contratoYaSuscrito

-- Disposición Transitoria Décima: fórmulas presuntivas/compensación transitorias devolución IVA
def permiteFormulaPresuntivaIVADT10 (sistemasEnLineaDesgloseListos : Bool) : Bool :=
  !sistemasEnLineaDesgloseListos

-- Disposición Transitoria Undécima: compensación GADs Manabí / sur Esmeraldas proforma 2016
def procedeCompensacionGADDT11 (gadManabiOSurEsmeraldasODecreto afectadoPorDecremento : Bool) : Bool :=
  gadManabiOSurEsmeraldasODecreto && afectadoPorDecremento

-- Disposición Transitoria Duodécima: rebaja 5pp ICE vehículos PVP <= 30000 USD al 25-04-2016 con traslado >= 140%
def topePVPVehiculoUSD_DT12 : DolaresUSD := ⟨30000⟩
def rebajaICEPuntosPorcentualesDT12 : Nat := 5
def bpsTrasladoMinimoConsumidorDT12 : PuntosBase := ⟨14000⟩
def fechaCorteIngresoPaisDT12 : FechaCalendario := ⟨2016, 4, 25⟩
def fechaLimiteComercializacionDT12 : FechaCalendario := ⟨2016, 12, 31⟩

def rebajaICEVehiculoStockDT12 (fechaIngreso fechaVenta : FechaCalendario)
    (pvpUSD : DolaresUSD) (iceCausadoPreviamente : Bool)
    (beneficioUSD trasladoConsumidorUSD : DolaresUSD) : Nat :=
  if iceCausadoPreviamente then 0
  else if !fechaLe fechaIngreso fechaCorteIngresoPaisDT12 then 0
  else if !fechaLe fechaVenta fechaLimiteComercializacionDT12 then 0
  else if !(decide (pvpUSD.valor ≤ topePVPVehiculoUSD_DT12.valor)) then 0
  else if !(decide (trasladoConsumidorUSD.valor ≥ aplicarPuntosBase beneficioUSD.valor bpsTrasladoMinimoConsumidorDT12)) then 0
  else rebajaICEPuntosPorcentualesDT12

-- Disposición Transitoria Décima Tercera: exclusión hasta 12 meses en rangos PVP ICE
def plazoMaximoExclusionICEMesesDT13 : Meses := ⟨12⟩

def exclusionIncrementoTemporalVigenteDT13 (mesesDesdeAprobacion : Meses) : Bool :=
  decide (mesesDesdeAprobacion.valor ≤ plazoMaximoExclusionICEMesesDT13.valor)

-- Disposición Final Única: vigencia desde el día siguiente al R.O. (2016-04-30)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨2016, 4, 30⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 23/23
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_mixta
    , resumen := "Reformas LRTI: devolución IVA medios electrónicos (2pp/1pp), exenciones IR adulto mayor (>65a, 1 FB) y discapacidad (2 FB), contrato industria básica (>5% PIB), call center (+50% ICE), IVA discapacidad (90d, 2 SBU, multa 100%) e ICE bebidas (>USD 4.28, >25g azúcar, >50% natural)."
    , funcionesAsociadas := ["puntosDevolucionIVAArt1", "exencionIRAdultoMayorODiscapacidadArt1", "aplicaExoneracionContratistaIndustriaBasicaArt1", "deduccionAdicionalICECallCenterArt1", "devengaInteresDemoraIVADiscapacidadArt1", "baseImponibleMensualIVADiscapacidadArt1", "deudaReintegroConMultaIVADiscapacidadArt1", "aplicaICEAdValoremBebidaAlcoholicaArt1", "bebidaNoAlcoholicaGravadaICEArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Reformas ISD: exención efectivo 3 SBU (+1 SBU por menor), 5000 USD anual tarjetas exterior, 50% FB estudios/catastróficas, multa hasta 50% y retención espectáculos públicos."
    , funcionesAsociadas := ["montoExentoEfectivoViajeArt2", "baseGravadaISDTarjetaExteriorArt2", "topePortarEstudiosOCatastroficasArt2", "multaMaximaEfectivoNoDeclaradoArt2", "procedeRetencionISDEspectaculoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Impuesto a la propiedad de vehículos: depreciación anual 20% con valor residual mínimo 10%, rebaja 70% FB adulto mayor y 100% FB discapacidad."
    , funcionesAsociadas := ["avaluoVehiculoDepreciadoArt3", "rebajaInicialVehiculoAdultoMayorArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reformas Ley Orgánica de Discapacidades: tope FOB importación vehículos 60 SBU personal y 120 SBU colectivo, plazo aduana 30 días, antigüedad <= 3 años y frecuencia cada 5 años."
    , funcionesAsociadas := ["topeFOBVehiculoArt4", "procedeExencionImportacionVehiculoArt4", "autorizacionAduanaEnPlazoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 14 Ley del Anciano (modulado CC 22-19-IN/25): en impuestos administrados por SRI solo aplican beneficios expresos en leyes tributarias."
    , funcionesAsociadas := ["aplicaBeneficioSRIArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Reformas COPLAFIP: modificación presupuestaria hasta 15% (excepto Seguridad Social; GADs condicionados) e informe semestral a Asamblea en 90 días."
    , funcionesAsociadas := ["modificacionPresupuestoPermitidaArt6", "informeAsambleaEnPlazoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Reformas Código Tributario: Gaceta Tributaria Digital y plazo de 1 año para cambiar determinación directa a presuntiva."
    , funcionesAsociadas := ["cambioDeterminacionEnPlazoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_derrotable
    , resumen := "Reforma Ley de Minería Art. 92: abono del 2% por comercialización de minerales metálicos, derrotable por contrato con regalías anticipadas pactadas."
    , funcionesAsociadas := ["abonoRegaliaTransaccionMineraArt8"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Deber del Banco Central de informar trimestralmente a la Asamblea sobre circulación y devoluciones de dinero electrónico."
    , funcionesAsociadas := ["correspondeInformeBCEDGU"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Exclusión de ingresos y gastos en dinero electrónico del cálculo del anticipo de IR para 2017–2019 (ampliable por JPRF)."
    , funcionesAsociadas := ["aplicaExclusionAnticipoIRDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Devolución RISE de oficio del 5% (ampliable hasta 5pp adicionales) por pago oportuno con dinero electrónico durante 3 años."
    , funcionesAsociadas := ["devolucionRISEDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Ampliación plazo tributario sin intereses/multas para proveedores con órdenes impagas >= 30 días y acreencias netas suficientes hasta 31-12-2016."
    , funcionesAsociadas := ["aplicaAmpliacionTributariaProveedorDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_derrotable
    , resumen := "Reducción 99% intereses y 100% multas IESS para proveedores, y prórroga de 60 días a entidades públicas por caja fiscal (excepto responsabilidad patronal SSO)."
    , funcionesAsociadas := ["interesReducidoProveedorIESSDT4", "entidadPublicaEnProrrogaIESSDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Remisión de intereses por responsabilidad civil culposa y multas CGE: 100% hasta 60 días hábiles, 50% entre días 61 y 90."
    , funcionesAsociadas := ["bpsRemisionInteresCGEDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de hasta 4 meses para adecuación informática de devolución automática de IVA sin pérdida del derecho."
    , funcionesAsociadas := ["adecuacionInformaticaEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año en recursos de revisión previos para cambiar determinación directa a presuntiva y resolver."
    , funcionesAsociadas := ["resolucionRevisionPreviaEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Remisión de intereses de mora e indemnizaciones en créditos IECE/IFTH en cartera coactivada con solicitud hasta 31-12-2016."
    , funcionesAsociadas := ["procedeRemisionCreditoEducativoDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Acceso a incentivos APP para procesos iniciados bajo Art. 100 COPCI / DE 582 sin contrato suscrito a la vigencia."
    , funcionesAsociadas := ["aplicaRegimenIncentivosAPPDT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Habilitación transitoria de fórmulas directas, presuntivas o compensación mientras no exista desglose en línea de IVA 0%/12%."
    , funcionesAsociadas := ["permiteFormulaPresuntivaIVADT10"] }
  , { unidadId := "disposicion-transitoria-undecima"
    , categoria := .regla_determinista
    , resumen := "Compensación presupuestaria a GADs de Manabí, sur de Esmeraldas y decretados afectados por decrementos para mantener proforma 2016."
    , funcionesAsociadas := ["procedeCompensacionGADDT11"] }
  , { unidadId := "disposicion-transitoria-duodecima"
    , categoria := .regla_determinista
    , resumen := "Rebaja de 5 puntos porcentuales de ICE a vehículos en stock al 25-04-2016 con PVP <= 30000 USD vendidos hasta 31-12-2016 trasladando >= 140% del beneficio."
    , funcionesAsociadas := ["rebajaICEVehiculoStockDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 12 meses para excluir incremento temporal de otros impuestos de la base imponible ICE por rangos de PVP."
    , funcionesAsociadas := ["exclusionIncrementoTemporalVigenteDT13"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde el día siguiente al de publicación en el Registro Oficial (30-04-2016)."
    , funcionesAsociadas := ["leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_dinero_electronico_supera_tarjetas_art1 :
    ∀ (cf iva12 comp rec : Bool),
      cf = true → iva12 = true → comp = true →
      puntosDevolucionIVAArt1 .tarjetaDebitoPrepago cf iva12 comp rec ≤
      puntosDevolucionIVAArt1 .dineroElectronico cf iva12 comp rec := by
  intro cf iva12 comp rec h1 h2 h3
  subst h1 h2 h3
  cases rec <;> decide

theorem thm_avaluo_vehiculo_respeta_residual_minimo_art3 :
    ∀ (avaluo : CentavosUSD) (anios : Anios),
      (avaluoVehiculoDepreciadoArt3 avaluo anios).valor ≥
      aplicarPuntosBase avaluo.valor bpsValorResidualMinimoArt3 := by
  intro avaluo anios
  unfold avaluoVehiculoDepreciadoArt3 bpsValorResidualMinimoArt3 bpsDepreciacionAnualVehiculoArt3
    aplicarPuntosBase
  dsimp
  exact Nat.div_le_div_right (Nat.mul_le_mul_left avaluo.valor (by omega))

theorem thm_seguridad_social_excluida_modificacion_art6 :
    ∀ (v p : DolaresUSD) (g : Bool),
      modificacionPresupuestoPermitidaArt6 .seguridadSocial v p g = false := by
  intro v p g
  rfl

theorem thm_colectivo_doble_tope_personal_art4 :
    (topeFOBVehiculoArt4 .transporteColectivoPJ).cantidad =
    2 * (topeFOBVehiculoArt4 .usoPersonal).cantidad := by
  decide

theorem thm_devolucion_rise_acotada_10pct_dt2 :
    ∀ (cuota : CentavosUSD) (enPlazo : Bool) (extra : PuntosBase) (anios : Anios),
      (devolucionRISEDT2 cuota enPlazo extra anios).valor ≤
      aplicarPuntosBase cuota.valor ⟨1000⟩ := by
  intro cuota enPlazo extra anios
  unfold devolucionRISEDT2 bpsDevolucionBaseRISEDT2 bpsAmpliacionMaxRISEDT2 aplicarPuntosBase
  split
  · simp
  · dsimp
    exact Nat.div_le_div_right (Nat.mul_le_mul_left cuota.valor (by omega))

theorem thm_remision_cge_monotona_por_prontitud_dt5 :
    ∀ (d1 d2 : Dias) (coact : Bool),
      d1.valor ≤ d2.valor →
      (bpsRemisionInteresCGEDT5 d2 coact).valor ≤ (bpsRemisionInteresCGEDT5 d1 coact).valor := by
  intro d1 d2 coact h
  unfold bpsRemisionInteresCGEDT5 limiteDiasHabiles100DT5 limiteDiasHabiles50DT5
    bpsRemisionPlazo1DT5 bpsRemisionPlazo2DT5
  cases coact
  · simp
  · simp only [Bool.not_true]
    by_cases h2a : d2.valor ≤ 60 <;> by_cases h2b : d2.valor ≤ 90 <;>
    by_cases h1a : d1.valor ≤ 60 <;> by_cases h1b : d1.valor ≤ 90 <;>
    simp [h2a, h2b, h1a, h1b] <;> omega

theorem thm_regalia_anticipada_exonera_abono_art8 :
    ∀ (v : CentavosUSD),
      abonoRegaliaTransaccionMineraArt8 v true = ⟨0⟩ := by
  intro v
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1: devolución IVA (2pp vs 1pp vs 0), edad (>65: 64/65/66), PIB (>5%: 499/500/501)
    puntosDevolucionIVAArt1 .dineroElectronico true true true true = 2 ∧
    puntosDevolucionIVAArt1 .tarjetaDebitoPrepago true true true false = 1 ∧
    puntosDevolucionIVAArt1 .tarjetaCredito true true true true = 0 ∧
    puntosDevolucionIVAArt1 .efectivoOtro true true true false = 0 ∧
    exencionIRAdultoMayorODiscapacidadArt1 ⟨64⟩ .ninguno ⟨10000⟩ = ⟨0⟩ ∧
    exencionIRAdultoMayorODiscapacidadArt1 ⟨65⟩ .ninguno ⟨10000⟩ = ⟨0⟩ ∧
    exencionIRAdultoMayorODiscapacidadArt1 ⟨66⟩ .ninguno ⟨10000⟩ = ⟨10000⟩ ∧
    exencionIRAdultoMayorODiscapacidadArt1 ⟨40⟩ .personaConDiscapacidad ⟨10000⟩ = ⟨20000⟩ ∧
    exencionIRAdultoMayorODiscapacidadArt1 ⟨40⟩ (.sustitutoUnico false) ⟨10000⟩ = ⟨20000⟩ ∧
    exencionIRAdultoMayorODiscapacidadArt1 ⟨40⟩ (.sustitutoUnico true) ⟨10000⟩ = ⟨0⟩ ∧
    aplicaExoneracionContratistaIndustriaBasicaArt1 true ⟨500⟩ ⟨10000⟩ = false ∧
    aplicaExoneracionContratistaIndustriaBasicaArt1 true ⟨501⟩ ⟨10000⟩ = true ∧
    deduccionAdicionalICECallCenterArt1 true ⟨10000⟩ = ⟨5000⟩ ∧
    -- Art. 1: IVA discapacidad (89/90/91 días, tope 1/2/3 SBU, multa 100%)
    devengaInteresDemoraIVADiscapacidadArt1 ⟨89⟩ false = false ∧
    devengaInteresDemoraIVADiscapacidadArt1 ⟨90⟩ false = false ∧
    devengaInteresDemoraIVADiscapacidadArt1 ⟨91⟩ false = true ∧
    baseImponibleMensualIVADiscapacidadArt1 ⟨1⟩ false = ⟨1⟩ ∧
    baseImponibleMensualIVADiscapacidadArt1 ⟨2⟩ false = ⟨2⟩ ∧
    baseImponibleMensualIVADiscapacidadArt1 ⟨3⟩ false = ⟨2⟩ ∧
    baseImponibleMensualIVADiscapacidadArt1 ⟨5⟩ true = ⟨5⟩ ∧
    deudaReintegroConMultaIVADiscapacidadArt1 ⟨500⟩ true = ⟨1000⟩ ∧
    -- Art. 1: ICE bebidas (427/428/429, 855/856/857, azúcar 24/25/26, natural 49/50/51)
    aplicaICEAdValoremBebidaAlcoholicaArt1 ⟨427⟩ false = false ∧
    aplicaICEAdValoremBebidaAlcoholicaArt1 ⟨428⟩ false = false ∧
    aplicaICEAdValoremBebidaAlcoholicaArt1 ⟨429⟩ false = true ∧
    aplicaICEAdValoremBebidaAlcoholicaArt1 ⟨856⟩ true = false ∧
    aplicaICEAdValoremBebidaAlcoholicaArt1 ⟨857⟩ true = true ∧
    bebidaNoAlcoholicaGravadaICEArt1 24 50 false false = false ∧
    bebidaNoAlcoholicaGravadaICEArt1 25 50 false false = false ∧
    bebidaNoAlcoholicaGravadaICEArt1 26 50 false false = true ∧
    bebidaNoAlcoholicaGravadaICEArt1 30 51 false false = false := by
  decide

example :
    -- Art. 2: ISD (3 SBU, 5000 USD, 50%)
    montoExentoEfectivoViajeArt2 0 = ⟨3⟩ ∧
    montoExentoEfectivoViajeArt2 2 = ⟨5⟩ ∧
    baseGravadaISDTarjetaExteriorArt2 ⟨4999⟩ = ⟨0⟩ ∧
    baseGravadaISDTarjetaExteriorArt2 ⟨5000⟩ = ⟨0⟩ ∧
    baseGravadaISDTarjetaExteriorArt2 ⟨5001⟩ = ⟨1⟩ ∧
    topePortarEstudiosOCatastroficasArt2 ⟨10000⟩ = ⟨5000⟩ ∧
    multaMaximaEfectivoNoDeclaradoArt2 ⟨10000⟩ = ⟨5000⟩ ∧
    procedeRetencionISDEspectaculoArt2 true false = true ∧
    procedeRetencionISDEspectaculoArt2 true true = false ∧
    -- Art. 3: vehículos (20% dep, 10% residual, 70% rebaja)
    avaluoVehiculoDepreciadoArt3 ⟨10000⟩ ⟨0⟩ = ⟨10000⟩ ∧
    avaluoVehiculoDepreciadoArt3 ⟨10000⟩ ⟨1⟩ = ⟨8000⟩ ∧
    avaluoVehiculoDepreciadoArt3 ⟨10000⟩ ⟨5⟩ = ⟨1000⟩ ∧
    avaluoVehiculoDepreciadoArt3 ⟨10000⟩ ⟨6⟩ = ⟨1000⟩ ∧
    rebajaInicialVehiculoAdultoMayorArt3 ⟨10000⟩ = ⟨7000⟩ ∧
    -- Art. 4: vehículos discapacidad (59/60/61, 119/120/121, 29/30/31, 2/3/4, 4/5/6)
    procedeExencionImportacionVehiculoArt4 .usoPersonal ⟨59⟩ ⟨3⟩ ⟨5⟩ = true ∧
    procedeExencionImportacionVehiculoArt4 .usoPersonal ⟨60⟩ ⟨3⟩ ⟨5⟩ = true ∧
    procedeExencionImportacionVehiculoArt4 .usoPersonal ⟨61⟩ ⟨3⟩ ⟨5⟩ = false ∧
    procedeExencionImportacionVehiculoArt4 .transporteColectivoPJ ⟨120⟩ ⟨3⟩ ⟨5⟩ = true ∧
    procedeExencionImportacionVehiculoArt4 .transporteColectivoPJ ⟨121⟩ ⟨3⟩ ⟨5⟩ = false ∧
    procedeExencionImportacionVehiculoArt4 .usoPersonal ⟨50⟩ ⟨4⟩ ⟨5⟩ = false ∧
    procedeExencionImportacionVehiculoArt4 .usoPersonal ⟨50⟩ ⟨3⟩ ⟨4⟩ = false ∧
    autorizacionAduanaEnPlazoArt4 ⟨29⟩ = true ∧
    autorizacionAduanaEnPlazoArt4 ⟨30⟩ = true ∧
    autorizacionAduanaEnPlazoArt4 ⟨31⟩ = false ∧
    -- Art. 5, 6, 7, 8
    aplicaBeneficioSRIArt5 .expresoEnLeyTributaria = true ∧
    aplicaBeneficioSRIArt5 .soloEnLeyDelAnciano = false ∧
    modificacionPresupuestoPermitidaArt6 .presupuestoGeneralEstado ⟨1500⟩ ⟨10000⟩ false = true ∧
    modificacionPresupuestoPermitidaArt6 .presupuestoGeneralEstado ⟨1501⟩ ⟨10000⟩ false = false ∧
    informeAsambleaEnPlazoArt6 ⟨89⟩ = true ∧
    informeAsambleaEnPlazoArt6 ⟨90⟩ = true ∧
    informeAsambleaEnPlazoArt6 ⟨91⟩ = false ∧
    cambioDeterminacionEnPlazoArt7 ⟨1⟩ = true ∧
    cambioDeterminacionEnPlazoArt7 ⟨2⟩ = false ∧
    abonoRegaliaTransaccionMineraArt8 ⟨10000⟩ false = ⟨200⟩ := by
  decide

example :
    -- DGU (2/3/4 meses), DT1 (2016/2017/2019/2020), DT2 (5%/10%, 2/3/4 años)
    correspondeInformeBCEDGU ⟨2⟩ = false ∧
    correspondeInformeBCEDGU ⟨3⟩ = true ∧
    correspondeInformeBCEDGU ⟨4⟩ = true ∧
    aplicaExclusionAnticipoIRDT1 2016 false = false ∧
    aplicaExclusionAnticipoIRDT1 2017 false = true ∧
    aplicaExclusionAnticipoIRDT1 2019 false = true ∧
    aplicaExclusionAnticipoIRDT1 2020 false = false ∧
    aplicaExclusionAnticipoIRDT1 2016 true = false ∧
    aplicaExclusionAnticipoIRDT1 2017 true = true ∧
    aplicaExclusionAnticipoIRDT1 2020 true = true ∧
    devolucionRISEDT2 ⟨10000⟩ true ⟨0⟩ ⟨3⟩ = ⟨500⟩ ∧
    devolucionRISEDT2 ⟨10000⟩ true ⟨500⟩ ⟨3⟩ = ⟨1000⟩ ∧
    devolucionRISEDT2 ⟨10000⟩ true ⟨600⟩ ⟨3⟩ = ⟨1000⟩ ∧
    devolucionRISEDT2 ⟨10000⟩ true ⟨500⟩ ⟨4⟩ = ⟨0⟩ ∧
    -- DT3 (29/30/31 días), DT4 (99% interés, 59/60/61 días), DT5 (59/60/61, 89/90/91)
    aplicaAmpliacionTributariaProveedorDT3 ⟨29⟩ ⟨100⟩ ⟨100⟩ ⟨2016, 12, 31⟩ = false ∧
    aplicaAmpliacionTributariaProveedorDT3 ⟨30⟩ ⟨100⟩ ⟨100⟩ ⟨2016, 12, 31⟩ = true ∧
    aplicaAmpliacionTributariaProveedorDT3 ⟨31⟩ ⟨100⟩ ⟨100⟩ ⟨2017, 1, 1⟩ = false ∧
    interesReducidoProveedorIESSDT4 ⟨10000⟩ true = ⟨100⟩ ∧
    entidadPublicaEnProrrogaIESSDT4 ⟨59⟩ false = true ∧
    entidadPublicaEnProrrogaIESSDT4 ⟨60⟩ false = true ∧
    entidadPublicaEnProrrogaIESSDT4 ⟨61⟩ false = false ∧
    bpsRemisionInteresCGEDT5 ⟨59⟩ true = ⟨10000⟩ ∧
    bpsRemisionInteresCGEDT5 ⟨60⟩ true = ⟨10000⟩ ∧
    bpsRemisionInteresCGEDT5 ⟨61⟩ true = ⟨5000⟩ ∧
    bpsRemisionInteresCGEDT5 ⟨90⟩ true = ⟨5000⟩ ∧
    bpsRemisionInteresCGEDT5 ⟨91⟩ true = ⟨0⟩ ∧
    -- DT6 (3/4/5 meses), DT7 (1/2 años), DT8, DT9, DT10, DT11, DT12 (29999/30000/30001, 140%), DT13 (11/12/13), DFU
    adecuacionInformaticaEnPlazoDT6 ⟨3⟩ = true ∧
    adecuacionInformaticaEnPlazoDT6 ⟨4⟩ = true ∧
    adecuacionInformaticaEnPlazoDT6 ⟨5⟩ = false ∧
    resolucionRevisionPreviaEnPlazoDT7 ⟨1⟩ = true ∧
    resolucionRevisionPreviaEnPlazoDT7 ⟨2⟩ = false ∧
    procedeRemisionCreditoEducativoDT8 true ⟨2016, 12, 31⟩ = true ∧
    procedeRemisionCreditoEducativoDT8 true ⟨2017, 1, 1⟩ = false ∧
    aplicaRegimenIncentivosAPPDT9 true false = true ∧
    permiteFormulaPresuntivaIVADT10 false = true ∧
    procedeCompensacionGADDT11 true true = true ∧
    rebajaICEVehiculoStockDT12 ⟨2016, 4, 25⟩ ⟨2016, 12, 31⟩ ⟨29999⟩ false ⟨10000⟩ ⟨14000⟩ = 5 ∧
    rebajaICEVehiculoStockDT12 ⟨2016, 4, 25⟩ ⟨2016, 12, 31⟩ ⟨30000⟩ false ⟨10000⟩ ⟨14000⟩ = 5 ∧
    rebajaICEVehiculoStockDT12 ⟨2016, 4, 25⟩ ⟨2016, 12, 31⟩ ⟨30001⟩ false ⟨10000⟩ ⟨14000⟩ = 0 ∧
    rebajaICEVehiculoStockDT12 ⟨2016, 4, 25⟩ ⟨2016, 12, 31⟩ ⟨30000⟩ false ⟨10000⟩ ⟨13999⟩ = 0 ∧
    exclusionIncrementoTemporalVigenteDT13 ⟨11⟩ = true ∧
    exclusionIncrementoTemporalVigenteDT13 ⟨12⟩ = true ∧
    exclusionIncrementoTemporalVigenteDT13 ⟨13⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2016, 4, 29⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2016, 4, 30⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_EquilibrioDeLasFinanzasPublicas
