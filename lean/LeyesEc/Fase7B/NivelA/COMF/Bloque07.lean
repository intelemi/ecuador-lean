import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COMF.Bloque07

Formalización granular integral de las 104 unidades del Bloque07 del
**Código Orgánico Monetario y Financiero (COMF)**, Libro II (Ley de Mercado de Valores)
(`codigo-organico-monetario-y-financiero`, Art. 59.5 y Arts. 60–150):
- Prohibiciones de la banca de inversión y casas de valores (Art. 59.5)
- Depósitos centralizados de compensación y liquidación de valores, custodia, fungibilidad, certificados (máx. 30 días), aviso de incumplimiento (5 días), prohibiciones y liquidación (Arts. 60–73)
- Servicios tecnológicos del mercado de valores, sandbox regulatorio, compensación/liquidación exclusiva, garantías ante CFN y entidad de contraparte central (Arts. 73.1–73.7.4)
- Inversionistas institucionales y fondos de inversión: tipos, mínimos (USD 52.578 / 75 partícipes / 6 meses / 60 días), colocación (1 año), límites de diversificación (20 % / 30 % / 15 % / 30 %), curación de excesos (2 / 15 / 45 / 60 / 30 días), avalúos inmobiliarios (≥ 5 %, 2 peritos) y asambleas (8 días, quórum > 50 % y 2/3) (Arts. 74–96)
- Administradoras de fondos y fideicomisos (AFF): capital pagado 100 %, inversión obligatoria (≥ 50 % capital / ≤ 30 % fondo), comité de inversiones (≥ 3 años experiencia, ventana 5 años), deberes y prohibiciones (Arts. 97–108)
- Fideicomiso mercantil y encargo fiduciario: duración máxima (80 años), exenciones tributarias, fideicomisos de garantía financiera, inembargabilidad, aviso de impedimentos (15 días) y terminación (Arts. 109–137)
- Titularización: partes, funciones indelegables, patrimonio de propósito exclusivo, activos elegibles, valores, caducidad contractual (6 meses) y 8 mecanismos de garantía (Arts. 138–150).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COMF.Bloque07

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-monetario-y-financiero"
def codigoPadre : String := "COMF"
def bloqueId : String := "Bloque07"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-59-innum-5"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-60"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-61"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-62"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-63"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-64"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-65"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-66"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-67"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-68"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-69"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-71"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-72"
  , "art-72-innum-1"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-73"
  , "art-73-1"
  , "art-73-2"
  , "art-73-3"
  , "art-73-4"
  , "art-73-5"
  , "art-73-6"
  , "art-73-7"
  , "art-73-7-innum-1"
  , "art-73-7-innum-2"
  , "art-73-7-innum-3"
  , "art-73-7-innum-4"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-74"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-75"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-76"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-77"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-78"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-79"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-80"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-81"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-82"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-83"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-84"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-85"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-86"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-87"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-88"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-89"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-90"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-91"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-92"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-93"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-94"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-95"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-96"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-97"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-98"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-99"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-100"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-101"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-102"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-103"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-104"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-105"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-106"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-107"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-108"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-109"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-110"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-111"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-112"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-113"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-114"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-115"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-116"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-117"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-118"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-119"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-120"
  , "art-120-innum-1"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-121"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-122"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-123"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-124"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-125"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-126"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-127"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-128"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-129"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-130"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-131"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-132"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-133"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-134"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-135"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-136"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-137"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-138"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-139"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-140"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-141"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-142"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-143"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-144"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-145"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-146"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-147"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-148"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-149"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-150"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico del Bloque07
-- ============================================================================

inductive NaturalezaDepositoArt60 where
  | institucionPublica
  | companiaAnonima
  deriving DecidableEq, Repr, BEq

inductive DerechoSobreValorDepositoArt65 where
  | cobroPatrimonial
  | juntaAccionistasUObligacionistas
  | impugnacionAcuerdoSocial
  deriving DecidableEq, Repr, BEq

inductive TipoFondoInversionArt76 where
  | administrado
  | colectivo
  | cotizado
  | deCapital
  deriving DecidableEq, Repr, BEq

inductive TipoEmisorInversionFondoArt88 where
  | entidadPrivadaComun
  | empresaVinculadaGeneral
  | vinculadaAdministradoraGeneral
  | fondoColectivoVinculadoAFF
  | bceOMinFinanzas
  deriving DecidableEq, Repr, BEq

inductive TipoOperacionGarantiaFideicomisoArt120_1 where
  | vivienda
  | proyectoInmobiliario
  | infraestructuraCapitalFijo
  | inversionPublica
  | creditoSindicadoBancaPublicaOMultilateral
  | fondoGarantiaCrediticia
  | creditoProductivoInventario
  | financiamientoVehiculos
  | creditoConsumo
  | otroNoListado
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionFideicomisoArt134 where
  | cumplimientoFinalidad
  | cumplimientoCondiciones
  | cumplimientoOFallaCondicionResolutoria
  | vencimientoPlazo
  | imposibilidadAbsoluta
  | sentenciaOLaudoEjecutoriado
  | resciliacion
  | quiebraODisolucionFiduciario
  deriving DecidableEq, Repr, BEq

inductive TipoValorTitularizacionArt147 where
  | contenidoCrediticio
  | participacion
  | mixto
  deriving DecidableEq, Repr, BEq

inductive MecanismoGarantiaTitularizacionArt150 where
  | subordinacionEmision
  | sobrecolaterizacion
  | excesoFlujoFondos
  | sustitucionActivos
  | aperturaCredito
  | garantiaOAval
  | garantiaBancariaOPoliza
  | fideicomisoGarantia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes numéricas legales exactas del Bloque07
-- ============================================================================

def bpsCapitalPagadoDepositoArt60 : PuntosBase := ⟨10000⟩
def terminoAvisoIncumplimientoDepositoArt60 : Dias := ⟨5⟩
def plazoComunicacionEmisorDepositoArt66 : Dias := ⟨1⟩
def maxVigenciaCertificadoCustodiaArt68 : Dias := ⟨30⟩

def mesesCarenciaMinimoFondoArt80 : Meses := ⟨6⟩
def patrimonioMinimoFondoUSDArt80 : DolaresUSD := ⟨52578⟩
def minParticipesFondoAdminArt80 : Nat := 75
def diasRestablecimientoFondoArt80 : Dias := ⟨60⟩
def maxExencionValoracionColectivoArt82 : Anios := ⟨1⟩
def maxPlazoColocacionColectivoArt86 : Anios := ⟨1⟩

def bpsLimiteEntidadUnicaFondoArt88 : PuntosBase := ⟨2000⟩
def bpsLimiteVinculadasFondoArt88 : PuntosBase := ⟨3000⟩
def bpsLimiteVinculadasAFFArt88 : PuntosBase := ⟨1500⟩
def bpsLimiteColectivoVinculadoAFFArt88 : PuntosBase := ⟨3000⟩

def bpsLimiteEmisoraInscritaArt89 : PuntosBase := ⟨1500⟩
def bpsLimiteEmisoraNoInscritaArt89 : PuntosBase := ⟨3000⟩

def diasAvisoExcesoFondoArt91 : Dias := ⟨2⟩
def diasEnajenacionColectivoArt91 : Dias := ⟨60⟩
def diasProrrogaColectivoArt91 : Dias := ⟨30⟩
def diasRegularizacionAdminArt91 : Dias := ⟨15⟩
def diasProrrogaAdminArt91 : Dias := ⟨45⟩

def bpsUmbralAvaluoInmuebleFondoArt93 : PuntosBase := ⟨500⟩
def minAvaluosInmuebleFondoArt93 : Nat := 2

def bpsConvocatoriaAsambleaColectivoArt95 : PuntosBase := ⟨5000⟩
def diasAnticipacionAsambleaColectivoArt95 : Dias := ⟨8⟩
def bpsMayoriaAbsolutaCuotasArt95 : PuntosBase := ⟨5000⟩
def minMiembrosComiteVigilanciaArt96 : Nat := 3

def bpsCapitalPagadoAFFArt98 : PuntosBase := ⟨10000⟩
def terminoAvisoIncumplimientoAFFArt99 : Dias := ⟨5⟩
def bpsLimiteInversionAFFEnColectivosArt99 : PuntosBase := ⟨3000⟩
def bpsMinInversionCapitalAFFArt102 : PuntosBase := ⟨5000⟩
def bpsMaxParticipacionAFFEnFondoArt102 : PuntosBase := ⟨3000⟩
def periodicidadRendicionCuentasDefaultArt103 : Meses := ⟨3⟩
def minExperienciaComiteInversionesArt106 : Anios := ⟨3⟩
def ventanaCastigoObligacionesArt106 : Anios := ⟨5⟩

def maxDuracionFideicomisoArt110 : Anios := ⟨80⟩
def diasAvisoImpedimentoFideicomisoArt130 : Dias := ⟨15⟩
def minMiembrosComiteTitularizacionArt139 : Nat := 3
def mesesCaducidadDerechosTitularizacionArt148 : Meses := ⟨6⟩

-- ============================================================================
-- 3. Funciones ejecutables puras y totales por artículo
-- ============================================================================

/-- Art. 59.5 COMF Libro II: prohíbe a la banca de inversión hacer market maker sobre
    acciones de vinculadas y a las casas de valores captar depósitos o dar préstamos. -/
def operacionBancaInversionPermitidaArt59_5
    (esMarketMakerConVinculada captaDepositosODaPrestamos : Bool) : Bool :=
  !esMarketMakerConVinculada && !captaDepositosODaPrestamos

/-- Art. 60 COMF Libro II: constitución y aviso de incumplimiento (5 días) de los
    Depósitos Centralizados de Compensación y Liquidación de Valores. -/
def depositoCentralizadoValidoYEnTerminoArt60
    (naturaleza : NaturalezaDepositoArt60) (autorizadoSCVS : Bool)
    (bpsCapitalPagadoNumerario : PuntosBase) (accionesNominativasSociosElegibles : Bool)
    (huboIncumplimiento : Bool) (diasDesdeIncumplimiento : Dias) : Bool :=
  let baseOk := match naturaleza with
    | .institucionPublica => autorizadoSCVS
    | .companiaAnonima =>
      autorizadoSCVS &&
      decide (bpsCapitalPagadoNumerario.valor ≥ bpsCapitalPagadoDepositoArt60.valor) &&
      accionesNominativasSociosElegibles
  let avisoOk := if !huboIncumplimiento then true
    else decide (diasDesdeIncumplimiento.valor ≤ terminoAvisoIncumplimientoDepositoArt60.valor)
  baseOk && avisoOk

/-- Art. 61 COMF Libro II: autorización de funcionamiento e inscripción en el Catastro
    Público verificados requisitos del Art. 60 y facilidades operativas. -/
def autorizacionDepositoCentralizadoArt61
    (cumpleArt60 tieneFacilidadesYReglamentos inscritosEnCatastro : Bool) : Bool :=
  cumpleArt60 && tieneFacilidadesYReglamentos && inscritosEnCatastro

/-- Art. 62 COMF Libro II: operaciones autorizadas al depósito centralizado; cuentas en
    depósitos externos requieren autorización previa de SCVS. -/
def operacionDepositoAutorizadaArt62
    (dentroCatalogoArt62 esCuentaEnOtroDeposito cuentaAutorizadaSCVS : Bool) : Bool :=
  dentroCatalogoArt62 && (!esCuentaEnOtroDeposito || cuentaAutorizadaSCVS)

/-- Art. 63 COMF Libro II: contrato de depósito escrito en formato SCVS perfeccionado por
    entrega real o registro electrónico con códigos de seguridad por depositante directo. -/
def contratoDepositoValoresValidoArt63
    (escritoFormatoSCVS entregaORegistroConCodigos esDepositanteDirectoAutorizado : Bool) : Bool :=
  escritoFormatoSCVS && entregaORegistroConCodigos && esDepositanteDirectoAutorizado

/-- Art. 64 COMF Libro II: presunción legal de titularidad a favor de quien consta inscrito
    en los registros del depósito centralizado. -/
def titularReputadoEnDepositoArt64 (inscritoEnRegistroDeposito : Bool) : Bool :=
  inscritoEnRegistroDeposito

/-- Art. 65 COMF Libro II: habilita cobro patrimonial al depósito y prohíbe absolutamente
    ejercer derechos extrapatrimoniales aun con mandato. -/
def ejercicioDerechoPorDepositoPermitidoArt65
    (derecho : DerechoSobreValorDepositoArt65) : Bool :=
  match derecho with
  | .cobroPatrimonial => true
  | .juntaAccionistasUObligacionistas => false
  | .impugnacionAcuerdoSocial => false

/-- Art. 66 COMF Libro II: principios de prioridad y tracto sucesivo, más comunicación
    al emisor al día hábil siguiente (1 día). -/
def inscripcionDepositoValidaArt66
    (respetaPrioridad inscritoPreviamenteDisponente : Bool) (diasComunicacionEmisor : Dias) : Bool :=
  respetaPrioridad && inscritoPreviamenteDisponente &&
  decide (diasComunicacionEmisor.valor ≤ plazoComunicacionEmisorDepositoArt66.valor)

/-- Art. 68 COMF Libro II: certificados de custodia no negociables con finalidad expresa,
    inmovilización de valores y vigencia máxima de 30 días. -/
def certificadoCustodiaDepositoValidoArt68
    (constaFinalidad noNegociable valoresInmovilizados : Bool) (vigencia : Dias) : Bool :=
  constaFinalidad && noNegociable && valoresInmovilizados &&
  decide (vigencia.valor ≤ maxVigenciaCertificadoCustodiaArt68.valor)

/-- Art. 69 COMF Libro II: tarifas del depósito comunicadas a la SCVS sin superar los
    límites fijados por ésta. -/
def tarifaDepositoValidaArt69
    (comunicadaSCVS : Bool) (tarifaCobrada limiteSCVS : CentavosUSD) : Bool :=
  comunicadaSCVS && decide (tarifaCobrada.valor ≤ limiteSCVS.valor)

/-- Art. 71 COMF Libro II: prohibiciones del depósito salvo excepciones legales de
    transacciones privadas/gratuitas y mandato judicial/SCVS/emisor/intermediario. -/
def actoDepositoCentralizadoPermitidoArt71
    (disponeValoresOEjerceDerecho : Bool)
    (transferenciaPorNoInscrito esPrivadaOGratuita : Bool)
    (divulgaInfoATerceroSinDerecho esMandatoORequerimientoOEmisorOIntermediario : Bool) : Bool :=
  !disponeValoresOEjerceDerecho &&
  (!transferenciaPorNoInscrito || esPrivadaOGratuita) &&
  (!divulgaInfoATerceroSinDerecho || esMandatoORequerimientoOEmisorOIntermediario)

/-- Art. 72.1 COMF Libro II: registro de gravámenes en cuenta equivale al desplazamiento
    posesorio para prenda comercial ordinaria. -/
def prendaEquivalentePorRegistroCuentaArt72_1 (registradaEnCuentaDeposito : Bool) : Bool :=
  registradaEnCuentaDeposito

/-- Art. 73 COMF Libro II: en disolución/liquidación del depósito, los valores depositados
    jamás integran el patrimonio en liquidación. -/
def valorExcluidoPatrimonioLiquidacionDepositoArt73
    (esValorDepositado liquidadorDesignadoPorSCVS : Bool) : Bool :=
  esValorDepositado && liquidadorDesignadoPorSCVS

/-- Art. 73.2 COMF Libro II: compañías de servicios tecnológicos del mercado deben ser
    sociedades anónimas con objeto social claramente determinado. -/
def sociedadTecMercadoValidaArt73_2 (esSociedadAnonima objetoClaramenteDeterminado : Bool) : Bool :=
  esSociedadAnonima && objetoClaramenteDeterminado

/-- Art. 73.3 COMF Libro II: prohibición absoluta a entidades financieras privadas de
    participar en el capital de compañías de servicios tecnológicos del mercado de valores. -/
def participacionFinancieraEnTecMercadoPermitidaArt73_3 (esEntidadFinancieraPrivada : Bool) : Bool :=
  !esEntidadFinancieraPrivada

/-- Art. 73.4 COMF Libro II: calificación previa ante SCVS para servicios tecnológicos de
    riesgo financiero determinados por JPRF. -/
def calificacionTecMercadoValidaArt73_4
    (determinadoComoRiesgoPorJPRF calificadoPreviamentePorSCVS : Bool) : Bool :=
  !determinadoComoRiesgoPorJPRF || calificadoPreviamentePorSCVS

/-- Art. 73.7 COMF Libro II: operación en entorno de pruebas regulatorias (sandbox) bajo
    supervisión constante de la SCVS. -/
def operacionSandboxMercadoValoresValidaArt73_7
    (nuevoModeloNoRegulado autorizadoEnPrograma supervisionConstanteSCVS : Bool) : Bool :=
  nuevoModeloNoRegulado && autorizadoEnPrograma && supervisionConstanteSCVS

/-- Art. 73.7.1 COMF Libro II: exclusividad de depósitos y regla de compensación del
    sector público mediante depósito público salvo inexistencia de éste. -/
def depositoCompensacionAutorizadoArt73_7_1
    (esDepositoAutorizado compradorOVendedorPublico esDepositoPublico existeDepositoPublico : Bool) : Bool :=
  if !esDepositoAutorizado then false
  else if compradorOVendedorPublico then (esDepositoPublico || !existeDepositoPublico)
  else true

/-- Art. 73.7.2 COMF Libro II: activación de la garantía de compensación y liquidación
    cuando recursos o valores en operación bursátil o REB resulten insuficientes. -/
def procedeEjecucionGarantiaCompensacionArt73_7_2
    (esOperacionBursatilOREB recursosOValoresInsuficientes : Bool) : Bool :=
  esOperacionBursatilOREB && recursosOValoresInsuficientes

/-- Art. 73.7.3 COMF Libro II: garantía individual ante fiduciario CFN vigente mientras dure
    la autorización y resten operaciones por liquidar; respalda solo operaciones en bolsa. -/
def garantiaIndividualIntermediarioValidaArt73_7_3
    (constituidaPreviaOperacion fiduciarioEsCFN autorizacionVigente pendientesLiquidar
     mantieneGarantia respaldaSoloBolsa : Bool) : Bool :=
  constituidaPreviaOperacion && fiduciarioEsCFN && respaldaSoloBolsa &&
  (!(autorizacionVigente || pendientesLiquidar) || mantieneGarantia)

/-- Art. 73.7.4 COMF Libro II: entidad de contraparte central constituida y autorizada por
    SCVS para mitigar riesgos de efectivo y derivados negociados en el mercado. -/
def entidadContraparteCentralAutorizadaArt73_7_4
    (autorizadaPorSCVS mitigaRiesgosEfectivoYDerivados : Bool) : Bool :=
  autorizadaPorSCVS && mitigaRiesgosEfectivoYDerivados

/-- Art. 74 COMF Libro II: inversionistas institucionales operan en bolsa vía casas de
    valores y entregan información veraz, completa y oportuna. -/
def operacionInversionistaInstitucionalValidaArt74
    (enMercadoBursatil operaViaCasaValores infoVerazCompletaOportuna : Bool) : Bool :=
  (!enMercadoBursatil || operaViaCasaValores) && infoVerazCompletaOportuna

/-- Art. 76 COMF Libro II: reglas estructurales por tipo de fondo de inversión (rescate,
    proyectos productivos, calificación de riesgo o cotización bursátil). -/
def regimenFondoPorTipoArt76
    (tipo : TipoFondoInversionArt76)
    (admiteRescateOInvierteProyectos someteCalificacionRiesgo soloValoresCotizados : Bool) : Bool :=
  match tipo with
  | .administrado => admiteRescateOInvierteProyectos
  | .colectivo => !admiteRescateOInvierteProyectos && someteCalificacionRiesgo
  | .cotizado => !admiteRescateOInvierteProyectos && soloValoresCotizados
  | .deCapital => true

/-- Art. 76 COMF Libro II (versión directa): verifica compatibilidad estricta del fondo
    cotizado (prohibido invertir en proyectos; exclusivo valores admitidos a cotización). -/
def fondoCotizadoCompatibleArt76
    (invierteEnProyectos soloValoresAdmitidosCotizacionBursatil : Bool) : Bool :=
  !invierteEnProyectos && soloValoresAdmitidosCotizacionBursatil

/-- Art. 77 COMF Libro II: fondos internacionales constituidos en el exterior que capten
    recursos de residentes en Ecuador requieren convenio con AFF ecuatoriana. -/
def fondoInternacionalAutorizadoArt77
    (constituidoExterior captaResidentesEcuador convenioRepresentacionConAFFEcuador inscritoSiClase1 : Bool) : Bool :=
  if constituidoExterior && captaResidentesEcuador then convenioRepresentacionConAFFEcuador
  else inscritoSiClase1

/-- Art. 78 COMF Libro II: autorización de funcionamiento de fondo por SCVS (escritura,
    reglamento interno, AFF inscrita con patrimonio mínimo, cuotas inscritas si es colectivo). -/
def autorizacionFondoInversionArt78
    (escrituraYReglamentoAjustados affInscritaConPatrimonioMin esColectivo cuotasInscritas : Bool) : Bool :=
  escrituraYReglamentoAjustados && affInscritaConPatrimonioMin && (!esColectivo || cuotasInscritas)

/-- Art. 79 COMF Libro II: contenido mínimo del reglamento interno incluyendo denominación
    obligatoria "Fondo de Inversión" e indicación del tipo. -/
def reglamentoInternoFondoValidoArt79
    (contieneExpresionFondoInversion indicaTipoFondo regulaPoliticaYValoracion : Bool) : Bool :=
  contieneExpresionFondoInversion && indicaTipoFondo && regulaPoliticaYValoracion

/-- Art. 80 COMF Libro II: mínimos legales tras 6 meses de inicio (USD 52.578 de patrimonio
    neto y ≥ 75 partícipes en administrados) y plazo de restablecimiento de 60 días. -/
def cumpleMinimosYRegularizacionFondoArt80
    (mesesDesdeInicio : Meses) (patrimonioNeto : DolaresUSD)
    (esAdministrado : Bool) (numParticipes : Nat)
    (diasParaRestablecer : Dias) (liquidadoOFusionadoConSCVS : Bool) : Bool :=
  if mesesDesdeInicio.valor ≤ mesesCarenciaMinimoFondoArt80.valor then true
  else
    let cumplePat := decide (patrimonioNeto.valor ≥ patrimonioMinimoFondoUSDArt80.valor)
    let cumplePart := !esAdministrado || decide (numParticipes ≥ minParticipesFondoAdminArt80)
    if cumplePat && cumplePart then true
    else decide (diasParaRestablecer.valor ≤ diasRestablecimientoFondoArt80.valor) && liquidadoOFusionadoConSCVS

/-- Art. 81 COMF Libro II: venta/colocación prohibida sin inscripción previa en Catastro
    Público; obligatoriedad de inscribir transferencias secundarias sin calificar procedencia. -/
def colocacionYTransferenciaFondoValidaArt81
    (inscritoEnCatastro esColocacionPrimariaColectivo ofertaPublica
     esTransferenciaSecundariaCuotas inscritaSinCalificarProcedencia : Bool) : Bool :=
  inscritoEnCatastro &&
  (!esColocacionPrimariaColectivo || ofertaPublica) &&
  (!esTransferenciaSecundariaCuotas || inscritaSinCalificarProcedencia)

/-- Art. 82 COMF Libro II: valoración diaria en fondos administrados; en colectivos puede
    eximirse de actualización diaria por máximo 1 año. -/
def valoracionFondoValidaArt82
    (esAdministrado valoradoDiariamente : Bool) (exencionActualizacionAnios : Anios) : Bool :=
  if esAdministrado then valoradoDiariamente
  else valoradoDiariamente || decide (exencionActualizacionAnios.valor ≤ maxExencionValoracionColectivoArt82.valor)

/-- Art. 83 COMF Libro II: adquisición de calidad de partícipe en fondo administrado al
    recibir aporte en numerario, cheque efectivizado o transferencia. -/
def adquisicionParticipeFondoAdminValidaArt83
    (aporteRecibidoEnMedioValido unidadesCalculadasAlValorVigente : Bool) : Bool :=
  aporteRecibidoEnMedioValido && unidadesCalculadasAlValorVigente

/-- Art. 84 COMF Libro II: único beneficio del partícipe en fondo administrado equivale al
    incremento entre valor de rescate y valor de adquisición. -/
def beneficioNetoFondoAdminArt84 (valorAdquisicion valorRescate : CentavosUSD) : CentavosUSD :=
  ⟨valorRescate.valor - valorAdquisicion.valor⟩

/-- Art. 85 COMF Libro II: rescate total o parcial mediante comunicación escrita y
    liquidación al valor vigente de la unidad a la fecha de pago. -/
def rescateFondoAdminValidoArt85
    (comunicacionEscrita liquidadoValorFechaPago anotadoEnRegistro : Bool) : Bool :=
  comunicacionEscrita && liquidadoValorFechaPago && anotadoEnRegistro

/-- Art. 86 COMF Libro II: colocación de cuotas de fondos colectivos hasta 1 año desde su
    inscripción en Catastro y registro previo vigente en bolsa hasta la liquidación. -/
def emisionCuotasColectivoValidaArt86
    (inscritaEnCatastro : Bool) (aniosDesdeInscripcion : Anios)
    (registradaEnBolsaHastaLiquidacion : Bool) : Bool :=
  inscritaEnCatastro &&
  decide (aniosDesdeInscripcion.valor ≤ maxPlazoColocacionColectivoArt86.valor) &&
  registradaEnBolsaHastaLiquidacion

/-- Art. 87 COMF Libro II: elegibilidad de activos según tipo de fondo (valores de lista
    general vs activos exclusivos de fondos colectivos). -/
def activoElegibleFondoArt87
    (enCatalogoGeneral esFondoColectivo enCatalogoColectivo : Bool) : Bool :=
  enCatalogoGeneral || (esFondoColectivo && enCatalogoColectivo)

/-- Art. 88 COMF Libro II: límites de concentración por emisor (20 % entidad, 30 % grupo
    vinculado, 15 % vinculadas a AFF salvo 30 % en colectivos), con excepciones legales. -/
def limitesDiversificacionFondoArt88
    (tipoEmisor : TipoEmisorInversionFondoArt88)
    (esFondoInmobiliarioOProyectoProductivo : Bool)
    (montoInversion activoTotalFondo patrimonioFondo : DolaresUSD) : Bool :=
  if esFondoInmobiliarioOProyectoProductivo then true
  else match tipoEmisor with
    | .bceOMinFinanzas => true
    | .entidadPrivadaComun =>
      decide (montoInversion.valor ≤ aplicarPuntosBase activoTotalFondo.valor bpsLimiteEntidadUnicaFondoArt88)
    | .empresaVinculadaGeneral =>
      decide (montoInversion.valor ≤ aplicarPuntosBase patrimonioFondo.valor bpsLimiteVinculadasFondoArt88)
    | .vinculadaAdministradoraGeneral =>
      decide (montoInversion.valor ≤ aplicarPuntosBase patrimonioFondo.valor bpsLimiteVinculadasAFFArt88)
    | .fondoColectivoVinculadoAFF =>
      decide (montoInversion.valor ≤ aplicarPuntosBase patrimonioFondo.valor bpsLimiteColectivoVinculadoAFFArt88)

/-- Art. 89 COMF Libro II: topes de participación en acciones y activos de emisoras
    inscritas (15 %) y no inscritas para fondos colectivos (30 % salvo inmueble/proyecto). -/
def limitesParticipacionEmisoraArt89
    (emisoraInscrita : Bool) (esInmuebleOProyectoProductivo : Bool)
    (accionesFondo accionesPagadasEmisora inversionTotal activoTotalEmisora : DolaresUSD) : Bool :=
  if emisoraInscrita then
    decide (accionesFondo.valor ≤ aplicarPuntosBase accionesPagadasEmisora.valor bpsLimiteEmisoraInscritaArt89) &&
    decide (inversionTotal.valor ≤ aplicarPuntosBase activoTotalEmisora.valor bpsLimiteEmisoraInscritaArt89)
  else
    let topeAcciones :=
      if esInmuebleOProyectoProductivo then true
      else decide (accionesFondo.valor ≤ aplicarPuntosBase accionesPagadasEmisora.valor bpsLimiteEmisoraNoInscritaArt89)
    topeAcciones &&
    decide (inversionTotal.valor ≤ aplicarPuntosBase activoTotalEmisora.valor bpsLimiteEmisoraNoInscritaArt89)

/-- Art. 90 COMF Libro II: observancia consolidada de los topes de los Arts. 88 y 89
    entre todos los fondos de una AFF o de AFFs pertenecientes a un mismo grupo vinculado. -/
def limitesConsolidadosFondosAFFArt90
    (cumpleArt88Consolidado cumpleArt89Consolidado : Bool) : Bool :=
  cumpleArt88Consolidado && cumpleArt89Consolidado

/-- Art. 91 COMF Libro II: aviso a SCVS en 2 días hábiles y regularización en 60+30 días
    (colectivos) o 15+45 días (administrados) ante excesos de inversión. -/
def regularizacionExcesoFondoEnPlazoArt91
    (esColectivo : Bool) (diasAviso : Dias) (diasCuracion : Dias) (conProrrogaSCVS : Bool) : Bool :=
  let avisoOk := decide (diasAviso.valor ≤ diasAvisoExcesoFondoArt91.valor)
  let limite :=
    if esColectivo then
      if conProrrogaSCVS then diasEnajenacionColectivoArt91.valor + diasProrrogaColectivoArt91.valor
      else diasEnajenacionColectivoArt91.valor
    else
      if conProrrogaSCVS then diasRegularizacionAdminArt91.valor + diasProrrogaAdminArt91.valor
      else diasRegularizacionAdminArt91.valor
  avisoOk && decide (diasCuracion.valor ≤ limite)

/-- Art. 92 COMF Libro II: activos libres de gravámenes salvo garantía de obligaciones
    propias de fondos colectivos y pasivos exigibles autorizados. -/
def activosYPasivosFondoValidosArt92
    (bienesLibresGravamen esColectivoGarantiaPropia pasivosAutorizados : Bool) : Bool :=
  (bienesLibresGravamen || esColectivoGarantiaPropia) && pasivosAutorizados

/-- Art. 93 COMF Libro II: operaciones entre fondos de misma AFF vía bolsa e inmuebles
    ≥ 5 % del activo total sustentados con al menos 2 avalúos independientes. -/
def operacionFondoReglasArt93
    (entreFondosMismaAFF ejecutadaEnBolsa : Bool)
    (montoInmueble activoTotalFondo : DolaresUSD) (numAvaluosIndependientes : Nat) : Bool :=
  let bolsaOk := !entreFondosMismaAFF || ejecutadaEnBolsa
  let avaluoOk :=
    if montoInmueble.valor ≥ aplicarPuntosBase activoTotalFondo.valor bpsUmbralAvaluoInmuebleFondoArt93 then
      decide (numAvaluosIndependientes ≥ minAvaluosInmuebleFondoArt93)
    else true
  bolsaOk && avaluoOk

/-- Art. 94 COMF Libro II: asamblea general ordinaria anual del fondo colectivo y
    sustitución de administradora limitada a una vez al año. -/
def asambleaOrdinariaColectivoValidaArt94
    (celebradaEnElAnio sustitucionesAFFEnElAnio : Nat) : Bool :=
  decide (celebradaEnElAnio ≥ 1) && decide (sustitucionesAFFEnElAnio ≤ 1)

/-- Art. 95 COMF Libro II: convocatoria (≥ 50 % cuotas en extraordinaria, 8 días aviso)
    y quórum/mayorías (1ra > 50 % mayoría simple; 2da presentes 2/3; sustitución AFF > 50 % total). -/
def asambleaColectivoValidaArt95
    (bpsConvocantes : PuntosBase) (convocaPorParticipes : Bool)
    (diasAnticipacion : Dias) (primeraConvocatoria : Bool)
    (cuotasPresentes cuotasAFavor totalCuotasCirculacion : Nat)
    (resuelveSustitucionAFF : Bool) : Bool :=
  let convOk := !convocaPorParticipes ||
    decide (bpsConvocantes.valor ≥ bpsConvocatoriaAsambleaColectivoArt95.valor)
  let avisoOk := decide (diasAnticipacion.valor ≥ diasAnticipacionAsambleaColectivoArt95.valor)
  let quorumYMayoriaOk :=
    if totalCuotasCirculacion == 0 then false
    else if resuelveSustitucionAFF then
      decide (cuotasAFavor > aplicarPuntosBase totalCuotasCirculacion bpsMayoriaAbsolutaCuotasArt95)
    else if primeraConvocatoria then
      decide (cuotasPresentes > aplicarPuntosBase totalCuotasCirculacion bpsMayoriaAbsolutaCuotasArt95) &&
      decide (cuotasAFavor * 2 > cuotasPresentes)
    else
      decide (cuotasPresentes > 0) &&
      decide (cuotasAFavor * 3 ≥ cuotasPresentes * 2)
  convOk && avisoOk && quorumYMayoriaOk

/-- Art. 96 COMF Libro II: comité de vigilancia del fondo colectivo integrado por al menos
    3 miembros no relacionados ni vinculados a la administradora. -/
def comiteVigilanciaColectivoValidoArt96
    (numMiembros : Nat) (algunoVinculadoAAFF : Bool) : Bool :=
  decide (numMiembros ≥ minMiembrosComiteVigilanciaArt96) && !algunoVinculadoAAFF

/-- Art. 97 COMF Libro II: AFF constituida como S.A. con objeto social limitado a fondos,
    fideicomisos, titularizaciones y representación de fondos internacionales. -/
def objetoSocialAFFValidoArt97 (esSociedadAnonima soloActividadesArt97 : Bool) : Bool :=
  esSociedadAnonima && soloActividadesArt97

/-- Art. 98 COMF Libro II: capital pagado al 100 % en numerario y autorización previa de
    funcionamiento de la SCVS para la AFF. -/
def constitucionYAutorizacionAFFArt98
    (bpsCapitalPagadoNumerario : PuntosBase) (autorizadaPorSCVS : Bool) : Bool :=
  decide (bpsCapitalPagadoNumerario.valor ≥ bpsCapitalPagadoAFFArt98.valor) && autorizadaPorSCVS

/-- Art. 99 COMF Libro II: aviso de incumplimiento reglamentario en 5 días y tope conjunto
    del 30 % en cuotas de fondos colectivos para la AFF y sus vinculadas. -/
def solvenciaYTopeColectivoAFFArt99
    (huboIncumplimiento : Bool) (diasAviso : Dias)
    (inversionConjuntaAFF patrimonioColectivo : DolaresUSD) : Bool :=
  let avisoOk := !huboIncumplimiento ||
    decide (diasAviso.valor ≤ terminoAvisoIncumplimientoAFFArt99.valor)
  let topeOk :=
    decide (inversionConjuntaAFF.valor ≤ aplicarPuntosBase patrimonioColectivo.valor bpsLimiteInversionAFFEnColectivosArt99)
  avisoOk && topeOk

/-- Art. 101 COMF Libro II: ausencia de inhabilidades del Art. 7 (1-5) para socios o
    directores de la AFF. -/
def socioODirectorAFFHabilitadoArt101 (incursoInhabilidadArt7_1a5 : Bool) : Bool :=
  !incursoInhabilidadArt7_1a5

/-- Art. 102 COMF Libro II: inversión obligatoria ≥ 50 % del capital pagado de la AFF en
    fondos administrados, sin superar el 30 % del patrimonio neto de cada fondo. -/
def inversionCapitalAFFEnFondosValidaArt102
    (inversionEnFondos capitalPagadoAFF patrimonioNetoFondo : DolaresUSD) : Bool :=
  decide (inversionEnFondos.valor ≥ aplicarPuntosBase capitalPagadoAFF.valor bpsMinInversionCapitalAFFArt102) &&
  decide (inversionEnFondos.valor ≤ aplicarPuntosBase patrimonioNetoFondo.valor bpsMaxParticipacionAFFEnFondoArt102)

/-- Art. 103 COMF Libro II: deberes del fiduciario incluyendo contabilidad separada y
    rendición de cuentas contractual o trimestral (cada 3 meses) por defecto. -/
def deberesFiduciarioCumplidosArt103
    (contabilidadIndependiente estipuladaOtraPeriodicidad : Bool) (mesesEntreRendiciones : Meses) : Bool :=
  contabilidadIndependiente &&
  (estipuladaOtraPeriodicidad ||
    decide (mesesEntreRendiciones.valor ≤ periodicidadRendicionCuentasDefaultArt103.valor))

/-- Art. 104 COMF Libro II: custodia de valores del fondo en depósito centralizado o en
    entidad bancaria no vinculada a la AFF. -/
def custodiaActivosFondoValidaArt104
    (enDepositoCentralizado enBancoAutorizado bancoVinculadoAAFF : Bool) : Bool :=
  enDepositoCentralizado || (enBancoAutorizado && !bancoVinculadoAAFF)

/-- Art. 105 COMF Libro II: prohibiciones como administradora de fondos y fiduciario
    (mezcla, operaciones fuera de bolsa entre propios, garantía de retorno, autocontratación). -/
def actuacionAFFYFiduciarioPermitidaArt105
    (mezclaActivos garantizaRendimientoFijo operaEntrePropiosFueraBolsa
     fiduciariaComoBeneficiaria ejerceCasaValores : Bool) : Bool :=
  !mezclaActivos && !garantizaRendimientoFijo && !operaEntrePropiosFueraBolsa &&
  !fiduciariaComoBeneficiaria && !ejerceCasaValores

/-- Art. 106 COMF Libro II: miembros del comité de inversiones con experiencia mínima de
    3 años y sin castigos en instituciones financieras durante los últimos 5 años. -/
def miembroComiteInversionesIdoneoArt106
    (aniosExperiencia : Anios) (tuvoCastigoFinanciero : Bool)
    (aniosDesdeCastigo : Anios) (otraInhabilidadArt106 : Bool) : Bool :=
  decide (aniosExperiencia.valor ≥ minExperienciaComiteInversionesArt106.valor) &&
  (!tuvoCastigoFinanciero || decide (aniosDesdeCastigo.valor > ventanaCastigoObligacionesArt106.valor)) &&
  !otraInhabilidadArt106

/-- Art. 108 COMF Libro II: disolución de la AFF conlleva inmovilización de fondos salvo
    traspaso autorizado por la SCVS a otra administradora de igual giro. -/
def regimenLiquidacionAFFArt108
    (disuelta fondosInmovilizados traspasoAutorizadoPorSCVS : Bool) : Bool :=
  !disuelta || fondosInmovilizados || traspasoAutorizadoPorSCVS

/-- Art. 110 COMF Libro II: escritura pública y duración máxima de 80 años del fideicomiso
    mercantil, salvo disolución de persona jurídica o fines culturales/altruistas. -/
def duracionYFormaFideicomisoValidaArt110
    (porEscrituraPublica : Bool) (duracionAnios : Anios)
    (condicionDisolucionPersonaJuridica finCulturalAltruistaOFilantropico : Bool) : Bool :=
  porEscrituraPublica &&
  (condicionDisolucionPersonaJuridica || finCulturalAltruistaOFilantropico ||
    decide (duracionAnios.valor ≤ maxDuracionFideicomisoArt110.valor))

/-- Art. 111 COMF Libro II: fideicomiso mercantil como vehículo de titularización con
    fuentes de pago limitadas a bienes fideicomitidos y mecanismos de cobertura. -/
def fideicomisoTitularizacionFuentePagoArt111
    (pagaSoloConBienesYCooberturas : Bool) : Bool :=
  pagaSoloConBienesYCooberturas

/-- Art. 113 COMF Libro II: exención tributaria de transferencia al fideicomiso y
    restitución al mismo constituyente; transferencia a beneficiarios gravada según ley. -/
def exentaImpuestosTransferenciaFideicomisoArt113
    (esTransferenciaAFideicomiso esRestitucionAlMismoConstituyente esTransferenciaABeneficiario : Bool) : Bool :=
  (esTransferenciaAFideicomiso || esRestitucionAlMismoConstituyente) && !esTransferenciaABeneficiario

/-- Art. 114 COMF Libro II: encargo fiduciario escrito y expreso sin transferencia de
    dominio ni personalidad jurídica, con prohibición de negocios fiduciarios secretos. -/
def encargoFiduciarioValidoArt114
    (contratoEscritoYExpreso pruebaEscritaFinalidad mantienePropiedadConstituyente : Bool) : Bool :=
  contratoEscritoYExpreso && pruebaEscritaFinalidad && mantienePropiedadConstituyente

/-- Art. 115 COMF Libro II: capacidad para constituir fideicomiso y regla de adhesión de
    entidades públicas únicamente a fideicomisos de constituyentes públicos. -/
def constituyenteYAdhesionFideicomisoValidaArt115
    (esAdherentePublico constituyenteOriginalEsPublico cumpleEstatutoSiJuridica : Bool) : Bool :=
  cumpleEstatutoSiJuridica && (!esAdherentePublico || constituyenteOriginalEsPublico)

/-- Art. 116 COMF Libro II: designación de beneficiarios (existentes o futuros) con
    prohibición absoluta de designar al fiduciario, sus directivos o empresas vinculadas. -/
def designacionBeneficiarioFideicomisoValidaArt116
    (beneficiarioEsFiduciarioOVinculado : Bool) : Bool :=
  !beneficiarioEsFiduciarioOVinculado

/-- Art. 117 COMF Libro II: validez del compromiso contractual de bienes futuros que se
    espera que existan para incrementar el patrimonio del fideicomiso. -/
def compromisoBienesFuturosFideicomisoArt117 (comprometidoEnContrato : Bool) : Bool :=
  comprometidoEnContrato

/-- Art. 118 COMF Libro II: autonomía patrimonial y límite de responsabilidad de terceros
    exclusivamente hasta el monto de los bienes transferidos al fideicomiso. -/
def montoPerseguibleAcreedorFideicomisoArt118
    (deudaContraidaPorFideicomiso : Bool) (montoCredito bienesFideicomiso : CentavosUSD) : CentavosUSD :=
  if !deudaContraidaPorFideicomiso then ⟨0⟩
  else ⟨min montoCredito.valor bienesFideicomiso.valor⟩

/-- Art. 119 COMF Libro II: titularidad de los bienes en el patrimonio autónomo y
    comparecencia procesal activa y pasiva ejercida por el fiduciario. -/
def comparecenciaProcesalFideicomisoValidaArt119
    (ejercidaPorFiduciarioRepresentante : Bool) : Bool :=
  ejercidaPorFiduciarioRepresentante

/-- Art. 120 COMF Libro II: presencia de los requisitos mínimos obligatorios y ausencia de
    cláusulas inequitativas o ilegales en el contrato de fideicomiso o encargo. -/
def contratoFideicomisoValidoArt120
    (contieneRequisitosMinimos contieneClausulaInequitativaOIlegal : Bool) : Bool :=
  contieneRequisitosMinimos && !contieneClausulaInequitativaOIlegal

/-- Art. 120.1 COMF Libro II: habilitación taxativa para que instituciones financieras sean
    beneficiarias de fideicomisos de garantía (excluye consumo y operaciones no listadas). -/
def fideicomisoGarantiaFinancieraPermitidoArt120_1
    (operacion : TipoOperacionGarantiaFideicomisoArt120_1) (inscritoEnCatastro : Bool) : Bool :=
  if !inscritoEnCatastro then false
  else match operacion with
    | .creditoConsumo => false
    | .otroNoListado => false
    | _ => true

/-- Art. 121 COMF Libro II: inembargabilidad absoluta frente a acreedores del fiduciario, y
    frente a acreedores del constituyente/beneficiario salvo pacto expreso en el contrato. -/
def embargoBienesFideicomisoPermitidoArt121
    (esAcreedorFiduciario esAcreedorConstituyenteOBeneficiario pactoExpresoEnContrato : Bool) : Bool :=
  if esAcreedorFiduciario then false
  else if esAcreedorConstituyenteOBeneficiario then pactoExpresoEnContrato
  else false

/-- Art. 122 COMF Libro II: procedencia de embargo por parte de acreedores directos del
    propio fideicomiso mercantil por obligaciones contraídas para su finalidad. -/
def embargoPorAcreedorFideicomisoProcedeArt122
    (obligacionContraidaPorFideicomiso : Bool) : Bool :=
  obligacionContraidaPorFideicomiso

/-- Art. 123 COMF Libro II: impugnabilidad judicial por nulidad o simulación de contrato
    fiduciario otorgado en fraude de terceros. -/
def impugnableFideicomisoFraudulentoArt123
    (fraudeTercerosOAcuerdoFraudulento : Bool) : Bool :=
  fraudeTercerosOAcuerdoFraudulento

/-- Art. 124 COMF Libro II: procedencia de arbitraje y mediación en conflictos entre
    constituyente, adherentes, fiduciario y beneficiario. -/
def arbitrajeFideicomisoProcedeArt124
    (conflictoEntrePartesFideicomiso convenioArbitralOMediacion : Bool) : Bool :=
  conflictoEntrePartesFideicomiso && convenioArbitralOMediacion

/-- Art. 126 COMF Libro II: legitimación del constituyente para exigir finalidad, rendición
    de cuentas y acciones por dolo o culpa leve. -/
def accionConstituyenteProcedeArt126
    (exigeFinalidadORendicion doloOCulpaLeveFiduciario : Bool) : Bool :=
  exigeFinalidadORendicion || doloOCulpaLeveFiduciario

/-- Art. 127 COMF Libro II: legitimación del beneficiario para exigir cuentas, impugnar
    actos contrarios a instrucciones y pedir sustitución fiduciaria por dolo o culpa leve. -/
def accionBeneficiarioProcedeArt127
    (exigeFinalidadORendicion actoContrarioAInstrucciones sentenciaDoloOCulpaLeve : Bool) : Bool :=
  exigeFinalidadORendicion || actoContrarioAInstrucciones || sentenciaDoloOCulpaLeve

/-- Art. 128 COMF Libro II: carácter indelegable de la rendición comprobada de cuentas a
    cargo exclusivo del fiduciario. -/
def rendicionCuentasFiduciarioValidaArt128
    (rendidaDirectamentePorFiduciario comprobadaConSoportes : Bool) : Bool :=
  rendidaDirectamentePorFiduciario && comprobadaConSoportes

/-- Art. 129 COMF Libro II: distinción entre informe de gestión (no liberatorio) y
    rendición comprobada de cuentas con conformidad del constituyente o beneficiario. -/
def gestionFiduciariaLiberadaArt129
    (rendicionComprobadaAprobada : Bool) : Bool :=
  rendicionComprobadaAprobada

/-- Art. 130 COMF Libro II: aviso obligatorio a la SCVS sobre impedimentos o retardos
    sustanciales dentro de los 15 días de ocurrido o conocido el hecho. -/
def avisoImpedimentoFideicomisoEnPlazoArt130
    (existeImpedimentoSustancial : Bool) (diasDesdeOcurrenciaOConocimiento : Dias) : Bool :=
  !existeImpedimentoSustancial ||
  decide (diasDesdeOcurrenciaOConocimiento.valor ≤ diasAvisoImpedimentoFideicomisoArt130.valor)

/-- Art. 131 COMF Libro II: renuncia del fiduciario sin causar perjuicio, por causal
    contractual o legal supletoria, con acuerdo o autorización previa del Superintendente. -/
def renunciaFiduciarioProcedeArt131
    (sinPerjuicioATerceros causalContractualOSupletoria acuerdoPartesOAutSCVS : Bool) : Bool :=
  sinPerjuicioATerceros && causalContractualOSupletoria && acuerdoPartesOAutSCVS

/-- Art. 132 COMF Libro II: carácter siempre remunerado de la actuación fiduciaria
    constando expresamente en el contrato. -/
def remuneracionFiduciarioValidaArt132 (constaRemuneracionEnContrato : Bool) : Bool :=
  constaRemuneracionEnContrato

/-- Art. 133 COMF Libro II: entrega física de bienes al fiduciario sustituto, quien no
    responde por los actos de su predecesor. -/
def responsabilidadFiduciarioSustitutoArt133
    (entregaFisicaRealizada actoDePredecesor : Bool) : Bool :=
  entregaFisicaRealizada && !actoDePredecesor

/-- Art. 134 COMF Libro II: causales legales de terminación del fideicomiso mercantil o
    encargo (exigiendo ausencia de perjuicio en resciliación y falta de sustituto en quiebra). -/
def terminacionFideicomisoProcedeArt134
    (causal : CausalTerminacionFideicomisoArt134)
    (afectaTercerosOAcreedores existeSustituto : Bool) : Bool :=
  match causal with
  | .resciliacion => !afectaTercerosOAcreedores
  | .quiebraODisolucionFiduciario => !existeSustituto
  | _ => true

/-- Art. 135 COMF Libro II: calidad de agente de retención/percepción del fideicomiso y
    responsabilidad solidaria del fiduciario por deberes formales tributarios. -/
def responsabilidadSolidariaTributariaFiduciarioArt135
    (incumplimientoDeberesFormalesRetencion : Bool) : Bool :=
  incumplimientoDeberesFormalesRetencion

/-- Art. 136 COMF Libro II: obligación exclusiva de los titulares de derechos fiduciarios
    de contabilizarlos en sus libros, sin responsabilidad para el fiduciario por su omisión. -/
def responsabilidadContableDerechosFiduciariosArt136
    (omitidoPorTitularDerechos : Bool) : Bool :=
  omitidoPorTitularDerechos

/-- Art. 137 COMF Libro II: exclusión expresa de las normas sobre fideicomiso civil del
    Código Civil en la interpretación de fideicomisos mercantiles. -/
def aplicaNormativaFideicomisoCivilArt137 (_esFideicomisoMercantil : Bool) : Bool :=
  false

/-- Art. 138 COMF Libro II: prohibición de ofertar públicamente derechos fiduciarios sin
    cumplir previamente los requisitos de titularización. -/
def ofertaPublicaDerechosFiduciariosPermitidaArt138
    (cumpleRequisitosTitularizacion : Bool) : Bool :=
  cumpleRequisitosTitularizacion

/-- Art. 139 COMF Libro II: funciones indelegables (a-c) del agente de manejo y mínimo
    de 3 miembros no vinculados en el comité de vigilancia de la titularización. -/
def estructuraTitularizacionValidaArt139
    (delegaFuncionesIndelegables numMiembrosComite : Nat) (algunoVinculadoAgente : Bool) : Bool :=
  decide (delegaFuncionesIndelegables == 0) &&
  decide (numMiembrosComite ≥ minMiembrosComiteTitularizacionArt139) &&
  !algunoVinculadoAgente

/-- Art. 140 COMF Libro II: instrumentación obligatoria vía fideicomiso mercantil e
    inicio condicionado a alcanzar el punto de equilibrio financiero si se hubiere fijado. -/
def inicioTitularizacionValidoArt140
    (viaFideicomisoMercantil tienePuntoEquilibrio puntoEquilibrioAlcanzado : Bool) : Bool :=
  viaFideicomisoMercantil && (!tienePuntoEquilibrio || puntoEquilibrioAlcanzado)

/-- Art. 141 COMF Libro II: patrimonio de propósito exclusivo inembargable por acreedores
    de originador, agente o inversionistas; estos solo persiguen activos del patrimonio. -/
def persecucionActivosTitularizacionPermitidaArt141
    (esInversionistaDelProceso contraPatrimonioPropositoExclusivo : Bool) : Bool :=
  esInversionistaDelProceso && contraPatrimonioPropositoExclusivo

/-- Art. 143 COMF Libro II: elegibilidad de activos titularizables libres de gravámenes,
    limitaciones, condiciones o impuestos pendientes. -/
def activoElegibleTitularizacionArt143
    (generaFlujosDeterminables libreGravamenesYCondiciones sinImpuestosPendientes enCatalogoOAutJPRF : Bool) : Bool :=
  generaFlujosDeterminables && libreGravamenesYCondiciones && sinImpuestosPendientes && enCatalogoOAutJPRF

/-- Art. 144 COMF Libro II: protección de transferencia de activos frente a nulidad o
    simulación (salvo fraude declarado en sentencia) y prohibición de rescisión por lesión enorme. -/
def impugnacionTransferenciaTitularizacionProcedeArt144
    (esLesionEnorme fraudeDeclaradoPorJuez afectaFlujosEInversionistas : Bool) : Bool :=
  if esLesionEnorme then false
  else fraudeDeclaradoPorJuez || !afectaFlujosEInversionistas

/-- Art. 145 COMF Libro II: afectación exclusiva de los bienes titularizados al objeto
    del proceso de titularización. -/
def usoBienesTitularizadosValidoArt145 (destinadoExclusivamenteAlObjeto : Bool) : Bool :=
  destinadoExclusivamenteAlObjeto

/-- Art. 146 COMF Libro II: traspaso automático de garantías accesorias junto al activo,
    salvo pacto expreso escrito entre originador y agente revelado a los inversionistas. -/
def garantiasAccesoriasTraspasadasArt146
    (pactoExpresoEnContrario reveladoAInversionistas : Bool) : Bool :=
  !(pactoExpresoEnContrario && reveladoAInversionistas)

/-- Art. 147 COMF Libro II: régimen de valores de titularización (contenido crediticio,
    participación, mixto), redención anticipada autorizada y acción ejecutiva por utilidades impagas. -/
def accionYRedencionTitularizacionArt147
    (tipo : TipoValorTitularizacionArt147)
    (utilidadesImpagas previstasEnReglamentoRedencion : Bool) : (Bool × Bool) :=
  let tituloEjecutivo := match tipo with
    | .contenidoCrediticio => utilidadesImpagas
    | .participacion => utilidadesImpagas
    | .mixto => utilidadesImpagas
  (tituloEjecutivo, previstasEnReglamentoRedencion)

/-- Art. 148 COMF Libro II: circulación nominativa o a la orden y regla de procedimiento
    contractual para derechos no ejercidos dentro de los 6 meses posteriores a la última obligación. -/
def procedimientoNoEjercicioTitularizacionAplicaArt148
    (contempladoEnContrato : Bool) (mesesSinEjercerDerechos : Meses) : Bool :=
  contempladoEnContrato &&
  decide (mesesSinEjercerDerechos.valor ≥ mesesCaducidadDerechosTitularizacionArt148.valor)

/-- Art. 150 COMF Libro II: obligación de constituir al menos uno de los ocho mecanismos
    de garantía legalmente establecidos en cada proceso de titularización. -/
def cumpleMecanismoGarantiaTitularizacionArt150
    (mecanismos : List MecanismoGarantiaTitularizacionArt150) : Bool :=
  !mecanismos.isEmpty

-- ============================================================================
-- 4. Clasificación 100 % exhaustiva del Bloque07 (104/104 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-59-innum-5", categoria := .regla_determinista, resumen := "Prohibición a la banca de inversión de hacer market maker sobre vinculadas y de captar depósitos u otorgar préstamos.", funcionesAsociadas := ["operacionBancaInversionPermitidaArt59_5"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-60", categoria := .regla_mixta, resumen := "Naturaleza, capital pagado al 100 % en numerario, acciones nominativas y aviso de incumplimiento en 5 días de depósitos centralizados.", funcionesAsociadas := ["depositoCentralizadoValidoYEnTerminoArt60"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-61", categoria := .regla_determinista, resumen := "Autorización de funcionamiento e inscripción del depósito centralizado y sus reglamentos en el Catastro Público por SCVS.", funcionesAsociadas := ["autorizacionDepositoCentralizadoArt61"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-62", categoria := .regla_determinista, resumen := "Operaciones autorizadas a los depósitos centralizados incluyendo desmaterialización y cuentas externas previa autorización SCVS.", funcionesAsociadas := ["operacionDepositoAutorizadaArt62"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-63", categoria := .regla_determinista, resumen := "Perfeccionamiento del contrato de depósito de valores, depositantes directos habilitados y garantías de autenticidad.", funcionesAsociadas := ["contratoDepositoValoresValidoArt63"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-64", categoria := .regla_determinista, resumen := "Presunción de titularidad o propiedad a favor de quien aparezca inscrito en los registros del depósito centralizado.", funcionesAsociadas := ["titularReputadoEnDepositoArt64"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-65", categoria := .regla_determinista, resumen := "Ejercicio de derechos patrimoniales por el depósito y prohibición absoluta de ejercer derechos extrapatrimoniales aun con mandato.", funcionesAsociadas := ["ejercicioDerechoPorDepositoPermitidoArt65"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-66", categoria := .regla_determinista, resumen := "Principios registrales de prioridad de inscripción y tracto sucesivo, más comunicación al emisor al día hábil siguiente.", funcionesAsociadas := ["inscripcionDepositoValidaArt66"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-67", categoria := .definicion, resumen := "Definición del carácter fungible de los valores en anotaciones en cuenta de una misma emisión y características.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-68", categoria := .regla_determinista, resumen := "Certificados de custodia no negociables con finalidad expresa, inmovilización de valores y vigencia máxima de 30 días.", funcionesAsociadas := ["certificadoCustodiaDepositoValidoArt68"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-69", categoria := .regla_determinista, resumen := "Fijación de tarifas por depósitos centralizados con comunicación a la SCVS y sujeción a límites máximos.", funcionesAsociadas := ["tarifaDepositoValidaArt69"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-71", categoria := .regla_derrotable, resumen := "Prohibiciones de disposición, transferencias de no inscritos (salvo privadas/gratuitas) y reserva registral en depósitos.", funcionesAsociadas := ["actoDepositoCentralizadoPermitidoArt71"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-72", categoria := .no_operativa, resumen := "Atribución regulatoria de la Junta para dictar normas generales sobre compensación y liquidación de valores.", funcionesAsociadas := [] }
  , { unidadId := "art-72-innum-1", categoria := .regla_determinista, resumen := "Equivalencia del registro en cuenta de gravámenes y limitaciones al desplazamiento posesorio de prenda comercial ordinaria.", funcionesAsociadas := ["prendaEquivalentePorRegistroCuentaArt72_1"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-73", categoria := .regla_determinista, resumen := "Designación de liquidador por SCVS y exclusión absoluta de los valores depositados respecto del patrimonio en liquidación.", funcionesAsociadas := ["valorExcluidoPatrimonioLiquidacionDepositoArt73"] }
  , { unidadId := "art-73-1", categoria := .definicion, resumen := "Definición y catálogo de servicios tecnológicos del mercado de valores (transacción, infraestructura, crowdfunding, DLT, asesoría).", funcionesAsociadas := [] }
  , { unidadId := "art-73-2", categoria := .regla_determinista, resumen := "Forma societaria obligatoria de sociedad anónima y objeto social claramente determinado para servicios tecnológicos del mercado.", funcionesAsociadas := ["sociedadTecMercadoValidaArt73_2"] }
  , { unidadId := "art-73-3", categoria := .regla_determinista, resumen := "Prohibición absoluta a entidades financieras privadas de participar en el capital de compañías de servicios tecnológicos del mercado.", funcionesAsociadas := ["participacionFinancieraEnTecMercadoPermitidaArt73_3"] }
  , { unidadId := "art-73-4", categoria := .regla_determinista, resumen := "Calificación previa ante SCVS para compañías de servicios tecnológicos de riesgo financiero con criterios diferenciados.", funcionesAsociadas := ["calificacionTecMercadoValidaArt73_4"] }
  , { unidadId := "art-73-5", categoria := .no_operativa, resumen := "Atribución de la JPRF para regular la definición y acciones operativas de entidades de servicios tecnológicos del mercado.", funcionesAsociadas := [] }
  , { unidadId := "art-73-6", categoria := .no_operativa, resumen := "Asignación competencial de control sobre compañías de servicios tecnológicos del mercado de valores a la SCVS.", funcionesAsociadas := [] }
  , { unidadId := "art-73-7", categoria := .regla_determinista, resumen := "Entorno de pruebas regulatorias (sandbox) para nuevos modelos de negocio no regulados bajo supervisión constante de SCVS.", funcionesAsociadas := ["operacionSandboxMercadoValoresValidaArt73_7"] }
  , { unidadId := "art-73-7-innum-1", categoria := .regla_derrotable, resumen := "Exclusividad de depósitos en compensación y liquidación y obligatoriedad de depósito público para operaciones del sector público salvo inexistencia.", funcionesAsociadas := ["depositoCompensacionAutorizadoArt73_7_1"] }
  , { unidadId := "art-73-7-innum-2", categoria := .regla_determinista, resumen := "Objeto y activación de la garantía de compensación y liquidación ante insuficiencia de recursos o valores en bolsa o REB.", funcionesAsociadas := ["procedeEjecucionGarantiaCompensacionArt73_7_2"] }
  , { unidadId := "art-73-7-innum-3", categoria := .regla_determinista, resumen := "Garantía individual de intermediarios con CFN como fiduciario, vigente mientras dure autorización y liquidación, exclusiva para bolsa.", funcionesAsociadas := ["garantiaIndividualIntermediarioValidaArt73_7_3"] }
  , { unidadId := "art-73-7-innum-4", categoria := .regla_determinista, resumen := "Establecimiento y autorización ante SCVS de Entidad de Contraparte Central para mitigar incumplimientos en efectivo y derivados.", funcionesAsociadas := ["entidadContraparteCentralAutorizadaArt73_7_4"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-74", categoria := .regla_mixta, resumen := "Definición de inversionistas institucionales, intermediación obligatoria por casas de valores en bolsa y deber de entrega de información.", funcionesAsociadas := ["operacionInversionistaInstitucionalValidaArt74"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-75", categoria := .definicion, resumen := "Definición de fondo de inversión, unidades de participación no negociables (administrados) y cuotas negociables (colectivos).", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-76", categoria := .regla_mixta, resumen := "Clasificación y reglas propias de fondos administrados, colectivos, cotizados (sin proyectos) y de capital.", funcionesAsociadas := ["regimenFondoPorTipoArt76", "fondoCotizadoCompatibleArt76"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-77", categoria := .regla_determinista, resumen := "Clases de fondos internacionales y requisito de convenio de representación con AFF ecuatoriana para captar residentes.", funcionesAsociadas := ["fondoInternacionalAutorizadoArt77"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-78", categoria := .regla_determinista, resumen := "Constitución por escritura pública e inscripción en Catastro y requisitos de autorización de funcionamiento por la SCVS.", funcionesAsociadas := ["autorizacionFondoInversionArt78"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-79", categoria := .regla_determinista, resumen := "Contenido mínimo obligatorio del reglamento interno del fondo de inversión incluyendo denominación y tipo.", funcionesAsociadas := ["reglamentoInternoFondoValidoArt79"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-80", categoria := .regla_determinista, resumen := "Mínimos legales tras 6 meses (USD 52.578 y ≥ 75 partícipes en administrados) y plazo de restablecimiento de 60 días.", funcionesAsociadas := ["cumpleMinimosYRegularizacionFondoArt80"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-81", categoria := .regla_determinista, resumen := "Prohibición de venta o colocación previa al registro en Catastro y deber de inscribir transferencias secundarias sin calificar procedencia.", funcionesAsociadas := ["colocacionYTransferenciaFondoValidaArt81"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-82", categoria := .regla_derrotable, resumen := "Valoración diaria de unidades de fondos administrados y posibilidad de exención de hasta 1 año en inversiones ocasionales de colectivos.", funcionesAsociadas := ["valoracionFondoValidaArt82"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-83", categoria := .regla_determinista, resumen := "Adquisición de calidad de partícipe por recepción de aporte válido y determinación de unidades como activos de fácil liquidación.", funcionesAsociadas := ["adquisicionParticipeFondoAdminValidaArt83"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-84", categoria := .regla_determinista, resumen := "Determinación del único beneficio en fondos administrados por la diferencia entre valor de rescate y valor de adquisición.", funcionesAsociadas := ["beneficioNetoFondoAdminArt84"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-85", categoria := .regla_determinista, resumen := "Derecho de rescate total o parcial en fondos administrados mediante comunicación escrita al valor vigente a la fecha de pago.", funcionesAsociadas := ["rescateFondoAdminValidoArt85"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-86", categoria := .regla_determinista, resumen := "Plazo máximo de colocación de 1 año desde registro en Catastro e inscripción bursátil obligatoria de cuotas de fondos colectivos.", funcionesAsociadas := ["emisionCuotasColectivoValidaArt86"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-87", categoria := .regla_determinista, resumen := "Catálogo de valores y activos elegibles para inversión de fondos comunes y activos adicionales exclusivos de fondos colectivos.", funcionesAsociadas := ["activoElegibleFondoArt87"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-88", categoria := .regla_derrotable, resumen := "Límites de inversión por emisor (20 % activo), vinculados (30 % patrimonio) y vinculados AFF (15 % / 30 % colectivos), con excepciones.", funcionesAsociadas := ["limitesDiversificacionFondoArt88"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-89", categoria := .regla_derrotable, resumen := "Límites de tenencia accionaria y pasiva sobre emisora inscrita (15 %) y no inscrita (30 % salvo inmuebles o proyectos).", funcionesAsociadas := ["limitesParticipacionEmisoraArt89"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-90", categoria := .regla_determinista, resumen := "Cómputo consolidado de los límites de los Arts. 88 y 89 entre múltiples fondos de una misma AFF o grupo vinculado.", funcionesAsociadas := ["limitesConsolidadosFondosAFFArt90"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-91", categoria := .regla_derrotable, resumen := "Aviso en 2 días hábiles y plazos de regularización de excesos (60+30 días colectivos; 15+45 días administrados) bajo sanción de liquidación.", funcionesAsociadas := ["regularizacionExcesoFondoEnPlazoArt91"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-92", categoria := .regla_derrotable, resumen := "Inexistencia de gravámenes sobre activos del fondo salvo garantía de obligaciones propias de fondos colectivos y pasivos autorizados.", funcionesAsociadas := ["activosYPasivosFondoValidosArt92"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-93", categoria := .regla_determinista, resumen := "Negociación bursátil obligatoria entre fondos de misma AFF y requisito de 2 avalúos independientes para inmuebles ≥ 5 % del activo.", funcionesAsociadas := ["operacionFondoReglasArt93"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-94", categoria := .regla_determinista, resumen := "Asamblea general ordinaria anual de fondos colectivos y tope de sustitución de administradora una sola vez al año.", funcionesAsociadas := ["asambleaOrdinariaColectivoValidaArt94"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-95", categoria := .regla_mixta, resumen := "Convocatoria (≥ 50 % cuotas, 8 días aviso), quórum (> 50 % en 1ra, 2/3 en 2da) y mayoría (> 50 % total para sustituir AFF).", funcionesAsociadas := ["asambleaColectivoValidaArt95"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-96", categoria := .regla_determinista, resumen := "Comité de vigilancia del fondo colectivo integrado por al menos 3 miembros no relacionados ni vinculados a la administradora.", funcionesAsociadas := ["comiteVigilanciaColectivoValidoArt96"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-97", categoria := .regla_determinista, resumen := "Constitución de AFF como sociedad anónima con objeto social exclusivo y taxativo.", funcionesAsociadas := ["objetoSocialAFFValidoArt97"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-98", categoria := .regla_determinista, resumen := "Capital suscrito y pagado al 100 % en numerario y autorización previa de funcionamiento por SCVS para iniciar actividades como AFF.", funcionesAsociadas := ["constitucionYAutorizacionAFFArt98"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-99", categoria := .regla_determinista, resumen := "Aviso de incumplimiento de solvencia en 5 días y tope máximo del 30 % en cuotas de fondos colectivos para AFF y vinculadas.", funcionesAsociadas := ["solvenciaYTopeColectivoAFFArt99"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-100", categoria := .no_operativa, resumen := "Cláusula habilitante remisoria para que entidades del sector público actúen como fiduciarios según sus propias leyes.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-101", categoria := .regla_determinista, resumen := "Extensión de las inhabilidades de los numerales 1 a 5 del Art. 7 a socios o directores de la AFF.", funcionesAsociadas := ["socioODirectorAFFHabilitadoArt101"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-102", categoria := .regla_determinista, resumen := "Inversión obligatoria de la AFF de al menos 50 % de su capital pagado en fondos gestionados sin exceder 30 % de cada fondo.", funcionesAsociadas := ["inversionCapitalAFFEnFondosValidaArt102"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-103", categoria := .regla_derrotable, resumen := "Deberes fiduciarios: contabilidad independiente por cada fideicomiso o encargo y rendición de cuentas trimestral a falta de estipulación.", funcionesAsociadas := ["deberesFiduciarioCumplidosArt103"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-104", categoria := .regla_determinista, resumen := "Custodia de títulos y documentos del fondo en depósito centralizado o en entidad bancaria autorizada no vinculada a la AFF.", funcionesAsociadas := ["custodiaActivosFondoValidaArt104"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-105", categoria := .regla_derrotable, resumen := "Catálogo de prohibiciones de la AFF en calidad de administradora de fondos y de fiduciario y exclusión de giro de casa de valores.", funcionesAsociadas := ["actuacionAFFYFiduciarioPermitidaArt105"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-106", categoria := .regla_determinista, resumen := "Experiencia mínima de 3 años para miembros del comité de inversiones y prohibiciones incluyendo castigos financieros en últimos 5 años.", funcionesAsociadas := ["miembroComiteInversionesIdoneoArt106"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-107", categoria := .no_operativa, resumen := "Asignación competencial al comité de inversiones y delegación a la Junta sobre su número de miembros y límites.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-108", categoria := .regla_derrotable, resumen := "Disolución y liquidación de la AFF con inmovilización de fondos administrados salvo autorización de traspaso por SCVS.", funcionesAsociadas := ["regimenLiquidacionAFFArt108"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-109", categoria := .definicion, resumen := "Definición legal de contrato de fideicomiso mercantil y personalidad jurídica del patrimonio autónomo.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-110", categoria := .regla_derrotable, resumen := "Otorgamiento por escritura pública y duración máxima de 80 años del fideicomiso salvo disolución societaria o fines culturales/altruistas.", funcionesAsociadas := ["duracionYFormaFideicomisoValidaArt110"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-111", categoria := .regla_determinista, resumen := "Habilitación del fideicomiso mercantil para titularización con fuentes de pago limitadas a bienes fideicomitidos y coberturas.", funcionesAsociadas := ["fideicomisoTitularizacionFuentePagoArt111"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-112", categoria := .definicion, resumen := "Definición conceptual de negocios fiduciarios y distinción entre fideicomiso mercantil y encargo fiduciario.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-113", categoria := .regla_derrotable, resumen := "Exención tributaria de transferencia al fideicomiso y restitución al constituyente, manteniendo gravamen en entregas a beneficiarios.", funcionesAsociadas := ["exentaImpuestosTransferenciaFideicomisoArt113"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-114", categoria := .regla_determinista, resumen := "Régimen del encargo fiduciario sin personalidad jurídica ni transferencia de dominio y prohibición de fideicomisos/encargos secretos.", funcionesAsociadas := ["encargoFiduciarioValidoArt114"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-115", categoria := .regla_derrotable, resumen := "Legitimación para constituir fideicomisos y regla restrictiva de adhesión pública solo a fideicomisos de constituyentes públicos.", funcionesAsociadas := ["constituyenteYAdhesionFideicomisoValidaArt115"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-116", categoria := .regla_derrotable, resumen := "Designación de beneficiarios (incluso futuros), regla supletoria y prohibición absoluta de designar al fiduciario o vinculados.", funcionesAsociadas := ["designacionBeneficiarioFideicomisoValidaArt116"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-117", categoria := .regla_determinista, resumen := "Posibilidad de comprometer contractualmente bienes futuros que se espera que existan en el patrimonio fideicomitido.", funcionesAsociadas := ["compromisoBienesFuturosFideicomisoArt117"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-118", categoria := .regla_determinista, resumen := "Separación del patrimonio autónomo y limitación de responsabilidad estrictamente hasta el monto de los bienes transferidos.", funcionesAsociadas := ["montoPerseguibleAcreedorFideicomisoArt118"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-119", categoria := .regla_determinista, resumen := "Titularidad del patrimonio autónomo sobre los bienes y representación procesal activa y pasiva a cargo del fiduciario.", funcionesAsociadas := ["comparecenciaProcesalFideicomisoValidaArt119"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-120", categoria := .regla_determinista, resumen := "Requisitos mínimos esenciales, elementos adicionales facultativos y prohibición de cláusulas inequitativas o ilegales en el contrato.", funcionesAsociadas := ["contratoFideicomisoValidoArt120"] }
  , { unidadId := "art-120-innum-1", categoria := .regla_determinista, resumen := "Restricción taxativa de fideicomisos de garantía a favor de entidades financieras (8 operaciones permitidas, excluye consumo) y registro.", funcionesAsociadas := ["fideicomisoGarantiaFinancieraPermitidoArt120_1"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-121", categoria := .regla_derrotable, resumen := "Inembargabilidad de bienes del fideicomiso frente a acreedores del fiduciario y del constituyente/beneficiario salvo pacto expreso.", funcionesAsociadas := ["embargoBienesFideicomisoPermitidoArt121"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-122", categoria := .regla_determinista, resumen := "Embargabilidad del patrimonio autónomo por parte de los acreedores directos del fideicomiso mercantil.", funcionesAsociadas := ["embargoPorAcreedorFideicomisoProcedeArt122"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-123", categoria := .regla_determinista, resumen := "Impugnabilidad judicial por nulidad o simulación de contratos de fideicomiso otorgados en fraude de terceros.", funcionesAsociadas := ["impugnableFideicomisoFraudulentoArt123"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-124", categoria := .regla_determinista, resumen := "Reglas de competencia judicial y habilitación de arbitraje y mediación para conflictos entre las partes del fideicomiso.", funcionesAsociadas := ["arbitrajeFideicomisoProcedeArt124"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-125", categoria := .estandar_abierto { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-125", conceptoIndeterminado := "Obligación de medio y responsabilidad hasta por culpa leve mediante actuación diligente y profesional del fiduciario.", motivoAbstencion := "La calificación de si una gestión concreta satisfizo la diligencia profesional exigible bajo culpa leve depende de valoración judicial o arbitral caso a caso.", autoridadInterprete := "Juez competente o Tribunal Arbitral y Superintendencia de Compañías, Valores y Seguros" }, resumen := "Estándar de diligencia profesional y obligación de medio (responsabilidad hasta culpa leve) del fiduciario.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-126", categoria := .regla_determinista, resumen := "Derechos del constituyente para exigir finalidad, rendición de cuentas e iniciar acciones por dolo o culpa leve.", funcionesAsociadas := ["accionConstituyenteProcedeArt126"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-127", categoria := .regla_determinista, resumen := "Derechos del beneficiario para exigir cuentas, impugnar disposiciones contrarias a instrucciones y pedir sustitución fiduciaria.", funcionesAsociadas := ["accionBeneficiarioProcedeArt127"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-128", categoria := .regla_determinista, resumen := "Indelegabilidad de la rendición comprobada de cuentas y carga de demostración del cumplimiento sobre la AFF.", funcionesAsociadas := ["rendicionCuentasFiduciarioValidaArt128"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-129", categoria := .regla_determinista, resumen := "Carácter no liberatorio de los informes de gestión frente a la rendición comprobada de cuentas aprobada.", funcionesAsociadas := ["gestionFiduciariaLiberadaArt129"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-130", categoria := .regla_determinista, resumen := "Aviso obligatorio a la SCVS sobre impedimentos o retardos sustanciales dentro de los 15 días de ocurrido o conocido el hecho.", funcionesAsociadas := ["avisoImpedimentoFideicomisoEnPlazoArt130"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-131", categoria := .regla_derrotable, resumen := "Causales y requisitos de renuncia del fiduciario sin perjuicio y con autorización previa del Superintendente salvo acuerdo.", funcionesAsociadas := ["renunciaFiduciarioProcedeArt131"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-132", categoria := .regla_determinista, resumen := "Carácter siempre remunerado de la gestión de la sociedad administradora de fondos y fideicomisos constando en el contrato.", funcionesAsociadas := ["remuneracionFiduciarioValidaArt132"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-133", categoria := .regla_determinista, resumen := "Entrega física de bienes al fiduciario sustituto y exención de responsabilidad de este por actos de su predecesor.", funcionesAsociadas := ["responsabilidadFiduciarioSustitutoArt133"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-134", categoria := .regla_derrotable, resumen := "Causales legales de terminación del fideicomiso mercantil o encargo fiduciario incluyendo resciliación no perjudicial y quiebra sin sustituto.", funcionesAsociadas := ["terminacionFideicomisoProcedeArt134"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-135", categoria := .regla_determinista, resumen := "Calidad de agente de retención/percepción del fideicomiso y responsabilidad solidaria del fiduciario por deberes formales.", funcionesAsociadas := ["responsabilidadSolidariaTributariaFiduciarioArt135"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-136", categoria := .regla_determinista, resumen := "Responsabilidad contable exclusiva de los titulares de derechos fiduciarios eximiendo al fiduciario por su omisión.", funcionesAsociadas := ["responsabilidadContableDerechosFiduciariosArt136"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-137", categoria := .regla_determinista, resumen := "Exclusión expresa de las reglas civiles de fideicomiso del Código Civil en la interpretación de fideicomisos mercantiles.", funcionesAsociadas := ["aplicaNormativaFideicomisoCivilArt137"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-138", categoria := .regla_determinista, resumen := "Definición de titularización y prohibición de oferta pública o promoción de derechos fiduciarios sin requisitos legales.", funcionesAsociadas := ["ofertaPublicaDerechosFiduciariosPermitidaArt138"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-139", categoria := .regla_mixta, resumen := "Partes esenciales de la titularización, funciones indelegables (a-c) del agente de manejo y comité de vigilancia ≥ 3 miembros no vinculados.", funcionesAsociadas := ["estructuraTitularizacionValidaArt139"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-140", categoria := .regla_determinista, resumen := "Instrumentación vía fideicomiso mercantil e inicio condicionado al punto de equilibrio financiero previsto en el reglamento de gestión.", funcionesAsociadas := ["inicioTitularizacionValidoArt140"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-141", categoria := .regla_determinista, resumen := "Patrimonio independiente de propósito exclusivo, inembargabilidad por terceros y límite de persecución de inversionistas.", funcionesAsociadas := ["persecucionActivosTitularizacionPermitidaArt141"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-142", categoria := .no_operativa, resumen := "Habilitación del Estado y sector público como originadores o inversionistas sujeta a reglamento especial de la Junta.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-143", categoria := .regla_determinista, resumen := "Requisitos de flujos determinables, ausencia de gravámenes o tributos pendientes y catálogo de activos titularizables.", funcionesAsociadas := ["activoElegibleTitularizacionArt143"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-144", categoria := .regla_derrotable, resumen := "Transferencia en fideicomiso mercantil, protección contra nulidad/simulación (salvo fraude en sentencia) y exclusión de lesión enorme.", funcionesAsociadas := ["impugnacionTransferenciaTitularizacionProcedeArt144"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-145", categoria := .regla_determinista, resumen := "Afectación exclusiva de los bienes titularizados al cumplimiento del objeto del proceso de titularización.", funcionesAsociadas := ["usoBienesTitularizadosValidoArt145"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-146", categoria := .regla_derrotable, resumen := "Traspaso conjunto de activos y garantías accesorias salvo pacto escrito expreso entre originador y agente revelado a inversionistas.", funcionesAsociadas := ["garantiasAccesoriasTraspasadasArt146"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-147", categoria := .regla_mixta, resumen := "Tipos de valores titularizados (crediticio, participación, mixto), redención anticipada reglamentaria y mérito ejecutivo por utilidades impagas.", funcionesAsociadas := ["accionYRedencionTitularizacionArt147"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-148", categoria := .regla_determinista, resumen := "Títulos nominativos o a la orden, cupones, anotaciones en cuenta y procedimiento ante no ejercicio de derechos tras 6 meses.", funcionesAsociadas := ["procedimientoNoEjercicioTitularizacionAplicaArt148"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-149", categoria := .no_operativa, resumen := "Delegación regulatoria a la Junta sobre contenido y periodicidad de la información del agente de manejo a SCVS e inversionistas.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-150", categoria := .regla_determinista, resumen := "Obligación de constituir al menos uno de los ocho mecanismos de garantía en todo proceso de titularización.", funcionesAsociadas := ["cumpleMecanismoGarantiaTitularizacionArt150"] }
  ]

-- ============================================================================
-- 5. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_comf_b7_deposito_no_ejerce_derechos_extrapatrimoniales_art65 :
    ejercicioDerechoPorDepositoPermitidoArt65 .juntaAccionistasUObligacionistas = false ∧
    ejercicioDerechoPorDepositoPermitidoArt65 .impugnacionAcuerdoSocial = false ∧
    ejercicioDerechoPorDepositoPermitidoArt65 .cobroPatrimonial = true := by
  decide

theorem thm_comf_b7_banca_privada_prohibida_en_tec_mercado_art73_3 :
    ∀ (esPrivada : Bool),
      participacionFinancieraEnTecMercadoPermitidaArt73_3 esPrivada = !esPrivada := by
  intro esPrivada
  rfl

theorem thm_comf_b7_inversion_bce_minfinanzas_exenta_limites_art88 :
    ∀ (esInm : Bool) (monto act pat : DolaresUSD),
      limitesDiversificacionFondoArt88 .bceOMinFinanzas esInm monto act pat = true := by
  intro esInm monto act pat
  cases esInm <;> rfl

theorem thm_comf_b7_asamblea_colectivo_sustitucion_aff_exige_mayoria_absoluta_art95 :
    ∀ (bpsConv : PuntosBase) (convPart prim : Bool) (dias : Dias)
      (pres fav tot : Nat),
      tot > 0 →
      fav ≤ aplicarPuntosBase tot bpsMayoriaAbsolutaCuotasArt95 →
      asambleaColectivoValidaArt95 bpsConv convPart dias prim pres fav tot true = false := by
  intro bpsConv convPart prim dias pres fav tot htot hfav
  unfold asambleaColectivoValidaArt95
  have hne : (tot == 0) = false := by
    cases tot with
    | zero => omega
    | succ _ => rfl
  have hnot : ¬ (fav > aplicarPuntosBase tot bpsMayoriaAbsolutaCuotasArt95) := by omega
  simp [hne, hnot]

theorem thm_comf_b7_inversion_capital_aff_acotada_art102 :
    ∀ (inv cap pat : DolaresUSD),
      inversionCapitalAFFEnFondosValidaArt102 inv cap pat = true →
      aplicarPuntosBase cap.valor bpsMinInversionCapitalAFFArt102 ≤ inv.valor ∧
      inv.valor ≤ aplicarPuntosBase pat.valor bpsMaxParticipacionAFFEnFondoArt102 := by
  intro inv cap pat h
  unfold inversionCapitalAFFEnFondosValidaArt102 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

theorem thm_comf_b7_fiduciario_nunca_beneficiario_art116 :
    ∀ (esVinculado : Bool),
      designacionBeneficiarioFideicomisoValidaArt116 true = false ∧
      designacionBeneficiarioFideicomisoValidaArt116 esVinculado = !esVinculado := by
  intro esVinculado
  constructor <;> rfl

theorem thm_comf_b7_responsabilidad_fideicomiso_tope_bienes_art118 :
    ∀ (deudaFidei : Bool) (cred bienes : CentavosUSD),
      (montoPerseguibleAcreedorFideicomisoArt118 deudaFidei cred bienes).valor ≤ bienes.valor := by
  intro deudaFidei cred bienes
  unfold montoPerseguibleAcreedorFideicomisoArt118
  cases deudaFidei
  · simp
  · exact Nat.min_le_right _ _

theorem thm_comf_b7_garantia_financiera_consumo_siempre_prohibido_art120_1 :
    ∀ (inscrito : Bool),
      fideicomisoGarantiaFinancieraPermitidoArt120_1 .creditoConsumo inscrito = false ∧
      fideicomisoGarantiaFinancieraPermitidoArt120_1 .otroNoListado inscrito = false := by
  intro inscrito
  cases inscrito <;> exact ⟨rfl, rfl⟩

theorem thm_comf_b7_bienes_fideicomiso_inembargables_por_acreedor_fiduciario_art121 :
    ∀ (acCB pacto : Bool),
      embargoBienesFideicomisoPermitidoArt121 true acCB pacto = false := by
  intro acCB pacto
  rfl

theorem thm_comf_b7_fideicomiso_civil_siempre_excluido_art137 :
    ∀ (merc : Bool),
      aplicaNormativaFideicomisoCivilArt137 merc = false := by
  intro merc
  rfl

theorem thm_comf_b7_lesion_enorme_nunca_rescinde_titularizacion_art144 :
    ∀ (fraude afecta : Bool),
      impugnacionTransferenciaTitularizacionProcedeArt144 true fraude afecta = false := by
  intro fraude afecta
  rfl

-- ============================================================================
-- 6. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    operacionBancaInversionPermitidaArt59_5 false false = true ∧
    operacionBancaInversionPermitidaArt59_5 true false = false ∧
    operacionBancaInversionPermitidaArt59_5 false true = false ∧
    depositoCentralizadoValidoYEnTerminoArt60 .companiaAnonima true ⟨9999⟩ true false ⟨0⟩ = false ∧
    depositoCentralizadoValidoYEnTerminoArt60 .companiaAnonima true ⟨10000⟩ true true ⟨5⟩ = true ∧
    depositoCentralizadoValidoYEnTerminoArt60 .companiaAnonima true ⟨10000⟩ true true ⟨6⟩ = false ∧
    autorizacionDepositoCentralizadoArt61 true true true = true ∧
    operacionDepositoAutorizadaArt62 true true true = true ∧
    operacionDepositoAutorizadaArt62 true true false = false ∧
    contratoDepositoValoresValidoArt63 true true true = true ∧
    titularReputadoEnDepositoArt64 true = true ∧
    ejercicioDerechoPorDepositoPermitidoArt65 .cobroPatrimonial = true ∧
    ejercicioDerechoPorDepositoPermitidoArt65 .juntaAccionistasUObligacionistas = false ∧
    inscripcionDepositoValidaArt66 true true ⟨1⟩ = true ∧
    inscripcionDepositoValidaArt66 true true ⟨2⟩ = false ∧
    certificadoCustodiaDepositoValidoArt68 true true true ⟨29⟩ = true ∧
    certificadoCustodiaDepositoValidoArt68 true true true ⟨30⟩ = true ∧
    certificadoCustodiaDepositoValidoArt68 true true true ⟨31⟩ = false ∧
    tarifaDepositoValidaArt69 true ⟨100⟩ ⟨100⟩ = true ∧
    tarifaDepositoValidaArt69 true ⟨101⟩ ⟨100⟩ = false ∧
    actoDepositoCentralizadoPermitidoArt71 false true true false false = true ∧
    actoDepositoCentralizadoPermitidoArt71 false true false false false = false := by
  decide

example :
    prendaEquivalentePorRegistroCuentaArt72_1 true = true ∧
    valorExcluidoPatrimonioLiquidacionDepositoArt73 true true = true ∧
    sociedadTecMercadoValidaArt73_2 true true = true ∧
    participacionFinancieraEnTecMercadoPermitidaArt73_3 false = true ∧
    participacionFinancieraEnTecMercadoPermitidaArt73_3 true = false ∧
    calificacionTecMercadoValidaArt73_4 true true = true ∧
    calificacionTecMercadoValidaArt73_4 true false = false ∧
    operacionSandboxMercadoValoresValidaArt73_7 true true true = true ∧
    depositoCompensacionAutorizadoArt73_7_1 true true false true = false ∧
    depositoCompensacionAutorizadoArt73_7_1 true true false false = true ∧
    procedeEjecucionGarantiaCompensacionArt73_7_2 true true = true ∧
    garantiaIndividualIntermediarioValidaArt73_7_3 true true true false true true = true ∧
    garantiaIndividualIntermediarioValidaArt73_7_3 true true true false false true = false ∧
    entidadContraparteCentralAutorizadaArt73_7_4 true true = true ∧
    operacionInversionistaInstitucionalValidaArt74 true true true = true ∧
    operacionInversionistaInstitucionalValidaArt74 true false true = false ∧
    regimenFondoPorTipoArt76 .colectivo false true false = true ∧
    fondoCotizadoCompatibleArt76 false true = true ∧
    fondoCotizadoCompatibleArt76 true true = false ∧
    fondoInternacionalAutorizadoArt77 true true true false = true ∧
    fondoInternacionalAutorizadoArt77 true true false true = false ∧
    autorizacionFondoInversionArt78 true true true true = true ∧
    reglamentoInternoFondoValidoArt79 true true true = true := by
  decide

example :
    cumpleMinimosYRegularizacionFondoArt80 ⟨6⟩ ⟨0⟩ true 0 ⟨0⟩ false = true ∧
    cumpleMinimosYRegularizacionFondoArt80 ⟨7⟩ ⟨52577⟩ true 75 ⟨61⟩ true = false ∧
    cumpleMinimosYRegularizacionFondoArt80 ⟨7⟩ ⟨52578⟩ true 74 ⟨61⟩ true = false ∧
    cumpleMinimosYRegularizacionFondoArt80 ⟨7⟩ ⟨52578⟩ true 75 ⟨0⟩ false = true ∧
    cumpleMinimosYRegularizacionFondoArt80 ⟨7⟩ ⟨52577⟩ true 75 ⟨59⟩ true = true ∧
    cumpleMinimosYRegularizacionFondoArt80 ⟨7⟩ ⟨52577⟩ true 75 ⟨60⟩ true = true ∧
    cumpleMinimosYRegularizacionFondoArt80 ⟨7⟩ ⟨52577⟩ true 75 ⟨61⟩ true = false ∧
    colocacionYTransferenciaFondoValidaArt81 true true true true true = true ∧
    valoracionFondoValidaArt82 false false ⟨1⟩ = true ∧
    valoracionFondoValidaArt82 false false ⟨2⟩ = false ∧
    adquisicionParticipeFondoAdminValidaArt83 true true = true ∧
    beneficioNetoFondoAdminArt84 ⟨1000⟩ ⟨1250⟩ = ⟨250⟩ ∧
    rescateFondoAdminValidoArt85 true true true = true ∧
    emisionCuotasColectivoValidaArt86 true ⟨1⟩ true = true ∧
    emisionCuotasColectivoValidaArt86 true ⟨2⟩ true = false ∧
    activoElegibleFondoArt87 false true true = true ∧
    activoElegibleFondoArt87 false false true = false := by
  decide

example :
    limitesDiversificacionFondoArt88 .entidadPrivadaComun false ⟨1999⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    limitesDiversificacionFondoArt88 .entidadPrivadaComun false ⟨2000⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    limitesDiversificacionFondoArt88 .entidadPrivadaComun false ⟨2001⟩ ⟨10000⟩ ⟨10000⟩ = false ∧
    limitesDiversificacionFondoArt88 .empresaVinculadaGeneral false ⟨3000⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    limitesDiversificacionFondoArt88 .empresaVinculadaGeneral false ⟨3001⟩ ⟨10000⟩ ⟨10000⟩ = false ∧
    limitesDiversificacionFondoArt88 .vinculadaAdministradoraGeneral false ⟨1500⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    limitesDiversificacionFondoArt88 .vinculadaAdministradoraGeneral false ⟨1501⟩ ⟨10000⟩ ⟨10000⟩ = false ∧
    limitesDiversificacionFondoArt88 .fondoColectivoVinculadoAFF false ⟨3000⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    limitesDiversificacionFondoArt88 .fondoColectivoVinculadoAFF false ⟨3001⟩ ⟨10000⟩ ⟨10000⟩ = false ∧
    limitesParticipacionEmisoraArt89 true false ⟨1500⟩ ⟨10000⟩ ⟨1500⟩ ⟨10000⟩ = true ∧
    limitesParticipacionEmisoraArt89 true false ⟨1501⟩ ⟨10000⟩ ⟨1500⟩ ⟨10000⟩ = false ∧
    limitesParticipacionEmisoraArt89 true false ⟨1500⟩ ⟨10000⟩ ⟨1501⟩ ⟨10000⟩ = false ∧
    limitesParticipacionEmisoraArt89 false false ⟨3000⟩ ⟨10000⟩ ⟨3000⟩ ⟨10000⟩ = true ∧
    limitesParticipacionEmisoraArt89 false false ⟨3001⟩ ⟨10000⟩ ⟨3000⟩ ⟨10000⟩ = false ∧
    limitesParticipacionEmisoraArt89 false false ⟨3000⟩ ⟨10000⟩ ⟨3001⟩ ⟨10000⟩ = false ∧
    limitesConsolidadosFondosAFFArt90 true true = true := by
  decide

example :
    regularizacionExcesoFondoEnPlazoArt91 true ⟨2⟩ ⟨60⟩ false = true ∧
    regularizacionExcesoFondoEnPlazoArt91 true ⟨3⟩ ⟨60⟩ false = false ∧
    regularizacionExcesoFondoEnPlazoArt91 true ⟨2⟩ ⟨61⟩ false = false ∧
    regularizacionExcesoFondoEnPlazoArt91 true ⟨2⟩ ⟨90⟩ true = true ∧
    regularizacionExcesoFondoEnPlazoArt91 true ⟨2⟩ ⟨91⟩ true = false ∧
    regularizacionExcesoFondoEnPlazoArt91 false ⟨2⟩ ⟨15⟩ false = true ∧
    regularizacionExcesoFondoEnPlazoArt91 false ⟨2⟩ ⟨16⟩ false = false ∧
    regularizacionExcesoFondoEnPlazoArt91 false ⟨2⟩ ⟨60⟩ true = true ∧
    regularizacionExcesoFondoEnPlazoArt91 false ⟨2⟩ ⟨61⟩ true = false ∧
    activosYPasivosFondoValidosArt92 true false true = true ∧
    operacionFondoReglasArt93 true true ⟨499⟩ ⟨10000⟩ 1 = true ∧
    operacionFondoReglasArt93 true true ⟨500⟩ ⟨10000⟩ 1 = false ∧
    operacionFondoReglasArt93 true true ⟨500⟩ ⟨10000⟩ 2 = true ∧
    asambleaOrdinariaColectivoValidaArt94 1 1 = true ∧
    asambleaOrdinariaColectivoValidaArt94 0 1 = false ∧
    asambleaOrdinariaColectivoValidaArt94 1 2 = false := by
  decide

example :
    asambleaColectivoValidaArt95 ⟨4999⟩ true ⟨8⟩ true 60 40 100 false = false ∧
    asambleaColectivoValidaArt95 ⟨5000⟩ true ⟨8⟩ true 60 40 100 false = true ∧
    asambleaColectivoValidaArt95 ⟨5000⟩ true ⟨7⟩ true 60 40 100 false = false ∧
    asambleaColectivoValidaArt95 ⟨5000⟩ true ⟨8⟩ true 50 40 100 false = false ∧
    asambleaColectivoValidaArt95 ⟨5000⟩ true ⟨8⟩ true 51 26 100 false = true ∧
    asambleaColectivoValidaArt95 ⟨5000⟩ true ⟨8⟩ true 5001 2600 10000 false = true ∧
    asambleaColectivoValidaArt95 ⟨5000⟩ true ⟨8⟩ false 6000 5001 10000 true = true ∧
    asambleaColectivoValidaArt95 ⟨5000⟩ true ⟨8⟩ false 30 20 100 false = true ∧
    asambleaColectivoValidaArt95 ⟨5000⟩ true ⟨8⟩ false 30 19 100 false = false ∧
    asambleaColectivoValidaArt95 ⟨5000⟩ true ⟨8⟩ false 60 50 100 true = false ∧
    asambleaColectivoValidaArt95 ⟨5000⟩ true ⟨8⟩ false 60 51 100 true = true ∧
    comiteVigilanciaColectivoValidoArt96 2 false = false ∧
    comiteVigilanciaColectivoValidoArt96 3 false = true ∧
    comiteVigilanciaColectivoValidoArt96 4 false = true ∧
    objetoSocialAFFValidoArt97 true true = true ∧
    constitucionYAutorizacionAFFArt98 ⟨9999⟩ true = false ∧
    constitucionYAutorizacionAFFArt98 ⟨10000⟩ true = true ∧
    solvenciaYTopeColectivoAFFArt99 true ⟨5⟩ ⟨3000⟩ ⟨10000⟩ = true ∧
    solvenciaYTopeColectivoAFFArt99 true ⟨6⟩ ⟨3000⟩ ⟨10000⟩ = false ∧
    solvenciaYTopeColectivoAFFArt99 false ⟨0⟩ ⟨3001⟩ ⟨10000⟩ = false := by
  decide

example :
    socioODirectorAFFHabilitadoArt101 false = true ∧
    inversionCapitalAFFEnFondosValidaArt102 ⟨4999⟩ ⟨10000⟩ ⟨20000⟩ = false ∧
    inversionCapitalAFFEnFondosValidaArt102 ⟨5000⟩ ⟨10000⟩ ⟨20000⟩ = true ∧
    inversionCapitalAFFEnFondosValidaArt102 ⟨3000⟩ ⟨4000⟩ ⟨10000⟩ = true ∧
    inversionCapitalAFFEnFondosValidaArt102 ⟨3001⟩ ⟨4000⟩ ⟨10000⟩ = false ∧
    deberesFiduciarioCumplidosArt103 true false ⟨3⟩ = true ∧
    deberesFiduciarioCumplidosArt103 true false ⟨4⟩ = false ∧
    custodiaActivosFondoValidaArt104 false true false = true ∧
    custodiaActivosFondoValidaArt104 false true true = false ∧
    actuacionAFFYFiduciarioPermitidaArt105 false false false false false = true ∧
    miembroComiteInversionesIdoneoArt106 ⟨2⟩ false ⟨0⟩ false = false ∧
    miembroComiteInversionesIdoneoArt106 ⟨3⟩ false ⟨0⟩ false = true ∧
    miembroComiteInversionesIdoneoArt106 ⟨3⟩ true ⟨5⟩ false = false ∧
    miembroComiteInversionesIdoneoArt106 ⟨3⟩ true ⟨6⟩ false = true ∧
    regimenLiquidacionAFFArt108 true false true = true ∧
    duracionYFormaFideicomisoValidaArt110 true ⟨80⟩ false false = true ∧
    duracionYFormaFideicomisoValidaArt110 true ⟨81⟩ false false = false ∧
    duracionYFormaFideicomisoValidaArt110 true ⟨120⟩ false true = true := by
  decide

example :
    fideicomisoTitularizacionFuentePagoArt111 true = true ∧
    exentaImpuestosTransferenciaFideicomisoArt113 true false false = true ∧
    exentaImpuestosTransferenciaFideicomisoArt113 false true true = false ∧
    encargoFiduciarioValidoArt114 true true true = true ∧
    constituyenteYAdhesionFideicomisoValidaArt115 true true true = true ∧
    constituyenteYAdhesionFideicomisoValidaArt115 true false true = false ∧
    designacionBeneficiarioFideicomisoValidaArt116 false = true ∧
    compromisoBienesFuturosFideicomisoArt117 true = true ∧
    montoPerseguibleAcreedorFideicomisoArt118 true ⟨500⟩ ⟨400⟩ = ⟨400⟩ ∧
    comparecenciaProcesalFideicomisoValidaArt119 true = true ∧
    contratoFideicomisoValidoArt120 true false = true ∧
    fideicomisoGarantiaFinancieraPermitidoArt120_1 .vivienda true = true ∧
    fideicomisoGarantiaFinancieraPermitidoArt120_1 .creditoConsumo true = false ∧
    embargoBienesFideicomisoPermitidoArt121 false true true = true ∧
    embargoPorAcreedorFideicomisoProcedeArt122 true = true ∧
    impugnableFideicomisoFraudulentoArt123 true = true ∧
    arbitrajeFideicomisoProcedeArt124 true true = true ∧
    accionConstituyenteProcedeArt126 true false = true ∧
    accionBeneficiarioProcedeArt127 false true false = true ∧
    rendicionCuentasFiduciarioValidaArt128 true true = true ∧
    gestionFiduciariaLiberadaArt129 true = true := by
  decide

example :
    avisoImpedimentoFideicomisoEnPlazoArt130 true ⟨14⟩ = true ∧
    avisoImpedimentoFideicomisoEnPlazoArt130 true ⟨15⟩ = true ∧
    avisoImpedimentoFideicomisoEnPlazoArt130 true ⟨16⟩ = false ∧
    renunciaFiduciarioProcedeArt131 true true true = true ∧
    remuneracionFiduciarioValidaArt132 true = true ∧
    responsabilidadFiduciarioSustitutoArt133 true false = true ∧
    responsabilidadFiduciarioSustitutoArt133 true true = false ∧
    terminacionFideicomisoProcedeArt134 .resciliacion false false = true ∧
    terminacionFideicomisoProcedeArt134 .resciliacion true false = false ∧
    terminacionFideicomisoProcedeArt134 .quiebraODisolucionFiduciario false true = false ∧
    responsabilidadSolidariaTributariaFiduciarioArt135 true = true ∧
    responsabilidadContableDerechosFiduciariosArt136 true = true ∧
    aplicaNormativaFideicomisoCivilArt137 true = false ∧
    ofertaPublicaDerechosFiduciariosPermitidaArt138 true = true ∧
    estructuraTitularizacionValidaArt139 0 2 false = false ∧
    estructuraTitularizacionValidaArt139 0 3 false = true ∧
    estructuraTitularizacionValidaArt139 1 3 false = false ∧
    inicioTitularizacionValidoArt140 true true true = true ∧
    persecucionActivosTitularizacionPermitidaArt141 true true = true ∧
    activoElegibleTitularizacionArt143 true true true true = true ∧
    impugnacionTransferenciaTitularizacionProcedeArt144 false true true = true ∧
    usoBienesTitularizadosValidoArt145 true = true ∧
    garantiasAccesoriasTraspasadasArt146 false false = true ∧
    accionYRedencionTitularizacionArt147 .mixto true true = (true, true) ∧
    procedimientoNoEjercicioTitularizacionAplicaArt148 true ⟨5⟩ = false ∧
    procedimientoNoEjercicioTitularizacionAplicaArt148 true ⟨6⟩ = true ∧
    procedimientoNoEjercicioTitularizacionAplicaArt148 true ⟨7⟩ = true ∧
    cumpleMecanismoGarantiaTitularizacionArt150 [.fideicomisoGarantia] = true ∧
    cumpleMecanismoGarantiaTitularizacionArt150 [] = false := by
  decide

end LeyesEc.Fase7B.NivelA.COMF.Bloque07
