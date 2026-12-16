import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque07

Formalización granular integral de las 87 unidades del Bloque07 de la
**Ley de Compañías** (`ley-de-companias`, `art-415-1` a `disposicion-final-vigencia`):
- Sucursales extranjeras y cambio internacional de domicilio hacia y desde el Ecuador (`art-415-1`–`art-419-j`, 30 días, 75 %, 3 ejemplares)
- Prescripción de responsabilidad de socios en 5 años y subrogación limitada de liquidadores (`art-420`–`art-422`)
- Compañías Holding y grupos empresariales verticales y horizontales: subordinación > 50 %, declaración en 30 días, enajenación subsidiaria ≥ 75 % (`art-429`–`art-429-15`)
- Superintendencia de Compañías, Valores y Seguros: vigilancia, control ex post / previo, terna 30 días, inspecciones, descargos 30 días, contribuciones ≤ 1 por mil (`art-430`–`art-457`)
- Retrotracción y restauración en 60 días (10 SBU), Registro Crediticio (1 mes) y sanciones 20/50/100 SBU en 30 días (`art-457-innum-1`–`art-460`)
- Disposiciones Generales (1–14, incl. DG 3 derogada y caducidad 7 años DG 4), Transitorias (1–6) y Finales (`disposicion-final-unica`, `disposicion-final-vigencia`).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque07

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-companias"
def codigoPadre : String := "LeyCompanias"
def bloqueId : String := "Bloque07"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-415-1", "art-416", "art-418", "art-419", "art-419-a", "art-419-b", "art-419-c"
  , "art-419-d", "art-419-e", "art-419-f", "art-419-g", "art-419-h", "art-419-i", "art-419-j"
  , "art-420", "art-421", "art-422", "art-429", "art-429-1", "art-429-2", "art-429-3"
  , "art-429-4", "art-429-5", "art-429-6", "art-429-7", "art-429-8", "art-429-9", "art-429-10"
  , "art-429-11", "art-429-12", "art-429-13", "art-429-14", "art-429-15", "art-430", "art-431"
  , "art-432", "art-433", "art-433-a", "art-434", "art-435", "art-436", "art-437", "art-438"
  , "art-439", "art-440", "art-441", "art-442", "art-443", "art-444", "art-445", "art-446"
  , "art-447", "art-448", "art-449", "art-450", "art-451", "art-452", "art-453", "art-455"
  , "art-456", "art-457", "art-457-innum-1", "art-458", "art-459", "art-460"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-general-decima", "disposicion-general-decima-primera"
  , "disposicion-general-decima-segunda", "disposicion-general-decima-tercera"
  , "disposicion-general-decima-cuarta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-final-unica", "disposicion-final-vigencia"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ModalidadAumentoCapitalSucursalArt415_1 where
  | nuevosEnviosCasaMatriz
  | utilidadesAcumuladasOEjercicio
  | reservaRevalorizacionPatrimonio
  | aportesCasaMatriz
  | compensacionCreditosSegmentacion
  deriving DecidableEq, Repr, BEq

inductive TipoGrupoEmpresarialArt429_1 where
  | vertical
  | horizontal
  deriving DecidableEq, Repr, BEq

inductive PosicionGrupoVerticalArt429_2 where
  | matriz
  | filialDirecta
  | subsidiariaIndirecta
  deriving DecidableEq, Repr, BEq

inductive TipoEnteVigiladoSCVSArt431 where
  | nacionalSAEnComanditaMixta
  | sucursalExtranjera
  | responsabilidadLimitada
  | sociedadPorAccionesSimplificada
  | bolsaYMercadoValores
  | otroNoVigilado
  deriving DecidableEq, Repr, BEq

inductive RegimenControlSCVSArt432 where
  | exPost
  | aprobacionPrevia
  | exceptuadaBancosSeguros
  deriving DecidableEq, Repr, BEq

inductive ActoAprobacionPreviaDG4 where
  | constitucionSucesiva
  | disminucionCapital
  | fusion
  | escision
  | transformacion
  | exclusionSocioSinSentencia
  | disolucionAbreviadaOExpedita
  | convalidacionActoSujetoAprobacion
  | otroPrevistoEnLey
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes y reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 415-1: modalidades lícitas de incremento del capital asignado a sucursales extranjeras
    sin otorgar categoría societaria independiente en el caso de segmentación. -/
def aumentoCapitalSucursalValidoArt415_1
    (m : ModalidadAumentoCapitalSucursalArt415_1) (otorgaCategoriaIndependiente : Bool) : Bool :=
  match m with
  | .compensacionCreditosSegmentacion => !otorgaCategoriaIndependiente
  | _ => true

/-- Art. 416: el representante ciudadano extranjero de una compañía extranjera debe tener
    calidad de residente en el Ecuador. -/
def representanteExtranjeroHabilArt416
    (esCiudadanoExtranjero tieneCalidadResidenteEcuador : Bool) : Bool :=
  !esCiudadanoExtranjero || tieneCalidadResidenteEcuador

/-- Art. 418: sometimiento de compañía extranjera a las leyes ecuatorianas respecto de actos y
    negocios jurídicos celebrados o con efectos en el territorio nacional. -/
def sometidaALeyesEcuatorianasArt418 (celebraOSurteEfectosEnEcuador : Bool) : Bool :=
  celebraOSurteEfectosEnEcuador

/-- Art. 419: cese de funciones del apoderado renunciante tras reemplazo legal o transcurso de
    `30` días desde anotación en Registro Mercantil, salvo proceso judicial/administrativo sin orden judicial. -/
def plazoCeseApoderadoRenuncianteDiasArt419 : Dias := ⟨30⟩

def apoderadoRenuncianteCesaEnFuncionesArt419
    (reemplazadoLegalmente : Bool) (diasDesdeAnotacionRM : Dias)
    (sucursalEsDemandadaORequerida dispusoJuezCese : Bool) : Bool :=
  if reemplazadoLegalmente then true
  else if sucursalEsDemandadaORequerida && !dispusoJuezCese then false
  else decide (diasDesdeAnotacionRM.valor ≥ plazoCeseApoderadoRenuncianteDiasArt419.valor)

/-- Art. 419-a: cambio internacional de domicilio hacia Ecuador conservando personalidad jurídica. -/
def cambioDomicilioHaciaEcuadorPermitidoArt419_a
    (leyProhibe canceladaEnExtranjero adecuaFormaYEstatuto : Bool) : Bool :=
  !leyProhibe && canceladaEnExtranjero && adecuaFormaYEstatuto

/-- Art. 419-b: escritura pública ecuatoriana de radicación internacional y revocatoria de sucursal
    previa sin traspaso en bloque. -/
def escrituraCambioDomicilioAEcuadorValidaArt419_b
    (decisionRadicar adopcionFormaYEstatuto designacionRepLegal ordenoTraspasoEnBloque : Bool) : Bool :=
  decisionRadicar && adopcionFormaYEstatuto && designacionRepLegal && !ordenoTraspasoEnBloque

/-- Art. 419-c: traslado de domicilio de sociedad ecuatoriana al extranjero; vedado a compañías
    intervenidas, en liquidación o en concurso de acreedores. -/
def trasladoDomicilioAlExtranjeroPermitidoArt419_c
    (destinoMantienePersonalidad estaIntervenida enLiquidacion enConcursoAcreedores : Bool) : Bool :=
  destinoMantienePersonalidad && !estaIntervenida && !enLiquidacion && !enConcursoAcreedores

/-- Art. 419-d: acuerdo de emigración societaria aprobado por al menos `75 %` (`7500` bps) del
    capital social, con ratificación de inexistencia de obligaciones y balance final saneado. -/
def quorumMinimoEmigracionBpsArt419_d : PuntosBase := ⟨7500⟩

def acuerdoTrasladoExtranjeroValidoArt419_d
    (capitalSocialTotal capitalAFavor : CentavosUSD)
    (ratificaSinObligacionesTerceros balanceFinalSaneado : Bool) : Bool :=
  capitalSocialTotal.valor > 0 &&
  decide (capitalAFavor.valor * 10000 ≥ capitalSocialTotal.valor * quorumMinimoEmigracionBpsArt419_d.valor) &&
  ratificaSinObligacionesTerceros &&
  balanceFinalSaneado

/-- Art. 419-e: derecho de separación de socios o accionistas disidentes o no concurrentes. -/
def socioTieneDerechoSeparacionArt419_e (disidenteONoConcurrente : Bool) : Bool :=
  disidenteONoConcurrente

/-- Art. 419-f: adjunción de `3` ejemplares de escritura pública, certificación diplomática de ley
    extranjera y declaración juramentada del representante legal. -/
def ejemplaresEscrituraCambioDomicilioArt419_f : Nat := 3

def solicitudCambioDomicilioCompletaArt419_f
    (numEjemplares : Nat) (balanceFinalAprobado certifAgenteDiplomatico juramentoSinObligaciones : Bool) : Bool :=
  decide (numEjemplares ≥ ejemplaresEscrituraCambioDomicilioArt419_f) &&
  balanceFinalAprobado && certifAgenteDiplomatico && juramentoSinObligaciones

/-- Art. 419-g: inscripción y anotación marginal de traslado condicionada al certificado de
    inscripción en el Registro del Estado de destino. -/
def inscripcionTrasladoDomicilioProcedeArt419_g (certificadoInscripcionDestinoPresentado : Bool) : Bool :=
  certificadoInscripcionDestinoPresentado

/-- Art. 419-h: eficacia del traslado internacional desde la inscripción en el nuevo domicilio. -/
def trasladoInternacionalSurteEfectoArt419_h (inscritoRegistroNuevoDomicilio : Bool) : Bool :=
  inscritoRegistroNuevoDomicilio

/-- Art. 419-i: presunción de subsistencia en Ecuador si falta certificado de inscripción en destino. -/
def presumeSubsistenciaEnEcuadorArt419_i (presentoCertificadoInscripcionDestino : Bool) : Bool :=
  !presentoCertificadoInscripcionDestino

/-- Art. 419-j: responsabilidad solidaria e ilimitada tras inscripción por obligaciones sobrevenidas. -/
def responsabilidadSolidariaPostTrasladoArt419_j
    (resolucionInscrita ratificoInexistenciaObligaciones : Bool) : Bool :=
  resolucionInscrita && ratificoInexistenciaObligaciones

/-- Art. 420: prescripción de la responsabilidad de los socios a los `5` años desde inscripción de cancelación. -/
def plazoPrescripcionResponsabilidadSociosAniosArt420 : Anios := ⟨5⟩

def responsabilidadSocioPrescritaArt420
    (aniosDesdeInscripcionCancelacion : Anios) (terminacionPorQuiebra interrumpidaPorCitacion : Bool) : Bool :=
  !terminacionPorQuiebra &&
  !interrumpidaPorCitacion &&
  decide (aniosDesdeInscripcionCancelacion.valor ≥ plazoPrescripcionResponsabilidadSociosAniosArt420.valor)

/-- Art. 421: inaplicabilidad de la prescripción quinquenal en quiebra e interrupción por citación. -/
def aplicaPrescripcionQuinquenalArt421 (terminoPorQuiebra citadoConDemanda : Bool) : Bool :=
  !terminoPorQuiebra && !citadoConDemanda

/-- Art. 422: límite de subrogación de liquidadores que pagaron deudas sociales con dinero propio. -/
def reclamoLiquidadorContraSociosValidoArt422
    (montoReclamado limiteAcreedoresPagados : CentavosUSD) : Bool :=
  decide (montoReclamado.valor ≤ limiteAcreedoresPagados.valor)

/-- Art. 429: compañías Holding y grupos empresariales: estados financieros individuales para fines
    laborales/fiscales y consolidados para otros propósitos, aprobados por cada Junta General. -/
def cumpleEstadosFinancierosGrupoArt429
    (estadosIndividualesLaboralFiscal aprobacionJuntaCadaIntegrante
     incluyeEntidadesBancariasYSCVS normasConjuntas : Bool) : Bool :=
  estadosIndividualesLaboralFiscal && aprobacionJuntaCadaIntegrante &&
  (!incluyeEntidadesBancariasYSCVS || normasConjuntas)

/-- Art. 429-1: reconocimiento de grupos empresariales verticales u horizontales. -/
def esGrupoEmpresarialReconocidoArt429_1 (t : TipoGrupoEmpresarialArt429_1) : Bool :=
  match t with
  | .vertical => true
  | .horizontal => true

/-- Art. 429-2: posición de subordinación (filial directa o subsidiaria indirecta) frente a matriz. -/
def esSubordinadaGrupoVerticalArt429_2 (p : PosicionGrupoVerticalArt429_2) : Bool :=
  match p with
  | .matriz => false
  | .filialDirecta => true
  | .subsidiariaIndirecta => true

/-- Art. 429-3: presunción de subordinación cuando más del `50 %` (`5000` bps) del capital con voto
    pertenece a la matriz, o concurren los demás supuestos de control decisorio o económico. -/
def umbralControlCapitalVotoBpsArt429_3 : PuntosBase := ⟨5000⟩

def presumeSubordinacionArt429_3
    (capitalVotoTotal capitalVotoMatrizYSubordinadas : CentavosUSD)
    (otroSupuestoControlDecisorio : Bool) : Bool :=
  otroSupuestoControlDecisorio ||
  (capitalVotoTotal.valor > 0 &&
   decide (capitalVotoMatrizYSubordinadas.valor * 10000 > capitalVotoTotal.valor * umbralControlCapitalVotoBpsArt429_3.valor))

/-- Art. 429-4: prohibición absoluta y nulidad de adquisición de acciones con voto de matriz/holding
    por parte de compañías subordinadas o sus administradores. -/
def adquisicionAccionesMatrizValidaArt429_4
    (adquirenteEsSubordinadaOAdmin accionConVotoDeMatrizOHolding : Bool) : Bool :=
  !(adquirenteEsSubordinadaOAdmin && accionConVotoDeMatrizOHolding)

/-- Art. 429-5: configuración de grupo empresarial horizontal por unidad de decisión o dirección única. -/
def configuraGrupoHorizontalArt429_5
    (unidadDecisionControlConjunto direccionUnicaContractualOEstatutaria : Bool) : Bool :=
  unidadDecisionControlConjunto || direccionUnicaContractualOEstatutaria

/-- Art. 429-6: concurrencia de unidad de propósito y dirección en grupos verticales y horizontales. -/
def configuraGrupoEmpresarialArt429_6
    (esVertical tieneSubordinacion tieneUnidadPropositoYDireccion : Bool) : Bool :=
  tieneUnidadPropositoYDireccion && (!esVertical || tieneSubordinacion)

/-- Art. 429-7: facultad voluntaria de compañías Holding y subordinadas de conformar grupo empresarial. -/
def conformacionVoluntariaGrupoPermitidaArt429_7
    (esHoldingYSubordinadas cumpleArt429 : Bool) : Bool :=
  esHoldingYSubordinadas && cumpleArt429

/-- Art. 429-8: independencia de personalidad jurídica salvo levantamiento de velo / admin de hecho,
    y responsabilidad subsidiaria en quiebra de subordinada inducida en interés de matriz/controlantes. -/
def responsabilidadGrupoPorObligacionSubordinadaArt429_8
    (veloLevantadoOAdminHecho quiebraInducidaConActivosInsuficientes demostroCausaDistinta : Bool) : Bool :=
  veloLevantadoOAdminHecho || (quiebraInducidaConActivosInsuficientes && !demostroCausaDistinta)

/-- Art. 429-9: declaración documental de configuración de grupo ante SCVS dentro de `30` días. -/
def plazoDeclaracionControlGrupoDiasArt429_9 : Dias := ⟨30⟩

def declaracionControlGrupoEnPlazoArt429_9
    (diasDesdeConfiguracion : Dias) (documentoConDatosCompletos : Bool) : Bool :=
  decide (diasDesdeConfiguracion.valor ≤ plazoDeclaracionControlGrupoDiasArt429_9.valor) &&
  documentoConDatosCompletos

/-- Art. 429-10: exigencia de informe especial anual para grupos verticales (inaplicable a horizontales). -/
def requiereInformeEspecialGrupoArt429_10 (esGrupoVertical : Bool) : Bool :=
  esGrupoVertical

/-- Art. 429-11: regularidad de operaciones intragrupo (realidad y condiciones normales de mercado). -/
def operacionIntragrupoRegularArt429_11
    (operacionReal condicionesNormalesMercado : Bool) : Bool :=
  operacionReal && condicionesNormalesMercado

/-- Art. 429-12: obligatoriedad de estados individuales y consolidados sometidos a junta en grupos
    verticales (facultativo consolidado en horizontales). -/
def cumpleContabilidadGrupoArt429_12
    (esGrupoVertical tieneIndividualesLaboralFiscal tieneConsolidadosSometidosJunta : Bool) : Bool :=
  tieneIndividualesLaboralFiscal && (!esGrupoVertical || tieneConsolidadosSometidosJunta)

/-- Art. 429-13: extensión de convenio arbitral a no signatarias del grupo según rol principal e
    intención común, sin generar por sí sola responsabilidad solidaria. -/
def extensionClausulaArbitralGrupoArt429_13
    (rolPrincipalOIntencionComun imponeSolidaridadPorExtension : Bool) : Bool :=
  rolPrincipalOIntencionComun && !imponeSolidaridadPorExtension

/-- Art. 429-14: autorización en junta de matriz 100 % titular para enajenar/gravar activos de
    subsidiaria, con voto favorable ≥ `75 %` (`7500` bps) de habilitados sin voto del interesado. -/
def quorumEnajenacionSubsidiariaTotalBpsArt429_14 : PuntosBase := ⟨7500⟩

def autorizacionEnajenacionSubsidiariaTotalValidaArt429_14
    (matrizTitularTotal esMatrizUnipersonal interesadoVoto : Bool)
    (votosHabilitadosTotal votosAFavor : Nat) : Bool :=
  matrizTitularTotal &&
  (esMatrizUnipersonal || !interesadoVoto) &&
  votosHabilitadosTotal > 0 &&
  decide (votosAFavor * 10000 ≥ votosHabilitadosTotal * quorumEnajenacionSubsidiariaTotalBpsArt429_14.valor)

/-- Art. 429-15: competencia judicial concurrente entre domicilio de matriz y subsidiaria 100 % participada. -/
def competenciaConcurrenteMatrizSubsidiariaArt429_15 (matrizTitularTotal : Bool) : Bool :=
  matrizTitularTotal

/-- Art. 430: autonomía administrativa, económica y financiera de la Superintendencia de Compañías. -/
def autonomiaOrganismoControlArt430 (autonomiaAdmEconFin : Bool) : Bool :=
  autonomiaAdmEconFin

/-- Art. 431: sujetos sometidos a vigilancia y control de la SCVS. -/
def sujetoAVigilanciaSCVSArt431 (t : TipoEnteVigiladoSCVSArt431) : Bool :=
  match t with
  | .otroNoVigilado => false
  | _ => true

/-- Art. 432: régimen de control ex post, aprobación previa obligatoria o excepción de Bancos. -/
def regimenControlAplicableArt432
    (sujetaBancosSeguros esEmisoraHoldingEstadoExtranjeraOBolsa : Bool) : RegimenControlSCVSArt432 :=
  if sujetaBancosSeguros then .exceptuadaBancosSeguros
  else if esEmisoraHoldingEstadoExtranjeraOBolsa then .aprobacionPrevia
  else .exPost

/-- Art. 433: potestad reglamentaria y de resolución de dudas prácticas del Superintendente. -/
def facultadNormativaSuperintendenteArt433 (enAmbitoArt431 : Bool) : Bool :=
  enAmbitoArt431

/-- Art. 435: reemplazo del Superintendente por el Intendente de la Oficina Matriz. -/
def reemplazaAlSuperintendenteArt435
    (esIntendenteOficinaMatriz ausenciaOImpedimentoSuperintendente : Bool) : Bool :=
  esIntendenteOficinaMatriz && ausenciaOImpedimentoSuperintendente

/-- Art. 436: envío de terna presidencial al CPCCS en plazo máximo de `30` días ante ausencia definitiva. -/
def plazoTernaSuperintendenteDiasArt436 : Dias := ⟨30⟩

def envioTernaSuperintendenteEnPlazoArt436
    (diasDesdeAusenciaDefinitiva : Dias) (completaPeriodoRestante : Bool) : Bool :=
  decide (diasDesdeAusenciaDefinitiva.valor ≤ plazoTernaSuperintendenteDiasArt436.valor) &&
  completaPeriodoRestante

/-- Art. 437: nombramiento de delegados territoriales con atribuciones señaladas por el Superintendente. -/
def delegacionTerritorialValidaArt437 (atribucionesSenaladasPorSuperintendente : Bool) : Bool :=
  atribucionesSenaladasPorSuperintendente

/-- Art. 438: cancelación de inscripción registral de actos no sujetos a aprobación previa inscritos en infracción. -/
def cancelacionActoInfractorPorSuperintendenteValidaArt438
    (actoSinAprobacionPrevia incumpleRequisitosOInfringeNorma resolucionMotivada : Bool) : Bool :=
  actoSinAprobacionPrevia && incumpleRequisitosOInfringeNorma && resolucionMotivada

/-- Art. 439: publicación de resoluciones generales en Gaceta Societaria y Registro Oficial. -/
def difusionGacetaSocietariaValidaArt439
    (esResolucionGeneral publicadaGacetaSocietaria publicadaRegistroOficial : Bool) : Bool :=
  publicadaGacetaSocietaria && (!esResolucionGeneral || publicadaRegistroOficial)

/-- Art. 440: alcance de la inspección y reserva de secretos empresariales salvo resolución motivada. -/
def accesoSecretosEmpresarialesEnInspeccionPermitidoArt440
    (afectaSecretoOCompetencia dispuestoMotivadamenteInvestigacionEspecifica : Bool) : Bool :=
  !afectaSecretoOCompetencia || dispuestoMotivadamenteInvestigacionEspecifica

/-- Art. 441: procedencia de inspección de oficio, a petición calificada o por orden judicial Art. 17. -/
def procedeInspeccionSCVSArt441
    (deOficio peticionCalificadaProcedente ordenJudicialArt17 : Bool) : Bool :=
  deOficio || peticionCalificadaProcedente || ordenJudicialArt17

/-- Art. 442: término de hasta `30` días para descargos en inspecciones y carácter reservado del informe. -/
def maxTerminoDescargosInspeccionDiasArt442 : Dias := ⟨30⟩

def terminoDescargosInspeccionValidoArt442 (diasConcedidos : Dias) : Bool :=
  decide (diasConcedidos.valor ≥ 1 && diasConcedidos.valor ≤ maxTerminoDescargosInspeccionDiasArt442.valor)

def divulgacionInformeInspeccionPermitidaArt442 (esConclusionPresentadaPorCompaniaParaDefensa : Bool) : Bool :=
  esConclusionPresentadaPorCompaniaParaDefensa

/-- Art. 443: entrega excepcional de informes de inspección (prohibida en diligencia preparatoria;
    notificación de oficio a accionistas públicos cuando sector público tiene ≥ `50 %` del capital). -/
def umbralSectorPublicoInfoOficioBpsArt443 : PuntosBase := ⟨5000⟩

def entregaInformeInspeccionPermitidaArt443
    (esDiligenciaPreparatoria ordenJuezCompetente autoridadPublicaAutorizada : Bool)
    (participacionSectorPublicoBps : PuntosBase) : Bool :=
  if esDiligenciaPreparatoria then false
  else ordenJuezCompetente || autoridadPublicaAutorizada ||
       decide (participacionSectorPublicoBps.valor ≥ umbralSectorPublicoInfoOficioBpsArt443.valor)

/-- Art. 444: suministro a cualquier interesado de la información de los artículos 20 y 23. -/
def entregaDocumentosArts20_23PermitidaArt444 (concretoAArts20Y23 : Bool) : Bool :=
  concretoAArts20Y23

/-- Art. 445: multa general de hasta `12` SBU cuando la ley no contenga sanción especial. -/
def maxMultaGeneralSBUArt445 : SBU := ⟨12⟩

def multaGeneralSCVSValidaArt445 (existeSancionEspecial : Bool) (multaSBU : SBU) : Bool :=
  !existeSancionEspecial &&
  decide (multaSBU.cantidad ≥ 1 && multaSBU.cantidad ≤ maxMultaGeneralSBUArt445.cantidad)

/-- Art. 446: remisión obligatoria a la Fiscalía de hechos potencialmente punibles hallados en inspección. -/
def debeRemitirHechosAFiscaliaArt446 (aparecenHechosPuniblesEnInforme : Bool) : Bool :=
  aparecenHechosPuniblesEnInforme

/-- Art. 447: concurrencia del Superintendente o delegado a junta general a petición de socio/accionista. -/
def concurrenciaSCVSAJuntaProcedeArt447 (peticionSocioOAccionista : Bool) : Bool :=
  peticionSocioOAccionista

/-- Art. 448: prohibición a autoridades SCVS de adquirir acciones/participaciones o ejercer cargos/abogacía
    en compañías vigiladas. -/
def incurreProhibicionAutoridadSCVSArt448
    (adquiereParticipacionVigilada ejerceCargoOAbogaciaVigilada : Bool) : Bool :=
  adquiereParticipacionVigilada || ejerceCargoOAbogaciaVigilada

/-- Art. 449: contribución anual SCVS ≤ `1` por mil de activos reales (mitad si ≥ `50 %` sector público
    o finalidad social), y habilitación de segunda cuota hasta 31 dic. si pagó ≥ `50 %`. -/
def tasaMaxContribucionPorMilArt449 : Nat := 1
def umbralCapitalPublicoMitadBpsArt449 : PuntosBase := ⟨5000⟩
def porcentajeMinPrimeraCuotaBpsArt449 : PuntosBase := ⟨5000⟩

def contribucionAnualEnTopeArt449
    (activosReales contribucionCobrada : CentavosUSD) (capitalPublicoBps : PuntosBase) : Bool :=
  let topeBase := activosReales.valor * tasaMaxContribucionPorMilArt449
  if capitalPublicoBps.valor ≥ umbralCapitalPublicoMitadBpsArt449.valor then
    decide (contribucionCobrada.valor * 2000 ≤ topeBase)
  else
    decide (contribucionCobrada.valor * 1000 ≤ topeBase)

def habilitadaSegundaCuotaHasta31DicArt449
    (contribucionTotal pagadoHasta30Sep : CentavosUSD) : Bool :=
  contribucionTotal.valor > 0 &&
  decide (pagadoHasta30Sep.valor * 10000 ≥ contribucionTotal.valor * porcentajeMinPrimeraCuotaBpsArt449.valor)

/-- Art. 450: carácter de crédito privilegiado de primera clase de las contribuciones adeudadas a SCVS. -/
def esCreditoPrivilegiadoPrimeraClaseArt450 (esContribucionAdeudadaSCVS : Bool) : Bool :=
  esContribucionAdeudadaSCVS

/-- Art. 451: recaudación por jurisdicción coactiva mediante emisión de título de crédito. -/
def procedeCoactivaSCVSArt451 (esObligacionMorosa tituloCreditoEmitido : Bool) : Bool :=
  esObligacionMorosa && tituloCreditoEmitido

/-- Art. 452: presupuesto especial anual de SCVS aprobado por el Presidente de la República. -/
def presupuestoSCVSValidoArt452 (formuladoSuperintendente aprobadoPorPresidente : Bool) : Bool :=
  formuladoSuperintendente && aprobadoPorPresidente

/-- Art. 453: administración e inversión de fondos institucionales (con autorización presidencial) y
    de fondos de reserva/prestaciones del personal (según reglamento). -/
def inversionFondosSCVSValidaArt453
    (esFondoReservaPersonal tieneAutorizacionPresidencial cumpleReglamentoPersonal : Bool) : Bool :=
  if esFondoReservaPersonal then cumpleReglamentoPersonal
  else tieneAutorizacionPresidencial

/-- Art. 455: exención tributaria de la SCVS salvo actos donde el gravamen corresponda a terceros. -/
def actoExentoGravamenSCVSArt455 (gravamenCorrespondeATerceroInterviniente : Bool) : Bool :=
  !gravamenCorrespondeATerceroInterviniente

/-- Art. 457: tope de multas previstas en la Ley hasta `12` SBU según gravedad de la infracción. -/
def maxMultaLeySBUArt457 : SBU := ⟨12⟩

def multaLeyEnTopeArt457 (multaSBU : SBU) : Bool :=
  decide (multaSBU.cantidad ≥ 1 && multaSBU.cantidad ≤ maxMultaLeySBUArt457.cantidad)

/-- Art. 457 innum. 1: multa individual hasta `10` SBU por cancelación de acto societario infractor y
    restauración de información en plazo improrrogable de `60` días. -/
def maxMultaSocioInfraccionSBUArt457_1 : SBU := ⟨10⟩
def plazoRestauracionInfoDiasArt457_1 : Dias := ⟨60⟩

def cumpleSancionYRestauracionArt457_1 (multaIndividualSBU : SBU) (diasRestauracion : Dias) : Bool :=
  decide (multaIndividualSBU.cantidad ≥ 1 &&
          multaIndividualSBU.cantidad ≤ maxMultaSocioInfraccionSBUArt457_1.cantidad) &&
  decide (diasRestauracion.valor ≤ plazoRestauracionInfoDiasArt457_1.valor)

/-- Art. 458: entrega exclusiva del historial crediticio al Registro Crediticio del SINARDAP. -/
def entregaHistorialCrediticioPermitidaArt458 (destinoEsRegistroCrediticioSINARDAP : Bool) : Bool :=
  destinoEsRegistroCrediticioSINARDAP

/-- Art. 459: reporte crediticio en ventas a crédito con periodicidad máxima de `1` mes y prohibición
    de reportar cargos no originados en crédito ni solicitados. -/
def maxPeriodicidadReporteCrediticioMesesArt459 : Meses := ⟨1⟩

def reporteCrediticioValidoArt459
    (periodicidadMeses : Meses) (incluyeDatosMinimos incluyeCargosNoSolicitados : Bool) : Bool :=
  decide (periodicidadMeses.valor ≥ 1 &&
          periodicidadMeses.valor ≤ maxPeriodicidadReporteCrediticioMesesArt459.valor) &&
  incluyeDatosMinimos &&
  !incluyeCargosNoSolicitados

/-- Art. 460: sanciones por información falsa (`50` SBU dolo; hasta `20` SBU culpa), venta/cesión de
    base crediticia (`100` SBU), y término de `30` días para pronunciamiento del Superintendente. -/
def multaInfoFalsaDoloSBUArt460 : SBU := ⟨50⟩
def maxMultaInfoFalsaCulpaSBUArt460 : SBU := ⟨20⟩
def multaVentaBaseCrediticiaSBUArt460 : SBU := ⟨100⟩
def terminoPronunciamientoSuperintendenteDiasArt460 : Dias := ⟨30⟩

def sancionInfoYBaseCrediticiaValidaArt460
    (esDolo esCulpa esVentaNoAutorizada : Bool) (multaSBU : SBU) (diasPronunciamiento : Dias) : Bool :=
  let multaOk :=
    if esVentaNoAutorizada then decide (multaSBU.cantidad == multaVentaBaseCrediticiaSBUArt460.cantidad)
    else if esDolo then decide (multaSBU.cantidad == multaInfoFalsaDoloSBUArt460.cantidad)
    else if esCulpa then decide (multaSBU.cantidad ≥ 1 && multaSBU.cantidad ≤ maxMultaInfoFalsaCulpaSBUArt460.cantidad)
    else multaSBU.cantidad == 0
  multaOk && decide (diasPronunciamiento.valor ≤ terminoPronunciamientoSuperintendenteDiasArt460.valor)

/-- Disposición General 1: derecho de compañías unipersonales a afiliarse a gremios o cámaras de su rama. -/
def companiaUnipersonalPuedeAfiliarseGremioDG1
    (esUnipersonal ramaActividadCorrespondiente : Bool) : Bool :=
  esUnipersonal && ramaActividadCorrespondiente

/-- Disposición General 2: exoneración total de impuestos y contribuciones para EURL y transformaciones
    societarias reguladas en esta Ley. -/
def actoExentoTributosEURL_DG2
    (esActoConstitutivoOReformaEURL esTransformacionEnEmpresaLey : Bool) : Bool :=
  esActoConstitutivoOReformaEURL || esTransformacionEnEmpresaLey

/-- Disposición General 4: actos societarios sujetos a aprobación previa de SCVS, declaración juramentada
    y caducidad de `7` años de la potestad de control posterior desde la inscripción. -/
def plazoCaducidadControlPosteriorAniosDG4 : Anios := ⟨7⟩

def actoSocietarioAprobacionYControlDG4
    (acto : ActoAprobacionPreviaDG4) (resolucionPreviaAprobatoria tieneDeclaracionJuramentada : Bool)
    (aniosDesdeInscripcion : Anios) : Bool :=
  let _ := acto
  resolucionPreviaAprobatoria &&
  tieneDeclaracionJuramentada &&
  decide (aniosDesdeInscripcion.valor ≤ plazoCaducidadControlPosteriorAniosDG4.valor)

/-- Disposición General 5: exigencia de resolución de SCVS previa a la inscripción de cancelaciones. -/
def cancelacionRequiereResolucionPreviaSCVS_DG5 (resolucionEmitidaAntesDeInscripcion : Bool) : Bool :=
  resolucionEmitidaAntesDeInscripcion

/-- Disposición General 6: excepción de firma de abogado en minuta predefinida del procedimiento simplificado. -/
def requiereFirmaAbogadoEnMinutaDG6 (esMinutaPredefinidaSistemaSCVS : Bool) : Bool :=
  !esMinutaPredefinidaSistemaSCVS

/-- Disposición General 7: funcionamiento electrónico y desmaterializado de constitución simplificada. -/
def tramiteConstitucionSimplificadaValidoDG7 (esElectronicoYDesmaterializado : Bool) : Bool :=
  esElectronicoYDesmaterializado

/-- Disposición General 8: interconexión obligatoria de entidades públicas Art. 225 CRE al sistema SCVS. -/
def entidadPublicaObligadaInterconexionDG8 (esEntidadArt225CREConInfoRequerida : Bool) : Bool :=
  esEntidadArt225CREConInfoRequerida

/-- Disposición General 9: uso obligatorio de firma electrónica por el notario en constitución simplificada. -/
def notarioHabilitadoConstitucionSimplificadaDG9 (tieneYUsaFirmaElectronica : Bool) : Bool :=
  tieneYUsaFirmaElectronica

/-- Disposición General 10: inspecciones posteriores salvo alto impacto ambiental o social, y prohibición
    de exigir otra licencia previa para otorgar una licencia o permiso. -/
def inspeccionPreviaLicenciaPermitidaDG10
    (esAltoImpactoAmbientalOSocial exigeOtraLicenciaPrevia : Bool) : Bool :=
  esAltoImpactoAmbientalOSocial && !exigeOtraLicenciaPrevia

/-- Disposición General 11: actualización terminológica de "salarios mínimos vitales" a SBU. -/
def equivaleASBUVigenteDG11 (referenciaSMV : Bool) : Bool :=
  referenciaSMV

/-- Disposición General 12: actualización de denominación a "Superintendencia/Superintendente de
    Compañías, Valores y Seguros". -/
def denominacionActualizadaValoresYSegurosDG12 (mencionaCompaniasYValores : Bool) : Bool :=
  mencionaCompaniasYValores

/-- Disposición General 13: exención total de tasas registrales para disolución de oficio, liquidadores,
    intervención y certificados requeridos por la SCVS. -/
def exentoTasaRegistralYCertificadosDG13
    (esInscripcionOficioLiquidadorIntervencionOCertificadoSCVS : Bool) : Bool :=
  esInscripcionOficioLiquidadorIntervencionOCertificadoSCVS

/-- Disposición General 14: carácter no vinculante ni generador de responsabilidad de la absolución
    de consultas generales societarias. -/
def absolucionConsultaEsVinculanteDG14 (esAbsolucionConsultaGeneral : Bool) : Bool :=
  !esAbsolucionConsultaGeneral

/-- Disposición Transitoria 1: reemplazo de socios personas jurídicas en nombre colectivo dentro de `6` meses
    so pena de disolución de pleno derecho. -/
def plazoReemplazoSociosPJMesesDT1 : Meses := ⟨6⟩

def nombreColectivoDisueltaPorSocioPJ_DT1
    (tieneSocioPJ reemplazadoPorNatural : Bool) (mesesDesdeVigencia : Meses) : Bool :=
  tieneSocioPJ && !reemplazadoPorNatural &&
  decide (mesesDesdeVigencia.valor > plazoReemplazoSociosPJMesesDT1.valor)

/-- Disposición Transitoria 2: extensión de regla de socios PJ a comandita simple y por acciones. -/
def comanditaDisueltaPorSocioPJ_DT2
    (tieneSocioPJComanditadoOComanditario reemplazadoPorNatural : Bool) (mesesDesdeVigencia : Meses) : Bool :=
  tieneSocioPJComanditadoOComanditario && !reemplazadoPorNatural &&
  decide (mesesDesdeVigencia.valor > plazoReemplazoSociosPJMesesDT1.valor)

/-- Disposición Transitoria 3: exigencia de acciones nominativas en socias extranjeras (`6` meses vigencia,
    `3` años disolución voluntaria obligatoria, `12` meses adicionales disolución de pleno derecho). -/
def plazoVigorNominativasMesesDT3 : Meses := ⟨6⟩
def plazoDisolucionVoluntariaPortadorAniosDT3 : Anios := ⟨3⟩
def plazoAdicionalPlenoDerechoMesesDT3 : Meses := ⟨12⟩

def exigenciaNominativaEnVigorDT3 (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesDesdeVigencia.valor ≥ plazoVigorNominativasMesesDT3.valor)

def disueltaPlenoDerechoPorSociaPortadorDT3
    (mantieneSociaPortador disueltaVoluntariamente : Bool)
    (mesesTrasTercerAnio aniosTotales : Nat) : Bool :=
  mantieneSociaPortador && !disueltaVoluntariamente &&
  decide (aniosTotales ≥ plazoDisolucionVoluntariaPortadorAniosDT3.valor) &&
  decide (mesesTrasTercerAnio > plazoAdicionalPlenoDerechoMesesDT3.valor)

/-- Disposición Transitoria 4: cumplimiento transitorio de obligaciones de diciembre (`4` meses), enero
    (`5` meses) y febrero (`6` meses) calendario posteriores a vigencia. -/
def mesDiciembreDT4 : Nat := 12
def mesEneroDT4 : Nat := 1
def mesFebreroDT4 : Nat := 2
def plazoTransitorioDiciembreMesesDT4 : Meses := ⟨4⟩
def plazoTransitorioEneroMesesDT4 : Meses := ⟨5⟩
def plazoTransitorioFebreroMesesDT4 : Meses := ⟨6⟩

def plazoTransitorioPorMesDT4 (mesOriginal : Nat) : Meses :=
  if mesOriginal == mesDiciembreDT4 then plazoTransitorioDiciembreMesesDT4
  else if mesOriginal == mesEneroDT4 then plazoTransitorioEneroMesesDT4
  else if mesOriginal == mesFebreroDT4 then plazoTransitorioFebreroMesesDT4
  else ⟨0⟩

/-- Disposición Transitoria 5: sujeción de liquidaciones en trámite a la normativa vigente al inscribir
    la resolución de disolución. -/
def aplicaNormaAnteriorLiquidacionEnCursoDT5 (liquidacionEnCursoAlEntrarVigencia : Bool) : Bool :=
  liquidacionEnCursoAlEntrarVigencia

/-- Disposición Transitoria 6: ultraactividad para trámites pendientes hasta cancelación, salvo reactivación
    posterior regida por normas vigentes. -/
def aplicaNormaAnteriorTramitePendienteDT6
    (pendienteALaVigencia esReactivacionPosterior : Bool) : Bool :=
  pendienteALaVigencia && !esReactivacionPosterior

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % de las 87 unidades del Bloque07
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-415-1", categoria := .regla_determinista, resumen := "Cinco modalidades de incremento de capital asignado de sucursales extranjeras.", funcionesAsociadas := ["ModalidadAumentoCapitalSucursalArt415_1", "aumentoCapitalSucursalValidoArt415_1"] }
  , { unidadId := "art-416", categoria := .regla_determinista, resumen := "Exigencia de calidad de residente en Ecuador para representante extranjero.", funcionesAsociadas := ["representanteExtranjeroHabilArt416"] }
  , { unidadId := "art-418", categoria := .regla_determinista, resumen := "Sujeción de compañías extranjeras a leyes ecuatorianas en actos con efectos locales.", funcionesAsociadas := ["sometidaALeyesEcuatorianasArt418"] }
  , { unidadId := "art-419", categoria := .regla_derrotable, resumen := "Calificación de poderes y cese del apoderado renunciante tras 30 días salvo juicio.", funcionesAsociadas := ["plazoCeseApoderadoRenuncianteDiasArt419", "apoderadoRenuncianteCesaEnFuncionesArt419"] }
  , { unidadId := "art-419-a", categoria := .regla_determinista, resumen := "Cambio internacional de domicilio hacia Ecuador conservando personalidad jurídica.", funcionesAsociadas := ["cambioDomicilioHaciaEcuadorPermitidoArt419_a"] }
  , { unidadId := "art-419-b", categoria := .regla_determinista, resumen := "Escritura pública ecuatoriana de radicación y revocatoria de sucursal sin traspaso en bloque.", funcionesAsociadas := ["escrituraCambioDomicilioAEcuadorValidaArt419_b"] }
  , { unidadId := "art-419-c", categoria := .regla_derrotable, resumen := "Traslado de domicilio al extranjero prohibido a intervenidas, en liquidación o concurso.", funcionesAsociadas := ["trasladoDomicilioAlExtranjeroPermitidoArt419_c"] }
  , { unidadId := "art-419-d", categoria := .regla_determinista, resumen := "Aprobación de emigración por ≥ 75 % del capital social, ratificación y balance saneado.", funcionesAsociadas := ["quorumMinimoEmigracionBpsArt419_d", "acuerdoTrasladoExtranjeroValidoArt419_d"] }
  , { unidadId := "art-419-e", categoria := .regla_determinista, resumen := "Derecho de separación de socios o accionistas disidentes o no concurrentes.", funcionesAsociadas := ["socioTieneDerechoSeparacionArt419_e"] }
  , { unidadId := "art-419-f", categoria := .regla_determinista, resumen := "Tres ejemplares de escritura, certificación diplomática y juramento sin obligaciones.", funcionesAsociadas := ["ejemplaresEscrituraCambioDomicilioArt419_f", "solicitudCambioDomicilioCompletaArt419_f"] }
  , { unidadId := "art-419-g", categoria := .regla_determinista, resumen := "Publicación e inscripción registral condicionada a certificado del Estado de destino.", funcionesAsociadas := ["inscripcionTrasladoDomicilioProcedeArt419_g"] }
  , { unidadId := "art-419-h", categoria := .regla_determinista, resumen := "Eficacia del traslado internacional desde la inscripción en el nuevo domicilio.", funcionesAsociadas := ["trasladoInternacionalSurteEfectoArt419_h"] }
  , { unidadId := "art-419-i", categoria := .regla_derrotable, resumen := "Presunción de subsistencia en Ecuador mientras falte certificado en destino.", funcionesAsociadas := ["presumeSubsistenciaEnEcuadorArt419_i"] }
  , { unidadId := "art-419-j", categoria := .regla_determinista, resumen := "Responsabilidad solidaria e ilimitada tras inscripción por obligaciones sobrevenidas.", funcionesAsociadas := ["responsabilidadSolidariaPostTrasladoArt419_j"] }
  , { unidadId := "art-420", categoria := .regla_derrotable, resumen := "Prescripción quinquenal (5 años) de responsabilidad de socios desde cancelación.", funcionesAsociadas := ["plazoPrescripcionResponsabilidadSociosAniosArt420", "responsabilidadSocioPrescritaArt420"] }
  , { unidadId := "art-421", categoria := .regla_determinista, resumen := "Exclusión de prescripción en quiebra e interrupción por citación con la demanda.", funcionesAsociadas := ["aplicaPrescripcionQuinquenalArt421"] }
  , { unidadId := "art-422", categoria := .regla_determinista, resumen := "Límite de subrogación de liquidadores que pagaron deudas sociales con dinero propio.", funcionesAsociadas := ["reclamoLiquidadorContraSociosValidoArt422"] }
  , { unidadId := "art-429", categoria := .regla_determinista, resumen := "Compañías Holding, estados individuales laborales/fiscales y consolidados.", funcionesAsociadas := ["cumpleEstadosFinancierosGrupoArt429"] }
  , { unidadId := "art-429-1", categoria := .definicion, resumen := "Clasificación de los grupos empresariales en verticales u horizontales.", funcionesAsociadas := ["TipoGrupoEmpresarialArt429_1", "esGrupoEmpresarialReconocidoArt429_1"] }
  , { unidadId := "art-429-2", categoria := .definicion, resumen := "Definición de matriz, filial directa y subsidiaria indirecta en grupo vertical.", funcionesAsociadas := ["PosicionGrupoVerticalArt429_2", "esSubordinadaGrupoVerticalArt429_2"] }
  , { unidadId := "art-429-3", categoria := .regla_derrotable, resumen := "Presunciones de subordinación, incluyendo > 50 % del capital con derecho a voto.", funcionesAsociadas := ["umbralControlCapitalVotoBpsArt429_3", "presumeSubordinacionArt429_3"] }
  , { unidadId := "art-429-4", categoria := .regla_determinista, resumen := "Prohibición absoluta y nulidad de adquisición de acciones con voto de matriz.", funcionesAsociadas := ["adquisicionAccionesMatrizValidaArt429_4"] }
  , { unidadId := "art-429-5", categoria := .definicion, resumen := "Concepto de grupos empresariales horizontales o de coordinación.", funcionesAsociadas := ["configuraGrupoHorizontalArt429_5"] }
  , { unidadId := "art-429-6", categoria := .regla_derrotable, resumen := "Unidad de propósito y dirección en grupos empresariales verticales y horizontales.", funcionesAsociadas := ["configuraGrupoEmpresarialArt429_6"] }
  , { unidadId := "art-429-7", categoria := .regla_determinista, resumen := "Conformación voluntaria de grupos empresariales por Holding y subordinadas.", funcionesAsociadas := ["conformacionVoluntariaGrupoPermitidaArt429_7"] }
  , { unidadId := "art-429-8", categoria := .regla_derrotable, resumen := "Independencia jurídica salvo levantamiento de velo y solidaridad subsidiaria en quiebra.", funcionesAsociadas := ["responsabilidadGrupoPorObligacionSubordinadaArt429_8"] }
  , { unidadId := "art-429-9", categoria := .regla_determinista, resumen := "Declaración documental de control grupal ante SCVS dentro de 30 días.", funcionesAsociadas := ["plazoDeclaracionControlGrupoDiasArt429_9", "declaracionControlGrupoEnPlazoArt429_9"] }
  , { unidadId := "art-429-10", categoria := .regla_derrotable, resumen := "Informe especial anual a junta en grupos verticales (inaplicable a horizontales).", funcionesAsociadas := ["requiereInformeEspecialGrupoArt429_10"] }
  , { unidadId := "art-429-11", categoria := .regla_determinista, resumen := "Comprobación estatal de realidad y condiciones de mercado en operaciones intragrupo.", funcionesAsociadas := ["operacionIntragrupoRegularArt429_11"] }
  , { unidadId := "art-429-12", categoria := .regla_derrotable, resumen := "Estados individuales laborales/fiscales y consolidados obligatorios en verticales.", funcionesAsociadas := ["cumpleContabilidadGrupoArt429_12"] }
  , { unidadId := "art-429-13", categoria := .regla_derrotable, resumen := "Extensión de convenio arbitral a no signatarias del grupo sin imponer solidaridad.", funcionesAsociadas := ["extensionClausulaArbitralGrupoArt429_13"] }
  , { unidadId := "art-429-14", categoria := .regla_derrotable, resumen := "Autorización ≥ 75 % en junta de matriz 100 % para disponer activos de subsidiaria.", funcionesAsociadas := ["quorumEnajenacionSubsidiariaTotalBpsArt429_14", "autorizacionEnajenacionSubsidiariaTotalValidaArt429_14"] }
  , { unidadId := "art-429-15", categoria := .regla_determinista, resumen := "Competencia judicial concurrente entre domicilio de matriz y subsidiaria 100 %.", funcionesAsociadas := ["competenciaConcurrenteMatrizSubsidiariaArt429_15"] }
  , { unidadId := "art-430", categoria := .definicion, resumen := "Naturaleza técnica y autonomía administrativa, económica y financiera de SCVS.", funcionesAsociadas := ["autonomiaOrganismoControlArt430"] }
  , { unidadId := "art-431", categoria := .definicion, resumen := "Personalidad jurídica de SCVS y ámbito subjetivo de vigilancia societaria.", funcionesAsociadas := ["TipoEnteVigiladoSCVSArt431", "sujetoAVigilanciaSCVSArt431"] }
  , { unidadId := "art-432", categoria := .regla_derrotable, resumen := "Control ex post vs aprobación previa, intervención y excepción Superintendencia de Bancos.", funcionesAsociadas := ["RegimenControlSCVSArt432", "regimenControlAplicableArt432"] }
  , { unidadId := "art-433", categoria := .regla_determinista, resumen := "Potestad reglamentaria y resolutiva de dudas prácticas del Superintendente.", funcionesAsociadas := ["facultadNormativaSuperintendenteArt433"] }
  , { unidadId := "art-433-a", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-434", categoria := .estandar_abierto { unidadId := "art-434", conceptoIndeterminado := "realidad social y económica del país", motivoAbstencion := "La actualización periódica de montos mínimos de capital, pasivos y accionistas depende de la valoración discrecional de la coyuntura macroeconómica y social por el órgano de control.", autoridadInterprete := "Superintendente de Compañías, Valores y Seguros" }, resumen := "Actualización de montos mínimos de capital, pasivos y accionistas según realidad social y económica.", funcionesAsociadas := [] }
  , { unidadId := "art-435", categoria := .regla_determinista, resumen := "Nombramiento de Intendentes y reemplazo del Superintendente por Intendente Matriz.", funcionesAsociadas := ["reemplazaAlSuperintendenteArt435"] }
  , { unidadId := "art-436", categoria := .regla_determinista, resumen := "Envío de terna presidencial al CPCCS en máximo 30 días ante ausencia definitiva.", funcionesAsociadas := ["plazoTernaSuperintendenteDiasArt436", "envioTernaSuperintendenteEnPlazoArt436"] }
  , { unidadId := "art-437", categoria := .regla_determinista, resumen := "Nombramiento de delegados territoriales con atribuciones asignadas.", funcionesAsociadas := ["delegacionTerritorialValidaArt437"] }
  , { unidadId := "art-438", categoria := .regla_determinista, resumen := "Atribuciones del Superintendente, incl. cancelación de actos inscritos en infracción.", funcionesAsociadas := ["cancelacionActoInfractorPorSuperintendenteValidaArt438"] }
  , { unidadId := "art-439", categoria := .regla_determinista, resumen := "Difusión de resoluciones generales en Gaceta Societaria y Registro Oficial.", funcionesAsociadas := ["difusionGacetaSocietariaValidaArt439"] }
  , { unidadId := "art-440", categoria := .regla_derrotable, resumen := "Objeto de inspección y reserva de secretos empresariales salvo resolución motivada.", funcionesAsociadas := ["accesoSecretosEmpresarialesEnInspeccionPermitidoArt440"] }
  , { unidadId := "art-441", categoria := .regla_determinista, resumen := "Inspección de oficio, a petición calificada o por orden judicial Art. 17.", funcionesAsociadas := ["procedeInspeccionSCVSArt441"] }
  , { unidadId := "art-442", categoria := .regla_derrotable, resumen := "Informes reservados de inspección y término de hasta 30 días para descargos.", funcionesAsociadas := ["maxTerminoDescargosInspeccionDiasArt442", "terminoDescargosInspeccionValidoArt442", "divulgacionInformeInspeccionPermitidaArt442"] }
  , { unidadId := "art-443", categoria := .regla_derrotable, resumen := "Excepciones a reserva de informes (jueces, autoridades, ≥ 50 % sector público).", funcionesAsociadas := ["umbralSectorPublicoInfoOficioBpsArt443", "entregaInformeInspeccionPermitidaArt443"] }
  , { unidadId := "art-444", categoria := .regla_determinista, resumen := "Suministro a interesados de documentos e información de artículos 20 y 23.", funcionesAsociadas := ["entregaDocumentosArts20_23PermitidaArt444"] }
  , { unidadId := "art-445", categoria := .regla_derrotable, resumen := "Multa general hasta 12 SBU cuando no exista sanción especial, impugnable ante TDCA.", funcionesAsociadas := ["maxMultaGeneralSBUArt445", "multaGeneralSCVSValidaArt445"] }
  , { unidadId := "art-446", categoria := .regla_determinista, resumen := "Remisión obligatoria a la Fiscalía de hechos punibles hallados en inspección.", funcionesAsociadas := ["debeRemitirHechosAFiscaliaArt446"] }
  , { unidadId := "art-447", categoria := .regla_determinista, resumen := "Concurrencia del Superintendente o delegado a junta general a pedido de socio.", funcionesAsociadas := ["concurrenciaSCVSAJuntaProcedeArt447"] }
  , { unidadId := "art-448", categoria := .regla_determinista, resumen := "Prohibición a autoridades SCVS de adquirir participaciones o ejercer cargos en vigiladas.", funcionesAsociadas := ["incurreProhibicionAutoridadSCVSArt448"] }
  , { unidadId := "art-449", categoria := .regla_derrotable, resumen := "Contribución anual SCVS ≤ 1 por mil de activos reales (mitad si ≥ 50 % público).", funcionesAsociadas := ["tasaMaxContribucionPorMilArt449", "umbralCapitalPublicoMitadBpsArt449", "porcentajeMinPrimeraCuotaBpsArt449", "contribucionAnualEnTopeArt449", "habilitadaSegundaCuotaHasta31DicArt449"] }
  , { unidadId := "art-450", categoria := .regla_determinista, resumen := "Prelación de crédito privilegiado de primera clase para contribuciones SCVS.", funcionesAsociadas := ["esCreditoPrivilegiadoPrimeraClaseArt450"] }
  , { unidadId := "art-451", categoria := .regla_determinista, resumen := "Recaudación coactiva de contribuciones, intereses y multas mediante título de crédito.", funcionesAsociadas := ["procedeCoactivaSCVSArt451"] }
  , { unidadId := "art-452", categoria := .regla_determinista, resumen := "Presupuesto especial anual de SCVS aprobado por el Presidente de la República.", funcionesAsociadas := ["presupuestoSCVSValidoArt452"] }
  , { unidadId := "art-453", categoria := .regla_derrotable, resumen := "Administración e inversión de fondos institucionales y de reserva del personal.", funcionesAsociadas := ["inversionFondosSCVSValidaArt453"] }
  , { unidadId := "art-455", categoria := .regla_derrotable, resumen := "Exención tributaria de SCVS salvo gravámenes a cargo de terceros intervinientes.", funcionesAsociadas := ["actoExentoGravamenSCVSArt455"] }
  , { unidadId := "art-456", categoria := .no_operativa, resumen := "Remisión normativa supletoria al Código Orgánico Monetario y Financiero.", funcionesAsociadas := [] }
  , { unidadId := "art-457", categoria := .regla_determinista, resumen := "Tope general de multas de la Ley hasta 12 SBU y cobro para Ministerio de Salud.", funcionesAsociadas := ["maxMultaLeySBUArt457", "multaLeyEnTopeArt457"] }
  , { unidadId := "art-457-innum-1", categoria := .regla_determinista, resumen := "Multa hasta 10 SBU por acto cancelado y restauración de info en 60 días.", funcionesAsociadas := ["maxMultaSocioInfraccionSBUArt457_1", "plazoRestauracionInfoDiasArt457_1", "cumpleSancionYRestauracionArt457_1"] }
  , { unidadId := "art-458", categoria := .regla_determinista, resumen := "Entrega exclusiva de historial crediticio al Registro Crediticio del SINARDAP.", funcionesAsociadas := ["entregaHistorialCrediticioPermitidaArt458"] }
  , { unidadId := "art-459", categoria := .regla_determinista, resumen := "Reporte crediticio en periodicidad ≤ 1 mes y prohibición de cargos no solicitados.", funcionesAsociadas := ["maxPeriodicidadReporteCrediticioMesesArt459", "reporteCrediticioValidoArt459"] }
  , { unidadId := "art-460", categoria := .regla_determinista, resumen := "Multas de 50/20/100 SBU en info y base crediticia, y término de 30 días.", funcionesAsociadas := ["multaInfoFalsaDoloSBUArt460", "maxMultaInfoFalsaCulpaSBUArt460", "multaVentaBaseCrediticiaSBUArt460", "terminoPronunciamientoSuperintendenteDiasArt460", "sancionInfoYBaseCrediticiaValidaArt460"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Derecho de compañías unipersonales a afiliarse a gremios o cámaras de su actividad.", funcionesAsociadas := ["companiaUnipersonalPuedeAfiliarseGremioDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Exoneración tributaria para actos de EURL y transformaciones en empresas de la Ley.", funcionesAsociadas := ["actoExentoTributosEURL_DG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "Disposición general derogada sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_derrotable, resumen := "Nueve actos con aprobación previa SCVS, juramento y caducidad 7 años de control.", funcionesAsociadas := ["ActoAprobacionPreviaDG4", "plazoCaducidadControlPosteriorAniosDG4", "actoSocietarioAprobacionYControlDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Exigencia de resolución SCVS previa a la inscripción registral de cancelaciones.", funcionesAsociadas := ["cancelacionRequiereResolucionPreviaSCVS_DG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_derrotable, resumen := "Exención de firma de abogado en minuta predefinida de constitución simplificada.", funcionesAsociadas := ["requiereFirmaAbogadoEnMinutaDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "Sistema electrónico y desmaterializado para constitución simplificada.", funcionesAsociadas := ["tramiteConstitucionSimplificadaValidoDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "Interconexión obligatoria de entidades públicas Art. 225 CRE al sistema SCVS.", funcionesAsociadas := ["entidadPublicaObligadaInterconexionDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_determinista, resumen := "Uso obligatorio de firma electrónica notarial en constitución simplificada.", funcionesAsociadas := ["notarioHabilitadoConstitucionSimplificadaDG9"] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_derrotable, resumen := "Inspecciones posteriores al permiso salvo alto impacto y no exigencia previa.", funcionesAsociadas := ["inspeccionPreviaLicenciaPermitidaDG10"] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .definicion, resumen := "Conversión de salarios mínimos vitales a salarios básicos unificados (SBU).", funcionesAsociadas := ["equivaleASBUVigenteDG11"] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .definicion, resumen := "Actualización institucional a Superintendencia de Compañías, Valores y Seguros.", funcionesAsociadas := ["denominacionActualizadaValoresYSegurosDG12"] }
  , { unidadId := "disposicion-general-decima-tercera", categoria := .regla_determinista, resumen := "Exención de tasas registrales en disolución de oficio, liquidadores e intervención.", funcionesAsociadas := ["exentoTasaRegistralYCertificadosDG13"] }
  , { unidadId := "disposicion-general-decima-cuarta", categoria := .regla_determinista, resumen := "Carácter no vinculante ni generador de responsabilidad de absolución de consultas.", funcionesAsociadas := ["absolucionConsultaEsVinculanteDG14"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Reemplazo de socios PJ en nombre colectivo en 6 meses o disolución pleno derecho.", funcionesAsociadas := ["plazoReemplazoSociosPJMesesDT1", "nombreColectivoDisueltaPorSocioPJ_DT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Extensión de regla de reemplazo de socios PJ en 6 meses a comanditas.", funcionesAsociadas := ["comanditaDisueltaPorSocioPJ_DT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Acciones nominativas de socias extranjeras (6m, 3a disolución voluntaria, +12m).", funcionesAsociadas := ["plazoVigorNominativasMesesDT3", "plazoDisolucionVoluntariaPortadorAniosDT3", "plazoAdicionalPlenoDerechoMesesDT3", "exigenciaNominativaEnVigorDT3", "disueltaPlenoDerechoPorSociaPortadorDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Cumplimiento transitorio de obligaciones de dic/ene/feb en 4, 5 y 6 meses.", funcionesAsociadas := ["mesDiciembreDT4", "mesEneroDT4", "mesFebreroDT4", "plazoTransitorioDiciembreMesesDT4", "plazoTransitorioEneroMesesDT4", "plazoTransitorioFebreroMesesDT4", "plazoTransitorioPorMesDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Ultraactividad normativa para liquidaciones iniciadas antes de vigencia de la Ley.", funcionesAsociadas := ["aplicaNormaAnteriorLiquidacionEnCursoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_derrotable, resumen := "Ultraactividad de trámites pendientes hasta cancelación salvo reactivación posterior.", funcionesAsociadas := ["aplicaNormaAnteriorTramitePendienteDT6"] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Cláusula de elaboración de codificación y orden de publicación en Registro Oficial.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-vigencia", categoria := .no_operativa, resumen := "Cláusula de entrada en vigencia a partir de la publicación en Registro Oficial.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lc_b7_subordinada_nunca_adquiere_acciones_matriz_art429_4 :
    adquisicionAccionesMatrizValidaArt429_4 true true = false := by
  rfl

theorem thm_lc_b7_quiebra_impide_prescripcion_socios_art420 :
    ∀ (a : Anios) (c : Bool),
      responsabilidadSocioPrescritaArt420 a true c = false := by
  intro a c
  rfl

theorem thm_lc_b7_diligencia_preparatoria_no_accede_informe_art443 :
    ∀ (j a : Bool) (p : PuntosBase),
      entregaInformeInspeccionPermitidaArt443 true j a p = false := by
  intro j a p
  rfl

theorem thm_lc_b7_emigracion_vedada_a_intervenida_art419_c :
    ∀ (d l c : Bool),
      trasladoDomicilioAlExtranjeroPermitidoArt419_c d true l c = false := by
  intro d l c
  unfold trasladoDomicilioAlExtranjeroPermitidoArt419_c
  simp

theorem thm_lc_b7_multa_general_acotada_en_12_sbu_art445 :
    ∀ (e : Bool) (m : SBU),
      multaGeneralSCVSValidaArt445 e m = true →
      1 ≤ m.cantidad ∧ m.cantidad ≤ 12 := by
  intro e m hm
  unfold multaGeneralSCVSValidaArt445 maxMultaGeneralSBUArt445 at hm
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hm
  exact hm.2

theorem thm_lc_b7_restauracion_acto_cancelado_en_60_dias_art457_1 :
    ∀ (m : SBU) (d : Dias),
      cumpleSancionYRestauracionArt457_1 m d = true →
      d.valor ≤ 60 := by
  intro m d hd
  unfold cumpleSancionYRestauracionArt457_1 plazoRestauracionInfoDiasArt457_1 at hd
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
  exact hd.2

theorem thm_lc_b7_consulta_societaria_no_vinculante_dg14 :
    absolucionConsultaEsVinculanteDG14 true = false := by
  rfl

theorem thm_lc_b7_entrega_crediticia_exclusiva_sinardap_art458 :
    entregaHistorialCrediticioPermitidaArt458 false = false := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    aumentoCapitalSucursalValidoArt415_1 .nuevosEnviosCasaMatriz true = true ∧
    aumentoCapitalSucursalValidoArt415_1 .compensacionCreditosSegmentacion false = true ∧
    aumentoCapitalSucursalValidoArt415_1 .compensacionCreditosSegmentacion true = false ∧
    representanteExtranjeroHabilArt416 true true = true ∧
    representanteExtranjeroHabilArt416 true false = false ∧
    sometidaALeyesEcuatorianasArt418 true = true ∧
    sometidaALeyesEcuatorianasArt418 false = false ∧
    apoderadoRenuncianteCesaEnFuncionesArt419 false ⟨29⟩ false false = false ∧
    apoderadoRenuncianteCesaEnFuncionesArt419 false ⟨30⟩ false false = true ∧
    apoderadoRenuncianteCesaEnFuncionesArt419 false ⟨31⟩ false false = true ∧
    apoderadoRenuncianteCesaEnFuncionesArt419 false ⟨30⟩ true false = false ∧
    cambioDomicilioHaciaEcuadorPermitidoArt419_a false true true = true ∧
    cambioDomicilioHaciaEcuadorPermitidoArt419_a true true true = false ∧
    escrituraCambioDomicilioAEcuadorValidaArt419_b true true true false = true ∧
    escrituraCambioDomicilioAEcuadorValidaArt419_b true true true true = false ∧
    trasladoDomicilioAlExtranjeroPermitidoArt419_c true false false false = true ∧
    trasladoDomicilioAlExtranjeroPermitidoArt419_c true false true false = false ∧
    acuerdoTrasladoExtranjeroValidoArt419_d ⟨10000⟩ ⟨7499⟩ true true = false ∧
    acuerdoTrasladoExtranjeroValidoArt419_d ⟨10000⟩ ⟨7500⟩ true true = true ∧
    acuerdoTrasladoExtranjeroValidoArt419_d ⟨10000⟩ ⟨7501⟩ true true = true ∧
    socioTieneDerechoSeparacionArt419_e true = true ∧
    socioTieneDerechoSeparacionArt419_e false = false ∧
    solicitudCambioDomicilioCompletaArt419_f 2 true true true = false ∧
    solicitudCambioDomicilioCompletaArt419_f 3 true true true = true ∧
    solicitudCambioDomicilioCompletaArt419_f 4 true true true = true ∧
    inscripcionTrasladoDomicilioProcedeArt419_g true = true ∧
    inscripcionTrasladoDomicilioProcedeArt419_g false = false ∧
    trasladoInternacionalSurteEfectoArt419_h true = true ∧
    presumeSubsistenciaEnEcuadorArt419_i false = true ∧
    responsabilidadSolidariaPostTrasladoArt419_j true true = true := by
  decide

example :
    responsabilidadSocioPrescritaArt420 ⟨4⟩ false false = false ∧
    responsabilidadSocioPrescritaArt420 ⟨5⟩ false false = true ∧
    responsabilidadSocioPrescritaArt420 ⟨6⟩ false false = true ∧
    aplicaPrescripcionQuinquenalArt421 false false = true ∧
    aplicaPrescripcionQuinquenalArt421 false true = false ∧
    reclamoLiquidadorContraSociosValidoArt422 ⟨100⟩ ⟨100⟩ = true ∧
    reclamoLiquidadorContraSociosValidoArt422 ⟨101⟩ ⟨100⟩ = false ∧
    cumpleEstadosFinancierosGrupoArt429 true true true true = true ∧
    cumpleEstadosFinancierosGrupoArt429 true true true false = false ∧
    esGrupoEmpresarialReconocidoArt429_1 .vertical = true ∧
    esSubordinadaGrupoVerticalArt429_2 .filialDirecta = true ∧
    esSubordinadaGrupoVerticalArt429_2 .matriz = false ∧
    presumeSubordinacionArt429_3 ⟨10000⟩ ⟨4999⟩ false = false ∧
    presumeSubordinacionArt429_3 ⟨10000⟩ ⟨5000⟩ false = false ∧
    presumeSubordinacionArt429_3 ⟨10000⟩ ⟨5001⟩ false = true ∧
    adquisicionAccionesMatrizValidaArt429_4 false true = true ∧
    configuraGrupoHorizontalArt429_5 true false = true ∧
    configuraGrupoHorizontalArt429_5 false false = false ∧
    configuraGrupoEmpresarialArt429_6 true true true = true ∧
    configuraGrupoEmpresarialArt429_6 true false true = false ∧
    conformacionVoluntariaGrupoPermitidaArt429_7 true true = true ∧
    responsabilidadGrupoPorObligacionSubordinadaArt429_8 false true false = true ∧
    responsabilidadGrupoPorObligacionSubordinadaArt429_8 false true true = false ∧
    declaracionControlGrupoEnPlazoArt429_9 ⟨29⟩ true = true ∧
    declaracionControlGrupoEnPlazoArt429_9 ⟨30⟩ true = true ∧
    declaracionControlGrupoEnPlazoArt429_9 ⟨31⟩ true = false ∧
    requiereInformeEspecialGrupoArt429_10 true = true ∧
    requiereInformeEspecialGrupoArt429_10 false = false ∧
    operacionIntragrupoRegularArt429_11 true true = true ∧
    operacionIntragrupoRegularArt429_11 true false = false := by
  decide

example :
    cumpleContabilidadGrupoArt429_12 true true true = true ∧
    cumpleContabilidadGrupoArt429_12 true true false = false ∧
    extensionClausulaArbitralGrupoArt429_13 true false = true ∧
    extensionClausulaArbitralGrupoArt429_13 true true = false ∧
    autorizacionEnajenacionSubsidiariaTotalValidaArt429_14 true false false 10000 7499 = false ∧
    autorizacionEnajenacionSubsidiariaTotalValidaArt429_14 true false false 10000 7500 = true ∧
    autorizacionEnajenacionSubsidiariaTotalValidaArt429_14 true false false 10000 7501 = true ∧
    competenciaConcurrenteMatrizSubsidiariaArt429_15 true = true ∧
    competenciaConcurrenteMatrizSubsidiariaArt429_15 false = false ∧
    autonomiaOrganismoControlArt430 true = true ∧
    sujetoAVigilanciaSCVSArt431 .sociedadPorAccionesSimplificada = true ∧
    sujetoAVigilanciaSCVSArt431 .otroNoVigilado = false ∧
    regimenControlAplicableArt432 true true = .exceptuadaBancosSeguros ∧
    regimenControlAplicableArt432 false true = .aprobacionPrevia ∧
    regimenControlAplicableArt432 false false = .exPost ∧
    facultadNormativaSuperintendenteArt433 true = true ∧
    reemplazaAlSuperintendenteArt435 true true = true ∧
    reemplazaAlSuperintendenteArt435 false true = false ∧
    envioTernaSuperintendenteEnPlazoArt436 ⟨29⟩ true = true ∧
    envioTernaSuperintendenteEnPlazoArt436 ⟨30⟩ true = true ∧
    envioTernaSuperintendenteEnPlazoArt436 ⟨31⟩ true = false ∧
    delegacionTerritorialValidaArt437 true = true ∧
    cancelacionActoInfractorPorSuperintendenteValidaArt438 true true true = true ∧
    cancelacionActoInfractorPorSuperintendenteValidaArt438 false true true = false ∧
    difusionGacetaSocietariaValidaArt439 true true true = true ∧
    difusionGacetaSocietariaValidaArt439 true true false = false ∧
    accesoSecretosEmpresarialesEnInspeccionPermitidoArt440 true true = true ∧
    accesoSecretosEmpresarialesEnInspeccionPermitidoArt440 true false = false ∧
    procedeInspeccionSCVSArt441 false false true = true ∧
    procedeInspeccionSCVSArt441 false false false = false := by
  decide

example :
    terminoDescargosInspeccionValidoArt442 ⟨0⟩ = false ∧
    terminoDescargosInspeccionValidoArt442 ⟨1⟩ = true ∧
    terminoDescargosInspeccionValidoArt442 ⟨29⟩ = true ∧
    terminoDescargosInspeccionValidoArt442 ⟨30⟩ = true ∧
    terminoDescargosInspeccionValidoArt442 ⟨31⟩ = false ∧
    divulgacionInformeInspeccionPermitidaArt442 true = true ∧
    divulgacionInformeInspeccionPermitidaArt442 false = false ∧
    entregaInformeInspeccionPermitidaArt443 false false false ⟨4999⟩ = false ∧
    entregaInformeInspeccionPermitidaArt443 false false false ⟨5000⟩ = true ∧
    entregaInformeInspeccionPermitidaArt443 false false false ⟨5001⟩ = true ∧
    entregaDocumentosArts20_23PermitidaArt444 true = true ∧
    multaGeneralSCVSValidaArt445 false ⟨0⟩ = false ∧
    multaGeneralSCVSValidaArt445 false ⟨1⟩ = true ∧
    multaGeneralSCVSValidaArt445 false ⟨11⟩ = true ∧
    multaGeneralSCVSValidaArt445 false ⟨12⟩ = true ∧
    multaGeneralSCVSValidaArt445 false ⟨13⟩ = false ∧
    debeRemitirHechosAFiscaliaArt446 true = true ∧
    concurrenciaSCVSAJuntaProcedeArt447 true = true ∧
    incurreProhibicionAutoridadSCVSArt448 true false = true ∧
    incurreProhibicionAutoridadSCVSArt448 false false = false ∧
    contribucionAnualEnTopeArt449 ⟨1000⟩ ⟨1⟩ ⟨4999⟩ = true ∧
    contribucionAnualEnTopeArt449 ⟨1000⟩ ⟨2⟩ ⟨4999⟩ = false ∧
    contribucionAnualEnTopeArt449 ⟨2000⟩ ⟨1⟩ ⟨5000⟩ = true ∧
    contribucionAnualEnTopeArt449 ⟨2000⟩ ⟨2⟩ ⟨5000⟩ = false ∧
    contribucionAnualEnTopeArt449 ⟨2000⟩ ⟨2⟩ ⟨5001⟩ = false ∧
    habilitadaSegundaCuotaHasta31DicArt449 ⟨10000⟩ ⟨4999⟩ = false ∧
    habilitadaSegundaCuotaHasta31DicArt449 ⟨10000⟩ ⟨5000⟩ = true ∧
    habilitadaSegundaCuotaHasta31DicArt449 ⟨10000⟩ ⟨5001⟩ = true := by
  decide

example :
    esCreditoPrivilegiadoPrimeraClaseArt450 true = true ∧
    procedeCoactivaSCVSArt451 true true = true ∧
    presupuestoSCVSValidoArt452 true true = true ∧
    inversionFondosSCVSValidaArt453 false true false = true ∧
    inversionFondosSCVSValidaArt453 false false false = false ∧
    actoExentoGravamenSCVSArt455 false = true ∧
    actoExentoGravamenSCVSArt455 true = false ∧
    multaLeyEnTopeArt457 ⟨0⟩ = false ∧
    multaLeyEnTopeArt457 ⟨1⟩ = true ∧
    multaLeyEnTopeArt457 ⟨11⟩ = true ∧
    multaLeyEnTopeArt457 ⟨12⟩ = true ∧
    multaLeyEnTopeArt457 ⟨13⟩ = false ∧
    cumpleSancionYRestauracionArt457_1 ⟨0⟩ ⟨60⟩ = false ∧
    cumpleSancionYRestauracionArt457_1 ⟨1⟩ ⟨60⟩ = true ∧
    cumpleSancionYRestauracionArt457_1 ⟨9⟩ ⟨60⟩ = true ∧
    cumpleSancionYRestauracionArt457_1 ⟨10⟩ ⟨60⟩ = true ∧
    cumpleSancionYRestauracionArt457_1 ⟨11⟩ ⟨60⟩ = false ∧
    cumpleSancionYRestauracionArt457_1 ⟨10⟩ ⟨59⟩ = true ∧
    cumpleSancionYRestauracionArt457_1 ⟨10⟩ ⟨61⟩ = false ∧
    entregaHistorialCrediticioPermitidaArt458 true = true ∧
    reporteCrediticioValidoArt459 ⟨0⟩ true false = false ∧
    reporteCrediticioValidoArt459 ⟨1⟩ true false = true ∧
    reporteCrediticioValidoArt459 ⟨2⟩ true false = false ∧
    sancionInfoYBaseCrediticiaValidaArt460 true false false ⟨49⟩ ⟨30⟩ = false ∧
    sancionInfoYBaseCrediticiaValidaArt460 true false false ⟨50⟩ ⟨30⟩ = true ∧
    sancionInfoYBaseCrediticiaValidaArt460 true false false ⟨51⟩ ⟨30⟩ = false ∧
    sancionInfoYBaseCrediticiaValidaArt460 false true false ⟨0⟩ ⟨30⟩ = false ∧
    sancionInfoYBaseCrediticiaValidaArt460 false true false ⟨1⟩ ⟨30⟩ = true ∧
    sancionInfoYBaseCrediticiaValidaArt460 false true false ⟨19⟩ ⟨30⟩ = true ∧
    sancionInfoYBaseCrediticiaValidaArt460 false true false ⟨20⟩ ⟨30⟩ = true ∧
    sancionInfoYBaseCrediticiaValidaArt460 false true false ⟨21⟩ ⟨30⟩ = false ∧
    sancionInfoYBaseCrediticiaValidaArt460 false false true ⟨99⟩ ⟨30⟩ = false ∧
    sancionInfoYBaseCrediticiaValidaArt460 false false true ⟨100⟩ ⟨30⟩ = true ∧
    sancionInfoYBaseCrediticiaValidaArt460 false false true ⟨101⟩ ⟨30⟩ = false ∧
    sancionInfoYBaseCrediticiaValidaArt460 true false false ⟨50⟩ ⟨29⟩ = true ∧
    sancionInfoYBaseCrediticiaValidaArt460 true false false ⟨50⟩ ⟨31⟩ = false := by
  decide

example :
    companiaUnipersonalPuedeAfiliarseGremioDG1 true true = true ∧
    actoExentoTributosEURL_DG2 true false = true ∧
    actoSocietarioAprobacionYControlDG4 .fusion true true ⟨6⟩ = true ∧
    actoSocietarioAprobacionYControlDG4 .fusion true true ⟨7⟩ = true ∧
    actoSocietarioAprobacionYControlDG4 .fusion true true ⟨8⟩ = false ∧
    cancelacionRequiereResolucionPreviaSCVS_DG5 true = true ∧
    requiereFirmaAbogadoEnMinutaDG6 true = false ∧
    requiereFirmaAbogadoEnMinutaDG6 false = true ∧
    tramiteConstitucionSimplificadaValidoDG7 true = true ∧
    entidadPublicaObligadaInterconexionDG8 true = true ∧
    notarioHabilitadoConstitucionSimplificadaDG9 true = true ∧
    inspeccionPreviaLicenciaPermitidaDG10 true false = true ∧
    inspeccionPreviaLicenciaPermitidaDG10 false false = false ∧
    equivaleASBUVigenteDG11 true = true ∧
    denominacionActualizadaValoresYSegurosDG12 true = true ∧
    exentoTasaRegistralYCertificadosDG13 true = true ∧
    absolucionConsultaEsVinculanteDG14 false = true ∧
    nombreColectivoDisueltaPorSocioPJ_DT1 true false ⟨5⟩ = false ∧
    nombreColectivoDisueltaPorSocioPJ_DT1 true false ⟨6⟩ = false ∧
    nombreColectivoDisueltaPorSocioPJ_DT1 true false ⟨7⟩ = true ∧
    comanditaDisueltaPorSocioPJ_DT2 true false ⟨6⟩ = false ∧
    comanditaDisueltaPorSocioPJ_DT2 true false ⟨7⟩ = true ∧
    exigenciaNominativaEnVigorDT3 ⟨5⟩ = false ∧
    exigenciaNominativaEnVigorDT3 ⟨6⟩ = true ∧
    exigenciaNominativaEnVigorDT3 ⟨7⟩ = true ∧
    disueltaPlenoDerechoPorSociaPortadorDT3 true false 12 3 = false ∧
    disueltaPlenoDerechoPorSociaPortadorDT3 true false 13 2 = false ∧
    disueltaPlenoDerechoPorSociaPortadorDT3 true false 13 3 = true ∧
    disueltaPlenoDerechoPorSociaPortadorDT3 true false 13 4 = true ∧
    plazoTransitorioPorMesDT4 11 = ⟨0⟩ ∧
    plazoTransitorioPorMesDT4 12 = ⟨4⟩ ∧
    plazoTransitorioPorMesDT4 13 = ⟨0⟩ ∧
    plazoTransitorioPorMesDT4 1 = ⟨5⟩ ∧
    plazoTransitorioPorMesDT4 2 = ⟨6⟩ ∧
    plazoTransitorioPorMesDT4 3 = ⟨0⟩ ∧
    aplicaNormaAnteriorLiquidacionEnCursoDT5 true = true ∧
    aplicaNormaAnteriorTramitePendienteDT6 true false = true ∧
    aplicaNormaAnteriorTramitePendienteDT6 true true = false := by
  decide

end LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque07
