import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonLomasDeSargentillo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Lomas de Sargentillo**
(R.O. 984, 22 de julio de 1992; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonLomasDeSargentillo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-lomas-de-sargentillo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19920722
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

inductive ParroquiaLomasDeSargentillo where
  | lomasDeSargentillo
  | isidroAyora
  | parroquiaNuevaCreada
  deriving DecidableEq, Repr, BEq

inductive RumboCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive AutoridadTransitoriaLomas where
  | municipioLomasDeSargentilloElecto
  | municipalidadDaule
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación en Provincia del Guayas, cabecera ciudad de Lomas de Sargentillo
def esCabeceraCantonalGuayasArt1 (p : ParroquiaLomasDeSargentillo) (enGuayas : Bool) : Bool :=
  match p with
  | .lomasDeSargentillo => enGuayas
  | _ => false

-- Art. 2: Jurisdicción comprende Lomas de Sargentillo, Isidro Ayora y las que se crearen
def integraJurisdiccionLomasArt2 (p : ParroquiaLomasDeSargentillo) (creadaLegalmente : Bool) : Bool :=
  match p with
  | .lomasDeSargentillo => true
  | .isidroAyora => true
  | .parroquiaNuevaCreada => creadaLegalmente

-- Art. 3: Límites cardinales (tramos aproximados de 300 m en estero Loco y 100 m en vía Lomas-Piedrahita)
def distanciaEsteroLocoMetrosArt3 : Nat := 300
def distanciaViaLomasPiedrahitaMetrosArt3 : Nat := 100

def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Estero Loco, camino Cascajal-Sartanijar, estero Grande y 300 m por estero Loco hasta bocatoma de canal de riego"
  | .este => "Canal de riego, Las Chacras, río Magro, vía Lomas-Piedrahita (100 m), lago Cimarrón, río Bijagual y cordillera Del Paco"
  | .sur => "Cordillera Las Masas separando cuencas río Paco y río Boysen hasta nacientes del estero El Arenoso"
  | .oeste => "Estero El Arenoso, río Bachillero, estero El Grital, estero del Limón, estero Hondo, Carrizal-Zamora Nuevo y estero Loco"

def tramosMetricosReferencialesArt3 (metrosEsteroLoco metrosViaNobol : Nat) : Bool :=
  decide (metrosEsteroLoco == distanciaEsteroLocoMetrosArt3 && metrosViaNobol == distanciaViaLomasPiedrahitaMetrosArt3)

-- Art. 4: Asignaciones que por Ley le corresponden y especiales
def percibeAsignacionesCantonArt4 (asignacionLegal asignacionEspecial : Bool) : Bool :=
  asignacionLegal || asignacionEspecial

-- Disposición Transitoria Primera: administración transitoria por Municipalidad de Daule hasta elegir dignidades
def autoridadAdministracionTransitoriaDT1 (dignidadesElectas : Bool) : AutoridadTransitoriaLomas :=
  if dignidadesElectas then .municipioLomasDeSargentilloElecto
  else .municipalidadDaule

-- Disposición Transitoria Segunda: TSE convoca a elecciones de Presidente del Concejo y concejales según Ley de Elecciones
def convocatoriaEleccionesTSEValidaDT2 (conformeLeyElecciones : Bool) : Bool :=
  conformeLeyElecciones

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del cantón Lomas de Sargentillo en la provincia del Guayas con cabecera en la ciudad homónima."
    , funcionesAsociadas := ["esCabeceraCantonalGuayasArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprendida por Lomas de Sargentillo, Isidro Ayora con sus recintos y las parroquias que se crearen."
    , funcionesAsociadas := ["integraJurisdiccionLomasArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales del cantón al Norte, Este, Sur y Oeste, incluyendo referencias de 300 m en estero Loco y 100 m en vía Lomas-Piedrahita."
    , funcionesAsociadas := ["distanciaEsteroLocoMetrosArt3", "distanciaViaLomasPiedrahitaMetrosArt3", "descripcionLinderoArt3", "tramosMetricosReferencialesArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de las asignaciones legales y las especiales que le correspondan."
    , funcionesAsociadas := ["percibeAsignacionesCantonArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Continuidad de administración de Lomas de Sargentillo e Isidro Ayora a cargo de la Municipalidad de Daule hasta elección de dignidades."
    , funcionesAsociadas := ["autoridadAdministracionTransitoriaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a elecciones de Presidente del Concejo y concejales por el TSE en el tiempo de la Ley de Elecciones."
    , funcionesAsociadas := ["convocatoriaEleccionesTSEValidaDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_parroquias_originarias_integradas_art2 :
    ∀ (b : Bool),
      integraJurisdiccionLomasArt2 .lomasDeSargentillo b = true ∧
      integraJurisdiccionLomasArt2 .isidroAyora b = true := by
  intro b
  exact ⟨rfl, rfl⟩

theorem thm_daule_administra_hasta_elecciones_dt1 :
    autoridadAdministracionTransitoriaDT1 false = .municipalidadDaule ∧
    autoridadAdministracionTransitoriaDT1 true = .municipioLomasDeSargentilloElecto := by
  exact ⟨rfl, rfl⟩

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esCabeceraCantonalGuayasArt1 .lomasDeSargentillo true = true ∧
    integraJurisdiccionLomasArt2 .isidroAyora false = true ∧
    integraJurisdiccionLomasArt2 .parroquiaNuevaCreada false = false ∧
    integraJurisdiccionLomasArt2 .parroquiaNuevaCreada true = true ∧
    (descripcionLinderoArt3 .norte).length > 0 ∧
    -- Art. 3 fronteras 299/300/301 m y 99/100/101 m
    tramosMetricosReferencialesArt3 299 100 = false ∧
    tramosMetricosReferencialesArt3 300 100 = true ∧
    tramosMetricosReferencialesArt3 301 100 = false ∧
    tramosMetricosReferencialesArt3 300 99 = false ∧
    tramosMetricosReferencialesArt3 300 101 = false ∧
    percibeAsignacionesCantonArt4 true false = true ∧
    autoridadAdministracionTransitoriaDT1 false = .municipalidadDaule ∧
    convocatoriaEleccionesTSEValidaDT2 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonLomasDeSargentillo
