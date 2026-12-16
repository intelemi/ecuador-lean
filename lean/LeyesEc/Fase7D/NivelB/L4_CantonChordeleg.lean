import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonChordeleg

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Chordeleg**
(R.O. 916, 15 de abril de 1992; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonChordeleg

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-chordeleg"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19920415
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

inductive CircunscripcionChordeleg where
  | chordeleg
  | principal
  | laUnion
  | elQuinche
  | soransol
  | shondeleg
  | porrion
  | capillapamba
  | ramos
  | zhio
  | puzhio
  | cazhalao
  | delegsol
  | celel
  | parroquiaNuevaCreada
  deriving DecidableEq, Repr, BEq

inductive RumboCardinal where
  | norte
  | este
  | oeste
  | sur
  deriving DecidableEq, Repr, BEq

inductive AutoridadTransitoriaChordeleg where
  | autoridadesChordelegElectas
  | municipioGualaceoYPrefecturaAzuay
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación en Provincia del Azuay, cabecera Chordeleg
def esCabeceraCantonalAzuayArt1 (c : CircunscripcionChordeleg) (enAzuay : Bool) : Bool :=
  match c with
  | .chordeleg => enAzuay
  | _ => false

-- Art. 2: Jurisdicción político-administrativa (14 circunscripciones nombradas + las que se crearen)
def integraJurisdiccionChordelegArt2 (c : CircunscripcionChordeleg) (creadaLegalmente : Bool) : Bool :=
  match c with
  | .parroquiaNuevaCreada => creadaLegalmente
  | _ => true

-- Art. 3: Límites cardinales y determinación cartográfica por la Comisión de Límites Internos de la República
def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Gualaceo cabecera cantonal y parroquia Remigio Crespo Toral"
  | .este => "Parroquias Gualaceo, Remigio Crespo Toral y Daniel Córdova Toral y provincia de Morona Santiago"
  | .oeste => "Parroquia Guel del cantón Sígsig y San Juan del cantón Gualaceo"
  | .sur => "Río de Burraplaya en toda su extensión"

def limitesEstablecidosPorCELIRArt3 (determinadoPorCELIRSegunCartografia : Bool) : Bool :=
  determinadoPorCELIRSegunCartografia

-- Art. 4: Asignaciones legales y especiales
def percibeAsignacionesCantonArt4 (asignacionLegal asignacionEspecial : Bool) : Bool :=
  asignacionLegal || asignacionEspecial

-- Disposición Transitoria Única: administración transitoria por Municipio de Gualaceo y Prefectura del Azuay
def autoridadAdministracionTransitoriaDTU (dignidadesElectas : Bool) : AutoridadTransitoriaChordeleg :=
  if dignidadesElectas then .autoridadesChordelegElectas
  else .municipioGualaceoYPrefecturaAzuay

-- Disposición Final Única: vigencia desde publicación en R.O. (1992-04-15)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨1992, 4, 15⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del cantón Chordeleg en la provincia del Azuay con cabecera cantonal en Chordeleg."
    , funcionesAsociadas := ["esCabeceraCantonalAzuayArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa integrada por Chordeleg, Principal, La Unión, El Quinche, Soransol, Shondeleg, Porrión, Capillapamba, Ramos, Zhío, Puzhío, Cazhalao, Delegsol, Celel y las que se crearen."
    , funcionesAsociadas := ["integraJurisdiccionChordelegArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales y atribución a la Comisión de Límites Internos de la República para precisar linderos según su documentación."
    , funcionesAsociadas := ["descripcionLinderoArt3", "limitesEstablecidosPorCELIRArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Derecho del nuevo cantón a recibir las asignaciones legales y las especiales que se crearen."
    , funcionesAsociadas := ["percibeAsignacionesCantonArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria a cargo del Municipio de Gualaceo y Prefectura del Azuay hasta la elección de dignidades de Chordeleg."
    , funcionesAsociadas := ["autoridadAdministracionTransitoriaDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (15 de abril de 1992)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_circunscripciones_originarias_integradas_art2 :
    ∀ (c : CircunscripcionChordeleg) (b : Bool),
      c ≠ .parroquiaNuevaCreada →
      integraJurisdiccionChordelegArt2 c b = true := by
  intro c b hc
  cases c <;> first | exact False.elim (hc rfl) | rfl

theorem thm_transicion_gualaceo_azuay_antes_elecciones_dtu :
    autoridadAdministracionTransitoriaDTU false = .municipioGualaceoYPrefecturaAzuay ∧
    autoridadAdministracionTransitoriaDTU true = .autoridadesChordelegElectas := by
  exact ⟨rfl, rfl⟩

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    esCabeceraCantonalAzuayArt1 .chordeleg true = true ∧
    integraJurisdiccionChordelegArt2 .delegsol false = true ∧
    integraJurisdiccionChordelegArt2 .parroquiaNuevaCreada false = false ∧
    integraJurisdiccionChordelegArt2 .parroquiaNuevaCreada true = true ∧
    (descripcionLinderoArt3 .sur).length > 0 ∧
    limitesEstablecidosPorCELIRArt3 true = true ∧
    percibeAsignacionesCantonArt4 true false = true ∧
    autoridadAdministracionTransitoriaDTU false = .municipioGualaceoYPrefecturaAzuay ∧
    leyVigenteEnFechaDFU ⟨1992, 4, 14⟩ = false ∧
    leyVigenteEnFechaDFU ⟨1992, 4, 15⟩ = true ∧
    leyVigenteEnFechaDFU ⟨1992, 4, 16⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonChordeleg
