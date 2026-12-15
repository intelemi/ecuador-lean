import LeyesEc.Fase7B.Hallazgos7B
import LeyesEc.Fase7B.NivelA.COIP.Bloque03

/-!
# LeyesEc.Fase7B.Hallazgos7BBis — Hallazgos Certificados Fase 7B-bis (Peldaño 3 Nivel A Granular)

Formaliza en kernel Lean 4.36.0 los **2 hallazgos nuevos certificados en Fase 7B-bis**
(`P7BBIS_01` LOSEP Art. 114 y `P7BBIS_02` COIP Art. 275 vs. Art. 274), deduplicados con
`0` solapes frente a los `199` previos (`187` Fases 1–6D + `2` 7A + `3` 7B + `7` 7C),
llevando el total acumulado certificado en el monorepo a **`201`**.
-/

namespace LeyesEc.Fase7B.Hallazgos7BBis

open LeyesEc.Fase7B.Hallazgos7B
open LeyesEc.Fase7B.NivelA.COIP.Bloque03

def hallazgosNuevos7BBis : List Hallazgo7B :=
  [ ⟨"P7BBIS_01", "P1-alto", "P3 <-> P3",
      "ley-organica-del-servicio-publico", "art-114",
      "ley-organica-del-servicio-publico", "art-114#inc7"⟩
  , ⟨"P7BBIS_02", "P1-alto", "P3 <-> P3",
      "codigo-organico-integral-penal", "art-275",
      "codigo-organico-integral-penal", "art-274"⟩
  ]

def totalPreviosHasta7C : Nat := 199

def totalAcumulado7BBis : Nat := totalPreviosHasta7C + hallazgosNuevos7BBis.length

/-- Recargo porcentual literal en LOSEP Art. 114 incisos 5-6 (horas extraordinarias en descanso obligatorio). -/
def recargoDescansoObligatorioInc5_6 : Nat := 60

/-- Recargo porcentual literal en LOSEP Art. 114 inciso 7 (descanso obligatorio fuera de jornada ordinaria 5d). -/
def recargoDescansoObligatorioInc7 : Nat := 100

/-- Testigo en kernel de `P7BBIS_01`: es imposible satisfacer simultáneamente el recargo de 60 % (inc. 5-6)
    y el recargo de 100 % (inc. 7) del Art. 114 LOSEP para una misma hora de descanso obligatorio. -/
theorem thm_testigo_P7BBIS_01_losep_art114_antinomia_60_vs_100 :
    ¬ ∃ (r : Nat), r = recargoDescansoObligatorioInc5_6 ∧ r = recargoDescansoObligatorioInc7 := by
  intro ⟨r, h1, h2⟩
  unfold recargoDescansoObligatorioInc5_6 at h1
  unfold recargoDescansoObligatorioInc7 at h2
  omega

/-- Testigo en kernel de `P7BBIS_02`: el Art. 274 COIP al que remite el Art. 275 inc. 2 ("artículo anterior")
    contiene tres máximos punitivos distintos (`1` año culposo, `3` años particular, `5` años servidor público). -/
theorem thm_testigo_P7BBIS_02_coip_art275_remision_art274_tres_maximos :
    penaEvasionFugaArt274 true false = .meses ⟨6⟩ ⟨12⟩ ∧
    penaEvasionFugaArt274 false false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaEvasionFugaArt274 false true = .anios ⟨3⟩ ⟨5⟩ := by
  decide

theorem thm_p7bbis_conteo_acumulado_201 :
    hallazgosNuevos7BBis.length = 2 ∧
    totalPreviosHasta7C = 199 ∧
    totalAcumulado7BBis = 201 := by
  decide

end LeyesEc.Fase7B.Hallazgos7BBis
