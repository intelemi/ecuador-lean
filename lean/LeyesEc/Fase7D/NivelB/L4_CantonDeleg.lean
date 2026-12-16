import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonDeleg

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Déleg**
(R.O. 884, 27 de febrero de 1992; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-deleg`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonDeleg

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-deleg"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19920227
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
  | canar
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaJurisdiccionArt2 where
  | deleg
  | solano
  | nuevaParroquiaCreada
  | otraParroquiaAjena
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipioAzogues
  | municipioDeleg
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPublicacionRODFU : Nat := 19920227

/-- Art. 1: creación del cantón Déleg en la provincia del Cañar con cabecera en Déleg. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraDeleg : Bool) : Bool :=
  match prov with
  | .canar => cabeceraDeleg
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre parroquias de Déleg, Solano y las que se crearen. -/
def enJurisdiccionCantonArt2 (p : ParroquiaJurisdiccionArt2) : Bool :=
  match p with
  | .deleg | .solano | .nuevaParroquiaCreada => true
  | .otraParroquiaAjena => false

/-- Art. 3: los límites del cantón coinciden con los de las actuales parroquias de Déleg y Solano. -/
def dentroLimitesCantonArt3 (enLimitesParroquiaDeleg : Bool) (enLimitesParroquiaSolano : Bool) : Bool :=
  enLimitesParroquiaDeleg || enLimitesParroquiaSolano

/-- Art. 4: asignaciones que por ley benefician a los cantones y especiales correspondientes. -/
def percibeAsignacionesCantonalesArt4 (generalCantonal : Bool) (especial : Bool) : Bool :=
  generalCantonal || especial

/-- Disposición Transitoria Primera: administración de Déleg y Solano a cargo del Municipio de Azogues hasta elección de dignidades. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioDeleg else .municipioAzogues

/-- Disposición Transitoria Segunda: convocatoria del TSE para Presidente y concejales del cantón Déleg. -/
def convocatoriaTSEValidaDT2 (convocaTSE : Bool) (conformeALey : Bool) : Bool :=
  convocaTSE && conformeALey

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1992-02-27). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Déleg en la provincia del Cañar con cabecera cantonal en Déleg."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de las parroquias de Déleg, Solano y las que se crearen."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Remisión de límites cantonales a los límites de las actuales parroquias de Déleg y Solano."
    , funcionesAsociadas := ["dentroLimitesCantonArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales que benefician a los cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración provisional de Déleg y Solano a cargo del Municipio de Azogues hasta elección de dignidades."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria del Tribunal Supremo Electoral para elecciones de Presidente y concejales de Déleg."
    , funcionesAsociadas := ["convocatoriaTSEValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (27 de febrero de 1992)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_canar_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_deleg_y_solano_incluidas_art2 :
    enJurisdiccionCantonArt2 .deleg = true ∧
    enJurisdiccionCantonArt2 .solano = true := by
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
    creacionCantonValidaArt1 .canar true = true ∧
    creacionCantonValidaArt1 .canar false = false ∧
    enJurisdiccionCantonArt2 .deleg = true ∧
    enJurisdiccionCantonArt2 .solano = true ∧
    enJurisdiccionCantonArt2 .otraParroquiaAjena = false ∧
    dentroLimitesCantonArt3 true false = true ∧
    dentroLimitesCantonArt3 false true = true ∧
    dentroLimitesCantonArt3 false false = false ∧
    percibeAsignacionesCantonalesArt4 true false = true ∧
    percibeAsignacionesCantonalesArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipioAzogues ∧
    municipioAdministradorDT1 true = .municipioDeleg ∧
    convocatoriaTSEValidaDT2 true true = true ∧
    convocatoriaTSEValidaDT2 true false = false ∧
    leyVigenteDesdeRODFU true 19920226 = false ∧
    leyVigenteDesdeRODFU true 19920227 = true ∧
    leyVigenteDesdeRODFU true 19920228 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonDeleg
