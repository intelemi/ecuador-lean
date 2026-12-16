import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonPalestina

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Palestina**
(R.O. 985, 25 de julio de 1988; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-palestina`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonPalestina

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-palestina"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19880725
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

inductive ProvinciaArt1 where
  | guayas
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive TerritorioArt2 where
  | parroquiaPalestinaYRecintos
  | otroTerritorio
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipioSantaLucia
  | municipioPalestina
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def anioEleccionesDT2 : Nat := 1988
def fechaPublicacionRODFU : Nat := 19880725

/-- Art. 1: creación del cantón Palestina en la provincia del Guayas con cabecera en la ciudad de Palestina. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraCiudadPalestina : Bool) : Bool :=
  match prov with
  | .guayas => cabeceraCiudadPalestina
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre la parroquia Palestina y sus recintos. -/
def enJurisdiccionCantonArt2 (t : TerritorioArt2) : Bool :=
  match t with
  | .parroquiaPalestinaYRecintos => true
  | .otroTerritorio => false

/-- Art. 3: límites cardinales por el Estero Yumes/Yunes y el Río Daule. -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoOficial

/-- Art. 4: asignaciones para Retención Automática e Inversiones al PGE del Fondo Nacional de Participaciones. -/
def percibeAsignacionesFNPArt4 (retencionAuto : Bool) (inversionFNP : Bool) : Bool :=
  retencionAuto || inversionFNP

/-- Disposición Transitoria Primera: administración por el Municipio de Santa Lucía hasta elección de Presidente y Concejales de Palestina. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioPalestina else .municipioSantaLucia

/-- Disposición Transitoria Segunda: convocatoria y realización en 1988 de elecciones para Presidente del Concejo y Concejales por el TSE. -/
def eleccionEnAnioLegalDT2 (resuelveTSE : Bool) (anioRealizacion : Nat) : Bool :=
  resuelveTSE && decide (anioRealizacion == anioEleccionesDT2)

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1988-07-25). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Palestina en la provincia del Guayas con cabecera en la ciudad de Palestina."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre el territorio ocupado por la parroquia Palestina y sus recintos."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales del cantón Palestina por el Estero Yumes y el Río Daule."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asignaciones de Retención Automática e Inversiones al PGE del Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["percibeAsignacionesFNPArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria por el Municipio de Santa Lucía hasta elección de Presidente y Concejales de Palestina."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Resolución por el TSE de las fechas de convocatoria y realización en 1988 de elecciones municipales."
    , funcionesAsociadas := ["eleccionEnAnioLegalDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (25 de julio de 1988)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_guayas_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_elecciones_solo_1988_dt2 :
    ∀ (a : Nat), a ≠ 1988 → eleccionEnAnioLegalDT2 true a = false := by
  intro a ha
  unfold eleccionEnAnioLegalDT2 anioEleccionesDT2
  simp [ha]

theorem thm_antes_ro_no_vigente_dfu :
    ∀ (f : Nat), f < fechaPublicacionRODFU → leyVigenteDesdeRODFU true f = false := by
  intro f hf
  unfold leyVigenteDesdeRODFU
  have hnot : ¬ (fechaPublicacionRODFU ≤ f) := by omega
  simp [hnot]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) y casos por unidad
-- ============================================================================

example :
    creacionCantonValidaArt1 .guayas true = true ∧
    creacionCantonValidaArt1 .guayas false = false ∧
    enJurisdiccionCantonArt2 .parroquiaPalestinaYRecintos = true ∧
    enJurisdiccionCantonArt2 .otroTerritorio = false ∧
    linderoCardinalValidoArt3 .oeste true = true ∧
    linderoCardinalValidoArt3 .norte false = false ∧
    percibeAsignacionesFNPArt4 true false = true ∧
    percibeAsignacionesFNPArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipioSantaLucia ∧
    municipioAdministradorDT1 true = .municipioPalestina ∧
    eleccionEnAnioLegalDT2 true 1987 = false ∧
    eleccionEnAnioLegalDT2 true 1988 = true ∧
    eleccionEnAnioLegalDT2 true 1989 = false ∧
    leyVigenteDesdeRODFU true 19880724 = false ∧
    leyVigenteDesdeRODFU true 19880725 = true ∧
    leyVigenteDesdeRODFU true 19880726 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonPalestina
