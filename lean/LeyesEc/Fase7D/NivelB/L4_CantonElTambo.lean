import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonElTambo

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Creación del Cantón el Tambo**
(R.O. 612, 28 de enero de 1991; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonElTambo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-el-tambo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 19910128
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive LinderoElTamboArt3 where
  | norteQuebradaTrenzaLomaTrenza
  | esteLomaChimborazoChaupurcuChanton
  | surRioCanar
  | oesteRioSanAntonio
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def provinciaCantonArt1 : String := "Cañar"
def cabeceraCantonalArt1 : String := "El Tambo"

def perteneceJurisdiccionArt2 (esParroquiaElTamboOCreada : Bool) : Bool :=
  esParroquiaElTamboOCreada

def dentroLimitesCantonArt3 (_l : LinderoElTamboArt3) (enPoligono9Puntos : Bool) : Bool :=
  enPoligono9Puntos

def modificaLimitesColindanteArt4 (colindanteConElTambo : Bool) : Bool :=
  colindanteConElTambo

def percibeAsignacionesCantonalesArt5 (esCantonCreado _asignacionEspecial : Bool) : Bool :=
  esCantonCreado

def municipioTransitorioDT1 (dignidadesElectasElTambo : Bool) : String :=
  if dignidadesElectasElTambo then "Municipio de El Tambo"
  else "Municipio del Cañar"

def convocaEleccionesTSEDT2 (esTSE : Bool) : Bool :=
  esTSE

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón El Tambo en la provincia del Cañar con cabecera cantonal El Tambo."
    , funcionesAsociadas := ["provinciaCantonArt1", "cabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre la parroquia El Tambo y las que se crearen."
    , funcionesAsociadas := ["perteneceJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites Norte, Este, Sur y Oeste en 9 puntos hidrográficos y orográficos."
    , funcionesAsociadas := ["dentroLimitesCantonArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Modificación de los límites del cantón colindante conforme al artículo 3."
    , funcionesAsociadas := ["modificaLimitesColindanteArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales ordinarias para cantones y especiales."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt5"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Régimen municipal transitorio a cargo del Municipio del Cañar hasta elección de dignidades."
    , funcionesAsociadas := ["municipioTransitorioDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Competencia del TSE para resolver fechas de convocatoria y realización de elecciones."
    , funcionesAsociadas := ["convocaEleccionesTSEDT2"] }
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

theorem thm_transitorio_sin_eleccion_canar_dt1 :
    municipioTransitorioDT1 false = "Municipio del Cañar" := by
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    provinciaCantonArt1 = "Cañar" ∧
    cabeceraCantonalArt1 = "El Tambo" ∧
    perteneceJurisdiccionArt2 true = true ∧
    dentroLimitesCantonArt3 .surRioCanar true = true ∧
    modificaLimitesColindanteArt4 true = true ∧
    percibeAsignacionesCantonalesArt5 true true = true ∧
    municipioTransitorioDT1 false = "Municipio del Cañar" ∧
    municipioTransitorioDT1 true = "Municipio de El Tambo" ∧
    convocaEleccionesTSEDT2 true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonElTambo
