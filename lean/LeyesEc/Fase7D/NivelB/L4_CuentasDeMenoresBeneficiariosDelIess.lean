import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CuentasDeMenoresBeneficiariosDelIess

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Cuentas de Menores Beneficiarios del IESS**
(R.O. 202, 02-06-1993; 4/4 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1: inversión de recursos de la cuenta "Ahorro de Menores" en operaciones más convenientes
    del sistema financiero privado o cuentas de ahorro a los más altos índices de rentabilidad,
    bajo responsabilidad y vigilancia de las comisiones de prestaciones del IESS.
  - Art. 2: entrega al beneficiario al cumplir mayoría de edad (`18` años), con excepción para
    anticipos mensuales tomados únicamente de los réditos para educación o salud por carencia de otros recursos.
  - Disposición Transitoria Única: plazo de `60` días para reformas al Estatuto Codificado del IESS.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CuentasDeMenoresBeneficiariosDelIess

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (4/4 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-cuentas-de-menores-beneficiarios-del-iess"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 4
  , fechaVigenciaDesde := 19930602
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ModalidadEntregaArt2 where
  | entregaTotalMayoriaEdad
  | anticipoMensualDeReditos
  | denegada
  deriving DecidableEq, Repr, BEq

inductive DestinoAnticipoMenorArt2 where
  | educacion
  | salud
  | otroDestino
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def inversionCuentaAhorroMenoresValidaArt1
    (sistemaFinancieroPrivado masAltosIndicesRentabilidad vigilanciaComisionPrestaciones : Bool) : Bool :=
  sistemaFinancieroPrivado && masAltosIndicesRentabilidad && vigilanciaComisionPrestaciones

def mayoriaEdadAniosArt2 : Anios := ⟨18⟩

def evaluarEntregaRecursosArt2 (edad : Anios) (carenciaOtrosRecursos : Bool)
    (destino : DestinoAnticipoMenorArt2) (tomaSoloDeReditos : Bool) : ModalidadEntregaArt2 :=
  if edad.valor ≥ mayoriaEdadAniosArt2.valor then
    .entregaTotalMayoriaEdad
  else if carenciaOtrosRecursos && tomaSoloDeReditos &&
          (destino == .educacion || destino == .salud) then
    .anticipoMensualDeReditos
  else
    .denegada

def plazoReformaEstatutoIessDiasDTU : Dias := ⟨60⟩

def reformaEstatutoIessEnPlazoDTU (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReformaEstatutoIessDiasDTU.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 4/4
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Inversión de fondos de la cuenta Ahorro de Menores en el sistema financiero privado a máxima rentabilidad bajo vigilancia de comisiones de prestaciones."
    , funcionesAsociadas := ["inversionCuentaAhorroMenoresValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Entrega de recursos al cumplir 18 años, con excepción de entregas mensuales tomadas de los réditos para educación o salud por carencia de recursos."
    , funcionesAsociadas := ["evaluarEntregaRecursosArt2"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para que el Consejo Superior del IESS reforme el Estatuto Codificado del IESS."
    , funcionesAsociadas := ["reformaEstatutoIessEnPlazoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_mayor_18_siempre_entrega_total_art2 :
    ∀ (e : Anios) (c r : Bool) (d : DestinoAnticipoMenorArt2),
      e.valor ≥ 18 → evaluarEntregaRecursosArt2 e c d r = .entregaTotalMayoriaEdad := by
  intro e c r d he
  unfold evaluarEntregaRecursosArt2 mayoriaEdadAniosArt2
  simp [he]

theorem thm_menor_sin_redito_ni_destino_educacion_salud_denegado_art2 :
    ∀ (e : Anios) (c : Bool),
      e.valor < 18 → evaluarEntregaRecursosArt2 e c .otroDestino true = .denegada := by
  intro e c he
  unfold evaluarEntregaRecursosArt2 mayoriaEdadAniosArt2
  have hge : ¬ (e.valor ≥ 18) := by omega
  simp [hge]
  cases c <;> decide

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    inversionCuentaAhorroMenoresValidaArt1 true true true = true ∧
    -- Art. 2: mayoría de edad 18 años (17 / 18 / 19)
    evaluarEntregaRecursosArt2 ⟨17⟩ false .educacion true = .denegada ∧
    evaluarEntregaRecursosArt2 ⟨17⟩ true .educacion true = .anticipoMensualDeReditos ∧
    evaluarEntregaRecursosArt2 ⟨17⟩ true .salud false = .denegada ∧
    evaluarEntregaRecursosArt2 ⟨17⟩ true .otroDestino true = .denegada ∧
    evaluarEntregaRecursosArt2 ⟨18⟩ false .otroDestino false = .entregaTotalMayoriaEdad ∧
    evaluarEntregaRecursosArt2 ⟨19⟩ false .otroDestino false = .entregaTotalMayoriaEdad ∧
    -- DTU: 60 días (59 / 60 / 61) y DFU
    reformaEstatutoIessEnPlazoDTU ⟨59⟩ = true ∧
    reformaEstatutoIessEnPlazoDTU ⟨60⟩ = true ∧
    reformaEstatutoIessEnPlazoDTU ⟨61⟩ = false ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CuentasDeMenoresBeneficiariosDelIess
