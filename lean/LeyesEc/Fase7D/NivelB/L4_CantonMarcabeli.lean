import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonMarcabeli

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Marcabelí**
(R.O. 429, 06 de mayo de 1986; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonMarcabeli

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-marcabeli"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19860506
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ParroquiaMarcabeli where
  | marcabeli
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive RumboCardinal where
  | norte
  | sur
  | este
  | oeste
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación en Provincia de El Oro, cabecera parroquia de Marcabelí
def esCabeceraCantonalElOroArt1 (p : ParroquiaMarcabeli) (enElOro : Bool) : Bool :=
  match p with
  | .marcabeli => enElOro
  | .otraParroquia => false

-- Art. 2: Jurisdicción comprende la parroquia Marcabelí
def integraJurisdiccionMarcabeliArt2 (p : ParroquiaMarcabeli) : Bool :=
  match p with
  | .marcabeli => true
  | .otraParroquia => false

-- Art. 3: Límites cardinales
def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Cordillera de Platanillos hasta el cerro de El Oso"
  | .sur => "Río Puyango aguas arriba hasta la desembocadura del río Balsas"
  | .este => "Río Balsas hasta quebrada La Esperanza, su origen y línea recta a la cordillera de Platanillos"
  | .oeste => "Cerro de El Oso, cordillera de La Aldea y quebrada de La Aldea hasta su desembocadura en el río Puyango"

-- Art. 4: Asignación Decreto 1979 + aporte anual de 30'000.000 sucres con cargo al Fondo Nacional de Participaciones
def aporteAnualSucresArt4 : Nat := 30000000

def aporteAnualSuficienteSucresArt4 (montoSucres : Nat) (conCargoFNP : Bool) : Bool :=
  conCargoFNP && decide (montoSucres ≥ aporteAnualSucresArt4)

-- Disposición Transitoria Única: TSE convoca elecciones de Concejales en el plazo de 90 días desde vigencia
def plazoConvocatoriaEleccionesDiasDTU : Dias := ⟨90⟩

def convocatoriaEleccionesEnPlazoDTU (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaEleccionesDiasDTU.valor)

-- Disposición Final Única: vigencia desde publicación en R.O. (1986-05-06)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨1986, 5, 6⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Marcabelí en la provincia de El Oro con cabecera cantonal en la parroquia de Marcabelí."
    , funcionesAsociadas := ["esCabeceraCantonalElOroArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa integrada por la parroquia Marcabelí."
    , funcionesAsociadas := ["integraJurisdiccionMarcabeliArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fijación de límites territoriales del Cantón Marcabelí al Norte, Sur, Este y Oeste."
    , funcionesAsociadas := ["descripcionLinderoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aporte anual de treinta millones de sucres con cargo al Fondo Nacional de Participaciones adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualSucresArt4", "aporteAnualSuficienteSucresArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la vigencia para que el Tribunal Supremo Electoral convoque a elecciones de Concejales."
    , funcionesAsociadas := ["plazoConvocatoriaEleccionesDiasDTU", "convocatoriaEleccionesEnPlazoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la fecha de su publicación en el Registro Oficial (6 de mayo de 1986)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cabecera_integra_jurisdiccion_art2 :
    ∀ (p : ParroquiaMarcabeli) (b : Bool),
      esCabeceraCantonalElOroArt1 p b = true → integraJurisdiccionMarcabeliArt2 p = true := by
  intro p b h
  cases p <;> simp_all [esCabeceraCantonalElOroArt1, integraJurisdiccionMarcabeliArt2]

theorem thm_convocatoria_fuera_de_90_dias_invalida_dtu :
    ∀ (d : Dias),
      d.valor > 90 →
      convocatoriaEleccionesEnPlazoDTU d = false := by
  intro d hd
  unfold convocatoriaEleccionesEnPlazoDTU plazoConvocatoriaEleccionesDiasDTU
  simp [Nat.not_le_of_gt hd]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esCabeceraCantonalElOroArt1 .marcabeli true = true ∧
    integraJurisdiccionMarcabeliArt2 .marcabeli = true ∧
    integraJurisdiccionMarcabeliArt2 .otraParroquia = false ∧
    (descripcionLinderoArt3 .norte).length > 0 ∧
    -- Art. 4 (29999999 / 30000000 / 30000001)
    aporteAnualSuficienteSucresArt4 29999999 true = false ∧
    aporteAnualSuficienteSucresArt4 30000000 true = true ∧
    aporteAnualSuficienteSucresArt4 30000001 true = true ∧
    -- DTU (89 / 90 / 91 días)
    convocatoriaEleccionesEnPlazoDTU ⟨89⟩ = true ∧
    convocatoriaEleccionesEnPlazoDTU ⟨90⟩ = true ∧
    convocatoriaEleccionesEnPlazoDTU ⟨91⟩ = false ∧
    -- DFU
    leyVigenteEnFechaDFU ⟨1986, 5, 5⟩ = false ∧
    leyVigenteEnFechaDFU ⟨1986, 5, 6⟩ = true ∧
    leyVigenteEnFechaDFU ⟨1986, 5, 7⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonMarcabeli
