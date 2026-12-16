import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonPindal

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Pindal**
(R.O. 253, 15 de agosto de 1989; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-pindal`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonPindal

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-pindal"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19890815
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaArt1 where
  | loja
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaJurisdiccionArt2 where
  | pindal
  | doceDeDiciembre
  | chaquinal
  | territorioEnLinderosArt3
  | otroTerritorioAjeno
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive CantonLimiteModificadoArt4 where
  | puyango
  | zapotillo
  | celica
  | otroCanton
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipioCelica
  | municipioPindal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

/-- Art. 1: creación del cantón Pindal en la provincia de Loja con cabecera en la ciudad de Pindal. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraCiudadPindal : Bool) : Bool :=
  match prov with
  | .loja => cabeceraCiudadPindal
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre Pindal, 12 de Diciembre, Chaquinal y territorios dentro de linderos del Art. 3. -/
def enJurisdiccionCantonArt2 (p : ParroquiaJurisdiccionArt2) : Bool :=
  match p with
  | .pindal | .doceDeDiciembre | .chaquinal | .territorioEnLinderosArt3 => true
  | .otroTerritorioAjeno => false

/-- Art. 3: límites cardinales (Quebrada El Caucho, Río Quillusara, Río Alamor, Quebrada Palmira, puntos 1 a 44). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoOficial

/-- Art. 4: modificación de límites de Puyango, Zapotillo y Celica en la parte colindante con Pindal. -/
def limiteCantonalModificadoArt4 (c : CantonLimiteModificadoArt4) (enParteColindante : Bool) : Bool :=
  match c with
  | .puyango | .zapotillo | .celica => enParteColindante
  | .otroCanton => false

/-- Art. 5: percepción de asignaciones legales que benefician a los cantones y especiales correspondientes. -/
def percibeAsignacionesCantonalesArt5 (generalDeLey : Bool) (especial : Bool) : Bool :=
  generalDeLey || especial

/-- Disposición Transitoria Primera: administración por el Municipio de Celica hasta elección de dignidades de Pindal. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioPindal else .municipioCelica

/-- Disposición Transitoria Segunda: resolución por el TSE de fechas de convocatoria y realización de elecciones. -/
def convocatoriaTSEValidaDT2 (resuelveTSE : Bool) (paraPresidenteYConcejales : Bool) : Bool :=
  resuelveTSE && paraPresidenteYConcejales

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Pindal en la provincia de Loja con cabecera en la ciudad de Pindal."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre las parroquias Pindal, 12 de Diciembre, Chaquinal y linderos del Art. 3."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales del cantón Pindal del punto No. 1 al No. 44."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Modificación de los límites de los cantones Puyango, Zapotillo y Celica en la parte colindante con Pindal."
    , funcionesAsociadas := ["limiteCantonalModificadoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales que benefician a los cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt5"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria de las parroquias por el Municipio de Celica hasta elección de dignidades de Pindal."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Resolución por el TSE de fechas de convocatoria y realización de elecciones para Presidente del Concejo y Concejales."
    , funcionesAsociadas := ["convocatoriaTSEValidaDT2"] }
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

theorem thm_tres_parroquias_originarias_art2 :
    enJurisdiccionCantonArt2 .pindal = true ∧
    enJurisdiccionCantonArt2 .doceDeDiciembre = true ∧
    enJurisdiccionCantonArt2 .chaquinal = true := by
  decide

theorem thm_tres_cantones_modificados_art4 :
    ∀ (c : CantonLimiteModificadoArt4),
      c ≠ .otroCanton → limiteCantonalModificadoArt4 c true = true := by
  intro c hc
  cases c with
  | puyango | zapotillo | celica => rfl
  | otroCanton => exact False.elim (hc rfl)

-- ============================================================================
-- 6. Casos representativos por unidad normativa
-- ============================================================================

example :
    creacionCantonValidaArt1 .loja true = true ∧
    creacionCantonValidaArt1 .loja false = false ∧
    enJurisdiccionCantonArt2 .chaquinal = true ∧
    enJurisdiccionCantonArt2 .otroTerritorioAjeno = false ∧
    linderoCardinalValidoArt3 .sur true = true ∧
    linderoCardinalValidoArt3 .oeste false = false ∧
    limiteCantonalModificadoArt4 .puyango true = true ∧
    limiteCantonalModificadoArt4 .otroCanton true = false ∧
    percibeAsignacionesCantonalesArt5 true false = true ∧
    percibeAsignacionesCantonalesArt5 false false = false ∧
    municipioAdministradorDT1 false = .municipioCelica ∧
    municipioAdministradorDT1 true = .municipioPindal ∧
    convocatoriaTSEValidaDT2 true true = true ∧
    convocatoriaTSEValidaDT2 false true = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonPindal
