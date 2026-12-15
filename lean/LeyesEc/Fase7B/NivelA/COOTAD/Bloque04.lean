import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COOTAD.Bloque04

Formalización granular integral de las 118 unidades del Bloque04 del
**Código Orgánico de Organización Territorial, Autonomía y Descentralización (COOTAD)**
(`codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion`):
- Administración financiera y talento humano de los GADs: unidad financiera, tesorería
  (observación en 24h, prohibición de préstamo de fondos con multa 2x, depósito diario/semanal),
  remuneraciones y dietas de dignatarios (topes 50%/40%/80%/10%), Gobierno para Resultados del
  Desarrollo y licencias de infraestructura de telecomunicaciones (término 30d, silencio positivo)
  (Arts. 339–363-1).
- Bienes de los GADs: dominio público (uso público y servicio público) y dominio privado,
  cambio de categoría (2/3), cesión en urbanizaciones (15%–35%, 50% áreas verdes, umbral 3000 m²),
  uso lucrativo excepcional (≥ 50% utilidades), venta directa (5 años posesión, 4to/2do grado),
  comodato (reversión 3 años) y soterramiento de redes (Arts. 414–466-1).
- Fraccionamiento, reestructuración, urbanización (60d, recargo 20%), fajas (5 años), partición
  administrativa (3d observaciones, 10 años prescripción, multa 100% avalúo) y servidumbres
  gratuitas (≤ 10% superficie) (Arts. 470–488).
- Tributación municipal y metropolitana: catastro bienal, estímulos tributarios (hasta 50%,
  hasta 10 años, restitución 100%, Amazonía/frontera > 30%), impuesto predial urbano (0,25‰–5‰,
  recargo 2‰, deducción hipotecaria 20%–40% tope 50%, exenciones 25 SBU / $48.000 / 5 y 2 años,
  pronto pago ene-jun y recargo 10% julio+), predial rural (0,25‰–3‰, exención 15 SBU, pérdidas
  > 20%, 2 dividendos con 10% descuento 15d antes), sanciones catastrales (25%–125% y 12,5%–250% SBU)
  y actualización de avalúos por hipoteca/venta (70%–100%, 5d hábiles, aviso 3d) (Arts. 489–527).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COOTAD.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion"
def codigoPadre : String := "COOTAD"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-339", "art-340", "art-341", "art-342", "art-343", "art-344", "art-345", "art-346"
  , "art-347", "art-348", "art-349", "art-354", "art-355", "art-356", "art-357", "art-358"
  , "art-359", "art-360", "art-361", "art-361-1", "art-362", "art-363-1", "art-414", "art-415"
  , "art-416", "art-417", "art-418", "art-419", "art-420", "art-421", "art-422", "art-423"
  , "art-424", "art-425", "art-426", "art-427", "art-428", "art-429", "art-430", "art-431"
  , "art-432", "art-433", "art-434", "art-434-1", "art-434-2", "art-435", "art-436", "art-437"
  , "art-438", "art-440", "art-441", "art-442", "art-443", "art-444", "art-445", "art-456"
  , "art-457", "art-458", "art-460", "art-462", "art-463", "art-464", "art-465", "art-466-1"
  , "art-470", "art-471", "art-472", "art-473", "art-474", "art-475", "art-479", "art-480"
  , "art-481-1", "art-482", "art-482-1", "art-483", "art-484", "art-485", "art-486", "art-488"
  , "art-489", "art-490", "art-491", "art-492", "art-493", "art-494", "art-495", "art-496"
  , "art-498", "art-499", "art-500", "art-501", "art-502", "art-503", "art-504", "art-505"
  , "art-506", "art-507", "art-508", "art-509", "art-510", "art-511", "art-512", "art-514"
  , "art-515", "art-516", "art-517", "art-518", "art-519", "art-520", "art-521", "art-522"
  , "art-523", "art-524", "art-525", "art-526", "art-526-1", "art-527"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Fracción por cien mil (`100` = `1‰`, `25` = `0,25‰`, `500` = `5‰`) para tarifas prediales exactas. -/
structure PorCienMil where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

inductive NivelGADBloque4 where
  | regional
  | provincial
  | metropolitano
  | municipal
  | parroquialRural
  deriving DecidableEq, Repr, BEq

inductive TipoEnteResultadosArt361_1 where
  | gobiernoAutonomoDescentralizado
  | empresaPublicaGAD
  | empresaMixtaGAD
  | mancomunidad
  deriving DecidableEq, Repr, BEq

inductive TipoBienGADArt415 where
  | dominioPrivado
  | dominioPublicoUsoPublico
  | dominioPublicoServicioPublico
  deriving DecidableEq, Repr, BEq

inductive TipoContratoBienGADArt460 where
  | inmuebleEscrituraPublica
  | arrendamientoLocalMenorCotizacion
  | muebleOProrrogaContratoPrivado
  deriving DecidableEq, Repr, BEq

inductive ModalidadIntegracionLotesArt483 where
  | deOficioResolucionLegislativa
  | voluntariaSolicitudCatastral
  deriving DecidableEq, Repr, BEq

inductive TipoImpuestoMunicipalArt491 where
  | propiedadUrbana
  | propiedadRural
  | alcabalas
  | vehiculos
  | matriculasYPatentes
  | espectaculosPublicos
  | utilidadesYPlusvaliaUrbana
  | juego
  | unoPuntoCincoPorMilActivosTotales
  deriving DecidableEq, Repr, BEq

inductive DestinoConstruccionArt510 where
  | patrimonioFamiliar
  | prestamoSocialIessBevMutCoop
  | viviendaPopularOHotel
  | otraViviendaOIndustrial
  deriving DecidableEq, Repr, BEq

inductive TipoActoAlcabalaArt527 where
  | tituloTraslaticioOnerosoInmuebleOBuque
  | prescripcionAdquisitivaOLegadoNoLegitimario
  | usufructoUsoOHabitacion
  | donacionNoLegitimario
  | transferenciaFiduciariaABeneficiario
  | otroActoNoTraslaticio
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes normativas y funciones ejecutables puras
-- ============================================================================

-- Art. 339: Unidad financiera o tesorero CPA en parroquias
def unidadFinancieraValidaArt339 (nivel : NivelGADBloque4) (tieneUnidadFinanciera : Bool)
    (tesoreroEsCPA : Bool) (designadoPorEjecutivo : Bool) : Bool :=
  match nivel with
  | .parroquialRural => tesoreroEsCPA && designadoPorEjecutivo
  | _ => tieneUnidadFinanciera && designadoPorEjecutivo

-- Art. 340: Baja de créditos incobrables y mediación previa a coactiva requieren autorización del ejecutivo
def autorizacionBajaOMediacionFinancieraArt340 (autorizadoPorEjecutivo : Bool)
    (rindeCaucionCGE : Bool) : Bool :=
  autorizadoPorEjecutivo && rindeCaucionCGE

-- Art. 341: Pre intervención o control interno de la máxima autoridad financiera
def controlInternoFinancieroValidoArt341 (verificaOrdenesPago : Bool) (vigilaContabilidad : Bool)
    (objetaOrdenesIlegales : Bool) (analizaPartesCaja : Bool) : Bool :=
  verificaOrdenesPago && vigilaContabilidad && objetaOrdenesIlegales && analizaPartesCaja

-- Art. 342: Recaudación delegada sin ceder titularidad tributaria y separación de caja y contabilidad
def recaudacionDelegadaValidaArt342 (mantieneTitularidadSujetoActivo : Bool)
    (separaCajaYContabilidad : Bool) : Bool :=
  mantieneTitularidadSujetoActivo && separaCajaYContabilidad

-- Art. 343: Designación de tesorero por el ejecutivo y responsabilidad ante autoridad financiera
def designacionTesoreroValidaArt343 (nivel : NivelGADBloque4) (designadoPorEjecutivo : Bool)
    (cumpleRequisitosLey : Bool) (responsableAnteAutoridadFinanciera : Bool) : Bool :=
  match nivel with
  | .parroquialRural => true
  | _ => designadoPorEjecutivo && cumpleRequisitosLey && responsableAnteAutoridadFinanciera

-- Art. 344: Habilitación del tesorero para recaudación, pago y coactiva
def tesoreroHabilitadoArt344 (rindeCaucionCGE : Bool) (subordinadoAutoridadFinanciera : Bool) : Bool :=
  rindeCaucionCGE && subordinadoAutoridadFinanciera

-- Art. 345: Observación de orden de pago ilegal/equivocada dentro de 24 horas
def plazoObservacionOrdenPagoHorasArt345 : Horas := ⟨24⟩

def observacionOrdenPagoEnPlazoArt345 (horasTranscurridas : Horas) (dirigidaAAutoridadCompetente : Bool) : Bool :=
  dirigidaAAutoridadCompetente &&
  decide (horasTranscurridas.valor ≤ plazoObservacionOrdenPagoHorasArt345.valor)

-- Art. 346: Obligación de recibir pagos totales o parciales y contabilizar diariamente
def recepcionPagoCreditoValidaArt346 (recibePagoParcialOTotal : Bool) (anotadoEnTitulo : Bool)
    (contabilizadoDiariamente : Bool) : Bool :=
  recibePagoParcialOTotal && anotadoEnTitulo && contabilizadoDiariamente

-- Art. 347: Prohibición de prestar fondos del GAD; multa igual al doble (2x) del monto
def factorMultaPrestamoFondosArt347 : Nat := 2

def multaPrestamoFondosArt347 (montoPrestamo : CentavosUSD) : CentavosUSD :=
  ⟨montoPrestamo.valor * factorMultaPrestamoFondosArt347⟩

-- Art. 348: Depósito diario en banco público manteniendo solo fondo rotativo autorizado
def depositoFondosGADValidoArt348 (depositadoDiariamenteBancoPublico : Bool) (excedeFondoRotativo : Bool)
    (sinInstitucionBancariaConReglamento : Bool) : Bool :=
  if sinInstitucionBancariaConReglamento then true
  else depositadoDiariamenteBancoPublico && !excedeFondoRotativo

-- Art. 349: Depósito diario de fondos de terceros o transferencia electrónica semanal sin sucursales
def depositoFondosTercerosValidoArt349 (depositadoDiarioCuentaEspecial : Bool)
    (sinSucursalBancaria : Bool) (transferenciaSemanalNotificada : Bool) : Bool :=
  if sinSucursalBancaria then transferenciaSemanalNotificada
  else depositadoDiarioCuentaEspecial

-- Art. 356: Dedicación a tiempo completo de ejecutivos salvo cátedra universitaria y ejecutivo parroquial rural
def incompatibilidadEjecutivoGADArt356 (nivel : NivelGADBloque4) (tiempoCompleto : Bool)
    (tieneOtroCargoOProfesion : Bool) (soloCatedraUniversitaria : Bool) : Bool :=
  match nivel with
  | .parroquialRural => true
  | _ => tiempoCompleto && (!tieneOtroCargoOProfesion || soloCatedraUniversitaria)

-- Art. 357: Designación de secretario del órgano legislativo
def designacionSecretarioLegislativoValidaArt357 (nivel : NivelGADBloque4) (deFueraDelSeno : Bool)
    (deTernaEjecutivo : Bool) (esAbogado : Bool) (esProfesionalArea : Bool)
    (faltaFinanciamientoAdHocVocal : Bool) : Bool :=
  match nivel with
  | .parroquialRural =>
      if faltaFinanciamientoAdHocVocal then true
      else esProfesionalArea
  | _ => deFueraDelSeno && deTernaEjecutivo && esAbogado

-- Art. 358: Topes remunerativos y de dietas (50%, 40%, 50%, 80%, 10%)
def topeRemuneracionLegisladorBpsArt358 : PuntosBase := ⟨5000⟩
def topeRemuneracionVocalParroquialBpsArt358 : PuntosBase := ⟨4000⟩
def topeDietasExternasBpsArt358 : PuntosBase := ⟨5000⟩
def tasaRemuneracionViceprefectoBpsArt358 : PuntosBase := ⟨8000⟩
def topeDietasPresidenteParroquialBpsArt358 : PuntosBase := ⟨1000⟩

def remuneracionLegisladorValidaArt358 (nivel : NivelGADBloque4)
    (remuneracionLegislador remuneracionEjecutivo : CentavosUSD) : Bool :=
  let tope := match nivel with
    | .parroquialRural => topeRemuneracionVocalParroquialBpsArt358
    | _ => topeRemuneracionLegisladorBpsArt358
  decide (remuneracionLegislador.valor * 10000 ≤ remuneracionEjecutivo.valor * tope.valor)

def dietasExternasValidasArt358 (dietasMensuales remuneracionMensual : CentavosUSD)
    (presentoFactura : Bool) : Bool :=
  presentoFactura &&
  decide (dietasMensuales.valor * 10000 ≤ remuneracionMensual.valor * topeDietasExternasBpsArt358.valor)

def remuneracionViceprefectoValidaArt358 (remuneracionViceprefecto remuneracionPrefecto : CentavosUSD)
    (pisoServidorMasAlto : CentavosUSD) (percibeDietas : Bool) : Bool :=
  !percibeDietas &&
  decide (remuneracionViceprefecto.valor == aplicarPuntosBase remuneracionPrefecto.valor tasaRemuneracionViceprefectoBpsArt358) &&
  decide (remuneracionViceprefecto.valor ≥ pisoServidorMasAlto.valor)

def dietasPresidenteParroquialProvincialValidasArt358 (dietasMensuales remuneracionPrefecto : CentavosUSD) : Bool :=
  decide (dietasMensuales.valor * 10000 ≤ remuneracionPrefecto.valor * topeDietasPresidenteParroquialBpsArt358.valor)

-- Art. 359: Representación judicial conjunta (excepción parroquial) y retorno de carrera tras encargo
def representacionJudicialYRetornoCarreraArt359 (nivel : NivelGADBloque4)
    (conjuntaProcuradorYEjecutivo : Bool) (contratacionOConvenioParroquial : Bool)
    (restituyePuestoCarreraAnterior : Bool) : Bool :=
  let repOk := match nivel with
    | .parroquialRural => contratacionOConvenioParroquial
    | _ => conjuntaProcuradorYEjecutivo
  repOk && restituyePuestoCarreraAnterior

-- Art. 361-1: Aplicabilidad de Gestión para Resultados del Desarrollo
def sujetoGobiernoResultadosArt361_1 (ente : TipoEnteResultadosArt361_1) : Bool :=
  match ente with
  | .gobiernoAutonomoDescentralizado => true
  | .empresaPublicaGAD => true
  | .empresaMixtaGAD => true
  | .mancomunidad => true

-- Art. 363-1: Licencias de infraestructura de telecomunicaciones (término máximo 30 días y silencio positivo)
def terminoLicenciaTelecomDiasArt363_1 : Dias := ⟨30⟩

def silencioPositivoTelecomValidoArt363_1 (diasTranscurridos : Dias) (enZonaRiesgoNoMitigable : Bool)
    (enAreaProtegidaOPatrimonio : Bool) (contravieneAmbientalOPUGS : Bool) : Bool :=
  decide (diasTranscurridos.valor > terminoLicenciaTelecomDiasArt363_1.valor) &&
  !enZonaRiesgoNoMitigable && !enAreaProtegidaOPatrimonio && !contravieneAmbientalOPUGS

-- Art. 415: Clasificación de bienes de los GADs
def esDominioPublicoArt415 (tipo : TipoBienGADArt415) : Bool :=
  match tipo with
  | .dominioPrivado => false
  | .dominioPublicoUsoPublico => true
  | .dominioPublicoServicioPublico => true

-- Art. 416: Inalienabilidad, inembargabilidad e imprescriptibilidad de dominio público salvo aporte a EP/mixta
def enajenacionOAporteBienDominioPublicoValidoArt416 (esAporteEmpresaPublicaOMixta : Bool)
    (finPrestacionServicioPublico : Bool) (dentroCompetenciasGAD : Bool) : Bool :=
  esAporteEmpresaPublicaOMixta && finPrestacionServicioPublico && dentroCompetenciasGAD

-- Art. 417: Uso público directo/gratuito o exclusivo temporal con regalía; fuera de activo contable
def usoYRegistroBienUsoPublicoArt417 (esUsoGeneralGratuito : Bool) (esUsoExclusivoConRegalia : Bool)
    (figuraEnActivoContable : Bool) : Bool :=
  (esUsoGeneralGratuito || esUsoExclusivoConRegalia) && !figuraEnActivoContable

-- Art. 418: Bienes afectados al servicio público constan en activo del balance si son avaluables
def constaEnActivoServicioPublicoArt418 (esSusceptibleAvaluo : Bool) (figuraEnActivo : Bool) : Bool :=
  !esSusceptibleAvaluo || figuraEnActivo

-- Art. 420: Bienes mancomunados requieren al menos 2 GADs concurrentes
def minGADsMancomunidadArt420 : Nat := 2

def esBienMancomunadoValidoArt420 (cantidadGADs : Nat) (acuerdoComun : Bool) (conservacionComun : Bool) : Bool :=
  decide (cantidadGADs ≥ minGADsMancomunidadArt420) && acuerdoComun && conservacionComun

-- Art. 421: Bienes nacionales de uso público reputados municipales excepto recursos hídricos
def reglamentacionMunicipalBienNacionalArt421 (esRecursoHidrico : Bool) (usoLicito : Bool) : Bool :=
  !esRecursoHidrico && usoLicito

-- Art. 422: Conflicto de dominio sobre mostrencos: prevalece posesión del GAD
def prevalecePosesionGADMostrencoArt422 (gadTienePosesion : Bool) : Bool :=
  gadTienePosesion

-- Art. 423: Cambio de categoría de bienes con voto de 2/3 del órgano legislativo y prohibiciones absolutas
def cambioCategoriaBienValidoArt423 (votosAFavor totalMiembros : Nat)
    (origen destino : TipoBienGADArt415) (esQuebradaEsteroRioParqueCanchaReserva : Bool) : Bool :=
  let mayoriaCalificada := decide (votosAFavor * 3 ≥ totalMiembros * 2) && decide (totalMiembros > 0)
  let excepcionProhibida := match origen, destino with
    | .dominioPublicoUsoPublico, .dominioPrivado => esQuebradaEsteroRioParqueCanchaReserva
    | _, _ => false
  mayoriaCalificada && !excepcionProhibida

-- Art. 424: Cesión gratuita en urbanizaciones (min 15% áreas verdes/equip, min 50% solo verdes, max 35% total, <3000 m2 compensación)
def minCesionVerdeEquipBpsArt424 : PuntosBase := ⟨1500⟩
def minProporcionSoloVerdeBpsArt424 : PuntosBase := ⟨5000⟩
def maxCesionTotalConViasBpsArt424 : PuntosBase := ⟨3500⟩
def umbralSuperficieCompensacionM2Art424 : Nat := 3000

def cesionUrbanizacionValidaArt424 (areaUtilM2 areaVerdeYEquipM2 areaSoloVerdeM2 areaViasM2 : Nat)
    (esRuralHerenciaDonacionVentaNoUrbanizacion : Bool) : Bool :=
  if esRuralHerenciaDonacionVentaNoUrbanizacion then true
  else
    decide (areaUtilM2 > 0) &&
    decide (areaVerdeYEquipM2 * 10000 ≥ areaUtilM2 * minCesionVerdeEquipBpsArt424.valor) &&
    decide (areaSoloVerdeM2 * 10000 ≥ areaVerdeYEquipM2 * minProporcionSoloVerdeBpsArt424.valor) &&
    decide ((areaVerdeYEquipM2 + areaViasM2) * 10000 ≤ areaUtilM2 * maxCesionTotalConViasBpsArt424.valor)

def compensacionAreaVerdePermitidaArt424 (superficiePredioM2 : Nat) (enAreaConsolidadaInstPublica : Bool)
    (compensaAvaluo : Bool) : Bool :=
  (decide (superficiePredioM2 < umbralSuperficieCompensacionM2Art424) || enAreaConsolidadaInstPublica) &&
  compensaAvaluo

-- Art. 426: Actualización anual de catastros de bienes valorizados
def maxAniosActualizacionCatastroBienesArt426 : Anios := ⟨1⟩

def actualizacionCatastroBienesAnualArt426 (aniosDesdeUltimaActualizacion : Anios) : Bool :=
  decide (aniosDesdeUltimaActualizacion.valor ≤ maxAniosActualizacionCatastroBienesArt426.valor)

-- Art. 427: Sanción administrativa por uso indebido, destrucción o sustracción de bienes del GAD
def procedeSancionUsoIndebidoBienArt427 (usoIndebidoODestruccionOSustraccion : Bool) (porTercero : Bool) : Bool :=
  usoIndebidoODestruccionOSustraccion && porTercero

-- Art. 428: Prohibición de ocupar o cerrar espacio público en ejecución de sentencia de demarcación
def ejecucionSentenciaLinderosValidaArt428 (ocupaOCierraEspacioPublico : Bool) : Bool :=
  !ocupaOCierraEspacioPublico

-- Art. 432: Obras de regeneración en riberas y zonas de protección
def obraRiberaAutorizadaArt432 (esUsoPublico : Bool) (informeAmbientalFavorable : Bool)
    (conformePlanTerritorial : Bool) (estrechaCauceODaniaVecinos : Bool) : Bool :=
  esUsoPublico && informeAmbientalFavorable && conformePlanTerritorial && !estrechaCauceODaniaVecinos

-- Art. 433: Autorizaciones/contratos de uso público con condiciones y pago adelantado
def contratoUsoPublicoValidoArt433 (incluyeCondicionesTecnicasYAmbientales : Bool) (pagoPorAdelantado : Bool) : Bool :=
  incluyeCondicionesTecnicasYAmbientales && pagoPorAdelantado

-- Art. 434: Uso lucrativo excepcional de bienes de servicio público (≥ 50% utilidades líquidas)
def pisoTasaLucroServicioPublicoBpsArt434 : PuntosBase := ⟨5000⟩

def usoLucrativoServicioPublicoValidoArt434 (compromisoGarantizado : Bool)
    (tasaPactada utilidadesLiquidas : CentavosUSD) : Bool :=
  compromisoGarantizado &&
  decide (tasaPactada.valor * 10000 ≥ utilidadesLiquidas.valor * pisoTasaLucroServicioPublicoBpsArt434.valor)

-- Art. 434-1: Control de consumo y tráfico en espacios públicos sin criminalizar el consumo
def actuacionControlDrogasEspacioPublicoArt434_1 (flagranciaTraficoIlicito : Bool)
    (entregaInmediataPolicia : Bool) (criminalizaConsumo : Bool) : Bool :=
  !criminalizaConsumo && (!flagranciaTraficoIlicito || entregaInmediataPolicia)

-- Art. 434-2: Prevención de apología delictiva en perímetros educativos con excepciones protegidas
def prohibicionApologiaEntornoEscolarArt434_2 (enPerimetroEducativo : Bool) (promueveDelitoOReclutamientoNNA : Bool)
    (esFinCulturalArtisticoAcademicoOAutoridad : Bool) : Bool :=
  enPerimetroEducativo && promueveDelitoOReclutamientoNNA && !esFinCulturalArtisticoAcademicoOAutoridad

-- Art. 436: Enajenación de bienes privados: voto de 2/3, piso catastral y donación solo sector público
def enajenacionBienPrivadoValidaArt436 (votosAFavor totalMiembros : Nat)
    (precioPropuesto valorCatastralActualizado : CentavosUSD)
    (esDonacion destinatarioEsSectorPublico : Bool) : Bool :=
  let quorumOk := decide (votosAFavor * 3 ≥ totalMiembros * 2) && decide (totalMiembros > 0)
  let valorOk := decide (precioPropuesto.valor ≥ valorCatastralActualizado.valor)
  let donacionOk := !esDonacion || destinatarioEsSectorPublico
  quorumOk && valorOk && donacionOk

-- Art. 437: Causales taxativas de venta de bienes de dominio privado
def causalVentaBienPrivadoValidaArt437 (noReportaOMenorProvecho : Bool) (necesidadFuturaConcreta : Bool)
    (permiteAdquirirOtroMasConveniente : Bool) : Bool :=
  (noReportaOMenorProvecho && !necesidadFuturaConcreta) || permiteAdquirirOtroMasConveniente

-- Art. 438: Permuta con solemnidades de venta sin requisito de subasta
def permutaBienesGADValidaArt438 (votosAFavor totalMiembros : Nat)
    (valorRecibido valorCatastralActualizado : CentavosUSD) : Bool :=
  decide (votosAFavor * 3 ≥ totalMiembros * 2) &&
  decide (totalMiembros > 0) &&
  decide (valorRecibido.valor ≥ valorCatastralActualizado.valor)

-- Art. 440: Hipoteca solo para garantizar obligaciones propias del GAD conforme COOTAD
def hipotecaBienPrivadoValidaArt440 (obligacionPropiaGAD : Bool) (contraidaConformeCOOTAD : Bool) : Bool :=
  obligacionPropiaGAD && contraidaConformeCOOTAD

-- Art. 441: Exclusión de indemnización al comodatario por mala condición del bien
def indemnizacionMalaCondicionComodatoArt441 (_malaCondicionBien : Bool) : Bool :=
  false

-- Art. 442: Requisitos previos para venta de bienes muebles
def ventaBienMuebleValidaArt442 (certificaInutilidadONoNecesidad : Bool) (cumpleRequisitosLegales : Bool) : Bool :=
  certificaInutilidadONoNecesidad && cumpleRequisitosLegales

-- Art. 443: Modalidad de venta de muebles según umbral de cotización LOSNCP
def modalidadVentaBienMuebleArt443 (precioBase baseCotizacionLOSNCP : CentavosUSD)
    (usaPortalComprasPublicas : Bool) (remateAlMartilloConInspectorYFinanciero : Bool) : Bool :=
  if decide (precioBase.valor ≥ baseCotizacionLOSNCP.valor) then usaPortalComprasPublicas
  else remateAlMartilloConInspectorYFinanciero

-- Art. 444: Venta directa sin subasta de bienes adquiridos/producidos para venta al público
def ventaArticulosPublicoSinSubastaArt444 (producidoOAdquiridoParaVentaPublico : Bool)
    (incluyeImpuestosEnPrecio : Bool) (criteriosTecnicosEconomicos : Bool) : Bool :=
  producidoOAdquiridoParaVentaPublico && incluyeImpuestosEnPrecio && criteriosTecnicosEconomicos

-- Art. 445: Venta directa de inmuebles municipales (5 años ocupación posesionarios, 4to consanguinidad, 2do afinidad)
def minAniosPosesionVentaDirectaArt445 : Anios := ⟨5⟩
def maxGradoConsanguinidadProhibidoArt445 : Nat := 4
def maxGradoAfinidadProhibidoArt445 : Nat := 2

def ventaDirectaInmuebleValidaArt445 (esArrendatarioCumplido : Bool) (esPosesionarioBuenaFe : Bool)
    (aniosOcupacion : Anios) (informesCompletos : Bool) (enZonaProhibidaORiesgo : Bool)
    (esAutoridadOServidorGAD : Bool) (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  let beneficiarioOk := esArrendatarioCumplido ||
    (esPosesionarioBuenaFe && decide (aniosOcupacion.valor ≥ minAniosPosesionVentaDirectaArt445.valor))
  let conflictoPariente :=
    (decide (gradoConsanguinidad ≥ 1) && decide (gradoConsanguinidad ≤ maxGradoConsanguinidadProhibidoArt445)) ||
    (decide (gradoAfinidad ≥ 1) && decide (gradoAfinidad ≤ maxGradoAfinidadProhibidoArt445))
  beneficiarioOk && informesCompletos && !enZonaProhibidaORiesgo && !esAutoridadOServidorGAD && !conflictoPariente

-- Art. 456: Exención tributaria desde la notificación de la declaratoria de expropiación
def exencionTributariaExpropiacionArt456 (notificadaDeclaratoria : Bool) : Bool :=
  notificadaDeclaratoria

-- Art. 458: Auxilio obligatorio de fuerza pública para evitar invasiones
def auxilioFuerzaPublicaInvasionesArt458 (riesgoInvasionOAsentamientoIlegal : Bool) : Bool :=
  riesgoInvasionOAsentamientoIlegal

-- Art. 460: Formalidad de contratos sobre bienes y reversión de comodato tras 3 años sin uso
def plazoReversionComodatoAniosArt460 : Anios := ⟨3⟩

def formaContratoBienGADValidaArt460 (tipo : TipoContratoBienGADArt460) (otorgadoPorEscrituraPublica : Bool) : Bool :=
  match tipo with
  | .inmuebleEscrituraPublica => otorgadoPorEscrituraPublica
  | .arrendamientoLocalMenorCotizacion => true
  | .muebleOProrrogaContratoPrivado => true

def reversionComodatoPorDesusoArt460 (aniosSinUsoAutorizado : Anios) : Bool :=
  decide (aniosSinUsoAutorizado.valor ≥ plazoReversionComodatoAniosArt460.valor)

-- Art. 462: Prohibición de contratar sobre bienes del GAD a autoridades y servidores
def prohibicionContratoServidorBienGADArt462 (esAutoridadOServidor : Bool) (esExpropiacionLegal : Bool)
    (esCooperativaViviendaLegal : Bool) : Bool :=
  esAutoridadOServidor && !esExpropiacionLegal && !esCooperativaViviendaLegal

-- Art. 463: No cabe acción rescisoria por lesión enorme contra GADs
def procedeLesionEnormeContraGADArt463 (_diferenciaPrecio : CentavosUSD) : Bool :=
  false

-- Art. 466-1: Soterramiento obligatorio salvo imposibilidad autorizada y cumplimiento de permisos GAD
def soterramientoRedesValidoArt466_1 (esSubterraneoOAdosado : Bool) (autorizadoPorImposibilidad : Bool)
    (cumplePermisosGAD : Bool) : Bool :=
  (esSubterraneoOAdosado || autorizadoPorImposibilidad) && cumplePermisosGAD

-- Art. 470: Fraccionamiento urbano requiere infraestructura básica y vías
def fraccionamientoUrbanoValidoArt470 (dotaInfraestructuraYVias : Bool) (cuentaConAutorizacion : Bool) : Bool :=
  dotaInfraestructuraYVias && cuentaConAutorizacion

-- Art. 471: Fraccionamiento agrícola prohíbe fraccionar bosques, humedales y áreas sensibles
def fraccionamientoAgricolaValidoArt471 (enAreaBosqueHumedalOSensible : Bool) (conformePOTYLeyAgraria : Bool) : Bool :=
  !enAreaBosqueHumedalOSensible && conformePOTYLeyAgraria

-- Art. 472: Escritura de fraccionamiento urbano requiere autorización del ejecutivo y superficie mínima POT
def escrituraFraccionamientoUrbanoValidaArt472 (superficieLote superficieMinimaPOT : Nat)
    (autorizacionEjecutivoGAD : Bool) : Bool :=
  autorizacionEjecutivoGAD && decide (superficieLote ≥ superficieMinimaPOT)

-- Art. 473: Partición judicial (citación + informe favorable concejo) o extrajudicial (autorización municipal)
def particionInmuebleValidaArt473 (esJudicial : Bool) (citadaMunicipalidad : Bool)
    (informeFavorableConcejo : Bool) (autorizacionExtrajudicial : Bool) : Bool :=
  if esJudicial then citadaMunicipalidad && informeFavorableConcejo
  else autorizacionExtrajudicial

-- Art. 474: Reestructuración de lotes (compensación automática; si menor a mínimo, cesión proporcional)
def reestructuracionLotesValidaArt474 (superficieAntigua superficieMinima : Nat) (compensaHastaLimite : Bool)
    (cedeProporcionalValorComercial : Bool) : Bool :=
  if decide (superficieAntigua < superficieMinima) then cedeProporcionalValorComercial
  else compensaHastaLimite

-- Art. 475: Suspensión de autorizaciones de fraccionamiento y edificación hasta por 1 año
def maxSuspensionAutorizacionesAniosArt475 : Anios := ⟨1⟩

def suspensionAutorizacionesPOTValidaArt475 (plazoSuspension : Anios) (acuerdoConcejoParaPOT : Bool) : Bool :=
  acuerdoConcejoParaPOT && decide (plazoSuspension.valor ≤ maxSuspensionAutorizacionesAniosArt475.valor)

-- Art. 479: Protocolización e inscripción de urbanización en 60 días; ejecución municipal con recargo del 20%
def terminoProtocolizacionUrbanizacionDiasArt479 : Dias := ⟨60⟩
def recargoProtocolizacionMunicipalBpsArt479 : PuntosBase := ⟨2000⟩

def protocolizacionUrbanizacionYRecargoArt479 (diasTranscurridos : Dias) (protocolizadoPorBeneficiario : Bool)
    (costoMunicipal : CentavosUSD) : (Bool × CentavosUSD) :=
  if protocolizadoPorBeneficiario && decide (diasTranscurridos.valor ≤ terminoProtocolizacionUrbanizacionDiasArt479.valor)
  then (true, ⟨0⟩)
  else if decide (diasTranscurridos.valor > terminoProtocolizacionUrbanizacionDiasArt479.valor)
  then (false, ⟨costoMunicipal.valor + aplicarPuntosBase costoMunicipal.valor recargoProtocolizacionMunicipalBpsArt479⟩)
  else (true, ⟨0⟩)

-- Art. 480: Irrevocabilidad de autorizaciones con obras iniciadas salvo emergencia o consentimiento
def revocatoriaAutorizacionObraIniciadaValidaArt480 (obrasIniciadas : Bool)
    (consentimientoPromotor : Bool) (emergenciaDeclarada : Bool) : Bool :=
  !obrasIniciadas || consentimientoPromotor || emergenciaDeclarada

-- Art. 481-1: Regularización de excedentes y diferencias
def regularizacionExcedenteDiferenciaArt481_1 (esExcedente : Bool) (superficieDiferencia errorTecnicoAceptable : Nat)
    (titularidadEnDisputa : Bool) (resolucionEjecutivo : Bool) : Bool :=
  if titularidadEnDisputa then false
  else if !esExcedente then true
  else if decide (superficieDiferencia ≤ errorTecnicoAceptable) then true
  else resolucionEjecutivo

-- Art. 482: Adjudicación forzosa de faja sin oferentes con plazo hasta 5 años
def maxPlazoPagoFajaAniosArt482 : Anios := ⟨5⟩

def adjudicacionFajaSinOferentesArt482 (numColindantes : Nat) (plazoOtorgado : Anios)
    (adjudicacionDirectaSiUnico : Bool) : Bool :=
  let plazoOk := decide (plazoOtorgado.valor ≤ maxPlazoPagoFajaAniosArt482.valor)
  if numColindantes == 1 then adjudicacionDirectaSiUnico && plazoOk
  else decide (numColindantes > 1) && plazoOk

-- Art. 483: Modalidades de integración o unificación de lotes
def modalidadIntegracionLotesArt483 (mod : ModalidadIntegracionLotesArt483) : Bool :=
  match mod with
  | .deOficioResolucionLegislativa => true
  | .voluntariaSolicitudCatastral => true

-- Art. 484: Obligatoriedad de la integración parcelaria de oficio
def obligatoriedadIntegracionOficioArt484 (acordadaDeOficio : Bool) : Bool :=
  acordadaDeOficio

-- Art. 485: Sometimiento a propiedad horizontal si lote unificado tiene varios titulares
def regimenPropiedadHorizontalUnificadoArt485 (cantidadTitulares : Nat) : Bool :=
  decide (cantidadTitulares > 1)

-- Art. 486: Partición administrativa (3d observaciones, 10 años prescripción nulidad por falsedad, multa 100%)
def terminoObservacionesParticionDiasArt486 : Dias := ⟨3⟩
def prescripcionNulidadParticionAniosArt486 : Anios := ⟨10⟩

def observacionParticionEnTerminoArt486 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoObservacionesParticionDiasArt486.valor)

def accionNulidadParticionEnPlazoArt486 (existeAdulteracionOFalsedad : Bool) (aniosDesdeInscripcion : Anios) : Bool :=
  existeAdulteracionOFalsedad &&
  decide (aniosDesdeInscripcion.valor ≤ prescripcionNulidadParticionAniosArt486.valor)

def multaOrganizacionIncumplidoraArt486 (incumplioOrdenanza : Bool) (avaluoPredio : CentavosUSD) : CentavosUSD :=
  if incumplioOrdenanza then avaluoPredio else ⟨0⟩

-- Art. 488: Servidumbres reales con ocupación gratuita ≤ 10% del predio
def maxOcupacionGratuitaServidumbreBpsArt488 : PuntosBase := ⟨1000⟩

def servidumbreRealGratuitaPermitidaArt488 (superficieOcupada superficieTotal : Nat)
    (indispensableServicioPublico : Bool) (afectaConstruccionesSinIndemnizar : Bool) : Bool :=
  indispensableServicioPublico &&
  !afectaConstruccionesSinIndemnizar &&
  decide (superficieTotal > 0) &&
  decide (superficieOcupada * 10000 ≤ superficieTotal * maxOcupacionGratuitaServidumbreBpsArt488.valor)

-- Art. 490: Prohibición de impuestos particulares a costa de residentes/hechos de otros cantones
def impuestoParticularValidoArt490 (esNuevoDespuesCOOTAD : Bool) (gravaHechosOtrosCantones : Bool) : Bool :=
  !esNuevoDespuesCOOTAD || !gravaHechosOtrosCantones

-- Art. 491: Catálogo de impuestos municipales y metropolitanos
def esImpuestoCatalogoArt491 (imp : TipoImpuestoMunicipalArt491) : Bool :=
  match imp with
  | .propiedadUrbana => true
  | .propiedadRural => true
  | .alcabalas => true
  | .vehiculos => true
  | .matriculasYPatentes => true
  | .espectaculosPublicos => true
  | .utilidadesYPlusvaliaUrbana => true
  | .juego => true
  | .unoPuntoCincoPorMilActivosTotales => true

-- Art. 493: Responsabilidad personal y pecuniaria del funcionario recaudador
def responsabilidadRecaudadorTributosArt493 (accionUOmisionDeberCobro : Bool) : Bool :=
  accionUOmisionDeberCobro

-- Art. 495: Valor de la propiedad (suelo + edificaciones reposición depreciada)
def valorPropiedadArt495 (valorSuelo valorEdificacionReposicionDepreciada : CentavosUSD) : CentavosUSD :=
  ⟨valorSuelo.valor + valorEdificacionReposicionDepreciada.valor⟩

-- Art. 496: Actualización general bienal de catastros (cada 2 años)
def periodoCatastralBienalAniosArt496 : Anios := ⟨2⟩

def actualizacionCatastralBienalEnPlazoArt496 (aniosDesdeUltima : Anios) : Bool :=
  decide (aniosDesdeUltima.valor ≤ periodoCatastralBienalAniosArt496.valor)

-- Art. 498: Estímulos tributarios (hasta 50%, hasta 10 años, restitución 100%, Amazonía/frontera > 30%)
def maxEstimuloTributarioBpsArt498 : PuntosBase := ⟨5000⟩
def maxPlazoEstimuloAniosArt498 : Anios := ⟨10⟩
def minIncrementoCapitalAmazoniaFronteraBpsArt498 : PuntosBase := ⟨3000⟩

def estimuloTributarioValidoArt498 (porcentajeEstimulo : PuntosBase) (plazo : Anios)
    (evaluacionCostoBeneficioFavorable : Bool) (enAmazoniaOFrontera : Bool)
    (mantieneActividad : Bool) (incrementoCapitalBps : PuntosBase) : Bool :=
  evaluacionCostoBeneficioFavorable &&
  decide (porcentajeEstimulo.valor ≤ maxEstimuloTributarioBpsArt498.valor) &&
  decide (plazo.valor ≤ maxPlazoEstimuloAniosArt498.valor) &&
  (!enAmazoniaOFrontera || mantieneActividad ||
    decide (incrementoCapitalBps.valor > minIncrementoCapitalAmazoniaFronteraBpsArt498.valor))

def restitucionPorIncumplimientoEstimuloArt498 (incumplioMetas : Bool) (valorExonerado : CentavosUSD) : CentavosUSD :=
  if incumplioMetas then valorExonerado else ⟨0⟩

-- Art. 499: Garantía hipotecaria en sistema financiero por valor real ≥ catastral
def garantiaHipotecariaValidaArt499 (valorGarantia valorCatastral : CentavosUSD) : Bool :=
  decide (valorGarantia.valor ≥ valorCatastral.valor)

-- Art. 501: Predio cortado por línea urbano-rural pertenece al sector donde quede > 50% del valor
def umbralMayorValorUrbanoBpsArt501 : PuntosBase := ⟨5000⟩

def sectorTributarioPredioCortadoArt501 (valorEnSectorUrbano valorTotalPropiedad : CentavosUSD) : Bool :=
  decide (valorTotalPropiedad.valor > 0) &&
  decide (valorEnSectorUrbano.valor * 10000 > valorTotalPropiedad.valor * umbralMayorValorUrbanoBpsArt501.valor)

-- Art. 503: Deducciones hipotecarias en predial urbano (30 nov, renov. 3 años, rebaja 20%–40% tope 50% valor comercial)
def mesLimiteSolicitudHipotecariaArt503 : Nat := 11
def diaLimiteSolicitudHipotecariaArt503 : Nat := 30
def renovacionCertificadoHipotecarioAniosArt503 : Anios := ⟨3⟩
def minRebajaHipotecaBpsArt503 : PuntosBase := ⟨2000⟩
def maxRebajaHipotecaBpsArt503 : PuntosBase := ⟨4000⟩
def topeComercialHipotecaBpsArt503 : PuntosBase := ⟨5000⟩

def solicitudDeduccionHipotecariaPlazoArt503 (mes dia : Nat) (aniosDesdeCertificado : Anios) : Bool :=
  let enPlazoAnual := decide (mes < mesLimiteSolicitudHipotecariaArt503) ||
    (mes == mesLimiteSolicitudHipotecariaArt503 && decide (dia ≤ diaLimiteSolicitudHipotecariaArt503))
  enPlazoAnual && decide (aniosDesdeCertificado.valor ≤ renovacionCertificadoHipotecarioAniosArt503.valor)

def rebajaDeudaHipotecariaUrbanaArt503 (saldoCapital valorComercial : CentavosUSD)
    (porcentajeRebaja : PuntosBase) : CentavosUSD :=
  let pct := min maxRebajaHipotecaBpsArt503.valor (max minRebajaHipotecaBpsArt503.valor porcentajeRebaja.valor)
  let rebajaBruta := aplicarPuntosBase saldoCapital.valor ⟨pct⟩
  let topeComercial := aplicarPuntosBase valorComercial.valor topeComercialHipotecaBpsArt503
  ⟨min rebajaBruta topeComercial⟩

-- Art. 504: Tarifa del impuesto predial urbano (0,25‰ a 5‰)
def tarifaMinPredialUrbanoArt504 : PorCienMil := ⟨25⟩
def tarifaMaxPredialUrbanoArt504 : PorCienMil := ⟨500⟩

def tarifaPredialUrbanaValidaArt504 (tasa : PorCienMil) : Bool :=
  decide (tasa.valor ≥ tarifaMinPredialUrbanoArt504.valor) &&
  decide (tasa.valor ≤ tarifaMaxPredialUrbanoArt504.valor)

-- Art. 505: Acumulación de varios predios urbanos del mismo propietario tras deducciones
def valorImponibleAcumuladoUrbanoArt505 (valoresNetosPredios : List CentavosUSD) : CentavosUSD :=
  ⟨valoresNetosPredios.foldl (fun acc v => acc + v.valor) 0⟩

-- Art. 506: Prorrateo de impuesto y deducción hipotecaria entre condóminos
def prorrateoCondominoUrbanoArt506 (montoTotal cuotaCondomino valorTotalPredio : CentavosUSD) : CentavosUSD :=
  if valorTotalPredio.valor == 0 then ⟨0⟩
  else ⟨(montoTotal.valor * cuotaCondomino.valor) / valorTotalPredio.valor⟩

-- Art. 507: Recargo anual 2‰ a solares no edificados (exenciones 5 años siniestro, 2 años traspaso, 5/10 años préstamo/migrante, < 25 SBU)
def recargoNoEdificadoUrbanoArt507 : PorCienMil := ⟨200⟩
def exencionSiniestroAniosArt507 : Anios := ⟨5⟩
def exencionTraspasoAniosArt507 : Anios := ⟨2⟩
def exencionPrestamoViviendaAniosArt507 : Anios := ⟨5⟩
def exencionMigranteAniosArt507 : Anios := ⟨10⟩
def umbralExencionRecargoSBUArt507 : SBU := ⟨25⟩

def recargoSolarNoEdificadoUrbanoArt507 (enZonaUrbanizada : Bool) (esJardinRetiroOEstacionamientoAutorizado : Bool)
    (esExplotacionAgropecuariaNoHabitada : Bool) (aniosDesdeSiniestro : Anios) (huboSiniestro : Bool)
    (aniosDesdeTraspaso : Anios) (huboTraspaso : Bool) (tramitaPrestamoUnicoInmueble : Bool)
    (esMigranteExterior : Bool) (valorPropiedad valorUnSBU : CentavosUSD) : CentavosUSD :=
  let exentoSiniestro := huboSiniestro && decide (aniosDesdeSiniestro.valor ≤ exencionSiniestroAniosArt507.valor)
  let plazoTraspaso := if esMigranteExterior then exencionMigranteAniosArt507.valor
    else if tramitaPrestamoUnicoInmueble then exencionPrestamoViviendaAniosArt507.valor
    else exencionTraspasoAniosArt507.valor
  let exentoTraspaso := huboTraspaso && decide (aniosDesdeTraspaso.valor < plazoTraspaso)
  let exentoMinimo := decide (valorPropiedad.valor < umbralExencionRecargoSBUArt507.cantidad * valorUnSBU.valor)
  if !enZonaUrbanizada || esJardinRetiroOEstacionamientoAutorizado || esExplotacionAgropecuariaNoHabitada ||
     exentoSiniestro || exentoTraspaso || exentoMinimo
  then ⟨0⟩
  else ⟨(valorPropiedad.valor * recargoNoEdificadoUrbanoArt507.valor) / 100000⟩

-- Art. 508: Impuesto adicional en zonas de promoción inmediata (1‰ solar no edificado, 2‰ obsoleto tras 1 año)
def tasaAdicionalNoEdificadoArt508 : PorCienMil := ⟨100⟩
def tasaAdicionalObsoletoArt508 : PorCienMil := ⟨200⟩
def esperaPromocionInmediataAniosArt508 : Anios := ⟨1⟩

def impuestoAdicionalPromocionInmediataArt508 (esConstruccionObsoleta : Bool)
    (aniosTranscurridos : Anios) (avaluoImponible : CentavosUSD) : CentavosUSD :=
  if decide (aniosTranscurridos.valor < esperaPromocionInmediataAniosArt508.valor) then ⟨0⟩
  else
    let tasa := if esConstruccionObsoleta then tasaAdicionalObsoletoArt508 else tasaAdicionalNoEdificadoArt508
    ⟨(avaluoImponible.valor * tasa.valor) / 100000⟩

-- Art. 509: Exenciones permanentes del predial urbano (≤ 25 SBU urbano-marginal, sector público, beneficencia, etc.)
def topeAvaluoUrbanoMarginalSBUArt509 : SBU := ⟨25⟩

def exentoPredialUrbanoArt509 (esUnifamiliarUrbanoMarginal : Bool) (avaluo valorUnSBU : CentavosUSD)
    (esSectorPublicoOExtranjeroOficial : Bool) (esBeneficenciaTotal : Bool)
    (enJuicioExpropiacionCitadoNoEjecutoriado : Bool) : Bool :=
  (esUnifamiliarUrbanoMarginal && decide (avaluo.valor ≤ topeAvaluoUrbanoMarginalSBUArt509.cantidad * valorUnSBU.valor)) ||
  esSectorPublicoOExtranjeroOficial || esBeneficenciaTotal || enJuicioExpropiacionCitadoNoEjecutoriado

-- Art. 510: Exenciones temporales (5 años patrimonio familiar ≤ $48.000 / IESS / popular-hotel; 2 años otras; reparación > 1 año y > 50%)
def plazoExencionPrincipalAniosArt510 : Anios := ⟨5⟩
def plazoExencionSecundariaAniosArt510 : Anios := ⟨2⟩
def topePatrimonioFamiliarUSDArt510 : DolaresUSD := ⟨48000⟩
def minAniosReparacionExentaArt510 : Anios := ⟨1⟩
def minPorcentajeReparacionBpsArt510 : PuntosBase := ⟨5000⟩

def aniosExencionConstruccionArt510 (destino : DestinoConstruccionArt510) (avaluoDolares : DolaresUSD) : Anios :=
  match destino with
  | .patrimonioFamiliar =>
      if decide (avaluoDolares.valor ≤ topePatrimonioFamiliarUSDArt510.valor)
      then plazoExencionPrincipalAniosArt510 else ⟨0⟩
  | .prestamoSocialIessBevMutCoop => plazoExencionPrincipalAniosArt510
  | .viviendaPopularOHotel => plazoExencionPrincipalAniosArt510
  | .otraViviendaOIndustrial => plazoExencionSecundariaAniosArt510

def exentoPorReparacionMayorArt510 (duracionReparacion : Anios) (porcentajeInmuebleBps : PuntosBase) : Bool :=
  decide (duracionReparacion.valor > minAniosReparacionExentaArt510.valor) &&
  decide (porcentajeInmuebleBps.valor > minPorcentajeReparacionBpsArt510.valor)

-- Art. 511: Corte anual catastral al 31 de diciembre para cobro desde 1 de enero siguiente
def mesCorteCatastroArt511 : Nat := 12
def diaCorteCatastroArt511 : Nat := 31

def fechaCorteCatastroAnualArt511 (mes dia : Nat) : Bool :=
  mes == mesCorteCatastroArt511 && dia == diaCorteCatastroArt511

-- Art. 512: Descuentos semestrales enero–junio (quincena 1 y 2) y recargo del 10% desde julio
def recargoSegundoSemestreBpsArt512 : PuntosBase := ⟨1000⟩

def descuentoBpsPredialUrbanoArt512 (mes quincena : Nat) : PuntosBase :=
  if mes == 1 then (if quincena == 1 then ⟨1000⟩ else ⟨900⟩)
  else if mes == 2 then (if quincena == 1 then ⟨800⟩ else ⟨700⟩)
  else if mes == 3 then (if quincena == 1 then ⟨600⟩ else ⟨500⟩)
  else if mes == 4 then (if quincena == 1 then ⟨400⟩ else ⟨300⟩)
  else if mes == 5 then (if quincena == 1 then ⟨300⟩ else ⟨200⟩)
  else if mes == 6 then (if quincena == 1 then ⟨200⟩ else ⟨100⟩)
  else ⟨0⟩

def recargoMoraPredialUrbanoArt512 (mes : Nat) (impuesto : CentavosUSD) : CentavosUSD :=
  if decide (mes ≥ 7) && decide (mes ≤ 12) then
    ⟨aplicarPuntosBase impuesto.valor recargoSegundoSemestreBpsArt512⟩
  else ⟨0⟩

-- Art. 516: Deducción rural por inversión en servicios básicos, accesos, áreas verdes y conservación
def baseNetaPredialRuralArt516 (valorInmuebleRural gastosServiciosYConservacion : CentavosUSD) : CentavosUSD :=
  ⟨valorInmuebleRural.valor - gastosServiciosYConservacion.valor⟩

-- Art. 517: Tarifa del impuesto predial rural (0,25‰ a 3‰)
def tarifaMinPredialRuralArt517 : PorCienMil := ⟨25⟩
def tarifaMaxPredialRuralArt517 : PorCienMil := ⟨300⟩

def tarifaPredialRuralValidaArt517 (tasa : PorCienMil) : Bool :=
  decide (tasa.valor ≥ tarifaMinPredialRuralArt517.valor) &&
  decide (tasa.valor ≤ tarifaMaxPredialRuralArt517.valor)

-- Art. 518: Acumulación de valores de predios rurales en un mismo cantón
def valorImponibleAcumuladoRuralArt518 (valoresPrediosRurales : List CentavosUSD) (deducciones : CentavosUSD) : CentavosUSD :=
  let total := valoresPrediosRurales.foldl (fun acc v => acc + v.valor) 0
  ⟨total - deducciones.valor⟩

-- Art. 519: Prorrateo entre copropietarios rurales con efecto al año inmediato siguiente
def prorrateoCondominoRuralArt519 (impuestoTotal avaluoParte avaluoTotal : CentavosUSD)
    (enmiendaAnioSiguiente : Bool) : CentavosUSD :=
  if !enmiendaAnioSiguiente || avaluoTotal.valor == 0 then ⟨0⟩
  else ⟨(impuestoTotal.valor * avaluoParte.valor) / avaluoTotal.valor⟩

-- Art. 520: Exenciones predial rural (≤ 15 SBU y supuestos especiales) y exclusión de mejoras sociales/conservación
def topeExencionRuralSBUArt520 : SBU := ⟨15⟩

def exentoPredialRuralArt520 (valorPropiedad valorUnSBU : CentavosUSD)
    (esPublicoTierraComunitariaBosquePrimarioAgroecologico : Bool) : Bool :=
  esPublicoTierraComunitariaBosquePrimarioAgroecologico ||
  decide (valorPropiedad.valor ≤ topeExencionRuralSBUArt520.cantidad * valorUnSBU.valor)

def baseExcluyendoMejorasRuralesArt520 (valorTotal valorViviendasYEquiposTrabajadores
    valorObrasConservacionTierra : CentavosUSD) : CentavosUSD :=
  ⟨valorTotal.valor - (valorViviendasYEquiposTrabajadores.valor + valorObrasConservacionTierra.valor)⟩

-- Art. 521: Deducciones rurales (deuda > 3 años tope 50%, pérdida por desastre > 20% dentro de 1 año)
def minPlazoDeudaRuralAniosArt521 : Anios := ⟨3⟩
def topeDeduccionDeudaRuralBpsArt521 : PuntosBase := ⟨5000⟩
def umbralPerdidaCalamidadRuralBpsArt521 : PuntosBase := ⟨2000⟩
def plazoReclamoCalamidadRuralAniosArt521 : Anios := ⟨1⟩

def deduccionDeudaRuralArt521 (deudaHipotecariaOPrendaria valorPropiedad : CentavosUSD)
    (plazoDeuda : Anios) : CentavosUSD :=
  if decide (plazoDeuda.valor > minPlazoDeudaRuralAniosArt521.valor) then
    ⟨min deudaHipotecariaOPrendaria.valor (aplicarPuntosBase valorPropiedad.valor topeDeduccionDeudaRuralBpsArt521)⟩
  else ⟨0⟩

def aplicaRebajaCalamidadRuralArt521 (porcentajePerdidaBps : PuntosBase) (aniosDesdeSiniestro : Anios) : Bool :=
  decide (porcentajePerdidaBps.valor > umbralPerdidaCalamidadRuralBpsArt521.valor) &&
  decide (aniosDesdeSiniestro.valor ≤ plazoReclamoCalamidadRuralAniosArt521.valor)

-- Art. 522: Actualización catastral rural bienal (cada 2 años)
def periodoCatastralRuralAniosArt522 : Anios := ⟨2⟩

def actualizacionCatastralRuralBienalArt522 (aniosDesdeUltima : Anios) : Bool :=
  decide (aniosDesdeUltima.valor ≤ periodoCatastralRuralAniosArt522.valor)

-- Art. 523: Pago en 2 dividendos (1 mar y 1 sep) con 10% descuento si paga hasta 15 días antes
def diasAnticipacionDescuentoRuralArt523 : Dias := ⟨15⟩
def descuentoProntoPagoRuralBpsArt523 : PuntosBase := ⟨1000⟩

def descuentoDividendoRuralArt523 (numDividendo : Nat) (diasAnticipacionAlVencimiento : Dias)
    (valorDividendo : CentavosUSD) : CentavosUSD :=
  if (numDividendo == 1 || numDividendo == 2) &&
     decide (diasAnticipacionAlVencimiento.valor ≥ diasAnticipacionDescuentoRuralArt523.valor)
  then ⟨aplicarPuntosBase valorDividendo.valor descuentoProntoPagoRuralBpsArt523⟩
  else ⟨0⟩

-- Art. 524: Responsabilidad solidaria del registrador en adjudicaciones rurales sin certificados
def responsabilidadSolidariaRegistradorRuralArt524 (inscribioSinCertificadoPagoOLiberacion : Bool) : Bool :=
  inscribioSinCertificadoPagoOLiberacion

-- Art. 525: Multas del jefe de dirección financiera (25%–125% SBU y 12,5%–250% SBU)
def multaMinValuadorRegistradorBpsArt525 : PuntosBase := ⟨2500⟩
def multaMaxValuadorRegistradorBpsArt525 : PuntosBase := ⟨12500⟩
def multaMinOmisionInformeBpsArt525 : PuntosBase := ⟨1250⟩
def multaMaxOmisionInformeBpsArt525 : PuntosBase := ⟨25000⟩

def multaValuadorORegistradorValidaArt525 (porcentajeSBU : PuntosBase) : Bool :=
  decide (porcentajeSBU.valor ≥ multaMinValuadorRegistradorBpsArt525.valor) &&
  decide (porcentajeSBU.valor ≤ multaMaxValuadorRegistradorBpsArt525.valor)

def multaOmisionInformeCatastralValidaArt525 (porcentajeSBU : PuntosBase) : Bool :=
  decide (porcentajeSBU.valor ≥ multaMinOmisionInformeBpsArt525.valor) &&
  decide (porcentajeSBU.valor ≤ multaMaxOmisionInformeBpsArt525.valor)

-- Art. 526: Remisión mensual dentro de primeros 10 días y exigencia de títulos cancelados
def plazoRemisionMensualCatastroDiasArt526 : Dias := ⟨10⟩

def remisionMensualRegistroEnPlazoArt526 (diaMes : Dias) (porMedioElectronico : Bool) : Bool :=
  porMedioElectronico &&
  decide (diaMes.valor ≥ 1) &&
  decide (diaMes.valor ≤ plazoRemisionMensualCatastroDiasArt526.valor)

def autorizacionEscrituraPredialValidaArt526 (presentaTitulosAnioAnteriorOCertificadoNoMora : Bool)
    (autorizacionGADSiRequiere : Bool) : Bool :=
  presentaTitulosAnioAnteriorOCertificadoNoMora && autorizacionGADSiRequiere

-- Art. 526-1: Actualización de avalúos (70%–100%), entrega en 5 días hábiles, aviso en 3 días
def minAvaluoActualizadoBpsArt526_1 : PuntosBase := ⟨7000⟩
def maxAvaluoActualizadoBpsArt526_1 : PuntosBase := ⟨10000⟩
def plazoEntregaCertificadoDiasArt526_1 : Dias := ⟨5⟩
def plazoNotificacionSotCgeDiasArt526_1 : Dias := ⟨3⟩

def actualizacionAvaluoHipotecaVentaValidaArt526_1 (valorComercialOVenta avaluoCatastralActual
    nuevoAvaluo : CentavosUSD) : Bool :=
  if decide (valorComercialOVenta.valor ≤ avaluoCatastralActual.valor) then true
  else
    decide (nuevoAvaluo.valor * 10000 ≥ valorComercialOVenta.valor * minAvaluoActualizadoBpsArt526_1.valor) &&
    decide (nuevoAvaluo.valor * 10000 ≤ valorComercialOVenta.valor * maxAvaluoActualizadoBpsArt526_1.valor)

def inscripcionPorVencimientoCertificadoArt526_1 (diasEsperaCertificado diasNotificacionSotCge : Dias) : Bool :=
  decide (diasEsperaCertificado.valor > plazoEntregaCertificadoDiasArt526_1.valor) &&
  decide (diasNotificacionSotCge.valor ≤ plazoNotificacionSotCgeDiasArt526_1.valor)

-- Art. 527: Objeto del impuesto de alcabala
def esActoObjetoAlcabalaArt527 (acto : TipoActoAlcabalaArt527) : Bool :=
  match acto with
  | .otroActoNoTraslaticio => false
  | _ => true

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % de las 118 unidades del Bloque04
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-339", categoria := .regla_determinista, resumen := "Unidad financiera obligatoria en GAD regional, provincial y municipal; tesorero CPA en parroquial rural.", funcionesAsociadas := ["unidadFinancieraValidaArt339"] }
  , { unidadId := "art-340", categoria := .regla_determinista, resumen := "Atribuciones de máxima autoridad financiera; baja de incobrables y mediación previa con autorización del ejecutivo y caución CGE.", funcionesAsociadas := ["autorizacionBajaOMediacionFinancieraArt340"] }
  , { unidadId := "art-341", categoria := .regla_determinista, resumen := "Pre intervención y control interno de la máxima autoridad financiera sobre órdenes de pago, contabilidad y caja.", funcionesAsociadas := ["controlInternoFinancieroValidoArt341"] }
  , { unidadId := "art-342", categoria := .regla_determinista, resumen := "Recaudación directa o delegada sin ceder titularidad de sujeto activo y separación de caja y contabilidad.", funcionesAsociadas := ["recaudacionDelegadaValidaArt342"] }
  , { unidadId := "art-343", categoria := .regla_determinista, resumen := "Designación del tesorero por el ejecutivo en GAD regional, provincial, metropolitano y municipal.", funcionesAsociadas := ["designacionTesoreroValidaArt343"] }
  , { unidadId := "art-344", categoria := .regla_determinista, resumen := "Calidad del tesorero como recaudador, pagador y responsable de coactiva con caución ante CGE.", funcionesAsociadas := ["tesoreroHabilitadoArt344"] }
  , { unidadId := "art-345", categoria := .regla_determinista, resumen := "Deber del tesorero de observar órdenes de pago ilegales o equivocadas dentro del plazo de 24 horas.", funcionesAsociadas := ["plazoObservacionOrdenPagoHorasArt345", "observacionOrdenPagoEnPlazoArt345"] }
  , { unidadId := "art-346", categoria := .regla_determinista, resumen := "Obligación del tesorero de recibir pagos totales o parciales y contabilizarlos diariamente.", funcionesAsociadas := ["recepcionPagoCreditoValidaArt346"] }
  , { unidadId := "art-347", categoria := .regla_determinista, resumen := "Prohibición de prestar fondos del GAD sancionada con multa igual al doble (2x) del préstamo.", funcionesAsociadas := ["factorMultaPrestamoFondosArt347", "multaPrestamoFondosArt347"] }
  , { unidadId := "art-348", categoria := .regla_derrotable, resumen := "Depósito diario de fondos del GAD en banco público manteniendo solo fondo rotativo autorizado.", funcionesAsociadas := ["depositoFondosGADValidoArt348"] }
  , { unidadId := "art-349", categoria := .regla_derrotable, resumen := "Depósito diario de fondos de terceros en cuenta especial o transferencia semanal sin sucursales.", funcionesAsociadas := ["depositoFondosTercerosValidoArt349"] }
  , { unidadId := "art-354", categoria := .no_operativa, resumen := "Remisión del régimen de servidores públicos del GAD a la ley de servicio público y potestad reglamentaria autónoma.", funcionesAsociadas := [] }
  , { unidadId := "art-355", categoria := .no_operativa, resumen := "Declaración del carácter obligatorio de la función de consejero, concejal o vocal parroquial.", funcionesAsociadas := [] }
  , { unidadId := "art-356", categoria := .regla_derrotable, resumen := "Dedicación a tiempo completo e incompatibilidades de ejecutivos de GAD salvo cátedra y ejecutivo parroquial.", funcionesAsociadas := ["incompatibilidadEjecutivoGADArt356"] }
  , { unidadId := "art-357", categoria := .regla_derrotable, resumen := "Designación de secretario del órgano legislativo de terna del ejecutivo y excepción parroquial ad-hoc.", funcionesAsociadas := ["designacionSecretarioLegislativoValidaArt357"] }
  , { unidadId := "art-358", categoria := .regla_determinista, resumen := "Topes remunerativos y de dietas: 50%/40% legisladores, 50% dietas externas, 80% viceprefecto, 10% presidentes parroquiales.", funcionesAsociadas := ["remuneracionLegisladorValidaArt358", "dietasExternasValidasArt358", "remuneracionViceprefectoValidaArt358", "dietasPresidenteParroquialProvincialValidasArt358"] }
  , { unidadId := "art-359", categoria := .regla_derrotable, resumen := "Funcionarios de libre remoción, representación judicial conjunta y retorno de personal de carrera tras encargo.", funcionesAsociadas := ["representacionJudicialYRetornoCarreraArt359"] }
  , { unidadId := "art-360", categoria := .no_operativa, resumen := "Cláusula general de autonomía en administración de talento humano con remisión a ley y ordenanzas.", funcionesAsociadas := [] }
  , { unidadId := "art-361", categoria := .no_operativa, resumen := "Mandato programático de gobierno digital y sujeción al Gobierno para Resultados del Desarrollo.", funcionesAsociadas := [] }
  , { unidadId := "art-361-1", categoria := .definicion, resumen := "Definición y ámbito subjetivo de la Gestión orientada a Resultados del Desarrollo en GADs, EP, mixtas y mancomunidades.", funcionesAsociadas := ["TipoEnteResultadosArt361_1", "sujetoGobiernoResultadosArt361_1"] }
  , { unidadId := "art-362", categoria := .no_operativa, resumen := "Mandato programático para propiciar el uso masivo de las TIC.", funcionesAsociadas := [] }
  , { unidadId := "art-363-1", categoria := .regla_derrotable, resumen := "Licencias de infraestructura de telecomunicaciones: término máximo de 30 días y silencio positivo con exclusiones.", funcionesAsociadas := ["terminoLicenciaTelecomDiasArt363_1", "silencioPositivoTelecomValidoArt363_1"] }
  , { unidadId := "art-414", categoria := .definicion, resumen := "Integración del patrimonio de los GADs y transferencia de inmuebles necesarios a parroquiales rurales.", funcionesAsociadas := [] }
  , { unidadId := "art-415", categoria := .definicion, resumen := "Clasificación general de bienes de los GADs en dominio privado y dominio público (uso público y servicio público).", funcionesAsociadas := ["TipoBienGADArt415", "esDominioPublicoArt415"] }
  , { unidadId := "art-416", categoria := .regla_derrotable, resumen := "Inalienabilidad, inembargabilidad e imprescriptibilidad de bienes de dominio público salvo aporte a EP o mixta.", funcionesAsociadas := ["enajenacionOAporteBienDominioPublicoValidoArt416"] }
  , { unidadId := "art-417", categoria := .regla_derrotable, resumen := "Bienes de uso público: uso general gratuito o exclusivo con regalía, exclusión del activo contable.", funcionesAsociadas := ["usoYRegistroBienUsoPublicoArt417"] }
  , { unidadId := "art-418", categoria := .definicion, resumen := "Definición y listado de bienes afectados al servicio público e inclusión en activo del balance.", funcionesAsociadas := ["constaEnActivoServicioPublicoArt418"] }
  , { unidadId := "art-419", categoria := .definicion, resumen := "Definición y categorías de bienes de dominio privado de los GADs.", funcionesAsociadas := [] }
  , { unidadId := "art-420", categoria := .regla_determinista, resumen := "Régimen de bienes mancomunados construidos por dos o más GADs a expensas comunes.", funcionesAsociadas := ["minGADsMancomunidadArt420", "esBienMancomunadoValidoArt420"] }
  , { unidadId := "art-421", categoria := .regla_derrotable, resumen := "Bienes nacionales de uso público reputados municipales para reglamentación salvo recursos hídricos.", funcionesAsociadas := ["reglamentacionMunicipalBienNacionalArt421"] }
  , { unidadId := "art-422", categoria := .regla_determinista, resumen := "Prevalencia de posesión del GAD en conflictos de dominio sobre bienes mostrencos.", funcionesAsociadas := ["prevalecePosesionGADMostrencoArt422"] }
  , { unidadId := "art-423", categoria := .regla_derrotable, resumen := "Cambio de categoría de bienes con voto de 2/3 y prohibición absoluta de privatizar quebradas, ríos, parques y canchas.", funcionesAsociadas := ["cambioCategoriaBienValidoArt423"] }
  , { unidadId := "art-424", categoria := .regla_derrotable, resumen := "Cesión gratuita en urbanizaciones (min 15% áreas verdes/equip, 50% solo verdes, max 35% total, compensación < 3000 m2).", funcionesAsociadas := ["cesionUrbanizacionValidaArt424", "compensacionAreaVerdePermitidaArt424"] }
  , { unidadId := "art-425", categoria := .no_operativa, resumen := "Deber general de conservación y provechosa aplicación de los bienes del GAD.", funcionesAsociadas := [] }
  , { unidadId := "art-426", categoria := .regla_determinista, resumen := "Inventario actualizado de bienes valorizados y actualización anual de sus catastros.", funcionesAsociadas := ["maxAniosActualizacionCatastroBienesArt426", "actualizacionCatastroBienesAnualArt426"] }
  , { unidadId := "art-427", categoria := .regla_determinista, resumen := "Sanción administrativa por uso indebido, destrucción o sustracción de bienes del GAD por terceros.", funcionesAsociadas := ["procedeSancionUsoIndebidoBienArt427"] }
  , { unidadId := "art-428", categoria := .regla_determinista, resumen := "Prohibición de ocupar o cerrar espacios públicos en ejecución de sentencia de demarcación y linderos.", funcionesAsociadas := ["ejecucionSentenciaLinderosValidaArt428"] }
  , { unidadId := "art-429", categoria := .no_operativa, resumen := "Declaración general de libertad de uso de bienes de uso público conforme al ordenamiento.", funcionesAsociadas := [] }
  , { unidadId := "art-430", categoria := .no_operativa, resumen := "Remisión a ordenanzas municipales para delimitar y regular playas, riberas, ríos y quebradas.", funcionesAsociadas := [] }
  , { unidadId := "art-431", categoria := .estandar_abierto { unidadId := "art-431", conceptoIndeterminado := "Niveles de calidad pertinentes y medidas adecuadas de gestión integral ambiental y recolección separada", motivoAbstencion := "Estándar técnico-ambiental cualitativo sin umbral numérico determinista en el texto legal.", autoridadInterprete := "Gobiernos Autónomos Descentralizados y Autoridad Ambiental Nacional" }, resumen := "Estándar cualitativo abierto de gestión integral ambiental y recolección diferenciada de residuos.", funcionesAsociadas := [] }
  , { unidadId := "art-432", categoria := .regla_derrotable, resumen := "Autorización excepcional de obras de regeneración de uso público en riberas sin estrechar cauces.", funcionesAsociadas := ["obraRiberaAutorizadaArt432"] }
  , { unidadId := "art-433", categoria := .regla_determinista, resumen := "Condiciones técnicas y ambientales y pago periódico por adelantado en autorizaciones de uso público.", funcionesAsociadas := ["contratoUsoPublicoValidoArt433"] }
  , { unidadId := "art-434", categoria := .regla_derrotable, resumen := "Prohibición de uso lucrativo de bienes de servicio público salvo excepción con tasa mínima de 50% de utilidades.", funcionesAsociadas := ["pisoTasaLucroServicioPublicoBpsArt434", "usoLucrativoServicioPublicoValidoArt434"] }
  , { unidadId := "art-434-1", categoria := .regla_derrotable, resumen := "Control de drogas en espacios públicos, aprehensión en flagrancia de tráfico y prohibición de criminalizar consumo.", funcionesAsociadas := ["actuacionControlDrogasEspacioPublicoArt434_1"] }
  , { unidadId := "art-434-2", categoria := .regla_derrotable, resumen := "Prevención de apología delictiva y reclutamiento de NNA en perímetros educativos con excepciones protegidas.", funcionesAsociadas := ["prohibicionApologiaEntornoEscolarArt434_2"] }
  , { unidadId := "art-435", categoria := .estandar_abierto { unidadId := "art-435", conceptoIndeterminado := "Criterio de eficiencia y rentabilidad para máximo rendimiento financiero compatible con fines públicos", motivoAbstencion := "Estándar económico-administrativo cualitativo sin regla matemática fija en la ley.", autoridadInterprete := "Órganos ejecutivos y legislativos de los GADs y Contraloría General del Estado" }, resumen := "Estándar abierto de eficiencia y rentabilidad en la administración de bienes de dominio privado.", funcionesAsociadas := [] }
  , { unidadId := "art-436", categoria := .regla_determinista, resumen := "Enajenación y gravamen de bienes privados con voto de 2/3, piso catastral y donación solo al sector público.", funcionesAsociadas := ["enajenacionBienPrivadoValidaArt436"] }
  , { unidadId := "art-437", categoria := .regla_derrotable, resumen := "Causales taxativas que habilitan la venta de bienes de dominio privado del GAD.", funcionesAsociadas := ["causalVentaBienPrivadoValidaArt437"] }
  , { unidadId := "art-438", categoria := .regla_determinista, resumen := "Solemnidades de permuta de bienes del GAD siguiendo reglas de venta sin subasta.", funcionesAsociadas := ["permutaBienesGADValidaArt438"] }
  , { unidadId := "art-440", categoria := .regla_determinista, resumen := "Hipoteca de bienes privados limitada a garantizar obligaciones propias del GAD conforme COOTAD.", funcionesAsociadas := ["hipotecaBienPrivadoValidaArt440"] }
  , { unidadId := "art-441", categoria := .regla_derrotable, resumen := "Comodato sujeto al Código Civil con exclusión de indemnización al comodatario por mala condición del bien.", funcionesAsociadas := ["indemnizacionMalaCondicionComodatoArt441"] }
  , { unidadId := "art-442", categoria := .regla_determinista, resumen := "Requisitos previos para venta de bienes muebles mediante certificación de inutilidad o conveniencia.", funcionesAsociadas := ["ventaBienMuebleValidaArt442"] }
  , { unidadId := "art-443", categoria := .regla_determinista, resumen := "Venta de bienes muebles por portal de compras públicas o al martillo según base de cotización.", funcionesAsociadas := ["modalidadVentaBienMuebleArt443"] }
  , { unidadId := "art-444", categoria := .regla_determinista, resumen := "Venta al público sin subasta de artículos producidos o adquiridos para tal fin incluyendo impuestos.", funcionesAsociadas := ["ventaArticulosPublicoSinSubastaArt444"] }
  , { unidadId := "art-445", categoria := .regla_derrotable, resumen := "Venta directa de inmuebles a arrendatarios o posesionarios (5 años), prohibida en zonas de riesgo y a parientes (4to/2do grado).", funcionesAsociadas := ["minAniosPosesionVentaDirectaArt445", "ventaDirectaInmuebleValidaArt445"] }
  , { unidadId := "art-456", categoria := .regla_determinista, resumen := "Exención de impuestos, tasas y derechos de registro/protocolización desde notificación de expropiación.", funcionesAsociadas := ["exencionTributariaExpropiacionArt456"] }
  , { unidadId := "art-457", categoria := .no_operativa, resumen := "Remisión normativa para expropiación de bienes de valor artístico, histórico o arqueológico.", funcionesAsociadas := [] }
  , { unidadId := "art-458", categoria := .regla_determinista, resumen := "Medidas contra invasiones y asentamientos ilegales con auxilio obligatorio de la fuerza pública.", funcionesAsociadas := ["auxilioFuerzaPublicaInvasionesArt458"] }
  , { unidadId := "art-460", categoria := .regla_derrotable, resumen := "Formalidades contractuales (escritura pública/privada) y reversión inmediata de comodato tras 3 años sin uso.", funcionesAsociadas := ["TipoContratoBienGADArt460", "formaContratoBienGADValidaArt460", "reversionComodatoPorDesusoArt460"] }
  , { unidadId := "art-462", categoria := .regla_derrotable, resumen := "Prohibición de contratar bienes del GAD a autoridades y servidores salvo expropiaciones y cooperativas de vivienda.", funcionesAsociadas := ["prohibicionContratoServidorBienGADArt462"] }
  , { unidadId := "art-463", categoria := .regla_determinista, resumen := "Improcedencia de acción rescisoria por lesión enorme de terceros contra los GADs.", funcionesAsociadas := ["procedeLesionEnormeContraGADArt463"] }
  , { unidadId := "art-464", categoria := .no_operativa, resumen := "Derecho declarativo de uso de espacios en medios locales para fines educativos e informativos.", funcionesAsociadas := [] }
  , { unidadId := "art-465", categoria := .no_operativa, resumen := "Prioridad declarativa de los GADs en la concesión de frecuencias locales educativas.", funcionesAsociadas := [] }
  , { unidadId := "art-466-1", categoria := .regla_derrotable, resumen := "Soterramiento obligatorio de redes eléctricas y telecomunicaciones salvo autorización por imposibilidad.", funcionesAsociadas := ["soterramientoRedesValidoArt466_1"] }
  , { unidadId := "art-470", categoria := .regla_determinista, resumen := "Deber de dotar infraestructura básica y vías en fraccionamientos y definición de reestructuración de lotes.", funcionesAsociadas := ["fraccionamientoUrbanoValidoArt470"] }
  , { unidadId := "art-471", categoria := .regla_determinista, resumen := "Fraccionamiento agrícola y prohibición absoluta de fraccionar bosques, humedales y áreas sensibles.", funcionesAsociadas := ["fraccionamientoAgricolaValidoArt471"] }
  , { unidadId := "art-472", categoria := .regla_determinista, resumen := "Superficie mínima del POT y exigencia notarial/registral de autorización del ejecutivo para fraccionamiento urbano.", funcionesAsociadas := ["escrituraFraccionamientoUrbanoValidaArt472"] }
  , { unidadId := "art-473", categoria := .regla_determinista, resumen := "Partición judicial con citación e informe favorable del concejo (bajo nulidad) o autorización extrajudicial.", funcionesAsociadas := ["particionInmuebleValidaArt473"] }
  , { unidadId := "art-474", categoria := .regla_determinista, resumen := "Compensación automática en reestructuración de lotes y cesión proporcional si no alcanza superficie mínima.", funcionesAsociadas := ["reestructuracionLotesValidaArt474"] }
  , { unidadId := "art-475", categoria := .regla_determinista, resumen := "Facultad del concejo de suspender autorizaciones de fraccionamiento y edificación hasta por 1 año.", funcionesAsociadas := ["maxSuspensionAutorizacionesAniosArt475", "suspensionAutorizacionesPOTValidaArt475"] }
  , { unidadId := "art-479", categoria := .regla_determinista, resumen := "Protocolización e inscripción de urbanizaciones en término de 60 días; ejecución municipal con recargo del 20%.", funcionesAsociadas := ["terminoProtocolizacionUrbanizacionDiasArt479", "protocolizacionUrbanizacionYRecargoArt479"] }
  , { unidadId := "art-480", categoria := .regla_derrotable, resumen := "Prohibición de revocar autorizaciones con obras iniciadas sin consentimiento salvo emergencia declarada.", funcionesAsociadas := ["revocatoriaAutorizacionObraIniciadaValidaArt480"] }
  , { unidadId := "art-481-1", categoria := .regla_determinista, resumen := "Regularización de excedentes (dentro o sobre error técnico de medición) y diferencias de superficie.", funcionesAsociadas := ["regularizacionExcedenteDiferenciaArt481_1"] }
  , { unidadId := "art-482", categoria := .regla_determinista, resumen := "Adjudicación forzosa de faja sin oferentes con título de crédito hasta 5 años o directa a único colindante.", funcionesAsociadas := ["maxPlazoPagoFajaAniosArt482", "adjudicacionFajaSinOferentesArt482"] }
  , { unidadId := "art-482-1", categoria := .no_operativa, resumen := "Remisión supletoria al Código Orgánico General de Procesos y leyes especiales de enajenación.", funcionesAsociadas := [] }
  , { unidadId := "art-483", categoria := .definicion, resumen := "Definición de la potestad administrativa de integración de oficio y de la integración voluntaria de lotes.", funcionesAsociadas := ["ModalidadIntegracionLotesArt483", "modalidadIntegracionLotesArt483"] }
  , { unidadId := "art-484", categoria := .regla_determinista, resumen := "Obligatoriedad de la integración parcelaria de oficio para propietarios, posesionarios y titulares de derechos reales.", funcionesAsociadas := ["obligatoriedadIntegracionOficioArt484"] }
  , { unidadId := "art-485", categoria := .regla_determinista, resumen := "Sometimiento al régimen de propiedad horizontal del lote unificado de varios titulares.", funcionesAsociadas := ["regimenPropiedadHorizontalUnificadoArt485"] }
  , { unidadId := "art-486", categoria := .regla_derrotable, resumen := "Partición administrativa: 3 días observaciones, prescripción 10 años por falsedad y multa del 100% del avalúo.", funcionesAsociadas := ["observacionParticionEnTerminoArt486", "accionNulidadParticionEnPlazoArt486", "multaOrganizacionIncumplidoraArt486"] }
  , { unidadId := "art-488", categoria := .regla_derrotable, resumen := "Imposición de servidumbres reales de servicio público con ocupación gratuita hasta 10% del predio.", funcionesAsociadas := ["maxOcupacionGratuitaServidumbreBpsArt488", "servidumbreRealGratuitaPermitidaArt488"] }
  , { unidadId := "art-489", categoria := .definicion, resumen := "Enumeración de las fuentes legales y de ordenanza de la obligación tributaria municipal y metropolitana.", funcionesAsociadas := [] }
  , { unidadId := "art-490", categoria := .regla_derrotable, resumen := "Clasificación de impuestos municipales y prohibición de crear nuevos gravámenes a costa de otros cantones.", funcionesAsociadas := ["impuestoParticularValidoArt490"] }
  , { unidadId := "art-491", categoria := .definicion, resumen := "Catálogo legal de los nueve impuestos municipales y metropolitanos.", funcionesAsociadas := ["TipoImpuestoMunicipalArt491", "esImpuestoCatalogoArt491"] }
  , { unidadId := "art-492", categoria := .no_operativa, resumen := "Remisión reglamentaria a ordenanzas para el cobro de tributos municipales.", funcionesAsociadas := [] }
  , { unidadId := "art-493", categoria := .regla_determinista, resumen := "Responsabilidad personal y pecuniaria de funcionarios recaudadores por acción u omisión en el cobro.", funcionesAsociadas := ["responsabilidadRecaudadorTributosArt493"] }
  , { unidadId := "art-494", categoria := .no_operativa, resumen := "Obligación general de mantener actualizados permanentemente los catastros urbanos y rurales.", funcionesAsociadas := [] }
  , { unidadId := "art-495", categoria := .regla_determinista, resumen := "Determinación del valor de la propiedad como suma del valor del suelo y edificaciones por reposición depreciada.", funcionesAsociadas := ["valorPropiedadArt495"] }
  , { unidadId := "art-496", categoria := .regla_determinista, resumen := "Actualización general obligatoria de catastros y valoración urbana y rural cada bienio (2 años).", funcionesAsociadas := ["periodoCatastralBienalAniosArt496", "actualizacionCatastralBienalEnPlazoArt496"] }
  , { unidadId := "art-498", categoria := .regla_derrotable, resumen := "Estímulos tributarios hasta 50% y 10 años con evaluación fiscal, restitución 100% y regla Amazonía/frontera > 30%.", funcionesAsociadas := ["estimuloTributarioValidoArt498", "restitucionPorIncumplimientoEstimuloArt498"] }
  , { unidadId := "art-499", categoria := .regla_determinista, resumen := "Recepción de garantías hipotecarias por el sistema financiero por valor real no inferior al catastral.", funcionesAsociadas := ["garantiaHipotecariaValidaArt499"] }
  , { unidadId := "art-500", categoria := .no_operativa, resumen := "Remisión legal para la presentación, tramitación y resolución de reclamos tributarios.", funcionesAsociadas := [] }
  , { unidadId := "art-501", categoria := .regla_determinista, resumen := "Sujeto pasivo del predial urbano e inclusión de predio cortado en el sector con más del 50% del valor.", funcionesAsociadas := ["umbralMayorValorUrbanoBpsArt501", "sectorTributarioPredioCortadoArt501"] }
  , { unidadId := "art-502", categoria := .no_operativa, resumen := "Remisión a ordenanza municipal para la aprobación del plano del valor de la tierra y factores urbanos.", funcionesAsociadas := [] }
  , { unidadId := "art-503", categoria := .regla_derrotable, resumen := "Deducciones hipotecarias urbanas: solicitud hasta 30 nov, certificado cada 3 años, rebaja 20%–40% tope 50%.", funcionesAsociadas := ["solicitudDeduccionHipotecariaPlazoArt503", "rebajaDeudaHipotecariaUrbanaArt503"] }
  , { unidadId := "art-504", categoria := .regla_determinista, resumen := "Rango tarifario del impuesto predial urbano entre 0,25 por mil y 5 por mil sobre el valor de la propiedad.", funcionesAsociadas := ["tarifaMinPredialUrbanoArt504", "tarifaMaxPredialUrbanoArt504", "tarifaPredialUrbanaValidaArt504"] }
  , { unidadId := "art-505", categoria := .regla_determinista, resumen := "Acumulación de avalúos imponibles de varios predios urbanos de un propietario en una misma jurisdicción.", funcionesAsociadas := ["valorImponibleAcumuladoUrbanoArt505"] }
  , { unidadId := "art-506", categoria := .regla_determinista, resumen := "Prorrateo catastral, tributario y de deducciones hipotecarias entre condóminos de predio urbano.", funcionesAsociadas := ["prorrateoCondominoUrbanoArt506"] }
  , { unidadId := "art-507", categoria := .regla_derrotable, resumen := "Recargo anual del 2 por mil a solares urbanos no edificados con exenciones por siniestro, traspaso, migrante y < 25 SBU.", funcionesAsociadas := ["recargoSolarNoEdificadoUrbanoArt507"] }
  , { unidadId := "art-508", categoria := .regla_determinista, resumen := "Impuesto adicional en zonas de promoción inmediata: 1‰ no edificados y 2‰ construcciones obsoletas tras 1 año.", funcionesAsociadas := ["impuestoAdicionalPromocionInmediataArt508"] }
  , { unidadId := "art-509", categoria := .regla_derrotable, resumen := "Exenciones del predial urbano incluyendo predios urbano-marginales de hasta 25 SBU, sector público y beneficencia.", funcionesAsociadas := ["topeAvaluoUrbanoMarginalSBUArt509", "exentoPredialUrbanoArt509"] }
  , { unidadId := "art-510", categoria := .regla_derrotable, resumen := "Exenciones temporales de 5 años (patrimonio ≤ $48.000, IESS/BEV, populares/hoteles), 2 años otras y reparación > 1 año y > 50%.", funcionesAsociadas := ["aniosExencionConstruccionArt510", "exentoPorReparacionMayorArt510"] }
  , { unidadId := "art-511", categoria := .regla_determinista, resumen := "Corte anual de modificaciones catastrales al 31 de diciembre para cobro desde el 1 de enero siguiente.", funcionesAsociadas := ["fechaCorteCatastroAnualArt511"] }
  , { unidadId := "art-512", categoria := .regla_determinista, resumen := "Descuentos quincenales de enero a junio (10% a 1%) y recargo del 10% desde el 1 de julio en predial urbano.", funcionesAsociadas := ["descuentoBpsPredialUrbanoArt512", "recargoMoraPredialUrbanoArt512"] }
  , { unidadId := "art-514", categoria := .definicion, resumen := "Definición del sujeto activo del impuesto a los predios rurales.", funcionesAsociadas := [] }
  , { unidadId := "art-515", categoria := .definicion, resumen := "Definición del sujeto pasivo y elementos integrantes del impuesto a los predios rurales.", funcionesAsociadas := [] }
  , { unidadId := "art-516", categoria := .regla_determinista, resumen := "Valoración rural y deducción de inversiones en servicios básicos, accesos, áreas verdes y conservación.", funcionesAsociadas := ["baseNetaPredialRuralArt516"] }
  , { unidadId := "art-517", categoria := .regla_determinista, resumen := "Rango tarifario del impuesto predial rural entre 0,25 por mil y 3 por mil.", funcionesAsociadas := ["tarifaMinPredialRuralArt517", "tarifaMaxPredialRuralArt517", "tarifaPredialRuralValidaArt517"] }
  , { unidadId := "art-518", categoria := .regla_determinista, resumen := "Acumulación de valores imponibles de predios rurales de un mismo propietario en un mismo cantón.", funcionesAsociadas := ["valorImponibleAcumuladoRuralArt518"] }
  , { unidadId := "art-519", categoria := .regla_determinista, resumen := "Prorrateo del impuesto predial rural e hipotecas entre copropietarios con efecto en el año siguiente.", funcionesAsociadas := ["prorrateoCondominoRuralArt519"] }
  , { unidadId := "art-520", categoria := .regla_derrotable, resumen := "Exenciones del predial rural (≤ 15 SBU, tierras comunitarias, bosques primarios) y exclusión de mejoras.", funcionesAsociadas := ["exentoPredialRuralArt520", "baseExcluyendoMejorasRuralesArt520"] }
  , { unidadId := "art-521", categoria := .regla_derrotable, resumen := "Deducciones rurales por deudas > 3 años (tope 50%) y pérdidas por desastres > 20% reclamables en 1 año.", funcionesAsociadas := ["deduccionDeudaRuralArt521", "aplicaRebajaCalamidadRuralArt521"] }
  , { unidadId := "art-522", categoria := .regla_determinista, resumen := "Actualización general obligatoria de catastros y valoración de la propiedad rural cada bienio (2 años).", funcionesAsociadas := ["periodoCatastralRuralAniosArt522", "actualizacionCatastralRuralBienalArt522"] }
  , { unidadId := "art-523", categoria := .regla_determinista, resumen := "Pago rural en dos dividendos (1 marzo y 1 septiembre) con descuento del 10% hasta 15 días antes.", funcionesAsociadas := ["diasAnticipacionDescuentoRuralArt523", "descuentoDividendoRuralArt523"] }
  , { unidadId := "art-524", categoria := .regla_determinista, resumen := "Subrogación de pagador tercero y responsabilidad solidaria del registrador por inscripción sin certificados.", funcionesAsociadas := ["responsabilidadSolidariaRegistradorRuralArt524"] }
  , { unidadId := "art-525", categoria := .regla_determinista, resumen := "Sanciones pecuniarias catastrales: 25%–125% SBU a valuadores/registradores y 12,5%–250% SBU por omisión de informes.", funcionesAsociadas := ["multaValuadorORegistradorValidaArt525", "multaOmisionInformeCatastralValidaArt525"] }
  , { unidadId := "art-526", categoria := .regla_determinista, resumen := "Remisión electrónica mensual de registros inmobiliarios dentro de los 10 primeros días y exigencia de títulos cancelados.", funcionesAsociadas := ["remisionMensualRegistroEnPlazoArt526", "autorizacionEscrituraPredialValidaArt526"] }
  , { unidadId := "art-526-1", categoria := .regla_derrotable, resumen := "Actualización de avalúos al 70%–100% del valor comercial/venta, certificado en 5 días hábiles y aviso en 3 días.", funcionesAsociadas := ["actualizacionAvaluoHipotecaVentaValidaArt526_1", "inscripcionPorVencimientoCertificadoArt526_1"] }
  , { unidadId := "art-527", categoria := .definicion, resumen := "Enumeración taxativa de actos jurídicos objeto del impuesto de alcabala.", funcionesAsociadas := ["TipoActoAlcabalaArt527", "esActoObjetoAlcabalaArt527"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cootad_b4_multa_prestamo_doble_art347 :
    ∀ (m : CentavosUSD),
      (multaPrestamoFondosArt347 m).valor = 2 * m.valor := by
  intro m
  unfold multaPrestamoFondosArt347 factorMultaPrestamoFondosArt347
  exact Nat.mul_comm m.valor 2

theorem thm_cootad_b4_telecom_riesgo_excluye_silencio_art363_1 :
    ∀ (d : Dias) (prot conv : Bool),
      silencioPositivoTelecomValidoArt363_1 d true prot conv = false := by
  intro d prot conv
  unfold silencioPositivoTelecomValidoArt363_1
  simp

theorem thm_cootad_b4_sentencia_linderos_no_ocupa_publico_art428 :
    ejecucionSentenciaLinderosValidaArt428 true = false := by
  rfl

theorem thm_cootad_b4_comodato_sin_indemnizacion_mala_condicion_art441 :
    ∀ (b : Bool), indemnizacionMalaCondicionComodatoArt441 b = false := by
  intro b
  rfl

theorem thm_cootad_b4_lesion_enorme_improcedente_contra_gad_art463 :
    ∀ (p : CentavosUSD), procedeLesionEnormeContraGADArt463 p = false := by
  intro p
  rfl

theorem thm_cootad_b4_rebaja_hipotecaria_no_supera_mitad_comercial_art503 :
    ∀ (saldo comercial : CentavosUSD) (pct : PuntosBase),
      (rebajaDeudaHipotecariaUrbanaArt503 saldo comercial pct).valor ≤
      aplicarPuntosBase comercial.valor topeComercialHipotecaBpsArt503 := by
  intro saldo comercial pct
  unfold rebajaDeudaHipotecariaUrbanaArt503
  exact Nat.min_le_right _ _

theorem thm_cootad_b4_descuento_segundo_semestre_nulo_art512 :
    ∀ (m q : Nat),
      m ≥ 7 → descuentoBpsPredialUrbanoArt512 m q = ⟨0⟩ := by
  intro m q hm
  unfold descuentoBpsPredialUrbanoArt512
  have h1 : (m == 1) = false := beq_false_of_ne (by omega)
  have h2 : (m == 2) = false := beq_false_of_ne (by omega)
  have h3 : (m == 3) = false := beq_false_of_ne (by omega)
  have h4 : (m == 4) = false := beq_false_of_ne (by omega)
  have h5 : (m == 5) = false := beq_false_of_ne (by omega)
  have h6 : (m == 6) = false := beq_false_of_ne (by omega)
  simp [h1, h2, h3, h4, h5, h6]

theorem thm_cootad_b4_tarifa_urbana_contiene_rural_art504_517 :
    ∀ (t : PorCienMil),
      tarifaPredialRuralValidaArt517 t = true →
      tarifaPredialUrbanaValidaArt504 t = true := by
  intro t ht
  unfold tarifaPredialRuralValidaArt517 tarifaMinPredialRuralArt517 tarifaMaxPredialRuralArt517 at ht
  unfold tarifaPredialUrbanaValidaArt504 tarifaMinPredialUrbanoArt504 tarifaMaxPredialUrbanoArt504
  simp only [Bool.and_eq_true, decide_eq_true_eq] at ht ⊢
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    unidadFinancieraValidaArt339 .municipal true false true = true ∧
    unidadFinancieraValidaArt339 .parroquialRural false true true = true ∧
    unidadFinancieraValidaArt339 .parroquialRural false false true = false ∧
    autorizacionBajaOMediacionFinancieraArt340 true true = true ∧
    autorizacionBajaOMediacionFinancieraArt340 false true = false ∧
    controlInternoFinancieroValidoArt341 true true true true = true ∧
    controlInternoFinancieroValidoArt341 true true false true = false ∧
    recaudacionDelegadaValidaArt342 true true = true ∧
    recaudacionDelegadaValidaArt342 false true = false ∧
    designacionTesoreroValidaArt343 .municipal true true true = true ∧
    designacionTesoreroValidaArt343 .municipal false true true = false ∧
    designacionTesoreroValidaArt343 .parroquialRural false false false = true ∧
    tesoreroHabilitadoArt344 true true = true ∧
    tesoreroHabilitadoArt344 false true = false ∧
    plazoObservacionOrdenPagoHorasArt345 = ⟨24⟩ ∧
    observacionOrdenPagoEnPlazoArt345 ⟨23⟩ true = true ∧
    observacionOrdenPagoEnPlazoArt345 ⟨24⟩ true = true ∧
    observacionOrdenPagoEnPlazoArt345 ⟨25⟩ true = false ∧
    recepcionPagoCreditoValidaArt346 true true true = true ∧
    recepcionPagoCreditoValidaArt346 true false true = false ∧
    factorMultaPrestamoFondosArt347 = 2 ∧
    multaPrestamoFondosArt347 ⟨500⟩ = ⟨1000⟩ ∧
    depositoFondosGADValidoArt348 true false false = true ∧
    depositoFondosGADValidoArt348 true true false = false ∧
    depositoFondosTercerosValidoArt349 true false false = true ∧
    depositoFondosTercerosValidoArt349 false true true = true ∧
    depositoFondosTercerosValidoArt349 false true false = false ∧
    incompatibilidadEjecutivoGADArt356 .municipal true false false = true ∧
    incompatibilidadEjecutivoGADArt356 .municipal true true false = false ∧
    incompatibilidadEjecutivoGADArt356 .municipal true true true = true ∧
    designacionSecretarioLegislativoValidaArt357 .municipal true true true false false = true ∧
    designacionSecretarioLegislativoValidaArt357 .parroquialRural false false false true false = true ∧
    designacionSecretarioLegislativoValidaArt357 .parroquialRural false false false false false = false := by
  decide

example :
    topeRemuneracionLegisladorBpsArt358 = ⟨5000⟩ ∧
    topeRemuneracionVocalParroquialBpsArt358 = ⟨4000⟩ ∧
    topeDietasExternasBpsArt358 = ⟨5000⟩ ∧
    tasaRemuneracionViceprefectoBpsArt358 = ⟨8000⟩ ∧
    topeDietasPresidenteParroquialBpsArt358 = ⟨1000⟩ ∧
    remuneracionLegisladorValidaArt358 .municipal ⟨4999⟩ ⟨10000⟩ = true ∧
    remuneracionLegisladorValidaArt358 .municipal ⟨5000⟩ ⟨10000⟩ = true ∧
    remuneracionLegisladorValidaArt358 .municipal ⟨5001⟩ ⟨10000⟩ = false ∧
    remuneracionLegisladorValidaArt358 .parroquialRural ⟨3999⟩ ⟨10000⟩ = true ∧
    remuneracionLegisladorValidaArt358 .parroquialRural ⟨4000⟩ ⟨10000⟩ = true ∧
    remuneracionLegisladorValidaArt358 .parroquialRural ⟨4001⟩ ⟨10000⟩ = false ∧
    dietasExternasValidasArt358 ⟨2499⟩ ⟨5000⟩ true = true ∧
    dietasExternasValidasArt358 ⟨2500⟩ ⟨5000⟩ true = true ∧
    dietasExternasValidasArt358 ⟨2501⟩ ⟨5000⟩ true = false ∧
    remuneracionViceprefectoValidaArt358 ⟨8000⟩ ⟨10000⟩ ⟨7500⟩ false = true ∧
    remuneracionViceprefectoValidaArt358 ⟨7999⟩ ⟨10000⟩ ⟨7500⟩ false = false ∧
    remuneracionViceprefectoValidaArt358 ⟨8000⟩ ⟨10000⟩ ⟨8001⟩ false = false ∧
    dietasPresidenteParroquialProvincialValidasArt358 ⟨999⟩ ⟨10000⟩ = true ∧
    dietasPresidenteParroquialProvincialValidasArt358 ⟨1000⟩ ⟨10000⟩ = true ∧
    dietasPresidenteParroquialProvincialValidasArt358 ⟨1001⟩ ⟨10000⟩ = false ∧
    representacionJudicialYRetornoCarreraArt359 .municipal true false true = true ∧
    representacionJudicialYRetornoCarreraArt359 .parroquialRural false true true = true ∧
    sujetoGobiernoResultadosArt361_1 .mancomunidad = true ∧
    terminoLicenciaTelecomDiasArt363_1 = ⟨30⟩ ∧
    silencioPositivoTelecomValidoArt363_1 ⟨29⟩ false false false = false ∧
    silencioPositivoTelecomValidoArt363_1 ⟨30⟩ false false false = false ∧
    silencioPositivoTelecomValidoArt363_1 ⟨31⟩ false false false = true ∧
    silencioPositivoTelecomValidoArt363_1 ⟨31⟩ false true false = false ∧
    esDominioPublicoArt415 .dominioPrivado = false ∧
    esDominioPublicoArt415 .dominioPublicoUsoPublico = true ∧
    enajenacionOAporteBienDominioPublicoValidoArt416 true true true = true ∧
    enajenacionOAporteBienDominioPublicoValidoArt416 false true true = false ∧
    usoYRegistroBienUsoPublicoArt417 true false false = true ∧
    usoYRegistroBienUsoPublicoArt417 true false true = false ∧
    constaEnActivoServicioPublicoArt418 true true = true ∧
    constaEnActivoServicioPublicoArt418 true false = false := by
  decide

example :
    minGADsMancomunidadArt420 = 2 ∧
    esBienMancomunadoValidoArt420 1 true true = false ∧
    esBienMancomunadoValidoArt420 2 true true = true ∧
    esBienMancomunadoValidoArt420 3 true true = true ∧
    reglamentacionMunicipalBienNacionalArt421 false true = true ∧
    reglamentacionMunicipalBienNacionalArt421 true true = false ∧
    prevalecePosesionGADMostrencoArt422 true = true ∧
    prevalecePosesionGADMostrencoArt422 false = false ∧
    cambioCategoriaBienValidoArt423 1 3 .dominioPublicoUsoPublico .dominioPublicoServicioPublico false = false ∧
    cambioCategoriaBienValidoArt423 2 3 .dominioPublicoUsoPublico .dominioPublicoServicioPublico false = true ∧
    cambioCategoriaBienValidoArt423 3 3 .dominioPublicoUsoPublico .dominioPrivado true = false ∧
    minCesionVerdeEquipBpsArt424 = ⟨1500⟩ ∧
    minProporcionSoloVerdeBpsArt424 = ⟨5000⟩ ∧
    maxCesionTotalConViasBpsArt424 = ⟨3500⟩ ∧
    umbralSuperficieCompensacionM2Art424 = 3000 ∧
    cesionUrbanizacionValidaArt424 10000 1499 800 1000 false = false ∧
    cesionUrbanizacionValidaArt424 10000 1500 750 2000 false = true ∧
    cesionUrbanizacionValidaArt424 10000 1500 749 2000 false = false ∧
    cesionUrbanizacionValidaArt424 10000 1500 750 2001 false = false ∧
    compensacionAreaVerdePermitidaArt424 2999 false true = true ∧
    compensacionAreaVerdePermitidaArt424 3000 false true = false ∧
    compensacionAreaVerdePermitidaArt424 3001 true true = true ∧
    maxAniosActualizacionCatastroBienesArt426 = ⟨1⟩ ∧
    actualizacionCatastroBienesAnualArt426 ⟨0⟩ = true ∧
    actualizacionCatastroBienesAnualArt426 ⟨1⟩ = true ∧
    actualizacionCatastroBienesAnualArt426 ⟨2⟩ = false ∧
    procedeSancionUsoIndebidoBienArt427 true true = true ∧
    procedeSancionUsoIndebidoBienArt427 true false = false ∧
    ejecucionSentenciaLinderosValidaArt428 false = true ∧
    obraRiberaAutorizadaArt432 true true true false = true ∧
    obraRiberaAutorizadaArt432 true true true true = false ∧
    contratoUsoPublicoValidoArt433 true true = true ∧
    contratoUsoPublicoValidoArt433 true false = false ∧
    pisoTasaLucroServicioPublicoBpsArt434 = ⟨5000⟩ ∧
    usoLucrativoServicioPublicoValidoArt434 true ⟨4999⟩ ⟨10000⟩ = false ∧
    usoLucrativoServicioPublicoValidoArt434 true ⟨5000⟩ ⟨10000⟩ = true ∧
    usoLucrativoServicioPublicoValidoArt434 true ⟨5001⟩ ⟨10000⟩ = true := by
  decide

example :
    actuacionControlDrogasEspacioPublicoArt434_1 true true false = true ∧
    actuacionControlDrogasEspacioPublicoArt434_1 true true true = false ∧
    prohibicionApologiaEntornoEscolarArt434_2 true true false = true ∧
    prohibicionApologiaEntornoEscolarArt434_2 true true true = false ∧
    enajenacionBienPrivadoValidaArt436 1 3 ⟨1000⟩ ⟨1000⟩ false false = false ∧
    enajenacionBienPrivadoValidaArt436 2 3 ⟨999⟩ ⟨1000⟩ false false = false ∧
    enajenacionBienPrivadoValidaArt436 2 3 ⟨1000⟩ ⟨1000⟩ false false = true ∧
    enajenacionBienPrivadoValidaArt436 2 3 ⟨1000⟩ ⟨1000⟩ true false = false ∧
    causalVentaBienPrivadoValidaArt437 true false false = true ∧
    causalVentaBienPrivadoValidaArt437 true true false = false ∧
    permutaBienesGADValidaArt438 2 3 ⟨1000⟩ ⟨1000⟩ = true ∧
    permutaBienesGADValidaArt438 1 3 ⟨1000⟩ ⟨1000⟩ = false ∧
    hipotecaBienPrivadoValidaArt440 true true = true ∧
    hipotecaBienPrivadoValidaArt440 true false = false ∧
    indemnizacionMalaCondicionComodatoArt441 true = false ∧
    ventaBienMuebleValidaArt442 true true = true ∧
    ventaBienMuebleValidaArt442 false true = false ∧
    modalidadVentaBienMuebleArt443 ⟨1000⟩ ⟨1000⟩ true false = true ∧
    modalidadVentaBienMuebleArt443 ⟨999⟩ ⟨1000⟩ false true = true ∧
    modalidadVentaBienMuebleArt443 ⟨999⟩ ⟨1000⟩ true false = false ∧
    ventaArticulosPublicoSinSubastaArt444 true true true = true ∧
    ventaArticulosPublicoSinSubastaArt444 false true true = false ∧
    minAniosPosesionVentaDirectaArt445 = ⟨5⟩ ∧
    maxGradoConsanguinidadProhibidoArt445 = 4 ∧
    maxGradoAfinidadProhibidoArt445 = 2 ∧
    ventaDirectaInmuebleValidaArt445 false true ⟨4⟩ true false false 0 0 = false ∧
    ventaDirectaInmuebleValidaArt445 false true ⟨5⟩ true false false 0 0 = true ∧
    ventaDirectaInmuebleValidaArt445 false true ⟨6⟩ true false false 0 0 = true ∧
    ventaDirectaInmuebleValidaArt445 true false ⟨0⟩ true false false 1 0 = false ∧
    ventaDirectaInmuebleValidaArt445 true false ⟨0⟩ true false false 4 0 = false ∧
    ventaDirectaInmuebleValidaArt445 true false ⟨0⟩ true false false 5 0 = true ∧
    ventaDirectaInmuebleValidaArt445 true false ⟨0⟩ true false false 0 1 = false ∧
    ventaDirectaInmuebleValidaArt445 true false ⟨0⟩ true false false 0 2 = false ∧
    ventaDirectaInmuebleValidaArt445 true false ⟨0⟩ true false false 0 3 = true := by
  decide

example :
    exencionTributariaExpropiacionArt456 true = true ∧
    exencionTributariaExpropiacionArt456 false = false ∧
    auxilioFuerzaPublicaInvasionesArt458 true = true ∧
    auxilioFuerzaPublicaInvasionesArt458 false = false ∧
    plazoReversionComodatoAniosArt460 = ⟨3⟩ ∧
    formaContratoBienGADValidaArt460 .inmuebleEscrituraPublica true = true ∧
    formaContratoBienGADValidaArt460 .inmuebleEscrituraPublica false = false ∧
    formaContratoBienGADValidaArt460 .muebleOProrrogaContratoPrivado false = true ∧
    reversionComodatoPorDesusoArt460 ⟨2⟩ = false ∧
    reversionComodatoPorDesusoArt460 ⟨3⟩ = true ∧
    reversionComodatoPorDesusoArt460 ⟨4⟩ = true ∧
    prohibicionContratoServidorBienGADArt462 true false false = true ∧
    prohibicionContratoServidorBienGADArt462 true true false = false ∧
    procedeLesionEnormeContraGADArt463 ⟨100⟩ = false ∧
    soterramientoRedesValidoArt466_1 true false true = true ∧
    soterramientoRedesValidoArt466_1 false false true = false ∧
    fraccionamientoUrbanoValidoArt470 true true = true ∧
    fraccionamientoUrbanoValidoArt470 false true = false ∧
    fraccionamientoAgricolaValidoArt471 false true = true ∧
    fraccionamientoAgricolaValidoArt471 true true = false ∧
    escrituraFraccionamientoUrbanoValidaArt472 200 200 true = true ∧
    escrituraFraccionamientoUrbanoValidaArt472 199 200 true = false ∧
    particionInmuebleValidaArt473 true true true false = true ∧
    particionInmuebleValidaArt473 true false true false = false ∧
    particionInmuebleValidaArt473 false false false true = true ∧
    reestructuracionLotesValidaArt474 150 200 false true = true ∧
    reestructuracionLotesValidaArt474 200 200 true false = true ∧
    maxSuspensionAutorizacionesAniosArt475 = ⟨1⟩ ∧
    suspensionAutorizacionesPOTValidaArt475 ⟨1⟩ true = true ∧
    suspensionAutorizacionesPOTValidaArt475 ⟨2⟩ true = false ∧
    terminoProtocolizacionUrbanizacionDiasArt479 = ⟨60⟩ ∧
    recargoProtocolizacionMunicipalBpsArt479 = ⟨2000⟩ ∧
    protocolizacionUrbanizacionYRecargoArt479 ⟨59⟩ true ⟨1000⟩ = (true, ⟨0⟩) ∧
    protocolizacionUrbanizacionYRecargoArt479 ⟨60⟩ true ⟨1000⟩ = (true, ⟨0⟩) ∧
    protocolizacionUrbanizacionYRecargoArt479 ⟨61⟩ false ⟨1000⟩ = (false, ⟨1200⟩) ∧
    revocatoriaAutorizacionObraIniciadaValidaArt480 true false false = false ∧
    revocatoriaAutorizacionObraIniciadaValidaArt480 true false true = true := by
  decide

example :
    regularizacionExcedenteDiferenciaArt481_1 true 5 5 false false = true ∧
    regularizacionExcedenteDiferenciaArt481_1 true 6 5 false false = false ∧
    regularizacionExcedenteDiferenciaArt481_1 true 6 5 false true = true ∧
    maxPlazoPagoFajaAniosArt482 = ⟨5⟩ ∧
    adjudicacionFajaSinOferentesArt482 1 ⟨5⟩ true = true ∧
    adjudicacionFajaSinOferentesArt482 1 ⟨6⟩ true = false ∧
    adjudicacionFajaSinOferentesArt482 2 ⟨4⟩ false = true ∧
    adjudicacionFajaSinOferentesArt482 0 ⟨4⟩ false = false ∧
    modalidadIntegracionLotesArt483 .deOficioResolucionLegislativa = true ∧
    obligatoriedadIntegracionOficioArt484 true = true ∧
    obligatoriedadIntegracionOficioArt484 false = false ∧
    regimenPropiedadHorizontalUnificadoArt485 1 = false ∧
    regimenPropiedadHorizontalUnificadoArt485 2 = true ∧
    terminoObservacionesParticionDiasArt486 = ⟨3⟩ ∧
    prescripcionNulidadParticionAniosArt486 = ⟨10⟩ ∧
    observacionParticionEnTerminoArt486 ⟨2⟩ = true ∧
    observacionParticionEnTerminoArt486 ⟨3⟩ = true ∧
    observacionParticionEnTerminoArt486 ⟨4⟩ = false ∧
    accionNulidadParticionEnPlazoArt486 true ⟨9⟩ = true ∧
    accionNulidadParticionEnPlazoArt486 true ⟨10⟩ = true ∧
    accionNulidadParticionEnPlazoArt486 true ⟨11⟩ = false ∧
    multaOrganizacionIncumplidoraArt486 true ⟨5000⟩ = ⟨5000⟩ ∧
    multaOrganizacionIncumplidoraArt486 false ⟨5000⟩ = ⟨0⟩ ∧
    maxOcupacionGratuitaServidumbreBpsArt488 = ⟨1000⟩ ∧
    servidumbreRealGratuitaPermitidaArt488 999 10000 true false = true ∧
    servidumbreRealGratuitaPermitidaArt488 1000 10000 true false = true ∧
    servidumbreRealGratuitaPermitidaArt488 1001 10000 true false = false ∧
    impuestoParticularValidoArt490 true true = false ∧
    impuestoParticularValidoArt490 true false = true ∧
    esImpuestoCatalogoArt491 .unoPuntoCincoPorMilActivosTotales = true ∧
    responsabilidadRecaudadorTributosArt493 true = true ∧
    valorPropiedadArt495 ⟨1000⟩ ⟨2000⟩ = ⟨3000⟩ ∧
    periodoCatastralBienalAniosArt496 = ⟨2⟩ ∧
    actualizacionCatastralBienalEnPlazoArt496 ⟨1⟩ = true ∧
    actualizacionCatastralBienalEnPlazoArt496 ⟨2⟩ = true ∧
    actualizacionCatastralBienalEnPlazoArt496 ⟨3⟩ = false := by
  decide

example :
    maxEstimuloTributarioBpsArt498 = ⟨5000⟩ ∧
    maxPlazoEstimuloAniosArt498 = ⟨10⟩ ∧
    minIncrementoCapitalAmazoniaFronteraBpsArt498 = ⟨3000⟩ ∧
    estimuloTributarioValidoArt498 ⟨5000⟩ ⟨10⟩ true false false ⟨0⟩ = true ∧
    estimuloTributarioValidoArt498 ⟨5001⟩ ⟨10⟩ true false false ⟨0⟩ = false ∧
    estimuloTributarioValidoArt498 ⟨5000⟩ ⟨11⟩ true false false ⟨0⟩ = false ∧
    estimuloTributarioValidoArt498 ⟨4000⟩ ⟨5⟩ true true false ⟨3000⟩ = false ∧
    estimuloTributarioValidoArt498 ⟨4000⟩ ⟨5⟩ true true false ⟨3001⟩ = true ∧
    restitucionPorIncumplimientoEstimuloArt498 true ⟨1000⟩ = ⟨1000⟩ ∧
    restitucionPorIncumplimientoEstimuloArt498 false ⟨1000⟩ = ⟨0⟩ ∧
    garantiaHipotecariaValidaArt499 ⟨1000⟩ ⟨1000⟩ = true ∧
    garantiaHipotecariaValidaArt499 ⟨999⟩ ⟨1000⟩ = false ∧
    umbralMayorValorUrbanoBpsArt501 = ⟨5000⟩ ∧
    sectorTributarioPredioCortadoArt501 ⟨5000⟩ ⟨10000⟩ = false ∧
    sectorTributarioPredioCortadoArt501 ⟨5001⟩ ⟨10000⟩ = true ∧
    mesLimiteSolicitudHipotecariaArt503 = 11 ∧
    diaLimiteSolicitudHipotecariaArt503 = 30 ∧
    renovacionCertificadoHipotecarioAniosArt503 = ⟨3⟩ ∧
    minRebajaHipotecaBpsArt503 = ⟨2000⟩ ∧
    maxRebajaHipotecaBpsArt503 = ⟨4000⟩ ∧
    topeComercialHipotecaBpsArt503 = ⟨5000⟩ ∧
    solicitudDeduccionHipotecariaPlazoArt503 10 31 ⟨3⟩ = true ∧
    solicitudDeduccionHipotecariaPlazoArt503 11 29 ⟨3⟩ = true ∧
    solicitudDeduccionHipotecariaPlazoArt503 11 30 ⟨3⟩ = true ∧
    solicitudDeduccionHipotecariaPlazoArt503 11 31 ⟨3⟩ = false ∧
    solicitudDeduccionHipotecariaPlazoArt503 12 1 ⟨3⟩ = false ∧
    solicitudDeduccionHipotecariaPlazoArt503 11 30 ⟨4⟩ = false ∧
    rebajaDeudaHipotecariaUrbanaArt503 ⟨10000⟩ ⟨10000⟩ ⟨1000⟩ = ⟨2000⟩ ∧
    rebajaDeudaHipotecariaUrbanaArt503 ⟨10000⟩ ⟨10000⟩ ⟨4000⟩ = ⟨4000⟩ ∧
    rebajaDeudaHipotecariaUrbanaArt503 ⟨10000⟩ ⟨10000⟩ ⟨5000⟩ = ⟨4000⟩ ∧
    rebajaDeudaHipotecariaUrbanaArt503 ⟨20000⟩ ⟨10000⟩ ⟨4000⟩ = ⟨5000⟩ ∧
    tarifaMinPredialUrbanoArt504 = ⟨25⟩ ∧
    tarifaMaxPredialUrbanoArt504 = ⟨500⟩ ∧
    tarifaPredialUrbanaValidaArt504 ⟨24⟩ = false ∧
    tarifaPredialUrbanaValidaArt504 ⟨25⟩ = true ∧
    tarifaPredialUrbanaValidaArt504 ⟨500⟩ = true ∧
    tarifaPredialUrbanaValidaArt504 ⟨501⟩ = false := by
  decide

example :
    valorImponibleAcumuladoUrbanoArt505 [⟨100⟩, ⟨200⟩] = ⟨300⟩ ∧
    prorrateoCondominoUrbanoArt506 ⟨1000⟩ ⟨250⟩ ⟨1000⟩ = ⟨250⟩ ∧
    recargoNoEdificadoUrbanoArt507 = ⟨200⟩ ∧
    exencionSiniestroAniosArt507 = ⟨5⟩ ∧
    exencionTraspasoAniosArt507 = ⟨2⟩ ∧
    exencionPrestamoViviendaAniosArt507 = ⟨5⟩ ∧
    exencionMigranteAniosArt507 = ⟨10⟩ ∧
    umbralExencionRecargoSBUArt507 = ⟨25⟩ ∧
    recargoSolarNoEdificadoUrbanoArt507 true false false ⟨0⟩ false ⟨0⟩ false false false ⟨2499⟩ ⟨100⟩ = ⟨0⟩ ∧
    recargoSolarNoEdificadoUrbanoArt507 true false false ⟨0⟩ false ⟨0⟩ false false false ⟨2500⟩ ⟨100⟩ = ⟨5⟩ ∧
    recargoSolarNoEdificadoUrbanoArt507 true false false ⟨5⟩ true ⟨0⟩ false false false ⟨100000⟩ ⟨100⟩ = ⟨0⟩ ∧
    recargoSolarNoEdificadoUrbanoArt507 true false false ⟨6⟩ true ⟨0⟩ false false false ⟨100000⟩ ⟨100⟩ = ⟨200⟩ ∧
    recargoSolarNoEdificadoUrbanoArt507 true false false ⟨0⟩ false ⟨1⟩ true false false ⟨100000⟩ ⟨100⟩ = ⟨0⟩ ∧
    recargoSolarNoEdificadoUrbanoArt507 true false false ⟨0⟩ false ⟨2⟩ true false false ⟨100000⟩ ⟨100⟩ = ⟨200⟩ ∧
    recargoSolarNoEdificadoUrbanoArt507 true false false ⟨0⟩ false ⟨4⟩ true true false ⟨100000⟩ ⟨100⟩ = ⟨0⟩ ∧
    recargoSolarNoEdificadoUrbanoArt507 true false false ⟨0⟩ false ⟨5⟩ true true false ⟨100000⟩ ⟨100⟩ = ⟨200⟩ ∧
    recargoSolarNoEdificadoUrbanoArt507 true false false ⟨0⟩ false ⟨9⟩ true false true ⟨100000⟩ ⟨100⟩ = ⟨0⟩ ∧
    recargoSolarNoEdificadoUrbanoArt507 true false false ⟨0⟩ false ⟨10⟩ true false true ⟨100000⟩ ⟨100⟩ = ⟨200⟩ ∧
    tasaAdicionalNoEdificadoArt508 = ⟨100⟩ ∧
    tasaAdicionalObsoletoArt508 = ⟨200⟩ ∧
    esperaPromocionInmediataAniosArt508 = ⟨1⟩ ∧
    impuestoAdicionalPromocionInmediataArt508 false ⟨0⟩ ⟨100000⟩ = ⟨0⟩ ∧
    impuestoAdicionalPromocionInmediataArt508 false ⟨1⟩ ⟨100000⟩ = ⟨100⟩ ∧
    impuestoAdicionalPromocionInmediataArt508 true ⟨1⟩ ⟨100000⟩ = ⟨200⟩ ∧
    topeAvaluoUrbanoMarginalSBUArt509 = ⟨25⟩ ∧
    exentoPredialUrbanoArt509 true ⟨2500⟩ ⟨100⟩ false false false = true ∧
    exentoPredialUrbanoArt509 true ⟨2501⟩ ⟨100⟩ false false false = false := by
  decide

example :
    plazoExencionPrincipalAniosArt510 = ⟨5⟩ ∧
    plazoExencionSecundariaAniosArt510 = ⟨2⟩ ∧
    topePatrimonioFamiliarUSDArt510 = ⟨48000⟩ ∧
    minAniosReparacionExentaArt510 = ⟨1⟩ ∧
    minPorcentajeReparacionBpsArt510 = ⟨5000⟩ ∧
    aniosExencionConstruccionArt510 .patrimonioFamiliar ⟨47999⟩ = ⟨5⟩ ∧
    aniosExencionConstruccionArt510 .patrimonioFamiliar ⟨48000⟩ = ⟨5⟩ ∧
    aniosExencionConstruccionArt510 .patrimonioFamiliar ⟨48001⟩ = ⟨0⟩ ∧
    aniosExencionConstruccionArt510 .otraViviendaOIndustrial ⟨100000⟩ = ⟨2⟩ ∧
    exentoPorReparacionMayorArt510 ⟨1⟩ ⟨5001⟩ = false ∧
    exentoPorReparacionMayorArt510 ⟨2⟩ ⟨5000⟩ = false ∧
    exentoPorReparacionMayorArt510 ⟨2⟩ ⟨5001⟩ = true ∧
    mesCorteCatastroArt511 = 12 ∧
    diaCorteCatastroArt511 = 31 ∧
    fechaCorteCatastroAnualArt511 12 31 = true ∧
    fechaCorteCatastroAnualArt511 12 30 = false ∧
    recargoSegundoSemestreBpsArt512 = ⟨1000⟩ ∧
    descuentoBpsPredialUrbanoArt512 1 1 = ⟨1000⟩ ∧
    descuentoBpsPredialUrbanoArt512 1 2 = ⟨900⟩ ∧
    descuentoBpsPredialUrbanoArt512 2 1 = ⟨800⟩ ∧
    descuentoBpsPredialUrbanoArt512 2 2 = ⟨700⟩ ∧
    descuentoBpsPredialUrbanoArt512 3 1 = ⟨600⟩ ∧
    descuentoBpsPredialUrbanoArt512 3 2 = ⟨500⟩ ∧
    descuentoBpsPredialUrbanoArt512 4 1 = ⟨400⟩ ∧
    descuentoBpsPredialUrbanoArt512 4 2 = ⟨300⟩ ∧
    descuentoBpsPredialUrbanoArt512 5 1 = ⟨300⟩ ∧
    descuentoBpsPredialUrbanoArt512 5 2 = ⟨200⟩ ∧
    descuentoBpsPredialUrbanoArt512 6 1 = ⟨200⟩ ∧
    descuentoBpsPredialUrbanoArt512 6 2 = ⟨100⟩ ∧
    descuentoBpsPredialUrbanoArt512 7 1 = ⟨0⟩ ∧
    recargoMoraPredialUrbanoArt512 6 ⟨1000⟩ = ⟨0⟩ ∧
    recargoMoraPredialUrbanoArt512 7 ⟨1000⟩ = ⟨100⟩ ∧
    recargoMoraPredialUrbanoArt512 12 ⟨1000⟩ = ⟨100⟩ ∧
    recargoMoraPredialUrbanoArt512 13 ⟨1000⟩ = ⟨0⟩ := by
  decide

example :
    baseNetaPredialRuralArt516 ⟨5000⟩ ⟨1200⟩ = ⟨3800⟩ ∧
    tarifaMinPredialRuralArt517 = ⟨25⟩ ∧
    tarifaMaxPredialRuralArt517 = ⟨300⟩ ∧
    tarifaPredialRuralValidaArt517 ⟨24⟩ = false ∧
    tarifaPredialRuralValidaArt517 ⟨25⟩ = true ∧
    tarifaPredialRuralValidaArt517 ⟨300⟩ = true ∧
    tarifaPredialRuralValidaArt517 ⟨301⟩ = false ∧
    valorImponibleAcumuladoRuralArt518 [⟨1000⟩, ⟨500⟩] ⟨200⟩ = ⟨1300⟩ ∧
    prorrateoCondominoRuralArt519 ⟨1000⟩ ⟨300⟩ ⟨1000⟩ true = ⟨300⟩ ∧
    topeExencionRuralSBUArt520 = ⟨15⟩ ∧
    exentoPredialRuralArt520 ⟨1500⟩ ⟨100⟩ false = true ∧
    exentoPredialRuralArt520 ⟨1501⟩ ⟨100⟩ false = false ∧
    baseExcluyendoMejorasRuralesArt520 ⟨5000⟩ ⟨500⟩ ⟨300⟩ = ⟨4200⟩ ∧
    minPlazoDeudaRuralAniosArt521 = ⟨3⟩ ∧
    topeDeduccionDeudaRuralBpsArt521 = ⟨5000⟩ ∧
    umbralPerdidaCalamidadRuralBpsArt521 = ⟨2000⟩ ∧
    plazoReclamoCalamidadRuralAniosArt521 = ⟨1⟩ ∧
    deduccionDeudaRuralArt521 ⟨4000⟩ ⟨10000⟩ ⟨3⟩ = ⟨0⟩ ∧
    deduccionDeudaRuralArt521 ⟨4000⟩ ⟨10000⟩ ⟨4⟩ = ⟨4000⟩ ∧
    deduccionDeudaRuralArt521 ⟨6000⟩ ⟨10000⟩ ⟨4⟩ = ⟨5000⟩ ∧
    aplicaRebajaCalamidadRuralArt521 ⟨2000⟩ ⟨1⟩ = false ∧
    aplicaRebajaCalamidadRuralArt521 ⟨2001⟩ ⟨1⟩ = true ∧
    aplicaRebajaCalamidadRuralArt521 ⟨2001⟩ ⟨2⟩ = false ∧
    periodoCatastralRuralAniosArt522 = ⟨2⟩ ∧
    actualizacionCatastralRuralBienalArt522 ⟨2⟩ = true ∧
    actualizacionCatastralRuralBienalArt522 ⟨3⟩ = false ∧
    diasAnticipacionDescuentoRuralArt523 = ⟨15⟩ ∧
    descuentoProntoPagoRuralBpsArt523 = ⟨1000⟩ ∧
    descuentoDividendoRuralArt523 1 ⟨14⟩ ⟨1000⟩ = ⟨0⟩ ∧
    descuentoDividendoRuralArt523 1 ⟨15⟩ ⟨1000⟩ = ⟨100⟩ ∧
    descuentoDividendoRuralArt523 2 ⟨15⟩ ⟨1000⟩ = ⟨100⟩ ∧
    descuentoDividendoRuralArt523 3 ⟨15⟩ ⟨1000⟩ = ⟨0⟩ ∧
    responsabilidadSolidariaRegistradorRuralArt524 true = true := by
  decide

example :
    multaMinValuadorRegistradorBpsArt525 = ⟨2500⟩ ∧
    multaMaxValuadorRegistradorBpsArt525 = ⟨12500⟩ ∧
    multaMinOmisionInformeBpsArt525 = ⟨1250⟩ ∧
    multaMaxOmisionInformeBpsArt525 = ⟨25000⟩ ∧
    multaValuadorORegistradorValidaArt525 ⟨2499⟩ = false ∧
    multaValuadorORegistradorValidaArt525 ⟨2500⟩ = true ∧
    multaValuadorORegistradorValidaArt525 ⟨12500⟩ = true ∧
    multaValuadorORegistradorValidaArt525 ⟨12501⟩ = false ∧
    multaOmisionInformeCatastralValidaArt525 ⟨1249⟩ = false ∧
    multaOmisionInformeCatastralValidaArt525 ⟨1250⟩ = true ∧
    multaOmisionInformeCatastralValidaArt525 ⟨25000⟩ = true ∧
    multaOmisionInformeCatastralValidaArt525 ⟨25001⟩ = false ∧
    plazoRemisionMensualCatastroDiasArt526 = ⟨10⟩ ∧
    remisionMensualRegistroEnPlazoArt526 ⟨0⟩ true = false ∧
    remisionMensualRegistroEnPlazoArt526 ⟨1⟩ true = true ∧
    remisionMensualRegistroEnPlazoArt526 ⟨10⟩ true = true ∧
    remisionMensualRegistroEnPlazoArt526 ⟨11⟩ true = false ∧
    autorizacionEscrituraPredialValidaArt526 true true = true ∧
    minAvaluoActualizadoBpsArt526_1 = ⟨7000⟩ ∧
    maxAvaluoActualizadoBpsArt526_1 = ⟨10000⟩ ∧
    plazoEntregaCertificadoDiasArt526_1 = ⟨5⟩ ∧
    plazoNotificacionSotCgeDiasArt526_1 = ⟨3⟩ ∧
    actualizacionAvaluoHipotecaVentaValidaArt526_1 ⟨10000⟩ ⟨5000⟩ ⟨6999⟩ = false ∧
    actualizacionAvaluoHipotecaVentaValidaArt526_1 ⟨10000⟩ ⟨5000⟩ ⟨7000⟩ = true ∧
    actualizacionAvaluoHipotecaVentaValidaArt526_1 ⟨10000⟩ ⟨5000⟩ ⟨10000⟩ = true ∧
    actualizacionAvaluoHipotecaVentaValidaArt526_1 ⟨10000⟩ ⟨5000⟩ ⟨10001⟩ = false ∧
    inscripcionPorVencimientoCertificadoArt526_1 ⟨5⟩ ⟨3⟩ = false ∧
    inscripcionPorVencimientoCertificadoArt526_1 ⟨6⟩ ⟨3⟩ = true ∧
    inscripcionPorVencimientoCertificadoArt526_1 ⟨6⟩ ⟨4⟩ = false ∧
    esActoObjetoAlcabalaArt527 .tituloTraslaticioOnerosoInmuebleOBuque = true ∧
    esActoObjetoAlcabalaArt527 .otroActoNoTraslaticio = false := by
  decide

end LeyesEc.Fase7B.NivelA.COOTAD.Bloque04
