import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreaUnaCompensacionParaLosEducadoresNocturnosQueS

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley que Crea una Compensación para los Educadores Nocturnos que se Separen Voluntariamente de sus Puestos**
(R.O. 659, 10-09-2002; 3/3 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 3 unidades oficiales (`art-1` a `art-3`).
- Modela la elegibilidad para la compensación del Art. 52 de la Ley de Modernización del Estado cuando el educador nocturno
  se separa voluntariamente con más de 20 años (`> 20`) de labor docente dentro del plazo de 90 días (Art. 1),
  la transformación obligatoria de esas partidas vacantes en partidas de menor categoría escalafonaria
  para zona urbano-marginal y rural en horarios diurnos y nocturnos (Art. 2),
  y la vigencia y prevalencia especial desde el Registro Oficial (Art. 3).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreaUnaCompensacionParaLosEducadoresNocturnosQueS

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (3/3 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-que-crea-una-compensacion-para-los-educadores-nocturnos-que-s"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 3
  , fechaVigenciaDesde := 20020910
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  ]

-- ============================================================================
-- 2. Tipos de dominio magisterial y escalafonario
-- ============================================================================

inductive ZonaDestinoPartida where
  | urbanoMarginal
  | rural
  | otraZonaUrbanaConsolidada
  deriving DecidableEq, Repr, BEq

inductive HorarioDestinoPartida where
  | diurno
  | nocturno
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Educadores nocturnos, separación voluntaria, > 20 años de labor docente, plazo de 90 días
def aniosServicioMinimoExcluyenteArt1 : Anios := ⟨20⟩
def plazoAcogimientoDiasArt1 : Dias := ⟨90⟩

def puedeAcogerseCompensacionArt1
    (esEducadorNocturno separacionVoluntaria : Bool)
    (aniosLaborDocente : Anios) (diasDesdeVigencia : Dias) : Bool :=
  esEducadorNocturno &&
  separacionVoluntaria &&
  decide (aniosServicioMinimoExcluyenteArt1.valor < aniosLaborDocente.valor) &&
  decide (diasDesdeVigencia.valor ≤ plazoAcogimientoDiasArt1.valor)

-- Art. 2: Transformación de partidas vacantes en partidas de menor categoría para zona urbano-marginal o rural
def transformacionPartidaValidaArt2
    (paraMaestroPrimarioOSecundario menorCategoriaEscalafonaria : Bool)
    (zona : ZonaDestinoPartida) (_horario : HorarioDestinoPartida) : Bool :=
  paraMaestroPrimarioOSecundario &&
  menorCategoriaEscalafonaria &&
  (match zona with
   | .urbanoMarginal => true
   | .rural => true
   | .otraZonaUrbanaConsolidada => false)

-- Art. 3: Vigencia a partir de la publicación en el Registro Oficial y prevalencia especial
def leyVigenteYPrevalenteArt3 (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 3/3
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Derecho a la compensación del Art. 52 de la Ley de Modernización para educadores nocturnos con más de 20 años de labor en plazo de 90 días."
    , funcionesAsociadas := ["aniosServicioMinimoExcluyenteArt1", "plazoAcogimientoDiasArt1", "puedeAcogerseCompensacionArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Transformación de las partidas vacantes en partidas de menor categoría escalafonaria para zona urbano-marginal y rural (diurno/nocturno)."
    , funcionesAsociadas := ["transformacionPartidaValidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Vigencia a partir de la publicación en el Registro Oficial y prevalencia sobre cualquier otra especial o general que se le oponga."
    , funcionesAsociadas := ["leyVigenteYPrevalenteArt3"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_compensacion_exige_mas_de_20_anios_y_max_90_dias :
    ∀ (ed vol : Bool) (a : Anios) (d : Dias),
      puedeAcogerseCompensacionArt1 ed vol a d = true →
      ed = true ∧ vol = true ∧ 20 < a.valor ∧ d.valor ≤ 90 := by
  intro ed vol a d h
  unfold puedeAcogerseCompensacionArt1 aniosServicioMinimoExcluyenteArt1 plazoAcogimientoDiasArt1 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1.1, h.1.1.2, h.1.2, h.2⟩

theorem thm_transformacion_no_aplica_a_zona_urbana_consolidada :
    ∀ (p m : Bool) (h : HorarioDestinoPartida),
      transformacionPartidaValidaArt2 p m .otraZonaUrbanaConsolidada h = false := by
  intro p m h
  unfold transformacionPartidaValidaArt2
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Frontera > 20 años: 19, 20 -> false; 21 -> true
    puedeAcogerseCompensacionArt1 true true ⟨19⟩ ⟨90⟩ = false ∧
    puedeAcogerseCompensacionArt1 true true ⟨20⟩ ⟨90⟩ = false ∧
    puedeAcogerseCompensacionArt1 true true ⟨21⟩ ⟨90⟩ = true ∧
    -- Frontera ≤ 90 días: 89, 90 -> true; 91 -> false
    puedeAcogerseCompensacionArt1 true true ⟨21⟩ ⟨89⟩ = true ∧
    puedeAcogerseCompensacionArt1 true true ⟨21⟩ ⟨90⟩ = true ∧
    puedeAcogerseCompensacionArt1 true true ⟨21⟩ ⟨91⟩ = false ∧
    -- Art. 2 y 3
    transformacionPartidaValidaArt2 true true .urbanoMarginal .diurno = true ∧
    transformacionPartidaValidaArt2 true true .rural .nocturno = true ∧
    transformacionPartidaValidaArt2 true true .otraZonaUrbanaConsolidada .diurno = false ∧
    leyVigenteYPrevalenteArt3 true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteYPrevalenteArt3 true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreaUnaCompensacionParaLosEducadoresNocturnosQueS
