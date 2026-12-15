import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COIP.Bloque06

Formalización granular integral de las 99 unidades del Bloque06 del
**Código Orgánico Integral Penal (COIP)** (`codigo-organico-integral-penal`, Arts. 484.1–576):
- Libro II, Título IV, Capítulo II (cont.): Compras controladas, remesas y entregas vigiladas, cooperación eficaz (20 %, 10 %, 7 % con piso de 1 año), informantes y asistencia penal directa (Arts. 484.1–497)
- Libro II, Título IV, Capítulos III–IV: Medios de prueba (documento, contenido digital, testimonio, pericia y reglas especiales para medios de comunicación social, Arts. 498–518)
- Libro II, Título V: Medidas cautelares personales y reales (aprehensión, flagrancia 48h, detención 24h, prisión preventiva > 1 año, sustitución 90+90 días / > 65 años, caución <= 5 años y 10 días, incautación 60/20/20 % y abandono 90/30 días) y medidas de protección (Arts. 519–559)
- Libro II, Título VI: Normas generales del procedimiento (oralidad, audiencias, suspensión 5 días / receso 2 horas, excusas/recusación y multiplicador 3x, plazos, turnos 24/7 y notificaciones 72h / 24h, Arts. 560–576).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COIP.Bloque06

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-integral-penal"
def codigoPadre : String := "COIP"
def bloqueId : String := "Bloque06"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-484-1", "art-485", "art-486", "art-487", "art-488", "art-489", "art-490", "art-491"
  , "art-492", "art-493", "art-493-1", "art-494", "art-495", "art-496", "art-497", "art-498"
  , "art-499", "art-500", "art-501", "art-502", "art-503", "art-504", "art-505", "art-506"
  , "art-507", "art-508", "art-509", "art-510", "art-511", "art-512", "art-513", "art-514"
  , "art-515", "art-516", "art-517", "art-518", "art-519", "art-520", "art-521", "art-522"
  , "art-523", "art-524", "art-525", "art-526", "art-527", "art-528", "art-530", "art-531"
  , "art-532", "art-533", "art-533-1", "art-534", "art-535", "art-537", "art-538", "art-539"
  , "art-540", "art-542", "art-543", "art-544", "art-545", "art-546", "art-547", "art-548"
  , "art-549", "art-550", "art-550-1", "art-551", "art-552", "art-552-1", "art-553", "art-555"
  , "art-556", "art-557", "art-557-3", "art-557-4", "art-557-5", "art-557-6", "art-557-7", "art-558"
  , "art-558-1", "art-559", "art-560", "art-561", "art-562", "art-563", "art-564", "art-565"
  , "art-566", "art-567", "art-568", "art-569", "art-570", "art-571", "art-572", "art-573"
  , "art-574", "art-575", "art-576"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Resultado sobre pena mínima aplicable por cooperación eficaz en meses. -/
inductive ResultadoCooperacion where
  | noAplica
  | penaMinimaMeses (meses : Meses)
  deriving DecidableEq, Repr, BEq

/-- Reglas de pregunta en interrogatorio y contrainterrogatorio (Art. 502). -/
inductive TipoPreguntaTestigo where
  | ordinaria
  | sugestivaIntroductoriaORecapitulativa
  | sugestivaNoIntroductoria
  | autoincriminatoriaEnganosaCapciosaImpertinente
  deriving DecidableEq, Repr, BEq

/-- Modalidad de medida cautelar personal del Art. 522. -/
inductive MedidaCautelarArt522 where
  | prohibicionSalirPais
  | presentacionPeriodica
  | arrestoDomiciliario
  | dispositivoVigilanciaElectronica
  | detencion
  | prisionPreventiva
  deriving DecidableEq, Repr, BEq

/-- Estado de cumplimiento de plazos de detención y retención vehicular en tránsito (Art. 532). -/
inductive EstadoDetencionArt532 where
  | valido
  | prohibidoSoloDaniosPropiedad
  | excedePlazo24hDetencion
  | excedePlazo72hVehiculo
  deriving DecidableEq, Repr, BEq

/-- Resultado sobre ejecución de la caución (Art. 547). -/
inductive EstadoEjecucionCaucionArt547 where
  | vigente
  | enPlazoGarante
  | ejecutadaParaReparacion
  deriving DecidableEq, Repr, BEq

/-- Distribución legal del fondo especial de bienes incautados en centavos (Art. 557 num. 6). -/
structure DistribucionFondoArt557 where
  reparacionIntegral : CentavosUSD
  fuerzaPublicaYCSVP : CentavosUSD
  politicaCriminal : CentavosUSD
  deriving DecidableEq, Repr, BEq

/-- Estado procesal de bienes incautados sin comparecencia o retiro (Art. 557.5). -/
inductive EstadoBienIncautadoArt557_5 where
  | enCustodia
  | publicarTresAvisos
  | procedeVentaAnticipada
  | procedeDeclaratoriaAbandono
  deriving DecidableEq, Repr, BEq

/-- Causal de excusa o recusación del Art. 572. -/
inductive TipoJuicioPrevioArt572 where
  | ninguno
  | civil
  | penal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Funciones ejecutables por artículo o grupo estrecho
-- ============================================================================

/-- Art. 484.1: compras controladas exclusivamente por agente encubierto o virtual delegado. -/
def esValidaCompraControladaArt484_1 (dispuestaPorFiscalia ejecutadaPorAgenteEncubiertoDelegado : Bool) : Bool :=
  dispuestaPorFiscalia && ejecutadaPorAgenteEncubiertoDelegado

/-- Art. 485: remesas o envíos ilícitos controlados bajo vigilancia fiscal especializada. -/
def procedeControlRemesaIlicitaArt485 (autorizadaUnidadEspecializada bajoVigilanciaCompetente : Bool) : Bool :=
  autorizadaUnidadEspecializada && bajoVigilanciaCompetente

/-- Art. 486: entrega vigilada en delincuencia organizada (suspensión y flagrancia por riesgo vital; delito subsiste). -/
def evaluarEntregaVigiladaArt486
    (esDelincuenciaOrganizada hayRiesgoVidaOIntegridad especiesSustituidas : Bool) : Bool × Bool × Bool :=
  let puedeIniciar := esDelincuenciaOrganizada
  let procedeSuspensionYFlagrancia := esDelincuenciaOrganizada && hayRiesgoVidaOIntegridad
  let subsisteDelito := esDelincuenciaOrganizada && (especiesSustituidas || !especiesSustituidas)
  (puedeIniciar, procedeSuspensionYFlagrancia, subsisteDelito)

/-- Art. 487: secreto y exclusión del expediente judicial en operaciones encubiertas y entregas vigiladas. -/
def debeMantenerSecretoOperacionEspecialArt487 (esActuacionEncubiertaOEntregaVigilada : Bool) : Bool :=
  esActuacionEncubiertaOEntregaVigilada

/-- Art. 488: solicitud y entrega directa de elementos probatorios con autoridades extranjeras. -/
def procedeSolicitudDirectaExtranjeraArt488 (conformeInstrumentosInternacionales : Bool) : Bool :=
  conformeInstrumentosInternacionales

/-- Art. 489: comunicación confidencial reservada al juzgador sobre agente encubierto involucrado. -/
def debeComunicarCalidadAgenteEncubiertoArt489 (agenteInvolucradoEnProceso : Bool) : Bool :=
  agenteInvolucradoEnProceso

/-- Art. 490: reserva judicial de técnicas de investigación durante los plazos legales a pedido fiscal. -/
def procedeReservaTecnicaInvestigacionArt490 (pedidoFiscal dentroPlazoLegal : Bool) : Bool :=
  pedidoFiscal && dentroPlazoLegal

/-- Art. 492: tope del acuerdo de cooperación eficaz tras individualización de atenuantes/agravantes. -/
def aplicaTopeAcuerdoCooperacionArt492 (penaIndividualizadaMeses penaAcuerdoMeses : Meses) : Meses :=
  if penaIndividualizadaMeses.valor ≤ penaAcuerdoMeses.valor then penaIndividualizadaMeses else penaAcuerdoMeses

/-- Art. 493: pena mínima en cooperación eficaz (`20 %` regla general; `10 %` alta relevancia y cúpula). -/
def minPenaCooperacionBpsArt493 : PuntosBase := ⟨2000⟩
def minPenaCooperacionCupulaBpsArt493 : PuntosBase := ⟨1000⟩

def penaMinimaCooperacionEficazArt493
    (minimoLegalMeses : Meses) (cumpleAcuerdo altaRelevanciaYProcesaCupula : Bool) : ResultadoCooperacion :=
  if !cumpleAcuerdo then .noAplica
  else
    let bps := if altaRelevanciaYProcesaCupula then minPenaCooperacionCupulaBpsArt493 else minPenaCooperacionBpsArt493
    .penaMinimaMeses ⟨aplicarPuntosBase minimoLegalMeses.valor bps⟩

/-- Art. 493.1: cooperación eficaz en GDO (`7 %` del mínimo con piso de `1` año / `12` meses y exclusiones). -/
def minPenaCooperacionGDOBpsArt493_1 : PuntosBase := ⟨700⟩
def pisoPenaCooperacionGDOMesesArt493_1 : Meses := ⟨12⟩

def penaMinimaCooperacionGDOArt493_1
    (minimoLegalMeses : Meses)
    (esDelitoContraVidaOSexualNNA esCupulaSinParOSuperior cumpleResultadoYAcuerdo : Bool) :
    ResultadoCooperacion :=
  if esDelitoContraVidaOSexualNNA || esCupulaSinParOSuperior || !cumpleResultadoYAcuerdo then .noAplica
  else
    let calculado := aplicarPuntosBase minimoLegalMeses.valor minPenaCooperacionGDOBpsArt493_1
    .penaMinimaMeses ⟨if calculado ≥ pisoPenaCooperacionGDOMesesArt493_1.valor then calculado else pisoPenaCooperacionGDOMesesArt493_1.valor⟩

/-- Art. 494: secreto y medidas de protección de cooperadores eficaces incluso tras finalizar el proceso. -/
def procedeProteccionYReservaCooperadorArt494 (persistePeligroPersonalOFamiliar : Bool) : Bool × Bool :=
  (true, persistePeligroPersonalOFamiliar)

/-- Art. 495: carencia de valor probatorio y prohibición de detención con base exclusiva en informante. -/
def eficaciaInformanteArt495 (soloAntecedenteInformante : Bool) : Bool × Bool :=
  (false, !soloAntecedenteInformante)

/-- Art. 497: incorporación en juicio de diligencias obtenidas por asistencia penal internacional. -/
def procedeAsistenciaInvestigativaExtranjeraArt497 (viaAsistenciaPenalInternacional presentadaEnJuicio : Bool) : Bool :=
  viaAsistenciaPenalInternacional && presentadaEnJuicio

/-- Art. 499: admisibilidad de prueba documental y contenido digital con pertinencia al proceso. -/
def esAdmisiblePruebaDocumentalArt499
    (obligoReconocerFirma tieneRelacionConProceso esCopiaCertificadaOOriginalIndispensable : Bool) : Bool :=
  !obligoReconocerFirma && tieneRelacionConProceso && esCopiaCertificadaOOriginalIndispensable

/-- Art. 500: recolección forense y cadena de custodia de contenido digital volátil, no volátil o medio físico. -/
def cumpleRecoleccionContenidoDigitalArt500
    (tecnicaDigitalForense cadenaCustodia inventarioYFijacionSiMedioFisico : Bool) : Bool :=
  tecnicaDigitalForense && cadenaCustodia && inventarioYFijacionSiMedioFisico

/-- Art. 502: exención por parentesco (`4`to consanguinidad, `2`do afinidad salvo VIF/sexual/género) y admisibilidad de preguntas. -/
def maxConsanguinidadTestigoArt502 : Nat := 4
def maxAfinidadTestigoArt502 : Nat := 2

def puedeEximirseDeclararParentescoArt502
    (gradoConsanguinidad gradoAfinidad : Nat)
    (esConyugeOPareja esViolenciaFamiliarOSexualOGenero declaracionVoluntaria : Bool) : Bool :=
  if esViolenciaFamiliarOSexualOGenero || declaracionVoluntaria then false
  else esConyugeOPareja ||
       (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxConsanguinidadTestigoArt502) ||
       (gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxAfinidadTestigoArt502)

def esAdmisiblePreguntaTestimonialArt502 (tipo : TipoPreguntaTestigo) (enContraexamen : Bool) : Bool :=
  match tipo with
  | .ordinaria => true
  | .sugestivaIntroductoriaORecapitulativa => true
  | .sugestivaNoIntroductoria => enContraexamen
  | .autoincriminatoriaEnganosaCapciosaImpertinente => false

/-- Art. 503: comparecencia obligatoria de terceros y límite de `20` testigos/peritos para programación por día. -/
def umbralTestigosPorDiaArt503 : Nat := 20

def evaluarComparecenciaTestigosArt503
    (totalTestigosYPeritos : Nat) (versaSobreSecretoProfesional : Bool) : Bool × Bool :=
  (!versaSobreSecretoProfesional, totalTestigosYPeritos > umbralTestigosPorDiaArt503)

/-- Art. 504: declaración protegida única por medios tecnológicos para NNA, personas con discapacidad y adultos mayores. -/
def procedeDeclaracionProtegidaUnicaArt504 (esNNADiscapacidadOAdultoMayor numeroIntervencion : Nat) : Bool :=
  esNNADiscapacidadOAdultoMayor > 0 && numeroIntervencion == 1

/-- Art. 505: obligatoriedad de sustentación oral de peritos en audiencia de juicio. -/
def requiereSustentacionOralPeritoArt505 (presentoInformePericial : Bool) : Bool :=
  presentoInformePericial

/-- Art. 506: detención y remisión al fiscal por falso testimonio o perjurio. -/
def procedeDetencionPorPerjurioArt506 (existeFalsoTestimonioOPerjurio : Bool) : Bool :=
  existeFalsoTestimonioOPerjurio

/-- Art. 507: validez del testimonio de la persona procesada (voluntario, sin juramento, con defensa e instrucción). -/
def esValidoTestimonioProcesadoArt507
    (bajoCoaccionOAmenaza conJuramentoOpromesa conDefensor instruidoDerechos : Bool) : Bool :=
  !bajoCoaccionOAmenaza && !conJuramentoOpromesa && conDefensor && instruidoDerechos

/-- Art. 508: validez de la versión ante Fiscalía (derecho al silencio, sin coacción/promesas, con defensor). -/
def esValidaVersionInvestigadoArt508
    (comunicadoDerechoSilencio libreDeCoaccionOPromesa conDefensor : Bool) : Bool :=
  comunicadoDerechoSilencio && libreDeCoaccionOPromesa && conDefensor

/-- Art. 509: la autoinculpación en versión o testimonio no releva a Fiscalía de probar delito y responsabilidad. -/
def subsisteCargaProbatoriaFiscalArt509 (procesadoSeDeclaroAutor : Bool) : Bool :=
  procesadoSeDeclaroAutor || !procesadoSeDeclaroAutor

/-- Art. 510: recepción protegida del testimonio de la víctima sin confrontación visual y con acompañamiento en crisis. -/
def procedeRecepcionProtegidaVictimaArt510 (justificacionParaEvitarConfrontacion permiteContrainterrogatorio : Bool) : Bool :=
  justificacionParaEvitarConfrontacion && permiteContrainterrogatorio

/-- Art. 511: validez del informe pericial (acreditación o experticia supletoria, ausencia de excusa/inhabilidad, oralidad). -/
def tieneValorInformePericialArt511
    (tieneMotivoInhabilidadOExcusaComprobado acreditadoOSupletorioSustentado : Bool) : Bool :=
  !tieneMotivoInhabilidadOExcusaComprobado && acreditadoOSupletorioSustentado

/-- Art. 513: responsabilidad subsidiaria del director/editor/propietario del medio si oculta autor o es desconocido. -/
def respondeDirectorMedioArt513 (reveloNombreAutorReal autorEsSupuestoODesconocido : Bool) : Bool :=
  !reveloNombreAutorReal || autorEsSupuestoODesconocido

/-- Art. 514: plazo de `3` días para que estaciones de radio o televisión remitan filmes, videocintas o grabaciones. -/
def plazoRemisionMedioDiasArt514 : Dias := ⟨3⟩

def cumpleRemisionMaterialMedioArt514 (diasTranscurridos : Dias) (materialRemitido : Bool) : Bool :=
  materialRemitido && diasTranscurridos.valor ≤ plazoRemisionMedioDiasArt514.valor

/-- Art. 515: requerimiento fiscal previo al ejercicio de la acción sobre autor y material audiovisual. -/
def procedeRequerimientoPrevioMedioArt515 (antesEjercicioAccion solicitadoDeOficioOPeticion : Bool) : Bool :=
  antesEjercicioAccion && solicitadoDeOficioOPeticion

/-- Art. 516: suplencia del original de radiodifusión/TV mediante transcripción judicial de la grabación. -/
def puedeSuplirOriginalConTranscripcionArt516 (esRadiodifusionOTV existeTranscripcionJudicial : Bool) : Bool :=
  esRadiodifusionOTV && existeTranscripcionJudicial

/-- Art. 517 y Art. 518: impulso tras peritaje audiovisual y competencia del juzgador en ejercicio privado. -/
def correspondeAJuzgadorReglaMedioArt518 (esEjercicioPrivado : Bool) : Bool :=
  esEjercicioPrivado

/-- Art. 520: procedencia de medidas cautelares y de protección en delitos vs. contravenciones. -/
def procedeOrdenarMedidaArt520
    (esDelito esMedidaCautelar solicitudFiscal esSexualNNAOFemicidio : Bool) : Bool :=
  if esSexualNNAOFemicidio then true
  else if !esDelito && esMedidaCautelar then false
  else if esDelito && esMedidaCautelar then solicitudFiscal
  else true

/-- Art. 521: modificación o revocatoria de medidas por hechos nuevos o cumplimiento del plazo constitucional. -/
def procedeModificarORevocarMedidaArt521
    (hechosOEvidenciasNuevas desaparecenCausasOPlazoConstitucional : Bool) : Bool :=
  hechosOEvidenciasNuevas || desaparecenCausasOPlazoConstitucional

/-- Art. 522: prioridad de medidas cautelares no privativas frente a la privación de libertad. -/
def esMedidaNoPrivativaPrioritariaArt522 (m : MedidaCautelarArt522) : Bool :=
  match m with
  | .prohibicionSalirPais => true
  | .presentacionPeriodica => true
  | .arrestoDomiciliario => true
  | .dispositivoVigilanciaElectronica => true
  | .detencion => false
  | .prisionPreventiva => false

/-- Art. 523: devolución inmediata del pasaporte retenido al cesar o revocarse la prohibición de ausentarse. -/
def debeDevolverPasaporteArt523 (prohibicionSalidaCesoORevocada : Bool) : Bool :=
  prohibicionSalidaCesoORevocada

/-- Art. 524: informe del funcionario encargado de presentación periódica dentro de `48` horas siguientes. -/
def plazoInformePresentacionHorasArt524 : Horas := ⟨48⟩

def informePresentacionEnPlazoArt524 (horasTranscurridas : Horas) (seProdujoPresentacion : Bool) : Bool :=
  if !seProdujoPresentacion then horasTranscurridas.valor == 0
  else horasTranscurridas.valor ≤ plazoInformePresentacionHorasArt524.valor

/-- Art. 525: control del arresto domiciliario con dispositivo electrónico obligatorio. -/
def reglasArrestoDomiciliarioArt525 (usaDispositivoElectronico : Bool) : Bool :=
  usaDispositivoElectronico

/-- Art. 526: aprehensión en delito flagrante de ejercicio público y entrega inmediata a Policía Nacional. -/
def procedeAprehensionFlagranciaArt526 (delitoFlagranteAccionPublica entregaInmediataPolicia : Bool) : Bool :=
  delitoFlagranteAccionPublica && entregaInmediataPolicia

/-- Art. 527: flagrancia y límite máximo de `48` horas en persecución ininterrumpida. -/
def maxHorasPersecucionFlagranciaArt527 : Horas := ⟨48⟩

def configuraFlagranciaArt527
    (cometidoEnPresencia indiciosRecientes enPersecucionIninterrumpida : Bool)
    (horasDesdeComision : Horas) : Bool :=
  cometidoEnPresencia ||
  indiciosRecientes ||
  (enPersecucionIninterrumpida && horasDesdeComision.valor ≤ maxHorasPersecucionFlagranciaArt527.valor)

/-- Art. 528: aprehensión fuera de flagrancia (fuga de CRS o prófugo con prisión preventiva/condena). -/
def procedeAprehensionSinFlagranciaArt528
    (fugoEstablecimientoRehabilitacion profugoConPrisionOCondena entregaInmediataPoliciaSiParticular : Bool) : Bool :=
  (fugoEstablecimientoRehabilitacion || profugoConPrisionOCondena) && entregaInmediataPoliciaSiParticular

/-- Art. 530 y Art. 531: orden judicial escrita de detención sin audiencia y requisitos de la boleta. -/
def procedeOrdenDetencionYBoletaValidaArt530_531
    (pedidoMotivadoFiscal ordenEscritaFundamentada tieneMotivacionLugarFechaYFirma : Bool) : Bool :=
  pedidoMotivadoFiscal && ordenEscritaFundamentada && tieneMotivacionLugarFechaYFirma

/-- Art. 532: límite de `24` horas de detención, exención por solo daños en tránsito y retención vehicular hasta `72` horas. -/
def maxHorasDetencionArt532 : Horas := ⟨24⟩
def maxHorasRetencionVehiculoTransitoArt532 : Horas := ⟨72⟩

def evaluarPlazosDetencionYRetencionArt532
    (esTransitoSoloDaniosPropiedad : Bool)
    (horasDetencion horasRetencionVehiculo : Horas)
    (acuerdoReparatorioInmediato : Bool) : EstadoDetencionArt532 :=
  if esTransitoSoloDaniosPropiedad && horasDetencion.valor > 0 then .prohibidoSoloDaniosPropiedad
  else if horasDetencion.valor > maxHorasDetencionArt532.valor then .excedePlazo24hDetencion
  else if !acuerdoReparatorioInmediato && horasRetencionVehiculo.valor > maxHorasRetencionVehiculoTransitoArt532.valor then
    .excedePlazo72hVehiculo
  else .valido

/-- Art. 533 y Art. 533.1: derechos del detenido, aviso consular si es extranjero y zona especial de permanencia. -/
def cumpleGarantiasDetencionArt533_533_1
    (informoDerechosYDefensor esExtranjero avisoConsular enZonaEspecialDiferenciada : Bool) : Bool :=
  informoDerechosYDefensor && (!esExtranjero || avisoConsular) && enZonaEspecialDiferenciada

/-- Art. 534 y Art. 539: procedencia de prisión preventiva (delito acción pública con pena privativa `> 1` año). -/
def umbralPenaPrisionPreventivaAniosArt534 : Anios := ⟨1⟩

def procedePrisionPreventivaArt534
    (esAccionPublicaNoContravencion : Bool)
    (penaMaximaAnios : Anios)
    (elementosSuficientesNoSoloPartePolicial medidasAlternativasInsuficientes : Bool) : Bool :=
  esAccionPublicaNoContravencion &&
  penaMaximaAnios.valor > umbralPenaPrisionPreventivaAniosArt534.valor &&
  elementosSuficientesNoSoloPartePolicial &&
  medidasAlternativasInsuficientes

/-- Art. 535: revocatoria obligatoria de prisión preventiva y prohibición de nueva orden tras caducidad. -/
def debeRevocarPrisionPreventivaArt535
    (desvanecidosIndicios sobreseidoOInocente caducada nulidadMedida : Bool) : Bool :=
  desvanecidosIndicios || sobreseidoOInocente || caducada || nulidadMedida

/-- Art. 537: sustitución de prisión preventiva (`90` días postparto + `90` si cuidado especial; `> 65` años; exclusión domicilio víctima). -/
def diasPostpartoSustitucionArt537 : Dias := ⟨90⟩
def diasExtensionCuidadosHijoArt537 : Dias := ⟨90⟩
def edadMayorSustitucionAniosArt537 : Anios := ⟨65⟩

def procedeSustitucionPrisionPreventivaArt537
    (embarazadaODiasPostparto : Dias)
    (hijoRequiereCuidadosEspeciales : Bool)
    (estaEmbarazadaORecienParida : Bool)
    (edad : Anios)
    (enfermedadOCatastroficaODiscapacidadSevera fuerzaSeguridadEnDeberLegal : Bool)
    (esDelitoSexualOVIFMismoDomicilioVictima : Bool) : Bool :=
  if esDelitoSexualOVIFMismoDomicilioVictima then false
  else
    let limPostparto :=
      if hijoRequiereCuidadosEspeciales then
        diasPostpartoSustitucionArt537.valor + diasExtensionCuidadosHijoArt537.valor
      else diasPostpartoSustitucionArt537.valor
    (estaEmbarazadaORecienParida && embarazadaODiasPostparto.valor ≤ limPostparto) ||
    edad.valor > edadMayorSustitucionAniosArt537.valor ||
    enfermedadOCatastroficaODiscapacidadSevera ||
    fuerzaSeguridadEnDeberLegal

/-- Art. 538 y Art. 540: suspensión por caución y exigencia de audiencia oral motivada para prisión preventiva. -/
def suspendePrisionPorCaucionEnAudienciaArt538_540 (caucionRendida resolucionEnAudienciaOralMotivada : Bool) : Bool :=
  caucionRendida && resolucionEnAudienciaOralMotivada

/-- Art. 539: prohibición absoluta de prisión preventiva (`≤ 1` año, ejercicio privado o contravención). -/
def prohibidaPrisionPreventivaArt539
    (esEjercicioPrivado esContravencion : Bool) (penaMaximaAnios : Anios) : Bool :=
  esEjercicioPrivado || esContravencion || penaMaximaAnios.valor ≤ umbralPenaPrisionPreventivaAniosArt534.valor

/-- Art. 542: efectos del incumplimiento de medida cautelar no privativa o medida de protección. -/
def consecuenciaIncumplimientoMedidaArt542
    (incumpleNoPrivativa incumpleProteccion esEmbarazada : Bool) : Bool × Bool × Bool :=
  (incumpleNoPrivativa, incumpleProteccion, incumpleNoPrivativa && esEmbarazada)

/-- Art. 544: inadmisibilidad de caución (víctima vulnerable, pena máxima `> 5` años, ejecución previa, delitos graves o reincidencia). -/
def maxPenaCaucionAniosArt544 : Anios := ⟨5⟩

def esAdmisibleCaucionArt544
    (penaMaximaAnios : Anios)
    (victimaVulnerable ocasionoEjecucionCaucion delitoGraveVidaSecuestroVIFSexual condenadoPrevioMismoBien : Bool) :
    Bool :=
  !(victimaVulnerable ||
    penaMaximaAnios.valor > maxPenaCaucionAniosArt544.valor ||
    ocasionoEjecucionCaucion ||
    delitoGraveVidaSecuestroVIFSexual ||
    condenadoPrevioMismoBien)

/-- Art. 545 y Art. 546: trámite en audiencia, sustitución manteniendo monto y prohibición de nuevo gravamen registral. -/
def permiteNuevoGravamenBienEnCaucionArt546 (vigenteCaucionRegistrada : Bool) : Bool :=
  !vigenteCaucionRegistrada

/-- Art. 547: ejecución de caución y plazo máximo de `10` días para que el garante presente al procesado. -/
def plazoPresentacionGaranteDiasArt547 : Dias := ⟨10⟩

def evaluarEjecucionCaucionArt547
    (comparecioAJuicio rendidaPorGarante : Bool) (diasTranscurridosGarante : Dias) :
    EstadoEjecucionCaucionArt547 :=
  if comparecioAJuicio then .vigente
  else if !rendidaPorGarante then .ejecutadaParaReparacion
  else if diasTranscurridosGarante.valor ≤ plazoPresentacionGaranteDiasArt547.valor then .enPlazoGarante
  else .ejecutadaParaReparacion

/-- Art. 548: cancelación y devolución de la caución en las 6 causales taxativas. -/
def debeCancelarYDevolverCaucionArt548
    (garantePideYPresenta sobreseimientoOAbsolutoria muerteProcesado
     condenaNoPrivativaConReparacion revocadaPrision prescripcionAccion : Bool) : Bool :=
  garantePideYPresenta || sobreseimientoOAbsolutoria || muerteProcesado ||
  condenaNoPrivativaConReparacion || revocadaPrision || prescripcionAccion

/-- Art. 550 y Art. 550.1: prelación de medida cautelar judicial sobre administrativo y suspensión de contratación en peculado. -/
def prelacionMedidaCautelarJudicialArt550_550_1
    (esPeculadoEvadiendoContratacion informeUrgenteCGE : Bool) : Bool × Bool :=
  (true, esPeculadoEvadiendoContratacion && informeUrgenteCGE)

/-- Art. 551: resolución en audiencia oral de inmovilización en plazo perentorio de `24` horas. -/
def plazoInmovilizacionAudienciaHorasArt551 : Horas := ⟨24⟩

def cumplePlazoInmovilizacionArt551 (horasHastaResolucion : Horas) (enAudienciaContradictoria : Bool) : Bool :=
  enAudienciaContradictoria && horasHastaResolucion.valor ≤ plazoInmovilizacionAudienciaHorasArt551.valor

/-- Art. 552 y Art. 552.1: congelamiento por lista del Consejo de Seguridad ONU y comiso internacional. -/
def procedeCongelamientoONUArt552 (figuraEnListaConsejoSeguridadONU : Bool) : Bool :=
  figuraEnListaConsejoSeguridadONU

def procedeComisoExtranjeroArt552_1 (sentenciaCondenatoriaEjecutoriadaConComiso : Bool) : Bool :=
  sentenciaCondenatoriaEjecutoriadaConComiso

/-- Art. 553: levantamiento exclusivo o acceso parcial a activos inmovilizados preventivamente. -/
def procedeLevantarOAccederInmovilizadoArt553
    (excluidoDeListaONU derechoTerceroBuenaFe gastosBasicosOExtraordinariosONU : Bool) : Bool :=
  excluidoDeListaONU || derechoTerceroBuenaFe || gastosBasicosOExtraordinariosONU

/-- Art. 555 y Art. 556: monto de retención/prohibición de enajenar al ir a juicio (multa + reparación integral). -/
def montoRetencionJuicioArt555 (multaCtvs reparacionIntegralCtvs : CentavosUSD) : CentavosUSD :=
  ⟨multaCtvs.valor + reparacionIntegralCtvs.valor⟩

/-- Art. 557: distribución porcentual del fondo de bienes incautados (`60 %` reparación, `20 %` seguridad, `20 %` política criminal). -/
def bpsReparacionArt557 : PuntosBase := ⟨6000⟩
def bpsSeguridadArt557 : PuntosBase := ⟨2000⟩
def bpsPoliticaCriminalArt557 : PuntosBase := ⟨2000⟩

def distribuirFondoIncautacionArt557 (fondoTotalCtvs : CentavosUSD) (esGastoCorriente : Bool) :
    Option DistribucionFondoArt557 :=
  if esGastoCorriente then none
  else
    some
      { reparacionIntegral := ⟨aplicarPuntosBase fondoTotalCtvs.valor bpsReparacionArt557⟩
      , fuerzaPublicaYCSVP := ⟨aplicarPuntosBase fondoTotalCtvs.valor bpsSeguridadArt557⟩
      , politicaCriminal := ⟨aplicarPuntosBase fondoTotalCtvs.valor bpsPoliticaCriminalArt557⟩
      }

/-- Art. 557.3: término máximo de `30` días para determinar procedencia de identificador especial de vehículo incautado. -/
def terminoRemarcadoVehiculoDiasArt557_3 : Dias := ⟨30⟩

def procedeRemarcadoVehiculoIncautadoArt557_3
    (periciasConcluidas : Bool) (diasDesdeSolicitud : Dias) (noComprometePruebaYCadena : Bool) : Bool :=
  periciasConcluidas && noComprometePruebaYCadena &&
  diasDesdeSolicitud.valor ≤ terminoRemarcadoVehiculoDiasArt557_3.valor

/-- Art. 557.4: responsabilidad del titular por gastos de custodia tras vencimiento del término de retiro. -/
def gastosCustodiaACargoTitularArt557_4 (vencidoTerminoRetiro gastosJustificados : Bool) : Bool :=
  vencidoTerminoRetiro && gastosJustificados

/-- Art. 557.5: venta anticipada (`90` días sin titular -> `3` avisos en `30` días -> `30` días) y abandono (`30` días sin retiro). -/
def diasEsperaTitularIncautacionArt557_5 : Dias := ⟨90⟩
def avisosPublicacionIncautacionArt557_5 : Nat := 3
def terminoPublicacionYRetiroDiasArt557_5 : Dias := ⟨30⟩

def evaluarBienIncautadoArt557_5
    (ordenDevolucionEjecutoriadaConAdvertencia : Bool)
    (diasDesdeNotificacionRetiro diasDesdeIncautacion : Dias)
    (titularComparecio : Bool)
    (avisosPublicados : Nat)
    (diasDesdeUltimoAviso : Dias) : EstadoBienIncautadoArt557_5 :=
  if ordenDevolucionEjecutoriadaConAdvertencia then
    if diasDesdeNotificacionRetiro.valor > terminoPublicacionYRetiroDiasArt557_5.valor then .procedeDeclaratoriaAbandono
    else .enCustodia
  else if titularComparecio then .enCustodia
  else if diasDesdeIncautacion.valor ≤ diasEsperaTitularIncautacionArt557_5.valor then .enCustodia
  else if avisosPublicados < avisosPublicacionIncautacionArt557_5 then .publicarTresAvisos
  else if diasDesdeUltimoAviso.valor > terminoPublicacionYRetiroDiasArt557_5.valor then .procedeVentaAnticipada
  else .enCustodia

/-- Art. 557.6 y Art. 557.7: entrega de hidrocarburos a EP PETROECUADOR y custodia especial por entidad acreditada. -/
def entregaHidrocarburoOEspecialArt557_6_7 (esHidrocarburo diligenciasProbatoriasPracticadas : Bool) : Bool :=
  if esHidrocarburo then diligenciasProbatoriasPracticadas else true

/-- Art. 558: tratamiento para hijos menores de `18` años y parte policial de violencia en `24` horas. -/
def edadLimiteHijosTratamientoAniosArt558 : Anios := ⟨18⟩
def plazoPartePolicialViolenciaHorasArt558 : Horas := ⟨24⟩

def cumpleReglasMedidaProteccionArt558 (edadHijo : Anios) (horasPartePolicial : Horas) : Bool × Bool :=
  (edadHijo.valor < edadLimiteHijosTratamientoAniosArt558.valor,
   horasPartePolicial.valor ≤ plazoPartePolicialViolenciaHorasArt558.valor)

/-- Art. 558.1 y Art. 559: apoyo provisional de subsistencia en género (`< 21` años o discapacidad sin límite) y dispositivo electrónico. -/
def edadMaxApoyoSubsistenciaAniosArt558_1 : Anios := ⟨21⟩

def procedeApoyoSubsistenciaGeneroArt558_1 (edadHijo : Anios) (tieneDiscapacidad : Bool) : Bool :=
  tieneDiscapacidad || edadHijo.valor < edadMaxApoyoSubsistenciaAniosArt558_1.valor

/-- Art. 560 y Art. 561: oralidad, actuaciones escritas obligatorias y actas resumen no literales. -/
def cumpleFormaEscritaYActaResumenArt560_561 (transcripcionTextualCompleta : Bool) : Bool :=
  !transcripcionTextualCompleta

/-- Art. 562: publicidad de audiencias y reserva obligatoria en delitos sexuales, VIF y estructura del Estado. -/
def esAudienciaReservadaArt562 (esSexualVIFOEstructuraEstado : Bool) : Bool :=
  esSexualVIFOEstructuraEstado

/-- Art. 563: notificación de sentencia escrita dentro de `10` días y suspensión por inasistencia o fuga. -/
def plazoNotificacionSentenciaEscritaDiasArt563 : Dias := ⟨10⟩

def evaluarReglasAudienciaArt563
    (diasNotificacionSentencia : Dias) (inasistenciaProcesadoODefensor procesadoProfugo : Bool) : Bool × Bool :=
  (diasNotificacionSentencia.valor ≤ plazoNotificacionSentenciaEscritaDiasArt563.valor,
   inasistenciaProcesadoODefensor || procesadoProfugo)

/-- Art. 564 y Art. 565: dirección judicial, lenguaje claro y validez de audiencias telemáticas. -/
def esValidaAudienciaTelematicaArt565 (comunicacionSimultaneaFidedigna comunicacionPrivadaConDefensor : Bool) : Bool :=
  comunicacionSimultaneaFidedigna && comunicacionPrivadaConDefensor

/-- Art. 566 y Art. 567: medidas de restricción a petición motivada o excepcional de oficio (NNA / peligro / DO). -/
def procedeRestriccionAudienciaArt566_567 (peticionExplicadaEnAudiencia causalExcepcionalNecesaria : Bool) : Bool :=
  peticionExplicadaEnAudiencia || causalExcepcionalNecesaria

/-- Art. 568: suspensión de audiencia máximo `5` días y receso mismo día hasta `2` horas. -/
def maxSuspensionAudienciaDiasArt568 : Dias := ⟨5⟩
def maxRecesoAudienciaHorasArt568 : Horas := ⟨2⟩

def cumplenPlazosSuspensionYRecesoArt568 (diasReanudacion : Dias) (horasRecesoMismoDia : Horas) : Bool :=
  diasReanudacion.valor ≤ maxSuspensionAudienciaDiasArt568.valor &&
  horasRecesoMismoDia.valor ≤ maxRecesoAudienciaHorasArt568.valor

/-- Art. 569: procedencia de objeción fundada (excluye pregunta sugestiva salvo contrainterrogatorio y peritos en su área). -/
def procedeObjecionAudienciaArt569
    (pruebaIlegalOImpertinente comentarioSilencioOVictima esSugestivaFueraContrainterrogatorio : Bool) : Bool :=
  pruebaIlegalOImpertinente || comentarioSilencioOVictima || esSugestivaFueraContrainterrogatorio

/-- Art. 570: reglas especiales de violencia de género (investigación como presunto femicidio y opinión obligatoria adolescente). -/
def esObligatoriaOpinionApellidoAdolescenteArt570 (esAdolescente manifiestamentePerjudicial : Bool) : Bool :=
  esAdolescente && !manifiestamentePerjudicial

/-- Art. 571: remisión inmediata del expediente por incompetencia en razón de fuero, territorio o grados. -/
def debeRemitirPorIncompetenciaArt571 (incompetenteFueroTerritorioOGrados : Bool) : Bool :=
  incompetenteFueroTerritorioOGrados

/-- Art. 572: causales de excusa/recusación (`4`to consanguinidad, `2`do afinidad, `2` años civil, `5` años penal, `3`x demora). -/
def maxConsanguinidadExcusaArt572 : Nat := 4
def maxAfinidadExcusaArt572 : Nat := 2
def plazoJuicioCivilPrevioAniosArt572 : Anios := ⟨2⟩
def plazoJuicioPenalPrevioAniosArt572 : Anios := ⟨5⟩
def multiplicadorDemoraExcusaArt572 : Nat := 3

def procedeExcusaORecusacionArt572
    (gradoConsanguinidad gradoAfinidad : Nat)
    (tipoJuicioPrevio : TipoJuicioPrevioArt572)
    (aniosDesdeJuicioPrevio : Anios)
    (tiempoTranscurridoProcesoDias plazoLegalSustanciacionDias : Dias) : Bool :=
  let porParentesco :=
    (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxConsanguinidadExcusaArt572) ||
    (gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxAfinidadExcusaArt572)
  let porJuicioPrevio :=
    match tipoJuicioPrevio with
    | .ninguno => false
    | .civil => aniosDesdeJuicioPrevio.valor ≤ plazoJuicioCivilPrevioAniosArt572.valor
    | .penal => aniosDesdeJuicioPrevio.valor ≤ plazoJuicioPenalPrevioAniosArt572.valor
  let porDemoraTriple :=
    plazoLegalSustanciacionDias.valor > 0 &&
    tiempoTranscurridoProcesoDias.valor > multiplicadorDemoraExcusaArt572 * plazoLegalSustanciacionDias.valor
  porParentesco || porJuicioPrevio || porDemoraTriple

/-- Art. 573: días y horas hábiles salvo interposición y fundamentación de recursos. -/
def esHabilDiaYHoraNoLaboralArt573 (esInterposicionOFundamentacionRecurso : Bool) : Bool :=
  !esInterposicionOFundamentacionRecurso

/-- Art. 574: funcionamiento permanente de justicia penal para infracciones flagrantes (`24` horas / `7` días). -/
def horasTurnoFlagranciaArt574 : Horas := ⟨24⟩
def diasTurnoFlagranciaArt574 : Dias := ⟨7⟩

def cumpleTurnoFlagranciaArt574 (horasCubiertas : Horas) (diasCubiertos : Dias) : Bool :=
  horasCubiertas.valor == horasTurnoFlagranciaArt574.valor &&
  diasCubiertos.valor == diasTurnoFlagranciaArt574.valor

/-- Art. 575: anticipación mínima de notificación (`72`h general salvo flagrancia; `24`h tras detención para formulación de cargos). -/
def anticipacionAudienciaGeneralHorasArt575 : Horas := ⟨72⟩
def anticipacionDetencionCargosHorasArt575 : Horas := ⟨24⟩

def cumpleAnticipacionNotificacionArt575
    (esFlagrancia trasDetencionInvestigativa : Bool) (horasAnticipacion : Horas) : Bool :=
  if esFlagrancia then true
  else if trasDetencionInvestigativa then horasAnticipacion.valor ≥ anticipacionDetencionCargosHorasArt575.valor
  else horasAnticipacion.valor ≥ anticipacionAudienciaGeneralHorasArt575.valor

/-- Art. 576: derecho a copias electrónicas o físicas certificadas salvo actuaciones reservadas. -/
def procedeEntregaCopiasArt576 (esSujetoProcesal esActuacionReservada : Bool) : Bool :=
  esSujetoProcesal && !esActuacionReservada

/-- Art. 517: exhibido el original y realizado el peritaje, en acción pública la Fiscalía solicita
    audiencia de formulación de cargos; en acción privada la víctima puede presentar querella. -/
def tramiteTrasPeritajeAudiovisualArt517 (exhibidoOriginal realizadoPeritaje esEjercicioPublico : Bool) : Option String :=
  if !(exhibidoOriginal && realizadoPeritaje) then none
  else if esEjercicioPublico then some "solicitar_formulacion_cargos_fiscal"
  else some "presentar_querella_privada"

/-- Art. 545: la caución y su sustitución se tramitan y fijan exclusivamente en audiencia oral motivada. -/
def tramiteFijacionCaucionArt545 (resueltoEnAudienciaOral caucionAdmisible : Bool) : Bool :=
  resueltoEnAudienciaOral && caucionAdmisible

/-- Art. 556: prohibición temporal de transferir, convertir, enajenar o mover fondos/activos bajo custodia competente. -/
def procedeInmovilizacionTemporalActivosArt556 (ordenJuzgadorCompetente bajoCustodiaCompetente : Bool) : Bool :=
  ordenJuzgadorCompetente && bajoCustodiaCompetente

/-- Art. 559: medidas de garantía de cumplimiento (auxilio policial, dispositivos electrónicos o Sistema de Protección). -/
def medidasGarantiaProteccionArt559 (auxilioPolicial dispositivoElectronico sistemaProteccion : Bool) : Bool :=
  auxilioPolicial || dispositivoElectronico || sistemaProteccion

/-- Art. 564: dirección judicial de audiencias con control de tiempos, lenguaje claro y decisión motivada en audiencia. -/
def direccionAudienciaValidaArt564 (controlTiemposYDebate lenguajeClaro decisionEnAudiencia : Bool) : Bool :=
  controlTiemposYDebate && lenguajeClaro && decisionEnAudiencia

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva de las 99 unidades del Bloque06
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-484-1", categoria := .regla_determinista, resumen := "Compras controladas dispuestas por Fiscalía y ejecutadas exclusivamente por agente encubierto o virtual.", funcionesAsociadas := ["esValidaCompraControladaArt484_1"] }
  , { unidadId := "art-485", categoria := .regla_determinista, resumen := "Circulación controlada de remesas o envíos ilícitos bajo vigilancia de la unidad especializada fiscal.", funcionesAsociadas := ["procedeControlRemesaIlicitaArt485"] }
  , { unidadId := "art-486", categoria := .regla_derrotable, resumen := "Entregas vigiladas en delincuencia organizada, suspensión ante riesgo vital y subsistencia del delito.", funcionesAsociadas := ["evaluarEntregaVigiladaArt486"] }
  , { unidadId := "art-487", categoria := .regla_determinista, resumen := "Secreto estricto y exclusión del expediente judicial en operaciones encubiertas y entregas vigiladas.", funcionesAsociadas := ["debeMantenerSecretoOperacionEspecialArt487"] }
  , { unidadId := "art-488", categoria := .regla_determinista, resumen := "Solicitud directa y recíproca de elementos probatorios con autoridades extranjeras.", funcionesAsociadas := ["procedeSolicitudDirectaExtranjeraArt488"] }
  , { unidadId := "art-489", categoria := .regla_determinista, resumen := "Comunicación reservada al juzgador cuando un agente encubierto resulte procesado por su actuación.", funcionesAsociadas := ["debeComunicarCalidadAgenteEncubiertoArt489"] }
  , { unidadId := "art-490", categoria := .regla_determinista, resumen := "Reserva judicial de técnicas de investigación durante los plazos legales a pedido fiscal.", funcionesAsociadas := ["procedeReservaTecnicaInvestigacionArt490"] }
  , { unidadId := "art-491", categoria := .definicion, resumen := "Definición legal de cooperación eficaz como suministro verídico y comprobable de datos o bienes.", funcionesAsociadas := [] }
  , { unidadId := "art-492", categoria := .regla_determinista, resumen := "Verificación judicial de cooperación eficaz y límite máximo de la pena acordada.", funcionesAsociadas := ["aplicaTopeAcuerdoCooperacionArt492"] }
  , { unidadId := "art-493", categoria := .regla_derrotable, resumen := "Beneficio de pena mínima en cooperación eficaz (20 % general; 10 % alta relevancia y cúpula).", funcionesAsociadas := ["penaMinimaCooperacionEficazArt493"] }
  , { unidadId := "art-493-1", categoria := .regla_mixta, resumen := "Cooperación eficaz en delincuencia organizada (7 % del mínimo, piso de 1 año, exclusiones de vida/NNA y cúpula).", funcionesAsociadas := ["penaMinimaCooperacionGDOArt493_1"] }
  , { unidadId := "art-494", categoria := .regla_determinista, resumen := "Reserva y medidas cautelares/protección para cooperadores eficaces incluso tras finalizar el proceso.", funcionesAsociadas := ["procedeProteccionYReservaCooperadorArt494"] }
  , { unidadId := "art-495", categoria := .regla_determinista, resumen := "Definición de informante, carencia de valor probatorio e insuficiencia para detener por sí sola.", funcionesAsociadas := ["eficaciaInformanteArt495"] }
  , { unidadId := "art-496", categoria := .no_operativa, resumen := "Cláusula facultativa de investigaciones conjuntas internacionales contra delincuencia organizada transnacional.", funcionesAsociadas := [] }
  , { unidadId := "art-497", categoria := .regla_determinista, resumen := "Asistencia investigativa directa con órganos extranjeros e incorporación probatoria en juicio.", funcionesAsociadas := ["procedeAsistenciaInvestigativaExtranjeraArt497"] }
  , { unidadId := "art-498", categoria := .definicion, resumen := "Enumeración taxativa de los medios de prueba (documento, testimonio, pericia).", funcionesAsociadas := [] }
  , { unidadId := "art-499", categoria := .regla_derrotable, resumen := "Reglas de prueba documental (no coerción, pertinencia, copias certificadas y contenido digital).", funcionesAsociadas := ["esAdmisiblePruebaDocumentalArt499"] }
  , { unidadId := "art-500", categoria := .regla_determinista, resumen := "Definición de contenido digital y reglas forenses de recolección volátil, no volátil y cadena de custodia.", funcionesAsociadas := ["cumpleRecoleccionContenidoDigitalArt500"] }
  , { unidadId := "art-501", categoria := .definicion, resumen := "Definición procesal de testimonio.", funcionesAsociadas := [] }
  , { unidadId := "art-502", categoria := .regla_mixta, resumen := "Reglas del testimonio (exención hasta 4to consanguinidad y 2do afinidad salvo VIF/sexual/género, preguntas sugestivas).", funcionesAsociadas := ["puedeEximirseDeclararParentescoArt502", "esAdmisiblePreguntaTestimonialArt502"] }
  , { unidadId := "art-503", categoria := .regla_derrotable, resumen := "Testimonio de terceros, reserva del secreto profesional y programación diaria ante > 20 testigos/peritos.", funcionesAsociadas := ["evaluarComparecenciaTestigosArt503"] }
  , { unidadId := "art-504", categoria := .regla_determinista, resumen := "Declaración única por medios técnicos adecuados para NNA, personas con discapacidad y adultos mayores.", funcionesAsociadas := ["procedeDeclaracionProtegidaUnicaArt504"] }
  , { unidadId := "art-505", categoria := .regla_determinista, resumen := "Obligación de sustentación oral de peritajes e interrogatorio en juicio.", funcionesAsociadas := ["requiereSustentacionOralPeritoArt505"] }
  , { unidadId := "art-506", categoria := .regla_determinista, resumen := "Detención de testigo por falso testimonio o perjurio y remisión al fiscal.", funcionesAsociadas := ["procedeDetencionPorPerjurioArt506"] }
  , { unidadId := "art-507", categoria := .regla_derrotable, resumen := "Testimonio voluntario de la persona procesada sin juramento ni coacción bajo sanción de nulidad.", funcionesAsociadas := ["esValidoTestimonioProcesadoArt507"] }
  , { unidadId := "art-508", categoria := .regla_determinista, resumen := "Versión del investigado o procesado previo aviso de silencio, sin coacción y con defensa.", funcionesAsociadas := ["esValidaVersionInvestigadoArt508"] }
  , { unidadId := "art-509", categoria := .regla_determinista, resumen := "Subsistencia de la carga probatoria fiscal aun ante autoinculpación en versión o testimonio.", funcionesAsociadas := ["subsisteCargaProbatoriaFiscalArt509"] }
  , { unidadId := "art-510", categoria := .regla_determinista, resumen := "Recepción del testimonio de la víctima sin confrontación visual y con acompañamiento especializado.", funcionesAsociadas := ["procedeRecepcionProtegidaVictimaArt510"] }
  , { unidadId := "art-511", categoria := .regla_derrotable, resumen := "Requisitos de peritos, prohibición de recusación e invalidez del informe por inhabilidad o excusa comprobada.", funcionesAsociadas := ["tieneValorInformePericialArt511"] }
  , { unidadId := "art-512", categoria := .no_operativa, resumen := "Norma introductoria de remisión general para delitos mediante medios de comunicación social.", funcionesAsociadas := [] }
  , { unidadId := "art-513", categoria := .regla_derrotable, resumen := "Responsabilidad subsidiaria de directores/editores/propietarios del medio si ocultan autor o es desconocido.", funcionesAsociadas := ["respondeDirectorMedioArt513"] }
  , { unidadId := "art-514", categoria := .regla_determinista, resumen := "Obligación de radio y televisión de remitir filmes o grabaciones en plazo de 3 días.", funcionesAsociadas := ["cumpleRemisionMaterialMedioArt514"] }
  , { unidadId := "art-515", categoria := .regla_determinista, resumen := "Requerimiento fiscal previo sobre identidad del autor y entrega de material audiovisual.", funcionesAsociadas := ["procedeRequerimientoPrevioMedioArt515"] }
  , { unidadId := "art-516", categoria := .regla_determinista, resumen := "Suplencia del original de radiodifusión o televisión mediante transcripción judicial.", funcionesAsociadas := ["puedeSuplirOriginalConTranscripcionArt516"] }
  , { unidadId := "art-517", categoria := .regla_determinista, resumen := "Trámite de formulación de cargos o querella tras exhibición y peritaje del material.", funcionesAsociadas := ["tramiteTrasPeritajeAudiovisualArt517"] }
  , { unidadId := "art-518", categoria := .regla_determinista, resumen := "Aplicación por el juzgador de las reglas de medios de comunicación en ejercicio privado.", funcionesAsociadas := ["correspondeAJuzgadorReglaMedioArt518"] }
  , { unidadId := "art-519", categoria := .definicion, resumen := "Finalidades procesales y tutelares de las medidas cautelares y de protección.", funcionesAsociadas := [] }
  , { unidadId := "art-520", categoria := .regla_derrotable, resumen := "Reglas generales de imposición de medidas (exclusión cautelar en contravenciones; obligatoriedad sexual/femicidio).", funcionesAsociadas := ["procedeOrdenarMedidaArt520"] }
  , { unidadId := "art-521", categoria := .regla_derrotable, resumen := "Sustitución, revocatoria o suspensión de medidas por hechos nuevos o vencimiento del plazo constitucional.", funcionesAsociadas := ["procedeModificarORevocarMedidaArt521"] }
  , { unidadId := "art-522", categoria := .definicion, resumen := "Catálogo de 6 medidas cautelares personales y prioridad sobre la privación de libertad.", funcionesAsociadas := ["esMedidaNoPrivativaPrioritariaArt522"] }
  , { unidadId := "art-523", categoria := .regla_determinista, resumen := "Prohibición de salida del país, retención y devolución inmediata de pasaporte al cesar la medida.", funcionesAsociadas := ["debeDevolverPasaporteArt523"] }
  , { unidadId := "art-524", categoria := .regla_determinista, resumen := "Control de presentación periódica y aviso obligatorio al juzgador dentro de 48 horas.", funcionesAsociadas := ["informePresentacionEnPlazoArt524"] }
  , { unidadId := "art-525", categoria := .regla_determinista, resumen := "Control judicial del arresto domiciliario y uso obligatorio de dispositivo electrónico.", funcionesAsociadas := ["reglasArrestoDomiciliarioArt525"] }
  , { unidadId := "art-526", categoria := .regla_determinista, resumen := "Aprehensión en delito flagrante de acción pública y entrega inmediata a la Policía Nacional.", funcionesAsociadas := ["procedeAprehensionFlagranciaArt526"] }
  , { unidadId := "art-527", categoria := .regla_mixta, resumen := "Supuestos de flagrancia y límite máximo de 48 horas para persecución ininterrumpida.", funcionesAsociadas := ["configuraFlagranciaArt527"] }
  , { unidadId := "art-528", categoria := .regla_derrotable, resumen := "Aprehensión fuera de flagrancia en fuga de CRS o prófugo con prisión preventiva/condena.", funcionesAsociadas := ["procedeAprehensionSinFlagranciaArt528"] }
  , { unidadId := "art-530", categoria := .regla_determinista, resumen := "Orden escrita de detención motivada a pedido fiscal sin audiencia para fines investigativos o comparecencia.", funcionesAsociadas := ["procedeOrdenDetencionYBoletaValidaArt530_531"] }
  , { unidadId := "art-531", categoria := .regla_determinista, resumen := "Requisitos formales de la boleta de detención y entrega a la Policía Nacional.", funcionesAsociadas := ["procedeOrdenDetencionYBoletaValidaArt530_531"] }
  , { unidadId := "art-532", categoria := .regla_derrotable, resumen := "Límite de 24h de detención, prohibición por solo daños en tránsito y retención vehicular hasta 72h.", funcionesAsociadas := ["evaluarPlazosDetencionYRetencionArt532"] }
  , { unidadId := "art-533", categoria := .regla_determinista, resumen := "Deber de informar derechos, aviso a defensor/familiar/consular y exhibición visible.", funcionesAsociadas := ["cumpleGarantiasDetencionArt533_533_1"] }
  , { unidadId := "art-533-1", categoria := .regla_determinista, resumen := "Permanencia del detenido en zonas especiales distintas a las zonas de aseguramiento.", funcionesAsociadas := ["cumpleGarantiasDetencionArt533_533_1"] }
  , { unidadId := "art-534", categoria := .regla_mixta, resumen := "Requisitos concurrentes de prisión preventiva de última ratio (pena > 1 año y exclusión de parte policial).", funcionesAsociadas := ["procedePrisionPreventivaArt534"] }
  , { unidadId := "art-535", categoria := .regla_determinista, resumen := "Revocatoria de prisión preventiva por desvanecimiento, sobreseimiento, caducidad o nulidad.", funcionesAsociadas := ["debeRevocarPrisionPreventivaArt535"] }
  , { unidadId := "art-537", categoria := .regla_mixta, resumen := "Sustitución por arresto domiciliario (90+90 días postparto, > 65 años, enfermedad, fuerza pública; exclusión VIF/sexual).", funcionesAsociadas := ["procedeSustitucionPrisionPreventivaArt537"] }
  , { unidadId := "art-538", categoria := .regla_determinista, resumen := "Suspensión de prisión preventiva por rendición de caución.", funcionesAsociadas := ["suspendePrisionPorCaucionEnAudienciaArt538_540"] }
  , { unidadId := "art-539", categoria := .regla_determinista, resumen := "Prohibición de prisión preventiva en acción privada, contravenciones y penas que no excedan de 1 año.", funcionesAsociadas := ["prohibidaPrisionPreventivaArt539"] }
  , { unidadId := "art-540", categoria := .regla_determinista, resumen := "Adopción motivada de la prisión preventiva en audiencia oral, pública y contradictoria.", funcionesAsociadas := ["suspendePrisionPorCaucionEnAudienciaArt538_540"] }
  , { unidadId := "art-542", categoria := .regla_determinista, resumen := "Efectos de incumplimiento de cautelares y de protección; cumplimiento separado de embarazadas.", funcionesAsociadas := ["consecuenciaIncumplimientoMedidaArt542"] }
  , { unidadId := "art-543", categoria := .definicion, resumen := "Definición y modalidades patrimoniales admisibles de la caución.", funcionesAsociadas := [] }
  , { unidadId := "art-544", categoria := .regla_mixta, resumen := "Inadmisibilidad de caución (víctima vulnerable, pena > 5 años, ejecución previa, delitos graves o reincidencia).", funcionesAsociadas := ["esAdmisibleCaucionArt544"] }
  , { unidadId := "art-545", categoria := .regla_determinista, resumen := "Trámite en audiencia para fijar y sustituir modalidad de caución y responsabilidad judicial.", funcionesAsociadas := ["tramiteFijacionCaucionArt545"] }
  , { unidadId := "art-546", categoria := .regla_determinista, resumen := "Formas documentales de caución y prohibición registral de inscribir nuevos gravámenes.", funcionesAsociadas := ["permiteNuevoGravamenBienEnCaucionArt546"] }
  , { unidadId := "art-547", categoria := .regla_determinista, resumen := "Ejecución de caución ante incomparecencia a juicio y plazo máximo de 10 días al garante.", funcionesAsociadas := ["evaluarEjecucionCaucionArt547"] }
  , { unidadId := "art-548", categoria := .regla_determinista, resumen := "Cancelación y devolución de caución en las 6 causales taxativas.", funcionesAsociadas := ["debeCancelarYDevolverCaucionArt548"] }
  , { unidadId := "art-549", categoria := .definicion, resumen := "Catálogo de 8 medidas cautelares reales sobre bienes, fondos y activos.", funcionesAsociadas := [] }
  , { unidadId := "art-550", categoria := .regla_determinista, resumen := "Clausura provisional, suspensión de persona jurídica, intervención y prelación judicial.", funcionesAsociadas := ["prelacionMedidaCautelarJudicialArt550_550_1"] }
  , { unidadId := "art-550-1", categoria := .regla_derrotable, resumen := "Suspensión provisional de contratación pública y pagos en peculado previo informe urgente CGE.", funcionesAsociadas := ["prelacionMedidaCautelarJudicialArt550_550_1"] }
  , { unidadId := "art-551", categoria := .regla_determinista, resumen := "Inmovilización de activos resuelta en 24 horas y destrucción o entrega minera de maquinaria.", funcionesAsociadas := ["cumplePlazoInmovilizacionArt551"] }
  , { unidadId := "art-552", categoria := .regla_determinista, resumen := "Congelamiento preventivo de activos de personas/grupos en lista del Consejo de Seguridad ONU.", funcionesAsociadas := ["procedeCongelamientoONUArt552"] }
  , { unidadId := "art-552-1", categoria := .regla_determinista, resumen := "Inmovilización y comiso de bienes en el extranjero mediante Asistencia Penal y PGE.", funcionesAsociadas := ["procedeComisoExtranjeroArt552_1"] }
  , { unidadId := "art-553", categoria := .regla_derrotable, resumen := "Causales exclusivas de levantamiento o acceso básico en inmovilización preventiva.", funcionesAsociadas := ["procedeLevantarOAccederInmovilizadoArt553"] }
  , { unidadId := "art-555", categoria := .regla_determinista, resumen := "Prohibición de enajenar y retención de cuentas al ir a juicio equivalente a multa más reparación.", funcionesAsociadas := ["montoRetencionJuicioArt555"] }
  , { unidadId := "art-556", categoria := .regla_determinista, resumen := "Prohibición temporal de transferir, convertir o mover activos bajo custodia competente.", funcionesAsociadas := ["procedeInmovilizacionTemporalActivosArt556"] }
  , { unidadId := "art-557", categoria := .regla_mixta, resumen := "Incautación, administración estatal y distribución porcentual del fondo especial (60 % / 20 % / 20 %).", funcionesAsociadas := ["distribuirFondoIncautacionArt557"] }
  , { unidadId := "art-557-3", categoria := .regla_determinista, resumen := "Identificador especial y remarcado de vehículos incautados alterados en término máximo de 30 días.", funcionesAsociadas := ["procedeRemarcadoVehiculoIncautadoArt557_3"] }
  , { unidadId := "art-557-4", categoria := .regla_determinista, resumen := "Destino de frutos de administración e imputación de gastos tras vencimiento del término de retiro.", funcionesAsociadas := ["gastosCustodiaACargoTitularArt557_4"] }
  , { unidadId := "art-557-5", categoria := .regla_determinista, resumen := "Venta anticipada (90 días, 3 avisos en 30 días, 30 días) y declaratoria de abandono (30 días sin retiro).", funcionesAsociadas := ["evaluarBienIncautadoArt557_5"] }
  , { unidadId := "art-557-6", categoria := .regla_determinista, resumen := "Exclusión inmobiliaria de hidrocarburos incautados y disposición final por EP PETROECUADOR.", funcionesAsociadas := ["entregaHidrocarburoOEspecialArt557_6_7"] }
  , { unidadId := "art-557-7", categoria := .regla_derrotable, resumen := "Entrega y custodia de bienes incautados con requerimientos especiales a entidad o depositario acreditado.", funcionesAsociadas := ["entregaHidrocarburoOEspecialArt557_6_7"] }
  , { unidadId := "art-558", categoria := .regla_mixta, resumen := "Catálogo de 12 medidas de protección (tratamiento hijos < 18 años y parte policial en 24h).", funcionesAsociadas := ["cumpleReglasMedidaProteccionArt558"] }
  , { unidadId := "art-558-1", categoria := .regla_derrotable, resumen := "Medidas reforzadas de violencia de género y apoyo provisional de subsistencia (< 21 años o discapacidad).", funcionesAsociadas := ["procedeApoyoSubsistenciaGeneroArt558_1"] }
  , { unidadId := "art-559", categoria := .regla_determinista, resumen := "Auxilio policial, dispositivos electrónicos y acceso directo al Sistema de Protección.", funcionesAsociadas := ["medidasGarantiaProteccionArt559"] }
  , { unidadId := "art-560", categoria := .regla_determinista, resumen := "Principio de oralidad procesal y enumeración de actuaciones que constan por escrito.", funcionesAsociadas := ["cumpleFormaEscritaYActaResumenArt560_561"] }
  , { unidadId := "art-561", categoria := .regla_determinista, resumen := "Actas resumen de audiencias con prohibición de transcripción textual y archivo técnico CJ.", funcionesAsociadas := ["cumpleFormaEscritaYActaResumenArt560_561"] }
  , { unidadId := "art-562", categoria := .regla_derrotable, resumen := "Publicidad general de audiencias y reserva en delitos sexuales, VIF y estructura del Estado.", funcionesAsociadas := ["esAudienciaReservadaArt562"] }
  , { unidadId := "art-563", categoria := .regla_mixta, resumen := "Reglas de audiencias (notificación sentencia escrita en 10 días, suspensión por inasistencia o fuga).", funcionesAsociadas := ["evaluarReglasAudienciaArt563"] }
  , { unidadId := "art-564", categoria := .regla_determinista, resumen := "Dirección judicial de audiencias, control de tiempos, lenguaje claro y decisión en audiencia.", funcionesAsociadas := ["direccionAudienciaValidaArt564"] }
  , { unidadId := "art-565", categoria := .regla_derrotable, resumen := "Audiencias telemáticas y videoconferencias garantizando inmediación y comunicación privada con defensa.", funcionesAsociadas := ["esValidaAudienciaTelematicaArt565"] }
  , { unidadId := "art-566", categoria := .regla_determinista, resumen := "Medidas de restricción de publicidad y reserva de identidad solicitadas por parte en audiencia.", funcionesAsociadas := ["procedeRestriccionAudienciaArt566_567"] }
  , { unidadId := "art-567", categoria := .regla_derrotable, resumen := "Medidas excepcionales de restricción por riesgo a NNA, imparcialidad o delincuencia organizada.", funcionesAsociadas := ["procedeRestriccionAudienciaArt566_567"] }
  , { unidadId := "art-568", categoria := .regla_determinista, resumen := "Suspensión motivada de audiencia hasta 5 días y receso mismo día hasta 2 horas.", funcionesAsociadas := ["cumplenPlazosSuspensionYRecesoArt568"] }
  , { unidadId := "art-569", categoria := .regla_derrotable, resumen := "Objeciones fundadas en audiencia (prueba ilegal, testigos de última hora, silencio, preguntas prohibidas).", funcionesAsociadas := ["procedeObjecionAudienciaArt569"] }
  , { unidadId := "art-570", categoria := .regla_derrotable, resumen := "Reglas especiales en femicidio y violencia sexual (presunto femicidio inicial y opinión adolescente).", funcionesAsociadas := ["esObligatoriaOpinionApellidoAdolescenteArt570"] }
  , { unidadId := "art-571", categoria := .regla_determinista, resumen := "Impugnación de competencia en cualquier momento procesal y remisión inmediata al competente.", funcionesAsociadas := ["debeRemitirPorIncompetenciaArt571"] }
  , { unidadId := "art-572", categoria := .regla_mixta, resumen := "Causales de excusa y recusación (4to consanguinidad, 2do afinidad, 2a civil, 5a penal, demora > 3x plazo).", funcionesAsociadas := ["procedeExcusaORecusacionArt572"] }
  , { unidadId := "art-573", categoria := .regla_derrotable, resumen := "Habilitación permanente de días y horas salvo interposición y fundamentación de recursos.", funcionesAsociadas := ["esHabilDiaYHoraNoLaboralArt573"] }
  , { unidadId := "art-574", categoria := .regla_determinista, resumen := "Horarios de investigación y audiencias; servicio continuo 24 horas / 7 días para flagrancia.", funcionesAsociadas := ["cumpleTurnoFlagranciaArt574"] }
  , { unidadId := "art-575", categoria := .regla_derrotable, resumen := "Reglas de notificación (72h audiencias salvo flagrancia, 24h cargos tras detención, protección previa).", funcionesAsociadas := ["cumpleAnticipacionNotificacionArt575"] }
  , { unidadId := "art-576", categoria := .regla_derrotable, resumen := "Derecho a copias electrónicas o físicas certificadas salvo piezas con carácter reservado.", funcionesAsociadas := ["procedeEntregaCopiasArt576"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coip_b6_cooperacion_gdo_nunca_aplica_a_vida_o_sexual_nna_art493_1 :
    ∀ (m : Meses) (cupula ok : Bool),
      penaMinimaCooperacionGDOArt493_1 m true cupula ok = .noAplica := by
  intro m cupula ok
  rfl

theorem thm_coip_b6_informante_sin_valor_probatorio_art495 :
    ∀ (soloInf : Bool),
      (eficaciaInformanteArt495 soloInf).1 = false := by
  intro soloInf
  rfl

theorem thm_coip_b6_contravenciones_nunca_admiten_prision_preventiva_art539 :
    ∀ (priv : Bool) (p : Anios),
      prohibidaPrisionPreventivaArt539 priv true p = true := by
  intro priv p
  unfold prohibidaPrisionPreventivaArt539
  simp

theorem thm_coip_b6_prision_preventiva_exige_pena_mayor_1_anio_art534 :
    ∀ (ap elem alt : Bool) (p : Anios),
      p.valor ≤ 1 →
      procedePrisionPreventivaArt534 ap p elem alt = false := by
  intro ap elem alt p hp
  unfold procedePrisionPreventivaArt534 umbralPenaPrisionPreventivaAniosArt534
  have hnot : ¬(p.valor > 1) := by omega
  simp [hnot]

theorem thm_coip_b6_caucion_inadmisible_si_pena_mayor_5_anios_art544 :
    ∀ (p : Anios) (vuln ejec grave reinc : Bool),
      p.valor > 5 →
      esAdmisibleCaucionArt544 p vuln ejec grave reinc = false := by
  intro p vuln ejec grave reinc hp
  unfold esAdmisibleCaucionArt544 maxPenaCaucionAniosArt544
  have hgt : p.valor > 5 := hp
  simp [hgt]

theorem thm_coip_b6_fondo_incautacion_prohibe_gasto_corriente_art557 :
    ∀ (monto : CentavosUSD),
      distribuirFondoIncautacionArt557 monto true = none := by
  intro monto
  rfl

theorem thm_coip_b6_fondo_incautacion_monotono_reparacion_art557 :
    ∀ (m1 m2 : CentavosUSD) (d1 d2 : DistribucionFondoArt557),
      m1.valor ≤ m2.valor →
      distribuirFondoIncautacionArt557 m1 false = some d1 →
      distribuirFondoIncautacionArt557 m2 false = some d2 →
      d1.reparacionIntegral.valor ≤ d2.reparacionIntegral.valor := by
  intro m1 m2 d1 d2 hm hd1 hd2
  unfold distribuirFondoIncautacionArt557 at hd1 hd2
  simp at hd1 hd2
  cases hd1
  cases hd2
  exact aplicarPuntosBase_monotono m1.valor m2.valor bpsReparacionArt557 hm

theorem thm_coip_b6_transito_solo_danios_prohibe_detencion_art532 :
    ∀ (hDet hRet : Horas) (ac : Bool),
      hDet.valor > 0 →
      evaluarPlazosDetencionYRetencionArt532 true hDet hRet ac = .prohibidoSoloDaniosPropiedad := by
  intro hDet hRet ac hh
  unfold evaluarPlazosDetencionYRetencionArt532
  simp [hh]

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    esValidaCompraControladaArt484_1 true true = true ∧
    esValidaCompraControladaArt484_1 true false = false ∧
    procedeControlRemesaIlicitaArt485 true true = true ∧
    procedeControlRemesaIlicitaArt485 false true = false ∧
    evaluarEntregaVigiladaArt486 true true false = (true, true, true) ∧
    evaluarEntregaVigiladaArt486 false false true = (false, false, false) ∧
    debeMantenerSecretoOperacionEspecialArt487 true = true ∧
    procedeSolicitudDirectaExtranjeraArt488 true = true ∧
    debeComunicarCalidadAgenteEncubiertoArt489 true = true ∧
    procedeReservaTecnicaInvestigacionArt490 true true = true ∧
    aplicaTopeAcuerdoCooperacionArt492 ⟨24⟩ ⟨18⟩ = ⟨18⟩ ∧
    aplicaTopeAcuerdoCooperacionArt492 ⟨12⟩ ⟨18⟩ = ⟨12⟩ ∧
    penaMinimaCooperacionEficazArt493 ⟨100⟩ false false = .noAplica ∧
    penaMinimaCooperacionEficazArt493 ⟨100⟩ true false = .penaMinimaMeses ⟨20⟩ ∧
    penaMinimaCooperacionEficazArt493 ⟨10000⟩ true false = .penaMinimaMeses ⟨2000⟩ ∧
    penaMinimaCooperacionEficazArt493 ⟨100⟩ true true = .penaMinimaMeses ⟨10⟩ ∧
    penaMinimaCooperacionEficazArt493 ⟨10000⟩ true true = .penaMinimaMeses ⟨1000⟩ ∧
    penaMinimaCooperacionGDOArt493_1 ⟨100⟩ true false true = .noAplica ∧
    penaMinimaCooperacionGDOArt493_1 ⟨100⟩ false false true = .penaMinimaMeses ⟨12⟩ ∧
    penaMinimaCooperacionGDOArt493_1 ⟨171⟩ false false true = .penaMinimaMeses ⟨12⟩ ∧
    penaMinimaCooperacionGDOArt493_1 ⟨200⟩ false false true = .penaMinimaMeses ⟨14⟩ ∧
    penaMinimaCooperacionGDOArt493_1 ⟨10000⟩ false false true = .penaMinimaMeses ⟨700⟩ ∧
    procedeProteccionYReservaCooperadorArt494 true = (true, true) ∧
    eficaciaInformanteArt495 true = (false, false) ∧
    eficaciaInformanteArt495 false = (false, true) ∧
    procedeAsistenciaInvestigativaExtranjeraArt497 true true = true ∧
    esAdmisiblePruebaDocumentalArt499 false true true = true ∧
    cumpleRecoleccionContenidoDigitalArt500 true true true = true ∧
    puedeEximirseDeclararParentescoArt502 0 0 false false false = false ∧
    puedeEximirseDeclararParentescoArt502 1 0 false false false = true ∧
    puedeEximirseDeclararParentescoArt502 4 0 false false false = true ∧
    puedeEximirseDeclararParentescoArt502 5 0 false false false = false ∧
    puedeEximirseDeclararParentescoArt502 0 1 false false false = true ∧
    puedeEximirseDeclararParentescoArt502 0 2 false false false = true ∧
    puedeEximirseDeclararParentescoArt502 0 3 false false false = false ∧
    esAdmisiblePreguntaTestimonialArt502 .sugestivaNoIntroductoria false = false ∧
    esAdmisiblePreguntaTestimonialArt502 .sugestivaNoIntroductoria true = true ∧
    esAdmisiblePreguntaTestimonialArt502 .autoincriminatoriaEnganosaCapciosaImpertinente true = false ∧
    evaluarComparecenciaTestigosArt503 20 false = (true, false) ∧
    evaluarComparecenciaTestigosArt503 21 false = (true, true) ∧
    procedeDeclaracionProtegidaUnicaArt504 1 1 = true ∧
    procedeDeclaracionProtegidaUnicaArt504 1 2 = false ∧
    requiereSustentacionOralPeritoArt505 true = true ∧
    procedeDetencionPorPerjurioArt506 true = true := by
  decide

example :
    esValidoTestimonioProcesadoArt507 false false true true = true ∧
    esValidaVersionInvestigadoArt508 true true true = true ∧
    subsisteCargaProbatoriaFiscalArt509 true = true ∧
    procedeRecepcionProtegidaVictimaArt510 true true = true ∧
    tieneValorInformePericialArt511 false true = true ∧
    respondeDirectorMedioArt513 false false = true ∧
    cumpleRemisionMaterialMedioArt514 ⟨3⟩ true = true ∧
    cumpleRemisionMaterialMedioArt514 ⟨4⟩ true = false ∧
    procedeRequerimientoPrevioMedioArt515 true true = true ∧
    puedeSuplirOriginalConTranscripcionArt516 true true = true ∧
    correspondeAJuzgadorReglaMedioArt518 true = true ∧
    procedeOrdenarMedidaArt520 false true false false = false ∧
    procedeOrdenarMedidaArt520 true true true false = true ∧
    procedeModificarORevocarMedidaArt521 true false = true ∧
    esMedidaNoPrivativaPrioritariaArt522 .arrestoDomiciliario = true ∧
    esMedidaNoPrivativaPrioritariaArt522 .prisionPreventiva = false ∧
    debeDevolverPasaporteArt523 true = true ∧
    informePresentacionEnPlazoArt524 ⟨48⟩ true = true ∧
    informePresentacionEnPlazoArt524 ⟨49⟩ true = false ∧
    informePresentacionEnPlazoArt524 ⟨0⟩ false = true ∧
    reglasArrestoDomiciliarioArt525 true = true ∧
    procedeAprehensionFlagranciaArt526 true true = true ∧
    configuraFlagranciaArt527 false false true ⟨48⟩ = true ∧
    configuraFlagranciaArt527 false false true ⟨49⟩ = false ∧
    procedeAprehensionSinFlagranciaArt528 true false true = true ∧
    procedeOrdenDetencionYBoletaValidaArt530_531 true true true = true ∧
    evaluarPlazosDetencionYRetencionArt532 false ⟨24⟩ ⟨72⟩ false = .valido ∧
    evaluarPlazosDetencionYRetencionArt532 false ⟨25⟩ ⟨72⟩ false = .excedePlazo24hDetencion ∧
    evaluarPlazosDetencionYRetencionArt532 false ⟨24⟩ ⟨73⟩ false = .excedePlazo72hVehiculo ∧
    evaluarPlazosDetencionYRetencionArt532 true ⟨1⟩ ⟨0⟩ false = .prohibidoSoloDaniosPropiedad ∧
    cumpleGarantiasDetencionArt533_533_1 true false false true = true ∧
    procedePrisionPreventivaArt534 true ⟨1⟩ true true = false ∧
    procedePrisionPreventivaArt534 true ⟨2⟩ true true = true ∧
    debeRevocarPrisionPreventivaArt535 false false true false = true ∧
    prohibidaPrisionPreventivaArt539 false false ⟨1⟩ = true ∧
    prohibidaPrisionPreventivaArt539 false false ⟨2⟩ = false := by
  decide

example :
    procedeSustitucionPrisionPreventivaArt537 ⟨90⟩ false true ⟨30⟩ false false false = true ∧
    procedeSustitucionPrisionPreventivaArt537 ⟨91⟩ false true ⟨30⟩ false false false = false ∧
    procedeSustitucionPrisionPreventivaArt537 ⟨180⟩ true true ⟨30⟩ false false false = true ∧
    procedeSustitucionPrisionPreventivaArt537 ⟨181⟩ true true ⟨30⟩ false false false = false ∧
    procedeSustitucionPrisionPreventivaArt537 ⟨0⟩ false false ⟨65⟩ false false false = false ∧
    procedeSustitucionPrisionPreventivaArt537 ⟨0⟩ false false ⟨66⟩ false false false = true ∧
    suspendePrisionPorCaucionEnAudienciaArt538_540 true true = true ∧
    consecuenciaIncumplimientoMedidaArt542 true false true = (true, false, true) ∧
    esAdmisibleCaucionArt544 ⟨5⟩ false false false false = true ∧
    esAdmisibleCaucionArt544 ⟨6⟩ false false false false = false ∧
    permiteNuevoGravamenBienEnCaucionArt546 true = false ∧
    evaluarEjecucionCaucionArt547 false true ⟨10⟩ = .enPlazoGarante ∧
    evaluarEjecucionCaucionArt547 false true ⟨11⟩ = .ejecutadaParaReparacion ∧
    debeCancelarYDevolverCaucionArt548 true false false false false false = true ∧
    prelacionMedidaCautelarJudicialArt550_550_1 true true = (true, true) ∧
    cumplePlazoInmovilizacionArt551 ⟨24⟩ true = true ∧
    cumplePlazoInmovilizacionArt551 ⟨25⟩ true = false ∧
    procedeCongelamientoONUArt552 true = true ∧
    procedeComisoExtranjeroArt552_1 true = true ∧
    procedeLevantarOAccederInmovilizadoArt553 true false false = true ∧
    montoRetencionJuicioArt555 ⟨100⟩ ⟨250⟩ = ⟨350⟩ ∧
    distribuirFondoIncautacionArt557 ⟨10000⟩ false =
      some { reparacionIntegral := ⟨6000⟩, fuerzaPublicaYCSVP := ⟨2000⟩, politicaCriminal := ⟨2000⟩ } ∧
    distribuirFondoIncautacionArt557 ⟨10000⟩ true = none ∧
    procedeRemarcadoVehiculoIncautadoArt557_3 true ⟨30⟩ true = true ∧
    procedeRemarcadoVehiculoIncautadoArt557_3 true ⟨31⟩ true = false ∧
    gastosCustodiaACargoTitularArt557_4 true true = true := by
  decide

example :
    evaluarBienIncautadoArt557_5 true ⟨30⟩ ⟨0⟩ false 0 ⟨0⟩ = .enCustodia ∧
    evaluarBienIncautadoArt557_5 true ⟨31⟩ ⟨0⟩ false 0 ⟨0⟩ = .procedeDeclaratoriaAbandono ∧
    evaluarBienIncautadoArt557_5 false ⟨0⟩ ⟨90⟩ false 0 ⟨0⟩ = .enCustodia ∧
    evaluarBienIncautadoArt557_5 false ⟨0⟩ ⟨91⟩ false 2 ⟨0⟩ = .publicarTresAvisos ∧
    evaluarBienIncautadoArt557_5 false ⟨0⟩ ⟨91⟩ false 3 ⟨30⟩ = .enCustodia ∧
    evaluarBienIncautadoArt557_5 false ⟨0⟩ ⟨91⟩ false 3 ⟨31⟩ = .procedeVentaAnticipada ∧
    entregaHidrocarburoOEspecialArt557_6_7 true true = true ∧
    entregaHidrocarburoOEspecialArt557_6_7 true false = false ∧
    cumpleReglasMedidaProteccionArt558 ⟨17⟩ ⟨24⟩ = (true, true) ∧
    cumpleReglasMedidaProteccionArt558 ⟨18⟩ ⟨25⟩ = (false, false) ∧
    procedeApoyoSubsistenciaGeneroArt558_1 ⟨20⟩ false = true ∧
    procedeApoyoSubsistenciaGeneroArt558_1 ⟨21⟩ false = false ∧
    procedeApoyoSubsistenciaGeneroArt558_1 ⟨30⟩ true = true ∧
    cumpleFormaEscritaYActaResumenArt560_561 false = true ∧
    esAudienciaReservadaArt562 true = true ∧
    evaluarReglasAudienciaArt563 ⟨10⟩ false false = (true, false) ∧
    evaluarReglasAudienciaArt563 ⟨11⟩ true false = (false, true) ∧
    esValidaAudienciaTelematicaArt565 true true = true ∧
    procedeRestriccionAudienciaArt566_567 true false = true ∧
    cumplenPlazosSuspensionYRecesoArt568 ⟨5⟩ ⟨2⟩ = true ∧
    cumplenPlazosSuspensionYRecesoArt568 ⟨6⟩ ⟨2⟩ = false ∧
    cumplenPlazosSuspensionYRecesoArt568 ⟨5⟩ ⟨3⟩ = false ∧
    procedeObjecionAudienciaArt569 false false true = true ∧
    esObligatoriaOpinionApellidoAdolescenteArt570 true false = true ∧
    debeRemitirPorIncompetenciaArt571 true = true ∧
    procedeExcusaORecusacionArt572 0 0 .ninguno ⟨0⟩ ⟨0⟩ ⟨0⟩ = false ∧
    procedeExcusaORecusacionArt572 1 0 .ninguno ⟨0⟩ ⟨0⟩ ⟨0⟩ = true ∧
    procedeExcusaORecusacionArt572 4 0 .ninguno ⟨0⟩ ⟨0⟩ ⟨0⟩ = true ∧
    procedeExcusaORecusacionArt572 5 0 .ninguno ⟨0⟩ ⟨0⟩ ⟨0⟩ = false ∧
    procedeExcusaORecusacionArt572 0 1 .ninguno ⟨0⟩ ⟨0⟩ ⟨0⟩ = true ∧
    procedeExcusaORecusacionArt572 0 2 .ninguno ⟨0⟩ ⟨0⟩ ⟨0⟩ = true ∧
    procedeExcusaORecusacionArt572 0 3 .ninguno ⟨0⟩ ⟨0⟩ ⟨0⟩ = false ∧
    procedeExcusaORecusacionArt572 0 0 .civil ⟨2⟩ ⟨0⟩ ⟨0⟩ = true ∧
    procedeExcusaORecusacionArt572 0 0 .civil ⟨3⟩ ⟨0⟩ ⟨0⟩ = false ∧
    procedeExcusaORecusacionArt572 0 0 .penal ⟨5⟩ ⟨0⟩ ⟨0⟩ = true ∧
    procedeExcusaORecusacionArt572 0 0 .penal ⟨6⟩ ⟨0⟩ ⟨0⟩ = false ∧
    procedeExcusaORecusacionArt572 0 0 .ninguno ⟨0⟩ ⟨30⟩ ⟨10⟩ = false ∧
    procedeExcusaORecusacionArt572 0 0 .ninguno ⟨0⟩ ⟨31⟩ ⟨10⟩ = true ∧
    esHabilDiaYHoraNoLaboralArt573 false = true ∧
    cumpleTurnoFlagranciaArt574 ⟨23⟩ ⟨7⟩ = false ∧
    cumpleTurnoFlagranciaArt574 ⟨24⟩ ⟨7⟩ = true ∧
    cumpleTurnoFlagranciaArt574 ⟨25⟩ ⟨7⟩ = false ∧
    cumpleTurnoFlagranciaArt574 ⟨24⟩ ⟨6⟩ = false ∧
    cumpleTurnoFlagranciaArt574 ⟨24⟩ ⟨8⟩ = false ∧
    cumpleAnticipacionNotificacionArt575 false false ⟨71⟩ = false ∧
    cumpleAnticipacionNotificacionArt575 false false ⟨72⟩ = true ∧
    cumpleAnticipacionNotificacionArt575 false true ⟨23⟩ = false ∧
    cumpleAnticipacionNotificacionArt575 false true ⟨24⟩ = true ∧
    procedeEntregaCopiasArt576 true false = true := by
  decide

example :
    tramiteTrasPeritajeAudiovisualArt517 true true true = some "solicitar_formulacion_cargos_fiscal" ∧
    tramiteTrasPeritajeAudiovisualArt517 true true false = some "presentar_querella_privada" ∧
    tramiteTrasPeritajeAudiovisualArt517 false true true = none ∧
    tramiteFijacionCaucionArt545 true true = true ∧
    tramiteFijacionCaucionArt545 false true = false ∧
    procedeInmovilizacionTemporalActivosArt556 true true = true ∧
    procedeInmovilizacionTemporalActivosArt556 false true = false ∧
    medidasGarantiaProteccionArt559 true false false = true ∧
    medidasGarantiaProteccionArt559 false false false = false ∧
    direccionAudienciaValidaArt564 true true true = true ∧
    direccionAudienciaValidaArt564 true false true = false := by
  decide

end LeyesEc.Fase7B.NivelA.COIP.Bloque06
