import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EspecialDeReestructuracionDelProgramaDeViviendaDeInt

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Especial de Reestructuración del Programa de Vivienda de Interés Social "Un Solo Toque"**
(R.O. 346, Suplemento, 24-06-1998; 4/4 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 4 unidades oficiales (`art-1` a `art-4`).
- Modela la base de cálculo del reembolso de inversiones por el MIDUVI (base `9'000.000` sucres + obras adicionales
  justificadas + interés anual de `45.96 %` = `4596` bps desde el día `115` desde el Convenio de Autorización) (Art. 1),
  el plazo máximo de `30` días para liquidación/entrega de recursos y de `3` días para el pago neto del BEV
  deduciendo deudas al sistema financiero nacional (Art. 2), la sustitución y deducción del Subsidio Habitacional del DE 217
  (Art. 3), y el carácter especial, prevalencia y derogatoria expresa del DE 217 (Art. 4).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EspecialDeReestructuracionDelProgramaDeViviendaDeInt

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (4/4 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-especial-de-reestructuracion-del-programa-de-vivienda-de-inte"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 4
  , fechaVigenciaDesde := 19980624
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  ]

-- ============================================================================
-- 2. Tipos de dominio habitacional y financiero
-- ============================================================================

inductive DecretoSubsidioEstado where
  | decretoEjecutivo217_1996
  | otroDecretoVigente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Base 9'000.000 sucres + obras adicionales + interés 45.96 % anual (4596 bps) desde día 115
def baseAutorizadaSucresArt1 : Nat := 9000000
def tasaInteresAnualBpsArt1 : PuntosBase := ⟨4596⟩ -- 45.96 %
def diaInicioInteresDesdeConvenioArt1 : Dias := ⟨115⟩
def baseDiasAnualesArt1 : Nat := 365

def calcularMontoReembolsoSucresArt1
    (convenioVigente noHaRecuperadoInversion : Bool)
    (obrasAdicionalesSucres : Nat)
    (diaReembolsoDesdeConvenio : Dias) : Nat :=
  if !(convenioVigente && noHaRecuperadoInversion) then
    0
  else
    let capital := baseAutorizadaSucresArt1 + obrasAdicionalesSucres
    let diasInteres :=
      if diaReembolsoDesdeConvenio.valor ≥ diaInicioInteresDesdeConvenioArt1.valor then
        diaReembolsoDesdeConvenio.valor - diaInicioInteresDesdeConvenioArt1.valor
      else
        0
    let interes := aplicarPuntosBaseProrrateo capital tasaInteresAnualBpsArt1 diasInteres baseDiasAnualesArt1
    capital + interes

-- Art. 2: Plazo máximo 30 días para liquidación/entrega y 3 días para entrega del BEV deduciendo deudas SFN
def plazoMaximoLiquidacionYEntregaDiasArt2 : Dias := ⟨30⟩
def plazoEntregaBEVDiasArt2 : Dias := ⟨3⟩

def liquidacionYEntregaEnPlazoArt2
    (diasLiquidacionYEntrega diasEntregaBEV : Dias) : Bool :=
  decide (diasLiquidacionYEntrega.valor ≤ plazoMaximoLiquidacionYEntregaDiasArt2.valor) &&
  decide (diasEntregaBEV.valor ≤ plazoEntregaBEVDiasArt2.valor)

def netoEntregadoAlBeneficiarioArt2 (reembolsoTotal deudaSistemaFinanciero : Nat) : Nat :=
  reembolsoTotal - deudaSistemaFinanciero

-- Art. 3: Sustitución del Subsidio Habitacional DE 217 y deducción del precio final de venta BEV
def precioFinalVentaViviendaBEVArt3 (precioBaseVivienda valorReembolsoSustitutivo : Nat) : Nat :=
  precioBaseVivienda - valorReembolsoSustitutivo

-- Art. 4: Carácter especial, prevalencia y derogatoria expresa del DE 217 de 25-10-1996
def decretoVigenteTrasArt4 (decr : DecretoSubsidioEstado) : Bool :=
  match decr with
  | .decretoEjecutivo217_1996 => false
  | .otroDecretoVigente => true

-- ============================================================================
-- 4. Clasificación exhaustiva 4/4
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Reembolso de inversiones por el BEV calculado por MIDUVI sobre 9'000.000 sucres más obras e interés del 45.96 % desde el día 115."
    , funcionesAsociadas := ["baseAutorizadaSucresArt1", "tasaInteresAnualBpsArt1", "diaInicioInteresDesdeConvenioArt1", "baseDiasAnualesArt1", "calcularMontoReembolsoSucresArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Deducción y pago directo de deudas al sistema financiero en 3 días tras liquidación MIDUVI y entrega de recursos (máx. 30 días)."
    , funcionesAsociadas := ["plazoMaximoLiquidacionYEntregaDiasArt2", "plazoEntregaBEVDiasArt2", "liquidacionYEntregaEnPlazoArt2", "netoEntregadoAlBeneficiarioArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Sustitución del Subsidio Habitacional del DE 217 y deducción de su valor del precio de venta final de las viviendas por el BEV."
    , funcionesAsociadas := ["precioFinalVentaViviendaBEVArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Carácter especial, prevalencia normativa y derogatoria expresa del Decreto Ejecutivo No. 217 de 25-10-1996."
    , funcionesAsociadas := ["decretoVigenteTrasArt4"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_antes_dia_115_sin_intereses_art1 :
    ∀ (obras : Nat) (d : Dias),
      d.valor ≤ 115 →
      calcularMontoReembolsoSucresArt1 true true obras d = 9000000 + obras := by
  intro obras d hd
  unfold calcularMontoReembolsoSucresArt1 baseAutorizadaSucresArt1 diaInicioInteresDesdeConvenioArt1
    aplicarPuntosBaseProrrateo baseDiasAnualesArt1
  by_cases hge : 115 ≤ d.valor
  · have heq : d.valor = 115 := Nat.le_antisymm hd hge
    simp [heq]
  · simp [hge]

theorem thm_plazos_art2_acotados :
    ∀ (d1 d2 : Dias),
      liquidacionYEntregaEnPlazoArt2 d1 d2 = true →
      d1.valor ≤ 30 ∧ d2.valor ≤ 3 := by
  intro d1 d2 h
  unfold liquidacionYEntregaEnPlazoArt2 plazoMaximoLiquidacionYEntregaDiasArt2 plazoEntregaBEVDiasArt2 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Frontera día 114/115/116 y día 480 (365 días de interés = 45.96% exacto de 10'000.000 = 4'596.000)
    calcularMontoReembolsoSucresArt1 true true 1000000 ⟨114⟩ = 10000000 ∧
    calcularMontoReembolsoSucresArt1 true true 1000000 ⟨115⟩ = 10000000 ∧
    calcularMontoReembolsoSucresArt1 true true 1000000 ⟨116⟩ = 10012591 ∧
    calcularMontoReembolsoSucresArt1 true true 1000000 ⟨480⟩ = 14596000 ∧
    -- Frontera plazos 29/30/31 y 2/3/4
    liquidacionYEntregaEnPlazoArt2 ⟨29⟩ ⟨2⟩ = true ∧
    liquidacionYEntregaEnPlazoArt2 ⟨30⟩ ⟨3⟩ = true ∧
    liquidacionYEntregaEnPlazoArt2 ⟨31⟩ ⟨3⟩ = false ∧
    liquidacionYEntregaEnPlazoArt2 ⟨30⟩ ⟨4⟩ = false ∧
    -- Neto, precio final BEV y derogatoria DE 217
    netoEntregadoAlBeneficiarioArt2 10000000 3000000 = 7000000 ∧
    precioFinalVentaViviendaBEVArt3 15000000 9000000 = 6000000 ∧
    decretoVigenteTrasArt4 .decretoEjecutivo217_1996 = false ∧
    decretoVigenteTrasArt4 .otroDecretoVigente = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EspecialDeReestructuracionDelProgramaDeViviendaDeInt
