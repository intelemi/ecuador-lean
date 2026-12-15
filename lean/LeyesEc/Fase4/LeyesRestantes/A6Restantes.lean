-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.LeyesRestantes.Base4D
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C18
import LeyesEc.Corpus.C20
import LeyesEc.Corpus.C21

/-!
# LeyesEc.Fase4.LeyesRestantes.A6Restantes — 10 leyes sustantivas restantes de A6

Modela reglas operativas verificadas frente a `corpus/articulos/` para 10 leyes sectoriales
económicas y sociales sin motor previo en A6.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-tierras-rurales-y-territorios-ancestrales`. -/
def anclas4D_a6_01 : List (String × Nat) := [("art-63", 63), ("art-103", 103)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-del-regimen-de-la-soberania-alimentaria`. -/
def anclas4D_a6_02 : List (String × Nat) := [("art-6", 5), ("art-16", 15)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-de-turismo`. -/
def anclas4D_a6_03 : List (String × Nat) := [("art-26", 26), ("art-31", 31), ("art-52", 53)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-eficiencia-energetica`. -/
def anclas4D_a6_04 : List (String × Nat) := [("art-10", 9), ("art-15", 15)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-competitividad-energetica`. -/
def anclas4D_a6_05 : List (String × Nat) := [("art-18", 17), ("disposicion-general-segunda", 27)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-economia-circular-inclusiva`. -/
def anclas4D_a6_06 : List (String × Nat) := [("art-27", 26), ("art-53", 52)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d`. -/
def anclas4D_a6_07 : List (String × Nat) := [("art-9", 8), ("art-12", 11), ("art-21", 20), ("art-22", 21)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc`. -/
def anclas4D_a6_08 : List (String × Nat) := [("art-17", 16), ("art-18", 17), ("art-22", 21)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen`. -/
def anclas4D_a6_09 : List (String × Nat) := [("art-24", 23), ("art-25", 24), ("art-26", 25), ("art-27", 26)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-alimentacion-escolar`. -/
def anclas4D_a6_10 : List (String × Nat) := [("art-21", 20), ("art-24", 23)]
/-- Total derivado de anclas de vigencia en `a6`. -/
def totalAnclas4D_a6 : Nat := anclas4D_a6_01.length + anclas4D_a6_02.length + anclas4D_a6_03.length + anclas4D_a6_04.length + anclas4D_a6_05.length + anclas4D_a6_06.length + anclas4D_a6_07.length + anclas4D_a6_08.length + anclas4D_a6_09.length + anclas4D_a6_10.length
/-- Slugs de las leyes sustantivas cubiertas en `a6`. -/
def slugs4D_a6 : List String := ["ley-organica-de-tierras-rurales-y-territorios-ancestrales", "ley-organica-del-regimen-de-la-soberania-alimentaria", "ley-de-turismo", "ley-organica-de-eficiencia-energetica", "ley-organica-de-competitividad-energetica", "ley-organica-de-economia-circular-inclusiva", "ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d", "ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc", "ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen", "ley-organica-de-alimentacion-escolar"]

/-- Fases escalonadas de prohibición de plásticos de un solo uso (art. 9: 12, 24 y 36 meses). -/
inductive FasePlasticoArt9 where
  | fase12Meses  -- áreas protegidas, publicidad/recibos, sorbetes
  | fase24Meses  -- bolsas acarreo sin reciclado, microplásticos, poliestireno sin reciclado
  | fase36Meses  -- resto de bolsas/envoltorios, platos/vasos/utensilios no reciclables
  deriving DecidableEq, Repr

/-- Categoría de usuario final para medidor único bidireccional ERNC (Competitividad Energética DG 2.ª). -/
inductive UsuarioErncDG2 where
  | residencial
  | centroEducativo
  | centroDeportivo
  | comercialOIndustrial
  deriving DecidableEq, Repr

/-- Tierras Rurales art. 63 lit. a): prohíbe adjudicación a extranjeros en franja ≤ 20 km fronterizos,
    áreas de seguridad, áreas protegidas o sin estatus migratorio permanente; otras causales b–g en L4 si no constan. -/
def tierrasRuralesAdjudicableExtranjero
    (distanciaFronteraKm : Nat) (enAreaSeguridad enAreaProtegida estatusMigratorioPermite : Bool)
    (libreDeOtrasProhibicionesBG : Option Bool) : Eval4D Bool :=
  if distanciaFronteraKm ≤ 20 || enAreaSeguridad || enAreaProtegida || !estatusMigratorioPermite then
    .determinado false
  else match libreDeOtrasProhibicionesBG with
    | some ok => .determinado ok
    | none    => .indeterminadoL4 "Requiere verificar ausencia de causales subjetivas b)–g) del art. 63"

/-- Tierras Rurales art. 103: plazo máximo ordinario condicionado (12 meses iniciales + 6 adicionales = 18 meses
    tras incumplimiento del plazo inicial; abstención L4 ante caso fortuito o fuerza mayor). -/
def tierrasRuralesPlazoCorrectivoMeses (incumplioPlazoInicial casoFortuitoOFuerzaMayor : Bool) : Eval4D Nat :=
  if casoFortuitoOFuerzaMayor then
    .indeterminadoL4 "Art. 103 excepciona expresamente caso fortuito o fuerza mayor debidamente comprobados"
  else if incumplioPlazoInicial then .determinado (12 + 6)
  else .determinado 12

/-- Soberanía Alimentaria art. 16: zonas en áreas protegidas nunca pueden regularizarse (`false`);
    fuera de ellas, sin solicitud dentro del año legal procede reversión (`false`), y con solicitud oportuna
    la regularización queda sujeta a trámite administrativo (`.indeterminadoL4`). -/
def soberaniaCamaroneraRegularizable
    (enAreaProtegida : Bool) (solicitoEnPlazoAnioLegal : Option Bool) : Eval4D Bool :=
  if enAreaProtegida then .determinado false
  else match solicitoEnPlazoAnioLegal with
    | some false => .determinado false
    | some true  => .indeterminadoL4 "Solicitud oportuna sujeta a verificación y resolución administrativa de regularización"
    | none       => .indeterminadoL4 "No consta si se presentó solicitud dentro del plazo de un año legal"

/-- Ley de Turismo art. 52: multas en USD ([100,200] información/precios; [1000,5000] calidad/contratos).
    En reincidencia la duplicación es facultativa («podrá duplicarse» → requiere decisión o `.indeterminadoL4`). -/
def turismoMultaRangoUsd
    (esCalidadOContrato reincidencia : Bool) (autoridadEjerceDuplicacion : Option Bool) : Eval4D (Nat × Nat) :=
  let (mn, mx) := if esCalidadOContrato then (1000, 5000) else (100, 200)
  if !reincidencia then .determinado (mn, mx)
  else match autoridadEjerceDuplicacion with
    | some true  => .determinado (mn * 2, mx * 2)
    | some false => .determinado (mn, mx)
    | none       => .indeterminadoL4 "Art. 52 establece potestad discrecional («podrá duplicarse») en reincidencia"

/-- Eficiencia Energética art. 10: horizonte PLANEE de 10 años y actualización cada 2 años. -/
def eficienciaPlaneeHorizonteYActualizacion : Nat × Nat := (10, 2)

/-- Eficiencia Energética art. 15: categorización de consumidores remitida expresamente al reglamento (L4). -/
def eficienciaCategoriaConsumidor (_consumoKwh : Nat) : Eval4D String :=
  .indeterminadoL4 "Los rangos de clasificación de grandes/medianos/pequeños consumidores se remiten al reglamento (art. 15)"

/-- Competitividad Energética art. 18: suma exacta de utilidades en generadores privados/mixtos (3 % + 12 % = 15 %). -/
def competitividadUtilidadesTotalPct : Nat := 3 + 12

/-- Competitividad Energética DG 2.ª: único medidor bidireccional aplica exclusivamente a usuarios
    residenciales, centros educativos o deportivos con autoabastecimiento ERNC hasta 75 kW. -/
def competitividadMedidorUnicoErnc
    (usuario : UsuarioErncDG2) (esAutoabastecimientoErnc : Bool) (potenciaKw : Nat) : Eval4D Bool :=
  let habilitado := match usuario with
    | .residencial => true
    | .centroEducativo => true
    | .centroDeportivo => true
    | .comercialOIndustrial => false
  .determinado (habilitado && esAutoabastecimientoErnc && potenciaKw ≤ 75)

/-- Economía Circular art. 53 num. 1: plazo máximo de subsanación de 120 días para infracciones leves. -/
def economiaCircularPlazoSubsanacionDias : Nat := 120

/-- Economía Circular art. 53 num. 2: multa exacta del 10 % del daño técnico para infracciones graves. -/
def economiaCircularMultaGravePct : Q4D := { num := 10, den := 100 }

/-- Plásticos de un Solo Uso art. 9: vigencia de prohibición discriminada por fase legal (12, 24 o 36 meses). -/
def plasticosProhibicionVigentePorFase (fase : FasePlasticoArt9) (mesesDesdeVigencia : Nat) : Eval4D Bool :=
  match fase with
  | .fase12Meses => .determinado (mesesDesdeVigencia ≥ 12)
  | .fase24Meses => .determinado (mesesDesdeVigencia ≥ 24)
  | .fase36Meses => .determinado (mesesDesdeVigencia ≥ 36)

/-- Palma Aceitera art. 18: bandas contiguas y disjuntas de multa en SBU (`1`: [1,3]; `2`: [4,6]; `3`: [7,9]). -/
def palmaAceiteraRangoSbu (nivel : Nat) : Eval4D (Nat × Nat) :=
  match nivel with
  | 1 => .determinado (1, 3)
  | 2 => .determinado (4, 6)
  | 3 => .determinado (7, 9)
  | _ => .entradaInvalida "Nivel de infracción fuera de {1=leve, 2=grave, 3=muy grave}"

/-- Pérdida y Desperdicio de Alimentos arts. 24–27: exclusión absoluta EPS (`0`) y multas exactas (`1/2`, `1`, `2` SBU). -/
def desperdicioAlimentosMultaSbu (nivel : Nat) (perteneceEps : Bool) : Eval4D Q4D :=
  if perteneceEps then .determinado { num := 0, den := 2 }
  else match nivel with
  | 1 => .determinado { num := 1, den := 2 }
  | 2 => .determinado { num := 2, den := 2 }
  | 3 => .determinado { num := 4, den := 2 }
  | _ => .entradaInvalida "Nivel fuera de {1=leve, 2=grave, 3=muy grave}"

/-- Alimentación Escolar art. 21: cuota mínima del 35 % para agricultura familiar campesina condicionada
    separadamente a existencia de oferta local suficiente Y garantía de calidad del producto. -/
def alimentacionEscolarCumpleCuota35
    (montoCampesino montoTotal : Nat) (existeOfertaLocal garantizaCalidad : Bool) : Eval4D Bool :=
  if montoTotal == 0 then .entradaInvalida "El monto financiero asignado debe ser positivo"
  else if !(existeOfertaLocal && garantizaCalidad) then
    .indeterminadoL4 "Art. 21 condiciona la cuota del 35 % a oferta local necesaria y garantía de calidad"
  else .determinado (montoCampesino * 100 ≥ montoTotal * 35)

/-- Certifica en kernel (`decide +kernel`) que las 26 anclas de las 10 leyes de `a6` existen en su índice exacto y en estado `.vigente`. -/
theorem f4d_a6_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-tierras-rurales-y-territorios-ancestrales» anclas4D_a6_01 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-del-regimen-de-la-soberania-alimentaria» anclas4D_a6_02 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-turismo» anclas4D_a6_03 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-eficiencia-energetica» anclas4D_a6_04 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-competitividad-energetica» anclas4D_a6_05 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-economia-circular-inclusiva» anclas4D_a6_06 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d» anclas4D_a6_07 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc» anclas4D_a6_08 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen» anclas4D_a6_09 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-alimentacion-escolar» anclas4D_a6_10 = true := by
  decide +kernel

/-- Certifica Tierras Rurales (arts. 63 y 103 con área protegida y fuerza mayor L4) y Competitividad Energética (art. 18 y DG 2.ª por usuario). -/
theorem f4d_a6_tierras_y_competitividad_exactos :
    tierrasRuralesPlazoCorrectivoMeses true false = .determinado 18 ∧
    tierrasRuralesPlazoCorrectivoMeses false false = .determinado 12 ∧
    tierrasRuralesPlazoCorrectivoMeses true true =
      .indeterminadoL4 "Art. 103 excepciona expresamente caso fortuito o fuerza mayor debidamente comprobados" ∧
    tierrasRuralesAdjudicableExtranjero 20 false false true (some true) = .determinado false ∧
    tierrasRuralesAdjudicableExtranjero 21 false true true (some true) = .determinado false ∧
    tierrasRuralesAdjudicableExtranjero 21 false false true (some true) = .determinado true ∧
    competitividadUtilidadesTotalPct = 15 ∧
    competitividadMedidorUnicoErnc .residencial true 75 = .determinado true ∧
    competitividadMedidorUnicoErnc .comercialOIndustrial true 50 = .determinado false ∧
    competitividadMedidorUnicoErnc .residencial true 76 = .determinado false := by
  decide +kernel

/-- Certifica Palma Aceitera (art. 18), Desperdicio de Alimentos (arts. 24–27), Turismo (duplicación facultativa art. 52), Economía Circular (art. 53) y Plásticos (3 fases art. 9). -/
theorem f4d_a6_palma_desperdicio_turismo_circular_y_plasticos :
    palmaAceiteraRangoSbu 1 = .determinado (1, 3) ∧
    palmaAceiteraRangoSbu 2 = .determinado (4, 6) ∧
    palmaAceiteraRangoSbu 3 = .determinado (7, 9) ∧
    desperdicioAlimentosMultaSbu 1 false = .determinado { num := 1, den := 2 } ∧
    desperdicioAlimentosMultaSbu 3 true = .determinado { num := 0, den := 2 } ∧
    turismoMultaRangoUsd false true (some false) = .determinado (100, 200) ∧
    turismoMultaRangoUsd false true (some true) = .determinado (200, 400) ∧
    turismoMultaRangoUsd true true none =
      .indeterminadoL4 "Art. 52 establece potestad discrecional («podrá duplicarse») en reincidencia" ∧
    economiaCircularPlazoSubsanacionDias = 120 ∧
    economiaCircularMultaGravePct = { num := 10, den := 100 } ∧
    plasticosProhibicionVigentePorFase .fase12Meses 12 = .determinado true ∧
    plasticosProhibicionVigentePorFase .fase24Meses 12 = .determinado false ∧
    plasticosProhibicionVigentePorFase .fase24Meses 24 = .determinado true ∧
    plasticosProhibicionVigentePorFase .fase36Meses 35 = .determinado false ∧
    plasticosProhibicionVigentePorFase .fase36Meses 36 = .determinado true := by
  decide +kernel

/-- Certifica Alimentación Escolar (oferta y calidad separadas, art. 21), Eficiencia Energética (arts. 10/15) y Soberanía Alimentaria (art. 16). -/
theorem f4d_a6_alimentacion_eficiencia_y_soberania :
    alimentacionEscolarCumpleCuota35 35 100 true true = .determinado true ∧
    alimentacionEscolarCumpleCuota35 35 100 true false =
      .indeterminadoL4 "Art. 21 condiciona la cuota del 35 % a oferta local necesaria y garantía de calidad" ∧
    eficienciaPlaneeHorizonteYActualizacion = (10, 2) ∧
    eficienciaCategoriaConsumidor 5000 =
      .indeterminadoL4 "Los rangos de clasificación de grandes/medianos/pequeños consumidores se remiten al reglamento (art. 15)" ∧
    soberaniaCamaroneraRegularizable true (some true) = .determinado false ∧
    soberaniaCamaroneraRegularizable false (some false) = .determinado false ∧
    soberaniaCamaroneraRegularizable false (some true) =
      .indeterminadoL4 "Solicitud oportuna sujeta a verificación y resolución administrativa de regularización" := by
  decide +kernel

end LeyesEc.Fase4
