import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_GarantizaElAbastecimientoPermanenteDeVacunasEInsum

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley que garantiza el abastecimiento permanente de vacunas e insumos para el Programa Ampliado de Inmunización (PAI)**
(R.O. 142, 01-09-1997; 4/4 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 4 unidades oficiales en el orden exacto del corpus (`art-1`, `art-2`, `disposicion-final-unica`, `disposicion-transitoria-unica`).
- Modela la fijación anual de la partida presupuestaria por el MSP según índice poblacional y epidemiológico (Art. 1),
  la transferencia automática a cuenta especial en el BCE, giro directo del MSP sin autorización previa y prohibición
  de desvío, disminución o afectación (Art. 2), la vigencia y prevalencia especial (DF Única) y el piso presupuestario
  de USD 6'500.000 para el ejercicio fiscal 2002 (DT Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_GarantizaElAbastecimientoPermanenteDeVacunasEInsum

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (4/4 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-que-garantiza-el-abastecimiento-permanente-de-vacunas-e-insum"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 4
  , fechaVigenciaDesde := 19970901
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "disposicion-final-unica"
  , "disposicion-transitoria-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio sanitario y presupuestario del PAI
-- ============================================================================

inductive DestinoGiroPAI where
  | compraVacunasImplementosInsumosReactivos
  | otroDestinoAjenoPAI
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Fijación anual de partida por MSP según índice poblacional y epidemiológico
def fijacionPartidaPAIValidaArt1
    (fijadaPorMSP consideraIndicePoblacional consideraIndiceEpidemiologico : Bool) : Bool :=
  fijadaPorMSP && consideraIndicePoblacional && consideraIndiceEpidemiologico

-- Art. 2: Transferencia automática a cuenta especial en BCE, giro directo MSP e intangibilidad
def giroCuentaEspecialPAIValidoArt2
    (transferenciaAutomaticaBCE giradoPorMSP : Bool)
    (destino : DestinoGiroPAI)
    (sufrioDisminucionOAfectacion : Bool) : Bool :=
  transferenciaAutomaticaBCE &&
  giradoPorMSP &&
  (destino == .compraVacunasImplementosInsumosReactivos) &&
  !sufrioDisminucionOAfectacion

-- Disposición Final Única: Vigencia desde publicación en R.O. y prevalencia sobre demás leyes
def leyVigenteYPrevalenteDFU (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRO.valor ≤ fechaActual.valor)

-- Disposición Transitoria Única: En ejercicio fiscal 2002 asignación no inferior a USD 6.500.000
def anioFiscalPisoDTU : Nat := 2002
def pisoAsignacion2002USD_DTU : DolaresUSD := ⟨6500000⟩

def cumplePisoAsignacion2002DTU (anioFiscal : Nat) (asignacionUSD : DolaresUSD) : Bool :=
  if anioFiscal == anioFiscalPisoDTU then
    decide (pisoAsignacion2002USD_DTU.valor ≤ asignacionUSD.valor)
  else
    true

-- ============================================================================
-- 4. Clasificación exhaustiva 4/4
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Fijación anual por el Ministerio de Salud Pública de la partida presupuestaria del PAI según índice poblacional y epidemiológico."
    , funcionesAsociadas := ["fijacionPartidaPAIValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Transferencia automática a cuenta especial en el BCE, giro directo del MSP sin autorización previa e intangibilidad de los fondos."
    , funcionesAsociadas := ["giroCuentaEspecialPAIValidoArt2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde su publicación en el Registro Oficial y prevalencia sobre las demás disposiciones que se le opongan."
    , funcionesAsociadas := ["leyVigenteYPrevalenteDFU"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Piso presupuestario de USD 6'500.000 para el Programa Ampliado de Inmunización en el ejercicio fiscal 2002."
    , funcionesAsociadas := ["anioFiscalPisoDTU", "pisoAsignacion2002USD_DTU", "cumplePisoAsignacion2002DTU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_intangibilidad_impide_disminucion_o_desvio_art2 :
    ∀ (tr msp : Bool) (d : DestinoGiroPAI),
      (d ≠ .compraVacunasImplementosInsumosReactivos) →
      giroCuentaEspecialPAIValidoArt2 tr msp d false = false := by
  intro tr msp d hd
  cases d with
  | compraVacunasImplementosInsumosReactivos => exact False.elim (hd rfl)
  | otroDestinoAjenoPAI =>
    unfold giroCuentaEspecialPAIValidoArt2
    have hc : (DestinoGiroPAI.otroDestinoAjenoPAI == DestinoGiroPAI.compraVacunasImplementosInsumosReactivos) = false := rfl
    simp [hc]

theorem thm_disminucion_partida_siempre_invalida_art2 :
    ∀ (tr msp : Bool) (d : DestinoGiroPAI),
      giroCuentaEspecialPAIValidoArt2 tr msp d true = false := by
  intro tr msp d
  unfold giroCuentaEspecialPAIValidoArt2
  simp

theorem thm_piso_2002_exige_seis_millones_quinientos_mil :
    ∀ (usd : DolaresUSD),
      cumplePisoAsignacion2002DTU 2002 usd = true ↔ 6500000 ≤ usd.valor := by
  intro usd
  unfold cumplePisoAsignacion2002DTU anioFiscalPisoDTU pisoAsignacion2002USD_DTU
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    fijacionPartidaPAIValidaArt1 true true true = true ∧
    fijacionPartidaPAIValidaArt1 true true false = false ∧
    giroCuentaEspecialPAIValidoArt2 true true .compraVacunasImplementosInsumosReactivos false = true ∧
    giroCuentaEspecialPAIValidoArt2 true true .otroDestinoAjenoPAI false = false ∧
    giroCuentaEspecialPAIValidoArt2 true true .compraVacunasImplementosInsumosReactivos true = false ∧
    leyVigenteYPrevalenteDFU true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteYPrevalenteDFU true ⟨10⟩ ⟨10⟩ = true ∧
    cumplePisoAsignacion2002DTU 2001 ⟨100⟩ = true ∧
    cumplePisoAsignacion2002DTU 2002 ⟨6499999⟩ = false ∧
    cumplePisoAsignacion2002DTU 2002 ⟨6500000⟩ = true ∧
    cumplePisoAsignacion2002DTU 2002 ⟨6500001⟩ = true ∧
    cumplePisoAsignacion2002DTU 2003 ⟨100⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_GarantizaElAbastecimientoPermanenteDeVacunasEInsum
