import LeyesEc.Fase7B.Comun
import LeyesEc.Fase7B.CcModuladas

/-!
# LeyesEc.Fase7D.OrdenanzasGADs — Ordenanzas Oficiales de GADs (Peldaño 7 Art. 425 CRE)

Formalización artesanal (`tier: artesanal-neon`) en Lean 4.36.0 puro (sin Mathlib,
0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa) de ordenanzas oficiales vigentes verificadas
en ediciones del Registro Oficial y espejadas en Cloudflare R2 (`ecuador-lean/sha256/...`,
0 PII, 0 marcas comerciales) para cinco jurisdicciones clave:
1. **GAD del Distrito Metropolitano de Quito** (`Ordenanza Metropolitana No. 060-2023`,
   Infraestructura Verde-Azul, cumplimiento Sentencia CC `2167-21-EP/22`).
2. **GAD Municipal de Guayaquil** (`RO Ed. Esp. Nº 1626`, 22-07-2021, Tasa de Recolección
   de Desechos Sólidos Arts. 6–7; y `RO Ed. Esp. Nº 1798`, 26-09-2024, Estudio de Impacto Vial).
3. **GAD Municipal de Cuenca** (`RO Ed. Esp. Nº 1523`, 05-04-2024, ETAM ≤ 3 % y trámite SGT
   5 días; y `RO Ed. Esp. Nº 1798`, Sistema de Recaudo de Transporte Público y Presupuestos Participativos).
4. **GAD Municipal de Santo Domingo** (`Ordenanza E-113-WEA`, `RO Ed. Esp. Nº 1195`, 26-03-2026,
   ETAM urbano ≤ 10 % y tasa USD 50,00; `Ordenanza M-083-WEA`, `RO Ed. Esp. Nº 1194`, 25-03-2026,
   Plano del Valor de la Tierra Bienio 2026–2027).
5. **GAD Provincial de Santo Domingo de los Tsáchilas** (`Ordenanza Provincial No. 009`,
   `RO Ed. Esp. Nº 1896`, 21-01-2022, Reforma Presupuestaria COOTAD Arts. 255–261; y control
   de competencias viales provinciales bajo Art. 263 CRE), más control bitemporal de tarifas
   de peaje GAD bajo Art. 301 CRE y Sentencia CC `61-21-IN/23` (`CcModuladas.lean`, DMQ).
-/

namespace LeyesEc.Fase7D.OrdenanzasGADs

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def tierFormalizacion : TierFormalizacion := .artesanalNeon

-- ============================================================================
-- 1. Control jerárquico constitucional y COOTAD sobre Ordenanzas GAD (Arts. 263, 264, 301 CRE)
-- ============================================================================

inductive NivelGAD where
  | regional
  | provincial
  | municipalOMetropolitano
  | parroquialRural
  deriving DecidableEq, Repr, BEq

inductive MateriaOrdenanzaGAD where
  | usoYGestionSueloUrbano
  | vialidadUrbana
  | vialidadProvincialRural
  | serviciosPublicosAguaDesechosTransporte
  | tasaRetributivaServicio
  | contribucionEspecialMejoras
  | impuestoNuevo
  | reformaPresupuestariaCOOTAD
  deriving DecidableEq, Repr, BEq

/-- Control de validez jerárquica de una ordenanza GAD frente a CRE (Arts. 240, 263, 264, 301) y COOTAD.
    - Ningún GAD puede crear impuestos (reserva absoluta de ley Art. 301 CRE).
    - Juntas parroquiales rurales solo tienen facultad reglamentaria (no ordenanzas, Art. 240 CRE).
    - Uso de suelo urbano y vialidad urbana son exclusivos del GAD municipal/metropolitano (Art. 264).
    - Vialidad provincial rural corresponde al GAD provincial (Art. 263 num. 2). -/
def ordenanzaGADCompatibleCRE (nivel : NivelGAD) (materia : MateriaOrdenanzaGAD)
    (respetaProporcionalidadTasa : Bool) : Bool :=
  match nivel, materia with
  | .parroquialRural, _ => false
  | _, .impuestoNuevo => false
  | .municipalOMetropolitano, .usoYGestionSueloUrbano => true
  | .municipalOMetropolitano, .vialidadUrbana => true
  | .municipalOMetropolitano, .serviciosPublicosAguaDesechosTransporte => true
  | .municipalOMetropolitano, .tasaRetributivaServicio => respetaProporcionalidadTasa
  | .municipalOMetropolitano, .contribucionEspecialMejoras => respetaProporcionalidadTasa
  | .municipalOMetropolitano, .reformaPresupuestariaCOOTAD => true
  | .provincial, .vialidadProvincialRural => true
  | .provincial, .tasaRetributivaServicio => respetaProporcionalidadTasa
  | .provincial, .contribucionEspecialMejoras => respetaProporcionalidadTasa
  | .provincial, .reformaPresupuestariaCOOTAD => true
  | .regional, .tasaRetributivaServicio => respetaProporcionalidadTasa
  | .regional, .contribucionEspecialMejoras => respetaProporcionalidadTasa
  | .regional, .reformaPresupuestariaCOOTAD => true
  | _, _ => false

/-- Compatibilidad bitemporal de tarifas de peaje GAD con Art. 301 CRE y Sentencia CC `61-21-IN/23`
    (DMQ, efecto diferido de 6 meses hasta `2024-06-01`): las tarifas de peaje deben fijarse por
    ordenanza y no por resolución administrativa; una resolución administrativa solo conserva
    eficacia provisional durante la ventana diferida y queda expulsada desde `2024-06-01`. -/
def tarifaPeajeGADCompatibleCC6121 (fechaValidezYMD fechaConocimientoYMD : Nat)
    (fijadaPorOrdenanza : Bool) : Bool :=
  LeyesEc.Fase7B.CcModuladas.peajePorResolucionAdministrativaValido61_21
    fechaValidezYMD fechaConocimientoYMD fijadaPorOrdenanza

-- ============================================================================
-- 2. Quito (DMQ) — Ordenanza Metropolitana No. 060-2023 (Infraestructura Verde-Azul)
-- ============================================================================

/-- Ord. Metropolitana 060-2023 Quito (cumplimiento CC 2167-21-EP/22):
    toda intervención sobre área de afectación especial verde-azul (quebradas/cuencas)
    debe cumplir no-regresividad ambiental y principio in dubio pro natura. -/
def intervencionVerdeAzulQuitoValida (enAreaAfectacionVerdeAzul esRegresiva cuentaAutorizacionAmbiental : Bool) : Bool :=
  if esRegresiva then false
  else if enAreaAfectacionVerdeAzul then cuentaAutorizacionAmbiental
  else true

-- ============================================================================
-- 3. Guayaquil — RO Ed. Esp. Nº 1626 (Tasa Desechos Sólidos) y Nº 1798 (Impacto Vial)
-- ============================================================================

/-- Arts. 6 y 7 Ordenanza Tasa de Desechos Sólidos de Guayaquil (RO Ed. Esp. Nº 1626, 22-07-2021):
    - Tarifa fija 12,5 % (`1250` bps).
    - Si consumo eléctrico ≥ `300` kWh/mes Y la tasa sobre planilla eléctrica supera el `5 %` (`500` bps)
      del SBU, la base imponible es la planilla eléctrica; caso contrario, la planilla de agua y alcantarillado. -/
def umbralKwhGuayaquilArt6 : Nat := 300
def tarifaDesechosGuayaquilBpsArt7 : Nat := 1250
def umbralMinimoSBUBpsGuayaquilArt6 : Nat := 500

def tasaDesechosGuayaquilCentavosArt6Art7 (consumoKwh : Nat)
    (planillaElectricaCentavos planillaAguaCentavos sbuCentavos : CentavosUSD) : CentavosUSD :=
  let tasaElectrica := aplicarPuntosBase planillaElectricaCentavos.valor ⟨tarifaDesechosGuayaquilBpsArt7⟩
  let piso5PctSBU := aplicarPuntosBase sbuCentavos.valor ⟨umbralMinimoSBUBpsGuayaquilArt6⟩
  if consumoKwh ≥ umbralKwhGuayaquilArt6 && tasaElectrica > piso5PctSBU then
    ⟨tasaElectrica⟩
  else
    ⟨aplicarPuntosBase planillaAguaCentavos.valor ⟨tarifaDesechosGuayaquilBpsArt7⟩⟩

/-- Verificación de proporcionalidad de tasa bajo COOTAD Art. 566 y Art. 301 CRE:
    indexar una tasa de desechos sólidos a la planilla de un servicio ajeno (energía eléctrica)
    sin relación directa con el costo del servicio de aseo rompe la naturaleza retributiva de tasa. -/
def baseImponibleTasaEsDirectaAlServicio (usaPlanillaElectricaComoProxy : Bool) : Bool :=
  !usaPlanillaElectricaComoProxy

/-- RO Ed. Esp. Nº 1798 Guayaquil: exigencia de estudio de impacto vial e informe de factibilidad
    para fraccionamientos de lotes que contemplen apertura e implementación de vías. -/
def fraccionamientoGuayaquilRequiereEstudioVial (contemplaAperturaVias : Bool) : Bool :=
  contemplaAperturaVias

-- ============================================================================
-- 4. Cuenca — RO Ed. Esp. Nº 1523 (ETAM 3 %, SGT 5 días) y Nº 1798 (Transporte/Parroquias)
-- ============================================================================

/-- Art. 5 Ordenanza ETAM Cantón Cuenca (RO Ed. Esp. Nº 1523, 05-04-2024):
    - Trámite simplificado SGT con término máximo de `5` días si no hay sobreposición ni dominio público
      y la variación predial no supera el `3 %` (`300` bps) para ítems b, c y d. -/
def etamSimplificadoCuencaBpsArt5 : Nat := 300
def plazoResolucionSGTCuencaDiasArt5 : Nat := 5

def aplicaTramiteSimplificadoETAMCuenca (areaEscrituraM2 areaCampoM2 : Nat)
    (existeSobreposicion afectaDominioPublico : Bool) : Bool :=
  if areaEscrituraM2 == 0 || existeSobreposicion || afectaDominioPublico then false
  else
    let diff := if areaCampoM2 ≥ areaEscrituraM2 then areaCampoM2 - areaEscrituraM2
                else areaEscrituraM2 - areaCampoM2
    decide (diff * 10000 ≤ areaEscrituraM2 * etamSimplificadoCuencaBpsArt5)

def resolucionETAMCuencaEnTermino (diasTermino : Dias) : Bool :=
  decide (diasTermino.valor ≤ plazoResolucionSGTCuencaDiasArt5)

-- ============================================================================
-- 5. Santo Domingo Municipal — E-113-WEA (ETAM 10 %, tasa $50) y M-083-WEA (Avalúos 2026–2027)
-- ============================================================================

/-- Arts. 5 y 7 Ordenanza Municipal E-113-WEA Santo Domingo (RO Ed. Esp. Nº 1195, 26-03-2026):
    - ETAM urbano ≤ `10 %` (`1000` bps) de la superficie constante en el título de propiedad.
    - Tasa administrativa de regularización: `USD 50,00` (`5000` centavos). -/
def etamUrbanoSantoDomingoBpsArt5 : Nat := 1000
def tasaRegularizacionSantoDomingoCentavosArt7 : Nat := 5000

def dentroETAMSantoDomingoArt5 (areaEscrituraM2 areaCampoM2 : Nat) (esSueloUrbano : Bool) : Bool :=
  if !esSueloUrbano || areaEscrituraM2 == 0 then false
  else
    let diff := if areaCampoM2 ≥ areaEscrituraM2 then areaCampoM2 - areaEscrituraM2
                else areaEscrituraM2 - areaCampoM2
    decide (diff * 10000 ≤ areaEscrituraM2 * etamUrbanoSantoDomingoBpsArt5)

def tasaRegularizacionSantoDomingoValidaArt7 (montoCobradoCentavos : CentavosUSD) : Bool :=
  decide (montoCobradoCentavos.valor == tasaRegularizacionSantoDomingoCentavosArt7)

/-- Art. 9–13 Ordenanza M-083-WEA Santo Domingo (RO Ed. Esp. Nº 1194, 25-03-2026):
    valoración catastral urbana bienio 2026–2027 = valor suelo + valor construcción (Art. 495 COOTAD). -/
def avaluoCatastralSantoDomingo2026 (valorSueloCentavos valorConstruccionCentavos : CentavosUSD) : CentavosUSD :=
  ⟨valorSueloCentavos.valor + valorConstruccionCentavos.valor⟩

-- ============================================================================
-- 6. Santo Domingo Provincial — Ordenanza Provincial 009 (COOTAD Arts. 255–261)
-- ============================================================================

inductive MecanismoReformaPresupuestariaCOOTAD where
  | traspasoCreditoMismaArea
  | traspasoCreditoEntreAreas
  | suplementoCredito
  | reduccionCredito
  deriving DecidableEq, Repr, BEq

/-- Arts. 255–261 COOTAD aplicados en Ordenanza Provincial 009 GAD Provincial Santo Domingo de los Tsáchilas:
    traspasos entre áreas, suplementos y reducciones requieren aprobación del órgano legislativo provincial. -/
def reformaPresupuestariaProvincialValida (mec : MecanismoReformaPresupuestariaCOOTAD)
    (aprobadaPorLegislativoProvincial existeDisponibilidad : Bool) : Bool :=
  match mec with
  | .traspasoCreditoMismaArea => existeDisponibilidad
  | .traspasoCreditoEntreAreas => aprobadaPorLegislativoProvincial && existeDisponibilidad
  | .suplementoCredito => aprobadaPorLegislativoProvincial && existeDisponibilidad
  | .reduccionCredito => aprobadaPorLegislativoProvincial

-- ============================================================================
-- 7. Propiedades universales y pruebas de frontera (x-1 / x / x+1)
-- ============================================================================

theorem thm_gad_nunca_puede_crear_impuesto :
    ∀ (n : NivelGAD) (p : Bool), ordenanzaGADCompatibleCRE n .impuestoNuevo p = false := by
  intro n p; cases n <;> rfl

theorem thm_gad_provincial_sin_competencia_uso_suelo_urbano :
    ∀ (p : Bool), ordenanzaGADCompatibleCRE .provincial .usoYGestionSueloUrbano p = false := by
  intro p; rfl

theorem thm_junta_parroquial_no_expide_ordenanzas :
    ∀ (m : MateriaOrdenanzaGAD) (p : Bool), ordenanzaGADCompatibleCRE .parroquialRural m p = false := by
  intro m p; rfl

theorem thm_quito_ord060_prohibe_regresividad :
    ∀ (a c : Bool), intervencionVerdeAzulQuitoValida a true c = false := by
  intro a c; rfl

/-- Demostración formal de discontinuidad / salto no monótono en Art. 6 inc. 2 Ordenanza de Guayaquil:
    con SBU = USD 470,00 (5 % = USD 23,50 = 2350 centavos), dos usuarios con consumo ≥ 300 kWh
    donde uno paga USD 188,00 de luz (tasa 12,5 % = USD 23,50 ≤ 5 % SBU → cae a planilla de agua de USD 400 = USD 50,00)
    y otro con MAYOR consumo eléctrico (USD 188,08 → tasa USD 23,51 > 5 % SBU) paga solo USD 23,51 (menos de la mitad!). -/
theorem thm_guayaquil_art6_salto_no_monotono_verificado :
    (tasaDesechosGuayaquilCentavosArt6Art7 350 ⟨18800⟩ ⟨40000⟩ ⟨47000⟩).valor = 5000 ∧
    (tasaDesechosGuayaquilCentavosArt6Art7 350 ⟨18808⟩ ⟨40000⟩ ⟨47000⟩).valor = 2351 ∧
    (tasaDesechosGuayaquilCentavosArt6Art7 350 ⟨18808⟩ ⟨40000⟩ ⟨47000⟩).valor <
      (tasaDesechosGuayaquilCentavosArt6Art7 350 ⟨18800⟩ ⟨40000⟩ ⟨47000⟩).valor := by
  decide

theorem thm_santo_domingo_etam_mas_amplio_que_cuenca_simplificado :
    etamSimplificadoCuencaBpsArt5 < etamUrbanoSantoDomingoBpsArt5 := by
  decide

theorem thm_santo_domingo_etam_rechaza_deficit_mayor_10pct :
    dentroETAMSantoDomingoArt5 1000 900 true = true ∧
    dentroETAMSantoDomingoArt5 1000 899 true = false ∧
    dentroETAMSantoDomingoArt5 1000 500 true = false := by
  decide

theorem thm_peaje_resolucion_expulsado_post_diferido_cc6121 :
    tarifaPeajeGADCompatibleCC6121 20240531 20240531 false = true ∧
    tarifaPeajeGADCompatibleCC6121 20240601 20240601 false = false ∧
    tarifaPeajeGADCompatibleCC6121 20261216 20261216 true = true := by
  decide

example :
    ordenanzaGADCompatibleCRE .municipalOMetropolitano .usoYGestionSueloUrbano true = true ∧
    ordenanzaGADCompatibleCRE .provincial .vialidadProvincialRural true = true ∧
    ordenanzaGADCompatibleCRE .municipalOMetropolitano .tasaRetributivaServicio false = false ∧
    tarifaPeajeGADCompatibleCC6121 20240531 20240531 false = true ∧
    tarifaPeajeGADCompatibleCC6121 20240601 20240601 false = false ∧
    tarifaPeajeGADCompatibleCC6121 20261216 20261216 true = true ∧
    intervencionVerdeAzulQuitoValida true false true = true ∧
    intervencionVerdeAzulQuitoValida true false false = false ∧
    intervencionVerdeAzulQuitoValida false false false = true ∧
    tasaDesechosGuayaquilCentavosArt6Art7 299 ⟨30000⟩ ⟨10000⟩ ⟨47000⟩ = ⟨1250⟩ ∧
    tasaDesechosGuayaquilCentavosArt6Art7 300 ⟨30000⟩ ⟨10000⟩ ⟨47000⟩ = ⟨3750⟩ ∧
    tasaDesechosGuayaquilCentavosArt6Art7 301 ⟨30000⟩ ⟨10000⟩ ⟨47000⟩ = ⟨3750⟩ ∧
    baseImponibleTasaEsDirectaAlServicio true = false ∧
    baseImponibleTasaEsDirectaAlServicio false = true ∧
    fraccionamientoGuayaquilRequiereEstudioVial true = true ∧
    fraccionamientoGuayaquilRequiereEstudioVial false = false ∧
    aplicaTramiteSimplificadoETAMCuenca 1000 1030 false false = true ∧
    aplicaTramiteSimplificadoETAMCuenca 1000 1031 false false = false ∧
    aplicaTramiteSimplificadoETAMCuenca 1000 1020 true false = false ∧
    resolucionETAMCuencaEnTermino ⟨4⟩ = true ∧
    resolucionETAMCuencaEnTermino ⟨5⟩ = true ∧
    resolucionETAMCuencaEnTermino ⟨6⟩ = false ∧
    dentroETAMSantoDomingoArt5 1000 1100 true = true ∧
    dentroETAMSantoDomingoArt5 1000 1101 true = false ∧
    dentroETAMSantoDomingoArt5 1000 900 true = true ∧
    dentroETAMSantoDomingoArt5 1000 899 true = false ∧
    dentroETAMSantoDomingoArt5 1000 1050 false = false ∧
    tasaRegularizacionSantoDomingoValidaArt7 ⟨4999⟩ = false ∧
    tasaRegularizacionSantoDomingoValidaArt7 ⟨5000⟩ = true ∧
    tasaRegularizacionSantoDomingoValidaArt7 ⟨5001⟩ = false ∧
    avaluoCatastralSantoDomingo2026 ⟨5000000⟩ ⟨3000000⟩ = ⟨8000000⟩ ∧
    reformaPresupuestariaProvincialValida .traspasoCreditoMismaArea false true = true ∧
    reformaPresupuestariaProvincialValida .suplementoCredito true true = true ∧
    reformaPresupuestariaProvincialValida .suplementoCredito false true = false ∧
    reformaPresupuestariaProvincialValida .reduccionCredito true false = true := by
  decide

end LeyesEc.Fase7D.OrdenanzasGADs
