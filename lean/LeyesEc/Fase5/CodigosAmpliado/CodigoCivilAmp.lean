-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.CodigoCivilAmp — Ampliación profunda Código Civil (26 anclas nuevas)

Modela capítulos ejecutables restantes del Código Civil (matrimonio/divorcio por causal e hito,
unión de hecho con impedimentos art. 95, adopción por edad/diferencia y exguardador, excusas de
tutela, fideicomiso, patrimonio familiar, deliberación de herencia en año civil de 365/366 días,
nulidad parcial de donación > USD 800, rebaja de precio, hipoteca por escritura pública y crédito
de primera clase por enfermedad del fallecimiento), con 0 solape frente a A1–A6 (27) y 4C (17).

Contrato temporal (arts. 33–35 CC): los parámetros expresados en días/años/meses representan
intervalos ya contrastados frente al aniversario civil correspondiente (respetando bisiesto de
366 días cuando el plazo es de 1 año).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del Código Civil en Fase 5D. -/
def anclasNuevas5D_cc : List (String × Nat) := [
  ("art-95", 95),
  ("art-110", 110),
  ("art-124", 124),
  ("art-222", 222),
  ("art-223", 223),
  ("art-316", 319),
  ("art-317", 320),
  ("art-520", 523),
  ("art-539", 542),
  ("art-754", 757),
  ("art-843", 846),
  ("art-846", 849),
  ("art-964", 967),
  ("art-1002", 1005),
  ("art-1005", 1008),
  ("art-1232", 1235),
  ("art-1239", 1242),
  ("art-1255", 1258),
  ("art-1292", 1295),
  ("art-1417", 1420),
  ("art-1634", 1637),
  ("art-1809", 1812),
  ("art-1892", 1895),
  ("art-2311", 2314),
  ("art-2374", 2377),
  ("art-2410", 2413)
]

/-- Causales taxativas de divorcio enumeradas en el art. 110 CC (numerales 1 a 9). -/
inductive CausalDivorcioArt110CC where
  | causal1Adulterio
  | causal2TratosCrueles
  | causal3FaltaArmonia
  | causal4AmenazasGraves
  | causal5TentativaContraVida
  | causal6ActosCorrupcion
  | causal7CondenaEjecutoriada
  | causal8EbriedadOToxicomanias
  | causal9AbandonoInjustificado
  deriving DecidableEq, Repr

/-- Acontecimiento inicial del cómputo de prescripción anual del art. 124 CC. -/
inductive HitoInicioDivorcioCC where
  | conocimientoConyugePerjudicado
  | realizacionDelHecho
  | ejecutoriaSentenciaPenal
  deriving DecidableEq, Repr

/-- Art. 110 y 124 CC: prescripción anual (365 o 366 días en año bisiesto, art. 33 CC) según causal
    e hito inicial: causales 1, 5 y 6 desde conocimiento; causales 2, 3 y 4 desde el hecho; causal 7
    desde la ejecutoria; causales 8 y 9 sin distribución expresa en art. 124 → `.indeterminadoL4`. -/
def accionDivorcioVigenteArt124CC
    (causal : CausalDivorcioArt110CC) (hito : HitoInicioDivorcioCC)
    (diasDesdeHito : Nat) (esAnioBisiesto : Bool) : Eval5D Bool :=
  let maxDias := if esAnioBisiesto then 366 else 365
  match causal with
  | .causal1Adulterio | .causal5TentativaContraVida | .causal6ActosCorrupcion =>
      match hito with
      | .conocimientoConyugePerjudicado => .determinado (diasDesdeHito ≤ maxDias)
      | _ => .entradaInvalida "causales 1, 5 y 6 se computan desde el conocimiento del cónyuge perjudicado (art. 124 CC)"
  | .causal2TratosCrueles | .causal3FaltaArmonia | .causal4AmenazasGraves =>
      match hito with
      | .realizacionDelHecho => .determinado (diasDesdeHito ≤ maxDias)
      | _ => .entradaInvalida "causales 2, 3 y 4 se computan desde la realización del hecho (art. 124 CC)"
  | .causal7CondenaEjecutoriada =>
      match hito with
      | .ejecutoriaSentenciaPenal => .determinado (diasDesdeHito ≤ maxDias)
      | _ => .entradaInvalida "causal 7 se computa desde la ejecutoria de la sentencia (art. 124 CC)"
  | .causal8EbriedadOToxicomanias | .causal9AbandonoInjustificado =>
      .indeterminadoL4 "art. 124 CC no asigna expresamente hito inicial para las causales 8 y 9 del art. 110 CC"

/-- Art. 95, 222 y 223 CC: presunción temporal de estabilidad y monogamia de la unión de hecho
    (mayores ≥ 18, libres de vínculo, sin impedimentos del art. 95 —incl. parentesco—, ≥ 2 años completos).
    Nota: certifica la presunción legal del art. 223, distinta de la declaratoria judicial constitutiva. -/
def presuncionEstabilidadUnionHechoArt223CC
    (edadA edadB aniosCompletosConvivencia : Nat)
    (libresVinculo sinImpedimentosArt95 : Bool) : Eval5D Bool :=
  if edadA < 18 || edadB < 18 || !libresVinculo || !sinImpedimentosArt95 then
    .determinado false
  else
    .determinado (aniosCompletosConvivencia ≥ 2)

/-- Art. 316 y 317 CC: requisitos objetivos de adopción (adoptado menor < 18, adoptante > 30 años y
    diferencia ≥ 14 años, capaz, recursos suficientes, y prohibición para guardador o exguardador
    mientras no estén aprobadas y pagadas sus cuentas). -/
def adopcionAdmisibleArt316_317CC
    (edadAdoptante edadMenor : Nat) (capaz recursosSuficientes : Bool)
    (esGuardadorOExGuardador cuentasAprobadasYPagadas : Bool) : Eval5D Bool :=
  if edadMenor ≥ 18 then
    .entradaInvalida "el adoptado bajo el supuesto ordinario del art. 316 CC debe ser menor de 18 años"
  else if esGuardadorOExGuardador && !cuentasAprobadasYPagadas then
    .determinado false
  else if !capaz || !recursosSuficientes then
    .determinado false
  else
    .determinado (edadAdoptante > 30 && edadAdoptante ≥ edadMenor + 14)

/-- Art. 520 y 539 CC: plazo en días para alegar excusa de tutela/curatela (30d en misma provincia;
    +4d por cada 50 km dentro del territorio de la República; fuera del territorio → `.indeterminadoL4`). -/
def plazoExcusaTutorArt539CC (enMismaProvincia enTerritorioRepublica : Bool) (distanciaKm : Nat) : Eval5D Nat :=
  if !enTerritorioRepublica then
    .indeterminadoL4 "tutor fuera del territorio de la República: supuesto no cubierto por la fórmula de distancia del art. 539 CC"
  else if enMismaProvincia then
    .determinado 30
  else
    .determinado (30 + 4 * (distanciaKm / 50))

/-- Art. 754 CC: condición de restitución de fideicomiso (fallida si excede 15 años completos, salvo muerte del fiduciario). -/
def condicionFideicomisoFallidaArt754CC (aniosCompletosTranscurridos : Nat) (eventoEsMuerteFiduciario : Bool) : Bool :=
  if eventoEsMuerteFiduciario then false else aniosCompletosTranscurridos > 15

/-- Art. 843 y 846 CC: cuantía máxima de patrimonio familiar en USD (`48.000 + 4.000 * hijos`). -/
def cuantiaMaximaPatrimonioFamiliarArt843CC (numHijos : Nat) : Nat :=
  48000 + 4000 * numHijos

/-- Verifica cumplimiento de tope patrimonial (art. 843) y publicidad mínima (3d prensa + 10d carteles, art. 846). -/
def patrimonioFamiliarValidoArt843_846CC (valorUsd numHijos diasPrensa diasCarteles : Nat) : Bool :=
  valorUsd ≤ cuantiaMaximaPatrimonioFamiliarArt843CC numHijos && diasPrensa ≥ 3 && diasCarteles ≥ 10

/-- Art. 964, 1232, 1239, 1255 y 1292 CC: plazo ordinario de deliberación (≤ 40 días) separado de la
    prórroga judicial (≤ 365 o 366 días en año bisiesto, art. 33 CC), condicionada a causa legal
    (ausencia, bienes en distintas provincias o grave motivo → apreciación judicial `.indeterminadoL4`). -/
def plazoDeliberacionHerenciaValidoArt1255CC
    (diasPlazoOrdinario prorrogaDiasSolicitados : Nat)
    (esAnioBisiesto existeCausaProrroga : Bool) : Eval5D Bool :=
  let maxProrroga := if esAnioBisiesto then 366 else 365
  if diasPlazoOrdinario > 40 then
    .determinado false
  else if prorrogaDiasSolicitados = 0 then
    .determinado true
  else if !existeCausaProrroga || prorrogaDiasSolicitados > maxProrroga then
    .determinado false
  else
    .indeterminadoL4 "prórroga judicial por ausencia, bienes en distintas provincias o grave motivo sujeta a apreciación judicial (≤ 1 año civil, art. 1255 CC)"

/-- Descomposición exacta de una donación bajo el art. 1417 CC (eficaz hasta USD 800; nula en el exceso). -/
structure EfectoDonacionArt1417CC where
  montoEficazUsd     : Nat
  montoNuloExcesoUsd : Nat
  deriving DecidableEq, Repr

/-- Art. 1417 CC: la donación sin insinuación judicial no es nula en su totalidad, sino eficaz hasta
    USD 800 y nula únicamente en el exceso (`montoEficazUsd + montoNuloExcesoUsd = valorUsd`). -/
def efectoDonacionSinInsinuacionArt1417CC (valorUsd : Nat) (tieneInsinuacionJudicial : Bool) : EfectoDonacionArt1417CC :=
  if tieneInsinuacionJudicial || valorUsd ≤ 800 then
    { montoEficazUsd := valorUsd, montoNuloExcesoUsd := 0 }
  else
    { montoEficazUsd := 800, montoNuloExcesoUsd := valorUsd - 800 }

/-- Art. 1809 CC: prescripción de acción de rebaja de precio (12 meses muebles / 18 meses bienes raíces,
    contrastada frente al vencimiento del aniversario civil conforme arts. 33–35 CC). -/
def accionRebajaPrecioVigenteArt1809CC (esInmueble : Bool) (dentroDeAniversarioLegal : Bool) (mesesCompletos : Nat) : Bool :=
  if esInmueble then
    (mesesCompletos < 18) || (mesesCompletos = 18 && dentroDeAniversarioLegal)
  else
    (mesesCompletos < 12) || (mesesCompletos = 12 && dentroDeAniversarioLegal)

/-- Art. 2311 CC: solemnidad de la hipoteca (debe otorgarse por escritura pública). -/
def hipotecaValidaArt2311CC (esEscrituraPublica : Bool) : Bool :=
  esEscrituraPublica

/-- Art. 1002, 1005, 1634, 1892, 2374 num. 3 y 2410 CC: crédito de primera clase por gastos de la
    enfermedad de que falleció el deudor (≤ 6 meses preferente; > 6 meses el juez fija prudencialmente → L4). -/
def creditoEnfermedadPrimeraClaseArt2374CC (esEnfermedadFallecimiento : Bool) (mesesCompletos : Nat) : Eval5D Bool :=
  if !esEnfermedadFallecimiento then
    .determinado false
  else if mesesCompletos > 6 then
    .indeterminadoL4 "enfermedad > 6 meses: el juez fija prudencialmente la cantidad preferente (art. 2374 num. 3 CC)"
  else
    .determinado true

/-- Teorema universal: el tope de patrimonio familiar art. 843 crece exactamente en USD 4.000 por cada hijo adicional. -/
theorem f5d_cc_art843_crecimiento_por_hijo :
    ∀ h : Nat, cuantiaMaximaPatrimonioFamiliarArt843CC (h + 1) = cuantiaMaximaPatrimonioFamiliarArt843CC h + 4000 := by
  intro h
  unfold cuantiaMaximaPatrimonioFamiliarArt843CC
  omega

/-- Teorema universal: la nulidad parcial del art. 1417 CC conserva exactamente el valor total (`eficaz + nulo = valor`). -/
theorem f5d_cc_art1417_conservacion_nulidad_parcial :
    ∀ (v : Nat) (ins : Bool),
      (efectoDonacionSinInsinuacionArt1417CC v ins).montoEficazUsd +
      (efectoDonacionSinInsinuacionArt1417CC v ins).montoNuloExcesoUsd = v := by
  intro v ins
  unfold efectoDonacionSinInsinuacionArt1417CC
  cases ins with
  | true => simp
  | false =>
      by_cases h : v ≤ 800
      · simp [h]
      · simp [h]
        omega

/-- Teorema universal: la adopción del art. 316 exige estrictamente edad > 30 para cualquier menor (`< 18`). -/
theorem f5d_cc_art316_adopcion_menores_30_rechazada :
    ∀ (e m : Nat), m < 18 → e ≤ 30 →
      adopcionAdmisibleArt316_317CC e m true true false true = .determinado false := by
  intro e m hm he
  unfold adopcionAdmisibleArt316_317CC
  have hmnot : ¬(m ≥ 18) := Nat.not_le.mpr hm
  have henot : ¬(e > 30) := Nat.not_lt.mpr he
  simp [hmnot, henot]

/-- Testigos de frontera del Código Civil (arts. 95, 110, 124, 223, 316–317, 539, 754, 843–846, 1255, 1417, 1809, 2311, 2374). -/
theorem f5d_cc_fronteras_ampliadas :
    accionDivorcioVigenteArt124CC .causal1Adulterio .conocimientoConyugePerjudicado 365 false = .determinado true ∧
    accionDivorcioVigenteArt124CC .causal1Adulterio .conocimientoConyugePerjudicado 366 true = .determinado true ∧
    accionDivorcioVigenteArt124CC .causal1Adulterio .conocimientoConyugePerjudicado 366 false = .determinado false ∧
    accionDivorcioVigenteArt124CC .causal9AbandonoInjustificado .realizacionDelHecho 100 false =
      .indeterminadoL4 "art. 124 CC no asigna expresamente hito inicial para las causales 8 y 9 del art. 110 CC" ∧
    presuncionEstabilidadUnionHechoArt223CC 20 22 2 true true = .determinado true ∧
    presuncionEstabilidadUnionHechoArt223CC 20 22 2 true false = .determinado false ∧
    adopcionAdmisibleArt316_317CC 35 18 true true false true =
      .entradaInvalida "el adoptado bajo el supuesto ordinario del art. 316 CC debe ser menor de 18 años" ∧
    plazoExcusaTutorArt539CC true true 0 = .determinado 30 ∧
    plazoExcusaTutorArt539CC false true 100 = .determinado 38 ∧
    condicionFideicomisoFallidaArt754CC 15 false = false ∧
    condicionFideicomisoFallidaArt754CC 16 false = true ∧
    condicionFideicomisoFallidaArt754CC 25 true = false ∧
    patrimonioFamiliarValidoArt843_846CC 56000 2 3 10 = true ∧
    patrimonioFamiliarValidoArt843_846CC 56001 2 3 10 = false ∧
    plazoDeliberacionHerenciaValidoArt1255CC 40 0 false false = .determinado true ∧
    plazoDeliberacionHerenciaValidoArt1255CC 40 366 true true =
      .indeterminadoL4 "prórroga judicial por ausencia, bienes en distintas provincias o grave motivo sujeta a apreciación judicial (≤ 1 año civil, art. 1255 CC)" ∧
    plazoDeliberacionHerenciaValidoArt1255CC 40 366 false true = .determinado false ∧
    efectoDonacionSinInsinuacionArt1417CC 801 false = { montoEficazUsd := 800, montoNuloExcesoUsd := 1 } ∧
    accionRebajaPrecioVigenteArt1809CC false true 12 = true ∧
    accionRebajaPrecioVigenteArt1809CC true true 18 = true ∧
    hipotecaValidaArt2311CC true = true ∧
    hipotecaValidaArt2311CC false = false ∧
    creditoEnfermedadPrimeraClaseArt2374CC false 3 = .determinado false ∧
    creditoEnfermedadPrimeraClaseArt2374CC true 6 = .determinado true ∧
    creditoEnfermedadPrimeraClaseArt2374CC true 7 =
      .indeterminadoL4 "enfermedad > 6 meses: el juez fija prudencialmente la cantidad preferente (art. 2374 num. 3 CC)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del Código Civil son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_cc_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_cc.length = 26 ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-civil» anclasNuevas5D_cc = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_cc.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cc.map Prod.fst) anclasPreviasA1A6_cc = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cc.map Prod.fst) (anclasNuevas_cc.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
