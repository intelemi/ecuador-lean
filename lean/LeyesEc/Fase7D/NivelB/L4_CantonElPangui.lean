import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonElPangui

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Creación del Cantón el Pangui**
(R.O. 622, 14 de febrero de 1991; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonElPangui

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-el-pangui"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 19910214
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

inductive LinderoElPanguiArt3 where
  | nortePachicutzaChuchumblezaZamora
  | esteLimitesInternacionalesEcuador
  | oesteChuchumblezaMuchime
  | surCordilleraHuaywimePadmiPinchoZamoraNumbami
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def provinciaCantonArt1 : String := "Zamora Chinchipe"
def cabeceraCantonalArt1 : String := "El Pangui"

def perteneceJurisdiccionArt2 (esParroquiaElPangui : Bool) : Bool :=
  esParroquiaElPangui

def dentroLimitesCantonArt3 (_l : LinderoElPanguiArt3) (enPoligono14Puntos : Bool) : Bool :=
  enPoligono14Puntos

def modificaLimitesColindantesArt4 (colindanteConElPangui : Bool) : Bool :=
  colindanteConElPangui

def percibeAsignacionesCantonalesArt5 (esCantonCreado _asignacionEspecial : Bool) : Bool :=
  esCantonCreado

def plazoEleccionesDT1 : Dias := ⟨90⟩

def convocatoriaEleccionesEnPlazoDT1 (diasDesdeVigencia : Dias) (esTSE : Bool) : Bool :=
  esTSE && decide (diasDesdeVigencia.valor ≤ plazoEleccionesDT1.valor)

def autoridadTransitoriaCompetenteDT2 (autoridadesPosesionadas : Bool) : String :=
  if autoridadesPosesionadas then "Autoridades del cantón El Pangui"
  else "Autoridades del cantón Yanzatza"

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón El Pangui en Zamora Chinchipe con cabecera cantonal en la ciudad de El Pangui."
    , funcionesAsociadas := ["provinciaCantonArt1", "cabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de la parroquia El Pangui."
    , funcionesAsociadas := ["perteneceJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites Norte, Este (límite internacional), Oeste y Sur en 14 hitos geográficos."
    , funcionesAsociadas := ["dentroLimitesCantonArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Modificación de los límites de los cantones colindantes en los términos del artículo 3."
    , funcionesAsociadas := ["modificaLimitesColindantesArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales ordinarias para cantones y especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt5"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a elecciones por el TSE en el plazo de 90 días desde la vigencia."
    , funcionesAsociadas := ["plazoEleccionesDT1", "convocatoriaEleccionesEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad administrativa, fiscal y municipal a cargo del cantón Yanzatza hasta posesión de nuevas autoridades."
    , funcionesAsociadas := ["autoridadTransitoriaCompetenteDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_elecciones_fuera_90_dias_rechazadas_dt1 :
    ∀ (d : Dias) (esTSE : Bool),
      d.valor > 90 →
      convocatoriaEleccionesEnPlazoDT1 d esTSE = false := by
  intro d esTSE hd
  unfold convocatoriaEleccionesEnPlazoDT1 plazoEleccionesDT1
  cases esTSE <;> simp
  omega

theorem thm_continuidad_yanzatza_sin_posesion_dt2 :
    autoridadTransitoriaCompetenteDT2 false = "Autoridades del cantón Yanzatza" := by
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    provinciaCantonArt1 = "Zamora Chinchipe" ∧
    cabeceraCantonalArt1 = "El Pangui" ∧
    perteneceJurisdiccionArt2 true = true ∧
    dentroLimitesCantonArt3 .esteLimitesInternacionalesEcuador true = true ∧
    modificaLimitesColindantesArt4 true = true ∧
    percibeAsignacionesCantonalesArt5 true true = true ∧
    -- Frontera exacta 90 días DT1: 89 / 90 / 91
    convocatoriaEleccionesEnPlazoDT1 ⟨89⟩ true = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨90⟩ true = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨91⟩ true = false ∧
    autoridadTransitoriaCompetenteDT2 false = "Autoridades del cantón Yanzatza" ∧
    autoridadTransitoriaCompetenteDT2 true = "Autoridades del cantón El Pangui" ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonElPangui
