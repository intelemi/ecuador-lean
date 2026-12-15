import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_CooperacionEntreElEstadoEcuatorianoY

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Cooperación entre el Estado Ecuatoriano y la Corte Penal Internacional**
(R.O. 559, Tercer Suplemento, 16-05-2024; 39/39 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Nota de auditoría normativa:
  1. Art. 14 inc. 2 establece `48 horas` para la audiencia de legalización de la detención
     provisional, mientras el Art. 11 inc. 2 fija `24 horas` para la audiencia de legalización
     de detención y entrega (y el Art. 77.1 CRE exige poner a órdenes de autoridad judicial
     dentro de 24 horas).
  2. Art. 11 lit. c) contiene errata sintáctica ("artículo del 58 Estatuto de Roma").
  3. Disposición General Primera usa "bianualmente" sin precisar semestralidad vs bienalidad.
-/

namespace LeyesEc.Fase7B.NivelB.LO_CooperacionEntreElEstadoEcuatorianoY

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (39/39 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 39
  , fechaVigenciaDesde := 20240516
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-7"
  , "art-8"
  , "art-9"
  , "art-10"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-18"
  , "art-19"
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-24"
  , "art-25"
  , "art-26"
  , "art-27"
  , "art-28"
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoAsistenciaArt2 where
  | entregaPersonas
  | solicitudConcurrente
  | detencionYEntrega
  | detencionProvisional
  | identificacionYBusqueda
  | practicaPruebas
  | interrogatorio
  | notificacionDocumentos
  | comparecenciaVoluntaria
  | trasladoProvisional
  | inspeccionExhumacion
  | allanamientoYDecomiso
  | transmisionRegistros
  | proteccionVictimasTestigos
  | inmovilizacionEIncautacionBienes
  | otraAsistenciaNoProhibida
  deriving DecidableEq, Repr, BEq

inductive NaturalezaTransferenciaArt4 where
  | entregaACortePenalInternacional
  | extradicionAOtroEstado
  deriving DecidableEq, Repr, BEq

inductive PrincipioCooperacionArt5 where
  | cooperacion
  | complementariedad
  | confidencialidad
  | debidaDiligencia
  | cosaJuzgada
  | obligatoriedad
  | proteccion
  deriving DecidableEq, Repr, BEq

inductive AutoridadNacionalArt6 where
  | mremh
  | fiscaliaGeneralEstado
  | corteNacionalJusticia
  | consejoSeguridadPublicaEstado
  | policiaNacional
  | enteRectorDerechosHumanos
  | otraEntidadPublica
  deriving DecidableEq, Repr, BEq

inductive MateriaCompetenciaArt6 where
  | enlaceYPoliticaExterior
  | investigacionPenalCPI
  | asistenciaJudicialYResolucionEntrega
  | consultaSeguridadNacional
  | ejecucionDetencion
  | amicusCuriaeDerechosHumanos
  deriving DecidableEq, Repr, BEq

structure SolicitudDetencionEntregaArt9 where
  viaDiplomatica : Bool
  enCastellano : Bool
  constanciaEscrita : Bool
  identificacionYParadero : Bool
  copiaOrdenDetencion : Bool
  documentosNecesarios : Bool
  requisitosMasExigentesQueExtradicion : Bool
  deriving DecidableEq, Repr, BEq

structure DocumentosCondenadoArt10 where
  copiaOrdenDetencion : Bool
  copiaSentenciaCondenatoria : Bool
  datosIdentidad : Bool
  estuvoCumpliendoPrision : Bool
  documentacionParteCumplidaYRestante : Bool
  deriving DecidableEq, Repr, BEq

inductive EstadoDetencionArt11 where
  | libertadInmediataPorVicios
  | libertadPorVencimientoPlazo
  | medidasAlternativas
  | detencionVigente
  deriving DecidableEq, Repr, BEq

structure SolicitudDetencionProvisionalArt13 where
  viaDiplomatica : Bool
  constanciaEscrita : Bool
  identificacionYParadero : Bool
  exposicionConcisaCrimenesYHechos : Bool
  declaracionOrdenOCondenaFinal : Bool
  declaracionPresentaraSolicitudEntrega : Bool
  deriving DecidableEq, Repr, BEq

structure GarantiasDetenidoArt16 where
  informadoEnIdiomaOInterprete : Bool
  informadasRazonesDetencion : Bool
  informadosDerechosArts55Y67ER : Bool
  derechoAbogadoODefensorPublico : Bool
  constanciaEnActa : Bool
  deriving DecidableEq, Repr, BEq

structure SolicitudTransitoArt18 where
  viaDiplomatica : Bool
  pedidoMotivadoCPI : Bool
  identificacionPersona : Bool
  exposicionHechosYTipificacion : Bool
  ordenDetencionYEntrega : Bool
  deriving DecidableEq, Repr, BEq

structure OrdenComparecenciaArt19 where
  viaDiplomatica : Bool
  enCastellano : Bool
  constanciaEscrita : Bool
  nombreEIdentificacion : Bool
  fechaComparecencia : Bool
  referenciaExpresaCrimenCPI : Bool
  descripcionConcisaHechos : Bool
  deriving DecidableEq, Repr, BEq

inductive MedidaAseguramientoArt19 where
  | citacionYMedidaNoPrivativa
  | medidaPrivativaLibertad
  deriving DecidableEq, Repr, BEq

inductive EstadoSolicitudConcurrenteArt23 where
  | prioridadCPI
  | tramiteExtradicionSuspendidoHastaAdmisibilidadCPI
  | procedeExtradicionPonderada
  deriving DecidableEq, Repr, BEq

structure SupuestoConcurrenciaArt23 where
  estadoRequirenteEsParteER : Bool
  cpiDeclaroAdmisibleArts18Y19 : Bool
  cpiDecidioTrasNotificacion : Bool
  ecuadorObligadoPorTratadoPrevio : Bool
  cpiNoHaAdmitidoCausa : Bool
  cpiResolvioInadmisibilidad : Bool
  deriving DecidableEq, Repr, BEq

structure SolicitudProteccionArt26 where
  viaDiplomatica : Bool
  enCastellano : Bool
  constanciaEscrita : Bool
  identificacionVictimaOTestigo : Bool
  referenciaExpresaCrimenCPI : Bool
  descripcionRiesgoVidaIntegridadLibertad : Bool
  deriving DecidableEq, Repr, BEq

inductive CausalDificultadArt30 where
  | ninguna
  | informacionInsuficiente
  | personaNoLocalizadaONoIndicada
  | conflictoTratadoPreexistente
  | otroObstaculoCumplimiento
  deriving DecidableEq, Repr, BEq

inductive CategoriaGastoArt31 where
  | gastoOrdinarioLocal
  | viajeSeguridadTestigosPeritosOTrasladoDetenidos
  | traduccionInterpretacionTranscipcion
  | viajeDietasMagistradosFiscalFuncionariosCPI
  | costoInformesDictamenesPericiales
  | transportePersonaEntregada
  | gastoExtraordinarioPreviaConsulta
  deriving DecidableEq, Repr, BEq

inductive ResponsableGastoArt31 where
  | estadoEcuatoriano
  | cortePenalInternacional
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt27SeguridadNacional : FormalisationBoundary :=
  { unidadId := "art-27"
  , conceptoIndeterminado :=
      "Documentos o divulgación de pruebas que afecten la seguridad nacional"
  , motivoAbstencion :=
      "La calificación sustantiva de afectación a la seguridad nacional exige ponderación político-estratégica motivada del Consejo de Seguridad Pública y del Estado caso por caso."
  , autoridadInterprete :=
      "Consejo de Seguridad Pública y del Estado (COSEPE)"
  }

def fronteraArt35MotivosFundados : FormalisationBoundary :=
  { unidadId := "art-35"
  , conceptoIndeterminado :=
      "Motivos fundados para considerar que el solicitante de asilo o refugio ha cometido un crimen del Estatuto de Roma"
  , motivoAbstencion :=
      "El umbral probatorio indiciario de motivos fundados requiere valoración casuística administrativa/jurisdiccional de la evidencia disponible."
  , autoridadInterprete :=
      "Autoridad rectora de movilidad humana / relaciones exteriores"
  }

-- ============================================================================
-- 4. Constantes de plazos y funciones ejecutables por unidad normativa
-- ============================================================================

-- Constantes de plazos legales (todas cableadas a funciones ejecutables)
def plazoMremhEnvioHoras : Horas := ⟨72⟩
def plazoCnjOficioPoliciaHoras : Horas := ⟨48⟩
def plazoAudienciaDetencionEntregaHoras : Horas := ⟨24⟩
def plazoMaximoDetencionDias : Dias := ⟨60⟩
def plazoEscritoResolucionHoras : Horas := ⟨72⟩
def plazoApelacionEntregaHoras : Horas := ⟨72⟩
def plazoResolucionApelacionDias : Dias := ⟨10⟩
def plazoAudienciaDetencionProvisionalHoras : Horas := ⟨48⟩
def plazoAudienciaResolucionEntregaArt15Horas : Horas := ⟨72⟩
def plazoEjecucionEntregaDias : Dias := ⟨30⟩
def plazoCnjOrdenTransitoHoras : Horas := ⟨24⟩
def plazoMaximoDetencionTransitoHoras : Horas := ⟨96⟩
def plazoAutorizacionTrasladoHoras : Horas := ⟨48⟩
def plazoNotificacionTestigosHoras : Horas := ⟨48⟩
def plazoPronunciamientoCosepeHoras : Horas := ⟨48⟩
def plazoNormativaInternaDTU : Dias := ⟨90⟩

-- Art. 2
def esAsistenciaContempladaArt2 (t : TipoAsistenciaArt2) : Bool :=
  match t with
  | .otraAsistenciaNoProhibida => true
  | _ => true

-- Art. 3
def aplicaLeyEnTerritorioArt3 (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional

-- Art. 4
def esEntregaCPIArt4 (n : NaturalezaTransferenciaArt4) : Bool :=
  match n with
  | .entregaACortePenalInternacional => true
  | .extradicionAOtroEstado => false

-- Art. 5
def puedeDivulgarSolicitudArt5 (necesarioParaTramite : Bool) : Bool :=
  necesarioParaTramite

def procedeCosaJuzgadaArt5
    (yaCondenadoOAbsueltoPorMismaConducta : Bool)
    (excepcionArt20Num3YArt17Num2ER : Bool) : Bool :=
  yaCondenadoOAbsueltoPorMismaConducta && !excepcionArt20Num3YArt17Num2ER

def puedeDenegarPorVacioInternoArt5 (_faltaProcedimientoInterno : Bool) : Bool :=
  false

def principioReconocidoArt5 (p : PrincipioCooperacionArt5) : Bool :=
  match p with
  | .cooperacion => true
  | .complementariedad => true
  | .confidencialidad => true
  | .debidaDiligencia => true
  | .cosaJuzgada => true
  | .obligatoriedad => true
  | .proteccion => true

-- Art. 6 y Art. 7
def organoEnlaceUnicoArt6 (a : AutoridadNacionalArt6) : Bool :=
  match a with
  | .mremh => true
  | _ => false

def autoridadCompetentePorMateriaArt6 (m : MateriaCompetenciaArt6) : AutoridadNacionalArt6 :=
  match m with
  | .enlaceYPoliticaExterior => .mremh
  | .investigacionPenalCPI => .fiscaliaGeneralEstado
  | .asistenciaJudicialYResolucionEntrega => .corteNacionalJusticia
  | .consultaSeguridadNacional => .consejoSeguridadPublicaEstado
  | .ejecucionDetencion => .policiaNacional
  | .amicusCuriaeDerechosHumanos => .enteRectorDerechosHumanos

def deberPlenaCooperacionArt7 (crimenCompetenciaCPI : Bool) : Bool :=
  crimenCompetenciaCPI

-- Art. 8
def solicitudActivaValidaArt8
    (origenCNJoFGE : Bool) (viaDiplomaticaMREMH : Bool) (conductaCrimenCPIoNacional : Bool) : Bool :=
  origenCNJoFGE && viaDiplomaticaMREMH && conductaCrimenCPIoNacional

-- Art. 9
def solicitudDetencionEntregaValidaArt9 (s : SolicitudDetencionEntregaArt9) : Bool :=
  s.viaDiplomatica && s.enCastellano && s.constanciaEscrita &&
  s.identificacionYParadero && s.copiaOrdenDetencion && s.documentosNecesarios &&
  !s.requisitosMasExigentesQueExtradicion

-- Art. 10
def documentosCondenadoCompletosArt10 (d : DocumentosCondenadoArt10) : Bool :=
  d.copiaOrdenDetencion && d.copiaSentenciaCondenatoria && d.datosIdentidad &&
  (!d.estuvoCumpliendoPrision || d.documentacionParteCumplidaYRestante)

-- Art. 11
def mremhEnvioEnPlazoHoras (h : Horas) : Bool :=
  decide (h.valor ≤ plazoMremhEnvioHoras.valor)

def cnjOficioPoliciaEnPlazo (h : Horas) : Bool :=
  decide (h.valor ≤ plazoCnjOficioPoliciaHoras.valor)

def audienciaDetencionEntregaEnPlazoArt11 (h : Horas) : Bool :=
  decide (h.valor ≤ plazoAudienciaDetencionEntregaHoras.valor)

def detencionEntregaDentroMaximoArt11 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoMaximoDetencionDias.valor)

def resolucionEscritaEnPlazoArt11 (h : Horas) : Bool :=
  decide (h.valor ≤ plazoEscritoResolucionHoras.valor)

def apelacionEntregaEnTerminoArt11 (h : Horas) : Bool :=
  decide (h.valor ≤ plazoApelacionEntregaHoras.valor)

def resolucionApelacionEnTerminoArt11 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoResolucionApelacionDias.valor)

def evaluarDetencionEntregaArt11
    (viciosDetencion : Bool)
    (diasDetenido : Dias)
    (procedenMedidasAlternativas : Bool) : EstadoDetencionArt11 :=
  if viciosDetencion then .libertadInmediataPorVicios
  else if diasDetenido.valor > plazoMaximoDetencionDias.valor then .libertadPorVencimientoPlazo
  else if procedenMedidasAlternativas then .medidasAlternativas
  else .detencionVigente

-- Art. 12 y Art. 13
def procedeTramiteUrgenciaArt12 (casoUrgencia : Bool) (viaDiplomaticaMREMH : Bool) : Bool :=
  casoUrgencia && viaDiplomaticaMREMH

def solicitudProvisionalValidaArt13 (s : SolicitudDetencionProvisionalArt13) : Bool :=
  s.viaDiplomatica && s.constanciaEscrita && s.identificacionYParadero &&
  s.exposicionConcisaCrimenesYHechos && s.declaracionOrdenOCondenaFinal &&
  s.declaracionPresentaraSolicitudEntrega

-- Art. 14
def audienciaDetencionProvisionalEnPlazoArt14 (h : Horas) : Bool :=
  decide (h.valor ≤ plazoAudienciaDetencionProvisionalHoras.valor)

def evaluarDetencionProvisionalArt14
    (viciosDetencion : Bool)
    (diasDetenido : Dias)
    (solicitudEntregaRecibidaEnPlazoRPP : Bool)
    (procedenMedidasAlternativas : Bool) : EstadoDetencionArt11 :=
  if viciosDetencion then .libertadInmediataPorVicios
  else if !solicitudEntregaRecibidaEnPlazoRPP || diasDetenido.valor > plazoMaximoDetencionDias.valor then
    .libertadPorVencimientoPlazo
  else if procedenMedidasAlternativas then .medidasAlternativas
  else .detencionVigente

-- Art. 15
def audienciaResolucionEntregaArt15EnTermino (hMremh hCnj : Horas) : Bool :=
  mremhEnvioEnPlazoHoras hMremh &&
  decide (hCnj.valor ≤ plazoAudienciaResolucionEntregaArt15Horas.valor)

-- Art. 16
def garantiasDetenidoCumplidasArt16 (g : GarantiasDetenidoArt16) : Bool :=
  g.informadoEnIdiomaOInterprete && g.informadasRazonesDetencion &&
  g.informadosDerechosArts55Y67ER && g.derechoAbogadoODefensorPublico &&
  g.constanciaEnActa

-- Art. 17
def ejecucionEntregaEnTerminoArt17 (diasDesdeDecisionDefinitiva : Dias) : Bool :=
  decide (diasDesdeDecisionDefinitiva.valor ≤ plazoEjecucionEntregaDias.valor)

def procedeLibertadPorRetrasoEntregaArt17
    (diasDesdeDecisionDefinitiva : Dias)
    (causaJustificadaEnProvidencia : Bool) : Bool :=
  decide (diasDesdeDecisionDefinitiva.valor > plazoEjecucionEntregaDias.valor) &&
  !causaJustificadaEnProvidencia

-- Art. 18
def solicitudTransitoValidaArt18 (s : SolicitudTransitoArt18) : Bool :=
  s.viaDiplomatica && s.pedidoMotivadoCPI && s.identificacionPersona &&
  s.exposicionHechosYTipificacion && s.ordenDetencionYEntrega

def transitoEnPlazoArt18 (hMremh hOrdenCnj hDuracionTransito : Horas) : Bool :=
  mremhEnvioEnPlazoHoras hMremh &&
  decide (hOrdenCnj.valor ≤ plazoCnjOrdenTransitoHoras.valor) &&
  decide (hDuracionTransito.valor ≤ plazoMaximoDetencionTransitoHoras.valor)

-- Art. 19
def ordenComparecenciaValidaArt19 (o : OrdenComparecenciaArt19) : Bool :=
  o.viaDiplomatica && o.enCastellano && o.constanciaEscrita &&
  o.nombreEIdentificacion && o.fechaComparecencia &&
  o.referenciaExpresaCrimenCPI && o.descripcionConcisaHechos

def medidaComparecenciaAdmisibleArt19 (m : MedidaAseguramientoArt19) : Bool :=
  match m with
  | .citacionYMedidaNoPrivativa => true
  | .medidaPrivativaLibertad => false

-- Art. 20
def debeLiberarsePorAterrizajeImprevistoArt20
    (horasDesdeAterrizaje : Horas) (solicitudTransitoRecibida : Bool) : Bool :=
  decide (horasDesdeAterrizaje.valor ≥ plazoMaximoDetencionTransitoHoras.valor) ||
  (!solicitudTransitoRecibida && decide (horasDesdeAterrizaje.valor > plazoMaximoDetencionTransitoHoras.valor))

def detencionAterrizajeImprevistoPermitidaArt20
    (horasDesdeAterrizaje : Horas) (solicitudTransitoRecibida : Bool) : Bool :=
  decide (horasDesdeAterrizaje.valor ≤ plazoMaximoDetencionTransitoHoras.valor) &&
  (solicitudTransitoRecibida || decide (horasDesdeAterrizaje.valor < plazoMaximoDetencionTransitoHoras.valor))

-- Art. 21
def trasladoProvisionalAutorizableArt21
    (hMremh hCnj : Horas)
    (consentimientoLibreInformadoDetenido : Bool)
    (aceptacionEstadoCondiciones : Bool) : Bool :=
  mremhEnvioEnPlazoHoras hMremh &&
  decide (hCnj.valor ≤ plazoAutorizacionTrasladoHoras.valor) &&
  consentimientoLibreInformadoDetenido && aceptacionEstadoCondiciones

-- Art. 22
def comparecenciaVoluntariaProcedenteArt22
    (hMremh hCnj : Horas)
    (consentimientoTestigoOExperto : Bool)
    (garantiaInmunidadTemporalCPI : Bool) : Bool :=
  mremhEnvioEnPlazoHoras hMremh &&
  decide (hCnj.valor ≤ plazoNotificacionTestigosHoras.valor) &&
  consentimientoTestigoOExperto && garantiaInmunidadTemporalCPI

-- Art. 23
def resolverConcurrenciaArt23 (s : SupuestoConcurrenciaArt23) : EstadoSolicitudConcurrenteArt23 :=
  if s.estadoRequirenteEsParteER then
    if s.cpiDeclaroAdmisibleArts18Y19 || s.cpiDecidioTrasNotificacion then .prioridadCPI
    else if s.cpiNoHaAdmitidoCausa && !s.cpiResolvioInadmisibilidad then
      .tramiteExtradicionSuspendidoHastaAdmisibilidadCPI
    else .procedeExtradicionPonderada
  else
    if !s.ecuadorObligadoPorTratadoPrevio then .prioridadCPI
    else if s.cpiNoHaAdmitidoCausa && !s.cpiResolvioInadmisibilidad then
      .tramiteExtradicionSuspendidoHastaAdmisibilidadCPI
    else .procedeExtradicionPonderada

-- Art. 24 y Art. 25
def despachoInvestigacionArt24 (requiereAutorizacionJudicial : Bool) : AutoridadNacionalArt6 :=
  if requiereAutorizacionJudicial then .corteNacionalJusticia else .fiscaliaGeneralEstado

def autoridadDiligenciaJudicialArt25 : AutoridadNacionalArt6 :=
  .corteNacionalJusticia

-- Art. 26
def solicitudProteccionValidaArt26 (s : SolicitudProteccionArt26) (hMremh : Horas) : Bool :=
  s.viaDiplomatica && s.enCastellano && s.constanciaEscrita &&
  s.identificacionVictimaOTestigo && s.referenciaExpresaCrimenCPI &&
  s.descripcionRiesgoVidaIntegridadLibertad && mremhEnvioEnPlazoHoras hMremh

-- Art. 27
def tramiteDenegacionSeguridadNacionalArt27
    (afectaSeguridadNacional : Bool)
    (hMremh hCosepe : Horas)
    (pronunciamientoMotivado : Bool) : Bool :=
  afectaSeguridadNacional &&
  mremhEnvioEnPlazoHoras hMremh &&
  decide (hCosepe.valor ≤ plazoPronunciamientoCosepeHoras.valor) &&
  pronunciamientoMotivado

-- Art. 28
def divulgacionInfoConfidencialPermitidaArt28
    (usoExclusivoInvestigativoFiscal : Bool)
    (autorizacionMotivadaCnj : Bool) : Bool :=
  usoExclusivoInvestigativoFiscal || autorizacionMotivadaCnj

-- Art. 29
def procedeAplazamientoAsistenciaArt29
    (interfiereInvestigacionOJuicioDistintoEnCurso : Bool)
    (tiempoAcordadoConCPI : Bool)
    (informadoViaDiplomatica : Bool) : Bool :=
  interfiereInvestigacionOJuicioDistintoEnCurso && tiempoAcordadoConCPI && informadoViaDiplomatica

-- Art. 30
def requiereConsultaPreviaCPIArt30 (c : CausalDificultadArt30) : Bool :=
  match c with
  | .ninguna => false
  | _ => true

-- Art. 31
def responsableGastoArt31 (g : CategoriaGastoArt31) : ResponsableGastoArt31 :=
  match g with
  | .gastoOrdinarioLocal => .estadoEcuatoriano
  | .viajeSeguridadTestigosPeritosOTrasladoDetenidos => .cortePenalInternacional
  | .traduccionInterpretacionTranscipcion => .cortePenalInternacional
  | .viajeDietasMagistradosFiscalFuncionariosCPI => .cortePenalInternacional
  | .costoInformesDictamenesPericiales => .cortePenalInternacional
  | .transportePersonaEntregada => .cortePenalInternacional
  | .gastoExtraordinarioPreviaConsulta => .cortePenalInternacional

-- Art. 32, Art. 33, Art. 34, Art. 35
def sesionesCPIEnEcuadorPermitidasArt32 (cpiLoConsideraConveniente : Bool) : Bool :=
  cpiLoConsideraConveniente

def gozaInmunidadesPersonalCPIArt33 (necesariasParaFunciones : Bool) : Bool :=
  necesariasParaFunciones

def amicusOTercerosAdmisibleArt34
    (esEstadoInvitadoOAutorizado : Bool)
    (esSociedadCivilAcreditadaAdmitida : Bool) : Bool :=
  esEstadoInvitadoOAutorizado || esSociedadCivilAcreditadaAdmitida

def procedeAsiloORefugioArt35 (motivosFundadosCrimenER : Bool) : Bool :=
  !motivosFundadosCrimenER

-- Disposición General Primera, Transitoria Única, Final Única
def convocatoriaBianualMremhDG1 (autoridad : AutoridadNacionalArt6) (cumpleBianualidad : Bool) : Bool :=
  organoEnlaceUnicoArt6 autoridad && cumpleBianualidad

def normativaInternaEnPlazoDTU (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoNormativaInternaDTU.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 39/39
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: regular los mecanismos de cooperación y asistencia entre Ecuador y la CPI."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Catálogo de finalidades y modalidades de cooperación y asistencia (entrega, concurrencia, art. 93 ER)."
    , funcionesAsociadas := ["TipoAsistenciaArt2", "esAsistenciaContempladaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Disposiciones de orden público y observancia obligatoria en todo el territorio nacional."
    , funcionesAsociadas := ["aplicaLeyEnTerritorioArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Definiciones legales de entrega de personas a la CPI vs extradición a otro Estado e incorporación de definiciones ER."
    , funcionesAsociadas := ["NaturalezaTransferenciaArt4", "esEntregaCPIArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Principios rectores: cooperación, complementariedad, confidencialidad derrotable, debida diligencia, cosa juzgada con excepciones ER, obligatoriedad y protección."
    , funcionesAsociadas := ["PrincipioCooperacionArt5", "puedeDivulgarSolicitudArt5", "procedeCosaJuzgadaArt5", "puedeDenegarPorVacioInternoArt5", "principioReconocidoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Competencias del MREMH (órgano único de enlace), FGE (investigación penal), CNJ (asistencia judicial) y demás entidades."
    , funcionesAsociadas := ["AutoridadNacionalArt6", "organoEnlaceUnicoArt6", "autoridadCompetentePorMateriaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Obligación de prestar plena cooperación a la CPI conforme al Art. 86 del Estatuto de Roma."
    , funcionesAsociadas := ["deberPlenaCooperacionArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Cooperación activa: CNJ o FGE dirigen solicitudes a la CPI vía diplomática por intermedio del MREMH."
    , funcionesAsociadas := ["solicitudActivaValidaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Forma y requisitos de la solicitud de detención y entrega (vía diplomática, castellano, constancia escrita, tope de exigencia respecto a extradición)."
    , funcionesAsociadas := ["SolicitudDetencionEntregaArt9", "solicitudDetencionEntregaValidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Documentos habilitantes para entrega de personas condenadas, incluyendo constancia de pena cumplida y restante."
    , funcionesAsociadas := ["DocumentosCondenadoArt10", "documentosCondenadoCompletosArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Procedimiento y plazos de detención y entrega: 72h MREMH, 48h oficio Policía, 24h audiencia, máx. 60d detención, 72h escrito, 72h apelación, 10d Sala Penal."
    , funcionesAsociadas := ["mremhEnvioEnPlazoHoras", "cnjOficioPoliciaEnPlazo", "audienciaDetencionEntregaEnPlazoArt11", "detencionEntregaDentroMaximoArt11", "resolucionEscritaEnPlazoArt11", "apelacionEntregaEnTerminoArt11", "resolucionApelacionEnTerminoArt11", "evaluarDetencionEntregaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Solicitud urgente de detención provisional por vía diplomática a través del MREMH."
    , funcionesAsociadas := ["procedeTramiteUrgenciaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Contenido obligatorio de la solicitud de detención provisional por vía diplomática."
    , funcionesAsociadas := ["SolicitudDetencionProvisionalArt13", "solicitudProvisionalValidaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_mixta
    , resumen := "Trámite de detención provisional: 72h MREMH, 48h Policía, 48h audiencia, máx. 60d y libertad por vicios o falta de entrega oportuna."
    , funcionesAsociadas := ["audienciaDetencionProvisionalEnPlazoArt14", "evaluarDetencionProvisionalArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Procedimiento tras detención provisional: 72h MREMH y 72h Pres. CNJ para audiencia de entrega."
    , funcionesAsociadas := ["audienciaResolucionEntregaArt15EnTermino"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Garantías de la persona detenida: idioma/intérprete, razones, derechos Arts. 55 y 67 ER, defensa técnica y acta."
    , funcionesAsociadas := ["GarantiasDetenidoArt16", "garantiasDetenidoCumplidasArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_derrotable
    , resumen := "Entrega de persona y bienes en término <= 30 días desde decisión definitiva, salvo retraso justificado en providencia."
    , funcionesAsociadas := ["ejecucionEntregaEnTerminoArt17", "procedeLibertadPorRetrasoEntregaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Tránsito de persona entregada por otro Estado: 3 requisitos, 72h MREMH, 24h orden CNJ, máx. 96h detención."
    , funcionesAsociadas := ["SolicitudTransitoArt18", "solicitudTransitoValidaArt18", "transitoEnPlazoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Orden de comparecencia: requisitos, 72h MREMH, citación personal y medidas de aseguramiento no privativas de libertad."
    , funcionesAsociadas := ["OrdenComparecenciaArt19", "ordenComparecenciaValidaArt19", "medidaComparecenciaAdmisibleArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Aterrizaje imprevisto o llegada emergente: detención inmediata con tope absoluto de 96 horas o libertad inmediata si no llega solicitud."
    , funcionesAsociadas := ["debeLiberarsePorAterrizajeImprevistoArt20", "detencionAterrizajeImprevistoPermitidaArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Traslado provisional de personas detenidas: 72h MREMH, 48h autorización CNJ, consentimiento libre y devolución."
    , funcionesAsociadas := ["trasladoProvisionalAutorizableArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Comparecencia voluntaria de testigos o expertos: 72h MREMH, 48h notificación CNJ, consentimiento e inmunidad temporal."
    , funcionesAsociadas := ["comparecenciaVoluntariaProcedenteArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_derrotable
    , resumen := "Solicitudes concurrentes de entrega CPI y extradición por otro Estado según condición de Estado Parte ER, admisibilidad y tratado previo."
    , funcionesAsociadas := ["SupuestoConcurrenciaArt23", "EstadoSolicitudConcurrenteArt23", "resolverConcurrenciaArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Actos de investigación requeridos por la CPI: despacho FGE y autorización judicial por Pres. CNJ cuando corresponda."
    , funcionesAsociadas := ["despachoInvestigacionArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Diligencias judiciales: canalización MREMH -> Pres. CNJ -> autoridad jurisdiccional competente."
    , funcionesAsociadas := ["autoridadDiligenciaJudicialArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Protección a víctimas y testigos: requisitos, envío MREMH <= 72h a FGE e ingreso al Sistema de Protección."
    , funcionesAsociadas := ["SolicitudProteccionArt26", "solicitudProteccionValidaArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_mixta
    , resumen := "Denegación por seguridad nacional: consulta MREMH <= 72h al COSEPE y pronunciamiento motivado <= 48h (estándar abierto de seguridad nacional)."
    , funcionesAsociadas := ["tramiteDenegacionSeguridadNacionalArt27", "fronteraArt27SeguridadNacional"] }
  , { unidadId := "art-28"
    , categoria := .regla_mixta
    , resumen := "Confidencialidad de documentos e información: uso investigativo por Fiscal CPI y autorización motivada CNJ para divulgación."
    , funcionesAsociadas := ["divulgacionInfoConfidencialPermitidaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_derrotable
    , resumen := "Aplazamiento de ejecución de solicitud de asistencia por interferencia con investigación o enjuiciamiento nacional distinto."
    , funcionesAsociadas := ["procedeAplazamientoAsistenciaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_mixta
    , resumen := "Consultas obligatorias sin dilación ante dificultades de cumplimiento (4 causales tipificadas)."
    , funcionesAsociadas := ["CausalDificultadArt30", "requiereConsultaPreviaCPIArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_derrotable
    , resumen := "Distribución de gastos: ordinarios a cargo de Ecuador, derrotados por 6 categorías a cargo de la CPI."
    , funcionesAsociadas := ["CategoriaGastoArt31", "responsableGastoArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Habilitación para que la CPI celebre sesiones en Ecuador conforme Arts. 3.3 y 62 ER."
    , funcionesAsociadas := ["sesionesCPIEnEcuadorPermitidasArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Privilegios e inmunidades del personal de la CPI necesarios para sus funciones conforme Art. 48 ER y Acuerdo."
    , funcionesAsociadas := ["gozaInmunidadesPersonalCPIArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Amicus curiae liderado por ente rector de DDHH y participación de sociedad civil acreditada como terceros interesados."
    , funcionesAsociadas := ["amicusOTercerosAdmisibleArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_mixta
    , resumen := "Prohibición de asilo o refugio ante motivos fundados de crimen del Estatuto de Roma (frontera abierta en motivos fundados)."
    , funcionesAsociadas := ["procedeAsiloORefugioArt35", "fronteraArt35MotivosFundados"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Convocatoria bianual del MREMH a instancias estatales responsables para coordinación interinstitucional."
    , funcionesAsociadas := ["convocatoriaBianualMremhDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .no_operativa
    , resumen := "Cláusula de supletoriedad de disposiciones orgánicas y procesales del ordenamiento nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la vigencia para expedir normativa interna institucional."
    , funcionesAsociadas := ["normativaInternaEnPlazoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_vicio_detencion_siempre_libera_art11 :
    ∀ (d : Dias) (alt : Bool),
      evaluarDetencionEntregaArt11 true d alt = .libertadInmediataPorVicios := by
  intro d alt
  rfl

theorem thm_detencion_provisional_sin_solicitud_rpp_libera_art14 :
    ∀ (vicios alt : Bool) (d : Dias),
      vicios = false →
      evaluarDetencionProvisionalArt14 vicios d false alt = .libertadPorVencimientoPlazo := by
  intro vicios alt d hv
  subst hv
  rfl

theorem thm_aterrizaje_imprevisto_tope_96h_art20 :
    ∀ (h : Horas) (recibida : Bool),
      h.valor ≥ 96 →
      debeLiberarsePorAterrizajeImprevistoArt20 h recibida = true := by
  intro h recibida hh
  unfold debeLiberarsePorAterrizajeImprevistoArt20 plazoMaximoDetencionTransitoHoras
  simp only [Bool.or_eq_true, decide_eq_true_eq]
  left
  exact hh

theorem thm_comparecencia_excluye_privacion_libertad_art19 :
    ∀ (m : MedidaAseguramientoArt19),
      medidaComparecenciaAdmisibleArt19 m = true →
      m = .citacionYMedidaNoPrivativa := by
  intro m hm
  cases m
  · rfl
  · contradiction

theorem thm_concurrencia_parte_er_admisible_prioriza_cpi_art23 :
    ∀ (s : SupuestoConcurrenciaArt23),
      s.estadoRequirenteEsParteER = true →
      s.cpiDeclaroAdmisibleArts18Y19 = true →
      resolverConcurrenciaArt23 s = .prioridadCPI := by
  intro s hp ha
  unfold resolverConcurrenciaArt23
  simp [hp, ha]

theorem thm_concurrencia_no_parte_sin_tratado_prioriza_cpi_art23 :
    ∀ (s : SupuestoConcurrenciaArt23),
      s.estadoRequirenteEsParteER = false →
      s.ecuadorObligadoPorTratadoPrevio = false →
      resolverConcurrenciaArt23 s = .prioridadCPI := by
  intro s hp ht
  unfold resolverConcurrenciaArt23
  simp [hp, ht]

theorem thm_vacio_interno_nunca_deniega_art5 :
    ∀ (b : Bool),
      puedeDenegarPorVacioInternoArt5 b = false := by
  intro b
  rfl

theorem thm_gasto_ordinario_unico_local_art31 :
    ∀ (g : CategoriaGastoArt31),
      responsableGastoArt31 g = .estadoEcuatoriano ↔ g = .gastoOrdinarioLocal := by
  intro g
  cases g <;> simp [responsableGastoArt31]

theorem thm_asilo_prohibido_con_motivos_fundados_art35 :
    procedeAsiloORefugioArt35 true = false := by
  rfl

/-- Divergencia procesal interna: existen plazos h en [25..48] válidos para audiencia de
    detención provisional (Art. 14: 48h) que ya excedieron el plazo de entrega (Art. 11: 24h). -/
theorem thm_divergencia_audiencia_art14_vs_art11 :
    ∀ (h : Horas),
      24 < h.valor → h.valor ≤ 48 →
      audienciaDetencionEntregaEnPlazoArt11 h = false ∧
      audienciaDetencionProvisionalEnPlazoArt14 h = true := by
  intro h h1 h2
  unfold audienciaDetencionEntregaEnPlazoArt11 plazoAudienciaDetencionEntregaHoras
  unfold audienciaDetencionProvisionalEnPlazoArt14 plazoAudienciaDetencionProvisionalHoras
  simp only [decide_eq_false_iff_not, decide_eq_true_eq]
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- MREMH 72h (71/72/73)
    mremhEnvioEnPlazoHoras ⟨71⟩ = true ∧
    mremhEnvioEnPlazoHoras ⟨72⟩ = true ∧
    mremhEnvioEnPlazoHoras ⟨73⟩ = false ∧
    -- CNJ oficio Policía 48h (47/48/49)
    cnjOficioPoliciaEnPlazo ⟨47⟩ = true ∧
    cnjOficioPoliciaEnPlazo ⟨48⟩ = true ∧
    cnjOficioPoliciaEnPlazo ⟨49⟩ = false ∧
    -- Audiencia Art. 11 24h (23/24/25)
    audienciaDetencionEntregaEnPlazoArt11 ⟨23⟩ = true ∧
    audienciaDetencionEntregaEnPlazoArt11 ⟨24⟩ = true ∧
    audienciaDetencionEntregaEnPlazoArt11 ⟨25⟩ = false ∧
    -- Máximo detención Art. 11 y Art. 14 60d (59/60/61)
    detencionEntregaDentroMaximoArt11 ⟨59⟩ = true ∧
    detencionEntregaDentroMaximoArt11 ⟨60⟩ = true ∧
    detencionEntregaDentroMaximoArt11 ⟨61⟩ = false ∧
    evaluarDetencionEntregaArt11 false ⟨60⟩ false = .detencionVigente ∧
    evaluarDetencionEntregaArt11 false ⟨61⟩ false = .libertadPorVencimientoPlazo ∧
    evaluarDetencionProvisionalArt14 false ⟨60⟩ true false = .detencionVigente ∧
    evaluarDetencionProvisionalArt14 false ⟨61⟩ true false = .libertadPorVencimientoPlazo ∧
    -- Resolución escrita Art. 11 72h (71/72/73)
    resolucionEscritaEnPlazoArt11 ⟨71⟩ = true ∧
    resolucionEscritaEnPlazoArt11 ⟨72⟩ = true ∧
    resolucionEscritaEnPlazoArt11 ⟨73⟩ = false ∧
    -- Apelación Art. 11 72h (71/72/73)
    apelacionEntregaEnTerminoArt11 ⟨71⟩ = true ∧
    apelacionEntregaEnTerminoArt11 ⟨72⟩ = true ∧
    apelacionEntregaEnTerminoArt11 ⟨73⟩ = false ∧
    -- Resolución apelación Sala Penal Art. 11 10d (9/10/11)
    resolucionApelacionEnTerminoArt11 ⟨9⟩ = true ∧
    resolucionApelacionEnTerminoArt11 ⟨10⟩ = true ∧
    resolucionApelacionEnTerminoArt11 ⟨11⟩ = false := by
  decide

example :
    -- Audiencia detención provisional Art. 14 48h (47/48/49)
    audienciaDetencionProvisionalEnPlazoArt14 ⟨47⟩ = true ∧
    audienciaDetencionProvisionalEnPlazoArt14 ⟨48⟩ = true ∧
    audienciaDetencionProvisionalEnPlazoArt14 ⟨49⟩ = false ∧
    -- Audiencia resolución entrega Art. 15 72h (71/72/73)
    audienciaResolucionEntregaArt15EnTermino ⟨72⟩ ⟨71⟩ = true ∧
    audienciaResolucionEntregaArt15EnTermino ⟨72⟩ ⟨72⟩ = true ∧
    audienciaResolucionEntregaArt15EnTermino ⟨72⟩ ⟨73⟩ = false ∧
    -- Ejecución entrega Art. 17 30d (29/30/31)
    ejecucionEntregaEnTerminoArt17 ⟨29⟩ = true ∧
    ejecucionEntregaEnTerminoArt17 ⟨30⟩ = true ∧
    ejecucionEntregaEnTerminoArt17 ⟨31⟩ = false ∧
    procedeLibertadPorRetrasoEntregaArt17 ⟨30⟩ false = false ∧
    procedeLibertadPorRetrasoEntregaArt17 ⟨31⟩ false = true ∧
    -- Tránsito Art. 18 (CNJ 23/24/25h y tránsito 95/96/97h)
    transitoEnPlazoArt18 ⟨72⟩ ⟨23⟩ ⟨95⟩ = true ∧
    transitoEnPlazoArt18 ⟨72⟩ ⟨24⟩ ⟨96⟩ = true ∧
    transitoEnPlazoArt18 ⟨72⟩ ⟨25⟩ ⟨96⟩ = false ∧
    transitoEnPlazoArt18 ⟨72⟩ ⟨24⟩ ⟨97⟩ = false ∧
    -- Aterrizaje imprevisto Art. 20 (95/96/97h)
    debeLiberarsePorAterrizajeImprevistoArt20 ⟨95⟩ true = false ∧
    debeLiberarsePorAterrizajeImprevistoArt20 ⟨96⟩ true = true ∧
    detencionAterrizajeImprevistoPermitidaArt20 ⟨95⟩ false = true ∧
    detencionAterrizajeImprevistoPermitidaArt20 ⟨96⟩ false = false ∧
    detencionAterrizajeImprevistoPermitidaArt20 ⟨96⟩ true = true ∧
    detencionAterrizajeImprevistoPermitidaArt20 ⟨97⟩ true = false ∧
    -- Traslado provisional Art. 21 48h (47/48/49)
    trasladoProvisionalAutorizableArt21 ⟨72⟩ ⟨47⟩ true true = true ∧
    trasladoProvisionalAutorizableArt21 ⟨72⟩ ⟨48⟩ true true = true ∧
    trasladoProvisionalAutorizableArt21 ⟨72⟩ ⟨49⟩ true true = false ∧
    -- Testigos Art. 22 48h (47/48/49)
    comparecenciaVoluntariaProcedenteArt22 ⟨72⟩ ⟨47⟩ true true = true ∧
    comparecenciaVoluntariaProcedenteArt22 ⟨72⟩ ⟨48⟩ true true = true ∧
    comparecenciaVoluntariaProcedenteArt22 ⟨72⟩ ⟨49⟩ true true = false ∧
    -- COSEPE Art. 27 48h (47/48/49)
    tramiteDenegacionSeguridadNacionalArt27 true ⟨72⟩ ⟨47⟩ true = true ∧
    tramiteDenegacionSeguridadNacionalArt27 true ⟨72⟩ ⟨48⟩ true = true ∧
    tramiteDenegacionSeguridadNacionalArt27 true ⟨72⟩ ⟨49⟩ true = false ∧
    -- DTU 90d (89/90/91) y DFU
    normativaInternaEnPlazoDTU ⟨89⟩ = true ∧
    normativaInternaEnPlazoDTU ⟨90⟩ = true ∧
    normativaInternaEnPlazoDTU ⟨91⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

example :
    -- Cobertura funcional de definiciones, reglas y competencias
    esAsistenciaContempladaArt2 .entregaPersonas = true ∧
    aplicaLeyEnTerritorioArt3 true = true ∧
    esEntregaCPIArt4 .entregaACortePenalInternacional = true ∧
    esEntregaCPIArt4 .extradicionAOtroEstado = false ∧
    puedeDivulgarSolicitudArt5 true = true ∧
    procedeCosaJuzgadaArt5 true false = true ∧
    procedeCosaJuzgadaArt5 true true = false ∧
    principioReconocidoArt5 .cooperacion = true ∧
    autoridadCompetentePorMateriaArt6 .investigacionPenalCPI = .fiscaliaGeneralEstado ∧
    deberPlenaCooperacionArt7 true = true ∧
    solicitudActivaValidaArt8 true true true = true ∧
    solicitudDetencionEntregaValidaArt9 ⟨true, true, true, true, true, true, false⟩ = true ∧
    documentosCondenadoCompletosArt10 ⟨true, true, true, true, true⟩ = true ∧
    procedeTramiteUrgenciaArt12 true true = true ∧
    solicitudProvisionalValidaArt13 ⟨true, true, true, true, true, true⟩ = true ∧
    garantiasDetenidoCumplidasArt16 ⟨true, true, true, true, true⟩ = true ∧
    solicitudTransitoValidaArt18 ⟨true, true, true, true, true⟩ = true ∧
    ordenComparecenciaValidaArt19 ⟨true, true, true, true, true, true, true⟩ = true ∧
    despachoInvestigacionArt24 true = .corteNacionalJusticia ∧
    despachoInvestigacionArt24 false = .fiscaliaGeneralEstado ∧
    autoridadDiligenciaJudicialArt25 = .corteNacionalJusticia ∧
    solicitudProteccionValidaArt26 ⟨true, true, true, true, true, true⟩ ⟨72⟩ = true ∧
    divulgacionInfoConfidencialPermitidaArt28 false true = true ∧
    procedeAplazamientoAsistenciaArt29 true true true = true ∧
    requiereConsultaPreviaCPIArt30 .ninguna = false ∧
    requiereConsultaPreviaCPIArt30 .conflictoTratadoPreexistente = true ∧
    sesionesCPIEnEcuadorPermitidasArt32 true = true ∧
    gozaInmunidadesPersonalCPIArt33 true = true ∧
    amicusOTercerosAdmisibleArt34 false true = true ∧
    convocatoriaBianualMremhDG1 .mremh true = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_CooperacionEntreElEstadoEcuatorianoY
