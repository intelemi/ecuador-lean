import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque05

Formalización granular integral de las 110 unidades del Bloque05 del
**Código Civil** (`codigo-civil`, Arts. 444–553):
- Libro I, Título XIX: Administración de los tutores y curadores relativamente a los bienes
  (solidaridad y subsidiariedad, rendición de cuentas, juramento estimatorio, prescripción de
  4 años, guardador putativo y agente oficioso, Arts. 444–452)
- Libro I, Título XX: Reglas especiales relativas a la tutela (crianza, educación, peculio
  profesional y derogación del Art. 462, Arts. 453–462)
- Libro I, Título XXI: Curaduría del disipador, ebrio consuetudinario y toxicómano (interdicción,
  4to grado, 3 carteles, rehabilitación y derogación del Art. 473, Arts. 463–477)
- Libro I, Título XXII: Curaduría de la persona con demencia (declaratoria de inconstitucionalidad
  de Arts. 478–487 y 489; empleo de frutos y capitales en Art. 488, Arts. 478–489)
- Libro I, Título XXIII: Curaduría de la persona sorda (Arts. 490–493)
- Libro I, Título XXIV: Curadurías de bienes (ausentes, herencia yacente con plazo de 4 años,
  derechos eventuales del hijo póstumo, Arts. 494–512)
- Libro I, Títulos XXV–XXVI: Curadores adjuntos y curadores especiales (Arts. 513–516)
- Libro I, Título XXVII: Incapacidades y excusas (18 años, 2 años restantes, 3 días de denuncia,
  65 años, 2 guardas, 5 hijos, 10 años continuos, 30 días + 4 días/50 km, Arts. 517–544)
- Libro I, Título XXVIII: Remuneración de los tutores y curadores (la décima de frutos, gastos
  separados, imputación testamentaria, interinos, fraude y gratuidad, Arts. 545–553).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque05

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque05"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-444", "art-445", "art-446", "art-447", "art-448", "art-449", "art-450", "art-451"
  , "art-452", "art-453", "art-454", "art-455", "art-456", "art-457", "art-458", "art-459"
  , "art-460", "art-461", "art-462", "art-463", "art-464", "art-465", "art-466", "art-467"
  , "art-468", "art-469", "art-470", "art-471", "art-472", "art-473", "art-474", "art-475"
  , "art-476", "art-477", "art-478", "art-479", "art-480", "art-481", "art-482", "art-483"
  , "art-484", "art-485", "art-486", "art-487", "art-488", "art-489", "art-490", "art-491"
  , "art-492", "art-493", "art-494", "art-495", "art-496", "art-497", "art-498", "art-499"
  , "art-500", "art-501", "art-502", "art-503", "art-504", "art-505", "art-506", "art-507"
  , "art-508", "art-509", "art-510", "art-511", "art-512", "art-513", "art-514", "art-515"
  , "art-516", "art-517", "art-518", "art-519", "art-520", "art-521", "art-522", "art-523"
  , "art-524", "art-525", "art-526", "art-527", "art-528", "art-529", "art-530", "art-531"
  , "art-532", "art-533", "art-534", "art-535", "art-536", "art-537", "art-538", "art-539"
  , "art-540", "art-541", "art-542", "art-543", "art-544", "art-545", "art-546", "art-547"
  , "art-548", "art-549", "art-550", "art-551", "art-552", "art-553"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ResponsabilidadGuardadorArt444 where
  | solidaria
  | directaYSubsidiaria
  | soloDirecta
  deriving DecidableEq, Repr, BEq

inductive EfectoGuardadorPutativoArt451 where
  | obligadoConRetribucionYConfirmable
  | obligadoSoloVentajaPositiva
  | removidoSinEmolumentos
  deriving DecidableEq, Repr, BEq

inductive AlcanceCuradorConyugeArt470 where
  | sociedadConyugalYTutelaHijos
  | soloSociedadConyugal
  | soloTutelaHijos
  | sinIntervencion
  deriving DecidableEq, Repr, BEq

inductive CausaFinCuraduriaBienesArt512 where
  | regresoOPosesionProvisionalAusente
  | procuradorGeneralOFallecimientoAusente
  | aceptacionODepositoHerenciaYacente
  | partoEnDerechosPostumo
  | extincionOInversionCompletaBienes
  deriving DecidableEq, Repr, BEq

inductive RegimenImpedimentoGuardaArt517 where
  | incapacidadProhibida
  | excusaFacultativa
  deriving DecidableEq, Repr, BEq

inductive EfectoExcusaAsignacionArt549 where
  | conservaIntegra
  | pierdeTotalmente
  | pierdeParteProporcional
  deriving DecidableEq, Repr, BEq

inductive SancionMalaAdminDecimaArt552 where
  | sinSancion
  | pierdeDecimaEnBienesDeteriorados
  | pierdeYRestituyeTodaDecima
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 444 CC: responsabilidad solidaria si administran conjuntamente; si la administración fue
    dividida por testador o juez, cada uno responde directamente de sus actos y subsidiariamente
    por los demás si pudo impedir la torcida administración (extensible a generales y adjuntos). -/
def responsabilidadAdministracionArt444
    (adminConjunta divididaPorTestadorOJuez pudoImpedirTorcidaAdmin : Bool) : ResponsabilidadGuardadorArt444 :=
  if adminConjunta then .solidaria
  else if divididaPorTestadorOJuez && pudoImpedirTorcidaAdmin then .directaYSubsidiaria
  else .soloDirecta

/-- Art. 445 CC: cesa la responsabilidad subsidiaria cuando los guardadores con administración
    dividida por testador o juez administran en diversos cantones. -/
def aplicaResponsabilidadSubsidiariaCantonArt445
    (divididaPorTestadorOJuez mismoCanton : Bool) : Bool :=
  !divididaPorTestadorOJuez || mismoCanton

/-- Art. 446 CC: la división por mero acuerdo privado mantiene la responsabilidad solidaria. -/
def esSolidariaPorDivisionPrivadaArt446 (divididaSoloPorAcuerdoPrivado : Bool) : Bool :=
  divididaSoloPorAcuerdoPrivado

/-- Art. 447 CC: cierre de cuenta de administración discutida por quien recibe bienes y con
    aprobación judicial cuando se transfiere a otro guardador. -/
def cuentaCerradaValidaArt447
    (discutidaPorReceptor transfiereAOtroGuardador aprobacionJudicial : Bool) : Bool :=
  discutidaPorReceptor && (!transfiereAOtroGuardador || aprobacionJudicial)

/-- Art. 448 CC: condena por cuantía apreciada y jurada (incluido lucro cesante) ante falta de
    cuenta verdadera con inventario/existencias, dolo o culpa grave, sujeta a moderación judicial. -/
def procedeCondenaJuramentoPupiloArt448
    (omiteCuentaOInventario doloOCulpaGrave : Bool) : Bool :=
  omiteCuentaOInventario || doloOCulpaGrave

/-- Art. 449 CC: pago de intereses corrientes sobre el saldo en contra desde el cierre o mora,
    y cobro sobre el saldo a favor desde que cerrada la cuenta se pidan. -/
def devengaInteresesSaldoArt449
    (saldoEnContra cuentaCerrada moraEnExhibir pedidosPorGuardador : Bool) : Bool :=
  if saldoEnContra then cuentaCerrada || moraEnExhibir
  else cuentaCerrada && pedidosPorGuardador

/-- Art. 450 CC: prescripción de `4` años de las acciones del pupilo contra el guardador desde
    la salida del pupilaje (excluida la acción para cobrar el saldo); muerte previa consume solo
    el remanente del cuadrienio. -/
def plazoPrescripcionAccionPupiloAniosArt450 : Anios := ⟨4⟩

def accionPupiloPrescritaArt450 (esAccionCobroSaldo : Bool) (aniosDesdeSalida : Anios) : Bool :=
  !esAccionCobroSaldo && decide (aniosDesdeSalida.valor ≥ plazoPrescripcionAccionPupiloAniosArt450.valor)

/-- Art. 451 CC: régimen del guardador putativo de buena fe (discernido o no) frente al de mala fe. -/
def efectoGuardadorPutativoArt451
    (buenaFe cargoDiscernido adminRectamente hayMejorDerecho : Bool) : EfectoGuardadorPutativoArt451 :=
  if !buenaFe then .removidoSinEmolumentos
  else if cargoDiscernido && adminRectamente && !hayMejorDerecho then .obligadoConRetribucionYConfirmable
  else .obligadoSoloVentajaPositiva

/-- Art. 452 CC: agente oficioso que asume bienes del pupilo por necesidad responde hasta de culpa
    levísima si retarda voluntariamente ocurrir al juez. -/
def agravaACulpaLevisimaAgenteArt452 (ocurrePorNecesidad retardoVoluntarioAlJuez : Bool) : Bool :=
  ocurrePorNecesidad && retardoVoluntarioAlJuez

/-- Art. 453 CC: obligación del tutor de conformarse con la voluntad de los encargados de crianza
    y educación (Título XI), sin perjuicio de ocurrir al juez. -/
def cumplimientoCrianzaTutorArt453 (conformeVoluntadEncargado recurrioAlJuez : Bool) : Bool :=
  conformeVoluntadEncargado || recurrioAlJuez

/-- Art. 454 CC: deber del tutor ante negligencia de encargados de crianza: medios prudentes y
    recurso al juez si fuere necesario. -/
def deberTutorAnteNegligenciaCrianzaArt454
    (hayNegligenciaEncargado empleoMediosPrudentes ocurrioAJuez : Bool) : Bool :=
  !hayNegligenciaEncargado || (empleoMediosPrudentes && ocurrioAJuez)

/-- Art. 455 CC: suministro para crianza y educación desde bienes del pupilo (preferentemente frutos)
    cuando no proveyeron los padres por testamento, con cobertura dentro del máximo fijado por juez. -/
def gastoCrianzaCubiertoArt455
    (provistoPorTestamento dentroMaximoJudicial esGastoInmoderado : Bool) : Bool :=
  !esGastoInmoderado && (provistoPorTestamento || dentroMaximoJudicial)

/-- Art. 456 CC: si no alcanzan los frutos para subsistencia y educación, enajenación o gravamen;
    empréstitos, bienes raíces o capitales productivos exigen extrema necesidad y autorización debida. -/
def enajenacionParaSubsistenciaValidaArt456
    (frutosInsuficientes tocaRaizCapitalOEmprestito extremaNecesidad autorizacionDebida : Bool) : Bool :=
  frutosInsuficientes && (!tocaRaizCapitalOEmprestito || (extremaNecesidad && autorizacionDebida))

/-- Art. 457 CC: en caso de indigencia del pupilo, el tutor debe recurrir incluso judicialmente
    contra los obligados a prestarle alimentos. -/
def debeReclamarAlimentosPupiloArt457 (pupiloIndigente existenObligadosAlimentos : Bool) : Bool :=
  pupiloIndigente && existenObligadosAlimentos

/-- Art. 458 CC: continuada negligencia en proveer congrua sustentación y educación habilita
    la remoción del tutor. -/
def causalRemocionNegligenciaSustentacionArt458 (negligenciaContinuada : Bool) : Bool :=
  negligenciaContinuada

/-- Art. 459 CC: pedido y designación de tutor para el menor adulto (preferencia de designación
    por el menor si es idónea; subsidiariamente por el juez). -/
def designacionTutorMenorAdultoValidaArt459
    (menorDesigno designacionPorMenor designacionPorJuez personaIdonea : Bool) : Bool :=
  personaIdonea && (if menorDesigno then designacionPorMenor else designacionPorJuez)

/-- Art. 460 CC: facultades administrativas del menor bajo tutela sobre bienes adquiridos en el
    ejercicio de una profesión o industria (asimilado al Art. 295). -/
def menorAdministraPeculioProfesionalArt460 (adquiridoEnProfesionOIndustria : Bool) : Bool :=
  adquiridoEnProfesionOIndustria

/-- Art. 461 CC: validez de actos del menor adulto sobre parte de bienes pupilares confiada por
    el tutor (autorización expresa o presunta para actos ordinarios anexos). -/
def actoEnAdminConfiadaPupiloValidoArt461
    (adminConfiadaPorTutor esActoOrdinarioAnexo autorizacionExpresa : Bool) : Bool :=
  adminConfiadaPorTutor && (esActoOrdinarioAnexo || autorizacionExpresa)

/-- Art. 463 CC: curaduría del disipador es legítima y a falta de ésta dativa; testamentaria
    solo en el caso del Art. 472. -/
def modalidadCuraduriaDisipadorValidaArt463
    (casoTestamentarioArt472 existeLegitimo esTestamentaria esLegitima esDativa : Bool) : Bool :=
  if esTestamentaria then casoTestamentarioArt472
  else if esLegitima then existeLegitimo
  else esDativa && !existeLegitimo

/-- Art. 464 CC: legitimación para provocar interdicción del disipador (cónyuge, consanguíneos
    hasta `4`to grado, padres, hijos y hermanos). -/
def maxGradoConsanguinidadInterdiccionArt464 : Nat := 4

def legitimadoInterdiccionDisipadorArt464
    (esConyugePadreHijoOHermano : Bool) (gradoConsanguinidad : Nat) : Bool :=
  esConyugePadreHijoOHermano ||
  (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsanguinidadInterdiccionArt464)

/-- Art. 465 CC: legitimación adicional del empleado diplomático o consular competente cuando
    el supuesto disipador fuere extranjero. -/
def legitimadoConsularDisipadorArt465
    (disipadorExtranjero funcionarioDiplomaticoOConsularCompetente : Bool) : Bool :=
  disipadorExtranjero && funcionarioDiplomaticoOConsularCompetente

/-- Art. 467 CC: interdicción provisional decretada previa recepción de informes verbales de
    parientes u otras personas y audiencia de explicaciones del supuesto disipador. -/
def interdiccionProvisionalValidaArt467
    (recibioInformesVerbales oyoExplicacionesDemandado : Bool) : Bool :=
  recibioInformesVerbales && oyoExplicacionesDemandado

/-- Art. 468 CC: publicidad de interdicción provisional y definitiva mediante inscripción en
    Registrador de la Propiedad, periódico cantonal (si hay) y al menos `3` carteles cantonales. -/
def minCartelesPublicidadInterdiccionArt468 : Nat := 3

def publicidadInterdiccionValidaArt468
    (inscritaRegPropiedad notificadaPeriodicoSiExiste : Bool)
    (cartelesFijados : Nat) (expresaIdentidadYSinAdmin : Bool) : Bool :=
  inscritaRegPropiedad && notificadaPeriodicoSiExiste &&
  decide (cartelesFijados ≥ minCartelesPublicidadInterdiccionArt468) &&
  expresaIdentidadYSinAdmin

/-- Art. 469 CC: orden de preferencia para la curaduría del disipador (cónyuge; padres y
    ascendientes con consentimiento conyugal si casados; colaterales hasta `4`to grado; dativa). -/
def maxGradoColateralCuradorDisipadorArt469 : Nat := 4

def elegibleCuradorLegitimoDisipadorArt469
    (esConyuge esPadreOAscendiente consentimientoOtroConyuge : Bool)
    (gradoColateral : Nat) : Bool :=
  esConyuge ||
  (esPadreOAscendiente && consentimientoOtroConyuge) ||
  (gradoColateral ≥ 1 && gradoColateral ≤ maxGradoColateralCuradorDisipadorArt469)

/-- Art. 470 CC: intervención del curador del cónyuge en sociedad conyugal subsistente y en
    tutela de hijos menores del disipador. -/
def alcanceCuradorConyugeArt470
    (sociedadConyugalSubsiste tieneHijosMenores : Bool) : AlcanceCuradorConyugeArt470 :=
  match sociedadConyugalSubsiste, tieneHijosMenores with
  | true, true => .sociedadConyugalYTutelaHijos
  | true, false => .soloSociedadConyugal
  | false, true => .soloTutelaHijos
  | false, false => .sinIntervencion

/-- Art. 471 CC: derecho del cónyuge que no acepta la curaduría del disipador a pedir la
    liquidación de la sociedad conyugal. -/
def puedePedirLiquidacionConyugalArt471 (aceptaCuraduria : Bool) : Bool :=
  !aceptaCuraduria

/-- Art. 472 CC: facultad del padre o madre que ejerce curaduría del hijo disipador de designar
    por testamento sucesor en la guarda. -/
def puedeDesignarSucesorTestamentarioArt472
    (esPadreOMadre ejerceCuraduriaHijoDisipador : Bool) : Bool :=
  esPadreOMadre && ejerceCuraduriaHijoDisipador

/-- Art. 474 CC: libre disposición por el disipador de dinero para gastos personales señalado por
    juez, salvo autorización extrema al curador para proveer directamente la subsistencia. -/
def disipadorMantieneLibreDisposicionGastosArt474 (casoExtremoAutorizadoJuez : Bool) : Bool :=
  !casoExtremoAutorizadoJuez

/-- Art. 475 CC: rehabilitación del disipador si puede administrar sin inconveniente y posibilidad
    de renovar interdicción si sobreviene motivo. -/
def debeEstarEnInterdiccionDisipadorArt475
    (rehabilitadoPuedeAdministrar nuevoMotivoInterdiccion : Bool) : Bool :=
  !rehabilitadoPuedeAdministrar || nuevoMotivoInterdiccion

/-- Art. 476 CC: requisitos formales de la rehabilitación (mismas formalidades que interdicción
    primitiva del Art. 468 expresando libre administración). -/
def rehabilitacionFormalidadValidaArt476
    (mismasFormalidadesPrimitiva inscritaYNotificadaLibreAdmin : Bool) : Bool :=
  mismasFormalidadesPrimitiva && inscritaYNotificadaLibreAdmin

/-- Art. 477 CC: extensión íntegra del régimen de curaduría del disipador a ebrios
    consuetudinarios y toxicómanos. -/
def aplicaReglasDisipadorPorAdiccionArt477 (esEbrioConsuetudinarioOToxicomano : Bool) : Bool :=
  esEbrioConsuetudinarioOToxicomano

/-- Art. 488 CC: empleo principal de frutos de los bienes y, en caso necesario con autorización
    judicial, de capitales para aliviar condición y procurar restablecimiento. -/
def empleoRecursosAlivioRestablecimientoValidoArt488
    (soloUsaFrutos casoNecesario autorizacionJudicial : Bool) : Bool :=
  soloUsaFrutos || (casoNecesario && autorizacionJudicial)

/-- Art. 490 CC: procedencia de curaduría testamentaria, legítima o dativa de persona sorda que
    no pueda darse a entender verbalmente, por escrito o lengua de señas, llegada a la pubertad. -/
def procedeCuraduriaPersonaSordaArt490
    (noPuedeDarseAEntender llegoAPubertad : Bool) : Bool :=
  noPuedeDarseAEntender && llegoAPubertad

/-- Art. 491 CC: aplicación extensiva de las reglas de cuidado, interdicción al llegar a mayor
    edad y orden de preferencia a la persona sorda que no pueda darse a entender. -/
def extiendeReglasCuraduriaPersonaSordaArt491 (noPuedeDarseAEntender : Bool) : Bool :=
  noPuedeDarseAEntender

/-- Art. 492 CC: empleo de frutos y, con autorización judicial en caso necesario, de capitales
    para aliviar condición y procurar educación conveniente de la persona sorda. -/
def empleoRecursosEducacionSordoValidoArt492
    (soloUsaFrutos casoNecesario autorizacionJudicial : Bool) : Bool :=
  soloUsaFrutos || (casoNecesario && autorizacionJudicial)

/-- Art. 493 CC: cesación de la curaduría cuando la persona sorda adquiere capacidad de entender
    y darse a entender, lo solicita y posee suficiente inteligencia para administrar. -/
def cesaCuraduriaPersonaSordaArt493
    (capazEntenderYDarseAEntender solicitaPropioDerecho suficienteInteligencia : Bool) : Bool :=
  capazEntenderYDarseAEntender && solicitaPropioDerecho && suficienteInteligencia

/-- Art. 494 CC: requisitos concurrentes para curador de bienes de persona ausente. -/
def procedeCuradorBienesAusenteArt494
    (sinParaderoOFaltaComunicacionConPerjuicios sinProcuradorGeneral : Bool) : Bool :=
  sinParaderoOFaltaComunicacionConPerjuicios && sinProcuradorGeneral

/-- Art. 495 CC: legitimación de parientes/cónyuge del Art. 464 y acreedores para pedir curador
    de bienes del ausente, comprendiendo al deudor que se oculta. -/
def legitimadoPedirCuradorAusenteArt495
    (legitimadoArt464 esAcreedorDeudorOculto : Bool) : Bool :=
  legitimadoArt464 || esAcreedorDeudorOculto

/-- Art. 499 CC: prohibición al cónyuge que obtuvo separación conyugal judicialmente autorizada
    de ejercer la curaduría de bienes del otro cónyuge. -/
def conyugePuedeEjercerCuraduriaBienesArt499 (separacionConyugalJudicial : Bool) : Bool :=
  !separacionConyugalJudicial

/-- Art. 500 CC: subordinación del procurador especial al curador, quien requiere autorización
    judicial para apartarse de las instrucciones dadas por el ausente. -/
def curadorPuedeVariarInstruccionProcuradorArt500 (autorizacionJudicial : Bool) : Bool :=
  autorizacionJudicial

/-- Art. 501 CC: deber prioritario del curador de averiguar el paradero del ausente y ponerse
    en comunicación con él. -/
def cumpleDeberComunicacionAusenteArt501
    (paraderoConocido averiguaParadero intentaComunicacion : Bool) : Bool :=
  if paraderoConocido then intentaComunicacion else averiguaParadero

/-- Art. 502 CC: procedencia de curaduría dativa de herencia yacente cuando herencia no aceptada. -/
def procedeCuradorHerenciaYacenteArt502 (herenciaAceptada esDativa : Bool) : Bool :=
  !herenciaAceptada && esDativa

/-- Art. 503 CC: derecho del cónsul de la nación de herederos extranjeros a proponer curador de
    la herencia yacente. -/
def consulProponeCuradorYacenteArt503 (existenHerederosExtranjeros : Bool) : Bool :=
  existenHerederosExtranjeros

/-- Art. 504 CC: discernimiento al propuesto por el cónsul si es idóneo y posibilidad de agregar
    otros curadores según cuantía y situación. -/
def discernimientoCuradorConsularValidoArt504 (propuestoIdoneo : Bool) : Bool :=
  propuestoIdoneo

/-- Art. 505 CC: venta de bienes de herencia yacente tras `4` años desde el fallecimiento a
    petición del curador y con conocimiento de causa. -/
def aniosMinimosVentaHerenciaYacenteArt505 : Anios := ⟨4⟩

def procedeVentaHerenciaYacenteArt505
    (aniosDesdeFallecimiento : Anios) (peticionCurador conocimientoCausa : Bool) : Bool :=
  decide (aniosDesdeFallecimiento.valor ≥ aniosMinimosVentaHerenciaYacenteArt505.valor) &&
  peticionCurador && conocimientoCausa

/-- Art. 506 CC: curador de los derechos eventuales del hijo póstumo (testamentario del padre o
    judicial a petición de madre o sucesores eventuales). -/
def procedeCuradorDerechosPostumoArt506
    (designadoTestamentoPadre pedidoPorMadreOSucesores : Bool) : Bool :=
  designadoTestamentoPadre || pedidoPorMadreOSucesores

/-- Art. 507 CC: presunción de designación para derechos eventuales del póstumo respecto de
    quien fue designado curador adjunto en testamento si el padre muere durante el embarazo. -/
def presumeCuradorDerechosEventualesArt507
    (designadoAdjuntoTestamentoPadre padreFalleceEnEmbarazo : Bool) : Bool :=
  designadoAdjuntoTestamentoPadre && padreFalleceEnEmbarazo

/-- Art. 508 CC: restricción de actos de curadores de bienes a mera custodia, conservación y
    actos necesarios para cobro de créditos y pago de deudas. -/
def actoOrdinarioCuradorBienesPermitidoArt508
    (custodiaOConservacion cobroCreditoOPagoDeuda : Bool) : Bool :=
  custodiaOConservacion || cobroCreditoOPagoDeuda

/-- Art. 509 CC: prohibición de alterar forma, contraer empréstitos o enajenar muebles no
    corruptibles salvo giro ordinario del ausente o necesidad para pago de deudas. -/
def enajenacionMueblesCuradorPermitidaArt509
    (esCorruptible giroOrdinarioAusente necesarioPagoDeudas : Bool) : Bool :=
  esCorruptible || giroOrdinarioAusente || necesarioPagoDeudas

/-- Art. 510 CC: validez de actos prohibidos en Arts. 508–509 mediante autorización judicial
    previa por necesidad o utilidad justificada. -/
def actoExtraordinarioCuradorBienesValidoArt510
    (necesidadOUtilidadJustificada autorizacionJudicialPrevia : Bool) : Bool :=
  necesidadOUtilidadJustificada && autorizacionJudicialPrevia

/-- Art. 511 CC: legitimación procesal activa y pasiva de los curadores de bienes respecto de
    acciones, defensas y créditos contra los bienes. -/
def legitimacionProcesalCuradorBienesArt511 (curaduriaDiscernida : Bool) : Bool :=
  curaduriaDiscernida

/-- Art. 512 CC: causales de expiración de curadurías de bienes. -/
def curaduriaBienesExpiradaArt512
    (causa : CausaFinCuraduriaBienesArt512) (esCuraduriaAusente esHerenciaYacente esPostumo : Bool) : Bool :=
  match causa with
  | .regresoOPosesionProvisionalAusente => esCuraduriaAusente
  | .procuradorGeneralOFallecimientoAusente => esCuraduriaAusente
  | .aceptacionODepositoHerenciaYacente => esHerenciaYacente
  | .partoEnDerechosPostumo => esPostumo
  | .extincionOInversionCompletaBienes => true

/-- Art. 513 CC: facultades administrativas del curador adjunto (de tutor en regla general, o
    limitadas a curador de bienes si se agrega a curadores de bienes). -/
def tieneFacultadesCompletasTutorAdjuntoArt513 (agregadoACuradorBienes : Bool) : Bool :=
  !agregadoACuradorBienes

/-- Art. 514 CC: independencia del curador adjunto y extensión de la responsabilidad subsidiaria
    del Art. 444 a padres, cónyuges y guardadores no administradores. -/
def responsabilidadSubsidiariaPorAdjuntoArt514 (pudoImpedirTorcidaAdmin : Bool) : Bool :=
  pudoImpedirTorcidaAdmin

/-- Art. 515 CC: carácter dativo de curadurías especiales y designación del curador ad-litem por
    la judicatura que conoce del pleito. -/
def curadorEspecialValidoArt515 (esDativo esAdLitem dadoPorJudicaturaPleito : Bool) : Bool :=
  esDativo && (!esAdLitem || dadoPorJudicaturaPleito)

/-- Art. 516 CC: exención de inventario para curador especial, sustituida por recibo y deber de
    rendir cuenta fiel y exacta. -/
def obligacionCuradorEspecialCumplidaArt516
    (otorgoReciboBienes rindeCuentaFielYExacta : Bool) : Bool :=
  otorgoReciboBienes && rindeCuentaFielYExacta

/-- Art. 519 CC: incapacidad absoluta para toda tutela o curaduría por servicio activo en la
    Fuerza Pública o cargo/comisión pública larga o indefinida fuera del territorio ecuatoriano. -/
def incapazPorServicioOComisionArt519
    (fuerzaPublicaServicioActivo cargoOComisionLargaFueraPais : Bool) : Bool :=
  fuerzaPublicaServicioActivo || cargoOComisionLargaFueraPais

/-- Art. 520 CC: mayoría de `18` años para ejercer guarda; espera con interino para ascendiente,
    descendiente o testamentario menor de `18`, salvo que haya de ejercer menos de `2` años. -/
def edadMinimaGuardadorAniosArt520 : Anios := ⟨18⟩
def tiempoMinimoEjercicioPostMayoriaAniosArt520 : Anios := ⟨2⟩

def nombramientoGuardadorPorEdadValidoArt520
    (edadActual : Anios) (esAscDescOTestamentario : Bool) (aniosAEjercerDesde18 : Anios) : Bool :=
  if edadActual.valor ≥ edadMinimaGuardadorAniosArt520.valor then true
  else esAscDescOTestamentario &&
       decide (aniosAEjercerDesde18.valor ≥ tiempoMinimoEjercicioPostMayoriaAniosArt520.valor)

/-- Art. 521 CC: subsistencia del cargo discernido cuando la edad incierta se juzgó según Art. 342. -/
def cargoSubsisteEdadInciertaArt521 (edadJuzgadaArt342 cargoDiscernido : Bool) : Bool :=
  edadJuzgadaArt342 && cargoDiscernido

/-- Art. 522 CC: prohibición absoluta al padrastro de ser tutor o curador de su entenado. -/
def padrastroElegibleParaEntenadoArt522 (esPadrastro : Bool) : Bool :=
  !esPadrastro

/-- Art. 523 CC: exigencia de consentimiento del otro cónyuge para ser curador de sus hijos. -/
def conyugeElegibleCuradorHijosArt523 (consentimientoOtroConyuge : Bool) : Bool :=
  consentimientoOtroConyuge

/-- Art. 524 CC: prohibición absoluta al hijo de ser curador de su padre disipador. -/
def hijoElegibleCuradorPadreDisipadorArt524 (esHijoDelDisipador : Bool) : Bool :=
  !esHijoDelDisipador

/-- Art. 525 CC: prohibición al cónyuge separado judicialmente de ser curador del otro. -/
def conyugeSeparadoElegibleArt525 (separadoJudicialmente : Bool) : Bool :=
  !separadoJudicialmente

/-- Art. 526 CC: incapacidad de quien disputa el estado civil del pupilo. -/
def elegiblePorEstadoCivilArt526 (disputaEstadoCivilPupilo : Bool) : Bool :=
  !disputaEstadoCivilPupilo

/-- Art. 527 CC: incapacidad o agregación de otro guardador para acreedores, deudores o litigantes
    contra el pupilo, con excepción de cónyuge, ascendientes y descendientes. -/
def elegibleConOposicionInteresesArt527
    (esAcreedorDeudorOLitigante esConyugeAscODesc tieneCoguardadorAgregado : Bool) : Bool :=
  !esAcreedorDeudorOLitigante || esConyugeAscODesc || tieneCoguardadorAgregado

/-- Art. 528 CC: excepciones a Art. 527 para guardador testamentario cuando testador conocía el
    crédito/deuda/litis, o cuando son de poca importancia en concepto del juez. -/
def excepcionOposicionInteresesAplicaArt528
    (testamentarioConConocimientoTestador pocaImportanciaConceptoJuez : Bool) : Bool :=
  testamentarioConConocimientoTestador || pocaImportanciaConceptoJuez

/-- Art. 529 CC: terminación de la tutela o curaduría cuando sobreviene una causal de incapacidad. -/
def guardaTerminaPorIncapacidadSobrevinienteArt529 (sobrevieneIncapacidad : Bool) : Bool :=
  sobrevieneIncapacidad

/-- Art. 531 CC: pérdida de emolumentos desde conocimiento de incapacidad ocultada; causas
    ignoradas no vician actos anteriores, pero sabidas extinguen el cargo. -/
def conservaEmolumentosAnteIncapacidadArt531
    (ocultoIncapacidad conociaIncapacidadAlEjercer : Bool) : Bool :=
  !ocultoIncapacidad && !conociaIncapacidadAlEjercer

/-- Art. 532 CC: denuncia de incapacidad sobreviniente dentro de `3` días subsiguientes al
    conocimiento (ampliables como el plazo del Art. 539). -/
def plazoDenunciaIncapacidadSobrevinienteDiasArt532 : Dias := ⟨3⟩

def denunciaIncapacidadSobrevinienteEnPlazoArt532
    (diasTranscurridos diasAmpliacionDistancia : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoDenunciaIncapacidadSobrevinienteDiasArt532.valor + diasAmpliacionDistancia.valor)

/-- Art. 533 CC: causales de excusa (dignatarios, distancia, enfermedad o `65` años, extrema
    pobreza, `2` guardas o `1` si casado/con hijos sin contar especiales, `5` o más hijos). -/
def edadExcusaGuardaAniosArt533 : Anios := ⟨65⟩
def guardasExcusaGeneralArt533 : Nat := 2
def guardasExcusaCasadoConHijosArt533 : Nat := 1
def hijosExcusaPatriaPotestadArt533 : Nat := 5

def puedeExcusarseGuardaArt533
    (cargoPublicoOEmpleoLejano enfermedadInhabilitanteOPobrezaExtrema : Bool)
    (edad : Anios) (guardasNoEspeciales : Nat) (casadoOConHijosPatriaPotestad : Bool)
    (hijosPatriaPotestadOEnGuerra : Nat) : Bool :=
  cargoPublicoOEmpleoLejano ||
  enfermedadInhabilitanteOPobrezaExtrema ||
  decide (edad.valor ≥ edadExcusaGuardaAniosArt533.valor) ||
  (if casadoOConHijosPatriaPotestad then decide (guardasNoEspeciales ≥ guardasExcusaCasadoConHijosArt533)
   else decide (guardasNoEspeciales ≥ guardasExcusaGeneralArt533)) ||
  decide (hijosPatriaPotestadOEnGuerra ≥ hijosExcusaPatriaPotestadArt533)

/-- Art. 534 CC: quien ejerce `2` o más guardas de extraños puede pedir exoneración de una para
    servir la de un hijo suyo, sin poder excusarse de ésta. -/
def minGuardasExtranosParaExoneracionArt534 : Nat := 2

def puedePedirExoneracionPorHijoArt534
    (guardasDeExtranos : Nat) (esGuardaDeHijoPropio : Bool) : Bool :=
  esGuardaDeHijoPropio && decide (guardasDeExtranos ≥ minGuardasExtranosParaExoneracionArt534)

/-- Art. 535 CC: improcedencia de la excusa de `5` o más hijos (Art. 533.8) respecto de un descendiente. -/
def procedeExcusaCincoHijosArt535 (numHijos : Nat) (pupiloEsDescendiente : Bool) : Bool :=
  !pupiloEsDescendiente && decide (numHijos ≥ hijosExcusaPatriaPotestadArt533)

/-- Art. 536 CC: inadmisibilidad de la excusa de no hallar fiadores cuando se tienen bienes
    propios sobre los cuales constituir caución suficiente. -/
def excusaFaltaFiadoresAdmisibleArt536 (tieneBienesPropios : Bool) : Bool :=
  !tieneBienesPropios

/-- Art. 537 CC: excusa tras `10` o más años continuos de guarda de un mismo pupilo, excluida
    para cónyuge, ascendientes y descendientes. -/
def aniosContinuosExcusaGuardaArt537 : Anios := ⟨10⟩

def puedeExcusarsePorDiezAniosArt537
    (aniosContinuos : Anios) (esConyugeAscendenteODescendiente : Bool) : Bool :=
  !esConyugeAscendenteODescendiente &&
  decide (aniosContinuos.valor ≥ aniosContinuosExcusaGuardaArt537.valor)

/-- Art. 538 CC: oportunidad para alegar excusas (al conferirse la guarda o al sobrevenir). -/
def excusaAlegadaEnOportunidadArt538
    (alConferirseGuarda sobrevinienteDuranteGuarda : Bool) : Bool :=
  alConferirseGuarda || sobrevinienteDuranteGuarda

/-- Art. 539 CC: plazo de `30` días para alegar excusas en la provincia del juez, ampliado en
    `4` días por cada `50` kilómetros dentro de la República. -/
def plazoBaseExcusasDiasArt539 : Dias := ⟨30⟩
def diasAmpliacionPorBloqueKmArt539 : Nat := 4
def kilometrosPorBloqueAmpliacionArt539 : Nat := 50

def plazoTotalExcusasDiasArt539 (enMismaProvincia : Bool) (distanciaKm : Nat) : Dias :=
  if enMismaProvincia then plazoBaseExcusasDiasArt539
  else ⟨plazoBaseExcusasDiasArt539.valor +
        (distanciaKm / kilometrosPorBloqueAmpliacionArt539) * diasAmpliacionPorBloqueKmArt539⟩

/-- Art. 540 CC: inadmisibilidad de excusas voluntarias ante dilación culpable fuera de plazo,
    salvo que convenga aceptarlas por interés del pupilo. -/
def excusaVoluntariaAdmisibleTrasDilacionArt540
    (excedePlazoConCulpa convieneInteresPupilo : Bool) : Bool :=
  !excedePlazoConCulpa || convieneInteresPupilo

/-- Art. 541 CC: imprescriptibilidad de los motivos de excusa sobrevinientes durante la tutela. -/
def excusaSobrevinientePrescribeArt541 (motivoSobreviniente : Bool) : Bool :=
  !motivoSobreviniente

/-- Art. 542 CC: plazo judicial para guardador en nación extranjera o paradero ignorado;
    expirado sin ampliación, invalidez definitiva del nombramiento. -/
def nombramientoGuardadorExtranjeroSubsisteArt542
    (compareceEnPlazoJudicial plazoAmpliadoPorJuez : Bool) : Bool :=
  compareceEnPlazoJudicial || plazoAmpliadoPorJuez

/-- Art. 544 CC: responsabilidad del guardador por perjuicios de retardo si se confirma el
    rechazo de excusa/incapacidad, salvo ofrecimiento de encargo interino. -/
def respondePerjuiciosRetardoApelacionArt544
    (falloConfirmadoSuperior ofrecioEncargoInterino : Bool) : Bool :=
  falloConfirmadoSuperior && !ofrecioEncargoInterino

/-- Art. 545 CC: remuneración general equivalente a la décima (`1/10`) de los frutos de los
    bienes pupilares administrados, dividida por partes iguales entre guardadores conjuntos. -/
def divisorDecimaFrutosArt545 : Nat := 10

def decimaPorGuardadorCentavosArt545
    (frutosLiquidosCentavos : CentavosUSD) (numGuardadoresConjuntos : Nat) : CentavosUSD :=
  if numGuardadoresConjuntos == 0 then ⟨0⟩
  else ⟨(frutosLiquidosCentavos.valor / divisorDecimaFrutosArt545) / numGuardadoresConjuntos⟩

/-- Art. 546 CC: vigencia prospectiva del acuerdo o decreto judicial que altera la distribución
    de la décima entre guardadores. -/
def rigeDistribucionAlteradaDecimaArt546
    (existeAcuerdoODecreto esFechaPosteriorOIgual : Bool) : Bool :=
  existeAcuerdoODecreto && esFechaPosteriorOIgual

/-- Art. 547 CC: abono separado de gastos necesarios sin imputarlos a la décima. -/
def totalConGastosSeparadosArt547
    (decimaCentavos gastosNecesariosCentavos : CentavosUSD) : CentavosUSD :=
  ⟨decimaCentavos.valor + gastosNecesariosCentavos.valor⟩

/-- Art. 548 CC: imputación de asignación testamentaria a la décima (se completa si es menor;
    se conserva exceso si cabe en cuota de libre disposición). -/
def remuneracionConAsignacionTestamentariaArt548
    (asignacionTestamentaria decimaFrutos topeLibreDisposicion : CentavosUSD) : CentavosUSD :=
  if asignacionTestamentaria.valor < decimaFrutos.valor then decimaFrutos
  else ⟨Nat.min asignacionTestamentaria.valor (decimaFrutos.valor + topeLibreDisposicion.valor)⟩

/-- Art. 549 CC: efecto de excusa aceptada (privación total) y excusa sobreviniente (privación
    proporcional) sobre la asignación testamentaria remunerativa. -/
def efectoExcusaEnAsignacionArt549
    (excusaAceptadaInicial excusaSobreviniente : Bool) : EfectoExcusaAsignacionArt549 :=
  if excusaAceptadaInicial then .pierdeTotalmente
  else if excusaSobreviniente then .pierdeParteProporcional
  else .conservaIntegra

/-- Art. 550 CC: incapacidad preexistente priva totalmente de la asignación; incapacidad
    sobreviniente sin culpa o muerte durante la guarda excluye restitución. -/
def conservaAsignacionAnteIncapacidadArt550
    (incapacidadPreexistente sobrevieneSinCulpaOFallece : Bool) : Bool :=
  !incapacidadPreexistente && sobrevieneSinCulpaOFallece

/-- Art. 551 CC: distribución de la décima entre guardador interino y propietario según relevo
    total/parcial y conservación de legado por causa justificable. -/
def decimaInterinoCentavosArt551
    (decimaTotalCentavos : CentavosUSD) (relevaTodasFunciones propietarioRetieneMitad : Bool) : CentavosUSD :=
  if relevaTodasFunciones then decimaTotalCentavos
  else if propietarioRetieneMitad then ⟨decimaTotalCentavos.valor / 2⟩
  else ⟨0⟩

/-- Art. 552 CC: pérdida total y restitución de la décima por administración fraudulenta, o
    pérdida parcial en bienes deteriorados por administración descuidada. -/
def sancionRemuneracionMalaAdminArt552
    (adminFraudulenta adminDescuidadaConDetrimento : Bool) : SancionMalaAdminDecimaArt552 :=
  if adminFraudulenta then .pierdeYRestituyeTodaDecima
  else if adminDescuidadaConDetrimento then .pierdeDecimaEnBienesDeteriorados
  else .sinSancion

/-- Art. 553 CC: guarda gratuita cuando los frutos apenas bastan para la precisa subsistencia
    del pupilo, sin derecho a cobro retroactivo si el pupilo adquiere más bienes después. -/
def guardaDebeSerGratuitaArt553 (frutosApenasBastanSubsistencia : Bool) : Bool :=
  frutosApenasBastanSubsistencia

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque05 (110/110 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-444", categoria := .regla_determinista, resumen := "Responsabilidad solidaria o directa y subsidiaria de tutores y curadores.", funcionesAsociadas := ["ResponsabilidadGuardadorArt444", "responsabilidadAdministracionArt444"] }
  , { unidadId := "art-445", categoria := .regla_derrotable, resumen := "Exclusión de responsabilidad subsidiaria cuando administran en distintos cantones.", funcionesAsociadas := ["aplicaResponsabilidadSubsidiariaCantonArt445"] }
  , { unidadId := "art-446", categoria := .regla_determinista, resumen := "Solidaridad por división de administración mediante acuerdo privado.", funcionesAsociadas := ["esSolidariaPorDivisionPrivadaArt446"] }
  , { unidadId := "art-447", categoria := .regla_determinista, resumen := "Discusión y aprobación judicial para cierre de cuenta al transferirse guarda.", funcionesAsociadas := ["cuentaCerradaValidaArt447"] }
  , { unidadId := "art-448", categoria := .regla_derrotable, resumen := "Juramento estimatorio del pupilo por omisión de cuenta, dolo o culpa grave.", funcionesAsociadas := ["procedeCondenaJuramentoPupiloArt448"] }
  , { unidadId := "art-449", categoria := .regla_determinista, resumen := "Intereses corrientes sobre saldos en contra o a favor del guardador.", funcionesAsociadas := ["devengaInteresesSaldoArt449"] }
  , { unidadId := "art-450", categoria := .regla_determinista, resumen := "Prescripción de 4 años de acciones del pupilo desde salida del pupilaje.", funcionesAsociadas := ["plazoPrescripcionAccionPupiloAniosArt450", "accionPupiloPrescritaArt450"] }
  , { unidadId := "art-451", categoria := .regla_mixta, resumen := "Régimen del guardador putativo de buena o mala fe y efectos de sus actos.", funcionesAsociadas := ["EfectoGuardadorPutativoArt451", "efectoGuardadorPutativoArt451"] }
  , { unidadId := "art-452", categoria := .regla_determinista, resumen := "Agente oficioso que ampara al pupilo y agravación por retardo voluntario.", funcionesAsociadas := ["agravaACulpaLevisimaAgenteArt452"] }
  , { unidadId := "art-453", categoria := .regla_determinista, resumen := "Sujeción del tutor a encargados de crianza y educación o recurso al juez.", funcionesAsociadas := ["cumplimientoCrianzaTutorArt453"] }
  , { unidadId := "art-454", categoria := .regla_determinista, resumen := "Deber del tutor ante negligencia de encargados de crianza y educación.", funcionesAsociadas := ["deberTutorAnteNegligenciaCrianzaArt454"] }
  , { unidadId := "art-455", categoria := .regla_mixta, resumen := "Cobertura de gastos de crianza y educación y límite judicial prudencial.", funcionesAsociadas := ["gastoCrianzaCubiertoArt455"] }
  , { unidadId := "art-456", categoria := .regla_derrotable, resumen := "Enajenación o gravamen de bienes por insuficiencia de frutos con autorización.", funcionesAsociadas := ["enajenacionParaSubsistenciaValidaArt456"] }
  , { unidadId := "art-457", categoria := .regla_determinista, resumen := "Obligación del tutor de reclamar alimentos en caso de indigencia del pupilo.", funcionesAsociadas := ["debeReclamarAlimentosPupiloArt457"] }
  , { unidadId := "art-458", categoria := .regla_determinista, resumen := "Remoción por negligencia continuada en sustentación y educación del pupilo.", funcionesAsociadas := ["causalRemocionNegligenciaSustentacionArt458"] }
  , { unidadId := "art-459", categoria := .regla_determinista, resumen := "Designación de tutor para el menor adulto con preferencia de su elección.", funcionesAsociadas := ["designacionTutorMenorAdultoValidaArt459"] }
  , { unidadId := "art-460", categoria := .regla_determinista, resumen := "Facultades administrativas del menor sobre bienes de profesión o industria.", funcionesAsociadas := ["menorAdministraPeculioProfesionalArt460"] }
  , { unidadId := "art-461", categoria := .regla_determinista, resumen := "Autorización expresa o presunta en administración confiada al menor adulto.", funcionesAsociadas := ["actoEnAdminConfiadaPupiloValidoArt461"] }
  , { unidadId := "art-462", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-463", categoria := .regla_determinista, resumen := "Prelación de curaduría legítima, dativa o testamentaria del disipador.", funcionesAsociadas := ["modalidadCuraduriaDisipadorValidaArt463"] }
  , { unidadId := "art-464", categoria := .regla_determinista, resumen := "Legitimación hasta el cuarto grado de consanguinidad para interdicción.", funcionesAsociadas := ["maxGradoConsanguinidadInterdiccionArt464", "legitimadoInterdiccionDisipadorArt464"] }
  , { unidadId := "art-465", categoria := .regla_determinista, resumen := "Legitimación consular o diplomática respecto del supuesto disipador extranjero.", funcionesAsociadas := ["legitimadoConsularDisipadorArt465"] }
  , { unidadId := "art-466", categoria := .estandar_abierto { unidadId := "art-466", conceptoIndeterminado := "Hechos repetidos de dilapidación que manifiesten falta total de prudencia, porciones considerables y gastos ruinosos", motivoAbstencion := "Estándar probatorio cualitativo sujeto a apreciación judicial según patrimonio y circunstancias.", autoridadInterprete := "Juez competente en el proceso de interdicción" }, resumen := "Estándar abierto probatorio de disipación e imprudencia patrimonial.", funcionesAsociadas := [] }
  , { unidadId := "art-467", categoria := .regla_determinista, resumen := "Requisitos previos para decretar interdicción provisional del disipador.", funcionesAsociadas := ["interdiccionProvisionalValidaArt467"] }
  , { unidadId := "art-468", categoria := .regla_determinista, resumen := "Inscripción registral y publicación por periódico y mínimo 3 carteles.", funcionesAsociadas := ["minCartelesPublicidadInterdiccionArt468", "publicidadInterdiccionValidaArt468"] }
  , { unidadId := "art-469", categoria := .regla_determinista, resumen := "Orden legal para conferir la curaduría del disipador hasta 4to grado colateral.", funcionesAsociadas := ["maxGradoColateralCuradorDisipadorArt469", "elegibleCuradorLegitimoDisipadorArt469"] }
  , { unidadId := "art-470", categoria := .regla_determinista, resumen := "Intervención del curador del cónyuge en sociedad conyugal y tutela de hijos.", funcionesAsociadas := ["AlcanceCuradorConyugeArt470", "alcanceCuradorConyugeArt470"] }
  , { unidadId := "art-471", categoria := .regla_determinista, resumen := "Opción del cónyuge de no aceptar curaduría y pedir liquidación conyugal.", funcionesAsociadas := ["puedePedirLiquidacionConyugalArt471"] }
  , { unidadId := "art-472", categoria := .regla_determinista, resumen := "Facultad testamentaria del padre o madre curador para designar sucesor.", funcionesAsociadas := ["puedeDesignarSucesorTestamentarioArt472"] }
  , { unidadId := "art-473", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-474", categoria := .regla_derrotable, resumen := "Libre disposición de gastos personales por el disipador salvo caso extremo.", funcionesAsociadas := ["disipadorMantieneLibreDisposicionGastosArt474"] }
  , { unidadId := "art-475", categoria := .regla_determinista, resumen := "Rehabilitación del disipador y renovación eventual de la interdicción.", funcionesAsociadas := ["debeEstarEnInterdiccionDisipadorArt475"] }
  , { unidadId := "art-476", categoria := .regla_determinista, resumen := "Formalidades e inscripción registral de la rehabilitación del disipador.", funcionesAsociadas := ["rehabilitacionFormalidadValidaArt476"] }
  , { unidadId := "art-477", categoria := .regla_determinista, resumen := "Extensión del régimen del disipador a ebrios consuetudinarios y toxicómanos.", funcionesAsociadas := ["aplicaReglasDisipadorPorAdiccionArt477"] }
  , { unidadId := "art-478", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-479", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-480", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-481", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-482", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-483", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-484", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-485", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-486", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-487", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-488", categoria := .regla_determinista, resumen := "Destino de frutos y capitales (con autorización judicial) para alivio y restablecimiento.", funcionesAsociadas := ["empleoRecursosAlivioRestablecimientoValidoArt488"] }
  , { unidadId := "art-489", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-490", categoria := .regla_determinista, resumen := "Procedencia de curaduría testamentaria, legítima o dativa de persona sorda.", funcionesAsociadas := ["procedeCuraduriaPersonaSordaArt490"] }
  , { unidadId := "art-491", categoria := .regla_determinista, resumen := "Extensión de reglas tutelares y prelación a la curaduría de persona sorda.", funcionesAsociadas := ["extiendeReglasCuraduriaPersonaSordaArt491"] }
  , { unidadId := "art-492", categoria := .regla_determinista, resumen := "Uso de frutos y capitales autorizados para alivio y educación de persona sorda.", funcionesAsociadas := ["empleoRecursosEducacionSordoValidoArt492"] }
  , { unidadId := "art-493", categoria := .regla_determinista, resumen := "Cesación de curaduría de persona sorda por aptitud comunicativa y solicitud propia.", funcionesAsociadas := ["cesaCuraduriaPersonaSordaArt493"] }
  , { unidadId := "art-494", categoria := .regla_determinista, resumen := "Condiciones para el nombramiento de curador de bienes de persona ausente.", funcionesAsociadas := ["procedeCuradorBienesAusenteArt494"] }
  , { unidadId := "art-495", categoria := .regla_determinista, resumen := "Legitimación de parientes y acreedores (incluido deudor oculto) en curaduría de ausente.", funcionesAsociadas := ["legitimadoPedirCuradorAusenteArt495"] }
  , { unidadId := "art-496", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-497", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-498", categoria := .no_operativa, resumen := "Remisión normativa al Título de la Sociedad Conyugal respecto al cónyuge ausente.", funcionesAsociadas := [] }
  , { unidadId := "art-499", categoria := .regla_determinista, resumen := "Inhabilidad del cónyuge separado judicialmente para curaduría de bienes del otro.", funcionesAsociadas := ["conyugePuedeEjercerCuraduriaBienesArt499"] }
  , { unidadId := "art-500", categoria := .regla_derrotable, resumen := "Subordinación del procurador especial y límite judicial sobre instrucciones.", funcionesAsociadas := ["curadorPuedeVariarInstruccionProcuradorArt500"] }
  , { unidadId := "art-501", categoria := .regla_determinista, resumen := "Deber del curador de averiguar el paradero del ausente y comunicarse con él.", funcionesAsociadas := ["cumpleDeberComunicacionAusenteArt501"] }
  , { unidadId := "art-502", categoria := .regla_determinista, resumen := "Curaduría dativa de herencia yacente cuando la herencia no ha sido aceptada.", funcionesAsociadas := ["procedeCuradorHerenciaYacenteArt502"] }
  , { unidadId := "art-503", categoria := .regla_determinista, resumen := "Derecho del cónsul a proponer curador de herencia yacente con herederos extranjeros.", funcionesAsociadas := ["consulProponeCuradorYacenteArt503"] }
  , { unidadId := "art-504", categoria := .regla_determinista, resumen := "Discernimiento judicial al curador propuesto por el cónsul si es idóneo.", funcionesAsociadas := ["discernimientoCuradorConsularValidoArt504"] }
  , { unidadId := "art-505", categoria := .regla_determinista, resumen := "Venta de bienes de herencia yacente transcurridos 4 años desde el fallecimiento.", funcionesAsociadas := ["aniosMinimosVentaHerenciaYacenteArt505", "procedeVentaHerenciaYacenteArt505"] }
  , { unidadId := "art-506", categoria := .regla_determinista, resumen := "Curaduría de los bienes que corresponden al hijo póstumo.", funcionesAsociadas := ["procedeCuradorDerechosPostumoArt506"] }
  , { unidadId := "art-507", categoria := .regla_determinista, resumen := "Presunción de designación para derechos eventuales del póstumo.", funcionesAsociadas := ["presumeCuradorDerechosEventualesArt507"] }
  , { unidadId := "art-508", categoria := .regla_determinista, resumen := "Restricción de curadores de bienes a custodia, conservación, cobros y pagos.", funcionesAsociadas := ["actoOrdinarioCuradorBienesPermitidoArt508"] }
  , { unidadId := "art-509", categoria := .regla_derrotable, resumen := "Prohibición de alterar forma, empréstitos y enajenación salvo excepciones.", funcionesAsociadas := ["enajenacionMueblesCuradorPermitidaArt509"] }
  , { unidadId := "art-510", categoria := .regla_derrotable, resumen := "Autorización judicial previa para actos prohibidos a curadores de bienes.", funcionesAsociadas := ["actoExtraordinarioCuradorBienesValidoArt510"] }
  , { unidadId := "art-511", categoria := .regla_determinista, resumen := "Ejercicio de acciones y defensas judiciales por curadores de bienes.", funcionesAsociadas := ["legitimacionProcesalCuradorBienesArt511"] }
  , { unidadId := "art-512", categoria := .regla_determinista, resumen := "Causales de expiración de las curadurías de ausente, herencia yacente y póstumo.", funcionesAsociadas := ["CausaFinCuraduriaBienesArt512", "curaduriaBienesExpiradaArt512"] }
  , { unidadId := "art-513", categoria := .regla_determinista, resumen := "Facultades administrativas de los curadores adjuntos.", funcionesAsociadas := ["tieneFacultadesCompletasTutorAdjuntoArt513"] }
  , { unidadId := "art-514", categoria := .regla_determinista, resumen := "Independencia de curadores adjuntos y responsabilidad subsidiaria.", funcionesAsociadas := ["responsabilidadSubsidiariaPorAdjuntoArt514"] }
  , { unidadId := "art-515", categoria := .regla_determinista, resumen := "Curadurías especiales dativas y designación de curadores ad-litem.", funcionesAsociadas := ["curadorEspecialValidoArt515"] }
  , { unidadId := "art-516", categoria := .regla_determinista, resumen := "Exención de inventario, recibo y rendición de cuenta del curador especial.", funcionesAsociadas := ["obligacionCuradorEspecialCumplidaArt516"] }
  , { unidadId := "art-517", categoria := .definicion, resumen := "Distinción entre incapacidades legales y excusas facultativas para la guarda.", funcionesAsociadas := ["RegimenImpedimentoGuardaArt517"] }
  , { unidadId := "art-518", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-519", categoria := .regla_determinista, resumen := "Incapacidad por servicio activo en Fuerza Pública o cargo largo en el exterior.", funcionesAsociadas := ["incapazPorServicioOComisionArt519"] }
  , { unidadId := "art-520", categoria := .regla_derrotable, resumen := "Mayoría de 18 años para guarda, espera con interino y mínimo de 2 años de ejercicio.", funcionesAsociadas := ["edadMinimaGuardadorAniosArt520", "tiempoMinimoEjercicioPostMayoriaAniosArt520", "nombramientoGuardadorPorEdadValidoArt520"] }
  , { unidadId := "art-521", categoria := .regla_determinista, resumen := "Validez subsistente del cargo discernido con edad determinada según Art. 342.", funcionesAsociadas := ["cargoSubsisteEdadInciertaArt521"] }
  , { unidadId := "art-522", categoria := .regla_determinista, resumen := "Incapacidad del padrastro para ser tutor o curador de su entenado.", funcionesAsociadas := ["padrastroElegibleParaEntenadoArt522"] }
  , { unidadId := "art-523", categoria := .regla_determinista, resumen := "Exigencia de consentimiento del otro cónyuge para ser curador de sus hijos.", funcionesAsociadas := ["conyugeElegibleCuradorHijosArt523"] }
  , { unidadId := "art-524", categoria := .regla_determinista, resumen := "Prohibición al hijo de ser curador de su padre disipador.", funcionesAsociadas := ["hijoElegibleCuradorPadreDisipadorArt524"] }
  , { unidadId := "art-525", categoria := .regla_determinista, resumen := "Prohibición al cónyuge separado judicialmente de ser curador del otro.", funcionesAsociadas := ["conyugeSeparadoElegibleArt525"] }
  , { unidadId := "art-526", categoria := .regla_determinista, resumen := "Incapacidad de quien disputa el estado civil del pupilo.", funcionesAsociadas := ["elegiblePorEstadoCivilArt526"] }
  , { unidadId := "art-527", categoria := .regla_derrotable, resumen := "Oposición de intereses de acreedores/deudores/litigantes salvo familia cercana.", funcionesAsociadas := ["elegibleConOposicionInteresesArt527"] }
  , { unidadId := "art-528", categoria := .regla_derrotable, resumen := "Excepciones por conocimiento testamentario o poca importancia del crédito/litis.", funcionesAsociadas := ["excepcionOposicionInteresesAplicaArt528"] }
  , { unidadId := "art-529", categoria := .regla_determinista, resumen := "Extinción de la tutela o curaduría por incapacidad sobreviniente.", funcionesAsociadas := ["guardaTerminaPorIncapacidadSobrevinienteArt529"] }
  , { unidadId := "art-530", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-531", categoria := .regla_determinista, resumen := "Pérdida de emolumentos por ocultación de incapacidad y validez de ignoradas.", funcionesAsociadas := ["conservaEmolumentosAnteIncapacidadArt531"] }
  , { unidadId := "art-532", categoria := .regla_determinista, resumen := "Plazo de 3 días (ampliable) para denunciar incapacidad sobreviniente.", funcionesAsociadas := ["plazoDenunciaIncapacidadSobrevinienteDiasArt532", "denunciaIncapacidadSobrevinienteEnPlazoArt532"] }
  , { unidadId := "art-533", categoria := .regla_mixta, resumen := "Causales de excusa (65 años, 2 guardas o 1 con cargas, 5 o más hijos).", funcionesAsociadas := ["edadExcusaGuardaAniosArt533", "guardasExcusaGeneralArt533", "guardasExcusaCasadoConHijosArt533", "hijosExcusaPatriaPotestadArt533", "puedeExcusarseGuardaArt533"] }
  , { unidadId := "art-534", categoria := .regla_determinista, resumen := "Exoneración de una guarda extraña (teniendo 2+) para asumir la de un hijo.", funcionesAsociadas := ["minGuardasExtranosParaExoneracionArt534", "puedePedirExoneracionPorHijoArt534"] }
  , { unidadId := "art-535", categoria := .regla_derrotable, resumen := "Improcedencia de la excusa de 5 o más hijos respecto de descendientes.", funcionesAsociadas := ["procedeExcusaCincoHijosArt535"] }
  , { unidadId := "art-536", categoria := .regla_determinista, resumen := "Inadmisibilidad de falta de fiadores si tiene bienes para hipoteca o caución.", funcionesAsociadas := ["excusaFaltaFiadoresAdmisibleArt536"] }
  , { unidadId := "art-537", categoria := .regla_derrotable, resumen := "Excusa por 10 o más años continuos de guarda salvo cónyuge o ascendiente/descendiente.", funcionesAsociadas := ["aniosContinuosExcusaGuardaArt537", "puedeExcusarsePorDiezAniosArt537"] }
  , { unidadId := "art-538", categoria := .regla_determinista, resumen := "Oportunidad procesal para alegar excusas iniciales o sobrevinientes.", funcionesAsociadas := ["excusaAlegadaEnOportunidadArt538"] }
  , { unidadId := "art-539", categoria := .regla_determinista, resumen := "Plazo de 30 días para excusas ampliado en 4 días por cada 50 km fuera de provincia.", funcionesAsociadas := ["plazoBaseExcusasDiasArt539", "diasAmpliacionPorBloqueKmArt539", "kilometrosPorBloqueAmpliacionArt539", "plazoTotalExcusasDiasArt539"] }
  , { unidadId := "art-540", categoria := .regla_derrotable, resumen := "Responsabilidad e inadmisibilidad de excusas tardías salvo interés del pupilo.", funcionesAsociadas := ["excusaVoluntariaAdmisibleTrasDilacionArt540"] }
  , { unidadId := "art-541", categoria := .regla_determinista, resumen := "Imprescriptibilidad de los motivos de excusa sobrevinientes durante la tutela.", funcionesAsociadas := ["excusaSobrevinientePrescribeArt541"] }
  , { unidadId := "art-542", categoria := .regla_determinista, resumen := "Plazo judicial e invalidez definitiva para guardador ausente en el extranjero.", funcionesAsociadas := ["nombramientoGuardadorExtranjeroSubsisteArt542"] }
  , { unidadId := "art-543", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-544", categoria := .regla_derrotable, resumen := "Responsabilidad por retardo tras apelación infructuosa salvo encargo interino.", funcionesAsociadas := ["respondePerjuiciosRetardoApelacionArt544"] }
  , { unidadId := "art-545", categoria := .regla_determinista, resumen := "Remuneración general del guardador equivalente a la décima parte de los frutos.", funcionesAsociadas := ["divisorDecimaFrutosArt545", "decimaPorGuardadorCentavosArt545"] }
  , { unidadId := "art-546", categoria := .regla_determinista, resumen := "Vigencia prospectiva de acuerdos o decretos que modifiquen distribución de décima.", funcionesAsociadas := ["rigeDistribucionAlteradaDecimaArt546"] }
  , { unidadId := "art-547", categoria := .regla_determinista, resumen := "Abono separado de gastos necesarios sin imputación a la décima.", funcionesAsociadas := ["totalConGastosSeparadosArt547"] }
  , { unidadId := "art-548", categoria := .regla_determinista, resumen := "Imputación de asignación testamentaria a la décima y exceso en libre disposición.", funcionesAsociadas := ["remuneracionConAsignacionTestamentariaArt548"] }
  , { unidadId := "art-549", categoria := .regla_determinista, resumen := "Privación total o proporcional de asignación testamentaria por excusas.", funcionesAsociadas := ["EfectoExcusaAsignacionArt549", "efectoExcusaEnAsignacionArt549"] }
  , { unidadId := "art-550", categoria := .regla_determinista, resumen := "Pérdida por incapacidad preexistente y no restitución ante causa sin culpa o muerte.", funcionesAsociadas := ["conservaAsignacionAnteIncapacidadArt550"] }
  , { unidadId := "art-551", categoria := .regla_determinista, resumen := "Reparto de la décima entre guardador interino y guardador propietario.", funcionesAsociadas := ["decimaInterinoCentavosArt551"] }
  , { unidadId := "art-552", categoria := .regla_determinista, resumen := "Pérdida y restitución de la décima por administración fraudulenta o descuidada.", funcionesAsociadas := ["SancionMalaAdminDecimaArt552", "sancionRemuneracionMalaAdminArt552"] }
  , { unidadId := "art-553", categoria := .regla_determinista, resumen := "Gratuidad forzosa de la guarda cuando los frutos apenas cubren subsistencia.", funcionesAsociadas := ["guardaDebeSerGratuitaArt553"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b5_cobro_saldo_no_prescribe_en_cuadrienio_art450 :
    ∀ (a : Anios), accionPupiloPrescritaArt450 true a = false := by
  intro a
  rfl

theorem thm_cc_b5_division_privada_siempre_solidaria_art446 :
    esSolidariaPorDivisionPrivadaArt446 true = true := by
  rfl

theorem thm_cc_b5_padrastro_e_hijo_disipador_inhabilitados_art522_524 :
    padrastroElegibleParaEntenadoArt522 true = false ∧
    hijoElegibleCuradorPadreDisipadorArt524 true = false := by
  exact ⟨rfl, rfl⟩

theorem thm_cc_b5_excusa_diez_anios_no_aplica_a_conyuge_asc_desc_art537 :
    ∀ (a : Anios), puedeExcusarsePorDiezAniosArt537 a true = false := by
  intro a
  rfl

theorem thm_cc_b5_plazo_excusas_minimo_30_dias_art539 :
    ∀ (mismaProv : Bool) (km : Nat),
      (plazoTotalExcusasDiasArt539 mismaProv km).valor ≥ 30 := by
  intro mismaProv km
  unfold plazoTotalExcusasDiasArt539 plazoBaseExcusasDiasArt539
  cases mismaProv
  · simp
  · simp

theorem thm_cc_b5_decima_acotada_por_frutos_art545 :
    ∀ (f : CentavosUSD) (n : Nat),
      (decimaPorGuardadorCentavosArt545 f n).valor ≤ f.valor := by
  intro f n
  unfold decimaPorGuardadorCentavosArt545 divisorDecimaFrutosArt545
  cases n with
  | zero => simp
  | succ k =>
    have hne : ((k + 1) == 0) = false := rfl
    rw [hne]
    simp only [Bool.false_eq_true, ↓reduceIte]
    exact Nat.le_trans (Nat.div_le_self _ _) (Nat.div_le_self _ _)

theorem thm_cc_b5_regimen_impedimento_exhaustivo_art517 :
    ∀ (r : RegimenImpedimentoGuardaArt517),
      r = .incapacidadProhibida ∨ r = .excusaFacultativa := by
  intro r
  cases r
  · exact Or.inl rfl
  · exact Or.inr rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    responsabilidadAdministracionArt444 true false false = .solidaria ∧
    responsabilidadAdministracionArt444 false true true = .directaYSubsidiaria ∧
    responsabilidadAdministracionArt444 false true false = .soloDirecta ∧
    aplicaResponsabilidadSubsidiariaCantonArt445 true false = false ∧
    aplicaResponsabilidadSubsidiariaCantonArt445 true true = true ∧
    esSolidariaPorDivisionPrivadaArt446 false = false ∧
    cuentaCerradaValidaArt447 true true true = true ∧
    cuentaCerradaValidaArt447 true true false = false ∧
    procedeCondenaJuramentoPupiloArt448 true false = true ∧
    procedeCondenaJuramentoPupiloArt448 false false = false ∧
    devengaInteresesSaldoArt449 true false true false = true ∧
    devengaInteresesSaldoArt449 false true false false = false ∧
    accionPupiloPrescritaArt450 false ⟨3⟩ = false ∧
    accionPupiloPrescritaArt450 false ⟨4⟩ = true ∧
    accionPupiloPrescritaArt450 false ⟨5⟩ = true ∧
    efectoGuardadorPutativoArt451 false true true false = .removidoSinEmolumentos ∧
    efectoGuardadorPutativoArt451 true true true false = .obligadoConRetribucionYConfirmable ∧
    efectoGuardadorPutativoArt451 true false false false = .obligadoSoloVentajaPositiva ∧
    agravaACulpaLevisimaAgenteArt452 true true = true ∧
    agravaACulpaLevisimaAgenteArt452 true false = false ∧
    cumplimientoCrianzaTutorArt453 false true = true ∧
    cumplimientoCrianzaTutorArt453 false false = false ∧
    deberTutorAnteNegligenciaCrianzaArt454 true true true = true ∧
    deberTutorAnteNegligenciaCrianzaArt454 true true false = false ∧
    gastoCrianzaCubiertoArt455 false true false = true ∧
    gastoCrianzaCubiertoArt455 false true true = false ∧
    enajenacionParaSubsistenciaValidaArt456 true true true true = true ∧
    enajenacionParaSubsistenciaValidaArt456 true true true false = false ∧
    debeReclamarAlimentosPupiloArt457 true true = true ∧
    debeReclamarAlimentosPupiloArt457 false true = false ∧
    causalRemocionNegligenciaSustentacionArt458 true = true ∧
    causalRemocionNegligenciaSustentacionArt458 false = false ∧
    designacionTutorMenorAdultoValidaArt459 true true false true = true ∧
    designacionTutorMenorAdultoValidaArt459 true false true true = false ∧
    menorAdministraPeculioProfesionalArt460 true = true ∧
    menorAdministraPeculioProfesionalArt460 false = false ∧
    actoEnAdminConfiadaPupiloValidoArt461 true true false = true ∧
    actoEnAdminConfiadaPupiloValidoArt461 true false false = false := by
  decide

example :
    modalidadCuraduriaDisipadorValidaArt463 true false true false false = true ∧
    modalidadCuraduriaDisipadorValidaArt463 false false true false false = false ∧
    legitimadoInterdiccionDisipadorArt464 false 0 = false ∧
    legitimadoInterdiccionDisipadorArt464 false 1 = true ∧
    legitimadoInterdiccionDisipadorArt464 false 3 = true ∧
    legitimadoInterdiccionDisipadorArt464 false 4 = true ∧
    legitimadoInterdiccionDisipadorArt464 false 5 = false ∧
    legitimadoConsularDisipadorArt465 true true = true ∧
    legitimadoConsularDisipadorArt465 false true = false ∧
    interdiccionProvisionalValidaArt467 true true = true ∧
    interdiccionProvisionalValidaArt467 true false = false ∧
    publicidadInterdiccionValidaArt468 true true 2 true = false ∧
    publicidadInterdiccionValidaArt468 true true 3 true = true ∧
    publicidadInterdiccionValidaArt468 true true 4 true = true ∧
    elegibleCuradorLegitimoDisipadorArt469 false false false 0 = false ∧
    elegibleCuradorLegitimoDisipadorArt469 false false false 1 = true ∧
    elegibleCuradorLegitimoDisipadorArt469 false false false 3 = true ∧
    elegibleCuradorLegitimoDisipadorArt469 false false false 4 = true ∧
    elegibleCuradorLegitimoDisipadorArt469 false false false 5 = false ∧
    alcanceCuradorConyugeArt470 true true = .sociedadConyugalYTutelaHijos ∧
    alcanceCuradorConyugeArt470 false false = .sinIntervencion ∧
    puedePedirLiquidacionConyugalArt471 false = true ∧
    puedePedirLiquidacionConyugalArt471 true = false ∧
    puedeDesignarSucesorTestamentarioArt472 true true = true ∧
    puedeDesignarSucesorTestamentarioArt472 false true = false ∧
    disipadorMantieneLibreDisposicionGastosArt474 false = true ∧
    disipadorMantieneLibreDisposicionGastosArt474 true = false ∧
    debeEstarEnInterdiccionDisipadorArt475 true false = false ∧
    debeEstarEnInterdiccionDisipadorArt475 true true = true ∧
    rehabilitacionFormalidadValidaArt476 true true = true ∧
    rehabilitacionFormalidadValidaArt476 true false = false ∧
    aplicaReglasDisipadorPorAdiccionArt477 true = true ∧
    aplicaReglasDisipadorPorAdiccionArt477 false = false ∧
    empleoRecursosAlivioRestablecimientoValidoArt488 false true true = true ∧
    empleoRecursosAlivioRestablecimientoValidoArt488 false true false = false := by
  decide

example :
    procedeCuraduriaPersonaSordaArt490 true true = true ∧
    procedeCuraduriaPersonaSordaArt490 true false = false ∧
    extiendeReglasCuraduriaPersonaSordaArt491 true = true ∧
    extiendeReglasCuraduriaPersonaSordaArt491 false = false ∧
    empleoRecursosEducacionSordoValidoArt492 false true true = true ∧
    empleoRecursosEducacionSordoValidoArt492 false true false = false ∧
    cesaCuraduriaPersonaSordaArt493 true true true = true ∧
    cesaCuraduriaPersonaSordaArt493 true false true = false ∧
    procedeCuradorBienesAusenteArt494 true true = true ∧
    procedeCuradorBienesAusenteArt494 true false = false ∧
    legitimadoPedirCuradorAusenteArt495 false true = true ∧
    legitimadoPedirCuradorAusenteArt495 false false = false ∧
    conyugePuedeEjercerCuraduriaBienesArt499 false = true ∧
    conyugePuedeEjercerCuraduriaBienesArt499 true = false ∧
    curadorPuedeVariarInstruccionProcuradorArt500 true = true ∧
    curadorPuedeVariarInstruccionProcuradorArt500 false = false ∧
    cumpleDeberComunicacionAusenteArt501 false true false = true ∧
    cumpleDeberComunicacionAusenteArt501 true true false = false ∧
    procedeCuradorHerenciaYacenteArt502 false true = true ∧
    procedeCuradorHerenciaYacenteArt502 true true = false ∧
    consulProponeCuradorYacenteArt503 true = true ∧
    consulProponeCuradorYacenteArt503 false = false ∧
    discernimientoCuradorConsularValidoArt504 true = true ∧
    discernimientoCuradorConsularValidoArt504 false = false ∧
    procedeVentaHerenciaYacenteArt505 ⟨3⟩ true true = false ∧
    procedeVentaHerenciaYacenteArt505 ⟨4⟩ true true = true ∧
    procedeVentaHerenciaYacenteArt505 ⟨5⟩ true true = true ∧
    procedeCuradorDerechosPostumoArt506 true false = true ∧
    procedeCuradorDerechosPostumoArt506 false false = false ∧
    presumeCuradorDerechosEventualesArt507 true true = true ∧
    presumeCuradorDerechosEventualesArt507 true false = false ∧
    actoOrdinarioCuradorBienesPermitidoArt508 true false = true ∧
    actoOrdinarioCuradorBienesPermitidoArt508 false false = false ∧
    enajenacionMueblesCuradorPermitidaArt509 false true false = true ∧
    enajenacionMueblesCuradorPermitidaArt509 false false false = false ∧
    actoExtraordinarioCuradorBienesValidoArt510 true true = true ∧
    actoExtraordinarioCuradorBienesValidoArt510 true false = false ∧
    legitimacionProcesalCuradorBienesArt511 true = true ∧
    legitimacionProcesalCuradorBienesArt511 false = false ∧
    curaduriaBienesExpiradaArt512 .regresoOPosesionProvisionalAusente true false false = true ∧
    curaduriaBienesExpiradaArt512 .partoEnDerechosPostumo false false false = false := by
  decide

example :
    tieneFacultadesCompletasTutorAdjuntoArt513 false = true ∧
    tieneFacultadesCompletasTutorAdjuntoArt513 true = false ∧
    responsabilidadSubsidiariaPorAdjuntoArt514 true = true ∧
    responsabilidadSubsidiariaPorAdjuntoArt514 false = false ∧
    curadorEspecialValidoArt515 true true true = true ∧
    curadorEspecialValidoArt515 true true false = false ∧
    obligacionCuradorEspecialCumplidaArt516 true true = true ∧
    obligacionCuradorEspecialCumplidaArt516 true false = false ∧
    incapazPorServicioOComisionArt519 true false = true ∧
    incapazPorServicioOComisionArt519 false false = false ∧
    nombramientoGuardadorPorEdadValidoArt520 ⟨17⟩ false ⟨5⟩ = false ∧
    nombramientoGuardadorPorEdadValidoArt520 ⟨18⟩ false ⟨1⟩ = true ∧
    nombramientoGuardadorPorEdadValidoArt520 ⟨19⟩ false ⟨1⟩ = true ∧
    nombramientoGuardadorPorEdadValidoArt520 ⟨17⟩ true ⟨1⟩ = false ∧
    nombramientoGuardadorPorEdadValidoArt520 ⟨17⟩ true ⟨2⟩ = true ∧
    nombramientoGuardadorPorEdadValidoArt520 ⟨17⟩ true ⟨3⟩ = true ∧
    cargoSubsisteEdadInciertaArt521 true true = true ∧
    cargoSubsisteEdadInciertaArt521 true false = false ∧
    padrastroElegibleParaEntenadoArt522 false = true ∧
    conyugeElegibleCuradorHijosArt523 true = true ∧
    conyugeElegibleCuradorHijosArt523 false = false ∧
    hijoElegibleCuradorPadreDisipadorArt524 false = true ∧
    conyugeSeparadoElegibleArt525 false = true ∧
    conyugeSeparadoElegibleArt525 true = false ∧
    elegiblePorEstadoCivilArt526 false = true ∧
    elegiblePorEstadoCivilArt526 true = false ∧
    elegibleConOposicionInteresesArt527 true false false = false ∧
    elegibleConOposicionInteresesArt527 true true false = true ∧
    excepcionOposicionInteresesAplicaArt528 true false = true ∧
    excepcionOposicionInteresesAplicaArt528 false false = false ∧
    guardaTerminaPorIncapacidadSobrevinienteArt529 true = true ∧
    guardaTerminaPorIncapacidadSobrevinienteArt529 false = false ∧
    conservaEmolumentosAnteIncapacidadArt531 false false = true ∧
    conservaEmolumentosAnteIncapacidadArt531 true true = false ∧
    denunciaIncapacidadSobrevinienteEnPlazoArt532 ⟨2⟩ ⟨0⟩ = true ∧
    denunciaIncapacidadSobrevinienteEnPlazoArt532 ⟨3⟩ ⟨0⟩ = true ∧
    denunciaIncapacidadSobrevinienteEnPlazoArt532 ⟨4⟩ ⟨0⟩ = false := by
  decide

example :
    puedeExcusarseGuardaArt533 false false ⟨64⟩ 0 false 0 = false ∧
    puedeExcusarseGuardaArt533 false false ⟨65⟩ 0 false 0 = true ∧
    puedeExcusarseGuardaArt533 false false ⟨66⟩ 0 false 0 = true ∧
    puedeExcusarseGuardaArt533 false false ⟨40⟩ 1 false 0 = false ∧
    puedeExcusarseGuardaArt533 false false ⟨40⟩ 2 false 0 = true ∧
    puedeExcusarseGuardaArt533 false false ⟨40⟩ 3 false 0 = true ∧
    puedeExcusarseGuardaArt533 false false ⟨40⟩ 0 true 0 = false ∧
    puedeExcusarseGuardaArt533 false false ⟨40⟩ 1 true 0 = true ∧
    puedeExcusarseGuardaArt533 false false ⟨40⟩ 2 true 0 = true ∧
    puedeExcusarseGuardaArt533 false false ⟨40⟩ 0 false 4 = false ∧
    puedeExcusarseGuardaArt533 false false ⟨40⟩ 0 false 5 = true ∧
    puedeExcusarseGuardaArt533 false false ⟨40⟩ 0 false 6 = true ∧
    puedePedirExoneracionPorHijoArt534 1 true = false ∧
    puedePedirExoneracionPorHijoArt534 2 true = true ∧
    puedePedirExoneracionPorHijoArt534 3 true = true ∧
    procedeExcusaCincoHijosArt535 4 false = false ∧
    procedeExcusaCincoHijosArt535 5 false = true ∧
    procedeExcusaCincoHijosArt535 5 true = false ∧
    excusaFaltaFiadoresAdmisibleArt536 false = true ∧
    excusaFaltaFiadoresAdmisibleArt536 true = false ∧
    puedeExcusarsePorDiezAniosArt537 ⟨9⟩ false = false ∧
    puedeExcusarsePorDiezAniosArt537 ⟨10⟩ false = true ∧
    puedeExcusarsePorDiezAniosArt537 ⟨11⟩ false = true ∧
    excusaAlegadaEnOportunidadArt538 true false = true ∧
    excusaAlegadaEnOportunidadArt538 false false = false ∧
    plazoTotalExcusasDiasArt539 true 0 = ⟨30⟩ ∧
    plazoTotalExcusasDiasArt539 false 49 = ⟨30⟩ ∧
    plazoTotalExcusasDiasArt539 false 50 = ⟨34⟩ ∧
    plazoTotalExcusasDiasArt539 false 100 = ⟨38⟩ ∧
    excusaVoluntariaAdmisibleTrasDilacionArt540 true true = true ∧
    excusaVoluntariaAdmisibleTrasDilacionArt540 true false = false ∧
    excusaSobrevinientePrescribeArt541 true = false ∧
    excusaSobrevinientePrescribeArt541 false = true ∧
    nombramientoGuardadorExtranjeroSubsisteArt542 true false = true ∧
    nombramientoGuardadorExtranjeroSubsisteArt542 false false = false ∧
    respondePerjuiciosRetardoApelacionArt544 true false = true ∧
    respondePerjuiciosRetardoApelacionArt544 true true = false := by
  decide

example :
    decimaPorGuardadorCentavosArt545 ⟨1000⟩ 1 = ⟨100⟩ ∧
    decimaPorGuardadorCentavosArt545 ⟨1000⟩ 2 = ⟨50⟩ ∧
    decimaPorGuardadorCentavosArt545 ⟨1000⟩ 0 = ⟨0⟩ ∧
    rigeDistribucionAlteradaDecimaArt546 true true = true ∧
    rigeDistribucionAlteradaDecimaArt546 true false = false ∧
    totalConGastosSeparadosArt547 ⟨100⟩ ⟨25⟩ = ⟨125⟩ ∧
    remuneracionConAsignacionTestamentariaArt548 ⟨80⟩ ⟨100⟩ ⟨50⟩ = ⟨100⟩ ∧
    remuneracionConAsignacionTestamentariaArt548 ⟨130⟩ ⟨100⟩ ⟨50⟩ = ⟨130⟩ ∧
    remuneracionConAsignacionTestamentariaArt548 ⟨200⟩ ⟨100⟩ ⟨50⟩ = ⟨150⟩ ∧
    efectoExcusaEnAsignacionArt549 true false = .pierdeTotalmente ∧
    efectoExcusaEnAsignacionArt549 false true = .pierdeParteProporcional ∧
    efectoExcusaEnAsignacionArt549 false false = .conservaIntegra ∧
    conservaAsignacionAnteIncapacidadArt550 false true = true ∧
    conservaAsignacionAnteIncapacidadArt550 true true = false ∧
    decimaInterinoCentavosArt551 ⟨100⟩ true false = ⟨100⟩ ∧
    decimaInterinoCentavosArt551 ⟨100⟩ false true = ⟨50⟩ ∧
    sancionRemuneracionMalaAdminArt552 true false = .pierdeYRestituyeTodaDecima ∧
    sancionRemuneracionMalaAdminArt552 false true = .pierdeDecimaEnBienesDeteriorados ∧
    sancionRemuneracionMalaAdminArt552 false false = .sinSancion ∧
    guardaDebeSerGratuitaArt553 true = true ∧
    guardaDebeSerGratuitaArt553 false = false := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque05
