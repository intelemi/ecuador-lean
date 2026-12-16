import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonAtacames

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Creación del Cantón Atacames**
(R.O. 817, 21 de noviembre de 1991; 7/7 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonAtacames

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-atacames"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19911121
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

inductive ParroquiaAtacamesArt2 where
  | atacames
  | tonchigue
  | sua
  | laUnion
  | creadaPosteriormente
  deriving DecidableEq, Repr, BEq

inductive LinderoAtacamesArt3 where
  | norteOceanoPacificoCamaronesCuliba
  | esteCulibaTiaoneTonsupaTabiazoAtacames
  | surCuchillaMuisneTonchigue
  | oesteTonchigueBuencheCamarones
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def provinciaCantonArt1 : String := "Esmeraldas"
def cabeceraCantonalArt1 : String := "Atacames"

def perteneceJurisdiccionArt2 (_p : ParroquiaAtacamesArt2) : Bool :=
  true

def dentroLimitesCantonArt3 (_l : LinderoAtacamesArt3) (enPoligono17Puntos : Bool) : Bool :=
  enPoligono17Puntos

def modificaLimitesColindanteArt4 (colindanteConAtacames : Bool) : Bool :=
  colindanteConAtacames

def percibeAsignacionesCantonalesArt5 (esCantonCreado _asignacionEspecial : Bool) : Bool :=
  esCantonCreado

def municipioTransitorioDT1 (dignidadesElectasAtacames : Bool) : String :=
  if dignidadesElectasAtacames then "Municipio de Atacames"
  else "Municipio de Esmeraldas"

def convocaEleccionesTSEDT2 (esTSE : Bool) : Bool :=
  esTSE

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Atacames en Esmeraldas con cabecera en la ciudad de Atacames."
    , funcionesAsociadas := ["provinciaCantonArt1", "cabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción de las parroquias Atacames, Tonchigue, Súa, La Unión y las que se crearen."
    , funcionesAsociadas := ["perteneceJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites Norte, Este, Sur y Oeste en 17 puntos geográficos y costeros."
    , funcionesAsociadas := ["dentroLimitesCantonArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Modificación correlativa de los límites del cantón colindante."
    , funcionesAsociadas := ["modificaLimitesColindanteArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales ordinarias para cantones y especiales."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt5"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Régimen municipal transitorio a cargo del municipio de Esmeraldas hasta elección de dignidades."
    , funcionesAsociadas := ["municipioTransitorioDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Competencia del TSE para resolver fechas de convocatoria y elecciones municipales."
    , funcionesAsociadas := ["convocaEleccionesTSEDT2"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_todas_parroquias_integradas_art2 :
    ∀ (p : ParroquiaAtacamesArt2),
      perteneceJurisdiccionArt2 p = true := by
  intro p
  rfl

theorem thm_transitorio_sin_eleccion_esmeraldas_dt1 :
    municipioTransitorioDT1 false = "Municipio de Esmeraldas" := by
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    provinciaCantonArt1 = "Esmeraldas" ∧
    cabeceraCantonalArt1 = "Atacames" ∧
    perteneceJurisdiccionArt2 .tonchigue = true ∧
    dentroLimitesCantonArt3 .norteOceanoPacificoCamaronesCuliba true = true ∧
    modificaLimitesColindanteArt4 true = true ∧
    percibeAsignacionesCantonalesArt5 true true = true ∧
    municipioTransitorioDT1 false = "Municipio de Esmeraldas" ∧
    municipioTransitorioDT1 true = "Municipio de Atacames" ∧
    convocaEleccionesTSEDT2 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonAtacames
