import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonBuenaFe

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Creación del Cantón Buena Fe**
(R.O. S. 995, 7 de agosto de 1992; 7/7 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonBuenaFe

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-buena-fe"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19920807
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

inductive LinderoBuenaFeArt3 where
  | nortePeripaNilaCongomaBaba
  | esteBabaQuevedoElBarro
  | surElBarroMaculilloCongoSalapiPeripa
  | oesteRioPeripaAmazonas
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def provinciaCantonArt1 : String := "Los Ríos"
def cabeceraCantonalArt1 : String := "San Jacinto de Buena Fe"

def perteneceJurisdiccionArt2 (esParroquiaBuenaFe : Bool) : Bool :=
  esParroquiaBuenaFe

def dentroLimitesCantonArt3 (_l : LinderoBuenaFeArt3) (enPoligono28Puntos : Bool) : Bool :=
  enPoligono28Puntos

def percibeAsignacionesCantonalesArt4 (esCantonCreado _asignacionEspecial : Bool) : Bool :=
  esCantonCreado

def municipioTransitorioDT1 (dignidadesElectasBuenaFe : Bool) : String :=
  if dignidadesElectasBuenaFe then "Municipio de Buena Fe"
  else "Municipalidad de Quevedo"

def convocaEleccionesTSEDT2 (esTSE conformeLeyElecciones : Bool) : Bool :=
  esTSE && conformeLeyElecciones

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Buena Fe en Los Ríos con cabecera en San Jacinto de Buena Fe."
    , funcionesAsociadas := ["provinciaCantonArt1", "cabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de la parroquia Buena Fe."
    , funcionesAsociadas := ["perteneceJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites Norte, Este, Sur y Oeste en 28 hitos geográficos."
    , funcionesAsociadas := ["dentroLimitesCantonArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales ordinarias para cantones y especiales."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria a cargo de la Municipalidad de Quevedo hasta elección de dignidades."
    , funcionesAsociadas := ["municipioTransitorioDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a elecciones municipales por el TSE conforme a la Ley de Elecciones."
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

theorem thm_transitorio_sin_eleccion_quevedo_dt1 :
    municipioTransitorioDT1 false = "Municipalidad de Quevedo" := by
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    provinciaCantonArt1 = "Los Ríos" ∧
    cabeceraCantonalArt1 = "San Jacinto de Buena Fe" ∧
    perteneceJurisdiccionArt2 true = true ∧
    dentroLimitesCantonArt3 .nortePeripaNilaCongomaBaba true = true ∧
    percibeAsignacionesCantonalesArt4 true true = true ∧
    municipioTransitorioDT1 false = "Municipalidad de Quevedo" ∧
    municipioTransitorioDT1 true = "Municipio de Buena Fe" ∧
    convocaEleccionesTSEDT2 true true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonBuenaFe
