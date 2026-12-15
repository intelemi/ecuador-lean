-- Archivo generado automáticamente por scripts/generar_lean_contradicciones.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc | Z3: 5.5.0
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Contradicciones.Base
import LeyesEc.Corpus.C01
import LeyesEc.Corpus.C03
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C13

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Contradicciones
open LeyesEc LeyesEc.Corpus LeyesEc.Reglas

-- ============================================================================
-- Registros canónicos cuantitativos extraídos desde corpus/articulos/*.jsonl
-- ============================================================================

def h_CQ01 : HechoCuantitativo := {
  id      := "CQ01",
  slugA   := "ley-de-seguridad-social-de-las-fuerzas-armadas",
  artA    := "art-31",
  shaA    := "ba7a141f451a",
  slugB   := "ley-de-seguridad-social-de-las-fuerzas-armadas",
  artB    := "art-41",
  shaB    := "c3a18c9d04ba",
  cotaA   := { lo := some 60, hi := some 60, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-de-seguridad-social-de-las-fuerzas-armadas art-31: «El viudo o la viuda o el o la sobreviviente de la unión de hecho, reconocida legalmente, cuando sea único o única beneficiaria de la pensión de viudedad, percibirá el 60% de la ren»" },
  cotaB   := { lo := some 75, hi := some 75, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-de-seguridad-social-de-las-fuerzas-armadas art-41: «Cuando al fallecimiento del causante, el grupo familiar esté constituido por un derechohabiente, su pensión será igual al setenta y cinco por ciento (75%) de la pensión nominal de »" },
  pAceptA := 0,
  pPostA  := 0,
  pPagoB  := 0,
  coefA   := 0,
  coefB   := 0,
  tarifaA := 0,
  tarifaB := 0
}

def h_CQ02 : HechoCuantitativo := {
  id      := "CQ02",
  slugA   := "codigo-de-comercio",
  artA    := "art-726",
  shaA    := "dda8a80f4e79",
  slugB   := "codigo-organico-monetario-y-financiero",
  artB    := "libro-iii-ley-general-de-seguros-codific--art-42",
  shaB    := "66eb0b3f1616",
  cotaA   := { lo := some 0, hi := some 40, loEstricto := false, hiEstricto := false, excluye := false, fuente := "codigo-de-comercio art-726: «Una vez concluido el análisis, el asegurador aceptará o negará, motivando su decisión, de conformidad con la ley, en el plazo de treinta (30) días, contados a partir de la presenta»" },
  cotaB   := { lo := some 0, hi := some 30, loEstricto := false, hiEstricto := false, excluye := false, fuente := "codigo-organico-monetario-y-financiero libro-iii-ley-general-de-seguros-codific--art-42: «Las compañías de seguros y reaseguros tienen la obligación de pagar el seguro contratado o la parte correspondiente a la pérdida debidamente comprobada, según sea el caso, dentro d»" },
  pAceptA := 30,
  pPostA  := 10,
  pPagoB  := 30,
  coefA   := 0,
  coefB   := 0,
  tarifaA := 0,
  tarifaB := 0
}

def h_CQ03 : HechoCuantitativo := {
  id      := "CQ03",
  slugA   := "ley-de-companias",
  artA    := "art-457",
  shaA    := "99db9c403ab3",
  slugB   := "ley-de-companias",
  artB    := "art-460",
  shaB    := "320ae336334c",
  cotaA   := { lo := none, hi := some 12, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-de-companias art-457: «Las multas previstas en esta Ley podrán imponerse hasta por un monto de doce salarios mínimos vitales generales, de acuerdo con la gravedad de la infracción, a criterio del Superin»" },
  cotaB   := { lo := some 50, hi := some 50, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-de-companias art-460: «La compañía que proporcione deliberada y dolosamente información falsa, maliciosa o contraria a la presente ley, será sancionada por el Superintendente de Compañías con una multa d»" },
  pAceptA := 0,
  pPostA  := 0,
  pPagoB  := 0,
  coefA   := 12,
  coefB   := 50,
  tarifaA := 0,
  tarifaB := 0
}

def h_CQ04 : HechoCuantitativo := {
  id      := "CQ04",
  slugA   := "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico",
  artA    := "art-44",
  shaA    := "e16c8dcf0bc8",
  slugB   := "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico",
  artB    := "art-45",
  shaB    := "194065cacb68",
  cotaA   := { lo := some 3, hi := some 3, loEstricto := false, hiEstricto := false, excluye := false, fuente := "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico art-44: «La sanción pecuniaria menor es la imposición económica equivalente al cuatro por ciento (4%) de la remuneración mensual del servidor público por el cometimiento de una tercera falt»" },
  cotaB   := { lo := some 3, hi := none, loEstricto := false, hiEstricto := false, excluye := false, fuente := "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico art-45: «La sanción pecuniaria mayor es la imposición económica del ocho por ciento (8%) de la remuneración mensual, por el cometimiento de una falta grave; o por la reincidencia de tres o »" },
  pAceptA := 0,
  pPostA  := 0,
  pPagoB  := 0,
  coefA   := 0,
  coefB   := 0,
  tarifaA := 4,
  tarifaB := 8
}

def hechosCuantitativos : List HechoCuantitativo := [
  h_CQ01, h_CQ02, h_CQ03, h_CQ04
]

/-- Predicado cerrado sobre la tabla canónica `hechosCuantitativos`: no acepta listas externas. -/
def esCuantitativoCertificado
    (h : HechoCuantitativo)
    (nA : Norma) (idxA : Nat) (nB : Norma) (idxB : Nat) : Bool :=
  hechosCuantitativos.contains h &&
  decide (h.slugA = nA.slug) &&
  decide (h.slugB = nB.slug) &&
  unidadActivaEn nA idxA h.artA &&
  unidadActivaEn nB idxB h.artB

/-- CQ01 (discordancia_cuantitativa_condicionada): respaldo activo en `LeyesEc.Corpus` + tabla canónica
    + insatisfacibilidad directa sobre `[h_CQ01.cotaA, h_CQ01.cotaB]` (Z3 UNSAT). -/
theorem cert_CQ01 :
    esCuantitativoCertificado h_CQ01 «ley-de-seguridad-social-de-las-fuerzas-armadas» 30 «ley-de-seguridad-social-de-las-fuerzas-armadas» 40 = true
    ∧ ¬ ∃ v : Int, ∀ c ∈ [h_CQ01.cotaA, h_CQ01.cotaB], c.cumple v :=
  ⟨by decide +kernel, choca_sound [h_CQ01.cotaA, h_CQ01.cotaB] (by decide +kernel)⟩

/-- CQ02 (asimetria_temporal_delimitada): respaldo activo en `LeyesEc.Corpus` + tabla canónica
    + testigo temporal `(tAcept=30, tPago=35)` probado directamente sobre `h_CQ02.pAceptA/pPostA/pPagoB`. -/
theorem cert_CQ02 :
    esCuantitativoCertificado h_CQ02 «codigo-de-comercio» 734 «codigo-organico-monetario-y-financiero» 1074 = true
    ∧ (0 ≤ (30 : Int) ∧ (30 : Int) ≤ h_CQ02.pAceptA ∧ (30 : Int) ≤ (35 : Int)
       ∧ (35 : Int) ≤ (30 : Int) + h_CQ02.pPostA ∧ ¬ ((35 : Int) ≤ h_CQ02.pPagoB)) :=
  ⟨by decide +kernel, asimetriaSeguros_sound h_CQ02.pAceptA h_CQ02.pPostA h_CQ02.pPagoB 30 35 (by decide +kernel)⟩

/-- CQ03 (discordancia_techo_general_vs_especial): respaldo activo en `LeyesEc.Corpus` + tabla canónica
    + desigualdad universal `∀ 0 < smv ≤ sbu, h_CQ03.coefA * smv < h_CQ03.coefB * sbu`. -/
theorem cert_CQ03 :
    esCuantitativoCertificado h_CQ03 «ley-de-companias» 700 «ley-de-companias» 704 = true
    ∧ (∀ smv sbu : Int, 0 < smv → smv ≤ sbu → h_CQ03.coefA * smv < h_CQ03.coefB * sbu) := by
  refine ⟨by decide +kernel, ?_⟩
  dsimp [h_CQ03]
  intro smv sbu h1 h2; omega

/-- CQ04 (solapamiento_condicionado_a_reincidencia): respaldo activo en `LeyesEc.Corpus` + tabla canónica
    + solapamiento en `k = 3` con tarifas excluyentes sobre `h_CQ04.cotaA/cotaB/tarifaA/tarifaB`. -/
theorem cert_CQ04 :
    esCuantitativoCertificado h_CQ04 «codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico» 43 «codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico» 44 = true
    ∧ (h_CQ04.cotaA.cumple 3 ∧ h_CQ04.cotaB.cumple 3 ∧ h_CQ04.tarifaA ≠ h_CQ04.tarifaB) := by
  refine ⟨by decide +kernel, ?_⟩
  simp only [← Cota.cumpleB_iff]
  decide +kernel

/-- Balance cuantitativo: 4 hallazgos únicos en `hechosCuantitativos`. -/
theorem contradicciones_cuantitativas_total : hechosCuantitativos.length = 4 ∧ todosUnicos (hechosCuantitativos.map HechoCuantitativo.id) = true := by
  decide +kernel

end LeyesEc.Contradicciones
