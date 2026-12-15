-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.LeyesRestantes.Base4D
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C18
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C21

/-!
# LeyesEc.Fase4.LeyesRestantes.A5Restantes — 9 leyes sustantivas restantes de A5 + certificación `PL02`

Modela reglas operativas verificadas frente a `corpus/articulos/` para 9 leyes constitucionales,
territoriales y de derechos sin motor previo en A5, certifica formalmente `PL02` (inversión literal
de polaridad en LOREG art. 92 lit. c)) y acredita cumplimiento conjunto a ≤ 24 h en Violencia contra
las Mujeres (arts. 55 y 56, descartado como contradicción en `D4D_16`).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-regimen-especial-de-la-provincia-de-galapagos`. -/
def anclas4D_a5_01 : List (String × Nat) := [("art-29", 28), ("art-91", 90), ("art-92", 91), ("art-93", 92), ("art-95", 94), ("art-98", 97), ("art-105", 104), ("art-106", 105), ("art-107", 106), ("art-108", 107), ("art-109", 108), ("art-110", 109)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo`. -/
def anclas4D_a5_02 : List (String × Nat) := [("art-103", 120), ("art-104", 121), ("art-108", 125), ("art-109", 126), ("art-114", 131)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-del-consejo-de-participacion-ciudadana-y-control-social`. -/
def anclas4D_a5_03 : List (String × Nat) := [("art-24", 23), ("art-39", 39), ("art-56", 56), ("art-59", 59)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-la-defensoria-del-pueblo`. -/
def anclas4D_a5_04 : List (String × Nat) := [("art-17", 16), ("art-18", 17)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-la-funcion-de-transparencia-y-control-social`. -/
def anclas4D_a5_05 : List (String × Nat) := [("art-8", 7)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres`. -/
def anclas4D_a5_06 : List (String × Nat) := [("art-51", 51), ("art-55", 55), ("art-56", 56)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-desarrollo-fronterizo`. -/
def anclas4D_a5_07 : List (String × Nat) := [("art-6", 5)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-transparencia-social`. -/
def anclas4D_a5_08 : List (String × Nat) := [("art-14", 13), ("disposicion-transitoria-quinta", 32)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-para-la-fijacion-de-limites-territoriales-internos`. -/
def anclas4D_a5_09 : List (String × Nat) := [("art-15", 14), ("art-16", 15)]
/-- Total derivado de anclas de vigencia en `a5`. -/
def totalAnclas4D_a5 : Nat := anclas4D_a5_01.length + anclas4D_a5_02.length + anclas4D_a5_03.length + anclas4D_a5_04.length + anclas4D_a5_05.length + anclas4D_a5_06.length + anclas4D_a5_07.length + anclas4D_a5_08.length + anclas4D_a5_09.length
/-- Slugs de las leyes sustantivas cubiertas en `a5`. -/
def slugs4D_a5 : List String := ["ley-organica-de-regimen-especial-de-la-provincia-de-galapagos", "ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo", "ley-organica-del-consejo-de-participacion-ciudadana-y-control-social", "ley-organica-de-la-defensoria-del-pueblo", "ley-organica-de-la-funcion-de-transparencia-y-control-social", "ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres", "ley-organica-de-desarrollo-fronterizo", "ley-organica-de-transparencia-social", "ley-para-la-fijacion-de-limites-territoriales-internos"]

/-- Predicado formal de `PL02` (LOREG art. 92 lit. c) vs. arts. 108 y 109):
    condicionada a una medida cautelar válidamente adoptada (`medidaAdoptada = true`) y obligatoria
    para el destinatario (`exigeObediencia = true`), la tipificación literal de «El cumplimiento»
    impide toda conducta lícita `cumplir ∈ {false, true}`. -/
def esAntinomiaDeonticaPL02
    (medidaAdoptada tipificaCumplimiento exigeObediencia : Bool) : Bool :=
  let conductaLicita (cumplir : Bool) : Bool :=
    let violaOrden := medidaAdoptada && exigeObediencia && !cumplir
    let comete92c := medidaAdoptada && (if tipificaCumplimiento then cumplir else !cumplir)
    !violaOrden && !comete92c
  medidaAdoptada && !(conductaLicita true) && !(conductaLicita false)

/-- Certifica `PL02` en kernel (`decide +kernel`): en la LOREG (`art-92`, `art-108`, `art-109`
    vigentes), la tipificación literal de «El cumplimiento de las medidas cautelares» bloquea toda
    conducta lícita cuando rige una medida cautelar adoptada y obligatoria; corregir a «incumplimiento»
    restablece la licitud. -/
theorem f4d_PL02_galapagos_art92c_inversion_polaridad_cautelar :
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-regimen-especial-de-la-provincia-de-galapagos» anclas4D_a5_01 = true ∧
    esAntinomiaDeonticaPL02 true true true = true ∧
    esAntinomiaDeonticaPL02 true false true = false := by
  decide +kernel

/-- Violencia contra las Mujeres arts. 55 y 56 (descarte `D4D_16`): verifica que una remisión en
    `tHoras ∈ [1, 24]` cumple simultáneamente ambos límites máximos (24 h del art. 55 y 3 días del art. 56). -/
def violenciaMujeresCumpleAmbosPlazos (tHoras : Nat) : Eval4D Bool :=
  if tHoras == 0 then .entradaInvalida "El tiempo transcurrido debe ser ≥ 1 hora"
  else .determinado (tHoras ≤ 24 && tHoras ≤ 3 * 24)

/-- LOREG arts. 91–93 y 105–107: bandas disjuntas de multa ambiental y bioseguridad en RBU Galápagos. -/
def galapagosRangoAmbientalRbu (nivel : Nat) : Eval4D (Nat × Nat) :=
  match nivel with
  | 1 => .determinado (1, 5)
  | 2 => .determinado (6, 15)
  | 3 => .determinado (16, 30)
  | _ => .entradaInvalida "Nivel fuera de {1=leve, 2=grave, 3=muy grave}"

/-- LOREG art. 95: impedimento migratorio de ingreso a Galápagos (24 meses ordinario; 6 meses por salida voluntaria previa). -/
def galapagosImpedimentoMigratorioMeses (abandonoVoluntarioPrevio : Bool) : Eval4D Nat :=
  if abandonoVoluntarioPrevio then .determinado 6 else .determinado 24

/-- LOREG art. 110: términos procesales sancionatorios en días (notificación 8, prueba 8, resolución 20, apelación 15). -/
def galapagosTerminoProcesalDias (etapa : String) : Eval4D Nat :=
  match etapa with
  | "notificacion" => .determinado 8
  | "prueba"       => .determinado 8
  | "resolucion"   => .determinado 20
  | "apelacion"    => .determinado 15
  | _ => .entradaInvalida "Etapa no reconocida en art. 110 LOREG"

/-- LOOTUGS arts. 103, 109 y 114: bandas sancionatorias SOT en SBU. -/
def lootugsRangoSotSbu (nivel : Nat) : Eval4D (Nat × Nat) :=
  match nivel with
  | 1 => .determinado (1, 20)
  | 2 => .determinado (20, 50)
  | 3 => .determinado (50, 100)
  | _ => .entradaInvalida "Nivel SOT fuera de {1=leve, 2=grave, 3=muy grave}"

/-- CPCCS art. 56: integración total de cada Comisión Ciudadana de Selección (5 delegados funciones + 5 ciudadanía = 10). -/
def cpccsComisionTotalIntegrantes : Nat := 5 + 5

/-- Defensoría del Pueblo arts. 17 y 18: exige ≥ 7 años de trayectoria específica en DDHH/naturaleza
    (o con énfasis en movilidad humana para delegaciones en el exterior). -/
def defensoriaPuebloCumpleTrayectoria (aniosExperiencia : Nat) (materiaEspecificaAcreditada : Bool) : Eval4D Bool :=
  .determinado (aniosExperiencia ≥ 7 && materiaEspecificaAcreditada)

/-- FTCS art. 8: quórum de instalación mitad más uno (`n / 2 + 1`). -/
def ftcsQuorumMinimo (totalIntegrantes : Nat) : Eval4D Nat :=
  if totalIntegrantes == 0 then .entradaInvalida "El comité debe tener al menos un integrante"
  else .determinado (totalIntegrantes / 2 + 1)

/-- Desarrollo Fronterizo art. 6: ponderación poblacional mínima irreductible de 150 %. -/
def desarrolloFronterizoPonderacionValida (pctPonderacion : Nat) : Eval4D Bool :=
  .determinado (pctPonderacion ≥ 150)

/-- Transparencia Social art. 14: obligatoriedad de Responsable Institucional de Cumplimiento para
    Organizaciones Sociales Sin Fines de Lucro que operan en el Ecuador clasificadas en riesgo alto. -/
def transparenciaSocialExigeResponsable (esOssflEnEcuador nivelRiesgoAlto : Bool) : Eval4D Bool :=
  .determinado (esOssflEnEcuador && nivelRiesgoAlto)

/-- Límites Internos arts. 15 y 16: mayoría simple del Directorio (3 miembros con voto → ≥ 2 votos). -/
def limitesInternosApruebaInforme (votosFavor : Nat) : Eval4D Bool :=
  if votosFavor > 3 then .entradaInvalida "El Directorio tiene exactamente 3 miembros con voto"
  else .determinado (votosFavor ≥ 2)

/-- Certifica en kernel (`decide +kernel`) que las 32 anclas de las 9 leyes de `a5` existen en su índice exacto y en estado `.vigente`. -/
theorem f4d_a5_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-regimen-especial-de-la-provincia-de-galapagos» anclas4D_a5_01 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo» anclas4D_a5_02 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-del-consejo-de-participacion-ciudadana-y-control-social» anclas4D_a5_03 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-la-defensoria-del-pueblo» anclas4D_a5_04 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-la-funcion-de-transparencia-y-control-social» anclas4D_a5_05 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres» anclas4D_a5_06 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-desarrollo-fronterizo» anclas4D_a5_07 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-transparencia-social» anclas4D_a5_08 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-para-la-fijacion-de-limites-territoriales-internos» anclas4D_a5_09 = true := by
  decide +kernel

/-- Certifica escalas disjuntas de Galápagos (arts. 91–93, 95, 110), bandas LOOTUGS (art. 109), CPCCS (art. 56) y cumplimiento conjunto en Violencia contra las Mujeres (arts. 55–56). -/
theorem f4d_a5_galapagos_lootugs_cpccs_y_violencia :
    galapagosRangoAmbientalRbu 1 = .determinado (1, 5) ∧
    galapagosRangoAmbientalRbu 2 = .determinado (6, 15) ∧
    galapagosRangoAmbientalRbu 3 = .determinado (16, 30) ∧
    galapagosImpedimentoMigratorioMeses false = .determinado 24 ∧
    galapagosImpedimentoMigratorioMeses true = .determinado 6 ∧
    galapagosTerminoProcesalDias "resolucion" = .determinado 20 ∧
    lootugsRangoSotSbu 1 = .determinado (1, 20) ∧
    lootugsRangoSotSbu 2 = .determinado (20, 50) ∧
    lootugsRangoSotSbu 3 = .determinado (50, 100) ∧
    cpccsComisionTotalIntegrantes = 10 ∧
    violenciaMujeresCumpleAmbosPlazos 24 = .determinado true ∧
    violenciaMujeresCumpleAmbosPlazos 25 = .determinado false := by
  decide +kernel

/-- Certifica FTCS (art. 8), Defensoría del Pueblo (trayectoria específica arts. 17–18), Desarrollo Fronterizo (art. 6), Transparencia Social (art. 14) y CONALI (arts. 15–16). -/
theorem f4d_a5_ftcs_defensoria_fronterizo_transparencia_y_limites :
    ftcsQuorumMinimo 7 = .determinado 4 ∧
    ftcsQuorumMinimo 8 = .determinado 5 ∧
    defensoriaPuebloCumpleTrayectoria 7 true = .determinado true ∧
    defensoriaPuebloCumpleTrayectoria 7 false = .determinado false ∧
    desarrolloFronterizoPonderacionValida 150 = .determinado true ∧
    desarrolloFronterizoPonderacionValida 149 = .determinado false ∧
    transparenciaSocialExigeResponsable true true = .determinado true ∧
    transparenciaSocialExigeResponsable false true = .determinado false ∧
    limitesInternosApruebaInforme 2 = .determinado true ∧
    limitesInternosApruebaInforme 1 = .determinado false := by
  decide +kernel

end LeyesEc.Fase4
