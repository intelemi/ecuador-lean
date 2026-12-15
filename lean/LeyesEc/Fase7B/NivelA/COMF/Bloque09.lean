import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COMF.Bloque09

Formalización granular en Lean 4.36.0 puro (sin Mathlib) del
**Código Orgánico Monetario y Financiero (COMF)**, Bloque 09
(Disposiciones Transitorias Quinta a Décima Sexta del Libro II — Ley de Mercado de Valores;
y Arts. 1 a Disposición Final Única asignados del Libro III — Ley General de Seguros;
`103` unidades normativas).

- Norma: `codigo-organico-monetario-y-financiero`
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COMF.Bloque09

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-monetario-y-financiero"
def codigoPadre : String := "COMF"
def bloqueId : String := "Bloque09"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-quinta", "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-sexta", "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-octava"
  , "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima", "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-primera", "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-segunda"
  , "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-tercera", "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-cuarta", "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-quinta"
  , "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-sexta", "libro-iii-ley-general-de-seguros-codific--art-1", "libro-iii-ley-general-de-seguros-codific--art-2"
  , "libro-iii-ley-general-de-seguros-codific--art-4", "libro-iii-ley-general-de-seguros-codific--art-5", "libro-iii-ley-general-de-seguros-codific--art-6"
  , "libro-iii-ley-general-de-seguros-codific--art-7", "libro-iii-ley-general-de-seguros-codific--art-8", "art-8-1"
  , "art-8-2", "art-8-3", "art-8-4"
  , "art-8-5", "art-8-6", "art-8-7"
  , "art-8-8", "libro-iii-ley-general-de-seguros-codific--art-9", "libro-iii-ley-general-de-seguros-codific--art-10"
  , "libro-iii-ley-general-de-seguros-codific--art-11", "libro-iii-ley-general-de-seguros-codific--art-12", "libro-iii-ley-general-de-seguros-codific--art-13"
  , "libro-iii-ley-general-de-seguros-codific--art-14", "art-14-innum-1", "libro-iii-ley-general-de-seguros-codific--art-15"
  , "libro-iii-ley-general-de-seguros-codific--art-16", "libro-iii-ley-general-de-seguros-codific--art-17", "libro-iii-ley-general-de-seguros-codific--art-18"
  , "libro-iii-ley-general-de-seguros-codific--art-19", "libro-iii-ley-general-de-seguros-codific--art-20", "libro-iii-ley-general-de-seguros-codific--art-21"
  , "libro-iii-ley-general-de-seguros-codific--art-22", "libro-iii-ley-general-de-seguros-codific--art-23", "libro-iii-ley-general-de-seguros-codific--art-25"
  , "libro-iii-ley-general-de-seguros-codific--art-26", "libro-iii-ley-general-de-seguros-codific--art-27", "art-27-innum-1"
  , "libro-iii-ley-general-de-seguros-codific--art-28", "libro-iii-ley-general-de-seguros-codific--art-29", "libro-iii-ley-general-de-seguros-codific--art-30"
  , "libro-iii-ley-general-de-seguros-codific--art-31", "art-31-innum-1", "libro-iii-ley-general-de-seguros-codific--art-32"
  , "libro-iii-ley-general-de-seguros-codific--art-33", "art-33-innum-1", "libro-iii-ley-general-de-seguros-codific--art-34"
  , "libro-iii-ley-general-de-seguros-codific--art-35", "libro-iii-ley-general-de-seguros-codific--art-36", "libro-iii-ley-general-de-seguros-codific--art-37"
  , "libro-iii-ley-general-de-seguros-codific--art-38", "libro-iii-ley-general-de-seguros-codific--art-39", "libro-iii-ley-general-de-seguros-codific--art-40"
  , "libro-iii-ley-general-de-seguros-codific--art-41", "libro-iii-ley-general-de-seguros-codific--art-42", "libro-iii-ley-general-de-seguros-codific--art-43"
  , "libro-iii-ley-general-de-seguros-codific--art-44", "libro-iii-ley-general-de-seguros-codific--art-45", "libro-iii-ley-general-de-seguros-codific--art-46"
  , "libro-iii-ley-general-de-seguros-codific--art-47", "libro-iii-ley-general-de-seguros-codific--art-48", "libro-iii-ley-general-de-seguros-codific--art-49"
  , "libro-iii-ley-general-de-seguros-codific--art-50", "libro-iii-ley-general-de-seguros-codific--art-51", "libro-iii-ley-general-de-seguros-codific--art-52"
  , "libro-iii-ley-general-de-seguros-codific--art-53", "art-53-innum-1", "libro-iii-ley-general-de-seguros-codific--art-54"
  , "libro-iii-ley-general-de-seguros-codific--art-55", "libro-iii-ley-general-de-seguros-codific--art-56", "libro-iii-ley-general-de-seguros-codific--art-57"
  , "libro-iii-ley-general-de-seguros-codific--art-58", "libro-iii-ley-general-de-seguros-codific--art-59", "libro-iii-ley-general-de-seguros-codific--art-60"
  , "libro-iii-ley-general-de-seguros-codific--art-61", "libro-iii-ley-general-de-seguros-codific--art-62", "libro-iii-ley-general-de-seguros-codific--art-63"
  , "libro-iii-ley-general-de-seguros-codific--art-64", "libro-iii-ley-general-de-seguros-codific--art-65", "art-65-innum-1"
  , "libro-iii-ley-general-de-seguros-codific--art-66", "libro-iii-ley-general-de-seguros-codific--art-67", "libro-iii-ley-general-de-seguros-codific--art-68"
  , "libro-iii-ley-general-de-seguros-codific--art-69", "libro-iii-ley-general-de-seguros-codific--art-70", "libro-iii-ley-general-de-seguros-codific--art-71"
  , "libro-iii-ley-general-de-seguros-codific--art-72", "libro-iii-ley-general-de-seguros-codific--art-73", "libro-iii-ley-general-de-seguros-codific--art-74"
  , "libro-iii-ley-general-de-seguros-codific--art-75", "libro-iii-ley-general-de-seguros-codific--art-79", "libro-iii-ley-general-de-seguros-codific--disposicion-transitoria-primera"
  , "libro-iii-ley-general-de-seguros-codific--disposicion-transitoria-segunda", "libro-iii-ley-general-de-seguros-codific--disposicion-transitoria-tercera", "libro-iii-ley-general-de-seguros-codific--disposicion-transitoria-cuarta"
  , "libro-iii-ley-general-de-seguros-codific--disposicion-final-unica"
  ]

-- ============================================================================
-- 1. Constantes de dominio jurídico (plazos, porcentajes, montos, SBU, umbrales)
-- ============================================================================

def plazoAutorizacionBolsaDiasL2DT5 : Dias := ⟨90⟩
def plazoAdecuacionArt177Num4DiasL2DT11 : Dias := ⟨180⟩
def plazoReglamentoSimplificadoDiasL2DT13 : Dias := ⟨30⟩
def plazoOperativizacionSimplificadaMesesL2DT14 : Meses := ⟨6⟩
def plazoAdecuacionPortalWebDiasL2DT15 : Dias := ⟨30⟩
def vigenciaBeneficiosTributariosAniosL2DT16 : Anios := ⟨5⟩
def deduccionAdicionalFacturasBpsL2DT16 : PuntosBase := ⟨50⟩
def deduccionAdicionalEmisionBpsL2DT16 : PuntosBase := ⟨5000⟩
def topeDeduccionEmisionFraccionesL2DT16 : Nat := 5

def plazoAdmisionConstitucionDiasArt10 : Dias := ⟨60⟩
def plazoAprobacionConstitucionDiasArt10 : Dias := ⟨60⟩
def plazoInicioOperacionesMesesArt12 : Meses := ⟨6⟩
def capitalMinimoSegurosUSDArt14 : DolaresUSD := ⟨8000000⟩
def capitalMinimoReasegurosUSDArt14 : DolaresUSD := ⟨13000000⟩
def fondoReservaMinBpsArt15 : PuntosBase := ⟨5000⟩
def aporteAnualReservaMinBpsArt15 : PuntosBase := ⟨1000⟩
def vocalesMinDirectorioArt16 : Nat := 5
def vocalesMaxDirectorioArt16 : Nat := 15
def plazoComunicacionDesignacionDiasArt17 : Dias := ⟨8⟩
def moraInhabilitanteDiasArt17 : Dias := ⟨60⟩
def ventanaCastigoAniosArt17 : Anios := ⟨5⟩

def mesesPrimasTransporteMaritimoArt21 : Meses := ⟨2⟩
def mesesPrimasTransporteAereoTerrestreArt21 : Meses := ⟨1⟩
def plazoAnticipacionMetodoReservaDiasArt21 : Dias := ⟨120⟩
def porcentajeMinInversionCapitalReservaBpsArt23 : PuntosBase := ⟨6000⟩
def topeInversionSistemaFinancieroBpsArt23 : PuntosBase := ⟨1000⟩
def plazoRemisionPolizaDiasArt25 : Dias := ⟨30⟩
def plazoConservacionContableAniosArt29 : Anios := ⟨6⟩
def plazoConservacionPolizasAniosArt29 : Anios := ⟨3⟩
def plazoConservacionPolizaMaritimaAniosArt29 : Anios := ⟨6⟩
def plazoPublicacionEstadosMesesArt29 : Meses := ⟨2⟩
def plazoRemisionActaDirectorioDiasArt30 : Dias := ⟨8⟩
def periodicidadBoletinTrimestralMesesArt31 : Meses := ⟨3⟩

def multaMinEntidadSBUArt40 : SBU := ⟨30⟩
def multaMaxVentasBpsArt40 : PuntosBase := ⟨500⟩
def multaMinEmpleadoSBUArt40 : SBU := ⟨3⟩
def maxSancionesAdminMismaCausaArt40 : Nat := 1

def plazoPagoOObjecionSiniestroDiasArt42 : Dias := ⟨30⟩
def plazoResolucionReclamoSCVSDiasArt42 : Dias := ⟨30⟩
def plazoPagoOrdenadoSCVSDiasArt42 : Dias := ⟨10⟩
def plazoPagoPolizaLOSNCPDiasArt42 : Dias := ⟨10⟩
def plazoInscripcionIncumplidosDiasArt44 : Dias := ⟨15⟩

def avisosPrensaCesionArt49 : Nat := 3
def intervaloAvisosCesionDiasArt49 : Dias := ⟨3⟩
def plazoResponsabilidadSubsidiariaAniosArt50 : Anios := ⟨2⟩
def plazoNotificacionCesionParcialDiasArt51 : Dias := ⟨8⟩
def plazoComunicarMedidasDiasHabilesArt53 : Dias := ⟨5⟩
def plazoRegularizarCapitalDiasArt53 : Dias := ⟨90⟩
def umbralDeficitLeveBpsArt53 : PuntosBase := ⟨500⟩
def plazoRegularizarDeficitLeveDiasArt53 : Dias := ⟨30⟩
def plazoRegularizarDeficitGraveDiasArt53 : Dias := ⟨90⟩

def minAvisosLiquidacionVoluntariaArt54 : Nat := 3
def plazoInicioOpLiquidacionMesesArt55 : Meses := ⟨6⟩
def plazoReemplazoAbandonoDiasArt55 : Dias := ⟨15⟩
def ventanaPagoAnticipadoFraudulentoDiasArt57 : Dias := ⟨60⟩
def avisosAcreedoresLiquidacionArt60 : Nat := 3
def intervaloAvisosAcreedoresDiasArt60 : Dias := ⟨10⟩
def plazoPresentarReclamosLiquidacionDiasArt60 : Dias := ⟨60⟩
def plazoDemandaRechazoLiquidacionDiasArt60 : Dias := ⟨30⟩
def plazoRecursoContenciosoLiquidacionDiasArt61 : Dias := ⟨60⟩
def periodicidadReservasLiquidacionMesesArt63 : Meses := ⟨3⟩
def umbralParticipacionResponsabilidadBpsArt65Innum1 : PuntosBase := ⟨1200⟩
def contribucionBaseSegurosBpsArt67 : PuntosBase := ⟨350⟩
def contribucionTopeSegurosBpsArt67 : PuntosBase := ⟨500⟩
def plazoApelacionSCVSDiasArt70 : Dias := ⟨10⟩
def plazoRevisionExtraordinariaAniosArt70 : Anios := ⟨1⟩
def fechaVigenciaReservasRiesgosEnCursoL3DT1 : FechaCalendario := ⟨1998, 1, 1⟩

-- ============================================================================
-- 2. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TipoBeneficioBursatilL2DT16 where
  | exoneracionGananciaCapital
  | exclusionPatrimonioAnticipoIR
  | deduccionAdicionalFacturasNegociables
  | deduccionAdicionalEmisionOTitularizacion
  | ivaCeroComisionesBursatiles
  deriving DecidableEq, Repr, BEq

inductive IntegranteSistemaSeguroArt2 where
  | empresaSeguros
  | companiaReaseguros
  | intermediarioReaseguros
  | peritoSeguros
  | asesorProductorSeguros
  | entidadServiciosTecnologicosSeguros
  | personaAjenaSinCalidad
  deriving DecidableEq, Repr, BEq

inductive TipoPeritoSegurosArt6 where
  | inspectorRiesgos
  | ajustadorSiniestros
  deriving DecidableEq, Repr, BEq

inductive ModalidadAsesorProductorArt7 where
  | agenteDependienteLaboral
  | agenteMercantilIndependiente
  | agenciaAsesoraPersonaJuridica
  deriving DecidableEq, Repr, BEq

inductive CategoriaTecnologiaSegurosArt8_1 where
  | sistemaAlternativoTransaccion
  | infraestructuraMercadoSeguros
  | blockchainSeguros
  | otroDeterminadoJPRF
  | actividadNoTecnologicaAjena
  deriving DecidableEq, Repr, BEq

inductive FormaSocietariaTecnologicaArt8_2 where
  | sociedadAnonima
  | companiaLimitada
  | sociedadAccionesSimplificadas
  | personaNaturalUOtraForma
  deriving DecidableEq, Repr, BEq

inductive TipoEstablecimientoArt13 where
  | sucursalNacional
  | sucursalExterior
  | agenciaNacional
  | agenciaExterior
  deriving DecidableEq, Repr, BEq

inductive ModalidadOperacionCapitalArt14 where
  | soloSeguros
  | soloReaseguros
  | segurosYReaseguros
  deriving DecidableEq, Repr, BEq

inductive OrigenAumentoCapitalArt14Innum1 where
  | aporteDineroPropioNoFinanciadoPorCompania
  | aporteDineroPrestamoPropioCompania
  | excedenteReservaLegal
  | utilidadesAcumuladas
  | capitalizacionReservaDestinadaAumentarCapital
  | reservaNoDestinadaACapitalizacion
  deriving DecidableEq, Repr, BEq

inductive CargoSistemaSeguroArt17 where
  | directorPrincipalOSuplente
  | administradorOFuncionario
  | empleado
  deriving DecidableEq, Repr, BEq

inductive TipoReservaTecnicaArt21 where
  | riesgosEnCursoGeneralSemimensual
  | riesgosEnCursoTransporteMaritimo
  | riesgosEnCursoTransporteAereoOTerrestre
  | matematicaVidaYRentaVitalicia
  | obligacionesPendientesSiniestros
  | desviacionSiniestralidadYCatastroficos
  deriving DecidableEq, Repr, BEq

inductive TipoArchivoSeguroArt29 where
  | comprobanteContableYRespaldo
  | duplicadoPolizaGeneral
  | duplicadoPolizaMaritima
  deriving DecidableEq, Repr, BEq

inductive ActividadAseguradoraArt34 where
  | giroPropioSeguros
  | realizacionBienesRecuperadosSiniestros
  | bienesAdquiridosPorRemateODacionPagoGiroPropio
  | comercioAjenoAlObjetoSocial
  deriving DecidableEq, Repr, BEq

inductive ConductaComercialArt36 where
  | ofertaDentroDePolizaAutorizada
  | coberturaNoIncluibleEnPoliza
  | comisionOCorretajeAlAsegurado
  | colocacionConEnganoOPlanDistinto
  | exageracionOBeneficioNoGarantizado
  | suplantacionAsesorORepresentante
  | agenciamientoAseguradoraNoEstablecida
  | suscripcionRiesgoPropioAsesor
  | suscripcionReaseguroConPoderExpreso
  | suscripcionReaseguroSinPoderExpreso
  deriving DecidableEq, Repr, BEq

inductive SujetoSancionableArt37 where
  | entidadControlada
  | directorOAdministrador
  | funcionarioOEmpleado
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionFianzaArt45 where
  | actaExtincionOVencimientoContratoPrincipal
  | devolucionOriginalPolizaYAnexos
  | pagoFianza
  | extincionObligacionAfianzada
  | faltaSolicitudRenovacionOEjecucionEnVigencia
  | otraCausalLegal
  | faltaPagoPrimaSinCausalLegal
  deriving DecidableEq, Repr, BEq

inductive CausalLiquidacionForzosaArt55 where
  | suspensionPagosEnGeneral
  | incumplimientoRegimenRegularizacion
  | noEfectuarRemocionesSCVS
  | liquidacionOQuiebraMatrizExtranjera
  | vencimientoPlazoEstatutario
  | noInicioOperacionesEnSeisMeses
  | abandonoAdministradoresSinReemplazo
  | incumplimientoPagoOrdenadoArt42
  | causaAjenaNoTipificada
  deriving DecidableEq, Repr, BEq

inductive IndicioActoFraudulentoArt57 where
  | obligacionesInexistentesOIndebidas
  | enajenacionesOGravamenesSimulados
  | pagoAnticipadoAcreedor
  | disposicionBienesCustodiaOGarantia
  | ocultamientoOAlteracionLibros
  | ventaActivosBajoMercado
  | operacionDolosaDisminucionActivos
  | incumplimientoArt22SinDolo
  deriving DecidableEq, Repr, BEq

inductive OrdenPrelacionPagoArt62 where
  | deudasVidaSiniestrosRescatesYCostas
  | siniestrosRamosGeneralesPrivilegiados
  | obligacionesLaboralesEIESS
  | valoresPagadosCOSEDEFondoLiquidezYSeguroPrivado
  | impuestosYContribuciones
  | otrosCreditosCodigoCivil
  deriving DecidableEq, Repr, BEq

inductive TipoSeguroTerritorioArt66 where
  | seguroPersonasAseguradoEnPais
  | incendioOBienesEnPais
  | cascoNaveMatriculaEcuatoriana
  | transporteMercanciasImportadas
  | otroRiesgoEnTerritorioEcuatoriano
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables puras y totales por unidad operativa y definición
-- ============================================================================

def evaluarPlazoAutorizacionBolsaL2DT5
    (transformadaEnSA : Bool) (diasTranscurridos : Dias) (solicitoAutorizacion : Bool) : Bool × Bool :=
  if !transformadaEnSA then (true, false)
  else if solicitoAutorizacion && diasTranscurridos.valor ≤ plazoAutorizacionBolsaDiasL2DT5.valor then
    (true, false)
  else (false, true)

def restitucionFondoGarantiaCasasValoresL2DT6
    (restituidoPorBolsa : Bool) (aportadoAFideicomisoDeposito : Bool) : Bool :=
  restituidoPorBolsa && aportadoAFideicomisoDeposito

def regimenAutorizacionesEnTramiteL2DT8 (aplicaNormasVigentesAlPresentar : Bool) : Bool :=
  aplicaNormasVigentesAlPresentar

def vigenciaNormasAutorregulacionL2DT10
    (vigenteAlPublicarLey : Bool) (nuevasNormasEmitidas : Bool) : Bool :=
  vigenteAlPublicarLey && !nuevasNormasEmitidas

def plazoAdecuacionParticipantesL2DT11
    (diasDesdeResolucionJPRMF : Dias) (cumpleArt177Num4 : Bool) : Bool :=
  cumpleArt177Num4 && diasDesdeResolucionJPRMF.valor ≤ plazoAdecuacionArt177Num4DiasL2DT11.valor

def regimenProcesosSocietariosIniciadosL2DT12
    (escrituraPublicaOtorgadaAntes : Bool) (aplicaLeyCompaniasFechaInicio : Bool) : Bool :=
  if escrituraPublicaOtorgadaAntes then aplicaLeyCompaniasFechaInicio else true

def plazoEmisionReglamentoSimplificadoL2DT13
    (diasDesdePublicacionRO : Dias) (resolucionEmitida : Bool) : Bool :=
  resolucionEmitida && diasDesdePublicacionRO.valor ≤ plazoReglamentoSimplificadoDiasL2DT13.valor

def plazoImplementacionSimplificadaL2DT14
    (mesesDesdePublicacionRO : Meses) (sistemaOperativo : Bool) : Bool :=
  sistemaOperativo && mesesDesdePublicacionRO.valor ≤ plazoOperativizacionSimplificadaMesesL2DT14.valor

def publicacionGratuitaYPlazoPortalL2DT15
    (publicacionGratuitaEnPortal : Bool) (diasAdecuacionInformatica : Dias) : Bool :=
  publicacionGratuitaEnPortal && diasAdecuacionInformatica.valor ≤ plazoAdecuacionPortalWebDiasL2DT15.valor

def evaluarBeneficiosTributariosBursatilesL2DT16
    (tipo : TipoBeneficioBursatilL2DT16) (ejercicioFiscal : Anios)
    (negociadoEnBolsaOREB : Bool) (involucraRelacionadaOParaisoFiscal : Bool)
    (enMoraPagoFactura : Bool) (montoBase : Nat) (fraccionBasicaDesgravada : Nat) : Bool × Nat :=
  let dentroVigencia := ejercicioFiscal.valor ≥ 1 &&
    ejercicioFiscal.valor ≤ vigenciaBeneficiosTributariosAniosL2DT16.valor
  if !dentroVigencia || !negociadoEnBolsaOREB then (false, 0)
  else
    match tipo with
    | .exoneracionGananciaCapital =>
      if involucraRelacionadaOParaisoFiscal then (false, 0) else (true, montoBase)
    | .exclusionPatrimonioAnticipoIR =>
      if involucraRelacionadaOParaisoFiscal then (false, 0) else (true, montoBase)
    | .deduccionAdicionalFacturasNegociables =>
      if involucraRelacionadaOParaisoFiscal || enMoraPagoFactura then (false, 0)
      else (true, aplicarPuntosBase montoBase deduccionAdicionalFacturasBpsL2DT16)
    | .deduccionAdicionalEmisionOTitularizacion =>
      if involucraRelacionadaOParaisoFiscal then (false, 0)
      else
        let bruto := aplicarPuntosBase montoBase deduccionAdicionalEmisionBpsL2DT16
        let tope := topeDeduccionEmisionFraccionesL2DT16 * fraccionBasicaDesgravada
        (true, min bruto tope)
    | .ivaCeroComisionesBursatiles =>
      (true, 0)

def integraSistemaSeguroPrivadoArt2 (i : IntegranteSistemaSeguroArt2) : Bool :=
  match i with
  | .personaAjenaSinCalidad => false
  | _ => true

def esCompaniaReasegurosArt4
    (esSAOExtranjeraAutorizada : Bool) (otorgaCoberturaARiesgosAseguradoras : Bool) : Bool :=
  esSAOExtranjeraAutorizada && otorgaCoberturaARiesgosAseguradoras

def esIntermediarioReasegurosArt5
    (esPersonaJuridica : Bool) (unicaActividadColocarReasegurosYRetrocesiones : Bool) : Bool :=
  esPersonaJuridica && unicaActividadColocarReasegurosYRetrocesiones

def esPeritoSegurosArt6
    (tipo : TipoPeritoSegurosArt6) (esPersonaNaturalOJuridica : Bool)
    (actividadPropia : Bool) : Bool :=
  match tipo with
  | .inspectorRiesgos => esPersonaNaturalOJuridica && actividadPropia
  | .ajustadorSiniestros => esPersonaNaturalOJuridica && actividadPropia

def validarAsesorProductorSegurosArt7
    (mod : ModalidadAsesorProductorArt7) (esPersonaNatural : Bool)
    (esPersonaJuridicaUnicaActividad : Bool) (aseguradorasEnMismaClase : Nat)
    (actuaDentroFacultadesContrato : Bool) : Bool × Bool :=
  match mod with
  | .agenteDependienteLaboral =>
    (esPersonaNatural && aseguradorasEnMismaClase == 1, actuaDentroFacultadesContrato)
  | .agenteMercantilIndependiente =>
    (esPersonaNatural && aseguradorasEnMismaClase ≥ 1, actuaDentroFacultadesContrato)
  | .agenciaAsesoraPersonaJuridica =>
    (esPersonaJuridicaUnicaActividad && aseguradorasEnMismaClase ≥ 1, actuaDentroFacultadesContrato)

def esEntidadServiciosTecnologicosArt8_1 (c : CategoriaTecnologiaSegurosArt8_1) : Bool :=
  match c with
  | .actividadNoTecnologicaAjena => false
  | _ => true

def validarFormaSocietariaTecnologicaArt8_2
    (forma : FormaSocietariaTecnologicaArt8_2) (objetoClaramenteDeterminado : Bool) : Bool :=
  match forma with
  | .personaNaturalUOtraForma => false
  | _ => objetoClaramenteDeterminado

def cumpleProhibicionParticipacionFinancieraPrivadaArt8_3 (esEntidadFinancieraPrivada : Bool) : Bool :=
  !esEntidadFinancieraPrivada

def requiereCalificacionPreviaTecnologicaArt8_4 (calificadaRiesgoFinancieroPorJPRF : Bool) : Bool :=
  calificadaRiesgoFinancieroPorJPRF

def prohibicionInversionTecnologicaArt8_6
    (accionistaEsIntegranteArt2 : Bool) (invierteEnOtraPersonaJuridica : Bool) : Bool :=
  if accionistaEsIntegranteArt2 && invierteEnOtraPersonaJuridica then false else true

def habilitarEntornoPruebasRegulatoriasArt8_8
    (modeloNoReguladoEspecificamente : Bool) (supervisionConstanteSCVS : Bool) : Bool :=
  modeloNoReguladoEspecificamente && supervisionConstanteSCVS

def regimenJuridicoYAutorizacionArt9
    (esPersonaJuridica : Bool) (tieneAutorizacionPreviaSCVS : Bool) : Bool :=
  if esPersonaJuridica then true else tieneAutorizacionPreviaSCVS

def evaluarPlazosConstitucionArt10
    (diasAdmisionORechazo : Dias) (diasAprobacionYCertificado : Dias)
    (informesSolvenciaProbidadEmitidos : Bool) : Bool :=
  informesSolvenciaProbidadEmitidos &&
  diasAdmisionORechazo.valor ≤ plazoAdmisionConstitucionDiasArt10.valor &&
  diasAprobacionYCertificado.valor ≤ plazoAprobacionConstitucionDiasArt10.valor

def habilitadoParaAsumirRiesgosPorRamoArt11
    (tieneCertificadoAutorizacion : Bool) (tieneCertificadoEspecificoRamo : Bool)
    (agregoContratoReaseguro : Bool) : Bool :=
  tieneCertificadoAutorizacion && tieneCertificadoEspecificoRamo && agregoContratoReaseguro

def verificarInicioOperacionesEnPlazoArt12 (mesesDesdeCertificado : Meses) (inicioOperaciones : Bool) : Bool :=
  inicioOperaciones && mesesDesdeCertificado.valor ≤ plazoInicioOperacionesMesesArt12.valor

def requisitoAperturaSucursalOAgenciaArt13
    (tipo : TipoEstablecimientoArt13) (autorizacionPreviaSCVS : Bool) (notificacionSCVS : Bool) : Bool :=
  match tipo with
  | .sucursalNacional => autorizacionPreviaSCVS
  | .sucursalExterior => autorizacionPreviaSCVS
  | .agenciaNacional => notificacionSCVS
  | .agenciaExterior => autorizacionPreviaSCVS

def validarCapitalMinimoLegalArt14
    (mod : ModalidadOperacionCapitalArt14) (capitalPagado : DolaresUSD) (aportadoEnDinero : Bool) : Bool :=
  if !aportadoEnDinero then false
  else
    match mod with
    | .soloSeguros => capitalPagado.valor ≥ capitalMinimoSegurosUSDArt14.valor
    | .soloReaseguros => capitalPagado.valor ≥ capitalMinimoReasegurosUSDArt14.valor
    | .segurosYReaseguros => capitalPagado.valor ≥ capitalMinimoReasegurosUSDArt14.valor

def validarAumentoCapitalPagadoArt14Innum1
    (capitalResultante : DolaresUSD) (minimoLegal : DolaresUSD)
    (origen : OrigenAumentoCapitalArt14Innum1) : Bool :=
  if capitalResultante.valor < minimoLegal.valor then false
  else
    match origen with
    | .aporteDineroPropioNoFinanciadoPorCompania => true
    | .excedenteReservaLegal => true
    | .utilidadesAcumuladas => true
    | .capitalizacionReservaDestinadaAumentarCapital => true
    | .aporteDineroPrestamoPropioCompania => false
    | .reservaNoDestinadaACapitalizacion => false

def validarReservaLegalAnualArt15
    (capitalPagado utilidadesNetas reservaAcumulada aporteAnual : Nat) : Bool :=
  reservaAcumulada ≥ aplicarPuntosBase capitalPagado fondoReservaMinBpsArt15 &&
  aporteAnual ≥ aplicarPuntosBase utilidadesNetas aporteAnualReservaMinBpsArt15

def validarIntegracionDirectorioArt16 (vocalesPrincipales vocalesSuplentes : Nat) : Bool × Nat × Nat :=
  let valido :=
    vocalesPrincipales ≥ vocalesMinDirectorioArt16 &&
    vocalesPrincipales ≤ vocalesMaxDirectorioArt16 &&
    vocalesPrincipales % 2 == 1 &&
    vocalesSuplentes == vocalesPrincipales
  (valido, vocalesMinDirectorioArt16, vocalesMaxDirectorioArt16)

def evaluarDesignacionEInhabilidadArt17
    (cargo : CargoSistemaSeguroArt17) (diasComunicacion : Dias)
    (inhabilitadoComercio esExtranjeroNoDomiciliado esServidorSCVS : Bool)
    (diasMoraSistema : Dias) (aniosDesdeCastigo : Anios) (huboCastigo : Bool)
    (separadoCausaGrave esRepLegalAsesoraProductora : Bool) : Bool :=
  let comunicadoEnTermino := diasComunicacion.valor ≤ plazoComunicacionDesignacionDiasArt17.valor
  let excepcionExtranjero :=
    match cargo with
    | .directorPrincipalOSuplente => true
    | _ => !esExtranjeroNoDomiciliado
  let sinMoraNiCastigo :=
    diasMoraSistema.valor ≤ moraInhabilitanteDiasArt17.valor &&
    (!huboCastigo || aniosDesdeCastigo.valor > ventanaCastigoAniosArt17.valor)
  comunicadoEnTermino &&
  !inhabilitadoComercio &&
  excepcionExtranjero &&
  !esServidorSCVS &&
  sinMoraNiCastigo &&
  !separadoCausaGrave &&
  !esRepLegalAsesoraProductora

def validarEstablecimientoEmpresaExtranjeraArt19
    (autorizacionSCVS apoderadoPermanenteInscrito matrizRespondeConTodoPatrimonio : Bool) : Bool :=
  autorizacionSCVS && apoderadoPermanenteInscrito && matrizRespondeConTodoPatrimonio

def sujecionExtranjerasYEMASArt20
    (esExtranjeraOEMA : Bool) (expresaCapitalYReservasEnEcuador : Bool) : Bool :=
  if esExtranjeraOEMA then expresaCapitalYReservasEnEcuador else true

def validarReservasTecnicasArt21
    (tipo : TipoReservaTecnicaArt21) (mesesCubiertos : Meses) (al31Diciembre : Bool)
    (cambioMetodo : Bool) (diasAnticipacionAviso : Dias) : Bool :=
  let plazoAvisoOk :=
    !cambioMetodo || diasAnticipacionAviso.valor ≥ plazoAnticipacionMetodoReservaDiasArt21.valor
  let reglaTipoOk :=
    match tipo with
    | .riesgosEnCursoGeneralSemimensual => true
    | .riesgosEnCursoTransporteMaritimo =>
      mesesCubiertos.valor ≥ mesesPrimasTransporteMaritimoArt21.valor
    | .riesgosEnCursoTransporteAereoOTerrestre =>
      mesesCubiertos.valor ≥ mesesPrimasTransporteAereoTerrestreArt21.valor
    | .matematicaVidaYRentaVitalicia => al31Diciembre
    | .obligacionesPendientesSiniestros => true
    | .desviacionSiniestralidadYCatastroficos => al31Diciembre
  plazoAvisoOk && reglaTipoOk

def validarInversionesObligatoriasArt23
    (reservasTecnicasCubiertas : Bool) (capitalYReservaLegal montoInvertido : Nat)
    (negociaAccionesOBonosConvertiblesSF : Bool)
    (totalInstrumentos inversionEnSistemaFinanciero : Nat) : Bool :=
  reservasTecnicasCubiertas &&
  montoInvertido ≥ aplicarPuntosBase capitalYReservaLegal porcentajeMinInversionCapitalReservaBpsArt23 &&
  !negociaAccionesOBonosConvertiblesSF &&
  inversionEnSistemaFinanciero ≤ aplicarPuntosBase totalInstrumentos topeInversionSistemaFinancieroBpsArt23

def validarPolizaYTarifaArt25
    (tarifaAutorizadaSCVS : Bool) (diasAnticipacionRemision : Dias)
    (reembolsoElectronico clausulasPrincipioEquidadYConsumidor : Bool) : Bool :=
  tarifaAutorizadaSCVS &&
  diasAnticipacionRemision.valor ≥ plazoRemisionPolizaDiasArt25.valor &&
  reembolsoElectronico &&
  clausulasPrincipioEquidadYConsumidor

def sancionIncumplimientoRequisitosPolizaArt26
    (incumpleArt25 : Bool) (esReiterado : Bool) : Bool × Bool :=
  (incumpleArt25, incumpleArt25 && esReiterado)

def validarContratacionReaseguroArt27
    (directoConReaseguradoraOIntermediarioAutorizado : Bool)
    (cumplePrincipiosSolvenciaYPrudencia : Bool) : Bool :=
  directoConReaseguradoraOIntermediarioAutorizado && cumplePrincipiosSolvenciaYPrudencia

def facultadInspeccionSinReservaArt28 (pretendeAducirReserva : Bool) : Bool :=
  !pretendeAducirReserva

def validarConservacionYPublicacionArt29
    (tipoArchivo : TipoArchivoSeguroArt29) (aniosConservacion : Anios)
    (mesesPublicacionAuditados : Meses) (estadosMensualesAlDia : Bool) : Bool :=
  let minAnios :=
    match tipoArchivo with
    | .comprobanteContableYRespaldo => plazoConservacionContableAniosArt29.valor
    | .duplicadoPolizaGeneral => plazoConservacionPolizasAniosArt29.valor
    | .duplicadoPolizaMaritima => plazoConservacionPolizaMaritimaAniosArt29.valor
  aniosConservacion.valor ≥ minAnios &&
  mesesPublicacionAuditados.valor ≤ plazoPublicacionEstadosMesesArt29.valor &&
  estadosMensualesAlDia

def cumplirNotificacionObservacionesSCVSArt30
    (puestoEnConocimientoInmediatoDirectorio : Bool) (constaEnActaFirmada : Bool)
    (diasRemisionCopiaSCVS : Dias) : Bool :=
  puestoEnConocimientoInmediatoDirectorio &&
  constaEnActaFirmada &&
  diasRemisionCopiaSCVS.valor ≤ plazoRemisionActaDirectorioDiasArt30.valor

def publicacionBoletinTrimestralSCVSArt31
    (mesesPeriodicidad : Meses) (incluyeEstructuraSolvenciaRentabilidad : Bool) : Bool :=
  mesesPeriodicidad.valor ≥ 1 &&
  mesesPeriodicidad.valor ≤ periodicidadBoletinTrimestralMesesArt31.valor &&
  incluyeEstructuraSolvenciaRentabilidad

def requisitoAuditoriaInternaCalificadaArt31Innum1
    (tieneAuditorInternoCalificadoSCVS : Bool) (presentaInformesControl : Bool) : Bool :=
  tieneAuditorInternoCalificadoSCVS && presentaInformesControl

def obligacionAuditorExternoYCalificadoraArt32
    (esPersonaJuridicaCalificadaAuditor : Bool) (esPersonaJuridicaCalificadora : Bool) : Bool :=
  esPersonaJuridicaCalificadaAuditor && esPersonaJuridicaCalificadora

def prohibicionActividadAseguradoraNoAutorizadaArt33
    (autorizadaEnSistemaSeguro : Bool) (operaOUsaRotuloAsegurador : Bool) : Bool :=
  if autorizadaEnSistemaSeguro then true else !operaOUsaRotuloAsegurador

def obligacionServiciosActuarialesArt33Innum1
    (actuarioCalificadoSCVS : Bool) (emiteNotasTecnicasYSuficiencia : Bool) : Bool :=
  actuarioCalificadoSCVS && emiteNotasTecnicasYSuficiencia

def actividadPermitidaAseguradoraArt34 (a : ActividadAseguradoraArt34) : Bool :=
  match a with
  | .comercioAjenoAlObjetoSocial => false
  | _ => true

def permitidoPagarDividendosORemesasArt35
    (existenPerdidasAcumuladas : Bool)
    (insuficienciaReservasInversionesOMargen : Bool) : Bool :=
  !existenPerdidasAcumuladas && !insuficienciaReservasInversionesOMargen

def evaluarInfraccionCompetenciaDeslealArt36 (c : ConductaComercialArt36) : Bool × Bool :=
  match c with
  | .ofertaDentroDePolizaAutorizada => (true, false)
  | .suscripcionReaseguroConPoderExpreso => (true, false)
  | _ => (false, true)

def evaluarProhibicionAutocontratacionYSancionArt37
    (sujeto : SujetoSancionableArt37) (autocontrataBienesEntidad : Bool)
    (infringeArt17 : Bool) (multaPagadaConRecursosPropios : Bool) : Bool × Bool :=
  let prohibicionViolada := autocontrataBienesEntidad
  let sancionValida :=
    match sujeto with
    | .entidadControlada => !prohibicionViolada
    | .directorOAdministrador => !prohibicionViolada && multaPagadaConRecursosPropios && !infringeArt17
    | .funcionarioOEmpleado => !prohibicionViolada && !infringeArt17
  (sancionValida, infringeArt17)

def responsabilidadPersonalInformacionFalsaArt38
    (declaracionFalsaEstadosFalsosUOcultamiento : Bool) (actoDoloso : Bool) : Bool × Bool :=
  (declaracionFalsaEstadosFalsosUOcultamiento, declaracionFalsaEstadosFalsosUOcultamiento && actoDoloso)

def nulidadAumentoCapitalIrregularArt39
    (infraccionLegalOProcedenciaFondos : Bool) (inscripcionYPublicacionRO : Bool) : Bool :=
  if infraccionLegalOProcedenciaFondos then inscripcionYPublicacionRO else true

def validarMultaYNonBisInIdemArt40
    (esEmpleadoOFuncionario : Bool) (multaSBU : SBU) (ventasEntidad : Nat) (multaDolares valorSBU : Nat)
    (sancionesAdminMismoEnteMismaCausa : Nat) : Bool :=
  let neBisOk := sancionesAdminMismoEnteMismaCausa ≤ maxSancionesAdminMismaCausaArt40
  if esEmpleadoOFuncionario then
    neBisOk && multaSBU.cantidad ≥ multaMinEmpleadoSBUArt40.cantidad
  else
    let topeDolares := aplicarPuntosBase ventasEntidad multaMaxVentasBpsArt40
    neBisOk &&
    multaSBU.cantidad ≥ multaMinEntidadSBUArt40.cantidad &&
    multaDolares ≥ multaSBU.cantidad * valorSBU &&
    multaDolares ≤ topeDolares

def sancionAuditoresYFuncionariosSCVSArt41
    (divulgaInformaInexactoOOculta : Bool) : Bool :=
  divulgaInformaInexactoOOculta

def evaluarReclamoAdministrativoYPolizasPublicasArt42
    (esPolizaLOSNCP : Bool) (diasRespuestaAseguradora : Dias) (diasResolucionSCVS : Dias)
    (diasPagoDesdeOrdenOPedido : Dias) (exigeTramiteODocExtraLOSNCP : Bool)
    (pagoEfectuado : Bool) : Bool × Bool :=
  if esPolizaLOSNCP then
    let cumple := !exigeTramiteODocExtraLOSNCP && pagoEfectuado &&
      diasPagoDesdeOrdenOPedido.valor ≤ plazoPagoPolizaLOSNCPDiasArt42.valor
    (cumple, !cumple)
  else
    let respOk := diasRespuestaAseguradora.valor ≤ plazoPagoOObjecionSiniestroDiasArt42.valor
    let scvsOk := diasResolucionSCVS.valor ≤ plazoResolucionReclamoSCVSDiasArt42.valor
    let pagoOk := pagoEfectuado && diasPagoDesdeOrdenOPedido.valor ≤ plazoPagoOrdenadoSCVSDiasArt42.valor
    (respOk && scvsOk && pagoOk, !pagoOk)

def regimenFianzasYNoSuspensionPorPrimaArt43
    (autorizacionSCVS : Bool) (tieneContragarantias : Bool)
    (primaPagada : Bool) (reciboCertificado : Bool) : Bool × Bool :=
  let vigenciaGarantia := autorizacionSCVS && tieneContragarantias && (primaPagada || !primaPagada)
  (vigenciaGarantia, reciboCertificado)

def limitesYPlazoRegistroFianzaArt44
    (montoReclamado sumaMaximaAsegurada deudaRealAfianzado : Nat)
    (diasInscripcionIncumplidos : Dias) : Bool :=
  montoReclamado ≤ sumaMaximaAsegurada &&
  montoReclamado ≤ deudaRealAfianzado &&
  diasInscripcionIncumplidos.valor ≤ plazoInscripcionIncumplidosDiasArt44.valor

def terminaResponsabilidadFianzaArt45 (c : CausalTerminacionFianzaArt45) : Bool :=
  match c with
  | .faltaPagoPrimaSinCausalLegal => false
  | _ => true

def compensacionYExcepcionesFianzaArt46
    (montoSiniestro deudaAseguradoAlAfianzado : Nat) : Nat :=
  if deudaAseguradoAlAfianzado ≥ montoSiniestro then 0
  else montoSiniestro - deudaAseguradoAlAfianzado

def accionReembolsoYCertificadoDeudoresArt47
    (pagoAcreditadoEnPoliza : Bool) (certificadoNoMorosoCentralDeudores : Bool) : Bool :=
  pagoAcreditadoEnPoliza && certificadoNoMorosoCentralDeudores

def aprobarCesionTotalNegociosArt48
    (aprobacionPreviaSCVS : Bool) (reclamosPagadosOAsumidosPorCesionaria : Bool) : Bool × Bool :=
  let aprobada := aprobacionPreviaSCVS && reclamosPagadosOAsumidosPorCesionaria
  (aprobada, aprobada)

def procedimientoNotificacionCesionTotalArt49
    (avisosPublicados : Nat) (intervaloDias : Dias) (cartaCircularEnviada : Bool)
    (modificaDerechosAsegurado recargoCortoPlazoPorCancelacion : Bool) : Bool :=
  avisosPublicados ≥ avisosPrensaCesionArt49 &&
  intervaloDias.valor == intervaloAvisosCesionDiasArt49.valor &&
  cartaCircularEnviada &&
  !modificaDerechosAsegurado &&
  !recargoCortoPlazoPorCancelacion

def condicionesYGarantiaCesionTotalArt50
    (cesionariaAsumeMismosTerminos : Bool) (capitalDepositadoEnInversionSCVS : Bool)
    (aniosTranscurridos : Anios) : Bool × Bool :=
  let condicionOk := cesionariaAsumeMismosTerminos && capitalDepositadoEnInversionSCVS
  let cesaSubsidiaria := aniosTranscurridos.valor ≥ plazoResponsabilidadSubsidiariaAniosArt50.valor
  (condicionOk, cesaSubsidiaria)

def validarCesionParcialCarteraArt51
    (comunicacionCircularPrevia cesionariaAsumeMismosTerminos : Bool)
    (diasNotificacionPosteriorSCVS : Dias) (recargoCortoPlazo : Bool) : Bool :=
  comunicacionCircularPrevia &&
  cesionariaAsumeMismosTerminos &&
  diasNotificacionPosteriorSCVS.valor ≤ plazoNotificacionCesionParcialDiasArt51.valor &&
  !recargoCortoPlazo

def aprobarFusionAseguradorasArt52
    (aprobacionSCVS cumpleProcedimientoJPRF interesesAseguradosGarantizados : Bool) : Bool :=
  aprobacionSCVS && cumpleProcedimientoJPRF && interesesAseguradosGarantizados

def evaluarRegularizacionDeficitArt53
    (esDeficitCapital : Bool) (deficitBps : PuntosBase)
    (diasComunicaMedidasHabiles diasCoberturaDeficit : Dias) (pagadoEnEfectivo : Bool) : Bool × Bool :=
  let avisoOportuno := diasComunicaMedidasHabiles.valor ≤ plazoComunicarMedidasDiasHabilesArt53.valor
  let regularizado :=
    if esDeficitCapital then
      pagadoEnEfectivo && diasCoberturaDeficit.valor ≤ plazoRegularizarCapitalDiasArt53.valor
    else if deficitBps.valor ≤ umbralDeficitLeveBpsArt53.valor then
      diasCoberturaDeficit.valor ≤ plazoRegularizarDeficitLeveDiasArt53.valor
    else
      diasCoberturaDeficit.valor ≤ plazoRegularizarDeficitGraveDiasArt53.valor
  (avisoOportuno && regularizado, !regularizado)

def procedeIntervencionEntidadArt53Innum1
    (ordenSuperintendente : Bool) (conformeLeyCompaniasSeccionXI : Bool) : Bool :=
  ordenSuperintendente && conformeLeyCompaniasSeccionXI

def tramiteLiquidacionVoluntariaArt54
    (enLiquidacionForzosa : Bool) (resolucionJuntaOParent publicadaRO : Bool)
    (avisosPrensa : Nat) : Bool :=
  !enLiquidacionForzosa &&
  resolucionJuntaOParent &&
  publicadaRO &&
  avisosPrensa ≥ minAvisosLiquidacionVoluntariaArt54

def configuraCausalLiquidacionForzosaArt55
    (c : CausalLiquidacionForzosaArt55) (mesesSinIniciarOp : Meses)
    (diasSinReemplazoAbandono : Dias) : Bool :=
  match c with
  | .noInicioOperacionesEnSeisMeses =>
    mesesSinIniciarOp.valor > plazoInicioOpLiquidacionMesesArt55.valor
  | .abandonoAdministradoresSinReemplazo =>
    diasSinReemplazoAbandono.valor > plazoReemplazoAbandonoDiasArt55.valor
  | .causaAjenaNoTipificada => false
  | _ => true

def efectosResolucionLiquidacionForzosaArt56
    (puedeCelebrarNuevosContratos pagaADelegadoSCVS esLiquidacionPorArt22 : Bool) : Bool × Bool × Bool :=
  (!puedeCelebrarNuevosContratos, pagaADelegadoSCVS, !esLiquidacionPorArt22)

def evaluarPresuncionActoFraudulentoArt57
    (i : IndicioActoFraudulentoArt57) (diasPreviosALiquidacion : Dias) : Bool :=
  match i with
  | .pagoAnticipadoAcreedor =>
    diasPreviosALiquidacion.valor ≤ ventanaPagoAnticipadoFraudulentoDiasArt57.valor
  | .incumplimientoArt22SinDolo => false
  | _ => true

def nulidadEmbargoDuranteLiquidacionArt58 (decretadoDuranteLiquidacion esHipotecaTercero : Bool) : Bool :=
  decretadoDuranteLiquidacion && !esHipotecaTercero

def facultadesYHonorariosLiquidacionArt59
    (esFuncionarioSCVS : Bool) (pagaHonorariosConFondosLiquidacion : Bool) : Bool :=
  if esFuncionarioSCVS then !pagaHonorariosConFondosLiquidacion else true

def evaluarReclamacionEnLiquidacionArt60
    (numPublicaciones : Nat) (intervaloDias diasDesdeNotificacion diasDemandaTrasRechazo : Dias)
    (esOperacionPasivaVinculada acreedoresArt62Pagados : Bool) : Bool × Bool × Bool :=
  let avisoValido :=
    numPublicaciones == avisosAcreedoresLiquidacionArt60 &&
    intervaloDias.valor ≥ intervaloAvisosAcreedoresDiasArt60.valor
  let reclamoEnPlazo :=
    diasDesdeNotificacion.valor ≤ plazoPresentarReclamosLiquidacionDiasArt60.valor
  let demandaEnPlazo :=
    diasDemandaTrasRechazo.valor ≤ plazoDemandaRechazoLiquidacionDiasArt60.valor
  let pasivoVinculadoExigible := !esOperacionPasivaVinculada || acreedoresArt62Pagados
  (avisoValido && reclamoEnPlazo, demandaEnPlazo, pasivoVinculadoExigible)

def evaluarRecursoContenciosoLiquidacionArt61
    (diasDesdeResolucion : Dias) (suspendeEjecucion : Bool) : Bool :=
  diasDesdeResolucion.valor ≤ plazoRecursoContenciosoLiquidacionDiasArt61.valor && !suspendeEjecucion

def rangoPrelacionLiquidacionArt62 (p : OrdenPrelacionPagoArt62) : Nat :=
  match p with
  | .deudasVidaSiniestrosRescatesYCostas => 1
  | .siniestrosRamosGeneralesPrivilegiados => 2
  | .obligacionesLaboralesEIESS => 3
  | .valoresPagadosCOSEDEFondoLiquidezYSeguroPrivado => 4
  | .impuestosYContribuciones => 5
  | .otrosCreditosCodigoCivil => 6

def ordenPrelacionLiquidacionArt62 (primero segundo : OrdenPrelacionPagoArt62) : Bool :=
  rangoPrelacionLiquidacionArt62 primero ≤ rangoPrelacionLiquidacionArt62 segundo

def periodicidadReservasLiquidacionArt63 (mesesPeriodo : Meses) : Bool :=
  mesesPeriodo.valor ≥ 1 && mesesPeriodo.valor ≤ periodicidadReservasLiquidacionMesesArt63.valor

def regimenPolizasYFideicomisoLiquidacionArt64
    (contrataNuevosSeguros esPolizaVida transfiriendoVidaAFideicomisoOEmpresa : Bool) : Bool × Bool :=
  (!contrataNuevosSeguros, if esPolizaVida then transfiriendoVidaAFideicomisoOEmpresa else true)

def liquidacionSucursalExtranjeraArt65
    (bienesEcuador obligacionesEcuador : Nat) : Nat × Nat :=
  if bienesEcuador ≥ obligacionesEcuador then
    (obligacionesEcuador, bienesEcuador - obligacionesEcuador)
  else
    (bienesEcuador, 0)

def responsabilidadPatrimonialDeficitArt65Innum1
    (esDirectivoOAdmin : Bool) (participacionAccionaria : PuntosBase)
    (influenciaSignificativa suspendeCoactivaPorImpugnacion : Bool) : Bool × Bool :=
  let responsable :=
    esDirectivoOAdmin ||
    participacionAccionaria.valor ≥ umbralParticipacionResponsabilidadBpsArt65Innum1.valor ||
    influenciaSignificativa
  (responsable, !suspendeCoactivaPorImpugnacion)

def permitidoSeguroExtranjeroArt66
    (tipo : TipoSeguroTerritorioArt66) (aseguradoraEstablecidaEnPais : Bool)
    (ningunaAutorizadaPuedeAsumir autorizacionPreviaSCVS : Bool) : Bool :=
  if aseguradoraEstablecidaEnPais then true
  else
    match tipo with
    | .otroRiesgoEnTerritorioEcuatoriano => ningunaAutorizadaPuedeAsumir && autorizacionPreviaSCVS
    | _ => false

def calcularContribucionSegurosArt67 (primasNetasDirectas : Nat) (tasaFijadaJPRF : PuntosBase) : Bool × Nat :=
  let tasa :=
    if tasaFijadaJPRF.valor < contribucionBaseSegurosBpsArt67.valor then contribucionBaseSegurosBpsArt67
    else if tasaFijadaJPRF.valor > contribucionTopeSegurosBpsArt67.valor then contribucionTopeSegurosBpsArt67
    else tasaFijadaJPRF
  let valida :=
    tasaFijadaJPRF.valor ≥ contribucionBaseSegurosBpsArt67.valor &&
    tasaFijadaJPRF.valor ≤ contribucionTopeSegurosBpsArt67.valor
  (valida, aplicarPuntosBase primasNetasDirectas tasa)

def adquierePropiedadBienSiniestradoArt68
    (pagoValorTotal bienReemplazadoEnParcial renunciaAseguradora : Bool) : Bool :=
  if pagoValorTotal then true
  else bienReemplazadoEnParcial && !renunciaAseguradora

def evaluarRecursoAdministrativoSCVSArt70
    (esRevisionExtraordinaria esPrimeraInstanciaSuperintendente : Bool)
    (diasApelacion : Dias) (aniosRevision : Anios) (errorEvidenteODocTrascendental : Bool) : Bool :=
  if esRevisionExtraordinaria then
    aniosRevision.valor ≤ plazoRevisionExtraordinariaAniosArt70.valor && errorEvidenteODocTrascendental
  else
    !esPrimeraInstanciaSuperintendente && diasApelacion.valor ≤ plazoApelacionSCVSDiasArt70.valor

def intercambioInfoReservadaArt71
    (especificaCausasMotivan guardaReservaLegal : Bool) : Bool :=
  especificaCausasMotivan && guardaReservaLegal

def valorProbatorioCertificacionSCVSArt72
    (certificadaPorSCVS : Bool) : Bool :=
  certificadaPorSCVS

def contratacionSegurosSectorPublicoArt74
    (porConcursoOfertas aseguradoraConstituidaEnPais : Bool) : Bool :=
  porConcursoOfertas && aseguradoraConstituidaEnPais

def vigenciaCalculoReservasRiesgosEnCursoL3DT1 (f : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaReservasRiesgosEnCursoL3DT1 f

def regimenReclamosPreviosL3DT2 (presentadoAntesVigencia aplicaProcesoVigenteAlPresentar : Bool) : Bool :=
  if presentadoAntesVigencia then aplicaProcesoVigenteAlPresentar else true

def ultraactividadResolucionesPreviasL3DT4
    (derogadaExpresamente opuestaALey nuevasNormasDictadas : Bool) : Bool :=
  !derogadaExpresamente && !opuestaALey && !nuevasNormasDictadas

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % de las 103 unidades del Bloque09
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Plazo de 90 días tras transformación en S.A. para solicitar autorización o entrar en disolución y liquidación.", funcionesAsociadas := ["evaluarPlazoAutorizacionBolsaL2DT5"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Restitución del fondo de garantía a las casas de valores para aporte al fideicomiso de compensación y liquidación.", funcionesAsociadas := ["restitucionFondoGarantiaCasasValoresL2DT6"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Autorizaciones en trámite ante SCVS se rigen por las normas vigentes al momento de su presentación.", funcionesAsociadas := ["regimenAutorizacionesEnTramiteL2DT8"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima", categoria := .regla_derrotable, resumen := "Ultraactividad de normas de autorregulación hasta adecuación y emisión de normas propias.", funcionesAsociadas := ["vigenciaNormasAutorregulacionL2DT10"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-primera", categoria := .regla_determinista, resumen := "Plazo de 180 días desde resolución JPRMF para cumplir numeral 4 del art. 177.", funcionesAsociadas := ["plazoAdecuacionParticipantesL2DT11"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-segunda", categoria := .regla_determinista, resumen := "Constitución y actos societarios iniciados concluyen bajo Ley de Compañías vigente a la fecha de escritura.", funcionesAsociadas := ["regimenProcesosSocietariosIniciadosL2DT12"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "Plazo de 30 días para que SCVS reglamente el proceso simplificado de constitución y registro.", funcionesAsociadas := ["plazoEmisionReglamentoSimplificadoL2DT13"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "Plazo máximo de 6 meses para que SCVS implemente y operativice el proceso simplificado.", funcionesAsociadas := ["plazoImplementacionSimplificadaL2DT14"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-quinta", categoria := .regla_determinista, resumen := "Publicación gratuita de extractos en portal web SCVS y plazo improrrogable de 30 días de adecuación informática.", funcionesAsociadas := ["publicacionGratuitaYPlazoPortalL2DT15"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-decima-sexta", categoria := .regla_mixta, resumen := "Beneficios tributarios bursátiles por 5 ejercicios fiscales (0.5 % facturas, 50 % emisión con tope 5 FBD, IVA 0 %).", funcionesAsociadas := ["evaluarBeneficiosTributariosBursatilesL2DT16"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-1", categoria := .no_operativa, resumen := "Objeto y ámbito regulatorio general del sistema de seguro privado bajo control de la SCVS.", funcionesAsociadas := [] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-2", categoria := .definicion, resumen := "Integrantes taxativos del sistema de seguro privado en seis categorías.", funcionesAsociadas := ["integraSistemaSeguroPrivadoArt2"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-4", categoria := .definicion, resumen := "Definición de compañías de reaseguros, operaciones de retrocesión y sujeción supletoria.", funcionesAsociadas := ["esCompaniaReasegurosArt4"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-5", categoria := .definicion, resumen := "Definición de intermediarios de reaseguros como personas jurídicas de objeto único.", funcionesAsociadas := ["esIntermediarioReasegurosArt5"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-6", categoria := .definicion, resumen := "Definición de peritos de seguros: inspectores de riesgos y ajustadores de siniestros.", funcionesAsociadas := ["esPeritoSegurosArt6"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-7", categoria := .regla_mixta, resumen := "Asesores productores de seguros, exclusividad por clase de agente laboral y solidaridad de aseguradoras.", funcionesAsociadas := ["validarAsesorProductorSegurosArt7"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-8", categoria := .estandar_abierto { unidadId := "libro-iii-ley-general-de-seguros-codific--art-8", conceptoIndeterminado := "Intachables antecedentes y conocimientos necesarios por cada rama de seguros", motivoAbstencion := "Estándar cualitativo de idoneidad ética y suficiencia técnica sin umbral numérico en la ley.", autoridadInterprete := "Superintendencia de Compañías, Valores y Seguros" }, resumen := "Requisitos cualitativos, credencial y registro ante SCVS para asesores, intermediarios y peritos.", funcionesAsociadas := [] }
  , { unidadId := "art-8-1", categoria := .definicion, resumen := "Definición y categorías de entidades de servicios tecnológicos de seguros.", funcionesAsociadas := ["esEntidadServiciosTecnologicosArt8_1"] }
  , { unidadId := "art-8-2", categoria := .regla_determinista, resumen := "Forma societaria obligatoria (S.A., Cía. Ltda. o S.A.S.) y objeto social determinado.", funcionesAsociadas := ["validarFormaSocietariaTecnologicaArt8_2"] }
  , { unidadId := "art-8-3", categoria := .regla_determinista, resumen := "Prohibición absoluta de participación de entidades financieras privadas en su capital.", funcionesAsociadas := ["cumpleProhibicionParticipacionFinancieraPrivadaArt8_3"] }
  , { unidadId := "art-8-4", categoria := .regla_derrotable, resumen := "Calificación previa ante SCVS para servicios determinados como de riesgo financiero por JPRF.", funcionesAsociadas := ["requiereCalificacionPreviaTecnologicaArt8_4"] }
  , { unidadId := "art-8-5", categoria := .no_operativa, resumen := "Norma de remisión regulatoria a la JPRF sobre definición de operaciones tecnológicas.", funcionesAsociadas := [] }
  , { unidadId := "art-8-6", categoria := .regla_determinista, resumen := "Prohibición de inversión en otras personas jurídicas y sanción por infracción muy grave.", funcionesAsociadas := ["prohibicionInversionTecnologicaArt8_6"] }
  , { unidadId := "art-8-7", categoria := .no_operativa, resumen := "Norma atributiva de competencia de control a favor de la SCVS.", funcionesAsociadas := [] }
  , { unidadId := "art-8-8", categoria := .regla_derrotable, resumen := "Entorno de pruebas regulatorias bajo supervisión constante de la SCVS.", funcionesAsociadas := ["habilitarEntornoPruebasRegulatoriasArt8_8"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-9", categoria := .regla_determinista, resumen := "Régimen supletorio de personas jurídicas y autorización previa obligatoria para personas naturales.", funcionesAsociadas := ["regimenJuridicoYAutorizacionArt9"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-10", categoria := .regla_determinista, resumen := "Plazos de 60 días para admisión/rechazo y 60 días para aprobación, inscripción y certificado.", funcionesAsociadas := ["evaluarPlazosConstitucionArt10"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-11", categoria := .regla_determinista, resumen := "Exigencia de certificado específico por ramo y contratos de reaseguros para asumir riesgos.", funcionesAsociadas := ["habilitadoParaAsumirRiesgosPorRamoArt11"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-12", categoria := .regla_determinista, resumen := "Plazo de 6 meses para iniciar operaciones bajo caducidad de certificado y causal de liquidación.", funcionesAsociadas := ["verificarInicioOperacionesEnPlazoArt12"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-13", categoria := .regla_determinista, resumen := "Régimen de autorización para sucursales/agencias en el exterior y notificación para agencias locales.", funcionesAsociadas := ["requisitoAperturaSucursalOAgenciaArt13"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-14", categoria := .regla_determinista, resumen := "Capital pagado mínimo en dinero: USD 8M seguros y USD 13M reaseguros o mixtas.", funcionesAsociadas := ["validarCapitalMinimoLegalArt14"] }
  , { unidadId := "art-14-innum-1", categoria := .regla_determinista, resumen := "Irreductibilidad del capital pagado bajo el mínimo legal y fuentes exclusivas de aumento.", funcionesAsociadas := ["validarAumentoCapitalPagadoArt14Innum1"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-15", categoria := .regla_determinista, resumen := "Fondo de reserva legal >= 50 % del capital pagado y aporte anual >= 10 % de utilidades netas.", funcionesAsociadas := ["validarReservaLegalAnualArt15"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-16", categoria := .regla_determinista, resumen := "Directorio integrado por número impar entre 5 y 15 vocales principales e igual número de suplentes.", funcionesAsociadas := ["validarIntegracionDirectorioArt16"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-17", categoria := .regla_mixta, resumen := "Aviso de designaciones en 8 días e inhabilidades (mora > 60 días, castigo en 5 años, otros).", funcionesAsociadas := ["evaluarDesignacionEInhabilidadArt17"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-18", categoria := .no_operativa, resumen := "Atribución estatutaria o del directorio respecto de facultades de gerentes de sucursal.", funcionesAsociadas := [] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-19", categoria := .regla_determinista, resumen := "Autorización, apoderado general inscrito y responsabilidad solidaria de matriz extranjera.", funcionesAsociadas := ["validarEstablecimientoEmpresaExtranjeraArt19"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-20", categoria := .regla_determinista, resumen := "Sujeción de entidades extranjeras y EMAS a la Ley y expresión local de capital y reservas.", funcionesAsociadas := ["sujecionExtranjerasYEMASArt20"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-21", categoria := .regla_mixta, resumen := "Reservas técnicas (2 meses marítimo, 1 mes aéreo/terrestre, 31 dic matemáticas/catastróficas, 120 días aviso cambio).", funcionesAsociadas := ["validarReservasTecnicasArt21"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-22", categoria := .estandar_abierto { unidadId := "libro-iii-ley-general-de-seguros-codific--art-22", conceptoIndeterminado := "Nivel de capital adecuado de patrimonio técnico y esquemas eficientes de gestión de riesgos", motivoAbstencion := "Los coeficientes de solvencia, fórmulas de patrimonio técnico y metodologías quedan diferidos a la JPRF.", autoridadInterprete := "Junta de Política y Regulación Financiera" }, resumen := "Marco abierto de solvencia, patrimonio técnico y administración integral de riesgos.", funcionesAsociadas := [] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-23", categoria := .regla_mixta, resumen := "Inversión de reservas y >= 60 % de capital+reserva; prohibición acciones SF y tope 10 % instrumentos SF.", funcionesAsociadas := ["validarInversionesObligatoriasArt23"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-25", categoria := .regla_mixta, resumen := "Autorización previa de tarifas, remisión >= 30 días antes, reembolso electrónico y tutela al asegurado.", funcionesAsociadas := ["validarPolizaYTarifaArt25"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-26", categoria := .regla_derrotable, resumen := "Incorporación ipso iure de requisitos de póliza, suspensión de emisión y retiro reiterado de ramo.", funcionesAsociadas := ["sancionIncumplimientoRequisitosPolizaArt26"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-27", categoria := .regla_derrotable, resumen := "Contratación directa o por intermediarias autorizadas/registradas bajo solvencia y prudencia.", funcionesAsociadas := ["validarContratacionReaseguroArt27"] }
  , { unidadId := "art-27-innum-1", categoria := .no_operativa, resumen := "Norma de remisión a la JPRF para fijar porcentajes máximos de cesión de reaseguros.", funcionesAsociadas := [] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-28", categoria := .regla_determinista, resumen := "Facultad amplia de inspección y auditoría de SCVS sin reserva oponible.", funcionesAsociadas := ["facultadInspeccionSinReservaArt28"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-29", categoria := .regla_determinista, resumen := "Conservación de documentos (6 años contables/marítimos, 3 años pólizas) y publicación en 2 meses.", funcionesAsociadas := ["validarConservacionYPublicacionArt29"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-30", categoria := .regla_determinista, resumen := "Conocimiento inmediato del directorio de observaciones SCVS y remisión de acta en 8 días.", funcionesAsociadas := ["cumplirNotificacionObservacionesSCVSArt30"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-31", categoria := .regla_determinista, resumen := "Publicación al menos trimestral de boletines de situación financiera por SCVS.", funcionesAsociadas := ["publicacionBoletinTrimestralSCVSArt31"] }
  , { unidadId := "art-31-innum-1", categoria := .regla_mixta, resumen := "Control interno obligatorio por auditor calificado SCVS e informes periódicos.", funcionesAsociadas := ["requisitoAuditoriaInternaCalificadaArt31Innum1"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-32", categoria := .regla_determinista, resumen := "Contratación obligatoria de auditores externos y calificadoras personas jurídicas.", funcionesAsociadas := ["obligacionAuditorExternoYCalificadoraArt32"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-33", categoria := .regla_determinista, resumen := "Prohibición de operaciones o rótulos aseguradores no autorizados y suspensión inmediata.", funcionesAsociadas := ["prohibicionActividadAseguradoraNoAutorizadaArt33"] }
  , { unidadId := "art-33-innum-1", categoria := .regla_determinista, resumen := "Servicios actuariales calificados por SCVS para notas técnicas y suficiencia.", funcionesAsociadas := ["obligacionServiciosActuarialesArt33Innum1"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-34", categoria := .regla_derrotable, resumen := "Exclusividad del objeto social asegurador salvo recuperación de siniestros y dación o remate.", funcionesAsociadas := ["actividadPermitidaAseguradoraArt34"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-35", categoria := .regla_determinista, resumen := "Prohibición de dividendos y remesas con pérdidas acumuladas o insuficiencia de reservas/solvencia.", funcionesAsociadas := ["permitidoPagarDividendosORemesasArt35"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-36", categoria := .regla_derrotable, resumen := "Prohibición de competencia desleal, fraude, cesión de corretaje y suscripción sin poder.", funcionesAsociadas := ["evaluarInfraccionCompetenciaDeslealArt36"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-37", categoria := .regla_mixta, resumen := "Prohibición de autocontratación, sanciones escalonadas, multa con recursos propios y remoción por art. 17.", funcionesAsociadas := ["evaluarProhibicionAutocontratacionYSancionArt37"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-38", categoria := .regla_determinista, resumen := "Responsabilidad personal de directores y administradores por falsedad u ocultamiento y denuncia penal.", funcionesAsociadas := ["responsabilidadPersonalInformacionFalsaArt38"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-39", categoria := .regla_determinista, resumen := "Insubsistencia de aumento de capital irregular e inscripción/publicación registral.", funcionesAsociadas := ["nulidadAumentoCapitalIrregularArt39"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-40", categoria := .regla_mixta, resumen := "Multas (>= 30 SBU y <= 5 % ventas; >= 3 SBU empleados) y prohibición de doble sanción administrativa.", funcionesAsociadas := ["validarMultaYNonBisInIdemArt40"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-41", categoria := .regla_determinista, resumen := "Equiparación sancionatoria a auditores y funcionarios SCVS por divulgación o falsedad.", funcionesAsociadas := ["sancionAuditoresYFuncionariosSCVSArt41"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-42", categoria := .regla_mixta, resumen := "Reclamo administrativo (30 días aseguradora, 30 días SCVS, 10 días pago) y pólizas LOSNCP (10 días).", funcionesAsociadas := ["evaluarReclamoAdministrativoYPolizasPublicasArt42"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-43", categoria := .regla_determinista, resumen := "Fianzas con contragarantías, no suspensión por falta de prima y recibo como título ejecutivo.", funcionesAsociadas := ["regimenFianzasYNoSuspensionPorPrimaArt43"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-44", categoria := .regla_mixta, resumen := "Tope de responsabilidad del fiador al máximo asegurado/deuda y 15 días de inscripción en CGE.", funcionesAsociadas := ["limitesYPlazoRegistroFianzaArt44"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-45", categoria := .regla_determinista, resumen := "Causales taxativas de terminación de la responsabilidad de la aseguradora en fianzas.", funcionesAsociadas := ["terminaResponsabilidadFianzaArt45"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-46", categoria := .regla_determinista, resumen := "Compensación por deudas del asegurado al afianzado y oponibilidad de excepciones.", funcionesAsociadas := ["compensacionYExcepcionesFianzaArt46"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-47", categoria := .regla_determinista, resumen := "Acción ejecutiva de reembolso del asegurador y certificado de Central de Deudores para liquidación final.", funcionesAsociadas := ["accionReembolsoYCertificadoDeudoresArt47"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-48", categoria := .regla_determinista, resumen := "Cesión total de negocios previa aprobación SCVS y revocatoria automática de autorización cedente.", funcionesAsociadas := ["aprobarCesionTotalNegociosArt48"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-49", categoria := .regla_determinista, resumen := "Notificación de cesión total (3 avisos cada 3 días + circular), sin menoscabo ni recargo corto plazo.", funcionesAsociadas := ["procedimientoNotificacionCesionTotalArt49"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-50", categoria := .regla_determinista, resumen := "Asunción íntegra por cesionaria y responsabilidad subsidiaria por 2 años con depósito de capital.", funcionesAsociadas := ["condicionesYGarantiaCesionTotalArt50"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-51", categoria := .regla_determinista, resumen := "Cesión parcial sin autorización previa, circular previa y aviso posterior a SCVS en 8 días.", funcionesAsociadas := ["validarCesionParcialCarteraArt51"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-52", categoria := .regla_determinista, resumen := "Fusión aprobada por SCVS bajo procedimiento JPRF y garantías para asegurados.", funcionesAsociadas := ["aprobarFusionAseguradorasArt52"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-53", categoria := .regla_determinista, resumen := "Regularización: aviso en 5 días hábiles; capital en 90 días; déficit <= 5 % en 30 días o > 5 % en 90 días.", funcionesAsociadas := ["evaluarRegularizacionDeficitArt53"] }
  , { unidadId := "art-53-innum-1", categoria := .regla_derrotable, resumen := "Facultad del Superintendente para ordenar intervención conforme a la Ley de Compañías.", funcionesAsociadas := ["procedeIntervencionEntidadArt53Innum1"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-54", categoria := .regla_determinista, resumen := "Liquidación voluntaria sujeta a no estar en forzosa, RO y mínimo 3 avisos de prensa.", funcionesAsociadas := ["tramiteLiquidacionVoluntariaArt54"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-55", categoria := .regla_determinista, resumen := "Causales de liquidación forzosa (incluye 6 meses sin operar y 15 días de abandono sin reemplazo).", funcionesAsociadas := ["configuraCausalLiquidacionForzosaArt55"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-56", categoria := .regla_determinista, resumen := "Efectos de liquidación forzosa: prohibición de nuevos contratos, pagos al delegado y no presunción por art. 22.", funcionesAsociadas := ["efectosResolucionLiquidacionForzosaArt56"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-57", categoria := .regla_derrotable, resumen := "Presunción de actos fraudulentos incluyendo pago anticipado dentro de los 60 días previos.", funcionesAsociadas := ["evaluarPresuncionActoFraudulentoArt57"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-58", categoria := .regla_determinista, resumen := "Nulidad de embargos o medidas decretadas durante la liquidación forzosa.", funcionesAsociadas := ["nulidadEmbargoDuranteLiquidacionArt58"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-59", categoria := .regla_determinista, resumen := "Representación de entidad en liquidación forzosa y exclusión de honorarios a funcionarios SCVS.", funcionesAsociadas := ["facultadesYHonorariosLiquidacionArt59"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-60", categoria := .regla_mixta, resumen := "Reclamaciones en liquidación (3 avisos >= 10 días, 60 días reclamo, 30 días demanda) y subordinación vinculada.", funcionesAsociadas := ["evaluarReclamacionEnLiquidacionArt60"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-61", categoria := .regla_determinista, resumen := "Recursos contencioso administrativos en 60 días sin efecto suspensivo de la liquidación.", funcionesAsociadas := ["evaluarRecursoContenciosoLiquidacionArt61"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-62", categoria := .regla_determinista, resumen := "Orden de prelación en liquidación en cinco grados preferentes más el Código Civil.", funcionesAsociadas := ["ordenPrelacionLiquidacionArt62"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-63", categoria := .regla_determinista, resumen := "Cálculo trimestral de reservas para riesgos en vigor durante la liquidación.", funcionesAsociadas := ["periodicidadReservasLiquidacionArt63"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-64", categoria := .regla_mixta, resumen := "Publicidad de liquidación, cese de nuevos contratos, transferencia de pólizas de vida y fideicomiso.", funcionesAsociadas := ["regimenPolizasYFideicomisoLiquidacionArt64"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-65", categoria := .regla_determinista, resumen := "Prelación de obligaciones locales en liquidación de sucursales extranjeras.", funcionesAsociadas := ["liquidacionSucursalExtranjeraArt65"] }
  , { unidadId := "art-65-innum-1", categoria := .regla_determinista, resumen := "Responsabilidad personal por déficit de administradores y accionistas >= 12 % o influencia significativa.", funcionesAsociadas := ["responsabilidadPatrimonialDeficitArt65Innum1"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-66", categoria := .regla_derrotable, resumen := "Prohibición de contratar seguros en el extranjero salvo imposibilidad local y autorización previa SCVS.", funcionesAsociadas := ["permitidoSeguroExtranjeroArt66"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-67", categoria := .regla_determinista, resumen := "Contribución del 3,5 % (ampliable hasta 5 %) sobre primas netas de seguros directos.", funcionesAsociadas := ["calcularContribucionSegurosArt67"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-68", categoria := .regla_derrotable, resumen := "Adquisición de propiedad de bienes siniestrados por aseguradora tras pago total o reemplazo parcial.", funcionesAsociadas := ["adquierePropiedadBienSiniestradoArt68"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-69", categoria := .no_operativa, resumen := "Potestad normativa de la SCVS y ejercicio exclusivo de atribuciones sobre el seguro privado.", funcionesAsociadas := [] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-70", categoria := .regla_mixta, resumen := "Recurso de apelación en 10 días y revisión extraordinaria dentro de 1 año por error evidente o documentos nuevos.", funcionesAsociadas := ["evaluarRecursoAdministrativoSCVSArt70"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-71", categoria := .regla_determinista, resumen := "Intercambio motivado de información reservada entre superintendencias bajo deber de reserva.", funcionesAsociadas := ["intercambioInfoReservadaArt71"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-72", categoria := .regla_determinista, resumen := "Valor de prueba plena de certificaciones de existencia y representación expedidas por SCVS.", funcionesAsociadas := ["valorProbatorioCertificacionSCVSArt72"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-73", categoria := .no_operativa, resumen := "Legitimación procesal del Superintendente para intervenir en juicios por infracciones.", funcionesAsociadas := [] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-74", categoria := .regla_determinista, resumen := "Concurso de ofertas obligatorio entre aseguradoras establecidas en el país para el sector público.", funcionesAsociadas := ["contratacionSegurosSectorPublicoArt74"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-75", categoria := .no_operativa, resumen := "Principio declarativo de libre competencia para condiciones de pólizas y tarifas.", funcionesAsociadas := [] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--art-79", categoria := .no_operativa, resumen := "Derogatorias expresas de leyes, decretos y resoluciones anteriores.", funcionesAsociadas := [] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Vigencia del sistema de cálculo de reservas de riesgos en curso desde el 1 de enero de 1998.", funcionesAsociadas := ["vigenciaCalculoReservasRiesgosEnCursoL3DT1"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Reclamos administrativos anteriores se tramitan con el proceso vigente a la fecha de su presentación.", funcionesAsociadas := ["regimenReclamosPreviosL3DT2"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--disposicion-transitoria-tercera", categoria := .no_operativa, resumen := "Mandato normativo a la SCVS para expedir normas, códigos de cuentas e instructivos.", funcionesAsociadas := [] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--disposicion-transitoria-cuarta", categoria := .regla_derrotable, resumen := "Ultraactividad de resoluciones administrativas previas no derogadas ni opuestas hasta nueva regulación.", funcionesAsociadas := ["ultraactividadResolucionesPreviasL3DT4"] }
  , { unidadId := "libro-iii-ley-general-de-seguros-codific--disposicion-final-unica", categoria := .no_operativa, resumen := "Carácter de ley especial, prevalencia y vigencia desde su promulgación en el Registro Oficial.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 5. Teoremas universales y pruebas de fronteras exactas
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_l2_dt16_relacionada_o_paraiso_excluidos :
    ∀ (t : TipoBeneficioBursatilL2DT16) (ej : Anios) (enBolsa enMora : Bool) (m fbd : Nat),
      t ≠ .ivaCeroComisionesBursatiles →
      evaluarBeneficiosTributariosBursatilesL2DT16 t ej enBolsa true enMora m fbd = (false, 0) := by
  intro t ej enBolsa enMora m fbd ht
  unfold evaluarBeneficiosTributariosBursatilesL2DT16
  dsimp only
  split
  · rfl
  · cases t <;> simp at ht ⊢

theorem thm_l3_art8_3_prohibido_capital_financiero_privado :
    cumpleProhibicionParticipacionFinancieraPrivadaArt8_3 true = false := by
  rfl

theorem thm_l3_art11_certificado_general_insuficiente :
    ∀ (certGen reaseg : Bool),
      habilitadoParaAsumirRiesgosPorRamoArt11 certGen false reaseg = false := by
  intro certGen reaseg
  cases certGen <;> rfl

theorem thm_l3_art14_reaseguros_implica_seguros :
    ∀ (cap : DolaresUSD) (enDinero : Bool),
      validarCapitalMinimoLegalArt14 .soloReaseguros cap enDinero = true →
      validarCapitalMinimoLegalArt14 .soloSeguros cap enDinero = true := by
  intro cap enDinero h
  cases enDinero with
  | false =>
    unfold validarCapitalMinimoLegalArt14 at h
    simp at h
  | true =>
    unfold validarCapitalMinimoLegalArt14 capitalMinimoSegurosUSDArt14 capitalMinimoReasegurosUSDArt14 at h ⊢
    simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at h ⊢
    omega

theorem thm_l3_art16_directorio_par_siempre_invalido :
    ∀ (k sup : Nat),
      (validarIntegracionDirectorioArt16 (2 * k) sup).1 = false := by
  intro k sup
  unfold validarIntegracionDirectorioArt16
  have hmod : (2 * k) % 2 = 0 := by omega
  simp [hmod]

theorem thm_l3_art35_perdidas_impiden_dividendos :
    ∀ (insuf : Bool),
      permitidoPagarDividendosORemesasArt35 true insuf = false := by
  intro insuf
  rfl

theorem thm_l3_art40_ne_bis_in_idem :
    ∀ (emp : Bool) (msbu : SBU) (ventas md vsbu n : Nat),
      n > 1 →
      validarMultaYNonBisInIdemArt40 emp msbu ventas md vsbu n = false := by
  intro emp msbu ventas md vsbu n hn
  unfold validarMultaYNonBisInIdemArt40
  have hne : decide (n ≤ maxSancionesAdminMismaCausaArt40) = false := by
    unfold maxSancionesAdminMismaCausaArt40
    simp only [decide_eq_false_iff_not]
    omega
  cases emp <;> simp [hne]

theorem thm_l3_art43_falta_prima_no_suspende_garantia :
    ∀ (aut contrag rec : Bool),
      (regimenFianzasYNoSuspensionPorPrimaArt43 aut contrag false rec).1 =
      (regimenFianzasYNoSuspensionPorPrimaArt43 aut contrag true rec).1 := by
  intro aut contrag rec
  rfl

theorem thm_l3_art56_liquidacion_impide_nuevos_contratos :
    ∀ (pagaDel art22 : Bool),
      (efectosResolucionLiquidacionForzosaArt56 true pagaDel art22).1 = false := by
  intro pagaDel art22
  rfl

theorem thm_l3_art62_prelacion_transitiva :
    ∀ (a b c : OrdenPrelacionPagoArt62),
      ordenPrelacionLiquidacionArt62 a b = true →
      ordenPrelacionLiquidacionArt62 b c = true →
      ordenPrelacionLiquidacionArt62 a c = true := by
  intro a b c hab hbc
  unfold ordenPrelacionLiquidacionArt62 at hab hbc ⊢
  simp only [decide_eq_true_eq] at hab hbc ⊢
  omega

theorem thm_l3_art67_contribucion_acotada_al_tope :
    ∀ (primas : Nat) (tasa : PuntosBase),
      (calcularContribucionSegurosArt67 primas tasa).2 ≤
      aplicarPuntosBase primas contribucionTopeSegurosBpsArt67 := by
  intro primas tasa
  unfold calcularContribucionSegurosArt67
  dsimp only
  split
  · apply Nat.div_le_div_right
    apply Nat.mul_le_mul_left
    decide
  · split
    · exact Nat.le_refl _
    · rename_i h1 h2
      apply Nat.div_le_div_right
      apply Nat.mul_le_mul_left
      omega

-- Pruebas de fronteras exactas (x-1, x, x+1) y cobertura del 100 % de funciones ejecutables
example :
    evaluarPlazoAutorizacionBolsaL2DT5 true ⟨89⟩ true = (true, false) ∧
    evaluarPlazoAutorizacionBolsaL2DT5 true ⟨90⟩ true = (true, false) ∧
    evaluarPlazoAutorizacionBolsaL2DT5 true ⟨91⟩ true = (false, true) ∧
    restitucionFondoGarantiaCasasValoresL2DT6 true true = true ∧
    restitucionFondoGarantiaCasasValoresL2DT6 false true = false ∧
    regimenAutorizacionesEnTramiteL2DT8 true = true ∧
    vigenciaNormasAutorregulacionL2DT10 true false = true ∧
    vigenciaNormasAutorregulacionL2DT10 true true = false ∧
    plazoAdecuacionParticipantesL2DT11 ⟨179⟩ true = true ∧
    plazoAdecuacionParticipantesL2DT11 ⟨180⟩ true = true ∧
    plazoAdecuacionParticipantesL2DT11 ⟨181⟩ true = false ∧
    regimenProcesosSocietariosIniciadosL2DT12 true true = true ∧
    regimenProcesosSocietariosIniciadosL2DT12 true false = false ∧
    plazoEmisionReglamentoSimplificadoL2DT13 ⟨29⟩ true = true ∧
    plazoEmisionReglamentoSimplificadoL2DT13 ⟨30⟩ true = true ∧
    plazoEmisionReglamentoSimplificadoL2DT13 ⟨31⟩ true = false ∧
    plazoImplementacionSimplificadaL2DT14 ⟨5⟩ true = true ∧
    plazoImplementacionSimplificadaL2DT14 ⟨6⟩ true = true ∧
    plazoImplementacionSimplificadaL2DT14 ⟨7⟩ true = false ∧
    publicacionGratuitaYPlazoPortalL2DT15 true ⟨29⟩ = true ∧
    publicacionGratuitaYPlazoPortalL2DT15 true ⟨30⟩ = true ∧
    publicacionGratuitaYPlazoPortalL2DT15 true ⟨31⟩ = false := by
  decide

example :
    evaluarBeneficiosTributariosBursatilesL2DT16 .exoneracionGananciaCapital ⟨0⟩ true false false 1000 10000 = (false, 0) ∧
    evaluarBeneficiosTributariosBursatilesL2DT16 .exoneracionGananciaCapital ⟨1⟩ true false false 1000 10000 = (true, 1000) ∧
    evaluarBeneficiosTributariosBursatilesL2DT16 .exoneracionGananciaCapital ⟨2⟩ true false false 1000 10000 = (true, 1000) ∧
    evaluarBeneficiosTributariosBursatilesL2DT16 .exoneracionGananciaCapital ⟨5⟩ true false false 1000 10000 = (true, 1000) ∧
    evaluarBeneficiosTributariosBursatilesL2DT16 .exoneracionGananciaCapital ⟨6⟩ true false false 1000 10000 = (false, 0) ∧
    evaluarBeneficiosTributariosBursatilesL2DT16 .exclusionPatrimonioAnticipoIR ⟨1⟩ true false false 500 10000 = (true, 500) ∧
    evaluarBeneficiosTributariosBursatilesL2DT16 .deduccionAdicionalFacturasNegociables ⟨1⟩ true false false 10000 10000 = (true, 50) ∧
    evaluarBeneficiosTributariosBursatilesL2DT16 .deduccionAdicionalFacturasNegociables ⟨1⟩ true false true 10000 10000 = (false, 0) ∧
    evaluarBeneficiosTributariosBursatilesL2DT16 .deduccionAdicionalEmisionOTitularizacion ⟨1⟩ true false false 10000 10000 = (true, 5000) ∧
    evaluarBeneficiosTributariosBursatilesL2DT16 .deduccionAdicionalEmisionOTitularizacion ⟨1⟩ true false false 200000 10000 = (true, 50000) ∧
    evaluarBeneficiosTributariosBursatilesL2DT16 .ivaCeroComisionesBursatiles ⟨1⟩ true false false 500 10000 = (true, 0) ∧
    integraSistemaSeguroPrivadoArt2 .empresaSeguros = true ∧
    integraSistemaSeguroPrivadoArt2 .personaAjenaSinCalidad = false ∧
    esCompaniaReasegurosArt4 true true = true ∧
    esIntermediarioReasegurosArt5 true true = true ∧
    esPeritoSegurosArt6 .ajustadorSiniestros true true = true ∧
    validarAsesorProductorSegurosArt7 .agenteDependienteLaboral true false 0 true = (false, true) ∧
    validarAsesorProductorSegurosArt7 .agenteDependienteLaboral true false 1 true = (true, true) ∧
    validarAsesorProductorSegurosArt7 .agenteDependienteLaboral true false 2 true = (false, true) ∧
    validarAsesorProductorSegurosArt7 .agenteMercantilIndependiente true false 0 true = (false, true) ∧
    validarAsesorProductorSegurosArt7 .agenteMercantilIndependiente true false 1 true = (true, true) ∧
    validarAsesorProductorSegurosArt7 .agenteMercantilIndependiente true false 2 true = (true, true) ∧
    validarAsesorProductorSegurosArt7 .agenciaAsesoraPersonaJuridica false true 0 true = (false, true) ∧
    validarAsesorProductorSegurosArt7 .agenciaAsesoraPersonaJuridica false true 1 true = (true, true) ∧
    validarAsesorProductorSegurosArt7 .agenciaAsesoraPersonaJuridica false true 2 true = (true, true) := by
  decide

example :
    esEntidadServiciosTecnologicosArt8_1 .blockchainSeguros = true ∧
    esEntidadServiciosTecnologicosArt8_1 .actividadNoTecnologicaAjena = false ∧
    validarFormaSocietariaTecnologicaArt8_2 .sociedadAccionesSimplificadas true = true ∧
    validarFormaSocietariaTecnologicaArt8_2 .personaNaturalUOtraForma true = false ∧
    cumpleProhibicionParticipacionFinancieraPrivadaArt8_3 false = true ∧
    requiereCalificacionPreviaTecnologicaArt8_4 true = true ∧
    prohibicionInversionTecnologicaArt8_6 true true = false ∧
    prohibicionInversionTecnologicaArt8_6 false true = true ∧
    habilitarEntornoPruebasRegulatoriasArt8_8 true true = true ∧
    regimenJuridicoYAutorizacionArt9 false false = false ∧
    regimenJuridicoYAutorizacionArt9 false true = true ∧
    evaluarPlazosConstitucionArt10 ⟨59⟩ ⟨60⟩ true = true ∧
    evaluarPlazosConstitucionArt10 ⟨60⟩ ⟨60⟩ true = true ∧
    evaluarPlazosConstitucionArt10 ⟨61⟩ ⟨60⟩ true = false ∧
    evaluarPlazosConstitucionArt10 ⟨60⟩ ⟨59⟩ true = true ∧
    evaluarPlazosConstitucionArt10 ⟨60⟩ ⟨61⟩ true = false ∧
    habilitadoParaAsumirRiesgosPorRamoArt11 true true true = true ∧
    verificarInicioOperacionesEnPlazoArt12 ⟨5⟩ true = true ∧
    verificarInicioOperacionesEnPlazoArt12 ⟨6⟩ true = true ∧
    verificarInicioOperacionesEnPlazoArt12 ⟨7⟩ true = false ∧
    requisitoAperturaSucursalOAgenciaArt13 .agenciaNacional false true = true ∧
    requisitoAperturaSucursalOAgenciaArt13 .sucursalExterior false true = false := by
  decide

example :
    validarCapitalMinimoLegalArt14 .soloSeguros ⟨7999999⟩ true = false ∧
    validarCapitalMinimoLegalArt14 .soloSeguros ⟨8000000⟩ true = true ∧
    validarCapitalMinimoLegalArt14 .soloSeguros ⟨8000001⟩ true = true ∧
    validarCapitalMinimoLegalArt14 .soloReaseguros ⟨12999999⟩ true = false ∧
    validarCapitalMinimoLegalArt14 .soloReaseguros ⟨13000000⟩ true = true ∧
    validarCapitalMinimoLegalArt14 .soloReaseguros ⟨13000001⟩ true = true ∧
    validarCapitalMinimoLegalArt14 .segurosYReaseguros ⟨12999999⟩ true = false ∧
    validarCapitalMinimoLegalArt14 .segurosYReaseguros ⟨13000000⟩ true = true ∧
    validarAumentoCapitalPagadoArt14Innum1 ⟨8000000⟩ ⟨8000000⟩ .utilidadesAcumuladas = true ∧
    validarAumentoCapitalPagadoArt14Innum1 ⟨8000000⟩ ⟨8000000⟩ .aporteDineroPrestamoPropioCompania = false ∧
    validarReservaLegalAnualArt15 10000 10000 4999 1000 = false ∧
    validarReservaLegalAnualArt15 10000 10000 5000 1000 = true ∧
    validarReservaLegalAnualArt15 10000 10000 5001 1000 = true ∧
    validarReservaLegalAnualArt15 10000 10000 5000 999 = false ∧
    validarReservaLegalAnualArt15 10000 10000 5000 1001 = true ∧
    validarIntegracionDirectorioArt16 3 3 = (false, 5, 15) ∧
    validarIntegracionDirectorioArt16 4 4 = (false, 5, 15) ∧
    validarIntegracionDirectorioArt16 5 5 = (true, 5, 15) ∧
    validarIntegracionDirectorioArt16 6 6 = (false, 5, 15) ∧
    validarIntegracionDirectorioArt16 15 15 = (true, 5, 15) ∧
    validarIntegracionDirectorioArt16 16 16 = (false, 5, 15) ∧
    validarIntegracionDirectorioArt16 17 17 = (false, 5, 15) := by
  decide

example :
    evaluarDesignacionEInhabilidadArt17 .directorPrincipalOSuplente ⟨7⟩ false true false ⟨60⟩ ⟨6⟩ true false false = true ∧
    evaluarDesignacionEInhabilidadArt17 .directorPrincipalOSuplente ⟨8⟩ false true false ⟨60⟩ ⟨6⟩ true false false = true ∧
    evaluarDesignacionEInhabilidadArt17 .directorPrincipalOSuplente ⟨9⟩ false true false ⟨60⟩ ⟨6⟩ true false false = false ∧
    evaluarDesignacionEInhabilidadArt17 .administradorOFuncionario ⟨8⟩ false false false ⟨59⟩ ⟨6⟩ true false false = true ∧
    evaluarDesignacionEInhabilidadArt17 .administradorOFuncionario ⟨8⟩ false false false ⟨60⟩ ⟨6⟩ true false false = true ∧
    evaluarDesignacionEInhabilidadArt17 .administradorOFuncionario ⟨8⟩ false false false ⟨61⟩ ⟨6⟩ true false false = false ∧
    evaluarDesignacionEInhabilidadArt17 .administradorOFuncionario ⟨8⟩ false false false ⟨60⟩ ⟨4⟩ true false false = false ∧
    evaluarDesignacionEInhabilidadArt17 .administradorOFuncionario ⟨8⟩ false false false ⟨60⟩ ⟨5⟩ true false false = false ∧
    evaluarDesignacionEInhabilidadArt17 .administradorOFuncionario ⟨8⟩ false false false ⟨60⟩ ⟨6⟩ true false false = true ∧
    validarEstablecimientoEmpresaExtranjeraArt19 true true true = true ∧
    sujecionExtranjerasYEMASArt20 true true = true ∧
    validarReservasTecnicasArt21 .riesgosEnCursoTransporteMaritimo ⟨1⟩ true false ⟨120⟩ = false ∧
    validarReservasTecnicasArt21 .riesgosEnCursoTransporteMaritimo ⟨2⟩ true false ⟨120⟩ = true ∧
    validarReservasTecnicasArt21 .riesgosEnCursoTransporteMaritimo ⟨3⟩ true false ⟨120⟩ = true ∧
    validarReservasTecnicasArt21 .riesgosEnCursoTransporteAereoOTerrestre ⟨0⟩ true false ⟨120⟩ = false ∧
    validarReservasTecnicasArt21 .riesgosEnCursoTransporteAereoOTerrestre ⟨1⟩ true false ⟨120⟩ = true ∧
    validarReservasTecnicasArt21 .riesgosEnCursoTransporteAereoOTerrestre ⟨2⟩ true false ⟨120⟩ = true ∧
    validarReservasTecnicasArt21 .riesgosEnCursoGeneralSemimensual ⟨0⟩ true true ⟨119⟩ = false ∧
    validarReservasTecnicasArt21 .riesgosEnCursoGeneralSemimensual ⟨0⟩ true true ⟨120⟩ = true ∧
    validarReservasTecnicasArt21 .riesgosEnCursoGeneralSemimensual ⟨0⟩ true true ⟨121⟩ = true := by
  decide

example :
    validarInversionesObligatoriasArt23 true 10000 5999 false 10000 1000 = false ∧
    validarInversionesObligatoriasArt23 true 10000 6000 false 10000 1000 = true ∧
    validarInversionesObligatoriasArt23 true 10000 6001 false 10000 1000 = true ∧
    validarInversionesObligatoriasArt23 true 10000 6000 false 10000 999 = true ∧
    validarInversionesObligatoriasArt23 true 10000 6000 false 10000 1001 = false ∧
    validarPolizaYTarifaArt25 true ⟨29⟩ true true = false ∧
    validarPolizaYTarifaArt25 true ⟨30⟩ true true = true ∧
    validarPolizaYTarifaArt25 true ⟨31⟩ true true = true ∧
    sancionIncumplimientoRequisitosPolizaArt26 true true = (true, true) ∧
    validarContratacionReaseguroArt27 true true = true ∧
    facultadInspeccionSinReservaArt28 false = true ∧
    validarConservacionYPublicacionArt29 .comprobanteContableYRespaldo ⟨5⟩ ⟨2⟩ true = false ∧
    validarConservacionYPublicacionArt29 .comprobanteContableYRespaldo ⟨6⟩ ⟨2⟩ true = true ∧
    validarConservacionYPublicacionArt29 .comprobanteContableYRespaldo ⟨7⟩ ⟨2⟩ true = true ∧
    validarConservacionYPublicacionArt29 .duplicadoPolizaGeneral ⟨2⟩ ⟨2⟩ true = false ∧
    validarConservacionYPublicacionArt29 .duplicadoPolizaGeneral ⟨3⟩ ⟨2⟩ true = true ∧
    validarConservacionYPublicacionArt29 .duplicadoPolizaGeneral ⟨4⟩ ⟨2⟩ true = true ∧
    validarConservacionYPublicacionArt29 .duplicadoPolizaMaritima ⟨5⟩ ⟨2⟩ true = false ∧
    validarConservacionYPublicacionArt29 .duplicadoPolizaMaritima ⟨6⟩ ⟨2⟩ true = true ∧
    validarConservacionYPublicacionArt29 .duplicadoPolizaMaritima ⟨7⟩ ⟨2⟩ true = true ∧
    validarConservacionYPublicacionArt29 .duplicadoPolizaGeneral ⟨3⟩ ⟨1⟩ true = true ∧
    validarConservacionYPublicacionArt29 .duplicadoPolizaGeneral ⟨3⟩ ⟨3⟩ true = false := by
  decide

example :
    cumplirNotificacionObservacionesSCVSArt30 true true ⟨7⟩ = true ∧
    cumplirNotificacionObservacionesSCVSArt30 true true ⟨8⟩ = true ∧
    cumplirNotificacionObservacionesSCVSArt30 true true ⟨9⟩ = false ∧
    publicacionBoletinTrimestralSCVSArt31 ⟨0⟩ true = false ∧
    publicacionBoletinTrimestralSCVSArt31 ⟨1⟩ true = true ∧
    publicacionBoletinTrimestralSCVSArt31 ⟨2⟩ true = true ∧
    publicacionBoletinTrimestralSCVSArt31 ⟨3⟩ true = true ∧
    publicacionBoletinTrimestralSCVSArt31 ⟨4⟩ true = false ∧
    requisitoAuditoriaInternaCalificadaArt31Innum1 true true = true ∧
    obligacionAuditorExternoYCalificadoraArt32 true true = true ∧
    prohibicionActividadAseguradoraNoAutorizadaArt33 false true = false ∧
    obligacionServiciosActuarialesArt33Innum1 true true = true ∧
    actividadPermitidaAseguradoraArt34 .realizacionBienesRecuperadosSiniestros = true ∧
    actividadPermitidaAseguradoraArt34 .comercioAjenoAlObjetoSocial = false ∧
    evaluarInfraccionCompetenciaDeslealArt36 .ofertaDentroDePolizaAutorizada = (true, false) ∧
    evaluarInfraccionCompetenciaDeslealArt36 .agenciamientoAseguradoraNoEstablecida = (false, true) ∧
    evaluarProhibicionAutocontratacionYSancionArt37 .directorOAdministrador false false true = (true, false) ∧
    responsabilidadPersonalInformacionFalsaArt38 true true = (true, true) ∧
    nulidadAumentoCapitalIrregularArt39 true true = true := by
  decide

example :
    validarMultaYNonBisInIdemArt40 true ⟨2⟩ 1000000 1000 470 1 = false ∧
    validarMultaYNonBisInIdemArt40 true ⟨3⟩ 1000000 1500 470 1 = true ∧
    validarMultaYNonBisInIdemArt40 true ⟨4⟩ 1000000 2000 470 1 = true ∧
    validarMultaYNonBisInIdemArt40 false ⟨29⟩ 1000000 14000 470 1 = false ∧
    validarMultaYNonBisInIdemArt40 false ⟨30⟩ 1000000 14100 470 1 = true ∧
    validarMultaYNonBisInIdemArt40 false ⟨31⟩ 1000000 14570 470 1 = true ∧
    validarMultaYNonBisInIdemArt40 false ⟨30⟩ 1000000 50000 470 1 = true ∧
    validarMultaYNonBisInIdemArt40 false ⟨30⟩ 1000000 50001 470 1 = false ∧
    validarMultaYNonBisInIdemArt40 false ⟨30⟩ 1000000 14100 470 0 = true ∧
    validarMultaYNonBisInIdemArt40 false ⟨30⟩ 1000000 14100 470 2 = false ∧
    sancionAuditoresYFuncionariosSCVSArt41 true = true ∧
    evaluarReclamoAdministrativoYPolizasPublicasArt42 false ⟨29⟩ ⟨30⟩ ⟨10⟩ false true = (true, false) ∧
    evaluarReclamoAdministrativoYPolizasPublicasArt42 false ⟨30⟩ ⟨30⟩ ⟨10⟩ false true = (true, false) ∧
    evaluarReclamoAdministrativoYPolizasPublicasArt42 false ⟨31⟩ ⟨30⟩ ⟨10⟩ false true = (false, false) ∧
    evaluarReclamoAdministrativoYPolizasPublicasArt42 false ⟨30⟩ ⟨29⟩ ⟨10⟩ false true = (true, false) ∧
    evaluarReclamoAdministrativoYPolizasPublicasArt42 false ⟨30⟩ ⟨31⟩ ⟨10⟩ false true = (false, false) ∧
    evaluarReclamoAdministrativoYPolizasPublicasArt42 false ⟨30⟩ ⟨30⟩ ⟨9⟩ false true = (true, false) ∧
    evaluarReclamoAdministrativoYPolizasPublicasArt42 false ⟨30⟩ ⟨30⟩ ⟨11⟩ false true = (false, true) ∧
    evaluarReclamoAdministrativoYPolizasPublicasArt42 true ⟨30⟩ ⟨30⟩ ⟨9⟩ false true = (true, false) ∧
    evaluarReclamoAdministrativoYPolizasPublicasArt42 true ⟨30⟩ ⟨30⟩ ⟨10⟩ false true = (true, false) ∧
    evaluarReclamoAdministrativoYPolizasPublicasArt42 true ⟨30⟩ ⟨30⟩ ⟨11⟩ false true = (false, true) := by
  decide

example :
    limitesYPlazoRegistroFianzaArt44 100 100 100 ⟨14⟩ = true ∧
    limitesYPlazoRegistroFianzaArt44 100 100 100 ⟨15⟩ = true ∧
    limitesYPlazoRegistroFianzaArt44 100 100 100 ⟨16⟩ = false ∧
    terminaResponsabilidadFianzaArt45 .pagoFianza = true ∧
    terminaResponsabilidadFianzaArt45 .faltaPagoPrimaSinCausalLegal = false ∧
    compensacionYExcepcionesFianzaArt46 500 200 = 300 ∧
    accionReembolsoYCertificadoDeudoresArt47 true true = true ∧
    aprobarCesionTotalNegociosArt48 true true = (true, true) ∧
    procedimientoNotificacionCesionTotalArt49 2 ⟨3⟩ true false false = false ∧
    procedimientoNotificacionCesionTotalArt49 3 ⟨3⟩ true false false = true ∧
    procedimientoNotificacionCesionTotalArt49 4 ⟨3⟩ true false false = true ∧
    procedimientoNotificacionCesionTotalArt49 3 ⟨2⟩ true false false = false ∧
    procedimientoNotificacionCesionTotalArt49 3 ⟨4⟩ true false false = false ∧
    condicionesYGarantiaCesionTotalArt50 true true ⟨1⟩ = (true, false) ∧
    condicionesYGarantiaCesionTotalArt50 true true ⟨2⟩ = (true, true) ∧
    condicionesYGarantiaCesionTotalArt50 true true ⟨3⟩ = (true, true) ∧
    validarCesionParcialCarteraArt51 true true ⟨7⟩ false = true ∧
    validarCesionParcialCarteraArt51 true true ⟨8⟩ false = true ∧
    validarCesionParcialCarteraArt51 true true ⟨9⟩ false = false ∧
    aprobarFusionAseguradorasArt52 true true true = true := by
  decide

example :
    evaluarRegularizacionDeficitArt53 true ⟨0⟩ ⟨4⟩ ⟨90⟩ true = (true, false) ∧
    evaluarRegularizacionDeficitArt53 true ⟨0⟩ ⟨5⟩ ⟨90⟩ true = (true, false) ∧
    evaluarRegularizacionDeficitArt53 true ⟨0⟩ ⟨6⟩ ⟨90⟩ true = (false, false) ∧
    evaluarRegularizacionDeficitArt53 true ⟨0⟩ ⟨5⟩ ⟨89⟩ true = (true, false) ∧
    evaluarRegularizacionDeficitArt53 true ⟨0⟩ ⟨5⟩ ⟨91⟩ true = (false, true) ∧
    evaluarRegularizacionDeficitArt53 false ⟨499⟩ ⟨5⟩ ⟨30⟩ true = (true, false) ∧
    evaluarRegularizacionDeficitArt53 false ⟨500⟩ ⟨5⟩ ⟨30⟩ true = (true, false) ∧
    evaluarRegularizacionDeficitArt53 false ⟨500⟩ ⟨5⟩ ⟨31⟩ true = (false, true) ∧
    evaluarRegularizacionDeficitArt53 false ⟨501⟩ ⟨5⟩ ⟨31⟩ true = (true, false) ∧
    evaluarRegularizacionDeficitArt53 false ⟨501⟩ ⟨5⟩ ⟨90⟩ true = (true, false) ∧
    evaluarRegularizacionDeficitArt53 false ⟨501⟩ ⟨5⟩ ⟨91⟩ true = (false, true) ∧
    procedeIntervencionEntidadArt53Innum1 true true = true ∧
    tramiteLiquidacionVoluntariaArt54 false true true 2 = false ∧
    tramiteLiquidacionVoluntariaArt54 false true true 3 = true ∧
    tramiteLiquidacionVoluntariaArt54 false true true 4 = true ∧
    configuraCausalLiquidacionForzosaArt55 .noInicioOperacionesEnSeisMeses ⟨5⟩ ⟨0⟩ = false ∧
    configuraCausalLiquidacionForzosaArt55 .noInicioOperacionesEnSeisMeses ⟨6⟩ ⟨0⟩ = false ∧
    configuraCausalLiquidacionForzosaArt55 .noInicioOperacionesEnSeisMeses ⟨7⟩ ⟨0⟩ = true ∧
    configuraCausalLiquidacionForzosaArt55 .abandonoAdministradoresSinReemplazo ⟨0⟩ ⟨14⟩ = false ∧
    configuraCausalLiquidacionForzosaArt55 .abandonoAdministradoresSinReemplazo ⟨0⟩ ⟨15⟩ = false ∧
    configuraCausalLiquidacionForzosaArt55 .abandonoAdministradoresSinReemplazo ⟨0⟩ ⟨16⟩ = true := by
  decide

example :
    evaluarPresuncionActoFraudulentoArt57 .pagoAnticipadoAcreedor ⟨59⟩ = true ∧
    evaluarPresuncionActoFraudulentoArt57 .pagoAnticipadoAcreedor ⟨60⟩ = true ∧
    evaluarPresuncionActoFraudulentoArt57 .pagoAnticipadoAcreedor ⟨61⟩ = false ∧
    nulidadEmbargoDuranteLiquidacionArt58 true false = true ∧
    facultadesYHonorariosLiquidacionArt59 true true = false ∧
    evaluarReclamacionEnLiquidacionArt60 2 ⟨10⟩ ⟨60⟩ ⟨30⟩ false false = (false, true, true) ∧
    evaluarReclamacionEnLiquidacionArt60 3 ⟨10⟩ ⟨60⟩ ⟨30⟩ false false = (true, true, true) ∧
    evaluarReclamacionEnLiquidacionArt60 4 ⟨10⟩ ⟨60⟩ ⟨30⟩ false false = (false, true, true) ∧
    evaluarReclamacionEnLiquidacionArt60 3 ⟨9⟩ ⟨60⟩ ⟨30⟩ false false = (false, true, true) ∧
    evaluarReclamacionEnLiquidacionArt60 3 ⟨11⟩ ⟨60⟩ ⟨30⟩ false false = (true, true, true) ∧
    evaluarReclamacionEnLiquidacionArt60 3 ⟨10⟩ ⟨59⟩ ⟨30⟩ false false = (true, true, true) ∧
    evaluarReclamacionEnLiquidacionArt60 3 ⟨10⟩ ⟨61⟩ ⟨30⟩ false false = (false, true, true) ∧
    evaluarReclamacionEnLiquidacionArt60 3 ⟨10⟩ ⟨60⟩ ⟨29⟩ false false = (true, true, true) ∧
    evaluarReclamacionEnLiquidacionArt60 3 ⟨10⟩ ⟨60⟩ ⟨31⟩ false false = (true, false, true) ∧
    evaluarRecursoContenciosoLiquidacionArt61 ⟨59⟩ false = true ∧
    evaluarRecursoContenciosoLiquidacionArt61 ⟨60⟩ false = true ∧
    evaluarRecursoContenciosoLiquidacionArt61 ⟨61⟩ false = false ∧
    rangoPrelacionLiquidacionArt62 .deudasVidaSiniestrosRescatesYCostas = 1 ∧
    rangoPrelacionLiquidacionArt62 .siniestrosRamosGeneralesPrivilegiados = 2 ∧
    rangoPrelacionLiquidacionArt62 .obligacionesLaboralesEIESS = 3 ∧
    rangoPrelacionLiquidacionArt62 .valoresPagadosCOSEDEFondoLiquidezYSeguroPrivado = 4 ∧
    rangoPrelacionLiquidacionArt62 .impuestosYContribuciones = 5 ∧
    rangoPrelacionLiquidacionArt62 .otrosCreditosCodigoCivil = 6 ∧
    ordenPrelacionLiquidacionArt62 .deudasVidaSiniestrosRescatesYCostas .siniestrosRamosGeneralesPrivilegiados = true ∧
    ordenPrelacionLiquidacionArt62 .impuestosYContribuciones .obligacionesLaboralesEIESS = false := by
  decide

example :
    periodicidadReservasLiquidacionArt63 ⟨0⟩ = false ∧
    periodicidadReservasLiquidacionArt63 ⟨1⟩ = true ∧
    periodicidadReservasLiquidacionArt63 ⟨2⟩ = true ∧
    periodicidadReservasLiquidacionArt63 ⟨3⟩ = true ∧
    periodicidadReservasLiquidacionArt63 ⟨4⟩ = false ∧
    regimenPolizasYFideicomisoLiquidacionArt64 false true true = (true, true) ∧
    liquidacionSucursalExtranjeraArt65 1000 700 = (700, 300) ∧
    responsabilidadPatrimonialDeficitArt65Innum1 false ⟨1199⟩ false false = (false, true) ∧
    responsabilidadPatrimonialDeficitArt65Innum1 false ⟨1200⟩ false false = (true, true) ∧
    responsabilidadPatrimonialDeficitArt65Innum1 false ⟨1201⟩ false false = (true, true) ∧
    permitidoSeguroExtranjeroArt66 .otroRiesgoEnTerritorioEcuatoriano false true true = true ∧
    permitidoSeguroExtranjeroArt66 .seguroPersonasAseguradoEnPais false true true = false ∧
    calcularContribucionSegurosArt67 10000 ⟨349⟩ = (false, 350) ∧
    calcularContribucionSegurosArt67 10000 ⟨350⟩ = (true, 350) ∧
    calcularContribucionSegurosArt67 10000 ⟨351⟩ = (true, 351) ∧
    calcularContribucionSegurosArt67 10000 ⟨499⟩ = (true, 499) ∧
    calcularContribucionSegurosArt67 10000 ⟨500⟩ = (true, 500) ∧
    calcularContribucionSegurosArt67 10000 ⟨501⟩ = (false, 500) ∧
    adquierePropiedadBienSiniestradoArt68 false true false = true ∧
    evaluarRecursoAdministrativoSCVSArt70 false false ⟨9⟩ ⟨1⟩ false = true ∧
    evaluarRecursoAdministrativoSCVSArt70 false false ⟨10⟩ ⟨1⟩ false = true ∧
    evaluarRecursoAdministrativoSCVSArt70 false false ⟨11⟩ ⟨1⟩ false = false ∧
    evaluarRecursoAdministrativoSCVSArt70 true false ⟨10⟩ ⟨0⟩ true = true ∧
    evaluarRecursoAdministrativoSCVSArt70 true false ⟨10⟩ ⟨1⟩ true = true ∧
    evaluarRecursoAdministrativoSCVSArt70 true false ⟨10⟩ ⟨2⟩ true = false ∧
    intercambioInfoReservadaArt71 true true = true ∧
    valorProbatorioCertificacionSCVSArt72 true = true ∧
    contratacionSegurosSectorPublicoArt74 true true = true ∧
    vigenciaCalculoReservasRiesgosEnCursoL3DT1 ⟨1997, 12, 31⟩ = false ∧
    vigenciaCalculoReservasRiesgosEnCursoL3DT1 ⟨1998, 1, 1⟩ = true ∧
    vigenciaCalculoReservasRiesgosEnCursoL3DT1 ⟨1998, 1, 2⟩ = true ∧
    regimenReclamosPreviosL3DT2 true true = true ∧
    ultraactividadResolucionesPreviasL3DT4 false false false = true := by
  decide

end LeyesEc.Fase7B.NivelA.COMF.Bloque09
