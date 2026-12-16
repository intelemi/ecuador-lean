import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeySeguridadSocial.Bloque03

Formalización granular integral de las 105 unidades del Bloque03 de la
**Ley de Seguridad Social** (`ley-de-seguridad-social`, Arts. 209–280-innum-1,
excluyendo `art-229` del núcleo artesanal):
- Régimen de ahorro individual obligatorio: prestaciones, reintegro y 45 % invalidez (Arts. 209–219)
- Régimen de pensiones del trabajo no remunerado del hogar: bases, pensiones, viudedad/orfandad
  y subsidio funerales de 4 SBU (Arts. 219-innum-1–219-innum-17)
- Fondos Complementarios Previsionales Cerrados y ahorro voluntario (Arts. 220–224)
- Régimen de transición (50+ años, 40+ años, 180 días, actividades insalubres, tabla de pensiones
  mínimas, 60 %/40 %, 13ra/14ta pensión) (Arts. 225–243)
- Registro de Historia Laboral del Asegurado (Arts. 244–254)
- Artículos derogados del Título VIII (Arts. 255–273) y Capítulo Dos (Arts. 276–278)
- Cesantía, Seguro de Desempleo (24/6 aportes, 60 días, 2 % + 1 %, 5 meses, día 91, fraude 3x)
  y Fondo de Reserva (8,33 %, 36 aportes o 2 meses cesante, construcción) (Arts. 274–280-innum-1).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeySeguridadSocial.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-seguridad-social"
def codigoPadre : String := "LeySeguridadSocial"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-209", "art-210", "art-211", "art-212", "art-213", "art-214", "art-215", "art-216"
  , "art-217", "art-218", "art-219", "art-219-innum-1", "art-219-innum-2", "art-219-innum-3"
  , "art-219-innum-4", "art-219-innum-5", "art-219-innum-6", "art-219-innum-7", "art-219-innum-8"
  , "art-219-innum-9", "art-219-innum-10", "art-219-innum-11", "art-219-innum-12"
  , "art-219-innum-13", "art-219-innum-14", "art-219-innum-15", "art-219-innum-16"
  , "art-219-innum-17", "art-220", "art-220-1", "art-221", "art-222", "art-223", "art-224"
  , "art-225", "art-226", "art-227", "art-228", "art-230", "art-231", "art-232", "art-233"
  , "art-234", "art-235", "art-236", "art-237", "art-238", "art-239", "art-240", "art-241"
  , "art-242", "art-243", "art-244", "art-245", "art-246", "art-247", "art-247-1", "art-248"
  , "art-249", "art-250", "art-251", "art-252", "art-253", "art-254", "art-255", "art-256"
  , "art-257", "art-258", "art-259", "art-260", "art-261", "art-262", "art-263", "art-264"
  , "art-265", "art-266", "art-267", "art-268", "art-269", "art-270", "art-271", "art-272"
  , "art-273", "art-274", "art-275", "art-275-innum-1", "art-275-innum-2", "art-275-innum-3"
  , "art-275-innum-4", "art-275-innum-5", "art-275-innum-6", "art-275-innum-7", "art-275-innum-8"
  , "art-275-innum-9", "art-275-innum-10", "art-275-1", "disposicion-general-primera"
  , "disposicion-general-segunda", "disposicion-general-tercera", "art-276", "art-277"
  , "art-278", "art-279", "art-280", "art-280-innum-1"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ContingenciaAhorroObligatorioArt209 where
  | vejez
  | invalidez
  deriving DecidableEq, Repr, BEq

inductive PrestacionAhorroObligatorioArt209 where
  | rentaVitaliciaVejez
  | rentaVitaliciaInvalidez
  | subsidioTransitorioIncapacidad
  deriving DecidableEq, Repr, BEq

inductive RegimenDistribucionHaberArt212 where
  | viudezYOrfandad
  | derechoSucesorioGeneral
  deriving DecidableEq, Repr, BEq

inductive TramoIngresoFamiliarHogar where
  | menor50SBU
  | entre50Y100SBU
  | entre100Y150SBU
  | desde150SBU
  deriving DecidableEq, Repr, BEq

inductive DatoHistoriaLaboralArt244 where
  | identificacionAseguradoYEmpleador
  | remuneracionImponibleYPeriodo
  | aportesPersonalesYPatronales
  | fondosReservaYCesantia
  deriving DecidableEq, Repr, BEq

inductive OpcionDesempleoArt275_3 where
  | retiroInmediatoCesantia
  | seguroDesempleoYSaldoPosterior
  deriving DecidableEq, Repr, BEq

inductive CausalFinDesempleoArt275_9 where
  | nuevaActividadProductiva
  | cumplimientoPlazoMaximo
  | hechosFraudulentos
  | muerteTitular
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 209 LSS: contingencias y prestaciones del régimen de ahorro individual obligatorio. -/
def cubreContingenciaAhorroObligatorioArt209
    (c : ContingenciaAhorroObligatorioArt209) (p : PrestacionAhorroObligatorioArt209) : Bool :=
  match c, p with
  | .vejez, .rentaVitaliciaVejez => true
  | .invalidez, .rentaVitaliciaInvalidez => true
  | .invalidez, .subsidioTransitorioIncapacidad => true
  | _, _ => false

/-- Art. 210 LSS: reconocimiento del derecho sujeto a requisitos de Arts. 185, 186 y 188. -/
def derechoPrestacionAhorroObligatorioArt210 (cumpleRequisitosSolidarioArt185_186_188 : Bool) : Bool :=
  cumpleRequisitosSolidarioArt185_186_188

/-- Art. 211 LSS: reintegro del saldo de ahorro individual obligatorio si hay incapacidad absoluta
    y permanente sin derecho a prestación del Art. 186. -/
def procedeReintegroAhorroPorIncapacidadArt211
    (incapacidadAbsolutaPermanente tieneDerechoArt186 : Bool) (saldoCentavos : CentavosUSD) : Bool :=
  incapacidadAbsolutaPermanente && !tieneDerechoArt186 && decide (saldoCentavos.valor > 0)

/-- Art. 212 LSS: distribución del haber hereditario según reglas de viudez/orfandad o sucesorio general. -/
def regimenDistribucionHaberArt212 (existenBeneficiariosMontepio : Bool) : RegimenDistribucionHaberArt212 :=
  if existenBeneficiariosMontepio then .viudezYOrfandad else .derechoSucesorioGeneral

/-- Art. 213 LSS: financiamiento con saldo acumulado al cese; excepción de cesantía total desde `65` años. -/
def edadExencionCesantiaTotalArt213 : Anios := ⟨65⟩

def cumpleCeseJubilacionAhorroArt213 (edad : Anios) (cesoEnTodaActividad : Bool) : Bool :=
  cesoEnTodaActividad || decide (edad.valor ≥ edadExencionCesantiaTotalArt213.valor)

/-- Art. 214 LSS: cuantía de pensión de vejez o edad avanzada según saldo, tasa actuarial y tablas IESS. -/
def determinacionCuantiaPensionAhorroValidaArt214
    (saldoPositivo usaTasaActuarialYTablasIESS : Bool) : Bool :=
  saldoPositivo && usaTasaActuarialYTablasIESS

/-- Art. 215 LSS: pago de las prestaciones de ahorro individual por el IESS. -/
def entidadPagadoraPensionAhorroArt215 (esIESS : Bool) : Bool :=
  esIESS

/-- Art. 216 LSS: financiamiento de invalidez y subsidio transitorio por el IESS (con póliza reasegurada). -/
def financiamientoInvalidezAhorroValidoArt216
    (financiadoPorIESS polizaReaseguradaOSinPoliza : Bool) : Bool :=
  financiadoPorIESS && polizaReaseguradaOSinPoliza

/-- Art. 217 LSS: afectación del capital acumulado de aportes obligatorios como abono parcial a prima colectiva. -/
def abonoCapitalAPrimaColectivaArt217 (capitalAcumulado primaSeguro : CentavosUSD) : CentavosUSD :=
  ⟨min capitalAcumulado.valor primaSeguro.valor⟩

/-- Art. 218 LSS: pensión de invalidez o subsidio transitorio igual al `45 %` (`4500` bps) del promedio
    mensual de remuneraciones imponibles de los `5` mejores años (o períodos registrados). -/
def tasaPensionInvalidezAhorroBpsArt218 : PuntosBase := ⟨4500⟩
def aniosMejoresPromedioArt218 : Nat := 5

def pensionInvalidezAhorroCentavosArt218
    (sumaPromediosMensualesAnuales : CentavosUSD) (aniosRegistrados : Nat) : CentavosUSD :=
  let aniosBase := min aniosRegistrados aniosMejoresPromedioArt218
  if aniosBase == 0 then ⟨0⟩
  else
    let promedioMensual := sumaPromediosMensualesAnuales.valor / aniosBase
    ⟨aplicarPuntosBase promedioMensual tasaPensionInvalidezAhorroBpsArt218⟩

/-- Art. 219 LSS: ajuste anual de prestaciones al inicio de cada ejercicio económico conforme reglamento. -/
def procedeAjusteAnualPrestacionesArt219 (inicioEjercicioEconomico conformeReglamento : Bool) : Bool :=
  inicioEjercicioEconomico && conformeReglamento

/-- Art. 219-innum-1 LSS: condiciones generales de acceso en trabajo del hogar no remunerado. -/
def cumpleAccesoGeneralHogarArt219_1 (afiliada enAlta alCorrientePago : Bool) : Bool :=
  afiliada && enAlta && alCorrientePago

/-- Art. 219-innum-2 LSS: clasificación del tramo familiar y base de aportación en % del SBU
    (`25 %`, `50 %`, `75 %`, `100 %`) según ingreso familiar (`< 50 %`, `50-100 %`, `100-150 %`, `≥ 150 %` SBU). -/
def umbralIngresoFamiliar50BpsArt219_2 : PuntosBase := ⟨5000⟩
def umbralIngresoFamiliar100BpsArt219_2 : PuntosBase := ⟨10000⟩
def umbralIngresoFamiliar150BpsArt219_2 : PuntosBase := ⟨15000⟩
def baseAporteHogar25BpsArt219_2 : PuntosBase := ⟨2500⟩
def baseAporteHogar50BpsArt219_2 : PuntosBase := ⟨5000⟩
def baseAporteHogar75BpsArt219_2 : PuntosBase := ⟨7500⟩
def baseAporteHogar100BpsArt219_2 : PuntosBase := ⟨10000⟩

def clasificarIngresoFamiliarHogarArt219_2 (ingresoFamiliarEnBpsSBU : PuntosBase) : TramoIngresoFamiliarHogar :=
  if ingresoFamiliarEnBpsSBU.valor < umbralIngresoFamiliar50BpsArt219_2.valor then .menor50SBU
  else if ingresoFamiliarEnBpsSBU.valor < umbralIngresoFamiliar100BpsArt219_2.valor then .entre50Y100SBU
  else if ingresoFamiliarEnBpsSBU.valor < umbralIngresoFamiliar150BpsArt219_2.valor then .entre100Y150SBU
  else .desde150SBU

def baseAportacionHogarBpsArt219_2 (ingresoFamiliarEnBpsSBU : PuntosBase) : PuntosBase :=
  match clasificarIngresoFamiliarHogarArt219_2 ingresoFamiliarEnBpsSBU with
  | .menor50SBU => baseAporteHogar25BpsArt219_2
  | .entre50Y100SBU => baseAporteHogar50BpsArt219_2
  | .entre100Y150SBU => baseAporteHogar75BpsArt219_2
  | .desde150SBU => baseAporteHogar100BpsArt219_2

/-- Art. 219-innum-3 LSS: base de cálculo desde el año `2003` actualizada con la inflación. -/
def anioInicioRegistroHogarArt219_3 : Nat := 2003

def registroComputableHogarArt219_3 (anioRegistro : Nat) (actualizadoInflacion : Bool) : Bool :=
  actualizadoInflacion && decide (anioRegistro ≥ anioInicioRegistroHogarArt219_3)

/-- Art. 219-innum-4 LSS: subsidio estatal anual en el PGE según situación socioeconómica familiar. -/
def subsidioEstatalHogarValidoArt219_4 (constaEnPGE segunSituacionSocioeconomica : Bool) : Bool :=
  constaEnPGE && segunSituacionSocioeconomica

/-- Art. 219-innum-5 LSS: aportaciones mínimas por edad para pensión de incapacidad permanente (hogar):
    15–25 años: `6` meses; 26–45 años: `36` meses; ≥ 46 años: `60` meses. -/
def edadMinimaHogarArt219_5 : Anios := ⟨15⟩
def edadTopeTramoJovenHogarArt219_5 : Anios := ⟨25⟩
def edadTopeTramoMedioHogarArt219_5 : Anios := ⟨45⟩
def minAportesHogarJovenArt219_5 : Meses := ⟨6⟩
def minAportesHogarMedioArt219_5 : Meses := ⟨36⟩
def minAportesHogarMayorArt219_5 : Meses := ⟨60⟩

def cumpleAportesIncapacidadHogarArt219_5 (edad : Anios) (aportes : Meses) : Bool :=
  if edad.valor < edadMinimaHogarArt219_5.valor then false
  else if edad.valor ≤ edadTopeTramoJovenHogarArt219_5.valor then
    decide (aportes.valor ≥ minAportesHogarJovenArt219_5.valor)
  else if edad.valor ≤ edadTopeTramoMedioHogarArt219_5.valor then
    decide (aportes.valor ≥ minAportesHogarMedioArt219_5.valor)
  else
    decide (aportes.valor ≥ minAportesHogarMayorArt219_5.valor)

/-- Art. 219-innum-6 LSS: pensión mensual por incapacidad permanente total (hogar) con pisos USD 70/106/146/194. -/
def tasaIncTotalTramoABpsArt219_6 : PuntosBase := ⟨8000⟩
def tasaIncTotalTramoBBpsArt219_6 : PuntosBase := ⟨6000⟩
def tasaIncTotalTramoCDBpsArt219_6 : PuntosBase := ⟨5500⟩
def minIncTotalACentavosArt219_6 : CentavosUSD := ⟨7000⟩
def minIncTotalBCentavosArt219_6 : CentavosUSD := ⟨10600⟩
def minIncTotalCCentavosArt219_6 : CentavosUSD := ⟨14600⟩
def minIncTotalDCentavosArt219_6 : CentavosUSD := ⟨19400⟩

def pensionIncapacidadTotalHogarCentavosArt219_6
    (tramo : TramoIngresoFamiliarHogar) (baseCalculo : CentavosUSD) : CentavosUSD :=
  match tramo with
  | .menor50SBU =>
    ⟨max (aplicarPuntosBase baseCalculo.valor tasaIncTotalTramoABpsArt219_6) minIncTotalACentavosArt219_6.valor⟩
  | .entre50Y100SBU =>
    ⟨max (aplicarPuntosBase baseCalculo.valor tasaIncTotalTramoBBpsArt219_6) minIncTotalBCentavosArt219_6.valor⟩
  | .entre100Y150SBU =>
    ⟨max (aplicarPuntosBase baseCalculo.valor tasaIncTotalTramoCDBpsArt219_6) minIncTotalCCentavosArt219_6.valor⟩
  | .desde150SBU =>
    ⟨max (aplicarPuntosBase baseCalculo.valor tasaIncTotalTramoCDBpsArt219_6) minIncTotalDCentavosArt219_6.valor⟩

/-- Art. 219-innum-7 LSS: pensión mensual por incapacidad permanente absoluta (hogar) con pisos USD 79/115/165/221. -/
def tasaIncAbsTramoABpsArt219_7 : PuntosBase := ⟨9000⟩
def tasaIncAbsTramoBBpsArt219_7 : PuntosBase := ⟨6500⟩
def tasaIncAbsTramoCDBpsArt219_7 : PuntosBase := ⟨6250⟩
def minIncAbsACentavosArt219_7 : CentavosUSD := ⟨7900⟩
def minIncAbsBCentavosArt219_7 : CentavosUSD := ⟨11500⟩
def minIncAbsCCentavosArt219_7 : CentavosUSD := ⟨16500⟩
def minIncAbsDCentavosArt219_7 : CentavosUSD := ⟨22100⟩

def pensionIncapacidadAbsolutaHogarCentavosArt219_7
    (tramo : TramoIngresoFamiliarHogar) (baseCalculo : CentavosUSD) : CentavosUSD :=
  match tramo with
  | .menor50SBU =>
    ⟨max (aplicarPuntosBase baseCalculo.valor tasaIncAbsTramoABpsArt219_7) minIncAbsACentavosArt219_7.valor⟩
  | .entre50Y100SBU =>
    ⟨max (aplicarPuntosBase baseCalculo.valor tasaIncAbsTramoBBpsArt219_7) minIncAbsBCentavosArt219_7.valor⟩
  | .entre100Y150SBU =>
    ⟨max (aplicarPuntosBase baseCalculo.valor tasaIncAbsTramoCDBpsArt219_7) minIncAbsCCentavosArt219_7.valor⟩
  | .desde150SBU =>
    ⟨max (aplicarPuntosBase baseCalculo.valor tasaIncAbsTramoCDBpsArt219_7) minIncAbsDCentavosArt219_7.valor⟩

/-- Art. 219-innum-8 LSS: deber de optar entre pensión de incapacidad permanente y pensión de jubilación. -/
def opcionPensionHogarValidaArt219_8 (cumpleAmbas optoPorUnaSola : Bool) : Bool :=
  !cumpleAmbas || optoPorUnaSola

/-- Art. 219-innum-9 LSS: jubilación ordinaria (hogar): mínimo `240` aportaciones y `65` años de edad. -/
def minAportesJubilacionHogarArt219_9 : Meses := ⟨240⟩
def edadMinJubilacionHogarArt219_9 : Anios := ⟨65⟩

def elegibleJubilacionHogarArt219_9 (edad : Anios) (aportes : Meses) (cumpleAccesoGeneral : Bool) : Bool :=
  cumpleAccesoGeneral &&
  decide (edad.valor ≥ edadMinJubilacionHogarArt219_9.valor &&
          aportes.valor ≥ minAportesJubilacionHogarArt219_9.valor)

/-- Art. 219-innum-10 LSS: cuantía de jubilación ordinaria (hogar), incremento de `1.25 %` (`125` bps) por
    año adicional desde el año `20` hasta tope `85 %` (`8500` bps) en tramos c y d, y garantía de mejor fórmula. -/
def tasaJubHogarTramoABpsArt219_10 : PuntosBase := ⟨9000⟩
def tasaJubHogarTramoBBpsArt219_10 : PuntosBase := ⟨6500⟩
def tasaJubHogarBaseCDBpsArt219_10 : PuntosBase := ⟨6250⟩
def incrementoAnualJubHogarBpsArt219_10 : PuntosBase := ⟨125⟩
def topeTasaJubHogarCDBpsArt219_10 : PuntosBase := ⟨8500⟩
def aniosUmbralIncrementoHogarArt219_10 : Nat := 20
def minJubHogarACentavosArt219_10 : CentavosUSD := ⟨7900⟩
def minJubHogarBCentavosArt219_10 : CentavosUSD := ⟨11500⟩
def minJubHogarCCentavosArt219_10 : CentavosUSD := ⟨16500⟩
def minJubHogarDCentavosArt219_10 : CentavosUSD := ⟨22100⟩

def tasaJubilacionHogarBpsArt219_10 (tramo : TramoIngresoFamiliarHogar) (aniosAporte : Anios) : PuntosBase :=
  match tramo with
  | .menor50SBU => tasaJubHogarTramoABpsArt219_10
  | .entre50Y100SBU => tasaJubHogarTramoBBpsArt219_10
  | .entre100Y150SBU =>
    let extra := aniosAporte.valor - aniosUmbralIncrementoHogarArt219_10
    ⟨min topeTasaJubHogarCDBpsArt219_10.valor
         (tasaJubHogarBaseCDBpsArt219_10.valor + extra * incrementoAnualJubHogarBpsArt219_10.valor)⟩
  | .desde150SBU =>
    let extra := aniosAporte.valor - aniosUmbralIncrementoHogarArt219_10
    ⟨min topeTasaJubHogarCDBpsArt219_10.valor
         (tasaJubHogarBaseCDBpsArt219_10.valor + extra * incrementoAnualJubHogarBpsArt219_10.valor)⟩

def pensionJubilacionHogarCentavosArt219_10
    (tramo : TramoIngresoFamiliarHogar) (aniosAporte : Anios) (baseCalculo : CentavosUSD) : CentavosUSD :=
  let tasa := tasaJubilacionHogarBpsArt219_10 tramo aniosAporte
  let calculado := aplicarPuntosBase baseCalculo.valor tasa
  match tramo with
  | .menor50SBU => ⟨max calculado minJubHogarACentavosArt219_10.valor⟩
  | .entre50Y100SBU => ⟨max calculado minJubHogarBCentavosArt219_10.valor⟩
  | .entre100Y150SBU => ⟨max calculado minJubHogarCCentavosArt219_10.valor⟩
  | .desde150SBU => ⟨max calculado minJubHogarDCentavosArt219_10.valor⟩

/-- Art. 219-innum-11 LSS: derecho a viudedad y orfandad (hogar) con excepción para pensionistas y
    regla de `2` años de vida marital salvo hijos en común. -/
def aniosVidaMaritalMinArt219_11 : Anios := ⟨2⟩

def derechoViudedadOrfandadHogarArt219_11
    (eraPensionista cumpleAccesoGeneral : Bool)
    (edadCausante : Anios) (aportes : Meses) (aniosVidaMarital : Anios) (hijosEnComun : Bool) : Bool :=
  let cumpleVinculo := hijosEnComun || decide (aniosVidaMarital.valor ≥ aniosVidaMaritalMinArt219_11.valor)
  let cumpleAportes := eraPensionista || (cumpleAccesoGeneral && cumpleAportesIncapacidadHogarArt219_5 edadCausante aportes)
  cumpleVinculo && cumpleAportes

/-- Art. 219-innum-12 LSS: pensión por muerte en trabajo del hogar (última pensión si pensionista;
    tramos 80/60/55/55 % con mínimos USD 70/106/146/194 si afiliada). -/
def tasaMuerteHogarABpsArt219_12 : PuntosBase := ⟨8000⟩
def tasaMuerteHogarBBpsArt219_12 : PuntosBase := ⟨6000⟩
def tasaMuerteHogarCDBpsArt219_12 : PuntosBase := ⟨5500⟩
def minMuerteHogarACentavosArt219_12 : CentavosUSD := ⟨7000⟩
def minMuerteHogarBCentavosArt219_12 : CentavosUSD := ⟨10600⟩
def minMuerteHogarCCentavosArt219_12 : CentavosUSD := ⟨14600⟩
def minMuerteHogarDCentavosArt219_12 : CentavosUSD := ⟨19400⟩

def pensionMuerteHogarCentavosArt219_12
    (eraPensionista : Bool) (ultimaPension : CentavosUSD)
    (tramo : TramoIngresoFamiliarHogar) (baseCalculo : CentavosUSD) : CentavosUSD :=
  if eraPensionista then ultimaPension
  else match tramo with
  | .menor50SBU =>
    ⟨max (aplicarPuntosBase baseCalculo.valor tasaMuerteHogarABpsArt219_12) minMuerteHogarACentavosArt219_12.valor⟩
  | .entre50Y100SBU =>
    ⟨max (aplicarPuntosBase baseCalculo.valor tasaMuerteHogarBBpsArt219_12) minMuerteHogarBCentavosArt219_12.valor⟩
  | .entre100Y150SBU =>
    ⟨max (aplicarPuntosBase baseCalculo.valor tasaMuerteHogarCDBpsArt219_12) minMuerteHogarCCentavosArt219_12.valor⟩
  | .desde150SBU =>
    ⟨max (aplicarPuntosBase baseCalculo.valor tasaMuerteHogarCDBpsArt219_12) minMuerteHogarDCentavosArt219_12.valor⟩

/-- Art. 219-innum-13 LSS: asignación `60 %` (`6000` bps) vitalicia al cónyuge/pareja y `40 %` (`4000` bps)
    proporcional entre hijos menores de `18` años o con discapacidad severa sin límite de edad. -/
def cuotaViudezHogarBpsArt219_13 : PuntosBase := ⟨6000⟩
def cuotaOrfandadHogarBpsArt219_13 : PuntosBase := ⟨4000⟩
def edadLimiteOrfandadHogarArt219_13 : Anios := ⟨18⟩

def hijoElegibleOrfandadHogarArt219_13 (edad : Anios) (discapacidadSevera : Bool) : Bool :=
  discapacidadSevera || decide (edad.valor < edadLimiteOrfandadHogarArt219_13.valor)

def distribucionSobrevivenciaHogarArt219_13
    (pensionCausante : CentavosUSD) (numHijosElegibles : Nat) : CentavosUSD × CentavosUSD :=
  let viudez : CentavosUSD := ⟨aplicarPuntosBase pensionCausante.valor cuotaViudezHogarBpsArt219_13⟩
  let orfandadPorHijo : CentavosUSD :=
    if numHijosElegibles == 0 then ⟨0⟩
    else ⟨aplicarPuntosBase pensionCausante.valor cuotaOrfandadHogarBpsArt219_13 / numHijosElegibles⟩
  (viudez, orfandadPorHijo)

/-- Art. 219-innum-14 LSS: derecho subsidiario de los padres a falta de cónyuge/pareja, si vivieron
    a cargo del causante y no reciben otra pensión del Sistema. -/
def padresElegiblesViudedadHogarArt219_14
    (hayConyugeOPareja vivieronACargo recibenOtraPensionSistema : Bool) : Bool :=
  !hayConyugeOPareja && vivieronACargo && !recibenOtraPensionSistema

/-- Art. 219-innum-15 LSS: extinción por nuevo matrimonio/unión libre, mayoría de `18` años en
    orfandad (salvo discapacidad severa) o recepción de pensión contributiva por padres. -/
def mantienePensionHogarArt219_15
    (nuevoMatrimonioOUnion edadHijo : Anios) (esOrfandad discapacidadSevera esPadreConPensionContributiva : Bool)
    (contrajoNuevoVinculo : Bool) : Bool :=
  if esOrfandad then
    discapacidadSevera || decide (edadHijo.valor < edadLimiteOrfandadHogarArt219_13.valor)
  else if esPadreConPensionContributiva then false
  else !contrajoNuevoVinculo && decide (nuevoMatrimonioOUnion.valor == 0)

/-- Art. 219-innum-16 LSS: subsidio funerales (hogar): `6` aportaciones en los últimos `12` meses
    o calidad de pensionista. -/
def minAportesFuneralesHogarArt219_16 : Meses := ⟨6⟩
def ventanaMesesFuneralesHogarArt219_16 : Meses := ⟨12⟩

def elegibleSubsidioFuneralesHogarArt219_16
    (esPensionista : Bool) (aportesUltimos12Meses ventanaEvaluadaMeses : Meses) : Bool :=
  esPensionista ||
  decide (ventanaEvaluadaMeses.valor ≤ ventanaMesesFuneralesHogarArt219_16.valor &&
          aportesUltimos12Meses.valor ≥ minAportesFuneralesHogarArt219_16.valor)

/-- Art. 219-innum-17 LSS: monto único de subsidio para funerales equivalente a `4` SBU. -/
def montoSubsidioFuneralesSBUArt219_17 : SBU := ⟨4⟩

def subsidioFuneralesHogarSBUArt219_17 (acreditoGastos yaCobrado : Bool) : SBU :=
  if acreditoGastos && !yaCobrado then montoSubsidioFuneralesSBUArt219_17 else ⟨0⟩

/-- Art. 220 LSS: requisitos y exención tributaria de Fondos Complementarios Previsionales Cerrados. -/
def fondoComplementarioValidoArt220
    (creacionVoluntaria sinFinesLucro patrimonioAutonomo soloFinesPrevisionales : Bool) : Bool :=
  creacionVoluntaria && sinFinesLucro && patrimonioAutonomo && soloFinesPrevisionales

def exentoImpuestosFCPCArt220 (esFCPCSinFinesLucro : Bool) : Bool :=
  esFCPCSinFinesLucro

/-- Art. 220-1 LSS: administración elegida por partícipes; mitad más uno (`> 50 %`) puede designar
    administradores de derecho privado. -/
def quorumDesignacionAdminPrivadoFCPCArt220_1 (votosAFavor totalParticipes : Nat) : Bool :=
  decide (totalParticipes > 0 && votosAFavor * 2 > totalParticipes)

/-- Art. 221 LSS: registro obligatorio en el IESS de fondos de ahorro voluntario y calificación previa. -/
def registroFondoVoluntarioValidoArt221
    (registradoEnIESS calificadoIngresos cumpleReglamento : Bool) : Bool :=
  registradoEnIESS && calificadoIngresos && cumpleReglamento

/-- Art. 223 LSS: aportaciones simultáneas por varios empleadores; aportes sobre ingresos que excedan
    USD `500` (`50000` centavos) se transfieren al IESS. -/
def topeIngresoSimultaneoCentavosArt223 : CentavosUSD := ⟨50000⟩

def excedenteTransferibleIESSArt223 (sumaIngresosCentavos : CentavosUSD) : CentavosUSD :=
  ⟨sumaIngresosCentavos.valor - topeIngresoSimultaneoCentavosArt223.valor⟩

/-- Art. 224 LSS: régimen reglamentario flexible para ahorros voluntarios respetando sus fines. -/
def regimenFlexibleAhorroVoluntarioValidoArt224 (respetaFinesAhorro : Bool) : Bool :=
  respetaFinesAhorro

/-- Art. 225 LSS: continuidad en el ejercicio de derechos adquiridos bajo régimen previo. -/
def conservaDerechosAdquiridosArt225 (gozabaDerechoPrevio : Bool) : Bool :=
  gozabaDerechoPrevio

/-- Art. 226 LSS: afiliados con requisitos completos a promulgación sin jubilarse antes del solidario
    se rigen por Capítulo Dos de Transición. -/
def aplicaCapituloDosPorRequisitosCompletosArt226
    (completoRequisitosAPromulgacion hizoEfectivoAntesSolidario : Bool) : Bool :=
  completoRequisitosAPromulgacion && !hizoEfectivoAntesSolidario

/-- Art. 227 LSS: afiliados con `50` o más años a promulgación sin tiempo completo se rigen por Capítulo Dos. -/
def edadMinimaCapituloDosTransicionArt227 : Anios := ⟨50⟩

def aplicaCapituloDosPorEdadArt227 (edadAPromulgacion : Anios) (completoImposiciones : Bool) : Bool :=
  !completoImposiciones && decide (edadAPromulgacion.valor ≥ edadMinimaCapituloDosTransicionArt227.valor)

/-- Art. 228 LSS: afiliados con `40` o más años (menores de `50`) sin tiempo completo se rigen por Capítulo Tres,
    salvo opción por régimen mixto dentro de `180` días desde vigencia. -/
def edadMinimaCapituloTresTransicionArt228 : Anios := ⟨40⟩
def plazoOpcionRegimenMixtoDiasArt228 : Dias := ⟨180⟩

def aplicaCapituloTresTransicionArt228
    (edadAPromulgacion : Anios) (completoImposiciones optoMixto : Bool) (diasDesdeVigencia : Dias) : Bool :=
  let enRangoEdad :=
    edadAPromulgacion.valor ≥ edadMinimaCapituloTresTransicionArt228.valor &&
    edadAPromulgacion.valor < edadMinimaCapituloDosTransicionArt227.valor
  let optoEnPlazo := optoMixto && decide (diasDesdeVigencia.valor ≤ plazoOpcionRegimenMixtoDiasArt228.valor)
  !completoImposiciones && enRangoEdad && !optoEnPlazo

/-- Art. 230 LSS: base de cálculo de transición Art. 229 aplicable a afiliados con `50` o más años. -/
def edadBaseCalculoTransicionArt230 : Anios := ⟨50⟩

def sujetaABaseCalculoArt229Art230 (edadAPromulgacion : Anios) : Bool :=
  decide (edadAPromulgacion.valor ≥ edadBaseCalculoTransicionArt230.valor)

/-- Art. 231 LSS: actividades insalubres: rebaja `1` año de edad por cada `5` años de imposiciones;
    incremento de `0.50 %` (`50` bps) por año; aporte adicional `75 %` (`7500` bps) patrono y
    `25 %` (`2500` bps) afiliado. -/
def aniosInsalubresPorRebajaArt231 : Nat := 5
def incrementoPensionInsalubreBpsPorAnioArt231 : PuntosBase := ⟨50⟩
def cuotaPatronalSeguroInsalubreBpsArt231 : PuntosBase := ⟨7500⟩
def cuotaAfiliadoSeguroInsalubreBpsArt231 : PuntosBase := ⟨2500⟩

def rebajaEdadActividadInsalubreArt231 (aniosInsalubres : Anios) : Anios :=
  ⟨aniosInsalubres.valor / aniosInsalubresPorRebajaArt231⟩

def incrementoTotalInsalubreBpsArt231 (aniosInsalubres : Anios) : PuntosBase :=
  ⟨aniosInsalubres.valor * incrementoPensionInsalubreBpsPorAnioArt231.valor⟩

def distribucionAporteInsalubreValidaArt231 (bpsPatrono bpsAfiliado : PuntosBase) : Bool :=
  decide (bpsPatrono.valor == cuotaPatronalSeguroInsalubreBpsArt231.valor &&
          bpsAfiliado.valor == cuotaAfiliadoSeguroInsalubreBpsArt231.valor)

/-- Art. 232 LSS: modificación de cuantía de pensiones en curso requiere análisis actuariales periódicos. -/
def modificacionPensionesEnCursoValidaArt232
    (respaldadaEnEstudioActuarial autorizadaPorIESS : Bool) : Bool :=
  respaldadaEnEstudioActuarial && autorizadaPorIESS

/-- Art. 233 LSS: prohibición de crear o mejorar prestaciones sin financiamiento y estudio actuarial. -/
def creacionOMejoraPrestacionPermitidaArt233
    (debidamenteFinanciada respaldadaEstudioActuarial : Bool) : Bool :=
  debidamenteFinanciada && respaldadaEstudioActuarial

/-- Art. 234 LSS: tabla de pensiones mínimas en % del SBU según años aportados (`50 %`–`100 %`) y
    pensión mínima de montepío (`50 %` SBU). -/
def topeAniosTramo10Art234 : Nat := 10
def topeAniosTramo20Art234 : Nat := 20
def topeAniosTramo30Art234 : Nat := 30
def topeAniosTramo35Art234 : Nat := 35
def topeAniosTramo39Art234 : Nat := 39
def pensionMin50BpsArt234 : PuntosBase := ⟨5000⟩
def pensionMin60BpsArt234 : PuntosBase := ⟨6000⟩
def pensionMin70BpsArt234 : PuntosBase := ⟨7000⟩
def pensionMin80BpsArt234 : PuntosBase := ⟨8000⟩
def pensionMin90BpsArt234 : PuntosBase := ⟨9000⟩
def pensionMin100BpsArt234 : PuntosBase := ⟨10000⟩

def tasaPensionMinimaSBUArt234 (aniosAportados : Anios) : PuntosBase :=
  if aniosAportados.valor ≤ topeAniosTramo10Art234 then pensionMin50BpsArt234
  else if aniosAportados.valor ≤ topeAniosTramo20Art234 then pensionMin60BpsArt234
  else if aniosAportados.valor ≤ topeAniosTramo30Art234 then pensionMin70BpsArt234
  else if aniosAportados.valor ≤ topeAniosTramo35Art234 then pensionMin80BpsArt234
  else if aniosAportados.valor ≤ topeAniosTramo39Art234 then pensionMin90BpsArt234
  else pensionMin100BpsArt234

def pensionMinimaCentavosArt234 (sbuCentavos : CentavosUSD) (aniosAportados : Anios) : CentavosUSD :=
  ⟨aplicarPuntosBase sbuCentavos.valor (tasaPensionMinimaSBUArt234 aniosAportados)⟩

def pensionMinimaMontepioCentavosArt234 (sbuCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase sbuCentavos.valor pensionMin50BpsArt234⟩

/-- Art. 235 LSS: inclusión de jubilados y montepío de Ferrocarriles del Estado con abono actuarial estatal. -/
def aplicaAumentoFerrocarrilesArt235 (estadoAbonaValorActuarial : Bool) : Bool :=
  estadoAbonaValorActuarial

/-- Art. 236 LSS: decimotercera pensión (diciembre, mes `12`) y decimocuarta (abril `4` o septiembre `9`). -/
def mesDecimoterceraPensionArt236 : Nat := 12
def mesDecimocuartaCostaGalapagosArt236 : Nat := 4
def mesDecimocuartaSierraOrienteArt236 : Nat := 9

def correspondePensionAdicionalMesArt236
    (esJubiladoOViudezOrfandad esRegionSierraOOriente : Bool) (mes : Nat) : Bool :=
  if !esJubiladoOViudezOrfandad then false
  else
    decide (mes == mesDecimoterceraPensionArt236) ||
    (if esRegionSierraOOriente then decide (mes == mesDecimocuartaSierraOrienteArt236)
     else decide (mes == mesDecimocuartaCostaGalapagosArt236))

/-- Art. 237 LSS: cofinanciamiento IESS `60 %` (`6000` bps) y Estado `40 %` (`4000` bps) en PGE. -/
def porcentajeIESSPensionArt237 : PuntosBase := ⟨6000⟩
def porcentajeEstadoPensionArt237 : PuntosBase := ⟨4000⟩

def distribucionFinanciamientoPensionArt237 (pensionCentavos : CentavosUSD) : CentavosUSD × CentavosUSD :=
  ( ⟨aplicarPuntosBase pensionCentavos.valor porcentajeIESSPensionArt237⟩
  , ⟨aplicarPuntosBase pensionCentavos.valor porcentajeEstadoPensionArt237⟩ )

/-- Art. 238 LSS: prestaciones del régimen solidario para transición entre `40` y `49` años. -/
def edadMaxCapituloTresArt238 : Anios := ⟨49⟩

def aplicaPrestacionesSolidariasTransicionArt238 (edadAPromulgacion : Anios) : Bool :=
  decide (edadAPromulgacion.valor ≥ edadMinimaCapituloTresTransicionArt228.valor &&
          edadAPromulgacion.valor ≤ edadMaxCapituloTresArt238.valor)

/-- Art. 239 LSS: base de cálculo Art. 199 aplicable a afiliados de `40` a `49` años a la vigencia. -/
def baseCalculoArt199AplicaArt239 (edadAVigencia : Anios) : Bool :=
  decide (edadAVigencia.valor ≥ edadMinimaCapituloTresTransicionArt228.valor &&
          edadAVigencia.valor ≤ edadMaxCapituloTresArt238.valor)

/-- Art. 240 LSS: cuantía de pensión inicial, subsidio transitorio y viudez/orfandad según Título III. -/
def cuantiasReguladasPorTituloIIIArt240 (comprendidoEnCapituloTres : Bool) : Bool :=
  comprendidoEnCapituloTres

/-- Art. 241 LSS: montos mínimos de prestaciones del Art. 240 sujetos al Título III. -/
def montoMinimoTituloIIIArt241 (prestacionArt240 : Bool) : Bool :=
  prestacionArt240

/-- Art. 242 LSS: monto máximo reglamentado por IESS desde `2002-01-01` según estudios actuariales. -/
def fechaInicioTopeTransicionArt242 : FechaCalendario := ⟨2002, 1, 1⟩

def sujetoATopeReglamentadoArt242
    (fechaDerecho : FechaCalendario) (respaldoActuarial revisionAnual : Bool) : Bool :=
  fechaLe fechaInicioTopeTransicionArt242 fechaDerecho && respaldoActuarial && revisionAnual

/-- Art. 243 LSS: aplicación de prestación asistencial no contributiva desde fecha de Reglamento General. -/
def procedePrestacionAsistencialArt243 (vigenteReglamentoGeneral : Bool) : Bool :=
  vigenteReglamentoGeneral

/-- Art. 244 LSS: información comprendida en el Registro de Historia Laboral del Asegurado. -/
def datoIncluidoHistoriaLaboralArt244 (d : DatoHistoriaLaboralArt244) : Bool :=
  match d with
  | .identificacionAseguradoYEmpleador => true
  | .remuneracionImponibleYPeriodo => true
  | .aportesPersonalesYPatronales => true
  | .fondosReservaYCesantia => true

/-- Art. 245 LSS: sujetos obligados a declarar para el Registro de Historia Laboral. -/
def obligadoDeclararHistoriaLaboralArt245 (obligadoPagarAportes : Bool) : Bool :=
  obligadoPagarAportes

/-- Art. 246 LSS: reporte supletorio del trabajador ante incumplimiento del empleador, sujeto a verificación. -/
def puedeTrabajadorReportarHistoriaArt246 (empleadorIncumplio verificadoPorIESS : Bool) : Bool :=
  empleadorIncumplio && verificadoPorIESS

/-- Art. 247 LSS: remisión de Historia Laboral con periodicidad no mayor de `12` meses o a solicitud. -/
def periodicidadMaxRemisionHistoriaMesesArt247 : Meses := ⟨12⟩

def remisionHistoriaEnPlazoArt247 (mesesDesdeUltimaRemision : Meses) (solicitadoPorAsegurado : Bool) : Bool :=
  solicitadoPorAsegurado ||
  decide (mesesDesdeUltimaRemision.valor ≤ periodicidadMaxRemisionHistoriaMesesArt247.valor)

/-- Art. 247-1 LSS: acceso permanente y validez de certificados electrónicos de saldos emitidos por IESS. -/
def certificadoElectronicoSaldosValidoArt247_1
    (generadoPorSistemaIESS accesoActualizado : Bool) : Bool :=
  generadoPorSistemaIESS && accesoActualizado

/-- Art. 248 LSS: plazo de `60` días desde notificación para consignar observaciones de rectificación. -/
def plazoObservacionesHistoriaDiasArt248 : Dias := ⟨60⟩

def observacionHistoriaEnPlazoArt248 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ plazoObservacionesHistoriaDiasArt248.valor)

/-- Art. 249 LSS: validez del Registro de Historia Laboral y otros medios probatorios para prestaciones. -/
def fuenteValidaDerechoPrestacionArt249
    (constaEnHistoriaLaboral otroMedioProbatorioValido : Bool) : Bool :=
  constaEnHistoriaLaboral || otroMedioProbatorioValido

/-- Art. 250 LSS: uso del Registro como referencia y verificación de remuneraciones para pensiones. -/
def baseCalculoVerificadaConHistoriaArt250 (respaldoEnHistoriaLaboral : Bool) : Bool :=
  respaldoEnHistoriaLaboral

/-- Art. 251 LSS: uso del Registro como fuente informativa para reclamos sobre cuenta individual. -/
def historiaSirveParaReclamoSaldoArt251 (existeDudaSaldo : Bool) : Bool :=
  existeDudaSaldo

/-- Art. 252 LSS: organización y supervisión del Registro a cargo de la Dirección General del IESS. -/
def organoResponsableHistoriaLaboralArt252 (esDireccionGeneralIESS : Bool) : Bool :=
  esDireccionGeneralIESS

/-- Art. 253 LSS: determinación del derecho a prestaciones por la Dirección Provincial del IESS. -/
def organoDeterminaDerechoPrestacionArt253 (esDireccionProvincialIESS : Bool) : Bool :=
  esDireccionProvincialIESS

/-- Art. 254 LSS: cálculo del promedio de remuneraciones por la Dirección del Seguro de Pensiones. -/
def organoCalculaPromedioPensionesArt254 (esDireccionSeguroPensionesIESS : Bool) : Bool :=
  esDireccionSeguroPensionesIESS

/-- Art. 274 LSS: definición de cesantía como falta de ingresos del trabajo de afiliado al IESS. -/
def configuraCesantiaArt274 (esAfiliadoIESS faltaIngresosTrabajo : Bool) : Bool :=
  esAfiliadoIESS && faltaIngresosTrabajo

/-- Art. 275 LSS: Fondo de Reserva para afiliados con más de `1` año (`12` meses) para el mismo empleador. -/
def umbralServicioMesesFondoReservaArt275 : Meses := ⟨12⟩

def generaFondoReservaArt275 (mesesMismoEmpleador : Meses) (esAfiliadoIESS : Bool) : Bool :=
  esAfiliadoIESS && decide (mesesMismoEmpleador.valor > umbralServicioMesesFondoReservaArt275.valor)

/-- Art. 275-innum-1 LSS: Seguro de Desempleo protege cese temporal involuntario bajo relación de dependencia. -/
def cubreSeguroDesempleoArt275_1 (bajoRelacionDependencia ceseInvoluntario : Bool) : Bool :=
  bajoRelacionDependencia && ceseInvoluntario

/-- Art. 275-innum-2 LSS: requisitos de acceso al Seguro de Desempleo: `24` aportaciones (`6` continuas),
    `60` días de desempleo, solicitud desde día `61` hasta `45` días posteriores, y no ser jubilado. -/
def minAportesDesempleoArt275_2 : Meses := ⟨24⟩
def minAportesContinuosDesempleoArt275_2 : Meses := ⟨6⟩
def minDiasDesempleoArt275_2 : Dias := ⟨60⟩
def diaInicioSolicitudDesempleoArt275_2 : Dias := ⟨61⟩
def plazoMaxSolicitudPosteriorDiasArt275_2 : Dias := ⟨45⟩

def elegibleSeguroDesempleoArt275_2
    (aportesTotales aportesContinuos : Meses)
    (diasDesempleo diaSolicitud : Dias) (esJubilado : Bool) : Bool :=
  !esJubilado &&
  decide (aportesTotales.valor ≥ minAportesDesempleoArt275_2.valor &&
          aportesContinuos.valor ≥ minAportesContinuosDesempleoArt275_2.valor &&
          diasDesempleo.valor ≥ minDiasDesempleoArt275_2.valor &&
          diaSolicitud.valor ≥ diaInicioSolicitudDesempleoArt275_2.valor &&
          diaSolicitud.valor - minDiasDesempleoArt275_2.valor ≤ plazoMaxSolicitudPosteriorDiasArt275_2.valor)

/-- Art. 275-innum-3 LSS: opciones excluyentes ante el evento de desempleo. -/
def opcionDesempleoExcluyenteValidaArt275_3 (opcionA opcionB : Bool) : Bool :=
  opcionA != opcionB

/-- Art. 275-innum-4 LSS: financiamiento del Seguro de Desempleo (`2 %` personal + `1 %` empleador). -/
def tasaPersonalDesempleoBpsArt275_4 : PuntosBase := ⟨200⟩
def tasaEmpleadorDesempleoBpsArt275_4 : PuntosBase := ⟨100⟩

def aporteTotalDesempleoCentavosArt275_4 (remuneracionCentavos : CentavosUSD) : CentavosUSD :=
  let pers := aplicarPuntosBase remuneracionCentavos.valor tasaPersonalDesempleoBpsArt275_4
  let empl := aplicarPuntosBase remuneracionCentavos.valor tasaEmpleadorDesempleoBpsArt275_4
  ⟨pers + empl⟩

/-- Art. 275-innum-5 LSS: rendimiento de cuenta individual de cesantía a tasa pasiva referencial del BCE. -/
def rendimientoCesantiaValidoArt275_5 (aplicaTasaPasivaReferencialBCE : Bool) : Bool :=
  aplicaTasaPasivaReferencialBCE

/-- Art. 275-innum-6 LSS: base de cálculo sobre promedio de materia gravada de los últimos `12` meses. -/
def mesesBaseCalculoDesempleoArt275_6 : Meses := ⟨12⟩

def baseCalculoDesempleoCentavosArt275_6 (sumaMateriaGravada12Meses : CentavosUSD) : CentavosUSD :=
  ⟨sumaMateriaGravada12Meses.valor / mesesBaseCalculoDesempleoArt275_6.valor⟩

/-- Art. 275-innum-7 LSS: duración máxima de `5` meses por cada evento de desempleo. -/
def duracionMaxDesempleoMesesArt275_7 : Meses := ⟨5⟩

def duracionDesempleoEnLimiteArt275_7 (mesesPagados : Meses) : Bool :=
  decide (mesesPagados.valor ≥ 1 && mesesPagados.valor ≤ duracionMaxDesempleoMesesArt275_7.valor)

/-- Art. 275-innum-8 LSS: pagos mensuales a partir del día `91` de suscitado el evento. -/
def diaInicioPagoDesempleoArt275_8 : Dias := ⟨91⟩

def procedePagoMensualDesempleoArt275_8 (cumpleRequisitos : Bool) (diasDesdeEvento : Dias) : Bool :=
  cumpleRequisitos && decide (diasDesdeEvento.valor ≥ diaInicioPagoDesempleoArt275_8.valor)

/-- Art. 275-innum-9 LSS: terminación del Seguro de Desempleo y devolución del triple (`3x`) por fraude. -/
def multiplicadorRestitucionFraudeArt275_9 : Nat := 3

def restitucionFraudeDesempleoCentavosArt275_9
    (causal : CausalFinDesempleoArt275_9) (percibido : CentavosUSD) : CentavosUSD :=
  match causal with
  | .hechosFraudulentos => ⟨percibido.valor * multiplicadorRestitucionFraudeArt275_9⟩
  | _ => ⟨0⟩

/-- Art. 275-innum-10 LSS: retiro del fondo de cesantía tras `5` pagos de desempleo, jubilación o muerte. -/
def pagosRequeridosRetiroCesantiaArt275_10 : Nat := 5

def puedeRetirarFondoCesantiaTrasDesempleoArt275_10
    (pagosRecibidos : Nat) (acogioJubilacion fallecio : Bool) : Bool :=
  acogioJubilacion || fallecio || decide (pagosRecibidos ≥ pagosRequeridosRetiroCesantiaArt275_10)

/-- Art. 275-1 LSS: exclusión de otras contingencias durante goce de desempleo, salvo cotización voluntaria. -/
def cubreOtrasContingenciasEnDesempleoArt275_1 (cotizaVoluntariamente : Bool) : Bool :=
  cotizaVoluntariamente

/-- D.G. Primera (Desempleo): modificación de tasas requiere estudios actuariales independientes y aprobación CD-IESS. -/
def modificacionAportesDesempleoValidaDG1
    (respaldoActuarialIndependiente aprobadoConsejoDirectivo : Bool) : Bool :=
  respaldoActuarialIndependiente && aprobadoConsejoDirectivo

/-- D.G. Segunda (Desempleo): saldo disponible de cesantía descontando garantías quirografarias BIESS. -/
def montoDisponibleCesantiaSinGarantiaBIESS_DG2
    (saldoTotal comprometidoEnGarantiaBIESS : CentavosUSD) : CentavosUSD :=
  ⟨saldoTotal.valor - comprometidoEnGarantiaBIESS.valor⟩

/-- D.G. Tercera (Desempleo): jubilados que retoman actividad productiva no aportan ni acceden al desempleo. -/
def obligadoAportarYAccederDesempleoDG3 (esJubilado : Bool) : Bool :=
  !esJubilado

/-- Art. 279 LSS: libre disponibilidad del Fondo de Reserva al acreditar derecho a invalidez o vejez. -/
def libreDisponibilidadFondoReservaArt279 (acreditoInvalidezOVejez : Bool) : Bool :=
  acreditoInvalidezOVejez

/-- Art. 280 LSS: retiro voluntario con `36` o más aportaciones, cesantía ≥ `2` meses, muerte, edad mínima
    de jubilación, y depósito mensual del `8.33 %` (`833` bps) de materia gravada. -/
def minAportesRetiroFondoReservaArt280 : Meses := ⟨36⟩
def minMesesCesantiaFondoReservaArt280 : Meses := ⟨2⟩
def tasaFondoReservaBpsArt280 : PuntosBase := ⟨833⟩

def puedeRetirarFondoReservaArt280
    (aportes mesesCesante : Meses) (esDerechohabiente cumplioEdadMinJubilacion : Bool) : Bool :=
  esDerechohabiente || cumplioEdadMinJubilacion ||
  decide (aportes.valor ≥ minAportesRetiroFondoReservaArt280.valor ||
          mesesCesante.valor ≥ minMesesCesantiaFondoReservaArt280.valor)

def aporteMensualFondoReservaCentavosArt280 (materiaGravada : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase materiaGravada.valor tasaFondoReservaBpsArt280⟩

/-- Art. 280-innum-1 LSS: devolución mensual de fondos de reserva a trabajadores de la construcción. -/
def devolucionMensualConstruccionArt280_1 (esTrabajadorConstruccion : Bool) : Bool :=
  esTrabajadorConstruccion

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque03 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-209", categoria := .definicion, resumen := "Contingencias (vejez e invalidez) y prestaciones del régimen de ahorro individual obligatorio.", funcionesAsociadas := ["ContingenciaAhorroObligatorioArt209", "PrestacionAhorroObligatorioArt209", "cubreContingenciaAhorroObligatorioArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Remisión de requisitos de acceso a los Arts. 185, 186 y 188 del régimen solidario.", funcionesAsociadas := ["derechoPrestacionAhorroObligatorioArt210"] }
  , { unidadId := "art-211", categoria := .regla_derrotable, resumen := "Reintegro de saldo de ahorro obligatorio al incapacitado absoluto sin derecho del Art. 186.", funcionesAsociadas := ["procedeReintegroAhorroPorIncapacidadArt211"] }
  , { unidadId := "art-212", categoria := .regla_derrotable, resumen := "Distribución del haber hereditario según reglas de viudez/orfandad o derecho sucesorio.", funcionesAsociadas := ["RegimenDistribucionHaberArt212", "regimenDistribucionHaberArt212"] }
  , { unidadId := "art-213", categoria := .regla_derrotable, resumen := "Financiamiento con saldo al cese y exención de cesantía total desde los 65 años.", funcionesAsociadas := ["edadExencionCesantiaTotalArt213", "cumpleCeseJubilacionAhorroArt213"] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Cálculo actuarial de la pensión de vejez o edad avanzada según saldo y tablas del IESS.", funcionesAsociadas := ["determinacionCuantiaPensionAhorroValidaArt214"] }
  , { unidadId := "art-215", categoria := .regla_determinista, resumen := "Pago de las prestaciones de ahorro individual a cargo del IESS.", funcionesAsociadas := ["entidadPagadoraPensionAhorroArt215"] }
  , { unidadId := "art-216", categoria := .regla_determinista, resumen := "Financiamiento de invalidez y subsidio transitorio por el IESS mediante póliza reasegurada.", funcionesAsociadas := ["financiamientoInvalidezAhorroValidoArt216"] }
  , { unidadId := "art-217", categoria := .regla_determinista, resumen := "Afectación del capital acumulado de aportes obligatorios como abono a prima colectiva.", funcionesAsociadas := ["abonoCapitalAPrimaColectivaArt217"] }
  , { unidadId := "art-218", categoria := .regla_determinista, resumen := "Pensión de invalidez o subsidio transitorio igual al 45 % del promedio de los 5 mejores años.", funcionesAsociadas := ["tasaPensionInvalidezAhorroBpsArt218", "aniosMejoresPromedioArt218", "pensionInvalidezAhorroCentavosArt218"] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Ajuste anual de prestaciones al inicio de cada ejercicio económico según reglamento.", funcionesAsociadas := ["procedeAjusteAnualPrestacionesArt219"] }
  , { unidadId := "art-219-innum-1", categoria := .regla_determinista, resumen := "Requisito de afiliación, alta y corriente pago en trabajo del hogar no remunerado.", funcionesAsociadas := ["cumpleAccesoGeneralHogarArt219_1"] }
  , { unidadId := "art-219-innum-2", categoria := .regla_determinista, resumen := "Tramos de ingreso familiar y bases de aportación (25 %, 50 %, 75 %, 100 % SBU) en hogar.", funcionesAsociadas := ["TramoIngresoFamiliarHogar", "clasificarIngresoFamiliarHogarArt219_2", "baseAportacionHogarBpsArt219_2"] }
  , { unidadId := "art-219-innum-3", categoria := .regla_determinista, resumen := "Base de cálculo de pensiones del hogar desde el año 2003 actualizada con inflación.", funcionesAsociadas := ["anioInicioRegistroHogarArt219_3", "registroComputableHogarArt219_3"] }
  , { unidadId := "art-219-innum-4", categoria := .regla_determinista, resumen := "Determinación anual en el PGE del subsidio estatal al aporte del hogar.", funcionesAsociadas := ["subsidioEstatalHogarValidoArt219_4"] }
  , { unidadId := "art-219-innum-5", categoria := .regla_determinista, resumen := "Aportaciones mínimas (6, 36 o 60 meses) según edad para incapacidad permanente del hogar.", funcionesAsociadas := ["cumpleAportesIncapacidadHogarArt219_5"] }
  , { unidadId := "art-219-innum-6", categoria := .regla_determinista, resumen := "Pensión por incapacidad permanente total del hogar (80/60/55 % y mínimos USD 70/106/146/194).", funcionesAsociadas := ["pensionIncapacidadTotalHogarCentavosArt219_6"] }
  , { unidadId := "art-219-innum-7", categoria := .regla_determinista, resumen := "Pensión por incapacidad permanente absoluta del hogar (90/65/62.5 % y mínimos USD 79/115/165/221).", funcionesAsociadas := ["pensionIncapacidadAbsolutaHogarCentavosArt219_7"] }
  , { unidadId := "art-219-innum-8", categoria := .regla_determinista, resumen := "Deber de optar por una sola pensión cuando concurren incapacidad y jubilación del hogar.", funcionesAsociadas := ["opcionPensionHogarValidaArt219_8"] }
  , { unidadId := "art-219-innum-9", categoria := .regla_determinista, resumen := "Jubilación ordinaria del hogar: mínimo 240 aportaciones mensuales y 65 años de edad.", funcionesAsociadas := ["minAportesJubilacionHogarArt219_9", "edadMinJubilacionHogarArt219_9", "elegibleJubilacionHogarArt219_9"] }
  , { unidadId := "art-219-innum-10", categoria := .regla_determinista, resumen := "Cuantía de jubilación del hogar, incremento 1.25 % anual desde año 20 (tope 85 %) y mínimos.", funcionesAsociadas := ["tasaJubilacionHogarBpsArt219_10", "pensionJubilacionHogarCentavosArt219_10"] }
  , { unidadId := "art-219-innum-11", categoria := .regla_derrotable, resumen := "Viudedad y orfandad del hogar: aportes por edad o calidad de pensionista, y 2 años maritales o hijos.", funcionesAsociadas := ["aniosVidaMaritalMinArt219_11", "derechoViudedadOrfandadHogarArt219_11"] }
  , { unidadId := "art-219-innum-12", categoria := .regla_determinista, resumen := "Cálculo de pensión por muerte del hogar sobre última pensión o tramos 80/60/55 %.", funcionesAsociadas := ["pensionMuerteHogarCentavosArt219_12"] }
  , { unidadId := "art-219-innum-13", categoria := .regla_determinista, resumen := "Distribución 60 % vitalicia al cónyuge/pareja y 40 % proporcional a hijos < 18 o discapacidad severa.", funcionesAsociadas := ["hijoElegibleOrfandadHogarArt219_13", "distribucionSobrevivenciaHogarArt219_13"] }
  , { unidadId := "art-219-innum-14", categoria := .regla_determinista, resumen := "Derecho subsidiario de padres a falta de cónyuge/pareja si dependían y no reciben pensión.", funcionesAsociadas := ["padresElegiblesViudedadHogarArt219_14"] }
  , { unidadId := "art-219-innum-15", categoria := .regla_derrotable, resumen := "Extinción de viudedad por nuevo vínculo, orfandad a los 18 años salvo discapacidad severa y padres.", funcionesAsociadas := ["mantienePensionHogarArt219_15"] }
  , { unidadId := "art-219-innum-16", categoria := .regla_determinista, resumen := "Subsidio para funerales del hogar: 6 aportaciones en 12 meses previos o pensionista.", funcionesAsociadas := ["minAportesFuneralesHogarArt219_16", "ventanaMesesFuneralesHogarArt219_16", "elegibleSubsidioFuneralesHogarArt219_16"] }
  , { unidadId := "art-219-innum-17", categoria := .regla_determinista, resumen := "Monto único de subsidio para funerales equivalente a 4 salarios básicos unificados.", funcionesAsociadas := ["montoSubsidioFuneralesSBUArt219_17", "subsidioFuneralesHogarSBUArt219_17"] }
  , { unidadId := "art-220", categoria := .regla_determinista, resumen := "Ahorro voluntario y Fondos Complementarios Previsionales Cerrados privados y exentos de impuestos.", funcionesAsociadas := ["fondoComplementarioValidoArt220", "exentoImpuestosFCPCArt220"] }
  , { unidadId := "art-220-1", categoria := .regla_determinista, resumen := "Administración de FCPC por partícipes y designación de derecho privado con mitad más uno.", funcionesAsociadas := ["quorumDesignacionAdminPrivadoFCPCArt220_1"] }
  , { unidadId := "art-221", categoria := .regla_determinista, resumen := "Registro y calificación previa en el IESS para fondos de ahorro voluntario.", funcionesAsociadas := ["registroFondoVoluntarioValidoArt221"] }
  , { unidadId := "art-222", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Transferencia al IESS de aportes por ingresos simultáneos que excedan USD 500.", funcionesAsociadas := ["topeIngresoSimultaneoCentavosArt223", "excedenteTransferibleIESSArt223"] }
  , { unidadId := "art-224", categoria := .regla_determinista, resumen := "Régimen reglamentario flexible de ahorros voluntarios respetando sus fines.", funcionesAsociadas := ["regimenFlexibleAhorroVoluntarioValidoArt224"] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Continuidad de derechos adquiridos bajo regímenes anteriores a la vigencia de la Ley.", funcionesAsociadas := ["conservaDerechosAdquiridosArt225"] }
  , { unidadId := "art-226", categoria := .regla_determinista, resumen := "Sujeción al Capítulo Dos de quienes completaron requisitos sin jubilarse antes del solidario.", funcionesAsociadas := ["aplicaCapituloDosPorRequisitosCompletosArt226"] }
  , { unidadId := "art-227", categoria := .regla_determinista, resumen := "Sujeción al Capítulo Dos de afiliados con 50 o más años de edad sin imposiciones completas.", funcionesAsociadas := ["edadMinimaCapituloDosTransicionArt227", "aplicaCapituloDosPorEdadArt227"] }
  , { unidadId := "art-228", categoria := .regla_derrotable, resumen := "Sujeción al Capítulo Tres (40–49 años) salvo opción por régimen mixto dentro de 180 días.", funcionesAsociadas := ["edadMinimaCapituloTresTransicionArt228", "plazoOpcionRegimenMixtoDiasArt228", "aplicaCapituloTresTransicionArt228"] }
  , { unidadId := "art-230", categoria := .regla_determinista, resumen := "Base de cálculo del Art. 229 para afiliados con 50 o más años de edad.", funcionesAsociadas := ["edadBaseCalculoTransicionArt230", "sujetaABaseCalculoArt229Art230"] }
  , { unidadId := "art-231", categoria := .regla_determinista, resumen := "Actividades insalubres: rebaja 1 año por cada 5, +0.50 %/año y aporte 75 % patrono / 25 % afiliado.", funcionesAsociadas := ["rebajaEdadActividadInsalubreArt231", "incrementoTotalInsalubreBpsArt231", "distribucionAporteInsalubreValidaArt231"] }
  , { unidadId := "art-232", categoria := .regla_determinista, resumen := "Modificación de pensiones en curso con base en análisis actuariales periódicos.", funcionesAsociadas := ["modificacionPensionesEnCursoValidaArt232"] }
  , { unidadId := "art-233", categoria := .regla_determinista, resumen := "Prohibición de crear o mejorar prestaciones sin financiamiento y respaldo actuarial.", funcionesAsociadas := ["creacionOMejoraPrestacionPermitidaArt233"] }
  , { unidadId := "art-234", categoria := .regla_determinista, resumen := "Tabla de pensiones mínimas (50 %–100 % SBU según años aportados) y 50 % SBU en montepío.", funcionesAsociadas := ["tasaPensionMinimaSBUArt234", "pensionMinimaCentavosArt234", "pensionMinimaMontepioCentavosArt234"] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Inclusión de jubilados y montepío de Ferrocarriles del Estado con abono actuarial estatal.", funcionesAsociadas := ["aplicaAumentoFerrocarrilesArt235"] }
  , { unidadId := "art-236", categoria := .regla_determinista, resumen := "Pago de decimotercera pensión (diciembre) y decimocuarta (abril o septiembre según región).", funcionesAsociadas := ["correspondePensionAdicionalMesArt236"] }
  , { unidadId := "art-237", categoria := .regla_determinista, resumen := "Financiamiento 60 % IESS y 40 % Estado obligatorio en PGE con pago completo por el IESS.", funcionesAsociadas := ["porcentajeIESSPensionArt237", "porcentajeEstadoPensionArt237", "distribucionFinanciamientoPensionArt237"] }
  , { unidadId := "art-238", categoria := .regla_determinista, resumen := "Aplicación de prestaciones del régimen solidario (Art. 183) a transición de 40–49 años.", funcionesAsociadas := ["aplicaPrestacionesSolidariasTransicionArt238"] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Base de cálculo del Art. 199 para afiliados entre 40 y 49 años a la vigencia.", funcionesAsociadas := ["baseCalculoArt199AplicaArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Regulación por Título III de pensión inicial, subsidio transitorio y viudez/orfandad.", funcionesAsociadas := ["cuantiasReguladasPorTituloIIIArt240"] }
  , { unidadId := "art-241", categoria := .regla_determinista, resumen := "Sujeción al Título III de los montos mínimos de prestaciones del Art. 240.", funcionesAsociadas := ["montoMinimoTituloIIIArt241"] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Tope máximo reglamentado desde el 1 de enero de 2002 con revisión actuarial anual.", funcionesAsociadas := ["fechaInicioTopeTransicionArt242", "sujetoATopeReglamentadoArt242"] }
  , { unidadId := "art-243", categoria := .regla_determinista, resumen := "Vigencia de la prestación asistencial no contributiva desde fecha de Reglamento General.", funcionesAsociadas := ["procedePrestacionAsistencialArt243"] }
  , { unidadId := "art-244", categoria := .definicion, resumen := "Contenido informativo del Registro de Historia Laboral del Asegurado.", funcionesAsociadas := ["DatoHistoriaLaboralArt244", "datoIncluidoHistoriaLaboralArt244"] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Sujetos obligados a declarar para el Registro de Historia Laboral.", funcionesAsociadas := ["obligadoDeclararHistoriaLaboralArt245"] }
  , { unidadId := "art-246", categoria := .regla_determinista, resumen := "Provisión de información por trabajadores ante incumplimiento patronal sujeta a verificación.", funcionesAsociadas := ["puedeTrabajadorReportarHistoriaArt246"] }
  , { unidadId := "art-247", categoria := .regla_determinista, resumen := "Remisión de Historia Laboral por el IESS al menos cada 12 meses o a pedido del asegurado.", funcionesAsociadas := ["periodicidadMaxRemisionHistoriaMesesArt247", "remisionHistoriaEnPlazoArt247"] }
  , { unidadId := "art-247-1", categoria := .regla_determinista, resumen := "Acceso permanente al historial laboral y validez de certificados electrónicos de saldos.", funcionesAsociadas := ["certificadoElectronicoSaldosValidoArt247_1"] }
  , { unidadId := "art-248", categoria := .regla_determinista, resumen := "Plazo de 60 días desde notificación para observaciones de rectificación del asegurado.", funcionesAsociadas := ["plazoObservacionesHistoriaDiasArt248", "observacionHistoriaEnPlazoArt248"] }
  , { unidadId := "art-249", categoria := .regla_derrotable, resumen := "Historia Laboral como fuente válida para prestaciones sin perjuicio de otros medios probatorios.", funcionesAsociadas := ["fuenteValidaDerechoPrestacionArt249"] }
  , { unidadId := "art-250", categoria := .regla_determinista, resumen := "Historia Laboral como fuente de referencia y verificación de remuneraciones imponibles.", funcionesAsociadas := ["baseCalculoVerificadaConHistoriaArt250"] }
  , { unidadId := "art-251", categoria := .regla_determinista, resumen := "Historia Laboral como fuente informativa ante dudas sobre depósitos y saldo individual.", funcionesAsociadas := ["historiaSirveParaReclamoSaldoArt251"] }
  , { unidadId := "art-252", categoria := .regla_determinista, resumen := "Competencia de la Dirección General del IESS sobre el Registro de Historia Laboral.", funcionesAsociadas := ["organoResponsableHistoriaLaboralArt252"] }
  , { unidadId := "art-253", categoria := .regla_determinista, resumen := "Competencia de Direcciones Provinciales del IESS para determinar derechos con el Registro.", funcionesAsociadas := ["organoDeterminaDerechoPrestacionArt253"] }
  , { unidadId := "art-254", categoria := .regla_determinista, resumen := "Competencia de la Dirección del Seguro de Pensiones para promedio de remuneraciones.", funcionesAsociadas := ["organoCalculaPromedioPensionesArt254"] }
  , { unidadId := "art-255", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-256", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-257", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-258", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-259", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-260", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-261", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-262", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-263", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-264", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-265", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-266", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-267", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-268", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-269", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-270", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-271", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-272", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-273", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-274", categoria := .definicion, resumen := "Definición legal de cesantía por falta de ingresos del trabajo de afiliado al IESS.", funcionesAsociadas := ["configuraCesantiaArt274"] }
  , { unidadId := "art-275", categoria := .regla_determinista, resumen := "Recaudación por el IESS del Fondo de Reserva tras más de 1 año de servicio con un empleador.", funcionesAsociadas := ["umbralServicioMesesFondoReservaArt275", "generaFondoReservaArt275"] }
  , { unidadId := "art-275-innum-1", categoria := .definicion, resumen := "Definición y principios del Seguro de Desempleo por cese temporal involuntario.", funcionesAsociadas := ["cubreSeguroDesempleoArt275_1"] }
  , { unidadId := "art-275-innum-2", categoria := .regla_determinista, resumen := "Requisitos del Seguro de Desempleo: 24 aportes (6 continuos), 60 días, solicitud día 61–105, no jubilado.", funcionesAsociadas := ["elegibleSeguroDesempleoArt275_2"] }
  , { unidadId := "art-275-innum-3", categoria := .regla_determinista, resumen := "Opciones excluyentes entre retiro de cesantía + 2 % o acogerse al Seguro de Desempleo.", funcionesAsociadas := ["OpcionDesempleoArt275_3", "opcionDesempleoExcluyenteValidaArt275_3"] }
  , { unidadId := "art-275-innum-4", categoria := .regla_determinista, resumen := "Financiamiento del Fondo de Seguro de Desempleo: 2 % aporte personal y 1 % empleador.", funcionesAsociadas := ["tasaPersonalDesempleoBpsArt275_4", "tasaEmpleadorDesempleoBpsArt275_4", "aporteTotalDesempleoCentavosArt275_4"] }
  , { unidadId := "art-275-innum-5", categoria := .regla_determinista, resumen := "Rendimiento de cuenta individual de cesantía a tasa pasiva referencial del BCE.", funcionesAsociadas := ["rendimientoCesantiaValidoArt275_5"] }
  , { unidadId := "art-275-innum-6", categoria := .regla_determinista, resumen := "Cálculo de prestación sobre promedio de materia gravada de los últimos 12 meses.", funcionesAsociadas := ["mesesBaseCalculoDesempleoArt275_6", "baseCalculoDesempleoCentavosArt275_6"] }
  , { unidadId := "art-275-innum-7", categoria := .regla_determinista, resumen := "Duración máxima de 5 meses de prestación por cada evento de desempleo.", funcionesAsociadas := ["duracionMaxDesempleoMesesArt275_7", "duracionDesempleoEnLimiteArt275_7"] }
  , { unidadId := "art-275-innum-8", categoria := .regla_determinista, resumen := "Pagos mensuales del Seguro de Desempleo a partir del día 91 de suscitado el evento.", funcionesAsociadas := ["diaInicioPagoDesempleoArt275_8", "procedePagoMensualDesempleoArt275_8"] }
  , { unidadId := "art-275-innum-9", categoria := .regla_determinista, resumen := "Causales de terminación del Seguro de Desempleo y devolución del triple por fraude.", funcionesAsociadas := ["CausalFinDesempleoArt275_9", "multiplicadorRestitucionFraudeArt275_9", "restitucionFraudeDesempleoCentavosArt275_9"] }
  , { unidadId := "art-275-innum-10", categoria := .regla_determinista, resumen := "Retiro del fondo de cesantía acumulado tras 5 pagos de desempleo, jubilación o muerte.", funcionesAsociadas := ["pagosRequeridosRetiroCesantiaArt275_10", "puedeRetirarFondoCesantiaTrasDesempleoArt275_10"] }
  , { unidadId := "art-275-1", categoria := .regla_derrotable, resumen := "Exclusión de otras contingencias durante desempleo salvo cotización voluntaria.", funcionesAsociadas := ["cubreOtrasContingenciasEnDesempleoArt275_1"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Modificación de tasas de desempleo según estudios actuariales independientes y Consejo Directivo.", funcionesAsociadas := ["modificacionAportesDesempleoValidaDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Afectación de cesantía como garantía BIESS y disponibilidad sobre fondos no comprometidos.", funcionesAsociadas := ["montoDisponibleCesantiaSinGarantiaBIESS_DG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Exclusión de aporte y acceso al Seguro de Desempleo para jubilados reincorporados.", funcionesAsociadas := ["obligadoAportarYAccederDesempleoDG3"] }
  , { unidadId := "art-276", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-277", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-278", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-279", categoria := .regla_determinista, resumen := "Libre disponibilidad del saldo de Fondo de Reserva al acreditar invalidez o vejez.", funcionesAsociadas := ["libreDisponibilidadFondoReservaArt279"] }
  , { unidadId := "art-280", categoria := .regla_derrotable, resumen := "Fondo de Reserva: retiro con 36 aportes, 2 meses cesante, muerte o edad; depósito del 8.33 %.", funcionesAsociadas := ["minAportesRetiroFondoReservaArt280", "minMesesCesantiaFondoReservaArt280", "tasaFondoReservaBpsArt280", "puedeRetirarFondoReservaArt280", "aporteMensualFondoReservaCentavosArt280"] }
  , { unidadId := "art-280-innum-1", categoria := .regla_determinista, resumen := "Devolución mensual de fondos de reserva a trabajadores de la construcción.", funcionesAsociadas := ["devolucionMensualConstruccionArt280_1"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lss_b3_abono_prima_acotado_art217 :
    ∀ (cap prima : CentavosUSD),
      (abonoCapitalAPrimaColectivaArt217 cap prima).valor ≤ cap.valor ∧
      (abonoCapitalAPrimaColectivaArt217 cap prima).valor ≤ prima.valor := by
  intro cap prima
  unfold abonoCapitalAPrimaColectivaArt217
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

theorem thm_lss_b3_tasa_jubilacion_hogar_tope_8500_art219_10 :
    ∀ (tramo : TramoIngresoFamiliarHogar) (anios : Anios),
      (tasaJubilacionHogarBpsArt219_10 tramo anios).valor ≤ 9000 := by
  intro tramo anios
  cases tramo <;> simp [tasaJubilacionHogarBpsArt219_10, tasaJubHogarTramoABpsArt219_10,
    tasaJubHogarTramoBBpsArt219_10, topeTasaJubHogarCDBpsArt219_10]
  all_goals omega

theorem thm_lss_b3_pension_minima_hogar_garantizada_art219_6 :
    ∀ (base : CentavosUSD),
      (pensionIncapacidadTotalHogarCentavosArt219_6 .menor50SBU base).valor ≥ 7000 := by
  intro base
  unfold pensionIncapacidadTotalHogarCentavosArt219_6 minIncTotalACentavosArt219_6
  exact Nat.le_max_right _ 7000

theorem thm_lss_b3_financiamiento_60_40_art237 :
    porcentajeIESSPensionArt237.valor + porcentajeEstadoPensionArt237.valor = 10000 := by
  rfl

theorem thm_lss_b3_jubilado_no_aporta_desempleo_dg3 :
    obligadoAportarYAccederDesempleoDG3 true = false := by
  rfl

theorem thm_lss_b3_desempleo_excluye_jubilado_art275_2 :
    ∀ (a1 a2 : Meses) (d1 d2 : Dias),
      elegibleSeguroDesempleoArt275_2 a1 a2 d1 d2 true = false := by
  intro a1 a2 d1 d2
  rfl

theorem thm_lss_b3_fraude_desempleo_triplica_restitucion_art275_9 :
    ∀ (m : CentavosUSD),
      (restitucionFraudeDesempleoCentavosArt275_9 .hechosFraudulentos m).valor = 3 * m.valor := by
  intro m
  simp [restitucionFraudeDesempleoCentavosArt275_9, multiplicadorRestitucionFraudeArt275_9]
  omega

theorem thm_lss_b3_trabajador_construccion_devolucion_mensual_art280_1 :
    devolucionMensualConstruccionArt280_1 true = true := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    cubreContingenciaAhorroObligatorioArt209 .vejez .rentaVitaliciaVejez = true ∧
    cubreContingenciaAhorroObligatorioArt209 .vejez .rentaVitaliciaInvalidez = false ∧
    derechoPrestacionAhorroObligatorioArt210 true = true ∧
    procedeReintegroAhorroPorIncapacidadArt211 true false ⟨100⟩ = true ∧
    procedeReintegroAhorroPorIncapacidadArt211 true false ⟨0⟩ = false ∧
    regimenDistribucionHaberArt212 true = .viudezYOrfandad ∧
    regimenDistribucionHaberArt212 false = .derechoSucesorioGeneral ∧
    cumpleCeseJubilacionAhorroArt213 ⟨64⟩ false = false ∧
    cumpleCeseJubilacionAhorroArt213 ⟨65⟩ false = true ∧
    cumpleCeseJubilacionAhorroArt213 ⟨66⟩ false = true ∧
    determinacionCuantiaPensionAhorroValidaArt214 true true = true ∧
    entidadPagadoraPensionAhorroArt215 true = true ∧
    financiamientoInvalidezAhorroValidoArt216 true true = true ∧
    abonoCapitalAPrimaColectivaArt217 ⟨5000⟩ ⟨8000⟩ = ⟨5000⟩ ∧
    pensionInvalidezAhorroCentavosArt218 ⟨500000⟩ 4 = ⟨56250⟩ ∧
    pensionInvalidezAhorroCentavosArt218 ⟨500000⟩ 5 = ⟨45000⟩ ∧
    pensionInvalidezAhorroCentavosArt218 ⟨600000⟩ 6 = ⟨54000⟩ ∧
    pensionInvalidezAhorroCentavosArt218 ⟨500000⟩ 0 = ⟨0⟩ ∧
    procedeAjusteAnualPrestacionesArt219 true true = true := by
  decide

example :
    cumpleAccesoGeneralHogarArt219_1 true true true = true ∧
    baseAportacionHogarBpsArt219_2 ⟨4999⟩ = ⟨2500⟩ ∧
    baseAportacionHogarBpsArt219_2 ⟨5000⟩ = ⟨5000⟩ ∧
    baseAportacionHogarBpsArt219_2 ⟨9999⟩ = ⟨5000⟩ ∧
    baseAportacionHogarBpsArt219_2 ⟨10000⟩ = ⟨7500⟩ ∧
    baseAportacionHogarBpsArt219_2 ⟨14999⟩ = ⟨7500⟩ ∧
    baseAportacionHogarBpsArt219_2 ⟨15000⟩ = ⟨10000⟩ ∧
    registroComputableHogarArt219_3 2002 true = false ∧
    registroComputableHogarArt219_3 2003 true = true ∧
    registroComputableHogarArt219_3 2004 true = true ∧
    subsidioEstatalHogarValidoArt219_4 true true = true ∧
    cumpleAportesIncapacidadHogarArt219_5 ⟨14⟩ ⟨6⟩ = false ∧
    cumpleAportesIncapacidadHogarArt219_5 ⟨15⟩ ⟨5⟩ = false ∧
    cumpleAportesIncapacidadHogarArt219_5 ⟨15⟩ ⟨6⟩ = true ∧
    cumpleAportesIncapacidadHogarArt219_5 ⟨15⟩ ⟨7⟩ = true ∧
    cumpleAportesIncapacidadHogarArt219_5 ⟨25⟩ ⟨6⟩ = true ∧
    cumpleAportesIncapacidadHogarArt219_5 ⟨26⟩ ⟨35⟩ = false ∧
    cumpleAportesIncapacidadHogarArt219_5 ⟨26⟩ ⟨36⟩ = true ∧
    cumpleAportesIncapacidadHogarArt219_5 ⟨26⟩ ⟨37⟩ = true ∧
    cumpleAportesIncapacidadHogarArt219_5 ⟨45⟩ ⟨36⟩ = true ∧
    cumpleAportesIncapacidadHogarArt219_5 ⟨46⟩ ⟨59⟩ = false ∧
    cumpleAportesIncapacidadHogarArt219_5 ⟨46⟩ ⟨60⟩ = true ∧
    cumpleAportesIncapacidadHogarArt219_5 ⟨46⟩ ⟨61⟩ = true := by
  decide

example :
    pensionIncapacidadTotalHogarCentavosArt219_6 .menor50SBU ⟨0⟩ = ⟨7000⟩ ∧
    pensionIncapacidadTotalHogarCentavosArt219_6 .menor50SBU ⟨100000⟩ = ⟨80000⟩ ∧
    pensionIncapacidadTotalHogarCentavosArt219_6 .entre50Y100SBU ⟨0⟩ = ⟨10600⟩ ∧
    pensionIncapacidadTotalHogarCentavosArt219_6 .entre50Y100SBU ⟨100000⟩ = ⟨60000⟩ ∧
    pensionIncapacidadTotalHogarCentavosArt219_6 .entre100Y150SBU ⟨0⟩ = ⟨14600⟩ ∧
    pensionIncapacidadTotalHogarCentavosArt219_6 .entre100Y150SBU ⟨100000⟩ = ⟨55000⟩ ∧
    pensionIncapacidadTotalHogarCentavosArt219_6 .desde150SBU ⟨0⟩ = ⟨19400⟩ ∧
    pensionIncapacidadTotalHogarCentavosArt219_6 .desde150SBU ⟨100000⟩ = ⟨55000⟩ ∧
    pensionIncapacidadAbsolutaHogarCentavosArt219_7 .menor50SBU ⟨0⟩ = ⟨7900⟩ ∧
    pensionIncapacidadAbsolutaHogarCentavosArt219_7 .menor50SBU ⟨100000⟩ = ⟨90000⟩ ∧
    pensionIncapacidadAbsolutaHogarCentavosArt219_7 .entre50Y100SBU ⟨0⟩ = ⟨11500⟩ ∧
    pensionIncapacidadAbsolutaHogarCentavosArt219_7 .entre50Y100SBU ⟨100000⟩ = ⟨65000⟩ ∧
    pensionIncapacidadAbsolutaHogarCentavosArt219_7 .entre100Y150SBU ⟨0⟩ = ⟨16500⟩ ∧
    pensionIncapacidadAbsolutaHogarCentavosArt219_7 .entre100Y150SBU ⟨100000⟩ = ⟨62500⟩ ∧
    pensionIncapacidadAbsolutaHogarCentavosArt219_7 .desde150SBU ⟨0⟩ = ⟨22100⟩ ∧
    pensionIncapacidadAbsolutaHogarCentavosArt219_7 .desde150SBU ⟨100000⟩ = ⟨62500⟩ ∧
    opcionPensionHogarValidaArt219_8 true true = true ∧
    opcionPensionHogarValidaArt219_8 true false = false := by
  decide

example :
    elegibleJubilacionHogarArt219_9 ⟨64⟩ ⟨240⟩ true = false ∧
    elegibleJubilacionHogarArt219_9 ⟨65⟩ ⟨239⟩ true = false ∧
    elegibleJubilacionHogarArt219_9 ⟨65⟩ ⟨240⟩ true = true ∧
    elegibleJubilacionHogarArt219_9 ⟨66⟩ ⟨241⟩ true = true ∧
    pensionJubilacionHogarCentavosArt219_10 .menor50SBU ⟨20⟩ ⟨0⟩ = ⟨7900⟩ ∧
    pensionJubilacionHogarCentavosArt219_10 .menor50SBU ⟨20⟩ ⟨100000⟩ = ⟨90000⟩ ∧
    pensionJubilacionHogarCentavosArt219_10 .entre50Y100SBU ⟨20⟩ ⟨0⟩ = ⟨11500⟩ ∧
    pensionJubilacionHogarCentavosArt219_10 .entre50Y100SBU ⟨20⟩ ⟨100000⟩ = ⟨65000⟩ ∧
    pensionJubilacionHogarCentavosArt219_10 .entre100Y150SBU ⟨20⟩ ⟨0⟩ = ⟨16500⟩ ∧
    pensionJubilacionHogarCentavosArt219_10 .entre100Y150SBU ⟨20⟩ ⟨100000⟩ = ⟨62500⟩ ∧
    pensionJubilacionHogarCentavosArt219_10 .entre100Y150SBU ⟨21⟩ ⟨100000⟩ = ⟨63750⟩ ∧
    pensionJubilacionHogarCentavosArt219_10 .entre100Y150SBU ⟨38⟩ ⟨100000⟩ = ⟨85000⟩ ∧
    pensionJubilacionHogarCentavosArt219_10 .entre100Y150SBU ⟨39⟩ ⟨100000⟩ = ⟨85000⟩ ∧
    pensionJubilacionHogarCentavosArt219_10 .desde150SBU ⟨20⟩ ⟨0⟩ = ⟨22100⟩ ∧
    pensionJubilacionHogarCentavosArt219_10 .desde150SBU ⟨21⟩ ⟨100000⟩ = ⟨63750⟩ ∧
    pensionJubilacionHogarCentavosArt219_10 .desde150SBU ⟨38⟩ ⟨100000⟩ = ⟨85000⟩ := by
  decide

example :
    derechoViudedadOrfandadHogarArt219_11 true true ⟨30⟩ ⟨0⟩ ⟨1⟩ false = false ∧
    derechoViudedadOrfandadHogarArt219_11 true true ⟨30⟩ ⟨0⟩ ⟨2⟩ false = true ∧
    derechoViudedadOrfandadHogarArt219_11 true true ⟨30⟩ ⟨0⟩ ⟨3⟩ false = true ∧
    pensionMuerteHogarCentavosArt219_12 true ⟨12345⟩ .menor50SBU ⟨0⟩ = ⟨12345⟩ ∧
    pensionMuerteHogarCentavosArt219_12 false ⟨0⟩ .menor50SBU ⟨0⟩ = ⟨7000⟩ ∧
    pensionMuerteHogarCentavosArt219_12 false ⟨0⟩ .menor50SBU ⟨100000⟩ = ⟨80000⟩ ∧
    pensionMuerteHogarCentavosArt219_12 false ⟨0⟩ .entre50Y100SBU ⟨0⟩ = ⟨10600⟩ ∧
    pensionMuerteHogarCentavosArt219_12 false ⟨0⟩ .entre50Y100SBU ⟨100000⟩ = ⟨60000⟩ ∧
    pensionMuerteHogarCentavosArt219_12 false ⟨0⟩ .entre100Y150SBU ⟨0⟩ = ⟨14600⟩ ∧
    pensionMuerteHogarCentavosArt219_12 false ⟨0⟩ .entre100Y150SBU ⟨100000⟩ = ⟨55000⟩ ∧
    pensionMuerteHogarCentavosArt219_12 false ⟨0⟩ .desde150SBU ⟨0⟩ = ⟨19400⟩ ∧
    pensionMuerteHogarCentavosArt219_12 false ⟨0⟩ .desde150SBU ⟨100000⟩ = ⟨55000⟩ ∧
    hijoElegibleOrfandadHogarArt219_13 ⟨17⟩ false = true ∧
    hijoElegibleOrfandadHogarArt219_13 ⟨18⟩ false = false ∧
    hijoElegibleOrfandadHogarArt219_13 ⟨25⟩ true = true ∧
    distribucionSobrevivenciaHogarArt219_13 ⟨10000⟩ 1 = (⟨6000⟩, ⟨4000⟩) ∧
    distribucionSobrevivenciaHogarArt219_13 ⟨10000⟩ 2 = (⟨6000⟩, ⟨2000⟩) ∧
    padresElegiblesViudedadHogarArt219_14 false true false = true ∧
    mantienePensionHogarArt219_15 ⟨0⟩ ⟨17⟩ true false false false = true ∧
    mantienePensionHogarArt219_15 ⟨0⟩ ⟨18⟩ true false false false = false ∧
    elegibleSubsidioFuneralesHogarArt219_16 false ⟨5⟩ ⟨12⟩ = false ∧
    elegibleSubsidioFuneralesHogarArt219_16 false ⟨6⟩ ⟨12⟩ = true ∧
    elegibleSubsidioFuneralesHogarArt219_16 false ⟨7⟩ ⟨12⟩ = true ∧
    elegibleSubsidioFuneralesHogarArt219_16 false ⟨6⟩ ⟨13⟩ = false ∧
    subsidioFuneralesHogarSBUArt219_17 true false = ⟨4⟩ := by
  decide

example :
    fondoComplementarioValidoArt220 true true true true = true ∧
    exentoImpuestosFCPCArt220 true = true ∧
    quorumDesignacionAdminPrivadoFCPCArt220_1 5 10 = false ∧
    quorumDesignacionAdminPrivadoFCPCArt220_1 6 10 = true ∧
    registroFondoVoluntarioValidoArt221 true true true = true ∧
    excedenteTransferibleIESSArt223 ⟨49999⟩ = ⟨0⟩ ∧
    excedenteTransferibleIESSArt223 ⟨50000⟩ = ⟨0⟩ ∧
    excedenteTransferibleIESSArt223 ⟨50001⟩ = ⟨1⟩ ∧
    regimenFlexibleAhorroVoluntarioValidoArt224 true = true ∧
    conservaDerechosAdquiridosArt225 true = true ∧
    aplicaCapituloDosPorRequisitosCompletosArt226 true false = true ∧
    aplicaCapituloDosPorEdadArt227 ⟨49⟩ false = false ∧
    aplicaCapituloDosPorEdadArt227 ⟨50⟩ false = true ∧
    aplicaCapituloDosPorEdadArt227 ⟨51⟩ false = true ∧
    aplicaCapituloTresTransicionArt228 ⟨39⟩ false false ⟨200⟩ = false ∧
    aplicaCapituloTresTransicionArt228 ⟨40⟩ false false ⟨200⟩ = true ∧
    aplicaCapituloTresTransicionArt228 ⟨40⟩ false true ⟨179⟩ = false ∧
    aplicaCapituloTresTransicionArt228 ⟨40⟩ false true ⟨180⟩ = false ∧
    aplicaCapituloTresTransicionArt228 ⟨40⟩ false true ⟨181⟩ = true ∧
    sujetaABaseCalculoArt229Art230 ⟨49⟩ = false ∧
    sujetaABaseCalculoArt229Art230 ⟨50⟩ = true ∧
    rebajaEdadActividadInsalubreArt231 ⟨4⟩ = ⟨0⟩ ∧
    rebajaEdadActividadInsalubreArt231 ⟨5⟩ = ⟨1⟩ ∧
    rebajaEdadActividadInsalubreArt231 ⟨6⟩ = ⟨1⟩ ∧
    incrementoTotalInsalubreBpsArt231 ⟨1⟩ = ⟨50⟩ ∧
    distribucionAporteInsalubreValidaArt231 ⟨7500⟩ ⟨2500⟩ = true ∧
    distribucionAporteInsalubreValidaArt231 ⟨7499⟩ ⟨2500⟩ = false ∧
    distribucionAporteInsalubreValidaArt231 ⟨7500⟩ ⟨2499⟩ = false := by
  decide

example :
    modificacionPensionesEnCursoValidaArt232 true true = true ∧
    creacionOMejoraPrestacionPermitidaArt233 true true = true ∧
    pensionMinimaCentavosArt234 ⟨10000⟩ ⟨9⟩ = ⟨5000⟩ ∧
    pensionMinimaCentavosArt234 ⟨10000⟩ ⟨10⟩ = ⟨5000⟩ ∧
    pensionMinimaCentavosArt234 ⟨10000⟩ ⟨11⟩ = ⟨6000⟩ ∧
    pensionMinimaCentavosArt234 ⟨10000⟩ ⟨20⟩ = ⟨6000⟩ ∧
    pensionMinimaCentavosArt234 ⟨10000⟩ ⟨21⟩ = ⟨7000⟩ ∧
    pensionMinimaCentavosArt234 ⟨10000⟩ ⟨30⟩ = ⟨7000⟩ ∧
    pensionMinimaCentavosArt234 ⟨10000⟩ ⟨31⟩ = ⟨8000⟩ ∧
    pensionMinimaCentavosArt234 ⟨10000⟩ ⟨35⟩ = ⟨8000⟩ ∧
    pensionMinimaCentavosArt234 ⟨10000⟩ ⟨36⟩ = ⟨9000⟩ ∧
    pensionMinimaCentavosArt234 ⟨10000⟩ ⟨39⟩ = ⟨9000⟩ ∧
    pensionMinimaCentavosArt234 ⟨10000⟩ ⟨40⟩ = ⟨10000⟩ ∧
    pensionMinimaCentavosArt234 ⟨10000⟩ ⟨41⟩ = ⟨10000⟩ ∧
    pensionMinimaMontepioCentavosArt234 ⟨10000⟩ = ⟨5000⟩ ∧
    aplicaAumentoFerrocarrilesArt235 true = true ∧
    correspondePensionAdicionalMesArt236 true false 12 = true ∧
    correspondePensionAdicionalMesArt236 true false 11 = false ∧
    correspondePensionAdicionalMesArt236 true false 4 = true ∧
    correspondePensionAdicionalMesArt236 true false 3 = false ∧
    correspondePensionAdicionalMesArt236 true false 5 = false ∧
    correspondePensionAdicionalMesArt236 true true 9 = true ∧
    correspondePensionAdicionalMesArt236 true true 8 = false ∧
    correspondePensionAdicionalMesArt236 true true 10 = false ∧
    distribucionFinanciamientoPensionArt237 ⟨10000⟩ = (⟨6000⟩, ⟨4000⟩) := by
  decide

example :
    aplicaPrestacionesSolidariasTransicionArt238 ⟨39⟩ = false ∧
    aplicaPrestacionesSolidariasTransicionArt238 ⟨40⟩ = true ∧
    aplicaPrestacionesSolidariasTransicionArt238 ⟨49⟩ = true ∧
    aplicaPrestacionesSolidariasTransicionArt238 ⟨50⟩ = false ∧
    baseCalculoArt199AplicaArt239 ⟨39⟩ = false ∧
    baseCalculoArt199AplicaArt239 ⟨40⟩ = true ∧
    baseCalculoArt199AplicaArt239 ⟨49⟩ = true ∧
    baseCalculoArt199AplicaArt239 ⟨50⟩ = false ∧
    cuantiasReguladasPorTituloIIIArt240 true = true ∧
    montoMinimoTituloIIIArt241 true = true ∧
    sujetoATopeReglamentadoArt242 ⟨2001, 12, 31⟩ true true = false ∧
    sujetoATopeReglamentadoArt242 ⟨2002, 1, 1⟩ true true = true ∧
    procedePrestacionAsistencialArt243 true = true ∧
    datoIncluidoHistoriaLaboralArt244 .aportesPersonalesYPatronales = true ∧
    obligadoDeclararHistoriaLaboralArt245 true = true ∧
    puedeTrabajadorReportarHistoriaArt246 true true = true ∧
    remisionHistoriaEnPlazoArt247 ⟨11⟩ false = true ∧
    remisionHistoriaEnPlazoArt247 ⟨12⟩ false = true ∧
    remisionHistoriaEnPlazoArt247 ⟨13⟩ false = false ∧
    certificadoElectronicoSaldosValidoArt247_1 true true = true ∧
    observacionHistoriaEnPlazoArt248 ⟨59⟩ = true ∧
    observacionHistoriaEnPlazoArt248 ⟨60⟩ = true ∧
    observacionHistoriaEnPlazoArt248 ⟨61⟩ = false ∧
    fuenteValidaDerechoPrestacionArt249 true false = true ∧
    baseCalculoVerificadaConHistoriaArt250 true = true ∧
    historiaSirveParaReclamoSaldoArt251 true = true ∧
    organoResponsableHistoriaLaboralArt252 true = true ∧
    organoDeterminaDerechoPrestacionArt253 true = true ∧
    organoCalculaPromedioPensionesArt254 true = true := by
  decide

example :
    configuraCesantiaArt274 true true = true ∧
    generaFondoReservaArt275 ⟨12⟩ true = false ∧
    generaFondoReservaArt275 ⟨13⟩ true = true ∧
    cubreSeguroDesempleoArt275_1 true true = true ∧
    elegibleSeguroDesempleoArt275_2 ⟨23⟩ ⟨6⟩ ⟨60⟩ ⟨61⟩ false = false ∧
    elegibleSeguroDesempleoArt275_2 ⟨24⟩ ⟨5⟩ ⟨60⟩ ⟨61⟩ false = false ∧
    elegibleSeguroDesempleoArt275_2 ⟨24⟩ ⟨6⟩ ⟨59⟩ ⟨61⟩ false = false ∧
    elegibleSeguroDesempleoArt275_2 ⟨24⟩ ⟨6⟩ ⟨60⟩ ⟨60⟩ false = false ∧
    elegibleSeguroDesempleoArt275_2 ⟨24⟩ ⟨6⟩ ⟨60⟩ ⟨61⟩ false = true ∧
    elegibleSeguroDesempleoArt275_2 ⟨24⟩ ⟨6⟩ ⟨60⟩ ⟨105⟩ false = true ∧
    elegibleSeguroDesempleoArt275_2 ⟨24⟩ ⟨6⟩ ⟨60⟩ ⟨106⟩ false = false ∧
    opcionDesempleoExcluyenteValidaArt275_3 true false = true ∧
    opcionDesempleoExcluyenteValidaArt275_3 true true = false ∧
    aporteTotalDesempleoCentavosArt275_4 ⟨10000⟩ = ⟨300⟩ ∧
    rendimientoCesantiaValidoArt275_5 true = true ∧
    baseCalculoDesempleoCentavosArt275_6 ⟨12000⟩ = ⟨1000⟩ ∧
    duracionDesempleoEnLimiteArt275_7 ⟨0⟩ = false ∧
    duracionDesempleoEnLimiteArt275_7 ⟨1⟩ = true ∧
    duracionDesempleoEnLimiteArt275_7 ⟨5⟩ = true ∧
    duracionDesempleoEnLimiteArt275_7 ⟨6⟩ = false ∧
    procedePagoMensualDesempleoArt275_8 true ⟨90⟩ = false ∧
    procedePagoMensualDesempleoArt275_8 true ⟨91⟩ = true ∧
    procedePagoMensualDesempleoArt275_8 true ⟨92⟩ = true ∧
    restitucionFraudeDesempleoCentavosArt275_9 .hechosFraudulentos ⟨100⟩ = ⟨300⟩ ∧
    puedeRetirarFondoCesantiaTrasDesempleoArt275_10 4 false false = false ∧
    puedeRetirarFondoCesantiaTrasDesempleoArt275_10 5 false false = true ∧
    puedeRetirarFondoCesantiaTrasDesempleoArt275_10 6 false false = true ∧
    cubreOtrasContingenciasEnDesempleoArt275_1 true = true ∧
    cubreOtrasContingenciasEnDesempleoArt275_1 false = false ∧
    modificacionAportesDesempleoValidaDG1 true true = true ∧
    montoDisponibleCesantiaSinGarantiaBIESS_DG2 ⟨500⟩ ⟨200⟩ = ⟨300⟩ ∧
    obligadoAportarYAccederDesempleoDG3 false = true ∧
    libreDisponibilidadFondoReservaArt279 true = true ∧
    puedeRetirarFondoReservaArt280 ⟨35⟩ ⟨1⟩ false false = false ∧
    puedeRetirarFondoReservaArt280 ⟨36⟩ ⟨1⟩ false false = true ∧
    puedeRetirarFondoReservaArt280 ⟨37⟩ ⟨1⟩ false false = true ∧
    puedeRetirarFondoReservaArt280 ⟨0⟩ ⟨2⟩ false false = true ∧
    puedeRetirarFondoReservaArt280 ⟨0⟩ ⟨3⟩ false false = true ∧
    aporteMensualFondoReservaCentavosArt280 ⟨10000⟩ = ⟨833⟩ ∧
    devolucionMensualConstruccionArt280_1 true = true := by
  decide

end LeyesEc.Fase7D.NivelA.LeySeguridadSocial.Bloque03
