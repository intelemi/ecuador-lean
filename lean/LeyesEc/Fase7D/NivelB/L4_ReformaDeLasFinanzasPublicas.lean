import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ReformaDeLasFinanzasPublicas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley para la Reforma de las Finanzas Públicas**
(Ley 99-24, R.O. 181, Suplemento, 30-04-1999; última reforma R.O. 308-S, 03-04-2008; `85/85` unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Las 10 unidades derogadas (`art-51`, `art-53`, `art-58-a`, `disposicion-general-primera`,
    `disposicion-general-segunda`, `disposicion-general-sexta`, `disposicion-transitoria-octava`,
    `disposicion-transitoria-novena`, `disposicion-final-primera`, `disposicion-final-tercera`)
    y las 4 unidades declaradas inconstitucionales (`art-27`, `art-51-a`, `art-54`, `art-56`)
    se clasifican como `.no_operativa` con `funcionesAsociadas := []`.
  - Se formalizan en aritmética entera exacta todas las tasas, topes, plazos, multas UVCs,
    reglas del impuesto a los vehículos, impuesto al patrimonio, ICC, devoluciones de IVA,
    clausura e incautación provisional del SRI, y vigencia diferenciada (`1999-04-30` vs `1999-05-01`).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ReformaDeLasFinanzasPublicas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (85/85 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-la-reforma-de-las-finanzas-publicas"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 85
  , fechaVigenciaDesde := 19990430
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-51-a", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-58-a"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decimo-primera"
  , "disposicion-transitoria-decimo-segunda", "disposicion-transitoria-decimo-tercera"
  , "disposicion-final-primera", "disposicion-final-segunda", "disposicion-final-tercera"
  , "disposicion-final-cuarta", "disposicion-final-quinta"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive AcreedorMoraArt2 where
  | administracionTributaria
  | institucionEstatalNoFinanciera
  | institucionFinancieraEstatal
  | iessMoraPatronal
  deriving DecidableEq, Repr, BEq

inductive MedioPagoTributarioArt3 where
  | monedaNacionalCursoLegal
  | cheque
  | debitoBancarioAutorizado
  | otroNoAutorizado
  deriving DecidableEq, Repr, BEq

inductive CasoPrecioTransferenciaArt4 where
  | ventaBajoCostoSinJustificacion
  | ventaExteriorBajoMercadoSinJustificacion
  | importacionSobrePrecioInternacional
  | operacionNormalOJustificada
  deriving DecidableEq, Repr, BEq

inductive OrganoCompetenciaPenalArt16 where
  | juezFiscalSumario
  | tribunalDistritalFiscalPlenaria
  | conjuecesPorPrevencionSala
  | corteSupremaPenalCasacion
  deriving DecidableEq, Repr, BEq

inductive TipoBeneficiarioExentoArt20 where
  | dividendosSociedadNacional
  | institucionEstadoServicioPublico
  | empresaPublicaCompetitiva
  | personaConDiscapacidad
  | adultoMayor65Anios
  | otroContribuyente
  deriving DecidableEq, Repr, BEq

inductive SectorSociedadArt29 where
  | sociedadGeneral
  | sistemaFinancieroNacional
  | empresaHidrocarburos
  deriving DecidableEq, Repr, BEq

inductive SolicitanteDevolucionIVAArt37 where
  | exportadorBienesFabricados
  | actividadPetroleraCrudo
  | entidadPublicaOSectorSocialLista69B
  | personaConDiscapacidad
  deriving DecidableEq, Repr, BEq

inductive TipoVehiculoArt39 where
  | terrestreParticular
  | cargaPrivadaMas5Ton
  | embarcacionONaveRecreo
  | avionetaFumigacion
  deriving DecidableEq, Repr, BEq

inductive EntidadTransferenciaArt48 where
  | procuraduriaGeneralEstado
  | contraloriaGeneralEstado
  | superintendenciaCompanias
  | superintendenciaBancos
  | conatel
  | conartel
  | otraEntidad
  deriving DecidableEq, Repr, BEq

inductive TipoBienIncautadoDG7 where
  | noPerecedero
  | perecedero
  deriving DecidableEq, Repr, BEq

inductive RubroVigenciaDF5 where
  | normaGeneralFinanzas
  | impuestoValorAgregado
  | impuestoRenta
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Frontera explícita de abstención
-- ============================================================================

def fronteraDG3TiempoNecesario : FormalisationBoundary :=
  { unidadId := "disposicion-general-tercera"
  , conceptoIndeterminado :=
      "Tiempo necesario para fomentar zonas con menor desarrollo relativo mediante tratamientos tributarios especiales"
  , motivoAbstencion :=
      "La determinación de la duración y alcance de exoneraciones por Decreto Ejecutivo depende de la política económica para zonas fronterizas y Galápagos."
  , autoridadInterprete :=
      "Presidente de la República mediante Decreto Ejecutivo"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Capítulo I: Reformas al Código Tributario (Art. 1 a Art. 17)
def normaDerogadaCodigoTributarioArt1 (esArt133Num1OSec2aOArt386Num4 : Bool) : Bool :=
  esArt133Num1OSec2aOArt386Num4

def diasTasaReferencialArt2 : Dias := ⟨90⟩
def numeradorFactorInteresArt2 : Nat := 11
def denominadorFactorInteresArt2 : Nat := 10

def aplicaInteresMoraEstatalArt2 (a : AcreedorMoraArt2) : Bool :=
  match a with
  | .administracionTributaria => true
  | .institucionEstatalNoFinanciera => true
  | .iessMoraPatronal => true
  | .institucionFinancieraEstatal => false

def tasaInteresAnualMoraBpsArt2 (tasaActiva90DiasBps : PuntosBase) (diasRef : Dias) : PuntosBase :=
  if diasRef.valor == diasTasaReferencialArt2.valor then
    ⟨(tasaActiva90DiasBps.valor * numeradorFactorInteresArt2) / denominadorFactorInteresArt2⟩
  else ⟨0⟩

def medioPagoTributarioValidoArt3 (m : MedioPagoTributarioArt3) : Bool :=
  match m with
  | .monedaNacionalCursoLegal => true
  | .cheque => true
  | .debitoBancarioAutorizado => true
  | .otroNoAutorizado => false

def procedeRegulacionPreciosTransferenciaArt4
    (esVentaAlDetal : Bool) (caso : CasoPrecioTransferenciaArt4) : Bool :=
  if esVentaAlDetal then false
  else match caso with
  | .operacionNormalOJustificada => false
  | _ => true

def terminoBaseEntregaInfoArt5 : Dias := ⟨20⟩
def prorrogaMaximaInfoArt5 : Dias := ⟨5⟩
def multaBaseInfoUVCsArt5 : Nat := 20

def evaluarEntregaInfoTercerosArt5
    (diasTranscurridos : Dias) (prorrogaConcedida : Bool) : Bool :=
  let limite :=
    if prorrogaConcedida then terminoBaseEntregaInfoArt5.valor + prorrogaMaximaInfoArt5.valor
    else terminoBaseEntregaInfoArt5.valor
  decide (diasTranscurridos.valor ≤ limite)

def multaOmisionInfoUVCsArt5 (requerimientosIncumplidos : Nat) : Nat :=
  if requerimientosIncumplidos == 0 then 0
  else multaBaseInfoUVCsArt5 * requerimientosIncumplidos

def multaMinFuncionarioUVCsArt6 : Nat := 10
def multaMaxFuncionarioUVCsArt6 : Nat := 70

def sancionFuncionarioTributarioEnRangoArt6
    (multaUVCs : Nat) (esReincidente : Bool) (destituido : Bool) : Bool :=
  decide (multaMinFuncionarioUVCsArt6 ≤ multaUVCs && multaUVCs ≤ multaMaxFuncionarioUVCsArt6) &&
  (!esReincidente || destituido)

def notificacionTributariaValidaArt7
    (porCorreoOMensajeriaODigitalConfirmado comparecioPorEscrito : Bool) : Bool :=
  porCorreoOMensajeriaODigitalConfirmado || comparecioPorEscrito

def notificacionMensajeriaDomicilioValidaArt8
    (acuseRecibo negativaOCerradoFijadaEnPuerta : Bool) : Bool :=
  acuseRecibo || negativaOCerradoFijadaEnPuerta

def horasDiaNotificacionArt9 : Horas := ⟨24⟩

def diaEfectoNotificacionArt9 (horaRecepcion : Horas) (esDiaInhabil : Bool) : Bool :=
  decide (horaRecepcion.valor ≤ horasDiaNotificacionArt9.valor) && !esDiaInhabil

def computaPlazoDesdeNotificacionArt10 (notificadoFormalmente : Bool) : Bool :=
  notificadoFormalmente

def terminoMaxReembolsoPagoIndebidoArt11 : Dias := ⟨60⟩

def reembolsoPagoIndebidoEnPlazoArt11 (diasDesdeEjecutoria : Dias) : Bool :=
  decide (diasDesdeEjecutoria.valor ≤ terminoMaxReembolsoPagoIndebidoArt11.valor)

def esContravencionFormalArt12
    (sinInscripcionOSinComprobantesOSinLibrosOSinDeclaracionOObstruyeControl : Bool) : Bool :=
  sinInscripcionOSinComprobantesOSinLibrosOSinDeclaracionOObstruyeControl

def diasGraciaRetencionArt13 : Dias := ⟨10⟩

def configuraDefraudacionRetencionArt13
    (esAgenteRetencionOPercepcion diasTrasVencimiento : Dias) (esAgente : Bool) : Bool :=
  let _ := esAgenteRetencionOPercepcion
  esAgente && decide (diasTrasVencimiento.valor > diasGraciaRetencionArt13.valor)

def multaMinDefraudacionUVCsArt14 : Nat := 20
def multaMaxDefraudacionUVCsArt14 : Nat := 200
def prisionMinMesesLitAArt14 : Meses := ⟨6⟩
def prisionMaxMesesLitAArt14 : Meses := ⟨36⟩
def prisionMinAniosLitBArt14 : Anios := ⟨2⟩
def prisionMaxAniosLitBArt14 : Anios := ⟨5⟩

def multaDefraudacionEnRangoArt14 (multaUVCs : Nat) : Bool :=
  decide (multaMinDefraudacionUVCsArt14 ≤ multaUVCs && multaUVCs ≤ multaMaxDefraudacionUVCsArt14)

def penaPrisionDefraudacionValidaArt14
    (esApropiacionAgenteRetencion : Bool) (soloNoPagoSinTipificacion : Bool)
    (mesesPrision : Meses) (aniosPrision : Anios) : Bool :=
  if soloNoPagoSinTipificacion then false
  else if esApropiacionAgenteRetencion then
    decide (prisionMinAniosLitBArt14.valor ≤ aniosPrision.valor &&
            aniosPrision.valor ≤ prisionMaxAniosLitBArt14.valor)
  else
    decide (prisionMinMesesLitAArt14.valor ≤ mesesPrision.valor &&
            mesesPrision.valor ≤ prisionMaxMesesLitAArt14.valor)

def multaMinFaltaReglUVCsArt15 : Nat := 20
def multaMaxFaltaReglUVCsArt15 : Nat := 40

def multaFaltaReglamentariaEnRangoArt15 (multaUVCs : Nat) : Bool :=
  decide (multaMinFaltaReglUVCsArt15 ≤ multaUVCs && multaUVCs ≤ multaMaxFaltaReglUVCsArt15)

def organoCompetenteDelitoTributarioArt16
    (enSumario enCasacion salaPrevinoContencioso : Bool) : OrganoCompetenciaPenalArt16 :=
  if enCasacion then .corteSupremaPenalCasacion
  else if enSumario then .juezFiscalSumario
  else if salaPrevinoContencioso then .conjuecesPorPrevencionSala
  else .tribunalDistritalFiscalPlenaria

def normaProcesalPenalTributariaArt17 (aplicaCPPYSupletoriamenteCT : Bool) : Bool :=
  aplicaCPPYSupletoriamenteCT

-- Capítulo II: Reformas al Impuesto a la Renta (Art. 18 a Art. 32, salvo Art. 27 inconstitucional)
def liquidaIRPorContabilidadArt18 (obligadoContabilidad : Bool) : Bool :=
  obligadoContabilidad

def fechaDerogatoriaExoneracionLey9817Art19 : FechaCalendario :=
  { anio := 1999, mes := 5, dia := 1 }

def exoneracionDerogadaDesdeMayo1999Art19 (fecha : FechaCalendario) : Bool :=
  fechaLe fechaDerogatoriaExoneracionLey9817Art19 fecha

def edadAdultoMayorArt20 : Anios := ⟨65⟩
def factorExencionDiscapacidadArt20 : Nat := 3
def factorExencionAdultoMayorArt20 : Nat := 2

def esIngresoExentoIRArt20 (b : TipoBeneficiarioExentoArt20) (edad : Anios) : Bool :=
  match b with
  | .dividendosSociedadNacional => true
  | .institucionEstadoServicioPublico => true
  | .empresaPublicaCompetitiva => false
  | .personaConDiscapacidad => true
  | .adultoMayor65Anios => decide (edad.valor > edadAdultoMayorArt20.valor)
  | .otroContribuyente => false

def montoExentoPrioritarioIRArt20
    (b : TipoBeneficiarioExentoArt20) (edad : Anios) (fraccionBasicaExenta : DolaresUSD) : DolaresUSD :=
  match b with
  | .personaConDiscapacidad => ⟨fraccionBasicaExenta.valor * factorExencionDiscapacidadArt20⟩
  | .adultoMayor65Anios =>
      if edad.valor > edadAdultoMayorArt20.valor then
        ⟨fraccionBasicaExenta.valor * factorExencionAdultoMayorArt20⟩
      else ⟨0⟩
  | _ => ⟨0⟩

def tributoDeducibleIRArt21
    (soportaActividadGeneradora esInteresOMulta esPropioIROCreditoTributario : Bool) : Bool :=
  soportaActividadGeneradora && !esInteresOMulta && !esPropioIROCreditoTributario

def provisionCreditoDeducibleArt22
    (excedeLimitesArt72LGISF esCreditoVinculado : Bool) : Bool :=
  !excedeLimitesArt72LGISF && !esCreditoVinculado

def topeComisionExportacionBpsArt23 : PuntosBase := ⟨200⟩

def interesExternoDeducibleArt23
    (registradoBCE excedeTasaMaxBCE efectuoRetencionSobreExceso : Bool) : Bool :=
  registradoBCE && (!excedeTasaMaxBCE || efectuoRetencionSobreExceso)

def comisionExportacionExentaRetencionArt23
    (montoExportaciones comisionPagada : CentavosUSD) (esRelacionadaOParaísoFiscal : Bool) : Bool :=
  if esRelacionadaOParaísoFiscal then false
  else decide (comisionPagada.valor ≤ aplicarPuntosBase montoExportaciones.valor topeComisionExportacionBpsArt23)

def cumpleFacturacionVerificadorasArt24 (facturaEmitidaPorSucursalEcuador : Bool) : Bool :=
  facturaEmitidaPorSucursalEcuador

def umbralCapitalContabilidadSucresArt25 : Nat := 600000000
def umbralIngresosContabilidadSucresArt25 : Nat := 1000000000

def obligadoContabilidadArt25
    (esSociedad : Bool) (capitalPropioSucres ingresosBrutosSucres : Nat) : Bool :=
  esSociedad ||
  decide (capitalPropioSucres > umbralCapitalContabilidadSucresArt25) ||
  decide (ingresosBrutosSucres > umbralIngresosContabilidadSucresArt25)

def coeficientePresuntivoAgroBpsArt26 : PuntosBase := ⟨500⟩

def utilidadPresuntivaAgroArt26 (avaluoTierra : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase avaluoTierra.valor coeficientePresuntivoAgroBpsArt26⟩

def impuestoUnicoRendimientosDerogadoArt28 (posteriorA36LRTI : Bool) : Bool :=
  posteriorA36LRTI

def tarifaIRGeneralBpsArt29 : PuntosBase := ⟨1500⟩
def tarifaIRFinancieroEHidrocarburosBpsArt29 : PuntosBase := ⟨2500⟩

def tarifaIRSectorialBpsArt29 (s : SectorSociedadArt29) : PuntosBase :=
  match s with
  | .sociedadGeneral => tarifaIRGeneralBpsArt29
  | .sistemaFinancieroNacional => tarifaIRFinancieroEHidrocarburosBpsArt29
  | .empresaHidrocarburos => tarifaIRFinancieroEHidrocarburosBpsArt29

def impuestoRentaSociedadArt29 (s : SectorSociedadArt29) (baseImponible : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase baseImponible.valor (tarifaIRSectorialBpsArt29 s)⟩

def pagoIRConformeReglamentoArt30 (enFormulariosYPlazosReglamento : Bool) : Bool :=
  enFormulariosYPlazosReglamento

def tarifaRetencionInterbancariaBpsArt31 : PuntosBase := ⟨100⟩

def retencionInterbancariaArt31 (interesesYComisiones : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase interesesYComisiones.valor tarifaRetencionInterbancariaBpsArt31⟩

def comprendeConceptoSociedadArt32
    (esPatrimonioEstatalConBeneficiarioEstatal : Bool) : Bool :=
  !esPatrimonioEstatalConBeneficiarioEstatal

-- Capítulo III: Reformas al IVA (Art. 33 a Art. 37)
def maxPotenciaTractorCeroIVAArt33 : Nat := 200

def transferenciaConTarifaCeroArt33
    (esTractorAgricola : Bool) (potenciaHP : Nat) (enListaArt54 : Bool) : Bool :=
  if esTractorAgricola then decide (potenciaHP ≤ maxPotenciaTractorCeroIVAArt33)
  else enListaArt54

def topeServicioProfesionalCeroIVASucresArt34 : Nat := 10000000

def servicioConTarifaCeroArt34
    (esServicioProfesionalSuperior : Bool) (montoSucres : Nat) (enListaArt55 : Bool) : Bool :=
  if esServicioProfesionalSuperior then decide (montoSucres ≤ topeServicioProfesionalCeroIVASucresArt34)
  else enListaArt55

def facturaDesglosaIVAPetroleoArt35 (desglosaIVADelPrecio : Bool) : Bool :=
  desglosaIVADelPrecio

def tarifaGeneralIVABpsArt36 : PuntosBase := ⟨1000⟩

def ivaCausadoTarifa10Art36 (baseImponible : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase baseImponible.valor tarifaGeneralIVABpsArt36⟩

def creditoTributarioIVAArt36
    (esTarifaDiezPorCiento : Bool) (ivaPagado : CentavosUSD)
    (ventasTarifa10 ventasTotales : Nat) : CentavosUSD :=
  if esTarifaDiezPorCiento then ivaPagado
  else if ventasTotales == 0 then ⟨0⟩
  else ⟨(ivaPagado.valor * ventasTarifa10) / ventasTotales⟩

def plazoDevolucionExportadorDiscapArt37 : Dias := ⟨90⟩
def plazoDevolucionSectorPublicoArt37 : Dias := ⟨30⟩
def factorMultaFalsedadIVAArt37 : Nat := 2

def plazoDevolucionIVADiasArt37 (s : SolicitanteDevolucionIVAArt37) : Option Dias :=
  match s with
  | .exportadorBienesFabricados => some plazoDevolucionExportadorDiscapArt37
  | .actividadPetroleraCrudo => none
  | .entidadPublicaOSectorSocialLista69B => some plazoDevolucionSectorPublicoArt37
  | .personaConDiscapacidad => some plazoDevolucionExportadorDiscapArt37

def multaFalsedadDevolucionIVAArt37 (valorPretendido : CentavosUSD) : CentavosUSD :=
  ⟨valorPretendido.valor * factorMultaFalsedadIVAArt37⟩

-- Capítulo IV: Impuesto a la Propiedad de los Vehículos (Art. 38 a Art. 43)
def esContribuyenteImpuestoVehiculosArt38
    (esPropietario destinadoATransportePublico : Bool) : Bool :=
  esPropietario && !destinadoATransportePublico

def umbralAvaluoTerrestreSucresArt39 : Nat := 200000000
def maxCargaExcluidaTonArt39 : Nat := 5
def tarifaTerrestreBpsArt39 : PuntosBase := ⟨400⟩
def tarifaNaves1999BpsArt39 : PuntosBase := ⟨500⟩
def tarifaNavesPermanenteBpsArt39 : PuntosBase := ⟨200⟩
def anioPermanenteNavesArt39 : Nat := 2000
def descuentoAnualUsadoBpsArt39 : PuntosBase := ⟨1000⟩

def baseUsadaNavesArt39 (precioFactura : CentavosUSD) (aniosUso : Anios) : CentavosUSD :=
  let desc := aplicarPuntosBase precioFactura.valor descuentoAnualUsadoBpsArt39 * aniosUso.valor
  if desc ≥ precioFactura.valor then ⟨0⟩ else ⟨precioFactura.valor - desc⟩

def impuestoVehiculo1999Y2000Art39
    (t : TipoVehiculoArt39) (anioImpositivo : Nat) (avaluoOMayorSeguro : Nat)
    (toneladasCarga : Nat) : Nat :=
  match t with
  | .cargaPrivadaMas5Ton =>
      if toneladasCarga > maxCargaExcluidaTonArt39 then 0
      else if avaluoOMayorSeguro > umbralAvaluoTerrestreSucresArt39 then
        aplicarPuntosBase avaluoOMayorSeguro tarifaTerrestreBpsArt39
      else 0
  | .terrestreParticular =>
      if anioImpositivo == 1999 && avaluoOMayorSeguro > umbralAvaluoTerrestreSucresArt39 then
        aplicarPuntosBase avaluoOMayorSeguro tarifaTerrestreBpsArt39
      else 0
  | .embarcacionONaveRecreo =>
      if anioImpositivo < anioPermanenteNavesArt39 then
        aplicarPuntosBase avaluoOMayorSeguro tarifaNaves1999BpsArt39
      else
        aplicarPuntosBase avaluoOMayorSeguro tarifaNavesPermanenteBpsArt39
  | .avionetaFumigacion => 0

def diasPagoVehiculoMatriculadoArt40 : Dias := ⟨60⟩

def plazoPagoImpuestoVehiculosArt40 (yaMatriculado1999 : Bool) (diasDesdePromulgacion : Dias) : Bool :=
  if yaMatriculado1999 then decide (diasDesdePromulgacion.valor ≤ diasPagoVehiculoMatriculadoArt40.valor)
  else true

def exentoImpuestoVehiculosArt41
    (esServicioPublicoOEstadoODiplomaticoOAmbulanciaODiscap esCargaMas5Ton esAvionetaFumigacion : Bool) : Bool :=
  esServicioPublicoOEstadoODiplomaticoOAmbulanciaODiscap || esCargaMas5Ton || esAvionetaFumigacion

def procedeRetencionVehiculoMoraArt42 (pagoDentroPlazo : Bool) : Bool :=
  !pagoDentroPlazo

def habilitadaEntregaMatriculaArt43 (exhibeComprobantePago : Bool) : Bool :=
  exhibeComprobantePago

-- Capítulo V: Impuesto al Patrimonio de las Sociedades (Art. 44 a Art. 47)
def anioImpuestoPatrimonioArt44 : Nat := 1999

def sujetoImpuestoPatrimonio1999Art44 (anioFiscal : Nat) (bajoControlSCOSBONombreColectivoComandita : Bool) : Bool :=
  (anioFiscal == anioImpuestoPatrimonioArt44) && bajoControlSCOSBONombreColectivoComandita

def tarifaPatrimonioBpsArt45 : PuntosBase := ⟨100⟩
def minimoActivosBpsArt45 : PuntosBase := ⟨10⟩

def calcularImpuestoPatrimonioArt45 (activosTotales pasivosTotales : CentavosUSD) : CentavosUSD :=
  let patrimonio := if activosTotales.valor > pasivosTotales.valor then activosTotales.valor - pasivosTotales.valor else 0
  let impPat := aplicarPuntosBase patrimonio tarifaPatrimonioBpsArt45
  let minAct := aplicarPuntosBase activosTotales.valor minimoActivosBpsArt45
  ⟨max impPat minAct⟩

def multaMoraMensualPatrimonioBpsArt46 : PuntosBase := ⟨300⟩

def multaMoraPatrimonioMensualArt46 (tributoCausado : CentavosUSD) (mesesMora : Meses) : CentavosUSD :=
  ⟨aplicarPuntosBase tributoCausado.valor multaMoraMensualPatrimonioBpsArt46 * mesesMora.valor⟩

def exentoODeduciblePatrimonioArt47 (esInstitucionFinancieraDelEstado : Bool) : Bool :=
  esInstitucionFinancieraDelEstado

-- Títulos II, III y IV (Art. 48 a Art. 58, salvo derogados e inconstitucionales)
def porcentajeTransferenciaPGEBpsArt48 : PuntosBase := ⟨1000⟩

def transferenciaAnualEntidadControlPGEArt48
    (e : EntidadTransferenciaArt48) (ingresosPropios : CentavosUSD) : CentavosUSD :=
  match e with
  | .otraEntidad => ⟨0⟩
  | _ => ⟨aplicarPuntosBase ingresosPropios.valor porcentajeTransferenciaPGEBpsArt48⟩

def multaMinLey51Art49 : Nat := 100
def multaMaxLey51Art49 : Nat := 200
def participacionArancelLOABpsArt49 : PuntosBase := ⟨300⟩

def rangoMultaLey51Art49 (uvcs : Nat) : Bool :=
  decide (multaMinLey51Art49 ≤ uvcs && uvcs ≤ multaMaxLey51Art49)

def exentoTributosComercioExteriorArt49 (enListaArt27LOA : Bool) (esDonacionVehiculoNoEspecial : Bool) : Bool :=
  enListaArt27LOA && !esDonacionVehiculoNoEspecial

def participacionArancelariaArt49 (recaudacionArancelaria : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase recaudacionArancelaria.valor participacionArancelLOABpsArt49⟩

def normaDerogadaArt50 (enListaDerogatoriaArt50 : Bool) : Bool :=
  enListaDerogatoriaArt50

def incrementoMasaSalarialValidoArt52
    (dentroTopeCONAREM financiadoConIngresosPermanentes : Bool) : Bool :=
  dentroTopeCONAREM && financiadoConIngresosPermanentes

def existeDespidoEnReorganizacionArt55
    (mantieneFuenteTrabajo remuneracionAlMenosIgual reconoceAntiguedad : Bool) : Bool :=
  !(mantieneFuenteTrabajo && remuneracionAlMenosIgual && reconoceAntiguedad)

def plazoRemisionNomenclaturaDiasArt57 : Dias := ⟨30⟩
def plazoClasificacionMinisterioDiasArt57 : Dias := ⟨60⟩

def plazosClasificacionLaboralArt57 (diasRemision diasClasificacion : Dias) : Bool :=
  decide (diasRemision.valor ≤ plazoRemisionNomenclaturaDiasArt57.valor &&
          diasClasificacion.valor ≤ plazoClasificacionMinisterioDiasArt57.valor)

def crecimientoEntidadDescentralizadaValidoArt58
    (tasaCrecimientoEntidadBps tasaCrecimientoGobiernoCentralBps : Nat) (excedenteAInversion : Bool) : Bool :=
  decide (tasaCrecimientoEntidadBps ≤ tasaCrecimientoGobiernoCentralBps) && excedenteAInversion

-- Disposiciones Generales, Transitorias y Finales
def tratamientoEspecialZonasMenosDesarrolladasDG3 (porDecretoEjecutivo zonaFronterizaOGalapagos : Bool) : Bool :=
  porDecretoEjecutivo && zonaFronterizaOGalapagos

def participaIncrementoRecaudacionDG4 (esUniversidadOEscuelaPolitecnica : Bool) : Bool :=
  esUniversidadOEscuelaPolitecnica

def tarifaICC1999BpsDG5 : PuntosBase := ⟨100⟩
def tarifaICC2000BpsDG5 : PuntosBase := ⟨80⟩
def topeLibretaAhorroSucresDG5 : Nat := 3000000
def diasAnualizacionLibretaDG5 : Dias := ⟨30⟩

def tarifaICCBpsDG5 (anio : Nat) : PuntosBase :=
  if anio ≤ 1999 then tarifaICC1999BpsDG5 else tarifaICC2000BpsDG5

def calculoICCLibretaAhorroDG5 (saldoSucres : Nat) (anio : Nat) : Nat :=
  if saldoSucres ≤ topeLibretaAhorroSucresDG5 then
    aplicarPuntosBaseProrrateo saldoSucres (tarifaICCBpsDG5 anio) diasAnualizacionLibretaDG5.valor 360
  else
    aplicarPuntosBase saldoSucres (tarifaICCBpsDG5 anio)

def diasPlazoCumplimientoAntesClausuraDG7 : Dias := ⟨10⟩
def diasClausuraPrimeraVezDG7 : Dias := ⟨7⟩
def diasClausuraReincidenciaDG7 : Dias := ⟨10⟩
def diasEjecucionClausuraDG7 : Dias := ⟨1⟩
def diasRecuperacionNoPerecederoDG7 : Dias := ⟨30⟩
def diasRecuperacionPerecederoDG7 : Dias := ⟨2⟩
def diasExcepcionInventarioInicialDG7 : Dias := ⟨120⟩

def evaluarClausuraSRIDiasDG7
    (cumplioEnPlazo : Bool) (diasPrevios : Dias) (esReincidente : Bool) : Dias :=
  if cumplioEnPlazo && diasPrevios.valor ≤ diasPlazoCumplimientoAntesClausuraDG7.valor then ⟨0⟩
  else if esReincidente then diasClausuraReincidenciaDG7
  else diasClausuraPrimeraVezDG7

def ejecucionClausuraOportunaDG7 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ diasEjecucionClausuraDG7.valor)

def plazoRecuperacionIncautacionDiasDG7 (t : TipoBienIncautadoDG7) : Dias :=
  match t with
  | .noPerecedero => diasRecuperacionNoPerecederoDG7
  | .perecedero => diasRecuperacionPerecederoDG7

def dentroVentanaInventarioInicialDG7 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ diasExcepcionInventarioInicialDG7.valor)

def periodoIR1999YMinimoHidrocarburosDT1
    (esHidrocarburos : Bool) (impuestoICC impuestoIRContractual : CentavosUSD) : CentavosUSD :=
  if esHidrocarburos then ⟨max impuestoICC.valor impuestoIRContractual.valor⟩ else impuestoIRContractual

def saldoNetoIRConICCDT2 (irCausado iccPagado : CentavosUSD) : CentavosUSD :=
  if irCausado.valor > iccPagado.valor then ⟨irCausado.valor - iccPagado.valor⟩ else ⟨0⟩

def aplicaAnticipoORetencionDT3 (anio : Nat) : Bool :=
  anio ≠ anioImpuestoPatrimonioArt44

def ejercicioImpositivo1999DT4 (fecha : FechaCalendario) : Nat :=
  if fechaLt fecha fechaDerogatoriaExoneracionLey9817Art19 then 1 else 2

def topeDonacionBpsDT5 : PuntosBase := ⟨2500⟩

def topeDonacionLey9817DT5 (impuestoCausado : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase impuestoCausado.valor topeDonacionBpsDT5⟩

def porcentajeUtilidadesBCEBpsDT6 : PuntosBase := ⟨9000⟩

def transferenciaUtilidadesBCEDT6 (utilidades1998 : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase utilidades1998.valor porcentajeUtilidadesBCEBpsDT6⟩

def fechaTipoCambioConversionDT7 : FechaCalendario :=
  { anio := 1999, mes := 2, dia := 1 }

def requiereConversionSucresDT7 (pactadoEnDivisas noDevengado : Bool) (fechaCorte : FechaCalendario) : Bool :=
  pactadoEnDivisas && noDevengado && fechaLe fechaTipoCambioConversionDT7 fechaCorte

def basePatrimonioConDeduccionVehiculoDT10
    (patrimonioBruto valorLibrosVehiculoConImpuestoPagado : CentavosUSD) : CentavosUSD :=
  if patrimonioBruto.valor > valorLibrosVehiculoConImpuestoPagado.valor then
    ⟨patrimonioBruto.valor - valorLibrosVehiculoConImpuestoPagado.valor⟩
  else ⟨0⟩

def correccionMonetariaArt22DT11 (aplicaArt22LRTI : Bool) : Bool :=
  aplicaArt22LRTI

def pctPresupuestoSeccionalDT12 : PuntosBase := ⟨900⟩
def pctCertificadosTesoriaDT12 : PuntosBase := ⟨200⟩
def plazoCertificadosAniosDT12 : Anios := ⟨1⟩

def desembolsoGobiernosSeccionales1999DT12
    (montoBasePresupuesto : CentavosUSD) (plazoCertificados : Anios) : CentavosUSD :=
  if plazoCertificados.valor == plazoCertificadosAniosDT12.valor then
    ⟨aplicarPuntosBase montoBasePresupuesto.valor pctPresupuestoSeccionalDT12 +
     aplicarPuntosBase montoBasePresupuesto.valor pctCertificadosTesoriaDT12⟩
  else ⟨0⟩

def maxGastoOperacionalSeccionalBpsDT13 : PuntosBase := ⟨3000⟩
def anioFinalTransitoria13 : Nat := 2000

def topeGastoOperacionalSeccionalDT13 (anio : Nat) (alicuota : CentavosUSD) : CentavosUSD :=
  if anio == anioImpuestoPatrimonioArt44 || anio == anioFinalTransitoria13 then
    ⟨aplicarPuntosBase alicuota.valor maxGastoOperacionalSeccionalBpsDT13⟩
  else ⟨0⟩

def procedeCobroTasaPlanillaDF2 (entidadPrestaEfectivamenteServicio : Bool) : Bool :=
  entidadPrestaEfectivamenteServicio

def reformaODerogatoriaValidaDF4 (esExpresa : Bool) : Bool :=
  esExpresa

def fechaPublicacionROFinanzasDF5 : FechaCalendario :=
  { anio := 1999, mes := 4, dia := 30 }

def vigenciaLeyFinanzasPublicasDF5 (r : RubroVigenciaDF5) (fecha : FechaCalendario) : Bool :=
  match r with
  | .normaGeneralFinanzas => fechaLe fechaPublicacionROFinanzasDF5 fecha
  | .impuestoValorAgregado => fechaLe fechaDerogatoriaExoneracionLey9817Art19 fecha
  | .impuestoRenta => fechaLe fechaDerogatoriaExoneracionLey9817Art19 fecha

-- ============================================================================
-- 5. Clasificación exhaustiva 85/85
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .regla_determinista
    , resumen := "Deroga normas del Código Tributario (Art. 133 num. 1, Sec. 2a Cap. IV y Art. 386 num. 4)."
    , funcionesAsociadas := ["normaDerogadaCodigoTributarioArt1"] }
  , { unidadId := "art-2", categoria := .regla_derrotable
    , resumen := "Sustituye Art. 20 CT: interés de mora tributaria de 1,1 veces tasa activa 90 días BCE, excluyendo entidades financieras del Estado."
    , funcionesAsociadas := ["aplicaInteresMoraEstatalArt2", "tasaInteresAnualMoraBpsArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista
    , resumen := "Habilita débitos bancarios debidamente autorizados como medio de pago tributario en Art. 42 CT."
    , funcionesAsociadas := ["medioPagoTributarioValidoArt3"] }
  , { unidadId := "art-4", categoria := .regla_derrotable
    , resumen := "Determinación directa y precios de transferencia en Art. 91 CT, inaplicable a ventas al detal o casos justificados."
    , funcionesAsociadas := ["procedeRegulacionPreciosTransferenciaArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista
    , resumen := "Término de 20 días (prorrogable 5) y multa de 20 UVCs duplicable por omisión de información tributaria."
    , funcionesAsociadas := ["evaluarEntregaInfoTercerosArt5", "multaOmisionInfoUVCsArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Responsabilidad de funcionarios tributarios: multa de 10 a 70 UVCs y destitución por reincidencia."
    , funcionesAsociadas := ["sancionFuncionarioTributarioEnRangoArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista
    , resumen := "Nuevas formas de notificación tributaria (mensajería, postal, electrónica, constancia y tácita)."
    , funcionesAsociadas := ["notificacionTributariaValidaArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Notificación por mensajería en domicilio fiscal y fijación en puerta ante negativa o cierre."
    , funcionesAsociadas := ["notificacionMensajeriaDomicilioValidaArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Notificación por casilla judicial, correo postal y cómputo en horario de 24 horas al primer día hábil."
    , funcionesAsociadas := ["diaEfectoNotificacionArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Reforma Art. 131 CT fijando el inicio del cómputo desde la fecha de notificación."
    , funcionesAsociadas := ["computaPlazoDesdeNotificacionArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Plazo máximo de 60 días para reembolso de pago indebido desde acto o sentencia ejecutoriada."
    , funcionesAsociadas := ["reembolsoPagoIndebidoEnPlazoArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Incorpora cinco contravenciones formales al Art. 341 CT."
    , funcionesAsociadas := ["esContravencionFormalArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Tipifica defraudación de agentes de retención tras 10 días de vencido el plazo de entrega."
    , funcionesAsociadas := ["configuraDefraudacionRetencionArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista
    , resumen := "Sanciones de defraudación tributaria: multa 20-200 UVCs, prisión 6m-3a o 2-5a para agentes, sin prisión por solo no pago."
    , funcionesAsociadas := ["multaDefraudacionEnRangoArt14", "penaPrisionDefraudacionValidaArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Multa de 20 a 40 UVCs por faltas reglamentarias en Art. 387 CT."
    , funcionesAsociadas := ["multaFaltaReglamentariaEnRangoArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Competencia penal tributaria de Jueces Fiscales, TDF, conjueces y Sala Penal de Corte Suprema."
    , funcionesAsociadas := ["organoCompetenteDelitoTributarioArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista
    , resumen := "Reglas procesales penales tributarias en Art. 395 CT."
    , funcionesAsociadas := ["normaProcesalPenalTributariaArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Pago de impuesto a la renta en base a resultados contables para obligados a llevar contabilidad."
    , funcionesAsociadas := ["liquidaIRPorContabilidadArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Derogatoria de exoneraciones de IR de la Ley 98-17 y normas conexas desde el 1 de mayo de 1999."
    , funcionesAsociadas := ["exoneracionDerogadaDesdeMayo1999Art19"] }
  , { unidadId := "art-20", categoria := .regla_derrotable
    , resumen := "Catálogo exclusivo de exenciones de IR en Art. 9 LRTI (incluye triple para discapacidad y doble para > 65 años)."
    , funcionesAsociadas := ["esIngresoExentoIRArt20", "montoExentoPrioritarioIRArt20"] }
  , { unidadId := "art-21", categoria := .regla_derrotable
    , resumen := "Deducibilidad de impuestos y aportes al seguro social excluyendo intereses, multas y propio IR."
    , funcionesAsociadas := ["tributoDeducibleIRArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "No deducibilidad de provisiones bancarias que excedan límites legales o por créditos vinculados."
    , funcionesAsociadas := ["provisionCreditoDeducibleArt22"] }
  , { unidadId := "art-23", categoria := .regla_derrotable
    , resumen := "Deducibilidad de intereses externos hasta tasa máxima BCE y comisiones de exportación hasta 2 %."
    , funcionesAsociadas := ["interesExternoDeducibleArt23", "comisionExportacionExentaRetencionArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Facturación local obligatoria y régimen de ingresos y gastos de compañías verificadoras."
    , funcionesAsociadas := ["cumpleFacturacionVerificadorasArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Obligación de llevar contabilidad para sociedades y personas naturales > 600M capital o > 1000M ingresos."
    , funcionesAsociadas := ["obligadoContabilidadArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Coeficiente de utilidad presuntiva agropecuaria equivalente al 5 % del avalúo predial de la tierra."
    , funcionesAsociadas := ["utilidadPresuntivaAgroArt26"] }
  , { unidadId := "art-27", categoria := .no_operativa
    , resumen := "Declarado inconstitucional mediante Resolución 029-2000-TP del Tribunal Constitucional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .regla_determinista
    , resumen := "Derogatoria del artículo innumerado posterior al 36 LRTI sobre impuesto único a rendimientos financieros."
    , funcionesAsociadas := ["impuestoUnicoRendimientosDerogadoArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Tarifas de IR para sociedades (15 %), sistema financiero (25 %) y empresas hidrocarburíferas (mínimo 25 %)."
    , funcionesAsociadas := ["tarifaIRSectorialBpsArt29", "impuestoRentaSociedadArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista
    , resumen := "Pago del impuesto a la renta en formularios y plazos reglamentarios."
    , funcionesAsociadas := ["pagoIRConformeReglamentoArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Retención en la fuente del 1 % sobre intereses y comisiones en créditos interbancarios."
    , funcionesAsociadas := ["retencionInterbancariaArt31"] }
  , { unidadId := "art-32", categoria := .definicion
    , resumen := "Definición tributaria de sociedad en Art. 94 LRTI, salvo patrimonios estatales con beneficiario estatal."
    , funcionesAsociadas := ["comprendeConceptoSociedadArt32"] }
  , { unidadId := "art-33", categoria := .regla_derrotable
    , resumen := "Transferencias e importaciones gravadas con tarifa 0 % de IVA en Art. 54 LRTI (tractores hasta 200 hp)."
    , funcionesAsociadas := ["transferenciaConTarifaCeroArt33"] }
  , { unidadId := "art-34", categoria := .regla_derrotable
    , resumen := "Servicios gravados y exentos con tarifa 0 % en Art. 55 LRTI (profesionales hasta 10M sucres)."
    , funcionesAsociadas := ["servicioConTarifaCeroArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Facturación desglosando IVA en derivados del petróleo para consumo interno y externo."
    , funcionesAsociadas := ["facturaDesglosaIVAPetroleoArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista
    , resumen := "Uso total y proporcional del crédito tributario de IVA (tarifa 10 % vs 0 %)."
    , funcionesAsociadas := ["creditoTributarioIVAArt36", "ivaCausadoTarifa10Art36"] }
  , { unidadId := "art-37", categoria := .regla_derrotable
    , resumen := "Devolución de IVA en 90 días (exportadores sin crudo y discapacidad) o 30 días (sector público) y multa del doble."
    , funcionesAsociadas := ["plazoDevolucionIVADiasArt37", "multaFalsedadDevolucionIVAArt37"] }
  , { unidadId := "art-38", categoria := .regla_derrotable
    , resumen := "Creación y sujetos pasivos del impuesto a la propiedad de vehículos privados no destinados a transporte público."
    , funcionesAsociadas := ["esContribuyenteImpuestoVehiculosArt38"] }
  , { unidadId := "art-39", categoria := .regla_derrotable
    , resumen := "Base imponible y tarifas vehiculares: 4 % (> 200M sucres, excluye > 5 ton), 5 % (1999) y 2 % (desde 2000) naves/aeronaves."
    , funcionesAsociadas := ["baseUsadaNavesArt39", "impuestoVehiculo1999Y2000Art39"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Plazo de 60 días para vehículos ya matriculados en 1999 y depósito en Cuenta Única del Tesoro."
    , funcionesAsociadas := ["plazoPagoImpuestoVehiculosArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Exenciones taxativas al impuesto vehicular (servicio público, > 5 ton, fumigación, Estado, diplomáticos, salud, discapacidad)."
    , funcionesAsociadas := ["exentoImpuestoVehiculosArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Intereses de mora y retiro de circulación / retención por impago del impuesto vehicular."
    , funcionesAsociadas := ["procedeRetencionVehiculoMoraArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Exigencia previa del comprobante de pago para la entrega de matrícula vehicular."
    , funcionesAsociadas := ["habilitadaEntregaMatriculaArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "Creación exclusiva para 1999 del impuesto al patrimonio de las sociedades bajo control de SC, SB o mercantiles."
    , funcionesAsociadas := ["sujetoImpuestoPatrimonio1999Art44"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Tarifa del 1 % del patrimonio neto con piso mínimo del 1 por mil del total de activos."
    , funcionesAsociadas := ["calcularImpuestoPatrimonioArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Pago en dos cuotas y sanción por mora del 3 % mensual más intereses del Art. 20 CT."
    , funcionesAsociadas := ["multaMoraPatrimonioMensualArt46"] }
  , { unidadId := "art-47", categoria := .regla_derrotable
    , resumen := "Inaplicabilidad de exenciones generales/especiales, exclusión financiera estatal y no deducibilidad en IR."
    , funcionesAsociadas := ["exentoODeduciblePatrimonioArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "Transferencia anual del 10 % de ingresos propios de PGE, CGE, SC, SB, CONATEL y CONARTEL al PGE."
    , funcionesAsociadas := ["transferenciaAnualEntidadControlPGEArt48"] }
  , { unidadId := "art-49", categoria := .regla_derrotable
    , resumen := "Reformas vigentes a Ley 51 (100-200 UVCs), Servicio Exterior, Art. 27 LOA (exenciones aduaneras), 3 % arancel y reclamos SRI."
    , funcionesAsociadas := ["rangoMultaLey51Art49", "exentoTributosComercioExteriorArt49", "participacionArancelariaArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista
    , resumen := "Derogatorias expresas de decretos supremos e impuestos específicos y asignación presupuestaria 1999."
    , funcionesAsociadas := ["normaDerogadaArt50"] }
  , { unidadId := "art-51", categoria := .no_operativa
    , resumen := "Artículo derogado según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-51-a", categoria := .no_operativa
    , resumen := "Derogado y declarado inconstitucional por Resolución 129-2000-TP."
    , funcionesAsociadas := [] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Tope CONAREM de masa salarial pública y prohibición de financiamiento con ingresos temporales."
    , funcionesAsociadas := ["incrementoMasaSalarialValidoArt52"] }
  , { unidadId := "art-53", categoria := .no_operativa
    , resumen := "Derogado por Resolución 029-2000-TP del Tribunal Constitucional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-54", categoria := .no_operativa
    , resumen := "Declarado inconstitucional mediante Resolución 029-2000-TP del Tribunal Constitucional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Inexistencia de despido intempestivo en reorganizaciones estatales que mantengan empleo, remuneración y antigüedad."
    , funcionesAsociadas := ["existeDespidoEnReorganizacionArt55"] }
  , { unidadId := "art-56", categoria := .no_operativa
    , resumen := "Declarado inconstitucional mediante Resolución 029-2000-TP del Tribunal Constitucional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-57", categoria := .regla_determinista
    , resumen := "Plazos de 30 y 60 días para clasificación laboral vs servicio civil y depuración de cláusulas colectivas."
    , funcionesAsociadas := ["plazosClasificacionLaboralArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Límite de crecimiento de ingresos de entidades descentralizadas al del Gobierno Central y destino a inversión."
    , funcionesAsociadas := ["crecimientoEntidadDescentralizadaValidoArt58"] }
  , { unidadId := "art-58-a", categoria := .no_operativa
    , resumen := "Derogado tácitamente por Ley Orgánica R.O. 308-S de 3 de abril de 2008."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa
    , resumen := "Disposición general derogada según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa
    , resumen := "Disposición general derogada según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_mixta
    , resumen := "Autorización al Ejecutivo para tratamientos tributarios especiales en zonas menos desarrolladas, fronterizas y Galápagos."
    , funcionesAsociadas := ["tratamientoEspecialZonasMenosDesarrolladasDG3", "fronteraDG3TiempoNecesario"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_derrotable
    , resumen := "Depósito íntegro del incremento recaudatorio en Cuenta Única sin partícipes, salvo universidades y escuelas politécnicas."
    , funcionesAsociadas := ["participaIncrementoRecaudacionDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_derrotable
    , resumen := "Impuesto a la Circulación de Capitales: 1 % en 1999 y 0,80 % desde 2000; libretas ≤ 3M sucres anualizado a 30 días."
    , funcionesAsociadas := ["tarifaICCBpsDG5", "calculoICCLibretaAhorroDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .no_operativa
    , resumen := "Disposición general derogada según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_derrotable
    , resumen := "Clausura SRI (7 días; 10 días reincidencia; 1 día ejecución) e incautación provisional (30 días no perecedero, 2 perecedero)."
    , funcionesAsociadas := ["evaluarClausuraSRIDiasDG7", "ejecucionClausuraOportunaDG7", "plazoRecuperacionIncautacionDiasDG7", "dentroVentanaInventarioInicialDG7"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Período de IR 1999 (1-V a 31-XII) y regla del mayor entre 1 % ICC o tarifa contractual para hidrocarburos."
    , funcionesAsociadas := ["periodoIR1999YMinimoHidrocarburosDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Imputación del ICC al IR de personas naturales en 1999 sin lugar a devolución si el IR es menor."
    , funcionesAsociadas := ["saldoNetoIRConICCDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Inaplicabilidad de anticipos de IR y retenciones Arts. 43-46 LRTI durante el año 1999."
    , funcionesAsociadas := ["aplicaAnticipoORetencionDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "División del año 1999 en dos ejercicios impositivos (1-I a 30-IV y 1-V a 31-XII) con contabilidad segregada."
    , funcionesAsociadas := ["ejercicioImpositivo1999DT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista
    , resumen := "Tope conjunto del 25 % del impuesto causado para donaciones Ley 98-17 mientras rija el ICC."
    , funcionesAsociadas := ["topeDonacionLey9817DT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista
    , resumen := "Transferencia obligatoria del 90 % de utilidades 1998 del Banco Central a la Cuenta Única del Tesoro."
    , funcionesAsociadas := ["transferenciaUtilidadesBCEDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista
    , resumen := "Conversión a sucres al tipo de cambio de 1 de febrero de 1999 para honorarios pactados en divisas no devengados."
    , funcionesAsociadas := ["requiereConversionSucresDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .no_operativa
    , resumen := "Disposición transitoria derogada según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa
    , resumen := "Disposición transitoria derogada según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista
    , resumen := "Deducción en 1999 del valor en libros de vehículos con impuesto pagado sobre la base del impuesto al patrimonio."
    , funcionesAsociadas := ["basePatrimonioConDeduccionVehiculoDT10"] }
  , { unidadId := "disposicion-transitoria-decimo-primera", categoria := .regla_determinista
    , resumen := "Sujeción de la corrección monetaria de estados financieros al Art. 22 LRTI."
    , funcionesAsociadas := ["correccionMonetariaArt22DT11"] }
  , { unidadId := "disposicion-transitoria-decimo-segunda", categoria := .regla_determinista
    , resumen := "Desembolso 1999 a gobiernos seccionales: 9 % presupuestario más 2 % en certificados de tesorería a 1 año."
    , funcionesAsociadas := ["desembolsoGobiernosSeccionales1999DT12"] }
  , { unidadId := "disposicion-transitoria-decimo-tercera", categoria := .regla_determinista
    , resumen := "Autorización para destinar hasta el 30 % de alícuotas a gastos operacionales seccionales en 1999 y 2000."
    , funcionesAsociadas := ["topeGastoOperacionalSeccionalDT13"] }
  , { unidadId := "disposicion-final-primera", categoria := .no_operativa
    , resumen := "Disposición final derogada según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-segunda", categoria := .regla_determinista
    , resumen := "Prohibición de cobrar tasas o recargos en planillas de electricidad, agua o alcantarillado sin servicio efectivo."
    , funcionesAsociadas := ["procedeCobroTasaPlanillaDF2"] }
  , { unidadId := "disposicion-final-tercera", categoria := .no_operativa
    , resumen := "Disposición final derogada según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-cuarta", categoria := .regla_determinista
    , resumen := "Derogatoria de normas contrarias y exigencia de reforma o derogatoria expresa."
    , funcionesAsociadas := ["reformaODerogatoriaValidaDF4"] }
  , { unidadId := "disposicion-final-quinta", categoria := .regla_determinista
    , resumen := "Vigencia general desde R.O. (30-IV-1999) y vigencia de normas de IVA e IR desde 1 de mayo de 1999."
    , funcionesAsociadas := ["vigenciaLeyFinanzasPublicasDF5"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_ventas_detal_excluidas_precios_transferencia_art4 :
    ∀ (c : CasoPrecioTransferenciaArt4),
      procedeRegulacionPreciosTransferenciaArt4 true c = false := by
  intro c
  rfl

theorem thm_solo_no_pago_no_configura_prision_art14 :
    ∀ (ag : Bool) (m : Meses) (a : Anios),
      penaPrisionDefraudacionValidaArt14 ag true m a = false := by
  intro ag m a
  rfl

theorem thm_impuesto_patrimonio_nunca_inferior_uno_por_mil_activos_art45 :
    ∀ (act pas : CentavosUSD),
      (calcularImpuestoPatrimonioArt45 act pas).valor ≥
      aplicarPuntosBase act.valor minimoActivosBpsArt45 := by
  intro act pas
  unfold calcularImpuestoPatrimonioArt45
  exact Nat.le_max_right _ _

theorem thm_reorganizacion_garantiza_derechos_sin_despido_art55 :
    existeDespidoEnReorganizacionArt55 true true true = false := by
  rfl

theorem thm_icc_imputable_sin_saldo_negativo_dt2 :
    ∀ (ir icc : CentavosUSD),
      (saldoNetoIRConICCDT2 ir icc).valor ≤ ir.valor := by
  intro ir icc
  unfold saldoNetoIRConICCDT2
  split
  · exact Nat.sub_le ir.valor icc.valor
  · exact Nat.zero_le ir.valor

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1 a Art. 11 (fronteras: 90 días, 11/10, 20/25 días, 10..70 UVCs, 24h, 60 días)
    normaDerogadaCodigoTributarioArt1 true = true ∧
    aplicaInteresMoraEstatalArt2 .institucionFinancieraEstatal = false ∧
    aplicaInteresMoraEstatalArt2 .iessMoraPatronal = true ∧
    tasaInteresAnualMoraBpsArt2 ⟨1000⟩ ⟨89⟩ = ⟨0⟩ ∧
    tasaInteresAnualMoraBpsArt2 ⟨1000⟩ ⟨90⟩ = ⟨1100⟩ ∧
    tasaInteresAnualMoraBpsArt2 ⟨1000⟩ ⟨91⟩ = ⟨0⟩ ∧
    medioPagoTributarioValidoArt3 .debitoBancarioAutorizado = true ∧
    procedeRegulacionPreciosTransferenciaArt4 false .ventaBajoCostoSinJustificacion = true ∧
    evaluarEntregaInfoTercerosArt5 ⟨19⟩ false = true ∧
    evaluarEntregaInfoTercerosArt5 ⟨20⟩ false = true ∧
    evaluarEntregaInfoTercerosArt5 ⟨21⟩ false = false ∧
    evaluarEntregaInfoTercerosArt5 ⟨25⟩ true = true ∧
    evaluarEntregaInfoTercerosArt5 ⟨26⟩ true = false ∧
    multaOmisionInfoUVCsArt5 1 = 20 ∧
    sancionFuncionarioTributarioEnRangoArt6 9 false false = false ∧
    sancionFuncionarioTributarioEnRangoArt6 10 false false = true ∧
    sancionFuncionarioTributarioEnRangoArt6 11 false false = true ∧
    sancionFuncionarioTributarioEnRangoArt6 69 false false = true ∧
    sancionFuncionarioTributarioEnRangoArt6 70 false false = true ∧
    sancionFuncionarioTributarioEnRangoArt6 71 false false = false ∧
    notificacionTributariaValidaArt7 true false = true ∧
    notificacionMensajeriaDomicilioValidaArt8 true false = true ∧
    diaEfectoNotificacionArt9 ⟨23⟩ false = true ∧
    diaEfectoNotificacionArt9 ⟨24⟩ false = true ∧
    diaEfectoNotificacionArt9 ⟨25⟩ false = false ∧
    computaPlazoDesdeNotificacionArt10 true = true ∧
    reembolsoPagoIndebidoEnPlazoArt11 ⟨59⟩ = true ∧
    reembolsoPagoIndebidoEnPlazoArt11 ⟨60⟩ = true ∧
    reembolsoPagoIndebidoEnPlazoArt11 ⟨61⟩ = false := by
  decide

example :
    -- Art. 12 a Art. 25 (fronteras: 10 días, 20..200 UVCs, 6..36 meses, 2..5 años, 20..40 UVCs, 65 años, 2%, 600M/1000M)
    esContravencionFormalArt12 true = true ∧
    configuraDefraudacionRetencionArt13 ⟨10⟩ ⟨9⟩ true = false ∧
    configuraDefraudacionRetencionArt13 ⟨10⟩ ⟨10⟩ true = false ∧
    configuraDefraudacionRetencionArt13 ⟨10⟩ ⟨11⟩ true = true ∧
    multaDefraudacionEnRangoArt14 19 = false ∧
    multaDefraudacionEnRangoArt14 20 = true ∧
    multaDefraudacionEnRangoArt14 200 = true ∧
    multaDefraudacionEnRangoArt14 201 = false ∧
    penaPrisionDefraudacionValidaArt14 false false ⟨5⟩ ⟨0⟩ = false ∧
    penaPrisionDefraudacionValidaArt14 false false ⟨6⟩ ⟨0⟩ = true ∧
    penaPrisionDefraudacionValidaArt14 false false ⟨36⟩ ⟨0⟩ = true ∧
    penaPrisionDefraudacionValidaArt14 false false ⟨37⟩ ⟨0⟩ = false ∧
    penaPrisionDefraudacionValidaArt14 true false ⟨0⟩ ⟨1⟩ = false ∧
    penaPrisionDefraudacionValidaArt14 true false ⟨0⟩ ⟨2⟩ = true ∧
    penaPrisionDefraudacionValidaArt14 true false ⟨0⟩ ⟨5⟩ = true ∧
    penaPrisionDefraudacionValidaArt14 true false ⟨0⟩ ⟨6⟩ = false ∧
    multaFaltaReglamentariaEnRangoArt15 19 = false ∧
    multaFaltaReglamentariaEnRangoArt15 20 = true ∧
    multaFaltaReglamentariaEnRangoArt15 40 = true ∧
    multaFaltaReglamentariaEnRangoArt15 41 = false ∧
    organoCompetenteDelitoTributarioArt16 true false false = .juezFiscalSumario ∧
    normaProcesalPenalTributariaArt17 true = true ∧
    liquidaIRPorContabilidadArt18 true = true ∧
    exoneracionDerogadaDesdeMayo1999Art19 ⟨1999, 4, 30⟩ = false ∧
    exoneracionDerogadaDesdeMayo1999Art19 ⟨1999, 5, 1⟩ = true ∧
    esIngresoExentoIRArt20 .adultoMayor65Anios ⟨65⟩ = false ∧
    esIngresoExentoIRArt20 .adultoMayor65Anios ⟨66⟩ = true ∧
    montoExentoPrioritarioIRArt20 .personaConDiscapacidad ⟨30⟩ ⟨100⟩ = ⟨300⟩ ∧
    montoExentoPrioritarioIRArt20 .adultoMayor65Anios ⟨66⟩ ⟨100⟩ = ⟨200⟩ ∧
    tributoDeducibleIRArt21 true false false = true ∧
    provisionCreditoDeducibleArt22 false false = true ∧
    interesExternoDeducibleArt23 true false false = true ∧
    comisionExportacionExentaRetencionArt23 ⟨10000⟩ ⟨199⟩ false = true ∧
    comisionExportacionExentaRetencionArt23 ⟨10000⟩ ⟨200⟩ false = true ∧
    comisionExportacionExentaRetencionArt23 ⟨10000⟩ ⟨201⟩ false = false ∧
    cumpleFacturacionVerificadorasArt24 true = true ∧
    obligadoContabilidadArt25 false 600000000 1000000000 = false ∧
    obligadoContabilidadArt25 false 600000001 0 = true ∧
    obligadoContabilidadArt25 false 0 1000000001 = true := by
  decide

example :
    -- Art. 26 a Art. 47 (fronteras: 5%, 15%/25%, 1%, 200 hp, 10M, 90/30/2x, 200M/5ton/2000/60d, 1999, 1%/1‰, 3%)
    utilidadPresuntivaAgroArt26 ⟨10000⟩ = ⟨500⟩ ∧
    impuestoUnicoRendimientosDerogadoArt28 true = true ∧
    impuestoRentaSociedadArt29 .sociedadGeneral ⟨10000⟩ = ⟨1500⟩ ∧
    impuestoRentaSociedadArt29 .sistemaFinancieroNacional ⟨10000⟩ = ⟨2500⟩ ∧
    pagoIRConformeReglamentoArt30 true = true ∧
    retencionInterbancariaArt31 ⟨10000⟩ = ⟨100⟩ ∧
    comprendeConceptoSociedadArt32 false = true ∧
    transferenciaConTarifaCeroArt33 true 199 false = true ∧
    transferenciaConTarifaCeroArt33 true 200 false = true ∧
    transferenciaConTarifaCeroArt33 true 201 false = false ∧
    servicioConTarifaCeroArt34 true 9999999 false = true ∧
    servicioConTarifaCeroArt34 true 10000000 false = true ∧
    servicioConTarifaCeroArt34 true 10000001 false = false ∧
    facturaDesglosaIVAPetroleoArt35 true = true ∧
    ivaCausadoTarifa10Art36 ⟨10000⟩ = ⟨1000⟩ ∧
    creditoTributarioIVAArt36 false ⟨1000⟩ 1 2 = ⟨500⟩ ∧
    plazoDevolucionIVADiasArt37 .exportadorBienesFabricados = some ⟨90⟩ ∧
    plazoDevolucionIVADiasArt37 .entidadPublicaOSectorSocialLista69B = some ⟨30⟩ ∧
    multaFalsedadDevolucionIVAArt37 ⟨100⟩ = ⟨200⟩ ∧
    esContribuyenteImpuestoVehiculosArt38 true false = true ∧
    baseUsadaNavesArt39 ⟨10000⟩ ⟨1⟩ = ⟨9000⟩ ∧
    impuestoVehiculo1999Y2000Art39 .terrestreParticular 1999 200000000 1 = 0 ∧
    impuestoVehiculo1999Y2000Art39 .terrestreParticular 1999 200000001 1 = 8000000 ∧
    impuestoVehiculo1999Y2000Art39 .cargaPrivadaMas5Ton 1999 300000000 5 = 12000000 ∧
    impuestoVehiculo1999Y2000Art39 .cargaPrivadaMas5Ton 1999 300000000 6 = 0 ∧
    impuestoVehiculo1999Y2000Art39 .embarcacionONaveRecreo 1999 10000 0 = 500 ∧
    impuestoVehiculo1999Y2000Art39 .embarcacionONaveRecreo 2000 10000 0 = 200 ∧
    plazoPagoImpuestoVehiculosArt40 true ⟨59⟩ = true ∧
    plazoPagoImpuestoVehiculosArt40 true ⟨60⟩ = true ∧
    plazoPagoImpuestoVehiculosArt40 true ⟨61⟩ = false ∧
    exentoImpuestoVehiculosArt41 true false false = true ∧
    procedeRetencionVehiculoMoraArt42 false = true ∧
    habilitadaEntregaMatriculaArt43 true = true ∧
    sujetoImpuestoPatrimonio1999Art44 1998 true = false ∧
    sujetoImpuestoPatrimonio1999Art44 1999 true = true ∧
    sujetoImpuestoPatrimonio1999Art44 2000 true = false ∧
    calcularImpuestoPatrimonioArt45 ⟨100000⟩ ⟨95000⟩ = ⟨100⟩ ∧
    calcularImpuestoPatrimonioArt45 ⟨100000⟩ ⟨0⟩ = ⟨1000⟩ ∧
    multaMoraPatrimonioMensualArt46 ⟨10000⟩ ⟨2⟩ = ⟨600⟩ ∧
    exentoODeduciblePatrimonioArt47 true = true := by
  decide

example :
    -- Art. 48 a DF5 (fronteras: 10%, 100..200 UVCs, 3%, 30/60d, 1999/2000, 1%/0.80%/3M/30d, 10/7/10/1/30/2/120d, 25%, 90%, 9%/2%/1a, 30%)
    transferenciaAnualEntidadControlPGEArt48 .conatel ⟨10000⟩ = ⟨1000⟩ ∧
    rangoMultaLey51Art49 99 = false ∧
    rangoMultaLey51Art49 100 = true ∧
    rangoMultaLey51Art49 200 = true ∧
    rangoMultaLey51Art49 201 = false ∧
    exentoTributosComercioExteriorArt49 true false = true ∧
    participacionArancelariaArt49 ⟨10000⟩ = ⟨300⟩ ∧
    normaDerogadaArt50 true = true ∧
    incrementoMasaSalarialValidoArt52 true true = true ∧
    plazosClasificacionLaboralArt57 ⟨29⟩ ⟨60⟩ = true ∧
    plazosClasificacionLaboralArt57 ⟨30⟩ ⟨60⟩ = true ∧
    plazosClasificacionLaboralArt57 ⟨31⟩ ⟨60⟩ = false ∧
    plazosClasificacionLaboralArt57 ⟨30⟩ ⟨61⟩ = false ∧
    crecimientoEntidadDescentralizadaValidoArt58 500 500 true = true ∧
    tratamientoEspecialZonasMenosDesarrolladasDG3 true true = true ∧
    participaIncrementoRecaudacionDG4 true = true ∧
    tarifaICCBpsDG5 1999 = ⟨100⟩ ∧
    tarifaICCBpsDG5 2000 = ⟨80⟩ ∧
    calculoICCLibretaAhorroDG5 3000000 1999 = 2500 ∧
    calculoICCLibretaAhorroDG5 3000001 1999 = 30000 ∧
    evaluarClausuraSRIDiasDG7 true ⟨10⟩ false = ⟨0⟩ ∧
    evaluarClausuraSRIDiasDG7 true ⟨11⟩ false = ⟨7⟩ ∧
    evaluarClausuraSRIDiasDG7 false ⟨11⟩ false = ⟨7⟩ ∧
    evaluarClausuraSRIDiasDG7 false ⟨11⟩ true = ⟨10⟩ ∧
    ejecucionClausuraOportunaDG7 ⟨1⟩ = true ∧
    ejecucionClausuraOportunaDG7 ⟨2⟩ = false ∧
    plazoRecuperacionIncautacionDiasDG7 .noPerecedero = ⟨30⟩ ∧
    plazoRecuperacionIncautacionDiasDG7 .perecedero = ⟨2⟩ ∧
    dentroVentanaInventarioInicialDG7 ⟨119⟩ = true ∧
    dentroVentanaInventarioInicialDG7 ⟨120⟩ = true ∧
    dentroVentanaInventarioInicialDG7 ⟨121⟩ = false ∧
    periodoIR1999YMinimoHidrocarburosDT1 true ⟨500⟩ ⟨400⟩ = ⟨500⟩ ∧
    saldoNetoIRConICCDT2 ⟨500⟩ ⟨300⟩ = ⟨200⟩ ∧
    aplicaAnticipoORetencionDT3 1999 = false ∧
    aplicaAnticipoORetencionDT3 2000 = true ∧
    ejercicioImpositivo1999DT4 ⟨1999, 4, 30⟩ = 1 ∧
    ejercicioImpositivo1999DT4 ⟨1999, 5, 1⟩ = 2 ∧
    topeDonacionLey9817DT5 ⟨10000⟩ = ⟨2500⟩ ∧
    transferenciaUtilidadesBCEDT6 ⟨10000⟩ = ⟨9000⟩ ∧
    requiereConversionSucresDT7 true true ⟨1999, 2, 1⟩ = true ∧
    basePatrimonioConDeduccionVehiculoDT10 ⟨1000⟩ ⟨300⟩ = ⟨700⟩ ∧
    correccionMonetariaArt22DT11 true = true ∧
    desembolsoGobiernosSeccionales1999DT12 ⟨10000⟩ ⟨1⟩ = ⟨1100⟩ ∧
    desembolsoGobiernosSeccionales1999DT12 ⟨10000⟩ ⟨2⟩ = ⟨0⟩ ∧
    topeGastoOperacionalSeccionalDT13 1999 ⟨10000⟩ = ⟨3000⟩ ∧
    topeGastoOperacionalSeccionalDT13 2000 ⟨10000⟩ = ⟨3000⟩ ∧
    topeGastoOperacionalSeccionalDT13 2001 ⟨10000⟩ = ⟨0⟩ ∧
    procedeCobroTasaPlanillaDF2 false = false ∧
    reformaODerogatoriaValidaDF4 true = true ∧
    vigenciaLeyFinanzasPublicasDF5 .normaGeneralFinanzas ⟨1999, 4, 29⟩ = false ∧
    vigenciaLeyFinanzasPublicasDF5 .normaGeneralFinanzas ⟨1999, 4, 30⟩ = true ∧
    vigenciaLeyFinanzasPublicasDF5 .impuestoValorAgregado ⟨1999, 4, 30⟩ = false ∧
    vigenciaLeyFinanzasPublicasDF5 .impuestoValorAgregado ⟨1999, 5, 1⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ReformaDeLasFinanzasPublicas
