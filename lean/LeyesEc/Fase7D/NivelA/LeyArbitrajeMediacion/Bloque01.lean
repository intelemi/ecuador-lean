import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeyArbitrajeMediacion.Bloque01

Formalización granular integral de las 60 unidades del Bloque01 de la
**Ley de Arbitraje y Mediación** (`ley-de-arbitraje-y-mediacion`, excluyendo el núcleo
artesanal `art-1`, `art-5`, `art-16`, `art-25`, `art-31`, `art-43`, `art-47`):
- Arbitraje administrado/independiente, equidad vs. derecho y capacidad del sector público (Arts. 2–4)
- Convenio arbitral documental, inhibición judicial (2 días), renuncia y medidas cautelares (Arts. 6–9)
- Demanda, citación (5 días), contestación (10 días), reconvención (10 días) y modificación (5/3 días) (Arts. 10–15)
- Tribunal arbitral (3 principales, 1 alterno, 3 días aceptación), excusas, recusación y pruebas (Arts. 17–24)
- Votación mayoritaria, transacción, lectura, aclaración/ampliación (3/10 días), ejecución e incidentes (10–100 SMVG) (Arts. 26–38)
- Centros de arbitraje (listas máx. 2 años), arbitraje internacional (Arts. 39–42)
- Mediación ordinaria, excepción (3 días), intraprocesal (15 días), inhabilidad, confidencialidad y mediación comunitaria (Arts. 44–64 y disposiciones).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeyArbitrajeMediacion.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-arbitraje-y-mediacion"
def codigoPadre : String := "LeyArbitrajeMediacion"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-17", "art-18", "art-19"
  , "art-20", "art-21", "art-22", "art-23", "art-24", "art-26", "art-27", "art-28"
  , "art-29", "art-30", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37"
  , "art-38", "art-39", "art-40", "art-41", "art-42", "art-44", "art-45", "art-46"
  , "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55"
  , "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63"
  , "art-64", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ModalidadArbitrajeArt2 where
  | administrado
  | independiente
  deriving DecidableEq, Repr, BEq

inductive TipoLaudoArt3 where
  | equidad
  | derecho
  deriving DecidableEq, Repr, BEq

structure RequisitosDemandaArbitralArt10 where
  designacionCentroOArbitro : Bool
  identificacionPartes : Bool
  fundamentosHechoYDerecho : Bool
  cosaCantidadOHechoExigido : Bool
  determinacionCuantia : Bool
  lugarCitacionYNotificacion : Bool
  adjuntaConvenioYPruebas : Bool
  deriving DecidableEq, Repr, BEq

inductive OrganoResuelveRecusacionArt21 where
  | arbitrosNoRecusados
  | directorCentroArbitraje
  | directorCentroMasCercanoActor
  deriving DecidableEq, Repr, BEq

inductive CriterioLugarArbitrajeArt35 where
  | convenidoPorPartes
  | acuerdoPosterior
  | efectosActoOContrato
  | domicilioDemandante
  | localidadMasProxima
  deriving DecidableEq, Repr, BEq

inductive ModalidadProcedenciaMediacionArt46 where
  | convenioEscrito
  | solicitudDePartesOUna
  | disposicionJudicialAceptada
  deriving DecidableEq, Repr, BEq

inductive MecanismoAlternativoArt55 where
  | mediacion
  | conciliacionExtrajudicial
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 2 LAM: distinción entre arbitraje administrado (sujeto a centro) e independiente. -/
def esArbitrajeAdministradoArt2 (mod : ModalidadArbitrajeArt2) (sujetoANormasCentro : Bool) : Bool :=
  match mod with
  | .administrado => sujetoANormasCentro
  | .independiente => !sujetoANormasCentro

/-- Art. 3 LAM: en defecto de pacto el fallo es en equidad; en derecho los árbitros deben ser abogados. -/
def decisionArbitralPorDefectoArt3 (pactoExpreso : Option TipoLaudoArt3) : TipoLaudoArt3 :=
  match pactoExpreso with
  | some t => t
  | none => .equidad

def arbitroCumpleRequisitoProfesionArt3 (tipo : TipoLaudoArt3) (esAbogado : Bool) : Bool :=
  match tipo with
  | .equidad => true
  | .derecho => esAbogado

/-- Art. 4 LAM: capacidad para transigir y 4 requisitos adicionales obligatorios para sector público. -/
def capacidadArbitrajeValidaArt4
    (capacidadTransigir esSectorPublico convenioPrevio dictamenFavorablePGE
     relacionContractual formaSeleccionArbitros firmaAutorizada : Bool) : Bool :=
  if !capacidadTransigir then false
  else if !esSectorPublico then true
  else
    (convenioPrevio || dictamenFavorablePGE) &&
    relacionContractual &&
    formaSeleccionArbitros &&
    firmaAutorizada

/-- Art. 6 LAM: constancia documental escrita del convenio en documento único, cartas o medio escrito. -/
def existeConvenioArbitralEscritoArt6
    (documentoUnicoFirmado intercambioCartasOtroEscrito : Bool) : Bool :=
  documentoUnicoFirmado || intercambioCartasOtroEscrito

/-- Art. 7 LAM: inhibición judicial obligatoria (pro-arbitraje en duda) y notificación en `2` días término. -/
def terminoNotificacionInhibicionDiasArt7 : Dias := ⟨2⟩

def juezDebeInhibirseArt7 (existeConvenioArbitral existeExcepcionLegal hayDuda : Bool) : Bool :=
  (existeConvenioArbitral && !existeExcepcionLegal) || hayDuda

def notificacionInhibicionEnTerminoArt7 (diasTermino : Dias) : Bool :=
  decide (diasTermino.valor ≤ terminoNotificacionInhibicionDiasArt7.valor)

/-- Art. 8 LAM: renuncia mutua escrita o tácita al no oponer excepción; prueba en `3` días desde traslado. -/
def terminoPruebaExcepcionConvenioDiasArt8 : Dias := ⟨3⟩

def existeRenunciaConvenioArt8 (renunciaMutuaEscrita opusoExcepcionAlContestar : Bool) : Bool :=
  renunciaMutuaEscrita || !opusoExcepcionAlContestar

def pruebaExcepcionEnTerminoArt8 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoPruebaExcepcionConvenioDiasArt8.valor)

/-- Art. 9 LAM: medidas cautelares arbitrales, suspensión por caución suficiente y auxilio sin renuncia. -/
def medidaCautelarArbitralValidaArt9 (aseguraBienesOResultado rindeCaucionSuficienteSuspendida : Bool) : Bool :=
  aseguraBienesOResultado && !rindeCaucionSuficienteSuspendida

def ejecucionCautelarSinRenunciaArt9 (estipuladaEnConvenio solicitaAJuezOrdinario : Bool) : Bool :=
  estipuladaEnConvenio || solicitaAJuezOrdinario

/-- Art. 10 LAM: verificación de los requisitos legales de la demanda arbitral. -/
def demandaArbitralCompletaArt10 (r : RequisitosDemandaArbitralArt10) : Bool :=
  r.designacionCentroOArbitro && r.identificacionPartes && r.fundamentosHechoYDerecho &&
  r.cosaCantidadOHechoExigido && r.determinacionCuantia && r.lugarCitacionYNotificacion &&
  r.adjuntaConvenioYPruebas

/-- Art. 11 LAM: citación dentro de `5` días, contestación en `10` días término; prensa `2` publicaciones
    y comparecencia en `10` días tras última publicación. -/
def plazoCitacionDiasArt11 : Dias := ⟨5⟩
def terminoContestacionDiasArt11 : Dias := ⟨10⟩
def numPublicacionesPrensaArt11 : Nat := 2
def terminoComparecenciaPublicacionDiasArt11 : Dias := ⟨10⟩

def citacionYContestacionEnTerminoArt11
    (diasCitacion diasContestacion : Dias)
    (domicilioDesconocido : Bool) (publicaciones diasDesdeUltimaPublicacion : Nat) : Bool :=
  let baseOk := decide (diasCitacion.valor ≤ plazoCitacionDiasArt11.valor) &&
    decide (diasContestacion.valor ≤ terminoContestacionDiasArt11.valor)
  if !domicilioDesconocido then baseOk
  else
    baseOk &&
    decide (publicaciones ≥ numPublicacionesPrensaArt11) &&
    decide (diasDesdeUltimaPublicacion ≤ terminoComparecenciaPublicacionDiasArt11.valor)

/-- Art. 12 LAM: término extraordinario no mayor al doble (`2x`) del ordinario; reconvención en `10` días término. -/
def multiplicadorTerminoExtraordinarioArt12 : Nat := 2
def terminoContestacionReconvencionDiasArt12 : Dias := ⟨10⟩

def terminoExtraordinarioValidoArt12 (terminoOrdinarioDias terminoConcedidoDias : Dias) : Bool :=
  decide (terminoConcedidoDias.valor ≤ terminoOrdinarioDias.valor * multiplicadorTerminoExtraordinarioArt12)

def reconvencionYContestacionValidaArt12
    (mismaMateriaArbitraje cubiertaPorConvenio : Bool) (diasContestacion : Dias) : Bool :=
  mismaMateriaArbitraje && cubiertaPorConvenio &&
  decide (diasContestacion.valor ≤ terminoContestacionReconvencionDiasArt12.valor)

/-- Art. 13 LAM: modificación por `1` sola vez dentro de `5` días término y contestación en `3` días término. -/
def maxModificacionesArt13 : Nat := 1
def terminoModificacionDiasArt13 : Dias := ⟨5⟩
def terminoContestacionModificacionDiasArt13 : Dias := ⟨3⟩

def modificacionDemandaValidaArt13
    (numeroModificacion : Nat) (diasDesdePresentacion diasContestacionModif : Dias) : Bool :=
  decide (numeroModificacion ≥ 1 && numeroModificacion ≤ maxModificacionesArt13) &&
  decide (diasDesdePresentacion.valor ≤ terminoModificacionDiasArt13.valor) &&
  decide (diasContestacionModif.valor ≤ terminoContestacionModificacionDiasArt13.valor)

/-- Art. 14 LAM: la no comparecencia del demandado citado no impide la continuación del arbitraje. -/
def arbitrajeContinuaSinDemandadoArt14 (fueCitado : Bool) : Bool :=
  fueCitado

/-- Art. 15 LAM: audiencia de mediación en arbitraje; acta con efecto de sentencia ejecutoriada y rebeldía. -/
def efectoActaMediacionEnArbitrajeArt15
    (audienciaRealizada hayAcuerdoTotalOParcial asisteUnaSolaParte : Bool) : Bool :=
  audienciaRealizada && (hayAcuerdoTotalOParcial || asisteUnaSolaParte)

/-- Art. 17 LAM: `3` árbitros principales, `1` alterno, `3` días para aceptar (silencio = no acepta). -/
def numArbitrosPrincipalesArt17 : Nat := 3
def numArbitrosAlternosArt17 : Nat := 1
def terminoAceptacionArbitroDiasArt17 : Dias := ⟨3⟩

def conformacionYAceptacionTribunalValidaArt17
    (principales alternos : Nat) (diasAceptacion : Dias) (aceptoExpresamente : Bool) : Bool :=
  decide (principales == numArbitrosPrincipalesArt17) &&
  decide (alternos == numArbitrosAlternosArt17) &&
  aceptoExpresamente &&
  decide (diasAceptacion.valor ≤ terminoAceptacionArbitroDiasArt17.valor)

/-- Art. 18 LAM: responsabilidad por daños ante incumplimiento salvo impedimento justificado. -/
def arbitroResponsablePorIncumplimientoArt18
    (aceptoCargo incumplioFunciones impedimentoJustificado : Bool) : Bool :=
  aceptoCargo && incumplioFunciones && !impedimentoJustificado

/-- Art. 19 LAM: capacidad para comparecer por sí mismo y ausencia de causal de excusa o inhabilidad. -/
def puedeActuarComoArbitroArt19 (capacidadComparecerEnJuicio tieneCausalExcusaOInhabilidad : Bool) : Bool :=
  capacidadComparecerEnJuicio && !tieneCausalExcusaOInhabilidad

/-- Art. 20 LAM: reemplazo por alterno ante falta definitiva o nueva designación por inhabilidad. -/
def reemplazoArbitroProcedeArt20 (inhabilitadoAlDesignar faltaDefinitivaPrincipal : Bool) : Bool :=
  inhabilitadoAlDesignar || faltaDefinitivaPrincipal

/-- Art. 21 LAM: procedencia y órgano resolutor de recusación de árbitros. -/
def recusacionArbitroAdmisibleArt21
    (tieneCausalCPC designadoPorAcuerdo causalDesconocidaOSobreviniente : Bool) : Bool :=
  tieneCausalCPC && (!designadoPorAcuerdo || causalDesconocidaOSobreviniente)

def organoResolutorRecusacionArt21
    (esIndependiente esUnipersonal recaeEnTodos acuerdoNoRecusados : Bool) : OrganoResuelveRecusacionArt21 :=
  if !esIndependiente then
    if esUnipersonal || recaeEnTodos || !acuerdoNoRecusados then .directorCentroArbitraje
    else .arbitrosNoRecusados
  else
    if esUnipersonal || recaeEnTodos then .directorCentroMasCercanoActor
    else .arbitrosNoRecusados

/-- Art. 22 LAM: audiencia de sustanciación, declaración de competencia y práctica de pruebas pertinentes. -/
def audienciaSustanciacionValidaArt22
    (secretarioPosesionado convenioLeido tribunalCompetente pruebasPertinentes : Bool) : Bool :=
  secretarioPosesionado && convenioLeido && tribunalCompetente && pruebasPertinentes

/-- Art. 23 LAM: pruebas adicionales antes del laudo de oficio o a petición de parte. -/
def diligenciaProbatoriaAdicionalValidaArt23
    (laudoExpedido ordenadaDeOficioOPeticion senaloDiaYHora : Bool) : Bool :=
  !laudoExpedido && ordenadaDeOficioOPeticion && senaloDiaYHora

/-- Art. 24 LAM: audiencia en estrados para alegatos cuando las partes lo soliciten. -/
def audienciaEstradosProcedeArt24 (pruebasPracticadas solicitadaPorPartes : Bool) : Bool :=
  pruebasPracticadas && solicitadaPorPartes

/-- Art. 26 LAM: expedición del laudo por mayoría de votos, con voto salvado fundado si hay disidencia. -/
def laudoAdoptadoPorMayoriaArt26 (votosFavor totalMiembros : Nat) : Bool :=
  totalMiembros > 0 && decide (votosFavor * 2 > totalMiembros)

/-- Art. 27 LAM: falta de firma de un árbitro no vicia el laudo si se anota y firman los demás. -/
def laudoValidoSinFirmaDisidenteArt27 (anotadoPorSecretario firmanDemasArbitros : Bool) : Bool :=
  anotadoPorSecretario && firmanDemasArbitros

/-- Art. 28 LAM: transacción por escrito conforme Art. 26 surte efectos de laudo arbitral. -/
def transaccionTieneEfectoLaudoArt28 (constaPorEscrito cumpleArt26 : Bool) : Bool :=
  constaPorEscrito && cumpleArt26

/-- Art. 29 LAM: conocimiento del laudo mediante lectura en audiencia y entrega de copia. -/
def notificacionLaudoEnAudienciaValidaArt29 (lecturaEnAudiencia entregaCopiaPartes : Bool) : Bool :=
  lecturaEnAudiencia && entregaCopiaPartes

/-- Art. 30 LAM: aclaración/ampliación en `3` días término desde notificación y resolución en `10` días. -/
def terminoAclaracionLaudoDiasArt30 : Dias := ⟨3⟩
def terminoResolucionAclaracionDiasArt30 : Dias := ⟨10⟩

def aclaracionLaudoEnTerminosArt30 (diasPeticion diasResolucion : Dias) : Bool :=
  decide (diasPeticion.valor ≤ terminoAclaracionLaudoDiasArt30.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionAclaracionDiasArt30.valor)

/-- Art. 32 LAM: ejecución por apremio; únicamente admisibles excepciones posteriores al laudo. -/
def excepcionEjecucionLaudoAdmisibleArt32 (originadaDespuesDelLaudo : Bool) : Bool :=
  originadaDespuesDelLaudo

/-- Art. 33 LAM: rechazo de incidentes dilatorios con multa entre `10` y `100` SMVG. -/
def multaMinIncidentesSMVGArt33 : Nat := 10
def multaMaxIncidentesSMVGArt33 : Nat := 100

def multaIncidenteDilatorioValidaArt33 (esIncidenteDilatorio : Bool) (multaSMVG : Nat) : Bool :=
  esIncidenteDilatorio &&
  decide (multaSMVG ≥ multaMinIncidentesSMVGArt33 && multaSMVG ≤ multaMaxIncidentesSMVGArt33)

/-- Art. 34 LAM: entrega de copias en procedimiento confidencial solo a sujetos autorizados. -/
def entregaCopiaConfidencialPermitidaArt34
    (convenidaConfidencialidad esParteAbogadoOJuezRecurso : Bool) : Bool :=
  !convenidaConfidencialidad || esParteAbogadoOJuezRecurso

/-- Art. 35 LAM: prelación para fijar el lugar del arbitraje y notificación de diligencias fuera de sede. -/
def lugarArbitrajeValidoArt35 (criterio : CriterioLugarArbitrajeArt35) (diligenciasNotificadas : Bool) : Bool :=
  match criterio with
  | .convenidoPorPartes => diligenciasNotificadas
  | .acuerdoPosterior => diligenciasNotificadas
  | .efectosActoOContrato => diligenciasNotificadas
  | .domicilioDemandante => diligenciasNotificadas
  | .localidadMasProxima => diligenciasNotificadas

/-- Art. 36 LAM: tramitación en castellano y traducción legal de documentos en otro idioma. -/
def documentoIdiomaValidoArt36 (enCastellano traducidoLegalmente : Bool) : Bool :=
  enCastellano || traducidoLegalmente

/-- Art. 37 LAM: aplicación supletoria de CC, CPC y CCom solo cuando el arbitraje es en derecho. -/
def aplicaNormaSupletoriaArt37 (tipo : TipoLaudoArt3) (noPrevistoEnLAM : Bool) : Bool :=
  match tipo with
  | .derecho => noPrevistoEnLAM
  | .equidad => false

/-- Art. 38 LAM: sujeción procedimental a la ley, reglamento del centro, convenio o elección de partes. -/
def sujecionProcedimientoArbitralArt38 (conformeLeyOReglamentoOConvenio : Bool) : Bool :=
  conformeLeyOReglamentoOConvenio

/-- Art. 39 LAM: registro en Consejo de la Judicatura y cancelación por incumplimiento de requisitos. -/
def centroArbitrajeHabilitadoArt39
    (institucionSinFinesLucro registradoConsejoJudicatura cumpleRequisitosYSede : Bool) : Bool :=
  institucionSinFinesLucro && registradoConsejoJudicatura && cumpleRequisitosYSede

/-- Art. 40 LAM: reglamento de centro de arbitraje con vigencia de listas de hasta `2` años. -/
def vigenciaMaxListasArbitrosAniosArt40 : Anios := ⟨2⟩

def reglamentoCentroArbitrajeValidoArt40
    (vigenciaListas : Anios) (regulaTarifasDirectorYCodigoEtica : Bool) : Bool :=
  decide (vigenciaListas.valor ≥ 1 && vigenciaListas.valor ≤ vigenciaMaxListasArbitrosAniosArt40.valor) &&
  regulaTarifasDirectorYCodigoEtica

/-- Art. 41 LAM: procedencia de arbitraje internacional pactado por cumplimiento de requisitos legales. -/
def arbitrajeInternacionalAdmisibleArt41
    (pactadoPorPartes domiciliosEstadosDistintos lugarCumplimientoOObjetoExterno
     operacionComercioInternacionalTransigible afectaInteresNacional : Bool) : Bool :=
  pactadoPorPartes &&
  (domiciliosEstadosDistintos || lugarCumplimientoOObjetoExterno ||
    (operacionComercioInternacionalTransigible && !afectaInteresNacional))

/-- Art. 42 LAM: arbitraje internacional del sector público exige autorización e informe favorable PGE
    salvo que conste en instrumentos internacionales vigentes. -/
def arbitrajeInternacionalSectorPublicoValidoArt42
    (esSectorPublico previstoInstrumentoInternacional
     autorizacionMaximaAutoridad informeFavorablePGE : Bool) : Bool :=
  if !esSectorPublico then true
  else previstoInstrumentoInternacional || (autorizacionMaximaAutoridad && informeFavorablePGE)

/-- Art. 44 LAM: legitimación en mediación para personas capaces de transigir o personero público autorizado. -/
def legitimadoMediacionArt44 (capacidadTransigir esSectorPublico personeroOPoderEspecial : Bool) : Bool :=
  capacidadTransigir && (!esSectorPublico || personeroOPoderEspecial)

/-- Art. 45 LAM: requisitos formales de la solicitud escrita de mediación. -/
def solicitudMediacionValidaArt45 (escrita designaPartesDireccion determinaConflicto : Bool) : Bool :=
  escrita && designaPartesDireccion && determinaConflicto

/-- Art. 46 LAM: procedencia de mediación; excepción en `3` días y mediación intraprocesal en `15` días. -/
def terminoPruebaExcepcionMediacionDiasArt46 : Dias := ⟨3⟩
def terminoMediacionIntraprocesalDiasArt46 : Dias := ⟨15⟩

def mediacionProcedeYEnTerminoArt46
    (mod : ModalidadProcedenciaMediacionArt46)
    (diasPruebaExcepcion diasIntraprocesal : Dias) (ampliacionEscritaPartes : Bool) : Bool :=
  match mod with
  | .convenioEscrito => decide (diasPruebaExcepcion.valor ≤ terminoPruebaExcepcionMediacionDiasArt46.valor)
  | .solicitudDePartesOUna => true
  | .disposicionJudicialAceptada =>
      ampliacionEscritaPartes || decide (diasIntraprocesal.valor ≤ terminoMediacionIntraprocesalDiasArt46.valor)

/-- Art. 48 LAM: habilitación de mediadores mediante autorización escrita basada en cursos o pasantías. -/
def mediadorHabilitadoArt48 (autorizacionEscritaCentro cursosOPasantias : Bool) : Bool :=
  autorizacionEscritaCentro && cursosOPasantias

/-- Art. 49 LAM: inhabilidad absoluta del mediador para actuar después o declarar sobre el conflicto. -/
def mediadorInhabilitadoPosteriorArt49 (actuoComoMediadorEnConflicto : Bool) : Bool :=
  actuoComoMediadorEnConflicto

/-- Art. 50 LAM: carácter confidencial de la mediación salvo renuncia de común acuerdo. -/
def confidencialidadMediacionAplicaArt50 (renunciaComunAcuerdo : Bool) : Bool :=
  !renunciaComunAcuerdo

/-- Art. 51 LAM: expedición de constancia de imposibilidad ante inasistencia en segunda convocatoria. -/
def imposibilidadMediacionProcedeArt51 (numeroConvocatoria : Nat) (inasistenciaParte : Bool) : Bool :=
  decide (numeroConvocatoria ≥ 2) && inasistenciaParte

/-- Art. 52 LAM: organización y registro de centros de mediación en el Consejo de la Judicatura. -/
def centroMediacionRegistradoValidoArt52 (entidadAutorizada registradoCJ cumpleRequisitos : Bool) : Bool :=
  entidadAutorizada && registradoCJ && cumpleRequisitos

/-- Art. 53 LAM: sede dotada y aval académico universitario cuando capacita mediadores. -/
def centroMediacionCumpleInfraestructuraYAvalArt53
    (sedeDotada realizaCapacitacion avalUniversitario : Bool) : Bool :=
  sedeDotada && (!realizaCapacitacion || avalUniversitario)

/-- Art. 54 LAM: contenido mínimo obligatorio del reglamento de centros de mediación. -/
def reglamentoCentroMediacionValidoArt54
    (listasMediadores tarifasHonorariosYGastos designacionDirector manejoAdmin codigoEtica : Bool) : Bool :=
  listasMediadores && tarifasHonorariosYGastos && designacionDirector && manejoAdmin && codigoEtica

/-- Art. 55 LAM: sinonimia legal entre mediación y conciliación extrajudicial. -/
def esSinonimoMediacionArt55 (m : MecanismoAlternativoArt55) : Bool :=
  match m with
  | .mediacion => true
  | .conciliacionExtrajudicial => true

/-- Art. 56 LAM: exclusión de prevaricato, recusación o queja contra jueces que propongan arreglo. -/
def juezInmunePorPropuestaArregloArt56 (propuestoEnAudienciaOJunta : Bool) : Bool :=
  propuestoEnAudienciaOJunta

/-- Art. 57 LAM: facultad del centro de abstenerse de prestar servicios por falta de pago. -/
def centroPuedeRehusarPorImpagoArt57 (pagoRealizado : Bool) : Bool :=
  !pagoRealizado

/-- Art. 58 LAM: reconocimiento legal de la mediación comunitaria. -/
def esMediacionComunitariaReconocidaArt58 (esComunitaria : Bool) : Bool :=
  esComunitaria

/-- Art. 59 LAM: centros comunitarios con mismo efecto legal que acuerdos de mediación ordinaria. -/
def acuerdoMediacionComunitariaValidoArt59
    (organizacionComunitariaOCJ procedimientoConformeLey : Bool) : Bool :=
  organizacionComunitariaOCJ && procedimientoConformeLey

/-- Art. 60 LAM: prevalencia por especialidad frente a normas opuestas. -/
def prevaleceLeyArbitrajeArt60 (normaEspecialLAM : Bool) : Bool :=
  normaEspecialLAM

/-- Art. 61 LAM: plazo de `90` días para expedición presidencial del reglamento. -/
def plazoReglamentoLAM_DiasArt61 : Dias := ⟨90⟩

def reglamentoExpedidoEnPlazoArt61 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoLAM_DiasArt61.valor)

/-- Art. 62 LAM: aplicación transitoria a convenios anteriores cuyo arbitraje no haya comenzado. -/
def aplicaLeyAConvenioAnteriorArt62 (procedimientoArbitralComenzado : Bool) : Bool :=
  !procedimientoArbitralComenzado

/-- Art. 63 LAM: registro obligatorio de centros de mediación previos a la vigencia de la ley. -/
def centroPreexistenteHabilitadoArt63 (registroCompletado : Bool) : Bool :=
  registroCompletado

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque01 (60/60 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .definicion, resumen := "Definición de arbitraje administrado e independiente.", funcionesAsociadas := ["ModalidadArbitrajeArt2", "esArbitrajeAdministradoArt2"] }
  , { unidadId := "art-3", categoria := .regla_derrotable, resumen := "Arbitraje en equidad (por defecto) o en derecho (árbitros abogados).", funcionesAsociadas := ["TipoLaudoArt3", "decisionArbitralPorDefectoArt3", "arbitroCumpleRequisitoProfesionArt3"] }
  , { unidadId := "art-4", categoria := .regla_mixta, resumen := "Capacidad para transigir y 4 requisitos adicionales de validez para el sector público.", funcionesAsociadas := ["capacidadArbitrajeValidaArt4"] }
  , { unidadId := "art-6", categoria := .definicion, resumen := "Constancia documental del convenio arbitral en documento único o comunicaciones escritas.", funcionesAsociadas := ["existeConvenioArbitralEscritoArt6"] }
  , { unidadId := "art-7", categoria := .regla_derrotable, resumen := "Inhibición judicial obligatoria por convenio arbitral, principio pro-arbitraje y notificación en 2 días.", funcionesAsociadas := ["terminoNotificacionInhibicionDiasArt7", "juezDebeInhibirseArt7", "notificacionInhibicionEnTerminoArt7"] }
  , { unidadId := "art-8", categoria := .regla_derrotable, resumen := "Renuncia expresa o tácita al convenio arbitral y prueba de excepción en 3 días.", funcionesAsociadas := ["terminoPruebaExcepcionConvenioDiasArt8", "existeRenunciaConvenioArt8", "pruebaExcepcionEnTerminoArt8"] }
  , { unidadId := "art-9", categoria := .regla_derrotable, resumen := "Medidas cautelares arbitrales, suspensión por caución suficiente y ejecución sin renuncia.", funcionesAsociadas := ["medidaCautelarArbitralValidaArt9", "ejecucionCautelarSinRenunciaArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Requisitos formales y documentales de la demanda arbitral.", funcionesAsociadas := ["RequisitosDemandaArbitralArt10", "demandaArbitralCompletaArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Citación en 5 días, contestación en 10 días y citación por prensa (2 publicaciones y 10 días).", funcionesAsociadas := ["plazoCitacionDiasArt11", "terminoContestacionDiasArt11", "numPublicacionesPrensaArt11", "terminoComparecenciaPublicacionDiasArt11", "citacionYContestacionEnTerminoArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Término extraordinario hasta el doble del ordinario y reconvención con 10 días para contestar.", funcionesAsociadas := ["multiplicadorTerminoExtraordinarioArt12", "terminoContestacionReconvencionDiasArt12", "terminoExtraordinarioValidoArt12", "reconvencionYContestacionValidaArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Modificación de demanda/contestación por 1 sola vez en 5 días y contestación en 3 días.", funcionesAsociadas := ["maxModificacionesArt13", "terminoModificacionDiasArt13", "terminoContestacionModificacionDiasArt13", "modificacionDemandaValidaArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Continuación del arbitraje ante no comparecencia del demandado citado.", funcionesAsociadas := ["arbitrajeContinuaSinDemandadoArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Audiencia de mediación arbitral, acta con fuerza de sentencia ejecutoriada y rebeldía.", funcionesAsociadas := ["efectoActaMediacionEnArbitrajeArt15"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Constitución del tribunal con 3 principales y 1 alterno y aceptación en 3 días.", funcionesAsociadas := ["numArbitrosPrincipalesArt17", "numArbitrosAlternosArt17", "terminoAceptacionArbitroDiasArt17", "conformacionYAceptacionTribunalValidaArt17"] }
  , { unidadId := "art-18", categoria := .regla_derrotable, resumen := "Obligación irrestricta y responsabilidad por daños tras aceptar salvo impedimento justificado.", funcionesAsociadas := ["arbitroResponsablePorIncumplimientoArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Capacidad para actuar como árbitro, causales de excusa e informe de inhabilidad.", funcionesAsociadas := ["puedeActuarComoArbitroArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Sustitución de árbitros inhabilitados y principalización del alterno.", funcionesAsociadas := ["reemplazoArbitroProcedeArt20"] }
  , { unidadId := "art-21", categoria := .regla_derrotable, resumen := "Causales, límites y órganos competentes para resolver la recusación de árbitros.", funcionesAsociadas := ["OrganoResuelveRecusacionArt21", "recusacionArbitroAdmisibleArt21", "organoResolutorRecusacionArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Audiencia de sustanciación, competencia arbitral propia y práctica de pruebas.", funcionesAsociadas := ["audienciaSustanciacionValidaArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Práctica de pruebas adicionales antes de expedir el laudo.", funcionesAsociadas := ["diligenciaProbatoriaAdicionalValidaArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Audiencia en estrados para alegatos a solicitud de parte.", funcionesAsociadas := ["audienciaEstradosProcedeArt24"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Adopción del laudo por mayoría de votos y voto salvado fundamentado.", funcionesAsociadas := ["laudoAdoptadoPorMayoriaArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Validez del laudo cuando un árbitro se rehúsa o está inhabilitado para firmar.", funcionesAsociadas := ["laudoValidoSinFirmaDisidenteArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Efectos de laudo arbitral de la transacción escrita celebrada en el proceso.", funcionesAsociadas := ["transaccionTieneEfectoLaudoArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Lectura del laudo en audiencia y entrega de copia a las partes.", funcionesAsociadas := ["notificacionLaudoEnAudienciaValidaArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Inapelabilidad del laudo; aclaración o ampliación en 3 días y resolución en 10 días.", funcionesAsociadas := ["terminoAclaracionLaudoDiasArt30", "terminoResolucionAclaracionDiasArt30", "aclaracionLaudoEnTerminosArt30"] }
  , { unidadId := "art-32", categoria := .regla_derrotable, resumen := "Ejecución del laudo por apremio sin más excepciones que las posteriores a su expedición.", funcionesAsociadas := ["excepcionEjecucionLaudoAdmisibleArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Rechazo de incidentes dilatorios con multa de 10 a 100 salarios mínimos vitales generales.", funcionesAsociadas := ["multaMinIncidentesSMVGArt33", "multaMaxIncidentesSMVGArt33", "multaIncidenteDilatorioValidaArt33"] }
  , { unidadId := "art-34", categoria := .regla_derrotable, resumen := "Pacto de confidencialidad arbitral y reserva de copias.", funcionesAsociadas := ["entregaCopiaConfidencialPermitidaArt34"] }
  , { unidadId := "art-35", categoria := .regla_derrotable, resumen := "Reglas subsidiarias para determinar el lugar del arbitraje y sede de diligencias.", funcionesAsociadas := ["CriterioLugarArbitrajeArt35", "lugarArbitrajeValidoArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Idioma castellano del procedimiento y traducción de documentos.", funcionesAsociadas := ["documentoIdiomaValidoArt36"] }
  , { unidadId := "art-37", categoria := .regla_derrotable, resumen := "Supletoriedad de Códigos Civil, de Procedimiento Civil y de Comercio en arbitraje en derecho.", funcionesAsociadas := ["aplicaNormaSupletoriaArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Sujeción del arbitraje a la ley, reglamento del centro, convenio o elección de partes.", funcionesAsociadas := ["sujecionProcedimientoArbitralArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Creación de centros de arbitraje, registro en Consejo de la Judicatura y cancelación.", funcionesAsociadas := ["centroArbitrajeHabilitadoArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Contenido mínimo reglamentario de centros y vigencia máxima de 2 años de listas.", funcionesAsociadas := ["vigenciaMaxListasArbitrosAniosArt40", "reglamentoCentroArbitrajeValidoArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Presupuestos alternativos del arbitraje internacional pactado.", funcionesAsociadas := ["arbitrajeInternacionalAdmisibleArt41"] }
  , { unidadId := "art-42", categoria := .regla_derrotable, resumen := "Régimen del arbitraje internacional y autorización más informe PGE en sector público.", funcionesAsociadas := ["arbitrajeInternacionalSectorPublicoValidoArt42"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Capacidad para acudir a mediación y representación delegable del sector público.", funcionesAsociadas := ["legitimadoMediacionArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Requisitos escritos de la solicitud de mediación.", funcionesAsociadas := ["solicitudMediacionValidaArt45"] }
  , { unidadId := "art-46", categoria := .regla_derrotable, resumen := "Procedencia de mediación, prueba de excepción en 3 días y mediación intraprocesal en 15 días.", funcionesAsociadas := ["ModalidadProcedenciaMediacionArt46", "terminoPruebaExcepcionMediacionDiasArt46", "terminoMediacionIntraprocesalDiasArt46", "mediacionProcedeYEnTerminoArt46"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Habilitación de mediadores de centro o independientes con autorización escrita.", funcionesAsociadas := ["mediadorHabilitadoArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Inhabilidad posterior del mediador y prohibición de comparecer como testigo.", funcionesAsociadas := ["mediadorInhabilitadoPosteriorArt49"] }
  , { unidadId := "art-50", categoria := .regla_derrotable, resumen := "Confidencialidad de la mediación salvo renuncia de común acuerdo.", funcionesAsociadas := ["confidencialidadMediacionAplicaArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Segunda convocatoria y constancia de imposibilidad de mediación.", funcionesAsociadas := ["imposibilidadMediacionProcedeArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Organización de centros de mediación y registro en el Consejo de la Judicatura.", funcionesAsociadas := ["centroMediacionRegistradoValidoArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Sede de centros de mediación y aval universitario para capacitación.", funcionesAsociadas := ["centroMediacionCumpleInfraestructuraYAvalArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Contenido mínimo del reglamento de los centros de mediación.", funcionesAsociadas := ["reglamentoCentroMediacionValidoArt54"] }
  , { unidadId := "art-55", categoria := .definicion, resumen := "Sinonimia legal entre mediación y conciliación extrajudicial.", funcionesAsociadas := ["MecanismoAlternativoArt55", "esSinonimoMediacionArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Inmunidad de jueces por proponer fórmulas de arreglo en conciliación.", funcionesAsociadas := ["juezInmunePorPropuestaArregloArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Libertad del centro de mediación de no prestar servicios ante impago de honorarios.", funcionesAsociadas := ["centroPuedeRehusarPorImpagoArt57"] }
  , { unidadId := "art-58", categoria := .definicion, resumen := "Reconocimiento legal de la mediación comunitaria.", funcionesAsociadas := ["esMediacionComunitariaReconocidaArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Centros comunitarios y equivalencia jurídica de sus acuerdos.", funcionesAsociadas := ["acuerdoMediacionComunitariaValidoArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Prevalencia de la Ley por su carácter de especial.", funcionesAsociadas := ["prevaleceLeyArbitrajeArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Plazo presidencial de 90 días para expedir el reglamento de aplicación.", funcionesAsociadas := ["plazoReglamentoLAM_DiasArt61", "reglamentoExpedidoEnPlazoArt61"] }
  , { unidadId := "art-62", categoria := .regla_derrotable, resumen := "Aplicación a convenios arbitrales anteriores si no inició el procedimiento.", funcionesAsociadas := ["aplicaLeyAConvenioAnteriorArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Obligación de registro de centros de mediación preexistentes.", funcionesAsociadas := ["centroPreexistenteHabilitadoArt63"] }
  , { unidadId := "art-64", categoria := .no_operativa, resumen := "Disposición transitoria histórica de suplencia por cortes superiores.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa, resumen := "Derogatoria expresa de la Ley de Arbitraje Comercial 735 de 1963.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa, resumen := "Derogatoria expresa de la Sección XV del Título I de la Ley Orgánica de la Función Judicial.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Vigencia desde su publicación en el Registro Oficial y fuentes de codificación.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lam_b1_defecto_equidad_art3 :
    decisionArbitralPorDefectoArt3 none = .equidad := by
  rfl

theorem thm_lam_b1_sector_publico_sin_capacidad_nulo_art4 :
    ∀ (a b c d e f : Bool), capacidadArbitrajeValidaArt4 false a b c d e f = false := by
  intro a b c d e f
  rfl

theorem thm_lam_b1_equidad_supletoria_no_aplica_art37 :
    ∀ (b : Bool), aplicaNormaSupletoriaArt37 .equidad b = false := by
  intro b
  rfl

theorem thm_lam_b1_mediador_inhabilitado_si_actuo_art49 :
    mediadorInhabilitadoPosteriorArt49 true = true := by
  rfl

theorem thm_lam_b1_arbitraje_intl_sector_publico_sin_autorizacion_invalido_art42 :
    ∀ (inf : Bool), arbitrajeInternacionalSectorPublicoValidoArt42 true false false inf = false := by
  intro inf
  rfl

theorem thm_lam_b1_multa_incidente_fuera_rango_invalida_art33 :
    ∀ (m : Nat), m < 10 ∨ m > 100 → multaIncidenteDilatorioValidaArt33 true m = false := by
  intro m hm
  unfold multaIncidenteDilatorioValidaArt33 multaMinIncidentesSMVGArt33 multaMaxIncidentesSMVGArt33
  simp only [Bool.true_and, decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq]
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    esArbitrajeAdministradoArt2 .administrado true = true ∧
    esArbitrajeAdministradoArt2 .independiente false = true ∧
    decisionArbitralPorDefectoArt3 (some .derecho) = .derecho ∧
    arbitroCumpleRequisitoProfesionArt3 .equidad false = true ∧
    arbitroCumpleRequisitoProfesionArt3 .derecho false = false ∧
    capacidadArbitrajeValidaArt4 true true true false true true true = true ∧
    capacidadArbitrajeValidaArt4 true true false false true true true = false ∧
    existeConvenioArbitralEscritoArt6 false true = true ∧
    juezDebeInhibirseArt7 true false false = true ∧
    notificacionInhibicionEnTerminoArt7 ⟨1⟩ = true ∧
    notificacionInhibicionEnTerminoArt7 ⟨2⟩ = true ∧
    notificacionInhibicionEnTerminoArt7 ⟨3⟩ = false ∧
    existeRenunciaConvenioArt8 false false = true ∧
    pruebaExcepcionEnTerminoArt8 ⟨2⟩ = true ∧
    pruebaExcepcionEnTerminoArt8 ⟨3⟩ = true ∧
    pruebaExcepcionEnTerminoArt8 ⟨4⟩ = false ∧
    medidaCautelarArbitralValidaArt9 true false = true ∧
    ejecucionCautelarSinRenunciaArt9 false true = true ∧
    demandaArbitralCompletaArt10 ⟨true, true, true, true, true, true, true⟩ = true ∧
    demandaArbitralCompletaArt10 ⟨true, true, true, true, true, true, false⟩ = false ∧
    citacionYContestacionEnTerminoArt11 ⟨4⟩ ⟨10⟩ false 0 0 = true ∧
    citacionYContestacionEnTerminoArt11 ⟨5⟩ ⟨10⟩ false 0 0 = true ∧
    citacionYContestacionEnTerminoArt11 ⟨6⟩ ⟨10⟩ false 0 0 = false ∧
    citacionYContestacionEnTerminoArt11 ⟨5⟩ ⟨9⟩ false 0 0 = true ∧
    citacionYContestacionEnTerminoArt11 ⟨5⟩ ⟨11⟩ false 0 0 = false ∧
    citacionYContestacionEnTerminoArt11 ⟨5⟩ ⟨10⟩ true 1 10 = false ∧
    citacionYContestacionEnTerminoArt11 ⟨5⟩ ⟨10⟩ true 2 9 = true ∧
    citacionYContestacionEnTerminoArt11 ⟨5⟩ ⟨10⟩ true 2 10 = true ∧
    citacionYContestacionEnTerminoArt11 ⟨5⟩ ⟨10⟩ true 2 11 = false ∧
    citacionYContestacionEnTerminoArt11 ⟨5⟩ ⟨10⟩ true 3 10 = true := by
  decide

example :
    terminoExtraordinarioValidoArt12 ⟨10⟩ ⟨19⟩ = true ∧
    terminoExtraordinarioValidoArt12 ⟨10⟩ ⟨20⟩ = true ∧
    terminoExtraordinarioValidoArt12 ⟨10⟩ ⟨21⟩ = false ∧
    reconvencionYContestacionValidaArt12 true true ⟨9⟩ = true ∧
    reconvencionYContestacionValidaArt12 true true ⟨10⟩ = true ∧
    reconvencionYContestacionValidaArt12 true true ⟨11⟩ = false ∧
    modificacionDemandaValidaArt13 0 ⟨5⟩ ⟨3⟩ = false ∧
    modificacionDemandaValidaArt13 1 ⟨4⟩ ⟨3⟩ = true ∧
    modificacionDemandaValidaArt13 1 ⟨5⟩ ⟨3⟩ = true ∧
    modificacionDemandaValidaArt13 1 ⟨6⟩ ⟨3⟩ = false ∧
    modificacionDemandaValidaArt13 1 ⟨5⟩ ⟨2⟩ = true ∧
    modificacionDemandaValidaArt13 1 ⟨5⟩ ⟨4⟩ = false ∧
    modificacionDemandaValidaArt13 2 ⟨5⟩ ⟨3⟩ = false ∧
    arbitrajeContinuaSinDemandadoArt14 true = true ∧
    efectoActaMediacionEnArbitrajeArt15 true true false = true ∧
    conformacionYAceptacionTribunalValidaArt17 2 1 ⟨3⟩ true = false ∧
    conformacionYAceptacionTribunalValidaArt17 3 1 ⟨3⟩ true = true ∧
    conformacionYAceptacionTribunalValidaArt17 4 1 ⟨3⟩ true = false ∧
    conformacionYAceptacionTribunalValidaArt17 3 0 ⟨3⟩ true = false ∧
    conformacionYAceptacionTribunalValidaArt17 3 2 ⟨3⟩ true = false ∧
    conformacionYAceptacionTribunalValidaArt17 3 1 ⟨2⟩ true = true ∧
    conformacionYAceptacionTribunalValidaArt17 3 1 ⟨4⟩ true = false ∧
    arbitroResponsablePorIncumplimientoArt18 true true false = true ∧
    puedeActuarComoArbitroArt19 true false = true ∧
    reemplazoArbitroProcedeArt20 true false = true ∧
    recusacionArbitroAdmisibleArt21 true true true = true ∧
    organoResolutorRecusacionArt21 false false false true = .arbitrosNoRecusados ∧
    organoResolutorRecusacionArt21 true true false false = .directorCentroMasCercanoActor := by
  decide

example :
    audienciaSustanciacionValidaArt22 true true true true = true ∧
    diligenciaProbatoriaAdicionalValidaArt23 false true true = true ∧
    audienciaEstradosProcedeArt24 true true = true ∧
    laudoAdoptadoPorMayoriaArt26 1 3 = false ∧
    laudoAdoptadoPorMayoriaArt26 2 3 = true ∧
    laudoAdoptadoPorMayoriaArt26 3 3 = true ∧
    laudoValidoSinFirmaDisidenteArt27 true true = true ∧
    transaccionTieneEfectoLaudoArt28 true true = true ∧
    notificacionLaudoEnAudienciaValidaArt29 true true = true ∧
    aclaracionLaudoEnTerminosArt30 ⟨2⟩ ⟨10⟩ = true ∧
    aclaracionLaudoEnTerminosArt30 ⟨3⟩ ⟨10⟩ = true ∧
    aclaracionLaudoEnTerminosArt30 ⟨4⟩ ⟨10⟩ = false ∧
    aclaracionLaudoEnTerminosArt30 ⟨3⟩ ⟨9⟩ = true ∧
    aclaracionLaudoEnTerminosArt30 ⟨3⟩ ⟨11⟩ = false ∧
    excepcionEjecucionLaudoAdmisibleArt32 true = true ∧
    excepcionEjecucionLaudoAdmisibleArt32 false = false ∧
    multaIncidenteDilatorioValidaArt33 true 9 = false ∧
    multaIncidenteDilatorioValidaArt33 true 10 = true ∧
    multaIncidenteDilatorioValidaArt33 true 11 = true ∧
    multaIncidenteDilatorioValidaArt33 true 99 = true ∧
    multaIncidenteDilatorioValidaArt33 true 100 = true ∧
    multaIncidenteDilatorioValidaArt33 true 101 = false ∧
    entregaCopiaConfidencialPermitidaArt34 true true = true ∧
    lugarArbitrajeValidoArt35 .convenidoPorPartes true = true ∧
    documentoIdiomaValidoArt36 false true = true ∧
    aplicaNormaSupletoriaArt37 .derecho true = true ∧
    sujecionProcedimientoArbitralArt38 true = true ∧
    centroArbitrajeHabilitadoArt39 true true true = true ∧
    reglamentoCentroArbitrajeValidoArt40 ⟨0⟩ true = false ∧
    reglamentoCentroArbitrajeValidoArt40 ⟨1⟩ true = true ∧
    reglamentoCentroArbitrajeValidoArt40 ⟨2⟩ true = true ∧
    reglamentoCentroArbitrajeValidoArt40 ⟨3⟩ true = false := by
  decide

example :
    arbitrajeInternacionalAdmisibleArt41 true true false false false = true ∧
    arbitrajeInternacionalSectorPublicoValidoArt42 true false true true = true ∧
    legitimadoMediacionArt44 true true true = true ∧
    solicitudMediacionValidaArt45 true true true = true ∧
    mediacionProcedeYEnTerminoArt46 .convenioEscrito ⟨2⟩ ⟨0⟩ false = true ∧
    mediacionProcedeYEnTerminoArt46 .convenioEscrito ⟨3⟩ ⟨0⟩ false = true ∧
    mediacionProcedeYEnTerminoArt46 .convenioEscrito ⟨4⟩ ⟨0⟩ false = false ∧
    mediacionProcedeYEnTerminoArt46 .disposicionJudicialAceptada ⟨0⟩ ⟨14⟩ false = true ∧
    mediacionProcedeYEnTerminoArt46 .disposicionJudicialAceptada ⟨0⟩ ⟨15⟩ false = true ∧
    mediacionProcedeYEnTerminoArt46 .disposicionJudicialAceptada ⟨0⟩ ⟨16⟩ false = false ∧
    mediadorHabilitadoArt48 true true = true ∧
    mediadorInhabilitadoPosteriorArt49 false = false ∧
    confidencialidadMediacionAplicaArt50 false = true ∧
    imposibilidadMediacionProcedeArt51 1 true = false ∧
    imposibilidadMediacionProcedeArt51 2 true = true ∧
    imposibilidadMediacionProcedeArt51 3 true = true ∧
    centroMediacionRegistradoValidoArt52 true true true = true ∧
    centroMediacionCumpleInfraestructuraYAvalArt53 true true true = true ∧
    reglamentoCentroMediacionValidoArt54 true true true true true = true ∧
    esSinonimoMediacionArt55 .conciliacionExtrajudicial = true ∧
    juezInmunePorPropuestaArregloArt56 true = true ∧
    centroPuedeRehusarPorImpagoArt57 false = true ∧
    esMediacionComunitariaReconocidaArt58 true = true ∧
    acuerdoMediacionComunitariaValidoArt59 true true = true ∧
    prevaleceLeyArbitrajeArt60 true = true ∧
    reglamentoExpedidoEnPlazoArt61 ⟨89⟩ = true ∧
    reglamentoExpedidoEnPlazoArt61 ⟨90⟩ = true ∧
    reglamentoExpedidoEnPlazoArt61 ⟨91⟩ = false ∧
    aplicaLeyAConvenioAnteriorArt62 false = true ∧
    centroPreexistenteHabilitadoArt63 true = true := by
  decide

end LeyesEc.Fase7D.NivelA.LeyArbitrajeMediacion.Bloque01
