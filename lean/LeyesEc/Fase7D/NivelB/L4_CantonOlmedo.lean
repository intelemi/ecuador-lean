import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonOlmedo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Olmedo** (Provincia de Manabí)
(R.O. 516, 31 de agosto de 1994; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-olmedo`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonOlmedo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-olmedo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19940831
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
  | parroquiaOlmedoYRecintos
  | otroTerritorio
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipioSantaAna
  | municipioOlmedoManabi
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPublicacionRODFU : Nat := 19940831

/-- Art. 1: creación del cantón Olmedo en la provincia de Manabí con cabecera en la población del mismo nombre. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraPoblacionOlmedo : Bool) : Bool :=
  match prov with
  | .manabi => cabeceraPoblacionOlmedo
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre la actual parroquia Olmedo con sus recintos. -/
def enJurisdiccionCantonArt2 (t : TerritorioArt2) : Bool :=
  match t with
  | .parroquiaOlmedoYRecintos => true
  | .otroTerritorio => false

/-- Art. 3: límites cardinales en Manabí (carretera El Cadial-Jaboncillo, río Calvo, estero Valentín, punto 1 a 39). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoOficial

/-- Art. 4: percepción de asignaciones legales correspondientes a los cantones y especiales asignadas. -/
def percibeAsignacionesCantonalesArt4 (generalDeLey : Bool) (especialAsignada : Bool) : Bool :=
  generalDeLey || especialAsignada

/-- Disposición Transitoria Primera: administración de la parroquia Olmedo por la M.I. Municipalidad de Santa Ana hasta elección de dignidades. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioOlmedoManabi else .municipioSantaAna

/-- Disposición Transitoria Segunda: convocatoria del TSE para Presidente del Concejo y concejales conforme a la Ley de Elecciones. -/
def convocatoriaTSEValidaDT2 (convocaTSE : Bool) (conformeLeyElecciones : Bool) : Bool :=
  convocaTSE && conformeLeyElecciones

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1994-08-31). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Olmedo en la provincia de Manabí con cabecera en la población del mismo nombre."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre la actual parroquia Olmedo con sus recintos."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales del cantón Olmedo en Manabí (puntos No. 1 al No. 39)."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales que corresponden a los cantones y las especiales que le asignaren."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria por la muy ilustre Municipalidad de Santa Ana hasta elección de dignidades de Olmedo."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria por el TSE para Presidente del Concejo y concejales conforme a la Ley de Elecciones."
    , funcionesAsociadas := ["convocatoriaTSEValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (31 de agosto de 1994)."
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

theorem thm_santa_ana_transitorio_dt1 :
    municipioAdministradorDT1 false = .municipioSantaAna ∧
    municipioAdministradorDT1 true = .municipioOlmedoManabi := by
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
    enJurisdiccionCantonArt2 .parroquiaOlmedoYRecintos = true ∧
    enJurisdiccionCantonArt2 .otroTerritorio = false ∧
    linderoCardinalValidoArt3 .norte true = true ∧
    linderoCardinalValidoArt3 .este false = false ∧
    percibeAsignacionesCantonalesArt4 true false = true ∧
    percibeAsignacionesCantonalesArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipioSantaAna ∧
    municipioAdministradorDT1 true = .municipioOlmedoManabi ∧
    convocatoriaTSEValidaDT2 true true = true ∧
    convocatoriaTSEValidaDT2 false true = false ∧
    leyVigenteDesdeRODFU true 19940830 = false ∧
    leyVigenteDesdeRODFU true 19940831 = true ∧
    leyVigenteDesdeRODFU true 19940901 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonOlmedo
