import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EspecialQueAsignaRecursosAdicionalesAlFondoDeDesarro

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Especial que asigna recursos adicionales al Fondo de Desarrollo para la Infancia**
(R.O. 122, Segundo Suplemento, 03-02-1997; 4/4 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 4 unidades oficiales (`art-1`, `art-2`, `disposicion-transitoria-unica`, `disposicion-final-unica`).
- Modela las dos fuentes adicionales (impuesto `0.5 %` = `50` bps ad-valorem CIF con exención de insumos para
  fármacos humanos y veterinarios, y remate/venta directa de mercaderías en abandono expreso y comiso administrativo) (Art. 1),
  la recaudación y depósito dentro de los `5` primeros días de cada mes en cuenta especial del INNFA en el BCE (Art. 2),
  la potestad reglamentaria presidencial dentro del plazo constitucional (DT Única) y el carácter especial/vigencia (DF Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EspecialQueAsignaRecursosAdicionalesAlFondoDeDesarro

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (4/4 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-especial-que-asigna-recursos-adicionales-al-fondo-de-desarrol"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 4
  , fechaVigenciaDesde := 19970203
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio aduanero y presupuestario del FODI / INNFA
-- ============================================================================

inductive TipoMercaderiaImportada where
  | bienGeneralGravado
  | insumoFarmacosConsumoHumano
  | insumoFarmacosVeterinarios
  deriving DecidableEq, Repr, BEq

inductive FuenteIngresoFondoInfancia where
  | impuestoCeroCincoPorCientoCIF
  | remateOVentaAbandonoExpresoComiso
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Impuesto adicional 0.5 % (50 bps) ad-valorem CIF excepto insumos farmacológicos + remate/venta directa
def tasaImpuestoAdValoremCIF_BpsArt1 : PuntosBase := ⟨50⟩ -- 0.5 %

def calcularImpuestoCIF_Art1
    (tipo : TipoMercaderiaImportada) (valorCIFCentavos : CentavosUSD) : CentavosUSD :=
  match tipo with
  | .bienGeneralGravado => ⟨aplicarPuntosBase valorCIFCentavos.valor tasaImpuestoAdValoremCIF_BpsArt1⟩
  | .insumoFarmacosConsumoHumano => ⟨0⟩
  | .insumoFarmacosVeterinarios => ⟨0⟩

-- Art. 2: Depósito dentro de los 5 primeros días del mes en cuenta especial INNFA (BCE) y destino exclusivo
def diaLimiteDepositoMensualArt2 : Dias := ⟨5⟩

def depositoFondoInfanciaValidoArt2
    (_fuente : FuenteIngresoFondoInfancia)
    (enCuentaEspecialINNFA_BCE destinoExclusivoProgramasInfancia : Bool)
    (diaDelMes : Dias) : Bool :=
  enCuentaEspecialINNFA_BCE &&
  destinoExclusivoProgramasInfancia &&
  decide (1 ≤ diaDelMes.valor && diaDelMes.valor ≤ diaLimiteDepositoMensualArt2.valor)

-- Disposición Transitoria Única: Reglamento por el Presidente de la República dentro del plazo constitucional
def reglamentoPresidenteValidoDTU (expedidoPorPresidente dentroPlazoConstitucional : Bool) : Bool :=
  expedidoPorPresidente && dentroPlazoConstitucional

-- Disposición Final Única: Carácter especial, vigencia desde R.O. y prevalencia
def leyVigenteYPrevalenteDFU (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 4/4
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_derrotable
    , resumen := "Asignación al Fondo de Desarrollo para la Infancia del 0.5 % ad-valorem CIF (derrotado para insumos de fármacos) y remate/venta por abandono/comiso."
    , funcionesAsociadas := ["tasaImpuestoAdValoremCIF_BpsArt1", "calcularImpuestoCIF_Art1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Recaudación distrital/financiera y depósito dentro de los 5 primeros días de cada mes en cuenta especial del INNFA en el BCE para programas del Fondo."
    , funcionesAsociadas := ["diaLimiteDepositoMensualArt2", "depositoFondoInfanciaValidoArt2"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Mandato al Presidente de la República para dictar el Reglamento dentro del plazo constitucional."
    , funcionesAsociadas := ["reglamentoPresidenteValidoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Carácter especial, entrada en vigencia desde publicación en el Registro Oficial y prevalencia sobre otras normas."
    , funcionesAsociadas := ["leyVigenteYPrevalenteDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_farmacos_siempre_exentos_art1 :
    ∀ (cif : CentavosUSD),
      calcularImpuestoCIF_Art1 .insumoFarmacosConsumoHumano cif = ⟨0⟩ ∧
      calcularImpuestoCIF_Art1 .insumoFarmacosVeterinarios cif = ⟨0⟩ := by
  intro cif
  exact ⟨rfl, rfl⟩

theorem thm_impuesto_cif_monotono_art1 :
    ∀ (c1 c2 : CentavosUSD),
      c1.valor ≤ c2.valor →
      (calcularImpuestoCIF_Art1 .bienGeneralGravado c1).valor ≤
      (calcularImpuestoCIF_Art1 .bienGeneralGravado c2).valor := by
  intro c1 c2 h
  exact aplicarPuntosBase_monotono c1.valor c2.valor tasaImpuestoAdValoremCIF_BpsArt1 h

theorem thm_deposito_fuera_primeros_5_dias_extemporaneo_art2 :
    ∀ (f : FuenteIngresoFondoInfancia) (d : Dias),
      5 < d.valor →
      depositoFondoInfanciaValidoArt2 f true true d = false := by
  intro f d hd
  unfold depositoFondoInfanciaValidoArt2 diaLimiteDepositoMensualArt2
  have hn : ¬(d.valor ≤ 5) := Nat.not_le.mpr hd
  simp [hn]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Tasa 0.5% = 50 bps sobre 10000 = 50
    calcularImpuestoCIF_Art1 .bienGeneralGravado ⟨10000⟩ = ⟨50⟩ ∧
    calcularImpuestoCIF_Art1 .insumoFarmacosConsumoHumano ⟨10000⟩ = ⟨0⟩ ∧
    calcularImpuestoCIF_Art1 .insumoFarmacosVeterinarios ⟨10000⟩ = ⟨0⟩ ∧
    -- Frontera días 0/1/4/5/6 del mes
    depositoFondoInfanciaValidoArt2 .impuestoCeroCincoPorCientoCIF true true ⟨0⟩ = false ∧
    depositoFondoInfanciaValidoArt2 .impuestoCeroCincoPorCientoCIF true true ⟨1⟩ = true ∧
    depositoFondoInfanciaValidoArt2 .remateOVentaAbandonoExpresoComiso true true ⟨4⟩ = true ∧
    depositoFondoInfanciaValidoArt2 .remateOVentaAbandonoExpresoComiso true true ⟨5⟩ = true ∧
    depositoFondoInfanciaValidoArt2 .impuestoCeroCincoPorCientoCIF true true ⟨6⟩ = false ∧
    -- DTU y DFU
    reglamentoPresidenteValidoDTU true true = true ∧
    reglamentoPresidenteValidoDTU true false = false ∧
    leyVigenteYPrevalenteDFU true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteYPrevalenteDFU true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EspecialQueAsignaRecursosAdicionalesAlFondoDeDesarro
