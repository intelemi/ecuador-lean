import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonRioverde

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Rioverde**
(R.O. 993, 22 de julio de 1996; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonRioverde

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-rioverde"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19960722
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
  | esmeraldas
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaArt2 where
  | rioverde
  | rocafuerte
  | montalvo
  | lagarto
  | chontaduro
  | chumunde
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
  | municipioEsmeraldas
  | municipioRioverde
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def perteneceProvinciaArt1 (prov : ProvinciaArt1) : Bool :=
  prov == .esmeraldas

def cabeceraCantonalArt2 : String := "Ríoverde"

def jurisdiccionParroquialArt2 (parr : ParroquiaArt2) (cabecera : String) : Bool :=
  cabecera == cabeceraCantonalArt2 &&
  match parr with
  | .rioverde | .rocafuerte | .montalvo | .lagarto | .chontaduro | .chumunde => true
  | .otraParroquia => false

def totalPuntosLinderacionArt3 : Nat := 19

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
  if dignidadesElegidas then .municipioRioverde else .municipioEsmeraldas

def resolucionFechasElectoralesValidaDT2 (esTSE : Bool) (convocaPresidenteYConcejales : Bool) : Bool :=
  esTSE && convocaPresidenteYConcejales

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Ríoverde en la provincia de Esmeraldas."
    , funcionesAsociadas := ["perteneceProvinciaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Fija la cabecera cantonal en Ríoverde y la jurisdicción sobre Ríoverde, Rocafuerte, Montalvo, Lagarto, Chontaduro y Chumunde."
    , funcionesAsociadas := ["cabeceraCantonalArt2", "jurisdiccionParroquialArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Define los límites cardinales Norte, Este, Sur y Oeste del cantón Ríoverde mediante 19 puntos."
    , funcionesAsociadas := ["totalPuntosLinderacionArt3", "puntoLinderoValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reconoce al cantón Ríoverde las asignaciones generales de ley y las especiales que le correspondan."
    , funcionesAsociadas := ["percibeAsignacionArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantiene la administración parroquial a cargo del Municipio de Esmeraldas hasta la elección de dignidades de Ríoverde."
    , funcionesAsociadas := ["administradorProvisionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Encomienda al Tribunal Supremo Electoral resolver las fechas de convocatoria y elección de Presidente del Concejo y Concejales."
    , funcionesAsociadas := ["resolucionFechasElectoralesValidaDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_administracion_esmeraldas_hasta_eleccion_dt1 :
    administradorProvisionalDT1 false = .municipioEsmeraldas ∧
    administradorProvisionalDT1 true = .municipioRioverde := by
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
    perteneceProvinciaArt1 .esmeraldas = true ∧
    perteneceProvinciaArt1 .otraProvincia = false ∧
    jurisdiccionParroquialArt2 .chumunde "Ríoverde" = true ∧
    jurisdiccionParroquialArt2 .otraParroquia "Ríoverde" = false ∧
    -- Art. 3 fronteras exactas: 0/1/2 y 18/19/20
    puntoLinderoValidoArt3 .norte 0 = false ∧
    puntoLinderoValidoArt3 .norte 1 = true ∧
    puntoLinderoValidoArt3 .este 2 = true ∧
    puntoLinderoValidoArt3 .sur 18 = true ∧
    puntoLinderoValidoArt3 .oeste 19 = true ∧
    puntoLinderoValidoArt3 .oeste 20 = false ∧
    percibeAsignacionArt4 .legalGeneralCantones true = true ∧
    administradorProvisionalDT1 false = .municipioEsmeraldas ∧
    resolucionFechasElectoralesValidaDT2 true true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonRioverde
