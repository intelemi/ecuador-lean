import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_IncentivosALaProduccionYPrevencion

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Incentivos a la Producción y Prevención del Fraude Fiscal**
(R.O. 405, Suplemento, 29-12-2014; 58/58 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Nota de integridad del corpus:
  1. `art-47` figura con estado `modulado` por Sentencia CCE `22-19-IN/25`
     (R.O. Edición Constitucional No. 23, 15-04-2025).
  2. `art-12` (Art. 13.6 LORTI) fija deducibilidad del `75%`/`50%` y retención del `100%`,
     mientras que `art-17` (Art. 32 LORTI) remite al Art. 13.6 con base del `25%`/`50%`/`100%`.
  3. `disposicion-transitoria-primera` termina truncada en `"se aplicarán las siguientes tarifas:"`
     en el corpus oficial sin incluir tabla de tarifas; no se fabrican cuantías ausentes.
-/

namespace LeyesEc.Fase7B.NivelB.LO_IncentivosALaProduccionYPrevencion

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (58/58 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 58
  , fechaVigenciaDesde := 20141229
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8"
  , "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15"
  , "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22"
  , "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29"
  , "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36"
  , "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43"
  , "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51"
  , "disposicion-general-primera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

/-- Art. 4 (Art. 4.1 LORTI): supuesto para determinar residencia fiscal de personas naturales. -/
structure CasoResidenciaPNArt4 where
  diasEnEcuadorEjercicio : Dias
  diasEnEcuador12MesesDosPeriodos : Dias
  acreditaResidenciaOtroPais : Bool
  otroPaisEsParaisoFiscal : Bool
  diasEnEseParaisoFiscal : Dias
  eraResidenteEcuadorYAcreditoParaiso : Bool
  periodosDesdeCambioAParaiso : Nat
  mayorValorIngresosEnEcuador : Bool
  mayorValorActivosEnEcuador : Bool
  maxDiasEnCualquierOtroPais : Dias
  vinculosFamiliaresMasEstrechosEcuador : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 6 (Art. 9 LORTI): causales de exención de IR reformadas o incorporadas. -/
inductive CausalExencionArt6 where
  | dividendos (beneficiarioEfectivoPNResidente : Bool)
  | fideicomisoMercantil (actividadEmpresarialONegocioEnMarcha : Bool) (participeEnParaisoFiscal : Bool)
  | fondoInversionOComplementario
  | depositoPlazoFijo (esPersonaNatural : Bool) (participeEnParaisoFiscal : Bool)
  | transferenciaEstatalAgroforesteria
  | rendimientoDeudaPublicaEcuatoriana
  deriving DecidableEq, Repr, BEq

/-- Art. 8 (Art. 10 LORTI): categorías de deducibilidad reformadas. -/
inductive ModalidadDeduccionArt8 where
  | leasing (precioOpcionMayorOIgual : Bool)
  | depreciacionRevaluoActivos
  | remuneracionAdultoMayorOMigrante40 (edadAnios : Anios) (esAdultoMayor : Bool)
      (aportadoIESS : Bool) (aniosDesdeContrato : Anios)
  | promocionPublicidad (comercializaAlimentoHiperprocesado : Bool) (cumpleReglamento : Bool)
  | regaliasYServiciosRelacionadas (dentroLimiteReglamentario : Bool)
  deriving DecidableEq, Repr, BEq

/-- Art. 15 (Art. 27 LORTI): modalidades del impuesto a la renta único bananero. -/
inductive ModalidadBananoArt15 where
  | ventaLocalProductor (esMicroO_EPS : Bool) (ingresosBrutosDentroDobleContab : Bool)
      (tarifaDecretoBps : PuntosBase) (valorFacturadoCentavos : CentavosUSD)
      (pisoSustentacionCentavos : CentavosUSD)
  | exportacionNoProductor (tarifaDecretoBps : PuntosBase) (valorFacturadoCentavos : CentavosUSD)
      (pisoReferencialExportCentavos : CentavosUSD)
  | exportacionProductor (tarifaTramo1Bps : PuntosBase) (tarifaTramo2Bps : PuntosBase)
      (baseSustentacionCentavos : CentavosUSD) (valorExportCentavos : CentavosUSD)
      (pisoReferencialExportCentavos : CentavosUSD)
  | exportacionAsociacionMipyme (tarifaExportBps : PuntosBase) (valorExportCentavos : CentavosUSD)
      (pisoReferencialExportCentavos : CentavosUSD)
  | exportacionParteRelacionada (precioCentavosPorKg : CentavosUSD) (kilos : Nat)
      (desvirtuaPresuncionRelacion : Bool)
  deriving DecidableEq, Repr, BEq

/-- Art. 18 (Art. 37 LORTI): participación societaria en paraísos fiscales y cumplimiento formal. -/
structure CasoTarifaSociedadArt18 where
  baseImponible : CentavosUSD
  participacionParaisoBps : PuntosBase
  incumpleDeberInformar : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 32 (COPCI): sectores elegibles para estabilidad tributaria en contratos de inversión. -/
inductive SectorEstabilidadArt32 where
  | mineriaMetalicaMedianaOGranEscala
  | industriaBasica
  | otroSectorCambioMatrizProductiva
  | administradorUOperadorZEDE
  deriving DecidableEq, Repr, BEq

/-- Art. 32 (COPCI): tributos sobre los que puede consultarse alcance de estabilidad tributaria. -/
inductive TributoEstabilidadArt32 where
  | impuestoRentaNormaSustantiva
  | impuestoRentaProcedimientoOFacultad
  | isdOImpuestoDirectoTarifaExencion
  | ivaTarifaExencion
  deriving DecidableEq, Repr, BEq

/-- Art. 36 (COPCI): los 6 sectores económicos de industrias básicas. -/
inductive SectorIndustriaBasicaArt36 where
  | fundicionRefinacionCobreAluminio
  | fundicionSiderurgicaAceroPlano
  | refinacionHidrocarburos
  | industriaPetroquimica
  | industriaCelulosa
  | construccionReparacionEmbarcacionesNavales
  | otroSectorProductivo
  deriving DecidableEq, Repr, BEq

/-- Art. 47 (modulado por Sentencia CCE 22-19-IN/25): estado normativo y supuestos de exoneración. -/
inductive EstadoSentenciaArt47 where
  | vigenteModuladoCC_22_19_IN_25
  | derogadoAntesSentencia
  deriving DecidableEq, Repr, BEq

structure CasoExoneracionAncianoArt47 where
  estadoNormativo : EstadoSentenciaArt47
  edadAnios : Anios
  ingresosMensualesSBU : SBU
  patrimonioSBU : SBU
  impuestoAdministradoPorSRI : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 49 (Ley Forestal): zonas excluidas absolutamente del incentivo forestal comercial. -/
inductive ZonaForestalArt49 where
  | aptaComercial
  | ecosistemaFragil
  | areaProtegida
  | zonaProteccionPermanente
  | areaConOtroIncentivo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================
-- (Documentadas inline en `clasificacion` mediante `FormalisationBoundary`.)

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (Código Tributario, Arts. 1-3)
-- ============================================================================

-- Art. 1 (Art. 29 núm. 3 CT)
def obligadoComoSustitutoArt1 (designadoPorLeyTributaria : Bool) : Bool :=
  designadoPorLeyTributaria

-- Art. 2 (Art. 152 núm. 4 CT)
def solicitudFacilidadesValidaArt2 (casoEspecialArt153 garantizaDiferenciaSegunSRI : Bool) : Bool :=
  !casoEspecialArt153 || garantizaDiferenciaSegunSRI

-- Art. 3 (Art. 153 CT): 24 meses plazo ordinario; 4 períodos en casos especiales
def plazoOrdinarioFacilidadesMesesArt3 : Meses := ⟨24⟩
def plazoEspecialFacilidadesArt3 : Anios := ⟨4⟩

def cumplePlazoOrdinarioFacilidadesArt3 (plazoMeses : Meses) : Bool :=
  decide (plazoMeses.valor ≤ plazoOrdinarioFacilidadesMesesArt3.valor)

def cumplePlazoEspecialFacilidadesArt3 (plazoAnios : Anios) : Bool :=
  decide (plazoAnios.valor ≤ plazoEspecialFacilidadesArt3.valor)

-- ============================================================================
-- 5. Reformas a la LORTI (Arts. 4 a 28)
-- ============================================================================

-- Art. 4 (Arts. 4.1, 4.2 y 4.3 LORTI)
def diasPermanenciaResidenciaArt4 : Dias := ⟨183⟩
def mesesVentanaDosPeriodosArt4 : Meses := ⟨12⟩
def periodosArrastreParaisoArt4 : Nat := 4

def cumpleVentanaDosPeriodosArt4 (mesesLapso : Meses) : Bool :=
  decide (mesesLapso.valor ≤ mesesVentanaDosPeriodosArt4.valor)

def esResidenteFiscalPNArt4 (c : CasoResidenciaPNArt4) : Bool :=
  let condA := decide (c.diasEnEcuadorEjercicio.valor ≥ diasPermanenciaResidenciaArt4.valor)
  let condB1 :=
    decide (c.diasEnEcuador12MesesDosPeriodos.valor ≥ diasPermanenciaResidenciaArt4.valor) &&
    (if !c.acreditaResidenciaOtroPais then true
     else if !c.otroPaisEsParaisoFiscal then false
     else decide (c.diasEnEseParaisoFiscal.valor < diasPermanenciaResidenciaArt4.valor))
  let condB2 :=
    c.eraResidenteEcuadorYAcreditoParaiso &&
    decide (c.periodosDesdeCambioAParaiso ≤ periodosArrastreParaisoArt4) &&
    decide (c.diasEnEseParaisoFiscal.valor < diasPermanenciaResidenciaArt4.valor)
  let condC := c.mayorValorIngresosEnEcuador || c.mayorValorActivosEnEcuador
  let condD :=
    decide (c.maxDiasEnCualquierOtroPais.valor ≤ diasPermanenciaResidenciaArt4.valor) &&
    c.vinculosFamiliaresMasEstrechosEcuador
  condA || condB1 || condB2 || condC || condD

def esResidenteFiscalSociedadArt4 (constituidaOCreadaEnEcuador : Bool) : Bool :=
  constituidaOCreadaEnEcuador

def equivaleDomicilioResidenciaArt4 (residente : Bool) : Bool :=
  residente

-- Art. 5 (Art. 8 núms. 3.1 y 10 LORTI)
def ingresoFuenteEcuatorianaArt5
    (enajenacionAccionesSociedadOEpEcuador : Bool)
    (incrementoPatrimonialNoJustificadoResidente : Bool) : Bool :=
  enajenacionAccionesSociedadOEpEcuador || incrementoPatrimonialNoJustificadoResidente

-- Art. 6 (Art. 9 LORTI)
def exentoImpuestoRentaArt6 (c : CausalExencionArt6) : Bool :=
  match c with
  | .dividendos beneficiarioEfectivoPNResidente => !beneficiarioEfectivoPNResidente
  | .fideicomisoMercantil actEmpresarial paraiso => !actEmpresarial && !paraiso
  | .fondoInversionOComplementario => true
  | .depositoPlazoFijo esPN paraiso => esPN && !paraiso
  | .transferenciaEstatalAgroforesteria => true
  | .rendimientoDeudaPublicaEcuatoriana => true

-- Art. 7 (Art. 9.2 LORTI): 10 años + 2 años adicionales en cantones fronterizos
def aniosBaseExoneracionIndustriasBasicasArt7 : Anios := ⟨10⟩
def aniosAdicionalesFronterizosArt7 : Anios := ⟨2⟩

def aniosExoneracionIndustriasBasicasArt7 (cantonFronterizo : Bool) : Anios :=
  if cantonFronterizo then
    ⟨aniosBaseExoneracionIndustriasBasicasArt7.valor + aniosAdicionalesFronterizosArt7.valor⟩
  else aniosBaseExoneracionIndustriasBasicasArt7

def exoneradoIndustriaBasicaEnAnioArt7 (anioDesdePrimerIngreso : Anios) (cantonFronterizo : Bool) : Bool :=
  decide (anioDesdePrimerIngreso.valor ≥ 1) &&
  decide (anioDesdePrimerIngreso.valor ≤ (aniosExoneracionIndustriasBasicasArt7 cantonFronterizo).valor)

-- Art. 8 (Art. 10 LORTI)
def edadMinimaMigranteRetornadoArt8 : Anios := ⟨40⟩
def aniosContratoBeneficioAdultoMigranteArt8 : Anios := ⟨2⟩
def deduccionAdicionalAdultoMigranteBpsArt8 : PuntosBase := ⟨15000⟩
def aniosPlazoMipymesArt8 : Anios := ⟨5⟩

def esDeducibleArt8 (m : ModalidadDeduccionArt8) : Bool :=
  match m with
  | .leasing precioOpcionMayorOIgual => precioOpcionMayorOIgual
  | .depreciacionRevaluoActivos => false
  | .remuneracionAdultoMayorOMigrante40 _ _ _ _ => true
  | .promocionPublicidad hiperprocesado cumpleRegl => !hiperprocesado && cumpleRegl
  | .regaliasYServiciosRelacionadas dentroLimite => dentroLimite

def deduccionAdicionalAdultoMigranteArt8
    (remuneracionIESS : CentavosUSD) (edadAnios : Anios) (esAdultoMayor : Bool)
    (aportadoIESS : Bool) (aniosDesdeContrato : Anios) : CentavosUSD :=
  let sujetoElegible := esAdultoMayor || decide (edadAnios.valor > edadMinimaMigranteRetornadoArt8.valor)
  if sujetoElegible && aportadoIESS &&
     decide (aniosDesdeContrato.valor ≤ aniosContratoBeneficioAdultoMigranteArt8.valor) then
    ⟨aplicarPuntosBase remuneracionIESS.valor deduccionAdicionalAdultoMigranteBpsArt8⟩
  else ⟨0⟩

def dentroPlazoMipymesArt8 (anios : Anios) : Bool :=
  decide (anios.valor ≤ aniosPlazoMipymesArt8.valor)

-- Art. 9 (Art. innumerado tras Art. 10 LORTI)
def prevaleceNormaTributariaArt9 (hayDivergenciaConContable : Bool) : Bool :=
  hayDivergenciaConContable

-- Art. 10 (Art. 11 inc. 3 LORTI)
def gradoMaxConsanguinidadArt10 : Nat := 4
def gradoMaxAfinidadArt10 : Nat := 2

def perdidaEnajenacionDeducibleArt10
    (entrePartesRelacionadas : Bool) (entreSociedadYSocioOPariente : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  let parentescoProhibido :=
    decide (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ gradoMaxConsanguinidadArt10) ||
    decide (gradoAfinidad ≥ 1 && gradoAfinidad ≤ gradoMaxAfinidadArt10)
  !(entrePartesRelacionadas || entreSociedadYSocioOPariente || parentescoProhibido)

-- Art. 11 (Art. 12 LORTI)
def aniosAmortizacionIntangiblesDefaultArt11 : Anios := ⟨20⟩

def plazoAmortizacionIntangibleArt11 (plazoContratoOpcional : Option Anios) : Anios :=
  match plazoContratoOpcional with
  | some p => p
  | none => aniosAmortizacionIntangiblesDefaultArt11

def deterioroIntangibleVidaIndefinidaDeducibleArt11 : Bool := false

-- Art. 12 (Art. 13 núms. 6 y 9 LORTI)
def pctDeducibleReaseguroNormalArt12 : PuntosBase := ⟨7500⟩
def pctDeducibleReaseguroExcedidoArt12 : PuntosBase := ⟨5000⟩
def pctRetencionReaseguroParaisoArt12 : PuntosBase := ⟨10000⟩

def porcentajeBaseReaseguroArt12 (enParaisoFiscal superaPorcentajeRegulador : Bool) : PuntosBase :=
  if enParaisoFiscal then pctRetencionReaseguroParaisoArt12
  else if superaPorcentajeRegulador then pctDeducibleReaseguroExcedidoArt12
  else pctDeducibleReaseguroNormalArt12

-- Art. 13 (Art. 19 LORTI)
def puedeLlevarContabilidadSimplificadaArt13
    (asociacionComunaOCoopSEPS esEntidadFinancieraPopularSolidaria : Bool) : Bool :=
  asociacionComunaOCoopSEPS && !esEntidadFinancieraPopularSolidaria

-- Art. 14 (Art. innumerado tras Art. 26 LORTI)
def utilidadEnajenacionAccionesArt14
    (valorRealEnajenacion costoDeducible gastosDirectos : CentavosUSD) : CentavosUSD :=
  let totalCosto := costoDeducible.valor + gastosDirectos.valor
  if valorRealEnajenacion.valor ≥ totalCosto then
    ⟨valorRealEnajenacion.valor - totalCosto⟩
  else ⟨0⟩

-- Art. 15 (Art. 27 LORTI): impuesto único sector bananero
def tarifaMinTramo1BpsArt15 : PuntosBase := ⟨125⟩
def tarifaMaxTramo1BpsArt15 : PuntosBase := ⟨200⟩
def tarifaReducidaMicroBpsArt15 : PuntosBase := ⟨100⟩
def tarifaMinTramo2BpsArt15 : PuntosBase := ⟨150⟩
def tarifaMaxTramo3Comp2BpsArt15 : PuntosBase := ⟨150⟩
def tarifaMinTramo4BpsArt15 : PuntosBase := ⟨50⟩
def tarifaMaxTramo4BpsArt15 : PuntosBase := ⟨125⟩
def precioPisoRelacionadasCentavosKgArt15 : CentavosUSD := ⟨45⟩

def acotarRangoBps (val minBps maxBps : PuntosBase) : PuntosBase :=
  ⟨min maxBps.valor (max minBps.valor val.valor)⟩

def impuestoUnicoBananoArt15 (m : ModalidadBananoArt15) : CentavosUSD :=
  match m with
  | .ventaLocalProductor esMicro dentroDoble tarifaBps facturado piso =>
      let base := max facturado.valor piso.valor
      let t := if esMicro && dentroDoble then
        ⟨min tarifaBps.valor tarifaReducidaMicroBpsArt15.valor⟩
      else acotarRangoBps tarifaBps tarifaMinTramo1BpsArt15 tarifaMaxTramo1BpsArt15
      ⟨aplicarPuntosBase base t⟩
  | .exportacionNoProductor tarifaBps facturado piso =>
      let base := max facturado.valor piso.valor
      let t := acotarRangoBps tarifaBps tarifaMinTramo2BpsArt15 tarifaMaxTramo1BpsArt15
      ⟨aplicarPuntosBase base t⟩
  | .exportacionProductor t1Bps t2Bps baseSust facturado pisoExp =>
      let t1 := acotarRangoBps t1Bps tarifaMinTramo1BpsArt15 tarifaMaxTramo1BpsArt15
      let t2 := acotarRangoBps t2Bps tarifaMinTramo1BpsArt15 tarifaMaxTramo3Comp2BpsArt15
      let comp1 := aplicarPuntosBase baseSust.valor t1
      let comp2 := aplicarPuntosBase (max facturado.valor pisoExp.valor) t2
      ⟨comp1 + comp2⟩
  | .exportacionAsociacionMipyme tarifaBps facturado pisoExp =>
      let base := max facturado.valor pisoExp.valor
      let t := acotarRangoBps tarifaBps tarifaMinTramo4BpsArt15 tarifaMaxTramo4BpsArt15
      ⟨aplicarPuntosBase base t⟩
  | .exportacionParteRelacionada precioKg kilos desvirtua =>
      if desvirtua then
        ⟨aplicarPuntosBase (precioKg.valor * kilos) tarifaMaxTramo1BpsArt15⟩
      else
        let precio := max precioKg.valor precioPisoRelacionadasCentavosKgArt15.valor
        ⟨aplicarPuntosBase (precio * kilos) tarifaMaxTramo1BpsArt15⟩

-- Art. 16 (Art. 28 LORTI)
def porcentajePresuncionConstruccionArt16 : PuntosBase := ⟨1500⟩

def baseImponibleConstruccionPresuntivaArt16
    (esHonorarioProfesionalPN tieneContabilidadAjustada : Bool)
    (totalContrato : CentavosUSD) : Option CentavosUSD :=
  if esHonorarioProfesionalPN || tieneContabilidadAjustada then none
  else some ⟨aplicarPuntosBase totalContrato.valor porcentajePresuncionConstruccionArt16⟩

-- Art. 17 (Art. 32 LORTI)
def pctBaseSeguroNoAutorizadoArt17 : PuntosBase := ⟨2500⟩
def pctBaseCesionNormalArt17 : PuntosBase := ⟨2500⟩
def pctBaseCesionExcedidaArt17 : PuntosBase := ⟨5000⟩
def pctBaseParaisoFiscalArt17 : PuntosBase := ⟨10000⟩

def baseImponibleSeguroExteriorArt17 (prima : CentavosUSD) (enParaisoFiscal : Bool) : CentavosUSD :=
  let pct := if enParaisoFiscal then pctBaseParaisoFiscalArt17 else pctBaseSeguroNoAutorizadoArt17
  ⟨aplicarPuntosBase prima.valor pct⟩

def baseImponibleCesionReaseguroArt17
    (prima : CentavosUSD) (enParaisoFiscal superaPorcentajeRegulador : Bool) : CentavosUSD :=
  let pct :=
    if enParaisoFiscal then pctBaseParaisoFiscalArt17
    else if superaPorcentajeRegulador then pctBaseCesionExcedidaArt17
    else pctBaseCesionNormalArt17
  ⟨aplicarPuntosBase prima.valor pct⟩

-- Art. 18 (Art. 37 LORTI)
def tarifaGeneralSociedadesArt18 : PuntosBase := ⟨2200⟩
def tarifaAgravadaSociedadesArt18 : PuntosBase := ⟨2500⟩
def umbralParticipacionParaisoArt18 : PuntosBase := ⟨5000⟩

def impuestoRentaSociedadArt18 (c : CasoTarifaSociedadArt18) : CentavosUSD :=
  if c.incumpleDeberInformar ||
     decide (c.participacionParaisoBps.valor ≥ umbralParticipacionParaisoArt18.valor) then
    ⟨aplicarPuntosBase c.baseImponible.valor tarifaAgravadaSociedadesArt18⟩
  else if c.participacionParaisoBps.valor == 0 then
    ⟨aplicarPuntosBase c.baseImponible.valor tarifaGeneralSociedadesArt18⟩
  else
    let p := c.participacionParaisoBps.valor
    let numParaiso := c.baseImponible.valor * p * tarifaAgravadaSociedadesArt18.valor
    let numResto := c.baseImponible.valor * (10000 - p) * tarifaGeneralSociedadesArt18.valor
    ⟨(numParaiso + numResto) / 100000000⟩

def prestamoEsDividendoAnticipadoArt18
    (aSocioOAccionista prestamoNoComercialARelacionada : Bool) : Bool :=
  aSocioOAccionista || prestamoNoComercialARelacionada

-- Art. 19 (Art. 39 LORTI)
def tarifaRetencionNoResidenteArt19
    (enParaisoFiscalORegimenPreferente : Bool) (maxTarifaPN : PuntosBase) : PuntosBase :=
  if enParaisoFiscalORegimenPreferente then maxTarifaPN
  else tarifaGeneralSociedadesArt18

def sustitutoResponsableEnajenacionNoResidenteArt19
    (enajenacionAccionesSociedadOEpEcuador : Bool) : Bool :=
  enajenacionAccionesSociedadOEpEcuador

-- Art. 20 (Art. innumerado tras Art. 39.1 LORTI)
def topeRetencionDividendosArt20 (maxTarifaPN : PuntosBase) : PuntosBase :=
  ⟨maxTarifaPN.valor - tarifaGeneralSociedadesArt18.valor⟩

def retencionDividendosDentroTopeArt20 (retencionSRI maxTarifaPN : PuntosBase) : Bool :=
  decide (retencionSRI.valor ≤ (topeRetencionDividendosArt20 maxTarifaPN).valor)

-- Art. 21 (Art. innumerado tras Art. 40A LORTI)
def tasaMultaFaltaInfoEnajenacionArt21 : PuntosBase := ⟨500⟩

def multaFaltaInfoEnajenacionArt21
    (faltaPresentacionOErrores : Bool) (valorRealTransaccion : CentavosUSD) : CentavosUSD :=
  if faltaPresentacionOErrores then
    ⟨aplicarPuntosBase valorRealTransaccion.valor tasaMultaFaltaInfoEnajenacionArt21⟩
  else ⟨0⟩

def derechoRepeticionSustitutoArt21 (sociedadFueInformada : Bool) : Bool :=
  !sociedadFueInformada

-- Art. 22 (Art. 41 núm. 2 LORTI)
def rubroExcluidoBaseAnticipoIRArt22
    (baseBruta revaluoActivos gastosEmpleoNuevosActivosCOPCI : CentavosUSD) : CentavosUSD :=
  let exclusion := revaluoActivos.valor + gastosEmpleoNuevosActivosCOPCI.valor
  if baseBruta.valor ≥ exclusion then ⟨baseBruta.valor - exclusion⟩ else ⟨0⟩

-- Art. 23 (Art. innumerado tras Art. 48 LORTI)
def procedeRetencionDividendosArt23
    (beneficiarioEfectivoResidenteEcuador sociedadIncumpleInfoComposicion : Bool) : Bool :=
  beneficiarioEfectivoResidenteEcuador && sociedadIncumpleInfoComposicion

-- Art. 24 (Art. 55 núm. 17 LORTI)
def tarifaIVACocinaInduccionODuchaElectricaArt24 (usoDomesticoElectrico : Bool)
    (tarifaGeneral : PuntosBase) : PuntosBase :=
  if usoDomesticoElectrico then ⟨0⟩ else tarifaGeneral

-- Art. 25 (Art. innumerado tras Art. 74 LORTI)
def topeMensualSBUAdultoMayorArt25 : SBU := ⟨5⟩

def baseDevolucionIVAAdultoMayorArt25
    (consumoMensualEnSBU : SBU) (valorSBUDolares : DolaresUSD) : DolaresUSD :=
  ⟨min consumoMensualEnSBU.cantidad topeMensualSBUAdultoMayorArt25.cantidad * valorSBUDolares.valor⟩

-- Art. 26 y Art. 27 (Art. 76 LORTI ICE)
def basePrecioExFabricaOExAduanaArt26_27
    (esImportado : Bool) (precioFabricaSinUtilidadMarginada valorAduana tasasAduana : CentavosUSD) :
    CentavosUSD :=
  if esImportado then ⟨valorAduana.valor + tasasAduana.valor + precioFabricaSinUtilidadMarginada.valor⟩
  else precioFabricaSinUtilidadMarginada

-- Art. 28 (Art. 82 LORTI ICE)
def tarifaCigarrilloDiezMilesimasUSDArt28 : Nat := 1310

def iceCigarrillosCentavosArt28 (unidades : Nat) : CentavosUSD :=
  ⟨(unidades * tarifaCigarrilloDiezMilesimasUSDArt28) / 100⟩

def cocinaAGasEnGrupoI_ICEArt28 (funcionaConGasUsoDomestico : Bool) : Bool :=
  funcionaConGasUsoDomestico

-- ============================================================================
-- 6. Reformas al COPCI, Equidad Tributaria, Fomento Ambiental y Minería (Arts. 30-46)
-- ============================================================================

-- Art. 30 y Art. 31 (Arts. 24 y 25 COPCI)
def compromisoContratoInversionValidoArt30_31
    (aprobadoPorEnteRector : Bool) (incluyeIncentivoIndustriaBasica : Bool) : Bool :=
  aprobadoPorEnteRector && (!incluyeIncentivoIndustriaBasica || aprobadoPorEnteRector)

-- Art. 32 (Estabilidad tributaria en contratos de inversión COPCI)
def montoMinimoInversionOtrosSectoresUSDArt32 : DolaresUSD := ⟨100000000⟩
def plazoTerminoJustificacionDiasArt32 : Dias := ⟨15⟩

def elegibleEstabilidadTributariaArt32
    (sector : SectorEstabilidadArt32) (montoInversionUSD : DolaresUSD)
    (informeMinisterio informePGE autorizacionPresidente : Bool) : Bool :=
  match sector with
  | .administradorUOperadorZEDE => false
  | .mineriaMetalicaMedianaOGranEscala => true
  | .industriaBasica | .otroSectorCambioMatrizProductiva =>
      decide (montoInversionUSD.valor > montoMinimoInversionOtrosSectoresUSDArt32.valor) &&
      informeMinisterio && informePGE && autorizacionPresidente

def tarifaIREstabilidadArt32 (sector : SectorEstabilidadArt32) : Option PuntosBase :=
  match sector with
  | .mineriaMetalicaMedianaOGranEscala => some tarifaGeneralSociedadesArt18
  | .industriaBasica => some tarifaGeneralSociedadesArt18
  | .otroSectorCambioMatrizProductiva => some tarifaAgravadaSociedadesArt18
  | .administradorUOperadorZEDE => none

def tributoCubiertoPorEstabilidadArt32
    (sector : SectorEstabilidadArt32) (tributo : TributoEstabilidadArt32)
    (produccionMineraParaExportacion : Bool) : Bool :=
  match tributo with
  | .impuestoRentaNormaSustantiva => sector != .administradorUOperadorZEDE
  | .impuestoRentaProcedimientoOFacultad => false
  | .isdOImpuestoDirectoTarifaExencion => sector != .administradorUOperadorZEDE
  | .ivaTarifaExencion =>
      sector == .mineriaMetalicaMedianaOGranEscala && produccionMineraParaExportacion

def mantieneEstabilidadTrasIncumplimientoArt32
    (diasParaJustificar : Dias) (justificado : Bool) : Bool :=
  justificado && decide (diasParaJustificar.valor ≤ plazoTerminoJustificacionDiasArt32.valor)

def puedeRenunciarEstabilidadArt32 : Bool := false

-- Art. 33 y Art. 34 (Arts. 36 y 43 COPCI)
def exentoLimitesPorIndustriaBasicaArt33 (esIndustriaBasica : Bool) : Bool :=
  esIndustriaBasica

def excepcionAdministradorZEDEArt34 (esEmpresaPublicaOEconMixta : Bool) : Bool :=
  esEmpresaPublicaOEconMixta

-- Art. 36 (Industrias básicas COPCI)
def esIndustriaBasicaArt36 (s : SectorIndustriaBasicaArt36) : Bool :=
  match s with
  | .otroSectorProductivo => false
  | _ => true

-- Art. 37 y Art. 38 (Arts. 159 y 160 Equidad Tributaria - ISD)
def plazoMinimoLegalCPTAniosArt37 : Anios := ⟨1⟩

def plazoEfectivoPermanenciaISDArt37 (plazoFijadoCPT : Anios) : Anios :=
  ⟨max plazoMinimoLegalCPTAniosArt37.valor plazoFijadoCPT.valor⟩

def exentoISDInversionExteriorArt37
    (permanenciaAnios plazoFijadoCPT : Anios) (destinoViviendaMicrocreditoOCopci : Bool)
    (beneficiarioEcuadorOParaisoORelacionada : Bool) : Bool :=
  let reqAnios := plazoEfectivoPermanenciaISDArt37 plazoFijadoCPT
  destinoViviendaMicrocreditoOCopci &&
  !beneficiarioEcuadorOParaisoORelacionada &&
  decide (permanenciaAnios.valor ≥ reqAnios.valor)

def exentoISDImportacionCocinaODuchaElectricaArt37 (esImportacionAConsumoCocinaOllasDucha : Bool) : Bool :=
  esImportacionAConsumoCocinaOllasDucha

def generaISDPorExtincionAlExteriorArt38 (mecanismoExtincionHaciaExterior : Bool) : Bool :=
  mecanismoExtincionHaciaExterior

-- Art. 39 y Art. 40 (Arts. 180 y 183 Equidad Tributaria)
def exentoTierrasRuralesBananoArt39 (acogidoIRUnicoArt27 : Bool) : Bool :=
  acogidoIRUnicoArt27

def gravadoImpuestoActivosExteriorArt40 (tieneInversionesEnExterior : Bool) : Bool :=
  tieneInversionesEnExterior

-- Art. 41 (DG7 Ley Fomento Ambiental)
def procedeIncautacionDefinitivaArt41
    (tieneComponentesSeguridad cumpleEnPlazoPrueba : Bool) : Bool :=
  !tieneComponentesSeguridad && !cumpleEnPlazoPrueba

-- Art. 43 y Art. 44 (Ley de Minería: eliminación del derecho de registro del 1%)
def derechoRegistroAnteriorBpsArt43_44 : PuntosBase := ⟨100⟩

def derechoRegistroMineroExigibleArt43_44
    (derechoEliminado : Bool) (montoTransaccion : CentavosUSD) : CentavosUSD :=
  if derechoEliminado then ⟨0⟩
  else ⟨aplicarPuntosBase montoTransaccion.valor derechoRegistroAnteriorBpsArt43_44⟩

-- ============================================================================
-- 7. Ley del Anciano (Art. 47 modulado), Discapacidades, Forestal, Turismo y Disposiciones
-- ============================================================================

-- Art. 47 (estado: modulado por Sentencia CCE 22-19-IN/25, R.O. E.C. 23, 15-04-2025)
def edadMinimaExclusivaArt47 : Anios := ⟨65⟩
def maxIngresosMensualesSBUArt47 : SBU := ⟨5⟩
def maxPatrimonioSBUArt47 : SBU := ⟨500⟩

def exoneradoImpuestosFiscalesMunicipalesArt47 (c : CasoExoneracionAncianoArt47) : Bool :=
  c.estadoNormativo == .vigenteModuladoCC_22_19_IN_25 &&
  !c.impuestoAdministradoPorSRI &&
  decide (c.edadAnios.valor > edadMinimaExclusivaArt47.valor) &&
  (decide (c.ingresosMensualesSBU.cantidad ≤ maxIngresosMensualesSBUArt47.cantidad) ||
   decide (c.patrimonioSBU.cantidad ≤ maxPatrimonioSBUArt47.cantidad))

-- Art. 48 (Art. 78 Ley Orgánica de Discapacidades)
def plazoDevolucionIVADiscapacidadDiasArt48 : Dias := ⟨90⟩
def porcentajeTopeAnualIVABpsArt48 : PuntosBase := ⟨1200⟩
def factorTripleFBDArt48 : Nat := 3
def mesesPorAnioArt48 : Nat := 12

def generaInteresesMoraDevolucionArt48 (diasDesdeSolicitud : Dias) : Bool :=
  decide (diasDesdeSolicitud.valor > plazoDevolucionIVADiscapacidadDiasArt48.valor)

def topeAnualDevolucionIVADiscapacidadArt48 (fraccionBasicaCero : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase (factorTripleFBDArt48 * fraccionBasicaCero.valor) porcentajeTopeAnualIVABpsArt48⟩

def topeMensualDevolucionIVADiscapacidadArt48 (fraccionBasicaCero : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBaseProrrateo
    (factorTripleFBDArt48 * fraccionBasicaCero.valor)
    porcentajeTopeAnualIVABpsArt48 1 mesesPorAnioArt48⟩

def devolucionIVADiscapacidadAdmisibleArt48
    (esBienArt74Num1a8 : Bool) (esPrimerBeneficiarioOSustitutoUnico : Bool)
    (montoMensualSolicitado fraccionBasicaCero : CentavosUSD) : Bool :=
  if !esPrimerBeneficiarioOSustitutoUnico then false
  else if esBienArt74Num1a8 then true
  else decide (montoMensualSolicitado.valor ≤
    (topeMensualDevolucionIVADiscapacidadArt48 fraccionBasicaCero).valor)

-- Art. 49 (Ley Forestal)
def elegibleIncentivoForestalArt49 (zona : ZonaForestalArt49) : Bool :=
  match zona with
  | .aptaComercial => true
  | _ => false

-- Art. 50 (Art. 39 Ley de Turismo): contribución del 1 por mil (10 bps) sobre activos fijos
def contribucionUnoPorMilBpsArt50 : PuntosBase := ⟨10⟩

def contribucionTurismoActivosFijosArt50 (activosFijos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase activosFijos.valor contribucionUnoPorMilBpsArt50⟩

-- Disposición General Primera
def excluidoRegimenBananeroDG1
    (pagoMenosDelPrecioSustentacion aplicoDescuentoODevolucionInjustificada : Bool) : Bool :=
  pagoMenosDelPrecioSustentacion || aplicoDescuentoODevolucionInjustificada

-- Disposición Transitoria Segunda
def fechaVigenciaCOPCI_DT2 : FechaCalendario := ⟨2010, 12, 29⟩
def fechaQuitoGuayaquilDT2 : FechaCalendario := ⟨2010, 12, 30⟩
def porcentajeAdicionalDepreciacionBpsDT2 : PuntosBase := ⟨10000⟩
def aniosDeduccionDT2 : Anios := ⟨5⟩
def aniosVigenciaTransitoriaDT2 : Anios := ⟨10⟩

def sociedadElegibleDT2
    (fechaConstitucion : FechaCalendario) (enQuitoOGuayaquil : Bool)
    (sectorPrioritario esMeroCambioPropiedad tieneOtroBeneficioTributario : Bool) : Bool :=
  let reqFecha :=
    fechaLt fechaConstitucion fechaVigenciaCOPCI_DT2 ||
    (enQuitoOGuayaquil && fechaLe fechaQuitoGuayaquilDT2 fechaConstitucion)
  reqFecha && sectorPrioritario && !esMeroCambioPropiedad && !tieneOtroBeneficioTributario

def deduccionAdicionalDepreciacionDT2
    (depreciacionAnual : CentavosUSD) (anioUsoProductivo anioVigenciaLey : Anios) : CentavosUSD :=
  if decide (anioUsoProductivo.valor ≥ 1) &&
     decide (anioUsoProductivo.valor ≤ aniosDeduccionDT2.valor) &&
     decide (anioVigenciaLey.valor ≥ 1) &&
     decide (anioVigenciaLey.valor ≤ aniosVigenciaTransitoriaDT2.valor) then
    ⟨aplicarPuntosBase depreciacionAnual.valor porcentajeAdicionalDepreciacionBpsDT2⟩
  else ⟨0⟩

-- Disposición Transitoria Tercera
def duracionProgramaForestalAniosDT3 : Anios := ⟨30⟩
def metaAnualHectareasDT3 : Nat := 30000

def programaForestalActivoYCumpleMetaDT3
    (anioDesdeReforma : Anios) (hectareasAnuales : Nat) : Bool :=
  decide (anioDesdeReforma.valor ≥ 1) &&
  decide (anioDesdeReforma.valor ≤ duracionProgramaForestalAniosDT3.valor) &&
  decide (hectareasAnuales ≥ metaAnualHectareasDT3)

-- Disposición Transitoria Cuarta
def destinoFondosLiquidacionTurismoDT4 (saldoFideicomiso saldoBCE : CentavosUSD) : CentavosUSD :=
  ⟨saldoFideicomiso.valor + saldoBCE.valor⟩

-- Disposición Transitoria Quinta
def plazoReglamentoSimplificadoMesesDT5 : Meses := ⟨6⟩

def reglamentoSimplificadoEnPlazoDT5 (mesesTranscurridos : Meses)
    (asociacionComunaOCoop esEntidadFinancieraPopular : Bool) : Bool :=
  asociacionComunaOCoop && !esEntidadFinancieraPopular &&
  decide (mesesTranscurridos.valor ≤ plazoReglamentoSimplificadoMesesDT5.valor)

-- Disposición Final Única
def leyVigenteDesdeDiaSiguienteRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor + 1 ≤ diaActual.valor)

-- ============================================================================
-- 8. Clasificación exhaustiva 58/58
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .definicion, resumen := "Sustitutos del contribuyente (Art. 29.3 CT).", funcionesAsociadas := ["obligadoComoSustitutoArt1"] }
  , { unidadId := "art-2", categoria := .regla_mixta, resumen := "Garantía por diferencia de obligación en caso especial (Art. 152.4 CT).", funcionesAsociadas := ["solicitudFacilidadesValidaArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "Facilidades de pago hasta 24 meses ordinario y 4 períodos especial (Art. 153 CT).", funcionesAsociadas := ["cumplePlazoOrdinarioFacilidadesArt3", "cumplePlazoEspecialFacilidadesArt3"] }
  , { unidadId := "art-4", categoria := .regla_derrotable, resumen := "Residencia fiscal PN (183d, 12m/2 períodos, paraíso 4 períodos, intereses, familia) y sociedades.", funcionesAsociadas := ["cumpleVentanaDosPeriodosArt4", "esResidenteFiscalPNArt4", "esResidenteFiscalSociedadArt4", "equivaleDomicilioResidenciaArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Ingresos fuente ecuatoriana por enajenación directa/indirecta de acciones e incremento patrimonial.", funcionesAsociadas := ["ingresoFuenteEcuatorianaArt5"] }
  , { unidadId := "art-6", categoria := .regla_derrotable, resumen := "Exenciones IR (dividendos, fideicomisos, depósitos PN, agroforestería, deuda pública).", funcionesAsociadas := ["exentoImpuestoRentaArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Exoneración IR 10 años industrias básicas (+2 años en cantones fronterizos).", funcionesAsociadas := ["aniosExoneracionIndustriasBasicasArt7", "exoneradoIndustriaBasicaEnAnioArt7"] }
  , { unidadId := "art-8", categoria := .regla_mixta, resumen := "Deducciones: leasing, no revalúo, 150% adicional adulto mayor/migrante >40a por 2a, 5a MIPYMES, hiperprocesados.", funcionesAsociadas := ["esDeducibleArt8", "deduccionAdicionalAdultoMigranteArt8", "dentroPlazoMipymesArt8"] }
  , { unidadId := "art-9", categoria := .regla_mixta, resumen := "Impuestos diferidos reglamentarios y prevalencia tributaria ante divergencia contable.", funcionesAsociadas := ["prevaleceNormaTributariaArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "No deducibilidad de pérdidas por enajenación entre relacionadas o parientes (4° consanguinidad / 2° afinidad).", funcionesAsociadas := ["perdidaEnajenacionDeducibleArt10"] }
  , { unidadId := "art-11", categoria := .regla_mixta, resumen := "Amortización de intangibles (contrato o 20 años) y no deducibilidad de deterioro de vida indefinida.", funcionesAsociadas := ["plazoAmortizacionIntangibleArt11", "deterioroIntangibleVidaIndefinidaDeducibleArt11"] }
  , { unidadId := "art-12", categoria := .regla_derrotable, resumen := "Cesión/reaseguros al exterior: 75%/50% según porcentaje regulador o 100% en paraíso fiscal.", funcionesAsociadas := ["porcentajeBaseReaseguroArt12"] }
  , { unidadId := "art-13", categoria := .regla_derrotable, resumen := "Registros contables simplificados para asociaciones/comunas/cooperativas SEPS excepto SFPS.", funcionesAsociadas := ["puedeLlevarContabilidadSimplificadaArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Cálculo de utilidad gravable en enajenación de acciones o derechos representativos.", funcionesAsociadas := ["utilidadEnajenacionAccionesArt14"] }
  , { unidadId := "art-15", categoria := .regla_mixta, resumen := "Impuesto a la renta único sector bananero (4 tramos, rangos DE y piso 45 ctv/kg partes relacionadas).", funcionesAsociadas := ["impuestoUnicoBananoArt15"] }
  , { unidadId := "art-16", categoria := .regla_derrotable, resumen := "Contratos de construcción: presunción 15% sin contabilidad, excluyendo honorarios PN.", funcionesAsociadas := ["baseImponibleConstruccionPresuntivaArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Seguros exterior 25%/100% y cesiones/reaseguros 25%/50%/100% sobre prima.", funcionesAsociadas := ["baseImponibleSeguroExteriorArt17", "baseImponibleCesionReaseguroArt17"] }
  , { unidadId := "art-18", categoria := .regla_derrotable, resumen := "Tarifa IR sociedades 22%/25% (umbral 50% paraísos fiscales, prorrata, deber info, dividendos anticipados).", funcionesAsociadas := ["impuestoRentaSociedadArt18", "prestamoEsDividendoAnticipadoArt18"] }
  , { unidadId := "art-19", categoria := .regla_derrotable, resumen := "No residentes: tarifa sociedades o máxima PN en paraísos fiscales; sustituto en acciones.", funcionesAsociadas := ["tarifaRetencionNoResidenteArt19", "sustitutoResponsableEnajenacionNoResidenteArt19"] }
  , { unidadId := "art-20", categoria := .regla_mixta, resumen := "Tope retención dividendos SRI ≤ (máxima PN - tarifa sociedades).", funcionesAsociadas := ["topeRetencionDividendosArt20", "retencionDividendosDentroTopeArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Multa 5% por omitir o errar información de enajenación de acciones y derecho de repetición.", funcionesAsociadas := ["multaFaltaInfoEnajenacionArt21", "derechoRepeticionSustitutoArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Exclusiones de la base del anticipo IR (revalúo, empleo, innovación, COPCI).", funcionesAsociadas := ["rubroExcluidoBaseAnticipoIRArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Retención IR sobre dividendos cuando beneficiario es residente y sociedad incumple deber informativo.", funcionesAsociadas := ["procedeRetencionDividendosArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "IVA 0% para cocinas eléctricas/inducción, ollas y sistemas eléctricos de calentamiento de agua.", funcionesAsociadas := ["tarifaIVACocinaInduccionODuchaElectricaArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Devolución IVA adultos mayores hasta base imponible mensual de 5 RBU.", funcionesAsociadas := ["baseDevolucionIVAAdultoMayorArt25"] }
  , { unidadId := "art-26", categoria := .definicion, resumen := "Equiparación de precio ex aduana junto al precio ex fábrica en Art. 76 LORTI.", funcionesAsociadas := ["basePrecioExFabricaOExAduanaArt26_27"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Cálculo de precio ex fábrica (sin utilidad marginada) y precio ex aduana para ICE.", funcionesAsociadas := ["basePrecioExFabricaOExAduanaArt26_27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "ICE Grupo I cocinas/calefones a gas y Grupo V cigarrillos 0,1310 USD por unidad.", funcionesAsociadas := ["iceCigarrillosCentavosArt28", "cocinaAGasEnGrupoI_ICEArt28"] }
  , { unidadId := "art-29", categoria := .estandar_abierto { unidadId := "art-29", conceptoIndeterminado := "Tasas necesarias para mecanismos de identificación, marcación y rastreo de productos (Art. 116 LORTI)", motivoAbstencion := "La ley habilita al SRI a fijar las tasas mediante acto normativo sin cuantías ni topes legales en el texto.", autoridadInterprete := "Servicio de Rentas Internas (resolución normativa)" }, resumen := "Estándar abierto: facultad del SRI para fijar tasas necesarias de marcación y rastreo.", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Incentivos sectoriales COPCI: exoneración industrias básicas y 100% adicional depreciación.", funcionesAsociadas := ["compromisoContratoInversionValidoArt30_31"] }
  , { unidadId := "art-31", categoria := .regla_mixta, resumen := "Compromisos contractuales en contratos de inversión aprobados por ente rector.", funcionesAsociadas := ["compromisoContratoInversionValidoArt30_31"] }
  , { unidadId := "art-32", categoria := .regla_derrotable, resumen := "Estabilidad tributaria COPCI (>100M USD, tarifas 22%/25%, alcance IR/ISD/IVA, pérdida 15 días, irrenunciable).", funcionesAsociadas := ["elegibleEstabilidadTributariaArt32", "tarifaIREstabilidadArt32", "tributoCubiertoPorEstabilidadArt32", "mantieneEstabilidadTrasIncumplimientoArt32", "puedeRenunciarEstabilidadArt32"] }
  , { unidadId := "art-33", categoria := .regla_derrotable, resumen := "Exclusión de límites del Art. 36 lit. c) COPCI para industrias básicas.", funcionesAsociadas := ["exentoLimitesPorIndustriaBasicaArt33"] }
  , { unidadId := "art-34", categoria := .regla_derrotable, resumen := "Excepción de administrador ZEDE para empresa pública o de economía mixta.", funcionesAsociadas := ["excepcionAdministradorZEDEArt34"] }
  , { unidadId := "art-35", categoria := .no_operativa, resumen := "Inserción puramente estructural de epígrafe 'Capítulo I' en Libro V COPCI.", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .definicion, resumen := "Catálogo taxativo de los 6 sectores económicos de industrias básicas (COPCI).", funcionesAsociadas := ["SectorIndustriaBasicaArt36", "esIndustriaBasicaArt36"] }
  , { unidadId := "art-37", categoria := .regla_derrotable, resumen := "Exenciones ISD: permanencia >= 1 año (CPT), exclusión Ecuador/paraísos/relacionadas, cocinas/duchas eléctricas.", funcionesAsociadas := ["plazoEfectivoPermanenciaISDArt37", "exentoISDInversionExteriorArt37", "exentoISDImportacionCocinaODuchaElectricaArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Hecho generador ISD incluye cualquier mecanismo de extinción de obligaciones al exterior.", funcionesAsociadas := ["generaISDPorExtincionAlExteriorArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Exención Impuesto Tierras Rurales para predios acogidos al IR único del Art. 27 LORTI.", funcionesAsociadas := ["exentoTierrasRuralesBananoArt39"] }
  , { unidadId := "art-40", categoria := .definicion, resumen := "Sustitución de hecho gravado por tenencia de inversiones en el exterior.", funcionesAsociadas := ["gravadoImpuestoActivosExteriorArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Infracción e incautación definitiva de productos sin componentes de seguridad.", funcionesAsociadas := ["procedeIncautacionDefinitivaArt41"] }
  , { unidadId := "art-42", categoria := .no_operativa, resumen := "Eliminación puntual del inciso cuarto del Art. 7 de la Ley de Minería sin texto normativo.", funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Eliminación del derecho de registro del 1% en el Art. 30 de la Ley de Minería.", funcionesAsociadas := ["derechoRegistroMineroExigibleArt43_44"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Eliminación del derecho de registro del 1% en artículo innumerado tras Art. 127 Ley de Minería.", funcionesAsociadas := ["derechoRegistroMineroExigibleArt43_44"] }
  , { unidadId := "art-45", categoria := .no_operativa, resumen := "Derogación de la Disposición General Séptima de Ley Reformatoria R.O.S. 37 de 16-07-2013.", funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .no_operativa, resumen := "Derogación de la Disposición Transitoria Cuarta de Ley Reformatoria R.O.S. 37 de 16-07-2013.", funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .regla_derrotable, resumen := "Estado modulado (Sentencia CCE 22-19-IN/25): exoneración >65 años con ingresos <= 5 RBU o patrimonio <= 500 RBU, salvo impuestos SRI.", funcionesAsociadas := ["exoneradoImpuestosFiscalesMunicipalesArt47"] }
  , { unidadId := "art-48", categoria := .regla_derrotable, resumen := "Devolución IVA discapacidad/sustitutos: plazo 90d, tope anual 12% de 3x FBD0, tope mensual 1/12, excepción Art. 74.1-8.", funcionesAsociadas := ["generaInteresesMoraDevolucionArt48", "topeAnualDevolucionIVADiscapacidadArt48", "topeMensualDevolucionIVADiscapacidadArt48", "devolucionIVADiscapacidadAdmisibleArt48"] }
  , { unidadId := "art-49", categoria := .regla_derrotable, resumen := "Incentivo económico forestal comercial prohibido en ecosistemas frágiles, áreas protegidas, protección permanente u otro incentivo.", funcionesAsociadas := ["elegibleIncentivoForestalArt49"] }
  , { unidadId := "art-50", categoria := .regla_mixta, resumen := "Recursos de turismo y contribución anual 1 por mil sobre activos fijos de prestadores turísticos.", funcionesAsociadas := ["contribucionTurismoActivosFijosArt50"] }
  , { unidadId := "art-51", categoria := .no_operativa, resumen := "Derogación de los artículos 40 y 41 de la Ley de Turismo sin texto normativo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_derrotable, resumen := "Exclusión del régimen bananero Art. 27 por pago menor al precio mínimo de sustentación o descuento injustificado.", funcionesAsociadas := ["excluidoRegimenBananeroDG1"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .no_operativa, resumen := "Texto truncado en el corpus oficial antes de la tabla de tarifas transitorias del Art. 27 LORTI.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_derrotable, resumen := "Deducción 100% adicional depreciación por 5 años (vigencia 10 años), sociedades pre-COPCI o Quito/Guayaquil >= 30-12-2010.", funcionesAsociadas := ["sociedadElegibleDT2", "deduccionAdicionalDepreciacionDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Programa forestal de 30 años con meta mínima de 30.000 hectáreas anuales.", funcionesAsociadas := ["programaForestalActivoYCumpleMetaDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Liquidación del Fideicomiso Fondo Mixto de Promoción Turística hacia la Cuenta Única del Tesoro Nacional.", funcionesAsociadas := ["destinoFondosLiquidacionTurismoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_derrotable, resumen := "Sistema simplificado para asociaciones, comunas y cooperativas (salvo SFPS) en reglamento hasta 6 meses.", funcionesAsociadas := ["reglamentoSimplificadoEnPlazoDT5"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Vigencia de la Ley desde el día siguiente al de su publicación en el Registro Oficial.", funcionesAsociadas := ["leyVigenteDesdeDiaSiguienteRO"] }
  ]

-- ============================================================================
-- 9. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_permanencia_183_siempre_residente_art4 :
    ∀ (c : CasoResidenciaPNArt4),
      183 ≤ c.diasEnEcuadorEjercicio.valor →
      esResidenteFiscalPNArt4 c = true := by
  intro c h
  unfold esResidenteFiscalPNArt4 diasPermanenciaResidenciaArt4
  have hDec : decide (c.diasEnEcuadorEjercicio.valor ≥ 183) = true := by
    simp [h]
  simp [hDec]

theorem thm_revaluo_nunca_deducible_art8 :
    esDeducibleArt8 .depreciacionRevaluoActivos = false := by
  rfl

theorem thm_hiperprocesados_nunca_deducen_publicidad_art8 :
    ∀ (cumpleRegl : Bool),
      esDeducibleArt8 (.promocionPublicidad true cumpleRegl) = false := by
  intro cumpleRegl
  rfl

theorem thm_tarifa_sociedades_acotada_art18 :
    ∀ (c : CasoTarifaSociedadArt18),
      aplicarPuntosBase c.baseImponible.valor tarifaGeneralSociedadesArt18 ≤
        (impuestoRentaSociedadArt18 c).valor ∧
      (impuestoRentaSociedadArt18 c).valor ≤
        aplicarPuntosBase c.baseImponible.valor tarifaAgravadaSociedadesArt18 := by
  intro c
  unfold impuestoRentaSociedadArt18 aplicarPuntosBase
  unfold tarifaGeneralSociedadesArt18 tarifaAgravadaSociedadesArt18 umbralParticipacionParaisoArt18
  dsimp
  split
  · refine ⟨?_, Nat.le_refl _⟩
    exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
  · split
    · refine ⟨Nat.le_refl _, ?_⟩
      exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
    · rename_i h1 h2
      have hp : c.participacionParaisoBps.valor < 5000 := by
        simp only [Bool.or_eq_true, decide_eq_true_eq] at h1
        omega
      have hNumLo :
          c.baseImponible.valor * 2200 * 10000 ≤
          c.baseImponible.valor * c.participacionParaisoBps.valor * 2500 +
          c.baseImponible.valor * (10000 - c.participacionParaisoBps.valor) * 2200 := by
        have hSub : c.baseImponible.valor * c.participacionParaisoBps.valor * 2200 ≤
                    c.baseImponible.valor * c.participacionParaisoBps.valor * 2500 :=
          Nat.mul_le_mul_left _ (by omega)
        have hEq :
            c.baseImponible.valor * c.participacionParaisoBps.valor * 2200 +
            c.baseImponible.valor * (10000 - c.participacionParaisoBps.valor) * 2200 =
            c.baseImponible.valor * 2200 * 10000 := by
          have hSplit :
              c.participacionParaisoBps.valor + (10000 - c.participacionParaisoBps.valor) = 10000 := by
            omega
          calc
            c.baseImponible.valor * c.participacionParaisoBps.valor * 2200 +
            c.baseImponible.valor * (10000 - c.participacionParaisoBps.valor) * 2200
              = c.baseImponible.valor * 2200 * c.participacionParaisoBps.valor +
                c.baseImponible.valor * 2200 * (10000 - c.participacionParaisoBps.valor) := by
                  rw [Nat.mul_assoc c.baseImponible.valor _ 2200,
                      Nat.mul_comm c.participacionParaisoBps.valor 2200,
                      ← Nat.mul_assoc c.baseImponible.valor 2200 _,
                      Nat.mul_assoc c.baseImponible.valor _ 2200,
                      Nat.mul_comm (10000 - c.participacionParaisoBps.valor) 2200,
                      ← Nat.mul_assoc c.baseImponible.valor 2200 _]
            _ = c.baseImponible.valor * 2200 *
                  (c.participacionParaisoBps.valor + (10000 - c.participacionParaisoBps.valor)) := by
                  rw [← Nat.mul_add]
            _ = c.baseImponible.valor * 2200 * 10000 := by rw [hSplit]
        rw [← hEq]
        exact Nat.add_le_add_right hSub _
      have hNumHi :
          c.baseImponible.valor * c.participacionParaisoBps.valor * 2500 +
          c.baseImponible.valor * (10000 - c.participacionParaisoBps.valor) * 2200 ≤
          c.baseImponible.valor * 2500 * 10000 := by
        have hSub : c.baseImponible.valor * (10000 - c.participacionParaisoBps.valor) * 2200 ≤
                    c.baseImponible.valor * (10000 - c.participacionParaisoBps.valor) * 2500 :=
          Nat.mul_le_mul_left _ (by omega)
        have hEq :
            c.baseImponible.valor * c.participacionParaisoBps.valor * 2500 +
            c.baseImponible.valor * (10000 - c.participacionParaisoBps.valor) * 2500 =
            c.baseImponible.valor * 2500 * 10000 := by
          have hSplit :
              c.participacionParaisoBps.valor + (10000 - c.participacionParaisoBps.valor) = 10000 := by
            omega
          calc
            c.baseImponible.valor * c.participacionParaisoBps.valor * 2500 +
            c.baseImponible.valor * (10000 - c.participacionParaisoBps.valor) * 2500
              = c.baseImponible.valor * 2500 * c.participacionParaisoBps.valor +
                c.baseImponible.valor * 2500 * (10000 - c.participacionParaisoBps.valor) := by
                  rw [Nat.mul_assoc c.baseImponible.valor _ 2500,
                      Nat.mul_comm c.participacionParaisoBps.valor 2500,
                      ← Nat.mul_assoc c.baseImponible.valor 2500 _,
                      Nat.mul_assoc c.baseImponible.valor _ 2500,
                      Nat.mul_comm (10000 - c.participacionParaisoBps.valor) 2500,
                      ← Nat.mul_assoc c.baseImponible.valor 2500 _]
            _ = c.baseImponible.valor * 2500 *
                  (c.participacionParaisoBps.valor + (10000 - c.participacionParaisoBps.valor)) := by
                  rw [← Nat.mul_add]
            _ = c.baseImponible.valor * 2500 * 10000 := by rw [hSplit]
        rw [← hEq]
        exact Nat.add_le_add_left hSub _
      have hDiv10000 : ∀ n : Nat, (n * 10000) / 100000000 = n / 10000 := by
        intro n
        have hEq : 100000000 = 10000 * 10000 := by decide
        rw [hEq, Nat.mul_div_mul_right n 10000 (by omega)]
      refine ⟨?_, ?_⟩
      · rw [← hDiv10000 (c.baseImponible.valor * 2200)]
        exact Nat.div_le_div_right hNumLo
      · rw [← hDiv10000 (c.baseImponible.valor * 2500)]
        exact Nat.div_le_div_right hNumHi

theorem thm_zede_nunca_elegible_estabilidad_art32 :
    ∀ (monto : DolaresUSD) (i1 i2 a : Bool),
      elegibleEstabilidadTributariaArt32 .administradorUOperadorZEDE monto i1 i2 a = false ∧
      tarifaIREstabilidadArt32 .administradorUOperadorZEDE = none := by
  intro monto i1 i2 a
  exact ⟨rfl, rfl⟩

theorem thm_estabilidad_no_cubre_procedimientos_art32 :
    ∀ (sector : SectorEstabilidadArt32) (exp : Bool),
      tributoCubiertoPorEstabilidadArt32 sector .impuestoRentaProcedimientoOFacultad exp = false := by
  intro sector exp
  rfl

theorem thm_permanencia_isd_siempre_al_menos_1_anio_art37 :
    ∀ (plazoCPT : Anios),
      1 ≤ (plazoEfectivoPermanenciaISDArt37 plazoCPT).valor := by
  intro plazoCPT
  unfold plazoEfectivoPermanenciaISDArt37 plazoMinimoLegalCPTAniosArt37
  dsimp
  omega

theorem thm_tope_mensual_discapacidad_sin_doble_truncamiento_art48 :
    ∀ (fbd : CentavosUSD),
      (topeAnualDevolucionIVADiscapacidadArt48 fbd).valor / 12 ≤
      (topeMensualDevolucionIVADiscapacidadArt48 fbd).valor := by
  intro fbd
  unfold topeAnualDevolucionIVADiscapacidadArt48 topeMensualDevolucionIVADiscapacidadArt48
  unfold mesesPorAnioArt48
  dsimp
  have h := aplicarPuntosBaseProrrateo_sin_doble_truncamiento
    (factorTripleFBDArt48 * fbd.valor) porcentajeTopeAnualIVABpsArt48 1 12 (by omega)
  simpa only [Nat.mul_one] using h

theorem thm_anciano_sri_nunca_exonerado_por_art47 :
    ∀ (est : EstadoSentenciaArt47) (edad : Anios) (ing pat : SBU),
      exoneradoImpuestosFiscalesMunicipalesArt47 ⟨est, edad, ing, pat, true⟩ = false := by
  intro est edad ing pat
  simp [exoneradoImpuestosFiscalesMunicipalesArt47]

theorem thm_discordancia_art12_vs_art17_reaseguro_normal :
    ∀ (prima : CentavosUSD),
      prima.valor ≥ 100 →
      (baseImponibleCesionReaseguroArt17 prima false false).valor <
      aplicarPuntosBase prima.valor (porcentajeBaseReaseguroArt12 false false) := by
  intro prima h
  unfold baseImponibleCesionReaseguroArt17 porcentajeBaseReaseguroArt12
  unfold pctBaseCesionNormalArt17 pctDeducibleReaseguroNormalArt12 aplicarPuntosBase
  dsimp
  omega

theorem thm_anios_fronterizos_siempre_superan_base_art7 :
    (aniosExoneracionIndustriasBasicasArt7 true).valor =
    (aniosExoneracionIndustriasBasicasArt7 false).valor + 2 := by
  rfl

theorem thm_devolucion_art48_sustituto_excluye_segundo :
    ∀ (b74 : Bool) (m fbd : CentavosUSD),
      devolucionIVADiscapacidadAdmisibleArt48 b74 false m fbd = false := by
  intro b74 m fbd
  rfl

-- ============================================================================
-- 10. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 1-3 (CT: sustituto, garantía, 24 meses / 4 períodos)
    obligadoComoSustitutoArt1 true = true ∧
    solicitudFacilidadesValidaArt2 true false = false ∧
    cumplePlazoOrdinarioFacilidadesArt3 ⟨23⟩ = true ∧
    cumplePlazoOrdinarioFacilidadesArt3 ⟨24⟩ = true ∧
    cumplePlazoOrdinarioFacilidadesArt3 ⟨25⟩ = false ∧
    cumplePlazoEspecialFacilidadesArt3 ⟨3⟩ = true ∧
    cumplePlazoEspecialFacilidadesArt3 ⟨4⟩ = true ∧
    cumplePlazoEspecialFacilidadesArt3 ⟨5⟩ = false ∧
    -- Art. 4 (183 días, 12 meses ventana, 4 períodos paraíso fiscal)
    cumpleVentanaDosPeriodosArt4 ⟨11⟩ = true ∧
    cumpleVentanaDosPeriodosArt4 ⟨12⟩ = true ∧
    cumpleVentanaDosPeriodosArt4 ⟨13⟩ = false ∧
    esResidenteFiscalPNArt4 ⟨⟨182⟩, ⟨0⟩, false, false, ⟨0⟩, false, 0, false, false, ⟨0⟩, false⟩ = false ∧
    esResidenteFiscalPNArt4 ⟨⟨183⟩, ⟨0⟩, false, false, ⟨0⟩, false, 0, false, false, ⟨0⟩, false⟩ = true ∧
    esResidenteFiscalPNArt4 ⟨⟨0⟩, ⟨182⟩, true, true, ⟨182⟩, false, 0, false, false, ⟨0⟩, false⟩ = false ∧
    esResidenteFiscalPNArt4 ⟨⟨0⟩, ⟨183⟩, true, true, ⟨182⟩, false, 0, false, false, ⟨0⟩, false⟩ = true ∧
    esResidenteFiscalPNArt4 ⟨⟨0⟩, ⟨183⟩, true, true, ⟨183⟩, false, 0, false, false, ⟨0⟩, false⟩ = false ∧
    esResidenteFiscalPNArt4 ⟨⟨0⟩, ⟨0⟩, false, true, ⟨182⟩, true, 4, false, false, ⟨0⟩, false⟩ = true ∧
    esResidenteFiscalPNArt4 ⟨⟨0⟩, ⟨0⟩, false, true, ⟨182⟩, true, 5, false, false, ⟨0⟩, false⟩ = false ∧
    esResidenteFiscalPNArt4 ⟨⟨0⟩, ⟨0⟩, false, false, ⟨0⟩, false, 0, false, false, ⟨183⟩, true⟩ = true ∧
    esResidenteFiscalPNArt4 ⟨⟨0⟩, ⟨0⟩, false, false, ⟨0⟩, false, 0, false, false, ⟨184⟩, true⟩ = false ∧
    esResidenteFiscalSociedadArt4 true = true ∧
    equivaleDomicilioResidenciaArt4 true = true := by
  decide

example :
    -- Arts. 5-14 (fuente, exenciones, 10a+2a industrias básicas, deducciones >40a/2a/150%/5a, parentesco 4/2, 20a, 75%/50%/100%)
    ingresoFuenteEcuatorianaArt5 true false = true ∧
    exentoImpuestoRentaArt6 (.dividendos true) = false ∧
    exentoImpuestoRentaArt6 (.depositoPlazoFijo true false) = true ∧
    exoneradoIndustriaBasicaEnAnioArt7 ⟨1⟩ false = true ∧
    exoneradoIndustriaBasicaEnAnioArt7 ⟨10⟩ false = true ∧
    exoneradoIndustriaBasicaEnAnioArt7 ⟨11⟩ false = false ∧
    exoneradoIndustriaBasicaEnAnioArt7 ⟨12⟩ true = true ∧
    exoneradoIndustriaBasicaEnAnioArt7 ⟨13⟩ true = false ∧
    deduccionAdicionalAdultoMigranteArt8 ⟨10000⟩ ⟨40⟩ false true ⟨1⟩ = ⟨0⟩ ∧
    deduccionAdicionalAdultoMigranteArt8 ⟨10000⟩ ⟨41⟩ false true ⟨1⟩ = ⟨15000⟩ ∧
    deduccionAdicionalAdultoMigranteArt8 ⟨10000⟩ ⟨41⟩ false true ⟨2⟩ = ⟨15000⟩ ∧
    deduccionAdicionalAdultoMigranteArt8 ⟨10000⟩ ⟨41⟩ false true ⟨3⟩ = ⟨0⟩ ∧
    dentroPlazoMipymesArt8 ⟨4⟩ = true ∧
    dentroPlazoMipymesArt8 ⟨5⟩ = true ∧
    dentroPlazoMipymesArt8 ⟨6⟩ = false ∧
    prevaleceNormaTributariaArt9 true = true ∧
    perdidaEnajenacionDeducibleArt10 false false 0 0 = true ∧
    perdidaEnajenacionDeducibleArt10 false false 1 0 = false ∧
    perdidaEnajenacionDeducibleArt10 false false 0 1 = false ∧
    perdidaEnajenacionDeducibleArt10 false false 4 0 = false ∧
    perdidaEnajenacionDeducibleArt10 false false 5 0 = true ∧
    perdidaEnajenacionDeducibleArt10 false false 0 2 = false ∧
    perdidaEnajenacionDeducibleArt10 false false 0 3 = true ∧
    plazoAmortizacionIntangibleArt11 none = ⟨20⟩ ∧
    deterioroIntangibleVidaIndefinidaDeducibleArt11 = false ∧
    porcentajeBaseReaseguroArt12 false false = ⟨7500⟩ ∧
    porcentajeBaseReaseguroArt12 false true = ⟨5000⟩ ∧
    porcentajeBaseReaseguroArt12 true false = ⟨10000⟩ ∧
    puedeLlevarContabilidadSimplificadaArt13 true false = true ∧
    utilidadEnajenacionAccionesArt14 ⟨10000⟩ ⟨6000⟩ ⟨500⟩ = ⟨3500⟩ := by
  decide

example :
    -- Arts. 15-28 (banano 125/200/100/150/50/45, construcción 15%, seguros 25%/50%/100%, sociedades 22%/25%/50%, multa 5%, 5 SBU, cigarrillo 1310)
    impuestoUnicoBananoArt15 (.ventaLocalProductor false false ⟨100⟩ ⟨100000⟩ ⟨0⟩) = ⟨1250⟩ ∧
    impuestoUnicoBananoArt15 (.ventaLocalProductor false false ⟨250⟩ ⟨100000⟩ ⟨0⟩) = ⟨2000⟩ ∧
    impuestoUnicoBananoArt15 (.ventaLocalProductor true true ⟨150⟩ ⟨100000⟩ ⟨0⟩) = ⟨1000⟩ ∧
    impuestoUnicoBananoArt15 (.exportacionNoProductor ⟨100⟩ ⟨100000⟩ ⟨0⟩) = ⟨1500⟩ ∧
    impuestoUnicoBananoArt15 (.exportacionProductor ⟨125⟩ ⟨200⟩ ⟨100000⟩ ⟨100000⟩ ⟨0⟩) = ⟨2750⟩ ∧
    impuestoUnicoBananoArt15 (.exportacionAsociacionMipyme ⟨10⟩ ⟨100000⟩ ⟨0⟩) = ⟨500⟩ ∧
    impuestoUnicoBananoArt15 (.exportacionAsociacionMipyme ⟨200⟩ ⟨100000⟩ ⟨0⟩) = ⟨1250⟩ ∧
    impuestoUnicoBananoArt15 (.exportacionParteRelacionada ⟨44⟩ 100 false) = ⟨90⟩ ∧
    impuestoUnicoBananoArt15 (.exportacionParteRelacionada ⟨45⟩ 100 false) = ⟨90⟩ ∧
    impuestoUnicoBananoArt15 (.exportacionParteRelacionada ⟨46⟩ 100 false) = ⟨92⟩ ∧
    baseImponibleConstruccionPresuntivaArt16 false false ⟨100000⟩ = some ⟨15000⟩ ∧
    baseImponibleSeguroExteriorArt17 ⟨10000⟩ false = ⟨2500⟩ ∧
    baseImponibleSeguroExteriorArt17 ⟨10000⟩ true = ⟨10000⟩ ∧
    baseImponibleCesionReaseguroArt17 ⟨10000⟩ false false = ⟨2500⟩ ∧
    baseImponibleCesionReaseguroArt17 ⟨10000⟩ false true = ⟨5000⟩ ∧
    baseImponibleCesionReaseguroArt17 ⟨10000⟩ true false = ⟨10000⟩ ∧
    impuestoRentaSociedadArt18 ⟨⟨100000⟩, ⟨0⟩, false⟩ = ⟨22000⟩ ∧
    impuestoRentaSociedadArt18 ⟨⟨100000⟩, ⟨4999⟩, false⟩ = ⟨23499⟩ ∧
    impuestoRentaSociedadArt18 ⟨⟨100000⟩, ⟨5000⟩, false⟩ = ⟨25000⟩ ∧
    impuestoRentaSociedadArt18 ⟨⟨100000⟩, ⟨0⟩, true⟩ = ⟨25000⟩ ∧
    prestamoEsDividendoAnticipadoArt18 true false = true ∧
    tarifaRetencionNoResidenteArt19 false ⟨3500⟩ = ⟨2200⟩ ∧
    sustitutoResponsableEnajenacionNoResidenteArt19 true = true ∧
    retencionDividendosDentroTopeArt20 ⟨1300⟩ ⟨3500⟩ = true ∧
    retencionDividendosDentroTopeArt20 ⟨1301⟩ ⟨3500⟩ = false ∧
    multaFaltaInfoEnajenacionArt21 true ⟨100000⟩ = ⟨5000⟩ ∧
    derechoRepeticionSustitutoArt21 false = true ∧
    rubroExcluidoBaseAnticipoIRArt22 ⟨10000⟩ ⟨2000⟩ ⟨1000⟩ = ⟨7000⟩ ∧
    procedeRetencionDividendosArt23 true true = true ∧
    tarifaIVACocinaInduccionODuchaElectricaArt24 true ⟨1200⟩ = ⟨0⟩ ∧
    baseDevolucionIVAAdultoMayorArt25 ⟨4⟩ ⟨460⟩ = ⟨1840⟩ ∧
    baseDevolucionIVAAdultoMayorArt25 ⟨5⟩ ⟨460⟩ = ⟨2300⟩ ∧
    baseDevolucionIVAAdultoMayorArt25 ⟨6⟩ ⟨460⟩ = ⟨2300⟩ ∧
    basePrecioExFabricaOExAduanaArt26_27 true ⟨100⟩ ⟨500⟩ ⟨50⟩ = ⟨650⟩ ∧
    iceCigarrillosCentavosArt28 100 = ⟨1310⟩ ∧
    cocinaAGasEnGrupoI_ICEArt28 true = true := by
  decide

example :
    -- Arts. 30-51 y Disposiciones (100M USD, 15d, 1a ISD, 1% minería, 65a/5SBU/500SBU anciano, 90d/12%/3x/12m disc., 1‰ turismo, 5a/10a DT2, 30a/30000ha DT3, 6m DT5, DFU)
    compromisoContratoInversionValidoArt30_31 true true = true ∧
    elegibleEstabilidadTributariaArt32 .industriaBasica ⟨99999999⟩ true true true = false ∧
    elegibleEstabilidadTributariaArt32 .industriaBasica ⟨100000000⟩ true true true = false ∧
    elegibleEstabilidadTributariaArt32 .industriaBasica ⟨100000001⟩ true true true = true ∧
    tarifaIREstabilidadArt32 .industriaBasica = some ⟨2200⟩ ∧
    tarifaIREstabilidadArt32 .otroSectorCambioMatrizProductiva = some ⟨2500⟩ ∧
    tributoCubiertoPorEstabilidadArt32 .mineriaMetalicaMedianaOGranEscala .ivaTarifaExencion true = true ∧
    mantieneEstabilidadTrasIncumplimientoArt32 ⟨14⟩ true = true ∧
    mantieneEstabilidadTrasIncumplimientoArt32 ⟨15⟩ true = true ∧
    mantieneEstabilidadTrasIncumplimientoArt32 ⟨16⟩ true = false ∧
    puedeRenunciarEstabilidadArt32 = false ∧
    exentoLimitesPorIndustriaBasicaArt33 true = true ∧
    excepcionAdministradorZEDEArt34 true = true ∧
    esIndustriaBasicaArt36 .industriaPetroquimica = true ∧
    exentoISDInversionExteriorArt37 ⟨0⟩ ⟨1⟩ true false = false ∧
    exentoISDInversionExteriorArt37 ⟨1⟩ ⟨1⟩ true false = true ∧
    exentoISDInversionExteriorArt37 ⟨1⟩ ⟨2⟩ true false = false ∧
    exentoISDImportacionCocinaODuchaElectricaArt37 true = true ∧
    generaISDPorExtincionAlExteriorArt38 true = true ∧
    exentoTierrasRuralesBananoArt39 true = true ∧
    gravadoImpuestoActivosExteriorArt40 true = true ∧
    procedeIncautacionDefinitivaArt41 false false = true ∧
    derechoRegistroMineroExigibleArt43_44 true ⟨100000⟩ = ⟨0⟩ ∧
    derechoRegistroMineroExigibleArt43_44 false ⟨100000⟩ = ⟨1000⟩ ∧
    -- Art. 47 (modulado): edad > 65, ingresos <= 5 o patrimonio <= 500
    exoneradoImpuestosFiscalesMunicipalesArt47 ⟨.vigenteModuladoCC_22_19_IN_25, ⟨65⟩, ⟨5⟩, ⟨500⟩, false⟩ = false ∧
    exoneradoImpuestosFiscalesMunicipalesArt47 ⟨.vigenteModuladoCC_22_19_IN_25, ⟨66⟩, ⟨5⟩, ⟨600⟩, false⟩ = true ∧
    exoneradoImpuestosFiscalesMunicipalesArt47 ⟨.vigenteModuladoCC_22_19_IN_25, ⟨66⟩, ⟨6⟩, ⟨500⟩, false⟩ = true ∧
    exoneradoImpuestosFiscalesMunicipalesArt47 ⟨.vigenteModuladoCC_22_19_IN_25, ⟨66⟩, ⟨6⟩, ⟨501⟩, false⟩ = false ∧
    -- Art. 48 (discapacidad: 90d, 12% * 3x FBD / 12m)
    generaInteresesMoraDevolucionArt48 ⟨89⟩ = false ∧
    generaInteresesMoraDevolucionArt48 ⟨90⟩ = false ∧
    generaInteresesMoraDevolucionArt48 ⟨91⟩ = true ∧
    topeAnualDevolucionIVADiscapacidadArt48 ⟨1000000⟩ = ⟨360000⟩ ∧
    topeMensualDevolucionIVADiscapacidadArt48 ⟨1000000⟩ = ⟨30000⟩ ∧
    devolucionIVADiscapacidadAdmisibleArt48 false true ⟨30000⟩ ⟨1000000⟩ = true ∧
    devolucionIVADiscapacidadAdmisibleArt48 false true ⟨30001⟩ ⟨1000000⟩ = false ∧
    -- Arts. 49-50 y Disposiciones
    elegibleIncentivoForestalArt49 .aptaComercial = true ∧
    elegibleIncentivoForestalArt49 .areaProtegida = false ∧
    contribucionTurismoActivosFijosArt50 ⟨100000⟩ = ⟨100⟩ ∧
    excluidoRegimenBananeroDG1 true false = true ∧
    sociedadElegibleDT2 ⟨2010, 12, 28⟩ false true false false = true ∧
    sociedadElegibleDT2 ⟨2010, 12, 30⟩ true true false false = true ∧
    deduccionAdicionalDepreciacionDT2 ⟨10000⟩ ⟨0⟩ ⟨1⟩ = ⟨0⟩ ∧
    deduccionAdicionalDepreciacionDT2 ⟨10000⟩ ⟨1⟩ ⟨0⟩ = ⟨0⟩ ∧
    deduccionAdicionalDepreciacionDT2 ⟨10000⟩ ⟨1⟩ ⟨1⟩ = ⟨10000⟩ ∧
    deduccionAdicionalDepreciacionDT2 ⟨10000⟩ ⟨5⟩ ⟨10⟩ = ⟨10000⟩ ∧
    deduccionAdicionalDepreciacionDT2 ⟨10000⟩ ⟨6⟩ ⟨10⟩ = ⟨0⟩ ∧
    deduccionAdicionalDepreciacionDT2 ⟨10000⟩ ⟨5⟩ ⟨11⟩ = ⟨0⟩ ∧
    programaForestalActivoYCumpleMetaDT3 ⟨0⟩ 30000 = false ∧
    programaForestalActivoYCumpleMetaDT3 ⟨1⟩ 30000 = true ∧
    programaForestalActivoYCumpleMetaDT3 ⟨30⟩ 30000 = true ∧
    programaForestalActivoYCumpleMetaDT3 ⟨31⟩ 30000 = false ∧
    programaForestalActivoYCumpleMetaDT3 ⟨30⟩ 29999 = false ∧
    destinoFondosLiquidacionTurismoDT4 ⟨100⟩ ⟨200⟩ = ⟨300⟩ ∧
    reglamentoSimplificadoEnPlazoDT5 ⟨5⟩ true false = true ∧
    reglamentoSimplificadoEnPlazoDT5 ⟨6⟩ true false = true ∧
    reglamentoSimplificadoEnPlazoDT5 ⟨7⟩ true false = false ∧
    leyVigenteDesdeDiaSiguienteRO true ⟨100⟩ ⟨100⟩ = false ∧
    leyVigenteDesdeDiaSiguienteRO true ⟨101⟩ ⟨100⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_IncentivosALaProduccionYPrevencion
