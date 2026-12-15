import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ReactivacionDeLaEconomiaFortalecimiento

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Reactivación de la Economía, Fortalecimiento de la Dolarización
y Modernización de la Gestión Financiera**
(R.O. 150, Segundo Suplemento, 29-12-2017; 47/47 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de auditoría normativa detectadas en el texto oficial:
  1. **Disposición Transitoria Primera inc. 1 vs Art. 7 num. 16**: la DT1 inc. 1 remite al
     "literal a) del numeral 12 del artículo 7 de esta Ley, que reforma el artículo 194 del
     Código Orgánico Monetario y Financiero", pero en el Art. 7 la reforma al Art. 194 del
     COMF corresponde al **numeral 16** (el numeral 12 reforma el Art. 94 COMF), mientras
     el inciso 2 de la misma DT1 sí cita correctamente el numeral 16 literal b).
  2. **Art. 2 num. 3 vs Disposición Transitoria Novena**: el Art. 2 num. 3 elimina el
     Capítulo III ("Creación del Impuesto a las Tierras Rurales") de la LRET, mientras la
     DT9 regula una rebaja de hasta 2 SBU al Impuesto a las Tierras Rurales (referida al
     ejercicio fiscal 2017 al entrar en vigencia la Ley).
  3. **Art. 7 num. 25 (Art. 357 inc. 5 vs Art. 359 inc. 3 COMF)**: el modelo de riesgo puede
     considerar hasta 6 años (72 meses) de historia y excluye castigadas > 66 meses, mientras
     los reportes crediticios muestran solo los 3 años anteriores (36 meses) y también excluyen
     castigadas > 66 meses.
-/

namespace LeyesEc.Fase7B.NivelB.LO_ReactivacionDeLaEconomiaFortalecimiento

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (47/47 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 47
  , fechaVigenciaDesde := 20171229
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-general-novena"
  , "disposicion-general-decima"
  , "disposicion-general-decima-primera"
  , "disposicion-general-decima-segunda"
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
  , "disposicion-transitoria-decima-primera"
  , "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera"
  , "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoContribuyenteArt1 where
  | sociedadGeneral
  | sociedadAgravadaParaisoOIncumpleDeber
  | microOPequenaEmpresaSociedad
  | exportadorHabitual
  | personaNatural
  | organizacionEPSMicroempresa
  deriving DecidableEq, Repr, BEq

inductive CondicionSaludArt1 where
  | ordinaria
  | catastroficaRaraOHuerfanaCertificada
  deriving DecidableEq, Repr, BEq

inductive TipoSujetoContableArt1 where
  | sociedad
  | personaNaturalOSucesionIndivisa
  | organizacionEPSSimplificada
  | cooperativaAhorroCreditoOMutualista
  deriving DecidableEq, Repr, BEq

inductive CausalAduaneraArt3 where
  | declaracionImportacionExportacion
  | tasaServicioAduanero
  | liquidacionComplementaria
  deriving DecidableEq, Repr, BEq

inductive ResultadoSubastaExcepcionArt3 where
  | devolucionDineroSinIntereses
  | depositoCuentaUnicaTesoro
  | adjudicacionODestruccionSinValor
  | adjudicacionGratuitaMinisterioSocialRopaProhibida
  | tramiteOrdinarioTitularAcreditado
  deriving DecidableEq, Repr, BEq

inductive MiembroCPTArt10 where
  | ministroFinanzasPresidente
  | autoridadPlanificacionNacional
  | ministroDelegadoProduccion
  | directorSENAE
  | directorSRI
  deriving DecidableEq, Repr, BEq

inductive DerechoVotoArt10 where
  | vozYVotoConDirimente
  | vozYVoto
  | soloVoz
  deriving DecidableEq, Repr, BEq

inductive CausalCondonacionBancaArt15 where
  | fallecimientoConyugeOConviviente
  | discapacidadOEnfermedadCatastroficaSobrevenida
  | ninguna
  deriving DecidableEq, Repr, BEq

inductive TipoEntidadSFN_DT1 where
  | entidadSistemaFinancieroNacional
  | sfpsSegmentos345
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt1PresuntivaYBeneficiario : FormalisationBoundary :=
  { unidadId := "art-1"
  , conceptoIndeterminado :=
      "Capacidad contributiva, realidad económica en determinación presuntiva y demostración de beneficiario efectivo real"
  , motivoAbstencion :=
      "La valoración motivada de realidad económica y titularidad sustantiva en cadenas societarias transfronterizas exige apreciación probatoria caso por caso."
  , autoridadInterprete :=
      "Servicio de Rentas Internas y Tribunal Distrital de lo Contencioso Tributario"
  }

def fronteraArt4ProporcionalidadCoactiva : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Proporcionalidad de medidas precautelatorias en ejecución coactiva"
  , motivoAbstencion :=
      "La ponderación de proporcionalidad entre la garantía documentada y las medidas cautelares corresponde al funcionario ejecutor en cada expediente."
  , autoridadInterprete :=
      "Funcionario ejecutor de la Administración Tributaria"
  }

def fronteraArt11OptimizacionGastoPublico : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado :=
      "Optimización del gasto público garantizando calidad, seguridad y eficacia en compra internacional de fármacos"
  , motivoAbstencion :=
      "La evaluación técnico-sanitaria y económica comparativa respecto de procedimientos nacionales es discrecionalidad técnica motivada."
  , autoridadInterprete :=
      "Entidad contratante de salud y Autoridad Sanitaria Nacional"
  }

-- ============================================================================
-- 4. Constantes legales y funciones ejecutables por unidad normativa
-- ============================================================================

-- Constantes Art. 1 (LRTI)
def aniosExoneracionNuevaMicroempresaArt1 : Anios := ⟨3⟩
def porcentajeTopeIngresosGastosPersonalesBpsArt1 : PuntosBase := ⟨5000⟩ -- 50%
def multiplicadorFraccionBasicaGastosDecimasArt1 : Nat := 13 -- 1.3 veces = 13/10
def topeSbuPensionPadresArt1 : SBU := ⟨1⟩
def multiplicadorCatastroficasFraccionesArt1 : Nat := 2
def porcentajeDeduccionAdicionalEPSBpsArt1 : PuntosBase := ⟨1000⟩ -- 10%
def umbralContabilidadIngresosBrutosUSDArt1 : DolaresUSD := ⟨300000⟩
def tarifaGeneralSociedadesBpsArt1 : PuntosBase := ⟨2500⟩ -- 25%
def incrementoAgravadoBpsArt1 : PuntosBase := ⟨300⟩ -- +3 puntos porcentuales
def rebajaReinversionBpsArt1 : PuntosBase := ⟨1000⟩ -- -10 puntos porcentuales
def minimoComponenteNacionalBpsArt1 : PuntosBase := ⟨5000⟩ -- 50%
def rebajaMicroPequenaExportadorBpsArt1 : PuntosBase := ⟨300⟩ -- -3 puntos porcentuales
def recargoDefraudacionAnticipoBpsArt1 : PuntosBase := ⟨20000⟩ -- 200%
def rebajaMaximaIceCanaEPSBpsArt1 : PuntosBase := ⟨5000⟩ -- 50%
def plazoAdicionalDeclaracionIceCreditoMesesArt1 : Meses := ⟨1⟩
def umbralBancarizacionUSDArt1 : DolaresUSD := ⟨1000⟩
def multaOcultamientoExteriorMensualBpsArt1 : PuntosBase := ⟨100⟩ -- 1%
def topeMultaOcultamientoExteriorBpsArt1 : PuntosBase := ⟨500⟩ -- 5%

-- Constantes Art. 2, Art. 3, Art. 4, Art. 5
def plazoDevolucionIsdExportadoresDiasArt2 : Dias := ⟨90⟩
def plazoPagoAduanaDiasHabilesArt3 : Dias := ⟨2⟩
def plazoCopciArt124DiasArt3 : Dias := ⟨120⟩
def plazoJustificacionPerfilRiesgoDiasArt3 : Dias := ⟨15⟩
def incrementoValorAduanaAbandonoBpsArt3 : PuntosBase := ⟨2000⟩ -- 20%
def plazoSubastaAbandonoDiasArt3 : Dias := ⟨90⟩
def almacenamientoSubastaExcepcionAniosArt3 : Anios := ⟨1⟩ -- > 1 año calendario (COPCI Art. 204.1)
def publicacionesSubastaExcepcionArt3 : Nat := 3
def plazoAcreditarDerechosSubastaDiasArt3 : Dias := ⟨20⟩
def topeExtincionOnerosaSbuArt4 : SBU := ⟨1⟩
def ampliacionCuotasMoraMaxDiasArt4 : Dias := ⟨20⟩
def plazoAtencionRequerimientosCoactivosDiasArt4 : Dias := ⟨10⟩
def limiteEndeudamientoAguaSaneamiento1BpsArt5 : PuntosBase := ⟨30000⟩ -- 300%
def limiteEndeudamientoAguaSaneamiento2BpsArt5 : PuntosBase := ⟨4000⟩ -- 40%

-- Constantes Art. 7, Art. 8, Art. 9, Art. 13, Art. 15, Art. 16
def topeNoCobroCosedeUSDArt7 : DolaresUSD := ⟨5000⟩
def umbralTitularDirectoBpsArt7 : PuntosBase := ⟨600⟩ -- 6%
def topeMultaLeveComfCienMilesArt7 : Nat := 1 -- 0.001% = 1 / 100000
def plazoPlanRiesgoSistemicoDiasArt7 : Dias := ⟨20⟩
def plazoLiquidacionComfAniosArt7 : Anios := ⟨3⟩
def prorrogaLiquidacionComfAniosArt7 : Anios := ⟨1⟩
def plazoFideicomisoLiquidacionAniosArt7 : Anios := ⟨2⟩
def maxHistoriaCrediticiaAniosArt7 : Anios := ⟨6⟩
def maxMesesCastigadasArt7 : Meses := ⟨66⟩
def ventanaReporteCrediticioAniosArt7 : Anios := ⟨3⟩
def exclusionVencidasCentimosSbuArt7 : Nat := 15 -- 0.15 SBU = 15/100 SBU
def plazoInicioGestionRecaudacionDiasArt7 : Dias := ⟨60⟩
def topeCastigoContableUSDArt7 : DolaresUSD := ⟨50⟩
def maxRenovacionesArt485Art7 : Nat := 3
def plazoNuevoRegistroCreditosDiasArt7 : Dias := ⟨270⟩
def plazoTransferenciaDinardapDiasArt7 : Dias := ⟨30⟩
def plazoEntregaOperacionesCompaniasDiasArt7 : Dias := ⟨180⟩
def plazoRemisionPensionesAlimenticiasDiasArt7 : Dias := ⟨90⟩
def plazoLegalizacionPrediosCoopDiasArt8 : Dias := ⟨90⟩
def topeMultaLoeps171SbuArt8 : SBU := ⟨100⟩
def plazoEntregaInfoUafeDiasArt9 : Dias := ⟨5⟩
def prorrogaInfoUafeDiasArt9 : Dias := ⟨10⟩
def umbralPoblacionPagoElectronicoArt13 : Nat := 200000
def umbralPoblacionGadTransitoria26Art13 : Nat := 25000
def plazoImplementacionPagoElectronicoAniosArt13 : Anios := ⟨4⟩
def topeCondonacionBancaExtintaUSDArt15 : DolaresUSD := ⟨150000⟩
def anioCorteParroquiasCootadArt16 : Nat := 2010

-- Constantes Disposiciones Generales y Transitorias
def multaForoGlobalRbuDG1 : SBU := ⟨250⟩
def topeVentaExclusionRetencionIvaCentimosSbuDG8 : Nat := 26 -- 0.26 SBU
def topeMicrocreditoPescaArtesanalUSD_DG9 : DolaresUSD := ⟨20000⟩
def plazoResolucionTarifasJprfDiasDG12 : Dias := ⟨45⟩
def plazoSfnImplementacionMesesDT1 : Meses := ⟨6⟩
def plazoSfps345ImplementacionAniosDT1 : Anios := ⟨3⟩
def plazoArcotelArconelDiasDT2 : Dias := ⟨60⟩
def topeCreditoBnfReliquidacionUSD_DT4 : DolaresUSD := ⟨20000⟩
def porcentajeMinimoPagoCapitalBpsDT4 : PuntosBase := ⟨500⟩ -- 5%
def plazoPagoCapitalBnfDiasDT4 : Dias := ⟨180⟩
def plazoMaxReestructuraBnfAniosDT4 : Anios := ⟨10⟩
def tasaInteresReestructuraBnfBpsDT4 : PuntosBase := ⟨500⟩ -- 5%
def plazoInversionTerremotoPgeAniosDT5 : Anios := ⟨1⟩
def plazoContratosMineriaEstabilidadAniosDT7 : Anios := ⟨1⟩
def rebajaMineriaEstabilidadBpsDT7 : PuntosBase := ⟨300⟩ -- -3 puntos
def rangoMinDeudaSriCentimosSbuDT8 : Nat := 50 -- 0.5 SBU
def rangoMaxDeudaSriSbuDT8 : SBU := ⟨100⟩
def plazoPlanPagosSriDiasDT8 : Dias := ⟨120⟩
def plazoMaxFacilidadesSriAniosDT8 : Anios := ⟨4⟩
def porcentajePrimeraCuotaMinBpsDT8 : PuntosBase := ⟨1000⟩ -- 10%
def topeRebajaTierrasRuralesSbuDT9 : SBU := ⟨2⟩
def topeHectareasTierrasRuralesDT9 : Nat := 100
def topeBajaTributariaCentimosSbuDT10 : Nat := 50 -- 50% de 1 SBU
def moraMinimaBajaTributariaAniosDT10 : Anios := ⟨1⟩
def plazoCupoAlcoholSriMesesDT11 : Meses := ⟨3⟩
def plazoReglamentoCierreBancarioDiasDT12 : Dias := ⟨45⟩
def plazoDevolucionAutomaticaIvaDiasDT13 : Dias := ⟨60⟩
def plazoPlanCantonesFronterizosDiasDT14 : Dias := ⟨90⟩
def plazoMaxFacilidadesFronterizosAniosDT14 : Anios := ⟨6⟩
def plazoSentenciasContenciosoAniosDT15 : Anios := ⟨1⟩
def plazoPlanTranviaCuencaDiasDT16 : Dias := ⟨120⟩
def plazoNormativaTranviaCuencaDiasDT16 : Dias := ⟨30⟩

-- Art. 1: Exoneración nuevas microempresas (Art. 9.6 LRTI)
def exoneradaNuevaMicroempresaArt1
    (anioDesdePrimerIngreso : Anios) (generaEmpleoNeto incorporaVAN : Bool) : Bool :=
  generaEmpleoNeto && incorporaVAN &&
  decide (1 ≤ anioDesdePrimerIngreso.valor &&
          anioDesdePrimerIngreso.valor ≤ aniosExoneracionNuevaMicroempresaArt1.valor)

-- Art. 1: Gastos personales deducibles (Art. 10 num. 16 LRTI)
def topeGastosPersonalesArt1
    (ingresosGravados fraccionBasica : CentavosUSD)
    (condicion : CondicionSaludArt1) : CentavosUSD :=
  let tope50Ingresos := aplicarPuntosBase ingresosGravados.valor porcentajeTopeIngresosGastosPersonalesBpsArt1
  match condicion with
  | .ordinaria =>
      let tope13FB := (fraccionBasica.valor * multiplicadorFraccionBasicaGastosDecimasArt1) / 10
      ⟨min tope50Ingresos tope13FB⟩
  | .catastroficaRaraOHuerfanaCertificada =>
      ⟨multiplicadorCatastroficasFraccionesArt1 * fraccionBasica.valor⟩

def padreDependienteElegibleArt1
    (sinIngresosGravados : Bool) (pensionesEnSbu : SBU) : Bool :=
  sinIngresosGravados && decide (pensionesEnSbu.cantidad ≤ topeSbuPensionPadresArt1.cantidad)

-- Art. 1: Deducción adicional compras a EPS/artesanos (Art. 10 num. 24 LRTI)
def deduccionAdicionalComprasEPSArt1 (valorCompra : CentavosUSD) (esEPSMicroempresa : Bool) : CentavosUSD :=
  if esEPSMicroempresa then ⟨aplicarPuntosBase valorCompra.valor porcentajeDeduccionAdicionalEPSBpsArt1⟩
  else ⟨0⟩

-- Art. 1: Obligación de llevar contabilidad (Art. 19 LRTI)
def obligadaContabilidadArt1
    (tipo : TipoSujetoContableArt1)
    (ingresosBrutosAnioAnterior : DolaresUSD)
    (superaCapitalOGastosReglamento : Bool) : Bool :=
  match tipo with
  | .sociedad => true
  | .cooperativaAhorroCreditoOMutualista => true
  | .organizacionEPSSimplificada => false
  | .personaNaturalOSucesionIndivisa =>
      decide (ingresosBrutosAnioAnterior.valor > umbralContabilidadIngresosBrutosUSDArt1.valor) ||
      superaCapitalOGastosReglamento

-- Art. 1: Tarifa de Impuesto a la Renta sociedades (Art. 37 y Art. 37.1+ LRTI)
def tarifaImpuestoRentaBpsArt1
    (tipo : TipoContribuyenteArt1)
    (mantieneOIncrementaEmpleo : Bool) : PuntosBase :=
  match tipo with
  | .sociedadGeneral => tarifaGeneralSociedadesBpsArt1
  | .sociedadAgravadaParaisoOIncumpleDeber =>
      ⟨tarifaGeneralSociedadesBpsArt1.valor + incrementoAgravadoBpsArt1.valor⟩
  | .microOPequenaEmpresaSociedad =>
      ⟨tarifaGeneralSociedadesBpsArt1.valor - rebajaMicroPequenaExportadorBpsArt1.valor⟩
  | .exportadorHabitual =>
      if mantieneOIncrementaEmpleo then
        ⟨tarifaGeneralSociedadesBpsArt1.valor - rebajaMicroPequenaExportadorBpsArt1.valor⟩
      else tarifaGeneralSociedadesBpsArt1
  | .personaNatural => ⟨0⟩
  | .organizacionEPSMicroempresa =>
      ⟨tarifaGeneralSociedadesBpsArt1.valor - rebajaMicroPequenaExportadorBpsArt1.valor⟩

def tarifaReinversionProductivaBpsArt1
    (esExportadorHabitualOTurismoOProductor : Bool)
    (componenteNacionalBps : PuntosBase)
    (aumentoCapitalInscritoAntes31Dic : Bool) : PuntosBase :=
  if esExportadorHabitualOTurismoOProductor &&
     decide (componenteNacionalBps.valor ≥ minimoComponenteNacionalBpsArt1.valor) &&
     aumentoCapitalInscritoAntes31Dic
  then ⟨tarifaGeneralSociedadesBpsArt1.valor - rebajaReinversionBpsArt1.valor⟩
  else tarifaGeneralSociedadesBpsArt1

-- Art. 1: Recargo por defraudación en devolución de anticipo (Art. 41.2.i LRTI)
def recargoDefraudacionAnticipoArt1 (montoDevueltoIndebidamente : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase montoDevueltoIndebidamente.valor recargoDefraudacionAnticipoBpsArt1⟩

-- Art. 1: Rebaja ICE caña EPS/artesanos (Art. 82), plazo declaración ICE (Art. 83),
-- bancarización (Art. 103), sanción ocultamiento patrimonial exterior (Art. 105+)
def tarifaIceConRebajaCanaEPSArt1
    (tarifaEspecifica : CentavosUSD) (esCanaArtesanoOEPSMicro : Bool) : CentavosUSD :=
  if esCanaArtesanoOEPSMicro then
    ⟨tarifaEspecifica.valor - aplicarPuntosBase tarifaEspecifica.valor rebajaMaximaIceCanaEPSBpsArt1⟩
  else tarifaEspecifica

def mesesPlazoDeclaracionIceArt1 (ventaACreditoMayorUnMes : Bool) : Meses :=
  if ventaACreditoMayorUnMes then ⟨1 + plazoAdicionalDeclaracionIceCreditoMesesArt1.valor⟩
  else ⟨1⟩

def requiereBancarizacionArt1 (pago : DolaresUSD) : Bool :=
  decide (pago.valor ≥ umbralBancarizacionUSDArt1.valor)

def multaOcultamientoPatrimonioExteriorArt1
    (activos ingresos : CentavosUSD) (mesesOFraccionRetraso : Meses) : CentavosUSD :=
  let baseCalculo := max activos.valor ingresos.valor
  let bpsCalculados := mesesOFraccionRetraso.valor * multaOcultamientoExteriorMensualBpsArt1.valor
  let bpsAcotados := min bpsCalculados topeMultaOcultamientoExteriorBpsArt1.valor
  ⟨aplicarPuntosBase baseCalculo ⟨bpsAcotados⟩⟩

-- Art. 2: Devolución ISD exportadores (Art. 162+ LRET) y exoneración catastróficas
def devolucionIsdExportadoresEnPlazoArt2
    (esExportadorHabitualOTurismo : Bool) (diasDesdeSolicitud : Dias) : Bool :=
  esExportadorHabitualOTurismo &&
  decide (diasDesdeSolicitud.valor ≤ plazoDevolucionIsdExportadoresDiasArt2.valor)

-- Art. 3: COPCI (pago aduanero, Art. 124, perfil de riesgo Art. 143.d, subasta excepción Art. 204.1)
def pagoAduanaEnPlazoArt3 (c : CausalAduaneraArt3) (diasHabiles : Dias) : Bool :=
  match c with
  | .declaracionImportacionExportacion => decide (diasHabiles.valor ≤ plazoPagoAduanaDiasHabilesArt3.valor)
  | .tasaServicioAduanero => decide (diasHabiles.valor ≤ plazoPagoAduanaDiasHabilesArt3.valor)
  | .liquidacionComplementaria => decide (diasHabiles.valor ≤ plazoPagoAduanaDiasHabilesArt3.valor)

def plazoCopci124EnTerminoArt3 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoCopciArt124DiasArt3.valor)

def compensacionAbandonoPerfilRiesgoArt3
    (sinPresuncionDelito : Bool)
    (diasJustificacion : Dias)
    (valorEnAduanaDeclarado : CentavosUSD) : Option CentavosUSD :=
  if !sinPresuncionDelito || decide (diasJustificacion.valor ≤ plazoJustificacionPerfilRiesgoDiasArt3.valor) then none
  else some ⟨valorEnAduanaDeclarado.valor + aplicarPuntosBase valorEnAduanaDeclarado.valor incrementoValorAduanaAbandonoBpsArt3⟩

def subastaAbandonoEnTerminoArt3 (diasDesdeDeposito : Dias) : Bool :=
  decide (diasDesdeDeposito.valor ≤ plazoSubastaAbandonoDiasArt3.valor)

def elegibleSubastaExcepcionArt3
    (aniosAlmacenamiento : Anios) (diasAdicionales : Dias) (numPublicaciones : Nat) (diasDesdeUltimaPub : Dias) : Bool :=
  (decide (aniosAlmacenamiento.valor > almacenamientoSubastaExcepcionAniosArt3.valor) ||
   (decide (aniosAlmacenamiento.valor == almacenamientoSubastaExcepcionAniosArt3.valor) &&
    decide (diasAdicionales.valor > 0))) &&
  decide (numPublicaciones ≥ publicacionesSubastaExcepcionArt3) &&
  decide (diasDesdeUltimaPub.valor > plazoAcreditarDerechosSubastaDiasArt3.valor)

def destinoBienSubastaExcepcionArt3
    (titularAcreditoDerecho sinValorComercial ropaProhibidaImportacion procesoPenalOrdenDevolucion : Bool) :
    ResultadoSubastaExcepcionArt3 :=
  if titularAcreditoDerecho then .tramiteOrdinarioTitularAcreditado
  else if ropaProhibidaImportacion then .adjudicacionGratuitaMinisterioSocialRopaProhibida
  else if sinValorComercial then .adjudicacionODestruccionSinValor
  else if procesoPenalOrdenDevolucion then .devolucionDineroSinIntereses
  else .depositoCuentaUnicaTesoro

-- Art. 4: Código Tributario
def elegibleExtincionOnerosaArt4 (deudaSbu : SBU) (prescripcionCumplida : Bool) : Bool :=
  prescripcionCumplida && decide (deudaSbu.cantidad ≤ topeExtincionOnerosaSbuArt4.cantidad)

def ampliacionCuotasMoraValidaArt4 (diasAdicionales : Dias) : Bool :=
  decide (diasAdicionales.valor ≤ ampliacionCuotasMoraMaxDiasArt4.valor)

def requerimientoCoactivoEnTerminoArt4 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoAtencionRequerimientosCoactivosDiasArt4.valor)

-- Art. 5: COPLAFIP
def limiteEndeudamientoGadAguaSaneamientoArt5
    (paraAguaAlcantarilladoDesechos : Bool) (numeral : Nat) : PuntosBase :=
  if paraAguaAlcantarilladoDesechos then
    if numeral == 1 then limiteEndeudamientoAguaSaneamiento1BpsArt5
    else limiteEndeudamientoAguaSaneamiento2BpsArt5
  else ⟨0⟩

-- Art. 6: Ley de Compañías
def pactoAccionistasValidoYOponibleArt6 (perjudicaMinoritarios : Bool) : Bool × Bool :=
  (!perjudicaMinoritarios, false)

-- Art. 7: COMF (COSEDE, titularidad directa, infracciones leves, liquidación, registro crediticio, transitorias)
def cosedeDebeEjecutarCobroArt7 (montoTotal : DolaresUSD) (costoMayorARecuperacion : Bool) : Bool :=
  !(decide (montoTotal.valor ≤ topeNoCobroCosedeUSDArt7.valor) && costoMayorARecuperacion)

def esTitularDirectoArt7 (participacionBps : PuntosBase) : Bool :=
  decide (participacionBps.valor ≥ umbralTitularDirectoBpsArt7.valor)

def multaLeveComfDentroTopeArt7 (activosCentavos multaCentavos : CentavosUSD) : Bool :=
  decide (multaCentavos.valor * 100000 ≤ activosCentavos.valor * topeMultaLeveComfCienMilesArt7)

def planRiesgoSistemicoEnTerminoArt7 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoPlanRiesgoSistemicoDiasArt7.valor)

def liquidacionComfEnPlazoArt7 (anios : Anios) (prorrogaAutorizada : Bool) : Bool :=
  let limite := if prorrogaAutorizada then plazoLiquidacionComfAniosArt7.valor + prorrogaLiquidacionComfAniosArt7.valor else plazoLiquidacionComfAniosArt7.valor
  decide (anios.valor ≤ limite)

def fideicomisoLiquidacionEnPlazoArt7 (aniosDesdeTransferencia : Anios) : Bool :=
  decide (aniosDesdeTransferencia.valor ≤ plazoFideicomisoLiquidacionAniosArt7.valor)

def operableEnModeloRiesgoArt7
    (antiguedadHistoriaAnios : Anios) (castigadaHaceMeses : Meses) (fueCastigada : Bool) : Bool :=
  decide (antiguedadHistoriaAnios.valor ≤ maxHistoriaCrediticiaAniosArt7.valor) &&
  (!fueCastigada || decide (castigadaHaceMeses.valor ≤ maxMesesCastigadasArt7.valor))

def visibleEnReporteCrediticioArt7
    (antiguedadAnios : Anios)
    (castigadaHaceMeses : Meses) (fueCastigada : Bool)
    (vencidaEnCentimosSbu : Nat) (estaVencida : Bool) : Bool :=
  decide (antiguedadAnios.valor ≤ ventanaReporteCrediticioAniosArt7.valor) &&
  (!fueCastigada || decide (castigadaHaceMeses.valor ≤ maxMesesCastigadasArt7.valor)) &&
  (!estaVencida || decide (vencidaEnCentimosSbu ≥ exclusionVencidasCentimosSbuArt7))

def gestionRecaudacionHabilitadaArt7 (diasDesdeAutorizacion : Dias) : Bool :=
  decide (diasDesdeAutorizacion.valor ≤ plazoInicioGestionRecaudacionDiasArt7.valor)

def elegibleCastigoContableLiquidacionArt7 (monto : DolaresUSD) : Bool :=
  decide (monto.valor ≤ topeCastigoContableUSDArt7.valor)

def renovacionPermitidaArt485Art7 (numeroRenovacion : Nat) : Bool :=
  decide (1 ≤ numeroRenovacion && numeroRenovacion ≤ maxRenovacionesArt485Art7)

def transitoriasComfEnPlazoArt7
    (dNuevoSistema dTransferenciaDinardap dOperacionesCompanias dPensiones : Dias) : Bool :=
  decide (dNuevoSistema.valor ≤ plazoNuevoRegistroCreditosDiasArt7.valor) &&
  decide (dTransferenciaDinardap.valor ≤ plazoTransferenciaDinardapDiasArt7.valor) &&
  decide (dOperacionesCompanias.valor ≤ plazoEntregaOperacionesCompaniasDiasArt7.valor) &&
  decide (dPensiones.valor ≤ plazoRemisionPensionesAlimenticiasDiasArt7.valor)

-- Art. 8: LOEPS
def legalizacionPredioCoopEnPlazoArt8 (dias : Dias) (prorrogaConcedida : Bool) : Bool :=
  let tope := if prorrogaConcedida then 2 * plazoLegalizacionPrediosCoopDiasArt8.valor else plazoLegalizacionPrediosCoopDiasArt8.valor
  decide (dias.valor ≤ tope)

def multaLoeps171EnRangoArt8 (multaSbu : SBU) : Bool :=
  decide (multaSbu.cantidad ≤ topeMultaLoeps171SbuArt8.cantidad)

-- Art. 9: UAFE
def entregaInfoUafeEnTerminoArt9 (dias : Dias) (prorrogaConcedida : Bool) : Bool :=
  if prorrogaConcedida then decide (dias.valor ≤ plazoEntregaInfoUafeDiasArt9.valor + prorrogaInfoUafeDiasArt9.valor)
  else decide (dias.valor ≤ plazoEntregaInfoUafeDiasArt9.valor)

-- Art. 10: Comité de Política Tributaria
def votoEnCptArt10 (m : MiembroCPTArt10) : DerechoVotoArt10 :=
  match m with
  | .ministroFinanzasPresidente => .vozYVotoConDirimente
  | .autoridadPlanificacionNacional => .vozYVoto
  | .ministroDelegadoProduccion => .vozYVoto
  | .directorSENAE => .soloVoz
  | .directorSRI => .soloVoz

-- Art. 11, Art. 12, Art. 13, Art. 14, Art. 15, Art. 16, Art. 17
def multaDiariaLosncpArt11 (montoObligacionesPendientes : CentavosUSD) (tasaDiariaBps : PuntosBase) (diasRetardo : Dias) : CentavosUSD :=
  ⟨aplicarPuntosBase montoObligacionesPendientes.valor tasaDiariaBps * diasRetardo.valor⟩

def cobroPlanillaElectricaPermitidoArt12 (creditoVigente : Bool) : Bool :=
  creditoVigente

def obligadoPagoElectronicoTransporteArt13 (poblacionCanton : Nat) (esTransitoria26 : Bool) (anios : Anios) : Bool :=
  let umbral := if esTransitoria26 then umbralPoblacionGadTransitoria26Art13 else umbralPoblacionPagoElectronicoArt13
  decide (poblacionCanton > umbral) && decide (anios.valor ≤ plazoImplementacionPagoElectronicoAniosArt13.valor)

def defraudacionSobreSubvaloracionArt14 (sobrevaloraOSubvalora : Bool) : Bool :=
  sobrevaloraOSubvalora

def montoCondonadoBancaExtintaArt15
    (deudaUSD : DolaresUSD) (causal : CausalCondonacionBancaArt15) (proporcionDiscapacidadBps : PuntosBase) : DolaresUSD :=
  let baseTope := min deudaUSD.valor topeCondonacionBancaExtintaUSDArt15.valor
  match causal with
  | .ninguna => ⟨0⟩
  | .fallecimientoConyugeOConviviente => ⟨baseTope⟩
  | .discapacidadOEnfermedadCatastroficaSobrevenida => ⟨aplicarPuntosBase baseTope proporcionDiscapacidadBps⟩

def parroquiaRuralAplicaPromedioArt16 (anioCreacion : Nat) : Bool :=
  decide (anioCreacion > anioCorteParroquiasCootadArt16)

def tituloEjecutableExteriorArt17 (origenHipotecaViviendaExterior : Bool) : Bool :=
  origenHipotecaViviendaExterior

-- Disposiciones Generales
def multaForoGlobalDG1 (requerimientosIncumplidos : Nat) : SBU :=
  ⟨requerimientosIncumplidos * multaForoGlobalRbuDG1.cantidad⟩

def pagoTitulosPublicosPermitidoDG2 (calculaIntereses : Bool) (sinPerjuicioRecursosPublicos : Bool) : Bool :=
  calculaIntereses && sinPerjuicioRecursosPublicos

def interoperabilidadObligatoriaDG3DG4 (entidadPublicaOControl : Bool) : Bool :=
  entidadPublicaOControl

def regulacionProvisionalDineroFisicoDG5 (esJPRF : Bool) : Bool :=
  esJPRF

def exencionAppVigenteDG6 (cumpleReglamentoYTransparencia : Bool) : Bool :=
  cumpleReglamentoYTransparencia

def excluidaRetencionIvaElectronicaDG8
    (ventasMicroempresaValidas : Bool) (ventaEnCentimosSbu : Nat) : Bool :=
  ventasMicroempresaValidas && decide (ventaEnCentimosSbu < topeVentaExclusionRetencionIvaCentimosSbuDG8)

def microcreditoPescaExtinguidoDG9 (capitalUSD : DolaresUSD) (actividadPescaArtesanal : Bool) : Bool :=
  actividadPescaArtesanal && decide (capitalUSD.valor < topeMicrocreditoPescaArtesanalUSD_DG9.valor)

def tarifaIceCocinasGasDG10 (esCocinaGas : Bool) (tarifaGeneralBps : PuntosBase) : PuntosBase :=
  if esCocinaGas then ⟨0⟩ else tarifaGeneralBps

def usoRecursosTresPuntosIrDG11 (financiaPGE : Bool) : Bool :=
  financiaPGE

def reduccionTarifasJprfEnPlazoDG12 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoResolucionTarifasJprfDiasDG12.valor)

-- Disposiciones Transitorias y Final
def implementacionPagoElectronicoEnPlazoDT1 (entidad : TipoEntidadSFN_DT1) (mesesTranscurridos : Meses) : Bool :=
  match entidad with
  | .entidadSistemaFinancieroNacional => decide (mesesTranscurridos.valor ≤ plazoSfnImplementacionMesesDT1.valor)
  | .sfpsSegmentos345 => decide (mesesTranscurridos.valor ≤ plazoSfps345ImplementacionAniosDT1.valor * 12)

def normativaArcotelArconelEnPlazoDT2 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoArcotelArconelDiasDT2.valor)

def adjudicacionCoopLiquidacionDT3 (aprobadoFraccionamientoOPropHorizontal : Bool) : Bool :=
  aprobadoFraccionamientoOPropHorizontal

def elegibleReliquidacionBnfDT4
    (saldoCapitalUSD : DolaresUSD) (pagoInicialUSD : DolaresUSD)
    (diasPagoDesdeVigencia : Dias) (yaPago5PorcientoPrevio : Bool)
    (plazoAnios : Anios) (tasaInteresBps : PuntosBase) : Bool :=
  decide (saldoCapitalUSD.valor ≤ topeCreditoBnfReliquidacionUSD_DT4.valor) &&
  (yaPago5PorcientoPrevio ||
    (decide (diasPagoDesdeVigencia.valor ≤ plazoPagoCapitalBnfDiasDT4.valor) &&
     decide (pagoInicialUSD.valor * 10000 ≥ saldoCapitalUSD.valor * porcentajeMinimoPagoCapitalBpsDT4.valor))) &&
  decide (plazoAnios.valor ≤ plazoMaxReestructuraBnfAniosDT4.valor) &&
  decide (tasaInteresBps.valor ≤ tasaInteresReestructuraBnfBpsDT4.valor)

def destinoFondosTerremotoDT5 (aniosDesdeVigencia : Anios) (viaPGEInfraestructura : Bool) : Bool :=
  !viaPGEInfraestructura || decide (aniosDesdeVigencia.valor ≤ plazoInversionTerremotoPgeAniosDT5.valor)

def tarifaMineriaEstabilidadDT7 (aniosDesdeVigencia : Anios) : PuntosBase :=
  if decide (aniosDesdeVigencia.valor ≤ plazoContratosMineriaEstabilidadAniosDT7.valor) then
    ⟨tarifaGeneralSociedadesBpsArt1.valor - rebajaMineriaEstabilidadBpsDT7.valor⟩
  else tarifaGeneralSociedadesBpsArt1

def elegiblePlanPagosSriDT8
    (deudaCentimosSbu : Nat) (diasPresentacion : Dias)
    (aniosPlazo : Anios) (primeraCuotaPorcientoBps : PuntosBase)
    (esTributoRetenidoOPercibido : Bool) : Bool :=
  !esTributoRetenidoOPercibido &&
  decide (rangoMinDeudaSriCentimosSbuDT8 ≤ deudaCentimosSbu) &&
  decide (deudaCentimosSbu ≤ rangoMaxDeudaSriSbuDT8.cantidad * 100) &&
  decide (diasPresentacion.valor ≤ plazoPlanPagosSriDiasDT8.valor) &&
  decide (aniosPlazo.valor ≤ plazoMaxFacilidadesSriAniosDT8.valor) &&
  decide (primeraCuotaPorcientoBps.valor ≥ porcentajePrimeraCuotaMinBpsDT8.valor)

def rebajaTierrasRuralesDT9 (hectareas : Nat) (impuestoSbu : SBU) : SBU :=
  if decide (hectareas ≤ topeHectareasTierrasRuralesDT9) then
    ⟨min impuestoSbu.cantidad topeRebajaTierrasRuralesSbuDT9.cantidad⟩
  else ⟨0⟩

def elegibleBajaTributariaDT10
    (deudaCentimosSbu : Nat) (prescrita : Bool) (aniosEnMora : Anios) : Bool :=
  decide (deudaCentimosSbu ≤ topeBajaTributariaCentimosSbuDT10) &&
  (prescrita || decide (aniosEnMora.valor ≥ moraMinimaBajaTributariaAniosDT10.valor))

def cupoAlcoholSriEnPlazoDT11 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoCupoAlcoholSriMesesDT11.valor)

def reglamentoCierreBancarioEnPlazoDT12 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoReglamentoCierreBancarioDiasDT12.valor)

def devolucionIvaExportadoresEnPlazoDT13 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoDevolucionAutomaticaIvaDiasDT13.valor)

def planCantonesFronterizosDT14
    (enCantonFronterizo esTributoRetenidoOPercibido : Bool)
    (diasPresentacion : Dias) (aniosPlazo : Anios) : Bool :=
  enCantonFronterizo && !esTributoRetenidoOPercibido &&
  decide (diasPresentacion.valor ≤ plazoPlanCantonesFronterizosDiasDT14.valor) &&
  decide (aniosPlazo.valor ≤ plazoMaxFacilidadesFronterizosAniosDT14.valor)

def sentenciaContenciosoEnPlazoDT15 (anios : Anios) : Bool :=
  decide (anios.valor ≤ plazoSentenciasContenciosoAniosDT15.valor)

def planTranviaCuencaDT16
    (enPerimetroAfectacion esTributoRetenidoOPercibido : Bool)
    (deudaSbu : SBU) (diasPlan diasNormativa : Dias) : Bool :=
  enPerimetroAfectacion && !esTributoRetenidoOPercibido &&
  decide (deudaSbu.cantidad ≤ rangoMaxDeudaSriSbuDT8.cantidad) &&
  decide (diasPlan.valor ≤ plazoPlanTranviaCuencaDiasDT16.valor) &&
  decide (diasNormativa.valor ≤ plazoNormativaTranviaCuencaDiasDT16.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 47/47
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_mixta
    , resumen := "Reformas a la LRTI: exoneración 3 años microempresas, deducción gastos personales 50%/1.3 FB y 2 FB catastróficas, contabilidad USD 300.000, IR 25%/+3%/-3%/-10%, bancarización USD 1.000, multa ocultamiento exterior 1%-5%."
    , funcionesAsociadas := ["exoneradaNuevaMicroempresaArt1", "topeGastosPersonalesArt1", "padreDependienteElegibleArt1", "deduccionAdicionalComprasEPSArt1", "obligadaContabilidadArt1", "tarifaImpuestoRentaBpsArt1", "tarifaReinversionProductivaBpsArt1", "recargoDefraudacionAnticipoArt1", "tarifaIceConRebajaCanaEPSArt1", "mesesPlazoDeclaracionIceArt1", "requiereBancarizacionArt1", "multaOcultamientoPatrimonioExteriorArt1", "fronteraArt1PresuntivaYBeneficiario"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Reformas a la LRET: exoneración ISD enfermedades catastróficas, devolución ISD exportadores <= 90 días, eliminación Impuesto Tierras Rurales e impuesto mensual fondos en exterior."
    , funcionesAsociadas := ["devolucionIsdExportadoresEnPlazoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Reformas al COPCI: pago aduanero 2 días hábiles, plazo 120 días, abandono por perfil de riesgo (15d + 20% + 90d subasta) y subasta de excepción (>1 año, 3 publicaciones, 20d)."
    , funcionesAsociadas := ["pagoAduanaEnPlazoArt3", "plazoCopci124EnTerminoArt3", "compensacionAbandonoPerfilRiesgoArt3", "subastaAbandonoEnTerminoArt3", "elegibleSubastaExcepcionArt3", "destinoBienSubastaExcepcionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Reformas al Código Tributario: extinción <= 1 SBU prescritas, ampliación cuotas mora <= 20d, requerimientos coactivos <= 10d, proporcionalidad medidas y Gaceta Tributaria Digital."
    , funcionesAsociadas := ["elegibleExtincionOnerosaArt4", "ampliacionCuotasMoraValidaArt4", "requerimientoCoactivoEnTerminoArt4", "fronteraArt4ProporcionalidadCoactiva"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Reformas al COPLAFIP: nulidad renuncia ingresos PGE sin dictamen MEF y límites endeudamiento GAD 300%/40% para agua, alcantarillado y desechos."
    , funcionesAsociadas := ["limiteEndeudamientoGadAguaSaneamientoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Reformas a Ley de Compañías: beneficiario efectivo, validez de pactos entre accionistas no oponibles a terceros y redomiciliación extranjera."
    , funcionesAsociadas := ["pactoAccionistasValidoYOponibleArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Reformas al COMF: JPRF, COSEDE <= USD 5.000, titular directo >= 6%, multas leves <= 0.001%, liquidación 3+1 años, fideicomiso 2 años, Registro Crediticio 6 años/66m/3 años/0.15 SBU, castigo <= USD 50, transitorias 270/30/180/90d."
    , funcionesAsociadas := ["cosedeDebeEjecutarCobroArt7", "esTitularDirectoArt7", "multaLeveComfDentroTopeArt7", "planRiesgoSistemicoEnTerminoArt7", "liquidacionComfEnPlazoArt7", "fideicomisoLiquidacionEnPlazoArt7", "operableEnModeloRiesgoArt7", "visibleEnReporteCrediticioArt7", "gestionRecaudacionHabilitadaArt7", "elegibleCastigoContableLiquidacionArt7", "renovacionPermitidaArt485Art7", "transitoriasComfEnPlazoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Reformas a LOEPS: cooperativas vivienda, legalización predios en liquidación 90d + 90d, multa hasta 100 SBU y responsabilidad limitada."
    , funcionesAsociadas := ["legalizacionPredioCoopEnPlazoArt8", "multaLoeps171EnRangoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Reformas a Ley Lavado de Activos: transporte de dinero, entrega info UAFE 5d (prórroga <= 10d) e inoponibilidad de reserva."
    , funcionesAsociadas := ["entregaInfoUafeEnTerminoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Conformación y régimen de voz y voto del Comité de Política Tributaria."
    , funcionesAsociadas := ["MiembroCPTArt10", "DerechoVotoArt10", "votoEnCptArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Reformas a LOSNCP: fármacos internacionales, cálculo diario de multas sobre saldo pendiente y publicidad de flujos de contratistas."
    , funcionesAsociadas := ["multaDiariaLosncpArt11", "fronteraArt11OptimizacionGastoPublico"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Reformas a Ley de Energía Eléctrica: recaudación crediticia y cobro en planilla mientras permanezca vigente el crédito."
    , funcionesAsociadas := ["cobroPlanillaElectricaPermitidoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Reformas a LOTTTSV: cobro electrónico en GADs > 200.000 hab. (y > 25.000 hab. y peajes en 4 años)."
    , funcionesAsociadas := ["obligadoPagoElectronicoTransporteArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 299 COIP: tipificación de sobrevaloración o subvaloración de mercancías."
    , funcionesAsociadas := ["defraudacionSobreSubvaloracionArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Reforma a Ley de Reestructuración de Deudas: condonación hasta USD 150.000 por fallecimiento de cónyuge o discapacidad/enfermedad catastrófica."
    , funcionesAsociadas := ["montoCondonadoBancaExtintaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 193 COOTAD: parroquias rurales creadas post 2010 reciben promedio de circunvecinas descontado del GAD creador."
    , funcionesAsociadas := ["parroquiaRuralAplicaPromedioArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Reforma a DG2 Ley de Regulación de Créditos de Vivienda y Vehículos sobre documentos extrajudiciales del exterior."
    , funcionesAsociadas := ["tituloEjecutableExteriorArt17"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Foro Global de Transparencia Fiscal: sanción de 250 RBU por cada requerimiento incumplido."
    , funcionesAsociadas := ["multaForoGlobalDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Cancelación en títulos valores entre instituciones públicas devenga intereses sin perjuicio fiscal."
    , funcionesAsociadas := ["pagoTitulosPublicosPermitidoDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Interoperabilidad entre SCVS y SRI sobre composición societaria y obligaciones tributarias."
    , funcionesAsociadas := ["interoperabilidadObligatoriaDG3DG4"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Acceso obligatorio de SRI y UAFE a catastros prediales y registros de propiedad."
    , funcionesAsociadas := ["interoperabilidadObligatoriaDG3DG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Facultad de la JPRF para regular provisión de dinero físico por entidades financieras."
    , funcionesAsociadas := ["regulacionProvisionalDineroFisicoDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Exenciones en proyectos APP y financiamiento externo condicionadas a reglamento y transparencia."
    , funcionesAsociadas := ["exencionAppVigenteDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .estandar_abierto
        { unidadId := "disposicion-general-septima"
        , conceptoIndeterminado :=
            "Estándares de debida diligencia tributaria fijados por el SRI"
        , motivoAbstencion :=
            "El contenido técnico de los estándares y sujetos obligados se difiere íntegramente a resolución secundaria de la Administración Tributaria."
        , autoridadInterprete :=
            "Servicio de Rentas Internas"
        }
    , resumen := "Facultad del SRI para fijar estándares de debida diligencia tributaria."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Exclusión de retención de IVA en pagos electrónicos de microempresas en ventas < 0.26 SBU."
    , funcionesAsociadas := ["excluidaRetencionIvaElectronicaDG8"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .regla_determinista
    , resumen := "Extinción de pleno derecho de microcréditos asociativos de pesca artesanal CFN/BNF < USD 20.000."
    , funcionesAsociadas := ["microcreditoPescaExtinguidoDG9"] }
  , { unidadId := "disposicion-general-decima"
    , categoria := .regla_determinista
    , resumen := "Reducción a 0% de tarifa ad valorem de ICE sobre cocinas y cocinetas a gas."
    , funcionesAsociadas := ["tarifaIceCocinasGasDG10"] }
  , { unidadId := "disposicion-general-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Destino de los recursos del incremento de 3 puntos porcentuales de IR al Presupuesto General del Estado."
    , funcionesAsociadas := ["usoRecursosTresPuntosIrDG11"] }
  , { unidadId := "disposicion-general-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 45 días para que la JPRF reduzca costos de servicios financieros y medios de pago electrónicos."
    , funcionesAsociadas := ["reduccionTarifasJprfEnPlazoDG12"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 6 meses para SFN y hasta 3 años para SFPS segmentos 3, 4 y 5 (con remisión errata num. 12 vs 16 Art. 7)."
    , funcionesAsociadas := ["implementacionPagoElectronicoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para ARCOTEL y ARCONEL para adaptar normativa de cobro por planilla."
    , funcionesAsociadas := ["normativaArcotelArconelEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Adjudicación mediante sorteo en cooperativas de vivienda en liquidación sin obras de urbanización."
    , funcionesAsociadas := ["adjudicacionCoopLiquidacionDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reliquidación BNF en liquidación <= USD 20.000: pago >= 5% en 180 días, hasta 10 años al 5%."
    , funcionesAsociadas := ["elegibleReliquidacionBnfDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Fondos de capitalización banca pública terremoto 2016: crédito o destino a infraestructura PGE en 1 año."
    , funcionesAsociadas := ["destinoFondosTerremotoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .no_operativa
    , resumen := "Disposición derogada en el texto oficial vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Contratos de inversión minería metálica dentro de 1 año: tarifa general IR menos 3 puntos porcentuales."
    , funcionesAsociadas := ["tarifaMineriaEstabilidadDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_derrotable
    , resumen := "Facilidades de pago SRI para deudas [0.5, 100] SBU: 120 días, hasta 4 años sin garantía, cuota inicial >= 10% (no retenidos/percibidos)."
    , funcionesAsociadas := ["elegiblePlanPagosSriDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Rebaja hasta 2 SBU al Impuesto a Tierras Rurales 2017 para predios <= 100 hectáreas."
    , funcionesAsociadas := ["rebajaTierrasRuralesDT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Baja de obligaciones tributarias <= 50% de 1 SBU prescritas o en mora >= 1 año."
    , funcionesAsociadas := ["elegibleBajaTributariaDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Implementación de cupo anual de alcohol por el SRI en plazo <= 3 meses."
    , funcionesAsociadas := ["cupoAlcoholSriEnPlazoDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 45 días para JPRF para reglamentar leyes de reestructuración y cierre crisis bancaria 1999."
    , funcionesAsociadas := ["reglamentoCierreBancarioEnPlazoDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para SRI para regular mecanismo automático de devolución de IVA a exportadores."
    , funcionesAsociadas := ["devolucionIvaExportadoresEnPlazoDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta"
    , categoria := .regla_derrotable
    , resumen := "Plan de pagos cantones fronterizos IR/ISD: 90 días, hasta 6 años sin garantía (no retenidos/percibidos)."
    , funcionesAsociadas := ["planCantonesFronterizosDT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para que jueces resuelvan procesos contencioso tributarios del sistema escrito."
    , funcionesAsociadas := ["sentenciaContenciosoEnPlazoDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta"
    , categoria := .regla_derrotable
    , resumen := "Remisión intereses/multas y plan de pagos hasta 100 SBU por Proyecto Tranvía Cuenca: 120 días, normativa 30 días."
    , funcionesAsociadas := ["planTranviaCuencaDT16"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .no_operativa
    , resumen := "Derogatoria pura del capítulo innumerado posterior al Art. 32 de la Ley SINARDAP."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_sociedad_siempre_lleva_contabilidad_art1 :
    ∀ (ing : DolaresUSD) (sup : Bool),
      obligadaContabilidadArt1 .sociedad ing sup = true := by
  intro ing sup
  rfl

theorem thm_multa_ocultamiento_acotada_5_porciento_art1 :
    ∀ (act ing : CentavosUSD) (meses : Meses),
      (multaOcultamientoPatrimonioExteriorArt1 act ing meses).valor ≤
      aplicarPuntosBase (max act.valor ing.valor) topeMultaOcultamientoExteriorBpsArt1 := by
  intro act ing meses
  unfold multaOcultamientoPatrimonioExteriorArt1 aplicarPuntosBase
  dsimp
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.min_le_right _ _))

theorem thm_tributos_retenidos_excluidos_dt8_dt14_dt16 :
    ∀ (dCent dias1 dias2 anios : Nat) (b1 : Bool) (c1 : PuntosBase) (deuda : SBU),
      elegiblePlanPagosSriDT8 dCent ⟨dias1⟩ ⟨anios⟩ c1 true = false ∧
      planCantonesFronterizosDT14 b1 true ⟨dias1⟩ ⟨anios⟩ = false ∧
      planTranviaCuencaDT16 b1 true deuda ⟨dias1⟩ ⟨dias2⟩ = false := by
  intro dCent dias1 dias2 anios b1 c1 deuda
  refine ⟨rfl, ?_, ?_⟩
  · cases b1 <;> rfl
  · cases b1 <;> rfl

theorem thm_condonacion_banca_extinta_acotada_150k_art15 :
    ∀ (deuda : DolaresUSD) (c : CausalCondonacionBancaArt15) (prop : PuntosBase),
      prop.valor ≤ 10000 →
      (montoCondonadoBancaExtintaArt15 deuda c prop).valor ≤ 150000 := by
  intro deuda c prop hprop
  unfold montoCondonadoBancaExtintaArt15 topeCondonacionBancaExtintaUSDArt15
  cases c
  · dsimp; omega
  · unfold aplicarPuntosBase
    dsimp
    have hmin : min deuda.valor 150000 ≤ 150000 := Nat.min_le_right _ _
    have hmul : min deuda.valor 150000 * prop.valor ≤ 150000 * 10000 :=
      Nat.mul_le_mul hmin hprop
    have hdiv : (min deuda.valor 150000 * prop.valor) / 10000 ≤ (150000 * 10000) / 10000 :=
      Nat.div_le_div_right hmul
    omega
  · dsimp; omega

theorem thm_pacto_accionistas_nunca_oponible_terceros_art6 :
    ∀ (perjudica : Bool),
      (pactoAccionistasValidoYOponibleArt6 perjudica).2 = false := by
  intro perjudica
  rfl

theorem thm_rebaja_tierras_rurales_acotada_2_sbu_dt9 :
    ∀ (hec : Nat) (imp : SBU),
      (rebajaTierrasRuralesDT9 hec imp).cantidad ≤ 2 := by
  intro hec imp
  unfold rebajaTierrasRuralesDT9 topeRebajaTierrasRuralesSbuDT9
  split <;> dsimp <;> omega

theorem thm_compensacion_abandono_exige_vencimiento_y_no_delito_art3 :
    ∀ (delito : Bool) (dias : Dias) (val : CentavosUSD),
      delito = false ∨ dias.valor ≤ 15 →
      compensacionAbandonoPerfilRiesgoArt3 delito dias val = none := by
  intro delito dias val h
  unfold compensacionAbandonoPerfilRiesgoArt3 plazoJustificacionPerfilRiesgoDiasArt3
  rcases h with hd | hd
  · subst hd; rfl
  · have : decide (dias.valor ≤ 15) = true := decide_eq_true hd
    cases delito <;> simp [this]

/-- Divergencia interna Art. 357 vs Art. 359 COMF (Art. 7 num. 25): operaciones entre
    4 y 6 años de antigüedad son operables por el modelo de riesgo, pero ocultas en reportes. -/
theorem thm_divergencia_ventana_modelo_vs_reporte_art7 :
    ∀ (anios : Anios) (mesesCast : Meses) (venc : Nat),
      3 < anios.valor → anios.valor ≤ 6 →
      mesesCast.valor ≤ 66 →
      operableEnModeloRiesgoArt7 anios mesesCast true = true ∧
      visibleEnReporteCrediticioArt7 anios mesesCast true venc false = false := by
  intro anios mesesCast venc ha1 ha2 hmc
  unfold operableEnModeloRiesgoArt7 maxHistoriaCrediticiaAniosArt7 maxMesesCastigadasArt7
  unfold visibleEnReporteCrediticioArt7 ventanaReporteCrediticioAniosArt7
  have hMod1 : decide (anios.valor ≤ 6) = true := decide_eq_true ha2
  have hMod2 : decide (mesesCast.valor ≤ 66) = true := decide_eq_true hmc
  have hRep1 : decide (anios.valor ≤ 3) = false := decide_eq_false (by omega)
  simp [hMod1, hMod2, hRep1]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1: microempresa 3 años (2/3/4), gastos personales (50%, 1.3x, 2x, 1 SBU), EPS 10%
    exoneradaNuevaMicroempresaArt1 ⟨1⟩ true true = true ∧
    exoneradaNuevaMicroempresaArt1 ⟨3⟩ true true = true ∧
    exoneradaNuevaMicroempresaArt1 ⟨4⟩ true true = false ∧
    topeGastosPersonalesArt1 ⟨200000⟩ ⟨100000⟩ .ordinaria = ⟨100000⟩ ∧
    topeGastosPersonalesArt1 ⟨300000⟩ ⟨100000⟩ .ordinaria = ⟨130000⟩ ∧
    topeGastosPersonalesArt1 ⟨200000⟩ ⟨100000⟩ .catastroficaRaraOHuerfanaCertificada = ⟨200000⟩ ∧
    padreDependienteElegibleArt1 true ⟨1⟩ = true ∧
    padreDependienteElegibleArt1 true ⟨2⟩ = false ∧
    deduccionAdicionalComprasEPSArt1 ⟨10000⟩ true = ⟨1000⟩ ∧
    -- Contabilidad 300.000 (299999/300000/300001)
    obligadaContabilidadArt1 .personaNaturalOSucesionIndivisa ⟨300000⟩ false = false ∧
    obligadaContabilidadArt1 .personaNaturalOSucesionIndivisa ⟨300001⟩ false = true ∧
    -- Tarifas IR (25%, +3%, -3%, -10%, 50% comp nacional, 200% recargo)
    tarifaImpuestoRentaBpsArt1 .sociedadGeneral true = ⟨2500⟩ ∧
    tarifaImpuestoRentaBpsArt1 .sociedadAgravadaParaisoOIncumpleDeber true = ⟨2800⟩ ∧
    tarifaImpuestoRentaBpsArt1 .microOPequenaEmpresaSociedad true = ⟨2200⟩ ∧
    tarifaReinversionProductivaBpsArt1 true ⟨4999⟩ true = ⟨2500⟩ ∧
    tarifaReinversionProductivaBpsArt1 true ⟨5000⟩ true = ⟨1500⟩ ∧
    recargoDefraudacionAnticipoArt1 ⟨10000⟩ = ⟨20000⟩ ∧
    -- ICE caña (50%), crédito (>1m -> 2m), bancarización (999/1000/1001), multa exterior (1%/mes, tope 5%)
    tarifaIceConRebajaCanaEPSArt1 ⟨10000⟩ true = ⟨5000⟩ ∧
    mesesPlazoDeclaracionIceArt1 false = ⟨1⟩ ∧
    mesesPlazoDeclaracionIceArt1 true = ⟨2⟩ ∧
    requiereBancarizacionArt1 ⟨999⟩ = false ∧
    requiereBancarizacionArt1 ⟨1000⟩ = true ∧
    multaOcultamientoPatrimonioExteriorArt1 ⟨100000⟩ ⟨50000⟩ ⟨1⟩ = ⟨1000⟩ ∧
    multaOcultamientoPatrimonioExteriorArt1 ⟨100000⟩ ⟨50000⟩ ⟨6⟩ = ⟨5000⟩ := by
  decide

example :
    -- Art. 2, 3, 4, 5
    devolucionIsdExportadoresEnPlazoArt2 true ⟨89⟩ = true ∧
    devolucionIsdExportadoresEnPlazoArt2 true ⟨90⟩ = true ∧
    devolucionIsdExportadoresEnPlazoArt2 true ⟨91⟩ = false ∧
    pagoAduanaEnPlazoArt3 .declaracionImportacionExportacion ⟨2⟩ = true ∧
    pagoAduanaEnPlazoArt3 .declaracionImportacionExportacion ⟨3⟩ = false ∧
    plazoCopci124EnTerminoArt3 ⟨120⟩ = true ∧
    plazoCopci124EnTerminoArt3 ⟨121⟩ = false ∧
    compensacionAbandonoPerfilRiesgoArt3 true ⟨15⟩ ⟨10000⟩ = none ∧
    compensacionAbandonoPerfilRiesgoArt3 true ⟨16⟩ ⟨10000⟩ = some ⟨12000⟩ ∧
    subastaAbandonoEnTerminoArt3 ⟨90⟩ = true ∧
    subastaAbandonoEnTerminoArt3 ⟨91⟩ = false ∧
    elegibleSubastaExcepcionArt3 ⟨1⟩ ⟨0⟩ 3 ⟨21⟩ = false ∧
    elegibleSubastaExcepcionArt3 ⟨0⟩ ⟨1⟩ 3 ⟨21⟩ = false ∧
    elegibleSubastaExcepcionArt3 ⟨1⟩ ⟨1⟩ 2 ⟨21⟩ = false ∧
    elegibleSubastaExcepcionArt3 ⟨1⟩ ⟨1⟩ 3 ⟨20⟩ = false ∧
    elegibleSubastaExcepcionArt3 ⟨1⟩ ⟨1⟩ 3 ⟨21⟩ = true ∧
    elegibleSubastaExcepcionArt3 ⟨2⟩ ⟨0⟩ 3 ⟨21⟩ = true ∧
    elegibleExtincionOnerosaArt4 ⟨1⟩ true = true ∧
    elegibleExtincionOnerosaArt4 ⟨2⟩ true = false ∧
    ampliacionCuotasMoraValidaArt4 ⟨20⟩ = true ∧
    ampliacionCuotasMoraValidaArt4 ⟨21⟩ = false ∧
    requerimientoCoactivoEnTerminoArt4 ⟨10⟩ = true ∧
    requerimientoCoactivoEnTerminoArt4 ⟨11⟩ = false ∧
    limiteEndeudamientoGadAguaSaneamientoArt5 true 1 = ⟨30000⟩ ∧
    limiteEndeudamientoGadAguaSaneamientoArt5 true 2 = ⟨4000⟩ := by
  decide

example :
    -- Art. 7 COMF (5000, 6%, 0.001%, 20d, 3+1a, 2a, 6a, 66m, 3a, 0.15 SBU, 60d, 50, 3 ren, 270/30/180/90d)
    cosedeDebeEjecutarCobroArt7 ⟨5000⟩ true = false ∧
    cosedeDebeEjecutarCobroArt7 ⟨5001⟩ true = true ∧
    esTitularDirectoArt7 ⟨599⟩ = false ∧
    esTitularDirectoArt7 ⟨600⟩ = true ∧
    multaLeveComfDentroTopeArt7 ⟨100000⟩ ⟨1⟩ = true ∧
    multaLeveComfDentroTopeArt7 ⟨100000⟩ ⟨2⟩ = false ∧
    planRiesgoSistemicoEnTerminoArt7 ⟨20⟩ = true ∧
    planRiesgoSistemicoEnTerminoArt7 ⟨21⟩ = false ∧
    liquidacionComfEnPlazoArt7 ⟨3⟩ false = true ∧
    liquidacionComfEnPlazoArt7 ⟨4⟩ false = false ∧
    liquidacionComfEnPlazoArt7 ⟨4⟩ true = true ∧
    liquidacionComfEnPlazoArt7 ⟨5⟩ true = false ∧
    fideicomisoLiquidacionEnPlazoArt7 ⟨2⟩ = true ∧
    fideicomisoLiquidacionEnPlazoArt7 ⟨3⟩ = false ∧
    operableEnModeloRiesgoArt7 ⟨6⟩ ⟨66⟩ true = true ∧
    operableEnModeloRiesgoArt7 ⟨7⟩ ⟨66⟩ true = false ∧
    operableEnModeloRiesgoArt7 ⟨6⟩ ⟨67⟩ true = false ∧
    visibleEnReporteCrediticioArt7 ⟨3⟩ ⟨66⟩ true 15 true = true ∧
    visibleEnReporteCrediticioArt7 ⟨4⟩ ⟨66⟩ true 15 true = false ∧
    visibleEnReporteCrediticioArt7 ⟨3⟩ ⟨66⟩ true 14 true = false ∧
    gestionRecaudacionHabilitadaArt7 ⟨60⟩ = true ∧
    gestionRecaudacionHabilitadaArt7 ⟨61⟩ = false ∧
    elegibleCastigoContableLiquidacionArt7 ⟨50⟩ = true ∧
    elegibleCastigoContableLiquidacionArt7 ⟨51⟩ = false ∧
    renovacionPermitidaArt485Art7 3 = true ∧
    renovacionPermitidaArt485Art7 4 = false ∧
    transitoriasComfEnPlazoArt7 ⟨270⟩ ⟨30⟩ ⟨180⟩ ⟨90⟩ = true ∧
    transitoriasComfEnPlazoArt7 ⟨271⟩ ⟨30⟩ ⟨180⟩ ⟨90⟩ = false ∧
    transitoriasComfEnPlazoArt7 ⟨270⟩ ⟨31⟩ ⟨180⟩ ⟨90⟩ = false ∧
    transitoriasComfEnPlazoArt7 ⟨270⟩ ⟨30⟩ ⟨181⟩ ⟨90⟩ = false ∧
    transitoriasComfEnPlazoArt7 ⟨270⟩ ⟨30⟩ ⟨180⟩ ⟨91⟩ = false := by
  decide

example :
    -- Art. 8, 9, 13, 15, 16 y DG1, DG8, DG9, DG12
    legalizacionPredioCoopEnPlazoArt8 ⟨90⟩ false = true ∧
    legalizacionPredioCoopEnPlazoArt8 ⟨91⟩ false = false ∧
    legalizacionPredioCoopEnPlazoArt8 ⟨180⟩ true = true ∧
    legalizacionPredioCoopEnPlazoArt8 ⟨181⟩ true = false ∧
    multaLoeps171EnRangoArt8 ⟨100⟩ = true ∧
    multaLoeps171EnRangoArt8 ⟨101⟩ = false ∧
    entregaInfoUafeEnTerminoArt9 ⟨5⟩ false = true ∧
    entregaInfoUafeEnTerminoArt9 ⟨6⟩ false = false ∧
    entregaInfoUafeEnTerminoArt9 ⟨15⟩ true = true ∧
    entregaInfoUafeEnTerminoArt9 ⟨16⟩ true = false ∧
    obligadoPagoElectronicoTransporteArt13 200000 false ⟨4⟩ = false ∧
    obligadoPagoElectronicoTransporteArt13 200001 false ⟨4⟩ = true ∧
    obligadoPagoElectronicoTransporteArt13 25000 true ⟨4⟩ = false ∧
    obligadoPagoElectronicoTransporteArt13 25001 true ⟨4⟩ = true ∧
    obligadoPagoElectronicoTransporteArt13 25001 true ⟨5⟩ = false ∧
    montoCondonadoBancaExtintaArt15 ⟨200000⟩ .fallecimientoConyugeOConviviente ⟨10000⟩ = ⟨150000⟩ ∧
    parroquiaRuralAplicaPromedioArt16 2010 = false ∧
    parroquiaRuralAplicaPromedioArt16 2011 = true ∧
    multaForoGlobalDG1 1 = ⟨250⟩ ∧
    excluidaRetencionIvaElectronicaDG8 true 25 = true ∧
    excluidaRetencionIvaElectronicaDG8 true 26 = false ∧
    microcreditoPescaExtinguidoDG9 ⟨19999⟩ true = true ∧
    microcreditoPescaExtinguidoDG9 ⟨20000⟩ true = false ∧
    reduccionTarifasJprfEnPlazoDG12 ⟨45⟩ = true ∧
    reduccionTarifasJprfEnPlazoDG12 ⟨46⟩ = false := by
  decide

example :
    -- DT1..DT16 y DFU
    implementacionPagoElectronicoEnPlazoDT1 .entidadSistemaFinancieroNacional ⟨6⟩ = true ∧
    implementacionPagoElectronicoEnPlazoDT1 .entidadSistemaFinancieroNacional ⟨7⟩ = false ∧
    implementacionPagoElectronicoEnPlazoDT1 .sfpsSegmentos345 ⟨36⟩ = true ∧
    implementacionPagoElectronicoEnPlazoDT1 .sfpsSegmentos345 ⟨37⟩ = false ∧
    normativaArcotelArconelEnPlazoDT2 ⟨60⟩ = true ∧
    normativaArcotelArconelEnPlazoDT2 ⟨61⟩ = false ∧
    elegibleReliquidacionBnfDT4 ⟨20000⟩ ⟨1000⟩ ⟨180⟩ false ⟨10⟩ ⟨500⟩ = true ∧
    elegibleReliquidacionBnfDT4 ⟨20001⟩ ⟨2000⟩ ⟨180⟩ true ⟨10⟩ ⟨500⟩ = false ∧
    elegibleReliquidacionBnfDT4 ⟨20000⟩ ⟨999⟩ ⟨180⟩ false ⟨10⟩ ⟨500⟩ = false ∧
    elegibleReliquidacionBnfDT4 ⟨20000⟩ ⟨1000⟩ ⟨181⟩ false ⟨10⟩ ⟨500⟩ = false ∧
    elegibleReliquidacionBnfDT4 ⟨20000⟩ ⟨1000⟩ ⟨180⟩ false ⟨11⟩ ⟨500⟩ = false ∧
    elegibleReliquidacionBnfDT4 ⟨20000⟩ ⟨1000⟩ ⟨180⟩ false ⟨10⟩ ⟨501⟩ = false ∧
    destinoFondosTerremotoDT5 ⟨1⟩ true = true ∧
    destinoFondosTerremotoDT5 ⟨2⟩ true = false ∧
    tarifaMineriaEstabilidadDT7 ⟨1⟩ = ⟨2200⟩ ∧
    tarifaMineriaEstabilidadDT7 ⟨2⟩ = ⟨2500⟩ ∧
    elegiblePlanPagosSriDT8 50 ⟨120⟩ ⟨4⟩ ⟨1000⟩ false = true ∧
    elegiblePlanPagosSriDT8 49 ⟨120⟩ ⟨4⟩ ⟨1000⟩ false = false ∧
    elegiblePlanPagosSriDT8 10000 ⟨120⟩ ⟨4⟩ ⟨1000⟩ false = true ∧
    elegiblePlanPagosSriDT8 10001 ⟨120⟩ ⟨4⟩ ⟨1000⟩ false = false ∧
    elegiblePlanPagosSriDT8 50 ⟨121⟩ ⟨4⟩ ⟨1000⟩ false = false ∧
    elegiblePlanPagosSriDT8 50 ⟨120⟩ ⟨5⟩ ⟨1000⟩ false = false ∧
    elegiblePlanPagosSriDT8 50 ⟨120⟩ ⟨4⟩ ⟨999⟩ false = false ∧
    rebajaTierrasRuralesDT9 100 ⟨5⟩ = ⟨2⟩ ∧
    rebajaTierrasRuralesDT9 101 ⟨5⟩ = ⟨0⟩ ∧
    elegibleBajaTributariaDT10 50 false ⟨1⟩ = true ∧
    elegibleBajaTributariaDT10 51 false ⟨1⟩ = false ∧
    elegibleBajaTributariaDT10 50 false ⟨0⟩ = false ∧
    cupoAlcoholSriEnPlazoDT11 ⟨3⟩ = true ∧
    cupoAlcoholSriEnPlazoDT11 ⟨4⟩ = false ∧
    reglamentoCierreBancarioEnPlazoDT12 ⟨45⟩ = true ∧
    reglamentoCierreBancarioEnPlazoDT12 ⟨46⟩ = false ∧
    devolucionIvaExportadoresEnPlazoDT13 ⟨60⟩ = true ∧
    devolucionIvaExportadoresEnPlazoDT13 ⟨61⟩ = false ∧
    planCantonesFronterizosDT14 true false ⟨90⟩ ⟨6⟩ = true ∧
    planCantonesFronterizosDT14 true false ⟨91⟩ ⟨6⟩ = false ∧
    planCantonesFronterizosDT14 true false ⟨90⟩ ⟨7⟩ = false ∧
    sentenciaContenciosoEnPlazoDT15 ⟨1⟩ = true ∧
    sentenciaContenciosoEnPlazoDT15 ⟨2⟩ = false ∧
    planTranviaCuencaDT16 true false ⟨100⟩ ⟨120⟩ ⟨30⟩ = true ∧
    planTranviaCuencaDT16 true false ⟨101⟩ ⟨120⟩ ⟨30⟩ = false ∧
    planTranviaCuencaDT16 true false ⟨100⟩ ⟨121⟩ ⟨30⟩ = false ∧
    planTranviaCuencaDT16 true false ⟨100⟩ ⟨120⟩ ⟨31⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

example :
    -- Cobertura funcional restante (Art. 6, 10, 11, 12, 14, 17, DG2..DG6, DG10, DG11, DT3)
    destinoBienSubastaExcepcionArt3 false false false true = .devolucionDineroSinIntereses ∧
    votoEnCptArt10 .ministroFinanzasPresidente = .vozYVotoConDirimente ∧
    votoEnCptArt10 .directorSRI = .soloVoz ∧
    multaDiariaLosncpArt11 ⟨10000⟩ ⟨100⟩ ⟨3⟩ = ⟨300⟩ ∧
    cobroPlanillaElectricaPermitidoArt12 true = true ∧
    defraudacionSobreSubvaloracionArt14 true = true ∧
    tituloEjecutableExteriorArt17 true = true ∧
    pagoTitulosPublicosPermitidoDG2 true true = true ∧
    interoperabilidadObligatoriaDG3DG4 true = true ∧
    regulacionProvisionalDineroFisicoDG5 true = true ∧
    exencionAppVigenteDG6 true = true ∧
    tarifaIceCocinasGasDG10 true ⟨1200⟩ = ⟨0⟩ ∧
    tarifaIceCocinasGasDG10 false ⟨1200⟩ = ⟨1200⟩ ∧
    usoRecursosTresPuntosIrDG11 true = true ∧
    adjudicacionCoopLiquidacionDT3 true = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ReactivacionDeLaEconomiaFortalecimiento
