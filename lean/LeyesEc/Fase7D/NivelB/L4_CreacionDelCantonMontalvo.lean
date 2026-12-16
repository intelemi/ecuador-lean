import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonMontalvo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Creación del Cantón Montalvo**
(R.O. 731, 25 de abril de 1984; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonMontalvo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "creacion-del-canton-montalvo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19840425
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

inductive ParroquiaMontalvo where
  | montalvo
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive RumboCardinal where
  | norte
  | este
  | surYOeste
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del Cantón Montalvo en Los Ríos, cabecera Parroquia Montalvo
def esCabeceraCantonalLosRiosArt1 (p : ParroquiaMontalvo) (enLosRios : Bool) : Bool :=
  match p with
  | .montalvo => enLosRios
  | .otraParroquia => false

-- Art. 2: Jurisdicción comprende la Parroquia Montalvo
def integraJurisdiccionMontalvoArt2 (p : ParroquiaMontalvo) : Bool :=
  match p with
  | .montalvo => true
  | .otraParroquia => false

-- Art. 3: Límites Norte, Este, Sur y Oeste
def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Desembocadura río La Mona en río San Pablo, ríos La Mona, Santa Rosa, Potosí y Telimbela hasta vía Montalvo-San Antonio"
  | .este => "Límite entre Los Ríos y Bolívar (parroquia Montalvo con San Antonio, Telimbela, Balzapamba, Bilován y San José del Tambo)"
  | .surYOeste => "Cruce vía San José del Tambo-Montalvo con río Changuil, río Las Juntas y río San Pablo hasta desembocadura de La Mona"

-- Art. 4: Asignación Decreto 1979 + aporte anual de 10'000.000 sucres del Fondo Nacional de Participaciones
def aporteAnualSucresArt4 : Nat := 10000000

def aporteAnualSuficienteSucresArt4 (montoSucres : Nat) (conCargoFNP : Bool) : Bool :=
  conCargoFNP && decide (montoSucres ≥ aporteAnualSucresArt4)

-- Disposición Transitoria Única: TSE aplica Art. 149 de la Ley de Elecciones
def eleccionConcejalesConformeArt149DTU (aplicaArt149LeyElecciones : Bool) : Bool :=
  aplicaArt149LeyElecciones

-- Disposición Final Única: vigencia desde su promulgación (R.O. 1984-04-25)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨1984, 4, 25⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Montalvo en la provincia de Los Ríos con cabecera cantonal en la parroquia Montalvo."
    , funcionesAsociadas := ["esCabeceraCantonalLosRiosArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprendida por la parroquia Montalvo."
    , funcionesAsociadas := ["integraJurisdiccionMontalvoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales del Cantón Montalvo al Norte, Este, Sur y Oeste."
    , funcionesAsociadas := ["descripcionLinderoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aporte anual de diez millones de sucres con aplicación al Fondo Nacional de Participaciones adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualSucresArt4", "aporteAnualSuficienteSucresArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Aplicación por el Tribunal Supremo Electoral del Art. 149 de la Ley de Elecciones para elegir concejales de Montalvo."
    , funcionesAsociadas := ["eleccionConcejalesConformeArt149DTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su promulgación (R.O. 25 de abril de 1984)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cabecera_integra_jurisdiccion_art2 :
    ∀ (p : ParroquiaMontalvo) (b : Bool),
      esCabeceraCantonalLosRiosArt1 p b = true → integraJurisdiccionMontalvoArt2 p = true := by
  intro p b h
  cases p <;> simp_all [esCabeceraCantonalLosRiosArt1, integraJurisdiccionMontalvoArt2]

theorem thm_aporte_sin_fnp_invalido_art4 :
    ∀ (m : Nat),
      aporteAnualSuficienteSucresArt4 m false = false := by
  intro m
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esCabeceraCantonalLosRiosArt1 .montalvo true = true ∧
    integraJurisdiccionMontalvoArt2 .montalvo = true ∧
    integraJurisdiccionMontalvoArt2 .otraParroquia = false ∧
    (descripcionLinderoArt3 .norte).length > 0 ∧
    aporteAnualSuficienteSucresArt4 9999999 true = false ∧
    aporteAnualSuficienteSucresArt4 10000000 true = true ∧
    aporteAnualSuficienteSucresArt4 10000001 true = true ∧
    eleccionConcejalesConformeArt149DTU true = true ∧
    leyVigenteEnFechaDFU ⟨1984, 4, 24⟩ = false ∧
    leyVigenteEnFechaDFU ⟨1984, 4, 25⟩ = true ∧
    leyVigenteEnFechaDFU ⟨1984, 4, 26⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonMontalvo
