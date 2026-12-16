import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonChambo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Chambo**
(R.O. 896, 18 de marzo de 1988, Ley No. 84; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-chambo`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonChambo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-chambo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19880318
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
  | chimborazo
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive TerritorioArt2 where
  | parroquiaChambo
  | otroTerritorio
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipioRiobamba
  | municipioChambo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPublicacionRODFU : Nat := 19880318

/-- Art. 1: creación del cantón Chambo en Chimborazo con cabecera en la ciudad de Chambo. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraCiudadChambo : Bool) : Bool :=
  match prov with
  | .chimborazo => cabeceraCiudadChambo
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre el territorio de la parroquia Chambo. -/
def enJurisdiccionCantonArt2 (t : TerritorioArt2) : Bool :=
  match t with
  | .parroquiaChambo => true
  | .otroTerritorio => false

/-- Art. 3: linderos hidrográficos cardinales (Quebrada Puchulcahuan, Río Chambo, Quebrada Daldal, Río Chibunga). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enLimiteHidro : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enLimiteHidro

/-- Art. 4: asignaciones de Retención Automática e inversiones del Fondo Nacional de Participaciones. -/
def percibeFondoParticipacionesArt4 (esRetencionAutomatica : Bool) (esInversionFNP : Bool) : Bool :=
  esRetencionAutomatica || esInversionFNP

/-- Disposición Transitoria Primera: administración provisional a cargo del Municipio de Riobamba hasta elección de dignidades. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioChambo else .municipioRiobamba

/-- Disposición Transitoria Segunda: convocatoria TSE para Presidente del Concejo y Concejales de Chambo. -/
def convocatoriaTSEValidaDT2 (convocaTSE : Bool) (conformeALey : Bool) : Bool :=
  convocaTSE && conformeALey

/-- Disposición Final Única: vigencia desde su publicación en el Registro Oficial (1988-03-18). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Chambo en la provincia de Chimborazo con cabecera en la ciudad de Chambo."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre el territorio ocupado por la parroquia Chambo."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales hidrográficos entre las quebradas Puchulcahuan, Daldal y los ríos Chambo y Chibunga."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones de Retención Automática e inversiones del Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["percibeFondoParticipacionesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración provisional del cantón a cargo del Municipio de Riobamba hasta elección de dignidades de Chambo."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria del Tribunal Supremo Electoral para Presidente del Concejo y Concejales de Chambo."
    , funcionesAsociadas := ["convocatoriaTSEValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (18 de marzo de 1988)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_chimborazo_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_riobamba_transitorio_dt1 :
    municipioAdministradorDT1 false = .municipioRiobamba ∧
    municipioAdministradorDT1 true = .municipioChambo := by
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
    creacionCantonValidaArt1 .chimborazo true = true ∧
    creacionCantonValidaArt1 .chimborazo false = false ∧
    enJurisdiccionCantonArt2 .parroquiaChambo = true ∧
    enJurisdiccionCantonArt2 .otroTerritorio = false ∧
    linderoCardinalValidoArt3 .este true = true ∧
    linderoCardinalValidoArt3 .sur false = false ∧
    percibeFondoParticipacionesArt4 true false = true ∧
    percibeFondoParticipacionesArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipioRiobamba ∧
    municipioAdministradorDT1 true = .municipioChambo ∧
    convocatoriaTSEValidaDT2 true true = true ∧
    convocatoriaTSEValidaDT2 true false = false ∧
    leyVigenteDesdeRODFU true 19880317 = false ∧
    leyVigenteDesdeRODFU true 19880318 = true ∧
    leyVigenteDesdeRODFU true 19880319 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonChambo
