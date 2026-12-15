import LeyesEc.Fase7.Hallazgos7A
import LeyesEc.Fase7B.Peldano2.ComunidadAndina2C
import LeyesEc.Fase7B.NivelA.CodigoDemocracia
import LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes
import LeyesEc.Fase7B.CcModuladas

/-!
# LeyesEc.Fase7B.Hallazgos7B — Hallazgos Certificados Inter-Peldaño (Fase 7B)

Formaliza en kernel Lean 4.36.0 los **3 hallazgos nuevos certificados en Fase 7B**
(`P7B_01`, `P7B_02`, `P7B_03`), deduplicados con `0` solapes frente a los `189` previos
(`187` base + `CN7_01` + `IN7_01`), llevando el acumulado verificado en modelo formal a **`192`**.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7B.Hallazgos7B

open LeyesEc.Fase7.Hallazgos
open LeyesEc.Fase7B.Peldano2.ComunidadAndina2C
open LeyesEc.Fase7B.NivelA.CodigoDemocracia
open LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes

structure Hallazgo7B where
  id : String
  severidad : String
  crucePeldanos : String
  normaA : String
  articuloA : String
  normaB : String
  articuloB : String
  deriving DecidableEq, Repr, BEq

def hallazgosNuevos7B : List Hallazgo7B :=
  [ ⟨"P7B_01", "P1-alto", "P1 <-> P3",
      "constitucion-de-la-republica-del-ecuador", "art-118",
      "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-150"⟩
  , ⟨"P7B_02", "P1-alto", "P3 <-> P3",
      "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-4",
      "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-8"⟩
  , ⟨"P7B_03", "P1-alto", "P2 <-> P3/P4",
      "can-decision-578-doble-tributacion", "art-3",
      "ley-de-regimen-tributario-interno", "art-2"⟩
  ]

def totalAcumulado7B : Nat := totalAcumulado7A + hallazgosNuevos7B.length

theorem thm_p7b_conteo_acumulado_192 :
    hallazgosNuevos7B.length = 3 ∧
    totalAcumulado7A = 189 ∧
    totalAcumulado7B = 192 := by
  decide

/-- Testigo formal en kernel de `P7B_01`: divergencia exacta de `+2` escaños (`128/149` vs `130/151`). -/
theorem thm_testigo_P7B_01_escanos_128_vs_130_151 :
    totalProvincialesLiteralCRE118 = 128 ∧
    totalProvincialesCNE2025ConDMQ = 130 ∧
    totalAsambleaCNE2025ConDMQ = 151 ∧
    totalProvincialesCNE2025ConDMQ - totalProvincialesLiteralCRE118 = 2 := by
  decide

/-- Testigo formal en kernel de `P7B_02`: intereses judiciales Art. 8 MYPES devengan >= 30d antes de mora Art. 4/5. -/
theorem thm_testigo_P7B_02_intereses_pre_mora_mypes :
    ∀ (a : Anios) (r t f doc : Dias),
      f.valor ≤ r.valor →
      f.valor ≤ t.valor →
      (diaInicioInteresesArt8 f doc).valor + 30 ≤
      (diaVencimientoPrivadoArt4 a r t f).valor :=
  thm_contradiccion_intereses_art8_vs_art4_5

/-- Testigo formal en kernel de `P7B_03`: Decisión 578 CAN Art. 3 exonera en Ecuador rentas de fuente
    Colombia/Perú/Bolivia, desplazando el principio interno de renta mundial. -/
theorem thm_testigo_P7B_03_primacia_decision578_can :
    gravableEnPaisDomicilioD578 .colombia .ecuador false = false ∧
    gravableEnPaisDomicilioD578 .peru .ecuador false = false ∧
    gravableEnPaisDomicilioD578 .bolivia .ecuador false = false ∧
    resolverColisionCANvsInterna .leyOrdinaria true true = .aplicaDecisionCANDesplazaInterna := by
  decide

end LeyesEc.Fase7B.Hallazgos7B
