import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonShushufindiCentral

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Shushufindi Central**
(R.O. 802, 07-08-1984; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-4` y `disposicion-transitoria-unica`).
- Modela la creación del Cantón Shushufindi Central en la Provincia de Napo con cabecera en Shushufindi (Art. 1),
  su jurisdicción sobre cuatro parroquias (Shushufindi, Limoncocha, San Roque y Panacocha) (Art. 2),
  sus límites cardinales (Art. 3), el aporte anual de S/. 10'000.000,00 del Fondo Nacional de Participaciones (Art. 4)
  y la aplicación del Art. 149 de la Ley de Elecciones por el TSE (DT Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonShushufindiCentral

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-shushufindi-central"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19840807
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio territorial y electoral
-- ============================================================================

inductive ProvinciaShushufindi where
  | napo
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaShushufindi where
  | shushufindi
  | limoncocha
  | sanRoque
  | panacocha
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive LimiteShushufindi where
  | rioConamboEnoAndiayacuAguarico
  | estero2PacayacuNapoPayayacuTiputini
  | rioTiputiniHastaRioNo5
  | rioNo5AnanguCochaNapoJivinoConambo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del Cantón Shushufindi Central en Provincia de Napo; cabecera: Shushufindi
def perteneceAProvinciaNapoArt1 (prov : ProvinciaShushufindi) : Bool :=
  prov == .napo

def esCabeceraShushufindiArt1 (p : ParroquiaShushufindi) : Bool :=
  p == .shushufindi

-- Art. 2: Jurisdicción político-administrativa: Shushufindi, Limoncocha, San Roque y Panacocha
def integraJurisdiccionShushufindiArt2 (p : ParroquiaShushufindi) : Bool :=
  match p with
  | .shushufindi => true
  | .limoncocha => true
  | .sanRoque => true
  | .panacocha => true
  | .otraParroquia => false

-- Art. 3: Límites cardinales del Cantón Shushufindi Central
def limiteCardinalShushufindiArt3 (dir : PuntoCardinal) : LimiteShushufindi :=
  match dir with
  | .norte => .rioConamboEnoAndiayacuAguarico
  | .este => .estero2PacayacuNapoPayayacuTiputini
  | .sur => .rioTiputiniHastaRioNo5
  | .oeste => .rioNo5AnanguCochaNapoJivinoConambo

def verificaLimiteShushufindiArt3 (dir : PuntoCardinal) (lim : LimiteShushufindi) : Bool :=
  limiteCardinalShushufindiArt3 dir == lim

-- Art. 4: Aporte anual de S/. 10'000.000,00 del Fondo Nacional de Participaciones
def aporteAnualSucresShushufindiArt4 : Nat := 10000000

def asignacionTotalShushufindiArt4
    (esMunicipioShushufindi conCargoFondoParticipaciones : Bool)
    (asignacionDecreto1979Sucres : Nat) : Nat :=
  if esMunicipioShushufindi && conCargoFondoParticipaciones then
    asignacionDecreto1979Sucres + aporteAnualSucresShushufindiArt4
  else
    0

def cumpleAporteMinimoShushufindiArt4 (montoSucres : Nat) : Bool :=
  decide (aporteAnualSucresShushufindiArt4 ≤ montoSucres)

-- Disposición Transitoria Única: TSE aplica Art. 149 de la Ley de Elecciones para elección de concejales
def articuloLeyEleccionesShushufindiDTU : Nat := 149

def tseConvocaConcejalesShushufindiDTU (esTSE primeraEleccion : Bool) (art : Nat) : Bool :=
  esTSE && primeraEleccion && decide (art = articuloLeyEleccionesShushufindiDTU)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Shushufindi Central en la Provincia de Napo con cabecera en Shushufindi."
    , funcionesAsociadas := ["perteneceAProvinciaNapoArt1", "esCabeceraShushufindiArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre las parroquias Shushufindi, Limoncocha, San Roque y Panacocha."
    , funcionesAsociadas := ["integraJurisdiccionShushufindiArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Delimitación cardinal al Norte, Este, Sur y Oeste del Cantón Shushufindi Central."
    , funcionesAsociadas := ["limiteCardinalShushufindiArt3", "verificaLimiteShushufindiArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aporte anual de S/. 10'000.000,00 del Fondo Nacional de Participaciones, adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["aporteAnualSucresShushufindiArt4", "asignacionTotalShushufindiArt4", "cumpleAporteMinimoShushufindiArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Facultad del Tribunal Supremo Electoral bajo el Art. 149 de la Ley de Elecciones para concejales."
    , funcionesAsociadas := ["articuloLeyEleccionesShushufindiDTU", "tseConvocaConcejalesShushufindiDTU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cabecera_shushufindi_en_jurisdiccion :
    ∀ (p : ParroquiaShushufindi),
      esCabeceraShushufindiArt1 p = true →
      integraJurisdiccionShushufindiArt2 p = true := by
  intro p hp
  cases p <;> revert hp <;> decide

theorem thm_aporte_shushufindi_diez_millones :
    ∀ (base : Nat),
      asignacionTotalShushufindiArt4 true true base = base + 10000000 := by
  intro base
  rfl

theorem thm_eleccion_shushufindi_exige_art_149 :
    ∀ (esTSE prim : Bool) (art : Nat),
      tseConvocaConcejalesShushufindiDTU esTSE prim art = true →
      esTSE = true ∧ prim = true ∧ art = 149 := by
  intro esTSE prim art h
  unfold tseConvocaConcejalesShushufindiDTU articuloLeyEleccionesShushufindiDTU at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    perteneceAProvinciaNapoArt1 .napo = true ∧
    perteneceAProvinciaNapoArt1 .otraProvincia = false ∧
    esCabeceraShushufindiArt1 .shushufindi = true ∧
    integraJurisdiccionShushufindiArt2 .limoncocha = true ∧
    integraJurisdiccionShushufindiArt2 .sanRoque = true ∧
    integraJurisdiccionShushufindiArt2 .panacocha = true ∧
    integraJurisdiccionShushufindiArt2 .otraParroquia = false ∧
    verificaLimiteShushufindiArt3 .norte .rioConamboEnoAndiayacuAguarico = true ∧
    verificaLimiteShushufindiArt3 .sur .rioTiputiniHastaRioNo5 = true ∧
    verificaLimiteShushufindiArt3 .este .rioTiputiniHastaRioNo5 = false ∧
    asignacionTotalShushufindiArt4 true true 2000000 = 12000000 ∧
    cumpleAporteMinimoShushufindiArt4 9999999 = false ∧
    cumpleAporteMinimoShushufindiArt4 10000000 = true ∧
    cumpleAporteMinimoShushufindiArt4 10000001 = true ∧
    tseConvocaConcejalesShushufindiDTU true true 148 = false ∧
    tseConvocaConcejalesShushufindiDTU true true 149 = true ∧
    tseConvocaConcejalesShushufindiDTU true true 150 = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonShushufindiCentral
