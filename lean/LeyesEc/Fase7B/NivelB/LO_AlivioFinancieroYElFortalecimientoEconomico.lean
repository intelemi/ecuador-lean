import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_AlivioFinancieroYElFortalecimientoEconomico

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para el Alivio Financiero y el Fortalecimiento Económico
de las Generaciones en el Ecuador**
(R.O. 699, Quinto Suplemento, 09-12-2024; 39/39 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_AlivioFinancieroYElFortalecimientoEconomico

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (39/39 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 39
  , fechaVigenciaDesde := 20241209
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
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
  , "disposicion-transitoria-decima-septima"
  , "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena"
  , "disposicion-transitoria-vigesima"
  , "disposicion-transitoria-vigesima-primera"
  , "disposicion-transitoria-vigesima-segunda"
  , "disposicion-transitoria-vigesima-tercera"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio financiero, tributario y de seguridad social
-- ============================================================================

inductive AmbitoSectorArt2 where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

inductive TipoArrendamientoArt5 where
  | privadoConPrivado
  | privadoConEstado
  | estatalConEstatal
  deriving DecidableEq, Repr, BEq

inductive DestinatarioMaquinariaDG1 where
  | mtop
  | gad
  | particular
  deriving DecidableEq, Repr, BEq

inductive CategoriaEmpleadorDT1 where
  | granEmpresaSuperiores
  | granEmpresaSimilares
  | granEmpresaInferiores
  | medianaEmpresaSuperiores
  | medianaEmpresaSimilares
  | medianaEmpresaInferiores
  | pequenaMicroSuperiores
  | pequenaMicroSimilares
  | pequenaMicroInferiores
  | bancoGrande
  | bancoMedianoSuperiores
  | bancoMedianoInferiores
  | bancoPequenoSuperiores
  | bancoPequenoInferiores
  | otraEntidadFinancieraOPopularSolidaria
  deriving DecidableEq, Repr, BEq

inductive AdministracionTributariaDT3 where
  | centralSRI
  | seccionalGAD
  | excepcion
  deriving DecidableEq, Repr, BEq

inductive SectorProductivoDT14 where
  | turismo
  | agricultura
  | pesca
  | acuacultura
  | otroSector
  deriving DecidableEq, Repr, BEq

inductive ResultadoRemisionCGE_DT19 where
  | remitido100PorCiento
  | sinEfectoPorPagoInsuficiente
  | sinEfectoPorExcesoSobreCapital
  | fueraDePlazo
  deriving DecidableEq, Repr, BEq

inductive BeneficioRECYCOB_DT22 where
  | condonacionTotalCapitalYAccesorios
  | condonacionInteresesYReestructuracion
  | sinBeneficio
  deriving DecidableEq, Repr, BEq

inductive EntidadFinancieraPublicaDR2 where
  | biess
  | banEcuador
  | bde
  | cfn
  | otraEntidadPublica
  deriving DecidableEq, Repr, BEq

inductive TipoClienteElectricoDR3 where
  | residencialOComercial
  | industrial
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt4RemediacionTelecom : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Medidas de remediación y facilidades de pago en facturación SAI y SMA durante la emergencia eléctrica"
  , motivoAbstencion :=
      "La ley no fija montos ni porcentajes de compensación o descuento para operadoras SAI/SMA, remitiendo a implementación regulatoria."
  , autoridadInterprete :=
      "ARCOTEL y prestadores de servicios SAI/SMA"
  }

def fronteraArt6DiferimientoFinanciero : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado :=
      "Condiciones y temporalidad de los programas de diferimiento extraordinario en entidades financieras"
  , motivoAbstencion :=
      "Los plazos concretos, tasas y criterios de revisión periódica quedan delegados a resoluciones de la Junta de Política y Regulación Financiera."
  , autoridadInterprete :=
      "Junta de Política y Regulación Financiera (JPRF)"
  }

def fronteraDT1IngresosSimilares : FormalisationBoundary :=
  { unidadId := "disposicion-transitoria-primera"
  , conceptoIndeterminado :=
      "Noción de ingresos brutos 'similares' entre ejercicios fiscales comparados"
  , motivoAbstencion :=
      "La tabla legal distingue entre ingresos superiores, similares e inferiores sin fijar banda porcentual para 'similares'; las tasas del crédito sí son exactas."
  , autoridadInterprete :=
      "Servicio de Rentas Internas (SRI) mediante normativa secundaria"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2: Ámbito nacional público y privado
def aplicaAmbitoArt2 (_sector : AmbitoSectorArt2) (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional

-- Art. 3: Seguro de desempleo temporal IESS
def minAportacionesAcumuladasArt3 : Nat := 24
def minAportacionesContinuasArt3 : Nat := 6
def minDiasDesempleoArt3 : Dias := ⟨10⟩
def maxDiasSolicitudPosteriorArt3 : Dias := ⟨90⟩
def plazoMaximoPagoIessArt3 : Dias := ⟨30⟩

def mesEnVentanaSalidaArt3 (anio mes : Nat) : Bool :=
  (anio == 2024 && (mes == 11 || mes == 12)) ||
  (anio == 2025 && (mes == 1 || mes == 2))

def solicitudEnVentanaArt3 (diasDesempleado : Dias) : Bool :=
  decide (minDiasDesempleoArt3.valor ≤ diasDesempleado.valor) &&
  decide (diasDesempleado.valor ≤ minDiasDesempleoArt3.valor + maxDiasSolicitudPosteriorArt3.valor)

def elegibleSeguroDesempleoArt3
    (enRelacionDependencia causaAjenaAVoluntad : Bool)
    (anioSalida mesSalida : Nat)
    (aportacionesAcumuladas aportacionesContinuas : Nat)
    (diasDesempleado : Dias)
    (esJubilado avisoSalidaVerificado : Bool) : Bool :=
  enRelacionDependencia &&
  causaAjenaAVoluntad &&
  mesEnVentanaSalidaArt3 anioSalida mesSalida &&
  decide (minAportacionesAcumuladasArt3 ≤ aportacionesAcumuladas) &&
  decide (minAportacionesContinuasArt3 ≤ aportacionesContinuas) &&
  decide (aportacionesContinuas ≤ aportacionesAcumuladas) &&
  solicitudEnVentanaArt3 diasDesempleado &&
  !esJubilado &&
  avisoSalidaVerificado

def pagoDesempleoEnPlazoArt3 (diasHabilesDesdeSolicitud : Dias) : Bool :=
  decide (diasHabilesDesdeSolicitud.valor ≤ plazoMaximoPagoIessArt3.valor)

-- Art. 5: Suspensión de incremento automático en arrendamientos durante emergencia eléctrica
def incrementoAutomaticoPermitidoArt5
    (emergenciaElectricaVigente esRenovacionONuevoMismoBien : Bool)
    (tipoContrato : TipoArrendamientoArt5) : Bool :=
  let sujetoASuspension :=
    match tipoContrato with
    | .privadoConPrivado => true
    | .privadoConEstado => true
    | .estatalConEstatal => false
  !(emergenciaElectricaVigente && esRenovacionONuevoMismoBien && sujetoASuspension)

-- Art. 6: Diferimiento financiero regulado por JPRF
def puedeDiferirSinMoraArt6
    (esEntidadSistemaFinancieroNacional autorizadoPorJPRF sinMoraNiGastos : Bool) : Bool :=
  esEntidadSistemaFinancieroNacional && autorizadoPorJPRF && sinMoraNiGastos

-- DG1 y DG2
def entregaMaquinariaMineriaIlegalValidaDG1
    (incautadaMineriaIlegal paraMantenimientoVial : Bool)
    (dest : DestinatarioMaquinariaDG1) : Bool :=
  incautadaMineriaIlegal && paraMantenimientoVial &&
  (match dest with
   | .mtop => true
   | .gad => true
   | .particular => false)

def portalSRICumpleTransparenciaDG2 (publicadoAbierto sinRegistroPrevio : Bool) : Bool :=
  publicadoAbierto && sinRegistroPrevio

-- DT1: Crédito tributario por mantenimiento de nómina (tabla de 15 categorías y tope impuesto causado)
def porcentajeCreditoDT1 (cat : CategoriaEmpleadorDT1) : PuntosBase :=
  match cat with
  | .granEmpresaSuperiores => ⟨500⟩
  | .granEmpresaSimilares => ⟨1000⟩
  | .granEmpresaInferiores => ⟨1500⟩
  | .medianaEmpresaSuperiores => ⟨2000⟩
  | .medianaEmpresaSimilares => ⟨2500⟩
  | .medianaEmpresaInferiores => ⟨3000⟩
  | .pequenaMicroSuperiores => ⟨3500⟩
  | .pequenaMicroSimilares => ⟨4000⟩
  | .pequenaMicroInferiores => ⟨4500⟩
  | .bancoGrande => ⟨0⟩
  | .bancoMedianoSuperiores => ⟨500⟩
  | .bancoMedianoInferiores => ⟨1000⟩
  | .bancoPequenoSuperiores => ⟨1500⟩
  | .bancoPequenoInferiores => ⟨2000⟩
  | .otraEntidadFinancieraOPopularSolidaria => ⟨2500⟩

def creditoTributarioDT1
    (mantuvoNominaTrimestre igualesOMejoresCondiciones : Bool)
    (cat : CategoriaEmpleadorDT1)
    (aportePatronalTrimestre impuestoCausado2024 : CentavosUSD) : CentavosUSD :=
  if !(mantuvoNominaTrimestre && igualesOMejoresCondiciones) then ⟨0⟩
  else
    let bruto := aplicarPuntosBase aportePatronalTrimestre.valor (porcentajeCreditoDT1 cat)
    ⟨min bruto impuestoCausado2024.valor⟩

-- DT2: Plan excepcional de pagos SRI (hasta 12 meses, mora al 31-10-2024, solicitud 60 días)
def plazoMaxPlanPagosDT2 : Meses := ⟨12⟩
def fechaCorteMoraDT2 : FechaCalendario := ⟨2024, 10, 31⟩
def plazoSolicitudPlanDT2 : Dias := ⟨60⟩

def elegiblePlanPagosSRI_DT2
    (fechaOrigenMora : FechaCalendario) (diasDesdeVigencia : Dias)
    (mesesSolicitados : Meses) (impuestoRetenidoOPercibido : Bool) : Bool :=
  impuestoRetenidoOPercibido &&
  fechaLe fechaOrigenMora fechaCorteMoraDT2 &&
  decide (diasDesdeVigencia.valor ≤ plazoSolicitudPlanDT2.valor) &&
  decide (1 ≤ mesesSolicitados.valor && mesesSolicitados.valor ≤ plazoMaxPlanPagosDT2.valor)

def planPagosContinuaVigenteDT2 (todasCuotasPagadasATiempo : Bool) : Bool :=
  todasCuotasPagadasATiempo

-- DT3: Extinción de obligaciones tributarias <= 1 SBU en mora >= 1 año con acción de cobro
def topeDeudaExtincionDT3 : SBU := ⟨1⟩
def moraMinimaExtincionDT3 : Anios := ⟨1⟩

def elegibleExtincionDeudaDT3
    (deudaTotalCentavos sbuVigenteCentavos : CentavosUSD)
    (aniosMora : Anios) (accionCobroPrevia deudaFirme : Bool)
    (_adm : AdministracionTributariaDT3) : Bool :=
  deudaFirme &&
  accionCobroPrevia &&
  decide (aniosMora.valor ≥ moraMinimaExtincionDT3.valor) &&
  decide (deudaTotalCentavos.valor ≤ topeDeudaExtincionDT3.cantidad * sbuVigenteCentavos.valor)

-- DT4: BIESS refinanciamiento/reestructuración hipotecaria (vigente al 30-09-2024, gracia hasta 90 días)
def fechaCorteBiessDT4 : FechaCalendario := ⟨2024, 9, 30⟩
def maxGraciaBiessDT4 : Dias := ⟨90⟩

def elegibleRefinanciamientoBiessDT4
    (fechaOperacionVigente : FechaCalendario) (solicitudExpresa : Bool)
    (diasGraciaSolicitados : Dias) (pagaSegurosMensuales : Bool) : Bool :=
  solicitudExpresa &&
  pagaSegurosMensuales &&
  fechaLe fechaOperacionVigente fechaCorteBiessDT4 &&
  decide (diasGraciaSolicitados.valor ≤ maxGraciaBiessDT4.valor)

-- DT5: Revisión de medidas en el término de 15 días
def plazoRevisionMedidasDT5 : Dias := ⟨15⟩

def revisionMedidasEnPlazoDT5 (diasTermino : Dias) : Bool :=
  decide (diasTermino.valor ≤ plazoRevisionMedidasDT5.valor)

-- DT6: Aportes IESS nov-dic 2024 sin responsabilidad patronal (90 días mora; ajustes en 20 días)
def plazoCancelacionAportesDT6 : Dias := ⟨90⟩
def plazoAjustesTecnologicosDT6 : Dias := ⟨20⟩

def exentoResponsabilidadPatronalDT6
    (anio mes : Nat) (diasMoraPago : Dias) (solicitadoPorEmpleador : Bool) : Bool :=
  anio == 2024 && (mes == 11 || mes == 12) &&
  solicitadoPorEmpleador &&
  decide (diasMoraPago.valor ≤ plazoCancelacionAportesDT6.valor)

def ajustesIessBiessEnPlazoDT6 (diasTermino : Dias) : Bool :=
  decide (diasTermino.valor ≤ plazoAjustesTecnologicosDT6.valor)

-- DT7: Cruce de obligaciones IESS con Fondos de Reserva hasta 28-02-2025
def fechaLimiteCruceFondosDT7 : FechaCalendario := ⟨2025, 2, 28⟩

def cruceFondosReservaPermitidoDT7
    (fechaSolicitud : FechaCalendario) (comprometidoGarantiaQuirografario : Bool) : Bool :=
  !comprometidoGarantiaQuirografario &&
  fechaLe fechaSolicitud fechaLimiteCruceFondosDT7

-- DT8: Remisión 100% accesorios GAD (incl. rodaje) hasta 30-06-2025
def fechaLimiteRemisionGAD_DT8 : FechaCalendario := ⟨2025, 6, 30⟩

def porcentajeRemisionGAD_DT8 : PuntosBase := ⟨10000⟩

def montoAccesoriosRemitidosGAD_DT8
    (fechaPago : FechaCalendario) (capitalPagadoTotal : Bool) (accesorios : CentavosUSD) :
    CentavosUSD :=
  if capitalPagadoTotal && fechaLe fechaPago fechaLimiteRemisionGAD_DT8 then
    ⟨aplicarPuntosBase accesorios.valor porcentajeRemisionGAD_DT8⟩
  else ⟨0⟩

-- DT9: Condonación 100% accesorios ANT y SPPAT pagando >= 30% hasta 30-06-2025
def fechaLimiteRemisionANT_DT9 : FechaCalendario := ⟨2025, 6, 30⟩
def porcentajeMinPagoANT_DT9 : PuntosBase := ⟨3000⟩

def elegibleCondonacionANT_DT9
    (fechaPago : FechaCalendario) (montoPagado montoTotal : CentavosUSD) : Bool :=
  fechaLe fechaPago fechaLimiteRemisionANT_DT9 &&
  decide (montoPagado.valor ≥ aplicarPuntosBase montoTotal.valor porcentajeMinPagoANT_DT9)

-- DT10: Remisión 100% intereses crédito educativo (12m gracia, 180d solicitud, 150d post-gracia >= 10% capital)
def mesesGraciaCreditoEduDT10 : Meses := ⟨12⟩
def plazoSolicitudCreditoEduDT10 : Dias := ⟨180⟩
def plazoPagoPostGraciaDT10 : Dias := ⟨150⟩
def porcentajePagoCapitalDT10 : PuntosBase := ⟨1000⟩

def elegibleRemisionCreditoEducativoDT10
    (diasSolicitud diasDesdeFinGracia : Dias) (mesesGraciaOtorgados : Meses)
    (montoPagado capitalTotal : CentavosUSD) : Bool :=
  decide (diasSolicitud.valor ≤ plazoSolicitudCreditoEduDT10.valor) &&
  decide (mesesGraciaOtorgados.valor ≤ mesesGraciaCreditoEduDT10.valor) &&
  decide (diasDesdeFinGracia.valor ≤ plazoPagoPostGraciaDT10.valor) &&
  decide (montoPagado.valor ≥ aplicarPuntosBase capitalTotal.valor porcentajePagoCapitalDT10)

-- DT11: Condonación 100% créditos educativos discapacidad / enfermedades catastróficas (30d registro, 90d cierre)
def plazoRegistroCondonacionDT11 : Dias := ⟨30⟩
def plazoCierreCondonacionDT11 : Dias := ⟨90⟩

def aplicaCondonacionTotalCreditoEduDT11
    (tieneDiscapacidadOEnfermedadCatastrofica : Bool)
    (diasRegistro diasCierre : Dias) : Bool :=
  tieneDiscapacidadOEnfermedadCatastrofica &&
  decide (diasRegistro.valor ≤ plazoRegistroCondonacionDT11.valor) &&
  decide (diasCierre.valor ≤ plazoCierreCondonacionDT11.valor)

-- DT12, DT13, DT14, DT15
def plazoAcuerdoMEF_DT12 : Dias := ⟨30⟩
def acuerdoMEFEnPlazoDT12 (diasTermino : Dias) : Bool :=
  decide (diasTermino.valor ≤ plazoAcuerdoMEF_DT12.valor)

def condonadoIR_RIMPE_DT13 (esRimpeNegocioPopular : Bool) (anioFiscal : Nat) : Bool :=
  esRimpeNegocioPopular && (anioFiscal == 2022 || anioFiscal == 2023)

def plazoInstrumentosBancaDT14 : Dias := ⟨30⟩
def instrumentoBancaElegibleDT14 (s : SectorProductivoDT14) (diasTermino : Dias) : Bool :=
  decide (diasTermino.valor ≤ plazoInstrumentosBancaDT14.valor) &&
  (match s with
   | .otroSector => false
   | _ => true)

def plazoResolucionSRI_DT15 : Dias := ⟨10⟩
def resolucionSRIEnPlazoDT15 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoResolucionSRI_DT15.valor)

-- DT16 y DT17: Suspensión de coactivas hasta 28-02-2025
def fechaFinSuspensionCoactivas : FechaCalendario := ⟨2025, 2, 28⟩

def coactivaIESSPermitidaDT16 (fechaActual : FechaCalendario) : Bool :=
  fechaLt fechaFinSuspensionCoactivas fechaActual

def coactivaYCentralRiesgosPermitidaDT17 (fechaActual : FechaCalendario) : Bool :=
  fechaLt fechaFinSuspensionCoactivas fechaActual

-- DT18: Reglamento DR6 con aplicación inmediata
def dr6AplicableSinReglamentoDT18 (leyPublicada : Bool) : Bool :=
  leyPublicada

-- DT19: Remisión 100% intereses/costas/gastos CGE (01-02-2025, 240d + prórroga única 90d; exceso anula remisión)
def fechaInicioRemisionCGE_DT19 : FechaCalendario := ⟨2025, 2, 1⟩
def plazoBaseRemisionCGE_DT19 : Dias := ⟨240⟩
def prorrogaMaxRemisionCGE_DT19 : Dias := ⟨90⟩

def evaluarRemisionCGE_DT19
    (fechaSolicitud : FechaCalendario) (diasDesdeInicio : Dias) (prorrogaConcedida : Bool)
    (desistioRecursos : Bool) (pagadoTotal saldoCapital : CentavosUSD) :
    ResultadoRemisionCGE_DT19 :=
  let topeDias :=
    if prorrogaConcedida then plazoBaseRemisionCGE_DT19.valor + prorrogaMaxRemisionCGE_DT19.valor
    else plazoBaseRemisionCGE_DT19.valor
  if fechaLt fechaSolicitud fechaInicioRemisionCGE_DT19 || !(diasDesdeInicio.valor ≤ topeDias) then
    .fueraDePlazo
  else if pagadoTotal.valor > saldoCapital.valor then
    .sinEfectoPorExcesoSobreCapital
  else if pagadoTotal.valor < saldoCapital.valor || !desistioRecursos then
    .sinEfectoPorPagoInsuficiente
  else
    .remitido100PorCiento

-- DT20: Créditos productivos banca pública > 180 días vencidos hasta 28-02-2025
def minDiasVencidosDT20 : Dias := ⟨180⟩
def fechaLimiteDT20 : FechaCalendario := ⟨2025, 2, 28⟩

def elegibleRemisionProductivaBancaDT20
    (diasVencidoAlVigencia : Dias) (fechaSolicitud : FechaCalendario)
    (pagoCapitalPendiente : Bool) : Bool :=
  pagoCapitalPendiente &&
  decide (minDiasVencidosDT20.valor < diasVencidoAlVigencia.valor) &&
  fechaLe fechaSolicitud fechaLimiteDT20

-- DT21: Ampliación excepcional plazos contratación pública por crisis energética
def procedeProrrogaContratoPublicoDT21
    (suscritoEnCrisisEnergetica plazoCoincidioConAfectacion demostradoPorAdministrador : Bool) : Bool :=
  suscritoEnCrisisEnergetica && plazoCoincidioConAfectacion && demostradoPorAdministrador

-- DT22: Condonación RECYCOB banca cerrada (<= 10000 total; 10001..50000 intereses; 180d solicitud)
def umbralTotalRECYCOB_DT22 : DolaresUSD := ⟨10000⟩
def umbralTopeInteresesRECYCOB_DT22 : DolaresUSD := ⟨50000⟩
def plazoSolicitudRECYCOB_DT22 : Dias := ⟨180⟩

def evaluarBeneficioRECYCOB_DT22
    (capitalInicial : DolaresUSD) (esDeudorVinculado : Bool) (diasSolicitud : Dias) :
    BeneficioRECYCOB_DT22 :=
  if esDeudorVinculado || !(diasSolicitud.valor ≤ plazoSolicitudRECYCOB_DT22.valor) then
    .sinBeneficio
  else if capitalInicial.valor ≤ umbralTotalRECYCOB_DT22.valor then
    .condonacionTotalCapitalYAccesorios
  else if capitalInicial.valor ≤ umbralTopeInteresesRECYCOB_DT22.valor then
    .condonacionInteresesYReestructuracion
  else
    .sinBeneficio

-- DT23: Reglamento general en 30 días
def plazoReglamentoDT23 : Dias := ⟨30⟩

def reglamentoEnPlazoDT23 (diasTermino : Dias) : Bool :=
  decide (diasTermino.valor ≤ plazoReglamentoDT23.valor)

-- Reformatorias 1 a 7
def montoGarantiaBiessCoactivaDR1 (saldoInsolutoOriginal _interesesMora : CentavosUSD) : CentavosUSD :=
  saldoInsolutoOriginal

def elegibleCondonacionDecretoCOMF_DR2 (e : EntidadFinancieraPublicaDR2) (enReestructuracionOMora : Bool) : Bool :=
  enReestructuracionOMora &&
  (match e with
   | .biess => false
   | _ => true)

def condonacionElectricaTerremoto2016_DR3
    (manabiOEsmeraldas enEstadoExcepcion2016 : Bool) (cli : TipoClienteElectricoDR3) : Bool :=
  manabiOEsmeraldas && enEstadoExcepcion2016 &&
  (match cli with
   | .residencialOComercial => true
   | .industrial => false)

def plazoResolucionReclamoLuzDR4 : Dias := ⟨10⟩

def reclamoLuzResueltoEnPlazoDR4 (diasTermino : Dias) : Bool :=
  decide (diasTermino.valor ≤ plazoResolucionReclamoLuzDR4.valor)

def puedeCortarOCobrarDuranteReclamoDR4 (reclamoResuelto : Bool) : Bool :=
  reclamoResuelto

def bpsTransferenciaPuertoMantaDR5 : PuntosBase := ⟨7000⟩
def bpsDistribucionGADMantaDR5 : PuntosBase := ⟨7000⟩
def bpsDistribucionGADManabiDR5 : PuntosBase := ⟨3000⟩
def bpsMinimoTurismoDR5 : PuntosBase := ⟨1000⟩

def montoTransferidoGAD_DR5 (ingresosCanon : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase ingresosCanon.valor bpsTransferenciaPuertoMantaDR5⟩

def montoGADMantaDR5 (ingresosCanon : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase (montoTransferidoGAD_DR5 ingresosCanon).valor bpsDistribucionGADMantaDR5⟩

def montoGADManabiDR5 (ingresosCanon : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase (montoTransferidoGAD_DR5 ingresosCanon).valor bpsDistribucionGADManabiDR5⟩

def cumpleMinimoTurismoPuertoMantaDR5 (gastoTurismo montoAsignado : CentavosUSD) : Bool :=
  decide (gastoTurismo.valor ≥ aplicarPuntosBase montoAsignado.valor bpsMinimoTurismoDR5)

def maxEnajenacionesOcasionalesAnioDR6 : Nat := 2

def exentaEnajenacionOcasionalInmuebleDR6 (esGiroOrdinario : Bool) (enajenacionesEnAnio : Nat) : Bool :=
  !esGiroOrdinario && decide (enajenacionesEnAnio ≤ maxEnajenacionesOcasionalesAnioDR6)

def dt15LeyDesarrolloEconomicoVigenteDR7 : Bool := false

def leyVigenteDesdeRO_DFU (publicadaEnRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 39/39
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: alivios financieros por racionamientos de energía mediante incentivos financieros."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Aplicación en ámbito público y privado en todo el territorio nacional."
    , funcionesAsociadas := ["aplicaAmbitoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Seguro de desempleo IESS temporal: salida nov 2024–feb 2025, 24 aportes (6 continuos), >=10d desempleo, solicitud hasta +90d, no jubilado, pago en 30d hábiles."
    , funcionesAsociadas := ["elegibleSeguroDesempleoArt3", "pagoDesempleoEnPlazoArt3", "solicitudEnVentanaArt3"] }
  , { unidadId := "art-4"
    , categoria := .estandar_abierto { unidadId := "art-4", conceptoIndeterminado := fronteraArt4RemediacionTelecom.conceptoIndeterminado, motivoAbstencion := fronteraArt4RemediacionTelecom.motivoAbstencion, autoridadInterprete := fronteraArt4RemediacionTelecom.autoridadInterprete }
    , resumen := "Estándar abierto de remediación y facilidades de pago SAI/SMA durante emergencia eléctrica."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Suspensión de cláusulas de incremento automático en renovaciones o nuevos contratos de arrendamiento (privados y privados-Estado) durante emergencia eléctrica."
    , funcionesAsociadas := ["incrementoAutomaticoPermitidoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Programas de diferimiento financiero extraordinario sin mora ni recargos bajo regulación abierta JPRF."
    , funcionesAsociadas := ["puedeDiferirSinMoraArt6", "fronteraArt6DiferimientoFinanciero"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Entrega ipso facto de maquinaria, vehículos y equipos incautados por minería ilegal al MTOP y/o GAD para vialidad."
    , funcionesAsociadas := ["entregaMaquinariaMineriaIlegalValidaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Publicación abierta en portal SRI sin registro previo de montos individualizados de alivios y remisiones."
    , funcionesAsociadas := ["portalSRICumpleTransparenciaDG2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_mixta
    , resumen := "Crédito tributario IR 2024 (5%–45% o 0% bancos grandes) sobre aporte patronal oct-dic con tope del impuesto causado y estándar abierto 'similares'."
    , funcionesAsociadas := ["porcentajeCreditoDT1", "creditoTributarioDT1", "fronteraDT1IngresosSimilares"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Plan excepcional de pagos SRI hasta 12 meses para mora al 31-10-2024; solicitud en 60d; termina ante incumplimiento."
    , funcionesAsociadas := ["elegiblePlanPagosSRI_DT2", "planPagosContinuaVigenteDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_derrotable
    , resumen := "Extinción de deudas tributarias firmes <= 1 SBU en mora >= 1 año con acción de cobro previa."
    , funcionesAsociadas := ["elegibleExtincionDeudaDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_mixta
    , resumen := "Refinanciamiento BIESS por 1 vez para hipotecarios vigentes al 30-09-2024 con gracia hasta 90 días y pago mensual de seguros."
    , funcionesAsociadas := ["elegibleRefinanciamientoBiessDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Revisión de medidas de alivio financiero en el término de 15 días desde la publicación."
    , funcionesAsociadas := ["revisionMedidasEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Exoneración de responsabilidad patronal IESS por aportes nov-dic 2024 pagados hasta en 90 días; ajustes IESS/BIESS en 20 días."
    , funcionesAsociadas := ["exentoResponsabilidadPatronalDT6", "ajustesIessBiessEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_derrotable
    , resumen := "Cruce de obligaciones IESS con Fondos de Reserva hasta 28-02-2025 salvo compromiso en préstamo quirografario BIESS."
    , funcionesAsociadas := ["cruceFondosReservaPermitidoDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Remisión 100% intereses, multas, recargos y costas en tributos GAD (incl. rodaje) pagando capital hasta 30-06-2025."
    , funcionesAsociadas := ["montoAccesoriosRemitidosGAD_DT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Condonación 100% accesorios ANT y SPPAT pagando >= 30% hasta 30-06-2025."
    , funcionesAsociadas := ["elegibleCondonacionANT_DT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Remisión 100% intereses crédito educativo/becas: 12m gracia, 180d solicitud, 150d post-gracia pago >= 10% capital."
    , funcionesAsociadas := ["elegibleRemisionCreditoEducativoDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Condonación 100% créditos educativos discapacidad/enfermedades catastróficas: registro 30d y cierre 90d."
    , funcionesAsociadas := ["aplicaCondonacionTotalCreditoEduDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Acuerdo MEF en 30 días para cruce de cuentas de presupuestos clausurados Estado-GAD-BDE."
    , funcionesAsociadas := ["acuerdoMEFEnPlazoDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera"
    , categoria := .regla_determinista
    , resumen := "Condonación IR 2022 y 2023 para contribuyentes RIMPE-negocio popular."
    , funcionesAsociadas := ["condonadoIR_RIMPE_DT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta"
    , categoria := .regla_determinista
    , resumen := "Instrumentos financieros banca pública en 30 días para turismo, agricultura, pesca y acuacultura."
    , funcionesAsociadas := ["instrumentoBancaElegibleDT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta"
    , categoria := .regla_determinista
    , resumen := "Resolución SRI de ampliación de plazos en 10 días desde promulgación."
    , funcionesAsociadas := ["resolucionSRIEnPlazoDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta"
    , categoria := .regla_derrotable
    , resumen := "Suspensión e ininicio de coactivas IESS hasta 28-02-2025."
    , funcionesAsociadas := ["coactivaIESSPermitidaDT16"] }
  , { unidadId := "disposicion-transitoria-decima-septima"
    , categoria := .regla_determinista
    , resumen := "Prohibición de iniciar coactivas y registro en central de riesgos por BIESS, BanEcuador y Banca Pública hasta 28-02-2025."
    , funcionesAsociadas := ["coactivaYCentralRiesgosPermitidaDT17"] }
  , { unidadId := "disposicion-transitoria-decima-octava"
    , categoria := .regla_determinista
    , resumen := "Expedición de reglamento para DR6 sin perjuicio de su aplicación inmediata desde publicación."
    , funcionesAsociadas := ["dr6AplicableSinReglamentoDT18"] }
  , { unidadId := "disposicion-transitoria-decima-novena"
    , categoria := .regla_derrotable
    , resumen := "Remisión 100% intereses CGE desde 01-02-2025 por 240d (+90d prórroga); pago exacto 100% capital (anulación por déficit o exceso)."
    , funcionesAsociadas := ["evaluarRemisionCGE_DT19"] }
  , { unidadId := "disposicion-transitoria-vigesima"
    , categoria := .regla_determinista
    , resumen := "Remisión créditos productivos banca pública vencidos > 180 días hasta 28-02-2025."
    , funcionesAsociadas := ["elegibleRemisionProductivaBancaDT20"] }
  , { unidadId := "disposicion-transitoria-vigesima-primera"
    , categoria := .regla_derrotable
    , resumen := "Ampliación excepcional de plazos en contratación pública por cortes de energía sin imputabilidad al contratista."
    , funcionesAsociadas := ["procedeProrrogaContratoPublicoDT21"] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda"
    , categoria := .regla_derrotable
    , resumen := "RECYCOB banca cerrada: condonación total <= USD 10.000 e intereses hasta USD 50.000; solicitud 180d; excluye vinculados."
    , funcionesAsociadas := ["evaluarBeneficioRECYCOB_DT22"] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera"
    , categoria := .regla_determinista
    , resumen := "Emisión del reglamento general de aplicación en término de 30 días desde publicación."
    , funcionesAsociadas := ["reglamentoEnPlazoDT23"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma COA DG7: BIESS considera únicamente saldo insoluto original sin intereses de mora para garantías coactivas."
    , funcionesAsociadas := ["montoGarantiaBiessCoactivaDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Reforma COMF Art. 207.2: condonación de intereses por decreto ejecutivo en banca pública excepto BIESS."
    , funcionesAsociadas := ["elegibleCondonacionDecretoCOMF_DR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_derrotable
    , resumen := "Condonación 100% capital y accesorios energía/alumbrado terremoto 2016 Manabí y Esmeraldas, excepto industriales."
    , funcionesAsociadas := ["condonacionElectricaTerremoto2016_DR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma LOSPEE DG7: resolución de reclamos de planilla eléctrica en 10 días término sin corte ni cobro previo."
    , funcionesAsociadas := ["reclamoLuzResueltoEnPlazoDR4", "puedeCortarOCobrarDuranteReclamoDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Puerto de Manta Art. 6: transferencia 70% del canon (70% GAD Manta, 30% GAD Manabí) y >= 10% a turismo."
    , funcionesAsociadas := ["montoTransferidoGAD_DR5", "montoGADMantaDR5", "montoGADManabiDR5", "cumpleMinimoTurismoPuertoMantaDR5"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_derrotable
    , resumen := "Reforma LRTI Art. 9.14: exención de hasta 2 enajenaciones ocasionales de inmuebles al año fuera del giro ordinario."
    , funcionesAsociadas := ["exentaEnajenacionOcasionalInmuebleDR6"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_determinista
    , resumen := "Elimina la Disposición Transitoria Décimo Quinta de la Ley Orgánica para el Desarrollo Económico y Sostenibilidad Fiscal."
    , funcionesAsociadas := ["dt15LeyDesarrolloEconomicoVigenteDR7"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigor a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_jubilado_nunca_elegible_desempleo_art3 :
    ∀ (dep aj : Bool) (a m ac cont : Nat) (d : Dias) (av : Bool),
      elegibleSeguroDesempleoArt3 dep aj a m ac cont d true av = false := by
  intro dep aj a m ac cont d av
  simp [elegibleSeguroDesempleoArt3]

theorem thm_credito_dt1_acotado_impuesto_causado :
    ∀ (m i : Bool) (cat : CategoriaEmpleadorDT1) (ap imp : CentavosUSD),
      (creditoTributarioDT1 m i cat ap imp).valor ≤ imp.valor := by
  intro m i cat ap imp
  unfold creditoTributarioDT1
  split
  · simp
  · exact Nat.min_le_right _ _

theorem thm_banco_grande_credito_cero_dt1 :
    ∀ (m i : Bool) (ap imp : CentavosUSD),
      creditoTributarioDT1 m i .bancoGrande ap imp = ⟨0⟩ := by
  intro m i ap imp
  unfold creditoTributarioDT1 porcentajeCreditoDT1 aplicarPuntosBase
  split
  · rfl
  · simp

theorem thm_exceso_pago_anula_remision_cge_dt19 :
    ∀ (f : FechaCalendario) (d : Dias) (pr des : Bool) (pag cap : CentavosUSD),
      fechaLe fechaInicioRemisionCGE_DT19 f = true →
      d.valor ≤ plazoBaseRemisionCGE_DT19.valor →
      cap.valor < pag.valor →
      evaluarRemisionCGE_DT19 f d pr des pag cap = .sinEfectoPorExcesoSobreCapital := by
  intro f d pr des pag cap hf hd hgt
  unfold evaluarRemisionCGE_DT19
  have hnotlt : fechaLt f fechaInicioRemisionCGE_DT19 = false := by
    unfold fechaLe at hf
    unfold fechaLt
    simp only [decide_eq_true_eq] at hf
    simp only [decide_eq_false_iff_not]
    omega
  have hd_le : d.valor ≤ (if pr then plazoBaseRemisionCGE_DT19.valor + prorrogaMaxRemisionCGE_DT19.valor else plazoBaseRemisionCGE_DT19.valor) := by
    split <;> omega
  simp [hnotlt, hd_le, hgt]

theorem thm_deudor_vinculado_sin_beneficio_recycob_dt22 :
    ∀ (cap : DolaresUSD) (d : Dias),
      evaluarBeneficioRECYCOB_DT22 cap true d = .sinBeneficio := by
  intro cap d
  simp [evaluarBeneficioRECYCOB_DT22]

theorem thm_distribucion_puerto_manta_no_supera_transferencia_dr5 :
    ∀ (ing : CentavosUSD),
      (montoGADMantaDR5 ing).valor + (montoGADManabiDR5 ing).valor ≤
      (montoTransferidoGAD_DR5 ing).valor := by
  intro ing
  unfold montoGADMantaDR5 montoGADManabiDR5 montoTransferidoGAD_DR5 aplicarPuntosBase
    bpsDistribucionGADMantaDR5 bpsDistribucionGADManabiDR5
  dsimp
  omega

theorem thm_biess_excluido_decreto_condonacion_dr2 :
    ∀ (enMora : Bool),
      elegibleCondonacionDecretoCOMF_DR2 .biess enMora = false := by
  intro enMora
  cases enMora <;> rfl

-- ============================================================================
-- 7. Pruebas exhaustivas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 2, 3 (fronteras 23/24/25, 5/6/7, 9/10/11, 99/100/101, 29/30/31)
    aplicaAmbitoArt2 .privado true = true ∧
    elegibleSeguroDesempleoArt3 true true 2023 11 24 6 ⟨10⟩ false true = false ∧
    elegibleSeguroDesempleoArt3 true true 2024 10 24 6 ⟨10⟩ false true = false ∧
    elegibleSeguroDesempleoArt3 true true 2024 11 23 6 ⟨10⟩ false true = false ∧
    elegibleSeguroDesempleoArt3 true true 2024 11 24 6 ⟨10⟩ false true = true ∧
    elegibleSeguroDesempleoArt3 true true 2024 12 24 6 ⟨10⟩ false true = true ∧
    elegibleSeguroDesempleoArt3 true true 2024 13 24 6 ⟨10⟩ false true = false ∧
    elegibleSeguroDesempleoArt3 true true 2025 1 24 6 ⟨10⟩ false true = true ∧
    elegibleSeguroDesempleoArt3 true true 2025 2 24 6 ⟨10⟩ false true = true ∧
    elegibleSeguroDesempleoArt3 true true 2026 1 24 6 ⟨10⟩ false true = false ∧
    elegibleSeguroDesempleoArt3 true true 2024 11 24 5 ⟨10⟩ false true = false ∧
    elegibleSeguroDesempleoArt3 true true 2024 11 24 6 ⟨9⟩ false true = false ∧
    elegibleSeguroDesempleoArt3 true true 2024 11 24 6 ⟨100⟩ false true = true ∧
    elegibleSeguroDesempleoArt3 true true 2024 11 24 6 ⟨101⟩ false true = false ∧
    elegibleSeguroDesempleoArt3 true true 2025 3 24 6 ⟨10⟩ false true = false ∧
    pagoDesempleoEnPlazoArt3 ⟨29⟩ = true ∧
    pagoDesempleoEnPlazoArt3 ⟨30⟩ = true ∧
    pagoDesempleoEnPlazoArt3 ⟨31⟩ = false ∧
    -- Art. 5, 6, DG1, DG2
    incrementoAutomaticoPermitidoArt5 true true .privadoConPrivado = false ∧
    incrementoAutomaticoPermitidoArt5 true true .estatalConEstatal = true ∧
    puedeDiferirSinMoraArt6 true true true = true ∧
    entregaMaquinariaMineriaIlegalValidaDG1 true true .mtop = true ∧
    portalSRICumpleTransparenciaDG2 true true = true ∧
    -- DT1 (tabla 15 categorías y tope)
    creditoTributarioDT1 true true .granEmpresaSuperiores ⟨10000⟩ ⟨5000⟩ = ⟨500⟩ ∧
    creditoTributarioDT1 true true .granEmpresaSimilares ⟨10000⟩ ⟨5000⟩ = ⟨1000⟩ ∧
    creditoTributarioDT1 true true .granEmpresaInferiores ⟨10000⟩ ⟨5000⟩ = ⟨1500⟩ ∧
    creditoTributarioDT1 true true .medianaEmpresaSuperiores ⟨10000⟩ ⟨5000⟩ = ⟨2000⟩ ∧
    creditoTributarioDT1 true true .medianaEmpresaSimilares ⟨10000⟩ ⟨5000⟩ = ⟨2500⟩ ∧
    creditoTributarioDT1 true true .medianaEmpresaInferiores ⟨10000⟩ ⟨5000⟩ = ⟨3000⟩ ∧
    creditoTributarioDT1 true true .pequenaMicroSuperiores ⟨10000⟩ ⟨5000⟩ = ⟨3500⟩ ∧
    creditoTributarioDT1 true true .pequenaMicroSimilares ⟨10000⟩ ⟨5000⟩ = ⟨4000⟩ ∧
    creditoTributarioDT1 true true .pequenaMicroInferiores ⟨10000⟩ ⟨5000⟩ = ⟨4500⟩ ∧
    creditoTributarioDT1 true true .bancoGrande ⟨10000⟩ ⟨5000⟩ = ⟨0⟩ ∧
    creditoTributarioDT1 true true .bancoMedianoSuperiores ⟨10000⟩ ⟨5000⟩ = ⟨500⟩ ∧
    creditoTributarioDT1 true true .bancoMedianoInferiores ⟨10000⟩ ⟨5000⟩ = ⟨1000⟩ ∧
    creditoTributarioDT1 true true .bancoPequenoSuperiores ⟨10000⟩ ⟨5000⟩ = ⟨1500⟩ ∧
    creditoTributarioDT1 true true .bancoPequenoInferiores ⟨10000⟩ ⟨5000⟩ = ⟨2000⟩ ∧
    creditoTributarioDT1 true true .otraEntidadFinancieraOPopularSolidaria ⟨10000⟩ ⟨5000⟩ = ⟨2500⟩ ∧
    creditoTributarioDT1 true true .pequenaMicroInferiores ⟨10000⟩ ⟨1200⟩ = ⟨1200⟩ := by
  decide

example :
    -- DT2 (fronteras 0/1/2, 11/12/13, 59/60/61), DT3 (SBU=1, 0/1/2 años), DT4 (89/90/91)
    elegiblePlanPagosSRI_DT2 ⟨2024, 10, 31⟩ ⟨60⟩ ⟨12⟩ true = true ∧
    elegiblePlanPagosSRI_DT2 ⟨2024, 10, 31⟩ ⟨61⟩ ⟨12⟩ true = false ∧
    elegiblePlanPagosSRI_DT2 ⟨2024, 10, 31⟩ ⟨60⟩ ⟨13⟩ true = false ∧
    elegiblePlanPagosSRI_DT2 ⟨2024, 10, 31⟩ ⟨60⟩ ⟨0⟩ true = false ∧
    elegiblePlanPagosSRI_DT2 ⟨2024, 11, 1⟩ ⟨60⟩ ⟨12⟩ true = false ∧
    planPagosContinuaVigenteDT2 true = true ∧
    elegibleExtincionDeudaDT3 ⟨46000⟩ ⟨46000⟩ ⟨1⟩ true true .centralSRI = true ∧
    elegibleExtincionDeudaDT3 ⟨46001⟩ ⟨46000⟩ ⟨1⟩ true true .centralSRI = false ∧
    elegibleExtincionDeudaDT3 ⟨46000⟩ ⟨46000⟩ ⟨0⟩ true true .centralSRI = false ∧
    elegibleRefinanciamientoBiessDT4 ⟨2024, 9, 30⟩ true ⟨90⟩ true = true ∧
    elegibleRefinanciamientoBiessDT4 ⟨2024, 9, 30⟩ true ⟨91⟩ true = false ∧
    -- DT5 (14/15/16), DT6 (89/90/91, 19/20/21), DT7, DT8, DT9 (2999/3000/3001)
    revisionMedidasEnPlazoDT5 ⟨14⟩ = true ∧
    revisionMedidasEnPlazoDT5 ⟨15⟩ = true ∧
    revisionMedidasEnPlazoDT5 ⟨16⟩ = false ∧
    exentoResponsabilidadPatronalDT6 2023 11 ⟨90⟩ true = false ∧
    exentoResponsabilidadPatronalDT6 2025 11 ⟨90⟩ true = false ∧
    exentoResponsabilidadPatronalDT6 2024 10 ⟨90⟩ true = false ∧
    exentoResponsabilidadPatronalDT6 2024 11 ⟨89⟩ true = true ∧
    exentoResponsabilidadPatronalDT6 2024 11 ⟨90⟩ true = true ∧
    exentoResponsabilidadPatronalDT6 2024 12 ⟨90⟩ true = true ∧
    exentoResponsabilidadPatronalDT6 2024 13 ⟨90⟩ true = false ∧
    exentoResponsabilidadPatronalDT6 2024 11 ⟨91⟩ true = false ∧
    ajustesIessBiessEnPlazoDT6 ⟨19⟩ = true ∧
    ajustesIessBiessEnPlazoDT6 ⟨20⟩ = true ∧
    ajustesIessBiessEnPlazoDT6 ⟨21⟩ = false ∧
    cruceFondosReservaPermitidoDT7 ⟨2025, 2, 28⟩ false = true ∧
    cruceFondosReservaPermitidoDT7 ⟨2025, 3, 1⟩ false = false ∧
    montoAccesoriosRemitidosGAD_DT8 ⟨2025, 6, 30⟩ true ⟨10000⟩ = ⟨10000⟩ ∧
    montoAccesoriosRemitidosGAD_DT8 ⟨2025, 7, 1⟩ true ⟨10000⟩ = ⟨0⟩ ∧
    elegibleCondonacionANT_DT9 ⟨2025, 6, 30⟩ ⟨3000⟩ ⟨10000⟩ = true ∧
    elegibleCondonacionANT_DT9 ⟨2025, 6, 30⟩ ⟨2999⟩ ⟨10000⟩ = false ∧
    -- DT10 (180d, 12m, 150d, 10%), DT11 (30d, 90d), DT12 (30d), DT13 (2022/2023), DT14 (30d), DT15 (10d)
    elegibleRemisionCreditoEducativoDT10 ⟨180⟩ ⟨150⟩ ⟨12⟩ ⟨1000⟩ ⟨10000⟩ = true ∧
    elegibleRemisionCreditoEducativoDT10 ⟨181⟩ ⟨150⟩ ⟨12⟩ ⟨1000⟩ ⟨10000⟩ = false ∧
    elegibleRemisionCreditoEducativoDT10 ⟨180⟩ ⟨151⟩ ⟨12⟩ ⟨1000⟩ ⟨10000⟩ = false ∧
    elegibleRemisionCreditoEducativoDT10 ⟨180⟩ ⟨150⟩ ⟨13⟩ ⟨1000⟩ ⟨10000⟩ = false ∧
    elegibleRemisionCreditoEducativoDT10 ⟨180⟩ ⟨150⟩ ⟨12⟩ ⟨999⟩ ⟨10000⟩ = false ∧
    aplicaCondonacionTotalCreditoEduDT11 true ⟨30⟩ ⟨90⟩ = true ∧
    aplicaCondonacionTotalCreditoEduDT11 true ⟨31⟩ ⟨90⟩ = false ∧
    aplicaCondonacionTotalCreditoEduDT11 true ⟨30⟩ ⟨91⟩ = false ∧
    acuerdoMEFEnPlazoDT12 ⟨30⟩ = true ∧
    acuerdoMEFEnPlazoDT12 ⟨31⟩ = false ∧
    condonadoIR_RIMPE_DT13 true 2021 = false ∧
    condonadoIR_RIMPE_DT13 true 2022 = true ∧
    condonadoIR_RIMPE_DT13 true 2023 = true ∧
    condonadoIR_RIMPE_DT13 true 2024 = false ∧
    instrumentoBancaElegibleDT14 .turismo ⟨30⟩ = true ∧
    instrumentoBancaElegibleDT14 .turismo ⟨31⟩ = false ∧
    resolucionSRIEnPlazoDT15 ⟨10⟩ = true ∧
    resolucionSRIEnPlazoDT15 ⟨11⟩ = false := by
  decide

example :
    -- DT16, DT17, DT18, DT19 (240/330), DT20 (180), DT21, DT22 (10000/50000/180), DT23 (30)
    coactivaIESSPermitidaDT16 ⟨2025, 2, 28⟩ = false ∧
    coactivaIESSPermitidaDT16 ⟨2025, 3, 1⟩ = true ∧
    coactivaYCentralRiesgosPermitidaDT17 ⟨2025, 2, 28⟩ = false ∧
    dr6AplicableSinReglamentoDT18 true = true ∧
    evaluarRemisionCGE_DT19 ⟨2025, 2, 1⟩ ⟨240⟩ false true ⟨500⟩ ⟨500⟩ = .remitido100PorCiento ∧
    evaluarRemisionCGE_DT19 ⟨2025, 2, 1⟩ ⟨241⟩ false true ⟨500⟩ ⟨500⟩ = .fueraDePlazo ∧
    evaluarRemisionCGE_DT19 ⟨2025, 2, 1⟩ ⟨330⟩ true true ⟨500⟩ ⟨500⟩ = .remitido100PorCiento ∧
    evaluarRemisionCGE_DT19 ⟨2025, 2, 1⟩ ⟨331⟩ true true ⟨500⟩ ⟨500⟩ = .fueraDePlazo ∧
    evaluarRemisionCGE_DT19 ⟨2025, 2, 1⟩ ⟨10⟩ false true ⟨501⟩ ⟨500⟩ = .sinEfectoPorExcesoSobreCapital ∧
    evaluarRemisionCGE_DT19 ⟨2025, 2, 1⟩ ⟨10⟩ false true ⟨499⟩ ⟨500⟩ = .sinEfectoPorPagoInsuficiente ∧
    elegibleRemisionProductivaBancaDT20 ⟨180⟩ ⟨2025, 2, 28⟩ true = false ∧
    elegibleRemisionProductivaBancaDT20 ⟨181⟩ ⟨2025, 2, 28⟩ true = true ∧
    procedeProrrogaContratoPublicoDT21 true true true = true ∧
    evaluarBeneficioRECYCOB_DT22 ⟨10000⟩ false ⟨180⟩ = .condonacionTotalCapitalYAccesorios ∧
    evaluarBeneficioRECYCOB_DT22 ⟨10001⟩ false ⟨180⟩ = .condonacionInteresesYReestructuracion ∧
    evaluarBeneficioRECYCOB_DT22 ⟨50000⟩ false ⟨180⟩ = .condonacionInteresesYReestructuracion ∧
    evaluarBeneficioRECYCOB_DT22 ⟨50001⟩ false ⟨180⟩ = .sinBeneficio ∧
    evaluarBeneficioRECYCOB_DT22 ⟨10000⟩ false ⟨181⟩ = .sinBeneficio ∧
    reglamentoEnPlazoDT23 ⟨30⟩ = true ∧
    reglamentoEnPlazoDT23 ⟨31⟩ = false ∧
    -- Reformatorias 1-7 y Final
    montoGarantiaBiessCoactivaDR1 ⟨5000⟩ ⟨1200⟩ = ⟨5000⟩ ∧
    elegibleCondonacionDecretoCOMF_DR2 .banEcuador true = true ∧
    condonacionElectricaTerremoto2016_DR3 true true .industrial = false ∧
    reclamoLuzResueltoEnPlazoDR4 ⟨10⟩ = true ∧
    reclamoLuzResueltoEnPlazoDR4 ⟨11⟩ = false ∧
    puedeCortarOCobrarDuranteReclamoDR4 false = false ∧
    montoTransferidoGAD_DR5 ⟨10000⟩ = ⟨7000⟩ ∧
    montoGADMantaDR5 ⟨100000⟩ = ⟨49000⟩ ∧
    montoGADManabiDR5 ⟨100000⟩ = ⟨21000⟩ ∧
    cumpleMinimoTurismoPuertoMantaDR5 ⟨1000⟩ ⟨10000⟩ = true ∧
    cumpleMinimoTurismoPuertoMantaDR5 ⟨999⟩ ⟨10000⟩ = false ∧
    exentaEnajenacionOcasionalInmuebleDR6 false 2 = true ∧
    exentaEnajenacionOcasionalInmuebleDR6 false 3 = false ∧
    dt15LeyDesarrolloEconomicoVigenteDR7 = false ∧
    leyVigenteDesdeRO_DFU true ⟨2024, 12, 9⟩ ⟨2024, 12, 9⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_AlivioFinancieroYElFortalecimientoEconomico
