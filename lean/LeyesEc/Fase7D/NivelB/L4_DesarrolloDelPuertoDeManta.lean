import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DesarrolloDelPuertoDeManta

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Desarrollo del Puerto de Manta**
(R.O. 159, 24 de septiembre de 1997; 7/7 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Arts. 3, 3-innum-1 y 5 constan en el corpus oficial con `estado = "derogado"` y se clasifican como `.no_operativa`.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DesarrolloDelPuertoDeManta

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-desarrollo-del-puerto-de-manta"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19970924
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-3-innum-1"
  , "art-4"
  , "art-5"
  , "art-6"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive MiembroComisionMantaArt2 where
  | alcaldeManta
  | representanteCamarasProduccionManta
  | presidenteDirectorioAPM
  | otraEntidad
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Financiamiento anual del 1 % (100 bps) de recaudaciones aduaneras CIF en Manta, administrado por APM
def bpsFinanciamientoAduaneroCIFArt1 : PuntosBase := ⟨100⟩

def financiamientoAnualCIFCentavosArt1 (recaudacionAduaneraCIF : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase recaudacionAduaneraCIF.valor bpsFinanciamientoAduaneroCIFArt1⟩

-- Art. 2: Comisión Especial Interinstitucional (3 miembros), consulta obligatoria no vinculante al Directorio APM
def totalMiembrosComisionArt2 : Nat := 3

def esMiembroComisionArt2 (m : MiembroComisionMantaArt2) : Bool :=
  match m with
  | .alcaldeManta => true
  | .representanteCamarasProduccionManta => true
  | .presidenteDirectorioAPM => true
  | .otraEntidad => false

def decisionDirectorioValidaArt2 (consultoComision : Bool) (nMiembros : Nat) : Bool :=
  consultoComision && decide (nMiembros == totalMiembrosComisionArt2)

def pronunciamientoComisionEsVinculanteArt2 (_asuntoPortuario : Bool) : Bool :=
  false

-- Art. 4: Delegación al sector privado para diseño, ejecución y desarrollo
def procedeDelegacionPrivadaArt4 (cumpleProcesoDelegacion : Bool) : Bool :=
  cumpleProcesoDelegacion

-- Art. 6: Transferencia del 70 % de ingresos por canon de delegación: 70 % GAD Manta, 30 % GAD Manabí,
-- directa y cuatrimestral (4 meses); >= 10 % para turismo; prohibido gasto corriente
def bpsCanonTransferibleArt6 : PuntosBase := ⟨7000⟩
def bpsGADCantonMantaArt6 : PuntosBase := ⟨7000⟩
def bpsGADProvincialManabiArt6 : PuntosBase := ⟨3000⟩
def bpsMinimoTurismoCanonArt6 : PuntosBase := ⟨1000⟩
def periodicidadCanonMesesArt6 : Meses := ⟨4⟩

def montoTransferibleCanonArt6 (ingresosCanon : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase ingresosCanon.valor bpsCanonTransferibleArt6⟩

def montoGADMantaCanonArt6 (ingresosCanon : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase (montoTransferibleCanonArt6 ingresosCanon).valor bpsGADCantonMantaArt6⟩

def montoGADManabiCanonArt6 (ingresosCanon : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase (montoTransferibleCanonArt6 ingresosCanon).valor bpsGADProvincialManabiArt6⟩

def cumplimientoDestinoCanonArt6 (bpsTurismoAsignado : PuntosBase)
    (mesesTransferencia : Meses) (esGastoCorriente : Bool) : Bool :=
  !esGastoCorriente &&
  decide (bpsTurismoAsignado.valor ≥ bpsMinimoTurismoCanonArt6.valor) &&
  decide (mesesTransferencia.valor == periodicidadCanonMesesArt6.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Financiamiento anual del 1 % de las recaudaciones aduaneras CIF del Puerto de Manta administrado por la Autoridad Portuaria de Manta."
    , funcionesAsociadas := ["bpsFinanciamientoAduaneroCIFArt1", "financiamientoAnualCIFCentavosArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Comisión Especial Interinstitucional del Puerto de Manta (3 miembros), con consulta obligatoria pero pronunciamiento técnico no vinculante."
    , funcionesAsociadas := ["totalMiembrosComisionArt2", "esMiembroComisionArt2", "decisionDirectorioValidaArt2", "pronunciamientoComisionEsVinculanteArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus oficial sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3-innum-1"
    , categoria := .no_operativa
    , resumen := "Artículo innumerado derogado en el corpus oficial sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Habilitación para diseñar, ejecutar y desarrollar el puerto mediante procesos de delegación al sector privado."
    , funcionesAsociadas := ["procedeDelegacionPrivadaArt4"] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus oficial sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Transferencia cuatrimestral del 70 % del canon de delegación (70 % GAD Manta y 30 % GAD Manabí), mínimo 10 % turismo y prohibición de gasto corriente."
    , funcionesAsociadas := ["bpsCanonTransferibleArt6", "bpsGADCantonMantaArt6", "bpsGADProvincialManabiArt6", "bpsMinimoTurismoCanonArt6", "periodicidadCanonMesesArt6", "montoTransferibleCanonArt6", "montoGADMantaCanonArt6", "montoGADManabiCanonArt6", "cumplimientoDestinoCanonArt6"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_pronunciamiento_comision_no_vinculante_art2 :
    ∀ (b : Bool),
      pronunciamientoComisionEsVinculanteArt2 b = false := by
  intro b
  rfl

theorem thm_canon_gasto_corriente_prohibido_art6 :
    ∀ (bps : PuntosBase) (m : Meses),
      cumplimientoDestinoCanonArt6 bps m true = false := by
  intro bps m
  rfl

theorem thm_reparto_canon_manta_manabi_no_excede_transferencia_art6 :
    ∀ (c : CentavosUSD),
      (montoGADMantaCanonArt6 c).valor + (montoGADManabiCanonArt6 c).valor ≤ (montoTransferibleCanonArt6 c).valor := by
  intro c
  unfold montoGADMantaCanonArt6 montoGADManabiCanonArt6 bpsGADCantonMantaArt6 bpsGADProvincialManabiArt6 aplicarPuntosBase
  dsimp
  have h1 := Nat.div_mul_le_self ((montoTransferibleCanonArt6 c).valor * 7000) 10000
  have h2 := Nat.div_mul_le_self ((montoTransferibleCanonArt6 c).valor * 3000) 10000
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1 (1 % = 100 bps)
    financiamientoAnualCIFCentavosArt1 ⟨10000⟩ = ⟨100⟩ ∧
    financiamientoAnualCIFCentavosArt1 ⟨10000⟩ ≠ ⟨99⟩ ∧
    financiamientoAnualCIFCentavosArt1 ⟨10000⟩ ≠ ⟨101⟩ ∧
    -- Art. 2 (2/3/4 miembros)
    esMiembroComisionArt2 .alcaldeManta = true ∧
    esMiembroComisionArt2 .otraEntidad = false ∧
    decisionDirectorioValidaArt2 true 2 = false ∧
    decisionDirectorioValidaArt2 true 3 = true ∧
    decisionDirectorioValidaArt2 true 4 = false ∧
    pronunciamientoComisionEsVinculanteArt2 true = false ∧
    -- Art. 4
    procedeDelegacionPrivadaArt4 true = true ∧
    -- Art. 6 (70 % canon, 70 % Manta, 30 % Manabí, >= 10 % turismo, 4 meses)
    montoTransferibleCanonArt6 ⟨1000000⟩ = ⟨700000⟩ ∧
    montoTransferibleCanonArt6 ⟨1000000⟩ ≠ ⟨699900⟩ ∧
    montoTransferibleCanonArt6 ⟨1000000⟩ ≠ ⟨700100⟩ ∧
    montoGADMantaCanonArt6 ⟨1000000⟩ = ⟨490000⟩ ∧
    montoGADMantaCanonArt6 ⟨1000000⟩ ≠ ⟨489930⟩ ∧
    montoGADMantaCanonArt6 ⟨1000000⟩ ≠ ⟨490070⟩ ∧
    montoGADManabiCanonArt6 ⟨1000000⟩ = ⟨210000⟩ ∧
    montoGADManabiCanonArt6 ⟨1000000⟩ ≠ ⟨209930⟩ ∧
    montoGADManabiCanonArt6 ⟨1000000⟩ ≠ ⟨210070⟩ ∧
    cumplimientoDestinoCanonArt6 ⟨999⟩ ⟨4⟩ false = false ∧
    cumplimientoDestinoCanonArt6 ⟨1000⟩ ⟨4⟩ false = true ∧
    cumplimientoDestinoCanonArt6 ⟨1001⟩ ⟨4⟩ false = true ∧
    cumplimientoDestinoCanonArt6 ⟨1000⟩ ⟨3⟩ false = false ∧
    cumplimientoDestinoCanonArt6 ⟨1000⟩ ⟨5⟩ false = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DesarrolloDelPuertoDeManta
