import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonCentinelaDelCondor

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Centinela del Cóndor**
(R.O. 658, 21 de marzo de 1995; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonCentinelaDelCondor

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-centinela-del-condor"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19950321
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

inductive ParroquiaCentinelaCondor where
  | zumbi
  | paquisha
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive RumboCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive AutoridadTransitoriaCondor where
  | autoridadesCentinelaDelCondor
  | autoridadesZamoraYZamoraChinchipe
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación en Zamora Chinchipe, cabecera cantonal Zumbi
def esCabeceraCantonalZamoraChinchipeArt1 (p : ParroquiaCentinelaCondor) (enZamoraChinchipe : Bool) : Bool :=
  match p with
  | .zumbi => enZamoraChinchipe
  | _ => false

-- Art. 2: Jurisdicción comprende parroquias Zumbi y Paquisha
def integraJurisdiccionCondorArt2 (p : ParroquiaCentinelaCondor) : Bool :=
  match p with
  | .zumbi => true
  | .paquisha => true
  | .otraParroquia => false

-- Art. 3: Límites cardinales
def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Vértice No. 119, ramal quebradas Panguintza y Yantzaza, cerro Pan de Azúcar, quebrada Piedra Liza y río Zamora hasta límites internacionales"
  | .este => "Límites internacionales del Ecuador"
  | .sur => "Quebrada La Wintza, río Nangaritza y quebrada Mayaycu hasta límites internacionales"
  | .oeste => "Cordilleras Nanguipa y Chamico, quebrada Nanguipa, río Zamora, quebrada Sopalca y río Piuntza hasta vértice No. 119"

-- Art. 4: Asignaciones legales generales y especiales para cantones
def percibeAsignacionesCantonArt4 (esAsignacionGeneralCantones esAsignacionEspecial : Bool) : Bool :=
  esAsignacionGeneralCantones || esAsignacionEspecial

-- Disposición Transitoria Primera: TSE convoca elecciones en 90 días; mandato de electos hasta 10-08-1996
def plazoConvocatoriaEleccionesDiasDT1 : Dias := ⟨90⟩
def fechaFinMandatoElectosDT1 : FechaCalendario := ⟨1996, 8, 10⟩

def convocatoriaEnPlazoYMandatoVigenteDT1 (diasConvocatoria : Dias) (fechaConsulta : FechaCalendario) : Bool :=
  decide (diasConvocatoria.valor ≤ plazoConvocatoriaEleccionesDiasDT1.valor) &&
  fechaLe fechaConsulta fechaFinMandatoElectosDT1

-- Disposición Transitoria Segunda: continuidad atendida por autoridades de Zamora y Zamora Chinchipe
def autoridadCompetenteTransitoriaDT2 (autoridadesCantonConstituidas : Bool) : AutoridadTransitoriaCondor :=
  if autoridadesCantonConstituidas then .autoridadesCentinelaDelCondor
  else .autoridadesZamoraYZamoraChinchipe

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del cantón Centinela del Cóndor en la provincia de Zamora Chinchipe con cabecera cantonal en Zumbi."
    , funcionesAsociadas := ["esCabeceraCantonalZamoraChinchipeArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa integrada por las parroquias Zumbi y Paquisha."
    , funcionesAsociadas := ["integraJurisdiccionCondorArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fijación de límites territoriales del cantón al Norte, Este, Sur y Oeste."
    , funcionesAsociadas := ["descripcionLinderoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de las asignaciones legales generales para cantones y las especiales que le correspondan."
    , funcionesAsociadas := ["percibeAsignacionesCantonArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a elecciones de concejales por el TSE en 90 días y permanencia en funciones de los electos hasta el 10 de agosto de 1996."
    , funcionesAsociadas := ["plazoConvocatoriaEleccionesDiasDT1", "fechaFinMandatoElectosDT1", "convocatoriaEnPlazoYMandatoVigenteDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad de gestiones administrativas, fiscales y municipales por autoridades del cantón Zamora y provincia de Zamora Chinchipe."
    , funcionesAsociadas := ["autoridadCompetenteTransitoriaDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cabecera_integra_jurisdiccion_art2 :
    ∀ (p : ParroquiaCentinelaCondor) (b : Bool),
      esCabeceraCantonalZamoraChinchipeArt1 p b = true → integraJurisdiccionCondorArt2 p = true := by
  intro p b h
  cases p <;> simp_all [esCabeceraCantonalZamoraChinchipeArt1, integraJurisdiccionCondorArt2]

theorem thm_convocatoria_fuera_de_90_dias_invalida_dt1 :
    ∀ (d : Dias) (f : FechaCalendario),
      d.valor > 90 →
      convocatoriaEnPlazoYMandatoVigenteDT1 d f = false := by
  intro d f hd
  unfold convocatoriaEnPlazoYMandatoVigenteDT1 plazoConvocatoriaEleccionesDiasDT1
  simp [Nat.not_le_of_gt hd]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esCabeceraCantonalZamoraChinchipeArt1 .zumbi true = true ∧
    integraJurisdiccionCondorArt2 .paquisha = true ∧
    integraJurisdiccionCondorArt2 .otraParroquia = false ∧
    (descripcionLinderoArt3 .este).length > 0 ∧
    percibeAsignacionesCantonArt4 true false = true ∧
    -- DT1 (89/90/91 días y fecha 10-08-1996)
    convocatoriaEnPlazoYMandatoVigenteDT1 ⟨89⟩ ⟨1996, 8, 10⟩ = true ∧
    convocatoriaEnPlazoYMandatoVigenteDT1 ⟨90⟩ ⟨1996, 8, 10⟩ = true ∧
    convocatoriaEnPlazoYMandatoVigenteDT1 ⟨91⟩ ⟨1996, 8, 10⟩ = false ∧
    convocatoriaEnPlazoYMandatoVigenteDT1 ⟨90⟩ ⟨1996, 8, 9⟩ = true ∧
    convocatoriaEnPlazoYMandatoVigenteDT1 ⟨90⟩ ⟨1996, 8, 11⟩ = false ∧
    autoridadCompetenteTransitoriaDT2 false = .autoridadesZamoraYZamoraChinchipe ∧
    autoridadCompetenteTransitoriaDT2 true = .autoridadesCentinelaDelCondor := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonCentinelaDelCondor
