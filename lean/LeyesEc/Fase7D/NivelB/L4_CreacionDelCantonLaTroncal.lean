import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonLaTroncal

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Creación del Cantón la Troncal**
(R.O. 584, 22 de septiembre de 1983; 7/7 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonLaTroncal

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "creacion-del-canton-la-troncal"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19830922
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ParroquiaLaTroncalArt2 where
  | manuelJCalle
  | panchoNegro
  | laTroncal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def provinciaCantonArt1 : String := "Cañar"
def cabeceraCantonalArt1 : String := "La Troncal"

def perteneceJurisdiccionArt2 (_p : ParroquiaLaTroncalArt2) : Bool :=
  true

def limitesVigentesProvisionalesArt3 (limitesDefinitivosFijados : Bool) (enOrdenanzaParroquial : Bool) : Bool :=
  if limitesDefinitivosFijados then true else enOrdenanzaParroquial

def aporteAnualSucresArt4 : Nat := 10000000

def financiamientoAnualLaTroncalArt4 (esMunicipioLaTroncal conFondoParticipaciones : Bool) : Nat :=
  if esMunicipioLaTroncal && conFondoParticipaciones then aporteAnualSucresArt4 else 0

def delegadosPorProvinciaComisionDT1 : Nat := 3
def plazoProyectoLimitesDiasDT1 : Dias := ⟨180⟩

def comisionLimitesValidaEnPlazoDT1
    (delegadosGuayas delegadosCanar : Nat) (diasDesdeInstalacion : Dias) : Bool :=
  decide (delegadosGuayas == delegadosPorProvinciaComisionDT1) &&
  decide (delegadosCanar == delegadosPorProvinciaComisionDT1) &&
  decide (diasDesdeInstalacion.valor ≤ plazoProyectoLimitesDiasDT1.valor)

def convocaEleccionesConcejalesArt149DT2 (esTSE : Bool) : Bool :=
  esTSE

def leyVigenteDesdePromulgacionDFU (promulgada : Bool) (diaActual diaPromulgacion : Dias) : Bool :=
  promulgada && decide (diaPromulgacion.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón La Troncal en la provincia del Cañar con cabecera cantonal La Troncal."
    , funcionesAsociadas := ["provinciaCantonArt1", "cabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de las parroquias Manuel J. Calle, Pancho Negro y La Troncal."
    , funcionesAsociadas := ["perteneceJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Ejercicio jurisdiccional provisional dentro de los límites de las ordenanzas de creación parroquiales hasta fijación definitiva."
    , funcionesAsociadas := ["limitesVigentesProvisionalesArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aporte anual de S/. 10.000.000 con cargo al Fondo Nacional de Participaciones adicional al Decreto Legislativo de 1979."
    , funcionesAsociadas := ["aporteAnualSucresArt4", "financiamientoAnualLaTroncalArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Comisión especial multipartidista con 3 delegados de Guayas y 3 de Cañar y plazo de 180 días calendario para presentar límites definitivos."
    , funcionesAsociadas := ["delegadosPorProvinciaComisionDT1", "plazoProyectoLimitesDiasDT1", "comisionLimitesValidaEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Facultad especial del TSE conforme al Art. 149 de la Ley de Elecciones para elegir concejales."
    , funcionesAsociadas := ["convocaEleccionesConcejalesArt149DT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la fecha de su promulgación."
    , funcionesAsociadas := ["leyVigenteDesdePromulgacionDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_comision_fuera_180_dias_incumple_dt1 :
    ∀ (dg dc : Nat) (d : Dias),
      d.valor > 180 →
      comisionLimitesValidaEnPlazoDT1 dg dc d = false := by
  intro dg dc d hd
  unfold comisionLimitesValidaEnPlazoDT1 plazoProyectoLimitesDiasDT1
  simp [decide_eq_false_iff_not]
  intro _ _
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    provinciaCantonArt1 = "Cañar" ∧
    cabeceraCantonalArt1 = "La Troncal" ∧
    perteneceJurisdiccionArt2 .panchoNegro = true ∧
    limitesVigentesProvisionalesArt3 false true = true ∧
    limitesVigentesProvisionalesArt3 false false = false ∧
    financiamientoAnualLaTroncalArt4 true true = 10000000 ∧
    financiamientoAnualLaTroncalArt4 false true = 0 ∧
    -- Fronteras DT1: 2/3/4 delegados y 179/180/181 días
    comisionLimitesValidaEnPlazoDT1 2 3 ⟨180⟩ = false ∧
    comisionLimitesValidaEnPlazoDT1 3 3 ⟨179⟩ = true ∧
    comisionLimitesValidaEnPlazoDT1 3 3 ⟨180⟩ = true ∧
    comisionLimitesValidaEnPlazoDT1 3 3 ⟨181⟩ = false ∧
    comisionLimitesValidaEnPlazoDT1 4 3 ⟨180⟩ = false ∧
    convocaEleccionesConcejalesArt149DT2 true = true ∧
    leyVigenteDesdePromulgacionDFU true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdePromulgacionDFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonLaTroncal
