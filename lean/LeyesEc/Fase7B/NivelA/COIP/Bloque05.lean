import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COIP.Bloque05

Formalización granular integral de las 94 unidades del Bloque05 del
**Código Orgánico Integral Penal (COIP)** (`codigo-organico-integral-penal`, Arts. 405–484):
- Libro II, Título I, Capítulo II (cont.): Competencia, conexidad, diligencias fuera de jurisdicción y desplazamiento (Arts. 405–408)
- Libro II, Título II: Acción penal (ejercicio público y privado, principio de oportunidad, prejudicialidad, extinción, prescripción, denuncia, reserva de identidad, compensación económica y acusación particular, Arts. 409–438)
- Libro II, Título III: Sujetos procesales (persona procesada, víctima, Fiscalía, Sistema de Protección, Sistema de Investigación y Defensa Pública, Arts. 440–452)
- Libro II, Título IV: Prueba, cadena de custodia y actuaciones/técnicas especiales de investigación (escena, autopsia, tránsito, rueda, grabaciones, sustancias, minería, armas, correspondencia, evidencia digital y cooperación internacional, registros, allanamientos y operaciones encubiertas, Arts. 453–484).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COIP.Bloque05

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-integral-penal"
def codigoPadre : String := "COIP"
def bloqueId : String := "Bloque05"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-405", "art-406", "art-407", "art-408", "art-409", "art-410", "art-411", "art-412"
  , "art-413", "art-414", "art-415", "art-416", "art-418", "art-419", "art-420", "art-421"
  , "art-422", "art-422-1", "art-423", "art-424", "art-425", "art-426", "art-427", "art-428"
  , "art-429", "art-430", "art-430-1", "art-430-2", "art-431", "art-432", "art-433", "art-434"
  , "art-435", "art-436", "art-437", "art-438", "art-440", "art-441", "art-442", "art-443"
  , "art-444", "art-445", "art-446", "art-447", "art-448", "art-449", "art-450", "art-451"
  , "art-452", "art-453", "art-454", "art-455", "art-456", "art-457", "art-458", "art-459"
  , "art-460", "art-461", "art-462", "art-463", "art-464", "art-465", "art-466", "art-467"
  , "art-468", "art-469", "art-470", "art-471", "art-472", "art-473", "art-474", "art-474-1"
  , "art-474-2", "art-474-3", "art-474-4", "art-475", "art-477", "art-477-1", "art-477-2", "art-477-3"
  , "art-477-4", "art-477-5", "art-477-6", "art-477-7", "art-477-8", "art-477-9", "art-477-10", "art-478"
  , "art-479", "art-480", "art-481", "art-482", "art-483-1", "art-484"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Régimen de ejercicio de la acción penal (Art. 410). -/
inductive TitularAccionPenal where
  | fiscaliaSinDenunciaPrevia
  | victimaMedianteQuerella
  deriving DecidableEq, Repr, BEq

/-- Decisión del fiscal frente al ejercicio de la acción penal pública (Art. 411). -/
inductive DecisionAccionPublica where
  | ejercerAccion
  | abstenersePorOportunidad
  | abstenersePorPrejudicialidadOProcedibilidad
  | sinElementosSuficientes
  deriving DecidableEq, Repr, BEq

/-- Resultado de la revisión por el fiscal superior en el principio de oportunidad (Art. 413). -/
inductive ResultadoOportunidadSuperior where
  | extingueAccionConViaCivil
  | revocaYReasignaFiscal
  | fueraDePlazoEnvio
  | fueraDePlazoResolucion
  | requiereAudienciaPrevia
  deriving DecidableEq, Repr, BEq

/-- Tipo de delito susceptible de ejercicio privado de la acción (Art. 415). -/
inductive DelitoAccionPrivadaArt415 where
  | calumnia
  | usurpacion
  | estupro
  | lesiones
  | faunaUrbana
  | otroDelito
  deriving DecidableEq, Repr, BEq

/-- Causal de extinción del ejercicio de la acción penal (Art. 416). -/
inductive CausalExtincionAccionArt416 where
  | amnistia
  | remisionRenunciaDesistimientoTransaccionPrivada
  | cumplimientoIntegroMASC
  | muerteProcesado
  | prescripcion
  | ninguna
  deriving DecidableEq, Repr, BEq

/-- Modalidad de citación de la acusación particular (Art. 435). -/
inductive ModalidadCitacionArt435 where
  | boletaPersonal
  | tresBoletasDomicilio (boletas : Nat)
  | unaBoletaDomicilioJudicialOElectronico
  | casilleroYDefensoriaPublica
  | defensoriaPublica
  deriving DecidableEq, Repr, BEq

/-- Categoría de víctima conforme el Art. 441. -/
inductive CategoriaVictimaArt441 where
  | danioBienJuridico
  | agresionODanioDerechos
  | conyugeParejaOPariente
  | comparteHogarViolenciaOIntegridad
  | socioOAccionistaPorAdministradores
  | estadoOPersonaJuridica
  | interesColectivoODifuso
  | comunidadPuebloNacionalidadIndigena
  | noVictima
  deriving DecidableEq, Repr, BEq

/-- Destino final de indicios o bienes bajo custodia fiscal (Art. 444 nums. 15, 16, 18). -/
inductive EstadoCustodiaFiscalArt444 where
  | vigente
  | prorrogableConJustificacion
  | requiereDecisionJudicialMotivada
  | plazoVencidoDestinoFinal
  deriving DecidableEq, Repr, BEq

/-- Nivel de institución habilitada para auxilio pericial/forense local (Art. 450). -/
inductive EntidadForenseLocalArt450 where
  | sistemaEspecializadoIntegral
  | centroSaludPublicoAcreditadoCJ
  | centroSaludPrivadoAcreditadoCJ
  | sinEntidadAcreditada
  deriving DecidableEq, Repr, BEq

/-- Resultado sobre el valor jurídico y eficacia de un medio o acto probatorio. -/
inductive EficaciaProbatoria where
  | admisible
  | soloContradiccionNoSustituyeTestimonio
  | excluidoCareceDeValor
  deriving DecidableEq, Repr, BEq

/-- Régimen de disposición de armas bajo cadena de custodia (Arts. 474.2, 474.3, 474.4). -/
inductive EstadoArmasCustodia where
  | enPlazoPericial
  | autorizacionSolicitadaEnPlazo
  | autorizacionConcedidaPorSilencio
  | ocupacionBienesEstado
  | requiereTramiteInstrumentoArt474_2
  | vencidoPlazoSinSolicitud
  deriving DecidableEq, Repr, BEq

/-- Autoridad competente para ordenar entrega de datos informáticos (Art. 477.2). -/
inductive AutoridadDatosArt477_2 where
  | juezAPedidoFiscal
  | fiscalSinOrdenJudicial
  deriving DecidableEq, Repr, BEq

/-- Resultado de solicitud internacional de preservación o divulgación digital (Art. 477.6). -/
inductive DecisionCooperacionDigitalArt477_6 where
  | admitida
  | denegadaObligatoriamente
  | denegableFacultativamente
  deriving DecidableEq, Repr, BEq

/-- Requisito formal de autorización de allanamiento (Art. 480). -/
inductive RequisitoAllanamientoArt480 where
  | requiereOrdenJudicialMotivada
  | sinFormalidadPrevia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Funciones ejecutables por artículo o grupo estrecho
-- ============================================================================

/-- Art. 406: conexidad procesal y radicación de proceso único donde se consumó la infracción más grave. -/
def procedeProcesoUnicoConexidadArt406 (unidadTiempo finConsumarUOcultar : Bool) : Bool :=
  unidadTiempo || finConsumarUOcultar

/-- Art. 407: validez y órgano competente para diligencias fuera de jurisdicción territorial. -/
def puedePracticarDiligenciaTerritorialArt407 (esAccionPublica requiereActoJudicial : Bool) : Bool :=
  if esAccionPublica then !requiereActoJudicial else true

/-- Art. 408: validez de actos procesales tras desplazamiento de competencia. -/
def esValidoActoTrasDesplazamientoArt408 (esActuacionFiscal existeMotivoNulidad : Bool) : Bool :=
  if esActuacionFiscal then !existeMotivoNulidad else !existeMotivoNulidad

/-- Art. 410: titularidad del ejercicio de la acción penal. -/
def titularEjercicioAccionArt410 (esAccionPublica : Bool) : TitularAccionPenal :=
  if esAccionPublica then .fiscaliaSinDenunciaPrevia else .victimaMedianteQuerella

/-- Art. 411: decisión fiscal sobre el ejercicio de la acción penal pública. -/
def decisionEjercicioAccionPublicaArt411
    (elementosSuficientes aplicaOportunidad causalPrejudicialOProcedibilidad : Bool) :
    DecisionAccionPublica :=
  if causalPrejudicialOProcedibilidad then .abstenersePorPrejudicialidadOProcedibilidad
  else if !elementosSuficientes then .sinElementosSuficientes
  else if aplicaOportunidad then .abstenersePorOportunidad
  else .ejercerAccion

/-- Art. 412: umbral máximo de pena privativa para principio de oportunidad (`5` años). -/
def umbralPenaOportunidadAniosArt412 : Anios := ⟨5⟩

/-- Art. 412: procedencia del principio de oportunidad (incluye exclusiones absolutas y reincidencia en mismo bien). -/
def procedePrincipioOportunidadArt412
    (penaMaximaAnios : Anios)
    (esInfraccionCulposaConDanoFisicoGrave : Bool)
    (comprometeGravementeInteresPublicoYNoVulneraEstado : Bool)
    (esDelitoExcluidoAbsolutamente : Bool)
    (esContraLibertadPersonal : Bool)
    (sancionadoPrevioMismoBienJuridico : Bool) : Bool :=
  if esDelitoExcluidoAbsolutamente || esContraLibertadPersonal || sancionadoPrevioMismoBienJuridico then false
  else if esInfraccionCulposaConDanoFisicoGrave then true
  else penaMaximaAnios.valor ≤ umbralPenaOportunidadAniosArt412.valor &&
       !comprometeGravementeInteresPublicoYNoVulneraEstado

/-- Art. 413: plazos de envío (`3` días) y resolución por fiscal superior (`10` días). -/
def plazoEnvioFiscalSuperiorDiasArt413 : Dias := ⟨3⟩
def plazoResolucionFiscalSuperiorDiasArt413 : Dias := ⟨10⟩

def tramitarOportunidadFiscalSuperiorArt413
    (huboAudiencia : Bool)
    (diasEnvio diasResolucion : Dias)
    (superiorRatifica : Bool) : ResultadoOportunidadSuperior :=
  if !huboAudiencia then .requiereAudienciaPrevia
  else if diasEnvio.valor > plazoEnvioFiscalSuperiorDiasArt413.valor then .fueraDePlazoEnvio
  else if diasResolucion.valor > plazoResolucionFiscalSuperiorDiasArt413.valor then .fueraDePlazoResolucion
  else if superiorRatifica then .extingueAccionConViaCivil
  else .revocaYReasignaFiscal

/-- Art. 414: cuestión prejudicial civil previa al inicio del proceso penal. -/
def puedeIniciarProcesoConPrejudicialidadArt414 (requierePrejudicialidadCivil existeFalloCivilFirme : Bool) : Bool :=
  !requierePrejudicialidadCivil || existeFalloCivilFirme

/-- Art. 415: límite máximo de incapacidad o enfermedad en lesiones de ejercicio privado (`30` días). -/
def plazoMaxLesionesPrivadasDiasArt415 : Dias := ⟨30⟩

/-- Art. 415: procedencia del ejercicio privado de la acción penal. -/
def procedeEjercicioPrivadoArt415
    (delito : DelitoAccionPrivadaArt415)
    (diasIncapacidad : Dias)
    (esViolenciaFamiliarOTransito : Bool) : Bool :=
  match delito with
  | .calumnia => true
  | .usurpacion => true
  | .estupro => true
  | .faunaUrbana => true
  | .lesiones => !esViolenciaFamiliarOTransito && diasIncapacidad.valor ≤ plazoMaxLesionesPrivadasDiasArt415.valor
  | .otroDelito => false

/-- Art. 416: verifica si se configura causal legal de extinción del ejercicio de la acción penal. -/
def extingueEjercicioAccionArt416
    (causal : CausalExtincionAccionArt416) (esEjercicioPrivado : Bool) : Bool :=
  match causal with
  | .amnistia => true
  | .remisionRenunciaDesistimientoTransaccionPrivada => esEjercicioPrivado
  | .cumplimientoIntegroMASC => true
  | .muerteProcesado => true
  | .prescripcion => true
  | .ninguna => false

/-- Art. 418: extinción de infracciones sancionadas únicamente con multa por pago voluntario del máximo. -/
def extingueAccionPorPagoMultaArt418
    (soloPenaMulta : Bool) (montoPagadoCtvs multaMaximaCtvs : CentavosUSD) : Bool :=
  soloPenaMulta && montoPagadoCtvs.valor ≥ multaMaximaCtvs.valor

/-- Art. 419: interrupción de la prescripción por nuevo proceso y exclusión de suspensión por sobreseimiento/inocencia. -/
def seComputaSuspensionPrescripcionArt419
    (nuevoProcesoAntesVencimiento : Bool) (sobreseimientoOInocenciaEjecutoriada : Bool) : Bool :=
  nuevoProcesoAntesVencimiento && !sobreseimientoOInocenciaEjecutoriada

/-- Art. 420: aplicación individual de la prescripción e interrupción para cada partícipe. -/
def prescripcionAplicableParticipeArt420 (plazoPrescripcionAnios tiempoTranscurridoAnios : Anios)
    (interrumpidaParaEsteParticipe : Bool) : Bool :=
  !interrumpidaParaEsteParticipe && tiempoTranscurridoAnios.valor ≥ plazoPrescripcionAnios.valor

/-- Art. 421: legitimación para presentar denuncia pública y reserva de datos de identidad. -/
def puedePresentarDenunciaArt421 (esDelitoAccionPublica afectaDerechosColectivosONaturaleza : Bool) : Bool :=
  esDelitoAccionPublica || afectaDerechosColectivosONaturaleza

/-- Art. 422: obligatoriedad de denunciar por mandato legal (servidores públicos, salud, educación). -/
def obligadoDenunciarArt422 (esServidorPublicoEFAP esProfesionalSalud esDirectivoOEducadorEnCentro : Bool) : Bool :=
  esServidorPublicoEFAP || esProfesionalSalud || esDirectivoOEducadorEnCentro

/-- Art. 422.1: deber ciudadano de denuncia inmediata con reserva obligatoria de identidad en catálogo taxativo. -/
def deberDenunciaInmediataReservadaArt422_1 (conoceDelitoCatalogo : Bool) : Bool × Bool :=
  (conoceDelitoCatalogo, conoceDelitoCatalogo)

/-- Art. 423: plazo máximo de remisión de denuncia al fiscal (`24` horas). -/
def plazoRemisionDenunciaHorasArt423 : Horas := ⟨24⟩

def remisionDenunciaEnPlazoArt423 (horasTranscurridas : Horas) : Bool :=
  horasTranscurridas.valor ≤ plazoRemisionDenunciaHorasArt423.valor

/-- Art. 424: exoneración del deber de denunciar por parentesco (hasta `4`to consanguinidad, `2`do afinidad) o secreto profesional. -/
def maxGradoConsanguinidadExonArt424 : Nat := 4
def maxGradoAfinidadExonArt424 : Nat := 2

def exoneradoDeberDenunciarArt424
    (esConyugeOParejaEstable : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat)
    (amparadoSecretoProfesional : Bool) : Bool :=
  esConyugeOParejaEstable ||
  amparadoSecretoProfesional ||
  (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsanguinidadExonArt424) ||
  (gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinidadExonArt424)

/-- Art. 425 y Art. 426: reconocimiento sin juramento de denuncia y validez formal del acta. -/
def esValidoReconocimientoDenunciaArt425_426
    (sinJuramento advertidoResponsabilidad firmaFiscal sabeFirmar firmaDenunciante huellaYTestigo : Bool) : Bool :=
  sinJuramento && advertidoResponsabilidad && firmaFiscal &&
  (if sabeFirmar then firmaDenunciante else huellaYTestigo)

/-- Art. 427: archivo de denuncias anónimas sin datos concretos y reserva en delitos contra administración pública o DO. -/
def debeArchivarDenunciaAnonimaArt427 (esAnonima aportaEvidenciasODatosConcretos : Bool) : Bool :=
  esAnonima && !aportaEvidenciasODatosConcretos

/-- Art. 428 y Art. 429: firma de denuncia escrita o acta de denuncia verbal (huella + testigo si no sabe/puede firmar). -/
def esValidaFormaDenunciaArt428_429 (sabeFirmar tieneFirmaDenunciante tieneHuellaYTestigo : Bool) : Bool :=
  if sabeFirmar then tieneFirmaDenunciante else tieneHuellaYTestigo

/-- Art. 430: admisibilidad de la denuncia y exigencia de poder especial si es por mandatario. -/
def esAdmisibleDenunciaArt430
    (tieneIdentidadYRelacion esPorMandatario tienePoderEspecialConDatos : Bool) : Bool :=
  tieneIdentidadYRelacion && (!esPorMandatario || tienePoderEspecialConDatos)

/-- Art. 430.1: procedencia de denuncia con reserva de identidad bajo código alfanumérico. -/
def procedeReservaIdentidadDenunciaArt430_1 (delitoEnCatalogoArt430_1 : Bool) : Bool :=
  delitoEnCatalogoArt430_1

/-- Art. 430.2: compensación económica por recuperación efectiva de activos (`10 %` a `20 %` en bps: `1000`–`2000`). -/
def minCompensacionBpsArt430_2 : PuntosBase := ⟨1000⟩
def maxCompensacionBpsArt430_2 : PuntosBase := ⟨2000⟩

def calcularCompensacionRecuperacionArt430_2
    (montoRecuperadoCtvs : CentavosUSD)
    (bpsFijados : PuntosBase)
    (delitoEnCatalogo sentenciaEjecutoriada participoEnInfraccion : Bool) : CentavosUSD :=
  if !delitoEnCatalogo || !sentenciaEjecutoriada || participoEnInfraccion then ⟨0⟩
  else if bpsFijados.valor < minCompensacionBpsArt430_2.valor ||
          bpsFijados.valor > maxCompensacionBpsArt430_2.valor then ⟨0⟩
  else ⟨aplicarPuntosBase montoRecuperadoCtvs.valor bpsFijados⟩

/-- Art. 431: el denunciante no es parte procesal y solo responde por denuncia maliciosa o temeraria. -/
def respondeDenuncianteArt431 (declaradaMaliciosaOTemeraria : Bool) : Bool × Bool :=
  (false, declaradaMaliciosaOTemeraria)

/-- Art. 432: legitimación activa para presentar acusación particular. -/
def legitimadoAcusacionParticularArt432
    (esVictimaPersona esRepresentanteJuridica esEntidadPublicaConDelegacionOProcurador : Bool) : Bool :=
  esVictimaPersona || esRepresentanteJuridica || esEntidadPublicaConDelegacionOProcurador

/-- Art. 433: plazo de `3` días para completar acusación particular incompleta. -/
def plazoCompletarAcusacionDiasArt433 : Dias := ⟨3⟩

def estadoAcusacionParticularArt433
    (dentroInstruccion : Bool)
    (completaInicialmente : Bool)
    (diasParaCompletar : Dias)
    (presenteEnAudienciaJuicio : Bool) : Bool :=
  dentroInstruccion &&
  (completaInicialmente || diasParaCompletar.valor ≤ plazoCompletarAcusacionDiasArt433.valor) &&
  presenteEnAudienciaJuicio

/-- Art. 434: verificación de requisitos escritos esenciales de la acusación particular. -/
def cumpleRequisitosEscritoAcusacionArt434
    (identidadAcusador individualizaProcesado justificaVictima relacionHechos firmaOPoderEspecialOHuellaTestigo : Bool) :
    Bool :=
  identidadAcusador && individualizaProcesado && justificaVictima && relacionHechos && firmaOPoderEspecialOHuellaTestigo

/-- Art. 435: modalidad de citación con `3` boletas en domicilio cuando no está presente. -/
def boletasCitacionDomicilioArt435 : Nat := 3

def modalidadCitacionAcusacionArt435
    (presenteEnLugar senalaDomicilioJudicialOElectronico profugoODesconocido tieneCasillero : Bool) :
    ModalidadCitacionArt435 :=
  if profugoODesconocido then
    if tieneCasillero then .casilleroYDefensoriaPublica else .defensoriaPublica
  else if senalaDomicilioJudicialOElectronico then .unaBoletaDomicilioJudicialOElectronico
  else if presenteEnLugar then .boletaPersonal
  else .tresBoletasDomicilio boletasCitacionDomicilioArt435

/-- Art. 436: nombramiento de procurador común (`>= 2` acusadores, `48` horas, salvo varios directamente afectados). -/
def minAcusadoresProcuradorComunArt436 : Nat := 2
def plazoProcuradorComunHorasArt436 : Horas := ⟨48⟩

def designaProcuradorComunDeOficioArt436
    (numeroAcusadores : Nat)
    (variosDirectamenteAfectados : Bool)
    (horasTranscurridasSinNombrar : Horas) : Bool :=
  numeroAcusadores ≥ minAcusadoresProcuradorComunArt436 &&
  !variosDirectamenteAfectados &&
  horasTranscurridasSinNombrar.valor > plazoProcuradorComunHorasArt436.valor

/-- Art. 437: procedencia del desistimiento de la acusación particular (prohibido para representantes de `< 18` años, tutores o sector público). -/
def edadMayoriaAcusacionArt437 : Anios := ⟨18⟩

def procedeDesistimientoAcusacionArt437
    (edadRepresentado : Anios)
    (esRepresentanteLegalMenor esTutorOCurador esSectorPublico consienteAcusado : Bool) : Bool :=
  consienteAcusado &&
  !esTutorOCurador &&
  !esSectorPublico &&
  (!esRepresentanteLegalMenor || edadRepresentado.valor ≥ edadMayoriaAcusacionArt437.valor)

/-- Art. 438: prohibiciones de renuncia al derecho de proponer acusación particular. -/
def procedeRenunciaAcusacionArt438
    (edadRepresentado : Anios)
    (esRepresentanteLegalMenor esTutorOCurador esSectorPublico esDelitoSexualOViolenciaFamiliar : Bool) : Bool :=
  !esDelitoSexualOViolenciaFamiliar &&
  !esTutorOCurador &&
  !esSectorPublico &&
  (!esRepresentanteLegalMenor || edadRepresentado.valor ≥ edadMayoriaAcusacionArt437.valor)

/-- Art. 440: adquisición de la condición jurídica de persona procesada mediante formulación de cargos. -/
def esPersonaProcesadaArt440 (fiscalFormuloCargos : Bool) : Bool :=
  fiscalFormuloCargos

/-- Art. 441: calificación de víctima por vínculo familiar hasta `2`do grado consanguinidad / `1`ro afinidad. -/
def maxConsanguinidadVictimaArt441 : Nat := 2
def maxAfinidadVictimaArt441 : Nat := 1

def esParienteVictimaArt441 (esConyugeOPareja gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  esConyugeOPareja > 0 ||
  (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxConsanguinidadVictimaArt441) ||
  (gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxAfinidadVictimaArt441)

/-- Art. 442: dirección de la investigación penal e instrucción de derechos a la víctima por Fiscalía. -/
def cumpleDireccionFiscaliaArt442 (dirigeInvestigacion instruyeDerechosVictima : Bool) : Bool :=
  dirigeInvestigacion && instruyeDerechosVictima

/-- Art. 443: atribuciones institucionales de la Fiscalía (investigación, protección, especialización y extinción de dominio). -/
def competenciaEspecializadaFiscaliaArt443
    (requiereMayorProteccion esInvestigacionPatrimonialExtincion : Bool) : Bool :=
  requiereMayorProteccion || esInvestigacionPatrimonialExtincion

/-- Art. 444 num. 8: tiempo máximo de prohibición de ausentarse del lugar (`12` horas). -/
def maxRetencionLugarFiscalHorasArt444 : Horas := ⟨12⟩

def esValidaRetencionFiscalLugarArt444 (horasTranscurridas : Horas) : Bool :=
  horasTranscurridas.valor ≤ maxRetencionLugarFiscalHorasArt444.valor

/-- Art. 444 num. 15: clausura de escena (`30` días + prórroga `30` días; vehículos máximo `60` días). -/
def plazoBaseClausuraEscenaDiasArt444 : Dias := ⟨30⟩
def plazoMaxClausuraEscenaDiasArt444 : Dias := ⟨60⟩

def evaluarClausuraEscenaArt444 (diasTranscurridos : Dias) (esVehiculo : Bool) : EstadoCustodiaFiscalArt444 :=
  if esVehiculo then
    if diasTranscurridos.valor ≤ plazoMaxClausuraEscenaDiasArt444.valor then .vigente else .plazoVencidoDestinoFinal
  else if diasTranscurridos.valor ≤ plazoBaseClausuraEscenaDiasArt444.valor then .vigente
  else if diasTranscurridos.valor ≤ plazoMaxClausuraEscenaDiasArt444.valor then .prorrogableConJustificacion
  else .plazoVencidoDestinoFinal

/-- Art. 444 num. 16: destino final de objetos sin interés pericial (`3` meses) y de interés pericial o muestras (`12` meses / `1` año). -/
def plazoSinInteresPericialMesesArt444 : Meses := ⟨3⟩
def plazoConInteresPericialMesesArt444 : Meses := ⟨12⟩

def dentroPlazoDestinoFinalObjetosArt444 (tieneInteresPericialOMuestra : Bool) (mesesTranscurridos : Meses) : Bool :=
  if tieneInteresPericialOMuestra then mesesTranscurridos.valor ≤ plazoConInteresPericialMesesArt444.valor
  else mesesTranscurridos.valor ≤ plazoSinInteresPericialMesesArt444.valor

/-- Art. 444 num. 18: inspección de unidades de carga con mercancías perecibles (`3` días). -/
def plazoInmovilizacionPereciblesDiasArt444 : Dias := ⟨3⟩

def estadoInmovilizacionPereciblesArt444
    (diasTranscurridos : Dias) (decisionJudicialMotivada : Bool) : EstadoCustodiaFiscalArt444 :=
  if diasTranscurridos.valor ≤ plazoInmovilizacionPereciblesDiasArt444.valor then .vigente
  else if decisionJudicialMotivada then .prorrogableConJustificacion
  else .requiereDecisionJudicialMotivada

/-- Art. 446: ejecución del Sistema de Protección con personal especializado o entidades acreditadas locales. -/
def coordinaEntidadLocalProteccionArt446 (hayPersonalEspecializadoLocal entidadLocalAcreditada : Bool) : Bool :=
  hayPersonalEspecializadoLocal || entidadLocalAcreditada

/-- Art. 449: atribuciones investigativas del Sistema especializado o de la Policía Nacional supletoriamente. -/
def ejerceAtribucionesInvestigativasArt449 (hayPersonalSistema esPoliciaNacional : Bool) : Bool :=
  hayPersonalSistema || esPoliciaNacional

/-- Art. 450: prelación de auxilio forense en localidades sin personal del Sistema (público acreditado CJ -> privado acreditado CJ). -/
def seleccionarEntidadForenseLocalArt450
    (haySistemaEspecializado haySaludPublicaAcreditada haySaludPrivadaAcreditada : Bool) :
    EntidadForenseLocalArt450 :=
  if haySistemaEspecializado then .sistemaEspecializadoIntegral
  else if haySaludPublicaAcreditada then .centroSaludPublicoAcreditadoCJ
  else if haySaludPrivadaAcreditada then .centroSaludPrivadoAcreditadoCJ
  else .sinEntidadAcreditada

/-- Art. 451: procedencia de asignación y relevo de la defensa pública. -/
def debeAsignarDefensorPublicoArt451 (tieneDefensorPrivado defensaPublicaDeficiente : Bool) : Bool :=
  !tieneDefensorPrivado || defensaPublicaDeficiente

/-- Art. 452: nueva audiencia y comunicación disciplinaria por ausencia injustificada de defensor. -/
def efectoAusenciaDefensorArt452 (ausenteDefensorConfianza ausenciaInjustificada : Bool) : Bool × Bool :=
  (ausenteDefensorConfianza, ausenciaInjustificada)

/-- Art. 454: eficacia probatoria según oportunidad, testimonio anticipado, exclusión ilícita y partes/versiones previas. -/
def evaluarEficaciaProbatoriaArt454
    (obtenidaConViolacionDerechos esManifestacionPreacordada esParteOVersionPrevia
     esTestimonioAnticipado producidaEnJuicio : Bool) : EficaciaProbatoria :=
  if obtenidaConViolacionDerechos || esManifestacionPreacordada then .excluidoCareceDeValor
  else if esParteOVersionPrevia then .soloContradiccionNoSustituyeTestimonio
  else if producidaEnJuicio || esTestimonioAnticipado then .admisible
  else .excluidoCareceDeValor

/-- Art. 455: exigencia de nexo causal basado en hechos reales y prohibición de presunciones. -/
def cumpleNexoCausalPruebaArt455 (basadoEnHechosReales basadoEnPresuncion : Bool) : Bool :=
  basadoEnHechosReales && !basadoEnPresuncion

/-- Art. 456: vigencia de la cadena de custodia desde recolección hasta orden de autoridad competente. -/
def cadenaCustodiaVigenteArt456 (recolectadoConRegistro ordenFinalizacionAutoridad : Bool) : Bool :=
  recolectadoConRegistro && !ordenFinalizacionAutoridad

/-- Art. 458: deber de preservación de escena del hecho e indicios hasta llegada de personal especializado. -/
def obligadoPreservarEscenaArt458
    (esServidorPublicoEnContacto esParticularPorTrabajoOFuncion llegoPersonalEspecializado : Bool) : Bool :=
  (esServidorPublicoEnContacto || esParticularPorTrabajoOFuncion) && !llegoPersonalEspecializado

/-- Art. 459: consentimiento directo o familiar hasta `2`do grado de consanguinidad, toma indirecta y prohibición de autoinculpación en actas. -/
def maxGradoConsanguinidadMuestrasArt459 : Nat := 2

def autorizadaTomaMuestraYActaValidaArt459
    (consentimientoExpreso puedeConsentir : Bool)
    (gradoFamiliarConsanguinidad : Nat)
    (autorizacionJudicial tomaIndirecta actaSinDeclaracionResponsabilidad : Bool) : Bool :=
  let aut :=
    consentimientoExpreso ||
    (!puedeConsentir && gradoFamiliarConsanguinidad ≥ 1 &&
     gradoFamiliarConsanguinidad ≤ maxGradoConsanguinidadMuestrasArt459) ||
    autorizacionJudicial ||
    tomaIndirecta
  aut && actaSinDeclaracionResponsabilidad

/-- Art. 460: plazos de retención de personas (`8`h), remisión de parte de tránsito (`24`h) y peritaje vehicular (`72`h). -/
def maxRetencionEscenaHorasArt460 : Horas := ⟨8⟩
def plazoRemisionParteTransitoHorasArt460 : Horas := ⟨24⟩
def plazoPeritajeVehiculoHorasArt460 : Horas := ⟨72⟩

def cumplenPlazosReconocimientoEscenaArt460 (horasRetencion horasParte horasPeritajeVehiculo : Horas) : Bool :=
  horasRetencion.valor ≤ maxRetencionEscenaHorasArt460.valor &&
  horasParte.valor ≤ plazoRemisionParteTransitoHorasArt460.valor &&
  horasPeritajeVehiculo.valor ≤ plazoPeritajeVehiculoHorasArt460.valor

/-- Art. 461: restricción de permiso previo para cremación en caso de muerte violenta mientras investigan. -/
def puedeSolicitarNoCremacionArt461 (esMuerteViolenta diligenciasEnCurso : Bool) : Bool :=
  esMuerteViolenta && diligenciasEnCurso

/-- Art. 462: procedencia de exhumación de cadáver o restos. -/
def procedeExhumacionArt462 (indispensableParaInvestigacion autorizacionJudicial respetaCadenaCustodia : Bool) : Bool :=
  indispensableParaInvestigacion && autorizacionJudicial && respetaCadenaCustodia

/-- Art. 463: límites de obtención de fluidos/muestras biológicas (menoscabo salud/dignidad y repetición a víctima sexual o NNA). -/
def procedeExamenBiologicoArt463
    (temeMenoscaboSaludODignidad esVictimaSexualONNA yaSePracticoMismoExamen esImprescindible : Bool) : Bool :=
  if temeMenoscaboSaludODignidad then false
  else if (esVictimaSexualONNA && yaSePracticoMismoExamen) && !esImprescindible then false
  else true

/-- Art. 464: plazo para examen de alcohotest/narcotest (`24` horas) y presunción de máximo grado ante negativa. -/
def plazoAlcohotestHorasArt464 : Horas := ⟨24⟩

def evaluarPruebaAlcoholemiaArt464 (horasDesdeHecho : Horas) (seNiegaConductor : Bool) : Bool × Bool :=
  (horasDesdeHecho.valor ≤ plazoAlcohotestHorasArt464.valor, seNiegaConductor)

/-- Art. 465: plazo de remisión de copias, muestras y análisis médicos (`24` horas). -/
def plazoRemisionMuestrasMedicasHorasArt465 : Horas := ⟨24⟩

def esValidoExamenCorporalArt465
    (consentimientoEscritoActaDuplicado : Bool)
    (horasRemision : Horas)
    (mujerExigeMismoSexo atendidaMismoSexo : Bool) : Bool :=
  consentimientoEscritoActaDuplicado &&
  horasRemision.valor ≤ plazoRemisionMuestrasMedicasHorasArt465.valor &&
  (!mujerExigeMismoSexo || atendidaMismoSexo)

/-- Art. 466: mínimo `10` personas de similares características en fila de reconocimiento. -/
def minPersonasFilaReconocimientoArt466 : Nat := 10

def esValidaRuedaReconocimientoArt466
    (personasEnFila : Nat) (conDefensor victimaSeparadaSinVerFormacion dirigeFiscal : Bool) : Bool :=
  personasEnFila ≥ minPersonasFilaReconocimientoArt466 &&
  conDefensor && victimaSeparadaSinVerFormacion && dirigeFiscal

/-- Art. 467: entrega de objetos reconocidos y dispensa de nuevo reconocimiento si constan en informe pericial inicial. -/
def requiereNuevoReconocimientoObjetoArt467 (descritoEnInformePericialInicial : Bool) : Bool :=
  !descritoEnInformePericialInicial

/-- Art. 468: reconstrucción del hecho con concurrencia voluntaria de procesado, víctima o testigos. -/
def procedeReconstruccionHechoArt468 (concurrenciaVoluntaria dirigeFiscal : Bool) : Bool :=
  concurrenciaVoluntaria && dirigeFiscal

/-- Art. 469: entrega de objetos de gran tamaño tras peritaje salvo comiso o destrucción. -/
def procedeEntregaObjetoGranTamanoArt469 (peritajeConcluido susceptibleComisoODestruccion : Bool) : Bool :=
  peritajeConcluido && !susceptibleComisoODestruccion

/-- Art. 470: nulidad probatoria de grabaciones no consentidas de comunicaciones de terceros salvo autorización legal. -/
def tieneValorGrabacionComunicacionTerceroArt470 (autorizadaPorTitular expresamentePermitidaEnLey : Bool) : Bool :=
  autorizadaPorTitular || expresamentePermitidaEnLey

/-- Art. 471: validez sin orden judicial de grabaciones espontáneas o de un interviniente con integridad de datos. -/
def esValidaGrabacionSinOrdenArt471
    (registroEspontaneoOPublicoOFuerzaPublica porInterviniente integridadPreservada puestaInmediataAFiscal : Bool) :
    Bool :=
  puestaInmediataAFiscal &&
  (registroEspontaneoOPublicoOFuerzaPublica || (porInterviniente && integridadPreservada))

/-- Art. 472: prohibición de libre circulación de información reservada, personal no autorizada, investigación o NNA. -/
def puedeCircularLibrementeInfoArt472
    (clausulaReservaLegal datoPersonalSinAutorizacion investigacionPreviaOTecnicaEspecial violaDerechosNNA calificadaInteligencia :
      Bool) : Bool :=
  !(clausulaReservaLegal || datoPersonalSinAutorizacion || investigacionPreviaOTecnicaEspecial ||
    violaDerechosNNA || calificadaInteligencia)

/-- Art. 473: custodia de muestras en pericia destructiva, entrega de hidrocarburos a EP PETROECUADOR y explosivos. -/
def procedeEntregaHidrocarburoOExplosivoArt473 (reconocimientoPracticado reservaMuestraPosible : Bool) : Bool :=
  reconocimientoPracticado && reservaMuestraPosible

/-- Art. 474: plazos de destrucción de sustancias sujetas a fiscalización (`15` días) y destino de precursores (`60` días). -/
def plazoDestruccionSustanciasDiasArt474 : Dias := ⟨15⟩
def plazoDestinoPrecursoresDiasArt474 : Dias := ⟨60⟩

def dentroPlazoDisposicionSustanciasArt474 (esInsumoOPrecursor : Bool) (diasTranscurridos : Dias) : Bool :=
  if esInsumoOPrecursor then diasTranscurridos.valor ≤ plazoDestinoPrecursoresDiasArt474.valor
  else diasTranscurridos.valor ≤ plazoDestruccionSustanciasDiasArt474.valor

/-- Art. 474.1: depósito de materiales mineralizados en entidad de control minero tras análisis químico. -/
def procedeDepositoMaterialMineralizadoArt474_1 (analisisPesoYConcentracionRealizado ordenJudicial : Bool) : Bool :=
  analisisPesoYConcentracionRealizado && ordenJudicial

/-- Art. 474.2: plazos de uso inmediato de armas incautadas (`90` días fiscal, `10` días juez con silencio positivo). -/
def plazoPericiasArmasFiscalDiasArt474_2 : Dias := ⟨90⟩
def plazoPronunciamientoJuezArmasDiasArt474_2 : Dias := ⟨10⟩

def evaluarAutorizacionUsoArmasArt474_2
    (diasFiscal diasDesdeSolicitudJuez : Dias) (juezSePronuncio prescripcionOArchivoSinPropiedad : Bool) :
    EstadoArmasCustodia :=
  if prescripcionOArchivoSinPropiedad then .ocupacionBienesEstado
  else if diasFiscal.valor > plazoPericiasArmasFiscalDiasArt474_2.valor then .vencidoPlazoSinSolicitud
  else if juezSePronuncio then .autorizacionSolicitadaEnPlazo
  else if diasDesdeSolicitudJuez.valor > plazoPronunciamientoJuezArmasDiasArt474_2.valor then .autorizacionConcedidaPorSilencio
  else .enPlazoPericial

/-- Art. 474.3: armas abandonadas/encaletadas sin sospechoso (`30` días fiscal, `15` días juez con ocupación de pleno derecho). -/
def plazoFiscalArmasSinSospechosoDiasArt474_3 : Dias := ⟨30⟩
def plazoJuezOcupacionArmasDiasArt474_3 : Dias := ⟨15⟩

def evaluarOcupacionArmasAbandonadasArt474_3
    (esInstrumentoDelito : Bool) (diasFiscal diasJuez : Dias) (juezEmitioResolucion : Bool) :
    EstadoArmasCustodia :=
  if esInstrumentoDelito then .requiereTramiteInstrumentoArt474_2
  else if diasFiscal.valor > plazoFiscalArmasSinSospechosoDiasArt474_3.valor then .vencidoPlazoSinSolicitud
  else if juezEmitioResolucion || diasJuez.valor > plazoJuezOcupacionArmasDiasArt474_3.valor then .ocupacionBienesEstado
  else .enPlazoPericial

/-- Art. 474.4: acción directa del Ministerio de Defensa (`> 5` años en custodia o marco 474.3; `10` días notificación y `10` días declaratoria). -/
def antiguedadCustodiaArmasAniosArt474_4 : Anios := ⟨5⟩
def terminoNotificacionDefensaDiasArt474_4 : Dias := ⟨10⟩
def terminoDeclaratoriaDefensaDiasArt474_4 : Dias := ⟨10⟩

def evaluarSolicitudDefensaArmasArt474_4
    (enMarcoArt474_3 : Bool)
    (aniosEnCustodia : Anios)
    (fiscaliaIncumplio : Bool)
    (diasNotificacion diasDeclaratoria : Dias) : Bool :=
  fiscaliaIncumplio &&
  (enMarcoArt474_3 || aniosEnCustodia.valor > antiguedadCustodiaArmasAniosArt474_4.valor) &&
  diasNotificacion.valor ≤ terminoNotificacionDefensaDiasArt474_4.valor &&
  diasDeclaratoria.valor ≤ terminoDeclaratoriaDefensaDiasArt474_4.valor

/-- Art. 475: retención, apertura y examen de correspondencia (`2` testigos a falta de sujetos procesales). -/
def testigosSupletoriosCorrespondenciaArt475 : Nat := 2

def esValidaAperturaCorrespondenciaArt475
    (autorizacionJudicialMotivada notificadoPreviamente concurrieronSujetos : Bool)
    (testigosPresentes : Nat)
    (juramentoReserva : Bool) : Bool :=
  autorizacionJudicialMotivada &&
  notificadoPreviamente &&
  juramentoReserva &&
  (concurrieronSujetos || testigosPresentes ≥ testigosSupletoriosCorrespondenciaArt475)

/-- Art. 477: reconocimiento de grabaciones, vídeos y datos informáticos con `2` peritos en audiencia privada. -/
def peritosReconocimientoAudiovisualArt477 : Nat := 2

def esValidoReconocimientoAudiovisualArt477
    (autorizacionJudicial : Bool) (peritosConJuramento : Nat) (audienciaPrivada : Bool) : Bool :=
  autorizacionJudicial && audienciaPrivada && peritosConJuramento ≥ peritosReconocimientoAudiovisualArt477

/-- Art. 477.1: conservación expedita de datos (`90` días prorrogable `90` días; aviso policial en `8` horas). -/
def maxConservacionDatosDiasArt477_1 : Dias := ⟨90⟩
def plazoNotificacionPoliciaDatosHorasArt477_1 : Horas := ⟨8⟩

def esValidaConservacionDatosArt477_1
    (diasConservacion : Dias) (esProrrogaConMotivosVigentes solicitadaPorPolicia : Bool) (horasAvisoFiscalia : Horas) :
    Bool :=
  let maxDias := if esProrrogaConMotivosVigentes then maxConservacionDatosDiasArt477_1.valor * 2
                 else maxConservacionDatosDiasArt477_1.valor
  diasConservacion.valor ≤ maxDias &&
  (!solicitadaPorPolicia || horasAvisoFiscalia.valor ≤ plazoNotificacionPoliciaDatosHorasArt477_1.valor)

/-- Art. 477.2: competencia judicial vs. fiscal para entrega de datos de contenido vs. abonado/tráfico. -/
def autoridadOrdenEntregaDatosArt477_2 (incluyeDatosContenido : Bool) : AutoridadDatosArt477_2 :=
  if incluyeDatosContenido then .juezAPedidoFiscal else .fiscalSinOrdenJudicial

/-- Art. 477.3: autorización judicial para búsqueda, acceso, incautación o copia de sistema informático. -/
def procedeAccesoSistemaInformaticoArt477_3 (ordenJudicialARequerimientoFiscal accesoLicitoInicial : Bool) : Bool :=
  ordenJudicialARequerimientoFiscal && accesoLicitoInicial

/-- Art. 477.5: preservación internacional expedita de contenido digital hasta `90` días prorrogables por igual período. -/
def maxPreservacionInternacionalDiasArt477_5 : Dias := ⟨90⟩

def esValidaPreservacionInternacionalArt477_5
    (diasPreservacion : Dias) (prorrogada : Bool) (divulgacionConAsistenciaYOrdenJudicial : Bool) : Bool :=
  let lim := if prorrogada then maxPreservacionInternacionalDiasArt477_5.valor * 2
             else maxPreservacionInternacionalDiasArt477_5.valor
  diasPreservacion.valor ≤ lim && divulgacionConAsistenciaYOrdenJudicial

/-- Art. 477.6: causales de denegación obligatoria y facultativa en cooperación digital. -/
def evaluarCooperacionDigitalArt477_6
    (esDelitoPoliticoOConexo atentaSoberaniaSeguridadOrdenPublico faltaNonBisInIdem : Bool) :
    DecisionCooperacionDigitalArt477_6 :=
  if esDelitoPoliticoOConexo || atentaSoberaniaSeguridadOrdenPublico then .denegadaObligatoriamente
  else if faltaNonBisInIdem then .denegableFacultativamente
  else .admitida

/-- Art. 477.7: admisibilidad de registro/secuestro digital extranjero si es admisible en caso nacional similar. -/
def procedeRegistroDigitalExtranjeroArt477_7 (admisibleEnCasoNacionalSimilar ordenJudicial : Bool) : Bool :=
  admisibleEnCasoNacionalSimilar && ordenJudicial

/-- Art. 477.8: acceso transfronterizo sin previa petición (acceso público o consentimiento legal y voluntario). -/
def procedeAccesoTransfronterizoArt477_8 (contenidoDisponibleAlPublico consentimientoLegalVoluntario : Bool) : Bool :=
  contenidoDisponibleAlPublico || consentimientoLegalVoluntario

/-- Art. 477.9: disponibilidad permanente del punto de contacto (`24` horas / `7` días). -/
def horasDiaPuntoContactoArt477_9 : Horas := ⟨24⟩
def diasSemanaPuntoContactoArt477_9 : Dias := ⟨7⟩

def cumpleDisponibilidadPuntoContactoArt477_9 (horasDiarias : Horas) (diasSemanales : Dias) : Bool :=
  horasDiarias.valor == horasDiaPuntoContactoArt477_9.valor &&
  diasSemanales.valor == diasSemanaPuntoContactoArt477_9.valor

/-- Art. 477.10: interceptación internacional de datos condicionada a tratado, equivalencia nacional y límites Art. 476. -/
def procedeInterceptacionInternacionalArt477_10
    (previstoEnTratado admisibleEnCasoNacional respetaGarantiasArt476 : Bool) : Bool :=
  previstoEnTratado && admisibleEnCasoNacional && respetaGarantiasArt476

/-- Art. 478: registro de vivienda/personas y retiro de armas blancas (excepción de herramientas o utensilios empacados/laborales). -/
def procedeRetiroArmaBlancaArt478
    (enEspacioPublicoOTransporteOEducativo esUtensilioDomesticoOHerramientaEmpacada usoLaboralComprobable : Bool) :
    Bool :=
  enEspacioPublicoOTransporteOEducativo && !esUtensilioDomesticoOHerramientaEmpacada && !usoLaboralComprobable

/-- Art. 479: registro vehicular sin orden judicial y habilitación de registro superficial solo en numerales 2, 3 y 4. -/
def procedeRegistroVehiculoYSuperficialArt479
    (numeral1FronteraAduana numeral2ControlRutina numeral3PresuncionArmaOIndicio
     numeral4SinPermisosOMercaderia numeral5Flagrancia falseoFlagrancia : Bool) : Bool × Bool :=
  if falseoFlagrancia then (false, false)
  else
    let regVeh := numeral1FronteraAduana || numeral2ControlRutina ||
                  numeral3PresuncionArmaOIndicio || numeral4SinPermisosOMercaderia || numeral5Flagrancia
    let regSup := numeral2ControlRutina || numeral3PresuncionArmaOIndicio || numeral4SinPermisosOMercaderia
    (regVeh, regSup)

/-- Art. 480: exigencia de orden judicial motivada en allanamiento (solo numerales 1 y 5). -/
def requisitoOrdenAllanamientoArt480 (esCausal1DetencionOCondena esCausal5RecaudacionObjetos : Bool) :
    RequisitoAllanamientoArt480 :=
  if esCausal1DetencionOCondena || esCausal5RecaudacionObjetos then .requiereOrdenJudicialMotivada
  else .sinFormalidadPrevia

/-- Art. 481: requisitos de validez de orden de allanamiento (motivación, diligencias, ubicación, fecha y no arbitrariedad). -/
def esValidaOrdenAllanamientoArt481
    (porEscritoOUrgenciaJustificada senalaMotivosYDiligencias ubicacionOArgumento fechaExpedicion esArbitraria : Bool) :
    Bool :=
  !esArbitraria && porEscritoOUrgenciaJustificada && senalaMotivosYDiligencias && ubicacionOArgumento && fechaExpedicion

/-- Art. 482: ejecución de allanamiento (presencia fiscal/policía y veto diplomático/consular en misiones). -/
def procedeEjecucionAllanamientoArt482
    (fiscalYPoliciaPresentes esMisionDiplomaticaOConsular agenteDiplomaticoConsiente : Bool) : Bool :=
  fiscalYPoliciaPresentes && (!esMisionDiplomaticaOConsular || agenteDiplomaticoConsiente)

/-- Art. 483.1: agente encubierto informático (autorización fiscal para patrullaje y autorización judicial para audio/video). -/
def autorizacionesAgenteInformaticoArt483_1
    (autorizacionFiscal grabaraAudioOVideo autorizacionJudicialPrevia : Bool) : Bool :=
  autorizacionFiscal && (!grabaraAudioOVideo || autorizacionJudicialPrevia)

/-- Art. 484: duración máxima de identidad encubierta (`2` años base + `2` años prórroga) y prohibición de provocación. -/
def plazoBaseIdentidadEncubiertaAniosArt484 : Anios := ⟨2⟩
def plazoProrrogaIdentidadEncubiertaAniosArt484 : Anios := ⟨2⟩

def esValidaOperacionEncubiertaArt484
    (autorizadaPorFiscalia impulsoDelitoNoCompraControlada conProrrogaJustificada : Bool)
    (aniosUsoIdentidad : Anios) : Bool :=
  let maxAnios :=
    if conProrrogaJustificada then
      plazoBaseIdentidadEncubiertaAniosArt484.valor + plazoProrrogaIdentidadEncubiertaAniosArt484.valor
    else plazoBaseIdentidadEncubiertaAniosArt484.valor
  autorizadaPorFiscalia && !impulsoDelitoNoCompraControlada && aniosUsoIdentidad.valor ≤ maxAnios

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva de las 94 unidades del Bloque05
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-405", categoria := .estandar_abierto { unidadId := "art-405", conceptoIndeterminado := "Mejores condiciones para juzgar, protección y reparación integral en jurisdicción universal", motivoAbstencion := "La determinación discrecional del foro más favorable para juzgamiento y reparación en delitos de jurisdicción universal exige ponderación cualitativa del caso.", autoridadInterprete := "Jueces y Tribunales de Garantías Penales" }, resumen := "Criterio de foro más favorable en infracciones de jurisdicción universal.", funcionesAsociadas := [] }
  , { unidadId := "art-406", categoria := .regla_determinista, resumen := "Unidad procesal por conexidad ante la jurisdicción donde se consumó la infracción más grave.", funcionesAsociadas := ["procedeProcesoUnicoConexidadArt406"] }
  , { unidadId := "art-407", categoria := .regla_determinista, resumen := "Práctica de diligencias fiscales fuera de territorio y auxilio de peritos o deprecatorio judicial.", funcionesAsociadas := ["puedePracticarDiligenciaTerritorialArt407"] }
  , { unidadId := "art-408", categoria := .regla_derrotable, resumen := "Validez de actuaciones procesales tras desplazamiento de competencia salvo nulidad y validez territorial fiscal.", funcionesAsociadas := ["esValidoActoTrasDesplazamientoArt408"] }
  , { unidadId := "art-409", categoria := .definicion, resumen := "Definición del carácter público de la acción penal.", funcionesAsociadas := [] }
  , { unidadId := "art-410", categoria := .regla_determinista, resumen := "Titularidad del ejercicio público (Fiscalía sin denuncia previa) y privado (víctima por querella).", funcionesAsociadas := ["titularEjercicioAccionArt410"] }
  , { unidadId := "art-411", categoria := .regla_derrotable, resumen := "Deber de ejercicio de acción penal pública y causales taxativas de abstención fiscal.", funcionesAsociadas := ["decisionEjercicioAccionPublicaArt411"] }
  , { unidadId := "art-412", categoria := .regla_mixta, resumen := "Principio de oportunidad (pena hasta 5 años o daño físico grave culposo) y catálogo de exclusiones absolutas.", funcionesAsociadas := ["procedePrincipioOportunidadArt412"] }
  , { unidadId := "art-413", categoria := .regla_determinista, resumen := "Trámite de oportunidad ante fiscal superior (3 días envío, 10 días resolución) y efectos de extinción/reasignación.", funcionesAsociadas := ["tramitarOportunidadFiscalSuperiorArt413"] }
  , { unidadId := "art-414", categoria := .regla_derrotable, resumen := "Cuestión prejudicial civil previa con suspensión del inicio del proceso penal hasta auto o sentencia firme.", funcionesAsociadas := ["puedeIniciarProcesoConPrejudicialidadArt414"] }
  , { unidadId := "art-415", categoria := .regla_derrotable, resumen := "Catálogo cerrado de ejercicio privado de la acción (incluye lesiones hasta 30 días salvo VIF/tránsito).", funcionesAsociadas := ["procedeEjercicioPrivadoArt415"] }
  , { unidadId := "art-416", categoria := .regla_determinista, resumen := "Causales taxativas de extinción del ejercicio de la acción penal.", funcionesAsociadas := ["extingueEjercicioAccionArt416"] }
  , { unidadId := "art-418", categoria := .regla_determinista, resumen := "Extinción de acción penal por pago voluntario del máximo de la multa en infracciones de multa.", funcionesAsociadas := ["extingueAccionPorPagoMultaArt418"] }
  , { unidadId := "art-419", categoria := .regla_derrotable, resumen := "Interrupción de prescripción por nuevo proceso penal y exclusión del tiempo si hay sobreseimiento o inocencia.", funcionesAsociadas := ["seComputaSuspensionPrescripcionArt419"] }
  , { unidadId := "art-420", categoria := .regla_determinista, resumen := "Aplicación separada e individual de la prescripción y su interrupción por partícipe.", funcionesAsociadas := ["prescripcionAplicableParticipeArt420"] }
  , { unidadId := "art-421", categoria := .regla_determinista, resumen := "Legitimación abierta para denunciar delitos de acción pública y derechos colectivos/naturaleza.", funcionesAsociadas := ["puedePresentarDenunciaArt421"] }
  , { unidadId := "art-422", categoria := .regla_determinista, resumen := "Deber legal de denunciar para servidores públicos, profesionales de salud y directivos/educadores.", funcionesAsociadas := ["obligadoDenunciarArt422"] }
  , { unidadId := "art-422-1", categoria := .regla_determinista, resumen := "Deber ciudadano de denuncia inmediata en delitos de corrupción/sexuales/DO con reserva de identidad.", funcionesAsociadas := ["deberDenunciaInmediataReservadaArt422_1"] }
  , { unidadId := "art-423", categoria := .regla_determinista, resumen := "Plazo máximo de 24 horas para remitir al fiscal denuncias receptadas por Policía o tránsito.", funcionesAsociadas := ["remisionDenunciaEnPlazoArt423"] }
  , { unidadId := "art-424", categoria := .regla_derrotable, resumen := "Exoneración del deber de denunciar por cónyuge, pareja, 4to consanguinidad, 2do afinidad o secreto profesional.", funcionesAsociadas := ["exoneradoDeberDenunciarArt424"] }
  , { unidadId := "art-425", categoria := .regla_determinista, resumen := "Reconocimiento sin juramento de la denuncia y advertencia sobre temeridad o malicia.", funcionesAsociadas := ["esValidoReconocimientoDenunciaArt425_426"] }
  , { unidadId := "art-426", categoria := .regla_determinista, resumen := "Formalización del acta de reconocimiento con firma o huella digital y testigo.", funcionesAsociadas := ["esValidoReconocimientoDenunciaArt425_426"] }
  , { unidadId := "art-427", categoria := .regla_derrotable, resumen := "Denuncia verbal o escrita, archivo de anónimos sin datos concretos y reserva de identidad.", funcionesAsociadas := ["debeArchivarDenunciaAnonimaArt427"] }
  , { unidadId := "art-428", categoria := .regla_determinista, resumen := "Suscripción de denuncia escrita mediante firma o huella digital con testigo.", funcionesAsociadas := ["esValidaFormaDenunciaArt428_429"] }
  , { unidadId := "art-429", categoria := .regla_determinista, resumen := "Acta de denuncia verbal con firma o huella y testigo por remisión normativa.", funcionesAsociadas := ["esValidaFormaDenunciaArt428_429"] }
  , { unidadId := "art-430", categoria := .regla_derrotable, resumen := "Contenido de denuncia, no obstaculización por falta de datos accesorios y poder especial de mandatario.", funcionesAsociadas := ["esAdmisibleDenunciaArt430"] }
  , { unidadId := "art-430-1", categoria := .regla_determinista, resumen := "Denuncia con reserva de identidad por código alfanumérico y registro cronológico de acceso.", funcionesAsociadas := ["procedeReservaIdentidadDenunciaArt430_1"] }
  , { unidadId := "art-430-2", categoria := .regla_derrotable, resumen := "Compensación económica del 10 % al 20 % sobre activos recuperados tras sentencia ejecutoriada.", funcionesAsociadas := ["calcularCompensacionRecuperacionArt430_2"] }
  , { unidadId := "art-431", categoria := .regla_derrotable, resumen := "Exclusión del denunciante como parte procesal salvo responsabilidad por malicia o temeridad.", funcionesAsociadas := ["respondeDenuncianteArt431"] }
  , { unidadId := "art-432", categoria := .regla_determinista, resumen := "Legitimación activa para presentar acusación particular por víctima natural, jurídica o entidad pública.", funcionesAsociadas := ["legitimadoAcusacionParticularArt432"] }
  , { unidadId := "art-433", categoria := .regla_determinista, resumen := "Reglas de trámite de acusación particular (3 días para completar, abandono en juicio, calificación final).", funcionesAsociadas := ["estadoAcusacionParticularArt433"] }
  , { unidadId := "art-434", categoria := .regla_determinista, resumen := "Requisitos de contenido y suscripción de la acusación particular escrita.", funcionesAsociadas := ["cumpleRequisitosEscritoAcusacionArt434"] }
  , { unidadId := "art-435", categoria := .regla_determinista, resumen := "Modalidades de citación de acusación particular (personal, 3 boletas, electrónica o Defensoría Pública).", funcionesAsociadas := ["modalidadCitacionAcusacionArt435"] }
  , { unidadId := "art-436", categoria := .regla_derrotable, resumen := "Designación de procurador común dentro de 48 horas ante 2 o más acusadores salvo afectación directa plural.", funcionesAsociadas := ["designaProcuradorComunDeOficioArt436"] }
  , { unidadId := "art-437", categoria := .regla_derrotable, resumen := "Desistimiento de acusación particular con consentimiento del acusado y prohibición para menores de 18 años o sector público.", funcionesAsociadas := ["procedeDesistimientoAcusacionArt437"] }
  , { unidadId := "art-438", categoria := .regla_derrotable, resumen := "Renuncia a acusar particularmente y prohibición en menores de 18 años, tutores, sector público, sexual y VIF.", funcionesAsociadas := ["procedeRenunciaAcusacionArt438"] }
  , { unidadId := "art-440", categoria := .definicion, resumen := "Definición de persona procesada desde la formulación fiscal de cargos.", funcionesAsociadas := ["esPersonaProcesadaArt440"] }
  , { unidadId := "art-441", categoria := .definicion, resumen := "Definición legal de víctima en 8 supuestos incluyendo parientes hasta 2do consanguinidad y 1ro afinidad.", funcionesAsociadas := ["esParienteVictimaArt441"] }
  , { unidadId := "art-442", categoria := .regla_determinista, resumen := "Dirección fiscal de la investigación penal e instrucción de derechos a la víctima.", funcionesAsociadas := ["cumpleDireccionFiscaliaArt442"] }
  , { unidadId := "art-443", categoria := .regla_determinista, resumen := "Atribuciones de la Fiscalía en investigación, protección, especialización y extinción de dominio.", funcionesAsociadas := ["competenciaEspecializadaFiscaliaArt443"] }
  , { unidadId := "art-444", categoria := .regla_mixta, resumen := "Atribuciones y plazos del fiscal (12h retención, 30/60d clausura, 3m/12m objetos, 3d perecibles).", funcionesAsociadas := ["esValidaRetencionFiscalLugarArt444", "evaluarClausuraEscenaArt444", "dentroPlazoDestinoFinalObjetosArt444", "estadoInmovilizacionPereciblesArt444"] }
  , { unidadId := "art-445", categoria := .no_operativa, resumen := "Norma orgánica y presupuestaria que adscribe el Sistema Nacional de Protección de Víctimas a la Fiscalía.", funcionesAsociadas := [] }
  , { unidadId := "art-446", categoria := .regla_determinista, resumen := "Coordinación interinstitucional y ejecución supletoria en localidades sin personal especializado de protección.", funcionesAsociadas := ["coordinaEntidadLocalProteccionArt446"] }
  , { unidadId := "art-447", categoria := .no_operativa, resumen := "Mandato reglamentario programático para regular el Sistema de Protección de Víctimas y Testigos.", funcionesAsociadas := [] }
  , { unidadId := "art-448", categoria := .no_operativa, resumen := "Norma orgánica sobre dirección fiscal y dependencia administrativa del Sistema Especializado de Investigación.", funcionesAsociadas := [] }
  , { unidadId := "art-449", categoria := .regla_determinista, resumen := "Atribuciones investigativas del Sistema Especializado y supletoriedad de la Policía Nacional.", funcionesAsociadas := ["ejerceAtribucionesInvestigativasArt449"] }
  , { unidadId := "art-450", categoria := .regla_determinista, resumen := "Orden de supletoriedad forense en localidades sin personal del Sistema (salud pública y luego privada acreditada CJ).", funcionesAsociadas := ["seleccionarEntidadForenseLocalArt450"] }
  , { unidadId := "art-451", categoria := .regla_derrotable, resumen := "Garantía obligatoria de Defensoría Pública sin excusa arbitraria y relevo por defensa manifiestamente deficiente.", funcionesAsociadas := ["debeAsignarDefensorPublicoArt451"] }
  , { unidadId := "art-452", categoria := .regla_determinista, resumen := "Fijación de nueva audiencia y comunicación sancionadora ante ausencia injustificada del defensor.", funcionesAsociadas := ["efectoAusenciaDefensorArt452"] }
  , { unidadId := "art-453", categoria := .definicion, resumen := "Definición de la finalidad procesal de la prueba.", funcionesAsociadas := [] }
  , { unidadId := "art-454", categoria := .regla_derrotable, resumen := "Principios probatorios (oportunidad, inmediación, contradicción, exclusión de prueba ilícita y partes/versiones).", funcionesAsociadas := ["evaluarEficaciaProbatoriaArt454"] }
  , { unidadId := "art-455", categoria := .regla_determinista, resumen := "Exigencia de nexo causal fundado en hechos reales con prohibición de presunciones.", funcionesAsociadas := ["cumpleNexoCausalPruebaArt455"] }
  , { unidadId := "art-456", categoria := .definicion, resumen := "Definición, vigencia, inicio y fin de la cadena de custodia de elementos físicos y digitales.", funcionesAsociadas := ["cadenaCustodiaVigenteArt456"] }
  , { unidadId := "art-457", categoria := .estandar_abierto { unidadId := "art-457", conceptoIndeterminado := "Aceptación científica y técnica de pericias e indicios inequívocos", motivoAbstencion := "La valoración judicial del grado actual de aceptación científica y técnica y del carácter inequívoco de los indicios carece de métrica numérica cerrada.", autoridadInterprete := "Jueces y Tribunales de Garantías Penales" }, resumen := "Criterios de valoración probatoria, carga sin cadena de custodia e indicios en desaparición.", funcionesAsociadas := [] }
  , { unidadId := "art-458", categoria := .regla_determinista, resumen := "Deber de preservación de la escena del hecho por servidores públicos y particulares hasta llegada de peritos.", funcionesAsociadas := ["obligadoPreservarEscenaArt458"] }
  , { unidadId := "art-459", categoria := .regla_derrotable, resumen := "Reglas de consentimiento (hasta 2do consanguinidad), toma indirecta, costos privados CJ y prohibición de autoinculpación en actas.", funcionesAsociadas := ["autorizadaTomaMuestraYActaValidaArt459"] }
  , { unidadId := "art-460", categoria := .regla_determinista, resumen := "Reconocimiento del lugar de los hechos y plazos en tránsito (8h retención, 24h parte, 72h peritaje vehicular).", funcionesAsociadas := ["cumplenPlazosReconocimientoEscenaArt460"] }
  , { unidadId := "art-461", categoria := .regla_determinista, resumen := "Diligencias ante cadáver o restos humanos, autopsia y suspensión de permiso de cremación en muerte violenta.", funcionesAsociadas := ["puedeSolicitarNoCremacionArt461"] }
  , { unidadId := "art-462", categoria := .regla_derrotable, resumen := "Autorización judicial excepcional de exhumación cuando sea indispensable y bajo cadena de custodia.", funcionesAsociadas := ["procedeExhumacionArt462"] }
  , { unidadId := "art-463", categoria := .regla_derrotable, resumen := "Límites de pruebas biológicas ante riesgo a la salud/dignidad y prohibición de revictimización reiterada en NNA/sexual.", funcionesAsociadas := ["procedeExamenBiologicoArt463"] }
  , { unidadId := "art-464", categoria := .regla_determinista, resumen := "Reglas de alcohotest/narcotest en tránsito dentro de 24 horas y presunción de máximo grado ante negativa.", funcionesAsociadas := ["evaluarPruebaAlcoholemiaArt464"] }
  , { unidadId := "art-465", categoria := .regla_determinista, resumen := "Exámenes médicos en delitos sexuales/VIF, acta duplicada remitida en 24 horas y atención por personal del mismo sexo.", funcionesAsociadas := ["esValidoExamenCorporalArt465"] }
  , { unidadId := "art-466", categoria := .regla_determinista, resumen := "Rueda de identificación personal entre mínimo 10 personas de similares características y defensa.", funcionesAsociadas := ["esValidaRuedaReconocimientoArt466"] }
  , { unidadId := "art-467", categoria := .regla_derrotable, resumen := "Reconocimiento y entrega de objetos bajo condición de presentación y dispensa por informe pericial previo.", funcionesAsociadas := ["requiereNuevoReconocimientoObjetoArt467"] }
  , { unidadId := "art-468", categoria := .regla_determinista, resumen := "Reconstrucción del hecho bajo dirección fiscal con concurrencia voluntaria.", funcionesAsociadas := ["procedeReconstruccionHechoArt468"] }
  , { unidadId := "art-469", categoria := .regla_derrotable, resumen := "Peritaje y devolución de objetos de gran tamaño salvo susceptibilidad de comiso o destrucción.", funcionesAsociadas := ["procedeEntregaObjetoGranTamanoArt469"] }
  , { unidadId := "art-470", categoria := .regla_derrotable, resumen := "Prohibición y nulidad probatoria de grabaciones no autorizadas de comunicaciones de terceros salvo excepción legal.", funcionesAsociadas := ["tieneValorGrabacionComunicacionTerceroArt470"] }
  , { unidadId := "art-471", categoria := .regla_derrotable, resumen := "Validez sin orden judicial de grabaciones espontáneas, de cámaras públicas o de un interviniente con integridad.", funcionesAsociadas := ["esValidaGrabacionSinOrdenArt471"] }
  , { unidadId := "art-472", categoria := .regla_determinista, resumen := "Prohibición de libre circulación de información reservada, personal, investigativa, de NNA o inteligencia.", funcionesAsociadas := ["puedeCircularLibrementeInfoArt472"] }
  , { unidadId := "art-473", categoria := .regla_determinista, resumen := "Reserva de muestras en pericias destructivas, entrega de hidrocarburos a EP PETROECUADOR y explosivos.", funcionesAsociadas := ["procedeEntregaHidrocarburoOExplosivoArt473"] }
  , { unidadId := "art-474", categoria := .regla_derrotable, resumen := "Análisis químico y destrucción de sustancias fiscalizadas en 15 días o disposición de precursores en 60 días.", funcionesAsociadas := ["dentroPlazoDisposicionSustanciasArt474"] }
  , { unidadId := "art-474-1", categoria := .regla_determinista, resumen := "Análisis químico de peso/concentración y depósito de materiales mineralizados ilícitos en control minero.", funcionesAsociadas := ["procedeDepositoMaterialMineralizadoArt474_1"] }
  , { unidadId := "art-474-2", categoria := .regla_determinista, resumen := "Uso inmediato de armas por FFAA/Policía (90 días fiscal, 10 días juez con autorización tácita).", funcionesAsociadas := ["evaluarAutorizacionUsoArmasArt474_2"] }
  , { unidadId := "art-474-3", categoria := .regla_derrotable, resumen := "Ocupación de armas abandonadas/encaletadas sin sospechoso (30 días fiscal, 15 días juez o pleno derecho).", funcionesAsociadas := ["evaluarOcupacionArmasAbandonadasArt474_3"] }
  , { unidadId := "art-474-4", categoria := .regla_determinista, resumen := "Solicitud directa del Ministerio de Defensa (> 5 años custodia o marco 474.3; términos de 10 y 10 días).", funcionesAsociadas := ["evaluarSolicitudDefensaArmasArt474_4"] }
  , { unidadId := "art-475", categoria := .regla_derrotable, resumen := "Retención, apertura y examen de correspondencia previa orden motivada, notificación y 2 testigos supletorios.", funcionesAsociadas := ["esValidaAperturaCorrespondenciaArt475"] }
  , { unidadId := "art-477", categoria := .regla_determinista, resumen := "Reconocimiento de grabaciones, vídeos y registros digitales en audiencia privada con 2 peritos juramentados.", funcionesAsociadas := ["esValidoReconocimientoAudiovisualArt477"] }
  , { unidadId := "art-477-1", categoria := .regla_determinista, resumen := "Aseguramiento y conservación expedita de datos informáticos hasta 90 días prorrogables y aviso policial en 8 horas.", funcionesAsociadas := ["esValidaConservacionDatosArt477_1"] }
  , { unidadId := "art-477-2", categoria := .regla_determinista, resumen := "Competencia judicial para entrega de datos de contenido y fiscal para datos de abonado y tráfico.", funcionesAsociadas := ["autoridadOrdenEntregaDatosArt477_2"] }
  , { unidadId := "art-477-3", categoria := .regla_determinista, resumen := "Orden judicial de búsqueda, registro, acceso, secuestro o copia en sistemas informáticos.", funcionesAsociadas := ["procedeAccesoSistemaInformaticoArt477_3"] }
  , { unidadId := "art-477-4", categoria := .no_operativa, resumen := "Cláusula general habilitante de cooperación internacional en delitos TIC conforme tratados y ley.", funcionesAsociadas := [] }
  , { unidadId := "art-477-5", categoria := .regla_determinista, resumen := "Preservación internacional expedita de contenido digital hasta 90 días prorrogables y divulgación por asistencia penal.", funcionesAsociadas := ["esValidaPreservacionInternacionalArt477_5"] }
  , { unidadId := "art-477-6", categoria := .regla_derrotable, resumen := "Denegación obligatoria (delito político/soberanía) y facultativa (non bis in idem) en cooperación digital.", funcionesAsociadas := ["evaluarCooperacionDigitalArt477_6"] }
  , { unidadId := "art-477-7", categoria := .regla_determinista, resumen := "Búsqueda o secuestro digital a petición extranjera sujeta a equivalencia de admisibilidad nacional.", funcionesAsociadas := ["procedeRegistroDigitalExtranjeroArt477_7"] }
  , { unidadId := "art-477-8", categoria := .regla_determinista, resumen := "Acceso transfronterizo extranjero sin previa petición sobre datos públicos o con consentimiento voluntario.", funcionesAsociadas := ["procedeAccesoTransfronterizoArt477_8"] }
  , { unidadId := "art-477-9", categoria := .regla_determinista, resumen := "Punto de contacto permanente de cooperación digital internacional 24 horas / 7 días.", funcionesAsociadas := ["cumpleDisponibilidadPuntoContactoArt477_9"] }
  , { unidadId := "art-477-10", categoria := .regla_determinista, resumen := "Interceptación internacional de datos condicionada a tratado, caso similar nacional y límites del Art. 476.", funcionesAsociadas := ["procedeInterceptacionInternacionalArt477_10"] }
  , { unidadId := "art-478", categoria := .regla_derrotable, resumen := "Reglas de registro personal y retiro de armas blancas con exclusión de utensilios y herramientas laborales.", funcionesAsociadas := ["procedeRetiroArmaBlancaArt478"] }
  , { unidadId := "art-479", categoria := .regla_derrotable, resumen := "Registro vehicular sin orden judicial en 5 supuestos y registro superficial limitado a numerales 2, 3 y 4.", funcionesAsociadas := ["procedeRegistroVehiculoYSuperficialArt479"] }
  , { unidadId := "art-480", categoria := .regla_derrotable, resumen := "Causales de allanamiento de domicilio (orden judicial obligatoria en numerales 1 y 5, sin formalidad en los demás).", funcionesAsociadas := ["requisitoOrdenAllanamientoArt480"] }
  , { unidadId := "art-481", categoria := .regla_derrotable, resumen := "Requisitos formales de la orden de allanamiento, urgencia verbal y prohibición de arbitrariedad.", funcionesAsociadas := ["esValidaOrdenAllanamientoArt481"] }
  , { unidadId := "art-482", categoria := .regla_derrotable, resumen := "Ejecución de allanamiento, quebrantamiento y regla de consentimiento en misiones diplomáticas o consulares.", funcionesAsociadas := ["procedeEjecucionAllanamientoArt482"] }
  , { unidadId := "art-483-1", categoria := .regla_determinista, resumen := "Agente encubierto informático con autorización fiscal y orden judicial previa para grabaciones audio/video.", funcionesAsociadas := ["autorizacionesAgenteInformaticoArt483_1"] }
  , { unidadId := "art-484", categoria := .regla_derrotable, resumen := "Operaciones encubiertas: identidad hasta 2 años prorrogables por 2 más, no provocación y nulidad sin autorización.", funcionesAsociadas := ["esValidaOperacionEncubiertaArt484"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coip_b5_oportunidad_exige_no_exclusion_absoluta_art412 :
    ∀ (p : Anios) (culposa compGrav : Bool),
      procedePrincipioOportunidadArt412 p culposa compGrav true false false = false ∧
      procedePrincipioOportunidadArt412 p culposa compGrav false true false = false ∧
      procedePrincipioOportunidadArt412 p culposa compGrav false false true = false := by
  intro p culposa compGrav
  repeat' constructor
  all_goals rfl

theorem thm_coip_b5_denunciante_no_es_parte_procesal_art431 :
    ∀ (maliciosa : Bool),
      (respondeDenuncianteArt431 maliciosa).1 = false ∧
      (respondeDenuncianteArt431 maliciosa).2 = maliciosa := by
  intro maliciosa
  constructor <;> rfl

theorem thm_coip_b5_renuncia_prohibida_sexual_y_vif_art438 :
    ∀ (edad : Anios) (rep tut pub : Bool),
      procedeRenunciaAcusacionArt438 edad rep tut pub true = false := by
  intro edad rep tut pub
  rfl

theorem thm_coip_b5_prueba_ilicita_excluida_art454 :
    ∀ (preacordada parte ant juicio : Bool),
      evaluarEficaciaProbatoriaArt454 true preacordada parte ant juicio = .excluidoCareceDeValor := by
  intro preacordada parte ant juicio
  rfl

theorem thm_coip_b5_nexo_causal_prohibe_presunciones_art455 :
    ∀ (hechosReales : Bool),
      cumpleNexoCausalPruebaArt455 hechosReales true = false := by
  intro hechosReales
  unfold cumpleNexoCausalPruebaArt455
  simp

theorem thm_coip_b5_compensacion_recuperacion_excluye_participes_art430_2 :
    ∀ (monto : CentavosUSD) (bps : PuntosBase) (cat ejec : Bool),
      calcularCompensacionRecuperacionArt430_2 monto bps cat ejec true = ⟨0⟩ := by
  intro monto bps cat ejec
  unfold calcularCompensacionRecuperacionArt430_2
  simp

theorem thm_coip_b5_armas_silencio_juez_autoriza_art474_2 :
    ∀ (df dj : Dias),
      df.valor ≤ 90 →
      dj.valor > 10 →
      evaluarAutorizacionUsoArmasArt474_2 df dj false false = .autorizacionConcedidaPorSilencio := by
  intro df dj hdf hdj
  unfold evaluarAutorizacionUsoArmasArt474_2 plazoPericiasArmasFiscalDiasArt474_2 plazoPronunciamientoJuezArmasDiasArt474_2
  have h1 : ¬(df.valor > 90) := by omega
  have h2 : dj.valor > 10 := hdj
  simp [h1, h2]

theorem thm_coip_b5_operacion_encubierta_prohibe_provocacion_art484 :
    ∀ (aut prorr : Bool) (a : Anios),
      esValidaOperacionEncubiertaArt484 aut true prorr a = false := by
  intro aut prorr a
  unfold esValidaOperacionEncubiertaArt484
  simp

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    procedeProcesoUnicoConexidadArt406 true false = true ∧
    procedeProcesoUnicoConexidadArt406 false false = false ∧
    puedePracticarDiligenciaTerritorialArt407 true false = true ∧
    puedePracticarDiligenciaTerritorialArt407 true true = false ∧
    esValidoActoTrasDesplazamientoArt408 true false = true ∧
    esValidoActoTrasDesplazamientoArt408 false true = false ∧
    titularEjercicioAccionArt410 true = .fiscaliaSinDenunciaPrevia ∧
    titularEjercicioAccionArt410 false = .victimaMedianteQuerella ∧
    decisionEjercicioAccionPublicaArt411 true false true = .abstenersePorPrejudicialidadOProcedibilidad ∧
    decisionEjercicioAccionPublicaArt411 false false false = .sinElementosSuficientes ∧
    decisionEjercicioAccionPublicaArt411 true true false = .abstenersePorOportunidad ∧
    decisionEjercicioAccionPublicaArt411 true false false = .ejercerAccion ∧
    procedePrincipioOportunidadArt412 ⟨5⟩ false false false false false = true ∧
    procedePrincipioOportunidadArt412 ⟨6⟩ false false false false false = false ∧
    procedePrincipioOportunidadArt412 ⟨10⟩ true false false false false = true ∧
    tramitarOportunidadFiscalSuperiorArt413 false ⟨3⟩ ⟨10⟩ true = .requiereAudienciaPrevia ∧
    tramitarOportunidadFiscalSuperiorArt413 true ⟨3⟩ ⟨10⟩ true = .extingueAccionConViaCivil ∧
    tramitarOportunidadFiscalSuperiorArt413 true ⟨4⟩ ⟨10⟩ true = .fueraDePlazoEnvio ∧
    tramitarOportunidadFiscalSuperiorArt413 true ⟨3⟩ ⟨11⟩ true = .fueraDePlazoResolucion ∧
    tramitarOportunidadFiscalSuperiorArt413 true ⟨3⟩ ⟨10⟩ false = .revocaYReasignaFiscal ∧
    puedeIniciarProcesoConPrejudicialidadArt414 true false = false ∧
    puedeIniciarProcesoConPrejudicialidadArt414 true true = true ∧
    procedeEjercicioPrivadoArt415 .calumnia ⟨0⟩ false = true ∧
    procedeEjercicioPrivadoArt415 .lesiones ⟨30⟩ false = true ∧
    procedeEjercicioPrivadoArt415 .lesiones ⟨31⟩ false = false ∧
    procedeEjercicioPrivadoArt415 .lesiones ⟨10⟩ true = false ∧
    extingueEjercicioAccionArt416 .amnistia false = true ∧
    extingueEjercicioAccionArt416 .remisionRenunciaDesistimientoTransaccionPrivada false = false ∧
    extingueEjercicioAccionArt416 .remisionRenunciaDesistimientoTransaccionPrivada true = true ∧
    extingueEjercicioAccionArt416 .ninguna true = false ∧
    extingueAccionPorPagoMultaArt418 true ⟨500⟩ ⟨500⟩ = true ∧
    extingueAccionPorPagoMultaArt418 true ⟨499⟩ ⟨500⟩ = false ∧
    seComputaSuspensionPrescripcionArt419 true false = true ∧
    seComputaSuspensionPrescripcionArt419 true true = false ∧
    prescripcionAplicableParticipeArt420 ⟨5⟩ ⟨5⟩ false = true ∧
    prescripcionAplicableParticipeArt420 ⟨5⟩ ⟨5⟩ true = false := by
  decide

example :
    puedePresentarDenunciaArt421 false true = true ∧
    puedePresentarDenunciaArt421 false false = false ∧
    obligadoDenunciarArt422 false true false = true ∧
    obligadoDenunciarArt422 false false false = false ∧
    deberDenunciaInmediataReservadaArt422_1 true = (true, true) ∧
    deberDenunciaInmediataReservadaArt422_1 false = (false, false) ∧
    remisionDenunciaEnPlazoArt423 ⟨24⟩ = true ∧
    remisionDenunciaEnPlazoArt423 ⟨25⟩ = false ∧
    exoneradoDeberDenunciarArt424 false 0 0 false = false ∧
    exoneradoDeberDenunciarArt424 false 1 0 false = true ∧
    exoneradoDeberDenunciarArt424 false 4 0 false = true ∧
    exoneradoDeberDenunciarArt424 false 5 0 false = false ∧
    exoneradoDeberDenunciarArt424 false 0 1 false = true ∧
    exoneradoDeberDenunciarArt424 false 0 2 false = true ∧
    exoneradoDeberDenunciarArt424 false 0 3 false = false ∧
    exoneradoDeberDenunciarArt424 true 0 0 false = true ∧
    esValidoReconocimientoDenunciaArt425_426 true true true true true false = true ∧
    esValidoReconocimientoDenunciaArt425_426 true true true false false true = true ∧
    esValidoReconocimientoDenunciaArt425_426 true true true false false false = false ∧
    debeArchivarDenunciaAnonimaArt427 true false = true ∧
    debeArchivarDenunciaAnonimaArt427 true true = false ∧
    esValidaFormaDenunciaArt428_429 true true false = true ∧
    esValidaFormaDenunciaArt428_429 false false true = true ∧
    esAdmisibleDenunciaArt430 true true false = false ∧
    esAdmisibleDenunciaArt430 true true true = true ∧
    procedeReservaIdentidadDenunciaArt430_1 true = true ∧
    procedeReservaIdentidadDenunciaArt430_1 false = false ∧
    calcularCompensacionRecuperacionArt430_2 ⟨10000⟩ ⟨999⟩ true true false = ⟨0⟩ ∧
    calcularCompensacionRecuperacionArt430_2 ⟨10000⟩ ⟨1000⟩ true true false = ⟨1000⟩ ∧
    calcularCompensacionRecuperacionArt430_2 ⟨10000⟩ ⟨2000⟩ true true false = ⟨2000⟩ ∧
    calcularCompensacionRecuperacionArt430_2 ⟨10000⟩ ⟨2001⟩ true true false = ⟨0⟩ ∧
    respondeDenuncianteArt431 true = (false, true) ∧
    respondeDenuncianteArt431 false = (false, false) ∧
    legitimadoAcusacionParticularArt432 true false false = true ∧
    legitimadoAcusacionParticularArt432 false false false = false := by
  decide

example :
    estadoAcusacionParticularArt433 true false ⟨3⟩ true = true ∧
    estadoAcusacionParticularArt433 true false ⟨4⟩ true = false ∧
    cumpleRequisitosEscritoAcusacionArt434 true true true true true = true ∧
    cumpleRequisitosEscritoAcusacionArt434 true true true true false = false ∧
    modalidadCitacionAcusacionArt435 false false false false = .tresBoletasDomicilio 3 ∧
    modalidadCitacionAcusacionArt435 true false false false = .boletaPersonal ∧
    modalidadCitacionAcusacionArt435 false true false false = .unaBoletaDomicilioJudicialOElectronico ∧
    modalidadCitacionAcusacionArt435 false false true true = .casilleroYDefensoriaPublica ∧
    modalidadCitacionAcusacionArt435 false false true false = .defensoriaPublica ∧
    designaProcuradorComunDeOficioArt436 1 false ⟨49⟩ = false ∧
    designaProcuradorComunDeOficioArt436 2 false ⟨48⟩ = false ∧
    designaProcuradorComunDeOficioArt436 2 false ⟨49⟩ = true ∧
    designaProcuradorComunDeOficioArt436 2 true ⟨49⟩ = false ∧
    procedeDesistimientoAcusacionArt437 ⟨17⟩ true false false true = false ∧
    procedeDesistimientoAcusacionArt437 ⟨18⟩ true false false true = true ∧
    procedeRenunciaAcusacionArt438 ⟨17⟩ true false false false = false ∧
    procedeRenunciaAcusacionArt438 ⟨18⟩ true false false false = true ∧
    esPersonaProcesadaArt440 true = true ∧
    esPersonaProcesadaArt440 false = false ∧
    esParienteVictimaArt441 0 0 0 = false ∧
    esParienteVictimaArt441 0 1 0 = true ∧
    esParienteVictimaArt441 0 2 0 = true ∧
    esParienteVictimaArt441 0 3 0 = false ∧
    esParienteVictimaArt441 0 0 1 = true ∧
    esParienteVictimaArt441 0 0 2 = false ∧
    esParienteVictimaArt441 1 0 0 = true ∧
    cumpleDireccionFiscaliaArt442 true true = true ∧
    cumpleDireccionFiscaliaArt442 true false = false ∧
    competenciaEspecializadaFiscaliaArt443 true false = true ∧
    competenciaEspecializadaFiscaliaArt443 false false = false ∧
    esValidaRetencionFiscalLugarArt444 ⟨12⟩ = true ∧
    esValidaRetencionFiscalLugarArt444 ⟨13⟩ = false ∧
    evaluarClausuraEscenaArt444 ⟨30⟩ false = .vigente ∧
    evaluarClausuraEscenaArt444 ⟨31⟩ false = .prorrogableConJustificacion ∧
    evaluarClausuraEscenaArt444 ⟨60⟩ false = .prorrogableConJustificacion ∧
    evaluarClausuraEscenaArt444 ⟨61⟩ false = .plazoVencidoDestinoFinal ∧
    evaluarClausuraEscenaArt444 ⟨60⟩ true = .vigente ∧
    evaluarClausuraEscenaArt444 ⟨61⟩ true = .plazoVencidoDestinoFinal ∧
    dentroPlazoDestinoFinalObjetosArt444 false ⟨3⟩ = true ∧
    dentroPlazoDestinoFinalObjetosArt444 false ⟨4⟩ = false ∧
    dentroPlazoDestinoFinalObjetosArt444 true ⟨12⟩ = true ∧
    dentroPlazoDestinoFinalObjetosArt444 true ⟨13⟩ = false ∧
    estadoInmovilizacionPereciblesArt444 ⟨3⟩ false = .vigente ∧
    estadoInmovilizacionPereciblesArt444 ⟨4⟩ false = .requiereDecisionJudicialMotivada ∧
    estadoInmovilizacionPereciblesArt444 ⟨4⟩ true = .prorrogableConJustificacion := by
  decide

example :
    coordinaEntidadLocalProteccionArt446 false true = true ∧
    coordinaEntidadLocalProteccionArt446 false false = false ∧
    ejerceAtribucionesInvestigativasArt449 false true = true ∧
    ejerceAtribucionesInvestigativasArt449 false false = false ∧
    seleccionarEntidadForenseLocalArt450 true false false = .sistemaEspecializadoIntegral ∧
    seleccionarEntidadForenseLocalArt450 false true false = .centroSaludPublicoAcreditadoCJ ∧
    seleccionarEntidadForenseLocalArt450 false false true = .centroSaludPrivadoAcreditadoCJ ∧
    seleccionarEntidadForenseLocalArt450 false false false = .sinEntidadAcreditada ∧
    debeAsignarDefensorPublicoArt451 false false = true ∧
    debeAsignarDefensorPublicoArt451 true false = false ∧
    efectoAusenciaDefensorArt452 true false = (true, false) ∧
    evaluarEficaciaProbatoriaArt454 false false true false false = .soloContradiccionNoSustituyeTestimonio ∧
    evaluarEficaciaProbatoriaArt454 false false false true false = .admisible ∧
    evaluarEficaciaProbatoriaArt454 false false false false false = .excluidoCareceDeValor ∧
    cumpleNexoCausalPruebaArt455 true false = true ∧
    cadenaCustodiaVigenteArt456 true false = true ∧
    cadenaCustodiaVigenteArt456 true true = false ∧
    obligadoPreservarEscenaArt458 true false false = true ∧
    obligadoPreservarEscenaArt458 true false true = false ∧
    autorizadaTomaMuestraYActaValidaArt459 false false 1 false false true = true ∧
    autorizadaTomaMuestraYActaValidaArt459 false false 2 false false true = true ∧
    autorizadaTomaMuestraYActaValidaArt459 false false 3 false false true = false ∧
    autorizadaTomaMuestraYActaValidaArt459 true true 0 false false true = true ∧
    autorizadaTomaMuestraYActaValidaArt459 true true 0 false false false = false ∧
    cumplenPlazosReconocimientoEscenaArt460 ⟨8⟩ ⟨24⟩ ⟨72⟩ = true ∧
    cumplenPlazosReconocimientoEscenaArt460 ⟨9⟩ ⟨24⟩ ⟨72⟩ = false ∧
    cumplenPlazosReconocimientoEscenaArt460 ⟨8⟩ ⟨25⟩ ⟨72⟩ = false ∧
    cumplenPlazosReconocimientoEscenaArt460 ⟨8⟩ ⟨24⟩ ⟨73⟩ = false ∧
    puedeSolicitarNoCremacionArt461 true true = true ∧
    puedeSolicitarNoCremacionArt461 false true = false ∧
    procedeExhumacionArt462 true true true = true ∧
    procedeExhumacionArt462 false true true = false ∧
    procedeExamenBiologicoArt463 true false false false = false ∧
    procedeExamenBiologicoArt463 false true true false = false ∧
    procedeExamenBiologicoArt463 false true true true = true ∧
    evaluarPruebaAlcoholemiaArt464 ⟨24⟩ true = (true, true) ∧
    evaluarPruebaAlcoholemiaArt464 ⟨25⟩ false = (false, false) ∧
    esValidoExamenCorporalArt465 true ⟨24⟩ true true = true ∧
    esValidoExamenCorporalArt465 true ⟨25⟩ true true = false ∧
    esValidaRuedaReconocimientoArt466 9 true true true = false ∧
    esValidaRuedaReconocimientoArt466 10 true true true = true ∧
    requiereNuevoReconocimientoObjetoArt467 true = false ∧
    requiereNuevoReconocimientoObjetoArt467 false = true := by
  decide

example :
    procedeReconstruccionHechoArt468 true true = true ∧
    procedeReconstruccionHechoArt468 false true = false ∧
    procedeEntregaObjetoGranTamanoArt469 true false = true ∧
    procedeEntregaObjetoGranTamanoArt469 true true = false ∧
    tieneValorGrabacionComunicacionTerceroArt470 false false = false ∧
    tieneValorGrabacionComunicacionTerceroArt470 true false = true ∧
    esValidaGrabacionSinOrdenArt471 false true true true = true ∧
    esValidaGrabacionSinOrdenArt471 false true false true = false ∧
    puedeCircularLibrementeInfoArt472 false false false false false = true ∧
    puedeCircularLibrementeInfoArt472 true false false false false = false ∧
    procedeEntregaHidrocarburoOExplosivoArt473 true true = true ∧
    procedeEntregaHidrocarburoOExplosivoArt473 false true = false ∧
    dentroPlazoDisposicionSustanciasArt474 false ⟨15⟩ = true ∧
    dentroPlazoDisposicionSustanciasArt474 false ⟨16⟩ = false ∧
    dentroPlazoDisposicionSustanciasArt474 true ⟨60⟩ = true ∧
    dentroPlazoDisposicionSustanciasArt474 true ⟨61⟩ = false ∧
    procedeDepositoMaterialMineralizadoArt474_1 true true = true ∧
    procedeDepositoMaterialMineralizadoArt474_1 false true = false ∧
    evaluarAutorizacionUsoArmasArt474_2 ⟨90⟩ ⟨10⟩ false false = .enPlazoPericial ∧
    evaluarAutorizacionUsoArmasArt474_2 ⟨91⟩ ⟨10⟩ false false = .vencidoPlazoSinSolicitud ∧
    evaluarAutorizacionUsoArmasArt474_2 ⟨90⟩ ⟨11⟩ false false = .autorizacionConcedidaPorSilencio ∧
    evaluarAutorizacionUsoArmasArt474_2 ⟨90⟩ ⟨5⟩ true false = .autorizacionSolicitadaEnPlazo ∧
    evaluarAutorizacionUsoArmasArt474_2 ⟨90⟩ ⟨5⟩ false true = .ocupacionBienesEstado ∧
    evaluarOcupacionArmasAbandonadasArt474_3 true ⟨10⟩ ⟨5⟩ false = .requiereTramiteInstrumentoArt474_2 ∧
    evaluarOcupacionArmasAbandonadasArt474_3 false ⟨30⟩ ⟨15⟩ false = .enPlazoPericial ∧
    evaluarOcupacionArmasAbandonadasArt474_3 false ⟨31⟩ ⟨15⟩ false = .vencidoPlazoSinSolicitud ∧
    evaluarOcupacionArmasAbandonadasArt474_3 false ⟨30⟩ ⟨16⟩ false = .ocupacionBienesEstado ∧
    evaluarSolicitudDefensaArmasArt474_4 false ⟨5⟩ true ⟨10⟩ ⟨10⟩ = false ∧
    evaluarSolicitudDefensaArmasArt474_4 false ⟨6⟩ true ⟨10⟩ ⟨10⟩ = true ∧
    evaluarSolicitudDefensaArmasArt474_4 true ⟨0⟩ true ⟨11⟩ ⟨10⟩ = false ∧
    evaluarSolicitudDefensaArmasArt474_4 true ⟨0⟩ true ⟨10⟩ ⟨11⟩ = false ∧
    esValidaAperturaCorrespondenciaArt475 true true false 1 true = false ∧
    esValidaAperturaCorrespondenciaArt475 true true false 2 true = true ∧
    esValidoReconocimientoAudiovisualArt477 true 1 true = false ∧
    esValidoReconocimientoAudiovisualArt477 true 2 true = true := by
  decide

example :
    esValidaConservacionDatosArt477_1 ⟨90⟩ false true ⟨8⟩ = true ∧
    esValidaConservacionDatosArt477_1 ⟨91⟩ false true ⟨8⟩ = false ∧
    esValidaConservacionDatosArt477_1 ⟨180⟩ true true ⟨8⟩ = true ∧
    esValidaConservacionDatosArt477_1 ⟨181⟩ true true ⟨8⟩ = false ∧
    esValidaConservacionDatosArt477_1 ⟨90⟩ false true ⟨9⟩ = false ∧
    autoridadOrdenEntregaDatosArt477_2 true = .juezAPedidoFiscal ∧
    autoridadOrdenEntregaDatosArt477_2 false = .fiscalSinOrdenJudicial ∧
    procedeAccesoSistemaInformaticoArt477_3 true true = true ∧
    procedeAccesoSistemaInformaticoArt477_3 false true = false ∧
    esValidaPreservacionInternacionalArt477_5 ⟨90⟩ false true = true ∧
    esValidaPreservacionInternacionalArt477_5 ⟨91⟩ false true = false ∧
    esValidaPreservacionInternacionalArt477_5 ⟨180⟩ true true = true ∧
    esValidaPreservacionInternacionalArt477_5 ⟨181⟩ true true = false ∧
    evaluarCooperacionDigitalArt477_6 true false false = .denegadaObligatoriamente ∧
    evaluarCooperacionDigitalArt477_6 false false true = .denegableFacultativamente ∧
    evaluarCooperacionDigitalArt477_6 false false false = .admitida ∧
    procedeRegistroDigitalExtranjeroArt477_7 true true = true ∧
    procedeAccesoTransfronterizoArt477_8 true false = true ∧
    cumpleDisponibilidadPuntoContactoArt477_9 ⟨23⟩ ⟨7⟩ = false ∧
    cumpleDisponibilidadPuntoContactoArt477_9 ⟨24⟩ ⟨7⟩ = true ∧
    cumpleDisponibilidadPuntoContactoArt477_9 ⟨25⟩ ⟨7⟩ = false ∧
    cumpleDisponibilidadPuntoContactoArt477_9 ⟨24⟩ ⟨6⟩ = false ∧
    cumpleDisponibilidadPuntoContactoArt477_9 ⟨24⟩ ⟨8⟩ = false ∧
    procedeInterceptacionInternacionalArt477_10 true true true = true ∧
    procedeRetiroArmaBlancaArt478 true false false = true ∧
    procedeRetiroArmaBlancaArt478 true true false = false ∧
    procedeRegistroVehiculoYSuperficialArt479 true false false false false false = (true, false) ∧
    procedeRegistroVehiculoYSuperficialArt479 false true false false false false = (true, true) ∧
    procedeRegistroVehiculoYSuperficialArt479 false false false false true true = (false, false) ∧
    requisitoOrdenAllanamientoArt480 true false = .requiereOrdenJudicialMotivada ∧
    requisitoOrdenAllanamientoArt480 false false = .sinFormalidadPrevia ∧
    esValidaOrdenAllanamientoArt481 true true true true false = true ∧
    esValidaOrdenAllanamientoArt481 true true true true true = false ∧
    procedeEjecucionAllanamientoArt482 true true false = false ∧
    procedeEjecucionAllanamientoArt482 true true true = true ∧
    autorizacionesAgenteInformaticoArt483_1 true true true = true ∧
    autorizacionesAgenteInformaticoArt483_1 true true false = false ∧
    esValidaOperacionEncubiertaArt484 true false false ⟨2⟩ = true ∧
    esValidaOperacionEncubiertaArt484 true false false ⟨3⟩ = false ∧
    esValidaOperacionEncubiertaArt484 true false true ⟨4⟩ = true ∧
    esValidaOperacionEncubiertaArt484 true false true ⟨5⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.COIP.Bloque05
