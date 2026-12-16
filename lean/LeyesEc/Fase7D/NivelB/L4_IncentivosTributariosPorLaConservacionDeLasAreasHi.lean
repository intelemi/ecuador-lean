import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_IncentivosTributariosPorLaConservacionDeLasAreasHi

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Incentivos Tributarios por la Conservación de las Áreas Históricas de Quito**
(R.O. Segundo Suplemento 852, 29-12-1995; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-5`).
- Modela la deducción de hasta el 20 % anual del impuesto a la renta hasta por 5 años improrrogables (Art. 1),
  la exoneración del 100 % del impuesto predial urbano y adicionales por 5 años desde el año siguiente a la terminación (Art. 2),
  la exención de alcabalas mediante nota de crédito si se rehabilita dentro de los 2 años posteriores al traspaso (Art. 3),
  el financiamiento por el FONSAL bajo ordenanza municipal (Art. 4) y la vigencia y prevalencia especial desde el R.O. (Art. 5).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_IncentivosTributariosPorLaConservacionDeLasAreasHi

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19951229
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  ]

-- ============================================================================
-- 2. Tipos de dominio patrimonial y tributario del DMQ
-- ============================================================================

inductive TipoObraAreaHistorica where
  | rehabilitacion
  | restauracion
  | conservacionYMantenimiento
  | ampliacionFONSAL
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Deducción anual IR hasta 20 % (2000 bps) de inversión certificada por hasta 5 años improrrogables
def topeDeduccionAnualIR_BpsArt1 : PuntosBase := ⟨2000⟩ -- 20 %
def duracionMaximaDeduccionAniosArt1 : Anios := ⟨5⟩

def deduccionAnualIRPermitidaArt1
    (enAreaHistoricaDMQ autorizadaComisionAreasHistoricas obraConcluida certificadaMDMQ : Bool)
    (inversionCertificadaCentavos : CentavosUSD)
    (anioDeduccion : Anios) : CentavosUSD :=
  if enAreaHistoricaDMQ && autorizadaComisionAreasHistoricas &&
     obraConcluida && certificadaMDMQ &&
     decide (1 ≤ anioDeduccion.valor && anioDeduccion.valor ≤ duracionMaximaDeduccionAniosArt1.valor) then
    ⟨aplicarPuntosBase inversionCertificadaCentavos.valor topeDeduccionAnualIR_BpsArt1⟩
  else
    ⟨0⟩

-- Art. 2: Exoneración 100 % impuesto predial urbano por 5 años desde año siguiente al de terminación
def duracionExoneracionPredialAniosArt2 : Anios := ⟨5⟩

def exoneradoImpuestoPredialArt2
    (enAreaHistoricaDMQ autorizadaComisionAreasHistoricas : Bool)
    (anioTerminacionObra anioTributario : Nat) : Bool :=
  enAreaHistoricaDMQ &&
  autorizadaComisionAreasHistoricas &&
  decide (anioTerminacionObra < anioTributario) &&
  decide (anioTributario ≤ anioTerminacionObra + duracionExoneracionPredialAniosArt2.valor)

-- Art. 3: Exención de alcabalas si se rehabilita/restaura en los 2 años posteriores a la transferencia
def plazoRehabilitacionAlcabalasAniosArt3 : Anios := ⟨2⟩

def procedeNotaCreditoAlcabalasArt3
    (enAreaHistoricaDMQ obraConcluida : Bool)
    (aniosDesdeTransferencia : Anios) : Bool :=
  enAreaHistoricaDMQ &&
  obraConcluida &&
  decide (aniosDesdeTransferencia.valor ≤ plazoRehabilitacionAlcabalasAniosArt3.valor)

-- Art. 4: FONSAL puede financiar obras en áreas históricas del DMQ bajo ordenanza municipal
def fonsalPuedeFinanciarArt4
    (enAreaHistoricaDMQ cumpleOrdenanzaMDMQ : Bool) (_tipo : TipoObraAreaHistorica) : Bool :=
  enAreaHistoricaDMQ && cumpleOrdenanzaMDMQ

-- Art. 5: Vigencia desde publicación en R.O. y prevalencia especial
def leyVigenteYPrevalenteArt5 (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Deducción del IR de hasta 20 % anual de la inversión certificada por MDMQ hasta por un máximo improrrogable de 5 años."
    , funcionesAsociadas := ["topeDeduccionAnualIR_BpsArt1", "duracionMaximaDeduccionAniosArt1", "deduccionAnualIRPermitidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Exoneración del 100 % del impuesto predial urbano y adicionales durante 5 años desde el año siguiente a la terminación."
    , funcionesAsociadas := ["duracionExoneracionPredialAniosArt2", "exoneradoImpuestoPredialArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Exención del impuesto de alcabalas mediante nota de crédito MDMQ si se rehabilita o restaura en los 2 años posteriores."
    , funcionesAsociadas := ["plazoRehabilitacionAlcabalasAniosArt3", "procedeNotaCreditoAlcabalasArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Habilitación al FONSAL para financiar rehabilitación, restauración, ampliación, conservación y mantenimiento bajo ordenanza."
    , funcionesAsociadas := ["fonsalPuedeFinanciarArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde la publicación en el Registro Oficial y prevalencia especial sobre leyes generales y especiales opuestas."
    , funcionesAsociadas := ["leyVigenteYPrevalenteArt5"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_deduccion_ir_superando_5_anios_es_cero :
    ∀ (inv : CentavosUSD) (a : Anios),
      5 < a.valor →
      deduccionAnualIRPermitidaArt1 true true true true inv a = ⟨0⟩ := by
  intro inv a ha
  unfold deduccionAnualIRPermitidaArt1 duracionMaximaDeduccionAniosArt1
  have hn : ¬(a.valor ≤ 5) := Nat.not_le.mpr ha
  simp [hn]

theorem thm_exoneracion_predial_no_aplica_mismo_anio_terminacion :
    ∀ (t : Nat),
      exoneradoImpuestoPredialArt2 true true t t = false := by
  intro t
  unfold exoneradoImpuestoPredialArt2
  simp

theorem thm_alcabalas_fuera_de_2_anios_improcedente :
    ∀ (a : Anios),
      2 < a.valor →
      procedeNotaCreditoAlcabalasArt3 true true a = false := by
  intro a ha
  unfold procedeNotaCreditoAlcabalasArt3 plazoRehabilitacionAlcabalasAniosArt3
  have hn : ¬(a.valor ≤ 2) := Nat.not_le.mpr ha
  simp [hn]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Fronteras Art. 1: 20% = 2000 bps; años 0/1/5/6
    deduccionAnualIRPermitidaArt1 true true true true ⟨10000⟩ ⟨0⟩ = ⟨0⟩ ∧
    deduccionAnualIRPermitidaArt1 true true true true ⟨10000⟩ ⟨1⟩ = ⟨2000⟩ ∧
    deduccionAnualIRPermitidaArt1 true true true true ⟨10000⟩ ⟨4⟩ = ⟨2000⟩ ∧
    deduccionAnualIRPermitidaArt1 true true true true ⟨10000⟩ ⟨5⟩ = ⟨2000⟩ ∧
    deduccionAnualIRPermitidaArt1 true true true true ⟨10000⟩ ⟨6⟩ = ⟨0⟩ ∧
    -- Fronteras Art. 2: año terminación 2000 -> 2000 false, 2001..2005 true, 2006 false
    exoneradoImpuestoPredialArt2 true true 2000 2000 = false ∧
    exoneradoImpuestoPredialArt2 true true 2000 2001 = true ∧
    exoneradoImpuestoPredialArt2 true true 2000 2005 = true ∧
    exoneradoImpuestoPredialArt2 true true 2000 2006 = false ∧
    -- Fronteras Art. 3: años 1/2/3
    procedeNotaCreditoAlcabalasArt3 true true ⟨1⟩ = true ∧
    procedeNotaCreditoAlcabalasArt3 true true ⟨2⟩ = true ∧
    procedeNotaCreditoAlcabalasArt3 true true ⟨3⟩ = false ∧
    -- Art. 4 y 5
    fonsalPuedeFinanciarArt4 true true .ampliacionFONSAL = true ∧
    fonsalPuedeFinanciarArt4 true false .restauracion = false ∧
    leyVigenteYPrevalenteArt5 true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteYPrevalenteArt5 true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_IncentivosTributariosPorLaConservacionDeLasAreasHi
