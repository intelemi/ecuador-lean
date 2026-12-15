import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.LOSNCP.Bloque01

Formalización granular en Lean 4.36.0 puro (sin Mathlib) de la
**Ley Orgánica del Sistema Nacional de Contratación Pública (LOSNCP)**, Bloque 01
(Arts. 2 a 70 asignados, `60` unidades normativas).

- Norma: `ley-organica-del-sistema-nacional-de-contratacion-publica`
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.LOSNCP.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-del-sistema-nacional-de-contratacion-publica"
def codigoPadre : String := "LOSNCP"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-4", "art-6", "art-8", "art-9", "art-10", "art-11", "art-12"
  , "art-13", "art-14", "art-15", "art-16", "art-18", "art-19", "art-20", "art-21"
  , "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-35-1", "art-36", "art-37"
  , "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45"
  , "art-46", "art-47", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57"
  , "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65"
  , "art-66", "art-68", "art-69", "art-70"
  ]

-- ============================================================================
-- 1. Constantes de dominio jurídico (plazos, porcentajes, umbrales)
-- ============================================================================

def plazoEntregaInfoControlDiasArt13 : Dias := ⟨5⟩
def plazoActualizacionRUPDiasArt19 : Dias := ⟨10⟩
def plazoSuspensionIncumplidoAniosArt20 : Anios := ⟨5⟩
def plazoSuspensionFallidoAniosArt20 : Anios := ⟨3⟩
def mesLimitePACArt22 : Nat := 1
def diaLimitePACArt22 : Nat := 15
def plazoInformeEstudiosDiasArt23 : Dias := ⟨15⟩
def umbralDiferenciaEstudiosBpsArt23 : PuntosBase := ⟨1500⟩
def antelacionMinimaCancelacionHorasArt32 : Horas := ⟨24⟩
def inhabilitacionFallidoAniosArt33 : Anios := ⟨3⟩
def porcentajeMinimoLocalBpsArt35_1 : PuntosBase := ⟨8000⟩
def edadLimiteHijoArt36 : Anios := ⟨18⟩
def porcentajeMinimoAmazoniaBpsArt37 : PuntosBase := ⟨8000⟩
def participacionPublicaMinInteradmBpsArt38 : PuntosBase := ⟨5000⟩
def participacionPublicaEstrategicaMinBpsArt38 : PuntosBase := ⟨5000⟩
def limiteSubcontratacionRegEspBpsArt38 : PuntosBase := ⟨3000⟩
def plazoExpresionInteresDiasArt39 : Dias := ⟨8⟩
def plazoExencionRegistroTituloMesesArt40 : Meses := ⟨6⟩
def umbralConsultoriaCentavosArt42 : CentavosUSD := ⟨1000000⟩
def mejoraMinimaFueraCatalogoBpsArt46 : PuntosBase := ⟨500⟩
def umbralSubastaInversaCentavosArt47 : CentavosUSD := ⟨1000000⟩
def coefIntegralPrecioFijoPorMillonArt54 : Nat := 7
def periodoMinimoRecepcionIPCMesesArt57 : Meses := ⟨13⟩
def plazoMaximoEmergenciaDiasArt58 : Dias := ⟨60⟩
def plazoNotificacionCGEDiasArt60 : Dias := ⟨10⟩
def plazoNotificacionDeclaratoriaDiasArt61 : Dias := ⟨3⟩
def plazoNegociacionInmuebleDiasArt62 : Dias := ⟨30⟩
def sobreprecioMaximoInmuebleBpsArt62 : PuntosBase := ⟨1000⟩
def plazoPagoInmuebleMesesArt62 : Meses := ⟨1⟩
def consignacionExpropiacionBpsArt63 : PuntosBase := ⟨10000⟩
def plazoTerceriaExpropiacionDiasArt63 : Dias := ⟨5⟩
def umbralRemanenteExpropiacionBpsArt64 : PuntosBase := ⟨1500⟩
def plazoDestinoBienAniosArt69 : Anios := ⟨2⟩
def plazoInicioDemandaDiasArt69 : Dias := ⟨30⟩
def plazoAccionReversionAniosArt69 : Anios := ⟨3⟩

-- ============================================================================
-- 2. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive RegimenContratacionArt2 where
  | leyExtranjeraYPracticasInternacionales
  | convenioOTratadoInternacional
  | losncpSupletoria
  | losncpRegimenComun
  deriving DecidableEq, Repr, BEq

inductive TipoActoSERCOPArt9 where
  | administrarRUPYPortal
  | expedirModelosYManuales
  | emitirNormativaSecundariaRegulatoria
  | sancionarYEjecutarCoactiva
  deriving DecidableEq, Repr, BEq

inductive DestinoRecursoSERCOPArt12 where
  | plataformasTecnologicasPortal
  | presupuestoGeneralEstado
  deriving DecidableEq, Repr, BEq

inductive TipoProveedorRUPArt19 where
  | economiaPopularSolidaria
  | artesano
  | microempresa
  | agriculturaFamiliarCampesina
  | medianaOGrandeEmpresa
  deriving DecidableEq, Repr, BEq

inductive CausalSuspensionRUPArt20 where
  | ninguna
  | contratistaIncumplido
  | adjudicatarioFallido
  | faltaActualizacionOObligacionesPendientes
  | documentacionFalsaSentenciaEjecutoriada
  deriving DecidableEq, Repr, BEq

inductive ResultadoSuspensionRUPArt20 where
  | habilitado
  | suspendidoPorAnios (anios : Anios)
  | suspendidoHastaSubsanar
  | suspensionDefinitiva
  deriving DecidableEq, Repr, BEq

inductive CausalDesiertoArt31 where
  | sinOfertas
  | ofertasInhabilitadas
  | inconvenienciaMotivada
  | inconsistenciaOInexactitudAdjudicatario
  | noCelebracionImputableAdjudicatario
  | ninguna
  deriving DecidableEq, Repr, BEq

inductive CausalCancelacionArt32 where
  | noPersisteNecesidad
  | reformaSustancialObjeto
  | violacionSustancialProcedimiento
  | ninguna
  deriving DecidableEq, Repr, BEq

inductive CategoriaPreferenciaArt35 where
  | epsArtesanoMicroPequenaMujerEmprendedora
  | medianaEmpresa
  | proveedorGeneral
  deriving DecidableEq, Repr, BEq

inductive CausalRegimenEspecialArt38 where
  | medicamentosYSalud
  | defensaYSeguridad
  | comunicacionSocial
  | asesoriaYPatrocinioJuridico
  | repuestosNoCatalogados
  | contratacionInteradministrativaOGiroEspecifico
  | institucionesFinancierasOSubsidiariasEstrategicas
  | bancoCentralArt37COMF
  | promocionTuristica
  deriving DecidableEq, Repr, BEq

inductive ProcedimientoConsultoriaArt42 where
  | infimaCuantia
  | concursoPublico
  deriving DecidableEq, Repr, BEq

inductive ModalidadSubastaInversaArt47 where
  | noProcedePorMonto
  | pujaALaBaja
  | sesionUnicaNegociacion
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionIntegralArt56 where
  | fuerzaMayorOCasoFortuitoAceptado
  | fuerzaMayorRechazadaPorContratista
  | incumplimientoContratista
  | circunstanciaImprevistaTecnicaOEconomica
  deriving DecidableEq, Repr, BEq

inductive ResultadoTerminacionIntegralArt56 where
  | mutuoAcuerdo
  | terminacionUnilateral
  | improcedenteMutuoAcuerdo
  deriving DecidableEq, Repr, BEq

inductive ModalidadIndemnizacionArt65 where
  | sinIndemnizacionAdicional
  | indemnizacionIntegralPorCierre
  | indemnizacionTrasladoYPerjuicioProduccion
  deriving DecidableEq, Repr, BEq

inductive CausalReversionArt69 where
  | sinCausal
  | faltaDestinoDentroDosAnios
  | faltaPagoEnPlazoLegal
  | faltaDemandaCOGEPEnTreintaDias
  deriving DecidableEq, Repr, BEq

inductive TitularidadInmuebleArt70 where
  | dominioInstitucionRegistrada
  | dominioOrganoRectorInmobiliario
  | regimenEspecialExtranjero
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables puras por artículo o unidad normativa
-- ============================================================================

/-- Art. 2 LOSNCP: Determina el régimen jurídico aplicable a contrataciones en el extranjero
    y a las financiadas con convenios multilaterales, gobierno a gobierno o acuerdos comerciales. -/
def regimenAplicableArt2 (enExtranjero existeConvenioOAcuerdo convenioAplicaReglasPropias aspectoPrevistoEnConvenio : Bool) :
    RegimenContratacionArt2 :=
  if enExtranjero then .leyExtranjeraYPracticasInternacionales
  else if existeConvenioOAcuerdo && convenioAplicaReglasPropias then
    if aspectoPrevistoEnConvenio then .convenioOTratadoInternacional else .losncpSupletoria
  else .losncpRegimenComun

/-- Art. 9 LOSNCP: Valida atribuciones del SERCOP y la prohibición expresa de emitir
    normativa secundaria para regular el SNCP. -/
def competenciaSERCOPArt9 (acto : TipoActoSERCOPArt9) : Bool :=
  match acto with
  | .emitirNormativaSecundariaRegulatoria => false
  | _ => true

/-- Art. 10 LOSNCP: Verifica integración válida de sesión del Directorio del SNCP
    (9 miembros con voto, secretario sin voto y voto dirimente presidencial). -/
def composicionDirectorioArt10 (votosMiembros : Nat) (secretarioVota presidentePresente : Bool) : Bool :=
  decide (votosMiembros ≤ 9) && !secretarioVota && presidentePresente

/-- Art. 11 LOSNCP: Verifica si el Directorio ejerce sus 3 competencias exclusivas. -/
def competenciaDirectorioArt11 (politicaNacional normaSectorial organizacionSERCOP : Bool) : Bool :=
  politicaNacional || normaSectorial || organizacionSERCOP

/-- Art. 12 LOSNCP: Destino legal de recursos del SERCOP; tasas RUP y convenios de uso
    van a plataformas tecnológicas hasta alcanzar óptimo funcionamiento, luego al PGE. -/
def destinoRecursosSERCOPArt12 (esTasaRUPoConvenioUso optimoFuncionamientoAlcanzado : Bool) :
    DestinoRecursoSERCOPArt12 :=
  if esTasaRUPoConvenioUso && !optimoFuncionamientoAlcanzado then .plataformasTecnologicasPortal
  else .presupuestoGeneralEstado

/-- Art. 13 LOSNCP: Entrega obligatoria y gratuita de información al SERCOP en término máximo de 5 días. -/
def evaluarEntregaInfoControlArt13 (diasEntrega : Dias) (gratuita : Bool) : Bool :=
  gratuita && decide (diasEntrega.valor ≤ plazoEntregaInfoControlDiasArt13.valor)

/-- Art. 14 LOSNCP: Obligación de reporte público de infracciones y remisión a Fiscalía ante presunto delito. -/
def obligacionReporteControlArt14 (infraccionDetectada presuntoDelito publicadoPortal notificadoOrganos notificadoFiscalia : Bool) : Bool :=
  (!infraccionDetectada || (publicadoPortal && notificadoOrganos)) &&
  (!presuntoDelito || notificadoFiscalia)

/-- Art. 15 LOSNCP: Control antilavado; remisión mensual de adjudicaciones y nómina de servidores a la UAFE. -/
def reporteAntilavadoUAFEArt15 (operacionInusual reportadoReservadoUAFE mesReportadoAdjudicacionesYNomina : Bool) : Bool :=
  mesReportadoAdjudicacionesYNomina && (!operacionInusual || reportadoReservadoUAFE)

/-- Art. 16 LOSNCP: Requisitos de validez de un observatorio ciudadano (sin conflicto de intereses,
    sin erogación PGE, y en CDI/EPS con legitimidad y arraigo). -/
def validarObservatorioCiudadanoArt16 (sinConflictoIntereses sinErogacionPGE esProcesoCDI tieneLegitimidadYArraigo : Bool) : Bool :=
  sinConflictoIntereses && sinErogacionPGE && (!esProcesoCDI || tieneLegitimidadYArraigo)

/-- Art. 18 LOSNCP: Prohibición a las entidades de llevar registros adicionales al RUP o exigir duplicidad documental. -/
def prohibicionRegistroAdicionalArt18 (llevaRegistroAdicional exigeDocsYaEnRUP : Bool) : Bool :=
  !llevaRegistroAdicional && !exigeDocsYaEnRUP

/-- Art. 19 LOSNCP: Exención de pago de tasas/derechos RUP (EPS, artesanos, microempresas, AFC)
    y cumplimiento del término de 10 días para actualizar datos del RUP. -/
def exentoPagoRUPArt19 (tipo : TipoProveedorRUPArt19) : Bool :=
  match tipo with
  | .medianaOGrandeEmpresa => false
  | _ => true

def evaluarActualizacionRUPArt19 (inscritoYHabilitado : Bool) (diasDesdeVariacion : Dias) : Bool :=
  inscritoYHabilitado && decide (diasDesdeVariacion.valor ≤ plazoActualizacionRUPDiasArt19.valor)

/-- Art. 20 LOSNCP: Determina la sanción de suspensión en el RUP según la causal
    (5 años contratista incumplido, 3 años adjudicatario fallido, definitiva por doc. falsa ejecutoriada). -/
def evaluarSuspensionRUPArt20 (causal : CausalSuspensionRUPArt20) : ResultadoSuspensionRUPArt20 :=
  match causal with
  | .ninguna => .habilitado
  | .contratistaIncumplido => .suspendidoPorAnios plazoSuspensionIncumplidoAniosArt20
  | .adjudicatarioFallido => .suspendidoPorAnios plazoSuspensionFallidoAniosArt20
  | .faltaActualizacionOObligacionesPendientes => .suspendidoHastaSubsanar
  | .documentacionFalsaSentenciaEjecutoriada => .suspensionDefinitiva

/-- Art. 21 LOSNCP: Validez de actuación electrónica en Portal (firma electrónica obligatoria cuando aplica
    y garantía de presentación voluntaria de documentos físicos no obtenibles en exámenes especiales). -/
def validezMedioPortalArt21 (publicadoEnPortal requiereFirmaElectronica tieneFirmaElectronica niegaDocFisicoComplementario : Bool) : Bool :=
  publicadoEnPortal && (!requiereFirmaElectronica || tieneFirmaElectronica) && !niegaDocFisicoComplementario

/-- Art. 22 LOSNCP: El Plan Anual de Contratación (PAC) debe elaborarse y publicarse hasta el 15 de enero. -/
def pacEnPlazoArt22 (mesPublicacion diaPublicacion : Nat) : Bool :=
  decide (mesPublicacion == mesLimitePACArt22 && diaPublicacion ≥ 1 && diaPublicacion ≤ diaLimitePACArt22)

/-- Art. 23 LOSNCP: Estudios previos obligatorios; informe de complementarios/diferencias > 15% en ≤ 15 días;
    consultoría de estudios solo ante ausencia justificada de personal técnico interno. -/
def evaluarRequisitosEstudiosArt23 (estudiosCompletos : Bool) (contratoPrincipal diferenciaSupera15 : CentavosUSD)
    (diasInforme : Dias) (contrataConsultoria ausenciaPersonalJustificada : Bool) : Bool :=
  let umbral := aplicarPuntosBase contratoPrincipal.valor umbralDiferenciaEstudiosBpsArt23
  let requiereInforme := decide (diferenciaSupera15.valor > umbral)
  estudiosCompletos &&
  (!requiereInforme || decide (diasInforme.valor ≤ plazoInformeEstudiosDiasArt23.valor)) &&
  (!contrataConsultoria || ausenciaPersonalJustificada)

/-- Art. 24 LOSNCP: Certificación presupuestaria previa obligatoria garantizando recursos presentes o futuros. -/
def cumpleCertificacionPresupuestariaArt24 (tieneCertificacionPrevioInicio cubreTodasLasFases : Bool) : Bool :=
  tieneCertificacionPrevioInicio && cubreTodasLasFases

/-- Art. 25 LOSNCP: Habilitación de oferta en compromiso de consorcio (en invitación directa exige
    que todos los miembros hayan sido invitados; escritura pública con procurador común previa al contrato). -/
def habilitadoOfertaConsorcioArt25 (todosInscritosRUP esInvitacionDirecta todosMiembrosInvitados tieneEscrituraYProcurador : Bool) : Bool :=
  todosInscritosRUP && (!esInvitacionDirecta || todosMiembrosInvitados) && tieneEscrituraYProcurador

/-- Art. 26 LOSNCP: Obligatoriedad de modelos/formatos SERCOP y motivación no restrictiva de requisitos mínimos. -/
def validezPliegoArt26 (usaModeloSERCOP requisitosMotivados limitaArbitrariamenteCompetencia : Bool) : Bool :=
  usaModeloSERCOP && requisitosMotivados && !limitaArbitrariamenteCompetencia

/-- Art. 27 LOSNCP: Tramitación obligatoria por herramientas informáticas del Portal de Contratación Pública. -/
def validezTramiteElectronicoArt27 (tramitadoEnPortalSERCOP : Bool) : Bool :=
  tramitadoEnPortalSERCOP

/-- Art. 29 LOSNCP: Vigencia de oferta según plazo de pliegos o hasta fecha de celebración del contrato. -/
def ofertaVigenteArt29 (plazoEnPliegosDefinido : Bool) (diasTranscurridos plazoPliegos : Dias)
    (prorrogadaPorEntidad contratoCelebrado : Bool) : Bool :=
  if plazoEnPliegosDefinido then
    decide (diasTranscurridos.valor ≤ plazoPliegos.valor) || prorrogadaPorEntidad
  else
    !contratoCelebrado || prorrogadaPorEntidad

/-- Art. 30 LOSNCP: Adjudicación al oferente calificado con mejor valor por dinero mediante resolución motivada. -/
def puedeAdjudicarArt30 (ofertaCalificada cumpleParametrosObjetivos mejorValorPorDinero resolucionMotivada : Bool) : Bool :=
  ofertaCalificada && cumpleParametrosObjetivos && mejorValorPorDinero && resolucionMotivada

/-- Art. 31 LOSNCP: Procedencia de declaratoria de desierto total o parcial sin lugar a indemnización. -/
def evaluarDesiertoArt31 (causal : CausalDesiertoArt31) (esParcial permiteAdjudicacionPorItems resolucionMotivada : Bool) : Bool :=
  match causal with
  | .ninguna => false
  | _ => resolucionMotivada && (!esParcial || permiteAdjudicacionPorItems)

/-- Art. 32 LOSNCP: Cancelación del procedimiento solo entre convocatoria y ≥ 24 horas antes de ofertas. -/
def puedeCancelarProcedimientoArt32 (horasAntesDeOfertas : Horas) (causal : CausalCancelacionArt32)
    (actoMotivado : Bool) : Bool :=
  match causal with
  | .ninguna => false
  | _ => actoMotivado && decide (horasAntesDeOfertas.valor ≥ antelacionMinimaCancelacionHorasArt32.valor)

/-- Art. 33 LOSNCP: Adjudicatario fallido conlleva inhabilitación en RUP por 3 años; adjudicación al siguiente o desierto. -/
def consecuenciaAdjudicatarioFallidoArt33 (noCelebroImputableAdjudicatario existeSiguienteHabilitadoYConveniente : Bool) :
    Anios × Bool :=
  if noCelebroImputableAdjudicatario then
    (inhabilitacionFallidoAniosArt33, existeSiguienteHabilitadoYConveniente)
  else (⟨0⟩, false)

/-- Art. 34 LOSNCP: Obligación de conformar y mantener expediente completo por cada contratación. -/
def cumpleExpedienteArt34 (tieneDocumentosPreparacionSeleccionEjecucionPost : Bool) : Bool :=
  tieneDocumentosPreparacionSeleccionEjecucionPost

/-- Art. 35 LOSNCP: Orden de prelación de preferencias (1: EPS/micro/pequeña/artesano/mujer emprendedora;
    2: mediana empresa) y regla de beneficio único (máximo 1 medida de preferencia aplicable). -/
def ordenPrelacionPreferenciaArt35 (cat : CategoriaPreferenciaArt35) : Nat :=
  match cat with
  | .epsArtesanoMicroPequenaMujerEmprendedora => 1
  | .medianaEmpresa => 2
  | .proveedorGeneral => 3

def aplicarMedidaPreferenciaUnicaArt35 (medidasElegibles : Nat) (esExtranjero verificadoInexistenciaNacional : Bool) : Bool × Nat :=
  let habilitadoOrigen := !esExtranjero || verificadoInexistenciaNacional
  if !habilitadoOrigen then (false, 0)
  else if medidasElegibles == 0 then (true, 0)
  else (true, 1)

/-- Art. 35.1 LOSNCP: Modelos de pliegos GAD deben exigir al menos 80% (8000 bps) de servicios y mano de obra
    de la circunscripción territorial, salvo justificación técnica debidamente motivada. -/
def cumplePreferenciaTerritorialGADArt35_1 (porcentajeServiciosYManoObraLocal : PuntosBase)
    (justificacionTecnicaMotivada : Bool) : Bool :=
  decide (porcentajeServiciosYManoObraLocal.valor ≥ porcentajeMinimoLocalBpsArt35_1.valor) || justificacionTecnicaMotivada

/-- Art. 36 LOSNCP: Promoción de subcontratación a mujeres emprendedoras madres solteras o divorciadas
    mayores de edad con hijos menores a 18 años. -/
def calificaPromocionMujeresArt36 (esMadreSolteraODivorciada esMayorDeEdad : Bool) (edadHijo : Anios) : Bool :=
  esMadreSolteraODivorciada && esMayorDeEdad && decide (edadHijo.valor < edadLimiteHijoArt36.valor)

/-- Art. 37 LOSNCP: Criterios diferenciados en la Circunscripción Territorial Especial Amazónica (CTEA):
    al menos 80% de servicios contratados y mano de obra de la jurisdicción, salvo justificación técnica motivada. -/
def cumpleCriterioAmazonicoArt37 (enCTEA : Bool) (porcentajeLocalCTEA : PuntosBase)
    (justificacionTecnicaMotivada : Bool) : Bool :=
  !enCTEA || decide (porcentajeLocalCTEA.valor ≥ porcentajeMinimoAmazoniaBpsArt37.valor) || justificacionTecnicaMotivada

/-- Art. 38 LOSNCP: Verifica reglas de Régimen Especial (num. 6: ≥ 50% participación pública,
    prohibición de consorcio con privados, subcontratación ≤ 30% en actividades no esenciales con autorización SERCOP;
    num. 7: > 50% participación pública en subsidiarias estratégicas). -/
def evaluarRegimenEspecialArt38 (causal : CausalRegimenEspecialArt38)
    (participacionPublica : PuntosBase) (asociadoConPrivado : Bool)
    (montoContrato montoSubcontrato : CentavosUSD) (subcontratoNoEsencialYAutorizado : Bool) : Bool :=
  match causal with
  | .contratacionInteradministrativaOGiroEspecifico =>
      let capOk := decide (participacionPublica.valor ≥ participacionPublicaMinInteradmBpsArt38.valor)
      let noPriv := !asociadoConPrivado
      let topeSub := aplicarPuntosBase montoContrato.valor limiteSubcontratacionRegEspBpsArt38
      let subOk := (montoSubcontrato.valor == 0) ||
        (decide (montoSubcontrato.valor ≤ topeSub) && subcontratoNoEsencialYAutorizado)
      capOk && noPriv && subOk
  | .institucionesFinancierasOSubsidiariasEstrategicas =>
      decide (participacionPublica.valor > participacionPublicaEstrategicaMinBpsArt38.valor)
  | _ => true

/-- Art. 39 LOSNCP: Participación de consultor extranjero habilitada solo si tras aviso público de
    8 días no existen interesados nacionales capaces/con experiencia certificada por SERCOP. -/
def habilitadoConsultorExtranjeroArt39 (inscritoRUP : Bool) (diasAvisoPublico : Dias)
    (existeCapacidadNacional : Bool) : Bool :=
  inscritoRUP && decide (diasAvisoPublico.valor ≥ plazoExpresionInteresDiasArt39.valor) && !existeCapacidadNacional

/-- Art. 40 LOSNCP: Consultor individual requiere título de tercer nivel; título extranjero sin registro
    en Ecuador solo se admite en contratos de hasta 6 meses. -/
def calificaConsultorIndividualArt40 (tieneTituloTercerNivel tituloRegistradoEnEcuador : Bool)
    (plazoContrato : Meses) : Bool :=
  tieneTituloTercerNivel &&
  (tituloRegistradoEnEcuador || decide (plazoContrato.valor ≤ plazoExencionRegistroTituloMesesArt40.valor))

/-- Art. 41 LOSNCP: Requisitos de persona jurídica consultora (objeto social, domiciliación en ejecución si es extranjera,
    o universidad/fundación con fines de investigación/asesoría especializada). -/
def calificaEmpresaConsultoraArt41 (esExtranjera domiciliadaEnEcuador objetoSocialIncluyeConsultoria
    esUniversidadOFundacionVinculada cuentaConConsultoresIndividuales : Bool) : Bool :=
  cuentaConConsultoresIndividuales &&
  (objetoSocialIncluyeConsultoria || esUniversidadOFundacionVinculada) &&
  (!esExtranjera || domiciliadaEnEcuador)

/-- Art. 42 LOSNCP: Consultoría por concurso público si presupuesto > USD 10.000; ínfima cuantía si ≤ USD 10.000. -/
def procedimientoConsultoriaArt42 (presupuestoReferencial : CentavosUSD) : ProcedimientoConsultoriaArt42 :=
  if presupuestoReferencial.valor > umbralConsultoriaCentavosArt42.valor then .concursoPublico
  else .infimaCuantia

/-- Art. 44 LOSNCP: Habilitación de compra directa en el Catálogo Electrónico del Portal cuando existe Convenio Marco vigente. -/
def puedeAdquirirPorCatalogoArt44 (convenioMarcoVigente bienEnCatalogo : Bool) : Bool :=
  convenioMarcoVigente && bienEnCatalogo

/-- Art. 45 LOSNCP: Obligación de proveer según condiciones del Convenio Marco (o mejoradas). -/
def cumpleOrdenCompraCatalogoArt45 (cumpleCondicionesConvenioOMejora : Bool) : Bool :=
  cumpleCondicionesConvenioOMejora

/-- Art. 46 LOSNCP: Autorización excepcional fuera de Catálogo Electrónico solo si cumple ficha técnica
    con mejora mínima de 5% (500 bps) en precio o si especificaciones técnicas difieren de lo catalogado. -/
def autorizaCompraFueraCatalogoArt46 (enCatalogo especificacionesDifieren cumpleFichaYCalidad : Bool)
    (precioCatalogo precioOfertaExterna : CentavosUSD) : Bool :=
  if !enCatalogo then true
  else if especificacionesDifieren then true
  else
    let ahorroMinimo := aplicarPuntosBase precioCatalogo.valor mejoraMinimaFueraCatalogoBpsArt46
    cumpleFichaYCalidad && decide (precioOfertaExterna.valor + ahorroMinimo ≤ precioCatalogo.valor)

/-- Art. 47 LOSNCP: Subasta inversa electrónica para no catalogados > USD 10.000;
    puja a la baja si ≥ 2 ofertas calificadas, sesión única de negociación si exactamente 1. -/
def evaluarSubastaInversaArt47 (enCatalogo : Bool) (presupuestoReferencial : CentavosUSD)
    (ofertasCalificadas : Nat) : ModalidadSubastaInversaArt47 :=
  if enCatalogo || presupuestoReferencial.valor ≤ umbralSubastaInversaCentavosArt47.valor || ofertasCalificadas == 0 then
    .noProcedePorMonto
  else if ofertasCalificadas == 1 then .sesionUnicaNegociacion
  else .pujaALaBaja

/-- Art. 52 LOSNCP: Regla de especialidad y supletoriedad de procedimientos especiales. -/
def normaAplicableEspecialArt52 (previstoEnCapituloEspecialOReglamento : Bool) : String :=
  if previstoEnCapituloEspecialOReglamento then "norma_especial" else "disposiciones_comunes_supletorias"

/-- Art. 53 LOSNCP: Compra corporativa requiere ≥ 2 entidades y convenio con modelo obligatorio SERCOP. -/
def procedeCompraCorporativaArt53 (numEntidades : Nat) (usaModeloConvenioSERCOP : Bool) : Bool :=
  decide (numEntidades ≥ 2) && usaModeloConvenioSERCOP

/-- Art. 54 LOSNCP: Contrato integral por precio fijo requiere análisis ventajoso, consolidación integral,
    presupuesto > 0,000007 * PIE y estudios completos/definitivos. -/
def procedeContratoIntegralPrecioFijoArt54 (analisisVentajoso consolidaEquipoObraYOperacion estudiosCompletos : Bool)
    (presupuestoReferencial presupuestoInicialEstado : DolaresUSD) : Bool :=
  let umbral := (presupuestoInicialEstado.valor * coefIntegralPrecioFijoPorMillonArt54) / 1000000
  analisisVentajoso && consolidaEquipoObraYOperacion && estudiosCompletos &&
  decide (presupuestoReferencial.valor > umbral)

/-- Art. 55 LOSNCP: Selección del contratista integral por precio fijo exclusivamente mediante licitación. -/
def procedimientoSeleccionIntegralArt55 (esLicitacion : Bool) : Bool :=
  esLicitacion

/-- Art. 56 LOSNCP: Terminación del contrato integral por precio fijo (mutuo acuerdo solo por fuerza mayor/caso fortuito;
    prohibido alegar imprevistos técnicos o económicos). -/
def evaluarTerminacionIntegralArt56 (causal : CausalTerminacionIntegralArt56) : ResultadoTerminacionIntegralArt56 :=
  match causal with
  | .fuerzaMayorOCasoFortuitoAceptado => .mutuoAcuerdo
  | .fuerzaMayorRechazadaPorContratista => .terminacionUnilateral
  | .incumplimientoContratista => .terminacionUnilateral
  | .circunstanciaImprevistaTecnicaOEconomica => .improcedenteMutuoAcuerdo

/-- Art. 57 LOSNCP: Ingeniería, Procura y Construcción (IPC) exige período mínimo de 13 meses entre
    recepción provisional y definitiva y superación previa de pruebas de desempeño. -/
def evaluarContratoIPCArt57 (resolucionMotivada estudiosBasicosSuperados pruebasDesempenoSuperadas : Bool)
    (mesesEntreRecepciones : Meses) : Bool :=
  resolucionMotivada && estudiosBasicosSuperados && pruebasDesempenoSuperadas &&
  decide (mesesEntreRecepciones.valor ≥ periodoMinimoRecepcionIPCMesesArt57.valor)

/-- Art. 58 LOSNCP: Declaratoria de emergencia indelegable de máxima autoridad, publicada, con plazo ≤ 60 días
    (salvo ampliación excepcional bajo circunstancias SERCOP). -/
def evaluarDeclaratoriaEmergenciaArt58 (emitidaPorMaximaAutoridad delegada motivadaYPublicada : Bool)
    (plazoDias : Dias) (ampliacionExcepcionalSERCOP : Bool) : Bool :=
  emitidaPorMaximaAutoridad && !delegada && motivadaYPublicada &&
  (decide (plazoDias.valor ≤ plazoMaximoEmergenciaDiasArt58.valor) || ampliacionExcepcionalSERCOP)

/-- Art. 59 LOSNCP: Contratación en emergencia: disponibilidad financiera, relación directa y plazo contractual
    que no exceda el plazo de la declaratoria de emergencia. -/
def validarContratoEmergenciaArt59 (disponibilidadFinanciera relacionDirectaConEmergencia : Bool)
    (plazoContrato plazoDeclaratoria : Dias) : Bool :=
  disponibilidadFinanciera && relacionDirectaConEmergencia &&
  decide (plazoContrato.valor ≤ plazoDeclaratoria.valor)

/-- Art. 60 LOSNCP: Control post-emergencia; si entidad incumple publicaciones, SERCOP notifica a CGE en ≤ 10 días. -/
def evaluarControlPostEmergenciaArt60 (informePublicado incumplioPublicaciones : Bool)
    (diasNotificacionCGE : Dias) : Bool :=
  informePublicado && (!incumplioPublicaciones || decide (diasNotificacionCGE.valor ≤ plazoNotificacionCGEDiasArt60.valor))

/-- Art. 61 LOSNCP: Declaratoria de utilidad pública debe notificarse dentro de 3 días desde expedición. -/
def evaluarDeclaratoriaUtilidadPublicaArt61 (motivadaConCertificadosPresupuestoYAvaluo : Bool)
    (diasNotificacion : Dias) : Bool :=
  motivadaConCertificadosPresupuestoYAvaluo &&
  decide (diasNotificacion.valor ≤ plazoNotificacionDeclaratoriaDiasArt61.valor)

/-- Art. 62 LOSNCP: Negociación directa de inmueble: ≤ 30 días, precio ≤ avalúo + 10% (1000 bps)
    y pago en ≤ 1 mes desde inscripción de escritura. -/
def evaluarNegociacionInmuebleArt62 (diasNegociacion : Dias) (avaluoCatastral precioAcordado : CentavosUSD)
    (mesesPagoDesdeInscripcion : Meses) (pagoPrevioParaOcupacion : Bool) : Bool :=
  let topePrecio := avaluoCatastral.valor + aplicarPuntosBase avaluoCatastral.valor sobreprecioMaximoInmuebleBpsArt62
  decide (diasNegociacion.valor ≤ plazoNegociacionInmuebleDiasArt62.valor) &&
  decide (precioAcordado.valor ≤ topePrecio) &&
  decide (mesesPagoDesdeInscripcion.valor ≤ plazoPagoInmuebleMesesArt62.valor) &&
  pagoPrevioParaOcupacion

/-- Art. 63 LOSNCP: Juicio de expropiación exige consignar 100% del avalúo y tercería hasta 5 días hábiles antes de audiencia. -/
def evaluarDemandaExpropiacionArt63 (avaluoCertificado montoConsignado : CentavosUSD)
    (diasAntesAudiencia : Dias) (terceriaPresente : Bool) : Bool :=
  let minConsignacion := aplicarPuntosBase avaluoCertificado.valor consignacionExpropiacionBpsArt63
  decide (montoConsignado.valor ≥ minConsignacion) &&
  (!terceriaPresente || decide (diasAntesAudiencia.valor ≥ plazoTerceriaExpropiacionDiasArt63.valor))

/-- Art. 64 LOSNCP: Expropiación parcial obliga a expropiación total si remanente < 15% (por extensión o precio)
    o si incumple lote mínimo municipal. -/
def procedeExpropiacionTotalArt64 (valorTotal valorRemanente : Nat) (cumpleLoteMinimoMunicipal : Bool) : Bool :=
  let umbral15 := aplicarPuntosBase valorTotal umbralRemanenteExpropiacionBpsArt64
  decide (valorRemanente < umbral15) || !cumpleLoteMinimoMunicipal

/-- Art. 65 LOSNCP: Modalidad de indemnización por instalaciones industriales/económicas en predio expropiado. -/
def modalidadIndemnizacionArt65 (existenInstalacionesAutorizadas trasladoPosibleMismaLocalidad : Bool) :
    ModalidadIndemnizacionArt65 :=
  if !existenInstalacionesAutorizadas then .sinIndemnizacionAdicional
  else if trasladoPosibleMismaLocalidad then .indemnizacionTrasladoYPerjuicioProduccion
  else .indemnizacionIntegralPorCierre

/-- Art. 68 LOSNCP: Atención de acreedor hipotecario o arrendatario en adquisición directa o expropiación. -/
def resolverTerceroEnAdquisicionArt68 (tieneGravamenOArrendamiento acuerdoConPropietario : Bool) : String :=
  if !tieneGravamenOArrendamiento then "sin_terceros"
  else if acuerdoConPropietario then "pago_directo_en_mutuo_acuerdo"
  else "comparecencia_como_tercero_en_expropiacion"

/-- Art. 69 LOSNCP: Procedencia de acción de reversión por causales (2 años destino, impago, 30 días demanda COGEP)
    dentro del plazo de 3 años desde configurada la causal. -/
def evaluarReversionExpropiacionArt69 (causal : CausalReversionArt69)
    (aniosDesdeInscripcion : Anios) (otroFinUtilidadPublicaDeclarado : Bool)
    (diasSinDemandaCOGEP : Dias) (aniosDesdeCausal : Anios) : Bool :=
  let dentroPlazoAccion := decide (aniosDesdeCausal.valor ≤ plazoAccionReversionAniosArt69.valor)
  let causalConfigurada :=
    match causal with
    | .sinCausal => false
    | .faltaDestinoDentroDosAnios =>
        decide (aniosDesdeInscripcion.valor ≥ plazoDestinoBienAniosArt69.valor) && !otroFinUtilidadPublicaDeclarado
    | .faltaPagoEnPlazoLegal => true
    | .faltaDemandaCOGEPEnTreintaDias =>
        decide (diasSinDemandaCOGEP.valor ≥ plazoInicioDemandaDiasArt69.valor)
  dentroPlazoAccion && causalConfigurada

/-- Art. 70 LOSNCP: Titularidad de inmuebles estatales registrados a nombre del gobierno nacional/central. -/
def titularidadInmuebleEstatalArt70 (enExtranjero constaEnPatrimonioInstitucional : Bool) : TitularidadInmuebleArt70 :=
  if enExtranjero then .regimenEspecialExtranjero
  else if constaEnPatrimonioInstitucional then .dominioInstitucionRegistrada
  else .dominioOrganoRectorInmobiliario

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % del Bloque 01 (60/60 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .regla_derrotable, resumen := "Régimen aplicable a contrataciones en el extranjero, convenios multilaterales y acuerdos comerciales.", funcionesAsociadas := ["regimenAplicableArt2"] }
  , { unidadId := "art-4", categoria := .estandar_abierto { unidadId := "art-4", conceptoIndeterminado := "Precautelar intereses públicos y debida ejecución del contrato", motivoAbstencion := "Estándar interpretativo teleológico abierto sin umbral numérico determinista.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP) y Juez Contencioso Administrativo" }, resumen := "Interpretación conforme principios e intereses públicos; simplificación de trámites.", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .definicion, resumen := "Definición del Sistema Nacional de Contratación Pública (SNCP) y sus actores.", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .no_operativa, resumen := "Objetivos prioritarios programáticos del Estado en contratación pública.", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Naturaleza autónoma del SERCOP, atribuciones rectoras y prohibición de emitir normativa secundaria.", funcionesAsociadas := ["competenciaSERCOPArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Integración del Directorio del SNCP (9 miembros con voto, secretario sin voto, voto dirimente).", funcionesAsociadas := ["composicionDirectorioArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Funciones exclusivas del Directorio del SNCP.", funcionesAsociadas := ["competenciaDirectorioArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Fuentes de financiamiento y afectación tecnológica de recursos del SERCOP.", funcionesAsociadas := ["destinoRecursosSERCOPArt12"] }
  , { unidadId := "art-13", categoria := .regla_mixta, resumen := "Control precontractual SERCOP y término máximo de 5 días para entrega gratuita de información.", funcionesAsociadas := ["evaluarEntregaInfoControlArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Subsistema Nacional de Control, publicación de infracciones y notificación a Fiscalía.", funcionesAsociadas := ["obligacionReporteControlArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Unidad antilavado del SERCOP, reportes reservados y remisión mensual a UAFE.", funcionesAsociadas := ["reporteAntilavadoUAFEArt15"] }
  , { unidadId := "art-16", categoria := .regla_derrotable, resumen := "Observatorios ciudadanos permanentes sin conflicto de intereses ni costo PGE.", funcionesAsociadas := ["validarObservatorioCiudadanoArt16"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Publicidad del RUP y prohibición de registros adicionales o duplicidad documental.", funcionesAsociadas := ["prohibicionRegistroAdicionalArt18"] }
  , { unidadId := "art-19", categoria := .regla_mixta, resumen := "Inscripción RUP, término de 10 días para actualización y exención de pago a EPS/artesanos/microempresas/AFC.", funcionesAsociadas := ["exentoPagoRUPArt19", "evaluarActualizacionRUPArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Causales y plazos de suspensión en el RUP (5 años incumplido, 3 años fallido, definitiva doc. falsa).", funcionesAsociadas := ["evaluarSuspensionRUPArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Portal de Contratación Pública, firma electrónica, datos abiertos y admisibilidad de docs físicos en exámenes.", funcionesAsociadas := ["validezMedioPortalArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Formulación y publicación del Plan Anual de Contratación (PAC) hasta el 15 de enero.", funcionesAsociadas := ["pacEnPlazoArt22"] }
  , { unidadId := "art-23", categoria := .regla_mixta, resumen := "Estudios previos completos, informe en 15 días sobre variaciones > 15% y restricción de consultoría externa.", funcionesAsociadas := ["evaluarRequisitosEstudiosArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Certificación presupuestaria previa obligatoria garantizando disponibilidad presente o futura.", funcionesAsociadas := ["cumpleCertificacionPresupuestariaArt24"] }
  , { unidadId := "art-25", categoria := .regla_derrotable, resumen := "Ofertas en compromiso de consorcio, responsabilidad solidaria y límites en invitación directa.", funcionesAsociadas := ["habilitadoOfertaConsorcioArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Uso obligatorio de modelos precontractuales SERCOP y prohibición de requisitos restrictivos arbitrarios.", funcionesAsociadas := ["validezPliegoArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Tramitación electrónica obligatoria en herramientas informáticas del SERCOP.", funcionesAsociadas := ["validezTramiteElectronicoArt27"] }
  , { unidadId := "art-29", categoria := .regla_derrotable, resumen := "Vigencia de ofertas según pliegos o hasta celebración del contrato.", funcionesAsociadas := ["ofertaVigenteArt29"] }
  , { unidadId := "art-30", categoria := .regla_mixta, resumen := "Adjudicación mediante resolución motivada al oferente con mejor valor por dinero.", funcionesAsociadas := ["puedeAdjudicarArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Causales taxativas de declaratoria de desierto total o parcial sin indemnización.", funcionesAsociadas := ["evaluarDesiertoArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Cancelación motivada del procedimiento hasta 24 horas antes de presentación de ofertas.", funcionesAsociadas := ["puedeCancelarProcedimientoArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Declaratoria de adjudicatario fallido, suspensión RUP por 3 años y adjudicación por prelación.", funcionesAsociadas := ["consecuenciaAdjudicatarioFallidoArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Obligación de conformar expediente íntegro en todas las fases de la contratación.", funcionesAsociadas := ["cumpleExpedienteArt34"] }
  , { unidadId := "art-35", categoria := .regla_mixta, resumen := "Orden de prelación de preferencias, verificación de oferta nacional y regla de beneficio único.", funcionesAsociadas := ["ordenPrelacionPreferenciaArt35", "aplicarMedidaPreferenciaUnicaArt35"] }
  , { unidadId := "art-35-1", categoria := .regla_derrotable, resumen := "Incentivos GAD y exigencia de al menos 80% de servicios y mano de obra local, salvo justificación técnica.", funcionesAsociadas := ["cumplePreferenciaTerritorialGADArt35_1"] }
  , { unidadId := "art-36", categoria := .regla_mixta, resumen := "Participación local/nacional y promoción a mujeres madres solteras/divorciadas con hijos < 18 años.", funcionesAsociadas := ["calificaPromocionMujeresArt36"] }
  , { unidadId := "art-37", categoria := .regla_derrotable, resumen := "Mano de obra joven y mínimo 80% de servicios/mano de obra local en Circunscripción Territorial Especial Amazónica.", funcionesAsociadas := ["cumpleCriterioAmazonicoArt37"] }
  , { unidadId := "art-38", categoria := .regla_derrotable, resumen := "Régimen especial: 9 causales, ≥ 50% / > 50% participación pública y límite de 30% de subcontratación.", funcionesAsociadas := ["evaluarRegimenEspecialArt38"] }
  , { unidadId := "art-39", categoria := .regla_derrotable, resumen := "Consultoría extranjera condicionada a inexistencia nacional tras aviso público de 8 días.", funcionesAsociadas := ["habilitadoConsultorExtranjeroArt39"] }
  , { unidadId := "art-40", categoria := .regla_derrotable, resumen := "Título profesional de consultores individuales y exención de registro local en contratos ≤ 6 meses.", funcionesAsociadas := ["calificaConsultorIndividualArt40"] }
  , { unidadId := "art-41", categoria := .regla_derrotable, resumen := "Requisitos de personas jurídicas consultoras, domiciliación extranjera y universidades/fundaciones.", funcionesAsociadas := ["calificaEmpresaConsultoraArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Umbral de consultoría: > USD 10.000 concurso público; ≤ USD 10.000 ínfima cuantía.", funcionesAsociadas := ["procedimientoConsultoriaArt42"] }
  , { unidadId := "art-43", categoria := .definicion, resumen := "Definición del procedimiento de Catálogo Electrónico y Convenios Marco.", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Adquisición directa por entidades contratantes desde el catálogo electrónico del Portal.", funcionesAsociadas := ["puedeAdquirirPorCatalogoArt44"] }
  , { unidadId := "art-45", categoria := .regla_derrotable, resumen := "Obligación de proveer en condiciones de Convenio Marco o mejoradas.", funcionesAsociadas := ["cumpleOrdenCompraCatalogoArt45"] }
  , { unidadId := "art-46", categoria := .regla_derrotable, resumen := "Consulta obligatoria de catálogo y compra externa excepcional con mejora ≥ 5% o diferencia técnica.", funcionesAsociadas := ["autorizaCompraFueraCatalogoArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Subasta inversa electrónica > USD 10.000 (puja a la baja o negociación única con 1 oferta).", funcionesAsociadas := ["evaluarSubastaInversaArt47"] }
  , { unidadId := "art-52", categoria := .regla_derrotable, resumen := "Primacía de reglas especiales del Capítulo IV y supletoriedad de normas comunes.", funcionesAsociadas := ["normaAplicableEspecialArt52"] }
  , { unidadId := "art-53", categoria := .regla_derrotable, resumen := "Compras corporativas conjuntas mediante convenio interinstitucional obligatorio SERCOP.", funcionesAsociadas := ["procedeCompraCorporativaArt53"] }
  , { unidadId := "art-54", categoria := .regla_derrotable, resumen := "Contrato integral por precio fijo (> 0,000007 * PIE), sin complementarios ni reajuste.", funcionesAsociadas := ["procedeContratoIntegralPrecioFijoArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Selección exclusiva mediante licitación para contratos integrales por precio fijo.", funcionesAsociadas := ["procedimientoSeleccionIntegralArt55"] }
  , { unidadId := "art-56", categoria := .regla_derrotable, resumen := "Reglas de terminación en contrato integral por precio fijo (exclusión de imprevistos técnicos/económicos).", funcionesAsociadas := ["evaluarTerminacionIntegralArt56"] }
  , { unidadId := "art-57", categoria := .regla_derrotable, resumen := "Modalidad Ingeniería, Procura y Construcción (IPC) con mínimo 13 meses entre recepciones.", funcionesAsociadas := ["evaluarContratoIPCArt57"] }
  , { unidadId := "art-58", categoria := .regla_derrotable, resumen := "Declaratoria de emergencia indelegable de máxima autoridad por máximo 60 días.", funcionesAsociadas := ["evaluarDeclaratoriaEmergenciaArt58"] }
  , { unidadId := "art-59", categoria := .regla_derrotable, resumen := "Contrataciones en emergencia con relación directa y plazo ≤ duración de la emergencia.", funcionesAsociadas := ["validarContratoEmergenciaArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Informe post-emergencia y notificación SERCOP a CGE en ≤ 10 días por incumplimiento de publicación.", funcionesAsociadas := ["evaluarControlPostEmergenciaArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Declaratoria de utilidad pública e interés social notificada en término de 3 días.", funcionesAsociadas := ["evaluarDeclaratoriaUtilidadPublicaArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Negociación directa en ≤ 30 días, precio ≤ avalúo + 10% y pago en ≤ 1 mes desde inscripción.", funcionesAsociadas := ["evaluarNegociacionInmuebleArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Juicio de expropiación con consignación del 100% del avalúo y tercería hasta 5 días hábiles antes.", funcionesAsociadas := ["evaluarDemandaExpropiacionArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Expropiación total obligatoria si remanente < 15% o inferior al lote mínimo municipal.", funcionesAsociadas := ["procedeExpropiacionTotalArt64"] }
  , { unidadId := "art-65", categoria := .regla_mixta, resumen := "Indemnización por cierre o traslado de instalaciones industriales/económicas en predio expropiado.", funcionesAsociadas := ["modalidadIndemnizacionArt65"] }
  , { unidadId := "art-66", categoria := .no_operativa, resumen := "Remisión procesal al Art. 326.4.e del COGEP para otros daños por expropiación.", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .regla_derrotable, resumen := "Intervención de acreedores hipotecarios o arrendatarios en mutuo acuerdo o expropiación.", funcionesAsociadas := ["resolverTerceroEnAdquisicionArt68"] }
  , { unidadId := "art-69", categoria := .regla_derrotable, resumen := "Causales y plazos de reversión de bien expropiado (2 años destino, 30 días demanda, 3 años acción).", funcionesAsociadas := ["evaluarReversionExpropiacionArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Dominio de inmuebles estatales registrados, transferencia al órgano rector e inmuebles en el extranjero.", funcionesAsociadas := ["titularidadInmuebleEstatalArt70"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y pruebas de fronteras exactas
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_art9_prohibicion_normativa_secundaria_sercop :
    competenciaSERCOPArt9 .emitirNormativaSecundariaRegulatoria = false := by
  rfl

theorem thm_art20_suspension_fallido_menor_incumplido :
    ∀ (c : CausalSuspensionRUPArt20),
      c = .adjudicatarioFallido →
      evaluarSuspensionRUPArt20 c = .suspendidoPorAnios ⟨3⟩ := by
  intro c hc; subst hc; rfl

theorem thm_art35_beneficio_unico_preferencia :
    ∀ (m : Nat),
      m > 0 → (aplicarMedidaPreferenciaUnicaArt35 m false false).2 = 1 := by
  intro m hm
  unfold aplicarMedidaPreferenciaUnicaArt35
  have hne : (m == 0) = false := by
    cases m with
    | zero => omega
    | succ _ => rfl
  simp [hne]

theorem thm_art38_subcontratacion_prohibida_si_supera_tope :
    ∀ (p : PuntosBase) (mc ms : CentavosUSD) (neAut : Bool),
      ms.valor > aplicarPuntosBase mc.valor limiteSubcontratacionRegEspBpsArt38 →
      ms.valor > 0 →
      evaluarRegimenEspecialArt38 .contratacionInteradministrativaOGiroEspecifico p false mc ms neAut = false := by
  intro p mc ms neAut hgt hpos
  unfold evaluarRegimenEspecialArt38
  have h0 : (ms.valor == 0) = false := by
    cases hms : ms.valor with
    | zero => omega
    | succ _ => rfl
  have hle : decide (ms.valor ≤ aplicarPuntosBase mc.valor limiteSubcontratacionRegEspBpsArt38) = false := by
    simp [decide_eq_false_iff_not]; omega
  simp [h0, hle]

theorem thm_art42_monotonia_consultoria :
    ∀ (p1 p2 : CentavosUSD),
      p1.valor ≤ p2.valor →
      procedimientoConsultoriaArt42 p1 = .concursoPublico →
      procedimientoConsultoriaArt42 p2 = .concursoPublico := by
  intro p1 p2 hle h1
  unfold procedimientoConsultoriaArt42 at h1 ⊢
  split at h1
  · split
    · rfl
    · omega
  · cases h1

theorem thm_art56_imprevistos_improcedentes_precio_fijo :
    evaluarTerminacionIntegralArt56 .circunstanciaImprevistaTecnicaOEconomica = .improcedenteMutuoAcuerdo := by
  rfl

theorem thm_art62_rechaza_sobreprecio_mayor_10_porciento :
    ∀ (d : Dias) (av pr : CentavosUSD) (m : Meses) (p : Bool),
      pr.valor > av.valor + aplicarPuntosBase av.valor sobreprecioMaximoInmuebleBpsArt62 →
      evaluarNegociacionInmuebleArt62 d av pr m p = false := by
  intro d av pr m p hgt
  unfold evaluarNegociacionInmuebleArt62
  have hle : decide (pr.valor ≤ av.valor + aplicarPuntosBase av.valor sobreprecioMaximoInmuebleBpsArt62) = false := by
    simp [decide_eq_false_iff_not]; omega
  simp [hle]

theorem thm_art69_fuera_de_plazo_no_procede_reversion :
    ∀ (c : CausalReversionArt69) (a1 a2 : Anios) (b : Bool) (d : Dias),
      a2.valor > plazoAccionReversionAniosArt69.valor →
      evaluarReversionExpropiacionArt69 c a1 b d a2 = false := by
  intro c a1 a2 b d hgt
  unfold evaluarReversionExpropiacionArt69
  have hle : decide (a2.valor ≤ plazoAccionReversionAniosArt69.valor) = false := by
    simp [decide_eq_false_iff_not]; omega
  simp [hle]

-- Pruebas de fronteras exactas (x-1, x, x+1) y cobertura de cada función ejecutable
example :
    regimenAplicableArt2 true false false false = .leyExtranjeraYPracticasInternacionales ∧
    regimenAplicableArt2 false true true true = .convenioOTratadoInternacional ∧
    regimenAplicableArt2 false true true false = .losncpSupletoria ∧
    regimenAplicableArt2 false false false false = .losncpRegimenComun ∧
    competenciaSERCOPArt9 .administrarRUPYPortal = true ∧
    competenciaSERCOPArt9 .emitirNormativaSecundariaRegulatoria = false ∧
    composicionDirectorioArt10 9 false true = true ∧
    composicionDirectorioArt10 10 false true = false ∧
    composicionDirectorioArt10 8 false true = true ∧
    competenciaDirectorioArt11 true false false = true ∧
    competenciaDirectorioArt11 false false false = false ∧
    destinoRecursosSERCOPArt12 true false = .plataformasTecnologicasPortal ∧
    destinoRecursosSERCOPArt12 true true = .presupuestoGeneralEstado ∧
    evaluarEntregaInfoControlArt13 ⟨4⟩ true = true ∧
    evaluarEntregaInfoControlArt13 ⟨5⟩ true = true ∧
    evaluarEntregaInfoControlArt13 ⟨6⟩ true = false ∧
    obligacionReporteControlArt14 true true true true true = true ∧
    obligacionReporteControlArt14 true false false true true = false ∧
    reporteAntilavadoUAFEArt15 true true true = true ∧
    reporteAntilavadoUAFEArt15 true false true = false ∧
    validarObservatorioCiudadanoArt16 true true true true = true ∧
    validarObservatorioCiudadanoArt16 true true true false = false ∧
    prohibicionRegistroAdicionalArt18 false false = true ∧
    prohibicionRegistroAdicionalArt18 true false = false ∧
    exentoPagoRUPArt19 .economiaPopularSolidaria = true ∧
    exentoPagoRUPArt19 .medianaOGrandeEmpresa = false ∧
    evaluarActualizacionRUPArt19 true ⟨9⟩ = true ∧
    evaluarActualizacionRUPArt19 true ⟨10⟩ = true ∧
    evaluarActualizacionRUPArt19 true ⟨11⟩ = false ∧
    evaluarSuspensionRUPArt20 .contratistaIncumplido = .suspendidoPorAnios ⟨5⟩ ∧
    evaluarSuspensionRUPArt20 .adjudicatarioFallido = .suspendidoPorAnios ⟨3⟩ ∧
    evaluarSuspensionRUPArt20 .documentacionFalsaSentenciaEjecutoriada = .suspensionDefinitiva := by
  decide

example :
    validezMedioPortalArt21 true true true false = true ∧
    validezMedioPortalArt21 true true false false = false ∧
    pacEnPlazoArt22 1 1 = true ∧
    pacEnPlazoArt22 1 2 = true ∧
    pacEnPlazoArt22 1 14 = true ∧
    pacEnPlazoArt22 1 15 = true ∧
    pacEnPlazoArt22 1 16 = false ∧
    pacEnPlazoArt22 2 15 = false ∧
    pacEnPlazoArt22 1 0 = false ∧
    evaluarRequisitosEstudiosArt23 true ⟨10000⟩ ⟨1500⟩ ⟨16⟩ false false = true ∧
    evaluarRequisitosEstudiosArt23 true ⟨10000⟩ ⟨1501⟩ ⟨15⟩ false false = true ∧
    evaluarRequisitosEstudiosArt23 true ⟨10000⟩ ⟨1501⟩ ⟨16⟩ false false = false ∧
    evaluarRequisitosEstudiosArt23 true ⟨10000⟩ ⟨1501⟩ ⟨14⟩ false false = true ∧
    cumpleCertificacionPresupuestariaArt24 true true = true ∧
    cumpleCertificacionPresupuestariaArt24 true false = false ∧
    habilitadoOfertaConsorcioArt25 true true true true = true ∧
    habilitadoOfertaConsorcioArt25 true true false true = false ∧
    validezPliegoArt26 true true false = true ∧
    validezPliegoArt26 true true true = false ∧
    validezTramiteElectronicoArt27 true = true ∧
    validezTramiteElectronicoArt27 false = false ∧
    ofertaVigenteArt29 true ⟨10⟩ ⟨10⟩ false false = true ∧
    ofertaVigenteArt29 true ⟨11⟩ ⟨10⟩ false false = false ∧
    puedeAdjudicarArt30 true true true true = true ∧
    puedeAdjudicarArt30 true true false true = false ∧
    evaluarDesiertoArt31 .sinOfertas false false true = true ∧
    evaluarDesiertoArt31 .ninguna false false true = false ∧
    puedeCancelarProcedimientoArt32 ⟨23⟩ .noPersisteNecesidad true = false ∧
    puedeCancelarProcedimientoArt32 ⟨24⟩ .noPersisteNecesidad true = true ∧
    puedeCancelarProcedimientoArt32 ⟨25⟩ .noPersisteNecesidad true = true ∧
    consecuenciaAdjudicatarioFallidoArt33 true true = (⟨3⟩, true) := by
  decide

example :
    cumpleExpedienteArt34 true = true ∧
    ordenPrelacionPreferenciaArt35 .epsArtesanoMicroPequenaMujerEmprendedora = 1 ∧
    ordenPrelacionPreferenciaArt35 .medianaEmpresa = 2 ∧
    ordenPrelacionPreferenciaArt35 .proveedorGeneral = 3 ∧
    aplicarMedidaPreferenciaUnicaArt35 3 false false = (true, 1) ∧
    aplicarMedidaPreferenciaUnicaArt35 0 false false = (true, 0) ∧
    cumplePreferenciaTerritorialGADArt35_1 ⟨7999⟩ false = false ∧
    cumplePreferenciaTerritorialGADArt35_1 ⟨8000⟩ false = true ∧
    cumplePreferenciaTerritorialGADArt35_1 ⟨8001⟩ false = true ∧
    calificaPromocionMujeresArt36 true true ⟨17⟩ = true ∧
    calificaPromocionMujeresArt36 true true ⟨18⟩ = false ∧
    calificaPromocionMujeresArt36 true true ⟨19⟩ = false ∧
    cumpleCriterioAmazonicoArt37 true ⟨7999⟩ false = false ∧
    cumpleCriterioAmazonicoArt37 true ⟨8000⟩ false = true ∧
    cumpleCriterioAmazonicoArt37 true ⟨8001⟩ false = true := by
  decide

example :
    evaluarRegimenEspecialArt38 .contratacionInteradministrativaOGiroEspecifico ⟨4999⟩ false ⟨10000⟩ ⟨3000⟩ true = false ∧
    evaluarRegimenEspecialArt38 .contratacionInteradministrativaOGiroEspecifico ⟨5000⟩ false ⟨10000⟩ ⟨3000⟩ true = true ∧
    evaluarRegimenEspecialArt38 .contratacionInteradministrativaOGiroEspecifico ⟨5001⟩ false ⟨10000⟩ ⟨3000⟩ true = true ∧
    evaluarRegimenEspecialArt38 .contratacionInteradministrativaOGiroEspecifico ⟨5000⟩ false ⟨10000⟩ ⟨3001⟩ true = false ∧
    evaluarRegimenEspecialArt38 .contratacionInteradministrativaOGiroEspecifico ⟨5000⟩ false ⟨10000⟩ ⟨2999⟩ true = true ∧
    evaluarRegimenEspecialArt38 .institucionesFinancierasOSubsidiariasEstrategicas ⟨4999⟩ false ⟨0⟩ ⟨0⟩ false = false ∧
    evaluarRegimenEspecialArt38 .institucionesFinancierasOSubsidiariasEstrategicas ⟨5000⟩ false ⟨0⟩ ⟨0⟩ false = false ∧
    evaluarRegimenEspecialArt38 .institucionesFinancierasOSubsidiariasEstrategicas ⟨5001⟩ false ⟨0⟩ ⟨0⟩ false = true ∧
    habilitadoConsultorExtranjeroArt39 true ⟨7⟩ false = false ∧
    habilitadoConsultorExtranjeroArt39 true ⟨8⟩ false = true ∧
    habilitadoConsultorExtranjeroArt39 true ⟨9⟩ false = true ∧
    calificaConsultorIndividualArt40 true false ⟨5⟩ = true ∧
    calificaConsultorIndividualArt40 true false ⟨6⟩ = true ∧
    calificaConsultorIndividualArt40 true false ⟨7⟩ = false ∧
    calificaEmpresaConsultoraArt41 true true true false true = true ∧
    calificaEmpresaConsultoraArt41 true false true false true = false := by
  decide

example :
    procedimientoConsultoriaArt42 ⟨999999⟩ = .infimaCuantia ∧
    procedimientoConsultoriaArt42 ⟨1000000⟩ = .infimaCuantia ∧
    procedimientoConsultoriaArt42 ⟨1000001⟩ = .concursoPublico ∧
    puedeAdquirirPorCatalogoArt44 true true = true ∧
    cumpleOrdenCompraCatalogoArt45 true = true ∧
    autorizaCompraFueraCatalogoArt46 true false true ⟨10000⟩ ⟨9500⟩ = true ∧
    autorizaCompraFueraCatalogoArt46 true false true ⟨10000⟩ ⟨9501⟩ = false ∧
    autorizaCompraFueraCatalogoArt46 true false true ⟨10000⟩ ⟨9499⟩ = true ∧
    evaluarSubastaInversaArt47 false ⟨1000000⟩ 2 = .noProcedePorMonto ∧
    evaluarSubastaInversaArt47 false ⟨1000001⟩ 2 = .pujaALaBaja ∧
    evaluarSubastaInversaArt47 false ⟨1000001⟩ 1 = .sesionUnicaNegociacion ∧
    evaluarSubastaInversaArt47 false ⟨1000001⟩ 0 = .noProcedePorMonto ∧
    normaAplicableEspecialArt52 true = "norma_especial" ∧
    procedeCompraCorporativaArt53 1 true = false ∧
    procedeCompraCorporativaArt53 2 true = true ∧
    procedeCompraCorporativaArt53 3 true = true ∧
    procedeContratoIntegralPrecioFijoArt54 true true true ⟨7⟩ ⟨1000000⟩ = false ∧
    procedeContratoIntegralPrecioFijoArt54 true true true ⟨8⟩ ⟨1000000⟩ = true ∧
    procedeContratoIntegralPrecioFijoArt54 true true true ⟨6⟩ ⟨1000000⟩ = false ∧
    procedimientoSeleccionIntegralArt55 true = true ∧
    evaluarTerminacionIntegralArt56 .fuerzaMayorOCasoFortuitoAceptado = .mutuoAcuerdo ∧
    evaluarContratoIPCArt57 true true true ⟨12⟩ = false ∧
    evaluarContratoIPCArt57 true true true ⟨13⟩ = true ∧
    evaluarContratoIPCArt57 true true true ⟨14⟩ = true ∧
    evaluarDeclaratoriaEmergenciaArt58 true false true ⟨59⟩ false = true ∧
    evaluarDeclaratoriaEmergenciaArt58 true false true ⟨60⟩ false = true ∧
    evaluarDeclaratoriaEmergenciaArt58 true false true ⟨61⟩ false = false ∧
    validarContratoEmergenciaArt59 true true ⟨60⟩ ⟨60⟩ = true ∧
    validarContratoEmergenciaArt59 true true ⟨61⟩ ⟨60⟩ = false ∧
    evaluarControlPostEmergenciaArt60 true true ⟨9⟩ = true ∧
    evaluarControlPostEmergenciaArt60 true true ⟨10⟩ = true ∧
    evaluarControlPostEmergenciaArt60 true true ⟨11⟩ = false := by
  decide

example :
    evaluarDeclaratoriaUtilidadPublicaArt61 true ⟨2⟩ = true ∧
    evaluarDeclaratoriaUtilidadPublicaArt61 true ⟨3⟩ = true ∧
    evaluarDeclaratoriaUtilidadPublicaArt61 true ⟨4⟩ = false ∧
    evaluarNegociacionInmuebleArt62 ⟨29⟩ ⟨10000⟩ ⟨11000⟩ ⟨1⟩ true = true ∧
    evaluarNegociacionInmuebleArt62 ⟨30⟩ ⟨10000⟩ ⟨11000⟩ ⟨1⟩ true = true ∧
    evaluarNegociacionInmuebleArt62 ⟨31⟩ ⟨10000⟩ ⟨11000⟩ ⟨1⟩ true = false ∧
    evaluarNegociacionInmuebleArt62 ⟨30⟩ ⟨10000⟩ ⟨11001⟩ ⟨1⟩ true = false ∧
    evaluarNegociacionInmuebleArt62 ⟨30⟩ ⟨10000⟩ ⟨10999⟩ ⟨1⟩ true = true ∧
    evaluarNegociacionInmuebleArt62 ⟨30⟩ ⟨10000⟩ ⟨11000⟩ ⟨2⟩ true = false ∧
    evaluarNegociacionInmuebleArt62 ⟨30⟩ ⟨10000⟩ ⟨11000⟩ ⟨0⟩ true = true ∧
    evaluarDemandaExpropiacionArt63 ⟨10000⟩ ⟨9999⟩ ⟨5⟩ true = false ∧
    evaluarDemandaExpropiacionArt63 ⟨10000⟩ ⟨10000⟩ ⟨5⟩ true = true ∧
    evaluarDemandaExpropiacionArt63 ⟨10000⟩ ⟨10001⟩ ⟨5⟩ true = true ∧
    evaluarDemandaExpropiacionArt63 ⟨10000⟩ ⟨10000⟩ ⟨4⟩ true = false ∧
    evaluarDemandaExpropiacionArt63 ⟨10000⟩ ⟨10000⟩ ⟨6⟩ true = true ∧
    procedeExpropiacionTotalArt64 10000 1499 true = true ∧
    procedeExpropiacionTotalArt64 10000 1500 true = false ∧
    procedeExpropiacionTotalArt64 10000 1501 true = false ∧
    modalidadIndemnizacionArt65 true true = .indemnizacionTrasladoYPerjuicioProduccion ∧
    resolverTerceroEnAdquisicionArt68 true false = "comparecencia_como_tercero_en_expropiacion" ∧
    evaluarReversionExpropiacionArt69 .faltaDestinoDentroDosAnios ⟨1⟩ false ⟨0⟩ ⟨1⟩ = false ∧
    evaluarReversionExpropiacionArt69 .faltaDestinoDentroDosAnios ⟨2⟩ false ⟨0⟩ ⟨1⟩ = true ∧
    evaluarReversionExpropiacionArt69 .faltaDestinoDentroDosAnios ⟨3⟩ false ⟨0⟩ ⟨1⟩ = true ∧
    evaluarReversionExpropiacionArt69 .faltaDemandaCOGEPEnTreintaDias ⟨0⟩ false ⟨29⟩ ⟨1⟩ = false ∧
    evaluarReversionExpropiacionArt69 .faltaDemandaCOGEPEnTreintaDias ⟨0⟩ false ⟨30⟩ ⟨1⟩ = true ∧
    evaluarReversionExpropiacionArt69 .faltaDemandaCOGEPEnTreintaDias ⟨0⟩ false ⟨31⟩ ⟨1⟩ = true ∧
    evaluarReversionExpropiacionArt69 .faltaPagoEnPlazoLegal ⟨0⟩ false ⟨0⟩ ⟨2⟩ = true ∧
    evaluarReversionExpropiacionArt69 .faltaPagoEnPlazoLegal ⟨0⟩ false ⟨0⟩ ⟨3⟩ = true ∧
    evaluarReversionExpropiacionArt69 .faltaPagoEnPlazoLegal ⟨0⟩ false ⟨0⟩ ⟨4⟩ = false ∧
    titularidadInmuebleEstatalArt70 false true = .dominioInstitucionRegistrada := by
  decide

end LeyesEc.Fase7B.NivelA.LOSNCP.Bloque01
