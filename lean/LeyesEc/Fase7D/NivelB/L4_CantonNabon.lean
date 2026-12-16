import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonNabon

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Nabón**
(R.O. 745, 7 de agosto de 1987; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonNabon

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-nabon"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19870807
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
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

inductive ParroquiaArt1 where
  | nabon
  | elProgreso
  | lasNieves
  | cochapata
  | ona
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt2 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive ElementoLinderacionArt2 where
  | accidenteGeografico
  | coordenadaGeografica
  deriving DecidableEq, Repr, BEq

inductive FuenteAsignacionArt3 where
  | retencionAutomaticaPGE
  | inversionesPGE
  | fondoNacionalParticipaciones
  | otraFuenteAjena
  deriving DecidableEq, Repr, BEq

inductive EnteAdministradorDT1 where
  | municipioGiron
  | municipioNabon
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Nabón"

def integraCantonArt1 (prov : ProvinciaArt1) (parr : ParroquiaArt1) : Bool :=
  prov == .azuay &&
  cabeceraCantonalArt1 == "Nabón" &&
  match parr with
  | .nabon | .elProgreso | .lasNieves | .cochapata | .ona => true
  | .otraParroquia => false

def sectorDelimitadoArt2 (s : SectorCardinalArt2) : Bool :=
  match s with
  | .norte | .este | .sur | .oeste => true

def criterioPrevalenciaLinderoArt2
    (unicaUnidadEsCoordenada : Bool) (existeDivergencia : Bool) : ElementoLinderacionArt2 :=
  if existeDivergencia then
    if unicaUnidadEsCoordenada then .coordenadaGeografica else .accidenteGeografico
  else
    .accidenteGeografico

def percibeAsignacionArt3 (fuente : FuenteAsignacionArt3) : Bool :=
  match fuente with
  | .retencionAutomaticaPGE => true
  | .inversionesPGE => true
  | .fondoNacionalParticipaciones => true
  | .otraFuenteAjena => false

def administradorProvisionalDT1 (dignidadesElegidas : Bool) : EnteAdministradorDT1 :=
  if dignidadesElegidas then .municipioNabon else .municipioGiron

def anioEleccionesDT2 : Nat := 1988
def mesEleccionesDT2 : Nat := 1

def fechaEleccionConformeDT2 (anio mes : Nat) (ultimoDomingoMes : Bool) (conformeLeyElecciones : Bool) : Bool :=
  anio == anioEleccionesDT2 && mes == mesEleccionesDT2 && ultimoDomingoMes && conformeLeyElecciones

def fechaPublicacionRODFU : Nat := 19870807

def leyVigenteEnFechaDFU (fechaConsulta : Nat) : Bool :=
  decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Nabón en la provincia del Azuay con cabecera Nabón y cinco parroquias integrantes."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "integraCantonArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Define los linderos cardinales del cantón Nabón y la prevalencia de accidentes geográficos salvo cuando la única unidad de linderación es la coordenada."
    , funcionesAsociadas := ["sectorDelimitadoArt2", "criterioPrevalenciaLinderoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Asigna al cantón Nabón recursos de retención automática e inversiones del Presupuesto General del Estado y del Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["percibeAsignacionArt3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantiene la administración parroquial en el Municipio de Girón, derrotada cuando se elijan las dignidades del Municipio de Nabón."
    , funcionesAsociadas := ["administradorProvisionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Fija las elecciones de Presidente del Concejo y Concejales de Nabón para el último domingo de enero de 1988 conforme la Ley de Elecciones."
    , funcionesAsociadas := ["anioEleccionesDT2", "mesEleccionesDT2", "fechaEleccionConformeDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Establece la vigencia de la Ley desde su publicación en el Registro Oficial (07-08-1987)."
    , funcionesAsociadas := ["fechaPublicacionRODFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_prevalencia_lindero_art2 :
    criterioPrevalenciaLinderoArt2 false true = .accidenteGeografico ∧
    criterioPrevalenciaLinderoArt2 true true = .coordenadaGeografica := by
  exact ⟨rfl, rfl⟩

theorem thm_administracion_giron_hasta_eleccion_dt1 :
    administradorProvisionalDT1 false = .municipioGiron ∧
    administradorProvisionalDT1 true = .municipioNabon := by
  exact ⟨rfl, rfl⟩

theorem thm_vigencia_desde_publicacion_dfu :
    ∀ (f : Nat), f < fechaPublicacionRODFU → leyVigenteEnFechaDFU f = false := by
  intro f hf
  unfold leyVigenteEnFechaDFU
  simp [Nat.not_le_of_gt hf]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    integraCantonArt1 .azuay .nabon = true ∧
    integraCantonArt1 .azuay .ona = true ∧
    integraCantonArt1 .azuay .otraParroquia = false ∧
    sectorDelimitadoArt2 .norte = true ∧
    percibeAsignacionArt3 .fondoNacionalParticipaciones = true ∧
    percibeAsignacionArt3 .otraFuenteAjena = false ∧
    administradorProvisionalDT1 false = .municipioGiron ∧
    -- DT2 fronteras exactas: año 1987/1988/1989 y mes 0/1/2
    fechaEleccionConformeDT2 1987 1 true true = false ∧
    fechaEleccionConformeDT2 1988 1 true true = true ∧
    fechaEleccionConformeDT2 1989 1 true true = false ∧
    fechaEleccionConformeDT2 1988 0 true true = false ∧
    fechaEleccionConformeDT2 1988 2 true true = false ∧
    -- DFU fronteras exactas: 19870806 / 19870807 / 19870808
    leyVigenteEnFechaDFU 19870806 = false ∧
    leyVigenteEnFechaDFU 19870807 = true ∧
    leyVigenteEnFechaDFU 19870808 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonNabon
