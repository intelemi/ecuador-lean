-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A6.EducacionCulturaDeporte

def slugLOEI : String := "ley-organica-de-educacion-intercultural"
def slugLOES : String := "ley-organica-de-educacion-superior"
def slugCultura : String := "ley-organica-de-cultura"
def slugDeporte : String := "ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion"

-- 1. LOEI — Faltas estudiantiles arts. 211–212 (CERTIFICACIÓN KERNEL DE EA15 — P0-05)
inductive FaltaEstudiantilLOEI211 where
  | litA_FraudeAcademico
  | litB_AlterarPazConvivencia
  | litC_ViolenciaHechoOPalabra
  | litD_DeteriorarODestruirBienes
  | litE_IncumplirLey
  | litF_ObstaculizarActividades
  | litG_SocavarDignidad
  deriving Repr, DecidableEq, BEq

def todasFaltasArt211 : List FaltaEstudiantilLOEI211 :=
  [ .litA_FraudeAcademico,
    .litB_AlterarPazConvivencia,
    .litC_ViolenciaHechoOPalabra,
    .litD_DeteriorarODestruirBienes,
    .litE_IncumplirLey,
    .litF_ObstaculizarActividades,
    .litG_SocavarDignidad ]

inductive SancionEstudiantilLOEI212 where
  | amonestacionEscrita
  | suspensionTemporal
  | separacionDefinitiva
  deriving Repr, DecidableEq, BEq

/-- Mapeo directo literal de LOEI art. 212 sobre los 7 literales de art. 211:
    lit. a -> {b}; lit. b -> {e, f}; lit. c -> {a, c, g}; lit. d -> `none` (hueco directo EA15). -/
def sancionDirectaArt212 : FaltaEstudiantilLOEI211 → Option SancionEstudiantilLOEI212
  | .litB_AlterarPazConvivencia => some .amonestacionEscrita
  | .litE_IncumplirLey => some .suspensionTemporal
  | .litF_ObstaculizarActividades => some .suspensionTemporal
  | .litA_FraudeAcademico => some .separacionDefinitiva
  | .litC_ViolenciaHechoOPalabra => some .separacionDefinitiva
  | .litG_SocavarDignidad => some .separacionDefinitiva
  | .litD_DeteriorarODestruirBienes => none

structure ContextoFaltaEstudiantilLOEI where
  falta : FaltaEstudiantilLOEI211
  enCompetenciaJuntaArt211 : Bool
  ejercicioDerechoExpresionLitF : Bool
  reincidenciaPrevia : Option SancionEstudiantilLOEI212
  deriving Repr, DecidableEq, BEq

inductive ResultadoFaltaEstudiantilLOEI where
  | fueraCompetenciaJuntaArt211
  | sinFaltaPorEjercicioDerechoLitF
  | sancionAsignada (s : SancionEstudiantilLOEI212)
  | huecoEA15SinCorrespondenciaDirectaArt212
  deriving Repr, DecidableEq, BEq

/-- Evaluador completo de LOEI arts. 211–212 incorporando competencia de Junta Distrital,
    excepción de ejercicio de derecho de expresión/asociación/protesta en lit. f, reincidencia
    expresa del art. 212.b/c y el hueco de correspondencia directa del literal d (`EA15`). -/
def evaluarSancionEstudiantilLOEI212 (ctx : ContextoFaltaEstudiantilLOEI) : ResultadoFaltaEstudiantilLOEI :=
  if !ctx.enCompetenciaJuntaArt211 then .fueraCompetenciaJuntaArt211
  else if ctx.falta == .litF_ObstaculizarActividades && ctx.ejercicioDerechoExpresionLitF then
    .sinFaltaPorEjercicioDerechoLitF
  else
    match ctx.reincidenciaPrevia with
    | some .amonestacionEscrita => .sancionAsignada .suspensionTemporal
    | some .suspensionTemporal => .sancionAsignada .separacionDefinitiva
    | some .separacionDefinitiva => .sancionAsignada .separacionDefinitiva
    | none =>
        match sancionDirectaArt212 ctx.falta with
        | some s => .sancionAsignada s
        | none => .huecoEA15SinCorrespondenciaDirectaArt212

-- 2. LOEI — Régimen disciplinario docente/directivo arts. 207, 209, 210, 213 (EA16 — P0-04, P1-01, P1-02)
inductive AmbitoInstitucionLOEI where
  | publica
  | municipal
  | fiscomisionalPromotorPublico
  | particular
  | fiscomisionalParticular
  deriving Repr, DecidableEq, BEq

def perteneceRegimenArt210 : AmbitoInstitucionLOEI → Bool
  | .publica => true
  | .municipal => true
  | .fiscomisionalPromotorPublico => true
  | .particular => false
  | .fiscomisionalParticular => false

structure CasoRetencionDocumentosLOEI where
  retieneDocumentosAcademicosEstudiante : Bool
  conductaDeliberada : Bool
  ambito : AmbitoInstitucionLOEI
  previoSumarioAdministrativo : Bool
  reincidente : Bool
  deriving Repr, DecidableEq, BEq

inductive VeredictoRetencionLOEIEA16 where
  | sinInfraccion
  | procedimientoInvalidoSinSumario
  | soloLeveArt207cMulta10PctPublica
  | soloLeveArt207cReincidenciaSuspension30dPublica
  | soloLeveArt207cNoListadaEnArt213Particular
  | solapamientoTextualEA16Publico
  | solapamientoTextualEA16Particular
  deriving Repr, DecidableEq, BEq

/-- Evalúa retención de documentos académicos bajo LOEI arts. 207.c, 209.b, 210 y 213:
    exige `previoSumarioAdministrativo` (art. 210/213), modela la reincidencia leve (30 días
    de suspensión sin sueldo en art. 210.a inc. 2), distingue el ámbito institucional completo
    (pública/municipal/fiscomisional de promotor público vs. particular) y marca el solapamiento
    textual literal cuando la retención es deliberada (documentando tensión entre lex specialis
    y Const. art. 76.5). -/
def evaluarRetencionDocumentosLOEI (c : CasoRetencionDocumentosLOEI) : VeredictoRetencionLOEIEA16 :=
  if !c.retieneDocumentosAcademicosEstudiante then .sinInfraccion
  else if !c.previoSumarioAdministrativo then .procedimientoInvalidoSinSumario
  else if c.conductaDeliberada then
    if perteneceRegimenArt210 c.ambito then .solapamientoTextualEA16Publico
    else .solapamientoTextualEA16Particular
  else
    if perteneceRegimenArt210 c.ambito then
      if c.reincidente then .soloLeveArt207cReincidenciaSuspension30dPublica
      else .soloLeveArt207cMulta10PctPublica
    else .soloLeveArt207cNoListadaEnArt213Particular

/-- Remisión relativa literal indiscutible de art. 210 lit. a: el «artículo precedente» es `209`
    (infracciones muy graves), mientras las infracciones leves residen en `207`. -/
def articuloPrecedenteArt210 : Nat := 209
def articuloInfraccionesLevesLOEI : Nat := 207

-- 3. LOEI jornada docente (art. 192 — P0-11 corregido) y año lectivo presencial (art. 62)
inductive ModalidadJornadaLOEI where
  | presencialOrdinaria
  | especialEnLineaSemipresencialDistanciaAbierta
  deriving Repr, DecidableEq, BEq

inductive ResultadoJornadaLOEI where
  | ordinariaConforme40hMax8h
  | requierePagoHorasExtraOSuplementarias
  | fueraDeJornadaOrdinaria40h
  | regimenEspecialReglamentarioL4
  deriving Repr, DecidableEq, BEq

/-- LOEI art. 192: la jornada ordinaria semanal es exactamente de 40 horas reloj de lunes a viernes
    y no superior a 8 horas diarias (en caso contrario proceden horas extraordinarias/suplementarias);
    las modalidades en línea, semipresencial, a distancia y abierta remiten al Reglamento (L4). -/
def evaluarJornadaDocenteLOEI (mod : ModalidadJornadaLOEI) (horasSemanales horasDiarias : Nat) : ResultadoJornadaLOEI :=
  match mod with
  | .especialEnLineaSemipresencialDistanciaAbierta => .regimenEspecialReglamentarioL4
  | .presencialOrdinaria =>
      if horasDiarias > 8 then .requierePagoHorasExtraOSuplementarias
      else if horasSemanales == 40 then .ordinariaConforme40hMax8h
      else .fueraDeJornadaOrdinaria40h

def anioLectivoPresencialDiasLOEI : Nat := 200

-- 4. LOES (arts. 60 [modulado], 62, 63, 64-1, 77, 80 — P0-10 y P1-11 corregidos)
/-- Verifica participación en cogobierno LOES con los DOS denominadores literales diferenciados:
    - Art. 60 (modulado): 25 %–50 % del personal académico con voto EXCLUYENDO rector y vicerrectores
      (`baseEst = personalAcademicoConVoto - autoridadesExcluidasArt60`).
    - Art. 62: 1 %–5 % del total del personal académico con voto (`personalAcademicoConVoto`). -/
def cumpleCogobiernoLOES (personalAcademicoConVoto autoridadesExcluidasArt60 estudiantes servidores : Nat) : Option Bool :=
  if personalAcademicoConVoto == 0 || autoridadesExcluidasArt60 ≥ personalAcademicoConVoto then none
  else
    let baseEst := personalAcademicoConVoto - autoridadesExcluidasArt60
    let okEst := 25 * baseEst ≤ 100 * estudiantes && 100 * estudiantes ≤ 50 * baseEst
    let okServ := 1 * personalAcademicoConVoto ≤ 100 * servidores && 100 * servidores ≤ 5 * personalAcademicoConVoto
    some (okEst && okServ)

def cumpleQuorumCogobiernoLOES (integrantes presentes : Nat) : Option Bool :=
  if integrantes == 0 || presentes > integrantes then none
  else some (2 * presentes > integrantes)

def cumpleSolicitudRemocionLOES64i1 (integrantes solicitantes : Nat) : Option Bool :=
  if integrantes == 0 || solicitantes > integrantes then none
  else some (3 * solicitantes ≥ 2 * integrantes)

def cumpleBecasMinimasLOES77 (estudiantesRegulares becarios : Nat) : Option Bool :=
  if estudiantesRegulares == 0 || becarios > estudiantesRegulares then none
  else some (10 * becarios ≥ estudiantesRegulares)

/-- Criterios cuantitativos parciales de gratuidad LOES art. 80: lit. a (matrícula ≥ 60 % de malla)
    y lit. h (pérdida definitiva por reprobación acumulativa ≥ 30 %); criterios c/d/e son L4. -/
def cumpleMatriculaMinimaGratuidadLOES80a (materiasMalla matriculadas : Nat) : Option Bool :=
  if materiasMalla == 0 || matriculadas > materiasMalla then none
  else some (100 * matriculadas ≥ 60 * materiasMalla)

def pierdeGratuidadPorReprobacionLOES80h (materiasCursadas reprobadas : Nat) : Option Bool :=
  if materiasCursadas == 0 || reprobadas > materiasCursadas then none
  else some (100 * reprobadas ≥ 30 * materiasCursadas)

-- 5. Ley Orgánica de Cultura (arts. 170, 171, 173) y Deporte (arts. 77, 80, 81)
def prescripcionCulturaAnios (esPatrimonioCultural : Bool) : Nat :=
  if esPatrimonioCultural then 10 else 5

/-- Mayoría simple y quórum mitad más uno con redondeo al entero inmediato superior (Deporte arts. 80–81). -/
def mitadMasUnoEnteroDeporte (n : Nat) : Option Nat :=
  if n == 0 then none
  else some (n / 2 + 1)

-- TEOREMAS VERIFICADOS EN KERNEL
/-- EA15: en el catálogo directo de LOEI art. 212 sobre las 7 faltas de art. 211, exactamente
    6 de 7 reciben sanción y el literal `d` es el único omitido; el evaluador incorpora además
    competencia de Junta, excepción lit. f y reincidencia del art. 212.b/c. -/
theorem loei_ea15_hueco_unico_literal_d_y_reincidencia :
    todasFaltasArt211.length = 7 ∧
    (todasFaltasArt211.filter (fun f => (sancionDirectaArt212 f).isNone)) =
      [.litD_DeteriorarODestruirBienes] ∧
    evaluarSancionEstudiantilLOEI212 ⟨.litD_DeteriorarODestruirBienes, true, false, none⟩ =
      .huecoEA15SinCorrespondenciaDirectaArt212 ∧
    evaluarSancionEstudiantilLOEI212 ⟨.litB_AlterarPazConvivencia, true, false, some .amonestacionEscrita⟩ =
      .sancionAsignada .suspensionTemporal ∧
    evaluarSancionEstudiantilLOEI212 ⟨.litE_IncumplirLey, true, false, some .suspensionTemporal⟩ =
      .sancionAsignada .separacionDefinitiva ∧
    evaluarSancionEstudiantilLOEI212 ⟨.litF_ObstaculizarActividades, true, true, none⟩ =
      .sinFaltaPorEjercicioDerechoLitF ∧
    evaluarSancionEstudiantilLOEI212 ⟨.litD_DeteriorarODestruirBienes, false, false, none⟩ =
      .fueraCompetenciaJuntaArt211 := by
  decide +kernel

/-- EA16: remisión relativa desfasada en art. 210.a (209 ≠ 207) y solapamiento textual en retención
    deliberada de documentos académicos (art. 207.c vs. art. 209.b), con sumario previo, reincidencia
    de 30 días y distinción institucional completa. -/
theorem loei_ea16_remision_desfasada_y_solapamiento :
    articuloPrecedenteArt210 ≠ articuloInfraccionesLevesLOEI ∧
    evaluarRetencionDocumentosLOEI ⟨true, true, .publica, true, false⟩ = .solapamientoTextualEA16Publico ∧
    evaluarRetencionDocumentosLOEI ⟨true, true, .particular, true, false⟩ = .solapamientoTextualEA16Particular ∧
    evaluarRetencionDocumentosLOEI ⟨true, false, .fiscomisionalPromotorPublico, true, false⟩ =
      .soloLeveArt207cMulta10PctPublica ∧
    evaluarRetencionDocumentosLOEI ⟨true, false, .municipal, true, true⟩ =
      .soloLeveArt207cReincidenciaSuspension30dPublica ∧
    evaluarRetencionDocumentosLOEI ⟨true, false, .particular, true, false⟩ =
      .soloLeveArt207cNoListadaEnArt213Particular ∧
    evaluarRetencionDocumentosLOEI ⟨true, true, .publica, false, false⟩ =
      .procedimientoInvalidoSinSumario := by
  decide +kernel

theorem loei_jornada_loes_cultura_deporte_controles :
    evaluarJornadaDocenteLOEI .presencialOrdinaria 40 8 = .ordinariaConforme40hMax8h ∧
    evaluarJornadaDocenteLOEI .presencialOrdinaria 20 4 = .fueraDeJornadaOrdinaria40h ∧
    evaluarJornadaDocenteLOEI .presencialOrdinaria 40 9 = .requierePagoHorasExtraOSuplementarias ∧
    evaluarJornadaDocenteLOEI .especialEnLineaSemipresencialDistanciaAbierta 20 4 = .regimenEspecialReglamentarioL4 ∧
    cumpleCogobiernoLOES 100 4 24 3 = some true ∧
    cumpleCogobiernoLOES 100 0 24 3 = some false ∧
    cumpleQuorumCogobiernoLOES 10 5 = some false ∧
    cumpleQuorumCogobiernoLOES 10 6 = some true ∧
    cumpleSolicitudRemocionLOES64i1 9 6 = some true ∧
    cumpleBecasMinimasLOES77 1000 100 = some true ∧
    cumpleMatriculaMinimaGratuidadLOES80a 10 6 = some true ∧
    pierdeGratuidadPorReprobacionLOES80h 10 3 = some true ∧
    prescripcionCulturaAnios false = 5 ∧
    prescripcionCulturaAnios true = 10 ∧
    mitadMasUnoEnteroDeporte 11 = some 6 := by
  decide +kernel

end LeyesEc.Ejecutable.A6.EducacionCulturaDeporte
