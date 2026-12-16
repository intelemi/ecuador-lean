import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonChilla

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Chilla**
(R.O. 985, 25 de julio de 1988; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-chilla`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonChilla

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-chilla"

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
  | elOro
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive TerritorioArt2 where
  | parroquiaChilla
  | otroTerritorio
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipioPasaje
  | municipioChilla
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def anioEleccionesDT2 : Nat := 1988
def fechaPublicacionRODFU : Nat := 19880725

/-- Art. 1: creación del cantón Chilla en El Oro con cabecera en la ciudad de Chilla. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraCiudadChilla : Bool) : Bool :=
  match prov with
  | .elOro => cabeceraCiudadChilla
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre el territorio de la parroquia Chilla. -/
def enJurisdiccionCantonArt2 (t : TerritorioArt2) : Bool :=
  match t with
  | .parroquiaChilla => true
  | .otroTerritorio => false

/-- Art. 3: límites cardinales (Río Dumarí, Río Casacay, Cordillera Dumarí, Río Chilola, Río San Agustín). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enLimiteOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enLimiteOficial

/-- Art. 4: asignaciones para Retención Automática e Inversiones al PGE del Fondo Nacional de Participaciones. -/
def percibeAsignacionesPGEArt4 (retencionAuto : Bool) (inversionFNP : Bool) : Bool :=
  retencionAuto || inversionFNP

/-- Disposición Transitoria Primera: administración provisional por el Municipio de Pasaje hasta elección de dignidades. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioChilla else .municipioPasaje

/-- Disposición Transitoria Segunda: convocatoria y realización electoral en el año 1988 por el TSE. -/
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
    , resumen := "Creación del cantón Chilla en la provincia de El Oro con cabecera en la ciudad de Chilla."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva del territorio que ocupa la parroquia Chilla."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales por ríos Dumarí, Casacay, Chilola, San Agustín y Cordillera Dumarí."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asignaciones de Retención Automática e Inversiones al Presupuesto General del Estado del Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["percibeAsignacionesPGEArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria del cantón a cargo del Municipio de Pasaje hasta elección de dignidades de Chilla."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Facultad del TSE para convocar y realizar en 1988 las elecciones de Presidente de Concejo y Concejales de Chilla."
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

theorem thm_solo_el_oro_art1 :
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
    creacionCantonValidaArt1 .elOro true = true ∧
    creacionCantonValidaArt1 .elOro false = false ∧
    enJurisdiccionCantonArt2 .parroquiaChilla = true ∧
    enJurisdiccionCantonArt2 .otroTerritorio = false ∧
    linderoCardinalValidoArt3 .norte true = true ∧
    linderoCardinalValidoArt3 .oeste false = false ∧
    percibeAsignacionesPGEArt4 true true = true ∧
    percibeAsignacionesPGEArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipioPasaje ∧
    municipioAdministradorDT1 true = .municipioChilla ∧
    eleccionEnAnioLegalDT2 true 1987 = false ∧
    eleccionEnAnioLegalDT2 true 1988 = true ∧
    eleccionEnAnioLegalDT2 true 1989 = false ∧
    leyVigenteDesdeRODFU true 19880724 = false ∧
    leyVigenteDesdeRODFU true 19880725 = true ∧
    leyVigenteDesdeRODFU true 19880726 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonChilla
