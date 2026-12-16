import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonAlfredoBaquerizoMoreno

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Alfredo Baquerizo Moreno**
(R.O. 438, 19 de mayo de 1986; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonAlfredoBaquerizoMoreno

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-alfredo-baquerizo-moreno"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19860519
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

inductive ParroquiaJujan where
  | alfredoBaquerizoMorenoJujan
  | parroquiaNuevaCreada
  deriving DecidableEq, Repr, BEq

inductive RumboCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive AutoridadTransitoriaJujan where
  | autoridadesJujanPosesionadas
  | autoridadesProvinciaGuayas
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación en Provincia del Guayas, cabecera Alfredo Baquerizo Moreno (Juján)
def esCabeceraCantonalGuayasArt1 (p : ParroquiaJujan) (enGuayas : Bool) : Bool :=
  match p with
  | .alfredoBaquerizoMorenoJujan => enGuayas
  | .parroquiaNuevaCreada => false

-- Art. 2: Jurisdicción comprende la parroquia del mismo nombre y las demás que se crearen
def integraJurisdiccionJujanArt2 (p : ParroquiaJujan) (creadaLegalmente : Bool) : Bool :=
  match p with
  | .alfredoBaquerizoMorenoJujan => true
  | .parroquiaNuevaCreada => creadaLegalmente

-- Art. 3: Límites cardinales
def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Esteros Angelina y Chijos, río Juján, estero Acequia, confluencia ríos Amarillo y Chilintomo hasta hacienda Chilintomo"
  | .este => "Río Chilintomo hasta Rancho Cintia, estero Semífobe, hacienda Candelaria, río Amarillo y estero Nauza"
  | .sur => "Estero Nauza, hacienda Beldaca, Tres Esquinas, Tres Postes de Juján y bifurcación Villa Mercedes-San Jacinto"
  | .oeste => "Vía a hacienda San Jacinto, curso del estero Chijo hasta su confluencia con estero Angelina"

-- Art. 4: Asignación Decreto 1979 + asignación por esta vez de 30'000.000 sucres del Fondo Nacional de Participaciones
def asignacionUnicaSucresArt4 : Nat := 30000000

def asignacionUnicaSuficienteSucresArt4 (montoSucres : Nat) (conCargoFNP : Bool) : Bool :=
  conCargoFNP && decide (montoSucres ≥ asignacionUnicaSucresArt4)

-- Disposición Transitoria Primera: TSE convoca elecciones de Concejales en plazo de 90 días
def plazoConvocatoriaEleccionesDiasDT1 : Dias := ⟨90⟩

def convocatoriaEleccionesEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaEleccionesDiasDT1.valor)

-- Disposición Transitoria Segunda: continuidad administrativa, fiscal y municipal por Provincia del Guayas
def autoridadCompetenteTransitoriaDT2 (posesionadas : Bool) : AutoridadTransitoriaJujan :=
  if posesionadas then .autoridadesJujanPosesionadas
  else .autoridadesProvinciaGuayas

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Alfredo Baquerizo Moreno (Juján) en la provincia del Guayas con cabecera homónima."
    , funcionesAsociadas := ["esCabeceraCantonalGuayasArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprendida por la parroquia Alfredo Baquerizo Moreno (Juján) y las demás que se crearen."
    , funcionesAsociadas := ["integraJurisdiccionJujanArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fijación de límites territoriales del cantón al Norte, Este, Sur y Oeste."
    , funcionesAsociadas := ["descripcionLinderoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asignación de treinta millones de sucres por esta vez con aplicación al Fondo Nacional de Participaciones adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["asignacionUnicaSucresArt4", "asignacionUnicaSuficienteSucresArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la vigencia para que el Tribunal Supremo Electoral convoque a elecciones de Concejales."
    , funcionesAsociadas := ["plazoConvocatoriaEleccionesDiasDT1", "convocatoriaEleccionesEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad de gestiones administrativas, fiscales y municipales atendidas por autoridades de la Provincia del Guayas hasta posesión."
    , funcionesAsociadas := ["autoridadCompetenteTransitoriaDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_parroquia_originaria_siempre_en_jurisdiccion_art2 :
    ∀ (b : Bool),
      integraJurisdiccionJujanArt2 .alfredoBaquerizoMorenoJujan b = true := by
  intro b
  rfl

theorem thm_convocatoria_fuera_de_90_dias_invalida_dt1 :
    ∀ (d : Dias),
      d.valor > 90 →
      convocatoriaEleccionesEnPlazoDT1 d = false := by
  intro d hd
  unfold convocatoriaEleccionesEnPlazoDT1 plazoConvocatoriaEleccionesDiasDT1
  simp [Nat.not_le_of_gt hd]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esCabeceraCantonalGuayasArt1 .alfredoBaquerizoMorenoJujan true = true ∧
    integraJurisdiccionJujanArt2 .parroquiaNuevaCreada false = false ∧
    integraJurisdiccionJujanArt2 .parroquiaNuevaCreada true = true ∧
    (descripcionLinderoArt3 .sur).length > 0 ∧
    -- Art. 4 (29999999 / 30000000 / 30000001)
    asignacionUnicaSuficienteSucresArt4 29999999 true = false ∧
    asignacionUnicaSuficienteSucresArt4 30000000 true = true ∧
    asignacionUnicaSuficienteSucresArt4 30000001 true = true ∧
    -- DT1 (89 / 90 / 91 días)
    convocatoriaEleccionesEnPlazoDT1 ⟨89⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨90⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨91⟩ = false ∧
    autoridadCompetenteTransitoriaDT2 false = .autoridadesProvinciaGuayas ∧
    autoridadCompetenteTransitoriaDT2 true = .autoridadesJujanPosesionadas := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonAlfredoBaquerizoMoreno
