import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EspecialQueReincorporaAlPersonalDeLaExPoliciaMilitar

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Especial que reincorpora al personal de la ex-Policía Militar Aduanera al Servicio de Vigilancia Aduanera**
(R.O. 130, 14-08-1997; 2/2 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 2 unidades oficiales (`art-1`, `art-2`).
- Modela la facultad del Gerente General de la CAE según necesidades del Servicio de Vigilancia Aduanera para
  reincorporar a oficiales y tropa de la ex-PMA cuyo tiempo de servicio no exceda de 15 años (`≤ 15`), egresados
  de la Escuela de Formación institucional y que desistan de acciones legales, con ubicación en sus promociones
  y sujeción a la Ley Orgánica de Aduanas (Art. 1), así como la restitución de valores recibidos por bono de subsidio
  familiar mediante descuentos mensuales de remuneraciones (Art. 2).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EspecialQueReincorporaAlPersonalDeLaExPoliciaMilitar

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (2/2 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-especial-que-reincorpora-al-personal-de-la-ex-policia-militar"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 2
  , fechaVigenciaDesde := 19970814
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  ]

-- ============================================================================
-- 2. Tipos de dominio aduanero y de personal
-- ============================================================================

inductive RangoExPMA where
  | oficial
  | tropa
  | personalCivilSinRangoPMA
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Facultad Gerente General CAE; servicio ≤ 15 años, egresado Escuela de Formación, desistimiento acciones legales
def topeAniosServicioReincorporacionArt1 : Anios := ⟨15⟩

def esElegibleReincorporacionAduaneraArt1
    (necesidadServicioVigilanciaAduanera : Bool)
    (rango : RangoExPMA)
    (aniosServicio : Anios)
    (egresadoEscuelaFormacion desistioAccionesLegales : Bool) : Bool :=
  necesidadServicioVigilanciaAduanera &&
  (rango != .personalCivilSinRangoPMA) &&
  decide (aniosServicio.valor ≤ topeAniosServicioReincorporacionArt1.valor) &&
  egresadoEscuelaFormacion &&
  desistioAccionesLegales

-- Art. 2: Restitución del bono de subsidio familiar mediante descuentos mensuales de remuneraciones
def saldoPendienteSubsidioTrasDescuentoArt2
    (reincorporado : Bool) (saldoBonoSubsidioFamiliar descuentoMensualRemuneracion : Nat) : Nat :=
  if !reincorporado then
    0
  else
    saldoBonoSubsidioFamiliar - descuentoMensualRemuneracion

def modalidadRestitucionValidaArt2
    (descuentoMensualDeRemuneraciones : Bool) : Bool :=
  descuentoMensualDeRemuneraciones

-- ============================================================================
-- 4. Clasificación exhaustiva 2/2
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Facultad del Gerente General de la CAE para reincorporar a oficiales y tropa ex-PMA con ≤ 15 años de servicio, egresados de la Escuela y con desistimiento de acciones legales."
    , funcionesAsociadas := ["topeAniosServicioReincorporacionArt1", "esElegibleReincorporacionAduaneraArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Deber de los reincorporados de restituir el bono de subsidio familiar mediante descuentos mensuales de sus remuneraciones."
    , funcionesAsociadas := ["saldoPendienteSubsidioTrasDescuentoArt2", "modalidadRestitucionValidaArt2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_excede_15_anios_no_elegible_art1 :
    ∀ (nec : Bool) (r : RangoExPMA) (a : Anios) (eg des : Bool),
      15 < a.valor →
      esElegibleReincorporacionAduaneraArt1 nec r a eg des = false := by
  intro nec r a eg des ha
  unfold esElegibleReincorporacionAduaneraArt1 topeAniosServicioReincorporacionArt1
  have hn : ¬(a.valor ≤ 15) := Nat.not_le.mpr ha
  simp [hn]

theorem thm_descuento_mensual_reduce_saldo_subsidio_art2 :
    ∀ (saldo desc : Nat),
      saldoPendienteSubsidioTrasDescuentoArt2 true saldo desc ≤ saldo := by
  intro saldo desc
  unfold saldoPendienteSubsidioTrasDescuentoArt2
  exact Nat.sub_le saldo desc

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Frontera ≤ 15 años: 14, 15 -> true; 16 -> false
    esElegibleReincorporacionAduaneraArt1 true .oficial ⟨14⟩ true true = true ∧
    esElegibleReincorporacionAduaneraArt1 true .tropa ⟨15⟩ true true = true ∧
    esElegibleReincorporacionAduaneraArt1 true .oficial ⟨16⟩ true true = false ∧
    esElegibleReincorporacionAduaneraArt1 true .personalCivilSinRangoPMA ⟨10⟩ true true = false ∧
    esElegibleReincorporacionAduaneraArt1 true .tropa ⟨10⟩ true false = false ∧
    -- Art. 2
    saldoPendienteSubsidioTrasDescuentoArt2 true 1000 250 = 750 ∧
    saldoPendienteSubsidioTrasDescuentoArt2 false 1000 250 = 0 ∧
    modalidadRestitucionValidaArt2 true = true ∧
    modalidadRestitucionValidaArt2 false = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EspecialQueReincorporaAlPersonalDeLaExPoliciaMilitar
