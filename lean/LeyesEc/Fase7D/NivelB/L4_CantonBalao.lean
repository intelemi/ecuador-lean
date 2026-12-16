import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonBalao

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Creación del Cantón Balao**
(R.O. 812, 17 de noviembre de 1987; 7/7 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonBalao

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-balao"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19871117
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

inductive LinderoBalaoArt3 where
  | norteRioJaguaRioInil
  | esteMolleturoChauchaElCarmenPijili
  | surRioGalaTenguel
  | oesteCanalJambeli
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def provinciaCantonArt1 : String := "Guayas"
def cabeceraCantonalArt1 : String := "Balao"

def perteneceJurisdiccionArt2 (esParroquiaBalao : Bool) : Bool :=
  esParroquiaBalao

def dentroLimitesCantonArt3 (_l : LinderoBalaoArt3) (enPerimetroLegal : Bool) : Bool :=
  enPerimetroLegal

def percibeRetencionAutomaticaEInversionesArt4
    (esCantonBalao conCargoPGEyFNP : Bool) : Bool :=
  esCantonBalao && conCargoPGEyFNP

def municipioTransitorioDT1 (dignidadesElectasBalao : Bool) : String :=
  if dignidadesElectasBalao then "Municipio de Balao"
  else "Municipio de Guayaquil"

def anioEleccionesInicialesDT2 : Nat := 1988

def convocaEleccionesInicialesDT2 (esTSE : Bool) (anioEleccion : Nat) : Bool :=
  esTSE && decide (anioEleccion == anioEleccionesInicialesDT2)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Balao en la provincia del Guayas con cabecera cantonal Balao."
    , funcionesAsociadas := ["provinciaCantonArt1", "cabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de la parroquia Balao."
    , funcionesAsociadas := ["perteneceJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites Norte, Este, Sur y Oeste entre ríos Jagua, Gala y Canal de Jambelí."
    , funcionesAsociadas := ["dentroLimitesCantonArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones para Retención Automática e Inversiones con cargo al PGE y Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["percibeRetencionAutomaticaEInversionesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria de la parroquia por el Municipio de Guayaquil hasta elección de dignidades."
    , funcionesAsociadas := ["municipioTransitorioDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Facultad del TSE para convocar y realizar en 1988 las elecciones municipales iniciales."
    , funcionesAsociadas := ["anioEleccionesInicialesDT2", "convocaEleccionesInicialesDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_transitorio_sin_eleccion_guayaquil_dt1 :
    municipioTransitorioDT1 false = "Municipio de Guayaquil" := by
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    provinciaCantonArt1 = "Guayas" ∧
    cabeceraCantonalArt1 = "Balao" ∧
    perteneceJurisdiccionArt2 true = true ∧
    dentroLimitesCantonArt3 .oesteCanalJambeli true = true ∧
    percibeRetencionAutomaticaEInversionesArt4 true true = true ∧
    municipioTransitorioDT1 false = "Municipio de Guayaquil" ∧
    municipioTransitorioDT1 true = "Municipio de Balao" ∧
    -- Frontera exacta año 1988 DT2: 1987 / 1988 / 1989
    convocaEleccionesInicialesDT2 true 1987 = false ∧
    convocaEleccionesInicialesDT2 true 1988 = true ∧
    convocaEleccionesInicialesDT2 true 1989 = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonBalao
