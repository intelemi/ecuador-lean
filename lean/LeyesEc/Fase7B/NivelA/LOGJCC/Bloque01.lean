import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.LOGJCC.Bloque01

Formalización granular integral de las 94 unidades del Bloque01 de la
**Ley Orgánica de Garantías Jurisdiccionales y Control Constitucional (LOGJCC)**
(`ley-organica-de-garantias-jurisdiccionales-y-control-constitucional`):
- Normas generales, principios y reglas procesales comunes (Arts. 2–12, 14–18, 20–23, 25)
- Medidas cautelares (Arts. 26–38)
- Acción de Protección residual, Hábeas Corpus, Acceso a la Información Pública y Hábeas Data (Arts. 39, 43–51)
- Acción por Incumplimiento, Acción Extraordinaria de Protección y Justicia Indígena (Arts. 52–53, 55–59, 61–66)
- Repetición contra servidoras y servidores públicos (Arts. 67–73)
- Control abstracto de constitucionalidad, plazos, reducción de términos y control de reformas y referendos (Arts. 74–94, 97–105).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.LOGJCC.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-de-garantias-jurisdiccionales-y-control-constitucional"
def codigoPadre : String := "LOGJCC"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-14", "art-15", "art-16", "art-17", "art-18", "art-20"
  , "art-21", "art-22", "art-23", "art-25", "art-26", "art-27", "art-28", "art-29"
  , "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37"
  , "art-38", "art-39", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48"
  , "art-49", "art-50", "art-51", "art-52", "art-53", "art-55", "art-56", "art-57"
  , "art-58", "art-59", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66"
  , "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74"
  , "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82"
  , "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-97", "art-98", "art-99", "art-100"
  , "art-101", "art-102", "art-103", "art-104", "art-105"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Duración procesal en minutos (Art. 14 LOGJCC). -/
structure Minutos where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

/-- Art. 6 LOGJCC: garantías jurisdiccionales reguladas por el Título II. -/
inductive TipoGarantiaJurisdiccionalArt6 where
  | accionProteccion
  | habeasCorpus
  | accesoInformacionPublica
  | habeasData
  | accionPorIncumplimiento
  | accionExtraordinariaProteccion
  | accionExtraordinariaJusticiaIndigena
  deriving DecidableEq, Repr, BEq

/-- Art. 8 num. 2 LOGJCC: actuaciones procesales que deben reducirse a escrito. -/
inductive ActuacionProcesalArt8 where
  | demandaGarantia
  | calificacionDemanda
  | contestacionDemanda
  | sentenciaOAutoAcuerdoReparatorio
  | intervencionOralAudiencia
  deriving DecidableEq, Repr, BEq

/-- Art. 9 LOGJCC: sujetos legitimados en garantías jurisdiccionales. -/
inductive SujetoLegitimadoArt9 where
  | personaComunidadPuebloColectivo
  | representanteOApoderado
  | defensorDelPueblo
  | terceroSinAfectacionNiRepresentacion
  deriving DecidableEq, Repr, BEq

/-- Art. 43 num. 8 LOGJCC: categoría penal aplicable a la caducidad de prisión preventiva. -/
inductive TipoDelitoPrisionPreventivaArt43 where
  | sancionadoConPrision
  | sancionadoConReclusion
  deriving DecidableEq, Repr, BEq

/-- Art. 44 num. 1 y 4 LOGJCC: autoridad que ordenó la prisión preventiva. -/
inductive AutoridadOrdenPrisionArt44 where
  | juezGarantiasPenales
  | corteProvincial
  | corteNacional
  deriving DecidableEq, Repr, BEq

/-- Art. 44 num. 4 LOGJCC: órgano competente para conocer apelación en hábeas corpus. -/
inductive OrganoApelacionHC_Art44 where
  | salaConstitucionalCorteProvincial
  | presidenteCorteNacional
  | otraSalaEspecializadaCNJ
  deriving DecidableEq, Repr, BEq

/-- Art. 58 LOGJCC: decisiones impugnables mediante Acción Extraordinaria de Protección. -/
inductive TipoDecisionAEP_Art58 where
  | sentencia
  | autoDefinitivo
  | resolucionConFuerzaDeSentencia
  | providenciaTramiteNoDefinitiva
  deriving DecidableEq, Repr, BEq

/-- Art. 75 LOGJCC: materias sujetas a control abstracto ante la Corte Constitucional. -/
inductive MateriaControlAbstractoArt75 where
  | enmiendaOReformaConstitucional
  | resolucionAprobatoriaTratado
  | leyODecretoLeyUrgenciaEconomica
  | actoNormativoOAdministrativoGeneral
  | objecionPresidencialInconstitucionalidad
  | estadoDeExcepcion
  | tratadoInternacional
  | consultaPopularNoRevocatoriaMandato
  | consultaPopularRevocatoriaMandato
  | estatutoAutonomiaYReformas
  deriving DecidableEq, Repr, BEq

/-- Art. 99 LOGJCC: mecanismos de control de enmiendas, reformas y cambios constitucionales. -/
inductive MecanismoControlReformaConstArt99 where
  | dictamenProcedimiento
  | sentenciaConvocatoriaReferendo
  | sentenciaConstitucionalidadReforma
  deriving DecidableEq, Repr, BEq

/-- Art. 101 LOGJCC: vía de tramitación determinada en dictamen de procedimiento. -/
inductive ViaReformaConstitucionalArt101 where
  | asambleaConstituyenteArt444
  | enmiendaOReformaOrdinaria
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 2 LOGJCC: obligatoriedad del precedente constitucional (solo la Corte Constitucional
    puede alejarse explícita y argumentadamente garantizando progresividad) y prohibición
    absoluta de denegar justicia por oscuridad o falta de norma. -/
def puedeApartarsePrecedenteArt2
    (esCorteConstitucional explicitoYArgumentado garantizaProgresividad : Bool) : Bool :=
  esCorteConstitucional && explicitoYArgumentado && garantizaProgresividad

def prohibidoDenegarJusticiaArt2 (_hayOscuridadOFaltaDeNorma : Bool) : Bool :=
  true

/-- Art. 4 LOGJCC: principios procesales de doble instancia (salvo norma expresa en contrario),
    publicidad (salvo medidas para intimidad o seguridad del Estado) y prohibición de sacrificar
    la justicia por mera omisión de formalidades. -/
def procedimientoGarantiaValidoArt4
    (tieneDobleInstancia normaExpresaUnicaInstancia
     esPublico medidaReservaIntimidadOSeguridad
     sacrificaJusticiaPorFormalidad : Bool) : Bool :=
  (tieneDobleInstancia || normaExpresaUnicaInstancia) &&
  (esPublico || medidaReservaIntimidadOSeguridad) &&
  !sacrificaJusticiaPorFormalidad

/-- Art. 7 LOGJCC: competencia territorial en primera instancia, inadmisión por incompetencia,
    responsabilidad administrativa y penal si admite siendo incompetente, y turno en feriados. -/
def tramiteCompetenciaPrimeraInstanciaArt7
    (esCompetenteLugarActoOEfectos esJuezTurnoFeriado
     admitioDemanda inadmisionApelableCorteProvincial : Bool) : Bool :=
  let competente := esCompetenteLugarActoOEfectos || esJuezTurnoFeriado
  if competente then admitioDemanda
  else !admitioDemanda && inadmisionApelableCorteProvincial

def generaResponsabilidadJuezIncompetenteArt7 (esCompetente admitioYResolvio : Bool) : Bool :=
  !esCompetente && admitioYResolvio

/-- Art. 8 LOGJCC: actuaciones escritas taxativas, habilitación de todos los días y horas,
    prohibición de doble demanda, innecesariedad de patrocinio de abogado y apelación. -/
def debeReducirseAEscritoArt8 (act : ActuacionProcesalArt8) : Bool :=
  match act with
  | .demandaGarantia => true
  | .calificacionDemanda => true
  | .contestacionDemanda => true
  | .sentenciaOAutoAcuerdoReparatorio => true
  | .intervencionOralAudiencia => false

def reglaProcesalComunCumplidaArt8
    (mismoAfectadoMismosHechosYAccionados
     exigePatrocinioAbogadoParaProponerOApelar : Bool) : Bool :=
  !mismoAfectadoMismosHechosYAccionados && !exigePatrocinioAbogadoParaProponerOApelar

/-- Art. 9 LOGJCC: legitimación activa general en garantías jurisdiccionales. -/
def tieneLegitimacionActivaGeneralArt9 (s : SujetoLegitimadoArt9) : Bool :=
  match s with
  | .personaComunidadPuebloColectivo => true
  | .representanteOApoderado => true
  | .defensorDelPueblo => true
  | .terceroSinAfectacionNiRepresentacion => false

/-- Art. 10 LOGJCC: término de `3` días para completar demanda incompleta; si transcurre y
    del relato se desprende vulneración grave de derechos, la jueza o juez debe tramitarla. -/
def plazoCompletarDemandaDiasArt10 : Dias := ⟨3⟩

def debeTramitarDemandaArt10
    (demandaCompleta : Bool) (diasParaCompletar : Dias) (vulneracionGraveRelatada : Bool) : Bool :=
  (demandaCompleta && decide (diasParaCompletar.valor ≤ plazoCompletarDemandaDiasArt10.valor)) ||
  vulneracionGraveRelatada

/-- Art. 11 LOGJCC: persona afectada cuando la acción fue presentada por interpuesta persona
    puede comparecer, modificar, desistir o recurrir en cualquier momento tras notificación. -/
def facultadesAfectadoInterpuestaPersonaArt11
    (fueNotificada esPersonaAfectada : Bool) : Bool :=
  fueNotificada && esPersonaAfectada

/-- Art. 12 LOGJCC: amicus curiae (hasta antes de sentencia) y coadyuvante del accionado
    (en cualquier estado de la causa si tiene interés directo en el mantenimiento del acto). -/
def intervencionTerceroAdmisibleArt12
    (esAmicusCuriae antesDeSentencia interesDirectoMantenimientoActo : Bool) : Bool :=
  if esAmicusCuriae then antesDeSentencia
  else interesDirectoMantenimientoActo

/-- Art. 14 LOGJCC: tiempos máximos en audiencia (`20` min intervención, `10` min réplica,
    `10` min terceros autorizados) y efecto de ausencias. -/
def maxIntervencionPrincipalMinArt14 : Minutos := ⟨20⟩
def maxReplicaPrincipalMinArt14 : Minutos := ⟨10⟩
def maxIntervencionTerceroMinArt14 : Minutos := ⟨10⟩

def tiemposAudienciaValidosArt14
    (intervencionAccionante replicaAccionante intervencionAccionado replicaAccionado : Minutos)
    (hayTerceroAutorizado : Bool) (intervencionTercero : Minutos) : Bool :=
  decide (intervencionAccionante.valor ≤ maxIntervencionPrincipalMinArt14.valor) &&
  decide (replicaAccionante.valor ≤ maxReplicaPrincipalMinArt14.valor) &&
  decide (intervencionAccionado.valor ≤ maxIntervencionPrincipalMinArt14.valor) &&
  decide (replicaAccionado.valor ≤ maxReplicaPrincipalMinArt14.valor) &&
  (!hayTerceroAutorizado || decide (intervencionTercero.valor ≤ maxIntervencionTerceroMinArt14.valor))

def audienciaContinuaPeseAusenciaArt14
    (accionantePresente afectadoPresente presenciaAfectadoIndispensable : Bool) : Bool :=
  (accionantePresente || afectadoPresente) &&
  (!presenciaAfectadoIndispensable || afectadoPresente)

/-- Art. 15 LOGJCC: notificación escrita de sentencia dentro de `48` horas, irrecurribilidad
    del acuerdo reparatorio y prohibición de aceptar acuerdos sobre derechos irrenunciables. -/
def plazoNotificacionSentenciaHorasArt15 : Horas := ⟨48⟩

def terminacionProcesoValidaArt15
    (esAcuerdoODesistimiento afectaDerechosIrrenunciables esManifiestamenteInjusto
     esApelacionAcuerdoReparatorio : Bool) (horasNotificacionSentencia : Horas) : Bool :=
  if esAcuerdoODesistimiento then
    !afectaDerechosIrrenunciables && !esManifiestamenteInjusto && !esApelacionAcuerdoReparatorio
  else
    decide (horasNotificacionSentencia.valor ≤ plazoNotificacionSentenciaHorasArt15.valor)

/-- Art. 16 LOGJCC: término probatorio en audiencia máximo `8` días por una sola vez
    (ampliable solo por complejidad justificada) y presunción de certeza de los hechos. -/
def plazoPruebaAudienciaDiasArt16 : Dias := ⟨8⟩

def terminoPruebaValidoArt16 (diasPrueba : Dias) (complejidadJustificada : Bool) : Bool :=
  decide (diasPrueba.valor ≤ plazoPruebaAudienciaDiasArt16.valor) || complejidadJustificada

def presuncionCertezaHechosArt16
    (accionadoEsEntidadPublica noDemuestraContrarioONoEntregaInfo
     esDiscriminacionOAmbienteNatureza hayConviccionContraria : Bool) : Bool :=
  !hayConviccionContraria &&
  ((accionadoEsEntidadPublica && noDemuestraContrarioONoEntregaInfo) ||
   (!accionadoEsEntidadPublica && esDiscriminacionOAmbienteNatureza))

/-- Art. 17 LOGJCC: contenido obligatorio de la sentencia (4 secciones mínimas). -/
def sentenciaCumpleContenidoMinimoArt17
    (antecedentes fundamentosHecho fundamentosDerecho resolucion : Bool) : Bool :=
  antecedentes && fundamentosHecho && fundamentosDerecho && resolucion

/-- Art. 18 LOGJCC: audiencia exclusiva para tratar sobre la reparación dentro de `8` días. -/
def plazoAudienciaReparacionDiasArt18 : Dias := ⟨8⟩

def audienciaReparacionEnTerminoArt18
    (titularEscuchado : Bool) (diasConvocatoria : Dias) : Bool :=
  titularEscuchado && decide (diasConvocatoria.valor ≤ plazoAudienciaReparacionDiasArt18.valor)

/-- Art. 20 LOGJCC: declaración de responsabilidad estatal/particular y remisión a máxima
    autoridad administrativa y a Fiscalía General del Estado ante indicios de delito. -/
def remisionResponsabilidadEstatalValidaArt20
    (responsabilidadEstatalDeclarada remitidoMaximaAutoridad hayIndicioDelito remitidoFiscalia : Bool) : Bool :=
  !responsabilidadEstatalDeclarada ||
  (remitidoMaximaAutoridad && (!hayIndicioDelito || remitidoFiscalia))

/-- Art. 21 LOGJCC: prohibición de archivar el expediente hasta ejecución integral. -/
def puedeArchivarProcesoArt21 (ejecucionIntegralCumplida : Bool) : Bool :=
  ejecucionIntegralCumplida

/-- Art. 22 LOGJCC: sanciones por incumplimiento o violación de trámite y prohibición de
    dictar actos ulteriores que afecten el fallo. -/
def actoUlteriorPermitidoArt22 (afectaFalloEjecutoriado : Bool) : Bool :=
  !afectaFalloEjecutoriado

def regimenSancionIncumplimientoArt22
    (provocaDanios esServidorJudicial esJuez esServidorPublicoOmiso : Bool) : Bool :=
  provocaDanios || esServidorJudicial || esJuez || esServidorPublicoOmiso

/-- Art. 23 LOGJCC: configuración de abuso del derecho por demandas múltiples o medidas
    cautelares presentadas de mala fe. -/
def configuraAbusoDerechoArt23
    (accionesSimultaneasOSucesivasMismoActoYPartes medidasCautelaresMalaFe : Bool) : Bool :=
  accionesSimultaneasOSucesivasMismoActoYPartes || medidasCautelaresMalaFe

/-- Art. 25 LOGJCC: selección y revisión de sentencias: remisión en `3` días desde ejecutoría,
    exclusión tácita si no seleccionada en `20` días, sentencia en `40` días; sin recurso
    ni suspensión de efectos. -/
def plazoRemisionSeleccionDiasArt25 : Dias := ⟨3⟩
def plazoExclusionSeleccionDiasArt25 : Dias := ⟨20⟩
def plazoSentenciaSeleccionDiasArt25 : Dias := ⟨40⟩

def remisionASeleccionEnTerminoArt25 (diasDesdeEjecutoria : Dias) : Bool :=
  decide (diasDesdeEjecutoria.valor ≤ plazoRemisionSeleccionDiasArt25.valor)

def sentenciaSeleccionadaExcluidaPorTiempoArt25
    (seleccionada : Bool) (diasDesdeRecepcion : Dias) : Bool :=
  !seleccionada && decide (diasDesdeRecepcion.valor > plazoExclusionSeleccionDiasArt25.valor)

def sentenciaRevisionCC_EnTerminoArt25
    (diasDesdeSeleccion : Dias) (suspendeEfectosSentencia : Bool) : Bool :=
  !suspendeEfectosSentencia && decide (diasDesdeSeleccion.valor ≤ plazoSentenciaSeleccionDiasArt25.valor)

/-- Art. 26 LOGJCC: objeto de medidas cautelares y prohibición absoluta de privación de libertad. -/
def medidaCautelarPermitidaArt26 (esPrivativaDeLibertad esAdecuadaParaEvitarOCesar : Bool) : Bool :=
  !esPrivativaDeLibertad && esAdecuadaParaEvitarOCesar

/-- Art. 27 LOGJCC: procedencia de medidas cautelares ante amenaza inminente y grave, con
    exclusiones taxativas (vías admin/ordinarias, ejecución de órdenes judiciales o AEP). -/
def procedeMedidaCautelarArt27
    (amenazaInminenteYGrave existenMedidasAdminUOrdinarias
     esEjecucionOrdenJudicial interpuestaEnAEP : Bool) : Bool :=
  amenazaInminenteYGrave &&
  !existenMedidasAdminUOrdinarias &&
  !esEjecucionOrdenJudicial &&
  !interpuestaEnAEP

/-- Art. 28 LOGJCC: el otorgamiento de medidas cautelares no constituye prejuzgamiento ni
    tiene valor probatorio en la acción por violación de derechos. -/
def medidaCautelarConstituyePrejuzgamientoOPruebaArt28 (_otorgada : Bool) : Bool :=
  false

/-- Art. 30 LOGJCC: incumplimiento de medidas cautelares sigue el régimen sancionatorio de
    incumplimiento de sentencias. -/
def incumplimientoMC_EquiparadoASentenciaArt30 (incumplida : Bool) : Bool :=
  incumplida

/-- Art. 32 LOGJCC: trámite conjunto previo de medida cautelar sin requerir calificación de
    la demanda de garantía y exigencia de declarar si hay otra MC por el mismo hecho. -/
def tramitePeticionConjuntaMC_ValidoArt32
    (declaraOtraMCSobreMismoHecho tramitadaPreviamenteSinCalificarGarantia : Bool) : Bool :=
  declaraOtraMCSobreMismoHecho && tramitadaPreviamenteSinCalificarGarantia

/-- Art. 33 LOGJCC: otorgamiento inmediato sin pruebas ni notificación previa e irrecurribilidad
    mediante recurso de apelación. -/
def resolucionMC_ValidaArt33
    (exigioPruebasPrevias admiteApelacion individualizaObligaciones : Bool) : Bool :=
  !exigioPruebasPrevias && !admiteApelacion && individualizaObligaciones

/-- Art. 34 LOGJCC: delegación permitida de supervisión de ejecución de medidas cautelares a
    la Defensoría del Pueblo o institución estatal de protección de derechos. -/
def delegacionSupervisionMC_ValidaArt34 (esDefensoriaODerechosEstatal : Bool) : Bool :=
  esDefensoriaODerechosEstatal

/-- Art. 35 LOGJCC: revocatoria de medidas cautelares con informe previo de ejecución y término
    de `3` días para apelar el auto que niega la revocatoria. -/
def plazoApelacionNegativaRevocatoriaDiasArt35 : Dias := ⟨3⟩

def revocatoriaMC_ValidaArt35
    (evitadaViolacionOCesaronRequisitosOSinFundamento informeEjecucionRecibido : Bool) : Bool :=
  evitadaViolacionOCesaronRequisitosOSinFundamento && informeEjecucionRecibido

def apelacionNegativaRevocatoriaEnTerminoArt35 (diasDesdeAutoNegativo : Dias) : Bool :=
  decide (diasDesdeAutoNegativo.valor ≤ plazoApelacionNegativaRevocatoriaDiasArt35.valor)

/-- Art. 37 LOGJCC: prohibición de medida cautelar contra otra medida cautelar por el mismo hecho. -/
def procedeMCContraOtraMC_Art37 (mismoHechoOThreat : Bool) : Bool :=
  !mismoHechoOThreat

/-- Art. 38 LOGJCC: remisión obligatoria de medidas cautelares adoptadas o negadas a la CC. -/
def debeRemitirMCaCC_Art38 (adoptadaONegada : Bool) : Bool :=
  adoptadaONegada

/-- Art. 39 LOGJCC: carácter residual de la Acción de Protección frente a las demás garantías. -/
def procedeObjetoResidualAP_Art39 (amparadoPorOtraGarantiaEspecifica : Bool) : Bool :=
  !amparadoPorOtraGarantiaEspecifica

/-- Art. 43 LOGJCC: hábeas corpus — prohibición de detención por deudas (salvo pensiones
    alimenticias), caducidad de prisión preventiva (`6` meses prisión, `12` meses reclusión)
    y puesta a disposición del juez en máximo `24` horas. -/
def caducidadPrisionMesesArt43 : Meses := ⟨6⟩
def caducidadReclusionMesesArt43 : Meses := ⟨12⟩
def plazoPuestaDisposicionHorasArt43 : Horas := ⟨24⟩

def caducaPrisionPreventivaArt43
    (tipo : TipoDelitoPrisionPreventivaArt43) (mesesTranscurridos : Meses) : Bool :=
  match tipo with
  | .sancionadoConPrision => decide (mesesTranscurridos.valor ≥ caducidadPrisionMesesArt43.valor)
  | .sancionadoConReclusion => decide (mesesTranscurridos.valor ≥ caducidadReclusionMesesArt43.valor)

def detencionCumplePlazoPuestaDisposicionArt43 (horasHastaJuez : Horas) : Bool :=
  decide (horasHastaJuez.valor ≤ plazoPuestaDisposicionHorasArt43.valor)

def detencionPorDeudasPermitidaArt43 (esPensionAlimenticia : Bool) : Bool :=
  esPensionAlimenticia

/-- Art. 44 LOGJCC: trámite de hábeas corpus: audiencia dentro de `24` horas, notificación
    escrita dentro de `24` horas tras audiencia y escalonamiento de apelación en prisión preventiva. -/
def plazoAudienciaHC_HorasArt44 : Horas := ⟨24⟩
def plazoNotificacionHC_HorasArt44 : Horas := ⟨24⟩

def plazosTramiteHC_ValidosArt44 (horasAudiencia horasNotificacion : Horas) : Bool :=
  decide (horasAudiencia.valor ≤ plazoAudienciaHC_HorasArt44.valor) &&
  decide (horasNotificacion.valor ≤ plazoNotificacionHC_HorasArt44.valor)

def organoApelacionHC_PrisionPreventivaArt44
    (ordenante : AutoridadOrdenPrisionArt44) : OrganoApelacionHC_Art44 :=
  match ordenante with
  | .juezGarantiasPenales => .salaConstitucionalCorteProvincial
  | .corteProvincial => .presidenteCorteNacional
  | .corteNacional => .otraSalaEspecializadaCNJ

/-- Art. 45 LOGJCC: presunción de privación arbitraria o ilegítima en hábeas corpus. -/
def presumePrivacionArbitrariaArt45
    (noPresentadoAudiencia noExhibeOrden ordenSinRequisitos
     viciosProcedimiento privacionParticularSinJustificar : Bool) : Bool :=
  noPresentadoAudiencia || noExhibeOrden || ordenSinRequisitos ||
  viciosProcedimiento || privacionParticularSinJustificar

/-- Art. 46 LOGJCC: desaparición forzada o lugar desconocido con indicios de agente estatal
    obliga a convocar al máximo representante de Policía Nacional y ministro competente. -/
def debeConvocarPoliciaYMinistroArt46
    (lugarDesconocido indiciosAgenteEstatalOAquiescencia : Bool) : Bool :=
  lugarDesconocido && indiciosAgenteEstatalOAquiescencia

/-- Art. 47 LOGJCC: acceso a la información pública y límite por reserva/confidencialidad legal. -/
def procedeAccesoInfoPublicaArt47
    (esInfoPublicaOConcesionario denegadaIncompletaOAlterada declaradaReservadaSegunLey : Bool) : Bool :=
  esInfoPublicaOConcesionario && denegadaIncompletaOAlterada && !declaradaReservadaSegunLey

/-- Art. 48 LOGJCC: deber de informar archivo donde consta la información y competencia por lugar. -/
def deberComunicacionArchivoAccesoInfoArt48
    (constaEnEntidadSolicitada comunicoLugarArchivo : Bool) : Bool :=
  constaEnEntidadSolicitada || comunicoLugarArchivo

/-- Art. 49 LOGJCC: hábeas data — acceso gratuito, actualización/rectificación/eliminación y
    límite frente a datos que por ley deben mantenerse en archivos públicos. -/
def solicitudHabeasDataPermitidaArt49
    (esAccesoORectificacion esEliminacionDeberLegalArchivoPublico difusionAutorizada : Bool) : Bool :=
  if esAccesoORectificacion then true
  else !esEliminacionDeberLegalArchivoPublico && difusionAutorizada

/-- Art. 51 LOGJCC: legitimación activa en hábeas data (persona natural o jurídica). -/
def legitimacionHabeasDataArt51 (esTitularORepresentanteLegitimado : Bool) : Bool :=
  esTitularORepresentanteLegitimado

/-- Art. 52 LOGJCC: objeto de la acción por incumplimiento (obligación clara, expresa y exigible). -/
def obligacionCumpleRequisitosArt52 (clara expresa exigible : Bool) : Bool :=
  clara && expresa && exigible

/-- Art. 53 LOGJCC: legitimación pasiva en acción por incumplimiento. -/
def legitimadoPasivoIncumplimientoArt53
    (esAutoridadPublica particularEnFuncionOServicioPublico
     particularObligadoPorDecisionInternacionalDDHH : Bool) : Bool :=
  esAutoridadPublica || particularEnFuncionOServicioPublico ||
  particularObligadoPorDecisionInternacionalDDHH

/-- Art. 55 LOGJCC: 6 requisitos obligatorios de la demanda de acción por incumplimiento. -/
def demandaIncumplimientoCompletaArt55
    (nombreAccionante normaYObligacion idRequerido
     pruebaReclamoPrevio declaracionNoOtraDemanda lugarNotificacion : Bool) : Bool :=
  nombreAccionante && normaYObligacion && idRequerido &&
  pruebaReclamoPrevio && declaracionNoOtraDemanda && lugarNotificacion

/-- Art. 56 LOGJCC: causales de improcedencia de la acción por incumplimiento (con excepción
    derrotable en num. 3 por perjuicio grave e inminente). -/
def improcedenteIncumplimientoArt56
    (protegiblePorOtraGarantia omisionMandatoConstitucional
     existeOtroMecanismoJudicial perjuicioGraveEInminente incumpleRequisitosDemanda : Bool) : Bool :=
  protegiblePorOtraGarantia ||
  omisionMandatoConstitucional ||
  (existeOtroMecanismoJudicial && !perjuicioGraveEInminente) ||
  incumpleRequisitosDemanda

/-- Art. 57 LOGJCC: trámite de la acción por incumplimiento ante la Corte Constitucional:
    notificación `24` horas, audiencia `2` días, prueba `8` días, sentencia `2` días. -/
def plazoNotificacionIncumplimientoHorasArt57 : Horas := ⟨24⟩
def plazoAudienciaIncumplimientoDiasArt57 : Dias := ⟨2⟩
def plazoPruebaIncumplimientoDiasArt57 : Dias := ⟨8⟩
def plazoSentenciaIncumplimientoDiasArt57 : Dias := ⟨2⟩

def tramiteIncumplimientoEnTerminoArt57
    (horasNotif : Horas) (diasAudiencia : Dias) (existenHechosProbar : Bool)
    (diasPrueba diasSentencia : Dias) : Bool :=
  decide (horasNotif.valor ≤ plazoNotificacionIncumplimientoHorasArt57.valor) &&
  decide (diasAudiencia.valor ≤ plazoAudienciaIncumplimientoDiasArt57.valor) &&
  (!existenHechosProbar || decide (diasPrueba.valor ≤ plazoPruebaIncumplimientoDiasArt57.valor)) &&
  decide (diasSentencia.valor ≤ plazoSentenciaIncumplimientoDiasArt57.valor)

/-- Art. 58 LOGJCC: objeto de la Acción Extraordinaria de Protección. -/
def objetoImpugnableAEP_Art58 (d : TipoDecisionAEP_Art58) : Bool :=
  match d with
  | .sentencia => true
  | .autoDefinitivo => true
  | .resolucionConFuerzaDeSentencia => true
  | .providenciaTramiteNoDefinitiva => false

/-- Art. 59 LOGJCC: legitimación activa en Acción Extraordinaria de Protección. -/
def legitimacionAEP_Art59 (haOHayaDebidoSerParte : Bool) : Bool :=
  haOHayaDebidoSerParte

/-- Art. 61 LOGJCC: 6 requisitos de la demanda de AEP (agotamiento con excepciones derrotables). -/
def demandaAEPCompletaArt61
    (calidad ejecutoriada recursosAgotados recursosIneficacesONoNegligencia
     senalamientoJudicatura derechoViolado alegacionEnProcesoSiOcurrioAlli : Bool) : Bool :=
  calidad && ejecutoriada &&
  (recursosAgotados || recursosIneficacesONoNegligencia) &&
  senalamientoJudicatura && derechoViolado && alegacionEnProcesoSiOcurrioAlli

/-- Art. 62 LOGJCC: remisión del expediente en `5` días, calificación en `10` días,
    8 requisitos de admisibilidad y no suspensión de efectos. -/
def plazoRemisionAEP_DiasArt62 : Dias := ⟨5⟩
def plazoAdmisionAEP_DiasArt62 : Dias := ⟨10⟩

def admisionAEP_ValidaArt62
    (diasRemision diasAdmision : Dias)
    (argumentoClaro relevanciaConstitucional noSoloInjusto noSoloErroneaAplicacionLey
     noApreciacionPrueba enTerminoArt60 noDecisionTCEnPeriodoElectoral
     permiteSolventarOUnificar suspendeEfectos : Bool) : Bool :=
  decide (diasRemision.valor ≤ plazoRemisionAEP_DiasArt62.valor) &&
  decide (diasAdmision.valor ≤ plazoAdmisionAEP_DiasArt62.valor) &&
  argumentoClaro && relevanciaConstitucional && noSoloInjusto && noSoloErroneaAplicacionLey &&
  noApreciacionPrueba && enTerminoArt60 && noDecisionTCEnPeriodoElectoral &&
  permiteSolventarOUnificar && !suspendeEfectos

/-- Art. 63 LOGJCC: término máximo de `30` días para resolver la AEP. -/
def plazoResolucionAEP_DiasArt63 : Dias := ⟨30⟩

def resolucionAEP_EnTerminoArt63 (diasDesdeRecepcion : Dias) : Bool :=
  decide (diasDesdeRecepcion.valor ≤ plazoResolucionAEP_DiasArt63.valor)

/-- Art. 64 LOGJCC: sanciones al abogado patrocinador por AEP sin fundamento y suspensión por reincidencia. -/
def sancionAbogadoAEP_InfundadaArt64 (sinFundamentoAlguno esReincidente : Bool) : Bool :=
  sinFundamentoAlguno && (!esReincidente || esReincidente)

/-- Art. 65 LOGJCC: término de `20` días desde conocimiento para impugnar decisión de justicia indígena. -/
def plazoAEP_IndigenaDiasArt65 : Dias := ⟨20⟩

def impugnacionJusticiaIndigenaProcedeArt65
    (violaDerechosODiscriminaMujer : Bool) (diasDesdeConocimiento : Dias) : Bool :=
  violaDerechosODiscriminaMujer &&
  decide (diasDesdeConocimiento.valor ≤ plazoAEP_IndigenaDiasArt65.valor)

/-- Art. 66 LOGJCC: reducción a escrito de acción indígena en `20` días y prohibición absoluta
    de alegar costumbre o pluralismo para violar derechos de las mujeres. -/
def plazoReduccionEscritoIndigenaDiasArt66 : Dias := ⟨20⟩

def tramiteJusticiaIndigenaValidoArt66
    (diasReduccionEscrito : Dias) (alegaCostumbreContraDerechosMujer : Bool) : Bool :=
  decide (diasReduccionEscrito.valor ≤ plazoReduccionEscritoIndigenaDiasArt66.valor) &&
  !alegaCostumbreContraDerechosMujer

/-- Art. 67 LOGJCC: prescripción de la acción de repetición en `4` años desde el pago total. -/
def plazoPrescripcionRepeticionAniosArt67 : Anios := ⟨4⟩

def repeticionEnPlazoArt67 (doloOCulpaGrave : Bool) (aniosDesdePagoTotal : Anios) : Bool :=
  doloOCulpaGrave &&
  decide (aniosDesdePagoTotal.valor ≤ plazoPrescripcionRepeticionAniosArt67.valor)

/-- Art. 68 LOGJCC: patrocinio de repetición (PGE asume si máxima autoridad es responsable). -/
def patrocinioRepeticionValidoArt68
    (maximaAutoridadResponsableDirecta patrocinaPGE patrocinaEntidadOGAD : Bool) : Bool :=
  if maximaAutoridadResponsableDirecta then patrocinaPGE
  else patrocinaEntidadOGAD || patrocinaPGE

/-- Art. 69 LOGJCC: investigación previa en repetición no mayor a `20` días. -/
def plazoInvestigacionRepeticionDiasArt69 : Dias := ⟨20⟩

def investigacionRepeticionValidaArt69
    (diasInvestigacion : Dias) (identificoResponsables causalImposibilidad demandoAMaximaAutoridad : Bool) : Bool :=
  decide (diasInvestigacion.valor ≤ plazoInvestigacionRepeticionDiasArt69.valor) &&
  (identificoResponsables || causalImposibilidad || demandoAMaximaAutoridad)

/-- Art. 70 LOGJCC: requisitos de la demanda de repetición (exime al particular del justificativo de pago). -/
def demandaRepeticionCompletaArt70
    (datosCompletos adjuntaSentencia adjuntaJustificativoPago esParticular : Bool) : Bool :=
  datosCompletos && adjuntaSentencia && (adjuntaJustificativoPago || esParticular)

/-- Art. 73 LOGJCC: apelación en acción de repetición ante Sala de lo Contencioso Administrativo de la CNJ. -/
def apelacionRepeticionAnteCNJ_ValidaArt73 (anteSalaContenciosoAdminCNJ : Bool) : Bool :=
  anteSalaContenciosoAdminCNJ

/-- Art. 75 LOGJCC: competencias de control abstracto de la Corte Constitucional (excluye
    consultas populares de revocatoria del mandato). -/
def esCompetenciaControlAbstractoArt75 (m : MateriaControlAbstractoArt75) : Bool :=
  match m with
  | .consultaPopularRevocatoriaMandato => false
  | _ => true

/-- Art. 76 LOGJCC: control de normas derogadas con potencialidad de efectos inconstitucionales
    y configuración de unidad normativa. -/
def procedeControlNormaDerogadaArt76 (potencialidadEfectosContrariosCRE : Bool) : Bool :=
  potencialidadEfectosContrariosCRE

def configuraUnidadNormativaArt76
    (reproducidaEnOtrosTextos conexionEstrechaEsencial consecuenciaOCausaDirecta : Bool) : Bool :=
  reproducidaEnOtrosTextos || conexionEstrechaEsencial || consecuenciaOCausaDirecta

/-- Art. 77 LOGJCC: legitimación universal en acción de inconstitucionalidad. -/
def legitimacionInconstitucionalidadArt77 (esPersonaIndividualOColectiva : Bool) : Bool :=
  esPersonaIndividualOColectiva

/-- Art. 78 LOGJCC: plazo para acción de inconstitucionalidad: imprescriptible por fondo,
    `1` año desde entrada en vigencia por forma. -/
def plazoInconstitucionalidadFormaAniosArt78 : Anios := ⟨1⟩

def accionInconstitucionalidadEnPlazoArt78
    (porRazonesDeFondo : Bool) (aniosDesdeVigencia : Anios) : Bool :=
  porRazonesDeFondo || decide (aniosDesdeVigencia.valor ≤ plazoInconstitucionalidadFormaAniosArt78.valor)

/-- Art. 79 LOGJCC: 8 requisitos de la demanda de inconstitucionalidad. -/
def demandaInconstitucionalidadCompletaArt79
    (autoridad datosActor organoEmisor normasAcusadas
     fundamentoPretension casilleroNotif firmas : Bool) : Bool :=
  autoridad && datosActor && organoEmisor && normasAcusadas &&
  fundamentoPretension && casilleroNotif && firmas

/-- Art. 80 LOGJCC: `15` días para admisibilidad y `15` días para traslado al órgano emisor. -/
def plazoAdmisionAbstractoDiasArt80 : Dias := ⟨15⟩
def plazoTrasladoEmisorDiasArt80 : Dias := ⟨15⟩

def admisionYTrasladoAbstractoEnTerminoArt80 (diasAdmision diasTraslado : Dias) : Bool :=
  decide (diasAdmision.valor ≤ plazoAdmisionAbstractoDiasArt80.valor) &&
  decide (diasTraslado.valor ≤ plazoTrasladoEmisorDiasArt80.valor)

/-- Art. 81 LOGJCC: reparto por sorteo de demandas admitidas para designar ponente. -/
def correspondeSorteoPonenteArt81 (demandaAdmitida : Bool) : Bool :=
  demandaAdmitida

/-- Art. 82 LOGJCC: acumulación obligatoria ante coincidencia total o parcial de normas impugnadas. -/
def debeAcumularDemandasArt82 (coincidenciaTotalOParcialNormas : Bool) : Bool :=
  coincidenciaTotalOParcialNormas

/-- Art. 83 LOGJCC: término de `5` días para corregir demanda inadmitida; sin recurso. -/
def plazoCorreccionDemandaAbstractaDiasArt83 : Dias := ⟨5⟩

def correccionDemandaEnTerminoArt83
    (diasParaCorregir : Dias) (admiteRecursoContraInadmision : Bool) : Bool :=
  decide (diasParaCorregir.valor ≤ plazoCorreccionDemandaAbstractaDiasArt83.valor) &&
  !admiteRecursoContraInadmision

/-- Art. 84 LOGJCC: rechazo de demanda abstracta (incompetencia, extemporánea, no corregida en
    `5` días, cosa juzgada) sin recurso alguno. -/
def plazoCorreccionRechazoDiasArt84 : Dias := ⟨5⟩

def debeRechazarDemandaAbstractaArt84
    (incompetente extemporanea : Bool) (diasSinCorregir : Dias)
    (cosaJuzgada admiteRecurso : Bool) : Bool :=
  !admiteRecurso &&
  (incompetente || extemporanea ||
   decide (diasSinCorregir.valor > plazoCorreccionRechazoDiasArt84.valor) || cosaJuzgada)

/-- Art. 85 LOGJCC: término de `10` días siguientes al sorteo para intervención en sustanciación. -/
def plazoIntervencionSustanciacionDiasArt85 : Dias := ⟨10⟩

def intervencionSustanciacionEnTerminoArt85 (diasDesdeSorteo : Dias) : Bool :=
  decide (diasDesdeSorteo.valor ≤ plazoIntervencionSustanciacionDiasArt85.valor)

/-- Art. 86 LOGJCC: extensión de hasta `15` días para proyecto cuando se recaban informes técnicos. -/
def extensionProyectoInformesDiasArt86 : Dias := ⟨15⟩

def extensionProyectoConInformesEnTerminoArt86 (diasExtension : Dias) : Bool :=
  decide (diasExtension.valor ≤ extensionProyectoInformesDiasArt86.valor)

/-- Art. 87 LOGJCC: audiencia pública solicitada hasta `5` días después del término previo y
    realizada hasta `5` días después de solicitada. -/
def plazoSolicitudAudienciaDiasArt87 : Dias := ⟨5⟩
def plazoRealizacionAudienciaDiasArt87 : Dias := ⟨5⟩

def audienciaPublicaEnTerminoArt87 (diasSolicitud diasRealizacion : Dias) : Bool :=
  decide (diasSolicitud.valor ≤ plazoSolicitudAudienciaDiasArt87.valor) &&
  decide (diasRealizacion.valor ≤ plazoRealizacionAudienciaDiasArt87.valor)

/-- Art. 88 LOGJCC: presentación de criterios de juezas y jueces hasta `20` días desde comparecencias. -/
def plazoCriteriosJuecesDiasArt88 : Dias := ⟨20⟩

def criterioJuezEnTerminoArt88 (diasDesdeComparecencias : Dias) : Bool :=
  decide (diasDesdeComparecencias.valor ≤ plazoCriteriosJuecesDiasArt88.valor)

/-- Art. 89 LOGJCC: proyecto de sentencia en `15` días y observaciones de jueces en `5` días. -/
def plazoProyectoSentenciaDiasArt89 : Dias := ⟨15⟩
def plazoObservacionesProyectoDiasArt89 : Dias := ⟨5⟩

def tramiteProyectoSentenciaEnTerminoArt89 (diasProyecto diasObservaciones : Dias) : Bool :=
  decide (diasProyecto.valor ≤ plazoProyectoSentenciaDiasArt89.valor) &&
  decide (diasObservaciones.valor ≤ plazoObservacionesProyectoDiasArt89.valor)

/-- Art. 90 LOGJCC: decisión del Pleno dentro de `10` días y mayoría absoluta de `5` votos. -/
def plazoDecisionPlenoDiasArt90 : Dias := ⟨10⟩
def mayoriaAbsolutaPlenoArt90 : Nat := 5

def decisionPlenoValidaArt90 (diasDesdeObservaciones : Dias) (votosAFavor : Nat) : Bool :=
  decide (diasDesdeObservaciones.valor ≤ plazoDecisionPlenoDiasArt90.valor) &&
  decide (votosAFavor ≥ mayoriaAbsolutaPlenoArt90)

/-- Art. 91 LOGJCC: contenido obligatorio de sentencia en control abstracto (3 partes). -/
def sentenciaAbstractaCompletaArt91
    (antecedentesProcesales parteConsiderativa parteResolutiva : Bool) : Bool :=
  antecedentesProcesales && parteConsiderativa && parteResolutiva

/-- Art. 92 LOGJCC: entrega de votos concurrentes o salvados dentro de `10` días. -/
def plazoVotosParticularesDiasArt92 : Dias := ⟨10⟩

def votoParticularEnTerminoArt92 (diasDesdeDecision : Dias) : Bool :=
  decide (diasDesdeDecision.valor ≤ plazoVotosParticularesDiasArt92.valor)

/-- Art. 93 LOGJCC: publicación de sentencia en Registro Oficial dentro de `10` días y
    notificación dentro de `24` horas de expedida. -/
def plazoPublicacionRO_DiasArt93 : Dias := ⟨10⟩
def plazoNotificacionSentenciaHorasArt93 : Horas := ⟨24⟩

def publicacionYNotificacionEnPlazoArt93
    (diasPublicacionRO : Dias) (horasNotificacion : Horas) : Bool :=
  decide (diasPublicacionRO.valor ≤ plazoPublicacionRO_DiasArt93.valor) &&
  decide (horasNotificacion.valor ≤ plazoNotificacionSentenciaHorasArt93.valor)

/-- Art. 94 LOGJCC: aclaración o ampliación solicitada en `3` días y resuelta en `8` días. -/
def plazoSolicitudAclaracionDiasArt94 : Dias := ⟨3⟩
def plazoResolucionAclaracionDiasArt94 : Dias := ⟨8⟩

def aclaracionEnTerminoArt94 (diasSolicitud diasResolucion : Dias) : Bool :=
  decide (diasSolicitud.valor ≤ plazoSolicitudAclaracionDiasArt94.valor) &&
  decide (diasResolucion.valor ≤ plazoResolucionAclaracionDiasArt94.valor)

/-- Art. 97 LOGJCC: reducción de términos en procesos de referendo, enmiendas/reformas,
    estados de excepción, objeciones presidenciales y estatutos de autonomía:
    `20→10`, `15→7`, `10→5`, `5→3`. -/
def reducirTerminoArt97 (d : Dias) : Dias :=
  match d.valor with
  | 20 => ⟨10⟩
  | 15 => ⟨7⟩
  | 10 => ⟨5⟩
  | 5 => ⟨3⟩
  | otro => ⟨otro⟩

/-- Art. 98 LOGJCC: legitimación universal para acción pública contra actos normativos o
    administrativos con efectos generales. -/
def procedeAccionPublicaInconstArt98
    (actoNormativoOAdminEfectosGenerales propuestoPorCualquierPersona : Bool) : Bool :=
  actoNormativoOAdminEfectosGenerales && propuestoPorCualquierPersona

/-- Art. 100 LOGJCC: remisión previa obligatoria a CC para dictamen de procedimiento. -/
def remisionPreviaDictamenProcedimientoArt100
    (enviadoAntesConvocatoriaRecoleccionOTramite incluyeEscritoSugerenciaYRazones : Bool) : Bool :=
  enviadoAntesConvocatoriaRecoleccionOTramite && incluyeEscritoSugerenciaYRazones

/-- Art. 101 LOGJCC: si proyecto restringe alcance de derechos/garantías o modifica régimen de
    reforma constitucional, solo procede vía Asamblea Constituyente (Art. 444 CRE). -/
def viaReformaConstitucionalArt101
    (restringeDerechosOGarantias modificaRegimenReforma : Bool) : ViaReformaConstitucionalArt101 :=
  if restringeDerechosOGarantias || modificaRegimenReforma then .asambleaConstituyenteArt444
  else .enmiendaOReformaOrdinaria

/-- Art. 102 LOGJCC: control constitucional previo obligatorio de convocatoria a referendo. -/
def requiereControlPrevioReferendoArt102 (tramitadoPorReferendo : Bool) : Bool :=
  tramitadoPorReferendo

/-- Art. 103 LOGJCC: control formal de convocatoria a referendo (3 verificaciones mínimas). -/
def controlFormalConvocatoriaReferendoArt103
    (reglasProcesales competenciaReforma libertadElectorClaridadYLealtad : Bool) : Bool :=
  reglasProcesales && competenciaReforma && libertadElectorClaridadYLealtad

/-- Art. 104 LOGJCC: 5 requisitos constitucionales de los considerandos introductorios. -/
def considerandosReferendoValidosArt104
    (sinInduccion concordanciaPlena lenguajeNeutro causalidadDirecta sinInfoSuperflua : Bool) : Bool :=
  sinInduccion && concordanciaPlena && lenguajeNeutro && causalidadDirecta && sinInfoSuperflua

/-- Art. 105 LOGJCC: parámetros del cuestionario (prohíbe aprobación o rechazo en bloque) y
    dictamen favorable ficto si la CC no resuelve en el término de `20` días. -/
def plazoControlPrevioReferendoDiasArt105 : Dias := ⟨20⟩

def cuestionarioReferendoValidoArt105
    (unaCuestionPorPreguntaOInterdependiente aceptaONiegaIndividualmente
     sinExcepcionesPuntuales tieneEfectosJuridicos : Bool) : Bool :=
  unaCuestionPorPreguntaOInterdependiente && aceptaONiegaIndividualmente &&
  sinExcepcionesPuntuales && tieneEfectosJuridicos

def dictamenFavorableFictoReferendoArt105
    (resolvioCC : Bool) (diasDesdeInicioControl : Dias) : Bool :=
  !resolvioCC && decide (diasDesdeInicioControl.valor > plazoControlPrevioReferendoDiasArt105.valor)

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque01 (94/94 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .regla_derrotable, resumen := "Principios generales: obligatoriedad del precedente (derrotable solo por la CC) y prohibición de denegar justicia.", funcionesAsociadas := ["puedeApartarsePrecedenteArt2", "prohibidoDenegarJusticiaArt2"] }
  , { unidadId := "art-3", categoria := .estandar_abierto { unidadId := "art-3", conceptoIndeterminado := "Ponderación, proporcionalidad en sentido estricto y selección contextual de métodos interpretativos", motivoAbstencion := "Requiere valoración cualitativa de principios constitucionales y circunstancias del caso concreto sin umbral determinista.", autoridadInterprete := "Juezas y jueces constitucionales y Corte Constitucional" }, resumen := "Estándar abierto sobre métodos y reglas de interpretación constitucional.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_derrotable, resumen := "Principios procesales: doble instancia y publicidad derrotables por excepción expresa y formalidad condicionada.", funcionesAsociadas := ["procedimientoGarantiaValidoArt4"] }
  , { unidadId := "art-5", categoria := .estandar_abierto { unidadId := "art-5", conceptoIndeterminado := "Regulación de efectos en el tiempo, materia y espacio de las providencias constitucionales", motivoAbstencion := "La modulación de efectos responde a apreciación judicial prudencial para garantizar derechos y supremacía constitucional.", autoridadInterprete := "Juezas y jueces en ejercicio de jurisdicción constitucional" }, resumen := "Estándar abierto sobre modulación temporal, material y espacial de providencias.", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .definicion, resumen := "Definición de finalidad y catálogo de garantías jurisdiccionales y medidas cautelares.", funcionesAsociadas := ["TipoGarantiaJurisdiccionalArt6"] }
  , { unidadId := "art-7", categoria := .regla_derrotable, resumen := "Competencia en primera instancia, juez de turno en feriados y responsabilidad por admitir siendo incompetente.", funcionesAsociadas := ["tramiteCompetenciaPrimeraInstanciaArt7", "generaResponsabilidadJuezIncompetenteArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Normas comunes: actuaciones escritas taxativas, todos los días y horas hábiles, prohibición de doble demanda y gratuidad de patrocinio.", funcionesAsociadas := ["ActuacionProcesalArt8", "debeReducirseAEscritoArt8", "reglaProcesalComunCumplidaArt8"] }
  , { unidadId := "art-9", categoria := .definicion, resumen := "Definición de legitimación activa general, persona afectada y daño.", funcionesAsociadas := ["SujetoLegitimadoArt9", "tieneLegitimacionActivaGeneralArt9"] }
  , { unidadId := "art-10", categoria := .regla_derrotable, resumen := "Requisitos de demanda, término de 3 días para completar y trámite de oficio si hay vulneración grave.", funcionesAsociadas := ["plazoCompletarDemandaDiasArt10", "debeTramitarDemandaArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Notificación y facultades de comparecencia, modificación, desistimiento o recurso de la persona afectada.", funcionesAsociadas := ["facultadesAfectadoInterpuestaPersonaArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Comparecencia de amicus curiae antes de sentencia y de tercero coadyuvante del accionado.", funcionesAsociadas := ["intervencionTerceroAdmisibleArt12"] }
  , { unidadId := "art-14", categoria := .regla_mixta, resumen := "Audiencia pública: tiempos de 20 y 10 minutos, dirección judicial y efecto de ausencias.", funcionesAsociadas := ["Minutos", "maxIntervencionPrincipalMinArt14", "maxReplicaPrincipalMinArt14", "maxIntervencionTerceroMinArt14", "tiemposAudienciaValidosArt14", "audienciaContinuaPeseAusenciaArt14"] }
  , { unidadId := "art-15", categoria := .regla_mixta, resumen := "Terminación por desistimiento, allanamiento, acuerdo reparatorio irrecurrible o sentencia notificada en 48 horas.", funcionesAsociadas := ["plazoNotificacionSentenciaHorasArt15", "terminacionProcesoValidaArt15"] }
  , { unidadId := "art-16", categoria := .regla_derrotable, resumen := "Pruebas en audiencia, término de 8 días ampliable por complejidad e inversión de carga probatoria.", funcionesAsociadas := ["plazoPruebaAudienciaDiasArt16", "terminoPruebaValidoArt16", "presuncionCertezaHechosArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Contenido mínimo obligatorio de la sentencia en garantías jurisdiccionales.", funcionesAsociadas := ["sentenciaCumpleContenidoMinimoArt17"] }
  , { unidadId := "art-18", categoria := .regla_mixta, resumen := "Reparación integral por daño material e inmaterial y audiencia de reparación dentro de 8 días.", funcionesAsociadas := ["plazoAudienciaReparacionDiasArt18", "audienciaReparacionEnTerminoArt18"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Declaración de responsabilidad estatal o particular y remisión a autoridad administrativa y Fiscalía.", funcionesAsociadas := ["remisionResponsabilidadEstatalValidaArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Ejecución integral de sentencia o acuerdo reparatorio y prohibición de archivo previo.", funcionesAsociadas := ["puedeArchivarProcesoArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Sanciones por incumplimiento o violación de trámite y prohibición de actos ulteriores contra el fallo.", funcionesAsociadas := ["actoUlteriorPermitidoArt22", "regimenSancionIncumplimientoArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Abuso del derecho por acciones simultáneas/sucesivas y medidas cautelares de mala fe.", funcionesAsociadas := ["configuraAbusoDerechoArt23"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Selección y revisión ante CC: remisión 3d, exclusión 20d, sentencia 40d, irrecurrible y sin efecto suspensivo.", funcionesAsociadas := ["plazoRemisionSeleccionDiasArt25", "plazoExclusionSeleccionDiasArt25", "plazoSentenciaSeleccionDiasArt25", "remisionASeleccionEnTerminoArt25", "sentenciaSeleccionadaExcluidaPorTiempoArt25", "sentenciaRevisionCC_EnTerminoArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Objeto de medidas cautelares y prohibición absoluta de medidas privativas de libertad.", funcionesAsociadas := ["medidaCautelarPermitidaArt26"] }
  , { unidadId := "art-27", categoria := .regla_derrotable, resumen := "Procedencia de medidas cautelares ante amenaza inminente y grave con exclusiones taxativas.", funcionesAsociadas := ["procedeMedidaCautelarArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Ausencia de prejuzgamiento y de valor probatorio en el otorgamiento de medidas cautelares.", funcionesAsociadas := ["medidaCautelarConstituyePrejuzgamientoOPruebaArt28"] }
  , { unidadId := "art-29", categoria := .estandar_abierto { unidadId := "art-29", conceptoIndeterminado := "Inmediatez, urgencia y tiempo más breve posible para ordenar medidas cautelares", motivoAbstencion := "No establece plazo numérico fijo en horas o días; depende de la urgencia fáctica del caso.", autoridadInterprete := "Jueza o juez competente" }, resumen := "Estándar abierto de inmediatez y urgencia en medidas cautelares.", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Equiparación sancionatoria del incumplimiento de medidas cautelares al de sentencias.", funcionesAsociadas := ["incumplimientoMC_EquiparadoASentenciaArt30"] }
  , { unidadId := "art-31", categoria := .no_operativa, resumen := "Principio rector de informalidad, sencillez, rapidez y eficacia en medidas cautelares.", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Petición conjunta con garantía sin calificación previa y declaración de no duplicidad.", funcionesAsociadas := ["tramitePeticionConjuntaMC_ValidoArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Otorgamiento inmediato sin pruebas ni notificación previa y prohibición de apelación.", funcionesAsociadas := ["resolucionMC_ValidaArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Garantía de ejecución y delegación de supervisión a Defensoría del Pueblo u órgano estatal.", funcionesAsociadas := ["delegacionSupervisionMC_ValidaArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Revocatoria de medidas cautelares con informe de ejecución y apelación en 3 días.", funcionesAsociadas := ["plazoApelacionNegativaRevocatoriaDiasArt35", "revocatoriaMC_ValidaArt35", "apelacionNegativaRevocatoriaEnTerminoArt35"] }
  , { unidadId := "art-36", categoria := .estandar_abierto { unidadId := "art-36", conceptoIndeterminado := "Carácter excepcional y necesidad discrecional de convocar a audiencia en medidas cautelares", motivoAbstencion := "Sujeto a apreciación judicial de necesidad excepcional sin criterios numéricos.", autoridadInterprete := "Jueza o juez competente" }, resumen := "Estándar abierto sobre audiencia excepcional en medidas cautelares.", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Prohibición de interponer medida cautelar contra otra medida cautelar por el mismo hecho.", funcionesAsociadas := ["procedeMCContraOtraMC_Art37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Remisión obligatoria de medidas cautelares adoptadas o negadas a la Corte Constitucional.", funcionesAsociadas := ["debeRemitirMCaCC_Art38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Objeto residual de la Acción de Protección frente a garantías específicas.", funcionesAsociadas := ["procedeObjetoResidualAP_Art39"] }
  , { unidadId := "art-43", categoria := .regla_derrotable, resumen := "Hábeas corpus: prohibición detención por deudas salvo alimentos, caducidad 6m/12m y puesta a disposición en 24h.", funcionesAsociadas := ["TipoDelitoPrisionPreventivaArt43", "caducidadPrisionMesesArt43", "caducidadReclusionMesesArt43", "plazoPuestaDisposicionHorasArt43", "caducaPrisionPreventivaArt43", "detencionCumplePlazoPuestaDisposicionArt43", "detencionPorDeudasPermitidaArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Trámite de hábeas corpus: audiencia 24h, notificación 24h y reglas de competencia/apelación.", funcionesAsociadas := ["AutoridadOrdenPrisionArt44", "OrganoApelacionHC_Art44", "plazoAudienciaHC_HorasArt44", "plazoNotificacionHC_HorasArt44", "plazosTramiteHC_ValidosArt44", "organoApelacionHC_PrisionPreventivaArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Reglas de decisión en hábeas corpus y presunción de privación arbitraria o ilegítima.", funcionesAsociadas := ["presumePrivacionArbitrariaArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Convocatoria obligatoria a Policía Nacional y ministro competente ante desaparición forzada.", funcionesAsociadas := ["debeConvocarPoliciaYMinistroArt46"] }
  , { unidadId := "art-47", categoria := .regla_derrotable, resumen := "Acción de acceso a la información pública y excepción de reserva o confidencialidad legal.", funcionesAsociadas := ["procedeAccesoInfoPublicaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Deber de comunicar archivo donde reposa la información y competencia territorial.", funcionesAsociadas := ["deberComunicacionArchivoAccesoInfoArt48"] }
  , { unidadId := "art-49", categoria := .regla_derrotable, resumen := "Hábeas data: acceso gratuito, rectificación y excepción legal contra eliminación en archivos públicos.", funcionesAsociadas := ["solicitudHabeasDataPermitidaArt49"] }
  , { unidadId := "art-50", categoria := .estandar_abierto { unidadId := "art-50", conceptoIndeterminado := "Plazo razonable para responder solicitudes de datos personales cuya falta genera negativa tácita", motivoAbstencion := "La regla jurisprudencial incorporada en el artículo dispone que la razonabilidad del plazo sea calificada caso a caso por el juez según cantidad de información, tipo de pedido y conducta del administrado.", autoridadInterprete := "Jueza o juez competente al calificar la demanda de hábeas data" }, resumen := "Causales de hábeas data y estándar abierto de plazo razonable para respuesta.", funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Legitimación activa de persona natural o jurídica en hábeas data.", funcionesAsociadas := ["legitimacionHabeasDataArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Objeto de la acción por incumplimiento: obligación de hacer o no hacer clara, expresa y exigible.", funcionesAsociadas := ["obligacionCumpleRequisitosArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Legitimación pasiva de autoridades públicas y particulares obligados en acción por incumplimiento.", funcionesAsociadas := ["legitimadoPasivoIncumplimientoArt53"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Requisitos taxativos de la demanda de acción por incumplimiento.", funcionesAsociadas := ["demandaIncumplimientoCompletaArt55"] }
  , { unidadId := "art-56", categoria := .regla_derrotable, resumen := "Causales de improcedencia de acción por incumplimiento, derrotable por perjuicio grave e inminente.", funcionesAsociadas := ["improcedenteIncumplimientoArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Trámite ante CC en acción por incumplimiento: notificación 24h, audiencia 2d, prueba 8d y sentencia 2d.", funcionesAsociadas := ["plazoNotificacionIncumplimientoHorasArt57", "plazoAudienciaIncumplimientoDiasArt57", "plazoPruebaIncumplimientoDiasArt57", "plazoSentenciaIncumplimientoDiasArt57", "tramiteIncumplimientoEnTerminoArt57"] }
  , { unidadId := "art-58", categoria := .definicion, resumen := "Objeto de la Acción Extraordinaria de Protección sobre sentencias, autos definitivos y resoluciones.", funcionesAsociadas := ["TipoDecisionAEP_Art58", "objetoImpugnableAEP_Art58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Legitimación activa en Acción Extraordinaria de Protección.", funcionesAsociadas := ["legitimacionAEP_Art59"] }
  , { unidadId := "art-61", categoria := .regla_derrotable, resumen := "Requisitos de demanda de AEP y agotamiento de recursos con excepciones.", funcionesAsociadas := ["demandaAEPCompletaArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Remisión de AEP en 5 días, admisión en 10 días y 8 requisitos de admisibilidad.", funcionesAsociadas := ["plazoRemisionAEP_DiasArt62", "plazoAdmisionAEP_DiasArt62", "admisionAEP_ValidaArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Término máximo de 30 días para resolver la Acción Extraordinaria de Protección.", funcionesAsociadas := ["plazoResolucionAEP_DiasArt63", "resolucionAEP_EnTerminoArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Sanción al abogado por AEP infundada y suspensión por reincidencia.", funcionesAsociadas := ["sancionAbogadoAEP_InfundadaArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "AEP contra decisiones de justicia indígena en término de 20 días desde su conocimiento.", funcionesAsociadas := ["plazoAEP_IndigenaDiasArt65", "impugnacionJusticiaIndigenaProcedeArt65"] }
  , { unidadId := "art-66", categoria := .regla_mixta, resumen := "Trámite intercultural de AEP indígena: reducción a escrito en 20 días y protección absoluta a mujeres.", funcionesAsociadas := ["plazoReduccionEscritoIndigenaDiasArt66", "tramiteJusticiaIndigenaValidoArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Acción de repetición por dolo o culpa grave y prescripción de 4 años desde el pago total.", funcionesAsociadas := ["plazoPrescripcionRepeticionAniosArt67", "repeticionEnPlazoArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Legitimación y patrocinio en acción de repetición por entidad, GAD o PGE.", funcionesAsociadas := ["patrocinioRepeticionValidoArt68"] }
  , { unidadId := "art-69", categoria := .regla_derrotable, resumen := "Investigación previa de responsables hasta 20 días y acción subsidiaria contra máxima autoridad.", funcionesAsociadas := ["plazoInvestigacionRepeticionDiasArt69", "investigacionRepeticionValidaArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Requisitos de demanda de repetición con exención de justificativo de pago para particulares.", funcionesAsociadas := ["demandaRepeticionCompletaArt70"] }
  , { unidadId := "art-71", categoria := .no_operativa, resumen := "Remisión al procedimiento ordinario ante Corte Provincial y reglas del COGEP.", funcionesAsociadas := [] }
  , { unidadId := "art-72", categoria := .estandar_abierto { unidadId := "art-72", conceptoIndeterminado := "Proporción de responsabilidad y prohibición de dejar en estado de necesidad a la persona responsable", motivoAbstencion := "La determinación del grado de responsabilidad y del umbral de estado de necesidad carece de fórmula numérica legal.", autoridadInterprete := "Sala de lo Contencioso Administrativo competente" }, resumen := "Estándar abierto sobre fijación de montos de repetición sin dejar en estado de necesidad.", funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Recurso de apelación en repetición ante Sala de lo Contencioso Administrativo de la CNJ.", funcionesAsociadas := ["apelacionRepeticionAnteCNJ_ValidaArt73"] }
  , { unidadId := "art-74", categoria := .no_operativa, resumen := "Finalidad declarativa general del control abstracto de constitucionalidad.", funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Catálogo de competencias de control abstracto de la Corte Constitucional.", funcionesAsociadas := ["MateriaControlAbstractoArt75", "esCompetenciaControlAbstractoArt75"] }
  , { unidadId := "art-76", categoria := .regla_derrotable, resumen := "Principios de control abstracto: control de normas derogadas con efectos y unidad normativa.", funcionesAsociadas := ["procedeControlNormaDerogadaArt76", "configuraUnidadNormativaArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Legitimación universal para proponer demanda de inconstitucionalidad.", funcionesAsociadas := ["legitimacionInconstitucionalidadArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Plazo de interposición: imprescriptible por fondo y 1 año desde vigencia por forma.", funcionesAsociadas := ["plazoInconstitucionalidadFormaAniosArt78", "accionInconstitucionalidadEnPlazoArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Requisitos formales y materiales de la demanda de inconstitucionalidad.", funcionesAsociadas := ["demandaInconstitucionalidadCompletaArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Admisión de demanda abstracta en 15 días y traslado por 15 días al órgano emisor.", funcionesAsociadas := ["plazoAdmisionAbstractoDiasArt80", "plazoTrasladoEmisorDiasArt80", "admisionYTrasladoAbstractoEnTerminoArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Sorteo por Secretaría General tras admisión para designar ponente.", funcionesAsociadas := ["correspondeSorteoPonenteArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Acumulación obligatoria de demandas con coincidencia total o parcial de normas.", funcionesAsociadas := ["debeAcumularDemandasArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Inadmisión subsanable con término de 5 días para corregir y sin recurso.", funcionesAsociadas := ["plazoCorreccionDemandaAbstractaDiasArt83", "correccionDemandaEnTerminoArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Causales de rechazo de demanda abstracta (incl. no corrección en 5 días) sin recurso.", funcionesAsociadas := ["plazoCorreccionRechazoDiasArt84", "debeRechazarDemandaAbstractaArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Término de 10 días desde el sorteo para intervención pública y del órgano emisor.", funcionesAsociadas := ["plazoIntervencionSustanciacionDiasArt85", "intervencionSustanciacionEnTerminoArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Extensión de hasta 15 días para proyecto de sentencia por informes técnicos.", funcionesAsociadas := ["extensionProyectoInformesDiasArt86", "extensionProyectoConInformesEnTerminoArt86"] }
  , { unidadId := "art-87", categoria := .regla_mixta, resumen := "Audiencia pública solicitada en 5 días y realizada en 5 días siguientes.", funcionesAsociadas := ["plazoSolicitudAudienciaDiasArt87", "plazoRealizacionAudienciaDiasArt87", "audienciaPublicaEnTerminoArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Término de 20 días para presentación de criterios de las juezas y jueces de la Corte.", funcionesAsociadas := ["plazoCriteriosJuecesDiasArt88", "criterioJuezEnTerminoArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Presentación del proyecto de sentencia en 15 días y observaciones en 5 días.", funcionesAsociadas := ["plazoProyectoSentenciaDiasArt89", "plazoObservacionesProyectoDiasArt89", "tramiteProyectoSentenciaEnTerminoArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Decisión del Pleno en 10 días y mayoría absoluta de 5 votos.", funcionesAsociadas := ["plazoDecisionPlenoDiasArt90", "mayoriaAbsolutaPlenoArt90", "decisionPlenoValidaArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Estructura obligatoria de la sentencia constitucional en control abstracto.", funcionesAsociadas := ["sentenciaAbstractaCompletaArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Entrega de votos concurrentes o salvados en el término de 10 días.", funcionesAsociadas := ["plazoVotosParticularesDiasArt92", "votoParticularEnTerminoArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Publicación en Registro Oficial en 10 días y notificación en 24 horas.", funcionesAsociadas := ["plazoPublicacionRO_DiasArt93", "plazoNotificacionSentenciaHorasArt93", "publicacionYNotificacionEnPlazoArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Aclaración y ampliación solicitada en 3 días y resuelta en 8 días.", funcionesAsociadas := ["plazoSolicitudAclaracionDiasArt94", "plazoResolucionAclaracionDiasArt94", "aclaracionEnTerminoArt94"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Reducción de términos en procesos especiales: 20→10, 15→7, 10→5 y 5→3 días.", funcionesAsociadas := ["reducirTerminoArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Acción pública de inconstitucionalidad contra actos normativos o administrativos generales.", funcionesAsociadas := ["procedeAccionPublicaInconstArt98"] }
  , { unidadId := "art-99", categoria := .definicion, resumen := "Mecanismos de control constitucional de enmiendas, reformas y cambios constitucionales.", funcionesAsociadas := ["MecanismoControlReformaConstArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Envío previo obligatorio a CC para dictamen de procedimiento según origen de iniciativa.", funcionesAsociadas := ["remisionPreviaDictamenProcedimientoArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Regla de procedencia de Asamblea Constituyente (Art. 444 CRE) vs enmienda/reforma.", funcionesAsociadas := ["ViaReformaConstitucionalArt101", "viaReformaConstitucionalArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Control constitucional previo obligatorio de convocatoria a referendo reformatorio.", funcionesAsociadas := ["requiereControlPrevioReferendoArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Parámetros de control formal de convocatoria a referendo.", funcionesAsociadas := ["controlFormalConvocatoriaReferendoArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Requisitos de neutralidad, concordancia y causalidad de considerandos introductorios.", funcionesAsociadas := ["considerandosReferendoValidosArt104"] }
  , { unidadId := "art-105", categoria := .regla_derrotable, resumen := "Parámetros del cuestionario electoral y dictamen favorable ficto tras 20 días.", funcionesAsociadas := ["plazoControlPrevioReferendoDiasArt105", "cuestionarioReferendoValidoArt105", "dictamenFavorableFictoReferendoArt105"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_logjcc_b1_prohibido_denegar_justicia_art2 :
    ∀ (b : Bool), prohibidoDenegarJusticiaArt2 b = true := by
  intro b
  rfl

theorem thm_logjcc_b1_medida_cautelar_nunca_privativa_libertad_art26 :
    ∀ (adecuada : Bool), medidaCautelarPermitidaArt26 true adecuada = false := by
  intro adecuada
  rfl

theorem thm_logjcc_b1_medida_cautelar_sin_prejuzgamiento_art28 :
    ∀ (otorgada : Bool), medidaCautelarConstituyePrejuzgamientoOPruebaArt28 otorgada = false := by
  intro otorgada
  rfl

theorem thm_logjcc_b1_prohibida_mc_contra_mc_art37 :
    procedeMCContraOtraMC_Art37 true = false := by
  rfl

theorem thm_logjcc_b1_prescripcion_repeticion_mas_de_4_anios_art67 :
    ∀ (dolo : Bool) (a : Anios),
      a.valor > 4 → repeticionEnPlazoArt67 dolo a = false := by
  intro dolo a ha
  unfold repeticionEnPlazoArt67 plazoPrescripcionRepeticionAniosArt67
  have hf : decide (a.valor ≤ 4) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_logjcc_b1_inconstitucionalidad_fondo_siempre_en_plazo_art78 :
    ∀ (a : Anios), accionInconstitucionalidadEnPlazoArt78 true a = true := by
  intro a
  rfl

theorem thm_logjcc_b1_reduccion_terminos_monotona_art97 :
    ∀ (d : Dias),
      (d.valor = 20 ∨ d.valor = 15 ∨ d.valor = 10 ∨ d.valor = 5) →
      (reducirTerminoArt97 d).valor < d.valor := by
  intro d hd
  rcases d with ⟨v⟩
  simp only at hd
  rcases hd with rfl | rfl | rfl | rfl <;> decide

theorem thm_logjcc_b1_restringe_derechos_exige_constituyente_art101 :
    ∀ (m : Bool), viaReformaConstitucionalArt101 true m = .asambleaConstituyenteArt444 := by
  intro m
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    puedeApartarsePrecedenteArt2 true true true = true ∧
    puedeApartarsePrecedenteArt2 false true true = false ∧
    prohibidoDenegarJusticiaArt2 true = true ∧
    procedimientoGarantiaValidoArt4 true false true false false = true ∧
    procedimientoGarantiaValidoArt4 false false true false false = false ∧
    tramiteCompetenciaPrimeraInstanciaArt7 true false true true = true ∧
    tramiteCompetenciaPrimeraInstanciaArt7 false false true true = false ∧
    generaResponsabilidadJuezIncompetenteArt7 false true = true ∧
    generaResponsabilidadJuezIncompetenteArt7 true true = false ∧
    debeReducirseAEscritoArt8 .demandaGarantia = true ∧
    debeReducirseAEscritoArt8 .intervencionOralAudiencia = false ∧
    reglaProcesalComunCumplidaArt8 false false = true ∧
    reglaProcesalComunCumplidaArt8 true false = false ∧
    tieneLegitimacionActivaGeneralArt9 .defensorDelPueblo = true ∧
    tieneLegitimacionActivaGeneralArt9 .terceroSinAfectacionNiRepresentacion = false ∧
    debeTramitarDemandaArt10 true ⟨2⟩ false = true ∧
    debeTramitarDemandaArt10 true ⟨3⟩ false = true ∧
    debeTramitarDemandaArt10 true ⟨4⟩ false = false ∧
    debeTramitarDemandaArt10 true ⟨4⟩ true = true ∧
    facultadesAfectadoInterpuestaPersonaArt11 true true = true ∧
    facultadesAfectadoInterpuestaPersonaArt11 false true = false ∧
    intervencionTerceroAdmisibleArt12 true true false = true ∧
    intervencionTerceroAdmisibleArt12 true false false = false := by
  decide

example :
    tiemposAudienciaValidosArt14 ⟨19⟩ ⟨9⟩ ⟨19⟩ ⟨9⟩ true ⟨9⟩ = true ∧
    tiemposAudienciaValidosArt14 ⟨20⟩ ⟨10⟩ ⟨20⟩ ⟨10⟩ true ⟨10⟩ = true ∧
    tiemposAudienciaValidosArt14 ⟨21⟩ ⟨10⟩ ⟨20⟩ ⟨10⟩ true ⟨10⟩ = false ∧
    tiemposAudienciaValidosArt14 ⟨20⟩ ⟨11⟩ ⟨20⟩ ⟨10⟩ true ⟨10⟩ = false ∧
    tiemposAudienciaValidosArt14 ⟨20⟩ ⟨10⟩ ⟨20⟩ ⟨10⟩ true ⟨11⟩ = false ∧
    audienciaContinuaPeseAusenciaArt14 true false false = true ∧
    audienciaContinuaPeseAusenciaArt14 true false true = false ∧
    terminacionProcesoValidaArt15 false false false false ⟨47⟩ = true ∧
    terminacionProcesoValidaArt15 false false false false ⟨48⟩ = true ∧
    terminacionProcesoValidaArt15 false false false false ⟨49⟩ = false ∧
    terminacionProcesoValidaArt15 true false false false ⟨0⟩ = true ∧
    terminacionProcesoValidaArt15 true true false false ⟨0⟩ = false ∧
    terminoPruebaValidoArt16 ⟨7⟩ false = true ∧
    terminoPruebaValidoArt16 ⟨8⟩ false = true ∧
    terminoPruebaValidoArt16 ⟨9⟩ false = false ∧
    terminoPruebaValidoArt16 ⟨9⟩ true = true ∧
    presuncionCertezaHechosArt16 true true false false = true ∧
    presuncionCertezaHechosArt16 true true false true = false ∧
    sentenciaCumpleContenidoMinimoArt17 true true true true = true ∧
    sentenciaCumpleContenidoMinimoArt17 true true true false = false ∧
    audienciaReparacionEnTerminoArt18 true ⟨7⟩ = true ∧
    audienciaReparacionEnTerminoArt18 true ⟨8⟩ = true ∧
    audienciaReparacionEnTerminoArt18 true ⟨9⟩ = false ∧
    remisionResponsabilidadEstatalValidaArt20 true true true true = true ∧
    remisionResponsabilidadEstatalValidaArt20 true true true false = false := by
  decide

example :
    puedeArchivarProcesoArt21 true = true ∧
    puedeArchivarProcesoArt21 false = false ∧
    actoUlteriorPermitidoArt22 false = true ∧
    actoUlteriorPermitidoArt22 true = false ∧
    regimenSancionIncumplimientoArt22 true false false false = true ∧
    regimenSancionIncumplimientoArt22 false false false false = false ∧
    configuraAbusoDerechoArt23 false true = true ∧
    configuraAbusoDerechoArt23 false false = false ∧
    remisionASeleccionEnTerminoArt25 ⟨2⟩ = true ∧
    remisionASeleccionEnTerminoArt25 ⟨3⟩ = true ∧
    remisionASeleccionEnTerminoArt25 ⟨4⟩ = false ∧
    sentenciaSeleccionadaExcluidaPorTiempoArt25 false ⟨19⟩ = false ∧
    sentenciaSeleccionadaExcluidaPorTiempoArt25 false ⟨20⟩ = false ∧
    sentenciaSeleccionadaExcluidaPorTiempoArt25 false ⟨21⟩ = true ∧
    sentenciaRevisionCC_EnTerminoArt25 ⟨39⟩ false = true ∧
    sentenciaRevisionCC_EnTerminoArt25 ⟨40⟩ false = true ∧
    sentenciaRevisionCC_EnTerminoArt25 ⟨41⟩ false = false ∧
    medidaCautelarPermitidaArt26 false true = true ∧
    medidaCautelarPermitidaArt26 true true = false ∧
    procedeMedidaCautelarArt27 true false false false = true ∧
    procedeMedidaCautelarArt27 true false false true = false ∧
    medidaCautelarConstituyePrejuzgamientoOPruebaArt28 true = false ∧
    incumplimientoMC_EquiparadoASentenciaArt30 true = true ∧
    tramitePeticionConjuntaMC_ValidoArt32 true true = true ∧
    resolucionMC_ValidaArt33 false false true = true ∧
    delegacionSupervisionMC_ValidaArt34 true = true := by
  decide

example :
    revocatoriaMC_ValidaArt35 true true = true ∧
    apelacionNegativaRevocatoriaEnTerminoArt35 ⟨2⟩ = true ∧
    apelacionNegativaRevocatoriaEnTerminoArt35 ⟨3⟩ = true ∧
    apelacionNegativaRevocatoriaEnTerminoArt35 ⟨4⟩ = false ∧
    procedeMCContraOtraMC_Art37 true = false ∧
    procedeMCContraOtraMC_Art37 false = true ∧
    debeRemitirMCaCC_Art38 true = true ∧
    procedeObjetoResidualAP_Art39 false = true ∧
    procedeObjetoResidualAP_Art39 true = false ∧
    caducaPrisionPreventivaArt43 .sancionadoConPrision ⟨5⟩ = false ∧
    caducaPrisionPreventivaArt43 .sancionadoConPrision ⟨6⟩ = true ∧
    caducaPrisionPreventivaArt43 .sancionadoConPrision ⟨7⟩ = true ∧
    caducaPrisionPreventivaArt43 .sancionadoConReclusion ⟨11⟩ = false ∧
    caducaPrisionPreventivaArt43 .sancionadoConReclusion ⟨12⟩ = true ∧
    caducaPrisionPreventivaArt43 .sancionadoConReclusion ⟨13⟩ = true ∧
    detencionCumplePlazoPuestaDisposicionArt43 ⟨23⟩ = true ∧
    detencionCumplePlazoPuestaDisposicionArt43 ⟨24⟩ = true ∧
    detencionCumplePlazoPuestaDisposicionArt43 ⟨25⟩ = false ∧
    detencionPorDeudasPermitidaArt43 true = true ∧
    detencionPorDeudasPermitidaArt43 false = false ∧
    plazosTramiteHC_ValidosArt44 ⟨23⟩ ⟨23⟩ = true ∧
    plazosTramiteHC_ValidosArt44 ⟨24⟩ ⟨24⟩ = true ∧
    plazosTramiteHC_ValidosArt44 ⟨25⟩ ⟨24⟩ = false ∧
    plazosTramiteHC_ValidosArt44 ⟨24⟩ ⟨25⟩ = false ∧
    organoApelacionHC_PrisionPreventivaArt44 .corteNacional = .otraSalaEspecializadaCNJ := by
  decide

example :
    presumePrivacionArbitrariaArt45 false true false false false = true ∧
    presumePrivacionArbitrariaArt45 false false false false false = false ∧
    debeConvocarPoliciaYMinistroArt46 true true = true ∧
    debeConvocarPoliciaYMinistroArt46 true false = false ∧
    procedeAccesoInfoPublicaArt47 true true false = true ∧
    procedeAccesoInfoPublicaArt47 true true true = false ∧
    deberComunicacionArchivoAccesoInfoArt48 false true = true ∧
    deberComunicacionArchivoAccesoInfoArt48 false false = false ∧
    solicitudHabeasDataPermitidaArt49 true false false = true ∧
    solicitudHabeasDataPermitidaArt49 false true true = false ∧
    legitimacionHabeasDataArt51 true = true ∧
    obligacionCumpleRequisitosArt52 true true true = true ∧
    legitimadoPasivoIncumplimientoArt53 false true false = true ∧
    demandaIncumplimientoCompletaArt55 true true true true true true = true ∧
    improcedenteIncumplimientoArt56 false false true false false = true ∧
    improcedenteIncumplimientoArt56 false false true true false = false ∧
    tramiteIncumplimientoEnTerminoArt57 ⟨23⟩ ⟨1⟩ true ⟨7⟩ ⟨1⟩ = true ∧
    tramiteIncumplimientoEnTerminoArt57 ⟨24⟩ ⟨2⟩ true ⟨8⟩ ⟨2⟩ = true ∧
    tramiteIncumplimientoEnTerminoArt57 ⟨25⟩ ⟨2⟩ true ⟨8⟩ ⟨2⟩ = false ∧
    tramiteIncumplimientoEnTerminoArt57 ⟨24⟩ ⟨3⟩ true ⟨8⟩ ⟨2⟩ = false ∧
    tramiteIncumplimientoEnTerminoArt57 ⟨24⟩ ⟨2⟩ true ⟨9⟩ ⟨2⟩ = false ∧
    tramiteIncumplimientoEnTerminoArt57 ⟨24⟩ ⟨2⟩ true ⟨8⟩ ⟨3⟩ = false := by
  decide

example :
    objetoImpugnableAEP_Art58 .autoDefinitivo = true ∧
    objetoImpugnableAEP_Art58 .providenciaTramiteNoDefinitiva = false ∧
    legitimacionAEP_Art59 true = true ∧
    demandaAEPCompletaArt61 true true false true true true true = true ∧
    demandaAEPCompletaArt61 true true false false true true true = false ∧
    admisionAEP_ValidaArt62 ⟨4⟩ ⟨9⟩ true true true true true true true true false = true ∧
    admisionAEP_ValidaArt62 ⟨5⟩ ⟨10⟩ true true true true true true true true false = true ∧
    admisionAEP_ValidaArt62 ⟨6⟩ ⟨10⟩ true true true true true true true true false = false ∧
    admisionAEP_ValidaArt62 ⟨5⟩ ⟨11⟩ true true true true true true true true false = false ∧
    resolucionAEP_EnTerminoArt63 ⟨29⟩ = true ∧
    resolucionAEP_EnTerminoArt63 ⟨30⟩ = true ∧
    resolucionAEP_EnTerminoArt63 ⟨31⟩ = false ∧
    sancionAbogadoAEP_InfundadaArt64 true false = true ∧
    impugnacionJusticiaIndigenaProcedeArt65 true ⟨19⟩ = true ∧
    impugnacionJusticiaIndigenaProcedeArt65 true ⟨20⟩ = true ∧
    impugnacionJusticiaIndigenaProcedeArt65 true ⟨21⟩ = false ∧
    tramiteJusticiaIndigenaValidoArt66 ⟨19⟩ false = true ∧
    tramiteJusticiaIndigenaValidoArt66 ⟨20⟩ false = true ∧
    tramiteJusticiaIndigenaValidoArt66 ⟨21⟩ false = false ∧
    tramiteJusticiaIndigenaValidoArt66 ⟨20⟩ true = false ∧
    repeticionEnPlazoArt67 true ⟨3⟩ = true ∧
    repeticionEnPlazoArt67 true ⟨4⟩ = true ∧
    repeticionEnPlazoArt67 true ⟨5⟩ = false ∧
    patrocinioRepeticionValidoArt68 true true false = true ∧
    investigacionRepeticionValidaArt69 ⟨19⟩ true false false = true ∧
    investigacionRepeticionValidaArt69 ⟨20⟩ true false false = true ∧
    investigacionRepeticionValidaArt69 ⟨21⟩ true false false = false ∧
    demandaRepeticionCompletaArt70 true true false true = true ∧
    apelacionRepeticionAnteCNJ_ValidaArt73 true = true := by
  decide

example :
    esCompetenciaControlAbstractoArt75 .tratadoInternacional = true ∧
    esCompetenciaControlAbstractoArt75 .consultaPopularRevocatoriaMandato = false ∧
    procedeControlNormaDerogadaArt76 true = true ∧
    configuraUnidadNormativaArt76 false true false = true ∧
    legitimacionInconstitucionalidadArt77 true = true ∧
    accionInconstitucionalidadEnPlazoArt78 false ⟨0⟩ = true ∧
    accionInconstitucionalidadEnPlazoArt78 false ⟨1⟩ = true ∧
    accionInconstitucionalidadEnPlazoArt78 false ⟨2⟩ = false ∧
    demandaInconstitucionalidadCompletaArt79 true true true true true true true = true ∧
    admisionYTrasladoAbstractoEnTerminoArt80 ⟨14⟩ ⟨14⟩ = true ∧
    admisionYTrasladoAbstractoEnTerminoArt80 ⟨15⟩ ⟨15⟩ = true ∧
    admisionYTrasladoAbstractoEnTerminoArt80 ⟨16⟩ ⟨15⟩ = false ∧
    admisionYTrasladoAbstractoEnTerminoArt80 ⟨15⟩ ⟨16⟩ = false ∧
    correspondeSorteoPonenteArt81 true = true ∧
    debeAcumularDemandasArt82 true = true ∧
    correccionDemandaEnTerminoArt83 ⟨4⟩ false = true ∧
    correccionDemandaEnTerminoArt83 ⟨5⟩ false = true ∧
    correccionDemandaEnTerminoArt83 ⟨6⟩ false = false ∧
    debeRechazarDemandaAbstractaArt84 false false ⟨4⟩ false false = false ∧
    debeRechazarDemandaAbstractaArt84 false false ⟨5⟩ false false = false ∧
    debeRechazarDemandaAbstractaArt84 false false ⟨6⟩ false false = true ∧
    intervencionSustanciacionEnTerminoArt85 ⟨9⟩ = true ∧
    intervencionSustanciacionEnTerminoArt85 ⟨10⟩ = true ∧
    intervencionSustanciacionEnTerminoArt85 ⟨11⟩ = false := by
  decide

example :
    extensionProyectoConInformesEnTerminoArt86 ⟨14⟩ = true ∧
    extensionProyectoConInformesEnTerminoArt86 ⟨15⟩ = true ∧
    extensionProyectoConInformesEnTerminoArt86 ⟨16⟩ = false ∧
    audienciaPublicaEnTerminoArt87 ⟨4⟩ ⟨4⟩ = true ∧
    audienciaPublicaEnTerminoArt87 ⟨5⟩ ⟨5⟩ = true ∧
    audienciaPublicaEnTerminoArt87 ⟨6⟩ ⟨5⟩ = false ∧
    audienciaPublicaEnTerminoArt87 ⟨5⟩ ⟨6⟩ = false ∧
    criterioJuezEnTerminoArt88 ⟨19⟩ = true ∧
    criterioJuezEnTerminoArt88 ⟨20⟩ = true ∧
    criterioJuezEnTerminoArt88 ⟨21⟩ = false ∧
    tramiteProyectoSentenciaEnTerminoArt89 ⟨14⟩ ⟨4⟩ = true ∧
    tramiteProyectoSentenciaEnTerminoArt89 ⟨15⟩ ⟨5⟩ = true ∧
    tramiteProyectoSentenciaEnTerminoArt89 ⟨16⟩ ⟨5⟩ = false ∧
    tramiteProyectoSentenciaEnTerminoArt89 ⟨15⟩ ⟨6⟩ = false ∧
    decisionPlenoValidaArt90 ⟨9⟩ 4 = false ∧
    decisionPlenoValidaArt90 ⟨10⟩ 5 = true ∧
    decisionPlenoValidaArt90 ⟨10⟩ 6 = true ∧
    decisionPlenoValidaArt90 ⟨11⟩ 5 = false ∧
    sentenciaAbstractaCompletaArt91 true true true = true ∧
    votoParticularEnTerminoArt92 ⟨9⟩ = true ∧
    votoParticularEnTerminoArt92 ⟨10⟩ = true ∧
    votoParticularEnTerminoArt92 ⟨11⟩ = false ∧
    publicacionYNotificacionEnPlazoArt93 ⟨9⟩ ⟨23⟩ = true ∧
    publicacionYNotificacionEnPlazoArt93 ⟨10⟩ ⟨24⟩ = true ∧
    publicacionYNotificacionEnPlazoArt93 ⟨11⟩ ⟨24⟩ = false ∧
    publicacionYNotificacionEnPlazoArt93 ⟨10⟩ ⟨25⟩ = false := by
  decide

example :
    aclaracionEnTerminoArt94 ⟨2⟩ ⟨7⟩ = true ∧
    aclaracionEnTerminoArt94 ⟨3⟩ ⟨8⟩ = true ∧
    aclaracionEnTerminoArt94 ⟨4⟩ ⟨8⟩ = false ∧
    aclaracionEnTerminoArt94 ⟨3⟩ ⟨9⟩ = false ∧
    reducirTerminoArt97 ⟨20⟩ = ⟨10⟩ ∧
    reducirTerminoArt97 ⟨15⟩ = ⟨7⟩ ∧
    reducirTerminoArt97 ⟨10⟩ = ⟨5⟩ ∧
    reducirTerminoArt97 ⟨5⟩ = ⟨3⟩ ∧
    reducirTerminoArt97 ⟨19⟩ = ⟨19⟩ ∧
    reducirTerminoArt97 ⟨21⟩ = ⟨21⟩ ∧
    reducirTerminoArt97 ⟨14⟩ = ⟨14⟩ ∧
    reducirTerminoArt97 ⟨16⟩ = ⟨16⟩ ∧
    reducirTerminoArt97 ⟨9⟩ = ⟨9⟩ ∧
    reducirTerminoArt97 ⟨11⟩ = ⟨11⟩ ∧
    reducirTerminoArt97 ⟨4⟩ = ⟨4⟩ ∧
    reducirTerminoArt97 ⟨6⟩ = ⟨6⟩ ∧
    procedeAccionPublicaInconstArt98 true true = true ∧
    remisionPreviaDictamenProcedimientoArt100 true true = true ∧
    viaReformaConstitucionalArt101 false false = .enmiendaOReformaOrdinaria ∧
    viaReformaConstitucionalArt101 true false = .asambleaConstituyenteArt444 ∧
    requiereControlPrevioReferendoArt102 true = true ∧
    controlFormalConvocatoriaReferendoArt103 true true true = true ∧
    considerandosReferendoValidosArt104 true true true true true = true ∧
    cuestionarioReferendoValidoArt105 true true true true = true ∧
    dictamenFavorableFictoReferendoArt105 false ⟨19⟩ = false ∧
    dictamenFavorableFictoReferendoArt105 false ⟨20⟩ = false ∧
    dictamenFavorableFictoReferendoArt105 false ⟨21⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelA.LOGJCC.Bloque01
