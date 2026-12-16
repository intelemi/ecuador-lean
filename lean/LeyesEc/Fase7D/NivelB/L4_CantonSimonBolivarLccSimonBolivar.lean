import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonSimonBolivarLccSimonBolivar

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Simón Bolívar**
(R.O. 691, 27 de mayo de 1991; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonSimonBolivarLccSimonBolivar

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-simon-bolivar-lcc-simon-bolivar"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19910527
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaArt1 where
  | guayas
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaArt2 where
  | simonBolivar
  | coronelLorenzoDeGaraycoa
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive TipoAsignacionArt4 where
  | legalGeneralCantones
  | especialCorrespondiente
  | ajenaCanton
  deriving DecidableEq, Repr, BEq

inductive EnteAdministradorDT1 where
  | municipioYaguachi
  | municipioSimonBolivar
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Simón Bolívar"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .guayas && cabecera == cabeceraCantonalArt1

def parroquiaEnJurisdiccionArt2 (parr : ParroquiaArt2) : Bool :=
  match parr with
  | .simonBolivar | .coronelLorenzoDeGaraycoa => true
  | .otraParroquia => false

def totalPuntosLinderacionArt3 : Nat := 24

def puntoLinderoValidoArt3 (sector : SectorCardinalArt3) (punto : Nat) : Bool :=
  match sector with
  | .norte | .este | .sur | .oeste =>
    decide (1 ≤ punto && punto ≤ totalPuntosLinderacionArt3)

def percibeAsignacionArt4 (tipo : TipoAsignacionArt4) (cantonVigente : Bool) : Bool :=
  cantonVigente &&
  match tipo with
  | .legalGeneralCantones | .especialCorrespondiente => true
  | .ajenaCanton => false

def administradorProvisionalDT1 (dignidadesElegidas : Bool) : EnteAdministradorDT1 :=
  if dignidadesElegidas then .municipioSimonBolivar else .municipioYaguachi

def convocatoriaEleccionesValidaDT2 (esTSE : Bool) (enTiempoLegal : Bool) : Bool :=
  esTSE && enTiempoLegal

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Simón Bolívar en la provincia del Guayas con cabecera en la ciudad de Simón Bolívar."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Asigna jurisdicción político-administrativa sobre las parroquias Simón Bolívar y Coronel Lorenzo de Garaycoa."
    , funcionesAsociadas := ["parroquiaEnJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Delimita los cuatro sectores cardinales Norte, Este, Sur y Oeste del cantón mediante 24 puntos de linderación."
    , funcionesAsociadas := ["totalPuntosLinderacionArt3", "puntoLinderoValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reconoce al cantón Simón Bolívar las asignaciones legales generales para cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantiene la administración parroquial en el Municipio de Yaguachi hasta la elección de las dignidades de Simón Bolívar."
    , funcionesAsociadas := ["administradorProvisionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Asigna al Tribunal Supremo Electoral convocar a elecciones de Presidente de Concejo y Concejales en el tiempo legal."
    , funcionesAsociadas := ["convocatoriaEleccionesValidaDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_administracion_yaguachi_hasta_eleccion_dt1 :
    administradorProvisionalDT1 false = .municipioYaguachi ∧
    administradorProvisionalDT1 true = .municipioSimonBolivar := by
  exact ⟨rfl, rfl⟩

theorem thm_puntos_fuera_rango_invalidos_art3 :
    ∀ (s : SectorCardinalArt3) (p : Nat),
      (p = 0 ∨ p > totalPuntosLinderacionArt3) →
      puntoLinderoValidoArt3 s p = false := by
  intro s p hp
  unfold puntoLinderoValidoArt3
  cases s <;> rcases hp with rfl | hgt <;> simp [Nat.not_le_of_gt, *]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 .guayas "Simón Bolívar" = true ∧
    parroquiaEnJurisdiccionArt2 .coronelLorenzoDeGaraycoa = true ∧
    parroquiaEnJurisdiccionArt2 .otraParroquia = false ∧
    -- Art. 3 fronteras exactas: 0/1/2 y 23/24/25
    puntoLinderoValidoArt3 .norte 0 = false ∧
    puntoLinderoValidoArt3 .norte 1 = true ∧
    puntoLinderoValidoArt3 .este 2 = true ∧
    puntoLinderoValidoArt3 .sur 23 = true ∧
    puntoLinderoValidoArt3 .oeste 24 = true ∧
    puntoLinderoValidoArt3 .oeste 25 = false ∧
    percibeAsignacionArt4 .legalGeneralCantones true = true ∧
    administradorProvisionalDT1 false = .municipioYaguachi ∧
    convocatoriaEleccionesValidaDT2 true true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonSimonBolivarLccSimonBolivar
