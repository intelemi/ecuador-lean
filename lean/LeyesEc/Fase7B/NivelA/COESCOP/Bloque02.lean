import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COESCOP.Bloque02

Formalización granular integral de las 103 unidades del Bloque02 del
**Código Orgánico de las Entidades de Seguridad Ciudadana y Orden Público (COESCOP)**
(`codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico`):
- Cesación policial y disciplina policial (Arts. 114–118)
- Competencia y procedimiento disciplinario policial: recurso 3d, suspensión 90d,
  notificación 72h, contestación 10d, audiencia 3d/7d/2d/2 inasistencias,
  resolución 3d, apelación 5d/10d/15d/1d (Arts. 122–125, 127–135)
- Sistema Especializado Integral de Investigación, Medicina Legal y Ciencias Forenses
  y Servicio Nacional de Medicina Legal y Ciencias Forenses: órganos, informe trimestral 3m,
  carrera, promoción <2 faltas graves, faltas 24h/2d/3d+, comité 3 miembros, asesoría técnica 2/1,
  procedimiento 2d/3d/365d/3d/8d/10d/7d/2 inasistencias (Arts. 136–178)
- Entidades Complementarias de Seguridad: ingreso <2 pensiones, estabilidad 90d, ascenso <2 graves,
  traslados 2a + 1 prórroga, cesación 2 reprobaciones, renuncia y devengación 3x con retribución
  proporcional, informe trimestral 3m, antigüedad y CVA 48h (Arts. 218–259).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COESCOP.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico"
def codigoPadre : String := "COESCOP"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-114", "art-115", "art-116", "art-117", "art-118", "art-122", "art-123", "art-124"
  , "art-125", "art-127", "art-128", "art-129", "art-130", "art-131", "art-132", "art-133"
  , "art-134", "art-135", "art-136", "art-137", "art-138", "art-139", "art-140", "art-141"
  , "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149"
  , "art-150", "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157"
  , "art-158", "art-159", "art-160", "art-161", "art-162", "art-163", "art-164", "art-165"
  , "art-166", "art-167", "art-168", "art-169", "art-170", "art-171", "art-172", "art-173"
  , "art-174", "art-175", "art-176", "art-177", "art-178", "art-218", "art-219", "art-220"
  , "art-221", "art-222", "art-223", "art-224", "art-225", "art-226", "art-227", "art-228"
  , "art-229", "art-230", "art-231", "art-232", "art-233", "art-234", "art-235", "art-236"
  , "art-237", "art-238", "art-239", "art-240", "art-241", "art-242", "art-243", "art-244"
  , "art-245", "art-246", "art-247", "art-248", "art-249", "art-250", "art-251", "art-252"
  , "art-253", "art-254", "art-255", "art-256", "art-257", "art-258", "art-259"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 115 COESCOP: decisión sobre solicitud voluntaria de cese policial. -/
inductive DecisionCeseVoluntarioArt115 where
  | aceptado
  | negadoTemporalmente
  deriving DecidableEq, Repr, BEq

/-- Art. 116 COESCOP: situación del servidor policial ante no ascenso. -/
inductive SituacionNoAscensoArt116 where
  | cesado
  | continuaEnGradoPorFaltaVacante
  deriving DecidableEq, Repr, BEq

/-- Art. 122 COESCOP: categoría de falta y órgano competente disciplinario en Policía Nacional. -/
inductive GravedadFaltaPNArt122 where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive OrganoDisciplinarioPNArt122 where
  | superiorJerarquico
  | asuntosInternosEInspectoria
  | superiorDeQuienSanciono
  | ministroRector
  deriving DecidableEq, Repr, BEq

/-- Art. 131 COESCOP: desenlace procesal de audiencia en sumario policial. -/
inductive ResultadoAudienciaSumarioArt131 where
  | enPlazoNormal
  | nuevaAudienciaCasoFortuito
  | resuelveEnMeritoExpediente
  | sancionaYReemplazaSustanciadora
  | fueraDePlazo
  deriving DecidableEq, Repr, BEq

/-- Art. 136 COESCOP: subsistemas del Sistema Especializado Integral de Investigación. -/
inductive SubsistemaInvestigacionArt136 where
  | investigacionOperativaPenal
  | medicinaLegalYCienciasForenses
  deriving DecidableEq, Repr, BEq

/-- Art. 137 COESCOP: órganos que conforman el Sistema. -/
inductive OrganoSistemaInvestigacionArt137 where
  | organoGobierno
  | organoDireccion
  | organoAdministracion
  | entidadesOperativas
  deriving DecidableEq, Repr, BEq

/-- Art. 142 COESCOP: entidades operativas del Sistema. -/
inductive EntidadOperativaSistemaArt142 where
  | enteInvestigacionPoliciaNacional
  | servicioNacionalMedicinaLegalForense
  deriving DecidableEq, Repr, BEq

/-- Art. 168 COESCOP: órgano disciplinario competente en el SNMLCF. -/
inductive OrganoDisciplinarioForenseArt168 where
  | jefeUnidadOperativa
  | comiteAdministracionDisciplinaria
  | institucionOrigenServidor
  deriving DecidableEq, Repr, BEq

/-- Art. 242 COESCOP: resultado de solicitud de renuncia en entidades complementarias. -/
inductive DecisionRenunciaComplementariaArt242 where
  | rechazadaPorSumarioEnCurso
  | aceptadaSinRetribucion
  | aceptadaConRetribucionProporcional
  deriving DecidableEq, Repr, BEq

/-- Art. 256 COESCOP: perfil comparable de antigüedad en el grado. -/
structure PerfilAntiguedadArt256 where
  tiempoEnGradoMeses : Meses
  puntajeMeritosNeto : Nat
  puntajeAcademico : Nat
  deriving DecidableEq, Repr, BEq

/-- Art. 257 COESCOP: entidades complementarias de seguridad de la Función Ejecutiva. -/
inductive EntidadComplementariaEjecutivaArt257 where
  | cuerpoVigilanciaAduanera
  | cuerpoVigilanciaCTE
  | cuerpoSeguridadVigilanciaPenitenciaria
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (sin catch-alls ni constantes muertas)
-- ============================================================================

/-- Art. 114 COESCOP: validez formal de la solicitud voluntaria de cese policial. -/
def solicitudCeseVoluntarioValidaArt114 (documentoEscrito dirigidoAutoridadNominadora : Bool) : Bool :=
  documentoEscrito && dirigidoAutoridadNominadora

/-- Art. 115 COESCOP: causales de negación temporal del cese voluntario y continuidad
    obligatoria de sumario disciplinario ya iniciado. -/
def resolucionCeseVoluntarioArt115 (accionPenalEnFunciones graveAlteracionOrdenPublico
    pendienteDevengacionCurso canceloValorInvertido sumarioIniciado : Bool) :
    DecisionCeseVoluntarioArt115 × Bool :=
  let denegadoPorDevengacion := pendienteDevengacionCurso && !canceloValorInvertido
  let decision :=
    if accionPenalEnFunciones || graveAlteracionOrdenPublico || denegadoPorDevengacion then
      .negadoTemporalmente
    else .aceptado
  (decision, sumarioIniciado)

/-- Art. 116 COESCOP: cese por no ascenso tras agotar impugnaciones, salvo falta de vacante
    orgánica con requisitos y curso aprobados y necesidad institucional justificada. -/
def situacionPorNoAscensoArt116 (cumplioRequisitosYCurso existenVacantes
    declaradoAptoEnRecursos necesidadInstitucionalJustificada : Bool) : SituacionNoAscensoArt116 :=
  if cumplioRequisitosYCurso && !existenVacantes && necesidadInstitucionalJustificada then
    .continuaEnGradoPorFaltaVacante
  else if cumplioRequisitosYCurso && declaradoAptoEnRecursos then
    .continuaEnGradoPorFaltaVacante
  else .cesado

/-- Art. 117 COESCOP: la obediencia a órdenes superiores no exime de responsabilidad. -/
def responsabilidadPorOrdenSuperiorArt117 (ordenLegitima ejecutadaPorSubordinado : Bool) : Bool :=
  ejecutadaPorSubordinado || !ordenLegitima

/-- Art. 118 COESCOP: validez de la sanción administrativa disciplinaria policial. -/
def sancionDisciplinariaValidaArt118 (previoProcedimiento debidoProceso derechoDefensa : Bool) : Bool :=
  previoProcedimiento && debidoProceso && derechoDefensa

/-- Art. 122 COESCOP: órgano competente según gravedad de falta y etapa procesal. -/
def organoCompetenteDisciplinarioPNArt122 (g : GravedadFaltaPNArt122) (esApelacion : Bool) :
    OrganoDisciplinarioPNArt122 :=
  match g, esApelacion with
  | .leve, false => .superiorJerarquico
  | .leve, true => .superiorDeQuienSanciono
  | .grave, false => .asuntosInternosEInspectoria
  | .muyGrave, false => .asuntosInternosEInspectoria
  | .grave, true => .ministroRector
  | .muyGrave, true => .ministroRector

/-- Art. 123 COESCOP: prohibición de sanciones y reclamos administrativos colectivos. -/
def procedimientoYReclamoIndividualArt123 (esSancionIndividual esReclamoIndividual : Bool) : Bool :=
  esSancionIndividual && esReclamoIndividual

/-- Art. 124 COESCOP: responsabilidad por omisión de informar en el mismo tipo de la falta. -/
def responsabilidadPorOmisionAvisoArt124 (conocioFalta informoInmediatamente : Bool) : Bool :=
  !conocioFalta || informoInmediatamente

/-- Art. 125 COESCOP: 4 requisitos de contenido y reducción a escrito de denuncia verbal. -/
def denunciaDisciplinariaValidaArt125 (identificacionDenunciado hechosYCircunstancias
    indiciosLicitos datosYDireccionDenunciante esVerbal suscritaPorAmbos : Bool) : Bool :=
  identificacionDenunciado && hechosYCircunstancias && indiciosLicitos &&
  datosYDireccionDenunciante && (!esVerbal || suscritaPorAmbos)

/-- Art. 127 COESCOP: término de `3` días para recurrir sanción por falta leve. -/
def terminoRecursoFaltaLeveDiasArt127 : Dias := ⟨3⟩

def evaluarRecursoFaltaLeveArt127 (diasDesdeNotificacion : Dias) (suspendido : Bool) :
    EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasDesdeNotificacion ⟨0⟩ terminoRecursoFaltaLeveDiasArt127 suspendido

/-- Art. 129 COESCOP: suspensión provisional en presuntas faltas muy graves con remuneración
    hasta por `90` días término y restricción a apoyo administrativo sin uniforme ni mando. -/
def maxDiasRemuneracionSuspensionArt129 : Dias := ⟨90⟩

def suspensionProvisionalValidaArt129 (presuntaFaltaMuyGrave diasSuspension : Dias)
    (soloApoyoAdmin usaUniformeOMando : Bool) (esMuyGrave : Bool) : Bool :=
  esMuyGrave &&
  decide (presuntaFaltaMuyGrave.valor ≤ maxDiasRemuneracionSuspensionArt129.valor) &&
  decide (diasSuspension.valor ≤ maxDiasRemuneracionSuspensionArt129.valor) &&
  soloApoyoAdmin && !usaUniformeOMando

/-- Art. 130 COESCOP: notificación del auto inicial dentro de `72` horas y término de `10` días
    para contestar; rebeldía cesa al comparecer. -/
def plazoNotificacionAutoInicialHorasArt130 : Horas := ⟨72⟩
def terminoContestacionSumarioDiasArt130 : Dias := ⟨10⟩

def evaluarNotificacionYContestacionArt130 (horasNotif : Horas) (diasContestacion : Dias)
    (suspendido : Bool) : Bool × EstadoPlazoProcesal :=
  ( decide (horasNotif.valor ≤ plazoNotificacionAutoInicialHorasArt130.valor)
  , evaluarPlazoProcesal diasContestacion ⟨0⟩ terminoContestacionSumarioDiasArt130 suspendido
  )

/-- Art. 131 COESCOP: audiencia en sumario PN (`3` días notificación, `7` días fijación,
    `2` días nueva audiencia por fuerza mayor o nueva sustanciadora, `2` inasistencias). -/
def terminoNotificacionAudienciaDiasArt131 : Dias := ⟨3⟩
def terminoFijacionAudienciaDiasArt131 : Dias := ⟨7⟩
def terminoNuevaAudienciaDiasArt131 : Dias := ⟨2⟩
def maxInasistenciasSumariadoArt131 : Nat := 2

def evaluarAudienciaSumarioPNArt131 (diasNotif diasFijacion diasNueva : Dias)
    (inasistenciasSumariado : Nat) (casoFortuito fallaSustanciadora : Bool) :
    ResultadoAudienciaSumarioArt131 :=
  if fallaSustanciadora then
    if diasNueva.valor ≤ terminoNuevaAudienciaDiasArt131.valor then
      .sancionaYReemplazaSustanciadora
    else .fueraDePlazo
  else if inasistenciasSumariado ≥ maxInasistenciasSumariadoArt131 then
    .resuelveEnMeritoExpediente
  else if casoFortuito then
    if diasNueva.valor ≤ terminoNuevaAudienciaDiasArt131.valor then .nuevaAudienciaCasoFortuito
    else .fueraDePlazo
  else if diasNotif.valor ≤ terminoNotificacionAudienciaDiasArt131.valor &&
          diasFijacion.valor ≤ terminoFijacionAudienciaDiasArt131.valor then
    .enPlazoNormal
  else .fueraDePlazo

/-- Art. 132 COESCOP: resolución motivada en audiencia por Inspectoría General. -/
def resolucionEnAudienciaValidaArt132 (resueltaEnAudiencia motivada porInspectoria : Bool) : Bool :=
  resueltaEnAudiencia && motivada && porInspectoria

/-- Art. 133 COESCOP: notificación de resolución en `3` días y restitución inmediata si absuelve. -/
def terminoNotificacionResolucionDiasArt133 : Dias := ⟨3⟩

def notificacionYRestitucionValidaArt133 (diasNotif : Dias) (esAbsolutoria seIncorporaInmediato
    registroTalentoHumano : Bool) : Bool :=
  decide (diasNotif.valor ≤ terminoNotificacionResolucionDiasArt133.valor) &&
  (!esAbsolutoria || seIncorporaInmediato) &&
  (esAbsolutoria || registroTalentoHumano)

/-- Art. 134 COESCOP: apelación en `5` días (en el país) o `10` días (fuera del país),
    resolución ministerial en `15` días y notificación en `1` día. -/
def terminoApelacionPaisDiasArt134 : Dias := ⟨5⟩
def terminoApelacionExteriorDiasArt134 : Dias := ⟨10⟩
def terminoResolucionApelacionDiasArt134 : Dias := ⟨15⟩
def terminoNotificacionApelacionDiasArt134 : Dias := ⟨1⟩

def evaluarApelacionSumarioPNArt134 (fueraDelPais : Bool)
    (diasApelacion diasResolucion diasNotificacion : Dias) : Bool :=
  let limApel :=
    if fueraDelPais then terminoApelacionExteriorDiasArt134 else terminoApelacionPaisDiasArt134
  decide (diasApelacion.valor ≤ limApel.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionApelacionDiasArt134.valor) &&
  decide (diasNotificacion.valor ≤ terminoNotificacionApelacionDiasArt134.valor)

/-- Art. 135 COESCOP: aviso inmediato a Fiscalía sin suspender el procedimiento disciplinario. -/
def avisoFiscaliaYSuspensionArt135 (existenIndiciosDelito avisoInmediatoFiscalia
    procedimientoSuspendido : Bool) : Bool :=
  (!existenIndiciosDelito || avisoInmediatoFiscalia) && !procedimientoSuspendido

/-- Art. 138 COESCOP: integración del Comité Directivo (`4` miembros titulares + Secretario General). -/
def miembrosComiteDirectivoArt138 : Nat := 4

def integracionComiteDirectivoValidaArt138 (numIntegrantes : Nat)
    (secretarioDesignadoFGE : Bool) : Bool :=
  decide (numIntegrantes == miembrosComiteDirectivoArt138) && secretarioDesignadoFGE

/-- Art. 139 COESCOP: ejercicio válido de atribuciones del Comité Directivo. -/
def competenciaComiteDirectivoArt139 (emitePoliticas apruebaPlanesExpideManuales evaluaGestion : Bool) :
    Bool :=
  emitePoliticas || apruebaPlanesExpideManuales || evaluaGestion

/-- Art. 140 COESCOP: dirección preprocesal y procesal penal de la Fiscalía General del Estado. -/
def competenciaFGEComoDireccionArt140 (bajoDireccionFGE materiaPenal : Bool) : Bool :=
  !materiaPenal || bajoDireccionFGE

/-- Art. 141 COESCOP: administración operativa, financiera y de talento humano por el ministerio rector. -/
def competenciaOrganoAdministracionArt141 (esMinisterioRectorSeguridad : Bool) : Bool :=
  esMinisterioRectorSeguridad

/-- Art. 143 COESCOP: ente especializado de investigación PN e informe trimestral (`3` meses). -/
def periodicidadInformeEnteInvMesesArt143 : Meses := ⟨3⟩

def actuacionEnteInvestigacionValidaArt143 (mesesDesdeUltimoInforme : Meses)
    (bajoDireccionFiscal puestoInmediatoJuezEnFlagrancia : Bool) : Bool :=
  bajoDireccionFiscal && puestoInmediatoJuezEnFlagrancia &&
  decide (mesesDesdeUltimoInforme.valor ≤ periodicidadInformeEnteInvMesesArt143.valor)

/-- Art. 145 COESCOP: participación de CVA, Bomberos y CTE bajo Comité Directivo y coordinación PN. -/
def participacionComplementariaSistemaArt145 (sujetaComiteDirectivo bajoCoordinacionPN : Bool) : Bool :=
  sujetaComiteDirectivo && bajoCoordinacionPN

/-- Art. 146 COESCOP: naturaleza institucional del SNMLCF. -/
def regimenInstitucionalSNMLCFArt146 (personalidadJuridica autonomiaGestion
    bajoDireccionFGEEnPenal : Bool) : Bool :=
  personalidadJuridica && autonomiaGestion && bajoDireccionFGEEnPenal

/-- Art. 147 COESCOP: funciones de rectoría del ministerio sobre el SNMLCF. -/
def rectoriaSNMLCFValidaArt147 (pronunciamientoFavorablePrevioEstatuto : Bool) : Bool :=
  pronunciamientoFavorablePrevioEstatuto

/-- Art. 148 COESCOP: designación del Director General del SNMLCF por el Presidente de terna del Comité. -/
def designacionDirectorSNMLCFValidaArt148 (designadoPorPresidente deTernaComiteDirectivo : Bool) :
    Bool :=
  designadoPorPresidente && deTernaComiteDirectivo

/-- Art. 149 COESCOP: funciones técnico-periciales del SNMLCF bajo protocolos e instrucción FGE. -/
def funcionSNMLCFValidaArt149 (bajoInstruccionFGE protocolosEstandarizados : Bool) : Bool :=
  bajoInstruccionFGE && protocolosEstandarizados

/-- Art. 151 COESCOP: integración de personal civil y policial especializado tras selección. -/
def integranteSNMLCFValidoArt151 (aproboProcesoSeleccion : Bool) : Bool :=
  aproboProcesoSeleccion

/-- Art. 155 COESCOP: asignación de roles y cargos según orgánico y directrices laborales. -/
def asignacionRolServicioValidaArt155 (conformeOrganico acordeEspecialidad : Bool) : Bool :=
  conformeOrganico && acordeEspecialidad

/-- Art. 157 COESCOP: aspirantes forenses sin calidad de servidor ni remuneración durante el curso. -/
def estatusAspiranteForenseArt157 (aproboCurso cumplioRequisitos formalizoVinculacion
    percibeRemuneracionEnCurso : Bool) : Bool :=
  if aproboCurso && cumplioRequisitos && formalizoVinculacion then true
  else !percibeRemuneracionEnCurso

/-- Art. 158 COESCOP: requisitos mínimos de selección de postulantes al SNMLCF. -/
def postulanteForenseElegibleArt158 (cumpleLOSEP formacionAfin aproboAptitud
    aproboMedPsicoEntrevista : Bool) : Bool :=
  cumpleLOSEP && formacionAfin && aproboAptitud && aproboMedPsicoEntrevista

/-- Art. 159 COESCOP: etapa de inducción y acreditación ante la administración de justicia. -/
def induccionYAcreditacionForenseArt159 (aproboFormacion induccionCompletada
    acreditacionCapacidades : Bool) : Bool :=
  aproboFormacion && induccionCompletada && acreditacionCapacidades

/-- Art. 160 COESCOP: aprobación de malla curricular y dictado equitativo a personal civil y policial. -/
def mallaCurricularForenseValidaArt160 (aprobadaEducSuperior impartidaPorIgualCivilYPolicial : Bool) :
    Bool :=
  aprobadaEducSuperior && impartidaPorIgualCivilYPolicial

/-- Art. 161 COESCOP: promoción en el SNMLCF (sin faltas muy graves ni `2` o más faltas graves). -/
def maxFaltasGravesPromocionArt161 : Nat := 2

def promocionForenseValidaArt161 (puntajeMinimo aptoServicio aproboCapacitacion
    declaracionBienes sancionadoMuyGrave : Bool) (numFaltasGraves : Nat) : Bool :=
  puntajeMinimo && aptoServicio && aproboCapacitacion && declaracionBienes &&
  !sancionadoMuyGrave && decide (numFaltasGraves < maxFaltasGravesPromocionArt161)

/-- Art. 162 COESCOP: reconocimiento de derechos de las y los servidores del SNMLCF. -/
def derechoServidorForenseReconocidoArt162 (estabilidadCumplidosRequisitos
    asesoriaJuridicaPorFunciones : Bool) : Bool :=
  estabilidadCumplidosRequisitos && asesoriaJuridicaPorFunciones

/-- Art. 163 COESCOP: cumplimiento de obligaciones del personal del SNMLCF. -/
def cumpleObligacionesForensesArt163 (desempenoEvaluaciones informaInfracciones
    criterioCientificoObjetivo : Bool) : Bool :=
  desempenoEvaluaciones && informaInfracciones && criterioCientificoObjetivo

/-- Art. 164 COESCOP: sujeción disciplinaria en investigación técnica-científica sin perjuicio civil/penal. -/
def sujecionDisciplinariaForenseArt164 (faltaEnInvestigacionForense : Bool) : Bool :=
  faltaEnInvestigacionForense

/-- Art. 165 COESCOP: falta leve SNMLCF por ausencia injustificada hasta `24` horas sin afectar servicio. -/
def maxHorasAusenciaLeveArt165 : Horas := ⟨24⟩

def esFaltaLeveForenseArt165 (horasAusencia : Horas) (justificada afectaServicio : Bool) : Bool :=
  !justificada && !afectaServicio && horasAusencia.valor > 0 &&
  decide (horasAusencia.valor ≤ maxHorasAusenciaLeveArt165.valor)

/-- Art. 166 COESCOP: falta grave SNMLCF por ausencia injustificada de `2` días consecutivos. -/
def diasAusenciaGraveForenseArt166 : Dias := ⟨2⟩

def esFaltaGraveForenseArt166 (diasAusenciaConsecutivos : Dias) (justificada : Bool) : Bool :=
  !justificada && decide (diasAusenciaConsecutivos.valor == diasAusenciaGraveForenseArt166.valor)

/-- Art. 167 COESCOP: falta muy grave SNMLCF por ausencia injustificada de `3` o más días consecutivos. -/
def minDiasAusenciaMuyGraveForenseArt167 : Dias := ⟨3⟩

def esFaltaMuyGraveForenseArt167 (diasAusenciaConsecutivos : Dias) (justificada : Bool) : Bool :=
  !justificada &&
  decide (diasAusenciaConsecutivos.valor ≥ minDiasAusenciaMuyGraveForenseArt167.valor)

/-- Art. 168 COESCOP: órgano disciplinario competente en SNMLCF según gravedad y dependencia. -/
def organoDisciplinarioForenseArt168 (dependeOtraInstitucion esLeveSinReiteracion : Bool) :
    OrganoDisciplinarioForenseArt168 :=
  if dependeOtraInstitucion then .institucionOrigenServidor
  else if esLeveSinReiteracion then .jefeUnidadOperativa
  else .comiteAdministracionDisciplinaria

/-- Art. 169 COESCOP: Comité de Administración Disciplinaria (`3` miembros + secretaría jurídica,
    sin conflictos de intereses). -/
def integrantesComiteDisciplinarioArt169 : Nat := 3

def comiteDisciplinarioValidoArt169 (numMiembros : Nat)
    (secretariaJuridica sinConflictoIntereses : Bool) : Bool :=
  decide (numMiembros == integrantesComiteDisciplinarioArt169) &&
  secretariaJuridica && sinConflictoIntereses

/-- Art. 170 COESCOP: Comisión de Asesoría Técnica Especializada (al menos `2` técnicos de la
    especialidad, o `1` de cada especialidad en multidisciplinarias). -/
def minTecnicosEspecialidadArt170 : Nat := 2
def minTecnicosMultidisciplinariaArt170 : Nat := 1

def comisionTecnicaForenseValidaArt170 (tieneJefeODelegado esMultidisciplinaria : Bool)
    (numTecnicosPorEspecialidad : Nat) : Bool :=
  tieneJefeODelegado &&
  if esMultidisciplinaria then
    decide (numTecnicosPorEspecialidad ≥ minTecnicosMultidisciplinariaArt170)
  else
    decide (numTecnicosPorEspecialidad ≥ minTecnicosEspecialidadArt170)

/-- Art. 171 COESCOP: procedimiento falta leve SNMLCF (`2` días descargos, `3` días resolución). -/
def terminoDescargosLeveForenseDiasArt171 : Dias := ⟨2⟩
def terminoResolucionLeveForenseDiasArt171 : Dias := ⟨3⟩

def evaluarProcedimientoLeveForenseArt171 (diasDescargos diasResolucion : Dias)
    (motivada : Bool) : Bool :=
  motivada &&
  decide (diasDescargos.valor ≤ terminoDescargosLeveForenseDiasArt171.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionLeveForenseDiasArt171.valor)

/-- Art. 172 COESCOP: reincidencia falta leve SNMLCF en `365` días (`3` días convocatoria,
    `3` días apelación suspensiva, `8` días resolución). -/
def ventanaReincidenciaForenseDiasArt172 : Dias := ⟨365⟩
def terminoConvocatoriaReincidenciaDiasArt172 : Dias := ⟨3⟩
def terminoApelacionReincidenciaDiasArt172 : Dias := ⟨3⟩
def terminoResolucionApelacionReincidenciaDiasArt172 : Dias := ⟨8⟩

def evaluarReincidenciaLeveForenseArt172 (diasEntreFaltas diasConvocatoria
    diasApelacion diasResolucionApelacion : Dias) : Bool :=
  decide (diasEntreFaltas.valor ≤ ventanaReincidenciaForenseDiasArt172.valor) &&
  decide (diasConvocatoria.valor ≤ terminoConvocatoriaReincidenciaDiasArt172.valor) &&
  decide (diasApelacion.valor ≤ terminoApelacionReincidenciaDiasArt172.valor) &&
  decide (diasResolucionApelacion.valor ≤ terminoResolucionApelacionReincidenciaDiasArt172.valor)

/-- Art. 173 COESCOP: sumario SNMLCF (`3` días auto inicial, `3` días notificación, `10` días
    contestación). -/
def terminoAutoInicialForenseDiasArt173 : Dias := ⟨3⟩
def terminoNotificacionAutoForenseDiasArt173 : Dias := ⟨3⟩
def terminoContestacionForenseDiasArt173 : Dias := ⟨10⟩

def evaluarInicioSumarioForenseArt173 (diasAuto diasNotif diasContestacion : Dias) : Bool :=
  decide (diasAuto.valor ≤ terminoAutoInicialForenseDiasArt173.valor) &&
  decide (diasNotif.valor ≤ terminoNotificacionAutoForenseDiasArt173.valor) &&
  decide (diasContestacion.valor ≤ terminoContestacionForenseDiasArt173.valor)

/-- Art. 174 COESCOP: recabo y aportación de medios probatorios durante el procedimiento. -/
def aportacionPruebaEnSumarioArt174 (procedimientoEnCurso : Bool) : Bool :=
  procedimientoEnCurso

/-- Art. 175 COESCOP: audiencia sumario SNMLCF (máx. `3` días notificación, máx. `7` días
    fijación, `2` ocasiones inasistencia imputable al sumariado). -/
def terminoNotifAudienciaForenseDiasArt175 : Dias := ⟨3⟩
def terminoFijacionAudienciaForenseDiasArt175 : Dias := ⟨7⟩
def maxInasistenciasAudienciaForenseArt175 : Nat := 2

def evaluarAudienciaForenseArt175 (diasNotif diasFijacion : Dias)
    (inasistenciasSumariado : Nat) : Bool × Bool :=
  let plazosOk :=
    decide (diasNotif.valor ≤ terminoNotifAudienciaForenseDiasArt175.valor) &&
    decide (diasFijacion.valor ≤ terminoFijacionAudienciaForenseDiasArt175.valor)
  let resuelvePorInasistencia := inasistenciasSumariado ≥ maxInasistenciasAudienciaForenseArt175
  (plazosOk, resuelvePorInasistencia)

/-- Art. 176 COESCOP: reducción a escrito y notificación de resolución en `3` días desde audiencia. -/
def terminoNotifResolucionForenseDiasArt176 : Dias := ⟨3⟩

def notificacionResolucionForenseValidaArt176 (diasDesdeAudiencia : Dias) (escritaYMotivada : Bool) :
    Bool :=
  escritaYMotivada &&
  decide (diasDesdeAudiencia.valor ≤ terminoNotifResolucionForenseDiasArt176.valor)

/-- Art. 177 COESCOP: notificación de resolución escrita por correo institucional y boleta personal. -/
def notificacionEscritaCompletaArt177 (correoInstitucional boletaPersonal
    denuncianteSenaloDomicilio notificadoDenunciante : Bool) : Bool :=
  correoInstitucional && boletaPersonal && (!denuncianteSenaloDomicilio || notificadoDenunciante)

/-- Art. 178 COESCOP: apelación sumario SNMLCF (máx. `3` días apelación suspensiva, `8` días
    resolución definitiva). -/
def terminoApelacionForenseDiasArt178 : Dias := ⟨3⟩
def terminoResolucionApelacionForenseDiasArt178 : Dias := ⟨8⟩

def evaluarApelacionForenseArt178 (diasApelacion diasResolucion : Dias) : Bool :=
  decide (diasApelacion.valor ≤ terminoApelacionForenseDiasArt178.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionApelacionForenseDiasArt178.valor)

/-- Art. 221 COESCOP: estatus de aspirantes de entidades complementarias de seguridad. -/
def estatusAspiranteComplementariaArt221 (aproboCurso cumplioRequisitos formalizoContratoONomb
    recibeRemuneracionEnCurso : Bool) : Bool :=
  if aproboCurso && cumplioRequisitos && formalizoContratoONomb then true
  else !recibeRemuneracionEnCurso

/-- Art. 222 COESCOP: requisitos de acceso a cursos de formación (no deber `2` o más pensiones
    alimenticias ni sentencia condenatoria por violencia intrafamiliar). -/
def maxPensionesImpagasProhibArt222 : Nat := 2

def aspiranteComplementariaElegibleArt222 (bachiller aproboAptitud aproboMedPsicoEntrevista
    destituidoFuerzaPublica sentenciaVIF : Bool) (pensionesAlimenticiasImpagas : Nat) : Bool :=
  bachiller && aproboAptitud && aproboMedPsicoEntrevista && !destituidoFuerzaPublica &&
  !sentenciaVIF && decide (pensionesAlimenticiasImpagas < maxPensionesImpagasProhibArt222)

/-- Art. 224 COESCOP: incorporación al personal tras aprobar selección/formación y ocupar cargo/grado. -/
def incorporacionPersonalComplementariaArt224 (aproboProceso ocupaCargoYGrado : Bool) : Bool :=
  aproboProceso && ocupaCargoYGrado

/-- Art. 225 COESCOP: estabilidad y segunda oportunidad de evaluación en máximo `90` días. -/
def plazoReevaluacionComplementariaDiasArt225 : Dias := ⟨90⟩

def reevaluacionEnPlazoArt225 (diasHastaReevaluacion : Dias) : Bool :=
  decide (diasHastaReevaluacion.valor ≤ plazoReevaluacionComplementariaDiasArt225.valor)

/-- Art. 226 COESCOP: ascenso grado por grado por autoridad nominadora previo informe de Comisión. -/
def ascensoGradoPorGradoValidoArt226 (gradoInmediatoSuperior informePrevioComision
    otorgadoAutoridadNominadora : Bool) : Bool :=
  gradoInmediatoSuperior && informePrevioComision && otorgadoAutoridadNominadora

/-- Art. 227 COESCOP: 6 requisitos de ascenso (incluye no sancionado `2` o más veces por falta grave). -/
def maxFaltasGravesAscensoArt227 : Nat := 2

def ascensoComplementariaElegibleArt227 (vacanteOrganica enFunciones declaracionPatrimonial
    puntajeMinimo aptoServicio aproboCapacitacion : Bool) (sancionesGravesEnGrado : Nat) : Bool :=
  vacanteOrganica && enFunciones && declaracionPatrimonial && puntajeMinimo &&
  aptoServicio && aproboCapacitacion &&
  decide (sancionesGravesEnGrado < maxFaltasGravesAscensoArt227)

/-- Art. 229 COESCOP: Comisión de Calificaciones y Ascensos (`3` integrantes + secretaría jurídica,
    sin conflicto de intereses). -/
def integrantesComisionAscensosArt229 : Nat := 3

def comisionAscensosValidaArt229 (numIntegrantes : Nat)
    (secretariaJuridica sinConflictoIntereses : Bool) : Bool :=
  decide (numIntegrantes == integrantesComisionAscensosArt229) &&
  secretariaJuridica && sinConflictoIntereses

/-- Art. 230 COESCOP: continuidad en el grado si aprueba curso pero no existe vacante orgánica. -/
def resultadoCursoSinVacanteArt230 (cumplioRequisitos aproboCurso existeVacante : Bool) : Bool :=
  cumplioRequisitos && aproboCurso && !existeVacante

/-- Art. 232 COESCOP: reglamento de jornada previo criterio favorable del ministerio de trabajo. -/
def reglamentoJornadaValidoArt232 (criterioFavorableTrabajo atencionGestacionLactancia : Bool) : Bool :=
  criterioFavorableTrabajo && atencionGestacionLactancia

/-- Art. 233 COESCOP: licencias, comisiones y permisos con restricción motivada por necesidad operativa. -/
def permisoConcedibleComplementariaArt233 (cumpleLOSEP restriccionOperativaMotivada : Bool) : Bool :=
  cumpleLOSEP && !restriccionOperativaMotivada

/-- Art. 234 COESCOP: reubicación administrativa por enfermedad o discapacidad incapacitante. -/
def reubicacionPorDiscapacidadValidaArt234 (enfermedadODiscapacidadIncapacitante
    enAreaAdministrativaAcorde : Bool) : Bool :=
  !enfermedadODiscapacidadIncapacitante || enAreaAdministrativaAcorde

/-- Art. 235 COESCOP: traslado administrativo máximo `2` años, prorrogable por `1` única vez. -/
def maxDuracionTrasladoAniosArt235 : Anios := ⟨2⟩
def maxProrrogasTrasladoArt235 : Nat := 1

def trasladoAdministrativoValidoArt235 (necesidadOSeguridadMotivada : Bool)
    (aniosDuracion : Anios) (numProrrogas : Nat) (prorrogaJustificada : Bool) : Bool :=
  necesidadOSeguridadMotivada &&
  decide (aniosDuracion.valor ≤ maxDuracionTrasladoAniosArt235.valor) &&
  decide (numProrrogas ≤ maxProrrogasTrasladoArt235) &&
  (numProrrogas == 0 || prorrogaJustificada)

/-- Art. 236 COESCOP: exclusión de gastos de residencia cuando se recibe vivienda institucional. -/
def gastosResidenciaPermitidosArt236 (recibeViviendaInstitucional : Bool) : Bool :=
  !recibeViviendaInstitucional

/-- Art. 239 COESCOP: deberes esenciales del personal de entidades complementarias. -/
def cumpleDeberesComplementariaArt239 (cadenaCustodia domicilioActualizado
    alDiaPensionesAlimenticias : Bool) : Bool :=
  cadenaCustodia && domicilioActualizado && alDiaPensionesAlimenticias

/-- Art. 240 COESCOP: causales específicas de cesación (VIF ejecutoriada, `2` reprobaciones
    de evaluación de desempeño en el grado, o muerte presunta). -/
def maxReprobacionesEvaluacionArt240 : Nat := 2

def cesaPorCausalEspecificaArt240 (sentenciaVIF muertePresunta : Bool)
    (reprobacionesEvaluacionEnGrado : Nat) : Bool :=
  sentenciaVIF || muertePresunta ||
  decide (reprobacionesEvaluacionEnGrado ≥ maxReprobacionesEvaluacionArt240)

/-- Art. 241 COESCOP: presentación formal de renuncia escrita a la autoridad nominadora. -/
def renunciaEscritaPresentableArt241 (porEscrito aAutoridadNominadora : Bool) : Bool :=
  porEscrito && aAutoridadNominadora

/-- Art. 242 COESCOP: negativa de renuncia durante sumario en curso; devengación del triple
    (`3`x) de la capacitación inicial o retribución proporcional al tiempo faltante. -/
def factorDevengacionCapacitacionArt242 : Nat := 3

def evaluarRenunciaComplementariaArt242 (sumarioEnCurso : Bool)
    (mesesCapacitacionInicial mesesServicioDesdeIngreso : Meses) :
    DecisionRenunciaComplementariaArt242 :=
  if sumarioEnCurso then .rechazadaPorSumarioEnCurso
  else
    let mesesRequeridos := mesesCapacitacionInicial.valor * factorDevengacionCapacitacionArt242
    if mesesServicioDesdeIngreso.valor ≥ mesesRequeridos then .aceptadaSinRetribucion
    else .aceptadaConRetribucionProporcional

def retribucionProporcionalCapacitacionArt242 (costoCapacitacion : CentavosUSD)
    (mesesCapacitacionInicial mesesServicioDesdeIngreso : Meses) : CentavosUSD :=
  let totalDevengar := mesesCapacitacionInicial.valor * factorDevengacionCapacitacionArt242
  if totalDevengar == 0 || mesesServicioDesdeIngreso.valor ≥ totalDevengar then ⟨0⟩
  else
    let faltantes := totalDevengar - mesesServicioDesdeIngreso.valor
    ⟨(costoCapacitacion.valor * faltantes) / totalDevengar⟩

/-- Art. 243 COESCOP: competencia nacional de rectoría, regulación y control en Función Ejecutiva. -/
def competenciaRectoriaNacionalArt243 (organoCompetenteFuncionEjecutiva : Bool) : Bool :=
  organoCompetenteFuncionEjecutiva

/-- Art. 244 COESCOP: competencia local de GAD sujeta a normas del órgano rector nacional. -/
def competenciaRectoriaLocalArt244 (esGADMunicipalOMetropolitano enmarcadoEnNormaNacional : Bool) :
    Bool :=
  esGADMunicipalOMetropolitano && enmarcadoEnNormaNacional

/-- Art. 245 COESCOP: mando técnico general del COE y mando operativo de PN en emergencias. -/
def mandoEnEmergenciaCOEArt245 (mandoTecnicoCOE operacionesACargoPN
    colaboracionArt225CRE : Bool) : Bool :=
  mandoTecnicoCOE && operacionesACargoPN && colaboracionArt225CRE

/-- Art. 247 COESCOP: designación de libre nombramiento y remoción para dirección estratégica. -/
def designacionLibreRemocionArt247 (porMaximaAutoridadRectora porNecesidadInstitucional : Bool) : Bool :=
  porMaximaAutoridadRectora && porNecesidadInstitucional

/-- Art. 248 COESCOP: elección de máxima autoridad del nivel directivo por terna de mayor
    jerarquía y antigüedad elaborada por Comisión. -/
def designacionMaximaAutoridadDirectivaArt248 (ternaMayorJerarquiaYAntiguedad
    informeComisionAscensos actoAutoridadCompetente : Bool) : Bool :=
  ternaMayorJerarquiaYAntiguedad && informeComisionAscensos && actoAutoridadCompetente

/-- Art. 250 COESCOP: informe trimestral (`3` meses) del nivel directivo sobre objetivos y personal. -/
def periodicidadInformeDirectivoMesesArt250 : Meses := ⟨3⟩

def informeDirectivoEnPlazoArt250 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodicidadInformeDirectivoMesesArt250.valor)

/-- Art. 252 COESCOP: funciones del nivel técnico operativo (novedades, partes y reportes). -/
def cumpleFuncionTecnicoOperativaArt252 (informaNovedades elaboraPartes : Bool) : Bool :=
  informaNovedades && elaboraPartes

/-- Art. 253 COESCOP: promoción de ejecución operativa al cuadro directivo por concurso y vacante. -/
def promocionADirectivoValidaArt253 (concursoMeritosOposicion existeVacante
    cumpleRequisitos : Bool) : Bool :=
  concursoMeritosOposicion && existeVacante && cumpleRequisitos

/-- Art. 254 COESCOP: convocatoria a concurso, exención por curso similar y participación inter-GAD. -/
def convocatoriaYExencionConcursoArt254 (convocadoPorRectorYEntidad
    acreditaCursoSimilar : Bool) : Bool × Bool :=
  (convocadoPorRectorYEntidad, acreditaCursoSimilar)

/-- Art. 256 COESCOP: orden estricto de prelación para antigüedad dentro del mismo grado:
    1. mayor tiempo en el grado; 2. idoneidad méritos/deméritos; 3. desempeño académico.
    Devuelve `true` si `a` tiene estrictamente mayor antigüedad que `b`. -/
def compararAntiguedadArt256 (a b : PerfilAntiguedadArt256) : Bool :=
  if a.tiempoEnGradoMeses.valor != b.tiempoEnGradoMeses.valor then
    a.tiempoEnGradoMeses.valor > b.tiempoEnGradoMeses.valor
  else if a.puntajeMeritosNeto != b.puntajeMeritosNeto then
    a.puntajeMeritosNeto > b.puntajeMeritosNeto
  else
    a.puntajeAcademico > b.puntajeAcademico

/-- Art. 259 COESCOP: entrega de mercancías abandonadas/rezagadas o elementos de convicción
    al Director Distrital en plazo máximo de `48` horas. -/
def plazoEntregaMercanciasAduanaHorasArt259 : Horas := ⟨48⟩

def entregaMercanciasEnPlazoArt259 (horasDesdeAprehension : Horas)
    (puestaADisposicionDirectorDistrital : Bool) : Bool :=
  puestaADisposicionDirectorDistrital &&
  decide (horasDesdeAprehension.valor ≤ plazoEntregaMercanciasAduanaHorasArt259.valor)

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque02 (103/103 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-114", categoria := .regla_determinista, resumen := "Solicitud voluntaria de cese policial mediante documento escrito dirigido a autoridad nominadora.", funcionesAsociadas := ["solicitudCeseVoluntarioValidaArt114"] }
  , { unidadId := "art-115", categoria := .regla_derrotable, resumen := "Causales de negación temporal del cese voluntario y continuación del sumario en curso.", funcionesAsociadas := ["resolucionCeseVoluntarioArt115"] }
  , { unidadId := "art-116", categoria := .regla_derrotable, resumen := "Cese por no ascenso tras recursos, salvo continuidad por falta de vacantes orgánicas.", funcionesAsociadas := ["situacionPorNoAscensoArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Disciplina policial, orden legítima y no eximente de responsabilidad por obediencia debida.", funcionesAsociadas := ["responsabilidadPorOrdenSuperiorArt117"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Imposición de sanciones disciplinarias previo procedimiento administrativo y debido proceso.", funcionesAsociadas := ["sancionDisciplinariaValidaArt118"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Competencia sancionadora y de apelación en faltas leves, graves y muy graves policiales.", funcionesAsociadas := ["organoCompetenteDisciplinarioPNArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Prohibición de sanciones colectivas y de reclamos o impugnaciones colectivas.", funcionesAsociadas := ["procedimientoYReclamoIndividualArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Obligación inmediata de informar faltas y responsabilidad por omisión en el mismo tipo.", funcionesAsociadas := ["responsabilidadPorOmisionAvisoArt124"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Requisitos de la información o denuncia disciplinaria y reducción a escrito si es verbal.", funcionesAsociadas := ["denunciaDisciplinariaValidaArt125"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Término de 3 días para recurrir sanciones por faltas administrativas leves.", funcionesAsociadas := ["terminoRecursoFaltaLeveDiasArt127", "evaluarRecursoFaltaLeveArt127"] }
  , { unidadId := "art-128", categoria := .definicion, resumen := "Definición del procedimiento administrativo de sumario para faltas graves y muy graves.", funcionesAsociadas := [] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Suspensión provisional en faltas muy graves con remuneración hasta por 90 días término.", funcionesAsociadas := ["maxDiasRemuneracionSuspensionArt129", "suspensionProvisionalValidaArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Auto inicial, notificación en 72 horas, término de 10 días para contestar y rebeldía.", funcionesAsociadas := ["plazoNotificacionAutoInicialHorasArt130", "terminoContestacionSumarioDiasArt130", "evaluarNotificacionYContestacionArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Audiencia en sumario policial: plazos 3d/7d/2d y efecto de 2 inasistencias imputables.", funcionesAsociadas := ["terminoNotificacionAudienciaDiasArt131", "terminoFijacionAudienciaDiasArt131", "terminoNuevaAudienciaDiasArt131", "maxInasistenciasSumariadoArt131", "evaluarAudienciaSumarioPNArt131"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Resolución motivada en audiencia por Inspectoría General de la Policía Nacional.", funcionesAsociadas := ["resolucionEnAudienciaValidaArt132"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Notificación en 3 días y reincorporación inmediata tras resolución absolutoria.", funcionesAsociadas := ["terminoNotificacionResolucionDiasArt133", "notificacionYRestitucionValidaArt133"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Apelación policial: 5d en el país / 10d exterior, resolución 15d y notificación 1d.", funcionesAsociadas := ["terminoApelacionPaisDiasArt134", "terminoApelacionExteriorDiasArt134", "terminoResolucionApelacionDiasArt134", "terminoNotificacionApelacionDiasArt134", "evaluarApelacionSumarioPNArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Aviso inmediato a Fiscalía por indicios de delito sin suspender el sumario.", funcionesAsociadas := ["avisoFiscaliaYSuspensionArt135"] }
  , { unidadId := "art-136", categoria := .definicion, resumen := "Definición del Sistema Especializado Integral de Investigación y sus 2 subsistemas.", funcionesAsociadas := ["SubsistemaInvestigacionArt136"] }
  , { unidadId := "art-137", categoria := .definicion, resumen := "Conformación orgánica del Sistema en cuatro órganos.", funcionesAsociadas := ["OrganoSistemaInvestigacionArt137"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Integración del Comité Directivo con 4 autoridades y Secretario designado por FGE.", funcionesAsociadas := ["miembrosComiteDirectivoArt138", "integracionComiteDirectivoValidaArt138"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Deberes y atribuciones del Comité Directivo como órgano de gobierno del Sistema.", funcionesAsociadas := ["competenciaComiteDirectivoArt139"] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "Funciones de dirección preprocesal y procesal penal de la Fiscalía General del Estado.", funcionesAsociadas := ["competenciaFGEComoDireccionArt140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Funciones del ministerio rector como órgano de administración de entidades operativas.", funcionesAsociadas := ["competenciaOrganoAdministracionArt141"] }
  , { unidadId := "art-142", categoria := .definicion, resumen := "Entidades operativas del Sistema: ente de investigación PN y SNMLCF.", funcionesAsociadas := ["EntidadOperativaSistemaArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Funciones del ente especializado de investigación PN e informe trimestral de 3 meses.", funcionesAsociadas := ["periodicidadInformeEnteInvMesesArt143", "actuacionEnteInvestigacionValidaArt143"] }
  , { unidadId := "art-144", categoria := .definicion, resumen := "Definición operativa del Servicio Nacional de Medicina Legal y Ciencias Forenses.", funcionesAsociadas := ["EntidadOperativaSistemaArt142"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Participación de CVA, Bomberos y CTE en el Sistema bajo coordinación de PN.", funcionesAsociadas := ["participacionComplementariaSistemaArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Naturaleza jurídica, adscripción y autonomía del SNMLCF.", funcionesAsociadas := ["regimenInstitucionalSNMLCFArt146"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Rectoría ministerial del SNMLCF y pronunciamiento previo sobre su estatuto.", funcionesAsociadas := ["rectoriaSNMLCFValidaArt147"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Designación presidencial por terna y funciones del Director General del SNMLCF.", funcionesAsociadas := ["designacionDirectorSNMLCFValidaArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Funciones técnico-periciales del Servicio Nacional de Medicina Legal y Ciencias Forenses.", funcionesAsociadas := ["funcionSNMLCFValidaArt149"] }
  , { unidadId := "art-150", categoria := .no_operativa, resumen := "Remisión al estatuto orgánico aprobado por el Comité Directivo.", funcionesAsociadas := [] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Integración civil y policial especializada del Servicio previa aprobación de selección.", funcionesAsociadas := ["integranteSNMLCFValidoArt151"] }
  , { unidadId := "art-152", categoria := .no_operativa, resumen := "Remisión reglamentaria para destinación a cargos y niveles de gestión del Servicio.", funcionesAsociadas := [] }
  , { unidadId := "art-153", categoria := .definicion, resumen := "Definición de la escala jerárquica exclusiva con categorías y promoción horizontal.", funcionesAsociadas := [] }
  , { unidadId := "art-154", categoria := .no_operativa, resumen := "Enunciado truncado sin enumeración de clasificación en el texto consolidado.", funcionesAsociadas := [] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Designación de roles y cargos según orgánico institucional y especialidad.", funcionesAsociadas := ["asignacionRolServicioValidaArt155"] }
  , { unidadId := "art-156", categoria := .definicion, resumen := "Definición de la carrera civil de investigación, medicina legal y ciencias forenses.", funcionesAsociadas := [] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Régimen de aspirantes forenses sin vínculo orgánico ni remuneración durante el curso.", funcionesAsociadas := ["estatusAspiranteForenseArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Requisitos mínimos de selección de postulantes al Servicio forense.", funcionesAsociadas := ["postulanteForenseElegibleArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Etapa de inducción y acreditación técnica ante la administración de justicia.", funcionesAsociadas := ["induccionYAcreditacionForenseArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Formulación de malla curricular y formación igualitaria para personal civil y policial.", funcionesAsociadas := ["mallaCurricularForenseValidaArt160"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Requisitos de promoción forense: sin faltas muy graves ni 2 o más faltas graves.", funcionesAsociadas := ["maxFaltasGravesPromocionArt161", "promocionForenseValidaArt161"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Catálogo de derechos de las y los servidores del Servicio forense.", funcionesAsociadas := ["derechoServidorForenseReconocidoArt162"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Catálogo de obligaciones técnicas y éticas de las y los servidores del Servicio.", funcionesAsociadas := ["cumpleObligacionesForensesArt163"] }
  , { unidadId := "art-164", categoria := .regla_determinista, resumen := "Ámbito de sujeción disciplinaria en investigación técnica-científica del Libro II.", funcionesAsociadas := ["sujecionDisciplinariaForenseArt164"] }
  , { unidadId := "art-165", categoria := .regla_derrotable, resumen := "Faltas leves SNMLCF: ausencia injustificada hasta 24 horas sin afectación al servicio.", funcionesAsociadas := ["maxHorasAusenciaLeveArt165", "esFaltaLeveForenseArt165"] }
  , { unidadId := "art-166", categoria := .regla_derrotable, resumen := "Faltas graves SNMLCF: ausencia injustificada por 2 días consecutivos.", funcionesAsociadas := ["diasAusenciaGraveForenseArt166", "esFaltaGraveForenseArt166"] }
  , { unidadId := "art-167", categoria := .regla_derrotable, resumen := "Faltas muy graves SNMLCF: ausencia injustificada por 3 o más días consecutivos.", funcionesAsociadas := ["minDiasAusenciaMuyGraveForenseArt167", "esFaltaMuyGraveForenseArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Potestad disciplinaria en SNMLCF: jefe de unidad, Comité y remisión a origen.", funcionesAsociadas := ["organoDisciplinarioForenseArt168"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Conformación del Comité de Administración Disciplinaria con 3 miembros y secretaría.", funcionesAsociadas := ["integrantesComiteDisciplinarioArt169", "comiteDisciplinarioValidoArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Comisión de Asesoría Técnica Especializada: al menos 2 técnicos o 1 por área.", funcionesAsociadas := ["minTecnicosEspecialidadArt170", "minTecnicosMultidisciplinariaArt170", "comisionTecnicaForenseValidaArt170"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Procedimiento faltas leves SNMLCF: 2 días descargos y 3 días resolución motivada.", funcionesAsociadas := ["terminoDescargosLeveForenseDiasArt171", "terminoResolucionLeveForenseDiasArt171", "evaluarProcedimientoLeveForenseArt171"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Reincidencia leve en 365 días: convocatoria 3d, apelación 3d y resolución 8d.", funcionesAsociadas := ["ventanaReincidenciaForenseDiasArt172", "terminoConvocatoriaReincidenciaDiasArt172", "terminoApelacionReincidenciaDiasArt172", "terminoResolucionApelacionReincidenciaDiasArt172", "evaluarReincidenciaLeveForenseArt172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Inicio de sumario SNMLCF: 3d auto inicial, 3d notificación y 10d contestación.", funcionesAsociadas := ["terminoAutoInicialForenseDiasArt173", "terminoNotificacionAutoForenseDiasArt173", "terminoContestacionForenseDiasArt173", "evaluarInicioSumarioForenseArt173"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Término de prueba y aportación probatoria durante el procedimiento disciplinario.", funcionesAsociadas := ["aportacionPruebaEnSumarioArt174"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Audiencia SNMLCF: notificación máx. 3d, fijación máx. 7d y 2 inasistencias.", funcionesAsociadas := ["terminoNotifAudienciaForenseDiasArt175", "terminoFijacionAudienciaForenseDiasArt175", "maxInasistenciasAudienciaForenseArt175", "evaluarAudienciaForenseArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Reducción a escrito y notificación de resolución en 3 días desde la audiencia.", funcionesAsociadas := ["terminoNotifResolucionForenseDiasArt176", "notificacionResolucionForenseValidaArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Notificación escrita por correo institucional, boleta personal y al denunciante.", funcionesAsociadas := ["notificacionEscritaCompletaArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Apelación SNMLCF: término máximo 3 días suspensivo y resolución definitiva en 8 días.", funcionesAsociadas := ["terminoApelacionForenseDiasArt178", "terminoResolucionApelacionForenseDiasArt178", "evaluarApelacionForenseArt178"] }
  , { unidadId := "art-218", categoria := .definicion, resumen := "Naturaleza operativa, civil, jerarquizada y ámbito de entidades complementarias.", funcionesAsociadas := [] }
  , { unidadId := "art-219", categoria := .no_operativa, resumen := "Deber programático de coordinación y articulación al ministerio rector.", funcionesAsociadas := [] }
  , { unidadId := "art-220", categoria := .definicion, resumen := "Definición de la carrera de las entidades complementarias de seguridad.", funcionesAsociadas := [] }
  , { unidadId := "art-221", categoria := .regla_determinista, resumen := "Estatus de aspirantes de entidades complementarias sin remuneración durante curso.", funcionesAsociadas := ["estatusAspiranteComplementariaArt221"] }
  , { unidadId := "art-222", categoria := .regla_determinista, resumen := "Requisitos de acceso a formación: bachiller, no deber 2 o más pensiones ni VIF.", funcionesAsociadas := ["maxPensionesImpagasProhibArt222", "aspiranteComplementariaElegibleArt222"] }
  , { unidadId := "art-223", categoria := .no_operativa, resumen := "Remisión a Decreto Ejecutivo y ordenanza sobre gratuidad y financiamiento.", funcionesAsociadas := [] }
  , { unidadId := "art-224", categoria := .regla_determinista, resumen := "Incorporación al personal tras aprobación del proceso y ocupación de cargo/grado.", funcionesAsociadas := ["incorporacionPersonalComplementariaArt224"] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Estabilidad por evaluación de desempeño y reevaluación en lapso máximo de 90 días.", funcionesAsociadas := ["plazoReevaluacionComplementariaDiasArt225", "reevaluacionEnPlazoArt225"] }
  , { unidadId := "art-226", categoria := .regla_determinista, resumen := "Ascenso grado por grado otorgado por autoridad nominadora previo informe.", funcionesAsociadas := ["ascensoGradoPorGradoValidoArt226"] }
  , { unidadId := "art-227", categoria := .regla_determinista, resumen := "Requisitos de ascenso: vacante, puntaje, ficha y menos de 2 sanciones graves.", funcionesAsociadas := ["maxFaltasGravesAscensoArt227", "ascensoComplementariaElegibleArt227"] }
  , { unidadId := "art-228", categoria := .definicion, resumen := "Definición de la Comisión de Calificaciones y Ascensos.", funcionesAsociadas := [] }
  , { unidadId := "art-229", categoria := .regla_determinista, resumen := "Integración de la Comisión de Calificaciones y Ascensos con 3 miembros y secretaría.", funcionesAsociadas := ["integrantesComisionAscensosArt229", "comisionAscensosValidaArt229"] }
  , { unidadId := "art-230", categoria := .regla_determinista, resumen := "Curso de ascenso y continuidad en el grado cuando no exista vacante orgánica.", funcionesAsociadas := ["resultadoCursoSinVacanteArt230"] }
  , { unidadId := "art-231", categoria := .no_operativa, resumen := "Remisión reglamentaria sobre procedimientos de calificación y valoración.", funcionesAsociadas := [] }
  , { unidadId := "art-232", categoria := .regla_determinista, resumen := "Jornada ordinaria y especial previo criterio de trabajo y atención a gestación/lactancia.", funcionesAsociadas := ["reglamentoJornadaValidoArt232"] }
  , { unidadId := "art-233", categoria := .regla_derrotable, resumen := "Acceso a licencias y permisos LOSEP con restricción motivada por necesidad operativa.", funcionesAsociadas := ["permisoConcedibleComplementariaArt233"] }
  , { unidadId := "art-234", categoria := .regla_determinista, resumen := "Derechos del personal y reubicación administrativa por enfermedad o discapacidad.", funcionesAsociadas := ["reubicacionPorDiscapacidadValidaArt234"] }
  , { unidadId := "art-235", categoria := .regla_derrotable, resumen := "Traslado administrativo por necesidad o seguridad: máximo 2 años y 1 prórroga.", funcionesAsociadas := ["maxDuracionTrasladoAniosArt235", "maxProrrogasTrasladoArt235", "trasladoAdministrativoValidoArt235"] }
  , { unidadId := "art-236", categoria := .regla_determinista, resumen := "Vivienda institucional y exclusión de percepción de gastos de residencia.", funcionesAsociadas := ["gastosResidenciaPermitidosArt236"] }
  , { unidadId := "art-237", categoria := .estandar_abierto { unidadId := "art-237", conceptoIndeterminado := "Estándares de seguridad, necesidad del puesto y nivel de riesgo del equipamiento", motivoAbstencion := "Criterios técnicos cualitativos remitidos al reglamento institucional de cada entidad sin umbral numérico en el Código.", autoridadInterprete := "Entidad complementaria de seguridad y ente rector nacional o local" }, resumen := "Estándar abierto sobre provisión de equipamiento según necesidad y riesgo.", funcionesAsociadas := [] }
  , { unidadId := "art-238", categoria := .no_operativa, resumen := "Facultad reglamentaria sobre suministro de alimentación durante jornada laboral.", funcionesAsociadas := [] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Deberes del personal: cadena de custodia, domicilio y pensiones alimenticias al día.", funcionesAsociadas := ["cumpleDeberesComplementariaArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Causales específicas de cesación: VIF, 2 reprobaciones de desempeño y muerte presunta.", funcionesAsociadas := ["maxReprobacionesEvaluacionArt240", "cesaPorCausalEspecificaArt240"] }
  , { unidadId := "art-241", categoria := .regla_determinista, resumen := "Presentación de renuncia escrita dirigida a la autoridad nominadora.", funcionesAsociadas := ["renunciaEscritaPresentableArt241"] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Negativa por sumario en curso, devengación 3x capacitación o retribución proporcional.", funcionesAsociadas := ["factorDevengacionCapacitacionArt242", "evaluarRenunciaComplementariaArt242", "retribucionProporcionalCapacitacionArt242"] }
  , { unidadId := "art-243", categoria := .regla_determinista, resumen := "Facultades nacionales de rectoría, regulación y control en la Función Ejecutiva.", funcionesAsociadas := ["competenciaRectoriaNacionalArt243"] }
  , { unidadId := "art-244", categoria := .regla_determinista, resumen := "Facultades locales de GAD municipales y metropolitanos sujetas a norma nacional.", funcionesAsociadas := ["competenciaRectoriaLocalArt244"] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Mando técnico del COE y mando operativo de PN en emergencias multi-institucionales.", funcionesAsociadas := ["mandoEnEmergenciaCOEArt245"] }
  , { unidadId := "art-246", categoria := .no_operativa, resumen := "Atribución ejecutiva general de cumplimiento de planes y directrices rectoras.", funcionesAsociadas := [] }
  , { unidadId := "art-247", categoria := .regla_determinista, resumen := "Designación de libre nombramiento y remoción para dirección estratégica.", funcionesAsociadas := ["designacionLibreRemocionArt247"] }
  , { unidadId := "art-248", categoria := .regla_determinista, resumen := "Elección de máxima autoridad directiva de terna de mayor jerarquía y antigüedad.", funcionesAsociadas := ["designacionMaximaAutoridadDirectivaArt248"] }
  , { unidadId := "art-249", categoria := .definicion, resumen := "Definición del nivel directivo de conducción, mando y coordinación operativa.", funcionesAsociadas := [] }
  , { unidadId := "art-250", categoria := .regla_determinista, resumen := "Funciones del nivel directivo e informe trimestral cada 3 meses a máxima autoridad.", funcionesAsociadas := ["periodicidadInformeDirectivoMesesArt250", "informeDirectivoEnPlazoArt250"] }
  , { unidadId := "art-251", categoria := .definicion, resumen := "Definición del nivel técnico operativo de supervisión y ejecución operativa.", funcionesAsociadas := [] }
  , { unidadId := "art-252", categoria := .regla_determinista, resumen := "Funciones operativas de reporte, partes informativos y aviso de novedades.", funcionesAsociadas := ["cumpleFuncionTecnicoOperativaArt252"] }
  , { unidadId := "art-253", categoria := .regla_determinista, resumen := "Acceso de ejecución operativa a cuadro directivo mediante concurso y vacante.", funcionesAsociadas := ["promocionADirectivoValidaArt253"] }
  , { unidadId := "art-254", categoria := .regla_derrotable, resumen := "Convocatoria a concurso, exención por curso similar y participación inter-GAD.", funcionesAsociadas := ["convocatoriaYExencionConcursoArt254"] }
  , { unidadId := "art-255", categoria := .no_operativa, resumen := "Determinación administrativa de vacantes orgánicas según necesidades y recursos.", funcionesAsociadas := [] }
  , { unidadId := "art-256", categoria := .regla_determinista, resumen := "Orden lexicográfico de 3 factores de antigüedad: tiempo, méritos y académico.", funcionesAsociadas := ["compararAntiguedadArt256"] }
  , { unidadId := "art-257", categoria := .definicion, resumen := "Enumeración de las 3 entidades complementarias de la Función Ejecutiva.", funcionesAsociadas := ["EntidadComplementariaEjecutivaArt257"] }
  , { unidadId := "art-258", categoria := .definicion, resumen := "Naturaleza jurídica del Cuerpo de Vigilancia Aduanera como órgano operativo del SENAE.", funcionesAsociadas := [] }
  , { unidadId := "art-259", categoria := .regla_determinista, resumen := "Competencias del CVA y entrega de mercancías al Director Distrital en máximo 48 horas.", funcionesAsociadas := ["plazoEntregaMercanciasAduanaHorasArt259", "entregaMercanciasEnPlazoArt259"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coesc_b2_obediencia_no_exime_art117 :
    ∀ (ordenLegitima : Bool),
      responsabilidadPorOrdenSuperiorArt117 ordenLegitima true = true := by
  intro ordenLegitima
  rfl

theorem thm_coesc_b2_sumario_impide_aceptacion_renuncia_art242 :
    ∀ (mCap mServ : Meses),
      evaluarRenunciaComplementariaArt242 true mCap mServ = .rechazadaPorSumarioEnCurso := by
  intro mCap mServ
  rfl

theorem thm_coesc_b2_devengacion_completa_retribucion_nula_art242 :
    ∀ (costo : CentavosUSD) (mCap mServ : Meses),
      mServ.valor ≥ mCap.valor * 3 →
      retribucionProporcionalCapacitacionArt242 costo mCap mServ = ⟨0⟩ := by
  intro costo mCap mServ h
  unfold retribucionProporcionalCapacitacionArt242 factorDevengacionCapacitacionArt242
  have hge : (decide (mServ.valor ≥ mCap.valor * 3)) = true := decide_eq_true h
  simp [hge]

theorem thm_coesc_b2_retribucion_acotada_por_costo_art242 :
    ∀ (costo : CentavosUSD) (mCap mServ : Meses),
      (retribucionProporcionalCapacitacionArt242 costo mCap mServ).valor ≤ costo.valor := by
  intro costo mCap mServ
  unfold retribucionProporcionalCapacitacionArt242 factorDevengacionCapacitacionArt242
  dsimp only
  split
  · exact Nat.zero_le _
  · next h =>
    have hpos : mCap.valor * 3 > 0 := by
      cases h0 : (mCap.valor * 3) with
      | zero => simp [h0] at h
      | succ k => exact Nat.succ_pos k
    have hnum : costo.valor * (mCap.valor * 3 - mServ.valor) ≤ costo.valor * (mCap.valor * 3) :=
      Nat.mul_le_mul_left costo.valor (Nat.sub_le _ _)
    have hdiv : (costo.valor * (mCap.valor * 3 - mServ.valor)) / (mCap.valor * 3) ≤
        (costo.valor * (mCap.valor * 3)) / (mCap.valor * 3) :=
      Nat.div_le_div_right hnum
    rw [Nat.mul_div_cancel _ hpos] at hdiv
    exact hdiv

theorem thm_coesc_b2_vivienda_excluye_gastos_residencia_art236 :
    gastosResidenciaPermitidosArt236 true = false := by
  rfl

theorem thm_coesc_b2_antiguedad_irreflexiva_art256 :
    ∀ (p : PerfilAntiguedadArt256), compararAntiguedadArt256 p p = false := by
  intro p
  unfold compararAntiguedadArt256
  simp

theorem thm_coesc_b2_ausencia_forense_excluye_leve_y_muy_grave_art165_167 :
    ∀ (d : Dias),
      d.valor = 2 →
      esFaltaGraveForenseArt166 d false = true ∧
      esFaltaMuyGraveForenseArt167 d false = false := by
  intro d hd
  unfold esFaltaGraveForenseArt166 diasAusenciaGraveForenseArt166
    esFaltaMuyGraveForenseArt167 minDiasAusenciaMuyGraveForenseArt167
  rw [hd]
  decide

theorem thm_coesc_b2_aviso_fiscalia_no_suspende_sumario_art135 :
    ∀ (indicios aviso : Bool),
      avisoFiscaliaYSuspensionArt135 indicios aviso true = false := by
  intro indicios aviso
  cases indicios <;> cases aviso <;> rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    solicitudCeseVoluntarioValidaArt114 true true = true ∧
    solicitudCeseVoluntarioValidaArt114 false true = false ∧
    resolucionCeseVoluntarioArt115 false false false false true = (.aceptado, true) ∧
    resolucionCeseVoluntarioArt115 false false true false false = (.negadoTemporalmente, false) ∧
    situacionPorNoAscensoArt116 true false false true = .continuaEnGradoPorFaltaVacante ∧
    situacionPorNoAscensoArt116 false false false false = .cesado ∧
    responsabilidadPorOrdenSuperiorArt117 true true = true ∧
    responsabilidadPorOrdenSuperiorArt117 true false = false ∧
    sancionDisciplinariaValidaArt118 true true true = true ∧
    sancionDisciplinariaValidaArt118 false true true = false ∧
    organoCompetenteDisciplinarioPNArt122 .leve false = .superiorJerarquico ∧
    organoCompetenteDisciplinarioPNArt122 .muyGrave true = .ministroRector ∧
    procedimientoYReclamoIndividualArt123 true true = true ∧
    procedimientoYReclamoIndividualArt123 true false = false ∧
    responsabilidadPorOmisionAvisoArt124 true true = true ∧
    responsabilidadPorOmisionAvisoArt124 true false = false ∧
    denunciaDisciplinariaValidaArt125 true true true true true true = true ∧
    denunciaDisciplinariaValidaArt125 true true true true true false = false ∧
    evaluarRecursoFaltaLeveArt127 ⟨2⟩ false = .enTermino ∧
    evaluarRecursoFaltaLeveArt127 ⟨3⟩ false = .enTermino ∧
    evaluarRecursoFaltaLeveArt127 ⟨4⟩ false = .vencidoExtemporaneo ∧
    suspensionProvisionalValidaArt129 ⟨89⟩ ⟨90⟩ true false true = true ∧
    suspensionProvisionalValidaArt129 ⟨90⟩ ⟨90⟩ true false true = true ∧
    suspensionProvisionalValidaArt129 ⟨91⟩ ⟨90⟩ true false true = false ∧
    suspensionProvisionalValidaArt129 ⟨90⟩ ⟨89⟩ true false true = true ∧
    suspensionProvisionalValidaArt129 ⟨90⟩ ⟨91⟩ true false true = false := by
  decide

example :
    evaluarNotificacionYContestacionArt130 ⟨71⟩ ⟨9⟩ false = (true, .enTermino) ∧
    evaluarNotificacionYContestacionArt130 ⟨72⟩ ⟨10⟩ false = (true, .enTermino) ∧
    evaluarNotificacionYContestacionArt130 ⟨73⟩ ⟨11⟩ false = (false, .vencidoExtemporaneo) ∧
    evaluarAudienciaSumarioPNArt131 ⟨2⟩ ⟨6⟩ ⟨0⟩ 0 false false = .enPlazoNormal ∧
    evaluarAudienciaSumarioPNArt131 ⟨3⟩ ⟨7⟩ ⟨0⟩ 0 false false = .enPlazoNormal ∧
    evaluarAudienciaSumarioPNArt131 ⟨4⟩ ⟨7⟩ ⟨0⟩ 0 false false = .fueraDePlazo ∧
    evaluarAudienciaSumarioPNArt131 ⟨3⟩ ⟨8⟩ ⟨0⟩ 0 false false = .fueraDePlazo ∧
    evaluarAudienciaSumarioPNArt131 ⟨3⟩ ⟨7⟩ ⟨1⟩ 0 true false = .nuevaAudienciaCasoFortuito ∧
    evaluarAudienciaSumarioPNArt131 ⟨3⟩ ⟨7⟩ ⟨2⟩ 0 true false = .nuevaAudienciaCasoFortuito ∧
    evaluarAudienciaSumarioPNArt131 ⟨3⟩ ⟨7⟩ ⟨3⟩ 0 true false = .fueraDePlazo ∧
    evaluarAudienciaSumarioPNArt131 ⟨3⟩ ⟨7⟩ ⟨1⟩ 1 false false = .enPlazoNormal ∧
    evaluarAudienciaSumarioPNArt131 ⟨3⟩ ⟨7⟩ ⟨1⟩ 2 false false = .resuelveEnMeritoExpediente ∧
    evaluarAudienciaSumarioPNArt131 ⟨3⟩ ⟨7⟩ ⟨2⟩ 0 false true = .sancionaYReemplazaSustanciadora ∧
    evaluarAudienciaSumarioPNArt131 ⟨3⟩ ⟨7⟩ ⟨3⟩ 0 false true = .fueraDePlazo ∧
    resolucionEnAudienciaValidaArt132 true true true = true ∧
    resolucionEnAudienciaValidaArt132 true false true = false ∧
    notificacionYRestitucionValidaArt133 ⟨2⟩ true true false = true ∧
    notificacionYRestitucionValidaArt133 ⟨3⟩ true true false = true ∧
    notificacionYRestitucionValidaArt133 ⟨4⟩ true true false = false ∧
    evaluarApelacionSumarioPNArt134 false ⟨4⟩ ⟨14⟩ ⟨1⟩ = true ∧
    evaluarApelacionSumarioPNArt134 false ⟨5⟩ ⟨15⟩ ⟨1⟩ = true ∧
    evaluarApelacionSumarioPNArt134 false ⟨6⟩ ⟨15⟩ ⟨1⟩ = false ∧
    evaluarApelacionSumarioPNArt134 false ⟨5⟩ ⟨16⟩ ⟨1⟩ = false ∧
    evaluarApelacionSumarioPNArt134 false ⟨5⟩ ⟨15⟩ ⟨2⟩ = false ∧
    evaluarApelacionSumarioPNArt134 true ⟨9⟩ ⟨15⟩ ⟨1⟩ = true ∧
    evaluarApelacionSumarioPNArt134 true ⟨10⟩ ⟨15⟩ ⟨1⟩ = true ∧
    evaluarApelacionSumarioPNArt134 true ⟨11⟩ ⟨15⟩ ⟨1⟩ = false ∧
    avisoFiscaliaYSuspensionArt135 true true false = true ∧
    avisoFiscaliaYSuspensionArt135 true false false = false := by
  decide

example :
    integracionComiteDirectivoValidaArt138 3 true = false ∧
    integracionComiteDirectivoValidaArt138 4 true = true ∧
    integracionComiteDirectivoValidaArt138 5 true = false ∧
    competenciaComiteDirectivoArt139 true false false = true ∧
    competenciaComiteDirectivoArt139 false false false = false ∧
    competenciaFGEComoDireccionArt140 true true = true ∧
    competenciaFGEComoDireccionArt140 false true = false ∧
    competenciaOrganoAdministracionArt141 true = true ∧
    competenciaOrganoAdministracionArt141 false = false ∧
    actuacionEnteInvestigacionValidaArt143 ⟨2⟩ true true = true ∧
    actuacionEnteInvestigacionValidaArt143 ⟨3⟩ true true = true ∧
    actuacionEnteInvestigacionValidaArt143 ⟨4⟩ true true = false ∧
    participacionComplementariaSistemaArt145 true true = true ∧
    participacionComplementariaSistemaArt145 true false = false ∧
    regimenInstitucionalSNMLCFArt146 true true true = true ∧
    regimenInstitucionalSNMLCFArt146 true false true = false ∧
    rectoriaSNMLCFValidaArt147 true = true ∧
    rectoriaSNMLCFValidaArt147 false = false ∧
    designacionDirectorSNMLCFValidaArt148 true true = true ∧
    designacionDirectorSNMLCFValidaArt148 false true = false ∧
    funcionSNMLCFValidaArt149 true true = true ∧
    funcionSNMLCFValidaArt149 true false = false ∧
    integranteSNMLCFValidoArt151 true = true ∧
    integranteSNMLCFValidoArt151 false = false ∧
    asignacionRolServicioValidaArt155 true true = true ∧
    asignacionRolServicioValidaArt155 false true = false ∧
    estatusAspiranteForenseArt157 false false false false = true ∧
    estatusAspiranteForenseArt157 false false false true = false ∧
    postulanteForenseElegibleArt158 true true true true = true ∧
    postulanteForenseElegibleArt158 true false true true = false ∧
    induccionYAcreditacionForenseArt159 true true true = true ∧
    induccionYAcreditacionForenseArt159 true false true = false ∧
    mallaCurricularForenseValidaArt160 true true = true ∧
    mallaCurricularForenseValidaArt160 true false = false ∧
    promocionForenseValidaArt161 true true true true false 1 = true ∧
    promocionForenseValidaArt161 true true true true false 2 = false ∧
    derechoServidorForenseReconocidoArt162 true true = true ∧
    derechoServidorForenseReconocidoArt162 false true = false ∧
    cumpleObligacionesForensesArt163 true true true = true ∧
    cumpleObligacionesForensesArt163 true false true = false ∧
    sujecionDisciplinariaForenseArt164 true = true ∧
    sujecionDisciplinariaForenseArt164 false = false := by
  decide

example :
    esFaltaLeveForenseArt165 ⟨23⟩ false false = true ∧
    esFaltaLeveForenseArt165 ⟨24⟩ false false = true ∧
    esFaltaLeveForenseArt165 ⟨25⟩ false false = false ∧
    esFaltaGraveForenseArt166 ⟨1⟩ false = false ∧
    esFaltaGraveForenseArt166 ⟨2⟩ false = true ∧
    esFaltaGraveForenseArt166 ⟨3⟩ false = false ∧
    esFaltaMuyGraveForenseArt167 ⟨2⟩ false = false ∧
    esFaltaMuyGraveForenseArt167 ⟨3⟩ false = true ∧
    esFaltaMuyGraveForenseArt167 ⟨4⟩ false = true ∧
    organoDisciplinarioForenseArt168 false true = .jefeUnidadOperativa ∧
    organoDisciplinarioForenseArt168 false false = .comiteAdministracionDisciplinaria ∧
    comiteDisciplinarioValidoArt169 2 true true = false ∧
    comiteDisciplinarioValidoArt169 3 true true = true ∧
    comiteDisciplinarioValidoArt169 4 true true = false ∧
    comisionTecnicaForenseValidaArt170 true false 1 = false ∧
    comisionTecnicaForenseValidaArt170 true false 2 = true ∧
    comisionTecnicaForenseValidaArt170 true false 3 = true ∧
    comisionTecnicaForenseValidaArt170 true true 0 = false ∧
    comisionTecnicaForenseValidaArt170 true true 1 = true ∧
    comisionTecnicaForenseValidaArt170 true true 2 = true ∧
    evaluarProcedimientoLeveForenseArt171 ⟨1⟩ ⟨2⟩ true = true ∧
    evaluarProcedimientoLeveForenseArt171 ⟨2⟩ ⟨3⟩ true = true ∧
    evaluarProcedimientoLeveForenseArt171 ⟨3⟩ ⟨3⟩ true = false ∧
    evaluarProcedimientoLeveForenseArt171 ⟨2⟩ ⟨4⟩ true = false ∧
    evaluarReincidenciaLeveForenseArt172 ⟨364⟩ ⟨2⟩ ⟨2⟩ ⟨7⟩ = true ∧
    evaluarReincidenciaLeveForenseArt172 ⟨365⟩ ⟨3⟩ ⟨3⟩ ⟨8⟩ = true ∧
    evaluarReincidenciaLeveForenseArt172 ⟨366⟩ ⟨3⟩ ⟨3⟩ ⟨8⟩ = false ∧
    evaluarReincidenciaLeveForenseArt172 ⟨365⟩ ⟨4⟩ ⟨3⟩ ⟨8⟩ = false ∧
    evaluarReincidenciaLeveForenseArt172 ⟨365⟩ ⟨3⟩ ⟨4⟩ ⟨8⟩ = false ∧
    evaluarReincidenciaLeveForenseArt172 ⟨365⟩ ⟨3⟩ ⟨3⟩ ⟨9⟩ = false := by
  decide

example :
    evaluarInicioSumarioForenseArt173 ⟨2⟩ ⟨2⟩ ⟨9⟩ = true ∧
    evaluarInicioSumarioForenseArt173 ⟨3⟩ ⟨3⟩ ⟨10⟩ = true ∧
    evaluarInicioSumarioForenseArt173 ⟨4⟩ ⟨3⟩ ⟨10⟩ = false ∧
    evaluarInicioSumarioForenseArt173 ⟨3⟩ ⟨4⟩ ⟨10⟩ = false ∧
    evaluarInicioSumarioForenseArt173 ⟨3⟩ ⟨3⟩ ⟨11⟩ = false ∧
    aportacionPruebaEnSumarioArt174 true = true ∧
    aportacionPruebaEnSumarioArt174 false = false ∧
    evaluarAudienciaForenseArt175 ⟨2⟩ ⟨6⟩ 1 = (true, false) ∧
    evaluarAudienciaForenseArt175 ⟨3⟩ ⟨7⟩ 2 = (true, true) ∧
    evaluarAudienciaForenseArt175 ⟨4⟩ ⟨7⟩ 2 = (false, true) ∧
    evaluarAudienciaForenseArt175 ⟨3⟩ ⟨8⟩ 2 = (false, true) ∧
    notificacionResolucionForenseValidaArt176 ⟨2⟩ true = true ∧
    notificacionResolucionForenseValidaArt176 ⟨3⟩ true = true ∧
    notificacionResolucionForenseValidaArt176 ⟨4⟩ true = false ∧
    notificacionEscritaCompletaArt177 true true true true = true ∧
    notificacionEscritaCompletaArt177 true true true false = false ∧
    evaluarApelacionForenseArt178 ⟨2⟩ ⟨7⟩ = true ∧
    evaluarApelacionForenseArt178 ⟨3⟩ ⟨8⟩ = true ∧
    evaluarApelacionForenseArt178 ⟨4⟩ ⟨8⟩ = false ∧
    evaluarApelacionForenseArt178 ⟨3⟩ ⟨9⟩ = false ∧
    estatusAspiranteComplementariaArt221 false false false false = true ∧
    estatusAspiranteComplementariaArt221 false false false true = false ∧
    aspiranteComplementariaElegibleArt222 true true true false false 1 = true ∧
    aspiranteComplementariaElegibleArt222 true true true false false 2 = false ∧
    incorporacionPersonalComplementariaArt224 true true = true ∧
    incorporacionPersonalComplementariaArt224 true false = false ∧
    reevaluacionEnPlazoArt225 ⟨89⟩ = true ∧
    reevaluacionEnPlazoArt225 ⟨90⟩ = true ∧
    reevaluacionEnPlazoArt225 ⟨91⟩ = false ∧
    ascensoGradoPorGradoValidoArt226 true true true = true ∧
    ascensoGradoPorGradoValidoArt226 false true true = false ∧
    ascensoComplementariaElegibleArt227 true true true true true true 1 = true ∧
    ascensoComplementariaElegibleArt227 true true true true true true 2 = false ∧
    comisionAscensosValidaArt229 2 true true = false ∧
    comisionAscensosValidaArt229 3 true true = true ∧
    comisionAscensosValidaArt229 4 true true = false := by
  decide

example :
    resultadoCursoSinVacanteArt230 true true false = true ∧
    resultadoCursoSinVacanteArt230 true true true = false ∧
    reglamentoJornadaValidoArt232 true true = true ∧
    reglamentoJornadaValidoArt232 true false = false ∧
    permisoConcedibleComplementariaArt233 true false = true ∧
    permisoConcedibleComplementariaArt233 true true = false ∧
    reubicacionPorDiscapacidadValidaArt234 true true = true ∧
    reubicacionPorDiscapacidadValidaArt234 true false = false ∧
    trasladoAdministrativoValidoArt235 true ⟨1⟩ 0 false = true ∧
    trasladoAdministrativoValidoArt235 true ⟨2⟩ 1 true = true ∧
    trasladoAdministrativoValidoArt235 true ⟨3⟩ 1 true = false ∧
    trasladoAdministrativoValidoArt235 true ⟨2⟩ 2 true = false ∧
    gastosResidenciaPermitidosArt236 false = true ∧
    cumpleDeberesComplementariaArt239 true true true = true ∧
    cumpleDeberesComplementariaArt239 true true false = false ∧
    cesaPorCausalEspecificaArt240 false false 1 = false ∧
    cesaPorCausalEspecificaArt240 false false 2 = true ∧
    cesaPorCausalEspecificaArt240 false false 3 = true ∧
    renunciaEscritaPresentableArt241 true true = true ∧
    renunciaEscritaPresentableArt241 false true = false ∧
    evaluarRenunciaComplementariaArt242 false ⟨6⟩ ⟨17⟩ = .aceptadaConRetribucionProporcional ∧
    evaluarRenunciaComplementariaArt242 false ⟨6⟩ ⟨18⟩ = .aceptadaSinRetribucion ∧
    retribucionProporcionalCapacitacionArt242 ⟨9000⟩ ⟨6⟩ ⟨12⟩ = ⟨3000⟩ ∧
    competenciaRectoriaNacionalArt243 true = true ∧
    competenciaRectoriaLocalArt244 true true = true ∧
    mandoEnEmergenciaCOEArt245 true true true = true ∧
    designacionLibreRemocionArt247 true true = true ∧
    designacionMaximaAutoridadDirectivaArt248 true true true = true ∧
    informeDirectivoEnPlazoArt250 ⟨2⟩ = true ∧
    informeDirectivoEnPlazoArt250 ⟨3⟩ = true ∧
    informeDirectivoEnPlazoArt250 ⟨4⟩ = false ∧
    cumpleFuncionTecnicoOperativaArt252 true true = true ∧
    promocionADirectivoValidaArt253 true true true = true ∧
    convocatoriaYExencionConcursoArt254 true true = (true, true) ∧
    compararAntiguedadArt256 ⟨⟨25⟩, 80, 90⟩ ⟨⟨24⟩, 99, 99⟩ = true ∧
    compararAntiguedadArt256 ⟨⟨24⟩, 85, 70⟩ ⟨⟨24⟩, 80, 99⟩ = true ∧
    compararAntiguedadArt256 ⟨⟨24⟩, 85, 95⟩ ⟨⟨24⟩, 85, 90⟩ = true ∧
    entregaMercanciasEnPlazoArt259 ⟨47⟩ true = true ∧
    entregaMercanciasEnPlazoArt259 ⟨48⟩ true = true ∧
    entregaMercanciasEnPlazoArt259 ⟨49⟩ true = false := by
  decide

end LeyesEc.Fase7B.NivelA.COESCOP.Bloque02
