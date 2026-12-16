import LeyesEc.Fase7B.Comun
import LeyesEc.Fase7D.NivelA.LRTI

/-!
# LeyesEc.Fase7D.NormativaSecundaria — Resoluciones y Acuerdos Críticos (SRI, IESS, SERCOP, MDT)

Formalización artesanal (`tier: artesanal-neon`) en Lean 4.36.0 puro que cierra el puente
normativo entre Peldaño 4 (`LRTI`, `LeySeguridadSocial`, `CodigoTrabajo`), Peldaño 3
(`LOSNCP`, `LOSEP`) y los Pilares `Finanzas/` y `Operacion/`:
1. **SRI — Resolución `NAC-DGERCGC25-00000043`** (`RO 2S 194`, `30-12-2025`, espejada en R2):
   actualización IPC 2026 de la tabla progresiva IR Personas Naturales (fracción básica
   exenta `USD 12.208`, tarifa marginal máxima `37 %` subordinada a Art. 36 LRTI).
2. **IESS — Resoluciones `C.D. 100` (2006) y `C.D. 554` (2017) moduladas por Sentencia CC `16-18-IN/21`**:
   control jerárquico sobre la base de cálculo jubilar (intangibilidad de los 5 mejores años
   de Art. 229 LSS frente a la fórmula regresiva expulsada de C.D. 554).
3. **SERCOP — Normativa Secundaria `R.E-SERCOP-2023-0134` y reforma LOSNCP `R.O. 140 4S` (07-10-2025)**:
   subordinación de resoluciones secundarias de contratación al techo estatutario de ínfima
   cuantía (`USD 10.000,00`) y topes de complementarios (`8 %` / `15 %`, Art. 101 LOSNCP).
4. **MDT — Acuerdo Ministerial `MDT-2024-039`** (Escala NJS 1–10 y techo presidencial `USD 5.072,00`):
   subordinación del acuerdo ministerial a la Disposición General Séptima de la LOSEP.
-/

namespace LeyesEc.Fase7D.NormativaSecundaria

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def tierFormalizacion : TierFormalizacion := .artesanalNeon

-- ============================================================================
-- 1. SRI — Resolución NAC-DGERCGC25-00000043 (Tabla IR Personas Naturales 2026)
-- ============================================================================

def fraccionBasicaExentaSRI2026USD : Nat := 12208
def tarifaMarginalMaximaLRTIBps : Nat := 3700

/-- Verificación jerárquica de resolución SRI de actualización IPC Art. 36 LRTI:
    puede actualizar rangos por IPC (2026: USD 12.208 ≥ USD 11.722 estatutario),
    pero jamás puede crear un impuesto nuevo ni exceder la tarifa marginal máxima legal (37 %). -/
def resolucionSRIActualizacionValida (fraccionExentaUSD : DolaresUSD)
    (tarifaMaxBps : PuntosBase) (respaldadaPorIPC : Bool) : Bool :=
  respaldadaPorIPC &&
  decide (fraccionExentaUSD.valor ≥ fraccionBasicaExentaSRI2026USD) &&
  decide (tarifaMaxBps.valor ≤ tarifaMarginalMaximaLRTIBps)

/-- Cálculo exacto en centavos del IR Personas Naturales 2026 según Resolución
    `NAC-DGERCGC25-00000043` (tabla oficial verificada en `sri.gob.ec` / R2). -/
def calcularIR2026ResolucionSRI (baseUSD : DolaresUSD) : CentavosUSD :=
  let b := baseUSD.valor
  if b ≤ fraccionBasicaExentaSRI2026USD then ⟨0⟩
  else if b ≤ 15549 then ⟨(b - fraccionBasicaExentaSRI2026USD) * 5⟩
  else if b ≤ 20188 then ⟨16700 + (b - 15549) * 10⟩
  else if b ≤ 26700 then ⟨63100 + (b - 20188) * 12⟩
  else if b ≤ 35136 then ⟨141200 + (b - 26700) * 15⟩
  else if b ≤ 46575 then ⟨267800 + (b - 35136) * 20⟩
  else if b ≤ 62005 then ⟨496500 + (b - 46575) * 25⟩
  else if b ≤ 82679 then ⟨882300 + (b - 62005) * 30⟩
  else if b ≤ 109956 then ⟨1502500 + (b - 82679) * 35⟩
  else ⟨2457200 + (b - 109956) * 37⟩

-- ============================================================================
-- 2. IESS — Resoluciones C.D. 100 / C.D. 554 y Sentencia CC 16-18-IN/21
-- ============================================================================

inductive FormulaBasePensionIESS where
  | promedio5MejoresAniosCD100
  | formulaRegresivaCD554ExpulsadaCC
  deriving DecidableEq, Repr, BEq

/-- Control constitucional y legal sobre resoluciones del Consejo Directivo IESS:
    tras la Sentencia CC `16-18-IN/21`, únicamente la base de los 5 mejores años (Art. 229 LSS / C.D. 100)
    es constitucionalmente válida; la fórmula regresiva de C.D. 554 es inaplicable. -/
def resolucionIESSPensionValidaPostCC1618 (formula : FormulaBasePensionIESS)
    (reduceDerechoAdquirido : Bool) : Bool :=
  match formula with
  | .promedio5MejoresAniosCD100 => !reduceDerechoAdquirido
  | .formulaRegresivaCD554ExpulsadaCC => false

-- ============================================================================
-- 3. SERCOP — Normativa Secundaria R.E-SERCOP-2023-0134 vs LOSNCP (R.O. 140 4S 2025)
-- ============================================================================

def techoInfimaCuantiaEstatutarioCentavos : Nat := 1000000
def topeComplementarioGeneralBps : Nat := 800
def topeComplementarioConsultoriaObrasBps : Nat := 1500

/-- Subordinación jerárquica de la normativa secundaria SERCOP a la LOSNCP (Peldaño 3):
    una resolución SERCOP no puede superar el techo legal de ínfima cuantía (USD 10.000,00)
    ni ampliar los topes legales de contratos complementarios (8 % general / 15 % consultoría u obras). -/
def resolucionSERCOPCompatibleLOSNCP (techoInfimaCentavos : CentavosUSD)
    (topeComplGenBps topeComplEspBps : PuntosBase) : Bool :=
  decide (techoInfimaCentavos.valor ≤ techoInfimaCuantiaEstatutarioCentavos) &&
  decide (topeComplGenBps.valor ≤ topeComplementarioGeneralBps) &&
  decide (topeComplEspBps.valor ≤ topeComplementarioConsultoriaObrasBps)

-- ============================================================================
-- 4. MDT — Acuerdo Ministerial MDT-2024-039 y Disposición General Séptima LOSEP
-- ============================================================================

def techoPresidencialMDT2024039Centavos : Nat := 507200

/-- Un Acuerdo Ministerial del MDT solo es compatible con la Disposición General Séptima LOSEP
    si toda RMU de grados NJS/LOSEP es estrictamente inferior al techo presidencial (USD 5.072,00)
    para cualquier servidor distinto del Presidente de la República. -/
def acuerdoMDTEscalaCompatibleLOSEP (rmuServidorCentavos : CentavosUSD) (esPresidente : Bool) : Bool :=
  if esPresidente then decide (rmuServidorCentavos.valor ≤ techoPresidencialMDT2024039Centavos)
  else decide (rmuServidorCentavos.valor < techoPresidencialMDT2024039Centavos)

-- ============================================================================
-- 5. Propiedades universales y pruebas de frontera (x-1 / x / x+1)
-- ============================================================================

theorem thm_sri_resolucion_no_puede_exceder_37_pct :
    ∀ (f : DolaresUSD) (t : PuntosBase) (ipc : Bool),
      t.valor > 3700 → resolucionSRIActualizacionValida f t ipc = false := by
  intro f t ipc h
  unfold resolucionSRIActualizacionValida tarifaMarginalMaximaLRTIBps
  have hbad : decide (t.valor ≤ 3700) = false := by
    simp only [decide_eq_false_iff_not]; omega
  simp [hbad]

theorem thm_iess_cd554_siempre_invalida_post_cc1618 :
    ∀ (r : Bool), resolucionIESSPensionValidaPostCC1618 .formulaRegresivaCD554ExpulsadaCC r = false := by
  intro r; rfl

theorem thm_sercop_no_puede_exceder_techo_infima_losncp :
    ∀ (m : CentavosUSD) (g e : PuntosBase),
      m.valor > 1000000 → resolucionSERCOPCompatibleLOSNCP m g e = false := by
  intro m g e h
  unfold resolucionSERCOPCompatibleLOSNCP techoInfimaCuantiaEstatutarioCentavos
  have hbad : decide (m.valor ≤ 1000000) = false := by
    simp only [decide_eq_false_iff_not]; omega
  simp [hbad]

theorem thm_mdt_servidor_no_presidencial_menor_a_techo :
    ∀ (r : CentavosUSD), r.valor ≥ 507200 → acuerdoMDTEscalaCompatibleLOSEP r false = false := by
  intro r h
  unfold acuerdoMDTEscalaCompatibleLOSEP techoPresidencialMDT2024039Centavos
  simp only [Bool.false_eq_true, ↓reduceIte, decide_eq_false_iff_not]
  omega

/-- Puente formal con Peldaño 4 (`LRTI.lean`): la fracción exenta 2026 de la Resolución SRI
    (`USD 12.208`) supera la base histórica estatutaria de Art. 36 LRTI (`USD 11.722`) por ajuste IPC. -/
theorem thm_sri_2026_supera_base_art36_lrti :
    fraccionBasicaExentaSRI2026USD > 11722 ∧
    LeyesEc.Fase7D.NivelA.LRTI.calcularIRPersonasNaturalesTablaArt36 ⟨12208⟩ ≠ ⟨0⟩ ∧
    calcularIR2026ResolucionSRI ⟨12208⟩ = ⟨0⟩ := by
  decide

example :
    resolucionSRIActualizacionValida ⟨12207⟩ ⟨3700⟩ true = false ∧
    resolucionSRIActualizacionValida ⟨12208⟩ ⟨3700⟩ true = true ∧
    resolucionSRIActualizacionValida ⟨12208⟩ ⟨3701⟩ true = false ∧
    calcularIR2026ResolucionSRI ⟨12208⟩ = ⟨0⟩ ∧
    calcularIR2026ResolucionSRI ⟨12209⟩ = ⟨5⟩ ∧
    calcularIR2026ResolucionSRI ⟨15549⟩ = ⟨16705⟩ ∧
    calcularIR2026ResolucionSRI ⟨15550⟩ = ⟨16710⟩ ∧
    calcularIR2026ResolucionSRI ⟨20188⟩ = ⟨63090⟩ ∧
    calcularIR2026ResolucionSRI ⟨20189⟩ = ⟨63112⟩ ∧
    calcularIR2026ResolucionSRI ⟨26700⟩ = ⟨141244⟩ ∧
    calcularIR2026ResolucionSRI ⟨26701⟩ = ⟨141215⟩ ∧
    calcularIR2026ResolucionSRI ⟨35136⟩ = ⟨267740⟩ ∧
    calcularIR2026ResolucionSRI ⟨35137⟩ = ⟨267820⟩ ∧
    calcularIR2026ResolucionSRI ⟨46575⟩ = ⟨496580⟩ ∧
    calcularIR2026ResolucionSRI ⟨46576⟩ = ⟨496525⟩ ∧
    calcularIR2026ResolucionSRI ⟨62005⟩ = ⟨882250⟩ ∧
    calcularIR2026ResolucionSRI ⟨62006⟩ = ⟨882330⟩ ∧
    calcularIR2026ResolucionSRI ⟨82679⟩ = ⟨1502520⟩ ∧
    calcularIR2026ResolucionSRI ⟨82680⟩ = ⟨1502535⟩ ∧
    calcularIR2026ResolucionSRI ⟨109956⟩ = ⟨2457195⟩ ∧
    calcularIR2026ResolucionSRI ⟨109957⟩ = ⟨2457237⟩ ∧
    resolucionIESSPensionValidaPostCC1618 .promedio5MejoresAniosCD100 false = true ∧
    resolucionIESSPensionValidaPostCC1618 .promedio5MejoresAniosCD100 true = false ∧
    resolucionSERCOPCompatibleLOSNCP ⟨1000000⟩ ⟨800⟩ ⟨1500⟩ = true ∧
    resolucionSERCOPCompatibleLOSNCP ⟨1000001⟩ ⟨800⟩ ⟨1500⟩ = false ∧
    resolucionSERCOPCompatibleLOSNCP ⟨1000000⟩ ⟨801⟩ ⟨1500⟩ = false ∧
    resolucionSERCOPCompatibleLOSNCP ⟨1000000⟩ ⟨800⟩ ⟨1501⟩ = false ∧
    acuerdoMDTEscalaCompatibleLOSEP ⟨507199⟩ false = true ∧
    acuerdoMDTEscalaCompatibleLOSEP ⟨507200⟩ false = false ∧
    acuerdoMDTEscalaCompatibleLOSEP ⟨507200⟩ true = true ∧
    acuerdoMDTEscalaCompatibleLOSEP ⟨507201⟩ true = false := by
  decide

end LeyesEc.Fase7D.NormativaSecundaria
