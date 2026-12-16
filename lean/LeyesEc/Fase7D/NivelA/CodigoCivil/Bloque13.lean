import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque13

Formalización granular integral de las 110 unidades del Bloque13 del
**Código Civil** (`codigo-civil`, `art-1324` a `art-1433`):
- Duración, prórroga, terminación y rendición de cuentas del albaceazgo (Arts. 1324–1331)
- Albaceas fiduciarios: encargos secretos, tope del 50 %, juramento, caución 25 % / 4 años (Arts. 1332–1337)
- Partición de bienes: pacto de proindivisión máx. 5 años, suspensión >50 %, tasación, hijuela de deudas,
  saneamiento (4 años) y rescisión por lesión enorme (>50 %) (Arts. 1338–1369)
- Pago de deudas hereditarias y testamentarias: prorrata, beneficio de inventario, confusión parcial,
  prelación de legatarios, usufructo/fideicomiso y espera de 8 días a herederos (Arts. 1370–1393)
- Beneficio de separación de patrimonios y rescisión de enajenaciones en 6 meses (Arts. 1394–1401)
- Donaciones entre vivos: naturaleza, capacidad, insinuación desde USD 800 (y quinquenio),
  inventario solemne, congrua subsistencia, aceptación y revocabilidad previa (Arts. 1402–1433).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque13

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque13"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-1324", "art-1325", "art-1326", "art-1327", "art-1328", "art-1329", "art-1330", "art-1331", "art-1332", "art-1333"
  , "art-1334", "art-1335", "art-1336", "art-1337", "art-1338", "art-1339", "art-1340", "art-1341", "art-1342", "art-1343"
  , "art-1344", "art-1345", "art-1346", "art-1347", "art-1348", "art-1349", "art-1350", "art-1351", "art-1352", "art-1353"
  , "art-1354", "art-1355", "art-1356", "art-1357", "art-1358", "art-1359", "art-1360", "art-1361", "art-1362", "art-1363"
  , "art-1364", "art-1365", "art-1366", "art-1367", "art-1368", "art-1369", "art-1370", "art-1371", "art-1372", "art-1373"
  , "art-1374", "art-1375", "art-1376", "art-1377", "art-1378", "art-1379", "art-1380", "art-1381", "art-1382", "art-1383"
  , "art-1384", "art-1385", "art-1386", "art-1387", "art-1388", "art-1389", "art-1390", "art-1391", "art-1392", "art-1393"
  , "art-1394", "art-1395", "art-1396", "art-1397", "art-1398", "art-1399", "art-1400", "art-1401", "art-1402", "art-1403"
  , "art-1404", "art-1405", "art-1406", "art-1407", "art-1408", "art-1409", "art-1410", "art-1411", "art-1412", "art-1413"
  , "art-1414", "art-1415", "art-1416", "art-1417", "art-1418", "art-1419", "art-1420", "art-1421", "art-1422", "art-1423"
  , "art-1424", "art-1425", "art-1426", "art-1427", "art-1428", "art-1429", "art-1430", "art-1431", "art-1432", "art-1433"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

structure ResultadoCuentasAlbaceaArt1331 where
  albaceaDebePagar : Bool
  montoSaldo : CentavosUSD
  deriving DecidableEq, Repr, BEq

inductive DestinatarioEncargoFiduciarioArt1332 where
  | heredero
  | albacea
  | otraPersona
  deriving DecidableEq, Repr, BEq

structure RequisitosAlbaceaFiduciarioArt1333 where
  designadoEnTestamento : Bool
  calidadesAlbaceaYLegatario : Bool
  eclesiasticoSecularInhabilArt1007 : Bool
  expresadasEspeciesOSuma : Bool
  deriving DecidableEq, Repr, BEq

inductive ReglaDistribucionEspecieArt1353 where
  | mejorOfertaConLicitadores
  | preferenciaLegitimarioEnTasacion
  | adjudicacionContinuaDeFundos
  | igualdadYSemejanzaDeLotes
  deriving DecidableEq, Repr, BEq

inductive TipoAsignatarioFrutosArt1354 where
  | asignatarioEspeciePura
  | asignatarioEspecieCondicionalODia
  | legatarioGeneroOCantidad
  | herederoDeCuota
  deriving DecidableEq, Repr, BEq

inductive TitularTitulosDivididosArt1359 where
  | designadoPorTestador
  | asignatarioMayorParte
  | decididoPorSorteo
  deriving DecidableEq, Repr, BEq

inductive CategoriaLegatarioContribucionArt1379 where
  | ordinario
  | exoneradoExpresamente
  | obraPiaOBeneficencia
  | estrictamenteAlimenticioForzoso
  deriving DecidableEq, Repr, BEq

inductive BaseAccionAcreedorTestamentarioArt1389 where
  | conformeArt1376
  | conformeDistribucionParticion
  | conformeConvenioHerederos
  deriving DecidableEq, Repr, BEq

inductive AlcanceBeneficioSeparacionArt1394 where
  | preferenciaSobreBienesDifunto
  | sinDerechoASeparacion
  deriving DecidableEq, Repr, BEq

structure ElementosDonacionEntreVivosArt1402 where
  transferenciaGratuita : Bool
  irrevocable : Bool
  aceptadaPorDonatario : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 1324 a 1433)
-- ============================================================================

/-- Art. 1324 CC: duración del albaceazgo por el tiempo cierto y determinado prefijado por el testador. -/
def albaceazgoPrefijadoVigenteArt1324 (aniosPrefijados aniosEjercidos : Anios) : Bool :=
  aniosPrefijados.valor > 0 && decide (aniosEjercidos.valor ≤ aniosPrefijados.valor)

/-- Art. 1325 CC: a falta de plazo testamentario, el albaceazgo dura `1` año desde el inicio del ejercicio. -/
def plazoLegalAlbaceazgoAniosArt1325 : Anios := ⟨1⟩

def albaceazgoSinPlazoEnTerminoArt1325 (prefijoPlazoTestador : Bool) (aniosDesdeEjercicio : Anios) : Bool :=
  !prefijoPlazoTestador && decide (aniosDesdeEjercicio.valor ≤ plazoLegalAlbaceazgoAniosArt1325.valor)

/-- Art. 1326 CC: el juez, con conocimiento de causa, puede prorrogar el albaceazgo por `1` año más. -/
def prorrogaMaximaAlbaceazgoAniosArt1326 : Anios := ⟨1⟩

def prorrogaJudicialAlbaceazgoValidaArt1326 (conocimientoCausa : Bool) (aniosProrroga : Anios) : Bool :=
  conocimientoCausa && aniosProrroga.valor > 0 &&
  decide (aniosProrroga.valor ≤ prorrogaMaximaAlbaceazgoAniosArt1326.valor)

/-- Art. 1327 CC: el plazo testamentario, legal o prorrogado no impide la partición ni distribución. -/
def plazoAlbaceazgoImpideParticionArt1327 (_plazoVigente : Bool) : Bool :=
  false

/-- Art. 1328 CC: los herederos pueden pedir la terminación desde que el albacea evacuó el cargo. -/
def herederosPuedenTerminarAlbaceazgoArt1328 (cargoEvacuado _plazoExpirado : Bool) : Bool :=
  cargoEvacuado

/-- Art. 1329 CC: legados, fideicomisos o deudas pendientes no prolongan el albaceazgo, salvo tenencia
    expresa conferida por el testador (limitado a esa sola tenencia). -/
def subsisteAlbaceazgoPorPendientesArt1329 (legadoODeudaPendiente tenenciaExpresaTestador : Bool) : Bool :=
  legadoODeudaPendiente && tenenciaExpresaTestador

/-- Art. 1330 CC: obligación irrenunciable de rendir cuenta justificada al cesar en el cargo. -/
def albaceaDebeRendirCuentaArt1330 (cesoEnCargo _relevadoEnTestamento : Bool) : Bool :=
  cesoEnCargo

/-- Art. 1331 CC: liquidación de saldo de cuentas deducidas las expensas legítimas. -/
def liquidarCuentasAlbaceaArt1331
    (ingresosAdministrados expensasLegitimas : CentavosUSD) : ResultadoCuentasAlbaceaArt1331 :=
  if ingresosAdministrados.valor ≥ expensasLegitimas.valor then
    { albaceaDebePagar := true, montoSaldo := ⟨ingresosAdministrados.valor - expensasLegitimas.valor⟩ }
  else
    { albaceaDebePagar := false, montoSaldo := ⟨expensasLegitimas.valor - ingresosAdministrados.valor⟩ }

/-- Art. 1332 CC: admisibilidad de encargos secretos al heredero, albacea o tercero en bienes libres. -/
def encargoSecretoFiduciarioAdmisibleArt1332
    (_destinatario : DestinatarioEncargoFiduciarioArt1332)
    (bienesLibreDisposicion objetoLicito : Bool) : Bool :=
  bienesLibreDisposicion && objetoLicito

/-- Art. 1333 CC: tres requisitos solemnes taxativos de la designación del albacea fiduciario. -/
def albaceaFiduciarioValidoArt1333 (r : RequisitosAlbaceaFiduciarioArt1333) : Bool :=
  r.designadoEnTestamento && r.calidadesAlbaceaYLegatario &&
  !r.eclesiasticoSecularInhabilArt1007 && r.expresadasEspeciesOSuma

/-- Art. 1334 CC: tope máximo de la mitad (`5000` bps) de la porción de libre disposición para encargos secretos. -/
def topeLibreDisposicionEncargoSecretoBpsArt1334 : PuntosBase := ⟨5000⟩

def montoEncargoSecretoEnTopeArt1334 (porcionLibreUSD montoDestinadoUSD : DolaresUSD) : Bool :=
  decide (montoDestinadoUSD.valor * 10000 ≤ porcionLibreUSD.valor * topeLibreDisposicionEncargoSecretoBpsArt1334.valor)

/-- Art. 1335 CC: juramento previo ante el juez antes de la entrega; negativa acarrea caducidad. -/
def entregaEncargoFiduciarioValidaArt1335 (prestoJuramentoPrevio seNegoAJurar : Bool) : Bool :=
  prestoJuramentoPrevio && !seNegoAJurar

/-- Art. 1336 CC: depósito o caución mínima de la cuarta parte (`2500` bps) con liberación tras `4` años. -/
def porcentajeCaucionAlbaceaFiduciarioBpsArt1336 : PuntosBase := ⟨2500⟩
def plazoDevolucionCaucionFiduciarioAniosArt1336 : Anios := ⟨4⟩

def caucionAlbaceaFiduciarioSuficienteArt1336
    (montoEntregadoUSD caucionOtorgadaUSD : DolaresUSD)
    (aumentoJudicialRequerido : Bool) (caucionAumentadaSuficiente : Bool) : Bool :=
  let minimoLegal :=
    decide (caucionOtorgadaUSD.valor * 10000 ≥ montoEntregadoUSD.valor * porcentajeCaucionAlbaceaFiduciarioBpsArt1336.valor)
  minimoLegal && (!aumentoJudicialRequerido || caucionAumentadaSuficiente)

def debeDevolverseCaucionFiduciarioArt1336 (aniosDesdeApertura : Anios) : Bool :=
  decide (aniosDesdeApertura.valor ≥ plazoDevolucionCaucionFiduciarioAniosArt1336.valor)

/-- Art. 1337 CC: exención absoluta de revelar el objeto secreto o rendir cuenta de administración. -/
def albaceaFiduciarioObligadoARevelarOCuentaArt1337 (_solicitadoPorInteresado : Bool) : Bool :=
  false

/-- Art. 1338 CC: derecho a pedir partición y límite máximo de `5` años en pacto de proindivisión. -/
def plazoMaximoProindivisionAniosArt1338 : Anios := ⟨5⟩

def pactoProindivisionValidoArt1338 (esServidumbreOPropiedadFiduciaria : Bool) (aniosPactados : Anios) : Bool :=
  !esServidumbreOPropiedadFiduciaria && decide (aniosPactados.valor ≤ plazoMaximoProindivisionAniosArt1338.valor)

def puedePedirParticionArt1338 (pactoProindivisionVigente esIndivisaPorLey : Bool) : Bool :=
  !pactoProindivisionVigente && !esIndivisaPorLey

/-- Art. 1339 CC: validez de la partición hecha por el difunto mientras no vulnere derecho ajeno. -/
def particionPorCausanteValidaArt1339 (porActoEntreVivosOTestamento contrariaADerechoAjeno : Bool) : Bool :=
  porActoEntreVivosOTestamento && !contrariaADerechoAjeno

/-- Art. 1340 CC: asignatario bajo condición suspensiva no puede pedir partición; otros pueden asegurando su cuota. -/
def coasignatarioCondicionalPideParticionArt1340 (bajoCondicionSuspensiva condicionCumplida : Bool) : Bool :=
  !bajoCondicionSuspensiva || condicionCumplida

def otrosPartenAsegurandoCondicionalArt1340 (aseguranDerechoCondicional esFideicomisoEspecial : Bool) : Bool :=
  !esFideicomisoEspecial && aseguranDerechoCondicional

/-- Art. 1341 CC: cesionario o comprador de cuota tiene igual derecho para pedir partición e intervenir. -/
def cesionarioCuotaIntervieneParticionArt1341 (vendioOCedioCuota : Bool) : Bool :=
  vendioOCedioCuota

/-- Art. 1342 CC: herederos del coasignatario fallecido obran todos juntos o por procurador común. -/
def actuacionHerederosCoasignatarioValidaArt1342 (actuanTodosJuntos porProcuradorComun : Bool) : Bool :=
  actuanTodosJuntos || porProcuradorComun

/-- Art. 1343 CC: tutores, curadores y administradores legales requieren autorización judicial para partir. -/
def administradorPupiloPuedePartirArt1343 (autorizacionJudicial : Bool) : Bool :=
  autorizacionJudicial

/-- Art. 1344 CC: competencia del juez de lo civil del domicilio del causante. -/
def juezCompetenteParticionJudicialArt1344 (esJuezCivil esDomicilioCausante : Bool) : Bool :=
  esJuezCivil && esDomicilioCausante

/-- Art. 1345 CC: partición extrajudicial si todos tienen libre disposición y concurren al acto. -/
def particionExtrajudicialValidaArt1345 (todosLibreDisposicion todosConcurren : Bool) : Bool :=
  todosLibreDisposicion && todosConcurren

/-- Art. 1346 CC: partición necesariamente judicial si algún coasignatario carece de libre disposición. -/
def particionDebeSerJudicialArt1346 (algunoSinLibreDisposicion curadorAusenteNombrado : Bool) : Bool :=
  algunoSinLibreDisposicion && curadorAusenteNombrado

/-- Art. 1347 CC: controversias sucesorias previas deben decidirse por la justicia ordinaria antes de partir. -/
def controversiaPreviaImpideParticionArt1347 (sobreDerechoSucesionDesheredIncapIndign : Bool) : Bool :=
  sobreDerechoSucesionDesheredIncapIndign

/-- Art. 1348 CC: suspensión de partición si cuestión sobre parte considerable la piden asignatarios de
    más de la mitad (`> 5000` bps) de la masa partible y el juez la ordena. -/
def umbralSuspensionParticionBpsArt1348 : PuntosBase := ⟨5000⟩

def procedeSuspensionParticionArt1348
    (parteConsiderable ordenaJuez : Bool) (cuotaSolicitantes masaTotal : Nat) : Bool :=
  parteConsiderable && ordenaJuez && masaTotal > 0 &&
  decide (cuotaSolicitantes * 10000 > masaTotal * umbralSuspensionParticionBpsArt1348.valor)

/-- Art. 1349 CC: costas comunes de la partición se distribuyen a prorrata entre los interesados. -/
def cuotaCostasComunesParticionArt1349 (costasTotalesCentavos : CentavosUSD) (cuotaBps : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase costasTotalesCentavos.valor cuotaBps⟩

/-- Art. 1350 CC: sujeción del juez a las reglas legales de adjudicación salvo acuerdo legítimo y unánime. -/
def juezSujetoAReglasAdjudicacionArt1350 (acuerdoUnanimeLegitimo : Bool) : Bool :=
  !acuerdoUnanimeLegitimo

/-- Art. 1351 CC: tasación por peritos obligatoria salvo convenio unánime o licitación legal. -/
def requiereTasacionPeritosArt1351 (convenioUnanimeOtroValor casoLicitacionLegal : Bool) : Bool :=
  !convenioUnanimeOtroValor && !casoLicitacionLegal

/-- Art. 1352 CC: deber de oficio del juez de formar hijuela de deudas y responsabilidad por su omisión. -/
def juezResponsablePorOmitirHijuelaArt1352 (omitioFormarHijuelaDeudas : Bool) : Bool :=
  omitioFormarHijuelaDeudas

/-- Art. 1353 CC: prelación de adjudicación en partición (mejor oferta, preferencia de legitimario, continuidad). -/
def criterioAdjudicacionPreferenteArt1353
    (especieIndivisible existeMayorOferta esLegitimarioEnEmpate : Bool) : ReglaDistribucionEspecieArt1353 :=
  if especieIndivisible && existeMayorOferta then .mejorOfertaConLicitadores
  else if esLegitimarioEnEmpate then .preferenciaLegitimarioEnTasacion
  else if !especieIndivisible then .adjudicacionContinuaDeFundos
  else .igualdadYSemejanzaDeLotes

/-- Art. 1354 CC: derecho a frutos durante la indivisión según naturaleza de la asignación y mora. -/
def tieneDerechoAFrutosDesdeAperturaArt1354
    (tipo : TipoAsignatarioFrutosArt1354) (deudorEnMora : Bool) : Bool :=
  match tipo with
  | .asignatarioEspeciePura => true
  | .asignatarioEspecieCondicionalODia => false
  | .legatarioGeneroOCantidad => deudorEnMora
  | .herederoDeCuota => true

/-- Art. 1355 CC: frutos pendientes al adjudicar se reputan parte de la especie para su estimación. -/
def frutosPendientesIntegranEspecieArt1355 (pendientesAlAdjudicar : Bool) : Bool :=
  pendientesAlAdjudicar

/-- Art. 1356 CC: convenio de mayor cuota de deudas entre herederos no obliga a acreedores sin su conformidad. -/
def arregloMayorCuotaOponibleAAcreedorArt1356 (aceptanHerederos consienteAcreedor : Bool) : Bool :=
  aceptanHerederos && consienteAcreedor

/-- Art. 1357 CC: separación previa obligatoria de patrimonios confundidos antes de partir la herencia. -/
def requiereSeparacionPreviaPatrimoniosArt1357 (patrimonioConfundido : Bool) : Bool :=
  patrimonioConfundido

/-- Art. 1358 CC: prohibición de enajenar/gravar antes de aprobar e inscribir hijuela e hipoteca legal por alcances. -/
def adjudicatarioPuedeEnajenarInmuebleArt1358 (hijuelaAprobadaEInscrita : Bool) : Bool :=
  hijuelaAprobadaEInscrita

def inmuebleQuedaHipotecadoPorRefundicionArt1358 (obligadoAPagosEnHijuela : Bool) : Bool :=
  obligadoAPagosEnHijuela

/-- Art. 1359 CC: titularidad y custodia de títulos de objeto dividido. -/
def titularTitulosObjetoDivididoArt1359
    (designadoPorTestador hayMayorPorcion : Bool) : TitularTitulosDivididosArt1359 :=
  if designadoPorTestador then .designadoPorTestador
  else if hayMayorPorcion then .asignatarioMayorParte
  else .decididoPorSorteo

/-- Art. 1360 CC: efecto declarativo retroactivo; enajenación previa de cosa adjudicada a otro vale como cosa ajena. -/
def enajenacionPreviaEsDeCosaAjenaArt1360 (adjudicadoAOtroCoasignatario : Bool) : Bool :=
  adjudicadoAOtroCoasignatario

/-- Art. 1361 CC: prescripción de `4` años de la acción de saneamiento por evicción en partición. -/
def prescripcionSaneamientoParticionAniosArt1361 : Anios := ⟨4⟩

def accionSaneamientoParticionEnPlazoArt1361 (aniosDesdeEviccion : Anios) : Bool :=
  decide (aniosDesdeEviccion.valor ≤ prescripcionSaneamientoParticionAniosArt1361.valor)

/-- Art. 1362 CC: exclusión del saneamiento por causa superveniente, renuncia expresa o culpa del partícipe. -/
def procedeSaneamientoParticionArt1362
    (causaSuperveniente renunciaExpresa culpaParticipe : Bool) : Bool :=
  !causaSuperveniente && !renunciaExpresa && !culpaParticipe

/-- Art. 1363 CC: distribución a prorrata del saneamiento y de la porción del insolvente entre todos. -/
def cuotaSaneamientoConInsolventeArt1363
    (montoSaneamientoCentavos : CentavosUSD) (cuotaParticipesSolventesBps cuotaPropiaBps : PuntosBase) : CentavosUSD :=
  if cuotaParticipesSolventesBps.valor == 0 then ⟨0⟩
  else ⟨(montoSaneamientoCentavos.valor * cuotaPropiaBps.valor) / cuotaParticipesSolventesBps.valor⟩

/-- Art. 1364 CC: rescisión de partición por lesión en más de la mitad (`> 5000` bps) de la cuota;
    partición judicial exige anulación previa de sentencia. -/
def umbralLesionEnormeParticionBpsArt1364 : PuntosBase := ⟨5000⟩

def procedeRescisionLesionParticionArt1364
    (cuotaJusta perjuicioSufrido : Nat) (esParticionJudicial sentenciaPreviaAnulada : Bool) : Bool :=
  cuotaJusta > 0 &&
  decide (perjuicioSufrido * 10000 > cuotaJusta * umbralLesionEnormeParticionBpsArt1364.valor) &&
  (!esParticionJudicial || sentenciaPreviaAnulada)

/-- Art. 1365 CC: omisión involuntaria de bienes no rescinde partición, sino origina partición suplementaria. -/
def omisionInvoluntariaRescindeParticionArt1365 (fueInvoluntaria : Bool) : Bool :=
  !fueInvoluntaria

/-- Art. 1366 CC: facultad de atajar la acción rescisoria asegurando el suplemento en numerario. -/
def puedeAtajarRescisionConNumerarioArt1366 (suplementoOfrecidoYAsegurado : Bool) : Bool :=
  suplementoOfrecidoYAsegurado

/-- Art. 1367 CC: improcedencia de nulidad/rescisión si enajenó porción, salvo error, fuerza o dolo con perjuicio. -/
def enajenantePuedeIntentarRescisionArt1367 (enajenoPorcion errorFuerzaODoloConPerjuicio : Bool) : Bool :=
  !enajenoPorcion || errorFuerzaODoloConPerjuicio

/-- Art. 1369 CC: subsistencia de otros recursos indemnizatorios si no quiere o no puede rescindir. -/
def conservaRecursosIndemnizatoriosArt1369 (noQuiereONoPuedeRescindir : Bool) : Bool :=
  noQuiereONoPuedeRescindir

/-- Art. 1370 CC: división de deudas a prorrata y límite del beneficio de inventario al valor heredado. -/
def deudaExigibleAHerederoArt1370
    (deudaTotalCentavos valorHeredadoCentavos : CentavosUSD)
    (cuotaBps : PuntosBase) (esHerederoBeneficiario : Bool) : CentavosUSD :=
  let prorrata := aplicarPuntosBase deudaTotalCentavos.valor cuotaBps
  if esHerederoBeneficiario then ⟨Nat.min prorrata valorHeredadoCentavos.valor⟩
  else ⟨prorrata⟩

/-- Art. 1371 CC: la insolvencia de un heredero no grava a los demás, salvo el caso del Art. 1308 inc. 2. -/
def insolvenciaHerederoGravaAOtrosArt1371 (casoExcepcionArt1308Inc2 : Bool) : Bool :=
  casoExcepcionArt1308Inc2

/-- Art. 1372 CC: acción directa de acreedores contra herederos usufructuarios o fiduciarios. -/
def acreedorAccionaUsufructuarioOFiduciarioArt1372 (esHerederoUsufructuarioOFiduciario : Bool) : Bool :=
  esHerederoUsufructuarioOFiduciario

/-- Art. 1373 CC: confusión parcial solo por la cuota hereditaria; subsiste acción u obligación por el resto. -/
def saldoNoConfundidoHerederoArt1373
    (creditoODeudaTotalCentavos : CentavosUSD) (cuotaHerederoBps : PuntosBase) : CentavosUSD :=
  let parteConfundida := aplicarPuntosBase creditoODeudaTotalCentavos.valor cuotaHerederoBps
  ⟨creditoODeudaTotalCentavos.valor - parteConfundida⟩

/-- Art. 1374 CC: opción del acreedor ante división testamentaria distinta y acción de indemnización entre coherederos. -/
def herederoExcedidoTieneIndemnizacionArt1374
    (acreedorEligioReglaLegal pagoSobreCuotaTestamentaria : Bool) : Bool :=
  acreedorEligioReglaLegal && pagoSobreCuotaTestamentaria

/-- Art. 1375 CC: extensión de la regla del Art. 1374 a partición o convenio de herederos sobre deudas. -/
def convenioDeudasTieneReembolsoArt1375
    (acreedorEligioReglaLegal pagoSobreCuotaConvenida : Bool) : Bool :=
  acreedorEligioReglaLegal && pagoSobreCuotaConvenida

/-- Art. 1376 CC: cargas testamentarias comunes a prorrata salvo designación particular del testador. -/
def cargaTestamentariaEsDeHerederosEnComunArt1376 (gravoAHerederoOLegatarioParticular : Bool) : Bool :=
  !gravoAHerederoOLegatarioParticular

/-- Art. 1377 CC: legados de pensiones periódicas: exigibilidad anticipada sin restitución en alimenticias,
    prevaleciendo voluntad expresa del testador. -/
def pensionExigibleAlInicioSinRestitucionArt1377
    (esPensionAlimenticia voluntadExpresaContraria : Bool) : Bool :=
  esPensionAlimenticia && !voluntadExpresaContraria

/-- Art. 1378 CC: contribución subsidiaria de legatarios a legítimas, mejoras y deudas cuando faltan bienes. -/
def legatarioDebeContribuirArt1378
    (invadePorcionReservada faltanBienesParaDeudas accionHerederosInsuficiente : Bool) : Bool :=
  (invadePorcionReservada || faltanBienesParaDeudas) && accionHerederosInsuficiente

/-- Art. 1379 CC: prelación de contribución entre legatarios (ordinarios, exonerados, obras pías, alimenticios). -/
def prioridadContribucionLegatarioArt1379 (cat : CategoriaLegatarioContribucionArt1379) : Nat :=
  match cat with
  | .ordinario => 1
  | .exoneradoExpresamente => 2
  | .obraPiaOBeneficencia => 3
  | .estrictamenteAlimenticioForzoso => 4

/-- Art. 1380 CC: limitación de responsabilidad del legatario gravado hasta el provecho obtenido en la sucesión. -/
def topeResponsabilidadLegatarioGravadoArt1380
    (provechoSucesionCentavos gravamenCentavos : CentavosUSD) (proboExceso : Bool) : CentavosUSD :=
  if proboExceso then ⟨Nat.min provechoSucesionCentavos.valor gravamenCentavos.valor⟩
  else gravamenCentavos

/-- Art. 1381 CC: acción solidaria hipotecaria sobre varios inmuebles y reparto a prorrata del insolvente. -/
def acreedorHipotecarioAccionSolidariaArt1381 (variosInmueblesAfectosAHipoteca : Bool) : Bool :=
  variosInmueblesAfectosAHipoteca

/-- Art. 1382 CC: subrogación legal del legatario que paga hipoteca o prenda sobre la especie legada. -/
def legatarioSubrogadoContraHerederosArt1382
    (pagoDeudaGarantizada testadorGravoExpresamente garantiaDeudaTercero : Bool) : Bool :=
  pagoDeudaGarantizada && !testadorGravoExpresamente && !garantiaDeudaTercero

/-- Art. 1383 CC: deducción del gravamen en legados con causa onerosa estimable en dinero. -/
def baseContribucionLegadoOnerosoArt1383
    (montoLegadoCentavos inversionProbadaCentavos : CentavosUSD)
    (objetoRealizado inversionIndispensableProbada : Bool) : CentavosUSD :=
  if objetoRealizado && inversionIndispensableProbada then
    ⟨montoLegadoCentavos.valor - inversionProbadaCentavos.valor⟩
  else montoLegadoCentavos

/-- Art. 1384 CC: distribución de deudas entre nudo propietario (capital) y usufructuario (intereses o reintegro). -/
def usufructuarioTieneDerechoReintegroCapitalArt1384
    (propietarioSeAllanoAPagar pagoUsufructuario : Bool) : Bool :=
  !propietarioSeAllanoAPagar && pagoUsufructuario

/-- Art. 1385 CC: cargas expresamente impuestas al propietario o usufructuario no generan indemnización ni interés. -/
def cargaExpresaUsufructoGeneraIndemnizacionArt1385 (_cumplidaConformeTestamento : Bool) : Bool :=
  false

/-- Art. 1386 CC: pensiones periódicas sobre cosa en usufructo sin designación las soporta el usufructuario. -/
def pensionPeriodicaUsufructoCargoUsufructuarioArt1386
    (esPensionPeriodica testadorDispusoOtraCosa : Bool) : Bool :=
  esPensionPeriodica && !testadorDispusoOtraCosa

/-- Art. 1387 CC: sujeción del usufructo constituido en partición a las reglas del Art. 1384 salvo acuerdo. -/
def usufructoParticionSigueArt1384 (acuerdoDistintoInteresados : Bool) : Bool :=
  !acuerdoDistintoInteresados

/-- Art. 1388 CC: cargas en propiedad fiduciaria (reintegro sin interés salvo cargas periódicas sin indemnización). -/
def fiduciarioTieneDerechoReintegroArt1388 (esCargaPeriodica : Bool) : Bool :=
  !esCargaPeriodica

/-- Art. 1389 CC: opciones de acción de acreedores testamentarios según distribución, Art. 1376 o convenio. -/
def accionAcreedorTestamentarioValidaArt1389
    (opcion : BaseAccionAcreedorTestamentarioArt1389) (existeDistribucionOPacto : Bool) : Bool :=
  match opcion with
  | .conformeArt1376 => true
  | .conformeDistribucionParticion => existeDistribucionOPacto
  | .conformeConvenioHerederos => existeDistribucionOPacto

/-- Art. 1390 CC: prelación de pago de deudas antes de legados y pago inmediato con caución o exención manifiesta. -/
def puedePagarLegadoInmediatamenteArt1390
    (hayConcursoOTerceraOposicion acreedoresPagados herenciaExcesivamenteGravada ofreceCaucion manifiestamenteExenta : Bool) : Bool :=
  !hayConcursoOTerceraOposicion &&
  (acreedoresPagados || (!herenciaExcesivamenteGravada && (manifiestamenteExenta || ofreceCaucion)))

/-- Art. 1391 CC: gastos necesarios para la entrega de cosas legadas forman parte del legado. -/
def valorTotalLegadoConEntregaArt1391 (valorLegadoCentavos gastosEntregaCentavos : CentavosUSD) : CentavosUSD :=
  ⟨valorLegadoCentavos.valor + gastosEntregaCentavos.valor⟩

/-- Art. 1392 CC: rebaja a prorrata de todos los legados cuando no alcanza el caudal sucesorio. -/
def legadoRebajadoAProrrataArt1392
    (valorLegadoCentavos caudalDisponibleCentavos totalLegadosCentavos : Nat) : Nat :=
  if totalLegadosCentavos == 0 then 0
  else if caudalDisponibleCentavos ≥ totalLegadosCentavos then valorLegadoCentavos
  else (valorLegadoCentavos * caudalDisponibleCentavos) / totalLegadosCentavos

/-- Art. 1393 CC: prohibición de demandar o ejecutar a herederos dentro de los `8` días siguientes a la muerte. -/
def diasEsperaDemandaHerederosArt1393 : Dias := ⟨8⟩

def puedeDemandarOEjecutarHerederosArt1393 (diasDesdeMuerte : Dias) : Bool :=
  decide (diasDesdeMuerte.valor > diasEsperaDemandaHerederosArt1393.valor)

/-- Art. 1394 CC: beneficio de separación en favor de acreedores hereditarios y testamentarios. -/
def efectoBeneficioSeparacionArt1394 (esAcreedorHereditarioOTestamentario : Bool) : AlcanceBeneficioSeparacionArt1394 :=
  if esAcreedorHereditarioOTestamentario then .preferenciaSobreBienesDifunto
  else .sinDerechoASeparacion

/-- Art. 1395 CC: admisibilidad del beneficio de separación aun en obligaciones a día cierto o bajo condición. -/
def beneficioSeparacionProcedePorPlazoOCondicionArt1395 (aDiaCiertoOBajoCondicion : Bool) : Bool :=
  aDiaCiertoOBajoCondicion

/-- Art. 1396 CC: improcedencia del beneficio si prescribió, reconoció al heredero como deudor o hubo confusión irreconocible. -/
def beneficioSeparacionVigenteArt1396
    (creditoPrescrito reconocioHerederoComoDeudor bienesSalieronOConfundidos : Bool) : Bool :=
  !creditoPrescrito && !reconocioHerederoComoDeudor && !bienesSalieronOConfundidos

/-- Art. 1397 CC: prohibición a acreedores propios del heredero de pedir beneficio de separación. -/
def acreedorPropioHerederoPuedePedirSeparacionArt1397 (_esAcreedorPropioHeredero : Bool) : Bool :=
  false

/-- Art. 1398 CC: extensión de separación obtenida a demás acreedores sucesorios no prescritos ni del Art. 1396.1. -/
def acreedorSucesorioAprovechaSeparacionArt1398
    (invocaSeparacion creditoPrescrito incursoArt1396Num1 : Bool) : Bool :=
  invocaSeparacion && !creditoPrescrito && !incursoArt1396Num1

/-- Art. 1399 CC: acción subsidiaria contra bienes propios del heredero solo tras agotar bienes separados y pagados
    acreedores del heredero. -/
def procedeAccionContraBienesHerederoArt1399
    (bienesSeparadosAgotados acreedoresHerederoSatisfechos : Bool) : Bool :=
  bienesSeparadosAgotados && acreedoresHerederoSatisfechos

/-- Art. 1400 CC: rescisión de enajenaciones e hipotecas especiales hechas por heredero en los `6` meses
    subsiguientes a la apertura de la sucesión. -/
def plazoRescisionEnajenacionHerederoMesesArt1400 : Meses := ⟨6⟩

def enajenacionHerederoRescindibleArt1400
    (mesesDesdeApertura : Meses) (pagoCreditosSucesorios gozaBeneficioSeparacion : Bool) : Bool :=
  gozaBeneficioSeparacion && !pagoCreditosSucesorios &&
  decide (mesesDesdeApertura.valor ≤ plazoRescisionEnajenacionHerederoMesesArt1400.valor)

/-- Art. 1401 CC: inscripción registral obligatoria del auto de separación cuando existan bienes raíces. -/
def autoSeparacionInscritoValidoArt1401 (hayBienesRaices inscritoConFincas : Bool) : Bool :=
  !hayBienesRaices || inscritoConFincas

/-- Art. 1402 CC: definición de donación entre vivos (transferencia gratuita, irrevocable y aceptada). -/
def esDonacionEntreVivosArt1402 (e : ElementosDonacionEntreVivosArt1402) : Bool :=
  e.transferenciaGratuita && e.irrevocable && e.aceptadaPorDonatario

/-- Art. 1403 CC: regla general de habilidad para donar entre vivos salvo inhabilidad declarada por ley. -/
def habilParaDonarArt1403 (declaradoInhabilPorLey : Bool) : Bool :=
  !declaradoInhabilPorLey

/-- Art. 1404 CC: inhabilidad de quien no tiene libre administración de sus bienes, salvo casos legales. -/
def puedeDonarSinLibreAdministracionArt1404 (tieneLibreAdministracion casoYRequisitosLegales : Bool) : Bool :=
  tieneLibreAdministracion || casoYRequisitosLegales

/-- Art. 1405 CC: capacidad general para recibir donaciones salvo incapacidad declarada por ley. -/
def capazDeRecibirDonacionArt1405 (declaradoIncapazPorLey : Bool) : Bool :=
  !declaradoIncapazPorLey

/-- Art. 1406 CC: requisito de existencia del donatario al tiempo de donar y de la condición suspensiva. -/
def donatarioCumpleExistenciaArt1406
    (existeAlDonar bajoCondicionSuspensiva existeAlCumplirse excepcionArt1005 : Bool) : Bool :=
  (existeAlDonar || excepcionArt1005) &&
  (!bajoCondicionSuspensiva || existeAlCumplirse || excepcionArt1005)

/-- Art. 1407 CC: extensión de incapacidades del Art. 1006 a donaciones entre vivos. -/
def incapazParaDonacionPorArt1006Art1407 (incursoArt1006 : Bool) : Bool :=
  incursoArt1006

/-- Art. 1408 CC: nulidad de donación al curador del donante antes de rendir cuentas y pagar el saldo. -/
def donacionACuradorValidaArt1408 (presentoCuentasCuraduria pagoSaldoEnContra : Bool) : Bool :=
  presentoCuentasCuraduria && pagoSaldoEnContra

/-- Art. 1409 CC: la donación entre vivos no se presume salvo casos previstos expresamente por la ley. -/
def donacionSePresumeArt1409 (casoExpresoEnLey : Bool) : Bool :=
  casoExpresoEnLey

/-- Art. 1410 CC: repudiación de asignación o incumplimiento de condición no es donación; sustitución de acreedores. -/
def repudioOIncumplimientoEsDonacionArt1410 (_porBeneficiarTercero : Bool) : Bool :=
  false

def acreedoresSustituyenAlDeudorArt1410 (autorizacionJudicial : Bool) : Bool :=
  autorizacionJudicial

/-- Art. 1411 CC: comodato y mutuo sin interés no son donación; remisión o cesión de réditos sí lo es. -/
def actoSobreUsoOCapitalEsDonacionArt1411
    (esComodato esMutuoSinInteres esRemisionOCesionReditos : Bool) : Bool :=
  !esComodato && !esMutuoSinInteres && esRemisionOCesionReditos

/-- Art. 1412 CC: servicios personales gratuitos no constituyen donación. -/
def servicioGratuitoEsDonacionArt1412 (_ordinariamentePagado : Bool) : Bool :=
  false

/-- Art. 1413 CC: fianza/prenda/hipoteca o exoneración con deudor solvente no es donación; remisión o pago indebido sí. -/
def garantiaORemisionEsDonacionArt1413
    (constitucionGarantiaPorTercero exoneracionConDeudorSolvente remisionDeudaOPagoIndebidoASabiendas : Bool) : Bool :=
  !constitucionGarantiaPorTercero && !exoneracionConDeudorSolvente && remisionDeudaOPagoIndebidoASabiendas

/-- Art. 1414 CC: exigencia de empobrecimiento correlativo a ventaja apreciable en dinero. -/
def existeDonacionPorCorrelacionPatrimonialArt1414
    (disminucionDonante aumentoApreciableEnDineroDonatario : Bool) : Bool :=
  disminucionDonante && aumentoApreciableEnDineroDonatario

/-- Art. 1415 CC: dejar de interrumpir la prescripción no constituye donación. -/
def omisionInterrumpirPrescripcionEsDonacionArt1415 (_beneficiaPrescribiente : Bool) : Bool :=
  false

/-- Art. 1416 CC: escritura pública e inscripción obligatorias para donación de inmuebles y remisión de deuda inmobiliaria. -/
def donacionORemisionInmuebleValidaArt1416 (escrituraPublica inscritaRegistro : Bool) : Bool :=
  escrituraPublica && inscritaRegistro

/-- Art. 1417 CC: insinuación judicial requerida sobre `800` dólares; nula en el exceso. -/
def umbralInsinuacionDonacionUSDArt1417 : DolaresUSD := ⟨800⟩

def requiereInsinuacionDonacionArt1417 (valorDonadoUSD : DolaresUSD) : Bool :=
  decide (valorDonadoUSD.valor > umbralInsinuacionDonacionUSDArt1417.valor)

def montoEfectivoDonacionSinInsinuacionArt1417 (valorDonadoUSD : DolaresUSD) (tieneInsinuacion : Bool) : DolaresUSD :=
  if tieneInsinuacion then valorDonadoUSD
  else ⟨Nat.min valorDonadoUSD.valor umbralInsinuacionDonacionUSDArt1417.valor⟩

/-- Art. 1418 CC: donación de prestaciones periódicas requiere insinuación si en `5` años excede `800` USD. -/
def quinquenioAniosArt1418 : Anios := ⟨5⟩
def umbralInsinuacionQuinquenioUSDArt1418 : DolaresUSD := ⟨800⟩

def montoQuinquenioPeriodicoArt1418 (montoAnualUSD : DolaresUSD) : DolaresUSD :=
  ⟨montoAnualUSD.valor * quinquenioAniosArt1418.valor⟩

def requiereInsinuacionPeriodicaArt1418 (sumaQuinquenioUSD : DolaresUSD) : Bool :=
  decide (sumaQuinquenioUSD.valor > umbralInsinuacionQuinquenioUSDArt1418.valor)

/-- Art. 1419 CC: donación a plazo o condicional exige constancia escrita de la modalidad más requisitos generales. -/
def donacionPlazoOCondicionalValidaArt1419
    (constaEscrituraConPlazoOCondicion cumpleEscrituraInsinuacionEInscripcion : Bool) : Bool :=
  constaEscrituraConPlazoOCondicion && cumpleEscrituraInsinuacionEInscripcion

/-- Art. 1420 CC: donación con causa onerosa exige escritura pública expresando la causa e insinuación. -/
def donacionCausaOnerosaValidaArt1420
    (escrituraPublica expresaCausa cumpleInsinuacion : Bool) : Bool :=
  escrituraPublica && expresaCausa && cumpleInsinuacion

/-- Art. 1421 CC: donación con gravamen pecuniario solo requiere insinuación por el excedente tras descontarlo. -/
def requiereInsinuacionConGravamenArt1421 (valorDonadoUSD gravamenPecuniarioUSD : DolaresUSD) : Bool :=
  requiereInsinuacionDonacionArt1417 ⟨valorDonadoUSD.valor - gravamenPecuniarioUSD.valor⟩

/-- Art. 1422 CC: exención de insinuación y de escritura adicional en donaciones entre esposos en capitulaciones. -/
def donacionCapitulacionesExentaArt1422
    (entreEspososEnCapitulaciones requisitosCapitulacionesCumplidos : Bool) : Bool :=
  entreEspososEnCapitulaciones && requisitosCapitulacionesCumplidos

/-- Art. 1423 CC: donación a título universal exige inventario solemne bajo pena de nulidad; omisión reserva al donante. -/
def donacionUniversalValidaArt1423
    (escrituraPublica insinuacion inscripcionSiAplica inventarioSolemne : Bool) : Bool :=
  escrituraPublica && insinuacion && inscripcionSiAplica && inventarioSolemne

def bienOmitidoEnInventarioReservadoArt1423 (omitidoEnInventario : Bool) : Bool :=
  omitidoEnInventario

/-- Art. 1424 CC: derecho del donante de todos sus bienes a exigir asignación para congrua subsistencia. -/
def donanteTotalExigeCongruaSubsistenciaArt1424 (donoTodosLosBienes reservoLoNecesario : Bool) : Bool :=
  donoTodosLosBienes && !reservoLoNecesario

/-- Art. 1425 CC: prohibición de extender donación a título universal a bienes futuros del donante. -/
def donacionUniversalIncluyeBienesFuturosArt1425 (_dispusoContrario : Bool) : Bool :=
  false

/-- Art. 1426 CC: sujeción de donaciones fideicomisarias a la regla de insinuación del Art. 1417. -/
def donacionFideicomisariaRequiereInsinuacionArt1426 (valorDonadoUSD : DolaresUSD) : Bool :=
  requiereInsinuacionDonacionArt1417 valorDonadoUSD

/-- Art. 1427 CC: legitimados para aceptar donación entre vivos. -/
def aceptacionDonacionValidaArt1427
    (porSiMismo poderEspecial poderGeneralAdmin representanteLegal ascendienteODescendienteCapaz : Bool) : Bool :=
  porSiMismo || poderEspecial || poderGeneralAdmin || representanteLegal || ascendienteODescendienteCapaz

/-- Art. 1428 CC: revocabilidad ad libitum antes de la aceptación y su notificación al donante. -/
def donantePuedeRevocarAdLibitumArt1428 (aceptada notificadaAceptacionAlDonante : Bool) : Bool :=
  !(aceptada && notificadaAceptacionAlDonante)

/-- Art. 1429 CC: irrevocabilidad de donación fideicomisaria por aceptación del fiduciario. -/
def donacionFideicomisariaIrrevocableArt1429 (aceptadaPorFiduciario : Bool) : Bool :=
  aceptadaPorFiduciario

/-- Art. 1430 CC: facultad de donante y fiduciario de alterar o revocar el fideicomiso tras aceptación notificada. -/
def puedenAlterarORevocarFideicomisoArt1430
    (aceptadaPorFiduciarioYNotificada acuerdoDonanteYFiduciario _oposicionFideicomisario : Bool) : Bool :=
  aceptadaPorFiduciarioYNotificada && acuerdoDonanteYFiduciario

/-- Art. 1431 CC: exclusión del derecho de transmisión del Art. 999 en donaciones entre vivos. -/
def aplicaDerechoTransmisionArt999DonacionArt1431 (_fallecioAntesAceptar : Bool) : Bool :=
  false

/-- Art. 1433 CC: beneficio de competencia del donante en donaciones gratuitas. -/
def donanteGozaBeneficioCompetenciaArt1433 (esDonacionGratuita : Bool) : Bool :=
  esDonacionGratuita

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque13 (110/110 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-1324", categoria := .regla_determinista, resumen := "Duración del albaceazgo por el tiempo cierto prefijado por el testador.", funcionesAsociadas := ["albaceazgoPrefijadoVigenteArt1324"] }
  , { unidadId := "art-1325", categoria := .regla_determinista, resumen := "Duración legal supletoria de un año para el albaceazgo sin plazo prefijado.", funcionesAsociadas := ["plazoLegalAlbaceazgoAniosArt1325", "albaceazgoSinPlazoEnTerminoArt1325"] }
  , { unidadId := "art-1326", categoria := .regla_mixta, resumen := "Prórroga judicial del albaceazgo por un año más con conocimiento de causa.", funcionesAsociadas := ["prorrogaMaximaAlbaceazgoAniosArt1326", "prorrogaJudicialAlbaceazgoValidaArt1326"] }
  , { unidadId := "art-1327", categoria := .regla_determinista, resumen := "Independencia del plazo del albaceazgo respecto de la partición y distribución.", funcionesAsociadas := ["plazoAlbaceazgoImpideParticionArt1327"] }
  , { unidadId := "art-1328", categoria := .regla_determinista, resumen := "Terminación anticipada del albaceazgo a pedido de herederos al evacuarse el cargo.", funcionesAsociadas := ["herederosPuedenTerminarAlbaceazgoArt1328"] }
  , { unidadId := "art-1329", categoria := .regla_derrotable, resumen := "No prolongación por legados o deudas pendientes salvo tenencia expresa conferida por testador.", funcionesAsociadas := ["subsisteAlbaceazgoPorPendientesArt1329"] }
  , { unidadId := "art-1330", categoria := .regla_determinista, resumen := "Obligación irrenunciable del albacea de rendir cuenta justificada al cesar.", funcionesAsociadas := ["albaceaDebeRendirCuentaArt1330"] }
  , { unidadId := "art-1331", categoria := .regla_determinista, resumen := "Liquidación de saldo en contra o a favor del albacea deducidas expensas legítimas.", funcionesAsociadas := ["ResultadoCuentasAlbaceaArt1331", "liquidarCuentasAlbaceaArt1331"] }
  , { unidadId := "art-1332", categoria := .definicion, resumen := "Definición de albacea fiduciario y encargos secretos lícitos de libre disposición.", funcionesAsociadas := ["DestinatarioEncargoFiduciarioArt1332", "encargoSecretoFiduciarioAdmisibleArt1332"] }
  , { unidadId := "art-1333", categoria := .regla_determinista, resumen := "Tres requisitos solemnes taxativos para la validez del encargo al albacea fiduciario.", funcionesAsociadas := ["RequisitosAlbaceaFiduciarioArt1333", "albaceaFiduciarioValidoArt1333"] }
  , { unidadId := "art-1334", categoria := .regla_determinista, resumen := "Límite máximo de la mitad (50 %) de la porción de libre disposición para encargos secretos.", funcionesAsociadas := ["topeLibreDisposicionEncargoSecretoBpsArt1334", "montoEncargoSecretoEnTopeArt1334"] }
  , { unidadId := "art-1335", categoria := .regla_determinista, resumen := "Juramento previo obligatorio ante el juez y caducidad por negativa a jurar.", funcionesAsociadas := ["entregaEncargoFiduciarioValidaArt1335"] }
  , { unidadId := "art-1336", categoria := .regla_mixta, resumen := "Caución mínima de la cuarta parte (25 %), ampliación judicial y devolución a los 4 años.", funcionesAsociadas := ["porcentajeCaucionAlbaceaFiduciarioBpsArt1336", "plazoDevolucionCaucionFiduciarioAniosArt1336", "caucionAlbaceaFiduciarioSuficienteArt1336", "debeDevolverseCaucionFiduciarioArt1336"] }
  , { unidadId := "art-1337", categoria := .regla_determinista, resumen := "Exención absoluta de revelar el objeto del encargo secreto o rendir cuentas.", funcionesAsociadas := ["albaceaFiduciarioObligadoARevelarOCuentaArt1337"] }
  , { unidadId := "art-1338", categoria := .regla_derrotable, resumen := "Derecho a pedir partición, tope de 5 años en pacto de proindivisión e indivisión legal.", funcionesAsociadas := ["plazoMaximoProindivisionAniosArt1338", "pactoProindivisionValidoArt1338", "puedePedirParticionArt1338"] }
  , { unidadId := "art-1339", categoria := .regla_derrotable, resumen := "Validez de la partición hecha por el difunto en tanto no sea contraria a derecho ajeno.", funcionesAsociadas := ["particionPorCausanteValidaArt1339"] }
  , { unidadId := "art-1340", categoria := .regla_derrotable, resumen := "Partición pendiente condición suspensiva mediante aseguramiento al coasignatario condicional.", funcionesAsociadas := ["coasignatarioCondicionalPideParticionArt1340", "otrosPartenAsegurandoCondicionalArt1340"] }
  , { unidadId := "art-1341", categoria := .regla_determinista, resumen := "Legitimación del comprador o cesionario de cuota para pedir partición e intervenir.", funcionesAsociadas := ["cesionarioCuotaIntervieneParticionArt1341"] }
  , { unidadId := "art-1342", categoria := .regla_determinista, resumen := "Actuación conjunta o por procurador común de herederos del coasignatario fallecido.", funcionesAsociadas := ["actuacionHerederosCoasignatarioValidaArt1342"] }
  , { unidadId := "art-1343", categoria := .regla_determinista, resumen := "Exigencia de autorización judicial para que tutores o curadores procedan a partir.", funcionesAsociadas := ["administradorPupiloPuedePartirArt1343"] }
  , { unidadId := "art-1344", categoria := .regla_determinista, resumen := "Competencia del juez de lo civil del domicilio del causante para partición judicial.", funcionesAsociadas := ["juezCompetenteParticionJudicialArt1344"] }
  , { unidadId := "art-1345", categoria := .regla_determinista, resumen := "Partición extrajudicial unánime cuando todos tienen libre disposición de bienes.", funcionesAsociadas := ["particionExtrajudicialValidaArt1345"] }
  , { unidadId := "art-1346", categoria := .regla_determinista, resumen := "Partición necesariamente judicial cuando algún coasignatario no tiene libre disposición.", funcionesAsociadas := ["particionDebeSerJudicialArt1346"] }
  , { unidadId := "art-1347", categoria := .regla_determinista, resumen := "Decisión previa por justicia ordinaria sobre derechos sucesorios, incapacidad o indignidad.", funcionesAsociadas := ["controversiaPreviaImpideParticionArt1347"] }
  , { unidadId := "art-1348", categoria := .regla_derrotable, resumen := "Suspensión de partición por litigio de propiedad si supera 50 % de masa partible.", funcionesAsociadas := ["umbralSuspensionParticionBpsArt1348", "procedeSuspensionParticionArt1348"] }
  , { unidadId := "art-1349", categoria := .regla_determinista, resumen := "Prorrateo de costas comunes de la partición entre los interesados.", funcionesAsociadas := ["cuotaCostasComunesParticionArt1349"] }
  , { unidadId := "art-1350", categoria := .regla_derrotable, resumen := "Sujeción del juez a las reglas de adjudicación salvo acuerdo legítimo y unánime.", funcionesAsociadas := ["juezSujetoAReglasAdjudicacionArt1350"] }
  , { unidadId := "art-1351", categoria := .regla_derrotable, resumen := "Tasación pericial obligatoria salvo acuerdo unánime o licitación legal.", funcionesAsociadas := ["requiereTasacionPeritosArt1351"] }
  , { unidadId := "art-1352", categoria := .regla_determinista, resumen := "Obligación de oficio de formar hijuela de deudas y responsabilidad civil por omisión.", funcionesAsociadas := ["juezResponsablePorOmitirHijuelaArt1352"] }
  , { unidadId := "art-1353", categoria := .regla_mixta, resumen := "Reglas de liquidación y adjudicación preferente de especies indivisibles, fundos y lotes.", funcionesAsociadas := ["ReglaDistribucionEspecieArt1353", "criterioAdjudicacionPreferenteArt1353"] }
  , { unidadId := "art-1354", categoria := .regla_determinista, resumen := "División de frutos y accesiones percibidos durante la indivisión entre asignatarios.", funcionesAsociadas := ["TipoAsignatarioFrutosArt1354", "tieneDerechoAFrutosDesdeAperturaArt1354"] }
  , { unidadId := "art-1355", categoria := .regla_determinista, resumen := "Cómputo de frutos pendientes como parte del valor de las especies adjudicadas.", funcionesAsociadas := ["frutosPendientesIntegranEspecieArt1355"] }
  , { unidadId := "art-1356", categoria := .regla_determinista, resumen := "Inoponibilidad a los acreedores de arreglos de mayor cuota de deuda entre herederos.", funcionesAsociadas := ["arregloMayorCuotaOponibleAAcreedorArt1356"] }
  , { unidadId := "art-1357", categoria := .regla_determinista, resumen := "Separación previa de patrimonios confundidos antes de partir la sucesión.", funcionesAsociadas := ["requiereSeparacionPreviaPatrimoniosArt1357"] }
  , { unidadId := "art-1358", categoria := .regla_determinista, resumen := "Inscripción previa de hijuela para enajenar e hipoteca legal tácita por refundiciones.", funcionesAsociadas := ["adjudicatarioPuedeEnajenarInmuebleArt1358", "inmuebleQuedaHipotecadoPorRefundicionArt1358"] }
  , { unidadId := "art-1359", categoria := .regla_determinista, resumen := "Entrega y custodia de títulos particulares y comunes de objetos divididos.", funcionesAsociadas := ["TitularTitulosDivididosArt1359", "titularTitulosObjetoDivididoArt1359"] }
  , { unidadId := "art-1360", categoria := .regla_determinista, resumen := "Efecto declarativo retroactivo de la partición y régimen de venta de cosa ajena.", funcionesAsociadas := ["enajenacionPreviaEsDeCosaAjenaArt1360"] }
  , { unidadId := "art-1361", categoria := .regla_determinista, resumen := "Acción de saneamiento por evicción en partición y prescripción de 4 años.", funcionesAsociadas := ["prescripcionSaneamientoParticionAniosArt1361", "accionSaneamientoParticionEnPlazoArt1361"] }
  , { unidadId := "art-1362", categoria := .regla_determinista, resumen := "Tres causales de improcedencia de la acción de saneamiento por evicción.", funcionesAsociadas := ["procedeSaneamientoParticionArt1362"] }
  , { unidadId := "art-1363", categoria := .regla_determinista, resumen := "Reparto a prorrata del pago de saneamiento y de la cuota del partícipe insolvente.", funcionesAsociadas := ["cuotaSaneamientoConInsolventeArt1363"] }
  , { unidadId := "art-1364", categoria := .regla_determinista, resumen := "Rescisión de partición por lesión en más de la mitad (>50 %) y límite en partición judicial.", funcionesAsociadas := ["umbralLesionEnormeParticionBpsArt1364", "procedeRescisionLesionParticionArt1364"] }
  , { unidadId := "art-1365", categoria := .regla_determinista, resumen := "Partición suplementaria por omisión involuntaria de bienes sin rescindir la partición.", funcionesAsociadas := ["omisionInvoluntariaRescindeParticionArt1365"] }
  , { unidadId := "art-1366", categoria := .regla_determinista, resumen := "Derecho de los partícipes a atajar la rescisión ofreciendo el suplemento en numerario.", funcionesAsociadas := ["puedeAtajarRescisionConNumerarioArt1366"] }
  , { unidadId := "art-1367", categoria := .regla_derrotable, resumen := "Improcedencia de nulidad o rescisión para quien enajenó su cuota, salvo error, fuerza o dolo.", funcionesAsociadas := ["enajenantePuedeIntentarRescisionArt1367"] }
  , { unidadId := "art-1368", categoria := .no_operativa, resumen := "Remisión normativa pura a las reglas generales de prescripción de acciones de nulidad y rescisión.", funcionesAsociadas := [] }
  , { unidadId := "art-1369", categoria := .regla_determinista, resumen := "Conservación de otros recursos indemnizatorios para quien no intente nulidad o rescisión.", funcionesAsociadas := ["conservaRecursosIndemnizatoriosArt1369"] }
  , { unidadId := "art-1370", categoria := .regla_derrotable, resumen := "División de deudas a prorrata de cuotas y tope del beneficio de inventario al valor heredado.", funcionesAsociadas := ["deudaExigibleAHerederoArt1370"] }
  , { unidadId := "art-1371", categoria := .regla_derrotable, resumen := "Irresponsabilidad por insolvencia de coheredero salvo excepción del Art. 1308 inciso 2.", funcionesAsociadas := ["insolvenciaHerederoGravaAOtrosArt1371"] }
  , { unidadId := "art-1372", categoria := .regla_determinista, resumen := "Acción directa de acreedores hereditarios contra herederos usufructuarios o fiduciarios.", funcionesAsociadas := ["acreedorAccionaUsufructuarioOFiduciarioArt1372"] }
  , { unidadId := "art-1373", categoria := .regla_determinista, resumen := "Confusión parcial en heredero acreedor o deudor por su cuota y acción por el resto.", funcionesAsociadas := ["saldoNoConfundidoHerederoArt1373"] }
  , { unidadId := "art-1374", categoria := .regla_determinista, resumen := "Opción de acreedores ante división testamentaria desigual y reembolso entre coherederos.", funcionesAsociadas := ["herederoExcedidoTieneIndemnizacionArt1374"] }
  , { unidadId := "art-1375", categoria := .regla_determinista, resumen := "Aplicación de la regla de inoponibilidad y reembolso a distribución convencional de deudas.", funcionesAsociadas := ["convenioDeudasTieneReembolsoArt1375"] }
  , { unidadId := "art-1376", categoria := .regla_determinista, resumen := "Imputación de cargas testamentarias comunes a los herederos salvo gravamen particular.", funcionesAsociadas := ["cargaTestamentariaEsDeHerederosEnComunArt1376"] }
  , { unidadId := "art-1377", categoria := .regla_derrotable, resumen := "Devengo diario y exigibilidad de legados de pensiones periódicas y alimenticias.", funcionesAsociadas := ["pensionExigibleAlInicioSinRestitucionArt1377"] }
  , { unidadId := "art-1378", categoria := .regla_determinista, resumen := "Contribución subsidiaria de legatarios a legítimas, mejoras y deudas en falta de herederos.", funcionesAsociadas := ["legatarioDebeContribuirArt1378"] }
  , { unidadId := "art-1379", categoria := .regla_determinista, resumen := "Prorrateo y orden de prelación en la contribución de legatarios ordinarios, exonerados y alimenticios.", funcionesAsociadas := ["CategoriaLegatarioContribucionArt1379", "prioridadContribucionLegatarioArt1379"] }
  , { unidadId := "art-1380", categoria := .regla_determinista, resumen := "Límite de responsabilidad del legatario gravado hasta el provecho obtenido en la sucesión.", funcionesAsociadas := ["topeResponsabilidadLegatarioGravadoArt1380"] }
  , { unidadId := "art-1381", categoria := .regla_determinista, resumen := "Acción hipotecaria solidaria sobre varios inmuebles sucesorios y reparto del insolvente.", funcionesAsociadas := ["acreedorHipotecarioAccionSolidariaArt1381"] }
  , { unidadId := "art-1382", categoria := .regla_derrotable, resumen := "Subrogación legal del legatario que paga hipoteca o prenda sobre la especie legada.", funcionesAsociadas := ["legatarioSubrogadoContraHerederosArt1382"] }
  , { unidadId := "art-1383", categoria := .regla_determinista, resumen := "Deducción del gravamen pecuniario probado en legados con causa onerosa realizada.", funcionesAsociadas := ["baseContribucionLegadoOnerosoArt1383"] }
  , { unidadId := "art-1384", categoria := .regla_determinista, resumen := "División de cargas y deudas entre nudo propietario y usufructuario y reintegro de capital.", funcionesAsociadas := ["usufructuarioTieneDerechoReintegroCapitalArt1384"] }
  , { unidadId := "art-1385", categoria := .regla_determinista, resumen := "Ausencia de indemnización o interés por cargas impuestas expresamente al usufructuario o propietario.", funcionesAsociadas := ["cargaExpresaUsufructoGeneraIndemnizacionArt1385"] }
  , { unidadId := "art-1386", categoria := .regla_derrotable, resumen := "Asignación de pensiones periódicas al usufructuario sin indemnización salvo disposición distinta.", funcionesAsociadas := ["pensionPeriodicaUsufructoCargoUsufructuarioArt1386"] }
  , { unidadId := "art-1387", categoria := .regla_derrotable, resumen := "Sujeción del usufructo constituido en partición a las reglas del Art. 1384 salvo acuerdo.", funcionesAsociadas := ["usufructoParticionSigueArt1384"] }
  , { unidadId := "art-1388", categoria := .regla_determinista, resumen := "Distribución de cargas y cargas periódicas entre propietario fiduciario y fideicomisario.", funcionesAsociadas := ["fiduciarioTieneDerechoReintegroArt1388"] }
  , { unidadId := "art-1389", categoria := .regla_determinista, resumen := "Opciones de ejercicio de acciones de acreedores testamentarios entre partición, convenio o Art. 1376.", funcionesAsociadas := ["BaseAccionAcreedorTestamentarioArt1389", "accionAcreedorTestamentarioValidaArt1389"] }
  , { unidadId := "art-1390", categoria := .regla_derrotable, resumen := "Prelación de acreedores hereditarios frente a legatarios y pago inmediato con caución o exención.", funcionesAsociadas := ["puedePagarLegadoInmediatamenteArt1390"] }
  , { unidadId := "art-1391", categoria := .regla_determinista, resumen := "Imputación de gastos necesarios de entrega como parte integrante de los legados.", funcionesAsociadas := ["valorTotalLegadoConEntregaArt1391"] }
  , { unidadId := "art-1392", categoria := .regla_determinista, resumen := "Rebaja proporcional a prorrata de todos los legados ante insuficiencia del caudal.", funcionesAsociadas := ["legadoRebajadoAProrrataArt1392"] }
  , { unidadId := "art-1393", categoria := .regla_determinista, resumen := "Suspensión de demanda o ejecución contra herederos durante los 8 días siguientes a la muerte.", funcionesAsociadas := ["diasEsperaDemandaHerederosArt1393", "puedeDemandarOEjecutarHerederosArt1393"] }
  , { unidadId := "art-1394", categoria := .definicion, resumen := "Definición y preferencia patrimonial del beneficio de separación para acreedores sucesorios.", funcionesAsociadas := ["AlcanceBeneficioSeparacionArt1394", "efectoBeneficioSeparacionArt1394"] }
  , { unidadId := "art-1395", categoria := .regla_determinista, resumen := "Procedencia del beneficio de separación aun en créditos a día cierto o bajo condición.", funcionesAsociadas := ["beneficioSeparacionProcedePorPlazoOCondicionArt1395"] }
  , { unidadId := "art-1396", categoria := .regla_derrotable, resumen := "Extinción del beneficio por prescripción, reconocimiento del heredero o confusión irreconocible.", funcionesAsociadas := ["beneficioSeparacionVigenteArt1396"] }
  , { unidadId := "art-1397", categoria := .regla_determinista, resumen := "Exclusión de acreedores propios del heredero respecto del beneficio de separación.", funcionesAsociadas := ["acreedorPropioHerederoPuedePedirSeparacionArt1397"] }
  , { unidadId := "art-1398", categoria := .regla_determinista, resumen := "Aprovechamiento del beneficio obtenido por los demás acreedores sucesorios no prescritos.", funcionesAsociadas := ["acreedorSucesorioAprovechaSeparacionArt1398"] }
  , { unidadId := "art-1399", categoria := .regla_determinista, resumen := "Subsidiariedad de acción sobre bienes propios del heredero tras agotar los bienes separados.", funcionesAsociadas := ["procedeAccionContraBienesHerederoArt1399"] }
  , { unidadId := "art-1400", categoria := .regla_derrotable, resumen := "Rescisión de enajenaciones e hipotecas del heredero dentro de los 6 meses desde apertura.", funcionesAsociadas := ["plazoRescisionEnajenacionHerederoMesesArt1400", "enajenacionHerederoRescindibleArt1400"] }
  , { unidadId := "art-1401", categoria := .regla_determinista, resumen := "Inscripción registral del auto que concede separación cuando existan bienes raíces.", funcionesAsociadas := ["autoSeparacionInscritoValidoArt1401"] }
  , { unidadId := "art-1402", categoria := .definicion, resumen := "Definición de donación entre vivos como transferencia gratuita, irrevocable y aceptada.", funcionesAsociadas := ["ElementosDonacionEntreVivosArt1402", "esDonacionEntreVivosArt1402"] }
  , { unidadId := "art-1403", categoria := .regla_derrotable, resumen := "Regla general de habilidad para donar entre vivos salvo incapacidad declarada por ley.", funcionesAsociadas := ["habilParaDonarArt1403"] }
  , { unidadId := "art-1404", categoria := .regla_derrotable, resumen := "Inhabilidad de quienes no tienen libre administración de bienes salvo requisitos legales.", funcionesAsociadas := ["puedeDonarSinLibreAdministracionArt1404"] }
  , { unidadId := "art-1405", categoria := .regla_derrotable, resumen := "Capacidad general para recibir donaciones salvo incapacidad legal expresa.", funcionesAsociadas := ["capazDeRecibirDonacionArt1405"] }
  , { unidadId := "art-1406", categoria := .regla_derrotable, resumen := "Requisito de existencia del donatario al donar y al cumplirse la condición suspensiva.", funcionesAsociadas := ["donatarioCumpleExistenciaArt1406"] }
  , { unidadId := "art-1407", categoria := .regla_determinista, resumen := "Extensión de las incapacidades sucesorias del Art. 1006 a las donaciones entre vivos.", funcionesAsociadas := ["incapazParaDonacionPorArt1006Art1407"] }
  , { unidadId := "art-1408", categoria := .regla_determinista, resumen := "Nulidad de donación al curador antes de presentar cuentas de curaduría y pagar saldo.", funcionesAsociadas := ["donacionACuradorValidaArt1408"] }
  , { unidadId := "art-1409", categoria := .regla_derrotable, resumen := "No presunción de la donación entre vivos salvo casos expresamente previstos por ley.", funcionesAsociadas := ["donacionSePresumeArt1409"] }
  , { unidadId := "art-1410", categoria := .regla_derrotable, resumen := "Irrelevancia donatoria de repudiar o incumplir condición y sustitución judicial de acreedores.", funcionesAsociadas := ["repudioOIncumplimientoEsDonacionArt1410", "acreedoresSustituyenAlDeudorArt1410"] }
  , { unidadId := "art-1411", categoria := .regla_determinista, resumen := "Exclusión de comodato y mutuo sin interés; calificación de donación en remisión de réditos.", funcionesAsociadas := ["actoSobreUsoOCapitalEsDonacionArt1411"] }
  , { unidadId := "art-1412", categoria := .regla_determinista, resumen := "Exclusión de servicios personales gratuitos del concepto de donación entre vivos.", funcionesAsociadas := ["servicioGratuitoEsDonacionArt1412"] }
  , { unidadId := "art-1413", categoria := .regla_determinista, resumen := "Distinción entre garantías por terceros o deudor solvente frente a remisión o pago indebido.", funcionesAsociadas := ["garantiaORemisionEsDonacionArt1413"] }
  , { unidadId := "art-1414", categoria := .regla_determinista, resumen := "Requisito de ventaja apreciable en dinero correlativa a la disminución patrimonial.", funcionesAsociadas := ["existeDonacionPorCorrelacionPatrimonialArt1414"] }
  , { unidadId := "art-1415", categoria := .regla_determinista, resumen := "Exclusión de la omisión de interrumpir la prescripción como acto de donación.", funcionesAsociadas := ["omisionInterrumpirPrescripcionEsDonacionArt1415"] }
  , { unidadId := "art-1416", categoria := .regla_determinista, resumen := "Solemnidad de escritura pública e inscripción registral para donación de bienes raíces.", funcionesAsociadas := ["donacionORemisionInmuebleValidaArt1416"] }
  , { unidadId := "art-1417", categoria := .regla_determinista, resumen := "Insinuación judicial obligatoria en donaciones que excedan de USD 800 y nulidad en el exceso.", funcionesAsociadas := ["umbralInsinuacionDonacionUSDArt1417", "requiereInsinuacionDonacionArt1417", "montoEfectivoDonacionSinInsinuacionArt1417"] }
  , { unidadId := "art-1418", categoria := .regla_determinista, resumen := "Insinuación de donaciones periódicas si la suma en un quinquenio (5 años) excede USD 800.", funcionesAsociadas := ["quinquenioAniosArt1418", "umbralInsinuacionQuinquenioUSDArt1418", "montoQuinquenioPeriodicoArt1418", "requiereInsinuacionPeriodicaArt1418"] }
  , { unidadId := "art-1419", categoria := .regla_determinista, resumen := "Exigencia escrita de plazo o condición y sujeción a escritura pública, insinuación e inscripción.", funcionesAsociadas := ["donacionPlazoOCondicionalValidaArt1419"] }
  , { unidadId := "art-1420", categoria := .regla_determinista, resumen := "Escritura pública causal e insinuación en donaciones con causa onerosa.", funcionesAsociadas := ["donacionCausaOnerosaValidaArt1420"] }
  , { unidadId := "art-1421", categoria := .regla_determinista, resumen := "Descuento del gravamen pecuniario impuesto al donatario para el cálculo de insinuación.", funcionesAsociadas := ["requiereInsinuacionConGravamenArt1421"] }
  , { unidadId := "art-1422", categoria := .regla_determinista, resumen := "Exención de insinuación y de escritura adicional en donaciones en capitulaciones matrimoniales.", funcionesAsociadas := ["donacionCapitulacionesExentaArt1422"] }
  , { unidadId := "art-1423", categoria := .regla_determinista, resumen := "Inventario solemne obligatorio bajo nulidad en donaciones universales y reserva de omitidos.", funcionesAsociadas := ["donacionUniversalValidaArt1423", "bienOmitidoEnInventarioReservadoArt1423"] }
  , { unidadId := "art-1424", categoria := .regla_mixta, resumen := "Reserva obligatoria y derecho a exigir asignación suficiente para congrua subsistencia.", funcionesAsociadas := ["donanteTotalExigeCongruaSubsistenciaArt1424"] }
  , { unidadId := "art-1425", categoria := .regla_determinista, resumen := "Prohibición de comprender bienes futuros del donante en donaciones a título universal.", funcionesAsociadas := ["donacionUniversalIncluyeBienesFuturosArt1425"] }
  , { unidadId := "art-1426", categoria := .regla_determinista, resumen := "Extensión del requisito de insinuación del Art. 1417 a donaciones fideicomisarias.", funcionesAsociadas := ["donacionFideicomisariaRequiereInsinuacionArt1426"] }
  , { unidadId := "art-1427", categoria := .regla_determinista, resumen := "Legitimados para aceptar donaciones entre vivos y remisión a validez sucesoria.", funcionesAsociadas := ["aceptacionDonacionValidaArt1427"] }
  , { unidadId := "art-1428", categoria := .regla_determinista, resumen := "Facultad de revocar libremente la donación mientras no se notifique la aceptación al donante.", funcionesAsociadas := ["donantePuedeRevocarAdLibitumArt1428"] }
  , { unidadId := "art-1429", categoria := .regla_determinista, resumen := "Irrevocabilidad de donación fideicomisaria por aceptación del fiduciario.", funcionesAsociadas := ["donacionFideicomisariaIrrevocableArt1429"] }
  , { unidadId := "art-1430", categoria := .regla_determinista, resumen := "Alteración o revocación de común acuerdo entre donante y fiduciario sin oposición del fideicomisario.", funcionesAsociadas := ["puedenAlterarORevocarFideicomisoArt1430"] }
  , { unidadId := "art-1431", categoria := .regla_determinista, resumen := "Inaplicabilidad del derecho de transmisión sucesorio (Art. 999) a donaciones entre vivos.", funcionesAsociadas := ["aplicaDerechoTransmisionArt999DonacionArt1431"] }
  , { unidadId := "art-1432", categoria := .no_operativa, resumen := "Remisión supletoria pura a reglas de asignaciones testamentarias y reglas generales de contratos.", funcionesAsociadas := [] }
  , { unidadId := "art-1433", categoria := .regla_determinista, resumen := "Beneficio de competencia del donante gratuito frente a acciones de cumplimiento o entrega.", funcionesAsociadas := ["donanteGozaBeneficioCompetenciaArt1433"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b13_albacea_fiduciario_nunca_revela_ni_rinde_cuenta_art1337 :
    ∀ (s : Bool), albaceaFiduciarioObligadoARevelarOCuentaArt1337 s = false := by
  intro s
  rfl

theorem thm_cc_b13_proindivision_supera_cinco_anios_invalida_art1338 :
    ∀ (e : Bool) (a : Anios),
      a.valor > 5 → pactoProindivisionValidoArt1338 e a = false := by
  intro e a ha
  unfold pactoProindivisionValidoArt1338 plazoMaximoProindivisionAniosArt1338
  have hd : decide (a.valor ≤ 5) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hd]

theorem thm_cc_b13_monto_sin_insinuacion_acotado_800_art1417 :
    ∀ (v : DolaresUSD),
      (montoEfectivoDonacionSinInsinuacionArt1417 v false).valor ≤ 800 := by
  intro v
  unfold montoEfectivoDonacionSinInsinuacionArt1417 umbralInsinuacionDonacionUSDArt1417
  simp only [Bool.false_eq_true, ↓reduceIte]
  exact Nat.min_le_right _ 800

theorem thm_cc_b13_beneficio_inventario_acota_deuda_heredero_art1370 :
    ∀ (d v : CentavosUSD) (c : PuntosBase),
      (deudaExigibleAHerederoArt1370 d v c true).valor ≤ v.valor := by
  intro d v c
  unfold deudaExigibleAHerederoArt1370
  simp only [↓reduceIte]
  exact Nat.min_le_right _ _

theorem thm_cc_b13_herederos_inmunes_ocho_dias_art1393 :
    ∀ (d : Dias),
      d.valor ≤ 8 → puedeDemandarOEjecutarHerederosArt1393 d = false := by
  intro d hd
  unfold puedeDemandarOEjecutarHerederosArt1393 diasEsperaDemandaHerederosArt1393
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_cc_b13_acreedor_propio_sin_separacion_art1397 :
    ∀ (b : Bool), acreedorPropioHerederoPuedePedirSeparacionArt1397 b = false := by
  intro b
  rfl

theorem thm_cc_b13_donacion_universal_excluye_bienes_futuros_art1425 :
    ∀ (b : Bool), donacionUniversalIncluyeBienesFuturosArt1425 b = false := by
  intro b
  rfl

theorem thm_cc_b13_beneficio_competencia_donante_gratuito_art1433 :
    donanteGozaBeneficioCompetenciaArt1433 true = true ∧
    donanteGozaBeneficioCompetenciaArt1433 false = false := by
  decide

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    albaceazgoPrefijadoVigenteArt1324 ⟨3⟩ ⟨3⟩ = true ∧
    albaceazgoPrefijadoVigenteArt1324 ⟨3⟩ ⟨4⟩ = false ∧
    albaceazgoSinPlazoEnTerminoArt1325 false ⟨0⟩ = true ∧
    albaceazgoSinPlazoEnTerminoArt1325 false ⟨1⟩ = true ∧
    albaceazgoSinPlazoEnTerminoArt1325 false ⟨2⟩ = false ∧
    prorrogaJudicialAlbaceazgoValidaArt1326 true ⟨1⟩ = true ∧
    prorrogaJudicialAlbaceazgoValidaArt1326 true ⟨2⟩ = false ∧
    plazoAlbaceazgoImpideParticionArt1327 true = false ∧
    herederosPuedenTerminarAlbaceazgoArt1328 true false = true ∧
    subsisteAlbaceazgoPorPendientesArt1329 true true = true ∧
    subsisteAlbaceazgoPorPendientesArt1329 true false = false ∧
    albaceaDebeRendirCuentaArt1330 true true = true ∧
    liquidarCuentasAlbaceaArt1331 ⟨5000⟩ ⟨3000⟩ = { albaceaDebePagar := true, montoSaldo := ⟨2000⟩ } ∧
    liquidarCuentasAlbaceaArt1331 ⟨2000⟩ ⟨3000⟩ = { albaceaDebePagar := false, montoSaldo := ⟨1000⟩ } ∧
    encargoSecretoFiduciarioAdmisibleArt1332 .albacea true true = true ∧
    albaceaFiduciarioValidoArt1333 ⟨true, true, false, true⟩ = true ∧
    albaceaFiduciarioValidoArt1333 ⟨true, true, true, true⟩ = false ∧
    montoEncargoSecretoEnTopeArt1334 ⟨10000⟩ ⟨4999⟩ = true ∧
    montoEncargoSecretoEnTopeArt1334 ⟨10000⟩ ⟨5000⟩ = true ∧
    montoEncargoSecretoEnTopeArt1334 ⟨10000⟩ ⟨5001⟩ = false ∧
    entregaEncargoFiduciarioValidaArt1335 true false = true ∧
    entregaEncargoFiduciarioValidaArt1335 true true = false ∧
    caucionAlbaceaFiduciarioSuficienteArt1336 ⟨10000⟩ ⟨2499⟩ false false = false ∧
    caucionAlbaceaFiduciarioSuficienteArt1336 ⟨10000⟩ ⟨2500⟩ false false = true ∧
    caucionAlbaceaFiduciarioSuficienteArt1336 ⟨10000⟩ ⟨2501⟩ false false = true ∧
    debeDevolverseCaucionFiduciarioArt1336 ⟨3⟩ = false ∧
    debeDevolverseCaucionFiduciarioArt1336 ⟨4⟩ = true ∧
    debeDevolverseCaucionFiduciarioArt1336 ⟨5⟩ = true := by
  decide

example :
    pactoProindivisionValidoArt1338 false ⟨4⟩ = true ∧
    pactoProindivisionValidoArt1338 false ⟨5⟩ = true ∧
    pactoProindivisionValidoArt1338 false ⟨6⟩ = false ∧
    puedePedirParticionArt1338 false false = true ∧
    puedePedirParticionArt1338 true false = false ∧
    particionPorCausanteValidaArt1339 true false = true ∧
    particionPorCausanteValidaArt1339 true true = false ∧
    coasignatarioCondicionalPideParticionArt1340 true false = false ∧
    otrosPartenAsegurandoCondicionalArt1340 true false = true ∧
    cesionarioCuotaIntervieneParticionArt1341 true = true ∧
    actuacionHerederosCoasignatarioValidaArt1342 false true = true ∧
    administradorPupiloPuedePartirArt1343 true = true ∧
    juezCompetenteParticionJudicialArt1344 true true = true ∧
    particionExtrajudicialValidaArt1345 true true = true ∧
    particionDebeSerJudicialArt1346 true true = true ∧
    controversiaPreviaImpideParticionArt1347 true = true ∧
    procedeSuspensionParticionArt1348 true true 4999 10000 = false ∧
    procedeSuspensionParticionArt1348 true true 5000 10000 = false ∧
    procedeSuspensionParticionArt1348 true true 5001 10000 = true ∧
    cuotaCostasComunesParticionArt1349 ⟨10000⟩ ⟨2500⟩ = ⟨2500⟩ ∧
    juezSujetoAReglasAdjudicacionArt1350 false = true ∧
    requiereTasacionPeritosArt1351 false false = true ∧
    juezResponsablePorOmitirHijuelaArt1352 true = true ∧
    criterioAdjudicacionPreferenteArt1353 true true false = .mejorOfertaConLicitadores ∧
    criterioAdjudicacionPreferenteArt1353 true false true = .preferenciaLegitimarioEnTasacion ∧
    tieneDerechoAFrutosDesdeAperturaArt1354 .asignatarioEspeciePura false = true ∧
    tieneDerechoAFrutosDesdeAperturaArt1354 .legatarioGeneroOCantidad false = false ∧
    tieneDerechoAFrutosDesdeAperturaArt1354 .legatarioGeneroOCantidad true = true ∧
    frutosPendientesIntegranEspecieArt1355 true = true ∧
    arregloMayorCuotaOponibleAAcreedorArt1356 true false = false ∧
    requiereSeparacionPreviaPatrimoniosArt1357 true = true ∧
    adjudicatarioPuedeEnajenarInmuebleArt1358 false = false ∧
    inmuebleQuedaHipotecadoPorRefundicionArt1358 true = true := by
  decide

example :
    titularTitulosObjetoDivididoArt1359 false true = .asignatarioMayorParte ∧
    enajenacionPreviaEsDeCosaAjenaArt1360 true = true ∧
    accionSaneamientoParticionEnPlazoArt1361 ⟨3⟩ = true ∧
    accionSaneamientoParticionEnPlazoArt1361 ⟨4⟩ = true ∧
    accionSaneamientoParticionEnPlazoArt1361 ⟨5⟩ = false ∧
    procedeSaneamientoParticionArt1362 false false false = true ∧
    procedeSaneamientoParticionArt1362 true false false = false ∧
    cuotaSaneamientoConInsolventeArt1363 ⟨9000⟩ ⟨7500⟩ ⟨2500⟩ = ⟨3000⟩ ∧
    procedeRescisionLesionParticionArt1364 10000 4999 false false = false ∧
    procedeRescisionLesionParticionArt1364 10000 5000 false false = false ∧
    procedeRescisionLesionParticionArt1364 10000 5001 false false = true ∧
    procedeRescisionLesionParticionArt1364 10000 6000 true false = false ∧
    omisionInvoluntariaRescindeParticionArt1365 true = false ∧
    puedeAtajarRescisionConNumerarioArt1366 true = true ∧
    enajenantePuedeIntentarRescisionArt1367 true false = false ∧
    enajenantePuedeIntentarRescisionArt1367 true true = true ∧
    conservaRecursosIndemnizatoriosArt1369 true = true ∧
    deudaExigibleAHerederoArt1370 ⟨10000⟩ ⟨2000⟩ ⟨5000⟩ true = ⟨2000⟩ ∧
    insolvenciaHerederoGravaAOtrosArt1371 false = false ∧
    acreedorAccionaUsufructuarioOFiduciarioArt1372 true = true ∧
    saldoNoConfundidoHerederoArt1373 ⟨10000⟩ ⟨2500⟩ = ⟨7500⟩ ∧
    herederoExcedidoTieneIndemnizacionArt1374 true true = true ∧
    convenioDeudasTieneReembolsoArt1375 true true = true ∧
    cargaTestamentariaEsDeHerederosEnComunArt1376 false = true ∧
    pensionExigibleAlInicioSinRestitucionArt1377 true false = true ∧
    legatarioDebeContribuirArt1378 true false true = true ∧
    prioridadContribucionLegatarioArt1379 .ordinario = 1 ∧
    prioridadContribucionLegatarioArt1379 .exoneradoExpresamente = 2 ∧
    prioridadContribucionLegatarioArt1379 .obraPiaOBeneficencia = 3 ∧
    prioridadContribucionLegatarioArt1379 .estrictamenteAlimenticioForzoso = 4 ∧
    topeResponsabilidadLegatarioGravadoArt1380 ⟨1000⟩ ⟨1500⟩ true = ⟨1000⟩ ∧
    acreedorHipotecarioAccionSolidariaArt1381 true = true := by
  decide

example :
    legatarioSubrogadoContraHerederosArt1382 true false false = true ∧
    baseContribucionLegadoOnerosoArt1383 ⟨5000⟩ ⟨1200⟩ true true = ⟨3800⟩ ∧
    usufructuarioTieneDerechoReintegroCapitalArt1384 false true = true ∧
    cargaExpresaUsufructoGeneraIndemnizacionArt1385 true = false ∧
    pensionPeriodicaUsufructoCargoUsufructuarioArt1386 true false = true ∧
    usufructoParticionSigueArt1384 false = true ∧
    fiduciarioTieneDerechoReintegroArt1388 false = true ∧
    fiduciarioTieneDerechoReintegroArt1388 true = false ∧
    accionAcreedorTestamentarioValidaArt1389 .conformeArt1376 false = true ∧
    puedePagarLegadoInmediatamenteArt1390 false false false true false = true ∧
    puedePagarLegadoInmediatamenteArt1390 false false true true false = false ∧
    valorTotalLegadoConEntregaArt1391 ⟨5000⟩ ⟨250⟩ = ⟨5250⟩ ∧
    legadoRebajadoAProrrataArt1392 4000 5000 10000 = 2000 ∧
    puedeDemandarOEjecutarHerederosArt1393 ⟨7⟩ = false ∧
    puedeDemandarOEjecutarHerederosArt1393 ⟨8⟩ = false ∧
    puedeDemandarOEjecutarHerederosArt1393 ⟨9⟩ = true ∧
    efectoBeneficioSeparacionArt1394 true = .preferenciaSobreBienesDifunto ∧
    beneficioSeparacionProcedePorPlazoOCondicionArt1395 true = true ∧
    beneficioSeparacionVigenteArt1396 false false false = true ∧
    beneficioSeparacionVigenteArt1396 false true false = false ∧
    acreedorSucesorioAprovechaSeparacionArt1398 true false false = true ∧
    procedeAccionContraBienesHerederoArt1399 true true = true ∧
    enajenacionHerederoRescindibleArt1400 ⟨5⟩ false true = true ∧
    enajenacionHerederoRescindibleArt1400 ⟨6⟩ false true = true ∧
    enajenacionHerederoRescindibleArt1400 ⟨7⟩ false true = false ∧
    autoSeparacionInscritoValidoArt1401 true true = true := by
  decide

example :
    esDonacionEntreVivosArt1402 ⟨true, true, true⟩ = true ∧
    habilParaDonarArt1403 false = true ∧
    puedeDonarSinLibreAdministracionArt1404 false false = false ∧
    capazDeRecibirDonacionArt1405 false = true ∧
    donatarioCumpleExistenciaArt1406 true false false false = true ∧
    incapazParaDonacionPorArt1006Art1407 true = true ∧
    donacionACuradorValidaArt1408 true true = true ∧
    donacionSePresumeArt1409 false = false ∧
    repudioOIncumplimientoEsDonacionArt1410 true = false ∧
    acreedoresSustituyenAlDeudorArt1410 true = true ∧
    actoSobreUsoOCapitalEsDonacionArt1411 true false true = false ∧
    actoSobreUsoOCapitalEsDonacionArt1411 false false true = true ∧
    servicioGratuitoEsDonacionArt1412 true = false ∧
    garantiaORemisionEsDonacionArt1413 false false true = true ∧
    existeDonacionPorCorrelacionPatrimonialArt1414 true true = true ∧
    omisionInterrumpirPrescripcionEsDonacionArt1415 true = false ∧
    donacionORemisionInmuebleValidaArt1416 true true = true ∧
    requiereInsinuacionDonacionArt1417 ⟨799⟩ = false ∧
    requiereInsinuacionDonacionArt1417 ⟨800⟩ = false ∧
    requiereInsinuacionDonacionArt1417 ⟨801⟩ = true ∧
    montoEfectivoDonacionSinInsinuacionArt1417 ⟨1500⟩ false = ⟨800⟩ ∧
    montoQuinquenioPeriodicoArt1418 ⟨160⟩ = ⟨800⟩ ∧
    requiereInsinuacionPeriodicaArt1418 ⟨799⟩ = false ∧
    requiereInsinuacionPeriodicaArt1418 ⟨800⟩ = false ∧
    requiereInsinuacionPeriodicaArt1418 ⟨801⟩ = true ∧
    donacionPlazoOCondicionalValidaArt1419 true true = true ∧
    donacionCausaOnerosaValidaArt1420 true true true = true ∧
    requiereInsinuacionConGravamenArt1421 ⟨1000⟩ ⟨200⟩ = false ∧
    requiereInsinuacionConGravamenArt1421 ⟨1001⟩ ⟨200⟩ = true ∧
    donacionCapitulacionesExentaArt1422 true true = true ∧
    donacionUniversalValidaArt1423 true true true true = true ∧
    bienOmitidoEnInventarioReservadoArt1423 true = true ∧
    donanteTotalExigeCongruaSubsistenciaArt1424 true false = true ∧
    donacionFideicomisariaRequiereInsinuacionArt1426 ⟨801⟩ = true ∧
    aceptacionDonacionValidaArt1427 false false false false true = true ∧
    donantePuedeRevocarAdLibitumArt1428 true false = true ∧
    donantePuedeRevocarAdLibitumArt1428 true true = false ∧
    donacionFideicomisariaIrrevocableArt1429 true = true ∧
    puedenAlterarORevocarFideicomisoArt1430 true true false = true ∧
    aplicaDerechoTransmisionArt999DonacionArt1431 true = false := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque13
