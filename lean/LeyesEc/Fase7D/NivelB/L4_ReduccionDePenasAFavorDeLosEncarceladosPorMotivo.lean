import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ReduccionDePenasAFavorDeLosEncarceladosPorMotivo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Reducción de Penas a Favor de los Encarcelados, por Motivo del Año Jubilar 2000**
(R.O. Suplemento 144, 18-08-2000; 4/4 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 4 unidades oficiales (`art-1` a `art-4`).
- Modela el perdón ordinario de 1 año independiente de rebajas de ley para sentencias ejecutoriadas o caso Art. 328 CPP (Art. 1),
  el beneficio ampliado de 2 años para personas mayores de 65 años (`> 65`), embarazadas, discapacitados,
  enfermos terminales y madres con hijos a cargo (Art. 2), el arresto domiciliario hasta 90 días posparto
  para mujeres embarazadas (Art. 3), y la aplicación automática e inmediata por los jueces sentenciadores (Art. 4).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ReduccionDePenasAFavorDeLosEncarceladosPorMotivo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (4/4 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-reduccion-de-penas-a-favor-de-los-encarcelados-por-motivo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 4
  , fechaVigenciaDesde := 20000818
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  ]

-- ============================================================================
-- 2. Tipos de dominio penal y penitenciario
-- ============================================================================

structure SituacionEncarcelado where
  sentenciaEjecutoriadaOArt328CPP : Bool
  edad : Anios
  embarazada : Bool
  discapacitado : Bool
  enfermoTerminal : Bool
  madreConHijosACargo : Bool
  deriving DecidableEq, Repr, BEq

inductive RegimenCumplimientoEmbarazada where
  | arrestoDomiciliario
  | centroRehabilitacionSocial
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Perdón de 1 año independiente de rebajas de ley
def reduccionOrdinariaAniosArt1 : Anios := ⟨1⟩

def tieneDerechoPerdonBaseArt1 (s : SituacionEncarcelado) : Bool :=
  s.sentenciaEjecutoriadaOArt328CPP

-- Art. 2: Beneficio de 2 años para mayores de 65 años, embarazadas, discapacitados, terminales y madres con hijos a cargo
def edadUmbralMayor65Art2 : Anios := ⟨65⟩
def reduccionAmpliadaAniosArt2 : Anios := ⟨2⟩

def esGrupoVulnerableArt2 (s : SituacionEncarcelado) : Bool :=
  decide (edadUmbralMayor65Art2.valor < s.edad.valor) ||
  s.embarazada ||
  s.discapacitado ||
  s.enfermoTerminal ||
  s.madreConHijosACargo

def aniosPerdonadosArt1Art2 (s : SituacionEncarcelado) : Anios :=
  if !tieneDerechoPerdonBaseArt1 s then ⟨0⟩
  else if esGrupoVulnerableArt2 s then reduccionAmpliadaAniosArt2
  else reduccionOrdinariaAniosArt1

-- Art. 3: Arresto domiciliario para mujeres embarazadas hasta 90 días luego de concluido el embarazo
def diasArrestoDomiciliarioPostEmbarazoArt3 : Dias := ⟨90⟩

def regimenPenaEmbarazadaArt3
    (embarazoEnCurso : Bool) (diasDesdeFinEmbarazo : Dias) : RegimenCumplimientoEmbarazada :=
  if embarazoEnCurso || diasDesdeFinEmbarazo.valor ≤ diasArrestoDomiciliarioPostEmbarazoArt3.valor then
    .arrestoDomiciliario
  else
    .centroRehabilitacionSocial

-- Art. 4: Aplicación automática e inmediata por los jueces que dictaron el fallo y comunicación a directores CRS
def resolucionJuezValidaArt4
    (esJuezDelFallo cumplidosRequisitos comunicoADirectorCRS : Bool) : Bool :=
  esJuezDelFallo && cumplidosRequisitos && comunicoADirectorCRS

-- ============================================================================
-- 4. Clasificación exhaustiva 4/4
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Perdón de un año de pena, independiente de rebajas de ley, para sentencia ejecutoriada o Art. 328 CPP."
    , funcionesAsociadas := ["reduccionOrdinariaAniosArt1", "tieneDerechoPerdonBaseArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Reducción de dos años para mayores de 65 años, embarazadas, discapacitados, enfermos terminales y madres con hijos a cargo."
    , funcionesAsociadas := ["edadUmbralMayor65Art2", "reduccionAmpliadaAniosArt2", "esGrupoVulnerableArt2", "aniosPerdonadosArt1Art2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Cumplimiento de pena bajo arresto domiciliario para mujeres embarazadas hasta 90 días tras concluido el embarazo."
    , funcionesAsociadas := ["diasArrestoDomiciliarioPostEmbarazoArt3", "regimenPenaEmbarazadaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aplicación automática e inmediata por el juez sentenciador y comunicación a los directores de Centros de Rehabilitación Social."
    , funcionesAsociadas := ["resolucionJuezValidaArt4"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_mayor_65_con_fallo_recibe_dos_anios :
    ∀ (s : SituacionEncarcelado),
      s.sentenciaEjecutoriadaOArt328CPP = true →
      65 < s.edad.valor →
      aniosPerdonadosArt1Art2 s = ⟨2⟩ := by
  intro s hs he
  unfold aniosPerdonadosArt1Art2 tieneDerechoPerdonBaseArt1 esGrupoVulnerableArt2
    edadUmbralMayor65Art2 reduccionAmpliadaAniosArt2
  simp [hs, he]

theorem thm_sin_ejecutoria_ni_328_no_hay_perdon :
    ∀ (s : SituacionEncarcelado),
      s.sentenciaEjecutoriadaOArt328CPP = false →
      aniosPerdonadosArt1Art2 s = ⟨0⟩ := by
  intro s hs
  unfold aniosPerdonadosArt1Art2 tieneDerechoPerdonBaseArt1
  simp [hs]

theorem thm_posparto_hasta_90_dias_arresto_domiciliario :
    ∀ (d : Dias),
      d.valor ≤ 90 →
      regimenPenaEmbarazadaArt3 false d = .arrestoDomiciliario := by
  intro d hd
  unfold regimenPenaEmbarazadaArt3 diasArrestoDomiciliarioPostEmbarazoArt3
  simp [hd]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Frontera edad > 65: 64, 65 -> 1 año; 66 -> 2 años (y reducción 1 vs 2)
    aniosPerdonadosArt1Art2 ⟨true, ⟨64⟩, false, false, false, false⟩ = ⟨1⟩ ∧
    aniosPerdonadosArt1Art2 ⟨true, ⟨65⟩, false, false, false, false⟩ = ⟨1⟩ ∧
    aniosPerdonadosArt1Art2 ⟨true, ⟨66⟩, false, false, false, false⟩ = ⟨2⟩ ∧
    aniosPerdonadosArt1Art2 ⟨true, ⟨30⟩, true, false, false, false⟩ = ⟨2⟩ ∧
    aniosPerdonadosArt1Art2 ⟨false, ⟨70⟩, true, true, true, true⟩ = ⟨0⟩ ∧
    -- Frontera posparto 89/90/91 días
    regimenPenaEmbarazadaArt3 true ⟨120⟩ = .arrestoDomiciliario ∧
    regimenPenaEmbarazadaArt3 false ⟨89⟩ = .arrestoDomiciliario ∧
    regimenPenaEmbarazadaArt3 false ⟨90⟩ = .arrestoDomiciliario ∧
    regimenPenaEmbarazadaArt3 false ⟨91⟩ = .centroRehabilitacionSocial ∧
    -- Art. 4
    resolucionJuezValidaArt4 true true true = true ∧
    resolucionJuezValidaArt4 true true false = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ReduccionDePenasAFavorDeLosEncarceladosPorMotivo
