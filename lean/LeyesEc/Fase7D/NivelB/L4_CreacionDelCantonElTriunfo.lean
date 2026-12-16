import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonElTriunfo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Creación del Cantón el Triunfo**
(R.O. 584, 22 de septiembre de 1983; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonElTriunfo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "creacion-del-canton-el-triunfo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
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
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ParroquiaElTriunfo where
  | elTriunfo
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive RegimenLimitesArt3 where
  | limitesOrdenanzaParroquia
  | limitesCantonalesDefinitivos
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del Cantón El Triunfo en la provincia del Guayas, cabecera El Triunfo
def esCabeceraCantonalGuayasArt1 (p : ParroquiaElTriunfo) (enGuayas : Bool) : Bool :=
  match p with
  | .elTriunfo => enGuayas
  | .otraParroquia => false

-- Art. 2: Jurisdicción comprende la parroquia El Triunfo
def integraJurisdiccionElTriunfoArt2 (p : ParroquiaElTriunfo) : Bool :=
  match p with
  | .elTriunfo => true
  | .otraParroquia => false

-- Art. 3: Mientras no se fijen límites cantonales definitivos, rigen límites de ordenanza parroquial
def regimenLimitesAplicableArt3 (limitesDefinitivosFijados : Bool) : RegimenLimitesArt3 :=
  if limitesDefinitivosFijados then .limitesCantonalesDefinitivos
  else .limitesOrdenanzaParroquia

-- Art. 4: Asignación Decreto 1979 + aporte anual de 10'000.000 sucres del Fondo Nacional de Participaciones
def aporteAnualSucresArt4 : Nat := 10000000

def aporteAnualSuficienteSucresArt4 (montoSucres : Nat) (conCargoFNP : Bool) : Bool :=
  conCargoFNP && decide (montoSucres ≥ aporteAnualSucresArt4)

-- Disposición Transitoria Primera: comisión multipartidista con 3 delegados por Guayas y 3 por Cañar; plazo 180 días calendario
def delegadosPorConsejoProvincialDT1 : Nat := 3
def plazoProyectoLimitesDiasDT1 : Dias := ⟨180⟩

def comisionYPlazoValidosDT1 (delegadosGuayas delegadosCanar : Nat) (diasDesdeInstalacion : Dias) : Bool :=
  decide (delegadosGuayas == delegadosPorConsejoProvincialDT1) &&
  decide (delegadosCanar == delegadosPorConsejoProvincialDT1) &&
  decide (diasDesdeInstalacion.valor ≤ plazoProyectoLimitesDiasDT1.valor)

-- Disposición Transitoria Segunda: TSE aplica Art. 149 de la Ley de Elecciones
def eleccionConcejalesConformeArt149DT2 (aplicaArt149LeyElecciones : Bool) : Bool :=
  aplicaArt149LeyElecciones

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón El Triunfo en la provincia del Guayas con cabecera cantonal en El Triunfo."
    , funcionesAsociadas := ["esCabeceraCantonalGuayasArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprendida por la parroquia El Triunfo."
    , funcionesAsociadas := ["integraJurisdiccionElTriunfoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Ejercicio jurisdiccional transitorio dentro de los límites de la ordenanza parroquial hasta que se fijen límites cantonales definitivos."
    , funcionesAsociadas := ["regimenLimitesAplicableArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aporte anual de diez millones de sucres con aplicación al Fondo Nacional de Participaciones adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualSucresArt4", "aporteAnualSuficienteSucresArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Comisión especial multipartidista integrada con 3 delegados de Guayas y 3 de Cañar y plazo de 180 días calendario para presentar proyecto de límites definitivos."
    , funcionesAsociadas := ["delegadosPorConsejoProvincialDT1", "plazoProyectoLimitesDiasDT1", "comisionYPlazoValidosDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Aplicación por el Tribunal Supremo Electoral del Art. 149 de la Ley de Elecciones para elegir concejales de El Triunfo."
    , funcionesAsociadas := ["eleccionConcejalesConformeArt149DT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_ordenanza_parroquial_rige_antes_de_limites_art3 :
    regimenLimitesAplicableArt3 false = .limitesOrdenanzaParroquia ∧
    regimenLimitesAplicableArt3 true = .limitesCantonalesDefinitivos := by
  exact ⟨rfl, rfl⟩

theorem thm_comision_fuera_de_180_dias_incumple_dt1 :
    ∀ (dg dc : Nat) (d : Dias),
      d.valor > 180 →
      comisionYPlazoValidosDT1 dg dc d = false := by
  intro dg dc d hd
  unfold comisionYPlazoValidosDT1 plazoProyectoLimitesDiasDT1
  simp [Nat.not_le_of_gt hd]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esCabeceraCantonalGuayasArt1 .elTriunfo true = true ∧
    integraJurisdiccionElTriunfoArt2 .elTriunfo = true ∧
    integraJurisdiccionElTriunfoArt2 .otraParroquia = false ∧
    regimenLimitesAplicableArt3 false = .limitesOrdenanzaParroquia ∧
    regimenLimitesAplicableArt3 true = .limitesCantonalesDefinitivos ∧
    -- Art. 4 (9999999 / 10000000 / 10000001)
    aporteAnualSuficienteSucresArt4 9999999 true = false ∧
    aporteAnualSuficienteSucresArt4 10000000 true = true ∧
    aporteAnualSuficienteSucresArt4 10000001 true = true ∧
    -- DT1 (2/3/4 delegados; 179/180/181 días)
    comisionYPlazoValidosDT1 2 3 ⟨180⟩ = false ∧
    comisionYPlazoValidosDT1 3 3 ⟨180⟩ = true ∧
    comisionYPlazoValidosDT1 4 3 ⟨180⟩ = false ∧
    comisionYPlazoValidosDT1 3 3 ⟨179⟩ = true ∧
    comisionYPlazoValidosDT1 3 3 ⟨181⟩ = false ∧
    eleccionConcejalesConformeArt149DT2 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonElTriunfo
