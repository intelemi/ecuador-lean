import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonSanFernando

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón San Fernando**
(R.O. 429, 06-05-1986; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-4` y `disposicion-transitoria-unica`).
- Modela la erección del cantón San Fernando en el Azuay (Art. 1), la integración de sus cuatro caseríos
  (Chumblín, Chapiro, Pacay y Balsapamba) (Art. 2), sus linderos cardinales (Art. 3),
  el aporte extraordinario anual de 30'000.000 sucres del Fondo Nacional de Participaciones (Art. 4)
  y el plazo de 90 días para convocatoria a elecciones de concejales por el TSE (DT Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonSanFernando

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-san-fernando"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19860506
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

inductive ProvinciaSanFernando where
  | azuay
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive LocalidadSanFernando where
  | parroquiaSanFernando
  | caserioChumblin
  | caserioChapiro
  | caserioPacay
  | caserioBalsapamba
  | otraLocalidad
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinal where
  | norte
  | sur
  | este
  | oeste
  deriving DecidableEq, Repr, BEq

inductive LimiteSanFernando where
  | rioZhurucayQuinsacochaRioLuchir
  | cerroCelesteSigseGalindoPucallpaRircay
  | unionPucallpaRircayHastaZhurucay
  | yuragRrumiCubilinBolarrumiDagniaNaranjo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del cantón San Fernando en Azuay; cabecera: parroquia San Fernando
def perteneceAProvinciaAzuayArt1 (prov : ProvinciaSanFernando) : Bool :=
  prov == .azuay

def esCabeceraSanFernandoArt1 (loc : LocalidadSanFernando) : Bool :=
  loc == .parroquiaSanFernando

-- Art. 2: Caseríos integrantes (Chumblín, Chapiro, Pacay y Balsapamba) más cabecera
def integraCantonSanFernandoArt2 (loc : LocalidadSanFernando) : Bool :=
  match loc with
  | .parroquiaSanFernando => true
  | .caserioChumblin => true
  | .caserioChapiro => true
  | .caserioPacay => true
  | .caserioBalsapamba => true
  | .otraLocalidad => false

-- Art. 3: Límites cardinales (Norte, Sur, Este, Oeste)
def limiteCardinalSanFernandoArt3 (dir : PuntoCardinal) : LimiteSanFernando :=
  match dir with
  | .norte => .rioZhurucayQuinsacochaRioLuchir
  | .sur => .cerroCelesteSigseGalindoPucallpaRircay
  | .este => .unionPucallpaRircayHastaZhurucay
  | .oeste => .yuragRrumiCubilinBolarrumiDagniaNaranjo

def verificaLimiteSanFernandoArt3 (dir : PuntoCardinal) (lim : LimiteSanFernando) : Bool :=
  limiteCardinalSanFernandoArt3 dir == lim

-- Art. 4: Aporte extraordinario anual de 30'000.000 sucres del Fondo Nacional de Participaciones
def aporteExtraordinarioAnualSucresArt4 : Nat := 30000000

def asignacionTotalAnualSanFernandoArt4
    (esMunicipioSanFernando conCargoFondoParticipaciones : Bool)
    (asignacionDecreto1979Sucres : Nat) : Nat :=
  if esMunicipioSanFernando && conCargoFondoParticipaciones then
    asignacionDecreto1979Sucres + aporteExtraordinarioAnualSucresArt4
  else
    0

def cumpleAporteExtraordinarioArt4 (montoSucres : Nat) : Bool :=
  decide (aporteExtraordinarioAnualSucresArt4 ≤ montoSucres)

-- Disposición Transitoria Única: TSE convoca elecciones de Concejales en plazo de 90 días
def plazoConvocatoriaConcejalesDTU : Dias := ⟨90⟩

def convocatoriaConcejalesEnPlazoDTU (convocaTSE : Bool) (diasDesdeVigencia : Dias) : Bool :=
  convocaTSE && decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaConcejalesDTU.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del cantón San Fernando en la Provincia del Azuay con cabecera en la parroquia San Fernando."
    , funcionesAsociadas := ["perteneceAProvinciaAzuayArt1", "esCabeceraSanFernandoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Integración territorial por los caseríos Chumblín, Chapiro, Pacay y Balsapamba."
    , funcionesAsociadas := ["integraCantonSanFernandoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fijación de límites geográficos cardinales al Norte, Sur, Este y Oeste."
    , funcionesAsociadas := ["limiteCardinalSanFernandoArt3", "verificaLimiteSanFernandoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aporte extraordinario anual de treinta millones de sucres con aplicación al Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["aporteExtraordinarioAnualSucresArt4", "asignacionTotalAnualSanFernandoArt4", "cumpleAporteExtraordinarioArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a elecciones de Concejales por el TSE en el plazo de 90 días desde la vigencia de la Ley."
    , funcionesAsociadas := ["plazoConvocatoriaConcejalesDTU", "convocatoriaConcejalesEnPlazoDTU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_convocatoria_san_fernando_max_90_dias :
    ∀ (tse : Bool) (d : Dias),
      convocatoriaConcejalesEnPlazoDTU tse d = true →
      tse = true ∧ d.valor ≤ 90 := by
  intro tse d h
  unfold convocatoriaConcejalesEnPlazoDTU plazoConvocatoriaConcejalesDTU at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

theorem thm_aporte_san_fernando_treinta_millones :
    ∀ (base : Nat),
      asignacionTotalAnualSanFernandoArt4 true true base = base + 30000000 := by
  intro base
  rfl

theorem thm_cumple_aporte_san_fernando_iff :
    ∀ (m : Nat),
      cumpleAporteExtraordinarioArt4 m = true ↔ 30000000 ≤ m := by
  intro m
  unfold cumpleAporteExtraordinarioArt4 aporteExtraordinarioAnualSucresArt4
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    perteneceAProvinciaAzuayArt1 .azuay = true ∧
    perteneceAProvinciaAzuayArt1 .otraProvincia = false ∧
    esCabeceraSanFernandoArt1 .parroquiaSanFernando = true ∧
    integraCantonSanFernandoArt2 .caserioChumblin = true ∧
    integraCantonSanFernandoArt2 .caserioBalsapamba = true ∧
    integraCantonSanFernandoArt2 .otraLocalidad = false ∧
    verificaLimiteSanFernandoArt3 .norte .rioZhurucayQuinsacochaRioLuchir = true ∧
    verificaLimiteSanFernandoArt3 .este .unionPucallpaRircayHastaZhurucay = true ∧
    verificaLimiteSanFernandoArt3 .oeste .rioZhurucayQuinsacochaRioLuchir = false ∧
    asignacionTotalAnualSanFernandoArt4 true true 1000000 = 31000000 ∧
    cumpleAporteExtraordinarioArt4 29999999 = false ∧
    cumpleAporteExtraordinarioArt4 30000000 = true ∧
    cumpleAporteExtraordinarioArt4 30000001 = true ∧
    convocatoriaConcejalesEnPlazoDTU true ⟨89⟩ = true ∧
    convocatoriaConcejalesEnPlazoDTU true ⟨90⟩ = true ∧
    convocatoriaConcejalesEnPlazoDTU true ⟨91⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonSanFernando
