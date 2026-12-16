import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonEcheandiaLccechandia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Creación del Cantón Echeandía**
(R.O. 669, 25 de enero de 1984; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonEcheandiaLccechandia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "creacion-del-canton-echeandia-lccechandia"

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

inductive ParroquiaEcheandia where
  | echeandia
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive RumboCardinal where
  | norte
  | sur
  | este
  | oeste
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación en la provincia de Bolívar, cabecera Parroquia Echeandía
def esCabeceraCantonalBolivarArt1 (p : ParroquiaEcheandia) (enBolivar : Bool) : Bool :=
  match p with
  | .echeandia => enBolivar
  | .otraParroquia => false

-- Art. 2: Jurisdicción comprende la Parroquia Echeandía
def integraJurisdiccionEcheandiaArt2 (p : ParroquiaEcheandia) : Bool :=
  match p with
  | .echeandia => true
  | .otraParroquia => false

-- Art. 3: Límites cardinales
def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Río Runayacu / Oncebí separando Las Naves desde quebrada Estero hasta propiedades Zapotal"
  | .sur => "Límite con parroquias San Antonio, Guanujo y Ricaurte del cantón Urdaneta (Los Ríos)"
  | .este => "Río Verde y El Limón (Guanujo) y quebradas El Corazón y Camarón (Salinas)"
  | .oeste => "Cantón Ventanas (Los Ríos) y parroquia Ricaurte de Urdaneta (Parpacocha y cerro San Antonio)"

-- Art. 4: Asignación Decreto 1979 + aporte anual de 10'000.000 sucres del Fondo Nacional de Participaciones
def aporteAnualSucresArt4 : Nat := 10000000

def aporteAnualSuficienteSucresArt4 (montoSucres : Nat) (conCargoFNP : Bool) : Bool :=
  conCargoFNP && decide (montoSucres ≥ aporteAnualSucresArt4)

-- Disposición Transitoria Única: TSE aplica Art. 149 de la Ley de Elecciones
def eleccionConcejalesConformeArt149DTU (aplicaArt149LeyElecciones : Bool) : Bool :=
  aplicaArt149LeyElecciones

-- Disposición Final Única: vigencia desde su promulgación (R.O. 1984-01-25)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨1984, 1, 25⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Echeandía en la provincia de Bolívar con cabecera cantonal en la parroquia Echeandía."
    , funcionesAsociadas := ["esCabeceraCantonalBolivarArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa integrada por la parroquia Echeandía."
    , funcionesAsociadas := ["integraJurisdiccionEcheandiaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales del Cantón Echeandía al Norte, Sur, Este y Oeste."
    , funcionesAsociadas := ["descripcionLinderoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aporte anual de diez millones de sucres con aplicación al Fondo Nacional de Participaciones adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualSucresArt4", "aporteAnualSuficienteSucresArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Aplicación por el Tribunal Supremo Electoral del Art. 149 de la Ley de Elecciones para elegir concejales de Echeandía."
    , funcionesAsociadas := ["eleccionConcejalesConformeArt149DTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su promulgación (R.O. 25 de enero de 1984)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cabecera_integra_jurisdiccion_art2 :
    ∀ (p : ParroquiaEcheandia) (b : Bool),
      esCabeceraCantonalBolivarArt1 p b = true → integraJurisdiccionEcheandiaArt2 p = true := by
  intro p b h
  cases p <;> simp_all [esCabeceraCantonalBolivarArt1, integraJurisdiccionEcheandiaArt2]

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
    esCabeceraCantonalBolivarArt1 .echeandia true = true ∧
    integraJurisdiccionEcheandiaArt2 .echeandia = true ∧
    integraJurisdiccionEcheandiaArt2 .otraParroquia = false ∧
    (descripcionLinderoArt3 .este).length > 0 ∧
    aporteAnualSuficienteSucresArt4 9999999 true = false ∧
    aporteAnualSuficienteSucresArt4 10000000 true = true ∧
    aporteAnualSuficienteSucresArt4 10000001 true = true ∧
    eleccionConcejalesConformeArt149DTU true = true ∧
    leyVigenteEnFechaDFU ⟨1984, 1, 24⟩ = false ∧
    leyVigenteEnFechaDFU ⟨1984, 1, 25⟩ = true ∧
    leyVigenteEnFechaDFU ⟨1984, 1, 26⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonEcheandiaLccechandia
