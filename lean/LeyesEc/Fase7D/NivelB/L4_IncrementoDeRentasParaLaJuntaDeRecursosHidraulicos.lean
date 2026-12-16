import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_IncrementoDeRentasParaLaJuntaDeRecursosHidraulicos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Incremento de Rentas para la Junta de Recursos Hidráulicos de los Cantones Jipijapa, Paján y Puerto López**
(R.O. 785, 05-10-1987; 2/2 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 2 unidades oficiales (`art-unico`, `disposicion-final-unica`).
- Modela el incremento de la participación de la Junta de Recursos Hidráulicos y Obras Básicas de los cantones de
  Jipijapa, Paján y Puerto López en el rendimiento total de los impuestos arancelarios a las importaciones (Ley No. 73)
  del `2 %` (`200` bps) al `3 %` (`300` bps) (Art. Único), y la vigencia desde la publicación en el R.O. (DF Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_IncrementoDeRentasParaLaJuntaDeRecursosHidraulicos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (2/2 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-incremento-de-rentas-para-la-junta-de-recursos-hidraulicos"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 2
  , fechaVigenciaDesde := 19871005
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-unico"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio fiscal y territorial
-- ============================================================================

inductive CantonBeneficiarioJunta where
  | jipijapa
  | pajan
  | puertoLopez
  | otroCanton
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. Único: Incremento del 2 % (200 bps) al 3 % (300 bps) del rendimiento total de aranceles a importaciones (Ley 73)
def tasaAnteriorBpsArtUnico : PuntosBase := ⟨200⟩ -- 2 %
def tasaIncrementadaBpsArtUnico : PuntosBase := ⟨300⟩ -- 3 %

def calcularParticipacionJuntaArtUnico
    (leyVigente : Bool) (rendimientoArancelesImportacion : Nat) : Nat :=
  let tasa := if leyVigente then tasaIncrementadaBpsArtUnico else tasaAnteriorBpsArtUnico
  aplicarPuntosBase rendimientoArancelesImportacion tasa

def cantonIntegranteJuntaArtUnico (c : CantonBeneficiarioJunta) : Bool :=
  match c with
  | .jipijapa => true
  | .pajan => true
  | .puertoLopez => true
  | .otroCanton => false

-- Disposición Final Única: Vigencia a partir de su publicación en el Registro Oficial
def leyVigenteDesdeRO_DFU (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 2/2
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-unico"
    , categoria := .regla_determinista
    , resumen := "Incremento del 2 % al 3 % en la participación de la Junta de Recursos Hidráulicos de Jipijapa, Paján y Puerto López sobre aranceles de importación (Ley 73)."
    , funcionesAsociadas := ["tasaAnteriorBpsArtUnico", "tasaIncrementadaBpsArtUnico", "calcularParticipacionJuntaArtUnico", "cantonIntegranteJuntaArtUnico"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_incremento_siempre_mayor_o_igual_tasa_anterior :
    ∀ (rend : Nat),
      calcularParticipacionJuntaArtUnico false rend ≤
      calcularParticipacionJuntaArtUnico true rend := by
  intro rend
  unfold calcularParticipacionJuntaArtUnico aplicarPuntosBase
    tasaAnteriorBpsArtUnico tasaIncrementadaBpsArtUnico
  dsimp
  exact Nat.div_le_div_right (Nat.mul_le_mul_left rend (by decide : 200 ≤ 300))

theorem thm_participacion_monotona_en_rendimiento :
    ∀ (r1 r2 : Nat) (vig : Bool),
      r1 ≤ r2 →
      calcularParticipacionJuntaArtUnico vig r1 ≤ calcularParticipacionJuntaArtUnico vig r2 := by
  intro r1 r2 vig h
  unfold calcularParticipacionJuntaArtUnico
  exact aplicarPuntosBase_monotono r1 r2 _ h

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    calcularParticipacionJuntaArtUnico false 10000 = 200 ∧
    calcularParticipacionJuntaArtUnico true 10000 = 300 ∧
    cantonIntegranteJuntaArtUnico .jipijapa = true ∧
    cantonIntegranteJuntaArtUnico .pajan = true ∧
    cantonIntegranteJuntaArtUnico .puertoLopez = true ∧
    cantonIntegranteJuntaArtUnico .otroCanton = false ∧
    leyVigenteDesdeRO_DFU true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteDesdeRO_DFU true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_IncrementoDeRentasParaLaJuntaDeRecursosHidraulicos
