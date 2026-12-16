import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonPabloSexto

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Pablo Sexto**
(R.O. 439, 24 de octubre de 2001; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-pablo-sexto`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonPabloSexto

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-pablo-sexto"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 20011024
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
  | moronaSantiago
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive TerritorioArt2 where
  | parroquiaPabloSexto
  | otroTerritorio
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipioHuamboya
  | municipioPabloSexto
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPublicacionRODFU : Nat := 20011024

/-- Art. 1: creación del cantón Pablo Sexto en Morona Santiago con cabecera en la ciudad de Pablo Sexto. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraCiudadPabloSexto : Bool) : Bool :=
  match prov with
  | .moronaSantiago => cabeceraCiudadPabloSexto
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre el territorio y límites de la actual parroquia Pablo Sexto. -/
def enJurisdiccionCantonArt2 (t : TerritorioArt2) (dentroLimitesParroquia : Bool) : Bool :=
  match t with
  | .parroquiaPabloSexto => dentroLimitesParroquia
  | .otroTerritorio => false

/-- Art. 3: límites cardinales (Cordillera Oriental de los Andes, Cordillera de Huamboya, cerro El Altar, río Ventanas). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoOficial

/-- Art. 4: percepción de asignaciones legales que benefician a los cantones y especiales correspondientes. -/
def percibeAsignacionesCantonalesArt4 (generalDeLey : Bool) (especial : Bool) : Bool :=
  generalDeLey || especial

/-- Disposición Transitoria Primera: administración provisional por el Municipio de Huamboya hasta elección de dignidades. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioPabloSexto else .municipioHuamboya

/-- Disposición Transitoria Segunda: resolución por el TSE de fecha de convocatoria y realización de elecciones. -/
def convocatoriaTSEValidaDT2 (resuelveTSE : Bool) (paraPresidenteYConcejales : Bool) : Bool :=
  resuelveTSE && paraPresidenteYConcejales

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (2001-10-24). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Pablo Sexto en la provincia de Morona Santiago con cabecera en la ciudad de Pablo Sexto."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva del territorio y límites de la actual parroquia Pablo Sexto."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales por las cordilleras Oriental de los Andes y de Huamboya, cerro El Altar y río Ventanas."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales que benefician a los cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria del cantón a cargo del Municipio de Huamboya hasta elección de dignidades."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Resolución por el TSE de fecha de convocatoria y realización de elecciones para Presidente del Concejo y concejales."
    , funcionesAsociadas := ["convocatoriaTSEValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (24 de octubre de 2001)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_morona_santiago_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_huamboya_transitorio_dt1 :
    municipioAdministradorDT1 false = .municipioHuamboya ∧
    municipioAdministradorDT1 true = .municipioPabloSexto := by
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
    creacionCantonValidaArt1 .moronaSantiago true = true ∧
    creacionCantonValidaArt1 .moronaSantiago false = false ∧
    enJurisdiccionCantonArt2 .parroquiaPabloSexto true = true ∧
    enJurisdiccionCantonArt2 .otroTerritorio true = false ∧
    linderoCardinalValidoArt3 .norte true = true ∧
    linderoCardinalValidoArt3 .sur false = false ∧
    percibeAsignacionesCantonalesArt4 true false = true ∧
    percibeAsignacionesCantonalesArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipioHuamboya ∧
    municipioAdministradorDT1 true = .municipioPabloSexto ∧
    convocatoriaTSEValidaDT2 true true = true ∧
    convocatoriaTSEValidaDT2 false true = false ∧
    leyVigenteDesdeRODFU true 20011023 = false ∧
    leyVigenteDesdeRODFU true 20011024 = true ∧
    leyVigenteDesdeRODFU true 20011025 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonPabloSexto
