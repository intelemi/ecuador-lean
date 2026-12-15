-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.CoipAmp — Ampliación profunda COIP (26 anclas nuevas)

Modela capítulos ejecutables restantes del COIP: escala de personas jurídicas condicionada a
imputación art. 49 (arts. 13, 246, 249, 250, 250-1, 250-2, 258 — con abstención `.indeterminadoL4`
para penas `≤ 12` meses documentada en `D5D_11`), servicio comunitario (art. 63), indulto con
reiteración (art. 74), daños materiales exactos en `Q5D` y contravenciones de tránsito (arts. 380,
388–392), compensación por recuperación efectiva (art. 430-2), cooperación eficaz con cumplimiento de
acuerdo (art. 493), sustitución de prisión preventiva con estado obstétrico explícito (art. 537),
reparto de trabajo penitenciario sobre base neta tras deducción IESS (art. 703) y régimen
disciplinario penitenciario por clase de falta y reincidencia en 180 días (art. 725-1).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del COIP en Fase 5D. -/
def anclasNuevas5D_coip : List (String × Nat) := [
  ("art-13", 12),
  ("art-63", 67),
  ("art-74", 79),
  ("art-246", 271),
  ("art-249", 274),
  ("art-250", 275),
  ("art-250-1", 276),
  ("art-250-2", 277),
  ("art-258", 286),
  ("art-380", 420),
  ("art-388", 428),
  ("art-389", 429),
  ("art-390", 430),
  ("art-391", 431),
  ("art-392", 432),
  ("art-430-2", 473),
  ("art-493", 552),
  ("art-537", 599),
  ("art-558", 630),
  ("art-631", 706),
  ("art-646", 722),
  ("art-653", 735),
  ("art-703", 791),
  ("art-722", 810),
  ("art-723", 811),
  ("art-725-1", 814)
]

/-- Tramo sancionatorio aplicable a persona jurídica según `COIP art. 258` (en meses de pena privativa). -/
inductive TramoPJArt258COIP where
  | noAplicaSinImputacionArt49
  | tramo1_100a300SBU_clausuraTemp
  | tramo2_200a500SBU_clausuraTemp
  | tramo3_500a1000SBU_clausuraDef
  deriving DecidableEq, Repr

/-- Art. 258 COIP (en relación con art. 13 y art. 49): evalúa la escala de persona jurídica en el
    Capítulo cuarto. Si no se acredita imputación del art. 49 no aplica; si la pena tiene techo
    `≤ 12` meses devuelve `.indeterminadoL4` (laguna potencial condicionada documentada en `D5D_11`). -/
def sancionPersonaJuridicaArt258COIP
    (minMeses maxMeses : Nat) (imputacionArt49Acreditada analogiaProhibidaArt13 : Bool) : Eval5D TramoPJArt258COIP :=
  if minMeses > maxMeses || maxMeses = 0 then
    .entradaInvalida "rango de pena privativa inválido"
  else if !imputacionArt49Acreditada then
    .determinado .noAplicaSinImputacionArt49
  else if !analogiaProhibidaArt13 then
    .indeterminadoL4 "sin prohibición de analogía penal (hipótesis contrafáctica)"
  else if minMeses = 12 && maxMeses = 36 then
    .determinado .tramo1_100a300SBU_clausuraTemp
  else if minMeses = 36 && maxMeses = 60 then
    .determinado .tramo2_200a500SBU_clausuraTemp
  else if minMeses ≥ 60 && maxMeses > 60 then
    .determinado .tramo3_500a1000SBU_clausuraDef
  else
    .indeterminadoL4 "rango fuera de los tres tramos literales del art. 258 COIP (laguna potencial condicionada D5D_11)"

/-- Art. 63 COIP: servicio comunitario exige tope total (240h general / 180h pena ≤ 6m / 120h contravención),
    duración diaria `≤ 3` horas y carga semanal `≥ 15` horas (regla 3). -/
def servicioComunitarioValidoArt63COIP
    (horasTotales horasDiarias horasSemanales : Nat) (esContravencion esPenaHasta6Meses : Bool) : Bool :=
  horasDiarias ≤ 3 && horasSemanales ≥ 15 &&
    if esContravencion then horasTotales ≤ 120
    else if esPenaHasta6Meses then horasTotales ≤ 180
    else horasTotales ≤ 240

/-- Art. 388–392 COIP: multa en puntos porcentuales de SBU para contravenciones de tránsito 3.ª a 7.ª clase. -/
def multaContravencionTransitoPctSBU (clase : Nat) : Eval5D Nat :=
  match clase with
  | 3 => .determinado 40
  | 4 => .determinado 30
  | 5 => .determinado 15
  | 6 => .determinado 10
  | 7 => .determinado 5
  | _ => .entradaInvalida "clase fuera de arts. 388–392 COIP (3.ª a 7.ª)"

/-- Resultado exacto del art. 380 COIP (inaplicable si ≤ 2 SBU; o multa racional exacta en SBU). -/
inductive MultaArt380COIP where
  | noAplicaArt380
  | multaSbu (monto : Q5D)
  deriving DecidableEq, Repr

/-- Art. 380 COIP: daños materiales en accidente de tránsito:
    - `≤ 2` SBU: `.noAplicaArt380`;
    - `(2, 6]` SBU: 2 SBU (5 SBU si licencia suspendida);
    - `> 6` SBU con solo daños materiales: 4 SBU (7 SBU si licencia suspendida); si concurren otros daños → L4;
    - Embriaguez o sustancias: incremento exacto de `+1/3` (`× 4/3` en `Q5D`). -/
def multaDaniosMaterialesArt380COIP
    (costoCentiSbu : Nat) (soloDaniosMateriales licenciaSuspendida embriaguezOSustancias : Bool) : Eval5D MultaArt380COIP :=
  if costoCentiSbu ≤ 200 then
    .determinado .noAplicaArt380
  else if costoCentiSbu ≤ 600 then
    let base : Nat := if licenciaSuspendida then 5 else 2
    let q : Q5D := if embriaguezOSustancias
      then { num := base * 4, den := 3, denPos := by decide }
      else { num := base, den := 1, denPos := by decide }
    .determinado (.multaSbu q)
  else if !soloDaniosMateriales then
    .indeterminadoL4 "costo > 6 SBU con daños adicionales a los materiales: aplican tipos de lesiones/muerte (art. 380 COIP)"
  else
    let base : Nat := if licenciaSuspendida then 7 else 4
    let q : Q5D := if embriaguezOSustancias
      then { num := base * 4, den := 3, denPos := by decide }
      else { num := base, den := 1, denPos := by decide }
    .determinado (.multaSbu q)

/-- Art. 430-2 COIP: compensación económica por recuperación de activos ilícitos (10 % a 20 %,
    sentencia ejecutoriada, no partícipe y aporte probatorio que permite recuperación efectiva). -/
def compensacionRecuperacionValidaArt430_2COIP
    (pctOfrecido : Nat) (sentenciaEjecutoriada participoEnDelito aporteProbatorioConRecuperacionEfectiva : Bool) : Bool :=
  sentenciaEjecutoriada && !participoEnDelito && aporteProbatorioConRecuperacionEfectiva &&
    10 ≤ pctOfrecido && pctOfrecido ≤ 20

/-- Art. 493 COIP: piso de pena propuesta en cooperación eficaz (≥ 20 % del mínimo; ≥ 10 % en alta
    relevancia y cúpula), condicionado al cumplimiento de obligaciones del acuerdo de cooperación. -/
def penaCooperacionValidaArt493COIP
    (penaPropuestaMeses minimoLegalMeses : Nat) (altaRelevanciaYCupula cumpleAcuerdoCooperacion : Bool) : Eval5D Bool :=
  if minimoLegalMeses = 0 then
    .entradaInvalida "mínimo legal debe ser positivo"
  else if !cumpleAcuerdoCooperacion then
    .determinado false
  else if altaRelevanciaYCupula then
    .determinado (penaPropuestaMeses * 10 ≥ minimoLegalMeses)
  else
    .determinado (penaPropuestaMeses * 5 ≥ minimoLegalMeses)

/-- Situación obstétrica explícita para evitar falsos positivos en `COIP art. 537 num. 1`. -/
inductive EstadoObstetricoArt537COIP where
  | noAplica
  | embarazada
  | posparto (diasPosparto : Nat) (hijoEnfermedadEspecial : Bool)
  deriving DecidableEq, Repr

/-- Art. 537 COIP: sustitución de prisión preventiva. Cubre embarazo/90d posparto (extensión
    facultativa 91–180d por enfermedad del recién nacido → `.indeterminadoL4`), > 65 años,
    enfermedad terminal/catastrófica o discapacidad severa, miembro de fuerza pública en deber legal,
    y restricción expresa de no sustituir en el domicilio de la víctima cuando aplica prohibición. -/
def sustitucionPrisionArt537COIP
    (edadAnios : Nat) (obstetrico : EstadoObstetricoArt537COIP)
    (enfermedadTerminalODiscapacidadSevera miembroSeguridadDeberLegal domicilioVictimaProhibido : Bool) : Eval5D Bool :=
  if domicilioVictimaProhibido then
    .determinado false
  else if edadAnios > 65 || enfermedadTerminalODiscapacidadSevera || miembroSeguridadDeberLegal then
    .determinado true
  else
    match obstetrico with
    | .noAplica => .determinado false
    | .embarazada => .determinado true
    | .posparto d enf =>
        if d ≤ 90 then .determinado true
        else if enf && d ≤ 180 then
          .indeterminadoL4 "extensión facultativa hasta 90 días adicionales por enfermedad del recién nacido (art. 537 num. 1 COIP)"
        else .determinado false

/-- Art. 703 COIP: distribución simultánea del producto neto del trabajo penitenciario (deducido
    aporte al IESS y salvas excepciones legales: 10 % + 35 % + 25 % + 30 % = 100 %). -/
def repartoTrabajoPenitenciarioArt703COIP : List Nat := [10, 35, 25, 30]

/-- Clasificación de faltas disciplinarias penitenciarias (arts. 722, 723 y 725-1 COIP). -/
inductive ClaseFaltaArt725_1COIP where
  | leve
  | grave
  | gravisima
  deriving DecidableEq, Repr

/-- Art. 722, 723 y 725-1 COIP: valida la duración sancionatoria por clase de falta y reincidencia
    dentro de 180 días (leve ≤ 30d; grave / reincidencia de leve → mes subsiguiente L4; gravísima o
    reincidencia de grave → máxima seguridad ≤ 365/366 días según año bisiesto). Nunca ignora `diasSancion`. -/
def sancionDisciplinariaValidaArt725_1COIP
    (clase : ClaseFaltaArt725_1COIP) (diasSancion diasDesdeFaltaPrevia : Nat)
    (esReincidencia esAnioBisiesto : Bool) : Eval5D Bool :=
  let maxAnio := if esAnioBisiesto then 366 else 365
  if esReincidencia && diasDesdeFaltaPrevia > 180 then
    .entradaInvalida "reincidencia disciplinaria requiere falta previa dentro de 180 días (art. 725-1 COIP)"
  else
    match clase with
    | .gravisima => .determinado (diasSancion ≤ maxAnio)
    | .grave =>
        if esReincidencia then .determinado (diasSancion ≤ maxAnio)
        else .indeterminadoL4 "falta grave: restricción de visitas durante el mes subsiguiente (duración de mes calendario, art. 725-1 COIP)"
    | .leve =>
        if esReincidencia then
          .indeterminadoL4 "reincidencia de falta leve en 180d escala a sanción de falta grave (mes subsiguiente, art. 725-1 COIP)"
        else .determinado (diasSancion ≤ 30)

/-- Art. 74, 558, 631, 646 y 653 COIP: indulto presidencial es facultad evaluativa discrecional
    (`.indeterminadoL4`); ante solicitud previa negada exige al menos 1 año adicional y conducta ejemplar. -/
def evaluarIndultoArt74COIP
    (sentenciaEjecutoriada privadoLibertad buenaConducta solicitudPreviaNegada anioAdicionalYConductaEjemplar : Bool) : Eval5D Bool :=
  if !sentenciaEjecutoriada || !privadoLibertad || !buenaConducta then
    .determinado false
  else if solicitudPreviaNegada && !anioAdicionalYConductaEjemplar then
    .determinado false
  else
    .indeterminadoL4 "procedencia del indulto sujeta a evaluación discrecional presidencial (art. 74 COIP)"

/-- Teorema universal: sin imputación acreditada bajo art. 49 COIP, el art. 258 nunca impone tramo sancionatorio. -/
theorem f5d_coip_art258_sin_imputacion_art49_no_aplica :
    ∀ (minM maxM : Nat) (an : Bool), 0 < maxM → minM ≤ maxM →
      sancionPersonaJuridicaArt258COIP minM maxM false an = .determinado .noAplicaSinImputacionArt49 := by
  intro minM maxM an hpos hle
  unfold sancionPersonaJuridicaArt258COIP
  have h1 : ¬(minM > maxM) := Nat.not_lt.mpr hle
  have h2 : maxM ≠ 0 := Nat.ne_of_gt hpos
  simp [h1, h2]

/-- Teorema universal: una persona ≤ 65 años sin causal obstétrica, médica ni de seguridad nunca obtiene sustitución art. 537. -/
theorem f5d_coip_art537_sin_causal_siempre_falso :
    ∀ (edad : Nat) (domProh : Bool), edad ≤ 65 →
      sustitucionPrisionArt537COIP edad .noAplica false false domProh = .determinado false := by
  intro edad domProh hedad
  unfold sustitucionPrisionArt537COIP
  have hnot : ¬(edad > 65) := Nat.not_lt.mpr hedad
  cases domProh <;> simp [hnot]

/-- Fronteras COIP ampliadas (arts. 63, 74, 258, 380, 388–392, 430-2, 493, 537, 703, 725-1). -/
theorem f5d_coip_fronteras_ampliadas :
    sancionPersonaJuridicaArt258COIP 12 36 true true = .determinado .tramo1_100a300SBU_clausuraTemp ∧
    sancionPersonaJuridicaArt258COIP 36 60 true true = .determinado .tramo2_200a500SBU_clausuraTemp ∧
    sancionPersonaJuridicaArt258COIP 156 192 true true = .determinado .tramo3_500a1000SBU_clausuraDef ∧
    sancionPersonaJuridicaArt258COIP 6 12 true true =
      .indeterminadoL4 "rango fuera de los tres tramos literales del art. 258 COIP (laguna potencial condicionada D5D_11)" ∧
    servicioComunitarioValidoArt63COIP 120 3 15 true false = true ∧
    servicioComunitarioValidoArt63COIP 120 4 15 true false = false ∧
    servicioComunitarioValidoArt63COIP 120 3 14 true false = false ∧
    servicioComunitarioValidoArt63COIP 180 3 15 false true = true ∧
    servicioComunitarioValidoArt63COIP 240 3 15 false false = true ∧
    multaContravencionTransitoPctSBU 3 = .determinado 40 ∧
    multaContravencionTransitoPctSBU 7 = .determinado 5 ∧
    multaDaniosMaterialesArt380COIP 200 true false false = .determinado .noAplicaArt380 ∧
    multaDaniosMaterialesArt380COIP 201 true false false = .determinado (.multaSbu { num := 2, den := 1 }) ∧
    multaDaniosMaterialesArt380COIP 600 true true true = .determinado (.multaSbu { num := 20, den := 3 }) ∧
    multaDaniosMaterialesArt380COIP 601 true true false = .determinado (.multaSbu { num := 7, den := 1 }) ∧
    compensacionRecuperacionValidaArt430_2COIP 15 true false true = true ∧
    compensacionRecuperacionValidaArt430_2COIP 15 true false false = false ∧
    penaCooperacionValidaArt493COIP 12 60 false true = .determinado true ∧
    penaCooperacionValidaArt493COIP 11 60 false true = .determinado false ∧
    penaCooperacionValidaArt493COIP 12 60 false false = .determinado false ∧
    penaCooperacionValidaArt493COIP 6 60 true true = .determinado true ∧
    sustitucionPrisionArt537COIP 30 .noAplica false false false = .determinado false ∧
    sustitucionPrisionArt537COIP 66 .noAplica false false false = .determinado true ∧
    sustitucionPrisionArt537COIP 30 (.posparto 90 false) false false false = .determinado true ∧
    sustitucionPrisionArt537COIP 30 (.posparto 120 true) false false false =
      .indeterminadoL4 "extensión facultativa hasta 90 días adicionales por enfermedad del recién nacido (art. 537 num. 1 COIP)" ∧
    sustitucionPrisionArt537COIP 70 .noAplica false false true = .determinado false ∧
    repartoTrabajoPenitenciarioArt703COIP.foldl (· + ·) 0 = 100 ∧
    sancionDisciplinariaValidaArt725_1COIP .leve 30 0 false false = .determinado true ∧
    sancionDisciplinariaValidaArt725_1COIP .grave 10000 20 true false = .determinado false ∧
    sancionDisciplinariaValidaArt725_1COIP .gravisima 366 0 false true = .determinado true ∧
    evaluarIndultoArt74COIP true true true true false = .determinado false ∧
    evaluarIndultoArt74COIP true true true false false =
      .indeterminadoL4 "procedencia del indulto sujeta a evaluación discrecional presidencial (art. 74 COIP)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del COIP son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_coip_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_coip.length = 26 ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-integral-penal» anclasNuevas5D_coip = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_coip.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_coip.map Prod.fst) anclasPreviasA1A6_coip = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_coip.map Prod.fst) (anclasNuevas_coip.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
