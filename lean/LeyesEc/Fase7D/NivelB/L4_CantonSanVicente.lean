import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonSanVicente

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón San Vicente**
(R.O. 325, 24 de noviembre de 1999; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-san-vicente`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonSanVicente

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-san-vicente"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19991124
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaArt1 where
  | manabi
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaJurisdiccionArt2 where
  | urbanaSanVicente
  | ruralCanoa
  | otraParroquiaAjena
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipalidadSucre
  | municipalidadSanVicente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

/-- Art. 1: creación del cantón San Vicente en Manabí con cabecera cantonal en San Vicente. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraSanVicente : Bool) : Bool :=
  match prov with
  | .manabi => cabeceraSanVicente
  | .otraProvincia => false

/-- Art. 2: jurisdicción comprende parroquia urbana San Vicente y parroquia rural Canoa (antes del cantón Sucre). -/
def enJurisdiccionCantonArt2 (p : ParroquiaJurisdiccionArt2) : Bool :=
  match p with
  | .urbanaSanVicente | .ruralCanoa => true
  | .otraParroquiaAjena => false

/-- Art. 3: límites cardinales (Cabo Pasado, río Mariano, río Briceño, río Chone, Océano Pacífico). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoOficial

/-- Art. 4: percepción de asignaciones legales correspondientes y especiales que se le asignen. -/
def percibeAsignacionesCantonalesArt4 (generalDeLey : Bool) (especialAsignada : Bool) : Bool :=
  generalDeLey || especialAsignada

/-- Disposición Transitoria Primera: administración transitoria de San Vicente por la Municipalidad de Sucre hasta elección de dignidades. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipalidadSanVicente else .municipalidadSucre

/-- Disposición Transitoria Segunda: convocatoria del TSE para Alcalde y Concejales en el tiempo de la Ley de Elecciones. -/
def convocatoriaTSEValidaDT2 (convocaTSE : Bool) (conformeLeyElecciones : Bool) : Bool :=
  convocaTSE && conformeLeyElecciones

/-- Disposición Transitoria Tercera: dirimencia de controversias limítrofes del Art. 3 por CELIR considerando actas de advenimiento de Canoa, Comité pro Cantonización y autoridades de Manabí. -/
def dirimenciaCELIRValidaDT3
    (esControversiaLimitesArt3 : Bool)
    (resuelveCELIR : Bool)
    (consideraActasYAutoridades : Bool) : Bool :=
  esControversiaLimitesArt3 && resuelveCELIR && consideraActasYAutoridades

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón San Vicente en la provincia de Manabí con cabecera cantonal en San Vicente."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de la parroquia urbana San Vicente y la parroquia rural Canoa."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales por Cabo Pasado, ríos Mariano, Briceño y Chone y el Océano Pacífico."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales correspondientes al nuevo cantón y las especiales que le asignen."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria de la parroquia San Vicente por la Municipalidad de Sucre hasta elección de dignidades."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria por el TSE para Alcalde y Concejales de San Vicente en el tiempo que determine la Ley de Elecciones."
    , funcionesAsociadas := ["convocatoriaTSEValidaDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_mixta
    , resumen := "Dirimencia de controversias limítrofes del Art. 3 por la CELIR considerando actas de advenimiento de Canoa, Comité pro Cantonización y autoridades de Manabí."
    , funcionesAsociadas := ["dirimenciaCELIRValidaDT3"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_manabi_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_san_vicente_y_canoa_art2 :
    enJurisdiccionCantonArt2 .urbanaSanVicente = true ∧
    enJurisdiccionCantonArt2 .ruralCanoa = true := by
  decide

theorem thm_dirimencia_exige_actas_y_celir_dt3 :
    ∀ (c a : Bool), dirimenciaCELIRValidaDT3 c false a = false := by
  intro c a
  cases c <;> rfl

-- ============================================================================
-- 6. Casos representativos por unidad normativa
-- ============================================================================

example :
    creacionCantonValidaArt1 .manabi true = true ∧
    creacionCantonValidaArt1 .manabi false = false ∧
    enJurisdiccionCantonArt2 .ruralCanoa = true ∧
    enJurisdiccionCantonArt2 .otraParroquiaAjena = false ∧
    linderoCardinalValidoArt3 .norte true = true ∧
    linderoCardinalValidoArt3 .oeste false = false ∧
    percibeAsignacionesCantonalesArt4 true false = true ∧
    percibeAsignacionesCantonalesArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipalidadSucre ∧
    municipioAdministradorDT1 true = .municipalidadSanVicente ∧
    convocatoriaTSEValidaDT2 true true = true ∧
    convocatoriaTSEValidaDT2 false true = false ∧
    dirimenciaCELIRValidaDT3 true true true = true ∧
    dirimenciaCELIRValidaDT3 true true false = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonSanVicente
