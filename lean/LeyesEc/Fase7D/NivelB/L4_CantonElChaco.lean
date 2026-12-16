import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonElChaco

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón el Chaco**
(R.O. 943, 26 de mayo de 1988; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonElChaco

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-el-chaco"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19880526
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ParroquiaElChaco where
  | elChaco
  | sardinas
  | linares
  | santaRosa
  | gonzaloDiazDePineda
  | oyacachi
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive RumboCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive AutoridadTransitoriaElChaco where
  | municipioElChacoPosesionado
  | municipioQuijos
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación en Provincia de Napo, cabecera ciudad de El Chaco
def esCabeceraCantonalNapoArt1 (p : ParroquiaElChaco) (enNapo : Bool) : Bool :=
  match p with
  | .elChaco => enNapo
  | _ => false

-- Art. 2: Jurisdicción comprende las 6 parroquias nombradas
def integraJurisdiccionElChacoArt2 (p : ParroquiaElChaco) : Bool :=
  match p with
  | .otraParroquia => false
  | _ => true

-- Art. 3: Linderos cardinales
def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Cerro Saraurco, ríos Huataringo/Clavadero, Azuela, Salado, volcán y río Reventador, Quijos y Coca hasta río Dashiño"
  | .este => "Meridiano desde río Dashiño, río Paushiyacu, esteros sin nombre 1 y 2 hasta río Payamino"
  | .sur => "Río Payamino, río Bigay, río Molino, divisorias Molino-Suno y Pacayacu-Borja, quebrada Gaita Llaucana, divisorias hasta cerro Rocoso"
  | .oeste => "Cordillera de los Andes desde cerro Rocoso separando Uraviz/Pisambilla/Rondococha/Sayaro y Oyacachi hasta cerro Saraurco"

-- Art. 4: Asignaciones de Retención Automática e inversiones del Fondo Nacional de Participaciones
def percibeRetencionAutomaticaFNPArt4 (esRetencionAutomaticaFNP esInversionFNP : Bool) : Bool :=
  esRetencionAutomaticaFNP || esInversionFNP

-- Disposición Transitoria Primera: administración provisional por Municipio de Quijos hasta elección y posesión
def autoridadAdministracionTransitoriaDT1 (presidenteYConcejalesPosesionados : Bool) : AutoridadTransitoriaElChaco :=
  if presidenteYConcejalesPosesionados then .municipioElChacoPosesionado
  else .municipioQuijos

-- Disposición Transitoria Segunda: TSE convoca elecciones de Presidente y Concejales conforme a la Ley
def convocatoriaEleccionesTSEValidaDT2 (convocaPresidenteYConcejalesConformeLey : Bool) : Bool :=
  convocaPresidenteYConcejalesConformeLey

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón El Chaco en la provincia de Napo con cabecera cantonal en la ciudad de El Chaco."
    , funcionesAsociadas := ["esCabeceraCantonalNapoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa integrada por El Chaco, Sardinas, Linares, Santa Rosa, Gonzalo Díaz de Pineda (El Bombón) y Oyacachi."
    , funcionesAsociadas := ["integraJurisdiccionElChacoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Linderos territoriales del Cantón El Chaco al Norte, Este, Sur y Oeste."
    , funcionesAsociadas := ["descripcionLinderoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones de Retención Automática e inversiones correspondientes del Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["percibeRetencionAutomaticaFNPArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria del nuevo cantón por el Municipio de Quijos hasta que se elijan y posesionen Presidente y Concejales de El Chaco."
    , funcionesAsociadas := ["autoridadAdministracionTransitoriaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria legal de elecciones por el Tribunal Supremo Electoral para Presidente y Concejales de El Chaco."
    , funcionesAsociadas := ["convocatoriaEleccionesTSEValidaDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_seis_parroquias_integradas_art2 :
    ∀ (p : ParroquiaElChaco),
      p ≠ .otraParroquia →
      integraJurisdiccionElChacoArt2 p = true := by
  intro p hp
  cases p <;> first | exact False.elim (hp rfl) | rfl

theorem thm_quijos_administra_hasta_posesion_dt1 :
    autoridadAdministracionTransitoriaDT1 false = .municipioQuijos ∧
    autoridadAdministracionTransitoriaDT1 true = .municipioElChacoPosesionado := by
  exact ⟨rfl, rfl⟩

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    esCabeceraCantonalNapoArt1 .elChaco true = true ∧
    integraJurisdiccionElChacoArt2 .oyacachi = true ∧
    integraJurisdiccionElChacoArt2 .gonzaloDiazDePineda = true ∧
    integraJurisdiccionElChacoArt2 .otraParroquia = false ∧
    (descripcionLinderoArt3 .norte).length > 0 ∧
    percibeRetencionAutomaticaFNPArt4 true false = true ∧
    autoridadAdministracionTransitoriaDT1 false = .municipioQuijos ∧
    autoridadAdministracionTransitoriaDT1 true = .municipioElChacoPosesionado ∧
    convocatoriaEleccionesTSEValidaDT2 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonElChaco
