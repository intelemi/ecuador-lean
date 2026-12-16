import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonQuinsaloma

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Quinsaloma**
(R.O. S. 215, 20 de noviembre de 2007; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-quinsaloma`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonQuinsaloma

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-quinsaloma"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 20071120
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

inductive ProvinciaArt1 where
  | losRios
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaJurisdiccionArt2 where
  | quinsaloma
  | nuevaParroquiaDentroLimites
  | otraParroquiaAjena
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT2 where
  | municipioVentanas
  | municipioQuinsaloma
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPublicacionRODFU : Nat := 20071120

/-- Art. 1: creación del cantón Quinsaloma en Los Ríos con cabecera en Quinsaloma. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraQuinsaloma : Bool) : Bool :=
  match prov with
  | .losRios => cabeceraQuinsaloma
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre la parroquia Quinsaloma y demás que se crearen dentro de sus límites. -/
def enJurisdiccionCantonArt2 (p : ParroquiaJurisdiccionArt2) : Bool :=
  match p with
  | .quinsaloma | .nuevaParroquiaDentroLimites => true
  | .otraParroquiaAjena => false

/-- Art. 3: los límites del cantón Quinsaloma coinciden con los que le correspondían como parroquia. -/
def dentroLimitesCantonArt3 (enLimitesParroquiaQuinsaloma : Bool) : Bool :=
  enLimitesParroquiaQuinsaloma

/-- Art. 4: percepción de asignaciones legales correspondientes a los cantones y especiales que le beneficien. -/
def percibeAsignacionesCantonalesArt4 (generalDeLey : Bool) (especialBenefica : Bool) : Bool :=
  generalDeLey || especialBenefica

/-- Disposición Transitoria Primera: resolución por el TSE de la fecha de convocatoria para alcalde y concejales. -/
def convocatoriaTSEValidaDT1 (resuelveTSE : Bool) (paraAlcaldeYConcejales : Bool) : Bool :=
  resuelveTSE && paraAlcaldeYConcejales

/-- Disposición Transitoria Segunda: administración transitoria por el Municipio de Ventanas hasta elección de nuevas dignidades. -/
def municipioAdministradorDT2 (nuevasDignidadesElectas : Bool) : MunicipioEncargadoDT2 :=
  if nuevasDignidadesElectas then .municipioQuinsaloma else .municipioVentanas

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (2007-11-20). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Quinsaloma en la provincia de Los Ríos con cabecera cantonal en Quinsaloma."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre la parroquia Quinsaloma y las demás que se crearen dentro de sus límites."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Mantenimiento de los límites que correspondían a Quinsaloma como parroquia."
    , funcionesAsociadas := ["dentroLimitesCantonArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales que corresponden a los cantones y las especiales que le beneficien."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Resolución por el TSE de la fecha de convocatoria a elecciones para alcalde y concejales de Quinsaloma."
    , funcionesAsociadas := ["convocatoriaTSEValidaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria del nuevo cantón por el Municipio de Ventanas hasta elección de nuevas dignidades."
    , funcionesAsociadas := ["municipioAdministradorDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (20 de noviembre de 2007)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_los_rios_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_ventanas_transitorio_dt2 :
    municipioAdministradorDT2 false = .municipioVentanas ∧
    municipioAdministradorDT2 true = .municipioQuinsaloma := by
  decide

theorem thm_antes_ro_no_vigente_dfu :
    ∀ (f : Nat), f < fechaPublicacionRODFU → leyVigenteDesdeRODFU true f = false := by
  intro f hf
  unfold leyVigenteDesdeRODFU
  have hnot : ¬ (fechaPublicacionRODFU ≤ f) := by omega
  simp [hnot]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) y casos por unidad
-- ============================================================================

example :
    creacionCantonValidaArt1 .losRios true = true ∧
    creacionCantonValidaArt1 .losRios false = false ∧
    enJurisdiccionCantonArt2 .quinsaloma = true ∧
    enJurisdiccionCantonArt2 .otraParroquiaAjena = false ∧
    dentroLimitesCantonArt3 true = true ∧
    dentroLimitesCantonArt3 false = false ∧
    percibeAsignacionesCantonalesArt4 true false = true ∧
    percibeAsignacionesCantonalesArt4 false false = false ∧
    convocatoriaTSEValidaDT1 true true = true ∧
    convocatoriaTSEValidaDT1 false true = false ∧
    municipioAdministradorDT2 false = .municipioVentanas ∧
    municipioAdministradorDT2 true = .municipioQuinsaloma ∧
    leyVigenteDesdeRODFU true 20071119 = false ∧
    leyVigenteDesdeRODFU true 20071120 = true ∧
    leyVigenteDesdeRODFU true 20071121 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonQuinsaloma
