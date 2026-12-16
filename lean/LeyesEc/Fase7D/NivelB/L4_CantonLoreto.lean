import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonLoreto

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Loreto**
(R.O. S. 995, 7 de agosto de 1992; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-loreto`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonLoreto

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-loreto"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19920807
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
  | napo
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaJurisdiccionArt2 where
  | loreto
  | avila
  | puertoMurialdo
  | sanJoseDePayamino
  | otraParroquiaAjena
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipiosOrigenPertenencia
  | municipioLoreto
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPublicacionRODFU : Nat := 19920807

/-- Art. 1: creación del cantón Loreto en la provincia de Napo con cabecera en Loreto. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraLoreto : Bool) : Bool :=
  match prov with
  | .napo => cabeceraLoreto
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre Loreto, Avila, Puerto Murialdo y San José de Payamino. -/
def enJurisdiccionCantonArt2 (p : ParroquiaJurisdiccionArt2) : Bool :=
  match p with
  | .loreto | .avila | .puertoMurialdo | .sanJoseDePayamino => true
  | .otraParroquiaAjena => false

/-- Art. 3: límites cardinales desde la cima del cerro Bijal (cota 2015 m) hasta el punto No. 34 y retorno. -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoOficial

/-- Art. 4: percepción por el Municipio de Loreto de asignaciones generales a cantones y especiales. -/
def percibeAsignacionesCantonalesArt4 (generalDeLey : Bool) (especial : Bool) : Bool :=
  generalDeLey || especial

/-- Disposición Transitoria Primera: administración por los municipios de origen hasta elección de dignidades de Loreto. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioLoreto else .municipiosOrigenPertenencia

/-- Disposición Transitoria Segunda: convocatoria del TSE a elecciones de Presidente y concejales de Loreto. -/
def convocatoriaTSEValidaDT2 (convocaTSE : Bool) (conformeALey : Bool) : Bool :=
  convocaTSE && conformeALey

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1992-08-07). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Loreto en la provincia de Napo con cabecera cantonal en Loreto."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de Loreto, Avila, Puerto Murialdo y San José de Payamino."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales del cantón Loreto del punto No. 1 (cerro Bijal) al No. 34."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción por el Municipio de Loreto de las asignaciones legales a cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria por los municipios a los que pertenecen las parroquias hasta elección de dignidades de Loreto."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria del Tribunal Supremo Electoral a elecciones de Presidente y concejales del cantón Loreto."
    , funcionesAsociadas := ["convocatoriaTSEValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (7 de agosto de 1992)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_napo_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_cuatro_parroquias_loreto_art2 :
    enJurisdiccionCantonArt2 .loreto = true ∧
    enJurisdiccionCantonArt2 .avila = true ∧
    enJurisdiccionCantonArt2 .puertoMurialdo = true ∧
    enJurisdiccionCantonArt2 .sanJoseDePayamino = true := by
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
    creacionCantonValidaArt1 .napo true = true ∧
    creacionCantonValidaArt1 .napo false = false ∧
    enJurisdiccionCantonArt2 .sanJoseDePayamino = true ∧
    enJurisdiccionCantonArt2 .otraParroquiaAjena = false ∧
    linderoCardinalValidoArt3 .norte true = true ∧
    linderoCardinalValidoArt3 .sur false = false ∧
    percibeAsignacionesCantonalesArt4 true false = true ∧
    percibeAsignacionesCantonalesArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipiosOrigenPertenencia ∧
    municipioAdministradorDT1 true = .municipioLoreto ∧
    convocatoriaTSEValidaDT2 true true = true ∧
    convocatoriaTSEValidaDT2 false true = false ∧
    leyVigenteDesdeRODFU true 19920806 = false ∧
    leyVigenteDesdeRODFU true 19920807 = true ∧
    leyVigenteDesdeRODFU true 19920808 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonLoreto
