import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_CierreDeLaCrisisBancariaDe

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para el Cierre de la Crisis Bancaria de 1999**
(R.O. 188, Suplemento, 20-02-2014; 54/54 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cobertura exacta del 100 % de las 54 unidades del corpus oficial, con tipos de dominio
  jurídico, funciones ejecutables para plazos, tasas, recálculos, prelación, exenciones,
  fideicomisos, déficit patrimonial y sanciones, teoremas universales `∀` no tautológicos
  y verificación exhaustiva de fronteras (`x-1`, `x`, `x+1`).
-/

namespace LeyesEc.Fase7B.NivelB.LO_CierreDeLaCrisisBancariaDe

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (54/54 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 54
  , fechaVigenciaDesde := 20140220
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-2-1"
  , "art-3"
  , "art-4"
  , "art-4-1"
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
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-24"
  , "art-25"
  , "art-26"
  , "art-27"
  , "art-28"
  , "art-28-1"
  , "art-28-2"
  , "art-28-3"
  , "art-29"
  , "art-29-1"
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
  , "disposicion-general-undecima"
  , "disposicion-general-innum-1"
  , "disposicion-general-duodecima"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-transitoria-unica"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OrigenActivoCrisis where
  | resolucionJB2009_1427
  | decretoEjecutivo705_2015
  | dacionEnPagoBCE
  | fideicomisoAGDCFN
  | origenIndeterminadoDNCR
  deriving DecidableEq, Repr, BEq

inductive TipoBienTransferible where
  | inmuebleUrbano
  | inmuebleRustico
  | bienMuebleOCartera
  | vehiculo
  | bienCultural
  | derechosFiduciariosConInmueble
  | participacionMinoritariaFideicomiso
  deriving DecidableEq, Repr, BEq

inductive EntidadDestinataria where
  | inmobiliarSTGISP
  | magapMAG
  | bancoCentralBCE
  | ministerioCultura
  | segunReglamentoBienes
  deriving DecidableEq, Repr, BEq

inductive EstadoCompaniaCedida where
  | activa
  | inactivaConActivos
  | inactivaSinActivos
  | enLiquidacionSinActivos
  deriving DecidableEq, Repr, BEq

inductive TipoAccionValoracionArt8 where
  | inmuebleAvaluoCatastral
  | accionCotizadaEnBolsa
  | accionNoCotizadaEnBolsa
  deriving DecidableEq, Repr, BEq

inductive BaseValoracionArt8 where
  | avaluoCatastral
  | valorMercado
  | valorEnLibros
  deriving DecidableEq, Repr, BEq

inductive CategoriaAcreenciaArt9a11 where
  | depositoNoVinculadoAtencionPrioritaria
  | depositoNoVinculadoGeneral
  | laboralYJubilarSentenciaPrevia
  | pasivoCaptadoNoVinculado
  | depositoVinculadoOCreditoVinculado
  | depositoSectorPublico
  | valorReportadoAGDaUGEDEP
  | excedenteSobre75000OPrivadaNoContemplada
  | entreInstitucionesExtintas
  deriving DecidableEq, Repr, BEq

inductive MedioPagoPublicoArt12 where
  | certificadoPasivosGarantizadosCPG
  | certificadoDepositoReprogramadoCDR
  | acreenciaDepositaria
  | tituloValorMinisterioFinanzas
  deriving DecidableEq, Repr, BEq

inductive MedioPagoDeudorArt18 where
  | efectivo
  | chequeCertificado
  | compensacionAcreenciaNoVinculada
  | dacionPagoInmuebleGarantia
  | dacionPagoMuebleGarantia
  | cpgOCdrOAcreenciaDepositaria
  deriving DecidableEq, Repr, BEq

inductive SituacionLeasingArt14 where
  | bienRestituidoPorFaltaPago
  | pagadoTotalConOpcionCompra
  | enGoceDeudorOHerederoOGarante
  deriving DecidableEq, Repr, BEq

inductive ResultadoLeasingArt14 where
  | obligacionExtinta
  | transferirBienAlDeudor
  | convertirAOperacionCartera
  deriving DecidableEq, Repr, BEq

inductive TipoObligacionArt24 where
  | noCrediticia
  | crediticia
  deriving DecidableEq, Repr, BEq

inductive TipoCostoFinancieroDG12 where
  | bonosAGDReportoBCE
  | bonosEstadoDepositosGarantizados
  | recursosAGDoFinanzas
  | sinRecursosEstatales
  | reestructuracionYLiquidacion
  deriving DecidableEq, Repr, BEq

inductive RangoPrelacionDR1 where
  | trabajadoresEInstitucionesEstadoIESS
  | entidadLiquidadoraEmpresaAccionista
  | acreedorHipotecarioOFideicomisoUOtros
  deriving DecidableEq, Repr, BEq

inductive OrganoCompetenteLey where
  | juntaBancaria
  | superintendenciaBancosSeguros
  | superintendenciaCompanias
  | bancoCentralEcuador
  | corporacionFinancieraNacional
  | ugedep
  | fiscaliaYContraloria
  | ministerioRelacionesExteriores
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos en reglas mixtas)
-- ============================================================================

def fronteraArt14SanaCritica : FormalisationBoundary :=
  { unidadId := "art-14"
  , conceptoIndeterminado :=
      "Sana crítica, pertinencia/conducencia probatoria y duda razonable en favor del deudor"
  , motivoAbstencion :=
      "La ponderación probatoria bajo reglas de sana crítica y duda razonable requiere apreciación casuística de documentos por la autoridad administrativa."
  , autoridadInterprete :=
      "Banco Central del Ecuador o Corporación Financiera Nacional"
  }

def fronteraArt22PruebasSubsanacion : FormalisationBoundary :=
  { unidadId := "art-22"
  , conceptoIndeterminado :=
      "Pruebas pertinentes y suficientes para rectificar errores de fondo o forma en cifras"
  , motivoAbstencion :=
      "La suficiencia y pertinencia de la prueba documental conforme al CPC depende del expediente concreto."
  , autoridadInterprete :=
      "Banco Central del Ecuador previo informe del área responsable"
  }

def fronteraDG10Responsabilidades : FormalisationBoundary :=
  { unidadId := "disposicion-general-decima"
  , conceptoIndeterminado :=
      "Acciones u omisiones que contravengan el ordenamiento jurídico o mal uso de información privilegiada"
  , motivoAbstencion :=
      "La determinación de responsabilidad penal, administrativa o civil exige investigación de Fiscalía, Contraloría y órganos jurisdiccionales."
  , autoridadInterprete :=
      "Fiscalía General, Contraloría General del Estado y jueces competentes"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Terminación de fideicomisos y plazos de liquidación/transferencia
def plazoLiquidacionFideicomisosBCEArt1 : Dias := ⟨120⟩
def plazoAdicionalTransferenciaFiduciariasArt1 : Dias := ⟨150⟩

def fideicomisoTerminaPlenoDerechoArt1 (o : OrigenActivoCrisis) : Bool :=
  match o with
  | .resolucionJB2009_1427 => true
  | .decretoEjecutivo705_2015 => true
  | .dacionEnPagoBCE => true
  | .fideicomisoAGDCFN => true
  | .origenIndeterminadoDNCR => false

def liquidacionFideicomisoEnPlazoBCEArt1 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoLiquidacionFideicomisosBCEArt1.valor)

def transferenciaFiduciariaEnPlazoArt1 (diasDesdeLiquidacionBCE : Dias) : Bool :=
  decide (diasDesdeLiquidacionBCE.valor ≤ plazoAdicionalTransferenciaFiduciariasArt1.valor)

def clausulaLimitanteOHonorariosValidaArt1 (limitaTransferencia cobraHonorarios : Bool) : Bool :=
  !(limitaTransferencia || cobraHonorarios)

def destinatarioTransferenciaArt1 (b : TipoBienTransferible) : EntidadDestinataria :=
  match b with
  | .inmuebleUrbano => .inmobiliarSTGISP
  | .inmuebleRustico => .magapMAG
  | .bienMuebleOCartera => .bancoCentralBCE
  | .vehiculo => .inmobiliarSTGISP
  | .bienCultural => .ministerioCultura
  | .derechosFiduciariosConInmueble => .inmobiliarSTGISP
  | .participacionMinoritariaFideicomiso => .inmobiliarSTGISP

-- Art. 2: Registro gratuito y certificados en 60 días
def plazoCertificadoRegistroArt2 : Dias := ⟨60⟩

def certificadoRegistradorEnPlazoArt2 (diasDesdePeticion : Dias) : Bool :=
  decide (diasDesdePeticion.valor ≤ plazoCertificadoRegistroArt2.valor)

def costoRegistroPropiedadArt2 (_inmuebleCubierto : Bool) : CentavosUSD := ⟨0⟩

-- Art. 2-1: Bienes muebles, vehículos (2 meses) y bienes culturales (3 meses)
def plazoVehiculosMesesArt2_1 : Meses := ⟨2⟩
def plazoCulturalesMesesArt2_1 : Meses := ⟨3⟩

def transferenciaVehiculosEnPlazoArt2_1 (mesesDesdePromulgacion : Meses) : Bool :=
  decide (mesesDesdePromulgacion.valor ≤ plazoVehiculosMesesArt2_1.valor)

def transferenciaCulturalesEnPlazoArt2_1 (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesDesdeVigencia.valor ≤ plazoCulturalesMesesArt2_1.valor)

def destinoBienMuebleArt2_1 (o : OrigenActivoCrisis) (b : TipoBienTransferible) : EntidadDestinataria :=
  match o, b with
  | .origenIndeterminadoDNCR, .vehiculo => .segunReglamentoBienes
  | _, .vehiculo => .inmobiliarSTGISP
  | _, .bienCultural => .ministerioCultura
  | _, _ => .segunReglamentoBienes

-- Art. 3: Nulidad de transferencias privadas posteriores sin autorización del BCE
def transferenciaPrivadaValidaArt3
    (posteriorResoluciones2009 autorizadaPorBCE : Bool) : Bool :=
  if !posteriorResoluciones2009 then true else autorizadaPorBCE

-- Art. 4: Compañías cedidas (30d inscripción, 30d cesión ministerio, 90d cancelación SuperCías)
def plazoInscripcionAccionesArt4 : Dias := ⟨30⟩
def plazoCesionMinisterioActivasArt4 : Dias := ⟨30⟩
def plazoCancelacionSuperCiasArt4 : Dias := ⟨90⟩

def inscripcionAccionesEnPlazoArt4 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoInscripcionAccionesArt4.valor)

def cesionMinisterioEnPlazoArt4 (diasAdicionales : Dias) : Bool :=
  decide (diasAdicionales.valor ≤ plazoCesionMinisterioActivasArt4.valor)

def cancelacionSuperCiasEnPlazoArt4 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoCancelacionSuperCiasArt4.valor)

def companiaCancelaPlenoDerechoArt4 (estado : EstadoCompaniaCedida) : Bool :=
  match estado with
  | .inactivaSinActivos => true
  | .enLiquidacionSinActivos => true
  | .activa => false
  | .inactivaConActivos => false

def obligacionesSRISuperCiasCobrablesArt4 (_estado : EstadoCompaniaCedida) : Bool := false

def liquidacionPatronalIESSArt4 (capitalIESS _interesesMoratorios _multas : CentavosUSD) : CentavosUSD :=
  capitalIESS

-- Art. 4-1: Subasta/remate de acciones activas en 1 año
def plazoSubastaAccionesAniosArt4_1 : Anios := ⟨1⟩

def subastaAccionesEnPlazoArt4_1 (aniosDesdePromulgacion : Anios) : Bool :=
  decide (aniosDesdePromulgacion.valor ≤ plazoSubastaAccionesAniosArt4_1.valor)

-- Art. 5: Exención total de tributos, multas, expensas y honorarios de restitución
def tributosTransferenciaActivosArt5 (_tributoOriginal _interes : CentavosUSD) : CentavosUSD := ⟨0⟩

def expensaConInteresesArt5 (capitalTributo : CentavosUSD) (_intereses : CentavosUSD) : CentavosUSD :=
  capitalTributo

-- Art. 6: Transferencia gratuita de inmuebles y preservación de avalúo rural
def avaluoPredioRuralAplicableArt6
    (avaluoRural avaluoUrbanoPosterior : CentavosUSD) (eraRuralEnJB2009 : Bool) : CentavosUSD :=
  if eraRuralEnJB2009 then avaluoRural else avaluoUrbanoPosterior

-- Art. 7: Bienes culturales en 180 días al Ministerio de Cultura
def plazoBienesCulturalesArt7 : Dias := ⟨180⟩

def transferenciaCulturalEnPlazoArt7 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoBienesCulturalesArt7.valor)

-- Art. 8: Provisión de recursos por Ministerio de Finanzas al BCE
def baseValoracionFinanzasArt8 (t : TipoAccionValoracionArt8) : BaseValoracionArt8 :=
  match t with
  | .inmuebleAvaluoCatastral => .avaluoCatastral
  | .accionCotizadaEnBolsa => .valorMercado
  | .accionNoCotizadaEnBolsa => .valorEnLibros

-- Art. 9: Prelación privada y tope de USD 75.000 por acreedor en 365 días
def topePagoAcreedorArt9 : DolaresUSD := ⟨75000⟩
def plazoPagoAcreenciasPrivadasArt9 : Dias := ⟨365⟩

def rangoPrelacionPrivadaArt9 (c : CategoriaAcreenciaArt9a11) : Option Nat :=
  match c with
  | .depositoNoVinculadoAtencionPrioritaria => some 1
  | .depositoNoVinculadoGeneral => some 2
  | .laboralYJubilarSentenciaPrevia => some 3
  | .pasivoCaptadoNoVinculado => some 4
  | _ => none

def elegiblePagoArt9 (c : CategoriaAcreenciaArt9a11) (juicioLaboralPrevioJB2009 : Bool) : Bool :=
  match c with
  | .depositoNoVinculadoAtencionPrioritaria => true
  | .depositoNoVinculadoGeneral => true
  | .laboralYJubilarSentenciaPrevia => juicioLaboralPrevioJB2009
  | .pasivoCaptadoNoVinculado => true
  | _ => false

def montoPagableArt9 (acreenciaDolares : DolaresUSD) (elegible : Bool) : DolaresUSD :=
  if !elegible then ⟨0⟩
  else ⟨min acreenciaDolares.valor topePagoAcreedorArt9.valor⟩

def pagoArt9EnPlazo (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoPagoAcreenciasPrivadasArt9.valor)

-- Art. 10: Prelación del Sector Público en 1 año con remanente
def plazoPagoSectorPublicoAniosArt10 : Anios := ⟨1⟩

def rangoPrelacionPublicaArt10 (c : CategoriaAcreenciaArt9a11) : Option Nat :=
  match c with
  | .depositoSectorPublico => some 1
  | .valorReportadoAGDaUGEDEP => some 2
  | _ => none

def pagoArt10EnPlazo (aniosDesdePublicacion : Anios) : Bool :=
  decide (aniosDesdePublicacion.valor ≤ plazoPagoSectorPublicoAniosArt10.valor)

-- Art. 11: Excedentes > 75.000 tras sector público; extinción entre IFIs extintas; no asunción estatal
def ordenPagoExcedenteArt11 (c : CategoriaAcreenciaArt9a11) : Nat :=
  match c with
  | .excedenteSobre75000OPrivadaNoContemplada => 3
  | .entreInstitucionesExtintas => 0
  | _ => if (rangoPrelacionPrivadaArt9 c).isSome then 1
         else if (rangoPrelacionPublicaArt10 c).isSome then 2
         else 0

def montoExcedenteArt11 (acreenciaTotal : DolaresUSD) : DolaresUSD :=
  ⟨acreenciaTotal.valor - min acreenciaTotal.valor topePagoAcreedorArt9.valor⟩

def acreenciaEntreExtintasExtinguidaArt11 (c : CategoriaAcreenciaArt9a11) : Bool :=
  match c with
  | .entreInstitucionesExtintas => true
  | _ => false

def estadoAsumeSaldoInsatisfechoArt11 : Bool := false

-- Art. 12: Registro previo sin intereses; medios de pago públicos a valor nominal
def acreedorHabilitadoArt12
    (registradoAlTraspasoBCE reconocidoPorLiquidador : Bool) : Bool :=
  registradoAlTraspasoBCE && reconocidoPorLiquidador

def interesesReconocidosAcreedoresArt12 (_monto : CentavosUSD) : CentavosUSD := ⟨0⟩

def valorRecepcionMedioPublicoArt12
    (_medio : MedioPagoPublicoArt12) (valorNominal : CentavosUSD) : CentavosUSD :=
  valorNominal

-- Art. 13: Extinción por no reclamo en 180 días y eliminación por falta de identificación
def plazoReclamoAcreenciaArt13 : Dias := ⟨180⟩

def acreenciaExtinguidaPorNoReclamoArt13 (diasDesdeConvocatoria : Dias) : Bool :=
  decide (diasDesdeConvocatoria.valor > plazoReclamoAcreenciaArt13.valor)

def acreenciaReputadaInexistenteArt13
    (tieneNombreCompleto tieneCedulaORUC : Bool) : Bool :=
  !(tieneNombreCompleto && tieneCedulaORUC)

-- Art. 14: Recálculo de cartera (5 % anual, UVC / 2.6289, abonos, compensación, plazos, leasing)
def tasaInteresAnualRecalculoArt14 : PuntosBase := ⟨500⟩
def divisorUVCDiezMilesimasArt14 : Nat := 26289
def plazoPruebasDeudorLeyArt14 : Dias := ⟨60⟩
def plazoPruebasDeudorCodigoArt14 : Dias := ⟨30⟩
def plazoRespuestaEntidadArt14 : Dias := ⟨60⟩
def prorrogaMaximaInformesArt14 : Dias := ⟨30⟩
def plazoAbsolucionEntidadPublicaArt14 : Dias := ⟨10⟩

def deudorElegibleRecalculoArt14
    (esVinculado domicilioParaisoFiscal : Bool) : Bool :=
  !esVinculado && !domicilioParaisoFiscal

def capitalUVCaUSDArt14 (capitalUVC : Nat) : DolaresUSD :=
  ⟨(capitalUVC * 10000) / divisorUVCDiezMilesimasArt14⟩

def saldoCapitalTrasAbonosArt14 (capitalInicial abonosReconocidos : CentavosUSD) : CentavosUSD :=
  ⟨capitalInicial.valor - min capitalInicial.valor abonosReconocidos.valor⟩

def remanenteAplicableOtraDeudaArt14
    (capitalInicial abonosPropios _abonosCreditoNoRedimido : CentavosUSD) : CentavosUSD :=
  ⟨abonosPropios.valor - min abonosPropios.valor capitalInicial.valor⟩

def interesRecalculoArt14
    (saldoCapital : CentavosUSD) (diasDesde2010 baseDiasAnuales : Dias) : CentavosUSD :=
  ⟨aplicarPuntosBaseProrrateo saldoCapital.valor tasaInteresAnualRecalculoArt14
    diasDesde2010.valor baseDiasAnuales.valor⟩

def totalRecalculadoArt14
    (capitalInicial abonosReconocidos : CentavosUSD)
    (diasDesde2010 baseDiasAnuales : Dias) : CentavosUSD :=
  let saldo := saldoCapitalTrasAbonosArt14 capitalInicial abonosReconocidos
  let interes := interesRecalculoArt14 saldo diasDesde2010 baseDiasAnuales
  ⟨saldo.valor + interes.valor⟩

def pruebasEnPlazoLeyArt14 (diasDesdePublicacionLey : Dias) : Bool :=
  decide (diasDesdePublicacionLey.valor ≤ plazoPruebasDeudorLeyArt14.valor)

def pruebasEnPlazoCodigoArt14 (diasDesdePublicacionCodigo : Dias) : Bool :=
  decide (diasDesdePublicacionCodigo.valor ≤ plazoPruebasDeudorCodigoArt14.valor)

def respuestaEntidadEnPlazoArt14 (diasTranscurridos : Dias) (requiereInformes : Bool) : Bool :=
  let tope := if requiereInformes
              then plazoRespuestaEntidadArt14.valor + prorrogaMaximaInformesArt14.valor
              else plazoRespuestaEntidadArt14.valor
  decide (diasTranscurridos.valor ≤ tope)

def absolucionPublicaEnPlazoArt14 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoAbsolucionEntidadPublicaArt14.valor)

def resultadoLeasingArt14 (s : SituacionLeasingArt14) : ResultadoLeasingArt14 :=
  match s with
  | .bienRestituidoPorFaltaPago => .obligacionExtinta
  | .pagadoTotalConOpcionCompra => .transferirBienAlDeudor
  | .enGoceDeudorOHerederoOGarante => .convertirAOperacionCartera

-- Art. 15: Tramos de acceso (100k / 2M), porcentajes (10% / 50% / 35%), plazos (180d, 120d/90d), 6 años, 1 año gracia, 5%
def umbralTramo1CapitalArt15 : DolaresUSD := ⟨100000⟩
def umbralTramo2CapitalArt15 : DolaresUSD := ⟨2000000⟩
def pctAbonoNuevoTramo2Art15 : PuntosBase := ⟨1000⟩
def pctAbonoPrevioTramo3Art15 : PuntosBase := ⟨5000⟩
def pctAbonoNuevoTramo3Art15 : PuntosBase := ⟨3500⟩
def plazoAbonoInicialArt15 : Dias := ⟨180⟩
def plazoSuscripcionOriginalDerogadoArt15 : Dias := ⟨120⟩
def plazoSuscripcionCodigoArt15 : Dias := ⟨90⟩
def plazoPagoSaldoAniosArt15 : Anios := ⟨6⟩
def periodoGraciaAniosArt15 : Anios := ⟨1⟩

def cumpleRequisitoAccesoArt15
    (esNoVinculado : Bool)
    (capitalInicialDolares abonosPreviosDolares abonoNuevoDolares : DolaresUSD)
    (diasParaAbonoNuevo : Dias) : Bool :=
  if !esNoVinculado then false
  else if capitalInicialDolares.valor ≤ umbralTramo1CapitalArt15.valor then true
  else if capitalInicialDolares.valor ≤ umbralTramo2CapitalArt15.valor then
    let minNuevo := aplicarPuntosBase capitalInicialDolares.valor pctAbonoNuevoTramo2Art15
    abonosPreviosDolares.valor > 0 ||
    (decide (abonoNuevoDolares.valor ≥ minNuevo) &&
     decide (diasParaAbonoNuevo.valor ≤ plazoAbonoInicialArt15.valor))
  else
    let minPrevio := aplicarPuntosBase capitalInicialDolares.valor pctAbonoPrevioTramo3Art15
    let minNuevo := aplicarPuntosBase capitalInicialDolares.valor pctAbonoNuevoTramo3Art15
    decide (abonosPreviosDolares.valor ≥ minPrevio) ||
    (decide (abonoNuevoDolares.valor ≥ minNuevo) &&
     decide (diasParaAbonoNuevo.valor ≤ plazoAbonoInicialArt15.valor))

def suscripcionEnPlazoOriginalArt15 (diasDesdePublicacionLey : Dias) : Bool :=
  decide (diasDesdePublicacionLey.valor ≤ plazoSuscripcionOriginalDerogadoArt15.valor)

def suscripcionEnPlazoCodigoArt15 (diasDesdePublicacionCodigo : Dias) : Bool :=
  decide (diasDesdePublicacionCodigo.valor ≤ plazoSuscripcionCodigoArt15.valor)

def cuotaExigibleEnPeriodoGraciaArt15 (anioPago : Anios) (voluntadExpresaDeudor : Bool) : Bool :=
  if anioPago.valor ≤ periodoGraciaAniosArt15.valor then voluntadExpresaDeudor
  else decide (anioPago.valor ≤ plazoPagoSaldoAniosArt15.valor)

def fiadorSigueObligadoArt15 (deudorRindioGarantiaRealSuficiente : Bool) : Bool :=
  !deudorRindioGarantiaRealSuficiente

-- Art. 16: Suspensión de coactivas, insolvencia y prescripción por 120 días y mientras esté al día
def plazoSuspensionCoactivasArt16 : Dias := ⟨120⟩

def procesoCoactivoSuspendidoArt16
    (diasDesdeExpedicion : Dias) (acogidoAlDia : Bool) : Bool :=
  decide (diasDesdeExpedicion.valor ≤ plazoSuspensionCoactivasArt16.valor) || acogidoAlDia

def prescripcionSuspendidaArt16 (procesoSuspendido : Bool) : Bool :=
  procesoSuspendido

-- Art. 17: Presunción de insolvencia y concurso de acreedores por incumplir auto de pago
def presumeInsolvenciaYConcursoArt17
    (moraEnRecalculoArt15 incumpleAutoPagoCoactiva : Bool) : Bool :=
  moraEnRecalculoArt15 && incumpleAutoPagoCoactiva

-- Art. 18: Medios de pago, tope 20% CPG/CDR y remate de muebles en 365 días
def topeTitulosRecalculoArt18 : PuntosBase := ⟨2000⟩
def plazoRemateMueblesDacionArt18 : Dias := ⟨365⟩

def maximoPagableConTitulosArt18 (obligacionRecalculada : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase obligacionRecalculada.valor topeTitulosRecalculoArt18⟩

def medioPagoAceptableConTopeArt18
    (m : MedioPagoDeudorArt18) (montoAplicado obligacionRecalculada : CentavosUSD) : Bool :=
  match m with
  | .cpgOCdrOAcreenciaDepositaria =>
      decide (montoAplicado.valor ≤ (maximoPagableConTitulosArt18 obligacionRecalculada).valor)
  | _ => true

def remateMueblesEnPlazoArt18 (diasDesdeRecepcion : Dias) : Bool :=
  decide (diasDesdeRecepcion.valor ≤ plazoRemateMueblesDacionArt18.valor)

-- Art. 19: Reducción al mayor de 4 valores y adjudicación en 60 días
def plazoAdjudicacionBienesArt19 : Dias := ⟨60⟩

def valorReduccionGarantiaArt19
    (valorConstitucion valorFechaEmbargo valorRemate valorActualizadoAbril2021 : CentavosUSD) :
    CentavosUSD :=
  ⟨max valorConstitucion.valor
    (max valorFechaEmbargo.valor (max valorRemate.valor valorActualizadoAbril2021.valor))⟩

def saldoCapitalExigibleTrasGarantiaArt19
    (capitalDeuda valorConstitucion valorFechaEmbargo valorRemate valorActualizadoAbril2021 :
      CentavosUSD) : CentavosUSD :=
  let red := valorReduccionGarantiaArt19
    valorConstitucion valorFechaEmbargo valorRemate valorActualizadoAbril2021
  ⟨capitalDeuda.valor - min capitalDeuda.valor red.valor⟩

def adjudicacionEnPlazoArt19 (diasDesdeSolicitud : Dias) : Bool :=
  decide (diasDesdeSolicitud.valor ≤ plazoAdjudicacionBienesArt19.valor)

-- Art. 20: Exclusión y restablecimiento de historial crediticio
def historialCrediticioRestablecidoArt20
    (acogidoRecalculo suscribioDocumentos : Bool) : Bool :=
  acogidoRecalculo && suscribioDocumentos

-- Art. 21: Subasta de muebles no transferidos; pago de tributos hasta producto recuperado y extinción de excedentes
def tributoPagadoPorSubastaArt21 (productoSubasta tributoAdeudado : CentavosUSD) : CentavosUSD :=
  ⟨min productoSubasta.valor tributoAdeudado.valor⟩

def excedenteTributoExtinguidoArt21 (productoSubasta tributoAdeudado : CentavosUSD) : CentavosUSD :=
  ⟨tributoAdeudado.valor - min productoSubasta.valor tributoAdeudado.valor⟩

-- Art. 22: Subsanación de errores en escrituras/bases de datos en 180 días
def plazoSubsanacionErroresArt22 : Dias := ⟨180⟩

def subsanacionEnPlazoArt22 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoSubsanacionErroresArt22.valor)

-- Art. 23: Inmunidad patrimonial del Sector Público salvo Art. 9 lit. b)
def sectorPublicoRespondeSentenciaIFIArt23 (c : CategoriaAcreenciaArt9a11) : Bool :=
  match c with
  | .laboralYJubilarSentenciaPrevia => true
  | _ => false

-- Art. 24: Trato especial / eliminación de historial: no crediticias ≤ 5.000 vs crediticias < 5.000
def umbralObligacionArt24 : DolaresUSD := ⟨5000⟩

def aplicaTratoEspecialArt24 (t : TipoObligacionArt24) (montoDolares : DolaresUSD) : Bool :=
  match t with
  | .noCrediticia => decide (montoDolares.valor ≤ umbralObligacionArt24.valor)
  | .crediticia => decide (montoDolares.valor < umbralObligacionArt24.valor)

-- Art. 25: Compensación de cartera vinculada en 30 días
def plazoCompensacionVinculadaArt25 : Dias := ⟨30⟩

def compensacionVinculadaEnPlazoArt25 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoCompensacionVinculadaArt25.valor)

-- Art. 26: Potestad reglamentaria/resolutiva de la Junta Bancaria
def competenciaRegulatoriaAplicacionArt26 : OrganoCompetenteLey := .juntaBancaria

-- Art. 27: Inaplicabilidad de sigilo o reserva bancaria para IFI extintas
def aplicaSigiloReservaIFIExtintaArt27 (_esOperacionIFIExtinta : Bool) : Bool := false

-- Art. 28: Conclusión de enajenaciones en trámite y calidad ejecutiva de asientos contables globales
def esTituloEjecutivoAsientoGlobalArt28 (esAsientoBCEoUGEDEP : Bool) : Bool :=
  esAsientoBCEoUGEDEP

-- Art. 28-1, 28-2 y 28-3: Compradores/promitentes compradores (180 días, 6 años, 5 %)
def plazoEvaluacionPromitenteArt28_2 : Dias := ⟨180⟩
def plazoPagoPromitenteAniosArt28_3 : Anios := ⟨6⟩
def tasaInteresPromitenteArt28_3 : PuntosBase := ⟨500⟩

def elegibleTransferenciaPromitenteArt28_1
    (prometidoPorIFIoVinculada registradoEnEntidadPublica : Bool) : Bool :=
  prometidoPorIFIoVinculada && registradoEnEntidadPublica

def transferenciaPromitenteEnPlazoArt28_2
    (tieneDeclaracionJuramentada : Bool) (diasDesdePresentacion : Dias) : Bool :=
  tieneDeclaracionJuramentada && decide (diasDesdePresentacion.valor ≤ plazoEvaluacionPromitenteArt28_2.valor)

def saldoDeudaPromitenteArt28_3
    (precioPactado pagosParciales _costasJudiciales _interesesPrevios : CentavosUSD) : CentavosUSD :=
  ⟨precioPactado.valor - min precioPactado.valor pagosParciales.valor⟩

def interesAnualPromitenteArt28_3 (saldo : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase saldo.valor tasaInteresPromitenteArt28_3⟩

def plazoPromitenteValidoArt28_3 (aniosPactados : Anios) : Bool :=
  decide (aniosPactados.valor ≤ plazoPagoPromitenteAniosArt28_3.valor)

-- Art. 29: Archivo de coactivas contra compañías con accionista mayoritario UGEDEP
def debeArchivarseCoactivaArt29 (accionistaMayoritarioUGEDEP porIncautacionVinculada : Bool) : Bool :=
  accionistaMayoritarioUGEDEP && porIncautacionVinculada

-- Art. 29-1: Levantamiento de hipotecas vinculadas solo para fines del Art. 395 Ley de Compañías
def procedeLevantamientoHipotecaArt29_1
    (paraArt395LeyCompanias tieneDeclaracionJuramentada tieneEstadosNIIF tieneAvaluoYSoportes : Bool) :
    Bool :=
  paraArt395LeyCompanias && tieneDeclaracionJuramentada && tieneEstadosNIIF && tieneAvaluoYSoportes

-- Disposición General Primera: Tributos y expensas impagos a la publicación sin intereses
def tributoImpagadoSinInteresesDG1 (capitalTributo _intereses : CentavosUSD) : CentavosUSD :=
  capitalTributo

-- Disposición General Segunda y Tercera: Ex accionistas ≥ 6%, ex representantes y déficit patrimonial
def umbralParticipacionAccionistaDG2 : PuntosBase := ⟨600⟩

def obligadoDeficitPatrimonialDG2
    (participacionBps : PuntosBase) (fueRepresentanteLegal fuePrincipalAdministrador : Bool) : Bool :=
  decide (participacionBps.valor ≥ umbralParticipacionAccionistaDG2.valor) ||
  fueRepresentanteLegal || fuePrincipalAdministrador

def deficitPatrimonialAjustadoDG3
    (deficitBase gastosOperativosBCE tributosExoneradosArt5 : CentavosUSD) : CentavosUSD :=
  ⟨deficitBase.valor + gastosOperativosBCE.valor + tributosExoneradosArt5.valor⟩

-- Disposición General Cuarta: Cobro de déficit incluye capital + intereses desde asignación -> PGE
def montoCobroDeficitEstatalDG4
    (capitalSalvataje interesesDesdeAsignacion : CentavosUSD) (recibioRecursosEstatales : Bool) :
    CentavosUSD :=
  if recibioRecursosEstatales then ⟨capitalSalvataje.valor + interesesDesdeAsignacion.valor⟩ else ⟨0⟩

-- Disposición General Quinta: Multa 20 SBU a fiduciarias y suspensión ante reiteración
def multaFiduciariaSBUDG5 : SBU := ⟨20⟩

def sancionFiduciariaDG5 (incumplio reitera : Bool) : (SBU × Bool) :=
  if !incumplio then (⟨0⟩, false)
  else if !reitera then (multaFiduciariaSBUDG5, false)
  else (multaFiduciariaSBUDG5, true)

-- Disposición General Sexta: Reestructura deja sin efecto declaratoria de insolvencia/quiebra
def quedaSinEfectoInsolvenciaDG6 (esNoVinculado aceptadaReestructura : Bool) : Bool :=
  esNoVinculado && aceptadaReestructura

-- Disposición General Séptima: Revisión por SBS del listado de no vinculadas en 60 días
def plazoRevisionListadoSBSDG7 : Dias := ⟨60⟩

def revisionListadoSBSEnPlazoDG7 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoRevisionListadoSBSDG7.valor)

-- Disposición General Octava: Exención de tasas consulares para poderes en el exterior
def tasaConsularPoderLeyDG8 (_tasaOrdinaria : CentavosUSD) : CentavosUSD := ⟨0⟩

-- Disposición General Novena: Informe semestral (cada 6 meses) a la Asamblea Nacional
def periodicidadInformeMesesDG9 : Meses := ⟨6⟩

def cumplePeriodicidadInformeDG9 (mesesDesdeUltimoInforme : Meses) : Bool :=
  decide (mesesDesdeUltimoInforme.valor ≤ periodicidadInformeMesesDG9.valor)

-- Disposición General Décima: No prescripción y acción de repetición
def organoInvestigacionDG10 : OrganoCompetenteLey := .fiscaliaYContraloria

def accionRepeticionEstadoProcedeDG10
    (danoPorAccionUOmision funcionarioCausante : Bool) : Bool :=
  danoPorAccionUOmision && funcionarioCausante

-- Disposición General Undécima: No novación y condición resolutoria
def recalculoEsNovacionDG11 : Bool := false

def montoExigibleTrasConvenioDG11
    (montoOriginal montoRecalculado : CentavosUSD) (incumplioConvenio : Bool) : CentavosUSD :=
  if incumplioConvenio then montoOriginal else montoRecalculado

-- Disposición General Innumerada (DE 705 y Fideicomiso AGD-CFN)
def extensionBeneficiosYExencionesDGInnum1 (o : OrigenActivoCrisis) : Bool :=
  match o with
  | .resolucionJB2009_1427 => true
  | .decretoEjecutivo705_2015 => true
  | .fideicomisoAGDCFN => true
  | .dacionEnPagoBCE => true
  | .origenIndeterminadoDNCR => false

-- Disposición General Duodécima: Costo financiero (12% bonos, 1.1x hasta 201510, 1.5x desde 201511) y operativo
def tasaFijaBonosAGDDG12 : PuntosBase := ⟨1200⟩
def anioMesCorteMoraDG12 : Nat := 201510
def multMoraHastaOct2015DecimasDG12 : Nat := 11
def multMoraDesdeNov2015DecimasDG12 : Nat := 15

def tasaMoraBonosAGDDG12 (tasaActivaReferencial : PuntosBase) (anioMes : Nat) : PuntosBase :=
  let mult := if anioMes ≤ anioMesCorteMoraDG12
              then multMoraHastaOct2015DecimasDG12
              else multMoraDesdeNov2015DecimasDG12
  ⟨(tasaActivaReferencial.valor * mult) / 10⟩

def costoFinancieroAnualDG12
    (tipo : TipoCostoFinancieroDG12) (capital : CentavosUSD) (tasaActivaRef : PuntosBase)
    (enMora : Bool) (anioMes : Nat) : CentavosUSD :=
  match tipo with
  | .bonosAGDReportoBCE =>
      let tasa := if enMora then tasaMoraBonosAGDDG12 tasaActivaRef anioMes else tasaFijaBonosAGDDG12
      ⟨aplicarPuntosBase capital.valor tasa⟩
  | .bonosEstadoDepositosGarantizados =>
      let tasa := if enMora then tasaMoraBonosAGDDG12 tasaActivaRef anioMes else tasaFijaBonosAGDDG12
      ⟨aplicarPuntosBase capital.valor tasa⟩
  | .recursosAGDoFinanzas =>
      ⟨aplicarPuntosBase capital.valor tasaActivaRef⟩
  | .sinRecursosEstatales => ⟨0⟩
  | .reestructuracionYLiquidacion =>
      ⟨aplicarPuntosBase capital.valor tasaActivaRef⟩

def costoOperativoProrrateadoDG12
    (pasivosEFI totalPasivosEFIs ejecucionPresupuestaria : Nat) : Nat :=
  if totalPasivosEFIs == 0 then 0
  else (pasivosEFI * ejecucionPresupuestaria) / totalPasivosEFIs

-- Disposición Reformatoria Primera: Prelación de primera clase Art. 165 LGISF
def prioridadCreditoDR1 (r : RangoPrelacionDR1) : Nat :=
  match r with
  | .trabajadoresEInstitucionesEstadoIESS => 1
  | .entidadLiquidadoraEmpresaAccionista => 2
  | .acreedorHipotecarioOFideicomisoUOtros => 3

def procedeCancelacionTransferenciaVinculadaDR1 (posteriorASuspensionOperaciones : Bool) : Bool :=
  posteriorASuspensionOperaciones

-- Disposición Reformatoria Segunda: Prohibición al BCE/Banco del Estado de garantizar privados (Art. 84 lit. c)
def puedeGarantizarObligacionDR2 (esPersonaDerechoPrivado : Bool) : Bool :=
  !esPersonaDerechoPrivado

-- Disposición Reformatoria Tercera: Fecha límite fija 31-12-2014 (reemplaza 365 días)
def fechaLimiteDT1BurosDR3 : FechaCalendario := ⟨2014, 12, 31⟩

def cumplePlazoDT1BurosDR3 (f : FechaCalendario) : Bool :=
  fechaLe f fechaLimiteDT1BurosDR3

-- Disposición Transitoria Única: Retroactividad de DR1 a IFIs actualmente en liquidación
def aplicaIncisosArt165EnLiquidacionDTU
    (enLiquidacionALaPromulgacion accionesYaACargoDeIFI : Bool) : Bool :=
  enLiquidacionALaPromulgacion || accionesYaACargoDeIFI

-- Disposición Final Única: Vigencia desde publicación en R.O. (20-02-2014)
def fechaPublicacionRO : FechaCalendario := ⟨2014, 2, 20⟩

def leyVigenteEnFechaDFU (f : FechaCalendario) : Bool :=
  fechaLe fechaPublicacionRO f

-- ============================================================================
-- 5. Clasificación exhaustiva 54/54
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_mixta
    , resumen := "Terminación de pleno derecho de fideicomisos; plazos de 120d (BCE) y 150d adicionales (fiduciarias); cláusulas limitantes y de honorarios no escritas; cesión a INMOBILIAR/MAGAP/Cultura."
    , funcionesAsociadas := ["fideicomisoTerminaPlenoDerechoArt1", "liquidacionFideicomisoEnPlazoBCEArt1", "transferenciaFiduciariaEnPlazoArt1", "clausulaLimitanteOHonorariosValidaArt1", "destinatarioTransferenciaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Inscripción gratuita por registradores de la propiedad, certificados en máximo 60 días y registro contable a valor catastral."
    , funcionesAsociadas := ["certificadoRegistradorEnPlazoArt2", "costoRegistroPropiedadArt2"] }
  , { unidadId := "art-2-1"
    , categoria := .regla_mixta
    , resumen := "Remanente de bienes muebles bajo Reglamento de Bienes; vehículos a STGISP en 2 meses; bienes culturales a Ministerio de Cultura en 3 meses."
    , funcionesAsociadas := ["transferenciaVehiculosEnPlazoArt2_1", "transferenciaCulturalesEnPlazoArt2_1", "destinoBienMuebleArt2_1"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Nulidad de pleno derecho de transferencias a privados posteriores a JB-2009-1427 y DBCE-002-2009, salvo autorización expresa del BCE."
    , funcionesAsociadas := ["transferenciaPrivadaValidaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Transferencia de acciones (30d), cesión de activas a ministerio (30d), cancelación de inactivas sin activos (90d SuperCías), extinción de cobro SRI/SuperCías y pago IESS sin intereses ni multas."
    , funcionesAsociadas := ["inscripcionAccionesEnPlazoArt4", "cesionMinisterioEnPlazoArt4", "cancelacionSuperCiasEnPlazoArt4", "companiaCancelaPlenoDerechoArt4", "obligacionesSRISuperCiasCobrablesArt4", "liquidacionPatronalIESSArt4"] }
  , { unidadId := "art-4-1"
    , categoria := .regla_mixta
    , resumen := "Subasta o remate por BCE de acciones de compañías activas en plazo máximo de 1 año, con facultad de transferencia a trabajadores o EPS."
    , funcionesAsociadas := ["subastaAccionesEnPlazoArt4_1"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Exención total de impuestos, tasas, contribuciones, multas, expensas y honorarios de restitución en liquidación de fideicomisos y transferencias."
    , funcionesAsociadas := ["tributosTransferenciaActivosArt5", "expensaConInteresesArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Transferencia gratuita de inmuebles y muebles contenidos a INMOBILIAR/MAGAP y conservación del avalúo catastral rural frente a declaratorias urbanas posteriores."
    , funcionesAsociadas := ["avaluoPredioRuralAplicableArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Transferencia gratuita de bienes culturales al Ministerio de Cultura mediante escritura pública en máximo 180 días."
    , funcionesAsociadas := ["transferenciaCulturalEnPlazoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Provisión de recursos por Ministerio de Finanzas a valor catastral (inmuebles), valor de mercado (acciones cotizadas) o valor en libros (acciones no cotizadas)."
    , funcionesAsociadas := ["baseValoracionFinanzasArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Pago de acreencias privadas en efectivo hasta USD 75.000 por acreedor en 365 días, en orden de prelación a)-b)-c) con exclusión de vinculados."
    , funcionesAsociadas := ["rangoPrelacionPrivadaArt9", "elegiblePagoArt9", "montoPagableArt9", "pagoArt9EnPlazo"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Pago con remanente a entidades del Sector Público (lit. a depósitos públicos, lit. b valores AGD a UGEDEP) en plazo de 1 año."
    , funcionesAsociadas := ["rangoPrelacionPublicaArt10", "pagoArt10EnPlazo"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Conversión de excedentes > USD 75.000 tras pago público; extinción de acreencias entre IFIs extintas; prohibición de asunción estatal."
    , funcionesAsociadas := ["ordenPagoExcedenteArt11", "montoExcedenteArt11", "acreenciaEntreExtintasExtinguidaArt11", "estadoAsumeSaldoInsatisfechoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Pago exclusivo a acreedores registrados y reconocidos sin intereses; CPG, CDR, acreencias o títulos del Ministerio de Finanzas a valor nominal."
    , funcionesAsociadas := ["acreedorHabilitadoArt12", "interesesReconocidosAcreedoresArt12", "valorRecepcionMedioPublicoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Extinción de acreencias no reclamadas tras 180 días (ingreso al PGE) y eliminación de acreencias sin identificación completa."
    , funcionesAsociadas := ["acreenciaExtinguidaPorNoReclamoArt13", "acreenciaReputadaInexistenteArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_mixta
    , resumen := "Recálculo de cartera no vinculada (5 % anual desde 01-01-2010, UVC / 2,6289), compensación entre operaciones, plazos 60d/30d/10d, leasing y sana crítica."
    , funcionesAsociadas := ["deudorElegibleRecalculoArt14", "capitalUVCaUSDArt14", "saldoCapitalTrasAbonosArt14", "remanenteAplicableOtraDeudaArt14", "interesRecalculoArt14", "totalRecalculadoArt14", "pruebasEnPlazoLeyArt14", "pruebasEnPlazoCodigoArt14", "respuestaEntidadEnPlazoArt14", "absolucionPublicaEnPlazoArt14", "resultadoLeasingArt14", "fronteraArt14SanaCritica"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Tramos de acceso (≤100k, ≤2M con 10%, >2M con 50%/35% en 180d), suscripción (120d derogado / 90d Código), pago a 6 años al 5 % con 1 año de gracia."
    , funcionesAsociadas := ["cumpleRequisitoAccesoArt15", "suscripcionEnPlazoOriginalArt15", "suscripcionEnPlazoCodigoArt15", "cuotaExigibleEnPeriodoGraciaArt15", "fiadorSigueObligadoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Suspensión de procesos coactivos, insolvencia/quiebra y prescripción por 120 días y mientras el deudor esté al día en pagos."
    , funcionesAsociadas := ["procesoCoactivoSuspendidoArt16", "prescripcionSuspendidaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Presunción de insolvencia y concurso de acreedores por incumplimiento del auto de pago en coactivas reactivadas."
    , funcionesAsociadas := ["presumeInsolvenciaYConcursoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_mixta
    , resumen := "Medios de pago autorizados, tope del 20 % para CPG/CDR/acreencias y remate de bienes muebles en dación en pago dentro de 365 días."
    , funcionesAsociadas := ["maximoPagableConTitulosArt18", "medioPagoAceptableConTopeArt18", "remateMueblesEnPlazoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Reducción de deuda al mayor de cuatro valores del bien en garantía (constitución, embargo, remate o actualizado abril 2021) y adjudicación en 60 días."
    , funcionesAsociadas := ["valorReduccionGarantiaArt19", "saldoCapitalExigibleTrasGarantiaArt19", "adjudicacionEnPlazoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Exclusión de burós y restablecimiento de historial crediticio para deudores y garantes que suscriban recálculo."
    , funcionesAsociadas := ["historialCrediticioRestablecidoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_mixta
    , resumen := "Subasta de bienes muebles no transferidos; pago de tributos hasta el monto recuperado y extinción de excedentes."
    , funcionesAsociadas := ["tributoPagadoPorSubastaArt21", "excedenteTributoExtinguidoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_mixta
    , resumen := "Subsanación por BCE de errores en cifras/escrituras dentro de 180 días a petición de parte con pruebas CPC."
    , funcionesAsociadas := ["subsanacionEnPlazoArt22", "fronteraArt22PruebasSubsanacion"] }
  , { unidadId := "art-23"
    , categoria := .regla_derrotable
    , resumen := "Inmunidad de entidades del Sector Público frente a sentencias contra IFI extintas, salvo obligaciones laborales/IESS del Art. 9 lit. b)."
    , funcionesAsociadas := ["sectorPublicoRespondeSentenciaIFIArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Trato especial DT6 Ley Burós: obligaciones no crediticias ≤ USD 5.000 y crediticias de capital < USD 5.000."
    , funcionesAsociadas := ["aplicaTratoEspecialArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para perfeccionar y registrar compensación de cartera vinculada entre BCE y UGEDEP."
    , funcionesAsociadas := ["compensacionVinculadaEnPlazoArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Atribución de la Junta Bancaria o quien haga sus veces para expedir resoluciones aplicativas."
    , funcionesAsociadas := ["competenciaRegulatoriaAplicacionArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Inaplicabilidad de sigilo o reserva sobre operaciones e información general de las IFI extintas."
    , funcionesAsociadas := ["aplicaSigiloReservaIFIExtintaArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Conclusión de enajenaciones por INMOBILIAR/MAGAP y calidad de título ejecutivo de asientos contables globales de BCE y UGEDEP."
    , funcionesAsociadas := ["esTituloEjecutivoAsientoGlobalArt28"] }
  , { unidadId := "art-28-1"
    , categoria := .regla_determinista
    , resumen := "Transferencia a compradores o promitentes compradores perjudicados de inmuebles prometidos por IFI extintas o incautadas."
    , funcionesAsociadas := ["elegibleTransferenciaPromitenteArt28_1"] }
  , { unidadId := "art-28-2"
    , categoria := .regla_mixta
    , resumen := "Declaración juramentada notariada con soportes documentales y plazo de 180 días para evaluar y perfeccionar transferencia."
    , funcionesAsociadas := ["transferenciaPromitenteEnPlazoArt28_2"] }
  , { unidadId := "art-28-3"
    , categoria := .regla_determinista
    , resumen := "Recuperación de saldos de promitentes compradores sin costas ni intereses previos, hasta 6 años y al 5 % de interés anual."
    , funcionesAsociadas := ["saldoDeudaPromitenteArt28_3", "interesAnualPromitenteArt28_3", "plazoPromitenteValidoArt28_3"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Archivo de juicios coactivos contra compañías cuyo accionista mayoritario sea UGEDEP por incautación de vinculadas."
    , funcionesAsociadas := ["debeArchivarseCoactivaArt29"] }
  , { unidadId := "art-29-1"
    , categoria := .regla_mixta
    , resumen := "Levantamiento de hipotecas vinculadas únicamente para fines del Art. 395 Ley de Compañías con declaración jurada y estados NIIF."
    , funcionesAsociadas := ["procedeLevantamientoHipotecaArt29_1"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Tributos y expensas impagos sobre activos de la Ley se calculan sin intereses."
    , funcionesAsociadas := ["tributoImpagadoSinInteresesDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "La extinción de acreencias del Art. 11 no releva de déficit patrimonial a ex accionistas ≥ 6 %, ex representantes y ex administradores."
    , funcionesAsociadas := ["obligadoDeficitPatrimonialDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Gastos del BCE y exoneraciones tributarias del Art. 5 se cargan al déficit patrimonial exigible por SBS y UGEDEP."
    , funcionesAsociadas := ["deficitPatrimonialAjustadoDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Cobro de déficit patrimonial incluye capital más intereses desde la asignación de recursos de salvataje, destinado al PGE."
    , funcionesAsociadas := ["montoCobroDeficitEstatalDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Sanción de 20 SBU por SuperCías a fiduciarias incumplidoras y suspensión de autorización ante reiteración."
    , funcionesAsociadas := ["sancionFiduciariaDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Deudores no vinculados declarados insolventes o quebrados pueden acogerse a reestructura dejando sin efecto la declaratoria."
    , funcionesAsociadas := ["quedaSinEfectoInsolvenciaDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Revisión y depuración por SBS en 60 días del listado de operaciones no vinculadas previo al recálculo."
    , funcionesAsociadas := ["revisionListadoSBSEnPlazoDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Difusión a residentes en el extranjero vía MREMH y exención de tasas consulares para poderes relacionados."
    , funcionesAsociadas := ["tasaConsularPoderLeyDG8"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .regla_determinista
    , resumen := "Informe semestral (cada 6 meses) a la Asamblea Nacional sobre el cumplimiento de la Ley."
    , funcionesAsociadas := ["cumplePeriodicidadInformeDG9"] }
  , { unidadId := "disposicion-general-decima"
    , categoria := .regla_mixta
    , resumen := "Investigación y denuncia de responsabilidades, no prescripción y acción de repetición estatal contra funcionarios."
    , funcionesAsociadas := ["organoInvestigacionDG10", "accionRepeticionEstadoProcedeDG10", "fronteraDG10Responsabilidades"] }
  , { unidadId := "disposicion-general-undecima"
    , categoria := .regla_determinista
    , resumen := "El recálculo no constituye novación y queda sujeto a condición resolutoria por incumplimiento."
    , funcionesAsociadas := ["recalculoEsNovacionDG11", "montoExigibleTrasConvenioDG11"] }
  , { unidadId := "disposicion-general-innum-1"
    , categoria := .regla_determinista
    , resumen := "Extensión de Arts. 1, 2, 3, 5 y 6 y exenciones de tributos y honorarios al Decreto Ejecutivo 705 y Fideicomiso AGD-CFN."
    , funcionesAsociadas := ["extensionBeneficiosYExencionesDGInnum1"] }
  , { unidadId := "disposicion-general-duodecima"
    , categoria := .regla_mixta
    , resumen := "Fórmulas de costo financiero (12 % bonos AGD, mora 1,1x hasta oct-2015 y 1,5x desde nov-2015, tasa activa trimestral) y prorrateo operativo por pasivos."
    , funcionesAsociadas := ["tasaMoraBonosAGDDG12", "costoFinancieroAnualDG12", "costoOperativoProrrateadoDG12"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Reforma Art. 165 LGISF: vencimiento anticipado, prelación de primera clase tras trabajadores/Estado-IESS y cancelación registral de enajenaciones posteriores."
    , funcionesAsociadas := ["prioridadCreditoDR1", "procedeCancelacionTransferenciaVinculadaDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 84 lit. c) LRMBDE prohibiendo garantizar obligaciones a personas naturales o jurídicas de derecho privado."
    , funcionesAsociadas := ["puedeGarantizarObligacionDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Fija fecha límite del 31 de diciembre de 2014 en la DT1 de la Ley Derogatoria de Burós."
    , funcionesAsociadas := ["cumplePlazoDT1BurosDR3"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Aplicación de los nuevos incisos del Art. 165 LGISF a instituciones ya en liquidación a la fecha de promulgación."
    , funcionesAsociadas := ["aplicaIncisosArt165EnLiquidacionDTU"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .no_operativa
    , resumen := "Cláusula derogatoria genérica de normas de igual o menor jerarquía y resoluciones de Junta Bancaria opuestas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde la publicación en el Registro Oficial (20 de febrero de 2014)."
    , funcionesAsociadas := ["leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_pago_art9_acotado_75000 :
    ∀ (monto : DolaresUSD) (elegible : Bool),
      (montoPagableArt9 monto elegible).valor ≤ 75000 := by
  intro monto elegible
  unfold montoPagableArt9 topePagoAcreedorArt9
  cases elegible
  · simp
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    exact Nat.min_le_right monto.valor 75000

theorem thm_art9_mas_excedente_art11_recompone_acreencia :
    ∀ (acreencia : DolaresUSD),
      (montoPagableArt9 acreencia true).valor + (montoExcedenteArt11 acreencia).valor =
      acreencia.valor := by
  intro acreencia
  unfold montoPagableArt9 montoExcedenteArt11 topePagoAcreedorArt9
  simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  omega

theorem thm_vinculado_o_paraiso_excluido_art14 :
    ∀ (vinculado paraiso : Bool),
      vinculado = true ∨ paraiso = true →
      deudorElegibleRecalculoArt14 vinculado paraiso = false := by
  intro vinculado paraiso h
  rcases h with hv | hp
  · subst hv; rfl
  · subst hp; cases vinculado <;> rfl

theorem thm_saldo_art14_monotono_abonos :
    ∀ (cap a1 a2 : CentavosUSD),
      a1.valor ≤ a2.valor →
      (saldoCapitalTrasAbonosArt14 cap a2).valor ≤
      (saldoCapitalTrasAbonosArt14 cap a1).valor := by
  intro cap a1 a2 h
  unfold saldoCapitalTrasAbonosArt14
  dsimp
  omega

theorem thm_reduccion_art19_cubre_cada_criterio :
    ∀ (c e r a : CentavosUSD),
      c.valor ≤ (valorReduccionGarantiaArt19 c e r a).valor ∧
      e.valor ≤ (valorReduccionGarantiaArt19 c e r a).valor ∧
      r.valor ≤ (valorReduccionGarantiaArt19 c e r a).valor ∧
      a.valor ≤ (valorReduccionGarantiaArt19 c e r a).valor := by
  intro c e r a
  unfold valorReduccionGarantiaArt19
  dsimp
  omega

theorem thm_tope_titulos_art18_acotado :
    ∀ (obligacion : CentavosUSD),
      (maximoPagableConTitulosArt18 obligacion).valor * 5 ≤ obligacion.valor := by
  intro obligacion
  unfold maximoPagableConTitulosArt18 topeTitulosRecalculoArt18 aplicarPuntosBase
  dsimp
  omega

theorem thm_asimetria_umbral_art24_en_5000 :
    ∀ (m : DolaresUSD),
      aplicaTratoEspecialArt24 .crediticia m = true →
      aplicaTratoEspecialArt24 .noCrediticia m = true := by
  intro m h
  unfold aplicaTratoEspecialArt24 umbralObligacionArt24 at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  omega

theorem thm_condicion_resolutoria_dg11 :
    ∀ (orig rec : CentavosUSD),
      montoExigibleTrasConvenioDG11 orig rec true = orig ∧
      montoExigibleTrasConvenioDG11 orig rec false = rec := by
  intro orig rec
  unfold montoExigibleTrasConvenioDG11
  simp

theorem thm_prelacion_dr1_trabajadores_y_estado_primero :
    ∀ (r : RangoPrelacionDR1),
      r ≠ .trabajadoresEInstitucionesEstadoIESS →
      prioridadCreditoDR1 .trabajadoresEInstitucionesEstadoIESS < prioridadCreditoDR1 r := by
  intro r hr
  cases r
  · exact False.elim (hr rfl)
  · decide
  · decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 (120d BCE, 150d fiduciarias)
    fideicomisoTerminaPlenoDerechoArt1 .resolucionJB2009_1427 = true ∧
    fideicomisoTerminaPlenoDerechoArt1 .origenIndeterminadoDNCR = false ∧
    liquidacionFideicomisoEnPlazoBCEArt1 ⟨119⟩ = true ∧
    liquidacionFideicomisoEnPlazoBCEArt1 ⟨120⟩ = true ∧
    liquidacionFideicomisoEnPlazoBCEArt1 ⟨121⟩ = false ∧
    transferenciaFiduciariaEnPlazoArt1 ⟨149⟩ = true ∧
    transferenciaFiduciariaEnPlazoArt1 ⟨150⟩ = true ∧
    transferenciaFiduciariaEnPlazoArt1 ⟨151⟩ = false ∧
    clausulaLimitanteOHonorariosValidaArt1 false false = true ∧
    destinatarioTransferenciaArt1 .inmuebleUrbano = .inmobiliarSTGISP ∧
    -- Art. 2 (60d certificados) y Art. 2-1 (2 meses vehículos, 3 meses culturales)
    certificadoRegistradorEnPlazoArt2 ⟨59⟩ = true ∧
    certificadoRegistradorEnPlazoArt2 ⟨60⟩ = true ∧
    certificadoRegistradorEnPlazoArt2 ⟨61⟩ = false ∧
    costoRegistroPropiedadArt2 true = ⟨0⟩ ∧
    transferenciaVehiculosEnPlazoArt2_1 ⟨1⟩ = true ∧
    transferenciaVehiculosEnPlazoArt2_1 ⟨2⟩ = true ∧
    transferenciaVehiculosEnPlazoArt2_1 ⟨3⟩ = false ∧
    transferenciaCulturalesEnPlazoArt2_1 ⟨2⟩ = true ∧
    transferenciaCulturalesEnPlazoArt2_1 ⟨3⟩ = true ∧
    transferenciaCulturalesEnPlazoArt2_1 ⟨4⟩ = false ∧
    destinoBienMuebleArt2_1 .origenIndeterminadoDNCR .vehiculo = .segunReglamentoBienes ∧
    -- Art. 3, Art. 4 (30d, 30d, 90d), Art. 4-1 (1 año)
    transferenciaPrivadaValidaArt3 true false = false ∧
    transferenciaPrivadaValidaArt3 true true = true ∧
    inscripcionAccionesEnPlazoArt4 ⟨29⟩ = true ∧
    inscripcionAccionesEnPlazoArt4 ⟨30⟩ = true ∧
    inscripcionAccionesEnPlazoArt4 ⟨31⟩ = false ∧
    cesionMinisterioEnPlazoArt4 ⟨29⟩ = true ∧
    cesionMinisterioEnPlazoArt4 ⟨30⟩ = true ∧
    cesionMinisterioEnPlazoArt4 ⟨31⟩ = false ∧
    cancelacionSuperCiasEnPlazoArt4 ⟨89⟩ = true ∧
    cancelacionSuperCiasEnPlazoArt4 ⟨90⟩ = true ∧
    cancelacionSuperCiasEnPlazoArt4 ⟨91⟩ = false ∧
    companiaCancelaPlenoDerechoArt4 .inactivaSinActivos = true ∧
    obligacionesSRISuperCiasCobrablesArt4 .inactivaSinActivos = false ∧
    liquidacionPatronalIESSArt4 ⟨1000⟩ ⟨200⟩ ⟨50⟩ = ⟨1000⟩ ∧
    subastaAccionesEnPlazoArt4_1 ⟨1⟩ = true ∧
    subastaAccionesEnPlazoArt4_1 ⟨2⟩ = false := by
  decide

example :
    -- Art. 5, 6, 7 (180d), 8
    tributosTransferenciaActivosArt5 ⟨500⟩ ⟨50⟩ = ⟨0⟩ ∧
    expensaConInteresesArt5 ⟨500⟩ ⟨50⟩ = ⟨500⟩ ∧
    avaluoPredioRuralAplicableArt6 ⟨1000⟩ ⟨5000⟩ true = ⟨1000⟩ ∧
    transferenciaCulturalEnPlazoArt7 ⟨179⟩ = true ∧
    transferenciaCulturalEnPlazoArt7 ⟨180⟩ = true ∧
    transferenciaCulturalEnPlazoArt7 ⟨181⟩ = false ∧
    baseValoracionFinanzasArt8 .accionCotizadaEnBolsa = .valorMercado ∧
    -- Art. 9 (75.000 USD, 365d), Art. 10 (1 año), Art. 11, Art. 12, Art. 13 (180d)
    rangoPrelacionPrivadaArt9 .depositoNoVinculadoAtencionPrioritaria = some 1 ∧
    rangoPrelacionPrivadaArt9 .depositoNoVinculadoGeneral = some 2 ∧
    rangoPrelacionPrivadaArt9 .laboralYJubilarSentenciaPrevia = some 3 ∧
    rangoPrelacionPrivadaArt9 .pasivoCaptadoNoVinculado = some 4 ∧
    rangoPrelacionPrivadaArt9 .depositoVinculadoOCreditoVinculado = none ∧
    elegiblePagoArt9 .laboralYJubilarSentenciaPrevia true = true ∧
    montoPagableArt9 ⟨74999⟩ true = ⟨74999⟩ ∧
    montoPagableArt9 ⟨75000⟩ true = ⟨75000⟩ ∧
    montoPagableArt9 ⟨75001⟩ true = ⟨75000⟩ ∧
    pagoArt9EnPlazo ⟨364⟩ = true ∧
    pagoArt9EnPlazo ⟨365⟩ = true ∧
    pagoArt9EnPlazo ⟨366⟩ = false ∧
    rangoPrelacionPublicaArt10 .depositoSectorPublico = some 1 ∧
    rangoPrelacionPublicaArt10 .valorReportadoAGDaUGEDEP = some 2 ∧
    rangoPrelacionPublicaArt10 .depositoNoVinculadoGeneral = none ∧
    pagoArt10EnPlazo ⟨1⟩ = true ∧
    pagoArt10EnPlazo ⟨2⟩ = false ∧
    ordenPagoExcedenteArt11 .depositoNoVinculadoGeneral = 1 ∧
    ordenPagoExcedenteArt11 .depositoSectorPublico = 2 ∧
    ordenPagoExcedenteArt11 .excedenteSobre75000OPrivadaNoContemplada = 3 ∧
    ordenPagoExcedenteArt11 .entreInstitucionesExtintas = 0 ∧
    montoExcedenteArt11 ⟨75001⟩ = ⟨1⟩ ∧
    acreenciaEntreExtintasExtinguidaArt11 .entreInstitucionesExtintas = true ∧
    estadoAsumeSaldoInsatisfechoArt11 = false ∧
    acreedorHabilitadoArt12 true true = true ∧
    interesesReconocidosAcreedoresArt12 ⟨1000⟩ = ⟨0⟩ ∧
    valorRecepcionMedioPublicoArt12 .certificadoPasivosGarantizadosCPG ⟨5000⟩ = ⟨5000⟩ ∧
    acreenciaExtinguidaPorNoReclamoArt13 ⟨179⟩ = false ∧
    acreenciaExtinguidaPorNoReclamoArt13 ⟨180⟩ = false ∧
    acreenciaExtinguidaPorNoReclamoArt13 ⟨181⟩ = true ∧
    acreenciaReputadaInexistenteArt13 true false = true := by
  decide

example :
    -- Art. 14 (5%, UVC 2,6289, 60d/30d/60d+30d/10d)
    deudorElegibleRecalculoArt14 false false = true ∧
    capitalUVCaUSDArt14 262890 = ⟨100000⟩ ∧
    remanenteAplicableOtraDeudaArt14 ⟨1000⟩ ⟨1500⟩ ⟨400⟩ = ⟨500⟩ ∧
    totalRecalculadoArt14 ⟨100000⟩ ⟨0⟩ ⟨360⟩ ⟨360⟩ = ⟨105000⟩ ∧
    pruebasEnPlazoLeyArt14 ⟨59⟩ = true ∧
    pruebasEnPlazoLeyArt14 ⟨60⟩ = true ∧
    pruebasEnPlazoLeyArt14 ⟨61⟩ = false ∧
    pruebasEnPlazoCodigoArt14 ⟨29⟩ = true ∧
    pruebasEnPlazoCodigoArt14 ⟨30⟩ = true ∧
    pruebasEnPlazoCodigoArt14 ⟨31⟩ = false ∧
    respuestaEntidadEnPlazoArt14 ⟨59⟩ false = true ∧
    respuestaEntidadEnPlazoArt14 ⟨60⟩ false = true ∧
    respuestaEntidadEnPlazoArt14 ⟨61⟩ false = false ∧
    respuestaEntidadEnPlazoArt14 ⟨89⟩ true = true ∧
    respuestaEntidadEnPlazoArt14 ⟨90⟩ true = true ∧
    respuestaEntidadEnPlazoArt14 ⟨91⟩ true = false ∧
    absolucionPublicaEnPlazoArt14 ⟨9⟩ = true ∧
    absolucionPublicaEnPlazoArt14 ⟨10⟩ = true ∧
    absolucionPublicaEnPlazoArt14 ⟨11⟩ = false ∧
    resultadoLeasingArt14 .bienRestituidoPorFaltaPago = .obligacionExtinta ∧
    -- Art. 15 (100k, 2M, 10%, 50%, 35%, 180d, 120d, 90d, 6 años, 1 año gracia)
    cumpleRequisitoAccesoArt15 true ⟨99999⟩ ⟨0⟩ ⟨0⟩ ⟨0⟩ = true ∧
    cumpleRequisitoAccesoArt15 true ⟨100000⟩ ⟨0⟩ ⟨0⟩ ⟨0⟩ = true ∧
    cumpleRequisitoAccesoArt15 true ⟨100001⟩ ⟨0⟩ ⟨0⟩ ⟨0⟩ = false ∧
    cumpleRequisitoAccesoArt15 true ⟨100000⟩ ⟨0⟩ ⟨10000⟩ ⟨180⟩ = true ∧
    cumpleRequisitoAccesoArt15 true ⟨2000000⟩ ⟨0⟩ ⟨200000⟩ ⟨180⟩ = true ∧
    cumpleRequisitoAccesoArt15 true ⟨2000000⟩ ⟨0⟩ ⟨199999⟩ ⟨180⟩ = false ∧
    cumpleRequisitoAccesoArt15 true ⟨2000000⟩ ⟨0⟩ ⟨200000⟩ ⟨181⟩ = false ∧
    cumpleRequisitoAccesoArt15 true ⟨2000001⟩ ⟨1000000⟩ ⟨0⟩ ⟨0⟩ = true ∧
    cumpleRequisitoAccesoArt15 true ⟨2000001⟩ ⟨999999⟩ ⟨0⟩ ⟨0⟩ = false ∧
    cumpleRequisitoAccesoArt15 true ⟨2000001⟩ ⟨0⟩ ⟨700000⟩ ⟨180⟩ = true ∧
    cumpleRequisitoAccesoArt15 true ⟨2000001⟩ ⟨0⟩ ⟨699999⟩ ⟨180⟩ = false ∧
    suscripcionEnPlazoOriginalArt15 ⟨119⟩ = true ∧
    suscripcionEnPlazoOriginalArt15 ⟨120⟩ = true ∧
    suscripcionEnPlazoOriginalArt15 ⟨121⟩ = false ∧
    suscripcionEnPlazoCodigoArt15 ⟨89⟩ = true ∧
    suscripcionEnPlazoCodigoArt15 ⟨90⟩ = true ∧
    suscripcionEnPlazoCodigoArt15 ⟨91⟩ = false ∧
    cuotaExigibleEnPeriodoGraciaArt15 ⟨1⟩ false = false ∧
    cuotaExigibleEnPeriodoGraciaArt15 ⟨1⟩ true = true ∧
    cuotaExigibleEnPeriodoGraciaArt15 ⟨2⟩ false = true ∧
    cuotaExigibleEnPeriodoGraciaArt15 ⟨6⟩ false = true ∧
    cuotaExigibleEnPeriodoGraciaArt15 ⟨7⟩ false = false ∧
    fiadorSigueObligadoArt15 false = true := by
  decide

example :
    -- Art. 16 (120d), 17, 18 (20%, 365d), 19 (60d), 20, 21, 22 (180d), 23, 24 (5000), 25 (30d)
    procesoCoactivoSuspendidoArt16 ⟨119⟩ false = true ∧
    procesoCoactivoSuspendidoArt16 ⟨120⟩ false = true ∧
    procesoCoactivoSuspendidoArt16 ⟨121⟩ false = false ∧
    prescripcionSuspendidaArt16 true = true ∧
    presumeInsolvenciaYConcursoArt17 true true = true ∧
    medioPagoAceptableConTopeArt18 .cpgOCdrOAcreenciaDepositaria ⟨20000⟩ ⟨100000⟩ = true ∧
    medioPagoAceptableConTopeArt18 .cpgOCdrOAcreenciaDepositaria ⟨20001⟩ ⟨100000⟩ = false ∧
    remateMueblesEnPlazoArt18 ⟨364⟩ = true ∧
    remateMueblesEnPlazoArt18 ⟨365⟩ = true ∧
    remateMueblesEnPlazoArt18 ⟨366⟩ = false ∧
    saldoCapitalExigibleTrasGarantiaArt19 ⟨1000⟩ ⟨400⟩ ⟨600⟩ ⟨500⟩ ⟨800⟩ = ⟨200⟩ ∧
    adjudicacionEnPlazoArt19 ⟨59⟩ = true ∧
    adjudicacionEnPlazoArt19 ⟨60⟩ = true ∧
    adjudicacionEnPlazoArt19 ⟨61⟩ = false ∧
    historialCrediticioRestablecidoArt20 true true = true ∧
    tributoPagadoPorSubastaArt21 ⟨500⟩ ⟨800⟩ = ⟨500⟩ ∧
    excedenteTributoExtinguidoArt21 ⟨500⟩ ⟨800⟩ = ⟨300⟩ ∧
    subsanacionEnPlazoArt22 ⟨179⟩ = true ∧
    subsanacionEnPlazoArt22 ⟨180⟩ = true ∧
    subsanacionEnPlazoArt22 ⟨181⟩ = false ∧
    sectorPublicoRespondeSentenciaIFIArt23 .laboralYJubilarSentenciaPrevia = true ∧
    sectorPublicoRespondeSentenciaIFIArt23 .depositoNoVinculadoGeneral = false ∧
    aplicaTratoEspecialArt24 .noCrediticia ⟨4999⟩ = true ∧
    aplicaTratoEspecialArt24 .noCrediticia ⟨5000⟩ = true ∧
    aplicaTratoEspecialArt24 .noCrediticia ⟨5001⟩ = false ∧
    aplicaTratoEspecialArt24 .crediticia ⟨4999⟩ = true ∧
    aplicaTratoEspecialArt24 .crediticia ⟨5000⟩ = false ∧
    aplicaTratoEspecialArt24 .crediticia ⟨5001⟩ = false ∧
    compensacionVinculadaEnPlazoArt25 ⟨29⟩ = true ∧
    compensacionVinculadaEnPlazoArt25 ⟨30⟩ = true ∧
    compensacionVinculadaEnPlazoArt25 ⟨31⟩ = false := by
  decide

example :
    -- Art. 26..29-1 y Disposiciones Generales / Reformatorias / Transitoria / Final
    competenciaRegulatoriaAplicacionArt26 = .juntaBancaria ∧
    aplicaSigiloReservaIFIExtintaArt27 true = false ∧
    esTituloEjecutivoAsientoGlobalArt28 true = true ∧
    elegibleTransferenciaPromitenteArt28_1 true true = true ∧
    transferenciaPromitenteEnPlazoArt28_2 true ⟨179⟩ = true ∧
    transferenciaPromitenteEnPlazoArt28_2 true ⟨180⟩ = true ∧
    transferenciaPromitenteEnPlazoArt28_2 true ⟨181⟩ = false ∧
    saldoDeudaPromitenteArt28_3 ⟨10000⟩ ⟨4000⟩ ⟨500⟩ ⟨300⟩ = ⟨6000⟩ ∧
    interesAnualPromitenteArt28_3 ⟨100000⟩ = ⟨5000⟩ ∧
    plazoPromitenteValidoArt28_3 ⟨5⟩ = true ∧
    plazoPromitenteValidoArt28_3 ⟨6⟩ = true ∧
    plazoPromitenteValidoArt28_3 ⟨7⟩ = false ∧
    debeArchivarseCoactivaArt29 true true = true ∧
    procedeLevantamientoHipotecaArt29_1 true true true true = true ∧
    tributoImpagadoSinInteresesDG1 ⟨300⟩ ⟨90⟩ = ⟨300⟩ ∧
    obligadoDeficitPatrimonialDG2 ⟨599⟩ false false = false ∧
    obligadoDeficitPatrimonialDG2 ⟨600⟩ false false = true ∧
    obligadoDeficitPatrimonialDG2 ⟨601⟩ false false = true ∧
    deficitPatrimonialAjustadoDG3 ⟨1000⟩ ⟨200⟩ ⟨50⟩ = ⟨1250⟩ ∧
    montoCobroDeficitEstatalDG4 ⟨1000⟩ ⟨300⟩ true = ⟨1300⟩ ∧
    sancionFiduciariaDG5 true false = (⟨20⟩, false) ∧
    sancionFiduciariaDG5 true true = (⟨20⟩, true) ∧
    quedaSinEfectoInsolvenciaDG6 true true = true ∧
    revisionListadoSBSEnPlazoDG7 ⟨59⟩ = true ∧
    revisionListadoSBSEnPlazoDG7 ⟨60⟩ = true ∧
    revisionListadoSBSEnPlazoDG7 ⟨61⟩ = false ∧
    tasaConsularPoderLeyDG8 ⟨50⟩ = ⟨0⟩ ∧
    cumplePeriodicidadInformeDG9 ⟨5⟩ = true ∧
    cumplePeriodicidadInformeDG9 ⟨6⟩ = true ∧
    cumplePeriodicidadInformeDG9 ⟨7⟩ = false ∧
    organoInvestigacionDG10 = .fiscaliaYContraloria ∧
    accionRepeticionEstadoProcedeDG10 true true = true ∧
    recalculoEsNovacionDG11 = false ∧
    extensionBeneficiosYExencionesDGInnum1 .decretoEjecutivo705_2015 = true ∧
    costoFinancieroAnualDG12 .bonosAGDReportoBCE ⟨10000⟩ ⟨1000⟩ false 201510 = ⟨1200⟩ ∧
    costoFinancieroAnualDG12 .bonosAGDReportoBCE ⟨10000⟩ ⟨1000⟩ true 201509 = ⟨1100⟩ ∧
    costoFinancieroAnualDG12 .bonosAGDReportoBCE ⟨10000⟩ ⟨1000⟩ true 201510 = ⟨1100⟩ ∧
    costoFinancieroAnualDG12 .bonosAGDReportoBCE ⟨10000⟩ ⟨1000⟩ true 201511 = ⟨1500⟩ ∧
    costoOperativoProrrateadoDG12 250 1000 400 = 100 ∧
    prioridadCreditoDR1 .trabajadoresEInstitucionesEstadoIESS = 1 ∧
    prioridadCreditoDR1 .entidadLiquidadoraEmpresaAccionista = 2 ∧
    prioridadCreditoDR1 .acreedorHipotecarioOFideicomisoUOtros = 3 ∧
    procedeCancelacionTransferenciaVinculadaDR1 true = true ∧
    puedeGarantizarObligacionDR2 true = false ∧
    cumplePlazoDT1BurosDR3 ⟨2014, 12, 31⟩ = true ∧
    cumplePlazoDT1BurosDR3 ⟨2015, 1, 1⟩ = false ∧
    aplicaIncisosArt165EnLiquidacionDTU true false = true ∧
    leyVigenteEnFechaDFU ⟨2014, 2, 20⟩ = true ∧
    leyVigenteEnFechaDFU ⟨2014, 2, 19⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_CierreDeLaCrisisBancariaDe
