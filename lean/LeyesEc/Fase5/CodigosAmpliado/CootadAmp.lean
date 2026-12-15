-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.CootadAmp — Ampliación profunda COOTAD (26 anclas nuevas)

Modela capítulos ejecutables restantes del COOTAD (primer dictamen CCE 45d, estimación trienal de
ingresos con incrementos no negativos, prohibición de disminuir partidas en suplementos, topes y
prohibiciones expresas de remuneraciones y dietas del art. 358 por dignatario con disponibilidad
presupuestaria, requisitos reglados + avalúo L4 en expropiaciones, catastros bienales y prorrateo
global de repavimentación 40% + 60% = 100%), con 0 solape frente a A1–A6 (13) y 4C (23).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del COOTAD en Fase 5D. -/
def anclasNuevas5D_cootad : List (String × Nat) := [
  ("art-16", 15),
  ("art-78", 87),
  ("art-80", 89),
  ("art-193", 205),
  ("art-194", 206),
  ("art-195", 207),
  ("art-200", 218),
  ("art-218", 236),
  ("art-236", 254),
  ("art-250", 268),
  ("art-255", 273),
  ("art-259", 277),
  ("art-316", 337),
  ("art-317", 338),
  ("art-325", 346),
  ("art-335", 356),
  ("art-358", 379),
  ("art-424", 397),
  ("art-446", 421),
  ("art-447", 422),
  ("art-496", 474),
  ("art-505", 483),
  ("art-530", 509),
  ("art-577", 558),
  ("art-580", 561),
  ("art-581", 562)
]

/-- Art. 16, 78 y 80 COOTAD: primer dictamen de constitucionalidad del estatuto (≤ 45 días; vencido sin
    pronunciamiento → silencio favorable; no cubre la segunda revisión de 10 días para modificaciones). -/
def dictamenFavorablePorSilencioArt78COOTAD (diasTranscurridos : Nat) (emitioDictamen : Bool) : Bool :=
  !emitioDictamen && diasTranscurridos > 45

/-- Art. 236, 250 y 255 COOTAD: base de estimación de ingresos con promedio exacto `Q5D` de incrementos
    no negativos de los últimos 3 años + recaudación año anterior (variaciones negativas fuera de `Nat`). -/
def baseEstimacionIngresosArt236COOTAD (recAnterior inc1 inc2 inc3 : Nat) : Q5D :=
  { num := 3 * recAnterior + inc1 + inc2 + inc3, den := 3, denPos := by decide }

/-- Art. 259 COOTAD: comprueba únicamente la restricción negativa expresa de que un suplemento de
    crédito no disminuya partidas presupuestarias existentes. -/
def suplementoNoDisminuyePartidasArt259COOTAD (disminuyePartidasExistentes : Bool) : Bool :=
  !disminuyePartidasExistentes

/-- Dignatario GAD tipificado para remuneraciones y dietas bajo el art. 358 COOTAD. -/
inductive DignatarioArt358COOTAD where
  | legisladorGadGeneral
  | vocalParroquialRural
  | viceprefecto
  | alcaldeEnConsejoProvincial
  | presidenteParroquialEnConsejoProvincial
  deriving DecidableEq, Repr

/-- Art. 358 COOTAD: remuneración mensual respecto del ejecutivo sujeta irrestrictamente a
    disponibilidad de recursos (≤ 50 % legislador GAD, ≤ 40 % vocal parroquial rural, = 80 %
    viceprefecto y no inferior al funcionario mejor remunerado del gobierno provincial). -/
def remuneracionValidaArt358COOTAD
    (tipo : DignatarioArt358COOTAD) (remunDignatario remunEjecutivo : Nat)
    (disponibilidadRecursos noInferiorAFuncionarioMasAlto : Bool) : Eval5D Bool :=
  if remunEjecutivo = 0 then
    .entradaInvalida "remuneración del ejecutivo debe ser positiva"
  else if !disponibilidadRecursos then
    .determinado false
  else
    match tipo with
    | .legisladorGadGeneral => .determinado (remunDignatario * 100 ≤ remunEjecutivo * 50)
    | .vocalParroquialRural => .determinado (remunDignatario * 100 ≤ remunEjecutivo * 40)
    | .viceprefecto =>
        .determinado (remunDignatario * 100 = remunEjecutivo * 80 && noInferiorAFuncionarioMasAlto)
    | .alcaldeEnConsejoProvincial | .presidenteParroquialEnConsejoProvincial =>
        .indeterminadoL4 "alcaldes y presidentes parroquiales perciben la remuneración de su propio GAD (art. 358 COOTAD)"

/-- Art. 358 COOTAD: dietas mensuales sujetas a disponibilidad presupuestaria. Prohibición expresa
    de percibir dietas para viceprefectos y alcaldes/delegados en consejo provincial; topes ≤ 50 %
    remuneración mensual propia (general) y ≤ 10 % prefecto (presidentes parroquiales). -/
def dietasMensualesValidasArt358COOTAD
    (tipo : DignatarioArt358COOTAD) (dietasMensuales baseMensual : Nat) (disponibilidadRecursos : Bool) : Bool :=
  if !disponibilidadRecursos then
    false
  else
    match tipo with
    | .viceprefecto | .alcaldeEnConsejoProvincial => dietasMensuales = 0
    | .presidenteParroquialEnConsejoProvincial => dietasMensuales * 100 ≤ baseMensual * 10
    | .legisladorGadGeneral | .vocalParroquialRural => dietasMensuales * 100 ≤ baseMensual * 50

/-- Art. 496 y 505 COOTAD: actualización catastral obligatoria cada bienio (≤ 2 años). -/
def catastroActualizadoArt496COOTAD (aniosDesdeUltimaActualizacion : Nat) : Bool :=
  aniosDesdeUltimaActualizacion ≤ 2

/-- Art. 577, 580 y 581 COOTAD: distribución porcentual global de repavimentación urbana (40 % frente
    + 60 % avalúo = 100 %; sin perjuicio de reglas específicas de prorrateo para esquinas/varios frentes). -/
def repartoRepavimentacionArt580COOTAD : List Nat := [40, 60]

/-- Art. 193–195, 200, 218, 316–317, 325, 335, 424, 446–447 y 530 COOTAD: valida requisitos reglados
    de la declaratoria expropiatoria (motivación, individualización, fines de destino e informes/
    certificaciones) y se abstiene en `.indeterminadoL4` sobre el avalúo técnico de justa indemnización. -/
def evaluarExpropiacionArt446_447COOTAD
    (tieneDeclaratoriaMotivada tieneIndividualizacion constanFinesDestino adjuntaInformesYCertificaciones : Bool) : Eval5D Bool :=
  if !tieneDeclaratoriaMotivada || !tieneIndividualizacion || !constanFinesDestino || !adjuntaInformesYCertificaciones then
    .determinado false
  else
    .indeterminadoL4 "justa valoración e indemnización expropiatoria dependen de avalúo técnico catastral (arts. 446–447 COOTAD)"

/-- Teorema universal: la suma de porcentajes globales de repavimentación art. 580 es exactamente 100 %. -/
theorem f5d_cootad_art580_reparto_exacto_100 :
    repartoRepavimentacionArt580COOTAD.foldl (· + ·) 0 = 100 := by
  decide +kernel

/-- Teorema universal: si un vocal parroquial rural supera el 40 % del ejecutivo (> 40 %), siempre incumple el art. 358 COOTAD. -/
theorem f5d_cootad_art358_vocal_parroquial_techo_40 :
    ∀ (rem ej : Nat) (disp nf : Bool), ej > 0 → rem * 100 > ej * 40 →
      remuneracionValidaArt358COOTAD .vocalParroquialRural rem ej disp nf = .determinado false := by
  intro rem ej disp nf hej hgt
  unfold remuneracionValidaArt358COOTAD
  have hne : ej ≠ 0 := Nat.ne_of_gt hej
  have hnot : ¬(rem * 100 ≤ ej * 40) := Nat.not_le.mpr hgt
  cases disp <;> simp [hne, hnot]

/-- Teorema universal: viceprefectos y alcaldes en consejo provincial nunca pueden percibir dietas positivas (art. 358 COOTAD). -/
theorem f5d_cootad_art358_prohibicion_dietas_viceprefecto_alcalde :
    ∀ (d base : Nat) (disp : Bool), d > 0 →
      dietasMensualesValidasArt358COOTAD .viceprefecto d base disp = false ∧
      dietasMensualesValidasArt358COOTAD .alcaldeEnConsejoProvincial d base disp = false := by
  intro d base disp hd
  have hne : d ≠ 0 := Nat.ne_of_gt hd
  unfold dietasMensualesValidasArt358COOTAD
  cases disp <;> simp [hne]

/-- Fronteras COOTAD ampliadas (arts. 78, 236, 259, 358, 446–447, 496, 580). -/
theorem f5d_cootad_fronteras_ampliadas :
    dictamenFavorablePorSilencioArt78COOTAD 45 false = false ∧
    dictamenFavorablePorSilencioArt78COOTAD 46 false = true ∧
    Q5D.equiv (baseEstimacionIngresosArt236COOTAD 100 3 6 9) { num := 106, den := 1 } = true ∧
    suplementoNoDisminuyePartidasArt259COOTAD false = true ∧
    suplementoNoDisminuyePartidasArt259COOTAD true = false ∧
    remuneracionValidaArt358COOTAD .legisladorGadGeneral 2500 5000 true true = .determinado true ∧
    remuneracionValidaArt358COOTAD .legisladorGadGeneral 2500 5000 false true = .determinado false ∧
    remuneracionValidaArt358COOTAD .vocalParroquialRural 2000 5000 true true = .determinado true ∧
    remuneracionValidaArt358COOTAD .viceprefecto 4000 5000 true true = .determinado true ∧
    remuneracionValidaArt358COOTAD .viceprefecto 4000 5000 true false = .determinado false ∧
    dietasMensualesValidasArt358COOTAD .presidenteParroquialEnConsejoProvincial 500 5000 true = true ∧
    dietasMensualesValidasArt358COOTAD .presidenteParroquialEnConsejoProvincial 501 5000 true = false ∧
    dietasMensualesValidasArt358COOTAD .viceprefecto 1 5000 true = false ∧
    dietasMensualesValidasArt358COOTAD .alcaldeEnConsejoProvincial 1 5000 true = false ∧
    catastroActualizadoArt496COOTAD 2 = true ∧
    catastroActualizadoArt496COOTAD 3 = false ∧
    evaluarExpropiacionArt446_447COOTAD true true false true = .determinado false ∧
    evaluarExpropiacionArt446_447COOTAD true true true true =
      .indeterminadoL4 "justa valoración e indemnización expropiatoria dependen de avalúo técnico catastral (arts. 446–447 COOTAD)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del COOTAD son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_cootad_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_cootad.length = 26 ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» anclasNuevas5D_cootad = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_cootad.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cootad.map Prod.fst) anclasPreviasA1A6_cootad = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cootad.map Prod.fst) (anclasNuevas_cootad.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
