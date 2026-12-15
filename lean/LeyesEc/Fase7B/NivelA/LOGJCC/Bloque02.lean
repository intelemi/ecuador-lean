import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.LOGJCC.Bloque02

Formalización granular integral de las 116 unidades del Bloque02 de la
**Ley Orgánica de Garantías Jurisdiccionales y Control Constitucional (LOGJCC)**
(`ley-organica-de-garantias-jurisdiccionales-y-control-constitucional`):
- Control de reformas constitucionales, tratados internacionales, leyes parlamentarias, estados de excepción, consultas populares, omisiones normativas, objeciones presidenciales, estatutos de autonomía y actos generales (Arts. 106–140)
- Control concreto de constitucionalidad (Arts. 141–143)
- Conflictos de competencias, dictámenes presidenciales/legislativos y acción de interpretación (Arts. 144–161)
- Incumplimiento de sentencias y dictámenes constitucionales (Arts. 162–165)
- Estructura de la Administración de Justicia Constitucional y Corte Constitucional: integración 9 jueces / 9 años, requisitos, inhabilidades, excusas, concurso, salas y atribuciones (Arts. 166–202)
- Disposiciones Transitorias Primera a Décimo Novena.

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.LOGJCC.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-de-garantias-jurisdiccionales-y-control-constitucional"
def codigoPadre : String := "LOGJCC"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-113"
  , "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120", "art-121"
  , "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129"
  , "art-130", "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137"
  , "art-138", "art-139", "art-140", "art-141", "art-142", "art-143", "art-144", "art-145"
  , "art-146", "art-147", "art-148", "art-149", "art-150", "art-151", "art-152", "art-153"
  , "art-154", "art-155", "art-156", "art-157", "art-158", "art-159", "art-160", "art-161"
  , "art-162", "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169"
  , "art-170", "art-171", "art-172", "art-173", "art-174", "art-175", "art-176", "art-177"
  , "art-178", "art-179", "art-180", "art-181", "art-182", "art-183", "art-184", "art-185"
  , "art-186", "art-187", "art-188", "art-189", "art-190", "art-191", "art-192", "art-193"
  , "art-194", "art-195", "art-196", "art-197", "art-198", "art-199", "art-200", "art-201"
  , "art-202"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-undecima", "disposicion-transitoria-decimo-segunda"
  , "disposicion-transitoria-decimo-tercera", "disposicion-transitoria-decimo-cuarta"
  , "disposicion-transitoria-decimo-quinta", "disposicion-transitoria-decimo-sexta"
  , "disposicion-transitoria-decimo-septima", "disposicion-transitoria-decimo-octava"
  , "disposicion-transitoria-decimo-novena"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 106 LOGJCC: modalidad de reforma o cambio constitucional impugnado. -/
inductive ModalidadReformaConstArt106 where
  | referendo
  | enmiendaAsambleaNacional
  | reformaAsambleaNacional
  | asambleaConstituyente
  deriving DecidableEq, Repr, BEq

/-- Art. 107 LOGJCC: mecanismos de control constitucional de tratados internacionales. -/
inductive MecanismoControlTratadoArt107 where
  | dictamenNecesidadAprobacionLegislativa
  | controlPrevioAprobacionLegislativa
  | controlSobreResolucionesAprobatorias
  deriving DecidableEq, Repr, BEq

/-- Art. 112 LOGJCC: resultado del control constitucional de un tratado internacional. -/
inductive ResultadoControlTratadoArt112 where
  | enviarAAsambleaParaAprobacion
  | abstenerseSalvoReformaOReserva
  | enmendarVicioFormal
  | denunciarRenegociarOReformar
  deriving DecidableEq, Repr, BEq

/-- Art. 132 LOGJCC: efectos de la sentencia sobre objeción presidencial de inconstitucionalidad. -/
inductive EfectoObjecionPresidencialArt132 where
  | promulgarYPublicar
  | reformularProyectoParcial
  | archivarProyectoTotal
  deriving DecidableEq, Repr, BEq

/-- Art. 133 LOGJCC: mecanismos de control de Estatutos de Autonomía. -/
inductive MecanismoControlEstatutoArt133 where
  | controlPrevioProyectoEstatuto
  | controlAutomaticoConsultaPopularEstatuto
  | controlPosteriorLeyOrganicaConformacion
  deriving DecidableEq, Repr, BEq

/-- Art. 144 LOGJCC: competencias especiales del Pleno de la Corte Constitucional. -/
inductive CompetenciaEspecialPlenoArt144 where
  | conflictosCompetencia
  | iniciativaLegislativa
  | dictamenJuicioPoliticoPresidencial
  | dictamenDestitucionArrogacion
  | comprobacionAbandonoCargo
  | dictamenDisolucionAsambleaPorArrogacion
  deriving DecidableEq, Repr, BEq

/-- Art. 155 LOGJCC: sujetos legitimados para solicitar dictamen de interpretación constitucional. -/
inductive LegitimadoInterpretacionArt155 where
  | presidenciaRepublica
  | asambleaNacionalPorPleno
  | funcionTransparenciaRector
  | funcionElectoralRector
  | funcionJudicialRector
  | ciudadaniaConRespaldoPadron
  deriving DecidableEq, Repr, BEq

/-- Art. 166 LOGJCC: órganos que integran la administración de justicia constitucional. -/
inductive OrganoJusticiaConstitucionalArt166 where
  | juezEspecializadoPrimeraInstancia
  | salaConstitucionalCorteProvincial
  | corteNacionalSoloHabeasCorpus
  | corteConstitucional
  deriving DecidableEq, Repr, BEq

/-- Art. 178 LOGJCC: fases del proceso de selección y designación de juezas y jueces CC. -/
inductive FaseSeleccionCC_Art178 where
  | integracionComisionCalificadora
  | convocatoria
  | concurso
  | impugnacion
  | comparecenciaOral
  | designacion
  deriving DecidableEq, Repr, BEq

/-- Art. 188 LOGJCC: órganos internos de la Corte Constitucional. -/
inductive OrganoInternoCC_Art188 where
  | pleno
  | salaAdmision
  | salaSeleccion
  | salasRevision
  | presidencia
  | secretariaGeneral
  | organosApoyo
  | centroEstudiosConstitucionales
  deriving DecidableEq, Repr, BEq

/-- Art. 193 LOGJCC: atribuciones de la Presidencia de la Corte Constitucional. -/
inductive AtribucionPresidenciaCC_Art193 where
  | representacionLegalJudicialExtrajudicial
  | convocarYPresidirPleno
  | proyectoPresupuesto
  | designarFuncionariosYEmpleados
  | plantaPersonalConSecretariaGestion
  | aprobarBasesConcursosInternos
  | funcionamientoInternoNoSenalado
  | delegacionYComisiones
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Auxiliar exacto sin truncamiento para mayoría calificada de `2/3` (`votos * 3 ≥ total * 2`). -/
def cumpleDosTercerasPartesPleno (votosFavor totalIntegrantes : Nat) : Bool :=
  decide (totalIntegrantes > 0 && votosFavor ≤ totalIntegrantes && votosFavor * 3 ≥ totalIntegrantes * 2)

/-- Art. 106 LOGJCC: causales y plazo de `30` días desde entrada en vigencia para demandar
    enmiendas, reformas y cambios constitucionales. -/
def plazoDemandaReformaConstDiasArt106 : Dias := ⟨30⟩

def demandaReformaConstProcedeArt106
    (modalidad : ModalidadReformaConstArt106)
    (vicioPosteriorConvocatoria vicioFormaYCompetencia vicioProcedimientoTramite cumpleReglasAsamblea : Bool)
    (diasDesdeVigencia : Dias) : Bool :=
  let causalValida :=
    match modalidad with
    | .referendo => vicioPosteriorConvocatoria
    | .enmiendaAsambleaNacional => vicioFormaYCompetencia || vicioProcedimientoTramite
    | .reformaAsambleaNacional => vicioProcedimientoTramite
    | .asambleaConstituyente => cumpleReglasAsamblea
  causalValida && decide (diasDesdeVigencia.valor ≤ plazoDemandaReformaConstDiasArt106.valor)

/-- Art. 108 LOGJCC: alcance del control de tratados internacionales (contenido, suscripción y trámite). -/
def alcanceControlTratadoValidoArt108
    (verificaContenido verificaProcedimientoSuscripcion verificaTramiteLegislativo : Bool) : Bool :=
  verificaContenido && verificaProcedimientoSuscripcion && verificaTramiteLegislativo

/-- Art. 109 LOGJCC: dictamen de la CC en el término de `8` días sobre necesidad de aprobación legislativa. -/
def plazoDictamenAprobacionTratadoDiasArt109 : Dias := ⟨8⟩

def dictamenNecesidadAprobacionEnTerminoArt109
    (previoARatificacion : Bool) (diasDesdeRecepcion : Dias) : Bool :=
  previoARatificacion &&
  decide (diasDesdeRecepcion.valor ≤ plazoDictamenAprobacionTratadoDiasArt109.valor)

/-- Art. 110 LOGJCC: plazos de impugnación de tratados (`2` meses para resoluciones aprobatorias
    por vicios formales/procedimentales; `6` meses para tratados sin aprobación legislativa). -/
def plazoDemandaResolucionTratadoMesesArt110 : Meses := ⟨2⟩
def plazoDemandaTratadoSinAprobacionMesesArt110 : Meses := ⟨6⟩

def demandaTratadoEnPlazoArt110
    (esResolucionAprobatoria soloViciosFormalesOProcedimentales : Bool) (mesesTranscurridos : Meses) : Bool :=
  if esResolucionAprobatoria then
    soloViciosFormalesOProcedimentales &&
    decide (mesesTranscurridos.valor ≤ plazoDemandaResolucionTratadoMesesArt110.valor)
  else
    decide (mesesTranscurridos.valor ≤ plazoDemandaTratadoSinAprobacionMesesArt110.valor)

/-- Art. 111 LOGJCC: control automático previo de tratados: intervención ciudadana en `10` días
    desde publicación y resolución de CC en `30` días (silencio produce informe favorable ficto). -/
def plazoIntervencionTratadoDiasArt111 : Dias := ⟨10⟩
def plazoResolucionTratadoDiasArt111 : Dias := ⟨30⟩

def tramiteControlAutomaticoTratadoArt111
    (diasIntervencionCiudadana diasResolucionCC : Dias) (resolvioCC : Bool) : Bool :=
  decide (diasIntervencionCiudadana.valor ≤ plazoIntervencionTratadoDiasArt111.valor) &&
  (decide (diasResolucionCC.valor ≤ plazoResolucionTratadoDiasArt111.valor) || !resolvioCC)

/-- Art. 112 LOGJCC: efectos de sentencias y dictámenes sobre tratados internacionales. -/
def efectoControlTratadoArt112
    (yaRatificado conforme inconstitucionalFondo inconstitucionalForma : Bool) : ResultadoControlTratadoArt112 :=
  if yaRatificado && (inconstitucionalFondo || inconstitucionalForma) then .denunciarRenegociarOReformar
  else if conforme then .enviarAAsambleaParaAprobacion
  else if inconstitucionalFondo then .abstenerseSalvoReformaOReserva
  else .enmendarVicioFormal

/-- Art. 113 LOGJCC: control formal y material sobre leyes de origen parlamentario impugnadas. -/
def procedeControlLeyParlamentariaArt113 (origenParlamentario impugnadaPorDemanda : Bool) : Bool :=
  origenParlamentario && impugnadaPorDemanda

/-- Art. 114 LOGJCC: parámetros del control formal parlamentario (CRE, LOFL, publicidad y unidad de materia). -/
def controlFormalLeyParlamentariaArt114 (cumplePublicidad cumpleUnidadMateria cumpleReglasLOFL : Bool) : Bool :=
  cumplePublicidad && cumpleUnidadMateria && cumpleReglasLOFL

/-- Art. 115 LOGJCC: 4 requisitos del principio de publicidad parlamentaria. -/
def cumplePublicidadParlamentariaArt115
    (tieneTitulo tieneExposicionYDescripcion conocidoConAntelacionDebate conocidasModificaciones : Bool) : Bool :=
  tieneTitulo && tieneExposicionYDescripcion && conocidoConAntelacionDebate && conocidasModificaciones

/-- Art. 116 LOGJCC: verificación del principio de unidad de materia. -/
def cumpleUnidadMateriaArt116
    (conexidadClaraEstrechaYEvidente contenidoCorrespondeConTitulo : Bool) : Bool :=
  conexidadClaraEstrechaYEvidente && contenidoCorrespondeConTitulo

/-- Art. 117 LOGJCC: plazo máximo de subsanación de vicios de procedimiento parlamentario de `30` días. -/
def plazoMaxSubsanacionLeyDiasArt117 : Dias := ⟨30⟩

def subsanacionVicioProcedimientoEnPlazoArt117 (vicioSubsanable : Bool) (diasFijados : Dias) : Bool :=
  vicioSubsanable && decide (diasFijados.valor ≤ plazoMaxSubsanacionLeyDiasArt117.valor)

/-- Art. 119 LOGJCC: control automático de estados de excepción no suspende su vigencia. -/
def controlEstadoExcepcionNoSuspendeArt119 (esDecretoExcepcionOMedidaDerivada : Bool) : Bool :=
  esDecretoExcepcionOMedidaDerivada

/-- Art. 120 LOGJCC: 5 requisitos formales de la declaratoria de estado de excepción. -/
def declaratoriaExcepcionFormalValidaArt120
    (hechosYCausal justificacion ambitoTerritorialYTemporal derechosLimitables notificaciones : Bool) : Bool :=
  hechosYCausal && justificacion && ambitoTerritorialYTemporal && derechosLimitables && notificaciones

/-- Art. 121 LOGJCC: 4 requisitos materiales de la declaratoria de estado de excepción. -/
def declaratoriaExcepcionMaterialValidaArt121
    (ocurrenciaRealHechos causalConstitucionalTaxativa
     insuficienciaRegimenOrdinario dentroLimitesTemporalesYEspacialesCRE : Bool) : Bool :=
  ocurrenciaRealHechos && causalConstitucionalTaxativa &&
  insuficienciaRegimenOrdinario && dentroLimitesTemporalesYEspacialesCRE

/-- Art. 122 LOGJCC: requisitos formales de medidas adoptadas con fundamento en estado de excepción. -/
def medidaExcepcionFormalValidaArt122
    (ordenadaMedianteDecreto dentroCompetenciaMaterialEspacialTemporal : Bool) : Bool :=
  ordenadaMedianteDecreto && dentroCompetenciaMaterialEspacialTemporal

/-- Art. 123 LOGJCC: 7 requisitos materiales de medidas dictadas en estado de excepción. -/
def medidaExcepcionMaterialValidaArt123
    (estrictaNecesidad proporcional causalidadDirecta idonea
     menorImpacto respetaNucleoEIntangibles noAlteraFuncionamientoEstado : Bool) : Bool :=
  estrictaNecesidad && proporcional && causalidadDirecta && idonea &&
  menorImpacto && respetaNucleoEIntangibles && noAlteraFuncionamientoEstado

/-- Art. 124 LOGJCC: remisión del decreto de excepción dentro de `48` horas siguientes a la firma;
    si no se remite, la Corte Constitucional conoce de oficio. -/
def plazoRemisionExcepcionHorasArt124 : Horas := ⟨48⟩

def tramiteControlExcepcionArt124 (remitidoPorPresidencia : Bool) (horasDesdeFirma : Horas) : Bool :=
  if remitidoPorPresidencia then
    decide (horasDesdeFirma.valor ≤ plazoRemisionExcepcionHorasArt124.valor)
  else
    true

/-- Art. 125 LOGJCC: declaratoria de constitucionalidad no impide control político ni revocatoria de AN. -/
def controlPoliticoExcepcionSubsisteArt125 (_declaradoConstitucional : Bool) : Bool :=
  true

/-- Art. 127 LOGJCC: control automático previo obligatorio de convocatorias a consulta popular. -/
def controlConsultaPopularArt127 (esConvocatoriaConsultaPopular controlaLibertadElector : Bool) : Bool :=
  !esConvocatoriaConsultaPopular || controlaLibertadElector

/-- Art. 128 LOGJCC: procedencia del control de omisiones normativas ante deber claro y concreto. -/
def procedeControlOmisionNormativaArt128 (omiteDeberClaroYConcretoConstitucional : Bool) : Bool :=
  omiteDeberClaroYConcretoConstitucional

/-- Art. 129 LOGJCC: efectos de omisiones normativas absolutas (reglas básicas provisionales tras
    vencimiento de plazo) y relativas (constitucionalidad condicionada sin exclusiones arbitrarias). -/
def efectoOmisionNormativaArt129
    (esOmisionAbsoluta vencioPlazoSubsanacion : Bool) : Bool :=
  if esOmisionAbsoluta then vencioPlazoSubsanacion
  else true

/-- Art. 131 LOGJCC: objeciones presidenciales por inconstitucionalidad — remisión por Asamblea en
    `10` días (o conocimiento de oficio) y dictamen de la CC en `30` días. -/
def plazoRemisionObjecionDiasArt131 : Dias := ⟨10⟩
def plazoDictamenObjecionDiasArt131 : Dias := ⟨30⟩

def tramiteObjecionPresidencialEnPlazoArt131
    (remitidoPorAsamblea : Bool) (diasRemision diasDictamen : Dias) : Bool :=
  (!remitidoPorAsamblea || decide (diasRemision.valor ≤ plazoRemisionObjecionDiasArt131.valor)) &&
  decide (diasDictamen.valor ≤ plazoDictamenObjecionDiasArt131.valor)

/-- Art. 132 LOGJCC: efectos de la sentencia sobre objeción presidencial. -/
def efectoObjecionPresidencialArt132
    (constitucional inconstitucionalParcial : Bool) : EfectoObjecionPresidencialArt132 :=
  if constitucional then .promulgarYPublicar
  else if inconstitucionalParcial then .reformularProyectoParcial
  else .archivarProyectoTotal

/-- Art. 134 LOGJCC: control previo de Estatutos de Autonomía en el plazo de `45` días;
    el silencio presume constitucionalidad y permite continuar el trámite. -/
def plazoEstatutoAutonomiaDiasArt134 : Dias := ⟨45⟩

def controlEstatutoAutonomiaEnPlazoOPresuntoArt134
    (pronuncioCC : Bool) (diasDesdeRecepcion : Dias) : Bool :=
  if pronuncioCC then decide (diasDesdeRecepcion.valor ≤ plazoEstatutoAutonomiaDiasArt134.valor)
  else decide (diasDesdeRecepcion.valor > plazoEstatutoAutonomiaDiasArt134.valor)

/-- Art. 135 LOGJCC: procedencia contra actos normativos no parlamentarios o administrativos generales. -/
def procedeControlActoGeneralArt135 (esActoNormativoOAdminGeneral vulneraCRE : Bool) : Bool :=
  esActoNormativoOAdminGeneral && vulneraCRE

/-- Art. 136 LOGJCC: competencia universal de la CC sobre actos normativos y administrativos generales. -/
def competenteCC_ActoGeneralArt136 (esActoNormativoOAdminGeneral : Bool) : Bool :=
  esActoNormativoOAdminGeneral

/-- Art. 137 LOGJCC: restablecimiento del derecho y reparación solo solicitables por persona lesionada. -/
def legitimadoReparacionActoGeneralArt137 (esPersonaDirectamenteLesionada : Bool) : Bool :=
  esPersonaDirectamenteLesionada

/-- Art. 138 LOGJCC: acción de inconstitucionalidad contra actos generales en cualquier tiempo. -/
def accionActoGeneralEnTiempoArt138 (_diasDesdeExpedicion : Dias) : Bool :=
  true

/-- Art. 139 LOGJCC: regla general de efectos hacia el futuro en actos normativos/admin generales. -/
def efectoFuturoPorReglaGeneralArt139 (modulacionExcepcionalJustificada : Bool) : Bool :=
  !modulacionExcepcionalJustificada || modulacionExcepcionalJustificada

/-- Art. 141 LOGJCC: aplicación directa e inmediata de la Constitución sin restringir su contenido. -/
def aplicacionDirectaConstitucionArt141 (restringeOMenoscabaContenidoCRE : Bool) : Bool :=
  !restringeOMenoscabaContenidoCRE

/-- Art. 142 LOGJCC: consulta de norma en control concreto — suspensión del proceso y resolución
    en máximo `45` días; reanudación si vence plazo; no cómputo para prescripción. -/
def plazoConsultaNormaDiasArt142 : Dias := ⟨45⟩

def debeSuspenderPorConsultaArt142
    (dudaRazonableYMotivada normaYaResueltaEnSentencia : Bool) : Bool :=
  dudaRazonableYMotivada && !normaYaResueltaEnSentencia

def debeReanudarProcesoTrasConsultaArt142
    (resolvioCC : Bool) (diasDesdeRemision : Dias) : Bool :=
  resolvioCC || decide (diasDesdeRemision.valor > plazoConsultaNormaDiasArt142.valor)

def tiempoSuspensionComputaPrescripcionArt142 (_enSuspensionConsulta : Bool) : Bool :=
  false

/-- Art. 143 LOGJCC: efectos erga omnes si resuelve compatibilidad de disposición, o inter partes
    y casos análogos si resuelve constitucionalidad de aplicación. -/
def tieneEfectoErgaOmnesControlConcretoArt143 (pronunciaSobreDisposicionJuridica : Bool) : Bool :=
  pronunciaSobreDisposicionJuridica

/-- Art. 145 LOGJCC: procedencia de conflictos de competencias no atribuidos a otro órgano. -/
def procedeConflictoCompetenciasArt145
    (entreOrganosOFuncionesCRE solucionAtribuidaAOtroOrgano : Bool) : Bool :=
  entreOrganosOFuncionesCRE && !solucionAtribuidaAOtroOrgano

/-- Art. 146 LOGJCC: conflictos positivos — requerimiento previo y negativa o silencio por `15` días. -/
def plazoSilencioConflictoPositivoDiasArt146 : Dias := ⟨15⟩

def conflictoPositivoHabilitadoArt146
    (requerimientoPrevioEscrito seNegoOguardoSilencio : Bool) (diasSilencio : Dias) : Bool :=
  requerimientoPrevioEscrito &&
  (seNegoOguardoSilencio && decide (diasSilencio.valor ≥ plazoSilencioConflictoPositivoDiasArt146.valor))

/-- Art. 147 LOGJCC: cualquier persona, órgano o función puede plantear conflicto negativo. -/
def legitimacionConflictoNegativoArt147 (esPersonaOrganoOFuncion : Bool) : Bool :=
  esPersonaOrganoOFuncion

/-- Art. 148 LOGJCC: dictamen de juicio político presidencial — proyecto en `3` días, convocatoria
    al Pleno en `24` horas, emisión de dictamen en `48` horas, mayoría de `2/3` del Pleno. -/
def plazoProyectoJuicioPoliticoDiasArt148 : Dias := ⟨3⟩
def plazoConvocatoriaPlenoJP_HorasArt148 : Horas := ⟨24⟩
def plazoDictamenJP_HorasArt148 : Horas := ⟨48⟩

def dictamenJuicioPoliticoValidoArt148
    (diasProyecto : Dias) (horasConvocatoria horasDictamen : Horas)
    (votosFavor totalIntegrantes : Nat) : Bool :=
  decide (diasProyecto.valor ≤ plazoProyectoJuicioPoliticoDiasArt148.valor) &&
  decide (horasConvocatoria.valor ≤ plazoConvocatoriaPlenoJP_HorasArt148.valor) &&
  decide (horasDictamen.valor ≤ plazoDictamenJP_HorasArt148.valor) &&
  cumpleDosTercerasPartesPleno votosFavor totalIntegrantes

/-- Art. 149 LOGJCC: dictamen para destitución presidencial por arrogación — proyecto en `24` horas
    y voto de `2/3` partes del Pleno. -/
def plazoProyectoDestitucionHorasArt149 : Horas := ⟨24⟩

def dictamenDestitucionValidoArt149
    (certificacionSecretariaAN : Bool) (horasProyecto : Horas) (votosFavor totalIntegrantes : Nat) : Bool :=
  certificacionSecretariaAN &&
  decide (horasProyecto.valor ≤ plazoProyectoDestitucionHorasArt149.valor) &&
  cumpleDosTercerasPartesPleno votosFavor totalIntegrantes

/-- Art. 150 LOGJCC: comprobación de abandono del cargo — convocatoria en `24` horas, dictamen
    en `24` horas y mayoría de al menos `2/3` del Pleno. -/
def plazoConvocatoriaAbandonoHorasArt150 : Horas := ⟨24⟩
def plazoDictamenAbandonoHorasArt150 : Horas := ⟨24⟩

def dictamenAbandonoCargoValidoArt150
    (horasConvocatoria horasDictamen : Horas) (votosFavor totalIntegrantes : Nat) : Bool :=
  decide (horasConvocatoria.valor ≤ plazoConvocatoriaAbandonoHorasArt150.valor) &&
  decide (horasDictamen.valor ≤ plazoDictamenAbandonoHorasArt150.valor) &&
  cumpleDosTercerasPartesPleno votosFavor totalIntegrantes

/-- Art. 151 LOGJCC: decreto de disolución de la Asamblea Nacional por arrogación de funciones
    requiere entrega previa a publicación en RO y voto de `2/3` partes del Pleno. -/
def dictamenDisolucionAN_ValidoArt151
    (entregadoAntesDePublicacionRO singularizaActosYExplica : Bool)
    (votosFavor totalIntegrantes : Nat) : Bool :=
  entregadoAntesDePublicacionRO && singularizaActosYExplica &&
  cumpleDosTercerasPartesPleno votosFavor totalIntegrantes

/-- Art. 152 LOGJCC: informe de ponente en disolución de AN dentro de `24` horas y `2/3` del Pleno. -/
def plazoInformeDisolucionHorasArt152 : Horas := ⟨24⟩

def informeDisolucionEnPlazoArt152
    (horasInforme : Horas) (votosFavor totalIntegrantes : Nat) : Bool :=
  decide (horasInforme.valor ≤ plazoInformeDisolucionHorasArt152.valor) &&
  cumpleDosTercerasPartesPleno votosFavor totalIntegrantes

/-- Art. 153 LOGJCC: solo con dictamen favorable de constitucionalidad continúa el proceso;
    la CC no se pronuncia sobre prueba de infracciones ni responsabilidad. -/
def puedeContinuarProcesoTrasDictamenArt153 (dictamenPronunciaConstitucionalidad : Bool) : Bool :=
  dictamenPronunciaConstitucionalidad

def competenteCC_ValorarPruebaResponsabilidadArt153 (_esJuicioODisolucion : Bool) : Bool :=
  false

/-- Art. 154 LOGJCC: acción de interpretación restringida a parte orgánica de la CRE y ausencia de ley. -/
def procedeAccionInterpretacionArt154 (esParteOrganicaCRE existeLeyQueDesarrolla : Bool) : Bool :=
  esParteOrganicaCRE && !existeLeyQueDesarrolla

/-- Art. 155 LOGJCC: legitimación para interpretación constitucional, incluyendo respaldo ciudadano
    del `0.25 %` (`25` puntos base) del registro electoral nacional. -/
def respaldoCiudadanoInterpretacionBpsArt155 : PuntosBase := ⟨25⟩

def legitimadoInterpretacionValidoArt155
    (sujeto : LegitimadoInterpretacionArt155) (acuerdoPlenoAN : Bool)
    (firmasRespaldo padronElectoral : Nat) : Bool :=
  match sujeto with
  | .presidenciaRepublica => true
  | .asambleaNacionalPorPleno => acuerdoPlenoAN
  | .funcionTransparenciaRector => true
  | .funcionElectoralRector => true
  | .funcionJudicialRector => true
  | .ciudadaniaConRespaldoPadron =>
      padronElectoral > 0 &&
      firmasRespaldo ≥ aplicarPuntosBase padronElectoral respaldoCiudadanoInterpretacionBpsArt155

/-- Art. 156 LOGJCC: 5 requisitos obligatorios de la solicitud de interpretación constitucional. -/
def solicitudInterpretacionCompletaArt156
    (idYAcreditacion transcripcionNormas razonesInterpretacion opinionAlcance casillero : Bool) : Bool :=
  idYAcreditacion && transcripcionNormas && razonesInterpretacion && opinionAlcance && casillero

/-- Art. 158 LOGJCC: el dictamen interpretativo fija una regla clara fundamentada en métodos hermenéuticos. -/
def dictamenInterpretativoValidoArt158 (fijaReglaClara fundamentadoEnMetodosHermeneuticos : Bool) : Bool :=
  fijaReglaClara && fundamentadoEnMetodosHermeneuticos

/-- Art. 159 LOGJCC: carácter vinculante general desde publicación en el Registro Oficial. -/
def dictamenInterpretativoVinculanteArt159 (publicadoEnRegistroOficial : Bool) : Bool :=
  publicadoEnRegistroOficial

/-- Art. 160 LOGJCC: mayoría calificada de `7` votos para promulgar dictamen interpretativo o
    para apartarse justificadamente de una regla interpretativa fijada. -/
def votosMayoriaInterpretacionArt160 : Nat := 7

def aprobacionOApartamientoInterpretacionValidoArt160
    (votosFavor : Nat) (esApartamiento justificadoConMetodos : Bool) : Bool :=
  decide (votosFavor ≥ votosMayoriaInterpretacionArt160) &&
  (!esApartamiento || justificadoConMetodos)

/-- Art. 161 LOGJCC: prohibición de usar dictamen interpretativo para ejercer facultades con
    procedimiento determinado (control abstracto, garantías, conflictos, AEP, etc.). -/
def permitidoEnDictamenInterpretacionArt161 (invadeCompetenciaConProcedimientoPropio : Bool) : Bool :=
  !invadeCompetenciaConProcedimientoPropio

/-- Art. 162 LOGJCC: cumplimiento inmediato de sentencias y dictámenes pese a aclaración/ampliación. -/
def ejecutableInmediatamenteArt162 (esSentenciaODictamenConstitucional : Bool) : Bool :=
  esSentenciaODictamenConstitucional

/-- Art. 163 LOGJCC: acción por incumplimiento subsidiaria (sentencias ordinarias) o directa (CC). -/
def viaAccionIncumplimientoValidaArt163
    (esSentenciaCC inejecucionODefectuosa presentadaDirectamenteAnteCC : Bool) : Bool :=
  inejecucionODefectuosa && (!esSentenciaCC || presentadaDirectamenteAnteCC)

/-- Art. 164 LOGJCC: remisión del expediente e informe por el juez en `5` días desde solicitud;
    solicitud directa del afectado ante CC dentro de los `10` días siguientes si el juez incumple. -/
def plazoRemisionInformeIncumplimientoDiasArt164 : Dias := ⟨5⟩
def plazoSolicitudDirectaCC_DiasArt164 : Dias := ⟨10⟩

def tramiteIncumplimientoSentenciaEnPlazoArt164
    (juezRemitio : Bool) (diasRemisionJuez diasSolicitudDirectaAfectado : Dias) : Bool :=
  if juezRemitio then decide (diasRemisionJuez.valor ≤ plazoRemisionInformeIncumplimientoDiasArt164.valor)
  else decide (diasSolicitudDirectaAfectado.valor ≤ plazoSolicitudDirectaCC_DiasArt164.valor)

/-- Art. 165 LOGJCC: ejercicio pleno de facultades de ejecución para lograr reparación integral. -/
def facultadEjecucionIntegralCC_Art165 (orientadaAEjecucionYReparacion : Bool) : Bool :=
  orientadaAEjecucionYReparacion

/-- Art. 167 LOGJCC: competencia de primera instancia de juezas y jueces constitucionales especializados. -/
def competenciaPrimeraInstanciaEspecializadaArt167 (esAP_HC_HD_Acceso_MC_OControlConcreto : Bool) : Bool :=
  esAP_HC_HD_Acceso_MC_OControlConcreto

/-- Art. 168 LOGJCC: competencia de Cortes Provinciales (apelaciones AP/HD/Acceso, HC y control concreto). -/
def competenciaCorteProvincialArt168 (esApelacionAP_HD_Acceso_HCOControlConcreto : Bool) : Bool :=
  esApelacionAP_HD_Acceso_HCOControlConcreto

/-- Art. 169 LOGJCC: competencia de Corte Nacional de Justicia y su Presidente (HC y control concreto). -/
def competenciaCNJ_Art169 (esHabeasCorpusOControlConcreto : Bool) : Bool :=
  esHabeasCorpusOControlConcreto

/-- Art. 171 LOGJCC: integración de la CC por `9` miembros, período de `9` años sin reelección
    inmediata y renovación por tercios cada `3` años. -/
def miembrosCC_Art171 : Nat := 9
def periodoJuezCC_AniosArt171 : Anios := ⟨9⟩
def renovacionTerciosAniosArt171 : Anios := ⟨3⟩

def integracionYPeriodoCC_ValidoArt171
    (numMiembros : Nat) (periodoAnios periodicidadRenovacion : Anios) (reeleccionInmediata : Bool) : Bool :=
  decide (numMiembros == miembrosCC_Art171) &&
  decide (periodoAnios.valor == periodoJuezCC_AniosArt171.valor) &&
  decide (periodicidadRenovacion.valor == renovacionTerciosAniosArt171.valor) &&
  !reeleccionInmediata

/-- Art. 172 LOGJCC: requisitos para jueza o juez de la CC (`10` años mínimos de ejercicio profesional). -/
def aniosMinEjercicioJuezCC_Art172 : Anios := ⟨10⟩

def elegibleJuezCC_Art172
    (ecuatorianoEnDerechosPoliticos tituloTercerNivelDerecho : Bool)
    (aniosEjercicio : Anios) (probidadYEtica : Bool) : Bool :=
  ecuatorianoEnDerechosPoliticos && tituloTercerNivelDerecho &&
  decide (aniosEjercicio.valor ≥ aniosMinEjercicioJuezCC_Art172.valor) &&
  probidadYEtica

/-- Art. 173 LOGJCC: 8 causales de inhabilidad (`10` años de directiva partidista previa,
    `4`to grado consanguinidad, `2`do grado afinidad, mora alimentaria, contratos estatales, etc.). -/
def aniosAntiguedadPartidistaInhabilArt173 : Anios := ⟨10⟩
def maxGradoConsangInhabilCC_Art173 : Nat := 4
def maxGradoAfinidadInhabilCC_Art173 : Nat := 2

def incurreInhabilidadJuezCC_Art173
    (aniosDesdeDirectivaPartidista : Anios) (fueDirectivoPartidista contratoEstatal moraAlimentos
     ffaaOPoliciaActivo suspendidoProfesion gobiernoDeFacto impedimentoServicioCivil
     conyugeOConviviente : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  let directivaReciente :=
    fueDirectivoPartidista &&
    decide (aniosDesdeDirectivaPartidista.valor ≤ aniosAntiguedadPartidistaInhabilArt173.valor)
  let consang := gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsangInhabilCC_Art173
  let afin := gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinidadInhabilCC_Art173
  directivaReciente || contratoEstatal || moraAlimentos || ffaaOPoliciaActivo ||
  suspendidoProfesion || gobiernoDeFacto || impedimentoServicioCivil ||
  conyugeOConviviente || consang || afin

/-- Art. 174 LOGJCC: dedicación exclusiva (excepto docencia fuera de horario) y término de `10` días
    para cesar en cargo o actividad incompatible antes de posesión. -/
def plazoCesacionIncompatibilidadDiasArt174 : Dias := ⟨10⟩

def dedicacionExclusivaJuezCC_ValidaArt174
    (otroCargoOProfesion docenciaFueraHorario defiendeOAsesora : Bool)
    (cesaIncompatibilidad : Bool) (diasCesacionDesdeDesignacion : Dias) : Bool :=
  !defiendeOAsesora &&
  (!otroCargoOProfesion || docenciaFueraHorario ||
   (cesaIncompatibilidad && decide (diasCesacionDesdeDesignacion.valor ≤ plazoCesacionIncompatibilidadDiasArt174.valor)))

/-- Art. 175 LOGJCC: causales de excusa obligatoria (`4`to consanguinidad, `2`do afinidad,
    litigio pendiente o dentro de `2` años precedentes, denuncia penal en `1`er grado consanguinidad,
    con excepción de acreencia/deuda frente a sector público, sistema financiero o S.A.). -/
def maxGradoConsangExcusaArt175 : Nat := 4
def maxGradoAfinExcusaArt175 : Nat := 2
def ventanaLitigioPrevioAniosArt175 : Anios := ⟨2⟩
def gradoConsangDenunciaPenalArt175 : Nat := 1

def causalExcusaObligatoriaArt175
    (gradoConsangParteOInteres gradoAfinParteOInteres : Nat)
    (acreedorDeudorGarante esEntidadPublicaFinancieraOSA : Bool)
    (litigioPrevio : Bool) (aniosDesdeLitigio : Anios)
    (denunciaPenal : Bool) (gradoConsangDenuncia : Nat) : Bool :=
  let parentesco :=
    (gradoConsangParteOInteres ≥ 1 && gradoConsangParteOInteres ≤ maxGradoConsangExcusaArt175) ||
    (gradoAfinParteOInteres ≥ 1 && gradoAfinParteOInteres ≤ maxGradoAfinExcusaArt175)
  let deudaInhabilitante := acreedorDeudorGarante && !esEntidadPublicaFinancieraOSA
  let litigioReciente := litigioPrevio && decide (aniosDesdeLitigio.valor ≤ ventanaLitigioPrevioAniosArt175.valor)
  let denuncia :=
    denunciaPenal && decide (gradoConsangDenuncia ≤ gradoConsangDenunciaPenalArt175)
  parentesco || deudaInhabilitante || litigioReciente || denuncia

/-- Art. 176 LOGJCC: resolución definitiva de excusa obligatoria / recusación en el término de `3` días. -/
def plazoResolucionRecusacionDiasArt176 : Dias := ⟨3⟩

def resolucionRecusacionEnTerminoArt176
    (esPresidenteCC resueltoPorPleno resueltoPorPresidente : Bool) (diasResolucion : Dias) : Bool :=
  (if esPresidenteCC then resueltoPorPleno else resueltoPorPresidente) &&
  decide (diasResolucion.valor ≤ plazoResolucionRecusacionDiasArt176.valor)

/-- Art. 179 LOGJCC: Comisión Calificadora — solicitud con `6` meses de antelación, designación
    en `10` días, `2` integrantes por cada una de las 3 funciones, posesión en `5` días. -/
def antelacionSolicitudComisionMesesArt179 : Meses := ⟨6⟩
def plazoDesignacionComisionDiasArt179 : Dias := ⟨10⟩
def miembrosPorFuncionComisionArt179 : Nat := 2
def plazoPosesionComisionDiasArt179 : Dias := ⟨5⟩

def integracionComisionCalificadoraValidaArt179
    (mesesAntelacion : Meses) (diasDesignacion diasPosesion : Dias)
    (nombradosLegislativa nombradosEjecutiva nombradosTransparencia : Nat) : Bool :=
  decide (mesesAntelacion.valor ≥ antelacionSolicitudComisionMesesArt179.valor) &&
  decide (diasDesignacion.valor ≤ plazoDesignacionComisionDiasArt179.valor) &&
  decide (diasPosesion.valor ≤ plazoPosesionComisionDiasArt179.valor) &&
  decide (nombradosLegislativa == miembrosPorFuncionComisionArt179) &&
  decide (nombradosEjecutiva == miembrosPorFuncionComisionArt179) &&
  decide (nombradosTransparencia == miembrosPorFuncionComisionArt179)

/-- Art. 180 LOGJCC: veedurías en `5` días, `9` candidatos alternados por cada función y `3` días
    para reemplazar a quienes no cumplan requisitos. -/
def plazoInscripcionVeeduriasDiasArt180 : Dias := ⟨5⟩
def candidatosPorFuncionArt180 : Nat := 9
def plazoReemplazoCandidatoDiasArt180 : Dias := ⟨3⟩

def etapaConvocatoriaCC_ValidaArt180
    (diasVeeduria diasReemplazo : Dias)
    (candLegislativa candEjecutiva candTransparencia : Nat) : Bool :=
  decide (diasVeeduria.valor ≤ plazoInscripcionVeeduriasDiasArt180.valor) &&
  decide (diasReemplazo.valor ≤ plazoReemplazoCandidatoDiasArt180.valor) &&
  decide (candLegislativa == candidatosPorFuncionArt180) &&
  decide (candEjecutiva == candidatosPorFuncionArt180) &&
  decide (candTransparencia == candidatosPorFuncionArt180)

/-- Art. 181 LOGJCC: concurso de méritos (tope `30 %` = `3000` bps) y oposición; inicio en máximo
    `20` días desde publicación de lista y evaluación dentro de `30` días. -/
def maxPorcentajeMeritosBpsArt181 : PuntosBase := ⟨3000⟩
def plazoInicioConcursoDiasArt181 : Dias := ⟨20⟩
def plazoEvaluacionConcursoDiasArt181 : Dias := ⟨30⟩

def concursoMeritosYPlazosValidoArt181
    (puntajeTotalBase10000 puntajeMeritos : Nat) (diasInicio diasEvaluacion : Dias) : Bool :=
  puntajeTotalBase10000 > 0 &&
  decide (puntajeMeritos ≤ aplicarPuntosBase puntajeTotalBase10000 maxPorcentajeMeritosBpsArt181) &&
  decide (diasInicio.valor ≤ plazoInicioConcursoDiasArt181.valor) &&
  decide (diasEvaluacion.valor ≤ plazoEvaluacionConcursoDiasArt181.valor)

/-- Art. 182 LOGJCC: `15` días hábiles para impugnaciones ciudadanas y `15` días para audiencias públicas. -/
def plazoImpugnacionCiudadanaDiasArt182 : Dias := ⟨15⟩
def plazoAudienciasImpugnacionDiasArt182 : Dias := ⟨15⟩

def etapaImpugnacionValidaArt182 (diasImpugnacion diasAudiencias : Dias) : Bool :=
  decide (diasImpugnacion.valor ≤ plazoImpugnacionCiudadanaDiasArt182.valor) &&
  decide (diasAudiencias.valor ≤ plazoAudienciasImpugnacionDiasArt182.valor)

/-- Art. 183 LOGJCC: comparecencia oral en `5` días desde publicación, máximo `3` examinados por
    día y designación de los `3` puntajes más altos. -/
def plazoComparecenciaOralDiasArt183 : Dias := ⟨5⟩
def maxExaminadosPorDiaArt183 : Nat := 3
def juecesDesignadosPorTercioArt183 : Nat := 3

def comparecenciaYDesignacionValidaArt183
    (diasComparecencia : Dias) (examinadosPorDia designados : Nat) : Bool :=
  decide (diasComparecencia.valor ≤ plazoComparecenciaOralDiasArt183.valor) &&
  decide (examinadosPorDia ≥ 1 && examinadosPorDia ≤ maxExaminadosPorDiaArt183) &&
  decide (designados == juecesDesignadosPorTercioArt183)

/-- Art. 184 LOGJCC: reemplazos del listado de elegibles (sorteo en falta temporal, estricto orden
    de puntaje en falta definitiva; prohibición durante participación en nuevo concurso). -/
def reemplazoJuezCC_ValidoArt184
    (participandoEnNuevoConcurso esFaltaDefinitiva porOrdenDePuntaje porSorteo : Bool) : Bool :=
  !participandoEnNuevoConcurso &&
  (if esFaltaDefinitiva then porOrdenDePuntaje else porSorteo)

/-- Art. 185 LOGJCC: causales de cesación del cargo resueltas por el Pleno con `2/3` partes. -/
def cesacionJuezCC_ValidaArt185
    (concurreCausalTaxativa : Bool) (votosFavor totalIntegrantes : Nat) : Bool :=
  concurreCausalTaxativa && cumpleDosTercerasPartesPleno votosFavor totalIntegrantes

/-- Art. 186 LOGJCC: inmunidad frente a juicio político; procedimiento de destitución ante el Pleno
    (inicio `5` votos, audiencia solicitante `5` días, audiencia acusado `5` días, prueba `10` días,
    resolución `2/3` del Pleno con exclusión del acusado). -/
def votosInicioDestitucionArt186 : Nat := 5
def plazoAudienciaSolicitanteDestDiasArt186 : Dias := ⟨5⟩
def plazoAudienciaAcusadoDestDiasArt186 : Dias := ⟨5⟩
def plazoPruebaDestDiasArt186 : Dias := ⟨10⟩

def puedeSerSometidoAJuicioPoliticoJuezCC_Art186 (_cargoEnEjercicio : Bool) : Bool :=
  false

def procedimientoDestitucionJuezCC_ValidoArt186
    (excluidoAcusado : Bool) (votosInicio : Nat)
    (diasAudSolicitante diasAudAcusado diasPrueba : Dias)
    (votosFinales totalSinAcusado : Nat) : Bool :=
  excluidoAcusado &&
  decide (votosInicio ≥ votosInicioDestitucionArt186) &&
  decide (diasAudSolicitante.valor ≤ plazoAudienciaSolicitanteDestDiasArt186.valor) &&
  decide (diasAudAcusado.valor ≤ plazoAudienciaAcusadoDestDiasArt186.valor) &&
  decide (diasPrueba.valor ≤ plazoPruebaDestDiasArt186.valor) &&
  cumpleDosTercerasPartesPleno votosFinales totalSinAcusado

/-- Art. 187 LOGJCC: generación de precedente constitucional vinculante únicamente en ejercicio de
    atribuciones del artículo 436 CRE. -/
def producePrecedenteVinculanteArt187 (enEjercicioAtribucionesArt436CRE : Bool) : Bool :=
  enEjercicioAtribucionesArt436CRE

/-- Art. 190 LOGJCC: quórum deliberatorio de `5` jueces y decisorio de `5` votos (salvo destitución
    que requiere `2/3` partes del Pleno). -/
def quorumDeliberatorioPlenoArt190 : Nat := 5
def mayoriaOrdinariaPlenoArt190 : Nat := 5

def votacionPlenoCC_ValidaArt190
    (juecesPresentes votosAFavor totalIntegrantes : Nat) (esDestitucionJuez : Bool) : Bool :=
  decide (juecesPresentes ≥ quorumDeliberatorioPlenoArt190) &&
  (if esDestitucionJuez then cumpleDosTercerasPartesPleno votosAFavor totalIntegrantes
   else decide (votosAFavor ≥ mayoriaOrdinariaPlenoArt190))

/-- Art. 191 LOGJCC: elección de Presidencia y Vicepresidencia CC requiere al menos `5` votos. -/
def minVotosEleccionAutoridadesCC_Art191 : Nat := 5

def eleccionAutoridadesCC_ValidaArt191 (votosObtenidos : Nat) : Bool :=
  decide (votosObtenidos ≥ minVotosEleccionAutoridadesCC_Art191)

/-- Art. 192 LOGJCC: la Presidencia de la CC debe recaer en una de sus juezas o jueces. -/
def presidenciaCC_ElegibleArt192 (esJuezaOJuezCC : Bool) : Bool :=
  esJuezaOJuezCC

/-- Art. 195 LOGJCC: designación de ponente por sorteo, con facultad de asignar más de uno por complejidad. -/
def asignacionPonenteValidaArt195
    (designadoPorSorteo numeroPonentes : Nat) (complejidadAmeritaVarios : Bool) : Bool :=
  designadoPorSorteo == 1 &&
  (numeroPonentes == 1 || (numeroPonentes > 1 && complejidadAmeritaVarios))

/-- Art. 197 LOGJCC: Sala de Admisión integrada por `3` juezas o jueces rotativos mensualmente. -/
def integrantesSalaAdmisionArt197 : Nat := 3

def salaAdmisionValidaArt197 (numJueces : Nat) (rotacionMensual : Bool) : Bool :=
  decide (numJueces == integrantesSalaAdmisionArt197) && rotacionMensual

/-- Art. 198 LOGJCC: Sala de Selección integrada por `3` juezas o jueces rotativos mensualmente;
    decisiones discrecionales e irrecurribles. -/
def integrantesSalaSeleccionArt198 : Nat := 3

def salaSeleccionValidaArt198
    (numJueces : Nat) (rotacionMensual admiteRecurso : Bool) : Bool :=
  decide (numJueces == integrantesSalaSeleccionArt198) && rotacionMensual && !admiteRecurso

/-- Art. 199 LOGJCC: Salas de Revisión integradas cada una por `3` juezas o jueces designados para
    cada caso de manera rotativa y al azar. -/
def integrantesSalaRevisionArt199 : Nat := 3

def salaRevisionValidaArt199 (numJueces : Nat) (rotativaYAlAzar : Bool) : Bool :=
  decide (numJueces == integrantesSalaRevisionArt199) && rotativaYAlAzar

/-- Art. 200 LOGJCC: Secretaría General y Prosecretaría General son de libre nombramiento y remoción
    por el Pleno de la Corte Constitucional. -/
def nombramientoSecretarioGeneralValidoArt200 (nombradoPorPlenoCC : Bool) : Bool :=
  nombradoPorPlenoCC

/-- Art. 201 LOGJCC: selección del personal de apoyo por concurso de méritos y oposición (excepción
    de asesores ocasionales y Secretarios designados por el Pleno). -/
def ingresoPersonalApoyoCC_ValidoArt201
    (esAsesorOcasionalOSecretarioPleno ingresoPorConcursoMeritosYOposicion : Bool) : Bool :=
  esAsesorOcasionalOSecretarioPleno || ingresoPorConcursoMeritosYOposicion

/-- Disposición Transitoria Primera LOGJCC: acciones de Constitución 1998 pendientes siguen normativa
    adjetiva inicial armonizada con la Constitución de 2008. -/
def regimenTransitorioCausa1998_DT1 (pendienteBajoCRE1998 armonizadaConCRE2008 : Bool) : Bool :=
  !pendienteBajoCRE1998 || armonizadaConCRE2008

/-- Disposición Transitoria Segunda LOGJCC: reglas de transición RO 466 salvo términos más
    favorables de LOGJCC; control abstracto sin auto de admisión pasa a LOGJCC. -/
def aplicaReglasLOGJCC_TransicionDT2
    (tieneAutoAdmision tramiteLOGJCCMasFavorable : Bool) : Bool :=
  !tieneAutoAdmision || tramiteLOGJCCMasFavorable

/-- Disposición Transitoria Cuarta LOGJCC: validez y carácter definitivo de decisiones de CC de transición. -/
def decisionesCC_TransicionDefinitivasDT4 (expedidaPorCC_Transicion : Bool) : Bool :=
  expedidaPorCC_Transicion

/-- Disposición Transitoria Quinta LOGJCC: procedencia de AEP contra resoluciones posteriores a CRE 2008. -/
def procedeAEP_VigenciaCRE2008_DT5 (dictadaConPosterioridadCRE2008 : Bool) : Bool :=
  dictadaConPosterioridadCRE2008

/-- Disposición Transitoria Novena LOGJCC: renovación parcial mediante sorteos al `3`er y `6`to año. -/
def primerSorteoRenovacionAniosDT9 : Anios := ⟨3⟩
def segundoSorteoRenovacionAniosDT9 : Anios := ⟨6⟩

def renovacionEscalonadaValidaDT9 (anioPrimerSorteo anioSegundoSorteo : Anios) : Bool :=
  decide (anioPrimerSorteo.valor == primerSorteoRenovacionAniosDT9.valor) &&
  decide (anioSegundoSorteo.valor == segundoSorteoRenovacionAniosDT9.valor)

/-- Disposición Transitoria Undécima LOGJCC: plazo de `180` días para expedir reglamentos internos. -/
def plazoReglamentosInternosDiasDT11 : Dias := ⟨180⟩

def reglamentosInternosEnPlazoDT11 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentosInternosDiasDT11.valor)

/-- Disposición Transitoria Décimo Tercera LOGJCC: tratados ratificados antes de CRE sin
    pronunciamiento previo solo son demandables por vicios de fondo. -/
def demandaTratadoAnteriorCRE_DT13 (sinPronunciamientoPrevio soloViciosFondo : Bool) : Bool :=
  !sinPronunciamientoPrevio || soloViciosFondo

/-- Disposición Transitoria Décimo Cuarta LOGJCC: leyes anteriores a LOGJCC sin pronunciamiento
    previo solo son demandables por vicios de fondo. -/
def demandaLeyAnteriorLOGJCC_DT14 (sinPronunciamientoPrevio soloViciosFondo : Bool) : Bool :=
  !sinPronunciamientoPrevio || soloViciosFondo

/-- Disposición Transitoria Décimo Sexta LOGJCC: validez de resoluciones de transición anteriores. -/
def validezActosTransicionPreviosDT16 (resueltoAntesPromulgacionLOGJCC : Bool) : Bool :=
  resueltoAntesPromulgacionLOGJCC

/-- Disposición Transitoria Décimo Octava LOGJCC: vacatio legis de `1` año desde publicación en RO. -/
def plazoVacatioLegisReformaAniosDT18 : Anios := ⟨1⟩

def reformaVigenteDT18 (aniosDesdePublicacionRO : Anios) : Bool :=
  decide (aniosDesdePublicacionRO.valor ≥ plazoVacatioLegisReformaAniosDT18.valor)

/-- Disposición Transitoria Décimo Novena LOGJCC: plazo de `1` año para concurso de jueces
    especializados y continuidad de reglas/jueces anteriores en causas previas o en curso. -/
def plazoConcursoJuecesEspecializadosAniosDT19 : Anios := ⟨1⟩

def concursoYReglasTransitoriasDT19
    (aniosConcurso : Anios) (causaIniciadaAntesPosesion sigueReglasYJuecesAnteriores : Bool) : Bool :=
  decide (aniosConcurso.valor ≤ plazoConcursoJuecesEspecializadosAniosDT19.valor) &&
  (!causaIniciadaAntesPosesion || sigueReglasYJuecesAnteriores)

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque02 (116/116 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-106", categoria := .regla_determinista, resumen := "Causales y plazo de 30 días desde vigencia para demandar enmiendas, reformas y cambios constitucionales.", funcionesAsociadas := ["ModalidadReformaConstArt106", "plazoDemandaReformaConstDiasArt106", "demandaReformaConstProcedeArt106"] }
  , { unidadId := "art-107", categoria := .definicion, resumen := "Mecanismos de intervención de la Corte Constitucional sobre tratados internacionales.", funcionesAsociadas := ["MecanismoControlTratadoArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Alcance material, procedimental y legislativo del control de tratados internacionales.", funcionesAsociadas := ["alcanceControlTratadoValidoArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Dictamen de necesidad de aprobación legislativa previo a ratificación en término de 8 días.", funcionesAsociadas := ["plazoDictamenAprobacionTratadoDiasArt109", "dictamenNecesidadAprobacionEnTerminoArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Modalidades de control de tratados y plazos de 2 meses y 6 meses para impugnación.", funcionesAsociadas := ["plazoDemandaResolucionTratadoMesesArt110", "plazoDemandaTratadoSinAprobacionMesesArt110", "demandaTratadoEnPlazoArt110"] }
  , { unidadId := "art-111", categoria := .regla_derrotable, resumen := "Trámite automático previo de tratados: intervención en 10 días y resolución en 30 días con informe ficto.", funcionesAsociadas := ["plazoIntervencionTratadoDiasArt111", "plazoResolucionTratadoDiasArt111", "tramiteControlAutomaticoTratadoArt111"] }
  , { unidadId := "art-112", categoria := .regla_derrotable, resumen := "Efectos jurídicos de sentencias y dictámenes sobre tratados según conformidad o inconstitucionalidad.", funcionesAsociadas := ["ResultadoControlTratadoArt112", "efectoControlTratadoArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Control formal y material sobre leyes de origen parlamentario impugnadas.", funcionesAsociadas := ["procedeControlLeyParlamentariaArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Parámetros de control formal parlamentario: Constitución, LOFL, publicidad y unidad de materia.", funcionesAsociadas := ["controlFormalLeyParlamentariaArt114"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Requisitos del principio de publicidad en formación parlamentaria de las leyes.", funcionesAsociadas := ["cumplePublicidadParlamentariaArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Verificación de conexidad temática, teleológica o sistemática y correspondencia con el título.", funcionesAsociadas := ["cumpleUnidadMateriaArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Devolución por vicios subsanables de procedimiento con plazo no superior a 30 días.", funcionesAsociadas := ["plazoMaxSubsanacionLeyDiasArt117", "subsanacionVicioProcedimientoEnPlazoArt117"] }
  , { unidadId := "art-118", categoria := .no_operativa, resumen := "Remisión interna a los principios generales y métodos interpretativos para el control material.", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Control automático de estados de excepción y medidas derivadas sin suspensión de vigencia.", funcionesAsociadas := ["controlEstadoExcepcionNoSuspendeArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Cinco requisitos formales de la declaratoria de estado de excepción.", funcionesAsociadas := ["declaratoriaExcepcionFormalValidaArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Control material de declaratoria: ocurrencia real, causal taxativa y límites CRE.", funcionesAsociadas := ["declaratoriaExcepcionMaterialValidaArt121"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Control formal de medidas extraordinarias adoptadas en estado de excepción.", funcionesAsociadas := ["medidaExcepcionFormalValidaArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Siete requisitos materiales de necesidad, proporcionalidad y respeto a intangibles en excepción.", funcionesAsociadas := ["medidaExcepcionMaterialValidaArt123"] }
  , { unidadId := "art-124", categoria := .regla_derrotable, resumen := "Remisión del decreto de excepción dentro de 48 horas y conocimiento de oficio por omisión.", funcionesAsociadas := ["plazoRemisionExcepcionHorasArt124", "tramiteControlExcepcionArt124"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Subsistencia del control político y revocatoria de la Asamblea pese a declaratoria constitucional.", funcionesAsociadas := ["controlPoliticoExcepcionSubsisteArt125"] }
  , { unidadId := "art-126", categoria := .no_operativa, resumen := "Remisión al régimen general de control constitucional para iniciativa popular normativa.", funcionesAsociadas := [] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Control automático previo de convocatorias a consulta popular.", funcionesAsociadas := ["controlConsultaPopularArt127"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Procedencia del control abstracto contra omisiones normativas de deberes claros y concretos.", funcionesAsociadas := ["procedeControlOmisionNormativaArt128"] }
  , { unidadId := "art-129", categoria := .regla_derrotable, resumen := "Efectos de omisiones normativas absolutas y relativas en sede constitucional.", funcionesAsociadas := ["efectoOmisionNormativaArt129"] }
  , { unidadId := "art-130", categoria := .estandar_abierto { unidadId := "art-130", conceptoIndeterminado := "Postergación temporal de efectos de inconstitucionalidad ante omisión potencialmente dañosa", motivoAbstencion := "La apreciación de graves daños y la duración del diferimiento carecen de parámetro numérico fijo.", autoridadInterprete := "Pleno de la Corte Constitucional" }, resumen := "Estándar abierto sobre postergación de efectos cuando la inconstitucionalidad genere omisión.", funcionesAsociadas := [] }
  , { unidadId := "art-131", categoria := .regla_derrotable, resumen := "Trámite de objeciones presidenciales: envío en 10 días (o de oficio) y dictamen en 30 días.", funcionesAsociadas := ["plazoRemisionObjecionDiasArt131", "plazoDictamenObjecionDiasArt131", "tramiteObjecionPresidencialEnPlazoArt131"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Efectos de sentencia sobre objeción presidencial: promulgación, reformulación o archivo.", funcionesAsociadas := ["EfectoObjecionPresidencialArt132", "efectoObjecionPresidencialArt132"] }
  , { unidadId := "art-133", categoria := .definicion, resumen := "Mecanismos de control constitucional de Estatutos de Autonomía.", funcionesAsociadas := ["MecanismoControlEstatutoArt133"] }
  , { unidadId := "art-134", categoria := .regla_derrotable, resumen := "Plazo de 45 días para control previo de Estatutos de Autonomía con presunción de constitucionalidad.", funcionesAsociadas := ["plazoEstatutoAutonomiaDiasArt134", "controlEstatutoAutonomiaEnPlazoOPresuntoArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Acción de inconstitucionalidad contra actos normativos no parlamentarios y administrativos generales.", funcionesAsociadas := ["procedeControlActoGeneralArt135"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Competencia de la Corte Constitucional sobre todo acto normativo y administrativo general.", funcionesAsociadas := ["competenteCC_ActoGeneralArt136"] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Legitimación exclusiva de la persona directamente lesionada para pedir reparación por acto general.", funcionesAsociadas := ["legitimadoReparacionActoGeneralArt137"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Imprescriptibilidad de la acción de inconstitucionalidad contra actos generales.", funcionesAsociadas := ["accionActoGeneralEnTiempoArt138"] }
  , { unidadId := "art-139", categoria := .regla_derrotable, resumen := "Regla general de efectos hacia el futuro de la inconstitucionalidad de actos generales.", funcionesAsociadas := ["efectoFuturoPorReglaGeneralArt139"] }
  , { unidadId := "art-140", categoria := .no_operativa, resumen := "Remisión procedimental al Capítulo II del Título III.", funcionesAsociadas := [] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Finalidad del control concreto y aplicación directa e irrestricta de normas constitucionales.", funcionesAsociadas := ["aplicacionDirectaConstitucionArt141"] }
  , { unidadId := "art-142", categoria := .regla_derrotable, resumen := "Consulta de norma en 45 días, reanudación del proceso e imprescriptibilidad durante suspensión.", funcionesAsociadas := ["plazoConsultaNormaDiasArt142", "debeSuspenderPorConsultaArt142", "debeReanudarProcesoTrasConsultaArt142", "tiempoSuspensionComputaPrescripcionArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Efectos erga omnes o inter partes y para casos análogos en fallos de control concreto.", funcionesAsociadas := ["tieneEfectoErgaOmnesControlConcretoArt143"] }
  , { unidadId := "art-144", categoria := .definicion, resumen := "Catálogo de competencias especiales del Pleno de la Corte Constitucional.", funcionesAsociadas := ["CompetenciaEspecialPlenoArt144"] }
  , { unidadId := "art-145", categoria := .regla_derrotable, resumen := "Conflictos constitucionales de competencias positivos o negativos no atribuidos a otro órgano.", funcionesAsociadas := ["procedeConflictoCompetenciasArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Conflictos positivos: requerimiento previo y negativa o silencio por 15 días.", funcionesAsociadas := ["plazoSilencioConflictoPositivoDiasArt146", "conflictoPositivoHabilitadoArt146"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Legitimación universal para plantear conflictos negativos de competencias.", funcionesAsociadas := ["legitimacionConflictoNegativoArt147"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Dictamen de juicio político presidencial: proyecto 3d, convocatoria 24h, dictamen 48h y mayoría 2/3.", funcionesAsociadas := ["plazoProyectoJuicioPoliticoDiasArt148", "plazoConvocatoriaPlenoJP_HorasArt148", "plazoDictamenJP_HorasArt148", "dictamenJuicioPoliticoValidoArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Dictamen de destitución presidencial por arrogación: proyecto en 24h y mayoría de 2/3.", funcionesAsociadas := ["plazoProyectoDestitucionHorasArt149", "dictamenDestitucionValidoArt149"] }
  , { unidadId := "art-150", categoria := .regla_determinista, resumen := "Dictamen de abandono del cargo presidencial: convocatoria 24h, dictamen 24h y mayoría 2/3.", funcionesAsociadas := ["plazoConvocatoriaAbandonoHorasArt150", "plazoDictamenAbandonoHorasArt150", "dictamenAbandonoCargoValidoArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Decreto de disolución de Asamblea Nacional por arrogación: entrega previa y mayoría 2/3.", funcionesAsociadas := ["dictamenDisolucionAN_ValidoArt151"] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Informe de ponente en disolución de Asamblea Nacional en 24 horas y resolución 2/3.", funcionesAsociadas := ["plazoInformeDisolucionHorasArt152", "informeDisolucionEnPlazoArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Efecto vinculante del dictamen previo y prohibición de valorar prueba o responsabilidad.", funcionesAsociadas := ["puedeContinuarProcesoTrasDictamenArt153", "competenteCC_ValorarPruebaResponsabilidadArt153"] }
  , { unidadId := "art-154", categoria := .regla_derrotable, resumen := "Objeto de acción de interpretación: parte orgánica de la CRE en ausencia de desarrollo legal.", funcionesAsociadas := ["procedeAccionInterpretacionArt154"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Legitimados para acción de interpretación y respaldo ciudadano del 0.25 % (25 bps) del padrón.", funcionesAsociadas := ["LegitimadoInterpretacionArt155", "respaldoCiudadanoInterpretacionBpsArt155", "legitimadoInterpretacionValidoArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Requisitos formales de la solicitud de interpretación constitucional.", funcionesAsociadas := ["solicitudInterpretacionCompletaArt156"] }
  , { unidadId := "art-157", categoria := .no_operativa, resumen := "Remisión al trámite general del control abstracto de constitucionalidad.", funcionesAsociadas := [] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Regla resolutiva clara y fundamentación hermenéutica del dictamen interpretativo.", funcionesAsociadas := ["dictamenInterpretativoValidoArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Eficacia vinculante general del dictamen interpretativo desde su publicación en el RO.", funcionesAsociadas := ["dictamenInterpretativoVinculanteArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Mayoría agravada de 7 votos para promulgar o apartarse justificadamente de dictamen interpretativo.", funcionesAsociadas := ["votosMayoriaInterpretacionArt160", "aprobacionOApartamientoInterpretacionValidoArt160"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Prohibición absoluta de usar dictamen interpretativo para sustituir procedimientos propios.", funcionesAsociadas := ["permitidoEnDictamenInterpretacionArt161"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Cumplimiento inmediato de sentencias y dictámenes sin perjuicio de recursos horizontales.", funcionesAsociadas := ["ejecutableInmediatamenteArt162"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Ejecución judicial ordinaria y vía subsidiaria o directa ante CC en incumplimiento.", funcionesAsociadas := ["viaAccionIncumplimientoValidaArt163"] }
  , { unidadId := "art-164", categoria := .regla_mixta, resumen := "Trámite de acción de incumplimiento de sentencias: informe en 5 días y solicitud directa en 10 días.", funcionesAsociadas := ["plazoRemisionInformeIncumplimientoDiasArt164", "plazoSolicitudDirectaCC_DiasArt164", "tramiteIncumplimientoSentenciaEnPlazoArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Facultades coercitivas y de ejecución integral de la CC en acciones de incumplimiento.", funcionesAsociadas := ["facultadEjecucionIntegralCC_Art165"] }
  , { unidadId := "art-166", categoria := .definicion, resumen := "Integración orgánica de la administración de justicia constitucional.", funcionesAsociadas := ["OrganoJusticiaConstitucionalArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Competencia de primera instancia de juezas y jueces constitucionales especializados.", funcionesAsociadas := ["competenciaPrimeraInstanciaEspecializadaArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Competencia de apelación, hábeas corpus y control concreto de Cortes Provinciales.", funcionesAsociadas := ["competenciaCorteProvincialArt168"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Competencia de la Corte Nacional de Justicia y su Presidencia en hábeas corpus y control concreto.", funcionesAsociadas := ["competenciaCNJ_Art169"] }
  , { unidadId := "art-170", categoria := .no_operativa, resumen := "Norma orgánica declarativa de naturaleza, autonomía, jurisdicción nacional y sede en Quito de la CC.", funcionesAsociadas := [] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Integración de 9 miembros por 9 años sin reelección inmediata y renovación por tercios cada 3 años.", funcionesAsociadas := ["miembrosCC_Art171", "periodoJuezCC_AniosArt171", "renovacionTerciosAniosArt171", "integracionYPeriodoCC_ValidoArt171"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Requisitos para jueza o juez de la CC incluyendo mínimo 10 años de ejercicio.", funcionesAsociadas := ["aniosMinEjercicioJuezCC_Art172", "elegibleJuezCC_Art172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Inhabilidades para jueza o juez CC: 10 años partidismo, 4to consanguinidad y 2do afinidad.", funcionesAsociadas := ["aniosAntiguedadPartidistaInhabilArt173", "maxGradoConsangInhabilCC_Art173", "maxGradoAfinidadInhabilCC_Art173", "incurreInhabilidadJuezCC_Art173"] }
  , { unidadId := "art-174", categoria := .regla_derrotable, resumen := "Dedicación exclusiva salvo docencia fuera de horario y término de 10 días para cesar incompatibilidad.", funcionesAsociadas := ["plazoCesacionIncompatibilidadDiasArt174", "dedicacionExclusivaJuezCC_ValidaArt174"] }
  , { unidadId := "art-175", categoria := .regla_derrotable, resumen := "Causales de excusa obligatoria: 4to/2do grado, 2 años de litigio y 1er grado denuncia penal.", funcionesAsociadas := ["maxGradoConsangExcusaArt175", "maxGradoAfinExcusaArt175", "ventanaLitigioPrevioAniosArt175", "gradoConsangDenunciaPenalArt175", "causalExcusaObligatoriaArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Trámite de excusa obligatoria y recusación resuelto en 3 días.", funcionesAsociadas := ["plazoResolucionRecusacionDiasArt176", "resolucionRecusacionEnTerminoArt176"] }
  , { unidadId := "art-177", categoria := .no_operativa, resumen := "Principios generales y publicidad de deliberaciones en selección de juezas y jueces.", funcionesAsociadas := [] }
  , { unidadId := "art-178", categoria := .definicion, resumen := "Fases del proceso de selección y designación de juezas y jueces de la Corte Constitucional.", funcionesAsociadas := ["FaseSeleccionCC_Art178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Comisión Calificadora: solicitud 6m antes, designación 10d, 2 por función y posesión 5d.", funcionesAsociadas := ["antelacionSolicitudComisionMesesArt179", "plazoDesignacionComisionDiasArt179", "miembrosPorFuncionComisionArt179", "plazoPosesionComisionDiasArt179", "integracionComisionCalificadoraValidaArt179"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Convocatoria: veedurías 5d, 9 candidatos por función y reemplazo en 3 días.", funcionesAsociadas := ["plazoInscripcionVeeduriasDiasArt180", "candidatosPorFuncionArt180", "plazoReemplazoCandidatoDiasArt180", "etapaConvocatoriaCC_ValidaArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Concurso público: méritos hasta 30 %, inicio en 20 días y evaluación en 30 días.", funcionesAsociadas := ["maxPorcentajeMeritosBpsArt181", "plazoInicioConcursoDiasArt181", "plazoEvaluacionConcursoDiasArt181", "concursoMeritosYPlazosValidoArt181"] }
  , { unidadId := "art-182", categoria := .regla_determinista, resumen := "Impugnación ciudadana en 15 días hábiles y audiencias públicas por 15 días.", funcionesAsociadas := ["plazoImpugnacionCiudadanaDiasArt182", "plazoAudienciasImpugnacionDiasArt182", "etapaImpugnacionValidaArt182"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Comparecencia oral en 5 días, máximo 3 examinados diarios y designación de 3 más altos.", funcionesAsociadas := ["plazoComparecenciaOralDiasArt183", "maxExaminadosPorDiaArt183", "juecesDesignadosPorTercioArt183", "comparecenciaYDesignacionValidaArt183"] }
  , { unidadId := "art-184", categoria := .regla_determinista, resumen := "Listado de elegibles y reglas de reemplazo por sorteo o puntaje.", funcionesAsociadas := ["reemplazoJuezCC_ValidoArt184"] }
  , { unidadId := "art-185", categoria := .regla_determinista, resumen := "Causales de cesación y vacancia del cargo resueltas por 2/3 del Pleno.", funcionesAsociadas := ["cesacionJuezCC_ValidaArt185"] }
  , { unidadId := "art-186", categoria := .regla_derrotable, resumen := "Inmunidad de juicio político y procedimiento de destitución ante el Pleno (5v, 5d, 5d, 10d, 2/3).", funcionesAsociadas := ["votosInicioDestitucionArt186", "plazoAudienciaSolicitanteDestDiasArt186", "plazoAudienciaAcusadoDestDiasArt186", "plazoPruebaDestDiasArt186", "puedeSerSometidoAJuicioPoliticoJuezCC_Art186", "procedimientoDestitucionJuezCC_ValidoArt186"] }
  , { unidadId := "art-187", categoria := .regla_determinista, resumen := "Producción de precedente obligatorio únicamente en atribuciones del Art. 436 CRE.", funcionesAsociadas := ["producePrecedenteVinculanteArt187"] }
  , { unidadId := "art-188", categoria := .definicion, resumen := "Estructura orgánica interna de la Corte Constitucional.", funcionesAsociadas := ["OrganoInternoCC_Art188"] }
  , { unidadId := "art-189", categoria := .no_operativa, resumen := "Conformación, presidencia y secretaría del Pleno de la Corte Constitucional.", funcionesAsociadas := [] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Quórum deliberatorio de 5 jueces y mayoría de 5 votos (salvo 2/3 en destitución).", funcionesAsociadas := ["quorumDeliberatorioPlenoArt190", "mayoriaOrdinariaPlenoArt190", "votacionPlenoCC_ValidaArt190"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Atribuciones del Pleno y elección de Presidencia y Vicepresidencia con al menos 5 votos.", funcionesAsociadas := ["minVotosEleccionAutoridadesCC_Art191", "eleccionAutoridadesCC_ValidaArt191"] }
  , { unidadId := "art-192", categoria := .regla_determinista, resumen := "Condición de jueza o juez CC para ejercer la Presidencia de la Corte Constitucional.", funcionesAsociadas := ["presidenciaCC_ElegibleArt192"] }
  , { unidadId := "art-193", categoria := .definicion, resumen := "Catálogo de atribuciones administrativas y representativas de la Presidencia de la CC.", funcionesAsociadas := ["AtribucionPresidenciaCC_Art193"] }
  , { unidadId := "art-194", categoria := .no_operativa, resumen := "Catálogo general de deberes y funciones de juezas y jueces de la Corte Constitucional.", funcionesAsociadas := [] }
  , { unidadId := "art-195", categoria := .regla_derrotable, resumen := "Designación de ponente por sorteo con posibilidad excepcional de co-ponentes por complejidad.", funcionesAsociadas := ["asignacionPonenteValidaArt195"] }
  , { unidadId := "art-196", categoria := .no_operativa, resumen := "Descripción organizativa de despachos de juezas y jueces constitucionales.", funcionesAsociadas := [] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Sala de Admisión integrada por 3 jueces con rotación mensual.", funcionesAsociadas := ["integrantesSalaAdmisionArt197", "salaAdmisionValidaArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Sala de Selección de 3 jueces rotativos mensualmente con decisiones irrecurribles.", funcionesAsociadas := ["integrantesSalaSeleccionArt198", "salaSeleccionValidaArt198"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Salas de Revisión de 3 jueces designados por cada caso de forma rotativa y al azar.", funcionesAsociadas := ["integrantesSalaRevisionArt199", "salaRevisionValidaArt199"] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Libre nombramiento y remoción de Secretaría General y Prosecretaría por el Pleno.", funcionesAsociadas := ["nombramientoSecretarioGeneralValidoArt200"] }
  , { unidadId := "art-201", categoria := .regla_derrotable, resumen := "Concurso de méritos y oposición para órganos de apoyo salvo asesores ocasionales y Secretarios.", funcionesAsociadas := ["ingresoPersonalApoyoCC_ValidoArt201"] }
  , { unidadId := "art-202", categoria := .no_operativa, resumen := "Norma orgánica institucional sobre el Centro de Estudios Constitucionales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Régimen adjetivo transitorio para acciones de la Constitución de 1998 pendientes.", funcionesAsociadas := ["regimenTransitorioCausa1998_DT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_derrotable, resumen := "Validez transitoria de Reglas RO 466 salvo mayor favorabilidad y causas sin admisión.", funcionesAsociadas := ["aplicaReglasLOGJCC_TransicionDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .no_operativa, resumen := "Continuidad orgánica transitoria de jueces de la Corte Constitucional de transición.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Validez y carácter definitivo de fallos de la Corte Constitucional de transición.", funcionesAsociadas := ["decisionesCC_TransicionDefinitivasDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Procedencia de AEP contra decisiones dictadas tras la vigencia de la Constitución de 2008.", funcionesAsociadas := ["procedeAEP_VigenciaCRE2008_DT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .no_operativa, resumen := "Mandato transitorio único de conformación inicial de Comisión Calificadora por CPCCS.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .no_operativa, resumen := "Mandato transitorio único de evaluación del personal tras conformación de la Corte.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .no_operativa, resumen := "Regla transitoria única de sorteo de causas pendientes al posesionarse nuevos jueces.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Regla de sorteos para renovación parcial al 3er año y al 6to año.", funcionesAsociadas := ["primerSorteoRenovacionAniosDT9", "segundoSorteoRenovacionAniosDT9", "renovacionEscalonadaValidaDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .no_operativa, resumen := "Transferencia patrimonial única de bienes del ex Tribunal Constitucional.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-undecima", categoria := .regla_determinista, resumen := "Plazo de 180 días desde vigencia de la ley para dictar reglamentos internos.", funcionesAsociadas := ["plazoReglamentosInternosDiasDT11", "reglamentosInternosEnPlazoDT11"] }
  , { unidadId := "disposicion-transitoria-decimo-segunda", categoria := .no_operativa, resumen := "Adscripción transitoria del Registro Oficial y Editora Nacional hasta empresa pública.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-tercera", categoria := .regla_determinista, resumen := "Impugnación exclusiva por vicios de fondo de tratados ratificados antes de CRE.", funcionesAsociadas := ["demandaTratadoAnteriorCRE_DT13"] }
  , { unidadId := "disposicion-transitoria-decimo-cuarta", categoria := .regla_determinista, resumen := "Impugnación exclusiva por vicios de fondo de leyes parlamentarias anteriores a LOGJCC.", funcionesAsociadas := ["demandaLeyAnteriorLOGJCC_DT14"] }
  , { unidadId := "disposicion-transitoria-decimo-quinta", categoria := .no_operativa, resumen := "Mandato transitorio único de remisión de estados de excepción vigentes al expedirse la ley.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-sexta", categoria := .regla_determinista, resumen := "Validez para casos previos de dictámenes y actos de la Corte de transición.", funcionesAsociadas := ["validezActosTransicionPreviosDT16"] }
  , { unidadId := "disposicion-transitoria-decimo-septima", categoria := .no_operativa, resumen := "Continuidad orgánica transitoria de jueces alternos hasta su reemplazo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-octava", categoria := .regla_determinista, resumen := "Vacatio legis de 1 año desde publicación en Registro Oficial para reformas legales.", funcionesAsociadas := ["plazoVacatioLegisReformaAniosDT18", "reformaVigenteDT18"] }
  , { unidadId := "disposicion-transitoria-decimo-novena", categoria := .regla_derrotable, resumen := "Concurso de jueces constitucionales especializados en 1 año y continuidad de competencia previa.", funcionesAsociadas := ["plazoConcursoJuecesEspecializadosAniosDT19", "concursoYReglasTransitoriasDT19"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_logjcc_b2_suspension_consulta_no_computa_prescripcion_art142 :
    ∀ (s : Bool), tiempoSuspensionComputaPrescripcionArt142 s = false := by
  intro s
  rfl

theorem thm_logjcc_b2_cc_no_valora_prueba_responsabilidad_art153 :
    ∀ (b : Bool), competenteCC_ValorarPruebaResponsabilidadArt153 b = false := by
  intro b
  rfl

theorem thm_logjcc_b2_juez_cc_inmune_juicio_politico_art186 :
    ∀ (e : Bool), puedeSerSometidoAJuicioPoliticoJuezCC_Art186 e = false := by
  intro e
  rfl

theorem thm_logjcc_b2_dictamen_interpretativo_exige_7_votos_art160 :
    ∀ (v : Nat) (ap just : Bool),
      v < 7 → aprobacionOApartamientoInterpretacionValidoArt160 v ap just = false := by
  intro v ap just hv
  unfold aprobacionOApartamientoInterpretacionValidoArt160 votosMayoriaInterpretacionArt160
  have hf : decide (v ≥ 7) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_logjcc_b2_reeleccion_inmediata_cc_prohibida_art171 :
    ∀ (n : Nat) (p r : Anios),
      integracionYPeriodoCC_ValidoArt171 n p r true = false := by
  intro n p r
  unfold integracionYPeriodoCC_ValidoArt171
  simp

theorem thm_logjcc_b2_defensa_o_asesoria_juez_cc_prohibida_art174 :
    ∀ (o d c : Bool) (dias : Dias),
      dedicacionExclusivaJuezCC_ValidaArt174 o d true c dias = false := by
  intro o d c dias
  rfl

theorem thm_logjcc_b2_mayoria_dos_tercios_acotada_por_total :
    ∀ (v t : Nat),
      cumpleDosTercerasPartesPleno v t = true → v ≤ t ∧ t > 0 := by
  intro v t h
  unfold cumpleDosTercerasPartesPleno at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.2, h.1.1⟩

theorem thm_logjcc_b2_concurso_meritos_acotado_30_por_ciento_art181 :
    ∀ (tot mer : Nat) (di de : Dias),
      mer > aplicarPuntosBase tot maxPorcentajeMeritosBpsArt181 →
      concursoMeritosYPlazosValidoArt181 tot mer di de = false := by
  intro tot mer di de hmer
  unfold concursoMeritosYPlazosValidoArt181
  have hf : decide (mer ≤ aplicarPuntosBase tot maxPorcentajeMeritosBpsArt181) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    demandaReformaConstProcedeArt106 .referendo true false false false ⟨29⟩ = true ∧
    demandaReformaConstProcedeArt106 .referendo true false false false ⟨30⟩ = true ∧
    demandaReformaConstProcedeArt106 .referendo true false false false ⟨31⟩ = false ∧
    alcanceControlTratadoValidoArt108 true true true = true ∧
    alcanceControlTratadoValidoArt108 true false true = false ∧
    dictamenNecesidadAprobacionEnTerminoArt109 true ⟨7⟩ = true ∧
    dictamenNecesidadAprobacionEnTerminoArt109 true ⟨8⟩ = true ∧
    dictamenNecesidadAprobacionEnTerminoArt109 true ⟨9⟩ = false ∧
    demandaTratadoEnPlazoArt110 true true ⟨1⟩ = true ∧
    demandaTratadoEnPlazoArt110 true true ⟨2⟩ = true ∧
    demandaTratadoEnPlazoArt110 true true ⟨3⟩ = false ∧
    demandaTratadoEnPlazoArt110 false false ⟨5⟩ = true ∧
    demandaTratadoEnPlazoArt110 false false ⟨6⟩ = true ∧
    demandaTratadoEnPlazoArt110 false false ⟨7⟩ = false ∧
    tramiteControlAutomaticoTratadoArt111 ⟨9⟩ ⟨29⟩ true = true ∧
    tramiteControlAutomaticoTratadoArt111 ⟨10⟩ ⟨30⟩ true = true ∧
    tramiteControlAutomaticoTratadoArt111 ⟨11⟩ ⟨30⟩ true = false ∧
    tramiteControlAutomaticoTratadoArt111 ⟨10⟩ ⟨31⟩ true = false ∧
    tramiteControlAutomaticoTratadoArt111 ⟨10⟩ ⟨31⟩ false = true ∧
    efectoControlTratadoArt112 false true false false = .enviarAAsambleaParaAprobacion ∧
    efectoControlTratadoArt112 true false true false = .denunciarRenegociarOReformar ∧
    procedeControlLeyParlamentariaArt113 true true = true ∧
    controlFormalLeyParlamentariaArt114 true true true = true ∧
    cumplePublicidadParlamentariaArt115 true true true true = true ∧
    cumpleUnidadMateriaArt116 true true = true := by
  decide

example :
    subsanacionVicioProcedimientoEnPlazoArt117 true ⟨29⟩ = true ∧
    subsanacionVicioProcedimientoEnPlazoArt117 true ⟨30⟩ = true ∧
    subsanacionVicioProcedimientoEnPlazoArt117 true ⟨31⟩ = false ∧
    controlEstadoExcepcionNoSuspendeArt119 true = true ∧
    declaratoriaExcepcionFormalValidaArt120 true true true true true = true ∧
    declaratoriaExcepcionMaterialValidaArt121 true true true true = true ∧
    medidaExcepcionFormalValidaArt122 true true = true ∧
    medidaExcepcionMaterialValidaArt123 true true true true true true true = true ∧
    tramiteControlExcepcionArt124 true ⟨47⟩ = true ∧
    tramiteControlExcepcionArt124 true ⟨48⟩ = true ∧
    tramiteControlExcepcionArt124 true ⟨49⟩ = false ∧
    tramiteControlExcepcionArt124 false ⟨72⟩ = true ∧
    controlPoliticoExcepcionSubsisteArt125 true = true ∧
    controlConsultaPopularArt127 true true = true ∧
    procedeControlOmisionNormativaArt128 true = true ∧
    efectoOmisionNormativaArt129 true true = true ∧
    efectoOmisionNormativaArt129 true false = false ∧
    tramiteObjecionPresidencialEnPlazoArt131 true ⟨9⟩ ⟨29⟩ = true ∧
    tramiteObjecionPresidencialEnPlazoArt131 true ⟨10⟩ ⟨30⟩ = true ∧
    tramiteObjecionPresidencialEnPlazoArt131 true ⟨11⟩ ⟨30⟩ = false ∧
    tramiteObjecionPresidencialEnPlazoArt131 true ⟨10⟩ ⟨31⟩ = false ∧
    efectoObjecionPresidencialArt132 true false = .promulgarYPublicar ∧
    efectoObjecionPresidencialArt132 false true = .reformularProyectoParcial ∧
    efectoObjecionPresidencialArt132 false false = .archivarProyectoTotal := by
  decide

example :
    controlEstatutoAutonomiaEnPlazoOPresuntoArt134 true ⟨44⟩ = true ∧
    controlEstatutoAutonomiaEnPlazoOPresuntoArt134 true ⟨45⟩ = true ∧
    controlEstatutoAutonomiaEnPlazoOPresuntoArt134 true ⟨46⟩ = false ∧
    controlEstatutoAutonomiaEnPlazoOPresuntoArt134 false ⟨45⟩ = false ∧
    controlEstatutoAutonomiaEnPlazoOPresuntoArt134 false ⟨46⟩ = true ∧
    procedeControlActoGeneralArt135 true true = true ∧
    competenteCC_ActoGeneralArt136 true = true ∧
    legitimadoReparacionActoGeneralArt137 true = true ∧
    accionActoGeneralEnTiempoArt138 ⟨5000⟩ = true ∧
    efectoFuturoPorReglaGeneralArt139 false = true ∧
    aplicacionDirectaConstitucionArt141 false = true ∧
    debeSuspenderPorConsultaArt142 true false = true ∧
    debeReanudarProcesoTrasConsultaArt142 false ⟨44⟩ = false ∧
    debeReanudarProcesoTrasConsultaArt142 false ⟨45⟩ = false ∧
    debeReanudarProcesoTrasConsultaArt142 false ⟨46⟩ = true ∧
    tiempoSuspensionComputaPrescripcionArt142 true = false ∧
    tieneEfectoErgaOmnesControlConcretoArt143 true = true ∧
    procedeConflictoCompetenciasArt145 true false = true ∧
    conflictoPositivoHabilitadoArt146 true true ⟨14⟩ = false ∧
    conflictoPositivoHabilitadoArt146 true true ⟨15⟩ = true ∧
    conflictoPositivoHabilitadoArt146 true true ⟨16⟩ = true ∧
    legitimacionConflictoNegativoArt147 true = true := by
  decide

example :
    dictamenJuicioPoliticoValidoArt148 ⟨2⟩ ⟨23⟩ ⟨47⟩ 6 9 = true ∧
    dictamenJuicioPoliticoValidoArt148 ⟨3⟩ ⟨24⟩ ⟨48⟩ 6 9 = true ∧
    dictamenJuicioPoliticoValidoArt148 ⟨4⟩ ⟨24⟩ ⟨48⟩ 6 9 = false ∧
    dictamenJuicioPoliticoValidoArt148 ⟨3⟩ ⟨25⟩ ⟨48⟩ 6 9 = false ∧
    dictamenJuicioPoliticoValidoArt148 ⟨3⟩ ⟨24⟩ ⟨49⟩ 6 9 = false ∧
    dictamenJuicioPoliticoValidoArt148 ⟨3⟩ ⟨24⟩ ⟨48⟩ 5 9 = false ∧
    dictamenDestitucionValidoArt149 true ⟨23⟩ 6 9 = true ∧
    dictamenDestitucionValidoArt149 true ⟨24⟩ 6 9 = true ∧
    dictamenDestitucionValidoArt149 true ⟨25⟩ 6 9 = false ∧
    dictamenAbandonoCargoValidoArt150 ⟨23⟩ ⟨23⟩ 6 9 = true ∧
    dictamenAbandonoCargoValidoArt150 ⟨24⟩ ⟨24⟩ 6 9 = true ∧
    dictamenAbandonoCargoValidoArt150 ⟨25⟩ ⟨24⟩ 6 9 = false ∧
    dictamenAbandonoCargoValidoArt150 ⟨24⟩ ⟨25⟩ 6 9 = false ∧
    dictamenDisolucionAN_ValidoArt151 true true 6 9 = true ∧
    dictamenDisolucionAN_ValidoArt151 true true 5 9 = false ∧
    informeDisolucionEnPlazoArt152 ⟨23⟩ 6 9 = true ∧
    informeDisolucionEnPlazoArt152 ⟨24⟩ 6 9 = true ∧
    informeDisolucionEnPlazoArt152 ⟨25⟩ 6 9 = false ∧
    puedeContinuarProcesoTrasDictamenArt153 true = true ∧
    competenteCC_ValorarPruebaResponsabilidadArt153 true = false ∧
    procedeAccionInterpretacionArt154 true false = true ∧
    legitimadoInterpretacionValidoArt155 .ciudadaniaConRespaldoPadron false 24 10000 = false ∧
    legitimadoInterpretacionValidoArt155 .ciudadaniaConRespaldoPadron false 25 10000 = true ∧
    legitimadoInterpretacionValidoArt155 .ciudadaniaConRespaldoPadron false 26 10000 = true ∧
    solicitudInterpretacionCompletaArt156 true true true true true = true ∧
    dictamenInterpretativoValidoArt158 true true = true ∧
    dictamenInterpretativoVinculanteArt159 true = true ∧
    aprobacionOApartamientoInterpretacionValidoArt160 6 false false = false ∧
    aprobacionOApartamientoInterpretacionValidoArt160 7 false false = true ∧
    aprobacionOApartamientoInterpretacionValidoArt160 8 true true = true ∧
    permitidoEnDictamenInterpretacionArt161 false = true := by
  decide

example :
    ejecutableInmediatamenteArt162 true = true ∧
    viaAccionIncumplimientoValidaArt163 true true true = true ∧
    tramiteIncumplimientoSentenciaEnPlazoArt164 true ⟨4⟩ ⟨0⟩ = true ∧
    tramiteIncumplimientoSentenciaEnPlazoArt164 true ⟨5⟩ ⟨0⟩ = true ∧
    tramiteIncumplimientoSentenciaEnPlazoArt164 true ⟨6⟩ ⟨0⟩ = false ∧
    tramiteIncumplimientoSentenciaEnPlazoArt164 false ⟨0⟩ ⟨9⟩ = true ∧
    tramiteIncumplimientoSentenciaEnPlazoArt164 false ⟨0⟩ ⟨10⟩ = true ∧
    tramiteIncumplimientoSentenciaEnPlazoArt164 false ⟨0⟩ ⟨11⟩ = false ∧
    facultadEjecucionIntegralCC_Art165 true = true ∧
    competenciaPrimeraInstanciaEspecializadaArt167 true = true ∧
    competenciaCorteProvincialArt168 true = true ∧
    competenciaCNJ_Art169 true = true ∧
    integracionYPeriodoCC_ValidoArt171 8 ⟨9⟩ ⟨3⟩ false = false ∧
    integracionYPeriodoCC_ValidoArt171 9 ⟨9⟩ ⟨3⟩ false = true ∧
    integracionYPeriodoCC_ValidoArt171 10 ⟨9⟩ ⟨3⟩ false = false ∧
    integracionYPeriodoCC_ValidoArt171 9 ⟨8⟩ ⟨3⟩ false = false ∧
    integracionYPeriodoCC_ValidoArt171 9 ⟨10⟩ ⟨3⟩ false = false ∧
    integracionYPeriodoCC_ValidoArt171 9 ⟨9⟩ ⟨2⟩ false = false ∧
    integracionYPeriodoCC_ValidoArt171 9 ⟨9⟩ ⟨4⟩ false = false ∧
    elegibleJuezCC_Art172 true true ⟨9⟩ true = false ∧
    elegibleJuezCC_Art172 true true ⟨10⟩ true = true ∧
    elegibleJuezCC_Art172 true true ⟨11⟩ true = true := by
  decide

example :
    incurreInhabilidadJuezCC_Art173 ⟨9⟩ true false false false false false false false 0 0 = true ∧
    incurreInhabilidadJuezCC_Art173 ⟨10⟩ true false false false false false false false 0 0 = true ∧
    incurreInhabilidadJuezCC_Art173 ⟨11⟩ true false false false false false false false 0 0 = false ∧
    incurreInhabilidadJuezCC_Art173 ⟨20⟩ false false false false false false false false 1 0 = true ∧
    incurreInhabilidadJuezCC_Art173 ⟨20⟩ false false false false false false false false 3 0 = true ∧
    incurreInhabilidadJuezCC_Art173 ⟨20⟩ false false false false false false false false 4 0 = true ∧
    incurreInhabilidadJuezCC_Art173 ⟨20⟩ false false false false false false false false 5 0 = false ∧
    incurreInhabilidadJuezCC_Art173 ⟨20⟩ false false false false false false false false 0 1 = true ∧
    incurreInhabilidadJuezCC_Art173 ⟨20⟩ false false false false false false false false 0 2 = true ∧
    incurreInhabilidadJuezCC_Art173 ⟨20⟩ false false false false false false false false 0 3 = false ∧
    dedicacionExclusivaJuezCC_ValidaArt174 true false false true ⟨9⟩ = true ∧
    dedicacionExclusivaJuezCC_ValidaArt174 true false false true ⟨10⟩ = true ∧
    dedicacionExclusivaJuezCC_ValidaArt174 true false false true ⟨11⟩ = false ∧
    causalExcusaObligatoriaArt175 1 0 false false false ⟨5⟩ false 2 = true ∧
    causalExcusaObligatoriaArt175 4 0 false false false ⟨5⟩ false 2 = true ∧
    causalExcusaObligatoriaArt175 5 0 false false false ⟨5⟩ false 2 = false ∧
    causalExcusaObligatoriaArt175 0 1 false false false ⟨5⟩ false 2 = true ∧
    causalExcusaObligatoriaArt175 0 2 false false false ⟨5⟩ false 2 = true ∧
    causalExcusaObligatoriaArt175 0 3 false false false ⟨5⟩ false 2 = false ∧
    causalExcusaObligatoriaArt175 0 0 false false true ⟨1⟩ false 2 = true ∧
    causalExcusaObligatoriaArt175 0 0 false false true ⟨2⟩ false 2 = true ∧
    causalExcusaObligatoriaArt175 0 0 false false true ⟨3⟩ false 2 = false ∧
    causalExcusaObligatoriaArt175 0 0 false false false ⟨5⟩ true 1 = true ∧
    causalExcusaObligatoriaArt175 0 0 false false false ⟨5⟩ true 2 = false ∧
    resolucionRecusacionEnTerminoArt176 false false true ⟨2⟩ = true ∧
    resolucionRecusacionEnTerminoArt176 false false true ⟨3⟩ = true ∧
    resolucionRecusacionEnTerminoArt176 false false true ⟨4⟩ = false := by
  decide

example :
    integracionComisionCalificadoraValidaArt179 ⟨5⟩ ⟨10⟩ ⟨5⟩ 2 2 2 = false ∧
    integracionComisionCalificadoraValidaArt179 ⟨6⟩ ⟨10⟩ ⟨5⟩ 2 2 2 = true ∧
    integracionComisionCalificadoraValidaArt179 ⟨7⟩ ⟨10⟩ ⟨5⟩ 2 2 2 = true ∧
    integracionComisionCalificadoraValidaArt179 ⟨6⟩ ⟨11⟩ ⟨5⟩ 2 2 2 = false ∧
    integracionComisionCalificadoraValidaArt179 ⟨6⟩ ⟨10⟩ ⟨6⟩ 2 2 2 = false ∧
    integracionComisionCalificadoraValidaArt179 ⟨6⟩ ⟨10⟩ ⟨5⟩ 1 2 2 = false ∧
    integracionComisionCalificadoraValidaArt179 ⟨6⟩ ⟨10⟩ ⟨5⟩ 3 2 2 = false ∧
    etapaConvocatoriaCC_ValidaArt180 ⟨4⟩ ⟨2⟩ 9 9 9 = true ∧
    etapaConvocatoriaCC_ValidaArt180 ⟨5⟩ ⟨3⟩ 9 9 9 = true ∧
    etapaConvocatoriaCC_ValidaArt180 ⟨6⟩ ⟨3⟩ 9 9 9 = false ∧
    etapaConvocatoriaCC_ValidaArt180 ⟨5⟩ ⟨4⟩ 9 9 9 = false ∧
    etapaConvocatoriaCC_ValidaArt180 ⟨5⟩ ⟨3⟩ 8 9 9 = false ∧
    etapaConvocatoriaCC_ValidaArt180 ⟨5⟩ ⟨3⟩ 10 9 9 = false ∧
    concursoMeritosYPlazosValidoArt181 10000 2999 ⟨19⟩ ⟨29⟩ = true ∧
    concursoMeritosYPlazosValidoArt181 10000 3000 ⟨20⟩ ⟨30⟩ = true ∧
    concursoMeritosYPlazosValidoArt181 10000 3001 ⟨20⟩ ⟨30⟩ = false ∧
    concursoMeritosYPlazosValidoArt181 10000 3000 ⟨21⟩ ⟨30⟩ = false ∧
    concursoMeritosYPlazosValidoArt181 10000 3000 ⟨20⟩ ⟨31⟩ = false ∧
    etapaImpugnacionValidaArt182 ⟨14⟩ ⟨14⟩ = true ∧
    etapaImpugnacionValidaArt182 ⟨15⟩ ⟨15⟩ = true ∧
    etapaImpugnacionValidaArt182 ⟨16⟩ ⟨15⟩ = false ∧
    etapaImpugnacionValidaArt182 ⟨15⟩ ⟨16⟩ = false := by
  decide

example :
    comparecenciaYDesignacionValidaArt183 ⟨5⟩ 0 3 = false ∧
    comparecenciaYDesignacionValidaArt183 ⟨5⟩ 1 3 = true ∧
    comparecenciaYDesignacionValidaArt183 ⟨4⟩ 2 3 = true ∧
    comparecenciaYDesignacionValidaArt183 ⟨5⟩ 3 3 = true ∧
    comparecenciaYDesignacionValidaArt183 ⟨6⟩ 3 3 = false ∧
    comparecenciaYDesignacionValidaArt183 ⟨5⟩ 4 3 = false ∧
    comparecenciaYDesignacionValidaArt183 ⟨5⟩ 3 2 = false ∧
    comparecenciaYDesignacionValidaArt183 ⟨5⟩ 3 4 = false ∧
    reemplazoJuezCC_ValidoArt184 false true true false = true ∧
    cesacionJuezCC_ValidaArt185 true 6 9 = true ∧
    cesacionJuezCC_ValidaArt185 true 5 9 = false ∧
    puedeSerSometidoAJuicioPoliticoJuezCC_Art186 true = false ∧
    procedimientoDestitucionJuezCC_ValidoArt186 true 4 ⟨4⟩ ⟨4⟩ ⟨9⟩ 6 8 = false ∧
    procedimientoDestitucionJuezCC_ValidoArt186 true 5 ⟨5⟩ ⟨5⟩ ⟨10⟩ 6 8 = true ∧
    procedimientoDestitucionJuezCC_ValidoArt186 true 6 ⟨5⟩ ⟨5⟩ ⟨10⟩ 6 8 = true ∧
    procedimientoDestitucionJuezCC_ValidoArt186 true 5 ⟨6⟩ ⟨5⟩ ⟨10⟩ 6 8 = false ∧
    procedimientoDestitucionJuezCC_ValidoArt186 true 5 ⟨5⟩ ⟨6⟩ ⟨10⟩ 6 8 = false ∧
    procedimientoDestitucionJuezCC_ValidoArt186 true 5 ⟨5⟩ ⟨5⟩ ⟨11⟩ 6 8 = false ∧
    producePrecedenteVinculanteArt187 true = true ∧
    votacionPlenoCC_ValidaArt190 4 5 9 false = false ∧
    votacionPlenoCC_ValidaArt190 5 5 9 false = true ∧
    votacionPlenoCC_ValidaArt190 5 4 9 false = false ∧
    votacionPlenoCC_ValidaArt190 6 6 9 true = true ∧
    eleccionAutoridadesCC_ValidaArt191 4 = false ∧
    eleccionAutoridadesCC_ValidaArt191 5 = true ∧
    eleccionAutoridadesCC_ValidaArt191 6 = true := by
  decide

example :
    presidenciaCC_ElegibleArt192 true = true ∧
    asignacionPonenteValidaArt195 1 1 false = true ∧
    asignacionPonenteValidaArt195 1 2 true = true ∧
    salaAdmisionValidaArt197 2 true = false ∧
    salaAdmisionValidaArt197 3 true = true ∧
    salaAdmisionValidaArt197 4 true = false ∧
    salaSeleccionValidaArt198 2 true false = false ∧
    salaSeleccionValidaArt198 3 true false = true ∧
    salaSeleccionValidaArt198 4 true false = false ∧
    salaRevisionValidaArt199 2 true = false ∧
    salaRevisionValidaArt199 3 true = true ∧
    salaRevisionValidaArt199 4 true = false ∧
    nombramientoSecretarioGeneralValidoArt200 true = true ∧
    ingresoPersonalApoyoCC_ValidoArt201 false true = true ∧
    regimenTransitorioCausa1998_DT1 true true = true ∧
    aplicaReglasLOGJCC_TransicionDT2 false false = true ∧
    decisionesCC_TransicionDefinitivasDT4 true = true ∧
    procedeAEP_VigenciaCRE2008_DT5 true = true ∧
    renovacionEscalonadaValidaDT9 ⟨2⟩ ⟨6⟩ = false ∧
    renovacionEscalonadaValidaDT9 ⟨3⟩ ⟨6⟩ = true ∧
    renovacionEscalonadaValidaDT9 ⟨4⟩ ⟨6⟩ = false ∧
    renovacionEscalonadaValidaDT9 ⟨3⟩ ⟨5⟩ = false ∧
    renovacionEscalonadaValidaDT9 ⟨3⟩ ⟨7⟩ = false ∧
    reglamentosInternosEnPlazoDT11 ⟨179⟩ = true ∧
    reglamentosInternosEnPlazoDT11 ⟨180⟩ = true ∧
    reglamentosInternosEnPlazoDT11 ⟨181⟩ = false ∧
    demandaTratadoAnteriorCRE_DT13 true true = true ∧
    demandaLeyAnteriorLOGJCC_DT14 true true = true ∧
    validezActosTransicionPreviosDT16 true = true ∧
    reformaVigenteDT18 ⟨0⟩ = false ∧
    reformaVigenteDT18 ⟨1⟩ = true ∧
    reformaVigenteDT18 ⟨2⟩ = true ∧
    concursoYReglasTransitoriasDT19 ⟨0⟩ true true = true ∧
    concursoYReglasTransitoriasDT19 ⟨1⟩ true true = true ∧
    concursoYReglasTransitoriasDT19 ⟨2⟩ true true = false := by
  decide

end LeyesEc.Fase7B.NivelA.LOGJCC.Bloque02
