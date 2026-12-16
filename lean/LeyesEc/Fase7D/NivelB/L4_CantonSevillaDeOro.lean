import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonSevillaDeOro

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Sevilla de Oro**
(R.O. 996, 10 de julio de 1992; reforma R.O. 509, 22-08-1994; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonSevillaDeOro

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-sevilla-de-oro"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19920710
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
  | azuay
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaArt2 where
  | sevillaDeOro
  | palmas
  | amaluza
  | futuraCreada
  | ajenaJurisdiccion
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt3 where
  | norte
  | este
  | surOeste
  deriving DecidableEq, Repr, BEq

inductive TipoAsignacionArt4 where
  | legalGeneral
  | especial
  | ajenaCanton
  deriving DecidableEq, Repr, BEq

inductive EnteAdministradorDT1 where
  | municipioPaute
  | municipioSevillaDeOro
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Sevilla de Oro"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .azuay && cabecera == cabeceraCantonalArt1

def parroquiaEnJurisdiccionArt2 (parr : ParroquiaArt2) : Bool :=
  match parr with
  | .sevillaDeOro | .palmas | .amaluza | .futuraCreada => true
  | .ajenaJurisdiccion => false

def totalPuntosLinderacionArt3 : Nat := 8

def puntoLinderoValidoArt3 (sector : SectorCardinalArt3) (punto : Nat) : Bool :=
  match sector with
  | .norte | .este | .surOeste =>
    decide (1 ≤ punto && punto ≤ totalPuntosLinderacionArt3)

def percibeAsignacionArt4 (tipo : TipoAsignacionArt4) (cantonVigente : Bool) : Bool :=
  cantonVigente &&
  match tipo with
  | .legalGeneral | .especial => true
  | .ajenaCanton => false

def administradorProvisionalDT1 (autoridadesPosesionadas : Bool) : EnteAdministradorDT1 :=
  if autoridadesPosesionadas then .municipioSevillaDeOro else .municipioPaute

def resolucionFechasElectoralesValidaDT2 (esTSE : Bool) (convocaPresidenteYConcejales : Bool) : Bool :=
  esTSE && convocaPresidenteYConcejales

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Sevilla de Oro en la provincia del Azuay con cabecera cantonal en Sevilla de Oro."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Comprende en su jurisdicción las parroquias de Sevilla de Oro, Palmas, Amaluza y las que se crearen."
    , funcionesAsociadas := ["parroquiaEnJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fija los límites del cantón Sevilla de Oro en los sectores Norte, Este y Sur-Oeste mediante 8 puntos."
    , funcionesAsociadas := ["totalPuntosLinderacionArt3", "puntoLinderoValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reconoce al nuevo cantón las asignaciones que por Ley le correspondan y las especiales."
    , funcionesAsociadas := ["percibeAsignacionArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantiene Sevilla de Oro, Palmas y Amaluza bajo jurisdicción del Municipio de Paute hasta la posesión de las autoridades elegidas."
    , funcionesAsociadas := ["administradorProvisionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Faculta al Tribunal Supremo Electoral para resolver las fechas de convocatoria y elecciones municipales de Sevilla de Oro."
    , funcionesAsociadas := ["resolucionFechasElectoralesValidaDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_administracion_paute_hasta_posesion_dt1 :
    administradorProvisionalDT1 false = .municipioPaute ∧
    administradorProvisionalDT1 true = .municipioSevillaDeOro := by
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
    creacionCantonValidaArt1 .azuay "Sevilla de Oro" = true ∧
    parroquiaEnJurisdiccionArt2 .amaluza = true ∧
    parroquiaEnJurisdiccionArt2 .ajenaJurisdiccion = false ∧
    -- Art. 3 fronteras exactas: 0/1/2 y 7/8/9
    puntoLinderoValidoArt3 .norte 0 = false ∧
    puntoLinderoValidoArt3 .norte 1 = true ∧
    puntoLinderoValidoArt3 .este 2 = true ∧
    puntoLinderoValidoArt3 .surOeste 7 = true ∧
    puntoLinderoValidoArt3 .surOeste 8 = true ∧
    puntoLinderoValidoArt3 .surOeste 9 = false ∧
    percibeAsignacionArt4 .legalGeneral true = true ∧
    administradorProvisionalDT1 false = .municipioPaute ∧
    resolucionFechasElectoralesValidaDT2 true true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonSevillaDeOro
