import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.LOSNCP.Bloque02

Formalización granular en Lean 4.36.0 puro (sin Mathlib) de la
**Ley Orgánica del Sistema Nacional de Contratación Pública (LOSNCP)**, Bloque 02
(Arts. 71 a 121, Disposiciones Generales y Disposiciones Transitorias, `65` unidades normativas).

- Norma: `ley-organica-del-sistema-nacional-de-contratacion-publica`
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.LOSNCP.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-del-sistema-nacional-de-contratacion-publica"
def codigoPadre : String := "LOSNCP"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-71", "art-72", "art-73", "art-74", "art-76", "art-77", "art-78", "art-79"
  , "art-80", "art-81", "art-82", "art-84", "art-85", "art-87", "art-88", "art-89"
  , "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97"
  , "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-104", "art-105"
  , "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-113"
  , "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120", "art-121"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-general-decima", "disposicion-general-decima-primera", "disposicion-general-decima-segunda"
  , "disposicion-general-novena-contribucion-mejoras"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  ]

-- ============================================================================
-- 1. Constantes de dominio jurídico (plazos, porcentajes, grados, multas)
-- ============================================================================

def plazoOcupacionAPPDiasArt72 : Dias := ⟨15⟩
def gradoConsanguinidadInhabilidadArt76 : Nat := 4
def gradoAfinidadInhabilidadArt76 : Nat := 2
def plazoSuscripcionContratoDiasArt80 : Dias := ⟨15⟩
def plazoRespuestaPeticionDiasArt81 : Dias := ⟨10⟩
def inhabilitacionAseguradoraReincidenteAniosArt84 : Anios := ⟨2⟩
def tasaFielCumplimientoBpsArt85 : PuntosBase := ⟨500⟩
def umbralBajaOfertaBpsArt85 : PuntosBase := ⟨1000⟩
def incrementoSobreDiferenciaBpsArt85 : PuntosBase := ⟨2000⟩
def coefExencionGarantiaPorMillonArt85 : Nat := 2
def limiteSubcontratacionBpsArt91 : PuntosBase := ⟨3000⟩
def plazoSuscripcionActaRecepcionDiasArt93 : Dias := ⟨10⟩
def plazoPublicacionINECDiasArt97 : Dias := ⟨10⟩
def plazoCalificacionINECDiasArt97 : Dias := ⟨5⟩
def plazoMinimoReajusteDiasArt97 : Dias := ⟨60⟩
def limiteComplementariosBpsArt101 : PuntosBase := ⟨800⟩
def limiteTotalObrasConsultoriaBpsArt101 : PuntosBase := ⟨1500⟩
def limiteExcepcionalCGEBpsArt101 : PuntosBase := ⟨3500⟩
def plazoInformeCGEDiasArt101 : Dias := ⟨30⟩
def limiteDiferenciaCantidadesBpsArt102 : PuntosBase := ⟨500⟩
def limiteOrdenTrabajoBpsArt103 : PuntosBase := ⟨200⟩
def plazoInformeDisolucionSERCOPDiasArt106 : Dias := ⟨10⟩
def plazoRecontratacionSaldoMesesArt107 : Meses := ⟨2⟩
def plazoSuspensionTrabajosDiasArt108 : Dias := ⟨60⟩
def plazoDevolucionAnticipoDiasArt108 : Dias := ⟨30⟩
def terminoNotificacionPreviaDiasArt109 : Dias := ⟨10⟩
def plazoResolucionTerminacionMesesArt109 : Meses := ⟨1⟩
def terminoPagoLiquidacionDiasArt109 : Dias := ⟨10⟩
def plazoIncumplimientoEntidadDiasArt110 : Dias := ⟨60⟩
def suspensionIncumplidoAniosArt111 : Anios := ⟨5⟩
def suspensionFallidoAniosArt111 : Anios := ⟨3⟩
def prescripcionConsultorAniosArt113 : Anios := ⟨5⟩
def umbralVariacionEstudiosBpsArt113 : PuntosBase := ⟨3500⟩
def plazoMaximoPagoMesesArt114 : Meses := ⟨2⟩
def multaMinimaRetardoSBUArt114 : SBU := ⟨10⟩
def multaMaximaRetardoBpsArt114 : PuntosBase := ⟨1000⟩
def terminoPreclusionReclamoDiasArt115 : Dias := ⟨3⟩
def terminoNotificacionYDescargoDiasArt115 : Dias := ⟨7⟩
def terminoResolucionReclamoDiasArt115 : Dias := ⟨15⟩
def minSuspensionInicialDiasArt120 : Dias := ⟨60⟩
def maxSuspensionInicialDiasArt120 : Dias := ⟨180⟩
def minSuspensionReincidenciaDiasArt120 : Dias := ⟨181⟩
def maxSuspensionReincidenciaDiasArt120 : Dias := ⟨360⟩
def ventanaReincidenciaAniosArt120 : Anios := ⟨3⟩
def terminoDescargoSancionDiasArt121 : Dias := ⟨10⟩
def terminoResolucionSancionDiasArt121 : Dias := ⟨10⟩
def terminoPublicacionConvenioDiasDGP5 : Dias := ⟨10⟩
def plazoInformeGADMoraMesesDGP9 : Meses := ⟨1⟩
def plazoNotificacionMejorasDiasDGP9 : Dias := ⟨3⟩
def topeContribucionRevalorizacionBpsDGP9 : PuntosBase := ⟨5000⟩
def plazoPagoMejorasAniosDGP9 : Anios := ⟨10⟩
def plazoInicioRevisionCatalogoDiasDT2 : Dias := ⟨240⟩
def terminoDescargoRevisionDiasDT2 : Dias := ⟨10⟩
def plazoEmisionReglamentoDiasDT3 : Dias := ⟨45⟩
def plazoAdecuacionPortalDiasDT4 : Dias := ⟨240⟩

-- ============================================================================
-- 2. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ModalidadTransferenciaPublicaArt71 where
  | acuerdoDirectoSinDeclaratoria
  | ventaDirectaGADArrendatarioOPosesionario
  | expropiacionOrdinaria
  | prohibidaAfectacionUsoPublico
  deriving DecidableEq, Repr, BEq

inductive CausalInhabilidadEspecialArt76 where
  | ninguna
  | autoridadLocalJurisdiccionOPariente
  | autorEstudiosDisenosOEspecificaciones
  | miembroDirectorioOComisionOPariente
  | funcionarioIntervinienteOPariente
  | vinculadoPliegos
  | vinculacionDeterminadaSERCOP
  deriving DecidableEq, Repr, BEq

inductive CausalNulidadArt78 where
  | ninguna
  | causalGeneralLegal
  | prescindenciaProcedimientoOSolemnidad
  | organoManifiestamenteIncompetente
  deriving DecidableEq, Repr, BEq

inductive TipoGarantiaArt84 where
  | garantiaBancariaIncondicional
  | polizaSegurosIncondicional
  | certificadoDepositoEndosado
  deriving DecidableEq, Repr, BEq

inductive TipoGarantiaVigenciaArt89 where
  | buenUsoAnticipo
  | fielCumplimiento
  | garantiaTecnica
  deriving DecidableEq, Repr, BEq

inductive TipoObjetoRecepcionArt93 where
  | bienesServiciosOConsultoria
  | ejecucionObraOIPC
  deriving DecidableEq, Repr, BEq

inductive TipoObjetoComplementarioArt99 where
  | obra
  | servicio
  | consultoria
  | adquisicionBienes
  | integralPrecioFijo
  | ingenieriaProcuraConstruccion
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionContratoArt106 where
  | cumplimientoObligaciones
  | mutuoAcuerdo
  | sentenciaOLaudoNulidadOResolucion
  | declaracionUnilateralIncumplimiento
  | colusionEvidentePrevia
  | muerteODisolucionNoVoluntaria
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionUnilateralArt108 where
  | incumplimientoContratista
  | quiebraOInsolvencia
  | multasSuperanFielCumplimiento
  | suspensionTrabajosContratista
  | celebradoContraProhibicionExpresa
  | estipuladoEnContrato
  | negativaMutuoAcuerdoFuerzaMayor
  | otraReglamentaria
  deriving DecidableEq, Repr, BEq

inductive CausalResolucionContratistaArt110 where
  | incumplimientoEntidad
  | suspensionDispuestaPorEntidad
  | disenosDefinitivosInejecutables
  | negativaEntidadMutuoAcuerdoFuerzaMayor
  deriving DecidableEq, Repr, BEq

inductive TipoInfraccionProveedorArt119 where
  | infoODocFalsaOErronea
  | usoIndebidoPortal
  | vinculacionConSuspendidoRUP
  | deshonestidadCertificacionSNCP
  deriving DecidableEq, Repr, BEq

inductive OrigenNormativaTransitoriaDT1 where
  | anteriorVigenciaLey
  | amparoLOIP
  | nuevoRegimenVigente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables puras por artículo o unidad normativa
-- ============================================================================

/-- Art. 71 LOSNCP: Transferencia de inmuebles entre entidades públicas y venta directa GAD. -/
def regimenTransferenciaInmueblePublicoArt71 (esBienUsoPublico afectaUsoPublico existeAcuerdo
    esVentaDirectaGADArrendatarioOPosesionario : Bool) : ModalidadTransferenciaPublicaArt71 :=
  if esVentaDirectaGADArrendatarioOPosesionario then .ventaDirectaGADArrendatarioOPosesionario
  else if esBienUsoPublico && afectaUsoPublico then .prohibidaAfectacionUsoPublico
  else if existeAcuerdo then .acuerdoDirectoSinDeclaratoria
  else if esBienUsoPublico then .prohibidaAfectacionUsoPublico
  else .expropiacionOrdinaria

/-- Art. 72 LOSNCP: Adquisición de inmuebles APP (ocupación judicial ≤ 15 días tras consignación). -/
def evaluarExpropiacionAPPArt72 (certificadoFinanciamientoPrivado precioConsignado : Bool)
    (diasOcupacionJudicial : Dias) : Bool :=
  certificadoFinanciamientoPrivado && precioConsignado &&
  decide (diasOcupacionJudicial.valor ≤ plazoOcupacionAPPDiasArt72.valor)

/-- Art. 73 LOSNCP: Arrendamiento de locales comerciales en bienes de uso público. -/
def modalidadArrendamientoPublicoArt73 (estadoEsArrendador esLocalEnUsoPublico esConcesionOLicencia : Bool) : String :=
  if estadoEsArrendador && esLocalEnUsoPublico && !esConcesionOLicencia then
    "arrendamiento_preferente_local_invitacion_individual"
  else
    "regimen_reglamentario_arrendamiento"

/-- Art. 74 LOSNCP: Contratos administrativos; innecesariedad de autorización previa adicional tras adjudicación. -/
def naturalezaYCompetenciaSuscripcionArt74 (adjudicado requiereAutorizacionPreviaAdicional : Bool) : Bool :=
  adjudicado && !requiereAutorizacionPreviaAdicional

/-- Art. 76 LOSNCP: Verifica si existe inhabilidad especial (4° consanguinidad / 2° afinidad;
    excepción de estudios para fiscalización/supervisión/actualización o modalidades Art. 57/59). -/
def inhabilidadEspecialArt76 (causal : CausalInhabilidadEspecialArt76)
    (gradoConsanguinidad gradoAfinidad : Nat)
    (esFiscalizacionOArt57_59 : Bool) : Bool :=
  match causal with
  | .ninguna => false
  | .autorEstudiosDisenosOEspecificaciones => !esFiscalizacionOArt57_59
  | .autoridadLocalJurisdiccionOPariente
  | .miembroDirectorioOComisionOPariente
  | .funcionarioIntervinienteOPariente =>
      decide (gradoConsanguinidad ≤ gradoConsanguinidadInhabilidadArt76) ||
      decide (gradoAfinidad ≤ gradoAfinidadInhabilidadArt76)
  | .vinculadoPliegos
  | .vinculacionDeterminadaSERCOP => true

/-- Art. 77 LOSNCP: Consecuencias de contrato celebrado contra expresa prohibición legal. -/
def consecuenciaContratoProhibidoArt77 (celebradoContraProhibicion causoPerjuicioEconomico : Bool) :
    Bool × Bool × Bool :=
  (celebradoContraProhibicion, false, celebradoContraProhibicion && causoPerjuicioEconomico)

/-- Art. 78 LOSNCP: Determina si procede acción de nulidad contractual ante Procurador General del Estado. -/
def causalNulidadContratoArt78 (causal : CausalNulidadArt78) : Bool :=
  match causal with
  | .ninguna => false
  | _ => true

/-- Art. 79 LOSNCP: Requisitos esenciales del contrato administrativo adicionales al Art. 1461 CC. -/
def cumpleRequisitosContratoArt79 (competencia capacidad presupuesto garantias repLegal formalizacion : Bool) : Bool :=
  competencia && capacidad && presupuesto && garantias && repLegal && formalizacion

/-- Art. 80 LOSNCP: Suscripción general en término ≤ 15 días y prohibición de iniciar ejecución sin formalización. -/
def evaluarFormalizacionContratoArt80 (diasDesdeAdjudicacionFirme : Dias)
    (esCatalogo garantiasRendidas formalizado : Bool) : Bool :=
  let plazoOk := esCatalogo || decide (diasDesdeAdjudicacionFirme.valor ≤ plazoSuscripcionContratoDiasArt80.valor)
  plazoOk && garantiasRendidas && formalizado

/-- Art. 81 LOSNCP: Pronunciamiento escrito del administrador/entidad en término ≤ 10 días desde petición. -/
def evaluarGestionAdministradorArt81 (diasRespuesta : Dias) (porEscrito primaCriterioAdminEnPago : Bool) : Bool :=
  porEscrito && primaCriterioAdminEnPago &&
  decide (diasRespuesta.valor ≤ plazoRespuestaPeticionDiasArt81.valor)

/-- Art. 82 LOSNCP: Verifica presencia de las 6 cláusulas obligatorias y legalidad oportuna de multas. -/
def verificarClausulasObligatoriasArt82 (integridad admin garantiasAnticipo multas sustitucionFisc pago
    multaImpuestaDuranteEjecucion : Bool) : Bool :=
  integridad && admin && garantiasAnticipo && multas && sustitucionFisc && pago && multaImpuestaDuranteEjecucion

/-- Art. 84 LOSNCP: Admisibilidad de garantías, nulidad de trámite previo y sanción de 2 años por reincidencia. -/
def evaluarGarantiaAdmisibleArt84 (tipo : TipoGarantiaArt84)
    (establecidaEnPais cobroInmediatoSinTramitePrevio vigenciaMayorEjecucion : Bool)
    (entidadEmisoraReincidente : Bool) : Bool × Anios :=
  let valida := establecidaEnPais && cobroInmediatoSinTramitePrevio &&
    (match tipo with
     | .certificadoDepositoEndosado => vigenciaMayorEjecucion
     | _ => true)
  let inhabilitacion := if entidadEmisoraReincidente then inhabilitacionAseguradoraReincidenteAniosArt84 else ⟨0⟩
  (valida, inhabilitacion)

/-- Art. 85 LOSNCP: Cálculo de garantía de fiel cumplimiento (5% base; +20% de diferencia si oferta
    baja ≥ 10% del presupuesto referencial; exenta si inmueble, mueble contra pago o cuantía < 0,000002 * PIE). -/
def calcularGarantiaFielCumplimientoArt85 (esInmuebleOMuebleContraPago esObraOServicioAplicable : Bool)
    (presupuestoReferencial cuantíaContrato presupuestoInicialEstado : CentavosUSD) : CentavosUSD :=
  let umbralExencion := (presupuestoInicialEstado.valor * coefExencionGarantiaPorMillonArt85) / 1000000
  if esInmuebleOMuebleContraPago || cuantíaContrato.valor < umbralExencion then ⟨0⟩
  else
    let garantiaBase := aplicarPuntosBase cuantíaContrato.valor tasaFielCumplimientoBpsArt85
    let diferencia := presupuestoReferencial.valor - cuantíaContrato.valor
    let umbralBaja := aplicarPuntosBase presupuestoReferencial.valor umbralBajaOfertaBpsArt85
    if esObraOServicioAplicable && diferencia ≥ umbralBaja then
      ⟨garantiaBase + aplicarPuntosBase diferencia incrementoSobreDiferenciaBpsArt85⟩
    else ⟨garantiaBase⟩

/-- Art. 87 LOSNCP: Garantía técnica independiente desde entrega-recepción (o garantía ordinaria equivalente). -/
def evaluarGarantiaTecnicaArt87 (presentaGarantiaFabricanteOAutorizado entregaGarantiaOrdinariaEquivalente : Bool) : Bool :=
  presentaGarantiaFabricanteOAutorizado || entregaGarantiaOrdinariaEquivalente

/-- Art. 89 LOSNCP: Vigencia y devolución de garantías según tipo y etapa contractual. -/
def estadoVigenciaGarantiaArt89 (tipo : TipoGarantiaVigenciaArt89)
    (anticipoTotalmenteAmortizado recepcionDefinitivaRealOPresunta entregaRecepcionSuscrita : Bool) : Bool :=
  match tipo with
  | .buenUsoAnticipo => !anticipoTotalmenteAmortizado
  | .fielCumplimiento => !recepcionDefinitivaRealOPresunta
  | .garantiaTecnica => entregaRecepcionSuscrita

/-- Art. 90 LOSNCP: Prohibición absoluta de cesión de derechos y obligaciones contractuales.
    Devuelve `true` cuando el acto intenta ceder derechos/obligaciones (prohibido). -/
def prohibidaCesionContratoArt90 (intentaCederDerechosUObligaciones : Bool) : Bool :=
  intentaCederDerechosUObligaciones

/-- Art. 91 LOSNCP: Subcontratación ≤ 30% del monto reajustado con proveedor RUP no inhabilitado
    (provisión de materia prima/insumos no cuenta como subcontratación). -/
def validarSubcontratacionArt91 (soloMateriaPrimaOInsumos subcontratistaInscritoYNoInhabilitado publicadoPortal : Bool)
    (montoContratoReajustado montoSubcontrato : CentavosUSD) : Bool :=
  if soloMateriaPrimaOInsumos then true
  else
    let tope := aplicarPuntosBase montoContratoReajustado.valor limiteSubcontratacionBpsArt91
    subcontratistaInscritoYNoInhabilitado && publicadoPortal && decide (montoSubcontrato.valor ≤ tope)

/-- Art. 92 LOSNCP: Designación obligatoria de administrador (todo contrato) y fiscalizador (solo obras). -/
def designacionSupervisionContratoArt92 (esContratoObra tieneAdministrador tieneFiscalizador : Bool) : Bool :=
  tieneAdministrador && (!esContratoObra || tieneFiscalizador)

/-- Art. 93 LOSNCP: Régimen de recepciones (provisional+definitiva en obra/IPC; presunta por entidad
    si contratista no suscribe en término de 10 días desde requerimiento). -/
def evaluarRecepcionContratoArt93 (tipo : TipoObjetoRecepcionArt93)
    (diasSinSuscripcionContratista : Dias) (requerimientoFormalRealizado : Bool) : Bool × Bool :=
  let requiereDosRecepciones :=
    match tipo with
    | .ejecucionObraOIPC => true
    | .bienesServiciosOConsultoria => false
  let procedePresuntaEntidad := requerimientoFormalRealizado &&
    decide (diasSinSuscripcionContratista.valor ≥ plazoSuscripcionActaRecepcionDiasArt93.valor)
  (requiereDosRecepciones, procedePresuntaEntidad)

/-- Art. 94 LOSNCP: Liquidación económico-contable neta del contrato. -/
def calcularLiquidacionContratoArt94 (valorEjecutado reajustes compensacionesAFavor recibidos deducciones : Nat) : Nat :=
  (valorEjecutado + reajustes + compensacionesAFavor) - (recibidos + deducciones)

/-- Art. 95 LOSNCP: Extinción absoluta de obligaciones solo con liquidación y pago efectivo. -/
def contratoExtinguidoArt95 (liquidacionAprobada pagoEfectivoRealizado : Bool) : Bool :=
  liquidacionAprobada && pagoEfectivoRealizado

/-- Art. 96 LOSNCP: Procedencia general de reajuste de precios (precios unitarios o consultoría). -/
def aplicaSistemaReajusteArt96 (esSistemaPreciosUnitarios esConsultoria : Bool) : Bool :=
  esSistemaPreciosUnitarios || esConsultoria

/-- Art. 97 LOSNCP: Plazos INEC (10 días publicación, 5 días calificación con silencio positivo)
    y prohibiciones de reajuste (plazo < 60 días dentro del ejercicio fiscal, precio fijo, IPC, no unitario). -/
def evaluarReajustePreciosArt97 (esPreciosUnitarios esIntegralPrecioFijo esIPC : Bool)
    (plazoEjecucion : Dias) (mismoEjercicioFiscal : Bool)
    (diasPublicacionINEC diasCalificacionINEC : Dias) : Bool × Bool × Bool :=
  let prohibido := !esPreciosUnitarios || esIntegralPrecioFijo || esIPC ||
    (decide (plazoEjecucion.valor < plazoMinimoReajusteDiasArt97.valor) && mismoEjercicioFiscal)
  let inecEnPlazo := decide (diasPublicacionINEC.valor ≤ plazoPublicacionINECDiasArt97.valor)
  let calificacionExpresaEnTermino := decide (diasCalificacionINEC.valor ≤ plazoCalificacionINECDiasArt97.valor)
  (!prohibido, inecEnPlazo, calificacionExpresaEnTermino)

/-- Art. 98 LOSNCP: Inaplicabilidad total del régimen de reajuste a contratos integrales por precio fijo.
    Devuelve `true` cuando el contrato está excluido del régimen de reajuste. -/
def excluidoReajustePrecioFijoArt98 (esContratoIntegralPrecioFijo : Bool) : Bool :=
  esContratoIntegralPrecioFijo

/-- Art. 99 LOSNCP: Procedencia de contratos complementarios (prohibidos en bienes, precio fijo e IPC). -/
def procedeContratoComplementarioArt99 (tipo : TipoObjetoComplementarioArt99) (causaImprevistaOTecnicaMotivada : Bool) : Bool :=
  match tipo with
  | .adquisicionBienes | .integralPrecioFijo | .ingenieriaProcuraConstruccion => false
  | _ => causaImprevistaOTecnicaMotivada

/-- Art. 100 LOSNCP: Determinación de precio de rubros nuevos en contratos complementarios. -/
def valorRubroNuevoArt100 (tienePrecioReferencialActualizado : Bool) (precioReferencial precioAcordado : CentavosUSD) :
    CentavosUSD :=
  if tienePrecioReferencialActualizado then precioReferencial else precioAcordado

/-- Art. 101 LOSNCP: Límites de complementarios (≤ 8% contratos; ≤ 15% total obras/consultoría;
    hasta 35% excepcional con informe favorable CGE o silencio positivo a 30 días). -/
def evaluarLimitesComplementariosArt101 (tipo : TipoObjetoComplementarioArt99)
    (valorPrincipal sumaComplementarios ordenesTrabajo diferenciaCantidades : CentavosUSD)
    (esCasoExcepcional informeFavorableCGE : Bool) (diasEsperaCGE : Dias) : Bool :=
  match tipo with
  | .adquisicionBienes | .integralPrecioFijo | .ingenieriaProcuraConstruccion => false
  | .consultoria =>
      let lim15 := aplicarPuntosBase valorPrincipal.valor limiteTotalObrasConsultoriaBpsArt101
      let lim35 := aplicarPuntosBase valorPrincipal.valor limiteExcepcionalCGEBpsArt101
      let cgeOk := informeFavorableCGE || decide (diasEsperaCGE.valor ≥ plazoInformeCGEDiasArt101.valor)
      if sumaComplementarios.valor ≤ lim15 then true
      else esCasoExcepcional && cgeOk && decide (sumaComplementarios.valor ≤ lim35)
  | .obra | .servicio =>
      let lim8 := aplicarPuntosBase valorPrincipal.valor limiteComplementariosBpsArt101
      let lim15 := aplicarPuntosBase valorPrincipal.valor limiteTotalObrasConsultoriaBpsArt101
      let lim35 := aplicarPuntosBase valorPrincipal.valor limiteExcepcionalCGEBpsArt101
      let totalAcum := sumaComplementarios.valor + ordenesTrabajo.valor + diferenciaCantidades.valor
      let cgeOk := informeFavorableCGE || decide (diasEsperaCGE.valor ≥ plazoInformeCGEDiasArt101.valor)
      if decide (sumaComplementarios.valor ≤ lim8) && decide (totalAcum ≤ lim15) then true
      else esCasoExcepcional && cgeOk && decide (totalAcum ≤ lim35)

/-- Art. 102 LOSNCP: Diferencia en cantidades pagable directamente sin complementario hasta 5%. -/
def procedeDiferenciaCantidadesDirectaArt102 (valorPrincipal diferencia : CentavosUSD) (modificaObjeto : Bool) : Bool :=
  let tope5 := aplicarPuntosBase valorPrincipal.valor limiteDiferenciaCantidadesBpsArt102
  !modificaObjeto && decide (diferencia.valor ≤ tope5)

/-- Art. 103 LOSNCP: Órdenes de trabajo por rubros nuevos hasta 2% con firmas y presupuesto. -/
def procedeOrdenTrabajoArt103 (valorPrincipal montoOrden : CentavosUSD) (presupuestado firmadoPartesYFiscalizacion : Bool) : Bool :=
  let tope2 := aplicarPuntosBase valorPrincipal.valor limiteOrdenTrabajoBpsArt103
  presupuestado && firmadoPartesYFiscalizacion && decide (montoOrden.valor ≤ tope2)

/-- Art. 104 LOSNCP: Certificación previa de recursos obligatoria salvo diferencia de cantidades sin erogación. -/
def requiereCertificacionComplementarioArt104 (esDiferenciaSinErogacionAdicional : Bool) : Bool :=
  !esDiferenciaSinErogacionAdicional

/-- Art. 105 LOSNCP: Inaplicabilidad de contratos complementarios a contratos integrales por precio fijo.
    Devuelve `true` cuando el contrato está excluido de contratos complementarios. -/
def excluidoComplementariosPrecioFijoArt105 (esContratoIntegralPrecioFijo : Bool) : Bool :=
  esContratoIntegralPrecioFijo

/-- Art. 106 LOSNCP: Terminación contractual e informe SERCOP en término de 10 días ante disolución jurídica. -/
def evaluarTerminacionContratoArt106 (causal : CausalTerminacionContratoArt106) (diasInformeSERCOPDisolucion : Dias) : Bool :=
  match causal with
  | .muerteODisolucionNoVoluntaria =>
      decide (diasInformeSERCOPDisolucion.valor ≤ plazoInformeDisolucionSERCOPDiasArt106.valor)
  | _ => true

/-- Art. 107 LOSNCP: Terminación por mutuo acuerdo y contratación directa del saldo en ≤ 2 meses (prohibido mismo contratista). -/
def evaluarMutuoAcuerdoArt107 (causaImprevistaOFuerzaMayor mismoContratistaParaSaldo : Bool)
    (mesesParaRecontratarSaldo : Meses) : Bool :=
  causaImprevistaOFuerzaMayor && !mismoContratistaParaSaldo &&
  decide (mesesParaRecontratarSaldo.valor ≤ plazoRecontratacionSaldoMesesArt107.valor)

/-- Art. 108 LOSNCP: Causales de terminación unilateral (suspensión > 60 días; negativa a mutuo acuerdo
    con devolución de anticipo en 30 días sin inscribir incumplido). -/
def evaluarCausalTerminacionUnilateralArt108 (causal : CausalTerminacionUnilateralArt108)
    (diasSuspensionSinFuerzaMayor diasDevolucionAnticipo : Dias) : Bool × Bool :=
  match causal with
  | .suspensionTrabajosContratista =>
      (decide (diasSuspensionSinFuerzaMayor.valor > plazoSuspensionTrabajosDiasArt108.valor), true)
  | .negativaMutuoAcuerdoFuerzaMayor =>
      let sinIntereses := decide (diasDevolucionAnticipo.valor ≤ plazoDevolucionAnticipoDiasArt108.valor)
      (true, !sinIntereses)
  | _ => (true, true)

/-- Art. 109 LOSNCP: Trámite de terminación unilateral: notificación previa 10 días, resolución ≤ 1 mes,
    mora entidad solo si anticipo totalmente amortizado, pago liquidación en 10 días. -/
def evaluarTramiteTerminacionUnilateralArt109 (diasNotificacionPrevia : Dias) (mesesHastaResolucion : Meses)
    (anticipoTotalmenteAmortizado : Bool) (diasPagoLiquidacion : Dias) : Bool × Bool :=
  let tramiteOk := decide (diasNotificacionPrevia.valor ≥ terminoNotificacionPreviaDiasArt109.valor) &&
    decide (mesesHastaResolucion.valor ≤ plazoResolucionTerminacionMesesArt109.valor) &&
    decide (diasPagoLiquidacion.valor ≤ terminoPagoLiquidacionDiasArt109.valor)
  (tramiteOk, anticipoTotalmenteAmortizado)

/-- Art. 110 LOSNCP: Resolución por contratista (incumplimiento/suspensión entidad > 60 días,
    diseños inejecutables, negativa a mutuo acuerdo); bloquea terminación unilateral tras citación. -/
def procedeResolucionContratistaArt110 (causal : CausalResolucionContratistaArt110)
    (diasMoraOSuspensionEntidad : Dias) (demandaCitada : Bool) : Bool × Bool :=
  let procede :=
    match causal with
    | .incumplimientoEntidad | .suspensionDispuestaPorEntidad =>
        decide (diasMoraOSuspensionEntidad.valor > plazoIncumplimientoEntidadDiasArt110.valor)
    | .disenosDefinitivosInejecutables | .negativaEntidadMutuoAcuerdoFuerzaMayor => true
  (procede, !demandaCitada)

/-- Art. 111 LOSNCP: Plazo de suspensión en RUP remitido al SERCOP (5 años incumplido, 3 años fallido). -/
def plazoSuspensionRegistroArt111 (esContratistaIncumplido : Bool) : Anios :=
  if esContratistaIncumplido then suspensionIncumplidoAniosArt111 else suspensionFallidoAniosArt111

/-- Art. 112 LOSNCP: Prohibición a servidores de aceptar invitaciones/dádivas e inclusión en presupuesto
    (salvo transferencia de conocimiento en fábrica o alta especialidad). -/
def evaluarResponsabilidadYProhibicionDadivasArt112 (aceptoInvitacionOViajeContratista
    incluyoGastosCapacitacionNoFabricaEnPresupuesto : Bool) : Bool :=
  !aceptoInvitacionOViajeContratista && !incluyoGastosCapacitacionNoFabricaEnPresupuesto

/-- Art. 113 LOSNCP: Responsabilidad de consultores (prescripción 5 años; suspensión 5 años o destitución
    si variación imputable a estudios > 35% del valor del contrato). -/
def evaluarResponsabilidadConsultorArt113 (aniosDesdeRecepcionDefinitiva : Anios)
    (valorObraContrato variacionImputableEstudios : CentavosUSD) (esServidorPublico : Bool) : Bool × Anios :=
  let vigente := decide (aniosDesdeRecepcionDefinitiva.valor ≤ prescripcionConsultorAniosArt113.valor)
  let umbral35 := aplicarPuntosBase valorObraContrato.valor umbralVariacionEstudiosBpsArt113
  let sancionable := vigente && decide (variacionImputableEstudios.valor > umbral35)
  let aniosRUP := if sancionable && !esServidorPublico then prescripcionConsultorAniosArt113 else ⟨0⟩
  (sancionable, aniosRUP)

/-- Art. 114 LOSNCP: Pago máximo en 2 meses; retardo indebido acarrea destitución, multa ≥ 10 SBU y ≤ 10% retenido. -/
def evaluarRetardoPagoServidorArt114 (mesesParaPago : Meses) (retardoIndebidoPorServidor : Bool)
    (valorRetenido : CentavosUSD) (multaSBU : SBU) (multaCentavos : CentavosUSD) : Bool × Bool :=
  let pagoOportuno := decide (mesesParaPago.valor ≤ plazoMaximoPagoMesesArt114.valor)
  let tope10Porc := aplicarPuntosBase valorRetenido.valor multaMaximaRetardoBpsArt114
  let multaValida := !retardoIndebidoPorServidor ||
    (decide (multaSBU.cantidad ≥ multaMinimaRetardoSBUArt114.cantidad) && decide (multaCentavos.valor ≤ tope10Porc))
  (pagoOportuno, multaValida)

/-- Art. 115 LOSNCP: Reclamo SERCOP: preclusión en 3 días, notificación ≤ 7 días, descargo ≤ 7 días,
    resolución ≤ 15 días (acuerdos comerciales aplican sus propias reglas). -/
def evaluarReclamoSERCOPArt115 (cubiertoPorAcuerdoComercial : Bool)
    (diasTrasEtapa diasNotificacionSERCOP diasDescargoEntidad diasResolucionSERCOP : Dias) : Bool :=
  if cubiertoPorAcuerdoComercial then true
  else
    decide (diasTrasEtapa.valor ≤ terminoPreclusionReclamoDiasArt115.valor) &&
    decide (diasNotificacionSERCOP.valor ≤ terminoNotificacionYDescargoDiasArt115.valor) &&
    decide (diasDescargoEntidad.valor ≤ terminoNotificacionYDescargoDiasArt115.valor) &&
    decide (diasResolucionSERCOP.valor ≤ terminoResolucionReclamoDiasArt115.valor)

/-- Art. 117 LOSNCP: Mecanismos alternativos de solución de controversias en ejecución. -/
def mecanismoAlternativoControversiaArt117 (tieneClausulaCompromisoria esContratoObra : Bool) : String :=
  if tieneClausulaCompromisoria then "mediacion_y_arbitraje_en_derecho"
  else if esContratoObra then "junta_de_resolucion_de_disputas"
  else "via_judicial_contencioso_administrativa"

/-- Art. 118 LOSNCP: Competencia de los TDCA con pronunciamiento plenario e integral sobre el contrato. -/
def competenciaContenciosoContratacionArt118 (existeAcuerdoArbitral : Bool) : Bool :=
  !existeAcuerdoArbitral

/-- Art. 119 LOSNCP: Tipificación de infracciones de proveedores (aún culposa en info/doc falsa). -/
def tipificarInfraccionProveedorArt119 (infraccion : TipoInfraccionProveedorArt119) (conductaCulposa : Bool) : Bool :=
  match infraccion with
  | .infoODocFalsaOErronea => true
  | _ => !conductaCulposa

/-- Art. 120 LOSNCP: Sanción RUP (60–180 días primera vez; 181–360 días reincidencia dentro de 3 años). -/
def rangoSuspensionInfraccionArt120 (esReincidencia : Bool) (aniosDesdePrimeraSancion : Anios)
    (diasSancionImpuestos : Dias) : Bool :=
  let aplicaReincidencia := esReincidencia && decide (aniosDesdePrimeraSancion.valor ≤ ventanaReincidenciaAniosArt120.valor)
  if aplicaReincidencia then
    decide (diasSancionImpuestos.valor ≥ minSuspensionReincidenciaDiasArt120.valor) &&
    decide (diasSancionImpuestos.valor ≤ maxSuspensionReincidenciaDiasArt120.valor)
  else
    decide (diasSancionImpuestos.valor ≥ minSuspensionInicialDiasArt120.valor) &&
    decide (diasSancionImpuestos.valor ≤ maxSuspensionInicialDiasArt120.valor)

/-- Art. 121 LOSNCP: Procedimiento sancionador SERCOP: 10 días descargo y 10 días resolución motivada. -/
def evaluarTramiteSancionadorArt121 (diasDescargo diasResolucion : Dias) (notificadoPorPortal : Bool) : Bool :=
  notificadoPorPortal &&
  decide (diasDescargo.valor ≤ terminoDescargoSancionDiasArt121.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionSancionDiasArt121.valor)

/-- D.G. Primera LOSNCP: Auditoría de toda infracción por Contraloría General del Estado. -/
def controlCGEInfraccionesDGP1 (infraccionCometida : Bool) : Bool :=
  infraccionCometida

/-- D.G. Segunda LOSNCP: Prohibición de intermediación, salvo asesores de seguros registrados sin costo público. -/
def permitidaIntermediacionDGP2 (esAsesorSeguros sinErogacionPublica inscritoRUP sinDireccionamiento : Bool) : Bool :=
  esAsesorSeguros && sinErogacionPublica && inscritoRUP && sinDireccionamiento

/-- D.G. Tercera LOSNCP: Prohibición de subdivisión de contratos en cuantías menores para eludir procedimientos. -/
def sancionSubdivisionDGP3 (subdividioParaEludir perjuicioAlFisco : Bool) : Bool :=
  subdividioParaEludir && perjuicioAlFisco

/-- D.G. Cuarta LOSNCP: Exclusión de contratos de permuta de la LOSNCP. -/
def regimenPermutaDGP4 (esContratoPermuta : Bool) : String :=
  if esContratoPermuta then "reglamento_bienes_sector_publico_y_codigo_civil" else "losncp"

/-- D.G. Quinta LOSNCP: Publicación obligatoria de convenios de pago en término máximo de 10 días. -/
def plazoPublicacionConvenioPagoDGP5 (diasDesdeSuscripcion : Dias) (publicadoEnHerramientaSERCOP : Bool) : Bool :=
  publicadoEnHerramientaSERCOP && decide (diasDesdeSuscripcion.valor ≤ terminoPublicacionConvenioDiasDGP5.valor)

/-- D.G. Sexta LOSNCP: Origen lícito de recursos y nómina de socios hasta beneficiario final persona natural. -/
def cumpleTransparenciaSocietariaDGP6 (origenLicitoAcreditado nominaHastaBeneficiarioFinal sociosHabilitados : Bool) : Bool :=
  origenLicitoAcreditado && nominaHastaBeneficiarioFinal && sociosHabilitados

/-- D.G. Séptima LOSNCP: Acción pública para denunciar actos de corrupción en contratación pública. -/
def habilitadaAccionPublicaDGP7 (conocimientoActoCorrupcion : Bool) : Bool :=
  conocimientoActoCorrupcion

/-- D.G. Octava LOSNCP: Entrega obligatoria de información sobre pagos y flujo financiero a órganos de control. -/
def deberEntregaInfoFinancieraDGP8 (requeridoPorOrganoControlCompetente : Bool) : Bool :=
  requeridoPorOrganoControlCompetente

/-- D.G. Décima LOSNCP: Contratación de servicios jurídicos internacionales por la Procuraduría General del Estado. -/
def cumpleContratacionJuridicaIntDGP10 (idoneidadSustentada jurisdiccionInternacional justificada
    promueveCopatrocinioLocal sinSubdivisionPorUrgencia : Bool) : Bool :=
  idoneidadSustentada && jurisdiccionInternacional && justificada &&
  promueveCopatrocinioLocal && sinSubdivisionPorUrgencia

/-- D.G. Décima Primera LOSNCP: Impresión de especies valoradas con IGM salvo falta de capacidad certificada. -/
def procedeImpresionIGMDGP11 (igmTieneCapacidadTecnica certificaFaltaCapacidad : Bool) : String :=
  if igmTieneCapacidadTecnica then "contratacion_con_igm"
  else if certificaFaltaCapacidad then "procedimiento_comun_losncp"
  else "requiere_certificacion_previa"

/-- D.G. Novena (Contribución Especial de Mejoras) LOSNCP: Informe GAD en 1 mes, notificación en 3 días,
    tope ≤ 50% de revalorización del predio y pago hasta en 10 años sin intereses (salvo transferencia de dominio). -/
def evaluarContribucionMejorasDGP9 (mesesInformeGAD : Meses) (diasNotificacion : Dias)
    (revalorizacionPredio montoContribucion : CentavosUSD) (aniosPlazoPago : Anios)
    (hayTransferenciaDominio : Bool) : Bool × Bool :=
  let tope50 := aplicarPuntosBase revalorizacionPredio.valor topeContribucionRevalorizacionBpsDGP9
  let gadOportuno := decide (mesesInformeGAD.valor ≤ plazoInformeGADMoraMesesDGP9.valor)
  let valida := gadOportuno &&
    decide (diasNotificacion.valor ≤ plazoNotificacionMejorasDiasDGP9.valor) &&
    decide (montoContribucion.valor ≤ tope50) &&
    decide (aniosPlazoPago.valor ≤ plazoPagoMejorasAniosDGP9.valor)
  (valida, hayTransferenciaDominio)

/-- D.T. Primera LOSNCP: Normativa aplicable en el tiempo a procedimientos y contratos en curso. -/
def normativaAplicableTransitoriaDT1 (origen : OrigenNormativaTransitoriaDT1) : String :=
  match origen with
  | .anteriorVigenciaLey => "normativa_vigente_al_inicio_o_suscripcion"
  | .amparoLOIP => "normativa_loip_y_reglamento_al_inicio"
  | .nuevoRegimenVigente => "losncp_reformada_vigente"

/-- D.T. Segunda LOSNCP: Revisión de Catálogo Electrónico y CDI en ≤ 240 días; descargo del proveedor en 10 días. -/
def evaluarRevisionCatalogoDT2 (diasInicioRevision diasDescargoProveedor : Dias) : Bool :=
  decide (diasInicioRevision.valor ≤ plazoInicioRevisionCatalogoDiasDT2.valor) &&
  decide (diasDescargoProveedor.valor ≤ terminoDescargoRevisionDiasDT2.valor)

/-- D.T. Tercera LOSNCP: Emisión del Reglamento General en plazo de 45 días desde publicación en R.O. -/
def plazoReglamentoDT3 (diasDesdePublicacionRO : Dias) : Bool :=
  decide (diasDesdePublicacionRO.valor ≤ plazoEmisionReglamentoDiasDT3.valor)

/-- D.T. Cuarta LOSNCP: Adecuación tecnológica del Portal por SERCOP en ≤ 240 días desde publicación del Reglamento. -/
def plazoAdecuacionPortalDT4 (diasDesdePublicacionReglamento : Dias) : Bool :=
  decide (diasDesdePublicacionReglamento.valor ≤ plazoAdecuacionPortalDiasDT4.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % del Bloque 02 (65/65 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-71", categoria := .regla_derrotable, resumen := "Transferencia de inmuebles entre entidades públicas y venta directa GAD a arrendatarios/posesionarios.", funcionesAsociadas := ["regimenTransferenciaInmueblePublicoArt71"] }
  , { unidadId := "art-72", categoria := .regla_derrotable, resumen := "Expropiación para proyectos APP con financiamiento privado y ocupación judicial en ≤ 15 días.", funcionesAsociadas := ["evaluarExpropiacionAPPArt72"] }
  , { unidadId := "art-73", categoria := .regla_derrotable, resumen := "Arrendamiento de bienes estatales y preferencia local en locales en bienes de uso público.", funcionesAsociadas := ["modalidadArrendamientoPublicoArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Naturaleza administrativa del contrato, ausencia de autorización previa adicional y delegación.", funcionesAsociadas := ["naturalezaYCompetenciaSuscripcionArt74"] }
  , { unidadId := "art-76", categoria := .regla_derrotable, resumen := "Inhabilidades especiales (4° consanguinidad / 2° afinidad, autores de estudios con excepciones).", funcionesAsociadas := ["inhabilidadEspecialArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Terminación unilateral sin indemnización y responsabilidad solidaria por contrato prohibido.", funcionesAsociadas := ["consecuenciaContratoProhibidoArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Causales taxativas de nulidad contractual y demanda obligatoria del Procurador General.", funcionesAsociadas := ["causalNulidadContratoArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Requisitos esenciales de validez de los contratos administrativos adicionales al Código Civil.", funcionesAsociadas := ["cumpleRequisitosContratoArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Formalización y suscripción contractual en ≤ 15 días; prohibición de ejecución previa.", funcionesAsociadas := ["evaluarFormalizacionContratoArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Administrador del contrato, primacía en pago y pronunciamiento en ≤ 10 días.", funcionesAsociadas := ["evaluarGestionAdministradorArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Seis cláusulas contractuales obligatorias e ilegalidad de multas posteriores a terminación unilateral.", funcionesAsociadas := ["verificarClausulasObligatoriasArt82"] }
  , { unidadId := "art-84", categoria := .regla_derrotable, resumen := "Clases de garantías admisibles, cobro inmediato y sanción de 2 años por reincidencia.", funcionesAsociadas := ["evaluarGarantiaAdmisibleArt84"] }
  , { unidadId := "art-85", categoria := .regla_derrotable, resumen := "Garantía de fiel cumplimiento (5%; +20% sobre baja ≥ 10%; exenta < 0,000002 * PIE).", funcionesAsociadas := ["calcularGarantiaFielCumplimientoArt85"] }
  , { unidadId := "art-87", categoria := .regla_derrotable, resumen := "Garantía técnica de fabricante/distribuidor o garantía ordinaria equivalente y vigencia tecnológica.", funcionesAsociadas := ["evaluarGarantiaTecnicaArt87"] }
  , { unidadId := "art-88", categoria := .no_operativa, resumen := "Principios rectores interpretativos para ejecución de pólizas de seguros.", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Reglas de vigencia y devolución de garantías de anticipo, fiel cumplimiento y técnica.", funcionesAsociadas := ["estadoVigenciaGarantiaArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Prohibición absoluta de cesión de derechos y obligaciones emanados del contrato.", funcionesAsociadas := ["prohibidaCesionContratoArt90"] }
  , { unidadId := "art-91", categoria := .regla_derrotable, resumen := "Subcontratación parcial hasta 30% con inscritos RUP; exclusión de provisión de insumos.", funcionesAsociadas := ["validarSubcontratacionArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Administrador obligatorio en todo contrato y fiscalizador exclusivo en contratos de obra.", funcionesAsociadas := ["designacionSupervisionContratoArt92"] }
  , { unidadId := "art-93", categoria := .regla_derrotable, resumen := "Recepción única o provisional/definitiva y recepción presunta tras 10 días sin suscripción.", funcionesAsociadas := ["evaluarRecepcionContratoArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Liquidación económico-contable del contrato como parte de la recepción definitiva.", funcionesAsociadas := ["calcularLiquidacionContratoArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Extinción absoluta de obligaciones contractuales solo con liquidación y pago efectivo.", funcionesAsociadas := ["contratoExtinguidoArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Procedencia de reajuste de precios en precios unitarios y en toda modalidad de consultoría.", funcionesAsociadas := ["aplicaSistemaReajusteArt96"] }
  , { unidadId := "art-97", categoria := .regla_derrotable, resumen := "Índices INEC (10 días publicación / 5 días calificación) y prohibición de reajuste en plazo < 60 días.", funcionesAsociadas := ["evaluarReajustePreciosArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Inaplicabilidad del Capítulo VII de reajuste de precios a contratos integrales por precio fijo.", funcionesAsociadas := ["excluidoReajustePrecioFijoArt98"] }
  , { unidadId := "art-99", categoria := .regla_derrotable, resumen := "Contratos complementarios de obra o servicio; prohibidos en bienes, precio fijo e IPC.", funcionesAsociadas := ["procedeContratoComplementarioArt99"] }
  , { unidadId := "art-100", categoria := .regla_derrotable, resumen := "Creación de nuevos rubros mediante contratos complementarios a precio referencial o mutuo acuerdo.", funcionesAsociadas := ["valorRubroNuevoArt100"] }
  , { unidadId := "art-101", categoria := .regla_derrotable, resumen := "Límites porcentuales de complementarios (8% / 15% / 35% excepcional con informe CGE en 30 días).", funcionesAsociadas := ["evaluarLimitesComplementariosArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Pago directo de diferencias en cantidades de obra sin complementario hasta 5%.", funcionesAsociadas := ["procedeDiferenciaCantidadesDirectaArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Órdenes de trabajo para rubros nuevos hasta 2% del valor del contrato principal.", funcionesAsociadas := ["procedeOrdenTrabajoArt103"] }
  , { unidadId := "art-104", categoria := .regla_derrotable, resumen := "Certificación previa de recursos para complementarios, salvo diferencia sin erogación adicional.", funcionesAsociadas := ["requiereCertificacionComplementarioArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Inaplicabilidad de contratos complementarios a contratos integrales por precio fijo.", funcionesAsociadas := ["excluidoComplementariosPrecioFijoArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Causales de terminación contractual e informe SERCOP en 10 días por disolución jurídica.", funcionesAsociadas := ["evaluarTerminacionContratoArt106"] }
  , { unidadId := "art-107", categoria := .regla_derrotable, resumen := "Terminación por mutuo acuerdo y recontratación directa del saldo en ≤ 2 meses.", funcionesAsociadas := ["evaluarMutuoAcuerdoArt107"] }
  , { unidadId := "art-108", categoria := .regla_derrotable, resumen := "Terminación unilateral (8 causales, suspensión > 60 días, devolución anticipo en 30 días).", funcionesAsociadas := ["evaluarCausalTerminacionUnilateralArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Trámite de terminación unilateral (10 días notificación, 1 mes resolución, 10 días pago).", funcionesAsociadas := ["evaluarTramiteTerminacionUnilateralArt109"] }
  , { unidadId := "art-110", categoria := .regla_derrotable, resumen := "Resolución demandable por contratista (mora/suspensión > 60 días) y bloqueo unilateral.", funcionesAsociadas := ["procedeResolucionContratistaArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Remisión al SERCOP para suspensión RUP por 5 años (incumplido) y 3 años (fallido).", funcionesAsociadas := ["plazoSuspensionRegistroArt111"] }
  , { unidadId := "art-112", categoria := .regla_derrotable, resumen := "Responsabilidad solidaria de consorcios y destitución por aceptar dádivas o viajes.", funcionesAsociadas := ["evaluarResponsabilidadYProhibicionDadivasArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Prescripción consultores en 5 años y sanción por variación imputable a estudios > 35%.", funcionesAsociadas := ["evaluarResponsabilidadConsultorArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Plazo máximo de pago 2 meses; destitución y multa de 10 SBU a 10% por retardo indebido.", funcionesAsociadas := ["evaluarRetardoPagoServidorArt114"] }
  , { unidadId := "art-115", categoria := .regla_derrotable, resumen := "Reclamo SERCOP: 3 días preclusión, 7 días notificación/descargo, 15 días resolución.", funcionesAsociadas := ["evaluarReclamoSERCOPArt115"] }
  , { unidadId := "art-116", categoria := .no_operativa, resumen := "Remisión del recurso de apelación al Código Orgánico Administrativo.", funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .regla_derrotable, resumen := "Mediación, arbitraje en derecho y juntas de resolución de disputas en obras.", funcionesAsociadas := ["mecanismoAlternativoControversiaArt117"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Competencia de los TDCA y pronunciamiento plenario e integral sobre el contrato.", funcionesAsociadas := ["competenciaContenciosoContratacionArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Tipificación de 4 infracciones sancionables a proveedores (info falsa aún culposa).", funcionesAsociadas := ["tipificarInfraccionProveedorArt119"] }
  , { unidadId := "art-120", categoria := .regla_derrotable, resumen := "Suspensión RUP de 60–180 días y 181–360 días por reincidencia dentro de 3 años.", funcionesAsociadas := ["rangoSuspensionInfraccionArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Trámite sancionador SERCOP: 10 días para descargo y 10 días para resolución motivada.", funcionesAsociadas := ["evaluarTramiteSancionadorArt121"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Competencia de la Contraloría General del Estado para auditar toda infracción.", funcionesAsociadas := ["controlCGEInfraccionesDGP1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_derrotable, resumen := "Prohibición de intermediarios salvo asesores de seguros registrados sin erogación pública.", funcionesAsociadas := ["permitidaIntermediacionDGP2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Prohibición de subdivisión de contratos en cuantías menores y remoción por perjuicio fiscal.", funcionesAsociadas := ["sancionSubdivisionDGP3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Exclusión de los contratos de permuta del ámbito de la LOSNCP.", funcionesAsociadas := ["regimenPermutaDGP4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Publicación obligatoria de convenios de pago en término máximo de 10 días.", funcionesAsociadas := ["plazoPublicacionConvenioPagoDGP5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "Origen lícito de recursos y nómina de socios hasta beneficiario final persona natural.", funcionesAsociadas := ["cumpleTransparenciaSocietariaDGP6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "Acción pública para denunciar actos de corrupción en contratación pública.", funcionesAsociadas := ["habilitadaAccionPublicaDGP7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "Entrega obligatoria de información de pagos y flujos financieros a órganos de control.", funcionesAsociadas := ["deberEntregaInfoFinancieraDGP8"] }
  , { unidadId := "disposicion-general-novena", categoria := .no_operativa, resumen := "Mandato institucional del SERCOP para publicar estadísticas y herramientas interoperables.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_derrotable, resumen := "Criterios de contratación de servicios jurídicos internacionales por la PGE.", funcionesAsociadas := ["cumpleContratacionJuridicaIntDGP10"] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .regla_derrotable, resumen := "Impresión de especies valoradas con el Instituto Geográfico Militar.", funcionesAsociadas := ["procedeImpresionIGMDGP11"] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .no_operativa, resumen := "Mandato institucional al SERCOP para obtener certificaciones internacionales de seguridad.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-novena-contribucion-mejoras", categoria := .regla_derrotable, resumen := "Contribución especial de mejoras (1 mes GAD, 3 días notificación, tope 50%, pago 10 años).", funcionesAsociadas := ["evaluarContribucionMejorasDGP9"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Régimen transitorio tempus regit actum para procesos y reclamos en curso.", funcionesAsociadas := ["normativaAplicableTransitoriaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Revisión de Catálogo Electrónico en ≤ 240 días y descargo en 10 días.", funcionesAsociadas := ["evaluarRevisionCatalogoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazo de 45 días para expedición del nuevo Reglamento General.", funcionesAsociadas := ["plazoReglamentoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Adecuación tecnológica del Portal por SERCOP en término de 240 días.", funcionesAsociadas := ["plazoAdecuacionPortalDT4"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y pruebas de fronteras exactas
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_art90_cesion_siempre_prohibida :
    prohibidaCesionContratoArt90 true = true := by
  rfl

theorem thm_art85_exencion_inmuebles_y_cuantia_minima :
    ∀ (eObra : Bool) (pr cu pie : CentavosUSD),
      cu.valor < (pie.valor * coefExencionGarantiaPorMillonArt85) / 1000000 →
      calcularGarantiaFielCumplimientoArt85 false eObra pr cu pie = ⟨0⟩ := by
  intro eObra pr cu pie hlt
  unfold calcularGarantiaFielCumplimientoArt85
  simp [hlt]

theorem thm_art91_materia_prima_excluida_de_subcontratacion :
    ∀ (ins pub : Bool) (mc ms : CentavosUSD),
      validarSubcontratacionArt91 true ins pub mc ms = true := by
  intro ins pub mc ms
  rfl

theorem thm_art99_complementarios_prohibidos_en_bienes_precio_fijo_ipc :
    ∀ (m : Bool),
      procedeContratoComplementarioArt99 .adquisicionBienes m = false ∧
      procedeContratoComplementarioArt99 .integralPrecioFijo m = false ∧
      procedeContratoComplementarioArt99 .ingenieriaProcuraConstruccion m = false := by
  intro m
  exact ⟨rfl, rfl, rfl⟩

theorem thm_art101_bienes_nunca_admiten_complementarios :
    ∀ (vp sc ot dc : CentavosUSD) (ex inf : Bool) (d : Dias),
      evaluarLimitesComplementariosArt101 .adquisicionBienes vp sc ot dc ex inf d = false := by
  intro vp sc ot dc ex inf d
  rfl

theorem thm_art110_citacion_demanda_bloquea_terminacion_unilateral :
    ∀ (c : CausalResolucionContratistaArt110) (d : Dias),
      (procedeResolucionContratistaArt110 c d true).2 = false := by
  intro c d
  rfl

theorem thm_art120_reincidencia_requiere_al_menos_181_dias :
    ∀ (a : Anios) (d : Dias),
      a.valor ≤ ventanaReincidenciaAniosArt120.valor →
      d.valor < minSuspensionReincidenciaDiasArt120.valor →
      rangoSuspensionInfraccionArt120 true a d = false := by
  intro a d ha hd
  unfold rangoSuspensionInfraccionArt120
  have ha' : decide (a.valor ≤ ventanaReincidenciaAniosArt120.valor) = true := by
    simp [ha]
  have hd' : decide (d.valor ≥ minSuspensionReincidenciaDiasArt120.valor) = false := by
    simp [decide_eq_false_iff_not]; omega
  simp [ha', hd']

theorem thm_dgp9_contribucion_no_puede_superar_mitad_revalorizacion :
    ∀ (m : Meses) (d : Dias) (rev mc : CentavosUSD) (a : Anios) (t : Bool),
      mc.valor > aplicarPuntosBase rev.valor topeContribucionRevalorizacionBpsDGP9 →
      (evaluarContribucionMejorasDGP9 m d rev mc a t).1 = false := by
  intro m d rev mc a t hgt
  unfold evaluarContribucionMejorasDGP9
  have hle : decide (mc.valor ≤ aplicarPuntosBase rev.valor topeContribucionRevalorizacionBpsDGP9) = false := by
    simp [decide_eq_false_iff_not]; omega
  simp [hle]

-- Pruebas de fronteras exactas (x-1, x, x+1) y cobertura de todas las funciones ejecutables
example :
    regimenTransferenciaInmueblePublicoArt71 true true false false = .prohibidaAfectacionUsoPublico ∧
    regimenTransferenciaInmueblePublicoArt71 false false true false = .acuerdoDirectoSinDeclaratoria ∧
    evaluarExpropiacionAPPArt72 true true ⟨14⟩ = true ∧
    evaluarExpropiacionAPPArt72 true true ⟨15⟩ = true ∧
    evaluarExpropiacionAPPArt72 true true ⟨16⟩ = false ∧
    modalidadArrendamientoPublicoArt73 true true false = "arrendamiento_preferente_local_invitacion_individual" ∧
    naturalezaYCompetenciaSuscripcionArt74 true false = true ∧
    inhabilidadEspecialArt76 .funcionarioIntervinienteOPariente 4 5 false = true ∧
    inhabilidadEspecialArt76 .funcionarioIntervinienteOPariente 5 2 false = true ∧
    inhabilidadEspecialArt76 .funcionarioIntervinienteOPariente 5 3 false = false ∧
    inhabilidadEspecialArt76 .funcionarioIntervinienteOPariente 3 3 false = true ∧
    inhabilidadEspecialArt76 .funcionarioIntervinienteOPariente 5 1 false = true ∧
    inhabilidadEspecialArt76 .autorEstudiosDisenosOEspecificaciones 9 9 true = false ∧
    consecuenciaContratoProhibidoArt77 true true = (true, false, true) ∧
    causalNulidadContratoArt78 .causalGeneralLegal = true ∧
    causalNulidadContratoArt78 .ninguna = false ∧
    cumpleRequisitosContratoArt79 true true true true true true = true ∧
    evaluarFormalizacionContratoArt80 ⟨14⟩ false true true = true ∧
    evaluarFormalizacionContratoArt80 ⟨15⟩ false true true = true ∧
    evaluarFormalizacionContratoArt80 ⟨16⟩ false true true = false ∧
    evaluarGestionAdministradorArt81 ⟨9⟩ true true = true ∧
    evaluarGestionAdministradorArt81 ⟨10⟩ true true = true ∧
    evaluarGestionAdministradorArt81 ⟨11⟩ true true = false ∧
    verificarClausulasObligatoriasArt82 true true true true true true true = true ∧
    evaluarGarantiaAdmisibleArt84 .polizaSegurosIncondicional true true true true = (true, ⟨2⟩) := by
  decide

example :
    calcularGarantiaFielCumplimientoArt85 false true ⟨10000⟩ ⟨10000⟩ ⟨1000000⟩ = ⟨500⟩ ∧
    calcularGarantiaFielCumplimientoArt85 false true ⟨10000⟩ ⟨9001⟩ ⟨1000000⟩ = ⟨450⟩ ∧
    calcularGarantiaFielCumplimientoArt85 false true ⟨10000⟩ ⟨9000⟩ ⟨1000000⟩ = ⟨650⟩ ∧
    calcularGarantiaFielCumplimientoArt85 false true ⟨100000⟩ ⟨90000⟩ ⟨1000000⟩ = ⟨6500⟩ ∧
    calcularGarantiaFielCumplimientoArt85 false false ⟨10000⟩ ⟨199⟩ ⟨100000000⟩ = ⟨0⟩ ∧
    calcularGarantiaFielCumplimientoArt85 false false ⟨10000⟩ ⟨200⟩ ⟨100000000⟩ = ⟨10⟩ ∧
    calcularGarantiaFielCumplimientoArt85 false false ⟨10000⟩ ⟨201⟩ ⟨100000000⟩ = ⟨10⟩ ∧
    evaluarGarantiaTecnicaArt87 true false = true ∧
    estadoVigenciaGarantiaArt89 .fielCumplimiento false false false = true ∧
    prohibidaCesionContratoArt90 false = false ∧
    prohibidaCesionContratoArt90 true = true ∧
    validarSubcontratacionArt91 false true true ⟨10000⟩ ⟨2999⟩ = true ∧
    validarSubcontratacionArt91 false true true ⟨10000⟩ ⟨3000⟩ = true ∧
    validarSubcontratacionArt91 false true true ⟨10000⟩ ⟨3001⟩ = false ∧
    designacionSupervisionContratoArt92 true true true = true ∧
    evaluarRecepcionContratoArt93 .ejecucionObraOIPC ⟨9⟩ true = (true, false) ∧
    evaluarRecepcionContratoArt93 .ejecucionObraOIPC ⟨10⟩ true = (true, true) ∧
    evaluarRecepcionContratoArt93 .ejecucionObraOIPC ⟨11⟩ true = (true, true) ∧
    calcularLiquidacionContratoArt94 1000 100 50 400 50 = 700 ∧
    contratoExtinguidoArt95 true true = true ∧
    aplicaSistemaReajusteArt96 false true = true ∧
    evaluarReajustePreciosArt97 true false false ⟨59⟩ true ⟨10⟩ ⟨5⟩ = (false, true, true) ∧
    evaluarReajustePreciosArt97 true false false ⟨60⟩ true ⟨10⟩ ⟨5⟩ = (true, true, true) ∧
    evaluarReajustePreciosArt97 true false false ⟨61⟩ true ⟨10⟩ ⟨5⟩ = (true, true, true) ∧
    evaluarReajustePreciosArt97 true false false ⟨60⟩ true ⟨11⟩ ⟨5⟩ = (true, false, true) ∧
    evaluarReajustePreciosArt97 true false false ⟨60⟩ true ⟨9⟩ ⟨4⟩ = (true, true, true) ∧
    evaluarReajustePreciosArt97 true false false ⟨60⟩ true ⟨10⟩ ⟨6⟩ = (true, true, false) := by
  decide

example :
    excluidoReajustePrecioFijoArt98 true = true ∧
    excluidoReajustePrecioFijoArt98 false = false ∧
    procedeContratoComplementarioArt99 .obra true = true ∧
    valorRubroNuevoArt100 true ⟨500⟩ ⟨700⟩ = ⟨500⟩ ∧
    evaluarLimitesComplementariosArt101 .obra ⟨10000⟩ ⟨800⟩ ⟨200⟩ ⟨500⟩ false false ⟨0⟩ = true ∧
    evaluarLimitesComplementariosArt101 .obra ⟨10000⟩ ⟨801⟩ ⟨200⟩ ⟨499⟩ false false ⟨0⟩ = false ∧
    evaluarLimitesComplementariosArt101 .obra ⟨10000⟩ ⟨799⟩ ⟨200⟩ ⟨501⟩ false false ⟨0⟩ = true ∧
    evaluarLimitesComplementariosArt101 .obra ⟨10000⟩ ⟨800⟩ ⟨200⟩ ⟨501⟩ false false ⟨0⟩ = false ∧
    evaluarLimitesComplementariosArt101 .obra ⟨10000⟩ ⟨800⟩ ⟨200⟩ ⟨500⟩ true false ⟨29⟩ = true ∧
    evaluarLimitesComplementariosArt101 .obra ⟨10000⟩ ⟨800⟩ ⟨200⟩ ⟨501⟩ true false ⟨29⟩ = false ∧
    evaluarLimitesComplementariosArt101 .obra ⟨10000⟩ ⟨800⟩ ⟨200⟩ ⟨501⟩ true false ⟨30⟩ = true ∧
    evaluarLimitesComplementariosArt101 .obra ⟨10000⟩ ⟨800⟩ ⟨200⟩ ⟨501⟩ true false ⟨31⟩ = true ∧
    evaluarLimitesComplementariosArt101 .obra ⟨10000⟩ ⟨800⟩ ⟨200⟩ ⟨2500⟩ true true ⟨30⟩ = true ∧
    evaluarLimitesComplementariosArt101 .obra ⟨10000⟩ ⟨800⟩ ⟨200⟩ ⟨2501⟩ true true ⟨30⟩ = false ∧
    evaluarLimitesComplementariosArt101 .consultoria ⟨10000⟩ ⟨1500⟩ ⟨0⟩ ⟨0⟩ false false ⟨0⟩ = true ∧
    evaluarLimitesComplementariosArt101 .consultoria ⟨10000⟩ ⟨1501⟩ ⟨0⟩ ⟨0⟩ false false ⟨0⟩ = false ∧
    evaluarLimitesComplementariosArt101 .consultoria ⟨10000⟩ ⟨1501⟩ ⟨0⟩ ⟨0⟩ true false ⟨30⟩ = true ∧
    evaluarLimitesComplementariosArt101 .consultoria ⟨10000⟩ ⟨3500⟩ ⟨0⟩ ⟨0⟩ true true ⟨30⟩ = true ∧
    evaluarLimitesComplementariosArt101 .consultoria ⟨10000⟩ ⟨3501⟩ ⟨0⟩ ⟨0⟩ true true ⟨30⟩ = false ∧
    procedeDiferenciaCantidadesDirectaArt102 ⟨10000⟩ ⟨499⟩ false = true ∧
    procedeDiferenciaCantidadesDirectaArt102 ⟨10000⟩ ⟨500⟩ false = true ∧
    procedeDiferenciaCantidadesDirectaArt102 ⟨10000⟩ ⟨501⟩ false = false ∧
    procedeOrdenTrabajoArt103 ⟨10000⟩ ⟨199⟩ true true = true ∧
    procedeOrdenTrabajoArt103 ⟨10000⟩ ⟨200⟩ true true = true ∧
    procedeOrdenTrabajoArt103 ⟨10000⟩ ⟨201⟩ true true = false ∧
    requiereCertificacionComplementarioArt104 false = true ∧
    excluidoComplementariosPrecioFijoArt105 true = true ∧
    excluidoComplementariosPrecioFijoArt105 false = false := by
  decide

example :
    evaluarTerminacionContratoArt106 .muerteODisolucionNoVoluntaria ⟨9⟩ = true ∧
    evaluarTerminacionContratoArt106 .muerteODisolucionNoVoluntaria ⟨10⟩ = true ∧
    evaluarTerminacionContratoArt106 .muerteODisolucionNoVoluntaria ⟨11⟩ = false ∧
    evaluarMutuoAcuerdoArt107 true false ⟨1⟩ = true ∧
    evaluarMutuoAcuerdoArt107 true false ⟨2⟩ = true ∧
    evaluarMutuoAcuerdoArt107 true false ⟨3⟩ = false ∧
    evaluarCausalTerminacionUnilateralArt108 .suspensionTrabajosContratista ⟨60⟩ ⟨0⟩ = (false, true) ∧
    evaluarCausalTerminacionUnilateralArt108 .suspensionTrabajosContratista ⟨61⟩ ⟨0⟩ = (true, true) ∧
    evaluarCausalTerminacionUnilateralArt108 .negativaMutuoAcuerdoFuerzaMayor ⟨0⟩ ⟨30⟩ = (true, false) ∧
    evaluarCausalTerminacionUnilateralArt108 .negativaMutuoAcuerdoFuerzaMayor ⟨0⟩ ⟨31⟩ = (true, true) ∧
    evaluarTramiteTerminacionUnilateralArt109 ⟨9⟩ ⟨1⟩ true ⟨10⟩ = (false, true) ∧
    evaluarTramiteTerminacionUnilateralArt109 ⟨10⟩ ⟨1⟩ true ⟨10⟩ = (true, true) ∧
    evaluarTramiteTerminacionUnilateralArt109 ⟨10⟩ ⟨2⟩ true ⟨10⟩ = (false, true) ∧
    evaluarTramiteTerminacionUnilateralArt109 ⟨10⟩ ⟨1⟩ true ⟨11⟩ = (false, true) ∧
    procedeResolucionContratistaArt110 .incumplimientoEntidad ⟨60⟩ false = (false, true) ∧
    procedeResolucionContratistaArt110 .incumplimientoEntidad ⟨61⟩ false = (true, true) ∧
    plazoSuspensionRegistroArt111 true = ⟨5⟩ ∧
    plazoSuspensionRegistroArt111 false = ⟨3⟩ ∧
    evaluarResponsabilidadYProhibicionDadivasArt112 false false = true ∧
    evaluarResponsabilidadConsultorArt113 ⟨5⟩ ⟨10000⟩ ⟨3500⟩ false = (false, ⟨0⟩) ∧
    evaluarResponsabilidadConsultorArt113 ⟨5⟩ ⟨10000⟩ ⟨3501⟩ false = (true, ⟨5⟩) ∧
    evaluarResponsabilidadConsultorArt113 ⟨6⟩ ⟨10000⟩ ⟨3501⟩ false = (false, ⟨0⟩) := by
  decide

example :
    evaluarRetardoPagoServidorArt114 ⟨1⟩ true ⟨10000⟩ ⟨10⟩ ⟨1000⟩ = (true, true) ∧
    evaluarRetardoPagoServidorArt114 ⟨2⟩ true ⟨10000⟩ ⟨10⟩ ⟨1000⟩ = (true, true) ∧
    evaluarRetardoPagoServidorArt114 ⟨3⟩ true ⟨10000⟩ ⟨10⟩ ⟨1000⟩ = (false, true) ∧
    evaluarRetardoPagoServidorArt114 ⟨2⟩ true ⟨10000⟩ ⟨9⟩ ⟨1000⟩ = (true, false) ∧
    evaluarRetardoPagoServidorArt114 ⟨2⟩ true ⟨10000⟩ ⟨10⟩ ⟨1001⟩ = (true, false) ∧
    evaluarReclamoSERCOPArt115 false ⟨3⟩ ⟨7⟩ ⟨7⟩ ⟨15⟩ = true ∧
    evaluarReclamoSERCOPArt115 false ⟨4⟩ ⟨7⟩ ⟨7⟩ ⟨15⟩ = false ∧
    evaluarReclamoSERCOPArt115 false ⟨3⟩ ⟨8⟩ ⟨7⟩ ⟨15⟩ = false ∧
    evaluarReclamoSERCOPArt115 false ⟨3⟩ ⟨7⟩ ⟨8⟩ ⟨15⟩ = false ∧
    evaluarReclamoSERCOPArt115 false ⟨3⟩ ⟨7⟩ ⟨7⟩ ⟨16⟩ = false ∧
    mecanismoAlternativoControversiaArt117 true false = "mediacion_y_arbitraje_en_derecho" ∧
    competenciaContenciosoContratacionArt118 false = true ∧
    tipificarInfraccionProveedorArt119 .infoODocFalsaOErronea true = true ∧
    rangoSuspensionInfraccionArt120 false ⟨0⟩ ⟨59⟩ = false ∧
    rangoSuspensionInfraccionArt120 false ⟨0⟩ ⟨60⟩ = true ∧
    rangoSuspensionInfraccionArt120 false ⟨0⟩ ⟨180⟩ = true ∧
    rangoSuspensionInfraccionArt120 false ⟨0⟩ ⟨181⟩ = false ∧
    rangoSuspensionInfraccionArt120 true ⟨3⟩ ⟨180⟩ = false ∧
    rangoSuspensionInfraccionArt120 true ⟨3⟩ ⟨181⟩ = true ∧
    rangoSuspensionInfraccionArt120 true ⟨3⟩ ⟨360⟩ = true ∧
    rangoSuspensionInfraccionArt120 true ⟨3⟩ ⟨361⟩ = false ∧
    rangoSuspensionInfraccionArt120 true ⟨4⟩ ⟨181⟩ = false ∧
    evaluarTramiteSancionadorArt121 ⟨10⟩ ⟨10⟩ true = true ∧
    evaluarTramiteSancionadorArt121 ⟨11⟩ ⟨10⟩ true = false ∧
    evaluarTramiteSancionadorArt121 ⟨10⟩ ⟨11⟩ true = false := by
  decide

example :
    controlCGEInfraccionesDGP1 true = true ∧
    permitidaIntermediacionDGP2 true true true true = true ∧
    sancionSubdivisionDGP3 true true = true ∧
    regimenPermutaDGP4 true = "reglamento_bienes_sector_publico_y_codigo_civil" ∧
    plazoPublicacionConvenioPagoDGP5 ⟨9⟩ true = true ∧
    plazoPublicacionConvenioPagoDGP5 ⟨10⟩ true = true ∧
    plazoPublicacionConvenioPagoDGP5 ⟨11⟩ true = false ∧
    cumpleTransparenciaSocietariaDGP6 true true true = true ∧
    habilitadaAccionPublicaDGP7 true = true ∧
    deberEntregaInfoFinancieraDGP8 true = true ∧
    cumpleContratacionJuridicaIntDGP10 true true true true true = true ∧
    procedeImpresionIGMDGP11 true false = "contratacion_con_igm" ∧
    evaluarContribucionMejorasDGP9 ⟨1⟩ ⟨3⟩ ⟨10000⟩ ⟨5000⟩ ⟨10⟩ false = (true, false) ∧
    evaluarContribucionMejorasDGP9 ⟨2⟩ ⟨3⟩ ⟨10000⟩ ⟨5000⟩ ⟨10⟩ false = (false, false) ∧
    evaluarContribucionMejorasDGP9 ⟨1⟩ ⟨4⟩ ⟨10000⟩ ⟨5000⟩ ⟨10⟩ false = (false, false) ∧
    evaluarContribucionMejorasDGP9 ⟨1⟩ ⟨3⟩ ⟨10000⟩ ⟨5001⟩ ⟨10⟩ false = (false, false) ∧
    evaluarContribucionMejorasDGP9 ⟨1⟩ ⟨3⟩ ⟨10000⟩ ⟨5000⟩ ⟨11⟩ false = (false, false) ∧
    normativaAplicableTransitoriaDT1 .amparoLOIP = "normativa_loip_y_reglamento_al_inicio" ∧
    evaluarRevisionCatalogoDT2 ⟨239⟩ ⟨10⟩ = true ∧
    evaluarRevisionCatalogoDT2 ⟨240⟩ ⟨10⟩ = true ∧
    evaluarRevisionCatalogoDT2 ⟨241⟩ ⟨10⟩ = false ∧
    evaluarRevisionCatalogoDT2 ⟨240⟩ ⟨9⟩ = true ∧
    evaluarRevisionCatalogoDT2 ⟨240⟩ ⟨11⟩ = false ∧
    plazoReglamentoDT3 ⟨44⟩ = true ∧
    plazoReglamentoDT3 ⟨45⟩ = true ∧
    plazoReglamentoDT3 ⟨46⟩ = false ∧
    plazoAdecuacionPortalDT4 ⟨239⟩ = true ∧
    plazoAdecuacionPortalDT4 ⟨240⟩ = true ∧
    plazoAdecuacionPortalDT4 ⟨241⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.LOSNCP.Bloque02
