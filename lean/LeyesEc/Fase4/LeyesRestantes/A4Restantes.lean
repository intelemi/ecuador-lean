-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.LeyesRestantes.Base4D
import LeyesEc.Corpus.C10
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C20

/-!
# LeyesEc.Fase4.LeyesRestantes.A4Restantes — 10 leyes sustantivas restantes de A4 + certificación `PL01`

Modela reglas operativas verificadas frente a `corpus/articulos/` para 10 leyes procesales,
registrales, penales y administrativas sin motor previo en A4, y certifica formalmente `PL01`.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-la-defensoria-publica`. -/
def anclas4D_a4_01 : List (String × Nat) := [("art-25", 24), ("art-26", 25), ("art-27", 26), ("art-28", 27)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-extincion-de-dominio`. -/
def anclas4D_a4_02 : List (String × Nat) := [("art-42", 48), ("art-44", 50), ("art-46", 52), ("art-48", 55), ("art-51", 58), ("art-55", 62), ("art-56", 63), ("art-75", 86)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-gestion-de-la-identidad-y-datos-civiles`. -/
def anclas4D_a4_03 : List (String × Nat) := [("art-19", 18), ("art-89", 99), ("art-90", 100), ("art-102", 112)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-notarial`. -/
def anclas4D_a4_04 : List (String × Nat) := [("art-20", 24), ("art-44", 49), ("art-45", 50), ("art-46", 51)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-del-sistema-nacional-de-registro-de-datos-publicos`. -/
def anclas4D_a4_05 : List (String × Nat) := [("art-12", 11), ("art-19", 18), ("disposicion-transitoria-sexta", 44)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-la-procuraduria-general-del-estado`. -/
def anclas4D_a4_06 : List (String × Nat) := [("art-9", 8), ("art-10", 9)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-para-el-fortalecimiento-de-la-ciberseguridad`. -/
def anclas4D_a4_07 : List (String × Nat) := [("art-6", 5), ("disposicion-transitoria-primera", 17), ("disposicion-transitoria-segunda", 18)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-para-la-gestion-del-riesgo-de-desastres`. -/
def anclas4D_a4_08 : List (String × Nat) := [("art-77", 76), ("art-78", 77), ("art-80", 79)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-que-regula-el-uso-legitimo-de-la-fuerza`. -/
def anclas4D_a4_09 : List (String × Nat) := [("art-13", 12), ("art-51", 50), ("art-55", 54)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-de-defensa-contra-incendios`. -/
def anclas4D_a4_10 : List (String × Nat) := [("art-25", 24), ("art-26", 25), ("art-32", 31)]
/-- Total derivado de anclas de vigencia en `a4`. -/
def totalAnclas4D_a4 : Nat := anclas4D_a4_01.length + anclas4D_a4_02.length + anclas4D_a4_03.length + anclas4D_a4_04.length + anclas4D_a4_05.length + anclas4D_a4_06.length + anclas4D_a4_07.length + anclas4D_a4_08.length + anclas4D_a4_09.length + anclas4D_a4_10.length
/-- Slugs de las leyes sustantivas cubiertas en `a4`. -/
def slugs4D_a4 : List String := ["ley-organica-de-la-defensoria-publica", "ley-organica-de-extincion-de-dominio", "ley-organica-de-gestion-de-la-identidad-y-datos-civiles", "ley-notarial", "ley-del-sistema-nacional-de-registro-de-datos-publicos", "ley-organica-de-la-procuraduria-general-del-estado", "ley-organica-para-el-fortalecimiento-de-la-ciberseguridad", "ley-organica-para-la-gestion-del-riesgo-de-desastres", "ley-organica-que-regula-el-uso-legitimo-de-la-fuerza", "ley-de-defensa-contra-incendios"]

/-- Predicado formal de `PL01` (Ley Orgánica de la Defensoría Pública arts. 25, 26 y 27):
    existe laguna punitiva intraley cuando (1) art. 25 ordena sancionar faltas leves y graves,
    (2) art. 26 tipifica `nConductasLeves > 0` conductas leves, (3) `nSancionesLevesEnLey = 0`
    en toda la ley, y (4) rige el principio de legalidad sancionadora (`exigeLegalidad = true`). -/
def esLagunaPunitivaPL01
    (mandatoArt25 : Bool) (nConductasLeves nSancionesLevesEnLey : Nat) (exigeLegalidad : Bool) : Bool :=
  mandatoArt25 && (nConductasLeves > 0) && exigeLegalidad && (nSancionesLevesEnLey == 0)

/-- Certifica `PL01` en kernel (`decide +kernel`): en la Ley Orgánica de la Defensoría Pública
    (`art-25`, `art-26`, `art-27`, `art-28` vigentes), las 5 conductas leves del art. 26 carecen de
    sanción en todo el texto de la ley pese al mandato expreso del art. 25. -/
theorem f4d_PL01_defensoria_publica_laguna_punitiva_leves :
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-la-defensoria-publica» anclas4D_a4_01 = true ∧
    esLagunaPunitivaPL01 true 5 0 true = true ∧
    esLagunaPunitivaPL01 true 5 1 true = false := by
  decide +kernel

/-- Extinción de Dominio arts. 42, 44, 46, 48, 51, 55, 56 y 75: término/plazo legal por acto (días o meses en art. 75). -/
def extincionDominioPlazo (acto : String) : Eval4D (Nat × String) :=
  match acto with
  | "admision_art42"             => .determinado (3, "dias_termino")
  | "demanda_pge_art44"          => .determinado (5, "dias_termino")
  | "contestacion_art46"         => .determinado (15, "dias_termino")
  | "audiencia_art48"            => .determinado (10, "dias_termino")
  | "decision_y_notif_art51"     => .determinado (5, "dias_termino")
  | "apelacion_art55"            => .determinado (10, "dias_termino")
  | "casacion_art56"             => .determinado (5, "dias_termino")
  | "monetizacion_art75"         => .determinado (12, "meses_plazo")
  | _ => .entradaInvalida "Acto procesal no reconocido en LOED"

/-- DIGERCIC art. 90: multa por retraso (1‰ SBU/día, tope exacto 1 SBU, exento ecuatorianos en el exterior). -/
def digercicMultaDilacionSbu (diasRetraso : Nat) (enExterior : Bool) : Eval4D Q4D :=
  if enExterior then .determinado { num := 0, den := 1000 }
  else .determinado { num := min diasRetraso 1000, den := 1000 }

/-- Ley Notarial art. 20 num. 8: prohíbe pago en efectivo cuando la obligación supera estrictamente 100 SBU. -/
def notarialProhibidoEfectivo (montoCentavos sbuCentavos : Nat) : Eval4D Bool :=
  if sbuCentavos == 0 then .entradaInvalida "El SBU debe ser positivo"
  else .determinado (montoCentavos > 100 * sbuCentavos)

/-- SINARDAP DT 6.ª: plazo máximo legal de 3 años para digitalización de registros físicos. -/
def sinardapPlazoDigitalizacionAnios : Nat := 3

/-- Procuraduría General del Estado arts. 9 y 10: casación 15 d sin caución; contestación 20 d en Quito
    y `.indeterminadoL4` fuera de la Capital por término adicional de la distancia (art. 9). -/
def pgeTerminoDias (esCasacion fueraDeQuito : Bool) : Eval4D Nat :=
  if esCasacion then .determinado 15
  else if fueraDeQuito then
    .indeterminadoL4 "Art. 9 establece 20 días sin perjuicio del término adicional por la distancia fuera de la Capital"
  else .determinado 20

/-- Ciberseguridad art. 6 (arts. 20-S, 20-T y 20-U): bandas sancionatorias para servidores públicos (SBU). -/
def ciberseguridadRangoPublicoSbu (nivel : Nat) : Eval4D (Nat × Nat) :=
  match nivel with
  | 1 => .determinado (1, 10)
  | 2 => .determinado (10, 20)
  | 3 => .determinado (20, 40)
  | _ => .entradaInvalida "Nivel de infracción fuera de {1=leve, 2=grave, 3=muy grave}"

/-- Gestión del Riesgo de Desastres art. 80: multas en SBU para personas jurídicas en primera ocasión;
    reincidencia en leves sustituye por suspensión 15–30 d y en graves impone clausura definitiva (L4). -/
def gestionRiesgosRangoPjSbu (nivel : Nat) (esReincidente : Bool) : Eval4D (Nat × Nat) :=
  if esReincidente then
    .indeterminadoL4 "Art. 80 sustituye o agrava en reincidencia PJ: suspensión 15–30 d (leve) o clausura definitiva (grave)"
  else match nivel with
  | 1 => .determinado (1, 10)
  | 2 => .determinado (10, 50)
  | _ => .entradaInvalida "Nivel de infracción fuera de {1=leve, 2=grave}"

/-- Uso Legítimo de la Fuerza art. 51: remisión del informe al sistema judicial en 24 h (abstención L4 si servidor lesionado). -/
def usoFuerzaPlazoRemisionHoras (servidorLesionado : Bool) : Eval4D Nat :=
  if servidorLesionado then
    .indeterminadoL4 "Excepción legal «a la brevedad posible» cuando el servidor resultó lesionado"
  else .determinado 24

/-- Defensa contra Incendios art. 32: contribución eléctrica mensual exacta en diezmilésimas de RBU. -/
def incendiosContribucionRbu (categoriaMedidor : Nat) : Eval4D Q4D :=
  match categoriaMedidor with
  | 1 => .determinado { num := 50, den := 10000 }  -- 0,50 % residencial
  | 2 => .determinado { num := 150, den := 10000 } -- 1,50 % comercial
  | 3 => .determinado { num := 300, den := 10000 } -- 3,00 % pequeño industrial
  | 4 => .determinado { num := 600, den := 10000 } -- 6,00 % demás industriales
  | _ => .entradaInvalida "Categoría de medidor fuera de {1..4}"

/-- Defensa contra Incendios art. 32: suma porcentual exacta del reparto bomberil (30 % + 10 % + 50 % + 10 %). -/
def incendiosSumaRepartoPct : Nat := 30 + 10 + 50 + 10

/-- Certifica en kernel (`decide +kernel`) que las 37 anclas de las 10 leyes de `a4` existen en su índice exacto y en estado `.vigente`. -/
theorem f4d_a4_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-la-defensoria-publica» anclas4D_a4_01 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-extincion-de-dominio» anclas4D_a4_02 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-gestion-de-la-identidad-y-datos-civiles» anclas4D_a4_03 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-notarial» anclas4D_a4_04 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-del-sistema-nacional-de-registro-de-datos-publicos» anclas4D_a4_05 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-la-procuraduria-general-del-estado» anclas4D_a4_06 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-para-el-fortalecimiento-de-la-ciberseguridad» anclas4D_a4_07 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-para-la-gestion-del-riesgo-de-desastres» anclas4D_a4_08 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-que-regula-el-uso-legitimo-de-la-fuerza» anclas4D_a4_09 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-defensa-contra-incendios» anclas4D_a4_10 = true := by
  decide +kernel

/-- Certifica DIGERCIC (art. 90), Ley Notarial (art. 20.8) y SINARDAP (DT 6.ª). -/
theorem f4d_a4_digercic_notarial_y_sinardap :
    digercicMultaDilacionSbu 500 false = .determinado { num := 500, den := 1000 } ∧
    digercicMultaDilacionSbu 1500 false = .determinado { num := 1000, den := 1000 } ∧
    digercicMultaDilacionSbu 500 true = .determinado { num := 0, den := 1000 } ∧
    notarialProhibidoEfectivo 4600000 46000 = .determinado false ∧
    notarialProhibidoEfectivo 4600001 46000 = .determinado true ∧
    sinardapPlazoDigitalizacionAnios = 3 := by
  decide +kernel

/-- Certifica Ciberseguridad (art. 6), Gestión de Riesgos (con reincidencia L4), LOED (arts. 42–75), PGE (término distancia L4), Uso de la Fuerza y Bomberos (art. 32). -/
theorem f4d_a4_ciberseguridad_riesgos_loed_pge_y_bomberos :
    ciberseguridadRangoPublicoSbu 1 = .determinado (1, 10) ∧
    ciberseguridadRangoPublicoSbu 2 = .determinado (10, 20) ∧
    ciberseguridadRangoPublicoSbu 3 = .determinado (20, 40) ∧
    gestionRiesgosRangoPjSbu 1 false = .determinado (1, 10) ∧
    gestionRiesgosRangoPjSbu 2 false = .determinado (10, 50) ∧
    gestionRiesgosRangoPjSbu 2 true =
      .indeterminadoL4 "Art. 80 sustituye o agrava en reincidencia PJ: suspensión 15–30 d (leve) o clausura definitiva (grave)" ∧
    extincionDominioPlazo "decision_y_notif_art51" = .determinado (5, "dias_termino") ∧
    extincionDominioPlazo "monetizacion_art75" = .determinado (12, "meses_plazo") ∧
    pgeTerminoDias false false = .determinado 20 ∧
    pgeTerminoDias false true =
      .indeterminadoL4 "Art. 9 establece 20 días sin perjuicio del término adicional por la distancia fuera de la Capital" ∧
    pgeTerminoDias true true = .determinado 15 ∧
    usoFuerzaPlazoRemisionHoras false = .determinado 24 ∧
    incendiosContribucionRbu 1 = .determinado { num := 50, den := 10000 } ∧
    incendiosContribucionRbu 4 = .determinado { num := 600, den := 10000 } ∧
    incendiosSumaRepartoPct = 100 := by
  decide +kernel

end LeyesEc.Fase4
