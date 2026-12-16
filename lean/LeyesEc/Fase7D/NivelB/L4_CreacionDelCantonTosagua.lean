import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonTosagua

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Creación del Cantón Tosagua**
(R.O. 669, 25 de enero de 1984; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonTosagua

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "creacion-del-canton-tosagua"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19840125
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ParroquiaTosagua where
  | tosagua
  | bachillero
  | laEstancilla
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive RumboCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del Cantón Tosagua en Manabí, cabecera Parroquia Tosagua
def esCabeceraCantonalManabiArt1 (p : ParroquiaTosagua) (enManabi : Bool) : Bool :=
  match p with
  | .tosagua => enManabi
  | _ => false

-- Art. 2: Jurisdicción comprende Tosagua, Bachillero y La Estancilla
def integraJurisdiccionTosaguaArt2 (p : ParroquiaTosagua) : Bool :=
  match p with
  | .tosagua => true
  | .bachillero => true
  | .laEstancilla => true
  | .otraParroquia => false

-- Art. 3: Límites cardinales
def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Esteros Chávez y Charapotó en río Chone, río Carrizal/Tosagua, vía Bachillero-San Antonio hacia Ciénega Grande y vía Canuto"
  | .este => "Vía a Canuto, camino a Hacienda Laydes cruzando río Canuto, vía La Piñuela-Calceta hasta puente sobre río Carrizal"
  | .sur => "Río Carrizal aguas abajo, vía Calceta-El Morro-Los Naranjos, vía El Sauce-Montañita, estero Menéndez, estero del Muerto y vía Rocafuerte-Tosagua"
  | .oeste => "Camino El Cerro-El Motete, vía El Junco-La Laguna, naciente y curso del estero Chávez hasta río Chone"

-- Art. 4: Asignación Decreto 1979 + aporte anual de 10'000.000 sucres del Fondo Nacional de Participaciones
def aporteAnualSucresArt4 : Nat := 10000000

def aporteAnualSuficienteSucresArt4 (montoSucres : Nat) (conCargoFNP : Bool) : Bool :=
  conCargoFNP && decide (montoSucres ≥ aporteAnualSucresArt4)

-- Disposición Transitoria Única: TSE aplica Art. 149 de la Ley de Elecciones
def eleccionConcejalesConformeArt149DTU (aplicaArt149LeyElecciones : Bool) : Bool :=
  aplicaArt149LeyElecciones

-- Disposición Final Única: vigencia desde promulgación en R.O. (1984-01-25)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨1984, 1, 25⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Tosagua en la provincia de Manabí con cabecera cantonal en la parroquia Tosagua."
    , funcionesAsociadas := ["esCabeceraCantonalManabiArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprendida por las parroquias Tosagua, Bachillero y La Estancilla."
    , funcionesAsociadas := ["integraJurisdiccionTosaguaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fijación de límites territoriales del Cantón Tosagua al Norte, Este, Sur y Oeste."
    , funcionesAsociadas := ["descripcionLinderoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aporte anual de diez millones de sucres con aplicación al Fondo Nacional de Participaciones adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualSucresArt4", "aporteAnualSuficienteSucresArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Aplicación por el Tribunal Supremo Electoral del Art. 149 de la Ley de Elecciones para elegir concejales de Tosagua."
    , funcionesAsociadas := ["eleccionConcejalesConformeArt149DTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su promulgación en el Registro Oficial (25 de enero de 1984)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cabecera_integra_jurisdiccion_art2 :
    ∀ (p : ParroquiaTosagua) (b : Bool),
      esCabeceraCantonalManabiArt1 p b = true → integraJurisdiccionTosaguaArt2 p = true := by
  intro p b h
  cases p <;> simp_all [esCabeceraCantonalManabiArt1, integraJurisdiccionTosaguaArt2]

theorem thm_aporte_inferior_10M_insuficiente_art4 :
    ∀ (m : Nat) (fnp : Bool),
      m < 10000000 →
      aporteAnualSuficienteSucresArt4 m fnp = false := by
  intro m fnp hm
  unfold aporteAnualSuficienteSucresArt4 aporteAnualSucresArt4
  cases fnp with
  | false => rfl
  | true => simp [Nat.not_le_of_gt hm]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esCabeceraCantonalManabiArt1 .tosagua true = true ∧
    integraJurisdiccionTosaguaArt2 .bachillero = true ∧
    integraJurisdiccionTosaguaArt2 .laEstancilla = true ∧
    integraJurisdiccionTosaguaArt2 .otraParroquia = false ∧
    (descripcionLinderoArt3 .oeste).length > 0 ∧
    aporteAnualSuficienteSucresArt4 9999999 true = false ∧
    aporteAnualSuficienteSucresArt4 10000000 true = true ∧
    aporteAnualSuficienteSucresArt4 10000001 true = true ∧
    eleccionConcejalesConformeArt149DTU true = true ∧
    leyVigenteEnFechaDFU ⟨1984, 1, 24⟩ = false ∧
    leyVigenteEnFechaDFU ⟨1984, 1, 25⟩ = true ∧
    leyVigenteEnFechaDFU ⟨1984, 1, 26⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonTosagua
