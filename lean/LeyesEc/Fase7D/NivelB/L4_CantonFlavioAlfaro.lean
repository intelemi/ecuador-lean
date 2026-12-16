import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonFlavioAlfaro

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Flavio Alfaro**
(R.O. 925, 29 de abril de 1988; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-flavio-alfaro`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonFlavioAlfaro

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-flavio-alfaro"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19880429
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
  | manabi
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive TerritorioArt2 where
  | parroquiaFlavioAlfaro
  | otroTerritorio
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipioChone
  | municipioFlavioAlfaro
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPublicacionRODFU : Nat := 19880429

/-- Art. 1: creación del cantón Flavio Alfaro en Manabí con cabecera en la ciudad de Flavio Alfaro. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraCiudadFlavioAlfaro : Bool) : Bool :=
  match prov with
  | .manabi => cabeceraCiudadFlavioAlfaro
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre el territorio ocupado por la parroquia Flavio Alfaro. -/
def enJurisdiccionCantonArt2 (t : TerritorioArt2) : Bool :=
  match t with
  | .parroquiaFlavioAlfaro => true
  | .otroTerritorio => false

/-- Art. 3: límites cardinales (Río Mongoya, Río Quinindé, Estero Guineo, Estero Cuero de Venado, Río Montoya). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enLimiteOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enLimiteOficial

/-- Art. 4: asignaciones de Retención Automática e inversiones del Fondo Nacional de Participaciones. -/
def percibeAsignacionesFNPArt4 (retencionAuto : Bool) (inversionFNP : Bool) : Bool :=
  retencionAuto || inversionFNP

/-- Disposición Transitoria Primera: administración provisional por el Municipio de Chone hasta elección de dignidades. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioFlavioAlfaro else .municipioChone

/-- Disposición Transitoria Segunda: convocatoria del TSE a elecciones para Presidente del Concejo y Concejales de Flavio Alfaro. -/
def convocatoriaTSEValidaDT2 (convocaTSE : Bool) (conformeALey : Bool) : Bool :=
  convocaTSE && conformeALey

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1988-04-29). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Flavio Alfaro en la provincia de Manabí con cabecera en la ciudad de Flavio Alfaro."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva del territorio ocupado por la parroquia Flavio Alfaro."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales por ríos Mongoya, Quinindé, Montoya y esteros Guineo y Cuero de Venado."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones de Retención Automática e inversiones del Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["percibeAsignacionesFNPArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria del cantón a cargo del Municipio de Chone hasta elección de dignidades de Flavio Alfaro."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria del Tribunal Supremo Electoral para Presidente del Concejo y Concejales de Flavio Alfaro."
    , funcionesAsociadas := ["convocatoriaTSEValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (29 de abril de 1988)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_manabi_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_chone_transitorio_dt1 :
    municipioAdministradorDT1 false = .municipioChone ∧
    municipioAdministradorDT1 true = .municipioFlavioAlfaro := by
  decide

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
    creacionCantonValidaArt1 .manabi true = true ∧
    creacionCantonValidaArt1 .manabi false = false ∧
    enJurisdiccionCantonArt2 .parroquiaFlavioAlfaro = true ∧
    enJurisdiccionCantonArt2 .otroTerritorio = false ∧
    linderoCardinalValidoArt3 .norte true = true ∧
    linderoCardinalValidoArt3 .sur false = false ∧
    percibeAsignacionesFNPArt4 true false = true ∧
    percibeAsignacionesFNPArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipioChone ∧
    municipioAdministradorDT1 true = .municipioFlavioAlfaro ∧
    convocatoriaTSEValidaDT2 true true = true ∧
    convocatoriaTSEValidaDT2 false true = false ∧
    leyVigenteDesdeRODFU true 19880428 = false ∧
    leyVigenteDesdeRODFU true 19880429 = true ∧
    leyVigenteDesdeRODFU true 19880430 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonFlavioAlfaro
