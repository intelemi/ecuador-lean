-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.ComfAmp — Ampliación profunda COMF (26 anclas nuevas + `CA01`–`CA03`)

Modela capítulos ejecutables restantes del COMF (Libros I y II) y certifica en el kernel de Lean 4
el estado `.derogado` del destino literal de **`CA01`**, **`CA02`** y **`CA03`**: los artículos
vigentes del Libro II (Ley de Mercado de Valores) `art-47`, `art-101` y `art-190` remiten a los
impedimentos y numerales (`1 al 5`, `8 y 9`) del `artículo 7 de esta Ley`
(`libro-ii-ley-de-mercado-de-valores-codif--art-7`), unidad en estado `.derogado` tras la supresión
expresa de `disposicion-reformatoria-decima-septima` num. 7 del COMF. La verificación de ausencia de
cláusula expresa de sustitución sobre las 1.116 unidades del COMF se ejecuta en vivo en el auditor
Z3/Python y se separa explícitamente de toda eventual integración analógica/sucesión interpretativa.
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del COMF en Fase 5D. -/
def anclasNuevas5D_comf : List (String × Nat) := [
  ("art-7", 7),
  ("art-15", 15),
  ("art-29", 34),
  ("art-58-innum-1", 776),
  ("art-111", 139),
  ("art-112", 140),
  ("art-130", 159),
  ("art-170", 214),
  ("art-171", 215),
  ("art-202", 247),
  ("art-208", 255),
  ("art-242", 289),
  ("art-265", 314),
  ("art-272", 321),
  ("art-285", 334),
  ("art-310", 359),
  ("art-322", 371),
  ("art-329", 378),
  ("art-332", 381),
  ("art-349", 398),
  ("art-367", 417),
  ("disposicion-reformatoria-decima-septima", 626),
  ("libro-ii-ley-de-mercado-de-valores-codif--art-47", 765),
  ("libro-ii-ley-de-mercado-de-valores-codif--art-91", 826),
  ("libro-ii-ley-de-mercado-de-valores-codif--art-101", 836),
  ("libro-ii-ley-de-mercado-de-valores-codif--art-190", 930)
]

/-- Índice exacto en `LeyesEc.Corpus.«codigo-organico-monetario-y-financiero»` de `libro-ii-ley-de-mercado-de-valores-codif--art-7` (`.derogado`). -/
def idxComfLibro2Art7Derogado : Nat := 713

/-- Estado de resolución literal de las remisiones de Libro II (arts. 47, 101 y 190) hacia `artículo 7 de esta Ley`. -/
inductive EstadoRemisionArt7LMV where
  | resueltaVigente
  | rotaDestinoDerogadoSinSustitucion
  deriving DecidableEq, Repr

/-- Función de dominio real para `CA01`–`CA03`: evalúa la resolubilidad literal de la remisión
    en función de la vigencia del destino en `LeyesEc.Corpus` y la existencia de cláusula expresa
    de sustitución normativa. -/
def resolverRemisionImpedimentosArt7LMV
    (destinoVigente tieneReglaSustitucion : Bool) : EstadoRemisionArt7LMV :=
  if destinoVigente || tieneReglaSustitucion then
    .resueltaVigente
  else
    .rotaDestinoDerogadoSinSustitucion

/-- Art. 7 Libro I COMF: conflicto de intereses patrimonial por titularidad `≥ max(1 % del capital suscrito
    y pagado, 1.000 SBU)` ("el que sea mayor": en base monetaria común USD equivale a superar ambos umbrales).
    Rechaza capital o SBU nulos y titularidad superior al capital total. -/
def conflictoInteresPatrimonialArt7COMF (valorTitularidadUsd capitalTotalUsd sbuUsd : Nat) : Eval5D Bool :=
  if capitalTotalUsd = 0 || sbuUsd = 0 || valorTitularidadUsd > capitalTotalUsd then
    .entradaInvalida "capital suscrito/pagado y SBU deben ser positivos y la titularidad no puede superar el capital"
  else
    .determinado (valorTitularidadUsd * 100 ≥ capitalTotalUsd && valorTitularidadUsd ≥ 1000 * sbuUsd)

/-- Art. 15 y 29 COMF: capital mínimo del BCE ≥ USD 100.000.000, rechazando capital pagado > autorizado. -/
def capitalBceValidoArt29COMF (capitalAutorizadoUsd capitalPagadoUsd : Nat) : Eval5D Bool :=
  if capitalPagadoUsd > capitalAutorizadoUsd then
    .entradaInvalida "capital pagado no puede superar el capital autorizado"
  else
    .determinado (capitalAutorizadoUsd ≥ 100000000 && capitalPagadoUsd ≥ 100000000)

/-- Art. 111 y 112 COMF: sanciones del BCE a sistemas auxiliares de pago (graves: ≤ 300 SBU; muy graves: [300, 1.000] SBU). -/
def multaSistemaAuxiliarValidaArt112COMF (esMuyGrave : Bool) (multaSbu : Nat) : Bool :=
  if esMuyGrave then 300 ≤ multaSbu && multaSbu ≤ 1000 else multaSbu ≤ 300

/-- Art. 272 COMF: multa fija de 35 SBU por divulgación de información sometida a sigilo o reserva. -/
def multaViolacionSigiloArt272COMF : Nat := 35

/-- Art. 349 lit. a) COMF: techo efectivo de contribución variable FSP para cualquier tasa básica
    racional `basica : Q5D` con `basica ≤ 7/1000`: `min(8/1000, 120 % × basica)`. -/
def techoContribucionVariableArt349COMF (basica : Q5D) : Eval5D Q5D :=
  let topeBasica : Q5D := { num := 7, den := 1000, denPos := by decide }
  if !Q5D.le basica topeBasica then
    .entradaInvalida "contribución básica FSP no puede superar 0,7 % (7/1000)"
  else
    let topeAbs : Q5D := { num := 8, den := 1000, denPos := by decide }
    let topeRel : Q5D := { num := basica.num * 12, den := basica.den * 10, denPos := Nat.mul_pos basica.denPos (by decide) }
    .determinado (Q5D.min topeAbs topeRel)

/-- Art. 47 Libro II COMF: límite máximo 30 % de directores de bolsa vinculados a intermediarios del
    mercado de valores; rechaza directorio vacío o `vinculados > totalDirectores`. -/
def independenciaDirectorioBolsaArt47LMV (vinculados totalDirectores : Nat) : Eval5D Bool :=
  if totalDirectores = 0 || vinculados > totalDirectores then
    .entradaInvalida "directorio inválido: debe tener al menos un miembro y vinculados ≤ totalDirectores"
  else
    .determinado (vinculados * 100 ≤ totalDirectores * 30)

/-- Art. 91 Libro II COMF: separa aviso (≤ 2 días hábiles), plazo ordinario (60d colectivos / 15d
    administrados), extensión autorizada y número de prórrogas (1 prórroga de hasta 30d en colectivos;
    en administrados, si la duración cae en `(45, 60]` con prórroga autorizada ≤ 45d devuelve
    `.indeterminadoL4` por ambigüedad literal entre tope total vs. adicional). -/
def regularizacionFondoValidaArt91LMV
    (esColectivo : Bool) (diasHabilesAviso diasRegularizacion : Nat)
    (prorrogaDiasAutorizada : Option Nat) (numProrrogas : Nat) : Eval5D Bool :=
  if diasHabilesAviso > 2 then
    .determinado false
  else if esColectivo then
    match prorrogaDiasAutorizada with
    | none => .determinado (numProrrogas = 0 && diasRegularizacion ≤ 60)
    | some p => .determinado (numProrrogas = 1 && p ≤ 30 && diasRegularizacion ≤ 60 + p)
  else
    match prorrogaDiasAutorizada with
    | none => .determinado (numProrrogas = 0 && diasRegularizacion ≤ 15)
    | some p =>
        if numProrrogas ≠ 1 || p > 45 then
          .determinado false
        else if diasRegularizacion ≤ 45 then
          .determinado true
        else if diasRegularizacion ≤ 15 + p then
          .indeterminadoL4 "fondo administrado en (45, 15+prórroga] días depende de lectura acumulativa vs total del art. 91 Libro II COMF"
        else
          .determinado false

/-- Art. 58-innum-1, 130, 170–171, 202, 208, 242, 265, 285, 310, 322, 329, 332 y 367 COMF:
    graduación de sanciones art. 265 es discrecional (`.indeterminadoL4`). -/
def graduarSancionArt265COMF (existeInfraccion : Bool) : Eval5D Nat :=
  if !existeInfraccion then .determinado 0
  else .indeterminadoL4 "graduación de sanciones atiende gravedad, perjuicios, negligencia e intencionalidad (art. 265 COMF)"

/-- Teorema `CA01`–`CA03`: certifica en kernel el estado `.derogado` de `libro-ii-...--art-7` en
    `LeyesEc.Corpus` y el resultado de `resolverRemisionImpedimentosArt7LMV` bajo ausencia de
    sustitución normativa expresa (constatada sobre las 1.116 unidades del COMF en el auditor Z3). -/
theorem f5d_CA01_CA02_CA03_comf_libro2_art7_derogado :
    unidadDerogadaEn5D LeyesEc.Corpus.«codigo-organico-monetario-y-financiero» idxComfLibro2Art7Derogado
      "libro-ii-ley-de-mercado-de-valores-codif--art-7" = true ∧
    resolverRemisionImpedimentosArt7LMV false false = .rotaDestinoDerogadoSinSustitucion ∧
    resolverRemisionImpedimentosArt7LMV true false = .resueltaVigente ∧
    resolverRemisionImpedimentosArt7LMV false true = .resueltaVigente := by
  decide +kernel

/-- Teorema universal: la contribución variable FSP art. 349 nunca supera 0,8 % (`8/1000`) para
    NINGUNA tasa básica racional válida `basica : Q5D` con `basica ≤ 7/1000`. -/
theorem f5d_comf_art349_variable_le_8_por_mil :
    ∀ basica : Q5D, Q5D.le basica { num := 7, den := 1000, denPos := by decide } = true →
      match techoContribucionVariableArt349COMF basica with
      | .determinado q => Q5D.le q { num := 8, den := 1000, denPos := by decide } = true
      | _              => False := by
  intro basica hb
  unfold techoContribucionVariableArt349COMF
  simp only [hb, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  exact f5d_q5d_min_le_left
    { num := 8, den := 1000, denPos := by decide }
    { num := basica.num * 12, den := basica.den * 10, denPos := Nat.mul_pos basica.denPos (by decide) }

/-- Fronteras COMF ampliadas (arts. 7, 29, 112, 265, 272, 349 y Libro II arts. 47, 91). -/
theorem f5d_comf_fronteras_ampliadas :
    conflictoInteresPatrimonialArt7COMF 460000 46000000 460 = .determinado true ∧
    conflictoInteresPatrimonialArt7COMF 230000 23000000 460 = .determinado false ∧
    conflictoInteresPatrimonialArt7COMF 460000 100000000 460 = .determinado false ∧
    conflictoInteresPatrimonialArt7COMF 101 100 460 =
      .entradaInvalida "capital suscrito/pagado y SBU deben ser positivos y la titularidad no puede superar el capital" ∧
    capitalBceValidoArt29COMF 100000000 100000000 = .determinado true ∧
    capitalBceValidoArt29COMF 100000000 100000001 =
      .entradaInvalida "capital pagado no puede superar el capital autorizado" ∧
    multaSistemaAuxiliarValidaArt112COMF false 300 = true ∧
    multaSistemaAuxiliarValidaArt112COMF false 301 = false ∧
    multaSistemaAuxiliarValidaArt112COMF true 300 = true ∧
    multaSistemaAuxiliarValidaArt112COMF true 1000 = true ∧
    multaViolacionSigiloArt272COMF = 35 ∧
    techoContribucionVariableArt349COMF { num := 7, den := 1000 } = .determinado { num := 8, den := 1000, denPos := by decide } ∧
    techoContribucionVariableArt349COMF { num := 65, den := 10000 } = .determinado { num := 780, den := 100000, denPos := by decide } ∧
    independenciaDirectorioBolsaArt47LMV 3 10 = .determinado true ∧
    independenciaDirectorioBolsaArt47LMV 4 10 = .determinado false ∧
    independenciaDirectorioBolsaArt47LMV 11 10 =
      .entradaInvalida "directorio inválido: debe tener al menos un miembro y vinculados ≤ totalDirectores" ∧
    regularizacionFondoValidaArt91LMV true 2 60 none 0 = .determinado true ∧
    regularizacionFondoValidaArt91LMV true 2 90 (some 30) 1 = .determinado true ∧
    regularizacionFondoValidaArt91LMV true 2 85 (some 20) 1 = .determinado false ∧
    regularizacionFondoValidaArt91LMV false 2 15 none 0 = .determinado true ∧
    regularizacionFondoValidaArt91LMV false 2 45 (some 45) 1 = .determinado true ∧
    regularizacionFondoValidaArt91LMV false 2 50 (some 45) 1 =
      .indeterminadoL4 "fondo administrado en (45, 15+prórroga] días depende de lectura acumulativa vs total del art. 91 Libro II COMF" ∧
    graduarSancionArt265COMF true =
      .indeterminadoL4 "graduación de sanciones atiende gravedad, perjuicios, negligencia e intencionalidad (art. 265 COMF)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del COMF son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_comf_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_comf.length = 26 ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-monetario-y-financiero» anclasNuevas5D_comf = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_comf.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_comf.map Prod.fst) anclasPreviasA1A6_comf = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_comf.map Prod.fst) (anclasNuevas_comf.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
