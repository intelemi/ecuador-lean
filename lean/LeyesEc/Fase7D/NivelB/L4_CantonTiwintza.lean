import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonTiwintza

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Tiwintza**
(Suplemento del Registro Oficial No. 689 de 23 de octubre de 2002; 7/7 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonTiwintza

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-tiwintza"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 20021023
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

inductive ParroquiaTiwintza where
  | santiago
  | sanJoseDeMorona
  | parroquiaNuevaCreada
  deriving DecidableEq, Repr, BEq

inductive RumboCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive AutoridadTransitoriaTiwintza where
  | autoridadesTiwintzaPosesionadas
  | autoridadesSantiagoDeMendez
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación en la provincia de Morona Santiago, cabecera ciudad de Santiago
def esCabeceraCantonalArt1 (p : ParroquiaTiwintza) (enMoronaSantiago : Bool) : Bool :=
  match p with
  | .santiago => enMoronaSantiago
  | .sanJoseDeMorona => false
  | .parroquiaNuevaCreada => false

-- Art. 2: Jurisdicción político-administrativa
def integraJurisdiccionTiwintzaArt2 (p : ParroquiaTiwintza) (creadaLegalmente : Bool) : Bool :=
  match p with
  | .santiago => true
  | .sanJoseDeMorona => true
  | .parroquiaNuevaCreada => creadaLegalmente

-- Art. 3: Límites cardinales y tramo de 3.6 km (3600 m) por el río Chapis / Chapiza
def distanciaTramoChapizaMetrosArt3 : Nat := 3600

def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Nacimiento Yuquianzas, cerros cota 1745-1077, río Pitiu, Chinkianas, Yaupi, Chapiza (3.6 km), lindero Sevilla Don Bosco y Cangaime hasta Panientza"
  | .este => "Meridiano geográfico al Sur desde punto 18 hasta límites internacionales del Ecuador"
  | .sur => "Límites internacionales de la República del Ecuador"
  | .oeste => "Ríos Yuquianzas, Namangosa, Santiago, Wampa, cordillera Wampa Naint, Inchi, Inchinamas, Namas y Mayalico hasta límites internacionales"

def tramoChapizaSuficienteMetrosArt3 (metros : Nat) : Bool :=
  decide (metros ≥ distanciaTramoChapizaMetrosArt3)

-- Art. 4: Asignaciones legales generales y especiales
def percibeAsignacionesCantonArt4 (esAsignacionGeneralCantones esAsignacionEspecial : Bool) : Bool :=
  esAsignacionGeneralCantones || esAsignacionEspecial

-- Disposición Transitoria Primera: 90 días para convocar elecciones de Alcalde y concejales
def plazoConvocatoriaEleccionesDiasDT1 : Dias := ⟨90⟩

def convocatoriaEleccionesEnPlazoDT1 (diasDesdeVigencia : Dias) (esAlcaldeOConcejales : Bool) : Bool :=
  esAlcaldeOConcejales && decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaEleccionesDiasDT1.valor)

-- Disposición Transitoria Segunda: continuidad administrativa sin suspensión ni reducción de recursos
def autoridadCompetenteTransitoriaDT2 (autoridadesNuevasPosesionadas : Bool) : AutoridadTransitoriaTiwintza :=
  if autoridadesNuevasPosesionadas then .autoridadesTiwintzaPosesionadas
  else .autoridadesSantiagoDeMendez

def continuidadGestionYRecursosValidaDT2 (gestionSuspendida recursosReducidos : Bool) : Bool :=
  !gestionSuspendida && !recursosReducidos

-- Disposición Final Única: vigencia desde publicación en R.O. (2002-10-23)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨2002, 10, 23⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del cantón Tiwintza en la provincia de Morona Santiago con cabecera cantonal en la ciudad de Santiago."
    , funcionesAsociadas := ["esCabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa integrada por las parroquias Santiago, San José de Morona y las que se crearen."
    , funcionesAsociadas := ["integraJurisdiccionTiwintzaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales del cantón Tiwintza al Norte (incluyendo tramo de 3.6 km por el río Chapis/Chapiza y lindero con Sevilla Don Bosco), Este, Sur y Oeste."
    , funcionesAsociadas := ["distanciaTramoChapizaMetrosArt3", "descripcionLinderoArt3", "tramoChapizaSuficienteMetrosArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Derecho del nuevo cantón a percibir las asignaciones legales generales para cantones y las especiales que le correspondan."
    , funcionesAsociadas := ["percibeAsignacionesCantonArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la vigencia para que el TSE convoque a elecciones de Alcalde y concejales."
    , funcionesAsociadas := ["plazoConvocatoriaEleccionesDiasDT1", "convocatoriaEleccionesEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad administrativa, fiscal y municipal sin suspensión ni reducción de recursos, a cargo de Santiago de Méndez hasta la posesión de nuevas autoridades."
    , funcionesAsociadas := ["autoridadCompetenteTransitoriaDT2", "continuidadGestionYRecursosValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (23 de octubre de 2002)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_parroquias_originarias_siempre_jurisdiccion_art2 :
    ∀ (b : Bool),
      integraJurisdiccionTiwintzaArt2 .santiago b = true ∧
      integraJurisdiccionTiwintzaArt2 .sanJoseDeMorona b = true := by
  intro b
  exact ⟨rfl, rfl⟩

theorem thm_convocatoria_fuera_de_90_dias_invalida_dt1 :
    ∀ (d : Dias) (cargo : Bool),
      d.valor > 90 →
      convocatoriaEleccionesEnPlazoDT1 d cargo = false := by
  intro d cargo hd
  unfold convocatoriaEleccionesEnPlazoDT1 plazoConvocatoriaEleccionesDiasDT1
  cases cargo with
  | false => rfl
  | true => simp [Nat.not_le_of_gt hd]

theorem thm_reduccion_recursos_invalida_transicion_dt2 :
    ∀ (susp : Bool),
      continuidadGestionYRecursosValidaDT2 susp true = false := by
  intro susp
  cases susp <;> rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esCabeceraCantonalArt1 .santiago true = true ∧
    esCabeceraCantonalArt1 .sanJoseDeMorona true = false ∧
    integraJurisdiccionTiwintzaArt2 .parroquiaNuevaCreada false = false ∧
    integraJurisdiccionTiwintzaArt2 .parroquiaNuevaCreada true = true ∧
    (descripcionLinderoArt3 .sur).length > 0 ∧
    tramoChapizaSuficienteMetrosArt3 3599 = false ∧
    tramoChapizaSuficienteMetrosArt3 3600 = true ∧
    tramoChapizaSuficienteMetrosArt3 3601 = true ∧
    percibeAsignacionesCantonArt4 true false = true ∧
    percibeAsignacionesCantonArt4 false false = false ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨89⟩ true = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨90⟩ true = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨91⟩ true = false ∧
    autoridadCompetenteTransitoriaDT2 false = .autoridadesSantiagoDeMendez ∧
    autoridadCompetenteTransitoriaDT2 true = .autoridadesTiwintzaPosesionadas ∧
    continuidadGestionYRecursosValidaDT2 false false = true ∧
    leyVigenteEnFechaDFU ⟨2002, 10, 22⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2002, 10, 23⟩ = true ∧
    leyVigenteEnFechaDFU ⟨2002, 10, 24⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonTiwintza
