-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.GrupoACierre.Base5C
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C20

/-!
# LeyesEc.Fase5.GrupoACierre.A4GrupoA — 11 leyes sustantivas restantes de A4

Cierra el 100 % del Grupo A en el Área A4 (`7` en Fase 4D + `11` en Fase 5C = `18/18`).
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc

/-- Anclas `.vigente` verificadas en kernel para `ley-de-la-comision-de-control-civico-de-la-corrupcion`. -/
def anclas5C_a4_01 : List (String × Nat) := [("art-10", 9), ("art-15", 14), ("art-16", 15), ("art-19", 18), ("art-20", 19), ("art-21", 20)]
/-- Anclas `.vigente` verificadas en kernel para `ley-de-seguridad-publica-y-del-estado`. -/
def anclas5C_a4_02 : List (String × Nat) := [("art-19", 24), ("art-20", 25), ("art-31", 41), ("art-40", 50)]
/-- Anclas `.vigente` verificadas en kernel para `ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion`. -/
def anclas5C_a4_03 : List (String × Nat) := [("art-18", 17), ("art-20", 19), ("art-67", 66), ("art-71", 70), ("art-81", 80), ("art-96", 95), ("art-101", 100)]
/-- Anclas `.vigente` verificadas en kernel para `ley-de-situacion-militar-y-ascenso`. -/
def anclas5C_a4_04 : List (String × Nat) := [("art-22", 21), ("art-31", 30), ("art-36", 35), ("art-37", 36), ("art-97", 96)]
/-- Anclas `.vigente` verificadas en kernel para `ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional`. -/
def anclas5C_a4_05 : List (String × Nat) := [("art-27", 26), ("art-31", 30), ("art-73", 72)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes`. -/
def anclas5C_a4_06 : List (String × Nat) := [("art-40", 45), ("art-42", 47), ("disposicion-transitoria-primera", 54), ("disposicion-transitoria-segunda", 55), ("disposicion-transitoria-tercera", 56)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex`. -/
def anclas5C_a4_07 : List (String × Nat) := [("art-22", 21), ("art-23", 22), ("art-47", 46), ("disposicion-transitoria-primera", 71), ("disposicion-transitoria-tercera", 73)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional`. -/
def anclas5C_a4_08 : List (String × Nat) := [("art-11", 10), ("art-14", 13), ("art-15", 14), ("art-17", 16), ("art-20", 19)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-de-inteligencia`. -/
def anclas5C_a4_09 : List (String × Nat) := [("art-12", 11), ("art-17", 16), ("art-39", 38), ("art-57", 56), ("disposicion-transitoria-unica", 63)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport`. -/
def anclas5C_a4_10 : List (String × Nat) := [("art-5", 4), ("art-12", 11), ("disposicion-general-segunda", 33), ("disposicion-transitoria-primera", 35)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional`. -/
def anclas5C_a4_11 : List (String × Nat) := [("art-9", 8), ("art-10", 9), ("art-12", 11), ("art-16", 15)]
/-- Total derivado de anclas `.vigente` verificadas en `a4`. -/
def totalAnclas5C_a4 : Nat := anclas5C_a4_01.length + anclas5C_a4_02.length + anclas5C_a4_03.length + anclas5C_a4_04.length + anclas5C_a4_05.length + anclas5C_a4_06.length + anclas5C_a4_07.length + anclas5C_a4_08.length + anclas5C_a4_09.length + anclas5C_a4_10.length + anclas5C_a4_11.length
/-- Slugs de las leyes sustantivas del Grupo A cerradas en `a4`. -/
def slugs5C_a4 : List String := ["ley-de-la-comision-de-control-civico-de-la-corrupcion", "ley-de-seguridad-publica-y-del-estado", "ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion", "ley-de-situacion-militar-y-ascenso", "ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional", "ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes", "ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex", "ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional", "ley-organica-de-inteligencia", "ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport", "ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional"]

/-- Causales de destitución de la CCCC (art. 15 lits. a–f). -/
inductive CausalCccc where
  | a | b | c | d | e | f
  deriving DecidableEq, Repr

/-- CCCC art. 16: suspensión automática al iniciar proceso solo por causales `b, c, d, e` del art. 15. -/
def ccccSuspensionPorCausalDestitucion (causal : CausalCccc) : Eval5C Bool :=
  match causal with
  | .b | .c | .d | .e => .determinado true
  | .a | .f           => .determinado false

/-- CCCC arts. 19, 20 y 21: términos hábiles máximos del procedimiento disciplinario
    (contestación ≤ 15, convocatoria ≤ 3, prueba ≤ 15, valoración ≤ 10, resolución ≤ 10). -/
def ccccTerminosHabilesProcesoDisciplinario
    (diasHabilesContestacion diasHabilesConvocatoria diasHabilesPrueba diasHabilesValoracion diasHabilesResolucion : Nat) :
    Eval5C Bool :=
  .determinado (
    diasHabilesContestacion ≤ 15 &&
    diasHabilesConvocatoria ≤ 3 &&
    diasHabilesPrueba ≤ 15 &&
    diasHabilesValoracion ≤ 10 &&
    diasHabilesResolucion ≤ 10
  )

/-- Nivel de clasificación de información de inteligencia (Seguridad Pública art. 19). -/
inductive NivelClasificacionSp where
  | reservada | secreta | secretisima
  deriving DecidableEq, Repr

/-- Seguridad Pública art. 19 (nota: convive con referencias moduladas por auto 86-25-IN en Ley de Inteligencia):
    desclasificación a 5 años (reservada), 10 años (secreta), 15 años (secretísima); reclasificación motivada → `.indeterminadoL4`. -/
def seguridadPublicaDesclasificacionAnios (nivel : NivelClasificacionSp) (reclasificada : Bool) : Eval5C Nat :=
  match nivel with
  | .reservada   => .determinado 5
  | .secreta     => .determinado 10
  | .secretisima =>
      if reclasificada then .indeterminadoL4 "Art. 19 permite reclasificación motivada de información secretísima"
      else .determinado 15

/-- Seguridad Pública art. 20 (nota: modulación 86-25-IN documentada): resolución judicial ≤ 24 h, autorización ≤ 60 d,
    y renovación por una sola vez sujeta a solicitud debidamente justificada y nueva autorización del juez interviniente. -/
def seguridadPublicaOperacionEncubiertaPlazo
    (horasJuez diasAutorizacion : Nat)
    (esRenovacion yaRenovada solicitudJustificada nuevaAutorizacionJuez : Bool) : Eval5C Bool :=
  if esRenovacion && (yaRenovada || !solicitudJustificada || !nuevaAutorizacionJuez) then
    .determinado false
  else .determinado (horasJuez ≤ 24 && diasAutorizacion ≥ 1 && diasAutorizacion ≤ 60)

/-- Seguridad Pública art. 31: notificación del estado de excepción o renovación en ≤ 48 horas; caso contrario caduca. -/
def seguridadPublicaNotificacionExcepcion48h (horasNotificacion : Nat) : Eval5C Bool :=
  .determinado (horasNotificacion ≤ 48)

/-- Servicio Militar Obligatorio art. 71: anticipo ≤ 1 año y diferimiento ≤ 2 años (excluyentes). -/
def servicioMilitarAnticipoYDiferimiento (aniosAnticipo aniosDiferimiento : Nat) : Eval5C Bool :=
  if aniosAnticipo > 0 && aniosDiferimiento > 0 then
    .entradaInvalida "No pueden concurrir simultáneamente anticipo y diferimiento"
  else .determinado (aniosAnticipo ≤ 1 && aniosDiferimiento ≤ 2)

/-- Servicio Militar Obligatorio art. 81: sueldo en llamamiento de reservas (mes 1 = 100 %, mes 2 = 50 %, mes 3 = 25 %). -/
def servicioMilitarSueldoReservaPct (mesAusencia : Nat) : Eval5C Q5C :=
  match mesAusencia with
  | 1 => .determinado { num := 100, den := 100 }
  | 2 => .determinado { num := 50, den := 100 }
  | 3 => .determinado { num := 25, den := 100 }
  | _ => .entradaInvalida "El art. 81 regula los meses 1, 2 y 3 de ausencia"

/-- Servicio Militar Obligatorio art. 67: licencia final militar al cumplir 55 años de edad. -/
def servicioMilitarLicenciaFinal55 (edad : Nat) : Eval5C Bool :=
  .determinado (edad ≥ 55)

/-- Servicio Militar Obligatorio art. 20: legalización de situación militar dentro de 30 días desde el arribo al país. -/
def servicioMilitarRetornoExterior30d (diasDesdeArribo : Nat) : Eval5C Bool :=
  .determinado (diasDesdeArribo ≤ 30)

/-- Situación Militar y Ascenso arts. 31, 36 y 37: reserva de vacante ≤ 6 meses, mala conducta ≤ 60 d,
    y no separación si el proceso sub judice no excede de un año civil ni existe sentencia condenatoria. -/
def situacionMilitarDisponibilidadYVacante
    (mesesLicenciaVacante diasMalaConducta : Nat)
    (subJudiceExcedeUnAnioCivil sentenciaCondenatoria : Bool) : Eval5C Bool :=
  .determinado (
    mesesLicenciaVacante ≤ 6 &&
    diasMalaConducta ≤ 60 &&
    !subJudiceExcedeUnAnioCivil &&
    !sentenciaCondenatoria
  )

/-- Situación Militar y Ascenso art. 97: lista de selección por mérito exige ≥ 4 circunstancias, indispensables `d` y `e`, y mayoría absoluta. -/
def situacionMilitarSeleccionMerito
    (numCircunstancias : Nat) (cumpleD cumpleE : Bool) (votosFavor totalVocales : Nat) : Eval5C Bool :=
  if totalVocales == 0 then .entradaInvalida "El Consejo Superior debe tener vocales"
  else if votosFavor > totalVocales then .entradaInvalida "Los votos a favor no pueden exceder el total de vocales"
  else .determinado (numCircunstancias ≥ 4 && cumpleD && cumpleE && votosFavor * 2 > totalVocales)

/-- Estado funcional policial (Situación Policial art. 73). -/
inductive EstadoPolicial5C where
  | servicioActivo | transitoria | pasivo
  deriving DecidableEq, Repr

/-- Clase de garantía (Situación Policial art. 73: prohíbe solo causas políticas o servicios administrativos en activo/transitoria). -/
inductive ClaseGarantiaPolicial where
  | causaPolitica | servicioAdministrativo | otraGarantiaPrivada
  deriving DecidableEq, Repr

/-- Situación Policial arts. 27 y 31: reserva de vacante hasta 3 meses y transitoria por mala conducta ≤ 60 días
    percibiendo el `50 %` del sueldo. -/
def situacionPolicialVacanteYTransitoria (mesesVacante diasTransitoria : Nat) : Eval5C Q5C :=
  if mesesVacante > 3 then .entradaInvalida "Art. 27 limita la reserva de vacante a 3 meses"
  else if diasTransitoria > 60 then .entradaInvalida "Art. 31 limita la transitoria por mala conducta a 60 días"
  else .determinado { num := 50, den := 100 }

/-- Situación Policial art. 73: prohíbe únicamente a funcionarios en servicio activo o en transitoria
    servir de garantes en causas políticas o en servicios administrativos. -/
def situacionPolicialGarantiaPermitida (estado : EstadoPolicial5C) (garantia : ClaseGarantiaPolicial) : Eval5C Bool :=
  match estado, garantia with
  | .servicioActivo, .causaPolitica => .determinado false
  | .servicioActivo, .servicioAdministrativo => .determinado false
  | .transitoria, .causaPolitica => .determinado false
  | .transitoria, .servicioAdministrativo => .determinado false
  | _, _ => .determinado true

/-- Trata de Personas art. 42: para víctimas mayores de 18 años el acogimiento es estrictamente voluntario;
    para menores de 18 años remite al régimen protector integral → `.indeterminadoL4`. -/
def trataAcogimientoVoluntarioAdultos (edad : Nat) (consintio : Bool) : Eval5C Bool :=
  if edad > 18 then .determinado consintio
  else .indeterminadoL4 "Art. 42 regula el acogimiento voluntario para mayores de 18 años; menores sujetos a régimen protector integral"

/-- Trata de Personas DT 1.ª, 2.ª y 3.ª: reglamento ≤ 90 d, protocolos ≤ 90 d, plan nacional ≤ 12 meses. -/
def trataPlazosReglamentoYPlan (diasReglamento diasProtocolos mesesPlan : Nat) : Eval5C Bool :=
  .determinado (diasReglamento ≤ 90 && diasProtocolos ≤ 90 && mesesPlan ≤ 12)

/-- Personas Desaparecidas art. 22: la búsqueda NO concluye ni por muerte presunta; únicamente concluye
    cuando el paradero cierto o los restos identificados han sido certificados por la autoridad competente. -/
def desaparecidasBusquedaNoConcluye
    (paraderoCiertoCertificado restosIdentificadosCertificados muertePresuntaDeclarada : Bool) : Eval5C Bool :=
  let _ := muertePresuntaDeclarada
  .determinado (!(paraderoCiertoCertificado || restosIdentificadosCertificados))

/-- Personas Desaparecidas art. 47 y DT 1.ª/3.ª: entrega de información al Registro Nacional en término ≤ 5 días. -/
def desaparecidasEntregaInformacion5d (diasEntrega : Nat) : Eval5C Bool :=
  .determinado (diasEntrega ≤ 5)

/-- Cooperación con la CPI arts. 11, 14 y 17: controla de forma independiente el tope de detención ≤ 60 d
    y el plazo de entrega ≤ 30 d contados desde que existe decisión definitiva de entrega (causa justificada → `.indeterminadoL4`). -/
def cpiDetencionYEntregaPlazos
    (diasDetencion diasEntregaDesdeDecision : Nat)
    (decisionDefinitivaEmitida retrasoJustificadoProvidencia : Bool) : Eval5C Bool :=
  if diasDetencion > 60 then .determinado false
  else if !decisionDefinitivaEmitida then
    .indeterminadoL4 "Art. 17 cuenta el plazo de 30 días a partir de la decisión definitiva de entrega"
  else if diasEntregaDesdeDecision ≤ 30 then .determinado true
  else if retrasoJustificadoProvidencia then
    .indeterminadoL4 "Art. 17 permite superar 30 días cuando constan causas debidamente justificadas en providencia CNJ"
  else .determinado false

/-- Cooperación con la CPI art. 20: detención por aterrizaje imprevisto en ningún caso puede prolongarse más de 96 horas. -/
def cpiAterrizajeImprevistoDetencionValida (horasDetencion : Nat) : Eval5C Bool :=
  .determinado (horasDetencion ≤ 96)

/-- Ley de Inteligencia art. 12: requisitos acumulativos de la máxima autoridad del Sistema Nacional de Inteligencia
    (incluyendo no servicio activo en FFAA, Policía ni entidades complementarias de seguridad, y requisitos LOSEP). -/
def inteligenciaRequisitosMaximaAutoridad
    (ecuatorianoNacimiento goceDerechosPoliticos sinSentenciaDelito
     noServicioActivoFfaaPnNiComplementarias aproboConfianza sinInhabilidad cumpleRequisitosLosep : Bool) : Eval5C Bool :=
  .determinado (
    ecuatorianoNacimiento && goceDerechosPoliticos && sinSentenciaDelito &&
    noServicioActivoFfaaPnNiComplementarias && aproboConfianza && sinInhabilidad && cumpleRequisitosLosep
  )

/-- Ley de Inteligencia art. 57: si existió clasificación y al levantarse se conocen indicios de responsabilidad,
    se presume retroactivamente que operó la interrupción de prescripción y caducidad (reiniciándose el cómputo
    desde el acceso público); también permanece interrumpida mientras la información sigue clasificada. -/
def inteligenciaInterrupcionPrescripcion
    (infoClasificadaActualmente existioClasificacion indiciosResponsabilidad conocidosTrasLevantamiento : Bool) : Eval5C Bool :=
  if existioClasificacion && indiciosResponsabilidad && conocidosTrasLevantamiento then
    .determinado true
  else .determinado infoClasificadaActualmente

/-- Nivel de evento deportivo según asistencia de espectadores y participantes (Violencia en el Deporte art. 5). -/
inductive NivelEventoDeportivo where
  | micro | meso | macro | mega
  deriving DecidableEq, Repr

/-- Autoridad competente para aprobar el Plan de Seguridad según aforo autorizado (Violencia en el Deporte art. 12 lit. a). -/
inductive AutoridadPlanDeporte where
  | gadMunicipal | enteRectorRiesgos
  deriving DecidableEq, Repr

/-- Violencia en el Deporte art. 5: clasificación exacta por espectadores y participantes
    (`1..500` micro, `501..1500` meso, `1501..5000` macro, `5001+` mega). -/
def violenciaDeporteClasificarAsistencia (asistentesArt5 : Nat) : Eval5C NivelEventoDeportivo :=
  if asistentesArt5 == 0 then .entradaInvalida "El número de asistentes del evento deportivo debe ser positivo"
  else if asistentesArt5 ≤ 500 then .determinado .micro
  else if asistentesArt5 ≤ 1500 then .determinado .meso
  else if asistentesArt5 ≤ 5000 then .determinado .macro
  else .determinado .mega

/-- Violencia en el Deporte art. 12 lit. a): GAD municipal/metropolitano si aforo autorizado ≤ 5000;
    ente rector de riesgos si aforo autorizado > 5000. -/
def violenciaDeporteAutoridadPlan (aforoAutorizadoArt12 : Nat) : Eval5C AutoridadPlanDeporte :=
  if aforoAutorizadoArt12 == 0 then .entradaInvalida "El aforo autorizado del evento deportivo debe ser positivo"
  else if aforoAutorizadoArt12 ≤ 5000 then .determinado .gadMunicipal
  else .determinado .enteRectorRiesgos

/-- Apoyo Complementario FFAA a Policía arts. 9 y 16: renovación por una sola vez ≤ 30 días, con ≥ 10 días de antelación
    compatibles con la duración del decreto inicial (`diasAntelacion ≤ diasInicial ≤ 180`) y persistencia de causas. -/
def apoyoFfaaRenovacionValida
    (diasInicial diasRenovacion diasAntelacion : Nat) (persistenCausas yaRenovado : Bool) : Eval5C Bool :=
  if diasInicial == 0 || diasInicial > 180 || diasAntelacion > diasInicial then
    .entradaInvalida "La antelación de renovación debe ser compatible con el decreto inicial (1..180 días)"
  else .determinado (
    persistenCausas && !yaRenovado &&
    diasRenovacion ≥ 1 && diasRenovacion ≤ 30 &&
    diasAntelacion ≥ 10
  )

/-- Apoyo Complementario FFAA a Policía arts. 9, 10 y 12: plazo inicial ≤ 180 d, sesión COSEPE ≤ 24 h y decreto de cese ≤ 48 h. -/
def apoyoFfaaPlazosCosepeYCese (diasInicial horasCosepe horasDecretoCese : Nat) : Eval5C Bool :=
  .determinado (diasInicial ≥ 1 && diasInicial ≤ 180 && horasCosepe ≤ 24 && horasDecretoCese ≤ 48)

/-- Certifica en kernel (`decide +kernel`) que las 53 anclas de las 11 leyes de A4 existen en su índice exacto y estado `.vigente`. -/
theorem f5c_a4_anclas_vigentes :
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-la-comision-de-control-civico-de-la-corrupcion» anclas5C_a4_01 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-seguridad-publica-y-del-estado» anclas5C_a4_02 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion» anclas5C_a4_03 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-situacion-militar-y-ascenso» anclas5C_a4_04 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional» anclas5C_a4_05 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes» anclas5C_a4_06 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex» anclas5C_a4_07 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional» anclas5C_a4_08 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-de-inteligencia» anclas5C_a4_09 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport» anclas5C_a4_10 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional» anclas5C_a4_11 = true := by
  decide +kernel

/-- Teorema universal A4: la declaratoria de muerte presunta jamás altera la obligación de continuar la búsqueda (art. 22). -/
theorem f5c_a4_desaparecidas_muerte_presunta_irrelevante :
    ∀ (p r : Bool), desaparecidasBusquedaNoConcluye p r true = desaparecidasBusquedaNoConcluye p r false := by
  intro p r
  rfl

/-- Teorema universal A4: bajo igualdad de asistencia y aforo autorizado (`n > 0`), evento `.mega` coincide
    exactamente con la competencia del ente rector de riesgos. -/
theorem f5c_a4_deporte_alineacion_universal :
    ∀ n : Nat, n > 0 →
      (violenciaDeporteClasificarAsistencia n = .determinado .mega ↔
       violenciaDeporteAutoridadPlan n = .determinado .enteRectorRiesgos) := by
  intro n hn
  unfold violenciaDeporteClasificarAsistencia violenciaDeporteAutoridadPlan
  have hne : (n == 0) = false := by
    cases n with
    | zero => omega
    | succ k => rfl
  simp only [hne, Bool.false_eq_true, ↓reduceIte]
  by_cases h500 : n ≤ 500
  · have h5000 : n ≤ 5000 := by omega
    simp [h500, h5000]
  · by_cases h1500 : n ≤ 1500
    · have h5000 : n ≤ 5000 := by omega
      simp [h500, h1500, h5000]
    · by_cases h5000 : n ≤ 5000
      · simp [h500, h1500, h5000]
      · simp [h500, h1500, h5000]

/-- Teorema universal A4: toda renovación válida de Apoyo Complementario FFAA garantiza techo acumulado `≤ 210` días. -/
theorem f5c_a4_apoyo_ffaa_techo_210 :
    ∀ (dIni dRen dAnt : Nat) (pc yr : Bool),
      apoyoFfaaRenovacionValida dIni dRen dAnt pc yr = .determinado true →
      dIni + dRen ≤ 210 := by
  intro dIni dRen dAnt pc yr h
  unfold apoyoFfaaRenovacionValida at h
  split at h
  · simp at h
  · rename_i hneg
    simp [Bool.and_eq_true] at h
    have hle180 : dIni ≤ 180 := by
      by_cases hle : dIni ≤ 180
      · exact hle
      · exfalso
        apply hneg
        have : dIni > 180 := by omega
        simp [this]
    omega

/-- Certifica reglas ejecutables de CCCC, Seguridad Pública, Servicio Militar, Situación Militar y Situación Policial. -/
theorem f5c_a4_cccc_seguridad_militar_policial :
    ccccSuspensionPorCausalDestitucion .b = .determinado true ∧
    ccccSuspensionPorCausalDestitucion .a = .determinado false ∧
    ccccTerminosHabilesProcesoDisciplinario 15 3 15 10 10 = .determinado true ∧
    seguridadPublicaDesclasificacionAnios .reservada false = .determinado 5 ∧
    seguridadPublicaDesclasificacionAnios .secreta false = .determinado 10 ∧
    seguridadPublicaDesclasificacionAnios .secretisima false = .determinado 15 ∧
    seguridadPublicaDesclasificacionAnios .secretisima true =
      .indeterminadoL4 "Art. 19 permite reclasificación motivada de información secretísima" ∧
    seguridadPublicaOperacionEncubiertaPlazo 24 60 true false true true = .determinado true ∧
    seguridadPublicaOperacionEncubiertaPlazo 24 60 true false false true = .determinado false ∧
    seguridadPublicaOperacionEncubiertaPlazo 24 60 true true true true = .determinado false ∧
    seguridadPublicaNotificacionExcepcion48h 48 = .determinado true ∧
    seguridadPublicaNotificacionExcepcion48h 49 = .determinado false ∧
    servicioMilitarAnticipoYDiferimiento 1 0 = .determinado true ∧
    servicioMilitarAnticipoYDiferimiento 0 2 = .determinado true ∧
    servicioMilitarSueldoReservaPct 1 = .determinado { num := 100, den := 100 } ∧
    servicioMilitarSueldoReservaPct 2 = .determinado { num := 50, den := 100 } ∧
    servicioMilitarSueldoReservaPct 3 = .determinado { num := 25, den := 100 } ∧
    servicioMilitarLicenciaFinal55 55 = .determinado true ∧
    servicioMilitarRetornoExterior30d 30 = .determinado true ∧
    situacionMilitarDisponibilidadYVacante 6 60 false false = .determinado true ∧
    situacionMilitarSeleccionMerito 4 true true 4 7 = .determinado true ∧
    situacionPolicialVacanteYTransitoria 3 60 = .determinado { num := 50, den := 100 } ∧
    situacionPolicialGarantiaPermitida .servicioActivo .causaPolitica = .determinado false ∧
    situacionPolicialGarantiaPermitida .servicioActivo .otraGarantiaPrivada = .determinado true ∧
    situacionPolicialGarantiaPermitida .pasivo .causaPolitica = .determinado true := by
  decide +kernel

/-- Certifica reglas ejecutables de Trata, Personas Desaparecidas, Cooperación CPI, Inteligencia, Violencia Deporte y Apoyo FFAA. -/
theorem f5c_a4_trata_desaparecidas_cpi_inteligencia_deporte_apoyo :
    trataAcogimientoVoluntarioAdultos 19 false = .determinado false ∧
    trataAcogimientoVoluntarioAdultos 19 true = .determinado true ∧
    trataAcogimientoVoluntarioAdultos 17 false =
      .indeterminadoL4 "Art. 42 regula el acogimiento voluntario para mayores de 18 años; menores sujetos a régimen protector integral" ∧
    trataPlazosReglamentoYPlan 90 90 12 = .determinado true ∧
    desaparecidasBusquedaNoConcluye false false true = .determinado true ∧
    desaparecidasBusquedaNoConcluye true false false = .determinado false ∧
    desaparecidasEntregaInformacion5d 5 = .determinado true ∧
    cpiDetencionYEntregaPlazos 60 30 true false = .determinado true ∧
    cpiDetencionYEntregaPlazos 60 31 true true =
      .indeterminadoL4 "Art. 17 permite superar 30 días cuando constan causas debidamente justificadas en providencia CNJ" ∧
    cpiDetencionYEntregaPlazos 60 10 false false =
      .indeterminadoL4 "Art. 17 cuenta el plazo de 30 días a partir de la decisión definitiva de entrega" ∧
    cpiAterrizajeImprevistoDetencionValida 96 = .determinado true ∧
    cpiAterrizajeImprevistoDetencionValida 97 = .determinado false ∧
    inteligenciaRequisitosMaximaAutoridad true true true true true true true = .determinado true ∧
    inteligenciaInterrupcionPrescripcion false true true true = .determinado true ∧
    inteligenciaInterrupcionPrescripcion true false false false = .determinado true ∧
    violenciaDeporteClasificarAsistencia 500 = .determinado .micro ∧
    violenciaDeporteClasificarAsistencia 501 = .determinado .meso ∧
    violenciaDeporteClasificarAsistencia 5000 = .determinado .macro ∧
    violenciaDeporteClasificarAsistencia 5001 = .determinado .mega ∧
    violenciaDeporteAutoridadPlan 5000 = .determinado .gadMunicipal ∧
    violenciaDeporteAutoridadPlan 5001 = .determinado .enteRectorRiesgos ∧
    apoyoFfaaRenovacionValida 180 30 10 true false = .determinado true ∧
    apoyoFfaaRenovacionValida 180 30 9 true false = .determinado false ∧
    apoyoFfaaPlazosCosepeYCese 180 24 48 = .determinado true := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
