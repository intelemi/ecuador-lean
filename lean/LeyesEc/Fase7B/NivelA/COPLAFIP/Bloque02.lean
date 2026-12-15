import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COPLAFIP.Bloque02

Formalización granular en Lean 4.36.0 puro (sin Mathlib) del
**Código Orgánico de Planificación y Finanzas Públicas (COPLAFIP)**, Bloque 02
(Arts. 88 a 177 innum. 2 asignados, `98` unidades normativas).

- Norma: `codigo-organico-de-planificacion-y-finanzas-publicas`
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COPLAFIP.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-planificacion-y-finanzas-publicas"
def codigoPadre : String := "COPLAFIP"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-88", "art-88-innum-1", "art-89", "art-90", "art-90-innum-1", "art-91", "art-91-innum-1"
  , "art-92", "art-93", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100"
  , "art-101", "art-102", "art-102-innum-1", "art-103", "art-104", "art-105", "art-105-1"
  , "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-113", "art-114"
  , "art-116", "art-117", "art-118", "art-118-innum-1", "art-118-innum-2", "art-119", "art-120"
  , "art-121", "art-122", "art-123", "art-124", "art-127", "art-127-innum-1", "art-128"
  , "art-129", "art-130", "art-130-innum-1", "art-131", "art-132", "art-133", "art-134"
  , "art-135", "art-136", "art-137", "art-138", "art-139", "art-140", "art-141", "art-142"
  , "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149", "art-150"
  , "art-151", "art-152", "art-153", "art-154", "art-155", "art-155-innum-1", "art-156"
  , "art-157", "art-158", "art-159", "art-160", "art-160-innum-1", "art-161", "art-162"
  , "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170"
  , "art-171", "art-172", "art-173", "art-174", "art-175", "art-176", "art-177"
  , "art-177-innum-1", "art-177-innum-2"
  ]

-- ============================================================================
-- 1. Constantes de dominio jurídico (plazos, topes, porcentajes, años)
-- ============================================================================

def plazoPublicacionDocProgFiscalDiasArt88_1 : Dias := ⟨5⟩
def horizonteProyeccionDocProgFiscalAniosArt88_1 : Anios := ⟨4⟩
def aniosIndicativosDocProgFiscalArt88_1 : Anios := ⟨3⟩
def mesLimiteExcedentesEPArt91_1 : Nat := 3
def diaLimiteExcedentesEPArt91_1 : Nat := 31
def plazoCuatrianualProgPresupAniosArt97 : Anios := ⟨4⟩
def topeContingenciasFiscalesBpsArt102_1 : PuntosBase := ⟨300⟩
def plazoEnvioPresupFueraPGEDiasArt112 : Dias := ⟨30⟩
def antiguedadMinimaBajaContableAniosArt117 : Anios := ⟨5⟩
def limiteModificacionPGEBpsArt118 : PuntosBase := ⟨500⟩
def plazoReporteAsambleaModifDiasArt118 : Dias := ⟨60⟩
def plazoEvaluacionTrimestralPGEDiasArt119 : Dias := ⟨45⟩
def plazoInformeSemestralGADDiasArt119 : Dias := ⟨90⟩
def plazoMinimoTituloDeudaDiasArt123 : Dias := ⟨360⟩
def topePagoSaldosConTitulosBpsArt127_1 : PuntosBase := ⟨300⟩
def umbralSinAnalisisComiteBpsArt140 : PuntosBase := ⟨15⟩
def umbralEmisionBancaPublicaBpsArt142 : PuntosBase := ⟨15⟩
def plazoMinimoGarantiaSoberanaDiasArt146 : Dias := ⟨360⟩
def participacionEstatalMinimaGarantiaBpsArt146 : PuntosBase := ⟨7000⟩
def plazoSuspensionTransferenciasContablesDiasArt152 : Dias := ⟨60⟩
def plazoVencimientoSupletorioDiasArt155_1 : Dias := ⟨90⟩
def plazoConservacionContableAniosArt156 : Anios := ⟨7⟩
def periodicidadPublicacionConsolidadaMesesArt159 : Meses := ⟨6⟩
def plazoActualizacionPlanFinancieroDiasArt160_1 : Dias := ⟨15⟩
def topeNotasTesoroBpsArt171 : PuntosBase := ⟨800⟩
def plazoLimiteNotasTesoroDiasArt171 : Dias := ⟨360⟩

-- ============================================================================
-- 2. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TipoEntidadEmpresarialArt91 where
  | empresaPublicaNacional
  | empresaPublicaGAD
  deriving DecidableEq, Repr, BEq

inductive DestinoIngresoEmpresarialArt91 where
  | presupuestoGeneralEstado
  | presupuestoGADRespectivo
  deriving DecidableEq, Repr, BEq

inductive TipoEntidadProrrogaArt107 where
  | gobiernoCentralOtrosPGE
  | gobiernoAutonomoDescentralizado
  | sistemaNacionalEducacion
  | sistemaEducacionSuperior
  deriving DecidableEq, Repr, BEq

inductive SectorProtegidoRebajaArt118 where
  | gastoGeneralPGE
  | ingresosSeguridadSocial
  | enfermedadesRarasHuerfanasCatastroficas
  | educacionSuperior
  deriving DecidableEq, Repr, BEq

inductive TransaccionEndeudamientoArt123 where
  | contratoMutuoOBonos
  | obligacionImpagaPresupuestoClausurado
  | deudaConSeguridadSocial
  | convenioPagoSinExtincionInmediata
  | operacionOrdinariaSinGarantiaSoberana
  | obligacionCanceladaMismoEjercicio
  | tituloValorONotaDelTesoro
  | mutuoProveedorEP_SinGarantia
  | liquidezOIntermediacionBancaPublicaSinGarantia
  | lineaContingenteBCE
  deriving DecidableEq, Repr, BEq

inductive TipoBeneficiarioGarantiaArt146 where
  | entidadPublicaOSubsidiaria
  | bancaPublica
  | empresaPrivadaConAccionesEstatales
  | personaNaturalOJuridicaPrivadaSinParticipacion
  deriving DecidableEq, Repr, BEq

inductive DestinoCreditoArt129 where
  | entidadPublicaOBancaPublica
  | personaPrivadaAnticipo
  | personaPrivadaCreditoOrdinario
  | gastoPermanenteConDeudaSinExcepcionConstitucional
  deriving DecidableEq, Repr, BEq

inductive TipoObligacionPagoTitulosArt131 where
  | remuneracionTrabajoSinSentenciaNiLey
  | remuneracionTrabajoPorDictamenJudicialOLey
  | otraObligacionPorAcuerdoJustoPrecio
  deriving DecidableEq, Repr, BEq

inductive SectorExcepcionReglaOroArt177_2 where
  | salud
  | educacion
  | justicia
  | otroGastoPermanente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables de formalización jurídica (Bloque 02)
-- ============================================================================

/-- Art. 88 innum. 1 COPLAFIP: Publicación del documento de programación fiscal dentro de 5 días
    posteriores a aprobación/actualización, con proyecciones >= 4 años e indicativos 3 años. -/
def validarDocumentoProgramacionFiscalArt88_1 (diasDesdeAprobacion : Dias)
    (aniosProyeccion aniosIndicativos : Anios) (contieneElementosMinimos : Bool) : Bool :=
  decide (diasDesdeAprobacion.valor ≤ plazoPublicacionDocProgFiscalDiasArt88_1.valor) &&
  decide (aniosProyeccion.valor ≥ horizonteProyeccionDocProgFiscalAniosArt88_1.valor) &&
  decide (aniosIndicativos.valor ≥ aniosIndicativosDocProgFiscalArt88_1.valor) &&
  contieneElementosMinimos

/-- Art. 89 COPLAFIP: Elaboración de estudios de impacto fiscal por el MEF sin perjuicio de otras entidades. -/
def competenciaEstudiosFiscalesArt89 (evaluaImpactoFiscalOEconomico : Bool) : Bool :=
  evaluaImpactoFiscalOEconomico

/-- Art. 90 innum. 1 COPLAFIP: Operaciones de hedging de commodities por EPs nacionales y BCE
    a costo de mercado; su no ejecución no constituye perjuicio para el Estado. -/
def operacionHedgingCommoditiesArt90_1 (esEPNacionalOBCE cargoPresupuestoEntidad costoDeMercado : Bool) : Bool :=
  esEPNacionalOBCE && cargoPresupuestoEntidad && costoDeMercado

/-- Art. 91 COPLAFIP: Ingreso neto de actividades empresariales públicas nacionales al PGE
    y de GADs a sus respectivos presupuestos. -/
def destinoIngresosEmpresarialesPublicosArt91 (t : TipoEntidadEmpresarialArt91) : DestinoIngresoEmpresarialArt91 :=
  match t with
  | .empresaPublicaNacional => .presupuestoGeneralEstado
  | .empresaPublicaGAD => .presupuestoGADRespectivo

/-- Art. 91 innum. 1 COPLAFIP: Reporte financiero de excedentes de EPs de la Función Ejecutiva
    al MEF hasta el 31 de marzo del año en curso y transferencia de excedentes no reinvertidos al PGE. -/
def liquidacionExcedentesEPArt91_1 (mesReporte diaReporte : Nat) (cubiertosCostosYObligaciones : Bool) : Bool :=
  cubiertosCostosYObligaciones &&
  mesReporte == mesLimiteExcedentesEPArt91_1 &&
  diaReporte ≥ 1 &&
  diaReporte ≤ diaLimiteExcedentesEPArt91_1

/-- Art. 92 COPLAFIP: Determinación y cobro de ingresos del SPNF bajo política fiscal,
    exceptuando ingresos propios de los GADs. -/
def competenciaCobroIngresosSPNFArt92 (esIngresoPropioGAD facultadoPorLey : Bool) : Bool :=
  esIngresoPropioGAD || facultadoPorLey

/-- Art. 93 COPLAFIP: Recaudación de ingresos públicos mediante entidades financieras o medios autorizados. -/
def medioRecaudacionIngresosArt93 (entidadFinancieraOMedioNormado : Bool) : Bool :=
  entidadFinancieraOMedioNormado

/-- Art. 96 COPLAFIP: Obligatoriedad de etapas del ciclo presupuestario y carácter referencial de lineamientos para GADs. -/
def etapaCicloPresupuestarioArt96 (esGAD cumpleSeisEtapas observaLineamientosMEF : Bool) : Bool :=
  cumpleSeisEtapas && (esGAD || observaLineamientosMEF)

/-- Art. 97 COPLAFIP: Programación presupuestaria con techos vinculantes; proyectos > 4 años requieren
    límites máximos previos del MEF en consulta con planificación nacional. -/
def validarProgramacionPresupuestariaArt97 (duracionProyecto : Anios) (establecioLimitesPreviosMEF : Bool) : Bool :=
  if duracionProyecto.valor > plazoCuatrianualProgPresupAniosArt97.valor then establecioLimitesPreviosMEF
  else true

/-- Art. 99 COPLAFIP: Prohibición absoluta de crear preasignaciones presupuestarias no previstas en la Constitución. -/
def validarPreasignacionYProformaArt99 (esPreasignacionConstitucional constanAnexosProforma : Bool) : Bool :=
  esPreasignacionConstitucional && constanAnexosProforma

/-- Art. 100 COPLAFIP: Proformas PGE solo incluyen proyectos de inversión del PAI o priorizados
    observando techo de gasto; GADs elaboran Plan de Ejecución de Obras. -/
def validarProformaInstitucionalArt100 (esPGE enPAIOPriorizado respetaTechoGasto esGAD tienePlanObras : Bool) : Bool :=
  if esPGE then enPAIOPriorizado && respetaTechoGasto
  else if esGAD then tienePlanObras
  else true

/-- Art. 101 COPLAFIP: Observancia obligatoria de normas técnicas, directrices, clasificadores y catálogos del SINFIP. -/
def observanciaCatalogosSINFIPArt101 (observaNormasYCatalogos : Bool) : Bool :=
  observaNormasYCatalogos

/-- Art. 102 COPLAFIP: Universalidad presupuestaria: prohibido excluir recursos para cubrir egresos fuera de presupuesto. -/
def universalidadProformaArt102 (incluyeTodosIngresosYEgresos excluyeRecursosFueraPresupuesto : Bool) : Bool :=
  incluyeTodosIngresosYEgresos && !excluyeRecursosFueraPresupuesto

/-- Art. 102 innum. 1 COPLAFIP: Asignación para contingencias fiscales <= 3% (300 bps) del gasto total PGE
    descontado el porcentaje de los GADs, sin afectar sectores prioritarios. -/
def validarAsignacionContingenciasFiscalesArt102_1 (gastoTotalPGE montoGAD asignacionContingencias : CentavosUSD)
    (afectaSectoresPrioritarios : Bool) : Bool :=
  let base := gastoTotalPGE.valor - montoGAD.valor
  let tope := aplicarPuntosBase base topeContingenciasFiscalesBpsArt102_1
  !afectaSectoresPrioritarios && decide (asignacionContingencias.valor ≤ tope)

/-- Art. 103 COPLAFIP: Consolidación de la Proforma PGE por el MEF, elaboración subsidiaria si la entidad omite entrega. -/
def consolidacionProformaPGEArt103 (remitioExposicionYLimiteDeuda : Bool) : Bool :=
  remitioExposicionYLimiteDeuda

/-- Art. 104 COPLAFIP: Prohibición de donaciones o asignaciones no reembolsables a privados,
    salvo casos regulados por el Presidente en Reglamento con partida presupuestaria. -/
def permitidaDonacionPublicaArt104 (casoReguladoPorPresidenteReglamento existePartidaPresupuestaria : Bool) : Bool :=
  casoReguladoPorPresidenteReglamento && existePartidaPresupuestaria

/-- Art. 105 COPLAFIP: Transferencia de nuevas competencias a GADs con reducción correlativa en entidad cedente. -/
def transferenciaRecursosCompetenciaGADArt105 (incluidoPresupuestoGAD reduccionPresupuestoCedente : Bool) : Bool :=
  incluidoPresupuestoGAD && reduccionPresupuestoCedente

/-- Art. 105.1 COPLAFIP: Responsabilidad del Ministro de Economía y Finanzas ante la Ley Orgánica de la Función Legislativa. -/
def responsabilidadMinistroFinanzasArt105_1 (cumplioLey : Bool) : Bool :=
  cumplioLey

/-- Art. 107 COPLAFIP: Presupuesto prorrogado en año de posesión de autoridades:
    31 de diciembre del año anterior en general; 1 de enero del año anterior para GAD, Educación y Educación Superior. -/
def fechaPresupuestoProrrogadoValidaArt107 (tipo : TipoEntidadProrrogaArt107) (mesRef diaRef : Nat) : Bool :=
  match tipo with
  | .gobiernoCentralOtrosPGE => mesRef == 12 && diaRef == 31
  | _ => mesRef == 1 && diaRef == 1

/-- Art. 108 COPLAFIP: Todo flujo de recurso público debe constar obligatoriamente en el presupuesto respectivo. -/
def flujoRecursoEnPresupuestoArt108 (constaEnPresupuestoPublico : Bool) : Bool :=
  constaEnPresupuestoPublico

/-- Art. 109 COPLAFIP: Vigencia anual obligatoria desde el 1 de enero, excepto año de posesión presidencial. -/
def vigenciaPresupuestoAnualArt109 (esAnioPosesionPresidencial : Bool) (mesInicio diaInicio : Nat) : Bool :=
  esAnioPosesionPresidencial || (mesInicio == 1 && diaInicio == 1)

/-- Art. 110 COPLAFIP: Ejercicio presupuestario o año fiscal inicia el 1 de enero y concluye el 31 de diciembre. -/
def enEjercicioFiscalArt110 (mesInicio diaInicio mesFin diaFin : Nat) : Bool :=
  mesInicio == 1 && diaInicio == 1 && mesFin == 12 && diaFin == 31

/-- Art. 111 COPLAFIP: Entidades fuera del PGE no pueden aprobar presupuestos con transferencias PGE no previstas
    ni supuestos o inversiones incompatibles con el PGE. -/
def presupuestoFueraPGEValidoArt111 (implicaTransferenciaPGENoPrevia supuestosOInversionIncompatible : Bool) : Bool :=
  !implicaTransferenciaPGENoPrevia && !supuestosOInversionIncompatible

/-- Art. 112 COPLAFIP: Envío informativo de presupuestos aprobados fuera del PGE al MEF (y a Asamblea para EP nacionales y banca pública)
    en plazo de 30 días posteriores a su aprobación. -/
def envioPresupuestoFueraPGEArt112 (esEPNacionalOBancaPublica : Bool) (diasDesdeAprobacion : Dias)
    (enviadoAMEF enviadoAAsamblea : Bool) : Bool :=
  decide (diasDesdeAprobacion.valor ≤ plazoEnvioPresupFueraPGEDiasArt112.valor) &&
  enviadoAMEF &&
  (!esEPNacionalOBancaPublica || enviadoAAsamblea)

/-- Art. 114 COPLAFIP: Disposiciones de ejecución presupuestaria dictadas por MEF son obligatorias para todo el SPNF. -/
def normativaEjecucionSPNFValidaArt114 (dictadaPorMEF : Bool) : Bool :=
  dictadaPorMEF

/-- Art. 116 COPLAFIP: Compromiso presupuestario exige acto administrativo expreso, certificación presupuestaria previa
    y finalidad prevista en el presupuesto. -/
def compromisoPresupuestarioArt116 (actoAdministrativoExpreso tieneCertificacion finalidadPrevista : Bool) : Bool :=
  actoAdministrativoExpreso && tieneCertificacion && finalidadPrevista

/-- Art. 117 COPLAFIP: Baja contable de obligaciones con antigüedad >= 5 años sin soportes ni litigio pendiente,
    previo informe favorable de máxima autoridad y comunicación al MEF. -/
def puedeDarDeBajaObligacionArt117 (antiguedad : Anios) (tieneSoportes mantieneLitigio informeFavorable comunicadoMEF : Bool) : Bool :=
  decide (antiguedad.valor ≥ antiguedadMinimaBajaContableAniosArt117.valor) &&
  !tieneSoportes && !mantieneLitigio && informeFavorable && comunicadoMEF

/-- Art. 118 COPLAFIP: Modificaciones PGE por MEF: tope 5% (500 bps) salvo pasivos/estado de excepción,
    sectores protegidos contra rebajas, financiamiento asegurado, sin alterar límite de deuda, reporte en 60 días. -/
def validarModificacionPresupuestariaArt118 (esRebaja : Bool) (sector : SectorProtegidoRebajaArt118)
    (pgeAprobado variacion : CentavosUSD) (esPasivosOEstadoExcepcion tieneFinanciamiento modificaLimiteDeuda : Bool)
    (diasReporteAsamblea : Dias) : Bool :=
  let rebajaValida :=
    if !esRebaja then true
    else match sector with
      | .gastoGeneralPGE => true
      | _ => false
  let tope := aplicarPuntosBase pgeAprobado.valor limiteModificacionPGEBpsArt118
  let dentroTope5 := esPasivosOEstadoExcepcion || decide (variacion.valor ≤ tope)
  rebajaValida && dentroTope5 && tieneFinanciamiento && !modificaLimiteDeuda &&
  decide (diasReporteAsamblea.valor ≤ plazoReporteAsambleaModifDiasArt118.valor)

/-- Art. 118 innum. 1 COPLAFIP: Incrementos PGE > 5% requieren solicitud presidencial a la Asamblea Nacional con financiamiento. -/
def modificacionMayorCincoPctAsambleaArt118_1 (solicitadaPorPresidente tieneFinanciamiento respetaReglasFiscales : Bool) : Bool :=
  solicitadaPorPresidente && tieneFinanciamiento && respetaReglasFiscales

/-- Art. 118 innum. 2 COPLAFIP: Uso de asignación para contingencias fiscales únicamente por materialización de riesgos fiscales. -/
def modificacionContingenciasFiscalesArt118_2 (porMaterializacionRiesgoFiscal reportadoEnEvaluacionSemestral : Bool) : Bool :=
  porMaterializacionRiesgoFiscal && reportadoEnEvaluacionSemestral

/-- Art. 119 COPLAFIP: Evaluación global trimestral PGE puesta en conocimiento de Presidente y Asamblea en <= 45 días;
    informe semestral GAD a su legislativo en <= 90 días. -/
def evaluacionPresupuestariaEnPlazoArt119 (esGAD : Bool) (diasPresentacion : Dias) : Bool :=
  if esGAD then decide (diasPresentacion.valor ≤ plazoInformeSemestralGADDiasArt119.valor)
  else decide (diasPresentacion.valor ≤ plazoEvaluacionTrimestralPGEDiasArt119.valor)

/-- Art. 120 COPLAFIP: Normas de seguimiento y evaluación financiera dictadas por MEF son obligatorias para todo el sector público. -/
def obligatoriedadNormasEvaluacionArt120 (dictadaPorMEF : Bool) : Bool :=
  dictadaPorMEF

/-- Art. 121 COPLAFIP: Clausura presupuestaria el 31 de diciembre; prohibido contraer compromisos posteriores sobre ejercicio clausurado;
    compromisos anuales no devengados se anulan (plurianuales abiertos se conservan). -/
def clausuraPresupuestariaArt121 (mesClausura diaClausura : Nat) (esCompromisoPosteriorACierre esPlurianualAbierto : Bool) : Bool :=
  mesClausura == 12 && diaClausura == 31 && (!esCompromisoPosteriorACierre || esPlurianualAbierto)

/-- Art. 122 COPLAFIP: Liquidación del PGE y resto del Sector Público expedida hasta el 1 de marzo del año siguiente
    (validando días calendario reales de enero ≤ 31, febrero ≤ 29 y 1 de marzo). -/
def liquidacionPresupuestariaEnPlazoArt122 (mesExpedicion diaExpedicion : Nat) : Bool :=
  diaExpedicion ≥ 1 &&
  ((mesExpedicion == 1 && diaExpedicion ≤ 31) ||
   (mesExpedicion == 2 && diaExpedicion ≤ 29) ||
   (mesExpedicion == 3 && diaExpedicion == 1))

/-- Art. 123 COPLAFIP: Calificación como endeudamiento público; títulos valores/Notas del Tesoro < 360 días se excluyen,
    >= 360 días constituyen endeudamiento público; deudas con IESS/ISSFA/ISSPOL son deuda pública innegable. -/
def constituyeEndeudamientoPublicoArt123 (t : TransaccionEndeudamientoArt123) (plazoDias : Dias) : Bool :=
  match t with
  | .contratoMutuoOBonos => true
  | .obligacionImpagaPresupuestoClausurado => true
  | .deudaConSeguridadSocial => true
  | .tituloValorONotaDelTesoro => decide (plazoDias.valor ≥ plazoMinimoTituloDeudaDiasArt123.valor)
  | _ => false

/-- Art. 127 COPLAFIP: Entidad contratante o designada por resolución MEF ejecuta proyectos financiados con deuda. -/
def entidadEjecutoraEndeudamientoArt127 (esPGE designadaPorResolucionMEF esContratante : Bool) : Bool :=
  if esPGE then designadaPorResolucionMEF else esContratante

/-- Art. 127 innum. 1 COPLAFIP: Pago de saldos deudores clausurados con títulos de deuda/CETES hasta 3% del PIB (300 bps);
    prohibida negociación por debajo del valor de mercado. -/
def validarPagoSaldosConTitulosArt127_1 (montoTotalSaldos pib : CentavosUSD) (aceptadoPorPartes precioNegociado valorMercado : CentavosUSD) : Bool :=
  let tope3Pct := aplicarPuntosBase pib.valor topePagoSaldosConTitulosBpsArt127_1
  aceptadoPorPartes.valor == 1 &&
  decide (montoTotalSaldos.valor ≤ tope3Pct) &&
  decide (precioNegociado.valor ≥ valorMercado.valor)

/-- Art. 128 COPLAFIP: Todo contrato de deuda pública con extranjeros conlleva renuncia implícita a reclamación diplomática. -/
def renunciaViaDiplomaticaDeudaArt128 (renunciaReclamacionDiplomatica : Bool) : Bool :=
  renunciaReclamacionDiplomatica

/-- Art. 129 COPLAFIP: Prohibición de operaciones de crédito a privados (salvo banca pública, anticipos o decreto ejecutivo + Comité)
    y prohibición de financiar gasto permanente con deuda salvo excepción constitucional. -/
def operacionCreditoYGastoDeudaArt129 (destino : DestinoCreditoArt129) (autorizadoComiteYDecreto excepcionConstitucional : Bool) : Bool :=
  match destino with
  | .entidadPublicaOBancaPublica => true
  | .personaPrivadaAnticipo => true
  | .personaPrivadaCreditoOrdinario => autorizadoComiteYDecreto
  | .gastoPermanenteConDeudaSinExcepcionConstitucional => excepcionConstitucional

/-- Art. 130 COPLAFIP: Prohibición de comprometer rentas o activos específicos, salvo proyectos con capacidad de pago. -/
def compromisoActivosEnDeudaArt130 (comprometeRentasEspecificas proyectoConCapacidadPagoYSustento : Bool) : Bool :=
  !comprometeRentasEspecificas || proyectoConCapacidadPagoYSustento

/-- Art. 130 innum. 1 COPLAFIP: Contratos de deuda con Sector Financiero Público respaldados por pignoración de rentas en BCE. -/
def pignoracionRentasDeudaBancaPublicaArt130_1 (conSectorFinancieroPublico pignoraTotalIngresosEnBCE : Bool) : Bool :=
  !conSectorFinancieroPublico || pignoraTotalIngresosEnBCE

/-- Art. 131 COPLAFIP: Prohibido pagar remuneraciones al trabajo con títulos de deuda salvo dictamen judicial o ley;
    otras obligaciones admiten dación en pago a justo precio por acuerdo. -/
def pagoObligacionesConTitulosArt131 (t : TipoObligacionPagoTitulosArt131) (justoPrecioYAcuerdo : Bool) : Bool :=
  match t with
  | .remuneracionTrabajoSinSentenciaNiLey => false
  | .remuneracionTrabajoPorDictamenJudicialOLey => true
  | .otraObligacionPorAcuerdoJustoPrecio => justoPrecioYAcuerdo

/-- Art. 132 COPLAFIP: Obligación de registrar todo instrumento representativo de deuda pública en el MEF. -/
def registroInstrumentoDeudaArt132 (registradoEnMEF : Bool) : Bool :=
  registradoEnMEF

/-- Art. 133 COPLAFIP: Inyección de crédito a EPs o EFPs requiere proyecto prioritario de infraestructura/capacidad de pago
    y términos de restitución en la resolución. -/
def inyeccionCreditoPrioritarioEPArt133 (priorizadoPlanificacion tieneCapacidadPago constaRestitucionEnResolucion : Bool) : Bool :=
  priorizadoPlanificacion && tieneCapacidadPago && constaRestitucionEnResolucion

/-- Art. 134 COPLAFIP: Participación de empresas del país prestamista válida solo si el financiamiento es rentable, ventajoso o concesional. -/
def estipulacionEmpresasPrestamistaArt134 (terminosRentablesVentajososOConcesionales : Bool) : Bool :=
  terminosRentablesVentajososOConcesionales

/-- Art. 135 COPLAFIP: Obligación de reportar tenencia de títulos valores de deuda pública interna o externa al MEF. -/
def reporteTenenciaTitulosDeudaArt135 (reportadoAMEF : Bool) : Bool :=
  reportadoAMEF

/-- Art. 136 COPLAFIP: Modificaciones sustanciales de deuda siguen el trámite vigente a la fecha en que se concretan. -/
def tramiteModificacionSustancialDeudaArt136 (aplicaTramiteVigenteFechaModificacion : Bool) : Bool :=
  aplicaTramiteVigenteFechaModificacion

/-- Art. 137 COPLAFIP: Contratos conexos exentos de LOSNCP bajo procedimientos MEF; reserva temporal hasta culminar operación. -/
def regimenContratacionYReservaDeudaArt137 (procedimientoMEF operacionCulminada publicadaInmediatamenteDespues : Bool) : Bool :=
  procedimientoMEF && (!operacionCulminada || publicadaInmediatamenteDespues)

/-- Art. 138 COPLAFIP: Integración del Comité de Deuda y Financiamiento (Presidente, MinFinanzas, SecPlanificación = 3 + Secretario asesor). -/
def validarComiteDeudaArt138 (miembrosConVoto : Nat) (actuaSubsecretarioEndeudamientoComoSecretario : Bool) : Bool :=
  miembrosConVoto == 3 && actuaSubsecretarioEndeudamientoComoSecretario

/-- Art. 139 COPLAFIP: Autorización del Comité de Deuda para PGE; líneas contingentes del BCE autorizadas por Junta Financiera y Monetaria. -/
def autorizacionEndeudamientoComiteArt139 (esLineaContingenteBCE autorizadoPorJunta autorizadoPorComite : Bool) : Bool :=
  if esLineaContingenteBCE then autorizadoPorJunta else autorizadoPorComite

/-- Art. 140 COPLAFIP: Contratos de mutuo multilaterales/gobiernos/comerciales/proveedores <= 0.15% PGE (15 bps) sin garantía soberana
    y mutuo interno GAD/deuda flotante no requieren análisis previo del Comité antes de negociación formal. -/
def requiereAnalisisPrevioComiteDeudaArt140 (esMutuoInternoGADOFlotante tieneGarantiaSoberana : Bool)
    (montoPrestamo pge : CentavosUSD) : Bool :=
  if esMutuoInternoGADOFlotante then false
  else if tieneGarantiaSoberana then true
  else
    let umbral := aplicarPuntosBase pge.valor umbralSinAnalisisComiteBpsArt140
    decide (montoPrestamo.valor > umbral)

/-- Art. 141 COPLAFIP: Verificación previa por MEF de límite de endeudamiento, sostenibilidad financiera y prioridad del proyecto. -/
def verificacionPreviaEndeudamientoArt141 (dentroLimiteDeuda sostenibleYConveniente proyectoDeclaradoPrioritario : Bool) : Bool :=
  dentroLimiteDeuda && sostenibleYConveniente && proyectoDeclaradoPrioritario

/-- Art. 142 COPLAFIP: Emisión de títulos requiere aprobación MEF; banca pública > 0.15% PGE (15 bps) anuales
    requiere análisis y recomendación del MEF. -/
def validarEmisionTitulosValoresArt142 (esBancaPublica : Bool) (montoEmisionAnual pge : CentavosUSD)
    (aprobadoPorMEF analisisYRecomendacionMEF : Bool) : Bool :=
  let superaUmbral := decide (montoEmisionAnual.valor > aplicarPuntosBase pge.valor umbralEmisionBancaPublicaBpsArt142)
  aprobadoPorMEF && (!esBancaPublica || !superaUmbral || analisisYRecomendacionMEF)

/-- Art. 143 COPLAFIP: Instrumentación de emisión de bonos/títulos mediante escritura pública. -/
def instrumentacionEscrituraEmisionArt143 (constaEnEscrituraPublica : Bool) : Bool :=
  constaEnEscrituraPublica

/-- Art. 144 COPLAFIP: Negociación universal en bolsas/plataformas, excepto transacciones directas entre entidades públicas;
    reporte inmediato y gratuito a bolsas. -/
def negociacionBonosEnBolsaArt144 (entreEntidadesPublicasDirecta negociadaEnBolsa infoEnviadaABolsa : Bool) : Bool :=
  (entreEntidadesPublicasDirecta || negociadaEnBolsa) && infoEnviadaABolsa

/-- Art. 145 COPLAFIP: Pago de capital e intereses mediante el BCE como agente oficial, salvo emisiones propias de banca pública. -/
def agentePagoDeudaPublicaArt145 (esEmisionPropiaBancaPublica pagadoMedianteBCE : Bool) : Bool :=
  esEmisionPropiaBancaPublica || pagadoMedianteBCE

/-- Art. 146 COPLAFIP: Garantía soberana exige plazo >= 360 días, capacidad de pago, restitución, y excluye privados
    salvo banca pública o empresas con >= 70% (7000 bps) de acciones del Estado. -/
def elegibleGarantiaSoberanaArt146 (beneficiario : TipoBeneficiarioGarantiaArt146) (plazoDias : Dias)
    (accionesEstado totalAcciones : Nat) (tieneCapacidadPagoYRestitucion : Bool) : Bool :=
  let plazoOk := decide (plazoDias.valor ≥ plazoMinimoGarantiaSoberanaDiasArt146.valor)
  let beneficiarioOk :=
    match beneficiario with
    | .entidadPublicaOSubsidiaria => true
    | .bancaPublica => true
    | .empresaPrivadaConAccionesEstatales =>
        decide (accionesEstado ≥ aplicarPuntosBase totalAcciones participacionEstatalMinimaGarantiaBpsArt146)
    | .personaNaturalOJuridicaPrivadaSinParticipacion => false
  plazoOk && beneficiarioOk && tieneCapacidadPagoYRestitucion

/-- Art. 147 COPLAFIP: Subrogación del MEF ante impago de deuda garantizada y recuperación vía débito o coactiva. -/
def recuperacionGarantiaSoberanaArt147 (pagoMEFPorIncumplimiento ejercioDebitoOCoactiva : Bool) : Bool :=
  !pagoMEFPorIncumplimiento || ejercioDebitoOCoactiva

/-- Art. 148 COPLAFIP: Sistema único de contabilidad SPNF; empresas públicas pueden usar sistema propio con reporte consolidado al MEF. -/
def sistemaContabilidadSPNFArt148 (esEmpresaPublica usaSistemaUnico reporteConsolidadoMEF : Bool) : Bool :=
  if esEmpresaPublica then reporteConsolidadoMEF else usaSistemaUnico

/-- Art. 149 COPLAFIP: Inclusión contable de todos los recursos financieros y materiales administrados, aun de terceros. -/
def registroContableUniversalArt149 (incluyeRecursosPropiosYTerceros : Bool) : Bool :=
  incluyeRecursosPropiosYTerceros

/-- Art. 150 COPLAFIP: Establecimiento obligatorio en cada entidad de unidad encargada de Contabilidad Gubernamental. -/
def unidadContabilidadEntidadArt150 (tieneUnidadContable : Bool) : Bool :=
  tieneUnidadContable

/-- Art. 151 COPLAFIP: Mantenimiento de información contable y presupuestaria individualizada por ente y unidad ejecutora. -/
def individualizacionContableArt151 (datosIndividualizadosSegunMEF : Bool) : Bool :=
  datosIndividualizadosSegunMEF

/-- Art. 152 COPLAFIP: Legalización financiera y suspensión de asignaciones/transferencias PGE si transcurren > 60 días
    desde fin de mes sin envío de información financiera y presupuestaria. -/
def evaluarSuspensionTransferenciasContablesArt152 (diasTranscurridosSinEnvio : Dias) (informacionLegalizadaEnviada : Bool) : Bool :=
  !informacionLegalizadaEnviada && decide (diasTranscurridosSinEnvio.valor > plazoSuspensionTransferenciasContablesDiasArt152.valor)

/-- Art. 153 COPLAFIP: Contabilización de hechos económicos en la fecha de ocurrencia sin anticipación ni postergación. -/
def registroEnFechaOcurrenciaArt153 (registradoEnFechaOcurrencia : Bool) : Bool :=
  registradoEnFechaOcurrencia

/-- Art. 155 innum. 1 COPLAFIP: Atrasos en pagos; plazo supletorio de vencimiento de 90 días desde devengamiento
    cuando no haya plazo fijado por ley, acto administrativo o contrato. -/
def evaluarAtrasoPagoGastoArt155_1 (tienePlazoFijadoExpreso pagado : Bool)
    (diasDesdeDevengamiento diasDesdeVencimientoExpreso : Dias) : Bool :=
  if pagado then false
  else if tienePlazoFijadoExpreso then decide (diasDesdeVencimientoExpreso.valor > 0)
  else decide (diasDesdeDevengamiento.valor > plazoVencimientoSupletorioDiasArt155_1.valor)

/-- Art. 156 COPLAFIP: Conservación de registros financieros y respaldos por 7 años en medios digitales con firma electrónica. -/
def cumpleConservacionRegistrosArt156 (aniosConservados : Anios) (enMedioDigitalConFirmaElectronica : Bool) : Bool :=
  decide (aniosConservados.valor ≥ plazoConservacionContableAniosArt156.valor) && enMedioDigitalConFirmaElectronica

/-- Art. 157 COPLAFIP: Consolidación y agregación de estados financieros del Sector Público por el MEF. -/
def consolidacionFinancieraMEFArt157 (validadoYProcesadoPorMEF : Bool) : Bool :=
  validadoYProcesadoPorMEF

/-- Art. 158 COPLAFIP: Facultad privativa del MEF para expedir principios y normas técnicas contables obligatorias. -/
def facultadPrivativaContableMEFArt158 (emitidoPorMEF : Bool) : Bool :=
  emitidoPorMEF

/-- Art. 159 COPLAFIP: Publicación semestral (<= 6 meses) de información consolidada del SPNF por el MEF. -/
def publicacionSemestralConsolidadaArt159 (mesesDesdeUltimaPublicacion : Meses) : Bool :=
  decide (mesesDesdeUltimaPublicacion.valor ≤ periodicidadPublicacionConsolidadaMesesArt159.valor)

/-- Art. 160 innum. 1 COPLAFIP: Actualización del Plan Financiero del Tesoro Nacional dentro de los primeros 15 días del año
    y trimestralmente, sin afectar asignaciones constitucionales. -/
def validarPlanFinancieroTesoroArt160_1 (diasInicioAnio : Dias) (actualizadoTrimestral afectaAsignacionConstitucional : Bool) : Bool :=
  decide (diasInicioAnio.valor ≥ 1) &&
  decide (diasInicioAnio.valor ≤ plazoActualizacionPlanFinancieroDiasArt160_1.valor) &&
  actualizadoTrimestral && !afectaAsignacionConstitucional

/-- Art. 161 COPLAFIP: Sistema Único de Cuentas y autonomía absoluta contable, operativa y de gestión de cuentas de Seguridad Social. -/
def autonomiaCuentaSeguridadSocialArt161 (esCuentaSeguridadSocial hayIntervencionEstatal : Bool) : Bool :=
  !esCuentaSeguridadSocial || !hayIntervencionEstatal

/-- Art. 162 COPLAFIP: Manejo de recursos públicos a través de la banca pública (cobro/pago/transferencia posible por otras entidades). -/
def manejoRecursosBancaPublicaArt162 (esCobroPagoOTransferencia manejadoEnBancaPublica : Bool) : Bool :=
  manejadoEnBancaPublica || esCobroPagoOTransferencia

/-- Art. 163 COPLAFIP: Acreditación obligatoria en BCE, pago con obligación exigible y afectación previa,
    e inaplicabilidad del sigilo bancario salvo créditos de banca pública a privados. -/
def operacionCUTNYBancoCentralArt163 (acreditadoEnBCE obligacionExigibleConAfectacion : Bool)
    (esCreditoBancaPublicaAPrivado aplicaSigiloBancario : Bool) : Bool :=
  acreditadoEnBCE && obligacionExigibleConAfectacion && (!aplicaSigiloBancario || esCreditoBancaPublicaAPrivado)

/-- Art. 164 COPLAFIP: Restitución total de rendimientos a la CUTN (salvo comisiones autorizadas) y exención de toda retención. -/
def exencionYRestitucionCUTNArt164 (rendimientosRestituidosACUTN exentaDeRetencionTributaria : Bool) : Bool :=
  rendimientosRestituidosACUTN && exentaDeRetencionTributaria

/-- Art. 165 COPLAFIP: Fondos de reposición para pagos urgentes deben liquidarse dentro del ejercicio fiscal correspondiente. -/
def liquidacionFondoReposicionArt165 (liquidadoEnMismoEjercicio : Bool) : Bool :=
  liquidadoEnMismoEjercicio

/-- Art. 166 COPLAFIP: Administración por el MEF de los excedentes de liquidez de la Cuenta Única del Tesoro Nacional. -/
def gestionExcedentesLiquidezCUTNArt166 (administradoPorMEF : Bool) : Bool :=
  administradoPorMEF

/-- Art. 167 COPLAFIP: Excedentes de caja al cierre fiscal en entidades PGE y GADs constituyen ingresos de caja del siguiente ejercicio. -/
def arrastreExcedentesCajaArt167 (registradoIngresoCajaSiguienteEjercicio : Bool) : Bool :=
  registradoIngresoCajaSiguienteEjercicio

/-- Art. 168 COPLAFIP: Inversión de recursos públicos en el extranjero requiere autorización previa MEF, salvo activos internacionales del BCE (RILD). -/
def autorizacionInversionExtranjeroArt168 (esActivoInternacionalBCE tieneAutorizacionPreviaMEF : Bool) : Bool :=
  esActivoInternacionalBCE || tieneAutorizacionPreviaMEF

/-- Art. 169 COPLAFIP: Autorización privativa MEF de pasaportes/especies valoradas (excepto GAD, SS, EP) y prohibición de cobro sin comprobante. -/
def emisionEspeciesYTarifasArt169 (esGAD_SS_EP autorizadoPorMEF mediaComprobanteOEspecie : Bool) : Bool :=
  (esGAD_SS_EP || autorizadoPorMEF) && mediaComprobanteOEspecie

/-- Art. 170 COPLAFIP: Cumplimiento inmediato de sentencias ejecutoriadas e inembargabilidad absoluta de la CUTN. -/
def ejecucionSentenciaEInembargabilidadCUTNArt170 (cumpleSentenciaConPresupuestoEntidad intentaEmbargarCUTN : Bool) : Bool :=
  cumpleSentenciaConPresupuestoEntidad && !intentaEmbargarCUTN

/-- Art. 171 COPLAFIP: Notas del Tesoro <= 8% (800 bps) de gastos PGE, plazo total (incluyendo canjes/novaciones) < 360 días,
    y prohibición de inversión por el Banco Central. -/
def validarNotasDelTesoroArt171 (montoEmision gastoTotalPGE : CentavosUSD) (plazoTotalDesdeColocacionInicial : Dias)
    (invierteBCE constaEscrituraPublica : Bool) : Bool :=
  let tope8Pct := aplicarPuntosBase gastoTotalPGE.valor topeNotasTesoroBpsArt171
  decide (montoEmision.valor ≤ tope8Pct) &&
  decide (plazoTotalDesdeColocacionInicial.valor < plazoLimiteNotasTesoroDiasArt171.valor) &&
  !invierteBCE && constaEscrituraPublica

/-- Art. 172 COPLAFIP: Conminación obligatoria del MEF para suscripción de convenios de extinción de obligaciones entre entidades estatales. -/
def extincionObligacionesInterinstitucionalesArt172 (pagoCompensacionOCondonacion suscribeConvenioEnPlazo : Bool) : Bool :=
  pagoCompensacionOCondonacion && suscribeConvenioEnPlazo

/-- Art. 173 COPLAFIP: Manejo integrado de liquidez por el BCE en coordinación con MEF sin afectar disponibilidad ni exigibilidad inmediata. -/
def manejoIntegradoLiquidezBCEArt173 (mantieneDisponibilidadYExigibilidadInmediata : Bool) : Bool :=
  mantieneDisponibilidadYExigibilidadInmediata

/-- Art. 174 COPLAFIP: Libre acceso ciudadano a información financiera, exceptuando planes y estrategias de negocio de EPs y Banca Pública. -/
def accesoInfoFinancieraPublicaArt174 (esPlanOEstrategiaNegocioEPoBancaPublica : Bool) : Bool :=
  !esPlanOEstrategiaNegocioEPoBancaPublica

/-- Art. 175 COPLAFIP: Transparencia fiscal obligatoria con información mínima de 4 rubros y detalles de operaciones de deuda (Art. 289 CRE). -/
def cumpleTransparenciaFiscalArt175 (proformaYLiquidacion detalleEntidadesAuditadas condicionesDeudaArt289CRE : Bool) : Bool :=
  proformaYLiquidacion && detalleEntidadesAuditadas && condicionesDeudaArt289CRE

/-- Art. 176 COPLAFIP: Publicación obligatoria de estados financieros debidamente auditados por EPs, EFPs y productores públicos. -/
def publicacionEstadosAuditadosArt176 (estadosFinancierosAuditadosPublicados : Bool) : Bool :=
  estadosFinancierosAuditadosPublicados

/-- Art. 177 COPLAFIP: Divulgación ciudadana de información financiera, presupuestaria y de gestión sin perjuicio de fiscalización. -/
def divulgacionCiudadanaFinancieraArt177 (divulgadaACiudadania : Bool) : Bool :=
  divulgadaACiudadania

/-- Art. 177 innum. 1 COPLAFIP: Sujeción a reglas fiscales, cumplimiento de liquidez/solvencia en banca pública
    y no intervención sobre fondos propios de GADs y Seguridad Social. -/
def sujecionReglasFiscalesYAutonomiaArt177_1 (esBancaPublica cumpleLiquidezYSolvencia respetaFondosPropiosGADySS : Bool) : Bool :=
  (!esBancaPublica || cumpleLiquidezYSolvencia) && respetaFondosPropiosGADySS

/-- Art. 177 innum. 2 COPLAFIP: Regla fiscal de oro: egresos permanentes solo con ingresos permanentes,
    salvo situaciones excepcionales calificadas para salud, educación o justicia. -/
def cumpleReglaOroPermanenciaArt177_2 (egresosPermanentes ingresosPermanentes : CentavosUSD)
    (sector : SectorExcepcionReglaOroArt177_2) (situacionExcepcionalCalificada : Bool) : Bool :=
  let cubiertoConPermanentes := decide (egresosPermanentes.valor ≤ ingresosPermanentes.valor)
  let excepcionValida :=
    situacionExcepcionalCalificada &&
    match sector with
    | .otroGastoPermanente => false
    | _ => true
  cubiertoConPermanentes || excepcionValida

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % del Bloque 02 (98/98 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-88", categoria := .definicion, resumen := "Fases de la programación fiscal (7 fases) con respeto a competencias y autonomías.", funcionesAsociadas := [] }
  , { unidadId := "art-88-innum-1", categoria := .regla_determinista, resumen := "Publicación dentro de 5 días del documento de programación fiscal (>= 4 años, 3 indicativos).", funcionesAsociadas := ["validarDocumentoProgramacionFiscalArt88_1"] }
  , { unidadId := "art-89", categoria := .regla_derrotable, resumen := "Elaboración de estudios fiscales e impacto económico de reformas por el MEF.", funcionesAsociadas := ["competenciaEstudiosFiscalesArt89"] }
  , { unidadId := "art-90", categoria := .definicion, resumen := "Definición del componente de ingresos públicos del SINFIP.", funcionesAsociadas := [] }
  , { unidadId := "art-90-innum-1", categoria := .regla_derrotable, resumen := "Operaciones de hedging sobre commodities por EPs nacionales y BCE sin perjuicio por no ejecución.", funcionesAsociadas := ["operacionHedgingCommoditiesArt90_1"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Destino de ingresos netos empresariales públicos nacionales al PGE y de GADs a sus presupuestos.", funcionesAsociadas := ["destinoIngresosEmpresarialesPublicosArt91"] }
  , { unidadId := "art-91-innum-1", categoria := .regla_determinista, resumen := "Liquidación de excedentes de empresas públicas de la Función Ejecutiva hasta el 31 de marzo.", funcionesAsociadas := ["liquidacionExcedentesEPArt91_1"] }
  , { unidadId := "art-92", categoria := .regla_derrotable, resumen := "Determinación y cobro delegado de ingresos del SPNF excepto ingresos propios de GADs.", funcionesAsociadas := ["competenciaCobroIngresosSPNFArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Recaudación de ingresos públicos mediante entidades financieras o medios normados.", funcionesAsociadas := ["medioRecaudacionIngresosArt93"] }
  , { unidadId := "art-95", categoria := .definicion, resumen := "Definición del componente de Presupuesto del SINFIP.", funcionesAsociadas := [] }
  , { unidadId := "art-96", categoria := .regla_derrotable, resumen := "Seis etapas obligatorias del ciclo presupuestario y lineamientos referenciales para GADs.", funcionesAsociadas := ["etapaCicloPresupuestarioArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Programación presupuestaria, techos vinculantes y proyectos > 4 años con límites previos MEF.", funcionesAsociadas := ["validarProgramacionPresupuestariaArt97"] }
  , { unidadId := "art-98", categoria := .definicion, resumen := "Definición de la fase de formulación presupuestaria.", funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Prohibición de crear preasignaciones fuera de la Constitución y anexos obligatorios de proforma PGE.", funcionesAsociadas := ["validarPreasignacionYProformaArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Inclusión de inversión solo si consta en PAI/priorizada, respeto a techos y Plan de Obras GAD.", funcionesAsociadas := ["validarProformaInstitucionalArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Observancia obligatoria de normas técnicas, clasificadores y catálogos SINFIP en proformas.", funcionesAsociadas := ["observanciaCatalogosSINFIPArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Universalidad de proformas y prohibición de egresos fuera de presupuesto.", funcionesAsociadas := ["universalidadProformaArt102"] }
  , { unidadId := "art-102-innum-1", categoria := .regla_determinista, resumen := "Tope de 3% del gasto PGE (descontados GADs) para asignación de contingencias fiscales.", funcionesAsociadas := ["validarAsignacionContingenciasFiscalesArt102_1"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Consolidación de Proforma PGE, Programación Cuatrianual y límite de endeudamiento por el MEF.", funcionesAsociadas := ["consolidacionProformaPGEArt103"] }
  , { unidadId := "art-104", categoria := .regla_derrotable, resumen := "Prohibición de donaciones a privados salvo regulación presidencial reglamentaria y partida.", funcionesAsociadas := ["permitidaDonacionPublicaArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Inclusión en presupuestos GAD de recursos por nuevas competencias con reducción en entidad cedente.", funcionesAsociadas := ["transferenciaRecursosCompetenciaGADArt105"] }
  , { unidadId := "art-105-1", categoria := .regla_determinista, resumen := "Responsabilidad del Ministro de Economía y Finanzas sujeta a la Ley Orgánica de la Función Legislativa.", funcionesAsociadas := ["responsabilidadMinistroFinanzasArt105_1"] }
  , { unidadId := "art-107", categoria := .regla_derrotable, resumen := "Prórroga presupuestaria: 31 de diciembre año anterior, o 1 de enero para GAD, Educación y Educación Superior.", funcionesAsociadas := ["fechaPresupuestoProrrogadoValidaArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Inclusión obligatoria de todo flujo de recurso público en el presupuesto correspondiente.", funcionesAsociadas := ["flujoRecursoEnPresupuestoArt108"] }
  , { unidadId := "art-109", categoria := .regla_derrotable, resumen := "Vigencia anual obligatoria de presupuestos desde el 1 de enero salvo año de posesión presidencial.", funcionesAsociadas := ["vigenciaPresupuestoAnualArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Duración del ejercicio fiscal del 1 de enero al 31 de diciembre.", funcionesAsociadas := ["enEjercicioFiscalArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Prohibiciones a entidades fuera del PGE respecto a transferencias no previstas y supuestos incompatibles.", funcionesAsociadas := ["presupuestoFueraPGEValidoArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Envío informativo en 30 días de presupuestos fuera del PGE al MEF (y Asamblea para EPs/banca).", funcionesAsociadas := ["envioPresupuestoFueraPGEArt112"] }
  , { unidadId := "art-113", categoria := .definicion, resumen := "Definición de la fase de ejecución presupuestaria.", funcionesAsociadas := [] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Carácter obligatorio de las normas de ejecución presupuestaria del MEF para el SPNF.", funcionesAsociadas := ["normativaEjecucionSPNFValidaArt114"] }
  , { unidadId := "art-116", categoria := .regla_derrotable, resumen := "Constitución y anulación de compromisos presupuestarios previa certificación.", funcionesAsociadas := ["compromisoPresupuestarioArt116"] }
  , { unidadId := "art-117", categoria := .regla_derrotable, resumen := "Generación de obligaciones y baja contable >= 5 años sin soportes ni litigio pendiente.", funcionesAsociadas := ["puedeDarDeBajaObligacionArt117"] }
  , { unidadId := "art-118", categoria := .regla_mixta, resumen := "Modificaciones PGE hasta 5% con sectores protegidos contra rebajas, financiamiento y aviso en 60 días.", funcionesAsociadas := ["validarModificacionPresupuestariaArt118"] }
  , { unidadId := "art-118-innum-1", categoria := .regla_determinista, resumen := "Aprobación por la Asamblea Nacional de modificaciones > 5% al PGE con financiamiento.", funcionesAsociadas := ["modificacionMayorCincoPctAsambleaArt118_1"] }
  , { unidadId := "art-118-innum-2", categoria := .regla_determinista, resumen := "Modificaciones con cargo a asignación para contingencias fiscales únicamente ante riesgos materializados.", funcionesAsociadas := ["modificacionContingenciasFiscalesArt118_2"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Evaluación global trimestral del PGE (45 días) e informe semestral GAD (90 días).", funcionesAsociadas := ["evaluacionPresupuestariaEnPlazoArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Obligatoriedad de normas de seguimiento y evaluación financiera dictadas por el MEF.", funcionesAsociadas := ["obligatoriedadNormasEvaluacionArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Clausura presupuestaria el 31 de diciembre y anulación de compromisos anuales no devengados.", funcionesAsociadas := ["clausuraPresupuestariaArt121"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Liquidación presupuestaria del PGE y sector público hasta el 1 de marzo del año siguiente.", funcionesAsociadas := ["liquidacionPresupuestariaEnPlazoArt122"] }
  , { unidadId := "art-123", categoria := .regla_derrotable, resumen := "Definición y exclusiones del endeudamiento público (umbral 360 días) y pasivos contingentes.", funcionesAsociadas := ["constituyeEndeudamientoPublicoArt123"] }
  , { unidadId := "art-124", categoria := .no_operativa, resumen := "Artículo derogado expresamente por el Art. 32 de la Ley s/n (R.O. 253-S, 24-VII-2020).", funcionesAsociadas := [] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Entidad responsable de la ejecución de proyectos o programas financiados con endeudamiento.", funcionesAsociadas := ["entidadEjecutoraEndeudamientoArt127"] }
  , { unidadId := "art-127-innum-1", categoria := .regla_derrotable, resumen := "Pago de saldos deudores clausurados con títulos de deuda/CETES hasta 3% PIB sin descuento bajo mercado.", funcionesAsociadas := ["validarPagoSaldosConTitulosArt127_1"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Renuncia implícita a reclamación por vía diplomática en contratos de deuda pública con extranjeros.", funcionesAsociadas := ["renunciaViaDiplomaticaDeudaArt128"] }
  , { unidadId := "art-129", categoria := .regla_derrotable, resumen := "Prohibición de crédito público a privados (salvo excepciones) y de usar deuda para gasto permanente.", funcionesAsociadas := ["operacionCreditoYGastoDeudaArt129"] }
  , { unidadId := "art-130", categoria := .regla_derrotable, resumen := "Prohibición de comprometer rentas o activos específicos salvo proyectos con capacidad de pago.", funcionesAsociadas := ["compromisoActivosEnDeudaArt130"] }
  , { unidadId := "art-130-innum-1", categoria := .regla_determinista, resumen := "Respaldo mediante pignoración de rentas en BCE para deuda con Sector Financiero Público.", funcionesAsociadas := ["pignoracionRentasDeudaBancaPublicaArt130_1"] }
  , { unidadId := "art-131", categoria := .regla_derrotable, resumen := "Prohibición de pagar remuneraciones laborales con títulos de deuda salvo sentencia o ley.", funcionesAsociadas := ["pagoObligacionesConTitulosArt131"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Registro obligatorio de todo título o instrumento de deuda pública en el MEF.", funcionesAsociadas := ["registroInstrumentoDeudaArt132"] }
  , { unidadId := "art-133", categoria := .regla_derrotable, resumen := "Operaciones de crédito del MEF para inyección a EPs/EFPs con proyectos prioritarios y restitución.", funcionesAsociadas := ["inyeccionCreditoPrioritarioEPArt133"] }
  , { unidadId := "art-134", categoria := .regla_derrotable, resumen := "Estipulaciones de participación de empresas del país prestamista solo en términos rentables o concesionales.", funcionesAsociadas := ["estipulacionEmpresasPrestamistaArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Reporte obligatorio de tenencia de títulos valores de deuda pública interna o externa al MEF.", funcionesAsociadas := ["reporteTenenciaTitulosDeudaArt135"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Trámite vigente a la fecha de concreción para modificaciones sustanciales de operaciones de deuda.", funcionesAsociadas := ["tramiteModificacionSustancialDeudaArt136"] }
  , { unidadId := "art-137", categoria := .regla_derrotable, resumen := "Exención LOSNCP de contratos conexos a deuda pública y reserva temporal hasta culminar operación.", funcionesAsociadas := ["regimenContratacionYReservaDeudaArt137"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Integración del Comité de Deuda y Financiamiento (3 miembros) y secretaría técnica.", funcionesAsociadas := ["validarComiteDeudaArt138"] }
  , { unidadId := "art-139", categoria := .regla_derrotable, resumen := "Autorización de operaciones de deuda por el Comité de Deuda y excepción para líneas contingentes BCE.", funcionesAsociadas := ["autorizacionEndeudamientoComiteArt139"] }
  , { unidadId := "art-140", categoria := .regla_derrotable, resumen := "Deberes del Comité de Deuda y exención de análisis previo hasta 0.15% PGE sin garantía soberana.", funcionesAsociadas := ["requiereAnalisisPrevioComiteDeudaArt140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Verificación previa por el MEF de límite de endeudamiento, sostenibilidad y prioridad del proyecto.", funcionesAsociadas := ["verificacionPreviaEndeudamientoArt141"] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Aprobación MEF de emisiones de títulos y análisis obligatorio para banca pública > 0.15% PGE.", funcionesAsociadas := ["validarEmisionTitulosValoresArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Instrumentación mediante escritura pública de emisiones de bonos o títulos de deuda.", funcionesAsociadas := ["instrumentacionEscrituraEmisionArt143"] }
  , { unidadId := "art-144", categoria := .regla_derrotable, resumen := "Negociación bursátil universal de bonos salvo operaciones directas entre entidades públicas.", funcionesAsociadas := ["negociacionBonosEnBolsaArt144"] }
  , { unidadId := "art-145", categoria := .regla_derrotable, resumen := "Pago de capital e intereses mediante el BCE como agente oficial salvo banca pública competente.", funcionesAsociadas := ["agentePagoDeudaPublicaArt145"] }
  , { unidadId := "art-146", categoria := .regla_derrotable, resumen := "Garantía soberana: plazo >= 360 días, capacidad de pago y tope >= 70% de participación estatal.", funcionesAsociadas := ["elegibleGarantiaSoberanaArt146"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Subrogación del MEF en garantías honradas y recuperación por débito o jurisdicción coactiva.", funcionesAsociadas := ["recuperacionGarantiaSoberanaArt147"] }
  , { unidadId := "art-148", categoria := .regla_derrotable, resumen := "Sistema único de contabilidad SPNF y obligación de reporte consolidado para empresas públicas.", funcionesAsociadas := ["sistemaContabilidadSPNFArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Registro contable universal de recursos financieros y materiales propios o de terceros.", funcionesAsociadas := ["registroContableUniversalArt149"] }
  , { unidadId := "art-150", categoria := .regla_determinista, resumen := "Establecimiento obligatorio de unidad contable en cada entidad del sector público.", funcionesAsociadas := ["unidadContabilidadEntidadArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Individualización de información contable y presupuestaria por ente y unidad ejecutora.", funcionesAsociadas := ["individualizacionContableArt151"] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Legalización financiera y suspensión de transferencias tras > 60 días sin envío de información.", funcionesAsociadas := ["evaluarSuspensionTransferenciasContablesArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Contabilización en la fecha de ocurrencia dentro del período mensual sin anticipación ni postergación.", funcionesAsociadas := ["registroEnFechaOcurrenciaArt153"] }
  , { unidadId := "art-154", categoria := .definicion, resumen := "Definición del principio contable del devengado y registro de flujos de caja.", funcionesAsociadas := [] }
  , { unidadId := "art-155", categoria := .definicion, resumen := "Definición de obligaciones pendientes de pago al 31 de diciembre.", funcionesAsociadas := [] }
  , { unidadId := "art-155-innum-1", categoria := .regla_derrotable, resumen := "Atrasos en pagos y plazo supletorio de vencimiento de 90 días desde el devengamiento.", funcionesAsociadas := ["evaluarAtrasoPagoGastoArt155_1"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Conservación obligatoria por 7 años de registros financieros en medios digitales con firma electrónica.", funcionesAsociadas := ["cumpleConservacionRegistrosArt156"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Validación y consolidación de estados financieros del Sector Público por el MEF.", funcionesAsociadas := ["consolidacionFinancieraMEFArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Facultad privativa del MEF para expedir principios y normas técnicas contables obligatorias.", funcionesAsociadas := ["facultadPrivativaContableMEFArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Publicación semestral (<= 6 meses) de la información consolidada del SPNF por el MEF.", funcionesAsociadas := ["publicacionSemestralConsolidadaArt159"] }
  , { unidadId := "art-160", categoria := .definicion, resumen := "Definición del componente de Tesorería, Cuenta Única del Tesoro Nacional y Programación de Caja.", funcionesAsociadas := [] }
  , { unidadId := "art-160-innum-1", categoria := .regla_determinista, resumen := "Plan Financiero del Tesoro Nacional actualizado en los primeros 15 días del año y trimestralmente.", funcionesAsociadas := ["validarPlanFinancieroTesoroArt160_1"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Sistema Único de Cuentas y autonomía absoluta de las cuentas y fondos de Seguridad Social.", funcionesAsociadas := ["autonomiaCuentaSeguridadSocialArt161"] }
  , { unidadId := "art-162", categoria := .regla_derrotable, resumen := "Manejo de recursos públicos vía banca pública y facultades de cobro, pago o transferencia.", funcionesAsociadas := ["manejoRecursosBancaPublicaArt162"] }
  , { unidadId := "art-163", categoria := .regla_derrotable, resumen := "Operación de la CUTN en el BCE, obligación previa exigible e inaplicabilidad del sigilo bancario.", funcionesAsociadas := ["operacionCUTNYBancoCentralArt163"] }
  , { unidadId := "art-164", categoria := .regla_derrotable, resumen := "Restitución íntegra de rendimientos a la CUTN y exención total de retenciones tributarias.", funcionesAsociadas := ["exencionYRestitucionCUTNArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Establecimiento de fondos de reposición con liquidación obligatoria dentro del mismo ejercicio fiscal.", funcionesAsociadas := ["liquidacionFondoReposicionArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Administración por el MEF de excedentes de liquidez de la Cuenta Única del Tesoro Nacional.", funcionesAsociadas := ["gestionExcedentesLiquidezCUTNArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Incorporación de excedentes de caja al cierre fiscal como ingresos de caja del siguiente ejercicio.", funcionesAsociadas := ["arrastreExcedentesCajaArt167"] }
  , { unidadId := "art-168", categoria := .regla_derrotable, resumen := "Autorización previa del MEF para invertir en el extranjero, excepto activos internacionales del BCE.", funcionesAsociadas := ["autorizacionInversionExtranjeroArt168"] }
  , { unidadId := "art-169", categoria := .regla_derrotable, resumen := "Autorización MEF de especies valoradas (salvo GAD, SS y EP) y prohibición de cobro sin comprobante.", funcionesAsociadas := ["emisionEspeciesYTarifasArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Cumplimiento inmediato de sentencias ejecutoriadas e inembargabilidad de la CUTN.", funcionesAsociadas := ["ejecucionSentenciaEInembargabilidadCUTNArt170"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Notas del Tesoro <= 8% gastos PGE, plazo < 360 días incluyendo novaciones, prohibida compra por BCE.", funcionesAsociadas := ["validarNotasDelTesoroArt171"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Conminación obligatoria del MEF para convenios de extinción de obligaciones entre entidades estatales.", funcionesAsociadas := ["extincionObligacionesInterinstitucionalesArt172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Manejo integrado de liquidez por el BCE sin afectar disponibilidad ni exigibilidad inmediata.", funcionesAsociadas := ["manejoIntegradoLiquidezBCEArt173"] }
  , { unidadId := "art-174", categoria := .regla_derrotable, resumen := "Libre acceso ciudadano a información financiera salvo planes y estrategias de negocio de EP/Banca Pública.", funcionesAsociadas := ["accesoInfoFinancieraPublicaArt174"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Sistema oficial de información financiera, transparencia de deuda (Art. 289 CRE) y responsabilidad.", funcionesAsociadas := ["cumpleTransparenciaFiscalArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Publicación obligatoria de estados financieros auditados de EPs, EFPs y productores públicos.", funcionesAsociadas := ["publicacionEstadosAuditadosArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Divulgación ciudadana de información financiera, presupuestaria y de gestión.", funcionesAsociadas := ["divulgacionCiudadanaFinancieraArt177"] }
  , { unidadId := "art-177-innum-1", categoria := .regla_derrotable, resumen := "Sujeción a reglas fiscales, liquidez/solvencia en banca pública y autonomía de fondos GAD y SS.", funcionesAsociadas := ["sujecionReglasFiscalesYAutonomiaArt177_1"] }
  , { unidadId := "art-177-innum-2", categoria := .regla_derrotable, resumen := "Regla fiscal de oro: egresos permanentes financiados solo con ingresos permanentes salvo excepción en salud/educación/justicia.", funcionesAsociadas := ["cumpleReglaOroPermanenciaArt177_2"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y pruebas de fronteras exactas
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_art99_prohibe_preasignacion_no_constitucional :
    ∀ (anexos : Bool), validarPreasignacionYProformaArt99 false anexos = false := by
  intro anexos
  rfl

theorem thm_art123_nota_tesoro_menor_360_no_es_deuda :
    ∀ (d : Dias), d.valor < plazoMinimoTituloDeudaDiasArt123.valor →
      constituyeEndeudamientoPublicoArt123 .tituloValorONotaDelTesoro d = false := by
  intro d hd
  unfold constituyeEndeudamientoPublicoArt123
  simp [decide_eq_false_iff_not]
  omega

theorem thm_art123_deuda_seguridad_social_siempre_es_deuda :
    ∀ (d : Dias), constituyeEndeudamientoPublicoArt123 .deudaConSeguridadSocial d = true := by
  intro d
  rfl

theorem thm_art131_prohibe_pagar_remuneracion_con_titulos :
    ∀ (acuerdo : Bool),
      pagoObligacionesConTitulosArt131 .remuneracionTrabajoSinSentenciaNiLey acuerdo = false := by
  intro acuerdo
  rfl

theorem thm_art146_prohibe_garantia_soberana_menor_360_dias :
    ∀ (b : TipoBeneficiarioGarantiaArt146) (d : Dias) (ae ta : Nat) (cap : Bool),
      d.valor < plazoMinimoGarantiaSoberanaDiasArt146.valor →
      elegibleGarantiaSoberanaArt146 b d ae ta cap = false := by
  intro b d ae ta cap hd
  unfold elegibleGarantiaSoberanaArt146
  have hdec : decide (d.valor ≥ plazoMinimoGarantiaSoberanaDiasArt146.valor) = false := by
    simp [decide_eq_false_iff_not]; omega
  simp [hdec]

theorem thm_art171_prohibe_inversion_bce_en_notas_tesoro :
    ∀ (m g : CentavosUSD) (d : Dias) (esc : Bool),
      validarNotasDelTesoroArt171 m g d true esc = false := by
  intro m g d esc
  unfold validarNotasDelTesoroArt171
  simp

theorem thm_art177_2_otro_gasto_permanente_sin_cobertura_prohibido :
    ∀ (eg ing : CentavosUSD) (cal : Bool),
      eg.valor > ing.valor →
      cumpleReglaOroPermanenciaArt177_2 eg ing .otroGastoPermanente cal = false := by
  intro eg ing cal hgt
  unfold cumpleReglaOroPermanenciaArt177_2
  have hdec : decide (eg.valor ≤ ing.valor) = false := by
    simp [decide_eq_false_iff_not]; omega
  cases cal <;> simp [hdec]

-- Pruebas de fronteras exactas (x-1, x, x+1) y cobertura de cada función ejecutable
example :
    validarDocumentoProgramacionFiscalArt88_1 ⟨4⟩ ⟨4⟩ ⟨3⟩ true = true ∧
    validarDocumentoProgramacionFiscalArt88_1 ⟨5⟩ ⟨4⟩ ⟨3⟩ true = true ∧
    validarDocumentoProgramacionFiscalArt88_1 ⟨6⟩ ⟨4⟩ ⟨3⟩ true = false ∧
    validarDocumentoProgramacionFiscalArt88_1 ⟨5⟩ ⟨3⟩ ⟨3⟩ true = false ∧
    validarDocumentoProgramacionFiscalArt88_1 ⟨5⟩ ⟨5⟩ ⟨3⟩ true = true ∧
    validarDocumentoProgramacionFiscalArt88_1 ⟨5⟩ ⟨4⟩ ⟨2⟩ true = false ∧
    validarDocumentoProgramacionFiscalArt88_1 ⟨5⟩ ⟨4⟩ ⟨4⟩ true = true ∧
    competenciaEstudiosFiscalesArt89 true = true ∧
    operacionHedgingCommoditiesArt90_1 true true true = true ∧
    destinoIngresosEmpresarialesPublicosArt91 .empresaPublicaNacional = .presupuestoGeneralEstado ∧
    destinoIngresosEmpresarialesPublicosArt91 .empresaPublicaGAD = .presupuestoGADRespectivo ∧
    liquidacionExcedentesEPArt91_1 2 31 true = false ∧
    liquidacionExcedentesEPArt91_1 3 31 true = true ∧
    liquidacionExcedentesEPArt91_1 4 31 true = false ∧
    liquidacionExcedentesEPArt91_1 3 0 true = false ∧
    liquidacionExcedentesEPArt91_1 3 1 true = true ∧
    liquidacionExcedentesEPArt91_1 3 2 true = true ∧
    liquidacionExcedentesEPArt91_1 3 30 true = true ∧
    liquidacionExcedentesEPArt91_1 3 32 true = false ∧
    competenciaCobroIngresosSPNFArt92 false true = true ∧
    medioRecaudacionIngresosArt93 true = true ∧
    etapaCicloPresupuestarioArt96 false true true = true ∧
    validarProgramacionPresupuestariaArt97 ⟨3⟩ false = true ∧
    validarProgramacionPresupuestariaArt97 ⟨4⟩ false = true ∧
    validarProgramacionPresupuestariaArt97 ⟨5⟩ false = false ∧
    validarProgramacionPresupuestariaArt97 ⟨5⟩ true = true ∧
    validarPreasignacionYProformaArt99 true true = true ∧
    validarProformaInstitucionalArt100 true true true false false = true ∧
    observanciaCatalogosSINFIPArt101 true = true ∧
    universalidadProformaArt102 true false = true ∧
    validarAsignacionContingenciasFiscalesArt102_1 ⟨12000⟩ ⟨2000⟩ ⟨299⟩ false = true ∧
    validarAsignacionContingenciasFiscalesArt102_1 ⟨12000⟩ ⟨2000⟩ ⟨300⟩ false = true ∧
    validarAsignacionContingenciasFiscalesArt102_1 ⟨12000⟩ ⟨2000⟩ ⟨301⟩ false = false ∧
    consolidacionProformaPGEArt103 true = true ∧
    permitidaDonacionPublicaArt104 true true = true ∧
    transferenciaRecursosCompetenciaGADArt105 true true = true ∧
    responsabilidadMinistroFinanzasArt105_1 true = true := by
  decide

example :
    fechaPresupuestoProrrogadoValidaArt107 .gobiernoCentralOtrosPGE 11 31 = false ∧
    fechaPresupuestoProrrogadoValidaArt107 .gobiernoCentralOtrosPGE 12 31 = true ∧
    fechaPresupuestoProrrogadoValidaArt107 .gobiernoCentralOtrosPGE 13 31 = false ∧
    fechaPresupuestoProrrogadoValidaArt107 .gobiernoCentralOtrosPGE 12 30 = false ∧
    fechaPresupuestoProrrogadoValidaArt107 .gobiernoCentralOtrosPGE 12 32 = false ∧
    fechaPresupuestoProrrogadoValidaArt107 .gobiernoAutonomoDescentralizado 1 1 = true ∧
    fechaPresupuestoProrrogadoValidaArt107 .gobiernoAutonomoDescentralizado 2 1 = false ∧
    fechaPresupuestoProrrogadoValidaArt107 .gobiernoAutonomoDescentralizado 1 2 = false ∧
    flujoRecursoEnPresupuestoArt108 true = true ∧
    vigenciaPresupuestoAnualArt109 false 1 1 = true ∧
    vigenciaPresupuestoAnualArt109 false 2 1 = false ∧
    vigenciaPresupuestoAnualArt109 false 1 2 = false ∧
    enEjercicioFiscalArt110 1 1 12 31 = true ∧
    enEjercicioFiscalArt110 2 1 12 31 = false ∧
    enEjercicioFiscalArt110 1 2 12 31 = false ∧
    enEjercicioFiscalArt110 1 1 11 31 = false ∧
    enEjercicioFiscalArt110 1 1 13 31 = false ∧
    enEjercicioFiscalArt110 1 1 12 30 = false ∧
    enEjercicioFiscalArt110 1 1 12 32 = false ∧
    presupuestoFueraPGEValidoArt111 false false = true ∧
    envioPresupuestoFueraPGEArt112 true ⟨29⟩ true true = true ∧
    envioPresupuestoFueraPGEArt112 true ⟨30⟩ true true = true ∧
    envioPresupuestoFueraPGEArt112 true ⟨31⟩ true true = false ∧
    normativaEjecucionSPNFValidaArt114 true = true ∧
    compromisoPresupuestarioArt116 true true true = true ∧
    puedeDarDeBajaObligacionArt117 ⟨4⟩ false false true true = false ∧
    puedeDarDeBajaObligacionArt117 ⟨5⟩ false false true true = true ∧
    puedeDarDeBajaObligacionArt117 ⟨6⟩ false false true true = true := by
  decide

example :
    validarModificacionPresupuestariaArt118 false .gastoGeneralPGE ⟨10000⟩ ⟨499⟩ false true false ⟨60⟩ = true ∧
    validarModificacionPresupuestariaArt118 false .gastoGeneralPGE ⟨10000⟩ ⟨500⟩ false true false ⟨60⟩ = true ∧
    validarModificacionPresupuestariaArt118 false .gastoGeneralPGE ⟨10000⟩ ⟨501⟩ false true false ⟨60⟩ = false ∧
    validarModificacionPresupuestariaArt118 false .gastoGeneralPGE ⟨10000⟩ ⟨500⟩ false true false ⟨59⟩ = true ∧
    validarModificacionPresupuestariaArt118 false .gastoGeneralPGE ⟨10000⟩ ⟨500⟩ false true false ⟨61⟩ = false ∧
    validarModificacionPresupuestariaArt118 true .ingresosSeguridadSocial ⟨10000⟩ ⟨100⟩ false true false ⟨30⟩ = false ∧
    modificacionMayorCincoPctAsambleaArt118_1 true true true = true ∧
    modificacionContingenciasFiscalesArt118_2 true true = true ∧
    evaluacionPresupuestariaEnPlazoArt119 false ⟨44⟩ = true ∧
    evaluacionPresupuestariaEnPlazoArt119 false ⟨45⟩ = true ∧
    evaluacionPresupuestariaEnPlazoArt119 false ⟨46⟩ = false ∧
    evaluacionPresupuestariaEnPlazoArt119 true ⟨89⟩ = true ∧
    evaluacionPresupuestariaEnPlazoArt119 true ⟨90⟩ = true ∧
    evaluacionPresupuestariaEnPlazoArt119 true ⟨91⟩ = false ∧
    obligatoriedadNormasEvaluacionArt120 true = true ∧
    clausuraPresupuestariaArt121 11 31 false false = false ∧
    clausuraPresupuestariaArt121 12 31 false false = true ∧
    clausuraPresupuestariaArt121 13 31 false false = false ∧
    clausuraPresupuestariaArt121 12 30 false false = false ∧
    clausuraPresupuestariaArt121 12 32 false false = false ∧
    liquidacionPresupuestariaEnPlazoArt122 0 1 = false ∧
    liquidacionPresupuestariaEnPlazoArt122 1 1 = true ∧
    liquidacionPresupuestariaEnPlazoArt122 1 31 = true ∧
    liquidacionPresupuestariaEnPlazoArt122 1 32 = false ∧
    liquidacionPresupuestariaEnPlazoArt122 2 1 = true ∧
    liquidacionPresupuestariaEnPlazoArt122 2 29 = true ∧
    liquidacionPresupuestariaEnPlazoArt122 2 30 = false ∧
    liquidacionPresupuestariaEnPlazoArt122 3 0 = false ∧
    liquidacionPresupuestariaEnPlazoArt122 3 1 = true ∧
    liquidacionPresupuestariaEnPlazoArt122 3 2 = false ∧
    liquidacionPresupuestariaEnPlazoArt122 4 1 = false := by
  decide

example :
    constituyeEndeudamientoPublicoArt123 .tituloValorONotaDelTesoro ⟨359⟩ = false ∧
    constituyeEndeudamientoPublicoArt123 .tituloValorONotaDelTesoro ⟨360⟩ = true ∧
    constituyeEndeudamientoPublicoArt123 .tituloValorONotaDelTesoro ⟨361⟩ = true ∧
    entidadEjecutoraEndeudamientoArt127 true true false = true ∧
    validarPagoSaldosConTitulosArt127_1 ⟨299⟩ ⟨10000⟩ ⟨1⟩ ⟨100⟩ ⟨100⟩ = true ∧
    validarPagoSaldosConTitulosArt127_1 ⟨300⟩ ⟨10000⟩ ⟨1⟩ ⟨100⟩ ⟨100⟩ = true ∧
    validarPagoSaldosConTitulosArt127_1 ⟨301⟩ ⟨10000⟩ ⟨1⟩ ⟨100⟩ ⟨100⟩ = false ∧
    validarPagoSaldosConTitulosArt127_1 ⟨300⟩ ⟨10000⟩ ⟨2⟩ ⟨100⟩ ⟨100⟩ = false ∧
    validarPagoSaldosConTitulosArt127_1 ⟨300⟩ ⟨10000⟩ ⟨0⟩ ⟨100⟩ ⟨100⟩ = false ∧
    renunciaViaDiplomaticaDeudaArt128 true = true ∧
    operacionCreditoYGastoDeudaArt129 .entidadPublicaOBancaPublica false false = true ∧
    compromisoActivosEnDeudaArt130 true true = true ∧
    pignoracionRentasDeudaBancaPublicaArt130_1 true true = true ∧
    pagoObligacionesConTitulosArt131 .otraObligacionPorAcuerdoJustoPrecio true = true ∧
    registroInstrumentoDeudaArt132 true = true ∧
    inyeccionCreditoPrioritarioEPArt133 true true true = true ∧
    estipulacionEmpresasPrestamistaArt134 true = true ∧
    reporteTenenciaTitulosDeudaArt135 true = true ∧
    tramiteModificacionSustancialDeudaArt136 true = true ∧
    regimenContratacionYReservaDeudaArt137 true true true = true ∧
    validarComiteDeudaArt138 2 true = false ∧
    validarComiteDeudaArt138 3 true = true ∧
    validarComiteDeudaArt138 4 true = false ∧
    autorizacionEndeudamientoComiteArt139 true true false = true ∧
    requiereAnalisisPrevioComiteDeudaArt140 false false ⟨14⟩ ⟨10000⟩ = false ∧
    requiereAnalisisPrevioComiteDeudaArt140 false false ⟨15⟩ ⟨10000⟩ = false ∧
    requiereAnalisisPrevioComiteDeudaArt140 false false ⟨16⟩ ⟨10000⟩ = true ∧
    verificacionPreviaEndeudamientoArt141 true true true = true ∧
    validarEmisionTitulosValoresArt142 true ⟨14⟩ ⟨10000⟩ true false = true ∧
    validarEmisionTitulosValoresArt142 true ⟨15⟩ ⟨10000⟩ true false = true ∧
    validarEmisionTitulosValoresArt142 true ⟨16⟩ ⟨10000⟩ true false = false ∧
    instrumentacionEscrituraEmisionArt143 true = true ∧
    negociacionBonosEnBolsaArt144 false true true = true ∧
    agentePagoDeudaPublicaArt145 false true = true := by
  decide

example :
    elegibleGarantiaSoberanaArt146 .empresaPrivadaConAccionesEstatales ⟨359⟩ 7000 10000 true = false ∧
    elegibleGarantiaSoberanaArt146 .empresaPrivadaConAccionesEstatales ⟨360⟩ 7000 10000 true = true ∧
    elegibleGarantiaSoberanaArt146 .empresaPrivadaConAccionesEstatales ⟨361⟩ 7000 10000 true = true ∧
    elegibleGarantiaSoberanaArt146 .empresaPrivadaConAccionesEstatales ⟨360⟩ 6999 10000 true = false ∧
    elegibleGarantiaSoberanaArt146 .empresaPrivadaConAccionesEstatales ⟨360⟩ 7001 10000 true = true ∧
    recuperacionGarantiaSoberanaArt147 true true = true ∧
    sistemaContabilidadSPNFArt148 true false true = true ∧
    registroContableUniversalArt149 true = true ∧
    unidadContabilidadEntidadArt150 true = true ∧
    individualizacionContableArt151 true = true ∧
    evaluarSuspensionTransferenciasContablesArt152 ⟨59⟩ false = false ∧
    evaluarSuspensionTransferenciasContablesArt152 ⟨60⟩ false = false ∧
    evaluarSuspensionTransferenciasContablesArt152 ⟨61⟩ false = true ∧
    registroEnFechaOcurrenciaArt153 true = true ∧
    evaluarAtrasoPagoGastoArt155_1 false false ⟨89⟩ ⟨0⟩ = false ∧
    evaluarAtrasoPagoGastoArt155_1 false false ⟨90⟩ ⟨0⟩ = false ∧
    evaluarAtrasoPagoGastoArt155_1 false false ⟨91⟩ ⟨0⟩ = true ∧
    cumpleConservacionRegistrosArt156 ⟨6⟩ true = false ∧
    cumpleConservacionRegistrosArt156 ⟨7⟩ true = true ∧
    cumpleConservacionRegistrosArt156 ⟨8⟩ true = true ∧
    consolidacionFinancieraMEFArt157 true = true ∧
    facultadPrivativaContableMEFArt158 true = true ∧
    publicacionSemestralConsolidadaArt159 ⟨5⟩ = true ∧
    publicacionSemestralConsolidadaArt159 ⟨6⟩ = true ∧
    publicacionSemestralConsolidadaArt159 ⟨7⟩ = false := by
  decide

example :
    validarPlanFinancieroTesoroArt160_1 ⟨0⟩ true false = false ∧
    validarPlanFinancieroTesoroArt160_1 ⟨1⟩ true false = true ∧
    validarPlanFinancieroTesoroArt160_1 ⟨2⟩ true false = true ∧
    validarPlanFinancieroTesoroArt160_1 ⟨14⟩ true false = true ∧
    validarPlanFinancieroTesoroArt160_1 ⟨15⟩ true false = true ∧
    validarPlanFinancieroTesoroArt160_1 ⟨16⟩ true false = false ∧
    autonomiaCuentaSeguridadSocialArt161 true false = true ∧
    manejoRecursosBancaPublicaArt162 false true = true ∧
    operacionCUTNYBancoCentralArt163 true true false false = true ∧
    exencionYRestitucionCUTNArt164 true true = true ∧
    liquidacionFondoReposicionArt165 true = true ∧
    gestionExcedentesLiquidezCUTNArt166 true = true ∧
    arrastreExcedentesCajaArt167 true = true ∧
    autorizacionInversionExtranjeroArt168 false true = true ∧
    emisionEspeciesYTarifasArt169 false true true = true ∧
    ejecucionSentenciaEInembargabilidadCUTNArt170 true false = true ∧
    validarNotasDelTesoroArt171 ⟨799⟩ ⟨10000⟩ ⟨359⟩ false true = true ∧
    validarNotasDelTesoroArt171 ⟨800⟩ ⟨10000⟩ ⟨359⟩ false true = true ∧
    validarNotasDelTesoroArt171 ⟨801⟩ ⟨10000⟩ ⟨359⟩ false true = false ∧
    validarNotasDelTesoroArt171 ⟨800⟩ ⟨10000⟩ ⟨360⟩ false true = false ∧
    validarNotasDelTesoroArt171 ⟨800⟩ ⟨10000⟩ ⟨361⟩ false true = false ∧
    extincionObligacionesInterinstitucionalesArt172 true true = true ∧
    manejoIntegradoLiquidezBCEArt173 true = true ∧
    accesoInfoFinancieraPublicaArt174 false = true ∧
    cumpleTransparenciaFiscalArt175 true true true = true ∧
    publicacionEstadosAuditadosArt176 true = true ∧
    divulgacionCiudadanaFinancieraArt177 true = true ∧
    sujecionReglasFiscalesYAutonomiaArt177_1 true true true = true ∧
    cumpleReglaOroPermanenciaArt177_2 ⟨100⟩ ⟨100⟩ .salud false = true ∧
    cumpleReglaOroPermanenciaArt177_2 ⟨101⟩ ⟨100⟩ .salud true = true ∧
    cumpleReglaOroPermanenciaArt177_2 ⟨101⟩ ⟨100⟩ .otroGastoPermanente true = false := by
  decide

end LeyesEc.Fase7B.NivelA.COPLAFIP.Bloque02
