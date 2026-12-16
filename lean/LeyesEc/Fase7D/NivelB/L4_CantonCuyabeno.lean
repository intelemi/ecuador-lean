import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonCuyabeno

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Cuyabeno**
(R.O. 379, 8 de agosto de 1998; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonCuyabeno

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-cuyabeno"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19980808
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ParroquiaCuyabeno where
  | tarapoa
  | cuyabeno
  | parroquiaFuturaCreada
  deriving DecidableEq, Repr, BEq

inductive RumboCardinal where
  | norte
  | este
  | oeste
  | sur
  deriving DecidableEq, Repr, BEq

inductive CriterioPrevalenteArt3 where
  | accidenteGeografico
  | coordenadaGeografica
  deriving DecidableEq, Repr, BEq

inductive SedeGestionTransitoriaCuyabeno where
  | autoridadesCantonCuyabeno
  | capitalProvinciaSucumbios
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación en Provincia de Sucumbíos, cabecera Tarapoa
def esCabeceraCantonalSucumbiosArt1 (p : ParroquiaCuyabeno) (enSucumbios : Bool) : Bool :=
  match p with
  | .tarapoa => enSucumbios
  | _ => false

-- Art. 2: Jurisdicción comprende Tarapoa, Cuyabeno y las que en el futuro se crearen
def integraJurisdiccionCuyabenoArt2 (p : ParroquiaCuyabeno) (creadaLegalmente : Bool) : Bool :=
  match p with
  | .tarapoa => true
  | .cuyabeno => true
  | .parroquiaFuturaCreada => creadaLegalmente

-- Art. 3: Límites cardinales y prevalencia de accidentes sobre coordenadas (salvo cuando la unidad es coordenada)
def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Estero Libertador, río Cuyabeno Chico, río Cuyabeno Grande, río Cuyabeno, estero Bolívar, río Montúfar y río Guepí hasta límites internacionales"
  | .este => "Límites internacionales del Ecuador"
  | .oeste => "Nacientes estero Libertador, estero Chiritza y río Aguarico hasta afluencia del río Shushufindi"
  | .sur => "Río Aguarico, estero Playas del Cuyabeno, estero Playas del Sur, río Sábalo, quebrada Juanillas y río Aguarico hasta límites internacionales"

def criterioPrevalenteEnDivergenciaArt3 (unidadLinderacionEsCoordenada : Bool) : CriterioPrevalenteArt3 :=
  if unidadLinderacionEsCoordenada then .coordenadaGeografica
  else .accidenteGeografico

-- Disposición Transitoria Primera: TSE convoca a elecciones de Alcalde y concejales en 90 días
def plazoConvocatoriaEleccionesDiasDT1 : Dias := ⟨90⟩

def convocatoriaEleccionesEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaEleccionesDiasDT1.valor)

-- Disposición Transitoria Segunda: continuidad en la Capital de la Provincia hasta posesión
def sedeGestionTransitoriaDT2 (autoridadesPosesionadas : Bool) : SedeGestionTransitoriaCuyabeno :=
  if autoridadesPosesionadas then .autoridadesCantonCuyabeno
  else .capitalProvinciaSucumbios

-- Disposición Final Única: vigencia desde publicación en R.O. (1998-08-08)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨1998, 8, 8⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Cuyabeno en la provincia de Sucumbíos con cabecera cantonal en Tarapoa."
    , funcionesAsociadas := ["esCabeceraCantonalSucumbiosArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprendida por las parroquias Tarapoa, Cuyabeno y las que se crearen."
    , funcionesAsociadas := ["integraJurisdiccionCuyabenoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Límites territoriales del Cantón Cuyabeno al Norte, Este, Oeste y Sur, con prevalencia de accidentes geográficos sobre coordenadas derrotada cuando la unidad sea la coordenada."
    , funcionesAsociadas := ["descripcionLinderoArt3", "criterioPrevalenteEnDivergenciaArt3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la vigencia para que el TSE convoque a elecciones de Alcalde y concejales."
    , funcionesAsociadas := ["plazoConvocatoriaEleccionesDiasDT1", "convocatoriaEleccionesEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad de actividades administrativas, fiscales y municipales en la Capital de la Provincia hasta posesión de autoridades."
    , funcionesAsociadas := ["sedeGestionTransitoriaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (8 de agosto de 1998)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_accidente_prevalece_por_defecto_art3 :
    criterioPrevalenteEnDivergenciaArt3 false = .accidenteGeografico ∧
    criterioPrevalenteEnDivergenciaArt3 true = .coordenadaGeografica := by
  exact ⟨rfl, rfl⟩

theorem thm_convocatoria_fuera_de_90_dias_invalida_dt1 :
    ∀ (d : Dias),
      d.valor > 90 →
      convocatoriaEleccionesEnPlazoDT1 d = false := by
  intro d hd
  unfold convocatoriaEleccionesEnPlazoDT1 plazoConvocatoriaEleccionesDiasDT1
  simp [Nat.not_le_of_gt hd]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esCabeceraCantonalSucumbiosArt1 .tarapoa true = true ∧
    integraJurisdiccionCuyabenoArt2 .cuyabeno false = true ∧
    integraJurisdiccionCuyabenoArt2 .parroquiaFuturaCreada false = false ∧
    integraJurisdiccionCuyabenoArt2 .parroquiaFuturaCreada true = true ∧
    (descripcionLinderoArt3 .sur).length > 0 ∧
    criterioPrevalenteEnDivergenciaArt3 false = .accidenteGeografico ∧
    criterioPrevalenteEnDivergenciaArt3 true = .coordenadaGeografica ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨89⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨90⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨91⟩ = false ∧
    sedeGestionTransitoriaDT2 false = .capitalProvinciaSucumbios ∧
    sedeGestionTransitoriaDT2 true = .autoridadesCantonCuyabeno ∧
    leyVigenteEnFechaDFU ⟨1998, 8, 7⟩ = false ∧
    leyVigenteEnFechaDFU ⟨1998, 8, 8⟩ = true ∧
    leyVigenteEnFechaDFU ⟨1998, 8, 9⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonCuyabeno
