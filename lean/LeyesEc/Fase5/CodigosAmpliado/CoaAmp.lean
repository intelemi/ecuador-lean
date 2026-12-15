-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.CoaAmp — Ampliación profunda COA (26 anclas nuevas)

Modela capítulos ejecutables restantes del COA diferenciando explícitamente términos en días hábiles
(arts. 158–160 COA), sesiones colegiadas ordinarias y extraordinarias por urgencia o unanimidad
(arts. 58–60), caducidad de revisión de oficio al cumplirse 2 meses (art. 132), acreditación de
representación en 10 días o término mayor autorizado (art. 153), abandono tipificado con excepción
de impulso innecesario (art. 212), prohibición de reformatio in peius (art. 223), garantías
sancionadoras distinguiendo término concedido ≥ 10 días hábiles del usado (arts. 248, 255–256),
tercería excluyente por título directo o juramento en [10, 30] días hábiles (art. 324) y reclamo
extracontractual (art. 340), con 0 solape frente a A1–A6 (11) y 4C (15).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del COA en Fase 5D. -/
def anclasNuevas5D_coa : List (String × Nat) := [
  ("art-55", 54),
  ("art-56", 55),
  ("art-58", 57),
  ("art-59", 58),
  ("art-60", 59),
  ("art-69", 68),
  ("art-105", 104),
  ("art-108", 107),
  ("art-117", 116),
  ("art-119", 118),
  ("art-132", 131),
  ("art-140", 139),
  ("art-151", 150),
  ("art-153", 152),
  ("art-164", 163),
  ("art-173", 172),
  ("art-204", 203),
  ("art-212", 211),
  ("art-223", 222),
  ("art-248", 247),
  ("art-256", 255),
  ("art-267", 266),
  ("art-299", 298),
  ("art-311", 310),
  ("art-324", 323),
  ("art-340", 339)
]

/-- Art. 55, 56, 58, 59 y 60 COA: sesión ordinaria (convocatoria ≥ 1 día hábil, quórum ≥ 1/2) o
    extraordinaria (por urgencia motivada/requerimiento de mayoría `> 1/2`, o unanimidad de todos los
    miembros); decisión por mayoría simple (`> 1/2` de asistentes). -/
def sesionColegiadaValidaArt58_59COA
    (totalMiembros asistentes votosAfirmativos diasHabilesAnticipacion : Nat)
    (urgenciaExtraordinaria unanimidadTodosMiembros : Bool) : Eval5D Bool :=
  if totalMiembros = 0 || asistentes > totalMiembros || votosAfirmativos > asistentes then
    .entradaInvalida "conteo de miembros/asistentes/votos inconsistente"
  else if unanimidadTodosMiembros then
    .determinado (asistentes = totalMiembros && 2 * votosAfirmativos > asistentes)
  else if urgenciaExtraordinaria then
    .determinado (2 * asistentes > totalMiembros && 2 * votosAfirmativos > asistentes)
  else
    .determinado (diasHabilesAnticipacion ≥ 1 && 2 * asistentes ≥ totalMiembros && 2 * votosAfirmativos > asistentes)

/-- Art. 105, 108, 117, 119 y 132 COA: caducidad del procedimiento de revisión de oficio al cumplirse
    el plazo de 2 meses completos sin acto resolutivo (`mesesCumplidosSinActo ≥ 2`). -/
def revisionOficioCaducadaArt132COA (mesesCumplidosSinActo : Nat) (seDictoActo : Bool) : Bool :=
  !seDictoActo && mesesCumplidosSinActo ≥ 2

/-- Art. 153 COA: acreditación de representación dentro de 10 días hábiles o del término mayor
    autorizado por el órgano administrativo. -/
def representacionAcreditadaArt153COA (diasHabiles : Nat) (terminoMayorAutorizado : Option Nat) : Eval5D Bool :=
  match terminoMayorAutorizado with
  | none => .determinado (diasHabiles ≤ 10)
  | some m =>
      if m < 10 then .entradaInvalida "el término mayor autorizado del art. 153 COA no puede ser inferior a 10 días hábiles"
      else .determinado (diasHabiles ≤ m)

/-- Art. 140, 151 y 173 COA: cumplimiento oportuno en días hábiles de subsanación (≤ 10d), terceros
    (≤ 5d) y orden de notificación (≤ 3d; nota art. 173: superar los 3 días no invalida la notificación). -/
def terminosProcedimientoValidosCOA (diasHabilesSubsanacion diasHabilesTerceros diasHabilesOrdenNotif : Nat) : Bool :=
  diasHabilesSubsanacion ≤ 10 && diasHabilesTerceros ≤ 5 && diasHabilesOrdenNotif ≤ 3

/-- Forma de inicio del procedimiento administrativo (art. 212 COA). -/
inductive OrigenProcedimientoCOA where
  | solicitudInteresado
  | deOficio
  deriving DecidableEq, Repr

/-- Art. 204 y 212 COA: procede el abandono únicamente en procedimientos iniciados por solicitud de
    la persona interesada tras cumplirse ≥ 2 meses de inactividad, salvo pronunciamiento pendiente
    de la administración o que por el estado del procedimiento no sea necesario el impulso del interesado. -/
def procedeAbandonoArt212COA
    (origen : OrigenProcedimientoCOA) (mesesCumplidosInactividad : Nat)
    (adminTienePronunciamientoPendiente impulsoNoNecesarioPorEstado : Bool) : Bool :=
  match origen with
  | .deOficio => false
  | .solicitudInteresado =>
      !adminTienePronunciamientoPendiente && !impulsoNoNecesarioPorEstado && mesesCumplidosInactividad ≥ 2

/-- Art. 223 COA: prohibición de `reformatio in peius` (la resolución de impugnación nunca puede agravar la situación inicial). -/
def resolucionRespetaReformatioInPeiusArt223COA (sancionInicial sancionImpugnada : Nat) : Bool :=
  sancionImpugnada ≤ sancionInicial

/-- Art. 248, 255 y 256 COA: separación obligatoria entre órgano instructor y sancionador, concesión
    de al menos 10 días hábiles para alegaciones/prueba y presentación oportuna dentro del término concedido. -/
def garantiasSancionadorArt248_256COA
    (instructorDistintoSancionador : Bool)
    (diasHabilesConcedidosAlegaciones diasHabilesUsadosAlegaciones : Nat) : Bool :=
  instructorDistintoSancionador &&
    diasHabilesConcedidosAlegaciones ≥ 10 &&
    diasHabilesUsadosAlegaciones ≤ diasHabilesConcedidosAlegaciones

/-- Art. 267, 299, 311 y 324 COA: tercería excluyente de dominio admisible si presenta el título
    directamente o, bajo juramento, dentro de un término fijado en `[10, 30]` días hábiles. -/
def terminoTerceriaExcluyenteValidoArt324COA
    (presentaTituloDirecto conJuramento : Bool) (diasHabilesPropuestos : Nat) : Bool :=
  presentaTituloDirecto || (conJuramento && 10 ≤ diasHabilesPropuestos && diasHabilesPropuestos ≤ 30)

/-- Art. 311 y 340 COA: oportunidad en días hábiles de consignación de adjudicación (≤ 10d) y reclamo
    de responsabilidad extracontractual (≤ 90d). -/
def oportunidadCoactivaYReclamoArt311_340COA (esReclamoExtracontractual : Bool) (diasHabilesTermino : Nat) : Bool :=
  if esReclamoExtracontractual then diasHabilesTermino ≤ 90 else diasHabilesTermino ≤ 10

/-- Art. 69, 164 y 204 COA: ampliación extraordinaria por complejidad depende de apreciación motivada (`.indeterminadoL4` dentro de ≤ 2m). -/
def evaluarAmpliacionExtraordinariaArt204COA (mesesAmpliacion : Nat) : Eval5D Bool :=
  if mesesAmpliacion > 2 then
    .determinado false
  else
    .indeterminadoL4 "calificación de complejidad o número de interesados para ampliar hasta 2 meses es discrecional motivada (art. 204 COA)"

/-- Teorema universal: la prohibición de reformatio in peius (art. 223 COA) rechaza todo incremento estricto de sanción. -/
theorem f5d_coa_art223_prohibe_agravar :
    ∀ (s0 s1 : Nat), s1 > s0 → resolucionRespetaReformatioInPeiusArt223COA s0 s1 = false := by
  intro s0 s1 hgt
  unfold resolucionRespetaReformatioInPeiusArt223COA
  simp [Nat.not_le.mpr hgt]

/-- Teorema universal: en tercería excluyente bajo juramento sin título directo (art. 324 COA), todo término `< 10` o `> 30` es inválido. -/
theorem f5d_coa_art324_intervalo_10_30 :
    ∀ d : Nat, (d < 10 ∨ d > 30) → terminoTerceriaExcluyenteValidoArt324COA false true d = false := by
  intro d hd
  unfold terminoTerceriaExcluyenteValidoArt324COA
  cases hd with
  | inl hlt =>
      have h1 : ¬(10 ≤ d) := Nat.not_le.mpr hlt
      simp [h1]
  | inr hgt =>
      have h2 : ¬(d ≤ 30) := Nat.not_le.mpr hgt
      simp [h2]

/-- Fronteras COA ampliadas (arts. 58–60, 132, 140/151/153/173, 204, 212, 223, 248/256, 311, 324, 340). -/
theorem f5d_coa_fronteras_ampliadas :
    sesionColegiadaValidaArt58_59COA 6 3 2 1 false false = .determinado true ∧
    sesionColegiadaValidaArt58_59COA 6 2 2 1 false false = .determinado false ∧
    sesionColegiadaValidaArt58_59COA 6 4 3 0 true false = .determinado true ∧
    sesionColegiadaValidaArt58_59COA 6 6 4 0 false true = .determinado true ∧
    revisionOficioCaducadaArt132COA 1 false = false ∧
    revisionOficioCaducadaArt132COA 2 false = true ∧
    representacionAcreditadaArt153COA 10 none = .determinado true ∧
    representacionAcreditadaArt153COA 15 (some 20) = .determinado true ∧
    terminosProcedimientoValidosCOA 10 5 3 = true ∧
    terminosProcedimientoValidosCOA 11 5 3 = false ∧
    procedeAbandonoArt212COA .solicitudInteresado 2 false false = true ∧
    procedeAbandonoArt212COA .solicitudInteresado 2 false true = false ∧
    procedeAbandonoArt212COA .deOficio 5 false false = false ∧
    resolucionRespetaReformatioInPeiusArt223COA 100 100 = true ∧
    resolucionRespetaReformatioInPeiusArt223COA 100 101 = false ∧
    garantiasSancionadorArt248_256COA true 10 10 = true ∧
    garantiasSancionadorArt248_256COA true 5 1 = false ∧
    garantiasSancionadorArt248_256COA false 10 10 = false ∧
    terminoTerceriaExcluyenteValidoArt324COA true false 0 = true ∧
    terminoTerceriaExcluyenteValidoArt324COA false true 10 = true ∧
    terminoTerceriaExcluyenteValidoArt324COA false true 30 = true ∧
    terminoTerceriaExcluyenteValidoArt324COA false true 9 = false ∧
    terminoTerceriaExcluyenteValidoArt324COA false true 31 = false ∧
    oportunidadCoactivaYReclamoArt311_340COA false 10 = true ∧
    oportunidadCoactivaYReclamoArt311_340COA true 90 = true ∧
    oportunidadCoactivaYReclamoArt311_340COA true 91 = false ∧
    evaluarAmpliacionExtraordinariaArt204COA 3 = .determinado false ∧
    evaluarAmpliacionExtraordinariaArt204COA 2 =
      .indeterminadoL4 "calificación de complejidad o número de interesados para ampliar hasta 2 meses es discrecional motivada (art. 204 COA)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del COA son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_coa_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_coa.length = 26 ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-administrativo» anclasNuevas5D_coa = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_coa.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_coa.map Prod.fst) anclasPreviasA1A6_coa = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_coa.map Prod.fst) (anclasNuevas_coa.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
