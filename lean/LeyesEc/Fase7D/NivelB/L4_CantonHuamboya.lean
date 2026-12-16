import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonHuamboya

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Huamboya**
(R.O. 844, 2 de enero de 1992; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-huamboya`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonHuamboya

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-huamboya"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19920102
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaArt1 where
  | moronaSantiago
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaJurisdiccionArt2 where
  | huamboya
  | chiguaza
  | nuevaParroquiaCreada
  | otraParroquiaAjena
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norteYEste
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive CantonAdministradorDT1 where
  | cantonPalora
  | municipioHuamboya
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

/-- Art. 1: creación del cantón Huamboya en Morona Santiago con cabecera en Huamboya. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraHuamboya : Bool) : Bool :=
  match prov with
  | .moronaSantiago => cabeceraHuamboya
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre Huamboya, Chiguaza y parroquias que se crearen. -/
def enJurisdiccionCantonArt2 (p : ParroquiaJurisdiccionArt2) : Bool :=
  match p with
  | .huamboya | .chiguaza | .nuevaParroquiaCreada => true
  | .otraParroquiaAjena => false

/-- Art. 3: límites cardinales del cantón desde la unión de la Cordillera Oriental de los Andes y de Huamboya. -/
def linderoCantonalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norteYEste | .sur | .oeste => enPoligonoOficial

/-- Art. 4: creación de la parroquia Pablo Sexto dentro de la jurisdicción cantonal de Huamboya con sus linderos. -/
def creacionParroquiaPabloSextoValidaArt4
    (dentroDeCantonHuamboya : Bool) (linderosCerrados : Bool) : Bool :=
  dentroDeCantonHuamboya && linderosCerrados

/-- Art. 5: percepción de asignaciones legales que benefician a los cantones y especiales correspondientes. -/
def percibeAsignacionesCantonalesArt5 (generalCantonal : Bool) (especial : Bool) : Bool :=
  generalCantonal || especial

/-- Disposición Transitoria Primera: administración de Huamboya, Chiguaza y Pablo Sexto por Palora hasta posesión del Presidente y concejales. -/
def cantonAdministradorDT1 (presidenteYConcejalesPosesionados : Bool) : CantonAdministradorDT1 :=
  if presidenteYConcejalesPosesionados then .municipioHuamboya else .cantonPalora

/-- Disposición Transitoria Segunda: determinación de fechas de convocatoria y realización electoral por el TSE. -/
def convocatoriaEleccionesTSEDT2 (determinaTSE : Bool) (conformeALey : Bool) : Bool :=
  determinaTSE && conformeALey

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Huamboya en la provincia de Morona Santiago con cabecera cantonal en Huamboya."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de Huamboya, Chiguaza y las parroquias que se crearen."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites cantonales por las cordilleras Oriental de los Andes y de Huamboya, cerro El Altar y río Ventanas."
    , funcionesAsociadas := ["linderoCantonalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Creación y linderación de la parroquia Pablo Sexto dentro de la jurisdicción cantonal de Huamboya."
    , funcionesAsociadas := ["creacionParroquiaPabloSextoValidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales que benefician a los cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt5"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria de Huamboya, Chiguaza y Pablo Sexto por el cantón Palora hasta posesión de autoridades elegidas."
    , funcionesAsociadas := ["cantonAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Determinación por el Tribunal Supremo Electoral de fechas de convocatoria y realización de elecciones municipales."
    , funcionesAsociadas := ["convocatoriaEleccionesTSEDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_morona_santiago_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_huamboya_y_chiguaza_art2 :
    enJurisdiccionCantonArt2 .huamboya = true ∧
    enJurisdiccionCantonArt2 .chiguaza = true := by
  decide

theorem thm_pablo_sexto_requiere_jurisdiccion_huamboya_art4 :
    ∀ (l : Bool), creacionParroquiaPabloSextoValidaArt4 false l = false := by
  intro l
  rfl

theorem thm_palora_administra_antes_posesion_dt1 :
    cantonAdministradorDT1 false = .cantonPalora ∧
    cantonAdministradorDT1 true = .municipioHuamboya := by
  decide

-- ============================================================================
-- 6. Casos representativos por unidad normativa
-- ============================================================================

example :
    creacionCantonValidaArt1 .moronaSantiago true = true ∧
    creacionCantonValidaArt1 .moronaSantiago false = false ∧
    enJurisdiccionCantonArt2 .nuevaParroquiaCreada = true ∧
    enJurisdiccionCantonArt2 .otraParroquiaAjena = false ∧
    linderoCantonalValidoArt3 .norteYEste true = true ∧
    linderoCantonalValidoArt3 .oeste false = false ∧
    creacionParroquiaPabloSextoValidaArt4 true true = true ∧
    creacionParroquiaPabloSextoValidaArt4 true false = false ∧
    percibeAsignacionesCantonalesArt5 true false = true ∧
    percibeAsignacionesCantonalesArt5 false false = false ∧
    cantonAdministradorDT1 false = .cantonPalora ∧
    convocatoriaEleccionesTSEDT2 true true = true ∧
    convocatoriaEleccionesTSEDT2 false true = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonHuamboya
