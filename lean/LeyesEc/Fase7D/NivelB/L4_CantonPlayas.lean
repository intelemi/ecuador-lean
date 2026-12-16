import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonPlayas

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Creación del Cantón Playas**
(R.O. 253, 15 de agosto de 1989; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonPlayas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-playas"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 19890815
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

inductive LinderoPlayasArt3 where
  | norteRioTambicheLaCabuyaRioHondo
  | esteCarreteraPlayasRioComejenDataPosorja
  | surYOesteLineaCostaOceanoPacifico
  deriving DecidableEq, Repr, BEq

inductive CantonColindanteModificadoArt4 where
  | guayaquil
  | santaElena
  | otroCanton
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def provinciaCantonArt1 : String := "Guayas"
def cabeceraCantonalArt1 : String := "General Villamil"

def perteneceJurisdiccionArt2 (esParroquiaGeneralVillamilPlayas : Bool) : Bool :=
  esParroquiaGeneralVillamilPlayas

def dentroLimitesCantonArt3 (_l : LinderoPlayasArt3) (enPoligono11Puntos : Bool) : Bool :=
  enPoligono11Puntos

def modificaLimitesColindantesArt4 (c : CantonColindanteModificadoArt4) : Bool :=
  match c with
  | .guayaquil => true
  | .santaElena => true
  | .otroCanton => false

def percibeAsignacionesCantonalesArt5 (esCantonCreado _asignacionEspecial : Bool) : Bool :=
  esCantonCreado

def municipioTransitorioDT1 (dignidadesElectasPlayas : Bool) : String :=
  if dignidadesElectasPlayas then "Municipio de Playas"
  else "Municipio de Guayaquil"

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
    , resumen := "Creación del cantón Playas en la provincia del Guayas con cabecera en la ciudad de General Villamil."
    , funcionesAsociadas := ["provinciaCantonArt1", "cabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de la parroquia General Villamil - Playas."
    , funcionesAsociadas := ["perteneceJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites Norte, Este y Sur-Oeste en 11 hitos geográficos y línea costera."
    , funcionesAsociadas := ["dentroLimitesCantonArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Modificación correlativa de los límites de los cantones Guayaquil y Santa Elena."
    , funcionesAsociadas := ["modificaLimitesColindantesArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales ordinarias para cantones y especiales."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt5"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria de la parroquia General Villamil por el Municipio de Guayaquil hasta elección de dignidades."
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

theorem thm_transitorio_sin_eleccion_guayaquil_dt1 :
    municipioTransitorioDT1 false = "Municipio de Guayaquil" := by
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    provinciaCantonArt1 = "Guayas" ∧
    cabeceraCantonalArt1 = "General Villamil" ∧
    perteneceJurisdiccionArt2 true = true ∧
    dentroLimitesCantonArt3 .surYOesteLineaCostaOceanoPacifico true = true ∧
    modificaLimitesColindantesArt4 .guayaquil = true ∧
    modificaLimitesColindantesArt4 .santaElena = true ∧
    modificaLimitesColindantesArt4 .otroCanton = false ∧
    percibeAsignacionesCantonalesArt5 true true = true ∧
    municipioTransitorioDT1 false = "Municipio de Guayaquil" ∧
    municipioTransitorioDT1 true = "Municipio de Playas" ∧
    convocaEleccionesTSEDT2 true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonPlayas
