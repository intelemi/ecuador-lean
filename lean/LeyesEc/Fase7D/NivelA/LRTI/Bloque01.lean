import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LRTI.Bloque01

Formalización granular integral de las 85 unidades del Bloque01 de la
**Ley de Régimen Tributario Interno (LRTI)**
(`ley-de-regimen-tributario-interno`, `art-2` a `art-40a`, excluyendo el núcleo
artesanal `art-1`, `art-10`, `art-16`, `art-36`, `art-37`):
- Normas generales de Impuesto a la Renta: renta, sujeto activo/pasivo, paraísos
  fiscales (`60 %`), residencia fiscal (`183` días, `4` períodos, residencia temporal
  `5` años / USD `150.000` / USD `2.510` / `120` días), partes relacionadas (`4to`/`2do`
  grado), sociedad conyugal, sucesión indivisa, ejercicio impositivo (Arts. 2–7).
- Ingresos de fuente ecuatoriana, exenciones y regímenes especiales de exoneración
  (Zonas Francas `5` años `0 %` luego `15 %`, energías renovables `10` años, turismo `7`
  años / USD `100.000` / `10 %` rural) (Arts. 8–9.7).
- Deducciones, rebaja por gastos personales (`18 %`, `7`/`9`/`11`/`14`/`17`/`20`/`100`
  canastas), donaciones Fuerzas del Orden y vivienda (`30 %`), pérdidas (`5` años, `25 %`),
  amortización (`20` años), pagos al exterior y precios de transferencia (Arts. 10–15).
- Base imponible dependencia/presuntiva, contabilidad (`USD 300.000`), determinación
  directa y presuntiva, impuesto único banano (`1,25 %`–`2 %` / `3 %`), agropecuario
  progresivo, construcción (`15 %`), inmobiliaria (`30 %`), transporte (`2 %`), seguros
  (`25 %`/`50 %`/`100 %`), espectáculos (`10 %`), pronósticos deportivos (`15 %`, `30` RBU),
  tarifas especiales y utilidades acumuladas (`0 %`–`2,50 %`) (Arts. 17–40A).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LRTI.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-regimen-tributario-interno"
def codigoPadre : String := "LRTI"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-4-innum-1", "art-4-1", "art-4-1-innum-1", "art-4-2", "art-4-3"
  , "art-4-3-innum-1", "art-5", "art-6", "art-7", "art-8", "art-9", "art-9-innum-1", "art-9-innum-2"
  , "art-9-innum-3", "art-9-1", "art-9-2", "art-9-3", "art-9-4", "art-9-5", "art-9-6", "art-9-7"
  , "art-10-innum-1", "art-10-innum-2", "art-10-innum-3", "art-10-innum-4", "art-11", "art-12"
  , "art-13", "art-14", "art-15", "art-15-innum-1", "art-15-innum-2", "art-15-innum-3"
  , "art-15-innum-4", "art-15-innum-5", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22"
  , "art-22-innum-1", "art-23", "art-24", "art-25", "art-26", "art-26-innum-1", "art-27", "art-27-1"
  , "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-35-1"
  , "art-35-2", "art-35-3", "art-35-4", "art-35-5", "art-35-6", "art-35-7", "art-35-8", "art-35-9"
  , "art-36-innum-1", "art-37-innum-1", "art-37-innum-2", "art-37-1", "art-37-2", "art-37-3"
  , "art-37-3-innum-1", "art-37-3-innum-2", "art-38", "art-39", "art-39-1", "art-39-2", "art-39-2-1"
  , "art-39-3", "art-40", "art-40a"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive OrigenRentaArt2 where
  | fuenteEcuatoriana
  | exteriorDomiciliadoOSociedadNacional
  | exteriorNoDomiciliado
  deriving DecidableEq, Repr, BEq

inductive TipoSujetoPasivoArt4 where
  | personaNatural
  | sucesionIndivisa
  | sociedadNacional
  | sociedadExtranjera
  deriving DecidableEq, Repr, BEq

inductive ConceptoEquivalenteResidenciaArt4_3 where
  | domicilio
  | residencia
  | residenciaFiscal
  deriving DecidableEq, Repr, BEq

inductive TipoIngresoConyugalArt5 where
  | bienComunSociedadConyugal
  | relacionDependenciaOProfesional
  | convenioPersonal
  | actividadEmpresarialAdministrada
  deriving DecidableEq, Repr, BEq

inductive TipoRegimenExencionArt9 where
  | dividendoSociedadResidente
  | vehiculoInmobiliario
  | adultoMayor
  | personaConDiscapacidad
  | enajenacionOcasionalInmueble
  | depositoPlazoORentaFija
  | tituloAPP
  | enajenacionAccionesBolsa
  deriving DecidableEq, Repr, BEq

inductive ModalidadDeterminacionIRArt22 where
  | declaracionSujetoPasivo
  | actuacionSujetoActivo
  | modoMixto
  deriving DecidableEq, Repr, BEq

inductive ElementoJuicioPresuntivoArt24 where
  | capitalInvertido
  | volumenVentasYCoeficiente
  | utilidadesAnterioresOAnalogas
  | gastosGenerales
  | importacionesYCompras
  | alquilerLocales
  | otrosElementosPermitidos
  deriving DecidableEq, Repr, BEq

inductive CategoriaCreacionPronosticosArt35_1 where
  | operadorPronosticosDeportivos
  | otraActividadEconomica
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 2 LRTI: ingresos considerados renta (fuente ecuatoriana o exterior por
    personas naturales domiciliadas o sociedades nacionales conforme Art. 98). -/
def esRentaGravableArt2 (origen : OrigenRentaArt2) : Bool :=
  match origen with
  | .fuenteEcuatoriana => true
  | .exteriorDomiciliadoOSociedadNacional => true
  | .exteriorNoDomiciliado => false

/-- Art. 3 LRTI: el sujeto activo del Impuesto a la Renta es el Estado, administrado por el SRI. -/
def sujetoActivoEsEstadoYSriArt3 (esEstado administradoPorSRI : Bool) : Bool :=
  esEstado && administradoPorSRI

/-- Art. 4 LRTI: calidad de sujeto pasivo y deber de liquidar según contabilidad si es obligado. -/
def baseSegunContabilidadArt4
    (_tipo : TipoSujetoPasivoArt4) (obtieneIngresosGravados obligadoContabilidad : Bool) : Bool :=
  obtieneIngresosGravados && obligadoContabilidad

/-- Art. 4 innumerado 1 LRTI: paraíso fiscal si cumple al menos `2` de `3` condiciones
    (tasa efectiva < `60 %` de Ecuador o desconocida, actividad no sustancial, ausencia de
    intercambio efectivo de información), con independencia de inclusión en listado SRI. -/
def ratioUmbralParaisoBpsArt4Innum1 : PuntosBase := ⟨6000⟩
def condicionesMinParaisoArt4Innum1 : Nat := 2

def esParaisoFiscalArt4Innum1
    (tasaEfectivaBps tasaEcuadorBps : PuntosBase)
    (tasaDesconocida sinActividadSustancial sinIntercambioEfectivo : Bool) : Bool :=
  let cond1 := tasaDesconocida ||
    decide (tasaEfectivaBps.valor * 10000 < tasaEcuadorBps.valor * ratioUmbralParaisoBpsArt4Innum1.valor)
  let c1 := if cond1 then 1 else 0
  let c2 := if sinActividadSustancial then 1 else 0
  let c3 := if sinIntercambioEfectivo then 1 else 0
  decide (c1 + c2 + c3 ≥ condicionesMinParaisoArt4Innum1)

/-- Art. 4.1 LRTI: residencia fiscal de personas naturales: `183` días en el año o en `12` meses,
    arrastre hasta `4` períodos si acredita residencia en paraíso fiscal, o presunción por activos
    mayores a `USD 1.000.000` más vínculo previo. -/
def umbralPermanenciaDiasArt4_1 : Dias := ⟨183⟩
def periodosArrastreParaisoArt4_1 : Anios := ⟨4⟩
def umbralActivosPresuncionUSDArt4_1 : DolaresUSD := ⟨1000000⟩

def esResidenteFiscalPNArt4_1
    (diasEnPeriodo diasEn12Meses : Dias)
    (acreditaOtraResidenciaNoParaiso acreditaParaisoY183Dias : Bool)
    (periodosDesdeCambioAParaiso : Anios)
    (eraResidenteEcuador nucleoPrincipalEcuador : Bool)
    (activosEcuadorUSD : DolaresUSD)
    (vinculoPrevioEcuador desvirtuaPresuncion : Bool) : Bool :=
  let porPeriodo := decide (diasEnPeriodo.valor ≥ umbralPermanenciaDiasArt4_1.valor)
  let por12Meses :=
    decide (diasEn12Meses.valor ≥ umbralPermanenciaDiasArt4_1.valor) && !acreditaOtraResidenciaNoParaiso
  let porArrastreParaiso :=
    eraResidenteEcuador &&
    decide (periodosDesdeCambioAParaiso.valor ≤ periodosArrastreParaisoArt4_1.valor) &&
    !acreditaParaisoY183Dias
  let presuncionActivos :=
    decide (activosEcuadorUSD.valor > umbralActivosPresuncionUSDArt4_1.valor) &&
    vinculoPrevioEcuador && !desvirtuaPresuncion
  porPeriodo || por12Meses || porArrastreParaiso || nucleoPrincipalEcuador || presuncionActivos

def diferenciaImpuestoExteriorArt4_1 (impuestoEcuador impuestoPagadoExterior : CentavosUSD) : CentavosUSD :=
  ⟨impuestoEcuador.valor - impuestoPagadoExterior.valor⟩

/-- Art. 4.1 innumerado 1 LRTI: residencia fiscal temporal de `5` años, con inversión >= USD `150.000`
    o ingresos externos mensuales >= USD `2.510` (+ IESS), cumplida entre el día `1` y el `120`. -/
def duracionResidenciaTempAniosArt4_1Innum1 : Anios := ⟨5⟩
def inversionMinResidenciaTempUSDArt4_1Innum1 : DolaresUSD := ⟨150000⟩
def ingresoMensualMinResidenciaTempUSDArt4_1Innum1 : DolaresUSD := ⟨2510⟩
def plazoMaxCumplimientoDiasArt4_1Innum1 : Dias := ⟨120⟩

def accedeResidenciaFiscalTemporalArt4_1Innum1
    (fueResidentePrevio : Bool)
    (inversionUSD ingresoMensualExtUSD : DolaresUSD)
    (permanece5AniosInversion afiliadoIESS : Bool)
    (diaCumplimiento aniosEnRegimen : Nat) : Bool :=
  let sinResidenciaPrevia := !fueResidentePrevio
  let cumpleInversion :=
    decide (inversionUSD.valor ≥ inversionMinResidenciaTempUSDArt4_1Innum1.valor) && permanece5AniosInversion
  let cumpleIngreso :=
    decide (ingresoMensualExtUSD.valor ≥ ingresoMensualMinResidenciaTempUSDArt4_1Innum1.valor) && afiliadoIESS
  let enPlazo := diaCumplimiento ≥ 1 && decide (diaCumplimiento ≤ plazoMaxCumplimientoDiasArt4_1Innum1.valor)
  let dentroVigencia := decide (aniosEnRegimen ≤ duracionResidenciaTempAniosArt4_1Innum1.valor)
  sinResidenciaPrevia && (cumpleInversion || cumpleIngreso) && enPlazo && dentroVigencia

/-- Art. 4.2 LRTI: residencia fiscal de sociedades constituidas o creadas en Ecuador. -/
def esSociedadResidenteArt4_2 (constituidaOCreadaEnEcuador : Bool) : Bool :=
  constituidaOCreadaEnEcuador

/-- Art. 4.3 LRTI: equivalencia de domicilio, residencia y residencia fiscal. -/
def equivalenteResidenciaFiscalArt4_3 (c : ConceptoEquivalenteResidenciaArt4_3) : Bool :=
  match c with
  | .domicilio => true
  | .residencia => true
  | .residenciaFiscal => true

/-- Art. 4.3 innumerado 1 LRTI: partes relacionadas incluyendo parientes hasta `4to` grado de
    consanguinidad o `2do` de afinidad de directivos/administradores/comisarios y paraísos fiscales. -/
def maxGradoConsangParteRelArt4_3Innum1 : Nat := 4
def maxGradoAfinParteRelArt4_3Innum1 : Nat := 2

def sonPartesRelacionadasArt4_3Innum1
    (participaControlOCapital : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat)
    (esConyuge contraparteParaisoFiscal presuncionPlenaCompetencia : Bool) : Bool :=
  let consang := gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsangParteRelArt4_3Innum1
  let afin := gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinParteRelArt4_3Innum1
  participaControlOCapital || esConyuge || consang || afin ||
    contraparteParaisoFiscal || presuncionPlenaCompetencia

/-- Art. 5 LRTI: imputación de ingresos de la sociedad conyugal o unión de hecho (`50 %` común,
    `100 %` trabajo dependiente/profesional, convenio o actividad empresarial al administrador). -/
def porcentajeImputacionConyugeBpsArt5
    (tipo : TipoIngresoConyugalArt5) (esPerceptorOAdministrador : Bool) : PuntosBase :=
  match tipo with
  | .bienComunSociedadConyugal => ⟨5000⟩
  | .relacionDependenciaOProfesional => if esPerceptorOAdministrador then ⟨10000⟩ else ⟨0⟩
  | .convenioPersonal => if esPerceptorOAdministrador then ⟨10000⟩ else ⟨0⟩
  | .actividadEmpresarialAdministrada => if esPerceptorOAdministrador then ⟨10000⟩ else ⟨0⟩

/-- Art. 6 LRTI: renta neta de la sucesión indivisa excluidos gananciales del cónyuge sobreviviente. -/
def rentaNetaSucesionIndivisaArt6 (ingresosBrutosSucesion ganancialesConyuge : CentavosUSD) : CentavosUSD :=
  ⟨ingresosBrutosSucesion.valor - ganancialesConyuge.valor⟩

/-- Art. 7 LRTI: ejercicio impositivo anual cerrado obligatoriamente al `31` de diciembre (`12`/`31`). -/
def mesCierreEjercicioArt7 : Nat := 12
def diaCierreEjercicioArt7 : Nat := 31

def ejercicioFiscalValidoArt7 (anioInicio mesInicio diaInicio mesCierre diaCierre anioCierre : Nat) : Bool :=
  decide (anioInicio == anioCierre) &&
  decide (mesInicio ≥ 1 && mesInicio ≤ 12 && diaInicio ≥ 1 && diaInicio ≤ 31) &&
  decide (mesCierre == mesCierreEjercicioArt7 && diaCierre == diaCierreEjercicioArt7)

/-- Art. 8 LRTI: ingresos de fuente ecuatoriana, con exclusión de servicios ocasionales menores a
    `6` meses pagados por sociedad extranjera sin cargo a gasto local. -/
def maxMesesServicioOcasionalArt8 : Meses := ⟨6⟩

def esIngresoFuenteEcuatorianaArt8
    (actividadEnEcuador esServicioOcasional : Bool)
    (permanenciaMeses : Meses)
    (pagadoExteriorSinCargoLocal : Bool) : Bool :=
  if !actividadEnEcuador then false
  else if esServicioOcasional &&
      decide (permanenciaMeses.valor < maxMesesServicioOcasionalArt8.valor) &&
      pagadoExteriorSinCargoLocal then false
  else true

/-- Art. 9 LRTI: exenciones clave: `50` beneficiarios y `< 49 %` en vehículo inmobiliario (num. 1);
    `>= 65` años `1` FBD y discapacidad `2` FBD (num. 12); hasta `2` enajenaciones ocasionales/año (num. 14);
    depósitos >= `180` días (num. 15.1); títulos APP >= `360` días (num. 23); acciones en bolsa hasta
    `50` FBD y `< 25 %` del capital, con `5 %` sobre el exceso (num. 24). -/
def minBeneficiariosFideicomisoInmobArt9 : Nat := 50
def maxParticipacionInmobBpsArt9 : PuntosBase := ⟨4900⟩
def edadAdultoMayorExencionArt9 : Anios := ⟨65⟩
def maxEnajenacionesOcasionalesAnioArt9 : Nat := 2
def plazoMinDepositoExentoDiasArt9 : Dias := ⟨180⟩
def plazoMinTituloAPPDiasArt9 : Dias := ⟨360⟩
def topeFraccionesEnajenacionBolsaArt9 : Nat := 50
def umbralCapitalBolsaBpsArt9 : PuntosBase := ⟨2500⟩
def tarifaExcesoBolsaBpsArt9 : PuntosBase := ⟨500⟩

def exencionAplicaArt9
    (reg : TipoRegimenExencionArt9)
    (numBeneficiarios : Nat)
    (maxParticipacionBps : PuntosBase)
    (distribuyeTotalidad : Bool)
    (edadAnios : Anios)
    (tieneDiscapacidad : Bool)
    (enajenacionesAnio : Nat)
    (plazoDias : Dias)
    (participacionCapitalBps : PuntosBase) : Bool :=
  match reg with
  | .dividendoSociedadResidente => true
  | .vehiculoInmobiliario =>
    decide (numBeneficiarios ≥ minBeneficiariosFideicomisoInmobArt9) &&
    decide (maxParticipacionBps.valor < maxParticipacionInmobBpsArt9.valor) &&
    distribuyeTotalidad
  | .adultoMayor => decide (edadAnios.valor ≥ edadAdultoMayorExencionArt9.valor)
  | .personaConDiscapacidad => tieneDiscapacidad
  | .enajenacionOcasionalInmueble =>
    enajenacionesAnio ≥ 1 && enajenacionesAnio ≤ maxEnajenacionesOcasionalesAnioArt9
  | .depositoPlazoORentaFija => decide (plazoDias.valor ≥ plazoMinDepositoExentoDiasArt9.valor)
  | .tituloAPP => decide (plazoDias.valor ≥ plazoMinTituloAPPDiasArt9.valor)
  | .enajenacionAccionesBolsa =>
    decide (participacionCapitalBps.valor < umbralCapitalBolsaBpsArt9.valor)

def montoExentoIRArt9
    (reg : TipoRegimenExencionArt9) (fraccionBasicaCentavos : CentavosUSD) : CentavosUSD :=
  match reg with
  | .adultoMayor => fraccionBasicaCentavos
  | .personaConDiscapacidad => ⟨fraccionBasicaCentavos.valor * 2⟩
  | .enajenacionAccionesBolsa => ⟨fraccionBasicaCentavos.valor * topeFraccionesEnajenacionBolsaArt9⟩
  | _ => ⟨0⟩

def impuestoExcesoBolsaArt9
    (utilidadCentavos fraccionBasicaCentavos : CentavosUSD)
    (porcentajeCapitalBps : PuntosBase) : CentavosUSD :=
  if porcentajeCapitalBps.valor ≤ umbralCapitalBolsaBpsArt9.valor then ⟨0⟩
  else
    let exento := fraccionBasicaCentavos.valor * topeFraccionesEnajenacionBolsaArt9
    let gravable := utilidadCentavos.valor - exento
    ⟨aplicarPuntosBase gravable tarifaExcesoBolsaBpsArt9⟩

/-- Art. 9 innumerado 1 LRTI: Zonas Francas: `0 %` los primeros `5` años desde generación de ingresos,
    luego tarifa fija del `15 %` (`1500` bps). -/
def aniosTarifaCeroZonaFrancaArt9Innum1 : Anios := ⟨5⟩
def tarifaPosteriorZonaFrancaBpsArt9Innum1 : PuntosBase := ⟨1500⟩

def tarifaIRZonaFrancaBpsArt9Innum1 (anioDesdePrimerIngreso : Anios) : PuntosBase :=
  if anioDesdePrimerIngreso.valor ≥ 1 &&
     anioDesdePrimerIngreso.valor ≤ aniosTarifaCeroZonaFrancaArt9Innum1.valor then ⟨0⟩
  else tarifaPosteriorZonaFrancaBpsArt9Innum1

/-- Art. 9 innumerado 2 LRTI: energías renovables / gas natural / hidrógeno verde: exoneración `10`
    años con tope acumulado igual al monto de la inversión. -/
def aniosExoneracionRenovablesArt9Innum2 : Anios := ⟨10⟩

def exoneracionRenovablesVigenteArt9Innum2
    (anioDesdePrimerIngreso : Anios)
    (irExoneradoAcumuladoCentavos montoInversionCentavos : CentavosUSD) : Bool :=
  anioDesdePrimerIngreso.valor ≥ 1 &&
  decide (anioDesdePrimerIngreso.valor ≤ aniosExoneracionRenovablesArt9Innum2.valor) &&
  decide (irExoneradoAcumuladoCentavos.valor ≤ montoInversionCentavos.valor)

/-- Art. 9 innumerado 3 LRTI: proyectos turísticos: exoneración `7` años, inversión >= `USD 100.000`
    y al menos `10 %` destinado a turismo rural, tope acumulado = inversión. -/
def aniosExoneracionTurismoArt9Innum3 : Anios := ⟨7⟩
def inversionMinTurismoUSDArt9Innum3 : DolaresUSD := ⟨100000⟩
def porcentajeMinTurismoRuralBpsArt9Innum3 : PuntosBase := ⟨1000⟩

def exoneracionTurismoVigenteArt9Innum3
    (anioDesdePrimerIngreso : Anios)
    (inversionTotalUSD : DolaresUSD)
    (porcentajeTurismoRuralBps : PuntosBase)
    (irExoneradoAcumuladoCentavos montoInversionCentavos : CentavosUSD) : Bool :=
  anioDesdePrimerIngreso.valor ≥ 1 &&
  decide (anioDesdePrimerIngreso.valor ≤ aniosExoneracionTurismoArt9Innum3.valor) &&
  decide (inversionTotalUSD.valor ≥ inversionMinTurismoUSDArt9Innum3.valor) &&
  decide (porcentajeTurismoRuralBps.valor ≥ porcentajeMinTurismoRuralBpsArt9Innum3.valor) &&
  decide (irExoneradoAcumuladoCentavos.valor ≤ montoInversionCentavos.valor)

/-- Art. 10 innumerado 1 LRTI: prevalencia de normas tributarias sobre contables en impuestos diferidos. -/
def prevaleceNormaTributariaArt10Innum1 (divergenciaTributariaContable : Bool) : Bool :=
  divergenciaTributariaContable

/-- Art. 10 innumerado 2 LRTI: rebaja de IR por gastos personales equivalente al `18 %` del menor
    valor entre gastos declarados y `(canastas * valorCanasta)`, según tabla de cargas (`7`, `9`, `11`,
    `14`, `17`, `20` ó `100` canastas), sin exceder el impuesto causado. -/
def tasaRebajaGastosPersonalesBpsArt10Innum2 : PuntosBase := ⟨1800⟩

def canastasPorCargasArt10Innum2 (cargas : Nat) (discapacidadOCatastrofica : Bool) : Nat :=
  if discapacidadOCatastrofica then 100
  else match cargas with
  | 0 => 7
  | 1 => 9
  | 2 => 11
  | 3 => 14
  | 4 => 17
  | _ => 20

def rebajaGastosPersonalesArt10Innum2
    (gastosDeclaradosCentavos canastaBasicaCentavos impuestoCausadoCentavos : CentavosUSD)
    (cargas : Nat) (discapacidadOCatastrofica : Bool) : CentavosUSD :=
  let numCanastas := canastasPorCargasArt10Innum2 cargas discapacidadOCatastrofica
  let topeGasto := canastaBasicaCentavos.valor * numCanastas
  let baseRebaja := Nat.min gastosDeclaradosCentavos.valor topeGasto
  let rebajaCalculada := aplicarPuntosBase baseRebaja tasaRebajaGastosPersonalesBpsArt10Innum2
  ⟨Nat.min rebajaCalculada impuestoCausadoCentavos.valor⟩

/-- Art. 10 innumerado 3 LRTI: rebaja por donaciones nuevas no perecibles a Policía Nacional/FFAA,
    con límite del `30 %` (`3000` bps) del impuesto causado y sin devolución. -/
def topeRebajaDonacionFuerzasBpsArt10Innum3 : PuntosBase := ⟨3000⟩

def rebajaDonacionFuerzasArt10Innum3
    (valorDonacionCentavos impuestoCausadoCentavos : CentavosUSD)
    (esNuevoYNoPerecible : Bool) : CentavosUSD :=
  if !esNuevoYNoPerecible then ⟨0⟩
  else
    let tope := aplicarPuntosBase impuestoCausadoCentavos.valor topeRebajaDonacionFuerzasBpsArt10Innum3
    ⟨Nat.min valorDonacionCentavos.valor tope⟩

/-- Art. 10 innumerado 4 LRTI: rebaja por donación de vivienda de interés social (segmento 1 ó 2)
    con tope del `30 %` (`3000` bps) del IR causado; transferencia de terreno estatal en `90` días. -/
def topeRebajaViviendaBpsArt10Innum4 : PuntosBase := ⟨3000⟩
def plazoTransferenciaTerrenoEstadoDiasArt10Innum4 : Dias := ⟨90⟩

def rebajaDonacionViviendaArt10Innum4
    (valorTecnicoReferencialCentavos impuestoCausadoCentavos : CentavosUSD)
    (convenioYDctoHabilitanteValidos : Bool)
    (diasTransferenciaTerrenoEstado : Dias) : CentavosUSD :=
  if !convenioYDctoHabilitanteValidos then ⟨0⟩
  else if diasTransferenciaTerrenoEstado.valor > plazoTransferenciaTerrenoEstadoDiasArt10Innum4.valor then ⟨0⟩
  else
    let tope := aplicarPuntosBase impuestoCausadoCentavos.valor topeRebajaViviendaBpsArt10Innum4
    ⟨Nat.min valorTecnicoReferencialCentavos.valor tope⟩

/-- Art. 11 LRTI: compensación de pérdidas dentro de los `5` períodos siguientes con límite anual
    del `25 %` (`2500` bps) de utilidades (o total acumulado en liquidación); prohibida en ventas entre
    partes relacionadas o parientes hasta `4to` consanguinidad / `2do` afinidad y en dependencia. -/
def maxAniosCompensacionPerdidasArt11 : Anios := ⟨5⟩
def topeCompensacionAnualBpsArt11 : PuntosBase := ⟨2500⟩
def maxConsangPerdidaArt11 : Nat := 4
def maxAfinPerdidaArt11 : Nat := 2

def perdidaCompensableAnualArt11
    (saldoPerdidaCentavos utilidadGravableCentavos : CentavosUSD)
    (aniosTranscurridos : Anios)
    (enLiquidacion esRelacionadaORentaDependencia : Bool)
    (gradoConsang gradoAfin : Nat) : CentavosUSD :=
  let parienteInhabil :=
    (gradoConsang ≥ 1 && gradoConsang ≤ maxConsangPerdidaArt11) ||
    (gradoAfin ≥ 1 && gradoAfin ≤ maxAfinPerdidaArt11)
  if esRelacionadaORentaDependencia || parienteInhabil then ⟨0⟩
  else if decide (aniosTranscurridos.valor > maxAniosCompensacionPerdidasArt11.valor) then ⟨0⟩
  else if enLiquidacion then ⟨Nat.min saldoPerdidaCentavos.valor utilidadGravableCentavos.valor⟩
  else
    let tope25 := aplicarPuntosBase utilidadGravableCentavos.valor topeCompensacionAnualBpsArt11
    ⟨Nat.min saldoPerdidaCentavos.valor tope25⟩

/-- Art. 12 LRTI: amortización de intangibles en plazo contractual o `20` años; no deducible el
    deterioro de intangibles de vida útil indefinida. -/
def plazoAmortizacionIntangiblesAniosArt12 : Anios := ⟨20⟩

def amortizacionDeducibleAnualArt12
    (costoIntangibleCentavos : CentavosUSD) (plazoContratoAnios : Anios)
    (vidaUtilIndefinida : Bool) : CentavosUSD :=
  if vidaUtilIndefinida then ⟨0⟩
  else
    let plazo := if plazoContratoAnios.valor > 0 then plazoContratoAnios.valor
                 else plazoAmortizacionIntangiblesAniosArt12.valor
    ⟨costoIntangibleCentavos.valor / plazo⟩

/-- Art. 13 LRTI: pagos al exterior sin retención: comisiones exportación/turismo hasta `2 %`,
    reaseguros (`75 %` / `50 %` / `100 %` paraíso fiscal), agencias de prensa `90 %` y fletamento `90 %`. -/
def topeComisionExportacionBpsArt13 : PuntosBase := ⟨200⟩
def baseReaseguroEstandarBpsArt13 : PuntosBase := ⟨7500⟩
def baseReaseguroExcesoBpsArt13 : PuntosBase := ⟨5000⟩
def basePrensaYFletamentoBpsArt13 : PuntosBase := ⟨9000⟩

def porcentajeBaseReaseguroBpsArt13
    (superaPorcentajeRegulador enParaisoFiscal : Bool) : PuntosBase :=
  if enParaisoFiscal then ⟨10000⟩
  else if superaPorcentajeRegulador then baseReaseguroExcesoBpsArt13
  else baseReaseguroEstandarBpsArt13

def comisionExportacionSinRetencionArt13
    (comisionCentavos valorExportacionesCentavos : CentavosUSD)
    (esRelacionadaOEnParaisoSinIR : Bool) : Bool :=
  !esRelacionadaOEnParaisoSinIR &&
  decide (comisionCentavos.valor ≤ aplicarPuntosBase valorExportacionesCentavos.valor topeComisionExportacionBpsArt13)

def basePrensaOFletamentoExteriorArt13 (montoContratoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase montoContratoCentavos.valor basePrensaYFletamentoBpsArt13⟩

/-- Art. 14 LRTI: verificadoras de importaciones: factura emitida en Ecuador y certificación por
    auditoras externas con representación en el país para gastos en el exterior. -/
def deduccionVerificadoraExteriorValidaArt14
    (facturaEmitidaEnEcuador certificadoPorAuditoraConRep : Bool) : Bool :=
  facturaEmitidaEnEcuador && certificadoPorAuditoraConRep

/-- Art. 15 LRTI: deducción de la cuota matemática de consumo de capital en rentas vitalicias. -/
def rentaVitaliciaGravableArt15 (rentaPercibidaCentavos cuotaCapitalCentavos : CentavosUSD) : CentavosUSD :=
  ⟨rentaPercibidaCentavos.valor - cuotaCapitalCentavos.valor⟩

/-- Art. 15 innumerado 1 LRTI: sujeción al régimen de precios de transferencia en operaciones entre
    partes relacionadas. -/
def aplicaPreciosTransferenciaArt15Innum1 (entrePartesRelacionadas : Bool) : Bool :=
  entrePartesRelacionadas

/-- Art. 15 innumerado 2 LRTI: activación de ajuste por principio de plena competencia. -/
def principioPlenaCompetenciaAplicaArt15Innum2 (difiereDePartesIndependientes : Bool) : Bool :=
  difiereDePartesIndependientes

/-- Art. 15 innumerado 4 LRTI: consulta de valoración APA: vinculante para ejercicio anterior,
    en curso y `3` siguientes; plazo de absolución del Director General del SRI de `2` años. -/
def aniosPosterioresConsultaAPAArt15Innum4 : Anios := ⟨3⟩
def plazoAbsolucionConsultaAPAAniosArt15Innum4 : Anios := ⟨2⟩

def consultaAPAValidaArt15Innum4
    (anioConsulta anioAplicado aniosDemoraAbsolucion : Nat) : Bool :=
  let enVigencia :=
    anioAplicado + 1 ≥ anioConsulta &&
    decide (anioAplicado ≤ anioConsulta + aniosPosterioresConsultaAPAArt15Innum4.valor)
  let enPlazo := decide (aniosDemoraAbsolucion ≤ plazoAbsolucionConsultaAPAAniosArt15Innum4.valor)
  enVigencia && enPlazo

/-- Art. 17 LRTI: base imponible de ingresos del trabajo en relación de dependencia. -/
def baseImponibleDependenciaArt17
    (ingresoGravadoCentavos aportePersonalIESSCentavos irAsumidoEmpleadorCentavos : CentavosUSD)
    (contratadoIngresoNeto : Bool) : CentavosUSD :=
  let baseOrdinaria := ingresoGravadoCentavos.valor - aportePersonalIESSCentavos.valor
  if contratadoIngresoNeto then ⟨baseOrdinaria + irAsumidoEmpleadorCentavos.valor⟩
  else ⟨baseOrdinaria⟩

/-- Art. 18 LRTI: la base imponible determinada presuntivamente no admite deducciones. -/
def baseImponiblePresuntivaSinDeduccionesArt18 (rentaPresuntivaCentavos : CentavosUSD) : CentavosUSD :=
  rentaPresuntivaCentavos

/-- Art. 19 LRTI: obligación de llevar contabilidad para sociedades o personas naturales/sucesiones
    con ingresos brutos del año anterior > `USD 300.000` (o umbrales de capital/gastos). -/
def umbralIngresosContabilidadUSDArt19 : DolaresUSD := ⟨300000⟩

def obligadoLlevarContabilidadArt19
    (esSociedad : Bool) (ingresosBrutosAnioAnteriorUSD : DolaresUSD)
    (superaUmbralCapitalOGastosReglamento : Bool) : Bool :=
  esSociedad ||
  decide (ingresosBrutosAnioAnteriorUSD.valor > umbralIngresosContabilidadUSDArt19.valor) ||
  superaUmbralCapitalOGastosReglamento

/-- Art. 20 LRTI: contabilidad por partida doble, en castellano y en dólares USD. -/
def contabilidadFormalmenteValidaArt20 (partidaDoble idiomaCastellano monedaUSD : Bool) : Bool :=
  partidaDoble && idiomaCastellano && monedaUSD

/-- Art. 21 LRTI: los estados financieros tributarios coinciden con los societarios/financieros. -/
def estadosFinancierosCoherentesArt21 (coincidenConDeclaracionTributaria : Bool) : Bool :=
  coincidenConDeclaracionTributaria

/-- Art. 22 LRTI: modalidades válidas de determinación del Impuesto a la Renta. -/
def modalidadDeterminacionValidaArt22 (m : ModalidadDeterminacionIRArt22) : Bool :=
  match m with
  | .declaracionSujetoPasivo => true
  | .actuacionSujetoActivo => true
  | .modoMixto => true

/-- Art. 22 innumerado 1 LRTI: multa máxima de `USD 15.000` por falta o inconsistencia de anexos de
    precios de transferencia. -/
def multaMaxAnexoPreciosTransfUSDArt22Innum1 : DolaresUSD := ⟨15000⟩

def sancionAnexoPreciosTransfValidaArt22Innum1 (multaAplicadaUSD : DolaresUSD) : Bool :=
  decide (multaAplicadaUSD.valor ≤ multaMaxAnexoPreciosTransfUSDArt22Innum1.valor)

/-- Art. 23 LRTI: determinación presuntiva procedente ante negativa a entregar contabilidad tras `3`
    requerimientos escritos y `30` días laborables, o causales taxativas debidamente motivadas. -/
def requerimientosPreviosPresuntivaArt23 : Nat := 3
def plazoNegativaContableDiasLabArt23 : Dias := ⟨30⟩

def procedeDeterminacionPresuntivaArt23
    (sinDeclaracionNiContabilidad causalDirectaImposible motivada : Bool)
    (requerimientosNotificados : Nat) (diasTranscurridosLab : Dias) : Bool :=
  let porNegativa :=
    requerimientosNotificados ≥ requerimientosPreviosPresuntivaArt23 &&
    decide (diasTranscurridosLab.valor ≥ plazoNegativaContableDiasLabArt23.valor)
  motivada && (sinDeclaracionNiContabilidad || causalDirectaImposible || porNegativa)

/-- Art. 24 LRTI: consolidación de bases cuando coexisten determinación directa y presuntiva. -/
def consolidacionMixtaArt24
    (_elemento : ElementoJuicioPresuntivoArt24)
    (baseDirectaCentavos basePresuntivaCentavos : CentavosUSD) : CentavosUSD :=
  ⟨baseDirectaCentavos.valor + basePresuntivaCentavos.valor⟩

/-- Art. 25 LRTI: determinación presuntiva mediante coeficientes generales por rama de actividad. -/
def aplicarCoeficientePresuntivoArt25
    (indicadorBaseCentavos : CentavosUSD) (coeficienteBps : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase indicadorBaseCentavos.valor coeficienteBps⟩

/-- Art. 26 LRTI: utilidad/pérdida en predios rústicos y activos depreciables (en centavos con signo). -/
def resultadoTransferenciaRusticoCentavosArt26
    (precioVenta costoYMejoras : Nat) : Int :=
  (precioVenta : Int) - (costoYMejoras : Int)

def resultadoTransferenciaDepreciableCentavosArt26
    (precioVenta costoReajustado depreciacionAcumulada : Nat) : Int :=
  (precioVenta : Int) - ((costoReajustado - depreciacionAcumulada : Nat) : Int)

/-- Art. 26 innumerado 1 LRTI: utilidad en enajenación de acciones u otros derechos representativos. -/
def utilidadEnajenacionAccionesArt26Innum1
    (valorRealCentavos costoAplicableCentavos gastosDirectosCentavos : CentavosUSD) : CentavosUSD :=
  ⟨valorRealCentavos.valor - (costoAplicableCentavos.valor + gastosDirectosCentavos.valor)⟩

/-- Art. 27 LRTI: impuesto único al banano: producción/venta local entre `1,25 %` (`125` bps) y `2 %`
    (`200` bps), reducible a `1 %` (`100` bps) para microproductores/AGROCALIDAD; exportación `3 %`
    (`300` bps) sobre `(FOB - precioSustentacion_o_compra)`. -/
def tarifaMinLocalBananoBpsArt27 : PuntosBase := ⟨125⟩
def tarifaMaxLocalBananoBpsArt27 : PuntosBase := ⟨200⟩
def tarifaReducidaBananoBpsArt27 : PuntosBase := ⟨100⟩
def tarifaExportBananoBpsArt27 : PuntosBase := ⟨300⟩

def impuestoUnicoBananoLocalCentavosArt27
    (facturacionCentavos minSustentacionCentavos : CentavosUSD)
    (tarifaBps : PuntosBase) (microOEpsOCertificadoAgro : Bool) : CentavosUSD :=
  let base := Nat.max facturacionCentavos.valor minSustentacionCentavos.valor
  let tasaEfectiva :=
    if microOEpsOCertificadoAgro then
      Nat.max tarifaReducidaBananoBpsArt27.valor (Nat.min tarifaBps.valor tarifaMaxLocalBananoBpsArt27.valor)
    else
      Nat.max tarifaMinLocalBananoBpsArt27.valor (Nat.min tarifaBps.valor tarifaMaxLocalBananoBpsArt27.valor)
  ⟨aplicarPuntosBase base ⟨tasaEfectiva⟩⟩

def impuestoUnicoBananoExportCentavosArt27
    (valorFOBCentavos precioSustentacionOCompraCentavos : CentavosUSD) : CentavosUSD :=
  let base := valorFOBCentavos.valor - precioSustentacionOCompraCentavos.valor
  ⟨aplicarPuntosBase base tarifaExportBananoBpsArt27⟩

/-- Art. 27.1 LRTI: impuesto a la renta único agropecuario en centavos según tramos legales de
    producción/comercialización local (`0 %`–`1,80 %`) y exportación (`1,30 %`–`2,00 %`). -/
def tramoAgroLocal1CentavosArt27_1 : Nat := 2000000
def tramoAgroLocal2CentavosArt27_1 : Nat := 30000000
def tramoAgroLocal3CentavosArt27_1 : Nat := 100000000
def tramoAgroLocal4CentavosArt27_1 : Nat := 500000000

def impuestoAgropecuarioLocalCentavosArt27_1 (ventasCentavos : CentavosUSD) : CentavosUSD :=
  let v := ventasCentavos.valor
  if v ≤ tramoAgroLocal1CentavosArt27_1 then ⟨0⟩
  else if v ≤ tramoAgroLocal2CentavosArt27_1 then ⟨aplicarPuntosBase (v - tramoAgroLocal1CentavosArt27_1) ⟨100⟩⟩
  else if v ≤ tramoAgroLocal3CentavosArt27_1 then ⟨280000 + aplicarPuntosBase (v - tramoAgroLocal2CentavosArt27_1) ⟨140⟩⟩
  else if v ≤ tramoAgroLocal4CentavosArt27_1 then ⟨1260000 + aplicarPuntosBase (v - tramoAgroLocal3CentavosArt27_1) ⟨160⟩⟩
  else ⟨7660000 + aplicarPuntosBase (v - tramoAgroLocal4CentavosArt27_1) ⟨180⟩⟩

def tramoAgroExport1CentavosArt27_1 : Nat := 30000000
def tramoAgroExport2CentavosArt27_1 : Nat := 100000000
def tramoAgroExport3CentavosArt27_1 : Nat := 500000000

def impuestoAgropecuarioExportCentavosArt27_1 (ventasCentavos : CentavosUSD) : CentavosUSD :=
  let v := ventasCentavos.valor
  if v ≤ tramoAgroExport1CentavosArt27_1 then ⟨aplicarPuntosBase v ⟨130⟩⟩
  else if v ≤ tramoAgroExport2CentavosArt27_1 then ⟨390000 + aplicarPuntosBase (v - tramoAgroExport1CentavosArt27_1) ⟨160⟩⟩
  else if v ≤ tramoAgroExport3CentavosArt27_1 then ⟨1510000 + aplicarPuntosBase (v - tramoAgroExport2CentavosArt27_1) ⟨180⟩⟩
  else ⟨8710000 + aplicarPuntosBase (v - tramoAgroExport3CentavosArt27_1) ⟨200⟩⟩

/-- Art. 28 LRTI: contratos de construcción: base presuntiva del `15 %` (`1500` bps) del total del
    contrato cuando no existe contabilidad adecuada. -/
def basePresuntivaConstruccionBpsArt28 : PuntosBase := ⟨1500⟩

def baseImponibleConstruccionArt28
    (totalContratoCentavos resultadoContableCentavos : CentavosUSD)
    (contabilidadAjustada esHonorarioDireccionTecnica : Bool) : CentavosUSD :=
  if esHonorarioDireccionTecnica || contabilidadAjustada then resultadoContableCentavos
  else ⟨aplicarPuntosBase totalContratoCentavos.valor basePresuntivaConstruccionBpsArt28⟩

/-- Art. 29 LRTI: urbanización/lotización/inmuebles: base presuntiva del `30 %` (`3000` bps) de ventas;
    crédito tributario por plusvalía municipal hasta el IR causado en enajenación ocasional. -/
def basePresuntivaInmobiliariaBpsArt29 : PuntosBase := ⟨3000⟩

def baseImponibleInmobiliariaArt29
    (ventasCentavos resultadoContableCentavos : CentavosUSD)
    (contabilidadAjustada : Bool) : CentavosUSD :=
  if contabilidadAjustada then resultadoContableCentavos
  else ⟨aplicarPuntosBase ventasCentavos.valor basePresuntivaInmobiliariaBpsArt29⟩

def creditoPlusvaliaMunicipalArt29
    (impuestoMunicipalPagadoCentavos irCausadoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min impuestoMunicipalPagadoCentavos.valor irCausadoCentavos.valor⟩

/-- Art. 30 LRTI: determinación de base imponible por arrendamiento de inmuebles. -/
def baseArrendamientoInmueblesArt30
    (resultadoContableCentavos valorContratoOPactadoCentavos gastosReglamentoCentavos : CentavosUSD)
    (obligadoContabilidad : Bool) : CentavosUSD :=
  if obligadoContabilidad then resultadoContableCentavos
  else ⟨valorContratoOPactadoCentavos.valor - gastosReglamentoCentavos.valor⟩

/-- Art. 31 LRTI: sociedades extranjeras de transporte internacional: base imponible `2 %` (`200` bps)
    de ingresos brutos por pasajes y fletes, salvo exención por convenio internacional/reciprocidad. -/
def porcentajeBaseTransporteIntBpsArt31 : PuntosBase := ⟨200⟩

def baseImponibleTransporteIntArt31
    (ingresosBrutosTransporteCentavos : CentavosUSD) (exentoPorConvenio : Bool) : CentavosUSD :=
  if exentoPorConvenio then ⟨0⟩
  else ⟨aplicarPuntosBase ingresosBrutosTransporteCentavos.valor porcentajeBaseTransporteIntBpsArt31⟩

/-- Art. 32 LRTI: seguros contratados con sociedades extranjeras no autorizadas (`25 %` de la prima o
    `100 %` si paraíso fiscal) y cesión/reaseguros (`25 %`, `50 %` ó `100 %`). -/
def baseSeguroExteriorNormalBpsArt32 : PuntosBase := ⟨2500⟩

def baseRetencionSegurosExteriorArt32
    (primaCentavos : CentavosUSD)
    (esReaseguro superaPorcentajeRegulador enParaisoFiscal : Bool) : CentavosUSD :=
  if enParaisoFiscal then primaCentavos
  else if !esReaseguro then ⟨aplicarPuntosBase primaCentavos.valor baseSeguroExteriorNormalBpsArt32⟩
  else if superaPorcentajeRegulador then ⟨aplicarPuntosBase primaCentavos.valor ⟨5000⟩⟩
  else ⟨aplicarPuntosBase primaCentavos.valor baseSeguroExteriorNormalBpsArt32⟩

/-- Art. 33 LRTI: garantía irrevocable del `10 %` (`1000` bps) del boletaje autorizado en espectáculos
    públicos ocasionales con no residentes, salvo declaración y pago previo. -/
def garantiaEspectaculoOcasionalBpsArt33 : PuntosBase := ⟨1000⟩

def garantiaRequeridaEspectaculoArt33
    (boletajeAutorizadoCentavos : CentavosUSD) (declaroYPagoPreviamente : Bool) : CentavosUSD :=
  if declaroYPagoPreviamente then ⟨0⟩
  else ⟨aplicarPuntosBase boletajeAutorizadoCentavos.valor garantiaEspectaculoOcasionalBpsArt33⟩

/-- Art. 34 LRTI: el impuesto presuntivo no será inferior al retenido en la fuente. -/
def impuestoMinimoPresuntivoArt34
    (impuestoPresuntivoCentavos retenidoFuenteCentavos : CentavosUSD) : CentavosUSD :=
  ⟨Nat.max impuestoPresuntivoCentavos.valor retenidoFuenteCentavos.valor⟩

/-- Art. 35 LRTI: deber anual de representantes de empresas extranjeras e importadores vía agentes. -/
def cumpleDeberRepresentacionExtranjeraArt35
    (presentoContratoLegalizado envioInfoImportaciones : Bool) : Bool :=
  presentoContratoLegalizado && envioInfoImportaciones

/-- Art. 35.1 LRTI: creación del Impuesto a la Renta Único a los Operadores de Pronósticos Deportivos. -/
def creacionImpuestoPronosticosArt35_1 (cat : CategoriaCreacionPronosticosArt35_1) : Bool :=
  match cat with
  | .operadorPronosticosDeportivos => true
  | .otraActividadEconomica => false

/-- Art. 35.2 LRTI: sujeción de ingresos de operadores de pronósticos deportivos por internet u otro medio. -/
def sujetoAImpuestoPronosticosArt35_2 (porInternetUOtroMedio : Bool) : Bool :=
  porInternetUOtroMedio

/-- Art. 35.3 LRTI: hecho generador por ingresos de fuente ecuatoriana en pronósticos deportivos. -/
def hechoGeneradorPronosticosArt35_3 (ingresoFuenteEcuatoriana enVivoOInternet : Bool) : Bool :=
  ingresoFuenteEcuatoriana && enVivoOInternet

/-- Art. 35.4 LRTI: sujeto pasivo operador y administración por el SRI. -/
def sujetoPasivoYActivoPronosticosArt35_4 (esOperador administradoPorSRI : Bool) : Bool :=
  esOperador && administradoPorSRI

/-- Art. 35.5 LRTI: base imponible de pronósticos deportivos = ingresos totales menos premios pagados
    siempre que se haya practicado la retención al momento del pago del premio. -/
def baseImponiblePronosticosArt35_5
    (ingresosConComisionesCentavos premiosPagadosCentavos : CentavosUSD)
    (practicoRetencionAlPagarPremio : Bool) : CentavosUSD :=
  if practicoRetencionAlPagarPremio then ⟨ingresosConComisionesCentavos.valor - premiosPagadosCentavos.valor⟩
  else ingresosConComisionesCentavos

/-- Art. 35.7 LRTI: tarifa del `15 %` (`1500` bps) del Impuesto a la Renta Único a Operadores de
    Pronósticos Deportivos. -/
def tarifaPronosticosDeportivosBpsArt35_7 : PuntosBase := ⟨1500⟩

def impuestoPronosticosDeportivosArt35_7 (baseImponibleCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase baseImponibleCentavos.valor tarifaPronosticosDeportivosBpsArt35_7⟩

/-- Art. 35.8 LRTI: obligación de presentar declaración periódica reglamentaria. -/
def declaracionPronosticosValidaArt35_8 (presentadaEnPeriodicidad : Bool) : Bool :=
  presentadaEnPeriodicidad

/-- Art. 35.9 LRTI: deberes de operadores no residentes (RUC, información, apoderado residente,
    declarar/pagar) y multa al apoderado de hasta `30` RBU. -/
def multaMaxApoderadoPronosticosSBUArt35_9 : SBU := ⟨30⟩

def cumpleDeberesOperadorNoResidenteArt35_9
    (tieneRUC entregoInfo designoApoderadoResidente declaroYPago : Bool) : Bool :=
  tieneRUC && entregoInfo && designoApoderadoResidente && declaroYPago

def sancionApoderadoEnRangoArt35_9 (multaAplicadaSBU : SBU) : Bool :=
  decide (multaAplicadaSBU.cantidad ≤ multaMaxApoderadoPronosticosSBUArt35_9.cantidad)

/-- Art. 36 innumerado 1 LRTI: base imponible de herencias, legados y donaciones menos deducciones
    por gastos no cubiertos por seguros, deudas hereditarias y derechos de albacea. -/
def baseImponibleHerenciasYDonacionesArt36Innum1
    (valorBienesYDerechosCentavos gastosNoCubiertosSegurosCentavos
     deudasHereditariasCentavos derechosAlbaceaCentavos : CentavosUSD) : CentavosUSD :=
  let deducciones :=
    gastosNoCubiertosSegurosCentavos.valor + deudasHereditariasCentavos.valor + derechosAlbaceaCentavos.valor
  ⟨valorBienesYDerechosCentavos.valor - deducciones⟩

/-- Art. 37 innumerado 1 LRTI: sistema de estabilidad tributaria por `5` años con incremento de `+2`
    puntos porcentuales (`+200` bps) y cumplimiento de tasa impositiva efectiva sectorial. -/
def duracionEstabilidadAniosArt37Innum1 : Anios := ⟨5⟩
def recargoEstabilidadBpsArt37Innum1 : PuntosBase := ⟨200⟩

def tarifaConEstabilidadBpsArt37Innum1
    (tarifaBaseBps tasaEfectivaContribBps tasaEfectivaSectorBps : PuntosBase)
    (anioVigencia : Anios) : PuntosBase :=
  if anioVigencia.valor ≥ 1 &&
     decide (anioVigencia.valor ≤ duracionEstabilidadAniosArt37Innum1.valor) &&
     decide (tasaEfectivaContribBps.valor ≥ tasaEfectivaSectorBps.valor) then
    ⟨tarifaBaseBps.valor + recargoEstabilidadBpsArt37Innum1.valor⟩
  else tarifaBaseBps

/-- Art. 37 innumerado 2 LRTI: IR único del `10 %` (`1000` bps) a la utilidad en enajenación de
    acciones, salvo reestructuración/fusión/escisión con iguales beneficiarios efectivos. -/
def tarifaEnajenacionAccionesBpsArt37Innum2 : PuntosBase := ⟨1000⟩

def impuestoEnajenacionAccionesArt37Innum2
    (utilidadCentavos : CentavosUSD) (reestructuracionMismosBeneficiarios : Bool) : CentavosUSD :=
  if reestructuracionMismosBeneficiarios then ⟨0⟩
  else ⟨aplicarPuntosBase utilidadCentavos.valor tarifaEnajenacionAccionesBpsArt37Innum2⟩

/-- Art. 37.1 LRTI: reducción porcentual del `10 %` (`1000` bps) en proyectos prioritarios o del
    `8 %` (`800` bps) en el resto por reinversión acreditada en deporte, cultura, discapacidad o CTI. -/
def reduccionPrioritarioBpsArt37_1 : PuntosBase := ⟨1000⟩
def reduccionRestoProyectosBpsArt37_1 : PuntosBase := ⟨800⟩

def tarifaConReduccionProyectosBpsArt37_1
    (tarifaBaseBps : PuntosBase) (acreditado esPrioritario : Bool) : PuntosBase :=
  if !acreditado then tarifaBaseBps
  else
    let pctReduccion := if esPrioritario then reduccionPrioritarioBpsArt37_1 else reduccionRestoProyectosBpsArt37_1
    ⟨tarifaBaseBps.valor - aplicarPuntosBase tarifaBaseBps.valor pctReduccion⟩

/-- Art. 37.2 LRTI: reducción de `3` puntos porcentuales (`300` bps) hasta por `15` años para nuevas
    inversiones, acotada al monto de la inversión. -/
def reduccionNuevaInversionBpsArt37_2 : PuntosBase := ⟨300⟩
def plazoMaxReduccionInversionAniosArt37_2 : Anios := ⟨15⟩

def tarifaTrasReduccion3ppBpsArt37_2
    (tarifaBaseBps : PuntosBase) (aniosDesdePrimeraUtilidad : Anios)
    (reduccionAcumuladaCentavos montoInversionCentavos : CentavosUSD)
    (cumpleSustanciaYCentroCostos : Bool) : PuntosBase :=
  if cumpleSustanciaYCentroCostos &&
     aniosDesdePrimeraUtilidad.valor ≥ 1 &&
     decide (aniosDesdePrimeraUtilidad.valor ≤ plazoMaxReduccionInversionAniosArt37_2.valor) &&
     decide (reduccionAcumuladaCentavos.valor ≤ montoInversionCentavos.valor) then
    ⟨tarifaBaseBps.valor - reduccionNuevaInversionBpsArt37_2.valor⟩
  else tarifaBaseBps

/-- Art. 37.3 LRTI: reducción especial de hasta `5` puntos porcentuales (`500` bps) por suscripción de
    Contrato de Inversión COPCI. -/
def reduccionMaxContratoInvBpsArt37_3 : PuntosBase := ⟨500⟩

def tarifaTrasContratoInversionBpsArt37_3
    (tarifaBaseBps rebajaPactadaBps : PuntosBase)
    (tieneContratoCOPCI cumpleSustancia : Bool)
    (reduccionAcumuladaCentavos montoInversionCentavos : CentavosUSD) : PuntosBase :=
  if tieneContratoCOPCI && cumpleSustancia &&
     decide (reduccionAcumuladaCentavos.valor ≤ montoInversionCentavos.valor) then
    let rebaja := Nat.min rebajaPactadaBps.valor reduccionMaxContratoInvBpsArt37_3.valor
    ⟨tarifaBaseBps.valor - rebaja⟩
  else tarifaBaseBps

/-- Art. 37.3 innumerado 2 LRTI: rebaja de `3` puntos porcentuales (`300` bps) para micro y pequeñas
    empresas o exportadores habituales que mantengan o incrementen el empleo. -/
def rebajaMipymeYExportadorBpsArt37_3Innum2 : PuntosBase := ⟨300⟩

def tarifaMipymeOExportadorBpsArt37_3Innum2
    (tarifaBaseBps : PuntosBase) (esMipyme esExportadorHabitual mantieneOIncrementaEmpleo : Bool) : PuntosBase :=
  if esMipyme || (esExportadorHabitual && mantieneOIncrementaEmpleo) then
    ⟨tarifaBaseBps.valor - rebajaMipymeYExportadorBpsArt37_3Innum2.valor⟩
  else tarifaBaseBps

/-- Art. 39 LRTI: pagos a no residentes (tarifa sociedades o máxima PN si paraíso fiscal) y
    configuración de enajenación indirecta (>= `20 %` valor real Y > `300` FBD, o > `1.000` FBD si
    <= `10 %` del capital). -/
def umbralValorRealIndirectaBpsArt39 : PuntosBase := ⟨2000⟩
def umbralCapitalMenorBpsArt39 : PuntosBase := ⟨1000⟩
def umbralFBDGeneralArt39 : Nat := 300
def umbralFBDAmpliadoArt39 : Nat := 1000

def configuraEnajenacionIndirectaArt39
    (proporcionValorEcuadorBps participacionAccionariaEnajenadaBps : PuntosBase)
    (montoAcumuladoCentavos fraccionBasicaCentavos : CentavosUSD)
    (beneficiarioEfectivoResidenteEc sociedadEnParaisoFiscal : Bool) : Bool :=
  if beneficiarioEfectivoResidenteEc || sociedadEnParaisoFiscal then false
  else
    let condValor := decide (proporcionValorEcuadorBps.valor ≥ umbralValorRealIndirectaBpsArt39.valor)
    let topeFBD :=
      if decide (participacionAccionariaEnajenadaBps.valor ≤ umbralCapitalMenorBpsArt39.valor)
      then umbralFBDAmpliadoArt39
      else umbralFBDGeneralArt39
    let condMonto := decide (montoAcumuladoCentavos.valor > fraccionBasicaCentavos.valor * topeFBD)
    condValor && condMonto

def tarifaRetencionNoResidenteBpsArt39
    (tarifaSociedadesBps tarifaMaxPNBps : PuntosBase) (perceptorEnParaisoORegPreferente : Bool) : PuntosBase :=
  if perceptorEnParaisoORegPreferente then tarifaMaxPNBps else tarifaSociedadesBps

/-- Art. 39.2 LRTI: dividendos: tarifa única `12 %` (`1200` bps), exento entre sociedades residentes,
    `10 %` (`1000` bps) a no residentes (`12 %` si beneficiario efectivo residente EC, `14 %` si paraíso
    fiscal con beneficiario EC o incumplimiento composición societaria); franja exenta `3` SBU para PN EC. -/
def tarifaDividendoGeneralBpsArt39_2 : PuntosBase := ⟨1200⟩
def tarifaDividendoNoResidenteBpsArt39_2 : PuntosBase := ⟨1000⟩
def tarifaDividendoAgravadaBpsArt39_2 : PuntosBase := ⟨1400⟩
def franjaExentaDividendosSBUArt39_2 : SBU := ⟨3⟩

def tarifaDividendoBpsArt39_2
    (perceptorEsSociedadResidenteOCuentaEP perceptorNoResidente : Bool)
    (beneficiarioEfectivoResidenteEc existeParaisoEnCadena incumpleInfoSocietaria : Bool) : PuntosBase :=
  if perceptorEsSociedadResidenteOCuentaEP then ⟨0⟩
  else if incumpleInfoSocietaria then tarifaDividendoAgravadaBpsArt39_2
  else if perceptorNoResidente then
    if beneficiarioEfectivoResidenteEc then
      if existeParaisoEnCadena then tarifaDividendoAgravadaBpsArt39_2
      else tarifaDividendoGeneralBpsArt39_2
    else tarifaDividendoNoResidenteBpsArt39_2
  else tarifaDividendoGeneralBpsArt39_2

def impuestoDividendoPNResidenteArt39_2
    (dividendoCentavos valorSBUCentavos : CentavosUSD) (incumpleInfoSocietaria : Bool) : CentavosUSD :=
  let tasa := if incumpleInfoSocietaria then tarifaDividendoAgravadaBpsArt39_2 else tarifaDividendoGeneralBpsArt39_2
  let exento := valorSBUCentavos.valor * franjaExentaDividendosSBUArt39_2.cantidad
  ⟨aplicarPuntosBase (dividendoCentavos.valor - exento) tasa⟩

/-- Art. 39.2.1 LRTI: impuesto sobre utilidades acumuladas no distribuidas al 31 de julio
    (tarifa única sobre 100 %: `0 %`, `0,75 %`, `1,25 %`, `1,75 %`, `2,25 %`, `2,50 %`). -/
def tarifaUtilidadesAcumuladasBpsArt39_2_1 (saldoCentavos : CentavosUSD) : PuntosBase :=
  let s := saldoCentavos.valor
  if s ≤ 10000000 then ⟨0⟩
  else if s ≤ 100000000 then ⟨75⟩
  else if s ≤ 1000000000 then ⟨125⟩
  else if s ≤ 10000000000 then ⟨175⟩
  else if s ≤ 50000000000 then ⟨225⟩
  else ⟨250⟩

def impuestoUtilidadesAcumuladasCentavosArt39_2_1
    (saldoCentavos : CentavosUSD) (esFondoInversionOEstado : Bool) : CentavosUSD :=
  if esFondoInversionOEstado then ⟨0⟩
  else ⟨aplicarPuntosBase saldoCentavos.valor (tarifaUtilidadesAcumuladasBpsArt39_2_1 saldoCentavos)⟩

/-- Art. 39.3 LRTI: retención del `15 %` (`1500` bps) en pagos al exterior por prestadores turísticos
    registrados para espectáculos artísticos/culturales, o tarifa sociedades si paraíso fiscal. -/
def tarifaEspectaculoTuristicoBpsArt39_3 : PuntosBase := ⟨1500⟩

def retencionEspectaculoTuristicoBpsArt39_3
    (tarifaSociedadesBps : PuntosBase) (registradoTurismo perceptorEnParaiso : Bool) : PuntosBase :=
  if !registradoTurismo || perceptorEnParaiso then tarifaSociedadesBps
  else tarifaEspectaculoTuristicoBpsArt39_3

/-- Art. 40 LRTI: declaración anual del IR y declaración anticipada obligatoria en cese o ausencia. -/
def requiereDeclaracionAnticipadaArt40
    (terminacionAnticipadaActividades ausenciaMayorAlEjercicio : Bool) : Bool :=
  terminacionAnticipadaActividades || ausenciaMayorAlEjercicio

/-- Art. 40A LRTI: obligación de declaración patrimonial de personas naturales conforme reglamento. -/
def obligadoDeclaracionPatrimonialArt40a (esPersonaNatural superaUmbralReglamento : Bool) : Bool :=
  esPersonaNatural && superaUmbralReglamento

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque01 (85/85 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .definicion, resumen := "Concepto legal de renta (fuente ecuatoriana o exterior de domiciliados/nacionales).", funcionesAsociadas := ["OrigenRentaArt2", "esRentaGravableArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "Sujeto activo del Impuesto a la Renta (Estado administrado por el SRI).", funcionesAsociadas := ["sujetoActivoEsEstadoYSriArt3"] }
  , { unidadId := "art-4", categoria := .regla_determinista, resumen := "Sujetos pasivos del IR y liquidación sobre resultados contables.", funcionesAsociadas := ["TipoSujetoPasivoArt4", "baseSegunContabilidadArt4"] }
  , { unidadId := "art-4-innum-1", categoria := .regla_determinista, resumen := "Criterios de paraíso fiscal (al menos 2 de 3 condiciones y tasa < 60 %).", funcionesAsociadas := ["ratioUmbralParaisoBpsArt4Innum1", "condicionesMinParaisoArt4Innum1", "esParaisoFiscalArt4Innum1"] }
  , { unidadId := "art-4-1", categoria := .regla_derrotable, resumen := "Residencia fiscal de personas naturales (183 días, 4 años arrastre paraíso, USD 1M).", funcionesAsociadas := ["umbralPermanenciaDiasArt4_1", "periodosArrastreParaisoArt4_1", "umbralActivosPresuncionUSDArt4_1", "esResidenteFiscalPNArt4_1", "diferenciaImpuestoExteriorArt4_1"] }
  , { unidadId := "art-4-1-innum-1", categoria := .regla_determinista, resumen := "Residencia fiscal temporal por 5 años (USD 150.000 inversión o USD 2.510 ingreso, 120 días).", funcionesAsociadas := ["duracionResidenciaTempAniosArt4_1Innum1", "inversionMinResidenciaTempUSDArt4_1Innum1", "ingresoMensualMinResidenciaTempUSDArt4_1Innum1", "plazoMaxCumplimientoDiasArt4_1Innum1", "accedeResidenciaFiscalTemporalArt4_1Innum1"] }
  , { unidadId := "art-4-2", categoria := .regla_determinista, resumen := "Residencia fiscal de sociedades constituidas o creadas en Ecuador.", funcionesAsociadas := ["esSociedadResidenteArt4_2"] }
  , { unidadId := "art-4-3", categoria := .definicion, resumen := "Equivalencia conceptual entre domicilio, residencia y residencia fiscal.", funcionesAsociadas := ["ConceptoEquivalenteResidenciaArt4_3", "equivalenteResidenciaFiscalArt4_3"] }
  , { unidadId := "art-4-3-innum-1", categoria := .regla_derrotable, resumen := "Definición y presunciones de partes relacionadas (4to consanguinidad, 2do afinidad).", funcionesAsociadas := ["maxGradoConsangParteRelArt4_3Innum1", "maxGradoAfinParteRelArt4_3Innum1", "sonPartesRelacionadasArt4_3Innum1"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Imputación de ingresos en sociedad conyugal y unión de hecho.", funcionesAsociadas := ["TipoIngresoConyugalArt5", "porcentajeImputacionConyugeBpsArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Liquidación de ingresos de sucesiones indivisas previa exclusión de gananciales.", funcionesAsociadas := ["rentaNetaSucesionIndivisaArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Ejercicio impositivo anual del 1 de enero al 31 de diciembre.", funcionesAsociadas := ["mesCierreEjercicioArt7", "diaCierreEjercicioArt7", "ejercicioFiscalValidoArt7"] }
  , { unidadId := "art-8", categoria := .regla_derrotable, resumen := "Ingresos de fuente ecuatoriana y exclusión de servicios ocasionales < 6 meses.", funcionesAsociadas := ["maxMesesServicioOcasionalArt8", "esIngresoFuenteEcuatorianaArt8"] }
  , { unidadId := "art-9", categoria := .regla_mixta, resumen := "Exenciones de IR (vehículos inmobiliarios, 65 años/discapacidad, 180d/360d, bolsa 5 %).", funcionesAsociadas := ["TipoRegimenExencionArt9", "minBeneficiariosFideicomisoInmobArt9", "maxParticipacionInmobBpsArt9", "edadAdultoMayorExencionArt9", "maxEnajenacionesOcasionalesAnioArt9", "plazoMinDepositoExentoDiasArt9", "plazoMinTituloAPPDiasArt9", "topeFraccionesEnajenacionBolsaArt9", "umbralCapitalBolsaBpsArt9", "tarifaExcesoBolsaBpsArt9", "exencionAplicaArt9", "montoExentoIRArt9", "impuestoExcesoBolsaArt9"] }
  , { unidadId := "art-9-innum-1", categoria := .regla_determinista, resumen := "Tarifa 0 % por 5 años y 15 % posterior en Zonas Francas.", funcionesAsociadas := ["aniosTarifaCeroZonaFrancaArt9Innum1", "tarifaPosteriorZonaFrancaBpsArt9Innum1", "tarifaIRZonaFrancaBpsArt9Innum1"] }
  , { unidadId := "art-9-innum-2", categoria := .regla_determinista, resumen := "Exoneración IR por 10 años para nuevas inversiones en energías renovables/hidrógeno verde.", funcionesAsociadas := ["aniosExoneracionRenovablesArt9Innum2", "exoneracionRenovablesVigenteArt9Innum2"] }
  , { unidadId := "art-9-innum-3", categoria := .regla_determinista, resumen := "Exoneración IR por 7 años para turismo (>= USD 100.000 y >= 10 % turismo rural).", funcionesAsociadas := ["aniosExoneracionTurismoArt9Innum3", "inversionMinTurismoUSDArt9Innum3", "porcentajeMinTurismoRuralBpsArt9Innum3", "exoneracionTurismoVigenteArt9Innum3"] }
  , { unidadId := "art-9-1", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-9-2", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-9-3", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-9-4", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-9-5", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-9-6", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-9-7", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-10-innum-1", categoria := .regla_determinista, resumen := "Impuestos diferidos reglamentarios y prevalencia de normas tributarias.", funcionesAsociadas := ["prevaleceNormaTributariaArt10Innum1"] }
  , { unidadId := "art-10-innum-2", categoria := .regla_determinista, resumen := "Rebaja IR por gastos personales (18 % según tabla 7 a 20 ó 100 canastas).", funcionesAsociadas := ["tasaRebajaGastosPersonalesBpsArt10Innum2", "canastasPorCargasArt10Innum2", "rebajaGastosPersonalesArt10Innum2"] }
  , { unidadId := "art-10-innum-3", categoria := .regla_determinista, resumen := "Rebaja por donaciones a Policía Nacional y FFAA hasta 30 % del impuesto causado.", funcionesAsociadas := ["topeRebajaDonacionFuerzasBpsArt10Innum3", "rebajaDonacionFuerzasArt10Innum3"] }
  , { unidadId := "art-10-innum-4", categoria := .regla_determinista, resumen := "Rebaja por donación de vivienda de interés social hasta 30 % del IR y plazo de 90 días.", funcionesAsociadas := ["topeRebajaViviendaBpsArt10Innum4", "plazoTransferenciaTerrenoEstadoDiasArt10Innum4", "rebajaDonacionViviendaArt10Innum4"] }
  , { unidadId := "art-11", categoria := .regla_derrotable, resumen := "Compensación de pérdidas en 5 períodos hasta 25 % de utilidades y restricciones.", funcionesAsociadas := ["maxAniosCompensacionPerdidasArt11", "topeCompensacionAnualBpsArt11", "maxConsangPerdidaArt11", "maxAfinPerdidaArt11", "perdidaCompensableAnualArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Amortización de inversiones e intangibles (20 años) y exclusión de vida indefinida.", funcionesAsociadas := ["plazoAmortizacionIntangiblesAniosArt12", "amortizacionDeducibleAnualArt12"] }
  , { unidadId := "art-13", categoria := .regla_mixta, resumen := "Deducibilidad y retención de pagos al exterior (2 % comisiones, 75/50/100 % reaseguros, 90 %).", funcionesAsociadas := ["topeComisionExportacionBpsArt13", "baseReaseguroEstandarBpsArt13", "baseReaseguroExcesoBpsArt13", "basePrensaYFletamentoBpsArt13", "porcentajeBaseReaseguroBpsArt13", "comisionExportacionSinRetencionArt13", "basePrensaOFletamentoExteriorArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Requisitos de facturación y auditoría externa para verificadoras de importación.", funcionesAsociadas := ["deduccionVerificadoraExteriorValidaArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Deducción matemática de consumo de capital en rentas ciertas o vitalicias.", funcionesAsociadas := ["rentaVitaliciaGravableArt15"] }
  , { unidadId := "art-15-innum-1", categoria := .definicion, resumen := "Objeto del régimen tributario de precios de transferencia.", funcionesAsociadas := ["aplicaPreciosTransferenciaArt15Innum1"] }
  , { unidadId := "art-15-innum-2", categoria := .definicion, resumen := "Definición tributaria del principio de plena competencia.", funcionesAsociadas := ["principioPlenaCompetenciaAplicaArt15Innum2"] }
  , { unidadId := "art-15-innum-3", categoria := .estandar_abierto { unidadId := "art-15-innum-3", conceptoIndeterminado := "Diferencias significativas en comparabilidad y ajustes técnicos razonables", motivoAbstencion := "Requiere análisis económico multifactorial caso a caso y métodos definidos en el Reglamento.", autoridadInterprete := "Servicio de Rentas Internas y Tribunales Contencioso Tributarios" }, resumen := "Estándar abierto de comparabilidad de operaciones y ajustes técnicos razonables.", funcionesAsociadas := [] }
  , { unidadId := "art-15-innum-4", categoria := .regla_determinista, resumen := "Consulta de precios de transferencia vinculante (actual, anterior y 3 siguientes; 2 años).", funcionesAsociadas := ["aniosPosterioresConsultaAPAArt15Innum4", "plazoAbsolucionConsultaAPAAniosArt15Innum4", "consultaAPAValidaArt15Innum4"] }
  , { unidadId := "art-15-innum-5", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Base imponible del trabajo en relación de dependencia e ingreso neto.", funcionesAsociadas := ["baseImponibleDependenciaArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Base imponible presuntiva sin deducciones y salvaguarda de utilidades laborales.", funcionesAsociadas := ["baseImponiblePresuntivaSinDeduccionesArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Obligación de llevar contabilidad (sociedades y personas naturales > USD 300.000).", funcionesAsociadas := ["umbralIngresosContabilidadUSDArt19", "obligadoLlevarContabilidadArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Principios de contabilidad por partida doble, en castellano y en dólares USD.", funcionesAsociadas := ["contabilidadFormalmenteValidaArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Unicidad de los estados financieros para efectos tributarios, societarios y públicos.", funcionesAsociadas := ["estadosFinancierosCoherentesArt21"] }
  , { unidadId := "art-22", categoria := .definicion, resumen := "Modalidades de determinación del Impuesto a la Renta (declaración, activa, mixta).", funcionesAsociadas := ["ModalidadDeterminacionIRArt22", "modalidadDeterminacionValidaArt22"] }
  , { unidadId := "art-22-innum-1", categoria := .regla_determinista, resumen := "Anexos de partes relacionadas y multa administrativa de hasta USD 15.000.", funcionesAsociadas := ["multaMaxAnexoPreciosTransfUSDArt22Innum1", "sancionAnexoPreciosTransfValidaArt22Innum1"] }
  , { unidadId := "art-23", categoria := .regla_derrotable, resumen := "Determinación directa y presuntiva (3 requerimientos y 30 días laborables).", funcionesAsociadas := ["requerimientosPreviosPresuntivaArt23", "plazoNegativaContableDiasLabArt23", "procedeDeterminacionPresuntivaArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Elementos de juicio de determinación presuntiva y consolidación mixta.", funcionesAsociadas := ["ElementoJuicioPresuntivoArt24", "consolidacionMixtaArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Coeficientes generales de estimación presuntiva por ramas de actividad.", funcionesAsociadas := ["aplicarCoeficientePresuntivoArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Utilidad o pérdida en transferencia de predios rústicos y activos depreciables.", funcionesAsociadas := ["resultadoTransferenciaRusticoCentavosArt26", "resultadoTransferenciaDepreciableCentavosArt26"] }
  , { unidadId := "art-26-innum-1", categoria := .regla_determinista, resumen := "Cálculo de utilidad gravable en enajenación de acciones o derechos representativos.", funcionesAsociadas := ["utilidadEnajenacionAccionesArt26Innum1"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Impuesto a la renta único al banano y musáceas (1,25–2 % / 1 % local; 3 % exportación).", funcionesAsociadas := ["tarifaMinLocalBananoBpsArt27", "tarifaMaxLocalBananoBpsArt27", "tarifaReducidaBananoBpsArt27", "tarifaExportBananoBpsArt27", "impuestoUnicoBananoLocalCentavosArt27", "impuestoUnicoBananoExportCentavosArt27"] }
  , { unidadId := "art-27-1", categoria := .regla_determinista, resumen := "Tablas progresivas del impuesto a la renta único para actividades agropecuarias.", funcionesAsociadas := ["tramoAgroLocal1CentavosArt27_1", "tramoAgroLocal2CentavosArt27_1", "tramoAgroLocal3CentavosArt27_1", "tramoAgroLocal4CentavosArt27_1", "tramoAgroExport1CentavosArt27_1", "tramoAgroExport2CentavosArt27_1", "tramoAgroExport3CentavosArt27_1", "impuestoAgropecuarioLocalCentavosArt27_1", "impuestoAgropecuarioExportCentavosArt27_1"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Contratos de construcción: contabilidad o base presuntiva del 15 % del contrato.", funcionesAsociadas := ["basePresuntivaConstruccionBpsArt28", "baseImponibleConstruccionArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Urbanización/inmuebles (30 % presuntivo) y crédito por impuesto municipal de plusvalía.", funcionesAsociadas := ["basePresuntivaInmobiliariaBpsArt29", "baseImponibleInmobiliariaArt29", "creditoPlusvaliaMunicipalArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Determinación de renta por arrendamiento de inmuebles.", funcionesAsociadas := ["baseArrendamientoInmueblesArt30"] }
  , { unidadId := "art-31", categoria := .regla_derrotable, resumen := "Transporte internacional extranjero: base imponible 2 % salvo convenios de reciprocidad.", funcionesAsociadas := ["porcentajeBaseTransporteIntBpsArt31", "baseImponibleTransporteIntArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Seguros y reaseguros del exterior sobre base del 25 %, 50 % ó 100 %.", funcionesAsociadas := ["baseSeguroExteriorNormalBpsArt32", "baseRetencionSegurosExteriorArt32"] }
  , { unidadId := "art-33", categoria := .regla_derrotable, resumen := "Espectáculos ocasionales con no residentes: garantía del 10 % salvo pago previo.", funcionesAsociadas := ["garantiaEspectaculoOcasionalBpsArt33", "garantiaRequeridaEspectaculoArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Piso mínimo del impuesto presuntivo frente a retenciones en la fuente.", funcionesAsociadas := ["impuestoMinimoPresuntivoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Deberes anuales de representantes de empresas extranjeras e importadores.", funcionesAsociadas := ["cumpleDeberRepresentacionExtranjeraArt35"] }
  , { unidadId := "art-35-1", categoria := .definicion, resumen := "Creación del Impuesto a la Renta Único a Operadores de Pronósticos Deportivos.", funcionesAsociadas := ["CategoriaCreacionPronosticosArt35_1", "creacionImpuestoPronosticosArt35_1"] }
  , { unidadId := "art-35-2", categoria := .regla_determinista, resumen := "Establecimiento del impuesto único sobre ingresos de pronósticos deportivos.", funcionesAsociadas := ["sujetoAImpuestoPronosticosArt35_2"] }
  , { unidadId := "art-35-3", categoria := .regla_determinista, resumen := "Hecho generador del impuesto a operadores de pronósticos deportivos.", funcionesAsociadas := ["hechoGeneradorPronosticosArt35_3"] }
  , { unidadId := "art-35-4", categoria := .regla_determinista, resumen := "Contribuyentes operadores y administración a cargo del SRI.", funcionesAsociadas := ["sujetoPasivoYActivoPronosticosArt35_4"] }
  , { unidadId := "art-35-5", categoria := .regla_determinista, resumen := "Base imponible de pronósticos deportivos (ingresos menos premios con retención).", funcionesAsociadas := ["baseImponiblePronosticosArt35_5"] }
  , { unidadId := "art-35-6", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-35-7", categoria := .regla_determinista, resumen := "Tarifa del 15 % del impuesto único a operadores de pronósticos deportivos.", funcionesAsociadas := ["tarifaPronosticosDeportivosBpsArt35_7", "impuestoPronosticosDeportivosArt35_7"] }
  , { unidadId := "art-35-8", categoria := .regla_determinista, resumen := "Deber de declaración periódica de los operadores de pronósticos deportivos.", funcionesAsociadas := ["declaracionPronosticosValidaArt35_8"] }
  , { unidadId := "art-35-9", categoria := .regla_determinista, resumen := "Deberes de operadores no residentes, bloqueo de IP y multa hasta 30 RBU.", funcionesAsociadas := ["multaMaxApoderadoPronosticosSBUArt35_9", "cumpleDeberesOperadorNoResidenteArt35_9", "sancionApoderadoEnRangoArt35_9"] }
  , { unidadId := "art-36-innum-1", categoria := .regla_determinista, resumen := "Ingresos gravados y deducciones taxativas en herencias, legados y donaciones.", funcionesAsociadas := ["baseImponibleHerenciasYDonacionesArt36Innum1"] }
  , { unidadId := "art-37-innum-1", categoria := .regla_determinista, resumen := "Sistema de estabilidad tributaria por 5 años con +2 puntos porcentuales.", funcionesAsociadas := ["duracionEstabilidadAniosArt37Innum1", "recargoEstabilidadBpsArt37Innum1", "tarifaConEstabilidadBpsArt37Innum1"] }
  , { unidadId := "art-37-innum-2", categoria := .regla_derrotable, resumen := "Impuesto único del 10 % en enajenación de acciones salvo reestructuración societaria.", funcionesAsociadas := ["tarifaEnajenacionAccionesBpsArt37Innum2", "impuestoEnajenacionAccionesArt37Innum2"] }
  , { unidadId := "art-37-1", categoria := .regla_determinista, resumen := "Reducción de tarifa de 10 % (prioritarios) u 8 % (resto) por reinversión acreditada.", funcionesAsociadas := ["reduccionPrioritarioBpsArt37_1", "reduccionRestoProyectosBpsArt37_1", "tarifaConReduccionProyectosBpsArt37_1"] }
  , { unidadId := "art-37-2", categoria := .regla_determinista, resumen := "Reducción de 3 puntos porcentuales hasta por 15 años para nuevas inversiones.", funcionesAsociadas := ["reduccionNuevaInversionBpsArt37_2", "plazoMaxReduccionInversionAniosArt37_2", "tarifaTrasReduccion3ppBpsArt37_2"] }
  , { unidadId := "art-37-3", categoria := .regla_determinista, resumen := "Reducción especial de hasta 5 puntos porcentuales por Contrato de Inversión COPCI.", funcionesAsociadas := ["reduccionMaxContratoInvBpsArt37_3", "tarifaTrasContratoInversionBpsArt37_3"] }
  , { unidadId := "art-37-3-innum-1", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-37-3-innum-2", categoria := .regla_determinista, resumen := "Rebaja de 3 puntos porcentuales para micro/pequeñas empresas y exportadores habituales.", funcionesAsociadas := ["rebajaMipymeYExportadorBpsArt37_3Innum2", "tarifaMipymeOExportadorBpsArt37_3Innum2"] }
  , { unidadId := "art-38", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .regla_mixta, resumen := "Retención a no residentes y umbrales de enajenación indirecta (20 % y 300/1.000 FBD).", funcionesAsociadas := ["umbralValorRealIndirectaBpsArt39", "umbralCapitalMenorBpsArt39", "umbralFBDGeneralArt39", "umbralFBDAmpliadoArt39", "configuraEnajenacionIndirectaArt39", "tarifaRetencionNoResidenteBpsArt39"] }
  , { unidadId := "art-39-1", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-39-2", categoria := .regla_mixta, resumen := "Impuesto único a dividendos (12 % general, 10 % no residentes, 14 % agravada, 3 SBU).", funcionesAsociadas := ["tarifaDividendoGeneralBpsArt39_2", "tarifaDividendoNoResidenteBpsArt39_2", "tarifaDividendoAgravadaBpsArt39_2", "franjaExentaDividendosSBUArt39_2", "tarifaDividendoBpsArt39_2", "impuestoDividendoPNResidenteArt39_2"] }
  , { unidadId := "art-39-2-1", categoria := .regla_derrotable, resumen := "Tabla progresiva única sobre utilidades acumuladas no distribuidas (0 % a 2,50 %).", funcionesAsociadas := ["tarifaUtilidadesAcumuladasBpsArt39_2_1", "impuestoUtilidadesAcumuladasCentavosArt39_2_1"] }
  , { unidadId := "art-39-3", categoria := .regla_determinista, resumen := "Retención del 15 % por prestadores turísticos en espectáculos artísticos/culturales.", funcionesAsociadas := ["tarifaEspectaculoTuristicoBpsArt39_3", "retencionEspectaculoTuristicoBpsArt39_3"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Declaración anual del IR y declaración anticipada por cese de actividades.", funcionesAsociadas := ["requiereDeclaracionAnticipadaArt40"] }
  , { unidadId := "art-40a", categoria := .regla_determinista, resumen := "Obligación de declaración patrimonial para personas naturales.", funcionesAsociadas := ["obligadoDeclaracionPatrimonialArt40a"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lrti_b1_rebaja_gastos_personales_no_excede_impuesto_art10i2 :
    ∀ (gastos canasta imp : CentavosUSD) (cargas : Nat) (disc : Bool),
      (rebajaGastosPersonalesArt10Innum2 gastos canasta imp cargas disc).valor ≤ imp.valor := by
  intro gastos canasta imp cargas disc
  unfold rebajaGastosPersonalesArt10Innum2
  exact Nat.min_le_right _ _

theorem thm_lrti_b1_rebaja_donacion_fuerzas_no_excede_30_pct_art10i3 :
    ∀ (don imp : CentavosUSD) (nuevo : Bool),
      (rebajaDonacionFuerzasArt10Innum3 don imp nuevo).valor ≤
      aplicarPuntosBase imp.valor topeRebajaDonacionFuerzasBpsArt10Innum3 := by
  intro don imp nuevo
  unfold rebajaDonacionFuerzasArt10Innum3
  cases nuevo
  · simp
  · exact Nat.min_le_right _ _

theorem thm_lrti_b1_perdida_inadmisible_relacionada_art11 :
    ∀ (s u : CentavosUSD) (a : Anios) (liq : Bool) (gc ga : Nat),
      perdidaCompensableAnualArt11 s u a liq true gc ga = ⟨0⟩ := by
  intro s u a liq gc ga
  rfl

theorem thm_lrti_b1_agropecuario_local_exento_hasta_20000_art27_1 :
    ∀ (v : CentavosUSD),
      v.valor ≤ 2000000 →
      impuestoAgropecuarioLocalCentavosArt27_1 v = ⟨0⟩ := by
  intro v hv
  unfold impuestoAgropecuarioLocalCentavosArt27_1 tramoAgroLocal1CentavosArt27_1
  simp [hv]

theorem thm_lrti_b1_presuntivo_minimo_retenido_art34 :
    ∀ (p r : CentavosUSD),
      (impuestoMinimoPresuntivoArt34 p r).valor ≥ r.valor := by
  intro p r
  unfold impuestoMinimoPresuntivoArt34
  exact Nat.le_max_right _ _

theorem thm_lrti_b1_dividendo_entre_sociedades_residentes_exento_art39_2 :
    ∀ (nr be p inc : Bool),
      tarifaDividendoBpsArt39_2 true nr be p inc = ⟨0⟩ := by
  intro nr be p inc
  rfl

theorem thm_lrti_b1_enajenacion_reestructuracion_exenta_art37i2 :
    ∀ (u : CentavosUSD),
      impuestoEnajenacionAccionesArt37Innum2 u true = ⟨0⟩ := by
  intro u
  rfl

theorem thm_lrti_b1_utilidades_acumuladas_exento_hasta_100k_art39_2_1 :
    ∀ (s : CentavosUSD) (ext : Bool),
      s.valor ≤ 10000000 →
      impuestoUtilidadesAcumuladasCentavosArt39_2_1 s ext = ⟨0⟩ := by
  intro s ext hs
  unfold impuestoUtilidadesAcumuladasCentavosArt39_2_1 tarifaUtilidadesAcumuladasBpsArt39_2_1
  cases ext <;> simp [hs, aplicarPuntosBase]

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    esRentaGravableArt2 .fuenteEcuatoriana = true ∧
    esRentaGravableArt2 .exteriorNoDomiciliado = false ∧
    sujetoActivoEsEstadoYSriArt3 true true = true ∧
    sujetoActivoEsEstadoYSriArt3 true false = false ∧
    baseSegunContabilidadArt4 .sociedadNacional true true = true ∧
    baseSegunContabilidadArt4 .personaNatural true false = false ∧
    esParaisoFiscalArt4Innum1 ⟨5999⟩ ⟨10000⟩ false true false = true ∧
    esParaisoFiscalArt4Innum1 ⟨6000⟩ ⟨10000⟩ false true false = false ∧
    esParaisoFiscalArt4Innum1 ⟨1499⟩ ⟨2500⟩ false true false = true ∧
    esParaisoFiscalArt4Innum1 ⟨1500⟩ ⟨2500⟩ false true false = false ∧
    esParaisoFiscalArt4Innum1 ⟨1501⟩ ⟨2500⟩ false true false = false ∧
    esParaisoFiscalArt4Innum1 ⟨2000⟩ ⟨2500⟩ false true true = true ∧
    esParaisoFiscalArt4Innum1 ⟨2000⟩ ⟨2500⟩ false true false = false ∧
    esResidenteFiscalPNArt4_1 ⟨182⟩ ⟨182⟩ false true ⟨5⟩ false false ⟨1000000⟩ false false = false ∧
    esResidenteFiscalPNArt4_1 ⟨183⟩ ⟨0⟩ false true ⟨5⟩ false false ⟨0⟩ false false = true ∧
    esResidenteFiscalPNArt4_1 ⟨184⟩ ⟨0⟩ false true ⟨5⟩ false false ⟨0⟩ false false = true ∧
    esResidenteFiscalPNArt4_1 ⟨0⟩ ⟨182⟩ false true ⟨5⟩ false false ⟨0⟩ false false = false ∧
    esResidenteFiscalPNArt4_1 ⟨0⟩ ⟨183⟩ false true ⟨5⟩ false false ⟨0⟩ false false = true ∧
    esResidenteFiscalPNArt4_1 ⟨0⟩ ⟨0⟩ true false ⟨3⟩ true false ⟨0⟩ false false = true ∧
    esResidenteFiscalPNArt4_1 ⟨0⟩ ⟨0⟩ true false ⟨4⟩ true false ⟨0⟩ false false = true ∧
    esResidenteFiscalPNArt4_1 ⟨0⟩ ⟨0⟩ true false ⟨5⟩ true false ⟨0⟩ false false = false ∧
    esResidenteFiscalPNArt4_1 ⟨0⟩ ⟨0⟩ false false ⟨5⟩ false false ⟨999999⟩ true false = false ∧
    esResidenteFiscalPNArt4_1 ⟨0⟩ ⟨0⟩ false false ⟨5⟩ false false ⟨1000000⟩ true false = false ∧
    esResidenteFiscalPNArt4_1 ⟨0⟩ ⟨0⟩ false false ⟨5⟩ false false ⟨1000001⟩ true false = true ∧
    diferenciaImpuestoExteriorArt4_1 ⟨5000⟩ ⟨2000⟩ = ⟨3000⟩ := by
  decide

example :
    accedeResidenciaFiscalTemporalArt4_1Innum1 false ⟨149999⟩ ⟨0⟩ true false 1 1 = false ∧
    accedeResidenciaFiscalTemporalArt4_1Innum1 false ⟨150000⟩ ⟨0⟩ true false 1 1 = true ∧
    accedeResidenciaFiscalTemporalArt4_1Innum1 false ⟨150001⟩ ⟨0⟩ true false 1 1 = true ∧
    accedeResidenciaFiscalTemporalArt4_1Innum1 false ⟨0⟩ ⟨2509⟩ false true 1 1 = false ∧
    accedeResidenciaFiscalTemporalArt4_1Innum1 false ⟨0⟩ ⟨2510⟩ false true 1 1 = true ∧
    accedeResidenciaFiscalTemporalArt4_1Innum1 false ⟨0⟩ ⟨2511⟩ false true 1 1 = true ∧
    accedeResidenciaFiscalTemporalArt4_1Innum1 false ⟨150000⟩ ⟨0⟩ true false 0 1 = false ∧
    accedeResidenciaFiscalTemporalArt4_1Innum1 false ⟨150000⟩ ⟨0⟩ true false 119 1 = true ∧
    accedeResidenciaFiscalTemporalArt4_1Innum1 false ⟨150000⟩ ⟨0⟩ true false 120 1 = true ∧
    accedeResidenciaFiscalTemporalArt4_1Innum1 false ⟨150000⟩ ⟨0⟩ true false 121 1 = false ∧
    accedeResidenciaFiscalTemporalArt4_1Innum1 false ⟨150000⟩ ⟨0⟩ true false 120 4 = true ∧
    accedeResidenciaFiscalTemporalArt4_1Innum1 false ⟨150000⟩ ⟨0⟩ true false 120 5 = true ∧
    accedeResidenciaFiscalTemporalArt4_1Innum1 false ⟨150000⟩ ⟨0⟩ true false 120 6 = false ∧
    esSociedadResidenteArt4_2 true = true ∧
    esSociedadResidenteArt4_2 false = false ∧
    equivalenteResidenciaFiscalArt4_3 .domicilio = true ∧
    sonPartesRelacionadasArt4_3Innum1 false 0 0 false false false = false ∧
    sonPartesRelacionadasArt4_3Innum1 false 1 0 false false false = true ∧
    sonPartesRelacionadasArt4_3Innum1 false 4 0 false false false = true ∧
    sonPartesRelacionadasArt4_3Innum1 false 5 0 false false false = false ∧
    sonPartesRelacionadasArt4_3Innum1 false 0 1 false false false = true ∧
    sonPartesRelacionadasArt4_3Innum1 false 0 2 false false false = true ∧
    sonPartesRelacionadasArt4_3Innum1 false 0 3 false false false = false ∧
    porcentajeImputacionConyugeBpsArt5 .bienComunSociedadConyugal false = ⟨5000⟩ ∧
    porcentajeImputacionConyugeBpsArt5 .relacionDependenciaOProfesional true = ⟨10000⟩ ∧
    porcentajeImputacionConyugeBpsArt5 .convenioPersonal true = ⟨10000⟩ ∧
    porcentajeImputacionConyugeBpsArt5 .actividadEmpresarialAdministrada true = ⟨10000⟩ ∧
    rentaNetaSucesionIndivisaArt6 ⟨100000⟩ ⟨40000⟩ = ⟨60000⟩ ∧
    ejercicioFiscalValidoArt7 2025 0 1 12 31 2025 = false ∧
    ejercicioFiscalValidoArt7 2025 1 1 12 31 2025 = true ∧
    ejercicioFiscalValidoArt7 2025 12 1 12 31 2025 = true ∧
    ejercicioFiscalValidoArt7 2025 13 1 12 31 2025 = false ∧
    ejercicioFiscalValidoArt7 2025 1 0 12 31 2025 = false ∧
    ejercicioFiscalValidoArt7 2025 1 31 12 31 2025 = true ∧
    ejercicioFiscalValidoArt7 2025 1 32 12 31 2025 = false ∧
    ejercicioFiscalValidoArt7 2025 1 1 12 30 2025 = false ∧
    ejercicioFiscalValidoArt7 2025 1 1 11 31 2025 = false ∧
    esIngresoFuenteEcuatorianaArt8 true true ⟨5⟩ true = false ∧
    esIngresoFuenteEcuatorianaArt8 true true ⟨6⟩ true = true ∧
    esIngresoFuenteEcuatorianaArt8 true true ⟨7⟩ true = true := by
  decide

example :
    exencionAplicaArt9 .vehiculoInmobiliario 49 ⟨4800⟩ true ⟨0⟩ false 0 ⟨0⟩ ⟨0⟩ = false ∧
    exencionAplicaArt9 .vehiculoInmobiliario 50 ⟨4800⟩ true ⟨0⟩ false 0 ⟨0⟩ ⟨0⟩ = true ∧
    exencionAplicaArt9 .vehiculoInmobiliario 51 ⟨4800⟩ true ⟨0⟩ false 0 ⟨0⟩ ⟨0⟩ = true ∧
    exencionAplicaArt9 .vehiculoInmobiliario 50 ⟨4899⟩ true ⟨0⟩ false 0 ⟨0⟩ ⟨0⟩ = true ∧
    exencionAplicaArt9 .vehiculoInmobiliario 50 ⟨4900⟩ true ⟨0⟩ false 0 ⟨0⟩ ⟨0⟩ = false ∧
    exencionAplicaArt9 .vehiculoInmobiliario 50 ⟨4901⟩ true ⟨0⟩ false 0 ⟨0⟩ ⟨0⟩ = false ∧
    exencionAplicaArt9 .adultoMayor 0 ⟨0⟩ false ⟨64⟩ false 0 ⟨0⟩ ⟨0⟩ = false ∧
    exencionAplicaArt9 .adultoMayor 0 ⟨0⟩ false ⟨65⟩ false 0 ⟨0⟩ ⟨0⟩ = true ∧
    exencionAplicaArt9 .adultoMayor 0 ⟨0⟩ false ⟨66⟩ false 0 ⟨0⟩ ⟨0⟩ = true ∧
    exencionAplicaArt9 .enajenacionOcasionalInmueble 0 ⟨0⟩ false ⟨0⟩ false 0 ⟨0⟩ ⟨0⟩ = false ∧
    exencionAplicaArt9 .enajenacionOcasionalInmueble 0 ⟨0⟩ false ⟨0⟩ false 1 ⟨0⟩ ⟨0⟩ = true ∧
    exencionAplicaArt9 .enajenacionOcasionalInmueble 0 ⟨0⟩ false ⟨0⟩ false 2 ⟨0⟩ ⟨0⟩ = true ∧
    exencionAplicaArt9 .enajenacionOcasionalInmueble 0 ⟨0⟩ false ⟨0⟩ false 3 ⟨0⟩ ⟨0⟩ = false ∧
    exencionAplicaArt9 .depositoPlazoORentaFija 0 ⟨0⟩ false ⟨0⟩ false 0 ⟨179⟩ ⟨0⟩ = false ∧
    exencionAplicaArt9 .depositoPlazoORentaFija 0 ⟨0⟩ false ⟨0⟩ false 0 ⟨180⟩ ⟨0⟩ = true ∧
    exencionAplicaArt9 .depositoPlazoORentaFija 0 ⟨0⟩ false ⟨0⟩ false 0 ⟨181⟩ ⟨0⟩ = true ∧
    exencionAplicaArt9 .tituloAPP 0 ⟨0⟩ false ⟨0⟩ false 0 ⟨359⟩ ⟨0⟩ = false ∧
    exencionAplicaArt9 .tituloAPP 0 ⟨0⟩ false ⟨0⟩ false 0 ⟨360⟩ ⟨0⟩ = true ∧
    exencionAplicaArt9 .tituloAPP 0 ⟨0⟩ false ⟨0⟩ false 0 ⟨361⟩ ⟨0⟩ = true ∧
    exencionAplicaArt9 .enajenacionAccionesBolsa 0 ⟨0⟩ false ⟨0⟩ false 0 ⟨0⟩ ⟨2499⟩ = true ∧
    exencionAplicaArt9 .enajenacionAccionesBolsa 0 ⟨0⟩ false ⟨0⟩ false 0 ⟨0⟩ ⟨2500⟩ = false ∧
    exencionAplicaArt9 .enajenacionAccionesBolsa 0 ⟨0⟩ false ⟨0⟩ false 0 ⟨0⟩ ⟨2501⟩ = false ∧
    montoExentoIRArt9 .adultoMayor ⟨10000⟩ = ⟨10000⟩ ∧
    montoExentoIRArt9 .enajenacionAccionesBolsa ⟨10000⟩ = ⟨500000⟩ ∧
    impuestoExcesoBolsaArt9 ⟨600000⟩ ⟨10000⟩ ⟨2500⟩ = ⟨0⟩ ∧
    impuestoExcesoBolsaArt9 ⟨600000⟩ ⟨10000⟩ ⟨2501⟩ = ⟨5000⟩ := by
  decide

example :
    tarifaIRZonaFrancaBpsArt9Innum1 ⟨0⟩ = ⟨1500⟩ ∧
    tarifaIRZonaFrancaBpsArt9Innum1 ⟨1⟩ = ⟨0⟩ ∧
    tarifaIRZonaFrancaBpsArt9Innum1 ⟨4⟩ = ⟨0⟩ ∧
    tarifaIRZonaFrancaBpsArt9Innum1 ⟨5⟩ = ⟨0⟩ ∧
    tarifaIRZonaFrancaBpsArt9Innum1 ⟨6⟩ = ⟨1500⟩ ∧
    exoneracionRenovablesVigenteArt9Innum2 ⟨0⟩ ⟨100⟩ ⟨1000⟩ = false ∧
    exoneracionRenovablesVigenteArt9Innum2 ⟨1⟩ ⟨100⟩ ⟨1000⟩ = true ∧
    exoneracionRenovablesVigenteArt9Innum2 ⟨9⟩ ⟨100⟩ ⟨1000⟩ = true ∧
    exoneracionRenovablesVigenteArt9Innum2 ⟨10⟩ ⟨100⟩ ⟨1000⟩ = true ∧
    exoneracionRenovablesVigenteArt9Innum2 ⟨11⟩ ⟨100⟩ ⟨1000⟩ = false ∧
    exoneracionTurismoVigenteArt9Innum3 ⟨0⟩ ⟨100000⟩ ⟨1000⟩ ⟨100⟩ ⟨1000⟩ = false ∧
    exoneracionTurismoVigenteArt9Innum3 ⟨6⟩ ⟨100000⟩ ⟨1000⟩ ⟨100⟩ ⟨1000⟩ = true ∧
    exoneracionTurismoVigenteArt9Innum3 ⟨7⟩ ⟨100000⟩ ⟨1000⟩ ⟨100⟩ ⟨1000⟩ = true ∧
    exoneracionTurismoVigenteArt9Innum3 ⟨8⟩ ⟨100000⟩ ⟨1000⟩ ⟨100⟩ ⟨1000⟩ = false ∧
    exoneracionTurismoVigenteArt9Innum3 ⟨1⟩ ⟨99999⟩ ⟨1000⟩ ⟨100⟩ ⟨1000⟩ = false ∧
    exoneracionTurismoVigenteArt9Innum3 ⟨1⟩ ⟨100000⟩ ⟨999⟩ ⟨100⟩ ⟨1000⟩ = false ∧
    exoneracionTurismoVigenteArt9Innum3 ⟨1⟩ ⟨100001⟩ ⟨1001⟩ ⟨100⟩ ⟨1000⟩ = true ∧
    prevaleceNormaTributariaArt10Innum1 true = true ∧
    canastasPorCargasArt10Innum2 0 false = 7 ∧
    canastasPorCargasArt10Innum2 1 false = 9 ∧
    canastasPorCargasArt10Innum2 2 false = 11 ∧
    canastasPorCargasArt10Innum2 3 false = 14 ∧
    canastasPorCargasArt10Innum2 4 false = 17 ∧
    canastasPorCargasArt10Innum2 5 false = 20 ∧
    canastasPorCargasArt10Innum2 0 true = 100 ∧
    rebajaGastosPersonalesArt10Innum2 ⟨100000⟩ ⟨10000⟩ ⟨50000⟩ 0 false = ⟨12600⟩ ∧
    rebajaDonacionFuerzasArt10Innum3 ⟨40000⟩ ⟨100000⟩ true = ⟨30000⟩ ∧
    rebajaDonacionViviendaArt10Innum4 ⟨40000⟩ ⟨100000⟩ true ⟨89⟩ = ⟨30000⟩ ∧
    rebajaDonacionViviendaArt10Innum4 ⟨40000⟩ ⟨100000⟩ true ⟨90⟩ = ⟨30000⟩ ∧
    rebajaDonacionViviendaArt10Innum4 ⟨40000⟩ ⟨100000⟩ true ⟨91⟩ = ⟨0⟩ := by
  decide

example :
    perdidaCompensableAnualArt11 ⟨50000⟩ ⟨100000⟩ ⟨4⟩ false false 0 0 = ⟨25000⟩ ∧
    perdidaCompensableAnualArt11 ⟨50000⟩ ⟨100000⟩ ⟨5⟩ false false 0 0 = ⟨25000⟩ ∧
    perdidaCompensableAnualArt11 ⟨50000⟩ ⟨100000⟩ ⟨6⟩ false false 0 0 = ⟨0⟩ ∧
    perdidaCompensableAnualArt11 ⟨50000⟩ ⟨100000⟩ ⟨1⟩ false false 1 0 = ⟨0⟩ ∧
    perdidaCompensableAnualArt11 ⟨50000⟩ ⟨100000⟩ ⟨1⟩ false false 4 0 = ⟨0⟩ ∧
    perdidaCompensableAnualArt11 ⟨50000⟩ ⟨100000⟩ ⟨1⟩ false false 5 0 = ⟨25000⟩ ∧
    perdidaCompensableAnualArt11 ⟨50000⟩ ⟨100000⟩ ⟨1⟩ false false 0 1 = ⟨0⟩ ∧
    perdidaCompensableAnualArt11 ⟨50000⟩ ⟨100000⟩ ⟨1⟩ false false 0 2 = ⟨0⟩ ∧
    perdidaCompensableAnualArt11 ⟨50000⟩ ⟨100000⟩ ⟨1⟩ false false 0 3 = ⟨25000⟩ ∧
    amortizacionDeducibleAnualArt12 ⟨200000⟩ ⟨0⟩ false = ⟨10000⟩ ∧
    amortizacionDeducibleAnualArt12 ⟨200000⟩ ⟨0⟩ true = ⟨0⟩ ∧
    porcentajeBaseReaseguroBpsArt13 false false = ⟨7500⟩ ∧
    porcentajeBaseReaseguroBpsArt13 true false = ⟨5000⟩ ∧
    porcentajeBaseReaseguroBpsArt13 false true = ⟨10000⟩ ∧
    comisionExportacionSinRetencionArt13 ⟨2000⟩ ⟨100000⟩ false = true ∧
    comisionExportacionSinRetencionArt13 ⟨2001⟩ ⟨100000⟩ false = false ∧
    basePrensaOFletamentoExteriorArt13 ⟨10000⟩ = ⟨9000⟩ ∧
    deduccionVerificadoraExteriorValidaArt14 true true = true ∧
    rentaVitaliciaGravableArt15 ⟨10000⟩ ⟨3000⟩ = ⟨7000⟩ ∧
    aplicaPreciosTransferenciaArt15Innum1 true = true ∧
    principioPlenaCompetenciaAplicaArt15Innum2 true = true ∧
    consultaAPAValidaArt15Innum4 2025 2027 1 = true ∧
    consultaAPAValidaArt15Innum4 2025 2028 2 = true ∧
    consultaAPAValidaArt15Innum4 2025 2029 2 = false ∧
    consultaAPAValidaArt15Innum4 2025 2028 3 = false ∧
    baseImponibleDependenciaArt17 ⟨100000⟩ ⟨9450⟩ ⟨5000⟩ true = ⟨95550⟩ ∧
    baseImponiblePresuntivaSinDeduccionesArt18 ⟨40000⟩ = ⟨40000⟩ := by
  decide

example :
    obligadoLlevarContabilidadArt19 false ⟨299999⟩ false = false ∧
    obligadoLlevarContabilidadArt19 false ⟨300000⟩ false = false ∧
    obligadoLlevarContabilidadArt19 false ⟨300001⟩ false = true ∧
    contabilidadFormalmenteValidaArt20 true true true = true ∧
    estadosFinancierosCoherentesArt21 true = true ∧
    modalidadDeterminacionValidaArt22 .modoMixto = true ∧
    sancionAnexoPreciosTransfValidaArt22Innum1 ⟨14999⟩ = true ∧
    sancionAnexoPreciosTransfValidaArt22Innum1 ⟨15000⟩ = true ∧
    sancionAnexoPreciosTransfValidaArt22Innum1 ⟨15001⟩ = false ∧
    procedeDeterminacionPresuntivaArt23 false false true 2 ⟨30⟩ = false ∧
    procedeDeterminacionPresuntivaArt23 false false true 3 ⟨29⟩ = false ∧
    procedeDeterminacionPresuntivaArt23 false false true 3 ⟨30⟩ = true ∧
    procedeDeterminacionPresuntivaArt23 false false true 4 ⟨31⟩ = true ∧
    consolidacionMixtaArt24 .capitalInvertido ⟨1000⟩ ⟨500⟩ = ⟨1500⟩ ∧
    aplicarCoeficientePresuntivoArt25 ⟨10000⟩ ⟨1500⟩ = ⟨1500⟩ ∧
    resultadoTransferenciaRusticoCentavosArt26 50000 30000 = 20000 ∧
    resultadoTransferenciaDepreciableCentavosArt26 50000 40000 10000 = 20000 ∧
    utilidadEnajenacionAccionesArt26Innum1 ⟨10000⟩ ⟨6000⟩ ⟨500⟩ = ⟨3500⟩ ∧
    impuestoUnicoBananoLocalCentavosArt27 ⟨10000⟩ ⟨10000⟩ ⟨0⟩ false = ⟨125⟩ ∧
    impuestoUnicoBananoLocalCentavosArt27 ⟨10000⟩ ⟨10000⟩ ⟨150⟩ false = ⟨150⟩ ∧
    impuestoUnicoBananoLocalCentavosArt27 ⟨10000⟩ ⟨10000⟩ ⟨300⟩ false = ⟨200⟩ ∧
    impuestoUnicoBananoLocalCentavosArt27 ⟨10000⟩ ⟨10000⟩ ⟨0⟩ true = ⟨100⟩ ∧
    impuestoUnicoBananoExportCentavosArt27 ⟨50000⟩ ⟨20000⟩ = ⟨900⟩ := by
  decide

example :
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨1999999⟩ = ⟨0⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨2000000⟩ = ⟨0⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨2000099⟩ = ⟨0⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨2000100⟩ = ⟨1⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨2010000⟩ = ⟨100⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨30000000⟩ = ⟨280000⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨30000499⟩ = ⟨280006⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨30000500⟩ = ⟨280007⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨30010000⟩ = ⟨280140⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨100000000⟩ = ⟨1260000⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨100000624⟩ = ⟨1260009⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨100000625⟩ = ⟨1260010⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨100010000⟩ = ⟨1260160⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨500000000⟩ = ⟨7660000⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨500000555⟩ = ⟨7660009⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨500000556⟩ = ⟨7660010⟩ ∧
    impuestoAgropecuarioLocalCentavosArt27_1 ⟨500010000⟩ = ⟨7660180⟩ ∧
    impuestoAgropecuarioExportCentavosArt27_1 ⟨10000⟩ = ⟨130⟩ ∧
    impuestoAgropecuarioExportCentavosArt27_1 ⟨30000000⟩ = ⟨390000⟩ ∧
    impuestoAgropecuarioExportCentavosArt27_1 ⟨30000624⟩ = ⟨390009⟩ ∧
    impuestoAgropecuarioExportCentavosArt27_1 ⟨30000625⟩ = ⟨390010⟩ ∧
    impuestoAgropecuarioExportCentavosArt27_1 ⟨30010000⟩ = ⟨390160⟩ ∧
    impuestoAgropecuarioExportCentavosArt27_1 ⟨100000000⟩ = ⟨1510000⟩ ∧
    impuestoAgropecuarioExportCentavosArt27_1 ⟨100000555⟩ = ⟨1510009⟩ ∧
    impuestoAgropecuarioExportCentavosArt27_1 ⟨100000556⟩ = ⟨1510010⟩ ∧
    impuestoAgropecuarioExportCentavosArt27_1 ⟨100010000⟩ = ⟨1510180⟩ ∧
    impuestoAgropecuarioExportCentavosArt27_1 ⟨500000000⟩ = ⟨8710000⟩ ∧
    impuestoAgropecuarioExportCentavosArt27_1 ⟨500000499⟩ = ⟨8710009⟩ ∧
    impuestoAgropecuarioExportCentavosArt27_1 ⟨500000500⟩ = ⟨8710010⟩ ∧
    impuestoAgropecuarioExportCentavosArt27_1 ⟨500010000⟩ = ⟨8710200⟩ := by
  decide

example :
    baseImponibleConstruccionArt28 ⟨100000⟩ ⟨12000⟩ false false = ⟨15000⟩ ∧
    baseImponibleInmobiliariaArt29 ⟨100000⟩ ⟨20000⟩ false = ⟨30000⟩ ∧
    creditoPlusvaliaMunicipalArt29 ⟨5000⟩ ⟨3000⟩ = ⟨3000⟩ ∧
    baseArrendamientoInmueblesArt30 ⟨10000⟩ ⟨12000⟩ ⟨2000⟩ false = ⟨10000⟩ ∧
    baseImponibleTransporteIntArt31 ⟨100000⟩ false = ⟨2000⟩ ∧
    baseImponibleTransporteIntArt31 ⟨100000⟩ true = ⟨0⟩ ∧
    baseRetencionSegurosExteriorArt32 ⟨10000⟩ false false false = ⟨2500⟩ ∧
    baseRetencionSegurosExteriorArt32 ⟨10000⟩ true true false = ⟨5000⟩ ∧
    baseRetencionSegurosExteriorArt32 ⟨10000⟩ false false true = ⟨10000⟩ ∧
    garantiaRequeridaEspectaculoArt33 ⟨100000⟩ false = ⟨10000⟩ ∧
    impuestoMinimoPresuntivoArt34 ⟨8000⟩ ⟨10000⟩ = ⟨10000⟩ ∧
    cumpleDeberRepresentacionExtranjeraArt35 true true = true ∧
    creacionImpuestoPronosticosArt35_1 .operadorPronosticosDeportivos = true ∧
    sujetoAImpuestoPronosticosArt35_2 true = true ∧
    hechoGeneradorPronosticosArt35_3 true true = true ∧
    sujetoPasivoYActivoPronosticosArt35_4 true true = true ∧
    baseImponiblePronosticosArt35_5 ⟨100000⟩ ⟨40000⟩ true = ⟨60000⟩ ∧
    impuestoPronosticosDeportivosArt35_7 ⟨100000⟩ = ⟨15000⟩ ∧
    declaracionPronosticosValidaArt35_8 true = true ∧
    cumpleDeberesOperadorNoResidenteArt35_9 true true true true = true ∧
    sancionApoderadoEnRangoArt35_9 ⟨29⟩ = true ∧
    sancionApoderadoEnRangoArt35_9 ⟨30⟩ = true ∧
    sancionApoderadoEnRangoArt35_9 ⟨31⟩ = false := by
  decide

example :
    baseImponibleHerenciasYDonacionesArt36Innum1 ⟨100000⟩ ⟨10000⟩ ⟨5000⟩ ⟨2000⟩ = ⟨83000⟩ ∧
    tarifaConEstabilidadBpsArt37Innum1 ⟨2500⟩ ⟨400⟩ ⟨400⟩ ⟨0⟩ = ⟨2500⟩ ∧
    tarifaConEstabilidadBpsArt37Innum1 ⟨2500⟩ ⟨400⟩ ⟨400⟩ ⟨1⟩ = ⟨2700⟩ ∧
    tarifaConEstabilidadBpsArt37Innum1 ⟨2500⟩ ⟨400⟩ ⟨400⟩ ⟨4⟩ = ⟨2700⟩ ∧
    tarifaConEstabilidadBpsArt37Innum1 ⟨2500⟩ ⟨400⟩ ⟨400⟩ ⟨5⟩ = ⟨2700⟩ ∧
    tarifaConEstabilidadBpsArt37Innum1 ⟨2500⟩ ⟨400⟩ ⟨400⟩ ⟨6⟩ = ⟨2500⟩ ∧
    impuestoEnajenacionAccionesArt37Innum2 ⟨100000⟩ false = ⟨10000⟩ ∧
    tarifaConReduccionProyectosBpsArt37_1 ⟨10000⟩ true true = ⟨9000⟩ ∧
    tarifaConReduccionProyectosBpsArt37_1 ⟨10000⟩ true false = ⟨9200⟩ ∧
    tarifaTrasReduccion3ppBpsArt37_2 ⟨2500⟩ ⟨0⟩ ⟨100⟩ ⟨1000⟩ true = ⟨2500⟩ ∧
    tarifaTrasReduccion3ppBpsArt37_2 ⟨2500⟩ ⟨1⟩ ⟨100⟩ ⟨1000⟩ true = ⟨2200⟩ ∧
    tarifaTrasReduccion3ppBpsArt37_2 ⟨2500⟩ ⟨14⟩ ⟨100⟩ ⟨1000⟩ true = ⟨2200⟩ ∧
    tarifaTrasReduccion3ppBpsArt37_2 ⟨2500⟩ ⟨15⟩ ⟨100⟩ ⟨1000⟩ true = ⟨2200⟩ ∧
    tarifaTrasReduccion3ppBpsArt37_2 ⟨2500⟩ ⟨16⟩ ⟨100⟩ ⟨1000⟩ true = ⟨2500⟩ ∧
    tarifaTrasContratoInversionBpsArt37_3 ⟨2500⟩ ⟨600⟩ true true ⟨100⟩ ⟨1000⟩ = ⟨2000⟩ ∧
    tarifaMipymeOExportadorBpsArt37_3Innum2 ⟨2500⟩ true false false = ⟨2200⟩ ∧
    configuraEnajenacionIndirectaArt39 ⟨1999⟩ ⟨1001⟩ ⟨301000⟩ ⟨1000⟩ false false = false ∧
    configuraEnajenacionIndirectaArt39 ⟨2000⟩ ⟨1001⟩ ⟨300000⟩ ⟨1000⟩ false false = false ∧
    configuraEnajenacionIndirectaArt39 ⟨2000⟩ ⟨1001⟩ ⟨300001⟩ ⟨1000⟩ false false = true ∧
    configuraEnajenacionIndirectaArt39 ⟨2000⟩ ⟨999⟩ ⟨1000000⟩ ⟨1000⟩ false false = false ∧
    configuraEnajenacionIndirectaArt39 ⟨2000⟩ ⟨1000⟩ ⟨1000000⟩ ⟨1000⟩ false false = false ∧
    configuraEnajenacionIndirectaArt39 ⟨2000⟩ ⟨1000⟩ ⟨1000001⟩ ⟨1000⟩ false false = true ∧
    tarifaRetencionNoResidenteBpsArt39 ⟨2500⟩ ⟨3700⟩ false = ⟨2500⟩ ∧
    tarifaRetencionNoResidenteBpsArt39 ⟨2500⟩ ⟨3700⟩ true = ⟨3700⟩ := by
  decide

example :
    tarifaDividendoBpsArt39_2 false false false false false = ⟨1200⟩ ∧
    tarifaDividendoBpsArt39_2 false true false false false = ⟨1000⟩ ∧
    tarifaDividendoBpsArt39_2 false true true false false = ⟨1200⟩ ∧
    tarifaDividendoBpsArt39_2 false true true true false = ⟨1400⟩ ∧
    tarifaDividendoBpsArt39_2 false false false false true = ⟨1400⟩ ∧
    impuestoDividendoPNResidenteArt39_2 ⟨13000⟩ ⟨1000⟩ false = ⟨1200⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨9999999⟩ = ⟨0⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨10000000⟩ = ⟨0⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨10000001⟩ = ⟨75⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨99999999⟩ = ⟨75⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨100000000⟩ = ⟨75⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨100000001⟩ = ⟨125⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨999999999⟩ = ⟨125⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨1000000000⟩ = ⟨125⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨1000000001⟩ = ⟨175⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨9999999999⟩ = ⟨175⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨10000000000⟩ = ⟨175⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨10000000001⟩ = ⟨225⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨49999999999⟩ = ⟨225⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨50000000000⟩ = ⟨225⟩ ∧
    tarifaUtilidadesAcumuladasBpsArt39_2_1 ⟨50000000001⟩ = ⟨250⟩ ∧
    impuestoUtilidadesAcumuladasCentavosArt39_2_1 ⟨100000000⟩ false = ⟨750000⟩ ∧
    retencionEspectaculoTuristicoBpsArt39_3 ⟨2500⟩ true false = ⟨1500⟩ ∧
    retencionEspectaculoTuristicoBpsArt39_3 ⟨2500⟩ true true = ⟨2500⟩ ∧
    requiereDeclaracionAnticipadaArt40 true false = true ∧
    obligadoDeclaracionPatrimonialArt40a true true = true := by
  decide

end LeyesEc.Fase7D.NivelA.LRTI.Bloque01
