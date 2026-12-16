import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonIsidroAyora

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Isidro Ayora**
(R.O. 1002, 2 de agosto de 1996; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-isidro-ayora`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonIsidroAyora

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-isidro-ayora"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19960802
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

inductive TerritorioArt2 where
  | parroquiaIsidroAyoraYRecintos
  | nuevaParroquiaCreada
  | territorioAjeno
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive AutoridadesAtencionDT2 where
  | lomasDeSargentilloYConsejoProvincialGuayas
  | autoridadesPropiasIsidroAyora
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def extensionTerritorialKm2Art2 : Nat := 488
def fechaPublicacionRODFU : Nat := 19960802

/-- Art. 1: creación del cantón Isidro Ayora con sede cantonal en la ciudad del mismo nombre. -/
def creacionCantonValidaArt1 (sedeEnCiudadIsidroAyora : Bool) : Bool :=
  sedeEnCiudadIsidroAyora

/-- Art. 2: jurisdicción político-administrativa y extensión territorial exacta de 488 Km². -/
def enJurisdiccionYExtensionArt2 (t : TerritorioArt2) (extensionKm2 : Nat) : Bool :=
  match t with
  | .parroquiaIsidroAyoraYRecintos | .nuevaParroquiaCreada =>
      decide (extensionKm2 == extensionTerritorialKm2Art2)
  | .territorioAjeno => false

/-- Art. 3: límites cardinales del cantón (Estero Loco, camino Cascajal-Sartanijar y coordenadas). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoOficial

/-- Art. 4: asignaciones que por ley benefician a los cantones y especiales correspondientes. -/
def percibeAsignacionesCantonalesArt4 (generalCantonal : Bool) (especial : Bool) : Bool :=
  generalCantonal || especial

/-- Disposición Transitoria Primera: resolución por el TSE de fecha de convocatoria y realización de elecciones. -/
def convocatoriaEleccionesTSEDT1 (resuelveTSE : Bool) (paraPresidenteYConcejales : Bool) : Bool :=
  resuelveTSE && paraPresidenteYConcejales

/-- Disposición Transitoria Segunda: continuidad sin suspensión atendida por Lomas de Sargentillo y Consejo Provincial del Guayas. -/
def autoridadContinuidadGestionDT2 (autoridadesPropiasEnEjercicio : Bool) : AutoridadesAtencionDT2 :=
  if autoridadesPropiasEnEjercicio then .autoridadesPropiasIsidroAyora
  else .lomasDeSargentilloYConsejoProvincialGuayas

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1996-08-02). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Isidro Ayora con sede cantonal en la ciudad de Isidro Ayora."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre parroquia Isidro Ayora, recintos y nuevas parroquias con extensión de 488 Km²."
    , funcionesAsociadas := ["enJurisdiccionYExtensionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales por Estero Loco y vértices geográficos del cantón."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales que benefician a los cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Resolución por el TSE de la fecha de convocatoria y realización de elecciones de Presidente y concejales."
    , funcionesAsociadas := ["convocatoriaEleccionesTSEDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad de gestiones administrativas, fiscales y municipales por Lomas de Sargentillo y Consejo Provincial del Guayas."
    , funcionesAsociadas := ["autoridadContinuidadGestionDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (2 de agosto de 1996)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_extension_exacta_488_art2 :
    ∀ (t : TerritorioArt2) (km2 : Nat),
      km2 ≠ 488 → enJurisdiccionYExtensionArt2 t km2 = false := by
  intro t km2 hkm
  cases t with
  | parroquiaIsidroAyoraYRecintos | nuevaParroquiaCreada =>
      unfold enJurisdiccionYExtensionArt2 extensionTerritorialKm2Art2
      simp [hkm]
  | territorioAjeno => rfl

theorem thm_continuidad_guayas_lomas_dt2 :
    autoridadContinuidadGestionDT2 false = .lomasDeSargentilloYConsejoProvincialGuayas := by
  rfl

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
    creacionCantonValidaArt1 true = true ∧
    creacionCantonValidaArt1 false = false ∧
    enJurisdiccionYExtensionArt2 .parroquiaIsidroAyoraYRecintos 487 = false ∧
    enJurisdiccionYExtensionArt2 .parroquiaIsidroAyoraYRecintos 488 = true ∧
    enJurisdiccionYExtensionArt2 .parroquiaIsidroAyoraYRecintos 489 = false ∧
    enJurisdiccionYExtensionArt2 .territorioAjeno 488 = false ∧
    linderoCardinalValidoArt3 .norte true = true ∧
    linderoCardinalValidoArt3 .sur false = false ∧
    percibeAsignacionesCantonalesArt4 true false = true ∧
    percibeAsignacionesCantonalesArt4 false false = false ∧
    convocatoriaEleccionesTSEDT1 true true = true ∧
    convocatoriaEleccionesTSEDT1 false true = false ∧
    autoridadContinuidadGestionDT2 false = .lomasDeSargentilloYConsejoProvincialGuayas ∧
    autoridadContinuidadGestionDT2 true = .autoridadesPropiasIsidroAyora ∧
    leyVigenteDesdeRODFU true 19960801 = false ∧
    leyVigenteDesdeRODFU true 19960802 = true ∧
    leyVigenteDesdeRODFU true 19960803 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonIsidroAyora
