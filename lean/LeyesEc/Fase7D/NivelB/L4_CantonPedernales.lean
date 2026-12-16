import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonPedernales

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Pedernales**
(R.O. 905, 31 de marzo de 1992; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonPedernales

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-pedernales"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19920331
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
  | manabi
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaArt2 where
  | cojimies
  | diezDeAgosto
  | futuraCreada
  | ajenaJurisdiccion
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

inductive OrganoElectoralDT1 where
  | tribunalSupremoElectoral
  | otroOrgano
  deriving DecidableEq, Repr, BEq

inductive EnteAdministradorDT2 where
  | cantonSucre
  | municipioPedernales
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Pedernales"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .manabi && cabecera == cabeceraCantonalArt1

def parroquiaEnJurisdiccionArt2 (parr : ParroquiaArt2) : Bool :=
  match parr with
  | .cojimies | .diezDeAgosto | .futuraCreada => true
  | .ajenaJurisdiccion => false

def totalPuntosLinderacionArt3 : Nat := 25

def puntoLinderoValidoArt3 (sector : SectorCardinalArt3) (punto : Nat) : Bool :=
  match sector with
  | .norte | .este | .sur | .oeste =>
    decide (1 ≤ punto && punto ≤ totalPuntosLinderacionArt3)

def percibeAsignacionArt4 (tipo : TipoAsignacionArt4) (esCanton : Bool) : Bool :=
  esCanton &&
  match tipo with
  | .legalGeneralCantones | .especialCorrespondiente => true
  | .ajenaCanton => false

def convocatoriaEleccionesValidaDT1 (organo : OrganoElectoralDT1) (conformeLey : Bool) : Bool :=
  organo == .tribunalSupremoElectoral && conformeLey

def administradorProvisionalDT2 (dignidadesElegidas : Bool) : EnteAdministradorDT2 :=
  if dignidadesElegidas then .municipioPedernales else .cantonSucre

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Pedernales en la provincia de Manabí con cabecera cantonal en Pedernales."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Determina la jurisdicción político-administrativa sobre Cojimíes, Diez de Agosto y las demás parroquias que se crearen."
    , funcionesAsociadas := ["parroquiaEnJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Delimita los cuatro sectores cardinales del cantón Pedernales mediante 25 puntos de linderación."
    , funcionesAsociadas := ["totalPuntosLinderacionArt3", "puntoLinderoValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reconoce al cantón Pedernales las asignaciones legales generales de los cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Faculta al Tribunal Supremo Electoral para determinar fechas de convocatoria y realización de elecciones de Pedernales."
    , funcionesAsociadas := ["convocatoriaEleccionesValidaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Mantiene la administración parroquial a cargo del cantón Sucre hasta que se elijan las dignidades del Municipio de Pedernales."
    , funcionesAsociadas := ["administradorProvisionalDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_administracion_sucre_hasta_eleccion_dt2 :
    administradorProvisionalDT2 false = .cantonSucre ∧
    administradorProvisionalDT2 true = .municipioPedernales := by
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
    creacionCantonValidaArt1 .manabi "Pedernales" = true ∧
    parroquiaEnJurisdiccionArt2 .cojimies = true ∧
    parroquiaEnJurisdiccionArt2 .ajenaJurisdiccion = false ∧
    -- Art. 3 fronteras exactas: 0/1/2 y 24/25/26
    puntoLinderoValidoArt3 .norte 0 = false ∧
    puntoLinderoValidoArt3 .norte 1 = true ∧
    puntoLinderoValidoArt3 .este 2 = true ∧
    puntoLinderoValidoArt3 .sur 24 = true ∧
    puntoLinderoValidoArt3 .oeste 25 = true ∧
    puntoLinderoValidoArt3 .oeste 26 = false ∧
    percibeAsignacionArt4 .especialCorrespondiente true = true ∧
    convocatoriaEleccionesValidaDT1 .tribunalSupremoElectoral true = true ∧
    administradorProvisionalDT2 false = .cantonSucre := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonPedernales
