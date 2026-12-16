import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonChaguarpamba

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Chaguarpamba**
(R.O. 343, 27 de diciembre de 1985; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonChaguarpamba

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-chaguarpamba"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19851227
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

inductive ParroquiaChaguarpamba where
  | chaguarpamba
  | buenaVista
  | santaRufina
  | elRosario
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

-- Art. 1: Creación en Provincia de Loja, cabecera Parroquia Chaguarpamba
def esCabeceraCantonalLojaArt1 (p : ParroquiaChaguarpamba) (enLoja : Bool) : Bool :=
  match p with
  | .chaguarpamba => enLoja
  | _ => false

-- Art. 2: Jurisdicción comprende Chaguarpamba, Buena Vista, Santa Rufina y El Rosario
def integraJurisdiccionChaguarpambaArt2 (p : ParroquiaChaguarpamba) : Bool :=
  match p with
  | .chaguarpamba => true
  | .buenaVista => true
  | .santaRufina => true
  | .elRosario => true
  | .otraParroquia => false

-- Art. 3: Límites cardinales
def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Quebrada Las Juntas en río Puyango, río Pindo y río Ambocas hasta quebrada Naranjo"
  | .este => "Quebrada Naranjo, quebrada Cumbayo, río Yaguachi y quebrada Chiguango hasta quebrada No. 1"
  | .sur => "Filo Arabiscos, vértice Guamata, quebrada La Zarza/Olmedo, Chinchacruz, Agua Fría, Yule-Yule y quebrada La Bendita"
  | .oeste => "Quebrada La Bendita/Saraguayas/El Guineo hasta quebrada Las Juntas en río Puyango"

-- Art. 4: Asignación Decreto 1979 + aporte anual de 30'000.000 sucres del Fondo Nacional de Participaciones
def aporteAnualSucresArt4 : Nat := 30000000

def aporteAnualSuficienteSucresArt4 (montoSucres : Nat) (conCargoFNP : Bool) : Bool :=
  conCargoFNP && decide (montoSucres ≥ aporteAnualSucresArt4)

-- Disposición Transitoria Única: TSE aplica Art. 149 de la Ley de Elecciones
def eleccionConcejalesConformeArt149DTU (aplicaArt149LeyElecciones : Bool) : Bool :=
  aplicaArt149LeyElecciones

-- Disposición Final Única: vigencia desde publicación en R.O. (1985-12-27)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨1985, 12, 27⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Chaguarpamba en la provincia de Loja con cabecera cantonal en la parroquia Chaguarpamba."
    , funcionesAsociadas := ["esCabeceraCantonalLojaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa integrada por las parroquias Chaguarpamba, Buena Vista, Santa Rufina y El Rosario."
    , funcionesAsociadas := ["integraJurisdiccionChaguarpambaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales del Cantón Chaguarpamba al Norte, Este, Sur y Oeste."
    , funcionesAsociadas := ["descripcionLinderoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aporte anual de treinta millones de sucres con aplicación al Fondo Nacional de Participaciones adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualSucresArt4", "aporteAnualSuficienteSucresArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Aplicación por el Tribunal Supremo Electoral del Art. 149 de la Ley de Elecciones para elegir concejales de Chaguarpamba."
    , funcionesAsociadas := ["eleccionConcejalesConformeArt149DTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (27 de diciembre de 1985)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cabecera_integra_jurisdiccion_art2 :
    ∀ (p : ParroquiaChaguarpamba) (b : Bool),
      esCabeceraCantonalLojaArt1 p b = true → integraJurisdiccionChaguarpambaArt2 p = true := by
  intro p b h
  cases p <;> simp_all [esCabeceraCantonalLojaArt1, integraJurisdiccionChaguarpambaArt2]

theorem thm_aporte_inferior_30M_insuficiente_art4 :
    ∀ (m : Nat) (fnp : Bool),
      m < 30000000 →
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
    esCabeceraCantonalLojaArt1 .chaguarpamba true = true ∧
    integraJurisdiccionChaguarpambaArt2 .buenaVista = true ∧
    integraJurisdiccionChaguarpambaArt2 .elRosario = true ∧
    integraJurisdiccionChaguarpambaArt2 .otraParroquia = false ∧
    (descripcionLinderoArt3 .norte).length > 0 ∧
    aporteAnualSuficienteSucresArt4 29999999 true = false ∧
    aporteAnualSuficienteSucresArt4 30000000 true = true ∧
    aporteAnualSuficienteSucresArt4 30000001 true = true ∧
    eleccionConcejalesConformeArt149DTU true = true ∧
    leyVigenteEnFechaDFU ⟨1985, 12, 26⟩ = false ∧
    leyVigenteEnFechaDFU ⟨1985, 12, 27⟩ = true ∧
    leyVigenteEnFechaDFU ⟨1985, 12, 28⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonChaguarpamba
