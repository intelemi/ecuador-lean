import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque04

Formalización granular integral de las 105 unidades del Bloque04 del
**Código de la Niñez y Adolescencia** (`codigo-de-la-ninez-y-adolescencia`, Arts. 281–374,
excluyendo `art-305`, `art-306`, `art-307` del núcleo artesanal):
- Procedimientos judiciales especiales: adopción (`72` h examen, `3` d completar, `5` d audiencia,
  adopción internacional, apelación en `1` audiencia), tenencia y mediación (Arts. 284–297)
- Libro Cuarto — Responsabilidad del Adolescente Infractor:
  - Comprobación de edad e identidad, legalidad y garantías procesales, defensor público en `24` h,
    reserva y sigilo de antecedentes salvo pena > `10` años, non bis in idem (Arts. 305-A–322)
  - Medidas cautelares personales y detención máx. `24` h; prohibición absoluta de detener niños;
    internamiento preventivo (< `14` años delitos graves / ≥ `14` años pena > `5` años) máx. `90` días (Arts. 323–332)
  - Acción penal fiscal, prescripción (`3` años delitos, `30` días contravenciones, mín. `6` meses medidas),
    investigación previa (`4`/`8` meses, `10` días cierre), flagrancia `24` h, instrucción (`45`/`30` d + `20` d),
    conciliación/mediación/suspensión a prueba (`1/4`–`1/3` medida) y remisión (Arts. 334–352)
  - Audiencia evaluatoria (`6`–`10` d, `48` h auto escrito), llamamiento a juicio (`10`–`15` d,
    modulado por Sentencia CC `9-17-CN/19` sobre separación de juez), juicio, sentencia (`3` d),
    cómputo (`24` h/d, `30` d/mes), protección embarazo (`90` d postparto), reparación integral,
    impugnación (`45` d Corte) y contravenciones (`10` d) (Arts. 354–368)
- Libro Quinto — Disposiciones comunes de medidas socioeducativas (Arts. 370–374).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-la-ninez-y-adolescencia"
def codigoPadre : String := "CodigoNinezAdolescencia"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-281", "art-282", "art-283", "art-284", "art-285", "art-286", "art-287", "art-288"
  , "art-289", "art-290", "art-291", "art-292", "art-293", "art-294", "art-295", "art-296"
  , "art-297", "art-298", "art-299", "art-300", "art-301", "art-302", "art-303", "art-304"
  , "art-305-a", "art-308", "art-309", "art-310", "art-311", "art-312", "art-313", "art-314"
  , "art-315", "art-316", "art-317", "art-318", "art-319", "art-320", "art-321", "art-322"
  , "art-323", "art-324", "art-325", "art-326", "art-327", "art-328", "art-329", "art-330"
  , "art-331", "art-332", "art-333", "art-334", "art-334-a", "art-334-b", "art-335", "art-336"
  , "art-337", "art-338", "art-339", "art-340", "art-341", "art-342", "art-342-a", "art-342-b"
  , "art-343", "art-344", "art-345", "art-346", "art-347", "art-348", "art-348-a", "art-348-b"
  , "art-348-c", "art-348-d", "art-349", "art-349-a", "art-350", "art-351", "art-352", "art-353"
  , "art-354", "art-355", "art-356", "art-357", "art-358", "art-359", "art-360", "art-361"
  , "art-362", "art-363", "art-363-a", "art-363-b", "art-363-c", "art-363-d", "art-363-e"
  , "art-364", "art-365", "art-366", "art-367", "art-368", "art-370", "art-371", "art-372"
  , "art-373", "art-374"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive MedioComprobacionEdadArt305A where
  | documentoPublicoIdentificacion
  | pruebaCientificaPericial
  deriving DecidableEq, Repr, BEq

inductive FinalidadProcesoJuzgamientoArt309 where
  | establecerGradoParticipacion
  | investigarCircunstanciasPersonalidadYEntorno
  | aplicarMedidaSocioeducativaReintegradora
  deriving DecidableEq, Repr, BEq

inductive MedidaCautelarPersonalArt324 where
  | permanenciaDomicilioVigilada
  | cuidadoPersonaOEntidad
  | presentacionPeriodicaAnteJuez
  | prohibicionAusentarsePaisOLocalidad
  | prohibicionConcurrirLugaresReuniones
  | prohibicionComunicacionDeterminada
  | privacionLibertadExcepcional
  deriving DecidableEq, Repr, BEq

inductive CausalAprehensionArt326 where
  | flagranciaAccionPublica
  | fugaCentroEspecializado
  | ordenJuezCompetente
  deriving DecidableEq, Repr, BEq

inductive DelitoGraveMenor14Art330 where
  | roboConResultadoMuerte
  | homicidio
  | asesinato
  | femicidio
  | sicariato
  | violacion
  | secuestroExtorsivo
  | genocidio
  | lesaHumanidad
  | delincuenciaOrganizada
  deriving DecidableEq, Repr, BEq

inductive SujetoProcesalJuvenilArt335 where
  | fiscalAdolescentesInfractores
  | adolescenteProcesado
  | victimaParticipante
  deriving DecidableEq, Repr, BEq

inductive AtribucionFiscalJuvenilArt336 where
  | dirigirInvestigacionPreprocesalYProcesal
  | decidirEjercicioAccionPenal
  | procurarTerminacionAnticipada
  | decidirRemision
  | solicitarProteccionVictimasYTestigos
  | dirigirInvestigacionPolicial
  | otrasFuncionesLegales
  deriving DecidableEq, Repr, BEq

inductive EtapaJuzgamientoArt340 where
  | instruccion
  | evaluacionYPreparatoriaJuicio
  | juicio
  deriving DecidableEq, Repr, BEq

inductive ResultadoConciliacionArt348 where
  | procesoTerminadoPorCumplimiento
  | procedimientoContinuaPorIncumplimiento
  | enjuiciamientoContinuaPorFaltaAceptacionVictima
  | enCursoCumplimientoSinPrescripcion
  deriving DecidableEq, Repr, BEq

inductive EfectoMediacionArt348D where
  | accionPenalExtinguida
  | procesoInicialContinua
  | enCursoSinImputacionPrescripcion
  deriving DecidableEq, Repr, BEq

structure EstructuraSentenciaArt362 where
  identificacionJuzgadorYAdolescente : Bool
  enunciacionPruebasYHechoProbado : Bool
  motivacionHechoYDerecho : Bool
  parteResolutiveYNormas : Bool
  medidaDuracionYCumplimiento : Bool
  reparacionIntegralYCumplimiento : Bool
  pronunciamientoActuacionFiscalDefensor : Bool
  ordenDestruccionMuestrasSustancias : Bool
  disposicionInformesSeguimiento : Bool
  firmaJuzgador : Bool
  deriving DecidableEq, Repr, BEq

inductive MecanismoReparacionArt363E where
  | restitucionSituacionAnterior
  | indemnizacionDanosMaterialesInmateriales
  | medidasSatisfaccionNoPecuniarias
  | garantiasNoRepeticion
  deriving DecidableEq, Repr, BEq

inductive RecursoImpugnacionArt366 where
  | apelacion
  | nulidad
  | hecho
  | casacion
  | revision
  deriving DecidableEq, Repr, BEq

inductive FinalidadMedidaSocioeducativaArt371 where
  | proteccionYDesarrolloIntegral
  | educacionEIntegracionFamiliar
  | competenciasLaboralesEInclusion
  | promocionDerechosConstitucionales
  deriving DecidableEq, Repr, BEq

inductive CategoriaMedidaSocioeducativaArt372 where
  | privativaDeLibertad
  | noPrivativaDeLibertad
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales — Adopción, Tenencia y Mediación
-- ============================================================================

/-- Art. 284 CONA: examen de demanda de adopción dentro de `72` horas; si hay omisión o documentos
    incompletos se conceden `3` días para completar, notificando a la Unidad Técnica de Adopciones. -/
def horasExamenDemandaAdopcionArt284 : Horas := ⟨72⟩
def diasCompletarDemandaAdopcionArt284 : Dias := ⟨3⟩

def calificacionDemandaAdopcionArt284
    (juezDomicilioNNA cumpleCOGEP adjuntaExpedienteUTA : Bool)
    (horasExamen : Horas) (documentosCompletos : Bool) (diasSubsanacion : Dias)
    (notificoUTA : Bool) : Bool :=
  juezDomicilioNNA && cumpleCOGEP && adjuntaExpedienteUTA && notificoUTA &&
  decide (horasExamen.valor ≤ horasExamenDemandaAdopcionArt284.valor) &&
  (documentosCompletos || decide (diasSubsanacion.valor ≤ diasCompletarDemandaAdopcionArt284.valor))

/-- Art. 285 CONA: audiencia de adopción dentro de `5` días hábiles siguientes a la notificación;
    concurrencia personal, audición a niño/niña y consentimiento obligatorio si es adolescente. -/
def maxDiasAudienciaAdopcionArt285 : Dias := ⟨5⟩

def audienciaAdopcionValidaArt285
    (diasDesdeNotificacion : Dias)
    (concurrenCandidatos esAdolescente consienteAdolescente oidoNinoCapaz : Bool) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ maxDiasAudienciaAdopcionArt285.valor) &&
  concurrenCandidatos &&
  (if esAdolescente then consienteAdolescente else oidoNinoCapaz)

/-- Art. 286 CONA: negativa injustificada a examen comparativo de ADN se tiene por negativa de
    consentimiento; si se funda en falta de recursos económicos aplica gratuidad (Art. 131 regla 4). -/
def consentimientoAdopcionTrasADNArt286
    (verificadaIdentidadYParentesco dudaFiliacion seNiegaADN faltaRecursosEconomicos : Bool) : Bool :=
  verificadaIdentidadYParentesco &&
  (!dudaFiliacion || !seNiegaADN || faltaRecursosEconomicos)

/-- Art. 287 CONA: sustanciación de apelación en Corte Superior en `1` sola audiencia en forma COGEP. -/
def numAudienciasApelacionAdopcionArt287 : Nat := 1

def sustanciacionApelacionAdopcionArt287
    (numAudiencias : Nat) (sentenciaFormaCOGEP : Bool) : Bool :=
  decide (numAudiencias == numAudienciasApelacionAdopcionArt287) && sentenciaFormaCOGEP

/-- Art. 288 CONA: requisitos documentales de la demanda de adopción internacional. -/
def demandaAdopcionInternacionalCompletaArt288
    (adjuntaExpArt183 adjuntaInformeUTA184 adjuntaActaAsignacion aceptaCandidato : Bool) : Bool :=
  adjuntaExpArt183 && adjuntaInformeUTA184 && adjuntaActaAsignacion && aceptaCandidato

/-- Art. 290 CONA: la resolución de tenencia debe disponer seguimiento periódico por Oficina Técnica. -/
def resolucionTenenciaDisponeSeguimientoArt290 (disponeSeguimientoOficinaTecnica : Bool) : Bool :=
  disponeSeguimientoOficinaTecnica

/-- Art. 291 CONA: el auto de tenencia considera la posición del NNA sin revelar lo declarado. -/
def autoTenenciaValidoArt291 (consideraPosicionNNA revelaDeclaracionNNA : Bool) : Bool :=
  consideraPosicionNNA && !revelaDeclaracionNNA

/-- Art. 294 CONA: mediación procedente en materias transigibles sin vulnerar derechos irrenunciables. -/
def procedeMediacionNinezArt294 (materiaTransigible vulneraDerechosIrrenunciables : Bool) : Bool :=
  materiaTransigible && !vulneraDerechosIrrenunciables

/-- Art. 295 CONA: mediación ante Centro autorizado, intervención personal/apoderado y opinión del NNA. -/
def desarrolloMediacionValidoArt295
    (centroAutorizado intervencionPersonalOApoderado nnaEnCondicionesOpinar oidoNNA : Bool) : Bool :=
  centroAutorizado && intervencionPersonalOApoderado && (!nnaEnCondicionesOpinar || oidoNNA)

/-- Art. 296 CONA: centros de mediación requieren autorización legal previa. -/
def centroMediacionHabilitadoArt296 (autorizadoLegalmente : Bool) : Bool :=
  autorizadoLegalmente

/-- Art. 297 CONA: aplicación supletoria de la ley especial en lo no previsto en este título. -/
def aplicaLeyEspecialMediacionSupletoriaArt297 (previstoEnTitulo : Bool) : Bool :=
  !previstoEnTitulo

-- ============================================================================
-- 3. Reglas ejecutables — Libro Cuarto: Garantías y Medidas Cautelares
-- ============================================================================

/-- Art. 305-A CONA: comprobación de edad e identidad antes de primera audiencia; prohibida
    la privación de libertad para este efecto; negativa a pericia requiere orden judicial. -/
def comprobacionEdadIdentidadValidaArt305A
    (medio : MedioComprobacionEdadArt305A)
    (antesPrimeraAudiencia negativaAdolescente tieneOrdenJudicial privacionLibertadParaComprobar : Bool) : Bool :=
  if privacionLibertadParaComprobar || !antesPrimeraAudiencia then false
  else match medio with
    | .documentoPublicoIdentificacion => true
    | .pruebaCientificaPericial => !negativaAdolescente || tieneOrdenJudicial

/-- Art. 308 CONA: legalidad penal previa (COIP) y ausencia de causales de inculpabilidad/exención. -/
def habilitadoJuzgamientoAdolescenteArt308
    (delitoTipificadoCOIPPrevio existeCausaInculpabilidad existeExencionResponsabilidad : Bool) : Bool :=
  delitoTipificadoCOIPPrevio && !existeCausaInculpabilidad && !existeExencionResponsabilidad

/-- Art. 309 CONA: finalidad múltiple del proceso de juzgamiento del adolescente. -/
def esFinalidadProcesoJuzgamientoArt309 (f : FinalidadProcesoJuzgamientoArt309) : Bool :=
  match f with
  | .establecerGradoParticipacion => true
  | .investigarCircunstanciasPersonalidadYEntorno => true
  | .aplicarMedidaSocioeducativaReintegradora => true

/-- Art. 310 CONA: adolescentes de comunidades indígenas juzgados por hechos en sus comunidades
    conforme a las disposiciones de este Código. -/
def juzgamientoAdolescenteIndigenaArt310 (seAjustaAlCodigo : Bool) : Bool :=
  seAjustaAlCodigo

/-- Art. 311 CONA: presunción de inocencia vigente mientras no exista resolución ejecutoriada. -/
def presuncionInocenciaVigenteArt311 (resolucionEjecutoriadaResponsabilidad : Bool) : Bool :=
  !resolucionEjecutoriadaResponsabilidad

/-- Art. 312 CONA: información inmediata en lengua materna/señas, silencio, abogado, familia e intérprete. -/
def garantiaInformacionInmediataArt312
    (informadoMotivosYAutoridad informadoSilencioYAbogado lenguaMaternaOSenas
     requiereInterprete tieneInterpreteGratuito informadosRepresentantes : Bool) : Bool :=
  informadoMotivosYAutoridad && informadoSilencioYAbogado && lenguaMaternaOSenas &&
  (!requiereInterprete || tieneInterpreteGratuito) && informadosRepresentantes

/-- Art. 313 CONA: asignación de defensor público en `24` horas y asunción dentro de `24` horas;
    falta de defensor produce nulidad de lo actuado en indefensión. -/
def horasAsignacionDefensorArt313 : Horas := ⟨24⟩
def horasAsuncionDefensorArt313 : Horas := ⟨24⟩

def defensaAdolescenteValidaArt313
    (tieneDefensorParticular : Bool) (horasAsignacion horasAsuncion : Horas)
    (actuoSinDefensor : Bool) : Bool :=
  if actuoSinDefensor then false
  else tieneDefensorParticular ||
    (decide (horasAsignacion.valor ≤ horasAsignacionDefensorArt313.valor) &&
     decide (horasAsuncion.valor ≤ horasAsuncionDefensorArt313.valor))

/-- Art. 314 CONA: acceso completo a piezas, escucha en cualquier instancia, interrogatorio oral
    y lengua de señas en discapacidad auditiva. -/
def derechosDefensaEnProcesoArt314
    (accesoCompletoPiezas escuchadoEnInstancia interrogaTestigosYPeritos
     discapacidadAuditiva cuentaLenguaSenas : Bool) : Bool :=
  accesoCompletoPiezas && escuchadoEnInstancia && interrogaTestigosYPeritos &&
  (!discapacidadAuditiva || cuentaLenguaSenas)

/-- Art. 315 CONA: impulso procesal con celeridad; retardo indebido acarrea sanción. -/
def actuacionSinRetardoIndebidoArt315 (retardoIndebido : Bool) : Bool :=
  !retardoIndebido

/-- Art. 316 CONA: instrucción clara y precisa sobre significado, objetivos y consecuencias. -/
def instruccionClaraActuacionesArt316 (instruidoConClaridad : Bool) : Bool :=
  instruidoConClaridad

/-- Art. 317 CONA: reserva procesal, prohibición de difusión identificatoria, destrucción del expediente
    al quedar en libertad y exclusión de antecedentes salvo delitos con pena > `10` años. -/
def umbralPenaAntecedentesAniosArt317 : Anios := ⟨10⟩

def registroAntecedentesYReservaValidoArt317
    (difundeIdentidad audienciaReservada enLibertad expedienteDestruido : Bool)
    (penaDelitoAnios : Anios) (constaEnCertificadoAntecedentes requerimientoMotivado : Bool) : Bool :=
  if difundeIdentidad || !audienciaReservada then false
  else
    let okDestruccion := !enLibertad || expedienteDestruido
    let puedeConstar := penaDelitoAnios.valor > umbralPenaAntecedentesAniosArt317.valor || requerimientoMotivado
    let okCertificado := !constaEnCertificadoAntecedentes || puedeConstar
    okDestruccion && okCertificado

/-- Art. 318 CONA: debido proceso, impugnabilidad ante superior y revisión de medidas. -/
def resolucionImpugnableYMedidaRevisableArt318
    (respetaDebidoProceso admiteImpugnacion admiteRevisionMedida : Bool) : Bool :=
  respetaDebidoProceso && admiteImpugnacion && admiteRevisionMedida

/-- Art. 320 CONA: non bis in idem tras cualquier forma de terminación del proceso. -/
def procedeNuevoJuzgamientoMismoHechoArt320 (procesoTerminadoMismoHecho : Bool) : Bool :=
  !procesoTerminadoMismoHecho

/-- Art. 321 CONA: privación de libertad como último recurso por orden escrita y revocable. -/
def privacionLibertadUltimoRecursoArt321
    (esUltimoRecurso tieneOrdenEscritaCompetente : Bool) : Bool :=
  esUltimoRecurso && tieneOrdenEscritaCompetente

/-- Art. 322 CONA: separación de centros respecto de adultos y ejecución secuencial de pena de adulto
    posterior al cumplimiento de la medida socioeducativa. -/
def ejecucionSeparadaYSecuencialArt322
    (separadoDeAdultos delitoEnMayoriaDuranteMedida ejecutaPenaTrasMedida : Bool) : Bool :=
  separadoDeAdultos && (!delitoEnMayoriaDuranteMedida || ejecutaPenaTrasMedida)

/-- Art. 323 CONA: taxatividad y aplicación restrictiva de medidas cautelares. -/
def medidaCautelarTaxativaValidaArt323
    (previstaEnCodigo aplicacionRestrictiva : Bool) : Bool :=
  previstaEnCodigo && aplicacionRestrictiva

/-- Art. 324 CONA: catálogo taxativo de medidas cautelares personales. -/
def esMedidaCautelarPersonalLegalArt324 (m : MedidaCautelarPersonalArt324) : Bool :=
  match m with
  | .permanenciaDomicilioVigilada => true
  | .cuidadoPersonaOEntidad => true
  | .presentacionPeriodicaAnteJuez => true
  | .prohibicionAusentarsePaisOLocalidad => true
  | .prohibicionConcurrirLugaresReuniones => true
  | .prohibicionComunicacionDeterminada => true
  | .privacionLibertadExcepcional => true

/-- Art. 325 CONA: orden escrita (Arts. 328-329), centro especializado, cero incomunicación y
    presunción de minoridad ante duda de edad. -/
def ejecucionMedidaCautelarPrivativaArt325
    (ordenEscritaMotivada centroEspecializado incomunicado verificadaEdad : Bool) : Bool :=
  ordenEscritaMotivada && centroEspecializado && !incomunicado && verificadaEdad

/-- Art. 326 CONA: aprehensión de adolescente por flagrancia/fuga/orden judicial hasta `24` horas sin
    fórmula de juicio; prohibición absoluta de detener o internar a niño o niña (< `12` años). -/
def maxHorasDetencionSinFormulaArt326 : Horas := ⟨24⟩
def edadMinimaAdolescenteArt326 : Anios := ⟨12⟩

def aprehensionAdolescenteValidaArt326
    (edadAnios : Anios) (causal : CausalAprehensionArt326) (horasDetenido : Horas) : Bool :=
  if edadAnios.valor < edadMinimaAdolescenteArt326.valor then false
  else match causal with
    | .flagranciaAccionPublica => decide (horasDetenido.valor ≤ maxHorasDetencionSinFormulaArt326.valor)
    | .fugaCentroEspecializado => decide (horasDetenido.valor ≤ maxHorasDetencionSinFormulaArt326.valor)
    | .ordenJuezCompetente => decide (horasDetenido.valor ≤ maxHorasDetencionSinFormulaArt326.valor)

/-- Art. 327 CONA: remisión inmediata al Fiscal, atención de salud si hay maltrato y libertad
    inmediata si el hecho no está tipificado en el COIP. -/
def actuacionFiscalPostAprehensionArt327
    (remitidoInmediatamenteFiscal senalesMaltrato trasladadoASalud
     tipificadoCOIP liberadoInmediatamente : Bool) : Bool :=
  remitidoInmediatamenteFiscal &&
  (!senalesMaltrato || trasladadoASalud) &&
  (tipificadoCOIP || liberadoInmediatamente)

/-- Art. 328 CONA: detención para investigar hasta `24` horas a solicitud fiscal y orden judicial. -/
def maxHorasDetencionInvestigacionArt328 : Horas := ⟨24⟩

def detencionInvestigacionValidaArt328
    (solicitudFiscal ordenJuez presuncionesFundadas presenciaImprescindible : Bool)
    (horasDetencion : Horas) : Bool :=
  solicitudFiscal && ordenJuez && presuncionesFundadas && presenciaImprescindible &&
  decide (horasDetencion.valor ≤ maxHorasDetencionInvestigacionArt328.valor)

/-- Art. 329 CONA: detención hasta `24` horas para asegurar comparecencia a audiencia de juicio. -/
def maxHorasDetencionComparecenciaArt329 : Horas := ⟨24⟩

def detencionComparecenciaValidaArt329
    (solicitudFiscal ordenJuez asegurarAudienciaJuicio : Bool) (horasDetencion : Horas) : Bool :=
  solicitudFiscal && ordenJuez && asegurarAudienciaJuicio &&
  decide (horasDetencion.valor ≤ maxHorasDetencionComparecenciaArt329.valor)

/-- Art. 330 CONA: internamiento preventivo: menores de `14` años solo por catálogo taxativo de
    delitos graves; `14` años o más por delitos COIP con pena privativa > `5` años. -/
def edadUmbralInternamientoArt330 : Anios := ⟨14⟩
def penaUmbralInternamientoAniosArt330 : Anios := ⟨5⟩

def procedeInternamientoPreventivoArt330
    (edadAnios : Anios) (suficientesIndiciosAccionPublica : Bool)
    (delitoGraveMenor14 : Option DelitoGraveMenor14Art330) (penaMaximaCOIPAnios : Anios) : Bool :=
  if !suficientesIndiciosAccionPublica then false
  else if edadAnios.valor < edadUmbralInternamientoArt330.valor then
    delitoGraveMenor14.isSome
  else
    decide (penaMaximaCOIPAnios.valor > penaUmbralInternamientoAniosArt330.valor)

/-- Art. 331 CONA: duración máxima de `90` días del internamiento preventivo; excedidos los `90` días
    procede libertad inmediata sin necesidad de orden judicial previa. -/
def maxDiasInternamientoPreventivoArt331 : Dias := ⟨90⟩

def debeLiberarPorCaducidadPreventivaArt331 (diasInternamiento : Dias) : Bool :=
  decide (diasInternamiento.valor > maxDiasInternamientoPreventivoArt331.valor)

/-- Art. 332 CONA: aseguramiento de responsabilidad civil sobre peculio profesional o representantes. -/
def medidaCautelarCivilValidaArt332
    (ordenJuez sobrePeculioORepresentantes conformeReglasFianzaCC : Bool) : Bool :=
  ordenJuez && sobrePeculioORepresentantes && conformeReglasFianzaCC

-- ============================================================================
-- 4. Reglas ejecutables — Acción, Prescripción y Etapas del Juzgamiento
-- ============================================================================

/-- Art. 334 CONA: ejercicio único de la acción penal juvenil por el Fiscal; delitos privados se
    tramitan como acción pública y reparación integral procede sin acusación particular. -/
def accionPenalExclusivaFiscalArt334
    (ejercidaPorFiscal esInfraccionPrivada tramitadaComoPublica procedeReparacionSinAcusacion : Bool) : Bool :=
  ejercidaPorFiscal && (!esInfraccionPrivada || tramitadaComoPublica) && procedeReparacionSinAcusacion

/-- Art. 334-A CONA: prescripción de la acción en `3` años (delitos) y `30` días (contravenciones);
    medidas socioeducativas prescriben en el mismo tiempo de imposición, mínimo `6` meses. -/
def prescripcionDelitoAniosArt334A : Anios := ⟨3⟩
def prescripcionContravencionDiasArt334A : Dias := ⟨30⟩
def minMesesPrescripcionMedidaArt334A : Meses := ⟨6⟩

def accionEnPlazoPrescripcionArt334A
    (esDelito : Bool) (aniosTranscurridos : Anios) (diasTranscurridos : Dias) : Bool :=
  if esDelito then decide (aniosTranscurridos.valor ≤ prescripcionDelitoAniosArt334A.valor)
  else decide (diasTranscurridos.valor ≤ prescripcionContravencionDiasArt334A.valor)

def plazoPrescripcionMedidaMesesArt334A (duracionMedidaMeses : Meses) : Meses :=
  ⟨Nat.max duracionMedidaMeses.valor minMesesPrescripcionMedidaArt334A.valor⟩

/-- Art. 334-B CONA: en delitos conexos se impone la medida socioeducativa del delito más grave. -/
def medidaDelitosConexosArt334B (medidaDelito1Meses medidaDelito2Meses : Meses) : Meses :=
  ⟨Nat.max medidaDelito1Meses.valor medidaDelito2Meses.valor⟩

/-- Art. 335 CONA: sujetos procesales principales (Fiscal y adolescente) y participación de víctima. -/
def esSujetoProcesalPrincipalArt335 (s : SujetoProcesalJuvenilArt335) : Bool :=
  match s with
  | .fiscalAdolescentesInfractores => true
  | .adolescenteProcesado => true
  | .victimaParticipante => false

/-- Art. 336 CONA: atribuciones legales de los Fiscales de Adolescentes Infractores. -/
def fiscalTieneAtribucionArt336 (a : AtribucionFiscalJuvenilArt336) : Bool :=
  match a with
  | .dirigirInvestigacionPreprocesalYProcesal => true
  | .decidirEjercicioAccionPenal => true
  | .procurarTerminacionAnticipada => true
  | .decidirRemision => true
  | .solicitarProteccionVictimasYTestigos => true
  | .dirigirInvestigacionPolicial => true
  | .otrasFuncionesLegales => true

/-- Art. 337 CONA: facultad de la víctima/ofendido para denunciar, participar, recurrir y accionar civilmente. -/
def victimaFacultadaArt337
    (puedeDenunciarFiscal puedeParticiparYRecurrir conservaViaCivil : Bool) : Bool :=
  puedeDenunciarFiscal && puedeParticiparYRecurrir && conservaViaCivil

/-- Art. 340 CONA: secuencia de tres etapas del juzgamiento juvenil. -/
def siguienteEtapaJuzgamientoArt340 (e : EtapaJuzgamientoArt340) : Option EtapaJuzgamientoArt340 :=
  match e with
  | .instruccion => some .evaluacionYPreparatoriaJuicio
  | .evaluacionYPreparatoriaJuicio => some .juicio
  | .juicio => none

/-- Art. 342 CONA: investigación previa hasta `4` meses (pena ≤ `5` años) o `8` meses (pena > `5` años),
    con `10` días posteriores para ejercer acción penal o archivar. -/
def maxMesesInvPreviaHasta5Art342 : Meses := ⟨4⟩
def maxMesesInvPreviaMas5Art342 : Meses := ⟨8⟩
def umbralPenaInvPreviaAniosArt342 : Anios := ⟨5⟩
def diasDecisionPostInvPreviaArt342 : Dias := ⟨10⟩

def investigacionPreviaEnPlazoArt342
    (penaMaximaAnios : Anios) (mesesInvestigacion : Meses) (diasTrasVencimiento : Dias) : Bool :=
  let topeMeses :=
    if penaMaximaAnios.valor ≤ umbralPenaInvPreviaAniosArt342.valor then
      maxMesesInvPreviaHasta5Art342.valor
    else
      maxMesesInvPreviaMas5Art342.valor
  decide (mesesInvestigacion.valor ≤ topeMeses) &&
  decide (diasTrasVencimiento.valor ≤ diasDecisionPostInvPreviaArt342.valor)

/-- Art. 342-A CONA: audiencia oral de calificación de flagrancia dentro de `24` horas desde aprehensión. -/
def maxHorasAudienciaFlagranciaArt342A : Horas := ⟨24⟩

def audienciaFlagranciaEnPlazoArt342A (horasDesdeAprehension : Horas) (formulaCargos : Bool) : Bool :=
  decide (horasDesdeAprehension.valor ≤ maxHorasAudienciaFlagranciaArt342A.valor) && formulaCargos

/-- Art. 342-B CONA: adolescente con trastorno mental es penalmente inimputable y recibe medida de
    seguridad proporcional previo informe psiquiátrico. -/
def medidaSeguridadTrastornoMentalArt342B
    (trastornoMentalAcreditado informePsiquiatricoPrevio imponePenaOrdinaria : Bool) : Bool :=
  trastornoMentalAcreditado && informePsiquiatricoPrevio && !imponePenaOrdinaria

/-- Art. 343 CONA: instrucción dura `45` días (o `30` días en flagrancia), más `20` días adicionales
    por una sola vez si se vincula a otro adolescente. -/
def maxDiasInstruccionGeneralArt343 : Dias := ⟨45⟩
def maxDiasInstruccionFlagranteArt343 : Dias := ⟨30⟩
def diasAdicionalesVinculacionArt343 : Dias := ⟨20⟩

def duracionMaxInstruccionArt343 (esFlagrante hayVinculacionOtroAdolescente : Bool) : Dias :=
  let base :=
    if esFlagrante then maxDiasInstruccionFlagranteArt343.valor
    else maxDiasInstruccionGeneralArt343.valor
  ⟨if hayVinculacionOtroAdolescente then base + diasAdicionalesVinculacionArt343.valor else base⟩

def instruccionEnPlazoArt343
    (esFlagrante hayVinculacionOtroAdolescente : Bool) (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ (duracionMaxInstruccionArt343 esFlagrante hayVinculacionOtroAdolescente).valor)

/-- Art. 344 CONA: al concluir instrucción, dictamen abstentivo motivado en máx. `5` días con cese
    inmediato de medidas cautelares, o solicitud de audiencia preparatoria con dictamen acusatorio. -/
def maxDiasDictamenAbstentivoArt344 : Dias := ⟨5⟩

def cierreInstruccionValidoArt344
    (hayExistenciaYParticipacion : Bool) (diasDictamenAbstentivo : Dias)
    (cesanMedidasCautelares solicitaAudienciaPreparatoria : Bool) : Bool :=
  if hayExistenciaYParticipacion then solicitaAudienciaPreparatoria
  else decide (diasDictamenAbstentivo.valor ≤ maxDiasDictamenAbstentivoArt344.valor) && cesanMedidasCautelares

/-- Art. 345 CONA: conciliación promovida por fiscal en delitos con pena hasta `10` años. -/
def maxPenaConciliacionAniosArt345 : Anios := ⟨10⟩

def procedeConciliacionFiscalArt345
    (penaMaxAnios : Anios) (presentesPartesYRepresentantes : Bool) : Bool :=
  decide (penaMaxAnios.valor ≤ maxPenaConciliacionAniosArt345.valor) && presentesPartesYRepresentantes

/-- Art. 346 CONA: audiencia de conciliación dentro de un máximo de `10` días desde solicitud. -/
def maxDiasAudienciaConciliacionArt346 : Dias := ⟨10⟩

def audienciaConciliacionEnPlazoArt346 (diasDesdeSolicitud : Dias) (levantaActaObligaciones : Bool) : Bool :=
  decide (diasDesdeSolicitud.valor ≤ maxDiasAudienciaConciliacionArt346.valor) && levantaActaObligaciones

/-- Art. 347 CONA: acuerdo conciliatorio promovido por el juzgador en audiencia evaluatoria
    para delitos con pena de hasta `10` años. -/
def maxPenaConciliacionJuezAniosArt347 : Anios := ⟨10⟩

def procedeConciliacionJuezArt347
    (penaMaxAnios : Anios) (enAudienciaEvaluatoria : Bool) : Bool :=
  decide (penaMaxAnios.valor ≤ maxPenaConciliacionJuezAniosArt347.valor) && enAudienciaEvaluatoria

/-- Art. 348 CONA: efectos del acuerdo conciliatorio sobre terminación, continuación o prescripción. -/
def estadoProcesoTrasConciliacionArt348
    (todasVictimasAceptan acuerdoCumplido incumplimientoObligaciones : Bool) : ResultadoConciliacionArt348 :=
  if !todasVictimasAceptan then .enjuiciamientoContinuaPorFaltaAceptacionVictima
  else if acuerdoCumplido then .procesoTerminadoPorCumplimiento
  else if incumplimientoObligaciones then .procedimientoContinuaPorIncumplimiento
  else .enCursoCumplimientoSinPrescripcion

/-- Art. 348-A CONA: mediación penal juvenil procede en los mismos casos de la conciliación (≤ `10` años). -/
def procedeMediacionPenalArt348A (penaMaxAnios : Anios) : Bool :=
  decide (penaMaxAnios.valor ≤ maxPenaConciliacionAniosArt345.valor)

/-- Art. 348-B CONA: solicitud de mediación antes de concluir la etapa de instrucción y participación familiar. -/
def solicitudMediacionOportunaArt348B
    (antesFinInstruccion participanPadresORepresentantes : Bool) : Bool :=
  antesFinInstruccion && participanPadresORepresentantes

/-- Art. 348-C CONA: consentimiento libre de víctima y adolescente, mediador acreditado e
    invalidez probatoria de declaraciones si no hay acuerdo. -/
def mediacionPenalValidaArt348C
    (consentimientoVictima aceptacionAdolescente mediadorAcreditadoCJ
     acuerdoLogrado usaDeclaracionesComoPrueba : Bool) : Bool :=
  consentimientoVictima && aceptacionAdolescente && mediadorAcreditadoCJ &&
  (acuerdoLogrado || !usaDeclaracionesComoPrueba)

/-- Art. 348-D CONA: cumplimiento de acuerdo de mediación extingue acción penal; incumplimiento la reanuda. -/
def efectoAcuerdoMediacionArt348D (acuerdoCumplido incumplido : Bool) : EfectoMediacionArt348D :=
  if acuerdoCumplido then .accionPenalExtinguida
  else if incumplido then .procesoInicialContinua
  else .enCursoSinImputacionPrescripcion

/-- Art. 349 CONA: suspensión del proceso a prueba hasta audiencia evaluatoria, consentimiento del
    adolescente, delitos hasta `10` años y presencia obligatoria del defensor. -/
def maxPenaSuspensionPruebaAniosArt349 : Anios := ⟨10⟩

def procedeSuspensionPruebaArt349
    (penaMaxAnios : Anios) (consentimientoAdolescente presenteDefensor hastaEvaluatoria : Bool) : Bool :=
  decide (penaMaxAnios.valor ≤ maxPenaSuspensionPruebaAniosArt349.valor) &&
  consentimientoAdolescente && presenteDefensor && hastaEvaluatoria

/-- Art. 349-A CONA: duración de obligaciones pactadas entre `1/4` (mínimo) y `1/3` (máximo)
    del tiempo de la posible medida socioeducativa. -/
def denominadorMinSuspensionArt349A : Nat := 4
def denominadorMaxSuspensionArt349A : Nat := 3

def plazoSuspensionEnRangoArt349A (plazoPactadoDias posibleMedidaDias : Dias) : Bool :=
  posibleMedidaDias.valor > 0 &&
  decide (plazoPactadoDias.valor * denominadorMinSuspensionArt349A ≥ posibleMedidaDias.valor) &&
  decide (plazoPactadoDias.valor * denominadorMaxSuspensionArt349A ≤ posibleMedidaDias.valor)

/-- Art. 350 CONA: cumplimiento de suspensión a prueba produce archivo; incumplimiento reanuda juicio. -/
def resultadoSuspensionPruebaArt350 (cumplioObligaciones : Bool) : Bool :=
  cumplioObligaciones

/-- Art. 351 CONA: remisión judicial en infracciones con pena hasta `5` años, con consentimiento y
    sin medida o remisión anterior por delito igual o más grave. -/
def maxPenaRemisionJudicialAniosArt351 : Anios := ⟨5⟩

def procedeRemisionJudicialArt351
    (penaMaxAnios : Anios) (consentimientoAdolescente tieneMedidaORemisionPreviaIgualOMayor : Bool) : Bool :=
  decide (penaMaxAnios.valor ≤ maxPenaRemisionJudicialAniosArt351.valor) &&
  consentimientoAdolescente && !tieneMedidaORemisionPreviaIgualOMayor

/-- Art. 352 CONA: remisión fiscal y archivo en infracciones con pena hasta `2` años habiendo
    remediado a la víctima los perjuicios resultantes. -/
def maxPenaRemisionFiscalAniosArt352 : Anios := ⟨2⟩

def procedeRemisionFiscalArt352 (penaMaxAnios : Anios) (remediadosPerjuiciosVictima : Bool) : Bool :=
  decide (penaMaxAnios.valor ≤ maxPenaRemisionFiscalAniosArt352.valor) && remediadosPerjuiciosVictima

-- ============================================================================
-- 5. Reglas ejecutables — Evaluatoria, Juicio, Sentencia, Impugnación y Libro V
-- ============================================================================

/-- Art. 354 CONA: audiencia de evaluación y preparatoria de juicio dentro de `[6, 10]` días desde solicitud. -/
def minDiasAudienciaEvaluatoriaArt354 : Dias := ⟨6⟩
def maxDiasAudienciaEvaluatoriaArt354 : Dias := ⟨10⟩

def audienciaEvaluatoriaEnPlazoArt354 (diasDesdeSolicitud : Dias) (cumpleAcusacionCOIP : Bool) : Bool :=
  decide (diasDesdeSolicitud.valor ≥ minDiasAudienciaEvaluatoriaArt354.valor) &&
  decide (diasDesdeSolicitud.valor ≤ maxDiasAudienciaEvaluatoriaArt354.valor) &&
  cumpleAcusacionCOIP

/-- Art. 356 CONA: prohibición absoluta de prueba de oficio y remisión escrita motivada dentro de `48` horas. -/
def maxHorasResolucionEscritaArt356 : Horas := ⟨48⟩

def desarrolloAudienciaEvaluatoriaValidoArt356
    (ordenaPruebaOficio : Bool) (horasRemisionEscrita : Horas) (sentadaRazon : Bool) : Bool :=
  !ordenaPruebaOficio && sentadaRazon &&
  decide (horasRemisionEscrita.valor ≤ maxHorasResolucionEscritaArt356.valor)

/-- Art. 357 CONA (modulado por Sentencia CC `9-17-CN/19`): audiencia de juzgamiento dentro de `[10, 15]` días
    desde el anuncio, e incompetencia del juez que tramitó instrucción/evaluación para sustanciar juicio. -/
def minDiasAudienciaJuicioArt357 : Dias := ⟨10⟩
def maxDiasAudienciaJuicioArt357 : Dias := ⟨15⟩

def convocatoriaYCompetenciaJuicioArt357
    (diasDesdeAnuncio : Dias) (practicadoExamenBioPsicoSocial mismoJuezInstruccionYEvaluatoria : Bool) : Bool :=
  decide (diasDesdeAnuncio.valor ≥ minDiasAudienciaJuicioArt357.valor) &&
  decide (diasDesdeAnuncio.valor ≤ maxDiasAudienciaJuicioArt357.valor) &&
  practicadoExamenBioPsicoSocial &&
  !mismoJuezInstruccionYEvaluatoria

/-- Art. 359 CONA: instalación de audiencia de juicio exige fiscal, adolescente y defensor. -/
def instalacionAudienciaJuicioValidaArt359
    (presenteFiscal presenteAdolescente presenteDefensor : Bool) : Bool :=
  presenteFiscal && presenteAdolescente && presenteDefensor

/-- Art. 360 CONA: orden de alegatos y libertad inmediata si se ratifica inocencia aun sin ejecutoria. -/
def alegatosYOrdenLibertadArt360
    (ratificadaInocencia liberadoInmediatamente medidasLevantadas : Bool) : Bool :=
  !ratificadaInocencia || (liberadoInmediatamente && medidasLevantadas)

/-- Art. 361 CONA: notificación de sentencia escrita dentro de `3` días posteriores a audiencia de juicio. -/
def maxDiasNotificacionSentenciaArt361 : Dias := ⟨3⟩

def notificacionSentenciaEnPlazoArt361 (diasTrasAudiencia : Dias) (motivadaYReducidaEscrito : Bool) : Bool :=
  decide (diasTrasAudiencia.valor ≤ maxDiasNotificacionSentenciaArt361.valor) && motivadaYReducidaEscrito

/-- Art. 362 CONA: verificación de los `10` requisitos obligatorios del contenido de la sentencia. -/
def sentenciaCompletaArt362 (s : EstructuraSentenciaArt362) (esDelitoSustancias : Bool) : Bool :=
  s.identificacionJuzgadorYAdolescente &&
  s.enunciacionPruebasYHechoProbado &&
  s.motivacionHechoYDerecho &&
  s.parteResolutiveYNormas &&
  s.medidaDuracionYCumplimiento &&
  s.reparacionIntegralYCumplimiento &&
  s.pronunciamientoActuacionFiscalDefensor &&
  (!esDelitoSustancias || s.ordenDestruccionMuestrasSustancias) &&
  s.disposicionInformesSeguimiento &&
  s.firmaJuzgador

/-- Art. 363 CONA: pluralidad de sentenciados exige pronunciamiento individual y cese cautelar a inocentes. -/
def pronunciamientoPluralValidoArt363
    (individualizaCadaAdolescente determinaGradoOInocencia cesaCautelaresAInocentes : Bool) : Bool :=
  individualizaCadaAdolescente && determinaGradoOInocencia && cesaCautelaresAInocentes

/-- Art. 363-A CONA: notificación obligatoria de resoluciones de libertad/sentencia al Ministerio de Justicia. -/
def notificacionInterinstitucionalValidaArt363A
    (notificaMinisterioJusticia pertinentePoliciaYMigracion notificadoPoliciaYMigracion : Bool) : Bool :=
  notificaMinisterioJusticia && (!pertinentePoliciaYMigracion || notificadoPoliciaYMigracion)

/-- Art. 363-B CONA: cómputo de sanción (`24` h/día, `30` días/mes), abono de internamiento preventivo y
    libertad inmediata cuando el preventivo agota el tiempo de la medida socioeducativa. -/
def horasPorDiaComputoArt363B : Horas := ⟨24⟩
def diasPorMesComputoArt363B : Dias := ⟨30⟩

def medidaAMesDiasArt363B (meses : Meses) (horasSueltas : Horas) : Dias :=
  ⟨meses.valor * diasPorMesComputoArt363B.valor + horasSueltas.valor / horasPorDiaComputoArt363B.valor⟩

def tiempoRestanteMedidaDiasArt363B (medidaTotalDias internamientoPreventivoDias : Dias) : Dias :=
  ⟨medidaTotalDias.valor - internamientoPreventivoDias.valor⟩

def debeLiberarPorCumplimientoArt363B (medidaTotalDias internamientoPreventivoDias : Dias) : Bool :=
  decide (internamientoPreventivoDias.valor ≥ medidaTotalDias.valor)

/-- Art. 363-C CONA: cumplimiento tras ejecutoria; protección de embarazada hasta `90` días postparto;
    prohibición de privación de libertad en discapacidad total permanente. -/
def diasPostPartoProteccionArt363C : Dias := ⟨90⟩

def ejecucionMedidaPermitidaArt363C
    (sentenciaEjecutoriada esPrivativaLibertad estaEmbarazada diasDesdeParto : Nat)
    (discapacidadTotalPermanente : Bool) : Bool :=
  if sentenciaEjecutoriada == 0 then false
  else if esPrivativaLibertad == 1 && discapacidadTotalPermanente then false
  else if estaEmbarazada == 1 && diasDesdeParto ≤ diasPostPartoProteccionArt363C.valor then false
  else true

/-- Art. 363-D CONA: reparación integral obligatoria en condena, privilegio de primera clase, no
    duplicación con reparación constitucional y respeto a digna subsistencia. -/
def reparacionIntegralValidaArt363D
    (victimaIdentificada reparadaPorAccionConstitucional imponeSancionReparatoriaDuplicada
     privilegioPrimeraClase impideDignaSubsistencia : Bool) : Bool :=
  victimaIdentificada &&
  (!reparadaPorAccionConstitucional || !imponeSancionReparatoriaDuplicada) &&
  privilegioPrimeraClase &&
  !impideDignaSubsistencia

/-- Art. 363-E CONA: mecanismos legales de reparación integral individual o colectiva. -/
def esMecanismoReparacionLegalArt363E (m : MecanismoReparacionArt363E) : Bool :=
  match m with
  | .restitucionSituacionAnterior => true
  | .indemnizacionDanosMaterialesInmateriales => true
  | .medidasSatisfaccionNoPecuniarias => true
  | .garantiasNoRepeticion => true

/-- Art. 364 CONA: procedencia del recurso de apelación conforme a la ley. -/
def procedeApelacionArt364 (resolucionApelableSegunLey : Bool) : Bool :=
  resolucionApelableSegunLey

/-- Art. 365 CONA: tramitación ante Corte Superior no excederá de `45` días desde ingreso a Sala. -/
def maxDiasApelacionCorteArt365 : Dias := ⟨45⟩

def apelacionCorteEnPlazoArt365 (diasDesdeIngresoSala : Dias) (convocadaAudienciaAlegatos : Bool) : Bool :=
  decide (diasDesdeIngresoSala.valor ≤ maxDiasApelacionCorteArt365.valor) && convocadaAudienciaAlegatos

/-- Art. 366 CONA: catálogo de recursos procedentes conforme al COIP. -/
def recursoProcedenteArt366 (r : RecursoImpugnacionArt366) : Bool :=
  match r with
  | .apelacion => true
  | .nulidad => true
  | .hecho => true
  | .casacion => true
  | .revision => true

/-- Art. 367 CONA: competencia del Juez de Adolescentes Infractores en todas las contravenciones,
    incluidas las de tránsito terrestre. -/
def competenteContravencionesAdolescentesArt367 (esJuezAdolescentesInfractores : Bool) : Bool :=
  esJuezAdolescentesInfractores

/-- Art. 368 CONA: juzgamiento de contravención en `1` sola audiencia, inimpugnable, máx. `10` días. -/
def maxDiasJuzgamientoContravencionArt368 : Dias := ⟨10⟩

def juzgamientoContravencionValidoArt368
    (unaSolaAudiencia resolucionMotivadaEnAudiencia admiteRecurso : Bool) (diasDesdeComision : Dias) : Bool :=
  unaSolaAudiencia && resolucionMotivadaEnAudiencia && !admiteRecurso &&
  decide (diasDesdeComision.valor ≤ maxDiasJuzgamientoContravencionArt368.valor)

/-- Art. 370 CONA: aplicación del régimen de medidas socioeducativas por infracciones COIP. -/
def aplicaRegimenMedidasSocioeducativasArt370 (infraccionTipificadaCOIP respetaProporcionalidad : Bool) : Bool :=
  infraccionTipificadaCOIP && respetaProporcionalidad

/-- Art. 371 CONA: finalidades protectoras y reintegradoras de las medidas socioeducativas. -/
def esFinalidadMedidaSocioeducativaArt371 (f : FinalidadMedidaSocioeducativaArt371) : Bool :=
  match f with
  | .proteccionYDesarrolloIntegral => true
  | .educacionEIntegracionFamiliar => true
  | .competenciasLaboralesEInclusion => true
  | .promocionDerechosConstitucionales => true

/-- Art. 372 CONA: clasificación bipartita de medidas socioeducativas. -/
def esCategoriaMedidaLegalArt372 (c : CategoriaMedidaSocioeducativaArt372) : Bool :=
  match c with
  | .privativaDeLibertad => true
  | .noPrivativaDeLibertad => true

/-- Art. 373 CONA: la edad determinante es la que tenía el adolescente a la fecha de la infracción. -/
def edadDeterminanteMedidaArt373 (edadFechaInfraccion _edadFechaSentencia : Anios) : Anios :=
  edadFechaInfraccion

/-- Art. 374 CONA: control jurisdiccional de ejecución por juzgadores especializados. -/
def controlJurisdiccionalEjecucionArt374 (esJuzgadorEspecializadoAdolescentes : Bool) : Bool :=
  esJuzgadorEspecializadoAdolescentes

-- ============================================================================
-- 6. Clasificación 100 % exhaustiva del Bloque04 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-281", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-282", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-283", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Demanda de adopción ante juez del domicilio, examen en 72 horas y 3 días para completar.", funcionesAsociadas := ["horasExamenDemandaAdopcionArt284", "diasCompletarDemandaAdopcionArt284", "calificacionDemandaAdopcionArt284"] }
  , { unidadId := "art-285", categoria := .regla_mixta, resumen := "Audiencia de adopción dentro de 5 días hábiles, opinión del niño y consentimiento del adolescente.", funcionesAsociadas := ["maxDiasAudienciaAdopcionArt285", "audienciaAdopcionValidaArt285"] }
  , { unidadId := "art-286", categoria := .regla_derrotable, resumen := "Verificación parental y prueba de ADN en adopción; negativa injustificada equivale a disenso.", funcionesAsociadas := ["consentimientoAdopcionTrasADNArt286"] }
  , { unidadId := "art-287", categoria := .regla_determinista, resumen := "Sustanciación de apelación en adopción en 1 sola audiencia conforme COGEP.", funcionesAsociadas := ["numAudienciasApelacionAdopcionArt287", "sustanciacionApelacionAdopcionArt287"] }
  , { unidadId := "art-288", categoria := .regla_determinista, resumen := "Documentación especial adjunta a demanda de adopción internacional.", funcionesAsociadas := ["demandaAdopcionInternacionalCompletaArt288"] }
  , { unidadId := "art-289", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-290", categoria := .regla_determinista, resumen := "Seguimiento periódico obligatorio de la tenencia por la Oficina Técnica.", funcionesAsociadas := ["resolucionTenenciaDisponeSeguimientoArt290"] }
  , { unidadId := "art-291", categoria := .regla_determinista, resumen := "Consideración obligatoria de la posición del NNA sin revelar su declaración.", funcionesAsociadas := ["autoTenenciaValidoArt291"] }
  , { unidadId := "art-292", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-293", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-294", categoria := .regla_determinista, resumen := "Procedencia de mediación en materias transigibles sin vulnerar derechos irrenunciables.", funcionesAsociadas := ["procedeMediacionNinezArt294"] }
  , { unidadId := "art-295", categoria := .regla_mixta, resumen := "Desarrollo de mediación ante centro autorizado con escucha del NNA capaz de opinar.", funcionesAsociadas := ["desarrolloMediacionValidoArt295"] }
  , { unidadId := "art-296", categoria := .regla_determinista, resumen := "Exigencia de autorización legal previa para Centros de Mediación.", funcionesAsociadas := ["centroMediacionHabilitadoArt296"] }
  , { unidadId := "art-297", categoria := .regla_derrotable, resumen := "Aplicación supletoria de la ley especial de mediación en lo no previsto.", funcionesAsociadas := ["aplicaLeyEspecialMediacionSupletoriaArt297"] }
  , { unidadId := "art-298", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-299", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-300", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-301", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-302", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-303", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-304", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-305-a", categoria := .regla_determinista, resumen := "Comprobación previa de edad e identidad y prohibición de privar de libertad para ello.", funcionesAsociadas := ["MedioComprobacionEdadArt305A", "comprobacionEdadIdentidadValidaArt305A"] }
  , { unidadId := "art-308", categoria := .regla_determinista, resumen := "Principio de legalidad penal COIP y exención ante causas de inculpabilidad.", funcionesAsociadas := ["habilitadoJuzgamientoAdolescenteArt308"] }
  , { unidadId := "art-309", categoria := .definicion, resumen := "Finalidad integral del proceso de juzgamiento del adolescente infractor.", funcionesAsociadas := ["FinalidadProcesoJuzgamientoArt309", "esFinalidadProcesoJuzgamientoArt309"] }
  , { unidadId := "art-310", categoria := .regla_determinista, resumen := "Sujeción al Código en juzgamiento de adolescentes de comunidades indígenas.", funcionesAsociadas := ["juzgamientoAdolescenteIndigenaArt310"] }
  , { unidadId := "art-311", categoria := .regla_determinista, resumen := "Presunción de inocencia del adolescente hasta resolución ejecutoriada.", funcionesAsociadas := ["presuncionInocenciaVigenteArt311"] }
  , { unidadId := "art-312", categoria := .regla_determinista, resumen := "Derecho a información inmediata en lengua materna o señas, silencio e intérprete gratuito.", funcionesAsociadas := ["garantiaInformacionInmediataArt312"] }
  , { unidadId := "art-313", categoria := .regla_determinista, resumen := "Defensa técnica obligatoria en 24 horas y asunción en 24 horas bajo pena de nulidad.", funcionesAsociadas := ["horasAsignacionDefensorArt313", "horasAsuncionDefensorArt313", "defensaAdolescenteValidaArt313"] }
  , { unidadId := "art-314", categoria := .regla_determinista, resumen := "Acceso a piezas, audiencia en toda instancia, interrogatorio oral y lengua de señas.", funcionesAsociadas := ["derechosDefensaEnProcesoArt314"] }
  , { unidadId := "art-315", categoria := .regla_determinista, resumen := "Impulso procesal con celeridad y sanción por retardo indebido.", funcionesAsociadas := ["actuacionSinRetardoIndebidoArt315"] }
  , { unidadId := "art-316", categoria := .regla_determinista, resumen := "Derecho a instrucción clara sobre significado y consecuencias procesales.", funcionesAsociadas := ["instruccionClaraActuacionesArt316"] }
  , { unidadId := "art-317", categoria := .regla_mixta, resumen := "Reserva procesal, destrucción del expediente en libertad y exclusión de antecedentes salvo pena > 10 años.", funcionesAsociadas := ["umbralPenaAntecedentesAniosArt317", "registroAntecedentesYReservaValidoArt317"] }
  , { unidadId := "art-318", categoria := .regla_determinista, resumen := "Garantías del debido proceso, impugnación ante superior y revisión de medidas.", funcionesAsociadas := ["resolucionImpugnableYMedidaRevisableArt318"] }
  , { unidadId := "art-319", categoria := .estandar_abierto { unidadId := "art-319", conceptoIndeterminado := "Debida proporcionalidad entre la infracción atribuida y la medida socioeducativa aplicada", motivoAbstencion := "Requiere ponderación judicial individualizada entre la gravedad del hecho, participación y circunstancias personales del adolescente.", autoridadInterprete := "Juzgadores Especializados en Adolescentes Infractores" }, resumen := "Principio abierto de debida proporcionalidad en medidas socioeducativas.", funcionesAsociadas := [] }
  , { unidadId := "art-320", categoria := .regla_determinista, resumen := "Prohibición de doble juzgamiento (non bis in idem) tras cualquier terminación procesal.", funcionesAsociadas := ["procedeNuevoJuzgamientoMismoHechoArt320"] }
  , { unidadId := "art-321", categoria := .regla_derrotable, resumen := "Privación de libertad como último recurso por orden escrita y revocable en cualquier etapa.", funcionesAsociadas := ["privacionLibertadUltimoRecursoArt321"] }
  , { unidadId := "art-322", categoria := .regla_determinista, resumen := "Separación de adultos y ejecución secuencial de pena de adulto tras medida socioeducativa.", funcionesAsociadas := ["ejecucionSeparadaYSecuencialArt322"] }
  , { unidadId := "art-323", categoria := .regla_determinista, resumen := "Finalidad, aplicación restrictiva y taxatividad legal de medidas cautelares.", funcionesAsociadas := ["medidaCautelarTaxativaValidaArt323"] }
  , { unidadId := "art-324", categoria := .definicion, resumen := "Catálogo de siete medidas cautelares de orden personal.", funcionesAsociadas := ["MedidaCautelarPersonalArt324", "esMedidaCautelarPersonalLegalArt324"] }
  , { unidadId := "art-325", categoria := .regla_determinista, resumen := "Reglas de detención e internamiento preventivo, prohibición de incomunicación y verificación etaria.", funcionesAsociadas := ["ejecucionMedidaCautelarPrivativaArt325"] }
  , { unidadId := "art-326", categoria := .regla_determinista, resumen := "Aprehensión hasta 24 horas y prohibición absoluta de detener o internar a niños (< 12 años).", funcionesAsociadas := ["CausalAprehensionArt326", "maxHorasDetencionSinFormulaArt326", "edadMinimaAdolescenteArt326", "aprehensionAdolescenteValidaArt326"] }
  , { unidadId := "art-327", categoria := .regla_determinista, resumen := "Remisión al Fiscal, traslado a salud por maltrato y libertad si el hecho no es delito COIP.", funcionesAsociadas := ["actuacionFiscalPostAprehensionArt327"] }
  , { unidadId := "art-328", categoria := .regla_determinista, resumen := "Detención investigativa hasta 24 horas por orden judicial motivada.", funcionesAsociadas := ["maxHorasDetencionInvestigacionArt328", "detencionInvestigacionValidaArt328"] }
  , { unidadId := "art-329", categoria := .regla_determinista, resumen := "Detención hasta 24 horas para asegurar comparecencia a audiencia de juicio.", funcionesAsociadas := ["maxHorasDetencionComparecenciaArt329", "detencionComparecenciaValidaArt329"] }
  , { unidadId := "art-330", categoria := .regla_determinista, resumen := "Internamiento preventivo (< 14 años en delitos graves taxativos; ≥ 14 años en penas > 5 años).", funcionesAsociadas := ["DelitoGraveMenor14Art330", "edadUmbralInternamientoArt330", "penaUmbralInternamientoAniosArt330", "procedeInternamientoPreventivoArt330"] }
  , { unidadId := "art-331", categoria := .regla_determinista, resumen := "Duración máxima de 90 días del internamiento preventivo y libertad inmediata sin orden previa.", funcionesAsociadas := ["maxDiasInternamientoPreventivoArt331", "debeLiberarPorCaducidadPreventivaArt331"] }
  , { unidadId := "art-332", categoria := .regla_determinista, resumen := "Medidas cautelares civiles sobre peculio profesional o bienes de representantes.", funcionesAsociadas := ["medidaCautelarCivilValidaArt332"] }
  , { unidadId := "art-333", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-334", categoria := .regla_determinista, resumen := "Monopolio fiscal de la acción y reparación integral sin necesidad de acusación particular.", funcionesAsociadas := ["accionPenalExclusivaFiscalArt334"] }
  , { unidadId := "art-334-a", categoria := .regla_determinista, resumen := "Prescripción de acción (3 años delitos / 30 días contravenciones) y medidas (mín. 6 meses).", funcionesAsociadas := ["prescripcionDelitoAniosArt334A", "prescripcionContravencionDiasArt334A", "minMesesPrescripcionMedidaArt334A", "accionEnPlazoPrescripcionArt334A", "plazoPrescripcionMedidaMesesArt334A"] }
  , { unidadId := "art-334-b", categoria := .regla_determinista, resumen := "Concurso de delitos conexos sancionado con medida del delito más grave.", funcionesAsociadas := ["medidaDelitosConexosArt334B"] }
  , { unidadId := "art-335", categoria := .definicion, resumen := "Definición de sujetos procesales principales y participación de la víctima.", funcionesAsociadas := ["SujetoProcesalJuvenilArt335", "esSujetoProcesalPrincipalArt335"] }
  , { unidadId := "art-336", categoria := .definicion, resumen := "Catálogo de atribuciones de los Fiscales de Adolescentes Infractores.", funcionesAsociadas := ["AtribucionFiscalJuvenilArt336", "fiscalTieneAtribucionArt336"] }
  , { unidadId := "art-337", categoria := .regla_determinista, resumen := "Facultades procesales de la víctima y reserva de vía civil resarcitoria.", funcionesAsociadas := ["victimaFacultadaArt337"] }
  , { unidadId := "art-338", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-339", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-340", categoria := .definicion, resumen := "Tres etapas procesales: instrucción, evaluación y preparatoria de juicio, y juicio.", funcionesAsociadas := ["EtapaJuzgamientoArt340", "siguienteEtapaJuzgamientoArt340"] }
  , { unidadId := "art-341", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-342", categoria := .regla_determinista, resumen := "Investigación previa de 4 meses (pena ≤ 5 años) u 8 meses (pena > 5 años) y 10 días para decidir.", funcionesAsociadas := ["maxMesesInvPreviaHasta5Art342", "maxMesesInvPreviaMas5Art342", "umbralPenaInvPreviaAniosArt342", "diasDecisionPostInvPreviaArt342", "investigacionPreviaEnPlazoArt342"] }
  , { unidadId := "art-342-a", categoria := .regla_determinista, resumen := "Audiencia oral de calificación de flagrancia dentro de 24 horas de la aprehensión.", funcionesAsociadas := ["maxHorasAudienciaFlagranciaArt342A", "audienciaFlagranciaEnPlazoArt342A"] }
  , { unidadId := "art-342-b", categoria := .regla_mixta, resumen := "Inimputabilidad por trastorno mental y medida de seguridad proporcional con informe psiquiátrico.", funcionesAsociadas := ["medidaSeguridadTrastornoMentalArt342B"] }
  , { unidadId := "art-343", categoria := .regla_determinista, resumen := "Instrucción de 45 días (30 en flagrancia) más 20 días por vinculación única de otro adolescente.", funcionesAsociadas := ["maxDiasInstruccionGeneralArt343", "maxDiasInstruccionFlagranteArt343", "diasAdicionalesVinculacionArt343", "duracionMaxInstruccionArt343", "instruccionEnPlazoArt343"] }
  , { unidadId := "art-344", categoria := .regla_determinista, resumen := "Dictamen abstentivo motivado en 5 días con cese cautelar o solicitud de audiencia preparatoria.", funcionesAsociadas := ["maxDiasDictamenAbstentivoArt344", "cierreInstruccionValidoArt344"] }
  , { unidadId := "art-345", categoria := .regla_determinista, resumen := "Conciliación promovida por fiscal en delitos sancionados hasta con 10 años.", funcionesAsociadas := ["maxPenaConciliacionAniosArt345", "procedeConciliacionFiscalArt345"] }
  , { unidadId := "art-346", categoria := .regla_determinista, resumen := "Convocatoria a audiencia de conciliación en máximo 10 días desde la solicitud.", funcionesAsociadas := ["maxDiasAudienciaConciliacionArt346", "audienciaConciliacionEnPlazoArt346"] }
  , { unidadId := "art-347", categoria := .regla_determinista, resumen := "Conciliación promovida por juzgador en audiencia evaluatoria hasta delitos de 10 años.", funcionesAsociadas := ["maxPenaConciliacionJuezAniosArt347", "procedeConciliacionJuezArt347"] }
  , { unidadId := "art-348", categoria := .regla_determinista, resumen := "Efectos de cumplimiento, incumplimiento y suspensión de prescripción de la conciliación.", funcionesAsociadas := ["ResultadoConciliacionArt348", "estadoProcesoTrasConciliacionArt348"] }
  , { unidadId := "art-348-a", categoria := .regla_determinista, resumen := "Procedencia de mediación penal juvenil en mismos delitos hasta 10 años.", funcionesAsociadas := ["procedeMediacionPenalArt348A"] }
  , { unidadId := "art-348-b", categoria := .regla_determinista, resumen := "Oportunidad de solicitud de mediación hasta antes de concluir la instrucción.", funcionesAsociadas := ["solicitudMediacionOportunaArt348B"] }
  , { unidadId := "art-348-c", categoria := .regla_determinista, resumen := "Reglas de consentimiento, acreditación e invalidez probatoria en mediación penal.", funcionesAsociadas := ["mediacionPenalValidaArt348C"] }
  , { unidadId := "art-348-d", categoria := .regla_determinista, resumen := "Extinción de acción penal por cumplimiento de mediación y no cómputo de prescripción.", funcionesAsociadas := ["EfectoMediacionArt348D", "efectoAcuerdoMediacionArt348D"] }
  , { unidadId := "art-349", categoria := .regla_determinista, resumen := "Suspensión del proceso a prueba hasta delitos de 10 años con consentimiento y defensor.", funcionesAsociadas := ["maxPenaSuspensionPruebaAniosArt349", "procedeSuspensionPruebaArt349"] }
  , { unidadId := "art-349-a", categoria := .regla_determinista, resumen := "Plazo de suspensión a prueba acotado entre 1/4 y 1/3 de la posible medida socioeducativa.", funcionesAsociadas := ["denominadorMinSuspensionArt349A", "denominadorMaxSuspensionArt349A", "plazoSuspensionEnRangoArt349A"] }
  , { unidadId := "art-350", categoria := .regla_determinista, resumen := "Archivo de la causa tras cumplimiento de suspensión a prueba o continuación si incumple.", funcionesAsociadas := ["resultadoSuspensionPruebaArt350"] }
  , { unidadId := "art-351", categoria := .regla_determinista, resumen := "Remisión judicial en delitos hasta 5 años sin medida o remisión previa igual o mayor.", funcionesAsociadas := ["maxPenaRemisionJudicialAniosArt351", "procedeRemisionJudicialArt351"] }
  , { unidadId := "art-352", categoria := .regla_determinista, resumen := "Remisión fiscal y archivo en delitos hasta 2 años reparando perjuicios a la víctima.", funcionesAsociadas := ["maxPenaRemisionFiscalAniosArt352", "procedeRemisionFiscalArt352"] }
  , { unidadId := "art-353", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-354", categoria := .regla_determinista, resumen := "Audiencia de evaluación y preparatoria dentro de 6 a 10 días desde solicitud fiscal.", funcionesAsociadas := ["minDiasAudienciaEvaluatoriaArt354", "maxDiasAudienciaEvaluatoriaArt354", "audienciaEvaluatoriaEnPlazoArt354"] }
  , { unidadId := "art-355", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-356", categoria := .regla_determinista, resumen := "Desarrollo de audiencia evaluatoria sin prueba de oficio y auto escrito en 48 horas.", funcionesAsociadas := ["maxHorasResolucionEscritaArt356", "desarrolloAudienciaEvaluatoriaValidoArt356"] }
  , { unidadId := "art-357", categoria := .regla_determinista, resumen := "Audiencia de juicio en 10 a 15 días e incompatibilidad de juez instructor/evaluador (CC 9-17-CN/19).", funcionesAsociadas := ["minDiasAudienciaJuicioArt357", "maxDiasAudienciaJuicioArt357", "convocatoriaYCompetenciaJuicioArt357"] }
  , { unidadId := "art-358", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-359", categoria := .regla_determinista, resumen := "Instalación de audiencia de juicio con presencia obligatoria de fiscal, adolescente y defensor.", funcionesAsociadas := ["instalacionAudienciaJuicioValidaArt359"] }
  , { unidadId := "art-360", categoria := .regla_determinista, resumen := "Alegatos finales, deliberación y orden de libertad inmediata al ratificar inocencia.", funcionesAsociadas := ["alegatosYOrdenLibertadArt360"] }
  , { unidadId := "art-361", categoria := .regla_determinista, resumen := "Reducción a escrito y notificación de sentencia dentro de 3 días tras audiencia de juicio.", funcionesAsociadas := ["maxDiasNotificacionSentenciaArt361", "notificacionSentenciaEnPlazoArt361"] }
  , { unidadId := "art-362", categoria := .regla_determinista, resumen := "Contenido obligatorio en diez numerales de la sentencia penal juvenil.", funcionesAsociadas := ["EstructuraSentenciaArt362", "sentenciaCompletaArt362"] }
  , { unidadId := "art-363", categoria := .regla_determinista, resumen := "Pronunciamiento individual para pluralidad de adolescentes sentenciados.", funcionesAsociadas := ["pronunciamientoPluralValidoArt363"] }
  , { unidadId := "art-363-a", categoria := .regla_determinista, resumen := "Notificación obligatoria al Ministerio de Justicia, Policía Especializada y Migración.", funcionesAsociadas := ["notificacionInterinstitucionalValidaArt363A"] }
  , { unidadId := "art-363-b", categoria := .regla_determinista, resumen := "Cómputo de sanción (24 h/día, 30 d/mes), abono preventivo y libertad inmediata por agotamiento.", funcionesAsociadas := ["horasPorDiaComputoArt363B", "diasPorMesComputoArt363B", "medidaAMesDiasArt363B", "tiempoRestanteMedidaDiasArt363B", "debeLiberarPorCumplimientoArt363B"] }
  , { unidadId := "art-363-c", categoria := .regla_determinista, resumen := "Ejecutoria previa, espera de 90 días postparto para embarazada y exención en discapacidad total.", funcionesAsociadas := ["diasPostPartoProteccionArt363C", "ejecucionMedidaPermitidaArt363C"] }
  , { unidadId := "art-363-d", categoria := .regla_mixta, resumen := "Reparación integral con privilegio de primera clase, sin duplicación ni afectación de subsistencia.", funcionesAsociadas := ["reparacionIntegralValidaArt363D"] }
  , { unidadId := "art-363-e", categoria := .definicion, resumen := "Catálogo de cuatro mecanismos de reparación integral individual o colectiva.", funcionesAsociadas := ["MecanismoReparacionArt363E", "esMecanismoReparacionLegalArt363E"] }
  , { unidadId := "art-364", categoria := .regla_determinista, resumen := "Procedencia del recurso de apelación conforme a la ley.", funcionesAsociadas := ["procedeApelacionArt364"] }
  , { unidadId := "art-365", categoria := .regla_determinista, resumen := "Tramitación de apelación ante Corte Superior en máximo 45 días desde ingreso a Sala.", funcionesAsociadas := ["maxDiasApelacionCorteArt365", "apelacionCorteEnPlazoArt365"] }
  , { unidadId := "art-366", categoria := .definicion, resumen := "Enumeración de recursos procedentes conforme al COIP.", funcionesAsociadas := ["RecursoImpugnacionArt366", "recursoProcedenteArt366"] }
  , { unidadId := "art-367", categoria := .regla_determinista, resumen := "Competencia del Juez de Adolescentes Infractores para todas las contravenciones.", funcionesAsociadas := ["competenteContravencionesAdolescentesArt367"] }
  , { unidadId := "art-368", categoria := .regla_determinista, resumen := "Juzgamiento contravencional inimpugnable en 1 audiencia dentro de máximo 10 días.", funcionesAsociadas := ["maxDiasJuzgamientoContravencionArt368", "juzgamientoContravencionValidoArt368"] }
  , { unidadId := "art-370", categoria := .regla_determinista, resumen := "Aplicación del régimen de medidas socioeducativas a infracciones tipificadas en COIP.", funcionesAsociadas := ["aplicaRegimenMedidasSocioeducativasArt370"] }
  , { unidadId := "art-371", categoria := .definicion, resumen := "Finalidad protectora, educativa y reintegradora de medidas socioeducativas.", funcionesAsociadas := ["FinalidadMedidaSocioeducativaArt371", "esFinalidadMedidaSocioeducativaArt371"] }
  , { unidadId := "art-372", categoria := .definicion, resumen := "Clasificación bipartita en medidas privativas y no privativas de libertad.", funcionesAsociadas := ["CategoriaMedidaSocioeducativaArt372", "esCategoriaMedidaLegalArt372"] }
  , { unidadId := "art-373", categoria := .regla_determinista, resumen := "Determinación etaria según edad del adolescente al cometer la infracción.", funcionesAsociadas := ["edadDeterminanteMedidaArt373"] }
  , { unidadId := "art-374", categoria := .regla_determinista, resumen := "Control jurisdiccional de ejecución de medidas por juzgadores especializados.", funcionesAsociadas := ["controlJurisdiccionalEjecucionArt374"] }
  ]

-- ============================================================================
-- 7. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cona_b4_nino_nunca_puede_ser_aprehendido_art326 :
    ∀ (e : Anios) (c : CausalAprehensionArt326) (h : Horas),
      e.valor < 12 → aprehensionAdolescenteValidaArt326 e c h = false := by
  intro e c h he
  unfold aprehensionAdolescenteValidaArt326 edadMinimaAdolescenteArt326
  have hlt : e.valor < 12 := he
  simp [hlt]

theorem thm_cona_b4_detencion_excede_24h_invalida_art326 :
    ∀ (e : Anios) (c : CausalAprehensionArt326) (h : Horas),
      h.valor > 24 → aprehensionAdolescenteValidaArt326 e c h = false := by
  intro e c h hh
  unfold aprehensionAdolescenteValidaArt326 edadMinimaAdolescenteArt326 maxHorasDetencionSinFormulaArt326
  split
  · rfl
  · cases c <;> simp [decide_eq_false_iff_not] <;> omega

theorem thm_cona_b4_internamiento_menor_14_exige_delito_grave_art330 :
    ∀ (e : Anios) (ind : Bool) (pena : Anios),
      e.valor < 14 → procedeInternamientoPreventivoArt330 e ind none pena = false := by
  intro e ind pena he
  unfold procedeInternamientoPreventivoArt330 edadUmbralInternamientoArt330
  cases ind
  · rfl
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    have hif : e.valor < 14 := he
    simp [hif]

theorem thm_cona_b4_caducidad_90_dias_exige_libertad_art331 :
    ∀ (d : Dias), d.valor > 90 → debeLiberarPorCaducidadPreventivaArt331 d = true := by
  intro d hd
  unfold debeLiberarPorCaducidadPreventivaArt331 maxDiasInternamientoPreventivoArt331
  simp only [decide_eq_true_eq]
  exact hd

theorem thm_cona_b4_prescripcion_medida_al_menos_6_meses_art334a :
    ∀ (m : Meses), (plazoPrescripcionMedidaMesesArt334A m).valor ≥ 6 := by
  intro m
  unfold plazoPrescripcionMedidaMesesArt334A minMesesPrescripcionMedidaArt334A
  exact Nat.le_max_right m.valor 6

theorem thm_cona_b4_mismo_juez_no_puede_juzgar_art357 :
    ∀ (d : Dias) (ex : Bool),
      convocatoriaYCompetenciaJuicioArt357 d ex true = false := by
  intro d ex
  unfold convocatoriaYCompetenciaJuicioArt357
  simp

theorem thm_cona_b4_discapacidad_total_sin_privativa_art363c :
    ∀ (ej em dp : Nat),
      ejecucionMedidaPermitidaArt363C ej 1 em dp true = false := by
  intro ej em dp
  unfold ejecucionMedidaPermitidaArt363C
  cases ej <;> simp

-- ============================================================================
-- 8. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura total
-- ============================================================================

example :
    calificacionDemandaAdopcionArt284 true true true ⟨71⟩ true ⟨0⟩ true = true ∧
    calificacionDemandaAdopcionArt284 true true true ⟨72⟩ true ⟨0⟩ true = true ∧
    calificacionDemandaAdopcionArt284 true true true ⟨73⟩ true ⟨0⟩ true = false ∧
    calificacionDemandaAdopcionArt284 true true true ⟨72⟩ false ⟨2⟩ true = true ∧
    calificacionDemandaAdopcionArt284 true true true ⟨72⟩ false ⟨3⟩ true = true ∧
    calificacionDemandaAdopcionArt284 true true true ⟨72⟩ false ⟨4⟩ true = false ∧
    audienciaAdopcionValidaArt285 ⟨4⟩ true true true false = true ∧
    audienciaAdopcionValidaArt285 ⟨5⟩ true true true false = true ∧
    audienciaAdopcionValidaArt285 ⟨6⟩ true true true false = false ∧
    consentimientoAdopcionTrasADNArt286 true true true false = false ∧
    consentimientoAdopcionTrasADNArt286 true true true true = true ∧
    sustanciacionApelacionAdopcionArt287 1 true = true ∧
    sustanciacionApelacionAdopcionArt287 2 true = false ∧
    demandaAdopcionInternacionalCompletaArt288 true true true true = true ∧
    resolucionTenenciaDisponeSeguimientoArt290 true = true ∧
    autoTenenciaValidoArt291 true false = true ∧
    procedeMediacionNinezArt294 true false = true ∧
    desarrolloMediacionValidoArt295 true true true true = true ∧
    centroMediacionHabilitadoArt296 true = true ∧
    aplicaLeyEspecialMediacionSupletoriaArt297 false = true ∧
    comprobacionEdadIdentidadValidaArt305A .documentoPublicoIdentificacion true false false false = true ∧
    comprobacionEdadIdentidadValidaArt305A .pruebaCientificaPericial true true true false = true ∧
    comprobacionEdadIdentidadValidaArt305A .pruebaCientificaPericial true true false false = false ∧
    habilitadoJuzgamientoAdolescenteArt308 true false false = true ∧
    esFinalidadProcesoJuzgamientoArt309 .aplicarMedidaSocioeducativaReintegradora = true ∧
    juzgamientoAdolescenteIndigenaArt310 true = true ∧
    presuncionInocenciaVigenteArt311 false = true ∧
    garantiaInformacionInmediataArt312 true true true true true true = true := by
  decide

example :
    defensaAdolescenteValidaArt313 false ⟨23⟩ ⟨24⟩ false = true ∧
    defensaAdolescenteValidaArt313 false ⟨24⟩ ⟨24⟩ false = true ∧
    defensaAdolescenteValidaArt313 false ⟨25⟩ ⟨24⟩ false = false ∧
    defensaAdolescenteValidaArt313 false ⟨24⟩ ⟨23⟩ false = true ∧
    defensaAdolescenteValidaArt313 false ⟨24⟩ ⟨25⟩ false = false ∧
    derechosDefensaEnProcesoArt314 true true true true true = true ∧
    actuacionSinRetardoIndebidoArt315 false = true ∧
    instruccionClaraActuacionesArt316 true = true ∧
    registroAntecedentesYReservaValidoArt317 false true true true ⟨9⟩ true false = false ∧
    registroAntecedentesYReservaValidoArt317 false true true true ⟨10⟩ true false = false ∧
    registroAntecedentesYReservaValidoArt317 false true true true ⟨11⟩ true false = true ∧
    resolucionImpugnableYMedidaRevisableArt318 true true true = true ∧
    procedeNuevoJuzgamientoMismoHechoArt320 true = false ∧
    privacionLibertadUltimoRecursoArt321 true true = true ∧
    ejecucionSeparadaYSecuencialArt322 true true true = true ∧
    medidaCautelarTaxativaValidaArt323 true true = true ∧
    esMedidaCautelarPersonalLegalArt324 .permanenciaDomicilioVigilada = true ∧
    ejecucionMedidaCautelarPrivativaArt325 true true false true = true ∧
    aprehensionAdolescenteValidaArt326 ⟨11⟩ .flagranciaAccionPublica ⟨1⟩ = false ∧
    aprehensionAdolescenteValidaArt326 ⟨12⟩ .flagranciaAccionPublica ⟨23⟩ = true ∧
    aprehensionAdolescenteValidaArt326 ⟨12⟩ .flagranciaAccionPublica ⟨24⟩ = true ∧
    aprehensionAdolescenteValidaArt326 ⟨12⟩ .flagranciaAccionPublica ⟨25⟩ = false ∧
    aprehensionAdolescenteValidaArt326 ⟨13⟩ .ordenJuezCompetente ⟨24⟩ = true ∧
    actuacionFiscalPostAprehensionArt327 true true true false true = true ∧
    detencionInvestigacionValidaArt328 true true true true ⟨23⟩ = true ∧
    detencionInvestigacionValidaArt328 true true true true ⟨24⟩ = true ∧
    detencionInvestigacionValidaArt328 true true true true ⟨25⟩ = false ∧
    detencionComparecenciaValidaArt329 true true true ⟨23⟩ = true ∧
    detencionComparecenciaValidaArt329 true true true ⟨24⟩ = true ∧
    detencionComparecenciaValidaArt329 true true true ⟨25⟩ = false := by
  decide

example :
    procedeInternamientoPreventivoArt330 ⟨13⟩ true none ⟨10⟩ = false ∧
    procedeInternamientoPreventivoArt330 ⟨13⟩ true (some .homicidio) ⟨10⟩ = true ∧
    procedeInternamientoPreventivoArt330 ⟨14⟩ true none ⟨4⟩ = false ∧
    procedeInternamientoPreventivoArt330 ⟨14⟩ true none ⟨5⟩ = false ∧
    procedeInternamientoPreventivoArt330 ⟨14⟩ true none ⟨6⟩ = true ∧
    procedeInternamientoPreventivoArt330 ⟨15⟩ true none ⟨6⟩ = true ∧
    debeLiberarPorCaducidadPreventivaArt331 ⟨89⟩ = false ∧
    debeLiberarPorCaducidadPreventivaArt331 ⟨90⟩ = false ∧
    debeLiberarPorCaducidadPreventivaArt331 ⟨91⟩ = true ∧
    medidaCautelarCivilValidaArt332 true true true = true ∧
    accionPenalExclusivaFiscalArt334 true true true true = true ∧
    accionEnPlazoPrescripcionArt334A true ⟨2⟩ ⟨0⟩ = true ∧
    accionEnPlazoPrescripcionArt334A true ⟨3⟩ ⟨0⟩ = true ∧
    accionEnPlazoPrescripcionArt334A true ⟨4⟩ ⟨0⟩ = false ∧
    accionEnPlazoPrescripcionArt334A false ⟨0⟩ ⟨29⟩ = true ∧
    accionEnPlazoPrescripcionArt334A false ⟨0⟩ ⟨30⟩ = true ∧
    accionEnPlazoPrescripcionArt334A false ⟨0⟩ ⟨31⟩ = false ∧
    plazoPrescripcionMedidaMesesArt334A ⟨5⟩ = ⟨6⟩ ∧
    plazoPrescripcionMedidaMesesArt334A ⟨6⟩ = ⟨6⟩ ∧
    plazoPrescripcionMedidaMesesArt334A ⟨7⟩ = ⟨7⟩ ∧
    medidaDelitosConexosArt334B ⟨12⟩ ⟨36⟩ = ⟨36⟩ ∧
    esSujetoProcesalPrincipalArt335 .adolescenteProcesado = true ∧
    esSujetoProcesalPrincipalArt335 .victimaParticipante = false ∧
    fiscalTieneAtribucionArt336 .decidirRemision = true ∧
    victimaFacultadaArt337 true true true = true ∧
    siguienteEtapaJuzgamientoArt340 .instruccion = some .evaluacionYPreparatoriaJuicio := by
  decide

example :
    investigacionPreviaEnPlazoArt342 ⟨4⟩ ⟨4⟩ ⟨10⟩ = true ∧
    investigacionPreviaEnPlazoArt342 ⟨5⟩ ⟨4⟩ ⟨10⟩ = true ∧
    investigacionPreviaEnPlazoArt342 ⟨5⟩ ⟨5⟩ ⟨10⟩ = false ∧
    investigacionPreviaEnPlazoArt342 ⟨6⟩ ⟨7⟩ ⟨10⟩ = true ∧
    investigacionPreviaEnPlazoArt342 ⟨6⟩ ⟨8⟩ ⟨10⟩ = true ∧
    investigacionPreviaEnPlazoArt342 ⟨6⟩ ⟨9⟩ ⟨10⟩ = false ∧
    investigacionPreviaEnPlazoArt342 ⟨5⟩ ⟨4⟩ ⟨9⟩ = true ∧
    investigacionPreviaEnPlazoArt342 ⟨5⟩ ⟨4⟩ ⟨11⟩ = false ∧
    audienciaFlagranciaEnPlazoArt342A ⟨23⟩ true = true ∧
    audienciaFlagranciaEnPlazoArt342A ⟨24⟩ true = true ∧
    audienciaFlagranciaEnPlazoArt342A ⟨25⟩ true = false ∧
    medidaSeguridadTrastornoMentalArt342B true true false = true ∧
    instruccionEnPlazoArt343 false false ⟨44⟩ = true ∧
    instruccionEnPlazoArt343 false false ⟨45⟩ = true ∧
    instruccionEnPlazoArt343 false false ⟨46⟩ = false ∧
    instruccionEnPlazoArt343 true false ⟨29⟩ = true ∧
    instruccionEnPlazoArt343 true false ⟨30⟩ = true ∧
    instruccionEnPlazoArt343 true false ⟨31⟩ = false ∧
    instruccionEnPlazoArt343 false true ⟨64⟩ = true ∧
    instruccionEnPlazoArt343 false true ⟨65⟩ = true ∧
    instruccionEnPlazoArt343 false true ⟨66⟩ = false ∧
    instruccionEnPlazoArt343 true true ⟨50⟩ = true ∧
    instruccionEnPlazoArt343 true true ⟨51⟩ = false ∧
    cierreInstruccionValidoArt344 false ⟨4⟩ true false = true ∧
    cierreInstruccionValidoArt344 false ⟨5⟩ true false = true ∧
    cierreInstruccionValidoArt344 false ⟨6⟩ true false = false ∧
    procedeConciliacionFiscalArt345 ⟨9⟩ true = true ∧
    procedeConciliacionFiscalArt345 ⟨10⟩ true = true ∧
    procedeConciliacionFiscalArt345 ⟨11⟩ true = false := by
  decide

example :
    audienciaConciliacionEnPlazoArt346 ⟨9⟩ true = true ∧
    audienciaConciliacionEnPlazoArt346 ⟨10⟩ true = true ∧
    audienciaConciliacionEnPlazoArt346 ⟨11⟩ true = false ∧
    procedeConciliacionJuezArt347 ⟨9⟩ true = true ∧
    procedeConciliacionJuezArt347 ⟨10⟩ true = true ∧
    procedeConciliacionJuezArt347 ⟨11⟩ true = false ∧
    estadoProcesoTrasConciliacionArt348 true true false = .procesoTerminadoPorCumplimiento ∧
    procedeMediacionPenalArt348A ⟨10⟩ = true ∧
    solicitudMediacionOportunaArt348B true true = true ∧
    mediacionPenalValidaArt348C true true true false false = true ∧
    efectoAcuerdoMediacionArt348D true false = .accionPenalExtinguida ∧
    procedeSuspensionPruebaArt349 ⟨9⟩ true true true = true ∧
    procedeSuspensionPruebaArt349 ⟨10⟩ true true true = true ∧
    procedeSuspensionPruebaArt349 ⟨11⟩ true true true = false ∧
    plazoSuspensionEnRangoArt349A ⟨2⟩ ⟨12⟩ = false ∧
    plazoSuspensionEnRangoArt349A ⟨2⟩ ⟨10⟩ = false ∧
    plazoSuspensionEnRangoArt349A ⟨3⟩ ⟨12⟩ = true ∧
    plazoSuspensionEnRangoArt349A ⟨4⟩ ⟨12⟩ = true ∧
    plazoSuspensionEnRangoArt349A ⟨5⟩ ⟨12⟩ = false ∧
    resultadoSuspensionPruebaArt350 true = true ∧
    procedeRemisionJudicialArt351 ⟨4⟩ true false = true ∧
    procedeRemisionJudicialArt351 ⟨5⟩ true false = true ∧
    procedeRemisionJudicialArt351 ⟨6⟩ true false = false ∧
    procedeRemisionFiscalArt352 ⟨1⟩ true = true ∧
    procedeRemisionFiscalArt352 ⟨2⟩ true = true ∧
    procedeRemisionFiscalArt352 ⟨3⟩ true = false ∧
    audienciaEvaluatoriaEnPlazoArt354 ⟨5⟩ true = false ∧
    audienciaEvaluatoriaEnPlazoArt354 ⟨6⟩ true = true ∧
    audienciaEvaluatoriaEnPlazoArt354 ⟨7⟩ true = true ∧
    audienciaEvaluatoriaEnPlazoArt354 ⟨9⟩ true = true ∧
    audienciaEvaluatoriaEnPlazoArt354 ⟨10⟩ true = true ∧
    audienciaEvaluatoriaEnPlazoArt354 ⟨11⟩ true = false := by
  decide

example :
    desarrolloAudienciaEvaluatoriaValidoArt356 false ⟨47⟩ true = true ∧
    desarrolloAudienciaEvaluatoriaValidoArt356 false ⟨48⟩ true = true ∧
    desarrolloAudienciaEvaluatoriaValidoArt356 false ⟨49⟩ true = false ∧
    convocatoriaYCompetenciaJuicioArt357 ⟨9⟩ true false = false ∧
    convocatoriaYCompetenciaJuicioArt357 ⟨10⟩ true false = true ∧
    convocatoriaYCompetenciaJuicioArt357 ⟨11⟩ true false = true ∧
    convocatoriaYCompetenciaJuicioArt357 ⟨14⟩ true false = true ∧
    convocatoriaYCompetenciaJuicioArt357 ⟨15⟩ true false = true ∧
    convocatoriaYCompetenciaJuicioArt357 ⟨16⟩ true false = false ∧
    instalacionAudienciaJuicioValidaArt359 true true true = true ∧
    alegatosYOrdenLibertadArt360 true true true = true ∧
    notificacionSentenciaEnPlazoArt361 ⟨2⟩ true = true ∧
    notificacionSentenciaEnPlazoArt361 ⟨3⟩ true = true ∧
    notificacionSentenciaEnPlazoArt361 ⟨4⟩ true = false ∧
    sentenciaCompletaArt362 ⟨true, true, true, true, true, true, true, false, true, true⟩ false = true ∧
    pronunciamientoPluralValidoArt363 true true true = true ∧
    notificacionInterinstitucionalValidaArt363A true true true = true ∧
    medidaAMesDiasArt363B ⟨2⟩ ⟨48⟩ = ⟨62⟩ ∧
    medidaAMesDiasArt363B ⟨0⟩ ⟨23⟩ = ⟨0⟩ ∧
    tiempoRestanteMedidaDiasArt363B ⟨90⟩ ⟨30⟩ = ⟨60⟩ ∧
    debeLiberarPorCumplimientoArt363B ⟨90⟩ ⟨89⟩ = false ∧
    debeLiberarPorCumplimientoArt363B ⟨90⟩ ⟨90⟩ = true ∧
    debeLiberarPorCumplimientoArt363B ⟨90⟩ ⟨91⟩ = true ∧
    ejecucionMedidaPermitidaArt363C 1 1 1 89 false = false ∧
    ejecucionMedidaPermitidaArt363C 1 1 1 90 false = false ∧
    ejecucionMedidaPermitidaArt363C 1 1 1 91 false = true ∧
    reparacionIntegralValidaArt363D true false false true false = true ∧
    esMecanismoReparacionLegalArt363E .restitucionSituacionAnterior = true ∧
    procedeApelacionArt364 true = true ∧
    apelacionCorteEnPlazoArt365 ⟨44⟩ true = true ∧
    apelacionCorteEnPlazoArt365 ⟨45⟩ true = true ∧
    apelacionCorteEnPlazoArt365 ⟨46⟩ true = false ∧
    recursoProcedenteArt366 .casacion = true ∧
    competenteContravencionesAdolescentesArt367 true = true ∧
    juzgamientoContravencionValidoArt368 true true false ⟨9⟩ = true ∧
    juzgamientoContravencionValidoArt368 true true false ⟨10⟩ = true ∧
    juzgamientoContravencionValidoArt368 true true false ⟨11⟩ = false ∧
    aplicaRegimenMedidasSocioeducativasArt370 true true = true ∧
    esFinalidadMedidaSocioeducativaArt371 .educacionEIntegracionFamiliar = true ∧
    esCategoriaMedidaLegalArt372 .noPrivativaDeLibertad = true ∧
    edadDeterminanteMedidaArt373 ⟨15⟩ ⟨17⟩ = ⟨15⟩ ∧
    controlJurisdiccionalEjecucionArt374 true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque04
