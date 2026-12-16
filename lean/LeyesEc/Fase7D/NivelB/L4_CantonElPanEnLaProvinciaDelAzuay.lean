import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonElPanEnLaProvinciaDelAzuay

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón el Pan en la Provincia del Azuay**
(R.O. 996, 10 de agosto de 1992; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-el-pan-en-la-provincia-del-azuay`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonElPanEnLaProvinciaDelAzuay

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-el-pan-en-la-provincia-del-azuay"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19920810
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

inductive ParroquiaJurisdiccionArt2 where
  | elPan
  | palmas
  | amaluza
  | nuevaParroquiaCreada
  | otraParroquiaAjena
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipioPaute
  | municipioElPan
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPublicacionRODFU : Nat := 19920810

/-- Art. 1: creación del cantón El Pan en la provincia del Azuay con cabecera en El Pan. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraElPan : Bool) : Bool :=
  match prov with
  | .azuay => cabeceraElPan
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre El Pan, Palmas, Amaluza y parroquias que se crearen. -/
def enJurisdiccionCantonArt2 (p : ParroquiaJurisdiccionArt2) : Bool :=
  match p with
  | .elPan | .palmas | .amaluza | .nuevaParroquiaCreada => true
  | .otraParroquiaAjena => false

/-- Art. 3: linderos cardinales desde la afluencia del río Collay en el río Paute hasta el punto 15 y retorno al punto 1. -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoOficial

/-- Art. 4: percepción de asignaciones legales generales a todos los cantones y especiales propias. -/
def percibeAsignacionesCantonalesArt4 (generalCantonal : Bool) (especial : Bool) : Bool :=
  generalCantonal || especial

/-- Disposición Transitoria Primera: administración de El Pan, Palmas y Amaluza por el Municipio de Paute hasta posesión de autoridades elegidas. -/
def municipioAdministradorDT1 (autoridadesPosesionadas : Bool) : MunicipioEncargadoDT1 :=
  if autoridadesPosesionadas then .municipioElPan else .municipioPaute

/-- Disposición Transitoria Segunda: determinación por el TSE de fechas de convocatoria y elecciones para Presidente y concejales municipales. -/
def convocatoriaTSEValidaDT2 (determinaTSE : Bool) (paraPresidenteYConcejales : Bool) : Bool :=
  determinaTSE && paraPresidenteYConcejales

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1992-08-10). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón El Pan en la provincia del Azuay con cabecera cantonal en El Pan."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa integrada por El Pan, Palmas, Amaluza y las parroquias que se crearen."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Delimitación territorial cardinal por el río Collay, río Paute, loma Don Julio y sendero a Las Juntas."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales que benefician a todos los cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria de El Pan, Palmas y Amaluza por el Municipio de Paute hasta posesión de autoridades elegidas."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Determinación por el Tribunal Supremo Electoral de fechas de convocatoria y elecciones de Presidente y concejales."
    , funcionesAsociadas := ["convocatoriaTSEValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la fecha de publicación en el Registro Oficial (10 de agosto de 1992)."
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

theorem thm_tres_parroquias_originarias_art2 :
    enJurisdiccionCantonArt2 .elPan = true ∧
    enJurisdiccionCantonArt2 .palmas = true ∧
    enJurisdiccionCantonArt2 .amaluza = true := by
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
    enJurisdiccionCantonArt2 .palmas = true ∧
    enJurisdiccionCantonArt2 .amaluza = true ∧
    enJurisdiccionCantonArt2 .otraParroquiaAjena = false ∧
    linderoCardinalValidoArt3 .norte true = true ∧
    linderoCardinalValidoArt3 .oeste false = false ∧
    percibeAsignacionesCantonalesArt4 false true = true ∧
    percibeAsignacionesCantonalesArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipioPaute ∧
    municipioAdministradorDT1 true = .municipioElPan ∧
    convocatoriaTSEValidaDT2 true true = true ∧
    convocatoriaTSEValidaDT2 false true = false ∧
    leyVigenteDesdeRODFU true 19920809 = false ∧
    leyVigenteDesdeRODFU true 19920810 = true ∧
    leyVigenteDesdeRODFU true 19920811 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonElPanEnLaProvinciaDelAzuay
