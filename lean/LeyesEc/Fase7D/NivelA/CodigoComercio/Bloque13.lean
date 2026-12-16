import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque13

Formalización granular integral de las 97 unidades del Bloque13 del
**Código de Comercio** (`codigo-de-comercio`, Arts. 1262–1348 y Disposiciones
Generales, Transitoria, Derogatorias y Final):
- Fletamento e intercambio de aeronaves (Arts. 1262–1272)
- Prenda aeronáutica (Arts. 1273–1280) e hipoteca aeronáutica (Arts. 1281–1287, extinción 10 años)
- Embargo, embargo preventivo y privilegios sobre la aeronave (Arts. 1288–1297)
- Responsabilidad del transportador aéreo, protestas 7/14/21 días, transporte sucesivo y avería común (Arts. 1298–1312)
- Daños a terceros en la superficie, preferencia 50 % personas y abordaje aéreo (Arts. 1313–1328)
- Seguros aéreos obligatorios (Arts. 1329–1332)
- Transporte multimodal: documento negociable/no negociable, 90 días presunción de pérdida y prescripción 1 año (Arts. 1333–1348)
- Disposiciones Generales (1–3), Transitoria Primera (180 días), Derogatorias (1–5) y Final Única.

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque13

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-comercio"
def codigoPadre : String := "CodigoComercio"
def bloqueId : String := "Bloque13"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-1262", "art-1263", "art-1264", "art-1265", "art-1266", "art-1267", "art-1268", "art-1269"
  , "art-1270", "art-1271", "art-1272", "art-1273", "art-1274", "art-1275", "art-1276", "art-1277"
  , "art-1278", "art-1279", "art-1280", "art-1281", "art-1282", "art-1283", "art-1284", "art-1285"
  , "art-1286", "art-1287", "art-1288", "art-1289", "art-1290", "art-1291", "art-1292", "art-1293"
  , "art-1294", "art-1295", "art-1296", "art-1297", "art-1298", "art-1299", "art-1300", "art-1301"
  , "art-1302", "art-1303", "art-1304", "art-1305", "art-1306", "art-1307", "art-1308", "art-1309"
  , "art-1310", "art-1311", "art-1312", "art-1313", "art-1314", "art-1315", "art-1316", "art-1317"
  , "art-1318", "art-1319", "art-1320", "art-1321", "art-1322", "art-1323", "art-1324", "art-1325"
  , "art-1326", "art-1327", "art-1328", "art-1329", "art-1330", "art-1331", "art-1332", "art-1333"
  , "art-1334", "art-1335", "art-1336", "art-1337", "art-1338", "art-1339", "art-1340", "art-1341"
  , "art-1342", "art-1343", "art-1344", "art-1345", "art-1346", "art-1347", "art-1348"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda"
  , "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta"
  , "disposicion-derogatoria-quinta", "disposicion-final-unica"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ModalidadIntercambioAeronavesArt1269 where
  | arrendamientoReciproco
  | fletamentoReciproco
  deriving DecidableEq, Repr, BEq

inductive RegimenSupletorioPrendaArt1273 where
  | codigoComercio
  | prendaIndustrial
  | codigoCivilCompatible
  deriving DecidableEq, Repr, BEq

inductive BienPrendaAeronauticaArt1274 where
  | aeronave
  | motor
  | helice
  | parteORepuesto
  | inmuebleNoAeronautico
  deriving DecidableEq, Repr, BEq

structure InstrumentoHipotecaAeronauticaArt1282 where
  instrumentoPublicoOAutenticado : Bool
  inscritoRegistroAeronautico : Bool
  constanPartesContratantes : Bool
  constaMatricula : Bool
  constanSeguros : Bool
  constaImporteInteresPlazoLugar : Bool
  esHipotecaAbierta : Bool
  enConstruccion : Bool
  constaContratoConstruccionYEtapa : Bool
  inscritoSeccionEspecialConstruccion : Bool
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionHipotecaArt1287 where
  | perdidaODestruccionTotal
  | renunciaAcreedor
  | extincionObligacionPrincipal
  | adjudicacionRemateJudicial
  | transcursoPlazoSinRenovacion
  deriving DecidableEq, Repr, BEq

inductive CausalEmbargoPreventivoArt1290 where
  | creditoImpagoParaViaje
  | creditoVendedorPorIncumplimientoCompraventa
  | ejercicioDerechoRealSobreAeronave
  | creditoComunSinVinculoAeronautico
  deriving DecidableEq, Repr, BEq

inductive CreditoPrivilegiadoAeronaveArt1295 where
  | tasasExpensasJudicialesYConservacion
  | asistenciaOSalvamentoEnHipoteca
  | impuestosYTasasAeroportuariasYNavegacion
  | gastosComandanteUltimoViaje
  | salariosTripulacionUltimoViaje
  | creditoQuirografarioComun
  deriving DecidableEq, Repr, BEq

inductive FaseOperacionPasajeroArt1299 where
  | antesAbandonarTerminal
  | entreTerminalYAeronaveEmbarque
  | aBordoAeronave
  | entreAeronaveYTerminalDesembarque
  | fueraEnCiudad
  deriving DecidableEq, Repr, BEq

inductive ResultadoCulpaPerjudicadoArt1305 where
  | sinCulpaPerjudicado
  | culpaConcurrenteAtenuada
  | culpaExclusivaCesa
  deriving DecidableEq, Repr, BEq

inductive TipoReclamoTransporteArt1308 where
  | averiaPerdidaEquipaje
  | averiaPerdidaMercancias
  | retardoEntrega
  deriving DecidableEq, Repr, BEq

inductive CriterioDistribucionAbordajeArt1322 where
  | proporcionalGravedadCulpa
  | proporcionalValorActualAeronave
  deriving DecidableEq, Repr, BEq

inductive ModalidadTituloMultimodalArt1336 where
  | aLaOrdenPorEndoso
  | alPortadorSinEndoso
  deriving DecidableEq, Repr, BEq

structure DocumentoMultimodalArt1338 where
  naturalezaMarcasBultosYPeso : Bool
  estadoAparente : Bool
  nombreOperadorYEstablecimiento : Bool
  nombreExpedidor : Bool
  lugarYFechaCustodia : Bool
  lugarEntrega : Bool
  indicacionNegociabilidad : Bool
  lugarYFechaEmision : Bool
  firmaOperadorOAutorizado : Bool
  fleteOIndicacionPago : Bool
  itinerarioYModosConocidos : Bool
  datosCompatiblesConOrdenamiento : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales: Fletamento e Intercambio (Arts. 1262-1272)
-- ============================================================================

/-- Art. 1262 CCom: definición legal del contrato de fletamento aeronáutico. -/
def esContratoFletamentoValidoArt1262
    (poneCapacidadAeronave precioCierto conservaControlTripulacionYConduccion actividadAeronautica : Bool) : Bool :=
  poneCapacidadAeronave && precioCierto && conservaControlTripulacionYConduccion && actividadAeronautica

/-- Art. 1263 CCom: obligaciones esenciales del fletante. -/
def cumpleObligacionesFletanteArt1263
    (aeronaveEquipadaTripuladaYDocs estadoAeronavegabilidad cumpleViajesODisposicion afrontaGestionComercial : Bool) : Bool :=
  aeronaveEquipadaTripuladaYDocs && estadoAeronavegabilidad && cumpleViajesODisposicion && afrontaGestionComercial

/-- Art. 1264 CCom: obligaciones esenciales del fletador. -/
def cumpleObligacionesFletadorArt1264 (limitaUsoPrevisto pagaPrecioConvenio : Bool) : Bool :=
  limitaUsoPrevisto && pagaPrecioConvenio

/-- Art. 1265 CCom: solemnidad escrita y sujeción formal a la ley del lugar de celebración. -/
def formaFletamentoValidaArt1265 (constaPorEscrito cumpleLeyLugarCelebracion : Bool) : Bool :=
  constaPorEscrito && cumpleLeyLugarCelebracion

/-- Art. 1266 CCom: precio proporcional adicional en fletamento a tiempo por exceso sin culpa del fletante. -/
def debePrecioAdicionalExcesoFletamentoArt1266
    (esFletamentoATiempo excedioDuracionPactada culpaFletante : Bool) : Bool :=
  esFletamentoATiempo && excedioDuracionPactada && !culpaFletante

/-- Art. 1267 CCom: responsabilidad solidaria de fletante y fletador frente al usuario efectivo. -/
def responsabilidadSolidariaFletanteFletadorArt1267 (usuarioUtilizoEfectivamente : Bool) : Bool :=
  usuarioUtilizoEfectivamente

/-- Art. 1268 CCom: intercambio de aeronaves mediante utilización recíproca por dos o más explotadores. -/
def minExplotadoresIntercambioArt1268 : Nat := 2

def esIntercambioAeronavesArt1268 (numExplotadores : Nat) (utilizacionReciproca : Bool) : Bool :=
  decide (numExplotadores ≥ minExplotadoresIntercambioArt1268) && utilizacionReciproca

/-- Art. 1269 CCom: modalidades de intercambio y exigencia de forma escrita en todo caso. -/
def contratoIntercambioValidoArt1269 (_m : ModalidadIntercambioAeronavesArt1269) (constaPorEscrito : Bool) : Bool :=
  constaPorEscrito

/-- Art. 1270 CCom: inscripción obligatoria en el registro aeronáutico nacional cuando el intercambio es arrendamiento. -/
def intercambioArrendamientoInscritoArt1270
    (m : ModalidadIntercambioAeronavesArt1269) (inscritoRegistroAeronautico : Bool) : Bool :=
  match m with
  | .arrendamientoReciproco => inscritoRegistroAeronautico
  | .fletamentoReciproco => true

/-- Art. 1271 CCom: servicio programado de intercambio de una sola aeronave entre rutas con control operativo. -/
def cumpleServicioIntercambioProgramadoArt1271
    (mismaAeronaveYTripulacion uneRutasEnPuntoIntercambio bajoControlExplotadorAutorizado : Bool) : Bool :=
  mismaAeronaveYTripulacion && uneRutasEnPuntoIntercambio && bajoControlExplotadorAutorizado

/-- Art. 1272 CCom: operaciones de intercambio entre explotadores de dos Estados distintos. -/
def operacionIntercambioInternacionalPermitidaArt1272 (explotadoresAutorizados : Bool) : Bool :=
  explotadoresAutorizados

-- ============================================================================
-- 3. Prenda aeronáutica e hipoteca aeronáutica (Arts. 1273-1287)
-- ============================================================================

/-- Art. 1273 CCom: orden de prelación normativa para préstamo con prenda aeronáutica. -/
def regimenAplicablePrendaAeronauticaArt1273
    (contempladoCCom contempladoPrendaIndustrial oponeNaturalezaPrenda : Bool) : Option RegimenSupletorioPrendaArt1273 :=
  if contempladoCCom then some .codigoComercio
  else if contempladoPrendaIndustrial then some .prendaIndustrial
  else if !oponeNaturalezaPrenda then some .codigoCivilCompatible
  else none

/-- Art. 1274 CCom: bienes susceptibles de prenda aeronáutica. -/
def esSusceptiblePrendaAeronauticaArt1274 (b : BienPrendaAeronauticaArt1274) : Bool :=
  match b with
  | .inmuebleNoAeronautico => false
  | _ => true

/-- Art. 1275 CCom: constitución solemne, inscripción e inoponibilidad de transferencias sin consentimiento. -/
def prendaAeronauticaValidaYOponibleArt1275
    (instrumentoPublicoOAutenticado inscritaRegistroAeronautico transferenciaPosterior consentimientoAcreedor : Bool) : Bool :=
  instrumentoPublicoOAutenticado && inscritaRegistroAeronautico && (!transferenciaPosterior || consentimientoAcreedor)

/-- Art. 1276 CCom: conservación de posesión y uso por el deudor con responsabilidad de depositario y gastos. -/
def regimenPosesionDeudorPrendaArt1276
    (deudorConservaPosesionYUso asumeResponsabilidadDepositario asumeGastosMantenimiento : Bool) : Bool :=
  deudorConservaPosesionYUso && asumeResponsabilidadDepositario && asumeGastosMantenimiento

/-- Art. 1277 CCom: obligación de consignar datos de identificación y singularización de bienes pignorados. -/
def singularizacionPrendaCompletaArt1277 (identificaYSingularizaBienes : Bool) : Bool :=
  identificaYSingularizaBienes

/-- Art. 1278 CCom: alcance del privilegio especial sobre capital, intereses y gastos pactados. -/
def coberturaPrivilegioEspecialPrendaArt1278 (cubrePrincipalInteresesYGastos : Bool) : Bool :=
  cubrePrincipalInteresesYGastos

/-- Art. 1279 CCom: extensión de los derechos del acreedor prendario a indemnizaciones de seguros. -/
def extiendePrendaASeguroArt1279 (seguroSobreBienesPignorados : Bool) : Bool :=
  seguroSobreBienesPignorados

/-- Art. 1280 CCom: ejecución por Libro V COGEP; avalúo solo necesario si no consta en contrato. -/
def requiereAvaluoJudicialPrendaArt1280 (avaluoConsignadoEnContrato : Bool) : Bool :=
  !avaluoConsignadoEnContrato

def procedeRematePrendaArt1280 (incumplimientoPago cumpleCOGEPLibroV tieneAvaluoOAvaluoConsignado : Bool) : Bool :=
  incumplimientoPago && cumpleCOGEPLibroV && tieneAvaluoOAvaluoConsignado

/-- Art. 1281 CCom: susceptibilidad hipotecaria de aeronaves (en todo, parte o en construcción). -/
def aeronaveSusceptibleHipotecaArt1281 (esAeronaveOEnConstruccion : Bool) : Bool :=
  esAeronaveOEnConstruccion

/-- Art. 1282 CCom: validez formal y de contenido de la hipoteca aeronáutica y en construcción. -/
def hipotecaAeronauticaValidaArt1282 (h : InstrumentoHipotecaAeronauticaArt1282) : Bool :=
  let base :=
    h.instrumentoPublicoOAutenticado &&
    h.inscritoRegistroAeronautico &&
    h.constanPartesContratantes &&
    (h.constaImporteInteresPlazoLugar || h.esHipotecaAbierta)
  if h.enConstruccion then
    base && h.constaContratoConstruccionYEtapa && h.inscritoSeccionEspecialConstruccion
  else
    base && h.constaMatricula && h.constanSeguros

/-- Art. 1283 CCom: extensión supletoria a seguros y daños de terceros, y notificación a aseguradores. -/
def extensionHipotecaASeguroYDanosArt1283 (estipulacionEnContrario : Bool) : Bool :=
  !estipulacionEnContrario

def notificacionAseguradorHipotecaValidaArt1283 (entregoCopiaInstrumento dentroPlazoContratoOAutoridad : Bool) : Bool :=
  entregoCopiaInstrumento && dentroPlazoContratoOAutoridad

/-- Art. 1284 CCom: prohibición de traslado al extranjero para exportación sin consentimiento escrito del acreedor. -/
def trasladoExportacionAeronaveHipotecadaPermitidoArt1284
    (estaHipotecadaEnEcuador consentimientoEscritoAcreedor : Bool) : Bool :=
  !estaHipotecadaEnEcuador || consentimientoEscritoAcreedor

/-- Art. 1285 CCom: subsistencia de privilegio del acreedor hipotecario sobre seguro e indemnización por requisición. -/
def subsistePrivilegioHipotecaEnDestruccionORequisicionArt1285 (destruidaORequisada : Bool) : Bool :=
  destruidaORequisada

/-- Art. 1286 CCom: prelación inmediatamente después de créditos privilegiados del Título sobre otros privilegios. -/
def rangoPreferenciaHipotecaAeronauticaArt1286
    (hipotecaDebidamenteConstituida creditoPrivilegiadoDelTituloCubierto : Bool) : Bool :=
  hipotecaDebidamenteConstituida && creditoPrivilegiadoDelTituloCubierto

/-- Art. 1287 CCom: causales de extinción de la hipoteca aeronáutica y caducidad a los `10` años sin renovación. -/
def aniosVigenciaHipotecaSinRenovacionArt1287 : Anios := ⟨10⟩

def hipotecaAeronauticaExtinguidaArt1287
    (causal : CausalExtincionHipotecaArt1287) (aniosDesdeInscripcion : Anios) (renovada : Bool) : Bool :=
  match causal with
  | .transcursoPlazoSinRenovacion =>
      !renovada && decide (aniosDesdeInscripcion.valor ≥ aniosVigenciaHipotecaSinRenovacionArt1287.valor)
  | _ => true

-- ============================================================================
-- 4. Embargo y privilegios sobre la aeronave (Arts. 1288-1297)
-- ============================================================================

/-- Art. 1288 CCom: susceptibilidad de embargo de las aeronaves. -/
def aeronaveSusceptibleEmbargoArt1288 (esAeronave : Bool) : Bool :=
  esAeronave

/-- Art. 1289 CCom: preferencia de pago por anotación de embargo en registro aeronáutico salvo mejor derecho civil. -/
def preferenciaAnotacionEmbargoArt1289 (embargoAnotadoEnRegistro existeAcreedorMejorDerechoCivil : Bool) : Bool :=
  embargoAnotadoEnRegistro && !existeAcreedorMejorDerechoCivil

/-- Art. 1290 CCom: causales taxativas de embargo preventivo (inmovilización) de aeronave. -/
def procedeEmbargoPreventivoAeronaveArt1290
    (decretadoJuezCompetente : Bool) (causal : CausalEmbargoPreventivoArt1290) : Bool :=
  if !decretadoJuezCompetente then false
  else
    match causal with
    | .creditoComunSinVinculoAeronautico => false
    | _ => true

/-- Art. 1291 CCom: supletoriedad del Código Civil al embargo de aeronaves. -/
def aplicaCodigoCivilEmbargoAeronavesArt1291 (tieneDisposicionEspecificaCCom : Bool) : Bool :=
  !tieneDisposicionEspecificaCCom

/-- Art. 1292 CCom: supletoriedad de normativa civil sobre privilegios. -/
def aplicaNormativaCivilPrivilegiosArt1292 (reguladoEnTituloAeronautico : Bool) : Bool :=
  !reguladoEnTituloAeronautico

/-- Art. 1293 CCom: subsistencia del privilegio sobre remanente deteriorado aun cancelada la matrícula. -/
def privilegioSubsisteSobreRemanenteArt1293 (quedaRemanenteDelBien : Bool) : Bool :=
  quedaRemanenteDelBien

/-- Art. 1294 CCom: aplicación a aeronaves explotadas por no propietario salvo desposesión ilícita o mala fe. -/
def aplicaRegimenAExplotacionPorTerceroArt1294 (desposesionActoIlicito malaFeAcreedor : Bool) : Bool :=
  !desposesionActoIlicito && !malaFeAcreedor

/-- Art. 1295 CCom: créditos que gozan de privilegio sobre la aeronave. -/
def esCreditoPrivilegiadoAeronaveArt1295 (c : CreditoPrivilegiadoAeronaveArt1295) : Bool :=
  match c with
  | .creditoQuirografarioComun => false
  | _ => true

/-- Art. 1296 CCom: prelación entre viajes (último viaje prefiere a precedentes) y prorrata en igual categoría. -/
def prelacionCreditoPrivilegiadoArt1296
    (esUltimoViaje mismaCategoriaMismoViaje : Bool) : Bool :=
  esUltimoViaje || mismaCategoriaMismoViaje

/-- Art. 1297 CCom: objeto exclusivo de privilegios sobre aeronave/accesorios; excepción de carga y flete por salvamento. -/
def afectaCargaYFletePorPrivilegioArt1297 (gastosSalvamentoBeneficiaronCargaYFlete : Bool) : Bool :=
  gastosSalvamentoBeneficiaronCargaYFlete

-- ============================================================================
-- 5. Responsabilidad del transportador aéreo y avería común (Arts. 1298-1312)
-- ============================================================================

/-- Art. 1298 CCom: responsabilidad por muerte o lesiones del pasajero a bordo o en embarque/desembarque. -/
def responsablePorMuerteOLesionPasajeroArt1298 (siniestroABordoOEmbarqueODesembarque : Bool) : Bool :=
  siniestroABordoOEmbarqueODesembarque

/-- Art. 1299 CCom: delimitación de operaciones de embarque y desembarque entre terminal y aeronave. -/
def enOperacionEmbarqueODesembarqueArt1299 (f : FaseOperacionPasajeroArt1299) : Bool :=
  match f with
  | .entreTerminalYAeronaveEmbarque => true
  | .entreAeronaveYTerminalDesembarque => true
  | _ => false

/-- Art. 1300 CCom: responsabilidad por destrucción, pérdida o avería durante lapso bajo custodia aérea. -/
def responsablePorCargaOEquipajeArt1300 (danoDuranteCustodiaTransportador : Bool) : Bool :=
  danoDuranteCustodiaTransportador

/-- Art. 1301 CCom: exclusión de transporte fuera de aeropuerto salvo presunción iuris tantum por carga/entrega/trasbordo. -/
def presumeDanoEnTransporteAereoArt1301
    (fueraAeropuerto cumplimientoContratoAereoCargaEntregaTrasbordo pruebaEnContrario : Bool) : Bool :=
  if !fueraAeropuerto then true
  else cumplimientoContratoAereoCargaEntregaTrasbordo && !pruebaEnContrario

/-- Art. 1302 CCom: responsabilidad por retardo salvo caso fortuito o fuerza mayor comprobado. -/
def responsablePorRetardoAereoArt1302 (huboRetardo casoFortuitoOFuerzaMayorComprobado : Bool) : Bool :=
  huboRetardo && !casoFortuitoOFuerzaMayorComprobado

/-- Art. 1303 CCom: responsabilidad por actos de dependientes y personal en ejercicio de funciones. -/
def responsablePorDependientesArt1303 (actuoEnEjercicioFunciones : Bool) : Bool :=
  actuoEnEjercicioFunciones

/-- Art. 1304 CCom: causales taxativas de exoneración del transportador en personas, bienes y retardo. -/
def exoneradoTransportadorArt1304
    (esCargaOEquipaje esRetardo lesionOrganicaPasajero vicioPropioCarga hechoExclusivoTercero tomoMedidasOImposible : Bool) : Bool :=
  if esRetardo then tomoMedidasOImposible
  else if esCargaOEquipaje then vicioPropioCarga || (hechoExclusivoTercero && tomoMedidasOImposible)
  else lesionOrganicaPasajero || (hechoExclusivoTercero && tomoMedidasOImposible)

/-- Art. 1305 CCom: cesación o atenuación de responsabilidad por culpa del perjudicado. -/
def efectoCulpaPerjudicadoArt1305 (causoExclusivamente contribuyoACausar : Bool) : ResultadoCulpaPerjudicadoArt1305 :=
  if causoExclusivamente then .culpaExclusivaCesa
  else if contribuyoACausar then .culpaConcurrenteAtenuada
  else .sinCulpaPerjudicado

/-- Art. 1306 CCom: limitación de responsabilidad al monto regulatorio salvo estipulación de cantidad mayor. -/
def limiteResponsabilidadTransportadorArt1306
    (montoRegulatorio montoEstipulado : CentavosUSD) : CentavosUSD :=
  if montoEstipulado.valor > montoRegulatorio.valor then montoEstipulado
  else montoRegulatorio

/-- Art. 1307 CCom: extinción de acción por falta de protesta en plazo, salvo dolo del transportador. -/
def accionTransportadorSubsisteArt1307 (protestaOportuna doloTransportador : Bool) : Bool :=
  protestaOportuna || doloTransportador

/-- Art. 1308 CCom: plazos exactos de protesta escrita (`7` días equipaje, `14` mercancías, `21` retardo). -/
def plazoProtestaEquipajeDiasArt1308 : Dias := ⟨7⟩
def plazoProtestaMercanciasDiasArt1308 : Dias := ⟨14⟩
def plazoProtestaRetardoDiasArt1308 : Dias := ⟨21⟩

def protestaEnPlazoArt1308
    (tipo : TipoReclamoTransporteArt1308) (diasTranscurridos : Dias) (formaEscritaOReserva : Bool) : Bool :=
  if !formaEscritaOReserva then false
  else
    let lim :=
      match tipo with
      | .averiaPerdidaEquipaje => plazoProtestaEquipajeDiasArt1308.valor
      | .averiaPerdidaMercancias => plazoProtestaMercanciasDiasArt1308.valor
      | .retardoEntrega => plazoProtestaRetardoDiasArt1308.valor
    decide (diasTranscurridos.valor ≤ lim)

/-- Art. 1309 CCom: legitimación pasiva y solidaridad en transporte sucesivo de pasajeros y mercancías. -/
def reclamoTransporteSucesivoValidoArt1309
    (esMercancia transportadorDelTramo esPrimero esUltimo primeroAsumioTodoViaje : Bool) : Bool :=
  if !esMercancia then transportadorDelTramo || (esPrimero && primeroAsumioTodoViaje)
  else esPrimero || esUltimo || transportadorDelTramo

/-- Art. 1310 CCom: configuración y contribución proporcional en avería común aérea. -/
def configuraAveriaComunAereaArt1310
    (ordenComandante intencionalYRazonable conjurarPeligroComun obtuvoResultadoUtil : Bool) : Bool :=
  ordenComandante && intencionalYRazonable && conjurarPeligroComun && obtuvoResultadoUtil

/-- Art. 1311 CCom: responsabilidad solidaria cuando explotador y transportador son personas distintas. -/
def solidaridadExplotadorYTransportadorArt1311 (sonDistintasPersonas : Bool) : Bool :=
  sonDistintasPersonas

/-- Art. 1312 CCom: responsabilidad solidaria de fletante y fletador en transporte comercial de personas o cosas. -/
def solidaridadFletanteFletadorTransporteArt1312 (fletamentoTransporteComercial : Bool) : Bool :=
  fletamentoTransporteComercial

-- ============================================================================
-- 6. Daños a terceros en superficie, abordaje y seguros aéreos (Arts. 1313-1332)
-- ============================================================================

/-- Art. 1313 CCom: reparación de daños a terceros en superficie por aeronave en vuelo y exclusiones. -/
def aeronaveEnVueloArt1313 (inicioMovimientoPropioParaDespegue dejoDeMoverseAlFinalizar : Bool) : Bool :=
  inicioMovimientoPropioParaDespegue && !dejoDeMoverseAlFinalizar

def hayDerechoReparacionSuperficieArt1313
    (enVueloOCaidaDesdeAeronave consecuenciaDirecta meroPasoConObservanciaReglamentos : Bool) : Bool :=
  enVueloOCaidaDesdeAeronave && consecuenciaDirecta && !meroPasoConObservanciaReglamentos

/-- Art. 1314 CCom: culpa exclusiva o concurrente de la víctima en daños a terceros en superficie. -/
def efectoCulpaVictimaSuperficieArt1314 (culpaExclusivaVictima culpaConcurrente : Bool) : ResultadoCulpaPerjudicadoArt1305 :=
  if culpaExclusivaVictima then .culpaExclusivaCesa
  else if culpaConcurrente then .culpaConcurrenteAtenuada
  else .sinCulpaPerjudicado

/-- Art. 1315 CCom: responsabilidad ilimitada y solidaria por apoderamiento ilícito de aeronave. -/
def responsabilidadIlimitadaApoderamientoIlicitoArt1315 (apoderamientoIlicitoConDanos : Bool) : Bool :=
  apoderamientoIlicitoConDanos

/-- Art. 1316 CCom: exoneración durante privación de uso por acto de autoridad pública. -/
def exoneradoPorPrivacionAutoridadArt1316 (privadoUsoPorAutoridad danoDurantePrivacion : Bool) : Bool :=
  privadoUsoPorAutoridad && danoDurantePrivacion

/-- Art. 1317 CCom: determinación de cuantía por resolución de entidad rectora sin perjuicio del derecho. -/
def cuantiaIndemnizacionPorResolucionArt1317 (resolucionEntidadRectora : Bool) : Bool :=
  resolucionEntidadRectora

/-- Art. 1318 CCom: preferencia de indemnizaciones por daños a personas hasta la mitad (`50 %`, `5000` bps). -/
def preferenciaPersonasBpsArt1318 : PuntosBase := ⟨5000⟩

def montoPreferentePersonasArt1318 (fondoTotalADistribuir : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase fondoTotalADistribuir.valor preferenciaPersonasBpsArt1318⟩

/-- Art. 1319 CCom: solidaridad de fletante y fletador respecto a terceros en transporte comercial. -/
def solidaridadFletanteFletadorTercerosArt1319 (objetoTransporteComercial : Bool) : Bool :=
  objetoTransporteComercial

/-- Art. 1320 CCom: definición de abordaje aéreo entre `2` o más aeronaves en vuelo (con o sin colisión). -/
def minAeronavesAbordajeArt1320 : Nat := 2

def configuraAbordajeAereoArt1320 (numAeronavesEnVuelo : Nat) (colisionODanoEntreEllas : Bool) : Bool :=
  decide (numAeronavesEnVuelo ≥ minAeronavesAbordajeArt1320) && colisionODanoEntreEllas

/-- Art. 1321 CCom: culpa unilateral en abordaje y cese por fuerza mayor con debida diligencia. -/
def responsabilidadAbordajeCulpaUnicaArt1321
    (culpaAeronave casoFortuitoOFuerzaMayor proboDebidaDiligencia : Bool) : Bool :=
  culpaAeronave && !(casoFortuitoOFuerzaMayor && proboDebidaDiligencia)

/-- Art. 1322 CCom: criterio de distribución de responsabilidad en concurrencia de culpa en abordaje. -/
def criterioDistribucionAbordajeConcurrenteArt1322 (puedeDeterminarseGravedadCulpa : Bool) : CriterioDistribucionAbordajeArt1322 :=
  if puedeDeterminarseGravedadCulpa then .proporcionalGravedadCulpa
  else .proporcionalValorActualAeronave

/-- Art. 1323 CCom: solidaridad y derecho de repetición por excedente en abordaje concurrente. -/
def repeticionExcedenteAbordajeArt1323 (montoPagado cuotaPropia : CentavosUSD) : CentavosUSD :=
  if montoPagado.valor > cuotaPropia.valor then ⟨montoPagado.valor - cuotaPropia.valor⟩
  else ⟨0⟩

/-- Art. 1324 CCom: responsabilidad solidaria frente a terceros en superficie por abordaje de aeronaves. -/
def responsabilidadSolidariaAbordajeSuperficieArt1324 (numAeronavesEnAbordaje : Nat) (dentroLimitesRector : Bool) : Bool :=
  decide (numAeronavesEnAbordaje ≥ minAeronavesAbordajeArt1320) && dentroLimitesRector

/-- Art. 1325 CCom: derecho de repetición del explotador inocente o del corresponsable que pagó de más. -/
def montoRepeticionAbordajeArt1325
    (esInocente : Bool) (montoPagado cuotaPropia : CentavosUSD) : CentavosUSD :=
  if esInocente then montoPagado
  else if montoPagado.valor > cuotaPropia.valor then ⟨montoPagado.valor - cuotaPropia.valor⟩
  else ⟨0⟩

/-- Art. 1326 CCom: distribución en abordaje fortuito dentro de límites regulatorios y repetición del excedente. -/
def distribucionAbordajeFortuitoArt1326
    (pagado cuotaRegulatoria : CentavosUSD) : CentavosUSD :=
  if pagado.valor > cuotaRegulatoria.valor then ⟨pagado.valor - cuotaRegulatoria.valor⟩
  else ⟨0⟩

/-- Art. 1327 CCom: solidaridad del propietario como codeudor cuando falta inscripción del explotador en registro. -/
def propietarioCodeudorSolidarioArt1327 (esExplotadorInscritoEnRegistro : Bool) : Bool :=
  !esExplotadorInscritoEnRegistro

/-- Art. 1328 CCom: pérdida de límites/exclusiones de responsabilidad por dolo o hechos temerarios. -/
def puedeAmpararseEnLimiteResponsabilidadArt1328 (doloOHechoTemerarioExplotadorODependiente : Bool) : Bool :=
  !doloOHechoTemerarioExplotadorODependiente

/-- Art. 1329 CCom: objeto de los seguros aéreos sobre riesgos de navegación y daños a terceros. -/
def objetoSeguroAereoValidoArt1329 (cubreRiesgosNavegacionODanosTerceros : Bool) : Bool :=
  cubreRiesgosNavegacionODanosTerceros

/-- Art. 1330 CCom: contratación obligatoria de seguros aéreos según categoría y gravamen hipotecario. -/
def segurosAereosObligatoriosCompletosArt1330
    (seguroPasajerosYTripulantes seguroDanosTerceros seguroAeronaveOperativa esHipotecada seguroHipoteca : Bool) : Bool :=
  seguroPasajerosYTripulantes && seguroDanosTerceros && seguroAeronaveOperativa && (!esHipotecada || seguroHipoteca)

/-- Art. 1331 CCom: prohibición de circulación sin seguro vigente, salvo garantía equivalente extranjera autorizada. -/
def circulacionAeronaveAutorizadaArt1331
    (tieneSeguroVigente esExtranjera tieneGarantiaSustitutivaAutorizadaPorSuLey : Bool) : Bool :=
  tieneSeguroVigente || (esExtranjera && tieneGarantiaSustitutivaAutorizadaPorSuLey)

/-- Art. 1332 CCom: constancia de seguros y vencimientos en registro especial y certificado de seguros. -/
def registroSegurosAeronauticosCompletoArt1332
    (constaEnRegistroEspecial constaEnCertificadoSeguros constaFechaVencimiento : Bool) : Bool :=
  constaEnRegistroEspecial && constaEnCertificadoSeguros && constaFechaVencimiento

-- ============================================================================
-- 7. Transporte multimodal y Disposiciones finales (Arts. 1333-1348 y Disposiciones)
-- ============================================================================

/-- Art. 1333 CCom: definición de transporte multimodal por al menos `2` modos diferentes de transporte. -/
def minModosTransporteMultimodalArt1333 : Nat := 2

def esTransporteMultimodalArt1333 (modosDiferentes : Nat) (contratoCustodiaUnica : Bool) : Bool :=
  decide (modosDiferentes ≥ minModosTransporteMultimodalArt1333) && contratoCustodiaUnica

/-- Art. 1334 CCom: emisión y firma (manuscrita, mecánica o electrónica compatible) del documento multimodal. -/
def emisionDocumentoMultimodalValidaArt1334
    (tomoMercanciasBajoCustodia firmaOperadorOAutorizado medioCompatibleConLey : Bool) : Bool :=
  tomoMercanciasBajoCustodia && firmaOperadorOAutorizado && medioCompatibleConLey

/-- Art. 1335 CCom: documento no negociable emitido por medio mecánico si conviene el expedidor. -/
def documentoNoNegociableMecanicoValidoArt1335
    (convenioExpedidor entregaDocumentoLegibleConDatos : Bool) : Bool :=
  convenioExpedidor && entregaDocumentoLegibleConDatos

/-- Art. 1336 CCom: reglas del documento multimodal negociable (endoso, portador, juego de originales y copias). -/
def documentoNegociableMultimodalValidoArt1336
    (modalidad : ModalidadTituloMultimodalArt1336) (tieneEndosoSiOrden indicaNumOriginales copiasConLeyendaNoNegociable : Bool) : Bool :=
  indicaNumOriginales && copiasConLeyendaNoNegociable &&
  match modalidad with
  | .aLaOrdenPorEndoso => tieneEndosoSiOrden
  | .alPortadorSinEndoso => true

/-- Art. 1337 CCom: mención obligatoria del consignatario en documento multimodal no negociable. -/
def documentoNoNegociableConConsignatarioArt1337 (esNegociable mencionaNombreConsignatario : Bool) : Bool :=
  esNegociable || mencionaNombreConsignatario

/-- Art. 1338 CCom: datos mínimos requeridos en el documento de transporte multimodal. -/
def documentoMultimodalCompletoArt1338 (d : DocumentoMultimodalArt1338) : Bool :=
  d.naturalezaMarcasBultosYPeso && d.estadoAparente && d.nombreOperadorYEstablecimiento &&
  d.nombreExpedidor && d.lugarYFechaCustodia && d.lugarEntrega &&
  d.indicacionNegociabilidad && d.lugarYFechaEmision && d.firmaOperadorOAutorizado &&
  d.fleteOIndicacionPago && d.itinerarioYModosConocidos && d.datosCompatiblesConOrdenamiento

/-- Art. 1339 CCom: presunción de buen estado aparente si no se hace constar en el documento. -/
def presumeBuenEstadoAparenteArt1339 (hizoConstarEstadoAparente : Bool) : Bool :=
  !hizoConstarEstadoAparente

/-- Art. 1340 CCom: presunción iuris tantum de custodia conforme a descripción del documento multimodal. -/
def presumeCustodiaSegunDocumentoArt1340 (constaEnDocumento pruebaEnContrario : Bool) : Bool :=
  constaEnDocumento && !pruebaEnContrario

/-- Art. 1341 CCom: período de responsabilidad del operador multimodal (desde custodia hasta entrega). -/
def enPeriodoResponsabilidadMultimodalArt1341 (bajoCustodia yaEntregada : Bool) : Bool :=
  bajoCustodia && !yaEntregada

/-- Art. 1342 CCom: responsabilidad del operador multimodal por empleados, agentes y terceros auxiliares. -/
def operadorResponsablePorAuxiliaresArt1342 (actuoEnFuncionesOCumplimientoContrato : Bool) : Bool :=
  actuoEnFuncionesOCumplimientoContrato

/-- Art. 1343 CCom: responsabilidad por pérdida, daño o retraso salvo prueba de adopción de todas las medidas/protocolos. -/
def operadorMultimodalResponsableArt1343
    (hechoBajoCustodia proboAdopcionTodasMedidasYProtocolos : Bool) : Bool :=
  hechoBajoCustodia && !proboAdopcionTodasMedidasYProtocolos

/-- Art. 1344 CCom: retraso en entrega y presunción de pérdida tras `90` días calendario desde fecha de entrega. -/
def diasPresuncionPerdidaMultimodalArt1344 : Dias := ⟨90⟩

def puedeConsiderarseMercanciaPerdidaArt1344
    (diasDesdeFechaEntrega : Dias) (existePruebaEnContrario : Bool) : Bool :=
  !existePruebaEnContrario && decide (diasDesdeFechaEntrega.valor > diasPresuncionPerdidaMultimodalArt1344.valor)

/-- Art. 1345 CCom: pérdida de limitación de responsabilidad por acción/omisión dolosa o temeraria a sabiendas. -/
def pierdeLimiteResponsabilidadMultimodalArt1345 (accionConIntencionOTemerariaASabiendas : Bool) : Bool :=
  accionConIntencionOTemerariaASabiendas

/-- Art. 1346 CCom: remisión a normas comunitarias andinas o instrumentos internacionales vigentes para límites. -/
def fuenteLimitesResponsabilidadMultimodalArt1346 (normaAndinaOInstrumentoVigenteEcuador : Bool) : Bool :=
  normaAndinaOInstrumentoVigenteEcuador

/-- Art. 1347 CCom: responsabilidad del expedidor y sus empleados/agentes por culpa o negligencia. -/
def expedidorResponsablePorCulpaArt1347 (culpaONegligenciaExpedidorOAgente : Bool) : Bool :=
  culpaONegligenciaExpedidorOAgente

/-- Art. 1348 CCom: prescripción de `1` año para toda acción de transporte multimodal sin proceso judicial/arbitral. -/
def plazoPrescripcionMultimodalAniosArt1348 : Anios := ⟨1⟩

def accionMultimodalPrescritaArt1348
    (aniosDesdeEntregaOFechaDebida : Anios) (inicioProcedimientoJudicialOArbitral : Bool) : Bool :=
  !inicioProcedimientoJudicialOArbitral &&
  decide (aniosDesdeEntregaOFechaDebida.valor ≥ plazoPrescripcionMultimodalAniosArt1348.valor)

/-- Disposición General Primera CCom: herramienta digital del SRI para verificar factura electrónica negociable. -/
def herramientaVerificacionFacturaNegociableDG1 (esFacturaElectronicaNegociable disponibleEnPortalSRI : Bool) : Bool :=
  esFacturaElectronicaNegociable && disponibleEnPortalSRI

/-- Disposición General Segunda CCom: vigencia de matrículas de comercio obtenidas antes de publicación del Código. -/
def matriculaComercioAnteriorVigenteDG2 (obtenidaAntesPublicacionRO : Bool) : Bool :=
  obtenidaAntesPublicacionRO

/-- Disposición General Tercera CCom: prohibición de ejecutar obligaciones contrarias al ordenamiento ecuatoriano. -/
def obligacionEjecutableEnEcuadorDG3 (contradiceOrdenamientoEcuatoriano : Bool) : Bool :=
  !contradiceOrdenamientoEcuatoriano

/-- Disposición Transitoria Primera CCom: plazo de `180` días desde publicación para implementar plataformas digitales. -/
def plazoPlataformaFacturaNegociableDiasDT1 : Dias := ⟨180⟩

def implementacionPlataformaEnPlazoDT1 (diasDesdePublicacionRO : Dias) : Bool :=
  decide (diasDesdePublicacionRO.valor ≤ plazoPlataformaFacturaNegociableDiasDT1.valor)

/-- Disposición Derogatoria Cuarta CCom: ultractividad de D.S. 3121 para contratos de leasing celebrados antes. -/
def aplicaDecreto3121ALeasingDT4 (celebradoAntesVigencia sigueEnEjecucionSinTerminar : Bool) : Bool :=
  celebradoAntesVigencia && sigueEnEjecucionSinTerminar

-- ============================================================================
-- 8. Clasificación 100 % exhaustiva del Bloque13 (97/97 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-1262", categoria := .definicion, resumen := "Definición del contrato de fletamento aeronáutico.", funcionesAsociadas := ["esContratoFletamentoValidoArt1262"] }
  , { unidadId := "art-1263", categoria := .regla_determinista, resumen := "Obligaciones del fletante (aeronavegabilidad, viaje y gestión comercial).", funcionesAsociadas := ["cumpleObligacionesFletanteArt1263"] }
  , { unidadId := "art-1264", categoria := .regla_determinista, resumen := "Obligaciones del fletador (uso previsto y pago del precio).", funcionesAsociadas := ["cumpleObligacionesFletadorArt1264"] }
  , { unidadId := "art-1265", categoria := .regla_determinista, resumen := "Forma escrita del fletamento y sujeción a ley del lugar de celebración.", funcionesAsociadas := ["formaFletamentoValidaArt1265"] }
  , { unidadId := "art-1266", categoria := .regla_determinista, resumen := "Precio proporcional adicional por exceso de duración sin culpa del fletante.", funcionesAsociadas := ["debePrecioAdicionalExcesoFletamentoArt1266"] }
  , { unidadId := "art-1267", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de fletante y fletador frente al usuario efectivo.", funcionesAsociadas := ["responsabilidadSolidariaFletanteFletadorArt1267"] }
  , { unidadId := "art-1268", categoria := .definicion, resumen := "Definición de intercambio recíproco de aeronaves entre dos o más explotadores.", funcionesAsociadas := ["minExplotadoresIntercambioArt1268", "esIntercambioAeronavesArt1268"] }
  , { unidadId := "art-1269", categoria := .regla_determinista, resumen := "Modalidades de arrendamiento o fletamento recíproco por escrito.", funcionesAsociadas := ["ModalidadIntercambioAeronavesArt1269", "contratoIntercambioValidoArt1269"] }
  , { unidadId := "art-1270", categoria := .regla_determinista, resumen := "Inscripción en registro aeronáutico nacional cuando el intercambio es arrendamiento.", funcionesAsociadas := ["intercambioArrendamientoInscritoArt1270"] }
  , { unidadId := "art-1271", categoria := .definicion, resumen := "Concepto operativo de servicio programado en punto de intercambio.", funcionesAsociadas := ["cumpleServicioIntercambioProgramadoArt1271"] }
  , { unidadId := "art-1272", categoria := .regla_determinista, resumen := "Posibilidad de operaciones de intercambio entre explotadores de dos Estados.", funcionesAsociadas := ["operacionIntercambioInternacionalPermitidaArt1272"] }
  , { unidadId := "art-1273", categoria := .regla_derrotable, resumen := "Prelación normativa de la prenda aeronáutica (CCom, prenda industrial y CC).", funcionesAsociadas := ["RegimenSupletorioPrendaArt1273", "regimenAplicablePrendaAeronauticaArt1273"] }
  , { unidadId := "art-1274", categoria := .regla_determinista, resumen := "Bienes susceptibles de prenda aeronáutica (aeronaves, motores, hélices, partes y repuestos).", funcionesAsociadas := ["BienPrendaAeronauticaArt1274", "esSusceptiblePrendaAeronauticaArt1274"] }
  , { unidadId := "art-1275", categoria := .regla_derrotable, resumen := "Solemnidad, inscripción e inoponibilidad de transferencias sin consentimiento del acreedor.", funcionesAsociadas := ["prendaAeronauticaValidaYOponibleArt1275"] }
  , { unidadId := "art-1276", categoria := .regla_determinista, resumen := "Posesión y uso por el deudor con responsabilidad de depositario y gastos a su cargo.", funcionesAsociadas := ["regimenPosesionDeudorPrendaArt1276"] }
  , { unidadId := "art-1277", categoria := .regla_determinista, resumen := "Consignación obligatoria de datos de identificación y singularización de bienes.", funcionesAsociadas := ["singularizacionPrendaCompletaArt1277"] }
  , { unidadId := "art-1278", categoria := .regla_determinista, resumen := "Privilegio especial prendario sobre préstamo, intereses y gastos.", funcionesAsociadas := ["coberturaPrivilegioEspecialPrendaArt1278"] }
  , { unidadId := "art-1279", categoria := .regla_determinista, resumen := "Extensión de derechos prendarios a indemnizaciones de seguros.", funcionesAsociadas := ["extiendePrendaASeguroArt1279"] }
  , { unidadId := "art-1280", categoria := .regla_derrotable, resumen := "Ejecución de prenda aeronáutica por Libro V COGEP y remate con avalúo supletorio.", funcionesAsociadas := ["requiereAvaluoJudicialPrendaArt1280", "procedeRematePrendaArt1280"] }
  , { unidadId := "art-1281", categoria := .regla_determinista, resumen := "Susceptibilidad de hipoteca de aeronaves en todo, en parte y en construcción.", funcionesAsociadas := ["aeronaveSusceptibleHipotecaArt1281"] }
  , { unidadId := "art-1282", categoria := .regla_mixta, resumen := "Requisitos de constitución e inscripción de hipoteca aeronáutica y en construcción.", funcionesAsociadas := ["InstrumentoHipotecaAeronauticaArt1282", "hipotecaAeronauticaValidaArt1282"] }
  , { unidadId := "art-1283", categoria := .regla_derrotable, resumen := "Extensión supletoria a seguros/indemnizaciones y notificación a aseguradores.", funcionesAsociadas := ["extensionHipotecaASeguroYDanosArt1283", "notificacionAseguradorHipotecaValidaArt1283"] }
  , { unidadId := "art-1284", categoria := .regla_determinista, resumen := "Prohibición de traslado de aeronave hipotecada al extranjero sin consentimiento escrito.", funcionesAsociadas := ["trasladoExportacionAeronaveHipotecadaPermitidoArt1284"] }
  , { unidadId := "art-1285", categoria := .regla_determinista, resumen := "Privilegio hipotecario sobre seguro e indemnización por destrucción o requisición.", funcionesAsociadas := ["subsistePrivilegioHipotecaEnDestruccionORequisicionArt1285"] }
  , { unidadId := "art-1286", categoria := .regla_determinista, resumen := "Preferencia hipotecaria inmediatamente después de créditos privilegiados del Título.", funcionesAsociadas := ["rangoPreferenciaHipotecaAeronauticaArt1286"] }
  , { unidadId := "art-1287", categoria := .regla_determinista, resumen := "Causales de extinción de hipoteca aeronáutica y caducidad a 10 años sin renovación.", funcionesAsociadas := ["CausalExtincionHipotecaArt1287", "aniosVigenciaHipotecaSinRenovacionArt1287", "hipotecaAeronauticaExtinguidaArt1287"] }
  , { unidadId := "art-1288", categoria := .regla_determinista, resumen := "Susceptibilidad de embargo de las aeronaves.", funcionesAsociadas := ["aeronaveSusceptibleEmbargoArt1288"] }
  , { unidadId := "art-1289", categoria := .regla_derrotable, resumen := "Preferencia registral de anotación de embargo salvo mejor derecho civil.", funcionesAsociadas := ["preferenciaAnotacionEmbargoArt1289"] }
  , { unidadId := "art-1290", categoria := .regla_determinista, resumen := "Causales taxativas de embargo preventivo (inmovilización) de aeronaves.", funcionesAsociadas := ["CausalEmbargoPreventivoArt1290", "procedeEmbargoPreventivoAeronaveArt1290"] }
  , { unidadId := "art-1291", categoria := .regla_derrotable, resumen := "Aplicación supletoria del Código Civil al embargo de aeronaves.", funcionesAsociadas := ["aplicaCodigoCivilEmbargoAeronavesArt1291"] }
  , { unidadId := "art-1292", categoria := .regla_derrotable, resumen := "Aplicación supletoria de normativa civil sobre privilegios.", funcionesAsociadas := ["aplicaNormativaCivilPrivilegiosArt1292"] }
  , { unidadId := "art-1293", categoria := .regla_determinista, resumen := "Subsistencia del privilegio sobre lo que quedare tras deterioro aun cancelada matrícula.", funcionesAsociadas := ["privilegioSubsisteSobreRemanenteArt1293"] }
  , { unidadId := "art-1294", categoria := .regla_derrotable, resumen := "Extensión a explotación por no propietario salvo desposesión ilícita o mala fe.", funcionesAsociadas := ["aplicaRegimenAExplotacionPorTerceroArt1294"] }
  , { unidadId := "art-1295", categoria := .regla_determinista, resumen := "Enumeración taxativa de créditos privilegiados sobre la aeronave.", funcionesAsociadas := ["CreditoPrivilegiadoAeronaveArt1295", "esCreditoPrivilegiadoAeronaveArt1295"] }
  , { unidadId := "art-1296", categoria := .regla_determinista, resumen := "Prelación de créditos del último viaje y prorrata dentro de igual categoría.", funcionesAsociadas := ["prelacionCreditoPrivilegiadoArt1296"] }
  , { unidadId := "art-1297", categoria := .regla_derrotable, resumen := "Ejercicio exclusivo sobre aeronave/accesorios; excepción carga/flete por salvamento.", funcionesAsociadas := ["afectaCargaYFletePorPrivilegioArt1297"] }
  , { unidadId := "art-1298", categoria := .regla_determinista, resumen := "Responsabilidad por muerte o lesiones del pasajero a bordo o en embarque/desembarque.", funcionesAsociadas := ["responsablePorMuerteOLesionPasajeroArt1298"] }
  , { unidadId := "art-1299", categoria := .definicion, resumen := "Definición de operaciones de embarque y desembarque en aeropuertos.", funcionesAsociadas := ["FaseOperacionPasajeroArt1299", "enOperacionEmbarqueODesembarqueArt1299"] }
  , { unidadId := "art-1300", categoria := .regla_determinista, resumen := "Responsabilidad por daños a equipajes, objetos de mano y mercancías bajo custodia.", funcionesAsociadas := ["responsablePorCargaOEquipajeArt1300"] }
  , { unidadId := "art-1301", categoria := .regla_derrotable, resumen := "Exclusión de transporte extraportuario salvo presunción iuris tantum por carga/trasbordo.", funcionesAsociadas := ["presumeDanoEnTransporteAereoArt1301"] }
  , { unidadId := "art-1302", categoria := .regla_derrotable, resumen := "Responsabilidad por retardo salvo caso fortuito o fuerza mayor comprobado.", funcionesAsociadas := ["responsablePorRetardoAereoArt1302"] }
  , { unidadId := "art-1303", categoria := .regla_determinista, resumen := "Responsabilidad del transportador por actos de dependientes en ejercicio de funciones.", funcionesAsociadas := ["responsablePorDependientesArt1303"] }
  , { unidadId := "art-1304", categoria := .regla_derrotable, resumen := "Causales de exoneración en transporte de personas, carga y retardo.", funcionesAsociadas := ["exoneradoTransportadorArt1304"] }
  , { unidadId := "art-1305", categoria := .regla_derrotable, resumen := "Cesación o atenuación de responsabilidad por culpa del perjudicado.", funcionesAsociadas := ["ResultadoCulpaPerjudicadoArt1305", "efectoCulpaPerjudicadoArt1305"] }
  , { unidadId := "art-1306", categoria := .regla_derrotable, resumen := "Limitación de responsabilidad a montos regulatorios salvo estipulación mayor.", funcionesAsociadas := ["limiteResponsabilidadTransportadorArt1306"] }
  , { unidadId := "art-1307", categoria := .regla_derrotable, resumen := "Caducidad de acción por falta de protesta en plazo, salvo dolo del transportador.", funcionesAsociadas := ["accionTransportadorSubsisteArt1307"] }
  , { unidadId := "art-1308", categoria := .regla_determinista, resumen := "Plazos de protesta escrita: 7 días equipajes, 14 días mercancías y 21 días retardo.", funcionesAsociadas := ["TipoReclamoTransporteArt1308", "plazoProtestaEquipajeDiasArt1308", "plazoProtestaMercanciasDiasArt1308", "plazoProtestaRetardoDiasArt1308", "protestaEnPlazoArt1308"] }
  , { unidadId := "art-1309", categoria := .regla_mixta, resumen := "Reclamo y solidaridad en transporte aéreo sucesivo de pasajeros y mercancías.", funcionesAsociadas := ["reclamoTransporteSucesivoValidoArt1309"] }
  , { unidadId := "art-1310", categoria := .regla_determinista, resumen := "Avería común aérea por echazón o daños/gastos intencionales ante peligro grave.", funcionesAsociadas := ["configuraAveriaComunAereaArt1310"] }
  , { unidadId := "art-1311", categoria := .regla_determinista, resumen := "Solidaridad entre explotador y transportador cuando son personas distintas.", funcionesAsociadas := ["solidaridadExplotadorYTransportadorArt1311"] }
  , { unidadId := "art-1312", categoria := .regla_determinista, resumen := "Solidaridad de fletante y fletador en fletamento de transporte comercial.", funcionesAsociadas := ["solidaridadFletanteFletadorTransporteArt1312"] }
  , { unidadId := "art-1313", categoria := .regla_mixta, resumen := "Daños a terceros en superficie por aeronave en vuelo o caída de objetos y exclusiones.", funcionesAsociadas := ["aeronaveEnVueloArt1313", "hayDerechoReparacionSuperficieArt1313"] }
  , { unidadId := "art-1314", categoria := .regla_derrotable, resumen := "Exclusión o reducción proporcional de indemnización por culpa de la víctima.", funcionesAsociadas := ["efectoCulpaVictimaSuperficieArt1314"] }
  , { unidadId := "art-1315", categoria := .regla_determinista, resumen := "Responsabilidad ilimitada y solidaria en apoderamiento ilícito de aeronave.", funcionesAsociadas := ["responsabilidadIlimitadaApoderamientoIlicitoArt1315"] }
  , { unidadId := "art-1316", categoria := .regla_determinista, resumen := "Exoneración durante privación de uso por acto de autoridad pública.", funcionesAsociadas := ["exoneradoPorPrivacionAutoridadArt1316"] }
  , { unidadId := "art-1317", categoria := .regla_determinista, resumen := "Determinación de cuantía indemnizatoria mediante resolución de entidad rectora.", funcionesAsociadas := ["cuantiaIndemnizacionPorResolucionArt1317"] }
  , { unidadId := "art-1318", categoria := .regla_determinista, resumen := "Preferencia de daños a personas hasta el 50 % del total y prorrateo del remanente.", funcionesAsociadas := ["preferenciaPersonasBpsArt1318", "montoPreferentePersonasArt1318"] }
  , { unidadId := "art-1319", categoria := .regla_determinista, resumen := "Solidaridad de fletante y fletador por daños a terceros en transporte comercial.", funcionesAsociadas := ["solidaridadFletanteFletadorTercerosArt1319"] }
  , { unidadId := "art-1320", categoria := .definicion, resumen := "Definición de abordaje aéreo entre dos o más aeronaves en vuelo.", funcionesAsociadas := ["minAeronavesAbordajeArt1320", "configuraAbordajeAereoArt1320"] }
  , { unidadId := "art-1321", categoria := .regla_derrotable, resumen := "Responsabilidad por culpa unilateral en abordaje y exoneración por fuerza mayor.", funcionesAsociadas := ["responsabilidadAbordajeCulpaUnicaArt1321"] }
  , { unidadId := "art-1322", categoria := .regla_mixta, resumen := "Distribución de responsabilidad en abordaje con concurrencia de culpa o valor actual.", funcionesAsociadas := ["CriterioDistribucionAbordajeArt1322", "criterioDistribucionAbordajeConcurrenteArt1322"] }
  , { unidadId := "art-1323", categoria := .regla_determinista, resumen := "Solidaridad en abordaje concurrente y repetición por el excedente pagado.", funcionesAsociadas := ["repeticionExcedenteAbordajeArt1323"] }
  , { unidadId := "art-1324", categoria := .regla_determinista, resumen := "Responsabilidad solidaria frente a terceros en superficie por abordaje aéreo.", funcionesAsociadas := ["responsabilidadSolidariaAbordajeSuperficieArt1324"] }
  , { unidadId := "art-1325", categoria := .regla_determinista, resumen := "Derecho de repetición del explotador inocente o del que pagó en exceso.", funcionesAsociadas := ["montoRepeticionAbordajeArt1325"] }
  , { unidadId := "art-1326", categoria := .regla_determinista, resumen := "Abordaje por caso fortuito o fuerza mayor dentro de límites y repetición del excedente.", funcionesAsociadas := ["distribucionAbordajeFortuitoArt1326"] }
  , { unidadId := "art-1327", categoria := .regla_determinista, resumen := "Codeudor solidario del propietario por falta de inscripción del explotador.", funcionesAsociadas := ["propietarioCodeudorSolidarioArt1327"] }
  , { unidadId := "art-1328", categoria := .regla_determinista, resumen := "Pérdida de limitación de responsabilidad por dolo o hechos temerarios.", funcionesAsociadas := ["puedeAmpararseEnLimiteResponsabilidadArt1328"] }
  , { unidadId := "art-1329", categoria := .definicion, resumen := "Objeto de los seguros aéreos de navegación y daños a terceros.", funcionesAsociadas := ["objetoSeguroAereoValidoArt1329"] }
  , { unidadId := "art-1330", categoria := .regla_determinista, resumen := "Contratación obligatoria de seguros aéreos para pasajeros, terceros, aeronave e hipoteca.", funcionesAsociadas := ["segurosAereosObligatoriosCompletosArt1330"] }
  , { unidadId := "art-1331", categoria := .regla_derrotable, resumen := "Prohibición de circular sin seguro vigente o garantía extranjera autorizada.", funcionesAsociadas := ["circulacionAeronaveAutorizadaArt1331"] }
  , { unidadId := "art-1332", categoria := .regla_determinista, resumen := "Constancia de seguros y vencimientos en registro especial y certificado.", funcionesAsociadas := ["registroSegurosAeronauticosCompletoArt1332"] }
  , { unidadId := "art-1333", categoria := .definicion, resumen := "Definiciones legales del transporte multimodal (mínimo 2 modos diferentes).", funcionesAsociadas := ["minModosTransporteMultimodalArt1333", "esTransporteMultimodalArt1333"] }
  , { unidadId := "art-1334", categoria := .regla_determinista, resumen := "Emisión y firma del documento de transporte multimodal negociable o no negociable.", funcionesAsociadas := ["emisionDocumentoMultimodalValidaArt1334"] }
  , { unidadId := "art-1335", categoria := .regla_determinista, resumen := "Documento no negociable emitido por medio mecánico con entrega legible al expedidor.", funcionesAsociadas := ["documentoNoNegociableMecanicoValidoArt1335"] }
  , { unidadId := "art-1336", categoria := .regla_determinista, resumen := "Reglas de transferencia, juego de originales y copias en documento multimodal negociable.", funcionesAsociadas := ["ModalidadTituloMultimodalArt1336", "documentoNegociableMultimodalValidoArt1336"] }
  , { unidadId := "art-1337", categoria := .regla_determinista, resumen := "Mención obligatoria del consignatario en documento multimodal no negociable.", funcionesAsociadas := ["documentoNoNegociableConConsignatarioArt1337"] }
  , { unidadId := "art-1338", categoria := .regla_determinista, resumen := "Requisitos de contenido obligatorio del documento de transporte multimodal.", funcionesAsociadas := ["DocumentoMultimodalArt1338", "documentoMultimodalCompletoArt1338"] }
  , { unidadId := "art-1339", categoria := .regla_determinista, resumen := "Presunción de buen estado aparente por omisión de constancia en documento multimodal.", funcionesAsociadas := ["presumeBuenEstadoAparenteArt1339"] }
  , { unidadId := "art-1340", categoria := .regla_derrotable, resumen := "Presunción salvo prueba en contrario de custodia conforme a descripción documental.", funcionesAsociadas := ["presumeCustodiaSegunDocumentoArt1340"] }
  , { unidadId := "art-1341", categoria := .regla_determinista, resumen := "Período de responsabilidad multimodal desde toma en custodia hasta entrega.", funcionesAsociadas := ["enPeriodoResponsabilidadMultimodalArt1341"] }
  , { unidadId := "art-1342", categoria := .regla_determinista, resumen := "Responsabilidad del operador multimodal por actos u omisiones de empleados y auxiliares.", funcionesAsociadas := ["operadorResponsablePorAuxiliaresArt1342"] }
  , { unidadId := "art-1343", categoria := .regla_derrotable, resumen := "Responsabilidad por pérdida, daño o retraso salvo prueba de adopción de todas las medidas.", funcionesAsociadas := ["operadorMultimodalResponsableArt1343"] }
  , { unidadId := "art-1344", categoria := .regla_mixta, resumen := "Retraso en entrega y presunción de pérdida tras 90 días calendario desde fecha debida.", funcionesAsociadas := ["diasPresuncionPerdidaMultimodalArt1344", "puedeConsiderarseMercanciaPerdidaArt1344"] }
  , { unidadId := "art-1345", categoria := .regla_determinista, resumen := "Pérdida de limitación de responsabilidad por dolo o temeridad a sabiendas.", funcionesAsociadas := ["pierdeLimiteResponsabilidadMultimodalArt1345"] }
  , { unidadId := "art-1346", categoria := .regla_determinista, resumen := "Aplicación de normas andinas e instrumentos internacionales a límites multimodales.", funcionesAsociadas := ["fuenteLimitesResponsabilidadMultimodalArt1346"] }
  , { unidadId := "art-1347", categoria := .regla_determinista, resumen := "Responsabilidad del expedidor y sus agentes por culpa o negligencia.", funcionesAsociadas := ["expedidorResponsablePorCulpaArt1347"] }
  , { unidadId := "art-1348", categoria := .regla_determinista, resumen := "Prescripción anual (1 año) de acciones de transporte multimodal sin proceso iniciado.", funcionesAsociadas := ["plazoPrescripcionMultimodalAniosArt1348", "accionMultimodalPrescritaArt1348"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Herramienta digital del SRI para verificar factura electrónica negociable.", funcionesAsociadas := ["herramientaVerificacionFacturaNegociableDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Vigencia de matrículas de comercio anteriores a la publicación del Código.", funcionesAsociadas := ["matriculaComercioAnteriorVigenteDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Prohibición de ejecutar obligaciones contrarias al ordenamiento jurídico ecuatoriano.", funcionesAsociadas := ["obligacionEjecutableEnEcuadorDG3"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Plazo de 180 días para implementación tributaria de plataformas de facturas negociables.", funcionesAsociadas := ["plazoPlataformaFacturaNegociableDiasDT1", "implementacionPlataformaEnPlazoDT1"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa, resumen := "Derogación expresa de la Codificación del Código de Comercio de 1960.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa, resumen := "Derogación expresa de los Títulos IX, X, XI y XII del Código Aeronáutico.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-tercera", categoria := .no_operativa, resumen := "Derogación de la Disposición Transitoria Segunda de la Ley de Corredores de Bienes Raíces.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-cuarta", categoria := .regla_determinista, resumen := "Derogación de la Ley de Arrendamiento Mercantil con ultractividad para contratos vigentes.", funcionesAsociadas := ["aplicaDecreto3121ALeasingDT4"] }
  , { unidadId := "disposicion-derogatoria-quinta", categoria := .no_operativa, resumen := "Derogación tácita general de normas de igual o inferior jerarquía opuestas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Vigencia desde publicación en el Registro Oficial (Disposición final).", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 9. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ccom_b13_hipoteca_extinguida_10_anios_sin_renovacion_art1287 :
    ∀ (a : Anios), a.valor ≥ 10 →
      hipotecaAeronauticaExtinguidaArt1287 .transcursoPlazoSinRenovacion a false = true := by
  intro a ha
  unfold hipotecaAeronauticaExtinguidaArt1287 aniosVigenciaHipotecaSinRenovacionArt1287
  simp only [Bool.not_false, Bool.true_and, decide_eq_true_eq]
  exact ha

theorem thm_ccom_b13_protesta_sin_forma_escrita_invalida_art1308 :
    ∀ (t : TipoReclamoTransporteArt1308) (d : Dias),
      protestaEnPlazoArt1308 t d false = false := by
  intro t d
  rfl

theorem thm_ccom_b13_dolo_transportador_mantiene_accion_art1307 :
    ∀ (p : Bool), accionTransportadorSubsisteArt1307 p true = true := by
  intro p
  unfold accionTransportadorSubsisteArt1307
  simp

theorem thm_ccom_b13_preferencia_personas_50pct_art1318 :
    ∀ (m : CentavosUSD),
      (montoPreferentePersonasArt1318 m).valor = (m.valor * 5000) / 10000 := by
  intro m
  rfl

theorem thm_ccom_b13_abordaje_requiere_al_menos_2_aeronaves_art1320 :
    ∀ (n : Nat) (c : Bool),
      n < 2 → configuraAbordajeAereoArt1320 n c = false := by
  intro n c hn
  unfold configuraAbordajeAereoArt1320 minAeronavesAbordajeArt1320
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left
  omega

theorem thm_ccom_b13_dolo_pierde_limite_responsabilidad_art1328 :
    puedeAmpararseEnLimiteResponsabilidadArt1328 true = false := by
  rfl

theorem thm_ccom_b13_multimodal_presuncion_perdida_tras_90_dias_art1344 :
    ∀ (d : Dias), d.valor ≤ 90 →
      puedeConsiderarseMercanciaPerdidaArt1344 d false = false := by
  intro d hd
  unfold puedeConsiderarseMercanciaPerdidaArt1344 diasPresuncionPerdidaMultimodalArt1344
  simp only [Bool.not_false, Bool.true_and, decide_eq_false_iff_not]
  omega

theorem thm_ccom_b13_prescripcion_multimodal_1_anio_art1348 :
    ∀ (a : Anios), a.valor ≥ 1 →
      accionMultimodalPrescritaArt1348 a false = true := by
  intro a ha
  unfold accionMultimodalPrescritaArt1348 plazoPrescripcionMultimodalAniosArt1348
  simp only [Bool.not_false, Bool.true_and, decide_eq_true_eq]
  exact ha

-- ============================================================================
-- 10. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    esContratoFletamentoValidoArt1262 true true true true = true ∧
    esContratoFletamentoValidoArt1262 true true false true = false ∧
    cumpleObligacionesFletanteArt1263 true true true true = true ∧
    cumpleObligacionesFletadorArt1264 true true = true ∧
    formaFletamentoValidaArt1265 true true = true ∧
    debePrecioAdicionalExcesoFletamentoArt1266 true true false = true ∧
    debePrecioAdicionalExcesoFletamentoArt1266 true true true = false ∧
    responsabilidadSolidariaFletanteFletadorArt1267 true = true ∧
    esIntercambioAeronavesArt1268 1 true = false ∧
    esIntercambioAeronavesArt1268 2 true = true ∧
    esIntercambioAeronavesArt1268 3 true = true ∧
    contratoIntercambioValidoArt1269 .arrendamientoReciproco true = true ∧
    intercambioArrendamientoInscritoArt1270 .arrendamientoReciproco false = false ∧
    intercambioArrendamientoInscritoArt1270 .fletamentoReciproco false = true ∧
    cumpleServicioIntercambioProgramadoArt1271 true true true = true ∧
    operacionIntercambioInternacionalPermitidaArt1272 true = true ∧
    regimenAplicablePrendaAeronauticaArt1273 false true false = some .prendaIndustrial ∧
    esSusceptiblePrendaAeronauticaArt1274 .motor = true ∧
    esSusceptiblePrendaAeronauticaArt1274 .inmuebleNoAeronautico = false ∧
    prendaAeronauticaValidaYOponibleArt1275 true true true false = false ∧
    regimenPosesionDeudorPrendaArt1276 true true true = true ∧
    singularizacionPrendaCompletaArt1277 true = true ∧
    coberturaPrivilegioEspecialPrendaArt1278 true = true ∧
    extiendePrendaASeguroArt1279 true = true ∧
    requiereAvaluoJudicialPrendaArt1280 false = true ∧
    procedeRematePrendaArt1280 true true true = true := by
  decide

example :
    aeronaveSusceptibleHipotecaArt1281 true = true ∧
    hipotecaAeronauticaValidaArt1282 ⟨true, true, true, true, true, true, false, false, false, false⟩ = true ∧
    hipotecaAeronauticaValidaArt1282 ⟨true, true, true, false, false, true, false, true, true, true⟩ = true ∧
    extensionHipotecaASeguroYDanosArt1283 false = true ∧
    notificacionAseguradorHipotecaValidaArt1283 true true = true ∧
    trasladoExportacionAeronaveHipotecadaPermitidoArt1284 true false = false ∧
    subsistePrivilegioHipotecaEnDestruccionORequisicionArt1285 true = true ∧
    rangoPreferenciaHipotecaAeronauticaArt1286 true true = true ∧
    hipotecaAeronauticaExtinguidaArt1287 .transcursoPlazoSinRenovacion ⟨9⟩ false = false ∧
    hipotecaAeronauticaExtinguidaArt1287 .transcursoPlazoSinRenovacion ⟨10⟩ false = true ∧
    hipotecaAeronauticaExtinguidaArt1287 .transcursoPlazoSinRenovacion ⟨11⟩ false = true ∧
    hipotecaAeronauticaExtinguidaArt1287 .transcursoPlazoSinRenovacion ⟨10⟩ true = false ∧
    aeronaveSusceptibleEmbargoArt1288 true = true ∧
    preferenciaAnotacionEmbargoArt1289 true false = true ∧
    procedeEmbargoPreventivoAeronaveArt1290 true .creditoImpagoParaViaje = true ∧
    procedeEmbargoPreventivoAeronaveArt1290 true .creditoComunSinVinculoAeronautico = false ∧
    aplicaCodigoCivilEmbargoAeronavesArt1291 false = true ∧
    aplicaNormativaCivilPrivilegiosArt1292 false = true ∧
    privilegioSubsisteSobreRemanenteArt1293 true = true ∧
    aplicaRegimenAExplotacionPorTerceroArt1294 false false = true ∧
    esCreditoPrivilegiadoAeronaveArt1295 .salariosTripulacionUltimoViaje = true ∧
    esCreditoPrivilegiadoAeronaveArt1295 .creditoQuirografarioComun = false ∧
    prelacionCreditoPrivilegiadoArt1296 true false = true ∧
    afectaCargaYFletePorPrivilegioArt1297 true = true := by
  decide

example :
    responsablePorMuerteOLesionPasajeroArt1298 true = true ∧
    enOperacionEmbarqueODesembarqueArt1299 .entreTerminalYAeronaveEmbarque = true ∧
    enOperacionEmbarqueODesembarqueArt1299 .antesAbandonarTerminal = false ∧
    responsablePorCargaOEquipajeArt1300 true = true ∧
    presumeDanoEnTransporteAereoArt1301 true true false = true ∧
    responsablePorRetardoAereoArt1302 true false = true ∧
    responsablePorDependientesArt1303 true = true ∧
    exoneradoTransportadorArt1304 false false true false false false = true ∧
    efectoCulpaPerjudicadoArt1305 true false = .culpaExclusivaCesa ∧
    limiteResponsabilidadTransportadorArt1306 ⟨5000⟩ ⟨8000⟩ = ⟨8000⟩ ∧
    accionTransportadorSubsisteArt1307 false true = true ∧
    protestaEnPlazoArt1308 .averiaPerdidaEquipaje ⟨6⟩ true = true ∧
    protestaEnPlazoArt1308 .averiaPerdidaEquipaje ⟨7⟩ true = true ∧
    protestaEnPlazoArt1308 .averiaPerdidaEquipaje ⟨8⟩ true = false ∧
    protestaEnPlazoArt1308 .averiaPerdidaMercancias ⟨13⟩ true = true ∧
    protestaEnPlazoArt1308 .averiaPerdidaMercancias ⟨14⟩ true = true ∧
    protestaEnPlazoArt1308 .averiaPerdidaMercancias ⟨15⟩ true = false ∧
    protestaEnPlazoArt1308 .retardoEntrega ⟨20⟩ true = true ∧
    protestaEnPlazoArt1308 .retardoEntrega ⟨21⟩ true = true ∧
    protestaEnPlazoArt1308 .retardoEntrega ⟨22⟩ true = false ∧
    reclamoTransporteSucesivoValidoArt1309 true false true false false = true ∧
    configuraAveriaComunAereaArt1310 true true true true = true ∧
    solidaridadExplotadorYTransportadorArt1311 true = true ∧
    solidaridadFletanteFletadorTransporteArt1312 true = true := by
  decide

example :
    aeronaveEnVueloArt1313 true false = true ∧
    hayDerechoReparacionSuperficieArt1313 true true false = true ∧
    efectoCulpaVictimaSuperficieArt1314 false true = .culpaConcurrenteAtenuada ∧
    responsabilidadIlimitadaApoderamientoIlicitoArt1315 true = true ∧
    exoneradoPorPrivacionAutoridadArt1316 true true = true ∧
    cuantiaIndemnizacionPorResolucionArt1317 true = true ∧
    montoPreferentePersonasArt1318 ⟨10000⟩ = ⟨5000⟩ ∧
    montoPreferentePersonasArt1318 ⟨9998⟩ = ⟨4999⟩ ∧
    solidaridadFletanteFletadorTercerosArt1319 true = true ∧
    configuraAbordajeAereoArt1320 1 true = false ∧
    configuraAbordajeAereoArt1320 2 true = true ∧
    configuraAbordajeAereoArt1320 3 true = true ∧
    responsabilidadAbordajeCulpaUnicaArt1321 true false false = true ∧
    criterioDistribucionAbordajeConcurrenteArt1322 false = .proporcionalValorActualAeronave ∧
    repeticionExcedenteAbordajeArt1323 ⟨7000⟩ ⟨5000⟩ = ⟨2000⟩ ∧
    responsabilidadSolidariaAbordajeSuperficieArt1324 2 true = true ∧
    montoRepeticionAbordajeArt1325 true ⟨6000⟩ ⟨0⟩ = ⟨6000⟩ ∧
    distribucionAbordajeFortuitoArt1326 ⟨6000⟩ ⟨4000⟩ = ⟨2000⟩ ∧
    propietarioCodeudorSolidarioArt1327 false = true ∧
    puedeAmpararseEnLimiteResponsabilidadArt1328 false = true ∧
    objetoSeguroAereoValidoArt1329 true = true ∧
    segurosAereosObligatoriosCompletosArt1330 true true true true true = true ∧
    circulacionAeronaveAutorizadaArt1331 false true true = true ∧
    registroSegurosAeronauticosCompletoArt1332 true true true = true := by
  decide

example :
    esTransporteMultimodalArt1333 1 true = false ∧
    esTransporteMultimodalArt1333 2 true = true ∧
    esTransporteMultimodalArt1333 3 true = true ∧
    emisionDocumentoMultimodalValidaArt1334 true true true = true ∧
    documentoNoNegociableMecanicoValidoArt1335 true true = true ∧
    documentoNegociableMultimodalValidoArt1336 .aLaOrdenPorEndoso true true true = true ∧
    documentoNoNegociableConConsignatarioArt1337 false true = true ∧
    documentoMultimodalCompletoArt1338 ⟨true, true, true, true, true, true, true, true, true, true, true, true⟩ = true ∧
    presumeBuenEstadoAparenteArt1339 false = true ∧
    presumeCustodiaSegunDocumentoArt1340 true false = true ∧
    enPeriodoResponsabilidadMultimodalArt1341 true false = true ∧
    operadorResponsablePorAuxiliaresArt1342 true = true ∧
    operadorMultimodalResponsableArt1343 true false = true ∧
    puedeConsiderarseMercanciaPerdidaArt1344 ⟨89⟩ false = false ∧
    puedeConsiderarseMercanciaPerdidaArt1344 ⟨90⟩ false = false ∧
    puedeConsiderarseMercanciaPerdidaArt1344 ⟨91⟩ false = true ∧
    pierdeLimiteResponsabilidadMultimodalArt1345 true = true ∧
    fuenteLimitesResponsabilidadMultimodalArt1346 true = true ∧
    expedidorResponsablePorCulpaArt1347 true = true ∧
    accionMultimodalPrescritaArt1348 ⟨0⟩ false = false ∧
    accionMultimodalPrescritaArt1348 ⟨1⟩ false = true ∧
    accionMultimodalPrescritaArt1348 ⟨2⟩ false = true ∧
    herramientaVerificacionFacturaNegociableDG1 true true = true ∧
    matriculaComercioAnteriorVigenteDG2 true = true ∧
    obligacionEjecutableEnEcuadorDG3 false = true ∧
    implementacionPlataformaEnPlazoDT1 ⟨179⟩ = true ∧
    implementacionPlataformaEnPlazoDT1 ⟨180⟩ = true ∧
    implementacionPlataformaEnPlazoDT1 ⟨181⟩ = false ∧
    aplicaDecreto3121ALeasingDT4 true true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque13
