import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonTaisha

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Taisha**
(R.O. 977, 28 de junio de 1996; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonTaisha

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-taisha"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19960628
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaArt1 where
  | moronaSantiago
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaArt2 where
  | taisha
  | makum
  | tutinentsa
  | guasaga
  | futuraCreada
  | ajenaJurisdiccion
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt3 where
  | norte
  | surYEsteInternacional
  | oeste
  deriving DecidableEq, Repr, BEq

inductive TipoAsignacionArt4 where
  | legalCorrespondiente
  | especialCreada
  | ajenaCanton
  deriving DecidableEq, Repr, BEq

inductive EnteRegimenMunicipalDTU where
  | municipioMorona
  | municipioTaisha
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Taisha"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .moronaSantiago && cabecera == cabeceraCantonalArt1

def parroquiaEnJurisdiccionArt2 (parr : ParroquiaArt2) : Bool :=
  match parr with
  | .taisha | .makum | .tutinentsa | .guasaga | .futuraCreada => true
  | .ajenaJurisdiccion => false

def totalPuntosLinderacionArt3 : Nat := 14

def puntoLinderoValidoArt3 (sector : SectorCardinalArt3) (punto : Nat) : Bool :=
  match sector with
  | .surYEsteInternacional => true
  | .norte | .oeste =>
    decide (1 ≤ punto && punto ≤ totalPuntosLinderacionArt3)

def percibeAsignacionArt4 (tipo : TipoAsignacionArt4) (cantonVigente : Bool) : Bool :=
  cantonVigente &&
  match tipo with
  | .legalCorrespondiente | .especialCreada => true
  | .ajenaCanton => false

def administradorRegimenMunicipalDTU (dignidadesElegidas : Bool) : EnteRegimenMunicipalDTU :=
  if dignidadesElegidas then .municipioTaisha else .municipioMorona

def fechaPublicacionRODFU : Nat := 19960628

def leyVigenteEnFechaDFU (fechaConsulta : Nat) : Bool :=
  decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Taisha en la provincia de Morona Santiago con cabecera cantonal en la ciudad de Taisha."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Asigna la jurisdicción político-administrativa sobre Taisha, Makum, Tutinentsa, Guasaga y las parroquias que se crearen."
    , funcionesAsociadas := ["parroquiaEnJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fija los límites del cantón Taisha en Norte, Sur y Este (límites internacionales) y Oeste mediante 14 puntos."
    , funcionesAsociadas := ["totalPuntosLinderacionArt3", "puntoLinderoValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reconoce al cantón Taisha las asignaciones que legalmente le correspondan y las especiales que se crearen."
    , funcionesAsociadas := ["percibeAsignacionArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_derrotable
    , resumen := "Mantiene el régimen municipal de Taisha, Makun, Tutinentsa y Guasaga a cargo del Municipio de Morona hasta la elección de dignidades de Taisha."
    , funcionesAsociadas := ["administradorRegimenMunicipalDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Establece la vigencia de la Ley a partir de su publicación en el Registro Oficial (28-06-1996)."
    , funcionesAsociadas := ["fechaPublicacionRODFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_administracion_morona_hasta_eleccion_dtu :
    administradorRegimenMunicipalDTU false = .municipioMorona ∧
    administradorRegimenMunicipalDTU true = .municipioTaisha := by
  exact ⟨rfl, rfl⟩

theorem thm_vigencia_desde_publicacion_dfu :
    ∀ (f : Nat), f < fechaPublicacionRODFU → leyVigenteEnFechaDFU f = false := by
  intro f hf
  unfold leyVigenteEnFechaDFU
  simp [Nat.not_le_of_gt hf]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 .moronaSantiago "Taisha" = true ∧
    parroquiaEnJurisdiccionArt2 .guasaga = true ∧
    parroquiaEnJurisdiccionArt2 .ajenaJurisdiccion = false ∧
    -- Art. 3 fronteras exactas: puntos 0/1/2 y 13/14/15
    puntoLinderoValidoArt3 .norte 0 = false ∧
    puntoLinderoValidoArt3 .norte 1 = true ∧
    puntoLinderoValidoArt3 .oeste 2 = true ∧
    puntoLinderoValidoArt3 .oeste 13 = true ∧
    puntoLinderoValidoArt3 .oeste 14 = true ∧
    puntoLinderoValidoArt3 .oeste 15 = false ∧
    percibeAsignacionArt4 .especialCreada true = true ∧
    administradorRegimenMunicipalDTU false = .municipioMorona ∧
    -- DFU fronteras exactas: 19960627 / 19960628 / 19960629
    leyVigenteEnFechaDFU 19960627 = false ∧
    leyVigenteEnFechaDFU 19960628 = true ∧
    leyVigenteEnFechaDFU 19960629 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonTaisha
