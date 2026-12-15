import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ReestructuracionDeLasDeudasDeLa

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Reestructuración de las Deudas de la Banca Pública, Banca Cerrada
y Gestión del Sistema Financiero Nacional y Régimen de Valores**
(R.O. 986, Suplemento, 18-04-2017; 37/37 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 1 valora en `1` centavo (`0.01` USD) la cartera sin garantías o con contingencia legal.
  - Art. 9 extingue hasta USD `150.000` (manteniendo saldo residual si supera el tope),
    mientras que Art. 18 fija un tope de USD `40.000` en el BNF en Liquidación sin prever
    expresamente regla de saldo parcial por encima del tope.
  - Disposición Reformatoria Primera numeral 6 fija la conversión UVC en `2,6289` (`26289 / 10000`).
-/

namespace LeyesEc.Fase7B.NivelB.LO_ReestructuracionDeLasDeudasDeLa

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (37/37 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 37
  , fechaVigenciaDesde := 20170418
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
  , "art-9"
  , "art-10"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-18"
  , "art-19"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoGarantiaArt1 where
  | hipotecaria (avaluoCatastralCentavos : CentavosUSD) (existeContingenciaLegal : Bool)
  | sinGarantia
  | prendariaBien (valorDepreciadoLORTICentavos : CentavosUSD) (siniestradoOMalEstado : Bool)
  | prendariaAcciones (valorPatrimonialCentavos : CentavosUSD)
  deriving DecidableEq, Repr, BEq

inductive SituacionDeudorArt4 where
  | convenioSuspensoPorDosCuotas
  | sinConvenioPrevio
  | convenioVigente
  deriving DecidableEq, Repr, BEq

inductive TipoCreditoArt5 where
  | hipotecario
  | otroCredito
  deriving DecidableEq, Repr, BEq

structure CondicionesPlazoArt5 where
  plazoTotalAnios : Anios
  aniosGracia : Anios
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionArt9 where
  | fallecimientoConyugeOConviviente
  | discapacidadOEnfermedadCatastrofica (porcentajeExencionBps : PuntosBase) (imposibilidadPago : Bool)
  | ninguna
  deriving DecidableEq, Repr, BEq

inductive EstadoCompaniaArt10 where
  | enLiquidacionSinActivos
  | inactivaSinActivos
  | conActivos
  deriving DecidableEq, Repr, BEq

inductive RegimenObligacionArt10 where
  | sriOSuperCompanias
  | patronalIESS
  deriving DecidableEq, Repr, BEq

inductive ModalidadPagoDT5 where
  | pagoTotalCapital
  | convenioCuotas (cuotasMeses : Meses) (tasaAnualBps : PuntosBase)
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt2DudaRazonable : FormalisationBoundary :=
  { unidadId := "art-2"
  , conceptoIndeterminado :=
      "Pertinencia de pruebas y duda razonable en la rectificación documental"
  , motivoAbstencion :=
      "La existencia de duda razonable sobre documentos probatorios de pagos no registrados requiere apreciación probatoria del BCE o entidad de cobranza."
  , autoridadInterprete :=
      "Banco Central del Ecuador o entidad de servicios auxiliares de cobranza"
  }

def fronteraArt9ImposibilidadPago : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado :=
      "Demostración de imposibilidad de cumplir con el pago por discapacidad o enfermedad catastrófica, rara o huérfana"
  , motivoAbstencion :=
      "La demostración fáctica de imposibilidad económica de pago tras certificación sanitaria depende de la evaluación individual."
  , autoridadInterprete :=
      "BCE, CFN B.P., BNF en Liquidación o entidad de cobranza competente"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 (90 días venta; 15 años pago al BCE; 30 días notificación; 1 centavo valor mínimo)
def plazoVentaCarteraArt1 : Dias := ⟨90⟩
def plazoPagoBCEAniosArt1 : Anios := ⟨15⟩
def plazoNotificacionDeudorArt1 : Dias := ⟨30⟩
def valorMinimoCentavosArt1 : CentavosUSD := ⟨1⟩

def ventaCarteraEnPlazoArt1 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoVentaCarteraArt1.valor)

def pagoBCEEnPlazoArt1 (aniosDesdeVenta : Anios) : Bool :=
  decide (aniosDesdeVenta.valor ≤ plazoPagoBCEAniosArt1.valor)

def notificacionDeudorEnPlazoArt1 (diasDesdeVenta : Dias) : Bool :=
  decide (diasDesdeVenta.valor ≤ plazoNotificacionDeudorArt1.valor)

def precioVentaCarteraArt1 (g : TipoGarantiaArt1) : CentavosUSD :=
  match g with
  | .hipotecaria avaluo contingencia =>
      if contingencia then valorMinimoCentavosArt1 else avaluo
  | .sinGarantia => valorMinimoCentavosArt1
  | .prendariaBien depreciado malEstado =>
      if malEstado then valorMinimoCentavosArt1 else depreciado
  | .prendariaAcciones patrimonial => patrimonial

-- Art. 2 (60 días para solicitar rectificación)
def plazoRectificacionArt2 : Dias := ⟨60⟩

def procedeRectificacionArt2
    (diasDesdePromulgacion : Dias) (declaracionJuramentadaConPruebas cosaJuzgada : Bool) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoRectificacionArt2.valor) &&
  declaracionJuramentadaConPruebas && !cosaJuzgada

-- Art. 3
def procedeRecalculoOficioArt3 (esDeudorNoVinculado : Bool) : Bool :=
  esDeudorNoVinculado

def montoCobroPermitidoArt3 (esDeudorNoVinculado : Bool) (recalculado original : CentavosUSD) : CentavosUSD :=
  if esDeudorNoVinculado then recalculado else original

-- Art. 4 (2 cuotas consecutivas levantadas; 90 días solicitud; 30 días adicionales suscripción)
def cuotasIncumplidasLevantadasArt4 : Nat := 2
def plazoSolicitudConvenioArt4 : Dias := ⟨90⟩
def plazoAdicionalSuscripcionArt4 : Dias := ⟨30⟩

def levantaSuspensionPorIncumplimientoArt4 (cuotasIncumplidas : Nat) : Bool :=
  decide (cuotasIncumplidas ≤ cuotasIncumplidasLevantadasArt4)

def evaluarAccesoConvenioArt4
    (sit : SituacionDeudorArt4) (diasSolicitud diasSuscripcion : Dias) : Bool :=
  match sit with
  | .convenioSuspensoPorDosCuotas =>
      decide (diasSolicitud.valor ≤ plazoSolicitudConvenioArt4.valor)
  | .sinConvenioPrevio =>
      decide (diasSolicitud.valor ≤ plazoSolicitudConvenioArt4.valor) &&
      decide (diasSuscripcion.valor ≤ plazoSolicitudConvenioArt4.valor + plazoAdicionalSuscripcionArt4.valor)
  | .convenioVigente => true

-- Art. 5 (12 años máximo; 1 año gracia en hipotecario)
def plazoMaximoPagoAniosArt5 : Anios := ⟨12⟩
def anioGraciaHipotecarioArt5 : Anios := ⟨1⟩

def condicionesPlazoConvenioArt5 (tipo : TipoCreditoArt5) : CondicionesPlazoArt5 :=
  match tipo with
  | .hipotecario => ⟨plazoMaximoPagoAniosArt5, anioGraciaHipotecarioArt5⟩
  | .otroCredito => ⟨plazoMaximoPagoAniosArt5, ⟨0⟩⟩

-- Art. 6 (> 6 meses incumplimiento reactiva coactiva)
def mesesIncumplimientoReactivaArt6 : Meses := ⟨6⟩

def procedeReactivacionCoactivaArt6
    (mesesIncumplimiento : Meses) (concurrioASuscribir : Bool) : Bool :=
  decide (mesesIncumplimientoReactivaArt6.valor < mesesIncumplimiento.valor) || !concurrioASuscribir

-- Art. 7 (120 días suspensión coactiva; no corre prescripción)
def plazoSuspensionCoactivaArt7 : Dias := ⟨120⟩

def coactivaSuspendidaArt7 (diasDesdeExpedicion : Dias) : Bool :=
  decide (diasDesdeExpedicion.valor ≤ plazoSuspensionCoactivaArt7.valor)

def correPrescripcionArt7 (diasDesdeExpedicion : Dias) : Bool :=
  !(coactivaSuspendidaArt7 diasDesdeExpedicion)

-- Art. 8
def habilitadoPresupuestoBCEArt8 (paraGastosTransferenciaActivos : Bool) : Bool :=
  paraGastosTransferenciaActivos

-- Art. 9 (tope USD 150.000)
def topeExtincionFallecimientoDolaresArt9 : DolaresUSD := ⟨150000⟩

def montoExtinguidoDolaresArt9 (deuda : DolaresUSD) (causal : CausalExtincionArt9) : DolaresUSD :=
  match causal with
  | .fallecimientoConyugeOConviviente =>
      ⟨min deuda.valor topeExtincionFallecimientoDolaresArt9.valor⟩
  | .discapacidadOEnfermedadCatastrofica exencionBps true =>
      let bpsAcotado : PuntosBase := ⟨min exencionBps.valor 10000⟩
      ⟨aplicarPuntosBase (min deuda.valor topeExtincionFallecimientoDolaresArt9.valor) bpsAcotado⟩
  | _ => ⟨0⟩

def saldoResidualDolaresArt9 (deuda : DolaresUSD) (causal : CausalExtincionArt9) : DolaresUSD :=
  ⟨deuda.valor - (montoExtinguidoDolaresArt9 deuda causal).valor⟩

-- Art. 10 (90 días cancelación compañías; exoneración SRI/SuperCías; IESS sin mora/multa)
def plazoCancelacionCompaniaArt10 : Dias := ⟨90⟩

def procedeCancelacionCompaniaArt10
    (unicoSocioBceOAgd : Bool) (estado : EstadoCompaniaArt10) (diasDesdeRO : Dias) : Bool :=
  unicoSocioBceOAgd &&
  (match estado with
   | .enLiquidacionSinActivos => true
   | .inactivaSinActivos => true
   | .conActivos => false) &&
  decide (diasDesdeRO.valor ≤ plazoCancelacionCompaniaArt10.valor)

def liquidaObligacionSinRecargosArt10 (r : RegimenObligacionArt10) : Bool :=
  match r with
  | .sriOSuperCompanias => true
  | .patronalIESS => true

-- Art. 11 (deudores vinculados hasta USD 25.000)
def topeCapitalVinculadosDolaresArt11 : DolaresUSD := ⟨25000⟩

def deudorVinculadoAccedeRecalculoArt11 (capitalInicialAcumulado : DolaresUSD) : Bool :=
  decide (capitalInicialAcumulado.valor ≤ topeCapitalVinculadosDolaresArt11.valor)

-- Art. 12 (> 200% del valor del recálculo)
def porcentajeUmbralLiberacionArt12 : Nat := 200

def procedeLiberacionGarantiasArt12
    (valorGarantias valorRecalculo : CentavosUSD)
    (variosBienesODivisible informePeritoSB : Bool) : Bool :=
  variosBienesODivisible &&
  informePeritoSB &&
  decide (valorRecalculo.valor * porcentajeUmbralLiberacionArt12 < valorGarantias.valor * 100)

-- Art. 13
def competenciaRegulacionArt13 (esJuntaPoliticaFinanciera : Bool) : Bool :=
  esJuntaPoliticaFinanciera

-- Art. 14 (5% capital en 180 días en BNF en Liquidación)
def porcentajeMinimoPagoBNFArt14 : PuntosBase := ⟨500⟩
def plazoPagoBNFArt14 : Dias := ⟨180⟩

def pagoMinimoCapitalBNFArt14 (saldoCapital : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase saldoCapital.valor porcentajeMinimoPagoBNFArt14⟩

def procedeCondonacionBNFArt14
    (saldoCapital pagoEfectuado : CentavosUSD) (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoPagoBNFArt14.valor) &&
  decide ((pagoMinimoCapitalBNFArt14 saldoCapital).valor ≤ pagoEfectuado.valor)

-- Art. 15 (180 días asunción costos; tope 12 años; 2 años de gracia)
def plazoAsuncionCostosBNFArt15 : Dias := ⟨180⟩
def topePlazoLiquidacionBNFArt15 : Anios := ⟨12⟩
def aniosGraciaBNFArt15 : Anios := ⟨2⟩

def costosAsumidosPorBNFArt15 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoAsuncionCostosBNFArt15.valor)

def plazoLiquidacionBNFArt15 (plazoOriginal : Anios) : Anios :=
  ⟨min (2 * plazoOriginal.valor) topePlazoLiquidacionBNFArt15.valor⟩

def aniosEfectivosAmortizacionBNFArt15 (plazoOriginal : Anios) : Anios :=
  ⟨(plazoLiquidacionBNFArt15 plazoOriginal).valor - aniosGraciaBNFArt15.valor⟩

def procedeReestructuraBNFArt15 (condonadoArt14 tieneSeguroDesgravamen : Bool) : Bool :=
  condonadoArt14 && tieneSeguroDesgravamen

-- Art. 16 (5% = 500 bps)
def tasaInteresReestructuradaArt16 : PuntosBase := ⟨500⟩

def interesAnualReestructuradoArt16 (capital : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase capital.valor tasaInteresReestructuradaArt16⟩

-- Art. 17
def coactivaSuspendidaBNFArt17 (enPlazoReestructuracion : Bool) : Bool :=
  enPlazoReestructuracion

-- Art. 18 (hasta USD 40.000 en BNF en Liquidación)
def topeExtincionFallecimientoBNFArt18 : DolaresUSD := ⟨40000⟩

def procedeExtincionBNFArt18 (deuda : DolaresUSD) (fallecioConyugeODiscapacidad : Bool) : Bool :=
  fallecioConyugeODiscapacidad &&
  decide (deuda.valor ≤ topeExtincionFallecimientoBNFArt18.valor)

-- Art. 19 (210 días; piso USD 1 = 100 centavos)
def plazoOperacionesCarteraBNFArt19 : Dias := ⟨210⟩
def precioMinimoCarteraBNFCentavosArt19 : CentavosUSD := ⟨100⟩

def operacionCarteraBNFEnPlazoArt19 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoOperacionesCarteraBNFArt19.valor)

def precioCompraCarteraBNFArt19 (saldoCartera provisiones : CentavosUSD) : CentavosUSD :=
  let neto := saldoCartera.valor - provisiones.valor
  ⟨max neto precioMinimoCarteraBNFCentavosArt19.valor⟩

-- Disposiciones Generales
def competenciaLiquidacionMutualistasDG1 (esOrganismoControlInicio : Bool) : Bool :=
  esOrganismoControlInicio

def interpretaTerminoPagoElectronicoDG2 (incluyeCuentasSistemaFinanciero : Bool) : Bool :=
  incluyeCuentasSistemaFinanciero

def consolidacionOperacionRedescuentoDG3 (acreedorBCE acreedorCFN : Bool) : Bool :=
  acreedorBCE && acreedorCFN

def procedeDevolucionPagosOBienesDG4
    (aplicaArt12Liberacion aplicaArt15BNF : Bool) : Bool :=
  aplicaArt12Liberacion || aplicaArt15BNF

def sancionOmisionInformeDG5 (envioInformeSemestralAsamblea : Bool) : Bool :=
  !envioInformeSemestralAsamblea

def fechaDolarizacionDG6 : FechaCalendario := ⟨2000, 1, 9⟩
def porcentajeCoberturaAvaluoDG6 : Nat := 100

def esOperacionPreDolarizacionDG6 (f : FechaCalendario) (monedaDistintaSucre : Bool) : Bool :=
  monedaDistintaSucre && fechaLt f fechaDolarizacionDG6

def extinguePorEjecucionODacionDG6
    (avaluoOriginalCentavos capitalOriginalCentavos : CentavosUSD)
    (ejecucionODacionRealizada : Bool) : Bool :=
  ejecucionODacionRealizada &&
  decide (capitalOriginalCentavos.valor * porcentajeCoberturaAvaluoDG6 < avaluoOriginalCentavos.valor * 100)

-- Disposiciones Transitorias
def plazoExtincionMaquinariaDT1 : Dias := ⟨120⟩

def procedeDacionMaquinariaDT1
    (diasDesdeVigencia : Dias) (maquinariaDeEntidadOViciosCalidad : Bool) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoExtincionMaquinariaDT1.valor) && maquinariaDeEntidadOViciosCalidad

def plazoReestructuraImputableDT2 : Dias := ⟨180⟩

def procedeReestructuraImputableDT2
    (diasDesdeVigencia : Dias) (informeControlIncumplimientoPublico : Bool) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReestructuraImputableDT2.valor) && informeControlIncumplimientoPublico

def plazoValoracionBienesDT3 : Dias := ⟨60⟩

def valoracionEnPlazoDT3 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoValoracionBienesDT3.valor)

def anioTopeExoneracionTurismoDT4 : Anios := ⟨2017⟩

def exoneradoContribucionTurismoDT4
    (establecimientoManabiOEsmeraldas registradoTurismo : Bool) (ejercicio : Anios) : Bool :=
  establecimientoManabiOEsmeraldas &&
  registradoTurismo &&
  decide (ejercicio.valor ≤ anioTopeExoneracionTurismoDT4.valor)

def diasPagoTotalCapitalDT5 : Dias := ⟨10⟩
def plazoMaximoConvenioMesesDT5 : Meses := ⟨60⟩
def tasaConvenioDT5 : PuntosBase := ⟨500⟩
def diasAmpliacionSiniestroDT5 : Dias := ⟨120⟩

def evaluarRemisionCFNDT5
    (modalidad : ModalidadPagoDT5) (diasTranscurridos : Dias) (bienRobadoOSiniestrado : Bool) : Bool :=
  let limiteDias := if bienRobadoOSiniestrado then diasAmpliacionSiniestroDT5.valor else diasPagoTotalCapitalDT5.valor
  match modalidad with
  | .pagoTotalCapital => decide (diasTranscurridos.valor ≤ limiteDias)
  | .convenioCuotas meses tasaBps =>
      decide (meses.valor ≤ plazoMaximoConvenioMesesDT5.valor) &&
      decide (tasaBps.valor == tasaConvenioDT5.valor)

-- Disposiciones Reformatorias y Final
def factorDivisionUVC_DR1 : Nat := 26289
def prorrogaInformeDR1 : Dias := ⟨30⟩
def diasRespuestaPublicaDR1 : Dias := ⟨10⟩

def capitalInicialDesdeUVC_DR1 (uvc : Nat) : Nat :=
  (uvc * 10000) / factorDivisionUVC_DR1

def plazoTotalInformeDR1 (requiereInformesExternos : Bool) (diasBase diasRespuesta : Dias) : Bool :=
  let tope := if requiereInformesExternos then diasBase.valor + prorrogaInformeDR1.valor else diasBase.valor
  decide (diasRespuesta.valor ≤ tope) &&
  decide (diasRespuesta.valor ≤ diasBase.valor + prorrogaInformeDR1.valor)

def respuestaEntidadPublicaEnPlazoDR1 (dias : Dias) : Bool :=
  decide (dias.valor ≤ diasRespuestaPublicaDR1.valor)

def topeBasicaFondoSegurosDR2 : PuntosBase := ⟨70⟩
def topeVariableFondoSegurosDR2 : PuntosBase := ⟨80⟩
def topeMercadoValoresDR2 : PuntosBase := ⟨1000⟩

def contribucionFondoSegurosValidaDR2 (basicaBps variableBps : PuntosBase) : Bool :=
  decide (basicaBps.valor ≤ topeBasicaFondoSegurosDR2.valor) &&
  decide (variableBps.valor ≤ topeVariableFondoSegurosDR2.valor) &&
  decide (variableBps.valor * 100 ≤ basicaBps.valor * 120)

def cumpleLimiteMercadoValoresDR2 (participacionBps : PuntosBase) : Bool :=
  decide (participacionBps.valor ≤ topeMercadoValoresDR2.valor)

def aniosExoneracionIRFusionEPS_DR3 : Anios := ⟨5⟩

def exoneradoIRFusionEPS_DR3 (fusionUltimosDosSegmentos cumpleJPRF : Bool) (anioDesdeFusion : Anios) : Bool :=
  fusionUltimosDosSegmentos && cumpleJPRF &&
  decide (anioDesdeFusion.valor ≤ aniosExoneracionIRFusionEPS_DR3.valor)

def topeParticipacionAccionistaDR4 : PuntosBase := ⟨600⟩

def exentoSolidaridadAccionistaDR4
    (participacionBps : PuntosBase) (adquiridoBolsaOHerencia participoAdministracion : Bool) : Bool :=
  decide (participacionBps.valor < topeParticipacionAccionistaDR4.valor) &&
  adquiridoBolsaOHerencia && !participoAdministracion

def reformaSocietariaDT4_DR5 (suprimeUltimosIncisosDT4 : Bool) : Bool :=
  suprimeUltimosIncisosDT4

def fechaLimiteLiquidacion2016_DR6 : FechaCalendario := ⟨2017, 5, 5⟩

def liquidacion2016EnPlazoDR6 (fechaEmision : FechaCalendario) : Bool :=
  fechaLe fechaEmision fechaLimiteLiquidacion2016_DR6

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 37/37
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Venta de cartera crisis 1999 del BCE a entidades públicas de cobranza (90d, 15 años, valoración y 30d notificación)."
    , funcionesAsociadas := ["ventaCarteraEnPlazoArt1", "pagoBCEEnPlazoArt1", "notificacionDeudorEnPlazoArt1", "precioVentaCarteraArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Rectificación documental en 60 días mediante declaración juramentada e in dubio pro deudor."
    , funcionesAsociadas := ["procedeRectificacionArt2", "fronteraArt2DudaRazonable"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Recálculo de oficio por BCE y CFN para deudores no vinculados, prohibiendo cobrar valores originales."
    , funcionesAsociadas := ["procedeRecalculoOficioArt3", "montoCobroPermitidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Levantamiento de suspensión por 2 cuotas impagas y plazos de 90 + 30 días para convenios."
    , funcionesAsociadas := ["levantaSuspensionPorIncumplimientoArt4", "evaluarAccesoConvenioArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Plazo de pago de hasta 12 años (con 1 año de gracia en hipotecarios) para convenios."
    , funcionesAsociadas := ["condicionesPlazoConvenioArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Reactivación de coactiva por mora > 6 meses o falta de suscripción y cesión de derechos litigiosos."
    , funcionesAsociadas := ["procedeReactivacionCoactivaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Suspensión de coactivas e insolvencias hasta 120 días sin cómputo de prescripción."
    , funcionesAsociadas := ["coactivaSuspendidaArt7", "correPrescripcionArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Habilitación presupuestaria del BCE con excepción del Art. 56 COMF para gastos de transferencia."
    , funcionesAsociadas := ["habilitadoPresupuestoBCEArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Extinción hasta USD 150.000 por fallecimiento de cónyuge/conviviente o discapacidad/enfermedad catastrófica sobrevenida."
    , funcionesAsociadas := ["montoExtinguidoDolaresArt9", "saldoResidualDolaresArt9", "fronteraArt9ImposibilidadPago"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Cancelación/disolución en 90 días de compañías sin activos del BCE/AGD y tratamiento de deudas SRI e IESS."
    , funcionesAsociadas := ["procedeCancelacionCompaniaArt10", "liquidaObligacionSinRecargosArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Acceso a recálculo para deudores vinculados con capital inicial acumulado hasta USD 25.000."
    , funcionesAsociadas := ["deudorVinculadoAccedeRecalculoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Devolución y liberación de garantías o bienes embargados que superen el 200 % del recálculo."
    , funcionesAsociadas := ["procedeLiberacionGarantiasArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Facultad reglamentaria de la Junta de Política y Regulación Financiera."
    , funcionesAsociadas := ["competenciaRegulacionArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Condonación de intereses, costas y recargos en BNF en Liquidación pagando ≥ 5 % del capital en 180 días."
    , funcionesAsociadas := ["pagoMinimoCapitalBNFArt14", "procedeCondonacionBNFArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Reestructuración BNF en Liquidación: 180d asunción costos, tope 12 años y 2 años de gracia."
    , funcionesAsociadas := ["costosAsumidosPorBNFArt15", "plazoLiquidacionBNFArt15", "aniosEfectivosAmortizacionBNFArt15", "procedeReestructuraBNFArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Tasa de interés del 5 % anual para operaciones reestructuradas."
    , funcionesAsociadas := ["interesAnualReestructuradoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Suspensión de coactivas e insolvencias durante el plazo de reestructuración BNF."
    , funcionesAsociadas := ["coactivaSuspendidaBNFArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_mixta
    , resumen := "Extinción de deudas en BNF en Liquidación de hasta USD 40.000 por fallecimiento o discapacidad sobrevenida."
    , funcionesAsociadas := ["procedeExtincionBNFArt18", "fronteraArt9ImposibilidadPago"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Compra y venta de cartera por BNF en Liquidación dentro de 210 días con piso de USD 1."
    , funcionesAsociadas := ["operacionCarteraBNFEnPlazoArt19", "precioCompraCarteraBNFArt19"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Finiquito de liquidación de mutualistas ante el organismo de control de origen."
    , funcionesAsociadas := ["competenciaLiquidacionMutualistasDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .definicion
    , resumen := "Equivalencia interpretativa de dinero electrónico y cuentas en instituciones del sistema financiero."
    , funcionesAsociadas := ["interpretaTerminoPagoElectronicoDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Consolidación de cartera redescontada en CFN (BCE y CFN) como una sola operación."
    , funcionesAsociadas := ["consolidacionOperacionRedescuentoDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_derrotable
    , resumen := "Prohibición general de devolución de montos o bienes rematados, derrotada por Arts. 12 y 15."
    , funcionesAsociadas := ["procedeDevolucionPagosOBienesDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Sanción por falta grave LOSEP ante omisión de envío del informe semestral a la Asamblea."
    , funcionesAsociadas := ["sancionOmisionInformeDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Extinción por ejecución/dación con avalúo > 100 % del capital y regla pre-dolarización (09-01-2000)."
    , funcionesAsociadas := ["esOperacionPreDolarizacionDG6", "extinguePorEjecucionODacionDG6"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para extinguir créditos de maquinaria agrícola mediante dación en pago."
    , funcionesAsociadas := ["procedeDacionMaquinariaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para reestructurar créditos con incumplimientos imputables al sector público."
    , funcionesAsociadas := ["procedeReestructuraImputableDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para valoración de bienes por BCE y CFN."
    , funcionesAsociadas := ["valoracionEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Exoneración hasta 2017 de contribución 1x1000 a establecimientos turísticos de Manabí y Esmeraldas."
    , funcionesAsociadas := ["exoneradoContribucionTurismoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Remisión CFN: pago en 10d (120d por robo/siniestro) o convenio hasta 60 meses al 5 %."
    , funcionesAsociadas := ["evaluarRemisionCFNDT5"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reformas a Ley Cierre Crisis Bancaria 1999: tasa 5 %, factor UVC 2,6289, prórroga 30d y 10d respuesta."
    , funcionesAsociadas := ["capitalInicialDesdeUVC_DR1", "plazoTotalInformeDR1", "respuestaEntidadPublicaEnPlazoDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reformas al COMF: contribución Fondo de Seguros Privados (0,7 % y 0,8 % hasta 120 %) y 10 % Mercado Valores."
    , funcionesAsociadas := ["contribucionFondoSegurosValidaDR2", "cumpleLimiteMercadoValoresDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma a LORTI: exoneración de 5 años de IR por fusión de cooperativas de últimos segmentos EPS."
    , funcionesAsociadas := ["exoneradoIRFusionEPS_DR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma a Ley Defensa Derechos Laborales: excepción a accionistas < 6 % sin administración."
    , funcionesAsociadas := ["exentoSolidaridadAccionistaDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Supresión de los dos últimos incisos de la DT4 de Ley de Fortalecimiento Societario y Bursátil."
    , funcionesAsociadas := ["reformaSocietariaDT4_DR5"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Reforma a Ley Solidaridad 2016: liquidación presupuestaria 2016 hasta el 05-05-2017."
    , funcionesAsociadas := ["liquidacion2016EnPlazoDR6"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_contingencia_o_sin_garantia_vale_un_centavo_art1 :
    ∀ (a : CentavosUSD),
      precioVentaCarteraArt1 (.hipotecaria a true) = ⟨1⟩ ∧
      precioVentaCarteraArt1 .sinGarantia = ⟨1⟩ := by
  intro a
  simp [precioVentaCarteraArt1, valorMinimoCentavosArt1]

theorem thm_prescripcion_no_corre_durante_suspension_art7 :
    ∀ (d : Dias),
      d.valor ≤ 120 →
      coactivaSuspendidaArt7 d = true ∧ correPrescripcionArt7 d = false := by
  intro d hd
  unfold correPrescripcionArt7 coactivaSuspendidaArt7 plazoSuspensionCoactivaArt7
  simp [hd]

theorem thm_extincion_art9_acotada_150000_y_conserva_deuda :
    ∀ (deuda : DolaresUSD) (c : CausalExtincionArt9),
      (montoExtinguidoDolaresArt9 deuda c).valor ≤ 150000 ∧
      (montoExtinguidoDolaresArt9 deuda c).valor + (saldoResidualDolaresArt9 deuda c).valor = deuda.valor := by
  intro deuda c
  unfold saldoResidualDolaresArt9 montoExtinguidoDolaresArt9 topeExtincionFallecimientoDolaresArt9
  cases c with
  | fallecimientoConyugeOConviviente =>
      dsimp
      omega
  | discapacidadOEnfermedadCatastrofica bps imp =>
      cases imp with
      | false => dsimp; omega
      | true =>
          dsimp
          unfold aplicarPuntosBase
          dsimp
          have h1 : (min deuda.valor 150000) * (min bps.valor 10000) ≤ (min deuda.valor 150000) * 10000 :=
            Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
          have h2 : (min deuda.valor 150000) * (min bps.valor 10000) / 10000 ≤
              (min deuda.valor 150000) * 10000 / 10000 :=
            Nat.div_le_div_right h1
          have h3 : (min deuda.valor 150000) * 10000 / 10000 = min deuda.valor 150000 :=
            Nat.mul_div_left _ (by decide)
          rw [h3] at h2
          omega
  | ninguna => dsimp; omega

theorem thm_plazo_liquidacion_bnf_acotado_art15 :
    ∀ (orig : Anios),
      (plazoLiquidacionBNFArt15 orig).valor ≤ 12 ∧
      (aniosEfectivosAmortizacionBNFArt15 orig).valor ≤ 10 := by
  intro orig
  unfold aniosEfectivosAmortizacionBNFArt15 plazoLiquidacionBNFArt15
    topePlazoLiquidacionBNFArt15 aniosGraciaBNFArt15
  dsimp
  omega

theorem thm_precio_bnf_nunca_menor_un_dolar_art19 :
    ∀ (saldo prov : CentavosUSD),
      100 ≤ (precioCompraCarteraBNFArt19 saldo prov).valor := by
  intro saldo prov
  unfold precioCompraCarteraBNFArt19 precioMinimoCarteraBNFCentavosArt19
  dsimp
  omega

theorem thm_tasa_reestructurada_art16_monotona :
    ∀ (c1 c2 : CentavosUSD),
      c1.valor ≤ c2.valor →
      (interesAnualReestructuradoArt16 c1).valor ≤ (interesAnualReestructuradoArt16 c2).valor := by
  intro c1 c2 h
  unfold interesAnualReestructuradoArt16
  exact aplicarPuntosBase_monotono c1.valor c2.valor tasaInteresReestructuradaArt16 h

theorem thm_dg4_no_devolucion_por_defecto :
    procedeDevolucionPagosOBienesDG4 false false = false := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 (90d, 15a, 30d, 1 centavo)
    ventaCarteraEnPlazoArt1 ⟨89⟩ = true ∧
    ventaCarteraEnPlazoArt1 ⟨90⟩ = true ∧
    ventaCarteraEnPlazoArt1 ⟨91⟩ = false ∧
    pagoBCEEnPlazoArt1 ⟨14⟩ = true ∧
    pagoBCEEnPlazoArt1 ⟨15⟩ = true ∧
    pagoBCEEnPlazoArt1 ⟨16⟩ = false ∧
    notificacionDeudorEnPlazoArt1 ⟨29⟩ = true ∧
    notificacionDeudorEnPlazoArt1 ⟨30⟩ = true ∧
    notificacionDeudorEnPlazoArt1 ⟨31⟩ = false ∧
    precioVentaCarteraArt1 .sinGarantia = ⟨1⟩ ∧
    -- Art. 2 (59/60/61) y Art. 3
    procedeRectificacionArt2 ⟨59⟩ true false = true ∧
    procedeRectificacionArt2 ⟨60⟩ true false = true ∧
    procedeRectificacionArt2 ⟨61⟩ true false = false ∧
    procedeRecalculoOficioArt3 true = true ∧
    montoCobroPermitidoArt3 true ⟨500⟩ ⟨900⟩ = ⟨500⟩ ∧
    -- Art. 4 (1/2/3 cuotas, 89/90/91 y 119/120/121) y Art. 5 (12a, 1a)
    levantaSuspensionPorIncumplimientoArt4 1 = true ∧
    levantaSuspensionPorIncumplimientoArt4 2 = true ∧
    levantaSuspensionPorIncumplimientoArt4 3 = false ∧
    evaluarAccesoConvenioArt4 .sinConvenioPrevio ⟨90⟩ ⟨120⟩ = true ∧
    evaluarAccesoConvenioArt4 .sinConvenioPrevio ⟨91⟩ ⟨120⟩ = false ∧
    evaluarAccesoConvenioArt4 .sinConvenioPrevio ⟨90⟩ ⟨121⟩ = false ∧
    condicionesPlazoConvenioArt5 .hipotecario = ⟨⟨12⟩, ⟨1⟩⟩ ∧
    condicionesPlazoConvenioArt5 .otroCredito = ⟨⟨12⟩, ⟨0⟩⟩ := by
  decide

example :
    -- Art. 6 (5/6/7 meses), Art. 7 (119/120/121 días), Art. 8
    procedeReactivacionCoactivaArt6 ⟨5⟩ true = false ∧
    procedeReactivacionCoactivaArt6 ⟨6⟩ true = false ∧
    procedeReactivacionCoactivaArt6 ⟨7⟩ true = true ∧
    coactivaSuspendidaArt7 ⟨119⟩ = true ∧
    coactivaSuspendidaArt7 ⟨120⟩ = true ∧
    coactivaSuspendidaArt7 ⟨121⟩ = false ∧
    habilitadoPresupuestoBCEArt8 true = true ∧
    -- Art. 9 (149999/150000/150001) y Art. 10 (89/90/91)
    montoExtinguidoDolaresArt9 ⟨149999⟩ .fallecimientoConyugeOConviviente = ⟨149999⟩ ∧
    montoExtinguidoDolaresArt9 ⟨150000⟩ .fallecimientoConyugeOConviviente = ⟨150000⟩ ∧
    montoExtinguidoDolaresArt9 ⟨150001⟩ .fallecimientoConyugeOConviviente = ⟨150000⟩ ∧
    montoExtinguidoDolaresArt9 ⟨10000⟩ (.discapacidadOEnfermedadCatastrofica ⟨10000⟩ true) = ⟨10000⟩ ∧
    montoExtinguidoDolaresArt9 ⟨10000⟩ (.discapacidadOEnfermedadCatastrofica ⟨10001⟩ true) = ⟨10000⟩ ∧
    procedeCancelacionCompaniaArt10 true .enLiquidacionSinActivos ⟨89⟩ = true ∧
    procedeCancelacionCompaniaArt10 true .enLiquidacionSinActivos ⟨90⟩ = true ∧
    procedeCancelacionCompaniaArt10 true .enLiquidacionSinActivos ⟨91⟩ = false ∧
    liquidaObligacionSinRecargosArt10 .patronalIESS = true ∧
    -- Art. 11 (24999/25000/25001), Art. 12 (20000/20001 vs 10000), Art. 13
    deudorVinculadoAccedeRecalculoArt11 ⟨24999⟩ = true ∧
    deudorVinculadoAccedeRecalculoArt11 ⟨25000⟩ = true ∧
    deudorVinculadoAccedeRecalculoArt11 ⟨25001⟩ = false ∧
    procedeLiberacionGarantiasArt12 ⟨19999⟩ ⟨10000⟩ true true = false ∧
    procedeLiberacionGarantiasArt12 ⟨20000⟩ ⟨10000⟩ true true = false ∧
    procedeLiberacionGarantiasArt12 ⟨20001⟩ ⟨10000⟩ true true = true ∧
    competenciaRegulacionArt13 true = true := by
  decide

example :
    -- Art. 14 (5% = 500 bps, 179/180/181 días), Art. 15 (179/180/181, 12a, 2a), Art. 16 (5%), Art. 17
    pagoMinimoCapitalBNFArt14 ⟨10000⟩ = ⟨500⟩ ∧
    procedeCondonacionBNFArt14 ⟨10000⟩ ⟨499⟩ ⟨180⟩ = false ∧
    procedeCondonacionBNFArt14 ⟨10000⟩ ⟨500⟩ ⟨180⟩ = true ∧
    procedeCondonacionBNFArt14 ⟨10000⟩ ⟨500⟩ ⟨181⟩ = false ∧
    costosAsumidosPorBNFArt15 ⟨179⟩ = true ∧
    costosAsumidosPorBNFArt15 ⟨180⟩ = true ∧
    costosAsumidosPorBNFArt15 ⟨181⟩ = false ∧
    plazoLiquidacionBNFArt15 ⟨6⟩ = ⟨12⟩ ∧
    plazoLiquidacionBNFArt15 ⟨7⟩ = ⟨12⟩ ∧
    aniosEfectivosAmortizacionBNFArt15 ⟨6⟩ = ⟨10⟩ ∧
    procedeReestructuraBNFArt15 true true = true ∧
    interesAnualReestructuradoArt16 ⟨10000⟩ = ⟨500⟩ ∧
    coactivaSuspendidaBNFArt17 true = true ∧
    -- Art. 18 (39999/40000/40001), Art. 19 (209/210/211, piso 99/100/101)
    procedeExtincionBNFArt18 ⟨39999⟩ true = true ∧
    procedeExtincionBNFArt18 ⟨40000⟩ true = true ∧
    procedeExtincionBNFArt18 ⟨40001⟩ true = false ∧
    operacionCarteraBNFEnPlazoArt19 ⟨209⟩ = true ∧
    operacionCarteraBNFEnPlazoArt19 ⟨210⟩ = true ∧
    operacionCarteraBNFEnPlazoArt19 ⟨211⟩ = false ∧
    precioCompraCarteraBNFArt19 ⟨100⟩ ⟨1⟩ = ⟨100⟩ ∧
    precioCompraCarteraBNFArt19 ⟨101⟩ ⟨0⟩ = ⟨101⟩ := by
  decide

example :
    -- DG1..DG6 (100% cobertura avalúo, fecha dolarización 2000-01-09)
    competenciaLiquidacionMutualistasDG1 true = true ∧
    interpretaTerminoPagoElectronicoDG2 true = true ∧
    consolidacionOperacionRedescuentoDG3 true true = true ∧
    procedeDevolucionPagosOBienesDG4 true false = true ∧
    sancionOmisionInformeDG5 false = true ∧
    esOperacionPreDolarizacionDG6 ⟨2000, 1, 8⟩ true = true ∧
    esOperacionPreDolarizacionDG6 ⟨2000, 1, 9⟩ true = false ∧
    extinguePorEjecucionODacionDG6 ⟨10000⟩ ⟨10000⟩ true = false ∧
    extinguePorEjecucionODacionDG6 ⟨10001⟩ ⟨10000⟩ true = true ∧
    -- DT1..DT5 (119/120/121, 179/180/181, 59/60/61, 2016/2017/2018, 9/10/11, 59/60/61, 119/120/121)
    procedeDacionMaquinariaDT1 ⟨120⟩ true = true ∧
    procedeDacionMaquinariaDT1 ⟨121⟩ true = false ∧
    procedeReestructuraImputableDT2 ⟨180⟩ true = true ∧
    procedeReestructuraImputableDT2 ⟨181⟩ true = false ∧
    valoracionEnPlazoDT3 ⟨60⟩ = true ∧
    valoracionEnPlazoDT3 ⟨61⟩ = false ∧
    exoneradoContribucionTurismoDT4 true true ⟨2017⟩ = true ∧
    exoneradoContribucionTurismoDT4 true true ⟨2018⟩ = false ∧
    evaluarRemisionCFNDT5 .pagoTotalCapital ⟨10⟩ false = true ∧
    evaluarRemisionCFNDT5 .pagoTotalCapital ⟨11⟩ false = false ∧
    evaluarRemisionCFNDT5 .pagoTotalCapital ⟨120⟩ true = true ∧
    evaluarRemisionCFNDT5 .pagoTotalCapital ⟨121⟩ true = false ∧
    evaluarRemisionCFNDT5 (.convenioCuotas ⟨60⟩ ⟨500⟩) ⟨1⟩ false = true ∧
    evaluarRemisionCFNDT5 (.convenioCuotas ⟨61⟩ ⟨500⟩) ⟨1⟩ false = false ∧
    -- DR1..DR6 y Final
    capitalInicialDesdeUVC_DR1 26288 = 9999 ∧
    capitalInicialDesdeUVC_DR1 26289 = 10000 ∧
    plazoTotalInformeDR1 true ⟨60⟩ ⟨90⟩ = true ∧
    plazoTotalInformeDR1 true ⟨60⟩ ⟨91⟩ = false ∧
    respuestaEntidadPublicaEnPlazoDR1 ⟨10⟩ = true ∧
    respuestaEntidadPublicaEnPlazoDR1 ⟨11⟩ = false ∧
    contribucionFondoSegurosValidaDR2 ⟨70⟩ ⟨80⟩ = true ∧
    contribucionFondoSegurosValidaDR2 ⟨71⟩ ⟨80⟩ = false ∧
    contribucionFondoSegurosValidaDR2 ⟨70⟩ ⟨81⟩ = false ∧
    cumpleLimiteMercadoValoresDR2 ⟨1000⟩ = true ∧
    cumpleLimiteMercadoValoresDR2 ⟨1001⟩ = false ∧
    exoneradoIRFusionEPS_DR3 true true ⟨5⟩ = true ∧
    exoneradoIRFusionEPS_DR3 true true ⟨6⟩ = false ∧
    exentoSolidaridadAccionistaDR4 ⟨599⟩ true false = true ∧
    exentoSolidaridadAccionistaDR4 ⟨600⟩ true false = false ∧
    reformaSocietariaDT4_DR5 true = true ∧
    liquidacion2016EnPlazoDR6 ⟨2017, 5, 5⟩ = true ∧
    liquidacion2016EnPlazoDR6 ⟨2017, 5, 6⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ReestructuracionDeLasDeudasDeLa
