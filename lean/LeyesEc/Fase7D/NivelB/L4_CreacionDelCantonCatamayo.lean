import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonCatamayo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Creación del Cantón Catamayo**
(R.O. 445, 22 de mayo de 1981; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonCatamayo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "creacion-del-canton-catamayo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19810522
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ParroquiaCatamayo where
  | catamayo
  | sanPedroDeLaBendita
  | guayquichuma
  | elTambo
  | otraParroquiaAjena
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

-- Art. 1: Creación del Cantón Catamayo en la provincia de Loja, parroquias y cabecera cantonal
def integraCantonCatamayoArt1 (p : ParroquiaCatamayo) : Bool :=
  match p with
  | .catamayo => true
  | .sanPedroDeLaBendita => true
  | .guayquichuma => true
  | .elTambo => true
  | .otraParroquiaAjena => false

def esCabeceraCantonalArt1 (p : ParroquiaCatamayo) : Bool :=
  match p with
  | .catamayo => true
  | _ => false

-- Art. 2: Límites territoriales cardinales
def descripcionLinderoArt2 : RumboCardinal → String
  | .norte => "Río Ambocas, río Rumi, quebrada Sharbe, cerro Achupallas, río Gualel, quebrada Uritohuaser, cerro Chucadel, vía Catamayo-Chuquiribamba hasta quebrada Chantaco"
  | .este => "Quebrada Chantaco, río Limón, quebrada Ucaranga, quebrada Duraznillo, cerro Villonaco, divisor Catamayo-Malacatos y quebrada Naranjo Dulce/Santo Domingo"
  | .sur => "Río Chinguillamaca / río Catamayo aguas abajo hasta quebrada No. 1"
  | .oeste => "Quebrada No. 1, vértice Aguacillas, quebrada Tambaza/Pilares, quebrada Chiguango/Jorupe, vía hacia Loma Cochapamba y quebrada Naranjo hasta río Ambocas"

-- Art. 3: Asignación Decreto 1979 + aporte anual de 10'000.000 sucres del Fondo Nacional de Participaciones
def aporteAnualSucresArt3 : Nat := 10000000

def aporteAnualSuficienteSucresArt3 (montoSucres : Nat) (conCargoFNP : Bool) : Bool :=
  conCargoFNP && decide (montoSucres ≥ aporteAnualSucresArt3)

-- Disposición Transitoria Primera: TSE aplica Art. 149 de la Ley de Elecciones
def eleccionConcejalesConformeArt149DT1 (aplicaArt149LeyElecciones : Bool) : Bool :=
  aplicaArt149LeyElecciones

-- Disposición Transitoria Segunda: asignaciones, acciones en EERSSA y subrogación de convenios del Municipio de Loja
def subrogacionMunicipalCatamayoDT2
    (municipioConstituido asumeAsignacionesYAccionesEERSSA subrogaConveniosLoja : Bool) : Bool :=
  municipioConstituido && asumeAsignacionesYAccionesEERSSA && subrogaConveniosLoja

-- Disposición Final Única: derogatoria de disposiciones opuestas y vigencia desde publicación en R.O. (1981-05-22)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨1981, 5, 22⟩

def normaOpuestaDerogadaDFU (seOponeALey : Bool) : Bool :=
  seOponeALey

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Catamayo en la provincia de Loja con cabecera en Catamayo y parroquias Catamayo, San Pedro de la Bendita, Guayquichuma y El Tambo."
    , funcionesAsociadas := ["integraCantonCatamayoArt1", "esCabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Fijación de límites geográficos del Cantón Catamayo al Norte, Este, Sur y Oeste."
    , funcionesAsociadas := ["descripcionLinderoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Asignación de aporte anual de diez millones de sucres con aplicación al Fondo Nacional de Participaciones, adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualSucresArt3", "aporteAnualSuficienteSucresArt3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Facultad del Tribunal Supremo Electoral conforme al Art. 149 de la Ley de Elecciones para elegir concejales del Municipio de Catamayo."
    , funcionesAsociadas := ["eleccionConcejalesConformeArt149DT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Transferencia de asignaciones y acciones en la Empresa Eléctrica Regional del Sur S.A., y subrogación de convenios del Municipio de Loja."
    , funcionesAsociadas := ["subrogacionMunicipalCatamayoDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de disposiciones opuestas y entrada en vigencia desde su publicación en el Registro Oficial (22 de mayo de 1981)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "normaOpuestaDerogadaDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cabecera_integra_canton_art1 :
    ∀ (p : ParroquiaCatamayo),
      esCabeceraCantonalArt1 p = true → integraCantonCatamayoArt1 p = true := by
  intro p h
  cases p <;> simp_all [esCabeceraCantonalArt1, integraCantonCatamayoArt1]

theorem thm_aporte_inferior_10M_insuficiente_art3 :
    ∀ (m : Nat) (fnp : Bool),
      m < 10000000 →
      aporteAnualSuficienteSucresArt3 m fnp = false := by
  intro m fnp hm
  unfold aporteAnualSuficienteSucresArt3 aporteAnualSucresArt3
  cases fnp with
  | false => rfl
  | true => simp [Nat.not_le_of_gt hm]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    integraCantonCatamayoArt1 .catamayo = true ∧
    integraCantonCatamayoArt1 .elTambo = true ∧
    integraCantonCatamayoArt1 .otraParroquiaAjena = false ∧
    esCabeceraCantonalArt1 .catamayo = true ∧
    (descripcionLinderoArt2 .norte).length > 0 ∧
    -- Art. 3 frontera 9999999 / 10000000 / 10000001 sucres
    aporteAnualSuficienteSucresArt3 9999999 true = false ∧
    aporteAnualSuficienteSucresArt3 10000000 true = true ∧
    aporteAnualSuficienteSucresArt3 10000001 true = true ∧
    eleccionConcejalesConformeArt149DT1 true = true ∧
    subrogacionMunicipalCatamayoDT2 true true true = true ∧
    normaOpuestaDerogadaDFU true = true ∧
    leyVigenteEnFechaDFU ⟨1981, 5, 21⟩ = false ∧
    leyVigenteEnFechaDFU ⟨1981, 5, 22⟩ = true ∧
    leyVigenteEnFechaDFU ⟨1981, 5, 23⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonCatamayo
