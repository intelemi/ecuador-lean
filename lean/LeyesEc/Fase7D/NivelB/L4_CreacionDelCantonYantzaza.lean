import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonYantzaza

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Creación del Cantón Yantzaza**
(R.O. 388, 26 de febrero de 1981; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonYantzaza

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "creacion-del-canton-yantzaza"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19810226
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

inductive ParroquiaYantzaza where
  | yantzazaCabecera
  | losEncuentros
  | elPangui
  | chicana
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

-- Art. 1: Creación del Cantón Yantzaza en Zamora Chinchipe, cabecera Yantzaza y parroquias rurales
def integraCantonYantzazaArt1 (p : ParroquiaYantzaza) : Bool :=
  match p with
  | .yantzazaCabecera => true
  | .losEncuentros => true
  | .elPangui => true
  | .chicana => true
  | .otraParroquia => false

def esCabeceraCantonalArt1 (p : ParroquiaYantzaza) : Bool :=
  match p with
  | .yantzazaCabecera => true
  | _ => false

-- Art. 2: Límites territoriales cardinales
def descripcionLinderoArt2 : RumboCardinal → String
  | .norte => "Cordillera de Campana Urcu, paralelo nacientes río Pachicutza, río Chuchumbleza, río Zamora hasta límites internacionales"
  | .este => "Límites internacionales"
  | .sur => "Paralelo hacia Oeste hasta quebrada Piedra Liza en río Zamora y cerro Pan de Azúcar"
  | .oeste => "Cerro Pan de Azúcar y línea de cumbre de Cordillera de Campana Urcu hacia el Norte"

-- Art. 3: Asignación Decreto 1979 + aporte anual de 10'000.000 sucres del Fondo Nacional de Participaciones
def aporteAnualSucresArt3 : Nat := 10000000

def aporteAnualSuficienteSucresArt3 (montoSucres : Nat) (conCargoFNP : Bool) : Bool :=
  conCargoFNP && decide (montoSucres ≥ aporteAnualSucresArt3)

-- Art. 4: Derogatoria de disposiciones opuestas y vigencia desde publicación en R.O. (1981-02-26)
def fechaVigenciaLeyArt4 : FechaCalendario := ⟨1981, 2, 26⟩

def normaOpuestaDerogadaArt4 (seOponeALey : Bool) : Bool :=
  seOponeALey

def leyVigenteEnFechaArt4 (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyArt4 fechaConsulta

-- Disposición Transitoria Primera: CELIR determina límites de parroquias en los 30 días subsiguientes
def plazoLimitesParroquialesDiasDT1 : Dias := ⟨30⟩

def determinacionLimitesEnPlazoDT1 (diasDesdeVigencia : Dias) (emitidaPorCELIR : Bool) : Bool :=
  emitidaPorCELIR && decide (diasDesdeVigencia.valor ≤ plazoLimitesParroquialesDiasDT1.valor)

-- Disposición Transitoria Segunda: TSE aplica Art. 149 de la Ley de Elecciones
def eleccionConcejalesConformeArt149DT2 (aplicaArt149LeyElecciones : Bool) : Bool :=
  aplicaArt149LeyElecciones

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Yantzaza en Zamora Chinchipe con cabecera en Yantzaza y parroquias rurales Los Encuentros, El Pangui y Chicaña."
    , funcionesAsociadas := ["integraCantonYantzazaArt1", "esCabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales del Cantón Yantzaza al Norte, Este, Sur y Oeste."
    , funcionesAsociadas := ["descripcionLinderoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Aporte anual de diez millones de sucres con aplicación al Fondo Nacional de Participaciones adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualSucresArt3", "aporteAnualSuficienteSucresArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de disposiciones opuestas y entrada en vigencia desde su publicación en el Registro Oficial (26 de febrero de 1981)."
    , funcionesAsociadas := ["fechaVigenciaLeyArt4", "normaOpuestaDerogadaArt4", "leyVigenteEnFechaArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días subsiguientes a la vigencia para que la CELIR determine los límites de las parroquias del cantón."
    , funcionesAsociadas := ["plazoLimitesParroquialesDiasDT1", "determinacionLimitesEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Aplicación por el Tribunal Supremo Electoral del Art. 149 de la Ley de Elecciones para integrar el Concejo Cantonal."
    , funcionesAsociadas := ["eleccionConcejalesConformeArt149DT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cabecera_integra_canton_art1 :
    ∀ (p : ParroquiaYantzaza),
      esCabeceraCantonalArt1 p = true → integraCantonYantzazaArt1 p = true := by
  intro p h
  cases p <;> simp_all [esCabeceraCantonalArt1, integraCantonYantzazaArt1]

theorem thm_celir_fuera_de_30_dias_fuera_plazo_dt1 :
    ∀ (d : Dias) (celir : Bool),
      d.valor > 30 →
      determinacionLimitesEnPlazoDT1 d celir = false := by
  intro d celir hd
  unfold determinacionLimitesEnPlazoDT1 plazoLimitesParroquialesDiasDT1
  cases celir with
  | false => rfl
  | true => simp [Nat.not_le_of_gt hd]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    integraCantonYantzazaArt1 .losEncuentros = true ∧
    integraCantonYantzazaArt1 .otraParroquia = false ∧
    esCabeceraCantonalArt1 .yantzazaCabecera = true ∧
    (descripcionLinderoArt2 .norte).length > 0 ∧
    -- Art. 3 (9999999 / 10000000 / 10000001)
    aporteAnualSuficienteSucresArt3 9999999 true = false ∧
    aporteAnualSuficienteSucresArt3 10000000 true = true ∧
    aporteAnualSuficienteSucresArt3 10000001 true = true ∧
    normaOpuestaDerogadaArt4 true = true ∧
    leyVigenteEnFechaArt4 ⟨1981, 2, 25⟩ = false ∧
    leyVigenteEnFechaArt4 ⟨1981, 2, 26⟩ = true ∧
    leyVigenteEnFechaArt4 ⟨1981, 2, 27⟩ = true ∧
    -- DT1 (29/30/31 días)
    determinacionLimitesEnPlazoDT1 ⟨29⟩ true = true ∧
    determinacionLimitesEnPlazoDT1 ⟨30⟩ true = true ∧
    determinacionLimitesEnPlazoDT1 ⟨31⟩ true = false ∧
    eleccionConcejalesConformeArt149DT2 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonYantzaza
