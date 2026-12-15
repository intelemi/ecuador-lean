import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COMF.Bloque05

Formalización granular integral de las 131 unidades del Bloque05 del
**Código Orgánico Monetario y Financiero (COMF)**
(`codigo-organico-monetario-y-financiero`, Arts. 440–520, Disposiciones Generales 1–31
y Disposiciones Transitorias 1–20):
- Sector Financiero Popular y Solidario: administradores, cooperativas de ahorro y crédito
  abiertas/cerradas, segmento 1 (> USD 80M, cupos 10 % / 1 %, redención 5 %, auditoría > USD 5M),
  mutualistas (límite 6 %, patrimonio ≥ USD 1,8M, reserva 10 % hasta 100 %), cajas centrales (≥ 20 socias)
  y servicios auxiliares (Arts. 440–477)
- Régimen del cheque: requisitos formales, endoso (máx. 3), plazos de presentación (20 / 90 días),
  revocatoria y prescripción (6 meses), multa por insuficiencia de fondos (10 %), pago hasta 13 meses,
  falsificación y sanciones (1–30 SBU) (Arts. 478–520)
- Disposiciones Generales Primera a Trigésima Primera: conversión (25.000 sucres/USD, UVC, SMVG USD 4,
  16,82 %), retención temporal (15 días), pasivos inmovilizados (5 / 10 años, 25 % SBU), contribución
  SOLCA (0,5 %–0,01 %, 48 h, 50 %/50 %), cobertura 100 % monedas/dinero electrónico (D.G. 1–31)
- Disposiciones Transitorias Primera a Vigésima: adecuación de redes y auxiliares, Catastro Público,
  COSEDE (USD 40M aporte PGE, USD 1.000 cobertura inicial) y reestructura BCE (D.T. 1–20).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COMF.Bloque05

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-monetario-y-financiero"
def codigoPadre : String := "COMF"
def bloqueId : String := "Bloque05"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-440", "art-441", "art-442", "art-443", "art-444", "art-445", "art-446", "art-446-1"
  , "art-447", "art-448", "art-449", "art-450", "art-451", "art-452", "art-453", "art-454"
  , "art-455", "art-456", "art-457", "art-458", "art-460", "art-461", "art-462", "art-463"
  , "art-464", "art-465", "art-466", "art-467", "art-468", "art-469", "art-470", "art-471"
  , "art-472", "art-473", "art-474", "art-475", "art-476", "art-477", "art-478", "art-479"
  , "art-480", "art-481", "art-482", "art-483", "art-484", "art-485", "art-486", "art-487"
  , "art-488", "art-489", "art-490", "art-491", "art-492", "art-493", "art-494", "art-495"
  , "art-496", "art-497", "art-498", "art-499", "art-500", "art-501", "art-502", "art-503"
  , "art-504", "art-505", "art-506", "art-507", "art-508", "art-509", "art-510", "art-511"
  , "art-512", "art-513", "art-514", "art-515", "art-516", "art-517", "art-518", "art-519"
  , "art-520", "disposicion-general-primera", "disposicion-general-segunda"
  , "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta"
  , "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava"
  , "disposicion-general-novena", "disposicion-general-decima"
  , "disposicion-general-decima-primera", "disposicion-general-decima-segunda"
  , "disposicion-general-decima-tercera", "disposicion-general-decima-cuarta"
  , "disposicion-general-decima-quinta", "disposicion-general-decima-septima"
  , "disposicion-general-decima-octava", "disposicion-general-decimo-novena"
  , "disposicion-general-vigesima", "disposicion-general-vigesima-primera"
  , "disposicion-general-vigesima-segunda", "disposicion-general-vigesima-tercera"
  , "disposicion-general-vigesima-cuarta", "disposicion-general-vigesima-quinta"
  , "disposicion-general-vigesima-sexta", "disposicion-general-vigesima-septima"
  , "disposicion-general-vigesima-octava", "disposicion-general-vigesima-novena"
  , "disposicion-general-trigesima", "disposicion-general-trigesima-primera"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta"
  , "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TipoCooperativaArt445 where
  | abierta
  | cerrada
  deriving DecidableEq, Repr, BEq

inductive DestinoInversionCoopArt452 where
  | mismoSectorFinanciero
  | mercadoSecundarioValores
  | entidadFinancieraPrivada
  deriving DecidableEq, Repr, BEq

inductive ProhibicionCoopArt457 where
  | adquirirAccionesPrivadasSinArt443
  | concederPreferenciasOPrivilegios
  | exigirAportesExtraordinariosANuevos
  | usarCargoParaContratosPersonales
  | compartirBeneficiosLOEPSConAjenos
  | lucrarFraudulentamente
  | ocultarOAlterarInformes
  deriving DecidableEq, Repr, BEq

inductive OrigenChequeArt493 where
  | giradoYPagaderoEnEcuador
  | giradoEnExteriorPagaderoEnEcuador
  | giradoEnEcuadorPagaderoEnExterior
  deriving DecidableEq, Repr, BEq

inductive FormaProtestoChequeArt504 where
  | declaracionGiradoEnCheque
  | actaNotarioPublico
  | declaracionCamaraCompensacion
  deriving DecidableEq, Repr, BEq

inductive SectorAlivioExcepcionDG30 where
  | turisticoRegistrado
  | agricolaPecuarioSilvicola
  | pesqueroArtesanalOAcuicola
  | otroAfectadoEnEstadoExcepcion
  | noAfectado
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes legales numéricas del Bloque05
-- ============================================================================

def maxGradoConsanguinidadRepLegalArt440 : Nat := 4
def maxGradoAfinidadRepLegalArt440 : Nat := 2

def diasConvocatoriaAsambleaRemocionArt441 : Dias := ⟨3⟩
def maxDiasAsambleaRemocionArt441 : Dias := ⟨30⟩
def maxDiasLiquidacionTrasRemocionArt441 : Dias := ⟨90⟩

def umbralActivosSegmento1USDArt447 : DolaresUSD := ⟨80000000⟩

def bpsMaxCupoGrupoSeg1Art450 : PuntosBase := ⟨1000⟩
def bpsMaxCupoIndividualSeg1Art450 : PuntosBase := ⟨100⟩

def bpsMaxRedencionCapitalSeg1Art453 : PuntosBase := ⟨500⟩
def umbralActivosAuditoriaCoopUSDArt455 : DolaresUSD := ⟨5000000⟩

def bpsMaxCertificadosSocioMutualistaArt463 : PuntosBase := ⟨600⟩
def patrimonioMinimoMutualistaUSDArt464 : DolaresUSD := ⟨1800000⟩
def bpsMinReservaAnualMutualistaArt464 : PuntosBase := ⟨1000⟩
def bpsTopeReservaMutualistaArt464 : PuntosBase := ⟨10000⟩
def bpsMaxInversionViviendaMutualistaArt465 : PuntosBase := ⟨10000⟩

def minSociasCajaCentralArt468 : Nat := 20

def maxEndososChequeArt485 : Nat := 3
def plazoPresentacionChequeEcuadorDiasArt493 : Dias := ⟨20⟩
def plazoPresentacionChequeExteriorDiasArt493 : Dias := ⟨90⟩
def mesesRetencionChequeRevocadoArt495 : Meses := ⟨6⟩
def bpsMultaChequeProtestadoArt499 : PuntosBase := ⟨1000⟩
def mesesPrescripcionChequeArt512 : Meses := ⟨6⟩
def maxMesesPagoChequeArt517 : Meses := ⟨13⟩
def mesesReclamoEstadoCuentaFalsificadoArt518 : Meses := ⟨6⟩
def minMultaChequesSBUArt520 : SBU := ⟨1⟩
def maxMultaChequesSBUArt520 : SBU := ⟨30⟩

def sucresPorDolarDG3 : Nat := 25000
def valorUVCDiezMilesimasUSD_DG3 : Nat := 26289
def valorSMVGDolaresDG3 : DolaresUSD := ⟨4⟩
def bpsInteresTributarioConvertidoDG3 : PuntosBase := ⟨1682⟩

def plazoCaducidadRetencionDiasDG5 : Dias := ⟨15⟩
def bpsUmbralSaldoMenorSBU_DG6 : PuntosBase := ⟨2500⟩
def aniosInmovilizacionMenorDG6 : Anios := ⟨5⟩
def aniosInmovilizacionMayorDG6 : Anios := ⟨10⟩

def bpsContribucionTotalPlanillaDG11 : PuntosBase := ⟨100⟩
def bpsTramoIECEDG11 : PuntosBase := ⟨50⟩
def bpsTramoSECAPDG11 : PuntosBase := ⟨50⟩

def bpsContribucionSolcaDefaultDG14 : PuntosBase := ⟨50⟩
def bpsContribucionSolcaMinDG14 : PuntosBase := ⟨1⟩
def maxHorasRezagoDepositoSolcaDG14 : Horas := ⟨48⟩
def bpsMitadRepartoSolcaDG14 : PuntosBase := ⟨5000⟩
def diasVigenciaSolcaDG14 : Dias := ⟨30⟩

def bpsMaxAporteFondoGarantiasDG21 : PuntosBase := ⟨5000⟩
def bpsRemanenteBCEDG24 : PuntosBase := ⟨7000⟩
def bpsRemanenteEntidadPublicaDG24 : PuntosBase := ⟨3000⟩
def bpsCoberturaReservaPrimerSistemaDG27 : PuntosBase := ⟨10000⟩

def plazoServidoresMaternidadDiasDT2 : Dias := ⟨180⟩
def plazoResolucionReclamosDiasDT3 : Dias := ⟨180⟩
def plazoTransferenciaExpedientesDiasDT3 : Dias := ⟨30⟩
def maxProrrogaResolucionAniosDT3 : Anios := ⟨1⟩
def plazoCalificacionRedesPagoAniosDT4 : Anios := ⟨1⟩
def plazoSolicitudAuxiliaresDiasDT5 : Dias := ⟨90⟩
def plazoPublicacionAuxiliaresDiasDT6 : Dias := ⟨180⟩
def plazoMecanismoCompensacionSFPSDiasDT7 : Dias := ⟨180⟩
def plazoReformaFondoGarantiaDiasDT8 : Dias := ⟨90⟩
def plazoBaseCertificadosMesesDT9 : Meses := ⟨18⟩
def plazoAmpliacionCertificadosMesesDT9 : Meses := ⟨18⟩
def plazoConversionCatastroDiasDT10 : Dias := ⟨90⟩
def plazoSupervisionProgresivaAniosDT11 : Anios := ⟨3⟩
def plazoTransformacionCOSEDEDiasDT12 : Dias := ⟨60⟩
def plazoTransferenciaFideicomisosDiasDT13 : Dias := ⟨60⟩
def aporteUnicoPGESeguroSFPSUSD_DT13 : DolaresUSD := ⟨40000000⟩
def coberturaMinimaTransitoriaSFPSUSD_DT14 : DolaresUSD := ⟨1000⟩
def plazoSinReciprocidadTributariaAniosDT15 : Anios := ⟨4⟩
def plazoEscalaRemunerativaDiasDT17 : Dias := ⟨180⟩
def plazoReversoInteresesDiasDT18 : Dias := ⟨30⟩
def anioInicioGestionActivosBCEDT19 : Nat := 2014
def plazoReestructuraBCEAniosDT20 : Anios := ⟨1⟩
def aniosRetrospectivosDenunciaBCEDT20 : Anios := ⟨5⟩

-- ============================================================================
-- 3. Funciones ejecutables puras y totales por artículo
-- ============================================================================

/-- Art. 440 COMF: inhabilidad de representante legal del SFPS por vínculo conyugal,
    unión de hecho o parentesco hasta 4.° grado de consanguinidad o 2.° de afinidad
    con miembros de los consejos de administración o vigilancia. -/
def representanteLegalSFPSHabilitadoArt440
    (esConyugeOConvivienteConsejero : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  !esConyugeOConvivienteConsejero &&
  !(gradoConsanguinidad > 0 && gradoConsanguinidad ≤ maxGradoConsanguinidadRepLegalArt440) &&
  !(gradoAfinidad > 0 && gradoAfinidad ≤ maxGradoAfinidadRepLegalArt440)

/-- Art. 441 COMF: evaluación de causal de remoción, oportunidad de convocatoria (3 días),
    asamblea (≤ 30 días) y liquidación forzosa si persiste incumplimiento tras 90 días. -/
def evaluarRemocionYPlazosConsejoArt441
    (existeCausalRemocion : Bool)
    (diasConvocatoria diasAsamblea diasSinSubsanar : Dias) : String :=
  if !existeCausalRemocion then "sin_causal_remocion"
  else if diasSinSubsanar.valor > maxDiasLiquidacionTrasRemocionArt441.valor then "liquidacion_forzosa"
  else if diasConvocatoria.valor ≤ diasConvocatoriaAsambleaRemocionArt441.valor &&
          diasAsamblea.valor ≤ maxDiasAsambleaRemocionArt441.valor then "asamblea_en_plazo"
  else "convocatoria_por_organismo_control"

/-- Art. 443 COMF: participación del SFPS en entidades de servicios financieros (excepto
    casas de cambio) y servicios auxiliares, sujeta a consolidación como grupo. -/
def participacionGrupoSFPSValidaArt443
    (esCasaCambio consolidaBalances : Bool) : Bool :=
  !esCasaCambio && consolidaBalances

/-- Art. 445 COMF: intermediación financiera con clientes/terceros según cooperativa abierta o cerrada. -/
def intermediacionConTercerosCoopPermitidaArt445
    (tipo : TipoCooperativaArt445) (tieneAutorizacionSEPS : Bool) : Bool :=
  match tipo with
  | .abierta => tieneAutorizacionSEPS
  | .cerrada => false

/-- Art. 446 COMF: actividades no financieras múltiples en cooperativas (prohibidas en segmento 1),
    condicionadas a vínculo territorial, contabilidad separada y fondos distintos a depósitos. -/
def actividadNoFinancieraCoopPermitidaArt446
    (esSegmento1 vinculadaDesarrolloTerritorial contabilidadSeparada fondosPropiosNoDepositos : Bool) : Bool :=
  !esSegmento1 && vinculadaDesarrolloTerritorial && contabilidadSeparada && fondosPropiosNoDepositos

/-- Art. 446.1 COMF: transformación voluntaria de cooperativa en sociedad anónima privada
    bajo decisión de Asamblea General de representantes y requisitos JPRF/JPRM. -/
def transformacionCoopASociedadAnonimaValidaArt446_1
    (decisionAsambleaRepresentantes cumpleRequisitosRegulacion : Bool) : Bool :=
  decisionAsambleaRepresentantes && cumpleRequisitosRegulacion

/-- Art. 447 COMF: pertenencia automática al Segmento 1 cuando los activos superan USD 80.000.000. -/
def esSegmento1CooperativaArt447 (activosUSD : DolaresUSD) : Bool :=
  decide (activosUSD.valor > umbralActivosSegmento1USDArt447.valor)

/-- Art. 448 COMF: perfeccionamiento de capitalización y exigencia de autorización escrita
    cuando involucra transferencia de ahorros o depósitos del socio. -/
def capitalizacionCoopValidaArt448
    (nuevoAporteOResolucionAsamblea transfiereAhorrosODepositos autorizacionEscritaSocio : Bool) : Bool :=
  nuevoAporteOResolucionAsamblea && (!transfiereAhorrosODepositos || autorizacionEscritaSocio)

/-- Art. 450 COMF: cupos de crédito y garantías de grupo en Segmento 1 (10 % grupo, 1 % individual)
    y regla de aprobación por consejo de administración con reporte al de vigilancia;
    no aplicable como vinculación administrativa a cajas centrales. -/
def cupoCreditoVinculadoSeg1ValidoArt450
    (esCajaCentral aprobadoConsejoAdmin reportadoVigilancia : Bool)
    (creditoGrupo creditoIndividual patrimonioTecnico : DolaresUSD) : Bool :=
  if esCajaCentral then true
  else
    aprobadoConsejoAdmin &&
    reportadoVigilancia &&
    creditoGrupo.valor ≤ aplicarPuntosBase patrimonioTecnico.valor bpsMaxCupoGrupoSeg1Art450 &&
    creditoIndividual.valor ≤ aplicarPuntosBase patrimonioTecnico.valor bpsMaxCupoIndividualSeg1Art450

/-- Art. 451 COMF: emisión de órdenes de pago de cooperativas contra depósitos hacia otras
    cooperativas conforme normas JPRF y convenios suscritos. -/
def ordenPagoEntreCooperativasValidaArt451
    (contraDepositosSocio cumpleNormasJPRF existeConvenio : Bool) : Bool :=
  contraDepositosSocio && cumpleNormasJPRF && existeConvenio

/-- Art. 452 COMF: orden legal de prelación para inversiones de cooperativas de ahorro y crédito. -/
def prioridadInversionCoopArt452 (destino : DestinoInversionCoopArt452) : Nat :=
  match destino with
  | .mismoSectorFinanciero => 1
  | .mercadoSecundarioValores => 2
  | .entidadFinancieraPrivada => 2

/-- Art. 453 COMF: redención del capital social en Segmento 1 limitada al 5 % anual del capital social
    (excepto fallecimiento del socio), sin infringir patrimonio técnico/solvencia ni supervisión intensiva. -/
def redencionCapitalCoopSeg1PermitidaArt453
    (porFallecimientoSocio infringePatrimonioOSolvencia enSupervisionIntensiva : Bool)
    (montoRedencionAcumulada capitalSocialAnterior : DolaresUSD) : Bool :=
  if infringePatrimonioOSolvencia || enSupervisionIntensiva then false
  else if porFallecimientoSocio then true
  else decide (montoRedencionAcumulada.valor ≤ aplicarPuntosBase capitalSocialAnterior.valor bpsMaxRedencionCapitalSeg1Art453)

/-- Art. 455 COMF: obligatoriedad de auditor interno y externo cuando los activos superan USD 5.000.000. -/
def requiereAuditoresInternoYExternoCoopArt455 (activosUSD : DolaresUSD) : Bool :=
  decide (activosUSD.valor > umbralActivosAuditoriaCoopUSDArt455.valor)

/-- Art. 456 COMF: colaboración de organismos de integración y entidades en supervisión auxiliar. -/
def supervisionAuxiliarCoopValidaArt456
    (cumpleCondicionesSEPS asumeResponsabilidadIntegral : Bool) : Bool :=
  cumpleCondicionesSEPS && asumeResponsabilidadIntegral

/-- Art. 457 COMF: clasificación de sanciones a prohibiciones de cooperativas
    (numerales 1, 5, 6, 7 muy graves; 2, 3, 4 graves; excepción Art. 443 en numeral 1). -/
def sancionProhibicionCoopArt457
    (prohibicion : ProhibicionCoopArt457) (amparadoEnArt443 : Bool) : String :=
  match prohibicion with
  | .adquirirAccionesPrivadasSinArt443 =>
      if amparadoEnArt443 then "permitido" else "infraccion_muy_grave"
  | .compartirBeneficiosLOEPSConAjenos | .lucrarFraudulentamente | .ocultarOAlterarInformes =>
      "infraccion_muy_grave"
  | .concederPreferenciasOPrivilegios | .exigirAportesExtraordinariosANuevos | .usarCargoParaContratosPersonales =>
      "infraccion_grave"

/-- Art. 458 COMF: régimen de entidades asociativas/solidarias, cajas/bancos comunales y cajas de ahorro:
    prohibido captar de terceros y crédito exclusivo a socios. -/
def operacionCajaBancoComunalValidaArt458
    (captaFondosTerceros creditoExclusivoASocios : Bool) : Bool :=
  !captaFondosTerceros && creditoExclusivoASocios

/-- Art. 463 COMF: participación societaria en mutualistas: un socio un voto, máximo 6 % del capital,
    sin restricción arbitraria de ingreso tras alcanzar capital mínimo. -/
def participacionSocioMutualistaValidaArt463
    (certificadosSocio capitalTotal : DolaresUSD) (votosAsignados : Nat)
    (capitalMinimoAlcanzado restringeNuevoIngreso : Bool) : Bool :=
  votosAsignados == 1 &&
  certificadosSocio.valor ≤ aplicarPuntosBase capitalTotal.valor bpsMaxCertificadosSocioMutualistaArt463 &&
  !(capitalMinimoAlcanzado && restringeNuevoIngreso)

/-- Art. 464 COMF: patrimonio mínimo de mutualistas (USD 1.800.000) y destino anual a reserva legal
    irrepartible (≥ 10 % de utilidades mientras la reserva sea inferior al 100 % del capital social). -/
def patrimonioYReservaMutualistaValidosArt464
    (patrimonioUSD reservaActualUSD capitalSocialUSD utilidadesAnualesUSD aporteReservaUSD : DolaresUSD) : Bool :=
  let cumplePatrimonio := patrimonioUSD.valor ≥ patrimonioMinimoMutualistaUSDArt464.valor
  let topeReserva := aplicarPuntosBase capitalSocialUSD.valor bpsTopeReservaMutualistaArt464
  let minAporte := aplicarPuntosBase utilidadesAnualesUSD.valor bpsMinReservaAnualMutualistaArt464
  let cumpleReserva :=
    if reservaActualUSD.valor ≥ topeReserva then true
    else aporteReservaUSD.valor ≥ minAporte
  cumplePatrimonio && cumpleReserva

/-- Art. 465 COMF: inversiones propias de mutualistas en vivienda/construcción (≤ 100 % patrimonio
    técnico, ningún proyecto individual puede tomar 100 % del cupo) y exoneración en vivienda social. -/
def inversionYExoneracionMutualistaArt465
    (inversionTotalUSD mayorProyectoUSD patrimonioTecnicoUSD : DolaresUSD)
    (esViviendaInteresSocial : Bool) : Bool × Bool :=
  let cupoTotal := aplicarPuntosBase patrimonioTecnicoUSD.valor bpsMaxInversionViviendaMutualistaArt465
  let cumpleCupo :=
    inversionTotalUSD.valor ≤ cupoTotal &&
    (cupoTotal == 0 || mayorProyectoUSD.valor < cupoTotal)
  (cumpleCupo, esViviendaInteresSocial)

/-- Art. 468 COMF: constitución de Cajas Centrales con mínimo 20 cooperativas o mutualistas y
    operaciones de segundo piso exclusivamente con cooperativas/mutualistas previa autorización SEPS. -/
def cajaCentralConstitucionYOperacionValidaArt468
    (numEntidadesSocias : Nat) (contraparteEsCoopOMutualista autorizadaSEPS : Bool) : Bool :=
  numEntidadesSocias ≥ minSociasCajaCentralArt468 && contraparteEsCoopOMutualista && autorizadaSEPS

/-- Art. 470 COMF: operaciones autorizadas a Cajas Centrales (autorización SEPS, autorización BCE
    para cámara de compensación y portafolio restringido a títulos de finanzas públicas o BCE). -/
def operacionCajaCentralValidaArt470
    (autorizadaSEPS esCamaraCompensacion autorizadaBCE esTituloFinanzasOBCE : Bool) : Bool :=
  autorizadaSEPS &&
  (!esCamaraCompensacion || autorizadaBCE) &&
  esTituloFinanzasOBCE

/-- Art. 472 COMF: aporte obligatorio al fondo de liquidez e inaplicabilidad de cupos Art. 450 y vinculación. -/
def regimenEspecialCajaCentralArt472 (aportaFondoLiquidez : Bool) : Bool × Bool :=
  (aportaFondoLiquidez, false)

/-- Art. 474 COMF: calificación previa ante SEPS de compañías de servicios auxiliares del SFPS
    y proporcionalidad de su capital al volumen de operaciones. -/
def auxiliarSFPSCalificadaArt474 (calificadaSEPS capitalProporcionalVolumen : Bool) : Bool :=
  calificadaSEPS && capitalProporcionalVolumen

/-- Art. 475 COMF: prohibición a auxiliares del SFPS de invertir en el capital de otra persona jurídica. -/
def inversionAuxiliarSFPSPermitidaArt475 (invierteEnOtraPersonaJuridica : Bool) : Bool :=
  !invierteEnOtraPersonaJuridica

/-- Art. 479 COMF: los seis requisitos formales esenciales del cheque para su validez como tal. -/
def chequeValidoFormalmenteArt479
    (denominacion mandatoPuro nombreGirado fechaPago lugarEmision firmaGirador : Bool) : Bool :=
  denominacion && mandatoPuro && nombreGirado && fechaPago && lugarEmision && firmaGirador

/-- Art. 480 COMF: toda estipulación sobre intereses en un cheque se reputa inexistente. -/
def interesExigibleEnChequeBpsArt480 (_bpsEstipulados : PuntosBase) : PuntosBase :=
  ⟨0⟩

/-- Art. 481 COMF: la invalidez de firmas incapaces, falsas o imaginarias no invalida las obligaciones
    de los demás firmantes capaces del cheque. -/
def obligacionesOtrosFirmantesValidasArt481 (otrosFirmantesValidos : Bool) : Bool :=
  otrosFirmantesValidos

/-- Art. 482 COMF: quien firma cheque sin poder o excediéndose en sus poderes se obliga personalmente. -/
def obligadoPersonalmentePorFirmaChequeArt482 (sinPoder oExcedioPoder : Bool) : Bool :=
  sinPoder || oExcedioPoder

/-- Art. 483 COMF: responsabilidad irrenunciable del girador por el pago del cheque. -/
def giradorRespondePorPagoArt483 (_clausulaExoneracion : Bool) : Bool :=
  true

/-- Art. 484 COMF: prohibición absoluta de emitir cheques por duplicado. -/
def emisionChequePermitidaArt484 (esDuplicado : Bool) : Bool :=
  !esDuplicado

/-- Art. 485 COMF: validez del endoso (no parcial, máximo 3 endosos sin contar la firma de cobro
    del beneficiario; cualquier condición se tiene por no escrita). -/
def endosoChequeValidoArt485 (esParcial : Bool) (numEndososCirculacion : Nat) : Bool :=
  !esParcial && numEndososCirculacion ≤ maxEndososChequeArt485

/-- Art. 486 COMF: formalidad escrita y firma del endosante en el cheque. -/
def endosoEscritoYFirmadoArt486 (escritoEnCheque firmadoPorEndosante : Bool) : Bool :=
  escritoEnCheque && firmadoPorEndosante

/-- Art. 487 COMF: prohibición de endosos en blanco o al portador. -/
def tipoEndosoChequePermitidoArt487 (enBlanco alPortador : Bool) : Bool :=
  !enBlanco && !alPortador

/-- Art. 488 COMF: el endosante garantiza el pago salvo cláusula en contrario. -/
def endosanteGarantizaPagoArt488 (clausulaEnContrario : Bool) : Bool :=
  !clausulaEnContrario

/-- Art. 490 COMF: inoponibilidad de excepciones personales al tenedor salvo que haya obrado
    a sabiendas en perjuicio del deudor. -/
def excepcionPersonalOponibleChequeArt490 (tenedorObroASabiendasEnPerjuicio : Bool) : Bool :=
  tenedorObroASabiendasEnPerjuicio

/-- Art. 491 COMF: endoso posterior al protesto o al plazo de presentación produce solo efectos de cesión ordinaria. -/
def efectoEndosoChequeArt491 (posteriorAProtestoOPlazo : Bool) : String :=
  if posteriorAProtestoOPlazo then "cesion_ordinaria" else "endoso_cambiario"

/-- Art. 492 COMF: obligación del girado de pagar o protestar a la vista; prohibición de leyenda
    sustitutiva (salvo defectos de forma, presentación fuera de Art. 517 o imagen en cámara de compensación). -/
def leyendaEnLugarDeProtestoPermitidaArt492
    (defectoForma fueraPlazoArt517 imagenCamaraCompensacion : Bool) : Bool :=
  defectoForma || fueraPlazoArt517 || imagenCamaraCompensacion

/-- Art. 493 COMF: plazos de presentación en días (20 días Ecuador, 90 días exterior; 0 indica sujeción
    a la ley extranjera del domicilio del girado). -/
def plazoPresentacionChequeDiasArt493 (origen : OrigenChequeArt493) : Dias :=
  match origen with
  | .giradoYPagaderoEnEcuador => plazoPresentacionChequeEcuadorDiasArt493
  | .giradoEnExteriorPagaderoEnEcuador => plazoPresentacionChequeExteriorDiasArt493
  | .giradoEnEcuadorPagaderoEnExterior => ⟨0⟩

/-- Art. 494 COMF: presentación a cámara de compensación equivale a presentación para el pago. -/
def presentacionCamaraEquivalePagoArt494 (ingresadoCamaraCompensacion : Bool) : Bool :=
  ingresadoCamaraCompensacion

/-- Art. 495 COMF: revocatoria surte efecto solo con suficiente provisión de fondos (si no, protesto)
    y retención máxima hasta 6 meses tras expirar el plazo de presentación si no hay orden judicial previa. -/
def revocatoriaChequeEfectivaYRetencionArt495
    (porEscritoConMotivo suficienteProvisionFondos : Bool) (mesesDesdeExpiracion : Meses) : String :=
  if !porEscritoConMotivo then "revocatoria_invalida"
  else if !suficienteProvisionFondos then "protesto_obligatorio"
  else if mesesDesdeExpiracion.valor ≤ mesesRetencionChequeRevocadoArt495.valor then "retener_importe"
  else "retencion_prescrita"

/-- Art. 496 COMF: ni muerte ni incapacidad del girador afectan validez; quiebra conocida obliga a negar pago. -/
def debePagarChequePeseEventosGiradorArt496
    (giradorMurioOIncapaz giradoConoceQuiebra : Bool) : Bool :=
  let _ := giradorMurioOIncapaz
  !giradoConoceQuiebra

/-- Art. 497 COMF: pago parcial hasta fondos disponibles cuando tenedor lo admite, con comprobante por saldo. -/
def resultadoPagoParcialChequeArt497
    (importeCheque fondosDisponibles : CentavosUSD) (tenedorAdmiteParcial : Bool) : CentavosUSD × CentavosUSD :=
  if fondosDisponibles.valor ≥ importeCheque.valor then (importeCheque, ⟨0⟩)
  else if !tenedorAdmiteParcial then (⟨0⟩, importeCheque)
  else (fondosDisponibles, ⟨importeCheque.valor - fondosDisponibles.valor⟩)

/-- Art. 498 COMF: obligación del girado de verificar regularidad del endoso e identidad del cobrador,
    sin obligación de verificar la firma del endosante. -/
def verificacionGiradoCumplidaArt498
    (verificoRegularidadEndoso verificoIdentidadCobrador : Bool) : Bool :=
  verificoRegularidadEndoso && verificoIdentidadCobrador

/-- Art. 499 COMF: multa exacta del 10 % sobre el valor del cheque protestado por insuficiencia de fondos. -/
def multaChequeProtestadoCentavosArt499 (valorChequeCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase valorChequeCentavos.valor bpsMultaChequeProtestadoArt499⟩

/-- Art. 501 COMF: cheque con cláusula "no a la orden" o equivalente solo acreditable en cuenta
    del beneficiario o pagadero en moneda al propio beneficiario o cesionario. -/
def pagoChequeNoALaOrdenValidoArt501
    (esNoALaOrden receptorEsBeneficiarioOCesionario : Bool) : Bool :=
  !esNoALaOrden || receptorEsBeneficiarioOCesionario

/-- Art. 502 COMF: responsabilidad del girado por inobservancia limitada hasta el importe del cheque. -/
def indemnizacionMaximaGiradoArt502 (perjuicioAcreditado importeCheque : CentavosUSD) : CentavosUSD :=
  ⟨min perjuicioAcreditado.valor importeCheque.valor⟩

/-- Art. 503 COMF: efecto del cheque certificado (obliga al girado y libera al girador). -/
def responsabilidadTrasCertificacionArt503 (certificadoPorGirado : Bool) : Bool × Bool :=
  if certificadoPorGirado then (true, false) else (false, true)

/-- Art. 504 COMF: procedencia de acción del tenedor mediante presentación hábil y protesto formal. -/
def accionTenedorHabilitadaPorProtestoArt504
    (presentadoEnTiempoHabil : Bool) (_forma : FormaProtestoChequeArt504) : Bool :=
  presentadoEnTiempoHabil

/-- Art. 505 COMF: pérdida de acción contra endosante y, en caso de liquidación con fondos previos, contra girador. -/
def accionConservadaPesePresentacionTardiaArt505
    (presentadoEnPlazo tenedorContraGirador habiaFondosPerdidosPorLiquidacion : Bool) : Bool :=
  if presentadoEnPlazo then true
  else tenedorContraGirador && !habiaFondosPerdidosPorLiquidacion

/-- Art. 506 COMF: solidaridad cambiaria sin obligación de observar orden de obligados. -/
def puedeAccionarContraCualquierObligadoArt506 (esObligadoCambiario : Bool) : Bool :=
  esObligadoCambiario

/-- Art. 507 COMF: suma exigible por el portador (importe + intereses desde protesto + gastos y costas). -/
def montoReclamablePortadorArt507 (importe interesesDesdeProtesto gastosYCostas : CentavosUSD) : CentavosUSD :=
  ⟨importe.valor + interesesDesdeProtesto.valor + gastosYCostas.valor⟩

/-- Art. 508 COMF: suma exigible por el obligado que pagó (suma íntegra + intereses desde pago + costas). -/
def montoReclamablePagadorArt508 (sumaPagada interesesDesdePago costas : CentavosUSD) : CentavosUSD :=
  ⟨sumaPagada.valor + interesesDesdePago.valor + costas.valor⟩

/-- Art. 509 COMF: derecho del pagador a exigir entrega del cheque protestado y recibo. -/
def debeEntregarseChequeProtestadoYReciboArt509 (efectuoPago : Bool) : Bool :=
  efectuoPago

/-- Art. 510 COMF: prórroga de plazos por fuerza mayor o caso fortuito no puramente personal. -/
def procedeProrrogaFuerzaMayorChequeArt510 (fuerzaMayorOCasoFortuito hechoPuramentePersonal : Bool) : Bool :=
  fuerzaMayorOCasoFortuito && !hechoPuramentePersonal

/-- Art. 511 COMF: alcance de la obligación ante alteración del texto del cheque. -/
def alcanceTextoObligacionChequeArt511 (firmoPosteriormenteAAlteracion : Bool) : String :=
  if firmoPosteriormenteAAlteracion then "texto_alterado" else "texto_original"

/-- Art. 512 COMF: prescripción de 6 meses de las acciones derivadas del cheque (no interrumpida). -/
def accionChequeVigenteArt512 (mesesTranscurridos : Meses) (prescripcionInterrumpida : Bool) : Bool :=
  prescripcionInterrumpida || mesesTranscurridos.valor < mesesPrescripcionChequeArt512.valor

/-- Art. 514 COMF: ley aplicable al conflicto de leyes sobre cheque (lex loci solutionis). -/
def rigeLeyLugarDePagoChequeArt514 (esMateriaRegidaPorArt514 : Bool) : Bool :=
  esMateriaRegidaPorArt514

/-- Art. 515 COMF: cómputo del plazo de presentación y protesto (feriados intermedios incluidos;
    último día inhábil prorroga al primer día hábil siguiente). -/
def diaPresentacionEnPlazoArt515
    (diasDesdeEmision plazoLegal : Dias) (ultimoDiaInhabil primerDiaHabilSiguiente : Bool) : Bool :=
  if diasDesdeEmision.valor ≤ plazoLegal.valor then true
  else ultimoDiaInhabil && primerDiaHabilSiguiente && diasDesdeEmision.valor == plazoLegal.valor + 1

/-- Art. 516 COMF: determinación de la vía procesal (título ejecutivo vs juicio verbal sumario). -/
def viaProcesalChequeArt516
    (insuficienciaFondosYProtestoEnPlazo oComprobanteArt497 : Bool) : String :=
  if insuficienciaFondosYProtestoEnPlazo || oComprobanteArt497 then "titulo_ejecutivo"
  else "juicio_verbal_sumario"

/-- Art. 517 COMF: facultad del girado de pagar dentro de los 13 meses posteriores a la emisión. -/
def giradoPuedePagarChequeArt517 (mesesDesdeEmision : Meses) : Bool :=
  mesesDesdeEmision.valor ≤ maxMesesPagoChequeArt517.valor

/-- Art. 518 COMF: asignación de pérdida por pago de cheque falsificado (fuera de numeración -> girado;
    sin reclamo en 6 meses desde estado de cuenta -> girador; dentro de numeración -> según culpa, o girado si ninguno). -/
def responsableChequeFalsificadoArt518
    (dentroNumeracionGirador culpaGirador culpaGirado : Bool)
    (mesesDesdeEstadoCuenta : Meses) : String :=
  if !dentroNumeracionGirador then "girado"
  else if mesesDesdeEstadoCuenta.valor > mesesReclamoEstadoCuentaFalsificadoArt518.valor then "girador"
  else if culpaGirador && !culpaGirado then "girador"
  else if culpaGirado && !culpaGirador then "girado"
  else if culpaGirador && culpaGirado then "concurrencia_culpas"
  else "girado"

/-- Art. 519 COMF: igualdad probatoria de imágenes digitalizadas procesadas en cámara de compensación. -/
def imagenDigitalChequeValidaArt519 (procesadaEnCamaraCompensacion : Bool) : Bool :=
  procesadaEnCamaraCompensacion

/-- Art. 520 COMF: verificación de rango legal de multa sancionatoria entre 1 y 30 SBU. -/
def multaChequesEnRangoLegalArt520 (multa : SBU) : Bool :=
  multa.cantidad ≥ minMultaChequesSBUArt520.cantidad &&
  multa.cantidad ≤ maxMultaChequesSBUArt520.cantidad

/-- D.G. Primera COMF: el Estado no es responsable por solvencia ni asume deudas de entidades privadas,
    SFPS, valores o seguros. -/
def estadoAsumeSolvenciaODeudaPrivadaDG1 (_entidadSupervisada : Bool) : Bool :=
  false

/-- D.G. Tercera COMF: conversión legal a dólares (25.000 sucres/USD), UVC (2,6289 USD), SMVG (USD 4)
    y tasa de interés tributario convertido (16,82 % anual). -/
def convertirSucresACentavosUSDDG3 (sucres : Nat) : CentavosUSD :=
  ⟨(sucres * 100) / sucresPorDolarDG3⟩

def convertirUVCACentavosUSDDG3 (uvc : Nat) : CentavosUSD :=
  ⟨(uvc * valorUVCDiezMilesimasUSD_DG3) / 100⟩

def convertirSMVGADolaresDG3 (smvg : Nat) : DolaresUSD :=
  ⟨smvg * valorSMVGDolaresDG3.valor⟩

def interesAnualTributarioConvertidoDG3 (capitalCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase capitalCentavos.valor bpsInteresTributarioConvertidoDG3⟩

/-- D.G. Quinta COMF: vigencia de la retención temporal de depósitos e inversiones (caduca a los 15 días
    salvo confirmación judicial competente). -/
def retencionTemporalVigenteDG5 (diasDesdeNotificacion : Dias) (confirmadaPorJuez : Bool) : Bool :=
  confirmadaPorJuez || diasDesdeNotificacion.valor < plazoCaducidadRetencionDiasDG5.valor

/-- D.G. Sexta COMF: procedencia de transferencia de pasivos inmovilizados a la Cuenta Única del Tesoro
    (> 5 años con saldo ≤ 25 % SBU, o > 10 años con saldo mayor), salvo orden legal o judicial. -/
def pasivoInmovilizadoTransferibleTesoroDG6
    (saldoCentavos sbuCentavos : CentavosUSD) (aniosInmovilizado : Anios)
    (bloqueoLegalOJudicial : Bool) : Bool :=
  if bloqueoLegalOJudicial then false
  else
    let umbralMenor := aplicarPuntosBase sbuCentavos.valor bpsUmbralSaldoMenorSBU_DG6
    if saldoCentavos.valor ≤ umbralMenor then
      aniosInmovilizado.valor > aniosInmovilizacionMenorDG6.valor
    else
      aniosInmovilizado.valor > aniosInmovilizacionMayorDG6.valor

/-- D.G. Octava COMF: abstención administrativa cuando el reclamante interviene como parte actora en
    justicia ordinaria sobre la misma materia, salvo investigación o juzgamiento penal. -/
def organismoDebeAbstenerseDG8
    (enJusticiaOrdinariaPorReclamante esMateriaPenal : Bool) : Bool :=
  enJusticiaOrdinariaPorReclamante && !esMateriaPenal

/-- D.G. Novena COMF: admisibilidad de acción judicial personal contra miembros de la JPRF o
    superintendentes (improcedente salvo Fiscalía/órganos de control/CGE y repetición). -/
def accionJudicialPersonalAdmisibleDG9
    (esContraJPRF esFiscaliaDelitoAdmin esOrganoControlOCGE esAccionRepeticion : Bool) : Bool :=
  if esContraJPRF then esFiscaliaDelitoAdmin || esAccionRepeticion
  else esFiscaliaDelitoAdmin || esOrganoControlOCGE || esAccionRepeticion

/-- D.G. Décima COMF: destino de contribuciones a la Cuenta Única del Tesoro Nacional, con excepción
    de la del Fondo de Seguros Privados (Art. 67 LGS). -/
def contribucionVaACuentaUnicaDG10 (esFondoSegurosPrivados : Bool) : Bool :=
  !esFondoSegurosPrivados

/-- D.G. Décima Primera COMF: cálculo de la contribución del 1 % (0,5 % IECE + 0,5 % SECAP) sobre
    planillas de pago al IESS con destino a la Cuenta Única del Tesoro Nacional. -/
def contribucionPlanillaIECESECAP_DG11 (planillaCentavos : CentavosUSD) : CentavosUSD × CentavosUSD × CentavosUSD :=
  let total := aplicarPuntosBase planillaCentavos.valor bpsContribucionTotalPlanillaDG11
  let iece := aplicarPuntosBase planillaCentavos.valor bpsTramoIECEDG11
  let secap := aplicarPuntosBase planillaCentavos.valor bpsTramoSECAPDG11
  (⟨total⟩, ⟨iece⟩, ⟨secap⟩)

/-- D.G. Décima Tercera COMF: garantía de libre transferibilidad al exterior de utilidades de IED. -/
def transferibilidadIEDGarantizadaDG13
    (cumplioObligacionesTributarias cumplioObligacionesLaboralesYLegales : Bool) : Bool :=
  cumplioObligacionesTributarias && cumplioObligacionesLaboralesYLegales

/-- D.G. Décima Cuarta COMF: contribución para atención integral del cáncer (0,5 % por defecto,
    reducible por decreto hasta 0,01 %; exentas entidades Art. 225 CRE; depósito ≤ 48 horas;
    50 % Cuenta Única y 50 % SOLCA; vigencia tras 30 días). -/
def contribucionSolcaYRepartoDG14
    (montoCreditoCentavos : CentavosUSD) (bpsTarifaAplicada : PuntosBase)
    (esInstitucionArt225CRE : Bool) (horasRezago diasVigencia : Nat) : Bool × CentavosUSD × CentavosUSD :=
  let tarifaEnRango :=
    bpsTarifaAplicada.valor ≥ bpsContribucionSolcaMinDG14.valor &&
    bpsTarifaAplicada.valor ≤ bpsContribucionSolcaDefaultDG14.valor
  let vigenteYEnPlazo :=
    diasVigencia ≥ diasVigenciaSolcaDG14.valor &&
    horasRezago ≤ maxHorasRezagoDepositoSolcaDG14.valor &&
    tarifaEnRango
  if esInstitucionArt225CRE then (vigenteYEnPlazo, ⟨0⟩, ⟨0⟩)
  else
    let total := aplicarPuntosBase montoCreditoCentavos.valor bpsTarifaAplicada
    let mitadEstado := aplicarPuntosBase total bpsMitadRepartoSolcaDG14
    let mitadSolca := total - mitadEstado
    (vigenteYEnPlazo, ⟨mitadEstado⟩, ⟨mitadSolca⟩)

/-- D.G. Décima Quinta COMF: sujeción de transferencias a rendición de cuentas. -/
def transferenciaSujetaRendicionDG15 (cumpleNormativaFinanzas : Bool) : Bool :=
  cumpleNormativaFinanzas

/-- D.G. Décima Séptima COMF: traslado de reserva de información personal en intercambio estatal. -/
def conservaReservaEnIntercambioEstatalDG17 (esInformacionPersonal : Bool) : Bool :=
  esInformacionPersonal

/-- D.G. Décima Octava COMF: todo término legal en el Código se computa solo en días hábiles o útiles. -/
def diasComputablesTerminoDG18 (diasHabilesTranscurridos : Dias) : Dias :=
  diasHabilesTranscurridos

/-- D.G. Décimo Novena COMF: calificación obligatoria como empresa auxiliar de quienes coloquen o
    administren cartera de crédito, mantengan o no contrato con entidades controladas. -/
def requiereCalificacionAuxiliarCarteraDG19
    (objetoColocacionOAdminCartera _tieneContratoConControlada : Bool) : Bool :=
  objetoColocacionOAdminCartera

/-- D.G. Vigésima COMF: obligatoriedad de al menos 1 canal de cobro electrónico para todo titular de RUC. -/
def cumpleCanalCobroElectronicoRUCDG20 (tieneRUC : Bool) (numCanalesElectronicos : Nat) : Bool :=
  !tieneRUC || numCanalesElectronicos ≥ 1

/-- D.G. Vigésima Primera COMF: tope de aporte de utilidades (≤ 50 %) de entidades financieras
    públicas al fondo de garantías administrado por CONAFIPS. -/
def aporteFondoGarantiasCONAFIPSValidoDG21 (aporteUtilidades utilidadesTotales : DolaresUSD) : Bool :=
  decide (aporteUtilidades.valor ≤ aplicarPuntosBase utilidadesTotales.valor bpsMaxAporteFondoGarantiasDG21)

/-- D.G. Vigésima Segunda COMF: necesidad de aprobación previa del ente rector de finanzas públicas
    únicamente cuando decisión JPRF afecte financiamiento preexistente a dicho ente. -/
def requiereAprobacionFinanzasJPRFDG22 (afectaFinanciamientoPreexistenteFinanzas : Bool) : Bool :=
  afectaFinanciamientoPreexistenteFinanzas

/-- D.G. Vigésima Cuarta COMF: prelación y reparto (70 % BCE / 30 % entidad pública titular) del
    valor de venta de acciones en entidades privadas. -/
def distribucionVentaAccionesPublicasDG24
    (valorVenta pasivoEInversionDomesticaBCE : DolaresUSD) : DolaresUSD × DolaresUSD × DolaresUSD :=
  let pagoBCE := min valorVenta.valor pasivoEInversionDomesticaBCE.valor
  let remanente := valorVenta.valor - pagoBCE
  let parteBCE := aplicarPuntosBase remanente bpsRemanenteBCEDG24
  let parteEntidad := aplicarPuntosBase remanente bpsRemanenteEntidadPublicaDG24
  (⟨pagoBCE⟩, ⟨parteBCE⟩, ⟨parteEntidad⟩)

/-- D.G. Vigésima Sexta COMF: reforma de estructura administrativa o funciones de cuerpos colegiados
    y entidades públicas del Código solo mediante reforma legal expresa al COMF. -/
def modificacionEstructuraOrganicaValidaDG26 (medianteReformaLegalExpresaCOMF : Bool) : Bool :=
  medianteReformaLegalExpresaCOMF

/-- D.G. Vigésima Séptima COMF: cobertura del 100 % con activos de reserva internacional para monedas
    fraccionarias nacionales y dinero electrónico en Primer Sistema. -/
def coberturaPrimerSistemaValidaDG27 (montoEmitido reservasPrimerSistema : DolaresUSD) : Bool :=
  decide (reservasPrimerSistema.valor ≥ aplicarPuntosBase montoEmitido.valor bpsCoberturaReservaPrimerSistemaDG27)

/-- D.G. Vigésima Octava COMF: procedencia de patrocinio legal institucional a servidores de control
    y regulación (salvo acción iniciada por la propia institución o delito flagrante). -/
def procedePatrocinioInstitucionalDG28
    (causaPorEjercicioFunciones iniciadaPorPropiaInstitucion delitoFlagrante : Bool) : Bool :=
  causaPorEjercicioFunciones && !iniciadaPorPropiaInstitucion && !delitoFlagrante

/-- D.G. Trigésima COMF: elegibilidad de procesos especiales de solución de obligaciones por efectos
    adversos en territorios declarados en estado de excepción. -/
def elegibleAlivioExcepcionDG30 (sector : SectorAlivioExcepcionDG30) (enEstadoExcepcion : Bool) : Bool :=
  if !enEstadoExcepcion then false
  else match sector with
    | .noAfectado => false
    | _ => true

/-- D.G. Trigésima Primera COMF: inclusión de bonos del Estado como pago en enajenación de bienes públicos. -/
def mecanismoPagoBonosEnajenacionDG31 (esEnajenacionOrdinariaOAnticipada incluyeBonosEstado : Bool) : Bool :=
  !esEnajenacionOrdinariaOAnticipada || incluyeBonosEstado

/-- D.T. Segunda COMF: plazo de 180 días para paso de servidores de maternidad gratuita al MSP. -/
def transferenciaServidoresMaternidadEnPlazoDT2 (dias : Dias) (previaEvaluacionMSP : Bool) : Bool :=
  previaEvaluacionMSP && dias.valor ≤ plazoServidoresMaternidadDiasDT2.valor

/-- D.T. Tercera COMF: plazos de transferencia de expedientes (30 días), resolución (180 días) y
    prórroga máxima (1 año). -/
def tramitesTransitoriosJuntaEnPlazoDT3
    (diasTransferenciaExpedientes diasResolucion : Dias) (aniosProrroga : Anios) : Bool :=
  diasTransferenciaExpedientes.valor ≤ plazoTransferenciaExpedientesDiasDT3.valor &&
  diasResolucion.valor ≤ plazoResolucionReclamosDiasDT3.valor &&
  aniosProrroga.valor ≤ maxProrrogaResolucionAniosDT3.valor

/-- D.T. Cuarta COMF: plazo de 1 año para calificación de redes privadas como auxiliares de pago. -/
def calificacionRedesPagoEnPlazoDT4 (aniosDesdeVigencia : Anios) (autorizadaBCE : Bool) : Bool :=
  autorizadaBCE && aniosDesdeVigencia.valor ≤ plazoCalificacionRedesPagoAniosDT4.valor

/-- D.T. Quinta COMF: plazo máximo de 90 días para solicitar autorización como sistema auxiliar de pago. -/
def solicitudAuxiliarPagoEnPlazoDT5 (diasDesdeVigencia : Dias) : Bool :=
  diasDesdeVigencia.valor ≤ plazoSolicitudAuxiliaresDiasDT5.valor

/-- D.T. Sexta COMF: plazo máximo de 180 días para publicación de sistemas auxiliares por el BCE. -/
def publicacionAuxiliaresBCEEnPlazoDT6 (diasDesdeVigencia : Dias) : Bool :=
  diasDesdeVigencia.valor ≤ plazoPublicacionAuxiliaresDiasDT6.valor

/-- D.T. Séptima COMF: plazo máximo de 180 días para mecanismo de compensación del SFPS por el BCE. -/
def mecanismoCompensacionSFPSEnPlazoDT7 (diasDesdeVigencia : Dias) : Bool :=
  diasDesdeVigencia.valor ≤ plazoMecanismoCompensacionSFPSDiasDT7.valor

/-- D.T. Octava COMF: plazo de 90 días para reforma del fideicomiso Fondo Nacional de Garantía. -/
def reformaFondoGarantiaEnPlazoDT8 (diasDesdeVigencia : Dias) : Bool :=
  diasDesdeVigencia.valor ≤ plazoReformaFondoGarantiaDiasDT8.valor

/-- D.T. Novena COMF: plazo de 18 meses (ampliable por una sola vez hasta 18 meses más) para
    sustitución de certificados de autorización. -/
def sustitucionCertificadosEnPlazoDT9 (mesesTranscurridos : Meses) (conAmpliacionUnica : Bool) : Bool :=
  let limite :=
    if conAmpliacionUnica then
      plazoBaseCertificadosMesesDT9.valor + plazoAmpliacionCertificadosMesesDT9.valor
    else
      plazoBaseCertificadosMesesDT9.valor
  mesesTranscurridos.valor ≤ limite

/-- D.T. Décima COMF: plazo de 90 días para conversión de bases de datos al Catastro Público. -/
def conversionCatastroEnPlazoDT10 (diasDesdeVigencia : Dias) : Bool :=
  diasDesdeVigencia.valor ≤ plazoConversionCatastroDiasDT10.valor

/-- D.T. Décima Primera COMF: plazo de 3 años para publicación y supervisión progresiva en SEPS. -/
def supervisionProgresivaSEPSEnPlazoDT11 (aniosDesdeVigencia : Anios) : Bool :=
  aniosDesdeVigencia.valor ≤ plazoSupervisionProgresivaAniosDT11.valor

/-- D.T. Décima Segunda COMF: plazo de 60 días para transformación de COSEDE y Fondo de Liquidez. -/
def transformacionCOSEDEEnPlazoDT12 (diasDesdeVigencia : Dias) : Bool :=
  diasDesdeVigencia.valor ≤ plazoTransformacionCOSEDEDiasDT12.valor

/-- D.T. Décima Tercera COMF: transferencia a nuevos fideicomisos en ≤ 60 días y aporte único del PGE
    de USD 40.000.000 al seguro de depósitos del SFPS. -/
def transferenciaYAporteFideicomisosValidosDT13
    (diasDesdeOperatividad : Dias) (aportePGEUSD : DolaresUSD) : Bool :=
  diasDesdeOperatividad.valor ≤ plazoTransferenciaFideicomisosDiasDT13.valor &&
  aportePGEUSD.valor ≥ aporteUnicoPGESeguroSFPSUSD_DT13.valor

/-- D.T. Décima Cuarta COMF: cobertura transitoria mínima de USD 1.000 en cooperativas/mutualistas
    no segmento 1 registradas en el Catastro Público SEPS. -/
def coberturaTransitoriaSFPSDT14
    (noSegmento1EnCatastroSEPS : Bool) (coberturaArt328USD : DolaresUSD) (entregoInfo : Bool) : DolaresUSD :=
  if !noSegmento1EnCatastroSEPS then ⟨0⟩
  else if entregoInfo then ⟨max coberturaArt328USD.valor coberturaMinimaTransitoriaSFPSUSD_DT14.valor⟩
  else coberturaMinimaTransitoriaSFPSUSD_DT14

/-- D.T. Décima Quinta COMF: habilitación temporal durante 4 años para entregar información
    tributaria del Art. 354 numeral 7 sin reciprocidad. -/
def entregaInfoSinReciprocidadPermitidaDT15 (aniosDesdeVigencia : Anios) : Bool :=
  aniosDesdeVigencia.valor ≤ plazoSinReciprocidadTributariaAniosDT15.valor

/-- D.T. Décima Séptima COMF: plazo de 180 días para establecer escala remunerativa diferenciada
    del Sector Financiero Público. -/
def escalaRemunerativaPublicaEnPlazoDT17 (diasDesdeVigencia : Dias) : Bool :=
  diasDesdeVigencia.valor ≤ plazoEscalaRemunerativaDiasDT17.valor

/-- D.T. Décima Octava COMF: plazo de 30 días para reverso de intereses contables de bonos Ley 98-17. -/
def reversoBonosBCEEnPlazoDT18 (diasDesdeEmision : Dias) : Bool :=
  diasDesdeEmision.valor ≤ plazoReversoInteresesDiasDT18.valor

/-- D.T. Décima Novena COMF: aplicación de la gestión de activos y pasivos externos del BCE
    a partir del ejercicio fiscal 2014. -/
def aplicaNormativaActivosExternosBCEDT19 (ejercicioFiscal : Nat) : Bool :=
  ejercicioFiscal ≥ anioInicioGestionActivosBCEDT19

/-- D.T. Vigésima COMF: facultad de reestructura BCE en 1 año y obligación de denuncia por
    incrementos patrimoniales injustificados de funcionarios/exfuncionarios hasta 5 años atrás
    y parientes dentro del 4.° grado de consanguinidad y 2.° de afinidad. -/
def reestructuraYDenunciaBCEDT20
    (aniosReestructura aniosDesdeSalida : Anios)
    (incrementoNoJustificado : Bool) : Bool × Bool :=
  let enPlazoReestructura := aniosReestructura.valor ≤ plazoReestructuraBCEAniosDT20.valor
  let debeDenunciar :=
    incrementoNoJustificado &&
    aniosDesdeSalida.valor ≤ aniosRetrospectivosDenunciaBCEDT20.valor
  (enPlazoReestructura, debeDenunciar)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % de las 131 unidades del Bloque05
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-440", categoria := .regla_determinista, resumen := "Calidad de administradores de consejos y representantes legales del SFPS, corresponsabilidad de vigilancia e inhabilidad por parentesco (4.° consanguinidad / 2.° afinidad).", funcionesAsociadas := ["representanteLegalSFPSHabilitadoArt440"] }
  , { unidadId := "art-441", categoria := .regla_mixta, resumen := "Causales de remoción de consejos en el SFPS, plazos de convocatoria (3 días), asamblea (30 días) y liquidación forzosa tras 90 días.", funcionesAsociadas := ["evaluarRemocionYPlazosConsejoArt441"] }
  , { unidadId := "art-442", categoria := .no_operativa, resumen := "Norma remisoria supletoria a la Ley Orgánica de la Economía Popular y Solidaria.", funcionesAsociadas := [] }
  , { unidadId := "art-443", categoria := .regla_derrotable, resumen := "Participación del SFPS en entidades de servicios financieros (excepto casas de cambio) y auxiliares con consolidación de grupo.", funcionesAsociadas := ["participacionGrupoSFPSValidaArt443"] }
  , { unidadId := "art-444", categoria := .no_operativa, resumen := "Sujeción orgánica del SFPS a regulación de JPRF y control de SEPS.", funcionesAsociadas := [] }
  , { unidadId := "art-445", categoria := .regla_derrotable, resumen := "Cooperativas abiertas y cerradas: autorización SEPS para terceros en abiertas y prohibición en cerradas.", funcionesAsociadas := ["intermediacionConTercerosCoopPermitidaArt445"] }
  , { unidadId := "art-446", categoria := .regla_derrotable, resumen := "Actividades no financieras en cooperativas (prohibidas en segmento 1) con contabilidad separada y fondos distintos a depósitos.", funcionesAsociadas := ["actividadNoFinancieraCoopPermitidaArt446"] }
  , { unidadId := "art-446-1", categoria := .regla_determinista, resumen := "Transformación voluntaria de cooperativas de ahorro y crédito en sociedades anónimas del sector privado.", funcionesAsociadas := ["transformacionCoopASociedadAnonimaValidaArt446_1"] }
  , { unidadId := "art-447", categoria := .regla_determinista, resumen := "Segmentación de cooperativas de ahorro y crédito y definición del Segmento 1 por activos superiores a USD 80.000.000.", funcionesAsociadas := ["esSegmento1CooperativaArt447"] }
  , { unidadId := "art-448", categoria := .regla_derrotable, resumen := "Perfeccionamiento de la capitalización cooperativa y autorización escrita previa del socio para transferir ahorros o depósitos.", funcionesAsociadas := ["capitalizacionCoopValidaArt448"] }
  , { unidadId := "art-449", categoria := .no_operativa, resumen := "Mandato regulatorio general sobre solvencia, prudencia, liquidez, balance social y transparencia.", funcionesAsociadas := [] }
  , { unidadId := "art-450", categoria := .regla_determinista, resumen := "Cupo de crédito vinculado en Segmento 1 (10 % grupo / 1 % individual del patrimonio técnico), excluido para cajas centrales.", funcionesAsociadas := ["cupoCreditoVinculadoSeg1ValidoArt450"] }
  , { unidadId := "art-451", categoria := .regla_determinista, resumen := "Emisión de órdenes de pago entre cooperativas contra depósitos bajo normas JPRF y convenios.", funcionesAsociadas := ["ordenPagoEntreCooperativasValidaArt451"] }
  , { unidadId := "art-452", categoria := .regla_determinista, resumen := "Orden preferente de inversión de cooperativas (1. mismo sector financiero; 2. mercado secundario o banca privada).", funcionesAsociadas := ["prioridadInversionCoopArt452"] }
  , { unidadId := "art-453", categoria := .regla_derrotable, resumen := "Límite de redención anual del capital social (5 % en Segmento 1), excepción por fallecimiento y prohibiciones prudenciales.", funcionesAsociadas := ["redencionCapitalCoopSeg1PermitidaArt453"] }
  , { unidadId := "art-454", categoria := .no_operativa, resumen := "Criterio general de control diferenciado por segmentos.", funcionesAsociadas := [] }
  , { unidadId := "art-455", categoria := .regla_determinista, resumen := "Obligación de contar con auditor interno y externo cuando los activos superen USD 5.000.000.", funcionesAsociadas := ["requiereAuditoresInternoYExternoCoopArt455"] }
  , { unidadId := "art-456", categoria := .regla_determinista, resumen := "Colaboración de supervisores auxiliares con la SEPS y su responsabilidad administrativa, civil y penal.", funcionesAsociadas := ["supervisionAuxiliarCoopValidaArt456"] }
  , { unidadId := "art-457", categoria := .regla_derrotable, resumen := "Prohibiciones específicas a cooperativas de ahorro y crédito y graduación de infracciones muy graves y graves.", funcionesAsociadas := ["sancionProhibicionCoopArt457"] }
  , { unidadId := "art-458", categoria := .regla_determinista, resumen := "Régimen de entidades asociativas, cajas y bancos comunales y cajas de ahorro: prohibido captar de terceros y crédito solo a socios.", funcionesAsociadas := ["operacionCajaBancoComunalValidaArt458"] }
  , { unidadId := "art-460", categoria := .definicion, resumen := "Definición y objeto de las asociaciones mutualistas de ahorro y crédito para la vivienda.", funcionesAsociadas := [] }
  , { unidadId := "art-461", categoria := .no_operativa, resumen := "Norma remisoria sobre constitución (LOEPS) y vida jurídica (COMF) de asociaciones mutualistas.", funcionesAsociadas := [] }
  , { unidadId := "art-462", categoria := .definicion, resumen := "Estructura de gobierno interno de las asociaciones mutualistas de ahorro y crédito para la vivienda.", funcionesAsociadas := [] }
  , { unidadId := "art-463", categoria := .regla_determinista, resumen := "Regla de un socio un voto, tope de certificados de aportación (6 % del capital) y libre ingreso tras capital mínimo.", funcionesAsociadas := ["participacionSocioMutualistaValidaArt463"] }
  , { unidadId := "art-464", categoria := .regla_determinista, resumen := "Patrimonio mínimo de mutualistas (USD 1.800.000) y aporte mínimo del 10 % de utilidades anuales a reserva legal irrepartible hasta 100 % del capital.", funcionesAsociadas := ["patrimonioYReservaMutualistaValidosArt464"] }
  , { unidadId := "art-465", categoria := .regla_mixta, resumen := "Límite de inversión inmobiliaria propia de mutualistas (≤ 100 % patrimonio técnico y diversificada) y exoneración tributaria en vivienda social.", funcionesAsociadas := ["inversionYExoneracionMutualistaArt465"] }
  , { unidadId := "art-466", categoria := .no_operativa, resumen := "Mandato de sujeción de mutualistas a índices de solvencia y prudencia dictados por JPRF.", funcionesAsociadas := [] }
  , { unidadId := "art-467", categoria := .no_operativa, resumen := "Norma remisoria de acceso de mutualistas a seguro de depósitos, fondo de liquidez y seguros privados.", funcionesAsociadas := [] }
  , { unidadId := "art-468", categoria := .regla_determinista, resumen := "Constitución de Cajas Centrales con al menos 20 cooperativas o mutualistas y operaciones de segundo piso autorizadas.", funcionesAsociadas := ["cajaCentralConstitucionYOperacionValidaArt468"] }
  , { unidadId := "art-469", categoria := .no_operativa, resumen := "Norma remisoria a la LOEPS sobre constitución y estructura interna de Cajas Centrales.", funcionesAsociadas := [] }
  , { unidadId := "art-470", categoria := .regla_determinista, resumen := "Actividades autorizadas a Cajas Centrales con afiliadas y restricción de portafolio a títulos de finanzas públicas y BCE.", funcionesAsociadas := ["operacionCajaCentralValidaArt470"] }
  , { unidadId := "art-471", categoria := .no_operativa, resumen := "Mandato a socias de Cajas Centrales de mantener certificados conforme regulación de la Junta.", funcionesAsociadas := [] }
  , { unidadId := "art-472", categoria := .regla_determinista, resumen := "Aporte de Cajas Centrales al fondo de liquidez e inaplicabilidad de cupos de crédito del Art. 450 y criterios de vinculación.", funcionesAsociadas := ["regimenEspecialCajaCentralArt472"] }
  , { unidadId := "art-473", categoria := .no_operativa, resumen := "Habilitación de entidades del SFPS para invertir en servicios auxiliares o constituir organizaciones auxiliares bajo LOEPS.", funcionesAsociadas := [] }
  , { unidadId := "art-474", categoria := .regla_determinista, resumen := "Calificación previa ante SEPS de entidades de servicios auxiliares del SFPS y proporcionalidad del capital.", funcionesAsociadas := ["auxiliarSFPSCalificadaArt474"] }
  , { unidadId := "art-475", categoria := .regla_determinista, resumen := "Prohibición a compañías y organizaciones auxiliares del SFPS de invertir en el capital de otra persona jurídica.", funcionesAsociadas := ["inversionAuxiliarSFPSPermitidaArt475"] }
  , { unidadId := "art-476", categoria := .no_operativa, resumen := "Distribución de competencias de control societario y operativo entre SCVS y SEPS sobre auxiliares del SFPS.", funcionesAsociadas := [] }
  , { unidadId := "art-477", categoria := .no_operativa, resumen := "Potestad normativa general de JPRF y organismos de control para instrumentar el título del SFPS.", funcionesAsociadas := [] }
  , { unidadId := "art-478", categoria := .definicion, resumen := "Definición legal del cheque y su valor probatorio.", funcionesAsociadas := [] }
  , { unidadId := "art-479", categoria := .regla_determinista, resumen := "Requisitos formales taxativos del cheque cuya omisión priva de validez al documento como cheque.", funcionesAsociadas := ["chequeValidoFormalmenteArt479"] }
  , { unidadId := "art-480", categoria := .regla_determinista, resumen := "Inexistencia de toda estipulación sobre intereses en el cheque.", funcionesAsociadas := ["interesExigibleEnChequeBpsArt480"] }
  , { unidadId := "art-481", categoria := .regla_determinista, resumen := "Independencia de las obligaciones de los demás firmantes frente a firmas incapaces, falsas o imaginarias.", funcionesAsociadas := ["obligacionesOtrosFirmantesValidasArt481"] }
  , { unidadId := "art-482", categoria := .regla_determinista, resumen := "Obligación cambiaria personal del falso representante o de quien se excede en sus poderes.", funcionesAsociadas := ["obligadoPersonalmentePorFirmaChequeArt482"] }
  , { unidadId := "art-483", categoria := .regla_determinista, resumen := "Responsabilidad irrenunciable del girador por el pago del cheque.", funcionesAsociadas := ["giradorRespondePorPagoArt483"] }
  , { unidadId := "art-484", categoria := .regla_determinista, resumen := "Prohibición de emitir cheques por duplicado.", funcionesAsociadas := ["emisionChequePermitidaArt484"] }
  , { unidadId := "art-485", categoria := .regla_derrotable, resumen := "Transmisión por endoso puro y simple, nulidad del endoso parcial y límite de hasta 3 endosos sin contar cobro del beneficiario.", funcionesAsociadas := ["endosoChequeValidoArt485"] }
  , { unidadId := "art-486", categoria := .regla_determinista, resumen := "Formalidad escrita del endoso en el cheque y firma del endosante.", funcionesAsociadas := ["endosoEscritoYFirmadoArt486"] }
  , { unidadId := "art-487", categoria := .regla_determinista, resumen := "Prohibición de endosos en blanco o al portador.", funcionesAsociadas := ["tipoEndosoChequePermitidoArt487"] }
  , { unidadId := "art-488", categoria := .regla_derrotable, resumen := "Garantía de pago por el endosante salvo cláusula en contrario.", funcionesAsociadas := ["endosanteGarantizaPagoArt488"] }
  , { unidadId := "art-489", categoria := .definicion, resumen := "Calidad de tenedor legítimo del beneficiario del cheque conforme al Art. 485.", funcionesAsociadas := [] }
  , { unidadId := "art-490", categoria := .regla_derrotable, resumen := "Inoponibilidad de excepciones personales al tenedor salvo actuación a sabiendas en perjuicio del deudor.", funcionesAsociadas := ["excepcionPersonalOponibleChequeArt490"] }
  , { unidadId := "art-491", categoria := .regla_determinista, resumen := "Efectos de cesión ordinaria para endosos posteriores al protesto o al plazo de presentación.", funcionesAsociadas := ["efectoEndosoChequeArt491"] }
  , { unidadId := "art-492", categoria := .regla_derrotable, resumen := "Pago a la vista o protesto obligatorio; prohibición de leyendas sustitutivas con excepciones taxativas.", funcionesAsociadas := ["leyendaEnLugarDeProtestoPermitidaArt492"] }
  , { unidadId := "art-493", categoria := .regla_determinista, resumen := "Plazos de presentación del cheque al pago: 20 días en Ecuador y 90 días cuando es girado en el exterior.", funcionesAsociadas := ["plazoPresentacionChequeDiasArt493"] }
  , { unidadId := "art-494", categoria := .regla_determinista, resumen := "Equivalencia de la presentación en cámara de compensación a la presentación para el pago.", funcionesAsociadas := ["presentacionCamaraEquivalePagoArt494"] }
  , { unidadId := "art-495", categoria := .regla_derrotable, resumen := "Revocatoria de cheque por escrito, obligación de protesto si faltan fondos y retención hasta 6 meses tras expiración del plazo.", funcionesAsociadas := ["revocatoriaChequeEfectivaYRetencionArt495"] }
  , { unidadId := "art-496", categoria := .regla_determinista, resumen := "Irrelevancia de muerte o incapacidad del girador y deber de negar el pago ante conocimiento de quiebra.", funcionesAsociadas := ["debePagarChequePeseEventosGiradorArt496"] }
  , { unidadId := "art-497", categoria := .regla_determinista, resumen := "Pago parcial obligatorio hasta fondos disponibles si el tenedor lo admite, con emisión de comprobante por el saldo.", funcionesAsociadas := ["resultadoPagoParcialChequeArt497"] }
  , { unidadId := "art-498", categoria := .regla_determinista, resumen := "Deber del girado de verificar regularidad del endoso e identidad del cobrador sin verificar firma del endosante.", funcionesAsociadas := ["verificacionGiradoCumplidaArt498"] }
  , { unidadId := "art-499", categoria := .regla_determinista, resumen := "Multa legal del 10 % sobre el valor de cada cheque protestado por insuficiencia de fondos.", funcionesAsociadas := ["multaChequeProtestadoCentavosArt499"] }
  , { unidadId := "art-500", categoria := .no_operativa, resumen := "Facultad de cruzar el cheque conforme a normas de la Junta.", funcionesAsociadas := [] }
  , { unidadId := "art-501", categoria := .regla_determinista, resumen := "Cheque no a la orden o no endosable: transferencia por cesión ordinaria y pago/acreditación restringido al beneficiario o cesionario.", funcionesAsociadas := ["pagoChequeNoALaOrdenValidoArt501"] }
  , { unidadId := "art-502", categoria := .regla_determinista, resumen := "Tope de responsabilidad por perjuicios del girado igual al importe del cheque.", funcionesAsociadas := ["indemnizacionMaximaGiradoArt502"] }
  , { unidadId := "art-503", categoria := .regla_determinista, resumen := "Efecto del cheque certificado: obligación directa del girado y liberación del girador.", funcionesAsociadas := ["responsabilidadTrasCertificacionArt503"] }
  , { unidadId := "art-504", categoria := .regla_determinista, resumen := "Formas legales de acreditar el protesto de un cheque presentado en tiempo hábil.", funcionesAsociadas := ["accionTenedorHabilitadaPorProtestoArt504"] }
  , { unidadId := "art-505", categoria := .regla_determinista, resumen := "Pérdida de acción contra endosantes y, ante liquidación con fondos previos, contra girador por presentación extemporánea.", funcionesAsociadas := ["accionConservadaPesePresentacionTardiaArt505"] }
  , { unidadId := "art-506", categoria := .regla_determinista, resumen := "Solidaridad cambiaria y libertad de accionar individual o colectivamente sin orden de prelación.", funcionesAsociadas := ["puedeAccionarContraCualquierObligadoArt506"] }
  , { unidadId := "art-507", categoria := .regla_determinista, resumen := "Rubros reclamables por el portador o tenedor del cheque no pagado.", funcionesAsociadas := ["montoReclamablePortadorArt507"] }
  , { unidadId := "art-508", categoria := .regla_determinista, resumen := "Rubros reclamables en regreso por el obligado que pagó el cheque.", funcionesAsociadas := ["montoReclamablePagadorArt508"] }
  , { unidadId := "art-509", categoria := .regla_determinista, resumen := "Derecho del obligado que paga a exigir entrega del cheque protestado y recibo.", funcionesAsociadas := ["debeEntregarseChequeProtestadoYReciboArt509"] }
  , { unidadId := "art-510", categoria := .regla_derrotable, resumen := "Prórroga de plazos de presentación o protesto por fuerza mayor o caso fortuito no puramente personal.", funcionesAsociadas := ["procedeProrrogaFuerzaMayorChequeArt510"] }
  , { unidadId := "art-511", categoria := .regla_determinista, resumen := "Alcance de responsabilidad según momento de la firma frente a alteración del texto del cheque.", funcionesAsociadas := ["alcanceTextoObligacionChequeArt511"] }
  , { unidadId := "art-512", categoria := .regla_determinista, resumen := "Prescripción de seis meses para acciones del portador y acciones de regreso entre obligados.", funcionesAsociadas := ["accionChequeVigenteArt512"] }
  , { unidadId := "art-513", categoria := .no_operativa, resumen := "Norma remisoria sobre interrupción de prescripción.", funcionesAsociadas := [] }
  , { unidadId := "art-514", categoria := .regla_determinista, resumen := "Regla de conflicto de leyes: sujeción a la ley del Estado donde el cheque debe pagarse.", funcionesAsociadas := ["rigeLeyLugarDePagoChequeArt514"] }
  , { unidadId := "art-515", categoria := .regla_determinista, resumen := "Cómputo de plazos de presentación y protesto: días feriados intermedios incluidos y prórroga al primer día hábil siguiente.", funcionesAsociadas := ["diaPresentacionEnPlazoArt515"] }
  , { unidadId := "art-516", categoria := .regla_determinista, resumen := "Calidad de título ejecutivo del cheque protestado en plazo por falta de fondos y vía verbal sumaria supletoria.", funcionesAsociadas := ["viaProcesalChequeArt516"] }
  , { unidadId := "art-517", categoria := .regla_determinista, resumen := "Facultad del girado de pagar el cheque dentro de los trece meses posteriores a la emisión.", funcionesAsociadas := ["giradoPuedePagarChequeArt517"] }
  , { unidadId := "art-518", categoria := .regla_derrotable, resumen := "Distribución irrenunciable de pérdida por cheque falsificado, con plazo de reclamo de seis meses desde estado de cuenta.", funcionesAsociadas := ["responsableChequeFalsificadoArt518"] }
  , { unidadId := "art-519", categoria := .regla_determinista, resumen := "Valor probatorio equivalente de imágenes digitalizadas en cámara de compensación y facultad de destrucción física.", funcionesAsociadas := ["imagenDigitalChequeValidaArt519"] }
  , { unidadId := "art-520", categoria := .regla_determinista, resumen := "Rango sancionatorio de multas entre 1 y 30 SBU por incumplimientos del capítulo del cheque.", funcionesAsociadas := ["multaChequesEnRangoLegalArt520"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Exclusión absoluta de responsabilidad estatal por solvencia o deudas de entidades privadas, SFPS, valores y seguros.", funcionesAsociadas := ["estadoAsumeSolvenciaODeudaPrivadaDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa, resumen := "Asunción orgánica por la JPRF de competencias normativas de juntas y directorios previos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Tasas legales fijas de conversión a dólares (25.000 sucres/USD, UVC 2,6289 USD, SMVG USD 4) e interés tributario 16,82 % anual.", funcionesAsociadas := ["convertirSucresACentavosUSDDG3", "convertirUVCACentavosUSDDG3", "convertirSMVGADolaresDG3", "interesAnualTributarioConvertidoDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa, resumen := "Potestad regulatoria de JPRF y requerimiento de información del BCE sobre transacciones con paraísos fiscales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_derrotable, resumen := "Retención temporal motivada de depósitos e inversiones y su caducidad a los 15 días salvo confirmación judicial.", funcionesAsociadas := ["retencionTemporalVigenteDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_derrotable, resumen := "Transferencia anual de pasivos inmovilizados a la Cuenta Única (> 5 años hasta 25 % SBU o > 10 años mayores) salvo bloqueo legal o judicial.", funcionesAsociadas := ["pasivoInmovilizadoTransferibleTesoroDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .estandar_abierto { unidadId := "disposicion-general-septima", conceptoIndeterminado := "Justificaciones adicionales motivadas sobre el origen de recursos en acreencias de mayor cuantía", motivoAbstencion := "El umbral monetario lo fija la Junta y la suficiencia motivada de las justificaciones de origen lícito se evalúa caso a caso por el liquidador.", autoridadInterprete := "Liquidador en proceso de liquidación forzosa y Junta de Política y Regulación Financiera" }, resumen := "Facultad motivada del liquidador para requerir justificación adicional del origen de fondos en acreencias mayores.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_derrotable, resumen := "Abstención administrativa cuando el reclamante actúa como parte actora en justicia ordinaria sobre la misma materia, salvo ámbito penal.", funcionesAsociadas := ["organismoDebeAbstenerseDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_derrotable, resumen := "Ineficacia de acciones personales contra miembros de JPRF y superintendentes, salvo Fiscalía, órganos de control y repetición.", funcionesAsociadas := ["accionJudicialPersonalAdmisibleDG9"] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_derrotable, resumen := "Consignación de contribuciones a la Cuenta Única del Tesoro Nacional salvo Fondo de Seguros Privados.", funcionesAsociadas := ["contribucionVaACuentaUnicaDG10"] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .regla_determinista, resumen := "Depósito en Cuenta Única de la contribución del 1 % de planillas IESS (0,5 % IECE + 0,5 % SECAP) desde 2015.", funcionesAsociadas := ["contribucionPlanillaIECESECAP_DG11"] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .no_operativa, resumen := "Competencia sancionadora de SCVS en el mercado de valores y seguros.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-tercera", categoria := .regla_determinista, resumen := "Garantía de libre transferibilidad al exterior de utilidades de inversión extranjera directa tras cumplir obligaciones.", funcionesAsociadas := ["transferibilidadIEDGarantizadaDG13"] }
  , { unidadId := "disposicion-general-decima-cuarta", categoria := .regla_derrotable, resumen := "Contribución de 0,5 % (reducible hasta 0,01 %) en operaciones de crédito, exención Art. 225 CRE, rezago ≤ 48 h y reparto 50 % Estado / 50 % SOLCA.", funcionesAsociadas := ["contribucionSolcaYRepartoDG14"] }
  , { unidadId := "disposicion-general-decima-quinta", categoria := .regla_determinista, resumen := "Sujeción de transferencias a rendición de cuentas conforme normativa de finanzas públicas.", funcionesAsociadas := ["transferenciaSujetaRendicionDG15"] }
  , { unidadId := "disposicion-general-decima-septima", categoria := .regla_determinista, resumen := "Conservación y traslado del carácter reservado de la información personal en intercambios entre entidades del Estado.", funcionesAsociadas := ["conservaReservaEnIntercambioEstatalDG17"] }
  , { unidadId := "disposicion-general-decima-octava", categoria := .regla_determinista, resumen := "Estructura tripartita del COMF y cómputo exclusivo en días hábiles o útiles para todo término.", funcionesAsociadas := ["diasComputablesTerminoDG18"] }
  , { unidadId := "disposicion-general-decimo-novena", categoria := .regla_determinista, resumen := "Calificación obligatoria como empresas auxiliares para personas jurídicas dedicadas a colocación o administración de cartera.", funcionesAsociadas := ["requiereCalificacionAuxiliarCarteraDG19"] }
  , { unidadId := "disposicion-general-vigesima", categoria := .regla_determinista, resumen := "Obligación de todo titular de RUC de mantener al menos un canal de cobro electrónico.", funcionesAsociadas := ["cumpleCanalCobroElectronicoRUCDG20"] }
  , { unidadId := "disposicion-general-vigesima-primera", categoria := .regla_determinista, resumen := "Constitución del fondo de garantías administrado por CONAFIPS con hasta el 50 % de utilidades de entidades financieras públicas.", funcionesAsociadas := ["aporteFondoGarantiasCONAFIPSValidoDG21"] }
  , { unidadId := "disposicion-general-vigesima-segunda", categoria := .regla_derrotable, resumen := "Requisito de aprobación previa del ente rector de finanzas públicas solo si decisión JPRF afecta su financiamiento preexistente.", funcionesAsociadas := ["requiereAprobacionFinanzasJPRFDG22"] }
  , { unidadId := "disposicion-general-vigesima-tercera", categoria := .no_operativa, resumen := "Creación orgánica, competencia y subrogación de activos/pasivos de la Unidad de Gestión y Regularización.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-cuarta", categoria := .regla_determinista, resumen := "Prelación en venta de acciones por entidades públicas: restitución al BCE y reparto de remanente 70 % BCE / 30 % entidad.", funcionesAsociadas := ["distribucionVentaAccionesPublicasDG24"] }
  , { unidadId := "disposicion-general-vigesima-quinta", categoria := .no_operativa, resumen := "Mandato de ajuste de resoluciones sobre prohibiciones de participación de accionistas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-sexta", categoria := .regla_determinista, resumen := "Reserva legal expresa del COMF para modificar estructura administrativa o funciones de cuerpos colegiados y entidades públicas.", funcionesAsociadas := ["modificacionEstructuraOrganicaValidaDG26"] }
  , { unidadId := "disposicion-general-vigesima-septima", categoria := .regla_determinista, resumen := "Registro en Primer Sistema y cobertura del 100 % con activos de reserva internacional para moneda fraccionaria y dinero electrónico.", funcionesAsociadas := ["coberturaPrimerSistemaValidaDG27"] }
  , { unidadId := "disposicion-general-vigesima-octava", categoria := .regla_derrotable, resumen := "Patrocinio institucional obligatorio a servidores y miembros de órganos de control/regulación salvo delito flagrante o acción propia.", funcionesAsociadas := ["procedePatrocinioInstitucionalDG28"] }
  , { unidadId := "disposicion-general-vigesima-novena", categoria := .no_operativa, resumen := "Cláusula interpretativa nominal sobre la Junta de Política y Regulación Financiera y Monetaria.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-trigesima", categoria := .regla_determinista, resumen := "Habilitación de condiciones especiales de solución de obligaciones en sectores turístico y agropecuario/pesquero bajo estado de excepción.", funcionesAsociadas := ["elegibleAlivioExcepcionDG30"] }
  , { unidadId := "disposicion-general-trigesima-primera", categoria := .regla_determinista, resumen := "Inclusión obligatoria de bonos del Estado como mecanismo de pago en enajenación de bienes del sector público.", funcionesAsociadas := ["mecanismoPagoBonosEnajenacionDG31"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .no_operativa, resumen := "Cláusula de vigencia transitoria de codificaciones y resoluciones previas no opuestas al COMF.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazo de 180 días para transición laboral al MSP de servidores de Maternidad Gratuita y Atención a la Infancia.", funcionesAsociadas := ["transferenciaServidoresMaternidadEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazos transitorios de transferencia de expedientes (30 días), resolución de reclamos (180 días) y prórroga (1 año).", funcionesAsociadas := ["tramitesTransitoriosJuntaEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Plazo de 1 año para calificación y autorización BCE de redes privadas de pago y compensación.", funcionesAsociadas := ["calificacionRedesPagoEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Plazo máximo de 90 días para que sistemas auxiliares de pago soliciten autorización al BCE.", funcionesAsociadas := ["solicitudAuxiliarPagoEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Plazo máximo de 180 días para que el BCE publique sistemas auxiliares autorizados y en trámite.", funcionesAsociadas := ["publicacionAuxiliaresBCEEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Plazo máximo de 180 días para que el BCE establezca mecanismo de compensación y liquidación para el SFPS.", funcionesAsociadas := ["mecanismoCompensacionSFPSEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Plazo de 90 días para integrar el fideicomiso Fondo Nacional de Garantía al Sistema de Garantía Crediticia.", funcionesAsociadas := ["reformaFondoGarantiaEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Plazo de 18 meses (ampliable una sola vez por 18 meses) para sustituir certificados de autorización.", funcionesAsociadas := ["sustitucionCertificadosEnPlazoDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Plazo de 90 días para conversión de bases de datos de superintendencias al Catastro Público.", funcionesAsociadas := ["conversionCatastroEnPlazoDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista, resumen := "Plazo de 3 años para publicación financiera y supervisión progresiva del SFPS por la SEPS.", funcionesAsociadas := ["supervisionProgresivaSEPSEnPlazoDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .regla_determinista, resumen := "Plazo de 60 días para transformar COSEDE y Fondo de Liquidez en las nuevas entidades del COMF.", funcionesAsociadas := ["transformacionCOSEDEEnPlazoDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "Transferencia a nuevos fideicomisos en máximo 60 días y aporte único del PGE de USD 40.000.000 al seguro SFPS.", funcionesAsociadas := ["transferenciaYAporteFideicomisosValidosDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "Cobertura transitoria de USD 1.000 del Seguro de Depósitos para cooperativas y mutualistas fuera del Segmento 1.", funcionesAsociadas := ["coberturaTransitoriaSFPSDT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_determinista, resumen := "Autorización de entrega de información tributaria del Art. 354 num. 7 sin reciprocidad durante 4 años.", funcionesAsociadas := ["entregaInfoSinReciprocidadPermitidaDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .no_operativa, resumen := "Continuidad orgánica transitoria de entidades financieras públicas hasta decretos ejecutivos de reorganización.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .regla_determinista, resumen := "Transición laboral del sector financiero público y plazo de 180 días para escala remunerativa diferenciada.", funcionesAsociadas := ["escalaRemunerativaPublicaEnPlazoDT17"] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .regla_determinista, resumen := "Plazo de 30 días para reverso de registros contables de intereses sobre bonos Ley 98-17 hasta 2008.", funcionesAsociadas := ["reversoBonosBCEEnPlazoDT18"] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .regla_determinista, resumen := "Aplicación de normas de gestión de activos y pasivos externos del BCE desde el ejercicio fiscal 2014.", funcionesAsociadas := ["aplicaNormativaActivosExternosBCEDT19"] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .regla_determinista, resumen := "Reestructura del BCE en 1 año y denuncia obligatoria de incrementos patrimoniales no justificados hasta 5 años atrás.", funcionesAsociadas := ["reestructuraYDenunciaBCEDT20"] }
  ]

-- ============================================================================
-- 5. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_comf_b5_coop_cerrada_nunca_opera_con_terceros_art445 :
    ∀ (aut : Bool),
      intermediacionConTercerosCoopPermitidaArt445 .cerrada aut = false := by
  intro aut
  rfl

theorem thm_comf_b5_redencion_fallecimiento_sin_supervision_ni_infraccion_art453 :
    ∀ (m cap : DolaresUSD),
      redencionCapitalCoopSeg1PermitidaArt453 true false false m cap = true := by
  intro m cap
  rfl

theorem thm_comf_b5_estipulacion_intereses_cheque_siempre_cero_art480 :
    ∀ (bps : PuntosBase),
      interesExigibleEnChequeBpsArt480 bps = ⟨0⟩ := by
  intro bps
  rfl

theorem thm_comf_b5_girador_no_puede_exonerarse_pago_cheque_art483 :
    ∀ (clausula : Bool),
      giradorRespondePorPagoArt483 clausula = true := by
  intro clausula
  rfl

theorem thm_comf_b5_estado_nunca_asume_solvencia_privada_dg1 :
    ∀ (sup : Bool),
      estadoAsumeSolvenciaODeudaPrivadaDG1 sup = false := by
  intro sup
  rfl

theorem thm_comf_b5_contribucion_solca_exenta_art225_es_cero_dg14 :
    ∀ (m : CentavosUSD) (bps : PuntosBase) (h d : Nat),
      (contribucionSolcaYRepartoDG14 m bps true h d).2 = (⟨0⟩, ⟨0⟩) := by
  intro m bps h d
  rfl

theorem thm_comf_b5_contribucion_solca_conserva_total_dg14 :
    ∀ (m : CentavosUSD) (bps : PuntosBase) (h d : Nat),
      let r := contribucionSolcaYRepartoDG14 m bps false h d
      r.2.1.valor + r.2.2.valor = aplicarPuntosBase m.valor bps := by
  intro m bps h d
  simp only [contribucionSolcaYRepartoDG14, Bool.false_eq_true, ↓reduceIte]
  have hle : aplicarPuntosBase (aplicarPuntosBase m.valor bps) bpsMitadRepartoSolcaDG14 ≤
      aplicarPuntosBase m.valor bps := by
    unfold aplicarPuntosBase bpsMitadRepartoSolcaDG14
    simp only
    have hdiv : (aplicarPuntosBase m.valor bps * 5000) / 10000 ≤ aplicarPuntosBase m.valor bps := by
      omega
    exact hdiv
  omega

theorem thm_comf_b5_venta_acciones_publicas_pago_bce_acotado_dg24 :
    ∀ (venta pasivo : DolaresUSD),
      (distribucionVentaAccionesPublicasDG24 venta pasivo).1.valor ≤ venta.valor ∧
      (distribucionVentaAccionesPublicasDG24 venta pasivo).1.valor ≤ pasivo.valor := by
  intro venta pasivo
  unfold distribucionVentaAccionesPublicasDG24
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

-- ============================================================================
-- 6. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    representanteLegalSFPSHabilitadoArt440 false 0 0 = true ∧
    representanteLegalSFPSHabilitadoArt440 true 0 0 = false ∧
    representanteLegalSFPSHabilitadoArt440 false 4 0 = false ∧
    representanteLegalSFPSHabilitadoArt440 false 5 0 = true ∧
    representanteLegalSFPSHabilitadoArt440 false 0 2 = false ∧
    representanteLegalSFPSHabilitadoArt440 false 0 3 = true ∧
    evaluarRemocionYPlazosConsejoArt441 false ⟨3⟩ ⟨30⟩ ⟨90⟩ = "sin_causal_remocion" ∧
    evaluarRemocionYPlazosConsejoArt441 true ⟨3⟩ ⟨30⟩ ⟨90⟩ = "asamblea_en_plazo" ∧
    evaluarRemocionYPlazosConsejoArt441 true ⟨4⟩ ⟨30⟩ ⟨90⟩ = "convocatoria_por_organismo_control" ∧
    evaluarRemocionYPlazosConsejoArt441 true ⟨3⟩ ⟨31⟩ ⟨90⟩ = "convocatoria_por_organismo_control" ∧
    evaluarRemocionYPlazosConsejoArt441 true ⟨3⟩ ⟨30⟩ ⟨91⟩ = "liquidacion_forzosa" ∧
    participacionGrupoSFPSValidaArt443 false true = true ∧
    participacionGrupoSFPSValidaArt443 true true = false ∧
    intermediacionConTercerosCoopPermitidaArt445 .abierta true = true ∧
    intermediacionConTercerosCoopPermitidaArt445 .cerrada true = false ∧
    actividadNoFinancieraCoopPermitidaArt446 false true true true = true ∧
    actividadNoFinancieraCoopPermitidaArt446 true true true true = false ∧
    transformacionCoopASociedadAnonimaValidaArt446_1 true true = true ∧
    esSegmento1CooperativaArt447 ⟨79999999⟩ = false ∧
    esSegmento1CooperativaArt447 ⟨80000000⟩ = false ∧
    esSegmento1CooperativaArt447 ⟨80000001⟩ = true ∧
    capitalizacionCoopValidaArt448 true true false = false ∧
    capitalizacionCoopValidaArt448 true true true = true := by
  decide

example :
    cupoCreditoVinculadoSeg1ValidoArt450 false true true ⟨1000⟩ ⟨100⟩ ⟨10000⟩ = true ∧
    cupoCreditoVinculadoSeg1ValidoArt450 false true true ⟨1001⟩ ⟨100⟩ ⟨10000⟩ = false ∧
    cupoCreditoVinculadoSeg1ValidoArt450 false true true ⟨1000⟩ ⟨101⟩ ⟨10000⟩ = false ∧
    cupoCreditoVinculadoSeg1ValidoArt450 true false false ⟨9999⟩ ⟨9999⟩ ⟨10000⟩ = true ∧
    ordenPagoEntreCooperativasValidaArt451 true true true = true ∧
    prioridadInversionCoopArt452 .mismoSectorFinanciero = 1 ∧
    prioridadInversionCoopArt452 .mercadoSecundarioValores = 2 ∧
    prioridadInversionCoopArt452 .entidadFinancieraPrivada = 2 ∧
    redencionCapitalCoopSeg1PermitidaArt453 false false false ⟨499⟩ ⟨10000⟩ = true ∧
    redencionCapitalCoopSeg1PermitidaArt453 false false false ⟨500⟩ ⟨10000⟩ = true ∧
    redencionCapitalCoopSeg1PermitidaArt453 false false false ⟨501⟩ ⟨10000⟩ = false ∧
    redencionCapitalCoopSeg1PermitidaArt453 true false false ⟨9999⟩ ⟨10000⟩ = true ∧
    redencionCapitalCoopSeg1PermitidaArt453 true true false ⟨0⟩ ⟨10000⟩ = false ∧
    requiereAuditoresInternoYExternoCoopArt455 ⟨4999999⟩ = false ∧
    requiereAuditoresInternoYExternoCoopArt455 ⟨5000000⟩ = false ∧
    requiereAuditoresInternoYExternoCoopArt455 ⟨5000001⟩ = true ∧
    supervisionAuxiliarCoopValidaArt456 true true = true ∧
    sancionProhibicionCoopArt457 .adquirirAccionesPrivadasSinArt443 true = "permitido" ∧
    sancionProhibicionCoopArt457 .adquirirAccionesPrivadasSinArt443 false = "infraccion_muy_grave" ∧
    sancionProhibicionCoopArt457 .concederPreferenciasOPrivilegios false = "infraccion_grave" ∧
    operacionCajaBancoComunalValidaArt458 false true = true ∧
    operacionCajaBancoComunalValidaArt458 true true = false := by
  decide

example :
    participacionSocioMutualistaValidaArt463 ⟨599⟩ ⟨10000⟩ 1 true false = true ∧
    participacionSocioMutualistaValidaArt463 ⟨600⟩ ⟨10000⟩ 1 true false = true ∧
    participacionSocioMutualistaValidaArt463 ⟨601⟩ ⟨10000⟩ 1 true false = false ∧
    participacionSocioMutualistaValidaArt463 ⟨600⟩ ⟨10000⟩ 0 true false = false ∧
    participacionSocioMutualistaValidaArt463 ⟨600⟩ ⟨10000⟩ 2 true false = false ∧
    patrimonioYReservaMutualistaValidosArt464 ⟨1799999⟩ ⟨0⟩ ⟨10000⟩ ⟨10000⟩ ⟨1000⟩ = false ∧
    patrimonioYReservaMutualistaValidosArt464 ⟨1800000⟩ ⟨0⟩ ⟨10000⟩ ⟨10000⟩ ⟨999⟩ = false ∧
    patrimonioYReservaMutualistaValidosArt464 ⟨1800000⟩ ⟨0⟩ ⟨10000⟩ ⟨10000⟩ ⟨1000⟩ = true ∧
    patrimonioYReservaMutualistaValidosArt464 ⟨1800001⟩ ⟨9999⟩ ⟨10000⟩ ⟨10000⟩ ⟨999⟩ = false ∧
    patrimonioYReservaMutualistaValidosArt464 ⟨1800000⟩ ⟨10000⟩ ⟨10000⟩ ⟨10000⟩ ⟨0⟩ = true ∧
    inversionYExoneracionMutualistaArt465 ⟨9999⟩ ⟨9999⟩ ⟨10000⟩ true = (true, true) ∧
    inversionYExoneracionMutualistaArt465 ⟨10000⟩ ⟨9999⟩ ⟨10000⟩ true = (true, true) ∧
    inversionYExoneracionMutualistaArt465 ⟨10000⟩ ⟨10000⟩ ⟨10000⟩ false = (false, false) ∧
    inversionYExoneracionMutualistaArt465 ⟨10001⟩ ⟨9999⟩ ⟨10000⟩ false = (false, false) ∧
    cajaCentralConstitucionYOperacionValidaArt468 19 true true = false ∧
    cajaCentralConstitucionYOperacionValidaArt468 20 true true = true ∧
    cajaCentralConstitucionYOperacionValidaArt468 21 true true = true ∧
    operacionCajaCentralValidaArt470 true true true true = true ∧
    operacionCajaCentralValidaArt470 true true false true = false ∧
    regimenEspecialCajaCentralArt472 true = (true, false) ∧
    auxiliarSFPSCalificadaArt474 true true = true ∧
    inversionAuxiliarSFPSPermitidaArt475 false = true ∧
    inversionAuxiliarSFPSPermitidaArt475 true = false := by
  decide

example :
    chequeValidoFormalmenteArt479 true true true true true true = true ∧
    chequeValidoFormalmenteArt479 true true true true true false = false ∧
    interesExigibleEnChequeBpsArt480 ⟨500⟩ = ⟨0⟩ ∧
    obligacionesOtrosFirmantesValidasArt481 true = true ∧
    obligadoPersonalmentePorFirmaChequeArt482 true false = true ∧
    giradorRespondePorPagoArt483 true = true ∧
    emisionChequePermitidaArt484 false = true ∧
    emisionChequePermitidaArt484 true = false ∧
    endosoChequeValidoArt485 false 2 = true ∧
    endosoChequeValidoArt485 false 3 = true ∧
    endosoChequeValidoArt485 false 4 = false ∧
    endosoChequeValidoArt485 true 1 = false ∧
    endosoEscritoYFirmadoArt486 true true = true ∧
    tipoEndosoChequePermitidoArt487 false false = true ∧
    tipoEndosoChequePermitidoArt487 true false = false ∧
    endosanteGarantizaPagoArt488 false = true ∧
    excepcionPersonalOponibleChequeArt490 false = false ∧
    excepcionPersonalOponibleChequeArt490 true = true ∧
    efectoEndosoChequeArt491 true = "cesion_ordinaria" ∧
    efectoEndosoChequeArt491 false = "endoso_cambiario" ∧
    leyendaEnLugarDeProtestoPermitidaArt492 false false false = false ∧
    leyendaEnLugarDeProtestoPermitidaArt492 true false false = true ∧
    plazoPresentacionChequeDiasArt493 .giradoYPagaderoEnEcuador = ⟨20⟩ ∧
    plazoPresentacionChequeDiasArt493 .giradoEnExteriorPagaderoEnEcuador = ⟨90⟩ ∧
    plazoPresentacionChequeDiasArt493 .giradoEnEcuadorPagaderoEnExterior = ⟨0⟩ ∧
    presentacionCamaraEquivalePagoArt494 true = true := by
  decide

example :
    revocatoriaChequeEfectivaYRetencionArt495 true true ⟨5⟩ = "retener_importe" ∧
    revocatoriaChequeEfectivaYRetencionArt495 true true ⟨6⟩ = "retener_importe" ∧
    revocatoriaChequeEfectivaYRetencionArt495 true true ⟨7⟩ = "retencion_prescrita" ∧
    revocatoriaChequeEfectivaYRetencionArt495 true false ⟨1⟩ = "protesto_obligatorio" ∧
    debePagarChequePeseEventosGiradorArt496 true false = true ∧
    debePagarChequePeseEventosGiradorArt496 false true = false ∧
    resultadoPagoParcialChequeArt497 ⟨1000⟩ ⟨600⟩ true = (⟨600⟩, ⟨400⟩) ∧
    resultadoPagoParcialChequeArt497 ⟨1000⟩ ⟨600⟩ false = (⟨0⟩, ⟨1000⟩) ∧
    verificacionGiradoCumplidaArt498 true true = true ∧
    multaChequeProtestadoCentavosArt499 ⟨10000⟩ = ⟨1000⟩ ∧
    pagoChequeNoALaOrdenValidoArt501 true false = false ∧
    pagoChequeNoALaOrdenValidoArt501 true true = true ∧
    indemnizacionMaximaGiradoArt502 ⟨5000⟩ ⟨3000⟩ = ⟨3000⟩ ∧
    responsabilidadTrasCertificacionArt503 true = (true, false) ∧
    accionTenedorHabilitadaPorProtestoArt504 true .actaNotarioPublico = true ∧
    accionConservadaPesePresentacionTardiaArt505 false true true = false ∧
    accionConservadaPesePresentacionTardiaArt505 false true false = true ∧
    puedeAccionarContraCualquierObligadoArt506 true = true ∧
    montoReclamablePortadorArt507 ⟨1000⟩ ⟨50⟩ ⟨20⟩ = ⟨1070⟩ ∧
    montoReclamablePagadorArt508 ⟨1050⟩ ⟨30⟩ ⟨20⟩ = ⟨1100⟩ ∧
    debeEntregarseChequeProtestadoYReciboArt509 true = true ∧
    procedeProrrogaFuerzaMayorChequeArt510 true false = true ∧
    procedeProrrogaFuerzaMayorChequeArt510 true true = false ∧
    alcanceTextoObligacionChequeArt511 false = "texto_original" ∧
    alcanceTextoObligacionChequeArt511 true = "texto_alterado" := by
  decide

example :
    accionChequeVigenteArt512 ⟨5⟩ false = true ∧
    accionChequeVigenteArt512 ⟨6⟩ false = false ∧
    accionChequeVigenteArt512 ⟨7⟩ false = false ∧
    accionChequeVigenteArt512 ⟨6⟩ true = true ∧
    rigeLeyLugarDePagoChequeArt514 true = true ∧
    diaPresentacionEnPlazoArt515 ⟨20⟩ ⟨20⟩ false false = true ∧
    diaPresentacionEnPlazoArt515 ⟨21⟩ ⟨20⟩ true true = true ∧
    diaPresentacionEnPlazoArt515 ⟨21⟩ ⟨20⟩ false true = false ∧
    viaProcesalChequeArt516 true false = "titulo_ejecutivo" ∧
    viaProcesalChequeArt516 false false = "juicio_verbal_sumario" ∧
    giradoPuedePagarChequeArt517 ⟨12⟩ = true ∧
    giradoPuedePagarChequeArt517 ⟨13⟩ = true ∧
    giradoPuedePagarChequeArt517 ⟨14⟩ = false ∧
    responsableChequeFalsificadoArt518 false false false ⟨0⟩ = "girado" ∧
    responsableChequeFalsificadoArt518 true false false ⟨6⟩ = "girado" ∧
    responsableChequeFalsificadoArt518 true false false ⟨7⟩ = "girador" ∧
    responsableChequeFalsificadoArt518 true true false ⟨1⟩ = "girador" ∧
    imagenDigitalChequeValidaArt519 true = true ∧
    multaChequesEnRangoLegalArt520 ⟨0⟩ = false ∧
    multaChequesEnRangoLegalArt520 ⟨1⟩ = true ∧
    multaChequesEnRangoLegalArt520 ⟨2⟩ = true ∧
    multaChequesEnRangoLegalArt520 ⟨29⟩ = true ∧
    multaChequesEnRangoLegalArt520 ⟨30⟩ = true ∧
    multaChequesEnRangoLegalArt520 ⟨31⟩ = false := by
  decide

example :
    estadoAsumeSolvenciaODeudaPrivadaDG1 true = false ∧
    convertirSucresACentavosUSDDG3 25000 = ⟨100⟩ ∧
    convertirSucresACentavosUSDDG3 24999 = ⟨99⟩ ∧
    convertirSucresACentavosUSDDG3 25001 = ⟨100⟩ ∧
    convertirUVCACentavosUSDDG3 1 = ⟨262⟩ ∧
    convertirUVCACentavosUSDDG3 100 = ⟨26289⟩ ∧
    convertirSMVGADolaresDG3 1 = ⟨4⟩ ∧
    convertirSMVGADolaresDG3 2 = ⟨8⟩ ∧
    interesAnualTributarioConvertidoDG3 ⟨10000⟩ = ⟨1682⟩ ∧
    retencionTemporalVigenteDG5 ⟨14⟩ false = true ∧
    retencionTemporalVigenteDG5 ⟨15⟩ false = false ∧
    retencionTemporalVigenteDG5 ⟨16⟩ false = false ∧
    retencionTemporalVigenteDG5 ⟨20⟩ true = true ∧
    pasivoInmovilizadoTransferibleTesoroDG6 ⟨2500⟩ ⟨10000⟩ ⟨5⟩ false = false ∧
    pasivoInmovilizadoTransferibleTesoroDG6 ⟨2500⟩ ⟨10000⟩ ⟨6⟩ false = true ∧
    pasivoInmovilizadoTransferibleTesoroDG6 ⟨2501⟩ ⟨10000⟩ ⟨6⟩ false = false ∧
    pasivoInmovilizadoTransferibleTesoroDG6 ⟨2501⟩ ⟨10000⟩ ⟨10⟩ false = false ∧
    pasivoInmovilizadoTransferibleTesoroDG6 ⟨2501⟩ ⟨10000⟩ ⟨11⟩ false = true ∧
    organismoDebeAbstenerseDG8 true false = true ∧
    organismoDebeAbstenerseDG8 true true = false ∧
    accionJudicialPersonalAdmisibleDG9 true false false false = false ∧
    accionJudicialPersonalAdmisibleDG9 true true false false = true ∧
    contribucionVaACuentaUnicaDG10 false = true ∧
    contribucionVaACuentaUnicaDG10 true = false := by
  decide

example :
    contribucionPlanillaIECESECAP_DG11 ⟨10000⟩ = (⟨100⟩, ⟨50⟩, ⟨50⟩) ∧
    transferibilidadIEDGarantizadaDG13 true true = true ∧
    contribucionSolcaYRepartoDG14 ⟨10000⟩ ⟨50⟩ false 48 30 = (true, ⟨25⟩, ⟨25⟩) ∧
    contribucionSolcaYRepartoDG14 ⟨10000⟩ ⟨51⟩ false 48 30 = (false, ⟨25⟩, ⟨26⟩) ∧
    contribucionSolcaYRepartoDG14 ⟨10000⟩ ⟨1⟩ false 48 30 = (true, ⟨0⟩, ⟨1⟩) ∧
    contribucionSolcaYRepartoDG14 ⟨10000⟩ ⟨0⟩ false 48 30 = (false, ⟨0⟩, ⟨0⟩) ∧
    contribucionSolcaYRepartoDG14 ⟨10000⟩ ⟨50⟩ false 49 30 = (false, ⟨25⟩, ⟨25⟩) ∧
    contribucionSolcaYRepartoDG14 ⟨10000⟩ ⟨50⟩ false 48 29 = (false, ⟨25⟩, ⟨25⟩) ∧
    contribucionSolcaYRepartoDG14 ⟨10000⟩ ⟨50⟩ true 48 30 = (true, ⟨0⟩, ⟨0⟩) ∧
    transferenciaSujetaRendicionDG15 true = true ∧
    conservaReservaEnIntercambioEstatalDG17 true = true ∧
    diasComputablesTerminoDG18 ⟨15⟩ = ⟨15⟩ ∧
    requiereCalificacionAuxiliarCarteraDG19 true false = true ∧
    cumpleCanalCobroElectronicoRUCDG20 true 0 = false ∧
    cumpleCanalCobroElectronicoRUCDG20 true 1 = true ∧
    cumpleCanalCobroElectronicoRUCDG20 true 2 = true ∧
    aporteFondoGarantiasCONAFIPSValidoDG21 ⟨5000⟩ ⟨10000⟩ = true ∧
    aporteFondoGarantiasCONAFIPSValidoDG21 ⟨5001⟩ ⟨10000⟩ = false ∧
    requiereAprobacionFinanzasJPRFDG22 true = true := by
  decide

example :
    distribucionVentaAccionesPublicasDG24 ⟨15000⟩ ⟨5000⟩ = (⟨5000⟩, ⟨7000⟩, ⟨3000⟩) ∧
    modificacionEstructuraOrganicaValidaDG26 true = true ∧
    coberturaPrimerSistemaValidaDG27 ⟨10000⟩ ⟨9999⟩ = false ∧
    coberturaPrimerSistemaValidaDG27 ⟨10000⟩ ⟨10000⟩ = true ∧
    coberturaPrimerSistemaValidaDG27 ⟨10000⟩ ⟨10001⟩ = true ∧
    procedePatrocinioInstitucionalDG28 true false false = true ∧
    procedePatrocinioInstitucionalDG28 true true false = false ∧
    elegibleAlivioExcepcionDG30 .turisticoRegistrado true = true ∧
    elegibleAlivioExcepcionDG30 .noAfectado true = false ∧
    mecanismoPagoBonosEnajenacionDG31 true true = true ∧
    mecanismoPagoBonosEnajenacionDG31 true false = false ∧
    transferenciaServidoresMaternidadEnPlazoDT2 ⟨180⟩ true = true ∧
    transferenciaServidoresMaternidadEnPlazoDT2 ⟨181⟩ true = false ∧
    tramitesTransitoriosJuntaEnPlazoDT3 ⟨30⟩ ⟨180⟩ ⟨1⟩ = true ∧
    tramitesTransitoriosJuntaEnPlazoDT3 ⟨31⟩ ⟨180⟩ ⟨1⟩ = false ∧
    tramitesTransitoriosJuntaEnPlazoDT3 ⟨30⟩ ⟨181⟩ ⟨1⟩ = false ∧
    tramitesTransitoriosJuntaEnPlazoDT3 ⟨30⟩ ⟨180⟩ ⟨2⟩ = false := by
  decide

example :
    calificacionRedesPagoEnPlazoDT4 ⟨1⟩ true = true ∧
    calificacionRedesPagoEnPlazoDT4 ⟨2⟩ true = false ∧
    solicitudAuxiliarPagoEnPlazoDT5 ⟨90⟩ = true ∧
    solicitudAuxiliarPagoEnPlazoDT5 ⟨91⟩ = false ∧
    publicacionAuxiliaresBCEEnPlazoDT6 ⟨180⟩ = true ∧
    publicacionAuxiliaresBCEEnPlazoDT6 ⟨181⟩ = false ∧
    mecanismoCompensacionSFPSEnPlazoDT7 ⟨180⟩ = true ∧
    mecanismoCompensacionSFPSEnPlazoDT7 ⟨181⟩ = false ∧
    reformaFondoGarantiaEnPlazoDT8 ⟨90⟩ = true ∧
    reformaFondoGarantiaEnPlazoDT8 ⟨91⟩ = false ∧
    sustitucionCertificadosEnPlazoDT9 ⟨18⟩ false = true ∧
    sustitucionCertificadosEnPlazoDT9 ⟨19⟩ false = false ∧
    sustitucionCertificadosEnPlazoDT9 ⟨36⟩ true = true ∧
    sustitucionCertificadosEnPlazoDT9 ⟨37⟩ true = false ∧
    conversionCatastroEnPlazoDT10 ⟨90⟩ = true ∧
    conversionCatastroEnPlazoDT10 ⟨91⟩ = false ∧
    supervisionProgresivaSEPSEnPlazoDT11 ⟨3⟩ = true ∧
    supervisionProgresivaSEPSEnPlazoDT11 ⟨4⟩ = false ∧
    transformacionCOSEDEEnPlazoDT12 ⟨60⟩ = true ∧
    transformacionCOSEDEEnPlazoDT12 ⟨61⟩ = false := by
  decide

example :
    transferenciaYAporteFideicomisosValidosDT13 ⟨60⟩ ⟨40000000⟩ = true ∧
    transferenciaYAporteFideicomisosValidosDT13 ⟨61⟩ ⟨40000000⟩ = false ∧
    transferenciaYAporteFideicomisosValidosDT13 ⟨60⟩ ⟨39999999⟩ = false ∧
    coberturaTransitoriaSFPSDT14 true ⟨500⟩ false = ⟨1000⟩ ∧
    coberturaTransitoriaSFPSDT14 true ⟨999⟩ true = ⟨1000⟩ ∧
    coberturaTransitoriaSFPSDT14 true ⟨1001⟩ true = ⟨1001⟩ ∧
    entregaInfoSinReciprocidadPermitidaDT15 ⟨4⟩ = true ∧
    entregaInfoSinReciprocidadPermitidaDT15 ⟨5⟩ = false ∧
    escalaRemunerativaPublicaEnPlazoDT17 ⟨180⟩ = true ∧
    escalaRemunerativaPublicaEnPlazoDT17 ⟨181⟩ = false ∧
    reversoBonosBCEEnPlazoDT18 ⟨30⟩ = true ∧
    reversoBonosBCEEnPlazoDT18 ⟨31⟩ = false ∧
    aplicaNormativaActivosExternosBCEDT19 2013 = false ∧
    aplicaNormativaActivosExternosBCEDT19 2014 = true ∧
    aplicaNormativaActivosExternosBCEDT19 2015 = true ∧
    reestructuraYDenunciaBCEDT20 ⟨1⟩ ⟨5⟩ true = (true, true) ∧
    reestructuraYDenunciaBCEDT20 ⟨2⟩ ⟨5⟩ true = (false, true) ∧
    reestructuraYDenunciaBCEDT20 ⟨1⟩ ⟨6⟩ true = (true, false) := by
  decide

end LeyesEc.Fase7B.NivelA.COMF.Bloque05
