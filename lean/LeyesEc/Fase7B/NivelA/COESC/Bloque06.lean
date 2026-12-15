import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COESC.Bloque06

Formalización granular integral de las 111 unidades del Bloque06 del
**Código Orgánico de la Economía Social de los Conocimientos, Creatividad e Innovación (COESC)**
(`codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion`):
- Libro III, Título VII, Caps. III–VI: Espectáculos públicos, medidas en frontera (suspensión 5 días,
  notificación 2 días, multa 1,5–142 SBU, caducidad 5+5 días hábiles), uso indebido en Internet y
  nombres de dominio, observancia negativa administrativa (15 días contestación y 15 días prueba,
  prohibición de reclamo de daños y costas), acción reivindicatoria e impugnación (Arts. 573–597)
- Libro IV: Financiamiento e incentivos — pre-asignación del 0,55 % del PIB y contribuciones
  (1 % hidrocarburos, 1 % telecomunicaciones, 50 % del 1 % IESS), deducción 100 % dual hasta
  3,5 SBU/tutor, participación estatal 10 % en proyectos, reducción IR 10 %/8 %/6 % y exoneración
  con >= 10 % reinversión, capital semilla (5 %–10 %), capital de riesgo, incentivos tributarios
  de innovación social (2 períodos anticipo, 5 años tecnología libre), mercado de valores y
  control ex post (Arts. 598–628)
- Disposiciones Generales 1.ª a 34.ª: prelación de tratados, centros de transferencia, saldos
  IES, obsolescencia programada, datos personales, patentes de segundo uso, IAEN y FOPEDEUPO
- Disposiciones Transitorias 1.ª a 23.ª: transición IEPI (90 días / 2 años), WiFi gratuito (1+1 año),
  software libre (180 días / 5 años), pre-asignación desde 5.º año, Conservatorios a Universidad
  de las Artes (3 años / 5+5 años) y plazos reglamentarios (180 / 365+365 días).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COESC.Bloque06

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion"
def codigoPadre : String := "COESC"
def bloqueId : String := "Bloque06"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-573", "art-574", "art-575", "art-577", "art-578", "art-579", "art-580", "art-581"
  , "art-582", "art-583", "art-584", "art-585", "art-586", "art-587", "art-588", "art-589"
  , "art-591", "art-592", "art-593", "art-594", "art-595", "art-596", "art-597", "art-598"
  , "art-599", "art-600", "art-601", "art-602", "art-603", "art-604", "art-605", "art-606"
  , "art-607", "art-608", "art-609", "art-610", "art-611", "art-612", "art-613", "art-614"
  , "art-615", "art-616", "art-617", "art-618", "art-619", "art-620", "art-621", "art-622"
  , "art-623", "art-624", "art-625", "art-626", "art-627", "art-628"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-general-decima", "disposicion-general-decima-primera", "disposicion-general-decima-segunda"
  , "disposicion-general-decima-tercera", "disposicion-general-decima-cuarta", "disposicion-general-decima-quinta"
  , "disposicion-general-decima-sexta", "disposicion-general-decima-septima", "disposicion-general-decima-octava"
  , "disposicion-general-decima-novena", "disposicion-general-vigesima", "disposicion-general-vigesima-primera"
  , "disposicion-general-vigesima-segunda", "disposicion-general-vigesima-tercera", "disposicion-general-vigesima-cuarta"
  , "disposicion-general-vigesima-quinta", "disposicion-general-vigesima-sexta", "disposicion-general-vigesima-septima"
  , "disposicion-general-vigesima-octava", "disposicion-general-vigesima-novena", "disposicion-general-trigesima"
  , "disposicion-general-trigesima-primera", "disposicion-general-trigesima-segunda", "disposicion-general-trigesima-tercera"
  , "disposicion-general-trigesima-cuarta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-primera"
  , "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-tercera"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Décimas de Salario Básico Unificado (`15` = 1,5 SBU; `35` = 3,5 SBU; `1420` = 142,0 SBU). -/
structure DecimasSBU where
  decimas : Nat
  deriving DecidableEq, Repr, BEq, Ord

/-- Art. 587 COESC: medida ordenable sobre nombre de dominio registrado de mala fe. -/
inductive RemedioDominioInternetArt587 where
  | cancelacion
  | transferenciaAlTitular
  deriving DecidableEq, Repr, BEq

/-- Art. 596 COESC: objetos susceptibles de acción reivindicatoria judicial. -/
inductive ObjetoReivindicacionPIArt596 where
  | marca
  | patente
  | certificadoObtentor
  | disenoIndustrial
  | esquemaTrazadoCircuitoIntegrado
  deriving DecidableEq, Repr, BEq

/-- Art. 597 COESC: materia del acto impugnado en sede administrativa para efecto suspensivo. -/
inductive MateriaRecursoAdminPIArt597 where
  | resolucionGeneralPI
  | licenciaObligatoria
  | observanciaNegativa
  deriving DecidableEq, Repr, BEq

/-- Art. 600 COESC: clasificación legal de los incentivos del Libro IV. -/
inductive TipoIncentivoArt600 where
  | financiero
  | administrativo
  | tributario
  deriving DecidableEq, Repr, BEq

/-- Art. 604 COESC: mecanismos de financiamiento para talento humano y movilidad. -/
inductive MecanismoTalentoHumanoArt604 where
  | beca
  | creditoEducativo
  | ayudaEconomica
  deriving DecidableEq, Repr, BEq

/-- Art. 615 COESC: ubicación del actor para reducción porcentual de tarifa del IR. -/
inductive UbicacionActorInvestigacionArt615 where
  | ciudadDelConocimiento
  | otroEspacioDelConocimiento
  | restoDeActores
  deriving DecidableEq, Repr, BEq

/-- Disposición General Vigésima: categoría de saldo presupuestario de IES públicas. -/
inductive TipoSaldoIESDG20 where
  | comprometidoNoDevengado
  | noComprometidoAutogestionOCreditoOCooperacion
  | noComprometidoOrdinario
  deriving DecidableEq, Repr, BEq

/-- Disposición General Vigésima Séptima: excepción o régimen aplicable a base de datos personales. -/
inductive RegimenBaseDatosDG27 where
  | tratamientoOrdinarioConAutorizacion
  | entidadPublicaEstadisticaCientificaSaludConSupresion
  | ambitoPersonalODomestico
  | archivoPeriodisticoOEditorial
  | datosSensiblesAtentatoriosPrivacidad
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes y funciones ejecutables por artículo / grupo coherente
-- ============================================================================

-- Arts. 573–583: Espectáculos públicos, auxilio policial y medidas en frontera
def requiereAutorizacionEspectaculoArt573
    (comunicacionPublicaProtegida comunicacionNoSignificativa
     titularEsOrganizadorSoloSusObras titularNoEsSocioSociedadGestion : Bool) : Bool :=
  if !comunicacionPublicaProtegida then false
  else if comunicacionNoSignificativa || titularEsOrganizadorSoloSusObras || titularNoEsSocioSociedadGestion then false
  else true

def policiaDebeAuxiliarAutoridadDIArt574 (solicitudDeServidoresDI : Bool) : Bool :=
  solicitudDeServidoresDI

def maxDiasSuspensionAduaneraArt575 : Dias := ⟨5⟩

def suspensionAduaneraDentroLimiteArt575 (diasSuspension : Dias) (mercaderiaInfractora : Bool) : Bool :=
  mercaderiaInfractora && diasSuspension.valor ≥ 1 && diasSuspension.valor ≤ maxDiasSuspensionAduaneraArt575.valor

def solicitudSuspensionAduaneraValidaArt577
    (infoNecesaria descripcionDetalladaDerechosYProductos : Bool) : Bool :=
  infoNecesaria && descripcionDetalladaDerechosYProductos

def inspeccionAduaneraEquitativaValidaArt578
    (oportunidadTitular oportunidadEquivalenteImportador proteccionConfidencial : Bool) : Bool :=
  oportunidadTitular && oportunidadEquivalenteImportador && proteccionConfidencial

def garantiaFronteraValidaArt579
    (fianzaOCaucionJuratoria montoProporcionalImpacto vigenteDuranteSuspension : Bool) : Bool :=
  fianzaOCaucionJuratoria && montoProporcionalImpacto && vigenteDuranteSuspension

def plazoNotificacionAduaneraDiasArt580 : Dias := ⟨2⟩

def notificacionAduaneraEnPlazoArt580 (diasHastaNotificacion : Dias) (notificoTitularYConsignatario : Bool) : Bool :=
  notificoTitularYConsignatario && diasHastaNotificacion.valor ≤ plazoNotificacionAduaneraDiasArt580.valor

def multaMinimaFronteraDecimasSBUArt581 : DecimasSBU := ⟨15⟩
def multaMaximaFronteraDecimasSBUArt581 : DecimasSBU := ⟨1420⟩

def sancionMultaFronteraValidaArt581 (infraccionDeterminada : Bool) (multa : DecimasSBU) : Bool :=
  infraccionDeterminada &&
  multa.decimas ≥ multaMinimaFronteraDecimasSBUArt581.decimas &&
  multa.decimas ≤ multaMaximaFronteraDecimasSBUArt581.decimas

def diasBaseSuspensionAduaneraArt582 : Dias := ⟨5⟩
def diasProrrogaSuspensionAduaneraArt582 : Dias := ⟨5⟩

def suspensionAduaneraSeMantieneArt582
    (accionPrincipalIniciada : Bool) (prorrogaConcedidaAPeticion : Bool)
    (diasHabilesDesdeNotificacion : Dias) : Bool :=
  if accionPrincipalIniciada then true
  else
    let limite :=
      if prorrogaConcedidaAPeticion then
        diasBaseSuspensionAduaneraArt582.valor + diasProrrogaSuspensionAduaneraArt582.valor
      else diasBaseSuspensionAduaneraArt582.valor
    diasHabilesDesdeNotificacion.valor ≤ limite

def sujetoAMedidasFronteraArt583 (cantidadPequenaSinCaracterComercial equipajeOPequenaPartida : Bool) : Bool :=
  !(cantidadPequenaSinCaracterComercial && equipajeOPequenaPartida)

-- Arts. 584, 587–589, 591–597: Uso indebido en Internet, observancia negativa y reivindicación
def tutelaDominioInternetLegitimadaArt584
    (esTitularMarcaODI dominioIdenticoSimilarODilucionMalaFe
     esPersonaNaturalIdentificada sinConsentimientoPropioOHerederos : Bool) : Bool :=
  (esTitularMarcaODI && dominioIdenticoSimilarODilucionMalaFe) ||
  (esPersonaNaturalIdentificada && sinConsentimientoPropioOHerederos)

def ordenDominioMalaFeArt587 (registroOUsoMalaFe : Bool) (_remedio : RemedioDominioInternetArt587) : Bool :=
  registroOUsoMalaFe

def competenciaDominioDomicilioPaisArt588
    (registranteEnPais proveedorAlojamientoEnPais autoridadORegistroEnPais : Bool) : Bool :=
  registranteEnPais || proveedorAlojamientoEnPais || autoridadORegistroEnPais

def observanciaNegativaAdminAdmisibleArt589
    (esSignoDistintivo : Bool) (_recibioApercibimientoPrevio : Bool) : Bool :=
  !esSignoDistintivo

def notificacionObservanciaNegativaValidaArt591 (notificadoTitularOApoderadoRegistrado : Bool) : Bool :=
  notificadoTitularOApoderadoRegistrado

def terminoContestacionObsNegDiasArt592 : Dias := ⟨15⟩

def contestacionObsNegEnTerminoArt592 (diasHabilesDesdeNotificacion : Dias) : Bool :=
  diasHabilesDesdeNotificacion.valor ≥ 1 &&
  diasHabilesDesdeNotificacion.valor ≤ terminoContestacionObsNegDiasArt592.valor

def terminoPruebaObsNegDiasArt593 : Dias := ⟨15⟩

def solicitudAudienciaObsNegOportunaArt593 (diasDentroTerminoPrueba : Dias) : Bool :=
  diasDentroTerminoPrueba.valor ≥ 1 &&
  diasDentroTerminoPrueba.valor ≤ terminoPruebaObsNegDiasArt593.valor

def resolucionMotivadaObsNegProcedeArt594 (vencidoPruebaORealizadaAudiencia : Bool) : Bool :=
  vencidoPruebaORealizadaAudiencia

def reclamoDanosCostasObsNegAdmisibleArt595 (_reclamaTitular : Bool) : Bool :=
  false

def accionReivindicatoriaProcedeArt596
    (_objeto : ObjetoReivindicacionPIArt596) (obtenidoSinDerechoOEnPerjuicioCotitular viaOrdinaria : Bool) : Bool :=
  obtenidoSinDerechoOEnPerjuicioCotitular && viaOrdinaria

def recursoAdminTieneEfectoSuspensivoArt597 (materia : MateriaRecursoAdminPIArt597) : Bool :=
  match materia with
  | .resolucionGeneralPI => true
  | .licenciaObligatoria | .observanciaNegativa => false

-- Arts. 600–602, 604–605, 607, 609–617, 619–628: Financiamiento e incentivos
def incentivoClasificadoArt600 (t : TipoIncentivoArt600) : Bool :=
  match t with
  | .financiero | .administrativo | .tributario => true

def actorHabilitadoIncentivosArt601 (acreditadoORegistrado : Bool) : Bool :=
  acreditadoORegistrado

def contribucionHidrocarburosBpsArt602 : PuntosBase := ⟨100⟩
def contribucionTelecomBpsArt602 : PuntosBase := ⟨100⟩
def contribucionPlanillaIESSBpsArt602 : PuntosBase := ⟨100⟩
def fraccionExIECEBpsArt602 : PuntosBase := ⟨5000⟩
def pisoPreAsignacionPIBBpsArt602 : PuntosBase := ⟨55⟩

def calcularPreAsignacionSNCTISAArt602
    (baseNetaHidrocarburos ingresosTelecom planillasIESS tributosIESNoExoneradas pibAnterior : Nat)
    (crisisBalanzaPagos : Bool) : Nat :=
  let aporteHidro := aplicarPuntosBase baseNetaHidrocarburos contribucionHidrocarburosBpsArt602
  let aporteTelecom := aplicarPuntosBase ingresosTelecom contribucionTelecomBpsArt602
  let aporteIESS := aplicarPuntosBaseProrrateo planillasIESS contribucionPlanillaIESSBpsArt602 fraccionExIECEBpsArt602.valor 10000
  let sumaFuentes := aporteHidro + aporteTelecom + aporteIESS + tributosIESNoExoneradas
  let pisoPIB := aplicarPuntosBase pibAnterior pisoPreAsignacionPIBBpsArt602
  if crisisBalanzaPagos then sumaFuentes
  else max sumaFuentes pisoPIB

def mecanismoTalentoHumanoValidoArt604 (m : MecanismoTalentoHumanoArt604) : Bool :=
  match m with
  | .beca | .creditoEducativo | .ayudaEconomica => true

def lineaCreditoPreferenteValidaArt605 (condicionesPreferentes coordinadaConSENESCYT : Bool) : Bool :=
  condicionesPreferentes && coordinadaConSENESCYT

def licenciaEstudiosServidorPublicoValidaArt607
    (pertinenciaMotivadaUATH duranteTiempoOficialEstudios : Bool) : Bool :=
  pertinenciaMotivadaUATH && duranteTiempoOficialEstudios

def correspondePuntajeAdicionalExcelenciaArt609 (acreedorReconocimientoExcelencia : Bool) : Bool :=
  acreedorReconocimientoExcelencia

def minAniosContratacionBecariosArt610 : Anios := ⟨1⟩

def proveedorAptoPuntajeAdicionalArt610
    (gastosCuartoNivelEcuatoriano receptoraFormacionDual pasantiasEdSup : Bool)
    (contratoBecarioPublico : Bool) (aniosContratacionBecario : Anios) : Bool :=
  gastosCuartoNivelEcuatoriano || receptoraFormacionDual || pasantiasEdSup ||
  (contratoBecarioPublico && aniosContratacionBecario.valor ≥ minAniosContratacionBecariosArt610.valor)

def procedimientoAbreviadoMigratorioCientificoArt611
    (extranjeroNoResidente tituloAlMenosMaestria experienciaRelevante : Bool) : Bool :=
  extranjeroNoResidente && tituloAlMenosMaestria && experienciaRelevante

def prioridadCompraPublicaNacionalArt612 (incorporaObrasOPrestacionesNacionalesLibroIIITituloII : Bool) : Bool :=
  incorporaObrasOPrestacionesNacionalesLibroIIITituloII

def deduccionAdicionalTalentoBpsArt613 : PuntosBase := ⟨10000⟩
def topeTutorDualDecimasSBUArt613 : DecimasSBU := ⟨35⟩

def deduccionAdicionalCompensacionYBecasArt613 (montoElegible : Nat) : Nat :=
  aplicarPuntosBase montoElegible deduccionAdicionalTalentoBpsArt613

def deduccionAdicionalTutorDualDentroTopeArt613 (sueldoTutor : DecimasSBU) : Bool :=
  sueldoTutor.decimas ≤ topeTutorDualDecimasSBUArt613.decimas

def participacionEstadoProyectoFinanciadoBpsArt614 : PuntosBase := ⟨1000⟩

def participacionEstadoBeneficiosProyectoArt614
    (financiadoPorEstado protegidoPorPatenteOModeloOEsquemaOObtencionODiseno : Bool)
    (beneficiosExplotacion : Nat) : Nat :=
  if financiadoPorEstado && protegidoPorPatenteOModeloOEsquemaOObtencionODiseno then
    aplicarPuntosBase beneficiosExplotacion participacionEstadoProyectoFinanciadoBpsArt614
  else 0

def reduccionIRCiudadConocimientoBpsArt615 : PuntosBase := ⟨1000⟩
def reduccionIROtrosEspaciosBpsArt615 : PuntosBase := ⟨800⟩
def reduccionIRRestoActoresBpsArt615 : PuntosBase := ⟨600⟩
def minReinversionExoneracionIRBpsArt615 : PuntosBase := ⟨1000⟩

def bpsReduccionTarifaIRArt615
    (ubicacion : UbicacionActorInvestigacionArt615) (proyectoAcreditadoSENESCYT : Bool) : PuntosBase :=
  if !proyectoAcreditadoSENESCYT then ⟨0⟩
  else match ubicacion with
    | .ciudadDelConocimiento => reduccionIRCiudadConocimientoBpsArt615
    | .otroEspacioDelConocimiento => reduccionIROtrosEspaciosBpsArt615
    | .restoDeActores => reduccionIRRestoActoresBpsArt615

def exoneradoIRInvestigacionExclusivaArt615
    (acreditadoSENESCYT actividadExclusivaAutonoma : Bool) (reinversionPaisBps : PuntosBase) : Bool :=
  acreditadoSENESCYT && actividadExclusivaAutonoma &&
  reinversionPaisBps.valor ≥ minReinversionExoneracionIRBpsArt615.valor

def tarifaPreferencialTelecomEspacioArt616 (enEspacioGeneracionConocimiento : Bool) : Bool :=
  enEspacioGeneracionConocimiento

def puntajeAdicionalInvestigacionArt617 (acreedorReconocimientoInvestigacion : Bool) : Bool :=
  acreedorReconocimientoInvestigacion

def transferenciaRedesIESValidaArt619 (iesPublicaOIPI aIESPrivadaOAcademia paraRedesOCoEjecucion : Bool) : Bool :=
  iesPublicaOIPI && aIESPrivadaOAcademia && paraRedesOCoEjecucion

def participacionEstadoCapitalSemillaMinBpsArt620 : PuntosBase := ⟨500⟩
def participacionEstadoCapitalSemillaMaxBpsArt620 : PuntosBase := ⟨1000⟩

def participacionEstadoCapitalSemillaEnRangoArt620
    (emprendimientoConGanancias : Bool) (participacionEstadoBps : PuntosBase) : Bool :=
  if !emprendimientoConGanancias then true
  else participacionEstadoBps.valor ≥ participacionEstadoCapitalSemillaMinBpsArt620.valor &&
       participacionEstadoBps.valor ≤ participacionEstadoCapitalSemillaMaxBpsArt620.valor

def inversionCapitalSemillaCambiaNaturalezaArt620 (_inversionMayor50PorCiento : Bool) : Bool :=
  false

def inversionCapitalRiesgoCambiaNaturalezaArt621 (_inversionMayor50PorCiento : Bool) : Bool :=
  false

def proyectoInnovacionAptoIncentivosArt622 (acreditadoPorSENESCYT : Bool) : Bool :=
  acreditadoPorSENESCYT

def periodosExoneracionAnticipoIRArt623 : Nat := 2
def plazoMaxExoneracionTechLibreAniosArt623 : Anios := ⟨5⟩

def exoneradoAnticipoIRInnovacionArt623
    (origenIncubadoraAcreditada sinIngresosGravados : Bool) (numeroPeriodoFiscal : Nat) : Bool :=
  origenIncubadoraAcreditada && sinIngresosGravados &&
  numeroPeriodoFiscal ≥ 1 && numeroPeriodoFiscal ≤ periodosExoneracionAnticipoIRArt623

def exoneradoIRTechDigitalLibreArt623
    (actividadExclusivaTechLibre valorAgregadoEcuatoriano licenciaInscrita : Bool)
    (anioBeneficio : Anios) : Bool :=
  actividadExclusivaTechLibre && valorAgregadoEcuatoriano && licenciaInscrita &&
  anioBeneficio.valor ≥ 1 && anioBeneficio.valor ≤ plazoMaxExoneracionTechLibreAniosArt623.valor

def certificacionEmisorMercadoValoresValidaArt624 (certificadoPorSENESCYT : Bool) : Bool :=
  certificadoPorSENESCYT

def financiamientoBursatilInnovacionValidoArt625
    (actorInnovacionSocial esPymeOEPS segmentoREB : Bool) : Bool :=
  actorInnovacionSocial && (!esPymeOEPS || segmentoREB)

def registroSanitarioSimplificadoAplicaArt626 (nuevoProductoAntesProduccionIndustrial : Bool) : Bool :=
  nuevoProductoAntesProduccionIndustrial

def puntajeAdicionalEmprendimientoEspacioArt627 (nacidoEnEspacioAcreditado proveedorEstado : Bool) : Bool :=
  nacidoEnEspacioAcreditado && proveedorEstado

def controlPosteriorIncentivosValidoArt628
    (controlPosterior informeTributarioAduaneroAnualYSemestral : Bool) : Bool :=
  controlPosterior && informeTributarioAduaneroAnualYSemestral

-- Disposiciones Generales (3, 4, 5, 7, 9, 10, 14, 16, 17, 18, 19, 20, 21, 23–30, 33, 34)
def centroTransferenciaExoneradoDG3 (acreditado entidadesAdscritasGozanExoneracion : Bool) : Bool :=
  acreditado && entidadesAdscritasGozanExoneracion

def requiereAutorizacionPriorizacionDG4 (entidadPublica financiadoRecursosPropiosIES : Bool) : Bool :=
  entidadPublica && !financiadoRecursosPropiosIES

def incorporacionBecarioIPIDG5 (tesisOProyectoEnIPI disponibilidadPresupuestaria : Bool) : Bool :=
  tesisOProyectoEnIPI && disponibilidadPresupuestaria

def regimenUtilidadesYBienesCentroDG7
    (utilidadesTransferidasAlFinalEjercicio bienesPropiedadIES : Bool) : Bool :=
  utilidadesTransferidasAlFinalEjercicio && bienesPropiedadIES

def esTratadoAplicableDG9 (suscritoPorEcuador ratificadoPorEcuador : Bool) : Bool :=
  suscritoPorEcuador && ratificadoPorEcuador

def participacionPueblosComitesDG10 (garantizadaParticipacionComunidadesPueblosNacionalidades : Bool) : Bool :=
  garantizadaParticipacionComunidadesPueblosNacionalidades

def intangibleSujetoRegimenBienesPublicosDG14 (_sujetoAPropiedadIntelectual : Bool) : Bool :=
  false

def adquisicionEmpresaPublicaInsumoSNCTISADG16
    (empresaPublicaObjetoPermite importadoORestringido requeridoPorActorSNCTISA : Bool) : Bool :=
  empresaPublicaObjetoPermite && importadoORestringido && requeridoPorActorSNCTISA

def agotamientoJurisdiccionEcuatorianaObligatorioDG17 (controversiaSobrePIOContratoOTratado : Bool) : Bool :=
  controversiaSobrePIOContratoOTratado

def inversionCargaPruebaPatenteDG18
    (productoIdenticoSinConsentimiento productoNuevo
     posibilidadSustancialYTitularNoPudoDeterminar : Bool) : Bool :=
  productoIdenticoSinConsentimiento && productoNuevo && posibilidadSustancialYTitularNoPudoDeterminar

def gravamenYEmbargoPIDG19
    (esPropiedadIndustrialOObtencionOPatrimonialDA exclusivamenteParaGravamenOEmbargoORemate : Bool) : Bool :=
  esPropiedadIndustrialOObtencionOPatrimonialDA && exclusivamenteParaGravamenOEmbargoORemate

def saldoIESSeReintegraAlSiguienteEjercicioDG20 (tipo : TipoSaldoIESDG20) : Bool :=
  match tipo with
  | .comprometidoNoDevengado | .noComprometidoAutogestionOCreditoOCooperacion => true
  | .noComprometidoOrdinario => false

def sancionObsolescenciaProgramadaDG21
    (reduccionDeliberadaInjustificadaDuracion : Bool) : Bool :=
  reduccionDeliberadaInjustificadaDuracion

def privadoIncentivoSujetoLOSNCPDG23 (_recibeIncentivoFinancieroPublico : Bool) : Bool :=
  false

def reciclajeElectronicoPublicoValidoDG24
    (empresaConCapacidadTecnica recursosDestinadosAInvestigacionCTI : Bool) : Bool :=
  empresaConCapacidadTecnica && recursosDestinadosAInvestigacionCTI

def contratoInversionCOPCIValidoDG25 (incorporaTransferenciaTecnologica : Bool) : Bool :=
  incorporaTransferenciaTecnologica

def portalDatosPersonalesConformeDG26
    (publicaDerechosTitular publicaPoliticasPrivacidad servicioEnLineaConsultasReclamos : Bool) : Bool :=
  publicaDerechosTitular && publicaPoliticasPrivacidad && servicioEnLineaConsultasReclamos

def tratamientoDatosPersonalesLicitoDG27
    (regimen : RegimenBaseDatosDG27) (autorizacionPreviaInformada supresionIdentidad : Bool) : Bool :=
  match regimen with
  | .tratamientoOrdinarioConAutorizacion => autorizacionPreviaInformada
  | .entidadPublicaEstadisticaCientificaSaludConSupresion => supresionIdentidad
  | .ambitoPersonalODomestico | .archivoPeriodisticoOEditorial => true
  | .datosSensiblesAtentatoriosPrivacidad => false

def trabajoTitulacionSegundoUsoPatentePermitidoDG28 (reproduccionOBusquedaSegundoUso : Bool) : Bool :=
  reproduccionOBusquedaSegundoUso

def instrumentoCapitalRiesgoValidoDG29 (fondoColectivoOFideicomisoLMV : Bool) : Bool :=
  fondoColectivoOFideicomisoLMV

def comisionServiciosIAENValidaDG30
    (servidorCarrera aceptadoCuartoNivelIAEN conRemuneracionDuranteCertificado : Bool) : Bool :=
  servidorCarrera && aceptadoCuartoNivelIAEN && conRemuneracionDuranteCertificado

def parteRelacionadaCargoEntidadIESPermitidoDG33
    (parteRelacionadaArt161LOES personaJuridicaCreadaPorIESFinalidadCTI : Bool) : Bool :=
  parteRelacionadaArt161LOES && personaJuridicaCreadaPorIESFinalidadCTI

def usoFOPEDEUPOPosgradoValidoDG34
    (gratuidadPregradoGarantizada iesPublicaAcreditada usadoEnAnioFiscal : Bool) : Bool :=
  gratuidadPregradoGarantizada && iesPublicaAcreditada && usadoEnAnioFiscal

-- Disposiciones Transitorias (1, 3, 5, 8, 10, 11, 13–19, 22, 23)
def formacionDualTransitoriaValidaDT1 (_normaCertificacionEmitida : Bool) : Bool :=
  true

def plazoCreacionAutoridadDIDiasDT3 : Dias := ⟨90⟩
def plazoRacionalizacionTalentoAniosDT3 : Anios := ⟨2⟩

def transicionIEPIEnPlazoDT3 (diasCreacionAutoridad : Dias) (aniosRacionalizacionTalento : Anios) : Bool :=
  diasCreacionAutoridad.valor ≤ plazoCreacionAutoridadDIDiasDT3.valor &&
  aniosRacionalizacionTalento.valor ≤ plazoRacionalizacionTalentoAniosDT3.valor

def plazoBaseWiFiAniosDT5 : Anios := ⟨1⟩
def plazoProrrogaWiFiAniosDT5 : Anios := ⟨1⟩

def wiFiGratuitoEnPlazoDT5 (aniosDesdePromulgacion : Anios) (prorrogaJustificada : Bool) : Bool :=
  let maxAnios :=
    if prorrogaJustificada then plazoBaseWiFiAniosDT5.valor + plazoProrrogaWiFiAniosDT5.valor
    else plazoBaseWiFiAniosDT5.valor
  aniosDesdePromulgacion.valor ≤ maxAnios

def plazoDirectorIPIRequisitosAniosDT8 : Anios := ⟨5⟩

def directorIPIEnPlazoRequisitosDT8 (aniosDesdeVigencia : Anios) : Bool :=
  aniosDesdeVigencia.valor ≤ plazoDirectorIPIRequisitosAniosDT8.valor

def plazoRemisionArchivosCTMesesDT10 : Meses := ⟨6⟩

def remisionArchivosCTEnPlazoDT10 (mesesDesdeVigencia : Meses) : Bool :=
  mesesDesdeVigencia.valor ≤ plazoRemisionArchivosCTMesesDT10.valor

def plazoArmonizacionProtocolosDiasDT11 : Dias := ⟨365⟩

def armonizacionProtocolosGeneticosEnPlazoDT11 (diasDesdeVigencia : Dias) : Bool :=
  diasDesdeVigencia.valor ≤ plazoArmonizacionProtocolosDiasDT11.valor

def plazoPlanMigracionSoftwareDiasDT13 : Dias := ⟨180⟩
def plazoEjecucionSoftwareAniosDT13 : Anios := ⟨5⟩

def migracionSoftwareLibreEnPlazoDT13 (diasDisenoPlan : Dias) (aniosEjecucion : Anios) : Bool :=
  diasDisenoPlan.valor ≤ plazoPlanMigracionSoftwareDiasDT13.valor &&
  aniosEjecucion.valor ≤ plazoEjecucionSoftwareAniosDT13.valor

def aplicaCOESCADerechoPrevioDT14
    (esPlazoVigencia esUsoLicenciaORenovacion esEtapaNoCumplidaEnTramite : Bool) : Bool :=
  esPlazoVigencia || esUsoLicenciaORenovacion || esEtapaNoCumplidaEnTramite

def accesoTransitorioIncentivosDT15
    (acreditacionImplementada acreditadoFinalmente debeDevolverIncentivoPrevio : Bool) : Bool :=
  if debeDevolverIncentivoPrevio then false
  else if !acreditacionImplementada then true
  else acreditadoFinalmente

def acreditacionCEAACESValidaIncentivosDT16
    (acreditacionSENESCYTImplementada acreditadoCEAACES : Bool) : Bool :=
  !acreditacionSENESCYTImplementada && acreditadoCEAACES

def anioInicioPreAsignacionDT17 : Anios := ⟨5⟩

def preAsignacionSNCTISAVigenteDT17 (anioVigencia : Anios) : Bool :=
  anioVigencia.valor ≥ anioInicioPreAsignacionDT17.valor

def plazoNormaArancelariaDiasDT18 : Dias := ⟨180⟩

def normaArancelariaInvestigacionEnPlazoDT18 (diasDesdeVigencia : Dias) : Bool :=
  diasDesdeVigencia.valor ≤ plazoNormaArancelariaDiasDT18.valor

def plazoCuartoNivelConservatorioAniosDT19 : Anios := ⟨3⟩
def plazoExencionEvaluacionExtensionAniosDT19 : Anios := ⟨5⟩
def plazoProrrogaEvaluacionExtensionAniosDT19 : Anios := ⟨5⟩

def conservatoriosUniversidadArtesPlazosDT19
    (aniosTituloCuartoNivel : Anios) (aniosSinEvaluarExtensiones : Anios) (prorrogadoPorCEAACES : Bool) : Bool :=
  let maxEval :=
    if prorrogadoPorCEAACES then
      plazoExencionEvaluacionExtensionAniosDT19.valor + plazoProrrogaEvaluacionExtensionAniosDT19.valor
    else plazoExencionEvaluacionExtensionAniosDT19.valor
  aniosTituloCuartoNivel.valor ≤ plazoCuartoNivelConservatorioAniosDT19.valor &&
  aniosSinEvaluarExtensiones.valor ≤ maxEval

def plazoReglamentoGeneralDiasDT22 : Dias := ⟨180⟩
def plazoReglamentoAplicacionDiasDT22 : Dias := ⟨365⟩

def reglamentacionEnPlazoDT22
    (diasReglamentoGeneral diasReglamentosAplicacion : Dias) (prorrogadoAplicacion : Bool) : Bool :=
  let maxApl :=
    if prorrogadoAplicacion then
      plazoReglamentoAplicacionDiasDT22.valor + plazoReglamentoAplicacionDiasDT22.valor
    else plazoReglamentoAplicacionDiasDT22.valor
  diasReglamentoGeneral.valor ≤ plazoReglamentoGeneralDiasDT22.valor &&
  diasReglamentosAplicacion.valor ≤ maxApl

def plazoSegundaLenguaInstitutosAniosDT23 : Anios := ⟨5⟩

def segundaLenguaInstitutosEnPlazoDT23 (aniosDesdeVigencia : Anios) : Bool :=
  aniosDesdeVigencia.valor ≤ plazoSegundaLenguaInstitutosAniosDT23.valor

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-573", categoria := .regla_derrotable, resumen := "Exige autorización de titulares para espectáculos públicos con obras protegidas, salvo comunicación no significativa, titular organizador o no socio.", funcionesAsociadas := ["requiereAutorizacionEspectaculoArt573"] }
  , { unidadId := "art-574", categoria := .regla_determinista, resumen := "Obliga a la Policía Nacional a prestar auxilio a los servidores de la autoridad nacional de derechos intelectuales.", funcionesAsociadas := ["policiaDebeAuxiliarAutoridadDIArt574"] }
  , { unidadId := "art-575", categoria := .regla_determinista, resumen := "Asigna a autoridad aduanera vigilancia, alerta, información y suspensión de operaciones infractoras hasta por 5 días.", funcionesAsociadas := ["maxDiasSuspensionAduaneraArt575", "suspensionAduaneraDentroLimiteArt575"] }
  , { unidadId := "art-577", categoria := .regla_determinista, resumen := "Exige al solicitante de suspensión aduanera suministrar información necesaria y descripción precisa de derechos y productos.", funcionesAsociadas := ["solicitudSuspensionAduaneraValidaArt577"] }
  , { unidadId := "art-578", categoria := .regla_determinista, resumen := "Garantiza oportunidades suficientes de inspección aduanera al titular y equivalentes al importador, resguardando confidencialidad.", funcionesAsociadas := ["inspeccionAduaneraEquitativaValidaArt578"] }
  , { unidadId := "art-579", categoria := .regla_determinista, resumen := "Exige fianza, garantía o caución juratoria proporcional verificada por aduana y vigente durante toda la suspensión o proceso.", funcionesAsociadas := ["garantiaFronteraValidaArt579"] }
  , { unidadId := "art-580", categoria := .regla_determinista, resumen := "Impone a autoridad aduanera plazo máximo de 2 días para notificar la suspensión a importador/exportador y titular.", funcionesAsociadas := ["plazoNotificacionAduaneraDiasArt580", "notificacionAduaneraEnPlazoArt580"] }
  , { unidadId := "art-581", categoria := .regla_determinista, resumen := "Establece multa de 1,5 SBU a 142 SBU y confirmación de cautelares tras determinación motivada de infracción en frontera.", funcionesAsociadas := ["multaMinimaFronteraDecimasSBUArt581", "multaMaximaFronteraDecimasSBUArt581", "sancionMultaFronteraValidaArt581"] }
  , { unidadId := "art-582", categoria := .regla_derrotable, resumen := "Ordena levantar suspensión aduanera tras 5 días hábiles sin acción principal ni prórroga de 5 días hábiles adicionales.", funcionesAsociadas := ["diasBaseSuspensionAduaneraArt582", "diasProrrogaSuspensionAduaneraArt582", "suspensionAduaneraSeMantieneArt582"] }
  , { unidadId := "art-583", categoria := .regla_derrotable, resumen := "Excluye de medidas en frontera cantidades pequeñas no comerciales en equipaje personal o pequeñas partidas.", funcionesAsociadas := ["sujetoAMedidasFronteraArt583"] }
  , { unidadId := "art-584", categoria := .regla_derrotable, resumen := "Legitima tutela administrativa contra registro o uso de mala fe de nombre de dominio, incluyendo nombre/seudónimo salvo consentimiento.", funcionesAsociadas := ["tutelaDominioInternetLegitimadaArt584"] }
  , { unidadId := "art-585", categoria := .estandar_abierto { unidadId := "art-585", conceptoIndeterminado := "Criterios no taxativos de intención de mala fe en nombres de dominio", motivoAbstencion := "Enumera tres factores abiertos ('entre otros') para inferir mala fe sin umbral determinista cerrado.", autoridadInterprete := "SENADI y jueces contencioso-administrativos" }, resumen := "Estándar abierto sobre criterios indiciarios de mala fe en registro o uso de nombres de dominio.", funcionesAsociadas := [] }
  , { unidadId := "art-586", categoria := .estandar_abierto { unidadId := "art-586", conceptoIndeterminado := "Criterios no taxativos de uso legítimo de nombres de dominio", motivoAbstencion := "Enumera tres factores indicativos abiertos ('entre otros') para valorar legitimidad y buena fe en el uso de dominio.", autoridadInterprete := "SENADI y jueces contencioso-administrativos" }, resumen := "Estándar abierto sobre criterios indiciarios de uso legítimo de nombres de dominio.", funcionesAsociadas := [] }
  , { unidadId := "art-587", categoria := .regla_determinista, resumen := "Faculta ordenar cancelación o transferencia del nombre de dominio registrado o usado de mala fe al titular del derecho.", funcionesAsociadas := ["RemedioDominioInternetArt587", "ordenDominioMalaFeArt587"] }
  , { unidadId := "art-588", categoria := .regla_determinista, resumen := "Fija competencia territorial de autoridad DI si registrante, alojamiento, registro o autoridad de dominio tiene domicilio en Ecuador.", funcionesAsociadas := ["competenciaDominioDomicilioPaisArt588"] }
  , { unidadId := "art-589", categoria := .regla_derrotable, resumen := "Habilita acción administrativa de observancia negativa sobre licitud de actos, exceptuando los signos distintivos.", funcionesAsociadas := ["observanciaNegativaAdminAdmisibleArt589"] }
  , { unidadId := "art-591", categoria := .regla_determinista, resumen := "Ordena notificar al titular o apoderado registrado y licenciatarios en la acción de observancia negativa.", funcionesAsociadas := ["notificacionObservanciaNegativaValidaArt591"] }
  , { unidadId := "art-592", categoria := .regla_determinista, resumen := "Concede término de 15 días hábiles para contestar la acción de observancia negativa y admite reconvención por infracción.", funcionesAsociadas := ["terminoContestacionObsNegDiasArt592", "contestacionObsNegEnTerminoArt592"] }
  , { unidadId := "art-593", categoria := .regla_determinista, resumen := "Fija término de prueba de 15 días en observancia negativa y audiencia posterior si se solicita dentro de dicho término.", funcionesAsociadas := ["terminoPruebaObsNegDiasArt593", "solicitudAudienciaObsNegOportunaArt593"] }
  , { unidadId := "art-594", categoria := .regla_determinista, resumen := "Dispone dictar resolución motivada vencido el término de prueba o realizada la audiencia de observancia negativa.", funcionesAsociadas := ["resolucionMotivadaObsNegProcedeArt594"] }
  , { unidadId := "art-595", categoria := .regla_determinista, resumen := "Prohíbe absolutamente en observancia negativa que el titular reclame daños, perjuicios o costas contra el accionante.", funcionesAsociadas := ["reclamoDanosCostasObsNegAdmisibleArt595"] }
  , { unidadId := "art-596", categoria := .regla_determinista, resumen := "Regula acción reivindicatoria judicial en procedimiento ordinario para marca, patente, obtentor, diseño o esquema de trazado.", funcionesAsociadas := ["ObjetoReivindicacionPIArt596", "accionReivindicatoriaProcedeArt596"] }
  , { unidadId := "art-597", categoria := .regla_derrotable, resumen := "Concede efecto suspensivo y devolutivo a recursos administrativos, salvo en licencias obligatorias y observancia negativa.", funcionesAsociadas := ["MateriaRecursoAdminPIArt597", "recursoAdminTieneEfectoSuspensivoArt597"] }
  , { unidadId := "art-598", categoria := .no_operativa, resumen := "Enunciado programático de fomento estatal e interacción academia-sectores para economía social del conocimiento.", funcionesAsociadas := [] }
  , { unidadId := "art-599", categoria := .no_operativa, resumen := "Enunciado general de fuentes de financiamiento del Sistema Nacional CTISA.", funcionesAsociadas := [] }
  , { unidadId := "art-600", categoria := .definicion, resumen := "Define incentivos como mecanismos de motivación y los clasifica en financieros, administrativos y tributarios.", funcionesAsociadas := ["TipoIncentivoArt600", "incentivoClasificadoArt600"] }
  , { unidadId := "art-601", categoria := .regla_determinista, resumen := "Exige debida acreditación o registro ante autoridad competente para beneficiarse de incentivos del Libro IV.", funcionesAsociadas := ["actorHabilitadoIncentivosArt601"] }
  , { unidadId := "art-602", categoria := .regla_derrotable, resumen := "Crea pre-asignación SNCTISA (1 % hidrocarburos, 1 % telecom, 50 % del 1 % IESS, IES) con piso 0,55 % PIB salvo crisis de balanza.", funcionesAsociadas := ["contribucionHidrocarburosBpsArt602", "contribucionTelecomBpsArt602", "contribucionPlanillaIESSBpsArt602", "fraccionExIECEBpsArt602", "pisoPreAsignacionPIBBpsArt602", "calcularPreAsignacionSNCTISAArt602"] }
  , { unidadId := "art-603", categoria := .no_operativa, resumen := "Mandato reglamentario a SENESCYT para criterios técnicos de asignación de la pre-asignación.", funcionesAsociadas := [] }
  , { unidadId := "art-604", categoria := .definicion, resumen := "Enumera tres mecanismos de financiamiento del talento humano y movilidad: becas, crédito educativo y ayudas económicas.", funcionesAsociadas := ["MecanismoTalentoHumanoArt604", "mecanismoTalentoHumanoValidoArt604"] }
  , { unidadId := "art-605", categoria := .regla_determinista, resumen := "Obliga a la Junta Financiera a establecer líneas de crédito preferentes para talento humano en coordinación con SENESCYT.", funcionesAsociadas := ["lineaCreditoPreferenteValidaArt605"] }
  , { unidadId := "art-606", categoria := .no_operativa, resumen := "Mandato interinstitucional a Cultura y SENESCYT para formular programas de financiamiento artístico-cultural.", funcionesAsociadas := [] }
  , { unidadId := "art-607", categoria := .regla_determinista, resumen := "Garantiza licencias o comisiones de servicio a servidores públicos para estudios durante tiempo oficial, previa motivación UATH.", funcionesAsociadas := ["licenciaEstudiosServidorPublicoValidaArt607"] }
  , { unidadId := "art-608", categoria := .no_operativa, resumen := "Mandato a SENESCYT para formular el Programa Nacional de Reconocimientos a la Excelencia Académica.", funcionesAsociadas := [] }
  , { unidadId := "art-609", categoria := .regla_determinista, resumen := "Otorga puntaje adicional en concursos públicos y programas de financiamiento a acreedores de excelencia académica.", funcionesAsociadas := ["correspondePuntajeAdicionalExcelenciaArt609"] }
  , { unidadId := "art-610", categoria := .regla_determinista, resumen := "Concede puntajes adicionales LOSNCP por formación cuarto nivel, formación dual, pasantías o contratar becarios al menos 1 año.", funcionesAsociadas := ["minAniosContratacionBecariosArt610", "proveedorAptoPuntajeAdicionalArt610"] }
  , { unidadId := "art-611", categoria := .regla_determinista, resumen := "Instituye procedimiento laboral/migratorio abreviado para extranjeros con al menos maestría y concursos desde país de residencia.", funcionesAsociadas := ["procedimientoAbreviadoMigratorioCientificoArt611"] }
  , { unidadId := "art-612", categoria := .regla_determinista, resumen := "Establece prioridad en compra pública para productos y servicios que incorporen obras o prestaciones nacionales del Libro III Título II.", funcionesAsociadas := ["prioridadCompraPublicaNacionalArt612"] }
  , { unidadId := "art-613", categoria := .regla_determinista, resumen := "Establece deducción del 100 % adicional IR para formación dual y becas, con tope de 3,5 SBU por sueldo de cada tutor dual.", funcionesAsociadas := ["deduccionAdicionalTalentoBpsArt613", "topeTutorDualDecimasSBUArt613", "deduccionAdicionalCompensacionYBecasArt613", "deduccionAdicionalTutorDualDentroTopeArt613"] }
  , { unidadId := "art-614", categoria := .regla_derrotable, resumen := "Regula fondos no reembolsables de investigación y asigna al Estado 10 % de beneficios de explotación de resultados protegidos.", funcionesAsociadas := ["participacionEstadoProyectoFinanciadoBpsArt614", "participacionEstadoBeneficiosProyectoArt614"] }
  , { unidadId := "art-615", categoria := .regla_derrotable, resumen := "Fija reducción tarifa IR (10 % ciudad conocimiento, 8 % otros espacios, 6 % resto) y exoneración IR por reinversión >= 10 %.", funcionesAsociadas := ["UbicacionActorInvestigacionArt615", "reduccionIRCiudadConocimientoBpsArt615", "reduccionIROtrosEspaciosBpsArt615", "reduccionIRRestoActoresBpsArt615", "minReinversionExoneracionIRBpsArt615", "bpsReduccionTarifaIRArt615", "exoneradoIRInvestigacionExclusivaArt615"] }
  , { unidadId := "art-616", categoria := .regla_determinista, resumen := "Ordena tarifas preferenciales de telecomunicaciones para actores en espacios de generación de conocimiento.", funcionesAsociadas := ["tarifaPreferencialTelecomEspacioArt616"] }
  , { unidadId := "art-617", categoria := .regla_determinista, resumen := "Concede puntaje adicional en categorización de investigadores y financiamiento por reconocimiento a investigación responsable.", funcionesAsociadas := ["puntajeAdicionalInvestigacionArt617"] }
  , { unidadId := "art-618", categoria := .no_operativa, resumen := "Mandato programático de crear programas y líneas de crédito para fomento de la innovación social.", funcionesAsociadas := [] }
  , { unidadId := "art-619", categoria := .regla_determinista, resumen := "Habilita transferencias de IES públicas e IPI a IES privadas y academias para redes de investigación o co-ejecución.", funcionesAsociadas := ["transferenciaRedesIESValidaArt619"] }
  , { unidadId := "art-620", categoria := .regla_determinista, resumen := "Regula capital semilla: participación > 50 % no altera naturaleza jurídica y Estado participa del 5 % al 10 % en ganancias.", funcionesAsociadas := ["participacionEstadoCapitalSemillaMinBpsArt620", "participacionEstadoCapitalSemillaMaxBpsArt620", "participacionEstadoCapitalSemillaEnRangoArt620", "inversionCapitalSemillaCambiaNaturalezaArt620"] }
  , { unidadId := "art-621", categoria := .regla_determinista, resumen := "Regula fondos de capital de riesgo para innovación social manteniendo inalterada la naturaleza jurídica del beneficiario.", funcionesAsociadas := ["inversionCapitalRiesgoCambiaNaturalezaArt621"] }
  , { unidadId := "art-622", categoria := .regla_determinista, resumen := "Exige acreditación ante SENESCYT para proyectos beneficiarios de incentivos financieros de innovación social.", funcionesAsociadas := ["proyectoInnovacionAptoIncentivosArt622"] }
  , { unidadId := "art-623", categoria := .regla_derrotable, resumen := "Concede exoneración de anticipo IR (2 primeros períodos sin ingresos gravados) y exoneración IR tecnología libre (máximo 5 años).", funcionesAsociadas := ["periodosExoneracionAnticipoIRArt623", "plazoMaxExoneracionTechLibreAniosArt623", "exoneradoAnticipoIRInnovacionArt623", "exoneradoIRTechDigitalLibreArt623"] }
  , { unidadId := "art-624", categoria := .regla_determinista, resumen := "Establece certificación SENESCYT como requisito de oferta pública simplificada en mercado de valores para innovación social.", funcionesAsociadas := ["certificacionEmisorMercadoValoresValidaArt624"] }
  , { unidadId := "art-625", categoria := .regla_determinista, resumen := "Habilita suscripción pública de acciones para innovación social, segmento REB para PYMES/EPS y garantías de capital de riesgo.", funcionesAsociadas := ["financiamientoBursatilInnovacionValidoArt625"] }
  , { unidadId := "art-626", categoria := .regla_determinista, resumen := "Dispone proceso simplificado de registro sanitario que permite ventas iniciales antes de producción industrial.", funcionesAsociadas := ["registroSanitarioSimplificadoAplicaArt626"] }
  , { unidadId := "art-627", categoria := .regla_determinista, resumen := "Otorga puntaje adicional LOSNCP a emprendimientos nacidos de espacio de innovación acreditado.", funcionesAsociadas := ["puntajeAdicionalEmprendimientoEspacioArt627"] }
  , { unidadId := "art-628", categoria := .regla_determinista, resumen := "Asigna evaluación ex post a SENESCYT y envío anual/semestral de listados de beneficiarios por autoridades tributaria y aduanera.", funcionesAsociadas := ["controlPosteriorIncentivosValidoArt628"] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa, resumen := "Remisión jerárquica pura al artículo 425 de la Constitución y tratados internacionales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa, resumen := "Regla general de prevalencia de las Decisiones de la Comunidad Andina en propiedad intelectual.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Exige incubadoras y centros de transferencia en IPI, universidades y empresas públicas, extendiéndoles exoneraciones tributarias.", funcionesAsociadas := ["centroTransferenciaExoneradoDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_derrotable, resumen := "Somete priorización de investigación pública a SENESCYT/SENPLADES, exceptuando proyectos de IES públicas con recursos propios.", funcionesAsociadas := ["requiereAutorizacionPriorizacionDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Dispone incorporación laboral en IPI de becarios que hayan realizado tesis o proyectos allí, según disponibilidad presupuestaria.", funcionesAsociadas := ["incorporacionBecarioIPIDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .no_operativa, resumen := "Disposición orgánica de funcionamiento unificado de Comités Regionales Consultivos LOES y COESC.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "Obliga a centros de transferencia de IES a transferir utilidades al final del ejercicio fiscal y asigna propiedad de bienes a la IES.", funcionesAsociadas := ["regimenUtilidadesYBienesCentroDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .no_operativa, resumen := "Cláusula declarativa de respeto al principio de autonomía universitaria responsable y solidaria.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-novena", categoria := .definicion, resumen := "Precisa que toda referencia a tratados internacionales comprende instrumentos suscritos y ratificados por el Ecuador.", funcionesAsociadas := ["esTratadoAplicableDG9"] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_determinista, resumen := "Garantiza participación de comunidades, pueblos y nacionalidades en Comité Nacional y Comités Regionales Consultivos.", funcionesAsociadas := ["participacionPueblosComitesDG10"] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .no_operativa, resumen := "Mandato programático de repatriación de patrimonio genético y reparación por experimentación indebida.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .no_operativa, resumen := "Cláusula de acoplamiento normativo de códigos de ética y bioética al Código de Ética Nacional.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-tercera", categoria := .no_operativa, resumen := "Mandato administrativo de apoyo técnico de SENESCYT a la instancia nacional de ética.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-cuarta", categoria := .regla_determinista, resumen := "Excluye bienes intangibles públicos protegidos por PI del régimen general de control de bienes del sector público.", funcionesAsociadas := ["intangibleSujetoRegimenBienesPublicosDG14"] }
  , { unidadId := "disposicion-general-decima-quinta", categoria := .no_operativa, resumen := "Designación orgánica del INEC como instituto público de investigación en estadísticas y censos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-sexta", categoria := .regla_determinista, resumen := "Encarga a empresas públicas la adquisición de productos importados o restringidos necesarios para actores SNCTISA.", funcionesAsociadas := ["adquisicionEmpresaPublicaInsumoSNCTISADG16"] }
  , { unidadId := "disposicion-general-decima-septima", categoria := .regla_determinista, resumen := "Obliga a titulares de PI nacionales o extranjeros a agotar todas las instancias dentro de la jurisdicción ecuatoriana.", funcionesAsociadas := ["agotamientoJurisdiccionEcuatorianaObligatorioDG17"] }
  , { unidadId := "disposicion-general-decima-octava", categoria := .regla_derrotable, resumen := "Invierte carga de prueba en patente de procedimiento exigiendo conjuntamente producto nuevo y posibilidad sustancial.", funcionesAsociadas := ["inversionCargaPruebaPatenteDG18"] }
  , { unidadId := "disposicion-general-decima-novena", categoria := .regla_determinista, resumen := "Reputa derechos de PI como bienes muebles exclusivamente para gravámenes, admitiendo prohibición de enajenar, embargo y remate.", funcionesAsociadas := ["gravamenYEmbargoPIDG19"] }
  , { unidadId := "disposicion-general-vigesima", categoria := .regla_determinista, resumen := "Ordena reintegrar saldos comprometidos y recursos propios/autogestión de IES públicas al siguiente ejercicio; resto va a fondo IES.", funcionesAsociadas := ["TipoSaldoIESDG20", "saldoIESSeReintegraAlSiguienteEjercicioDG20"] }
  , { unidadId := "disposicion-general-vigesima-primera", categoria := .regla_determinista, resumen := "Establece control ex post de obsolescencia programada e impedimento permanente para contratar con el Estado al proveedor.", funcionesAsociadas := ["sancionObsolescenciaProgramadaDG21"] }
  , { unidadId := "disposicion-general-vigesima-segunda", categoria := .no_operativa, resumen := "Mandato programático de fomento artístico cultural priorizando producción independiente y no comercial.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-tercera", categoria := .regla_derrotable, resumen := "Exime a privados receptores de incentivos financieros de los procedimientos LOSNCP, sujetándolos a principios de eficiencia y transparencia.", funcionesAsociadas := ["privadoIncentivoSujetoLOSNCPDG23"] }
  , { unidadId := "disposicion-general-vigesima-cuarta", categoria := .regla_determinista, resumen := "Obliga reciclaje de residuos electrónicos públicos con empresas técnicas y destina recursos a investigación CTI.", funcionesAsociadas := ["reciclajeElectronicoPublicoValidoDG24"] }
  , { unidadId := "disposicion-general-vigesima-quinta", categoria := .regla_determinista, resumen := "Obliga incorporar transferencia tecnológica como parámetro en contratos de inversión suscritos al amparo del COPCI.", funcionesAsociadas := ["contratoInversionCOPCIValidoDG25"] }
  , { unidadId := "disposicion-general-vigesima-sexta", categoria := .regla_determinista, resumen := "Obliga a poseedores públicos o privados de datos personales/genéticos a publicar derechos, políticas y trámite en línea.", funcionesAsociadas := ["portalDatosPersonalesConformeDG26"] }
  , { unidadId := "disposicion-general-vigesima-septima", categoria := .regla_derrotable, resumen := "Exige autorización previa en datos personales salvo finalidad pública científica/estadística con supresión de identidad y excepciones.", funcionesAsociadas := ["RegimenBaseDatosDG27", "tratamientoDatosPersonalesLicitoDG27"] }
  , { unidadId := "disposicion-general-vigesima-octava", categoria := .regla_determinista, resumen := "Permite que trabajos de titulación en IES consistan en reproducción o búsqueda de segundo uso de patentes.", funcionesAsociadas := ["trabajoTitulacionSegundoUsoPatentePermitidoDG28"] }
  , { unidadId := "disposicion-general-vigesima-novena", categoria := .regla_determinista, resumen := "Exige constituir fondos colectivos de inversión y fideicomisos LMV para fondos estatales de capital de riesgo.", funcionesAsociadas := ["instrumentoCapitalRiesgoValidoDG29"] }
  , { unidadId := "disposicion-general-trigesima", categoria := .regla_determinista, resumen := "Impone comisión de servicios obligatoria con remuneración para servidores de carrera aceptados en cuarto nivel del IAEN.", funcionesAsociadas := ["comisionServiciosIAENValidaDG30"] }
  , { unidadId := "disposicion-general-trigesima-primera", categoria := .no_operativa, resumen := "Mandato programático de simplificación administrativa y enumeración de principios pro administrado.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-trigesima-segunda", categoria := .no_operativa, resumen := "Cláusula orgánica de continuidad de rectoría SENESCYT sobre institutos y conservatorios sin universidad promotora.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-trigesima-tercera", categoria := .regla_derrotable, resumen := "Habilita excepcionalmente a partes relacionadas del Art. 161 LOES a ejercer cargos directivos en entidades de I+D/innovación de IES.", funcionesAsociadas := ["parteRelacionadaCargoEntidadIESPermitidoDG33"] }
  , { unidadId := "disposicion-general-trigesima-cuarta", categoria := .regla_derrotable, resumen := "Destina porcentaje FOPEDEUPO a becas de posgrado en IES públicas acreditadas garantizando gratuidad pregrado; sobrante va a pregrado.", funcionesAsociadas := ["usoFOPEDEUPOPosgradoValidoDG34"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_derrotable, resumen := "Permite ejecutar formación dual sin certificación de entidad receptora hasta que SENESCYT expida la norma respectiva.", funcionesAsociadas := ["formacionDualTransitoriaValidaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .no_operativa, resumen := "Mandato programático de implementación progresiva de certificación de cualificaciones profesionales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Fija plazo de 90 días para crear la nueva autoridad DI sucesora del IEPI y de 2 años para racionalización de talento humano.", funcionesAsociadas := ["plazoCreacionAutoridadDIDiasDT3", "plazoRacionalizacionTalentoAniosDT3", "transicionIEPIEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .no_operativa, resumen := "Cláusula transitoria de mantenimiento de Centros de Transferencia bajo ley anterior hasta normativa SENESCYT.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_derrotable, resumen := "Concede plazo de 1 año para WiFi libre y gratuito en IES y GAD, prorrogable una vez hasta por 1 año adicional.", funcionesAsociadas := ["plazoBaseWiFiAniosDT5", "plazoProrrogaWiFiAniosDT5", "wiFiGratuitoEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .no_operativa, resumen := "Disposición administrativa de traspaso de registros de títulos al registro público de cualificaciones.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .no_operativa, resumen := "Delimita polígono Yachay y atribuye aprobación del Plan Maestro al Directorio de YACHAY EP.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Concede plazo de 5 años a Directores Ejecutivos de IPI para cumplir requisitos del Art. 25.", funcionesAsociadas := ["plazoDirectorIPIRequisitosAniosDT8", "directorIPIEnPlazoRequisitosDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa, resumen := "Declara validez transitoria de procedimientos en curso de acreditación y carrera del investigador científico.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Fija plazo máximo de 6 meses para remitir archivos de conocimientos tradicionales a SENESCYT para registro en SNI.", funcionesAsociadas := ["plazoRemisionArchivosCTMesesDT10", "remisionArchivosCTEnPlazoDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista, resumen := "Fija plazo de 365 días para que SENESCYT y Autoridad Ambiental armonicen protocolos de acceso genético.", funcionesAsociadas := ["plazoArmonizacionProtocolosDiasDT11", "armonizacionProtocolosGeneticosEnPlazoDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .no_operativa, resumen := "Mantiene ultraactividad del régimen anterior para signos distintivos previamente adquiridos sobre nombres/cultura indígena o local.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "Ordena diseñar plan de migración a software libre en 180 días y ejecutarlo en hasta 5 años.", funcionesAsociadas := ["plazoPlanMigracionSoftwareDiasDT13", "plazoEjecucionSoftwareAniosDT13", "migracionSoftwareLibreEnPlazoDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_derrotable, resumen := "Aplica ley anterior a derechos PI previos, pero adecua al COESC el plazo de vigencia, uso, licencias y etapas procesales pendientes.", funcionesAsociadas := ["aplicaCOESCADerechoPrevioDT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_derrotable, resumen := "Habilita acceso transitorio a incentivos sin acreditación implementada, sin devolución pero con prohibición futura si no acredita.", funcionesAsociadas := ["accesoTransitorioIncentivosDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .regla_determinista, resumen := "Reconoce acreditación CEAACES de universidades y politécnicas para incentivos hasta implementación SENESCYT.", funcionesAsociadas := ["acreditacionCEAACESValidaIncentivosDT16"] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .regla_determinista, resumen := "Difiere la vigencia de la pre-asignación SNCTISA al quinto año de vigencia del Código.", funcionesAsociadas := ["anioInicioPreAsignacionDT17", "preAsignacionSNCTISAVigenteDT17"] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .regla_determinista, resumen := "Fija plazo de 180 días para expedir normas de exoneración arancelaria a equipos e insumos de investigación.", funcionesAsociadas := ["plazoNormaArancelariaDiasDT18", "normaArancelariaInvestigacionEnPlazoDT18"] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .regla_derrotable, resumen := "Transfiere Conservatorios Superiores a Universidad de las Artes: 3 años para cuarto nivel y 5+5 años sin evaluar extensiones.", funcionesAsociadas := ["plazoCuartoNivelConservatorioAniosDT19", "plazoExencionEvaluacionExtensionAniosDT19", "plazoProrrogaEvaluacionExtensionAniosDT19", "conservatoriosUniversidadArtesPlazosDT19"] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .no_operativa, resumen := "Mandato transitorio al CES sobre continuidad de estudios y plan de transición curricular en Conservatorios.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .no_operativa, resumen := "Mandato transitorio al SERCOP y SENESCYT para emitir resoluciones de parámetros de puntajes adicionales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda", categoria := .regla_derrotable, resumen := "Fija plazo de 180 días para Reglamento General y de 365 días prorrogables una vez (730 días) para reglamentos de aplicación.", funcionesAsociadas := ["plazoReglamentoGeneralDiasDT22", "plazoReglamentoAplicacionDiasDT22", "reglamentacionEnPlazoDT22"] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .regla_determinista, resumen := "Concede plazo de 5 años a institutos técnicos, tecnológicos, pedagógicos, de artes y conservatorios para dominio de segunda lengua.", funcionesAsociadas := ["plazoSegundaLenguaInstitutosAniosDT23", "segundaLenguaInstitutosEnPlazoDT23"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coesc_b6_pequenas_partidas_excluidas_frontera_art583 :
    sujetoAMedidasFronteraArt583 true true = false := by
  rfl

theorem thm_coesc_b6_observancia_negativa_excluye_signos_y_danos_art589_595 :
    ∀ (apercibimiento reclamo : Bool),
      observanciaNegativaAdminAdmisibleArt589 true apercibimiento = false ∧
      reclamoDanosCostasObsNegAdmisibleArt595 reclamo = false := by
  intro apercibimiento reclamo
  exact ⟨rfl, rfl⟩

theorem thm_coesc_b6_recursos_licencia_y_obs_neg_sin_suspensivo_art597 :
    recursoAdminTieneEfectoSuspensivoArt597 .resolucionGeneralPI = true ∧
    recursoAdminTieneEfectoSuspensivoArt597 .licenciaObligatoria = false ∧
    recursoAdminTieneEfectoSuspensivoArt597 .observanciaNegativa = false := by
  exact ⟨rfl, rfl, rfl⟩

theorem thm_coesc_b6_preasignacion_garantiza_piso_055_pib_sin_crisis_art602 :
    ∀ (h t i e pib : Nat),
      calcularPreAsignacionSNCTISAArt602 h t i e pib false ≥
      aplicarPuntosBase pib pisoPreAsignacionPIBBpsArt602 := by
  intro h t i e pib
  unfold calcularPreAsignacionSNCTISAArt602
  simp only [Bool.false_eq_true, ↓reduceIte]
  exact Nat.le_max_right _ _

theorem thm_coesc_b6_participacion_estado_proyectos_monotona_art614 :
    ∀ (b1 b2 : Nat),
      b1 ≤ b2 →
      participacionEstadoBeneficiosProyectoArt614 true true b1 ≤
      participacionEstadoBeneficiosProyectoArt614 true true b2 := by
  intro b1 b2 hb
  unfold participacionEstadoBeneficiosProyectoArt614
  simp only [Bool.and_self, ↓reduceIte]
  exact aplicarPuntosBase_monotono b1 b2 participacionEstadoProyectoFinanciadoBpsArt614 hb

theorem thm_coesc_b6_capital_semilla_y_riesgo_no_alteran_naturaleza_art620_621 :
    ∀ (sup50 : Bool),
      inversionCapitalSemillaCambiaNaturalezaArt620 sup50 = false ∧
      inversionCapitalRiesgoCambiaNaturalezaArt621 sup50 = false := by
  intro sup50
  exact ⟨rfl, rfl⟩

theorem thm_coesc_b6_exoneracion_tech_libre_vence_tras_5_anios_art623 :
    ∀ (ex va lic : Bool) (a : Anios),
      a.valor > 5 →
      exoneradoIRTechDigitalLibreArt623 ex va lic a = false := by
  intro ex va lic a ha
  unfold exoneradoIRTechDigitalLibreArt623 plazoMaxExoneracionTechLibreAniosArt623
  cases ex <;> cases va <;> cases lic <;> simp
  omega

theorem thm_coesc_b6_privado_con_incentivo_exento_losncp_dg23 :
    ∀ (r : Bool),
      privadoIncentivoSujetoLOSNCPDG23 r = false := by
  intro r
  rfl

theorem thm_coesc_b6_datos_sensibles_atentatorios_excluidos_dg27 :
    ∀ (aut sup : Bool),
      tratamientoDatosPersonalesLicitoDG27 .datosSensiblesAtentatoriosPrivacidad aut sup = false := by
  intro aut sup
  rfl

theorem thm_coesc_b6_preasignacion_rige_desde_quinto_anio_dt17 :
    ∀ (a : Anios),
      (a.valor < 5 → preAsignacionSNCTISAVigenteDT17 a = false) ∧
      (a.valor ≥ 5 → preAsignacionSNCTISAVigenteDT17 a = true) := by
  intro a
  unfold preAsignacionSNCTISAVigenteDT17 anioInicioPreAsignacionDT17
  constructor <;> intro h <;> simp <;> omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    requiereAutorizacionEspectaculoArt573 true false false false = true ∧
    requiereAutorizacionEspectaculoArt573 true true false false = false ∧
    policiaDebeAuxiliarAutoridadDIArt574 true = true ∧
    policiaDebeAuxiliarAutoridadDIArt574 false = false ∧
    -- Art. 575 fronteras 1..5 días (0, 1, 2 y 4, 5, 6)
    suspensionAduaneraDentroLimiteArt575 ⟨0⟩ true = false ∧
    suspensionAduaneraDentroLimiteArt575 ⟨1⟩ true = true ∧
    suspensionAduaneraDentroLimiteArt575 ⟨2⟩ true = true ∧
    suspensionAduaneraDentroLimiteArt575 ⟨4⟩ true = true ∧
    suspensionAduaneraDentroLimiteArt575 ⟨5⟩ true = true ∧
    suspensionAduaneraDentroLimiteArt575 ⟨6⟩ true = false ∧
    solicitudSuspensionAduaneraValidaArt577 true true = true ∧
    solicitudSuspensionAduaneraValidaArt577 true false = false ∧
    inspeccionAduaneraEquitativaValidaArt578 true true true = true ∧
    inspeccionAduaneraEquitativaValidaArt578 true false true = false ∧
    garantiaFronteraValidaArt579 true true true = true ∧
    garantiaFronteraValidaArt579 true true false = false ∧
    -- Art. 580 frontera 2 días (1, 2, 3)
    notificacionAduaneraEnPlazoArt580 ⟨1⟩ true = true ∧
    notificacionAduaneraEnPlazoArt580 ⟨2⟩ true = true ∧
    notificacionAduaneraEnPlazoArt580 ⟨3⟩ true = false ∧
    -- Art. 581 fronteras 15..1420 décimas SBU (14,15,16 y 1419,1420,1421)
    sancionMultaFronteraValidaArt581 true ⟨14⟩ = false ∧
    sancionMultaFronteraValidaArt581 true ⟨15⟩ = true ∧
    sancionMultaFronteraValidaArt581 true ⟨16⟩ = true ∧
    sancionMultaFronteraValidaArt581 true ⟨1419⟩ = true ∧
    sancionMultaFronteraValidaArt581 true ⟨1420⟩ = true ∧
    sancionMultaFronteraValidaArt581 true ⟨1421⟩ = false ∧
    -- Art. 582 fronteras 5 días base (4, 5, 6) y 10 días con prórroga (9, 10, 11)
    suspensionAduaneraSeMantieneArt582 false false ⟨4⟩ = true ∧
    suspensionAduaneraSeMantieneArt582 false false ⟨5⟩ = true ∧
    suspensionAduaneraSeMantieneArt582 false false ⟨6⟩ = false ∧
    suspensionAduaneraSeMantieneArt582 false true ⟨9⟩ = true ∧
    suspensionAduaneraSeMantieneArt582 false true ⟨10⟩ = true ∧
    suspensionAduaneraSeMantieneArt582 false true ⟨11⟩ = false ∧
    sujetoAMedidasFronteraArt583 true true = false ∧
    sujetoAMedidasFronteraArt583 false true = true := by
  decide

example :
    tutelaDominioInternetLegitimadaArt584 true true false false = true ∧
    tutelaDominioInternetLegitimadaArt584 false false true true = true ∧
    tutelaDominioInternetLegitimadaArt584 false false true false = false ∧
    ordenDominioMalaFeArt587 true .transferenciaAlTitular = true ∧
    ordenDominioMalaFeArt587 false .cancelacion = false ∧
    competenciaDominioDomicilioPaisArt588 false true false = true ∧
    competenciaDominioDomicilioPaisArt588 false false false = false ∧
    observanciaNegativaAdminAdmisibleArt589 false true = true ∧
    observanciaNegativaAdminAdmisibleArt589 true true = false ∧
    notificacionObservanciaNegativaValidaArt591 true = true ∧
    notificacionObservanciaNegativaValidaArt591 false = false ∧
    -- Art. 592 fronteras 1..15 días (0, 1, 2 y 14, 15, 16)
    contestacionObsNegEnTerminoArt592 ⟨0⟩ = false ∧
    contestacionObsNegEnTerminoArt592 ⟨1⟩ = true ∧
    contestacionObsNegEnTerminoArt592 ⟨2⟩ = true ∧
    contestacionObsNegEnTerminoArt592 ⟨14⟩ = true ∧
    contestacionObsNegEnTerminoArt592 ⟨15⟩ = true ∧
    contestacionObsNegEnTerminoArt592 ⟨16⟩ = false ∧
    -- Art. 593 fronteras 1..15 días (0, 1, 2 y 14, 15, 16)
    solicitudAudienciaObsNegOportunaArt593 ⟨0⟩ = false ∧
    solicitudAudienciaObsNegOportunaArt593 ⟨1⟩ = true ∧
    solicitudAudienciaObsNegOportunaArt593 ⟨2⟩ = true ∧
    solicitudAudienciaObsNegOportunaArt593 ⟨14⟩ = true ∧
    solicitudAudienciaObsNegOportunaArt593 ⟨15⟩ = true ∧
    solicitudAudienciaObsNegOportunaArt593 ⟨16⟩ = false ∧
    resolucionMotivadaObsNegProcedeArt594 true = true ∧
    resolucionMotivadaObsNegProcedeArt594 false = false ∧
    reclamoDanosCostasObsNegAdmisibleArt595 true = false ∧
    accionReivindicatoriaProcedeArt596 .patente true true = true ∧
    accionReivindicatoriaProcedeArt596 .marca true false = false ∧
    recursoAdminTieneEfectoSuspensivoArt597 .resolucionGeneralPI = true ∧
    recursoAdminTieneEfectoSuspensivoArt597 .licenciaObligatoria = false ∧
    incentivoClasificadoArt600 .tributario = true ∧
    actorHabilitadoIncentivosArt601 true = true ∧
    actorHabilitadoIncentivosArt601 false = false := by
  decide

example :
    -- Art. 602 verificación exacta de puntos base 100, 5000, 55
    calcularPreAsignacionSNCTISAArt602 10000 0 0 0 10000 false = 100 ∧
    calcularPreAsignacionSNCTISAArt602 0 10000 0 0 10000 false = 100 ∧
    calcularPreAsignacionSNCTISAArt602 0 0 2000000 0 10000 false = 10000 ∧
    calcularPreAsignacionSNCTISAArt602 0 0 0 0 10000 false = 55 ∧
    calcularPreAsignacionSNCTISAArt602 0 0 0 0 10000 true = 0 ∧
    mecanismoTalentoHumanoValidoArt604 .beca = true ∧
    lineaCreditoPreferenteValidaArt605 true true = true ∧
    lineaCreditoPreferenteValidaArt605 true false = false ∧
    licenciaEstudiosServidorPublicoValidaArt607 true true = true ∧
    licenciaEstudiosServidorPublicoValidaArt607 false true = false ∧
    correspondePuntajeAdicionalExcelenciaArt609 true = true ∧
    correspondePuntajeAdicionalExcelenciaArt609 false = false ∧
    -- Art. 610 frontera 1 año (0, 1, 2)
    proveedorAptoPuntajeAdicionalArt610 false false false true ⟨0⟩ = false ∧
    proveedorAptoPuntajeAdicionalArt610 false false false true ⟨1⟩ = true ∧
    proveedorAptoPuntajeAdicionalArt610 false false false true ⟨2⟩ = true ∧
    procedimientoAbreviadoMigratorioCientificoArt611 true true true = true ∧
    procedimientoAbreviadoMigratorioCientificoArt611 true false true = false ∧
    prioridadCompraPublicaNacionalArt612 true = true ∧
    prioridadCompraPublicaNacionalArt612 false = false ∧
    -- Art. 613 fronteras 10000 bps y 35 décimas SBU (34, 35, 36)
    deduccionAdicionalCompensacionYBecasArt613 10000 = 10000 ∧
    deduccionAdicionalTutorDualDentroTopeArt613 ⟨34⟩ = true ∧
    deduccionAdicionalTutorDualDentroTopeArt613 ⟨35⟩ = true ∧
    deduccionAdicionalTutorDualDentroTopeArt613 ⟨36⟩ = false ∧
    -- Art. 614 frontera 1000 bps (10 %)
    participacionEstadoBeneficiosProyectoArt614 true true 10000 = 1000 ∧
    participacionEstadoBeneficiosProyectoArt614 true false 10000 = 0 ∧
    -- Art. 615 fronteras 1000, 800, 600 bps y reinversión mínima 1000 bps (999, 1000, 1001)
    bpsReduccionTarifaIRArt615 .ciudadDelConocimiento true = ⟨1000⟩ ∧
    bpsReduccionTarifaIRArt615 .otroEspacioDelConocimiento true = ⟨800⟩ ∧
    bpsReduccionTarifaIRArt615 .restoDeActores true = ⟨600⟩ ∧
    bpsReduccionTarifaIRArt615 .ciudadDelConocimiento false = ⟨0⟩ ∧
    exoneradoIRInvestigacionExclusivaArt615 true true ⟨999⟩ = false ∧
    exoneradoIRInvestigacionExclusivaArt615 true true ⟨1000⟩ = true ∧
    exoneradoIRInvestigacionExclusivaArt615 true true ⟨1001⟩ = true := by
  decide

example :
    tarifaPreferencialTelecomEspacioArt616 true = true ∧
    tarifaPreferencialTelecomEspacioArt616 false = false ∧
    puntajeAdicionalInvestigacionArt617 true = true ∧
    puntajeAdicionalInvestigacionArt617 false = false ∧
    transferenciaRedesIESValidaArt619 true true true = true ∧
    transferenciaRedesIESValidaArt619 true false true = false ∧
    -- Art. 620 fronteras 500..1000 bps (499,500,501 y 999,1000,1001)
    participacionEstadoCapitalSemillaEnRangoArt620 true ⟨499⟩ = false ∧
    participacionEstadoCapitalSemillaEnRangoArt620 true ⟨500⟩ = true ∧
    participacionEstadoCapitalSemillaEnRangoArt620 true ⟨501⟩ = true ∧
    participacionEstadoCapitalSemillaEnRangoArt620 true ⟨999⟩ = true ∧
    participacionEstadoCapitalSemillaEnRangoArt620 true ⟨1000⟩ = true ∧
    participacionEstadoCapitalSemillaEnRangoArt620 true ⟨1001⟩ = false ∧
    inversionCapitalSemillaCambiaNaturalezaArt620 true = false ∧
    inversionCapitalRiesgoCambiaNaturalezaArt621 true = false ∧
    proyectoInnovacionAptoIncentivosArt622 true = true ∧
    proyectoInnovacionAptoIncentivosArt622 false = false ∧
    -- Art. 623 fronteras 1..2 períodos (0, 1, 2, 3) y 1..5 años (0, 1, 2 y 4, 5, 6)
    exoneradoAnticipoIRInnovacionArt623 true true 0 = false ∧
    exoneradoAnticipoIRInnovacionArt623 true true 1 = true ∧
    exoneradoAnticipoIRInnovacionArt623 true true 2 = true ∧
    exoneradoAnticipoIRInnovacionArt623 true true 3 = false ∧
    exoneradoIRTechDigitalLibreArt623 true true true ⟨0⟩ = false ∧
    exoneradoIRTechDigitalLibreArt623 true true true ⟨1⟩ = true ∧
    exoneradoIRTechDigitalLibreArt623 true true true ⟨2⟩ = true ∧
    exoneradoIRTechDigitalLibreArt623 true true true ⟨4⟩ = true ∧
    exoneradoIRTechDigitalLibreArt623 true true true ⟨5⟩ = true ∧
    exoneradoIRTechDigitalLibreArt623 true true true ⟨6⟩ = false ∧
    certificacionEmisorMercadoValoresValidaArt624 true = true ∧
    certificacionEmisorMercadoValoresValidaArt624 false = false ∧
    financiamientoBursatilInnovacionValidoArt625 true true true = true ∧
    financiamientoBursatilInnovacionValidoArt625 true true false = false ∧
    registroSanitarioSimplificadoAplicaArt626 true = true ∧
    registroSanitarioSimplificadoAplicaArt626 false = false ∧
    puntajeAdicionalEmprendimientoEspacioArt627 true true = true ∧
    puntajeAdicionalEmprendimientoEspacioArt627 false true = false ∧
    controlPosteriorIncentivosValidoArt628 true true = true ∧
    controlPosteriorIncentivosValidoArt628 false true = false := by
  decide

example :
    centroTransferenciaExoneradoDG3 true true = true ∧
    centroTransferenciaExoneradoDG3 false true = false ∧
    requiereAutorizacionPriorizacionDG4 true false = true ∧
    requiereAutorizacionPriorizacionDG4 true true = false ∧
    incorporacionBecarioIPIDG5 true true = true ∧
    incorporacionBecarioIPIDG5 true false = false ∧
    regimenUtilidadesYBienesCentroDG7 true true = true ∧
    regimenUtilidadesYBienesCentroDG7 false true = false ∧
    esTratadoAplicableDG9 true true = true ∧
    esTratadoAplicableDG9 true false = false ∧
    participacionPueblosComitesDG10 true = true ∧
    participacionPueblosComitesDG10 false = false ∧
    intangibleSujetoRegimenBienesPublicosDG14 true = false ∧
    adquisicionEmpresaPublicaInsumoSNCTISADG16 true true true = true ∧
    adquisicionEmpresaPublicaInsumoSNCTISADG16 false true true = false ∧
    agotamientoJurisdiccionEcuatorianaObligatorioDG17 true = true ∧
    agotamientoJurisdiccionEcuatorianaObligatorioDG17 false = false ∧
    inversionCargaPruebaPatenteDG18 true true true = true ∧
    inversionCargaPruebaPatenteDG18 true true false = false ∧
    gravamenYEmbargoPIDG19 true true = true ∧
    gravamenYEmbargoPIDG19 true false = false ∧
    saldoIESSeReintegraAlSiguienteEjercicioDG20 .comprometidoNoDevengado = true ∧
    saldoIESSeReintegraAlSiguienteEjercicioDG20 .noComprometidoOrdinario = false ∧
    sancionObsolescenciaProgramadaDG21 true = true ∧
    sancionObsolescenciaProgramadaDG21 false = false ∧
    privadoIncentivoSujetoLOSNCPDG23 true = false ∧
    reciclajeElectronicoPublicoValidoDG24 true true = true ∧
    reciclajeElectronicoPublicoValidoDG24 true false = false ∧
    contratoInversionCOPCIValidoDG25 true = true ∧
    contratoInversionCOPCIValidoDG25 false = false ∧
    portalDatosPersonalesConformeDG26 true true true = true ∧
    portalDatosPersonalesConformeDG26 true false true = false ∧
    tratamientoDatosPersonalesLicitoDG27 .tratamientoOrdinarioConAutorizacion true false = true ∧
    tratamientoDatosPersonalesLicitoDG27 .tratamientoOrdinarioConAutorizacion false false = false ∧
    tratamientoDatosPersonalesLicitoDG27 .entidadPublicaEstadisticaCientificaSaludConSupresion false true = true ∧
    tratamientoDatosPersonalesLicitoDG27 .datosSensiblesAtentatoriosPrivacidad true true = false ∧
    trabajoTitulacionSegundoUsoPatentePermitidoDG28 true = true ∧
    trabajoTitulacionSegundoUsoPatentePermitidoDG28 false = false ∧
    instrumentoCapitalRiesgoValidoDG29 true = true ∧
    instrumentoCapitalRiesgoValidoDG29 false = false ∧
    comisionServiciosIAENValidaDG30 true true true = true ∧
    comisionServiciosIAENValidaDG30 false true true = false ∧
    parteRelacionadaCargoEntidadIESPermitidoDG33 true true = true ∧
    parteRelacionadaCargoEntidadIESPermitidoDG33 true false = false ∧
    usoFOPEDEUPOPosgradoValidoDG34 true true true = true ∧
    usoFOPEDEUPOPosgradoValidoDG34 false true true = false := by
  decide

example :
    formacionDualTransitoriaValidaDT1 false = true ∧
    -- DT3 fronteras 90 días (89, 90, 91) y 2 años (1, 2, 3)
    transicionIEPIEnPlazoDT3 ⟨89⟩ ⟨2⟩ = true ∧
    transicionIEPIEnPlazoDT3 ⟨90⟩ ⟨2⟩ = true ∧
    transicionIEPIEnPlazoDT3 ⟨91⟩ ⟨2⟩ = false ∧
    transicionIEPIEnPlazoDT3 ⟨90⟩ ⟨1⟩ = true ∧
    transicionIEPIEnPlazoDT3 ⟨90⟩ ⟨3⟩ = false ∧
    -- DT5 fronteras 1 año (0, 1, 2) y 2 años con prórroga (1, 2, 3)
    wiFiGratuitoEnPlazoDT5 ⟨0⟩ false = true ∧
    wiFiGratuitoEnPlazoDT5 ⟨1⟩ false = true ∧
    wiFiGratuitoEnPlazoDT5 ⟨2⟩ false = false ∧
    wiFiGratuitoEnPlazoDT5 ⟨1⟩ true = true ∧
    wiFiGratuitoEnPlazoDT5 ⟨2⟩ true = true ∧
    wiFiGratuitoEnPlazoDT5 ⟨3⟩ true = false ∧
    -- DT8 frontera 5 años (4, 5, 6)
    directorIPIEnPlazoRequisitosDT8 ⟨4⟩ = true ∧
    directorIPIEnPlazoRequisitosDT8 ⟨5⟩ = true ∧
    directorIPIEnPlazoRequisitosDT8 ⟨6⟩ = false ∧
    -- DT10 frontera 6 meses (5, 6, 7)
    remisionArchivosCTEnPlazoDT10 ⟨5⟩ = true ∧
    remisionArchivosCTEnPlazoDT10 ⟨6⟩ = true ∧
    remisionArchivosCTEnPlazoDT10 ⟨7⟩ = false ∧
    -- DT11 frontera 365 días (364, 365, 366)
    armonizacionProtocolosGeneticosEnPlazoDT11 ⟨364⟩ = true ∧
    armonizacionProtocolosGeneticosEnPlazoDT11 ⟨365⟩ = true ∧
    armonizacionProtocolosGeneticosEnPlazoDT11 ⟨366⟩ = false ∧
    -- DT13 fronteras 180 días (179, 180, 181) y 5 años (4, 5, 6)
    migracionSoftwareLibreEnPlazoDT13 ⟨179⟩ ⟨5⟩ = true ∧
    migracionSoftwareLibreEnPlazoDT13 ⟨180⟩ ⟨5⟩ = true ∧
    migracionSoftwareLibreEnPlazoDT13 ⟨181⟩ ⟨5⟩ = false ∧
    migracionSoftwareLibreEnPlazoDT13 ⟨180⟩ ⟨4⟩ = true ∧
    migracionSoftwareLibreEnPlazoDT13 ⟨180⟩ ⟨6⟩ = false ∧
    aplicaCOESCADerechoPrevioDT14 true false false = true ∧
    aplicaCOESCADerechoPrevioDT14 false false false = false ∧
    accesoTransitorioIncentivosDT15 false false false = true ∧
    accesoTransitorioIncentivosDT15 true false false = false ∧
    acreditacionCEAACESValidaIncentivosDT16 false true = true ∧
    acreditacionCEAACESValidaIncentivosDT16 true true = false ∧
    -- DT17 frontera 5 años (4, 5, 6)
    preAsignacionSNCTISAVigenteDT17 ⟨4⟩ = false ∧
    preAsignacionSNCTISAVigenteDT17 ⟨5⟩ = true ∧
    preAsignacionSNCTISAVigenteDT17 ⟨6⟩ = true ∧
    -- DT18 frontera 180 días (179, 180, 181)
    normaArancelariaInvestigacionEnPlazoDT18 ⟨179⟩ = true ∧
    normaArancelariaInvestigacionEnPlazoDT18 ⟨180⟩ = true ∧
    normaArancelariaInvestigacionEnPlazoDT18 ⟨181⟩ = false := by
  decide

example :
    -- DT19 fronteras 3 años (2,3,4), 5 años (4,5,6) y 10 años (9,10,11)
    conservatoriosUniversidadArtesPlazosDT19 ⟨2⟩ ⟨5⟩ false = true ∧
    conservatoriosUniversidadArtesPlazosDT19 ⟨3⟩ ⟨5⟩ false = true ∧
    conservatoriosUniversidadArtesPlazosDT19 ⟨4⟩ ⟨5⟩ false = false ∧
    conservatoriosUniversidadArtesPlazosDT19 ⟨3⟩ ⟨4⟩ false = true ∧
    conservatoriosUniversidadArtesPlazosDT19 ⟨3⟩ ⟨6⟩ false = false ∧
    conservatoriosUniversidadArtesPlazosDT19 ⟨3⟩ ⟨9⟩ true = true ∧
    conservatoriosUniversidadArtesPlazosDT19 ⟨3⟩ ⟨10⟩ true = true ∧
    conservatoriosUniversidadArtesPlazosDT19 ⟨3⟩ ⟨11⟩ true = false ∧
    -- DT22 fronteras 180 días (179,180,181), 365 días (364,365,366) y 730 días (729,730,731)
    reglamentacionEnPlazoDT22 ⟨179⟩ ⟨365⟩ false = true ∧
    reglamentacionEnPlazoDT22 ⟨180⟩ ⟨365⟩ false = true ∧
    reglamentacionEnPlazoDT22 ⟨181⟩ ⟨365⟩ false = false ∧
    reglamentacionEnPlazoDT22 ⟨180⟩ ⟨364⟩ false = true ∧
    reglamentacionEnPlazoDT22 ⟨180⟩ ⟨366⟩ false = false ∧
    reglamentacionEnPlazoDT22 ⟨180⟩ ⟨729⟩ true = true ∧
    reglamentacionEnPlazoDT22 ⟨180⟩ ⟨730⟩ true = true ∧
    reglamentacionEnPlazoDT22 ⟨180⟩ ⟨731⟩ true = false ∧
    -- DT23 frontera 5 años (4, 5, 6)
    segundaLenguaInstitutosEnPlazoDT23 ⟨4⟩ = true ∧
    segundaLenguaInstitutosEnPlazoDT23 ⟨5⟩ = true ∧
    segundaLenguaInstitutosEnPlazoDT23 ⟨6⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.COESC.Bloque06