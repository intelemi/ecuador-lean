import LeyesEc.Fase7B.Comun
import LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E

/-!
# LeyesEc.Fase7B.CcModuladas — Precedencia Contextual Bitemporal de Sentencias CC Moduladas

`tier`: `artesanal-neon`.
Formaliza en Lean 4.36.0 puro (sin Mathlib, 0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa externa) el motor
de precedencia contextual bitemporal (`tiempo_validez` y `tiempo_conocimiento`) de sentencias
vinculantes de la Corte Constitucional del Ecuador (Art. 436 CRE + Arts. 95–96 LOGJCC) con
efectos **diferidos**, **sustitutivos/aditivos** o de **interpretación conforme**, verificando
los 3 precedentes obligatorios reales:

1. **Sentencia `61-21-IN/23`** (15-11-2023; notificación `2023-12-01`; plazo diferido 6 meses hasta
   `2024-06-01`): inconstitucionalidad con **efectos diferidos** sobre tasas de peaje DMQ fijadas
   por resolución administrativa (Art. 301 CRE — reserva de ley/ordenanza tributaria).
2. **Sentencia `10-18-CN/19`** (12-06-2019; R.O. Ed. Const. N.° 96, `2019-07-08`): inconstitucionalidad
   **sustitutiva/aditiva** del Art. 81 Código Civil y Art. 52 LOGIDC (matrimonio igualitario)
   en recepción directa de OC-24/17 Corte IDH.
3. **Sentencia `11-18-CN/19`** (12-06-2019; R.O. Ed. Const. N.° 96, `2019-07-08`): **interpretación
   conforme / sistemática** del Art. 67 CRE en armonía con OC-24/17 Corte IDH y Art. 424 inc. 2 CRE
   con eficacia directa inmediata sin necesidad de reforma constitucional previa.
-/

namespace LeyesEc.Fase7B.CcModuladas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B
open LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E

/-- Modalidad de modulación temporal/normativa dispuesta por la Corte Constitucional (Art. 95 LOGJCC). -/
inductive ModalidadModulacionCC where
  | efectoDiferido (fechaInicioEfectoDefinitivoYMD : Nat)
  | inconstitucionalidadSustitutivaInmediata
  | interpretacionConformeVinculante
  deriving DecidableEq, Repr, BEq

/-- Estado jurídico exacto de la norma objeto en un punto bitemporal `(fVal, fCon)`. -/
inductive EstadoNormaBajoCC where
  | vigenteSinModulacionCC
  | inconstitucionalConEficaciaDiferidaProvisional
  | expulsadaPorInconstitucionalidad
  | vigenteConTenorSustituidoCC
  | vigenteConInterpretacionConformeCC
  deriving DecidableEq, Repr, BEq

structure SentenciaCCModulada where
  numero : String
  normaAfectada : String
  articuloAfectado : String
  fechaDecisionYMD : Nat
  fechaPublicacionONotifYMD : Nat
  modalidad : ModalidadModulacionCC
  fundamentoConstitucional : String
  vinculoCapa2E : Option String
  deriving DecidableEq, Repr, BEq

/-- Motor bitemporal de precedencia contextual de sentencias moduladas de la CC:
    - Si `fCon < fechaPublicacionONotifYMD`: en ese instante de conocimiento el fallo aún no
      era conocido/publicado en el ordenamiento → estado previo `.vigenteSinModulacionCC`.
    - Si `fVal < fechaPublicacionONotifYMD`: el hecho juzgado es anterior a la entrada en vigor
      de la sentencia (regla general de efectos hacia el futuro, Art. 95 LOGJCC) → `.vigenteSinModulacionCC`.
    - Si `fCon ≥ fechaPublicacionONotifYMD` y `fVal ≥ fechaPublicacionONotifYMD`:
      * `efectoDiferido tExp`: mientras `fVal < tExp` mantiene eficacia provisional diferida;
        cuando `fVal ≥ tExp` queda expulsada definitivamente.
      * `inconstitucionalidadSustitutivaInmediata`: rige de inmediato el tenor sustituido por la CC.
      * `interpretacionConformeVinculante`: rige de inmediato la interpretación conforme vinculante. -/
def evaluarPrecedenciaBitemporalCC (s : SentenciaCCModulada) (fVal fCon : Nat) : EstadoNormaBajoCC :=
  if fCon < s.fechaPublicacionONotifYMD || fVal < s.fechaPublicacionONotifYMD then
    .vigenteSinModulacionCC
  else
    match s.modalidad with
    | .efectoDiferido tExp =>
      if fVal < tExp then .inconstitucionalConEficaciaDiferidaProvisional
      else .expulsadaPorInconstitucionalidad
    | .inconstitucionalidadSustitutivaInmediata =>
      .vigenteConTenorSustituidoCC
    | .interpretacionConformeVinculante =>
      .vigenteConInterpretacionConformeCC

-- ============================================================================
-- Los 3 precedentes reales obligatorios de la Corte Constitucional
-- ============================================================================

def sentencia_61_21_IN_23 : SentenciaCCModulada :=
  { numero := "61-21-IN/23"
  , normaAfectada := "codigo-municipal-dmq"
  , articuloAfectado := "arts-1675-1682-1689"
  , fechaDecisionYMD := 20231115
  , fechaPublicacionONotifYMD := 20231201
  , modalidad := .efectoDiferido 20240601
  , fundamentoConstitucional := "Art. 301 CRE (reserva de ley/ordenanza tributaria; tarifa de peaje no delegable a resolución administrativa)"
  , vinculoCapa2E := none
  }

def sentencia_10_18_CN_19 : SentenciaCCModulada :=
  { numero := "10-18-CN/19"
  , normaAfectada := "codigo-civil-y-logidc"
  , articuloAfectado := "art-81-cc-y-art-52-logidc"
  , fechaDecisionYMD := 20190612
  , fechaPublicacionONotifYMD := 20190708
  , modalidad := .inconstitucionalidadSustitutivaInmediata
  , fundamentoConstitucional := "Arts. 11 num. 2, 66 num. 4 y 424 inc. 2 CRE + OC-24/17 Corte IDH"
  , vinculoCapa2E := some "corte-idh-oc-24-17"
  }

def sentencia_11_18_CN_19 : SentenciaCCModulada :=
  { numero := "11-18-CN/19"
  , normaAfectada := "constitucion-de-la-republica-del-ecuador"
  , articuloAfectado := "art-67"
  , fechaDecisionYMD := 20190612
  , fechaPublicacionONotifYMD := 20190708
  , modalidad := .interpretacionConformeVinculante
  , fundamentoConstitucional := "Art. 67 CRE interpretado sistemáticamente con Art. 424 inc. 2 CRE y OC-24/17 Corte IDH"
  , vinculoCapa2E := some "corte-idh-oc-24-17"
  }

def catalogoSentenciasCCModuladas : List SentenciaCCModulada :=
  [ sentencia_61_21_IN_23
  , sentencia_10_18_CN_19
  , sentencia_11_18_CN_19
  ]

/-- Evalúa si el cobro de una tasa de peaje fijada solo por resolución administrativa del Alcalde
    tiene cobertura jurídica transitoria o carece de eficacia bajo `61-21-IN/23`. -/
def peajePorResolucionAdministrativaValido61_21 (fVal fCon : Nat) (reemplazadoPorOrdenanza : Bool) : Bool :=
  if reemplazadoPorOrdenanza then true
  else
    match evaluarPrecedenciaBitemporalCC sentencia_61_21_IN_23 fVal fCon with
    | .vigenteSinModulacionCC => true
    | .inconstitucionalConEficaciaDiferidaProvisional => true
    | .expulsadaPorInconstitucionalidad => false
    | _ => false

/-- Evalúa si el Registro Civil debe inscribir un matrimonio entre personas del mismo sexo
    bajo el efecto conjunto vinculante de `10-18-CN/19` y `11-18-CN/19` (sin exigir reforma previa). -/
def matrimonioIgualitarioExigibleRegistroCivil (fVal fCon : Nat) (huboReformaConstitucionalPrevia : Bool) : Bool :=
  let _ := huboReformaConstitucionalPrevia
  let e10 := evaluarPrecedenciaBitemporalCC sentencia_10_18_CN_19 fVal fCon
  let e11 := evaluarPrecedenciaBitemporalCC sentencia_11_18_CN_19 fVal fCon
  e10 == .vigenteConTenorSustituidoCC && e11 == .vigenteConInterpretacionConformeCC

-- ============================================================================
-- Teoremas kernel de precedencia contextual bitemporal
-- ============================================================================

theorem thm_61_21_IN_23_ventana_diferida_y_expulsion_exacta :
    -- Antes de notificación (30-11-2023): sin modulación aún
    evaluarPrecedenciaBitemporalCC sentencia_61_21_IN_23 20231130 20261215 = .vigenteSinModulacionCC ∧
    -- Durante ventana diferida de 6 meses (01-12-2023 a 31-05-2024): eficacia diferida provisional
    evaluarPrecedenciaBitemporalCC sentencia_61_21_IN_23 20231201 20261215 = .inconstitucionalConEficaciaDiferidaProvisional ∧
    evaluarPrecedenciaBitemporalCC sentencia_61_21_IN_23 20240531 20261215 = .inconstitucionalConEficaciaDiferidaProvisional ∧
    peajePorResolucionAdministrativaValido61_21 20240531 20261215 false = true ∧
    -- Desde el 01-06-2024: expulsión definitiva sin ordenanza sustitutiva
    evaluarPrecedenciaBitemporalCC sentencia_61_21_IN_23 20240601 20261215 = .expulsadaPorInconstitucionalidad ∧
    peajePorResolucionAdministrativaValido61_21 20240601 20261215 false = false ∧
    -- Con ordenanza del Concejo Metropolitano sí cumple Art. 301 CRE
    peajePorResolucionAdministrativaValido61_21 20240601 20261215 true = true := by
  decide

theorem thm_61_21_IN_23_expulsion_universal_post_plazo :
    ∀ (fVal fCon : Nat),
      fVal ≥ 20240601 →
      fCon ≥ 20231201 →
      peajePorResolucionAdministrativaValido61_21 fVal fCon false = false := by
  intro fVal fCon hv hc
  unfold peajePorResolucionAdministrativaValido61_21 evaluarPrecedenciaBitemporalCC sentencia_61_21_IN_23
  dsimp
  have h1 : ¬(fCon < 20231201) := by omega
  have h2 : ¬(fVal < 20231201) := by omega
  have h3 : ¬(fVal < 20240601) := by omega
  simp [h1, h2, h3]

theorem thm_10_18_y_11_18_CN_19_eficacia_directa_desde_RO_20190708 :
    ∀ (fVal fCon : Nat) (reformaPrevia : Bool),
      fVal ≥ 20190708 →
      fCon ≥ 20190708 →
      matrimonioIgualitarioExigibleRegistroCivil fVal fCon reformaPrevia = true := by
  intro fVal fCon reformaPrevia hv hc
  unfold matrimonioIgualitarioExigibleRegistroCivil evaluarPrecedenciaBitemporalCC
    sentencia_10_18_CN_19 sentencia_11_18_CN_19
  dsimp
  have h1 : ¬(fCon < 20190708) := by omega
  have h2 : ¬(fVal < 20190708) := by omega
  simp [h1, h2]
  decide

theorem thm_10_18_y_11_18_CN_19_bitemporal_conocimiento_previo :
    -- Al 07-07-2019 (víspera de R.O. Ed. Const. 96), el fallo aún no surtía efecto erga omnes
    matrimonioIgualitarioExigibleRegistroCivil 20190707 20261215 false = false ∧
    matrimonioIgualitarioExigibleRegistroCivil 20190708 20190707 false = false ∧
    -- Desde el 08-07-2019 rige de inmediato sin requerir reforma constitucional
    matrimonioIgualitarioExigibleRegistroCivil 20190708 20190708 false = true := by
  decide

theorem thm_vinculos_cc_a_capa_interpretativa_2E_validos :
    let ids2E := catalogoCapaInterpretativa2E.map (·.id)
    catalogoSentenciasCCModuladas.all (fun s =>
      match s.vinculoCapa2E with
      | none => true
      | some cid => ids2E.contains cid) = true := by
  decide

end LeyesEc.Fase7B.CcModuladas
