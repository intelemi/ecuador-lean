import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ControlTributarioYFinanciero

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Control Tributario y Financiero**
(R.O. 97, 29-12-1988; 92/92 unidades).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Modela las reformas bancarias, financieras y de Junta Monetaria (Arts. 1–26),
    el impuesto adicional del 8 % para el Fondo de Salvamento del Patrimonio Cultural (Art. 27),
    el impuesto municipal del 1,5 por mil sobre activos totales (Arts. 30–35),
    el interés moratorio mensual del Art. 20 del Código Tributario y límites a facilidades (Arts. 38–41),
    las reglas de contabilidad, estimación objetiva global, declaración, anticipo del 80 %,
    multas del 5 % / 0,1 % y retención en la fuente (Arts. 42–59),
    el régimen de timbres y recaudación bancaria (Arts. 62–71),
    RUC, baja de títulos, impuesto SOLCA 0,50 % con distribución 50/33/12/5,
    sanción penal por retenciones y disposiciones transitorias de remisión 100/80/60 % (Arts. 76–92).
  - Las unidades exclusivamente derogatorias de leyes anteriores (`art-11`, `art-24`, `art-29`,
    `art-36`, `art-46`, `art-48`, `art-52`, `art-57`, `art-60`, `art-61`, `art-72` a `art-75`)
    se clasifican como `.no_operativa`.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ControlTributarioYFinanciero

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (92/92 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-control-tributario-y-financiero"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 92
  , fechaVigenciaDesde := 19881229
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CargoDelegableSBArt1 where
  | intendenteGeneral
  | intendente
  | subintendente
  | directorGeneral
  | otroCargo
  deriving DecidableEq, Repr, BEq

inductive DestinoAyudaBCEArt25 where
  | museosBCE
  | centroInvestigacionCultura
  | difusionCultural
  | programaMuchachoTrabajador
  | bosquePetrificadoPuyango
  | comisionCastilloIngapirca
  | foderuma
  | personaAjena
  deriving DecidableEq, Repr, BEq

inductive CiudadCapitalArt27 where
  | guayaquil
  | portoviejo
  | otraCapitalProvincial
  | cantonNoCapital
  deriving DecidableEq, Repr, BEq

inductive MotivoAvaluoEspecialArt28 where
  | expropiacionPermutaCompensacion
  | planGeneralDeficiente
  | otroMotivo
  deriving DecidableEq, Repr, BEq

inductive SujetoExentoActivosArt33 where
  | estadoMunicipalidadEntidadPublica
  | institucionBeneficenciaSinLucro
  | economiaMixtaOMultinacional
  | artesanoAcuerdoInterministerial
  | actividadAgropecuariaDirecta
  | contribuyenteOrdinario
  deriving DecidableEq, Repr, BEq

inductive TipoObligacionMoraArt38 where
  | tributariaGeneral
  | entidadSectorPublico
  | moraPatronalIESS
  deriving DecidableEq, Repr, BEq

inductive TipoContribuyenteRentaArt45 where
  | domiciliadoExteriorSinRepSoloRetencion
  | personaNaturalGeneral
  | otroContribuyente
  deriving DecidableEq, Repr, BEq

inductive CategoriaRUCArt76 where
  | sectorPublicoFFAAyPolicia
  | entidadFundacionCooperativa
  | organismoInternacionalOEmbajada
  deriving DecidableEq, Repr, BEq

inductive NucleoSOLCAArt79 where
  | guayaquil
  | quito
  | cuenca
  | loja
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Arts. 1 - 10: Reformas a la Ley General de Bancos (Superintendencia de Bancos)
def puedeDelegarSuperBancosArt1 (cargo : CargoDelegableSBArt1) : Bool :=
  match cargo with
  | .otroCargo => false
  | _ => true

def numeroMiembrosJuntaConsultivaArt2 : Nat := 5

def esValidaJuntaConsultivaArt2
    (cantidadMiembros ecuatorianos idoneosConExperiencia libresConflictoControlYEjecutivo : Bool)
    (numMiembros : Nat) : Bool :=
  cantidadMiembros && (numMiembros == numeroMiembrosJuntaConsultivaArt2) &&
  ecuatorianos && idoneosConExperiencia && libresConflictoControlYEjecutivo

def plazoCalificacionArt42DiasArt3 : Dias := ⟨90⟩

def calificacionEnPlazoArt3 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoCalificacionArt42DiasArt3.valor)

def transferenciaAccionesBancariasValidaArt4 (llamadoPlenarioTraficoDrogas : Bool) : Bool :=
  !llamadoPlenarioTraficoDrogas

def exentoDerechosInscripcionCapitalArt5
    (capitalAutorizadoInscrito montoAcumulado : Nat) (capitalAutorizado : Nat) : Bool :=
  capitalAutorizadoInscrito > 0 && decide (montoAcumulado ≤ capitalAutorizado)

def topePatrimonioSuperavitBpsArt6 : PuntosBase := ⟨5000⟩

def capitalizacionSuperavitValidaArt6
    (superavitCapitalizado aumentoEfectivo : CentavosUSD) : Bool :=
  decide (aumentoEfectivo.valor ≥ superavitCapitalizado.valor)

def superavitComputablePatrimonioArt6
    (superavitTotal : CentavosUSD) (porcentajeAprobadoBps : PuntosBase) : CentavosUSD :=
  let bpsEfectivo := min porcentajeAprobadoBps.valor topePatrimonioSuperavitBpsArt6.valor
  ⟨aplicarPuntosBase superavitTotal.valor ⟨bpsEfectivo⟩⟩

def cumpleCapitalAperturaSucursalArt7
    (capitalSuscritoPagado capitalMinimoBancoCiudad : CentavosUSD) (requiereElevacion : Bool) : Bool :=
  !requiereElevacion || decide (capitalSuscritoPagado.valor ≥ capitalMinimoBancoCiudad.valor)

def puedeLimitarDistribucionUtilidadesArt8 (situacionFinancieraRequiere : Bool) : Bool :=
  situacionFinancieraRequiere

def multaMinimaAdminSMVGArt9 : Nat := 5
def multaMaximaAdminSMVGArt9 : Nat := 100

def multaPersonalAdminValidaArt9 (multaSMVG : Nat) : Bool :=
  decide (multaMinimaAdminSMVGArt9 ≤ multaSMVG && multaSMVG ≤ multaMaximaAdminSMVGArt9)

def plazoDirectorioRemocionDiasArt10 : Dias := ⟨15⟩

def puedeSuperSuspenderORemoverArt10
    (causaGraveDolosa notificadaNoDesvirtuada opinionFavorableJuntaConsultiva : Bool)
    (directorioResolvio : Bool) (diasDesdeNotificacion : Dias) : Bool :=
  causaGraveDolosa && notificadaNoDesvirtuada && opinionFavorableJuntaConsultiva &&
  !directorioResolvio && decide (diasDesdeNotificacion.valor ≥ plazoDirectorioRemocionDiasArt10.valor)

-- Arts. 12 - 26: Publicación, auditoría, captaciones, concentraciones, fusión y Banco Central / JM
def plazoPublicacionBalanceDiasArt12 : Dias := ⟨30⟩

def publicacionBalanceOportunaArt12 (diasDesdeCierre : Dias) (enDiarioNacionalYLocal : Bool) : Bool :=
  enDiarioNacionalYLocal && decide (diasDesdeCierre.valor ≤ plazoPublicacionBalanceDiasArt12.valor)

def puedeOrdenarCambioAuditorArt13 (violaPCGAoLegalidad : Bool) : Bool :=
  violaPCGAoLegalidad

def captacionAutorizadaArt14 (definidaPorJuntaMonetaria : Bool) : Bool :=
  definidaPorJuntaMonetaria

def interesPenultimoArt174Art15 (tasaFijadaPorJM : PuntosBase) : PuntosBase :=
  tasaFijadaPorJM

def limiteConcentracionBpsArt16 : PuntosBase := ⟨2000⟩

def concentracionVinculadaPermitidaArt16
    (participacionBps : PuntosBase) (autorizadaPorResolucionSB : Bool) : Bool :=
  autorizadaPorResolucionSB && decide (participacionBps.valor ≤ limiteConcentracionBpsArt16.valor)

def multaMinimaArt253SMVGArt17 : Nat := 5
def multaMaximaArt253SMVGArt17 : Nat := 100

def multaArt253ValidaArt17 (multaSMVG : Nat) : Bool :=
  decide (multaMinimaArt253SMVGArt17 ≤ multaSMVG && multaSMVG ≤ multaMaximaArt253SMVGArt17)

def aniosExencionFusionArt18 : Anios := ⟨3⟩

def exencionIRFusionBancariaArt18 (esEntidadBajoSB acogeFusion : Bool) (aniosDesdeFusion : Anios) : Bool :=
  esEntidadBajoSB && acogeFusion && decide (aniosDesdeFusion.valor ≤ aniosExencionFusionArt18.valor)

def umbralControlGrupoBpsArt19 : PuntosBase := ⟨2000⟩

def sujetaVigilanciaGrupoEmpresarialArt19
    (porcentajeAccionesBps : PuntosBase) (eligeMayoriaDirectorio influyeAdmin : Bool) : Bool :=
  decide (porcentajeAccionesBps.valor ≥ umbralControlGrupoBpsArt19.valor) ||
  eligeMayoriaDirectorio || influyeAdmin

def creditoSectorInformalHabilitadoArt20 (esCoopOMutualistaBajoSB cumpleCondicionesJM : Bool) : Bool :=
  esCoopOMutualistaBajoSB && cumpleCondicionesJM

def bcePuedeSuspenderOperacionesArt21
    (requeridoProgramaEstabilizacion dictamenFavorableBCEySB acogioEIncumplio : Bool) : Bool :=
  requeridoProgramaEstabilizacion && dictamenFavorableBCEySB && acogioEIncumplio

def diaLimiteProgramaCreditoArt22 : Nat := 31

def programaCreditoAnualEnPlazoArt22 (f : FechaCalendario) : Bool :=
  fechaLe f ⟨f.anio, 1, diaLimiteProgramaCreditoArt22⟩

def tasaReajustableContratoValidaArt23
    (autorizadaPorJM tasaInicialFijadaEnContrato dentroCuposJM : Bool) : Bool :=
  autorizadaPorJM && tasaInicialFijadaEnContrato && dentroCuposJM

def puedeBCEConcederSobregiroArt25
    (votosAFavor totalMiembros : Nat) (votoFavorablePresidenteJM : Bool) : Bool :=
  votoFavorablePresidenteJM && totalMiembros > 0 && decide (votosAFavor * 3 ≥ totalMiembros * 2)

def puedeBCEConcederAyudaArt25 (destino : DestinoAyudaBCEArt25) (constaEnPresupuestoJM : Bool) : Bool :=
  match destino with
  | .personaAjena => false
  | .foderuma => true
  | _ => constaEnPresupuestoJM

def multaEncajeSemanalValidaArt26
    (tieneDeficienciaEncaje : Bool) (tasaAplicadaBps tasaMaximaActivaBps recargoMoraBps : PuntosBase) : Bool :=
  tieneDeficienciaEncaje && decide (tasaAplicadaBps.valor ≥ tasaMaximaActivaBps.valor + recargoMoraBps.valor)

-- Arts. 27 - 35: Fondo de Salvamento Patrimonial, Avalúos e Impuesto 1,5 por mil a Activos Totales
def tasaFondoSalvamentoBpsArt27 : PuntosBase := ⟨800⟩

def impuestoFondoSalvamentoArt27
    (ciudad : CiudadCapitalArt27) (sujetoCapXXIV : Bool) (impuestoRentaCausado : CentavosUSD) : CentavosUSD :=
  if sujetoCapXXIV then ⟨0⟩
  else match ciudad with
  | .otraCapitalProvincial => ⟨aplicarPuntosBase impuestoRentaCausado.valor tasaFondoSalvamentoBpsArt27⟩
  | _ => ⟨0⟩

def maxAvaluosAnualesPlanDeficienteArt28 : Nat := 1

def procedeAvaluoEspecialMunicipalArt28
    (notificadoPropietario sectorial : Bool) (motivo : MotivoAvaluoEspecialArt28)
    (avaluosEnAnioActual : Nat) : Bool :=
  if !notificadoPropietario then false
  else match motivo with
  | .expropiacionPermutaCompensacion => true
  | .planGeneralDeficiente => sectorial && decide (avaluosEnAnioActual < maxAvaluosAnualesPlanDeficienteArt28)
  | .otroMotivo => false

def tasaActivosTotalesDiezMilesimosArt30 : PuntosBase := ⟨15⟩

def impuestoActivosTotalesBrutoArt30 (baseImponible : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase baseImponible.valor tasaActivosTotalesDiezMilesimosArt30⟩

def impuestoProporcionalCantonArt31
    (impuestoTotal : CentavosUSD) (ingresosCanton ingresosTotales : Nat) : CentavosUSD :=
  if ingresosTotales == 0 then ⟨0⟩
  else ⟨(impuestoTotal.valor * ingresosCanton) / ingresosTotales⟩

def baseImponibleActivosTotalesArt32
    (obligadoContabilidad : Bool) (activosTotales pasivoCorrienteHastaUnAnio pasivosContingentes : CentavosUSD) : CentavosUSD :=
  if !obligadoContabilidad then ⟨0⟩
  else ⟨activosTotales.valor - min activosTotales.valor (pasivoCorrienteHastaUnAnio.valor + pasivosContingentes.valor)⟩

def fraccionGravadaActivosTotalesArt33
    (sujeto : SujetoExentoActivosArt33) (proporcionPrivadaBps : PuntosBase) (base : CentavosUSD) : CentavosUSD :=
  match sujeto with
  | .contribuyenteOrdinario => base
  | .economiaMixtaOMultinacional => ⟨aplicarPuntosBase base.valor proporcionPrivadaBps⟩
  | _ => ⟨0⟩

def plazoPagoActivosTotalesDiasArt34 : Dias := ⟨30⟩

def pagoActivosTotalesEnPlazoArt34 (diasDespuesLimiteIR : Dias) : Bool :=
  decide (diasDespuesLimiteIR.valor ≤ plazoPagoActivosTotalesDiasArt34.valor)

def supletorioCodigoTributarioArt35 (previstoEnCapitulo : Bool) : Bool :=
  !previstoEnCapitulo

-- Arts. 37 - 41: Intereses, mora, facilidades de pago y clausura
def interesReajustableCivilValidoArt37 (adaptadoATasaJM : Bool) : Bool :=
  adaptadoATasaJM

def mesesMoraComputablesArt38 (mesesCompletos : Nat) (tieneFraccionMes : Bool) : Nat :=
  if tieneFraccionMes then mesesCompletos + 1 else mesesCompletos

def aplicaSistemaMoraArt38
    (_tipo : TipoObligacionMoraArt38) (tasaAplicadaBps tasaActivaLibreBps : PuntosBase) : Bool :=
  decide (tasaAplicadaBps.valor ≥ tasaActivaLibreBps.valor)

def procedeFacilidadesPagoArt39 (tributoPercibidoORetenidoPorAgente : Bool) : Bool :=
  !tributoPercibidoORetenidoPorAgente

def plazoOrdinarioFacilidadesMesesArt40 : Meses := ⟨6⟩
def plazoExcepcionalFacilidadesMesesArt40 : Meses := ⟨24⟩

def plazoFacilidadPagoValidoArt40 (plazo : Meses) (casoExcepcional : Bool) : Bool :=
  if casoExcepcional then decide (plazo.valor ≤ plazoExcepcionalFacilidadesMesesArt40.valor)
  else decide (plazo.valor ≤ plazoOrdinarioFacilidadesMesesArt40.valor)

def umbralClausuraAgentePercepcionMesesArt41 : Meses := ⟨3⟩

def procedeClausuraAgentePercepcionArt41 (mesesSinEntrega : Meses) (valoresEntregados : Bool) : Bool :=
  !valoresEntregados && decide (mesesSinEntrega.valor > umbralClausuraAgentePercepcionMesesArt41.valor)

-- Arts. 42 - 59: Contabilidad, Estimación Objetiva, Renta, Anticipo, Multas y Retenciones
def umbralCapitalContabilidadSMVGArt42 : Nat := 20
def umbralIngresosContabilidadSMVGArt42 : Nat := 100

def exentoLlevarContabilidadArt42 (capitalSMVG ingresosBrutosSMVG : Nat) : Bool :=
  decide (capitalSMVG < umbralCapitalContabilidadSMVGArt42 ||
          ingresosBrutosSMVG < umbralIngresosContabilidadSMVGArt42)

def representantesPorParteJuntaArt43 : Nat := 3
def anioInicioEstimacionArt43 : Nat := 1988

def juntaMixtaEstimacionValidaArt43 (repMinFinanzas repContribuyentes ejercicioFiscal : Nat) : Bool :=
  repMinFinanzas == representantesPorParteJuntaArt43 &&
  repContribuyentes == representantesPorParteJuntaArt43 &&
  decide (ejercicioFiscal ≥ anioInicioEstimacionArt43)

def recargoInteresCorreccionBpsArt44 : PuntosBase := ⟨2000⟩

def admisibleCorreccionDeclaracionArt44
    (implicaMayorValor inicioFiscalizacion : Bool) : Bool :=
  implicaMayorValor && !inicioFiscalizacion

def tasaInteresCorreccionArt44 (tasaMoraBps : PuntosBase) : PuntosBase :=
  ⟨tasaMoraBps.valor + aplicarPuntosBase tasaMoraBps.valor recargoInteresCorreccionBpsArt44⟩

def topeIngresosNoDeclararSMVGArt45 : Nat := 30
def minPorcentajeDependenciaBpsArt45 : PuntosBase := ⟨9000⟩

def obligadoDeclararRentaArt45
    (tipo : TipoContribuyenteRentaArt45) (ingresosSMVG : Nat) (pctDependenciaBps : PuntosBase) : Bool :=
  match tipo with
  | .domiciliadoExteriorSinRepSoloRetencion => false
  | .personaNaturalGeneral =>
      if ingresosSMVG ≤ topeIngresosNoDeclararSMVGArt45 then false
      else decide (pctDependenciaBps.valor < minPorcentajeDependenciaBpsArt45.valor)
  | .otroContribuyente => true

def formaDeclaracionPorReglamentoArt47 (fijadoPorPresidente : Bool) : Bool :=
  fijadoPorPresidente

def porcentajeAnticipoIRBpsArt49 : PuntosBase := ⟨8000⟩
def recargoAnticipoNoDeterminadoBpsArt49 : PuntosBase := ⟨2000⟩
def umbralReduccionAnticipoBpsArt49 : PuntosBase := ⟨3000⟩

def anticipoIRCalculadoArt49 (impuestoCausado retenciones : CentavosUSD) : CentavosUSD :=
  let ochenta := aplicarPuntosBase impuestoCausado.valor porcentajeAnticipoIRBpsArt49
  ⟨ochenta - min ochenta retenciones.valor⟩

def cobroAnticipoOmitidoDGRArt49 (anticipo : CentavosUSD) : CentavosUSD :=
  ⟨anticipo.valor + aplicarPuntosBase anticipo.valor recargoAnticipoNoDeterminadoBpsArt49⟩

def puedeSolicitarReduccionAnticipoArt49 (reduccionEstimadaRentasBps : PuntosBase) : Bool :=
  decide (reduccionEstimadaRentasBps.valor ≥ umbralReduccionAnticipoBpsArt49.valor)

def aplicaInteresArt20CTArt50 (obligacionImpuestoRenta : Bool) : Bool :=
  obligacionImpuestoRenta

def multaMesConImpuestoBpsArt51 : PuntosBase := ⟨500⟩
def topeMultaConImpuestoBpsArt51 : PuntosBase := ⟨10000⟩
def multaMesSinImpuestoBpsArt51 : PuntosBase := ⟨10⟩
def topeMultaSinImpuestoBpsArt51 : PuntosBase := ⟨500⟩
def recargoCobroDGRBpsArt51 : PuntosBase := ⟨2000⟩

def multaDeclaracionTardiaArt51
    (impuestoDeterminado ingresosBrutos : CentavosUSD) (mesesRetraso : Nat) (liquidadaPorContribuyente : Bool) : CentavosUSD :=
  let baseMulta :=
    if impuestoDeterminado.valor > 0 then
      let bps := min (mesesRetraso * multaMesConImpuestoBpsArt51.valor) topeMultaConImpuestoBpsArt51.valor
      aplicarPuntosBase impuestoDeterminado.valor ⟨bps⟩
    else
      let bps := min (mesesRetraso * multaMesSinImpuestoBpsArt51.valor) topeMultaSinImpuestoBpsArt51.valor
      aplicarPuntosBase ingresosBrutos.valor ⟨bps⟩
  if liquidadaPorContribuyente then ⟨baseMulta⟩
  else ⟨baseMulta + aplicarPuntosBase baseMulta recargoCobroDGRBpsArt51⟩

def topeDividendosTrabajadorExentosSMVGArt53 : Nat := 1

def dividendoExentoArt53 (esTituloEstado : Bool) (dividendosTrabajadorSMVG : Nat) : Bool :=
  esTituloEstado || decide (dividendosTrabajadorSMVG ≤ topeDividendosTrabajadorExentosSMVGArt53)

def tasaImpuestoUnicoFinancieroBpsArt54 : PuntosBase := ⟨800⟩

def impuestoUnicoRendimientoArt54 (emitidoPorIFI : Bool) (rendimiento : CentavosUSD) : CentavosUSD :=
  if emitidoPorIFI then ⟨aplicarPuntosBase rendimiento.valor tasaImpuestoUnicoFinancieroBpsArt54⟩
  else ⟨0⟩

def smvgReferenciaAnualArt55 (smvgAl1Enero : CentavosUSD) : CentavosUSD :=
  smvgAl1Enero

def retencionMutuoNoFinancieroBpsArt56 : PuntosBase := ⟨1000⟩
def topeRetencionGeneralBpsArt56 : PuntosBase := ⟨1000⟩
def multaFaltaComprobanteRetBpsArt56 : PuntosBase := ⟨500⟩

def retencionRendimientoArt56
    (regimenArt63 pagadoAIFI : Bool) (monto : CentavosUSD) : CentavosUSD :=
  if regimenArt63 then ⟨aplicarPuntosBase monto.valor tasaImpuestoUnicoFinancieroBpsArt54⟩
  else if pagadoAIFI then ⟨0⟩
  else ⟨aplicarPuntosBase monto.valor retencionMutuoNoFinancieroBpsArt56⟩

def porcentajeRetencionGeneralValidoArt56 (bps : PuntosBase) : Bool :=
  decide (bps.valor ≤ topeRetencionGeneralBpsArt56.valor)

def multaNoExpedirComprobanteArt56 (montoRetencion : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase montoRetencion.valor multaFaltaComprobanteRetBpsArt56⟩

def habilitaEjecucionCoactivaITMArt58 (constaEnDeclaracionOLiquidacion : Bool) : Bool :=
  constaEnDeclaracionOLiquidacion

def regimenSupletorioITMArt59 (esITM : Bool) : Bool :=
  esITM

-- Arts. 62 - 71: Timbres, papel simple, registro y recaudación bancaria
def topeExencionTimbresSMVGArt62 : Nat := 10
def tasaGradualTimbresBpsArt62 : PuntosBase := ⟨160⟩
def minimoTimbresSMVGBpsArt62 : PuntosBase := ⟨500⟩
def mesesAnioTimbresArt62 : Nat := 12

def impuestoTimbresArt62
    (cuantiaIndeterminada esLetraOPagare : Bool)
    (cuantiaCentavos smvgCentavos : CentavosUSD) (mesesPlazo : Meses) : CentavosUSD :=
  let minFijo := aplicarPuntosBase smvgCentavos.valor minimoTimbresSMVGBpsArt62
  let anual :=
    if cuantiaIndeterminada then minFijo
    else
      let topeExento := topeExencionTimbresSMVGArt62 * smvgCentavos.valor
      if cuantiaCentavos.valor ≤ topeExento then 0
      else
        let exceso := cuantiaCentavos.valor - topeExento
        let gradual := aplicarPuntosBase exceso tasaGradualTimbresBpsArt62
        max gradual minFijo
  if esLetraOPagare && mesesPlazo.valor < mesesAnioTimbresArt62 then
    ⟨min anual ((anual / mesesAnioTimbresArt62) * mesesPlazo.valor)⟩
  else
    ⟨anual⟩

def usoPapelSimpleObligatorioArt63 (requeriaPapelSelladoOLineado : Bool) : Bool :=
  requeriaPapelSelladoOLineado

def acreditacionPagoTimbresArt64 (pagadoEnDineroODeclarado : Bool) : Bool :=
  pagadoEnDineroODeclarado

def cancelacionTimbresOportunaArt65 (canceladoAlPresentarDeclaracion : Bool) : Bool :=
  canceladoAlPresentarDeclaracion

def puedeTramitarDocumentoTimbreArt66 (presentoDeclaracionConPago : Bool) : Bool :=
  presentoDeclaracionConPago

def puedeInscribirDocumentoTimbreArt67 (presentoPago exentoLegalmente : Bool) : Bool :=
  presentoPago || exentoLegalmente

def recaudacionTimbreAbogadosMensualArt68 (recaudaFederacionAbogados : Bool) : Bool :=
  recaudaFederacionAbogados

def mantieneCobroTimbresEspecialesArt69 (fueraLeyTimbresOBebidasAlcoholicas : Bool) : Bool :=
  fueraLeyTimbresOBebidasAlcoholicas

def bancoAutorizadoRecaudarArt70 (autorizadoPorSB tieneConvenioSujetoActivo : Bool) : Bool :=
  autorizadoPorSB && tieneConvenioSujetoActivo

def multiplicadorMoraBancoInexactoArt71 : Nat := 2

def factorMoraBancoRecaudadorArt71 (valorInformadoMenorAlPagado : Bool) : Nat :=
  if valorInformadoMenorAlPagado then multiplicadorMoraBancoInexactoArt71 else 1

-- Arts. 76 - 84: RUC, baja de títulos, operaciones de crédito, SOLCA, sanción penal y agua potable
def obligadoInscripcionRUCArt76 (cat : CategoriaRUCArt76) : Bool :=
  match cat with
  | .organismoInternacionalOEmbajada => false
  | _ => true

def plazoBajaTitulosMesesArt77 : Meses := ⟨6⟩
def topeCuantiaBajaSucresArt77 : Nat := 5000

def procedeBajaTituloCreditoArt77
    (prescrito : Bool) (cuantiaSucres : Nat) (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesDesdeVigencia.valor ≤ plazoBajaTitulosMesesArt77.valor) &&
  (prescrito || decide (cuantiaSucres ≤ topeCuantiaBajaSucresArt77))

def gravadoImpuestoLey139Art78 (esTarjetaDiferidoCompraCarteraDescuentoOReporto : Bool) : Bool :=
  esTarjetaDiferidoCompraCarteraDescuentoOReporto

def tasaSOLCABpsArt79 : PuntosBase := ⟨50⟩
def cuotaGuayaquilBpsArt79 : PuntosBase := ⟨5000⟩
def cuotaQuitoBpsArt79 : PuntosBase := ⟨3300⟩
def cuotaCuencaBpsArt79 : PuntosBase := ⟨1200⟩
def cuotaLojaBpsArt79 : PuntosBase := ⟨500⟩

def impuestoSOLCAArt79 (montoCredito : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase montoCredito.valor tasaSOLCABpsArt79⟩

def distribucionSOLCAArt79 (nucleo : NucleoSOLCAArt79) (recaudado : CentavosUSD) : CentavosUSD :=
  let bps := match nucleo with
    | .guayaquil => cuotaGuayaquilBpsArt79
    | .quito => cuotaQuitoBpsArt79
    | .cuenca => cuotaCuencaBpsArt79
    | .loja => cuotaLojaBpsArt79
  ⟨aplicarPuntosBase recaudado.valor bps⟩

def sujetoImpuestoUnificadoSinExencionArt80 (esOperacionCreditoMonedaNacional : Bool) : Bool :=
  esOperacionCreditoMonedaNacional

def sujetoImpuestoDecreto52SinExencionArt81 (esOperacionCredito : Bool) : Bool :=
  esOperacionCredito

def prisionMinMesesArt82 : Meses := ⟨6⟩
def prisionMaxMesesArt82 : Meses := ⟨24⟩

def penaPrisionReincidenciaValidaArt82 (reincidente : Bool) (mesesCondena : Meses) : Bool :=
  reincidente && decide (prisionMinMesesArt82.valor ≤ mesesCondena.valor &&
                         mesesCondena.valor ≤ prisionMaxMesesArt82.valor)

def fechaLimiteOrdinariaAumentoCapitalArt83 : FechaCalendario := ⟨1989, 6, 30⟩
def fechaLimiteProrrogaAumentoCapitalArt83 : FechaCalendario := ⟨1989, 12, 31⟩

def enPlazoAumentoCapitalArt83 (fecha : FechaCalendario) (causaJustificadaAutorizada : Bool) : Bool :=
  if causaJustificadaAutorizada then fechaLe fecha fechaLimiteProrrogaAumentoCapitalArt83
  else fechaLe fecha fechaLimiteOrdinariaAumentoCapitalArt83

def exentoImportacionAguaPotableArt84
    (ejecutorSectorPublico proyectoAguaPotable acuerdoMinFinanzas : Bool) : Bool :=
  ejecutorSectorPublico && proyectoAguaPotable && acuerdoMinFinanzas

-- Disposiciones Transitorias y Final
def plazoTramo1DiasDT : Dias := ⟨30⟩
def plazoTramo2DiasDT : Dias := ⟨60⟩
def plazoTramo3DiasDT : Dias := ⟨90⟩
def exoneracionTramo1BpsDT : PuntosBase := ⟨10000⟩
def exoneracionTramo2BpsDT : PuntosBase := ⟨8000⟩
def exoneracionTramo3BpsDT : PuntosBase := ⟨6000⟩
def descuentoImpuestoDesistimientoBpsDT3 : PuntosBase := ⟨2500⟩

def exoneracionInteresesMultasPorPlazo (diasDesdeVigencia : Dias) : PuntosBase :=
  if diasDesdeVigencia.valor ≤ plazoTramo1DiasDT.valor then exoneracionTramo1BpsDT
  else if diasDesdeVigencia.valor ≤ plazoTramo2DiasDT.valor then exoneracionTramo2BpsDT
  else if diasDesdeVigencia.valor ≤ plazoTramo3DiasDT.valor then exoneracionTramo3BpsDT
  else ⟨0⟩

def exoneracionMoraDT1 (diasDesdeVigencia : Dias) : PuntosBase :=
  exoneracionInteresesMultasPorPlazo diasDesdeVigencia

def exoneracionDeclaracionOmitidaDT2 (ejercicio : Nat) (diasDesdeVigencia : Dias) : PuntosBase :=
  if ejercicio ≤ 1987 then exoneracionInteresesMultasPorPlazo diasDesdeVigencia
  else ⟨0⟩

def montoAPagarDesistimientoDT3
    (impuestoDiscutido : CentavosUSD) (diasDesdeVigencia : Dias) : CentavosUSD :=
  if diasDesdeVigencia.valor ≤ plazoTramo3DiasDT.valor then
    ⟨impuestoDiscutido.valor - aplicarPuntosBase impuestoDiscutido.valor descuentoImpuestoDesistimientoBpsDT3⟩
  else impuestoDiscutido

def formalidadDeclaracionNuevaLeyDT4 (fechaPresentacion : FechaCalendario) : Bool :=
  fechaLe ⟨1989, 1, 1⟩ fechaPresentacion

def plazoFijacionRetencionEnPlazoDT5 (fechaFijacion : FechaCalendario) : Bool :=
  fechaEnVentana fechaFijacion ⟨1989, 1, 1⟩ ⟨1989, 1, 15⟩

def enPlazoAjusteCapitalBancosDT6 (fechaAjuste : FechaCalendario) : Bool :=
  fechaLe fechaAjuste ⟨1990, 12, 31⟩

def habilitadoVentaFormulariosDT7 (mantieneConvenioPatente : Bool) : Bool :=
  mantieneConvenioPatente

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 92/92
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .regla_determinista
    , resumen := "Facultad del Superintendente de Bancos para organizar dependencias y delegar atribuciones a Intendentes, Subintendentes y Directores Generales."
    , funcionesAsociadas := ["puedeDelegarSuperBancosArt1"] }
  , { unidadId := "art-2", categoria := .regla_determinista
    , resumen := "Conformación de la Junta Consultiva de la Superintendencia de Bancos por 5 personas ecuatorianas sin conflicto de interés."
    , funcionesAsociadas := ["esValidaJuntaConsultivaArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista
    , resumen := "Ampliación del plazo de calificación en el Art. 42 LGB de 42 días a 90 días."
    , funcionesAsociadas := ["calificacionEnPlazoArt3"] }
  , { unidadId := "art-4", categoria := .regla_determinista
    , resumen := "Prohibición de suscripción y transferencia de acciones bancarias a procesados en juicio plenario por tráfico ilícito de drogas y nulidad."
    , funcionesAsociadas := ["transferenciaAccionesBancariasValidaArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista
    , resumen := "Inscripción de aumentos de capital en el Registro Mercantil y exención de impuestos/derechos tras inscribirse el capital autorizado."
    , funcionesAsociadas := ["exentoDerechosInscripcionCapitalArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Capitalización de superávit por revalorización de activos fijos condicionada a aumento en efectivo equivalente y cómputo patrimonial hasta 50 %."
    , funcionesAsociadas := ["capitalizacionSuperavitValidaArt6", "superavitComputablePatrimonioArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista
    , resumen := "Requisito previo de elevación de capital suscrito y pagado para apertura de sucursales bancarias."
    , funcionesAsociadas := ["cumpleCapitalAperturaSucursalArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Facultad del Superintendente de Bancos para prohibir o limitar distribución de utilidades netas según situación financiera."
    , funcionesAsociadas := ["puedeLimitarDistribucionUtilidadesArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Multas personales a administradores y funcionarios bancarios entre 5 y 100 SMVG por operaciones prohibidas o exceso de límites."
    , funcionesAsociadas := ["multaPersonalAdminValidaArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Suspensión o remoción de administradores y auditores por causas graves con opinión favorable de Junta Consultiva tras 15 días sin resolución del Directorio."
    , funcionesAsociadas := ["puedeSuperSuspenderORemoverArt10"] }
  , { unidadId := "art-11", categoria := .no_operativa
    , resumen := "Supresión del último inciso del Art. 88 de la Ley General de Bancos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Publicación obligatoria de balance general y estado de pérdidas y ganancias dentro de los 30 días posteriores al cierre del ejercicio."
    , funcionesAsociadas := ["publicacionBalanceOportunaArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Facultad del Superintendente de Bancos para ordenar cambio anticipado de firma auditora por violación de PCGA o legalidad."
    , funcionesAsociadas := ["puedeOrdenarCambioAuditorArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista
    , resumen := "Autorización de pólizas de acumulación y otras formas de captación definidas por la Junta Monetaria."
    , funcionesAsociadas := ["captacionAutorizadaArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Sustitución del interés aplicable en el penúltimo inciso del Art. 174 por la tasa fijada por la Junta Monetaria."
    , funcionesAsociadas := ["interesPenultimoArt174Art15"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Reducción de umbral al 20 % en el Art. 176 y limitación de concentraciones de crédito con partes vinculadas."
    , funcionesAsociadas := ["concentracionVinculadaPermitidaArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista
    , resumen := "Actualización de multas del Art. 253 inc. 1 al rango de 5 a 100 SMVG."
    , funcionesAsociadas := ["multaArt253ValidaArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Exención total del impuesto a la renta por 3 años sobre utilidades capitalizadas en fusión bancaria y exención de tributos de escritura."
    , funcionesAsociadas := ["exencionIRFusionBancariaArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Vigilancia de la Superintendencia de Bancos sobre compañías o grupos empresariales con ≥ 20 % de acciones o mayoría de directorio."
    , funcionesAsociadas := ["sujetaVigilanciaGrupoEmpresarialArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista
    , resumen := "Líneas de crédito al sector informal y microempresa mediante Cooperativas de Ahorro y Crédito y Mutualistas."
    , funcionesAsociadas := ["creditoSectorInformalHabilitadoArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista
    , resumen := "Programas de estabilización bancaria dispuestos por la Junta Monetaria y suspensión por el BCE ante incumplimiento."
    , funcionesAsociadas := ["bcePuedeSuspenderOperacionesArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Presentación anual del Programa de Crédito por el Banco Central a la Junta Monetaria hasta el 31 de enero."
    , funcionesAsociadas := ["programaCreditoAnualEnPlazoArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Habilitación de tasas de interés reajustables para préstamos a mediano y largo plazo bajo condiciones de Junta Monetaria."
    , funcionesAsociadas := ["tasaReajustableContratoValidaArt23"] }
  , { unidadId := "art-24", categoria := .no_operativa
    , resumen := "Derogatoria del segundo inciso del artículo 161."
    , funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .regla_derrotable
    , resumen := "Prohibición de sobregiros salvo mayoría de 2/3 y voto del Presidente de JM, y restricción de ayudas/donaciones del BCE salvo proyectos taxativos."
    , funcionesAsociadas := ["puedeBCEConcederSobregiroArt25", "puedeBCEConcederAyudaArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Multa por deficiencia semanal de encaje mínimo a tasa ≥ máxima activa más recargo de mora."
    , funcionesAsociadas := ["multaEncajeSemanalValidaArt26"] }
  , { unidadId := "art-27", categoria := .regla_derrotable
    , resumen := "Impuesto adicional del 8 % sobre el impuesto a la renta causado para el Fondo de Salvamento del Patrimonio Cultural (excepto Guayaquil, Portoviejo y Cap. XXIV)."
    , funcionesAsociadas := ["impuestoFondoSalvamentoArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista
    , resumen := "Avalúos municipales especiales por expropiación/permuta o plan general deficiente (sectorial y máximo 1 vez al año)."
    , funcionesAsociadas := ["procedeAvaluoEspecialMunicipalArt28"] }
  , { unidadId := "art-29", categoria := .no_operativa
    , resumen := "Derogatoria del artículo 95 de la Ley 104 reformatoria de la Ley de Régimen Municipal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .regla_determinista
    , resumen := "Sustitución del impuesto del 1,5 por mil al capital en giro por el impuesto del 1,5 por mil anual sobre los activos totales."
    , funcionesAsociadas := ["impuestoActivosTotalesBrutoArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Sujetos activos municipales del impuesto del 1,5 por mil y prorrateo intercantonal según ingresos brutos."
    , funcionesAsociadas := ["impuestoProporcionalCantonArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Sujetos pasivos obligados a llevar contabilidad y deducción de pasivos corrientes hasta 1 año y contingentes."
    , funcionesAsociadas := ["baseImponibleActivosTotalesArt32"] }
  , { unidadId := "art-33", categoria := .regla_derrotable
    , resumen := "Exenciones taxativas del impuesto a activos totales y exclusión de exoneraciones previstas en leyes especiales."
    , funcionesAsociadas := ["fraccionGravadaActivosTotalesArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Ejercicio anual del 1,5 por mil y plazo de pago hasta 30 días después de la fecha límite del impuesto a la renta."
    , funcionesAsociadas := ["pagoActivosTotalesEnPlazoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Aplicación supletoria del Código Tributario al capítulo del impuesto sobre activos totales."
    , funcionesAsociadas := ["supletorioCodigoTributarioArt35"] }
  , { unidadId := "art-36", categoria := .no_operativa
    , resumen := "Derogatoria del Art. 15 de la Ley 153 y Decreto Ejecutivo No. 97."
    , funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .definicion
    , resumen := "Definición de interés reajustable en el Art. 2136 del Código Civil según tasas de la Junta Monetaria."
    , funcionesAsociadas := ["interesReajustableCivilValidoArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Interés moratorio tributario anual ≥ tasa activa libre contratación, liquidado por mes o fracción sin liquidaciones diarias, aplicable a sector público e IESS."
    , funcionesAsociadas := ["mesesMoraComputablesArt38", "aplicaSistemaMoraArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista
    , resumen := "Prohibición de conceder facilidades de pago sobre tributos percibidos y retenidos por agentes de percepción y retención."
    , funcionesAsociadas := ["procedeFacilidadesPagoArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Reducción de plazos de facilidades de pago del Art. 154 CT a hasta 6 meses (ordinario) y hasta 24 meses (excepcional)."
    , funcionesAsociadas := ["plazoFacilidadPagoValidoArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Clausura del establecimiento del agente de percepción por falta de entrega de tributos recaudados en plazo mayor a 3 meses."
    , funcionesAsociadas := ["procedeClausuraAgentePercepcionArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Exención de obligación de llevar contabilidad con capital < 20 SMVG o ingresos brutos anuales < 100 SMVG."
    , funcionesAsociadas := ["exentoLlevarContabilidadArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Sistema de Estimación Objetiva Global mediante juntas mixtas (3 Min. Finanzas + 3 contribuyentes) desde el ejercicio 1988."
    , funcionesAsociadas := ["juntaMixtaEstimacionValidaArt43"] }
  , { unidadId := "art-44", categoria := .regla_derrotable
    , resumen := "Responsabilidad por declaración tributaria; correcciones admisibles solo por mayor valor antes de fiscalización con recargo del 20 % en mora."
    , funcionesAsociadas := ["admisibleCorreccionDeclaracionArt44", "tasaInteresCorreccionArt44"] }
  , { unidadId := "art-45", categoria := .regla_derrotable
    , resumen := "Exoneración de declarar renta para domiciliados en exterior sujetos a retención, ingresos ≤ 30 SMVG o ≥ 90 % en relación de dependencia."
    , funcionesAsociadas := ["obligadoDeclararRentaArt45"] }
  , { unidadId := "art-46", categoria := .no_operativa
    , resumen := "Derogatoria de los artículos 85 y 86 de la Ley de Impuesto a la Renta."
    , funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Remisión al Reglamento del Presidente de la República para plazos, lugares y forma de declaraciones de renta."
    , funcionesAsociadas := ["formaDeclaracionPorReglamentoArt47"] }
  , { unidadId := "art-48", categoria := .no_operativa
    , resumen := "Derogatoria de los artículos 88 y 89 de la Ley de Impuesto a la Renta."
    , funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .regla_determinista
    , resumen := "Anticipo de impuesto a la renta del 80 % menos retenciones, recargo del 20 % por omisión y reducción por caída estimada ≥ 30 %."
    , funcionesAsociadas := ["anticipoIRCalculadoArt49", "cobroAnticipoOmitidoDGRArt49", "puedeSolicitarReduccionAnticipoArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista
    , resumen := "Remisión al Art. 20 del Código Tributario para intereses sobre impuesto a la renta y adicionales."
    , funcionesAsociadas := ["aplicaInteresArt20CTArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Multa por presentación tardía de declaraciones: 5 %/mes (tope 100 %) sobre impuesto, o 0,1 %/mes (tope 5 %) sobre ingresos brutos, más 20 % si cobra DGR."
    , funcionesAsociadas := ["multaDeclaracionTardiaArt51"] }
  , { unidadId := "art-52", categoria := .no_operativa
    , resumen := "Derogatoria de los artículos 113 a 120, 122 a 125, 127, 131 y 133 a 146 de la Ley de Impuesto a la Renta."
    , funcionesAsociadas := [] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Exención de rendimientos de títulos fiduciarios del Estado y dividendos de trabajadores hasta 1 SMVG."
    , funcionesAsociadas := ["dividendoExentoArt53"] }
  , { unidadId := "art-54", categoria := .regla_derrotable
    , resumen := "Impuesto único del 8 % sin rebajas sobre rendimientos financieros de instituciones financieras; exclusión de letras/pagarés no financieros."
    , funcionesAsociadas := ["impuestoUnicoRendimientoArt54"] }
  , { unidadId := "art-55", categoria := .definicion
    , resumen := "Referencia legal al Salario Mínimo Vital General vigente al 1ro. de enero de cada año."
    , funcionesAsociadas := ["smvgReferenciaAnualArt55"] }
  , { unidadId := "art-56", categoria := .regla_mixta
    , resumen := "Régimen de retención en la fuente (8 % rendimientos Art. 63, 10 % mutuos no financieros, tope 10 % retención general) y multa del 5 % por falta de comprobante."
    , funcionesAsociadas := ["retencionRendimientoArt56", "porcentajeRetencionGeneralValidoArt56", "multaNoExpedirComprobanteArt56"] }
  , { unidadId := "art-57", categoria := .no_operativa
    , resumen := "Derogatoria del Decreto Supremo No. 1888 y Acuerdo No. 200."
    , funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Carácter de título suficiente para ejecución coactiva de declaraciones y liquidaciones del Impuesto a las Transacciones Mercantiles."
    , funcionesAsociadas := ["habilitaEjecucionCoactivaITMArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Aplicación de los Arts. 82 LIR, 47 y 51 LCTF y 20 CT al Impuesto a las Transacciones Mercantiles."
    , funcionesAsociadas := ["regimenSupletorioITMArt59"] }
  , { unidadId := "art-60", categoria := .no_operativa
    , resumen := "Derogatoria de artículos de la Ley de Timbres y Tasas Postales y Telegráficas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-61", categoria := .no_operativa
    , resumen := "Derogatoria de tarifas del artículo 41 de la Ley de Timbres y Tasas Postales y Telegráficas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Tarifa del impuesto de timbres: 5 % SMVG indeterminada; exento ≤ 10 SMVG; 1,6 % sobre exceso (mín. 5 % SMVG) y prorrateo a 12 meses en letras/pagarés."
    , funcionesAsociadas := ["impuestoTimbresArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista
    , resumen := "Eliminación de papel lineado y timbres móviles y sustitución obligatoria por papel simple."
    , funcionesAsociadas := ["usoPapelSimpleObligatorioArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Pago en dinero del impuesto de timbres y acreditación mediante declaración."
    , funcionesAsociadas := ["acreditacionPagoTimbresArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Cancelación de timbres en el momento de presentación de la declaración ante entidades recaudadoras autorizadas."
    , funcionesAsociadas := ["cancelacionTimbresOportunaArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Prohibición de tramitar documentos sujetos a timbres sin acreditar declaración y pago."
    , funcionesAsociadas := ["puedeTramitarDocumentoTimbreArt66"] }
  , { unidadId := "art-67", categoria := .regla_derrotable
    , resumen := "Prohibición a registradores de inscribir documentos sujetos a timbres sin pago, salvo exención legal u orden judicial con aviso a DGR."
    , funcionesAsociadas := ["puedeInscribirDocumentoTimbreArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "Derogatoria de timbres especiales con excepción del timbre de la Ley 102 recaudado por la Federación Nacional de Abogados."
    , funcionesAsociadas := ["recaudacionTimbreAbogadosMensualArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Subsistencia de cobro de timbres especiales no previstos en la Ley de Timbres y timbre de bebidas alcohólicas."
    , funcionesAsociadas := ["mantieneCobroTimbresEspecialesArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista
    , resumen := "Autorización a instituciones bancarias bajo SuperBancos para recibir declaraciones y recaudar tributos mediante convenios."
    , funcionesAsociadas := ["bancoAutorizadoRecaudarArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Interés moratorio diario a bancos recaudadores por consignación tardía, duplicado (x2) si el valor informado es inferior al pagado."
    , funcionesAsociadas := ["factorMoraBancoRecaudadorArt71"] }
  , { unidadId := "art-72", categoria := .no_operativa
    , resumen := "Derogatoria del artículo 16 de la Ley de Compañías Financieras."
    , funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .no_operativa
    , resumen := "Derogatoria del artículo 4 de la Ley 07."
    , funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .no_operativa
    , resumen := "Derogatoria del artículo 156 de la Ley de Impuesto a la Renta."
    , funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley No. 89 sobre la Cédula de Control Tributario."
    , funcionesAsociadas := [] }
  , { unidadId := "art-76", categoria := .regla_derrotable
    , resumen := "Inscripción obligatoria en el RUC para sector público, FF.AA., Policía y personas jurídicas con o sin fines de lucro; facultativa para organismos internacionales y embajadas."
    , funcionesAsociadas := ["obligadoInscripcionRUCArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista
    , resumen := "Baja en 6 meses por la DGR de títulos de crédito prescritos o de cuantía hasta 5.000 sucres."
    , funcionesAsociadas := ["procedeBajaTituloCreditoArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "Extensión del impuesto de la Ley 139 a tarjetas de crédito diferido, compra de cartera, descuentos de letras y reportos."
    , funcionesAsociadas := ["gravadoImpuestoLey139Art78"] }
  , { unidadId := "art-79", categoria := .regla_determinista
    , resumen := "Impuesto del 0,50 % anual a favor de SOLCA sobre operaciones de crédito y distribución 50 % Guayaquil, 33 % Quito, 12 % Cuenca y 5 % Loja."
    , funcionesAsociadas := ["impuestoSOLCAArt79", "distribucionSOLCAArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista
    , resumen := "Eliminación absoluta de exoneraciones del impuesto unificado a operaciones de crédito en moneda nacional."
    , funcionesAsociadas := ["sujetoImpuestoUnificadoSinExencionArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista
    , resumen := "Derogatoria de exoneraciones del Art. 2 del D.L. 52 sujetando toda operación de crédito al impuesto unificado sin excepción."
    , funcionesAsociadas := ["sujetoImpuestoDecreto52SinExencionArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista
    , resumen := "Tipo penal de prisión de 6 a 24 meses para representantes legales reincidentes que no depositen tributos percibidos o retenidos."
    , funcionesAsociadas := ["penaPrisionReincidenciaValidaArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista
    , resumen := "Plazo hasta 30-06-1989 (prorrogable al 31-12-1989) para aumento de capital mínimo societario bajo sanción de disolución."
    , funcionesAsociadas := ["enPlazoAumentoCapitalArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista
    , resumen := "Exoneración total tributaria y arancelaria para importaciones de agua potable del Sector Público con acuerdo del Ministerio de Finanzas."
    , funcionesAsociadas := ["exentoImportacionAguaPotableArt84"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Remisión de intereses, multas y recargos tributarios y del IESS: 100 % (≤ 30 días), 80 % (≤ 60 días) y 60 % (≤ 90 días)."
    , funcionesAsociadas := ["exoneracionMoraDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Regularización de declaraciones omitidas de 1987 y anteriores con exoneración de 100 % / 80 % / 60 % en plazos de 30 / 60 / 90 días."
    , funcionesAsociadas := ["exoneracionDeclaracionOmitidaDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Desistimiento de recursos tributarios en 90 días con descuento del 25 % del impuesto discutido y remisión 100/80/60 % de intereses y multas."
    , funcionesAsociadas := ["montoAPagarDesistimientoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Sujeción de declaraciones presentadas desde el 01-01-1989 a las formalidades de esta Ley aunque correspondan a 1988."
    , funcionesAsociadas := ["formalidadDeclaracionNuevaLeyDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista
    , resumen := "Fijación inicial del porcentaje de retención por el Ministro de Finanzas en los primeros 15 días de enero de 1989."
    , funcionesAsociadas := ["plazoFijacionRetencionEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista
    , resumen := "Plazo hasta el 31-12-1990 para que los bancos ajusten su capital conforme al Art. 7."
    , funcionesAsociadas := ["enPlazoAjusteCapitalBancosDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista
    , resumen := "Continuidad de concesionarios con patente vigente para venta de formularios y especies valoradas del Ministerio de Finanzas."
    , funcionesAsociadas := ["habilitadoVentaFormulariosDT7"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Entrada en vigencia especial a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_exentos_salvamento_patrimonial_art27 :
    ∀ (ir : CentavosUSD),
      impuestoFondoSalvamentoArt27 .guayaquil false ir = ⟨0⟩ ∧
      impuestoFondoSalvamentoArt27 .portoviejo false ir = ⟨0⟩ := by
  intro ir
  exact ⟨rfl, rfl⟩

theorem thm_prohibido_facilidades_agentes_art39 :
    procedeFacilidadesPagoArt39 true = false := by
  rfl

theorem thm_timbres_hasta_10_smvg_exentos_art62 :
    ∀ (cuantia smvg : CentavosUSD) (meses : Meses),
      cuantia.valor ≤ 10 * smvg.valor →
      impuestoTimbresArt62 false false cuantia smvg meses = ⟨0⟩ := by
  intro cuantia smvg meses h
  unfold impuestoTimbresArt62 topeExencionTimbresSMVGArt62
  simp [h]

theorem thm_distribucion_solca_suma_100_art79 :
    cuotaGuayaquilBpsArt79.valor + cuotaQuitoBpsArt79.valor +
    cuotaCuencaBpsArt79.valor + cuotaLojaBpsArt79.valor = 10000 := by
  rfl

theorem thm_exoneracion_mora_monotona_dt1 :
    ∀ (d1 d2 : Dias),
      d1.valor ≤ d2.valor →
      (exoneracionMoraDT1 d2).valor ≤ (exoneracionMoraDT1 d1).valor := by
  intro d1 d2 h
  unfold exoneracionMoraDT1 exoneracionInteresesMultasPorPlazo
  unfold plazoTramo1DiasDT plazoTramo2DiasDT plazoTramo3DiasDT
  unfold exoneracionTramo1BpsDT exoneracionTramo2BpsDT exoneracionTramo3BpsDT
  dsimp only
  by_cases h2_30 : d2.valor ≤ 30
  · have h1_30 : d1.valor ≤ 30 := by omega
    simp [h2_30, h1_30]
  · by_cases h2_60 : d2.valor ≤ 60
    · by_cases h1_30 : d1.valor ≤ 30
      · simp [h2_30, h2_60, h1_30]
      · have h1_60 : d1.valor ≤ 60 := by omega
        simp [h2_30, h2_60, h1_30, h1_60]
    · by_cases h2_90 : d2.valor ≤ 90
      · by_cases h1_30 : d1.valor ≤ 30
        · simp [h2_30, h2_60, h2_90, h1_30]
        · by_cases h1_60 : d1.valor ≤ 60
          · simp [h2_30, h2_60, h2_90, h1_30, h1_60]
          · have h1_90 : d1.valor ≤ 90 := by omega
            simp [h2_30, h2_60, h2_90, h1_30, h1_60, h1_90]
      · by_cases h1_30 : d1.valor ≤ 30
        · simp [h2_30, h2_60, h2_90, h1_30]
        · by_cases h1_60 : d1.valor ≤ 60
          · simp [h2_30, h2_60, h2_90, h1_30, h1_60]
          · by_cases h1_90 : d1.valor ≤ 90
            · simp [h2_30, h2_60, h2_90, h1_30, h1_60, h1_90]
            · simp [h2_30, h2_60, h2_90, h1_30, h1_60, h1_90]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

-- Fronteras Arts. 1 - 26
example :
    puedeDelegarSuperBancosArt1 .intendenteGeneral = true ∧
    puedeDelegarSuperBancosArt1 .otroCargo = false ∧
    esValidaJuntaConsultivaArt2 true true true true 4 = false ∧
    esValidaJuntaConsultivaArt2 true true true true 5 = true ∧
    esValidaJuntaConsultivaArt2 true true true true 6 = false ∧
    calificacionEnPlazoArt3 ⟨89⟩ = true ∧
    calificacionEnPlazoArt3 ⟨90⟩ = true ∧
    calificacionEnPlazoArt3 ⟨91⟩ = false ∧
    transferenciaAccionesBancariasValidaArt4 false = true ∧
    transferenciaAccionesBancariasValidaArt4 true = false ∧
    exentoDerechosInscripcionCapitalArt5 1 100 100 = true ∧
    exentoDerechosInscripcionCapitalArt5 1 101 100 = false ∧
    capitalizacionSuperavitValidaArt6 ⟨100⟩ ⟨100⟩ = true ∧
    capitalizacionSuperavitValidaArt6 ⟨100⟩ ⟨99⟩ = false ∧
    superavitComputablePatrimonioArt6 ⟨10000⟩ ⟨5000⟩ = ⟨5000⟩ ∧
    superavitComputablePatrimonioArt6 ⟨10000⟩ ⟨5001⟩ = ⟨5000⟩ ∧
    superavitComputablePatrimonioArt6 ⟨10000⟩ ⟨4999⟩ = ⟨4999⟩ ∧
    cumpleCapitalAperturaSucursalArt7 ⟨500⟩ ⟨500⟩ true = true ∧
    cumpleCapitalAperturaSucursalArt7 ⟨499⟩ ⟨500⟩ true = false ∧
    puedeLimitarDistribucionUtilidadesArt8 true = true ∧
    multaPersonalAdminValidaArt9 4 = false ∧
    multaPersonalAdminValidaArt9 5 = true ∧
    multaPersonalAdminValidaArt9 6 = true ∧
    multaPersonalAdminValidaArt9 99 = true ∧
    multaPersonalAdminValidaArt9 100 = true ∧
    multaPersonalAdminValidaArt9 101 = false ∧
    puedeSuperSuspenderORemoverArt10 true true true false ⟨14⟩ = false ∧
    puedeSuperSuspenderORemoverArt10 true true true false ⟨15⟩ = true ∧
    puedeSuperSuspenderORemoverArt10 true true true false ⟨16⟩ = true ∧
    publicacionBalanceOportunaArt12 ⟨29⟩ true = true ∧
    publicacionBalanceOportunaArt12 ⟨30⟩ true = true ∧
    publicacionBalanceOportunaArt12 ⟨31⟩ true = false ∧
    puedeOrdenarCambioAuditorArt13 true = true ∧
    captacionAutorizadaArt14 true = true ∧
    interesPenultimoArt174Art15 ⟨1200⟩ = ⟨1200⟩ ∧
    concentracionVinculadaPermitidaArt16 ⟨1999⟩ true = true ∧
    concentracionVinculadaPermitidaArt16 ⟨2000⟩ true = true ∧
    concentracionVinculadaPermitidaArt16 ⟨2001⟩ true = false ∧
    multaArt253ValidaArt17 4 = false ∧
    multaArt253ValidaArt17 5 = true ∧
    multaArt253ValidaArt17 100 = true ∧
    multaArt253ValidaArt17 101 = false ∧
    exencionIRFusionBancariaArt18 true true ⟨2⟩ = true ∧
    exencionIRFusionBancariaArt18 true true ⟨3⟩ = true ∧
    exencionIRFusionBancariaArt18 true true ⟨4⟩ = false ∧
    sujetaVigilanciaGrupoEmpresarialArt19 ⟨1999⟩ false false = false ∧
    sujetaVigilanciaGrupoEmpresarialArt19 ⟨2000⟩ false false = true ∧
    sujetaVigilanciaGrupoEmpresarialArt19 ⟨2001⟩ false false = true ∧
    creditoSectorInformalHabilitadoArt20 true true = true ∧
    bcePuedeSuspenderOperacionesArt21 true true true = true ∧
    programaCreditoAnualEnPlazoArt22 ⟨1990, 1, 30⟩ = true ∧
    programaCreditoAnualEnPlazoArt22 ⟨1990, 1, 31⟩ = true ∧
    programaCreditoAnualEnPlazoArt22 ⟨1990, 1, 32⟩ = false ∧
    programaCreditoAnualEnPlazoArt22 ⟨1990, 2, 1⟩ = false ∧
    tasaReajustableContratoValidaArt23 true true true = true ∧
    puedeBCEConcederSobregiroArt25 2 3 true = true ∧
    puedeBCEConcederSobregiroArt25 1 3 true = false ∧
    puedeBCEConcederAyudaArt25 .museosBCE true = true ∧
    puedeBCEConcederAyudaArt25 .personaAjena true = false ∧
    multaEncajeSemanalValidaArt26 true ⟨1500⟩ ⟨1200⟩ ⟨300⟩ = true ∧
    multaEncajeSemanalValidaArt26 true ⟨1499⟩ ⟨1200⟩ ⟨300⟩ = false := by
  decide

-- Fronteras Arts. 27 - 41
example :
    impuestoFondoSalvamentoArt27 .otraCapitalProvincial false ⟨10000⟩ = ⟨800⟩ ∧
    impuestoFondoSalvamentoArt27 .guayaquil false ⟨10000⟩ = ⟨0⟩ ∧
    procedeAvaluoEspecialMunicipalArt28 true true .planGeneralDeficiente 0 = true ∧
    procedeAvaluoEspecialMunicipalArt28 true true .planGeneralDeficiente 1 = false ∧
    impuestoActivosTotalesBrutoArt30 ⟨10000⟩ = ⟨15⟩ ∧
    impuestoProporcionalCantonArt31 ⟨1500⟩ 1 3 = ⟨500⟩ ∧
    baseImponibleActivosTotalesArt32 true ⟨1000⟩ ⟨200⟩ ⟨100⟩ = ⟨700⟩ ∧
    fraccionGravadaActivosTotalesArt33 .contribuyenteOrdinario ⟨0⟩ ⟨700⟩ = ⟨700⟩ ∧
    fraccionGravadaActivosTotalesArt33 .artesanoAcuerdoInterministerial ⟨0⟩ ⟨700⟩ = ⟨0⟩ ∧
    pagoActivosTotalesEnPlazoArt34 ⟨29⟩ = true ∧
    pagoActivosTotalesEnPlazoArt34 ⟨30⟩ = true ∧
    pagoActivosTotalesEnPlazoArt34 ⟨31⟩ = false ∧
    supletorioCodigoTributarioArt35 false = true ∧
    interesReajustableCivilValidoArt37 true = true ∧
    mesesMoraComputablesArt38 2 true = 3 ∧
    aplicaSistemaMoraArt38 .moraPatronalIESS ⟨1400⟩ ⟨1400⟩ = true ∧
    procedeFacilidadesPagoArt39 false = true ∧
    procedeFacilidadesPagoArt39 true = false ∧
    plazoFacilidadPagoValidoArt40 ⟨5⟩ false = true ∧
    plazoFacilidadPagoValidoArt40 ⟨6⟩ false = true ∧
    plazoFacilidadPagoValidoArt40 ⟨7⟩ false = false ∧
    plazoFacilidadPagoValidoArt40 ⟨23⟩ true = true ∧
    plazoFacilidadPagoValidoArt40 ⟨24⟩ true = true ∧
    plazoFacilidadPagoValidoArt40 ⟨25⟩ true = false ∧
    procedeClausuraAgentePercepcionArt41 ⟨2⟩ false = false ∧
    procedeClausuraAgentePercepcionArt41 ⟨3⟩ false = false ∧
    procedeClausuraAgentePercepcionArt41 ⟨4⟩ false = true := by
  decide

-- Fronteras Arts. 42 - 59
example :
    exentoLlevarContabilidadArt42 19 100 = true ∧
    exentoLlevarContabilidadArt42 20 100 = false ∧
    exentoLlevarContabilidadArt42 20 99 = true ∧
    juntaMixtaEstimacionValidaArt43 3 3 1988 = true ∧
    juntaMixtaEstimacionValidaArt43 2 3 1988 = false ∧
    juntaMixtaEstimacionValidaArt43 3 3 1987 = false ∧
    admisibleCorreccionDeclaracionArt44 true false = true ∧
    tasaInteresCorreccionArt44 ⟨10000⟩ = ⟨12000⟩ ∧
    obligadoDeclararRentaArt45 .personaNaturalGeneral 29 ⟨0⟩ = false ∧
    obligadoDeclararRentaArt45 .personaNaturalGeneral 30 ⟨0⟩ = false ∧
    obligadoDeclararRentaArt45 .personaNaturalGeneral 31 ⟨8999⟩ = true ∧
    obligadoDeclararRentaArt45 .personaNaturalGeneral 31 ⟨9000⟩ = false ∧
    formaDeclaracionPorReglamentoArt47 true = true ∧
    anticipoIRCalculadoArt49 ⟨10000⟩ ⟨1000⟩ = ⟨7000⟩ ∧
    cobroAnticipoOmitidoDGRArt49 ⟨10000⟩ = ⟨12000⟩ ∧
    puedeSolicitarReduccionAnticipoArt49 ⟨2999⟩ = false ∧
    puedeSolicitarReduccionAnticipoArt49 ⟨3000⟩ = true ∧
    puedeSolicitarReduccionAnticipoArt49 ⟨3001⟩ = true ∧
    aplicaInteresArt20CTArt50 true = true ∧
    multaDeclaracionTardiaArt51 ⟨10000⟩ ⟨0⟩ 1 true = ⟨500⟩ ∧
    multaDeclaracionTardiaArt51 ⟨10000⟩ ⟨0⟩ 25 true = ⟨10000⟩ ∧
    multaDeclaracionTardiaArt51 ⟨0⟩ ⟨10000⟩ 1 true = ⟨10⟩ ∧
    multaDeclaracionTardiaArt51 ⟨0⟩ ⟨10000⟩ 60 true = ⟨500⟩ ∧
    multaDeclaracionTardiaArt51 ⟨200000⟩ ⟨0⟩ 1 false = ⟨12000⟩ ∧
    dividendoExentoArt53 false 0 = true ∧
    dividendoExentoArt53 false 1 = true ∧
    dividendoExentoArt53 false 2 = false ∧
    impuestoUnicoRendimientoArt54 true ⟨10000⟩ = ⟨800⟩ ∧
    smvgReferenciaAnualArt55 ⟨22000⟩ = ⟨22000⟩ ∧
    retencionRendimientoArt56 true false ⟨10000⟩ = ⟨800⟩ ∧
    retencionRendimientoArt56 false false ⟨10000⟩ = ⟨1000⟩ ∧
    porcentajeRetencionGeneralValidoArt56 ⟨999⟩ = true ∧
    porcentajeRetencionGeneralValidoArt56 ⟨1000⟩ = true ∧
    porcentajeRetencionGeneralValidoArt56 ⟨1001⟩ = false ∧
    multaNoExpedirComprobanteArt56 ⟨10000⟩ = ⟨500⟩ ∧
    habilitaEjecucionCoactivaITMArt58 true = true ∧
    regimenSupletorioITMArt59 true = true := by
  decide

-- Fronteras Arts. 62 - 84 y Disposiciones
example :
    impuestoTimbresArt62 true false ⟨0⟩ ⟨10000⟩ ⟨12⟩ = ⟨500⟩ ∧
    impuestoTimbresArt62 false false ⟨100000⟩ ⟨10000⟩ ⟨12⟩ = ⟨0⟩ ∧
    impuestoTimbresArt62 false false ⟨100001⟩ ⟨10000⟩ ⟨12⟩ = ⟨500⟩ ∧
    impuestoTimbresArt62 false false ⟨1100000⟩ ⟨10000⟩ ⟨12⟩ = ⟨16000⟩ ∧
    impuestoTimbresArt62 false true ⟨1100000⟩ ⟨10000⟩ ⟨11⟩ = ⟨14663⟩ ∧
    impuestoTimbresArt62 false true ⟨1100000⟩ ⟨10000⟩ ⟨12⟩ = ⟨16000⟩ ∧
    usoPapelSimpleObligatorioArt63 true = true ∧
    acreditacionPagoTimbresArt64 true = true ∧
    cancelacionTimbresOportunaArt65 true = true ∧
    puedeTramitarDocumentoTimbreArt66 true = true ∧
    puedeInscribirDocumentoTimbreArt67 false true = true ∧
    recaudacionTimbreAbogadosMensualArt68 true = true ∧
    mantieneCobroTimbresEspecialesArt69 true = true ∧
    bancoAutorizadoRecaudarArt70 true true = true ∧
    factorMoraBancoRecaudadorArt71 false = 1 ∧
    factorMoraBancoRecaudadorArt71 true = 2 ∧
    obligadoInscripcionRUCArt76 .sectorPublicoFFAAyPolicia = true ∧
    obligadoInscripcionRUCArt76 .organismoInternacionalOEmbajada = false ∧
    procedeBajaTituloCreditoArt77 false 4999 ⟨6⟩ = true ∧
    procedeBajaTituloCreditoArt77 false 5000 ⟨6⟩ = true ∧
    procedeBajaTituloCreditoArt77 false 5001 ⟨6⟩ = false ∧
    procedeBajaTituloCreditoArt77 false 5000 ⟨7⟩ = false ∧
    gravadoImpuestoLey139Art78 true = true ∧
    impuestoSOLCAArt79 ⟨10000⟩ = ⟨50⟩ ∧
    distribucionSOLCAArt79 .guayaquil ⟨10000⟩ = ⟨5000⟩ ∧
    distribucionSOLCAArt79 .quito ⟨10000⟩ = ⟨3300⟩ ∧
    distribucionSOLCAArt79 .cuenca ⟨10000⟩ = ⟨1200⟩ ∧
    distribucionSOLCAArt79 .loja ⟨10000⟩ = ⟨500⟩ ∧
    sujetoImpuestoUnificadoSinExencionArt80 true = true ∧
    sujetoImpuestoDecreto52SinExencionArt81 true = true ∧
    penaPrisionReincidenciaValidaArt82 true ⟨5⟩ = false ∧
    penaPrisionReincidenciaValidaArt82 true ⟨6⟩ = true ∧
    penaPrisionReincidenciaValidaArt82 true ⟨24⟩ = true ∧
    penaPrisionReincidenciaValidaArt82 true ⟨25⟩ = false ∧
    enPlazoAumentoCapitalArt83 ⟨1989, 6, 30⟩ false = true ∧
    enPlazoAumentoCapitalArt83 ⟨1989, 7, 1⟩ false = false ∧
    enPlazoAumentoCapitalArt83 ⟨1989, 12, 31⟩ true = true ∧
    enPlazoAumentoCapitalArt83 ⟨1990, 1, 1⟩ true = false ∧
    exentoImportacionAguaPotableArt84 true true true = true ∧
    exoneracionMoraDT1 ⟨29⟩ = ⟨10000⟩ ∧
    exoneracionMoraDT1 ⟨30⟩ = ⟨10000⟩ ∧
    exoneracionMoraDT1 ⟨31⟩ = ⟨8000⟩ ∧
    exoneracionMoraDT1 ⟨60⟩ = ⟨8000⟩ ∧
    exoneracionMoraDT1 ⟨61⟩ = ⟨6000⟩ ∧
    exoneracionMoraDT1 ⟨90⟩ = ⟨6000⟩ ∧
    exoneracionMoraDT1 ⟨91⟩ = ⟨0⟩ ∧
    exoneracionDeclaracionOmitidaDT2 1987 ⟨30⟩ = ⟨10000⟩ ∧
    exoneracionDeclaracionOmitidaDT2 1988 ⟨30⟩ = ⟨0⟩ ∧
    montoAPagarDesistimientoDT3 ⟨10000⟩ ⟨90⟩ = ⟨7500⟩ ∧
    montoAPagarDesistimientoDT3 ⟨10000⟩ ⟨91⟩ = ⟨10000⟩ ∧
    formalidadDeclaracionNuevaLeyDT4 ⟨1989, 1, 1⟩ = true ∧
    formalidadDeclaracionNuevaLeyDT4 ⟨1988, 12, 31⟩ = false ∧
    plazoFijacionRetencionEnPlazoDT5 ⟨1989, 1, 15⟩ = true ∧
    plazoFijacionRetencionEnPlazoDT5 ⟨1989, 1, 16⟩ = false ∧
    enPlazoAjusteCapitalBancosDT6 ⟨1990, 12, 31⟩ = true ∧
    enPlazoAjusteCapitalBancosDT6 ⟨1991, 1, 1⟩ = false ∧
    habilitadoVentaFormulariosDT7 true = true ∧
    leyVigenteDesdeRO true ⟨1988, 12, 29⟩ ⟨1988, 12, 29⟩ = true ∧
    leyVigenteDesdeRO true ⟨1988, 12, 28⟩ ⟨1988, 12, 29⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ControlTributarioYFinanciero
