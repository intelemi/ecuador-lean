import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COIP.Bloque07

Formalización granular integral de las 97 unidades del Bloque07 del
**Código Orgánico Integral Penal (COIP)** (`codigo-organico-integral-penal`, `art-577` a `art-668-2`):
- Libro II, Título VI, Cap. V (cont.): Expediente físico y electrónico y registro de actuaciones
  (Arts. 577–579).
- Libro II, Título VII: Procedimiento ordinario:
  - Fase de investigación previa (Arts. 580–588): plazos de 1 y 2 años, desaparición sin
    cierre, archivo en 10 días y contradicción en 3 días.
  - Etapas del procedimiento ordinario (Arts. 589–633.1): instrucción, vinculación (+30 días),
    reformulación (+30 días), evaluación y preparatoria de juicio (5/15 días, consulta 30 días,
    sobreseimiento 3/10 días), juicio oral, prueba digital, sentencia (10 días, ≥ 2 votos,
    embarazo +90 días posparto), reparación integral y suspensión condicional de la pena
    (72 horas, ≤ 5 años, exclusiones y control).
- Libro II, Título VIII: Procedimientos especiales (Arts. 634–651.6): abreviado (≤ 10 años,
  rebaja hasta 1/3 de la mínima, 24 horas), directo (flagrancia ≤ 5 años o ≤ 30 SBU, 20 días,
  anuncio 3 días antes, suspensión ≤ 15 días), expedito contravencional y de tránsito (10 días,
  impugnación 3 días, pago 10 días, 24 horas flagrancia), violencia contra mujer/núcleo familiar
  (parte 24h, audiencia 10 días, diferimiento 15 días, suspensión ≤ 30 días incapacidad o ≤ 1 año),
  ejercicio privado (10 días contestación, 6 días prueba, 30 días abandono) y justicia restaurativa.
- Libro II, Título IX y X: Impugnación y recursos (Arts. 653–661: apelación, confirmación 60 días
  sobreseimiento, casación 5/3 días, revisión, hecho 3 días) y conciliación (Arts. 662–665:
  ≤ 5 años, ≤ 30 SBU, cumplimiento ≤ 180 días).
- Libro III, Título I, Cap. I: Ejecución penal, cómputo (objeción 5 días), excarcelación con
  recurso pendiente, ubicación y revisión de traslados en 10 días (Arts. 666–668.2).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COIP.Bloque07

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-integral-penal"
def codigoPadre : String := "COIP"
def bloqueId : String := "Bloque07"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-577", "art-578", "art-579", "art-580", "art-581-1", "art-582", "art-583", "art-584"
  , "art-585", "art-586", "art-587", "art-588", "art-589", "art-590", "art-591", "art-593"
  , "art-594", "art-595", "art-596", "art-597", "art-598", "art-599", "art-600", "art-601"
  , "art-602", "art-603", "art-604", "art-605", "art-606", "art-607", "art-608", "art-609"
  , "art-610", "art-611", "art-612", "art-613", "art-614", "art-615", "art-616", "art-616-1"
  , "art-617", "art-618", "art-619", "art-620", "art-621", "art-622", "art-623", "art-624"
  , "art-625", "art-626", "art-627", "art-628", "art-629", "art-630", "art-631", "art-632"
  , "art-633", "art-633-1", "art-634", "art-635", "art-636", "art-637", "art-639", "art-640"
  , "art-641", "art-642", "art-643", "art-644", "art-645", "art-646", "art-647", "art-648"
  , "art-650", "art-651", "art-651-1", "art-651-2", "art-651-3", "art-651-4", "art-651-5"
  , "art-651-6", "art-653", "art-655", "art-656", "art-657", "art-658", "art-659", "art-660"
  , "art-661", "art-662", "art-663", "art-665", "art-666", "art-667", "art-667-1", "art-668"
  , "art-668-1", "art-668-2"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive CustodioRegistroArt579 where
  | fiscal
  | servidorJudicialUnidad
  | archivoGeneralJuzgado
  deriving DecidableEq, Repr, BEq

inductive EtapaProcedimientoOrdinarioArt589 where
  | instruccion
  | evaluacionYPreparatoriaJuicio
  | juicio
  deriving DecidableEq, Repr, BEq

inductive PlazoInvestigacionPreviaArt585 where
  | unAnio
  | dosAnios
  | sinCierreHastaAparicionOElementos
  deriving DecidableEq, Repr, BEq

inductive DecisionArchivoArt587 where
  | enTrasladoTresDias
  | archivado
  | archivadoConCalificacionMaliciosaOTemeraria
  | consultaFiscalSuperior
  deriving DecidableEq, Repr, BEq

inductive ResultadoConsultaAbstencionArt600 where
  | noRequiereConsulta
  | sobreseimientoEnTresDiasPPL
  | sobreseimientoHastaDiezDiasSinPPL
  | nuevoFiscalSustentaEnCincoDias
  | pendienteResolucionSuperiorTreintaDias
  deriving DecidableEq, Repr, BEq

inductive SancionSobreseimientoArt606 where
  | ninguna
  | temeridadCostasYReparacion
  | maliciaHabilitaAccionPenal
  | temeridadYMalicia
  deriving DecidableEq, Repr, BEq

inductive OrganoSancionSuspensionArt613 where
  | consejoJudicatura
  | autoridadAdministrativaRespectiva
  | ninguno
  deriving DecidableEq, Repr, BEq

inductive SujetoAlegatoOrdenArt614 where
  | fiscal
  | victima
  | defensa
  deriving DecidableEq, Repr, BEq

inductive ProcedimientoEspecialArt634 where
  | abreviado
  | directo
  | expedito
  | ejercicioPrivadoAccionPenal
  | unificadoViolenciaMujerNucleoFamiliar
  deriving DecidableEq, Repr, BEq

inductive CondicionSuspensionPenaArt631 where
  | residirEnDomicilioEInformarCambio
  | abstenerseFrecuentarLugaresOPersonas
  | noSalirDelPaisSinAutorizacion
  | tratamientoMedicoOPsicologico
  | trabajoProfesionOTrabajoComunitario
  | programaEducativoOCapacitacion
  | repararDanosOPagarGarantizarVictima
  | presentacionPeriodicaYControl
  | noSerReincidente
  | noTenerInstruccionFiscalNuevoDelito
  deriving DecidableEq, Repr, BEq

inductive FormaReparacionViolenciaArt651_5 where
  | rehabilitacion
  | indemnizacionEconomica
  | reparacionSimbolica
  | medidasSatisfaccion
  | medidasNoRepeticion
  deriving DecidableEq, Repr, BEq

inductive CausalApelacionArt653 where
  | prescripcionAccionOPena
  | autoNulidad
  | autoSobreseimientoConAcusacionFiscal
  | sentencia
  | prisionPreventivaEnFormulacionOInstruccion
  | negativaSuspensionCondicionalPena
  deriving DecidableEq, Repr, BEq

inductive CausalRevisionArt658 where
  | existenciaPersonaCreidaMuerta
  | dosSentenciasCondenatoriasContradictorias
  | documentosTestigosFalsosOPericialesErrados
  deriving DecidableEq, Repr, BEq

inductive OrganoEjecucionTransitoArt646 where
  | gadRegionalMunicipalMetropolitano
  | comisionTransitoEcuador
  | juezPenalPrivativaLibertad
  deriving DecidableEq, Repr, BEq

inductive TipoCentroPPLArt668 where
  | centroPrivacionProvisional
  | centroRehabilitacionSocial
  deriving DecidableEq, Repr, BEq

inductive CausalImpugnacionTrasladoArt668_2 where
  | embarazoPuerperioOLactancia
  | enfermedadCatastroficaRaraOHuerfana
  | tratamientoPsiquiatricoSinAtencionCentro
  | acercamientoFamiliar
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Funciones ejecutables puras y totales por unidad operativa
-- ============================================================================

/-- Art. 577: asignación de número único de expediente idéntico en todas las instancias. -/
def mantieneNumeroExpedienteArt577 (fiscalConocioInfraccion cambioInstancia : Bool) : Bool :=
  fiscalConocioInfraccion && (cambioInstancia || !cambioInstancia)

/-- Art. 578: validación del doble soporte físico y electrónico administrado por el CJ. -/
def esExpedienteValidoArt578 (tieneSoporteFisico tieneSoporteElectronicoEnBaseCJ : Bool) : Bool :=
  tieneSoporteFisico && tieneSoporteElectronicoEnBaseCJ

/-- Art. 579: determinación del responsable de custodia del expediente y registros digitales. -/
def custodioExpedienteArt579 (etapaInvestigacionOInstruccion juicioYRecursosConcluidos : Bool) :
    CustodioRegistroArt579 :=
  if etapaInvestigacionOInstruccion then .fiscal
  else if juicioYRecursosConcluidos then .archivoGeneralJuzgado
  else .servidorJudicialUnidad

/-- Art. 581.1: el informe de la CGE no es requisito de admisibilidad ni procedibilidad penal. -/
def informeCGERequisitoProcedibilidadArt581_1 : Bool :=
  false

/-- Art. 582: comparecencia con fuerza pública ante incumplimiento de la segunda notificación. -/
def umbralNotificacionesIncumplidasArt582 : Nat := 2

def ordenarComparecenciaFuerzaPublicaArt582 (domicilioDeterminado : Bool) (notificacionesIncumplidas : Nat) : Bool :=
  domicilioDeterminado && notificacionesIncumplidas ≥ umbralNotificacionesIncumplidasArt582

/-- Art. 583: actos urgentes para preservar evidencia o impedir consumación del delito. -/
def procedeActoUrgenteArt583 (requierePreservarEvidenciaOImpedirDelito autorizacionPorMedioIdoneo : Bool) : Bool :=
  requierePreservarEvidenciaOImpedirDelito && autorizacionPorMedioIdoneo

/-- Art. 584: reserva de actuaciones en investigación previa salvo acceso de partes y abogados. -/
def esActuacionReservadaArt584 (esVictimaOInvestigadoOAbogadoDefensor : Bool) : Bool :=
  !esVictimaOInvestigadoOAbogadoDefensor

/-- Art. 585: plazos máximos de investigación previa (1 año ≤ 5 años; 2 años > 5 años; sin cierre en desaparición). -/
def topePenaInvestigacionCortaAniosArt585 : Anios := ⟨5⟩

def plazoInvestigacionPreviaArt585 (esDesaparicionPersonas : Bool) (penaMaxima : Anios) :
    PlazoInvestigacionPreviaArt585 :=
  if esDesaparicionPersonas then .sinCierreHastaAparicionOElementos
  else if penaMaxima.valor ≤ topePenaInvestigacionCortaAniosArt585.valor then .unAnio
  else .dosAnios

/-- Art. 586: solicitud de archivo en 10 días tras vencer plazo sin elementos o por causal legal. -/
def plazoSolicitudArchivoDiasArt586 : Dias := ⟨10⟩

def procedeArchivoInvestigacionArt586
    (excedioPlazoSinElementos noConstituyeDelito obstaculoInsubsanable : Bool)
    (diasDesdeVencimiento : Dias) : Bool × Dias :=
  let procede := excedioPlazoSinElementos || noConstituyeDelito || obstaculoInsubsanable
  let dentroPlazo := diasDesdeVencimiento.valor ≤ plazoSolicitudArchivoDiasArt586.valor
  (procede && dentroPlazo, plazoSolicitudArchivoDiasArt586)

/-- Art. 587: contradicción en 3 días y resolución judicial o consulta al fiscal superior. -/
def plazoPronunciamientoArchivoDiasArt587 : Dias := ⟨3⟩

def resolverArchivoFiscalArt587 (diasDesdeComunicacion : Dias)
    (juzgadorAcepta hayMeritoMaliciaOTemeridad : Bool) : DecisionArchivoArt587 × Bool :=
  if diasDesdeComunicacion.valor ≤ plazoPronunciamientoArchivoDiasArt587.valor then
    (.enTrasladoTresDias, false)
  else if juzgadorAcepta then
    if hayMeritoMaliciaOTemeridad then (.archivadoConCalificacionMaliciosaOTemeraria, false)
    else (.archivado, false)
  else
    (.consultaFiscalSuperior, false)

/-- Art. 588: reconocimiento inmediato por perito médico psiquiatra ante síntomas de trastorno mental. -/
def requierePeritajePsiquiatricoArt588 (muestraSintomasTrastornoMental : Bool) : Bool :=
  muestraSintomasTrastornoMental

/-- Art. 591: inicio de la etapa de instrucción mediante audiencia de formulación de cargos. -/
def iniciaEtapaInstruccionArt591 (peticionFiscalElementosSuficientes audienciaConvocada : Bool) : Bool :=
  peticionFiscalElementosSuficientes && audienciaConvocada

/-- Art. 593: vinculación a instrucción (audiencia ≤ 5 días) y ampliación de 30 días improrrogables. -/
def plazoAudienciaVinculacionDiasArt593 : Dias := ⟨5⟩
def ampliacionInstruccionVinculacionDiasArt593 : Dias := ⟨30⟩

def calcularAmpliacionVinculacionArt593 (antesVencimientoInstruccion : Bool) (diasParaAudiencia : Dias) :
    Bool × Dias :=
  if antesVencimientoInstruccion && diasParaAudiencia.valor ≤ plazoAudienciaVinculacionDiasArt593.valor then
    (true, ampliacionInstruccionVinculacionDiasArt593)
  else
    (false, ⟨0⟩)

/-- Art. 594: convocatoria en 24 horas y realización de formulación de cargos en 5 días salvo flagrancia. -/
def plazoSenalamientoHorasArt594 : Horas := ⟨24⟩
def plazoAudienciaFormulacionDiasArt594 : Dias := ⟨5⟩

def plazosAudienciaFormulacionCargosArt594 (esFlagrancia : Bool)
    (horasParaSenalar : Horas) (diasParaAudiencia : Dias) : Bool :=
  if esFlagrancia then true
  else horasParaSenalar.valor ≤ plazoSenalamientoHorasArt594.valor &&
       diasParaAudiencia.valor ≤ plazoAudienciaFormulacionDiasArt594.valor

/-- Art. 595: contenido mínimo obligatorio de la formulación de cargos. -/
def esFormulacionCargosValidaArt595 (individualizaProcesado relataHechosYTipo expresaElementos : Bool) : Bool :=
  individualizaProcesado && relataHechosYTipo && expresaElementos

/-- Art. 596: reformulación de cargos por única vez (+30 días improrrogables). -/
def incrementoInstruccionReformulacionDiasArt596 : Dias := ⟨30⟩
def topeReformulacionesArt596 : Nat := 1

def procedeReformulacionCargosArt596 (variacionJustificadaCalificacion : Bool)
    (reformulacionesPrevias : Nat) : Bool × Dias :=
  if variacionJustificadaCalificacion && reformulacionesPrevias < topeReformulacionesArt596 then
    (true, incrementoInstruccionReformulacionDiasArt596)
  else
    (false, ⟨0⟩)

/-- Art. 597: libertad probatoria en instrucción con sujeción a restricciones legales y orden judicial. -/
def puedeObtenerElementoConviccionArt597 (requiereOrdenJudicial cuentaConOrdenJudicial sinRestriccionLegal : Bool) :
    Bool :=
  sinRestriccionLegal && (!requiereOrdenJudicial || cuentaConOrdenJudicial)

/-- Art. 598: solicitud de pericias en la etapa de instrucción por cualquier sujeto procesal. -/
def procedeSolicitudPericiaArt598 (esSujetoProcesal enEtapaInstruccion periciaNecesaria : Bool) : Bool :=
  esSujetoProcesal && enEtapaInstruccion && periciaNecesaria

/-- Art. 599: conclusión de la instrucción por plazo, decisión fiscal sin petitorios pendientes o decisión judicial. -/
def puedeConcluirInstruccionArt599
    (plazoCumplido decisionFiscalAnticipada petitoriosPendientesProcesado : Bool) : Bool :=
  if plazoCumplido then true
  else decisionFiscalAnticipada && !petitoriosPendientesProcesado

/-- Art. 600: dictamen fiscal, consulta al superior en delitos > 15 años o acusador particular, y plazos. -/
def plazoConvocatoriaPreparatoriaDiasArt600 : Dias := ⟨5⟩
def plazoAudienciaPreparatoriaDiasArt600 : Dias := ⟨15⟩
def umbralPenaConsultaAbstencionAniosArt600 : Anios := ⟨15⟩
def plazoConsultaFiscalSuperiorDiasArt600 : Dias := ⟨30⟩
def plazoSobreseimientoPPL_DiasArt600 : Dias := ⟨3⟩
def plazoSobreseimientoSinPPL_DiasArt600 : Dias := ⟨10⟩
def plazoNuevoFiscalAudienciaDiasArt600 : Dias := ⟨5⟩

def plazosAudienciaPreparatoriaArt600 (diasConvocatoria diasRealizacion : Dias) : Bool :=
  diasConvocatoria.valor ≤ plazoConvocatoriaPreparatoriaDiasArt600.valor &&
  diasRealizacion.valor ≤ plazoAudienciaPreparatoriaDiasArt600.valor

def evaluarConsultaAbstencionArt600 (penaMaxima : Anios) (hayAcusadorParticular consultaResuelta ratificaAbstencion hayPPL : Bool)
    (diasRespuestaSuperior : Dias) : ResultadoConsultaAbstencionArt600 × Dias :=
  let requiere := penaMaxima.valor > umbralPenaConsultaAbstencionAniosArt600.valor || hayAcusadorParticular
  if !requiere then (.noRequiereConsulta, ⟨0⟩)
  else if !consultaResuelta || diasRespuestaSuperior.valor > plazoConsultaFiscalSuperiorDiasArt600.valor then
    (.pendienteResolucionSuperiorTreintaDias, plazoConsultaFiscalSuperiorDiasArt600)
  else if ratificaAbstencion then
    if hayPPL then (.sobreseimientoEnTresDiasPPL, plazoSobreseimientoPPL_DiasArt600)
    else (.sobreseimientoHastaDiezDiasSinPPL, plazoSobreseimientoSinPPL_DiasArt600)
  else
    (.nuevoFiscalSustentaEnCincoDias, plazoNuevoFiscalAudienciaDiasArt600)

/-- Art. 602: señalamiento (5 días) y realización (15 días) de audiencia preparatoria; aviso al CJ por omisión. -/
def plazoSenalamientoPreparatoriaDiasArt602 : Dias := ⟨5⟩
def plazoRealizacionPreparatoriaDiasArt602 : Dias := ⟨15⟩

def evaluarTramitePreparatoriaArt602 (fiscalSolicito : Bool) (diasSenalamiento diasRealizacion : Dias) :
    Bool × Bool :=
  if !fiscalSolicito then (false, true)
  else
    let enPlazo := diasSenalamiento.valor ≤ plazoSenalamientoPreparatoriaDiasArt602.valor &&
                   diasRealizacion.valor ≤ plazoRealizacionPreparatoriaDiasArt602.valor
    (enPlazo, false)

/-- Art. 603: congruencia de la acusación fiscal con hechos y personas de la formulación de cargos. -/
def esAcusacionFiscalValidaArt603 (contieneSieteRequisitos soloHechosYPersonasFormulados : Bool) : Bool :=
  contieneSieteRequisitos && soloHechosYPersonasFormulados

/-- Art. 604: nulidad por indefensión o influencia, prohibición de prueba de oficio y exclusión de prueba ilícita. -/
def evaluarAudienciaPreparatoriaArt604
    (vicioInfluyeODaIndefension esPruebaOficioJuzgador pruebaViolaGarantiasOEsNotoria : Bool) :
    Bool × Bool × Bool :=
  (vicioInfluyeODaIndefension, !esPruebaOficioJuzgador, pruebaViolaGarantiasOEsNotoria)

/-- Art. 605: causales taxativas de auto de sobreseimiento. -/
def procedeSobreseimientoArt605
    (abstencionFiscalRatificada hechosNoDelitoOInsuficientes causaExclusionAntijuridicidad : Bool) : Bool :=
  abstencionFiscalRatificada || hechosNoDelitoOInsuficientes || causaExclusionAntijuridicidad

/-- Art. 606: calificación de temeridad y malicia en auto de sobreseimiento. -/
def efectoCalificacionSobreseimientoArt606 (temeraria maliciosa : Bool) : SancionSobreseimientoArt606 :=
  match temeraria, maliciosa with
  | false, false => .ninguna
  | true, false => .temeridadCostasYReparacion
  | false, true => .maliciaHabilitaAccionPenal
  | true, true => .temeridadYMalicia

/-- Art. 607: revocación de medidas, libertad inmediata y prohibición de nueva investigación salvo revocatoria. -/
def permiteNuevaInvestigacionTrasSobreseimientoArt607 (autoSobreseimientoRevocado : Bool) : Bool :=
  autoSobreseimientoRevocado

/-- Art. 608: requisitos del auto de llamamiento a juicio y carácter no irrevocable de sus declaraciones. -/
def esLlamamientoAJuicioValidoArt608 (incluyeIdentificacionHechosNormasMedidas enviaActaYAnticipos : Bool) : Bool :=
  incluyeIdentificacionHechosNormasMedidas && enviaActaYAnticipos

/-- Art. 610: presencia obligatoria en juicio con salvedad constitucional de juzgamiento en ausencia. -/
def cumplePresenciaJuicioArt610 (procesadoPresente defensorPresente delitoPermiteJuzgamientoAusenciaConstitucional : Bool) :
    Bool :=
  defensorPresente && (procesadoPresente || delitoPermiteJuzgamientoAusenciaConstitucional)

/-- Art. 611: responsabilidad de los sujetos procesales en llevar a sus testigos y peritos tras notificación. -/
def responsableComparecenciaTestigoArt611 (notificacionJudicialRealizada : Bool) : Bool :=
  notificacionJudicialRealizada

/-- Art. 612: abandono de acusación particular por inasistencia y suspensión excepcional de juicio hasta 10 días. -/
def topeSuspensionJuicioDiasArt612 : Dias := ⟨10⟩

def evaluarAudienciaJuicioArt612 (acusadorParticularComparece testigoRelevanteAusente : Bool)
    (diasReanudacion : Dias) : Bool × Bool :=
  let acusacionActiva := acusadorParticularComparece
  let suspensionValida := !testigoRelevanteAusente || diasReanudacion.valor ≤ topeSuspensionJuicioDiasArt612.valor
  (acusacionActiva, suspensionValida)

/-- Art. 613: órgano disciplinario competente ante suspensión de audiencia imputable a funcionarios. -/
def organoSancionSuspensionArt613 (imputableAJuezOFiscal imputableAOtroServidor : Bool) :
    OrganoSancionSuspensionArt613 :=
  if imputableAJuezOFiscal then .consejoJudicatura
  else if imputableAOtroServidor then .autoridadAdministrativaRespectiva
  else .ninguno

/-- Art. 614: orden legal de alegatos de apertura en juicio oral. -/
def ordenAlegatosAperturaArt614 : List SujetoAlegatoOrdenArt614 :=
  [.fiscal, .victima, .defensa]

/-- Art. 615: prohibición de sustituir declaración personal por lectura salvo prueba anticipada. -/
def admiteSustitucionDeclaracionArt615 (esPruebaAnticipada : Bool) : Bool :=
  esPruebaAnticipada

/-- Art. 616: incorporación de documentos/objetos previa acreditación y pertinencia directa. -/
def esDocumentoIncorporableArt616 (relacionDirectaConJuzgamiento acreditadoOrigen : Bool) : Bool :=
  relacionDirectaConJuzgamiento && acreditadoOrigen

/-- Art. 616.1: validez de incorporación de prueba digital con perito y cadena de custodia. -/
def esPruebaDigitalValidaArt616_1 (formatoOriginal acreditadoPorPerito cadenaCustodiaIntegra : Bool) : Bool :=
  formatoOriginal && acreditadoPorPerito && cadenaCustodiaIntegra

/-- Art. 617: recepción de prueba nueva no anunciada oportunamente. -/
def admitePruebaNuevaArt617 (justificaDesconocimientoPrevio esRelevante : Bool) : Bool :=
  justificaDesconocimientoPrevio && esRelevante

/-- Art. 618: orden de alegatos finales y cierre obligatorio por la defensa tras réplica. -/
def ordenAlegatosFinalesArt618 (hayReplica : Bool) : List SujetoAlegatoOrdenArt614 :=
  if hayReplica then [.fiscal, .victima, .defensa, .defensa]
  else [.fiscal, .victima, .defensa]

/-- Art. 619: congruencia fáctica, libertad inmediata tras inocencia y medida de seguridad si excluye culpabilidad. -/
def evaluarDecisionJudicialArt619 (hechoEnAcusacion ratificaInocencia excluyeCulpabilidad : Bool) :
    Bool × Bool × Bool :=
  (hechoEnAcusacion, ratificaInocencia, excluyeCulpabilidad)

/-- Art. 620: precisión del tiempo de condena y cumplimiento de restricción de propiedad. -/
def determinaTiempoCondenaArt620 (precisaTiempoCondena determinaRestriccionPropiedadSiExiste : Bool) : Bool :=
  precisaTiempoCondena && determinaRestriccionPropiedadSiExiste

/-- Art. 621: plazo máximo de 10 días posteriores a la audiencia para notificar sentencia escrita. -/
def plazoNotificacionSentenciaDiasArt621 : Dias := ⟨10⟩

def sentenciaNotificadaEnPlazoArt621 (diasDesdeAudiencia : Dias) (incluyeMotivacionCompleta : Bool) : Bool :=
  incluyeMotivacionCompleta && diasDesdeAudiencia.valor ≤ plazoNotificacionSentenciaDiasArt621.valor

/-- Art. 622: verificación integral de los 11 requisitos formales de la sentencia escrita. -/
def minimoRequisitosSentenciaArt622 : Nat := 11

def esSentenciaEscritaCompletaArt622 (requisitosCumplidos : Nat) (tieneFirmasTribunal : Bool) : Bool :=
  tieneFirmasTribunal && requisitosCumplidos ≥ minimoRequisitosSentenciaArt622

/-- Art. 623: determinación precisa del tiempo de condena y restricción de propiedad (regla reiterada). -/
def determinaTiempoCondenaArt623 (precisaTiempoCondena determinaRestriccionPropiedadSiExiste : Bool) : Bool :=
  precisaTiempoCondena && determinaRestriccionPropiedadSiExiste

/-- Art. 624: ejecución tras ejecutoria; protección de mujer embarazada hasta 90 días posparto. -/
def diasProteccionPospartoArt624 : Dias := ⟨90⟩

def puedePrivarLibertadONotificarSentenciaArt624 (sentenciaEjecutoriada esEmbarazadaORecienParida : Bool)
    (diasPosparto : Dias) : Bool × Bool :=
  if esEmbarazadaORecienParida && diasPosparto.valor ≤ diasProteccionPospartoArt624.valor then
    (false, true)
  else
    (sentenciaEjecutoriada, false)

/-- Art. 625: voto concordante de al menos dos juzgadores para dictar sentencia. -/
def minimoVotosSentenciaArt625 : Nat := 2

def esSentenciaAprobadaPorVotosArt625 (votosConcordantes : Nat) : Bool :=
  votosConcordantes ≥ minimoVotosSentenciaArt625

/-- Art. 626: remisión de datos relevantes de otro delito presunto a la Fiscalía. -/
def remitirOtroDelitoAFiscalArt626 (datosRelevantesPresuntoOtroDelito : Bool) : Bool :=
  datosRelevantesPresuntoOtroDelito

/-- Art. 627: prohibición absoluta de calificaciones ofensivas contra procesado o víctima. -/
def permiteCalificacionOfensivaArt627 : Bool :=
  false

/-- Art. 628: prelación monetaria de reparación integral y abstención si ya fue reparada constitucionalmente. -/
def evaluarReparacionIntegralSentenciaArt628 (reparadaEnAccionConstitucional : Bool) : Bool × Bool :=
  (!reparadaEnAccionConstitucional, true)

/-- Art. 629: inclusión en costas procesales de gastos judiciales y honorarios externos. -/
def incluyeEnCostasArt629 (esGastoJudicialOExternoNoSistema : Bool) : Bool :=
  esGastoJudicialOExternoNoSistema

/-- Art. 630: suspensión condicional de la pena (hasta 72h, pena ≤ 5 años, exclusiones taxativas). -/
def plazoPeticionSuspensionHorasArt630 : Horas := ⟨72⟩
def topePenaSuspensionAniosArt630 : Anios := ⟨5⟩

def procedeSuspensionCondicionalPenaArt630
    (horasDesdeDecisionOral : Horas) (penaPrevistaTipo : Anios)
    (delitoExcluido otraSentenciaOProcesoOSalidaPrevia antecedentesFavorable : Bool) : Bool :=
  horasDesdeDecisionOral.valor ≤ plazoPeticionSuspensionHorasArt630.valor &&
  penaPrevistaTipo.valor ≤ topePenaSuspensionAniosArt630.valor &&
  !delitoExcluido &&
  !otraSentenciaOProcesoOSalidaPrevia &&
  antecedentesFavorable

/-- Art. 632: incumplimiento de condiciones ordena ejecución inmediata de la pena privativa. -/
def controlSuspensionCondicionalArt632 (incumpleCondicionOTransgredePlazo : Bool) : Bool :=
  incumpleCondicionOTransgredePlazo

/-- Art. 633: extinción de condena tras cumplir condiciones y plazos con resolución judicial. -/
def extingueCondenaSuspendidaArt633 (cumplioCondicionesYPlazos resolucionJuezPenitenciario : Bool) : Bool :=
  cumplioCondicionesYPlazos && resolucionJuezPenitenciario

/-- Art. 633.1: suspensión ipso iure por deportación (Art. 141.B LOMH) mientras no retorne en el plazo. -/
def suspensionDeportacionIpsoIureArt633_1 (deportadoPorGraveConmocion retornoAntesDelPlazo : Bool) : Bool :=
  deportadoPorGraveConmocion && !retornoAntesDelPlazo

/-- Art. 635: procedencia del procedimiento abreviado (pena máx ≤ 10 años, catálogo de excepciones). -/
def topePenaAbreviadoAniosArt635 : Anios := ⟨10⟩

def procedeProcedimientoAbreviadoArt635
    (penaMaxima : Anios)
    (esDelitoExcluido consentimientoExpresoLibre admisionHecho penaAcordadaNoSuperaFiscal : Bool) : Bool :=
  penaMaxima.valor ≤ topePenaAbreviadoAniosArt635.valor &&
  !esDelitoExcluido &&
  consentimientoExpresoLibre &&
  admisionHecho &&
  penaAcordadaNoSuperaFiscal

/-- Art. 636: rebaja en procedimiento abreviado de hasta un tercio de la pena mínima prevista (en meses). -/
def penaMinimaLegalAbreviadoMesesArt636 (penaMinimaTipoMeses : Meses) : Meses :=
  ⟨penaMinimaTipoMeses.valor - penaMinimaTipoMeses.valor / 3⟩

def esPenaAcordadaAbreviadoValidaArt636 (penaMinimaTipoMeses penaAcordadaMeses : Meses) : Bool :=
  penaAcordadaMeses.valor ≥ (penaMinimaLegalAbreviadoMesesArt636 penaMinimaTipoMeses).valor &&
  penaAcordadaMeses.valor ≤ penaMinimaTipoMeses.valor

/-- Art. 637: convocatoria a audiencia abreviada dentro de 24 horas salvo adopción en misma audiencia. -/
def plazoConvocatoriaAbreviadoHorasArt637 : Horas := ⟨24⟩

def plazoConvocatoriaAbreviadoArt637 (solicitadoEnAudienciaPrevia : Bool) (horasConvocatoria : Horas) : Bool :=
  solicitadoEnAudienciaPrevia || horasConvocatoria.valor ≤ plazoConvocatoriaAbreviadoHorasArt637.valor

/-- Art. 639: rechazo del procedimiento abreviado remite a ordinario sin valor probatorio del acuerdo. -/
def efectoRechazoAbreviadoArt639 (vulneraDerechosOIncumpleRequisitos : Bool) : Bool × Bool :=
  (vulneraDerechosOIncumpleRequisitos, false)

/-- Art. 640: procedimiento directo (flagrancia ≤ 5 años o propiedad ≤ 30 SBU; 20 días; anuncio 3d; suspensión ≤ 15d). -/
def topePenaDirectoAniosArt640 : Anios := ⟨5⟩
def topePropiedadDirectoSBUArt640 : SBU := ⟨30⟩
def plazoAudienciaDirectoDiasArt640 : Dias := ⟨20⟩
def anticipacionPruebaDirectoDiasArt640 : Dias := ⟨3⟩
def topeSuspensionDirectoDiasArt640 : Dias := ⟨15⟩

def procedeProcedimientoDirectoArt640
    (calificadoFlagrante delitoExcluido esDelitoPropiedad : Bool)
    (penaMaxima : Anios) (montoPropiedad : SBU) : Bool :=
  calificadoFlagrante &&
  !delitoExcluido &&
  (penaMaxima.valor ≤ topePenaDirectoAniosArt640.valor ||
   (esDelitoPropiedad && montoPropiedad.cantidad ≤ topePropiedadDirectoSBUArt640.cantidad))

def plazosProcedimientoDirectoArt640
    (diasAudiencia diasAntesAnuncioPrueba diasSuspension : Dias)
    (esPruebaFundamentalInocenciaDesconocida : Bool) : Bool :=
  diasAudiencia.valor ≤ plazoAudienciaDirectoDiasArt640.valor &&
  (diasAntesAnuncioPrueba.valor ≥ anticipacionPruebaDirectoDiasArt640.valor || esPruebaFundamentalInocenciaDesconocida) &&
  diasSuspension.valor ≤ topeSuspensionDirectoDiasArt640.valor

/-- Art. 641: procedimiento expedito y prohibición de conciliación en violencia contra mujer/núcleo familiar. -/
def procedeConciliacionExpeditaArt641 (esViolenciaMujerONucleoFamiliar acuerdoPartes : Bool) : Bool :=
  !esViolenciaMujerONucleoFamiliar && acuerdoPartes

/-- Art. 642: procedimiento expedito contravencional (audiencia ≤ 10 días, anuncio 3d, detención ≤ 24h). -/
def plazoAudienciaExpeditoDiasArt642 : Dias := ⟨10⟩
def anticipacionPruebaExpeditoDiasArt642 : Dias := ⟨3⟩
def topeDetencionComparecenciaHorasArt642 : Horas := ⟨24⟩

def plazosExpeditoContravencionesArt642
    (esFlagrante : Bool) (diasAudiencia diasAntesAnuncio : Dias) (horasDetencion : Horas) : Bool :=
  diasAudiencia.valor ≤ plazoAudienciaExpeditoDiasArt642.valor &&
  (esFlagrante || diasAntesAnuncio.valor ≥ anticipacionPruebaExpeditoDiasArt642.valor) &&
  horasDetencion.valor ≤ topeDetencionComparecenciaHorasArt642.valor

/-- Art. 643: contravención de violencia (parte 24h, audiencia ≤ 10d, diferimiento ≤ 15d, detención ≤ 24h). -/
def plazoPartePolicialViolenciaHorasArt643 : Horas := ⟨24⟩
def plazoAudienciaViolenciaDiasArt643 : Dias := ⟨10⟩
def topeDiferimientoViolenciaDiasArt643 : Dias := ⟨15⟩
def topeDetencionViolenciaHorasArt643 : Horas := ⟨24⟩

def plazosViolenciaContravencionArt643
    (horasPartePolicial : Horas) (diasAudiencia : Dias)
    (solicitudConjuntaDiferimiento : Bool) (diasDiferimiento : Dias) (horasDetencion : Horas) : Bool :=
  horasPartePolicial.valor ≤ plazoPartePolicialViolenciaHorasArt643.valor &&
  diasAudiencia.valor ≤ plazoAudienciaViolenciaDiasArt643.valor &&
  (!solicitudConjuntaDiferimiento || diasDiferimiento.valor ≤ topeDiferimientoViolenciaDiasArt643.valor) &&
  horasDetencion.valor ≤ topeDetencionViolenciaHorasArt643.valor

/-- Art. 644: contravenciones de tránsito (3 días impugnación, 10 días pago, apelación solo si privativa). -/
def terminoImpugnacionBoletaDiasArt644 : Dias := ⟨3⟩
def plazoPagoBoletaAceptadaDiasArt644 : Dias := ⟨10⟩

def evaluarContravencionTransitoExpeditaArt644
    (diasDesdeCitacion diasDesdeEmision : Dias) (penaEsPrivativaLibertad : Bool) : Bool × Bool × Bool :=
  let impugnacionEnTermino := diasDesdeCitacion.valor ≤ terminoImpugnacionBoletaDiasArt644.valor
  let pagoEnPlazo := diasDesdeEmision.valor ≤ plazoPagoBoletaAceptadaDiasArt644.valor
  let apelable := penaEsPrivativaLibertad
  (impugnacionEnTermino, pagoEnPlazo, apelable)

/-- Art. 645: contravención flagrante de tránsito con pena privativa: juez de turno dentro de 24 horas. -/
def plazoPuestaOrdenJuezTransitoHorasArt645 : Horas := ⟨24⟩

def plazoPresentacionTransitoFlagranteArt645 (esPrivativaLibertad : Bool) (horasDesdeDetencion : Horas) : Bool :=
  !esPrivativaLibertad || horasDesdeDetencion.valor ≤ plazoPuestaOrdenJuezTransitoHorasArt645.valor

/-- Art. 646: competencia ejecutiva en tránsito no privativo (GAD o Comisión de Tránsito del Ecuador). -/
def competenteEjecucionTransitoNoPrivativaArt646 (esPrivativaLibertad gadAsumioCompetencia : Bool) :
    OrganoEjecucionTransitoArt646 :=
  if esPrivativaLibertad then .juezPenalPrivativaLibertad
  else if gadAsumioCompetencia then .gadRegionalMunicipalMetropolitano
  else .comisionTransitoEcuador

/-- Art. 647: ejercicio privado (querella escrita, sin cautelares; acción popular en fauna urbana). -/
def esQuerellaAdmisibleArt647 (cumpleRequisitosEscrito reconocidaPersonalmente esFaunaUrbana solicitaCautelar : Bool) :
    Bool × Bool :=
  let admitida := cumpleRequisitosEscrito && (reconocidaPersonalmente || esFaunaUrbana)
  let cautelarPermitida := !solicitaCautelar
  (admitida, cautelarPermitida)

/-- Art. 648: contestación de querella en 10 días y término probatorio de 6 días. -/
def plazoContestacionQuerellaDiasArt648 : Dias := ⟨10⟩
def plazoPruebaQuerellaDiasArt648 : Dias := ⟨6⟩

def plazosQuerellaArt648 (diasContestacion diasPrueba : Dias) : Bool :=
  diasContestacion.valor ≤ plazoContestacionQuerellaDiasArt648.valor &&
  diasPrueba.valor ≤ plazoPruebaQuerellaDiasArt648.valor

/-- Art. 650: deserción de oficio de la querella por inasistencia injustificada a audiencia. -/
def declararDesercionQuerellaArt650 (inasistenciaInjustificadaQuerellante : Bool) : Bool :=
  inasistenciaInjustificadaQuerellante

/-- Art. 651: abandono de querella por falta de impulso durante 30 días a petición del querellado. -/
def plazoAbandonoQuerellaDiasArt651 : Dias := ⟨30⟩

def procedeAbandonoQuerellaArt651 (diasSinImpulso : Dias)
    (peticionQuerellado requiereVoluntadQuerellante : Bool) : Bool :=
  peticionQuerellado &&
  requiereVoluntadQuerellante &&
  diasSinImpulso.valor ≥ plazoAbandonoQuerellaDiasArt651.valor

/-- Art. 651.1: procedimiento unificado de violencia (deprecatorio 3d, convocatoria abreviado 3d, preparatoria 5d). -/
def terminoDeprecatorioViolenciaDiasArt651_1 : Dias := ⟨3⟩
def plazoConvocatoriaAbreviadoViolenciaDiasArt651_1 : Dias := ⟨3⟩
def plazoPreparatoriaViolenciaDiasArt651_1 : Dias := ⟨5⟩

def plazosProcedimientoUnificadoViolenciaArt651_1
    (diasDeprecatorio diasConvocatoriaAbreviado diasPreparatoria : Dias) : Bool :=
  diasDeprecatorio.valor ≤ terminoDeprecatorioViolenciaDiasArt651_1.valor &&
  diasConvocatoriaAbreviado.valor ≤ plazoConvocatoriaAbreviadoViolenciaDiasArt651_1.valor &&
  diasPreparatoria.valor ≤ plazoPreparatoriaViolenciaDiasArt651_1.valor

/-- Art. 651.2: medidas de protección inmediatas para víctimas y NNA en situación de violencia. -/
def aplicarMedidasProteccionArt651_2 (peticionConocida existenNNA : Bool) : Bool × Bool :=
  (peticionConocida, peticionConocida && existenNNA)

/-- Art. 651.3: suspensión de sustanciación en violencia (lesión ≤ 30 días o psicológica ≤ 1 año). -/
def topeIncapacidadSuspensionViolenciaDiasArt651_3 : Dias := ⟨30⟩
def topePenaPsicologicaSuspensionAniosArt651_3 : Anios := ⟨1⟩

def procedeSuspensionViolenciaArt651_3
    (peticionVictima autorizacionFiscal hastaPreparatoria sinOtraCausaOSalidaViolencia : Bool)
    (esViolenciaFisica : Bool) (diasIncapacidad : Dias)
    (esViolenciaPsicologica : Bool) (penaMaxima : Anios) : Bool :=
  let causalValida :=
    (esViolenciaFisica && diasIncapacidad.valor ≤ topeIncapacidadSuspensionViolenciaDiasArt651_3.valor) ||
    (esViolenciaPsicologica && penaMaxima.valor ≤ topePenaPsicologicaSuspensionAniosArt651_3.valor)
  peticionVictima && autorizacionFiscal && hastaPreparatoria && sinOtraCausaOSalidaViolencia && causalValida

/-- Art. 651.4: revocatoria por incumplimiento impide nueva concesión de la suspensión. -/
def revocarSuspensionViolenciaArt651_4 (incumpleCondicionesOPlazos : Bool) : Bool × Bool :=
  (incumpleCondicionesOPlazos, !incumpleCondicionesOPlazos)

/-- Art. 651.6: justicia restaurativa en ejecución (petición víctima, > 12 años autorización, no reduce pena). -/
def edadUmbralConsentimientoRestaurativoAniosArt651_6 : Anios := ⟨12⟩

def procedeJusticiaRestaurativaArt651_6
    (enEtapaEjecucion peticionVictima acuerdoAcusado ofensasMutuas : Bool)
    (edadVictima : Anios) (consentimientoLibre autorizacionRepresentante : Bool) : Bool × Bool :=
  let requisitoEdad :=
    if edadVictima.valor > edadUmbralConsentimientoRestaurativoAniosArt651_6.valor then
      consentimientoLibre && autorizacionRepresentante
    else true
  let procede := enEtapaEjecucion && peticionVictima && acuerdoAcusado && !ofensasMutuas && requisitoEdad
  (procede, false)

/-- Art. 653: procedencia taxativa del recurso de apelación. -/
def procedeApelacionArt653 (causal : CausalApelacionArt653) (sobreseimientoTuvoAcusacionFiscal : Bool) : Bool :=
  match causal with
  | .autoSobreseimientoConAcusacionFiscal => sobreseimientoTuvoAcusacionFiscal
  | _ => true

/-- Art. 655: confirmación automática del auto de sobreseimiento tras 60 días sin resolver la apelación. -/
def plazoConfirmacionSobreseimientoDiasArt655 : Dias := ⟨60⟩

def sobreseimientoConfirmadoPorPlazoArt655 (diasDesdeRecepcion : Dias) (salaResolvio : Bool) : Bool :=
  !salaResolvio && diasDesdeRecepcion.valor > plazoConfirmacionSobreseimientoDiasArt655.valor

/-- Art. 656: admisibilidad del recurso de casación (solo violación a la ley, sin revalorar prueba). -/
def esAdmisibleCasacionArt656 (alegaViolacionLey pideRevisionHechosORevalorarPrueba : Bool) : Bool :=
  alegaViolacionLey && !pideRevisionHechosORevalorarPrueba

/-- Art. 657: plazos del recurso de casación (5d interponer, 3d remitir, 3d convocar, 5d audiencia, 3d notificar). -/
def plazoInterposicionCasacionDiasArt657 : Dias := ⟨5⟩
def plazoRemisionCasacionDiasArt657 : Dias := ⟨3⟩
def plazoConvocatoriaCasacionDiasArt657 : Dias := ⟨3⟩
def plazoAudienciaCasacionDiasArt657 : Dias := ⟨5⟩
def plazoNotificacionCasacionDiasArt657 : Dias := ⟨3⟩

def plazosCasacionArt657 (diasInterposicion diasRemision diasConvocatoria diasAudiencia diasNotificacion : Dias) : Bool :=
  diasInterposicion.valor ≤ plazoInterposicionCasacionDiasArt657.valor &&
  diasRemision.valor ≤ plazoRemisionCasacionDiasArt657.valor &&
  diasConvocatoria.valor ≤ plazoConvocatoriaCasacionDiasArt657.valor &&
  diasAudiencia.valor ≤ plazoAudienciaCasacionDiasArt657.valor &&
  diasNotificacion.valor ≤ plazoNotificacionCasacionDiasArt657.valor

/-- Art. 658: recurso de revisión en cualquier tiempo tras ejecutoria con nueva prueba; no suspende pena. -/
def procedeRevisionArt658 (_causal : CausalRevisionArt658)
    (sentenciaCondenatoriaEjecutoriada aportaNuevaPrueba : Bool) : Bool × Bool :=
  (sentenciaCondenatoriaEjecutoriada && aportaNuevaPrueba, false)

/-- Art. 659: legitimación e inadmisibilidad por falta de nuevas pruebas o abandono por misma causa. -/
def legitimacionRevisionArt659 (causal : CausalRevisionArt658)
    (esCondenadoOFamiliarTrasFallecimiento tieneNuevasPruebas abandonoPrevioMismaCausa : Bool) : Bool :=
  tieneNuevasPruebas &&
  !abandonoPrevioMismaCausa &&
  match causal with
  | .existenciaPersonaCreidaMuerta => true
  | _ => esCondenadoOFamiliarTrasFallecimiento

/-- Art. 660: trámite de revisión (5 días señalamiento, 3 días notificación; nueva revisión si causa distinta). -/
def plazoSenalamientoRevisionDiasArt660 : Dias := ⟨5⟩
def plazoNotificacionRevisionDiasArt660 : Dias := ⟨3⟩

def plazosRevisionArt660 (diasSenalamiento diasNotificacion : Dias) (causaDiferenteTrasRechazo : Bool) : Bool × Bool :=
  let enPlazo := diasSenalamiento.valor ≤ plazoSenalamientoRevisionDiasArt660.valor &&
                 diasNotificacion.valor ≤ plazoNotificacionRevisionDiasArt660.valor
  (enPlazo, causaDiferenteTrasRechazo)

/-- Art. 661: recurso de hecho dentro de 3 días; si infundado, sanción CJ y suspensión de plazos. -/
def plazoRecursoHechoDiasArt661 : Dias := ⟨3⟩

def evaluarRecursoHechoArt661 (diasDesdeNegativa : Dias) (recursoOportunoYPrevisto aceptadoPorSuperior : Bool) :
    Bool × Bool × Bool :=
  let interpuestoEnPlazo := diasDesdeNegativa.valor ≤ plazoRecursoHechoDiasArt661.valor && recursoOportunoYPrevisto
  let sancionarJuez := interpuestoEnPlazo && aceptadoPorSuperior
  let sancionarAbogadoYSuspender := !aceptadoPorSuperior
  (interpuestoEnPlazo, sancionarJuez, sancionarAbogadoYSuspender)

/-- Art. 662: reglas MASC (consentimiento revocable; no admite culpabilidad ni agrava por incumplimiento). -/
def evaluarReglasMASCArt662 (consentimientoLibre consentimientoRetirado : Bool) : Bool × Bool :=
  (consentimientoLibre && !consentimientoRetirado, false)

/-- Art. 663: conciliación hasta antes de concluir instrucción (≤ 5 años, tránsito sin muerte/grave, propiedad ≤ 30 SBU). -/
def topePenaConciliacionAniosArt663 : Anios := ⟨5⟩
def topePropiedadConciliacionSBUArt663 : SBU := ⟨30⟩

def procedeConciliacionArt663
    (antesConclusionInstruccion delitoExcluido : Bool)
    (penaMaxima : Anios) (esTransitoSinMuerteNiIncapacidad : Bool)
    (esPropiedad : Bool) (montoPropiedad : SBU) : Bool :=
  antesConclusionInstruccion &&
  !delitoExcluido &&
  (penaMaxima.valor ≤ topePenaConciliacionAniosArt663.valor ||
   esTransitoSinMuerteNiIncapacidad ||
   (esPropiedad && montoPropiedad.cantidad ≤ topePropiedadConciliacionSBUArt663.cantidad))

/-- Art. 665: cumplimiento de conciliación en máximo 180 días improrrogables; revocatoria definitiva. -/
def plazoMaximoConciliacionDiasArt665 : Dias := ⟨180⟩

def evaluarCumplimientoConciliacionArt665 (diasPactados : Dias)
    (incumplido revocadaPreviamente : Bool) : Bool × Bool :=
  let plazoValido := diasPactados.valor ≤ plazoMaximoConciliacionDiasArt665.valor
  let puedeConcederse := !revocadaPreviamente && plazoValido
  let extinguible := puedeConcederse && !incumplido
  (puedeConcederse, extinguible)

/-- Art. 667: plazo de 5 días para objetar el cómputo de pena ante el juez de garantías penitenciarias. -/
def plazoObjecionComputoDiasArt667 : Dias := ⟨5⟩

def objecionComputoEnPlazoArt667 (diasDesdeNotificacion : Dias) : Bool :=
  diasDesdeNotificacion.valor ≤ plazoObjecionComputoDiasArt667.valor

/-- Art. 667.1: libertad inmediata al cumplir pena de sentencia recurrida salvo otra causa vigente. -/
def procedeExcarcelacionConRecursoPendienteArt667_1
    (cumplioPenaSentenciaRecurrida otraSentenciaApremioOMedidaVigente : Bool) : Bool :=
  cumplioPenaSentenciaRecurrida && !otraSentenciaApremioOMedidaVigente

/-- Art. 668: ubicación de PPL según prisión preventiva o sentencia condenatoria. -/
def tipoCentroUbicacionPPLArt668 (tieneSentenciaCondenatoria : Bool) : TipoCentroPPLArt668 :=
  if tieneSentenciaCondenatoria then .centroRehabilitacionSocial
  else .centroPrivacionProvisional

/-- Art. 668.1: traslados administrativos únicamente dentro del Sistema Nacional de Rehabilitación Social. -/
def esTrasladoValidoArt668_1 (destinoEnSNRS : Bool) : Bool :=
  destinoEnSNRS

/-- Art. 668.2: impugnación de traslado en término de 10 días y por las 3 causales legales (lactancia 12 meses). -/
def terminoImpugnacionTrasladoDiasArt668_2 : Dias := ⟨10⟩
def topeLactanciaTrasladoMesesArt668_2 : Meses := ⟨12⟩

def procedeImpugnacionTrasladoArt668_2
    (esProcesado : Bool) (diasDesdeEjecucion : Dias)
    (causal : CausalImpugnacionTrasladoArt668_2) (mesesDesdeNacimiento : Meses)
    (centroSinCondicionesOAtencion : Bool) : Bool :=
  if diasDesdeEjecucion.valor > terminoImpugnacionTrasladoDiasArt668_2.valor then false
  else match causal with
  | .embarazoPuerperioOLactancia =>
      mesesDesdeNacimiento.valor ≤ topeLactanciaTrasladoMesesArt668_2.valor && centroSinCondicionesOAtencion
  | .enfermedadCatastroficaRaraOHuerfana => true
  | .tratamientoPsiquiatricoSinAtencionCentro => centroSinCondicionesOAtencion
  | .acercamientoFamiliar => !esProcesado

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque07 (97/97 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-577", categoria := .regla_determinista, resumen := "Asignación de número único de expediente idéntico en todas las instancias judiciales.", funcionesAsociadas := ["mantieneNumeroExpedienteArt577"] }
  , { unidadId := "art-578", categoria := .definicion, resumen := "Definición del expediente físico y electrónico y administración en base en línea del CJ.", funcionesAsociadas := ["esExpedienteValidoArt578"] }
  , { unidadId := "art-579", categoria := .regla_determinista, resumen := "Reglas del registro electrónico y custodia sucesiva por fiscal, unidad judicial y archivo.", funcionesAsociadas := ["CustodioRegistroArt579", "custodioExpedienteArt579"] }
  , { unidadId := "art-580", categoria := .definicion, resumen := "Finalidad de la fase de investigación previa para reunir elementos de cargo y descargo.", funcionesAsociadas := [] }
  , { unidadId := "art-581-1", categoria := .regla_determinista, resumen := "Investigación tras informe CGE en delitos contra administración pública sin requisito de procedibilidad.", funcionesAsociadas := ["informeCGERequisitoProcedibilidadArt581_1"] }
  , { unidadId := "art-582", categoria := .regla_determinista, resumen := "Recepción de versiones sin juramento y comparecencia con fuerza pública tras 2da notificación.", funcionesAsociadas := ["ordenarComparecenciaFuerzaPublicaArt582"] }
  , { unidadId := "art-583", categoria := .regla_determinista, resumen := "Actos urgentes con autorización judicial solicitada y otorgada por cualquier medio idóneo.", funcionesAsociadas := ["procedeActoUrgenteArt583"] }
  , { unidadId := "art-584", categoria := .regla_derrotable, resumen := "Reserva de investigación previa salvo acceso inmediato de víctima, investigado y abogados.", funcionesAsociadas := ["esActuacionReservadaArt584"] }
  , { unidadId := "art-585", categoria := .regla_derrotable, resumen := "Plazos de investigación previa (1 año <= 5 años, 2 años > 5 años; sin cierre en desaparición).", funcionesAsociadas := ["PlazoInvestigacionPreviaArt585", "plazoInvestigacionPreviaArt585"] }
  , { unidadId := "art-586", categoria := .regla_determinista, resumen := "Solicitud de archivo fiscal dentro de 10 días de vencido el plazo o por causales legales.", funcionesAsociadas := ["procedeArchivoInvestigacionArt586"] }
  , { unidadId := "art-587", categoria := .regla_determinista, resumen := "Trámite de archivo fiscal (3 días traslado, consulta superior, resolución no impugnable).", funcionesAsociadas := ["DecisionArchivoArt587", "resolverArchivoFiscalArt587"] }
  , { unidadId := "art-588", categoria := .regla_determinista, resumen := "Reconocimiento psiquiátrico inmediato ante síntomas de trastorno mental.", funcionesAsociadas := ["requierePeritajePsiquiatricoArt588"] }
  , { unidadId := "art-589", categoria := .definicion, resumen := "Etapas del procedimiento ordinario: instrucción, evaluación/preparatoria de juicio y juicio.", funcionesAsociadas := ["EtapaProcedimientoOrdinarioArt589"] }
  , { unidadId := "art-590", categoria := .definicion, resumen := "Finalidad de la etapa de instrucción fiscal.", funcionesAsociadas := [] }
  , { unidadId := "art-591", categoria := .regla_determinista, resumen := "Inicio de la etapa de instrucción en audiencia de formulación de cargos.", funcionesAsociadas := ["iniciaEtapaInstruccionArt591"] }
  , { unidadId := "art-593", categoria := .regla_determinista, resumen := "Vinculación a la instrucción (audiencia <= 5 días) con ampliación de 30 días improrrogables.", funcionesAsociadas := ["calcularAmpliacionVinculacionArt593"] }
  , { unidadId := "art-594", categoria := .regla_derrotable, resumen := "Sustanciación de instrucción (señalamiento 24 horas y audiencia en 5 días salvo flagrancia).", funcionesAsociadas := ["plazosAudienciaFormulacionCargosArt594"] }
  , { unidadId := "art-595", categoria := .regla_determinista, resumen := "Contenido obligatorio de la formulación de cargos.", funcionesAsociadas := ["esFormulacionCargosValidaArt595"] }
  , { unidadId := "art-596", categoria := .regla_determinista, resumen := "Reformulación de cargos por única vez con incremento de 30 días improrrogables.", funcionesAsociadas := ["procedeReformulacionCargosArt596"] }
  , { unidadId := "art-597", categoria := .regla_derrotable, resumen := "Libertad probatoria en instrucción con restricciones legales y orden judicial cuando proceda.", funcionesAsociadas := ["puedeObtenerElementoConviccionArt597"] }
  , { unidadId := "art-598", categoria := .regla_determinista, resumen := "Facultad de los sujetos procesales para solicitar pericias en la instrucción.", funcionesAsociadas := ["procedeSolicitudPericiaArt598"] }
  , { unidadId := "art-599", categoria := .regla_derrotable, resumen := "Causales de conclusión de la instrucción (plazo, decisión fiscal sin pendientes o judicial).", funcionesAsociadas := ["puedeConcluirInstruccionArt599"] }
  , { unidadId := "art-600", categoria := .regla_determinista, resumen := "Dictamen fiscal, preparatoria (5/15 días), consulta superior > 15 años (30 días) y sobreseimiento (3/10 días).", funcionesAsociadas := ["plazosAudienciaPreparatoriaArt600", "evaluarConsultaAbstencionArt600"] }
  , { unidadId := "art-601", categoria := .definicion, resumen := "Finalidad de la etapa de evaluación y preparatoria de juicio.", funcionesAsociadas := [] }
  , { unidadId := "art-602", categoria := .regla_determinista, resumen := "Reglas de señalamiento (5 días) y realización (15 días) de audiencia preparatoria y aviso al CJ.", funcionesAsociadas := ["evaluarTramitePreparatoriaArt602"] }
  , { unidadId := "art-603", categoria := .regla_determinista, resumen := "Contenido de la acusación fiscal y congruencia con la formulación de cargos.", funcionesAsociadas := ["esAcusacionFiscalValidaArt603"] }
  , { unidadId := "art-604", categoria := .regla_mixta, resumen := "Sustanciación de audiencia preparatoria: nulidad, prohibición prueba de oficio y exclusión ilícita.", funcionesAsociadas := ["evaluarAudienciaPreparatoriaArt604"] }
  , { unidadId := "art-605", categoria := .regla_determinista, resumen := "Causales taxativas del auto de sobreseimiento.", funcionesAsociadas := ["procedeSobreseimientoArt605"] }
  , { unidadId := "art-606", categoria := .regla_determinista, resumen := "Calificación motivada de temeridad o malicia de denuncia o acusación particular.", funcionesAsociadas := ["SancionSobreseimientoArt606", "efectoCalificacionSobreseimientoArt606"] }
  , { unidadId := "art-607", categoria := .regla_derrotable, resumen := "Efectos del sobreseimiento y prohibición de nueva investigación salvo revocatoria del auto.", funcionesAsociadas := ["permiteNuevaInvestigacionTrasSobreseimientoArt607"] }
  , { unidadId := "art-608", categoria := .regla_determinista, resumen := "Contenido de la resolución motivada de llamamiento a juicio.", funcionesAsociadas := ["esLlamamientoAJuicioValidoArt608"] }
  , { unidadId := "art-609", categoria := .definicion, resumen := "Definición del juicio como etapa principal sustentada en la acusación fiscal.", funcionesAsociadas := [] }
  , { unidadId := "art-610", categoria := .regla_derrotable, resumen := "Principios del juicio oral y presencia obligatoria con salvedad constitucional de ausencia.", funcionesAsociadas := ["cumplePresenciaJuicioArt610"] }
  , { unidadId := "art-611", categoria := .regla_determinista, resumen := "Notificación judicial y carga de partes de hacer comparecer a testigos y peritos.", funcionesAsociadas := ["responsableComparecenciaTestigoArt611"] }
  , { unidadId := "art-612", categoria := .regla_derrotable, resumen := "Instalación de juicio, abandono de acusación particular y suspensión excepcional <= 10 días.", funcionesAsociadas := ["evaluarAudienciaJuicioArt612"] }
  , { unidadId := "art-613", categoria := .regla_determinista, resumen := "Régimen disciplinario por suspensión de audiencia imputable a jueces, fiscales o servidores.", funcionesAsociadas := ["OrganoSancionSuspensionArt613", "organoSancionSuspensionArt613"] }
  , { unidadId := "art-614", categoria := .regla_determinista, resumen := "Orden de alegatos de apertura en audiencia de juicio oral.", funcionesAsociadas := ["ordenAlegatosAperturaArt614"] }
  , { unidadId := "art-615", categoria := .regla_derrotable, resumen := "Reglas de práctica probatoria e imposibilidad de sustituir declaración salvo prueba anticipada.", funcionesAsociadas := ["admiteSustitucionDeclaracionArt615"] }
  , { unidadId := "art-616", categoria := .regla_determinista, resumen := "Incorporación de documentos u objetos previa acreditación y relación directa.", funcionesAsociadas := ["esDocumentoIncorporableArt616"] }
  , { unidadId := "art-616-1", categoria := .regla_determinista, resumen := "Incorporación de prueba digital en formato original con perito y cadena de custodia.", funcionesAsociadas := ["esPruebaDigitalValidaArt616_1"] }
  , { unidadId := "art-617", categoria := .regla_determinista, resumen := "Admisión excepcional de prueba nueva por desconocimiento previo justificado y relevancia.", funcionesAsociadas := ["admitePruebaNuevaArt617"] }
  , { unidadId := "art-618", categoria := .regla_mixta, resumen := "Orden de alegatos finales con cierre obligatorio de la defensa y delimitación de tiempo.", funcionesAsociadas := ["ordenAlegatosFinalesArt618"] }
  , { unidadId := "art-619", categoria := .regla_determinista, resumen := "Contenido de la decisión judicial, libertad inmediata por inocencia y medida de seguridad.", funcionesAsociadas := ["evaluarDecisionJudicialArt619"] }
  , { unidadId := "art-620", categoria := .regla_determinista, resumen := "Precisión del tiempo de condena y cumplimiento de restricción de derechos de propiedad.", funcionesAsociadas := ["determinaTiempoCondenaArt620"] }
  , { unidadId := "art-621", categoria := .regla_determinista, resumen := "Reducción a escrito, motivación completa y notificación de sentencia dentro de 10 días.", funcionesAsociadas := ["sentenciaNotificadaEnPlazoArt621"] }
  , { unidadId := "art-622", categoria := .regla_determinista, resumen := "Once requisitos obligatorios de la sentencia escrita.", funcionesAsociadas := ["esSentenciaEscritaCompletaArt622"] }
  , { unidadId := "art-623", categoria := .regla_determinista, resumen := "Determinación precisa del tiempo de condena y restricción de derechos de propiedad.", funcionesAsociadas := ["determinaTiempoCondenaArt623"] }
  , { unidadId := "art-624", categoria := .regla_determinista, resumen := "Cumplimiento tras ejecutoria y protección de mujer embarazada hasta 90 días posparto.", funcionesAsociadas := ["puedePrivarLibertadONotificarSentenciaArt624"] }
  , { unidadId := "art-625", categoria := .regla_determinista, resumen := "Exigencia de voto concordante de al menos dos juzgadores para dictar sentencia.", funcionesAsociadas := ["esSentenciaAprobadaPorVotosArt625"] }
  , { unidadId := "art-626", categoria := .regla_determinista, resumen := "Remisión de datos a Fiscalía cuando en juicio surjan indicios de otro delito.", funcionesAsociadas := ["remitirOtroDelitoAFiscalArt626"] }
  , { unidadId := "art-627", categoria := .regla_determinista, resumen := "Prohibición al tribunal de emitir calificaciones ofensivas sobre procesado o víctima.", funcionesAsociadas := ["permiteCalificacionOfensivaArt627"] }
  , { unidadId := "art-628", categoria := .regla_derrotable, resumen := "Reparación integral en sentencia condenatoria con prelación monetaria y abstención si ya hubo vía constitucional.", funcionesAsociadas := ["evaluarReparacionIntegralSentenciaArt628"] }
  , { unidadId := "art-629", categoria := .definicion, resumen := "Definición de costas procesales (gastos judiciales y honorarios externos).", funcionesAsociadas := ["incluyeEnCostasArt629"] }
  , { unidadId := "art-630", categoria := .regla_mixta, resumen := "Suspensión condicional de la pena (hasta 72h, tipo <= 5 años, exclusiones y condiciones personales).", funcionesAsociadas := ["procedeSuspensionCondicionalPenaArt630"] }
  , { unidadId := "art-631", categoria := .definicion, resumen := "Catálogo de diez condiciones durante el período de suspensión condicional de la pena.", funcionesAsociadas := ["CondicionSuspensionPenaArt631"] }
  , { unidadId := "art-632", categoria := .regla_determinista, resumen := "Control penitenciario y ejecución inmediata de la pena ante incumplimiento de condiciones.", funcionesAsociadas := ["controlSuspensionCondicionalArt632"] }
  , { unidadId := "art-633", categoria := .regla_determinista, resumen := "Extinción de condena tras cumplir condiciones y plazos previa resolución judicial.", funcionesAsociadas := ["extingueCondenaSuspendidaArt633"] }
  , { unidadId := "art-633-1", categoria := .regla_determinista, resumen := "Suspensión ipso iure por deportación (Art. 141.B LOMH) bajo condición de no retorno.", funcionesAsociadas := ["suspensionDeportacionIpsoIureArt633_1"] }
  , { unidadId := "art-634", categoria := .definicion, resumen := "Enumeración de los cinco procedimientos especiales del COIP.", funcionesAsociadas := ["ProcedimientoEspecialArt634"] }
  , { unidadId := "art-635", categoria := .regla_derrotable, resumen := "Procedimiento abreviado en infracciones <= 10 años con exclusiones taxativas y consentimiento.", funcionesAsociadas := ["procedeProcedimientoAbreviadoArt635"] }
  , { unidadId := "art-636", categoria := .regla_determinista, resumen := "Negociación y rebaja en procedimiento abreviado de hasta 1/3 de la pena mínima legal.", funcionesAsociadas := ["penaMinimaLegalAbreviadoMesesArt636", "esPenaAcordadaAbreviadoValidaArt636"] }
  , { unidadId := "art-637", categoria := .regla_derrotable, resumen := "Convocatoria a audiencia abreviada dentro de 24 horas salvo adopción en misma audiencia.", funcionesAsociadas := ["plazoConvocatoriaAbreviadoArt637"] }
  , { unidadId := "art-639", categoria := .regla_determinista, resumen := "Rechazo del acuerdo abreviado remite a vía ordinaria sin eficacia probatoria del acuerdo.", funcionesAsociadas := ["efectoRechazoAbreviadoArt639"] }
  , { unidadId := "art-640", categoria := .regla_derrotable, resumen := "Procedimiento directo (flagrantes <= 5 años o propiedad <= 30 SBU; 20 días; 3d prueba; 15d suspensión).", funcionesAsociadas := ["procedeProcedimientoDirectoArt640", "plazosProcedimientoDirectoArt640"] }
  , { unidadId := "art-641", categoria := .regla_derrotable, resumen := "Procedimiento expedito y prohibición de conciliación en violencia contra mujer o núcleo familiar.", funcionesAsociadas := ["procedeConciliacionExpeditaArt641"] }
  , { unidadId := "art-642", categoria := .regla_derrotable, resumen := "Procedimiento expedito contravencional (audiencia <= 10d, anuncio 3d salvo flagrancia, detención <= 24h).", funcionesAsociadas := ["plazosExpeditoContravencionesArt642"] }
  , { unidadId := "art-643", categoria := .regla_derrotable, resumen := "Procedimiento expedito en contravención de violencia (parte 24h, audiencia <= 10d, diferimiento <= 15d, detención <= 24h).", funcionesAsociadas := ["plazosViolenciaContravencionArt643"] }
  , { unidadId := "art-644", categoria := .regla_determinista, resumen := "Contravenciones de tránsito: impugnación en 3 días, pago en 10 días, apelación solo si privativa.", funcionesAsociadas := ["evaluarContravencionTransitoExpeditaArt644"] }
  , { unidadId := "art-645", categoria := .regla_determinista, resumen := "Contravención flagrante de tránsito con pena privativa: juez de turno dentro de 24 horas.", funcionesAsociadas := ["plazoPresentacionTransitoFlagranteArt645"] }
  , { unidadId := "art-646", categoria := .regla_determinista, resumen := "Competencia de GAD y CTE en ejecución de sanciones de tránsito no privativas de libertad.", funcionesAsociadas := ["OrganoEjecucionTransitoArt646", "competenteEjecucionTransitoNoPrivativaArt646"] }
  , { unidadId := "art-647", categoria := .regla_determinista, resumen := "Ejercicio privado de acción penal: querella escrita sin cautelares y acción popular en fauna urbana.", funcionesAsociadas := ["esQuerellaAdmisibleArt647"] }
  , { unidadId := "art-648", categoria := .regla_determinista, resumen := "Plazo de 10 días para contestar querella y 6 días para prueba documental, pericial y testimonial.", funcionesAsociadas := ["plazosQuerellaArt648"] }
  , { unidadId := "art-650", categoria := .regla_determinista, resumen := "Deserción de oficio de la querella por inasistencia injustificada del querellante.", funcionesAsociadas := ["declararDesercionQuerellaArt650"] }
  , { unidadId := "art-651", categoria := .regla_derrotable, resumen := "Abandono de querella por falta de impulso durante 30 días a petición del querellado.", funcionesAsociadas := ["procedeAbandonoQuerellaArt651"] }
  , { unidadId := "art-651-1", categoria := .regla_determinista, resumen := "Procedimiento unificado de violencia (deprecatorio 3 días, abreviado 3 días, preparatoria 5 días).", funcionesAsociadas := ["plazosProcedimientoUnificadoViolenciaArt651_1"] }
  , { unidadId := "art-651-2", categoria := .regla_determinista, resumen := "Reglas para otorgar medidas de protección inmediatas a víctimas y NNA.", funcionesAsociadas := ["aplicarMedidasProteccionArt651_2"] }
  , { unidadId := "art-651-3", categoria := .regla_determinista, resumen := "Suspensión de sustanciación en violencia (lesión <= 30 días o psicológica <= 1 año) sin reincidencia.", funcionesAsociadas := ["procedeSuspensionViolenciaArt651_3"] }
  , { unidadId := "art-651-4", categoria := .regla_determinista, resumen := "Revocatoria de suspensión condicional de violencia por incumplimiento sin nueva concesión.", funcionesAsociadas := ["revocarSuspensionViolenciaArt651_4"] }
  , { unidadId := "art-651-5", categoria := .definicion, resumen := "Formas obligatorias de reparación integral en delitos de violencia.", funcionesAsociadas := ["FormaReparacionViolenciaArt651_5"] }
  , { unidadId := "art-651-6", categoria := .regla_derrotable, resumen := "Justicia restaurativa en ejecución (petición víctima, autorización si > 12 años, no reduce pena).", funcionesAsociadas := ["procedeJusticiaRestaurativaArt651_6"] }
  , { unidadId := "art-653", categoria := .regla_determinista, resumen := "Casos taxativos de procedencia del recurso de apelación.", funcionesAsociadas := ["CausalApelacionArt653", "procedeApelacionArt653"] }
  , { unidadId := "art-655", categoria := .regla_determinista, resumen := "Confirmación automática de sobreseimiento si Sala no resuelve apelación en 60 días.", funcionesAsociadas := ["sobreseimientoConfirmadoPorPlazoArt655"] }
  , { unidadId := "art-656", categoria := .regla_determinista, resumen := "Procedencia del recurso de casación ante CNJ por violación de ley sin revalorar prueba.", funcionesAsociadas := ["esAdmisibleCasacionArt656"] }
  , { unidadId := "art-657", categoria := .regla_determinista, resumen := "Plazos del trámite de casación (5d interponer, 3d remitir, 3d convocar, 5d audiencia, 3d notificar).", funcionesAsociadas := ["plazosCasacionArt657"] }
  , { unidadId := "art-658", categoria := .regla_determinista, resumen := "Recurso de revisión en cualquier tiempo tras ejecutoria por 3 causales sin suspender pena.", funcionesAsociadas := ["CausalRevisionArt658", "procedeRevisionArt658"] }
  , { unidadId := "art-659", categoria := .regla_determinista, resumen := "Legitimación e inadmisibilidad en recurso de revisión por falta de nueva prueba o abandono.", funcionesAsociadas := ["legitimacionRevisionArt659"] }
  , { unidadId := "art-660", categoria := .regla_determinista, resumen := "Trámite de revisión (5 días señalamiento, 3 días notificación; admisibilidad por causa diferente).", funcionesAsociadas := ["plazosRevisionArt660"] }
  , { unidadId := "art-661", categoria := .regla_determinista, resumen := "Recurso de hecho dentro de 3 días y consecuencias disciplinarias o de suspensión de plazos.", funcionesAsociadas := ["evaluarRecursoHechoArt661"] }
  , { unidadId := "art-662", categoria := .regla_determinista, resumen := "Reglas de mecanismos alternativos (consentimiento revocable sin admisión de culpa ni agravación).", funcionesAsociadas := ["evaluarReglasMASCArt662"] }
  , { unidadId := "art-663", categoria := .regla_derrotable, resumen := "Conciliación hasta fin de instrucción (<= 5 años, tránsito sin muerte/grave, propiedad <= 30 SBU).", funcionesAsociadas := ["procedeConciliacionArt663"] }
  , { unidadId := "art-665", categoria := .regla_determinista, resumen := "Sustanciación de conciliación con plazo máximo improrrogable de 180 días y revocatoria definitiva.", funcionesAsociadas := ["evaluarCumplimientoConciliacionArt665"] }
  , { unidadId := "art-666", categoria := .no_operativa, resumen := "Disposición orgánica sobre juzgados de garantías penitenciarias y Organismo Técnico del SNRS.", funcionesAsociadas := [] }
  , { unidadId := "art-667", categoria := .regla_determinista, resumen := "Cómputo de pena y plazo de 5 días para objeción desde la notificación.", funcionesAsociadas := ["objecionComputoEnPlazoArt667"] }
  , { unidadId := "art-667-1", categoria := .regla_derrotable, resumen := "Excarcelación al cumplir pena de sentencia recurrida salvo otra sentencia, apremio o medida vigente.", funcionesAsociadas := ["procedeExcarcelacionConRecursoPendienteArt667_1"] }
  , { unidadId := "art-668", categoria := .regla_derrotable, resumen := "Ubicación de PPL en centro provisional o de rehabilitación social y traslados por seguridad/hacinamiento.", funcionesAsociadas := ["TipoCentroPPLArt668", "tipoCentroUbicacionPPLArt668"] }
  , { unidadId := "art-668-1", categoria := .regla_determinista, resumen := "Naturaleza administrativa del traslado exclusivamente hacia centros del SNRS.", funcionesAsociadas := ["esTrasladoValidoArt668_1"] }
  , { unidadId := "art-668-2", categoria := .regla_derrotable, resumen := "Revisión judicial de traslado en término de 10 días por 3 causales (lactancia hasta 12 meses).", funcionesAsociadas := ["CausalImpugnacionTrasladoArt668_2", "procedeImpugnacionTrasladoArt668_2"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coip_b7_desaparicion_no_cierra_investigacion_art585 :
    ∀ (p : Anios),
      plazoInvestigacionPreviaArt585 true p = .sinCierreHastaAparicionOElementos := by
  intro p
  rfl

theorem thm_coip_b7_mujer_embarazada_protegida_90_dias_posparto_art624 :
    ∀ (ej : Bool) (d : Dias),
      d.valor ≤ 90 →
      puedePrivarLibertadONotificarSentenciaArt624 ej true d = (false, true) := by
  intro ej d hd
  unfold puedePrivarLibertadONotificarSentenciaArt624 diasProteccionPospartoArt624
  have hdec : decide (d.valor ≤ 90) = true := decide_eq_true hd
  simp [hdec]

theorem thm_coip_b7_violencia_familiar_excluye_conciliacion_expedita_art641 :
    ∀ (acuerdo : Bool),
      procedeConciliacionExpeditaArt641 true acuerdo = false := by
  intro acuerdo
  rfl

theorem thm_coip_b7_suspension_condicional_exige_pena_hasta_5_anios_art630 :
    ∀ (h : Horas) (p : Anios) (excl otra ant : Bool),
      p.valor > 5 →
      procedeSuspensionCondicionalPenaArt630 h p excl otra ant = false := by
  intro h p excl otra ant hp
  unfold procedeSuspensionCondicionalPenaArt630 topePenaSuspensionAniosArt630
  have hle : ¬(p.valor ≤ 5) := by omega
  simp [hle]

theorem thm_coip_b7_abreviado_exige_pena_hasta_10_anios_art635 :
    ∀ (p : Anios) (excl cons adm nsup : Bool),
      p.valor > 10 →
      procedeProcedimientoAbreviadoArt635 p excl cons adm nsup = false := by
  intro p excl cons adm nsup hp
  unfold procedeProcedimientoAbreviadoArt635 topePenaAbreviadoAniosArt635
  have hle : ¬(p.valor ≤ 10) := by omega
  simp [hle]

theorem thm_coip_b7_rebaja_abreviado_nunca_excede_un_tercio_art636 :
    ∀ (m : Meses),
      (penaMinimaLegalAbreviadoMesesArt636 m).valor ≤ m.valor := by
  intro m
  unfold penaMinimaLegalAbreviadoMesesArt636
  exact Nat.sub_le m.valor (m.valor / 3)

theorem thm_coip_b7_sentencia_requiere_al_menos_dos_votos_art625 :
    ∀ (v : Nat),
      v < 2 → esSentenciaAprobadaPorVotosArt625 v = false := by
  intro v hv
  unfold esSentenciaAprobadaPorVotosArt625 minimoVotosSentenciaArt625
  have hnot : ¬(v ≥ 2) := by omega
  simp [hnot]

theorem thm_coip_b7_procesado_no_impugna_traslado_acercamiento_art668_2 :
    ∀ (d : Dias) (m : Meses) (sc : Bool),
      procedeImpugnacionTrasladoArt668_2 true d .acercamientoFamiliar m sc = false := by
  intro d m sc
  unfold procedeImpugnacionTrasladoArt668_2
  cases h : decide (d.valor > terminoImpugnacionTrasladoDiasArt668_2.valor) <;> simp_all

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    mantieneNumeroExpedienteArt577 true true = true ∧
    mantieneNumeroExpedienteArt577 false true = false ∧
    esExpedienteValidoArt578 true true = true ∧
    esExpedienteValidoArt578 true false = false ∧
    custodioExpedienteArt579 true false = .fiscal ∧
    custodioExpedienteArt579 false true = .archivoGeneralJuzgado ∧
    custodioExpedienteArt579 false false = .servidorJudicialUnidad ∧
    informeCGERequisitoProcedibilidadArt581_1 = false ∧
    ordenarComparecenciaFuerzaPublicaArt582 true 1 = false ∧
    ordenarComparecenciaFuerzaPublicaArt582 true 2 = true ∧
    ordenarComparecenciaFuerzaPublicaArt582 true 3 = true ∧
    procedeActoUrgenteArt583 true true = true ∧
    procedeActoUrgenteArt583 true false = false ∧
    esActuacionReservadaArt584 true = false ∧
    esActuacionReservadaArt584 false = true ∧
    plazoInvestigacionPreviaArt585 true ⟨10⟩ = .sinCierreHastaAparicionOElementos ∧
    plazoInvestigacionPreviaArt585 false ⟨4⟩ = .unAnio ∧
    plazoInvestigacionPreviaArt585 false ⟨5⟩ = .unAnio ∧
    plazoInvestigacionPreviaArt585 false ⟨6⟩ = .dosAnios ∧
    procedeArchivoInvestigacionArt586 true false false ⟨9⟩ = (true, ⟨10⟩) ∧
    procedeArchivoInvestigacionArt586 true false false ⟨10⟩ = (true, ⟨10⟩) ∧
    procedeArchivoInvestigacionArt586 true false false ⟨11⟩ = (false, ⟨10⟩) ∧
    resolverArchivoFiscalArt587 ⟨2⟩ true false = (.enTrasladoTresDias, false) ∧
    resolverArchivoFiscalArt587 ⟨3⟩ true false = (.enTrasladoTresDias, false) ∧
    resolverArchivoFiscalArt587 ⟨4⟩ true false = (.archivado, false) ∧
    resolverArchivoFiscalArt587 ⟨4⟩ true true = (.archivadoConCalificacionMaliciosaOTemeraria, false) ∧
    resolverArchivoFiscalArt587 ⟨4⟩ false false = (.consultaFiscalSuperior, false) ∧
    requierePeritajePsiquiatricoArt588 true = true ∧
    requierePeritajePsiquiatricoArt588 false = false := by
  decide

example :
    iniciaEtapaInstruccionArt591 true true = true ∧
    iniciaEtapaInstruccionArt591 true false = false ∧
    calcularAmpliacionVinculacionArt593 true ⟨4⟩ = (true, ⟨30⟩) ∧
    calcularAmpliacionVinculacionArt593 true ⟨5⟩ = (true, ⟨30⟩) ∧
    calcularAmpliacionVinculacionArt593 true ⟨6⟩ = (false, ⟨0⟩) ∧
    plazosAudienciaFormulacionCargosArt594 true ⟨48⟩ ⟨10⟩ = true ∧
    plazosAudienciaFormulacionCargosArt594 false ⟨23⟩ ⟨4⟩ = true ∧
    plazosAudienciaFormulacionCargosArt594 false ⟨24⟩ ⟨5⟩ = true ∧
    plazosAudienciaFormulacionCargosArt594 false ⟨25⟩ ⟨5⟩ = false ∧
    plazosAudienciaFormulacionCargosArt594 false ⟨24⟩ ⟨6⟩ = false ∧
    esFormulacionCargosValidaArt595 true true true = true ∧
    esFormulacionCargosValidaArt595 true false true = false ∧
    procedeReformulacionCargosArt596 true 0 = (true, ⟨30⟩) ∧
    procedeReformulacionCargosArt596 true 1 = (false, ⟨0⟩) ∧
    procedeReformulacionCargosArt596 true 2 = (false, ⟨0⟩) ∧
    puedeObtenerElementoConviccionArt597 true true true = true ∧
    puedeObtenerElementoConviccionArt597 true false true = false ∧
    procedeSolicitudPericiaArt598 true true true = true ∧
    procedeSolicitudPericiaArt598 true false true = false ∧
    puedeConcluirInstruccionArt599 true false true = true ∧
    puedeConcluirInstruccionArt599 false true false = true ∧
    puedeConcluirInstruccionArt599 false true true = false ∧
    plazosAudienciaPreparatoriaArt600 ⟨4⟩ ⟨14⟩ = true ∧
    plazosAudienciaPreparatoriaArt600 ⟨5⟩ ⟨15⟩ = true ∧
    plazosAudienciaPreparatoriaArt600 ⟨6⟩ ⟨15⟩ = false ∧
    plazosAudienciaPreparatoriaArt600 ⟨5⟩ ⟨16⟩ = false ∧
    evaluarConsultaAbstencionArt600 ⟨14⟩ false false false false ⟨0⟩ = (.noRequiereConsulta, ⟨0⟩) ∧
    evaluarConsultaAbstencionArt600 ⟨15⟩ false false false false ⟨0⟩ = (.noRequiereConsulta, ⟨0⟩) ∧
    evaluarConsultaAbstencionArt600 ⟨16⟩ false true true true ⟨29⟩ = (.sobreseimientoEnTresDiasPPL, ⟨3⟩) ∧
    evaluarConsultaAbstencionArt600 ⟨16⟩ false true true false ⟨30⟩ = (.sobreseimientoHastaDiezDiasSinPPL, ⟨10⟩) ∧
    evaluarConsultaAbstencionArt600 ⟨16⟩ false true true false ⟨31⟩ = (.pendienteResolucionSuperiorTreintaDias, ⟨30⟩) ∧
    evaluarConsultaAbstencionArt600 ⟨16⟩ false true false false ⟨10⟩ = (.nuevoFiscalSustentaEnCincoDias, ⟨5⟩) ∧
    evaluarTramitePreparatoriaArt602 false ⟨0⟩ ⟨0⟩ = (false, true) ∧
    evaluarTramitePreparatoriaArt602 true ⟨5⟩ ⟨15⟩ = (true, false) ∧
    evaluarTramitePreparatoriaArt602 true ⟨6⟩ ⟨15⟩ = (false, false) ∧
    evaluarTramitePreparatoriaArt602 true ⟨5⟩ ⟨16⟩ = (false, false) := by
  decide

example :
    esAcusacionFiscalValidaArt603 true true = true ∧
    esAcusacionFiscalValidaArt603 true false = false ∧
    evaluarAudienciaPreparatoriaArt604 false false false = (false, true, false) ∧
    evaluarAudienciaPreparatoriaArt604 true true true = (true, false, true) ∧
    procedeSobreseimientoArt605 false false true = true ∧
    procedeSobreseimientoArt605 false false false = false ∧
    efectoCalificacionSobreseimientoArt606 false false = .ninguna ∧
    efectoCalificacionSobreseimientoArt606 true false = .temeridadCostasYReparacion ∧
    efectoCalificacionSobreseimientoArt606 false true = .maliciaHabilitaAccionPenal ∧
    efectoCalificacionSobreseimientoArt606 true true = .temeridadYMalicia ∧
    permiteNuevaInvestigacionTrasSobreseimientoArt607 true = true ∧
    permiteNuevaInvestigacionTrasSobreseimientoArt607 false = false ∧
    esLlamamientoAJuicioValidoArt608 true true = true ∧
    esLlamamientoAJuicioValidoArt608 false true = false ∧
    cumplePresenciaJuicioArt610 true true false = true ∧
    cumplePresenciaJuicioArt610 false true false = false ∧
    cumplePresenciaJuicioArt610 false true true = true ∧
    responsableComparecenciaTestigoArt611 true = true ∧
    responsableComparecenciaTestigoArt611 false = false ∧
    evaluarAudienciaJuicioArt612 true true ⟨9⟩ = (true, true) ∧
    evaluarAudienciaJuicioArt612 true true ⟨10⟩ = (true, true) ∧
    evaluarAudienciaJuicioArt612 true true ⟨11⟩ = (true, false) ∧
    evaluarAudienciaJuicioArt612 false false ⟨0⟩ = (false, true) ∧
    organoSancionSuspensionArt613 true false = .consejoJudicatura ∧
    organoSancionSuspensionArt613 false true = .autoridadAdministrativaRespectiva ∧
    organoSancionSuspensionArt613 false false = .ninguno ∧
    ordenAlegatosAperturaArt614 = [.fiscal, .victima, .defensa] ∧
    admiteSustitucionDeclaracionArt615 true = true ∧
    admiteSustitucionDeclaracionArt615 false = false ∧
    esDocumentoIncorporableArt616 true true = true ∧
    esDocumentoIncorporableArt616 true false = false ∧
    esPruebaDigitalValidaArt616_1 true true true = true ∧
    esPruebaDigitalValidaArt616_1 true false true = false ∧
    admitePruebaNuevaArt617 true true = true ∧
    admitePruebaNuevaArt617 false true = false ∧
    ordenAlegatosFinalesArt618 true = [.fiscal, .victima, .defensa, .defensa] ∧
    ordenAlegatosFinalesArt618 false = [.fiscal, .victima, .defensa] := by
  decide

example :
    evaluarDecisionJudicialArt619 true false false = (true, false, false) ∧
    determinaTiempoCondenaArt620 true true = true ∧
    determinaTiempoCondenaArt620 true false = false ∧
    sentenciaNotificadaEnPlazoArt621 ⟨9⟩ true = true ∧
    sentenciaNotificadaEnPlazoArt621 ⟨10⟩ true = true ∧
    sentenciaNotificadaEnPlazoArt621 ⟨11⟩ true = false ∧
    esSentenciaEscritaCompletaArt622 10 true = false ∧
    esSentenciaEscritaCompletaArt622 11 true = true ∧
    esSentenciaEscritaCompletaArt622 12 true = true ∧
    determinaTiempoCondenaArt623 true true = true ∧
    determinaTiempoCondenaArt623 false true = false ∧
    puedePrivarLibertadONotificarSentenciaArt624 true true ⟨89⟩ = (false, true) ∧
    puedePrivarLibertadONotificarSentenciaArt624 true true ⟨90⟩ = (false, true) ∧
    puedePrivarLibertadONotificarSentenciaArt624 true true ⟨91⟩ = (true, false) ∧
    esSentenciaAprobadaPorVotosArt625 1 = false ∧
    esSentenciaAprobadaPorVotosArt625 2 = true ∧
    esSentenciaAprobadaPorVotosArt625 3 = true ∧
    remitirOtroDelitoAFiscalArt626 true = true ∧
    remitirOtroDelitoAFiscalArt626 false = false ∧
    permiteCalificacionOfensivaArt627 = false ∧
    evaluarReparacionIntegralSentenciaArt628 true = (false, true) ∧
    evaluarReparacionIntegralSentenciaArt628 false = (true, true) ∧
    incluyeEnCostasArt629 true = true ∧
    incluyeEnCostasArt629 false = false ∧
    procedeSuspensionCondicionalPenaArt630 ⟨71⟩ ⟨4⟩ false false true = true ∧
    procedeSuspensionCondicionalPenaArt630 ⟨72⟩ ⟨5⟩ false false true = true ∧
    procedeSuspensionCondicionalPenaArt630 ⟨73⟩ ⟨5⟩ false false true = false ∧
    procedeSuspensionCondicionalPenaArt630 ⟨72⟩ ⟨6⟩ false false true = false ∧
    controlSuspensionCondicionalArt632 true = true ∧
    controlSuspensionCondicionalArt632 false = false ∧
    extingueCondenaSuspendidaArt633 true true = true ∧
    extingueCondenaSuspendidaArt633 true false = false ∧
    suspensionDeportacionIpsoIureArt633_1 true false = true ∧
    suspensionDeportacionIpsoIureArt633_1 true true = false := by
  decide

example :
    procedeProcedimientoAbreviadoArt635 ⟨9⟩ false true true true = true ∧
    procedeProcedimientoAbreviadoArt635 ⟨10⟩ false true true true = true ∧
    procedeProcedimientoAbreviadoArt635 ⟨11⟩ false true true true = false ∧
    penaMinimaLegalAbreviadoMesesArt636 ⟨12⟩ = ⟨8⟩ ∧
    esPenaAcordadaAbreviadoValidaArt636 ⟨12⟩ ⟨8⟩ = true ∧
    esPenaAcordadaAbreviadoValidaArt636 ⟨12⟩ ⟨7⟩ = false ∧
    plazoConvocatoriaAbreviadoArt637 false ⟨23⟩ = true ∧
    plazoConvocatoriaAbreviadoArt637 false ⟨24⟩ = true ∧
    plazoConvocatoriaAbreviadoArt637 false ⟨25⟩ = false ∧
    plazoConvocatoriaAbreviadoArt637 true ⟨48⟩ = true ∧
    efectoRechazoAbreviadoArt639 true = (true, false) ∧
    procedeProcedimientoDirectoArt640 true false false ⟨4⟩ ⟨0⟩ = true ∧
    procedeProcedimientoDirectoArt640 true false false ⟨5⟩ ⟨0⟩ = true ∧
    procedeProcedimientoDirectoArt640 true false false ⟨6⟩ ⟨0⟩ = false ∧
    procedeProcedimientoDirectoArt640 true false true ⟨6⟩ ⟨29⟩ = true ∧
    procedeProcedimientoDirectoArt640 true false true ⟨6⟩ ⟨30⟩ = true ∧
    procedeProcedimientoDirectoArt640 true false true ⟨6⟩ ⟨31⟩ = false ∧
    plazosProcedimientoDirectoArt640 ⟨19⟩ ⟨2⟩ ⟨14⟩ false = false ∧
    plazosProcedimientoDirectoArt640 ⟨20⟩ ⟨3⟩ ⟨15⟩ false = true ∧
    plazosProcedimientoDirectoArt640 ⟨21⟩ ⟨3⟩ ⟨15⟩ false = false ∧
    plazosProcedimientoDirectoArt640 ⟨20⟩ ⟨3⟩ ⟨16⟩ false = false ∧
    plazosProcedimientoDirectoArt640 ⟨20⟩ ⟨1⟩ ⟨15⟩ true = true ∧
    procedeConciliacionExpeditaArt641 false true = true ∧
    procedeConciliacionExpeditaArt641 true true = false ∧
    plazosExpeditoContravencionesArt642 false ⟨10⟩ ⟨2⟩ ⟨24⟩ = false ∧
    plazosExpeditoContravencionesArt642 false ⟨10⟩ ⟨3⟩ ⟨24⟩ = true ∧
    plazosExpeditoContravencionesArt642 false ⟨11⟩ ⟨3⟩ ⟨24⟩ = false ∧
    plazosExpeditoContravencionesArt642 false ⟨10⟩ ⟨3⟩ ⟨25⟩ = false ∧
    plazosExpeditoContravencionesArt642 true ⟨10⟩ ⟨0⟩ ⟨24⟩ = true ∧
    plazosViolenciaContravencionArt643 ⟨23⟩ ⟨9⟩ true ⟨14⟩ ⟨23⟩ = true ∧
    plazosViolenciaContravencionArt643 ⟨24⟩ ⟨10⟩ true ⟨15⟩ ⟨24⟩ = true ∧
    plazosViolenciaContravencionArt643 ⟨25⟩ ⟨10⟩ true ⟨15⟩ ⟨24⟩ = false ∧
    plazosViolenciaContravencionArt643 ⟨24⟩ ⟨11⟩ true ⟨15⟩ ⟨24⟩ = false ∧
    plazosViolenciaContravencionArt643 ⟨24⟩ ⟨10⟩ true ⟨16⟩ ⟨24⟩ = false ∧
    plazosViolenciaContravencionArt643 ⟨24⟩ ⟨10⟩ true ⟨15⟩ ⟨25⟩ = false := by
  decide

example :
    evaluarContravencionTransitoExpeditaArt644 ⟨2⟩ ⟨9⟩ true = (true, true, true) ∧
    evaluarContravencionTransitoExpeditaArt644 ⟨3⟩ ⟨10⟩ false = (true, true, false) ∧
    evaluarContravencionTransitoExpeditaArt644 ⟨4⟩ ⟨11⟩ false = (false, false, false) ∧
    plazoPresentacionTransitoFlagranteArt645 true ⟨23⟩ = true ∧
    plazoPresentacionTransitoFlagranteArt645 true ⟨24⟩ = true ∧
    plazoPresentacionTransitoFlagranteArt645 true ⟨25⟩ = false ∧
    competenteEjecucionTransitoNoPrivativaArt646 true true = .juezPenalPrivativaLibertad ∧
    competenteEjecucionTransitoNoPrivativaArt646 false true = .gadRegionalMunicipalMetropolitano ∧
    competenteEjecucionTransitoNoPrivativaArt646 false false = .comisionTransitoEcuador ∧
    esQuerellaAdmisibleArt647 true true false false = (true, true) ∧
    esQuerellaAdmisibleArt647 true false true true = (true, false) ∧
    plazosQuerellaArt648 ⟨9⟩ ⟨5⟩ = true ∧
    plazosQuerellaArt648 ⟨10⟩ ⟨6⟩ = true ∧
    plazosQuerellaArt648 ⟨11⟩ ⟨6⟩ = false ∧
    plazosQuerellaArt648 ⟨10⟩ ⟨7⟩ = false ∧
    declararDesercionQuerellaArt650 true = true ∧
    declararDesercionQuerellaArt650 false = false ∧
    procedeAbandonoQuerellaArt651 ⟨29⟩ true true = false ∧
    procedeAbandonoQuerellaArt651 ⟨30⟩ true true = true ∧
    procedeAbandonoQuerellaArt651 ⟨31⟩ true true = true ∧
    plazosProcedimientoUnificadoViolenciaArt651_1 ⟨2⟩ ⟨2⟩ ⟨4⟩ = true ∧
    plazosProcedimientoUnificadoViolenciaArt651_1 ⟨3⟩ ⟨3⟩ ⟨5⟩ = true ∧
    plazosProcedimientoUnificadoViolenciaArt651_1 ⟨4⟩ ⟨3⟩ ⟨5⟩ = false ∧
    plazosProcedimientoUnificadoViolenciaArt651_1 ⟨3⟩ ⟨4⟩ ⟨5⟩ = false ∧
    plazosProcedimientoUnificadoViolenciaArt651_1 ⟨3⟩ ⟨3⟩ ⟨6⟩ = false ∧
    aplicarMedidasProteccionArt651_2 true true = (true, true) ∧
    aplicarMedidasProteccionArt651_2 true false = (true, false) ∧
    procedeSuspensionViolenciaArt651_3 true true true true true ⟨29⟩ false ⟨2⟩ = true ∧
    procedeSuspensionViolenciaArt651_3 true true true true true ⟨30⟩ false ⟨2⟩ = true ∧
    procedeSuspensionViolenciaArt651_3 true true true true true ⟨31⟩ false ⟨2⟩ = false ∧
    procedeSuspensionViolenciaArt651_3 true true true true false ⟨40⟩ true ⟨1⟩ = true ∧
    procedeSuspensionViolenciaArt651_3 true true true true false ⟨40⟩ true ⟨2⟩ = false ∧
    revocarSuspensionViolenciaArt651_4 true = (true, false) ∧
    procedeJusticiaRestaurativaArt651_6 true true true false ⟨11⟩ false false = (true, false) ∧
    procedeJusticiaRestaurativaArt651_6 true true true false ⟨12⟩ false false = (true, false) ∧
    procedeJusticiaRestaurativaArt651_6 true true true false ⟨13⟩ false false = (false, false) ∧
    procedeJusticiaRestaurativaArt651_6 true true true false ⟨13⟩ true true = (true, false) := by
  decide

example :
    procedeApelacionArt653 .sentencia false = true ∧
    procedeApelacionArt653 .autoSobreseimientoConAcusacionFiscal false = false ∧
    procedeApelacionArt653 .autoSobreseimientoConAcusacionFiscal true = true ∧
    sobreseimientoConfirmadoPorPlazoArt655 ⟨59⟩ false = false ∧
    sobreseimientoConfirmadoPorPlazoArt655 ⟨60⟩ false = false ∧
    sobreseimientoConfirmadoPorPlazoArt655 ⟨61⟩ false = true ∧
    esAdmisibleCasacionArt656 true false = true ∧
    esAdmisibleCasacionArt656 true true = false ∧
    plazosCasacionArt657 ⟨4⟩ ⟨2⟩ ⟨2⟩ ⟨4⟩ ⟨2⟩ = true ∧
    plazosCasacionArt657 ⟨5⟩ ⟨3⟩ ⟨3⟩ ⟨5⟩ ⟨3⟩ = true ∧
    plazosCasacionArt657 ⟨6⟩ ⟨3⟩ ⟨3⟩ ⟨5⟩ ⟨3⟩ = false ∧
    plazosCasacionArt657 ⟨5⟩ ⟨4⟩ ⟨3⟩ ⟨5⟩ ⟨3⟩ = false ∧
    plazosCasacionArt657 ⟨5⟩ ⟨3⟩ ⟨4⟩ ⟨5⟩ ⟨3⟩ = false ∧
    plazosCasacionArt657 ⟨5⟩ ⟨3⟩ ⟨3⟩ ⟨6⟩ ⟨3⟩ = false ∧
    plazosCasacionArt657 ⟨5⟩ ⟨3⟩ ⟨3⟩ ⟨5⟩ ⟨4⟩ = false ∧
    procedeRevisionArt658 .existenciaPersonaCreidaMuerta true true = (true, false) ∧
    legitimacionRevisionArt659 .existenciaPersonaCreidaMuerta false true false = true ∧
    legitimacionRevisionArt659 .dosSentenciasCondenatoriasContradictorias false true false = false ∧
    plazosRevisionArt660 ⟨4⟩ ⟨2⟩ true = (true, true) ∧
    plazosRevisionArt660 ⟨5⟩ ⟨3⟩ false = (true, false) ∧
    plazosRevisionArt660 ⟨6⟩ ⟨3⟩ false = (false, false) ∧
    plazosRevisionArt660 ⟨5⟩ ⟨4⟩ false = (false, false) ∧
    evaluarRecursoHechoArt661 ⟨2⟩ true true = (true, true, false) ∧
    evaluarRecursoHechoArt661 ⟨3⟩ true false = (true, false, true) ∧
    evaluarRecursoHechoArt661 ⟨4⟩ true false = (false, false, true) ∧
    evaluarReglasMASCArt662 true false = (true, false) ∧
    evaluarReglasMASCArt662 true true = (false, false) := by
  decide

example :
    procedeConciliacionArt663 true false ⟨4⟩ false false ⟨0⟩ = true ∧
    procedeConciliacionArt663 true false ⟨5⟩ false false ⟨0⟩ = true ∧
    procedeConciliacionArt663 true false ⟨6⟩ false false ⟨0⟩ = false ∧
    procedeConciliacionArt663 true false ⟨6⟩ false true ⟨29⟩ = true ∧
    procedeConciliacionArt663 true false ⟨6⟩ false true ⟨30⟩ = true ∧
    procedeConciliacionArt663 true false ⟨6⟩ false true ⟨31⟩ = false ∧
    evaluarCumplimientoConciliacionArt665 ⟨179⟩ false false = (true, true) ∧
    evaluarCumplimientoConciliacionArt665 ⟨180⟩ false false = (true, true) ∧
    evaluarCumplimientoConciliacionArt665 ⟨181⟩ false false = (false, false) ∧
    objecionComputoEnPlazoArt667 ⟨4⟩ = true ∧
    objecionComputoEnPlazoArt667 ⟨5⟩ = true ∧
    objecionComputoEnPlazoArt667 ⟨6⟩ = false ∧
    procedeExcarcelacionConRecursoPendienteArt667_1 true false = true ∧
    procedeExcarcelacionConRecursoPendienteArt667_1 true true = false ∧
    tipoCentroUbicacionPPLArt668 false = .centroPrivacionProvisional ∧
    tipoCentroUbicacionPPLArt668 true = .centroRehabilitacionSocial ∧
    esTrasladoValidoArt668_1 true = true ∧
    esTrasladoValidoArt668_1 false = false ∧
    procedeImpugnacionTrasladoArt668_2 false ⟨9⟩ .embarazoPuerperioOLactancia ⟨11⟩ true = true ∧
    procedeImpugnacionTrasladoArt668_2 false ⟨10⟩ .embarazoPuerperioOLactancia ⟨12⟩ true = true ∧
    procedeImpugnacionTrasladoArt668_2 false ⟨11⟩ .embarazoPuerperioOLactancia ⟨12⟩ true = false ∧
    procedeImpugnacionTrasladoArt668_2 false ⟨10⟩ .embarazoPuerperioOLactancia ⟨13⟩ true = false ∧
    procedeImpugnacionTrasladoArt668_2 false ⟨10⟩ .acercamientoFamiliar ⟨0⟩ false = true ∧
    procedeImpugnacionTrasladoArt668_2 true ⟨10⟩ .acercamientoFamiliar ⟨0⟩ false = false := by
  decide

end LeyesEc.Fase7B.NivelA.COIP.Bloque07
