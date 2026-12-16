import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonOlmedoLoja

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Olmedo (Provincia de Loja)**
(R.O. 9, 24 de febrero de 1997, Ley No. 3; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-olmedo-loja`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonOlmedoLoja

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-olmedo-loja"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19970224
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
  | loja
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaJurisdiccionArt2 where
  | olmedoYRecintos
  | laTingue
  | otraParroquiaAjena
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipalidadPaltas
  | municipioOlmedoLoja
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPromulgacionRODFU : Nat := 19970224

/-- Art. 1: creación del cantón Olmedo en la provincia de Loja con cabecera en la población homónima. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraPoblacionOlmedo : Bool) : Bool :=
  match prov with
  | .loja => cabeceraPoblacionOlmedo
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa comprende parroquia Olmedo con recintos y parroquia La Tingue. -/
def enJurisdiccionCantonArt2 (p : ParroquiaJurisdiccionArt2) : Bool :=
  match p with
  | .olmedoYRecintos | .laTingue => true
  | .otraParroquiaAjena => false

/-- Art. 3: límites cardinales (vértice Chinchacruz cota 1.919 m., lomas Gramalote y Guacayashca). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoOficial

/-- Art. 4: percepción de asignaciones legales que benefician a los cantones y especiales correspondientes. -/
def percibeAsignacionesCantonalesArt4 (generalDeLey : Bool) (especial : Bool) : Bool :=
  generalDeLey || especial

/-- Disposición Transitoria Primera: administración transitoria a cargo de la Municipalidad de Paltas hasta elección de dignidades. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioOlmedoLoja else .municipalidadPaltas

/-- Disposición Transitoria Segunda: convocatoria del TSE para Alcalde y Concejales conforme a la Ley de Elecciones. -/
def convocatoriaTSEValidaDT2 (convocaTSE : Bool) (conformeLeyElecciones : Bool) : Bool :=
  convocaTSE && conformeLeyElecciones

/-- Disposición Final Única: vigencia desde promulgación en Registro Oficial (1997-02-24). -/
def leyVigenteDesdeRODFU (promulgadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  promulgadaEnRO && decide (fechaPromulgacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Olmedo en la provincia de Loja con cabecera en la población del mismo nombre."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de la parroquia Olmedo con sus recintos y la parroquia La Tingue."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales del cantón Olmedo (Loja) desde vértice geodésico Chinchacruz."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales que benefician a los cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria a cargo de la Municipalidad de Paltas hasta elección de dignidades de Olmedo."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria por el TSE para Alcalde y Concejales conforme a la Ley de Elecciones."
    , funcionesAsociadas := ["convocatoriaTSEValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su promulgación en el Registro Oficial (24 de febrero de 1997)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_loja_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_la_tingue_incluida_art2 :
    enJurisdiccionCantonArt2 .olmedoYRecintos = true ∧
    enJurisdiccionCantonArt2 .laTingue = true := by
  decide

theorem thm_antes_ro_no_vigente_dfu :
    ∀ (f : Nat), f < fechaPromulgacionRODFU → leyVigenteDesdeRODFU true f = false := by
  intro f hf
  unfold leyVigenteDesdeRODFU
  have hnot : ¬ (fechaPromulgacionRODFU ≤ f) := by omega
  simp [hnot]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) y casos por unidad
-- ============================================================================

example :
    creacionCantonValidaArt1 .loja true = true ∧
    creacionCantonValidaArt1 .loja false = false ∧
    enJurisdiccionCantonArt2 .laTingue = true ∧
    enJurisdiccionCantonArt2 .otraParroquiaAjena = false ∧
    linderoCardinalValidoArt3 .sur true = true ∧
    linderoCardinalValidoArt3 .oeste false = false ∧
    percibeAsignacionesCantonalesArt4 true false = true ∧
    percibeAsignacionesCantonalesArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipalidadPaltas ∧
    municipioAdministradorDT1 true = .municipioOlmedoLoja ∧
    convocatoriaTSEValidaDT2 true true = true ∧
    convocatoriaTSEValidaDT2 false true = false ∧
    leyVigenteDesdeRODFU true 19970223 = false ∧
    leyVigenteDesdeRODFU true 19970224 = true ∧
    leyVigenteDesdeRODFU true 19970225 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonOlmedoLoja
