-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.GrupoACierre.Base5C
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C20
import LeyesEc.Corpus.C21

/-!
# LeyesEc.Fase5.GrupoACierre.A6GrupoA — 10 leyes sustantivas restantes de A6

Cierra el 100 % del Grupo A en el Área A6 (`10` en Fase 4D + `10` en Fase 5C = `20/20`).
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc

/-- Anclas `.vigente` verificadas en kernel para `ley-de-produccion-importacion-comercializacion-y-expendio-de-me`. -/
def anclas5C_a6_01 : List (String × Nat) := [("art-14", 13), ("art-16", 15), ("art-21", 20), ("art-23", 22), ("art-24", 23), ("art-26", 25)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-de-extincion-de-universidades-y-escuelas-politecnica`. -/
def anclas5C_a6_02 : List (String × Nat) := [("art-3", 2), ("art-4", 3), ("art-12", 11), ("disposicion-transitoria-primera", 26)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-el-fortalecimiento-de-las-actividades-turistica`. -/
def anclas5C_a6_03 : List (String × Nat) := [("art-13", 12), ("disposicion-general-primera", 38), ("disposicion-transitoria-segunda", 47), ("disposicion-transitoria-sexta", 51), ("disposicion-transitoria-novena", 54)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-el-fortalecimiento-de-las-areas-protegidas`. -/
def anclas5C_a6_04 : List (String × Nat) := [("art-4", 3), ("disposicion-general-primera", 8), ("disposicion-transitoria-segunda", 12), ("disposicion-transitoria-tercera", 13), ("disposicion-transitoria-cuarta", 14)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia`. -/
def anclas5C_a6_05 : List (String × Nat) := [("art-5", 4), ("art-7", 6), ("art-10", 9), ("art-14", 13)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-la-atencion-integral-del-cancer`. -/
def anclas5C_a6_06 : List (String × Nat) := [("art-5", 4), ("art-6", 5), ("art-51", 50), ("disposicion-transitoria-primera", 67)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion`. -/
def anclas5C_a6_07 : List (String × Nat) := [("art-11", 10), ("disposicion-transitoria-primera", 22), ("disposicion-transitoria-segunda", 23), ("disposicion-transitoria-cuarta", 25), ("disposicion-transitoria-decima-segunda", 33)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador`. -/
def anclas5C_a6_08 : List (String × Nat) := [("art-11", 10), ("art-13", 12), ("disposicion-general-primera", 35), ("disposicion-transitoria-unica", 37)]
/-- Anclas `.vigente` verificadas en kernel para `ley-para-formulacion-fabricacion-importacion-comercializacion`. -/
def anclas5C_a6_09 : List (String × Nat) := [("art-14", 13), ("art-15", 14), ("art-16", 15), ("art-31", 30), ("art-33", 32)]
/-- Anclas `.vigente` verificadas en kernel para `ley-para-la-concesion-de-la-loteria-del-futbol`. -/
def anclas5C_a6_10 : List (String × Nat) := [("art-12", 11), ("art-14", 13), ("art-15", 14), ("art-16", 15), ("art-17", 16)]
/-- Total derivado de anclas `.vigente` verificadas en `a6`. -/
def totalAnclas5C_a6 : Nat := anclas5C_a6_01.length + anclas5C_a6_02.length + anclas5C_a6_03.length + anclas5C_a6_04.length + anclas5C_a6_05.length + anclas5C_a6_06.length + anclas5C_a6_07.length + anclas5C_a6_08.length + anclas5C_a6_09.length + anclas5C_a6_10.length
/-- Slugs de las leyes sustantivas del Grupo A cerradas en `a6`. -/
def slugs5C_a6 : List String := ["ley-de-produccion-importacion-comercializacion-y-expendio-de-me", "ley-organica-de-extincion-de-universidades-y-escuelas-politecnica", "ley-organica-para-el-fortalecimiento-de-las-actividades-turistica", "ley-organica-para-el-fortalecimiento-de-las-areas-protegidas", "ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia", "ley-organica-para-la-atencion-integral-del-cancer", "ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion", "ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador", "ley-para-formulacion-fabricacion-importacion-comercializacion", "ley-para-la-concesion-de-la-loteria-del-futbol"]

/-- Medicamentos Genéricos art. 21: prohíbe venta/recepción en sector público con expiración < 12 meses (salvo degradables). -/
def medicamentosGenericosExpiracionSectorPublico (mesesHastaExpiracion : Nat) (degradablePorNaturaleza : Bool) : Eval5C Bool :=
  .determinado (degradablePorNaturaleza || mesesHastaExpiracion ≥ 12)

/-- Sanción tipada del art. 23 de Medicamentos Genéricos (separa multa de suspensión). -/
inductive SancionMedicamentosArt23 where
  | multaUsd (monto : Nat)
  deriving DecidableEq, Repr

/-- Medicamentos Genéricos art. 23: distingue explícitamente `0` (inválida), `1.ª` ocasión (`25..50 USD`),
    `2.ª` ocasión (`2×`), `3.ª` ocasión (suspensión discrecional 30..90 d → `.indeterminadoL4`) y `≥ 4.ª` ocasión (`.indeterminadoL4`). -/
def medicamentosGenericosSancionArt23 (numeroOcasion multaBaseUsd : Nat) : Eval5C SancionMedicamentosArt23 :=
  if multaBaseUsd < 25 || multaBaseUsd > 50 then
    .entradaInvalida "La multa base del art. 23 debe ubicarse entre 25 y 50 USD"
  else
    match numeroOcasion with
    | 0 => .entradaInvalida "El número de ocasión sancionatoria debe ser al menos 1"
    | 1 => .determinado (.multaUsd multaBaseUsd)
    | 2 => .determinado (.multaUsd (multaBaseUsd * 2))
    | 3 => .indeterminadoL4 "Art. 23 tercera ocasión impone suspensión profesional de 30 a 90 días (graduación discrecional)"
    | _ => .indeterminadoL4 "Art. 23 no fija sanción escalonada explícita más allá de la tercera ocasión"

/-- Extinción de Universidades arts. 3, 4 y DT 1.ª: archivos ≤ 30 d, fideicomiso ≤ 45 d, extinción ≤ 60 d,
    y plazo de liquidación de 3 años iniciales más hasta 2 prórrogas expresamente autorizadas por la junta (`≤ 3 + 3 * prorrogas`). -/
def extincionUniversidadesPlazosFideicomiso
    (diasArchivos diasFideicomiso diasExtincion aniosLiquidacion prorrogasAutorizadasJunta : Nat) : Eval5C Bool :=
  .determinado (
    diasArchivos ≤ 30 &&
    diasFideicomiso ≤ 45 &&
    diasExtincion ≤ 60 &&
    prorrogasAutorizadasJunta ≤ 2 &&
    aniosLiquidacion ≤ 3 + 3 * prorrogasAutorizadasJunta
  )

/-- Extinción de Universidades art. 12: extinción de acreencias no reclamadas en > 60 d, exceptuando trabajadores y sector público. -/
def extincionUniversidadesAcreenciaExtinguible (diasSinReclamo : Nat) (esTrabajadorOSectorPublico : Bool) : Eval5C Bool :=
  .determinado (!esTrabajadorOSectorPublico && diasSinReclamo > 60)

/-- Fortalecimiento Actividades Turísticas DT 2.ª: tasa `5 %` sobre combustible de aviación bajo convención
    base 2024 = `5 %`, reduciendo `1 pp/año` hasta `0 %` en 2029 (o mantiene `5 %` con descuento por decreto ejecutivo). -/
def fortalecimientoTurismoTasaCombustibleAviacion (anio : Nat) (conDescuentoDecreto : Bool) : Eval5C Q5C :=
  if anio < 2024 then .entradaInvalida "La escala de la DT 2.ª rige a partir del año 2024"
  else if conDescuentoDecreto then .determinado { num := 5, den := 100 }
  else
    let trans := anio - 2024
    let tasa := if trans ≥ 5 then 0 else 5 - trans
    .determinado { num := tasa, den := 100 }

/-- Fortalecimiento Actividades Turísticas art. 13: tarifa IVA `8 %` condicionada a actividad turística,
    fecha comprendida en Decreto Ejecutivo, dictamen favorable MEF y tope anual ≤ 12 días. -/
def fortalecimientoTurismoIvaFeriado8Pct
    (diasAnualesReducidos : Nat)
    (esActividadTuristica fechaEnDecretoEjecutivo dictamenMefFavorable : Bool) : Eval5C Q5C :=
  if diasAnualesReducidos > 12 then
    .entradaInvalida "Art. 13 prohíbe superar 12 días anuales totales de reducción del IVA"
  else if !esActividadTuristica then
    .entradaInvalida "Art. 13 restringe la tarifa reducida del 8 % a actividades turísticas"
  else if dictamenMefFavorable && fechaEnDecretoEjecutivo then
    .determinado { num := 8, den := 100 }
  else
    .indeterminadoL4 "Art. 13 exige dictamen favorable del MEF y Decreto Ejecutivo vigente para las fechas"

/-- Fortalecimiento Áreas Protegidas art. 4 y DT 2.ª/3.ª/4.ª: prohíbe absolutamente la privatización
    (sin excluir la gestión privada contractual autorizada) y verifica plazos (≤ 45 d reglamento, ≤ 12 m implementación). -/
def areasProtegidasNoPrivatizacionYPlazos
    (implicaPrivatizacion gestionPrivadaContractualAutorizada : Bool)
    (diasReglamento mesesImpl : Nat) : Eval5C Bool :=
  let _ := gestionPrivadaContractualAutorizada
  .determinado (!implicaPrivatizacion && diasReglamento ≤ 45 && mesesImpl ≤ 12)

/-- Minería y Energía art. 5 (reforma art. 34 Ley de Minería): distingue el primer pago (dentro de 30 días del
    otorgamiento a prorrata del año calendario → `.indeterminadoL4`, no restringido a marzo) de la renovación anual
    (única y exclusivamente hasta marzo sin prórroga). La tarifa `2 %` (`20/1000`) de pequeña minería exige actividades
    simultáneas de exploración-explotación; régimen general: `25/1000` (años 1–4 expl.), `50/1000` (> 4), `100/1000` (explotación). -/
def mineriaPatenteConservacion
    (esPrimerPago : Bool) (diasDesdeOtorgamiento mesPago anioExploracion : Nat)
    (enExplotacion esPequenaMineria actividadesSimultaneasPm : Bool) : Eval5C Q5C :=
  if esPrimerPago then
    if diasDesdeOtorgamiento > 30 then
      .entradaInvalida "Art. 5 (art. 34 LM): el primer pago debe efectuarse dentro de 30 días del otorgamiento"
    else
      .indeterminadoL4 "Art. 5 (art. 34 LM): primer pago dentro de 30 días se liquida a prorrata del año calendario"
  else if mesPago == 0 || mesPago > 12 then
    .entradaInvalida "Mes de pago fuera de 1..12"
  else if mesPago > 3 then
    .entradaInvalida "Art. 5 (art. 34 LM): renovación anual única y exclusivamente hasta marzo sin prórroga"
  else if esPequenaMineria && actividadesSimultaneasPm then
    .determinado { num := 20, den := 1000 }
  else if enExplotacion then
    .determinado { num := 100, den := 1000 }
  else if anioExploracion == 0 then
    .entradaInvalida "El año de exploración debe ser positivo"
  else if anioExploracion ≤ 4 then
    .determinado { num := 25, den := 1000 }
  else
    .determinado { num := 50, den := 1000 }

/-- Minería y Energía arts. 7 y 10: exploración inicial ≤ 4 a, avanzada ≤ 11 a (total ≤ 15 a); pequeña minería regalía fija `3 %`,
    régimen general entre `3 %` y `8 %` según reglamento → `.indeterminadoL4`. -/
def mineriaExploracion15AniosYRegalia (aniosInicial aniosAvanzada : Nat) (esPequenaMineria : Bool) : Eval5C Q5C :=
  if aniosInicial > 4 || aniosAvanzada > 11 || aniosInicial + aniosAvanzada > 15 then
    .entradaInvalida "Excede plazos máximos del art. 7 (4 inicial, 11 avanzada, 15 total)"
  else if esPequenaMineria then .determinado { num := 3, den := 100 }
  else .indeterminadoL4 "Art. 10 fija tarifa de regalía entre 3 % y 8 % conforme a criterios progresivos del reglamento"

/-- Atención Integral del Cáncer art. 6: derecho al olvido oncológico contado desde la finalización del
    tratamiento con intención curativa sin recaída (`≥ 5` años general; `≥ 3` años si diagnóstico `< 18` años). -/
def cancerDerechoOlvidoOncologico
    (edadDiagnostico aniosDesdeFinTratamientoCurativo : Nat)
    (tratamientoCurativoFinalizado sinRecaida : Bool) : Eval5C Bool :=
  if !tratamientoCurativoFinalizado || !sinRecaida then .determinado false
  else if edadDiagnostico < 18 then .determinado (aniosDesdeFinTratamientoCurativo ≥ 3)
  else .determinado (aniosDesdeFinTratamientoCurativo ≥ 5)

/-- Atención Integral del Cáncer art. 51: registro sanitario condicional (1 reinscripción solicitada ≥ 3 meses antes),
    con abstención `.indeterminadoL4` si no constan acreditados los requisitos técnicos, clínicos y administrativos reglamentarios. -/
def cancerRegistroCondicionalValido
    (mesesAntesVencimiento : Nat) (yaReinscrito requisitosReglamentariosAcreditados : Bool) : Eval5C Bool :=
  if yaReinscrito || mesesAntesVencimiento < 3 then .determinado false
  else if !requisitosReglamentariosAcreditados then
    .indeterminadoL4 "Art. 51 exige cumplir requisitos técnicos, clínicos y administrativos establecidos en el Reglamento"
  else .determinado true

/-- Vinculación Educación-Sector Productivo art. 11 y DT 1.ª–12.ª: subcondiciones legales de formación dual
    (fin pedagógico exclusivo, póliza obligatoria, sin tareas ajenas y reglamento ≤ 90 días). -/
def formacionDualRegimenAcademicoYPlazos
    (finPedagogicoExclusivo tienePolizaAccidentes tareasAjenasFormacion : Bool) (diasReglamento : Nat) : Eval5C Bool :=
  .determinado (finPedagogicoExclusivo && tienePolizaAccidentes && !tareasAjenasFormacion && diasReglamento ≤ 90)

/-- Malnutrición arts. 11 y 13: población destinataria (< 6 años o gestante/lactante en territorio nacional)
    con abstención `.indeterminadoL4` cuando la focalización concreta reglamentaria aún no está acreditada. -/
def malnutricionPaquetePriorizadoElegible
    (edadAnios : Nat)
    (esGestanteOLactante enTerritorioNacional focalizacionReglamentariaAcreditada : Bool) : Eval5C Bool :=
  if !enTerritorioNacional || !(esGestanteOLactante || edadAnios < 6) then .determinado false
  else if !focalizacionReglamentariaAcreditada then
    .indeterminadoL4 "Art. 11 sujeta la entrega del Paquete Priorizado a criterios de focalización reglamentarios"
  else .determinado true

/-- Plaguicidas arts. 14, 15, 16 y 31: apelación ≤ 8 d, vigencia registral ≤ 5 a, asesor agrónomo colegiado en libre
    ejercicio con ≥ 3 a de experiencia; tasa de registro = 2 SBU (mantenimiento/inscripción = 1 SBU). -/
def plaguicidasRequisitosYTasasSbu
    (diasApelacion aniosVigenciaRegistro aniosExpAgronomo : Nat)
    (libreEjercicioYColegiado esRegistroProducto : Bool) : Eval5C Nat :=
  if diasApelacion > 8 then .entradaInvalida "Art. 14 fija término máximo de 8 días para apelación"
  else if aniosVigenciaRegistro > 5 then .entradaInvalida "Art. 15 fija vigencia máxima de 5 años del registro"
  else if !libreEjercicioYColegiado || aniosExpAgronomo < 3 then
    .entradaInvalida "Art. 16 exige ingeniero agrónomo colegiado en libre ejercicio con experiencia ≥ 3 años"
  else .determinado (if esRegistroProducto then 2 else 1)

/-- Plaguicidas art. 33: valida multa administrativa SBU en bandas `[15, 20]` (lits. a, e, f, g) o `[10, 20]` (lits. b, c, d). -/
def plaguicidasMultaSbuValida (multaSbu : Nat) (esBandaGrave15a20 : Bool) : Eval5C Bool :=
  if esBandaGrave15a20 then .determinado (multaSbu ≥ 15 && multaSbu ≤ 20)
  else .determinado (multaSbu ≥ 10 && multaSbu ≤ 20)

/-- Lotería del Fútbol arts. 12 y 15: comisión ≥ 15 % ingresos brutos, premios ≥ 35 % ingresos brutos
    y entrega dentro del plazo máximo de 8 días desde el depósito/recaudación. -/
def loteriaFutbolComisionYPremiosMinimos (comisionPctBrutos premiosPctBrutos diasDesdeDeposito : Nat) : Eval5C Bool :=
  if comisionPctBrutos + premiosPctBrutos > 100 then
    .entradaInvalida "Comisión más premios no pueden superar 100 % de ingresos brutos"
  else .determinado (comisionPctBrutos ≥ 15 && premiosPctBrutos ≥ 35 && diasDesdeDeposito ≤ 8)

/-- Lotería del Fútbol arts. 14, 16 y 17: verifica conservación exacta al 100 % (en décimas porcentuales = 1000)
    sobre cada una de sus tres bases de distribución diferenciadas. -/
def loteriaFutbolRepartoExacto100 : Eval5C Bool :=
  let baseArt14 := 500 + 500
  let baseArt16 := 200 + 550 + 150 + 100
  let baseArt17 := 530 + 140 + 100 + 150 + 20 + 30 + 20 + 5 + 5
  .determinado (baseArt14 == 1000 && baseArt16 == 1000 && baseArt17 == 1000)

/-- Certifica en kernel (`decide +kernel`) que las 47 anclas de las 10 leyes de A6 existen en su índice exacto y estado `.vigente`. -/
theorem f5c_a6_anclas_vigentes :
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-produccion-importacion-comercializacion-y-expendio-de-me» anclas5C_a6_01 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-de-extincion-de-universidades-y-escuelas-politecnica» anclas5C_a6_02 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-el-fortalecimiento-de-las-actividades-turistica» anclas5C_a6_03 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-el-fortalecimiento-de-las-areas-protegidas» anclas5C_a6_04 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia» anclas5C_a6_05 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-la-atencion-integral-del-cancer» anclas5C_a6_06 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion» anclas5C_a6_07 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador» anclas5C_a6_08 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-para-formulacion-fabricacion-importacion-comercializacion» anclas5C_a6_09 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-para-la-concesion-de-la-loteria-del-futbol» anclas5C_a6_10 = true := by
  decide +kernel

/-- Teorema universal A6: sin prórrogas autorizadas por la junta, `extincionUniversidadesPlazosFideicomiso`
    jamás aprueba liquidaciones > 3 años. -/
theorem f5c_a6_extincion_sin_prorroga_max_3_anios :
    ∀ (da df de al : Nat), al > 3 →
      extincionUniversidadesPlazosFideicomiso da df de al 0 = .determinado false := by
  intro da df de al hgt
  unfold extincionUniversidadesPlazosFideicomiso
  have hnot : ¬(al ≤ 3 + 3 * 0) := by omega
  simp [hnot]

/-- Teorema universal A6: en renovación anual minera (`esPrimerPago = false`), todo mes `4..12` es rechazado
    por `mineriaPatenteConservacion`, mientras el primer pago en `≤ 30` días nunca se rechaza por mes posterior a marzo. -/
theorem f5c_a6_mineria_renovacion_vs_primer_pago :
    (∀ (d mes a : Nat) (ex pm sim : Bool), 4 ≤ mes → mes ≤ 12 →
      mineriaPatenteConservacion false d mes a ex pm sim =
        .entradaInvalida "Art. 5 (art. 34 LM): renovación anual única y exclusivamente hasta marzo sin prórroga") ∧
    (∀ (d mes a : Nat) (ex pm sim : Bool), d ≤ 30 →
      mineriaPatenteConservacion true d mes a ex pm sim =
        .indeterminadoL4 "Art. 5 (art. 34 LM): primer pago dentro de 30 días se liquida a prorrata del año calendario") := by
  constructor
  · intro d mes a ex pm sim h4 h12
    unfold mineriaPatenteConservacion
    have h0 : ¬(mes == 0) := by
      cases mes with
      | zero => omega
      | succ k => simp
    have hgt12 : ¬(mes > 12) := by omega
    have hgt3 : mes > 3 := by omega
    simp [h0, hgt12, hgt3]
  · intro d mes a ex pm sim hd
    unfold mineriaPatenteConservacion
    have hgt30 : ¬(d > 30) := by omega
    simp [hgt30]

/-- Teorema universal A6: en `cancerDerechoOlvidoOncologico`, un adulto (`edad ≥ 18`) con menos de 5 años
    desde el fin del tratamiento curativo nunca obtiene `.determinado true`. -/
theorem f5c_a6_cancer_olvido_adulto_piso_5 :
    ∀ (edad anios : Nat) (fin sr : Bool), edad ≥ 18 → anios < 5 →
      cancerDerechoOlvidoOncologico edad anios fin sr = .determinado false := by
  intro edad anios fin sr hed han
  unfold cancerDerechoOlvidoOncologico
  cases fin <;> cases sr <;> simp
  have h1 : ¬(edad < 18) := by omega
  have h2 : ¬(anios ≥ 5) := by omega
  simp [h1, h2]

/-- Certifica reglas ejecutables de Medicamentos Genéricos, Extinción Universidades, Turismo, Áreas Protegidas y Minería-Energía. -/
theorem f5c_a6_medicamentos_extincion_turismo_areas_mineria :
    medicamentosGenericosExpiracionSectorPublico 12 false = .determinado true ∧
    medicamentosGenericosExpiracionSectorPublico 11 false = .determinado false ∧
    medicamentosGenericosExpiracionSectorPublico 6 true = .determinado true ∧
    medicamentosGenericosSancionArt23 0 30 = .entradaInvalida "El número de ocasión sancionatoria debe ser al menos 1" ∧
    medicamentosGenericosSancionArt23 1 30 = .determinado (.multaUsd 30) ∧
    medicamentosGenericosSancionArt23 2 30 = .determinado (.multaUsd 60) ∧
    medicamentosGenericosSancionArt23 3 30 =
      .indeterminadoL4 "Art. 23 tercera ocasión impone suspensión profesional de 30 a 90 días (graduación discrecional)" ∧
    extincionUniversidadesPlazosFideicomiso 30 45 60 9 2 = .determinado true ∧
    extincionUniversidadesPlazosFideicomiso 30 45 60 9 0 = .determinado false ∧
    extincionUniversidadesAcreenciaExtinguible 61 false = .determinado true ∧
    extincionUniversidadesAcreenciaExtinguible 61 true = .determinado false ∧
    fortalecimientoTurismoTasaCombustibleAviacion 2024 false = .determinado { num := 5, den := 100 } ∧
    fortalecimientoTurismoTasaCombustibleAviacion 2029 false = .determinado { num := 0, den := 100 } ∧
    fortalecimientoTurismoIvaFeriado8Pct 12 true true true = .determinado { num := 8, den := 100 } ∧
    fortalecimientoTurismoIvaFeriado8Pct 13 true true true =
      .entradaInvalida "Art. 13 prohíbe superar 12 días anuales totales de reducción del IVA" ∧
    areasProtegidasNoPrivatizacionYPlazos false true 45 12 = .determinado true ∧
    areasProtegidasNoPrivatizacionYPlazos true false 45 12 = .determinado false ∧
    mineriaPatenteConservacion false 0 3 4 false false false = .determinado { num := 25, den := 1000 } ∧
    mineriaPatenteConservacion false 0 3 5 false false false = .determinado { num := 50, den := 1000 } ∧
    mineriaPatenteConservacion false 0 3 1 true false false = .determinado { num := 100, den := 1000 } ∧
    mineriaPatenteConservacion false 0 3 1 false true true = .determinado { num := 20, den := 1000 } ∧
    mineriaPatenteConservacion false 0 3 1 false true false = .determinado { num := 25, den := 1000 } ∧
    mineriaPatenteConservacion true 20 4 1 false false false =
      .indeterminadoL4 "Art. 5 (art. 34 LM): primer pago dentro de 30 días se liquida a prorrata del año calendario" ∧
    mineriaExploracion15AniosYRegalia 4 11 true = .determinado { num := 3, den := 100 } := by
  decide +kernel

/-- Certifica reglas ejecutables de Cáncer, Vinculación Educación, Malnutrición, Plaguicidas y Lotería del Fútbol. -/
theorem f5c_a6_cancer_educacion_malnutricion_plaguicidas_loteria :
    cancerDerechoOlvidoOncologico 30 5 true true = .determinado true ∧
    cancerDerechoOlvidoOncologico 30 4 true true = .determinado false ∧
    cancerDerechoOlvidoOncologico 15 3 true true = .determinado true ∧
    cancerRegistroCondicionalValido 3 false true = .determinado true ∧
    cancerRegistroCondicionalValido 3 false false =
      .indeterminadoL4 "Art. 51 exige cumplir requisitos técnicos, clínicos y administrativos establecidos en el Reglamento" ∧
    formacionDualRegimenAcademicoYPlazos true true false 90 = .determinado true ∧
    formacionDualRegimenAcademicoYPlazos true true true 90 = .determinado false ∧
    malnutricionPaquetePriorizadoElegible 5 false true true = .determinado true ∧
    malnutricionPaquetePriorizadoElegible 5 false true false =
      .indeterminadoL4 "Art. 11 sujeta la entrega del Paquete Priorizado a criterios de focalización reglamentarios" ∧
    malnutricionPaquetePriorizadoElegible 6 false true true = .determinado false ∧
    plaguicidasRequisitosYTasasSbu 8 5 3 true true = .determinado 2 ∧
    plaguicidasRequisitosYTasasSbu 8 5 3 true false = .determinado 1 ∧
    plaguicidasMultaSbuValida 15 true = .determinado true ∧
    plaguicidasMultaSbuValida 14 true = .determinado false ∧
    plaguicidasMultaSbuValida 10 false = .determinado true ∧
    loteriaFutbolComisionYPremiosMinimos 15 35 8 = .determinado true ∧
    loteriaFutbolComisionYPremiosMinimos 14 35 8 = .determinado false ∧
    loteriaFutbolRepartoExacto100 = .determinado true := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
