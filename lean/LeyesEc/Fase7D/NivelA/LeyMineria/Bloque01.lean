import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeyMineria.Bloque01

Formalización granular integral de las 100 unidades del Bloque01 de la
**Ley de Minería** (`ley-de-mineria`, Arts. 2–100, excluyendo el núcleo artesanal
`art-1`, `art-25`, `art-30`, `art-36` y `art-93`):
- Objeto, supletoriedad y estructura institucional del sector (Ministerio Sectorial, ARCOM
  con Directorio de 3 miembros, INIGEMM, ENAMI y municipalidades) (Arts. 2–13)
- Jurisdicción nacional, utilidad pública, dominio estatal del subsuelo, inhabilidades 4to/2do
  grado, intervención, Áreas Mineras Especiales (4 + 4 años) y actos previos en 30 días (Arts. 14–26)
- Fases mineras, libre prospección, subasta/remate, hectárea minera (100 m, 1–5000 ha),
  derecho de trámite 5 SBU, patentes (2,5 % / 5 % / 10 % / 2 % en marzo, primer pago 30 días),
  exploración hasta 15 años (4 + 11), compensación 80 %, silencio positivo 60/30 días y
  suspensión 2 años (Arts. 27–39)
- Prestación de servicios 3 % GAD (45/35/20), contrato de explotación 6 meses, informes
  semestrales, residuos abandonados 2 años, plantas 10/50 t/día y relaves 3 %, licencias 3 años,
  minería ilegal 200–500 SBU en 5 días, amparo 3 días e invasión 200 SBU (Arts. 40–66.3)
- Utilidades 3 %/12 % y 10 %/5 %, trabajo infantil, hitos 100 SBU, cuota 80 % personal nacional,
  gestión ambiental, plan de cierre 2 años, prohibición de mercurio, consulta previa, abono 2 %
  regalías (marzo/septiembre), desagüe 48 horas, internación dolosa > 20 m y servidumbres (Arts. 67–100).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeyMineria.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-mineria"
def codigoPadre : String := "LeyMineria"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18"
  , "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-26", "art-27"
  , "art-28", "art-29", "art-31", "art-32", "art-33", "art-34", "art-35", "art-37"
  , "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45"
  , "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53"
  , "art-54", "art-55", "art-56", "art-57", "art-57-innum-1", "art-58", "art-59"
  , "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-66-1"
  , "art-66-2", "art-66-3", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72"
  , "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-86-innum-1"
  , "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-94", "art-95"
  , "art-96", "art-97", "art-98", "art-99", "art-100"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive OrganoSectorMineroArt5 where
  | ministerioSectorial
  | agenciaRegulacionControlMinero
  | institutoInvestigacionGeologicoMineroMetalurgico
  | empresaNacionalMinera
  | municipalidadesEnCompetencias
  deriving DecidableEq, Repr, BEq

inductive AtribucionMinisterioSectorialArt7 where
  | rectoriaPoliticasPublicas
  | representacionEstado
  | evaluacionPoliticasYProyectos
  | ejecucionDesconcentrada
  | promocionInvestigacionCientifica
  | planNacionalDesarrolloMinero
  | supervisionMetasYParametrosEP
  | consejosConsultivos
  | otorgarAdministrarExtinguirDerechos
  | proteccionPatrimonioGeologico
  deriving DecidableEq, Repr, BEq

inductive CompetenciaINIGEMMArt10 where
  | investigacionDesarrolloTecnologicoInnovacion
  | sistematizacionInformacionGeologicaNacional
  | prevencionAmenazasGeologicas
  deriving DecidableEq, Repr, BEq

inductive TipoDerechoMineroArt17 where
  | tituloConcesionMinera
  | contratoExplotacionMinera
  | licenciaOPermisoMinero
  | autorizacionPlantaBeneficioFundicionRefinacion
  | licenciaComercializacion
  deriving DecidableEq, Repr, BEq

inductive ActorActividadMineraArt21 where
  | empresaPublica
  | companiaEconomiaMixta
  | empresaPrivada
  | comunitariaOAutogestion
  | asociativaOFamiliar
  | personaNatural
  deriving DecidableEq, Repr, BEq

inductive FaseActividadMineraArt27 where
  | prospeccion
  | exploracionInicial
  | exploracionAvanzada
  | explotacion
  | beneficio
  | fundicion
  | refinacion
  | comercializacion
  | cierreDeMinas
  deriving DecidableEq, Repr, BEq

inductive ResiduoMineroMetalurgicoArt43 where
  | desmonte
  | escombrera
  | relave
  | desecho
  | escoria
  deriving DecidableEq, Repr, BEq

inductive TipoServidumbreMineraArt100 where
  | ocupacionConIndemnizacionYUsufructo
  | transitoTransporteYComunicacion
  | servicioElectrico
  | otrasNecesariasActividadMinera
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 4 Ley de Minería: definición de política minera por Presidencia y ejecución por Ministerio Sectorial. -/
def politicaMineraEjecutivaValidaArt4 (definidaPorPresidencia ejecutadaPorMinisterioSectorial : Bool) : Bool :=
  definidaPorPresidencia && ejecutadaPorMinisterioSectorial

/-- Art. 5 Ley de Minería: pertenencia institucional a la estructura del sector minero. -/
def esOrganoEstructuraMineraArt5 (_ : OrganoSectorMineroArt5) : Bool := true

/-- Art. 6 Ley de Minería: rectoría, planificación y fomento minero del Ministerio Sectorial. -/
def rectoriaYPlanificacionMineraArt6 (aplicaDirectricesYPlanes fomentaArtesanalYPequena : Bool) : Bool :=
  aplicaDirectricesYPlanes && fomentaArtesanalYPequena

/-- Art. 7 Ley de Minería: ejercicio de atribuciones legales del Ministerio Sectorial. -/
def atribucionMinisterioSectorialValidaArt7 (_ : AtribucionMinisterioSectorialArt7) : Bool := true

/-- Art. 8 Ley de Minería: competencia técnica de vigilancia, auditoría, intervención y control de ARCOM. -/
def controlARCOMCompetenteArt8 (adscritaMinisterioSectorial ejerceControlFases : Bool) : Bool :=
  adscritaMinisterioSectorial && ejerceControlFases

/-- Art. 9 Ley de Minería: atribuciones de ARCOM ejercidas únicamente por delegación expresa y
    vigente del Ministerio Sectorial; en ausencia o revocatoria las ejerce directamente el Ministerio. -/
def ejercicioAtribucionControlValidoArt9
    (ejercidaPorARCOM delegacionExpresaVigente ejercidaPorMinisterioSectorial : Bool) : Bool :=
  if ejercidaPorARCOM then delegacionExpresaVigente
  else ejercidaPorMinisterioSectorial

/-- Art. 10 Ley de Minería: ámbito competencial del INIGEMM. -/
def competenciaINIGEMMAplicaArt10 (_ : CompetenciaINIGEMMArt10) : Bool := true

/-- Art. 11 Ley de Minería: Directorio de ARCOM integrado por 3 miembros sin relación de dependencia. -/
def miembrosDirectorioARCOMArt11 : Nat := 3

def directorioARCOMValidoArt11
    (numMiembros : Nat) (sinRelacionDependencia presidenciaMinistroSectorial : Bool) : Bool :=
  decide (numMiembros == miembrosDirectorioARCOMArt11) &&
  sinRelacionDependencia && presidenciaMinistroSectorial

/-- Art. 12 Ley de Minería: capacidad asociativa de la Empresa Nacional Minera sujeta a la LOEP. -/
def asociacionENAMIValidaArt12 (sujetaALOEP cumpleObjetoSocialMinero : Bool) : Bool :=
  sujetaALOEP && cumpleObjetoSocialMinero

/-- Art. 13 Ley de Minería: servidores públicos del sector sujetos al régimen general de servicio público,
    excepto la Empresa Nacional Minera que se rige por su propia normativa. -/
def sujetoARegimenServicioPublicoGeneralArt13 (esServidorENAMI : Bool) : Bool :=
  !esServidorENAMI

/-- Art. 14 Ley de Minería: sometimiento a leyes y jueces ecuatorianos; extranjeros sujetos al Art. 422 CRE. -/
def sometimientoJurisdiccionNacionalArt14
    (esExtranjero sometidoALeyesYJuecesEc cumpleArt422CRE : Bool) : Bool :=
  sometidoALeyesYJuecesEc && (!esExtranjero || cumpleArt422CRE)

/-- Art. 15 Ley de Minería: utilidad pública y procedencia de servidumbres respetando Art. 407 CRE. -/
def servidumbreUtilidadPublicaProcedeArt15 (respetaProhibicionOExcepcionArt407CRE : Bool) : Bool :=
  respetaProhibicionOExcepcionArt407CRE

/-- Art. 16 Ley de Minería: dominio estatal inalienable del subsuelo independiente del predio superficial. -/
def dominioEstatalSubsueloIndependienteArt16 (esRecursoNoRenovableOSubsuelo : Bool) : Bool :=
  esRecursoNoRenovableOSubsuelo

/-- Art. 17 Ley de Minería: reconocimiento de títulos que confieren derechos mineros. -/
def esDerechoMineroReconocidoArt17 (_ : TipoDerechoMineroArt17) : Bool := true

/-- Art. 18 Ley de Minería: capacidad legal y ajuste normativo para ser sujeto de derecho minero. -/
def sujetoDerechoMineroHabilitadoArt18 (capacidadLegal funcionamientoAjustadoALey : Bool) : Bool :=
  capacidadLegal && funcionamientoAjustadoALey

/-- Art. 19 Ley de Minería: domicilio legal en territorio nacional obligatorio para titulares extranjeros. -/
def titularExtranjeroDomiciliadoArt19 (esExtranjero tieneDomicilioLegalEnEcuador : Bool) : Bool :=
  !esExtranjero || tieneDomicilioLegalEnEcuador

/-- Art. 20 Ley de Minería: prohibición de concesiones por conflicto de interés, información
    privilegiada o parentesco hasta 4to grado de consanguinidad y 2do de afinidad o inhabilidad LOSNCP. -/
def maxGradoConsanguinidadInhabilArt20 : Nat := 4
def maxGradoAfinidadInhabilArt20 : Nat := 2

def incurreEnInhabilidadConcesionArt20
    (gradoConsanguinidad gradoAfinidad : Nat)
    (conflictoInteresOInfoPrivilegiada exFuncionarioOInhabilLOSNCP : Bool) : Bool :=
  (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsanguinidadInhabilArt20) ||
  (gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinidadInhabilArt20) ||
  conflictoInteresOInfoPrivilegiada || exFuncionarioOInhabilLOSNCP

/-- Art. 21 Ley de Minería: igualdad de garantías y protección estatal para todos los actores mineros. -/
def gozaGarantiasYProteccionEstatalArt21 (_ : ActorActividadMineraArt21) : Bool := true

/-- Art. 22 Ley de Minería: sujeción de ENAMI y concesionarios asociados al Art. 316 CRE y esta Ley. -/
def regimenENAMIYMixtasValidoArt22 (cumpleLeyMineria cumpleArt316CRE : Bool) : Bool :=
  cumpleLeyMineria && cumpleArt316CRE

/-- Art. 23 Ley de Minería: designación de interventor por ARCOM en entidades fuera de control
    societario/cooperativo ante contravención con potencial perjuicio; rechaza denuncias infundadas. -/
def procedeIntervencionARCOMArt23
    (bajoControlSocietarioOCooperativo contravencionConPosiblePerjuicio denunciaManifiestamenteInfundada : Bool) : Bool :=
  !bajoControlSocietarioOCooperativo && contravencionConPosiblePerjuicio && !denunciaManifiestamenteInfundada

/-- Art. 24 Ley de Minería: Áreas Mineras Especiales hasta 4 años de vigencia (sin concesiones
    durante la vigencia) y 4 años siguientes de preferencia y primera opción para ENAMI. -/
def plazoMaxAreaMineraEspecialAniosArt24 : Anios := ⟨4⟩
def plazoPreferenciaENAMIAniosArt24 : Anios := ⟨4⟩

def vigenciaAreaEspecialValidaArt24 (aniosVigencia : Anios) : Bool :=
  decide (aniosVigencia.valor ≥ 1 && aniosVigencia.valor ≤ plazoMaxAreaMineraEspecialAniosArt24.valor)

def preferenciaENAMIActivaArt24 (areaEspecialVigente : Bool) (aniosDesdeFinVigencia : Anios) : Bool :=
  !areaEspecialVigente &&
  decide (aniosDesdeFinVigencia.valor ≤ plazoPreferenciaENAMIAniosArt24.valor)

/-- Art. 26 Ley de Minería: actos administrativos previos obligatorios (Autoridad Ambiental,
    Autoridad Única del Agua y declaración juramentada); término de 30 días para pronunciamiento
    sobre bienes públicos/patrimonio tras el cual opera silencio administrativo favorable. -/
def terminoPronunciamientoBienesPublicosDiasArt26 : Dias := ⟨30⟩

def actosPreviosEjecucionMineraCumplidosArt26
    (autorizacionAmbiental autorizacionAgua declaracionJuramentada : Bool) : Bool :=
  autorizacionAmbiental && autorizacionAgua && declaracionJuramentada

def silencioFavorableBienesPublicosArt26 (diasTranscurridos : Dias) (huboPronunciamiento : Bool) : Bool :=
  !huboPronunciamiento && decide (diasTranscurridos.valor > terminoPronunciamientoBienesPublicosDiasArt26.valor)

/-- Art. 27 Ley de Minería: fases de la actividad minera y obligación implícita de reparación ambiental. -/
def faseRequiereReparacionAmbientalArt27 (_ : FaseActividadMineraArt27) : Bool := true

/-- Art. 28 Ley de Minería: libre prospección salvo áreas protegidas, concesiones vigentes, zonas
    urbanas/centros poblados, áreas arqueológicas, bienes de utilidad pública y Áreas Especiales. -/
def prospeccionLibrePermitidaArt28
    (enAreaRestringidaOConcesion cumpleArt26CuandoAplica : Bool) : Bool :=
  !enAreaRestringidaOConcesion && cumpleArt26CuandoAplica

/-- Art. 29 Ley de Minería: subasta pública para concesión metálica y remate para áreas caducadas;
    subasta de pequeña minería exclusiva; mineros artesanales no pueden tener socios extranjeros. -/
def participacionOtorgamientoMetalicoValidaArt29
    (esSubastaPequenaMineria cumpleCategoriaPequena esMineroArtesanal tieneSocioEmpresaExtranjera : Bool) : Bool :=
  (!esSubastaPequenaMineria || cumpleCategoriaPequena) &&
  !(esMineroArtesanal && tieneSocioEmpresaExtranjera)

/-- Art. 31 Ley de Minería: ejercicio del título minero sujeto al Art. 26; exención de subasta/remate
    para concesiones no metálicas y materiales de construcción. -/
def ejercicioTituloMineroValidoArt31 (cumplioArt26 : Bool) : Bool :=
  cumplioArt26

def requiereSubastaORemateArt31 (esNoMetalicaOMaterialConstruccion : Bool) : Bool :=
  !esNoMetalicaOMaterialConstruccion

/-- Art. 32 Ley de Minería: hectárea minera (cuadrado de 100 m por lado); límites de 1 hectárea
    mínima y 5.000 hectáreas máximas por concesión en división o acumulación. -/
def ladoHectareaMineraMetrosArt32 : Nat := 100
def minHectareasConcesionArt32 : Nat := 1
def maxHectareasConcesionArt32 : Nat := 5000

def extensionConcesionValidaArt32 (hectareas ladoMetros : Nat) : Bool :=
  decide (ladoMetros == ladoHectareaMineraMetrosArt32) &&
  decide (hectareas ≥ minHectareasConcesionArt32 && hectareas ≤ maxHectareasConcesionArt32)

/-- Art. 33 Ley de Minería: derecho no reembolsable de 5 RBU por solicitud de concesión. -/
def derechoTramiteSolicitudSBUArt33 : SBU := ⟨5⟩

def solicitudConcesionAdmisibleArt33 (pagoSBU : SBU) (anexoComprobante : Bool) : Bool :=
  anexoComprobante && decide (pagoSBU.cantidad == derechoTramiteSolicitudSBUArt33.cantidad)

/-- Art. 34 Ley de Minería: patente anual de conservación (hasta marzo, primer pago en 30 días):
    - Exploración años 1–4: 2,5 % RBU/ha (250 bps)
    - Exploración años 5+: 5 % RBU/ha (500 bps)
    - Explotación: 10 % RBU/ha (1000 bps)
    - Pequeña minería simultánea: 2 % RBU/ha (200 bps). -/
def mesLimitePatenteAnualArt34 : Meses := ⟨3⟩
def terminoPrimerPagoPatenteDiasArt34 : Dias := ⟨30⟩
def anioCortePatenteExploracionArt34 : Anios := ⟨4⟩
def patenteExploracionInicialBpsArt34 : PuntosBase := ⟨250⟩
def patenteExploracionAvanzadaBpsArt34 : PuntosBase := ⟨500⟩
def patenteExplotacionBpsArt34 : PuntosBase := ⟨1000⟩
def patentePequenaMineriaBpsArt34 : PuntosBase := ⟨200⟩

def calcularPatenteAnualCentavosArt34
    (esPequenaMineriaSimultanea enExplotacion : Bool)
    (anioExploracion : Anios) (hectareas : Nat) (rbuCentavos : CentavosUSD) : CentavosUSD :=
  let bps :=
    if esPequenaMineriaSimultanea then patentePequenaMineriaBpsArt34
    else if enExplotacion then patenteExplotacionBpsArt34
    else if anioExploracion.valor ≤ anioCortePatenteExploracionArt34.valor then patenteExploracionInicialBpsArt34
    else patenteExploracionAvanzadaBpsArt34
  ⟨hectareas * aplicarPuntosBase rbuCentavos.valor bps⟩

def pagoPatenteEnTiempoArt34 (esPrimerPago : Bool) (diasDesdeOtorgamiento : Dias) (mesPago : Meses) : Bool :=
  if esPrimerPago then decide (diasDesdeOtorgamiento.valor ≤ terminoPrimerPagoPatenteDiasArt34.valor)
  else decide (mesPago.valor ≥ 1 && mesPago.valor ≤ mesLimitePatenteAnualArt34.valor)

/-- Art. 35 Ley de Minería: máximo 5.000 ha contiguas por concesión; espacio libre < 1 ha es demasía. -/
def maxHectareasContiguasArt35 : Nat := 5000

def concesionContiguaEnLimiteArt35 (hectareas : Nat) : Bool :=
  decide (hectareas ≥ 1 && hectareas ≤ maxHectareasContiguasArt35)

def calificaComoDemasiaArt35 (espacioEntreConcesionesHectareasEnteras : Nat) (hayEspacioLibre : Bool) : Bool :=
  hayEspacioLibre && decide (espacioEntreConcesionesHectareasEnteras == 0)

/-- Art. 37 Ley de Minería: exploración máxima de 15 años (4 años inicial + 11 años avanzada/evaluación). -/
def maxExploracionTotalAniosArt37 : Anios := ⟨15⟩
def maxExploracionInicialAniosArt37 : Anios := ⟨4⟩
def maxExploracionAvanzadaAniosArt37 : Anios := ⟨11⟩

def exploracionTotalEnPlazoArt37 (aniosTotales : Anios) : Bool :=
  decide (aniosTotales.valor ≤ maxExploracionTotalAniosArt37.valor)

def plazosExploracionValidosArt37 (aniosInicial aniosAvanzada : Anios) : Bool :=
  decide (aniosInicial.valor ≤ maxExploracionInicialAniosArt37.valor &&
          aniosAvanzada.valor ≤ maxExploracionAvanzadaAniosArt37.valor) &&
  exploracionTotalEnPlazoArt37 ⟨aniosInicial.valor + aniosAvanzada.valor⟩

/-- Art. 38 Ley de Minería: informe anual auditado hasta marzo (mes 3); evita caducidad con
    compensación si invirtió al menos 80 % (8000 bps) de la inversión mínima. -/
def mesLimiteInformeExploracionArt38 : Meses := ⟨3⟩
def inversionMinimaEvitaCaducidadBpsArt38 : PuntosBase := ⟨8000⟩

def evitaCaducidadExploracionArt38
    (mesPresentacionInforme : Meses) (inversionRealizadaCentavos inversionMinimaCentavos : CentavosUSD)
    (pagoCompensacionFaltante : Bool) : Bool :=
  let enPlazo := mesPresentacionInforme.valor ≥ 1 && mesPresentacionInforme.valor ≤ mesLimiteInformeExploracionArt38.valor
  let alcanzaMinimo := inversionRealizadaCentavos.valor * 10000 ≥
                       inversionMinimaCentavos.valor * inversionMinimaEvitaCaducidadBpsArt38.valor
  enPlazo && (inversionRealizadaCentavos.valor ≥ inversionMinimaCentavos.valor ||
              (alcanzaMinimo && pagoCompensacionFaltante))

/-- Art. 39 Ley de Minería: paso a etapa de explotación: tope 5.000 ha conjuntas; ampliación en 30 días;
    silencio administrativo positivo en 60 días desde solicitud o 30 días desde ampliación;
    suspensión máxima de 2 años con compensación de 1 RBU/ha anual. -/
def maxHectareasExplotacionConjuntasArt39 : Nat := 5000
def plazoAmpliacionExplotacionDiasArt39 : Dias := ⟨30⟩
def plazoSilencioSolicitudExplotacionDiasArt39 : Dias := ⟨60⟩
def plazoMaxSuspensionExplotacionAniosArt39 : Anios := ⟨2⟩
def compensacionSuspensionSBUHaAnualArt39 : SBU := ⟨1⟩

def pasoAExplotacionValidoArt39
    (hectareasTotalesExplotacion : Nat)
    (diasSinResolucionDesdeSolicitud diasDesdeAmpliacion : Dias)
    (huboRequerimientoAmpliacion : Bool) : Bool × Bool :=
  let areaValida := decide (hectareasTotalesExplotacion ≥ 1 && hectareasTotalesExplotacion ≤ maxHectareasExplotacionConjuntasArt39)
  let silencioPositivo :=
    if huboRequerimientoAmpliacion then
      decide (diasDesdeAmpliacion.valor > plazoAmpliacionExplotacionDiasArt39.valor)
    else
      decide (diasSinResolucionDesdeSolicitud.valor > plazoSilencioSolicitudExplotacionDiasArt39.valor)
  (areaValida, silencioPositivo)

def suspensionInicioExplotacionValidaArt39
    (aniosSuspension : Anios) (hectareas : Nat) (sbuPagados : SBU) : Bool :=
  decide (aniosSuspension.valor ≥ 1 && aniosSuspension.valor ≤ plazoMaxSuspensionExplotacionAniosArt39.valor &&
          sbuPagados.cantidad == hectareas * compensacionSuspensionSBUHaAnualArt39.cantidad * aniosSuspension.valor)

/-- Art. 40 Ley de Minería: Contrato de Prestación de Servicios Mineros: 3 % (300 bps) de ventas
    transferido a GADs (45 % provincial, 35 % municipal, 20 % parroquial) o Fondo Común Amazónico. -/
def transferenciaVentasServiciosBpsArt40 : PuntosBase := ⟨300⟩
def cuotaGADProvincialServiciosBpsArt40 : PuntosBase := ⟨4500⟩
def cuotaGADMunicipalServiciosBpsArt40 : PuntosBase := ⟨3500⟩
def cuotaGADParroquialServiciosBpsArt40 : PuntosBase := ⟨2000⟩

def repartoTransferenciaServiciosGADArt40 (ventasCentavos : CentavosUSD) :
    CentavosUSD × CentavosUSD × CentavosUSD :=
  let total := aplicarPuntosBase ventasCentavos.valor transferenciaVentasServiciosBpsArt40
  ( ⟨aplicarPuntosBase total cuotaGADProvincialServiciosBpsArt40⟩
  , ⟨aplicarPuntosBase total cuotaGADMunicipalServiciosBpsArt40⟩
  , ⟨aplicarPuntosBase total cuotaGADParroquialServiciosBpsArt40⟩
  )

/-- Art. 41 Ley de Minería: suscripción de Contrato de Explotación en plazo de 6 meses; exige
    Licencia Ambiental y jurisdicción ecuatoriana o arbitraje latinoamericano. -/
def plazoSuscripcionContratoExplotacionMesesArt41 : Meses := ⟨6⟩

def contratoExplotacionValidoArt41
    (mesesDesdeResolucion : Meses) (tieneLicenciaAmbiental jurisdiccionEcOArbitrajeLatam : Bool) : Bool :=
  decide (mesesDesdeResolucion.valor ≤ plazoSuscripcionContratoExplotacionMesesArt41.valor) &&
  tieneLicenciaAmbiental && jurisdiccionEcOArbitrajeLatam

/-- Art. 42 Ley de Minería: informes semestrales auditados antes del 15 de enero y 15 de julio. -/
def diaCorteInformeSemestralArt42 : Nat := 15
def mesCorteSemestre1Art42 : Nat := 1
def mesCorteSemestre2Art42 : Nat := 7

def informeSemestralProduccionEnPlazoArt42 (mes dia : Nat) (semestreUno suscritoYAuditado : Bool) : Bool :=
  let mesLimite := if semestreUno then mesCorteSemestre1Art42 else mesCorteSemestre2Art42
  suscritoYAuditado &&
  decide (mes ≥ 1 && (mes < mesLimite || (mes == mesLimite && dia ≤ diaCorteInformeSemestralArt42)))

/-- Art. 43 Ley de Minería: aprovechamiento libre de residuos minero-metalúrgicos accesorios por el titular. -/
def titularPuedeAprovecharResiduoArt43 (_ : ResiduoMineroMetalurgicoArt43) (esTitularConcesionOPlanta : Bool) : Bool :=
  esTitularConcesionOPlanta

/-- Art. 44 Ley de Minería: residuos abandonados por título extinguido, planta vencida o sin operar
    2 años (salvo fuerza mayor comprobada antes del vencimiento) o propiedad indeterminada. -/
def plazoInactividadAbandonoAniosArt44 : Anios := ⟨2⟩

def residuosConsideradosAbandonadosArt44
    (tituloExtinguido autorizacionVencida propiedadIndeterminada fuerzaMayorComprobadaAntes : Bool)
    (aniosSinOperar : Anios) : Bool :=
  tituloExtinguido || autorizacionVencida || propiedadIndeterminada ||
  (!fuerzaMayorComprobadaAntes && decide (aniosSinOperar.valor ≥ plazoInactividadAbandonoAniosArt44.valor))

/-- Art. 45 Ley de Minería: plantas de beneficio: pequeña minería 10 t/día (solo trituración/molienda)
    o mínimo 50 t/día (con flotación/cianuración); Licencia Ambiental obligatoria; regalía 3 % (300 bps)
    sobre minerales recuperados de relaves ajenos. -/
def capacidadTrituracionPequenaMineriaTonArt45 : Nat := 10
def capacidadMinFlotacionPequenaMineriaTonArt45 : Nat := 50
def regaliaRelavesAjenosBpsArt45 : PuntosBase := ⟨300⟩

def plantaBeneficioPequenaMineriaValidaArt45
    (incluyeFlotacionOCianuracion : Bool) (capacidadTonDia : Nat) (tieneLicenciaAmbiental : Bool) : Bool :=
  tieneLicenciaAmbiental &&
  if incluyeFlotacionOCianuracion then decide (capacidadTonDia ≥ capacidadMinFlotacionPequenaMineriaTonArt45)
  else decide (capacidadTonDia == capacidadTrituracionPequenaMineriaTonArt45)

def calcularRegaliaRelavesAjenosCentavosArt45 (enajenacionCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase enajenacionCentavos.valor regaliaRelavesAjenosBpsArt45⟩

/-- Art. 46 Ley de Minería: exención de autorización del Art. 45 para plantas de concesionario que
    traten exclusivamente minerales propios. -/
def plantaConcesionarioExentaAutorizacionArt46 (trataSoloMineralesDeSuConcesion : Bool) : Bool :=
  trataSoloMineralesDeSuConcesion

/-- Art. 47 Ley de Minería: presentación de informe semestral de actividades de plantas al Ministerio Sectorial. -/
def informeSemestralPlantaCumplidoArt47 (presentadoConProduccionYResultados : Bool) : Bool :=
  presentadoConProduccionYResultados

/-- Art. 49 Ley de Minería: libre comercialización salvo oro de pequeña minería y minería artesanal,
    que comercializa el Banco Central del Ecuador o agentes autorizados. -/
def comercializacionOroPermitidaArt49
    (esOroPequenaOArtesanal comercializaBCEOAutorizado : Bool) : Bool :=
  !esOroPequenaOArtesanal || comercializaBCEOAutorizado

/-- Art. 50 Ley de Minería: exigencia de licencia de comercialización o exportación salvo
    comercialización interna de no metálicas y artesanos de joyería. -/
def requiereLicenciaComercializacionArt50
    (esTitularConcesionPropia esComercializacionInternaNoMetalica esArtesanoJoyeria : Bool) : Bool :=
  !esTitularConcesionPropia && !esComercializacionInternaNoMetalica && !esArtesanoJoyeria

/-- Art. 51 Ley de Minería: vigencia de licencias de comercialización por períodos de 3 años,
    intransferibles y renovables. -/
def vigenciaLicenciaComercializacionAniosArt51 : Anios := ⟨3⟩

def licenciaComercializacionVigenteArt51 (aniosDesdeEmision : Anios) (transferidaATercero : Bool) : Bool :=
  !transferidaATercero &&
  decide (aniosDesdeEmision.valor ≤ vigenciaLicenciaComercializacionAniosArt51.valor)

/-- Art. 52 Ley de Minería: inscripción obligatoria en Registro de Comercializadores y Exportadores ARCOM. -/
def registroComercializadorARCOMValidoArt52 (inscritoEnRegistroARCOM : Bool) : Bool :=
  inscritoEnRegistroARCOM

/-- Art. 53 Ley de Minería: deberes de comercializadores (agente de retención, declaraciones, informe semestral). -/
def obligacionesComercializadorCumplidasArt53
    (actuaAgenteRetencion declaraRetenciones enviaInformeSemestral : Bool) : Bool :=
  actuaAgenteRetencion && declaraRetenciones && enviaInformeSemestral

/-- Art. 54 Ley de Minería: cancelación de licencia de comercialización por incumplimiento del Art. 53. -/
def procedeCancelacionLicenciaArt54 (incumplioObligacionesArt53 : Bool) : Bool :=
  incumplioObligacionesArt53

/-- Art. 55 Ley de Minería: comercio clandestino por falta de licencia en minerales ajenos o venta a no autorizados. -/
def incurreEnComercioClandestinoArt55
    (comerciaMineralesAjenosSinLicencia vendeMetalicosANoAutorizado : Bool) : Bool :=
  comerciaMineralesAjenosSinLicencia || vendeMetalicosANoAutorizado

/-- Art. 56 Ley de Minería: explotación ilegal por operar sin título o permiso legal. -/
def incurreEnExplotacionIlegalArt56 (tieneTituloOPermisoLegal : Bool) : Bool :=
  !tieneTituloOPermisoLegal

/-- Art. 57 Ley de Minería: multa de 200 a 500 RBU por minería ilegal, pagadera en término de 5 días
    desde que la resolución cause estado. -/
def multaMinMineriaIlegalSBUArt57 : SBU := ⟨200⟩
def multaMaxMineriaIlegalSBUArt57 : SBU := ⟨500⟩
def terminoPagoMultaMineraDiasArt57 : Dias := ⟨5⟩

def multaMineriaIlegalValidaArt57 (multaSBU : SBU) (diasPago : Dias) : Bool :=
  decide (multaSBU.cantidad ≥ multaMinMineriaIlegalSBUArt57.cantidad &&
          multaSBU.cantidad ≤ multaMaxMineriaIlegalSBUArt57.cantidad &&
          diasPago.valor ≤ terminoPagoMultaMineraDiasArt57.valor)

/-- Art. 57 innum. 1 Ley de Minería: caducidad y multas del Art. 57 al titular que permita
    actividades mineras ilegales de terceros no autorizados o sin licencia ambiental. -/
def sancionTitularPermiteIlegalArt57Innum1 (permiteTerceroSinAutorizacionOLicenciaAmbiental : Bool) : Bool :=
  permiteTerceroSinAutorizacionOLicenciaAmbiental

/-- Art. 58 Ley de Minería: suspensión de actividades mineras ordenada exclusivamente por el Ministro
    Sectorial mediante resolución motivada; y suspensión del plazo concesional por fuerza mayor. -/
def suspensionActividadesMinerasValidaArt58
    (ordenadaPorMinistroSectorial resolucionMotivada causalLegalOAmbiental : Bool) : Bool :=
  ordenadaPorMinistroSectorial && resolucionMotivada && causalLegalOAmbiental

/-- Art. 59 Ley de Minería: derecho de instalación dentro de la concesión sujeto a normativa
    ambiental y acuerdo superficial o servidumbre. -/
def instalacionEnConcesionPermitidaArt59 (cumpleNormaAmbiental acuerdoSuperficialOServidumbre : Bool) : Bool :=
  cumpleNormaAmbiental && acuerdoSuperficialOServidumbre

/-- Art. 60 Ley de Minería: permiso obligatorio de la Autoridad Única del Agua. -/
def aprovechamientoAguaMineraValidoArt60 (permisoAutoridadUnicaAgua : Bool) : Bool :=
  permisoAutoridadUnicaAgua

/-- Art. 61 Ley de Minería: estudio técnico aprobado y descarga de aguas alumbradas dentro de
    límites ambientales permisibles. -/
def usoYDescargaAguasAlumbradasValidoArt61
    (estudioTecnicoAprobado autorizacionUsoAgua descargaDentroLimitesAmbientales : Bool) : Bool :=
  estudioTecnicoAprobado && autorizacionUsoAgua && descargaDentroLimitesAmbientales

/-- Art. 62 Ley de Minería: prohibición de internación y admisibilidad de denuncia ante ARCOM con
    título de concesión y certificado actualizado de pago de patentes. -/
def denunciaInternacionAdmisibleArt62 (adjuntaTituloConcesion adjuntaCertificadoPatentesAlDia : Bool) : Bool :=
  adjuntaTituloConcesion && adjuntaCertificadoPatentesAlDia

/-- Art. 63 Ley de Minería: otorgamiento de amparo administrativo por ARCOM ante perturbación o invasión. -/
def procedeAmparoAdministrativoArt63 (denunciaPerturbacionOInvasion esTitularOPoseedorLegal : Bool) : Bool :=
  denunciaPerturbacionOInvasion && esTitularOPoseedorLegal

/-- Art. 64 Ley de Minería: plazo máximo de 3 días para abandono por ocupante ilegal bajo prevención de desalojo. -/
def plazoAbandonoAmparoDiasArt64 : Dias := ⟨3⟩

def ordenDesalojoAmparoProcedeArt64 (diasTranscurridos : Dias) (abandonoArea : Bool) : Bool :=
  !abandonoArea && decide (diasTranscurridos.valor > plazoAbandonoAmparoDiasArt64.valor)

/-- Art. 65 Ley de Minería: sanción de multa de 200 SBU y decomiso por invasión de áreas mineras. -/
def multaInvasionMineraSBUArt65 : SBU := ⟨200⟩

def sancionInvasorMineroValidaArt65 (multaImpuestaSBU : SBU) (decomisoAplicado : Bool) : Bool :=
  decomisoAplicado && decide (multaImpuestaSBU.cantidad == multaInvasionMineraSBUArt65.cantidad)

/-- Art. 66 Ley de Minería: oposición de titulares por superposición frente a nuevos pedidos. -/
def procedeOposicionSuperposicionArt66 (existeSuperposicionConConcesion : Bool) : Bool :=
  existeSuperposicionConConcesion

/-- Art. 66.1 Ley de Minería: Clústeres Mineros Integrales sin subsidio de combustibles y con
    explosivos justificados sin comprometer seguridad pública. -/
def clusterMineroYHabilitantesValidosArt66_1
    (declaradoPorMinisterioSectorial combustibleSinSubsidio explosivosJustificadosYSeguros : Bool) : Bool :=
  declaradoPorMinisterioSectorial && combustibleSinSubsidio && explosivosJustificadosYSeguros

/-- Art. 66.2 Ley de Minería: facilitación administrativa sin generar derechos adquiridos ni exoneraciones automáticas. -/
def facilitacionInversionValidaArt66_2 (cumpleNormativaVigente generaExoneracionAutomatica : Bool) : Bool :=
  cumpleNormativaVigente && !generaExoneracionAutomatica

/-- Art. 66.3 Ley de Minería: Áreas Mineras con Protección de Seguridad Estratégica por acto
    motivado; intervención de FFAA no sustituye obligaciones de seguridad industrial del titular. -/
def proteccionSeguridadEstrategicaValidaArt66_3
    (actoAdministrativoMotivado mantieneResponsabilidadTitular : Bool) : Bool :=
  actoAdministrativoMotivado && mantieneResponsabilidadTitular

/-- Art. 67 Ley de Minería: reparto del 15 % de utilidades mineras:
    - General: 3 % (300 bps) trabajadores y 12 % (1200 bps) Estado/GADs (o Fondo Amazónico)
    - Pequeña minería: 10 % (1000 bps) trabajadores y 5 % (500 bps) Estado/GADs. -/
def utilidadesTrabajadoresGeneralBpsArt67 : PuntosBase := ⟨300⟩
def utilidadesEstadoGeneralBpsArt67 : PuntosBase := ⟨1200⟩
def utilidadesTrabajadoresPequenaBpsArt67 : PuntosBase := ⟨1000⟩
def utilidadesEstadoPequenaBpsArt67 : PuntosBase := ⟨500⟩

def repartoUtilidadesMinerasCentavosArt67
    (esPequenaMineria : Bool) (utilidadNetaCentavos : CentavosUSD) : CentavosUSD × CentavosUSD :=
  if esPequenaMineria then
    ( ⟨aplicarPuntosBase utilidadNetaCentavos.valor utilidadesTrabajadoresPequenaBpsArt67⟩
    , ⟨aplicarPuntosBase utilidadNetaCentavos.valor utilidadesEstadoPequenaBpsArt67⟩
    )
  else
    ( ⟨aplicarPuntosBase utilidadNetaCentavos.valor utilidadesTrabajadoresGeneralBpsArt67⟩
    , ⟨aplicarPuntosBase utilidadNetaCentavos.valor utilidadesEstadoGeneralBpsArt67⟩
    )

/-- Art. 68 Ley de Minería: seguridad ocupacional, campamentos aprobados y reglamento interno vigente. -/
def seguridadOcupacionalMineraCumplidaArt68
    (campamentosAprobados reglamentoSaludOcupacionalVigente : Bool) : Bool :=
  campamentosAprobados && reglamentoSaludOcupacionalVigente

/-- Art. 69 Ley de Minería: prohibición de trabajo de niños, niñas y adolescentes (Art. 46.2 CRE):
    primera vez multa reglamentaria; reincidencia caducidad de concesión, contrato o permiso. -/
def caducidadPorTrabajoInfantilArt69 (huboTrabajoInfantil esReincidencia : Bool) : Bool :=
  huboTrabajoInfantil && esReincidencia

/-- Art. 70 Ley de Minería: minimización de daños y resarcimiento obligatorio. -/
def cumplimientoTecnicoAmbientalArt70 (minimizaDanos resarcePerjuicios : Bool) : Bool :=
  minimizaDanos && resarcePerjuicios

/-- Art. 71 Ley de Minería: conservación obligatoria de hitos demarcatorios. -/
def conservacionHitosCumplidaArt71 (hitosConservados : Bool) : Bool :=
  hitosConservados

/-- Art. 72 Ley de Minería: prohibición de alterar, trasladar o derribar hitos demarcatorios bajo
    multa de 100 RBU. -/
def multaAlteracionHitosSBUArt72 : SBU := ⟨100⟩

def sancionAlteracionHitosValidaArt72 (multaImpuestaSBU : SBU) : Bool :=
  decide (multaImpuestaSBU.cantidad == multaAlteracionHitosSBUArt72.cantidad)

/-- Art. 73 Ley de Minería: llevanza de registros técnicos/contables y acceso a funcionarios autorizados. -/
def registrosYAccesoMineroCumplidosArt73 (mantieneRegistros facilitaAccesoAutorizado : Bool) : Bool :=
  mantieneRegistros && facilitaAccesoAutorizado

/-- Art. 74 Ley de Minería: deber de permitir inspecciones oficiales sin obstaculización. -/
def inspeccionMineraPermitidaArt74 (permiteInspeccionNoObstaculiza : Bool) : Bool :=
  permiteInspeccionNoObstaculiza

/-- Art. 75 Ley de Minería: cuota mínima del 80 % (8000 bps) de personal ecuatoriano en operaciones. -/
def cuotaMinimaPersonalNacionalBpsArt75 : PuntosBase := ⟨8000⟩

def cumpleCuotaPersonalEcuatorianoArt75 (totalPersonal personalEcuatoriano : Nat) : Bool :=
  totalPersonal > 0 &&
  decide (personalEcuatoriano * 10000 ≥ totalPersonal * cuotaMinimaPersonalNacionalBpsArt75.valor)

/-- Art. 76 Ley de Minería: programas permanentes de capacitación comunicados periódicamente. -/
def capacitacionPermanenteCumplidaArt76 (mantieneProgramas comunicaAlMinisterio : Bool) : Bool :=
  mantieneProgramas && comunicaAlMinisterio

/-- Art. 77 Ley de Minería: contratación local preferente y acogida a pasantías estudiantiles. -/
def vinculacionLocalYPasantiasCumplidaArt77 (priorizaLocales acogePasantiasARCOM : Bool) : Bool :=
  priorizaLocales && acogePasantiasARCOM

/-- Art. 78 Ley de Minería: autorización ambiental previa, garantías vigentes y primera auditoría
    ambiental al 1 año; autorización única en pequeña/artesanal simultánea o por fase en las demás. -/
def plazoPrimeraAuditoriaAmbientalAniosArt78 : Anios := ⟨1⟩

def cumplimientoAmbientalPorFaseArt78
    (tieneAutorizacionPorFase garantíasVigentes : Bool) (aniosPrimeraAuditoria : Anios) : Bool :=
  tieneAutorizacionPorFase && garantíasVigentes &&
  decide (aniosPrimeraAuditoria.valor ≥ 1 && aniosPrimeraAuditoria.valor ≤ plazoPrimeraAuditoriaAmbientalAniosArt78.valor)

/-- Art. 79 Ley de Minería: devolución de aguas al cauce dentro de límites permisibles y recirculación permanente. -/
def manejoYRecirculacionAguaValidoArt79 (devuelveEnLimitesPermisibles mantieneRecirculacion : Bool) : Bool :=
  devuelveEnLimitesPermisibles && mantieneRecirculacion

/-- Art. 80 Ley de Minería: revegetación y reforestación preferentemente con especies nativas. -/
def reforestacionObligatoriaCumplidaArt80 (retiroCapaVegetalOArboles ejecutoReforestacion : Bool) : Bool :=
  !retiroCapaVegetalOArboles || ejecutoReforestacion

/-- Art. 81 Ley de Minería: depósitos técnicos para residuos y prohibición de descarga a ríos o lagunas. -/
def depositoResiduosSeguroArt81 (infraestructuraTecnica descargaNoTratadaACauces : Bool) : Bool :=
  infraestructuraTecnica && !descargaNoTratadaACauces

/-- Art. 82 Ley de Minería: inventario y monitoreo de flora y fauna en estudios y planes ambientales. -/
def estudioFloraFaunaIncluidoArt82 (incluyeFloraYFauna incluyeMonitoreoYMitigacion : Bool) : Bool :=
  incluyeFloraYFauna && incluyeMonitoreoYMitigacion

/-- Art. 83 Ley de Minería: cumplimiento constitucional y ambiental en manejo de desechos y emisiones. -/
def manejoDesechosYEmisionesValidoArt83 (cumpleNormativaAmbiental : Bool) : Bool :=
  cumpleNormativaAmbiental

/-- Art. 84 Ley de Minería: medidas de protección del ecosistema en todas las fases mineras. -/
def proteccionEcosistemaTodasFasesArt84 (aplicaMedidasProteccion : Bool) : Bool :=
  aplicaMedidasProteccion

/-- Art. 85 Ley de Minería: presentación del Plan de Cierre de Operaciones Definitivo dentro de los
    2 años previos a la finalización prevista del proyecto. -/
def plazoPrevioPlanCierreDefinitivoAniosArt85 : Anios := ⟨2⟩

def planCierreDefinitivoEnPlazoArt85 (aniosPreviosAFinalizacion : Anios) (incluyeGarantias : Bool) : Bool :=
  incluyeGarantias &&
  decide (aniosPreviosAFinalizacion.valor ≥ plazoPrevioPlanCierreDefinitivoAniosArt85.valor)

/-- Art. 86 Ley de Minería: competencia ambiental del Ministerio del Ambiente y sanciones administrativas
    del Ministerio Sectorial. -/
def sancionAmbientalMineraCompetenteArt86 (autoridadAmbientalEsMAE sancionPorMinisterioSectorial : Bool) : Bool :=
  autoridadAmbientalEsMAE && sancionPorMinisterioSectorial

/-- Art. 86 innum. 1 Ley de Minería: prohibición del uso de mercurio en actividades mineras bajo sanción
    de revocatoria del derecho minero. -/
def actividadMineraLibreDeMercurioArt86Innum1 (usaMercurio : Bool) : Bool :=
  !usaMercurio

/-- Art. 87 Ley de Minería: consulta social indelegable a privados; si hay oposición mayoritaria,
    requiere resolución motivada del Ministro Sectorial. -/
def consultaSocialMineraValidaArt87
    (ejecutadaPorEstado oposicionMayoritaria resolucionMotivadaMinistro : Bool) : Bool :=
  ejecutadaPorEstado && (!oposicionMayoritaria || resolucionMotivadaMinistro)

/-- Art. 88 Ley de Minería: transparencia sobre impactos y libre acceso a estudios ambientales y sociales. -/
def transparenciaImpactosMinerosCumplidaArt88 (informaImpactos libreAccesoEstudios : Bool) : Bool :=
  informaImpactos && libreAccesoEstudios

/-- Art. 89 Ley de Minería: participación ciudadana en todas las fases mineras. -/
def participacionCiudadanaTodasFasesArt89 (incorporadaEnFaseActual : Bool) : Bool :=
  incorporadaEnFaseActual

/-- Art. 90 Ley de Minería: consulta previa especial obligatoria en tierras y territorios ancestrales (Art. 398 CRE). -/
def consultaTerritoriosAncestralesCumplidaArt90 (enTerritorioAncestral ejecutoConsultaEspecial : Bool) : Bool :=
  !enTerritorioAncestral || ejecutoConsultaEspecial

/-- Art. 91 Ley de Minería: acción popular ambiental y medidas precautorias ante duda científica de daño. -/
def medidasPrecautoriasAmbientalesArt91 (certidumbreODudaDano adoptoMedidasProtectorasYComprobacion : Bool) : Bool :=
  !certidumbreODudaDano || adoptoMedidasProtectorasYComprobacion

/-- Art. 92 Ley de Minería: pago semestral de regalías en marzo (mes 3) y septiembre (mes 9); abono del
    2 % (200 bps) en comercialización de minerales metálicos, salvo contrato con regalías anticipadas. -/
def mesPagoRegaliaSemestre1Art92 : Meses := ⟨3⟩
def mesPagoRegaliaSemestre2Art92 : Meses := ⟨9⟩
def abonoRegaliaComercializacionBpsArt92 : PuntosBase := ⟨200⟩

def mesPagoRegaliaValidoArt92 (mesPago : Meses) : Bool :=
  decide (mesPago.valor == mesPagoRegaliaSemestre1Art92.valor ||
          mesPago.valor == mesPagoRegaliaSemestre2Art92.valor)

def abonoRegaliaComercializacionCentavosArt92
    (tieneContratoRegaliaAnticipada : Bool) (valorTransaccionCentavos : CentavosUSD) : CentavosUSD :=
  if tieneContratoRegaliaAnticipada then ⟨0⟩
  else ⟨aplicarPuntosBase valorTransaccionCentavos.valor abonoRegaliaComercializacionBpsArt92⟩

/-- Art. 94 Ley de Minería: permiso obligatorio de ingreso a colindantes ante peligro de daño,
    reparación de derrumbes o sospecha de internación. -/
def permisoIngresoColindanteObligatorioArt94
    (peligroDano reparacionDerrumbe sospechaInternacion : Bool) : Bool :=
  peligroDano || reparacionDerrumbe || sospechaInternacion

/-- Art. 95 Ley de Minería: desagüe total obligatorio de aguas acumuladas en plazo máximo de 48 horas. -/
def plazoDesagueColindanteHorasArt95 : Horas := ⟨48⟩

def desagueColindanteEnPlazoArt95 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoDesagueColindanteHorasArt95.valor)

/-- Art. 96 Ley de Minería: aprovechamiento de aguas subterráneas alumbradas abandonadas por quien las alumbró. -/
def aprovechamientoAguasAlumbradasPermitidoArt96 (dejoDeServirseQuienAlumbro cumpleNormaHidrica : Bool) : Bool :=
  dejoDeServirseQuienAlumbro && cumpleNormaHidrica

/-- Art. 97 Ley de Minería: internación no consentida obliga a paralizar, pagar minerales deducidos costos e indemnizar. -/
def responsabilidadInternacionNoConsentidaArt97 (tienePermisoColindante : Bool) : Bool :=
  !tienePermisoColindante

/-- Art. 98 Ley de Minería: reconocimiento de denuncia de internación ante ARCOM y suspensión en zona de litigio. -/
def procedimientoDenunciaInternacionValidoArt98 (reconocidaAnteARCOM suspendioZonaLitigio : Bool) : Bool :=
  reconocidaAnteARCOM && suspendioZonaLitigio

/-- Art. 99 Ley de Minería: presunción de hecho de internación dolosa si excede 20 metros desde el límite
    o si continúan labores tras suspensión de ARCOM; pago sin deducción de costos. -/
def distanciaInternacionDolosaMetrosArt99 : Nat := 20

def esInternacionDolosaArt99 (metrosExcesoDesdeLimite : Nat) (continuoTrasSuspensionARCOM : Bool) : Bool :=
  continuoTrasSuspensionARCOM || decide (metrosExcesoDesdeLimite > distanciaInternacionDolosaMetrosArt99)

/-- Art. 100 Ley de Minería: servidumbres legales mineras y pago obligatorio por uso, goce y daños en ocupación. -/
def servidumbreMineraValidaArt100
    (tipo : TipoServidumbreMineraArt100) (pagoUsoGoceYDanosAcordadoOFijadoARCOM : Bool) : Bool :=
  match tipo with
  | .ocupacionConIndemnizacionYUsufructo => pagoUsoGoceYDanosAcordadoOFijadoARCOM
  | _ => true

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque01 (100/100 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .no_operativa, resumen := "Objeto general de la Ley de Minería sobre delegación y relaciones jurídicas mineras.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Cláusula de supletoriedad normativa del ordenamiento jurídico ecuatoriano.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_determinista, resumen := "Atribución presidencial de política minera y ejecución a cargo del Ministerio Sectorial.", funcionesAsociadas := ["politicaMineraEjecutivaValidaArt4"] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Estructura orgánica del sector minero (Ministerio, ARCOM, INIGEMM, ENAMI, municipalidades).", funcionesAsociadas := ["OrganoSectorMineroArt5", "esOrganoEstructuraMineraArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Rectoría, planificación territorial y fomento a la minería artesanal y pequeña minería.", funcionesAsociadas := ["rectoriaYPlanificacionMineraArt6"] }
  , { unidadId := "art-7", categoria := .definicion, resumen := "Enumeración taxativa de atribuciones del Ministerio Sectorial.", funcionesAsociadas := ["AtribucionMinisterioSectorialArt7", "atribucionMinisterioSectorialValidaArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Naturaleza y potestad de vigilancia, auditoría, intervención y control de la ARCOM.", funcionesAsociadas := ["controlARCOMCompetenteArt8"] }
  , { unidadId := "art-9", categoria := .regla_derrotable, resumen := "Atribuciones de ARCOM condicionadas a delegación expresa y vigente del Ministerio Sectorial.", funcionesAsociadas := ["ejercicioAtribucionControlValidoArt9"] }
  , { unidadId := "art-10", categoria := .definicion, resumen := "Creación y competencias de investigación geológico-minero-metalúrgica del INIGEMM.", funcionesAsociadas := ["CompetenciaINIGEMMArt10", "competenciaINIGEMMAplicaArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Integración del Directorio de la ARCOM por 3 miembros sin relación de dependencia.", funcionesAsociadas := ["miembrosDirectorioARCOMArt11", "directorioARCOMValidoArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Naturaleza pública y capacidad asociativa de la Empresa Nacional Minera bajo LOEP.", funcionesAsociadas := ["asociacionENAMIValidaArt12"] }
  , { unidadId := "art-13", categoria := .regla_derrotable, resumen := "Sujeción de servidores al régimen general de servicio público salvo ENAMI.", funcionesAsociadas := ["sujetoARegimenServicioPublicoGeneralArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Sometimiento a leyes y tribunales nacionales y al Art. 422 CRE para extranjeros.", funcionesAsociadas := ["sometimientoJurisdiccionNacionalArt14"] }
  , { unidadId := "art-15", categoria := .regla_derrotable, resumen := "Declaratoria de utilidad pública minera y servidumbres sujetas al Art. 407 CRE.", funcionesAsociadas := ["servidumbreUtilidadPublicaProcedeArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Dominio estatal inalienable del subsuelo e independencia de la propiedad superficial.", funcionesAsociadas := ["dominioEstatalSubsueloIndependienteArt16"] }
  , { unidadId := "art-17", categoria := .definicion, resumen := "Definición de derechos mineros emanados de títulos, contratos, licencias y autorizaciones.", funcionesAsociadas := ["TipoDerechoMineroArt17", "esDerechoMineroReconocidoArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Capacidad y requisitos legales de los sujetos de derecho minero.", funcionesAsociadas := ["sujetoDerechoMineroHabilitadoArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Exigencia de domicilio legal en Ecuador e igualdad de trato para titulares extranjeros.", funcionesAsociadas := ["titularExtranjeroDomiciliadoArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Prohibiciones de otorgamiento por conflicto de interés y parentesco hasta 4to/2do grado.", funcionesAsociadas := ["maxGradoConsanguinidadInhabilArt20", "maxGradoAfinidadInhabilArt20", "incurreEnInhabilidadConcesionArt20"] }
  , { unidadId := "art-21", categoria := .definicion, resumen := "Clasificación de actores de la actividad minera nacional con igualdad de garantías.", funcionesAsociadas := ["ActorActividadMineraArt21", "gozaGarantiasYProteccionEstatalArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Régimen jurídico de derechos mineros de ENAMI (Art. 316 CRE) y privados asociados.", funcionesAsociadas := ["regimenENAMIYMixtasValidoArt22"] }
  , { unidadId := "art-23", categoria := .regla_derrotable, resumen := "Designación de interventor por ARCOM y rechazo sancionado de denuncias infundadas.", funcionesAsociadas := ["procedeIntervencionARCOMArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Áreas Mineras Especiales por máximo 4 años y preferencia de 4 años para ENAMI.", funcionesAsociadas := ["plazoMaxAreaMineraEspecialAniosArt24", "plazoPreferenciaENAMIAniosArt24", "vigenciaAreaEspecialValidaArt24", "preferenciaENAMIActivaArt24"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Actos previos obligatorios (ambiente, agua, declaración) y silencio favorable en 30 días.", funcionesAsociadas := ["terminoPronunciamientoBienesPublicosDiasArt26", "actosPreviosEjecucionMineraCumplidosArt26", "silencioFavorableBienesPublicosArt26"] }
  , { unidadId := "art-27", categoria := .definicion, resumen := "Fases de la actividad minera y obligación transversal de reparación ambiental.", funcionesAsociadas := ["FaseActividadMineraArt27", "faseRequiereReparacionAmbientalArt27"] }
  , { unidadId := "art-28", categoria := .regla_derrotable, resumen := "Libre prospección minera salvo zonas excluidas y cumplimiento del Art. 26.", funcionesAsociadas := ["prospeccionLibrePermitidaArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Subasta y remate público metálico, exclusividad de pequeña minería y prohibición extranjera en artesanal.", funcionesAsociadas := ["participacionOtorgamientoMetalicoValidaArt29"] }
  , { unidadId := "art-31", categoria := .regla_mixta, resumen := "Contenido exclusivo del título minero sujeto al Art. 26 y exclusión de subasta en no metálicos.", funcionesAsociadas := ["ejercicioTituloMineroValidoArt31", "requiereSubastaORemateArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Hectárea minera (100 m por lado) y límites entre 1 y 5.000 hectáreas por concesión.", funcionesAsociadas := ["ladoHectareaMineraMetrosArt32", "minHectareasConcesionArt32", "maxHectareasConcesionArt32", "extensionConcesionValidaArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Derecho no reembolsable de 5 RBU y comprobante obligatorio por solicitud de concesión.", funcionesAsociadas := ["derechoTramiteSolicitudSBUArt33", "solicitudConcesionAdmisibleArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Patente anual de conservación (2,5 % / 5 % / 10 % / 2 % RBU/ha) hasta marzo; primer pago en 30 días.", funcionesAsociadas := ["mesLimitePatenteAnualArt34", "terminoPrimerPagoPatenteDiasArt34", "anioCortePatenteExploracionArt34", "patenteExploracionInicialBpsArt34", "patenteExploracionAvanzadaBpsArt34", "patenteExplotacionBpsArt34", "patentePequenaMineriaBpsArt34", "calcularPatenteAnualCentavosArt34", "pagoPatenteEnTiempoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Límite de 5.000 ha contiguas por concesión y calificación de demasías menores a 1 ha.", funcionesAsociadas := ["maxHectareasContiguasArt35", "concesionContiguaEnLimiteArt35", "calificaComoDemasiaArt35"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Plazo de exploración hasta 15 años (4 años inicial y 11 años avanzada/evaluación).", funcionesAsociadas := ["maxExploracionTotalAniosArt37", "maxExploracionInicialAniosArt37", "maxExploracionAvanzadaAniosArt37", "exploracionTotalEnPlazoArt37", "plazosExploracionValidosArt37"] }
  , { unidadId := "art-38", categoria := .regla_derrotable, resumen := "Informe anual hasta marzo y compensación para evitar caducidad desde 80 % de inversión mínima.", funcionesAsociadas := ["mesLimiteInformeExploracionArt38", "inversionMinimaEvitaCaducidadBpsArt38", "evitaCaducidadExploracionArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Paso a explotación (5.000 ha, silencio positivo 60/30 días) y suspensión 2 años con 1 RBU/ha.", funcionesAsociadas := ["maxHectareasExplotacionConjuntasArt39", "plazoAmpliacionExplotacionDiasArt39", "plazoSilencioSolicitudExplotacionDiasArt39", "plazoMaxSuspensionExplotacionAniosArt39", "compensacionSuspensionSBUHaAnualArt39", "pasoAExplotacionValidoArt39", "suspensionInicioExplotacionValidaArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Contrato de prestación de servicios y transferencia del 3 % de ventas a GADs (45/35/20).", funcionesAsociadas := ["transferenciaVentasServiciosBpsArt40", "cuotaGADProvincialServiciosBpsArt40", "cuotaGADMunicipalServiciosBpsArt40", "cuotaGADParroquialServiciosBpsArt40", "repartoTransferenciaServiciosGADArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Contrato de explotación minera en 6 meses, Licencia Ambiental previa y fuero judicial/latinoamericano.", funcionesAsociadas := ["plazoSuscripcionContratoExplotacionMesesArt41", "contratoExplotacionValidoArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Informes semestrales auditados de producción antes del 15 de enero y 15 de julio.", funcionesAsociadas := ["diaCorteInformeSemestralArt42", "mesCorteSemestre1Art42", "mesCorteSemestre2Art42", "informeSemestralProduccionEnPlazoArt42"] }
  , { unidadId := "art-43", categoria := .definicion, resumen := "Definición de residuos minero-metalúrgicos accesorios de libre aprovechamiento por el titular.", funcionesAsociadas := ["ResiduoMineroMetalurgicoArt43", "titularPuedeAprovecharResiduoArt43"] }
  , { unidadId := "art-44", categoria := .regla_derrotable, resumen := "Residuos abandonados tras 2 años de inactividad de planta salvo fuerza mayor previa.", funcionesAsociadas := ["plazoInactividadAbandonoAniosArt44", "residuosConsideradosAbandonadosArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Autorización de plantas (10 t/día o 50 t/día en pequeña minería), Licencia Ambiental y regalía 3 % de relaves.", funcionesAsociadas := ["capacidadTrituracionPequenaMineriaTonArt45", "capacidadMinFlotacionPequenaMineriaTonArt45", "regaliaRelavesAjenosBpsArt45", "plantaBeneficioPequenaMineriaValidaArt45", "calcularRegaliaRelavesAjenosCentavosArt45"] }
  , { unidadId := "art-46", categoria := .regla_derrotable, resumen := "Exención de autorización del Art. 45 cuando la planta procesa solo minerales de la propia concesión.", funcionesAsociadas := ["plantaConcesionarioExentaAutorizacionArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Obligación de presentar informes semestrales de actividades de plantas de beneficio, fundición y refinación.", funcionesAsociadas := ["informeSemestralPlantaCumplidoArt47"] }
  , { unidadId := "art-48", categoria := .no_operativa, resumen := "Remisión normativa pura a los Títulos III y IV respecto de titulares de plantas.", funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .regla_derrotable, resumen := "Libre comercialización minera salvo oro de pequeña minería y artesanal reservado al BCE.", funcionesAsociadas := ["comercializacionOroPermitidaArt49"] }
  , { unidadId := "art-50", categoria := .regla_derrotable, resumen := "Licencia de comercialización/exportación y excepciones para venta interna no metálica y joyería artesanal.", funcionesAsociadas := ["requiereLicenciaComercializacionArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Vigencia de licencias de comercialización por 3 años, intransferibles y renovables.", funcionesAsociadas := ["vigenciaLicenciaComercializacionAniosArt51", "licenciaComercializacionVigenteArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Registro de Comercializadores y Exportadores a cargo de la ARCOM.", funcionesAsociadas := ["registroComercializadorARCOMValidoArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Deberes de comercializadores autorizados: retención, declaraciones e informe semestral.", funcionesAsociadas := ["obligacionesComercializadorCumplidasArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Cancelación de licencia de comercialización por incumplimiento del Art. 53.", funcionesAsociadas := ["procedeCancelacionLicenciaArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Tipificación administrativa del comercio clandestino de sustancias minerales.", funcionesAsociadas := ["incurreEnComercioClandestinoArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Tipificación de explotación ilegal de sustancias minerales sin título o permiso.", funcionesAsociadas := ["incurreEnExplotacionIlegalArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Multa de 200 a 500 RBU en término de 5 días, decomiso y restauración por minería ilegal.", funcionesAsociadas := ["multaMinMineriaIlegalSBUArt57", "multaMaxMineriaIlegalSBUArt57", "terminoPagoMultaMineraDiasArt57", "multaMineriaIlegalValidaArt57"] }
  , { unidadId := "art-57-innum-1", categoria := .regla_determinista, resumen := "Sanciones y caducidad al titular que permita minería ilegal de terceros o sin licencia ambiental.", funcionesAsociadas := ["sancionTitularPermiteIlegalArt57Innum1"] }
  , { unidadId := "art-58", categoria := .regla_mixta, resumen := "Suspensión de actividades mineras ordenada exclusivamente por el Ministro Sectorial mediante resolución motivada.", funcionesAsociadas := ["suspensionActividadesMinerasValidaArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Instalación de infraestructura dentro de la concesión sujeta a normativa ambiental y acuerdo superficial.", funcionesAsociadas := ["instalacionEnConcesionPermitidaArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Permiso previo obligatorio de la Autoridad Única del Agua para aprovechamiento hídrico minero.", funcionesAsociadas := ["aprovechamientoAguaMineraValidoArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Estudio técnico hídrico aprobado y descarga ambientalmente conforme de aguas alumbradas.", funcionesAsociadas := ["usoYDescargaAguasAlumbradasValidoArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Prohibición de internación y requisitos de admisibilidad de denuncia ante ARCOM.", funcionesAsociadas := ["denunciaInternacionAdmisibleArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Amparo administrativo otorgado por ARCOM ante internación, despojo o invasión.", funcionesAsociadas := ["procedeAmparoAdministrativoArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Plazo máximo de 3 días para abandono de área en amparo y orden policial de desalojo.", funcionesAsociadas := ["plazoAbandonoAmparoDiasArt64", "ordenDesalojoAmparoProcedeArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Sanción de 200 SBU y decomiso por invasión de áreas mineras especiales, concesionadas o artesanales.", funcionesAsociadas := ["multaInvasionMineraSBUArt65", "sancionInvasorMineroValidaArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Oposición de titulares concesionarios por superposición frente a nuevas solicitudes.", funcionesAsociadas := ["procedeOposicionSuperposicionArt66"] }
  , { unidadId := "art-66-1", categoria := .regla_determinista, resumen := "Clústeres Mineros Integrales bajo rectoría ministerial, sin subsidio de combustibles y control de explosivos.", funcionesAsociadas := ["clusterMineroYHabilitantesValidosArt66_1"] }
  , { unidadId := "art-66-2", categoria := .regla_determinista, resumen := "Facilitación administrativa de inversiones mineras sin derechos adquiridos ni exoneraciones automáticas.", funcionesAsociadas := ["facilitacionInversionValidaArt66_2"] }
  , { unidadId := "art-66-3", categoria := .regla_determinista, resumen := "Áreas Mineras con Protección de Seguridad Estratégica y responsabilidad mantenida del titular.", funcionesAsociadas := ["proteccionSeguridadEstrategicaValidaArt66_3"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Distribución de utilidades mineras: 3 %/12 % general y 10 %/5 % en pequeña minería.", funcionesAsociadas := ["utilidadesTrabajadoresGeneralBpsArt67", "utilidadesEstadoGeneralBpsArt67", "utilidadesTrabajadoresPequenaBpsArt67", "utilidadesEstadoPequenaBpsArt67", "repartoUtilidadesMinerasCentavosArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Seguridad ocupacional, higiene industrial, campamentos aprobados y reglamento interno vigente.", funcionesAsociadas := ["seguridadOcupacionalMineraCumplidaArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Prohibición de trabajo infantil en minería con multa única inicial y caducidad en reincidencia.", funcionesAsociadas := ["caducidadPorTrabajoInfantilArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Métodos de minimización de daños ambientales y a terceros y deber de resarcimiento.", funcionesAsociadas := ["cumplimientoTecnicoAmbientalArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Obligación de conservación de hitos demarcatorios bajo sanción administrativa ARCOM.", funcionesAsociadas := ["conservacionHitosCumplidaArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Multa de 100 RBU por alterar, trasladar o derribar hitos demarcatorios de concesiones.", funcionesAsociadas := ["multaAlteracionHitosSBUArt72", "sancionAlteracionHitosValidaArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Mantenimiento de registros contables/técnicos y acceso público tras entrega al Ministerio.", funcionesAsociadas := ["registrosYAccesoMineroCumplidosArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Obligación de permitir inspecciones de autoridades sectoriales y ambientales.", funcionesAsociadas := ["inspeccionMineraPermitidaArt74"] }
  , { unidadId := "art-75", categoria := .regla_derrotable, resumen := "Cuota mínima del 80 % de personal ecuatoriano en operaciones mineras.", funcionesAsociadas := ["cuotaMinimaPersonalNacionalBpsArt75", "cumpleCuotaPersonalEcuatorianoArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Programas permanentes de entrenamiento y capacitación comunicados al Ministerio Sectorial.", funcionesAsociadas := ["capacitacionPermanenteCumplidaArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Contratación local preferente y acogida a prácticas y pasantías estudiantiles.", funcionesAsociadas := ["vinculacionLocalYPasantiasCumplidaArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Autorizaciones ambientales por fase, garantías y primera auditoría al 1 año.", funcionesAsociadas := ["plazoPrimeraAuditoriaAmbientalAniosArt78", "cumplimientoAmbientalPorFaseArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Devolución de aguas dentro de límites permisibles y obligación permanente de recirculación.", funcionesAsociadas := ["manejoYRecirculacionAguaValidoArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Revegetación y reforestación obligatoria con especies nativas tras retiro vegetal.", funcionesAsociadas := ["reforestacionObligatoriaCumplidaArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Manejo técnico de residuos mineros y prohibición de descarga no tratada a cauces hídricos.", funcionesAsociadas := ["depositoResiduosSeguroArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Inventario, monitoreo y mitigación sobre flora y fauna en estudios y planes ambientales.", funcionesAsociadas := ["estudioFloraFaunaIncluidoArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Manejo de desechos sólidos, líquidos y emisiones gaseosas conforme normativa ambiental.", funcionesAsociadas := ["manejoDesechosYEmisionesValidoArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Medidas de protección del ecosistema en todas las fases de la actividad minera.", funcionesAsociadas := ["proteccionEcosistemaTodasFasesArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Plan de cierre desde prefactibilidad y presentación del plan definitivo 2 años antes del fin.", funcionesAsociadas := ["plazoPrevioPlanCierreDefinitivoAniosArt85", "planCierreDefinitivoEnPlazoArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Competencia ambiental del Ministerio del Ambiente y potestad sancionadora sectorial.", funcionesAsociadas := ["sancionAmbientalMineraCompetenteArt86"] }
  , { unidadId := "art-86-innum-1", categoria := .regla_determinista, resumen := "Prohibición total del uso de mercurio en actividades mineras bajo revocatoria del derecho.", funcionesAsociadas := ["actividadMineraLibreDeMercurioArt86Innum1"] }
  , { unidadId := "art-87", categoria := .regla_derrotable, resumen := "Consulta social indelegable del Estado y resolución motivada ministerial ante oposición.", funcionesAsociadas := ["consultaSocialMineraValidaArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Información permanente sobre impactos y libre acceso a estudios ambientales y sociales.", funcionesAsociadas := ["transparenciaImpactosMinerosCumplidaArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Participación ciudadana en todas las fases de la actividad minera.", funcionesAsociadas := ["participacionCiudadanaTodasFasesArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Consulta previa especial obligatoria a comunas, pueblos y nacionalidades en territorios ancestrales.", funcionesAsociadas := ["consultaTerritoriosAncestralesCumplidaArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Acción popular ambiental y medidas protectoras precautorias ante duda científica.", funcionesAsociadas := ["medidasPrecautoriasAmbientalesArt91"] }
  , { unidadId := "art-92", categoria := .regla_derrotable, resumen := "Pago semestral de regalías (marzo/septiembre) y abono del 2 % salvo regalía anticipada.", funcionesAsociadas := ["mesPagoRegaliaSemestre1Art92", "mesPagoRegaliaSemestre2Art92", "abonoRegaliaComercializacionBpsArt92", "mesPagoRegaliaValidoArt92", "abonoRegaliaComercializacionCentavosArt92"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Ingreso obligatorio de colindantes ante peligro de daño, derrumbe o sospecha de internación.", funcionesAsociadas := ["permisoIngresoColindanteObligatorioArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Desagüe total obligatorio en máximo 48 horas por acumulación de aguas que dañe a colindantes.", funcionesAsociadas := ["plazoDesagueColindanteHorasArt95", "desagueColindanteEnPlazoArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Aprovechamiento de aguas subterráneas alumbradas abandonadas conforme ley hídrica.", funcionesAsociadas := ["aprovechamientoAguasAlumbradasPermitidoArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Responsabilidad por internación no consentida en concesión ajena.", funcionesAsociadas := ["responsabilidadInternacionNoConsentidaArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Denuncia de internación ante ARCOM con suspensión cautelar de labores en zona de litigio.", funcionesAsociadas := ["procedimientoDenunciaInternacionValidoArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Presunción de internación dolosa sobre 20 metros o tras suspensión ARCOM sin deducción de costos.", funcionesAsociadas := ["distanciaInternacionDolosaMetrosArt99", "esInternacionDolosaArt99"] }
  , { unidadId := "art-100", categoria := .definicion, resumen := "Servidumbres legales sobre predios superficiales y pago obligatorio en ocupación.", funcionesAsociadas := ["TipoServidumbreMineraArt100", "servidumbreMineraValidaArt100"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_mineria_b1_exploracion_total_acotada_15_anios_art37 :
    ∀ (ini av : Anios),
      plazosExploracionValidosArt37 ini av = true →
      ini.valor ≤ 4 ∧ av.valor ≤ 11 ∧ ini.valor + av.valor ≤ 15 := by
  intro ini av h
  unfold plazosExploracionValidosArt37 exploracionTotalEnPlazoArt37
    maxExploracionInicialAniosArt37 maxExploracionAvanzadaAniosArt37
    maxExploracionTotalAniosArt37 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

theorem thm_mineria_b1_reparto_gad_servicios_conserva_cien_por_ciento_art40 :
    ∀ (v : CentavosUSD),
      let (p, m, pa) := repartoTransferenciaServiciosGADArt40 v
      p.valor + m.valor + pa.valor ≤ aplicarPuntosBase v.valor transferenciaVentasServiciosBpsArt40 := by
  intro v
  unfold repartoTransferenciaServiciosGADArt40
    cuotaGADProvincialServiciosBpsArt40 cuotaGADMunicipalServiciosBpsArt40
    cuotaGADParroquialServiciosBpsArt40 aplicarPuntosBase
  dsimp only
  omega

theorem thm_mineria_b1_utilidades_mineras_suman_1500_bps_art67 :
    ∀ (peq : Bool) (u : CentavosUSD),
      let (trab, est) := repartoUtilidadesMinerasCentavosArt67 peq u
      trab.valor + est.valor ≤ (u.valor * 1500) / 10000 := by
  intro peq u
  unfold repartoUtilidadesMinerasCentavosArt67
    utilidadesTrabajadoresPequenaBpsArt67 utilidadesEstadoPequenaBpsArt67
    utilidadesTrabajadoresGeneralBpsArt67 utilidadesEstadoGeneralBpsArt67
    aplicarPuntosBase
  cases peq <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> omega

theorem thm_mineria_b1_mercurio_prohibido_art86_innum1 :
    actividadMineraLibreDeMercurioArt86Innum1 true = false := by
  rfl

theorem thm_mineria_b1_abono_regalia_nulo_con_regalia_anticipada_art92 :
    ∀ (v : CentavosUSD),
      abonoRegaliaComercializacionCentavosArt92 true v = ⟨0⟩ := by
  intro v
  rfl

theorem thm_mineria_b1_internacion_sobre_20_metros_dolosa_art99 :
    ∀ (m : Nat) (cont : Bool),
      m > 20 → esInternacionDolosaArt99 m cont = true := by
  intro m cont hm
  unfold esInternacionDolosaArt99 distanciaInternacionDolosaMetrosArt99
  cases cont
  · simp [hm]
  · rfl

theorem thm_mineria_b1_minero_artesanal_no_admite_socio_extranjero_art29 :
    ∀ (sub peq : Bool),
      participacionOtorgamientoMetalicoValidaArt29 sub peq true true = false := by
  intro sub peq
  cases sub <;> cases peq <;> rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    politicaMineraEjecutivaValidaArt4 true true = true ∧
    politicaMineraEjecutivaValidaArt4 true false = false ∧
    esOrganoEstructuraMineraArt5 .ministerioSectorial = true ∧
    rectoriaYPlanificacionMineraArt6 true true = true ∧
    rectoriaYPlanificacionMineraArt6 true false = false ∧
    atribucionMinisterioSectorialValidaArt7 .rectoriaPoliticasPublicas = true ∧
    controlARCOMCompetenteArt8 true true = true ∧
    controlARCOMCompetenteArt8 false true = false ∧
    ejercicioAtribucionControlValidoArt9 true true false = true ∧
    ejercicioAtribucionControlValidoArt9 true false true = false ∧
    competenciaINIGEMMAplicaArt10 .investigacionDesarrolloTecnologicoInnovacion = true ∧
    directorioARCOMValidoArt11 2 true true = false ∧
    directorioARCOMValidoArt11 3 true true = true ∧
    directorioARCOMValidoArt11 4 true true = false ∧
    asociacionENAMIValidaArt12 true true = true ∧
    asociacionENAMIValidaArt12 true false = false ∧
    sujetoARegimenServicioPublicoGeneralArt13 false = true ∧
    sujetoARegimenServicioPublicoGeneralArt13 true = false ∧
    sometimientoJurisdiccionNacionalArt14 true true true = true ∧
    sometimientoJurisdiccionNacionalArt14 true true false = false ∧
    servidumbreUtilidadPublicaProcedeArt15 true = true ∧
    servidumbreUtilidadPublicaProcedeArt15 false = false ∧
    dominioEstatalSubsueloIndependienteArt16 true = true ∧
    esDerechoMineroReconocidoArt17 .tituloConcesionMinera = true ∧
    sujetoDerechoMineroHabilitadoArt18 true true = true ∧
    titularExtranjeroDomiciliadoArt19 true true = true ∧
    titularExtranjeroDomiciliadoArt19 true false = false := by
  decide

example :
    incurreEnInhabilidadConcesionArt20 0 0 false false = false ∧
    incurreEnInhabilidadConcesionArt20 1 0 false false = true ∧
    incurreEnInhabilidadConcesionArt20 3 0 false false = true ∧
    incurreEnInhabilidadConcesionArt20 4 0 false false = true ∧
    incurreEnInhabilidadConcesionArt20 5 0 false false = false ∧
    incurreEnInhabilidadConcesionArt20 0 1 false false = true ∧
    incurreEnInhabilidadConcesionArt20 0 2 false false = true ∧
    incurreEnInhabilidadConcesionArt20 0 3 false false = false ∧
    gozaGarantiasYProteccionEstatalArt21 .empresaPublica = true ∧
    regimenENAMIYMixtasValidoArt22 true true = true ∧
    procedeIntervencionARCOMArt23 false true false = true ∧
    procedeIntervencionARCOMArt23 false true true = false ∧
    vigenciaAreaEspecialValidaArt24 ⟨0⟩ = false ∧
    vigenciaAreaEspecialValidaArt24 ⟨1⟩ = true ∧
    vigenciaAreaEspecialValidaArt24 ⟨3⟩ = true ∧
    vigenciaAreaEspecialValidaArt24 ⟨4⟩ = true ∧
    vigenciaAreaEspecialValidaArt24 ⟨5⟩ = false ∧
    preferenciaENAMIActivaArt24 false ⟨3⟩ = true ∧
    preferenciaENAMIActivaArt24 false ⟨4⟩ = true ∧
    preferenciaENAMIActivaArt24 false ⟨5⟩ = false ∧
    actosPreviosEjecucionMineraCumplidosArt26 true true true = true ∧
    actosPreviosEjecucionMineraCumplidosArt26 true false true = false ∧
    silencioFavorableBienesPublicosArt26 ⟨29⟩ false = false ∧
    silencioFavorableBienesPublicosArt26 ⟨30⟩ false = false ∧
    silencioFavorableBienesPublicosArt26 ⟨31⟩ false = true ∧
    faseRequiereReparacionAmbientalArt27 .exploracionInicial = true ∧
    prospeccionLibrePermitidaArt28 false true = true ∧
    prospeccionLibrePermitidaArt28 true true = false ∧
    participacionOtorgamientoMetalicoValidaArt29 true true false false = true ∧
    participacionOtorgamientoMetalicoValidaArt29 true false false false = false ∧
    ejercicioTituloMineroValidoArt31 true = true ∧
    requiereSubastaORemateArt31 false = true ∧
    requiereSubastaORemateArt31 true = false := by
  decide

example :
    extensionConcesionValidaArt32 1 99 = false ∧
    extensionConcesionValidaArt32 1 100 = true ∧
    extensionConcesionValidaArt32 1 101 = false ∧
    extensionConcesionValidaArt32 0 100 = false ∧
    extensionConcesionValidaArt32 2 100 = true ∧
    extensionConcesionValidaArt32 4999 100 = true ∧
    extensionConcesionValidaArt32 5000 100 = true ∧
    extensionConcesionValidaArt32 5001 100 = false ∧
    solicitudConcesionAdmisibleArt33 ⟨4⟩ true = false ∧
    solicitudConcesionAdmisibleArt33 ⟨5⟩ true = true ∧
    solicitudConcesionAdmisibleArt33 ⟨6⟩ true = false ∧
    calcularPatenteAnualCentavosArt34 false false ⟨4⟩ 1 ⟨40000⟩ = ⟨1000⟩ ∧
    calcularPatenteAnualCentavosArt34 false false ⟨5⟩ 1 ⟨40000⟩ = ⟨2000⟩ ∧
    calcularPatenteAnualCentavosArt34 false true ⟨1⟩ 1 ⟨40000⟩ = ⟨4000⟩ ∧
    calcularPatenteAnualCentavosArt34 true false ⟨1⟩ 1 ⟨40000⟩ = ⟨800⟩ ∧
    pagoPatenteEnTiempoArt34 true ⟨29⟩ ⟨1⟩ = true ∧
    pagoPatenteEnTiempoArt34 true ⟨30⟩ ⟨1⟩ = true ∧
    pagoPatenteEnTiempoArt34 true ⟨31⟩ ⟨1⟩ = false ∧
    pagoPatenteEnTiempoArt34 false ⟨1⟩ ⟨0⟩ = false ∧
    pagoPatenteEnTiempoArt34 false ⟨1⟩ ⟨1⟩ = true ∧
    pagoPatenteEnTiempoArt34 false ⟨1⟩ ⟨2⟩ = true ∧
    pagoPatenteEnTiempoArt34 false ⟨1⟩ ⟨3⟩ = true ∧
    pagoPatenteEnTiempoArt34 false ⟨1⟩ ⟨4⟩ = false ∧
    concesionContiguaEnLimiteArt35 0 = false ∧
    concesionContiguaEnLimiteArt35 1 = true ∧
    concesionContiguaEnLimiteArt35 4999 = true ∧
    concesionContiguaEnLimiteArt35 5000 = true ∧
    concesionContiguaEnLimiteArt35 5001 = false ∧
    calificaComoDemasiaArt35 0 true = true ∧
    calificaComoDemasiaArt35 1 true = false := by
  decide

example :
    exploracionTotalEnPlazoArt37 ⟨14⟩ = true ∧
    exploracionTotalEnPlazoArt37 ⟨15⟩ = true ∧
    exploracionTotalEnPlazoArt37 ⟨16⟩ = false ∧
    plazosExploracionValidosArt37 ⟨3⟩ ⟨11⟩ = true ∧
    plazosExploracionValidosArt37 ⟨4⟩ ⟨11⟩ = true ∧
    plazosExploracionValidosArt37 ⟨5⟩ ⟨10⟩ = false ∧
    plazosExploracionValidosArt37 ⟨4⟩ ⟨10⟩ = true ∧
    plazosExploracionValidosArt37 ⟨4⟩ ⟨12⟩ = false ∧
    plazosExploracionValidosArt37 ⟨10⟩ ⟨10⟩ = false ∧
    evitaCaducidadExploracionArt38 ⟨0⟩ ⟨8000⟩ ⟨10000⟩ true = false ∧
    evitaCaducidadExploracionArt38 ⟨1⟩ ⟨8000⟩ ⟨10000⟩ true = true ∧
    evitaCaducidadExploracionArt38 ⟨2⟩ ⟨8000⟩ ⟨10000⟩ true = true ∧
    evitaCaducidadExploracionArt38 ⟨3⟩ ⟨8000⟩ ⟨10000⟩ true = true ∧
    evitaCaducidadExploracionArt38 ⟨4⟩ ⟨8000⟩ ⟨10000⟩ true = false ∧
    evitaCaducidadExploracionArt38 ⟨3⟩ ⟨7999⟩ ⟨10000⟩ true = false ∧
    evitaCaducidadExploracionArt38 ⟨3⟩ ⟨8001⟩ ⟨10000⟩ true = true ∧
    pasoAExplotacionValidoArt39 0 ⟨1⟩ ⟨1⟩ false = (false, false) ∧
    pasoAExplotacionValidoArt39 1 ⟨1⟩ ⟨1⟩ false = (true, false) ∧
    pasoAExplotacionValidoArt39 4999 ⟨59⟩ ⟨1⟩ false = (true, false) ∧
    pasoAExplotacionValidoArt39 5000 ⟨60⟩ ⟨1⟩ false = (true, false) ∧
    pasoAExplotacionValidoArt39 5000 ⟨61⟩ ⟨1⟩ false = (true, true) ∧
    pasoAExplotacionValidoArt39 5001 ⟨61⟩ ⟨1⟩ false = (false, true) ∧
    pasoAExplotacionValidoArt39 100 ⟨1⟩ ⟨29⟩ true = (true, false) ∧
    pasoAExplotacionValidoArt39 100 ⟨1⟩ ⟨30⟩ true = (true, false) ∧
    pasoAExplotacionValidoArt39 100 ⟨1⟩ ⟨31⟩ true = (true, true) ∧
    suspensionInicioExplotacionValidaArt39 ⟨0⟩ 10 ⟨0⟩ = false ∧
    suspensionInicioExplotacionValidaArt39 ⟨1⟩ 10 ⟨10⟩ = true ∧
    suspensionInicioExplotacionValidaArt39 ⟨2⟩ 10 ⟨20⟩ = true ∧
    suspensionInicioExplotacionValidaArt39 ⟨3⟩ 10 ⟨30⟩ = false := by
  decide

example :
    repartoTransferenciaServiciosGADArt40 ⟨1000000⟩ = (⟨13500⟩, ⟨10500⟩, ⟨6000⟩) ∧
    contratoExplotacionValidoArt41 ⟨5⟩ true true = true ∧
    contratoExplotacionValidoArt41 ⟨6⟩ true true = true ∧
    contratoExplotacionValidoArt41 ⟨7⟩ true true = false ∧
    informeSemestralProduccionEnPlazoArt42 1 14 true true = true ∧
    informeSemestralProduccionEnPlazoArt42 1 15 true true = true ∧
    informeSemestralProduccionEnPlazoArt42 1 16 true true = false ∧
    informeSemestralProduccionEnPlazoArt42 7 14 false true = true ∧
    informeSemestralProduccionEnPlazoArt42 7 15 false true = true ∧
    informeSemestralProduccionEnPlazoArt42 7 16 false true = false ∧
    informeSemestralProduccionEnPlazoArt42 6 20 false true = true ∧
    informeSemestralProduccionEnPlazoArt42 8 1 false true = false ∧
    titularPuedeAprovecharResiduoArt43 .relave true = true ∧
    residuosConsideradosAbandonadosArt44 false false false false ⟨1⟩ = false ∧
    residuosConsideradosAbandonadosArt44 false false false false ⟨2⟩ = true ∧
    residuosConsideradosAbandonadosArt44 false false false false ⟨3⟩ = true ∧
    plantaBeneficioPequenaMineriaValidaArt45 false 9 true = false ∧
    plantaBeneficioPequenaMineriaValidaArt45 false 10 true = true ∧
    plantaBeneficioPequenaMineriaValidaArt45 false 11 true = false ∧
    plantaBeneficioPequenaMineriaValidaArt45 true 49 true = false ∧
    plantaBeneficioPequenaMineriaValidaArt45 true 50 true = true ∧
    plantaBeneficioPequenaMineriaValidaArt45 true 51 true = true ∧
    calcularRegaliaRelavesAjenosCentavosArt45 ⟨10000⟩ = ⟨300⟩ ∧
    plantaConcesionarioExentaAutorizacionArt46 true = true ∧
    informeSemestralPlantaCumplidoArt47 true = true := by
  decide

example :
    comercializacionOroPermitidaArt49 true true = true ∧
    comercializacionOroPermitidaArt49 true false = false ∧
    requiereLicenciaComercializacionArt50 false false false = true ∧
    requiereLicenciaComercializacionArt50 false true false = false ∧
    licenciaComercializacionVigenteArt51 ⟨2⟩ false = true ∧
    licenciaComercializacionVigenteArt51 ⟨3⟩ false = true ∧
    licenciaComercializacionVigenteArt51 ⟨4⟩ false = false ∧
    registroComercializadorARCOMValidoArt52 true = true ∧
    obligacionesComercializadorCumplidasArt53 true true true = true ∧
    procedeCancelacionLicenciaArt54 true = true ∧
    incurreEnComercioClandestinoArt55 true false = true ∧
    incurreEnExplotacionIlegalArt56 false = true ∧
    multaMineriaIlegalValidaArt57 ⟨199⟩ ⟨5⟩ = false ∧
    multaMineriaIlegalValidaArt57 ⟨200⟩ ⟨5⟩ = true ∧
    multaMineriaIlegalValidaArt57 ⟨201⟩ ⟨5⟩ = true ∧
    multaMineriaIlegalValidaArt57 ⟨499⟩ ⟨5⟩ = true ∧
    multaMineriaIlegalValidaArt57 ⟨500⟩ ⟨5⟩ = true ∧
    multaMineriaIlegalValidaArt57 ⟨501⟩ ⟨5⟩ = false ∧
    multaMineriaIlegalValidaArt57 ⟨300⟩ ⟨4⟩ = true ∧
    multaMineriaIlegalValidaArt57 ⟨300⟩ ⟨6⟩ = false ∧
    sancionTitularPermiteIlegalArt57Innum1 true = true ∧
    suspensionActividadesMinerasValidaArt58 true true true = true ∧
    instalacionEnConcesionPermitidaArt59 true true = true ∧
    aprovechamientoAguaMineraValidoArt60 true = true ∧
    usoYDescargaAguasAlumbradasValidoArt61 true true true = true ∧
    denunciaInternacionAdmisibleArt62 true true = true ∧
    procedeAmparoAdministrativoArt63 true true = true ∧
    ordenDesalojoAmparoProcedeArt64 ⟨2⟩ false = false ∧
    ordenDesalojoAmparoProcedeArt64 ⟨3⟩ false = false ∧
    ordenDesalojoAmparoProcedeArt64 ⟨4⟩ false = true ∧
    sancionInvasorMineroValidaArt65 ⟨199⟩ true = false ∧
    sancionInvasorMineroValidaArt65 ⟨200⟩ true = true ∧
    sancionInvasorMineroValidaArt65 ⟨201⟩ true = false ∧
    procedeOposicionSuperposicionArt66 true = true ∧
    clusterMineroYHabilitantesValidosArt66_1 true true true = true ∧
    facilitacionInversionValidaArt66_2 true false = true ∧
    proteccionSeguridadEstrategicaValidaArt66_3 true true = true := by
  decide

example :
    repartoUtilidadesMinerasCentavosArt67 false ⟨10000⟩ = (⟨300⟩, ⟨1200⟩) ∧
    repartoUtilidadesMinerasCentavosArt67 true ⟨10000⟩ = (⟨1000⟩, ⟨500⟩) ∧
    seguridadOcupacionalMineraCumplidaArt68 true true = true ∧
    caducidadPorTrabajoInfantilArt69 true true = true ∧
    caducidadPorTrabajoInfantilArt69 true false = false ∧
    cumplimientoTecnicoAmbientalArt70 true true = true ∧
    conservacionHitosCumplidaArt71 true = true ∧
    sancionAlteracionHitosValidaArt72 ⟨99⟩ = false ∧
    sancionAlteracionHitosValidaArt72 ⟨100⟩ = true ∧
    sancionAlteracionHitosValidaArt72 ⟨101⟩ = false ∧
    registrosYAccesoMineroCumplidosArt73 true true = true ∧
    inspeccionMineraPermitidaArt74 true = true ∧
    cumpleCuotaPersonalEcuatorianoArt75 10000 7999 = false ∧
    cumpleCuotaPersonalEcuatorianoArt75 10000 8000 = true ∧
    cumpleCuotaPersonalEcuatorianoArt75 10000 8001 = true ∧
    capacitacionPermanenteCumplidaArt76 true true = true ∧
    vinculacionLocalYPasantiasCumplidaArt77 true true = true ∧
    cumplimientoAmbientalPorFaseArt78 true true ⟨0⟩ = false ∧
    cumplimientoAmbientalPorFaseArt78 true true ⟨1⟩ = true ∧
    cumplimientoAmbientalPorFaseArt78 true true ⟨2⟩ = false := by
  decide

example :
    manejoYRecirculacionAguaValidoArt79 true true = true ∧
    reforestacionObligatoriaCumplidaArt80 true true = true ∧
    depositoResiduosSeguroArt81 true false = true ∧
    estudioFloraFaunaIncluidoArt82 true true = true ∧
    manejoDesechosYEmisionesValidoArt83 true = true ∧
    proteccionEcosistemaTodasFasesArt84 true = true ∧
    planCierreDefinitivoEnPlazoArt85 ⟨1⟩ true = false ∧
    planCierreDefinitivoEnPlazoArt85 ⟨2⟩ true = true ∧
    planCierreDefinitivoEnPlazoArt85 ⟨3⟩ true = true ∧
    sancionAmbientalMineraCompetenteArt86 true true = true ∧
    actividadMineraLibreDeMercurioArt86Innum1 false = true ∧
    consultaSocialMineraValidaArt87 true true true = true ∧
    consultaSocialMineraValidaArt87 true true false = false ∧
    transparenciaImpactosMinerosCumplidaArt88 true true = true ∧
    participacionCiudadanaTodasFasesArt89 true = true ∧
    consultaTerritoriosAncestralesCumplidaArt90 true true = true ∧
    medidasPrecautoriasAmbientalesArt91 true true = true ∧
    mesPagoRegaliaValidoArt92 ⟨2⟩ = false ∧
    mesPagoRegaliaValidoArt92 ⟨3⟩ = true ∧
    mesPagoRegaliaValidoArt92 ⟨4⟩ = false ∧
    mesPagoRegaliaValidoArt92 ⟨8⟩ = false ∧
    mesPagoRegaliaValidoArt92 ⟨9⟩ = true ∧
    mesPagoRegaliaValidoArt92 ⟨10⟩ = false ∧
    abonoRegaliaComercializacionCentavosArt92 false ⟨10000⟩ = ⟨200⟩ ∧
    permisoIngresoColindanteObligatorioArt94 true false false = true ∧
    desagueColindanteEnPlazoArt95 ⟨47⟩ = true ∧
    desagueColindanteEnPlazoArt95 ⟨48⟩ = true ∧
    desagueColindanteEnPlazoArt95 ⟨49⟩ = false ∧
    aprovechamientoAguasAlumbradasPermitidoArt96 true true = true ∧
    responsabilidadInternacionNoConsentidaArt97 false = true ∧
    procedimientoDenunciaInternacionValidoArt98 true true = true ∧
    esInternacionDolosaArt99 19 false = false ∧
    esInternacionDolosaArt99 20 false = false ∧
    esInternacionDolosaArt99 21 false = true ∧
    servidumbreMineraValidaArt100 .ocupacionConIndemnizacionYUsufructo true = true ∧
    servidumbreMineraValidaArt100 .ocupacionConIndemnizacionYUsufructo false = false := by
  decide

end LeyesEc.Fase7D.NivelA.LeyMineria.Bloque01
