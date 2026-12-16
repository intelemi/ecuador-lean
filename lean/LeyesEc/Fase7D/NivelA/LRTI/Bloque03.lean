import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LRTI.Bloque03

Formalización granular integral de las 75 unidades del Bloque03 de la
**Ley de Régimen Tributario Interno (LRTI)**
(`ley-de-regimen-tributario-interno`, Art. 89 innum. 8 hasta Disposición Final Única):
- Régimen hidrocarburífero y minero: contratistas de prestación de servicios (Art. 90), economía
  mixta (Art. 96), obras y servicios específicos (Art. 97) y retención minera hasta 10 % (Art. 97 innum. 1)
- Régimen RIMPE (Emprendedores y Negocios Populares): umbrales USD 20.000 / USD 300.000,
  exclusiones, permanencia 3 años, tablas progresivas exactas en centavos, deberes formales,
  pago en junio, IVA 0 % negocios populares y retenciones (Arts. 97.1–97.10)
- Disposiciones generales, sanciones y control tributario: sociedad (Art. 98), multas por declaración
  tardía (3 % / 0,1 % / +20 %, Art. 100), sustitutivas (1 y 6 años, Art. 101), bancarización > USD 500
  (Art. 103), no entrega de comprobantes 1–30 SBU (Art. 103 innum. 1), fiscalización 5 % (Art. 105),
  activos en el exterior 0,5 % tope 2.075 SBU (Art. 105 innum. 1), entrega de información 10 días /
  10–500 SBU (Art. 106), diferencias 20/10 días (Arts. 107a–107d), sanciones a funcionarios SRI
  USD 23,68–473,68 (Art. 111), mora recaudación IFI 1x/2x (Art. 113) y control ICE/alcoholes (Arts. 117–122)
- Disposición General Única (5 reglas innumeradas, tope reducción 50 %) y Disposiciones Transitorias
  (dividendos fomento 25 %/36 %, Texaco/City 87,31 %, cesiones 86 %, rebaja 2026–2029, chatarrización,
  devolución IVA sector público 30 días / 6 meses, cupos alcohol 30 días y AGIP Oil 44,4 %).
- Unidades con `estado = "derogado"` o `"inconstitucional"` clasificadas honestamente como `.no_operativa`.

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LRTI.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-regimen-tributario-interno"
def codigoPadre : String := "LRTI"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-89-innum-8", "art-89-innum-9", "art-89-innum-10", "art-89-innum-11"
  , "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97"
  , "art-97-innum-1", "art-97-innum-2", "art-97-1", "art-97-2", "art-97-3", "art-97-4"
  , "art-97-5", "art-97-6", "art-97-7", "art-97-8", "art-97-9", "art-97-10"
  , "art-98", "art-98-innum-1", "art-98-innum-2", "art-99", "art-100", "art-101"
  , "art-102", "art-103", "art-103-innum-1", "art-104", "art-105", "art-105-innum-1"
  , "art-106", "art-107", "art-107-a", "art-107-b", "art-107-c", "art-107-d"
  , "art-108", "art-109", "art-110", "art-111", "art-112", "art-113", "art-114"
  , "art-115", "art-116", "art-117", "art-118", "art-119", "art-120", "art-120-innum-1"
  , "art-121", "art-122", "disposicion-general-unica"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-primera-2", "disposicion-transitoria-tercera-2"
  , "disposicion-transitoria-cuarta-2", "disposicion-transitoria-segunda-2"
  , "disposicion-transitoria-quinta-2", "disposicion-final-unica"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive CategoriaRIMPEArt97_1 where
  | negocioPopular
  | emprendedor
  | fueraDeRIMPE
  deriving DecidableEq, Repr, BEq

inductive ActividadRIMPEArt97_4 where
  | permitidaGeneral
  | articulos28y29LRTI
  | serviciosProfesionalesOExcluidos
  | regimenEspecialIR
  | sectorEstrategicoOFinanciero
  | bienesOServiciosICE
  | artesanoCalificado
  | inversionExtranjeraOAPP
  | dividendosORendimientosFinancieros
  deriving DecidableEq, Repr, BEq

inductive FormaSociedadTributariaArt98 where
  | personaJuridica
  | sociedadDeHecho
  | fideicomisoMercantil
  | patrimonioAutonomoPrivado
  | patrimonioAutonomoEstatalBeneficiarioEstatal
  | consorcioDeEmpresas
  | tenedoraConsolidadora
  | fondoInversionOUnidadEconomica
  deriving DecidableEq, Repr, BEq

structure CriteriosExportadorHabitualArt98Innum1 where
  cumpleNumeroExportacionesReglamento : Bool
  cumplePorcentajeVentasReglamento : Bool
  deriving DecidableEq, Repr, BEq

structure CriterioMIPYMEArt98Innum2 where
  evaluaVentasOIngresosBrutosAnuales : Bool
  cumpleCriteriosReglamentarios : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 90 LRTI: contratistas de prestación de servicios hidrocarburíferos pagan IR conforme
    la Ley; no aplica reducción por reinversión; deducen financiamiento y transporte sobre
    barriles efectivamente transportados o compra de capacidad reservada. -/
def tributacionContratistaHidrocarburosArt90
    (aplicaReduccionReinversion transporteSobreBarrilesOCapacidad : Bool) : Bool :=
  !aplicaReduccionReinversion && transporteSobreBarrilesOCapacidad

/-- Art. 96 LRTI: compañías de economía mixta del Art. 18 Ley de Hidrocarburos pagan IR conforme LRTI. -/
def pagaIRRegimenGeneralEconomiaMixtaArt96 (esMixtaHidrocarburos pagaConformeLRTI : Bool) : Bool :=
  !esMixtaHidrocarburos || pagaConformeLRTI

/-- Art. 97 LRTI: contratistas de obras y servicios específicos del Art. 17 Ley de Hidrocarburos
    pagan IR conforme esta Ley. -/
def pagaIRContratistaObrasEspecificasArt97 (esContratistaObrasHidrocarburos pagaConformeLRTI : Bool) : Bool :=
  !esContratistaObrasHidrocarburos || pagaConformeLRTI

/-- Art. 97 innum. 1 LRTI: retención en la fuente en producción y/o comercialización de minerales
    hasta un máximo de 10 % (1000 bps) del monto bruto; a cargo del vendedor; no aplica a Grandes
    Contribuyentes. -/
def topeRetencionMineraBpsArt97Innum1 : PuntosBase := ⟨1000⟩

def retencionMineraValidaArt97Innum1
    (esGranContribuyente vendedorRetieneYDeclara : Bool) (tasaBps : PuntosBase) : Bool :=
  if esGranContribuyente then decide (tasaBps.valor == 0)
  else vendedorRetieneYDeclara && decide (tasaBps.valor ≤ topeRetencionMineraBpsArt97Innum1.valor)

def calcularRetencionMineraCentavosArt97Innum1
    (esGranContribuyente : Bool) (montoBrutoCentavos : CentavosUSD) (tasaBps : PuntosBase) : CentavosUSD :=
  if esGranContribuyente || tasaBps.valor > topeRetencionMineraBpsArt97Innum1.valor then ⟨0⟩
  else ⟨aplicarPuntosBase montoBrutoCentavos.valor tasaBps⟩

/-- Art. 97.3 LRTI: sujetos al RIMPE hasta US$ 300.000,00 (`30000000` centavos) de ingresos brutos;
    negocios populares son personas naturales hasta US$ 20.000,00 (`2000000` centavos); los demás
    sujetos dentro del tope son emprendedores. -/
def topeIngresosRIMPECentavosArt97_3 : CentavosUSD := ⟨30000000⟩
def topeNegocioPopularCentavosArt97_3 : CentavosUSD := ⟨2000000⟩

def ingresosBrutosRIMPECentavosArt97_3
    (ingresosGravadosCentavos descuentosYDevolucionesCentavos sueldosIESSAlDiaCentavos : CentavosUSD)
    (esNegocioPopular cumpleIESSAlDia : Bool) : CentavosUSD :=
  let base := ingresosGravadosCentavos.valor - descuentosYDevolucionesCentavos.valor
  if esNegocioPopular && cumpleIESSAlDia then ⟨base - sueldosIESSAlDiaCentavos.valor⟩
  else ⟨base⟩

def clasificarCategoriaRIMPEArt97_3
    (esPersonaNatural : Bool) (ingresosBrutosCentavos : CentavosUSD) : CategoriaRIMPEArt97_1 :=
  if ingresosBrutosCentavos.valor > topeIngresosRIMPECentavosArt97_3.valor then .fueraDeRIMPE
  else if esPersonaNatural && ingresosBrutosCentavos.valor ≤ topeNegocioPopularCentavosArt97_3.valor then
    .negocioPopular
  else .emprendedor

/-- Art. 97.4 LRTI: causales de exclusión del RIMPE; la percepción de dividendos, enajenación de
    derechos representativos de capital o rendimientos financieros no excluye del régimen. -/
def actividadCompatibleRIMPEArt97_4 (act : ActividadRIMPEArt97_4) : Bool :=
  match act with
  | .permitidaGeneral => true
  | .dividendosORendimientosFinancieros => true
  | _ => false

/-- Art. 97.5 LRTI: aplicación obligatoria por plazo perentorio de 3 años desde primera declaración
    mientras no supere US$ 300.000; negocios populares se mantienen mientras conserven condición;
    quien fue excluido no puede reingresar. -/
def plazoObligatorioRIMPEAniosArt97_5 : Anios := ⟨3⟩

def permanenciaRIMPEValidaArt97_5
    (esNegocioPopular fueExcluidoPreviamente : Bool)
    (aniosDesdePrimeraDeclaracion : Anios) (ingresosBrutosCentavos : CentavosUSD) : Bool :=
  if fueExcluidoPreviamente || ingresosBrutosCentavos.valor > topeIngresosRIMPECentavosArt97_3.valor then
    false
  else if esNegocioPopular then
    decide (ingresosBrutosCentavos.valor ≤ topeNegocioPopularCentavosArt97_3.valor)
  else
    decide (aniosDesdePrimeraDeclaracion.valor ≥ 1 &&
            aniosDesdePrimeraDeclaracion.valor ≤ plazoObligatorioRIMPEAniosArt97_5.valor)

/-- Art. 97.6 LRTI: tablas progresivas RIMPE (Negocios Populares y Emprendedores) en centavos exactos;
    si supera US$ 300.000,00 devuelve `none` (debe liquidar en régimen general). -/
def topeTramo1RIMPECentavosArt97_6 : CentavosUSD := ⟨250000⟩
def topeTramo2RIMPECentavosArt97_6 : CentavosUSD := ⟨500000⟩
def topeTramo3RIMPECentavosArt97_6 : CentavosUSD := ⟨1000000⟩
def topeTramo4RIMPECentavosArt97_6 : CentavosUSD := ⟨1500000⟩
def topeTramo6RIMPECentavosArt97_6 : CentavosUSD := ⟨5000000⟩
def topeTramo7RIMPECentavosArt97_6 : CentavosUSD := ⟨7500000⟩
def topeTramo8RIMPECentavosArt97_6 : CentavosUSD := ⟨10000000⟩
def topeTramo9RIMPECentavosArt97_6 : CentavosUSD := ⟨20000000⟩

def impuestoRIMPECentavosArt97_6 (ingresosBrutosCentavos : CentavosUSD) : Option CentavosUSD :=
  let b := ingresosBrutosCentavos.valor
  if b ≤ topeTramo1RIMPECentavosArt97_6.valor then some ⟨0⟩
  else if b ≤ topeTramo2RIMPECentavosArt97_6.valor then some ⟨500⟩
  else if b ≤ topeTramo3RIMPECentavosArt97_6.valor then some ⟨1500⟩
  else if b ≤ topeTramo4RIMPECentavosArt97_6.valor then some ⟨3500⟩
  else if b ≤ topeNegocioPopularCentavosArt97_3.valor then some ⟨6000⟩
  else if b ≤ topeTramo6RIMPECentavosArt97_6.valor then
    some ⟨6000 + aplicarPuntosBase (b - topeNegocioPopularCentavosArt97_3.valor) ⟨100⟩⟩
  else if b ≤ topeTramo7RIMPECentavosArt97_6.valor then
    some ⟨36000 + aplicarPuntosBase (b - topeTramo6RIMPECentavosArt97_6.valor) ⟨125⟩⟩
  else if b ≤ topeTramo8RIMPECentavosArt97_6.valor then
    some ⟨67250 + aplicarPuntosBase (b - topeTramo7RIMPECentavosArt97_6.valor) ⟨150⟩⟩
  else if b ≤ topeTramo9RIMPECentavosArt97_6.valor then
    some ⟨104750 + aplicarPuntosBase (b - topeTramo8RIMPECentavosArt97_6.valor) ⟨175⟩⟩
  else if b ≤ topeIngresosRIMPECentavosArt97_3.valor then
    some ⟨279752 + aplicarPuntosBase (b - topeTramo9RIMPECentavosArt97_6.valor) ⟨200⟩⟩
  else none

/-- Art. 97.7 LRTI: deberes formales RIMPE (registros/contabilidad, comprobantes de venta,
    no obligación general de retención salvo Art. 92.2 RALRTI). -/
def deberesFormalesRIMPECumplidosArt97_7
    (cat : CategoriaRIMPEArt97_1)
    (llevaRegistrosOContabilidad emiteComprobantes notaVentaONacional : Bool) : Bool :=
  match cat with
  | .negocioPopular => llevaRegistrosOContabilidad && (emiteComprobantes || notaVentaONacional)
  | .emprendedor => llevaRegistrosOContabilidad && emiteComprobantes
  | .fueraDeRIMPE => false

/-- Art. 97.8 LRTI: liquidación y pago anual del IR RIMPE hasta el mes de junio (mes 6). -/
def mesLimitePagoRIMPEArt97_8 : Meses := ⟨6⟩

def pagoRIMPEEnPlazoArt97_8 (mesPago : Meses) : Bool :=
  decide (mesPago.valor ≥ 1 && mesPago.valor ≤ mesLimitePagoRIMPEArt97_8.valor)

/-- Art. 97.9 LRTI: negocios populares aplican tarifa 0 % IVA y no presentan declaraciones de IVA;
    emprendedores aplican la tarifa de IVA correspondiente y declaran. -/
def tarifaIVARIMPEBpsArt97_9 (cat : CategoriaRIMPEArt97_1) (tarifaGeneralBps : PuntosBase) : PuntosBase :=
  match cat with
  | .negocioPopular => ⟨0⟩
  | .emprendedor => tarifaGeneralBps
  | .fueraDeRIMPE => tarifaGeneralBps

def debePresentarDeclaracionIVAArt97_9 (cat : CategoriaRIMPEArt97_1) : Bool :=
  match cat with
  | .negocioPopular => false
  | .emprendedor => true
  | .fueraDeRIMPE => true

/-- Art. 97.10 LRTI: pagos a negocios populares no están sujetos a retención en la fuente de IR;
    pagos a emprendedores sí están sujetos a retención IR e IVA. -/
def sujetoARetencionFuenteIRArt97_10 (cat : CategoriaRIMPEArt97_1) : Bool :=
  match cat with
  | .negocioPopular => false
  | .emprendedor => true
  | .fueraDeRIMPE => true

/-- Art. 98 LRTI: alcance del concepto tributario de sociedad (incluye patrimonios independientes
    salvo los constituidos por Instituciones del Estado con beneficiarias estatales). -/
def calificaComoSociedadTributariaArt98 (f : FormaSociedadTributariaArt98) : Bool :=
  match f with
  | .patrimonioAutonomoEstatalBeneficiarioEstatal => false
  | _ => true

/-- Art. 98 innum. 1 LRTI: criterios legales habilitantes para definir exportador habitual. -/
def esExportadorHabitualArt98Innum1 (c : CriteriosExportadorHabitualArt98Innum1) : Bool :=
  c.cumpleNumeroExportacionesReglamento && c.cumplePorcentajeVentasReglamento

/-- Art. 98 innum. 2 LRTI: criterio base obligatorio de ventas o ingresos brutos anuales para
    clasificación tributaria de MIPYMES. -/
def clasificacionMIPYMEValidaArt98Innum2 (c : CriterioMIPYMEArt98Innum2) : Bool :=
  c.evaluaVentasOIngresosBrutosAnuales && c.cumpleCriteriosReglamentarios

/-- Art. 100 LRTI: multa por presentación tardía de declaraciones:
    - Con impuesto causado (o neto IVA): 3 % (300 bps) por mes o fracción, tope 100 % (10000 bps).
    - Sin impuesto a cargo: 0,1 % (10 bps) de ventas o ingresos brutos por mes o fracción, tope 5 % (500 bps).
    - Si la cobra el SRI por incumplimiento de autoliquidación: +20 % (2000 bps). -/
def tasaMultaMensualImpuestoBpsArt100 : PuntosBase := ⟨300⟩
def topeMultaImpuestoBpsArt100 : PuntosBase := ⟨10000⟩
def tasaMultaMensualSinImpuestoBpsArt100 : PuntosBase := ⟨10⟩
def topeMultaSinImpuestoBpsArt100 : PuntosBase := ⟨500⟩
def recargoCobroSRIBpsArt100 : PuntosBase := ⟨2000⟩

def calcularMultaDeclaracionTardiaCentavosArt100
    (impuestoCausadoONetoCentavos ventasOIngresosCentavos : CentavosUSD)
    (mesesOFraccionRetraso : Meses) (cobradoPorSRI : Bool) : CentavosUSD :=
  let base :=
    if impuestoCausadoONetoCentavos.valor > 0 then
      let tasaTotal : PuntosBase :=
        ⟨Nat.min (mesesOFraccionRetraso.valor * tasaMultaMensualImpuestoBpsArt100.valor)
                 topeMultaImpuestoBpsArt100.valor⟩
      aplicarPuntosBase impuestoCausadoONetoCentavos.valor tasaTotal
    else
      let tasaTotal : PuntosBase :=
        ⟨Nat.min (mesesOFraccionRetraso.valor * tasaMultaMensualSinImpuestoBpsArt100.valor)
                 topeMultaSinImpuestoBpsArt100.valor⟩
      aplicarPuntosBase ventasOIngresosCentavos.valor tasaTotal
  if cobradoPorSRI then ⟨base + aplicarPuntosBase base recargoCobroSRIBpsArt100⟩
  else ⟨base⟩

/-- Art. 101 LRTI: admisibilidad de declaraciones sustitutivas (mayor valor antes de determinación;
    sin modificación o a favor dentro de 1 año sin error notificado; por proceso de control dentro de
    6 años solo sobre rubros requeridos) y límites de reserva tributaria. -/
def plazoSustitutivaOrdinariaAniosArt101 : Anios := ⟨1⟩
def plazoSustitutivaControlAniosArt101 : Anios := ⟨6⟩

def declaracionSustitutivaAdmisibleArt101
    (implicaMayorValorAPagar inicioDeterminacion errorPreviamenteNotificado
     requeridaPorControl soloRubrosRequeridos : Bool)
    (aniosDesdePresentacion : Anios) : Bool :=
  if implicaMayorValorAPagar then !inicioDeterminacion
  else if requeridaPorControl then
    soloRubrosRequeridos && decide (aniosDesdePresentacion.valor ≤ plazoSustitutivaControlAniosArt101.valor)
  else
    !errorPreviamenteNotificado &&
    decide (aniosDesdePresentacion.valor ≤ plazoSustitutivaOrdinariaAniosArt101.valor)

def informacionSujetaAReservaArt101
    (operacionesParaisoFiscalOPlanifAgresiva actoDeterminacionOLiquidacion : Bool) : Bool :=
  !operacionesParaisoFiscalOPlanifAgresiva && !actoDeterminacionOLiquidacion

/-- Art. 103 LRTI: obligación de comprobantes de venta, consulta en medios SRI y bancarización
    obligatoria para operaciones superiores a US$ 500,00 (`50000` centavos) para deducibilidad IR
    y crédito tributario IVA. -/
def umbralBancarizacionCentavosArt103 : CentavosUSD := ⟨50000⟩

def deducibleYCreditoTributarioValidoArt103
    (montoOperacionCentavos : CentavosUSD)
    (comprobanteValidoEnSRI pagoPorSistemaFinanciero : Bool) : Bool :=
  if !comprobanteValidoEnSRI then false
  else if montoOperacionCentavos.valor > umbralBancarizacionCentavosArt103.valor then
    pagoPorSistemaFinanciero
  else true

/-- Art. 103 innum. 1 LRTI: sanción de multa de 1 a 30 RBU por no entregar o no transmitir
    comprobantes de venta electrónicos. -/
def multaMinComprobantesSBUArt103Innum1 : SBU := ⟨1⟩
def multaMaxComprobantesSBUArt103Innum1 : SBU := ⟨30⟩

def multaNoEntregaComprobantesValidaArt103Innum1 (multaSBU : SBU) : Bool :=
  decide (multaSBU.cantidad ≥ multaMinComprobantesSBUArt103Innum1.cantidad &&
          multaSBU.cantidad ≤ multaMaxComprobantesSBUArt103Innum1.cantidad)

/-- Art. 104 LRTI: entrega obligatoria de comprobantes de retención en formularios reglamentarios. -/
def entregaComprobanteRetencionValidaArt104 (esAgenteRetencion entregoFormularioReglamentario : Bool) : Bool :=
  !esAgenteRetencion || entregoFormularioReglamentario

/-- Art. 105 LRTI: multa del 5 % (500 bps) mensual sobre impuestos causados cuando en actos de
    determinación se comprueba falta de declaración. -/
def tasaMultaFiscalizacionMensualBpsArt105 : PuntosBase := ⟨500⟩

def calcularMultaDeterminacionSinDeclaracionCentavosArt105
    (impuestoCausadoCentavos : CentavosUSD) (mesesRetraso : Meses) : CentavosUSD :=
  ⟨aplicarPuntosBase impuestoCausadoCentavos.valor
     ⟨mesesRetraso.valor * tasaMultaFiscalizacionMensualBpsArt105.valor⟩⟩

/-- Art. 105 innum. 1 LRTI: multa por omitir declaración patrimonial o activos en el exterior:
    0,5 % (50 bps) del valor total no reportado, tope máximo 2.075 SBU; reducida a la mitad (50 %)
    si se presenta extemporáneamente antes de notificación de infracción. -/
def tasaMultaActivosExteriorBpsArt105Innum1 : PuntosBase := ⟨50⟩
def topeMultaActivosExteriorSBUArt105Innum1 : SBU := ⟨2075⟩

def calcularMultaActivosExteriorCentavosArt105Innum1
    (valorActivosExteriorCentavos sbuCentavos : CentavosUSD)
    (presentadaAntesNotificacion : Bool) : CentavosUSD :=
  let multaBase := aplicarPuntosBase valorActivosExteriorCentavos.valor tasaMultaActivosExteriorBpsArt105Innum1
  let multaCalculada := if presentadaAntesNotificacion then multaBase / 2 else multaBase
  let tope := topeMultaActivosExteriorSBUArt105Innum1.cantidad * sbuCentavos.valor
  ⟨Nat.min multaCalculada tope⟩

/-- Art. 106 LRTI: plazo mínimo de 10 días hábiles para entrega de información al SRI; multas de
    hasta 10 RBU para sujetos generales y de 100 a 500 RBU para entidades financieras por cada
    requerimiento; no oponibilidad de reserva ni sigilo al SRI. -/
def plazoMinimoEntregaInfoDiasArt106 : Dias := ⟨10⟩
def multaMaxContribuyenteInfoSBUArt106 : SBU := ⟨10⟩
def multaMinIFISBUArt106 : SBU := ⟨100⟩
def multaMaxIFISBUArt106 : SBU := ⟨500⟩

def requerimientoInfoSRIValidoArt106 (diasConcedidos : Dias) : Bool :=
  decide (diasConcedidos.valor ≥ plazoMinimoEntregaInfoDiasArt106.valor)

def multaIncumplimientoInfoValidaArt106 (esInstitucionFinanciera : Bool) (multaSBU : SBU) : Bool :=
  if esInstitucionFinanciera then
    decide (multaSBU.cantidad ≥ multaMinIFISBUArt106.cantidad &&
            multaSBU.cantidad ≤ multaMaxIFISBUArt106.cantidad)
  else
    decide (multaSBU.cantidad ≤ multaMaxContribuyenteInfoSBUArt106.cantidad)

/-- Art. 107 LRTI: declaración o liquidación del sujeto pasivo es documento suficiente para
    iniciar la acción coactiva. -/
def habilitaAccionCoactivaArt107 (declaracionOLiquidacionPresentada : Bool) : Bool :=
  declaracionOLiquidacionPresentada

/-- Art. 107a LRTI: plazo no mayor a 20 días desde el día siguiente a la notificación para presentar
    declaración sustitutiva y cancelar diferencias detectadas en declaraciones propias. -/
def plazoConminacionDiferenciasDiasArt107a : Dias := ⟨20⟩

def sustitutivaDiferenciasEnPlazoArt107a (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ plazoConminacionDiferenciasDiasArt107a.valor)

/-- Art. 107b LRTI: emisión de Liquidación de Pago o Resolución de Aplicación de Diferencias si no
    se presentó sustitutiva dentro del plazo del Art. 107a. -/
def procedeLiquidacionDiferenciasArt107b (diasDesdeNotificacion : Dias) (presentoSustitutiva : Bool) : Bool :=
  !presentoSustitutiva && decide (diasDesdeNotificacion.valor > plazoConminacionDiferenciasDiasArt107a.valor)

/-- Art. 107c LRTI: cruce de información: conminación de hasta 20 días para sustitutiva; vencido
    sin presentación, procede Liquidación de Pago / Resolución de Diferencias y cobro inmediato. -/
def plazoConminacionCruceDiasArt107c : Dias := ⟨20⟩

def procedeCobroPorCruceDiferenciasArt107c (diasDesdeConminacion : Dias) (presentoSustitutiva : Bool) : Bool :=
  !presentoSustitutiva && decide (diasDesdeConminacion.valor > plazoConminacionCruceDiasArt107c.valor)

/-- Art. 107d LRTI: inconsistencias sin diferencias a favor del fisco: plazo de 10 días para
    declaración o anexo sustitutivo; incumplimiento constituye contravención sancionable. -/
def plazoCorreccionInconsistenciasDiasArt107d : Dias := ⟨10⟩

def correccionInconsistenciaEnPlazoArt107d (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ plazoCorreccionInconsistenciasDiasArt107d.valor)

/-- Art. 108 LRTI: acción pública para denunciar no emisión de comprobantes de venta o actos
    ilícitos de funcionarios tributarios o aduaneros. -/
def procedeAccionPublicaTributariaArt108 (faltaComprobanteOActoIlicitoFuncionario : Bool) : Bool :=
  faltaComprobanteOActoIlicitoFuncionario

/-- Art. 110 LRTI: pago fuera de plazo exige autoliquidar intereses de mora sin resolución previa;
    permite solicitar facilidades de pago conforme Código Tributario. -/
def pagoAtrasadoValidoArt110 (autoliquidaInteresesMora solicitaFacilidades : Bool) : Bool :=
  autoliquidaInteresesMora || solicitaFacilidades

/-- Art. 111 LRTI: multa administrativa a funcionarios SRI de US$ 23,68 (`2368` centavos) a
    US$ 473,68 (`47368` centavos); al doble en reincidencia. -/
def multaMinFuncionarioSRICentavosArt111 : CentavosUSD := ⟨2368⟩
def multaMaxFuncionarioSRICentavosArt111 : CentavosUSD := ⟨47368⟩

def multaFuncionarioSRIValidaArt111 (esReincidencia : Bool) (multaCentavos : CentavosUSD) : Bool :=
  let factor := if esReincidencia then 2 else 1
  decide (multaCentavos.valor ≥ factor * multaMinFuncionarioSRICentavosArt111.valor &&
          multaCentavos.valor ≤ factor * multaMaxFuncionarioSRICentavosArt111.valor)

/-- Art. 112 LRTI: recaudación por instituciones financieras con convenio, o sin convenio cuando
    exista una sola agencia o sucursal bancaria en la localidad. -/
def entidadObligadaRecaudarTributosArt112 (tieneConvenioSRI esUnicaAgenciaLocalidad : Bool) : Bool :=
  tieneConvenioSRI || esUnicaAgenciaLocalidad

/-- Art. 113 LRTI: mora de instituciones financieras recaudadoras: factor `1` de tasa de mora
    por consignación tardía; factor `2` (doble) cuando el valor informado sea inferior al pagado. -/
def multiplicadorInteresMoraIFIArt113
    (consignoEnPlazo valorInformadoInferiorAlComprobante : Bool) : Nat :=
  if consignoEnPlazo && !valorInformadoInferiorAlComprobante then 0
  else if valorInformadoInferiorAlComprobante then 2
  else 1

/-- Art. 114 LRTI: terminación unilateral del convenio de recaudación con IFI por incumplimiento. -/
def terminacionUnilateralConvenioIFIArt114 (incumplioObligaciones : Bool) : Bool :=
  incumplioObligaciones

/-- Art. 115 LRTI: facultad del Ministro de Economía y Finanzas para fijar valor de especies fiscales. -/
def fijacionEspeciesFiscalesValidaArt115 (fijadoPorMinistroFinanzas : Bool) : Bool :=
  fijadoPorMinistroFinanzas

/-- Art. 116 LRTI: tasas de marcación, trazabilidad y rastreo fijadas mediante acto normativo SRI. -/
def tasaTrazabilidadProductosValidaArt116 (actoNormativoSRI : Bool) : Bool :=
  actoNormativoSRI

/-- Art. 117 LRTI: aguardiente de caña u otros destinado únicamente a materia prima de alcoholes
    o bebidas alcohólicas bajo normas y certificados INEN. -/
def usoAguardientePermitidoArt117 (materiaPrimaAlcoholOBebidas cumpleNormasYCertificadoINEN : Bool) : Bool :=
  materiaPrimaAlcoholOBebidas && cumpleNormasYCertificadoINEN

/-- Art. 119 LRTI: prohibición de vender residuos de destilación para consumo humano o contaminar;
    comercialización para uso industrial solo con autorización INEN. -/
def comercializacionSubproductosAlcoholPermitidaArt119
    (paraConsumoHumano contaminaAmbiente autorizadoUsoIndustrialINEN : Bool) : Bool :=
  !paraConsumoHumano && !contaminaAmbiente && autorizadoUsoIndustrialINEN

/-- Art. 120 LRTI: mercaderías ICE entregadas a consignación requieren pago previo de IVA e ICE
    para salir de recintos fabriles. -/
def salidaRecintoFabrilConsignacionICEArt120 (ivaPagado icePagado : Bool) : Bool :=
  ivaPagado && icePagado

/-- Art. 122 LRTI: compensación a entidades seccionales y universidades por derogatorias del Art. 121
    con cargo al PGE o FODESEC. -/
def compensacionDerogatoriasProcedeArt122 (esBeneficiariaAfectada cargoPGEOFODESEC : Bool) : Bool :=
  !esBeneficiariaAfectada || cargoPGEOFODESEC

/-- Disposición General Única (5 innumeradas): exención de marcación a cerveza artesanal y tope
    de reducción de hasta 50 % (5000 bps) en impuesto único agropecuario por emergencia declarada. -/
def maxReduccionEmergenciaAgroBpsDG : PuntosBase := ⟨5000⟩

def cervezaArtesanalExentaMarcacionDG (esProductorCervezaArtesanal : Bool) : Bool :=
  esProductorCervezaArtesanal

def reduccionImpuestoUnicoEmergenciaValidaDG
    (decretoEmergencia peticionAgraria informeSRI dictamenFinanzas : Bool)
    (reduccionBps : PuntosBase) : Bool :=
  decretoEmergencia && peticionAgraria && informeSRI && dictamenFinanzas &&
  decide (reduccionBps.valor ≤ maxReduccionEmergenciaAgroBpsDG.valor)

/-- Disposición Transitoria Primera LRTI: dividendos de utilidades exoneradas por leyes de fomento:
    exentos mientras retenidos/capitalizados; 25 % (2500 bps) residentes/domiciliados en Ecuador;
    36 % (3600 bps) no residentes/no domiciliados. -/
def tarifaDividendoFomentoResidenteBpsDT1 : PuntosBase := ⟨2500⟩
def tarifaDividendoFomentoNoResidenteBpsDT1 : PuntosBase := ⟨3600⟩

def tarifaDividendoFomentoBpsDT1 (repartidoOAcreditado esResidenteODomiciliadoEc : Bool) : PuntosBase :=
  if !repartidoOAcreditado then ⟨0⟩
  else if esResidenteODomiciliadoEc then tarifaDividendoFomentoResidenteBpsDT1
  else tarifaDividendoFomentoNoResidenteBpsDT1

/-- Disposición Transitoria Tercera LRTI: desde 1994 quedan eliminadas las exenciones y beneficios
    de impuesto a la renta previstos en leyes de fomento anteriores. -/
def anioEliminacionExencionesFomentoDT3 : Anios := ⟨1994⟩

def exencionLeyFomentoVigenteDT3 (anioFiscal : Anios) : Bool :=
  decide (anioFiscal.valor < anioEliminacionExencionesFomentoDT3.valor)

/-- Disposición Transitoria Quinta LRTI: impuesto unificado a la renta del 87,31 % (8731 bps) para
    las compañías Texaco Petroleum Co. y City Investing Co. -/
def tarifaUnificadaTexacoCityBpsDT5 : PuntosBase := ⟨8731⟩

def impuestoUnificadoTexacoCityCentavosDT5 (baseCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase baseCentavos.valor tarifaUnificadaTexacoCityBpsDT5⟩

/-- Disposición Transitoria Sexta LRTI: impuesto único y definitivo del 86 % (8600 bps) sobre
    rentas por cesiones o transferencias de concesiones hidrocarburíferas. -/
def tarifaCesionConcesionHidrocarburosBpsDT6 : PuntosBase := ⟨8600⟩

def impuestoCesionConcesionCentavosDT6 (rentaCesionCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase rentaCesionCentavos.valor tarifaCesionConcesionHidrocarburosBpsDT6⟩

/-- Disposición Transitoria Novena LRTI: hasta 31-dic-2009 retención 5 % (500 bps) en créditos
    externos hasta tasa máxima referencial BCE (25 % = 2500 bps sobre el exceso); IFI nacionales
    0 % hasta tasa máxima BCE. -/
def fechaFinTransitoriaCreditosExternosDT9 : FechaCalendario := ⟨2009, 12, 31⟩
def retencionCreditoExternoGeneralBpsDT9 : PuntosBase := ⟨500⟩
def retencionExcesoTasaBCEBpsDT9 : PuntosBase := ⟨2500⟩

def tarifaRetencionCreditoExternoBpsDT9
    (fechaPago : FechaCalendario) (esIFINacional enParaisoFiscal excedeTasaMaxBCE : Bool) : PuntosBase :=
  if !fechaLe fechaPago fechaFinTransitoriaCreditosExternosDT9 || enParaisoFiscal then
    retencionExcesoTasaBCEBpsDT9
  else if excedeTasaMaxBCE then retencionExcesoTasaBCEBpsDT9
  else if esIFINacional then ⟨0⟩
  else retencionCreditoExternoGeneralBpsDT9

/-- Disposición Transitoria Décima LRTI: rebaja temporal aplicable a períodos fiscales 2026–2029. -/
def anioInicioRebajaTemporalDT10 : Anios := ⟨2026⟩
def anioFinRebajaTemporalDT10 : Anios := ⟨2029⟩

def rebajaTemporalAplicableDT10 (anioFiscal : Anios) : Bool :=
  decide (anioFiscal.valor ≥ anioInicioRebajaTemporalDT10.valor &&
          anioFiscal.valor ≤ anioFinRebajaTemporalDT10.valor)

/-- Disposición Transitoria Tercera-2 LRTI: chatarrización sin pago previo del impuesto ambiental
    vehicular; extinción de obligaciones al culminar chatarrización e importación de 1 vehículo
    eléctrico nuevo libre de arancel. -/
def beneficioChatarrizacionValidoDT3_2
    (culminoChatarrizacion vehiculosElectricosImportados : Nat) : Bool :=
  culminoChatarrizacion == 1 && decide (vehiculosElectricosImportados ≤ 1)

/-- Disposición Transitoria Cuarta-2 LRTI: devolución/asignación de IVA a sector público y
    universidades: SRI compensa y notifica en máximo 30 días; MEF asigna en máximo 6 meses. -/
def plazoNotificacionSRIIVAPublicoDiasDT4_2 : Dias := ⟨30⟩
def plazoAsignacionMEFIVAPublicoMesesDT4_2 : Meses := ⟨6⟩

def asignacionIVAPublicoEnPlazoDT4_2 (diasSRI : Dias) (mesesMEF : Meses) : Bool :=
  decide (diasSRI.valor ≤ plazoNotificacionSRIIVAPublicoDiasDT4_2.valor &&
          mesesMEF.valor ≤ plazoAsignacionMEFIVAPublicoMesesDT4_2.valor)

/-- Disposición Transitoria Segunda-2 LRTI: plazo de 30 días para que el SRI implemente cupos de
    alcohol en actividades exentas del Art. 77. -/
def plazoCuposAlcoholDiasDT2_2 : Dias := ⟨30⟩

def implementacionCuposAlcoholEnPlazoDT2_2 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoCuposAlcoholDiasDT2_2.valor)

/-- Disposición Transitoria Quinta-2 LRTI: mientras no se renegocie el contrato del Bloque 10,
    impuesto mínimo del 44,4 % (4440 bps) del IR. -/
def tarifaMinimaBloque10BpsDT5_2 : PuntosBase := ⟨4440⟩

def impuestoMinimoBloque10CentavosDT5_2
    (contratoRenegociado : Bool) (baseCentavos : CentavosUSD) : CentavosUSD :=
  if contratoRenegociado then ⟨0⟩
  else ⟨aplicarPuntosBase baseCentavos.valor tarifaMinimaBloque10BpsDT5_2⟩

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque03 (75/75 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-89-innum-8", categoria := .no_operativa, resumen := "Artículo innumerado declarado inconstitucional sin vigencia operativa.", funcionesAsociadas := [] }
  , { unidadId := "art-89-innum-9", categoria := .no_operativa, resumen := "Artículo innumerado declarado inconstitucional sin vigencia operativa.", funcionesAsociadas := [] }
  , { unidadId := "art-89-innum-10", categoria := .no_operativa, resumen := "Artículo innumerado declarado inconstitucional sin vigencia operativa.", funcionesAsociadas := [] }
  , { unidadId := "art-89-innum-11", categoria := .no_operativa, resumen := "Artículo innumerado declarado inconstitucional sin vigencia operativa.", funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "IR de contratistas de servicios hidrocarburíferos sin reducción por reinversión y límites de deducibilidad.", funcionesAsociadas := ["tributacionContratistaHidrocarburosArt90"] }
  , { unidadId := "art-91", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-92", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-93", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-95", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Sujeción de compañías de economía mixta de hidrocarburos al IR de la LRTI.", funcionesAsociadas := ["pagaIRRegimenGeneralEconomiaMixtaArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Sujeción de contratistas de obras y servicios específicos de hidrocarburos al IR de la LRTI.", funcionesAsociadas := ["pagaIRContratistaObrasEspecificasArt97"] }
  , { unidadId := "art-97-innum-1", categoria := .regla_derrotable, resumen := "Retención en la fuente minera hasta 10 % por el vendedor salvo Grandes Contribuyentes.", funcionesAsociadas := ["topeRetencionMineraBpsArt97Innum1", "retencionMineraValidaArt97Innum1", "calcularRetencionMineraCentavosArt97Innum1"] }
  , { unidadId := "art-97-innum-2", categoria := .no_operativa, resumen := "Artículo innumerado derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-97-1", categoria := .definicion, resumen := "Institución del régimen RIMPE para emprendedores y negocios populares.", funcionesAsociadas := ["CategoriaRIMPEArt97_1"] }
  , { unidadId := "art-97-2", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-97-3", categoria := .regla_determinista, resumen := "Sujetos RIMPE hasta US$ 300.000, negocios populares hasta US$ 20.000 y base de ingresos brutos.", funcionesAsociadas := ["topeIngresosRIMPECentavosArt97_3", "topeNegocioPopularCentavosArt97_3", "ingresosBrutosRIMPECentavosArt97_3", "clasificarCategoriaRIMPEArt97_3"] }
  , { unidadId := "art-97-4", categoria := .regla_derrotable, resumen := "Actividades excluidas del RIMPE con salvedad expresa para dividendos y rendimientos financieros.", funcionesAsociadas := ["ActividadRIMPEArt97_4", "actividadCompatibleRIMPEArt97_4"] }
  , { unidadId := "art-97-5", categoria := .regla_derrotable, resumen := "Vigencia obligatoria de 3 años para emprendedores, permanencia de negocios populares y prohibición de reingreso.", funcionesAsociadas := ["plazoObligatorioRIMPEAniosArt97_5", "permanenciaRIMPEValidaArt97_5"] }
  , { unidadId := "art-97-6", categoria := .regla_determinista, resumen := "Tablas progresivas exactas del IR para negocios populares y emprendedores RIMPE.", funcionesAsociadas := ["impuestoRIMPECentavosArt97_6"] }
  , { unidadId := "art-97-7", categoria := .regla_derrotable, resumen := "Deberes formales de registro, contabilidad y comprobantes en RIMPE.", funcionesAsociadas := ["deberesFormalesRIMPECumplidosArt97_7"] }
  , { unidadId := "art-97-8", categoria := .regla_determinista, resumen := "Liquidación y pago anual del IR RIMPE hasta el mes de junio.", funcionesAsociadas := ["mesLimitePagoRIMPEArt97_8", "pagoRIMPEEnPlazoArt97_8"] }
  , { unidadId := "art-97-9", categoria := .regla_determinista, resumen := "Tarifa 0 % de IVA sin declaración para negocios populares y gravamen ordinario para emprendedores.", funcionesAsociadas := ["tarifaIVARIMPEBpsArt97_9", "debePresentarDeclaracionIVAArt97_9"] }
  , { unidadId := "art-97-10", categoria := .regla_determinista, resumen := "Exclusión de retención IR a negocios populares y sujeción a retención para emprendedores.", funcionesAsociadas := ["sujetoARetencionFuenteIRArt97_10"] }
  , { unidadId := "art-98", categoria := .definicion, resumen := "Definición tributaria amplia de sociedad y exclusión de patrimonios estatales con beneficiario estatal.", funcionesAsociadas := ["FormaSociedadTributariaArt98", "calificaComoSociedadTributariaArt98"] }
  , { unidadId := "art-98-innum-1", categoria := .definicion, resumen := "Criterios legales habilitantes para definir exportador habitual conforme reglamento.", funcionesAsociadas := ["CriteriosExportadorHabitualArt98Innum1", "esExportadorHabitualArt98Innum1"] }
  , { unidadId := "art-98-innum-2", categoria := .definicion, resumen := "Criterio base obligatorio de ingresos brutos anuales para clasificación MIPYME.", funcionesAsociadas := ["CriterioMIPYMEArt98Innum2", "clasificacionMIPYMEValidaArt98Innum2"] }
  , { unidadId := "art-99", categoria := .no_operativa, resumen := "Remisión pura al Código Tributario para el cobro de intereses.", funcionesAsociadas := [] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Multas por declaración tardía: 3 % (tope 100 %), 0,1 % sin impuesto (tope 5 %) y recargo 20 % SRI.", funcionesAsociadas := ["tasaMultaMensualImpuestoBpsArt100", "topeMultaImpuestoBpsArt100", "tasaMultaMensualSinImpuestoBpsArt100", "topeMultaSinImpuestoBpsArt100", "recargoCobroSRIBpsArt100", "calcularMultaDeclaracionTardiaCentavosArt100"] }
  , { unidadId := "art-101", categoria := .regla_mixta, resumen := "Responsabilidad por declaración, sustitutivas (1 año ordinaria / 6 años control) y reserva tributaria con excepciones.", funcionesAsociadas := ["plazoSustitutivaOrdinariaAniosArt101", "plazoSustitutivaControlAniosArt101", "declaracionSustitutivaAdmisibleArt101", "informacionSujetaAReservaArt101"] }
  , { unidadId := "art-102", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional (Sentencia 44-16-IN/22) sin vigencia operativa.", funcionesAsociadas := [] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Comprobantes de venta, consulta de validez y bancarización obligatoria sobre US$ 500,00.", funcionesAsociadas := ["umbralBancarizacionCentavosArt103", "deducibleYCreditoTributarioValidoArt103"] }
  , { unidadId := "art-103-innum-1", categoria := .regla_determinista, resumen := "Multa de 1 a 30 RBU por no entregar o no transmitir comprobantes electrónicos.", funcionesAsociadas := ["multaMinComprobantesSBUArt103Innum1", "multaMaxComprobantesSBUArt103Innum1", "multaNoEntregaComprobantesValidaArt103Innum1"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Obligación de agentes de retención de entregar comprobantes reglamentarios.", funcionesAsociadas := ["entregaComprobanteRetencionValidaArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Multa del 5 % mensual sobre impuestos causados determinada en actas de fiscalización.", funcionesAsociadas := ["tasaMultaFiscalizacionMensualBpsArt105", "calcularMultaDeterminacionSinDeclaracionCentavosArt105"] }
  , { unidadId := "art-105-innum-1", categoria := .regla_derrotable, resumen := "Multa del 0,5 % por activos en el exterior no declarados (tope 2.075 SBU; mitad antes de notificación).", funcionesAsociadas := ["tasaMultaActivosExteriorBpsArt105Innum1", "topeMultaActivosExteriorSBUArt105Innum1", "calcularMultaActivosExteriorCentavosArt105Innum1"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Entrega de información al SRI en al menos 10 días y multas hasta 10 RBU o 100–500 RBU a IFIs.", funcionesAsociadas := ["plazoMinimoEntregaInfoDiasArt106", "multaMaxContribuyenteInfoSBUArt106", "multaMinIFISBUArt106", "multaMaxIFISBUArt106", "requerimientoInfoSRIValidoArt106", "multaIncumplimientoInfoValidaArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Declaración o liquidación del sujeto pasivo como título suficiente para acción coactiva.", funcionesAsociadas := ["habilitaAccionCoactivaArt107"] }
  , { unidadId := "art-107-a", categoria := .regla_determinista, resumen := "Conminación de hasta 20 días para declaración sustitutiva por diferencias propias.", funcionesAsociadas := ["plazoConminacionDiferenciasDiasArt107a", "sustitutivaDiferenciasEnPlazoArt107a"] }
  , { unidadId := "art-107-b", categoria := .regla_determinista, resumen := "Emisión de liquidación o resolución de diferencias y cobro inmediato vencido el plazo del Art. 107a.", funcionesAsociadas := ["procedeLiquidacionDiferenciasArt107b"] }
  , { unidadId := "art-107-c", categoria := .regla_determinista, resumen := "Conminación de hasta 20 días por cruce con terceros y cobro inmediato ante falta de sustitutiva.", funcionesAsociadas := ["plazoConminacionCruceDiasArt107c", "procedeCobroPorCruceDiferenciasArt107c"] }
  , { unidadId := "art-107-d", categoria := .regla_determinista, resumen := "Plazo de 10 días para corregir inconsistencias sin diferencia a favor del fisco.", funcionesAsociadas := ["plazoCorreccionInconsistenciasDiasArt107d", "correccionInconsistenciaEnPlazoArt107d"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Acción pública para denunciar falta de emisión de comprobantes o actos ilícitos de funcionarios.", funcionesAsociadas := ["procedeAccionPublicaTributariaArt108"] }
  , { unidadId := "art-109", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Autoliquidación obligatoria de intereses de mora y acceso a facilidades de pago.", funcionesAsociadas := ["pagoAtrasadoValidoArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Multas administrativas de US$ 23,68 a US$ 473,68 (doble en reincidencia) a funcionarios SRI.", funcionesAsociadas := ["multaMinFuncionarioSRICentavosArt111", "multaMaxFuncionarioSRICentavosArt111", "multaFuncionarioSRIValidaArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Convenios de recaudación con IFIs y obligación en localidad con agencia bancaria única.", funcionesAsociadas := ["entidadObligadaRecaudarTributosArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Intereses de mora simples (1x) o dobles (2x) a entidades financieras recaudadoras.", funcionesAsociadas := ["multiplicadorInteresMoraIFIArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Terminación unilateral de convenios de recaudación con IFIs por incumplimiento.", funcionesAsociadas := ["terminacionUnilateralConvenioIFIArt114"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Facultad del Ministro de Economía y Finanzas para fijar valor de especies fiscales.", funcionesAsociadas := ["fijacionEspeciesFiscalesValidaArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Tasas normativas del SRI para identificación, marcación, trazabilidad y rastreo.", funcionesAsociadas := ["tasaTrazabilidadProductosValidaArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Uso exclusivo del aguardiente como materia prima de alcoholes o licores bajo normas INEN.", funcionesAsociadas := ["usoAguardientePermitidoArt117"] }
  , { unidadId := "art-118", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional sin vigencia operativa.", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .regla_derrotable, resumen := "Prohibición de venta humana y contaminación con residuos de alcohol; uso industrial vía INEN.", funcionesAsociadas := ["comercializacionSubproductosAlcoholPermitidaArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Prohibición de salida de recinto fabril de bienes ICE a consignación sin pago de IVA e ICE.", funcionesAsociadas := ["salidaRecintoFabrilConsignacionICEArt120"] }
  , { unidadId := "art-120-innum-1", categoria := .no_operativa, resumen := "Cláusula habilitante programática al reglamento sobre regímenes simplificados.", funcionesAsociadas := [] }
  , { unidadId := "art-121", categoria := .no_operativa, resumen := "Cláusula derogatoria general y expresa de normas tributarias anteriores.", funcionesAsociadas := [] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Compensación presupuestaria PGE/FODESEC a seccionales y universidades por derogatorias.", funcionesAsociadas := ["compensacionDerogatoriasProcedeArt122"] }
  , { unidadId := "disposicion-general-unica", categoria := .regla_derrotable, resumen := "Disposiciones generales: exención marcación cerveza artesanal y reducción hasta 50 % en emergencia agropecuaria.", funcionesAsociadas := ["maxReduccionEmergenciaAgroBpsDG", "cervezaArtesanalExentaMarcacionDG", "reduccionImpuestoUnicoEmergenciaValidaDG"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Tarifas de retención de dividendos de fomento: 25 % residentes y 36 % no residentes.", funcionesAsociadas := ["tarifaDividendoFomentoResidenteBpsDT1", "tarifaDividendoFomentoNoResidenteBpsDT1", "tarifaDividendoFomentoBpsDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .no_operativa, resumen := "Norma transitoria histórica agotada aplicable únicamente al ejercicio fiscal 1990.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Eliminación general de exenciones de impuesto a la renta de leyes de fomento desde 1994.", funcionesAsociadas := ["anioEliminacionExencionesFomentoDT3", "exencionLeyFomentoVigenteDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .no_operativa, resumen := "Regla intertemporal histórica para causas de herencias, legados y donaciones previas a 1989.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Impuesto unificado a la renta del 87,31 % para Texaco Petroleum Co. y City Investing Co.", funcionesAsociadas := ["tarifaUnificadaTexacoCityBpsDT5", "impuestoUnificadoTexacoCityCentavosDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Impuesto único del 86 % sobre cesiones o transferencias de concesiones hidrocarburíferas.", funcionesAsociadas := ["tarifaCesionConcesionHidrocarburosBpsDT6", "impuestoCesionConcesionCentavosDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .no_operativa, resumen := "Norma transitoria histórica agotada sobre superávit por revalorización al 31-dic-1989.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .no_operativa, resumen := "Norma transitoria histórica agotada sobre exoneración de registro de impuesto de timbres previo a la Ley.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_derrotable, resumen := "Retención del 5 % (25 % sobre exceso de tasa BCE) en créditos externos hasta 31-dic-2009.", funcionesAsociadas := ["fechaFinTransitoriaCreditosExternosDT9", "retencionCreditoExternoGeneralBpsDT9", "retencionExcesoTasaBCEBpsDT9", "tarifaRetencionCreditoExternoBpsDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Vigencia temporal de rebaja de impuesto a la renta para períodos fiscales 2026 a 2029.", funcionesAsociadas := ["anioInicioRebajaTemporalDT10", "anioFinRebajaTemporalDT10", "rebajaTemporalAplicableDT10"] }
  , { unidadId := "disposicion-transitoria-primera-2", categoria := .no_operativa, resumen := "Disposición transitoria declarada inconstitucional sin vigencia operativa.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera-2", categoria := .regla_determinista, resumen := "Chatarrización vehicular con extinción de impuesto ambiental e importación de 1 vehículo eléctrico.", funcionesAsociadas := ["beneficioChatarrizacionValidoDT3_2"] }
  , { unidadId := "disposicion-transitoria-cuarta-2", categoria := .regla_determinista, resumen := "Asignación de IVA a sector público y universidades: 30 días SRI y 6 meses MEF.", funcionesAsociadas := ["plazoNotificacionSRIIVAPublicoDiasDT4_2", "plazoAsignacionMEFIVAPublicoMesesDT4_2", "asignacionIVAPublicoEnPlazoDT4_2"] }
  , { unidadId := "disposicion-transitoria-segunda-2", categoria := .regla_determinista, resumen := "Plazo de 30 días para implementación SRI de cupos de alcohol exento del Art. 77.", funcionesAsociadas := ["plazoCuposAlcoholDiasDT2_2", "implementacionCuposAlcoholEnPlazoDT2_2"] }
  , { unidadId := "disposicion-transitoria-quinta-2", categoria := .regla_determinista, resumen := "Impuesto mínimo del 44,4 % del IR en Bloque 10 mientras no sea renegociado el contrato.", funcionesAsociadas := ["tarifaMinimaBloque10BpsDT5_2", "impuestoMinimoBloque10CentavosDT5_2"] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Cláusula de vigencia con estado inconstitucional registrado en el corpus sin regla operativa autónoma.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lrti_b3_gran_contribuyente_sin_retencion_minera_art97_innum1 :
    ∀ (m : CentavosUSD) (t : PuntosBase),
      calcularRetencionMineraCentavosArt97Innum1 true m t = ⟨0⟩ := by
  intro m t
  rfl

theorem thm_lrti_b3_negocio_popular_tarifa_iva_cero_y_sin_retencion_art97_9_10 :
    ∀ (t : PuntosBase),
      tarifaIVARIMPEBpsArt97_9 .negocioPopular t = ⟨0⟩ ∧
      debePresentarDeclaracionIVAArt97_9 .negocioPopular = false ∧
      sujetoARetencionFuenteIRArt97_10 .negocioPopular = false := by
  intro t
  exact ⟨rfl, rfl, rfl⟩

theorem thm_lrti_b3_rimpe_excluido_no_reingresa_art97_5 :
    ∀ (np : Bool) (a : Anios) (ing : CentavosUSD),
      permanenciaRIMPEValidaArt97_5 np true a ing = false := by
  intro np a ing
  rfl

theorem thm_lrti_b3_bancarizacion_sobre_500_exige_sistema_financiero_art103 :
    ∀ (m : CentavosUSD) (v : Bool),
      m.valor > 50000 →
      deducibleYCreditoTributarioValidoArt103 m v false = false := by
  intro m v hm
  unfold deducibleYCreditoTributarioValidoArt103 umbralBancarizacionCentavosArt103
  cases v
  · rfl
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    have hgt : (m.valor > 50000) := hm
    simp [hgt]

theorem thm_lrti_b3_multa_activos_exterior_acotada_por_2075_sbu_art105_innum1 :
    ∀ (act sbu : CentavosUSD) (ant : Bool),
      (calcularMultaActivosExteriorCentavosArt105Innum1 act sbu ant).valor ≤ 2075 * sbu.valor := by
  intro act sbu ant
  unfold calcularMultaActivosExteriorCentavosArt105Innum1 topeMultaActivosExteriorSBUArt105Innum1
  exact Nat.min_le_right _ (2075 * sbu.valor)

theorem thm_lrti_b3_dividendos_fomento_tarifas_art_dt1 :
    ∀ (res : Bool),
      tarifaDividendoFomentoBpsDT1 false res = ⟨0⟩ := by
  intro res
  rfl

theorem thm_lrti_b3_rebaja_temporal_acotada_2026_2029_dt10 :
    ∀ (a : Anios),
      rebajaTemporalAplicableDT10 a = true → 2026 ≤ a.valor ∧ a.valor ≤ 2029 := by
  intro a h
  unfold rebajaTemporalAplicableDT10 anioInicioRebajaTemporalDT10 anioFinRebajaTemporalDT10 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    tributacionContratistaHidrocarburosArt90 false true = true ∧
    tributacionContratistaHidrocarburosArt90 true true = false ∧
    pagaIRRegimenGeneralEconomiaMixtaArt96 true true = true ∧
    pagaIRRegimenGeneralEconomiaMixtaArt96 true false = false ∧
    pagaIRContratistaObrasEspecificasArt97 true true = true ∧
    pagaIRContratistaObrasEspecificasArt97 true false = false ∧
    retencionMineraValidaArt97Innum1 false true ⟨999⟩ = true ∧
    retencionMineraValidaArt97Innum1 false true ⟨1000⟩ = true ∧
    retencionMineraValidaArt97Innum1 false true ⟨1001⟩ = false ∧
    retencionMineraValidaArt97Innum1 true true ⟨0⟩ = true ∧
    retencionMineraValidaArt97Innum1 true true ⟨1⟩ = false ∧
    calcularRetencionMineraCentavosArt97Innum1 false ⟨10000⟩ ⟨1000⟩ = ⟨1000⟩ ∧
    calcularRetencionMineraCentavosArt97Innum1 false ⟨10000⟩ ⟨1001⟩ = ⟨0⟩ := by
  decide

example :
    ingresosBrutosRIMPECentavosArt97_3 ⟨500000⟩ ⟨50000⟩ ⟨50000⟩ true true = ⟨400000⟩ ∧
    clasificarCategoriaRIMPEArt97_3 true ⟨1999999⟩ = .negocioPopular ∧
    clasificarCategoriaRIMPEArt97_3 true ⟨2000000⟩ = .negocioPopular ∧
    clasificarCategoriaRIMPEArt97_3 true ⟨2000001⟩ = .emprendedor ∧
    clasificarCategoriaRIMPEArt97_3 true ⟨29999999⟩ = .emprendedor ∧
    clasificarCategoriaRIMPEArt97_3 true ⟨30000000⟩ = .emprendedor ∧
    clasificarCategoriaRIMPEArt97_3 true ⟨30000001⟩ = .fueraDeRIMPE ∧
    actividadCompatibleRIMPEArt97_4 .permitidaGeneral = true ∧
    actividadCompatibleRIMPEArt97_4 .dividendosORendimientosFinancieros = true ∧
    actividadCompatibleRIMPEArt97_4 .serviciosProfesionalesOExcluidos = false ∧
    permanenciaRIMPEValidaArt97_5 false false ⟨0⟩ ⟨5000000⟩ = false ∧
    permanenciaRIMPEValidaArt97_5 false false ⟨1⟩ ⟨5000000⟩ = true ∧
    permanenciaRIMPEValidaArt97_5 false false ⟨2⟩ ⟨5000000⟩ = true ∧
    permanenciaRIMPEValidaArt97_5 false false ⟨3⟩ ⟨5000000⟩ = true ∧
    permanenciaRIMPEValidaArt97_5 false false ⟨4⟩ ⟨5000000⟩ = false ∧
    permanenciaRIMPEValidaArt97_5 true false ⟨5⟩ ⟨2000000⟩ = true ∧
    permanenciaRIMPEValidaArt97_5 true false ⟨5⟩ ⟨2000001⟩ = false := by
  decide

example :
    impuestoRIMPECentavosArt97_6 ⟨249999⟩ = some ⟨0⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨250000⟩ = some ⟨0⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨250001⟩ = some ⟨500⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨499999⟩ = some ⟨500⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨500000⟩ = some ⟨500⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨500001⟩ = some ⟨1500⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨999999⟩ = some ⟨1500⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨1000000⟩ = some ⟨1500⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨1000001⟩ = some ⟨3500⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨1499999⟩ = some ⟨3500⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨1500000⟩ = some ⟨3500⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨1500001⟩ = some ⟨6000⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨1999999⟩ = some ⟨6000⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨2000000⟩ = some ⟨6000⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨2000001⟩ = some ⟨6000⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨2010000⟩ = some ⟨6100⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨4999999⟩ = some ⟨35999⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨5000000⟩ = some ⟨36000⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨5000001⟩ = some ⟨36000⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨5010000⟩ = some ⟨36125⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨7499999⟩ = some ⟨67249⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨7500000⟩ = some ⟨67250⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨7500001⟩ = some ⟨67250⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨7510000⟩ = some ⟨67400⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨9999999⟩ = some ⟨104749⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨10000000⟩ = some ⟨104750⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨10000001⟩ = some ⟨104750⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨10010000⟩ = some ⟨104925⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨19999999⟩ = some ⟨279749⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨20000000⟩ = some ⟨279750⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨20000001⟩ = some ⟨279752⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨20010000⟩ = some ⟨279952⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨29999999⟩ = some ⟨479751⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨30000000⟩ = some ⟨479752⟩ ∧
    impuestoRIMPECentavosArt97_6 ⟨30000001⟩ = none := by
  decide

example :
    deberesFormalesRIMPECumplidosArt97_7 .negocioPopular true false true = true ∧
    deberesFormalesRIMPECumplidosArt97_7 .emprendedor true false true = false ∧
    pagoRIMPEEnPlazoArt97_8 ⟨0⟩ = false ∧
    pagoRIMPEEnPlazoArt97_8 ⟨1⟩ = true ∧
    pagoRIMPEEnPlazoArt97_8 ⟨5⟩ = true ∧
    pagoRIMPEEnPlazoArt97_8 ⟨6⟩ = true ∧
    pagoRIMPEEnPlazoArt97_8 ⟨7⟩ = false ∧
    tarifaIVARIMPEBpsArt97_9 .emprendedor ⟨1500⟩ = ⟨1500⟩ ∧
    debePresentarDeclaracionIVAArt97_9 .emprendedor = true ∧
    sujetoARetencionFuenteIRArt97_10 .emprendedor = true ∧
    calificaComoSociedadTributariaArt98 .fideicomisoMercantil = true ∧
    calificaComoSociedadTributariaArt98 .patrimonioAutonomoEstatalBeneficiarioEstatal = false ∧
    esExportadorHabitualArt98Innum1 ⟨true, true⟩ = true ∧
    esExportadorHabitualArt98Innum1 ⟨true, false⟩ = false ∧
    clasificacionMIPYMEValidaArt98Innum2 ⟨true, true⟩ = true ∧
    clasificacionMIPYMEValidaArt98Innum2 ⟨false, true⟩ = false := by
  decide

example :
    calcularMultaDeclaracionTardiaCentavosArt100 ⟨10000⟩ ⟨0⟩ ⟨1⟩ false = ⟨300⟩ ∧
    calcularMultaDeclaracionTardiaCentavosArt100 ⟨10000⟩ ⟨0⟩ ⟨33⟩ false = ⟨9900⟩ ∧
    calcularMultaDeclaracionTardiaCentavosArt100 ⟨10000⟩ ⟨0⟩ ⟨34⟩ false = ⟨10000⟩ ∧
    calcularMultaDeclaracionTardiaCentavosArt100 ⟨10000⟩ ⟨0⟩ ⟨34⟩ true = ⟨12000⟩ ∧
    calcularMultaDeclaracionTardiaCentavosArt100 ⟨0⟩ ⟨100000⟩ ⟨1⟩ false = ⟨100⟩ ∧
    calcularMultaDeclaracionTardiaCentavosArt100 ⟨0⟩ ⟨100000⟩ ⟨49⟩ false = ⟨4900⟩ ∧
    calcularMultaDeclaracionTardiaCentavosArt100 ⟨0⟩ ⟨100000⟩ ⟨50⟩ false = ⟨5000⟩ ∧
    calcularMultaDeclaracionTardiaCentavosArt100 ⟨0⟩ ⟨100000⟩ ⟨51⟩ false = ⟨5000⟩ ∧
    declaracionSustitutivaAdmisibleArt101 false false false false false ⟨0⟩ = true ∧
    declaracionSustitutivaAdmisibleArt101 false false false false false ⟨1⟩ = true ∧
    declaracionSustitutivaAdmisibleArt101 false false false false false ⟨2⟩ = false ∧
    declaracionSustitutivaAdmisibleArt101 false false false true true ⟨5⟩ = true ∧
    declaracionSustitutivaAdmisibleArt101 false false false true true ⟨6⟩ = true ∧
    declaracionSustitutivaAdmisibleArt101 false false false true true ⟨7⟩ = false ∧
    informacionSujetaAReservaArt101 false false = true ∧
    informacionSujetaAReservaArt101 true false = false := by
  decide

example :
    deducibleYCreditoTributarioValidoArt103 ⟨49999⟩ true false = true ∧
    deducibleYCreditoTributarioValidoArt103 ⟨50000⟩ true false = true ∧
    deducibleYCreditoTributarioValidoArt103 ⟨50001⟩ true false = false ∧
    deducibleYCreditoTributarioValidoArt103 ⟨50001⟩ true true = true ∧
    multaNoEntregaComprobantesValidaArt103Innum1 ⟨0⟩ = false ∧
    multaNoEntregaComprobantesValidaArt103Innum1 ⟨1⟩ = true ∧
    multaNoEntregaComprobantesValidaArt103Innum1 ⟨2⟩ = true ∧
    multaNoEntregaComprobantesValidaArt103Innum1 ⟨29⟩ = true ∧
    multaNoEntregaComprobantesValidaArt103Innum1 ⟨30⟩ = true ∧
    multaNoEntregaComprobantesValidaArt103Innum1 ⟨31⟩ = false ∧
    entregaComprobanteRetencionValidaArt104 true true = true ∧
    entregaComprobanteRetencionValidaArt104 true false = false ∧
    calcularMultaDeterminacionSinDeclaracionCentavosArt105 ⟨10000⟩ ⟨1⟩ = ⟨500⟩ ∧
    calcularMultaActivosExteriorCentavosArt105Innum1 ⟨1000000⟩ ⟨47000⟩ false = ⟨5000⟩ ∧
    calcularMultaActivosExteriorCentavosArt105Innum1 ⟨1000000⟩ ⟨47000⟩ true = ⟨2500⟩ ∧
    calcularMultaActivosExteriorCentavosArt105Innum1 ⟨10000000000⟩ ⟨1000⟩ false = ⟨2075000⟩ := by
  decide

example :
    requerimientoInfoSRIValidoArt106 ⟨9⟩ = false ∧
    requerimientoInfoSRIValidoArt106 ⟨10⟩ = true ∧
    requerimientoInfoSRIValidoArt106 ⟨11⟩ = true ∧
    multaIncumplimientoInfoValidaArt106 false ⟨9⟩ = true ∧
    multaIncumplimientoInfoValidaArt106 false ⟨10⟩ = true ∧
    multaIncumplimientoInfoValidaArt106 false ⟨11⟩ = false ∧
    multaIncumplimientoInfoValidaArt106 true ⟨99⟩ = false ∧
    multaIncumplimientoInfoValidaArt106 true ⟨100⟩ = true ∧
    multaIncumplimientoInfoValidaArt106 true ⟨101⟩ = true ∧
    multaIncumplimientoInfoValidaArt106 true ⟨499⟩ = true ∧
    multaIncumplimientoInfoValidaArt106 true ⟨500⟩ = true ∧
    multaIncumplimientoInfoValidaArt106 true ⟨501⟩ = false ∧
    habilitaAccionCoactivaArt107 true = true ∧
    habilitaAccionCoactivaArt107 false = false ∧
    sustitutivaDiferenciasEnPlazoArt107a ⟨19⟩ = true ∧
    sustitutivaDiferenciasEnPlazoArt107a ⟨20⟩ = true ∧
    sustitutivaDiferenciasEnPlazoArt107a ⟨21⟩ = false ∧
    procedeLiquidacionDiferenciasArt107b ⟨20⟩ false = false ∧
    procedeLiquidacionDiferenciasArt107b ⟨21⟩ false = true ∧
    procedeCobroPorCruceDiferenciasArt107c ⟨19⟩ false = false ∧
    procedeCobroPorCruceDiferenciasArt107c ⟨20⟩ false = false ∧
    procedeCobroPorCruceDiferenciasArt107c ⟨21⟩ false = true ∧
    correccionInconsistenciaEnPlazoArt107d ⟨9⟩ = true ∧
    correccionInconsistenciaEnPlazoArt107d ⟨10⟩ = true ∧
    correccionInconsistenciaEnPlazoArt107d ⟨11⟩ = false := by
  decide

example :
    procedeAccionPublicaTributariaArt108 true = true ∧
    procedeAccionPublicaTributariaArt108 false = false ∧
    pagoAtrasadoValidoArt110 true false = true ∧
    pagoAtrasadoValidoArt110 false false = false ∧
    multaFuncionarioSRIValidaArt111 false ⟨2367⟩ = false ∧
    multaFuncionarioSRIValidaArt111 false ⟨2368⟩ = true ∧
    multaFuncionarioSRIValidaArt111 false ⟨2369⟩ = true ∧
    multaFuncionarioSRIValidaArt111 false ⟨47367⟩ = true ∧
    multaFuncionarioSRIValidaArt111 false ⟨47368⟩ = true ∧
    multaFuncionarioSRIValidaArt111 false ⟨47369⟩ = false ∧
    multaFuncionarioSRIValidaArt111 true ⟨4736⟩ = true ∧
    multaFuncionarioSRIValidaArt111 true ⟨4735⟩ = false ∧
    multaFuncionarioSRIValidaArt111 true ⟨94736⟩ = true ∧
    multaFuncionarioSRIValidaArt111 true ⟨94737⟩ = false ∧
    entidadObligadaRecaudarTributosArt112 false true = true ∧
    entidadObligadaRecaudarTributosArt112 false false = false ∧
    multiplicadorInteresMoraIFIArt113 true false = 0 ∧
    multiplicadorInteresMoraIFIArt113 false false = 1 ∧
    multiplicadorInteresMoraIFIArt113 false true = 2 ∧
    terminacionUnilateralConvenioIFIArt114 true = true ∧
    fijacionEspeciesFiscalesValidaArt115 true = true ∧
    tasaTrazabilidadProductosValidaArt116 true = true ∧
    usoAguardientePermitidoArt117 true true = true ∧
    usoAguardientePermitidoArt117 true false = false ∧
    comercializacionSubproductosAlcoholPermitidaArt119 false false true = true ∧
    comercializacionSubproductosAlcoholPermitidaArt119 true false true = false ∧
    salidaRecintoFabrilConsignacionICEArt120 true true = true ∧
    salidaRecintoFabrilConsignacionICEArt120 true false = false ∧
    compensacionDerogatoriasProcedeArt122 true true = true ∧
    compensacionDerogatoriasProcedeArt122 true false = false := by
  decide

example :
    cervezaArtesanalExentaMarcacionDG true = true ∧
    cervezaArtesanalExentaMarcacionDG false = false ∧
    reduccionImpuestoUnicoEmergenciaValidaDG true true true true ⟨4999⟩ = true ∧
    reduccionImpuestoUnicoEmergenciaValidaDG true true true true ⟨5000⟩ = true ∧
    reduccionImpuestoUnicoEmergenciaValidaDG true true true true ⟨5001⟩ = false ∧
    tarifaDividendoFomentoBpsDT1 true true = ⟨2500⟩ ∧
    tarifaDividendoFomentoBpsDT1 true false = ⟨3600⟩ ∧
    exencionLeyFomentoVigenteDT3 ⟨1993⟩ = true ∧
    exencionLeyFomentoVigenteDT3 ⟨1994⟩ = false ∧
    exencionLeyFomentoVigenteDT3 ⟨1995⟩ = false ∧
    impuestoUnificadoTexacoCityCentavosDT5 ⟨10000⟩ = ⟨8731⟩ ∧
    impuestoCesionConcesionCentavosDT6 ⟨10000⟩ = ⟨8600⟩ ∧
    tarifaRetencionCreditoExternoBpsDT9 ⟨2009, 12, 31⟩ false false false = ⟨500⟩ ∧
    tarifaRetencionCreditoExternoBpsDT9 ⟨2009, 12, 31⟩ true false false = ⟨0⟩ ∧
    tarifaRetencionCreditoExternoBpsDT9 ⟨2010, 1, 1⟩ false false false = ⟨2500⟩ ∧
    rebajaTemporalAplicableDT10 ⟨2025⟩ = false ∧
    rebajaTemporalAplicableDT10 ⟨2026⟩ = true ∧
    rebajaTemporalAplicableDT10 ⟨2027⟩ = true ∧
    rebajaTemporalAplicableDT10 ⟨2028⟩ = true ∧
    rebajaTemporalAplicableDT10 ⟨2029⟩ = true ∧
    rebajaTemporalAplicableDT10 ⟨2030⟩ = false ∧
    beneficioChatarrizacionValidoDT3_2 1 0 = true ∧
    beneficioChatarrizacionValidoDT3_2 1 1 = true ∧
    beneficioChatarrizacionValidoDT3_2 1 2 = false ∧
    beneficioChatarrizacionValidoDT3_2 2 1 = false ∧
    asignacionIVAPublicoEnPlazoDT4_2 ⟨29⟩ ⟨6⟩ = true ∧
    asignacionIVAPublicoEnPlazoDT4_2 ⟨30⟩ ⟨6⟩ = true ∧
    asignacionIVAPublicoEnPlazoDT4_2 ⟨31⟩ ⟨6⟩ = false ∧
    asignacionIVAPublicoEnPlazoDT4_2 ⟨30⟩ ⟨5⟩ = true ∧
    asignacionIVAPublicoEnPlazoDT4_2 ⟨30⟩ ⟨7⟩ = false ∧
    implementacionCuposAlcoholEnPlazoDT2_2 ⟨29⟩ = true ∧
    implementacionCuposAlcoholEnPlazoDT2_2 ⟨30⟩ = true ∧
    implementacionCuposAlcoholEnPlazoDT2_2 ⟨31⟩ = false ∧
    impuestoMinimoBloque10CentavosDT5_2 false ⟨10000⟩ = ⟨4440⟩ ∧
    impuestoMinimoBloque10CentavosDT5_2 true ⟨10000⟩ = ⟨0⟩ := by
  decide

end LeyesEc.Fase7D.NivelA.LRTI.Bloque03
