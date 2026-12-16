import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonBalsas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Balsas**
(R.O. 631, 23-02-1987; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-4` y `disposicion-transitoria-unica`).
- Modela la erección del Cantón Balsas en El Oro (Art. 1), su jurisdicción parroquial (Art. 2),
  sus linderos cardinales con cota de vértice geodésico El Tigre y Puyango (Art. 3),
  el aporte anual de 30'000.000 sucres del Fondo Nacional de Participaciones (Art. 4) y
  el plazo de 90 días para convocatoria a elecciones por el TSE (DT Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonBalsas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-balsas"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19870223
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

inductive ProvinciaBalsas where
  | elOro
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaBalsas where
  | balsas
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive LimiteGeograficoBalsas where
  | cordilleraPlatanillosDivisoriaMilagro
  | verticeGuerraQuebradaTinajas
  | rioPuyangoEntreTinajasYBalsas
  | rioBalsasQuebradaLaEsperanzaElTigre
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del Cantón Balsas en El Oro; cabecera: Parroquia de Balsas
def perteneceAProvinciaBalsasArt1 (prov : ProvinciaBalsas) : Bool :=
  prov == .elOro

def esCabeceraCantonalBalsasArt1 (p : ParroquiaBalsas) : Bool :=
  p == .balsas

-- Art. 2: Jurisdicción político-administrativa: parroquia de Balsas
def integraJurisdiccionBalsasArt2 (p : ParroquiaBalsas) : Bool :=
  p == .balsas

-- Art. 3: Límites cardinales del Cantón Balsas
def limiteCardinalBalsasArt3 (dir : PuntoCardinal) : LimiteGeograficoBalsas :=
  match dir with
  | .norte => .cordilleraPlatanillosDivisoriaMilagro
  | .este => .verticeGuerraQuebradaTinajas
  | .sur => .rioPuyangoEntreTinajasYBalsas
  | .oeste => .rioBalsasQuebradaLaEsperanzaElTigre

def verificaLimiteBalsasArt3 (dir : PuntoCardinal) (lim : LimiteGeograficoBalsas) : Bool :=
  limiteCardinalBalsasArt3 dir == lim

-- Art. 4: Aporte anual de 30'000.000 sucres del Fondo Nacional de Participaciones
def aporteAnualSucresBalsasArt4 : Nat := 30000000

def asignacionTotalBalsasArt4
    (esMunicipioBalsas conCargoFondoParticipaciones : Bool)
    (asignacionDecreto1979Sucres : Nat) : Nat :=
  if esMunicipioBalsas && conCargoFondoParticipaciones then
    asignacionDecreto1979Sucres + aporteAnualSucresBalsasArt4
  else
    0

def cumpleAporteMinimoBalsasArt4 (montoSucres : Nat) : Bool :=
  decide (aporteAnualSucresBalsasArt4 ≤ montoSucres)

-- Disposición Transitoria Única: TSE convoca elecciones en plazo de 90 días desde vigencia
def plazoConvocatoriaEleccionesBalsasDTU : Dias := ⟨90⟩

def convocatoriaEleccionesEnPlazoDTU
    (convocaTSE : Bool) (diasDesdeVigencia : Dias) : Bool :=
  convocaTSE && decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaEleccionesBalsasDTU.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Balsas en la Provincia de El Oro con cabecera cantonal en la Parroquia de Balsas."
    , funcionesAsociadas := ["perteneceAProvinciaBalsasArt1", "esCabeceraCantonalBalsasArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de la parroquia de Balsas."
    , funcionesAsociadas := ["integraJurisdiccionBalsasArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites geográficos cardinales del Cantón Balsas al Norte, Este, Sur y Oeste."
    , funcionesAsociadas := ["limiteCardinalBalsasArt3", "verificaLimiteBalsasArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aporte anual de treinta millones de sucres con aplicación al Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["aporteAnualSucresBalsasArt4", "asignacionTotalBalsasArt4", "cumpleAporteMinimoBalsasArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Convocatoria del Tribunal Supremo Electoral en 90 días para Presidente de Concejo y Concejales hasta elecciones generales."
    , funcionesAsociadas := ["plazoConvocatoriaEleccionesBalsasDTU", "convocatoriaEleccionesEnPlazoDTU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_convocatoria_balsas_acotada_90_dias :
    ∀ (tse : Bool) (d : Dias),
      convocatoriaEleccionesEnPlazoDTU tse d = true →
      tse = true ∧ d.valor ≤ 90 := by
  intro tse d h
  unfold convocatoriaEleccionesEnPlazoDTU plazoConvocatoriaEleccionesBalsasDTU at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

theorem thm_aporte_balsas_treinta_millones :
    ∀ (base : Nat),
      asignacionTotalBalsasArt4 true true base = base + 30000000 := by
  intro base
  rfl

theorem thm_cumple_aporte_balsas_iff :
    ∀ (m : Nat),
      cumpleAporteMinimoBalsasArt4 m = true ↔ 30000000 ≤ m := by
  intro m
  unfold cumpleAporteMinimoBalsasArt4 aporteAnualSucresBalsasArt4
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    perteneceAProvinciaBalsasArt1 .elOro = true ∧
    perteneceAProvinciaBalsasArt1 .otraProvincia = false ∧
    esCabeceraCantonalBalsasArt1 .balsas = true ∧
    integraJurisdiccionBalsasArt2 .balsas = true ∧
    integraJurisdiccionBalsasArt2 .otraParroquia = false ∧
    verificaLimiteBalsasArt3 .norte .cordilleraPlatanillosDivisoriaMilagro = true ∧
    verificaLimiteBalsasArt3 .sur .rioPuyangoEntreTinajasYBalsas = true ∧
    verificaLimiteBalsasArt3 .este .rioPuyangoEntreTinajasYBalsas = false ∧
    asignacionTotalBalsasArt4 true true 1000000 = 31000000 ∧
    cumpleAporteMinimoBalsasArt4 29999999 = false ∧
    cumpleAporteMinimoBalsasArt4 30000000 = true ∧
    cumpleAporteMinimoBalsasArt4 30000001 = true ∧
    convocatoriaEleccionesEnPlazoDTU true ⟨89⟩ = true ∧
    convocatoriaEleccionesEnPlazoDTU true ⟨90⟩ = true ∧
    convocatoriaEleccionesEnPlazoDTU true ⟨91⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonBalsas
