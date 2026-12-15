import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COMF.Bloque02

Formalización granular en Lean 4.36.0 puro (sin Mathlib) del
**Código Orgánico Monetario y Financiero (COMF)**, Bloque 02
(Arts. 92 a 205 asignados, `120` unidades normativas).

- Norma: `codigo-organico-monetario-y-financiero`
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COMF.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-monetario-y-financiero"
def codigoPadre : String := "COMF"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-98-1"
  , "art-99", "art-99-1", "art-99-2", "art-100", "art-101", "art-102", "art-103"
  , "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-109-1"
  , "art-110", "art-111", "art-112", "art-113", "art-114", "art-115", "art-116"
  , "art-118", "art-118-1", "art-119", "art-120", "art-121", "art-122", "art-123"
  , "art-126", "art-127", "art-128", "art-130", "art-131", "art-135", "art-136"
  , "art-139", "art-140", "art-141", "art-144", "art-145", "art-146", "art-147"
  , "art-148", "art-149", "art-150", "art-151", "art-152", "art-152-1", "art-152-2"
  , "art-152-3", "art-153", "art-154", "art-155", "art-155-1", "art-156", "art-157"
  , "art-158", "art-158-1", "art-158-2", "art-158-3", "art-158-4", "art-158-5"
  , "art-158-6", "art-159", "art-160", "art-161", "art-162-1", "art-162-2"
  , "art-162-3", "art-162-4", "art-162-5", "art-163", "art-164", "art-165", "art-166"
  , "art-167", "art-168", "art-169", "art-170", "art-171", "art-172", "art-173"
  , "art-174", "art-175", "art-176", "art-177", "art-178", "art-179", "art-180"
  , "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187"
  , "art-188", "art-189", "art-190-1", "art-193", "art-194", "art-195", "art-196"
  , "art-197", "art-198", "art-199", "art-200", "art-201", "art-202", "art-203"
  , "art-204", "art-205"
  ]

-- ============================================================================
-- 1. Constantes de dominio jurídico (plazos, porcentajes, montos, SBU)
-- ============================================================================

def plazoCeseReservaCOSEDEDiasArt93 : Dias := ⟨180⟩

def multaMaxGraveSAPSBUArt112 : SBU := ⟨300⟩
def multaMinMuyGraveSAPSBUArt112 : SBU := ⟨300⟩
def multaMaxMuyGraveSAPSBUArt112 : SBU := ⟨1000⟩
def multaMaxSinAutorizacionSNPDolaresArt113 : DolaresUSD := ⟨800000⟩

def plazoMaxInformeLiquidezMesesArt119 : Meses := ⟨6⟩
def plazoReincidenciaLiquidezAniosArt123 : Anios := ⟨1⟩
def plazoMaxTBCDiasArt126 : Dias := ⟨360⟩
def sistemasPreviosRedescuentoArt128 : Nat := 3

def mesesSinOperacionRevocatoriaArt145 : Meses := ⟨6⟩
def plazoMaxReporteReclamosMesesArt157 : Meses := ⟨6⟩

def plazoRespuestaReclamoNacionalDiasArt158_1 : Dias := ⟨15⟩
def plazoRespuestaReclamoIntlDiasArt158_1 : Dias := ⟨40⟩
def plazoAcudirSuperintendenciaDiasArt158_1 : Dias := ⟨60⟩
def plazoDevolucionSinTramiteDiasArt158_1 : Dias := ⟨3⟩
def plazoDisposicionDevolucionSuperDiasArt158_1 : Dias := ⟨10⟩

def plazoRestitucionOficioDiasArt158_3 : Dias := ⟨30⟩
def frecuenciaMaxRestitucionOficioMesesArt158_3 : Meses := ⟨12⟩

def umbralBeneficiarioFinalCatastroBpsArt159 : PuntosBase := ⟨200⟩
def minSegmentosBancoMultipleArt162_1 : Nat := 2
def umbralSubsidiariaBpsArt164 : PuntosBase := ⟨5000⟩
def umbralAfiliadaMinBpsArt164 : PuntosBase := ⟨2000⟩
def minCapitalSuscritoPagadoBpsArt165 : PuntosBase := ⟨5000⟩
def metaFondoReservaLegalBpsArt168 : PuntosBase := ⟨5000⟩
def aporteMinUtilidadesReservaLegalBpsArt168 : PuntosBase := ⟨1000⟩
def umbralPropiedadInfluenciaBpsArt169 : PuntosBase := ⟨2500⟩
def minEntidadesFusionArt170 : Nat := 2
def minEntidadesAsociacionArt177 : Nat := 2

def umbralSubsidiariaExtranjeraBpsArt183 : PuntosBase := ⟨5000⟩
def umbralAfiliadaExtranjeraMinBpsArt183 : PuntosBase := ⟨2000⟩
def plazoPresentacionAnualSubsidiariaDiasArt186 : Dias := ⟨90⟩

def topePatrimonioTecnicoSecundarioBpsArt190_1 : PuntosBase := ⟨10000⟩
def plazoMaxCubrirDeficienciaPatrimonioMesesArt190_1 : Meses := ⟨3⟩
def garantiaDeficienciaPatrimonioBpsArt190_1 : PuntosBase := ⟨14000⟩
def plazoGarantiaDeficienciaMesesArt190_1 : Meses := ⟨6⟩

def umbralParticipacionSolvenciaExtBpsArt193 : PuntosBase := ⟨2000⟩
def pisoSolvenciaEntidadExtranjeraBpsArt193 : PuntosBase := ⟨900⟩

def plazoConservacionDacionPagoMesesArt195 : Meses := ⟨12⟩
def plazoMaximoTotalDacionPagoMesesArt195 : Meses := ⟨24⟩
def antelacionMinSuspensionAtencionDiasArt201 : Dias := ⟨5⟩

-- ============================================================================
-- 2. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TipoMedioPagoArt99 where
  | cheque
  | transferenciaElectronica
  | tarjetaCredito
  | tarjetaDebito
  | tarjetaPrepago
  | billeteraElectronica
  | truequeSinAutorizacion
  deriving DecidableEq, Repr, BEq

inductive ActividadActivoVirtualArt99_1 where
  | intercambioVirtualYCursoLegal
  | intercambioEntreActivosVirtuales
  | transferenciaActivosVirtuales
  | custodiaOAdministracionActivosVirtuales
  | serviciosFinancierosOfertaOEmision
  | actividadSinRelacionVirtual
  deriving DecidableEq, Repr, BEq

inductive CausalInfraccionSAPArt111 where
  | noAjustarReglamentoInterno
  | noModificarReglamentoEnPlazo
  | modificarSinAutorizacionBCE
  | noPresentarInfoOImprecisa
  | informacionFalsa
  | operarSinAutorizacionBCE
  | incumplirInteroperabilidad
  | incumplirMedidasCorrectivas
  | incumplirOtraObligacionLegal
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionSAPArt111 where
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive InstrumentoLiquidezArt118_1 where
  | encaje
  | valoresCortoPlazoOMA
  | ventanillaRedescuento
  | tasaInteresMercadoMonetario
  deriving DecidableEq, Repr, BEq

inductive SectorSistemaFinancieroArt160 where
  | sectorPublico
  | sectorPrivado
  | sectorPopularYSolidario
  deriving DecidableEq, Repr, BEq

inductive TipoBancoArt162_1 where
  | bancoMultiple
  | bancoEspecializado
  | configuracionInvalida
  deriving DecidableEq, Repr, BEq

inductive RelacionSocietariaArt164 where
  | subsidiaria
  | afiliada
  | participacionMinorSinInfluencia
  deriving DecidableEq, Repr, BEq

inductive TipoFusionArt171 where
  | ordinaria
  | extraordinaria
  deriving DecidableEq, Repr, BEq

inductive OperacionFinancieraCatalogoArt194 where
  | prestamoHipotecarioOPrendario
  | prestamoASociosOMutualista
  | depositoALaVistaOPlazo
  | tarjetaDebitoOPago
  | tarjetaCredito
  | derivadosPorCuentaPropia
  deriving DecidableEq, Repr, BEq

inductive TipoPerdidaActivoArt205 where
  | perdidaEsperada
  | perdidaInesperada
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables puras y totales por artículo
-- ============================================================================

/-- Art. 92: Fuero de Corte Nacional de Justicia para miembros del directorio COSEDE, delegados y Gerente General. -/
def fueroDirectorioYGerenteCOSEDEArt92 (actoEnEjercicioFuncionesEspecificas : Bool) : Bool :=
  actoEnEjercicioFuncionesEspecificas

/-- Art. 93: Programa de divulgación del Seguro de Depósitos y cesación de reserva de informes
    sobre entidades financieras después de 180 días desde la resolución de liquidación. -/
def divulgacionYCesacionReservaCOSEDEArt93 (enLiquidacion : Bool) (diasDesdeLiquidacion : Dias) : Bool :=
  enLiquidacion && diasDesdeLiquidacion.valor > plazoCeseReservaCOSEDEDiasArt93.valor

/-- Art. 94: Expresión en dólares USD, exclusividad del BCE en moneda metálica fraccionaria respaldada,
    y prohibición al Estado de obligar a recibir moneda distinta del dólar USD. -/
def unidadMonetariaYCursLegalArt94 (expresadoEnUSD obligaPrivadoOtraMoneda : Bool) : Bool :=
  expresadoEnUSD && !obligaPrivadoOtraMoneda

/-- Art. 95: Demanda oportuna de especies monetarias y remesas físicas sujetas a Ley de Lavado de Activos. -/
def demandaEspeciesYRemesasFisicasArt95 (cumpleLeyLavadoActivos consideradaImportacionExportacion : Bool) : Bool :=
  cumpleLeyLavadoActivos && !consideradaImportacionExportacion

/-- Art. 96: Remesas hacia Ecuador con cargo a activos externos líquidos cuando demanda supera metas JPRM. -/
def remesasPorExcesoDemandaArt96 (superaMetaJPRM cargoActivosExternosLiquidos cumpleLeyLavado : Bool) : Bool :=
  (!superaMetaJPRM || cargoActivosExternosLiquidos) && cumpleLeyLavado

/-- Art. 97: Canje de moneda al portador y a la vista sin cargo por el BCE y obligación del SFN. -/
def canjeMonedaSinCargoArt97 (sinCargoAlPortadorYVista : Bool) : Bool :=
  sinCargoAlPortadorYVista

/-- Art. 98: Prohibición general de emisión/falsificación, alteración/fundición (excepto BCE) y circulación no autorizada. -/
def prohibicionMonedaNoAutorizadaArt98 (esBancoCentralEcuador esFundicionOAlteracion esEmisionOCirculacionNoAutorizada : Bool) : Bool :=
  if esEmisionOCirculacionNoAutorizada then false
  else if esFundicionOAlteracion then esBancoCentralEcuador
  else true

/-- Art. 98.1: Custodia por el BCE de moneda falsificada y destrucción únicamente por orden judicial competente. -/
def custodiaYDestruccionMonedaFalsificadaArt98_1 (ordenJudicialCompetente cumpleLineamientosJPRFM : Bool) : Bool :=
  ordenJudicialCompetente && cumpleLineamientosJPRFM

/-- Art. 99: Reconocimiento legal de medios de pago (cheques y medios electrónicos regulados). -/
def esMedioPagoReconocidoArt99 : TipoMedioPagoArt99 → Bool
  | .truequeSinAutorizacion => false
  | _ => true

/-- Art. 99.1: Definición de actividades de Proveedores de Servicios de Activos Virtuales como sujetos obligados. -/
def esProveedorServiciosActivosVirtualesArt99_1 : ActividadActivoVirtualArt99_1 → Bool
  | .actividadSinRelacionVirtual => false
  | _ => true

/-- Art. 99.2: Requisitos acumulativos del concepto legal de activo virtual. -/
def esActivoVirtualArt99_2 (representacionElectronica identificableUnivoca medioPagoPublico transferenciaSoloElectronica : Bool) : Bool :=
  representacionElectronica && identificableUnivoca && medioPagoPublico && transferenciaSoloElectronica

/-- Art. 100: Cumplimiento de obligaciones pactadas en divisas distintas del USD al cambio vigente al vencimiento. -/
def cumplimientoObligacionDivisaDistintaArt100 (entregaDivisaAcordadaOUSDAlCambioVencimiento conformeRegulacionJPRM : Bool) : Bool :=
  entregaDivisaAcordadaOUSDAlCambioVencimiento && conformeRegulacionJPRM

/-- Art. 101: Emisión/operación de medios de pago electrónicos autorizada y liquidación/compensación en el BCE. -/
def operacionYLiquidacionMediosElectronicosArt101 (autorizadoPorBCE liquidadoYCompensadoEnBCE : Bool) : Bool :=
  autorizadoPorBCE && liquidadoYCompensadoEnBCE

/-- Art. 102: Exclusividad del BCE y entidades autorizadas del SFN para contraer depósitos monetarios con terceros. -/
def exclusividadDepositosMonetariosArt102 (esBCEoEntidadSFNAutorizada : Bool) : Bool :=
  esBCEoEntidadSFNAutorizada

/-- Art. 103: Supervisión del Sistema Nacional de Pagos y reserva de informes salvo JPRM o indicios penales a Fiscalía. -/
def sistemaNacionalPagosYReservaSupervisionArt103 (requeridoPorJPRM indiciosPenalesFiscalia : Bool) : Bool :=
  !(requeridoPorJPRM || indiciosPenalesFiscalia)

/-- Art. 104: Sistema Central de Pagos a cargo del BCE bajo requisitos de acceso de la JPRM. -/
def esSistemaCentralPagosArt104 (administradoPorBCE cumpleRequisitosAccesoJPRM : Bool) : Bool :=
  administradoPorBCE && cumpleRequisitosAccesoJPRM

/-- Art. 105: Sistemas auxiliares de pago autorizados por el BCE para transferencias, remesas o compensación. -/
def esSistemaAuxiliarPagosArt105 (autorizadoPorBCE : Bool) : Bool :=
  autorizadoPorBCE

/-- Art. 106: Irrevocabilidad de pagos ordenados y aceptados, efecto solo futuro de embargos, y validez de firma electrónica. -/
def irrevocabilidadPagosYValidezFirmaArt106 (ordenadoYAceptadoAntesDeNotificacion medidaPosteriorAlPago : Bool) : Bool :=
  ordenadoYAceptadoAntesDeNotificacion && !medidaPosteriorAlPago

/-- Art. 107: Archivo de soportes y responsabilidad administrativa, civil y penal por información imprecisa, incompleta o falsa. -/
def archivoYResponsabilidadParticipanteSNPArt107 (archivaSoportes infoCompletaYVeraz : Bool) : Bool :=
  archivaSoportes && infoCompletaYVeraz

/-- Art. 108: Compensación/liquidación por el BCE y cobertura de deficiencias en cámaras con Fondo de Liquidez. -/
def compensacionLiquidacionYCoberturaFLArt108 (aportaAlFondoLiquidez : Bool) : Bool :=
  aportaAlFondoLiquidez

/-- Art. 109: Autorización previa del BCE, entrega oportuna de información de SAP y reserva con excepciones legales. -/
def supervisionYAutorizacionSAPArt109 (autorizadoPorBCE entregaEnPlazo : Bool) : Bool :=
  autorizadoPorBCE && entregaEnPlazo

/-- Art. 109.1: Potestad sancionatoria del BCE contra personas jurídicas que operen SAP sin autorización. -/
def sancionOperacionSAPSinAutorizacionArt109_1 (operaSAPSinAutorizacionBCE : Bool) : Bool :=
  operaSAPSinAutorizacionBCE

/-- Art. 110: Aplicación de medidas correctivas por el BCE a sistemas auxiliares de pago ante incumplimiento normativo. -/
def medidasCorrectivasSAPArt110 (incumpleNormativaSAP : Bool) : Bool :=
  incumpleNormativaSAP

/-- Art. 111: Clasificación de infracciones de SAP (nums. 1-3 graves; nums. 4-9 muy graves). -/
def clasificarInfraccionSAPArt111 : CausalInfraccionSAPArt111 → GravedadInfraccionSAPArt111
  | .noAjustarReglamentoInterno => .grave
  | .noModificarReglamentoEnPlazo => .grave
  | .modificarSinAutorizacionBCE => .grave
  | _ => .muyGrave

/-- Art. 112: Multas a SAP: grave hasta 300 SBU; muy grave de 300 a 1000 SBU; más obligación de subsanar. -/
def rangoMultaSAPArt112 (gravedad : GravedadInfraccionSAPArt111) (multa : SBU) (subsanaIncumplimiento : Bool) : Bool :=
  let enRango :=
    match gravedad with
    | .grave => multa.cantidad ≤ multaMaxGraveSAPSBUArt112.cantidad
    | .muyGrave =>
      multa.cantidad ≥ multaMinMuyGraveSAPSBUArt112.cantidad &&
      multa.cantidad ≤ multaMaxMuyGraveSAPSBUArt112.cantidad
  enRango && subsanaIncumplimiento

/-- Art. 113: Sanción por operar SCP/SAP sin autorización (multa <= USD 800.000 ajustada por IPC y suspensión inmediata). -/
def sancionOperacionSinAutorizacionSNPBCEArt113 (multaDolares : DolaresUSD) (suspensionInmediata : Bool) : Bool :=
  multaDolares.valor ≤ multaMaxSinAutorizacionSNPDolaresArt113.valor && suspensionInmediata

/-- Art. 114: Concurso ideal de infracciones (prevalece la más grave o mayor valor pecuniario) y procedimiento Art. 277. -/
def graduacionYConcursoSancionesArt114 (gravedad1 gravedad2 monto1 monto2 : Nat) : Nat :=
  if gravedad1 > gravedad2 then monto1
  else if gravedad2 > gravedad1 then monto2
  else max monto1 monto2

/-- Art. 115: Concurrencia de sanciones administrativas con responsabilidades civiles, penales y subsanación. -/
def concurrenciaResponsabilidadYSancionesArt115 (subsanaIncumplimiento : Bool) : Bool :=
  subsanaIncumplimiento

/-- Art. 116: Función de custodio y depósito centralizado de compensación y liquidación de valores del BCE. -/
def custodiaYDepositoValoresBCEArt116 (valorPublicoOPrivado : Bool) : Bool :=
  valorPublicoOPrivado

/-- Art. 118: Autorización de operaciones de liquidez sujetas a Art. 27, regla de respaldo y techo JPRM. -/
def autorizacionOperacionesLiquidezBCEArt118 (cumpleReglaRespaldo dentroTechoJPRM : Bool) : Bool :=
  cumpleReglaRespaldo && dentroTechoJPRM

/-- Art. 118.1: Instrumentos de gestión de liquidez y criterios reglamentarios de elegibilidad, plazo y garantía. -/
def instrumentoGestionLiquidezArt118_1 (_inst : InstrumentoLiquidezArt118_1) (cumpleSolvenciaYGarantia : Bool) : Bool :=
  cumpleSolvenciaYGarantia

/-- Art. 119: Informe de liquidez de la economía presentado al menos semestralmente (<= 6 meses) a JPRM. -/
def informeSemestralLiquidezBCEArt119 (periodicidadMeses : Meses) (entregaInfoMEF : Bool) : Bool :=
  periodicidadMeses.valor ≥ 1 && periodicidadMeses.valor ≤ plazoMaxInformeLiquidezMesesArt119.valor && entregaInfoMEF

/-- Art. 120: Obligación de mantener en el país la proporción de liquidez total fijada por la JPRFM. -/
def liquidezDomesticaObligatoriaArt120 (cumpleProporcionDomesticaJPRFM : Bool) : Bool :=
  cumpleProporcionDomesticaJPRFM

/-- Art. 121: Obligación de reservas de liquidez en el BCE con excepción de SEDPES que depositan 100% en BCE o encaje. -/
def reservasLiquidezYExcepcionSEDPESArt121 (esSEDPE recursos100EnBCEoEncaje mantieneReservaEnBCE : Bool) : Bool :=
  if esSEDPE then recursos100EnBCEoEncaje
  else mantieneReservaEnBCE

/-- Art. 122: Cero remuneración sobre reserva obligatoria; remuneración posible sobre exceso según JPRM. -/
def remuneracionReservasLiquidezArt122 (esExcesoSobreReservaObligatoria autorizadoJPRM : Bool) : Bool :=
  esExcesoSobreReservaObligatoria && autorizadoJPRM

/-- Art. 123: Multa sobre deficiencia de liquidez doméstica o reservas y sanción grave por reincidencia en 1 año calendario. -/
def multaDeficienciaLiquidezYReincidenciaArt123
    (montoDeficienciaCentavos : Nat)
    (tasaMaximaLegalBps : PuntosBase)
    (reincidioMismoAnio : Bool)
    (aniosDesdeIncumplimientoAnterior : Anios) : Nat × Bool :=
  let multa := aplicarPuntosBase montoDeficienciaCentavos tasaMaximaLegalBps
  let esSancionGrave := reincidioMismoAnio && aniosDesdeIncumplimientoAnterior.valor ≤ plazoReincidenciaLiquidezAniosArt123.valor
  (multa, esSancionGrave)

/-- Art. 126: Títulos del Banco Central (TBC) a corto plazo (< 360 días), colocados en mercado primario privado y no deuda pública. -/
def emisionTitulosBancoCentralArt126 (plazoDias : Dias) (consideradoDeudaPublica : Bool) : Bool :=
  plazoDias.valor ≥ 1 && plazoDias.valor < plazoMaxTBCDiasArt126.valor && !consideradoDeudaPublica

/-- Art. 127: Operaciones de mercado abierto exclusivamente por reporto o compra definitiva de valores del BCE dentro de techos. -/
def operacionesMercadoAbiertoBCEArt127 (esReportoOCompraDefinitiva valorEmitidoPorBCE dentroTechoArt118 : Bool) : Bool :=
  esReportoOCompraDefinitiva && valorEmitidoPorBCE && dentroTechoArt118

/-- Art. 128: Redescuento excluye títulos públicos, respaldado por Fondo de Liquidez y solo tras cubrir los 3 primeros sistemas. -/
def operacionesRedescuentoBCEArt128
    (tituloSectorPublico cumpleReglaRespaldo : Bool)
    (sistemasCubiertos : Nat) : Bool :=
  !tituloSectorPublico && cumpleReglaRespaldo && sistemasCubiertos ≥ sistemasPreviosRedescuentoArt128

/-- Art. 130: Sistema de tasas de interés JPRF, prohibición absoluta de anatocismo y tasa especial microcrédito social. -/
def tasasInteresYProhibicionAnatocismoArt130 (cobraInteresSobreInteres respetaTasaJPRF : Bool) : Bool :=
  !cobraInteresSobreInteres && respetaTasaJPRF

/-- Art. 131: Determinación por JPRFM de tasas activas/pasivas y tarifas de servicios del BCE. -/
def tasasYTarifasBCEArt131 (fijadaPorJPRFM : Bool) : Bool :=
  fijadaPorJPRFM

/-- Art. 135: Operaciones del BCE con oro y metales preciosos; prohibición absoluta de financiar/respaldar al MEF o sector público. -/
def operacionesOroYMetalesPreciososBCEArt135 (autorizadaJPRM financiaORespaldaSectorPublico : Bool) : Bool :=
  autorizadaJPRM && !financiaORespaldaSectorPublico

/-- Art. 136: Inembargabilidad, inmunidad soberana y prohibición de apremio/cautelar/ejecución sobre activos del BCE. -/
def inembargabilidadActivosBCEArt136 (esActivoInternoOExternoBCE : Bool) : Bool :=
  esActivoInternoOExternoBCE

/-- Art. 139: Transferencia mensual de rendimientos de fondos del IESS sin integrar ingresos ni utilidades del BCE. -/
def rendimientosFondosIESSBCEArt139 (transferenciaMensualAlIESS excluidoUtilidadesBCE : Bool) : Bool :=
  transferenciaMensualAlIESS && excluidoUtilidadesBCE

/-- Art. 140: Adquisición de divisas como agente fiscal y cuentas públicas en el exterior con autorización JPRM e informes MEF. -/
def agenteFiscalDivisasYCuentasExteriorArt140 (abreCuentaExterior autorizacionJPRM informesFavorablesMEF : Bool) : Bool :=
  !abreCuentaExterior || (autorizacionJPRM && informesFavorablesMEF)

/-- Art. 141: Venta obligatoria de divisas al BCE según JPRM y mercado libre en los demás casos. -/
def regulacionDivisasYMercadoLibreArt141 (casoVentaObligatoriaJPRM vendidaAlBCE : Bool) : Bool :=
  !casoVentaObligatoriaJPRM || vendidaAlBCE

/-- Art. 144: Autorización motivada SB/SEPS, permiso previo de funcionamiento y reserva de denominaciones legales. -/
def autorizacionActividadesYDenominacionReservadaArt144 (tieneAutorizacion tienePermisoFuncionamiento usaDenominacionSinAutorizacion : Bool) : Bool :=
  tieneAutorizacion && tienePermisoFuncionamiento && !usaDenominacionSinAutorizacion

/-- Art. 145: Revocatoria de autorización (inactividad >= 6 meses consecutivos o info falsa) y liquidación forzosa por inviabilidad. -/
def revocatoriaAutorizacionFinancieraArt145
    (mesesSinMinimoOperaciones : Meses)
    (infoFalsaOOmitida : Bool)
    (riesgoViabilidad : Bool) : Bool × Bool :=
  let procedeRevocatoria :=
    mesesSinMinimoOperaciones.valor ≥ mesesSinOperacionRevocatoriaArt145.valor || infoFalsaOOmitida
  (procedeRevocatoria, procedeRevocatoria && riesgoViabilidad)

/-- Art. 146: Debido proceso en revocatoria y regla de no suspensión por reclamos, recursos o demandas. -/
def procedimientoYNoSuspensionRevocatoriaArt146 (observaDebidoProceso suspendePorRecurso : Bool) : Bool :=
  observaDebidoProceso && !suspendePorRecurso

/-- Art. 148: Cumplimiento de la prohibición absoluta de congelamiento o retención arbitraria y generalizada de fondos o depósitos. -/
def cumpleProhibicionCongelamientoDepositosArt148 (disponeCongelamientoORetencionArbitraria : Bool) : Bool :=
  !disponeCongelamientoORetencionArbitraria

/-- Art. 149: Sistema de garantía crediticia (créditos, contratos LOSNCP, valores productivos) bajo control SB. -/
def elegibilidadGarantiaCrediticiaArt149 (bajoControlSuperBancos : Bool) : Bool :=
  bajoControlSuperBancos

/-- Art. 150: Sujeción obligatoria de las entidades del sistema financiero nacional a la regulación JPRF. -/
def sujecionRegulacionJPRFArt150 (cumpleRegulacionJPRF : Bool) : Bool :=
  cumpleRegulacionJPRF

/-- Art. 151: Regulación diferenciada por sector, segmento o actividad. -/
def regulacionDiferenciadaSFNArt151 (reconoceNaturalezaSectorSegmento : Bool) : Bool :=
  reconoceNaturalezaSectorSegmento

/-- Art. 152: Derechos de información precisa, libre elección sin coacción y revelación de conflictos de interés. -/
def derechosInformacionYEleccionUsuarioArt152 (infoPrecisaNoEnganosa sinCoaccion revelaConflictoInteres : Bool) : Bool :=
  infoPrecisaNoEnganosa && sinCoaccion && revelaConflictoInteres

/-- Art. 152.1: Irrenunciabilidad absoluta de derechos de usuarios y nulidad de estipulaciones en contrario. -/
def irrenunciabilidadDerechosUsuarioArt152_1 (estipulacionRenunciaDerechos : Bool) : Bool :=
  !estipulacionRenunciaDerechos

/-- Art. 152.2: Regla interpretativa pro-usuario en casos de duda sobre el alcance y aplicación del Código. -/
def reglaInDubioProUsuarioArt152_2 (hayDudaInterpretativa resuelveVelandoDerechosUsuario : Bool) : Bool :=
  !hayDudaInterpretativa || resuelveVelandoDerechosUsuario

/-- Art. 154: Prohibición de efectuar cargos sin aceptación previa y expresa del usuario. -/
def aceptacionPreviaCargosArt154 (aceptacionPreviaYExpresa : Bool) : Bool :=
  aceptacionPreviaYExpresa

/-- Art. 155: Protección y confidencialidad de la información personal del usuario financiero. -/
def confidencialidadDatosUsuarioArt155 (resguardaConfidencialidad exepcionLegalAutorizada : Bool) : Bool :=
  resguardaConfidencialidad || exepcionLegalAutorizada

/-- Art. 155.1: Protección efectiva frente a las nueve vulneraciones tipificadas y publicación web de contratos estandarizados. -/
def proteccionYPublicacionContratosArt155_1 (clausulaProhibida publicoModelosContratosWeb : Bool) : Bool :=
  !clausulaProhibida && publicoModelosContratosWeb

/-- Art. 156: Vigilancia y protección de los derechos de clientes y usuarios por organismos de control. -/
def vigilanciaDerechosUsuariosOrganismosControlArt156 (ejerceVigilanciaProteccion : Bool) : Bool :=
  ejerceVigilanciaProteccion

/-- Art. 157: Derecho a reclamar y entrega semestral (<= 6 meses) a superintendencia de reporte de reclamos y devoluciones. -/
def reclamosYReporteSemestralArt157 (mesesPeriodicidadReporte : Meses) (incluyeConteoYMontos : Bool) : Bool :=
  mesesPeriodicidadReporte.valor ≥ 1 &&
  mesesPeriodicidadReporte.valor ≤ plazoMaxReporteReclamosMesesArt157.valor &&
  incluyeConteoYMontos

/-- Art. 158: Defensor del cliente independiente sin vinculación con accionistas ni administradores. -/
def defensorDelClienteIndependienteArt158 (vinculadoAccionistasOAdmins informaContactoEnEstadoCuenta : Bool) : Bool :=
  !vinculadoAccionistasOAdmins && informaContactoEnEstadoCuenta

/-- Art. 158.1: Plazos de respuesta (<= 15 días nacional, <= 40 días internacional), reclamo ante superintendencia (<= 60 días),
    devolución sin trámite (<= 3 días) con intereses y orden de devolución de superintendencia (<= 10 días). -/
def plazosAtencionReclamosYDevolucionArt158_1
    (esTransaccionInternacional : Bool)
    (diasRespuesta diasAcudirSuper diasDevolucionSinTramite diasOrdenSuper : Dias) : Bool :=
  let topeRespuesta :=
    if esTransaccionInternacional then plazoRespuestaReclamoIntlDiasArt158_1.valor
    else plazoRespuestaReclamoNacionalDiasArt158_1.valor
  diasRespuesta.valor ≤ topeRespuesta &&
  diasAcudirSuper.valor ≤ plazoAcudirSuperintendenciaDiasArt158_1.valor &&
  diasDevolucionSinTramite.valor ≤ plazoDevolucionSinTramiteDiasArt158_1.valor &&
  diasOrdenSuper.valor ≤ plazoDisposicionDevolucionSuperDiasArt158_1.valor

/-- Art. 158.2: Carga de la prueba de aceptación previa y expresa corresponde a la entidad financiera. -/
def cargaPruebaAceptacionPreviaArt158_2 (entidadAcreditaAceptacionExpresa : Bool) : Bool :=
  entidadAcreditaAceptacionExpresa

/-- Art. 158.3: Verificación de autorizaciones, restitución de oficio con intereses en <= 30 días y periodicidad <= 12 meses. -/
def verificacionYRestitucionDeOficioArt158_3
    (tieneRespaldoAutorizacion : Bool)
    (diasRestitucionOficio : Dias)
    (mesesPeriodicidadVerificacion : Meses) : Bool :=
  let restitucionEnPlazo :=
    tieneRespaldoAutorizacion || diasRestitucionOficio.valor ≤ plazoRestitucionOficioDiasArt158_3.valor
  restitucionEnPlazo &&
  mesesPeriodicidadVerificacion.valor ≥ 1 &&
  mesesPeriodicidadVerificacion.valor ≤ frecuenciaMaxRestitucionOficioMesesArt158_3.valor

/-- Art. 158.4: Notificación clara sin siglas/símbolos/palabras cortadas y canal fácil sin retardo para suspender/reportar. -/
def notificacionClaraCargosYCanalSuspensionArt158_4 (sinSiglasNiPalabrasCortadas canalFacilSinRetardo : Bool) : Bool :=
  sinSiglasNiPalabrasCortadas && canalFacilSinRetardo

/-- Art. 158.5: Orden de suspensión del cobro o cargo por el organismo de control en cinco causales taxativas. -/
def causalesSuspensionCobroSuperintendenciaArt158_5
    (servicioNoPrestado condicionesNoDivulgadas sinAceptacionPrevia sinRespaldos entidadNoEntregaAutorizacion : Bool) : Bool :=
  servicioNoPrestado || condicionesNoDivulgadas || sinAceptacionPrevia || sinRespaldos || entidadNoEntregaAutorizacion

/-- Art. 158.6: Cumplimiento de la prohibición absoluta de contratar servicios no financieros a través de cajeros automáticos. -/
def cumpleProhibicionNoFinancierosEnATMArt158_6 (contratadoEnCajeroAutomatico : Bool) : Bool :=
  !contratadoEnCajeroAutomatico

/-- Art. 159: Catastro público web de superintendencias y trazabilidad de persona natural con > 2% del capital. -/
def catastroPublicoYUmbralAccionistasArt159
    (participacionPersonaJuridicaBps : PuntosBase)
    (identificaPersonaNaturalFinal disponibleWeb : Bool) : Bool :=
  disponibleWeb &&
  (participacionPersonaJuridicaBps.valor ≤ umbralBeneficiarioFinalCatastroBpsArt159.valor || identificaPersonaNaturalFinal)

/-- Art. 160: Clasificación de sectores integrantes del Sistema Financiero Nacional. -/
def sectorSistemaFinancieroNacionalArt160 : SectorSistemaFinancieroArt160 → Bool
  | _ => true

/-- Art. 161: Composición del sector financiero público (bancos y corporaciones de desarrollo de segundo piso). -/
def entidadSectorFinancieroPublicoArt161 (esBancoOCorporacionSegundoPiso : Bool) : Bool :=
  esBancoOCorporacionSegundoPiso

/-- Art. 162.1: Clasificación de bancos en múltiples (>= 2 segmentos) o especializados (1 segmento principal). -/
def clasificarBancoMultipleOEspecializadoArt162_1 (segmentosAutorizados : Nat) (otrosBajoUmbrales : Bool) : TipoBancoArt162_1 :=
  if segmentosAutorizados ≥ minSegmentosBancoMultipleArt162_1 then .bancoMultiple
  else if segmentosAutorizados == 1 && otrosBajoUmbrales then .bancoEspecializado
  else .configuracionInvalida

/-- Art. 162.2: Identificación de entidades de servicios financieros. -/
def esEntidadServiciosFinancierosArt162_2 (almacenDepositoCasaCambioOCorpHipotecas : Bool) : Bool :=
  almacenDepositoCasaCambioOCorpHipotecas

/-- Art. 162.3: Identificación y calificación de entidades de servicios auxiliares del sistema financiero. -/
def esEntidadServiciosAuxiliaresArt162_3 (calificadaPorSuperBancos : Bool) : Bool :=
  calificadaPorSuperBancos

/-- Art. 162.4: Identificación de entidades de servicios financieros tecnológicos. -/
def esEntidadServiciosTecnologicosArt162_4 (centradaEnTecnologiaDigitalOConRiesgoJPRFM : Bool) : Bool :=
  centradaEnTecnologiaDigitalOConRiesgoJPRFM

/-- Art. 162.5: Sociedades Especializadas de Depósitos y Pagos Electrónicos (SEDPES): autorización BCE y 100% en BCE/encaje. -/
def reglasSEDPESArt162_5 (autorizadaPorBCE totalidadRecursosEnBCEoEncaje cumpleReglasTecnologicas : Bool) : Bool :=
  autorizadaPorBCE && totalidadRecursosEnBCEoEncaje && cumpleReglasTecnologicas

/-- Art. 163: Composición del sector financiero popular y solidario. -/
def esEntidadSectorPopularYSolidarioArt163 (perteneceCOACCajaCentralMutualistaOAusiliarSEPS : Bool) : Bool :=
  perteneceCOACCajaCentralMutualistaOAusiliarSEPS

/-- Art. 164: Clasificación de subsidiarias (> 50%) y afiliadas (>= 20% y < 50% o influencia en gestión). -/
def clasificarSubsidiariaOAfiliadaArt164 (participacionBps : PuntosBase) (influenciaGestion : Bool) : RelacionSocietariaArt164 :=
  if participacionBps.valor > umbralSubsidiariaBpsArt164.valor then .subsidiaria
  else if (participacionBps.valor ≥ umbralAfiliadaMinBpsArt164.valor && participacionBps.valor < umbralSubsidiariaBpsArt164.valor) ||
          influenciaGestion then .afiliada
  else .participacionMinorSinInfluencia

/-- Art. 165: Capital suscrito y pagado mínimo >= 50% del capital autorizado en sectores público y privado. -/
def capitalSuscritoYPagadoMinimoArt165
    (sector : SectorSistemaFinancieroArt160)
    (capitalAutorizado capitalSuscritoPagado : Nat) : Bool :=
  match sector with
  | .sectorPopularYSolidario => true
  | _ => capitalSuscritoPagado ≥ aplicarPuntosBase capitalAutorizado minCapitalSuscritoPagadoBpsArt165

/-- Art. 166: Aumento de capital autorizado, inscripción mercantil, notificación SB y revisión de licitud de fondos. -/
def aumentoCapitalYVigenciaLegalidadArt166 (aprobadoEInscrito notificadoSB fondosLicitos : Bool) : Bool :=
  aprobadoEInscrito && notificadoSB && fondosLicitos

/-- Art. 167: Prohibición de anunciar capital distinto al suscrito y pagado (o asignado en sucursales extranjeras). -/
def anuncioPublicoCapitalArt167 (anunciaSoloCapitalSuscritoPagadoOAsignado : Bool) : Bool :=
  anunciaSoloCapitalSuscritoPagadoOAsignado

/-- Art. 168: Fondo de reserva legal >= 50% del capital suscrito y pagado, formado con >= 10% de utilidades anuales. -/
def fondoReservaLegalArt168 (capitalSuscritoPagado reservaActual utilidadesAnuales aporteAnual : Nat) : Bool :=
  if reservaActual < aplicarPuntosBase capitalSuscritoPagado metaFondoReservaLegalBpsArt168 then
    aporteAnual ≥ aplicarPuntosBase utilidadesAnuales aporteMinUtilidadesReservaLegalBpsArt168
  else true

/-- Art. 169: Propiedad patrimonial con influencia (>= 25% directa o indirecta del capital). -/
def esPropiedadPatrimonialConInfluenciaArt169 (participacionTotalBps : PuntosBase) : Bool :=
  participacionTotalBps.valor ≥ umbralPropiedadInfluenciaBpsArt169.valor

/-- Art. 170: Fusión financiera entre dos o más entidades del mismo sector. -/
def esFusionFinancieraArt170 (numEntidades : Nat) (mismoSector : Bool) : Bool :=
  numEntidades ≥ minEntidadesFusionArt170 && mismoSector

/-- Art. 171: Fusión ordinaria vs extraordinaria (entidad con deficiencia de patrimonio técnico requiere aceptación expresa). -/
def clasificarYValidarFusionArt171
    (algunaConDeficienciaPatrimonioTecnico aceptacionExpresaRepLegalSinDeficiencia : Bool) :
    TipoFusionArt171 × Bool :=
  if !algunaConDeficienciaPatrimonioTecnico then (.ordinaria, true)
  else (.extraordinaria, aceptacionExpresaRepLegalSinDeficiencia)

/-- Art. 172: Exención tributaria para fusiones extraordinarias y fusiones entre cooperativas de ahorro y crédito. -/
def exencionTributariaFusionArt172 (esFusionExtraordinaria esFusionEntreCOAC : Bool) : Bool :=
  esFusionExtraordinaria || esFusionEntreCOAC

/-- Art. 173: Traspaso de pasivos y garantías en fusión sin requerir aceptación previa de clientes (notificación posterior). -/
def traspasoPasivosYGarantiasFusionArt173 (notificadoPosteriormentePorAbsorbente : Bool) : Bool :=
  notificadoPosteriormentePorAbsorbente

/-- Art. 174: Asunción universal del pasivo de la entidad absorbida por la absorbente. -/
def asuncionPasivosAbsorcionArt174 (absorbenteAsumePasivos : Bool) : Bool :=
  absorbenteAsumePasivos

/-- Art. 175: Conversión dentro del mismo sector sin alterar personalidad jurídica. -/
def esConversionFinancieraArt175 (mismoSector mantienePersonalidadJuridica : Bool) : Bool :=
  mismoSector && mantienePersonalidadJuridica

/-- Art. 176: Aprobación previa de fusión/conversión e informe previo de control de poder de mercado en ordinaria sobre límites. -/
def aprobacionFusionYControlPoderMercadoArt176
    (aprobadoOrganismoControl : Bool)
    (tipo : TipoFusionArt171)
    (superaLimitesMercado informePrevioSCPM : Bool) : Bool :=
  let controlMercado :=
    match tipo with
    | .extraordinaria => true
    | .ordinaria => !superaLimitesMercado || informePrevioSCPM
  aprobadoOrganismoControl && controlMercado

/-- Art. 177: Convenio de asociación entre dos o más entidades en funcionamiento dentro de plazos máximos JPRF. -/
def convenioAsociacionFinancieraArt177 (numEntidades : Nat) (autorizado dentroPlazoMaxJPRF : Bool) : Bool :=
  numEntidades ≥ minEntidadesAsociacionArt177 && autorizado && dentroPlazoMaxJPRF

/-- Art. 178: Responsabilidad solidaria de la entidad financiera extranjera por su sucursal u oficina de representación. -/
def responsabilidadSolidariaMatrizExtranjeraArt178 (matrizRespondeSolidariamente : Bool) : Bool :=
  matrizRespondeSolidariamente

/-- Art. 179: Domiciliación previa de sucursal extranjera y prohibición a acreedores de la matriz de ejecutar activos locales. -/
def domiciliacionYAcreedoresSucursalExtranjeraArt179 (autorizadaYDomiciliada acreedorMatrizEjecutaActivosEcuador : Bool) : Bool :=
  autorizadaYDomiciliada && !acreedorMatrizEjecutaActivosEcuador

/-- Art. 180: Prohibición de denominación ecuatoriana o confusa e indicación inequívoca de entidad extranjera. -/
def denominacionEntidadExtranjeraArt180 (usaDenominacionEcuatorianaOConfusa indicaCalidadExtranjeraInequivoca : Bool) : Bool :=
  !usaDenominacionEcuatorianaOConfusa && indicaCalidadExtranjeraInequivoca

/-- Art. 181: Ocho requisitos obligatorios (no paraíso fiscal SRI, apoderado inscrito, sometimiento jurisdiccional, sin vía diplomática). -/
def requisitosSucursalOficinaExtranjeraArt181 (enParaisoFiscalSRI apoderadoInscrito someteJurisdiccionEcuador renunciaViaDiplomatica : Bool) : Bool :=
  !enParaisoFiscalSRI && apoderadoInscrito && someteJurisdiccionEcuador && renunciaViaDiplomatica

/-- Art. 182: Autorización previa del organismo de control para abrir oficinas en el extranjero. -/
def oficinasEnExtranjeroArt182 (autorizadoOrganismoControl mantieneApoderados : Bool) : Bool :=
  autorizadoOrganismoControl && mantieneApoderados

/-- Art. 183: Participación accionarial en entidades financieras extranjeras: prohibida en paraísos fiscales; >50% subsidiaria, 20%-50% afiliada. -/
def participacionCapitalEntidadExtranjeraArt183
    (autorizada enParaisoFiscal estandarInferior : Bool)
    (participacionBps : PuntosBase) : Bool × RelacionSocietariaArt164 :=
  let valida := autorizada && !enParaisoFiscal && !estandarInferior
  let rel :=
    if participacionBps.valor > umbralSubsidiariaExtranjeraBpsArt183.valor then .subsidiaria
    else if participacionBps.valor ≥ umbralAfiliadaExtranjeraMinBpsArt183.valor &&
            participacionBps.valor ≤ umbralSubsidiariaExtranjeraBpsArt183.valor then .afiliada
    else .participacionMinorSinInfluencia
  (valida, rel)

/-- Art. 184: Cuatro condiciones para autorizar inversión u oficina en el extranjero. -/
def condicionesInversionExtranjeraArt184 (anuenciaExtranjera declaracionAntiEvasion normasPrudenciales aceptaInspeccionIlimitada : Bool) : Bool :=
  anuenciaExtranjera && declaracionAntiEvasion && normasPrudenciales && aceptaInspeccionIlimitada

/-- Art. 185: Resolución autorizatoria y deber de notificación inmediata de cualquier cambio en la participación. -/
def resolucionYNotificacionCambioParticipacionArt185 (huboCambio notificadoInmediatamente : Bool) : Bool :=
  !huboCambio || notificadoInmediatamente

/-- Art. 186: Presentación anual dentro de <= 90 días de finalizado el ejercicio de autorización vigente y balances auditados. -/
def presentacionAnualSubsidiariasExtranjeroArt186 (diasTrasCierre : Dias) (entregaInfoLavado : Bool) : Bool :=
  diasTrasCierre.valor ≤ plazoPresentacionAnualSubsidiariaDiasArt186.valor && entregaInfoLavado

/-- Art. 187: Causales de revocatoria de autorización en el extranjero y orden obligatoria de desinversión. -/
def causalesRevocatoriaInversionExtranjeraArt187 (modificaCondiciones noInforma graveProblemaOInfraccion ordenaDesinversion : Bool) : Bool :=
  !(modificaCondiciones || noInforma || graveProblemaOInfraccion) || ordenaDesinversion

/-- Art. 188: Cumplimiento en todo tiempo de los requerimientos financieros y de operación legales y JPRF. -/
def cumplimientoPermanenteRequerimientosArt188 (cumpleEnTodoTiempo : Bool) : Bool :=
  cumpleEnTodoTiempo

/-- Art. 190.1: Patrimonio técnico secundario <= 100% del primario, cobertura de deficiencia <= 3 meses
    y garantía incondicional >= 140% de la deficiencia por 6 meses. -/
def patrimonioTecnicoYGarantiaDeficienciaArt190_1
    (patPrimario patSecundario : Nat)
    (hayDeficiencia : Bool)
    (mesesCronogramaCobertura : Meses)
    (montoDeficiencia garantiaConstituida : Nat)
    (mesesVigenciaGarantia : Meses) : Bool :=
  let secValido := patSecundario ≤ aplicarPuntosBase patPrimario topePatrimonioTecnicoSecundarioBpsArt190_1
  if !hayDeficiencia then secValido
  else
    secValido &&
    mesesCronogramaCobertura.valor ≤ plazoMaxCubrirDeficienciaPatrimonioMesesArt190_1.valor &&
    garantiaConstituida ≥ aplicarPuntosBase montoDeficiencia garantiaDeficienciaPatrimonioBpsArt190_1 &&
    mesesVigenciaGarantia.valor ≥ plazoGarantiaDeficienciaMesesArt190_1.valor

/-- Art. 193: Solvencia de entidad financiera extranjera con participación > 20%: >= max(9%, mínimo país, mínimo JPRF). -/
def solvenciaEntidadExtranjeraParticipadaArt193
    (participacionBps solvenciaBps minPaisBps minJPRFBps : PuntosBase) : Bool :=
  if participacionBps.valor ≤ umbralParticipacionSolvenciaExtBpsArt193.valor then true
  else
    let piso := max pisoSolvenciaEntidadExtranjeraBpsArt193.valor (max minPaisBps.valor minJPRFBps.valor)
    solvenciaBps.valor ≥ piso

/-- Art. 194: Operaciones autorizadas diferenciadas entre sector público/privado y sector financiero popular y solidario. -/
def operacionAutorizadaPorSectorArt194
    (sector : SectorSistemaFinancieroArt160)
    (op : OperacionFinancieraCatalogoArt194)
    (esSegmento1SFPS acreditadaViaSNP : Bool) : Bool :=
  if !acreditadaViaSNP then false
  else match sector, op with
    | .sectorPopularYSolidario, .tarjetaCredito => esSegmento1SFPS
    | .sectorPopularYSolidario, .derivadosPorCuentaPropia => false
    | .sectorPublico, .prestamoASociosOMutualista => false
    | .sectorPrivado, .prestamoASociosOMutualista => false
    | _, _ => true

/-- Art. 195: Dación en pago o adjudicación judicial: 12 meses sin provisión; meses 13..24 con provisión de 1/12 mensual;
    límite máximo 24 meses (después subasta pública por Superintendencia y suspensión de derechos). -/
def plazoYProvisionesDacionPagoArt195 (mesesTenencia : Meses) (valorLibros provisionConstituida : Nat) : Bool × Bool :=
  let dentroPlazoTotal := mesesTenencia.valor ≤ plazoMaximoTotalDacionPagoMesesArt195.valor
  let provisionValida :=
    if mesesTenencia.valor ≤ plazoConservacionDacionPagoMesesArt195.valor then true
    else
      let mesesAdicionales := min (mesesTenencia.valor - plazoConservacionDacionPagoMesesArt195.valor) 12
      provisionConstituida ≥ (valorLibros * mesesAdicionales) / 12
  (dentroPlazoTotal, provisionValida)

/-- Art. 196: Bienes necesarios dentro de cupos JPRF y prohibición de seguros/valores más allá de lo autorizado por Código. -/
def bienesNecesariosYLimitesSegurosValoresArt196 (dentroCuposJPRF excedeAutorizacionSegurosValores : Bool) : Bool :=
  dentroCuposJPRF && !excedeAutorizacionSegurosValores

/-- Art. 197: Operaciones en otros medios de pago conforme normas JPRFM. -/
def operacionesOtrosMediosPagoArt197 (conformeNormasJPRFM : Bool) : Bool :=
  conformeNormasJPRFM

/-- Art. 198: Personas jurídicas no financieras con ventas a plazo o crédito sobre límites JPRF bajo control SCVS o SEPS. -/
def controlCreditoComercialNoFinancieroArt198 (superaLimiteJPRF sometidaControlSCVSoSEPS : Bool) : Bool :=
  !superaLimiteJPRF || sometidaControlSCVSoSEPS

/-- Art. 199: Potestad de organismos de control de disponer suspensión de operaciones en casos de ley. -/
def suspensionOperacionesPorOrganismoControlArt199 (causalLegalPresente : Bool) : Bool :=
  causalLegalPresente

/-- Art. 200: Apertura de oficinas con criterio territorial, permiso previo de funcionamiento y exhibición visible. -/
def oficinasYPermisoFuncionamientoArt200 (tienePermisoPrevio exhibeEnLugarVisible : Bool) : Bool :=
  tienePermisoPrevio && exhibeEnLugarVisible

/-- Art. 201: Atención al público y prohibición de suspender/terminar sin notificación previa >= 5 días. -/
def suspensionAtencionPublicoPlazoArt201 (diasAntelacionNotificacion : Dias) (notificoSuperYPublico : Bool) : Bool :=
  notificoSuperYPublico && diasAntelacionNotificacion.valor ≥ antelacionMinSuspensionAtencionDiasArt201.valor

/-- Art. 202: Continuidad de atención durante huelga con número indispensable de trabajadores y todas las oficinas abiertas. -/
def continuidadServiciosEnHuelgaArt202 (todasOficinasAbiertas personalIndispensableLaborando : Bool) : Bool :=
  todasOficinasAbiertas && personalIndispensableLaborando

/-- Art. 203: Cumplimiento de composición de activos financieros e inversiones según normas de la Junta. -/
def composicionActivosEInversionesArt203 (cumpleNormasComposicionJunta : Bool) : Bool :=
  cumpleNormasComposicionJunta

/-- Art. 204: Calificación permanente de activos/contingentes y constitución de provisiones. -/
def calificacionYProvisionActivosContingentesArt204 (calificaPermanentemente constituyeProvisiones : Bool) : Bool :=
  calificaPermanentemente && constituyeProvisiones

/-- Art. 205: Cobertura diferenciada: pérdidas esperadas con provisiones, pérdidas inesperadas con capital. -/
def coberturaPerdidasEsperadasEInesperadasArt205 (tipo : TipoPerdidaActivoArt205) (cubiertaConProvision cubiertaConCapital : Bool) : Bool :=
  match tipo with
  | .perdidaEsperada => cubiertaConProvision
  | .perdidaInesperada => cubiertaConCapital

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % del Bloque 02 (120/120 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-92", categoria := .regla_determinista, resumen := "Fuero de Corte Nacional de Justicia para miembros del directorio COSEDE, delegados y Gerente General.", funcionesAsociadas := ["fueroDirectorioYGerenteCOSEDEArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Divulgación del Seguro de Depósitos y cesación de reserva de informes tras 180 días desde liquidación.", funcionesAsociadas := ["divulgacionYCesacionReservaCOSEDEArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Dólar USD como moneda de curso legal, monopolio BCE de moneda fraccionaria y prohibición de imponer otra.", funcionesAsociadas := ["unidadMonetariaYCursLegalArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Satisfacción oportuna de demanda de especies monetarias y remesas físicas sujetas a prevención de lavado.", funcionesAsociadas := ["demandaEspeciesYRemesasFisicasArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Remesas físicas por exceso sobre metas JPRM con cargo a activos externos líquidos en el exterior.", funcionesAsociadas := ["remesasPorExcesoDemandaArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Canje de moneda al portador y a la vista sin cargo por el BCE y obligación del SFN.", funcionesAsociadas := ["canjeMonedaSinCargoArt97"] }
  , { unidadId := "art-98", categoria := .regla_derrotable, resumen := "Prohibición de falsificación, fundición (salvo BCE) y circulación de moneda no autorizada.", funcionesAsociadas := ["prohibicionMonedaNoAutorizadaArt98"] }
  , { unidadId := "art-98-1", categoria := .regla_determinista, resumen := "Custodia por el BCE de moneda falsificada y destrucción por orden judicial competente.", funcionesAsociadas := ["custodiaYDestruccionMonedaFalsificadaArt98_1"] }
  , { unidadId := "art-99", categoria := .definicion, resumen := "Definición de medios de pago físicos (cheques) y electrónicos incluyendo billeteras electrónicas.", funcionesAsociadas := ["esMedioPagoReconocidoArt99"] }
  , { unidadId := "art-99-1", categoria := .definicion, resumen := "Definición de proveedores de servicios de activos virtuales como sujetos obligados.", funcionesAsociadas := ["esProveedorServiciosActivosVirtualesArt99_1"] }
  , { unidadId := "art-99-2", categoria := .definicion, resumen := "Definición legal de activo virtual como representación electrónica de valor transferible.", funcionesAsociadas := ["esActivoVirtualArt99_2"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Pacto en divisas distintas del USD y cumplimiento al cambio vigente en fecha de vencimiento.", funcionesAsociadas := ["cumplimientoObligacionDivisaDistintaArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Autorización de medios de pago electrónicos y liquidación/compensación obligatoria en el BCE.", funcionesAsociadas := ["operacionYLiquidacionMediosElectronicosArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Exclusividad del BCE y entidades autorizadas del SFN para recibir depósitos monetarios.", funcionesAsociadas := ["exclusividadDepositosMonetariosArt102"] }
  , { unidadId := "art-103", categoria := .regla_derrotable, resumen := "Integración del Sistema Nacional de Pagos y reserva de informes de supervisión salvo excepciones.", funcionesAsociadas := ["sistemaNacionalPagosYReservaSupervisionArt103"] }
  , { unidadId := "art-104", categoria := .definicion, resumen := "Definición del Sistema Central de Pagos a cargo del Banco Central del Ecuador.", funcionesAsociadas := ["esSistemaCentralPagosArt104"] }
  , { unidadId := "art-105", categoria := .definicion, resumen := "Definición de sistemas auxiliares de pago públicos o privados autorizados por el BCE.", funcionesAsociadas := ["esSistemaAuxiliarPagosArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Irrevocabilidad de pagos aceptados, efecto futuro de medidas cautelares y validez de firma electrónica.", funcionesAsociadas := ["irrevocabilidadPagosYValidezFirmaArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Archivo de soportes y responsabilidad administrativa, civil y penal de participantes del SNP.", funcionesAsociadas := ["archivoYResponsabilidadParticipanteSNPArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Compensación/liquidación por el BCE y cobertura de deficiencias en cámaras con el Fondo de Liquidez.", funcionesAsociadas := ["compensacionLiquidacionYCoberturaFLArt108"] }
  , { unidadId := "art-109", categoria := .regla_derrotable, resumen := "Vigilancia, autorización previa obligatoria del BCE y deber informativo de sistemas auxiliares.", funcionesAsociadas := ["supervisionYAutorizacionSAPArt109"] }
  , { unidadId := "art-109-1", categoria := .regla_determinista, resumen := "Facultad sancionatoria del BCE contra personas jurídicas que operen SAP sin autorización.", funcionesAsociadas := ["sancionOperacionSAPSinAutorizacionArt109_1"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Disposición de medidas correctivas a sistemas auxiliares de pago por incumplimientos.", funcionesAsociadas := ["medidasCorrectivasSAPArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Tipificación de nueve infracciones en sistemas auxiliares de pago (1-3 graves, 4-9 muy graves).", funcionesAsociadas := ["clasificarInfraccionSAPArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Multas a SAP (<= 300 SBU graves; 300-1000 SBU muy graves) y obligación de subsanar.", funcionesAsociadas := ["rangoMultaSAPArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Multa hasta USD 800.000 actualizada por IPC y suspensión inmediata por operar SCP/SAP sin autorización.", funcionesAsociadas := ["sancionOperacionSinAutorizacionSNPBCEArt113"] }
  , { unidadId := "art-114", categoria := .regla_mixta, resumen := "Criterios de graduación, concurso ideal de infracciones y remisión al procedimiento Art. 277.", funcionesAsociadas := ["graduacionYConcursoSancionesArt114"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Concurrencia de sanciones administrativas con responsabilidades civiles, penales y subsanación.", funcionesAsociadas := ["concurrenciaResponsabilidadYSancionesArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Función del BCE como Custodio y Depósito Centralizado de Compensación y Liquidación de Valores.", funcionesAsociadas := ["custodiaYDepositoValoresBCEArt116"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Operaciones de liquidez sujetas al objetivo Art. 27, regla de respaldo y techo de la JPRM.", funcionesAsociadas := ["autorizacionOperacionesLiquidezBCEArt118"] }
  , { unidadId := "art-118-1", categoria := .definicion, resumen := "Enumeración de los cuatro instrumentos de gestión de liquidez del Banco Central del Ecuador.", funcionesAsociadas := ["instrumentoGestionLiquidezArt118_1"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Informe semestral (<= 6 meses) del BCE a la JPRM sobre la liquidez económica con datos del MEF.", funcionesAsociadas := ["informeSemestralLiquidezBCEArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Obligación de las entidades del SFN de mantener en el país la proporción de liquidez doméstica.", funcionesAsociadas := ["liquidezDomesticaObligatoriaArt120"] }
  , { unidadId := "art-121", categoria := .regla_derrotable, resumen := "Obligación de reservas de liquidez en el BCE con excepción de SEDPES respaldadas al 100%.", funcionesAsociadas := ["reservasLiquidezYExcepcionSEDPESArt121"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "No remuneración de la reserva obligatoria y remuneración facultativa sobre el exceso de reservas.", funcionesAsociadas := ["remuneracionReservasLiquidezArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Multa a tasa máxima legal sobre deficiencia de liquidez y sanción grave por reincidencia anual.", funcionesAsociadas := ["multaDeficienciaLiquidezYReincidenciaArt123"] }
  , { unidadId := "art-126", categoria := .regla_determinista, resumen := "Emisión de Títulos del Banco Central (TBC) menores a 360 días excluidos de deuda pública.", funcionesAsociadas := ["emisionTitulosBancoCentralArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Operaciones de mercado abierto únicamente por reporto o compra definitiva de valores del BCE.", funcionesAsociadas := ["operacionesMercadoAbiertoBCEArt127"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Operaciones de redescuento excluyendo títulos públicos y limitadas al Cuarto Sistema.", funcionesAsociadas := ["operacionesRedescuentoBCEArt128"] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Sistema de tasas de interés de la JPRF, prohibición de anatocismo y tasa social microcrédito.", funcionesAsociadas := ["tasasInteresYProhibicionAnatocismoArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Fijación por JPRFM de tasas activas, pasivas y tarifas del Banco Central del Ecuador.", funcionesAsociadas := ["tasasYTarifasBCEArt131"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Operaciones del BCE con oro/metales y prohibición absoluta de financiar o respaldar al sector público.", funcionesAsociadas := ["operacionesOroYMetalesPreciososBCEArt135"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Inembargabilidad, inmunidad soberana y protección frente a medidas cautelares de activos del BCE.", funcionesAsociadas := ["inembargabilidadActivosBCEArt136"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Transferencia mensual de rendimientos de inversiones de fondos IESS excluidos de utilidades BCE.", funcionesAsociadas := ["rendimientosFondosIESSBCEArt139"] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "Adquisición de divisas por BCE y apertura de cuentas en el exterior previa autorización JPRM y MEF.", funcionesAsociadas := ["agenteFiscalDivisasYCuentasExteriorArt140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Regulación de compra/venta obligatoria de divisas al BCE y mercado libre cambiario.", funcionesAsociadas := ["regulacionDivisasYMercadoLibreArt141"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Autorización de actividades financieras, permiso de funcionamiento y reserva de denominaciones.", funcionesAsociadas := ["autorizacionActividadesYDenominacionReservadaArt144"] }
  , { unidadId := "art-145", categoria := .regla_mixta, resumen := "Causales de revocatoria de autorización (inactividad >= 6 meses o falsedad) y liquidación forzosa.", funcionesAsociadas := ["revocatoriaAutorizacionFinancieraArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Debido proceso y no suspensión de la resolución de revocatoria por recursos o demandas.", funcionesAsociadas := ["procedimientoYNoSuspensionRevocatoriaArt146"] }
  , { unidadId := "art-147", categoria := .no_operativa, resumen := "Declaración programática sobre responsabilidad estatal de democratización y acceso financiero.", funcionesAsociadas := [] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Prohibición absoluta de congelamiento o retención arbitraria y generalizada de fondos o depósitos.", funcionesAsociadas := ["cumpleProhibicionCongelamientoDepositosArt148"] }
  , { unidadId := "art-149", categoria := .definicion, resumen := "Creación, objeto y supervisión del sistema de garantía crediticia.", funcionesAsociadas := ["elegibilidadGarantiaCrediticiaArt149"] }
  , { unidadId := "art-150", categoria := .regla_determinista, resumen := "Sujeción de todas las entidades del sistema financiero nacional a la regulación de la JPRF.", funcionesAsociadas := ["sujecionRegulacionJPRFArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Principio de regulación diferenciada por sector, segmento o actividad.", funcionesAsociadas := ["regulacionDiferenciadaSFNArt151"] }
  , { unidadId := "art-152", categoria := .regla_mixta, resumen := "Derechos del usuario a información precisa, libre elección sin coacción y revelación de conflictos.", funcionesAsociadas := ["derechosInformacionYEleccionUsuarioArt152"] }
  , { unidadId := "art-152-1", categoria := .regla_determinista, resumen := "Irrenunciabilidad de derechos de usuarios y clientes financieros y nulidad de renuncia.", funcionesAsociadas := ["irrenunciabilidadDerechosUsuarioArt152_1"] }
  , { unidadId := "art-152-2", categoria := .regla_determinista, resumen := "Regla interpretativa en caso de duda velando por los derechos de los usuarios y clientes.", funcionesAsociadas := ["reglaInDubioProUsuarioArt152_2"] }
  , { unidadId := "art-152-3", categoria := .no_operativa, resumen := "Mandato programático sobre Política Nacional de Inclusión y Educación Financiera.", funcionesAsociadas := [] }
  , { unidadId := "art-153", categoria := .estandar_abierto { unidadId := "art-153", conceptoIndeterminado := "Servicios financieros eficientes, oportunos y transparentes bajo estándares de calidad", motivoAbstencion := "Estándar cualitativo de calidad y satisfacción remitido a regulación secundaria de la JPRF.", autoridadInterprete := "Junta de Política y Regulación Financiera y Superintendencias" }, resumen := "Estándares de calidad, transparencia y medición de satisfacción de los servicios financieros.", funcionesAsociadas := [] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Requisito de aceptación previa y expresa para todo cargo por servicios financieros y no financieros.", funcionesAsociadas := ["aceptacionPreviaCargosArt154"] }
  , { unidadId := "art-155", categoria := .regla_derrotable, resumen := "Derecho del usuario financiero a protección y confidencialidad de su información personal.", funcionesAsociadas := ["confidencialidadDatosUsuarioArt155"] }
  , { unidadId := "art-155-1", categoria := .regla_mixta, resumen := "Protección efectiva frente a nueve vulneraciones y publicación web de contratos estandarizados.", funcionesAsociadas := ["proteccionYPublicacionContratosArt155_1"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Deber de vigilancia y protección de derechos de usuarios por los organismos de control.", funcionesAsociadas := ["vigilanciaDerechosUsuariosOrganismosControlArt156"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Derecho a reclamar y entrega semestral (<= 6 meses) de reporte de reclamos y montos devueltos.", funcionesAsociadas := ["reclamosYReporteSemestralArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Defensor del cliente independiente sin vinculación societaria ni administrativa.", funcionesAsociadas := ["defensorDelClienteIndependienteArt158"] }
  , { unidadId := "art-158-1", categoria := .regla_determinista, resumen := "Plazos de atención de reclamos (15/40 días), instancia superintendencia (60 días) y devoluciones (3/10 días).", funcionesAsociadas := ["plazosAtencionReclamosYDevolucionArt158_1"] }
  , { unidadId := "art-158-2", categoria := .regla_determinista, resumen := "Carga de la prueba sobre la entidad financiera para acreditar aceptación previa y expresa.", funcionesAsociadas := ["cargaPruebaAceptacionPreviaArt158_2"] }
  , { unidadId := "art-158-3", categoria := .regla_determinista, resumen := "Verificación anual (<= 12 meses) y restitución de oficio con intereses en <= 30 días.", funcionesAsociadas := ["verificacionYRestitucionDeOficioArt158_3"] }
  , { unidadId := "art-158-4", categoria := .regla_determinista, resumen := "Notificación clara sin siglas ni palabras cortadas y canal inmediato para reportar o suspender cargos.", funcionesAsociadas := ["notificacionClaraCargosYCanalSuspensionArt158_4"] }
  , { unidadId := "art-158-5", categoria := .regla_determinista, resumen := "Cinco causales obligatorias de orden de suspensión de cobros o cargos por superintendencias.", funcionesAsociadas := ["causalesSuspensionCobroSuperintendenciaArt158_5"] }
  , { unidadId := "art-158-6", categoria := .regla_determinista, resumen := "Prohibición absoluta de contratar servicios no financieros a través de cajeros automáticos.", funcionesAsociadas := ["cumpleProhibicionNoFinancierosEnATMArt158_6"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Catastro público web de superintendencias y trazabilidad de accionistas persona natural > 2%.", funcionesAsociadas := ["catastroPublicoYUmbralAccionistasArt159"] }
  , { unidadId := "art-160", categoria := .definicion, resumen := "Integración tripartita del sistema financiero nacional (público, privado y popular y solidario).", funcionesAsociadas := ["sectorSistemaFinancieroNacionalArt160"] }
  , { unidadId := "art-161", categoria := .definicion, resumen := "Composición del sector financiero público (bancos y corporaciones de segundo piso).", funcionesAsociadas := ["entidadSectorFinancieroPublicoArt161"] }
  , { unidadId := "art-162-1", categoria := .definicion, resumen := "Definición de entidades financieras y clasificación en bancos múltiples (>= 2 segmentos) y especializados.", funcionesAsociadas := ["clasificarBancoMultipleOEspecializadoArt162_1"] }
  , { unidadId := "art-162-2", categoria := .definicion, resumen := "Enumeración taxativa de entidades de servicios financieros.", funcionesAsociadas := ["esEntidadServiciosFinancierosArt162_2"] }
  , { unidadId := "art-162-3", categoria := .definicion, resumen := "Definición de entidades de servicios auxiliares del sistema financiero.", funcionesAsociadas := ["esEntidadServiciosAuxiliaresArt162_3"] }
  , { unidadId := "art-162-4", categoria := .definicion, resumen := "Definición de entidades de servicios financieros tecnológicos.", funcionesAsociadas := ["esEntidadServiciosTecnologicosArt162_4"] }
  , { unidadId := "art-162-5", categoria := .regla_determinista, resumen := "Reglas para SEDPES: autorización BCE, depósito del 100% de recursos en BCE/encaje y régimen fintech.", funcionesAsociadas := ["reglasSEDPESArt162_5"] }
  , { unidadId := "art-163", categoria := .definicion, resumen := "Composición del sector financiero popular y solidario.", funcionesAsociadas := ["esEntidadSectorPopularYSolidarioArt163"] }
  , { unidadId := "art-164", categoria := .definicion, resumen := "Definición de subsidiaria (> 50%) y afiliada (20% a < 50% o influencia en gestión).", funcionesAsociadas := ["clasificarSubsidiariaOAfiliadaArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Capital suscrito y pagado >= 50% del autorizado (público/privado) y capital ilimitado en SFPS.", funcionesAsociadas := ["capitalSuscritoYPagadoMinimoArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Aumento de capital autorizado, inscripción mercantil y verificación de licitud de fondos por SB.", funcionesAsociadas := ["aumentoCapitalYVigenciaLegalidadArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Obligación de anunciar únicamente el capital suscrito y pagado o asignado.", funcionesAsociadas := ["anuncioPublicoCapitalArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Fondo de reserva legal >= 50% del capital con al menos 10% de utilidades anuales.", funcionesAsociadas := ["fondoReservaLegalArt168"] }
  , { unidadId := "art-169", categoria := .definicion, resumen := "Umbral de propiedad patrimonial con influencia (>= 25% directa o indirecta del capital).", funcionesAsociadas := ["esPropiedadPatrimonialConInfluenciaArt169"] }
  , { unidadId := "art-170", categoria := .definicion, resumen := "Definición de fusión financiera entre dos o más entidades del mismo sector.", funcionesAsociadas := ["esFusionFinancieraArt170"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Fusión ordinaria y fusión extraordinaria (deficiencia técnica con aceptación expresa del representante legal).", funcionesAsociadas := ["clasificarYValidarFusionArt171"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Exención tributaria de fusiones extraordinarias y fusiones de cooperativas de ahorro y crédito.", funcionesAsociadas := ["exencionTributariaFusionArt172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Transferencia de pasivos y garantías en fusión sin aceptación previa de clientes y notificación posterior.", funcionesAsociadas := ["traspasoPasivosYGarantiasFusionArt173"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Asunción del pasivo de la entidad absorbida por la absorbente.", funcionesAsociadas := ["asuncionPasivosAbsorcionArt174"] }
  , { unidadId := "art-175", categoria := .definicion, resumen := "Definición de conversión dentro del mismo sector sin alterar personalidad jurídica.", funcionesAsociadas := ["esConversionFinancieraArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Aprobación previa de fusión/conversión e informe previo de control de poder de mercado en ordinaria.", funcionesAsociadas := ["aprobacionFusionYControlPoderMercadoArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Convenio de asociación financiera entre dos o más entidades dentro de plazos máximos JPRF.", funcionesAsociadas := ["convenioAsociacionFinancieraArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de la entidad financiera extranjera por su sucursal u oficina de representación.", funcionesAsociadas := ["responsabilidadSolidariaMatrizExtranjeraArt178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Autorización, domiciliación previa de sucursales extranjeras y protección de activos locales.", funcionesAsociadas := ["domiciliacionYAcreedoresSucursalExtranjeraArt179"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Prohibición de denominaciones ecuatorianas o confusas e indicación inequívoca de entidad extranjera.", funcionesAsociadas := ["denominacionEntidadExtranjeraArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Ocho requisitos obligatorios para sucursales u oficinas de representación de entidades extranjeras.", funcionesAsociadas := ["requisitosSucursalOficinaExtranjeraArt181"] }
  , { unidadId := "art-182", categoria := .regla_determinista, resumen := "Apertura de oficinas en el extranjero previa autorización del organismo de control ecuatoriano.", funcionesAsociadas := ["oficinasEnExtranjeroArt182"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Participación en capital de entidades extranjeras (prohibición paraísos fiscales, >50% subsidiaria, 20-50% afiliada).", funcionesAsociadas := ["participacionCapitalEntidadExtranjeraArt183"] }
  , { unidadId := "art-184", categoria := .regla_determinista, resumen := "Cuatro condiciones habilitantes para invertir u operar en entidades financieras extranjeras.", funcionesAsociadas := ["condicionesInversionExtranjeraArt184"] }
  , { unidadId := "art-185", categoria := .regla_determinista, resumen := "Resolución de autorización y deber de notificar de forma inmediata cualquier cambio de participación.", funcionesAsociadas := ["resolucionYNotificacionCambioParticipacionArt185"] }
  , { unidadId := "art-186", categoria := .regla_determinista, resumen := "Presentación anual dentro de 90 días de autorización vigente y balances auditados de subsidiarias.", funcionesAsociadas := ["presentacionAnualSubsidiariasExtranjeroArt186"] }
  , { unidadId := "art-187", categoria := .regla_determinista, resumen := "Cuatro causales de revocatoria de inversión en el extranjero y orden de desinversión.", funcionesAsociadas := ["causalesRevocatoriaInversionExtranjeraArt187"] }
  , { unidadId := "art-188", categoria := .regla_determinista, resumen := "Cumplimiento permanente en todo tiempo de requerimientos financieros y operativos.", funcionesAsociadas := ["cumplimientoPermanenteRequerimientosArt188"] }
  , { unidadId := "art-189", categoria := .estandar_abierto { unidadId := "art-189", conceptoIndeterminado := "Niveles suficientes de activos líquidos de alta calidad libres de gravamen", motivoAbstencion := "Los coeficientes cuantitativos de liquidez inmediata, estructural y brechas quedan diferidos a la JPRFM.", autoridadInterprete := "Junta de Política y Regulación Financiera y Monetaria" }, resumen := "Obligación de mantener liquidez suficiente medida por parámetros prudenciales de la JPRFM.", funcionesAsociadas := [] }
  , { unidadId := "art-190-1", categoria := .regla_determinista, resumen := "Patrimonio técnico secundario <= 100% primario, cobertura deficiencia <= 3 meses y garantía >= 140% por 6 meses.", funcionesAsociadas := ["patrimonioTecnicoYGarantiaDeficienciaArt190_1"] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Piso de solvencia >= 9% (o mínimo país/Junta) en entidades extranjeras con participación > 20%.", funcionesAsociadas := ["solvenciaEntidadExtranjeraParticipadaArt193"] }
  , { unidadId := "art-194", categoria := .regla_determinista, resumen := "Catálogo de operaciones activas, pasivas, contingentes y servicios diferenciados por sector financiero.", funcionesAsociadas := ["operacionAutorizadaPorSectorArt194"] }
  , { unidadId := "art-195", categoria := .regla_determinista, resumen := "Tenencia de bienes en dación/adjudicación: 1 año, provisión 1/12 mensual en año adicional y tope 2 años.", funcionesAsociadas := ["plazoYProvisionesDacionPagoArt195"] }
  , { unidadId := "art-196", categoria := .regla_derrotable, resumen := "Adquisición de bienes necesarios dentro de cupos JPRF y límite a actividades de seguros y valores.", funcionesAsociadas := ["bienesNecesariosYLimitesSegurosValoresArt196"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Realización de operaciones en otros medios de pago conforme normas de la JPRFM.", funcionesAsociadas := ["operacionesOtrosMediosPagoArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Control SCVS/SEPS sobre personas jurídicas no financieras con ventas a plazo o crédito sobre límites JPRF.", funcionesAsociadas := ["controlCreditoComercialNoFinancieroArt198"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Potestad de los organismos de control para disponer la suspensión de operaciones según la ley.", funcionesAsociadas := ["suspensionOperacionesPorOrganismoControlArt199"] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Apertura de oficinas bajo criterio territorial, permiso previo y exhibición pública visible.", funcionesAsociadas := ["oficinasYPermisoFuncionamientoArt200"] }
  , { unidadId := "art-201", categoria := .regla_determinista, resumen := "Prohibición de suspender atención al público sin notificación previa de al menos 5 días.", funcionesAsociadas := ["suspensionAtencionPublicoPlazoArt201"] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Continuidad obligatoria de atención en todas las oficinas durante huelga con personal indispensable.", funcionesAsociadas := ["continuidadServiciosEnHuelgaArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Sujeción a normas de composición de estructura de activos e instrumentos de inversión.", funcionesAsociadas := ["composicionActivosEInversionesArt203"] }
  , { unidadId := "art-204", categoria := .regla_determinista, resumen := "Calificación permanente de activos y contingentes y constitución de provisiones.", funcionesAsociadas := ["calificacionYProvisionActivosContingentesArt204"] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Cuenta de valuación de activos: pérdidas esperadas con provisiones e inesperadas con capital.", funcionesAsociadas := ["coberturaPerdidasEsperadasEInesperadasArt205"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y pruebas de fronteras exactas
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_art94_prohibido_imponer_otra_moneda :
    ∀ (expUSD : Bool),
      unidadMonetariaYCursLegalArt94 expUSD true = false := by
  intro expUSD
  cases expUSD <;> rfl

theorem thm_art121_sedpe_respaldada_exenta_reserva :
    reservasLiquidezYExcepcionSEDPESArt121 true true false = true := by
  rfl

theorem thm_art130_prohibicion_absoluta_anatocismo :
    ∀ (respJPRF : Bool),
      tasasInteresYProhibicionAnatocismoArt130 true respJPRF = false := by
  intro respJPRF
  rfl

theorem thm_art135_oro_no_respalda_sector_publico :
    ∀ (aut : Bool),
      operacionesOroYMetalesPreciososBCEArt135 aut true = false := by
  intro aut
  cases aut <;> rfl

theorem thm_art148_prohibido_congelamiento_arbitrario :
    cumpleProhibicionCongelamientoDepositosArt148 true = false := by
  rfl

theorem thm_art152_1_renuncia_derechos_ineficaz :
    irrenunciabilidadDerechosUsuarioArt152_1 true = false := by
  rfl

theorem thm_art158_6_prohibido_no_financieros_en_atm :
    cumpleProhibicionNoFinancierosEnATMArt158_6 true = false := by
  rfl

theorem thm_art190_1_garantia_menor_a_140_porciento_falla :
    ∀ (patP patS defic gar : Nat) (m1 m2 : Meses),
      gar < aplicarPuntosBase defic garantiaDeficienciaPatrimonioBpsArt190_1 →
      patrimonioTecnicoYGarantiaDeficienciaArt190_1 patP patS true m1 defic gar m2 = false := by
  intro patP patS defic gar m1 m2 hlt
  unfold patrimonioTecnicoYGarantiaDeficienciaArt190_1
  simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, Bool.and_eq_false_iff,
    decide_eq_false_iff_not, Nat.not_le]
  left
  right
  exact hlt

theorem thm_art194_sfps_no_segmento1_sin_tarjeta_credito :
    ∀ (ac : Bool),
      operacionAutorizadaPorSectorArt194 .sectorPopularYSolidario .tarjetaCredito false ac = false := by
  intro ac
  cases ac <;> rfl

-- Pruebas de fronteras exactas (x-1, x, x+1) y cobertura del 100 % de funciones ejecutables
example :
    fueroDirectorioYGerenteCOSEDEArt92 true = true ∧
    divulgacionYCesacionReservaCOSEDEArt93 true ⟨179⟩ = false ∧
    divulgacionYCesacionReservaCOSEDEArt93 true ⟨180⟩ = false ∧
    divulgacionYCesacionReservaCOSEDEArt93 true ⟨181⟩ = true ∧
    unidadMonetariaYCursLegalArt94 true false = true ∧
    demandaEspeciesYRemesasFisicasArt95 true false = true ∧
    remesasPorExcesoDemandaArt96 true true true = true ∧
    canjeMonedaSinCargoArt97 true = true ∧
    prohibicionMonedaNoAutorizadaArt98 false true false = false ∧
    prohibicionMonedaNoAutorizadaArt98 true true false = true ∧
    custodiaYDestruccionMonedaFalsificadaArt98_1 true true = true ∧
    esMedioPagoReconocidoArt99 .billeteraElectronica = true ∧
    esMedioPagoReconocidoArt99 .truequeSinAutorizacion = false ∧
    esProveedorServiciosActivosVirtualesArt99_1 .custodiaOAdministracionActivosVirtuales = true ∧
    esProveedorServiciosActivosVirtualesArt99_1 .actividadSinRelacionVirtual = false ∧
    esActivoVirtualArt99_2 true true true true = true ∧
    cumplimientoObligacionDivisaDistintaArt100 true true = true ∧
    operacionYLiquidacionMediosElectronicosArt101 true true = true ∧
    exclusividadDepositosMonetariosArt102 true = true ∧
    sistemaNacionalPagosYReservaSupervisionArt103 false false = true ∧
    esSistemaCentralPagosArt104 true true = true ∧
    esSistemaAuxiliarPagosArt105 true = true ∧
    irrevocabilidadPagosYValidezFirmaArt106 true false = true ∧
    archivoYResponsabilidadParticipanteSNPArt107 true true = true ∧
    compensacionLiquidacionYCoberturaFLArt108 true = true ∧
    supervisionYAutorizacionSAPArt109 true true = true ∧
    sancionOperacionSAPSinAutorizacionArt109_1 true = true ∧
    medidasCorrectivasSAPArt110 true = true ∧
    clasificarInfraccionSAPArt111 .modificarSinAutorizacionBCE = .grave ∧
    clasificarInfraccionSAPArt111 .incumplirInteroperabilidad = .muyGrave := by
  decide

example :
    rangoMultaSAPArt112 .grave ⟨299⟩ true = true ∧
    rangoMultaSAPArt112 .grave ⟨300⟩ true = true ∧
    rangoMultaSAPArt112 .grave ⟨301⟩ true = false ∧
    rangoMultaSAPArt112 .muyGrave ⟨299⟩ true = false ∧
    rangoMultaSAPArt112 .muyGrave ⟨300⟩ true = true ∧
    rangoMultaSAPArt112 .muyGrave ⟨1000⟩ true = true ∧
    rangoMultaSAPArt112 .muyGrave ⟨1001⟩ true = false ∧
    sancionOperacionSinAutorizacionSNPBCEArt113 ⟨799999⟩ true = true ∧
    sancionOperacionSinAutorizacionSNPBCEArt113 ⟨800000⟩ true = true ∧
    sancionOperacionSinAutorizacionSNPBCEArt113 ⟨800001⟩ true = false ∧
    graduacionYConcursoSancionesArt114 2 1 100 500 = 100 ∧
    concurrenciaResponsabilidadYSancionesArt115 true = true ∧
    custodiaYDepositoValoresBCEArt116 true = true ∧
    autorizacionOperacionesLiquidezBCEArt118 true true = true ∧
    instrumentoGestionLiquidezArt118_1 .encaje true = true ∧
    informeSemestralLiquidezBCEArt119 ⟨0⟩ true = false ∧
    informeSemestralLiquidezBCEArt119 ⟨1⟩ true = true ∧
    informeSemestralLiquidezBCEArt119 ⟨6⟩ true = true ∧
    informeSemestralLiquidezBCEArt119 ⟨7⟩ true = false ∧
    liquidezDomesticaObligatoriaArt120 true = true ∧
    reservasLiquidezYExcepcionSEDPESArt121 false false true = true ∧
    remuneracionReservasLiquidezArt122 true true = true ∧
    multaDeficienciaLiquidezYReincidenciaArt123 10000 ⟨800⟩ true ⟨1⟩ = (800, true) ∧
    multaDeficienciaLiquidezYReincidenciaArt123 10000 ⟨800⟩ true ⟨2⟩ = (800, false) ∧
    emisionTitulosBancoCentralArt126 ⟨0⟩ false = false ∧
    emisionTitulosBancoCentralArt126 ⟨1⟩ false = true ∧
    emisionTitulosBancoCentralArt126 ⟨359⟩ false = true ∧
    emisionTitulosBancoCentralArt126 ⟨360⟩ false = false ∧
    operacionesMercadoAbiertoBCEArt127 true true true = true ∧
    operacionesRedescuentoBCEArt128 false true 2 = false ∧
    operacionesRedescuentoBCEArt128 false true 3 = true ∧
    operacionesRedescuentoBCEArt128 false true 4 = true ∧
    tasasInteresYProhibicionAnatocismoArt130 false true = true ∧
    tasasYTarifasBCEArt131 true = true ∧
    operacionesOroYMetalesPreciososBCEArt135 true false = true ∧
    inembargabilidadActivosBCEArt136 true = true ∧
    rendimientosFondosIESSBCEArt139 true true = true ∧
    agenteFiscalDivisasYCuentasExteriorArt140 true true true = true ∧
    regulacionDivisasYMercadoLibreArt141 true true = true := by
  decide

example :
    autorizacionActividadesYDenominacionReservadaArt144 true true false = true ∧
    revocatoriaAutorizacionFinancieraArt145 ⟨5⟩ false false = (false, false) ∧
    revocatoriaAutorizacionFinancieraArt145 ⟨6⟩ false true = (true, true) ∧
    revocatoriaAutorizacionFinancieraArt145 ⟨7⟩ false false = (true, false) ∧
    procedimientoYNoSuspensionRevocatoriaArt146 true false = true ∧
    cumpleProhibicionCongelamientoDepositosArt148 false = true ∧
    elegibilidadGarantiaCrediticiaArt149 true = true ∧
    sujecionRegulacionJPRFArt150 true = true ∧
    regulacionDiferenciadaSFNArt151 true = true ∧
    derechosInformacionYEleccionUsuarioArt152 true true true = true ∧
    irrenunciabilidadDerechosUsuarioArt152_1 false = true ∧
    reglaInDubioProUsuarioArt152_2 true true = true ∧
    aceptacionPreviaCargosArt154 true = true ∧
    confidencialidadDatosUsuarioArt155 true false = true ∧
    proteccionYPublicacionContratosArt155_1 false true = true ∧
    vigilanciaDerechosUsuariosOrganismosControlArt156 true = true ∧
    reclamosYReporteSemestralArt157 ⟨0⟩ true = false ∧
    reclamosYReporteSemestralArt157 ⟨1⟩ true = true ∧
    reclamosYReporteSemestralArt157 ⟨6⟩ true = true ∧
    reclamosYReporteSemestralArt157 ⟨7⟩ true = false ∧
    defensorDelClienteIndependienteArt158 false true = true ∧
    plazosAtencionReclamosYDevolucionArt158_1 false ⟨15⟩ ⟨60⟩ ⟨3⟩ ⟨10⟩ = true ∧
    plazosAtencionReclamosYDevolucionArt158_1 false ⟨16⟩ ⟨60⟩ ⟨3⟩ ⟨10⟩ = false ∧
    plazosAtencionReclamosYDevolucionArt158_1 true ⟨40⟩ ⟨60⟩ ⟨3⟩ ⟨10⟩ = true ∧
    plazosAtencionReclamosYDevolucionArt158_1 true ⟨41⟩ ⟨60⟩ ⟨3⟩ ⟨10⟩ = false ∧
    plazosAtencionReclamosYDevolucionArt158_1 false ⟨15⟩ ⟨61⟩ ⟨3⟩ ⟨10⟩ = false ∧
    plazosAtencionReclamosYDevolucionArt158_1 false ⟨15⟩ ⟨60⟩ ⟨4⟩ ⟨10⟩ = false ∧
    plazosAtencionReclamosYDevolucionArt158_1 false ⟨15⟩ ⟨60⟩ ⟨3⟩ ⟨11⟩ = false ∧
    cargaPruebaAceptacionPreviaArt158_2 true = true ∧
    verificacionYRestitucionDeOficioArt158_3 false ⟨30⟩ ⟨0⟩ = false ∧
    verificacionYRestitucionDeOficioArt158_3 false ⟨30⟩ ⟨1⟩ = true ∧
    verificacionYRestitucionDeOficioArt158_3 false ⟨30⟩ ⟨12⟩ = true ∧
    verificacionYRestitucionDeOficioArt158_3 false ⟨30⟩ ⟨13⟩ = false ∧
    verificacionYRestitucionDeOficioArt158_3 false ⟨31⟩ ⟨12⟩ = false ∧
    notificacionClaraCargosYCanalSuspensionArt158_4 true true = true ∧
    causalesSuspensionCobroSuperintendenciaArt158_5 true false false false false = true ∧
    cumpleProhibicionNoFinancierosEnATMArt158_6 false = true := by
  decide

example :
    catastroPublicoYUmbralAccionistasArt159 ⟨200⟩ false true = true ∧
    catastroPublicoYUmbralAccionistasArt159 ⟨201⟩ false true = false ∧
    sectorSistemaFinancieroNacionalArt160 .sectorPrivado = true ∧
    entidadSectorFinancieroPublicoArt161 true = true ∧
    clasificarBancoMultipleOEspecializadoArt162_1 1 true = .bancoEspecializado ∧
    clasificarBancoMultipleOEspecializadoArt162_1 2 false = .bancoMultiple ∧
    esEntidadServiciosFinancierosArt162_2 true = true ∧
    esEntidadServiciosAuxiliaresArt162_3 true = true ∧
    esEntidadServiciosTecnologicosArt162_4 true = true ∧
    reglasSEDPESArt162_5 true true true = true ∧
    esEntidadSectorPopularYSolidarioArt163 true = true ∧
    clasificarSubsidiariaOAfiliadaArt164 ⟨1999⟩ false = .participacionMinorSinInfluencia ∧
    clasificarSubsidiariaOAfiliadaArt164 ⟨2000⟩ false = .afiliada ∧
    clasificarSubsidiariaOAfiliadaArt164 ⟨4999⟩ false = .afiliada ∧
    clasificarSubsidiariaOAfiliadaArt164 ⟨5000⟩ false = .participacionMinorSinInfluencia ∧
    clasificarSubsidiariaOAfiliadaArt164 ⟨5001⟩ false = .subsidiaria ∧
    capitalSuscritoYPagadoMinimoArt165 .sectorPrivado 10000 4999 = false ∧
    capitalSuscritoYPagadoMinimoArt165 .sectorPrivado 10000 5000 = true ∧
    aumentoCapitalYVigenciaLegalidadArt166 true true true = true ∧
    anuncioPublicoCapitalArt167 true = true ∧
    fondoReservaLegalArt168 10000 4999 10000 999 = false ∧
    fondoReservaLegalArt168 10000 4999 10000 1000 = true ∧
    fondoReservaLegalArt168 10000 5000 10000 0 = true ∧
    esPropiedadPatrimonialConInfluenciaArt169 ⟨2499⟩ = false ∧
    esPropiedadPatrimonialConInfluenciaArt169 ⟨2500⟩ = true ∧
    esPropiedadPatrimonialConInfluenciaArt169 ⟨2501⟩ = true ∧
    esFusionFinancieraArt170 1 true = false ∧
    esFusionFinancieraArt170 2 true = true ∧
    clasificarYValidarFusionArt171 true true = (.extraordinaria, true) ∧
    exencionTributariaFusionArt172 false true = true ∧
    traspasoPasivosYGarantiasFusionArt173 true = true ∧
    asuncionPasivosAbsorcionArt174 true = true ∧
    esConversionFinancieraArt175 true true = true ∧
    aprobacionFusionYControlPoderMercadoArt176 true .ordinaria true true = true ∧
    convenioAsociacionFinancieraArt177 1 true true = false ∧
    convenioAsociacionFinancieraArt177 2 true true = true := by
  decide

example :
    responsabilidadSolidariaMatrizExtranjeraArt178 true = true ∧
    domiciliacionYAcreedoresSucursalExtranjeraArt179 true false = true ∧
    denominacionEntidadExtranjeraArt180 false true = true ∧
    requisitosSucursalOficinaExtranjeraArt181 false true true true = true ∧
    oficinasEnExtranjeroArt182 true true = true ∧
    participacionCapitalEntidadExtranjeraArt183 true false false ⟨1999⟩ = (true, .participacionMinorSinInfluencia) ∧
    participacionCapitalEntidadExtranjeraArt183 true false false ⟨2000⟩ = (true, .afiliada) ∧
    participacionCapitalEntidadExtranjeraArt183 true false false ⟨5000⟩ = (true, .afiliada) ∧
    participacionCapitalEntidadExtranjeraArt183 true false false ⟨5001⟩ = (true, .subsidiaria) ∧
    condicionesInversionExtranjeraArt184 true true true true = true ∧
    resolucionYNotificacionCambioParticipacionArt185 true true = true ∧
    presentacionAnualSubsidiariasExtranjeroArt186 ⟨89⟩ true = true ∧
    presentacionAnualSubsidiariasExtranjeroArt186 ⟨90⟩ true = true ∧
    presentacionAnualSubsidiariasExtranjeroArt186 ⟨91⟩ true = false ∧
    causalesRevocatoriaInversionExtranjeraArt187 true false false true = true ∧
    cumplimientoPermanenteRequerimientosArt188 true = true ∧
    patrimonioTecnicoYGarantiaDeficienciaArt190_1 10000 10000 true ⟨3⟩ 10000 14000 ⟨6⟩ = true ∧
    patrimonioTecnicoYGarantiaDeficienciaArt190_1 10000 10001 true ⟨3⟩ 10000 14000 ⟨6⟩ = false ∧
    patrimonioTecnicoYGarantiaDeficienciaArt190_1 10000 10000 true ⟨4⟩ 10000 14000 ⟨6⟩ = false ∧
    patrimonioTecnicoYGarantiaDeficienciaArt190_1 10000 10000 true ⟨3⟩ 10000 13999 ⟨6⟩ = false ∧
    patrimonioTecnicoYGarantiaDeficienciaArt190_1 10000 10000 true ⟨3⟩ 10000 14000 ⟨5⟩ = false ∧
    solvenciaEntidadExtranjeraParticipadaArt193 ⟨2000⟩ ⟨899⟩ ⟨0⟩ ⟨0⟩ = true ∧
    solvenciaEntidadExtranjeraParticipadaArt193 ⟨2001⟩ ⟨899⟩ ⟨0⟩ ⟨0⟩ = false ∧
    solvenciaEntidadExtranjeraParticipadaArt193 ⟨2001⟩ ⟨900⟩ ⟨0⟩ ⟨0⟩ = true ∧
    operacionAutorizadaPorSectorArt194 .sectorPopularYSolidario .tarjetaCredito true true = true ∧
    plazoYProvisionesDacionPagoArt195 ⟨12⟩ 12000 0 = (true, true) ∧
    plazoYProvisionesDacionPagoArt195 ⟨13⟩ 12000 999 = (true, false) ∧
    plazoYProvisionesDacionPagoArt195 ⟨13⟩ 12000 1000 = (true, true) ∧
    plazoYProvisionesDacionPagoArt195 ⟨24⟩ 12000 12000 = (true, true) ∧
    plazoYProvisionesDacionPagoArt195 ⟨25⟩ 12000 12000 = (false, true) ∧
    bienesNecesariosYLimitesSegurosValoresArt196 true false = true ∧
    operacionesOtrosMediosPagoArt197 true = true ∧
    controlCreditoComercialNoFinancieroArt198 true true = true ∧
    suspensionOperacionesPorOrganismoControlArt199 true = true ∧
    oficinasYPermisoFuncionamientoArt200 true true = true ∧
    suspensionAtencionPublicoPlazoArt201 ⟨4⟩ true = false ∧
    suspensionAtencionPublicoPlazoArt201 ⟨5⟩ true = true ∧
    suspensionAtencionPublicoPlazoArt201 ⟨6⟩ true = true ∧
    continuidadServiciosEnHuelgaArt202 true true = true ∧
    composicionActivosEInversionesArt203 true = true ∧
    calificacionYProvisionActivosContingentesArt204 true true = true ∧
    coberturaPerdidasEsperadasEInesperadasArt205 .perdidaEsperada true false = true := by
  decide

end LeyesEc.Fase7B.NivelA.COMF.Bloque02
