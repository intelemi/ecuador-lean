import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COMF.Bloque06

Formalización granular integral de las 96 unidades del Bloque06 del
**Código Orgánico Monetario y Financiero (COMF)**
(`codigo-organico-monetario-y-financiero`, Disposiciones Transitorias Vigésima Primera a
Quincuagésima Séptima y Libro II — Ley de Mercado de Valores Arts. 1–59.4):
- Disposiciones Transitorias 21–57: transición BIESS (30 / 180 días), liquidación BEV (90 días / 2 años),
  desinversión en paraísos fiscales y convenios (1 año), mutualistas y seguros (18+18 meses),
  coactiva (≥ 6 %), reliquidación AGD-CFN (≥ 15 años, ≤ 5 %), registro crediticio SB (270 / 30 / 180 días,
  3 años, 90 días CNJ), NIIF BCE (2021), regla de respaldo (2040) y régimen COVID-19 (3 años)
- Libro II (Ley de Mercado de Valores), Arts. 1–59.4: principios rectores, valores y segmentos,
  oferta pública y suspensión (15 días, 1 %, 30 días), OPA (12 meses, 30 días, excepciones),
  Catastro Público (15 días), mercado primario/secundario y renta variable (10 % en 24 h / 5 días hábiles),
  bolsas de valores (10 % / 30 % integradas, directorio 2 años / 1 reelección / ≤ 30 %, 5 / 10 / 180 días),
  REB, SIUB, casas de valores (5 días aviso, 48 h entrega) y banca de inversión.

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COMF.Bloque06

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-monetario-y-financiero"
def codigoPadre : String := "COMF"
def bloqueId : String := "Bloque06"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-segunda"
  , "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta"
  , "disposicion-transitoria-vigesima-quinta", "disposicion-transitoria-vigesima-sexta"
  , "disposicion-transitoria-vigesima-septima", "disposicion-transitoria-vigesima-octava"
  , "disposicion-transitoria-vigesima-novena", "disposicion-transitoria-trigesima"
  , "disposicion-transitoria-trigesima-primera", "disposicion-transitoria-trigesima-segunda"
  , "disposicion-transitoria-trigesima-tercera", "disposicion-transitoria-trigesima-cuarta"
  , "disposicion-transitoria-trigesima-quinta", "disposicion-transitoria-trigesima-sexta"
  , "disposicion-transitoria-trigesima-octava", "disposicion-transitoria-trigesima-novena"
  , "disposicion-transitoria-cuadragesima-quinta", "disposicion-transitoria-cuadragesima-sexta"
  , "disposicion-transitoria-cuadragesima-septima", "disposicion-transitoria-cuadragesima-octava"
  , "disposicion-transitoria-cuadragesima-novena", "disposicion-transitoria-quincuagesima"
  , "disposicion-transitoria-quincuagesima-primera", "disposicion-transitoria-quincuagesima-segunda"
  , "disposicion-transitoria-quincuagesima-tercera", "disposicion-transitoria-quincuagesima-cuarta"
  , "disposicion-transitoria-quincuagesima-quinta", "disposicion-transitoria-quincuagesima-sexta"
  , "disposicion-transitoria-quincuagesima-septima"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-1", "art-1-innum-1"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-2"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-3"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-4"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-9"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-10"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-11"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-12"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-13"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-14"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-15"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-16"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-17"
  , "art-17-innum-1", "art-17-innum-2", "art-17-innum-3", "art-17-innum-4", "art-17-innum-5"
  , "art-17-innum-6", "art-17-innum-7", "art-17-innum-8", "art-17-innum-9", "art-17-innum-10"
  , "art-17-innum-11", "libro-ii-ley-de-mercado-de-valores-codif--art-18"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-19"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-20"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-21"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-22"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-23"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-24"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-25"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-28"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-29"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-30"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-31"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-32"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-35"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-37"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-38"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-39"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-41"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-42"
  , "art-43-innum-1", "libro-ii-ley-de-mercado-de-valores-codif--art-44"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-45"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-46"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-47"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-48"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-49"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-50"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-51"
  , "art-51-innum-1", "art-51-innum-2", "art-51-innum-3"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-56"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-57"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-58"
  , "art-58-innum-1", "libro-ii-ley-de-mercado-de-valores-codif--art-59"
  , "art-59-innum-1", "art-59-innum-2", "art-59-innum-3", "art-59-innum-4"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive FormaCirculacionValorArt2LMV where
  | cartularNominativo
  | cartularALaOrden
  | cartularAlPortador
  | anotacionEnCuenta
  deriving DecidableEq, Repr, BEq

inductive SegmentoMercadoValoresArt3LMV where
  | bursatil
  | extrabursatil
  | privado
  deriving DecidableEq, Repr, BEq

inductive CausalCancelacionCatastroArt23LMV where
  | voluntaria
  | oficioIncumplimientoRequisitos
  | oficioImposibilidadSuperviniente
  | oficioInfoIncompletaOConfusa
  | oficioPerdidaRequisitosValor
  | oficioExtincionDerechos
  | oficioIncumplimientoReiterado
  deriving DecidableEq, Repr, BEq

inductive ExcepcionOPAObligatoriaArt17_10LMV where
  | ninguna
  | derechoPreferencia
  | ofertaPublicaPrimaria
  | prendaIFI
  | capitalizacionCuentasPatrimoniales
  | fusion
  | causaDeMuerte
  | enajenacionForzada
  | valoresEnREB
  | otraRegulacionJRF
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes legales numéricas del Bloque06
-- ============================================================================

def plazoCeseDirectorioBIESSDiasDT21 : Dias := ⟨30⟩
def plazoImplementacionReformaBIESSDiasDT21 : Dias := ⟨180⟩

def maxDiasInicioLiquidacionBEVDT22 : Dias := ⟨90⟩
def maxAniosLiquidacionBEVDT22 : Anios := ⟨2⟩

def fechaCorteCarteraIECEDT24 : FechaCalendario := ⟨2013, 12, 19⟩

def plazoEnajenacionConveniosAniosDT25 : Anios := ⟨1⟩
def plazoDesinversionParaisosAniosDT26 : Anios := ⟨1⟩
def plazoTransferenciaFiduciariaHipotecasAniosDT27 : Anios := ⟨1⟩
def plazoConversionTransportadorasAniosDT28 : Anios := ⟨1⟩

def plazoBaseMutualistasMesesDT29 : Meses := ⟨18⟩
def plazoAmpliacionMutualistasMesesDT29 : Meses := ⟨18⟩
def plazoBaseSegurosMesesDT30 : Meses := ⟨18⟩
def plazoAmpliacionSegurosMesesDT30 : Meses := ⟨18⟩
def plazoAsuncionSegurosSCVSAniosDT31 : Anios := ⟨1⟩
def plazoConversionCuentasColectorasMesesDT32 : Meses := ⟨2⟩
def maxAniosVencimientoInversionSPNF_DT33 : Anios := ⟨1⟩
def plazoTerminacionFideicomisosSPNFDiasDT33 : Dias := ⟨180⟩

def bpsUmbralAccionistaCoactivaDT36 : PuntosBase := ⟨600⟩
def minAniosReliquidacionDT39 : Anios := ⟨15⟩
def bpsMaxTasaReliquidacionDT39 : PuntosBase := ⟨500⟩

def plazoCumplimientoFideicomisoAniosDT45 : Anios := ⟨2⟩
def maxDiasNuevoRegistroSBDT46 : Dias := ⟨270⟩
def plazoCeseRegistroAnteriorDiasDT46 : Dias := ⟨30⟩
def plazoTransferenciaDINARDAPDiasDT47 : Dias := ⟨30⟩
def plazoEntregaInfoCompaniasDiasDT48 : Dias := ⟨180⟩
def aniosInfoCrediticiaCompaniasDT48 : Anios := ⟨3⟩
def plazoRemisionPensionesCNJDiasDT49 : Dias := ⟨90⟩

def fechaLimiteNIIF_DT51 : FechaCalendario := ⟨2021, 12, 31⟩
def anioVigenciaReglaRespaldoDT53 : Nat := 2040
def fechaInicioCOVID_DT56 : FechaCalendario := ⟨2020, 3, 16⟩
def fechaFinCOVID_DT56 : FechaCalendario := ⟨2023, 3, 16⟩
def plazoNormativaGruposAniosDT57 : Anios := ⟨1⟩

def maxDiasSuspensionEmergenciaLMV_Art10 : Dias := ⟨7⟩
def plazoPronunciamientoControladorDiasArt11LMV : Dias := ⟨15⟩
def bpsMaxDesinversionEstadoExentaArt16LMV : PuntosBase := ⟨100⟩
def maxDiasSuspensionOfertaArt17LMV : Dias := ⟨30⟩

def mesesRestriccionPrecioPostOPAArt17_3 : Meses := ⟨12⟩
def diasVentanaPrecioPrevioOPAArt17_4 : Dias := ⟨30⟩

def terminoRevisionInscripcionDiasArt20LMV : Dias := ⟨15⟩
def bpsUmbralCapitalNotificacionArt32LMV : PuntosBase := ⟨1000⟩
def maxHorasNotificacionTransferenciaArt32LMV : Horas := ⟨24⟩
def bpsUmbralAvisoPrevioAccionesArt35LMV : PuntosBase := ⟨1000⟩
def diasAnticipacionAvisoAccionesArt35LMV : Dias := ⟨5⟩

def bpsMaxAccionesBolsaGeneralArt46LMV : PuntosBase := ⟨1000⟩
def bpsMaxAccionesBolsaIntegracionArt46LMV : PuntosBase := ⟨3000⟩
def minAniosExpBolsaExtranjeraArt46LMV : Anios := ⟨3⟩
def minFactorVolumenBolsaExtranjeraArt46LMV : Nat := 10
def maxPeriodoDirectorioBolsaAniosArt47LMV : Anios := ⟨2⟩
def maxReeleccionesConsecutivasBolsaArt47LMV : Nat := 1
def bpsMaxIntermediariosEnDirectorioBolsaArt47LMV : PuntosBase := ⟨3000⟩

def terminoDescargosSuspensionBolsaDiasArt50LMV : Dias := ⟨5⟩
def maxTerminoSuspensionBolsaDiasArt50LMV : Dias := ⟨10⟩
def maxDiasCorreccionCapitalBolsaArt51LMV : Dias := ⟨180⟩
def terminoAvisoIncumplimientoCasaDiasArt56LMV : Dias := ⟨5⟩
def maxHorasEntregaLiquidacionCasaArt58_1LMV : Horas := ⟨48⟩

-- ============================================================================
-- 3. Funciones ejecutables puras y totales por artículo
-- ============================================================================

/-- D.T. 21 COMF: plazos de cese de otros miembros/gerente BIESS (30 días) e instrumentación
    de reformas por SB, SCVS y BIESS (180 días). -/
def transicionBIESSPlazosDT21 (diasCese diasImplementacion : Dias) : Bool :=
  diasCese.valor ≤ plazoCeseDirectorioBIESSDiasDT21.valor &&
  diasImplementacion.valor ≤ plazoImplementacionReformaBIESSDiasDT21.valor

/-- D.T. 22 COMF: plazos máximos de inicio (90 días) y duración total (2 años) de liquidación del BEV. -/
def liquidacionBEVEnPlazoDT22 (diasInicio : Dias) (aniosProceso : Anios) : Bool :=
  diasInicio.valor ≤ maxDiasInicioLiquidacionBEVDT22.valor &&
  aniosProceso.valor ≤ maxAniosLiquidacionBEVDT22.valor

/-- D.T. 23 COMF: sustitución del deudor original del BNF por receptor efectivo o servidor autorizador
    cuando fondos se entregaron a tercero y no cumplieron objetivo del crédito. -/
def procedeSustitucionDeudorBNF_DT23
    (entregadoATerceroDistinto incumplioObjetivoCredito : Bool) : Bool :=
  entregadoATerceroDistinto && incumplioObjetivoCredito

/-- D.T. 24 COMF: elegibilidad de cartera vencida del IECE otorgada hasta el 19 de diciembre de 2013
    (o generada en quintiles convenidos) para paso a sucesora con coactiva. -/
def carteraVencidaIECEAsumidaDT24
    (fechaCredito : FechaCalendario) (porQuintilesConvenidos : Bool) : Bool :=
  fechaLe fechaCredito fechaCorteCarteraIECEDT24 || porQuintilesConvenidos

/-- D.T. 25 COMF: plazo de 1 año para enajenar acciones derivadas de convenios de asociación previos. -/
def enajenacionConveniosEnPlazoDT25 (aniosDesdeVigencia : Anios) : Bool :=
  aniosDesdeVigencia.valor ≤ plazoEnajenacionConveniosAniosDT25.valor

/-- D.T. 26 COMF: plazo de 1 año para desinvertir participaciones en entidades extranjeras
    domiciliadas en paraísos fiscales. -/
def desinversionParaisosEnPlazoDT26 (aniosDesdeVigenciaOCalificacionSRI : Anios) : Bool :=
  aniosDesdeVigenciaOCalificacionSRI.valor ≤ plazoDesinversionParaisosAniosDT26.valor

/-- D.T. 27 COMF: plazo de 1 año para transferir calidad fiduciaria de corporación hipotecaria
    (con liquidación si no opera la transferencia). -/
def transferenciaFiduciariaHipotecasDT27
    (aniosDesdeVigencia : Anios) (transferidaAFiduciaria : Bool) : String :=
  if transferidaAFiduciaria && aniosDesdeVigencia.valor ≤ plazoTransferenciaFiduciariaHipotecasAniosDT27.valor then
    "vigente"
  else if aniosDesdeVigencia.valor > plazoTransferenciaFiduciariaHipotecasAniosDT27.valor && !transferidaAFiduciaria then
    "debe_liquidarse"
  else
    "en_transicion"

/-- D.T. 28 COMF: plazo de 1 año para conversión de transportadoras de valores de Cía. Ltda. a S.A. -/
def conversionTransportadoraEnPlazoDT28 (aniosDesdeVigencia : Anios) (convertidaASA : Bool) : Bool :=
  convertidaASA && aniosDesdeVigencia.valor ≤ plazoConversionTransportadorasAniosDT28.valor

/-- D.T. 29 COMF: plazo de 18 meses (ampliable 18 meses) para decisión de mutualistas y destino de
    la reserva legal irrepartible en caso de conversión al sector privado. -/
def conversionMutualistaDT29
    (mesesTranscurridos : Meses) (ampliadoUnicaVez convierteAPrivada : Bool) : Bool × String :=
  let limite :=
    if ampliadoUnicaVez then
      plazoBaseMutualistasMesesDT29.valor + plazoAmpliacionMutualistasMesesDT29.valor
    else
      plazoBaseMutualistasMesesDT29.valor
  let enPlazo := mesesTranscurridos.valor ≤ limite
  let destinoReserva := if convierteAPrivada then "aporte_seguro_depositos" else "patrimonio_entidad"
  (enPlazo, destinoReserva)

/-- D.T. 30 COMF: plazo de 18 meses (ampliable una sola vez hasta 18 meses) para adecuación de
    compañías de seguros y entidades conexas. -/
def adecuacionSegurosEnPlazoDT30 (mesesTranscurridos : Meses) (ampliadoUnicaVez : Bool) : Bool :=
  let limite :=
    if ampliadoUnicaVez then
      plazoBaseSegurosMesesDT30.valor + plazoAmpliacionSegurosMesesDT30.valor
    else
      plazoBaseSegurosMesesDT30.valor
  mesesTranscurridos.valor ≤ limite

/-- D.T. 31 COMF: plazo de 1 año para asunción de competencias de seguros por la SCVS. -/
def asuncionSegurosSCVSEnPlazoDT31 (aniosDesdePublicacionRO : Anios) : Bool :=
  aniosDesdePublicacionRO.valor ≤ plazoAsuncionSegurosSCVSAniosDT31.valor

/-- D.T. 32 COMF: plazo de 2 meses para convertir cuentas con capacidad de giro del SPNF en
    cuentas exclusivamente colectoras. -/
def conversionCuentasColectorasEnPlazoDT32 (mesesDesdeVigencia : Meses) : Bool :=
  mesesDesdeVigencia.valor ≤ plazoConversionCuentasColectorasMesesDT32.valor

/-- D.T. 33 COMF: no renovación de inversiones del SPNF, enajenación si vencimiento > 1 año y
    terminación/transferencia de fideicomisos en 180 días. -/
def inversionesYFideicomisosSPNF_DT33
    (aniosVencimientoInversion : Anios) (diasTerminacionFideicomisos : Dias) : Bool × Bool :=
  let debeEnajenar := aniosVencimientoInversion.valor > maxAniosVencimientoInversionSPNF_DT33.valor
  let fideicomisoEnPlazo := diasTerminacionFideicomisos.valor ≤ plazoTerminacionFideicomisosSPNFDiasDT33.valor
  (debeEnajenar, fideicomisoEnPlazo)

/-- D.T. 34 COMF: transferencia a Cuenta Única de recursos de FONASA y FONAFOR previa liquidación. -/
def transferenciaFONASAyFONAFOR_DT34 (liquidacionRealizada : Bool) : Bool :=
  liquidacionRealizada

/-- D.T. 35 COMF: transferencia a Cuenta Única de recursos de la CEDEM previa liquidación. -/
def transferenciaCEDEM_DT35 (liquidacionRealizada : Bool) : Bool :=
  liquidacionRealizada

/-- D.T. 36 COMF: coactiva contra accionistas con ≥ 6 % del capital al someterse a saneamiento/liquidación
    culminada hasta diciembre de 2010. -/
def sujetoACoactivaCrisisDT36
    (participacionAccionariaBps : PuntosBase) (esPrincipalAdminORepLegal : Bool) : Bool :=
  participacionAccionariaBps.valor ≥ bpsUmbralAccionistaCoactivaDT36.valor || esPrincipalAdminORepLegal

/-- D.T. 39 COMF: valoración mínima de 3 criterios y condiciones de crédito reliquidado AGD-CFN
    (plazo ≥ 15 años y tasa ≤ 5 %). -/
def reliquidacionAGDCFNCumpleDT39
    (valLibrosVenta menorVentaSemejante valLibrosActual : DolaresUSD)
    (plazoReliquidado : Anios) (tasaBps : PuntosBase) : DolaresUSD × Bool :=
  let precioMin := min valLibrosVenta.valor (min menorVentaSemejante.valor valLibrosActual.valor)
  let condicionesValidas :=
    plazoReliquidado.valor ≥ minAniosReliquidacionDT39.valor &&
    tasaBps.valor ≤ bpsMaxTasaReliquidacionDT39.valor
  (⟨precioMin⟩, condicionesValidas)

/-- D.T. 45 COMF: plazo de 2 años para cumplir requerimiento mínimo de capital mediante fideicomiso
    de acciones bancarias. -/
def fideicomisoCapitalMinimoEnPlazoDT45 (aniosDesdeEmision : Anios) (cumplioCapital : Bool) : Bool :=
  cumplioCapital && aniosDesdeEmision.valor ≤ plazoCumplimientoFideicomisoAniosDT45.valor

/-- D.T. 46 COMF: plazo máximo de 270 días para poner en marcha el nuevo sistema de registro crediticio
    en SB y 30 días posteriores para cierre del anterior. -/
def transicionRegistroCrediticioSBEnPlazoDT46
    (diasPuestaFuncionamientoSB diasCierreAnteriorTrasNotif : Dias) : Bool :=
  diasPuestaFuncionamientoSB.valor ≤ maxDiasNuevoRegistroSBDT46.valor &&
  diasCierreAnteriorTrasNotif.valor ≤ plazoCeseRegistroAnteriorDiasDT46.valor

/-- D.T. 47 COMF: plazo de 30 días para transferir el Registro de Datos Crediticios de DINARDAP a SB. -/
def transferenciaDINARDAPaSBEnPlazoDT47 (diasDesdeVigencia : Dias) : Bool :=
  diasDesdeVigencia.valor ≤ plazoTransferenciaDINARDAPDiasDT47.valor

/-- D.T. 48 COMF: plazo de 180 días para que compañías entreguen a SB operaciones crediticias
    activas de los últimos 3 años. -/
def entregaInfoCrediticiaCompaniasDT48
    (diasDesdeVigencia : Dias) (aniosHistoricoCubierto : Anios) : Bool :=
  diasDesdeVigencia.valor ≤ plazoEntregaInfoCompaniasDiasDT48.valor &&
  aniosHistoricoCubierto.valor ≥ aniosInfoCrediticiaCompaniasDT48.valor

/-- D.T. 49 COMF: plazo de 90 días para que el CNJ remita a SB información consolidada nacional
    de pensiones alimenticias pendientes. -/
def remisionPensionesCNJEnPlazoDT49 (diasDesdeVigencia : Dias) : Bool :=
  diasDesdeVigencia.valor ≤ plazoRemisionPensionesCNJDiasDT49.valor

/-- D.T. 51 COMF: adaptación NIIF en el BCE hasta el 31 de diciembre de 2021 y exclusión de
    recapitalización Art. 29 para la reserva temporal especial de valoración. -/
def adaptacionNIIFBCE_DT51 (fechaCierre : FechaCalendario) : Bool × Bool :=
  (fechaLe fechaCierre fechaLimiteNIIF_DT51, false)

/-- D.T. 52 COMF: mantenimiento sin cambios hasta vencimiento de tenencias existentes de bonos del
    Estado y certificados públicos en poder del BCE. -/
def tenenciaPublicaBCEMantenidaHastaVencimientoDT52 (existenteAlVigor : Bool) : Bool :=
  existenteAlVigor

/-- D.T. 53 COMF: aplicación de porcentajes de cobertura del Art. 33 a partir del año 2040. -/
def rigeReglaRespaldoArt33_DT53 (anio : Nat) : Bool :=
  anio ≥ anioVigenciaReglaRespaldoDT53

/-- D.T. 55 COMF: entidades del SFPS que no adecuen sus estatutos quedan prohibidas de operar
    y entran en liquidación. -/
def entidadSFPSEnReglaEstatutosDT55 (adecuoEstatutos : Bool) : String :=
  if adecuoEstatutos then "habilitada_operar" else "prohibida_y_en_liquidacion"

/-- D.T. 56 COMF: vigencia por 3 años (16 de marzo de 2020 al 16 de marzo de 2023) de facultad
    especial de SB y SEPS sobre plazos de bienes en dación en pago por pandemia COVID-19. -/
def facultadEspecialCOVIDBienesVigenteDT56 (fechaActual : FechaCalendario) : Bool :=
  fechaEnVentana fechaActual fechaInicioCOVID_DT56 fechaFinCOVID_DT56

/-- D.T. 57 COMF: plazo de hasta 1 año para emisión de normativa prudencial y contable de
    grupos financieros y grupos populares y solidarios. -/
def normativaGruposEmitidaEnPlazoDT57 (aniosDesdeVigencia : Anios) : Bool :=
  aniosDesdeVigencia.valor ≤ plazoNormativaGruposAniosDT57.valor

/-- Art. 1.1 LMV (Libro II): regla obligatoria de interpretación en el sentido más favorable al inversionista. -/
def interpretacionFavorableInversionistaArt1_1LMV (favoreceMasAlInversionista : Bool) : Bool :=
  favoreceMasAlInversionista

/-- Art. 2 LMV (Libro II): mecanismo de perfeccionamiento de transferencia según soporte del valor y
    nulidad de limitaciones a la libre negociación no establecidas por ley. -/
def mecanismoTransferenciaYNulidadLimitacionArt2LMV
    (forma : FormaCirculacionValorArt2LMV) (limitacionLegalExpresa : Bool) : String × Bool :=
  let modo := match forma with
    | .cartularNominativo => "cesion_cambiaria_inscrita"
    | .cartularALaOrden => "endoso"
    | .cartularAlPortador => "simple_entrega"
    | .anotacionEnCuenta => "registro_contable_deposito"
  (modo, limitacionLegalExpresa)

/-- Art. 3 LMV (Libro II): validación de operación según segmento bursátil, extrabursátil o privado. -/
def operacionValidaEnSegmentoArt3LMV
    (segmento : SegmentoMercadoValoresArt3LMV)
    (inscritoCatastroYBolsa conIntermediarioAutorizado emisorIFIValorGenerico : Bool) : Bool :=
  match segmento with
  | .bursatil => inscritoCatastroYBolsa && conIntermediarioAutorizado
  | .extrabursatil => inscritoCatastroYBolsa && !conIntermediarioAutorizado && emisorIFIValorGenerico
  | .privado => !conIntermediarioAutorizado

/-- Art. 4 LMV (Libro II): exclusividad de las casas de valores como intermediarios de valores. -/
def intermediarioValoresAutorizadoArt4LMV (esCasaDeValores : Bool) : Bool :=
  esCasaDeValores

/-- Art. 10 num. 21 y 25 LMV (Libro II): suspensión temporal de mercado por emergencia hasta 7 días
    y límites de entrega de información a autoridades extranjeras. -/
def suspensionEmergenciaYCooperacionArt10LMV
    (diasSuspension : Dias) (consultaUrgentePrevia infoReservaSeguridadNacional : Bool) : Bool × Bool :=
  let suspValida := consultaUrgentePrevia && diasSuspension.valor ≤ maxDiasSuspensionEmergenciaLMV_Art10.valor
  let entregaPermitida := !infoReservaSeguridadNacional
  (suspValida, entregaPermitida)

/-- Art. 11 LMV (Libro II): exigencia de desmaterialización (salvo genéricos financieros inscritos o
    públicos autorizados por JPRF) y pronunciamiento previo en 15 días hábiles para emisores financieros. -/
def ofertaPublicaDesmaterializacionYPlazoArt11LMV
    (desmaterializado esValorGenericoIFI esPublicoAutorizadoJPRF : Bool)
    (emisorEsIFI diasPronunciamientoControlador : Dias) (criterioPositivoControlador : Bool) : Bool :=
  let soporteValido := desmaterializado || esValorGenericoIFI || esPublicoAutorizadoJPRF
  let controlIFI :=
    if emisorEsIFI.valor == 0 then true
    else
      criterioPositivoControlador &&
      diasPronunciamientoControlador.valor ≤ plazoPronunciamientoControladorDiasArt11LMV.valor
  soporteValido && controlIFI

/-- Art. 12 LMV (Libro II): requisitos previos para oferta pública de valores (calificación de riesgo
    salvo valores BCE/MEF o acciones sin disposición JRMV, inscripción, prospecto aprobado, estandarización). -/
def cumpleRequisitosOfertaPublicaArt12LMV
    (tieneCalificacionRiesgo esValorBCEMEF esAccionSinExigenciaJRMV : Bool)
    (inscritoRMV prospectoAprobado cumpleEstandarizacion : Bool) : Bool :=
  (tieneCalificacionRiesgo || esValorBCEMEF || esAccionSinExigenciaJRMV) &&
  inscritoRMV && prospectoAprobado && cumpleEstandarizacion

/-- Art. 14 LMV (Libro II): declaración jurada de representantes legales sobre fidelidad del prospecto. -/
def declaracionJuradaProspectoValidaArt14LMV (bajoJuramentoFidedignaYCompleta : Bool) : Bool :=
  bajoJuramentoFidedignaYCompleta

/-- Art. 15 LMV (Libro II): mención expresa obligatoria de descargo en todo prospecto de oferta pública. -/
def prospectoIncluyeDescargoLegalArt15LMV (incluyeMencionExpresa : Bool) : Bool :=
  incluyeMencionExpresa

/-- Art. 16 LMV (Libro II): exención en desinversión estatal ≤ 1 % del capital pagado y prohibición
    de ofertar en liquidación (salvo propias acciones bajo normas JRMV). -/
def ofertaDesinversionYLiquidacionArt16LMV
    (esDesinversionEstatal : Bool) (montoNegociado capitalPagado : DolaresUSD)
    (emisorEnLiquidacion sonPropiasAccionesJRMV : Bool) : Bool × Bool :=
  let elegibleExencion :=
    esDesinversionEstatal &&
    montoNegociado.valor ≤ aplicarPuntosBase capitalPagado.valor bpsMaxDesinversionEstadoExentaArt16LMV
  let puedeOfertar := !emisorEnLiquidacion || sonPropiasAccionesJRMV
  (elegibleExencion, puedeOfertar)

/-- Art. 17 LMV (Libro II): suspensión de oferta pública hasta 30 días y cancelación de inscripción
    del valor o del emisor ante fraude o falsedad. -/
def efectoSuspensionOfertaArt17LMV
    (diasSuspension : Dias) (subsistenCausalesTrasPlazo presumeFraudeOFalsedad : Bool) : String :=
  if presumeFraudeOFalsedad then "cancelar_inscripcion_emisor"
  else if diasSuspension.valor > maxDiasSuspensionOfertaArt17LMV.valor && subsistenCausalesTrasPlazo then
    "cancelar_inscripcion_valor"
  else
    "suspension_vigente"

/-- Art. 17.2 LMV (Libro II): obligatoriedad de someterse al procedimiento OPA ante toma de control
    o participación significativa con derecho a voto. -/
def requiereProcedimientoOPAArt17_2LMV
    (permiteTomaControl oParticipacionSignificativa : Bool) : Bool :=
  permiteTomaControl || oParticipacionSignificativa

/-- Art. 17.3 LMV (Libro II): prohibición de adquirir acciones a precio inferior al de toma de control
    dentro de los 12 meses siguientes. -/
def adquisicionPostOPAPermitidaArt17_3LMV
    (mesesDesdeTomaControl : Meses) (precioUnitarioCentavos precioOPACentavos : CentavosUSD) : Bool :=
  mesesDesdeTomaControl.valor ≥ mesesRestriccionPrecioPostOPAArt17_3.valor ||
  precioUnitarioCentavos.valor ≥ precioOPACentavos.valor

/-- Art. 17.4 LMV (Libro II): derecho a diferencia de precio por compras previas dentro de 30 días
    y prohibición de compras paralelas durante vigencia de OPA. -/
def reglaPrecioPrevioYComprasDuranteOPAArt17_4LMV
    (diasAnterioresAVigencia : Dias) (precioPrevio precioOferta : CentavosUSD)
    (compraFueraOPADuranteVigencia : Bool) : Bool × Bool :=
  let derechoDiferencia :=
    diasAnterioresAVigencia.valor ≤ diasVentanaPrecioPrevioOPAArt17_4.valor &&
    precioOferta.valor > precioPrevio.valor
  let comprasValidas := !compraFueraOPADuranteVigencia
  (derechoDiferencia, comprasValidas)

/-- Art. 17.5 LMV (Libro II): autorización de OPA condicionada a requisitos legales y pronunciamiento
    previo favorable del órgano de control del poder de mercado. -/
def autorizacionOPAProcedeArt17_5LMV
    (cumpleRequisitosLMV pronunciamientoFavorablePoderMercado : Bool) : Bool :=
  cumpleRequisitosLMV && pronunciamientoFavorablePoderMercado

/-- Art. 17.6 LMV (Libro II): admisibilidad de ofertas competidoras durante vigencia de OPA. -/
def ofertaCompetidoraOPAPermitidaArt17_6LMV (opaOriginalVigente : Bool) : Bool :=
  opaOriginalVigente

/-- Art. 17.7 LMV (Libro II): deber de pasividad de la sociedad objeto y sus ejecutivos durante OPA. -/
def actuacionSociedadObjetoOPAPermitidaArt17_7LMV
    (enVigenciaOPA adquiereAccionesOCreaFilialOFusion : Bool) : Bool :=
  !enVigenciaOPA || !adquiereAccionesOCreaFilialOFusion

/-- Art. 17.8 LMV (Libro II): irrevocabilidad de OPA (salvo caducidad objetiva) y modificación
    permitida solo para mejorar precio o aumentar máximo de acciones. -/
def modificacionOPAPermitidaArt17_8LMV
    (mejoraPrecio aumentaMaximoAcciones favoreceAceptantesPrevios : Bool) : Bool :=
  (mejoraPrecio && favoreceAceptantesPrevios) || (!mejoraPrecio && aumentaMaximoAcciones)

/-- Art. 17.9 LMV (Libro II): validez de garantía de OPA constituida en dinero o valores bajo custodia. -/
def garantiaOPAValidaArt17_9LMV (enDineroOValores custodiadaPorIFIOBCE_DCV : Bool) : Bool :=
  enDineroOValores && custodiadaPorIFIOBCE_DCV

/-- Art. 17.10 LMV (Libro II): determinación de si operación requiere OPA obligatoria o goza de excepción. -/
def procedeExcepcionOPAObligatoriaArt17_10LMV (excepcion : ExcepcionOPAObligatoriaArt17_10LMV) : Bool :=
  match excepcion with
  | .ninguna => false
  | _ => true

/-- Art. 17.11 LMV (Libro II): prohibiciones operativas en OPA (destinatarios mismo grupo, operar
    valores por oferente, participación de intermediarios infractores y actos fuera de giro). -/
def cumpleProhibicionesOperativasOPAArt17_11LMV
    (destinatarioMismoGrupo operaValoresObjetivo intermediarioConInfraccion actoFueraGiro : Bool) : Bool :=
  !destinatarioMismoGrupo && !operaValoresObjetivo && !intermediarioConInfraccion && !actoFueraGiro

/-- Art. 18 LMV (Libro II): obligatoriedad de inscripción en el Catastro Público del Mercado de Valores
    como requisito previo para participar en mercados bursátil y extrabursátil. -/
def habilitadoParticiparMercadoValoresArt18LMV (inscritoEnCatastroPublico : Bool) : Bool :=
  inscritoEnCatastroPublico

/-- Art. 19 LMV (Libro II): salvedad obligatoria en toda publicidad sobre alcance no certificatorio
    de la inscripción en el Catastro. -/
def publicidadCatastroCumpleSalvedadArt19LMV (mencionaSalvedadNoCertificacion : Bool) : Bool :=
  mencionaSalvedadNoCertificacion

/-- Art. 20 LMV (Libro II): requisitos de inscripción de emisor y valor, y término de 15 días
    para revisión previa por la SCVS. -/
def inscripcionEmisorEnTerminoArt20LMV
    (tieneCalificacionOExencion incluyeAlMenosUnValor diasRevision : Dias) : Bool :=
  diasRevision.valor ≤ terminoRevisionInscripcionDiasArt20LMV.valor &&
  tieneCalificacionOExencion.valor > 0 &&
  incluyeAlMenosUnValor.valor > 0

/-- Art. 21 LMV (Libro II): inscripción automática de valores emitidos por el Estado y sector público,
    exceptuando Títulos del Banco Central del Ecuador (TBC). -/
def inscripcionAutomaticaPublicaArt21LMV (esSectorPublico esTBC : Bool) : Bool :=
  esSectorPublico && !esTBC

/-- Art. 22 LMV (Libro II): procedencia de suspensión motivada en Catastro ante causales legales. -/
def procedeSuspensionCatastroArt22LMV
    (imposibilidadTemporal incumpleRequisito proteccionInversionistas incumplimientoLegal : Bool) : Bool :=
  imposibilidadTemporal || incumpleRequisito || proteccionInversionistas || incumplimientoLegal

/-- Art. 23 LMV (Libro II): cancelación en Catastro y procedencia de indemnización por daños y
    perjuicios en las causales de los literales (a) y (c). -/
def cancelacionCatastroDaDerechoIndemnizacionArt23LMV
    (causal : CausalCancelacionCatastroArt23LMV) : Bool :=
  match causal with
  | .oficioIncumplimientoRequisitos => true
  | .oficioInfoIncompletaOConfusa => true
  | _ => false

/-- Art. 24 LMV (Libro II): carácter público de información registrada salvo clasificación de
    reservada emitida por la Superintendencia de Bancos. -/
def infoRegistroEsPublicaArt24LMV (clasificadaReservadaPorSB : Bool) : Bool :=
  !clasificadaReservadaPorSB

/-- Art. 28 LMV (Libro II): mantenimiento de mecanismos públicos y difundidos de información por bolsas. -/
def mecanismoInfoBolsaValidoArt28LMV (publicoYAmpliamenteDifundido : Bool) : Bool :=
  publicoYAmpliamenteDifundido

/-- Art. 29 LMV (Libro II): exclusividad de las casas de valores para ofrecer valores directamente
    al público en mercados primario y secundario. -/
def oferenteDirectoAutorizadoArt29LMV (esCasaDeValores : Bool) : Bool :=
  esCasaDeValores

/-- Art. 30 LMV (Libro II): colocación de valores de renta fija en mercado bursátil mediante casa de
    valores u operador autorizado salvo excepción legal. -/
def colocacionRentaFijaValidaArt30LMV
    (enMercadoBursatilMedianteAutorizado tieneExcepcionLegal : Bool) : Bool :=
  enMercadoBursatilMedianteAutorizado || tieneExcepcionLegal

/-- Art. 31 LMV (Libro II): obligatoriedad de negociación a través de bolsa en operaciones con
    empresas vinculadas. -/
def negociacionVinculadaCumpleBolsaArt31LMV
    (involucraVinculada realizadaEnBolsa : Bool) : Bool :=
  !involucraVinculada || realizadaEnBolsa

/-- Art. 32 LMV (Libro II): negociación bursátil de renta variable, excepciones taxativas de traspaso
    y deber de notificar a bolsas dentro de 24 horas si se alcanza el 10 % o más del capital suscrito. -/
def transferenciaRentaVariableValidaArt32LMV
    (realizadaEnBolsa esTransferenciaExceptuada : Bool)
    (participacionFinalBps : PuntosBase) (horasNotificacionBolsa : Horas) : Bool :=
  if !realizadaEnBolsa && !esTransferenciaExceptuada then false
  else if participacionFinalBps.valor ≥ bpsUmbralCapitalNotificacionArt32LMV.valor then
    horasNotificacionBolsa.valor ≤ maxHorasNotificacionTransferenciaArt32LMV.valor
  else
    true

/-- Art. 35 LMV (Libro II): aviso previo con 5 días hábiles de anticipación para accionistas ≥ 10 %,
    representantes legales y administradores. -/
def avisoPrevioTransaccionAccionesValidoArt35LMV
    (participacionBps : PuntosBase) (esAdminORepLegal : Bool)
    (diasHabilesAnticipacion : Dias) : Bool :=
  let obligado :=
    participacionBps.valor ≥ bpsUmbralAvisoPrevioAccionesArt35LMV.valor || esAdminORepLegal
  !obligado || diasHabilesAnticipacion.valor ≥ diasAnticipacionAvisoAccionesArt35LMV.valor

/-- Art. 37 LMV (Libro II): negociación obligatoria bursátil del sector público salvo compraventa entre
    dos entes del sector público (con registro informativo gratuito en bolsa). -/
def inversionPublicaValidaArt37LMV
    (enMercadoBursatil ambosSectorPublico registroInformativoGratuito : Bool) : Bool :=
  enMercadoBursatil || (ambosSectorPublico && registroInformativoGratuito)

/-- Art. 38 LMV (Libro II): facultades de la CFN como promotora/administradora de fondos y fideicomisos
    y en colocación primaria privada. -/
def operacionBursatilCFNPermitidaArt38LMV (sujetaALMV : Bool) : Bool :=
  sujetaALMV

/-- Art. 39 LMV (Libro II): reporte obligatorio al cierre del día sobre transacciones con comitente público. -/
def reporteComitentePublicoCumplidoArt39LMV (informadoAlCierreDelDiaABolsaYSCVS : Bool) : Bool :=
  informadoAlCierreDelDiaABolsaYSCVS

/-- Art. 41 LMV (Libro II): exención de Ley de Contratación Pública e informes previos de PGE/CGE
    en operaciones del sector público bajo LMV. -/
def aplicaExencionLCPyInformesPreviosArt41LMV (operacionBajoLMV : Bool) : Bool :=
  operacionBajoLMV

/-- Art. 42 LMV (Libro II): prohibición a operadores públicos calificados de actuar por terceros, salvo
    disposición de otra entidad pública o intermediación de bonos por finanzas públicas. -/
def operadorPublicoAutorizadoArt42LMV
    (paraTerceroPrivado porOtraEntidadPublica intermediacionBonosFinanzas : Bool) : Bool :=
  !paraTerceroPrivado || porOtraEntidadPublica || intermediacionBonosFinanzas

/-- Art. 43.1 LMV (Libro II): validez de normas de autorregulación (aprobación SCVS y, en materias
    bursátiles listadas, aprobación conjunta con bolsas). -/
def normaAutorregulacionValidaArt43_1LMV
    (aprobadaSCVS esMateriaBursatilConjunta aprobadaConjuntaBolsas tratoIgualitario : Bool) : Bool :=
  aprobadaSCVS && tratoIgualitario && (!esMateriaBursatilConjunta || aprobadaConjuntaBolsas)

/-- Art. 44 LMV (Libro II): objeto social único de bolsas de valores (más conexas autorizadas JPRF). -/
def bolsaObjetoSocialValidoArt44LMV (esSociedadAnonima objetoUnicoOConexaAutorizada : Bool) : Bool :=
  esSociedadAnonima && objetoUnicoOConexaAutorizada

/-- Art. 45 LMV (Libro II): autorización, objeto exclusivo y capital mínimo suscrito y pagado totalmente. -/
def bolsaCumpleConstitucionYCapitalArt45LMV
    (autorizadaSCVS capitalSuscritoYPagadoTotalmente : Bool) : Bool :=
  autorizadaSCVS && capitalSuscritoYPagadoTotalmente

/-- Art. 46 LMV (Libro II): límite accionario en bolsa del 10 % general (hasta 30 % para bolsas
    extranjeras calificadas con ≥ 3 años y ≥ 10x volumen), prohibición a grupos financieros. -/
def participacionAccionariaBolsaValidaArt46LMV
    (esGrupoFinancieroOVinculada : Bool) (porcentajeBps : PuntosBase)
    (esBolsaCalificada : Bool) (aniosExp : Anios) (factorVolumen : Nat) : Bool :=
  if esGrupoFinancieroOVinculada then false
  else if esBolsaCalificada &&
          aniosExp.valor ≥ minAniosExpBolsaExtranjeraArt46LMV.valor &&
          factorVolumen ≥ minFactorVolumenBolsaExtranjeraArt46LMV then
    porcentajeBps.valor ≤ bpsMaxAccionesBolsaIntegracionArt46LMV.valor
  else
    porcentajeBps.valor ≤ bpsMaxAccionesBolsaGeneralArt46LMV.valor

/-- Art. 47 LMV (Libro II): período máximo de 2 años en directorio de bolsa, máximo 1 reelección
    consecutiva y tope del 30 % de vinculados a intermediarios. -/
def directorioBolsaValidoArt47LMV
    (periodoAnios : Anios) (reeleccionesConsecutivas : Nat)
    (bpsVinculadosIntermediarios : PuntosBase) : Bool :=
  periodoAnios.valor ≤ maxPeriodoDirectorioBolsaAniosArt47LMV.valor &&
  reeleccionesConsecutivas ≤ maxReeleccionesConsecutivasBolsaArt47LMV &&
  bpsVinculadosIntermediarios.valor ≤ bpsMaxIntermediariosEnDirectorioBolsaArt47LMV.valor

/-- Art. 48 LMV (Libro II): obligatoriedad de ser accionista de la proveedora del SIUB (exceptuada
    para la bolsa de valores pública). -/
def obligacionAccionistaSIUBBolsaArt48LMV (esBolsaPublica : Bool) : Bool :=
  !esBolsaPublica

/-- Art. 50 LMV (Libro II): descargos dentro de 5 días y duración máxima de suspensión de un valor
    por 10 días (cancelación automática si no se levanta). -/
def estadoSuspensionValorBolsaArt50LMV
    (diasSuspension : Dias) (descargosSatisfactoriosDentro5Dias : Bool) : String :=
  if diasSuspension.valor ≤ terminoDescargosSuspensionBolsaDiasArt50LMV.valor &&
     descargosSatisfactoriosDentro5Dias then "levantada"
  else if diasSuspension.valor > maxTerminoSuspensionBolsaDiasArt50LMV.valor ||
          (diasSuspension.valor > terminoDescargosSuspensionBolsaDiasArt50LMV.valor && !descargosSatisfactoriosDentro5Dias) then
    "cancelada_simultaneamente"
  else
    "suspendida_en_revision"

/-- Art. 51 LMV (Libro II): causal de disolución de bolsa de valores por reducción de capital bajo
    el mínimo no corregida en 180 días. -/
def bolsaEnCausalDisolucionCapitalArt51LMV (bajoCapitalMinimo : Bool) (diasSinCorregir : Dias) : Bool :=
  bajoCapitalMinimo && diasSinCorregir.valor > maxDiasCorreccionCapitalBolsaArt51LMV.valor

/-- Art. 51.1 LMV (Libro II): elegibilidad para negociar en el Registro Especial Bursátil (PYMES y OEPS). -/
def elegibleSegmentoREBArt51_1LMV (esPymeOOEPS autorizadaSCVS : Bool) : Bool :=
  esPymeOOEPS && autorizadaSCVS

/-- Art. 51.2 LMV (Libro II): exclusividad de negociación de valores REB en el segmento REB salvo
    autorización expresa de JPRF. -/
def negociacionValorREBEnOtroSegmentoPermitidaArt51_2LMV (autorizacionExpresaJPRF : Bool) : Bool :=
  autorizacionExpresaJPRF

/-- Art. 51.3 LMV (Libro II): constitución como S.A. de objeto exclusivo y excluyente de la Sociedad
    Proveedora y Administradora del Sistema Único Bursátil (SIUB). -/
def proveedoraSIUBValidaArt51_3LMV
    (esSociedadAnonima objetoExclusivoSIUB autorizadaSCVS : Bool) : Bool :=
  esSociedadAnonima && objetoExclusivoSIUB && autorizadaSCVS

/-- Art. 56 LMV (Libro II): requisitos de casa de valores (S.A., capital pagado en numerario,
    autorización y membresía en bolsa) y aviso de incumplimiento prudencial dentro de 5 días. -/
def casaValoresCumpleRegimenArt56LMV
    (esSA capitalPagadoNumerario autorizadaSCVS miembroBolsa : Bool)
    (huboIncumplimientoPrudencial : Bool) (diasAvisoSCVS : Dias) : Bool :=
  esSA && capitalPagadoNumerario && autorizadaSCVS && miembroBolsa &&
  (!huboIncumplimientoPrudencial || diasAvisoSCVS.valor ≤ terminoAvisoIncumplimientoCasaDiasArt56LMV.valor)

/-- Art. 57 LMV (Libro II): exclusividad de operadores (sin simultaneidad en otra casa) y prohibición
    de uso o compensación de dineros de comitentes. -/
def operacionCasaValoresValidaArt57LMV
    (operadorExclusivo usaOCompensaFondosComitentes : Bool) : Bool :=
  operadorExclusivo && !usaOCompensaFondosComitentes

/-- Art. 58 num. 8 LMV (Libro II): prohibición a casas de valores de ser accionistas de entidades
    incompatibles (otra casa, administradora, calificadora, auditora o grupo financiero vinculado). -/
def participacionAccionariaCasaValoresPermitidaArt58LMV (enEntidadIncompatible : Bool) : Bool :=
  !enEntidadIncompatible

/-- Art. 58.1 LMV (Libro II): entrega de dinero y valores a comitentes en máximo 48 horas desde
    compensación y liquidación, y separación patrimonial de portafolios. -/
def cumplimientoCasaValoresArt58_1LMV
    (horasEntrega : Horas) (portafoliosSeparados : Bool) : Bool :=
  portafoliosSeparados && horasEntrega.valor ≤ maxHorasEntregaLiquidacionCasaArt58_1LMV.valor

/-- Art. 59 LMV (Libro II): prohibiciones a casas de valores (intermediación financiera, captación,
    valores no inscritos, autocartera o títulos a nombre propio sin autorización escrita documentada). -/
def actoCasaValoresPermitidoArt59LMV
    (intermediacionOCaptacion valorNoInscrito manipulacion : Bool)
    (autocarteraONombrePropio autorizadoPorEscritoCliente : Bool) : Bool :=
  !intermediacionOCaptacion && !valorNoInscrito && !manipulacion &&
  (!autocarteraONombrePropio || autorizadoPorEscritoCliente)

/-- Art. 59.1 LMV (Libro II): reserva exclusiva de actividades de banca de inversión a casas de
    valores y al BIESS. -/
def habilitadoBancaInversionArt59_1LMV (esCasaDeValoresOBiess : Bool) : Bool :=
  esCasaDeValoresOBiess

/-- Art. 59.2 LMV (Libro II): exigencia de autorización legal de SCVS para ejercer actividades
    exclusivas de banca de inversión. -/
def ejercicioExclusivoBancaInversionAutorizadoArt59_2LMV (autorizadoSCVS : Bool) : Bool :=
  autorizadoSCVS

/-- Art. 59.3 LMV (Libro II): habilitación de market-maker para banca de inversión, CFN e IFI públicas
    autorizadas por sus leyes. -/
def habilitadoMarketMakerArt59_3LMV (esBancaInversion esCFNOIFIPublicaPermitida : Bool) : Bool :=
  esBancaInversion || esCFNOIFIPublicaPermitida

/-- Art. 59.4 LMV (Libro II): obligaciones especiales de estructuración en banca de inversión
    (capacidad técnica/jurídica, probabilidad de flujos y verificación legal del activo titularizado). -/
def estructuracionBancaInversionCumpleArt59_4LMV
    (capacidadTecnicaYJuridica calculoFlujosEIndices verificoExistenciaLegalActivo : Bool) : Bool :=
  capacidadTecnicaYJuridica && calculoFlujosEIndices && verificoExistenciaLegalActivo

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % de las 96 unidades del Bloque06
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .regla_determinista, resumen := "Transición del Directorio del BIESS: cese de demás miembros y gerente en 30 días e instrumentación de reformas en 180 días.", funcionesAsociadas := ["transicionBIESSPlazosDT21"] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda", categoria := .regla_determinista, resumen := "Liquidación del Banco Ecuatoriano de la Vivienda: inicio en máximo 90 días y duración máxima de 2 años.", funcionesAsociadas := ["liquidacionBEVEnPlazoDT22"] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .regla_determinista, resumen := "Sustitución del deudor original del BNF por receptor efectivo o servidor autorizador cuando fondos se desviaron del objetivo.", funcionesAsociadas := ["procedeSustitucionDeudorBNF_DT23"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta", categoria := .regla_determinista, resumen := "Sucesión del IECE por nueva institución pública con coactiva y asunción de cartera vencida otorgada hasta el 19 de diciembre de 2013.", funcionesAsociadas := ["carteraVencidaIECEAsumidaDT24"] }
  , { unidadId := "disposicion-transitoria-vigesima-quinta", categoria := .regla_determinista, resumen := "Plazo de 1 año para enajenar acciones poseídas en otras entidades privadas por convenios de asociación.", funcionesAsociadas := ["enajenacionConveniosEnPlazoDT25"] }
  , { unidadId := "disposicion-transitoria-vigesima-sexta", categoria := .regla_determinista, resumen := "Plazo de 1 año para desinvertir participaciones accionariales en entidades extranjeras en paraísos fiscales.", funcionesAsociadas := ["desinversionParaisosEnPlazoDT26"] }
  , { unidadId := "disposicion-transitoria-vigesima-septima", categoria := .regla_determinista, resumen := "Plazo de 1 año para que corporación de mercado secundario de hipotecas transfiera calidad fiduciaria bajo pena de liquidación.", funcionesAsociadas := ["transferenciaFiduciariaHipotecasDT27"] }
  , { unidadId := "disposicion-transitoria-vigesima-octava", categoria := .regla_determinista, resumen := "Plazo de 1 año para conversión de transportadoras de valores de compañías limitadas en sociedades anónimas.", funcionesAsociadas := ["conversionTransportadoraEnPlazoDT28"] }
  , { unidadId := "disposicion-transitoria-vigesima-novena", categoria := .regla_determinista, resumen := "Plazo de 18 meses (ampliable 18 meses) para opción de mutualistas y destino de su reserva legal irrepartible.", funcionesAsociadas := ["conversionMutualistaDT29"] }
  , { unidadId := "disposicion-transitoria-trigesima", categoria := .regla_determinista, resumen := "Plazo de 18 meses (ampliable 18 meses) para adecuación del sector de seguros a las reformas del Código.", funcionesAsociadas := ["adecuacionSegurosEnPlazoDT30"] }
  , { unidadId := "disposicion-transitoria-trigesima-primera", categoria := .regla_determinista, resumen := "Plazo de 1 año para que la SCVS asuma las competencias de control del régimen de seguros.", funcionesAsociadas := ["asuncionSegurosSCVSEnPlazoDT31"] }
  , { unidadId := "disposicion-transitoria-trigesima-segunda", categoria := .regla_determinista, resumen := "Plazo de 2 meses para convertir las cuentas bancarias del SPNF en cuentas exclusivamente colectoras.", funcionesAsociadas := ["conversionCuentasColectorasEnPlazoDT32"] }
  , { unidadId := "disposicion-transitoria-trigesima-tercera", categoria := .regla_determinista, resumen := "Prohibición de renovar inversiones financieras del SPNF (> 1 año enajenación) y terminación de fideicomisos en 180 días.", funcionesAsociadas := ["inversionesYFideicomisosSPNF_DT33"] }
  , { unidadId := "disposicion-transitoria-trigesima-cuarta", categoria := .regla_determinista, resumen := "Transferencia a la Cuenta Única del Tesoro Nacional de los recursos de FONASA y FONAFOR previa liquidación.", funcionesAsociadas := ["transferenciaFONASAyFONAFOR_DT34"] }
  , { unidadId := "disposicion-transitoria-trigesima-quinta", categoria := .regla_determinista, resumen := "Transferencia a la Cuenta Única del Tesoro Nacional de los recursos de la CEDEM previa liquidación.", funcionesAsociadas := ["transferenciaCEDEM_DT35"] }
  , { unidadId := "disposicion-transitoria-trigesima-sexta", categoria := .regla_determinista, resumen := "Jurisdicción coactiva estatal y cobro por SB contra accionistas ≥ 6 % de entidades liquidadas hasta diciembre de 2010.", funcionesAsociadas := ["sujetoACoactivaCrisisDT36"] }
  , { unidadId := "disposicion-transitoria-trigesima-octava", categoria := .no_operativa, resumen := "Disposición transitoria fragmentaria sobre división del capital en acciones y junta general de accionistas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-trigesima-novena", categoria := .regla_determinista, resumen := "Reliquidación de bienes y créditos AGD-CFN al menor valor de tres criterios, plazo ≥ 15 años y tasa ≤ 5 %.", funcionesAsociadas := ["reliquidacionAGDCFNCumpleDT39"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-quinta", categoria := .regla_determinista, resumen := "Fideicomiso de acciones bancarias para cumplir requerimiento mínimo de capital en un plazo de 2 años.", funcionesAsociadas := ["fideicomisoCapitalMinimoEnPlazoDT45"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-sexta", categoria := .regla_determinista, resumen := "Puesta en marcha del sistema de registro de datos crediticios en SB en máximo 270 días y cierre del anterior en 30 días.", funcionesAsociadas := ["transicionRegistroCrediticioSBEnPlazoDT46"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-septima", categoria := .regla_determinista, resumen := "Transferencia del Registro de Datos Crediticios de DINARDAP a la Superintendencia de Bancos en 30 días.", funcionesAsociadas := ["transferenciaDINARDAPaSBEnPlazoDT47"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-octava", categoria := .regla_determinista, resumen := "Entrega de operaciones crediticias activas de los últimos 3 años por parte de compañías en 180 días.", funcionesAsociadas := ["entregaInfoCrediticiaCompaniasDT48"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-novena", categoria := .regla_determinista, resumen := "Remisión nacional de información de pensiones alimenticias pendientes del CNJ a la SB en 90 días.", funcionesAsociadas := ["remisionPensionesCNJEnPlazoDT49"] }
  , { unidadId := "disposicion-transitoria-quincuagesima", categoria := .no_operativa, resumen := "Cláusula de continuidad operativa de personas jurídicas autorizadas para prestar referencias crediticias.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quincuagesima-primera", categoria := .regla_determinista, resumen := "Adaptación NIIF del BCE hasta el 31 de diciembre de 2021 y reserva temporal especial exenta de recapitalización Art. 29.", funcionesAsociadas := ["adaptacionNIIFBCE_DT51"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-segunda", categoria := .regla_determinista, resumen := "Mantenimiento sin cambios hasta su vencimiento de tenencias existentes de bonos del Estado y certificados en poder del BCE.", funcionesAsociadas := ["tenenciaPublicaBCEMantenidaHastaVencimientoDT52"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-tercera", categoria := .regla_determinista, resumen := "Inicio de vigencia en el año 2040 de los porcentajes de cobertura del Art. 33 para primero, segundo y tercer sistema.", funcionesAsociadas := ["rigeReglaRespaldoArt33_DT53"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-cuarta", categoria := .no_operativa, resumen := "Régimen transitorio de vigencia de la Codificación de Resoluciones de JPRF hasta pronunciamiento de JPRM y JPRF.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quincuagesima-quinta", categoria := .regla_determinista, resumen := "Adecuación estatutaria del SFPS bajo prohibición de operar y liquidación para entidades incumplidas.", funcionesAsociadas := ["entidadSFPSEnReglaEstatutosDT55"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-sexta", categoria := .regla_determinista, resumen := "Potestad especial de SB y SEPS por 3 años desde el 16 de marzo de 2020 sobre plazos de dación en pago por COVID-19.", funcionesAsociadas := ["facultadEspecialCOVIDBienesVigenteDT56"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-septima", categoria := .regla_determinista, resumen := "Plazo de hasta 1 año para emisión por JPRF de regulación prudencial de grupos financieros y populares y solidarios.", funcionesAsociadas := ["normativaGruposEmitidaEnPlazoDT57"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-1", categoria := .no_operativa, resumen := "Objeto programático y ámbito institucional y objetivo del Libro II (Ley de Mercado de Valores).", funcionesAsociadas := [] }
  , { unidadId := "art-1-innum-1", categoria := .regla_determinista, resumen := "Principios rectores del mercado de valores y regla hermenéutica obligatoria pro-inversionista.", funcionesAsociadas := ["interpretacionFavorableInversionistaArt1_1LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-2", categoria := .regla_derrotable, resumen := "Definición de valor, circulación cartular/anotación en cuenta y nulidad de limitaciones convencionales a su libre negociación.", funcionesAsociadas := ["mecanismoTransferenciaYNulidadLimitacionArt2LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-3", categoria := .regla_determinista, resumen := "Delimitación de los mercados bursátil, extrabursátil y privado en la negociación de valores.", funcionesAsociadas := ["operacionValidaEnSegmentoArt3LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-4", categoria := .regla_determinista, resumen := "Definición de intermediación de valores y exclusividad de las casas de valores.", funcionesAsociadas := ["intermediarioValoresAutorizadoArt4LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-9", categoria := .no_operativa, resumen := "Catálogo orgánico de atribuciones regulatorias del Consejo Nacional de Valores / Junta.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-10", categoria := .regla_mixta, resumen := "Atribuciones de vigilancia de SCVS, suspensión de emergencia hasta por 7 días y límites de reserva en cooperación internacional.", funcionesAsociadas := ["suspensionEmergenciaYCooperacionArt10LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-11", categoria := .regla_derrotable, resumen := "Oferta pública de valores, regla de desmaterialización con excepciones y término de 15 días hábiles de órgano de control IFI.", funcionesAsociadas := ["ofertaPublicaDesmaterializacionYPlazoArt11LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-12", categoria := .regla_derrotable, resumen := "Requisitos previos de oferta pública (calificación de riesgo con excepciones, inscripción, prospecto y estandarización).", funcionesAsociadas := ["cumpleRequisitosOfertaPublicaArt12LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-13", categoria := .definicion, resumen := "Definición legal del prospecto de oferta pública y su aprobación por la Superintendencia.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-14", categoria := .regla_determinista, resumen := "Declaración jurada obligatoria del representante legal sobre veracidad del prospecto y responsabilidad civil y penal.", funcionesAsociadas := ["declaracionJuradaProspectoValidaArt14LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-15", categoria := .regla_determinista, resumen := "Cláusula de descargo obligatoria en todo prospecto sobre alcance de la aprobación administrativa.", funcionesAsociadas := ["prospectoIncluyeDescargoLegalArt15LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-16", categoria := .regla_derrotable, resumen := "Exención para desinversión estatal ≤ 1 % del capital pagado y prohibición de oferta pública a emisores en liquidación.", funcionesAsociadas := ["ofertaDesinversionYLiquidacionArt16LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-17", categoria := .regla_determinista, resumen := "Suspensión de oferta pública hasta por 30 días y cancelación de inscripción del valor o emisor.", funcionesAsociadas := ["efectoSuspensionOfertaArt17LMV"] }
  , { unidadId := "art-17-innum-1", categoria := .definicion, resumen := "Definición legal de Oferta Pública de Adquisición de Acciones (OPA) y de toma de control.", funcionesAsociadas := [] }
  , { unidadId := "art-17-innum-2", categoria := .regla_determinista, resumen := "Supuestos obligatorios de sometimiento al procedimiento de OPA por toma de control o participación significativa.", funcionesAsociadas := ["requiereProcedimientoOPAArt17_2LMV"] }
  , { unidadId := "art-17-innum-3", categoria := .regla_determinista, resumen := "Prohibición de adquirir acciones a precio inferior al de toma de control durante los 12 meses posteriores.", funcionesAsociadas := ["adquisicionPostOPAPermitidaArt17_3LMV"] }
  , { unidadId := "art-17-innum-4", categoria := .regla_determinista, resumen := "Derecho a diferencia de precio por compras en los 30 días previos a la OPA y prohibición de compras fuera de OPA.", funcionesAsociadas := ["reglaPrecioPrevioYComprasDuranteOPAArt17_4LMV"] }
  , { unidadId := "art-17-innum-5", categoria := .regla_determinista, resumen := "Autorización de OPA condicionada al cumplimiento legal y pronunciamiento previo favorable de control de poder de mercado.", funcionesAsociadas := ["autorizacionOPAProcedeArt17_5LMV"] }
  , { unidadId := "art-17-innum-6", categoria := .regla_determinista, resumen := "Admisibilidad de ofertas competidoras durante la vigencia de una OPA.", funcionesAsociadas := ["ofertaCompetidoraOPAPermitidaArt17_6LMV"] }
  , { unidadId := "art-17-innum-7", categoria := .regla_determinista, resumen := "Deber de pasividad de la sociedad objeto, directores y ejecutivos durante la vigencia de la OPA.", funcionesAsociadas := ["actuacionSociedadObjetoOPAPermitidaArt17_7LMV"] }
  , { unidadId := "art-17-innum-8", categoria := .regla_derrotable, resumen := "Irrevocabilidad de la OPA salvo caducidad objetiva y modificación permitida solo para mejorar precio o cantidad.", funcionesAsociadas := ["modificacionOPAPermitidaArt17_8LMV"] }
  , { unidadId := "art-17-innum-9", categoria := .regla_determinista, resumen := "Constitución obligatoria de garantía en dinero o valores bajo custodia para respaldar la OPA.", funcionesAsociadas := ["garantiaOPAValidaArt17_9LMV"] }
  , { unidadId := "art-17-innum-10", categoria := .regla_derrotable, resumen := "Nueve causales taxativas de excepción a la obligación de formular una OPA obligatoria.", funcionesAsociadas := ["procedeExcepcionOPAObligatoriaArt17_10LMV"] }
  , { unidadId := "art-17-innum-11", categoria := .regla_determinista, resumen := "Prohibiciones operativas en OPA respecto al grupo económico, operaciones del oferente, intermediarios y actos fuera de giro.", funcionesAsociadas := ["cumpleProhibicionesOperativasOPAArt17_11LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-18", categoria := .regla_determinista, resumen := "Inscripción obligatoria en el Catastro Público del Mercado de Valores como requisito previo para operar.", funcionesAsociadas := ["habilitadoParticiparMercadoValoresArt18LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-19", categoria := .regla_determinista, resumen := "Naturaleza no certificatoria de la inscripción en Catastro y mención obligatoria en publicidad.", funcionesAsociadas := ["publicidadCatastroCumpleSalvedadArt19LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-20", categoria := .regla_derrotable, resumen := "Requisitos de inscripción de emisor y valor específico, y término de 15 días para revisión por SCVS.", funcionesAsociadas := ["inscripcionEmisorEnTerminoArt20LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-21", categoria := .regla_derrotable, resumen := "Inscripción automática de valores emitidos por el Estado y sector público con excepción de los TBC.", funcionesAsociadas := ["inscripcionAutomaticaPublicaArt21LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-22", categoria := .regla_determinista, resumen := "Causales taxativas de suspensión de la inscripción de participantes o valores en el Catastro Público.", funcionesAsociadas := ["procedeSuspensionCatastroArt22LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-23", categoria := .regla_determinista, resumen := "Cancelación voluntaria o de oficio en el Catastro Público y derecho de indemnización en los literales a) y c).", funcionesAsociadas := ["cancelacionCatastroDaDerechoIndemnizacionArt23LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-24", categoria := .regla_derrotable, resumen := "Actualización continua de información registrada salvo reserva clasificada por la Superintendencia de Bancos.", funcionesAsociadas := ["infoRegistroEsPublicaArt24LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-25", categoria := .estandar_abierto { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-25", conceptoIndeterminado := "Hecho relevante que por su importancia influya en la decisión de invertir o pueda alterar el precio", motivoAbstencion := "La materialidad e influencia potencial de un evento económico o corporativo sobre la decisión de inversión requiere valoración cualitativa del mercado y reglamentación de la Junta.", autoridadInterprete := "Junta de Política y Regulación Financiera y Superintendencia de Compañías, Valores y Seguros" }, resumen := "Obligación de divulgar todo hecho relevante capaz de influir en decisiones de inversión o precios.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-28", categoria := .regla_determinista, resumen := "Deber de bolsas y asociaciones de autorregulación de mantener mecanismos públicos de difusión electrónica.", funcionesAsociadas := ["mecanismoInfoBolsaValidoArt28LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-29", categoria := .regla_determinista, resumen := "Mercados primario y secundario y exclusividad de las casas de valores para ofrecer directamente al público.", funcionesAsociadas := ["oferenteDirectoAutorizadoArt29LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-30", categoria := .regla_derrotable, resumen := "Colocación obligatoria de valores de renta fija en mercado bursátil salvo excepciones legales.", funcionesAsociadas := ["colocacionRentaFijaValidaArt30LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-31", categoria := .regla_determinista, resumen := "Negociación bursátil obligatoria para operaciones de valores entre o con empresas vinculadas.", funcionesAsociadas := ["negociacionVinculadaCumpleBolsaArt31LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-32", categoria := .regla_derrotable, resumen := "Negociación bursátil de renta variable, excepciones de traspaso y notificación en 24 horas al alcanzar ≥ 10 %.", funcionesAsociadas := ["transferenciaRentaVariableValidaArt32LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-35", categoria := .regla_determinista, resumen := "Aviso previo con 5 días hábiles de anticipación para transacciones de accionistas ≥ 10 % y administradores.", funcionesAsociadas := ["avisoPrevioTransaccionAccionesValidoArt35LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-37", categoria := .regla_derrotable, resumen := "Inversión y desinversión bursátil obligatoria del sector público salvo compraventa directa entre dos entes públicos.", funcionesAsociadas := ["inversionPublicaValidaArt37LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-38", categoria := .regla_determinista, resumen := "Facultades bursátiles de la Corporación Financiera Nacional en fondos, fideicomisos y colocación primaria.", funcionesAsociadas := ["operacionBursatilCFNPermitidaArt38LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-39", categoria := .regla_determinista, resumen := "Reporte obligatorio al cierre del día sobre identidad y condiciones de comitentes del sector público.", funcionesAsociadas := ["reporteComitentePublicoCumplidoArt39LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-41", categoria := .regla_determinista, resumen := "Exención de Ley de Contratación Pública e informes previos de PGE y CGE en operaciones bursátiles públicas.", funcionesAsociadas := ["aplicaExencionLCPyInformesPreviosArt41LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-42", categoria := .regla_derrotable, resumen := "Prohibición a operadores públicos de operar por terceros salvo encargo de otra entidad pública o bonos por finanzas.", funcionesAsociadas := ["operadorPublicoAutorizadoArt42LMV"] }
  , { unidadId := "art-43-innum-1", categoria := .regla_determinista, resumen := "Aprobación de normas de autorregulación por SCVS y de forma conjunta con las bolsas en materias bursátiles.", funcionesAsociadas := ["normaAutorregulacionValidaArt43_1LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-44", categoria := .regla_determinista, resumen := "Forma de sociedad anónima y objeto social único de las bolsas de valores.", funcionesAsociadas := ["bolsaObjetoSocialValidoArt44LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-45", categoria := .regla_determinista, resumen := "Constitución, autorización ante SCVS y capital mínimo suscrito y pagado totalmente de bolsas de valores.", funcionesAsociadas := ["bolsaCumpleConstitucionYCapitalArt45LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-46", categoria := .regla_derrotable, resumen := "Tope accionario en bolsa del 10 % (hasta 30 % para bolsas calificadas con ≥ 3 años y ≥ 10x volumen) y prohibición a grupos.", funcionesAsociadas := ["participacionAccionariaBolsaValidaArt46LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-47", categoria := .regla_derrotable, resumen := "Directorio de bolsa de hasta 2 años, máximo 1 reelección consecutiva y límite del 30 % de vinculados a intermediarios.", funcionesAsociadas := ["directorioBolsaValidoArt47LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-48", categoria := .regla_derrotable, resumen := "Obligaciones de las bolsas de valores y excepción de participación accionaria en SIUB para la bolsa pública.", funcionesAsociadas := ["obligacionAccionistaSIUBBolsaArt48LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-49", categoria := .definicion, resumen := "Definición de mecanismos de negociación bursátil y uso de sistema transaccional único.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-50", categoria := .regla_determinista, resumen := "Suspensión de valores por bolsa (5 días para descargos, máximo 10 días de suspensión) y cancelación simultánea.", funcionesAsociadas := ["estadoSuspensionValorBolsaArt50LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-51", categoria := .regla_determinista, resumen := "Causal de disolución de bolsa de valores por reducción de capital no corregida en máximo 180 días.", funcionesAsociadas := ["bolsaEnCausalDisolucionCapitalArt51LMV"] }
  , { unidadId := "art-51-innum-1", categoria := .regla_determinista, resumen := "Creación del Registro Especial Bursátil (REB) reservado para valores de PYMES y organizaciones de economía popular y solidaria.", funcionesAsociadas := ["elegibleSegmentoREBArt51_1LMV"] }
  , { unidadId := "art-51-innum-2", categoria := .regla_derrotable, resumen := "Exclusividad de negociación de valores REB en su segmento salvo autorización expresa de la Junta.", funcionesAsociadas := ["negociacionValorREBEnOtroSegmentoPermitidaArt51_2LMV"] }
  , { unidadId := "art-51-innum-3", categoria := .regla_determinista, resumen := "Sociedad anónima proveedora y administradora del Sistema Único Bursátil (SIUB) de objeto social exclusivo.", funcionesAsociadas := ["proveedoraSIUBValidaArt51_3LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-56", categoria := .regla_determinista, resumen := "Requisitos de constitución/operación de casas de valores y aviso a SCVS en 5 días por incumplimiento prudencial.", funcionesAsociadas := ["casaValoresCumpleRegimenArt56LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-57", categoria := .regla_determinista, resumen := "Exclusividad de operadores de casas de valores, responsabilidad solidaria y prohibición de usar o compensar fondos de comitentes.", funcionesAsociadas := ["operacionCasaValoresValidaArt57LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-58", categoria := .regla_derrotable, resumen := "Facultades de casas de valores y restricción de participación accionaria en entidades incompatibles.", funcionesAsociadas := ["participacionAccionariaCasaValoresPermitidaArt58LMV"] }
  , { unidadId := "art-58-innum-1", categoria := .regla_determinista, resumen := "Obligaciones de casas de valores incluyendo entrega de dinero y valores en máximo 48 horas desde liquidación.", funcionesAsociadas := ["cumplimientoCasaValoresArt58_1LMV"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-59", categoria := .regla_derrotable, resumen := "Doce prohibiciones a casas de valores y exigencia de autorización escrita documentada para autocartera o titularidad.", funcionesAsociadas := ["actoCasaValoresPermitidoArt59LMV"] }
  , { unidadId := "art-59-innum-1", categoria := .regla_determinista, resumen := "Definición de banca de inversión y reserva exclusiva para casas de valores y el BIESS.", funcionesAsociadas := ["habilitadoBancaInversionArt59_1LMV"] }
  , { unidadId := "art-59-innum-2", categoria := .regla_determinista, resumen := "Autorización previa obligatoria de SCVS para ejercer actividades exclusivas y usar denominación Banca de Inversión.", funcionesAsociadas := ["ejercicioExclusivoBancaInversionAutorizadoArt59_2LMV"] }
  , { unidadId := "art-59-innum-3", categoria := .regla_derrotable, resumen := "Facultades de banca de inversión y habilitación de market-maker para CFN e IFI públicas autorizadas.", funcionesAsociadas := ["habilitadoMarketMakerArt59_3LMV"] }
  , { unidadId := "art-59-innum-4", categoria := .regla_determinista, resumen := "Obligaciones de estructuración en banca de inversión: capacidad técnica/jurídica, flujos esperados y verificación del activo.", funcionesAsociadas := ["estructuracionBancaInversionCumpleArt59_4LMV"] }
  ]

-- ============================================================================
-- 5. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_comf_b6_tbc_siempre_excluido_inscripcion_automatica_art21 :
    ∀ (pub : Bool),
      inscripcionAutomaticaPublicaArt21LMV pub true = false := by
  intro pub
  cases pub <;> rfl

theorem thm_comf_b6_grupos_financieros_siempre_excluidos_acciones_bolsa_art46 :
    ∀ (pct : PuntosBase) (cal : Bool) (exp : Anios) (vol : Nat),
      participacionAccionariaBolsaValidaArt46LMV true pct cal exp vol = false := by
  intro pct cal exp vol
  rfl

theorem thm_comf_b6_precio_minimo_reliquidacion_no_supera_ningun_criterio_dt39 :
    ∀ (v1 v2 v3 : DolaresUSD) (p : Anios) (t : PuntosBase),
      (reliquidacionAGDCFNCumpleDT39 v1 v2 v3 p t).1.valor ≤ v1.valor ∧
      (reliquidacionAGDCFNCumpleDT39 v1 v2 v3 p t).1.valor ≤ v2.valor ∧
      (reliquidacionAGDCFNCumpleDT39 v1 v2 v3 p t).1.valor ≤ v3.valor := by
  intro v1 v2 v3 p t
  unfold reliquidacionAGDCFNCumpleDT39
  have h1 : min v1.valor (min v2.valor v3.valor) ≤ v1.valor := Nat.min_le_left _ _
  have h23 : min v1.valor (min v2.valor v3.valor) ≤ min v2.valor v3.valor := Nat.min_le_right _ _
  exact ⟨h1, Nat.le_trans h23 (Nat.min_le_left _ _), Nat.le_trans h23 (Nat.min_le_right _ _)⟩

theorem thm_comf_b6_cancelacion_literales_a_c_siempre_indemnizable_art23 :
    cancelacionCatastroDaDerechoIndemnizacionArt23LMV .oficioIncumplimientoRequisitos = true ∧
    cancelacionCatastroDaDerechoIndemnizacionArt23LMV .oficioInfoIncompletaOConfusa = true := by
  decide

theorem thm_comf_b6_adecuacion_seguros_con_ampliacion_monotona_dt30 :
    ∀ (m : Meses),
      adecuacionSegurosEnPlazoDT30 m false = true →
      adecuacionSegurosEnPlazoDT30 m true = true := by
  intro m h
  unfold adecuacionSegurosEnPlazoDT30 at h ⊢
  simp only [Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at h ⊢
  omega

theorem thm_comf_b6_excepcion_opa_nunca_aplica_si_causal_ninguna_art17_10 :
    procedeExcepcionOPAObligatoriaArt17_10LMV .ninguna = false := by
  rfl

theorem thm_comf_b6_extrabursatil_nunca_admite_intermediario_art3 :
    ∀ (ins ifi : Bool),
      operacionValidaEnSegmentoArt3LMV .extrabursatil ins true ifi = false := by
  intro ins ifi
  cases ins <;> cases ifi <;> rfl

-- ============================================================================
-- 6. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    transicionBIESSPlazosDT21 ⟨30⟩ ⟨180⟩ = true ∧
    transicionBIESSPlazosDT21 ⟨31⟩ ⟨180⟩ = false ∧
    transicionBIESSPlazosDT21 ⟨30⟩ ⟨181⟩ = false ∧
    liquidacionBEVEnPlazoDT22 ⟨90⟩ ⟨2⟩ = true ∧
    liquidacionBEVEnPlazoDT22 ⟨91⟩ ⟨2⟩ = false ∧
    liquidacionBEVEnPlazoDT22 ⟨90⟩ ⟨3⟩ = false ∧
    procedeSustitucionDeudorBNF_DT23 true true = true ∧
    procedeSustitucionDeudorBNF_DT23 true false = false ∧
    carteraVencidaIECEAsumidaDT24 ⟨2013, 12, 19⟩ false = true ∧
    carteraVencidaIECEAsumidaDT24 ⟨2013, 12, 20⟩ false = false ∧
    carteraVencidaIECEAsumidaDT24 ⟨2014, 1, 1⟩ true = true ∧
    enajenacionConveniosEnPlazoDT25 ⟨1⟩ = true ∧
    enajenacionConveniosEnPlazoDT25 ⟨2⟩ = false ∧
    desinversionParaisosEnPlazoDT26 ⟨1⟩ = true ∧
    desinversionParaisosEnPlazoDT26 ⟨2⟩ = false ∧
    transferenciaFiduciariaHipotecasDT27 ⟨1⟩ true = "vigente" ∧
    transferenciaFiduciariaHipotecasDT27 ⟨2⟩ false = "debe_liquidarse" ∧
    transferenciaFiduciariaHipotecasDT27 ⟨1⟩ false = "en_transicion" ∧
    conversionTransportadoraEnPlazoDT28 ⟨1⟩ true = true ∧
    conversionTransportadoraEnPlazoDT28 ⟨2⟩ true = false ∧
    conversionMutualistaDT29 ⟨18⟩ false true = (true, "aporte_seguro_depositos") ∧
    conversionMutualistaDT29 ⟨19⟩ false false = (false, "patrimonio_entidad") ∧
    conversionMutualistaDT29 ⟨36⟩ true false = (true, "patrimonio_entidad") ∧
    conversionMutualistaDT29 ⟨37⟩ true false = (false, "patrimonio_entidad") := by
  decide

example :
    adecuacionSegurosEnPlazoDT30 ⟨18⟩ false = true ∧
    adecuacionSegurosEnPlazoDT30 ⟨19⟩ false = false ∧
    adecuacionSegurosEnPlazoDT30 ⟨36⟩ true = true ∧
    adecuacionSegurosEnPlazoDT30 ⟨37⟩ true = false ∧
    asuncionSegurosSCVSEnPlazoDT31 ⟨1⟩ = true ∧
    asuncionSegurosSCVSEnPlazoDT31 ⟨2⟩ = false ∧
    conversionCuentasColectorasEnPlazoDT32 ⟨2⟩ = true ∧
    conversionCuentasColectorasEnPlazoDT32 ⟨3⟩ = false ∧
    inversionesYFideicomisosSPNF_DT33 ⟨1⟩ ⟨180⟩ = (false, true) ∧
    inversionesYFideicomisosSPNF_DT33 ⟨2⟩ ⟨180⟩ = (true, true) ∧
    inversionesYFideicomisosSPNF_DT33 ⟨1⟩ ⟨181⟩ = (false, false) ∧
    transferenciaFONASAyFONAFOR_DT34 true = true ∧
    transferenciaCEDEM_DT35 true = true ∧
    sujetoACoactivaCrisisDT36 ⟨599⟩ false = false ∧
    sujetoACoactivaCrisisDT36 ⟨600⟩ false = true ∧
    sujetoACoactivaCrisisDT36 ⟨601⟩ false = true ∧
    reliquidacionAGDCFNCumpleDT39 ⟨300⟩ ⟨100⟩ ⟨200⟩ ⟨15⟩ ⟨500⟩ = (⟨100⟩, true) ∧
    reliquidacionAGDCFNCumpleDT39 ⟨300⟩ ⟨100⟩ ⟨200⟩ ⟨14⟩ ⟨500⟩ = (⟨100⟩, false) ∧
    reliquidacionAGDCFNCumpleDT39 ⟨300⟩ ⟨100⟩ ⟨200⟩ ⟨15⟩ ⟨501⟩ = (⟨100⟩, false) := by
  decide

example :
    fideicomisoCapitalMinimoEnPlazoDT45 ⟨2⟩ true = true ∧
    fideicomisoCapitalMinimoEnPlazoDT45 ⟨3⟩ true = false ∧
    transicionRegistroCrediticioSBEnPlazoDT46 ⟨270⟩ ⟨30⟩ = true ∧
    transicionRegistroCrediticioSBEnPlazoDT46 ⟨271⟩ ⟨30⟩ = false ∧
    transicionRegistroCrediticioSBEnPlazoDT46 ⟨270⟩ ⟨31⟩ = false ∧
    transferenciaDINARDAPaSBEnPlazoDT47 ⟨30⟩ = true ∧
    transferenciaDINARDAPaSBEnPlazoDT47 ⟨31⟩ = false ∧
    entregaInfoCrediticiaCompaniasDT48 ⟨180⟩ ⟨3⟩ = true ∧
    entregaInfoCrediticiaCompaniasDT48 ⟨181⟩ ⟨3⟩ = false ∧
    entregaInfoCrediticiaCompaniasDT48 ⟨180⟩ ⟨2⟩ = false ∧
    remisionPensionesCNJEnPlazoDT49 ⟨90⟩ = true ∧
    remisionPensionesCNJEnPlazoDT49 ⟨91⟩ = false ∧
    adaptacionNIIFBCE_DT51 ⟨2021, 12, 31⟩ = (true, false) ∧
    adaptacionNIIFBCE_DT51 ⟨2022, 1, 1⟩ = (false, false) ∧
    tenenciaPublicaBCEMantenidaHastaVencimientoDT52 true = true ∧
    rigeReglaRespaldoArt33_DT53 2039 = false ∧
    rigeReglaRespaldoArt33_DT53 2040 = true ∧
    rigeReglaRespaldoArt33_DT53 2041 = true ∧
    entidadSFPSEnReglaEstatutosDT55 true = "habilitada_operar" ∧
    entidadSFPSEnReglaEstatutosDT55 false = "prohibida_y_en_liquidacion" ∧
    facultadEspecialCOVIDBienesVigenteDT56 ⟨2020, 3, 16⟩ = true ∧
    facultadEspecialCOVIDBienesVigenteDT56 ⟨2023, 3, 16⟩ = true ∧
    facultadEspecialCOVIDBienesVigenteDT56 ⟨2023, 3, 17⟩ = false ∧
    normativaGruposEmitidaEnPlazoDT57 ⟨1⟩ = true ∧
    normativaGruposEmitidaEnPlazoDT57 ⟨2⟩ = false := by
  decide

example :
    interpretacionFavorableInversionistaArt1_1LMV true = true ∧
    mecanismoTransferenciaYNulidadLimitacionArt2LMV .anotacionEnCuenta false = ("registro_contable_deposito", false) ∧
    operacionValidaEnSegmentoArt3LMV .bursatil true true false = true ∧
    operacionValidaEnSegmentoArt3LMV .extrabursatil true false true = true ∧
    intermediarioValoresAutorizadoArt4LMV true = true ∧
    suspensionEmergenciaYCooperacionArt10LMV ⟨7⟩ true false = (true, true) ∧
    suspensionEmergenciaYCooperacionArt10LMV ⟨8⟩ true false = (false, true) ∧
    ofertaPublicaDesmaterializacionYPlazoArt11LMV true false false ⟨1⟩ ⟨15⟩ true = true ∧
    ofertaPublicaDesmaterializacionYPlazoArt11LMV true false false ⟨1⟩ ⟨16⟩ true = false ∧
    cumpleRequisitosOfertaPublicaArt12LMV true false false true true true = true ∧
    declaracionJuradaProspectoValidaArt14LMV true = true ∧
    prospectoIncluyeDescargoLegalArt15LMV true = true ∧
    ofertaDesinversionYLiquidacionArt16LMV true ⟨100⟩ ⟨10000⟩ false false = (true, true) ∧
    ofertaDesinversionYLiquidacionArt16LMV true ⟨101⟩ ⟨10000⟩ false false = (false, true) ∧
    efectoSuspensionOfertaArt17LMV ⟨30⟩ true false = "suspension_vigente" ∧
    efectoSuspensionOfertaArt17LMV ⟨31⟩ true false = "cancelar_inscripcion_valor" ∧
    efectoSuspensionOfertaArt17LMV ⟨5⟩ false true = "cancelar_inscripcion_emisor" := by
  decide

example :
    requiereProcedimientoOPAArt17_2LMV true false = true ∧
    adquisicionPostOPAPermitidaArt17_3LMV ⟨11⟩ ⟨99⟩ ⟨100⟩ = false ∧
    adquisicionPostOPAPermitidaArt17_3LMV ⟨11⟩ ⟨100⟩ ⟨100⟩ = true ∧
    adquisicionPostOPAPermitidaArt17_3LMV ⟨12⟩ ⟨50⟩ ⟨100⟩ = true ∧
    reglaPrecioPrevioYComprasDuranteOPAArt17_4LMV ⟨30⟩ ⟨100⟩ ⟨120⟩ false = (true, true) ∧
    reglaPrecioPrevioYComprasDuranteOPAArt17_4LMV ⟨31⟩ ⟨100⟩ ⟨120⟩ false = (false, true) ∧
    autorizacionOPAProcedeArt17_5LMV true true = true ∧
    ofertaCompetidoraOPAPermitidaArt17_6LMV true = true ∧
    actuacionSociedadObjetoOPAPermitidaArt17_7LMV true true = false ∧
    actuacionSociedadObjetoOPAPermitidaArt17_7LMV true false = true ∧
    modificacionOPAPermitidaArt17_8LMV true false true = true ∧
    garantiaOPAValidaArt17_9LMV true true = true ∧
    procedeExcepcionOPAObligatoriaArt17_10LMV .fusion = true ∧
    procedeExcepcionOPAObligatoriaArt17_10LMV .ninguna = false ∧
    cumpleProhibicionesOperativasOPAArt17_11LMV false false false false = true ∧
    habilitadoParticiparMercadoValoresArt18LMV true = true ∧
    publicidadCatastroCumpleSalvedadArt19LMV true = true ∧
    inscripcionEmisorEnTerminoArt20LMV ⟨1⟩ ⟨1⟩ ⟨15⟩ = true ∧
    inscripcionEmisorEnTerminoArt20LMV ⟨1⟩ ⟨1⟩ ⟨16⟩ = false ∧
    inscripcionAutomaticaPublicaArt21LMV true false = true ∧
    inscripcionAutomaticaPublicaArt21LMV true true = false ∧
    procedeSuspensionCatastroArt22LMV false true false false = true ∧
    cancelacionCatastroDaDerechoIndemnizacionArt23LMV .voluntaria = false ∧
    infoRegistroEsPublicaArt24LMV false = true := by
  decide

example :
    mecanismoInfoBolsaValidoArt28LMV true = true ∧
    oferenteDirectoAutorizadoArt29LMV true = true ∧
    colocacionRentaFijaValidaArt30LMV true false = true ∧
    negociacionVinculadaCumpleBolsaArt31LMV true true = true ∧
    negociacionVinculadaCumpleBolsaArt31LMV true false = false ∧
    transferenciaRentaVariableValidaArt32LMV false true ⟨999⟩ ⟨50⟩ = true ∧
    transferenciaRentaVariableValidaArt32LMV false true ⟨1000⟩ ⟨24⟩ = true ∧
    transferenciaRentaVariableValidaArt32LMV false true ⟨1000⟩ ⟨25⟩ = false ∧
    avisoPrevioTransaccionAccionesValidoArt35LMV ⟨999⟩ false ⟨0⟩ = true ∧
    avisoPrevioTransaccionAccionesValidoArt35LMV ⟨1000⟩ false ⟨4⟩ = false ∧
    avisoPrevioTransaccionAccionesValidoArt35LMV ⟨1000⟩ false ⟨5⟩ = true ∧
    inversionPublicaValidaArt37LMV false true true = true ∧
    operacionBursatilCFNPermitidaArt38LMV true = true ∧
    reporteComitentePublicoCumplidoArt39LMV true = true ∧
    aplicaExencionLCPyInformesPreviosArt41LMV true = true ∧
    operadorPublicoAutorizadoArt42LMV false false false = true ∧
    normaAutorregulacionValidaArt43_1LMV true true true true = true ∧
    bolsaObjetoSocialValidoArt44LMV true true = true ∧
    bolsaCumpleConstitucionYCapitalArt45LMV true true = true := by
  decide

example :
    participacionAccionariaBolsaValidaArt46LMV false ⟨1000⟩ false ⟨0⟩ 0 = true ∧
    participacionAccionariaBolsaValidaArt46LMV false ⟨1001⟩ false ⟨0⟩ 0 = false ∧
    participacionAccionariaBolsaValidaArt46LMV false ⟨3000⟩ true ⟨3⟩ 10 = true ∧
    participacionAccionariaBolsaValidaArt46LMV false ⟨3001⟩ true ⟨3⟩ 10 = false ∧
    participacionAccionariaBolsaValidaArt46LMV false ⟨2000⟩ true ⟨2⟩ 10 = false ∧
    participacionAccionariaBolsaValidaArt46LMV false ⟨2000⟩ true ⟨3⟩ 9 = false ∧
    directorioBolsaValidoArt47LMV ⟨2⟩ 1 ⟨3000⟩ = true ∧
    directorioBolsaValidoArt47LMV ⟨3⟩ 1 ⟨3000⟩ = false ∧
    directorioBolsaValidoArt47LMV ⟨2⟩ 2 ⟨3000⟩ = false ∧
    directorioBolsaValidoArt47LMV ⟨2⟩ 1 ⟨3001⟩ = false ∧
    obligacionAccionistaSIUBBolsaArt48LMV true = false ∧
    obligacionAccionistaSIUBBolsaArt48LMV false = true ∧
    estadoSuspensionValorBolsaArt50LMV ⟨5⟩ true = "levantada" ∧
    estadoSuspensionValorBolsaArt50LMV ⟨6⟩ false = "cancelada_simultaneamente" ∧
    estadoSuspensionValorBolsaArt50LMV ⟨10⟩ true = "suspendida_en_revision" ∧
    estadoSuspensionValorBolsaArt50LMV ⟨11⟩ true = "cancelada_simultaneamente" ∧
    bolsaEnCausalDisolucionCapitalArt51LMV true ⟨180⟩ = false ∧
    bolsaEnCausalDisolucionCapitalArt51LMV true ⟨181⟩ = true ∧
    elegibleSegmentoREBArt51_1LMV true true = true ∧
    negociacionValorREBEnOtroSegmentoPermitidaArt51_2LMV false = false ∧
    proveedoraSIUBValidaArt51_3LMV true true true = true ∧
    casaValoresCumpleRegimenArt56LMV true true true true true ⟨5⟩ = true ∧
    casaValoresCumpleRegimenArt56LMV true true true true true ⟨6⟩ = false ∧
    operacionCasaValoresValidaArt57LMV true false = true ∧
    participacionAccionariaCasaValoresPermitidaArt58LMV false = true ∧
    cumplimientoCasaValoresArt58_1LMV ⟨48⟩ true = true ∧
    cumplimientoCasaValoresArt58_1LMV ⟨49⟩ true = false ∧
    actoCasaValoresPermitidoArt59LMV false false false true true = true ∧
    actoCasaValoresPermitidoArt59LMV false false false true false = false ∧
    habilitadoBancaInversionArt59_1LMV true = true ∧
    ejercicioExclusivoBancaInversionAutorizadoArt59_2LMV true = true ∧
    habilitadoMarketMakerArt59_3LMV false true = true ∧
    estructuracionBancaInversionCumpleArt59_4LMV true true true = true := by
  decide

end LeyesEc.Fase7B.NivelA.COMF.Bloque06
