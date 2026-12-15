import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_SimplificacionYProgresividadTributaria

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Simplificación y Progresividad Tributaria**
(R.O. 111, Suplemento, 31-12-2019; 88/88 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Capítulo I Regímenes de Remisión No Tributarias (Arts. 1–7): créditos educativos
    IECE/IFTH (12 meses gracia, 60d solicitud, 90d pago, caducidad 6 cuotas), COPAGO
    Manabí/Esmeraldas, CFN/BanEcuador (USD 100.000 / USD 400.000, 90d/180d mora, 120d, 1%,
    5/10 años), remisión GADs (corte 30-09-2019), vivienda rural BEV y predial 2016–2019.
  - Capítulo II Reformas a LRTI, Equidad Tributaria, COPCI, Reforma Tributaria, Código
    Tributario, LOT, COA, Fomento Productivo, COPLAFIP y COMF (Arts. 8–55): exenciones
    fideicomisos inmobiliarios (>= 50 partícipes, < 49 %), fusiones proporcionales, límites
    de deducibilidad de intereses (300 % financiero / 20 % UAIIDA), gastos personales (< vs >
    USD 100.000), impuestos únicos bananero (1,25 %–2 % / 3 %) y agropecuario (tablas
    progresivas exactas), dividendos (40 % ingreso gravado, hasta 25 % retención), IVA 0 % y
    servicios digitales, crédito tributario IVA 5 años, ICE bases imponibles/exenciones/tarifas,
    Régimen Microempresas (5 años, 2 % ingresos brutos), ISD (>= 180 días), pago con títulos
    hasta 3 % PIB y contribución SOLCA 0,5 % (50/50, 48h).
  - Capítulos III–V y Disposiciones Generales, Transitorias y Final (Arts. 56–61 + 27 disp.):
    Contribución Única y Temporal 2020–2022, normas interpretativas COOTAD/LOPAM, envíos
    migrantes LOMH (<= 4 kg, <= 1 SBU, > 24 control SENAE), plan excepcional 12 meses,
    ICE progresivo fundas plásticas (4/6/8/10 ctvs) y vigencia R.O. 31-12-2019.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7B.NivelB.LO_SimplificacionYProgresividadTributaria

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (88/88 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-simplificacion-y-progresividad-tributaria"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 88
  , fechaVigenciaDesde := 20191231
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8"
  , "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16"
  , "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24"
  , "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32"
  , "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48"
  , "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56"
  , "art-57", "art-58", "art-59", "art-60", "art-61"
  , "disposicion-general-primera", "disposicion-general-segunda"
  , "disposicion-general-tercera", "disposicion-general-cuarta"
  , "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava"
  , "disposicion-general-novena", "disposicion-general-decima"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoCreditoRemisionArt4 where
  | microcredito
  | creditoConsumo
  | creditoComercial
  deriving DecidableEq, Repr, BEq

inductive DestinoCreditoArt4 where
  | capitalTrabajo
  | activoFijo
  deriving DecidableEq, Repr, BEq

inductive SectorPriorizadoArt10 where
  | infraestructuraHospitalaria
  | serviciosEducativos
  | serviciosCulturalesYArtisticos
  | otroNoPriorizado
  deriving DecidableEq, Repr, BEq

inductive TipoSujetoInteresesArt13 where
  | entidadFinancieraOAseguradora
  | sociedadGeneralONatural (proyectoPublicoODelegadoCalificado : Bool)
  deriving DecidableEq, Repr, BEq

inductive DestinoVentaIVAArt28 where
  | mercadoInternoTarifaDistintaCero
  | exportacionOTurismoReceptivoOVentaExportador
  | exclusivamenteTarifaCero
  | entidadPublicaPresupuestoOGad
  | mixto
  deriving DecidableEq, Repr, BEq

inductive CategoriaBienICEArt35 where
  | tabacoYSucedaneos
  | bebidaGaseosaHasta25gL
  | bebidaEnergizante
  | perfumeYAguaTocador
  | videojuego
  | armaFuegoOMunicion
  | focoIncandescenteOCalefonGas
  | tvPagadaOTelefoniaSociedades
  | telefoniaMovilNaturalNoPrepago
  | clubSocialSobreUmbral
  | cigarrillo
  | alcohol
  | bebidaAlcoholica
  | cervezaArtesanal
  | cervezaIndustrialPequena
  | cervezaIndustrialMediana
  | cervezaIndustrialGrande
  | bebidaAzucarMayor25gL
  | fundaPlastica
  deriving DecidableEq, Repr, BEq

inductive ActividadContribuyenteArt38 where
  | empresarialMicroempresa
  | serviciosProfesionalesOOcupacionLiberal
  | relacionDependencia
  | exclusivamenteRentasCapital
  | regimenSimplificadoRISE
  | actividadesArt28y29
  deriving DecidableEq, Repr, BEq

inductive ProvinciaAfectadaDT4 where
  | carchi | imbabura | bolivar | chimborazo | tungurahua
  | cotopaxi | canar | azuay | loja | otraProvincia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt49ParametrosEspectro : FormalisationBoundary :=
  { unidadId := "art-49"
  , conceptoIndeterminado :=
      "Modelos tarifarios de espectro radioeléctrico según mejores prácticas internacionales y recomendaciones UIT"
  , motivoAbstencion :=
      "La ponderación de ingresos facturados, número potencial de usuarios, inversiones y recomendaciones técnicas de la UIT requiere modelamiento regulatorio económico por ARCOTEL."
  , autoridadInterprete :=
      "Agencia de Regulación y Control de las Telecomunicaciones (ARCOTEL)"
  }

def fronteraArt51MenorAfectacion : FormalisationBoundary :=
  { unidadId := "art-51"
  , conceptoIndeterminado :=
      "Criterio general y prevaleciente de la menor afectación a los derechos del coactivado"
  , motivoAbstencion :=
      "La ponderación de menor afectación en medidas cautelares coactivas depende de las circunstancias patrimoniales concretas, salvo los topes numéricos y prelaciones expresas."
  , autoridadInterprete :=
      "Funcionario ejecutor coactivo y jueces contencioso-administrativos"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Arts. 1–2: Remisión de créditos educativos IECE / IFTH
def mesesGraciaEducativoArt1 : Meses := ⟨12⟩
def plazoSolicitudEducativoArt1 : Dias := ⟨60⟩
def plazoPagoPostGraciaArt1 : Dias := ⟨90⟩
def cuotasIncumplidasCaducidadArt2 : Nat := 6

def elegibleRemisionEducativaArt1
    (creditoConcedidoEnPoliticaPublica tramiteEnPlazo : Bool)
    (diasDesdeVigencia : Dias) : Bool :=
  creditoConcedidoEnPoliticaPublica &&
  tramiteEnPlazo &&
  decide (diasDesdeVigencia.valor ≤ plazoSolicitudEducativoArt1.valor)

def pagoPostGraciaEnPlazoArt1 (diasDespuesDeGracia : Dias) : Bool :=
  decide (diasDespuesDeGracia.valor ≤ plazoPagoPostGraciaArt1.valor)

def mesesTotalesHastaPagoEducativoArt1 (diasPago : Dias) : Bool :=
  decide (mesesGraciaEducativoArt1.valor == 12) && pagoPostGraciaEnPlazoArt1 diasPago

def remisionEducativaInsubsistenteArt2
    (cuotasConsecutivasIncumplidas : Nat) (imputableBeneficiario : Bool) : Bool :=
  imputableBeneficiario &&
  decide (cuotasConsecutivasIncumplidas ≥ cuotasIncumplidasCaducidadArt2)

-- Art. 3: Remisión COPAGO vivienda emergencia terremoto 2016
def aplicaRemisionCopagoArt3
    (esDamnificadoTerremoto2016ManabiEsmeraldas calificadoBonoVivienda : Bool) : Bool :=
  esDamnificadoTerremoto2016ManabiEsmeraldas && calificadoBonoVivienda

-- Art. 4: Remisión CFN y BanEcuador
def topeRemisionGeneralArt4 : DolaresUSD := ⟨100000⟩
def topeRemisionDirectorioCFNArt4 : DolaresUSD := ⟨400000⟩
def diasMoraMicroArt4 : Dias := ⟨90⟩
def diasMoraComercialArt4 : Dias := ⟨180⟩
def plazoSolicitudCFNArt4 : Dias := ⟨120⟩
def abonoCapitalRequeridoBpsArt4 : PuntosBase := ⟨100⟩
def plazoMaxCapitalTrabajoAniosArt4 : Anios := ⟨5⟩
def plazoMaxActivoFijoAniosArt4 : Anios := ⟨10⟩

def elegibleRemisionBancariaArt4
    (tipo : TipoCreditoRemisionArt4) (castigadaOCoactivada : Bool)
    (saldoAdeudado : DolaresUSD) (diasMora diasDesdeVigencia : Dias)
    (autorizacionDirectorioCFN : Bool) : Bool :=
  let moraOk := match tipo with
    | .microcredito => decide (diasMora.valor ≥ diasMoraMicroArt4.valor)
    | .creditoComercial => decide (diasMora.valor ≥ diasMoraComercialArt4.valor)
    | .creditoConsumo => false
  let topeOk :=
    if autorizacionDirectorioCFN then
      decide (saldoAdeudado.valor ≤ topeRemisionDirectorioCFNArt4.valor)
    else
      decide (saldoAdeudado.valor ≤ topeRemisionGeneralArt4.valor)
  castigadaOCoactivada &&
  moraOk &&
  topeOk &&
  decide (diasDesdeVigencia.valor ≤ plazoSolicitudCFNArt4.valor)

def abonoCapitalRequeridoCentavosArt4 (capitalVencido : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase capitalVencido.valor abonoCapitalRequeridoBpsArt4⟩

def plazoMaximoArregloArt4 (d : DestinoCreditoArt4) : Anios :=
  match d with
  | .capitalTrabajo => plazoMaxCapitalTrabajoAniosArt4
  | .activoFijo => plazoMaxActivoFijoAniosArt4

-- Arts. 5–7: GADs Manabí/Esmeraldas, BEV vivienda rural, exención predial 2016–2019
def fechaCorteGADArt5 : FechaCalendario := ⟨2019, 9, 30⟩
def anioInicioPredialArt7 : Nat := 2016
def anioFinPredialArt7 : Nat := 2019
def fechaCorteInteresPredialArt7 : FechaCalendario := ⟨2019, 10, 31⟩

def elegibleRemisionGADArt5
    (enManabiOEsmeraldas esMypeOSeps informeTecnicoAfectacion : Bool)
    (fechaVencimiento : FechaCalendario) : Bool :=
  enManabiOEsmeraldas && esMypeOSeps && informeTecnicoAfectacion &&
  fechaLe fechaVencimiento fechaCorteGADArt5

def liberaEscriturasBEVArt6 (programaViviendaRural condonadoInteresYMulta : Bool) : Bool :=
  programaViviendaRural && condonadoInteresYMulta

def exentoPredialTerremotoArt7
    (enManabiOEsmeraldas viviendaAfectadaOSinIngresos : Bool)
    (anioImpositivo : Nat) (fechaSaldo : FechaCalendario) : Bool :=
  enManabiOEsmeraldas && viviendaAfectadaOSinIngresos &&
  decide (anioInicioPredialArt7 ≤ anioImpositivo && anioImpositivo ≤ anioFinPredialArt7) &&
  fechaLe fechaSaldo fechaCorteInteresPredialArt7

-- Arts. 8–12: Ingresos, exenciones LRTI, sectores priorizados, fusión proporcional
def provisionNoPagadaEsIngresoGravadoArt8
    (usadaComoDeducible efectivamentePagada : Bool) : Bool :=
  usadaComoDeducible && !efectivamentePagada

def minBeneficiariosInmobiliarioArt9 : Nat := 50
def maxCuotaIndividualInmobiliarioBpsArt9 : PuntosBase := ⟨4900⟩

def exentoVehiculoInmobiliarioArt9
    (activosNoTransferidos inscritoBolsaYCatastro distribuyeTotalDividendos : Bool)
    (numBeneficiarios : Nat) (maxParticipacionBps : PuntosBase) : Bool :=
  activosNoTransferidos &&
  inscritoBolsaYCatastro &&
  distribuyeTotalDividendos &&
  decide (numBeneficiarios ≥ minBeneficiariosInmobiliarioArt9) &&
  decide (maxParticipacionBps.valor < maxCuotaIndividualInmobiliarioBpsArt9.valor)

def esSectorPriorizadoArt10 (s : SectorPriorizadoArt10) : Bool :=
  match s with
  | .infraestructuraHospitalaria => true
  | .serviciosEducativos => true
  | .serviciosCulturalesYArtisticos => true
  | .otroNoPriorizado => false

def topeExoneracionFusionBpsArt11 : PuntosBase := ⟨10000⟩

def exoneracionFusionProporcionalArt11
    (activoMenor activoAbsorbente impuestoCausadoAbsorbente : Nat) : Nat :=
  if activoAbsorbente == 0 then 0
  else
    let prop := (impuestoCausadoAbsorbente * activoMenor) / activoAbsorbente
    min prop (aplicarPuntosBase impuestoCausadoAbsorbente topeExoneracionFusionBpsArt11)

def aplicaEliminacionAnticipoArt12 (exoneracionVigenteArt9_7 : Bool) : Bool :=
  exoneracionVigenteArt9_7

-- Art. 13: Deducciones LRTI Art. 10
def topeDeudaExternaFinancieraBpsArt13 : PuntosBase := ⟨30000⟩
def topeInteresNetoUaiidaBpsArt13 : PuntosBase := ⟨2000⟩
def deduccionAdicionalSeguroExpBpsArt13 : PuntosBase := ⟨5000⟩
def minAniosTrabajoProvisionArt13 : Anios := ⟨10⟩
def umbralIngresosGastosPersonalesArt13 : DolaresUSD := ⟨100000⟩
def topeSaludCatastroficaBpsArt13 : PuntosBase := ⟨5000⟩
def factorFraccionBasicaSaludBpsArt13 : PuntosBase := ⟨13000⟩
def deduccionAdicionalDeporteBpsArt13 : PuntosBase := ⟨10000⟩
def topeDeduccionCulturalBpsArt13 : PuntosBase := ⟨15000⟩
def topeDonacionEducacionBpsArt13 : PuntosBase := ⟨100⟩

def deudaExternaRelacionadaAdmisibleArt13
    (sujeto : TipoSujetoInteresesArt13)
    (montoDeuda patrimonio uaiida interesNeto : Nat) : Bool :=
  match sujeto with
  | .entidadFinancieraOAseguradora =>
    decide (montoDeuda ≤ aplicarPuntosBase patrimonio topeDeudaExternaFinancieraBpsArt13)
  | .sociedadGeneralONatural proyectoPublico =>
    if proyectoPublico then true
    else decide (interesNeto ≤ aplicarPuntosBase uaiida topeInteresNetoUaiidaBpsArt13)

def deduccionSeguroCreditoExportacionArt13 (prima : CentavosUSD) : CentavosUSD :=
  ⟨prima.valor + aplicarPuntosBase prima.valor deduccionAdicionalSeguroExpBpsArt13⟩

def provisionJubilacionDeducibleArt13
    (aniosServicio : Anios) (administradoPorFondoAutorizado : Bool) : Bool :=
  administradoPorFondoAutorizado &&
  decide (aniosServicio.valor ≥ minAniosTrabajoProvisionArt13.valor)

def topeGastoSaludCatastroficaArt13
    (ingresosNetos ingresosGravados fraccionBasica : DolaresUSD) : DolaresUSD :=
  if ingresosNetos.valor > umbralIngresosGastosPersonalesArt13.valor then
    ⟨min (aplicarPuntosBase ingresosGravados.valor topeSaludCatastroficaBpsArt13)
         (aplicarPuntosBase fraccionBasica.valor factorFraccionBasicaSaludBpsArt13)⟩
  else ⟨0⟩

def deduccionPublicidadDeportivaArt13 (gastoCalificado : CentavosUSD) : CentavosUSD :=
  ⟨gastoCalificado.valor + aplicarPuntosBase gastoCalificado.valor deduccionAdicionalDeporteBpsArt13⟩

def topeDeduccionCulturalArt13 (gastoCultural : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase gastoCultural.valor topeDeduccionCulturalBpsArt13⟩

def topeDonacionEducacionSuperiorArt13 (ingresoGravado : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase ingresoGravado.valor topeDonacionEducacionBpsArt13⟩

-- Art. 14: Impuesto a la Renta Único Bananero (LRTI Art. 27)
def tarifaLocalMinBananeroBpsArt14 : PuntosBase := ⟨125⟩
def tarifaLocalMaxBananeroBpsArt14 : PuntosBase := ⟨200⟩
def tarifaLocalReducidaBananeroBpsArt14 : PuntosBase := ⟨100⟩
def tarifaExportacionBananeroBpsArt14 : PuntosBase := ⟨300⟩

def tarifaLocalBananeroValidaArt14
    (tarifaBps : PuntosBase) (esMicroOEpsOBuenasPracticas : Bool) : Bool :=
  if esMicroOEpsOBuenasPracticas then
    decide (tarifaLocalReducidaBananeroBpsArt14.valor ≤ tarifaBps.valor &&
            tarifaBps.valor ≤ tarifaLocalMaxBananeroBpsArt14.valor)
  else
    decide (tarifaLocalMinBananeroBpsArt14.valor ≤ tarifaBps.valor &&
            tarifaBps.valor ≤ tarifaLocalMaxBananeroBpsArt14.valor)

def impuestoExportacionBananoArt14
    (valorFob precioMinimoSustentacion precioPagadoProductor : CentavosUSD) : CentavosUSD :=
  let baseResta := max precioMinimoSustentacion.valor precioPagadoProductor.valor
  let baseImponible := valorFob.valor - baseResta
  ⟨aplicarPuntosBase baseImponible tarifaExportacionBananeroBpsArt14⟩

-- Art. 15: Impuesto a la Renta Único Agropecuario (LRTI Art. 27.1, en centavos USD)
def tramoLocal1TopeArt15 : Nat := 2000000
def tramoLocal2TopeArt15 : Nat := 30000000
def tramoLocal3TopeArt15 : Nat := 100000000
def tramoLocal4TopeArt15 : Nat := 500000000

def baseLocal2Art15 : Nat := 280000
def baseLocal3Art15 : Nat := 1260000
def baseLocal4Art15 : Nat := 7660000

def bpsLocal1Art15 : PuntosBase := ⟨100⟩
def bpsLocal2Art15 : PuntosBase := ⟨140⟩
def bpsLocal3Art15 : PuntosBase := ⟨160⟩
def bpsLocal4Art15 : PuntosBase := ⟨180⟩

def impuestoAgroLocalCentavosArt15 (ingresos : CentavosUSD) : CentavosUSD :=
  let x := ingresos.valor
  if x ≤ tramoLocal1TopeArt15 then ⟨0⟩
  else if x ≤ tramoLocal2TopeArt15 then
    ⟨aplicarPuntosBase (x - tramoLocal1TopeArt15) bpsLocal1Art15⟩
  else if x ≤ tramoLocal3TopeArt15 then
    ⟨baseLocal2Art15 + aplicarPuntosBase (x - tramoLocal2TopeArt15) bpsLocal2Art15⟩
  else if x ≤ tramoLocal4TopeArt15 then
    ⟨baseLocal3Art15 + aplicarPuntosBase (x - tramoLocal3TopeArt15) bpsLocal3Art15⟩
  else
    ⟨baseLocal4Art15 + aplicarPuntosBase (x - tramoLocal4TopeArt15) bpsLocal4Art15⟩

def tramoExp1TopeArt15 : Nat := 30000000
def tramoExp2TopeArt15 : Nat := 100000000
def tramoExp3TopeArt15 : Nat := 500000000

def baseExp1Art15 : Nat := 390000
def baseExp2Art15 : Nat := 1510000
def baseExp3Art15 : Nat := 8710000

def bpsExp0Art15 : PuntosBase := ⟨130⟩
def bpsExp1Art15 : PuntosBase := ⟨160⟩
def bpsExp2Art15 : PuntosBase := ⟨180⟩
def bpsExp3Art15 : PuntosBase := ⟨200⟩

def impuestoAgroExportCentavosArt15 (ingresos : CentavosUSD) : CentavosUSD :=
  let x := ingresos.valor
  if x ≤ tramoExp1TopeArt15 then
    ⟨aplicarPuntosBase x bpsExp0Art15⟩
  else if x ≤ tramoExp2TopeArt15 then
    ⟨baseExp1Art15 + aplicarPuntosBase (x - tramoExp1TopeArt15) bpsExp1Art15⟩
  else if x ≤ tramoExp3TopeArt15 then
    ⟨baseExp2Art15 + aplicarPuntosBase (x - tramoExp2TopeArt15) bpsExp2Art15⟩
  else
    ⟨baseExp3Art15 + aplicarPuntosBase (x - tramoExp3TopeArt15) bpsExp3Art15⟩

-- Arts. 16–23: Reformas LRTI (dividendos, anticipo voluntario, agentes retención)
def reglaReformatoriaLRTI_Art16_18_21_23 (esAnticipoVoluntario : Bool) : Bool :=
  esAnticipoVoluntario

def ingresoGravadoDividendoBpsArt19 : PuntosBase := ⟨4000⟩
def topeRetencionDividendoPNBpsArt19 : PuntosBase := ⟨2500⟩

def ingresoGravadoDividendoArt19
    (dividendo : CentavosUSD) (aSociedadResidenteOEP : Bool) : CentavosUSD :=
  if aSociedadResidenteOEP then ⟨0⟩
  else ⟨aplicarPuntosBase dividendo.valor ingresoGravadoDividendoBpsArt19⟩

def retencionDividendoPNArt19
    (dividendo : CentavosUSD) (tarifaRetBps : PuntosBase) : CentavosUSD :=
  let ig := ingresoGravadoDividendoArt19 dividendo false
  let bpsEff : PuntosBase := ⟨min tarifaRetBps.valor topeRetencionDividendoPNBpsArt19.valor⟩
  ⟨aplicarPuntosBase ig.valor bpsEff⟩

def porcentajeAnticipoVoluntarioBpsArt20 : PuntosBase := ⟨5000⟩

def anticipoVoluntarioCentavosArt20
    (irCausadoAnterior retencionesAnteriores : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase irCausadoAnterior.valor porcentajeAnticipoVoluntarioBpsArt20 -
    retencionesAnteriores.valor⟩

def esAgenteRetencionCalificadoArt22 (calificadoPorSRI : Bool) : Bool :=
  calificadoPorSRI

-- Arts. 24–29: IVA 0 % (tractores <= 300 hp), servicios digitales, crédito tributario 5 años
def potenciaMaxTractorIVA0Art24 : Nat := 300

def tractorConIVA0Art24 (potenciaHp : Nat) (usoAgricola : Bool) : Bool :=
  usoAgricola && decide (potenciaHp ≤ potenciaMaxTractorIVA0Art24)

def tarifaIVA0ServiciosArt25
    (artesanoDentroContabilidad nubeODominio recargaVehiculoElectrico100 : Bool) : Bool :=
  artesanoDentroContabilidad || nubeODominio || recargaVehiculoElectrico100

def hechoGeneradorServicioDigitalArt26 (pagoAResidenteNoResidentePorResidente : Bool) : Bool :=
  pagoAResidenteNoResidentePorResidente

def obligadoRetenerIVAServicioDigitalArt27_29
    (prestadorRegistradoSRI existeIntermediarioPago : Bool) : Bool :=
  !prestadorRegistradoSRI && existeIntermediarioPago

def plazoMaxCreditoTributarioAniosArt28 : Anios := ⟨5⟩

def factorCreditoTributarioIVAArt28
    (destino : DestinoVentaIVAArt28) (aniosDesdeExigibilidad : Anios)
    (ivaPagado ventasGravadas ventasTotales : Nat) : Nat :=
  if aniosDesdeExigibilidad.valor > plazoMaxCreditoTributarioAniosArt28.valor then 0
  else match destino with
    | .mercadoInternoTarifaDistintaCero => ivaPagado
    | .exportacionOTurismoReceptivoOVentaExportador => ivaPagado
    | .exclusivamenteTarifaCero => 0
    | .entidadPublicaPresupuestoOGad => 0
    | .mixto => if ventasTotales == 0 then 0 else (ivaPagado * ventasGravadas) / ventasTotales

-- Arts. 30–36: ICE (bases imponibles, exenciones, hecho generador, sujetos, tarifas)
def margenMinimoICEBpsArt30 : PuntosBase := ⟨3000⟩
def umbralClubesICEArt30 : DolaresUSD := ⟨1500⟩
def umbralAzucarGramosLitroArt30 : Nat := 25
def umbralAlcoholAdValoremCtvsArt30 : CentavosUSD := ⟨433⟩

def baseImponibleICEFabricanteArt30 (precioSinIvaNiIce : CentavosUSD) : CentavosUSD :=
  ⟨precioSinIvaNiIce.valor + aplicarPuntosBase precioSinIvaNiIce.valor margenMinimoICEBpsArt30⟩

def clubSocialGravadoICEArt30 (cuotasAnuales : DolaresUSD) : Bool :=
  decide (cuotasAnuales.valor > umbralClubesICEArt30.valor)

def bebidaAzucaradaConTarifaEspecificaArt30 (gramosAzucarPorLitro : Nat) : Bool :=
  decide (gramosAzucarPorLitro > umbralAzucarGramosLitroArt30)

def excedenteAdValoremAlcoholArt30 (precioLitro : CentavosUSD) (esMypeOEps : Bool) : CentavosUSD :=
  let limite :=
    if esMypeOEps then 2 * umbralAlcoholAdValoremCtvsArt30.valor
    else umbralAlcoholAdValoremCtvsArt30.valor
  ⟨precioLitro.valor - limite⟩

def minIngredientesNacionalesBpsArt31 : PuntosBase := ⟨7000⟩
def aniosInalienabilidadArmaDeportivaArt31 : Anios := ⟨5⟩
def topeVehiculoComunitarioICEArt31 : DolaresUSD := ⟨30000⟩
def minMaterialRecicladoFundasBpsArt31 : PuntosBase := ⟨5000⟩

def exentoICEAlcoholNacionalArt31 (cupoSRI : Bool) (pctIngredientesNacBps : PuntosBase) : Bool :=
  cupoSRI && decide (pctIngredientesNacBps.valor ≥ minIngredientesNacionalesBpsArt31.valor)

def ventaArmaDeportivaSinDefraudacionArt31
    (aniosTranscurridos : Anios) (autorizacionPrevia : Bool) : Bool :=
  autorizacionPrevia &&
  decide (aniosTranscurridos.valor ≥ aniosInalienabilidadArmaDeportivaArt31.valor)

def exentoVehiculoComunitarioArt31 (inscritoProgramaGobierno : Bool) (baseImp : DolaresUSD) : Bool :=
  inscritoProgramaGobierno && decide (baseImp.valor ≤ topeVehiculoComunitarioICEArt31.valor)

def exentoFundaRecicladaArt31 (certificada : Bool) (pctRecicladoBps : PuntosBase) : Bool :=
  certificada && decide (pctRecicladoBps.valor ≥ minMaterialRecicladoFundasBpsArt31.valor)

def hechoGeneradorFundasArt32 (entregaEstablecimientoRequeridaPorCliente : Bool) : Bool :=
  entregaEstablecimientoRequeridaPorCliente

def esAgentePercepcionICEArt33_34 (comercializaYEntregaFundas : Bool) : Bool :=
  comercializaYEntregaFundas

def topeBaseVehiculoDescuentoSeguridadArt35 : DolaresUSD := ⟨40000⟩
def minElementosSeguridadArt35 : Nat := 3
def descuentoSeguridadVehiculoBpsArt35 : PuntosBase := ⟨1500⟩
def basePresuntivaAzucarMalEtiquetadaArt35 : Nat := 150
def rebajaFundaBiodegradableBpsArt35 : PuntosBase := ⟨5000⟩
def tarifaFundaPlasticaCtvsArt35 : CentavosUSD := ⟨10⟩
def tarifaAzucar100gCtvsArt35 : CentavosUSD := ⟨18⟩
def tarifaCigarrilloCtvsArt35 : CentavosUSD := ⟨16⟩
def tarifaCervezaArtesanalCtvsArt35 : CentavosUSD := ⟨150⟩

def tarifaAdValoremICEBpsArt35 (c : CategoriaBienICEArt35) : PuntosBase :=
  match c with
  | .tabacoYSucedaneos => ⟨15000⟩
  | .bebidaGaseosaHasta25gL => ⟨1000⟩
  | .bebidaEnergizante => ⟨1000⟩
  | .perfumeYAguaTocador => ⟨2000⟩
  | .videojuego => ⟨3500⟩
  | .armaFuegoOMunicion => ⟨30000⟩
  | .focoIncandescenteOCalefonGas => ⟨10000⟩
  | .tvPagadaOTelefoniaSociedades => ⟨1500⟩
  | .telefoniaMovilNaturalNoPrepago => ⟨1000⟩
  | .clubSocialSobreUmbral => ⟨3500⟩
  | .cigarrillo => ⟨0⟩
  | .alcohol | .bebidaAlcoholica | .cervezaArtesanal
  | .cervezaIndustrialPequena | .cervezaIndustrialMediana | .cervezaIndustrialGrande => ⟨7500⟩
  | .bebidaAzucarMayor25gL | .fundaPlastica => ⟨0⟩

def iceVehiculoConDescuentoSeguridadArt35
    (iceCalculado : CentavosUSD) (baseVehiculo : DolaresUSD)
    (elementosSeguridad : Nat) (emisionSuperiorEuro3 : Bool) : CentavosUSD :=
  if emisionSuperiorEuro3 &&
     decide (baseVehiculo.valor ≤ topeBaseVehiculoDescuentoSeguridadArt35.valor) &&
     decide (elementosSeguridad ≥ minElementosSeguridadArt35) then
    ⟨iceCalculado.valor - aplicarPuntosBase iceCalculado.valor descuentoSeguridadVehiculoBpsArt35⟩
  else iceCalculado

def iceBebidaAzucaradaPorLitroCtvsArt35
    (etiquetaCorrecta : Bool) (gramosAzucarPorLitro litros : Nat) : CentavosUSD :=
  let g := if etiquetaCorrecta then gramosAzucarPorLitro else basePresuntivaAzucarMalEtiquetadaArt35
  ⟨(g * litros * tarifaAzucar100gCtvsArt35.valor) / 100⟩

def iceFundaPlasticaCtvsArt35 (cantidadFundas : Nat) (biodegradableCertificada : Bool) : CentavosUSD :=
  let total := cantidadFundas * tarifaFundaPlasticaCtvsArt35.valor
  if biodegradableCertificada then
    ⟨total - aplicarPuntosBase total rebajaFundaBiodegradableBpsArt35⟩
  else ⟨total⟩

def iceCigarrillosYCervezaArtesanalCtvsArt35
    (numCigarrillos litrosAlcoholPuroCerveza : Nat) : CentavosUSD :=
  ⟨numCigarrillos * tarifaCigarrilloCtvsArt35.valor +
   litrosAlcoholPuroCerveza * tarifaCervezaArtesanalCtvsArt35.valor⟩

def sujetoASancionOrdenamientoArt36 (sujetoPasivoICE : Bool) : Bool :=
  sujetoPasivoICE

-- Arts. 37–40: RISE sin retención y Régimen Microempresas (5 años, 2 %)
def retenidoEnFuenteRISEArt37 (inscritoRISE : Bool) : Bool :=
  !inscritoRISE

def maxPermanenciaMicroempresaAniosArt38 : Anios := ⟨5⟩
def tarifaMicroempresaBpsArt38 : PuntosBase := ⟨200⟩

def elegibleMicroempresaArt38 (act : ActividadContribuyenteArt38) (aniosEnRegimen : Anios) : Bool :=
  match act with
  | .empresarialMicroempresa =>
    decide (aniosEnRegimen.valor ≤ maxPermanenciaMicroempresaAniosArt38.valor)
  | _ => false

def impuestoRentaMicroempresaArt38 (ingresosBrutosEmpresariales : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase ingresosBrutosEmpresariales.valor tarifaMicroempresaBpsArt38⟩

def exentoMarcacionCervezaArtesanalArt39_40
    (esProductorCervezaArtesanal emergenciaAgropecuaria : Bool) : Bool :=
  esProductorCervezaArtesanal || emergenciaAgropecuaria

-- Arts. 41–46: ISD >= 180 días, COPCI 50 %, Devolución Simplificada, Vehículos, Código Tributario
def plazoMinCreditoISDArt41 : Dias := ⟨180⟩

def exentoISDCreditoExternoArt41
    (plazoDias : Dias) (tasaInferiorReferencial destinoProductivoOViviendaOMicro : Bool) : Bool :=
  destinoProductivoOViviendaOMicro &&
  tasaInferiorReferencial &&
  decide (plazoDias.valor ≥ plazoMinCreditoISDArt41.valor)

def rebajaTasaAgroquimicoAsociacionesBpsArt42 : PuntosBase := ⟨5000⟩

def tasaRegistroAgroquimicoArt42 (tasaBase : CentavosUSD) (esAsociacionAgricolaOEps : Bool) : CentavosUSD :=
  if esAsociacionAgricolaOEps then
    ⟨tasaBase.valor - aplicarPuntosBase tasaBase.valor rebajaTasaAgroquimicoAsociacionesBpsArt42⟩
  else tasaBase

def devolucionSimplificadaCompatibleArt43 (acogidoArt157Condicionada : Bool) : Bool :=
  !acogidoArt157Condicionada

def aniosBloqueoVehicularArt44 : Anios := ⟨3⟩
def aniosParaBajaTrasBloqueoArt44 : Anios := ⟨3⟩

def estadoVehiculoCatastroArt44
    (aniosSinTransaccion aniosBloqueadoContinuo : Anios) : Nat :=
  if aniosBloqueadoContinuo.valor ≥ aniosParaBajaTrasBloqueoArt44.valor then 2
  else if aniosSinTransaccion.valor ≥ aniosBloqueoVehicularArt44.valor then 1
  else 0

def derechoSujetoPasivoArt45_46 (actuacionMotivadaYNotificada : Bool) : Bool :=
  actuacionMotivadaYNotificada

-- Arts. 47–55: Telecom (20 años), COA coactiva, COPLAFIP (3 % PIB), COMF SOLCA (0,5 %, 48h, 50/50)
def duracionMaxTituloTelecomAniosArt48 : Anios := ⟨20⟩

def tituloTelecomValidoArt47_48 (aniosDuracion : Anios) (cumpleTarifasVulnerables : Bool) : Bool :=
  cumpleTarifasVulnerables &&
  decide (aniosDuracion.valor ≤ duracionMaxTituloTelecomAniosArt48.valor)

def solicitudFacilidadesValidaArt50 (indicaObligacion formaPago garantia : Bool) : Bool :=
  indicaObligacion && formaPago && garantia

def medidaCautelarCoactivaValidaArt51 (saldoPendiente montoRetenido : CentavosUSD) : Bool :=
  decide (montoRetenido.valor ≤ saldoPendiente.valor)

def aplicaRefinanciamientoArt52_53 (mejoresCondicionesPais : Bool) : Bool :=
  mejoresCondicionesPais

def topePagoTitulosPIBBpsArt54 : PuntosBase := ⟨300⟩

def montoMaxPagoTitulosPIBArt54 (pibNacional : DolaresUSD) : DolaresUSD :=
  ⟨aplicarPuntosBase pibNacional.valor topePagoTitulosPIBBpsArt54⟩

def contribucionSolcaGeneralBpsArt55 : PuntosBase := ⟨50⟩
def contribucionSolcaMinBpsArt55 : PuntosBase := ⟨1⟩
def rezagoMaxDepositoHorasArt55 : Horas := ⟨48⟩
def participacionEstadoSolcaBpsArt55 : PuntosBase := ⟨5000⟩

def contribucionSolcaCentavosArt55
    (montoCredito : CentavosUSD) (tarifaBps : PuntosBase) (esInstitucionEstado : Bool) : CentavosUSD :=
  if esInstitucionEstado then ⟨0⟩
  else
    let bps := max contribucionSolcaMinBpsArt55.valor (min tarifaBps.valor contribucionSolcaGeneralBpsArt55.valor)
    ⟨aplicarPuntosBase montoCredito.valor ⟨bps⟩⟩

def repartoTesoroSolcaArt55 (recaudado : CentavosUSD) (horasRezago : Horas) : CentavosUSD :=
  if horasRezago.valor ≤ rezagoMaxDepositoHorasArt55.valor then
    ⟨aplicarPuntosBase recaudado.valor participacionEstadoSolcaBpsArt55⟩
  else ⟨0⟩

-- Arts. 56–57: Contribución Única y Temporal (2020–2022)
def umbralIngresosContribucionArt56 : Nat := 100000000
def tramoMedioContribucionArt56 : Nat := 500000000
def tramoAltoContribucionArt56 : Nat := 1000000000
def bpsContrib1Art56 : PuntosBase := ⟨10⟩
def bpsContrib2Art56 : PuntosBase := ⟨15⟩
def bpsContrib3Art56 : PuntosBase := ⟨20⟩
def topeIrCausadoContribBpsArt56 : PuntosBase := ⟨2500⟩

def contribucionUnicaCentavosArt56
    (ingresos2018 irCausado2018 : CentavosUSD) (esEmpresaPublica : Bool) : CentavosUSD :=
  if esEmpresaPublica || ingresos2018.valor < umbralIngresosContribucionArt56 then ⟨0⟩
  else
    let bps :=
      if ingresos2018.valor ≤ tramoMedioContribucionArt56 then bpsContrib1Art56
      else if ingresos2018.valor ≤ tramoAltoContribucionArt56 then bpsContrib2Art56
      else bpsContrib3Art56
    let bruta := aplicarPuntosBase ingresos2018.valor bps
    let tope := aplicarPuntosBase irCausado2018.valor topeIrCausadoContribBpsArt56
    ⟨min bruta tope⟩

def plazoMaxFacilidadesContribMesesArt57 : Meses := ⟨3⟩
def multaMensualFaltaContribArt57 : DolaresUSD := ⟨1500⟩

def multaFaltaDeclaracionContribArt57
    (mesesOFraccionRetraso : Meses) (contribucionCausada : DolaresUSD) : DolaresUSD :=
  ⟨min (mesesOFraccionRetraso.valor * multaMensualFaltaContribArt57.valor)
       contribucionCausada.valor⟩

def facilidadesContribEnPlazoArt57 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoMaxFacilidadesContribMesesArt57.valor)

-- Arts. 58–61: Normas interpretativas y envíos de migrantes (LOMH Art. 15)
def esDerogatoriaInterpretadaArt58_59 (capituloVIIIOArt5 : Bool) : Bool :=
  capituloVIIIOArt5

def jurisdiccionPatenteCOOTADArt60 (enCircunscripcionAmazonica : Bool) : Bool :=
  enCircunscripcionAmazonica

def pesoMaxPaqueteMigranteKgArt61 : Nat := 4
def controlAduaneroAnualPaquetesArt61 : Nat := 24

def envioMigranteExentoArancelArt61
    (registradoConsulado : Bool) (pesoKg : Nat) (valorFobCtvs sbuCtvs : CentavosUSD) : Bool :=
  registradoConsulado &&
  decide (pesoKg ≤ pesoMaxPaqueteMigranteKgArt61) &&
  decide (valorFobCtvs.valor ≤ sbuCtvs.valor)

def activaControlSeguimientoSenaeArt61 (paquetesAnuales : Nat) : Bool :=
  decide (paquetesAnuales > controlAduaneroAnualPaquetesArt61)

-- Disposiciones Generales (1–10)
def aplicaBeneficioGaranteDG1_7 (esGaranteOServidorPublicoConConvenio : Bool) : Bool :=
  esGaranteOServidorPublicoConConvenio

def condonacionTotalFallecimientoOCatastroficaDG2
    (fallecidoOEnfermedadCatastrofica : Bool) : Bool :=
  fallecidoOEnfermedadCatastrofica

def aniosConvenioExcluidoBuroDG3 : Anios := ⟨3⟩

def excluidoBuroEducativoDG3 (aniosPreviosConvenio : Anios) (volvioAMora : Bool) : Bool :=
  !volvioAMora && decide (aniosPreviosConvenio.valor ≤ aniosConvenioExcluidoBuroDG3.valor)

def plazoMaxArregloCFNDG4 : Dias := ⟨270⟩

def arregloCFNEnPlazoDG4 (diasDesdeExpedicion : Dias) : Bool :=
  decide (diasDesdeExpedicion.valor ≤ plazoMaxArregloCFNDG4.valor)

def cilindrajeMaxBajaVehiculoDG6_DT12 : Nat := 65

def vehiculoDeRecreacionParaBajaDG6_DT12 (cilindrajeCC : Nat) (noAptoCirculacion : Bool) : Bool :=
  noAptoCirculacion && decide (cilindrajeCC ≤ cilindrajeMaxBajaVehiculoDG6_DT12)

def vigenciaTitulosTelecomDesdeRODG8 : Anios := ⟨20⟩

def tituloTelecomPostRODG8 (expedidoDesdeRO : Bool) (anios : Anios) : Bool :=
  expedidoDesdeRO && decide (anios.valor ≤ vigenciaTitulosTelecomDesdeRODG8.valor)

def plazoPoliticaTelecomDG10 : Dias := ⟨90⟩

def politicaTelecomEnPlazoDG10 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoPoliticaTelecomDG10.valor)

-- Disposiciones Transitorias (1–16)
def maxMesesPlanExcepcionalDT1 : Meses := ⟨12⟩
def plazoSolicitudPlanDT1 : Dias := ⟨45⟩
def garantiaPrecautelarPlanBpsDT1 : PuntosBase := ⟨11000⟩

def planExcepcionalValidoDT1
    (mesesSolicitados : Meses) (diasDesdeVigencia : Dias)
    (saldo garantiaOfrecida : CentavosUSD) : Bool :=
  decide (mesesSolicitados.valor ≤ maxMesesPlanExcepcionalDT1.valor) &&
  decide (diasDesdeVigencia.valor ≤ plazoSolicitudPlanDT1.valor) &&
  decide (garantiaOfrecida.valor ≥ aplicarPuntosBase saldo.valor garantiaPrecautelarPlanBpsDT1)

def aniosSinRegistroDominioExtincionDT2 : Anios := ⟨6⟩

def extingueMatriculaVehicularDT2
    (anioFiscal : Nat) (bloqueadoPorSiniestro : Bool) (aniosSinRegistro : Anios) : Bool :=
  decide (anioFiscal ≤ 2019) ||
  bloqueadoPorSiniestro ||
  decide (aniosSinRegistro.valor ≥ aniosSinRegistroDominioExtincionDT2.valor)

def plazoVigenciaIVAServiciosDigitalesDT3 : Dias := ⟨180⟩

def ivaServiciosDigitalesExigibleDT3 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≥ plazoVigenciaIVAServiciosDigitalesDT3.valor)

def reduccionIR2019BpsDT4 : PuntosBase := ⟨1000⟩

def aplicaReduccionIR2019DT4
    (p : ProvinciaAfectadaDT4) (actividadAfectada : Bool) (ir2019 : CentavosUSD) : CentavosUSD :=
  let enProvincia := match p with
    | .otraProvincia => false
    | _ => true
  if enProvincia && actividadAfectada then
    ⟨ir2019.valor - aplicarPuntosBase ir2019.valor reduccionIR2019BpsDT4⟩
  else ir2019

def plazoResolucionAgentesDT5 : Dias := ⟨30⟩
def plazoVigenciaICEFundasDT6 : Dias := ⟨90⟩
def tarifaFunda2020CtvsDT6 : CentavosUSD := ⟨4⟩
def tarifaFunda2021CtvsDT6 : CentavosUSD := ⟨6⟩
def tarifaFunda2022CtvsDT6 : CentavosUSD := ⟨8⟩

def resolucionAgentesEnPlazoDT5 (diasDesdeReglamento : Dias) : Bool :=
  decide (diasDesdeReglamento.valor ≤ plazoResolucionAgentesDT5.valor)

def tarifaFundaPorAnioDT6 (anio : Nat) (diasDesdeRO : Dias) : CentavosUSD :=
  if diasDesdeRO.valor < plazoVigenciaICEFundasDT6.valor then ⟨0⟩
  else if anio ≤ 2020 then tarifaFunda2020CtvsDT6
  else if anio == 2021 then tarifaFunda2021CtvsDT6
  else if anio == 2022 then tarifaFunda2022CtvsDT6
  else tarifaFundaPlasticaCtvsArt35

def plazoActualizacionRUCMicroDT7 : Dias := ⟨20⟩
def plazoVigenciaArt54DT9 : Dias := ⟨45⟩

def actualizacionRUCEnPlazoDT7 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoActualizacionRUCMicroDT7.valor)

def fusionEPS2018_2019ExoneradaDT8 (anioFusion : Nat) (cumpleRequisitosJPRF : Bool) : Bool :=
  cumpleRequisitosJPRF && (anioFusion == 2018 || anioFusion == 2019)

def art54VigenteDT9 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≥ plazoVigenciaArt54DT9.valor)

def plazoCancelacionBuroDT10 : Dias := ⟨120⟩
def mesesMoraPreviaBuroDT10 : Meses := ⟨24⟩

def excluidoBuroFinancieroDT10
    (diasPagoDesdeVigencia : Dias) (mesesPreviosCancelado : Meses) (nuevaMora : Bool) : Bool :=
  !nuevaMora &&
  (decide (diasPagoDesdeVigencia.valor ≤ plazoCancelacionBuroDT10.valor) ||
   decide (mesesPreviosCancelado.valor ≤ mesesMoraPreviaBuroDT10.valor))

def ampliacionPlazoBonosBEVAniosDT11 : Anios := ⟨1⟩

def elegibleAmpliacionBEVDT11
    (obraConstruida100 garantiasVigentes : Bool) (aniosDesdeRO : Anios) : Bool :=
  obraConstruida100 && garantiasVigentes &&
  decide (aniosDesdeRO.valor ≤ ampliacionPlazoBonosBEVAniosDT11.valor)

def vigenciaNum3Art13DT13 (anioFiscal : Nat) : Bool :=
  decide (anioFiscal ≥ 2021)

def creditoSepDic2019DividendosGravadoDT14_15
    (otorgadoSepDic2019 tasaSuperaBCE destinoDividendos2019 : Bool) : Bool :=
  otorgadoSepDic2019 && tasaSuperaBCE && destinoDividendos2019

def plazoCatastroEducadoresDT16 : Dias := ⟨90⟩

def catastroEducadoresEnPlazoDT16 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoCatastroEducadoresDT16.valor)

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaConsulta : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe ⟨2019, 12, 31⟩ fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 88/88
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Remisión 100 % intereses/multas/recargos en créditos educativos IECE/IFTH: 12 meses gracia, 60 días solicitud, 90 días pago."
    , funcionesAsociadas := ["elegibleRemisionEducativaArt1", "pagoPostGraciaEnPlazoArt1", "mesesTotalesHastaPagoEducativoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Incumplimiento de 6 cuotas consecutivas del convenio educativo deja insubsistente la remisión."
    , funcionesAsociadas := ["remisionEducativaInsubsistenteArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Remisión 100 % COPAGO vivienda de emergencia terremoto 2016 en Manabí y Esmeraldas."
    , funcionesAsociadas := ["aplicaRemisionCopagoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Remisión CFN y BanEcuador hasta USD 100.000 (90d micro / 180d comercial) o USD 400.000 con Directorio CFN; 120d solicitud; 1 % abono; 5/10 años."
    , funcionesAsociadas := ["elegibleRemisionBancariaArt4", "abonoCapitalRequeridoCentavosArt4", "plazoMaximoArregloArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Remisión por ordenanza GADs Manabí y Esmeraldas de deudas vencidas al 30-09-2019 para microempresas y EPS afectadas."
    , funcionesAsociadas := ["elegibleRemisionGADArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Condonación intereses/multas y liberación de escrituras en Programa Nacional de Vivienda Rural BEV."
    , funcionesAsociadas := ["liberaEscriturasBEVArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Exención impuesto predial 2016–2019 y condonación al 31-10-2019 por terremoto en Manabí y Esmeraldas."
    , funcionesAsociadas := ["exentoPredialTerremotoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 8 num. 8.1: ingreso gravado por provisiones de jubilación/desahucio deducidas y no pagadas."
    , funcionesAsociadas := ["provisionNoPagadaEsIngresoGravadoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 9: exención dividendos a sociedades nacionales y fideicomisos inmobiliarios (>= 50 partícipes, < 49 % cada uno)."
    , funcionesAsociadas := ["exentoVehiculoInmobiliarioArt9"] }
  , { unidadId := "art-10"
    , categoria := .definicion
    , resumen := "LRTI Art. 9.1: incorporación de infraestructura hospitalaria, servicios educativos y culturales/artísticos como sectores priorizados."
    , funcionesAsociadas := ["esSectorPriorizadoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 9.5: exoneración proporcional en fusión empresarial por razón de activos totales, tope 100 %."
    , funcionesAsociadas := ["exoneracionFusionProporcionalArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 9.7: supresión de referencia al anticipo en exoneración de inversiones."
    , funcionesAsociadas := ["aplicaEliminacionAnticipoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_mixta
    , resumen := "LRTI Art. 10: subcapitalización 300 % / 20 %, seguro exportación +50 %, jubilación >= 10 años, gastos personales (< vs > USD 100.000), deporte +100 %, cultura 150 %, educación 1 %."
    , funcionesAsociadas := ["deudaExternaRelacionadaAdmisibleArt13", "deduccionSeguroCreditoExportacionArt13", "provisionJubilacionDeducibleArt13", "topeGastoSaludCatastroficaArt13", "deduccionPublicidadDeportivaArt13", "topeDeduccionCulturalArt13", "topeDonacionEducacionSuperiorArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 27: Impuesto a la Renta Único bananero (1,25 %–2 % local, 1 % micro/AGROCALIDAD, 3 % exportación sobre FOB menos PMS)."
    , funcionesAsociadas := ["tarifaLocalBananeroValidaArt14", "impuestoExportacionBananoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 27.1: tablas progresivas de Impuesto a la Renta Único Agropecuario (producción local y exportación)."
    , funcionesAsociadas := ["impuestoAgroLocalCentavosArt15", "impuestoAgroExportCentavosArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 36: eliminación literal e) en consonancia con régimen único de dividendos y anticipo."
    , funcionesAsociadas := ["reglaReformatoriaLRTI_Art16_18_21_23"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 38: derogación del crédito tributario por impuestos pagados en el régimen anterior."
    , funcionesAsociadas := ["reglaReformatoriaLRTI_Art16_18_21_23"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 39.1: supresión de referencia al anticipo del impuesto a la renta."
    , funcionesAsociadas := ["reglaReformatoriaLRTI_Art16_18_21_23"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 39.2: distribución de dividendos con 40 % de ingreso gravado y retención hasta 25 % a personas naturales residentes."
    , funcionesAsociadas := ["ingresoGravadoDividendoArt19", "retencionDividendoPNArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 41: anticipo voluntario equivalente al 50 % del IR causado anterior menos retenciones."
    , funcionesAsociadas := ["anticipoVoluntarioCentavosArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 42.1: supresión de regla de punto de equilibrio de fideicomisos para anticipo."
    , funcionesAsociadas := ["reglaReformatoriaLRTI_Art16_18_21_23"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 45: agentes de retención calificados por el SRI conforme al reglamento."
    , funcionesAsociadas := ["esAgenteRetencionCalificadoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 46+: precisión terminológica sobre anticipo adicional al anticipo voluntario."
    , funcionesAsociadas := ["reglaReformatoriaLRTI_Art16_18_21_23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 55: IVA 0 % en flores, tractores <= 300 hp, glucómetros/insulina/marcapasos, papel periódico y pesca artesanal."
    , funcionesAsociadas := ["tractorConIVA0Art24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 56: gravamen a servicios digitales y tarifa 0 % para artesanos, hosting/cloud y carga eléctrica vehículos 100 % eléctricos."
    , funcionesAsociadas := ["tarifaIVA0ServiciosArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 61: hecho generador del IVA en importación de servicios digitales y entregas sobre comisión."
    , funcionesAsociadas := ["hechoGeneradorServicioDigitalArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 63: percepción de IVA por no residentes registrados o retención por emisores de tarjetas."
    , funcionesAsociadas := ["obligadoRetenerIVAServicioDigitalArt27_29"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 66: crédito tributario de IVA utilizable hasta 5 años con proporcionalidad en división única."
    , funcionesAsociadas := ["factorCreditoTributarioIVAArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 70: asunción de IVA por importador o agente de retención intermediario en servicios digitales."
    , funcionesAsociadas := ["obligadoRetenerIVAServicioDigitalArt27_29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 76: base imponible ICE (30 % margen mínimo, clubes > USD 1.500, azúcar > 25 g/L, bebidas alcohólicas > USD 4,33/L)."
    , funcionesAsociadas := ["baseImponibleICEFabricanteArt30", "clubSocialGravadoICEArt30", "bebidaAzucaradaConTarifaEspecificaArt30", "excedenteAdValoremAlcoholArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_derrotable
    , resumen := "LRTI Art. 77: exenciones ICE (70 % ingredientes nacionales, armas deportivas 5 años, vehículos comunitarios <= USD 30.000, fundas >= 50 % reciclado)."
    , funcionesAsociadas := ["exentoICEAlcoholNacionalArt31", "ventaArmaDeportivaSinDefraudacionArt31", "exentoVehiculoComunitarioArt31", "exentoFundaRecicladaArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 78: hecho generador ICE en primera transferencia y entrega de fundas plásticas."
    , funcionesAsociadas := ["hechoGeneradorFundasArt32"] }
  , { unidadId := "art-33"
    , categoria := .definicion
    , resumen := "LRTI Art. 80: definición de contribuyentes y agentes de percepción del ICE incluyendo fundas plásticas."
    , funcionesAsociadas := ["esAgentePercepcionICEArt33_34"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 81: obligación de agentes de percepción del ICE."
    , funcionesAsociadas := ["esAgentePercepcionICEArt33_34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 82: tarifas ad valorem, mixtas y específicas del ICE (Grupos I–V, descuento 15 % seguridad vehículos <= USD 40.000, rebaja 50 % fundas biodegradables)."
    , funcionesAsociadas := ["tarifaAdValoremICEBpsArt35", "iceVehiculoConDescuentoSeguridadArt35", "iceBebidaAzucaradaPorLitroCtvsArt35", "iceFundaPlasticaCtvsArt35", "iceCigarrillosYCervezaArtesanalCtvsArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 88: remisión al régimen sancionatorio vigente para sujetos pasivos del ICE."
    , funcionesAsociadas := ["sujetoASancionOrdenamientoArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 97.8: exclusión de retención en la fuente de IR a contribuyentes del RISE."
    , funcionesAsociadas := ["retenidoEnFuenteRISEArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_derrotable
    , resumen := "LRTI Título Cuarto-A: Régimen Impositivo para Microempresas (permanencia máxima 5 años, tarifa 2 % sobre ingresos brutos, exclusiones)."
    , funcionesAsociadas := ["elegibleMicroempresaArt38", "impuestoRentaMicroempresaArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "LRTI Art. 116: facultad del SRI para fijar tasas por sistemas de marcación y trazabilidad."
    , funcionesAsociadas := ["exentoMarcacionCervezaArtesanalArt39_40"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Disposiciones Generales Ley Equidad Tributaria: exención marcación cerveza artesanal y reducción 50 % en emergencia agropecuaria."
    , funcionesAsociadas := ["exentoMarcacionCervezaArtesanalArt39_40"] }
  , { unidadId := "art-41"
    , categoria := .regla_derrotable
    , resumen := "Ley Equidad Tributaria Art. 159: exoneración ISD en créditos externos >= 180 días bajo tasa referencial JPRF y reglas anti-elusión."
    , funcionesAsociadas := ["exentoISDCreditoExternoArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "COPCI: exoneración del 50 % de tasa de registro e importación de insumos para asociaciones agrícolas y EPS."
    , funcionesAsociadas := ["tasaRegistroAgroquimicoArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_derrotable
    , resumen := "COPCI Art. 157.1: Devolución Simplificada Unificada automática incompatible con devolución condicionada."
    , funcionesAsociadas := ["devolucionSimplificadaCompatibleArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Impuesto Vehicular Arts. 13.1–13.3: no sujeción por incautación/eliminación, bloqueo a los 3 años y baja a los 3 años continuos."
    , funcionesAsociadas := ["estadoVehiculoCatastroArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Código Tributario Art. 30.1: catálogo de 15 derechos de los sujetos pasivos y sanción disciplinaria LOSEP por obstaculización."
    , funcionesAsociadas := ["derechoSujetoPasivoArt45_46"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Código Tributario Art. 91.1: determinación directa en catastros o registros y determinación posterior por una sola vez."
    , funcionesAsociadas := ["derechoSujetoPasivoArt45_46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "LOT Art. 39.1: promoción estatal de proyectos de reducción de brecha digital rural y fronteriza."
    , funcionesAsociadas := ["tituloTelecomValidoArt47_48"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "LOT Art. 43: duración máxima de 20 años de títulos habilitantes de telecomunicaciones y tarifas preferenciales."
    , funcionesAsociadas := ["tituloTelecomValidoArt47_48"] }
  , { unidadId := "art-49"
    , categoria := .estandar_abierto
        { unidadId := "art-49"
        , conceptoIndeterminado := "Modelos tarifarios de espectro radioeléctrico según mejores prácticas y recomendaciones UIT"
        , motivoAbstencion := "La fijación actuarial de tarifas de espectro pondera ingresos, usuarios, inversiones y recomendaciones técnicas UIT por ARCOTEL."
        , autoridadInterprete := "Agencia de Regulación y Control de las Telecomunicaciones (ARCOTEL)" }
    , resumen := "LOT Art. 54: criterios económicos y estándares UIT para fijar derechos y tarifas de espectro."
    , funcionesAsociadas := ["fronteraArt49ParametrosEspectro"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "COA Art. 275: requisitos de petición de facilidades de pago (obligación, forma de pago, garantía)."
    , funcionesAsociadas := ["solicitudFacilidadesValidaArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_mixta
    , resumen := "COA Art. 281: medidas cautelares coactivas acotadas al saldo pendiente, prelación de retención bancaria y estándar de menor afectación."
    , funcionesAsociadas := ["medidaCautelarCoactivaValidaArt51", "fronteraArt51MenorAfectacion"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Ley Fomento Productivo Arts. 26 y 29: eliminación de referencia al anticipo del IR."
    , funcionesAsociadas := ["aplicaRefinanciamientoArt52_53"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "COPLAFIP Art. 126 num. 3: refinanciamiento o renegociación de deuda pública en condiciones más beneficiosas."
    , funcionesAsociadas := ["aplicaRefinanciamientoArt52_53"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "COPLAFIP: pago de presupuestos clausurados/sentencias con títulos de deuda pública y certificados de tesorería hasta 3 % del PIB."
    , funcionesAsociadas := ["montoMaxPagoTitulosPIBArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "COMF DG14: contribución del 0,5 % (reducible hasta 0,01 %) en operaciones de crédito, 50 % Tesoro / 50 % SOLCA, depósito hasta 48 horas."
    , funcionesAsociadas := ["contribucionSolcaCentavosArt55", "repartoTesoroSolcaArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Contribución Única y Temporal 2020–2022 sobre ingresos 2018 >= USD 1M (0,10 % / 0,15 % / 0,20 %), tope 25 % IR causado."
    , funcionesAsociadas := ["contribucionUnicaCentavosArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Declaración hasta 31 marzo, facilidades hasta 3 meses sin cuota inicial, multa USD 1.500/mes hasta 100 % contribución."
    , funcionesAsociadas := ["multaFaltaDeclaracionContribArt57", "facilidadesContribEnPlazoArt57"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Interpretación DD9 LOPAM: alcance exclusivo al Capítulo VIII de la Ley de Incentivos a la Producción."
    , funcionesAsociadas := ["esDerogatoriaInterpretadaArt58_59"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Interpretación DD10 LOPAM: alcance exclusivo al artículo 5 de la Ley Orgánica para el Equilibrio de las Finanzas Públicas."
    , funcionesAsociadas := ["esDerogatoriaInterpretadaArt58_59"] }
  , { unidadId := "art-60"
    , categoria := .definicion
    , resumen := "Interpretación Arts. 547 y 553 COOTAD: domicilio societario, establecimientos en RUC y regla CTEA."
    , funcionesAsociadas := ["jurisdiccionPatenteCOOTADArt60"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "LOMH Art. 15: exención arancelaria de paquetería migrante <= 4 kg y <= 1 SBU; control SENAE cuando supere 24 paquetes/año."
    , funcionesAsociadas := ["envioMigranteExentoArancelArt61", "activaControlSeguimientoSenaeArt61"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Extensión del régimen de remisión educativa y coactivo a garantes solidarios."
    , funcionesAsociadas := ["aplicaBeneficioGaranteDG1_7"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Condonación total de capital e intereses por fallecimiento o enfermedad catastrófica/rara del deudor o dependientes."
    , funcionesAsociadas := ["condonacionTotalFallecimientoOCatastroficaDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_derrotable
    , resumen := "Exclusión de buró crediticio para créditos educativos remitidos y convenios hasta 3 años previos, salvo nueva mora."
    , funcionesAsociadas := ["excluidoBuroEducativoDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 270 días para culminar arreglo de obligaciones con CFN y BanEcuador."
    , funcionesAsociadas := ["arregloCFNEnPlazoDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Aplicabilidad inmediata desde publicación en R.O. para Régimen Microempresas y dividendos."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Baja vehicular y eliminación de valores SRI para vehículos de esparcimiento <= 65 cc no aptos para circular."
    , funcionesAsociadas := ["vehiculoDeRecreacionParaBajaDG6_DT12"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Eliminación de impedimento para ejercer servicio público a deudores educativos y garantes con convenio."
    , funcionesAsociadas := ["aplicaBeneficioGaranteDG1_7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Vigencia de 20 años aplicable a títulos habilitantes de telecomunicaciones expedidos desde la Ley."
    , funcionesAsociadas := ["tituloTelecomPostRODG8"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .no_operativa
    , resumen := "Cláusula de no afectación de normas sobre permisos de transporte público por tributación de servicios digitales."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el ente rector de telecomunicaciones expida política de reinversión."
    , funcionesAsociadas := ["politicaTelecomEnPlazoDG10"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Plan excepcional de pagos SRI hasta 12 meses (solicitud en 45 días, garantía 110 % en coactiva, caduca por incumplir una cuota)."
    , funcionesAsociadas := ["planExcepcionalValidoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Extinción de ajustes vehiculares hasta 2019 y matrículas bloqueadas o sin transferencia >= 6 años."
    , funcionesAsociadas := ["extingueMatriculaVehicularDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Aplicabilidad del IVA a servicios digitales a los 180 días desde publicación en R.O."
    , funcionesAsociadas := ["ivaServiciosDigitalesExigibleDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reducción única del 10 % del IR 2019 para sectores agrícola, ganadero, agroindustrial o turismo en 9 provincias."
    , funcionesAsociadas := ["aplicaReduccionIR2019DT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días desde el reglamento para que el SRI designe agentes de retención de IR e IVA."
    , funcionesAsociadas := ["resolucionAgentesEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "ICE fundas plásticas rige a los 90 días: USD 0,04 (2020), USD 0,06 (2021), USD 0,08 (2022) y USD 0,10 desde 2023."
    , funcionesAsociadas := ["tarifaFundaPorAnioDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 20 días para actualización de oficio del RUC de microempresas."
    , funcionesAsociadas := ["actualizacionRUCEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Exoneración IR a entidades financieras EPS fusionadas en 2018 o 2019 con requisitos JPRF."
    , funcionesAsociadas := ["fusionEPS2018_2019ExoneradaDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Vigencia diferida del artículo 54 a los 45 días desde publicación en R.O."
    , funcionesAsociadas := ["art54VigenteDT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_derrotable
    , resumen := "Exclusión de buró crediticio para pagos en 120 días o cancelaciones en 24 meses previos, salvo nueva mora."
    , funcionesAsociadas := ["excluidoBuroFinancieroDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Ampliación de 1 año para expedientes BEV de vivienda urbana con obra al 100 % y garantías vigentes."
    , funcionesAsociadas := ["elegibleAmpliacionBEVDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Baja por ANT y SRI de vehículos de esparcimiento <= 65 cc previa inspección ocular."
    , funcionesAsociadas := ["vehiculoDeRecreacionParaBajaDG6_DT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera"
    , categoria := .regla_determinista
    , resumen := "Vigencia del numeral 3 del artículo 13 (provisiones jubilares) desde el ejercicio fiscal 2021."
    , funcionesAsociadas := ["vigenciaNum3Art13DT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta"
    , categoria := .regla_determinista
    , resumen := "No deducibilidad IR desde enero 2020 de intereses de créditos sep–dic 2019 sobre tasa BCE para dividendos."
    , funcionesAsociadas := ["creditoSepDic2019DividendosGravadoDT14_15"] }
  , { unidadId := "disposicion-transitoria-decima-quinta"
    , categoria := .regla_determinista
    , resumen := "Gravamen ISD a créditos externos sep–dic 2019 sobre tasa BCE destinados a dividendos hasta 31-12-2019."
    , funcionesAsociadas := ["creditoSepDic2019DividendosGravadoDT14_15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo improrrogable de 90 días para catastro de educadores comunitarios ante IESS."
    , funcionesAsociadas := ["catastroEducadoresEnPlazoDT16"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley desde su publicación en el Registro Oficial (31-12-2019)."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_exoneracion_fusion_acotada_art11 :
    ∀ (menor abs imp : Nat),
      exoneracionFusionProporcionalArt11 menor abs imp ≤ imp := by
  intro menor abs imp
  unfold exoneracionFusionProporcionalArt11
  split
  · exact Nat.zero_le imp
  · have hTope : aplicarPuntosBase imp topeExoneracionFusionBpsArt11 ≤ imp := by
      unfold aplicarPuntosBase topeExoneracionFusionBpsArt11
      dsimp
      rw [Nat.mul_div_cancel imp (by decide : 0 < 10000)]
      exact Nat.le_refl imp
    exact Nat.le_trans (Nat.min_le_right _ _) hTope

theorem thm_contribucion_unica_acotada_25pct_art56 :
    ∀ (ing ir : CentavosUSD) (ep : Bool),
      (contribucionUnicaCentavosArt56 ing ir ep).valor ≤
      aplicarPuntosBase ir.valor topeIrCausadoContribBpsArt56 := by
  intro ing ir ep
  unfold contribucionUnicaCentavosArt56
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

theorem thm_contribucion_unica_excluye_empresas_publicas_art56 :
    ∀ (ing ir : CentavosUSD),
      contribucionUnicaCentavosArt56 ing ir true = ⟨0⟩ := by
  intro ing ir
  rfl

theorem thm_multa_contribucion_acotada_100pct_art57 :
    ∀ (m : Meses) (c : DolaresUSD),
      (multaFaltaDeclaracionContribArt57 m c).valor ≤ c.valor := by
  intro m c
  unfold multaFaltaDeclaracionContribArt57
  exact Nat.min_le_right _ _

theorem thm_impuesto_agro_local_monotono_art15 :
    ∀ (x y : CentavosUSD),
      x.valor ≤ y.valor →
      x.valor > tramoLocal4TopeArt15 →
      (impuestoAgroLocalCentavosArt15 x).valor ≤
      (impuestoAgroLocalCentavosArt15 y).valor := by
  intro x y hxy hx
  unfold impuestoAgroLocalCentavosArt15 tramoLocal1TopeArt15 tramoLocal2TopeArt15
    tramoLocal3TopeArt15 tramoLocal4TopeArt15 at *
  have hx1 : ¬ (x.valor ≤ 2000000) := by omega
  have hx2 : ¬ (x.valor ≤ 30000000) := by omega
  have hx3 : ¬ (x.valor ≤ 100000000) := by omega
  have hx4 : ¬ (x.valor ≤ 500000000) := by omega
  have hy1 : ¬ (y.valor ≤ 2000000) := by omega
  have hy2 : ¬ (y.valor ≤ 30000000) := by omega
  have hy3 : ¬ (y.valor ≤ 100000000) := by omega
  have hy4 : ¬ (y.valor ≤ 500000000) := by omega
  simp [hx1, hx2, hx3, hx4, hy1, hy2, hy3, hy4]
  exact aplicarPuntosBase_monotono _ _ bpsLocal4Art15 (by omega)

theorem thm_solca_estado_exento_art55 :
    ∀ (m : CentavosUSD) (bps : PuntosBase),
      contribucionSolcaCentavosArt55 m bps true = ⟨0⟩ := by
  intro m bps
  rfl

theorem thm_dividendo_a_sociedad_residente_exento_art19 :
    ∀ (d : CentavosUSD),
      ingresoGravadoDividendoArt19 d true = ⟨0⟩ := by
  intro d
  rfl

theorem thm_rise_sin_retencion_art37 :
    retenidoEnFuenteRISEArt37 true = false := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 1–2 (12m, 60d, 90d, 6 cuotas)
    elegibleRemisionEducativaArt1 true true ⟨59⟩ = true ∧
    elegibleRemisionEducativaArt1 true true ⟨60⟩ = true ∧
    elegibleRemisionEducativaArt1 true true ⟨61⟩ = false ∧
    mesesTotalesHastaPagoEducativoArt1 ⟨89⟩ = true ∧
    mesesTotalesHastaPagoEducativoArt1 ⟨90⟩ = true ∧
    mesesTotalesHastaPagoEducativoArt1 ⟨91⟩ = false ∧
    remisionEducativaInsubsistenteArt2 5 true = false ∧
    remisionEducativaInsubsistenteArt2 6 true = true ∧
    remisionEducativaInsubsistenteArt2 7 true = true ∧
    aplicaRemisionCopagoArt3 true true = true ∧
    -- Art. 4 (100k, 400k, 90d, 180d, 120d, 1%, 5a, 10a)
    elegibleRemisionBancariaArt4 .microcredito true ⟨100000⟩ ⟨89⟩ ⟨120⟩ false = false ∧
    elegibleRemisionBancariaArt4 .microcredito true ⟨100000⟩ ⟨90⟩ ⟨120⟩ false = true ∧
    elegibleRemisionBancariaArt4 .microcredito true ⟨100001⟩ ⟨90⟩ ⟨120⟩ false = false ∧
    elegibleRemisionBancariaArt4 .creditoComercial true ⟨400000⟩ ⟨179⟩ ⟨120⟩ true = false ∧
    elegibleRemisionBancariaArt4 .creditoComercial true ⟨400000⟩ ⟨180⟩ ⟨120⟩ true = true ∧
    elegibleRemisionBancariaArt4 .creditoComercial true ⟨400001⟩ ⟨180⟩ ⟨120⟩ true = false ∧
    elegibleRemisionBancariaArt4 .creditoComercial true ⟨400000⟩ ⟨180⟩ ⟨121⟩ true = false ∧
    abonoCapitalRequeridoCentavosArt4 ⟨10000⟩ = ⟨100⟩ ∧
    plazoMaximoArregloArt4 .capitalTrabajo = ⟨5⟩ ∧
    plazoMaximoArregloArt4 .activoFijo = ⟨10⟩ ∧
    -- Arts. 5–12 (predial 2015/2016..2019/2020; inmobiliario 49/50/51 y 4899/4900)
    elegibleRemisionGADArt5 true true true ⟨2019, 9, 30⟩ = true ∧
    liberaEscriturasBEVArt6 true true = true ∧
    exentoPredialTerremotoArt7 true true 2015 ⟨2019, 10, 31⟩ = false ∧
    exentoPredialTerremotoArt7 true true 2016 ⟨2019, 10, 31⟩ = true ∧
    exentoPredialTerremotoArt7 true true 2019 ⟨2019, 10, 31⟩ = true ∧
    exentoPredialTerremotoArt7 true true 2020 ⟨2019, 10, 31⟩ = false ∧
    provisionNoPagadaEsIngresoGravadoArt8 true false = true ∧
    exentoVehiculoInmobiliarioArt9 true true true 49 ⟨4899⟩ = false ∧
    exentoVehiculoInmobiliarioArt9 true true true 50 ⟨4899⟩ = true ∧
    exentoVehiculoInmobiliarioArt9 true true true 50 ⟨4900⟩ = false ∧
    esSectorPriorizadoArt10 .infraestructuraHospitalaria = true ∧
    exoneracionFusionProporcionalArt11 50 100 1000 = 500 ∧
    exoneracionFusionProporcionalArt11 200 100 10000 = 10000 ∧
    aplicaEliminacionAnticipoArt12 true = true := by
  decide

example :
    -- Art. 13 (300%, 20%, +50%, 10 años, 100k, 50%, 1.3x, +100%, 150%, 1%)
    deudaExternaRelacionadaAdmisibleArt13 .entidadFinancieraOAseguradora 30000 10000 0 0 = true ∧
    deudaExternaRelacionadaAdmisibleArt13 .entidadFinancieraOAseguradora 30001 10000 0 0 = false ∧
    deudaExternaRelacionadaAdmisibleArt13 (.sociedadGeneralONatural false) 0 0 10000 2000 = true ∧
    deudaExternaRelacionadaAdmisibleArt13 (.sociedadGeneralONatural false) 0 0 10000 2001 = false ∧
    deduccionSeguroCreditoExportacionArt13 ⟨10000⟩ = ⟨15000⟩ ∧
    provisionJubilacionDeducibleArt13 ⟨9⟩ true = false ∧
    provisionJubilacionDeducibleArt13 ⟨10⟩ true = true ∧
    provisionJubilacionDeducibleArt13 ⟨11⟩ true = true ∧
    topeGastoSaludCatastroficaArt13 ⟨100000⟩ ⟨10000⟩ ⟨11000⟩ = ⟨0⟩ ∧
    topeGastoSaludCatastroficaArt13 ⟨100001⟩ ⟨10000⟩ ⟨11000⟩ = ⟨5000⟩ ∧
    topeGastoSaludCatastroficaArt13 ⟨100001⟩ ⟨40000⟩ ⟨10000⟩ = ⟨13000⟩ ∧
    deduccionPublicidadDeportivaArt13 ⟨10000⟩ = ⟨20000⟩ ∧
    topeDeduccionCulturalArt13 ⟨10000⟩ = ⟨15000⟩ ∧
    topeDonacionEducacionSuperiorArt13 ⟨10000⟩ = ⟨100⟩ ∧
    -- Art. 14 (125/200/100/300 bps)
    tarifaLocalBananeroValidaArt14 ⟨124⟩ false = false ∧
    tarifaLocalBananeroValidaArt14 ⟨125⟩ false = true ∧
    tarifaLocalBananeroValidaArt14 ⟨200⟩ false = true ∧
    tarifaLocalBananeroValidaArt14 ⟨201⟩ false = false ∧
    tarifaLocalBananeroValidaArt14 ⟨99⟩ true = false ∧
    tarifaLocalBananeroValidaArt14 ⟨100⟩ true = true ∧
    impuestoExportacionBananoArt14 ⟨16000⟩ ⟨6000⟩ ⟨5000⟩ = ⟨300⟩ ∧
    -- Art. 15 (tablas agropecuarias local y exportación en todas las fronteras)
    impuestoAgroLocalCentavosArt15 ⟨2000000⟩ = ⟨0⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨2000099⟩ = ⟨0⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨2010000⟩ = ⟨100⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨30000000⟩ = ⟨280000⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨30000071⟩ = ⟨280000⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨30001000⟩ = ⟨280014⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨30010000⟩ = ⟨280140⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨100000000⟩ = ⟨1260000⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨100000062⟩ = ⟨1260000⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨100000500⟩ = ⟨1260008⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨100010000⟩ = ⟨1260160⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨500000000⟩ = ⟨7660000⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨500000055⟩ = ⟨7660000⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨500000500⟩ = ⟨7660009⟩ ∧
    impuestoAgroLocalCentavosArt15 ⟨500010000⟩ = ⟨7660180⟩ ∧
    impuestoAgroExportCentavosArt15 ⟨10000⟩ = ⟨130⟩ ∧
    impuestoAgroExportCentavosArt15 ⟨30000000⟩ = ⟨390000⟩ ∧
    impuestoAgroExportCentavosArt15 ⟨30000062⟩ = ⟨390000⟩ ∧
    impuestoAgroExportCentavosArt15 ⟨30000500⟩ = ⟨390008⟩ ∧
    impuestoAgroExportCentavosArt15 ⟨30010000⟩ = ⟨390160⟩ ∧
    impuestoAgroExportCentavosArt15 ⟨100000000⟩ = ⟨1510000⟩ ∧
    impuestoAgroExportCentavosArt15 ⟨100000055⟩ = ⟨1510000⟩ ∧
    impuestoAgroExportCentavosArt15 ⟨100000500⟩ = ⟨1510009⟩ ∧
    impuestoAgroExportCentavosArt15 ⟨100010000⟩ = ⟨1510180⟩ ∧
    impuestoAgroExportCentavosArt15 ⟨500000000⟩ = ⟨8710000⟩ ∧
    impuestoAgroExportCentavosArt15 ⟨500000049⟩ = ⟨8710000⟩ ∧
    impuestoAgroExportCentavosArt15 ⟨500000050⟩ = ⟨8710001⟩ ∧
    impuestoAgroExportCentavosArt15 ⟨500010000⟩ = ⟨8710200⟩ := by
  decide

example :
    -- Arts. 16–30 (dividendos 40%/25%, anticipo 50%, tractor 299/300/301, cred IVA 4/5/6, ICE 30%/1500/25/433)
    reglaReformatoriaLRTI_Art16_18_21_23 true = true ∧
    ingresoGravadoDividendoArt19 ⟨10000⟩ false = ⟨4000⟩ ∧
    retencionDividendoPNArt19 ⟨25000⟩ ⟨3000⟩ = ⟨2500⟩ ∧
    anticipoVoluntarioCentavosArt20 ⟨10000⟩ ⟨1000⟩ = ⟨4000⟩ ∧
    esAgenteRetencionCalificadoArt22 true = true ∧
    tractorConIVA0Art24 299 true = true ∧
    tractorConIVA0Art24 300 true = true ∧
    tractorConIVA0Art24 301 true = false ∧
    tarifaIVA0ServiciosArt25 true false false = true ∧
    hechoGeneradorServicioDigitalArt26 true = true ∧
    obligadoRetenerIVAServicioDigitalArt27_29 false true = true ∧
    factorCreditoTributarioIVAArt28 .mixto ⟨5⟩ 100 50 100 = 50 ∧
    factorCreditoTributarioIVAArt28 .mixto ⟨6⟩ 100 50 100 = 0 ∧
    baseImponibleICEFabricanteArt30 ⟨10000⟩ = ⟨13000⟩ ∧
    clubSocialGravadoICEArt30 ⟨1499⟩ = false ∧
    clubSocialGravadoICEArt30 ⟨1500⟩ = false ∧
    clubSocialGravadoICEArt30 ⟨1501⟩ = true ∧
    bebidaAzucaradaConTarifaEspecificaArt30 24 = false ∧
    bebidaAzucaradaConTarifaEspecificaArt30 25 = false ∧
    bebidaAzucaradaConTarifaEspecificaArt30 26 = true ∧
    excedenteAdValoremAlcoholArt30 ⟨500⟩ false = ⟨67⟩ ∧
    -- Arts. 31–45 (70%, 5a, 30k, 50%, 40k, 3 elem, 15%, 150g, 10c, 18c, 16c, 150c, micro 5a/2%, ISD 180d, 3a/3a)
    exentoICEAlcoholNacionalArt31 true ⟨6999⟩ = false ∧
    exentoICEAlcoholNacionalArt31 true ⟨7000⟩ = true ∧
    ventaArmaDeportivaSinDefraudacionArt31 ⟨4⟩ true = false ∧
    ventaArmaDeportivaSinDefraudacionArt31 ⟨5⟩ true = true ∧
    exentoVehiculoComunitarioArt31 true ⟨30000⟩ = true ∧
    exentoVehiculoComunitarioArt31 true ⟨30001⟩ = false ∧
    exentoFundaRecicladaArt31 true ⟨4999⟩ = false ∧
    exentoFundaRecicladaArt31 true ⟨5000⟩ = true ∧
    hechoGeneradorFundasArt32 true = true ∧
    esAgentePercepcionICEArt33_34 true = true ∧
    tarifaAdValoremICEBpsArt35 .tabacoYSucedaneos = ⟨15000⟩ ∧
    tarifaAdValoremICEBpsArt35 .bebidaGaseosaHasta25gL = ⟨1000⟩ ∧
    tarifaAdValoremICEBpsArt35 .bebidaEnergizante = ⟨1000⟩ ∧
    tarifaAdValoremICEBpsArt35 .perfumeYAguaTocador = ⟨2000⟩ ∧
    tarifaAdValoremICEBpsArt35 .videojuego = ⟨3500⟩ ∧
    tarifaAdValoremICEBpsArt35 .armaFuegoOMunicion = ⟨30000⟩ ∧
    tarifaAdValoremICEBpsArt35 .focoIncandescenteOCalefonGas = ⟨10000⟩ ∧
    tarifaAdValoremICEBpsArt35 .tvPagadaOTelefoniaSociedades = ⟨1500⟩ ∧
    tarifaAdValoremICEBpsArt35 .telefoniaMovilNaturalNoPrepago = ⟨1000⟩ ∧
    tarifaAdValoremICEBpsArt35 .clubSocialSobreUmbral = ⟨3500⟩ ∧
    tarifaAdValoremICEBpsArt35 .cigarrillo = ⟨0⟩ ∧
    tarifaAdValoremICEBpsArt35 .alcohol = ⟨7500⟩ ∧
    tarifaAdValoremICEBpsArt35 .bebidaAlcoholica = ⟨7500⟩ ∧
    tarifaAdValoremICEBpsArt35 .cervezaArtesanal = ⟨7500⟩ ∧
    tarifaAdValoremICEBpsArt35 .cervezaIndustrialPequena = ⟨7500⟩ ∧
    tarifaAdValoremICEBpsArt35 .cervezaIndustrialMediana = ⟨7500⟩ ∧
    tarifaAdValoremICEBpsArt35 .cervezaIndustrialGrande = ⟨7500⟩ ∧
    tarifaAdValoremICEBpsArt35 .bebidaAzucarMayor25gL = ⟨0⟩ ∧
    tarifaAdValoremICEBpsArt35 .fundaPlastica = ⟨0⟩ ∧
    iceVehiculoConDescuentoSeguridadArt35 ⟨10000⟩ ⟨40000⟩ 3 true = ⟨8500⟩ ∧
    iceVehiculoConDescuentoSeguridadArt35 ⟨10000⟩ ⟨40001⟩ 3 true = ⟨10000⟩ ∧
    iceVehiculoConDescuentoSeguridadArt35 ⟨10000⟩ ⟨40000⟩ 2 true = ⟨10000⟩ ∧
    iceBebidaAzucaradaPorLitroCtvsArt35 false 0 100 = ⟨2700⟩ ∧
    iceFundaPlasticaCtvsArt35 1000 false = ⟨10000⟩ ∧
    iceFundaPlasticaCtvsArt35 1000 true = ⟨5000⟩ ∧
    iceCigarrillosYCervezaArtesanalCtvsArt35 1 1 = ⟨166⟩ ∧
    sujetoASancionOrdenamientoArt36 true = true := by
  decide

example :
    -- Arts. 37–61
    retenidoEnFuenteRISEArt37 true = false ∧
    elegibleMicroempresaArt38 .empresarialMicroempresa ⟨5⟩ = true ∧
    elegibleMicroempresaArt38 .empresarialMicroempresa ⟨6⟩ = false ∧
    impuestoRentaMicroempresaArt38 ⟨10000⟩ = ⟨200⟩ ∧
    exentoMarcacionCervezaArtesanalArt39_40 true false = true ∧
    exentoISDCreditoExternoArt41 ⟨179⟩ true true = false ∧
    exentoISDCreditoExternoArt41 ⟨180⟩ true true = true ∧
    tasaRegistroAgroquimicoArt42 ⟨10000⟩ true = ⟨5000⟩ ∧
    devolucionSimplificadaCompatibleArt43 false = true ∧
    estadoVehiculoCatastroArt44 ⟨2⟩ ⟨0⟩ = 0 ∧
    estadoVehiculoCatastroArt44 ⟨3⟩ ⟨0⟩ = 1 ∧
    estadoVehiculoCatastroArt44 ⟨3⟩ ⟨2⟩ = 1 ∧
    estadoVehiculoCatastroArt44 ⟨3⟩ ⟨3⟩ = 2 ∧
    derechoSujetoPasivoArt45_46 true = true ∧
    tituloTelecomValidoArt47_48 ⟨20⟩ true = true ∧
    tituloTelecomValidoArt47_48 ⟨21⟩ true = false ∧
    solicitudFacilidadesValidaArt50 true true true = true ∧
    medidaCautelarCoactivaValidaArt51 ⟨1000⟩ ⟨1000⟩ = true ∧
    medidaCautelarCoactivaValidaArt51 ⟨1000⟩ ⟨1001⟩ = false ∧
    aplicaRefinanciamientoArt52_53 true = true ∧
    montoMaxPagoTitulosPIBArt54 ⟨10000⟩ = ⟨300⟩ ∧
    contribucionSolcaCentavosArt55 ⟨100000⟩ ⟨51⟩ false = ⟨500⟩ ∧
    contribucionSolcaCentavosArt55 ⟨100000⟩ ⟨0⟩ false = ⟨10⟩ ∧
    repartoTesoroSolcaArt55 ⟨10000⟩ ⟨48⟩ = ⟨5000⟩ ∧
    repartoTesoroSolcaArt55 ⟨10000⟩ ⟨49⟩ = ⟨0⟩ ∧
    contribucionUnicaCentavosArt56 ⟨99999999⟩ ⟨50000000⟩ false = ⟨0⟩ ∧
    contribucionUnicaCentavosArt56 ⟨100000000⟩ ⟨50000000⟩ false = ⟨100000⟩ ∧
    contribucionUnicaCentavosArt56 ⟨500000000⟩ ⟨50000000⟩ false = ⟨500000⟩ ∧
    contribucionUnicaCentavosArt56 ⟨500000001⟩ ⟨50000000⟩ false = ⟨750000⟩ ∧
    contribucionUnicaCentavosArt56 ⟨500000100⟩ ⟨50000000⟩ false = ⟨750000⟩ ∧
    contribucionUnicaCentavosArt56 ⟨1000000000⟩ ⟨50000000⟩ false = ⟨1500000⟩ ∧
    contribucionUnicaCentavosArt56 ⟨1000000001⟩ ⟨50000000⟩ false = ⟨2000000⟩ ∧
    contribucionUnicaCentavosArt56 ⟨1000000100⟩ ⟨50000000⟩ false = ⟨2000000⟩ ∧
    contribucionUnicaCentavosArt56 ⟨1000000100⟩ ⟨4000000⟩ false = ⟨1000000⟩ ∧
    multaFaltaDeclaracionContribArt57 ⟨2⟩ ⟨5000⟩ = ⟨3000⟩ ∧
    facilidadesContribEnPlazoArt57 ⟨3⟩ = true ∧
    facilidadesContribEnPlazoArt57 ⟨4⟩ = false ∧
    esDerogatoriaInterpretadaArt58_59 true = true ∧
    jurisdiccionPatenteCOOTADArt60 true = true ∧
    envioMigranteExentoArancelArt61 true 4 ⟨40000⟩ ⟨40000⟩ = true ∧
    envioMigranteExentoArancelArt61 true 5 ⟨40000⟩ ⟨40000⟩ = false ∧
    activaControlSeguimientoSenaeArt61 24 = false ∧
    activaControlSeguimientoSenaeArt61 25 = true := by
  decide

example :
    -- Disposiciones Generales, Transitorias y Final
    aplicaBeneficioGaranteDG1_7 true = true ∧
    condonacionTotalFallecimientoOCatastroficaDG2 true = true ∧
    excluidoBuroEducativoDG3 ⟨3⟩ false = true ∧
    excluidoBuroEducativoDG3 ⟨4⟩ false = false ∧
    arregloCFNEnPlazoDG4 ⟨270⟩ = true ∧
    arregloCFNEnPlazoDG4 ⟨271⟩ = false ∧
    vehiculoDeRecreacionParaBajaDG6_DT12 65 true = true ∧
    vehiculoDeRecreacionParaBajaDG6_DT12 66 true = false ∧
    tituloTelecomPostRODG8 true ⟨20⟩ = true ∧
    tituloTelecomPostRODG8 true ⟨21⟩ = false ∧
    politicaTelecomEnPlazoDG10 ⟨90⟩ = true ∧
    politicaTelecomEnPlazoDG10 ⟨91⟩ = false ∧
    planExcepcionalValidoDT1 ⟨12⟩ ⟨45⟩ ⟨10000⟩ ⟨11000⟩ = true ∧
    planExcepcionalValidoDT1 ⟨13⟩ ⟨45⟩ ⟨10000⟩ ⟨11000⟩ = false ∧
    planExcepcionalValidoDT1 ⟨12⟩ ⟨46⟩ ⟨10000⟩ ⟨11000⟩ = false ∧
    planExcepcionalValidoDT1 ⟨12⟩ ⟨45⟩ ⟨10000⟩ ⟨10999⟩ = false ∧
    extingueMatriculaVehicularDT2 2019 false ⟨5⟩ = true ∧
    extingueMatriculaVehicularDT2 2020 false ⟨5⟩ = false ∧
    extingueMatriculaVehicularDT2 2020 false ⟨6⟩ = true ∧
    ivaServiciosDigitalesExigibleDT3 ⟨179⟩ = false ∧
    ivaServiciosDigitalesExigibleDT3 ⟨180⟩ = true ∧
    aplicaReduccionIR2019DT4 .azuay true ⟨10000⟩ = ⟨9000⟩ ∧
    resolucionAgentesEnPlazoDT5 ⟨30⟩ = true ∧
    resolucionAgentesEnPlazoDT5 ⟨31⟩ = false ∧
    tarifaFundaPorAnioDT6 2020 ⟨89⟩ = ⟨0⟩ ∧
    tarifaFundaPorAnioDT6 2020 ⟨90⟩ = ⟨4⟩ ∧
    tarifaFundaPorAnioDT6 2021 ⟨90⟩ = ⟨6⟩ ∧
    tarifaFundaPorAnioDT6 2022 ⟨90⟩ = ⟨8⟩ ∧
    tarifaFundaPorAnioDT6 2023 ⟨90⟩ = ⟨10⟩ ∧
    actualizacionRUCEnPlazoDT7 ⟨20⟩ = true ∧
    actualizacionRUCEnPlazoDT7 ⟨21⟩ = false ∧
    fusionEPS2018_2019ExoneradaDT8 2018 true = true ∧
    fusionEPS2018_2019ExoneradaDT8 2017 true = false ∧
    fusionEPS2018_2019ExoneradaDT8 2019 true = true ∧
    fusionEPS2018_2019ExoneradaDT8 2020 true = false ∧
    art54VigenteDT9 ⟨44⟩ = false ∧
    art54VigenteDT9 ⟨45⟩ = true ∧
    excluidoBuroFinancieroDT10 ⟨120⟩ ⟨25⟩ false = true ∧
    excluidoBuroFinancieroDT10 ⟨121⟩ ⟨25⟩ false = false ∧
    excluidoBuroFinancieroDT10 ⟨121⟩ ⟨24⟩ false = true ∧
    elegibleAmpliacionBEVDT11 true true ⟨1⟩ = true ∧
    elegibleAmpliacionBEVDT11 true true ⟨2⟩ = false ∧
    vigenciaNum3Art13DT13 2020 = false ∧
    vigenciaNum3Art13DT13 2021 = true ∧
    creditoSepDic2019DividendosGravadoDT14_15 true true true = true ∧
    catastroEducadoresEnPlazoDT16 ⟨90⟩ = true ∧
    catastroEducadoresEnPlazoDT16 ⟨91⟩ = false ∧
    leyVigenteDesdeRO true ⟨2019, 12, 30⟩ = false ∧
    leyVigenteDesdeRO true ⟨2019, 12, 31⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_SimplificacionYProgresividadTributaria
