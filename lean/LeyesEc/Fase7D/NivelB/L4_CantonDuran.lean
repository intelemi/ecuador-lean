import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonDuran

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Durán**
(R.O. 352, 10 de enero de 1986; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonDuran

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-duran"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19860110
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

inductive SectorDuran where
  | eloyAlfaroDuran
  | islaSantay
  | islaDelFaro
  | otroSectorAjeno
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

-- Art. 1: Creación del cantón Durán en Guayas, cabecera Eloy Alfaro (Durán)
def esCabeceraCantonalGuayasArt1 (s : SectorDuran) (enGuayas : Bool) : Bool :=
  match s with
  | .eloyAlfaroDuran => enGuayas
  | _ => false

-- Art. 2: Jurisdicción comprende parroquia Eloy Alfaro e Isla Santay (Art. 3 excluye explícitamente Isla del Faro)
def integraJurisdiccionDuranArt2 (s : SectorDuran) : Bool :=
  match s with
  | .eloyAlfaroDuran => true
  | .islaSantay => true
  | .islaDelFaro => false
  | .otroSectorAjeno => false

-- Art. 3: Límites cardinales (Norte, Este, Sur, Oeste con exclusión de Isla del Faro)
def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Estero Los Ángeles en río Babahoyo, estero Las Alforjas, vía Durán-Yaguachi Nuevo hasta recinto Nuevo Rancho"
  | .este => "Hacienda Las Mercedes, hacienda María Auxiliadora, vía Durán-Tambo, hacienda Boliche hasta río Boliche"
  | .sur => "Río Boliche / Taura, estero La Encenada, canal Hacienda Sitio Nuevo y estero La Zanja hasta río Guayas"
  | .oeste => "Río Guayas aguas arriba por el canal occidental de Isla Santay excluyendo la Isla del Faro hasta confluencia Babahoyo-Daule"

-- Art. 4: Asignación Decreto 1979 + aporte anual de S/. 50'000.000,00 (Fondo Nacional de Participaciones)
def aporteAnualSucresArt4 : Nat := 50000000

def aporteAnualSuficienteSucresArt4 (montoSucres : Nat) (conCuentaEspecialFNP : Bool) : Bool :=
  conCuentaEspecialFNP && decide (montoSucres ≥ aporteAnualSucresArt4)

-- Disposición Transitoria Única: TSE aplica Art. 149 de la Ley de Elecciones
def eleccionConcejalesConformeArt149DTU (aplicaArt149LeyElecciones : Bool) : Bool :=
  aplicaArt149LeyElecciones

-- Disposición Final Única: vigencia desde publicación en R.O. (1986-01-10)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨1986, 1, 10⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del cantón Durán en la provincia del Guayas con cabecera en la parroquia Eloy Alfaro (Durán)."
    , funcionesAsociadas := ["esCabeceraCantonalGuayasArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa integrada por la parroquia Eloy Alfaro e Isla Santay."
    , funcionesAsociadas := ["integraJurisdiccionDuranArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales del cantón Durán al Norte, Este, Sur y Oeste, excluyendo explícitamente la Isla del Faro."
    , funcionesAsociadas := ["descripcionLinderoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aporte anual de cincuenta millones de sucres con aplicación a la Cuenta Especial del Fondo Nacional de Participaciones adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualSucresArt4", "aporteAnualSuficienteSucresArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Aplicación por el Tribunal Supremo Electoral del Art. 149 de la Ley de Elecciones para elegir Presidente y Concejales de Durán."
    , funcionesAsociadas := ["eleccionConcejalesConformeArt149DTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (10 de enero de 1986)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_isla_del_faro_excluida_art2_y_art3 :
    integraJurisdiccionDuranArt2 .islaSantay = true ∧
    integraJurisdiccionDuranArt2 .islaDelFaro = false := by
  exact ⟨rfl, rfl⟩

theorem thm_aporte_inferior_50M_insuficiente_art4 :
    ∀ (m : Nat) (fnp : Bool),
      m < 50000000 →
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
    esCabeceraCantonalGuayasArt1 .eloyAlfaroDuran true = true ∧
    integraJurisdiccionDuranArt2 .islaSantay = true ∧
    integraJurisdiccionDuranArt2 .islaDelFaro = false ∧
    (descripcionLinderoArt3 .oeste).length > 0 ∧
    aporteAnualSuficienteSucresArt4 49999999 true = false ∧
    aporteAnualSuficienteSucresArt4 50000000 true = true ∧
    aporteAnualSuficienteSucresArt4 50000001 true = true ∧
    eleccionConcejalesConformeArt149DTU true = true ∧
    leyVigenteEnFechaDFU ⟨1986, 1, 9⟩ = false ∧
    leyVigenteEnFechaDFU ⟨1986, 1, 10⟩ = true ∧
    leyVigenteEnFechaDFU ⟨1986, 1, 11⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonDuran
