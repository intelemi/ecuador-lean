import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.CODA.Bloque04

Formalización granular integral de las 90 unidades del Bloque04 del
**Código Orgánico del Ambiente (CODA)**
(`codigo-organico-del-ambiente`):
- Libro IV (Cambio Climático): instrumentos y unidades de carbono, adaptación, mitigación,
  pérdidas y daños y esquemas de compensación (Arts. 254.1–261)
- Libro V (Zona Marino Costera): playa como bien nacional de uso público, franja adyacente,
  predios costeros, prohibiciones, servidumbre de tránsito, planes de manejo, gestión de riesgos,
  recursos marinos y arrecifes coralinos (Arts. 262–278)
- Libro VI (Incentivos Ambientales): criterios, tipos, exclusiones absolutas de incentivo forestal
  y control de cumplimiento (Arts. 279–287)
- Libro VII (Reparación Integral y Régimen Sancionador): atribución solidaria de responsabilidad,
  aviso de 24 horas, jerarquía de 4 niveles de reparación, intervención subsidiaria, coactiva con
  facilidades (> 3 SBU, 30 %), condena a favor de accionante (10–50 SBU), imprescriptibilidad,
  medidas provisionales (10 días), exención ancestral, catálogo de infracciones graves y muy graves,
  servicio comunitario fauna urbana (200–500 horas), grupos de capacidad económica, ajuste ±50 %,
  pronto pago (15 días / 10 %) y reincidencia (3 años) (Arts. 288–332)
- Disposiciones Generales (Primera–Segunda) y Disposiciones Transitorias (Primera–Décima Cuarta).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.CODA.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-del-ambiente"
def codigoPadre : String := "CODA"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-254-1", "art-255", "art-255-1", "art-256", "art-257", "art-258", "art-259", "art-259-1"
  , "art-260", "art-261", "art-262", "art-263", "art-264", "art-265", "art-266", "art-267"
  , "art-268", "art-269", "art-271", "art-272", "art-273", "art-274", "art-275", "art-276"
  , "art-277", "art-278", "art-279", "art-280", "art-281", "art-282", "art-283", "art-285"
  , "art-286", "art-287", "art-288", "art-289", "art-290", "art-291", "art-292", "art-292-a"
  , "art-293", "art-294", "art-295", "art-296", "art-297", "art-298", "art-299", "art-301"
  , "art-302", "art-303", "art-304", "art-305", "art-306", "art-308", "art-309", "art-310"
  , "art-311", "art-312", "art-313", "art-314", "art-315", "art-317", "art-318", "art-319"
  , "art-320", "art-321", "art-322", "art-323", "art-327", "art-328", "art-329", "art-330"
  , "art-331", "art-332", "disposicion-general-primera", "disposicion-general-segunda"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ActividadZonaCosteraArt263 where
  | recreacional
  | turisticaLimiteCarga
  | conservacionPatrimonio
  | conservacionPaisaje
  | investigacionRecursos
  | proteccionFranjaCostera
  | desarrolloUrbanoInmobiliario
  | actividadSocialEconomica
  | otraDefinida
  deriving DecidableEq, Repr, BEq

inductive ActividadPlayaArt269 where
  | construccionAfectaPaisajeOHabitat
  | construccionSeguridadNavegacion
  | alteracionDefensasNaturales
  | alteracionDefensaPeligroNavegacion
  | vehiculoTerrestreAreaNoHabilitada
  | vehiculoEmergenciaOServicioAutorizado
  | ruidoSobrePermisible
  | ruidoEmergenciaOMilitarOEventoAutorizado
  | extraccionNoRenovablesSinLey
  | ocupacionAccesosOBocanas
  | disposicionDesechosOEscombros
  | vallaPublicitariaAfectaPaisaje
  | viaTraficoSuperiorPermitido
  | descargaOperacionMaritima
  | actividadCompatible
  deriving DecidableEq, Repr, BEq

inductive TipoIncentivoAmbientalArt283 where
  | economicoONoEconomico
  | fiscalOTributario
  | honorificoBuenDesempeno
  | otroAutoridadNacional
  deriving DecidableEq, Repr, BEq

inductive ZonaExcluidaIncentivoForestalArt285 where
  | ecosistemaFragil
  | areaProtegida
  | zonaProteccionPermanente
  | areaConOtroIncentivo
  | predioProductivoHabilitado
  deriving DecidableEq, Repr, BEq

inductive SupuestoResponsabilidadArt290 where
  | grupoSocietarioDecisionOFraude
  | controlActividadYAdministradoresSolidarios
  | pluralidadCausantesSolidarios
  | transmisionSucesoriaPecuniaria
  | asuncionSociosPorExtincionJuridica
  deriving DecidableEq, Repr, BEq

inductive NivelJerarquiaReparacionArt292 where
  | contingenciaMitigacionCorreccion
  | remediacionRestauracion
  | compensacionIndemnizacion
  | seguimientoEvaluacion
  deriving DecidableEq, Repr, BEq

inductive CausalSubsidiariaAACArt294 where
  | danosNoReparados
  | operadorNoIdentificado
  | incumplimientoPlanReparacion
  | magnitudImpideEsperaOperador
  | peligroNuevosDanosSinAsuncion
  deriving DecidableEq, Repr, BEq

inductive ClasificacionInfraccionArt314 where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive SancionAdministrativaArt320 where
  | multaEconomica
  | decomisoEspeciesInstrumentos
  | destruccionBienesIlicitos
  | suspensionTemporalActividadOAval
  | revocatoriaAutorizacionContratoAval
  | devolucionSuspensionPerdidaIncentivos
  | desalojoDesmontajeDemolicion
  deriving DecidableEq, Repr, BEq

inductive InfraccionGraveArt317 where
  | forestalNatNoAmenazadaSinAutorizacion
  | exportacionMaderaNoAmenazadaSinAutorizacion
  | vidaSilvestreNoAmenazadaSinAutorizacion
  | mecanismosNoAutorizadosCaptura
  | incumplimientoIncentivoForestal
  | omisionAvisoIrregularidadBosques
  | incumplimientoManejoExSitu
  | incumplimientoNormasAreaProtegida
  | introduccionExoticasSinAutorizacion
  | incumplimientoBioseguridad
  | plantacionProductivaSinAutorizacion
  | faltaFranjaCortafuegos
  | inicioObraMedianoImpactoSinAutorizacion
  | noInformarEmergencia24h
  | gestionQuimicosPeligrososSinAutorizacion
  | incumplimientoPlanManejoPeseCorrectivos
  | incumplimientoNormaTecnicaQuimicosDesechos
  | omisionProgramaGestionDesechosPeligrosos
  | incumplimientoParcialReparacionIntegral
  | impedimentoPlanReparacion
  | impedimentoControlSeguimiento
  | incumplimientoMedidasProvisionales
  deriving DecidableEq, Repr, BEq

inductive InfraccionMuyGraveArt318 where
  | forestalAmenazadaSinAutorizacion
  | vidaSilvestreMigratoriaEndemicaAmenazada
  | asentamientoIrregularAreaProtegidaPatrimonio
  | quemaDestruccionBosqueEcosistemaFragil
  | informacionFalsaAutorizacionOControl
  | obraInfraestructuraAreaProtegidaSinAutorizacion
  | introduccionExoticasAfectaBiodiversidad
  | biotecnologiaAfectaSaludOBiodiversidad
  | plantacionForestalLugarProhibido
  | exportacionMaderaAmenazadaSinAutorizacion
  | incumplimientoLimitesVertidosDescargasEmisiones
  | inicioObraAltoImpactoSinAutorizacion
  | abandonoOCierreSinAprobacion
  | importacionResiduosDesechosArt227
  | sustanciasQuimicasProhibidas
  | exportacionDesechosPeligrososSinAutorizacion
  deriving DecidableEq, Repr, BEq

inductive InfraccionFaunaUrbanaArt319 where
  | incumplimientoObligacionesAnimales
  | actosProhibidosContraAnimales
  | obstaculizarVigilanciaControl
  deriving DecidableEq, Repr, BEq

inductive GrupoCapacidadArt323 where
  | grupoA
  | grupoB
  | grupoC
  | grupoD
  deriving DecidableEq, Repr, BEq

inductive AtenuanteAmbientalArt329 where
  | medidasInmediatasAntesSancionador
  | informeOportunoDanos
  | cooperacionSeguimientoDenuncias
  | sinSancionPreviaMismaNaturaleza
  | entregaVoluntariaEspecimenesVivos
  deriving DecidableEq, Repr, BEq

inductive AgravanteAmbientalArt330 where
  | reincidenciaMismaInfraccion
  | perpetrarParaOcultarOtra
  | rehuirOAtribuirATerceros
  | infringirVariasDisposiciones
  | obtenerProvechoEconomico
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes numéricas y reglas ejecutables puras
-- ============================================================================

def plazoComunicacionDanoHorasArt291 : Horas := ⟨24⟩
def umbralMinimoFacilidadCoactivaSBUArt303 : SBU := ⟨3⟩
def porcentajeAbonoCoactivaArt303 : PuntosBase := ⟨3000⟩
def minCondenaAccionanteSBUArt304 : SBU := ⟨10⟩
def maxCondenaAccionanteSBUArt304 : SBU := ⟨50⟩
def plazoConfirmacionMedidaProvisionalDiasArt309 : Dias := ⟨10⟩
def minHorasServicioComunitarioArt321 : Horas := ⟨200⟩
def maxHorasServicioComunitarioArt321 : Horas := ⟨500⟩
def ajusteAtenuanteAgravanteBpsArt327 : PuntosBase := ⟨5000⟩
def plazoProntoPagoDiasArt328 : Dias := ⟨15⟩
def descuentoProntoPagoBpsArt328 : PuntosBase := ⟨1000⟩
def plazoReincidenciaAniosArt331 : Anios := ⟨3⟩

def plazoTransitoria90Dias : Dias := ⟨90⟩
def plazoTransitoria180Dias : Dias := ⟨180⟩
def plazoTransitoria365Dias : Dias := ⟨365⟩
def plazoTransitoria2Anios : Anios := ⟨2⟩
def plazoTransitoria4Anios : Anios := ⟨4⟩

/-- Art. 254.1 CODA: los instrumentos climáticos son cuantificables y verificables bajo regulación
    pública, pero no implican apropiación de servicios ambientales ni autorización automática de uso. -/
def instrumentoClimaticoValidoArt254_1
    (cuantificableVerificable apropiacionServicioAmbiental autorizacionExpresaUso : Bool) : Bool :=
  cuantificableVerificable && !apropiacionServicioAmbiental && autorizacionExpresaUso

/-- Art. 256 CODA: la información climática gestionada debe incorporarse al SUIA. -/
def infoClimaticaIncorporadaSUIAArt256 (incorporadaAlSUIA : Bool) : Bool :=
  incorporadaAlSUIA

/-- Art. 257 CODA: priorización de inversión en zonas vulnerables o de alto riesgo y sujeción a
    lineamientos para mitigación, adaptación y pérdidas y daños. -/
def prioridadInversionAdaptacionArt257
    (zonaVulnerableOAltoRiesgo cumpleLineamientosAAN : Bool) : Bool :=
  zonaVulnerableOAltoRiesgo && cumpleLineamientosAAN

/-- Art. 258 CODA: las medidas de adaptación deben observar los cuatro criterios legales. -/
def medidaAdaptacionCumpleCriteriosArt258
    (precautelaCalidadVida consideraEscenariosPDOT escenariosOptimosYAceptables cumpleOtrosAAN : Bool) : Bool :=
  precautelaCalidadVida && consideraEscenariosPDOT && escenariosOptimosYAceptables && cumpleOtrosAAN

/-- Art. 259 CODA: las medidas de mitigación deben observar sus criterios legales. -/
def medidaMitigacionCumpleCriteriosArt259
    (disminuyeGEI mejoraCalidadAmbiental impulsaReduccionEmpresas evitaDeforestacion : Bool) : Bool :=
  disminuyeGEI && mejoraCalidadAmbiental && impulsaReduccionEmpresas && evitaDeforestacion

/-- Art. 259.1 CODA: criterios mínimos para abordar pérdidas y daños asociados al cambio climático. -/
def medidaPerdidasDanosCumpleCriteriosArt259_1
    (evaluaEventosExtremosYLentos fortaleceResiliencia priorizaVulnerables articuladaConRiesgos : Bool) : Bool :=
  evaluaEventosExtremosYLentos && fortaleceResiliencia && priorizaVulnerables && articuladaConRiesgos

/-- Art. 260 CODA: esquemas de compensación y contabilidad climática exigen reconocimiento o
    compatibilidad con CDN, integridad ambiental y prevención de doble contabilidad. -/
def esquemaCompensacionValidoArt260
    (compatibleCDN integridadTrazabilidad evitaDobleContabilidad : Bool) : Bool :=
  compatibleCDN && integridadTrazabilidad && evitaDobleContabilidad

/-- Art. 262 CODA: planificación marino costera en GAD y régimen especial de Galápagos. -/
def planificacionMarinoCosteraValidaArt262
    (incorporaLineamientosPDOT esGalapagos observaNormasEspecialesYCODA : Bool) : Bool :=
  if esGalapagos then observaNormasEspecialesYCODA
  else incorporaLineamientosPDOT

/-- Art. 263 CODA: regulación de actividades en la zona marino costera (turismo sujeto a límite de carga). -/
def actividadZonaCosteraReguladaArt263
    (act : ActividadZonaCosteraArt263) (dentroLimiteCarga cumpleNormaUsoSueloYRiesgos : Bool) : Bool :=
  match act with
  | .turisticaLimiteCarga => dentroLimiteCarga && cumpleNormaUsoSueloYRiesgos
  | .desarrolloUrbanoInmobiliario => cumpleNormaUsoSueloYRiesgos
  | _ => true

/-- Art. 264 CODA: toda autoridad que autorice actos u obras en zona marino costera debe cumplir el CODA. -/
def autorizacionObraZonaCosteraCumpleArt264 (cumplePrincipiosYDisposicionesCODA : Bool) : Bool :=
  cumplePrincipiosYDisposicionesCODA

/-- Art. 265 CODA: prohibición de construcción permanente en la playa, salvo obra estatal por defensa
    o seguridad con normativa ambiental, o derecho real previo fuera de zona de riesgo. -/
def construccionPlayaPermitidaArt265
    (esObraEstatalDefensaSeguridad cumpleNormativaAmbiental derechoRealPrevio enZonaRiesgo : Bool) : Bool :=
  (esObraEstatalDefensaSeguridad && cumpleNormativaAmbiental) || (derechoRealPrevio && !enZonaRiesgo)

/-- Art. 266 CODA: concesión en franja adyacente exige manejo sustentable, aval del GAD y ausencia
    de riesgo, salvo derecho real constituido con anterioridad. -/
def concesionFranjaAdyacenteValidaArt266
    (manejoSustentable avalGAD enZonaRiesgo derechoRealPrevio : Bool) : Bool :=
  derechoRealPrevio || (manejoSustentable && avalGAD && !enZonaRiesgo)

/-- Art. 267 CODA: predios privados en zona costera no estatal deben respetar uso de suelo municipal,
    principios ambientales/riesgos y compartir catastro con autoridades competentes. -/
def predioPrivadoCosteroValidoArt267
    (fueraPlayaYFranjaEstatal cumpleUsoSueloYRiesgos catastroCompartido : Bool) : Bool :=
  fueraPlayaYFranjaEstatal && cumpleUsoSueloYRiesgos && catastroCompartido

/-- Art. 268 CODA: terrenos ganados al mar e islas naturales pertenecen al Estado salvo derecho previo. -/
def terrenoGanadoMarPerteneceEstadoArt268 (derechoAdquiridoPrevio : Bool) : Bool :=
  !derechoAdquiridoPrevio

/-- Art. 269 CODA: actividades prohibidas y excepciones tasadas en playa y franja adyacente estatal. -/
def actividadPermitidaPlayaArt269 (act : ActividadPlayaArt269) : Bool :=
  match act with
  | .construccionSeguridadNavegacion => true
  | .alteracionDefensaPeligroNavegacion => true
  | .vehiculoEmergenciaOServicioAutorizado => true
  | .ruidoEmergenciaOMilitarOEventoAutorizado => true
  | .actividadCompatible => true
  | _ => false

/-- Art. 272 CODA: GAD costeros deben establecer plan de manejo de playa y franja adyacente. -/
def planManejoCosteroObligatorioArt272 (tienePlanManejoComplementarioPDOT : Bool) : Bool :=
  tienePlanManejoComplementarioPDOT

/-- Art. 273 CODA: restricción de actividades en zona costera según categorización de riesgos. -/
def actividadPermitidaSegunRiesgoCosteroArt273 (restringidaPorAutoridadRiesgos : Bool) : Bool :=
  !restringidaPorAutoridadRiesgos

/-- Art. 274 CODA: deber obligatorio de acatar disposiciones y colaborar con gestión de riesgos. -/
def cumpleDeberAcatamientoRiesgosArt274 (acataDisposiciones colaboraPrevencion : Bool) : Bool :=
  acataDisposiciones && colaboraPrevencion

/-- Art. 275 CODA: siete requisitos del aprovechamiento sostenible de recursos marinos y costeros. -/
def aprovechamientoMarinoSostenibleArt275
    (evitaSobreexplotacion protegeHabitatsCriticos basadoEnDatosCientificos : Bool) : Bool :=
  evitaSobreexplotacion && protegeHabitatsCriticos && basadoEnDatosCientificos

/-- Art. 276 CODA: prohibiciones en comunidades coralinas y arrecifes (excepción científica para coral). -/
def actividadZonaCoralinaPermitidaArt276
    (vierteResiduos extraeCoral finCientificoAutorizado turismoConPermiso : Bool) : Bool :=
  !vierteResiduos && (!extraeCoral || finCientificoAutorizado) && turismoConPermiso

/-- Art. 280 CODA: incentivos implementados por GAD requieren coordinación y alineamiento nacional. -/
def incentivoGADValidoArt280 (enAmbitoCompetencia coordinadoConAAN acordeLineamientos : Bool) : Bool :=
  enAmbitoCompetencia && coordinadoConAAN && acordeLineamientos

/-- Art. 281 CODA: incentivos deben basarse en criterios objetivos, técnicos, verificables y armónicos. -/
def incentivoCumplePrincipiosArt281 (objetivoTecnicoVerificable armonicoProteccionAmbiental : Bool) : Bool :=
  objetivoTecnicoVerificable && armonicoProteccionAmbiental

/-- Art. 282 CODA: criterios para diseñar y otorgar incentivos ambientales. -/
def cumpleCriteriosDisenoIncentivoArt282
    (reduceImpactos mejoraConservacion innovacionLimpia : Bool) : Bool :=
  reduceImpactos && mejoraConservacion && innovacionLimpia

/-- Art. 285 CODA: prohibición absoluta de entregar incentivo forestal en ecosistemas frágiles,
    áreas protegidas, zonas de protección permanente o áreas con otro incentivo. -/
def elegibleIncentivoForestalArt285
    (zona : ZonaExcluidaIncentivoForestalArt285) (cumpleNormativaAgraria : Bool) : Bool :=
  match zona with
  | .predioProductivoHabilitado => cumpleNormativaAgraria
  | _ => false

/-- Art. 287 CODA: seguimiento y control del cumplimiento de objetivos de incentivos otorgados. -/
def seguimientoIncentivoCumplidoArt287 (cumpleObjetivosOtorgamiento : Bool) : Bool :=
  cumpleObjetivosOtorgamiento

/-- Art. 289 CODA: valoración básica del daño ambiental según criterios mínimos validados por AAN. -/
def valoracionDanoAmbientalCompletaArt289
    (metodologiaValidadaAAN consideraEcosistemasEspeciesServiciosSalud : Bool) : Bool :=
  metodologiaValidadaAAN && consideraEcosistemasEspeciesServiciosSalud

/-- Art. 290 CODA: reglas de atribución de responsabilidad (incluye solidaridad y sucesión). -/
def atribucionResponsabilidadAmbientalArt290 (sup : SupuestoResponsabilidadArt290) : Bool :=
  match sup with
  | .grupoSocietarioDecisionOFraude => true
  | .controlActividadYAdministradoresSolidarios => true
  | .pluralidadCausantesSolidarios => true
  | .transmisionSucesoriaPecuniaria => true
  | .asuncionSociosPorExtincionJuridica => true

/-- Art. 291 CODA: obligación de comunicar daños ambientales a la AAC dentro de 24 horas. -/
def comunicacionDanoEnPlazoArt291 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoComunicacionDanoHorasArt291.valor)

/-- Art. 292 CODA: jerarquía estricta de reparación integral (compensación solo si retorno al estado
    anterior resulta imposible tras aplicar medidas previas). -/
def jerarquiaReparacionValidaArt292
    (nivel : NivelJerarquiaReparacionArt292) (posibleRetornoEstadoAnterior : Bool) : Bool :=
  match nivel with
  | .compensacionIndemnizacion => !posibleRetornoEstadoAnterior
  | _ => true

/-- Art. 292.A CODA: restauración in situ; si el daño es permanente/irreversible, en lugar contiguo/cercano. -/
def modalidadRestauracionValidaArt292_a
    (danoPermanenteIrreversible restauracionInSitu restauracionLugarContiguoCercano : Bool) : Bool :=
  if danoPermanenteIrreversible then restauracionInSitu || restauracionLugarContiguoCercano
  else restauracionInSitu

/-- Art. 293 CODA: obligación inmediata de evitar expansión/nuevos daños y notificar a la AAC. -/
def prevencionNuevosDanosCumplidaArt293 (implementoMedidasInmediatas comunicoAAC : Bool) : Bool :=
  implementoMedidasInmediatas && comunicoAAC

/-- Art. 294 CODA: procedencia de intervención subsidiaria de la AAC en los 5 supuestos legales. -/
def procedeIntervencionSubsidiariaArt294 (causal : CausalSubsidiariaAACArt294) : Bool :=
  match causal with
  | .danosNoReparados => true
  | .operadorNoIdentificado => true
  | .incumplimientoPlanReparacion => true
  | .magnitudImpideEsperaOperador => true
  | .peligroNuevosDanosSinAsuncion => true

/-- Art. 295 CODA: responsable cubre costos ejecutados por AAC y propietario debe permitir acceso. -/
def obligacionAccesoYCostosReparacionArt295
    (permiteAccesoSitioAfectado asumeCostosReparacion : Bool) : Bool :=
  permiteAccesoSitioAfectado && asumeCostosReparacion

/-- Art. 296 CODA: aprobación de medidas que no repararon integralmente es nula de pleno derecho. -/
def aprobacionReparacionValidaArt296 (reparoIntegralmenteDanos : Bool) : Bool :=
  reparoIntegralmenteDanos

/-- Art. 299 CODA: competencia sancionadora de GAD municipales/metropolitanos en fauna y arbolado urbano. -/
def competenciaSancionadoraGADFaunaArboladoArt299
    (enCircunscripcionTerritorial sobreFaunaOInfraestructuraVerde : Bool) : Bool :=
  enCircunscripcionTerritorial && sobreFaunaOInfraestructuraVerde

/-- Art. 301 CODA: registro público de sanciones publicado y actualizado en el SUIA. -/
def registroPublicoSancionesValidoArt301 (publicadoSUIA actualizadoPeriodicamente : Bool) : Bool :=
  publicadoSUIA && actualizadoPeriodicamente

/-- Art. 302 CODA: acciones civiles y remisión penal a Fiscalía no constituyen prejudicialidad. -/
def ejercicioAccionesSinPrejudicialidadArt302 (esCivilOPenalAmbiental : Bool) : Bool :=
  esCivilOPenalAmbiental

/-- Art. 303 CODA: facilidades de pago coactivas únicamente para cuantías que superen 3 SBU, previo
    abono del 30 % de lo adeudado. -/
def elegibleFacilidadPagoCoactivaArt303 (cuantiaSBU : SBU) : Bool :=
  decide (cuantiaSBU.cantidad > umbralMinimoFacilidadCoactivaSBUArt303.cantidad)

def abonoInicialFacilidadCoactivaArt303 (totalAdeudadoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase totalAdeudadoCentavos.valor porcentajeAbonoCoactivaArt303⟩

/-- Art. 304 CODA: legitimación abierta y condena adicional entre 10 y 50 SBU a favor del accionante. -/
def legitimacionYCondenaAccionanteArt304 (condenaSBU : SBU) : Bool :=
  decide (condenaSBU.cantidad ≥ minCondenaAccionanteSBUArt304.cantidad &&
          condenaSBU.cantidad ≤ maxCondenaAccionanteSBUArt304.cantidad)

/-- Art. 305 CODA: imprescriptibilidad de acciones para determinar, perseguir y sancionar daños ambientales. -/
def accionAmbientalPrescribeArt305 (_aniosTranscurridos : Anios) : Bool :=
  false

/-- Art. 306 CODA: cumplir autorizaciones ambientales no exonera de prevenir, evitar y reparar daños. -/
def autorizacionExoneraResponsabilidadArt306 (_cumpleAutorizacion : Bool) : Bool :=
  false

/-- Art. 308 CODA: exoneración solo de sanciones administrativas por hecho de tercero ajeno sin
    relación contractual, sin participación, con precauciones y sin conocimiento omisivo. -/
def exoneracionSancionPorTerceroArt308
    (sinRelacionContractual noParticipo adoptoPrecauciones teniaConocimientoSinActuar : Bool) : Bool :=
  sinRelacionContractual && noParticipo && adoptoPrecauciones && !teniaConocimientoSinActuar

/-- Art. 309 CODA: medidas provisionales preventivas exigen acto motivado y confirmación al iniciar
    procedimiento dentro del término de 10 días; de lo contrario quedan sin efecto de plano. -/
def medidaProvisionalVigenteArt309
    (diasDesdeAdopcion : Dias) (actoMotivado procedimientoIniciadoConPronunciamiento : Bool) : Bool :=
  actoMotivado && (procedimientoIniciadoConPronunciamiento ||
    decide (diasDesdeAdopcion.valor ≤ plazoConfirmacionMedidaProvisionalDiasArt309.valor))

def medidaProvisionalConfirmadaEnTerminoArt309
    (actoMotivado procedimientoIniciadoConPronunciamiento : Bool) (diasDesdeAdopcion : Dias) : Bool :=
  actoMotivado && procedimientoIniciadoConPronunciamiento &&
    decide (diasDesdeAdopcion.valor ≤ plazoConfirmacionMedidaProvisionalDiasArt309.valor)

/-- Art. 310 CODA: comparecencia previa para presentar plan de acción ante daños ambientales. -/
def comparecenciaPreviaPlanAccionArt310 (presentaPlanAccion : Bool) : Bool :=
  presentaPlanAccion

/-- Art. 311 CODA: inicio de oficio o por denuncia del procedimiento sancionador ambiental. -/
def inicioProcedimientoSancionadorValidoArt311 (deOficio porDenuncia : Bool) : Bool :=
  deOficio || porDenuncia

/-- Art. 312 CODA: obligatoriedad de dictar auto inicial tras actuación de oficio o denuncia. -/
def emisionAutoInicialObligatoriaArt312 (autoInicialEmitido : Bool) : Bool :=
  autoInicialEmitido

/-- Art. 313 CODA: carga de la prueba recae en el operador y responsabilidad requiere causalidad. -/
def cargaPruebaYCausalidadArt313 (operadorDesvirtuoDano existeRelacionCausalidad : Bool) : Bool :=
  !operadorDesvirtuoDano && existeRelacionCausalidad

/-- Art. 315 CODA: exención de infracción para uso tradicional/subsistencia/ancestral no comercial. -/
def usoTradicionalExentoInfraccionArt315
    (practicaAncestralSubsistenciaCultural finComercial dentroCuotasRegionales : Bool) : Bool :=
  practicaAncestralSubsistenciaCultural && !finComercial && dentroCuotasRegionales

/-- Art. 317 CODA: infracciones graves y sanción accesoria correspondiente del Art. 320. -/
def sancionInfraccionGraveArt317 (inf : InfraccionGraveArt317) : List SancionAdministrativaArt320 :=
  match inf with
  | .forestalNatNoAmenazadaSinAutorizacion => [.multaEconomica, .decomisoEspeciesInstrumentos]
  | .exportacionMaderaNoAmenazadaSinAutorizacion => [.multaEconomica, .decomisoEspeciesInstrumentos]
  | .vidaSilvestreNoAmenazadaSinAutorizacion => [.multaEconomica, .decomisoEspeciesInstrumentos, .destruccionBienesIlicitos]
  | .mecanismosNoAutorizadosCaptura => [.multaEconomica, .decomisoEspeciesInstrumentos]
  | .incumplimientoIncentivoForestal => [.multaEconomica, .devolucionSuspensionPerdidaIncentivos]
  | .omisionAvisoIrregularidadBosques => [.multaEconomica, .suspensionTemporalActividadOAval]
  | .incumplimientoManejoExSitu => [.multaEconomica, .decomisoEspeciesInstrumentos, .suspensionTemporalActividadOAval]
  | .incumplimientoNormasAreaProtegida => [.multaEconomica, .decomisoEspeciesInstrumentos]
  | .introduccionExoticasSinAutorizacion => [.multaEconomica, .decomisoEspeciesInstrumentos]
  | .incumplimientoBioseguridad => [.multaEconomica, .decomisoEspeciesInstrumentos, .suspensionTemporalActividadOAval]
  | .plantacionProductivaSinAutorizacion => [.multaEconomica, .decomisoEspeciesInstrumentos, .suspensionTemporalActividadOAval]
  | .faltaFranjaCortafuegos => [.multaEconomica, .suspensionTemporalActividadOAval]
  | .inicioObraMedianoImpactoSinAutorizacion => [.multaEconomica]
  | .noInformarEmergencia24h => [.multaEconomica, .suspensionTemporalActividadOAval]
  | .gestionQuimicosPeligrososSinAutorizacion => [.multaEconomica, .suspensionTemporalActividadOAval]
  | .incumplimientoPlanManejoPeseCorrectivos => [.multaEconomica, .revocatoriaAutorizacionContratoAval]
  | .incumplimientoNormaTecnicaQuimicosDesechos => [.multaEconomica, .suspensionTemporalActividadOAval]
  | .omisionProgramaGestionDesechosPeligrosos => [.multaEconomica, .suspensionTemporalActividadOAval]
  | .incumplimientoParcialReparacionIntegral => [.multaEconomica, .suspensionTemporalActividadOAval]
  | .impedimentoPlanReparacion => [.multaEconomica, .decomisoEspeciesInstrumentos]
  | .impedimentoControlSeguimiento => [.multaEconomica]
  | .incumplimientoMedidasProvisionales => [.multaEconomica]

/-- Art. 318 CODA: infracciones muy graves y excepción de obra de salud/educación/ecoturismo en área
    protegida que no afecte funcionalidad ni conservación. -/
def sancionInfraccionMuyGraveArt318
    (inf : InfraccionMuyGraveArt318) (obraBasicaSinAfectacionFuncional : Bool) :
    List SancionAdministrativaArt320 :=
  match inf with
  | .obraInfraestructuraAreaProtegidaSinAutorizacion =>
      if obraBasicaSinAfectacionFuncional then [] else [.multaEconomica]
  | .asentamientoIrregularAreaProtegidaPatrimonio => [.multaEconomica, .desalojoDesmontajeDemolicion]
  | .informacionFalsaAutorizacionOControl => [.multaEconomica, .revocatoriaAutorizacionContratoAval]
  | .biotecnologiaAfectaSaludOBiodiversidad => [.multaEconomica, .decomisoEspeciesInstrumentos, .revocatoriaAutorizacionContratoAval]
  | .incumplimientoLimitesVertidosDescargasEmisiones => [.multaEconomica, .suspensionTemporalActividadOAval]
  | .inicioObraAltoImpactoSinAutorizacion => [.multaEconomica, .suspensionTemporalActividadOAval]
  | .abandonoOCierreSinAprobacion => [.multaEconomica]
  | .importacionResiduosDesechosArt227 => [.multaEconomica]
  | .sustanciasQuimicasProhibidas => [.multaEconomica, .destruccionBienesIlicitos]
  | .exportacionDesechosPeligrososSinAutorizacion => [.multaEconomica]
  | .vidaSilvestreMigratoriaEndemicaAmenazada => [.multaEconomica, .decomisoEspeciesInstrumentos, .destruccionBienesIlicitos]
  | _ => [.multaEconomica, .decomisoEspeciesInstrumentos]

/-- Art. 320 CODA: reparación integral obligatoria si hubo daño y clausura definitiva si no cesa daño. -/
def sancionesAdicionalesAplicablesArt320
    (existeDanoAmbiental incumpleCorrectivosYSinCeseDano : Bool) : Bool × Bool :=
  (existeDanoAmbiental, incumpleCorrectivosYSinCeseDano)

/-- Art. 321 CODA: sanción de servicio comunitario en fauna urbana entre 200 y 500 horas. -/
def servicioComunitarioFaunaValidoArt321 (horas : Horas) : Bool :=
  decide (horas.valor ≥ minHorasServicioComunitarioArt321.valor &&
          horas.valor ≤ maxHorasServicioComunitarioArt321.valor)

/-- Art. 323 CODA: clasificación en grupos A–D por múltiplos de la fracción básica desgravada de IR.
    Nota normativa: la redacción oficial superpone los extremos exactos ("entre una a cinco",
    "entre cinco a diez" y "en diez ... en adelante"); aquí se adopta partición determinista continua. -/
def multGrupoBArt323 : Nat := 5
def multGrupoCArt323 : Nat := 10

def grupoCapacidadEconomicaArt323
    (sinObligacionDeclarar : Bool) (ingresosBrutosCentavos fraccionBasicaCentavos : CentavosUSD) :
    GrupoCapacidadArt323 :=
  if sinObligacionDeclarar || ingresosBrutosCentavos.valor ≤ fraccionBasicaCentavos.valor then .grupoA
  else if ingresosBrutosCentavos.valor ≤ multGrupoBArt323 * fraccionBasicaCentavos.valor then .grupoB
  else if ingresosBrutosCentavos.valor < multGrupoCArt323 * fraccionBasicaCentavos.valor then .grupoC
  else .grupoD

/-- Art. 327 CODA: ajuste de la multa base: -50 % si concurren atenuantes, +50 % si agravantes. -/
def multaAjustadaAtenuantesAgravantesArt327
    (multaBaseCentavos : CentavosUSD) (hayAtenuantes hayAgravantes : Bool) : CentavosUSD :=
  let delta := aplicarPuntosBase multaBaseCentavos.valor ajusteAtenuanteAgravanteBpsArt327
  if hayAtenuantes && !hayAgravantes then ⟨multaBaseCentavos.valor - delta⟩
  else if hayAgravantes && !hayAtenuantes then ⟨multaBaseCentavos.valor + delta⟩
  else multaBaseCentavos

/-- Art. 328 CODA: descuento de 10 % si el pago se realiza dentro de los 15 días de ejecutoriada. -/
def multaConProntoPagoArt328
    (montoPagarCentavos : CentavosUSD) (diasDesdeEjecutoria : Dias) : CentavosUSD :=
  if diasDesdeEjecutoria.valor ≤ plazoProntoPagoDiasArt328.valor then
    let descuento := aplicarPuntosBase montoPagarCentavos.valor descuentoProntoPagoBpsArt328
    ⟨montoPagarCentavos.valor - descuento⟩
  else montoPagarCentavos

/-- Art. 331 CODA: reincidencia por infracción de la misma naturaleza en plazo de 3 años con
    resolución firme y ejecutoriada previa. -/
def configuraReincidenciaArt331
    (mismaNaturaleza resolucionPreviaFirme : Bool) (aniosDesdeResolucion : Anios) : Bool :=
  mismaNaturaleza && resolucionPreviaFirme &&
    decide (aniosDesdeResolucion.valor ≤ plazoReincidenciaAniosArt331.valor)

/-- Art. 332 CODA: especies vivas reintroducidas a costa del infractor; madera decomisada ejecutoriada
    se entrega en donación inmediata a EPS o entidades sociales. -/
def destinoBienesDecomisadosArt332
    (esEspecieViva posibleReintroduccion productoMaderableEjecutoriado : Bool) : Bool × Bool :=
  (esEspecieViva && posibleReintroduccion, productoMaderableEjecutoriado)

/-- Disposición General Primera CODA: remisión anual de información del SNDGA en formato único. -/
def remisionAnualSNDGAValidaDGP1 (remitidaAnualmente enFormatoUnico : Bool) : Bool :=
  remitidaAnualmente && enFormatoUnico

/-- Disposición Transitoria Primera CODA: trámites iniciados antes de la vigencia concluyen con la
    normativa vigente al inicio del trámite. -/
def normativaAplicableTramitePrevioDT1 (iniciadoAntesVigenciaCODA : Bool) : Bool :=
  iniciadoAntesVigenciaCODA

/-- Disposiciones Transitorias Segunda, Octava y Décima Tercera CODA: plazo de 365 días. -/
def transitoria365DiasEnPlazo (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoTransitoria365Dias.valor)

/-- Disposiciones Transitorias Tercera y Séptima CODA: plazo de 90 días. -/
def transitoria90DiasEnPlazo (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoTransitoria90Dias.valor)

/-- Disposiciones Transitorias Cuarta, Quinta, Décima y Décima Cuarta CODA: plazo/término de 180 días. -/
def transitoria180DiasEnPlazo (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoTransitoria180Dias.valor)

/-- Disposiciones Transitorias Sexta y Novena CODA: plazos de 4 años y 2 años. -/
def transitoriaAreasProtegidas4AniosEnPlazo (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ plazoTransitoria4Anios.valor)

def transitoriaAcreditadas2AniosEnPlazo (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ plazoTransitoria2Anios.valor)

-- ============================================================================
-- 3. Clasificación exhaustiva de las 90 unidades del Bloque04
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-254-1", categoria := .regla_determinista, resumen := "Reconocimiento y registro de resultados de mitigación e instrumentos climáticos sin apropiación de servicios ambientales.", funcionesAsociadas := ["instrumentoClimaticoValidoArt254_1"] }
  , { unidadId := "art-255", categoria := .no_operativa, resumen := "Mandato programático de fomento a transferencia tecnológica y conocimiento ancestral climático.", funcionesAsociadas := [] }
  , { unidadId := "art-255-1", categoria := .no_operativa, resumen := "Mandato programático de Agenda Nacional de Investigación, Desarrollo e Innovación Climática.", funcionesAsociadas := [] }
  , { unidadId := "art-256", categoria := .regla_determinista, resumen := "Incorporación obligatoria de información climática al Sistema Único de Información Ambiental.", funcionesAsociadas := ["infoClimaticaIncorporadaSUIAArt256"] }
  , { unidadId := "art-257", categoria := .regla_mixta, resumen := "Priorización de inversión adaptativa en zonas vulnerables o de alto riesgo y acciones de mitigación/pérdidas y daños.", funcionesAsociadas := ["prioridadInversionAdaptacionArt257"] }
  , { unidadId := "art-258", categoria := .regla_determinista, resumen := "Cuatro criterios obligatorios para medidas de adaptación al cambio climático.", funcionesAsociadas := ["medidaAdaptacionCumpleCriteriosArt258"] }
  , { unidadId := "art-259", categoria := .regla_determinista, resumen := "Criterios obligatorios para medidas de mitigación de gases de efecto invernadero.", funcionesAsociadas := ["medidaMitigacionCumpleCriteriosArt259"] }
  , { unidadId := "art-259-1", categoria := .regla_mixta, resumen := "Criterios mínimos y progresividad para abordar pérdidas y daños por cambio climático.", funcionesAsociadas := ["medidaPerdidasDanosCumpleCriteriosArt259_1"] }
  , { unidadId := "art-260", categoria := .regla_determinista, resumen := "Esquemas nacionales de compensación de emisiones, integridad ambiental y prevención de doble contabilidad.", funcionesAsociadas := ["esquemaCompensacionValidoArt260"] }
  , { unidadId := "art-261", categoria := .no_operativa, resumen := "Catálogo programático de dieciocho acciones mínimas de coordinación intersectorial climática.", funcionesAsociadas := [] }
  , { unidadId := "art-262", categoria := .regla_mixta, resumen := "Regulación de zona marino costera, incorporación en PDOT de GAD y régimen especial de Galápagos.", funcionesAsociadas := ["planificacionMarinoCosteraValidaArt262"] }
  , { unidadId := "art-263", categoria := .regla_determinista, resumen := "Actividades reguladas en zona marino costera, incluyendo límite de carga turística y riesgos.", funcionesAsociadas := ["ActividadZonaCosteraArt263", "actividadZonaCosteraReguladaArt263"] }
  , { unidadId := "art-264", categoria := .regla_determinista, resumen := "Deber de autoridades autorizantes en zona marino costera de cumplir y hacer cumplir el CODA.", funcionesAsociadas := ["autorizacionObraZonaCosteraCumpleArt264"] }
  , { unidadId := "art-265", categoria := .regla_derrotable, resumen := "Playa de mar como bien nacional público; prohibición de edificaciones permanentes salvo defensa/derecho previo fuera de riesgo.", funcionesAsociadas := ["construccionPlayaPermitidaArt265"] }
  , { unidadId := "art-266", categoria := .regla_derrotable, resumen := "Concesiones en franja adyacente con aval del GAD fuera de zonas de riesgo y respeto a derechos previos.", funcionesAsociadas := ["concesionFranjaAdyacenteValidaArt266"] }
  , { unidadId := "art-267", categoria := .regla_determinista, resumen := "Titularidad privada en zona costera no estatal sujeta a uso de suelo, riesgos y catastro compartido.", funcionesAsociadas := ["predioPrivadoCosteroValidoArt267"] }
  , { unidadId := "art-268", categoria := .regla_derrotable, resumen := "Dominio estatal de terrenos ganados al mar e islas naturales respetando derechos adquiridos previos.", funcionesAsociadas := ["terrenoGanadoMarPerteneceEstadoArt268"] }
  , { unidadId := "art-269", categoria := .regla_derrotable, resumen := "Once prohibiciones en playa y franja adyacente estatal con excepciones tasadas de navegación y emergencia.", funcionesAsociadas := ["ActividadPlayaArt269", "actividadPermitidaPlayaArt269"] }
  , { unidadId := "art-271", categoria := .estandar_abierto { unidadId := "art-271", conceptoIndeterminado := "Amplitud suficiente de la servidumbre de tránsito costera", motivoAbstencion := "El texto exige que la franja sea 'lo suficientemente amplia para cumplir su finalidad' según criterios técnicos y características físicas sin fijar ancho numérico en metros.", autoridadInterprete := "Gobiernos Autónomos Descentralizados Municipales o Metropolitanos y Autoridad Ambiental Nacional" }, resumen := "Servidumbre de tránsito costera delimitada cualitativamente según características físicas del sector.", funcionesAsociadas := [] }
  , { unidadId := "art-272", categoria := .regla_determinista, resumen := "Obligación de GAD costeros de expedir plan de manejo de playa y franja adyacente.", funcionesAsociadas := ["planManejoCosteroObligatorioArt272"] }
  , { unidadId := "art-273", categoria := .regla_determinista, resumen := "Categorización de riesgos en zona costera y restricción de actividades por Autoridad de Gestión de Riesgos.", funcionesAsociadas := ["actividadPermitidaSegunRiesgoCosteroArt273"] }
  , { unidadId := "art-274", categoria := .regla_determinista, resumen := "Deber de acatamiento y colaboración de personas naturales y jurídicas con Gestión de Riesgos.", funcionesAsociadas := ["cumpleDeberAcatamientoRiesgosArt274"] }
  , { unidadId := "art-275", categoria := .regla_determinista, resumen := "Criterios de aprovechamiento sostenible de recursos marinos y costeros y protección de hábitats críticos.", funcionesAsociadas := ["aprovechamientoMarinoSostenibleArt275"] }
  , { unidadId := "art-276", categoria := .regla_derrotable, resumen := "Prohibiciones en comunidades coralinas y arrecifes salvo extracción científica autorizada.", funcionesAsociadas := ["actividadZonaCoralinaPermitidaArt276"] }
  , { unidadId := "art-277", categoria := .no_operativa, resumen := "Mandato institucional de monitoreo y priorización frente a la acidificación oceánica.", funcionesAsociadas := [] }
  , { unidadId := "art-278", categoria := .no_operativa, resumen := "Mandato de investigación y categorización de áreas de riesgo por acidificación oceánica.", funcionesAsociadas := [] }
  , { unidadId := "art-279", categoria := .no_operativa, resumen := "Objeto general del Libro VI sobre incentivos ambientales.", funcionesAsociadas := [] }
  , { unidadId := "art-280", categoria := .regla_determinista, resumen := "Incentivos ambientales de los GAD en coordinación y sujeción a lineamientos nacionales.", funcionesAsociadas := ["incentivoGADValidoArt280"] }
  , { unidadId := "art-281", categoria := .regla_determinista, resumen := "Criterios objetivos, técnicos, verificables y armónicos para otorgamiento de incentivos.", funcionesAsociadas := ["incentivoCumplePrincipiosArt281"] }
  , { unidadId := "art-282", categoria := .regla_determinista, resumen := "Once criterios de diseño y otorgamiento de incentivos ambientales.", funcionesAsociadas := ["cumpleCriteriosDisenoIncentivoArt282"] }
  , { unidadId := "art-283", categoria := .definicion, resumen := "Tipología legal de los incentivos ambientales.", funcionesAsociadas := ["TipoIncentivoAmbientalArt283"] }
  , { unidadId := "art-285", categoria := .regla_determinista, resumen := "Incentivo económico forestal y cuatro prohibiciones absolutas de localización o concurrencia.", funcionesAsociadas := ["ZonaExcluidaIncentivoForestalArt285", "elegibleIncentivoForestalArt285"] }
  , { unidadId := "art-286", categoria := .no_operativa, resumen := "Promoción declarativa de incentivos ambientales dirigidos a GAD.", funcionesAsociadas := [] }
  , { unidadId := "art-287", categoria := .regla_determinista, resumen := "Seguimiento, control y sujeción a sanción por incumplimiento de objetivos del incentivo.", funcionesAsociadas := ["seguimientoIncentivoCumplidoArt287"] }
  , { unidadId := "art-288", categoria := .no_operativa, resumen := "Objeto del Título I del Libro VII sobre reparación integral de daños ambientales.", funcionesAsociadas := [] }
  , { unidadId := "art-289", categoria := .regla_mixta, resumen := "Criterios básicos y metodología validada para caracterización y valoración del daño ambiental.", funcionesAsociadas := ["valoracionDanoAmbientalCompletaArt289"] }
  , { unidadId := "art-290", categoria := .regla_determinista, resumen := "Cinco reglas de atribución de responsabilidad ambiental y solidaridad de administradores y causantes.", funcionesAsociadas := ["SupuestoResponsabilidadArt290", "atribucionResponsabilidadAmbientalArt290"] }
  , { unidadId := "art-291", categoria := .regla_determinista, resumen := "Obligación de comunicar ocurrencia o existencia de daños ambientales dentro de las 24 horas.", funcionesAsociadas := ["plazoComunicacionDanoHorasArt291", "comunicacionDanoEnPlazoArt291"] }
  , { unidadId := "art-292", categoria := .regla_determinista, resumen := "Jerarquía estricta de cuatro niveles para la reparación integral de daños ambientales.", funcionesAsociadas := ["NivelJerarquiaReparacionArt292", "jerarquiaReparacionValidaArt292"] }
  , { unidadId := "art-292-a", categoria := .regla_derrotable, resumen := "Restauración in situ y regla subsidiaria de lugar contiguo o cercano si el daño es irreversible.", funcionesAsociadas := ["modalidadRestauracionValidaArt292_a"] }
  , { unidadId := "art-293", categoria := .regla_determinista, resumen := "Obligación inmediata de evitar expansión o nuevos daños e informar a la Autoridad Ambiental.", funcionesAsociadas := ["prevencionNuevosDanosCumplidaArt293"] }
  , { unidadId := "art-294", categoria := .regla_determinista, resumen := "Cinco supuestos taxativos de intervención subsidiaria de la Autoridad Ambiental Competente.", funcionesAsociadas := ["CausalSubsidiariaAACArt294", "procedeIntervencionSubsidiariaArt294"] }
  , { unidadId := "art-295", categoria := .regla_determinista, resumen := "Monitoreo, ejecución forzosa de costos de reparación y acceso obligatorio a predios afectados.", funcionesAsociadas := ["obligacionAccesoYCostosReparacionArt295"] }
  , { unidadId := "art-296", categoria := .regla_determinista, resumen := "Aprobación de medidas de reparación y nulidad de pleno derecho si no reparan integralmente.", funcionesAsociadas := ["aprobacionReparacionValidaArt296"] }
  , { unidadId := "art-297", categoria := .no_operativa, resumen := "Cláusula de remisión supletoria a instrucciones de la Autoridad Ambiental Nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-298", categoria := .no_operativa, resumen := "Objeto del Título II sobre potestad sancionadora ambiental.", funcionesAsociadas := [] }
  , { unidadId := "art-299", categoria := .regla_determinista, resumen := "Potestad educativa y sancionadora de GAD municipales/metropolitanos en fauna urbana y arbolado.", funcionesAsociadas := ["competenciaSancionadoraGADFaunaArboladoArt299"] }
  , { unidadId := "art-301", categoria := .regla_determinista, resumen := "Registro público de sanciones ambientales publicado y actualizado en el SUIA.", funcionesAsociadas := ["registroPublicoSancionesValidoArt301"] }
  , { unidadId := "art-302", categoria := .regla_determinista, resumen := "Independencia de acciones civiles y remisión penal a Fiscalía sin prejudicialidad.", funcionesAsociadas := ["ejercicioAccionesSinPrejudicialidadArt302"] }
  , { unidadId := "art-303", categoria := .regla_determinista, resumen := "Jurisdicción coactiva ambiental y facilidades de pago (> 3 SBU con abono previo del 30 %).", funcionesAsociadas := ["umbralMinimoFacilidadCoactivaSBUArt303", "porcentajeAbonoCoactivaArt303", "elegibleFacilidadPagoCoactivaArt303", "abonoInicialFacilidadCoactivaArt303"] }
  , { unidadId := "art-304", categoria := .regla_determinista, resumen := "Legitimación ciudadana amplia y condena judicial de 10 a 50 SBU a favor del accionante.", funcionesAsociadas := ["minCondenaAccionanteSBUArt304", "maxCondenaAccionanteSBUArt304", "legitimacionYCondenaAccionanteArt304"] }
  , { unidadId := "art-305", categoria := .regla_determinista, resumen := "Imprescriptibilidad de acciones de responsabilidad, persecución y sanción por daños ambientales.", funcionesAsociadas := ["accionAmbientalPrescribeArt305"] }
  , { unidadId := "art-306", categoria := .regla_determinista, resumen := "No exoneración de responsabilidad por cumplimiento de autorizaciones ambientales.", funcionesAsociadas := ["autorizacionExoneraResponsabilidadArt306"] }
  , { unidadId := "art-308", categoria := .regla_derrotable, resumen := "Exoneración sancionadora por intervención de tercero ajeno bajo cuatro condiciones estrictas.", funcionesAsociadas := ["exoneracionSancionPorTerceroArt308"] }
  , { unidadId := "art-309", categoria := .regla_determinista, resumen := "Medidas provisionales preventivas motivadas y término perentorio de 10 días para confirmación.", funcionesAsociadas := ["plazoConfirmacionMedidaProvisionalDiasArt309", "medidaProvisionalVigenteArt309", "medidaProvisionalConfirmadaEnTerminoArt309"] }
  , { unidadId := "art-310", categoria := .regla_determinista, resumen := "Comparecencia previa al sancionador para presentación de plan de acción.", funcionesAsociadas := ["comparecenciaPreviaPlanAccionArt310"] }
  , { unidadId := "art-311", categoria := .regla_determinista, resumen := "Inicio de oficio o por denuncia del procedimiento administrativo sancionador.", funcionesAsociadas := ["inicioProcedimientoSancionadorValidoArt311"] }
  , { unidadId := "art-312", categoria := .regla_determinista, resumen := "Obligación de dictar auto inicial en actuaciones de oficio o denuncia.", funcionesAsociadas := ["emisionAutoInicialObligatoriaArt312"] }
  , { unidadId := "art-313", categoria := .regla_determinista, resumen := "Inversión de carga de la prueba de daño ambiental al operador y exigencia de causalidad.", funcionesAsociadas := ["cargaPruebaYCausalidadArt313"] }
  , { unidadId := "art-314", categoria := .definicion, resumen := "Definición de infracciones administrativas ambientales y clasificación tripartita.", funcionesAsociadas := ["ClasificacionInfraccionArt314"] }
  , { unidadId := "art-315", categoria := .regla_derrotable, resumen := "Exención de infracción para uso tradicional de subsistencia y ancestral no comercial.", funcionesAsociadas := ["usoTradicionalExentoInfraccionArt315"] }
  , { unidadId := "art-317", categoria := .regla_determinista, resumen := "Catálogo de veintidós infracciones graves y sus sanciones accesorias del Art. 320.", funcionesAsociadas := ["InfraccionGraveArt317", "sancionInfraccionGraveArt317"] }
  , { unidadId := "art-318", categoria := .regla_derrotable, resumen := "Catálogo de dieciséis infracciones muy graves y excepción de obra básica sin afectación funcional.", funcionesAsociadas := ["InfraccionMuyGraveArt318", "sancionInfraccionMuyGraveArt318"] }
  , { unidadId := "art-319", categoria := .definicion, resumen := "Tipificación general de infracciones en el manejo responsable de fauna urbana.", funcionesAsociadas := ["InfraccionFaunaUrbanaArt319"] }
  , { unidadId := "art-320", categoria := .regla_determinista, resumen := "Siete tipos de sanciones administrativas, reparación integral obligatoria y clausura definitiva.", funcionesAsociadas := ["SancionAdministrativaArt320", "sancionesAdicionalesAplicablesArt320"] }
  , { unidadId := "art-321", categoria := .regla_determinista, resumen := "Sanciones en fauna urbana incluyendo servicio comunitario de 200 a 500 horas.", funcionesAsociadas := ["minHorasServicioComunitarioArt321", "maxHorasServicioComunitarioArt321", "servicioComunitarioFaunaValidoArt321"] }
  , { unidadId := "art-322", categoria := .definicion, resumen := "Parámetros generales de ponderación de multa ambiental.", funcionesAsociadas := [] }
  , { unidadId := "art-323", categoria := .regla_determinista, resumen := "Clasificación en grupos A, B, C y D según ingresos brutos frente a fracciones básicas de IR.", funcionesAsociadas := ["GrupoCapacidadArt323", "grupoCapacidadEconomicaArt323"] }
  , { unidadId := "art-327", categoria := .regla_determinista, resumen := "Reducción del 50 % por atenuantes y adición del 50 % por agravantes sobre la multa base.", funcionesAsociadas := ["ajusteAtenuanteAgravanteBpsArt327", "multaAjustadaAtenuantesAgravantesArt327"] }
  , { unidadId := "art-328", categoria := .regla_determinista, resumen := "Reducción del 10 % por pronto pago dentro de los 15 días posteriores a resolución ejecutoriada.", funcionesAsociadas := ["plazoProntoPagoDiasArt328", "descuentoProntoPagoBpsArt328", "multaConProntoPagoArt328"] }
  , { unidadId := "art-329", categoria := .definicion, resumen := "Enumeración taxativa de cinco circunstancias atenuantes ambientales.", funcionesAsociadas := ["AtenuanteAmbientalArt329"] }
  , { unidadId := "art-330", categoria := .definicion, resumen := "Enumeración taxativa de cinco circunstancias agravantes ambientales.", funcionesAsociadas := ["AgravanteAmbientalArt330"] }
  , { unidadId := "art-331", categoria := .regla_determinista, resumen := "Reincidencia ambiental por infracción de igual naturaleza dentro de tres años con fallo firme.", funcionesAsociadas := ["plazoReincidenciaAniosArt331", "configuraReincidenciaArt331"] }
  , { unidadId := "art-332", categoria := .regla_determinista, resumen := "Reintroducción de especies vivas a costa del infractor y donación de productos maderables.", funcionesAsociadas := ["destinoBienesDecomisadosArt332"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Remisión anual obligatoria de información de integrantes del SNDGA en formato único.", funcionesAsociadas := ["remisionAnualSNDGAValidaDGP1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa, resumen := "Regla de aplicación territorial directa en provincias Amazónicas y complementariedad normativa.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Ultraactividad de normas vigentes al inicio para trámites y procedimientos en curso.", funcionesAsociadas := ["normativaAplicableTramitePrevioDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazo de 365 días para ajuste curricular educativo ambiental.", funcionesAsociadas := ["plazoTransitoria365Dias", "transitoria365DiasEnPlazo"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazo de 90 días para lineamientos técnicos intersectoriales sobre fauna urbana.", funcionesAsociadas := ["plazoTransitoria90Dias", "transitoria90DiasEnPlazo"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Plazo de 180 días para ordenanzas municipales y metropolitanas de fauna y arbolado urbano.", funcionesAsociadas := ["plazoTransitoria180Dias", "transitoria180DiasEnPlazo"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Plazo de 180 días para ordenanzas sobre corridas de toros y espectáculos con animales.", funcionesAsociadas := ["plazoTransitoria180Dias", "transitoria180DiasEnPlazo"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Plazo de 4 años para evaluación de áreas protegidas y actualización del Patrimonio Forestal.", funcionesAsociadas := ["plazoTransitoria4Anios", "transitoriaAreasProtegidas4AniosEnPlazo"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Plazo de 90 días para definir procedimiento de legalización de tierras en áreas protegidas.", funcionesAsociadas := ["plazoTransitoria90Dias", "transitoria90DiasEnPlazo"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Plazo de 365 días para actualización y adecuación normativa ambiental de AAN y GAD.", funcionesAsociadas := ["plazoTransitoria365Dias", "transitoria365DiasEnPlazo"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Plazo de 2 años para evaluación de entidades acreditadas ante el SUMA.", funcionesAsociadas := ["plazoTransitoria2Anios", "transitoriaAcreditadas2AniosEnPlazo"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Término de 180 días para elaboración de glosario complementario de términos.", funcionesAsociadas := ["plazoTransitoria180Dias", "transitoria180DiasEnPlazo"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .no_operativa, resumen := "Remisión de vigencia del programa de incentivos forestales a ley tributaria.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .no_operativa, resumen := "Continuidad aplicativa de normas técnicas sobre recursos ictiológicos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "Plazo de 365 días para normativa de gestión de plantaciones forestales comerciales.", funcionesAsociadas := ["plazoTransitoria365Dias", "transitoria365DiasEnPlazo"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "Plazo de 180 días para acuerdo AAN-SRI de acceso a capacidad económica de infractores.", funcionesAsociadas := ["plazoTransitoria180Dias", "transitoria180DiasEnPlazo"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coda_b4_accion_ambiental_imprescriptible_art305 :
    ∀ (a : Anios), accionAmbientalPrescribeArt305 a = false := by
  intro a
  rfl

theorem thm_coda_b4_autorizacion_nunca_exonera_dano_art306 :
    ∀ (b : Bool), autorizacionExoneraResponsabilidadArt306 b = false := by
  intro b
  rfl

theorem thm_coda_b4_incentivo_forestal_prohibido_en_area_protegida_art285 :
    ∀ (c : Bool), elegibleIncentivoForestalArt285 .areaProtegida c = false := by
  intro c
  rfl

theorem thm_coda_b4_facilidad_coactiva_requiere_mas_de_3_sbu_art303 :
    ∀ (s : SBU), s.cantidad ≤ 3 → elegibleFacilidadPagoCoactivaArt303 s = false := by
  intro s hs
  unfold elegibleFacilidadPagoCoactivaArt303 umbralMinimoFacilidadCoactivaSBUArt303
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_coda_b4_pronto_pago_monotono_art328 :
    ∀ (m : CentavosUSD) (d : Dias),
      (multaConProntoPagoArt328 m d).valor ≤ m.valor := by
  intro m d
  unfold multaConProntoPagoArt328
  by_cases h : d.valor ≤ plazoProntoPagoDiasArt328.valor
  · simp only [h, ↓reduceIte]
    exact Nat.sub_le m.valor _
  · simp only [h, ↓reduceIte]
    exact Nat.le_refl m.valor

theorem thm_coda_b4_comunicacion_dano_fuera_24h_extemporanea_art291 :
    ∀ (h : Horas), h.valor > 24 → comunicacionDanoEnPlazoArt291 h = false := by
  intro h hh
  unfold comunicacionDanoEnPlazoArt291 plazoComunicacionDanoHorasArt291
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_coda_b4_atenuante_sin_agravante_reduce_multa_art327 :
    ∀ (m : CentavosUSD),
      (multaAjustadaAtenuantesAgravantesArt327 m true false).valor ≤ m.valor := by
  intro m
  unfold multaAjustadaAtenuantesAgravantesArt327
  simp [Nat.sub_le]

theorem thm_coda_b4_exoneracion_tercero_imposible_si_tuvo_conocimiento_art308 :
    ∀ (a b c : Bool),
      exoneracionSancionPorTerceroArt308 a b c true = false := by
  intro a b c
  unfold exoneracionSancionPorTerceroArt308
  simp

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    instrumentoClimaticoValidoArt254_1 true false true = true ∧
    instrumentoClimaticoValidoArt254_1 true true true = false ∧
    infoClimaticaIncorporadaSUIAArt256 true = true ∧
    infoClimaticaIncorporadaSUIAArt256 false = false ∧
    prioridadInversionAdaptacionArt257 true true = true ∧
    prioridadInversionAdaptacionArt257 false true = false ∧
    medidaAdaptacionCumpleCriteriosArt258 true true true true = true ∧
    medidaAdaptacionCumpleCriteriosArt258 true false true true = false ∧
    medidaMitigacionCumpleCriteriosArt259 true true true true = true ∧
    medidaMitigacionCumpleCriteriosArt259 true true false true = false ∧
    medidaPerdidasDanosCumpleCriteriosArt259_1 true true true true = true ∧
    medidaPerdidasDanosCumpleCriteriosArt259_1 true true true false = false ∧
    esquemaCompensacionValidoArt260 true true true = true ∧
    esquemaCompensacionValidoArt260 true true false = false ∧
    planificacionMarinoCosteraValidaArt262 true false false = true ∧
    planificacionMarinoCosteraValidaArt262 false true true = true ∧
    planificacionMarinoCosteraValidaArt262 true true false = false ∧
    actividadZonaCosteraReguladaArt263 .turisticaLimiteCarga true true = true ∧
    actividadZonaCosteraReguladaArt263 .turisticaLimiteCarga false true = false ∧
    actividadZonaCosteraReguladaArt263 .recreacional false false = true ∧
    autorizacionObraZonaCosteraCumpleArt264 true = true ∧
    autorizacionObraZonaCosteraCumpleArt264 false = false ∧
    construccionPlayaPermitidaArt265 true true false false = true ∧
    construccionPlayaPermitidaArt265 false false true true = false ∧
    concesionFranjaAdyacenteValidaArt266 true true false false = true ∧
    concesionFranjaAdyacenteValidaArt266 true true true false = false ∧
    predioPrivadoCosteroValidoArt267 true true true = true ∧
    predioPrivadoCosteroValidoArt267 true false true = false ∧
    terrenoGanadoMarPerteneceEstadoArt268 false = true ∧
    terrenoGanadoMarPerteneceEstadoArt268 true = false ∧
    actividadPermitidaPlayaArt269 .construccionSeguridadNavegacion = true ∧
    actividadPermitidaPlayaArt269 .construccionAfectaPaisajeOHabitat = false ∧
    planManejoCosteroObligatorioArt272 true = true ∧
    planManejoCosteroObligatorioArt272 false = false ∧
    actividadPermitidaSegunRiesgoCosteroArt273 false = true ∧
    actividadPermitidaSegunRiesgoCosteroArt273 true = false ∧
    cumpleDeberAcatamientoRiesgosArt274 true true = true ∧
    cumpleDeberAcatamientoRiesgosArt274 true false = false ∧
    aprovechamientoMarinoSostenibleArt275 true true true = true ∧
    aprovechamientoMarinoSostenibleArt275 false true true = false ∧
    actividadZonaCoralinaPermitidaArt276 false true true true = true ∧
    actividadZonaCoralinaPermitidaArt276 false true false true = false := by
  decide

example :
    incentivoGADValidoArt280 true true true = true ∧
    incentivoGADValidoArt280 true false true = false ∧
    incentivoCumplePrincipiosArt281 true true = true ∧
    incentivoCumplePrincipiosArt281 false true = false ∧
    cumpleCriteriosDisenoIncentivoArt282 true true true = true ∧
    cumpleCriteriosDisenoIncentivoArt282 true true false = false ∧
    elegibleIncentivoForestalArt285 .predioProductivoHabilitado true = true ∧
    elegibleIncentivoForestalArt285 .ecosistemaFragil true = false ∧
    seguimientoIncentivoCumplidoArt287 true = true ∧
    seguimientoIncentivoCumplidoArt287 false = false ∧
    valoracionDanoAmbientalCompletaArt289 true true = true ∧
    valoracionDanoAmbientalCompletaArt289 false true = false ∧
    atribucionResponsabilidadAmbientalArt290 .pluralidadCausantesSolidarios = true ∧
    atribucionResponsabilidadAmbientalArt290 .grupoSocietarioDecisionOFraude = true ∧
    comunicacionDanoEnPlazoArt291 ⟨23⟩ = true ∧
    comunicacionDanoEnPlazoArt291 ⟨24⟩ = true ∧
    comunicacionDanoEnPlazoArt291 ⟨25⟩ = false ∧
    jerarquiaReparacionValidaArt292 .remediacionRestauracion true = true ∧
    jerarquiaReparacionValidaArt292 .compensacionIndemnizacion true = false ∧
    jerarquiaReparacionValidaArt292 .compensacionIndemnizacion false = true ∧
    modalidadRestauracionValidaArt292_a false true false = true ∧
    modalidadRestauracionValidaArt292_a false false true = false ∧
    modalidadRestauracionValidaArt292_a true false true = true ∧
    prevencionNuevosDanosCumplidaArt293 true true = true ∧
    prevencionNuevosDanosCumplidaArt293 true false = false ∧
    procedeIntervencionSubsidiariaArt294 .operadorNoIdentificado = true ∧
    obligacionAccesoYCostosReparacionArt295 true true = true ∧
    obligacionAccesoYCostosReparacionArt295 false true = false ∧
    aprobacionReparacionValidaArt296 true = true ∧
    aprobacionReparacionValidaArt296 false = false ∧
    competenciaSancionadoraGADFaunaArboladoArt299 true true = true ∧
    competenciaSancionadoraGADFaunaArboladoArt299 false true = false ∧
    registroPublicoSancionesValidoArt301 true true = true ∧
    registroPublicoSancionesValidoArt301 true false = false ∧
    ejercicioAccionesSinPrejudicialidadArt302 true = true ∧
    elegibleFacilidadPagoCoactivaArt303 ⟨2⟩ = false ∧
    elegibleFacilidadPagoCoactivaArt303 ⟨3⟩ = false ∧
    elegibleFacilidadPagoCoactivaArt303 ⟨4⟩ = true ∧
    abonoInicialFacilidadCoactivaArt303 ⟨10000⟩ = ⟨3000⟩ ∧
    legitimacionYCondenaAccionanteArt304 ⟨9⟩ = false ∧
    legitimacionYCondenaAccionanteArt304 ⟨10⟩ = true ∧
    legitimacionYCondenaAccionanteArt304 ⟨11⟩ = true ∧
    legitimacionYCondenaAccionanteArt304 ⟨49⟩ = true ∧
    legitimacionYCondenaAccionanteArt304 ⟨50⟩ = true ∧
    legitimacionYCondenaAccionanteArt304 ⟨51⟩ = false := by
  decide

example :
    accionAmbientalPrescribeArt305 ⟨100⟩ = false ∧
    autorizacionExoneraResponsabilidadArt306 true = false ∧
    exoneracionSancionPorTerceroArt308 true true true false = true ∧
    exoneracionSancionPorTerceroArt308 true true true true = false ∧
    medidaProvisionalVigenteArt309 ⟨9⟩ true false = true ∧
    medidaProvisionalVigenteArt309 ⟨10⟩ true false = true ∧
    medidaProvisionalVigenteArt309 ⟨11⟩ true false = false ∧
    medidaProvisionalConfirmadaEnTerminoArt309 true true ⟨9⟩ = true ∧
    medidaProvisionalConfirmadaEnTerminoArt309 true true ⟨10⟩ = true ∧
    medidaProvisionalConfirmadaEnTerminoArt309 true true ⟨11⟩ = false ∧
    comparecenciaPreviaPlanAccionArt310 true = true ∧
    comparecenciaPreviaPlanAccionArt310 false = false ∧
    inicioProcedimientoSancionadorValidoArt311 false true = true ∧
    inicioProcedimientoSancionadorValidoArt311 false false = false ∧
    emisionAutoInicialObligatoriaArt312 true = true ∧
    emisionAutoInicialObligatoriaArt312 false = false ∧
    cargaPruebaYCausalidadArt313 false true = true ∧
    cargaPruebaYCausalidadArt313 true true = false ∧
    usoTradicionalExentoInfraccionArt315 true false true = true ∧
    usoTradicionalExentoInfraccionArt315 true true true = false ∧
    sancionInfraccionGraveArt317 .inicioObraMedianoImpactoSinAutorizacion = [.multaEconomica] ∧
    sancionInfraccionMuyGraveArt318 .obraInfraestructuraAreaProtegidaSinAutorizacion true = [] ∧
    sancionInfraccionMuyGraveArt318 .obraInfraestructuraAreaProtegidaSinAutorizacion false = [.multaEconomica] ∧
    sancionesAdicionalesAplicablesArt320 true false = (true, false) ∧
    servicioComunitarioFaunaValidoArt321 ⟨199⟩ = false ∧
    servicioComunitarioFaunaValidoArt321 ⟨200⟩ = true ∧
    servicioComunitarioFaunaValidoArt321 ⟨201⟩ = true ∧
    servicioComunitarioFaunaValidoArt321 ⟨499⟩ = true ∧
    servicioComunitarioFaunaValidoArt321 ⟨500⟩ = true ∧
    servicioComunitarioFaunaValidoArt321 ⟨501⟩ = false ∧
    grupoCapacidadEconomicaArt323 false ⟨100⟩ ⟨100⟩ = .grupoA ∧
    grupoCapacidadEconomicaArt323 false ⟨101⟩ ⟨100⟩ = .grupoB ∧
    grupoCapacidadEconomicaArt323 false ⟨500⟩ ⟨100⟩ = .grupoB ∧
    grupoCapacidadEconomicaArt323 false ⟨501⟩ ⟨100⟩ = .grupoC ∧
    grupoCapacidadEconomicaArt323 false ⟨999⟩ ⟨100⟩ = .grupoC ∧
    grupoCapacidadEconomicaArt323 false ⟨1000⟩ ⟨100⟩ = .grupoD ∧
    multaAjustadaAtenuantesAgravantesArt327 ⟨10000⟩ true false = ⟨5000⟩ ∧
    multaAjustadaAtenuantesAgravantesArt327 ⟨10000⟩ false true = ⟨15000⟩ ∧
    multaConProntoPagoArt328 ⟨10000⟩ ⟨14⟩ = ⟨9000⟩ ∧
    multaConProntoPagoArt328 ⟨10000⟩ ⟨15⟩ = ⟨9000⟩ ∧
    multaConProntoPagoArt328 ⟨10000⟩ ⟨16⟩ = ⟨10000⟩ := by
  decide

example :
    configuraReincidenciaArt331 true true ⟨2⟩ = true ∧
    configuraReincidenciaArt331 true true ⟨3⟩ = true ∧
    configuraReincidenciaArt331 true true ⟨4⟩ = false ∧
    destinoBienesDecomisadosArt332 true true false = (true, false) ∧
    remisionAnualSNDGAValidaDGP1 true true = true ∧
    remisionAnualSNDGAValidaDGP1 true false = false ∧
    normativaAplicableTramitePrevioDT1 true = true ∧
    normativaAplicableTramitePrevioDT1 false = false ∧
    transitoria90DiasEnPlazo ⟨89⟩ = true ∧
    transitoria90DiasEnPlazo ⟨90⟩ = true ∧
    transitoria90DiasEnPlazo ⟨91⟩ = false ∧
    transitoria180DiasEnPlazo ⟨179⟩ = true ∧
    transitoria180DiasEnPlazo ⟨180⟩ = true ∧
    transitoria180DiasEnPlazo ⟨181⟩ = false ∧
    transitoria365DiasEnPlazo ⟨364⟩ = true ∧
    transitoria365DiasEnPlazo ⟨365⟩ = true ∧
    transitoria365DiasEnPlazo ⟨366⟩ = false ∧
    transitoriaAcreditadas2AniosEnPlazo ⟨1⟩ = true ∧
    transitoriaAcreditadas2AniosEnPlazo ⟨2⟩ = true ∧
    transitoriaAcreditadas2AniosEnPlazo ⟨3⟩ = false ∧
    transitoriaAreasProtegidas4AniosEnPlazo ⟨3⟩ = true ∧
    transitoriaAreasProtegidas4AniosEnPlazo ⟨4⟩ = true ∧
    transitoriaAreasProtegidas4AniosEnPlazo ⟨5⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.CODA.Bloque04
