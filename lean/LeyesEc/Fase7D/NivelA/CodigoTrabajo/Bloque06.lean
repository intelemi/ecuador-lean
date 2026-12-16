import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque06

Formalización granular integral de las 105 unidades del Bloque06 del
**Código del Trabajo** (`codigo-del-trabajo`, Arts. 477–580):
- Título V, Cap. II (cont.): audiencia de conciliación, prohibición de remoción,
  prueba 6 días y fallo 3 días, quórum 3 vocales/3 votos, aclaración y apelación 2 días,
  elevación 2 días, Tribunales Superiores (Quito, Guayaquil, Cuenca, Ambato; 48h/24h/48h/3d/2d),
  ejecución y preferencia de embargo, postura 10 % exceso, 7 causales de huelga,
  comité o >50 %, estabilidad post-huelga 1 año, huelga solidaria (24h, espera 3d, máx. 3d),
  servicios de interés público (espera 20 días, servicios mínimos ≥20 % en 48h),
  honorarios (2d/2d), paro patronal (24h/3d, reanudación 3 publicaciones, 8d anticipación, 3d) (Arts. 477–537).
- Título VI, Cap. I–V: órganos de administración laboral, 4 Direcciones Regionales,
  inspectores provinciales y prevención de violencia/acoso (multa $4 USD por extralimitación),
  estadística del trabajo (7 ramas), Departamentos de Seguridad e Higiene, Mediación Laboral,
  Empleo y Recursos Humanos (comisión asesora de 3 miembros), competencia y procedimiento
  sumario COGEP, más 11 unidades derogadas sin texto vigente clasificadas honestamente
  como `.no_operativa` (Arts. 538–580).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque06

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-del-trabajo"
def codigoPadre : String := "CodigoTrabajo"
def bloqueId : String := "Bloque06"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-477", "art-478", "art-479", "art-480", "art-481", "art-482", "art-483", "art-484"
  , "art-485", "art-486", "art-487", "art-488", "art-489", "art-490", "art-491", "art-492"
  , "art-493", "art-494", "art-495", "art-496", "art-497", "art-498", "art-499", "art-500"
  , "art-501", "art-502", "art-503", "art-504", "art-505", "art-506", "art-507", "art-508"
  , "art-509", "art-510", "art-511", "art-512", "art-513", "art-514", "art-515", "art-516"
  , "art-517", "art-518", "art-519", "art-520", "art-521", "art-522", "art-523", "art-524"
  , "art-525", "art-526", "art-527", "art-528", "art-529", "art-530", "art-531", "art-532"
  , "art-533", "art-534", "art-535", "art-536", "art-537", "art-538", "art-539", "art-540"
  , "art-541", "art-542", "art-543", "art-544", "art-545", "art-546", "art-547", "art-548"
  , "art-549", "art-550", "art-551", "art-552", "art-553", "art-554", "art-555", "art-556"
  , "art-557", "art-557-innum-1", "art-558", "art-559", "art-560", "art-561", "art-562", "art-563"
  , "art-564", "art-565", "art-566", "art-567", "art-568", "art-569", "art-570", "art-571"
  , "art-572", "art-573", "art-574", "art-575", "art-576", "art-577", "art-578", "art-579"
  , "art-580"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive SedeTribunalSuperiorArt486 where
  | quito
  | guayaquil
  | cuenca
  | ambato
  deriving DecidableEq, Repr, BEq

inductive ProvinciaEcuadorArt486 where
  | carchi | imbabura | pichincha | sucumbios | napo | orellana
  | esmeraldas | manabi | losRios | guayas | elOro | galapagos
  | canar | azuay | loja | moronaSantiago | zamoraChinchipe
  | cotopaxi | tungurahua | chimborazo | bolivar | pastaza
  deriving DecidableEq, Repr, BEq

inductive CausalHuelgaArt497 where
  | faltaContestacionONegativa
  | despidoPosteriorNotificacion
  | faltaOrganizacionOFuncionamientoTribunal
  | faltaConciliacionSinAceptacionUnanime
  | faltaFalloEnTermino479
  | inasistenciasEmpleadorMediacion
  | desmantelamientoMaquinaria
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionHuelgaArt502 where
  | arregloDirecto
  | acuerdoEnTribunal
  | arbitramentoElegido
  | falloEjecutoriado
  deriving DecidableEq, Repr, BEq

inductive CausalParoPatronalArt531 where
  | crisisConPeligroLiquidacionForzosa
  | faltaImprevistaMateriaPrimaExtranjera
  deriving DecidableEq, Repr, BEq

inductive OrganoLaboralRepublicaArt538 where
  | ministerioTrabajo
  | direccionesRegionalesTrabajo
  | mediacionLaboral
  | juzgadosYTribunalesTrabajo
  | empleoYRecursosHumanos
  | otrosOrganismosCodigo
  deriving DecidableEq, Repr, BEq

inductive AtribucionDRTArt542 where
  | absolverConsultas
  | unificarJurisprudenciaAdministrativa
  | controlarInspectorias
  | dictarNormasInspectores
  | visitarCentrosTrabajo
  | formularProyectosNormativos
  | imponerSanciones
  | intervenirEnOrganismos
  | arbitrarVoluntariamente
  | verificarCertificadosMenores
  | otrasLegales
  deriving DecidableEq, Repr, BEq

inductive DependenciaDRTArt543 where
  | inspeccion
  | estadistica
  | seguridadEHigieneTrabajo
  | servicioSocialLaboral
  | organizacionesLaborales
  | otrasCreadas
  deriving DecidableEq, Repr, BEq

inductive AtribucionInspectorArt545 where
  | vigilarSeguridadEHigiene
  | vigilarDerechosYObligaciones
  | visitarCentrosTrabajo
  | revisarDocumentosEInterrogar
  | resolverVistoBueno
  | intervenirComisionesControl
  | imponerMultas
  | sancionarYRepararAcosoViolencia
  | disponerDisculpasPublicasAcoso
  | protegerDenunciantesYTestigos
  | evaluarRiesgosPsicosocialesAcoso
  | emitirComunicadoPublicoDigitalAcoso
  | otrasNormativas
  deriving DecidableEq, Repr, BEq

inductive RegistroEstadisticaArt548 where
  | sindicatosYAsociaciones
  | empresasFabricasYTalleres
  | riesgosYConflictosColectivos
  deriving DecidableEq, Repr, BEq

inductive RamaEstadisticaArt551 where
  | agricultura
  | industrias
  | comercio
  | transportes
  | trabajoADomicilio
  | servicioDomestico
  | artesanos
  deriving DecidableEq, Repr, BEq

inductive FuncionDeptoSHArt554 where
  | vigilarFabricasYPrevencion
  | intervenirComisionesCentrales
  | formularInstruccionesAInspectores
  | otrasReglamentarias
  deriving DecidableEq, Repr, BEq

inductive FuncionMediacionLaboralArt555 where
  | programasContactoPartes
  | mediacionObligatoria
  | mediacionPreviaConflicto
  | impulsarNegociacionColectiva
  | propenderTratoExtrajudicial
  | coordinarConDRTs
  deriving DecidableEq, Repr, BEq

inductive FuncionEmpleoRHArt556 where
  | orientarFuerzaLaboral
  | promoverPoliticaEmpleoColocacion
  | seleccionarMigracionesLaborales
  | registrarOcupadosYDesocupados
  | otrasLegales
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 477–580)
-- ============================================================================

/-- Art. 477 CT: fuerza ejecutoria del acuerdo de conciliación suscrito en acta por concurrentes. -/
def acuerdoConciliacionEjecutorioArt477 (actaSuscritaPorConcurrentes : Bool) : Bool :=
  actaSuscritaPorConcurrentes

/-- Art. 478 CT: prohibición de exigir remoción de trabajador reclamante salvo atentado contra persona o bienes. -/
def condicionRemocionAdmisibleArt478 (atentoContraPersonaOBienes : Bool) : Bool :=
  atentoContraPersonaOBienes

/-- Art. 479 CT: término de prueba de `6` días improrrogables y término para fallar de `3` días. -/
def terminoPruebaConflictoDiasArt479 : Dias := ⟨6⟩
def plazoFalloConflictoDiasArt479 : Dias := ⟨3⟩

def etapaPruebaYFalloEnPlazoArt479 (diasPrueba diasParaFallar : Dias) : Bool :=
  decide (diasPrueba.valor ≤ terminoPruebaConflictoDiasArt479.valor &&
    diasParaFallar.valor ≤ plazoFalloConflictoDiasArt479.valor)

/-- Art. 480 CT: quórum mínimo de `3` vocales, `3` votos conformes para resolver y presencia del presidente. -/
def quorumMinVocalesArt480 : Nat := 3
def votosConformesMinArt480 : Nat := 3

def tribunalPuedeSesionarYResolverArt480
    (presidentePresente : Bool) (vocalesPresentes votosConformes : Nat) : Bool :=
  presidentePresente &&
  decide (vocalesPresentes ≥ quorumMinVocalesArt480 &&
    votosConformes ≥ votosConformesMinArt480)

/-- Art. 481 CT: término de `2` días para aclaración/ampliación o apelación; excluye recurso de hecho y adhesión. -/
def terminoAclaracionYApelacionDiasArt481 : Dias := ⟨2⟩

def recursoPrimeraInstanciaAdmisibleArt481
    (esAclaracionOApelacion esRecursoHechoOAdhesion : Bool) (diasDesdeNotificacion : Dias) : Bool :=
  esAclaracionOApelacion && !esRecursoHechoOAdhesion &&
  decide (diasDesdeNotificacion.valor ≤ terminoAclaracionYApelacionDiasArt481.valor)

/-- Art. 482 CT: concesión y elevación del recurso al Director Regional dentro de `2` días; auto inapelable. -/
def plazoElevacionApelacionDiasArt482 : Dias := ⟨2⟩

def elevacionApelacionValidaArt482
    (reuneRequisitos481 : Bool) (diasElevacion : Dias) (recurreAutoConcesion : Bool) : Bool :=
  reuneRequisitos481 && !recurreAutoConcesion &&
  decide (diasElevacion.valor ≤ plazoElevacionApelacionDiasArt482.valor)

/-- Art. 483 CT: ejecutoriedad del fallo ante falta de recurso en el término legal. -/
def falloQuedaEjecutoriadoArt483 (interpusoRecursoEnTermino : Bool) : Bool :=
  !interpusoRecursoEnTermino

/-- Art. 484 CT: continuidad ininterrumpida de los conflictos colectivos en días de vacancia judicial. -/
def suspendeTramiteEnVacanciaJudicialArt484 (_esDiaVacanciaJudicial : Bool) : Bool :=
  false

/-- Art. 485 CT: apelación de huelguistas requiere mayoría absoluta (`> 50 %` = `5000` bps) en votación secreta. -/
def umbralMayoriaAbsolutaBpsArt485 : PuntosBase := ⟨5000⟩

def apelacionHuelguistasValidaArt485
    (votosAFavor totalHuelguistas : Nat) (votacionSecreta : Bool) : Bool :=
  votacionSecreta && totalHuelguistas > 0 &&
  decide (votosAFavor * 10000 > totalHuelguistas * umbralMayoriaAbsolutaBpsArt485.valor)

/-- Art. 486 CT: distribución territorial de sedes de Tribunales Superiores de Conciliación y Arbitraje. -/
def sedeTribunalSuperiorPorProvinciaArt486 (p : ProvinciaEcuadorArt486) : SedeTribunalSuperiorArt486 :=
  match p with
  | .carchi | .imbabura | .pichincha | .sucumbios | .napo | .orellana => .quito
  | .esmeraldas | .manabi | .losRios | .guayas | .elOro | .galapagos => .guayaquil
  | .canar | .azuay | .loja | .moronaSantiago | .zamoraChinchipe => .cuenca
  | .cotopaxi | .tungurahua | .chimborazo | .bolivar | .pastaza => .ambato

/-- Art. 487 CT: integración del Tribunal Superior (`2` vocales y `2` suplentes por parte, presidente Director Regional o subrogante abogado). -/
def vocalesPorParteSuperiorArt487 : Nat := 2
def suplentesPorParteSuperiorArt487 : Nat := 2

def tribunalSuperiorIntegradoArt487
    (presidenteEsDirectorOAbogadoSubrogante : Bool)
    (vocalesEmp vocalesTrab supEmp supTrab : Nat) : Bool :=
  presidenteEsDirectorOAbogadoSubrogante &&
  decide (vocalesEmp == vocalesPorParteSuperiorArt487 &&
    vocalesTrab == vocalesPorParteSuperiorArt487 &&
    supEmp == suplentesPorParteSuperiorArt487 &&
    supTrab == suplentesPorParteSuperiorArt487)

/-- Art. 488 CT: trámite de segunda instancia (`48`h designación, `24`h posesión, `48`h audiencia, `3`d fallo, `2`d aclaración). -/
def plazoDesignacionVocalesSupHorasArt488 : Horas := ⟨48⟩
def plazoPosesionVocalesSupHorasArt488 : Horas := ⟨24⟩
def plazoAudienciaSupHorasArt488 : Horas := ⟨48⟩
def plazoFalloSupDiasArt488 : Dias := ⟨3⟩
def plazoAclaracionSupDiasArt488 : Dias := ⟨2⟩

def tramiteSegundaInstanciaEnPlazoArt488
    (horasDesignacion horasPosesion horasAudiencia : Horas)
    (diasFallo diasAclaracion : Dias) : Bool :=
  decide (horasDesignacion.valor ≤ plazoDesignacionVocalesSupHorasArt488.valor &&
    horasPosesion.valor ≤ plazoPosesionVocalesSupHorasArt488.valor &&
    horasAudiencia.valor ≤ plazoAudienciaSupHorasArt488.valor &&
    diasFallo.valor ≤ plazoFalloSupDiasArt488.valor &&
    diasAclaracion.valor ≤ plazoAclaracionSupDiasArt488.valor)

/-- Art. 489 CT: efecto generalmente obligatorio equivalente a contrato colectivo de fallos ejecutoriados y actas. -/
def tieneEfectoContratoColectivoArt489 (esFalloEjecutoriadoOActa469_502 : Bool) : Bool :=
  esFalloEjecutoriadoOActa469_502

/-- Art. 491 CT: competencia de ejecución por presidentes de tribunales de primera instancia conforme COGEP. -/
def competenteEjecucionColectivaArt491 (esPresidenteTribunalPrimeraInstancia : Bool) : Bool :=
  esPresidenteTribunalPrimeraInstancia

/-- Art. 492 CT: multa coercitiva en obligaciones de hacer o no hacer sin extinguir la obligación principal. -/
def subsisteObligacionTrasMultaCoercitivaArt492
    (obligacionHacerONoHacer multaImpuesta : Bool) : Bool :=
  obligacionHacerONoHacer && multaImpuesta

/-- Art. 493 CT: prelación del embargo colectivo laboral sobre embargos no laborales salvo alimentos legales. -/
def prevaleceEmbargoLaboralColectivoArt493 (embargoPrevioEsAlimentosLegales : Bool) : Bool :=
  !embargoPrevioEsAlimentosLegales

/-- Art. 494 CT: destitución del Registrador de la Propiedad que omita cancelar embargo previo o inscribir el laboral. -/
def procedeDestitucionRegistradorArt494
    (esInmueble canceloEmbargoAnterior inscribioEmbargoLaboral : Bool) : Bool :=
  esInmueble && (!canceloEmbargoAnterior || !inscribioEmbargoLaboral)

/-- Art. 495 CT: postura de trabajadores exenta de consignar `10 %` hasta su crédito; `10 %` (`1000` bps) solo sobre el exceso del avalúo. -/
def porcentajeConsignacionPosturaBpsArt495 : PuntosBase := ⟨1000⟩

def consignacionPosturaTrabajadorCentavosArt495
    (avaluoBienes valorCreditoTrabajadores : CentavosUSD) : CentavosUSD :=
  if avaluoBienes.valor ≤ valorCreditoTrabajadores.valor then ⟨0⟩
  else
    let exceso := avaluoBienes.valor - valorCreditoTrabajadores.valor
    ⟨aplicarPuntosBase exceso porcentajeConsignacionPosturaBpsArt495⟩

/-- Art. 496 CT: prohibición de suspender ejecución o acumularla a quiebra salvo pago en efectivo o cheque certificado. -/
def puedeSuspenderEjecucionColectivaArt496
    (pagoEfectivoOChequeCertificado : Bool) : Bool :=
  pagoEfectivoOChequeCertificado

/-- Art. 497 CT: causales taxativas de huelga (`3` días funcionamiento tribunal; `2` inasistencias con `2` días hábiles). -/
def plazoFuncionamientoTribunalDiasArt497 : Dias := ⟨3⟩
def minInasistenciasEmpleadorHuelgaArt497 : Nat := 2
def diasHabilesEntreReunionesArt497 : Dias := ⟨2⟩

def causalHuelgaLicitaArt497
    (c : CausalHuelgaArt497)
    (diasSinFuncionarTribunal diasEntreReuniones : Dias)
    (inasistenciasEmpleador : Nat) (despidoPorViolencia : Bool) : Bool :=
  match c with
  | .despidoPosteriorNotificacion => !despidoPorViolencia
  | .faltaOrganizacionOFuncionamientoTribunal =>
    decide (diasSinFuncionarTribunal.valor > plazoFuncionamientoTribunalDiasArt497.valor)
  | .inasistenciasEmpleadorMediacion =>
    decide (inasistenciasEmpleador ≥ minInasistenciasEmpleadorHuelgaArt497 &&
      diasEntreReuniones.valor ≥ diasHabilesEntreReunionesArt497.valor)
  | _ => true

/-- Art. 498 CT: declaratoria de huelga solo por comité de empresa o por mitad más uno (`> 50 %` = `5000` bps). -/
def umbralMayoriaHuelgaBpsArt498 : PuntosBase := ⟨5000⟩

def declaratoriaHuelgaAutorizadaArt498
    (porComiteEmpresa : Bool) (votosTrabajadores totalTrabajadores : Nat) : Bool :=
  porComiteEmpresa ||
  (totalTrabajadores > 0 &&
   decide (votosTrabajadores * 10000 > totalTrabajadores * umbralMayoriaHuelgaBpsArt498.valor))

/-- Art. 499 CT: prohibición de rompehuelgas y actas conjuntas de inventario inicial y entrega-recepción final. -/
def protocoloPolicialEInventarioHuelgaArt499
    (prohibioRompehuelgas actaInventarioInicial actaEntregaFinal : Bool) : Bool :=
  prohibioRompehuelgas && actaInventarioInicial && actaEntregaFinal

/-- Art. 500 CT: derecho de los huelguistas a permanecer en los lugares de trabajo bajo vigilancia policial. -/
def permanenciaHuelguistasPermitidaArt500 (esHuelguista vigiladoPorPolicia : Bool) : Bool :=
  esHuelguista && vigiladoPorPolicia

/-- Art. 501 CT: prohibición de reanudar el trabajo durante la huelga mediante trabajadores sustitutos. -/
def reanudacionConSustitutosPermitidaArt501 (enHuelga : Bool) : Bool :=
  !enHuelga

/-- Art. 502 CT: causales taxativas de terminación de la huelga. -/
def esCausalTerminacionHuelgaArt502 (c : CausalTerminacionHuelgaArt502) : Bool :=
  match c with
  | .arregloDirecto => true
  | .acuerdoEnTribunal => true
  | .arbitramentoElegido => true
  | .falloEjecutoriado => true

/-- Art. 503 CT: garantía de permanencia por `12` meses (`1` año) tras huelga lícita salvo causales del Art. 172. -/
def estabilidadPostHuelgaMesesArt503 : Meses := ⟨12⟩

def protegidoEstabilidadPostHuelgaArt503
    (fueHuelgaIlicita causalArt172 : Bool) (mesesDesdeFinHuelga : Meses) : Bool :=
  !fueHuelgaIlicita && !causalArt172 &&
  decide (mesesDesdeFinHuelga.valor ≤ estabilidadPostHuelgaMesesArt503.valor)

/-- Art. 504 CT: derecho a remuneración durante días de huelga salvo excepciones legales taxativas. -/
def cobraRemuneracionDuranteHuelgaArt504
    (resolucionUnanimeNoPago rechazoTotalPliego fueraDeArt497 continuaTrasEjecutoria : Bool) : Bool :=
  !resolucionUnanimeNoPago && !rechazoTotalPliego && !fueraDeArt497 && !continuaTrasEjecutoria

/-- Art. 505 CT: reconocimiento de huelga solidaria sin obligación patronal de pagar remuneración por esos días. -/
def empleadorPagaHuelgaSolidariaArt505 (esHuelgaSolidaria : Bool) : Bool :=
  !esHuelgaSolidaria

/-- Art. 506 CT: huelga solidaria: notificación al empleador en `24`h, espera de `3` días para suspender y duración máx. `3` días. -/
def plazoNotifHuelgaSolidariaHorasArt506 : Horas := ⟨24⟩
def esperaInicioHuelgaSolidariaDiasArt506 : Dias := ⟨3⟩
def duracionMaxHuelgaSolidariaDiasArt506 : Dias := ⟨3⟩

def huelgaSolidariaEnReglaArt506
    (horasNotifEmpleador : Horas) (diasDesdeNotifAutoridad diasDuracionHuelga : Dias) : Bool :=
  decide (horasNotifEmpleador.valor ≤ plazoNotifHuelgaSolidariaHorasArt506.valor &&
    diasDesdeNotifAutoridad.valor ≥ esperaInicioHuelgaSolidariaDiasArt506.valor &&
    diasDuracionHuelga.valor ≤ duracionMaxHuelgaSolidariaDiasArt506.valor)

/-- Art. 507 CT: calificación de huelga solidaria como ilícita en los supuestos del inciso segundo del Art. 513. -/
def huelgaSolidariaIlicitaArt507 (actosViolentosOPerjuiciosConsideracion : Bool) : Bool :=
  actosViolentosOPerjuiciosConsideracion

/-- Art. 508 CT: sujeción de huelga solidaria en sector público y servicios públicos a este Capítulo y al Art. 514. -/
def huelgaSolidariaServicioPublicoValidaArt508
    (cumpleCapitulo cumplePlazoArt514 : Bool) : Bool :=
  cumpleCapitulo && cumplePlazoArt514

/-- Art. 509 CT: exclusión de la garantía de estabilidad del Art. 503 para los huelguistas solidarios. -/
def tieneEstabilidadArt503EnSolidariaArt509 (esHuelguistaSolidario : Bool) : Bool :=
  !esHuelguistaSolidario

/-- Art. 510 CT: responsabilidad civil y penal de autores, cómplices y encubridores por actos violentos. -/
def responsableCivilYPenalViolenciaArt510 (esAutorCompliceOEncubridor : Bool) : Bool :=
  esAutorCompliceOEncubridor

/-- Art. 511 CT: efecto meramente suspensivo de la huelga sobre el contrato de trabajo sin extinción. -/
def contratoExtinguidoPorHuelgaArt511 (_enHuelga : Bool) : Bool :=
  false

/-- Art. 512 CT: representación sindical en conflicto por comité de empresa o comité especial supletorio. -/
def comiteEspecialRepresentacionValidoArt512
    (existeComiteEmpresa : Bool) (miembrosEspecial totalTrabajadores : Nat) : Bool :=
  existeComiteEmpresa || declaratoriaHuelgaAutorizadaArt498 false miembrosEspecial totalTrabajadores

/-- Art. 513 CT: ilicitud de huelga por violencia contra personas o perjuicios de consideración a propiedades. -/
def huelgaEsIlicitaArt513
    (actosViolentosPersonas perjuiciosConsideracionPropiedades : Bool) : Bool :=
  actosViolentosPersonas || perjuiciosConsideracionPropiedades

/-- Art. 514 CT: plazo previo obligatorio de `20` días entre notificación y suspensión en sector/servicios públicos. -/
def plazoPreavisoHuelgaServicioPublicoDiasArt514 : Dias := ⟨20⟩

def suspensionServicioPublicoValidaArt514
    (esEntidadOServicioPublico : Bool) (diasDesdeNotificacionEmpleador : Dias) : Bool :=
  !esEntidadOServicioPublico ||
  decide (diasDesdeNotificacionEmpleador.valor ≥ plazoPreavisoHuelgaServicioPublicoDiasArt514.valor)

/-- Art. 515 CT: acuerdo de servicios mínimos dentro de `48` horas con al menos `20 %` (`2000` bps) del plantel. -/
def plazoAcuerdoServiciosMinimosHorasArt515 : Horas := ⟨48⟩
def minPlantelServiciosMinimosBpsArt515 : PuntosBase := ⟨2000⟩

def cumpleServiciosMinimosHuelgaArt515
    (horasAcuerdo : Horas) (trabajadoresEnServicioMinimo totalPlantel : Nat) : Bool :=
  totalPlantel > 0 &&
  decide (horasAcuerdo.valor ≤ plazoAcuerdoServiciosMinimosHorasArt515.valor &&
    trabajadoresEnServicioMinimo * 10000 ≥ totalPlantel * minPlantelServiciosMinimosBpsArt515.valor)

/-- Art. 516 CT: inobservancia de Arts. 514–515 habilita entrega de locales, sustitutos y descuento salarial. -/
def procedeMedidasInobservanciaPublicaArt516 (observoArts514Y515 : Bool) : Bool :=
  !observoArts514Y515

/-- Art. 517 CT: facultades instructoras del presidente del tribunal excluyendo confesión, inspección y exhibición. -/
def actoInstruccionAdmitidoTribunalArt517 (esConfesionInspeccionOExhibicion : Bool) : Bool :=
  !esConfesionInspeccionOExhibicion

/-- Art. 518 CT: requisitos para Director Regional (abogado, derechos políticos, `≥ 5` años de ejercicio) y secretario. -/
def minAniosEjercicioDirectorRegionalArt518 : Anios := ⟨5⟩

def elegibleDirectorRegionalTrabajoArt518
    (enEjercicioDerechosPoliticos esAbogado : Bool) (aniosEjercicioProfesional : Anios) : Bool :=
  enEjercicioDerechosPoliticos && esAbogado &&
  decide (aniosEjercicioProfesional.valor ≥ minAniosEjercicioDirectorRegionalArt518.valor)

def elegibleSecretarioDRTArt518 (egresadoDerechoUniversidadEcuador : Bool) : Bool :=
  egresadoDerechoUniversidadEcuador

/-- Art. 519 CT: facultad de ordenar comparecencia conciliatoria inmediata ante reclamaciones previas a pliego. -/
def procedeComparecenciaConciliatoriaArt519 (puedeProvocarPliego : Bool) : Bool :=
  puedeProvocarPliego

/-- Art. 520 CT: deber obligatorio de terceros de comparecer, exhibir documentos y suministrar datos al tribunal. -/
def obligadoColaborarConTribunalArt520 (requeridoPorTribunal : Bool) : Bool :=
  requeridoPorTribunal

/-- Art. 521 CT: comisión unificadora de jurisprudencia contradictoria integrada por `3` miembros específicos. -/
def miembrosComisionUnificacionArt521 : Nat := 3

def comisionUnificacionIntegradaArt521
    (numMiembros : Nat) (delegadoCorteSuprema asesorJuridicoMRL profesorUniversitario : Bool) : Bool :=
  decide (numMiembros == miembrosComisionUnificacionArt521) &&
  delegadoCorteSuprema && asesorJuridicoMRL && profesorUniversitario

/-- Art. 522 CT: regulación de honorarios con apelación en `2` días y fallo del Subsecretario dentro de `2` días. -/
def plazoApelacionHonorariosDiasArt522 : Dias := ⟨2⟩
def plazoFalloHonorariosDiasArt522 : Dias := ⟨2⟩

def recursoHonorariosEnPlazoArt522 (diasApelacion diasFallo : Dias) : Bool :=
  decide (diasApelacion.valor ≤ plazoApelacionHonorariosDiasArt522.valor &&
    diasFallo.valor ≤ plazoFalloHonorariosDiasArt522.valor)

/-- Art. 523 CT: tipificación como concusión del cobro de emolumentos no fijados conforme al Art. 522. -/
def constituyeConcusionEmolumentoArt523 (fijadoConformeArt522 : Bool) : Bool :=
  !fijadoConformeArt522

/-- Art. 524 CT: destino de las multas recaudadas al incremento de fondos del Consejo Nacional de la Niñez y Adolescencia. -/
def destinoMultasColectivasValidoArt524 (acreditadoACNNA : Bool) : Bool :=
  acreditadoACNNA

/-- Art. 525 CT: definición legal del paro como suspensión del trabajo acordada por empleador o empleadores coligados. -/
def configuraParoPatronalArt525 (suspensionTrabajo acordadaPorEmpleadores : Bool) : Bool :=
  suspensionTrabajo && acordadaPorEmpleadores

/-- Art. 526 CT: obligación patronal de comunicación escrita motivada y solicitud de autorización al inspector. -/
def comunicacionParoValidaArt526 (porEscrito expresoMotivos solicitoAutorizacion : Bool) : Bool :=
  porEscrito && expresoMotivos && solicitoAutorizacion

/-- Art. 527 CT: prevención del inspector a los trabajadores dentro de `24` horas de recibida la comunicación. -/
def plazoPrevencionParoHorasArt527 : Horas := ⟨24⟩

def prevencionInspectorParoOportunaArt527 (horasDesdeRecepcion : Horas) : Bool :=
  decide (horasDesdeRecepcion.valor ≤ plazoPrevencionParoHorasArt527.valor)

/-- Art. 528 CT: término de `3` días para que los trabajadores contesten la comunicación de paro. -/
def plazoContestacionParoDiasArt528 : Dias := ⟨3⟩

def contestacionParoEnPlazoArt528 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ plazoContestacionParoDiasArt528.valor)

/-- Art. 529 CT: organización y trámite del Tribunal de Conciliación y Arbitraje en paro conforme reglas de huelga. -/
def tramiteTribunalParoValidoArt529 (sigueReglasParagrafoAnterior : Bool) : Bool :=
  sigueReglasParagrafoAnterior

/-- Art. 530 CT: prosecución en rebeldía si los trabajadores no contestan o no comparecen ante el tribunal. -/
def procedeRebeldiaParoArt530 (contestaron comparecieron : Bool) : Bool :=
  !contestaron || !comparecieron

/-- Art. 531 CT: causales taxativas que habilitan la declaratoria lícita del paro patronal. -/
def causalParoLicitoArt531 (c : CausalParoPatronalArt531) (unicoMedioOImprevista : Bool) : Bool :=
  match c with
  | .crisisConPeligroLiquidacionForzosa => unicoMedioOImprevista
  | .faltaImprevistaMateriaPrimaExtranjera => unicoMedioOImprevista

/-- Art. 532 CT: exigencia de que el fallo del tribunal determine la duración del paro autorizado. -/
def falloParoValidoArt532 (fijaDuracionParo : Bool) : Bool :=
  fijaDuracionParo

/-- Art. 533 CT: suspensión de contratos sin remuneración durante el paro debidamente autorizado. -/
def trabajadorCobraDuranteParoAutorizadoArt533 (paroDebidamenteAutorizado : Bool) : Bool :=
  !paroDebidamenteAutorizado

/-- Art. 534 CT: paro sin autorización o prolongado más allá del plazo fijado genera efectos de despido intempestivo. -/
def paroConfiguraDespidoIntempestivoArt534
    (debidamenteAutorizado : Bool) (diasEjecutados diasFijadosTribunal : Dias) : Bool :=
  !debidamenteAutorizado || decide (diasEjecutados.valor > diasFijadosTribunal.valor)

/-- Art. 535 CT: reanudación parcial con `3` publicaciones y `≥ 8` días de anticipación; sustitución tras `3` días sin justa causa. -/
def numPublicacionesReanudacionArt535 : Nat := 3
def anticipacionAvisoReanudacionDiasArt535 : Dias := ⟨8⟩
def diasPresentacionReanudacionArt535 : Dias := ⟨3⟩

def puedeSustituirEnReanudacionParoArt535
    (publicaciones : Nat) (diasAnticipacion diasAusencia : Dias) (comproboCausaJusta : Bool) : Bool :=
  decide (publicaciones ≥ numPublicacionesReanudacionArt535 &&
    diasAnticipacion.valor ≥ anticipacionAvisoReanudacionDiasArt535.valor &&
    diasAusencia.valor > diasPresentacionReanudacionArt535.valor) &&
  !comproboCausaJusta

/-- Art. 536 CT: responsabilidad penal por paro decretado fuera de casos legales o mediante falsedades. -/
def incurreResponsabilidadPenalParoArt536
    (fueraDeCasosOSinRequisitos conFalsedadOExprofeso : Bool) : Bool :=
  fueraDeCasosOSinRequisitos && conFalsedadOExprofeso

/-- Art. 537 CT: subsistencia de obligaciones de reanudar, pagar remuneraciones e indemnizar tras sanción penal. -/
def cumpleObligacionesPostSancionParoArt537
    (reanudoLabores pagoRemuneracionesPendientes indemnizoDespido : Bool) : Bool :=
  reanudoLabores && pagoRemuneracionesPendientes && indemnizoDespido

/-- Art. 538 CT: enumeración de órganos competentes para cumplimiento de normas del Código. -/
def esOrganoLaboralCompetenteArt538 (o : OrganoLaboralRepublicaArt538) : Bool :=
  match o with
  | .ministerioTrabajo => true
  | .direccionesRegionalesTrabajo => true
  | .mediacionLaboral => true
  | .juzgadosYTribunalesTrabajo => true
  | .empleoYRecursosHumanos => true
  | .otrosOrganismosCodigo => true

/-- Art. 539 CT: rectoría ministerial en seguridad laboral y competencia territorial de las Direcciones Regionales. -/
def direccionRegionalCompetenteArt539 (p : ProvinciaEcuadorArt486) : SedeTribunalSuperiorArt486 :=
  sedeTribunalSuperiorPorProvinciaArt486 p

/-- Art. 540 CT: sujeción de las Direcciones Regionales a dependencia y aprobación del Ministerio del Trabajo. -/
def planONormaDRTAprobadoArt540 (aprobadoPorMRL : Bool) : Bool :=
  aprobadoPorMRL

/-- Art. 541 CT: formulación anual (`1` vez por año) del plan de labores e investigación socioeconómica de DRT. -/
def periodicidadPlanLaboresDRTAniosArt541 : Anios := ⟨1⟩

def cumplePlanAnualDRTArt541 (mesesDesdeUltimoPlan : Meses) (investigoCondiciones : Bool) : Bool :=
  investigoCondiciones && decide (mesesDesdeUltimoPlan.valor ≤ periodicidadPlanLaboresDRTAniosArt541.valor * 12)

/-- Art. 542 CT: atribuciones legales taxativas de las Direcciones Regionales del Trabajo. -/
def esAtribucionDRTArt542 (a : AtribucionDRTArt542) : Bool :=
  match a with
  | .absolverConsultas => true
  | .unificarJurisprudenciaAdministrativa => true
  | .controlarInspectorias => true
  | .dictarNormasInspectores => true
  | .visitarCentrosTrabajo => true
  | .formularProyectosNormativos => true
  | .imponerSanciones => true
  | .intervenirEnOrganismos => true
  | .arbitrarVoluntariamente => true
  | .verificarCertificadosMenores => true
  | .otrasLegales => true

/-- Art. 543 CT: dependencias orgánicas integrantes de las Direcciones Regionales del Trabajo. -/
def esDependenciaDRTArt543 (d : DependenciaDRTArt543) : Bool :=
  match d with
  | .inspeccion => true
  | .estadistica => true
  | .seguridadEHigieneTrabajo => true
  | .servicioSocialLaboral => true
  | .organizacionesLaborales => true
  | .otrasCreadas => true

/-- Art. 544 CT: ámbito jurisdiccional provincial de los inspectores del trabajo. -/
def inspectorTieneAmbitoProvincialArt544 (esInspectorTrabajo : Bool) : Bool :=
  esInspectorTrabajo

/-- Art. 545 CT: atribuciones de inspectores, incluyendo sanciones, reparación y protección frente a violencia/acoso laboral. -/
def inspectorEjerceAtribucionValidaArt545
    (a : AtribucionInspectorArt545) (garantizaInocenciaSiAutorIndeterminado : Bool) : Bool :=
  match a with
  | .emitirComunicadoPublicoDigitalAcoso => garantizaInocenciaSiAutorIndeterminado
  | _ => true

/-- Art. 546 CT: responsabilidad civil y penal de inspectores por divulgación maliciosa de secretos de fabricación. -/
def inspectorResponsableDivulgacionArt546 (divulgoSecretos formaMaliciosa : Bool) : Bool :=
  divulgoSecretos && formaMaliciosa

/-- Art. 547 CT: sanción por extralimitación de inspectores: multa de USD `4` y destitución si media parcialidad o malicia. -/
def multaExtralimitacionInspectorUSDArt547 : DolaresUSD := ⟨4⟩

def sancionInspectorExtralimitadoValidaArt547
    (multaAplicada : DolaresUSD) (actuoConParcialidadOMalicia fueDestituido : Bool) : Bool :=
  decide (multaAplicada.valor == multaExtralimitacionInspectorUSDArt547.valor) &&
  (!actuoConParcialidadOMalicia || fueDestituido)

/-- Art. 548 CT: registros obligatorios comprendidos en la estadística del trabajo. -/
def esRegistroEstadisticaArt548 (r : RegistroEstadisticaArt548) : Bool :=
  match r with
  | .sindicatosYAsociaciones => true
  | .empresasFabricasYTalleres => true
  | .riesgosYConflictosColectivos => true

/-- Art. 549 CT: organización jerárquica del servicio de estadística y remisión a oficina central en Quito. -/
def estructuraEstadisticaValidaArt549 (remiteDatosAOficinaCentralQuito : Bool) : Bool :=
  remiteDatosAOficinaCentralQuito

/-- Art. 550 CT: potestad de dirección, inspección y centralización de la oficina central de estadística. -/
def centralizaEstadisticaOficinaCentralArt550 (esOficinaCentral : Bool) : Bool :=
  esOficinaCentral

/-- Art. 551 CT: siete ramas económicas comprendidas en el servicio de estadística del trabajo. -/
def esRamaEstadisticaArt551 (r : RamaEstadisticaArt551) : Bool :=
  match r with
  | .agricultura => true
  | .industrias => true
  | .comercio => true
  | .transportes => true
  | .trabajoADomicilio => true
  | .servicioDomestico => true
  | .artesanos => true

/-- Art. 552 CT: prohibición a funcionarios de estadística de intervenir en huelgas o proponer condiciones inferiores. -/
def actuacionFuncionarioEstadisticaValidaArt552
    (intervinoEnHuelga propusoCondicionesInferiores : Bool) : Bool :=
  !intervinoEnHuelga && !propusoCondicionesInferiores

/-- Art. 553 CT: adscripción a DRTs y dirección por médicos especialistas de los Departamentos de Seguridad e Higiene. -/
def deptoSeguridadEHigieneIntegradoArt553
    (adscritoADRT aCargoMedicoEspecialista : Bool) : Bool :=
  adscritoADRT && aCargoMedicoEspecialista

/-- Art. 554 CT: funciones de los Departamentos de Seguridad e Higiene y aprobación DRT de instrucciones a inspectores. -/
def ejercicioFuncionDeptoSHValidoArt554
    (f : FuncionDeptoSHArt554) (instruccionAprobadaPorDRT : Bool) : Bool :=
  match f with
  | .formularInstruccionesAInspectores => instruccionAprobadaPorDRT
  | _ => true

/-- Art. 555 CT: competencias de la Dirección y Subdirecciones de Mediación Laboral. -/
def esCompetenciaMediacionLaboralArt555 (f : FuncionMediacionLaboralArt555) : Bool :=
  match f with
  | .programasContactoPartes => true
  | .mediacionObligatoria => true
  | .mediacionPreviaConflicto => true
  | .impulsarNegociacionColectiva => true
  | .propenderTratoExtrajudicial => true
  | .coordinarConDRTs => true

/-- Art. 556 CT: atribuciones de la Dirección de Empleo y Recursos Humanos. -/
def esAtribucionEmpleoRHArt556 (f : FuncionEmpleoRHArt556) : Bool :=
  match f with
  | .orientarFuerzaLaboral => true
  | .promoverPoliticaEmpleoColocacion => true
  | .seleccionarMigracionesLaborales => true
  | .registrarOcupadosYDesocupados => true
  | .otrasLegales => true

/-- Art. 557 CT: carácter público y gratuito (`0` centavos) del servicio de colocación y sus cuatro fines. -/
def servicioColocacionValidoArt557 (esPublico : Bool) (tarifaCobrada : CentavosUSD) : Bool :=
  esPublico && decide (tarifaCobrada.valor == 0)

/-- Art. 558 CT: deber de facilitar datos de colocación y supervigilancia estatal sobre oficinas privadas. -/
def cumpleRegimenColocacionArt558 (facilitoDatosPedidos oficinaPrivadaSupervigilada : Bool) : Bool :=
  facilitoDatosPedidos && oficinaPrivadaSupervigilada

/-- Art. 559 CT: función compensadora de movilidad laboral ante desequilibrios locales entre oferta y demanda. -/
def procedeFuncionCompensadoraEmpleoArt559
    (ofertaYDemandaNoCubiertasEnLocalidad : Bool) : Bool :=
  ofertaYDemandaNoCubiertasEnLocalidad

/-- Art. 561 CT: comisión asesora de colocación integrada por `3` miembros (Concejo Cantonal, empleadores y trabajadores). -/
def miembrosComisionAsesoraColocacionArt561 : Nat := 3

def comisionAsesoraColocacionValidaArt561
    (numMiembros : Nat) (delegadoConcejo repEmpleadores repTrabajadores : Bool) : Bool :=
  decide (numMiembros == miembrosComisionAsesoraColocacionArt561) &&
  delegadoConcejo && repEmpleadores && repTrabajadores

/-- Art. 565 CT: atribución jurisdiccional a Juzgados del Trabajo y Tribunales de Conciliación y Arbitraje. -/
def organoJurisdiccionalLaboralValidoArt565 (esJuzgadoOTribunalConciliacion : Bool) : Bool :=
  esJuzgadoOTribunalConciliacion

/-- Art. 566 CT: competencia de Corte Nacional y Cortes Provinciales por vía de recursos legales. -/
def competenciaCorteSuperiorValidaArt566 (conoceEnVirtudDeRecurso : Bool) : Bool :=
  conoceEnVirtudDeRecurso

/-- Art. 571 CT: alegación de incompetencia del juez únicamente como excepción previa en juicios de trabajo. -/
def alegacionIncompetenciaAdmisibleArt571 (alegadaComoExcepcionPrevia : Bool) : Bool :=
  alegadaComoExcepcionPrevia

/-- Art. 573 CT: competencia exclusiva de autoridades y trámite del Código sobre controversias laborales. -/
def sometidoAJurisdiccionYTramiteCodigoArt573 (esControversiaContratoORelacion : Bool) : Bool :=
  esControversiaContratoORelacion

/-- Art. 575 CT: sustanciación de controversias individuales de trabajo en procedimiento sumario conforme COGEP. -/
def procedimientoControversiaIndividualValidoArt575 (tramiteSumarioCOGEP : Bool) : Bool :=
  tramiteSumarioCOGEP

/-- Art. 577 CT: anuncio y práctica de prueba COGEP e informes/certificaciones con derecho a inspección a costa de parte. -/
def pruebaInformeEntidadAdmisibleArt577
    (anunciadoConformeCOGEP solicitaInspeccionACostaPropia : Bool) : Bool :=
  anunciadoConformeCOGEP && solicitaInspeccionACostaPropia

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque06 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-477", categoria := .regla_determinista, resumen := "Fuerza ejecutoria del acta de conciliación suscrita por los concurrentes.", funcionesAsociadas := ["acuerdoConciliacionEjecutorioArt477"] }
  , { unidadId := "art-478", categoria := .regla_derrotable, resumen := "Prohibición de exigir remoción de reclamantes salvo atentado contra personas o bienes.", funcionesAsociadas := ["condicionRemocionAdmisibleArt478"] }
  , { unidadId := "art-479", categoria := .regla_determinista, resumen := "Término improrrogable de prueba de 6 días y plazo de fallo dentro de 3 días.", funcionesAsociadas := ["terminoPruebaConflictoDiasArt479", "plazoFalloConflictoDiasArt479", "etapaPruebaYFalloEnPlazoArt479"] }
  , { unidadId := "art-480", categoria := .regla_determinista, resumen := "Quórum mínimo de 3 vocales, 3 votos conformes y presencia obligatoria del presidente.", funcionesAsociadas := ["quorumMinVocalesArt480", "votosConformesMinArt480", "tribunalPuedeSesionarYResolverArt480"] }
  , { unidadId := "art-481", categoria := .regla_determinista, resumen := "Término de 2 días para aclaración/ampliación o apelación sin recurso de hecho ni adhesión.", funcionesAsociadas := ["terminoAclaracionYApelacionDiasArt481", "recursoPrimeraInstanciaAdmisibleArt481"] }
  , { unidadId := "art-482", categoria := .regla_determinista, resumen := "Concesión y elevación del recurso dentro de 2 días sin recurso contra la concesión.", funcionesAsociadas := ["plazoElevacionApelacionDiasArt482", "elevacionApelacionValidaArt482"] }
  , { unidadId := "art-483", categoria := .regla_determinista, resumen := "Ejecutoriedad del fallo por falta de interposición de recurso en término legal.", funcionesAsociadas := ["falloQuedaEjecutoriadoArt483"] }
  , { unidadId := "art-484", categoria := .regla_determinista, resumen := "No suspensión de sustanciación de conflictos colectivos durante vacancia judicial.", funcionesAsociadas := ["suspendeTramiteEnVacanciaJudicialArt484"] }
  , { unidadId := "art-485", categoria := .regla_determinista, resumen := "Exigencia de mayoría absoluta en votación secreta para apelación de huelguistas.", funcionesAsociadas := ["umbralMayoriaAbsolutaBpsArt485", "apelacionHuelguistasValidaArt485"] }
  , { unidadId := "art-486", categoria := .definicion, resumen := "Sedes y jurisdicción provincial de los cuatro Tribunales Superiores de Conciliación y Arbitraje.", funcionesAsociadas := ["SedeTribunalSuperiorArt486", "ProvinciaEcuadorArt486", "sedeTribunalSuperiorPorProvinciaArt486"] }
  , { unidadId := "art-487", categoria := .regla_determinista, resumen := "Integración de Tribunales Superiores con 2 vocales y 2 suplentes por parte y subrogante abogado.", funcionesAsociadas := ["vocalesPorParteSuperiorArt487", "suplentesPorParteSuperiorArt487", "tribunalSuperiorIntegradoArt487"] }
  , { unidadId := "art-488", categoria := .regla_determinista, resumen := "Trámite de segunda instancia: 48h vocales, 24h posesión, 48h audiencia, 3d fallo y 2d aclaración.", funcionesAsociadas := ["plazoDesignacionVocalesSupHorasArt488", "plazoPosesionVocalesSupHorasArt488", "plazoAudienciaSupHorasArt488", "plazoFalloSupDiasArt488", "plazoAclaracionSupDiasArt488", "tramiteSegundaInstanciaEnPlazoArt488"] }
  , { unidadId := "art-489", categoria := .regla_determinista, resumen := "Efecto generalmente obligatorio de fallos ejecutoriados y actas como contrato colectivo.", funcionesAsociadas := ["tieneEfectoContratoColectivoArt489"] }
  , { unidadId := "art-490", categoria := .estandar_abierto { unidadId := "art-490", conceptoIndeterminado := "Prohibición de sacrificar la justicia a la sola omisión de formalidades legales", motivoAbstencion := "Principio antiformalista de ponderación judicial sobre suficiencia procesal frente a vicios de forma.", autoridadInterprete := "Tribunales de Conciliación y Arbitraje / Jueces del Trabajo" }, resumen := "Principio abierto que prohíbe sacrificar la justicia por la sola omisión de formalidades.", funcionesAsociadas := [] }
  , { unidadId := "art-491", categoria := .regla_determinista, resumen := "Ejecución de fallos y actas colectivas por presidentes de primera instancia conforme COGEP.", funcionesAsociadas := ["competenteEjecucionColectivaArt491"] }
  , { unidadId := "art-492", categoria := .regla_mixta, resumen := "Multas coercitivas graduadas por incumplimiento de obligaciones sin extinguir la prestación.", funcionesAsociadas := ["subsisteObligacionTrasMultaCoercitivaArt492"] }
  , { unidadId := "art-493", categoria := .regla_derrotable, resumen := "Preferencia y cancelación de embargo no laboral previo salvo juicio de alimentos legales.", funcionesAsociadas := ["prevaleceEmbargoLaboralColectivoArt493"] }
  , { unidadId := "art-494", categoria := .regla_determinista, resumen := "Destitución del Registrador que omita cancelar embargo previo o inscribir el embargo laboral.", funcionesAsociadas := ["procedeDestitucionRegistradorArt494"] }
  , { unidadId := "art-495", categoria := .regla_determinista, resumen := "Postura de trabajadores imputada al crédito sin consignar 10 %, salvo sobre exceso del avalúo.", funcionesAsociadas := ["porcentajeConsignacionPosturaBpsArt495", "consignacionPosturaTrabajadorCentavosArt495"] }
  , { unidadId := "art-496", categoria := .regla_derrotable, resumen := "Insuspensión y no acumulación concursal de ejecución colectiva salvo efectivo o cheque certificado.", funcionesAsociadas := ["puedeSuspenderEjecucionColectivaArt496"] }
  , { unidadId := "art-497", categoria := .regla_derrotable, resumen := "Siete causales taxativas de huelga lícita (3 días tribunal, 2 inasistencias con 2 días hábiles).", funcionesAsociadas := ["CausalHuelgaArt497", "plazoFuncionamientoTribunalDiasArt497", "minInasistenciasEmpleadorHuelgaArt497", "diasHabilesEntreReunionesArt497", "causalHuelgaLicitaArt497"] }
  , { unidadId := "art-498", categoria := .regla_determinista, resumen := "Declaratoria de huelga reservada al comité de empresa o mitad más uno de trabajadores.", funcionesAsociadas := ["umbralMayoriaHuelgaBpsArt498", "declaratoriaHuelgaAutorizadaArt498"] }
  , { unidadId := "art-499", categoria := .regla_determinista, resumen := "Resguardo policial contra rompehuelgas y actas conjuntas de inventario y entrega-recepción.", funcionesAsociadas := ["protocoloPolicialEInventarioHuelgaArt499"] }
  , { unidadId := "art-500", categoria := .regla_determinista, resumen := "Facultad de huelguistas de permanecer en lugares de trabajo vigilados por la policía.", funcionesAsociadas := ["permanenciaHuelguistasPermitidaArt500"] }
  , { unidadId := "art-501", categoria := .regla_determinista, resumen := "Prohibición de reanudar labores durante la huelga con trabajadores sustitutos.", funcionesAsociadas := ["reanudacionConSustitutosPermitidaArt501"] }
  , { unidadId := "art-502", categoria := .definicion, resumen := "Cuatro modos taxativos de terminación de la huelga.", funcionesAsociadas := ["CausalTerminacionHuelgaArt502", "esCausalTerminacionHuelgaArt502"] }
  , { unidadId := "art-503", categoria := .regla_derrotable, resumen := "Reintegro tras huelga lícita y garantía de estabilidad de 1 año salvo Art. 172.", funcionesAsociadas := ["estabilidadPostHuelgaMesesArt503", "protegidoEstabilidadPostHuelgaArt503"] }
  , { unidadId := "art-504", categoria := .regla_derrotable, resumen := "Derecho a remuneración durante huelga salvo unanimidad, rechazo total o ilicitud.", funcionesAsociadas := ["cobraRemuneracionDuranteHuelgaArt504"] }
  , { unidadId := "art-505", categoria := .regla_determinista, resumen := "Reconocimiento de huelga solidaria sin obligación de pago de remuneraciones por el empleador.", funcionesAsociadas := ["empleadorPagaHuelgaSolidariaArt505"] }
  , { unidadId := "art-506", categoria := .regla_determinista, resumen := "Reglas de huelga solidaria: notificación en 24h, espera de 3 días y duración máxima de 3 días.", funcionesAsociadas := ["plazoNotifHuelgaSolidariaHorasArt506", "esperaInicioHuelgaSolidariaDiasArt506", "duracionMaxHuelgaSolidariaDiasArt506", "huelgaSolidariaEnReglaArt506"] }
  , { unidadId := "art-507", categoria := .regla_determinista, resumen := "Calificación de ilicitud de huelga solidaria por remisión al Art. 513 inciso segundo.", funcionesAsociadas := ["huelgaSolidariaIlicitaArt507"] }
  , { unidadId := "art-508", categoria := .regla_determinista, resumen := "Sujeción de huelga solidaria en entidades o servicios públicos al Art. 514.", funcionesAsociadas := ["huelgaSolidariaServicioPublicoValidaArt508"] }
  , { unidadId := "art-509", categoria := .regla_determinista, resumen := "Exclusión de la garantía de estabilidad del Art. 503 para huelguistas solidarios.", funcionesAsociadas := ["tieneEstabilidadArt503EnSolidariaArt509"] }
  , { unidadId := "art-510", categoria := .regla_determinista, resumen := "Responsabilidad civil y penal de autores, cómplices y encubridores por violencia.", funcionesAsociadas := ["responsableCivilYPenalViolenciaArt510"] }
  , { unidadId := "art-511", categoria := .regla_determinista, resumen := "Efecto únicamente suspensivo de la huelga respecto del contrato de trabajo.", funcionesAsociadas := ["contratoExtinguidoPorHuelgaArt511"] }
  , { unidadId := "art-512", categoria := .regla_determinista, resumen := "Representación por comité de empresa o comité especial con igual quórum y porcentaje.", funcionesAsociadas := ["comiteEspecialRepresentacionValidoArt512"] }
  , { unidadId := "art-513", categoria := .regla_mixta, resumen := "Ilicitud de la huelga solo por actos violentos o perjuicios de consideración a propiedades.", funcionesAsociadas := ["huelgaEsIlicitaArt513"] }
  , { unidadId := "art-514", categoria := .regla_determinista, resumen := "Espera de 20 días desde notificación para suspender labores en sector público o interés social.", funcionesAsociadas := ["plazoPreavisoHuelgaServicioPublicoDiasArt514", "suspensionServicioPublicoValidaArt514"] }
  , { unidadId := "art-515", categoria := .regla_determinista, resumen := "Convenio de servicios mínimos en 48 horas con permanencia no inferior al 20 % del plantel.", funcionesAsociadas := ["plazoAcuerdoServiciosMinimosHorasArt515", "minPlantelServiciosMinimosBpsArt515", "cumpleServiciosMinimosHuelgaArt515"] }
  , { unidadId := "art-516", categoria := .regla_determinista, resumen := "Entrega de locales, sustitutos y pérdida salarial por inobservancia de Arts. 514 y 515.", funcionesAsociadas := ["procedeMedidasInobservanciaPublicaArt516"] }
  , { unidadId := "art-517", categoria := .regla_derrotable, resumen := "Sustanciación de oficio por presidente salvo confesión, inspección judicial y exhibición.", funcionesAsociadas := ["actoInstruccionAdmitidoTribunalArt517"] }
  , { unidadId := "art-518", categoria := .regla_determinista, resumen := "Requisitos para Director Regional (abogado ≥5 años) y secretario (egresado derecho).", funcionesAsociadas := ["minAniosEjercicioDirectorRegionalArt518", "elegibleDirectorRegionalTrabajoArt518", "elegibleSecretarioDRTArt518"] }
  , { unidadId := "art-519", categoria := .regla_determinista, resumen := "Potestad de DRT e inspectores para ordenar comparecencia conciliatoria inmediata.", funcionesAsociadas := ["procedeComparecenciaConciliatoriaArt519"] }
  , { unidadId := "art-520", categoria := .regla_determinista, resumen := "Deber de colaboración documental y comparecencia de terceros bajo multa y fuerza pública.", funcionesAsociadas := ["obligadoColaborarConTribunalArt520"] }
  , { unidadId := "art-521", categoria := .regla_determinista, resumen := "Comisión tripartita (3 miembros) de unificación de jurisprudencia contradictoria.", funcionesAsociadas := ["miembrosComisionUnificacionArt521", "comisionUnificacionIntegradaArt521"] }
  , { unidadId := "art-522", categoria := .regla_determinista, resumen := "Regulación de honorarios con apelación y fallo en término de 2 días.", funcionesAsociadas := ["plazoApelacionHonorariosDiasArt522", "plazoFalloHonorariosDiasArt522", "recursoHonorariosEnPlazoArt522"] }
  , { unidadId := "art-523", categoria := .regla_determinista, resumen := "Delito de concusión por cobro de emolumentos no regulados conforme al Art. 522.", funcionesAsociadas := ["constituyeConcusionEmolumentoArt523"] }
  , { unidadId := "art-524", categoria := .regla_determinista, resumen := "Asignación del valor de multas colectivas al Consejo Nacional de la Niñez y Adolescencia.", funcionesAsociadas := ["destinoMultasColectivasValidoArt524"] }
  , { unidadId := "art-525", categoria := .definicion, resumen := "Definición legal del paro como suspensión del trabajo acordada por empleadores.", funcionesAsociadas := ["configuraParoPatronalArt525"] }
  , { unidadId := "art-526", categoria := .regla_determinista, resumen := "Comunicación escrita motivada y solicitud de autorización previa para el paro.", funcionesAsociadas := ["comunicacionParoValidaArt526"] }
  , { unidadId := "art-527", categoria := .regla_determinista, resumen := "Prevención del inspector a trabajadores dentro de 24 horas de recibida solicitud de paro.", funcionesAsociadas := ["plazoPrevencionParoHorasArt527", "prevencionInspectorParoOportunaArt527"] }
  , { unidadId := "art-528", categoria := .regla_determinista, resumen := "Término de 3 días para contestación de los trabajadores al paro patronal.", funcionesAsociadas := ["plazoContestacionParoDiasArt528", "contestacionParoEnPlazoArt528"] }
  , { unidadId := "art-529", categoria := .regla_determinista, resumen := "Integración y trámite del Tribunal de Conciliación y Arbitraje en caso de paro.", funcionesAsociadas := ["tramiteTribunalParoValidoArt529"] }
  , { unidadId := "art-530", categoria := .regla_determinista, resumen := "Tramitación en rebeldía ante falta de contestación o incomparecencia de trabajadores.", funcionesAsociadas := ["procedeRebeldiaParoArt530"] }
  , { unidadId := "art-531", categoria := .regla_determinista, resumen := "Dos causales taxativas legales para declarar el paro patronal.", funcionesAsociadas := ["CausalParoPatronalArt531", "causalParoLicitoArt531"] }
  , { unidadId := "art-532", categoria := .regla_determinista, resumen := "Obligación del fallo arbitral de fijar el tiempo de duración del paro.", funcionesAsociadas := ["falloParoValidoArt532"] }
  , { unidadId := "art-533", categoria := .regla_determinista, resumen := "Suspensión de contratos sin derecho a remuneración durante el paro autorizado.", funcionesAsociadas := ["trabajadorCobraDuranteParoAutorizadoArt533"] }
  , { unidadId := "art-534", categoria := .regla_determinista, resumen := "Equiparación a despido intempestivo del paro ilegal o prolongado tras el plazo.", funcionesAsociadas := ["paroConfiguraDespidoIntempestivoArt534"] }
  , { unidadId := "art-535", categoria := .regla_derrotable, resumen := "Readmisión en reanudación parcial: 3 avisos con 8 días de anticipación y espera de 3 días.", funcionesAsociadas := ["numPublicacionesReanudacionArt535", "anticipacionAvisoReanudacionDiasArt535", "diasPresentacionReanudacionArt535", "puedeSustituirEnReanudacionParoArt535"] }
  , { unidadId := "art-536", categoria := .regla_determinista, resumen := "Responsabilidad penal por paro fraudulento o fuera de los supuestos legales.", funcionesAsociadas := ["incurreResponsabilidadPenalParoArt536"] }
  , { unidadId := "art-537", categoria := .regla_determinista, resumen := "Subsistencia de obligaciones laborales de reanudar, pagar e indemnizar tras sanción penal.", funcionesAsociadas := ["cumpleObligacionesPostSancionParoArt537"] }
  , { unidadId := "art-538", categoria := .definicion, resumen := "Seis organismos encargados de la administración y cumplimiento de normas laborales.", funcionesAsociadas := ["OrganoLaboralRepublicaArt538", "esOrganoLaboralCompetenteArt538"] }
  , { unidadId := "art-539", categoria := .regla_determinista, resumen := "Rectoría ministerial de seguridad y jurisdicción provincial de las cuatro Direcciones Regionales.", funcionesAsociadas := ["direccionRegionalCompetenteArt539"] }
  , { unidadId := "art-540", categoria := .regla_determinista, resumen := "Dependencia ministerial de Direcciones Regionales y aprobación de normas y planes.", funcionesAsociadas := ["planONormaDRTAprobadoArt540"] }
  , { unidadId := "art-541", categoria := .regla_determinista, resumen := "Elaboración anual del plan de labores e investigación de condiciones obreras por DRT.", funcionesAsociadas := ["periodicidadPlanLaboresDRTAniosArt541", "cumplePlanAnualDRTArt541"] }
  , { unidadId := "art-542", categoria := .definicion, resumen := "Once atribuciones legales de las Direcciones Regionales del Trabajo.", funcionesAsociadas := ["AtribucionDRTArt542", "esAtribucionDRTArt542"] }
  , { unidadId := "art-543", categoria := .definicion, resumen := "Seis dependencias integrantes de las Direcciones Regionales del Trabajo.", funcionesAsociadas := ["DependenciaDRTArt543", "esDependenciaDRTArt543"] }
  , { unidadId := "art-544", categoria := .definicion, resumen := "Carácter provincial de la jurisdicción de los inspectores del trabajo.", funcionesAsociadas := ["inspectorTieneAmbitoProvincialArt544"] }
  , { unidadId := "art-545", categoria := .regla_determinista, resumen := "Trece atribuciones de inspectores incluyendo prevención, sanción y reparación de violencia y acoso.", funcionesAsociadas := ["AtribucionInspectorArt545", "inspectorEjerceAtribucionValidaArt545"] }
  , { unidadId := "art-546", categoria := .regla_determinista, resumen := "Responsabilidad civil y penal de inspectores por divulgación maliciosa de secretos industriales.", funcionesAsociadas := ["inspectorResponsableDivulgacionArt546"] }
  , { unidadId := "art-547", categoria := .regla_determinista, resumen := "Multa de USD 4 por extralimitación de inspectores y destitución por parcialidad o malicia.", funcionesAsociadas := ["multaExtralimitacionInspectorUSDArt547", "sancionInspectorExtralimitadoValidaArt547"] }
  , { unidadId := "art-548", categoria := .definicion, resumen := "Tres categorías de registros de la estadística del trabajo.", funcionesAsociadas := ["RegistroEstadisticaArt548", "esRegistroEstadisticaArt548"] }
  , { unidadId := "art-549", categoria := .regla_determinista, resumen := "Organización territorial del servicio de estadística y remisión a oficina central.", funcionesAsociadas := ["estructuraEstadisticaValidaArt549"] }
  , { unidadId := "art-550", categoria := .regla_determinista, resumen := "Dirección, inspección y centralización estadística por la oficina central.", funcionesAsociadas := ["centralizaEstadisticaOficinaCentralArt550"] }
  , { unidadId := "art-551", categoria := .definicion, resumen := "Siete ramas productivas cubiertas por el servicio de estadística laboral.", funcionesAsociadas := ["RamaEstadisticaArt551", "esRamaEstadisticaArt551"] }
  , { unidadId := "art-552", categoria := .regla_determinista, resumen := "Abstención en huelgas y prohibición de proponer condiciones inferiores por estadística.", funcionesAsociadas := ["actuacionFuncionarioEstadisticaValidaArt552"] }
  , { unidadId := "art-553", categoria := .regla_determinista, resumen := "Adscripción y dirección médica especializada de Departamentos de Seguridad e Higiene.", funcionesAsociadas := ["deptoSeguridadEHigieneIntegradoArt553"] }
  , { unidadId := "art-554", categoria := .regla_determinista, resumen := "Cuatro funciones de Departamentos de Seguridad e Higiene y aprobación DRT de instrucciones.", funcionesAsociadas := ["FuncionDeptoSHArt554", "ejercicioFuncionDeptoSHValidoArt554"] }
  , { unidadId := "art-555", categoria := .definicion, resumen := "Seis competencias de la Dirección y Subdirecciones de Mediación Laboral.", funcionesAsociadas := ["FuncionMediacionLaboralArt555", "esCompetenciaMediacionLaboralArt555"] }
  , { unidadId := "art-556", categoria := .definicion, resumen := "Cinco competencias de la Dirección de Empleo y Recursos Humanos.", funcionesAsociadas := ["FuncionEmpleoRHArt556", "esAtribucionEmpleoRHArt556"] }
  , { unidadId := "art-557", categoria := .regla_determinista, resumen := "Servicio de colocación público, gratuito y sus cuatro finalidades.", funcionesAsociadas := ["servicioColocacionValidoArt557"] }
  , { unidadId := "art-557-innum-1", categoria := .no_operativa, resumen := "Artículo innumerado derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-558", categoria := .regla_determinista, resumen := "Deber de proporcionar datos de colocación y supervigilancia sobre agencias privadas.", funcionesAsociadas := ["cumpleRegimenColocacionArt558"] }
  , { unidadId := "art-559", categoria := .regla_determinista, resumen := "Función compensadora de enlace y traslado laboral ante desequilibrios locales.", funcionesAsociadas := ["procedeFuncionCompensadoraEmpleoArt559"] }
  , { unidadId := "art-560", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-561", categoria := .regla_determinista, resumen := "Comisión asesora tripartita (3 miembros) en oficinas de colocación.", funcionesAsociadas := ["miembrosComisionAsesoraColocacionArt561", "comisionAsesoraColocacionValidaArt561"] }
  , { unidadId := "art-562", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-563", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-564", categoria := .no_operativa, resumen := "Atribución reglamentaria al Presidente de la República sin regla sustantiva evaluable.", funcionesAsociadas := [] }
  , { unidadId := "art-565", categoria := .regla_determinista, resumen := "Administración de justicia por Juzgados del Trabajo y Tribunales de Conciliación y Arbitraje.", funcionesAsociadas := ["organoJurisdiccionalLaboralValidoArt565"] }
  , { unidadId := "art-566", categoria := .regla_determinista, resumen := "Competencia de Corte Nacional y Cortes Provinciales por recursos procesales.", funcionesAsociadas := ["competenciaCorteSuperiorValidaArt566"] }
  , { unidadId := "art-567", categoria := .no_operativa, resumen := "Remisión pura de atribuciones al Capítulo De los Conflictos Colectivos.", funcionesAsociadas := [] }
  , { unidadId := "art-568", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-569", categoria := .no_operativa, resumen := "Remisión normativa pura a la Ley Orgánica de la Función Judicial.", funcionesAsociadas := [] }
  , { unidadId := "art-570", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-571", categoria := .regla_determinista, resumen := "Alegación exclusiva de incompetencia del juez como excepción previa.", funcionesAsociadas := ["alegacionIncompetenciaAdmisibleArt571"] }
  , { unidadId := "art-572", categoria := .no_operativa, resumen := "Remisión normativa pura al Código Orgánico General de Procesos en excusa y recusación.", funcionesAsociadas := [] }
  , { unidadId := "art-573", categoria := .regla_determinista, resumen := "Sujeción de controversias de contrato o relación laboral a autoridades y trámite del Código.", funcionesAsociadas := ["sometidoAJurisdiccionYTramiteCodigoArt573"] }
  , { unidadId := "art-574", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-575", categoria := .regla_determinista, resumen := "Sustanciación de controversias individuales en procedimiento sumario conforme COGEP.", funcionesAsociadas := ["procedimientoControversiaIndividualValidoArt575"] }
  , { unidadId := "art-576", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-577", categoria := .regla_determinista, resumen := "Medios probatorios COGEP e informes/certificaciones con derecho a inspección a costa de parte.", funcionesAsociadas := ["pruebaInformeEntidadAdmisibleArt577"] }
  , { unidadId := "art-578", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-579", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-580", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ct_b6_sin_consignacion_cuando_avaluo_no_excede_credito_art495 :
    ∀ (avaluo credito : CentavosUSD),
      avaluo.valor ≤ credito.valor →
      consignacionPosturaTrabajadorCentavosArt495 avaluo credito = ⟨0⟩ := by
  intro avaluo credito hle
  unfold consignacionPosturaTrabajadorCentavosArt495
  simp [hle]

theorem thm_ct_b6_huelga_no_extingue_contrato_art511 :
    ∀ (enHuelga : Bool), contratoExtinguidoPorHuelgaArt511 enHuelga = false := by
  intro enHuelga
  rfl

theorem thm_ct_b6_huelga_solidaria_sin_estabilidad_art509 :
    tieneEstabilidadArt503EnSolidariaArt509 true = false := by
  rfl

theorem thm_ct_b6_vacancia_judicial_no_suspende_conflicto_art484 :
    ∀ (vacancia : Bool), suspendeTramiteEnVacanciaJudicialArt484 vacancia = false := by
  intro vacancia
  rfl

theorem thm_ct_b6_paro_no_autorizado_equivale_despido_art534 :
    ∀ (d1 d2 : Dias), paroConfiguraDespidoIntempestivoArt534 false d1 d2 = true := by
  intro d1 d2
  rfl

theorem thm_ct_b6_incompetencia_solo_excepcion_previa_art571 :
    alegacionIncompetenciaAdmisibleArt571 false = false := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    acuerdoConciliacionEjecutorioArt477 true = true ∧
    condicionRemocionAdmisibleArt478 false = false ∧
    etapaPruebaYFalloEnPlazoArt479 ⟨5⟩ ⟨3⟩ = true ∧
    etapaPruebaYFalloEnPlazoArt479 ⟨6⟩ ⟨3⟩ = true ∧
    etapaPruebaYFalloEnPlazoArt479 ⟨7⟩ ⟨3⟩ = false ∧
    etapaPruebaYFalloEnPlazoArt479 ⟨6⟩ ⟨2⟩ = true ∧
    etapaPruebaYFalloEnPlazoArt479 ⟨6⟩ ⟨4⟩ = false ∧
    tribunalPuedeSesionarYResolverArt480 true 2 3 = false ∧
    tribunalPuedeSesionarYResolverArt480 true 3 3 = true ∧
    tribunalPuedeSesionarYResolverArt480 true 4 3 = true ∧
    tribunalPuedeSesionarYResolverArt480 true 3 2 = false ∧
    tribunalPuedeSesionarYResolverArt480 true 3 4 = true ∧
    recursoPrimeraInstanciaAdmisibleArt481 true false ⟨1⟩ = true ∧
    recursoPrimeraInstanciaAdmisibleArt481 true false ⟨2⟩ = true ∧
    recursoPrimeraInstanciaAdmisibleArt481 true false ⟨3⟩ = false ∧
    elevacionApelacionValidaArt482 true ⟨1⟩ false = true ∧
    elevacionApelacionValidaArt482 true ⟨2⟩ false = true ∧
    elevacionApelacionValidaArt482 true ⟨3⟩ false = false ∧
    falloQuedaEjecutoriadoArt483 false = true ∧
    suspendeTramiteEnVacanciaJudicialArt484 true = false ∧
    apelacionHuelguistasValidaArt485 5000 10000 true = false ∧
    apelacionHuelguistasValidaArt485 5001 10000 true = true := by
  decide

example :
    sedeTribunalSuperiorPorProvinciaArt486 .pichincha = .quito ∧
    sedeTribunalSuperiorPorProvinciaArt486 .guayas = .guayaquil ∧
    sedeTribunalSuperiorPorProvinciaArt486 .azuay = .cuenca ∧
    sedeTribunalSuperiorPorProvinciaArt486 .tungurahua = .ambato ∧
    tribunalSuperiorIntegradoArt487 true 2 2 2 2 = true ∧
    tribunalSuperiorIntegradoArt487 true 1 2 2 2 = false ∧
    tribunalSuperiorIntegradoArt487 true 3 2 2 2 = false ∧
    tribunalSuperiorIntegradoArt487 true 2 2 1 2 = false ∧
    tribunalSuperiorIntegradoArt487 true 2 2 3 2 = false ∧
    tramiteSegundaInstanciaEnPlazoArt488 ⟨47⟩ ⟨24⟩ ⟨48⟩ ⟨3⟩ ⟨2⟩ = true ∧
    tramiteSegundaInstanciaEnPlazoArt488 ⟨48⟩ ⟨24⟩ ⟨48⟩ ⟨3⟩ ⟨2⟩ = true ∧
    tramiteSegundaInstanciaEnPlazoArt488 ⟨49⟩ ⟨24⟩ ⟨48⟩ ⟨3⟩ ⟨2⟩ = false ∧
    tramiteSegundaInstanciaEnPlazoArt488 ⟨48⟩ ⟨23⟩ ⟨48⟩ ⟨3⟩ ⟨2⟩ = true ∧
    tramiteSegundaInstanciaEnPlazoArt488 ⟨48⟩ ⟨25⟩ ⟨48⟩ ⟨3⟩ ⟨2⟩ = false ∧
    tramiteSegundaInstanciaEnPlazoArt488 ⟨48⟩ ⟨24⟩ ⟨47⟩ ⟨3⟩ ⟨2⟩ = true ∧
    tramiteSegundaInstanciaEnPlazoArt488 ⟨48⟩ ⟨24⟩ ⟨49⟩ ⟨3⟩ ⟨2⟩ = false ∧
    tramiteSegundaInstanciaEnPlazoArt488 ⟨48⟩ ⟨24⟩ ⟨48⟩ ⟨2⟩ ⟨2⟩ = true ∧
    tramiteSegundaInstanciaEnPlazoArt488 ⟨48⟩ ⟨24⟩ ⟨48⟩ ⟨4⟩ ⟨2⟩ = false ∧
    tramiteSegundaInstanciaEnPlazoArt488 ⟨48⟩ ⟨24⟩ ⟨48⟩ ⟨3⟩ ⟨1⟩ = true ∧
    tramiteSegundaInstanciaEnPlazoArt488 ⟨48⟩ ⟨24⟩ ⟨48⟩ ⟨3⟩ ⟨3⟩ = false ∧
    tieneEfectoContratoColectivoArt489 true = true ∧
    competenteEjecucionColectivaArt491 true = true ∧
    subsisteObligacionTrasMultaCoercitivaArt492 true true = true := by
  decide

example :
    prevaleceEmbargoLaboralColectivoArt493 false = true ∧
    procedeDestitucionRegistradorArt494 true false true = true ∧
    consignacionPosturaTrabajadorCentavosArt495 ⟨20000⟩ ⟨10000⟩ = ⟨1000⟩ ∧
    puedeSuspenderEjecucionColectivaArt496 true = true ∧
    causalHuelgaLicitaArt497 .faltaOrganizacionOFuncionamientoTribunal ⟨2⟩ ⟨0⟩ 0 false = false ∧
    causalHuelgaLicitaArt497 .faltaOrganizacionOFuncionamientoTribunal ⟨3⟩ ⟨0⟩ 0 false = false ∧
    causalHuelgaLicitaArt497 .faltaOrganizacionOFuncionamientoTribunal ⟨4⟩ ⟨0⟩ 0 false = true ∧
    causalHuelgaLicitaArt497 .inasistenciasEmpleadorMediacion ⟨0⟩ ⟨1⟩ 2 false = false ∧
    causalHuelgaLicitaArt497 .inasistenciasEmpleadorMediacion ⟨0⟩ ⟨2⟩ 1 false = false ∧
    causalHuelgaLicitaArt497 .inasistenciasEmpleadorMediacion ⟨0⟩ ⟨2⟩ 2 false = true ∧
    causalHuelgaLicitaArt497 .inasistenciasEmpleadorMediacion ⟨0⟩ ⟨3⟩ 3 false = true ∧
    declaratoriaHuelgaAutorizadaArt498 false 5000 10000 = false ∧
    declaratoriaHuelgaAutorizadaArt498 false 5001 10000 = true ∧
    protocoloPolicialEInventarioHuelgaArt499 true true true = true ∧
    permanenciaHuelguistasPermitidaArt500 true true = true ∧
    reanudacionConSustitutosPermitidaArt501 true = false ∧
    esCausalTerminacionHuelgaArt502 .arregloDirecto = true ∧
    protegidoEstabilidadPostHuelgaArt503 false false ⟨11⟩ = true ∧
    protegidoEstabilidadPostHuelgaArt503 false false ⟨12⟩ = true ∧
    protegidoEstabilidadPostHuelgaArt503 false false ⟨13⟩ = false ∧
    cobraRemuneracionDuranteHuelgaArt504 false false false false = true := by
  decide

example :
    empleadorPagaHuelgaSolidariaArt505 true = false ∧
    huelgaSolidariaEnReglaArt506 ⟨23⟩ ⟨3⟩ ⟨3⟩ = true ∧
    huelgaSolidariaEnReglaArt506 ⟨24⟩ ⟨3⟩ ⟨3⟩ = true ∧
    huelgaSolidariaEnReglaArt506 ⟨25⟩ ⟨3⟩ ⟨3⟩ = false ∧
    huelgaSolidariaEnReglaArt506 ⟨24⟩ ⟨2⟩ ⟨3⟩ = false ∧
    huelgaSolidariaEnReglaArt506 ⟨24⟩ ⟨4⟩ ⟨3⟩ = true ∧
    huelgaSolidariaEnReglaArt506 ⟨24⟩ ⟨3⟩ ⟨2⟩ = true ∧
    huelgaSolidariaEnReglaArt506 ⟨24⟩ ⟨3⟩ ⟨4⟩ = false ∧
    huelgaSolidariaIlicitaArt507 true = true ∧
    huelgaSolidariaServicioPublicoValidaArt508 true true = true ∧
    tieneEstabilidadArt503EnSolidariaArt509 false = true ∧
    responsableCivilYPenalViolenciaArt510 true = true ∧
    contratoExtinguidoPorHuelgaArt511 true = false ∧
    comiteEspecialRepresentacionValidoArt512 false 5001 10000 = true ∧
    huelgaEsIlicitaArt513 true false = true ∧
    suspensionServicioPublicoValidaArt514 true ⟨19⟩ = false ∧
    suspensionServicioPublicoValidaArt514 true ⟨20⟩ = true ∧
    suspensionServicioPublicoValidaArt514 true ⟨21⟩ = true ∧
    cumpleServiciosMinimosHuelgaArt515 ⟨47⟩ 2000 10000 = true ∧
    cumpleServiciosMinimosHuelgaArt515 ⟨48⟩ 2000 10000 = true ∧
    cumpleServiciosMinimosHuelgaArt515 ⟨49⟩ 2000 10000 = false ∧
    cumpleServiciosMinimosHuelgaArt515 ⟨48⟩ 1999 10000 = false ∧
    cumpleServiciosMinimosHuelgaArt515 ⟨48⟩ 2001 10000 = true := by
  decide

example :
    procedeMedidasInobservanciaPublicaArt516 false = true ∧
    actoInstruccionAdmitidoTribunalArt517 true = false ∧
    elegibleDirectorRegionalTrabajoArt518 true true ⟨4⟩ = false ∧
    elegibleDirectorRegionalTrabajoArt518 true true ⟨5⟩ = true ∧
    elegibleDirectorRegionalTrabajoArt518 true true ⟨6⟩ = true ∧
    elegibleSecretarioDRTArt518 true = true ∧
    procedeComparecenciaConciliatoriaArt519 true = true ∧
    obligadoColaborarConTribunalArt520 true = true ∧
    comisionUnificacionIntegradaArt521 2 true true true = false ∧
    comisionUnificacionIntegradaArt521 3 true true true = true ∧
    comisionUnificacionIntegradaArt521 4 true true true = false ∧
    recursoHonorariosEnPlazoArt522 ⟨1⟩ ⟨2⟩ = true ∧
    recursoHonorariosEnPlazoArt522 ⟨2⟩ ⟨2⟩ = true ∧
    recursoHonorariosEnPlazoArt522 ⟨3⟩ ⟨2⟩ = false ∧
    recursoHonorariosEnPlazoArt522 ⟨2⟩ ⟨1⟩ = true ∧
    recursoHonorariosEnPlazoArt522 ⟨2⟩ ⟨3⟩ = false ∧
    constituyeConcusionEmolumentoArt523 false = true ∧
    destinoMultasColectivasValidoArt524 true = true ∧
    configuraParoPatronalArt525 true true = true ∧
    comunicacionParoValidaArt526 true true true = true ∧
    prevencionInspectorParoOportunaArt527 ⟨23⟩ = true ∧
    prevencionInspectorParoOportunaArt527 ⟨24⟩ = true ∧
    prevencionInspectorParoOportunaArt527 ⟨25⟩ = false ∧
    contestacionParoEnPlazoArt528 ⟨2⟩ = true ∧
    contestacionParoEnPlazoArt528 ⟨3⟩ = true ∧
    contestacionParoEnPlazoArt528 ⟨4⟩ = false := by
  decide

example :
    tramiteTribunalParoValidoArt529 true = true ∧
    procedeRebeldiaParoArt530 false true = true ∧
    causalParoLicitoArt531 .crisisConPeligroLiquidacionForzosa true = true ∧
    falloParoValidoArt532 true = true ∧
    trabajadorCobraDuranteParoAutorizadoArt533 true = false ∧
    paroConfiguraDespidoIntempestivoArt534 true ⟨10⟩ ⟨10⟩ = false ∧
    paroConfiguraDespidoIntempestivoArt534 true ⟨11⟩ ⟨10⟩ = true ∧
    puedeSustituirEnReanudacionParoArt535 2 ⟨8⟩ ⟨4⟩ false = false ∧
    puedeSustituirEnReanudacionParoArt535 3 ⟨8⟩ ⟨4⟩ false = true ∧
    puedeSustituirEnReanudacionParoArt535 4 ⟨8⟩ ⟨4⟩ false = true ∧
    puedeSustituirEnReanudacionParoArt535 3 ⟨7⟩ ⟨4⟩ false = false ∧
    puedeSustituirEnReanudacionParoArt535 3 ⟨9⟩ ⟨4⟩ false = true ∧
    puedeSustituirEnReanudacionParoArt535 3 ⟨8⟩ ⟨2⟩ false = false ∧
    puedeSustituirEnReanudacionParoArt535 3 ⟨8⟩ ⟨3⟩ false = false ∧
    puedeSustituirEnReanudacionParoArt535 3 ⟨8⟩ ⟨4⟩ false = true ∧
    incurreResponsabilidadPenalParoArt536 true true = true ∧
    cumpleObligacionesPostSancionParoArt537 true true true = true ∧
    esOrganoLaboralCompetenteArt538 .ministerioTrabajo = true ∧
    direccionRegionalCompetenteArt539 .azuay = .cuenca ∧
    planONormaDRTAprobadoArt540 true = true ∧
    cumplePlanAnualDRTArt541 ⟨12⟩ true = true ∧
    cumplePlanAnualDRTArt541 ⟨24⟩ true = false ∧
    esAtribucionDRTArt542 .absolverConsultas = true ∧
    esDependenciaDRTArt543 .inspeccion = true := by
  decide

example :
    inspectorTieneAmbitoProvincialArt544 true = true ∧
    inspectorEjerceAtribucionValidaArt545 .emitirComunicadoPublicoDigitalAcoso true = true ∧
    inspectorResponsableDivulgacionArt546 true true = true ∧
    sancionInspectorExtralimitadoValidaArt547 ⟨3⟩ false false = false ∧
    sancionInspectorExtralimitadoValidaArt547 ⟨4⟩ false false = true ∧
    sancionInspectorExtralimitadoValidaArt547 ⟨5⟩ false false = false ∧
    esRegistroEstadisticaArt548 .sindicatosYAsociaciones = true ∧
    estructuraEstadisticaValidaArt549 true = true ∧
    centralizaEstadisticaOficinaCentralArt550 true = true ∧
    esRamaEstadisticaArt551 .agricultura = true ∧
    actuacionFuncionarioEstadisticaValidaArt552 false false = true ∧
    deptoSeguridadEHigieneIntegradoArt553 true true = true ∧
    ejercicioFuncionDeptoSHValidoArt554 .formularInstruccionesAInspectores true = true ∧
    esCompetenciaMediacionLaboralArt555 .mediacionObligatoria = true ∧
    esAtribucionEmpleoRHArt556 .orientarFuerzaLaboral = true ∧
    servicioColocacionValidoArt557 true ⟨0⟩ = true ∧
    cumpleRegimenColocacionArt558 true true = true ∧
    procedeFuncionCompensadoraEmpleoArt559 true = true ∧
    comisionAsesoraColocacionValidaArt561 2 true true true = false ∧
    comisionAsesoraColocacionValidaArt561 3 true true true = true ∧
    comisionAsesoraColocacionValidaArt561 4 true true true = false ∧
    organoJurisdiccionalLaboralValidoArt565 true = true ∧
    competenciaCorteSuperiorValidaArt566 true = true ∧
    alegacionIncompetenciaAdmisibleArt571 true = true ∧
    sometidoAJurisdiccionYTramiteCodigoArt573 true = true ∧
    procedimientoControversiaIndividualValidoArt575 true = true ∧
    pruebaInformeEntidadAdmisibleArt577 true true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque06
