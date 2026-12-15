import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COMF.Bloque03

Formalización granular integral de las 109 unidades del Bloque03 del
**Código Orgánico Monetario y Financiero (COMF)**
(`codigo-organico-monetario-y-financiero`, Arts. 206–315):
- Activos, límites de crédito (10 % / 20 % patrimonio técnico, 200 % patrimonio del sujeto), provisiones, castigo contable (máx. 3 años, USD 50 en liquidación) y condonación pública hasta USD 10.000 (Arts. 206–217)
- Régimen financiero, contable, conservación de archivos (10 años físico / 15 digital) y aprobación anual al 31 de marzo (Arts. 218–225)
- Control, auditoría interna/externa (máx. 5 años, enfriamiento 1 año, reserva 10 años) y calificación de riesgo trimestral (Arts. 226–237)
- Obligaciones, encaje y SEDPE, protección al usuario financiero, cargos autorizados y prohibiciones (Arts. 238–259)
- Infracciones muy graves, graves y leves, procedimiento sancionador (10/10+5/20+15/10/3 días), cuantías en activos y SBU, reserva de supervisión (15 y 25 años) (Arts. 260–290)
- Exclusión y transferencia de activos y pasivos (15 días) y liquidación voluntaria/forzosa, prelación de 11 órdenes (Arts. 291–315).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COMF.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-monetario-y-financiero"
def codigoPadre : String := "COMF"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-206", "art-207", "art-207-1", "art-207-2", "art-208", "art-210", "art-211", "art-212"
  , "art-213", "art-214", "art-215", "art-216", "art-217", "art-218", "art-219", "art-220"
  , "art-221", "art-222", "art-223", "art-224", "art-225", "art-226", "art-227", "art-228"
  , "art-229", "art-230", "art-231", "art-232", "art-233", "art-234", "art-235", "art-236"
  , "art-237", "art-238", "art-239", "art-240", "art-241", "art-242", "art-243", "art-244"
  , "art-245", "art-246", "art-247", "art-248", "art-249", "art-250", "art-250-1", "art-251"
  , "art-252", "art-253", "art-254", "art-255", "art-256", "art-257", "art-258", "art-259"
  , "art-260", "art-261", "art-262", "art-263", "art-263-1", "art-264", "art-265", "art-266"
  , "art-267", "art-268", "art-270", "art-271", "art-272", "art-273", "art-274", "art-275"
  , "art-276", "art-279", "art-281", "art-282", "art-283", "art-284", "art-285", "art-286"
  , "art-287", "art-288", "art-289", "art-290", "art-291", "art-292", "art-293", "art-294"
  , "art-295", "art-296", "art-297", "art-298", "art-299", "art-300", "art-301", "art-302"
  , "art-303", "art-304", "art-305", "art-306", "art-307", "art-308", "art-309", "art-310"
  , "art-311", "art-312", "art-313", "art-314", "art-315"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive SectorEntidadCOMF where
  | publico
  | privado
  | popularSolidarioSeg1
  | popularSolidarioOtro
  | sedpe
  deriving DecidableEq, Repr, BEq

inductive CategoriaRiesgoCredito where
  | catA
  | catB
  | catC
  | catD
  | catE
  deriving DecidableEq, Repr, BEq

inductive ExcepcionLimiteCreditoArt211 where
  | exportacionPostEmbarqueCartaIrrevocable
  | cartaCreditoConfirmadaContragarantia
  | garantiaBancoExteriorSolvente
  | interfinancieraDentroRestriccionJPRF
  | ninguna
  deriving DecidableEq, Repr, BEq

inductive GradoResponsabilidadLiquidacionArt238 where
  | socioSinInfluencia
  | influenciaCulpaLeveOGraveODolo
  | administradorCulpaLevisima
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionCOMF where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive EtapaSancionadorArt263_1 where
  | notificacionInicio
  | presentacionPruebas
  | procesamientoPruebas
  | dictamenResolucion
  | notificacionResolucion
  deriving DecidableEq, Repr, BEq

inductive PerfilRiesgoSupervision where
  | muyBajoOBajo
  | medio
  | altoOCritico
  deriving DecidableEq, Repr, BEq

inductive CausalLiquidacionVoluntariaArt301 where
  | vencimientoPlazo
  | fusion
  | conclusionActividades
  | trasladoDomicilioExterior
  | acuerdoSociosOAccionistas
  | interesPublicoPresidencial
  deriving DecidableEq, Repr, BEq

inductive CausalLiquidacionForzosaArt303 where
  | revocatoriaAutorizacionesInviable
  | incumplimientoSupervisionIntensiva
  | deficienciaPatrimonialArt192
  | capitalBajoMinimoLegal
  | perdidaCapital50PorCiento
  | impagoObligacionesO72HorasSFPS
  | solvenciaBajo50PorCientoMinimo
  | moraAportes2Meses
  | finExclusionTransferencia
  | imposibilidadObjetoSocial
  | abandonoAdministradores30Dias
  | reduccionMinimoAccionistasOSocios
  | inoperanciaDirectorioArt412
  deriving DecidableEq, Repr, BEq

inductive AcreenciaPrelacionArt315 where
  | depositosAseguradosCOSEDE
  | haberesLaboralesEIESS
  | excesoDepositosAtencionPrioritaria
  | excesoDepositosProrrata
  | redescuentoEInversionDomestica
  | tributosFiscales
  | contribucionYCostosCOSEDE
  | restoPasivosNoVinculados
  | costasJudicialesComunes
  | proveedoresHastaTopeCOSEDE
  | otrosPasivosCodigoCivil
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes legales numéricas del Bloque03
-- ============================================================================

def maxAniosMoraCastigoArt207 : Anios := ⟨3⟩
def bpsProvisionCastigoArt207 : PuntosBase := ⟨10000⟩
def topeCastigoLiquidacionUSDArt207 : DolaresUSD := ⟨50⟩
def topeCondonacionPublicaUSDArt207_1 : DolaresUSD := ⟨10000⟩

def bpsLimitePatrimonioTecnicoBaseArt210 : PuntosBase := ⟨1000⟩
def bpsLimitePatrimonioTecnicoCaucionadoArt210 : PuntosBase := ⟨2000⟩
def bpsLimitePatrimonioSujetoArt210 : PuntosBase := ⟨20000⟩
def bpsCoberturaGarantiaExcesoSujetoArt210 : PuntosBase := ⟨12000⟩
def bpsParticipacionUnSoloSujetoArt213 : PuntosBase := ⟨2000⟩

def maxFraccionesBasicasCreditoEmpleadoArt215 : Nat := 25
def bpsVinculacionPropiedadArt216 : PuntosBase := ⟨100⟩
def bpsVinculacionAdminSociedadArt216 : PuntosBase := ⟨300⟩
def bpsVinculacionParientesTercerCuartoArt216 : PuntosBase := ⟨1200⟩

def mesMaxAprobacionEstadosArt219 : Nat := 3
def diaMaxAprobacionEstadosArt219 : Nat := 31
def aniosArchivoFisicoArt225 : Anios := ⟨10⟩
def aniosArchivoDigitalArt225 : Anios := ⟨15⟩

def maxPeriodoAuditorExternoAniosArt231 : Anios := ⟨5⟩
def plazoSustitucionAuditorDiasArt231 : Dias := ⟨30⟩
def aniosEnfriamientoAuditorArt233 : Anios := ⟨1⟩
def aniosReservaAuditoriaArt235 : Anios := ⟨10⟩
def maxMesesRevisionCalificacionArt237 : Meses := ⟨3⟩

def topeMicrocreditoSeguroPublicoUSDArt250_1 : DolaresUSD := ⟨10000⟩
def diasAvisoRenovacionAutomaticaArt252 : Dias := ⟨15⟩
def bpsPropiedadDirectaNoFinancieraArt256 : PuntosBase := ⟨600⟩
def aniosInhabilidadLiquidacionForzosaArt257 : Anios := ⟨5⟩
def diasMoraInhabilidadDirectorArt258 : Dias := ⟨60⟩
def aniosInhabilidadRemocionOCastigoOCondenaArt258 : Anios := ⟨5⟩
def bpsTopeDirectoresSubsidiariasArt258 : PuntosBase := ⟨4000⟩

def diasNotificacionInicioArt263_1 : Dias := ⟨10⟩
def diasPruebaBaseArt263_1 : Dias := ⟨10⟩
def diasPruebaProrrogaArt263_1 : Dias := ⟨5⟩
def diasProcesamientoBaseArt263_1 : Dias := ⟨20⟩
def diasProcesamientoAmpliacionArt263_1 : Dias := ⟨15⟩
def diasResolucionSancionArt263_1 : Dias := ⟨10⟩
def diasNotificacionResolucionArt263_1 : Dias := ⟨3⟩

def partesCienMilMultaMuyGraveArt264 : Nat := 10
def partesCienMilMultaGraveArt264 : Nat := 5
def partesCienMilMultaLeveArt264 : Nat := 1
def maxDiasSuspensionAdminArt264 : Dias := ⟨90⟩
def pisoMultaSBUGralArt264 : SBU := ⟨30⟩
def pisoMultaSBUOtroSFPSArt264 : SBU := ⟨1⟩

def multaDivulgacionSigiloSBUArt272 : SBU := ⟨35⟩
def multaMinCaptacionIlegalSBUArt275 : SBU := ⟨500⟩
def multaMaxCaptacionIlegalSBUArt275 : SBU := ⟨2500⟩
def plazoInicioInvestigacionJPRFDiasArt276 : Dias := ⟨30⟩

def trimestresPerdidaSupervisionArt283 : Nat := 2
def maxAniosSupervisionIntensivaArt284 : Anios := ⟨2⟩
def maxDiasSupervisionDeficienciaPatrimArt284 : Dias := ⟨360⟩
def aniosReservaIntensivaArt288 : Anios := ⟨25⟩
def aniosReservaPreventivaCorrectivaArt288 : Anios := ⟨15⟩

def plazoExclusionTransferenciaDiasArt296 : Dias := ⟨15⟩
def bpsPerdidaCapitalForzosaArt303 : PuntosBase := ⟨5000⟩
def horasImpagoSFPSDificilAccesoArt303 : Horas := ⟨72⟩
def bpsSolvenciaCriticaForzosaArt303 : PuntosBase := ⟨5000⟩
def mesesMoraAportesForzosaArt303 : Meses := ⟨2⟩
def diasAbandonoAdminForzosaArt303 : Dias := ⟨30⟩
def diasPlanRiesgoSistemicoArt303 : Dias := ⟨20⟩

def plazoBaseLiquidacionAniosArt307 : Anios := ⟨3⟩
def prorrogaLiquidacionAniosArt307 : Anios := ⟨2⟩
def plazoFideicomisoRemanentesAniosArt312 : Anios := ⟨2⟩
def topeHipotecaExceptuadaSBUArt313 : SBU := ⟨200⟩
def plazoReclamoOrden11MesesArt315 : Meses := ⟨3⟩

-- ============================================================================
-- 3. Funciones ejecutables puras y totales por artículo
-- ============================================================================

/-- Art. 206 COMF: obligatoriedad de constituir las cuatro categorías de provisiones
    (para el SFPS, obligatorias todas las del art. 206 en el segmento 1). -/
def cumpleProvisionesObligatoriasArt206
    (sector : SectorEntidadCOMF)
    (esp gen ciclo otrasJPRF : Bool) : Bool :=
  match sector with
  | .publico | .privado | .popularSolidarioSeg1 => esp && gen && ciclo && otrasJPRF
  | .popularSolidarioOtro | .sedpe => true

/-- Art. 207 COMF: castigo contable de obligaciones irrecuperables (plazo en mora máx. 3 años,
    provisión previa del 100 %; en liquidación hasta USD 50). -/
def procedeCastigoContableArt207
    (enLiquidacion : Bool) (aniosMora : Anios) (bpsProvision : PuntosBase)
    (montoUSD : DolaresUSD) : Bool :=
  let provOk := decide (bpsProvision.valor ≥ bpsProvisionCastigoArt207.valor)
  let plazoOk := decide (aniosMora.valor ≤ maxAniosMoraCastigoArt207.valor)
  if enLiquidacion then
    provOk && decide (montoUSD.valor ≤ topeCastigoLiquidacionUSDArt207.valor)
  else
    provOk && plazoOk

/-- Art. 207 inc. 3 COMF: el castigo en liquidación hasta USD 50 libera del cobro a la entidad,
    pero nunca releva al deudor de su condición de moroso. -/
def castigoLiberaCobroLiquidacionArt207
    (enLiquidacion : Bool) (montoUSD : DolaresUSD) : Bool × Bool :=
  let liberaCobro := enLiquidacion && decide (montoUSD.valor ≤ topeCastigoLiquidacionUSDArt207.valor)
  let relevaDeudorMoroso := false
  (liberaCobro, relevaDeudorMoroso)

/-- Art. 207.1 COMF: condonación en entidades financieras públicas (o públicas en liquidación)
    para operaciones desde categoría D en adelante cuyo monto total adeudado no supere USD 10.000. -/
def elegibleCondonacionPublicaArt207_1
    (esEntidadPublica : Bool) (categoria : CategoriaRiesgoCredito)
    (montoTotalAdeudadoUSD : DolaresUSD) (cumpleDecretoEjecutivo : Bool) : Bool :=
  let catOk := match categoria with
    | .catD | .catE => true
    | .catA | .catB | .catC => false
  esEntidadPublica && catOk &&
  decide (montoTotalAdeudadoUSD.valor ≤ topeCondonacionPublicaUSDArt207_1.valor) &&
  cumpleDecretoEjecutivo

/-- Art. 207.2 COMF: condonación de intereses en mora en reestructuración y refinanciamiento
    de entidades financieras públicas por Decreto Ejecutivo, con exclusión expresa del BIESS. -/
def elegibleCondonacionInteresesMoraArt207_2
    (esEntidadPublica esBIESS enReestructuracionORefinanciamiento cumpleDecreto : Bool) : Bool :=
  esEntidadPublica && !esBIESS && enReestructuracionORefinanciamiento && cumpleDecreto

/-- Art. 210 COMF: límites de operaciones activas y contingentes por sujeto:
    10 % del patrimonio técnico (hasta 20 % con garantía adecuada ≥ exceso) y
    200 % del patrimonio del sujeto (salvo garantía ≥ 120 % del exceso),
    exceptuados títulos del Estado y del BCE. -/
def cumpleLimiteCreditoSujetoArt210
    (esTituloEstadoOBCE : Bool)
    (montoOperaciones patrimonioTecnico garantiaExcesoPatTec : DolaresUSD)
    (patrimonioSujeto garantiaExcesoSujeto : DolaresUSD) : Bool :=
  if esTituloEstadoOBCE then true
  else
    let lim10 := aplicarPuntosBase patrimonioTecnico.valor bpsLimitePatrimonioTecnicoBaseArt210
    let lim20 := aplicarPuntosBase patrimonioTecnico.valor bpsLimitePatrimonioTecnicoCaucionadoArt210
    let limPatTecOk :=
      if montoOperaciones.valor ≤ lim10 then true
      else
        let exceso := montoOperaciones.valor - lim10
        decide (montoOperaciones.valor ≤ lim20) && decide (garantiaExcesoPatTec.valor ≥ exceso)
    let lim200 := aplicarPuntosBase patrimonioSujeto.valor bpsLimitePatrimonioSujetoArt210
    let limSujetoOk :=
      if montoOperaciones.valor ≤ lim200 then true
      else
        let excesoS := montoOperaciones.valor - lim200
        let reqGar := aplicarPuntosBase excesoS bpsCoberturaGarantiaExcesoSujetoArt210
        decide (garantiaExcesoSujeto.valor ≥ reqGar)
    limPatTecOk && limSujetoOk

/-- Art. 211 COMF: excepciones legales a los límites de crédito del Art. 210. -/
def operaExcepcionLimiteCreditoArt211
    (excepcion : ExcepcionLimiteCreditoArt211) (requisitosRegulatoriosCumplidos : Bool) : Bool :=
  match excepcion with
  | .ninguna => false
  | _ => requisitosRegulatoriosCumplidos

/-- Art. 212 COMF: en grupos financieros los porcentajes del Art. 210 se computan sobre
    el patrimonio técnico consolidado del grupo. -/
def basePatrimonioLimiteGrupoArt212
    (esGrupoFinanciero : Bool) (patrimonioIndividual patrimonioConsolidado : DolaresUSD) : DolaresUSD :=
  if esGrupoFinanciero then patrimonioConsolidado else patrimonioIndividual

/-- Art. 213 COMF: presunción de un solo sujeto para límites del Art. 210 (≥ 20 % del capital
    de una misma persona jurídica, influencia significativa o unidad de interés económico). -/
def presumeUnSoloSujetoArt213
    (bpsCapitalComun : PuntosBase) (influenciaSignificativa unidadInteresEconomico : Bool) : Bool :=
  decide (bpsCapitalComun.valor ≥ bpsParticipacionUnSoloSujetoArt213.valor) ||
  influenciaSignificativa || unidadInteresEconomico

/-- Art. 214 COMF: obligación de garantía en operaciones de crédito conforme regulación JPRF. -/
def operacionCreditoGarantizadaArt214
    (tieneGarantia cumpleMinimoJPRF esBancaSegundoPiso evaluoSituacionPrestamista : Bool) : Bool :=
  if esBancaSegundoPiso then tieneGarantia && evaluoSituacionPrestamista
  else tieneGarantia && cumpleMinimoJPRF

/-- Art. 215 COMF: prohibición de operaciones con vinculados (salvo excepciones Art. 194 y
    tarjetas de débito/pago); crédito a empleados no administradores hasta 25 fracciones básicas IR
    en condiciones de mercado; crédito educativo a administradores/parientes en condiciones de mercado. -/
def operacionConVinculadoPermitidaArt215
    (esExcepcionArt194 esTarjetaDebitoOPago esCreditoEducativoAdmin : Bool)
    (condicionesMercado : Bool) : Bool :=
  esExcepcionArt194 || esTarjetaDebitoOPago || (esCreditoEducativoAdmin && condicionesMercado)

def creditoEmpleadoDentroCupoArt215
    (esAdministrador condicionesMercado : Bool) (fraccionesBasicasIRSolicitadas : Nat) : Bool :=
  !esAdministrador && condicionesMercado &&
  decide (fraccionesBasicasIRSolicitadas ≤ maxFraccionesBasicasCreditoEmpleadoArt215)

/-- Art. 216 COMF: determinación de persona vinculada por propiedad o administración
    (1 % capital entidad, > 3 % sociedad admin/aprobador, ≥ 3 % sociedad pariente, > 12 % accionista). -/
def esPersonaVinculadaArt216
    (esSFPS : Bool)
    (bpsCapitalEntidad bpsCapitalSocAdmin bpsCapitalSocPariente bpsCapitalAccionistaPariente3_4 : PuntosBase)
    (esParienteCercanoAdminOInfluencia superaCupoSFPS : Bool) : Bool :=
  let num3 := decide (bpsCapitalSocAdmin.valor > bpsVinculacionAdminSociedadArt216.valor)
  let num7 := decide (bpsCapitalSocPariente.valor ≥ bpsVinculacionAdminSociedadArt216.valor)
  if esSFPS then
    num3 || num7 || superaCupoSFPS
  else
    decide (bpsCapitalEntidad.valor ≥ bpsVinculacionPropiedadArt216.valor) ||
    num3 || num7 || esParienteCercanoAdminOInfluencia ||
    decide (bpsCapitalAccionistaPariente3_4.valor > bpsVinculacionParientesTercerCuartoArt216.valor)

/-- Art. 217 COMF: causales de vinculación por presunción en el SFN (con excepción de interés social). -/
def esVinculadaPorPresuncionArt217
    (condicionesPreferenciales catalogadaInteresSocial sinGarantiaNiAntecedentesExterior
     porReciprocidad tratoPreferencialPasivas declaradaNormaGeneral : Bool) : Bool :=
  (condicionesPreferenciales && !catalogadaInteresSocial) ||
  sinGarantiaNiAntecedentesExterior || porReciprocidad ||
  tratoPreferencialPasivas || declaradaNormaGeneral

/-- Art. 219 COMF: suscripción de estados financieros al 31 de diciembre y aprobación por Junta
    General hasta el 31 de marzo de cada año. -/
def estadosFinancierosAprobadosEnPlazoArt219
    (suscritoRepYContador conOpinionAuditores : Bool) (mesAprobacion diaAprobacion : Nat) : Bool :=
  let enPlazo :=
    (mesAprobacion ≥ 1 && mesAprobacion < mesMaxAprobacionEstadosArt219) ||
    (mesAprobacion == mesMaxAprobacionEstadosArt219 && diaAprobacion ≥ 1 && diaAprobacion ≤ diaMaxAprobacionEstadosArt219)
  suscritoRepYContador && conOpinionAuditores && enPlazo

/-- Art. 220 COMF: entrega de estados financieros y acceso electrónico en tiempo real y físico
    sin limitación a organismos de control y SRI. -/
def cumpleAccesoYEntregaContableArt220
    (estadosSuscritos accesoTiempoRealYLibro sinLimitacion : Bool) : Bool :=
  estadosSuscritos && accesoTiempoRealYLibro && sinLimitacion

/-- Art. 221 COMF: publicación anual de estados financieros, opinión del auditor externo e indicadores
    en diario local y sitio web (individual y consolidada para grupos). -/
def cumplePublicacionAnualEstadosArt221
    (esGrupo publicadoDiarioYWeb incluyeOpinionAuditor publicaIndividualYConsolidado : Bool) : Bool :=
  publicadoDiarioYWeb && incluyeOpinionAuditor && (!esGrupo || publicaIndividualYConsolidado)

/-- Art. 223 COMF: deber de las superintendencias de denunciar ante la Fiscalía General del Estado
    cuando los estados financieros contengan información presuntamente falsa. -/
def debeDenunciarFalsedadEstadosArt223 (infoPresuntamenteFalsa : Bool) : Bool :=
  infoPresuntamenteFalsa

/-- Art. 225 COMF: conservación de archivos contables físicos por 10 años y digitales por 15 años
    contados desde la conclusión de la operación. -/
def cumpleConservacionArchivosArt225 (aniosFisico aniosDigital : Anios) : Bool :=
  decide (aniosFisico.valor ≥ aniosArchivoFisicoArt225.valor) &&
  decide (aniosDigital.valor ≥ aniosArchivoDigitalArt225.valor)

/-- Art. 228 COMF: obligación de contar con auditor interno y auditor externo registrados y calificados. -/
def cuentaConAuditoresCalificadosArt228
    (auditorInternoCalificado auditorExternoCalificado : Bool) : Bool :=
  auditorInternoCalificado && auditorExternoCalificado

/-- Art. 229 COMF: designación del auditor interno por Junta General u organismo equivalente. -/
def designacionAuditorInternoValidaArt229
    (esPersonaNatural designadoPorJuntaGeneral : Bool) : Bool :=
  esPersonaNatural && designadoPorJuntaGeneral

/-- Art. 231 COMF: contrato de auditor externo hasta por 5 años; terminación unilateral requiere
    autorización del organismo de control; sustitución dispuesta por organismo de control en máx. 30 días. -/
def contratacionYSustitucionAuditorExternoArt231
    (periodoAnios : Anios) (terminacionAutorizadaOOrdenada : Bool)
    (diasSustitucion : Dias) (fueOrdenadaPorControl : Bool) : Bool :=
  let periodoOk := decide (periodoAnios.valor ≤ maxPeriodoAuditorExternoAniosArt231.valor)
  let sustOk := !fueOrdenadaPorControl || decide (diasSustitucion.valor ≤ plazoSustitucionAuditorDiasArt231.valor)
  periodoOk && terminacionAutorizadaOOrdenada && sustOk

/-- Art. 233 COMF: prohibición de prestar otros servicios en el año previo y el año siguiente al contrato,
    y obligación de mismo auditor externo o corresponsal en grupos. -/
def auditorExternoElegibleYExclusivoArt233
    (aniosSinOtrosServiciosPrevios aniosSinOtrosServiciosPosteriores : Anios)
    (esGrupo mismoAuditorOCorresponsal : Bool) : Bool :=
  decide (aniosSinOtrosServiciosPrevios.valor ≥ aniosEnfriamientoAuditorArt233.valor) &&
  decide (aniosSinOtrosServiciosPosteriores.valor ≥ aniosEnfriamientoAuditorArt233.valor) &&
  (!esGrupo || mismoAuditorOCorresponsal)

/-- Art. 235 COMF: reserva de informes de auditoría al público por 10 años, sin reserva frente a
    Fiscalía General del Estado, Contraloría General del Estado o JPRF. -/
def informeAuditoriaEsReservadoArt235
    (aniosTranscurridos : Anios) (solicitanteEsFiscaliaContraloriaOJPRF : Bool) : Bool :=
  if solicitanteEsFiscaliaContraloriaOJPRF then false
  else decide (aniosTranscurridos.valor < aniosReservaAuditoriaArt235.valor)

/-- Art. 237 COMF: calificación de riesgo anual al 31 de diciembre revisada al menos cada 3 meses
    (público, privado y SFPS seg. 1) por calificadora autorizada, con exhibición pública. -/
def cumpleCalificacionRiesgoArt237
    (sector : SectorEntidadCOMF) (calificadoraAutorizada exhibidaPublicamente : Bool)
    (mesesDesdeRevision : Meses) : Bool :=
  let revOk := match sector with
    | .publico | .privado | .popularSolidarioSeg1 =>
      decide (mesesDesdeRevision.valor ≤ maxMesesRevisionCalificacionArt237.valor)
    | .popularSolidarioOtro | .sedpe => true
  calificadoraAutorizada && exhibidaPublicamente && revOk

/-- Art. 238 COMF: extensión de responsabilidad patrimonial en liquidación forzosa. -/
def alcanceResponsabilidadPatrimonialArt238
    (g : GradoResponsabilidadLiquidacionArt238)
    (montoAportes déficitTotal : CentavosUSD) : CentavosUSD :=
  match g with
  | .socioSinInfluencia => montoAportes
  | .influenciaCulpaLeveOGraveODolo | .administradorCulpaLevisima => déficitTotal

/-- Art. 239 COMF: cumplimiento permanente de indicadores, liquidez, capital y patrimonio. -/
def cumpleIndicadoresPermanentesArt239
    (cumpleLiquidez cumpleCapitalYPatrimonio tieneControlInternoYRiesgos : Bool) : Bool :=
  cumpleLiquidez && cumpleCapitalYPatrimonio && tieneControlInternoYRiesgos

/-- Art. 240 COMF: obligación de encaje en el BCE, con excepción para SEDPE que mantengan
    la totalidad de recursos de clientes en el BCE o en entidades con encaje en el BCE. -/
def cumpleEncajeOReservaSEDPEArt240
    (sector : SectorEntidadCOMF) (cubreEncajeBCE totalClientesEnBCEOConEncaje : Bool) : Bool :=
  match sector with
  | .sedpe => totalClientesEnBCEOConEncaje
  | _ => cubreEncajeBCE

/-- Art. 242 COMF: entrega directa de información a organismos de control/SRI y canalización
    a través del organismo de control para otras instituciones estatales habilitadas por ley. -/
def entregaInformacionControlValidaArt242
    (esOrganismoControlOSRI esOtraInstitucionConLey canalizadaPorControl : Bool) : Bool :=
  if esOrganismoControlOSRI then true
  else esOtraInstitucionConLey && canalizadaPorControl

/-- Art. 244 COMF: obligación de sistemas de control interno para prevención de lavado de activos
    y financiamiento del terrorismo en todas las operaciones financieras. -/
def tieneControlPrevencionLavadoArt244 (sistemaActivoTodasOperaciones : Bool) : Bool :=
  sistemaActivoTodasOperaciones

/-- Art. 245 COMF: entrega a accionistas/socios y publicación en web y memoria anual de los 10 reportes. -/
def cumpleInformacionSociosYPublicoArt245
    (esGrupo reporteCompleto10Puntos webYMemoria : Bool) (consolidadoEIndividual : Bool) : Bool :=
  reporteCompleto10Puntos && webYMemoria && (!esGrupo || consolidadoEIndividual)

/-- Art. 246 COMF: deber de informar al usuario financiero los 10 puntos mínimos y entregar contrato
    físico a domicilio cuando no haya señalado correo electrónico. -/
def cumpleInformacionUsuarioArt246
    (cumple10Puntos tieneCorreoElectronico remitioContratoFisico : Bool) : Bool :=
  cumple10Puntos && (tieneCorreoElectronico || remitioContratoFisico)

/-- Art. 247 COMF: validez de cargos por servicios financieros (aceptación previa expresa,
    servicio efectivamente prestado y autorizado por JPRF; de lo contrario, restitución con intereses). -/
def cargoServicioFinancieroValidoArt247
    (aceptacionPreviaExpresa servicioPrestado autorizadoJPRF : Bool) : Bool :=
  aceptacionPreviaExpresa && servicioPrestado && autorizadoJPRF

/-- Art. 248 COMF: validez de cargos por servicios no financieros a nombre de terceros. -/
def cargoServicioNoFinancieroValidoArt248
    (cumpleNormaJPRF aceptacionPreviaClaraYExpresa : Bool) : Bool :=
  cumpleNormaJPRF && aceptacionPreviaClaraYExpresa

/-- Art. 249 COMF: asunción de responsabilidad por la entidad financiera ante cargos posteriores
    a notificación de pérdida/robo/hurto o fraudes por debilidad de sus sistemas. -/
def asumeEntidadCargoOFraudeArt249
    (posteriorANotificacion fraudePorDebilidadSistema : Bool) : Bool :=
  posteriorANotificacion || fraudePorDebilidadSistema

/-- Art. 250 COMF: contratación de seguros obligatorios previos al desembolso respetando libre
    elección del cliente sin costos adicionales y prohibición de seguros complementarios al desgravamen. -/
def exigenciaSeguroCreditoValidaArt250
    (informaLibreEleccion coberturaPolizaPropiaIgualOMayor cobraCostoAdicional exigeComplementarioDesgravamen : Bool) : Bool :=
  informaLibreEleccion && coberturaPolizaPropiaIgualOMayor && !cobraCostoAdicional && !exigeComplementarioDesgravamen

/-- Art. 250.1 COMF: facultad de entidades financieras públicas de asumir costos de seguros obligatorios
    para microcrédito de hasta USD 10.000 de capital con aprobación del directorio. -/
def puedeAsumirSeguroMicrocreditoArt250_1
    (esPublica esMicrocredito aprobadoDirectorio : Bool) (capitalUSD : DolaresUSD) : Bool :=
  esPublica && esMicrocredito && aprobadoDirectorio &&
  decide (capitalUSD.valor ≤ topeMicrocreditoSeguroPublicoUSDArt250_1.valor)

/-- Art. 251 COMF: prestación gratuita y dotación adecuada del sistema de atención al cliente. -/
def servicioAtencionClienteValidoArt251 (gratuito mediosYPersonalAdecuado : Bool) : Bool :=
  gratuito && mediosYPersonalAdecuado

/-- Art. 252 COMF: contrato de adhesión aprobado, sin cláusulas de renuncia, aviso de renovación
    automática con al menos 15 días de anticipación y terminación sin exigir presencialidad ni canal distinto. -/
def contratoAdhesionYTerminacionValidoArt252
    (contratoAprobado sinClausulasProhibidasORenuncia esRenovacionAutomatica : Bool)
    (diasAvisoPrevio : Dias) (exigeCanalOPresencialidadDistinta : Bool) : Bool :=
  let avisoOk := !esRenovacionAutomatica || decide (diasAvisoPrevio.valor ≥ diasAvisoRenovacionAutomaticaArt252.valor)
  contratoAprobado && sinClausulasProhibidasORenuncia && avisoOk && !exigeCanalOPresencialidadDistinta

/-- Art. 253 COMF: veracidad publicitaria y correspondencia de productos con términos ofertados. -/
def publicidadFinancieraValidaArt253
    (especificaTerminosYCondiciones cumpleCondicionesPublicitadas : Bool) : Bool :=
  especificaTerminosYCondiciones && cumpleCondicionesPublicitadas

/-- Art. 254 COMF: prohibición a personas ajenas al SFN de captar recursos, ejercer intermediación
    habitual o efectuar publicidad que sugiera naturaleza financiera. -/
def actividadNoFinancieraLicitaArt254
    (captaRecursosTerceros intermediacionHabitual publicidadSugestivaFinanciera : Bool) : Bool :=
  !captaRecursosTerceros && !intermediacionHabitual && !publicidadSugestivaFinanciera

/-- Art. 255 COMF: aplicabilidad de prohibiciones del SFN y alcance parcial (nums. 9, 11, 12, 14, 15, 16, 18)
    para entidades no financieras que otorgan crédito por sobre límites JPRF. -/
def sujetoAProhibicionArt255
    (esEntidadSFN : Bool) (numeralProhibicion : Nat) : Bool :=
  if esEntidadSFN then numeralProhibicion ≥ 1 && numeralProhibicion ≤ 22
  else numeralProhibicion ∈ [9, 11, 12, 14, 15, 16, 18]

/-- Art. 256 COMF: prohibición de tenencia de acciones en empresas ajenas a la actividad financiera
    (≥ 6 % directo o indirecto), con excepción de accionistas entidades del sector público. -/
def tenenciaAccionesNoFinancierasPermitidaArt256
    (esAccionistaSectorPublico esEntidadPrivadaOInfluenciaOAdmin : Bool)
    (bpsTenenciaDirecta : PuntosBase) (tieneTitularidadIndirecta : Bool) : Bool :=
  if esAccionistaSectorPublico then true
  else if !esEntidadPrivadaOInfluenciaOAdmin then true
  else !tieneTitularidadIndirecta && decide (bpsTenenciaDirecta.valor < bpsPropiedadDirectaNoFinancieraArt256.valor)

/-- Art. 257 COMF: prohibición de cargos de elección popular, servidor público o SFN durante 5 años
    contados desde el cumplimiento de la sentencia condenatoria por liquidación forzosa. -/
def inhabilitadoPorSentenciaLiquidacionArt257
    (condenadoPorLiquidacionForzosa : Bool) (aniosDesdeCumplimientoPena : Anios) : Bool :=
  condenadoPorLiquidacionForzosa &&
  decide (aniosDesdeCumplimientoPena.valor < aniosInhabilidadLiquidacionForzosaArt257.valor)

/-- Art. 258 COMF: elegibilidad para directorio/consejos de administración o vigilancia y tope
    del 40 % de directores en subsidiarias. -/
def elegibleDirectorioSFNArt258
    (diasMoraSFN : Dias) (aniosDesdeRemocion : Anios) (moraFirmeSRIoIESSUlt60Dias : Bool)
    (aniosDesdeCastigo : Anios) (litigandoContraEntidad condenadoEnPenaO5Anios : Bool)
    (parentesco4ConsangO2Afin incapacidadLegal calificadoPorControl : Bool) : Bool :=
  decide (diasMoraSFN.valor ≤ diasMoraInhabilidadDirectorArt258.valor) &&
  decide (aniosDesdeRemocion.valor ≥ aniosInhabilidadRemocionOCastigoOCondenaArt258.valor) &&
  !moraFirmeSRIoIESSUlt60Dias &&
  decide (aniosDesdeCastigo.valor ≥ aniosInhabilidadRemocionOCastigoOCondenaArt258.valor) &&
  !litigandoContraEntidad && !condenadoEnPenaO5Anios &&
  !parentesco4ConsangO2Afin && !incapacidadLegal && calificadoPorControl

def cumpleTopeDirectoresSubsidiariasArt258
    (directoresEnSubsidiaria totalDirectoresControladora : Nat) : Bool :=
  if totalDirectoresControladora == 0 then false
  else decide (directoresEnSubsidiaria * 10000 ≤ totalDirectoresControladora * bpsTopeDirectoresSubsidiariasArt258.valor)

/-- Art. 259 COMF: prohibición a servidores de JPRF, control, BCE y COSEDE de revelar información
    bajo sigilo y reserva. -/
def servidorReguladorCumpleSigiloArt259 (reveloInfoReservada : Bool) : Bool :=
  !reveloInfoReservada

/-- Art. 261 num. 19 COMF: comisión reiterada de la misma infracción grave en el plazo de 1 año
    escala a infracción muy grave. -/
def esInfraccionMuyGraveReiteradaArt261
    (mismaInfraccionGrave : Bool) (aniosEntreInfracciones : Anios) : Bool :=
  mismaInfraccionGrave && decide (aniosEntreInfracciones.valor ≤ 1)

/-- Art. 262 num. 12 COMF: cometimiento reiterado de la misma infracción leve en el plazo de 1 año
    escala a infracción grave. -/
def esInfraccionGraveReiteradaArt262
    (mismaInfraccionLeve : Bool) (aniosEntreInfracciones : Anios) : Bool :=
  mismaInfraccionLeve && decide (aniosEntreInfracciones.valor ≤ 1)

/-- Art. 263.1 COMF: verificación de términos máximos en cada etapa del procedimiento administrativo
    sancionador (10d notificación, 10+5d prueba, 20+15d procesamiento, 10d resolución, 3d notificación). -/
def etapaSancionadoraEnTerminoArt263_1
    (etapa : EtapaSancionadorArt263_1) (diasTranscurridos : Dias) (conProrrogaOAmpliacion : Bool) : Bool :=
  let tope := match etapa with
    | .notificacionInicio => diasNotificacionInicioArt263_1.valor
    | .presentacionPruebas =>
      if conProrrogaOAmpliacion then diasPruebaBaseArt263_1.valor + diasPruebaProrrogaArt263_1.valor
      else diasPruebaBaseArt263_1.valor
    | .procesamientoPruebas =>
      if conProrrogaOAmpliacion then diasProcesamientoBaseArt263_1.valor + diasProcesamientoAmpliacionArt263_1.valor
      else diasProcesamientoBaseArt263_1.valor
    | .dictamenResolucion => diasResolucionSancionArt263_1.valor
    | .notificacionResolucion => diasNotificacionResolucionArt263_1.valor
  decide (diasTranscurridos.valor ≤ tope)

/-- Art. 264 COMF: límites máximo (0,01 %, 0,005 %, 0,001 % de activos) y mínimo (30 SBU / 1 SBU)
    de las multas, y tope de 90 días de suspensión para administradores en infracciones graves. -/
def aplicarPorCienMil (monto partes : Nat) : Nat :=
  (monto * partes) / 100000

def sancionPecuniariaValidaArt264
    (gravedad : GravedadInfraccionCOMF) (sector : SectorEntidadCOMF)
    (multaUSD activosUSD : DolaresUSD) (valorSBU_USD : DolaresUSD) : Bool :=
  let partes := match gravedad with
    | .muyGrave => partesCienMilMultaMuyGraveArt264
    | .grave => partesCienMilMultaGraveArt264
    | .leve => partesCienMilMultaLeveArt264
  let techo := aplicarPorCienMil activosUSD.valor partes
  let pisoSBU := match sector with
    | .publico | .privado | .popularSolidarioSeg1 => pisoMultaSBUGralArt264.cantidad
    | .popularSolidarioOtro | .sedpe => pisoMultaSBUOtroSFPSArt264.cantidad
  let piso := pisoSBU * valorSBU_USD.valor
  decide (multaUSD.valor ≥ piso) && decide (multaUSD.valor ≤ techo)

def suspensionAdministradorValidaArt264 (diasSuspension : Dias) : Bool :=
  decide (diasSuspension.valor ≤ maxDiasSuspensionAdminArt264.valor)

/-- Art. 265 inc. 3 COMF: regla de concurso de infracciones administrativas (prevalece la más grave;
    a igual gravedad, la de mayor valor pecuniario). -/
def seleccionarInfraccionConcursoArt265
    (g1 g2 : GravedadInfraccionCOMF) (multa1 multa2 : DolaresUSD) : GravedadInfraccionCOMF × DolaresUSD :=
  match g1, g2 with
  | .muyGrave, .grave | .muyGrave, .leve | .grave, .leve => (g1, multa1)
  | .grave, .muyGrave | .leve, .muyGrave | .leve, .grave => (g2, multa2)
  | _, _ => if multa1.valor ≥ multa2.valor then (g1, multa1) else (g2, multa2)

/-- Art. 266 COMF: prohibición de doble sanción administrativa por el mismo organismo y misma causa. -/
def cumpleNonBisInIdemArt266 (mismoOrganismo mismaCausa yaSancionada : Bool) : Bool :=
  !(mismoOrganismo && mismaCausa && yaSancionada)

/-- Art. 267 COMF: cobro de multas en firme mediante débito en BCE o coactiva/judicial con depósito
    en la Cuenta Única del Tesoro Nacional. -/
def cobroMultaFirmeValidoArt267 (multaEnFirme depositadaEnCuentaUnicaTesoro : Bool) : Bool :=
  multaEnFirme && depositadaEnCuentaUnicaTesoro

/-- Art. 268 COMF: la imposición de sanciones no releva al infractor del cumplimiento de la obligación. -/
def mantieneObligacionTrasSancionArt268 (sancionImpuesta : Bool) : Bool :=
  sancionImpuesta || true

/-- Art. 272 COMF: multa fija de 35 SBU por divulgación de información sometida a sigilo o reserva. -/
def multaDivulgacionSigiloArt272 (divulgoSigiloOReserva : Bool) : SBU :=
  if divulgoSigiloOReserva then multaDivulgacionSigiloSBUArt272 else ⟨0⟩

/-- Art. 274 COMF: deber de denunciar a Fiscalía General del Estado (y notificar a UAF en lavado/terrorismo). -/
def obligacionDenunciaPenalControlArt274
    (conocimientoDelito esLavadoOTerrorismo denuncioFiscalia notificoUAF : Bool) : Bool :=
  if !conocimientoDelito then true
  else denuncioFiscalia && (!esLavadoOTerrorismo || notificoUAF)

/-- Art. 275 COMF: sanción pecuniaria de 500 a 2.500 SBU por transgresión al Art. 254. -/
def sancionCaptacionIlegalValidaArt275 (multaSBU : SBU) : Bool :=
  decide (multaSBU.cantidad ≥ multaMinCaptacionIlegalSBUArt275.cantidad) &&
  decide (multaSBU.cantidad ≤ multaMaxCaptacionIlegalSBUArt275.cantidad)

/-- Art. 276 inc. 7 COMF: obligación de iniciar investigación dentro de 30 días desde denuncia de JPRF. -/
def inicioInvestigacionDenunciaEnPlazoArt276 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoInicioInvestigacionJPRFDiasArt276.valor)

/-- Art. 283 COMF: procedencia de supervisión intensiva por perfil alto/crítico, pérdidas en los
    2 últimos trimestres o proyección de caída bajo patrimonio técnico dentro de 2 trimestres. -/
def procedeSupervisionIntensivaArt283
    (perfil : PerfilRiesgoSupervision)
    (trimestresConsecutivosPerdida trimestresProyeccionCaidaPatrimonio : Nat) : Bool :=
  match perfil with
  | .altoOCritico => true
  | .muyBajoOBajo | .medio =>
    decide (trimestresConsecutivosPerdida ≥ trimestresPerdidaSupervisionArt283) ||
    (trimestresProyeccionCaidaPatrimonio ≥ 1 &&
     decide (trimestresProyeccionCaidaPatrimonio ≤ trimestresPerdidaSupervisionArt283))

/-- Art. 284 COMF: duración máxima de programas de supervisión intensiva (2 años general;
    360 días improrrogables por deficiencia patrimonial). -/
def plazoSupervisionIntensivaValidoArt284
    (porDeficienciaPatrimonial : Bool) (aniosPrograma : Anios) (diasPrograma : Dias) : Bool :=
  if porDeficienciaPatrimonial then
    decide (diasPrograma.valor ≤ maxDiasSupervisionDeficienciaPatrimArt284.valor)
  else
    decide (aniosPrograma.valor ≤ maxAniosSupervisionIntensivaArt284.valor)

/-- Art. 286 COMF: terminación ordinaria por cumplimiento o anticipada por incumplimiento. -/
def estadoTerminacionProgramaArt286 (cumplioObjetivos incumplioPrograma : Bool) : String :=
  if incumplioPrograma then "terminacion_anticipada"
  else if cumplioObjetivos then "normal_funcionamiento"
  else "en_ejecucion"

/-- Art. 287 COMF: incumplimiento sustancial del programa habilita fusión extraordinaria,
    exclusión/transferencia o liquidación forzosa. -/
def habilitaMedidaExtremaPorIncumplimientoArt287 (incumplimientoSustancial : Bool) : Bool :=
  incumplimientoSustancial

/-- Art. 288 COMF: reserva de 25 años para supervisión intensiva y 15 años para preventiva/correctiva. -/
def plazoReservaSupervisionAniosArt288 (esSupervisionIntensiva : Bool) : Anios :=
  if esSupervisionIntensiva then aniosReservaIntensivaArt288 else aniosReservaPreventivaCorrectivaArt288

/-- Art. 292 COMF: suspensión de operaciones, exclusión/transferencia y administrador temporal
    previos a declarar liquidación forzosa. -/
def procedeSuspensionYExclusionArt292 (inviable : Bool) : Bool :=
  inviable

/-- Art. 293 COMF: operaciones excepcionables de la suspensión por ser indispensables. -/
def operacionExceptuadaSuspensionArt293
    (conservacionActivos recuperacionCreditos pagoRemuneraciones autorizadaControl : Bool) : Bool :=
  autorizadaControl && (conservacionActivos || recuperacionCreditos || pagoRemuneraciones)

/-- Art. 294 COMF: efectos automáticos de la resolución de suspensión de operaciones. -/
def efectosResolucionSuspensionArt294 (resolucionVigente : Bool) : Bool × Bool × Bool :=
  (resolucionVigente, resolucionVigente, resolucionVigente)

/-- Art. 296 COMF: plazo de 15 días para implementar exclusión y transferencia de activos/pasivos,
    reserva obligatoria de redescuento e inversión doméstica, y exención tributaria. -/
def exclusionTransferenciaEnPlazoArt296
    (diasTranscurridos : Dias) (acuerdosConcretados reservoRedescuentoYLiquidez : Bool) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoExclusionTransferenciaDiasArt296.valor) &&
  acuerdosConcretados && reservoRedescuentoYLiquidez

/-- Art. 297 COMF: prohibición de iniciar o proseguir acciones, embargos o medidas cautelares sobre
    activos de entidad con operaciones suspendidas. -/
def procedeAccionOMedidaSobreActivosSuspendidosArt297 (operacionesSuspendidas : Bool) : Bool :=
  !operacionesSuspendidas

/-- Art. 298 COMF: liquidación forzosa de activos/pasivos no transferidos (si culminó con éxito)
    o de la totalidad (si no culminó satisfactoriamente). -/
def destinoLiquidacionTrasExclusionArt298 (exclusionExitosa : Bool) : String :=
  if exclusionExitosa then "liquidacion_remanentes" else "liquidacion_total"

/-- Art. 300 COMF: formalidad de escritura pública y tradición de pleno derecho salvo bienes raíces. -/
def tradicionActivosLiquidacionValidaArt300
    (enEscrituraPublica esBienRaiz inscritoRegistroPropiedad : Bool) : Bool :=
  enEscrituraPublica && (!esBienRaiz || inscritoRegistroPropiedad)

/-- Art. 301 COMF: procedencia de causales de liquidación voluntaria (requiere ausencia de causal forzosa). -/
def procedeCausalLiquidacionVoluntariaArt301
    (causal : CausalLiquidacionVoluntariaArt301) (sector : SectorEntidadCOMF)
    (enCausalForzosa : Bool) : Bool :=
  if enCausalForzosa then false
  else match causal with
    | .acuerdoSociosOAccionistas =>
      match sector with
      | .publico => false
      | _ => true
    | .interesPublicoPresidencial =>
      match sector with
      | .publico => true
      | _ => false
    | _ => true

/-- Art. 302 COMF: aprobación de liquidación voluntaria condicionada a ausencia de causal forzosa,
    suficiencia de recursos y ausencia de efecto negativo sistémico/macroeconómico. -/
def aprobacionLiquidacionVoluntariaValidaArt302
    (enCausalForzosa recursosSuficientes efectoNegativoSistemico : Bool) : Bool :=
  !enCausalForzosa && recursosSuficientes && !efectoNegativoSistemico

/-- Art. 303 COMF: configuración de causales cuantitativas de liquidación forzosa y término de 20 días
    para plan de ejecución progresiva ante riesgo sistémico. -/
def configuraCausalLiquidacionForzosaArt303
    (sector : SectorEntidadCOMF) (bpsPerdidaCapital bpsSolvenciaRespectoMinimo : PuntosBase)
    (horasImpagoSFPSDificilAcceso : Horas) (mesesMoraAportes : Meses) (diasAbandonoAdmin : Dias) : Bool :=
  let c5 := decide (bpsPerdidaCapital.valor ≥ bpsPerdidaCapitalForzosaArt303.valor)
  let c7 := decide (bpsSolvenciaRespectoMinimo.valor < bpsSolvenciaCriticaForzosaArt303.valor)
  let c8 := decide (mesesMoraAportes.valor ≥ mesesMoraAportesForzosaArt303.valor)
  let c6 := match sector with
    | .popularSolidarioOtro => decide (horasImpagoSFPSDificilAcceso.valor > horasImpagoSFPSDificilAccesoArt303.valor)
    | _ => false
  let c12 := match sector with
    | .publico => false
    | _ => decide (diasAbandonoAdmin.valor > diasAbandonoAdminForzosaArt303.valor)
  c5 || c7 || c8 || c6 || c12

def planRiesgoSistemicoEnTerminoArt303 (diasTermino : Dias) : Bool :=
  decide (diasTermino.valor ≤ diasPlanRiesgoSistemicoArt303.valor)

/-- Art. 304 COMF: liquidación forzosa directa cuando existe causal y no es factible exclusión/transferencia. -/
def procedeLiquidacionForzosaDirectaArt304 (existeCausalForzosa exclusionFactible : Bool) : Bool :=
  existeCausalForzosa && !exclusionFactible

/-- Art. 305 COMF: presunción legal de actos dolosos en liquidación forzosa. -/
def aplicaPresuncionDoloLiquidacionArt305 (enLiquidacionForzosa participoActoCOIP : Bool) : Bool :=
  enLiquidacionForzosa && participoActoCOIP

/-- Art. 306 COMF: obligación inmediata de denuncia ante Fiscalía tras suspensión o liquidación forzosa. -/
def debeDenunciarLiquidacionFiscaliaArt306 (suspensionOLiquidacionForzosa : Bool) : Bool :=
  suspensionOLiquidacionForzosa

/-- Art. 307 COMF: plazo máximo de liquidación (hasta 3 años, prorrogable hasta por 2 años más). -/
def plazoLiquidacionValidoArt307 (aniosBase aniosProrroga : Anios) (prorrogaAutorizada : Bool) : Bool :=
  decide (aniosBase.valor ≤ plazoBaseLiquidacionAniosArt307.valor) &&
  (aniosProrroga.valor == 0 ||
   (prorrogaAutorizada && decide (aniosProrroga.valor ≤ prorrogaLiquidacionAniosArt307.valor)))

/-- Art. 308 COMF: vigencia de la resolución de liquidación desde la fecha de su expedición. -/
def resolucionLiquidacionVigenteArt308 (expedida : Bool) : Bool :=
  expedida

/-- Art. 309 COMF: publicación obligatoria por una sola vez en periódico local y Registro Oficial. -/
def cumplePublicacionLiquidacionArt309 (publicadaPeriodicoLocal publicadaRegistroOficial : Bool) : Bool :=
  publicadaPeriodicoLocal && publicadaRegistroOficial

/-- Art. 310 COMF: impugnación sin efecto suspensivo y validez de actos del liquidador salvo dolo judicial. -/
def actoLiquidadorValidoYNoSuspensivoArt310 (doloComprobadoJudicialmente : Bool) : Bool :=
  !doloComprobadoJudicialmente

/-- Art. 311 COMF: acopio de recursos salvo restricción judicial previa a la suspensión. -/
def recursoAcopiableEnLiquidacionArt311 (medidaJudicialPreviaASuspension : Bool) : Bool :=
  !medidaJudicialPreviaASuspension

/-- Art. 312 COMF: plazo máximo de 2 años del fideicomiso de remanentes (CFN / COFINPS) y prohibición
    al liquidador y parientes (4to consanguinidad / 2do afinidad) de adquirir bienes de la entidad. -/
def plazoFideicomisoRemanentesValidoArt312 (aniosFideicomiso : Anios) : Bool :=
  decide (aniosFideicomiso.valor ≤ plazoFideicomisoRemanentesAniosArt312.valor)

def adquisicionBienesLiquidadorPermitidaArt312 (esLiquidadorOConyugeOPariente4_2 : Bool) : Bool :=
  !esLiquidadorOConyugeOPariente4_2

/-- Art. 313 COMF: suspensión de ejecuciones tras suspensión/liquidación, excepto hipotecas constituidas
    a favor de terceros hasta por 200 SBU por persona. -/
def excepcionHipotecaEnLiquidacionArt313
    (esHipotecaAFavorTercero : Bool) (montoGarantizadoSBU : SBU) : Bool :=
  esHipotecaAFavorTercero && decide (montoGarantizadoSBU.cantidad ≤ topeHipotecaExceptuadaSBUArt313.cantidad)

/-- Art. 314 COMF: cese de devengamiento de intereses en obligaciones a favor de terceros desde
    liquidación forzosa, y vencimiento anticipado de créditos vinculados. -/
def devengaInteresOMantienePlazoLiquidacionArt314
    (esPasivoTercero esCreditoVinculado : Bool) : Bool × Bool :=
  let devengaInteresPasivo := !esPasivoTercero
  let mantienePlazoCredito := !esCreditoVinculado
  (devengaInteresPasivo, mantienePlazoCredito)

/-- Art. 315 COMF: orden estricto de prelación de pagos (1 a 11) y plazo de 3 meses para reclamar
    valores en el orden 11. -/
def ordenPrelacionLiquidacionArt315 : AcreenciaPrelacionArt315 → Nat
  | .depositosAseguradosCOSEDE => 1
  | .haberesLaboralesEIESS => 2
  | .excesoDepositosAtencionPrioritaria => 3
  | .excesoDepositosProrrata => 4
  | .redescuentoEInversionDomestica => 5
  | .tributosFiscales => 6
  | .contribucionYCostosCOSEDE => 7
  | .restoPasivosNoVinculados => 8
  | .costasJudicialesComunes => 9
  | .proveedoresHastaTopeCOSEDE => 10
  | .otrosPasivosCodigoCivil => 11

def reclamoSaldoOrden11EnPlazoArt315 (mesesDesdeNotificacion : Meses) : Bool :=
  decide (mesesDesdeNotificacion.valor ≤ plazoReclamoOrden11MesesArt315.valor)


-- ============================================================================
-- 4. Clasificación exhaustiva 100 % de las 109 unidades del Bloque03
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-206", categoria := .regla_determinista, resumen := "Constitución obligatoria de provisiones específicas, genéricas, por ciclo económico y otras JPRF (obligatorias las cuatro para SFPS segmento 1).", funcionesAsociadas := ["cumpleProvisionesObligatoriasArt206"] }
  , { unidadId := "art-207", categoria := .regla_mixta, resumen := "Castigo contable de obligaciones irrecuperables con provisión previa al 100 % y mora ≤ 3 años; en liquidación hasta USD 50 liberando del cobro pero manteniendo condición de moroso.", funcionesAsociadas := ["procedeCastigoContableArt207", "castigoLiberaCobroLiquidacionArt207"] }
  , { unidadId := "art-207-1", categoria := .regla_mixta, resumen := "Condonación parcial o total por entidades financieras públicas para créditos desde categoría D hasta USD 10.000 según Decreto Ejecutivo.", funcionesAsociadas := ["elegibleCondonacionPublicaArt207_1"] }
  , { unidadId := "art-207-2", categoria := .regla_derrotable, resumen := "Condonación de intereses en mora en reestructuración y refinanciamiento de entidades financieras públicas mediante Decreto Ejecutivo, con excepción del BIESS.", funcionesAsociadas := ["elegibleCondonacionInteresesMoraArt207_2"] }
  , { unidadId := "art-208", categoria := .no_operativa, resumen := "Mandato regulatorio a la Junta de Política y Regulación Financiera para dictar normas sobre calce y administración de riesgos.", funcionesAsociadas := [] }
  , { unidadId := "art-210", categoria := .regla_derrotable, resumen := "Límites de crédito por sujeto: 10 % del patrimonio técnico (20 % si el exceso tiene garantía adecuada ≥ exceso) y 200 % del patrimonio del sujeto (salvo garantía ≥ 120 % del exceso), salvo títulos del Estado/BCE.", funcionesAsociadas := ["cumpleLimiteCreditoSujetoArt210"] }
  , { unidadId := "art-211", categoria := .regla_derrotable, resumen := "Excepciones a los límites de crédito del Art. 210 para exportaciones post-embarque, cartas de crédito confirmadas, garantías bancarias externas y operaciones interfinancieras.", funcionesAsociadas := ["operaExcepcionLimiteCreditoArt211"] }
  , { unidadId := "art-212", categoria := .regla_determinista, resumen := "Cómputo de los porcentajes límite del Art. 210 sobre el patrimonio técnico consolidado en grupos financieros.", funcionesAsociadas := ["basePatrimonioLimiteGrupoArt212"] }
  , { unidadId := "art-213", categoria := .regla_derrotable, resumen := "Presunción de un solo sujeto para límites de crédito cuando exista ≥ 20 % del capital común, influencia significativa o unidad de interés económico.", funcionesAsociadas := ["presumeUnSoloSujetoArt213"] }
  , { unidadId := "art-214", categoria := .regla_mixta, resumen := "Exigencia general de garantía en operaciones de crédito conforme normativa JPRF y regla especial para banca pública de segundo piso.", funcionesAsociadas := ["operacionCreditoGarantizadaArt214"] }
  , { unidadId := "art-215", categoria := .regla_derrotable, resumen := "Prohibición de operaciones con vinculados salvo excepciones legales; crédito a empleados no administradores hasta 25 fracciones básicas IR y crédito educativo a administradores en condiciones de mercado.", funcionesAsociadas := ["operacionConVinculadoPermitidaArt215", "creditoEmpleadoDentroCupoArt215"] }
  , { unidadId := "art-216", categoria := .regla_mixta, resumen := "Determinación objetiva de personas vinculadas por propiedad o administración (1 %, > 3 %, ≥ 3 % y > 12 %) y alcance restringido en SFPS.", funcionesAsociadas := ["esPersonaVinculadaArt216"] }
  , { unidadId := "art-217", categoria := .regla_derrotable, resumen := "Causales de vinculación por presunción en el sistema financiero nacional con excepción de operaciones de interés social.", funcionesAsociadas := ["esVinculadaPorPresuncionArt217"] }
  , { unidadId := "art-218", categoria := .no_operativa, resumen := "Sujeción general a políticas y regulaciones contables de la JPRF y normas supletorias de control.", funcionesAsociadas := [] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Suscripción de estados financieros al 31 de diciembre con opinión de auditores y aprobación por Junta General hasta el 31 de marzo.", funcionesAsociadas := ["estadosFinancierosAprobadosEnPlazoArt219"] }
  , { unidadId := "art-220", categoria := .regla_determinista, resumen := "Presentación de estados financieros y acceso electrónico en tiempo real y físico sin limitación para organismos de control y SRI.", funcionesAsociadas := ["cumpleAccesoYEntregaContableArt220"] }
  , { unidadId := "art-221", categoria := .regla_determinista, resumen := "Publicación anual de estados financieros, patrimonio técnico, indicadores y opinión de auditor externo en diario local y web (individual y consolidada en grupos).", funcionesAsociadas := ["cumplePublicacionAnualEstadosArt221"] }
  , { unidadId := "art-222", categoria := .no_operativa, resumen := "Atribución de los organismos de control para divulgar y publicar estadísticas financieras del sistema.", funcionesAsociadas := [] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Obligación de las superintendencias de denunciar ante la Fiscalía General del Estado cuando los estados financieros contengan información presuntamente falsa.", funcionesAsociadas := ["debeDenunciarFalsedadEstadosArt223"] }
  , { unidadId := "art-224", categoria := .no_operativa, resumen := "Deber de los organismos de control de informar periódicamente al público sobre la situación financiera de las entidades supervisadas.", funcionesAsociadas := [] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Conservación obligatoria de archivos contables físicos por 10 años y digitales por 15 años desde la conclusión de la operación.", funcionesAsociadas := ["cumpleConservacionArchivosArt225"] }
  , { unidadId := "art-226", categoria := .no_operativa, resumen := "Cláusula general de competencia fiscalizadora de las superintendencias sobre actividades financieras.", funcionesAsociadas := [] }
  , { unidadId := "art-227", categoria := .estandar_abierto { unidadId := "art-227", conceptoIndeterminado := "Sistemas de control interno para asegurar efectividad, eficiencia y confiabilidad", motivoAbstencion := "Estándar cualitativo de adecuación y efectividad del control interno sin umbrales numéricos deterministas en la ley.", autoridadInterprete := "Superintendencia de Bancos, SEPS y Junta de Política y Regulación Financiera" }, resumen := "Estándar abierto sobre suficiencia y efectividad de sistemas de control interno.", funcionesAsociadas := [] }
  , { unidadId := "art-228", categoria := .regla_determinista, resumen := "Obligación de contar con auditor interno y auditor externo registrados y calificados por la superintendencia competente.", funcionesAsociadas := ["cuentaConAuditoresCalificadosArt228"] }
  , { unidadId := "art-229", categoria := .regla_determinista, resumen := "Designación y remoción del auditor interno persona natural por la Junta General de Accionistas u organismo equivalente.", funcionesAsociadas := ["designacionAuditorInternoValidaArt229"] }
  , { unidadId := "art-230", categoria := .no_operativa, resumen := "Catálogo orgánico de funciones de verificación e informe del auditor interno.", funcionesAsociadas := [] }
  , { unidadId := "art-231", categoria := .regla_determinista, resumen := "Contratación del auditor externo por hasta 5 años, prohibición de terminación unilateral sin autorización y sustitución en máximo 30 días.", funcionesAsociadas := ["contratacionYSustitucionAuditorExternoArt231"] }
  , { unidadId := "art-232", categoria := .no_operativa, resumen := "Enumeración descriptiva de las acciones y responsabilidades mínimas de auditoría externa y comisario.", funcionesAsociadas := [] }
  , { unidadId := "art-233", categoria := .regla_determinista, resumen := "Exclusividad del auditor externo, incompatibilidad de 1 año previo y posterior, y unidad de auditor o corresponsal en grupos.", funcionesAsociadas := ["auditorExternoElegibleYExclusivoArt233"] }
  , { unidadId := "art-234", categoria := .no_operativa, resumen := "Potestad fiscalizadora de los organismos de control sobre el proceso y calidad de auditorías.", funcionesAsociadas := [] }
  , { unidadId := "art-235", categoria := .regla_derrotable, resumen := "Reserva al público de informes de auditoría por 10 años, inoponible frente a Fiscalía, Contraloría y JPRF.", funcionesAsociadas := ["informeAuditoriaEsReservadoArt235"] }
  , { unidadId := "art-236", categoria := .no_operativa, resumen := "Norma remisoria al régimen específico de control para entidades públicas y privadas.", funcionesAsociadas := [] }
  , { unidadId := "art-237", categoria := .regla_determinista, resumen := "Calificación de riesgo anual al 31 de diciembre revisada al menos trimestralmente (público, privado y SFPS seg. 1) por firma autorizada y exhibida al público.", funcionesAsociadas := ["cumpleCalificacionRiesgoArt237"] }
  , { unidadId := "art-238", categoria := .regla_mixta, resumen := "Responsabilidad patrimonial de socios hasta sus aportes y responsabilidad ilimitada/solidaria por déficit de propiedad con influencia y administradores.", funcionesAsociadas := ["alcanceResponsabilidadPatrimonialArt238"] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Obligación permanente de cumplir indicadores financieros, liquidez, capital, patrimonio, control interno y riesgos.", funcionesAsociadas := ["cumpleIndicadoresPermanentesArt239"] }
  , { unidadId := "art-240", categoria := .regla_derrotable, resumen := "Obligación de mantener encaje en el BCE, con excepción para SEDPE que mantengan 100 % de recursos de clientes en BCE o entidades con encaje.", funcionesAsociadas := ["cumpleEncajeOReservaSEDPEArt240"] }
  , { unidadId := "art-241", categoria := .no_operativa, resumen := "Atribución de la Junta de Política y Regulación Monetaria para fijar porcentajes diferenciados de encaje.", funcionesAsociadas := [] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Entrega directa de información a organismos de control y SRI y canalización vía control para otras instituciones estatales habilitadas.", funcionesAsociadas := ["entregaInformacionControlValidaArt242"] }
  , { unidadId := "art-243", categoria := .no_operativa, resumen := "Remisión sancionatoria penal al COIP y a la Ley de Prevención de Lavado de Activos.", funcionesAsociadas := [] }
  , { unidadId := "art-244", categoria := .regla_determinista, resumen := "Obligación de establecer sistemas de control interno para prevención de lavado de activos y terrorismo en todas las operaciones.", funcionesAsociadas := ["tieneControlPrevencionLavadoArt244"] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Presentación a accionistas/socios y publicación en web y memoria anual de los 10 reportes financieros (consolidados e individuales en grupos).", funcionesAsociadas := ["cumpleInformacionSociosYPublicoArt245"] }
  , { unidadId := "art-246", categoria := .regla_determinista, resumen := "Obligación de informar al usuario los 10 puntos mínimos y remitir contrato físico a domicilio cuando no exista correo electrónico.", funcionesAsociadas := ["cumpleInformacionUsuarioArt246"] }
  , { unidadId := "art-247", categoria := .regla_determinista, resumen := "Licitud de cargos por servicios financieros sujeta a aceptación previa expresa, prestación efectiva y autorización JPRF.", funcionesAsociadas := ["cargoServicioFinancieroValidoArt247"] }
  , { unidadId := "art-248", categoria := .regla_determinista, resumen := "Licitud de cargos por servicios no financieros a nombre de terceros sujeta a regulación JPRF y aceptación previa expresa.", funcionesAsociadas := ["cargoServicioNoFinancieroValidoArt248"] }
  , { unidadId := "art-249", categoria := .regla_mixta, resumen := "Asunción de responsabilidad por la entidad financiera respecto de cargos posteriores a notificación de pérdida/robo o fraudes informáticos por debilidad de sistemas.", funcionesAsociadas := ["asumeEntidadCargoOFraudeArt249"] }
  , { unidadId := "art-250", categoria := .regla_determinista, resumen := "Libertad de elección de aseguradora en seguros obligatorios de crédito sin costos adicionales y prohibición de seguros complementarios al desgravamen.", funcionesAsociadas := ["exigenciaSeguroCreditoValidaArt250"] }
  , { unidadId := "art-250-1", categoria := .regla_determinista, resumen := "Facultad de entidades financieras públicas para asumir costos de seguros obligatorios en microcréditos hasta USD 10.000 de capital con aprobación de directorio.", funcionesAsociadas := ["puedeAsumirSeguroMicrocreditoArt250_1"] }
  , { unidadId := "art-251", categoria := .regla_determinista, resumen := "Obligación de contar con sistemas gratuitos de atención al cliente dotados de medios y personal adecuados.", funcionesAsociadas := ["servicioAtencionClienteValidoArt251"] }
  , { unidadId := "art-252", categoria := .regla_determinista, resumen := "Contratos de adhesión aprobados sin cláusulas de renuncia, aviso previo de 15 días para renovación automática y terminación sin canal más gravoso.", funcionesAsociadas := ["contratoAdhesionYTerminacionValidoArt252"] }
  , { unidadId := "art-253", categoria := .regla_determinista, resumen := "Transparencia publicitaria y exigibilidad de los términos y condiciones ofertados.", funcionesAsociadas := ["publicidadFinancieraValidaArt253"] }
  , { unidadId := "art-254", categoria := .regla_determinista, resumen := "Prohibición absoluta a personas ajenas al SFN de captar recursos, intermediar habitualmente o realizar publicidad financiera sugestiva.", funcionesAsociadas := ["actividadNoFinancieraLicitaArt254"] }
  , { unidadId := "art-255", categoria := .regla_derrotable, resumen := "Catálogo de 22 prohibiciones al SFN y sujeción selectiva de entidades no financieras de crédito a los numerales 9, 11, 12, 14, 15, 16 y 18.", funcionesAsociadas := ["sujetoAProhibicionArt255"] }
  , { unidadId := "art-256", categoria := .regla_derrotable, resumen := "Prohibición a entidades privadas, influencia y administradores de tener ≥ 6 % directo o tenencia indirecta en empresas no financieras, salvo accionistas públicos.", funcionesAsociadas := ["tenenciaAccionesNoFinancierasPermitidaArt256"] }
  , { unidadId := "art-257", categoria := .regla_determinista, resumen := "Inhabilidad por 5 años desde el cumplimiento de condena por liquidación forzosa para cargos de elección popular, servicio público y SFN.", funcionesAsociadas := ["inhabilitadoPorSentenciaLiquidacionArt257"] }
  , { unidadId := "art-258", categoria := .regla_derrotable, resumen := "Inhabilidades para directorio y alta gerencia (mora > 60 días, remoción/castigo/condena en 5 años, SRI/IESS 60 días, parentesco) y tope del 40 % en subsidiarias.", funcionesAsociadas := ["elegibleDirectorioSFNArt258", "cumpleTopeDirectoresSubsidiariasArt258"] }
  , { unidadId := "art-259", categoria := .regla_determinista, resumen := "Prohibición de revelación de información bajo sigilo o reserva aplicable a servidores de JPRF, control, BCE y COSEDE.", funcionesAsociadas := ["servidorReguladorCumpleSigiloArt259"] }
  , { unidadId := "art-260", categoria := .definicion, resumen := "Clasificación tripartita de infracciones administrativas en muy graves, graves y leves.", funcionesAsociadas := [] }
  , { unidadId := "art-261", categoria := .regla_determinista, resumen := "Tipificación de infracciones muy graves incluyendo la reiteración de la misma infracción grave dentro del plazo de 1 año.", funcionesAsociadas := ["esInfraccionMuyGraveReiteradaArt261"] }
  , { unidadId := "art-262", categoria := .regla_determinista, resumen := "Tipificación de infracciones graves incluyendo la reiteración de la misma infracción leve dentro del plazo de 1 año.", funcionesAsociadas := ["esInfraccionGraveReiteradaArt262"] }
  , { unidadId := "art-263", categoria := .definicion, resumen := "Catálogo de infracciones leves (horarios sin autorización, omisión de información a socios, informes con errores).", funcionesAsociadas := [] }
  , { unidadId := "art-263-1", categoria := .regla_determinista, resumen := "Términos del procedimiento sancionador: 10 días notificación, 10 (+5) días prueba, 20 (+15) días procesamiento, 10 días resolución y 3 días notificación.", funcionesAsociadas := ["etapaSancionadoraEnTerminoArt263_1"] }
  , { unidadId := "art-264", categoria := .regla_determinista, resumen := "Escala de multas hasta 0,01 %, 0,005 % y 0,001 % de activos con pisos de 30 SBU o 1 SBU, y suspensión de administradores hasta 90 días.", funcionesAsociadas := ["sancionPecuniariaValidaArt264", "suspensionAdministradorValidaArt264"] }
  , { unidadId := "art-265", categoria := .regla_mixta, resumen := "Regla de concurso de infracciones administrativas prevaleciendo la más grave o, a igual gravedad, la de mayor cuantía pecuniaria.", funcionesAsociadas := ["seleccionarInfraccionConcursoArt265"] }
  , { unidadId := "art-266", categoria := .regla_determinista, resumen := "Independencia de sanciones civiles/penales y garantía de non bis in idem administrativo por el mismo organismo y causa.", funcionesAsociadas := ["cumpleNonBisInIdemArt266"] }
  , { unidadId := "art-267", categoria := .regla_determinista, resumen := "Ejecución de multas en firme vía débito en BCE o coactiva y depósito en Cuenta Única del Tesoro Nacional.", funcionesAsociadas := ["cobroMultaFirmeValidoArt267"] }
  , { unidadId := "art-268", categoria := .regla_determinista, resumen := "Subsistencia de la obligación incumplida con independencia de la sanción administrativa impuesta.", funcionesAsociadas := ["mantieneObligacionTrasSancionArt268"] }
  , { unidadId := "art-270", categoria := .definicion, resumen := "Causales de extinción de sanciones impuestas (cumplimiento, reclamo o recurso aceptado, sentencia judicial).", funcionesAsociadas := [] }
  , { unidadId := "art-271", categoria := .no_operativa, resumen := "Remisión competencial a autoridades nominadoras para sancionar infracciones al Art. 259 conforme LOSEP o Código del Trabajo.", funcionesAsociadas := [] }
  , { unidadId := "art-272", categoria := .regla_determinista, resumen := "Multa fija de 35 SBU por divulgación indebida de información sometida a sigilo o reserva.", funcionesAsociadas := ["multaDivulgacionSigiloArt272"] }
  , { unidadId := "art-273", categoria := .no_operativa, resumen := "Declaración de subsistencia de responsabilidad civil por perjuicios causados a usuarios o al Estado.", funcionesAsociadas := [] }
  , { unidadId := "art-274", categoria := .regla_determinista, resumen := "Obligación de denuncia a Fiscalía General del Estado (y notificación a UAF en lavado o terrorismo) ante delitos financieros conocidos en control.", funcionesAsociadas := ["obligacionDenunciaPenalControlArt274"] }
  , { unidadId := "art-275", categoria := .regla_determinista, resumen := "Sanción administrativa de 500 a 2.500 SBU y medidas de suspensión y cierre contra infractores de la prohibición del Art. 254.", funcionesAsociadas := ["sancionCaptacionIlegalValidaArt275"] }
  , { unidadId := "art-276", categoria := .regla_determinista, resumen := "Distribución sancionadora entre superintendencias y obligación de iniciar investigaciones en 30 días desde denuncia de la JPRF.", funcionesAsociadas := ["inicioInvestigacionDenunciaEnPlazoArt276"] }
  , { unidadId := "art-279", categoria := .no_operativa, resumen := "Cláusula competencial de sanción por transgresiones al Art. 255.", funcionesAsociadas := [] }
  , { unidadId := "art-281", categoria := .definicion, resumen := "Definición de supervisión preventiva aplicable a entidades de perfil de riesgo muy bajo o bajo.", funcionesAsociadas := [] }
  , { unidadId := "art-282", categoria := .definicion, resumen := "Definición de supervisión correctiva aplicable a entidades de perfil de riesgo medio.", funcionesAsociadas := [] }
  , { unidadId := "art-283", categoria := .regla_determinista, resumen := "Criterios objetivos de procedencia de supervisión intensiva (perfil alto/crítico, 2 trimestres de pérdidas o proyección de caída en 2 trimestres).", funcionesAsociadas := ["procedeSupervisionIntensivaArt283"] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Plazo máximo del programa de supervisión intensiva de 2 años en general y de 360 días improrrogables por deficiencia patrimonial.", funcionesAsociadas := ["plazoSupervisionIntensivaValidoArt284"] }
  , { unidadId := "art-285", categoria := .no_operativa, resumen := "Facultad de verificación in situ / extra situ y ajuste de programas de supervisión intensiva.", funcionesAsociadas := [] }
  , { unidadId := "art-286", categoria := .regla_determinista, resumen := "Terminación ordinaria por cumplimiento o anticipada por incumplimiento del programa de supervisión intensiva.", funcionesAsociadas := ["estadoTerminacionProgramaArt286"] }
  , { unidadId := "art-287", categoria := .regla_determinista, resumen := "Incumplimiento sustancial del programa intensivo como causal habilitante de fusión extraordinaria, exclusión/transferencia o liquidación forzosa.", funcionesAsociadas := ["habilitaMedidaExtremaPorIncumplimientoArt287"] }
  , { unidadId := "art-288", categoria := .regla_determinista, resumen := "Plazos legales de reserva de información supervisora: 25 años para supervisión intensiva y 15 años para preventiva/correctiva.", funcionesAsociadas := ["plazoReservaSupervisionAniosArt288"] }
  , { unidadId := "art-289", categoria := .no_operativa, resumen := "Catálogo facultativo de 13 medidas prudenciales durante la aprobación y ejecución de supervisión intensiva.", funcionesAsociadas := [] }
  , { unidadId := "art-290", categoria := .no_operativa, resumen := "Atribución de supervisión consolidada y transfronteriza de grupos financieros y cooperación internacional.", funcionesAsociadas := [] }
  , { unidadId := "art-291", categoria := .definicion, resumen := "Definición de entidad financiera inviable como aquella incursa en causales de liquidación forzosa.", funcionesAsociadas := [] }
  , { unidadId := "art-292", categoria := .regla_determinista, resumen := "Suspensión de operaciones, exclusión y transferencia de activos/pasivos y designación de administrador temporal previos a liquidación forzosa.", funcionesAsociadas := ["procedeSuspensionYExclusionArt292"] }
  , { unidadId := "art-293", categoria := .regla_derrotable, resumen := "Operaciones indispensables exceptuables de la suspensión (conservación de activos, cobro de créditos y remuneraciones).", funcionesAsociadas := ["operacionExceptuadaSuspensionArt293"] }
  , { unidadId := "art-294", categoria := .regla_determinista, resumen := "Efectos ipso jure de la resolución de suspensión: pérdida de derechos societarios, cese de administradores y prohibición de enajenación.", funcionesAsociadas := ["efectosResolucionSuspensionArt294"] }
  , { unidadId := "art-295", categoria := .no_operativa, resumen := "Asunción de representación legal y precaución patrimonial por el administrador temporal.", funcionesAsociadas := [] }
  , { unidadId := "art-296", categoria := .regla_determinista, resumen := "Implementación de exclusión y transferencia en plazo de 15 días con reserva obligatoria para redescuento e inversión doméstica.", funcionesAsociadas := ["exclusionTransferenciaEnPlazoArt296"] }
  , { unidadId := "art-297", categoria := .regla_determinista, resumen := "Prohibición de iniciar o proseguir acciones o medidas cautelares sobre activos de entidad suspendida e inmunidad de adquirentes.", funcionesAsociadas := ["procedeAccionOMedidaSobreActivosSuspendidosArt297"] }
  , { unidadId := "art-298", categoria := .regla_determinista, resumen := "Procedencia de liquidación forzosa de remanentes o de totalidad tras el cierre del proceso de exclusión y transferencia.", funcionesAsociadas := ["destinoLiquidacionTrasExclusionArt298"] }
  , { unidadId := "art-299", categoria := .definicion, resumen := "Clasificación de las modalidades de liquidación en voluntaria y forzosa.", funcionesAsociadas := [] }
  , { unidadId := "art-300", categoria := .regla_determinista, resumen := "Transferencia de activos en liquidación mediante escritura pública con tradición de pleno derecho salvo bienes raíces.", funcionesAsociadas := ["tradicionActivosLiquidacionValidaArt300"] }
  , { unidadId := "art-301", categoria := .regla_derrotable, resumen := "Causales de liquidación voluntaria diferenciadas por sector y condicionadas a ausencia de causal forzosa.", funcionesAsociadas := ["procedeCausalLiquidacionVoluntariaArt301"] }
  , { unidadId := "art-302", categoria := .regla_determinista, resumen := "Aprobación o negativa de liquidación voluntaria según ausencia de causal forzosa, suficiencia de recursos e impacto sistémico.", funcionesAsociadas := ["aprobacionLiquidacionVoluntariaValidaArt302"] }
  , { unidadId := "art-303", categoria := .regla_mixta, resumen := "Causales de liquidación forzosa (pérdida ≥ 50 % capital, solvencia < 50 %, mora 2 meses, impago 72 h SFPS rural, abandono 30 días) y plan en 20 días por riesgo sistémico.", funcionesAsociadas := ["configuraCausalLiquidacionForzosaArt303", "planRiesgoSistemicoEnTerminoArt303"] }
  , { unidadId := "art-304", categoria := .regla_determinista, resumen := "Emisión directa de resolución de liquidación forzosa cuando no sea factible exclusión y transferencia.", funcionesAsociadas := ["procedeLiquidacionForzosaDirectaArt304"] }
  , { unidadId := "art-305", categoria := .regla_determinista, resumen := "Presunción legal de dolo de administradores, funcionarios o empleados ante liquidación forzosa en actos tipificados en el COIP.", funcionesAsociadas := ["aplicaPresuncionDoloLiquidacionArt305"] }
  , { unidadId := "art-306", categoria := .regla_determinista, resumen := "Obligación inmediata del organismo de control de denunciar ante Fiscalía en suspensión o liquidación forzosa.", funcionesAsociadas := ["debeDenunciarLiquidacionFiscaliaArt306"] }
  , { unidadId := "art-307", categoria := .regla_determinista, resumen := "Requisitos de la resolución de liquidación y plazo máximo de 3 años prorrogable por 2 años.", funcionesAsociadas := ["plazoLiquidacionValidoArt307"] }
  , { unidadId := "art-308", categoria := .regla_determinista, resumen := "Vigencia de la resolución de liquidación desde la fecha de su expedición sin perjuicio de publicación.", funcionesAsociadas := ["resolucionLiquidacionVigenteArt308"] }
  , { unidadId := "art-309", categoria := .regla_determinista, resumen := "Publicación obligatoria de la resolución de liquidación por una sola vez en periódico local y Registro Oficial.", funcionesAsociadas := ["cumplePublicacionLiquidacionArt309"] }
  , { unidadId := "art-310", categoria := .regla_derrotable, resumen := "Impugnación sin efecto suspensivo del acto de liquidación y validez de actos del liquidador salvo dolo judicialmente comprobado.", funcionesAsociadas := ["actoLiquidadorValidoYNoSuspensivoArt310"] }
  , { unidadId := "art-311", categoria := .regla_derrotable, resumen := "Acopio obligatorio de recursos en liquidación salvo restricción por medida judicial previa a la suspensión.", funcionesAsociadas := ["recursoAcopiableEnLiquidacionArt311"] }
  , { unidadId := "art-312", categoria := .regla_determinista, resumen := "Fideicomiso de remanentes (CFN/COFINPS) por hasta 2 años y prohibición al liquidador y parientes (4to/2do) de adquirir bienes de la entidad.", funcionesAsociadas := ["plazoFideicomisoRemanentesValidoArt312", "adquisicionBienesLiquidadorPermitidaArt312"] }
  , { unidadId := "art-313", categoria := .regla_derrotable, resumen := "Suspensión de juicios y ejecuciones durante suspensión o liquidación forzosa, excepto hipotecas a favor de terceros hasta 200 SBU por persona.", funcionesAsociadas := ["excepcionHipotecaEnLiquidacionArt313"] }
  , { unidadId := "art-314", categoria := .regla_derrotable, resumen := "Cese de devengamiento de intereses en pasivos frente a terceros desde liquidación forzosa y vencimiento anticipado de créditos vinculados.", funcionesAsociadas := ["devengaInteresOMantienePlazoLiquidacionArt314"] }
  , { unidadId := "art-315", categoria := .regla_determinista, resumen := "Orden estricto de prelación de pagos en 11 categorías durante liquidación forzosa y plazo de 3 meses para reclamo en el orden 11.", funcionesAsociadas := ["ordenPrelacionLiquidacionArt315", "reclamoSaldoOrden11EnPlazoArt315"] }
  ]

-- ============================================================================
-- 5. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_comf_b3_castigo_liquidacion_no_releva_moroso_art207 :
    ∀ (enLiq : Bool) (monto : DolaresUSD),
      (castigoLiberaCobroLiquidacionArt207 enLiq monto).2 = false := by
  intro enLiq monto
  rfl

theorem thm_comf_b3_biess_excluido_condonacion_intereses_art207_2 :
    ∀ (esPub enReest cumpleDec : Bool),
      elegibleCondonacionInteresesMoraArt207_2 esPub true enReest cumpleDec = false := by
  intro esPub enReest cumpleDec
  cases esPub <;> rfl

theorem thm_comf_b3_titulos_estado_bce_exentos_limites_art210 :
    ∀ (m pt gp ps gs : DolaresUSD),
      cumpleLimiteCreditoSujetoArt210 true m pt gp ps gs = true := by
  intro m pt gp ps gs
  rfl

theorem thm_comf_b3_auditoria_sin_reserva_para_fiscalia_contraloria_jprf_art235 :
    ∀ (a : Anios),
      informeAuditoriaEsReservadoArt235 a true = false := by
  intro a
  rfl

theorem thm_comf_b3_accionista_publico_exceptuado_prohibicion_no_financiera_art256 :
    ∀ (e : Bool) (bps : PuntosBase) (ind : Bool),
      tenenciaAccionesNoFinancierasPermitidaArt256 true e bps ind = true := by
  intro e bps ind
  rfl

theorem thm_comf_b3_supervision_intensiva_mayor_reserva_que_preventiva_art288 :
    (plazoReservaSupervisionAniosArt288 true).valor >
    (plazoReservaSupervisionAniosArt288 false).valor := by
  decide

theorem thm_comf_b3_non_bis_in_idem_mismo_organismo_y_causa_art266 :
    cumpleNonBisInIdemArt266 true true true = false ∧
    (∀ (sameCause : Bool), cumpleNonBisInIdemArt266 false sameCause true = true) := by
  constructor
  · rfl
  · intro sameCause
    rfl

theorem thm_comf_b3_prelacion_cosede_antes_laboral_y_tributos_art315 :
    ordenPrelacionLiquidacionArt315 .depositosAseguradosCOSEDE <
    ordenPrelacionLiquidacionArt315 .haberesLaboralesEIESS ∧
    ordenPrelacionLiquidacionArt315 .haberesLaboralesEIESS <
    ordenPrelacionLiquidacionArt315 .tributosFiscales := by
  decide

-- ============================================================================
-- 6. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    cumpleProvisionesObligatoriasArt206 .publico true true true true = true ∧
    cumpleProvisionesObligatoriasArt206 .popularSolidarioSeg1 true true false true = false ∧
    cumpleProvisionesObligatoriasArt206 .popularSolidarioOtro false false false false = true ∧
    procedeCastigoContableArt207 false ⟨2⟩ ⟨10000⟩ ⟨1000⟩ = true ∧
    procedeCastigoContableArt207 false ⟨3⟩ ⟨10000⟩ ⟨1000⟩ = true ∧
    procedeCastigoContableArt207 false ⟨4⟩ ⟨10000⟩ ⟨1000⟩ = false ∧
    procedeCastigoContableArt207 false ⟨3⟩ ⟨9999⟩ ⟨1000⟩ = false ∧
    procedeCastigoContableArt207 true ⟨10⟩ ⟨10000⟩ ⟨49⟩ = true ∧
    procedeCastigoContableArt207 true ⟨10⟩ ⟨10000⟩ ⟨50⟩ = true ∧
    procedeCastigoContableArt207 true ⟨10⟩ ⟨10000⟩ ⟨51⟩ = false ∧
    castigoLiberaCobroLiquidacionArt207 true ⟨50⟩ = (true, false) ∧
    castigoLiberaCobroLiquidacionArt207 true ⟨51⟩ = (false, false) ∧
    elegibleCondonacionPublicaArt207_1 true .catC ⟨5000⟩ true = false ∧
    elegibleCondonacionPublicaArt207_1 true .catD ⟨9999⟩ true = true ∧
    elegibleCondonacionPublicaArt207_1 true .catD ⟨10000⟩ true = true ∧
    elegibleCondonacionPublicaArt207_1 true .catD ⟨10001⟩ true = false ∧
    elegibleCondonacionInteresesMoraArt207_2 true false true true = true ∧
    elegibleCondonacionInteresesMoraArt207_2 true true true true = false := by
  decide

example :
    cumpleLimiteCreditoSujetoArt210 false ⟨1000⟩ ⟨10000⟩ ⟨0⟩ ⟨1000000⟩ ⟨0⟩ = true ∧
    cumpleLimiteCreditoSujetoArt210 false ⟨1001⟩ ⟨10000⟩ ⟨0⟩ ⟨1000000⟩ ⟨0⟩ = false ∧
    cumpleLimiteCreditoSujetoArt210 false ⟨2000⟩ ⟨10000⟩ ⟨1000⟩ ⟨1000000⟩ ⟨0⟩ = true ∧
    cumpleLimiteCreditoSujetoArt210 false ⟨2001⟩ ⟨10000⟩ ⟨1001⟩ ⟨1000000⟩ ⟨0⟩ = false ∧
    cumpleLimiteCreditoSujetoArt210 false ⟨2000⟩ ⟨10000⟩ ⟨999⟩ ⟨1000000⟩ ⟨0⟩ = false ∧
    cumpleLimiteCreditoSujetoArt210 false ⟨20000⟩ ⟨1000000⟩ ⟨0⟩ ⟨10000⟩ ⟨0⟩ = true ∧
    cumpleLimiteCreditoSujetoArt210 false ⟨20001⟩ ⟨1000000⟩ ⟨0⟩ ⟨10000⟩ ⟨0⟩ = false ∧
    cumpleLimiteCreditoSujetoArt210 false ⟨30000⟩ ⟨1000000⟩ ⟨0⟩ ⟨10000⟩ ⟨12000⟩ = true ∧
    cumpleLimiteCreditoSujetoArt210 false ⟨30000⟩ ⟨1000000⟩ ⟨0⟩ ⟨10000⟩ ⟨11999⟩ = false ∧
    operaExcepcionLimiteCreditoArt211 .exportacionPostEmbarqueCartaIrrevocable true = true ∧
    operaExcepcionLimiteCreditoArt211 .ninguna true = false ∧
    basePatrimonioLimiteGrupoArt212 true ⟨500⟩ ⟨900⟩ = ⟨900⟩ ∧
    basePatrimonioLimiteGrupoArt212 false ⟨500⟩ ⟨900⟩ = ⟨500⟩ ∧
    presumeUnSoloSujetoArt213 ⟨1999⟩ false false = false ∧
    presumeUnSoloSujetoArt213 ⟨2000⟩ false false = true ∧
    presumeUnSoloSujetoArt213 ⟨2001⟩ false false = true ∧
    operacionCreditoGarantizadaArt214 true true false false = true ∧
    operacionCreditoGarantizadaArt214 true false true true = true ∧
    operacionCreditoGarantizadaArt214 true false true false = false := by
  decide

example :
    operacionConVinculadoPermitidaArt215 true false false false = true ∧
    operacionConVinculadoPermitidaArt215 false false true true = true ∧
    operacionConVinculadoPermitidaArt215 false false true false = false ∧
    creditoEmpleadoDentroCupoArt215 false true 24 = true ∧
    creditoEmpleadoDentroCupoArt215 false true 25 = true ∧
    creditoEmpleadoDentroCupoArt215 false true 26 = false ∧
    creditoEmpleadoDentroCupoArt215 true true 10 = false ∧
    esPersonaVinculadaArt216 false ⟨99⟩ ⟨300⟩ ⟨299⟩ ⟨1200⟩ false false = false ∧
    esPersonaVinculadaArt216 false ⟨100⟩ ⟨300⟩ ⟨299⟩ ⟨1200⟩ false false = true ∧
    esPersonaVinculadaArt216 false ⟨0⟩ ⟨301⟩ ⟨299⟩ ⟨1200⟩ false false = true ∧
    esPersonaVinculadaArt216 false ⟨0⟩ ⟨300⟩ ⟨300⟩ ⟨1200⟩ false false = true ∧
    esPersonaVinculadaArt216 false ⟨0⟩ ⟨300⟩ ⟨299⟩ ⟨1201⟩ false false = true ∧
    esPersonaVinculadaArt216 true ⟨500⟩ ⟨300⟩ ⟨299⟩ ⟨2000⟩ true false = false ∧
    esPersonaVinculadaArt216 true ⟨500⟩ ⟨301⟩ ⟨299⟩ ⟨2000⟩ true false = true ∧
    esPersonaVinculadaArt216 true ⟨500⟩ ⟨300⟩ ⟨300⟩ ⟨2000⟩ true false = true ∧
    esVinculadaPorPresuncionArt217 true false false false false false = true ∧
    esVinculadaPorPresuncionArt217 true true false false false false = false := by
  decide

example :
    estadosFinancierosAprobadosEnPlazoArt219 true true 0 15 = false ∧
    estadosFinancierosAprobadosEnPlazoArt219 true true 1 1 = true ∧
    estadosFinancierosAprobadosEnPlazoArt219 true true 2 28 = true ∧
    estadosFinancierosAprobadosEnPlazoArt219 true true 3 0 = false ∧
    estadosFinancierosAprobadosEnPlazoArt219 true true 3 1 = true ∧
    estadosFinancierosAprobadosEnPlazoArt219 true true 3 30 = true ∧
    estadosFinancierosAprobadosEnPlazoArt219 true true 3 31 = true ∧
    estadosFinancierosAprobadosEnPlazoArt219 true true 3 32 = false ∧
    estadosFinancierosAprobadosEnPlazoArt219 true true 4 1 = false ∧
    cumpleAccesoYEntregaContableArt220 true true true = true ∧
    cumpleAccesoYEntregaContableArt220 true true false = false ∧
    cumplePublicacionAnualEstadosArt221 true true true true = true ∧
    cumplePublicacionAnualEstadosArt221 true true true false = false ∧
    debeDenunciarFalsedadEstadosArt223 true = true ∧
    debeDenunciarFalsedadEstadosArt223 false = false ∧
    cumpleConservacionArchivosArt225 ⟨9⟩ ⟨15⟩ = false ∧
    cumpleConservacionArchivosArt225 ⟨10⟩ ⟨14⟩ = false ∧
    cumpleConservacionArchivosArt225 ⟨10⟩ ⟨15⟩ = true ∧
    cumpleConservacionArchivosArt225 ⟨11⟩ ⟨16⟩ = true := by
  decide

example :
    cuentaConAuditoresCalificadosArt228 true true = true ∧
    cuentaConAuditoresCalificadosArt228 true false = false ∧
    designacionAuditorInternoValidaArt229 true true = true ∧
    designacionAuditorInternoValidaArt229 false true = false ∧
    contratacionYSustitucionAuditorExternoArt231 ⟨4⟩ true ⟨30⟩ true = true ∧
    contratacionYSustitucionAuditorExternoArt231 ⟨5⟩ true ⟨30⟩ true = true ∧
    contratacionYSustitucionAuditorExternoArt231 ⟨6⟩ true ⟨30⟩ true = false ∧
    contratacionYSustitucionAuditorExternoArt231 ⟨5⟩ true ⟨31⟩ true = false ∧
    auditorExternoElegibleYExclusivoArt233 ⟨0⟩ ⟨1⟩ false true = false ∧
    auditorExternoElegibleYExclusivoArt233 ⟨1⟩ ⟨0⟩ false true = false ∧
    auditorExternoElegibleYExclusivoArt233 ⟨1⟩ ⟨1⟩ false true = true ∧
    auditorExternoElegibleYExclusivoArt233 ⟨2⟩ ⟨2⟩ true false = false ∧
    informeAuditoriaEsReservadoArt235 ⟨9⟩ false = true ∧
    informeAuditoriaEsReservadoArt235 ⟨10⟩ false = false ∧
    informeAuditoriaEsReservadoArt235 ⟨11⟩ false = false ∧
    informeAuditoriaEsReservadoArt235 ⟨1⟩ true = false ∧
    cumpleCalificacionRiesgoArt237 .privado true true ⟨2⟩ = true ∧
    cumpleCalificacionRiesgoArt237 .privado true true ⟨3⟩ = true ∧
    cumpleCalificacionRiesgoArt237 .privado true true ⟨4⟩ = false ∧
    cumpleCalificacionRiesgoArt237 .popularSolidarioOtro true true ⟨12⟩ = true := by
  decide

example :
    alcanceResponsabilidadPatrimonialArt238 .socioSinInfluencia ⟨100⟩ ⟨5000⟩ = ⟨100⟩ ∧
    alcanceResponsabilidadPatrimonialArt238 .administradorCulpaLevisima ⟨100⟩ ⟨5000⟩ = ⟨5000⟩ ∧
    cumpleIndicadoresPermanentesArt239 true true true = true ∧
    cumpleIndicadoresPermanentesArt239 true false true = false ∧
    cumpleEncajeOReservaSEDPEArt240 .sedpe false true = true ∧
    cumpleEncajeOReservaSEDPEArt240 .privado false true = false ∧
    entregaInformacionControlValidaArt242 true false false = true ∧
    entregaInformacionControlValidaArt242 false true true = true ∧
    entregaInformacionControlValidaArt242 false true false = false ∧
    tieneControlPrevencionLavadoArt244 true = true ∧
    tieneControlPrevencionLavadoArt244 false = false ∧
    cumpleInformacionSociosYPublicoArt245 true true true true = true ∧
    cumpleInformacionSociosYPublicoArt245 true true true false = false ∧
    cumpleInformacionUsuarioArt246 true false true = true ∧
    cumpleInformacionUsuarioArt246 true false false = false ∧
    cargoServicioFinancieroValidoArt247 true true true = true ∧
    cargoServicioFinancieroValidoArt247 true false true = false ∧
    cargoServicioNoFinancieroValidoArt248 true true = true ∧
    cargoServicioNoFinancieroValidoArt248 false true = false ∧
    asumeEntidadCargoOFraudeArt249 true false = true ∧
    asumeEntidadCargoOFraudeArt249 false false = false := by
  decide

example :
    exigenciaSeguroCreditoValidaArt250 true true false false = true ∧
    exigenciaSeguroCreditoValidaArt250 true true false true = false ∧
    puedeAsumirSeguroMicrocreditoArt250_1 true true true ⟨9999⟩ = true ∧
    puedeAsumirSeguroMicrocreditoArt250_1 true true true ⟨10000⟩ = true ∧
    puedeAsumirSeguroMicrocreditoArt250_1 true true true ⟨10001⟩ = false ∧
    servicioAtencionClienteValidoArt251 true true = true ∧
    servicioAtencionClienteValidoArt251 false true = false ∧
    contratoAdhesionYTerminacionValidoArt252 true true true ⟨14⟩ false = false ∧
    contratoAdhesionYTerminacionValidoArt252 true true true ⟨15⟩ false = true ∧
    contratoAdhesionYTerminacionValidoArt252 true true true ⟨16⟩ false = true ∧
    publicidadFinancieraValidaArt253 true true = true ∧
    publicidadFinancieraValidaArt253 true false = false ∧
    actividadNoFinancieraLicitaArt254 false false false = true ∧
    actividadNoFinancieraLicitaArt254 true false false = false ∧
    sujetoAProhibicionArt255 true 0 = false ∧
    sujetoAProhibicionArt255 true 1 = true ∧
    sujetoAProhibicionArt255 true 22 = true ∧
    sujetoAProhibicionArt255 true 23 = false ∧
    sujetoAProhibicionArt255 false 8 = false ∧
    sujetoAProhibicionArt255 false 9 = true ∧
    sujetoAProhibicionArt255 false 10 = false ∧
    sujetoAProhibicionArt255 false 11 = true ∧
    sujetoAProhibicionArt255 false 12 = true ∧
    sujetoAProhibicionArt255 false 13 = false ∧
    sujetoAProhibicionArt255 false 14 = true ∧
    sujetoAProhibicionArt255 false 15 = true ∧
    sujetoAProhibicionArt255 false 16 = true ∧
    sujetoAProhibicionArt255 false 17 = false ∧
    sujetoAProhibicionArt255 false 18 = true ∧
    sujetoAProhibicionArt255 false 19 = false := by
  decide

example :
    tenenciaAccionesNoFinancierasPermitidaArt256 false true ⟨599⟩ false = true ∧
    tenenciaAccionesNoFinancierasPermitidaArt256 false true ⟨600⟩ false = false ∧
    tenenciaAccionesNoFinancierasPermitidaArt256 false true ⟨601⟩ false = false ∧
    inhabilitadoPorSentenciaLiquidacionArt257 true ⟨4⟩ = true ∧
    inhabilitadoPorSentenciaLiquidacionArt257 true ⟨5⟩ = false ∧
    inhabilitadoPorSentenciaLiquidacionArt257 true ⟨6⟩ = false ∧
    elegibleDirectorioSFNArt258 ⟨59⟩ ⟨5⟩ false ⟨5⟩ false false false false true = true ∧
    elegibleDirectorioSFNArt258 ⟨60⟩ ⟨5⟩ false ⟨5⟩ false false false false true = true ∧
    elegibleDirectorioSFNArt258 ⟨61⟩ ⟨5⟩ false ⟨5⟩ false false false false true = false ∧
    elegibleDirectorioSFNArt258 ⟨60⟩ ⟨4⟩ false ⟨5⟩ false false false false true = false ∧
    elegibleDirectorioSFNArt258 ⟨60⟩ ⟨5⟩ false ⟨4⟩ false false false false true = false ∧
    cumpleTopeDirectoresSubsidiariasArt258 4 10 = true ∧
    cumpleTopeDirectoresSubsidiariasArt258 4000 10000 = true ∧
    cumpleTopeDirectoresSubsidiariasArt258 4001 10000 = false ∧
    cumpleTopeDirectoresSubsidiariasArt258 1 0 = false ∧
    servidorReguladorCumpleSigiloArt259 false = true ∧
    servidorReguladorCumpleSigiloArt259 true = false := by
  decide

example :
    esInfraccionMuyGraveReiteradaArt261 true ⟨0⟩ = true ∧
    esInfraccionMuyGraveReiteradaArt261 true ⟨1⟩ = true ∧
    esInfraccionMuyGraveReiteradaArt261 true ⟨2⟩ = false ∧
    esInfraccionGraveReiteradaArt262 true ⟨0⟩ = true ∧
    esInfraccionGraveReiteradaArt262 true ⟨1⟩ = true ∧
    esInfraccionGraveReiteradaArt262 true ⟨2⟩ = false ∧
    etapaSancionadoraEnTerminoArt263_1 .notificacionInicio ⟨10⟩ false = true ∧
    etapaSancionadoraEnTerminoArt263_1 .notificacionInicio ⟨11⟩ false = false ∧
    etapaSancionadoraEnTerminoArt263_1 .presentacionPruebas ⟨10⟩ false = true ∧
    etapaSancionadoraEnTerminoArt263_1 .presentacionPruebas ⟨11⟩ false = false ∧
    etapaSancionadoraEnTerminoArt263_1 .presentacionPruebas ⟨15⟩ true = true ∧
    etapaSancionadoraEnTerminoArt263_1 .presentacionPruebas ⟨16⟩ true = false ∧
    etapaSancionadoraEnTerminoArt263_1 .procesamientoPruebas ⟨20⟩ false = true ∧
    etapaSancionadoraEnTerminoArt263_1 .procesamientoPruebas ⟨21⟩ false = false ∧
    etapaSancionadoraEnTerminoArt263_1 .procesamientoPruebas ⟨35⟩ true = true ∧
    etapaSancionadoraEnTerminoArt263_1 .procesamientoPruebas ⟨36⟩ true = false ∧
    etapaSancionadoraEnTerminoArt263_1 .dictamenResolucion ⟨10⟩ false = true ∧
    etapaSancionadoraEnTerminoArt263_1 .dictamenResolucion ⟨11⟩ false = false ∧
    etapaSancionadoraEnTerminoArt263_1 .notificacionResolucion ⟨3⟩ false = true ∧
    etapaSancionadoraEnTerminoArt263_1 .notificacionResolucion ⟨4⟩ false = false := by
  decide

example :
    sancionPecuniariaValidaArt264 .leve .popularSolidarioOtro ⟨1⟩ ⟨100000⟩ ⟨1⟩ = true ∧
    sancionPecuniariaValidaArt264 .leve .popularSolidarioOtro ⟨2⟩ ⟨100000⟩ ⟨1⟩ = false ∧
    sancionPecuniariaValidaArt264 .grave .popularSolidarioOtro ⟨5⟩ ⟨100000⟩ ⟨1⟩ = true ∧
    sancionPecuniariaValidaArt264 .grave .popularSolidarioOtro ⟨6⟩ ⟨100000⟩ ⟨1⟩ = false ∧
    sancionPecuniariaValidaArt264 .muyGrave .popularSolidarioOtro ⟨10⟩ ⟨100000⟩ ⟨1⟩ = true ∧
    sancionPecuniariaValidaArt264 .muyGrave .popularSolidarioOtro ⟨11⟩ ⟨100000⟩ ⟨1⟩ = false ∧
    sancionPecuniariaValidaArt264 .muyGrave .privado ⟨29⟩ ⟨1000000⟩ ⟨1⟩ = false ∧
    sancionPecuniariaValidaArt264 .muyGrave .privado ⟨30⟩ ⟨1000000⟩ ⟨1⟩ = true ∧
    sancionPecuniariaValidaArt264 .muyGrave .popularSolidarioOtro ⟨9⟩ ⟨1000000⟩ ⟨10⟩ = false ∧
    sancionPecuniariaValidaArt264 .muyGrave .popularSolidarioOtro ⟨10⟩ ⟨1000000⟩ ⟨10⟩ = true ∧
    suspensionAdministradorValidaArt264 ⟨89⟩ = true ∧
    suspensionAdministradorValidaArt264 ⟨90⟩ = true ∧
    suspensionAdministradorValidaArt264 ⟨91⟩ = false ∧
    seleccionarInfraccionConcursoArt265 .leve .grave ⟨100⟩ ⟨50⟩ = (.grave, ⟨50⟩) ∧
    seleccionarInfraccionConcursoArt265 .muyGrave .grave ⟨10⟩ ⟨500⟩ = (.muyGrave, ⟨10⟩) ∧
    seleccionarInfraccionConcursoArt265 .grave .grave ⟨200⟩ ⟨300⟩ = (.grave, ⟨300⟩) ∧
    cumpleNonBisInIdemArt266 true true true = false ∧
    cobroMultaFirmeValidoArt267 true true = true ∧
    cobroMultaFirmeValidoArt267 false true = false ∧
    mantieneObligacionTrasSancionArt268 true = true := by
  decide

example :
    multaDivulgacionSigiloArt272 true = ⟨35⟩ ∧
    multaDivulgacionSigiloArt272 false = ⟨0⟩ ∧
    obligacionDenunciaPenalControlArt274 true true true true = true ∧
    obligacionDenunciaPenalControlArt274 true true true false = false ∧
    sancionCaptacionIlegalValidaArt275 ⟨499⟩ = false ∧
    sancionCaptacionIlegalValidaArt275 ⟨500⟩ = true ∧
    sancionCaptacionIlegalValidaArt275 ⟨501⟩ = true ∧
    sancionCaptacionIlegalValidaArt275 ⟨2499⟩ = true ∧
    sancionCaptacionIlegalValidaArt275 ⟨2500⟩ = true ∧
    sancionCaptacionIlegalValidaArt275 ⟨2501⟩ = false ∧
    inicioInvestigacionDenunciaEnPlazoArt276 ⟨29⟩ = true ∧
    inicioInvestigacionDenunciaEnPlazoArt276 ⟨30⟩ = true ∧
    inicioInvestigacionDenunciaEnPlazoArt276 ⟨31⟩ = false ∧
    procedeSupervisionIntensivaArt283 .altoOCritico 0 0 = true ∧
    procedeSupervisionIntensivaArt283 .medio 1 0 = false ∧
    procedeSupervisionIntensivaArt283 .medio 2 0 = true ∧
    procedeSupervisionIntensivaArt283 .muyBajoOBajo 0 1 = true ∧
    procedeSupervisionIntensivaArt283 .muyBajoOBajo 0 2 = true ∧
    procedeSupervisionIntensivaArt283 .muyBajoOBajo 0 3 = false ∧
    plazoSupervisionIntensivaValidoArt284 false ⟨2⟩ ⟨0⟩ = true ∧
    plazoSupervisionIntensivaValidoArt284 false ⟨3⟩ ⟨0⟩ = false ∧
    plazoSupervisionIntensivaValidoArt284 true ⟨0⟩ ⟨359⟩ = true ∧
    plazoSupervisionIntensivaValidoArt284 true ⟨0⟩ ⟨360⟩ = true ∧
    plazoSupervisionIntensivaValidoArt284 true ⟨0⟩ ⟨361⟩ = false := by
  decide

example :
    estadoTerminacionProgramaArt286 true false = "normal_funcionamiento" ∧
    estadoTerminacionProgramaArt286 false true = "terminacion_anticipada" ∧
    habilitaMedidaExtremaPorIncumplimientoArt287 true = true ∧
    plazoReservaSupervisionAniosArt288 true = ⟨25⟩ ∧
    plazoReservaSupervisionAniosArt288 false = ⟨15⟩ ∧
    procedeSuspensionYExclusionArt292 true = true ∧
    operacionExceptuadaSuspensionArt293 true false false true = true ∧
    operacionExceptuadaSuspensionArt293 true false false false = false ∧
    efectosResolucionSuspensionArt294 true = (true, true, true) ∧
    exclusionTransferenciaEnPlazoArt296 ⟨14⟩ true true = true ∧
    exclusionTransferenciaEnPlazoArt296 ⟨15⟩ true true = true ∧
    exclusionTransferenciaEnPlazoArt296 ⟨16⟩ true true = false ∧
    procedeAccionOMedidaSobreActivosSuspendidosArt297 true = false ∧
    destinoLiquidacionTrasExclusionArt298 true = "liquidacion_remanentes" ∧
    destinoLiquidacionTrasExclusionArt298 false = "liquidacion_total" ∧
    tradicionActivosLiquidacionValidaArt300 true true false = false ∧
    tradicionActivosLiquidacionValidaArt300 true false false = true := by
  decide

example :
    procedeCausalLiquidacionVoluntariaArt301 .acuerdoSociosOAccionistas .privado false = true ∧
    procedeCausalLiquidacionVoluntariaArt301 .acuerdoSociosOAccionistas .publico false = false ∧
    procedeCausalLiquidacionVoluntariaArt301 .interesPublicoPresidencial .publico false = true ∧
    procedeCausalLiquidacionVoluntariaArt301 .fusion .privado true = false ∧
    aprobacionLiquidacionVoluntariaValidaArt302 false true false = true ∧
    aprobacionLiquidacionVoluntariaValidaArt302 true true false = false ∧
    configuraCausalLiquidacionForzosaArt303 .privado ⟨4999⟩ ⟨5000⟩ ⟨0⟩ ⟨1⟩ ⟨30⟩ = false ∧
    configuraCausalLiquidacionForzosaArt303 .privado ⟨5000⟩ ⟨5000⟩ ⟨0⟩ ⟨1⟩ ⟨30⟩ = true ∧
    configuraCausalLiquidacionForzosaArt303 .privado ⟨4999⟩ ⟨4999⟩ ⟨0⟩ ⟨1⟩ ⟨30⟩ = true ∧
    configuraCausalLiquidacionForzosaArt303 .privado ⟨4999⟩ ⟨5000⟩ ⟨0⟩ ⟨2⟩ ⟨30⟩ = true ∧
    configuraCausalLiquidacionForzosaArt303 .privado ⟨4999⟩ ⟨5000⟩ ⟨0⟩ ⟨1⟩ ⟨31⟩ = true ∧
    configuraCausalLiquidacionForzosaArt303 .popularSolidarioOtro ⟨4999⟩ ⟨5000⟩ ⟨72⟩ ⟨1⟩ ⟨30⟩ = false ∧
    configuraCausalLiquidacionForzosaArt303 .popularSolidarioOtro ⟨4999⟩ ⟨5000⟩ ⟨73⟩ ⟨1⟩ ⟨30⟩ = true ∧
    planRiesgoSistemicoEnTerminoArt303 ⟨19⟩ = true ∧
    planRiesgoSistemicoEnTerminoArt303 ⟨20⟩ = true ∧
    planRiesgoSistemicoEnTerminoArt303 ⟨21⟩ = false := by
  decide

example :
    procedeLiquidacionForzosaDirectaArt304 true false = true ∧
    aplicaPresuncionDoloLiquidacionArt305 true true = true ∧
    debeDenunciarLiquidacionFiscaliaArt306 true = true ∧
    plazoLiquidacionValidoArt307 ⟨3⟩ ⟨0⟩ false = true ∧
    plazoLiquidacionValidoArt307 ⟨4⟩ ⟨0⟩ false = false ∧
    plazoLiquidacionValidoArt307 ⟨3⟩ ⟨2⟩ true = true ∧
    plazoLiquidacionValidoArt307 ⟨3⟩ ⟨3⟩ true = false ∧
    resolucionLiquidacionVigenteArt308 true = true ∧
    cumplePublicacionLiquidacionArt309 true true = true ∧
    actoLiquidadorValidoYNoSuspensivoArt310 false = true ∧
    recursoAcopiableEnLiquidacionArt311 false = true ∧
    plazoFideicomisoRemanentesValidoArt312 ⟨2⟩ = true ∧
    plazoFideicomisoRemanentesValidoArt312 ⟨3⟩ = false ∧
    adquisicionBienesLiquidadorPermitidaArt312 true = false ∧
    excepcionHipotecaEnLiquidacionArt313 true ⟨199⟩ = true ∧
    excepcionHipotecaEnLiquidacionArt313 true ⟨200⟩ = true ∧
    excepcionHipotecaEnLiquidacionArt313 true ⟨201⟩ = false ∧
    devengaInteresOMantienePlazoLiquidacionArt314 true true = (false, false) ∧
    ordenPrelacionLiquidacionArt315 .depositosAseguradosCOSEDE = 1 ∧
    ordenPrelacionLiquidacionArt315 .haberesLaboralesEIESS = 2 ∧
    ordenPrelacionLiquidacionArt315 .excesoDepositosAtencionPrioritaria = 3 ∧
    ordenPrelacionLiquidacionArt315 .excesoDepositosProrrata = 4 ∧
    ordenPrelacionLiquidacionArt315 .redescuentoEInversionDomestica = 5 ∧
    ordenPrelacionLiquidacionArt315 .tributosFiscales = 6 ∧
    ordenPrelacionLiquidacionArt315 .contribucionYCostosCOSEDE = 7 ∧
    ordenPrelacionLiquidacionArt315 .restoPasivosNoVinculados = 8 ∧
    ordenPrelacionLiquidacionArt315 .costasJudicialesComunes = 9 ∧
    ordenPrelacionLiquidacionArt315 .proveedoresHastaTopeCOSEDE = 10 ∧
    ordenPrelacionLiquidacionArt315 .otrosPasivosCodigoCivil = 11 ∧
    reclamoSaldoOrden11EnPlazoArt315 ⟨2⟩ = true ∧
    reclamoSaldoOrden11EnPlazoArt315 ⟨3⟩ = true ∧
    reclamoSaldoOrden11EnPlazoArt315 ⟨4⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.COMF.Bloque03
