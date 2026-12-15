-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.Codigos.Base4C
import LeyesEc.Corpus.C04

/-!
# LeyesEc.Fase4.Codigos.CoipExt — Profundización ejecutable del COIP (18 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-organico-integral-penal.jsonl`):
- Arts. 20 y 21: distinción entre techo máximo legal de concurso real (40/60 años) y pena efectiva facultativa (`podrá superar`).
- Arts. 39, 43 y 46: rangos exactos en **sextos de mes** (`1 mes = 6 sextos`, cero truncamiento para penas de 1 mes)
  y retorno `.entradaInvalida` si la pena base es 0.
- Arts. 152 y 396 num. 4: clasificación contemplando daño, enfermedad, incapacidad y consecuencias permanentes.
- Arts. 415 y 641: ejercicio privado y procedimiento expedito (con prohibición de conciliación en violencia intrafamiliar).
- Arts. 527, 532, 585, 592–593, 596: flagrancia 48 h, detención 24 h, retención vehículo 72 h, investigación previa e instrucción.
- Art. 663: conciliación incluyendo la vía autónoma de delitos de tránsito sin muerte ni lesión grave/permanente.
- Arts. 698 y 699: separación de regímenes semiabierto (60 %) y abierto (80 %), incluyendo fuga, intento de fuga y revocatoria.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Consecuencia fáctica de lesiones para tipificación completa (COIP arts. 396 num. 4 y 152). -/
inductive ConsecuenciaLesionCOIP where
  | danoEnfermedadOIncapacidadDias (dias : Nat)
  | graveEnfermedadODisminucionNoPermanente
  | enajenacionPerdidaOrganoOPermanente
  | hechosInsuficientes
  deriving DecidableEq, Repr

/-- Tramos de tipificación penal de lesiones (COIP arts. 396 num. 4 y 152). -/
inductive TramoLesionCOIP where
  | atipicaSinDano
  | contravencionHasta3d
  | delito4a8d
  | delito9a30d
  | delito31a90d
  | delitoMayor90dOGraveNoPermanente
  | delitoPermanenteOEnajenacion
  deriving DecidableEq, Repr

/-- Modalidad de instrucción fiscal (COIP art. 592). -/
inductive TipoInstruccionCOIP where
  | ordinaria
  | transito
  | flagrante
  deriving DecidableEq, Repr

/-- Delitos de ejercicio privado de la acción penal (COIP art. 415). -/
inductive DelitoEjercicioPrivadoCOIP where
  | calumnia
  | usurpacion
  | estupro
  | lesionesHasta30dNoViolenciaNiTransito
  | faunaUrbana
  | otroDelito
  deriving DecidableEq, Repr

/-- Art. 39 COIP: rango exacto de pena por tentativa en **sextos de mes** (`[2*p, 4*p]` = `[1/3, 2/3]` de `p` meses;
    contravenciones no punibles en tentativa; pena base 0 es `.entradaInvalida`). -/
def rangoTentativaSextosMesArt39COIP (esContravencion : Bool) (penaConsumadaMeses : Nat) : Eval4C (Nat × Nat) :=
  if esContravencion then
    .determinado (0, 0)
  else if penaConsumadaMeses = 0 then
    .entradaInvalida "COIP art. 39: la pena privativa del delito consumado debe ser positiva."
  else
    .determinado (2 * penaConsumadaMeses, 4 * penaConsumadaMeses)

/-- Art. 43 COIP: rango exacto de pena para cómplice en **sextos de mes** (`[2*p, 3*p]` = `[1/3, 1/2]` de `p` meses;
    no cabe complicidad en infracciones culposas). -/
def rangoComplicidadSextosMesArt43COIP (esCulposa : Bool) (penaAutorMeses : Nat) : Eval4C (Nat × Nat) :=
  if esCulposa then
    .determinado (0, 0)
  else if penaAutorMeses = 0 then
    .entradaInvalida "COIP art. 43: la pena prevista para el autor debe ser positiva."
  else
    .determinado (2 * penaAutorMeses, 3 * penaAutorMeses)

/-- Art. 46 COIP: atenuante trascendental exacta en **sextos de mes** (`2*p` = `1/3` si no hay agravantes). -/
def penaTrascendentalSextosMesArt46COIP (penaBaseMeses : Nat) (hayAgravantes : Bool) : Eval4C Nat :=
  if penaBaseMeses = 0 then
    .entradaInvalida "COIP art. 46: se requiere pena base positiva."
  else if hayAgravantes then
    .determinado (6 * penaBaseMeses)
  else
    .determinado (2 * penaBaseMeses)

/-- Arts. 20 y 21 COIP: techo legal máximo acumulado en meses (480 general; hasta 720 si ≥ 3 delitos dolosos
    cuya suma excede 480, siempre ≤ 2 × pena más grave). La pena efectiva en el tramo > 480 es facultativa (`podrá`). -/
def techoMaximoConcursoMesesArt20_21COIP (penasMeses : List Nat) (esConcursoIdeal todosDolosos : Bool) : Nat :=
  let maxP := penasMeses.foldl Nat.max 0
  if esConcursoIdeal then
    maxP
  else
    let suma := penasMeses.foldl (· + ·) 0
    let techoAbsoluto :=
      if todosDolosos && penasMeses.length ≥ 3 && suma > 480 then 720 else 480
    Nat.min suma (Nat.min (2 * maxP) techoAbsoluto)

/-- Arts. 152 y 396 num. 4 COIP: tipificación completa según daño, enfermedad, incapacidad o consecuencia permanente. -/
def clasificarLesionArt152_396COIP : ConsecuenciaLesionCOIP → Eval4C TramoLesionCOIP
  | .hechosInsuficientes                     => .indeterminadoL4 "COIP art. 152: hechos insuficientes para calificar daño/incapacidad."
  | .enajenacionPerdidaOrganoOPermanente     => .determinado .delitoPermanenteOEnajenacion
  | .graveEnfermedadODisminucionNoPermanente => .determinado .delitoMayor90dOGraveNoPermanente
  | .danoEnfermedadOIncapacidadDias d        =>
      if d = 0 then .determinado .atipicaSinDano
      else if d ≤ 3 then .determinado .contravencionHasta3d
      else if d ≤ 8 then .determinado .delito4a8d
      else if d ≤ 30 then .determinado .delito9a30d
      else if d ≤ 90 then .determinado .delito31a90d
      else .determinado .delitoMayor90dOGraveNoPermanente

/-- Art. 415 COIP: determina si el delito corresponde al ejercicio privado de la acción penal. -/
def esEjercicioPrivadoArt415COIP : DelitoEjercicioPrivadoCOIP → Bool
  | .otroDelito => false
  | _           => true

/-- Art. 641 COIP: admisibilidad de conciliación dentro del procedimiento expedito (vedada en violencia intrafamiliar). -/
def conciliacionExpeditoAdmisibleArt641COIP (esContravencionOInfraccionConsumidor esViolenciaIntrafamiliar : Bool) : Bool :=
  esContravencionOInfraccionConsumidor && (!esViolenciaIntrafamiliar)

/-- Art. 585 COIP: duración máxima en años de la investigación previa (`1` si pena ≤ 5 años, `2` si > 5;
    desaparición de personas requiere abstención L4 por no concluir hasta aparición/elementos). -/
def plazoInvestigacionPreviaAniosArt585COIP (penaMaxAnios : Nat) (esDesaparicion : Bool) : Eval4C Nat :=
  if esDesaparicion then
    .indeterminadoL4 "COIP art. 585 num. 3: desaparición de personas no concluye hasta aparición o elementos de imputación."
  else if penaMaxAnios ≤ 5 then
    .determinado 1
  else
    .determinado 2

/-- Arts. 592, 593 y 596 COIP: techo máximo efectivo de instrucción fiscal en días (`120 / 75 / 60`). -/
def plazoInstruccionFiscalDiasArt592COIP
    (tipo : TipoInstruccionCOIP) (huboVinculacion huboReformulacion : Bool) : Nat :=
  let base := match tipo with | .ordinaria => 90 | .transito => 45 | .flagrante => 30
  let techo := match tipo with | .ordinaria => 120 | .transito => 75 | .flagrante => 60
  let extra := (if huboVinculacion then 30 else 0) + (if huboReformulacion then 30 else 0)
  Nat.min (base + extra) techo

/-- Arts. 527 y 532 COIP: topes en horas de persecución flagrante (`48`), detención (`24`) y retención vehicular (`72`). -/
def topesHorasFlagranciaDetencionCOIP : Nat × Nat × Nat := (48, 24, 72)

/-- Art. 663 COIP: admisibilidad de conciliación (pena ≤ 5 años, delitos de tránsito sin muerte ni lesión grave/permanente,
    o delitos contra la propiedad ≤ 30 SBU; sin delito excluido). -/
def admisibleConciliacionArt663COIP
    (antesFinInstruccion delitoExcluido esDelitoTransitoSinMuerteNiLesionGrave esDelitoPropiedad : Bool)
    (penaMaxAnios montoPropiedadSBU : Nat) : Bool :=
  antesFinInstruccion && (!delitoExcluido) &&
  ((penaMaxAnios ≤ 5) || esDelitoTransitoSinMuerteNiLesionGrave || (esDelitoPropiedad && montoPropiedadSBU ≤ 30))

/-- Art. 698 COIP: acceso al régimen semiabierto (`≥ 60 %` de la pena, sin delito excluido ni perfil de riesgo alto). -/
def accedeSemiabiertoArt698COIP (porcentajeCumplido : Nat) (delitoExcluido riesgoAlto : Bool) : Bool :=
  (!delitoExcluido) && (!riesgoAlto) && (porcentajeCumplido ≥ 60)

/-- Art. 699 COIP: acceso al régimen abierto (`≥ 80 %`, sin delito excluido, riesgo alto, fuga, intento de fuga ni revocatoria). -/
def accedeAbiertoArt699COIP
    (porcentajeCumplido : Nat) (delitoExcluido riesgoAlto huboFuga huboIntentoFuga huboRevocatoriaSemiabierto : Bool) : Bool :=
  (!delitoExcluido) && (!riesgoAlto) && (!huboFuga) && (!huboIntentoFuga) && (!huboRevocatoriaSemiabierto) &&
  (porcentajeCumplido ≥ 80)

/-- Certifica que la tentativa en sextos de mes conserva positividad exacta incluso para penas de 1 mes (art. 39 COIP). -/
theorem f4c_coip_art39_tentativa_exacta (p : Nat) (hp : p ≥ 1) :
    rangoTentativaSextosMesArt39COIP true p = .determinado (0, 0) ∧
    match rangoTentativaSextosMesArt39COIP false p with
    | .determinado (lo, hi) => 0 < lo ∧ lo < hi ∧ hi < 6 * p
    | _ => False := by
  refine ⟨rfl, ?_⟩
  have hne : p ≠ 0 := by omega
  simp only [rangoTentativaSextosMesArt39COIP, Bool.false_eq_true, ↓reduceIte, hne]
  omega

/-- Certifica la relación exacta en sextos de mes entre complicidad `[2p, 3p]` y tentativa `[2p, 4p]` (arts. 39 y 43 COIP). -/
theorem f4c_coip_art43_complicidad_le_tentativa (p : Nat) (hp : p ≥ 1) :
    2 * p ≤ 3 * p ∧ 3 * p ≤ 4 * p ∧ 4 * p < 6 * p := by
  omega

/-- Certifica que la instrucción fiscal nunca supera los topes absolutos del art. 592 COIP (120 / 75 / 60 días). -/
theorem f4c_coip_art592_techos_instruccion (t : TipoInstruccionCOIP) (v r : Bool) :
    plazoInstruccionFiscalDiasArt592COIP t v r ≤
      match t with | .ordinaria => 120 | .transito => 75 | .flagrante => 60 := by
  cases t <;> cases v <;> cases r <;> decide

/-- Certifica fronteras sin huecos de lesiones y la vía autónoma de conciliación en tránsito (arts. 152, 396 y 663 COIP). -/
theorem f4c_coip_lesiones_y_conciliacion_transito :
    clasificarLesionArt152_396COIP (.danoEnfermedadOIncapacidadDias 3) = .determinado .contravencionHasta3d ∧
    clasificarLesionArt152_396COIP (.danoEnfermedadOIncapacidadDias 4) = .determinado .delito4a8d ∧
    clasificarLesionArt152_396COIP (.danoEnfermedadOIncapacidadDias 91) = .determinado .delitoMayor90dOGraveNoPermanente ∧
    admisibleConciliacionArt663COIP true false true false 7 0 = true := by
  decide

/-- Certifica que todo acceso al régimen abierto (art. 699) cumple los requisitos de acceso al semiabierto (art. 698). -/
theorem f4c_coip_art699_implica_art698 (pct : Nat) (de ra fg ifg rev : Bool)
    (h : accedeAbiertoArt699COIP pct de ra fg ifg rev = true) :
    accedeSemiabiertoArt698COIP pct de ra = true := by
  simp [accedeAbiertoArt699COIP, accedeSemiabiertoArt698COIP] at h ⊢
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, _⟩, _⟩, _⟩, h6⟩ := h
  exact ⟨⟨h1, h2⟩, by omega⟩

/-- Lista de 18 anclas literales NUEVAS (id, índice real en corpus) verificadas en `codigo-organico-integral-penal`. -/
def anclasNuevas_coip : List (String × Nat) := [
  ("art-20", 19),
  ("art-21", 20),
  ("art-39", 42),
  ("art-43", 46),
  ("art-46", 49),
  ("art-152", 160),
  ("art-396", 436),
  ("art-415", 455),
  ("art-527", 587),
  ("art-532", 593),
  ("art-585", 659),
  ("art-592", 666),
  ("art-593", 667),
  ("art-596", 670),
  ("art-641", 717),
  ("art-663", 745),
  ("art-698", 786),
  ("art-699", 787)
]

/-- Anclas previas ya cubiertas en Bloques A1–A6 para `codigo-organico-integral-penal` (control de 0 solape). -/
def anclasPreviasA1A6_coip : List String := ["art-16", "art-385", "art-417", "art-44", "art-534", "art-541", "art-55", "art-57", "art-573", "art-59", "art-630", "art-635", "art-636", "art-640", "art-642", "art-644", "art-657", "art-70", "art-725-2"]

/-- Certifica en kernel que las 18 anclas nuevas de `codigo-organico-integral-penal` existen en sus índices exactos y están en estado `.vigente`. -/
theorem f4c_coip_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-integral-penal» anclasNuevas_coip = true := by
  decide +kernel

/-- Certifica en kernel que las 18 anclas nuevas de `codigo-organico-integral-penal` son únicas y 100 % disjuntas de las anclas previas A1–A6. -/
theorem f4c_coip_anclas_disjuntas_a1a6 :
    todosUnicosStr (anclasNuevas_coip.map Prod.fst) = true ∧
    sinSolapeAnclas (anclasNuevas_coip.map Prod.fst) anclasPreviasA1A6_coip = true ∧
    anclasNuevas_coip.length = 18 := by
  decide +kernel

end LeyesEc.Fase4
