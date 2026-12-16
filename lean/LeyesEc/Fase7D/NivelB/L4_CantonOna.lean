import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonOna

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Oña**
(R.O. 681, 10 de mayo de 1991; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-ona`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonOna

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-ona"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19910510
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
  | azuay
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive TerritorioArt2 where
  | parroquiaOna
  | otroTerritorio
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipioNabon
  | municipioOna
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPublicacionRODFU : Nat := 19910510

/-- Art. 1: creación del cantón Oña en la provincia del Azuay con cabecera en la ciudad de Oña. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraCiudadOna : Bool) : Bool :=
  match prov with
  | .azuay => cabeceraCiudadOna
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre el territorio que ocupa la parroquia Oña. -/
def enJurisdiccionCantonArt2 (t : TerritorioArt2) : Bool :=
  match t with
  | .parroquiaOna => true
  | .otroTerritorio => false

/-- Art. 3: límites cardinales desde la cumbre de la loma de Santa Rosa (cota 3.157 m) y Filo del Corraleja. -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoOficial

/-- Art. 4: percepción de asignaciones legales que benefician a los cantones y especiales correspondientes. -/
def percibeAsignacionesCantonalesArt4 (generalDeLey : Bool) (especial : Bool) : Bool :=
  generalDeLey || especial

/-- Disposición Transitoria Primera: administración provisional por el municipio de Nabón hasta elección de dignidades de Oña. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioOna else .municipioNabon

/-- Disposición Transitoria Segunda: determinación por el TSE de fechas de convocatoria y realización de elecciones. -/
def convocatoriaTSEValidaDT2 (determinaTSE : Bool) (paraPresidenteYConcejales : Bool) : Bool :=
  determinaTSE && paraPresidenteYConcejales

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1991-05-10). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Oña en la provincia del Azuay con cabecera en la ciudad de Oña."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre el territorio actualmente ocupado por la parroquia Oña."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales del cantón Oña desde la loma de Santa Rosa y Filo del Corraleja."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales que benefician a los cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria del cantón por el municipio de Nabón hasta elección de dignidades de Oña."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Determinación por el TSE de fechas de convocatoria y realización de elecciones para Presidente de Concejo y concejales."
    , funcionesAsociadas := ["convocatoriaTSEValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (10 de mayo de 1991)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_azuay_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_nabon_transitorio_dt1 :
    municipioAdministradorDT1 false = .municipioNabon ∧
    municipioAdministradorDT1 true = .municipioOna := by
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
    creacionCantonValidaArt1 .azuay true = true ∧
    creacionCantonValidaArt1 .azuay false = false ∧
    enJurisdiccionCantonArt2 .parroquiaOna = true ∧
    enJurisdiccionCantonArt2 .otroTerritorio = false ∧
    linderoCardinalValidoArt3 .norte true = true ∧
    linderoCardinalValidoArt3 .oeste false = false ∧
    percibeAsignacionesCantonalesArt4 true false = true ∧
    percibeAsignacionesCantonalesArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipioNabon ∧
    municipioAdministradorDT1 true = .municipioOna ∧
    convocatoriaTSEValidaDT2 true true = true ∧
    convocatoriaTSEValidaDT2 false true = false ∧
    leyVigenteDesdeRODFU true 19910509 = false ∧
    leyVigenteDesdeRODFU true 19910510 = true ∧
    leyVigenteDesdeRODFU true 19910511 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonOna
