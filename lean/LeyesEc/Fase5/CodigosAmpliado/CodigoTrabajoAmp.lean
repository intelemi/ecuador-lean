-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.CodigoTrabajoAmp — Ampliación profunda Código del Trabajo (26 anclas nuevas)

Modela capítulos ejecutables restantes del Código del Trabajo (descanso 48h, irrenunciabilidad de
vacaciones, pago de salarios/sueldos y retención máx. 10 %, prohibición de trabajo infantil por cuenta
ajena < 15 años, protección maternidad 12 semanas, visto bueno > 3d abandono, negociación colectiva
completa 48h/15d/30d + prórroga pactada comunicada al inspector, régimen artesanal con techos ≤ 15
operarios y ≤ 5 aprendices + obligaciones subsistentes del art. 302, comité de empresa ≥ 30 y > 50 %
y plazos de conflicto colectivo/huelga), con 0 solape frente a A1–A6 (25) y 4C (24).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del Código del Trabajo en Fase 5D. -/
def anclasNuevas5D_ct : List (String × Nat) := [
  ("art-51", 64),
  ("art-52", 65),
  ("art-72", 85),
  ("art-83", 96),
  ("art-90", 103),
  ("art-134", 151),
  ("art-153", 175),
  ("art-172", 200),
  ("art-173", 201),
  ("art-183", 211),
  ("art-220", 251),
  ("art-223", 254),
  ("art-224", 255),
  ("art-239", 270),
  ("art-244", 275),
  ("art-285", 319),
  ("art-302", 336),
  ("art-443", 502),
  ("art-452", 511),
  ("art-459", 518),
  ("art-468", 527),
  ("art-472", 531),
  ("art-497", 556),
  ("art-502", 561),
  ("art-527", 586),
  ("art-622", 682)
]

/-- Art. 51 y 52 CT: descanso semanal obligatorio mínimo de 48 horas consecutivas. -/
def descansoSemanalValidoArt51CT (horasConsecutivas : Nat) : Bool :=
  horasConsecutivas ≥ 48

/-- Art. 83 y 90 CT: techo de retención por anticipos ≤ 10 % de la remuneración mensual. -/
def retencionAnticipoValidaArt90CT (retencionCtvs remuneracionMensualCtvs : Nat) : Eval5D Bool :=
  if remuneracionMensualCtvs = 0 then
    .entradaInvalida "remuneración mensual debe ser positiva"
  else
    .determinado (retencionCtvs * 100 ≤ remuneracionMensualCtvs * 10)

/-- Art. 134 CT: prohibición absoluta de trabajo por cuenta ajena a menores de 15 años (sanción civil: pago doble). -/
def trabajoInfantilProhibidoArt134CT (edadAnios : Nat) (porCuentaAjena : Bool) : Bool :=
  porCuentaAjena && edadAnios < 15

/-- Art. 153 CT: protección contra despido y reemplazo definitivo durante las 12 semanas por maternidad. -/
def reemplazoDefinitivoProhibidoArt153CT (semanasDesdeInicioLicencia : Nat) : Bool :=
  semanasDesdeInicioLicencia ≤ 12

/-- Art. 172 num. 1, 173, 183 y 622 CT: causal de abandono injustificado (> 3 días consecutivos en el mes). -/
def causalAbandonoArt172Num1CT (diasConsecutivosInjustificados : Nat) (dentroPeriodoMensual : Bool) : Bool :=
  dentroPeriodoMensual && diasConsecutivosInjustificados > 3

/-- Art. 220, 223, 224, 239 y 244 CT: plazos completos de negociación colectiva (notificación ≤ 48h,
    inicio tras ≥ 15 días, negociación ≤ 30 días + prórroga adicional pactada comunicada al inspector). -/
def negociacionColectivaEnPlazoArt223_224CT
    (horasNotif diasEsperaInicio diasNegociacion diasProrrogaPactados : Nat) (comunicadoInspector : Bool) : Bool :=
  horasNotif ≤ 48 &&
    diasEsperaInicio ≥ 15 &&
    (diasProrrogaPactados = 0 || comunicadoInspector) &&
    diasNegociacion ≤ 30 + diasProrrogaPactados

/-- Art. 443, 452 y 459 CT: constitución de comité de empresa (empresa ≥ 30, asamblea ≥ 30 y estrictamente > 50 %). -/
def comiteEmpresaConstituidoArt452_459CT (asistentes totalTrabajadores : Nat) : Eval5D Bool :=
  if asistentes > totalTrabajadores then
    .entradaInvalida "asistentes no pueden superar el total de trabajadores"
  else
    .determinado (totalTrabajadores ≥ 30 && asistentes ≥ 30 && 2 * asistentes > totalTrabajadores)

/-- Art. 468, 472, 497, 502 y 527 CT: plazos de conflicto colectivo (notificación pliego ≤ 24h,
    contestación ≤ 3d, vocales ≤ 48h, posesión ≤ 24h). -/
def plazosConflictoColectivoArt468_472CT (hNotif dContestacion hVocales hPosesion : Nat) : Bool :=
  hNotif ≤ 24 && dContestacion ≤ 3 && hVocales ≤ 48 && hPosesion ≤ 24

/-- Art. 72, 285, 302 y 622 CT: evalúa las condiciones determinables del régimen artesanal (calificación
    JNDA, ≤ 15 operarios, ≤ 5 aprendices y cumplimiento de obligaciones laborales subsistentes del art. 302)
    y se abstiene en `.indeterminadoL4` sobre el techo de inversión remitido a ley especial. -/
def evaluarRegimenArtesanoArt285_302CT
    (calificadoJnda : Bool) (operarios aprendices : Nat) (cumpleObligacionesArt302 : Bool) : Eval5D Bool :=
  if !calificadoJnda || operarios > 15 || aprendices > 5 || !cumpleObligacionesArt302 then
    .determinado false
  else
    .indeterminadoL4 "techo de inversión del taller artesanal depende de ley especial (arts. 285 y 302 CT)"

/-- Teorema universal: ninguna empresa con menos de 30 trabajadores puede constituir comité de empresa (arts. 452 y 459 CT). -/
theorem f5d_ct_art452_459_empresa_menor_30_imposible :
    ∀ (a t : Nat), a ≤ t → t < 30 →
      comiteEmpresaConstituidoArt452_459CT a t = .determinado false := by
  intro a t hle hlt
  unfold comiteEmpresaConstituidoArt452_459CT
  have h1 : ¬(a > t) := Nat.not_lt.mpr hle
  have h2 : ¬(t ≥ 30) := Nat.not_le.mpr hlt
  simp [h1, h2]

/-- Teorema universal: cualquier retención > 10 % de la remuneración mensual incumple el art. 90 CT. -/
theorem f5d_ct_art90_retencion_mayor_10pct_invalida :
    ∀ (ret rem : Nat), rem > 0 → ret * 100 > rem * 10 →
      retencionAnticipoValidaArt90CT ret rem = .determinado false := by
  intro ret rem hrem hgt
  unfold retencionAnticipoValidaArt90CT
  have hne : rem ≠ 0 := Nat.ne_of_gt hrem
  have hnot : ¬(ret * 100 ≤ rem * 10) := Nat.not_le.mpr hgt
  simp [hne, hnot]

/-- Fronteras Código del Trabajo ampliadas (arts. 51, 90, 134, 153, 172, 223–224, 285/302, 452/459, 468–472). -/
theorem f5d_ct_fronteras_ampliadas :
    descansoSemanalValidoArt51CT 48 = true ∧
    descansoSemanalValidoArt51CT 47 = false ∧
    retencionAnticipoValidaArt90CT 100 1000 = .determinado true ∧
    retencionAnticipoValidaArt90CT 101 1000 = .determinado false ∧
    trabajoInfantilProhibidoArt134CT 14 true = true ∧
    trabajoInfantilProhibidoArt134CT 14 false = false ∧
    trabajoInfantilProhibidoArt134CT 15 true = false ∧
    reemplazoDefinitivoProhibidoArt153CT 12 = true ∧
    reemplazoDefinitivoProhibidoArt153CT 13 = false ∧
    causalAbandonoArt172Num1CT 4 true = true ∧
    causalAbandonoArt172Num1CT 3 true = false ∧
    negociacionColectivaEnPlazoArt223_224CT 48 15 30 0 false = true ∧
    negociacionColectivaEnPlazoArt223_224CT 48 14 30 0 false = false ∧
    negociacionColectivaEnPlazoArt223_224CT 48 15 45 15 true = true ∧
    negociacionColectivaEnPlazoArt223_224CT 48 15 45 15 false = false ∧
    comiteEmpresaConstituidoArt452_459CT 30 59 = .determinado true ∧
    comiteEmpresaConstituidoArt452_459CT 30 60 = .determinado false ∧
    plazosConflictoColectivoArt468_472CT 24 3 48 24 = true ∧
    plazosConflictoColectivoArt468_472CT 25 3 48 24 = false ∧
    evaluarRegimenArtesanoArt285_302CT true 16 5 true = .determinado false ∧
    evaluarRegimenArtesanoArt285_302CT true 15 6 true = .determinado false ∧
    evaluarRegimenArtesanoArt285_302CT true 15 5 false = .determinado false ∧
    evaluarRegimenArtesanoArt285_302CT true 15 5 true =
      .indeterminadoL4 "techo de inversión del taller artesanal depende de ley especial (arts. 285 y 302 CT)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del Código del Trabajo son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_ct_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_ct.length = 26 ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-del-trabajo» anclasNuevas5D_ct = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_ct.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_ct.map Prod.fst) anclasPreviasA1A6_ct = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_ct.map Prod.fst) (anclasNuevas_ct.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
